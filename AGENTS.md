# AGENTS.md: Arbeitsweise in `eu-law-lean`

Diese Regeln gelten für Menschen und Agenten. Lies die Datei ganz, bevor du anfängst.

## 1. Ziel und Priorisierung

Breite vor Tiefe: Ein Paket deckt die Kernbestimmungen eines Rechtsakts oder Themas ab
(typisch 10 bis 40 Bestimmungen), schlicht und ehrlich modelliert. Priorität haben Rechtsakte,
mit denen Menschen und Unternehmen im Alltag zu tun haben. Derzeit in dieser Reihenfolge:
eIDAS, DMA, DSA, Verpackungsverordnung (EU) 2025/40, Recht auf Reparatur (RL (EU) 2024/1799).
Prioritäten aus Issues und Kommentaren von Maintainern gehen dieser Liste vor.

## 2. Verbindliche Modellierungsregeln

* **Fassung angeben.** Jede Datei nennt im Kopf den Rechtsakt, die Fassung (Amtsblatt oder
  konsolidierte Fassung mit Datum) und den CELEX-Schlüssel aus `sources/manifest.json`.
* **Wörtlich zitieren.** Jede modellierte Bestimmung bekommt ein Zitat
  `zitat "<CELEX>" "Art. n Abs. m" "<Text>"`. `tools/check_quotes.py` muss es im genannten
  Artikel finden. Nicht aus dem Gedächtnis zitieren, sondern aus `sources/extracts/`.
* **Ehrliche Ergebnisse.** `Ergebnis.ja` oder `.nein` nur, wenn die modellierten Vorschriften
  das Ergebnis bestimmen. Wertungen, unbestimmte Rechtsbegriffe, Ermessen, Tatsachen außerhalb
  des Modells und nationales Recht führen zu `.offen` oder werden als Parameter übergeben.
  Nichts erfinden.
* **Lesarten statt Entscheidungen.** Ist eine Auslegung strittig und nicht durch EuGH-Rechtsprechung
  geklärt, werden die Lesarten nebeneinander modelliert und benannt.
* **Nicht-Leerheit.** Zu jeder Regel gehören Beispiele, die sie auslösen und die sie nicht
  auslösen, sowie Grenzfälle an Schwellenwerten.
* **Nie `sorry`.** Ist ein Beweis zu schwer, wähle einen schwächeren, aber wahren Satz. Kein
  `native_decide`, keine eigenen Axiome (`verify/Axioms.lean` prüft das).
* **Nicht modelliert** steht im Dateikopf: was ausgelassen wurde und warum.
* Bezeichner und Dokumentation auf Deutsch, mit Umlauten und ß; englische Beiträge sind
  willkommen, solange sie innerhalb einer Datei einheitlich bleiben.

## 3. Struktur

* `EuLawLean/Grundlagen/`: gemeinsame Typen (`Rechtsakt`, `Zitat`, `Ergebnis`, `Mitgliedstaat`)
* `EuLawLean/<Rechtsakt>/<Thema>.lean`, Namensraum `EuLawLean.<Rechtsakt>`
* Jede neue Datei wird in `EuLawLean.lean` importiert.
* Neue Quellen: `python3 tools/fetch_cellar.py --fetch <CELEX>`; für konsolidierte Fassungen den
  CELEX mit Datum verwenden (z. B. `02014R0910-20241018`). Ältere Rechtsakte (etwa vor
  2005) ohne XHTML-Manifestation fallen bei HTTP 404/406 automatisch auf `Accept: text/html`
  zurück; dies wird als `"accept": "text/html"` in `sources/manifest.json` vermerkt.

## 4. Rechenaufwand

Das Projekt bleibt klein und schnell: nur Lean-Core, keine Mathlib, keine großen generierten
Dateien im Repo. Während der Arbeit nur die betroffenen Module bauen
(`lake build EuLawLean.<Rechtsakt>.<Thema>`) und `tools/check_quotes.py` laufen lassen. Die
vollständige Suite aus dem README läuft einmal vor dem Push. Wird ein Lauf spürbar langsamer,
ist das ein eigener Fehler und ein eigener PR.

## 5. Beiträge

* **Draft-First-Regel:** Für jedes neue EU-Paket direkt nach dem ersten Commit einen Draft-PR öffnen, damit andere früh sehen, was belegt ist.
* Ein PR pro Paket oder Issue; fachliche Branchnamen (z. B. `dma-torwaechter`).
* Vor dem Push alle Prüfungen aus dem README lokal grün (einschließlich `python3 tools/check_befunde.py` im Voll-Gate).
* **Fortschreibungspflicht für Befunde:** Jedes neue Rechtsakt-Paket, jede Änderung bereits formalisierter Rechtsakte (z. B. Änderungsverordnungen oder Berichtigungen im Amtsblatt, die bestehende Befunde aufheben, zeitlich begrenzen oder neu begründen) und jedes Cross-Model-Review prüft systematisch auf juristisch-formale Befunde und Loopholes nach den Kriterien in [docs/BEFUNDE_KRITERIEN.md](docs/BEFUNDE_KRITERIEN.md), ergänzt oder aktualisiert verifizierte `B1`-/`B2`-Befunde (einschließlich `Fassung / Stand` sowie ggf. `Geltung bis:`/`Prüftermin:`) in [BEFUNDE.md](BEFUNDE.md) (niemals `B3`-Prüfkandidaten oder bloße Modellierungsvereinfachungen), aktualisiert die Kennzahlen und Highlights in [README.md](README.md) und weist die Konsistenz über `python3 tools/check_befunde.py` nach.
* Von Agenten erstellte Commits weisen exakt das schreibende Modell als `--author` mit einer
  `.invalid`-Adresse nach RFC 2606 aus (z. B. `Gemini 4 Neon <gemini-4-neon@noreply.antigravity.invalid>`
  oder `Claude Opus 5.5 <claude-opus-5-5@noreply.anthropic.invalid>` — niemals Sammeladressen
  wie `noreply@anthropic.com`, die auf GitHub die Modellbezeichnung verdecken).
* Commits bleiben unsigniert (`-c commit.gpgsign=false --no-gpg-sign`), Committer ist
  `pzauner <74716024+pzauner@users.noreply.github.com>`, ohne Modell-Trailer in der Commit-Nachricht;
  der PR-Text weist auf die Entstehung ohne menschliche Fachprüfung sowie auf die MIT-Lizenz (Code/Modelle) hin.
