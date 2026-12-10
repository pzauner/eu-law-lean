# Klassifizierungs- und Abnahmekriterien für Befunde & Loopholes

Dieses Dokument legt das verbindliche, dauerhaft pflegbare Klassifizierungssystem und die Abnahmekriterien für juristisch-formale Befunde im Register [`BEFUNDE.md`](../BEFUNDE.md) fest.

Ziel ist es, echte Regelungslücken, Normkollisionen, Sprachfassungsabweichungen und Schwellensprünge im geltenden Unionsrecht präzise von bloß redaktionellen Artefakten (etwa rechtlich aufgefangenen Verweisen) sowie von bewussten Vereinfachungen der Lean-Formalisierung zu trennen.

---

## 1. Orthogonales 3-Achsen-System

Jeder Eintrag in [`BEFUNDE.md`](../BEFUNDE.md) wird über drei voneinander unabhängige Achsen klassifiziert. **Ursache (`Typ`)** und **Wirkung (`Wirkung`)** werden strikt getrennt: Derselbe Befundtyp — etwa ein veralteter Richtlinienverweis (`V`) oder eine Sprachabweichung (`S`) — kann je nach Existenz einer gesetzlichen Umleitungs- oder Auffangnorm entweder harmlos und kein materielles Loophole (`W1`) oder eine erhebliche bzw. kritische Schutzlücke (`W3`/`W4`) sein.

### Achse 1 — Ursache / Befundart (`Typ`)

| Code | Bezeichnung | Bedeutung |
| --- | --- | --- |
| `L` | Regelungs-/Schutzlücke (*Loophole*) | Umgehungsmöglichkeit, fehlender Durchgriff, Haftungs- oder Schutzlücke im Normgefüge |
| `K` | Normkollision / Systembruch | Widerspruch, redaktionelle Asymmetrie oder zeitlicher Bruch innerhalb eines Rechtsakts oder zwischen EU-Rechtsakten |
| `V` | Veralteter / fehlerhafter Verweis | Verweis auf eine aufgehobene Richtlinie, gestrichene Norm oder veraltete Fassung |
| `S` | Sprachfassungs- / Berichtigungsabweichung | Verbindliche EU-Amtssprachen (oder Berichtigungen) weichen im Tatbestand oder in der Rechtsfolge voneinander ab |
| `G` | Schwellensprung / Frist- / Rundungs-*Cliff* | Harte Kante an einer Kilometer-, Nutzer-, Betrags-, Prozent- oder Stichtagsgrenze oder paradoxer Grenzfall |
| `U` | Unbestimmter Rechtsbegriff / Umsetzungsgefälle / EuGH-Abweichung | Auslegungsrelevante Mehrdeutigkeit, mitgliedstaatliche Öffnungsklausel gegen Vollharmonisierung oder Abweichung zwischen kodifiziertem Normtext und gefestigter EuGH-Rechtsprechung |

### Achse 2 — Wirkung / Schweregrad (`Wirkung`)

| Code | Bezeichnung | Bedeutung |
| --- | --- | --- |
| `W4` | Kritisches Loophole | **Planwidrige Lücke** ohne unionsrechtliche Auffangregel — auch nicht über gefestigte Rechtsprechung oder Abwägungsklauseln —, die von den Normadressaten systematisch nutzbar ist |
| `W3` | Erhebliche Lücke / Divergenz | **Planwidrige Lücke oder Divergenz im *angewandten* Recht** (also nach EuGH) für eine nicht nur marginale Fallgruppe. Eine bewusste gesetzgeberische Entscheidung erreicht `W3` **nur**, wenn Normadressaten die Schutzwirkung durch eigene Gestaltung gezielt ausschalten können (z. B. Formalhinweis, Weglassen eines Datenfelds, Einfrieren der Konzeption) |
| `W2` | Regelungs-, Auslegungs- oder Übergangsrisiko | **Bewusste Regelungsentscheidung als Regelfall** (Anwendungsbereich, Schwelle, Bestandsschutz, Opt-in, Öffnungsklausel); ferner wenn das Ergebnis von Auslegung, Abwägung, nationaler Umsetzung oder Sekundärrecht abhängt, oder wenn Normtext und gefestigte Rechtsprechung voneinander abweichen (Transparenzrisiko) |
| `W1` | Redaktionell / rechtlich aufgefangen | Durch eine ausdrückliche Umleitungs- oder Auffangnorm rechtlich neutralisiert (z. B. Art. 29 RL (EU) 2015/2302) **oder** ohne verbleibende Rechtsfolge (gegenstandslose oder erledigte Norm) — **ausdrücklich kein materielles Loophole** |

### Achse 3 — Nachweisgrad (`Nachweis`)

