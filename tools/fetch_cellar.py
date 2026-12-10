#!/usr/bin/env python3
"""Rechtsakte über die CELLAR-REST-API des Amts für Veröffentlichungen abrufen und prüfen.

Abruf: https://publications.europa.eu/resource/celex/<CELEX> mit
`Accept: application/xhtml+xml` (automatischer Fallback auf `text/html` bei HTTP 404/406
für ältere Rechtsakte, z. B. vor 2005; dann als `"accept": "text/html"` im Manifest
vermerkt) und `Accept-Language: de` (eur-lex.europa.eu selbst blockiert automatisierte
Abrufe mit einer WAF-Challenge).

Aufrufe:
  tools/fetch_cellar.py --check            Offline: Auszüge gegen das Manifest prüfen (CI)
  tools/fetch_cellar.py --fetch CELEX ...  Abrufen, Auszug schreiben, Manifest aktualisieren
  tools/fetch_cellar.py --refetch          Alle Einträge neu abrufen und Abweichungen melden

Der Auszug (sources/extracts/<CELEX>.txt) ist der Text des XHTML- oder HTML-Dokuments:
eine Zeile je Block, Leerraum zusammengefasst, Änderungsmarker der konsolidierten
Fassung (»▼B«, »▼M2« usw.) entfernt. Gespeichert werden der SHA-256 des abgerufenen
Dokuments und der SHA-256 des Auszugs. Nur der Auszugs-Hash wird offline geprüft;
der Rohdaten-Hash dokumentiert den Abruf.

Nur Standardbibliothek.
"""
from __future__ import annotations

import argparse
import datetime as dt
import hashlib
import html
import html.parser
import json
import re
import sys
import urllib.error
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MANIFEST = ROOT / "sources" / "manifest.json"
EXTRACTS = ROOT / "sources" / "extracts"
BASE = "https://publications.europa.eu/resource/celex/"
DEFAULT_ACCEPT = "application/xhtml+xml"
FALLBACK_ACCEPTS = (DEFAULT_ACCEPT, "text/html")

BLOCK = {"p", "div", "br", "tr", "li", "h1", "h2", "h3", "h4", "h5", "h6", "table", "td", "th"}
SKIP = {"script", "style", "head"}
MARKER = re.compile(r"[▼►]\s*[A-Z]\d*|◄")


class _Text(html.parser.HTMLParser):
    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self.parts: list[str] = []
        self.skip = 0

    def handle_starttag(self, tag, attrs):
        if tag in SKIP:
            self.skip += 1
        elif tag in BLOCK:
            self.parts.append("\n")

    def handle_endtag(self, tag):
        if tag in SKIP:
            self.skip = max(0, self.skip - 1)
        elif tag in BLOCK:
            self.parts.append("\n")

    def handle_data(self, data):
        if not self.skip:
            self.parts.append(data)


def normalize_line(s: str) -> str:
    s = html.unescape(s).replace(" ", " ").replace(" ", " ")
    s = MARKER.sub(" ", s)
    return re.sub(r"\s+", " ", s).strip()


def extract(xhtml: bytes) -> str:
    p = _Text()
    p.feed(xhtml.decode("utf-8", errors="strict"))
    lines = [normalize_line(x) for x in "".join(p.parts).split("\n")]
    return "\n".join(x for x in lines if x) + "\n"


def sha(b: bytes) -> str:
    return hashlib.sha256(b).hexdigest()


def fetch(celex: str, accept: str | None = None) -> tuple[bytes, str, str]:
    candidates = (accept,) if accept else FALLBACK_ACCEPTS
    for i, cand in enumerate(candidates):
        req = urllib.request.Request(
            BASE + celex,
            headers={
                "Accept": cand,
                "Accept-Language": "de",
                "User-Agent": "eu-law-lean-fetch/1.0",
            },
        )
        try:
            with urllib.request.urlopen(req, timeout=60) as r:
                return r.read(), r.geturl(), cand
        except urllib.error.HTTPError as exc:
            if exc.code in (404, 406) and i < len(candidates) - 1:
                continue
            raise
    raise AssertionError("unreachable")


def load() -> dict:
    return json.loads(MANIFEST.read_text(encoding="utf-8")) if MANIFEST.exists() else {"acts": {}}


def save(m: dict) -> None:
    MANIFEST.write_text(json.dumps(m, ensure_ascii=False, indent=2, sort_keys=True) + "\n", encoding="utf-8")


def cmd_fetch(celexes: list[str]) -> int:
    m = load()
    for c in celexes:
        raw, url, used_accept = fetch(c)
        text = extract(raw)
        EXTRACTS.mkdir(parents=True, exist_ok=True)
        (EXTRACTS / f"{c}.txt").write_text(text, encoding="utf-8")
        entry = m["acts"].get(c, {})
        entry.update(
            {
                "source": BASE + c,
                "resolved": url,
                "language": "de",
                "fetched": dt.datetime.now(dt.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
                "rawSha256": sha(raw),
                "extractSha256": sha(text.encode("utf-8")),
                "extractLines": text.count("\n"),
            }
        )
        if used_accept != DEFAULT_ACCEPT:
            entry["accept"] = used_accept
        else:
            entry.pop("accept", None)
        m["acts"][c] = entry
        print(f"{c}: {len(raw)} Bytes ({used_accept}), Auszug {entry['extractLines']} Zeilen")
    save(m)
    return 0


def cmd_check() -> int:
    m = load()
    bad = 0
    for c, e in sorted(m["acts"].items()):
        f = EXTRACTS / f"{c}.txt"
        if not f.exists():
            print(f"FEHLT: {f.relative_to(ROOT)}")
            bad += 1
            continue
        h = sha(f.read_bytes())
        if h != e["extractSha256"]:
            print(f"HASH ABWEICHEND: {c} ({h} statt {e['extractSha256']})")
            bad += 1
    extra = {p.stem for p in EXTRACTS.glob("*.txt")} - set(m["acts"])
    for c in sorted(extra):
        print(f"NICHT IM MANIFEST: {c}")
        bad += 1
    print(f"{len(m['acts'])} Rechtsakte geprüft, {bad} Fehler")
    return 1 if bad else 0


def cmd_refetch() -> int:
    m = load()
    bad = 0
    for c, e in sorted(m["acts"].items()):
        raw, _, _ = fetch(c, e.get("accept"))
        h = sha(extract(raw).encode("utf-8"))
        same = h == e["extractSha256"]
        bad += not same
        print(f"{c}: {'unverändert' if same else 'GEÄNDERT'}")
    return 1 if bad else 0


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    g = ap.add_mutually_exclusive_group(required=True)
    g.add_argument("--check", action="store_true")
    g.add_argument("--fetch", nargs="+", metavar="CELEX")
    g.add_argument("--refetch", action="store_true")
    a = ap.parse_args()
    if a.check:
        return cmd_check()
    if a.fetch:
        return cmd_fetch(a.fetch)
    return cmd_refetch()


if __name__ == "__main__":
    sys.exit(main())
