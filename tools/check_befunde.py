#!/usr/bin/env python3
"""Prüft BEFUNDE.md gegen docs/BEFUNDE_KRITERIEN.md, sources/manifest.json und EuLawLean/."""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

VALID_TYP = {"L", "K", "V", "S", "G", "U"}
VALID_WIRKUNG = {"W4", "W3", "W2", "W1"}
WIRKUNG_ORDER = {"W4": 4, "W3": 3, "W2": 2, "W1": 1}
VALID_NACHWEIS = {"B1", "B2"}

ID_RE = re.compile(r"^EU-BEF-(\d{3})$")
LINK_ID_RE = re.compile(r"^\[(EU-BEF-\d{3})\]\(#(eu-bef-\d{3})\)$")
CARD_HEADING_RE = re.compile(r"^###\s+(EU-BEF-\d{3})\s+—\s+(.+?)\s*$")
FIELD_RE = re.compile(r"^-\s+\*\*(.+?):\*\*\s*(.+?)\s*$")
KLASS_RE = re.compile(r"^`([^`]+)`\s*\|\s*`([^`]+)`\s*\|\s*`([^`]+)`$")
BACKTICK_RE = re.compile(r"`([^`]+)`")
LEAN_ENTRY_RE = re.compile(r"`(EuLawLean/[^`]+\.lean)`\s*\(([^)]+)\)")
THEOREM_REF_RE = re.compile(r"`theorem\s+([A-Za-z0-9_']+)`")
EXTRACT_REF_RE = re.compile(r"`(sources/extracts/[^`]+\.txt)`")

REQUIRED_BASE_FIELDS = (
    "Rechtsakt / CELEX",
    "Normstelle",
    "Klassifizierung",
    "Sachverhalt & Auslösefall (AK-3)",
    "Wirkung & Begründung (AK-2)",
    "Gegenregel- & EuGH-Prüfung (AK-4)",
    "Abgrenzung Modell vs. Unionsrecht (AK-5)",
)


def strip_lean_comments(text: str) -> str:
    """Entfernt geschachtelte Lean-Blockkommentare (/- ... -/) und Zeilenkommentare (-- ...)."""
    out: list[str] = []
    i = 0
    n = len(text)
    depth = 0
    in_string = False
    while i < n:
        ch = text[i]
        nxt = text[i + 1] if i + 1 < n else ""
        if depth > 0:
            if ch == "/" and nxt == "-":
                depth += 1
                i += 2
            elif ch == "-" and nxt == "/":
                depth -= 1
                i += 2
            else:
                if ch == "\n":
                    out.append("\n")
                i += 1
            continue
        if in_string:
            out.append(ch)
            if ch == "\\" and i + 1 < n:
                out.append(nxt)
                i += 2
            elif ch == '"':
                in_string = False
                i += 1
            else:
                i += 1
            continue
        if ch == '"':
            in_string = True
            out.append(ch)
            i += 1
        elif ch == "/" and nxt == "-":
            depth = 1
            i += 2
        elif ch == "-" and nxt == "-":
            while i < n and text[i] != "\n":
                i += 1
        else:
            out.append(ch)
            i += 1
    return "".join(out)


def extract_lean_theorems(path: Path, cache: dict[Path, set[str]]) -> set[str]:
    if path not in cache:
        raw = path.read_text(encoding="utf-8")
        cleaned = strip_lean_comments(raw)
        theorems = set(
            re.findall(
                r"^\s*(?:(?:private|protected|noncomputable)\s+)*theorem\s+([A-Za-z0-9_'.]+)\b",
                cleaned,
                flags=re.MULTILINE,
            )
        )
        cache[path] = theorems
    return cache[path]


def strip_backticks(value: str) -> str:
    value = value.strip()
    if len(value) >= 2 and value.startswith("`") and value.endswith("`"):
        return value[1:-1].strip()
    return value


def extract_section(text: str, heading: str) -> str | None:
    pattern = re.compile(
        rf"^##\s+{re.escape(heading)}\s*$\n(.*?)(?=^##\s+|\Z)",
        flags=re.MULTILINE | re.DOTALL,
    )
    match = pattern.search(text)
    return match.group(1) if match else None


