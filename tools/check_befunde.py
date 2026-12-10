#!/usr/bin/env python3
"""Prüft BEFUNDE.md gegen docs/BEFUNDE_KRITERIEN.md, README.md, sources/ und EuLawLean/."""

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
ANCHOR_RE = re.compile(r'^<a\s+id="eu-bef-\d{3}"\s*></a>$')
FIELD_RE = re.compile(r"^-\s+\*\*(.+?):\*\*\s*(.*?)\s*$")
KLASS_RE = re.compile(r"^`([^`]+)`\s*\|\s*`([^`]+)`\s*\|\s*`([^`]+)`$")
BACKTICK_RE = re.compile(r"`([^`]+)`")
LEAN_ENTRY_RE = re.compile(r"`(EuLawLean/[^`]+\.lean)`\s*\(([^)]+)\)")
THEOREM_REF_RE = re.compile(r"`theorem\s+([A-Za-z0-9_']+)`")
EXTRACT_REF_RE = re.compile(r"`(sources/extracts/[^`]+\.txt)`")
ART_REF_RE = re.compile(r"\b(?:Art\.?|Artikel)\s+(\d+[a-z]?)(?:\s*[–-]\s*(\d+[a-z]?))?\b")
QUOTE_DE_RE = re.compile(r"„([^“]+)“")
STAND_DATE_RE = re.compile(r"\b(?:\d{1,2}\.\s*\d{1,2}\.\s*\d{4}|\d{4}-\d{2}-\d{2})\b")

BEFUNDE_STAND_RE = re.compile(
    r"^\*\*Aktueller Stand:\*\*\s*(\d+)\s+verifizierte Befunde\s*"
    r"\(`W4`:\s*(\d+)\s*·\s*`W3`:\s*(\d+)\s*·\s*`W2`:\s*(\d+)\s*·\s*`W1`:\s*(\d+)\s*\|\s*"
    r"`B1`:\s*(\d+)\s*·\s*`B2`:\s*(\d+)\)\.",
    flags=re.MULTILINE,
)

README_STAND_RE = re.compile(
    r"\*\*(\d+)\s+verifizierte Befunde\*\*"
    r".*?\(`W4`:\s*(\d+)\s*·\s*`W3`:\s*(\d+)\s*·\s*`W2`:\s*(\d+)\s*·\s*`W1`:\s*(\d+);\s*"
    r"`B1`:\s*(\d+)[^,]*,\s*`B2`:\s*(\d+)[^)]*\)",
    flags=re.DOTALL,
)

README_HIGHLIGHT_LINK_RE = re.compile(r"\[(EU-BEF-\d{3})\]\(BEFUNDE\.md#(eu-bef-\d{3})\)")
README_HIGHLIGHT_TRIPLE_RE = re.compile(
    r"\[(EU-BEF-\d{3})\]\(BEFUNDE\.md#(eu-bef-\d{3})\)\s*\(`([^`]+)`/`([^`]+)`/`([^`]+)`\)"
)

REQUIRED_BASE_FIELDS = (
    "Rechtsakt / CELEX",
    "Normstelle",
    "Fassung / Stand",
    "Klassifizierung",
    "Sachverhalt & Auslösefall (AK-3)",
    "Wirkung & Begründung (AK-2)",
    "Gegenregel- & EuGH-Prüfung (AK-4)",
    "Abgrenzung Modell vs. Unionsrecht (AK-5)",
)

KNOWN_FIELDS = set(REQUIRED_BASE_FIELDS) | {
    "Lean-Beweise",
    "Quellenbeleg",
    "Externe Belege",
}


def normalize_ws(text: str) -> str:
    return re.sub(r"\s+", " ", text).strip()


def natural_sort_key(text: str) -> tuple[tuple[int, int | str], ...]:
    parts = re.split(r"(\d+)", text.lower())
    key: list[tuple[int, int | str]] = []
    for part in parts:
        if not part:
            continue
        if part.isdigit():
            key.append((0, int(part)))
        else:
            key.append((1, part))
    return tuple(key)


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


def extract_lean_info(
    path: Path, cache: dict[Path, tuple[set[str], set[str]]]
) -> tuple[set[str], set[str]]:
    """Liefert `(theoreme, zitat_celex)` einer Lean-Datei (kommentarbereinigt)."""
    if path not in cache:
        raw = path.read_text(encoding="utf-8")
        cleaned = strip_lean_comments(raw)
        theorems = set(
            re.findall(
                r"^\s*(?:(?:@\[[^\]]*\]|private|protected|noncomputable)\s+)*theorem\s+([A-Za-z0-9_'.]+)\b",
                cleaned,
                flags=re.MULTILINE,
            )
        )
        zitat_celex = set(re.findall(r'\bzitat\s+"([^"]+)"', cleaned))
        cache[path] = (theorems, zitat_celex)
    return cache[path]