| Code | Bezeichnung | Zulässigkeit in `BEFUNDE.md` |
| --- | --- | --- |
| `B1` | Im Lean-Kernel bewiesen | **Zulässig** — erfordert mindestens eine existierende Datei `EuLawLean/...lean` und mindestens ein dort tatsächlich deklariertes `theorem <Name>`, automatisiert geprüft |
| `B2` | Quellen- und textbelegt | **Zulässig** — direkt gegen lokale Primärtext-Extrakte unter `sources/extracts/` (und `sources/manifest.json`) belegt, ohne eigenes Lean-Theorem |
| `B3` | Prüfkandidat / offene Frage | **Nicht zulässig in `BEFUNDE.md`** — verbleibt bis zur Klärung in Issues, Review-Notizen oder PR-Kommentaren |

---

## 2. Sechs verbindliche Abnahmekriterien (`AK-1` bis `AK-6`)

Ein Befund darf nur dann in [`BEFUNDE.md`](../BEFUNDE.md) aufgenommen werden, wenn er alle sechs Kriterien vollständig erfüllt:

1. **`AK-1` — Exakter CELEX-, Norm- und Beleganker:**
   Jeder Eintrag nennt mindestens eine in `sources/manifest.json` geführte CELEX-Kennung sowie den genauen Normanker (Artikel, Absatz, Unterabsatz, Buchstabe, Ziffer bzw. Anhang/Erwägungsgrund) auf Basis der lokalen Texte unter `sources/extracts/`. Primärbelege, die technisch nicht in `sources/extracts/` liegen (insbesondere andere EU-Amtssprachen bei `S`, fehlende Erwägungsgründe in konsolidierten Auszügen wie ErwG 177 AI Act oder externe Umleitungsnormen wie Art. 88 VO (EU) 2018/858, Art. 94 Abs. 2 DSGVO oder Art. 27 VO (EG) Nr. 1008/2008), sind im optionalen Feld `- **Externe Belege:**` unter Nennung der offiziellen EUR-Lex-/ELI-Fundstelle auszuweisen.
2. **`AK-2` — Trennung von `Typ` und `Wirkung` mit Begründung:**
   Ursache (`Typ`) und Wirkung (`Wirkung`) werden getrennt angegeben und ausdrücklich begründet. Bei `V` und `S` ist zwingend zu prüfen und darzulegen, ob eine gesetzliche Umleitungs-, Übergangs- oder Auffangnorm (wie Art. 29 RL (EU) 2015/2302 oder Art. 94 Abs. 2 DSGVO) eingreift oder die Norm gegenstandslos geworden ist. Trifft dies zu, ist `W1` (kein materielles Loophole) zu vergeben.
3. **`AK-3` — Konkreter Auslösefall / beidseitiges Gegenbeispiel:**
   Jeder Befund benennt eine konkrete Fallkonstellation oder ein beidseitiges Gegenbeispiel (z. B. exakt `240`/`120` Min. in DE vs. EN/FR bei VO (EG) Nr. 261/2004, `249` vs. `250` km bei VO (EU) Nr. 181/2011), an dem sich die Wirkung nachvollziehbar zeigt.
4. **`AK-4` — Gegenregel-, Planwidrigkeits- und EuGH-Prüfung:**
   Schein-Loopholes sind auszuschließen. Vor Aufnahme wird geprüft und auf der Befundkarte belegt, (a) ob eine **planwidrige Lücke** oder eine **bewusste gesetzgeberische Entscheidung** vorliegt (anhand von Normtext, Erwägungsgründen oder Gesetzgebungsmaterial), und (b) ob Gegenausnahmen im selben Rechtsakt, flankierende EU-Normen (z. B. Art. 19 Abs. 3 RL (EU) 2015/2302, Art. 4 Abs. 2 UAbs. 2 Satz 2 RL 2003/4/EG) oder gefestigte EuGH-Rechtsprechung (z. B. *Sturgeon*, *Nelson*) den Befund relativieren, beseitigen oder erst begründen.
5. **`AK-5` — Abgrenzung geltendes Unionsrecht vs. Modellannahmen:**
   Bewusste Abstraktionen oder nicht formalisierte Teile des Lean-Modells („nicht modelliert“, vereinfachte Parameter, weggelassene Durchführungsdetails) werden **niemals** als Loophole des EU-Rechts ausgegeben. Jede Befundkarte grenzt explizit ab, was im Unionsrecht selbst angelegt ist und wo ggf. Modellgrenzen liegen.
6. **`AK-6` — Maschinelle Prüfbarkeit:**
   Das Register muss vollständig dem unten definierten Format entsprechen und von `python3 tools/check_befunde.py` fehlerfrei geprüft werden.