def parse_matrix(section: str, errors: list[str]) -> list[dict[str, str]]:
    table_lines = [line.strip() for line in section.splitlines() if line.strip().startswith("|")]
    if len(table_lines) < 3:
        errors.append("Übersichtsmatrix fehlt oder enthält keine Datenzeilen.")
        return []

    expected_headers = ["ID", "Rechtsakt / CELEX", "Normstelle", "Typ", "Wirkung", "Nachweis", "Kurztitel"]
    header_cells = [c.strip() for c in table_lines[0].strip("|").split("|")]
    if header_cells != expected_headers:
        errors.append(
            f"Übersichtsmatrix hat unerwartete Spalten {header_cells} (erwartet: {expected_headers})."
        )
        return []

    rows: list[dict[str, str]] = []
    for idx, line in enumerate(table_lines[2:], start=1):
        cells = [c.strip() for c in line.strip("|").split("|")]
        if len(cells) != 7:
            errors.append(f"Übersichtsmatrix Zeile {idx}: erwartet 7 Spalten, gefunden {len(cells)}.")
            continue

        raw_id = cells[0]
        link_match = LINK_ID_RE.match(raw_id)
        if link_match:
            bef_id, anchor = link_match.group(1), link_match.group(2)
            if anchor != bef_id.lower():
                errors.append(
                    f"Übersichtsmatrix Zeile {idx}: Anker '#{anchor}' passt nicht zu ID '{bef_id}'."
                )
        else:
            bef_id = strip_backticks(raw_id)

        rows.append(
            {
                "id": bef_id,
                "celex_cell": cells[1],
                "normstelle": cells[2],
                "typ": strip_backticks(cells[3]),
                "wirkung": strip_backticks(cells[4]),
                "nachweis": strip_backticks(cells[5]),
                "kurztitel": cells[6],
            }
        )
    return rows


def parse_cards(section: str, errors: list[str]) -> list[dict[str, object]]:
    cards: list[dict[str, object]] = []
    current: dict[str, object] | None = None

    for line in section.splitlines():
        if line.startswith("### "):
            match = CARD_HEADING_RE.match(line)
            if not match:
                errors.append(f"Ungültige Befundkarten-Überschrift: '{line.strip()}'")
                current = None
                continue
            current = {
                "id": match.group(1),
                "kurztitel": match.group(2),
                "fields": {},
            }
            cards.append(current)
            continue

        if current is None:
            continue

        field_match = FIELD_RE.match(line)
        if field_match:
            key = field_match.group(1).strip()
            val = field_match.group(2).strip()
            fields = current["fields"]
            assert isinstance(fields, dict)
            if key in fields:
                errors.append(f"{current['id']}: doppeltes Metadatenfeld '{key}'.")
            fields[key] = val

    return cards


def check_codes(
    prefix: str, typ: str, wirkung: str, nachweis: str, errors: list[str]
) -> None:
    if typ not in VALID_TYP:
        errors.append(f"{prefix}: ungültiger Typ '{typ}' (erlaubt: {sorted(VALID_TYP)}).")
    if wirkung not in VALID_WIRKUNG:
        errors.append(
            f"{prefix}: ungültige Wirkung '{wirkung}' (erlaubt: {sorted(VALID_WIRKUNG)})."
        )
    if nachweis == "B3":
        errors.append(
            f"{prefix}: Nachweis 'B3' (Prüfkandidat) ist im Hauptregister BEFUNDE.md unzulässig."
        )
    elif nachweis not in VALID_NACHWEIS:
        errors.append(
            f"{prefix}: ungültiger Nachweis '{nachweis}' (erlaubt: {sorted(VALID_NACHWEIS)})."
        )


def validate_celex_text(
    prefix: str, text: str, known_celex: set[str], errors: list[str]
) -> set[str]:
    tokens = BACKTICK_RE.findall(text)
    found: set[str] = set()
    for token in tokens:
        if token in known_celex:
            found.add(token)
        else:
            errors.append(
                f"{prefix}: CELEX-Kennung '{token}' ist nicht in sources/manifest.json vorhanden."
            )
    if not found:
        errors.append(
            f"{prefix}: keine gültige CELEX-Kennung aus sources/manifest.json in Backticks angegeben."
        )
    return found