def load_extract_info(
    repo_root: Path, celex: str, cache: dict[str, tuple[str, str] | None]
) -> tuple[str, str] | None:
    if celex not in cache:
        path = repo_root / "sources" / "extracts" / f"{celex}.txt"
        if path.is_file():
            raw = path.read_text(encoding="utf-8")
            cache[celex] = (raw, normalize_ws(raw))
        else:
            cache[celex] = None
    return cache[celex]


def extract_article_numbers(normstelle: str) -> list[str]:
    found: list[str] = []
    seen: set[str] = set()
    for start, end in ART_REF_RE.findall(normstelle):
        items: list[str] = [start]
        if end:
            if start.isdigit() and end.isdigit() and int(end) > int(start) and int(end) - int(start) <= 30:
                items = [str(n) for n in range(int(start), int(end) + 1)]
            else:
                items = [start, end]
        for item in items:
            if item not in seen:
                seen.add(item)
                found.append(item)
    return found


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
    current_field: str | None = None

    for raw_line in section.splitlines():
        if raw_line.startswith("### "):
            match = CARD_HEADING_RE.match(raw_line)
            if not match:
                errors.append(f"Ungültige Befundkarten-Überschrift: '{raw_line.strip()}'")
                current = None
                current_field = None
                continue
            current = {
                "id": match.group(1),
                "kurztitel": match.group(2),
                "fields": {},
            }
            cards.append(current)
            current_field = None
            continue

        if current is None:
            continue

        stripped = raw_line.strip()
        if not stripped or stripped == "---" or ANCHOR_RE.match(stripped):
            current_field = None
            continue

        field_match = FIELD_RE.match(raw_line)
        if field_match:
            key = field_match.group(1).strip()
            val = field_match.group(2).strip()
            fields = current["fields"]
            assert isinstance(fields, dict)
            if key not in KNOWN_FIELDS:
                errors.append(
                    f"{current['id']}: unbekanntes Metadatenfeld '{key}'."
                )
                if "EuLawLean/" in raw_line or "sources/extracts/" in raw_line:
                    errors.append(
                        f"{current['id']}: Referenz auf 'EuLawLean/' oder 'sources/extracts/' außerhalb anerkannter Felder: '{stripped}'."
                    )
                current_field = None
                continue
            if key in fields:
                errors.append(f"{current['id']}: doppeltes Metadatenfeld '{key}'.")
            fields[key] = val
            current_field = key
            continue

        is_indented = raw_line.startswith(("  ", "\t"))
        is_plain_continuation = (
            current_field is not None
            and not raw_line.startswith(("-", "*", ">", "#"))
        )
        if current_field is not None and (is_indented or is_plain_continuation):
            fields = current["fields"]
            assert isinstance(fields, dict)
            prev = str(fields[current_field])
            fields[current_field] = f"{prev} {stripped}".strip()
            continue

        current_field = None
        if "EuLawLean/" in raw_line or "sources/extracts/" in raw_line:
            errors.append(
                f"{current['id']}: Referenz auf 'EuLawLean/' oder 'sources/extracts/' außerhalb anerkannter Felder: '{stripped}'."
            )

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


def check_counts_match(
    source_label: str,
    reported: tuple[int, int, int, int, int, int, int],
    expected: tuple[int, int, int, int, int, int, int],
    errors: list[str],
) -> None:
    labels = ("Gesamt", "W4", "W3", "W2", "W1", "B1", "B2")
    diffs = [
        f"{lbl}: angegeben {rep}, tatsächlich {exp}"
        for lbl, rep, exp in zip(labels, reported, expected)
        if rep != exp
    ]
    if diffs:
        errors.append(
            f"{source_label}: Kennzahlen weichen von der Übersichtsmatrix ab ({'; '.join(diffs)})."
        )