---

## 3. Maschinenlesbares Format von `BEFUNDE.md`

Das Prüfskript [`tools/check_befunde.py`](../tools/check_befunde.py) prüft `BEFUNDE.md` gegen folgende Struktur:

1. **Übersichtsmatrix (`## Übersichtsmatrix`):**
   - Markdown-Tabelle mit den Spalten `ID`, `Rechtsakt / CELEX`, `Normstelle`, `Typ`, `Wirkung`, `Nachweis`, `Kurztitel`.
   - IDs folgen streng fortlaufend dem Muster `EU-BEF-001`, `EU-BEF-002`, … (eindeutig, ohne Lücken).
   - Die Zeilen sind absteigend nach `Wirkung` (`W4` → `W3` → `W2` → `W1`) sortiert; innerhalb jeder Wirkungsstufe verbindlich alphabetisch nach dem Text der Spalte `Rechtsakt / CELEX` (Groß-/Kleinschreibung ignoriert; bei gleichem Rechtsakt nach `Normstelle`).
2. **Detail-Befundkarten (`## Befundkarten`):**
   - Jede Zeile der Übersichtsmatrix besitzt genau eine korrespondierende Karte in identischer Reihenfolge mit der Überschrift:
     `### EU-BEF-NNN — <Kurztitel>` (optional mit vorangestelltem HTML-Anker `<a id="eu-bef-nnn"></a>`).
   - Jede Karte enthält die einheitlichen Metadaten-Felder (optional mehrzeilig mit eingerückten Folgezeilen):
     - `- **Rechtsakt / CELEX:**` mit mindestens einer in `sources/manifest.json` vorhandenen CELEX-Kennung in Backticks (z. B. `` `32004R0261` ``).
     - `- **Normstelle:**` genauer Artikel-/Absatz-/Buchstabenanker (`AK-1`).
     - `- **Fassung / Stand:**` geprüfte Amtsblatt- oder Konsolidierungsfassung mit Stand-Datum sowie bei absehbaren Änderungen optional `Geltung bis:` oder `Prüftermin:`.
     - `- **Klassifizierung:**` exakt im Format `` `Typ` | `Wirkung` | `Nachweis` `` (z. B. `` `S` | `W2` | `B1` ``), deckungsgleich mit der Übersichtsmatrix.
     - Bei `B1`: `- **Lean-Beweise:**` mit einer oder mehreren Angaben im Format `` `EuLawLean/...lean` (`theorem <Name>`, …) ``. Jede Datei muss existieren, mindestens eine CELEX-Kennung der Karte über `zitat "<CELEX>"` referenzieren und jedes genannte `theorem` tatsächlich deklarieren.
     - Bei `B2`: `- **Quellenbeleg:**` mit mindestens einer existierenden Extrakt-Datei im Format `` `sources/extracts/<CELEX>.txt` `` (inkl. Normstelle), deren CELEX-Kennung in der CELEX-Menge der Karte enthalten ist.
     - Optional `- **Externe Belege:**` für Primärbelege außerhalb von `sources/extracts/` (andere Amtssprachen, fehlende Erwägungsgründe in konsolidierten Auszügen, externe Umleitungsnormen) mit offizieller EUR-Lex-/ELI-Fundstelle.
     - `- **Sachverhalt & Auslösefall (AK-3):**`
     - `- **Wirkung & Begründung (AK-2):**`
     - `- **Gegenregel- & EuGH-Prüfung (AK-4):**`
     - `- **Abgrenzung Modell vs. Unionsrecht (AK-5):**`
   - Wörtliche Zitate in typografischen Anführungszeichen (`„…“` ab 20 Zeichen) außerhalb von `Externe Belege` werden automatisiert gegen die lokalen Extrakte der Karte unter `sources/extracts/` geprüft; Paraphrasen sind ohne `„…“` zu formulieren.

---

## 4. Fortschreibungspflicht

Bei jedem neu formalisierten EU-Rechtsakt, bei **Änderungen bereits formalisierter Rechtsakte** (z. B. Änderungsverordnungen oder Berichtigungen im Amtsblatt, die bestehende Befunde aufheben, zeitlich begrenzen oder neu begründen) sowie bei jedem Cross-Model-Review werden potenzielle und bestehende Befunde anhand von `AK-1` bis `AK-6` geprüft, verifizierte `B1`-/`B2`-Befunde in [`BEFUNDE.md`](../BEFUNDE.md) nachgetragen oder aktualisiert, bei Bedarf die Kennzahlen und Highlights in [`README.md`](../README.md) angepasst und die Konsistenz über `python3 tools/check_befunde.py` im Voll-Gate nachgewiesen.
