#!/usr/bin/env python3
"""Wörtliche Zitate in den Lean-Dateien gegen die amtlichen Auszüge prüfen.

Jedes Zitat steht in Lean als Aufruf `zitat "<CELEX>" "<Fundstelle>" "<Text>"`
(siehe `EuLawLean/Grundlagen/Quelle.lean`). Geprüft wird:

* Der CELEX-Schlüssel steht in `sources/manifest.json`.
* Der Text steht wörtlich im Auszug (Leerraum zusammengefasst).
* Beginnt die Fundstelle mit „Art. n“, steht der Text innerhalb von Artikel n; beginnt sie
  mit „Anhang X“, innerhalb dieses Anhangs; „ErwG n“ wird im ganzen Dokument gesucht.

Nur Standardbibliothek. Exit-Code 1 bei Fehlern.
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ZITAT = re.compile(r'zitat\s+"(\d[^"]+)"\s+"([^"]+)"\s+"((?:[^"\\]|\\.)*)"', re.S)
ART = re.compile(r"^Art\.\s*(\d+[a-z]?)\b")
ANH = re.compile(r"^Anhang\s+([IVXLC]+)\b")


def norm(s: str) -> str:
    s = re.sub(r"\\\n\s*", "", s)  # Lean-Zeilenfortsetzung
    s = s.replace('\\"', '"').replace("\\n", " ")
    return re.sub(r"\s+", " ", s).strip()


def sections(
    lines: list[str], head: re.Pattern, stop: re.Pattern | None = None
) -> dict[str, str]:
    out: dict[str, list[str]] = {}
    cur = None
    for line in lines:
        if stop is not None and stop.match(line):
            break
        m = head.match(line)
        if m:
            cur = m.group(1)
            out.setdefault(cur, [])
        if cur is not None:
            out[cur].append(line)
    return {k: norm(" ".join(v)) for k, v in out.items()}


def main() -> int:
    manifest = json.loads((ROOT / "sources" / "manifest.json").read_text(encoding="utf-8"))["acts"]
    docs: dict[str, tuple[str, dict[str, str], dict[str, str]]] = {}
    for c in manifest:
        lines = (ROOT / "sources" / "extracts" / f"{c}.txt").read_text(encoding="utf-8").splitlines()
        docs[c] = (
            norm(" ".join(lines)),
            sections(lines, re.compile(r"^Artikel (\d+[a-z]?)$"), stop=re.compile(r"^ANHANG\b")),
            sections(lines, re.compile(r"^ANHANG ([IVXLC]+)$")),
        )
    n = bad = 0
    for f in sorted((ROOT / "EuLawLean").rglob("*.lean")):
        src = f.read_text(encoding="utf-8")
        for m in ZITAT.finditer(src):
            n += 1
            celex, stelle, text = m.group(1), m.group(2), norm(m.group(3))
            where = f"{f.relative_to(ROOT)}:{src.count(chr(10), 0, m.start()) + 1}"
            if celex not in docs:
                print(f"{where}: CELEX {celex} nicht im Manifest")
                bad += 1
                continue
            full, arts, anh = docs[celex]
            hay, label = full, "Dokument"
            if (a := ART.match(stelle)):
                hay, label = arts.get(a.group(1), ""), f"Artikel {a.group(1)}"
            elif (a := ANH.match(stelle)):
                hay, label = anh.get(a.group(1), ""), f"Anhang {a.group(1)}"
            if text not in hay:
                hint = " (steht an anderer Stelle im Dokument)" if text in full else ""
                print(f"{where}: Zitat nicht wörtlich in {label} von {celex}{hint}: „{text[:90]}…“")
                bad += 1
    print(f"{n} Zitate geprüft, {bad} Fehler")
    return 1 if bad or n == 0 else 0


if __name__ == "__main__":
    sys.exit(main())