def check_readme_sync(
    readme_path: Path,
    matrix_by_id: dict[str, dict[str, str]],
    expected_counts: tuple[int, int, int, int, int, int, int],
    errors: list[str],
) -> None:
    if not readme_path.is_file():
        errors.append(f"README.md nicht gefunden: '{readme_path}'.")
        return

    readme_text = readme_path.read_text(encoding="utf-8")
    section = extract_section(readme_text, "Zentrale Befunde & Loopholes")
    if section is None:
        errors.append("README.md: Abschnitt '## Zentrale Befunde & Loopholes' fehlt.")
        return

    stand_match = README_STAND_RE.search(section)
    if not stand_match:
        errors.append(
            "README.md: Kennzahlenzeile in '## Zentrale Befunde & Loopholes' fehlt oder entspricht nicht dem Format."
        )
    else:
        reported = tuple(int(g) for g in stand_match.groups())
        assert len(reported) == 7
        check_counts_match("README.md", reported, expected_counts, errors)

    all_links = README_HIGHLIGHT_LINK_RE.findall(section)
    triple_links = README_HIGHLIGHT_TRIPLE_RE.findall(section)
    if not all_links:
        errors.append("README.md: keine verlinkten Highlight-Befunde in '## Zentrale Befunde & Loopholes' gefunden.")
        return

    if len(all_links) != len(triple_links):
        errors.append(
            "README.md: jeder Highlight-Link `[EU-BEF-NNN](BEFUNDE.md#eu-bef-nnn)` muss direkt das Klassifizierungstripel `` (`Typ`/`Wirkung`/`Nachweis`) `` tragen."
        )

    for bef_id, anchor in all_links:
        if anchor != bef_id.lower():
            errors.append(f"README.md: Highlight-Anker '#{anchor}' passt nicht zu ID '{bef_id}'.")
        if bef_id not in matrix_by_id:
            errors.append(f"README.md: Highlight-Befund '{bef_id}' existiert nicht in BEFUNDE.md.")

    for bef_id, anchor, r_typ, r_wirkung, r_nachweis in triple_links:
        if anchor != bef_id.lower():
            continue
        row = matrix_by_id.get(bef_id)
        if row is None:
            continue
        expected_triple = (row["typ"], row["wirkung"], row["nachweis"])
        if (r_typ, r_wirkung, r_nachweis) != expected_triple:
            errors.append(
                f"README.md: Highlight '{bef_id}' hat Klassifizierung `{r_typ}`/`{r_wirkung}`/`{r_nachweis}`, "
                f"in BEFUNDE.md gilt jedoch `{expected_triple[0]}`/`{expected_triple[1]}`/`{expected_triple[2]}`."
            )