def check_befunde(repo_root: Path, befunde_path: Path) -> int:
    errors: list[str] = []

    manifest_path = repo_root / "sources" / "manifest.json"
    if not manifest_path.is_file():
        print(f"FEHLER: {manifest_path} nicht gefunden.", file=sys.stderr)
        return 1
    if not befunde_path.is_file():
        print(f"FEHLER: {befunde_path} nicht gefunden.", file=sys.stderr)
        return 1

    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    known_celex = set(manifest.get("acts", {}).keys())

    text = befunde_path.read_text(encoding="utf-8")

    matrix_section = extract_section(text, "Übersichtsmatrix")
    cards_section = extract_section(text, "Befundkarten")
    if matrix_section is None:
        errors.append("Abschnitt '## Übersichtsmatrix' fehlt in BEFUNDE.md.")
    if cards_section is None:
        errors.append("Abschnitt '## Befundkarten' fehlt in BEFUNDE.md.")
    if errors:
        for err in errors:
            print(f"FEHLER: {err}", file=sys.stderr)
        return 1

    assert matrix_section is not None and cards_section is not None
    matrix_rows = parse_matrix(matrix_section, errors)
    cards = parse_cards(cards_section, errors)

    if not matrix_rows:
        errors.append("Keine Einträge in der Übersichtsmatrix gefunden.")

    # 1. ID-Format, Eindeutigkeit, strenge Fortlaufendheit und Wirkungssortierung prüfen
    seen_matrix_ids: set[str] = set()
    prev_wirkung_rank = 5
    for idx, row in enumerate(matrix_rows, start=1):
        bef_id = row["id"]
        expected_id = f"EU-BEF-{idx:03d}"
        if not ID_RE.match(bef_id):
            errors.append(f"Übersichtsmatrix Zeile {idx}: ungültiges ID-Format '{bef_id}'.")
        if bef_id in seen_matrix_ids:
            errors.append(f"Übersichtsmatrix: doppelte ID '{bef_id}'.")
        seen_matrix_ids.add(bef_id)
        if bef_id != expected_id:
            errors.append(
                f"Übersichtsmatrix Zeile {idx}: erwartet fortlaufende ID '{expected_id}', gefunden '{bef_id}'."
            )

        check_codes(
            f"Übersichtsmatrix {bef_id}",
            row["typ"],
            row["wirkung"],
            row["nachweis"],
            errors,
        )
        if row["wirkung"] in WIRKUNG_ORDER:
            rank = WIRKUNG_ORDER[row["wirkung"]]
            if rank > prev_wirkung_rank:
                errors.append(
                    f"Übersichtsmatrix {bef_id}: Sortierung verletzt ({row['wirkung']} nach niedrigerer Wirkungsstufe)."
                )
            prev_wirkung_rank = rank

        validate_celex_text(
            f"Übersichtsmatrix {bef_id}", row["celex_cell"], known_celex, errors
        )

    # 2. Übereinstimmung zwischen Übersichtsmatrix und Befundkarten prüfen
    matrix_ids = [r["id"] for r in matrix_rows]
    card_ids = [str(c["id"]) for c in cards]
    if len(set(card_ids)) != len(card_ids):
        errors.append("Befundkarten enthalten doppelte IDs.")
    if matrix_ids != card_ids:
        only_matrix = sorted(set(matrix_ids) - set(card_ids))
        only_cards = sorted(set(card_ids) - set(matrix_ids))
        if only_matrix:
            errors.append(f"IDs nur in Übersichtsmatrix, nicht als Befundkarte: {only_matrix}")
        if only_cards:
            errors.append(f"IDs nur als Befundkarte, nicht in Übersichtsmatrix: {only_cards}")
        if not only_matrix and not only_cards:
            errors.append("Reihenfolge der IDs in Übersichtsmatrix und Befundkarten stimmt nicht überein.")

    matrix_by_id = {r["id"]: r for r in matrix_rows}
    theorem_cache: dict[Path, set[str]] = {}

    # 3. Befundkarten im Detail prüfen (Metadaten, Klassifizierung, CELEX, Lean-Beweise / Extrakte)
    for card in cards:
        bef_id = str(card["id"])
        kurztitel = str(card["kurztitel"])
        fields = card["fields"]
        assert isinstance(fields, dict)

        row = matrix_by_id.get(bef_id)
        if row is not None and row["kurztitel"] != kurztitel:
            errors.append(
                f"{bef_id}: Kurztitel weicht zwischen Matrix ('{row['kurztitel']}') und Karte ('{kurztitel}') ab."
            )

        for req in REQUIRED_BASE_FIELDS:
            if req not in fields or not str(fields[req]).strip():
                errors.append(f"{bef_id}: Pflichtfeld '{req}' fehlt oder ist leer.")

        if "Rechtsakt / CELEX" in fields:
            card_celex = validate_celex_text(
                f"Befundkarte {bef_id}", str(fields["Rechtsakt / CELEX"]), known_celex, errors
            )
            if row is not None:
                matrix_celex = set(BACKTICK_RE.findall(row["celex_cell"])) & known_celex
                if card_celex != matrix_celex:
                    errors.append(
                        f"{bef_id}: CELEX-Menge weicht ab (Matrix: {sorted(matrix_celex)}, Karte: {sorted(card_celex)})."
                    )

        card_nachweis = None
        if "Klassifizierung" in fields:
            klass_val = str(fields["Klassifizierung"])
            km = KLASS_RE.match(klass_val)
            if not km:
                errors.append(
                    f"{bef_id}: Feld 'Klassifizierung' muss Format `` `Typ` | `Wirkung` | `Nachweis` `` haben (gefunden: '{klass_val}')."
                )
            else:
                c_typ, c_wirkung, c_nachweis = km.group(1), km.group(2), km.group(3)
                card_nachweis = c_nachweis
                check_codes(f"Befundkarte {bef_id}", c_typ, c_wirkung, c_nachweis, errors)
                if row is not None:
                    if (c_typ, c_wirkung, c_nachweis) != (
                        row["typ"],
                        row["wirkung"],
                        row["nachweis"],
                    ):
                        errors.append(
                            f"{bef_id}: Klassifizierung weicht ab (Matrix: {row['typ']}|{row['wirkung']}|{row['nachweis']}, Karte: {c_typ}|{c_wirkung}|{c_nachweis})."
                        )

        if card_nachweis == "B1":
            if "Lean-Beweise" not in fields:
                errors.append(f"{bef_id}: B1-Befund benötigt Feld 'Lean-Beweise'.")
            else:
                lean_val = str(fields["Lean-Beweise"])
                entries = LEAN_ENTRY_RE.findall(lean_val)
                all_lean_files = re.findall(r"`(EuLawLean/[^`]+\.lean)`", lean_val)
                if not entries:
                    errors.append(
                        f"{bef_id}: B1-Feld 'Lean-Beweise' muss mindestens eine Datei `EuLawLean/...lean` (`theorem <Name>`) nennen."
                    )
                if len(entries) != len(all_lean_files):
                    errors.append(
                        f"{bef_id}: jede genannte `.lean`-Datei in 'Lean-Beweise' muss eine Klammer mit `theorem <Name>` besitzen."
                    )
                for rel_path, thm_block in entries:
                    full_path = repo_root / rel_path
                    if not full_path.is_file():
                        errors.append(f"{bef_id}: referenzierte Lean-Datei fehlt: '{rel_path}'.")
                        continue
                    thm_names = THEOREM_REF_RE.findall(thm_block)
                    if not thm_names:
                        errors.append(
                            f"{bef_id}: keine `theorem <Name>`-Angabe für '{rel_path}' gefunden."
                        )
                        continue
                    declared = extract_lean_theorems(full_path, theorem_cache)
                    for thm in thm_names:
                        if thm not in declared:
                            errors.append(
                                f"{bef_id}: `theorem {thm}` nicht in '{rel_path}' gefunden."
                            )

        elif card_nachweis == "B2":
            if "Quellenbeleg" not in fields:
                errors.append(f"{bef_id}: B2-Befund benötigt Feld 'Quellenbeleg'.")
            else:
                extract_refs = EXTRACT_REF_RE.findall(str(fields["Quellenbeleg"]))
                if not extract_refs:
                    errors.append(
                        f"{bef_id}: B2-Feld 'Quellenbeleg' muss mindestens eine Datei `sources/extracts/<CELEX>.txt` nennen."
                    )
                for rel_path in extract_refs:
                    if not (repo_root / rel_path).is_file():
                        errors.append(
                            f"{bef_id}: referenzierte Extrakt-Datei fehlt: '{rel_path}'."
                        )

    if errors:
        for err in errors:
            print(f"FEHLER: {err}", file=sys.stderr)
        print(f"Prüfung fehlgeschlagen: {len(errors)} Fehler.", file=sys.stderr)
        return 1

    counts_w = {w: sum(1 for r in matrix_rows if r["wirkung"] == w) for w in ("W4", "W3", "W2", "W1")}
    counts_b = {b: sum(1 for r in matrix_rows if r["nachweis"] == b) for b in ("B1", "B2")}
    print(
        f"{len(matrix_rows)} Befunde geprüft "
        f"(W4: {counts_w['W4']}, W3: {counts_w['W3']}, W2: {counts_w['W2']}, W1: {counts_w['W1']}; "
        f"B1: {counts_b['B1']}, B2: {counts_b['B2']}), 0 Fehler"
    )
    return 0


def main(argv: list[str]) -> int:
    repo_root = Path(__file__).resolve().parent.parent
    befunde_path = Path(argv[1]).resolve() if len(argv) > 1 else repo_root / "BEFUNDE.md"
    return check_befunde(repo_root, befunde_path)


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