def check_befunde(
    repo_root: Path, befunde_path: Path, readme_path: Path | None = None
) -> int:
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

    # 1. ID-Format, Eindeutigkeit, strenge Fortlaufendheit und Sortierung (Wirkung + Rechtsakt/Normstelle) prüfen
    seen_matrix_ids: set[str] = set()
    prev_wirkung_rank = 5
    prev_celex_lower = ""
    prev_norm_key: tuple[tuple[int, int | str], ...] = ()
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
            celex_lower = row["celex_cell"].lower()
            norm_key = natural_sort_key(row["normstelle"])
            if rank > prev_wirkung_rank:
                errors.append(
                    f"Übersichtsmatrix {bef_id}: Sortierung verletzt ({row['wirkung']} nach niedrigerer Wirkungsstufe)."
                )
            elif rank == prev_wirkung_rank:
                if celex_lower < prev_celex_lower:
                    errors.append(
                        f"Übersichtsmatrix {bef_id}: alphabetische Sortierung innerhalb {row['wirkung']} verletzt "
                        f"('{row['celex_cell']}' vor vorherigem Eintrag)."
                    )
                elif celex_lower == prev_celex_lower and norm_key < prev_norm_key:
                    errors.append(
                        f"Übersichtsmatrix {bef_id}: Normstellen-Sortierung innerhalb '{row['celex_cell']}' verletzt "
                        f"('{row['normstelle']}')."
                    )
            prev_wirkung_rank = rank
            prev_celex_lower = celex_lower
            prev_norm_key = norm_key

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
    lean_cache: dict[Path, tuple[set[str], set[str]]] = {}
    extract_cache: dict[str, tuple[str, str] | None] = {}

    # 3. Befundkarten im Detail prüfen (Metadaten, Klassifizierung, CELEX, Lean-Beweise, Extrakte, Zitate)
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

        if "Fassung / Stand" in fields and str(fields["Fassung / Stand"]).strip():
            if not STAND_DATE_RE.search(str(fields["Fassung / Stand"])):
                errors.append(
                    f"{bef_id}: Feld 'Fassung / Stand' muss ein Datum im Format TT. MM. JJJJ oder YYYY-MM-DD enthalten."
                )

        card_celex: set[str] = set()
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

        card_extract_raw: dict[str, str] = {}
        card_extract_texts: dict[str, str] = {}
        for cx in sorted(card_celex):
            ext_info = load_extract_info(repo_root, cx, extract_cache)
            if ext_info is None:
                errors.append(
                    f"{bef_id}: Extrakt-Datei 'sources/extracts/{cx}.txt' fehlt."
                )
            else:
                card_extract_raw[cx], card_extract_texts[cx] = ext_info

        # Artikelnummern aus Normstelle als echte Artikelüberschrift gegen lokale Extrakte prüfen (BF-9 / RBF-5)
        if "Normstelle" in fields and card_extract_raw:
            art_nums = extract_article_numbers(str(fields["Normstelle"]))
            for art_num in art_nums:
                art_pat = re.compile(rf"^\s*Artikel\s+{re.escape(art_num)}\s*$", flags=re.MULTILINE)
                if not any(art_pat.search(raw_txt) for raw_txt in card_extract_raw.values()):
                    errors.append(
                        f"{bef_id}: 'Artikel {art_num}' aus Normstelle nicht als Artikelüberschrift in den Extrakten der Karte ({sorted(card_extract_raw)}) gefunden."
                    )

        # Wörtliche Zitate in „…“ ab 20 Zeichen (außer Externe Belege) gegen lokale Extrakte prüfen (BF-10)
        if card_extract_texts:
            for field_name, field_val in fields.items():
                if field_name == "Externe Belege":
                    continue
                for raw_quote in QUOTE_DE_RE.findall(str(field_val)):
                    norm_quote = normalize_ws(raw_quote)
                    if len(norm_quote) < 20:
                        continue
                    if not any(norm_quote in ext_txt for ext_txt in card_extract_texts.values()):
                        errors.append(
                            f"{bef_id}: Zitat in '{field_name}' nicht wörtlich in lokalen Extrakten ({sorted(card_extract_texts)}) gefunden: „{norm_quote}“."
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
                    declared, lean_celex = extract_lean_info(full_path, lean_cache)
                    if card_celex and not (lean_celex & card_celex):
                        errors.append(
                            f"{bef_id}: Lean-Datei '{rel_path}' enthält kein `zitat \"<CELEX>\"` "
                            f"für die CELEX-Menge der Karte ({sorted(card_celex)}; gefunden: {sorted(lean_celex)})."
                        )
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
                    ext_path = repo_root / rel_path
                    if not ext_path.is_file():
                        errors.append(
                            f"{bef_id}: referenzierte Extrakt-Datei fehlt: '{rel_path}'."
                        )
                    ext_celex = Path(rel_path).stem
                    if card_celex and ext_celex not in card_celex:
                        errors.append(
                            f"{bef_id}: B2-Quellenbeleg '{rel_path}' (CELEX '{ext_celex}') ist nicht in der CELEX-Menge der Karte ({sorted(card_celex)}) enthalten."
                        )

    # 4. Kennzahlen-Synchronisation in BEFUNDE.md und README.md prüfen (BF-7)
    counts_w = {w: sum(1 for r in matrix_rows if r["wirkung"] == w) for w in ("W4", "W3", "W2", "W1")}
    counts_b = {b: sum(1 for r in matrix_rows if r["nachweis"] == b) for b in ("B1", "B2")}
    expected_counts = (
        len(matrix_rows),
        counts_w["W4"],
        counts_w["W3"],
        counts_w["W2"],
        counts_w["W1"],
        counts_b["B1"],
        counts_b["B2"],
    )

    stand_match = BEFUNDE_STAND_RE.search(text)
    if not stand_match:
        errors.append(
            "BEFUNDE.md: Zeile '**Aktueller Stand:** ...' fehlt oder entspricht nicht dem Format."
        )
    else:
        reported_bef = tuple(int(g) for g in stand_match.groups())
        assert len(reported_bef) == 7
        check_counts_match("BEFUNDE.md", reported_bef, expected_counts, errors)

    effective_readme = readme_path if readme_path is not None else repo_root / "README.md"
    check_readme_sync(effective_readme, matrix_by_id, expected_counts, errors)

    if errors:
        for err in errors:
            print(f"FEHLER: {err}", file=sys.stderr)
        print(f"Prüfung fehlgeschlagen: {len(errors)} Fehler.", file=sys.stderr)
        return 1

    print(
        f"{len(matrix_rows)} Befunde geprüft "
        f"(W4: {counts_w['W4']}, W3: {counts_w['W3']}, W2: {counts_w['W2']}, W1: {counts_w['W1']}; "
        f"B1: {counts_b['B1']}, B2: {counts_b['B2']}), 0 Fehler"
    )
    return 0


def main(argv: list[str]) -> int:
    repo_root = Path(__file__).resolve().parent.parent
    befunde_path = Path(argv[1]).resolve() if len(argv) > 1 else repo_root / "BEFUNDE.md"
    readme_path = Path(argv[2]).resolve() if len(argv) > 2 else None
    return check_befunde(repo_root, befunde_path, readme_path)


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
