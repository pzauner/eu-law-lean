import EuLawLean.Wohnimmobilienkredit.KreditwuerdigkeitFremdwaehrungUndRueckzahlung
import EuLawLean.Verbraucherkredit.GeltungUndAusnahmen
import EuLawLean.Verbraucherkredit.WiderrufUndRueckzahlung
import EuLawLean.Zahlungskonten.KontowechselUndBasiskonto
import EuLawLean.Verbraucherrechte.GeltungUndInformation
import EuLawLean.KlauselRL.GeltungUndKontrolle
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen
import EuLawLean.Verbandsklagen.FinanzierungVerjaehrungVergleich

/-!
# Wohnimmobilienkredit-Richtlinie (MCD): Kreditvermittler-Pass, Durchsetzung, Stichtage und Cross-Act-Brücken (Art. 5, 29–43 RL 2014/17/EU × CCD2 × PAD × VRRL × Klausel-RL × Verbandsklagen)

Rechtsakt: Richtlinie 2014/17/EU über Wohnimmobilienkreditverträge für Verbraucher (MCD),
konsolidierte Fassung vom 30. 12. 2023 (`02014L0017-20231230`, einschließlich VO (EU) 2016/1011
und RL (EU) 2021/2167; Erwägungsgründe aus Erstfassung `32014L0017`).

Live-Cross-Act-Referenzen und -Importe:
* **Verbraucherkredit-RL / CCD2 (`02023L2225-20231030`):**
  `EuLawLean.Verbraucherkredit.GeltungUndAusnahmen` & `WiderrufUndRueckzahlung` — sachliche
  Abgrenzung zwischen MCD (Art. 3 Abs. 1) und CCD2 (Art. 2 Abs. 2 Buchst. a–b & Abs. 3:
  grundpfandrechtlich besicherte Kredite vs. unbesicherte Renovierungskredite `> 100 000 EUR`
  vs. verbleibende Schutzlücke bei unbesicherten sonstigen Verbraucherkrediten `> 100 000 EUR`),
  Fristenunterschied (`7` Tage Art. 14 Abs. 6 MCD vs. `14` Kalendertage Art. 26 CCD2) sowie
  Kostenermäßigungs-Divergenz bei vorzeitiger Rückzahlung (**EuGH C-555/21 *UniCredit Bank
  Austria*** nur laufzeitabhängige Kosten unter MCD vs. *Lexitor*-Kodifizierung für
  laufzeitunabhängige Kreditgeberkosten in Art. 29 Abs. 1 CCD2).
* **Zahlungskonten-RL / PAD (`32014L0092`):** `EuLawLean.Zahlungskonten.KontowechselUndBasiskonto`
  — Zusammenspiel der Zahlungskonto-Kopplungsausnahme (Art. 12 Abs. 2 Buchst. a MCD) mit dem
  Auflösungsentgelt (Art. 12 Abs. 3 PAD i. V. m. **EuGH C-778/18 *AFUB*, Tenor Nr. 1–2**:
  Gehaltsbindung für sämtliche Einkünfte nach MCD unzulässig; Verlust eines Zinsvorteils bei
  Kontoauflösung ist kein „Entgelt“ i. S. d. PAD Art. 12 Abs. 3 / PSD2 Art. 55 Abs. 2) sowie dem
  strikten Kopplungsverbot beim Basiskonto (Art. 16 Abs. 9 PAD).
* **Verbraucherrechte-RL / VRRL (`02011L0083-20260927`):**
  `EuLawLean.Verbraucherrechte.GeltungUndInformation` — Bereichsausnahme Art. 3 Abs. 3 Buchst. d
  (Finanzdienstleistungen außerhalb des Fernabsatz-Sonderregimes Art. 3 Abs. 1b, das unabhängig von
  Art. 3 Abs. 1 auch zins- und gebührenfreie Finanzfernabsatzverträge erfasst) und Buchst. e
  (Immobilieneigentum) sowie ausdrücklicher **Sektorvorrang** des **Art. 16b Abs. 6 Satz 1–2
  VRRL** (seit 19. 6. 2026 nach Aufhebung der RL 2002/65/EG durch RL (EU) 2023/2673) zugunsten von
  **Art. 14 Abs. 6 MCD** (auch bei reiner Bedenkzeit), **Art. 14 CCD1** (RL 2008/48/EG vor dem
  20. 11. 2026) und **Art. 26 CCD2** (ab dem 20. 11. 2026), nebst beiden eigenständigen nationalen
  Wahlrechten des **Art. 16b Abs. 7 VRRL**: Buchst. a für nach Art. 3 Abs. 2 MCD ausgenommene
  Kredite (→ Art. 14 Abs. 6 MCD) und Buchst. b für nach Art. 2 Abs. 2 CCD2 ausgenommene Kredite
  (→ Art. 26 und 27 CCD2).
* **Klausel-RL (`01993L0013-20220528`):** `EuLawLean.KlauselRL.GeltungUndKontrolle` —
  Zusammenspiel der Missbräuchlichkeitskontrolle nach Art. 1 Abs. 2 und Art. 4 Abs. 2 RL 93/13/EWG
  mit den Transparenzpflichten der MCD bei Fremdwährungs- und variablen Zinsklauseln (**EuGH
  C-26/13 *Kásler*** und **EuGH, Urt. v. 12. 2. 2026, C-471/24, *J. J. / PKO BP*,
  ECLI:EU:C:2026:85, Rn. 87–89 & Tenor Nr. 1–2**: Wahlmöglichkeit bei Referenzwert oder Marge
  schließt Art. 1 Abs. 2 RL 93/13/EWG aus, während fehlende Wahlfreiheit allein nur bei
  tatsächlicher Wiedergabe einer zwingenden Rechtsvorschrift zur Ausnahme führt; die Erfüllung oder
  Nichterfüllung der MCD-Informationspflichten inkl. Art. 13 Abs. 1 Buchst. ea fließt in beiden
  Richtungen lediglich als **Indiz** in die Gesamtwürdigung ein und ersetzt niemals die
  eigenständige Feststellung materieller Transparenz nach Art. 4 Abs. 2 RL 93/13/EWG).
* **Verbandsklagen-RL (`02020L1828-20260802`):**
  `EuLawLean.Verbandsklagen.GeltungUndEinrichtungen` & `FinanzierungVerjaehrungVergleich` —
  **Anhang I Nr. `(45)`** (vollständige Erfassung der gesamten RL 2014/17/EU ohne
  Artikelbeschränkung; Nr. `(48)` ist dagegen die MiFID-II-RL 2014/65/EU!) und Live-Aufruf von
  `Verbandsklagen.bestimmeRegimeArt22` (Stichtag `25. 6. 2023`).

Sprach- und Quellenbefunde in Kapitel 11–14 (`02014L0017-20231230`, abgeglichen gegen EN und FR):
* **Sprachfassungsabweichung am Übergangsstichtag 21. März 2016 (Art. 43 Abs. 1 UAbs. 1 DE/EN vs.
  FR):** DE („vor dem 21. März 2016 bereits bestehende Kreditverträge“) und EN („existing before
  21 March 2016“) nehmen nur Verträge mit Abschluss `< 20160321` aus, während FR („contrats de
  crédit en cours au 21 mars 2016“) dem Wortlaut nach auch am `21. 3. 2016` geschlossene Verträge
  (`≤ 20160321`) erfasst (im Kontrast zu UAbs. 2 FR „existant avant le 1er juillet 2018“!).
  Explizit abgebildet über `LesartStichtag20160321`.
* **Drei Gruppen veralteter Rechtsaktsverweise mit normgenauer Umleitung und einem eigenständigen
  Fehlverweis:**
  1. **RL 2008/48/EG** (Art. 3 Abs. 3 Buchst. a & e; Art. 4 Nr. 1, 12, 13, 14, 16, 18) → umgeleitet
     auf RL (EU) 2023/2225 (CCD2) ab `20. 11. 2026` über Art. 47 UAbs. 4 i. V. m. Anhang IV CCD2
     (insb. für Art. 3 Abs. 3 Buchst. a MCD: Art. 4, 5 & Anhänge II–III RL 2008/48/EG → **Art. 8**,
     **Art. 10 Abs. 1, 3 und 5–9**, **Art. 12 Abs. 1 Buchst. a–c und Abs. 2** sowie **Anhänge I–II
     CCD2** — ausdrücklich ohne Art. 11, der Art. 6 CCD1 entspricht; für Art. 3 Abs. 3 Buchst. e:
     Art. 2 Abs. 5 → **Art. 2 Abs. 6 CCD2**; für Art. 4 Nr. 1: Art. 3 Buchst. a → **Art. 3 Nr. 1
     CCD2**).
  2. **RL 2002/65/EG** (Art. 14 Abs. 6 UAbs. 6, Abs. 7, Abs. 10; Anhang II Teil B Abschnitte 1(3),
     11(3), 14(2)) → umgeleitet auf RL 2011/83/EU (VRRL Kap. IIIa Art. 16a–16e) ab `19. 6. 2026`
     über Art. 3 & Anhang RL (EU) 2023/2673 (insb. für Art. 14 Abs. 7 MCD: Art. 3 Abs. 1 →
     **Art. 16a Abs. 1 VRRL** und Art. 5 Abs. 1 → **Art. 16a Abs. 1 UAbs. 1, Abs. 5 und Abs. 6
     UAbs. 1 VRRL**). **Redaktioneller Fehlverweis in Anhang II Teil B
     Abschnitt 14 Nr. 2 MCD:** Der Text verweist auf „Art. 3 Abs. 3 Buchst. g RL 2002/65/EG“,
     der nicht existiert; die Sprachinformation stand in **Art. 3 Abs. 1 Nr. 3 Buchst. g
     RL 2002/65/EG** und entspricht **Art. 16a Abs. 1 Buchst. u VRRL**.
  3. **RL 95/46/EG** (Art. 18 Abs. 5 Buchst. b, Abs. 7; Art. 20 Abs. 5; Art. 21 Abs. 3) → umgeleitet
     auf DSGVO VO (EU) 2016/679 ab `25. 5. 2018` über Art. 94 Abs. 2 DSGVO (insb. Art. 10 →
     **Art. 13 DSGVO**).
* **Wirkungsloser deutschsprachiger Tippfehler:** Art. 29 Abs. 6 („Jeder Mitgliedstaate“); ferner
  enthalten Titel/Konsolidierungskopf und Verbandsklagen-RL Anhang I Nr. `(45)` in „2014/17/ЕU“
  das kyrillische Zeichen `Е` (`U+0415`) statt lateinischem `E`.

Modelliert:
* **Art. 5, 36–39, 41:** Zuständige Behörden (Ausschluss von Kreditgebern, Kreditvermittlern und
  benannten Vertretern; EBA-Anbindung nach Abs. 3), abschließende Amtshilfe-Ablehnungsgründe
  (Art. 36 Abs. 4), verbindliche EBA-Streitbeilegung (Art. 37), Sanktionen und
  Bekanntmachungsschranken (Art. 38), außergerichtliche Streitbeilegung inkl.
  grenzüberschreitender Zusammenarbeit (Art. 39) sowie Unabdingbarkeit und Umgehungsverbot
  (Art. 41).
* **Art. 29–35:** Zulassung von Kreditvermittlern (inkl. CRD-IV- und Gelegenheitsausnahme in
  Art. 29 Abs. 8–9), EU-Pass (Art. 32 Abs. 1–2 einschl. Nichtkreditinstituts- und
  Benannte-Vertreter-Schranke), Pass-Fristenkaskade (`1` Monat Behördenmitteilung, `1` Monat
  Tätigkeitsaufnahme, `2` Monate Zweigniederlassungsvorbereitung, `6` Monate Untätigkeit für
  Zulassungsentzug, `14` Tage Entzugsmitteilung nach Art. 32–33).
* **Art. 42–43:** Umsetzungs- und Anwendungsstichtag `21. 3. 2016` (mit Sprachlesart
  `LesartStichtag20160321`), Benchmarks-Nachtrag `1. 7. 2018` (Art. 13 Abs. 1 Buchst. ea),
  Credit-Servicers-Nachtrag `30. 12. 2023` (Art. 27a, 28 Abs. 1/1a, 28a) sowie
  Übergangsfristen bis `21. 3. 2017` (Art. 43 Abs. 2–3).
* **Fünf Live-Cross-Act-Brücken** mit echten Funktionsaufrufen gegen `Verbraucherkredit`,
  `Zahlungskonten`, `Verbraucherrechte`, `KlauselRL` und `Verbandsklagen`.

Nicht modelliert:
* Einzelne nationale Bußgeldrahmen und Verwaltungsverfahren nach Art. 38 Abs. 1.
* Detaillierte technische Regulierungsstandards zur Mindestdeckungssumme der
  Berufshaftpflichtversicherung nach Art. 29 Abs. 2 Buchst. a (DelVO (EU) Nr. 1125/2014).
-/

namespace EuLawLean.Wohnimmobilienkredit

open EuLawLean

/-! ## Gesetzliche Frist- und Stichtagskonstanten (Kapitel 11–14) -/

/-- Art. 32 Abs. 3 UAbs. 2: Höchstfrist für die Mitteilung der Herkunftsbehörde an die
    Aufnahmebehörde über den EU-Pass-Antrag eines Kreditvermittlers — **1 Monat**. -/
def fristPassMitteilungMonateArt32Abs3 : Nat := 1

/-- Art. 32 Abs. 3 UAbs. 3: Wartefrist des Kreditvermittlers bis zur Tätigkeitsaufnahme nach
    Unterrichtung durch die Herkunftsbehörde — **1 Monat**. -/
def fristTaetigkeitsaufnahmeMonateArt32Abs3 : Nat := 1

/-- Art. 32 Abs. 4: Höchstfrist der Aufnahmebehörde für Aufsichtsvorbereitungen einer
    Zweigniederlassung — **2 Monate**. -/
def fristZweigniederlassungVorbereitungMonateArt32Abs4 : Nat := 2

/-- Art. 33 Abs. 1 Buchst. a: Untätigkeitszeitraum als möglicher Entzugsgrund — **6 Monate**. -/
def untaetigkeitEntzugMonateArt33Abs1a : Nat := 6

/-- Art. 33 Abs. 2: Höchstfrist für die Mitteilung eines Zulassungsentzugs an Aufnahmemitgliedstaaten
    — **14 Tage**. -/
def fristEntzugMitteilungTageArt33Abs2 : Nat := 14

/-- Art. 42 Abs. 1–2 & Art. 43 Abs. 1: Allgemeiner Umsetzungs- und Anwendungsstichtag der MCD —
    **21. März 2016**. -/
def stichtagUmsetzungMcdArt42 : DatumZahl := 20160321

/-- Art. 43 Abs. 2–3: Ende der Übergangsfrist für bereits vor dem 21. 3. 2016 tätige
    Kreditvermittler sowie für die Art.-9-Personalqualifikation vor dem 20. 3. 2014 tätiger Akteure
    — **21. März 2017**. -/
def stichtagUebergangVermittlerUndArt9 : DatumZahl := 20170321

/-- Art. 42 Abs. 2 UAbs. 2 & Art. 43 Abs. 1 UAbs. 2 (eingefügt durch VO (EU) 2016/1011):
    Anwendungsbeginn für Art. 13 Abs. 1 UAbs. 2 Buchst. ea (Referenzwerte) — **1. Juli 2018**. -/
def stichtagReferenzwerteArt13Abs1ea : DatumZahl := 20180701

/-- Anwendungsbeginn der Änderungen durch die Kreditdienstleister-RL (EU) 2021/2167 (Art. 27a,
    Art. 28 Abs. 1 und 1a, Art. 28a) — **30. Dezember 2023**. -/
def stichtagKreditdienstleisterAenderung : DatumZahl := 20231230

/-- Stichtage der gesetzlichen Umleitungsnormen für die drei aufgehobenen Referenzrichtlinien
    in der MCD (`RL 95/46/EG` → DSGVO, `RL 2002/65/EG` → VRRL Kap. IIIa, `RL 2008/48/EG` → CCD2). -/
def stichtagDsgvoUmleitung : DatumZahl := 20180525
def stichtagVrrlFinanzFernabsatzUmleitung : DatumZahl := 20260619
def stichtagCcd2Umleitung : DatumZahl := 20261120

/-! ## Wörtliche Zitate (`02014L0017-20231230` Art. 5, 29, 32, 33, 36–39, 41–43 & Cross-Act-Zitate) -/

def art5_1_3 : Zitat := zitat "02014L0017-20231230" "Art. 5 Abs. 1"
  "(1) Die Mitgliedstaaten benennen die nationalen zuständigen Behörden, die ermächtigt sind, die \
  Anwendung und Durchsetzung dieser Richtlinie sicherzustellen, und sie gewährleisten, dass die \
  betreffenden Behörden die Ermittlungs- und Durchsetzungsbefugnisse und die angemessene \
  Ausstattung erhalten, die für die effiziente und wirksame Wahrnehmung ihrer Aufgaben \
  erforderlich sind. Bei den Behörden gemäß Unterabsatz 1 muss es sich entweder um staatliche \
  Stellen oder um Einrichtungen handeln, die nach nationalem Recht oder von nach nationalem Recht \
  ausdrücklich dazu befugten staatlichen Stellen anerkannt sind. Es darf sich dabei nicht um \
  Kreditgeber, Kreditvermittler oder benannte Vertreter handeln."

def art29_1_8_9 : Zitat := zitat "02014L0017-20231230" "Art. 29 Abs. 1"
  "(1) Um alle oder einen Teil der Kreditvermittlungstätigkeiten gemäß Artikel 4 Nummer 5 oder \
  Beratungsdienstleistungen ausüben zu können, müssen Kreditvermittler von einer zuständigen \
  Behörde in ihrem Herkunftsmitgliedstaat ordnungsgemäß zugelassen worden sein. Sind in einem \
  Mitgliedstaat benannte Vertreter gemäß Artikel 31 zugelassen, so müssen diese nicht als \
  Kreditvermittler gemäß dem vorliegenden Artikel zugelassen sein."

def art29_9_kreditinstitute : Zitat := zitat "02014L0017-20231230" "Art. 29 Abs. 9"
  "(9) Dieser Artikel gilt weder für Kreditinstitute, die gemäß der Richtlinie 2013/36/EU \
  zugelassen sind, noch für andere Finanzinstitute, die nach nationalem Recht einer gleichwertigen \
  Zulassungs- und Aufsichtsregelung unterliegen."

def art32_1_4 : Zitat := zitat "02014L0017-20231230" "Art. 32 Abs. 1–4"
  "(1) Die Zulassung eines Kreditvermittlers durch die zuständige Behörde seines \
  Herkunftsmitgliedstaats gemäß Artikel 29 Absatz 1 gilt für das gesamte Gebiet der Union, ohne \
  dass eine weitere Zulassung durch die zuständigen Behörden der Aufnahmemitgliedstaaten für die \
  von der Zulassung erfasste Ausübung von Tätigkeiten oder Erbringung von Dienstleistungen \
  erforderlich ist, sofern die Zulassung sich auf die Tätigkeiten erstreckt, die der \
  Kreditvermittler in den Aufnahmemitgliedstaaten auszuüben beabsichtigt. Kreditvermittler dürfen \
  ihre Dienstleistungen jedoch nicht im Zusammenhang mit Kreditverträgen erbringen, die den \
  Verbrauchern von Nichtkreditinstituten in einem Mitgliedstaat angeboten werden, in dem derartige \
  Nichtkreditinstitute nicht tätig werden dürfen. (2) Benannte Vertreter, die in Mitgliedstaaten \
  benannt sind, die von der Möglichkeit gemäß Artikel 31 Gebrauch machen, dürfen einige oder alle \
  der in Artikel 4 Nummer 5 genannten Kreditvermittlungstätigkeiten nicht in Mitgliedstaaten \
  ausüben und Beratungsdienstleistungen nicht in Mitgliedstaaten erbringen, in denen derartige \
  benannte Vertreter nicht tätig werden dürfen. (3) Jeder zugelassene Kreditvermittler, der \
  erstmalig in einem oder mehreren Mitgliedstaaten im Rahmen des freien Dienstleistungsverkehrs \
  oder im Rahmen der Errichtung einer Zweigniederlassung tätig werden will, teilt dies den \
  zuständigen Behörden des Herkunftsmitgliedstaats mit. Innerhalb eines Monats nach ihrer \
  Unterrichtung teilen diese zuständigen Behörden den zuständigen Behörden der \
  Aufnahmemitgliedstaaten die Absicht des Kreditvermittlers mit und informieren gleichzeitig den \
  betreffenden Kreditvermittler darüber, dass eine entsprechende Mitteilung erfolgt ist. Sie \
  unterrichten die zuständigen Behörden der betreffenden Aufnahmemitgliedstaaten über die \
  Kreditgeber, an die der Kreditvermittler gebunden ist, und darüber, ob die Kreditgeber \
  unbeschränkt und vorbehaltlos für das Handeln des Kreditvermittlers haften. Der \
  Aufnahmemitgliedstaat nutzt die vom Herkunftsmitgliedstaat erhaltenen Informationen dazu, die \
  erforderlichen Angaben in sein Register einzutragen. Der Kreditvermittler kann seine Tätigkeit \
  einen Monat nach dem Zeitpunkt aufnehmen, zu dem er von den zuständigen Behörden des \
  Herkunftsmitgliedstaats von der Mitteilung nach Unterabsatz 2 unterrichtet worden ist. (4) Bevor \
  die Zweigniederlassung eines Kreditvermittlers ihre Tätigkeit aufnimmt oder innerhalb von zwei \
  Monaten nach Eingang der in Absatz 3 Unterabsatz 2 genannten Mitteilung, treffen die zuständigen \
  Behörden des Aufnahmemitgliedstaats die Vorbereitungen für die Beaufsichtigung des \
  Kreditvermittlers gemäß Artikel 34, und sie teilen dem Kreditvermittler erforderlichenfalls die \
  Bedingungen mit, die in Bereichen, die nicht durch das Unionsrecht harmonisiert sind, für die \
  Ausübung dieser Tätigkeiten im Aufnahmemitgliedstaat gelten."

def art33_1_2 : Zitat := zitat "02014L0017-20231230" "Art. 33 Abs. 1 Buchst. a"
  "(1) Die zuständige Behörde des Herkunftsmitgliedstaats kann die Zulassung, die einem \
  Kreditvermittler gemäß Artikel 29 erteilt wurde, entziehen, wenn dieser Kreditvermittler a) \
  ausdrücklich auf die Zulassung verzichtet oder in den sechs vorhergehenden Monaten keine \
  Kreditvermittlungstätigkeit gemäß Artikel 4 Nummer 5 ausgeübt hat und keine \
  Beraterdienstleistungen erbracht hat, es sei denn, der betreffende Mitgliedstaat sieht in diesen \
  Fällen das Erlöschen der Zulassung vor,"

def art33_2 : Zitat := zitat "02014L0017-20231230" "Art. 33 Abs. 2"
  "(2) Wird einem Kreditvermittler die Zulassung durch die zuständige Behörde des \
  Herkunftsmitgliedstaats entzogen, so setzt diese die zuständigen Behörden des \
  Aufnahmemitgliedstaats bzw. der Aufnahmemitgliedstaaten so schnell wie möglich, spätestens \
  jedoch innerhalb von 14 Tagen, auf geeignetem Wege hiervon in Kenntnis."

def art36_4_und_37 : Zitat := zitat "02014L0017-20231230" "Art. 36 Abs. 4"
  "(4) Eine zuständige Behörde kann ein Ersuchen auf Zusammenarbeit bei der Durchführung einer \
  Ermittlung oder einer Überwachung oder auf Austausch von Informationen gemäß Absatz 3 nur \
  ablehnen, wenn a) die Ermittlung, Überprüfung vor Ort, Überwachung oder Austausch der \
  Informationen die Souveränität, die Sicherheit oder die öffentliche Ordnung des ersuchten \
  Mitgliedstaats beeinträchtigen könnte; b) aufgrund derselben Handlungen und gegen dieselben \
  Personen bereits ein Verfahren vor einem Gericht des ersuchten Mitgliedstaats anhängig ist; c) \
  im ersuchten Mitgliedstaat gegen die betreffenden Personen aufgrund derselben Handlungen bereits \
  ein rechtskräftiges Urteil ergangen ist."

def art38_1_2 : Zitat := zitat "02014L0017-20231230" "Art. 38 Abs. 1–2"
  "(1) Die Mitgliedstaaten legen die Sanktionen fest, die bei einem Verstoß gegen die aufgrund \
  dieser Richtlinie erlassenen einzelstaatlichen Vorschriften zu verhängen sind, und treffen alle \
  erforderlichen Maßnahmen, um deren Durchführung zu gewährleisten. Diese Sanktionen müssen \
  wirksam, verhältnismäßig und abschreckend sein. (2) Die Mitgliedstaaten sehen vor, dass die \
  zuständige Behörde jede im Verwaltungsverfahren zu erlassende Sanktion, die bei einem Verstoß \
  gegen die nach dieser Richtlinie erlassenen Vorschriften verhängt wird, bekannt machen kann, \
  sofern eine solche Bekanntgabe die Stabilität der Finanzmärkte nicht ernstlich gefährdet und den \
  Beteiligten keinen unverhältnismäßig hohen Schaden zufügt."

def art39_1_2 : Zitat := zitat "02014L0017-20231230" "Art. 39 Abs. 1–2"
  "(1) Die Mitgliedstaaten stellen sicher, dass geeignete und wirksame Beschwerde- und \
  Rechtsbehelfsverfahren bestehen zur außergerichtlichen Beilegung von Streitigkeiten von \
  Verbrauchern mit Kreditgebern, Kreditvermittlern und benannten Vertretern im Zusammenhang mit \
  Kreditverträgen, gegebenenfalls unter Inanspruchnahme bereits bestehender Einrichtungen. Die \
  Mitgliedstaaten stellen sicher, dass diese Verfahren für Kreditgeber und Kreditvermittler \
  anwendbar sind und die Tätigkeiten der benannten Vertreter abdecken. (2) Die Mitgliedstaaten \
  verpflichten die für die außergerichtliche Beilegung von Streitigkeiten von Verbrauchern \
  zuständigen Einrichtungen zur Zusammenarbeit, so dass grenzüberschreitende Rechtsstreitigkeiten \
  über Kreditverträge beigelegt werden können."

def art41_unabdingbarkeit : Zitat := zitat "02014L0017-20231230" "Art. 41 Buchst. a–b (Auszug)"
  "Die Mitgliedstaaten stellen sicher, dass a) Verbraucher auf die Rechte, die ihnen mit den \
  nationalen Vorschriften eingeräumt werden, die zur Umsetzung dieser Richtlinie erlassen wurden, \
  nicht verzichten können; b) die Vorschriften, die sie zur Umsetzung dieser Richtlinie \
  verabschieden, nicht durch eine besondere Gestaltung der Verträge in einer Weise umgangen \
  werden können, durch die Verbrauchern der durch diese Richtlinie gewährte Schutz entzogen wird,"

def art42_1_2 : Zitat := zitat "02014L0017-20231230" "Art. 42 Abs. 1–2"
  "(1) Die Mitgliedstaaten erlassen und veröffentlichen bis spätestens 21. März 2016 die Rechts- \
  und Verwaltungsvorschriften, die erforderlich sind, um dieser Richtlinie nachzukommen. Sie \
  teilen der Kommission unverzüglich den Wortlaut dieser Vorschriften mit. (2) Die Mitgliedstaaten \
  wenden die in Absatz 1 genannten Vorschriften ab dem 21. März 2016 an. Bis zum 1. Juli 2018 \
  beschließen und veröffentlichen die Mitgliedstaaten die erforderlichen Vorschriften zur \
  Erfüllung von Artikel 13 Absatz 1 Unterabsatz 2 Buchstabe ea und teilen sie der Kommission mit. \
  Sie wenden diese Vorschriften ab dem 1. Juli 2018 an."

def art43_1_3 : Zitat := zitat "02014L0017-20231230" "Art. 43 Abs. 1–3"
  "(1) Diese Richtlinie gilt nicht für vor dem 21. März 2016 bereits bestehende Kreditverträge. \
  Artikel 13 Absatz 1 Unterabsatz 2 Buchstabe ea findet keine Anwendung auf vor dem 1. Juli 2018 \
  bereits bestehende Kreditverträge. (2) Kreditvermittler, die die Kreditvermittlungstätigkeiten \
  gemäß Artikel 4 Nummer 5 bereits vor dem 21. März 2016 ausgeübt haben und die noch nicht gemäß \
  den Bedingungen im nationalen Recht des Herkunftsmitgliedstaats zur Umsetzung dieser Richtlinie \
  zugelassen sind, können diese Tätigkeiten im Einklang mit dem nationalen Recht bis 21. März 2017 \
  weiter ausüben. Stützt sich ein Kreditvermittler auf diese Ausnahmeregelung, so darf er die \
  Tätigkeiten nur innerhalb seines Herkunftsmitgliedstaats ausüben, sofern er nicht auch die \
  erforderlichen rechtlichen Anforderungen der Aufnahmemitgliedstaaten erfüllt. (3) Kreditgeber, \
  Kreditvermittler oder benannte Vertreter, die vor dem 20. März 2014 von dieser Richtlinie \
  geregelte Tätigkeiten ausgeübt haben, kommen den einzelstaatlichen Rechtsvorschriften zur \
  Umsetzung des Artikels 9 spätestens bis zum 21. März 2017 nach."

/-- Redaktioneller Fehlverweis in Anhang II Teil B Abschnitt 14 Nr. 2 MCD: Verweist auf den nicht
    existenten „Artikel 3 Absatz 3 Buchstabe g“ der RL 2002/65/EG (gemeint: Art. 3 Abs. 1 Nr. 3
    Buchst. g RL 2002/65/EG → seit 19. 6. 2026 Art. 16a Abs. 1 Buchst. u VRRL). -/
def anhangII_B_14_2_fehlverweis : Zitat := zitat "02014L0017-20231230" "Anhang II Teil B Abschnitt 14 Nr. 2"
  "(2) Beabsichtigt der Kreditgeber, während der Vertragslaufzeit mit dem Verbraucher in einer \
  anderen Sprache als der des ESIS-Merkblatts zu kommunizieren, wird dies ebenfalls erwähnt und \
  die Sprache angegeben, in der kommuniziert werden soll. Die Bestimmungen des Artikels 3 Absatz \
  1 sowie des Artikels 3 Absatz 3 Buchstabe g der Richtlinie 2002/65/EG bleiben hiervon unberührt."

/-- Cross-Act-Zitat VRRL (`02011L0083-20260927`) Art. 16b Abs. 6–7 Buchst. a–b: Ausdrücklicher
    Sektorvorrang zugunsten von Art. 14 Abs. 6 MCD (auch bei reiner Bedenkzeit!) und anderer
    Sektorrechtsakte (wie Art. 14 CCD1 / Art. 26 CCD2) sowie eigenständige mitgliedstaatliche
    Wahlrechte für nach Art. 3 Abs. 2 MCD (Buchst. a) bzw. nach Art. 2 Abs. 2 CCD2 (Buchst. b)
    ausgenommene Fernabsatz-Kreditverträge. -/
def vrrl_art16b_6_7_sektorvorrang : Zitat := zitat "02011L0083-20260927" "Art. 16b Abs. 6–7"
  "(6) Enthält ein anderer Unionsrechtsakt, der spezifische Finanzdienstleistungen regelt, \
  Vorschriften über das Widerrufsrecht, so gelten für diese spezifischen Finanzdienstleistungen \
  nur die Vorschriften über das Widerrufsrecht in dem genannten Unionsrechtsakt, sofern in dem \
  anderen Unionsrechtsakt nichts anderes bestimmt ist. Dürfen die Mitgliedstaaten nach diesem \
  anderen Unionsrechtsakt zwischen dem Widerrufsrecht und einer Alternative, beispielsweise einer \
  Bedenkzeit, wählen, so gelten für diese spezifischen Finanzdienstleistungen nur die \
  entsprechenden Vorschriften dieses Unionsrechtsakts, sofern in dem anderen Unionsrechtsakt \
  nichts anderes bestimmt ist. (7) Abweichend von diesem Artikel können die Mitgliedstaaten \
  stattdessen in Bezug auf das Widerrufsrecht oder eine Bedenkzeit beschließen, die folgenden \
  Bestimmungen auf die nachstehend genannten Finanzdienstleistungen anzuwenden: a) Artikel 14 \
  Absatz 6 der Richtlinie 2014/17/EU des Europäischen Parlaments und des Rates ( 9 ) auf \
  Kreditverträge, die nach Artikel 3 Absatz 2 der genannten Richtlinie von deren Anwendungsbereich \
  ausgenommen sind, und b) die Artikel 26 und 27 der Richtlinie (EU) 2023/2225 des Europäischen \
  Parlaments und des Rates ( 10 ) auf Kreditverträge, die nach Artikel 2 Absatz 2 der genannten \
  Richtlinie von deren Anwendungsbereich ausgenommen sind."

/-- Cross-Act-Zitat Verbandsklagen-RL (`02020L1828-20260802`) **Anhang I Nr. `(45)`**:
    Vollständige Erfassung der gesamten RL 2014/17/EU (Nr. `(48)` ist dagegen MiFID II
    RL 2014/65/EU!). Hinweis: Der amtliche Konsolidierungstext enthält das kyrillische `Е` in
    „2014/17/ЕU“. -/
def verbandsklagen_anhangI_nr45_mcd : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (45)"
  "(45) Richtlinie 2014/17/ЕU des Europäischen Parlaments und des Rates vom 4. Februar 2014 über \
  Wohnimmobilienkreditverträge für Verbraucher und zur Änderung der Richtlinien 2008/48/EG und \
  2013/36/EU und der Verordnung (EU) Nr. 1093/2010 (ABl. L 60 vom 28.2.2014, S. 34)."

/-! ## 1. Kreditvermittler-Zulassung, EU-Pass, Behörden, Sanktionen, ADR und Stichtage (Art. 5, 29–43) -/

/-- Art. 29 Abs. 1, 8, 9: Akteurskategorie zur Prüfung der Zulassungspflicht als Kreditvermittler. -/
inductive VermittlerStatusArt29 where
  /-- Regulärer Kreditvermittler → zwingende Zulassung durch Herkunftsbehörde erforderlich. -/
  | regulaererKreditvermittler
  /-- Benannter Vertreter nach Art. 31 in einem Mitgliedstaat, der benannte Vertreter zulässt
      (keine eigene Art.-29-Zulassung erforderlich). -/
  | benannterVertreterArt31 (msZulaesstBenannteVertreter : Bool)
  /-- Gelegentliche Vermittlungstätigkeit im Rahmen eines regulierten Berufs (fakultative
      MS-Ausnahme nach Art. 29 Abs. 8). -/
  | gelegentlichRegulierterBeruf (msAusnahmeAbs8Aktiv : Bool)
  /-- Gemäß RL 2013/36/EU (CRD IV) zugelassenes Kreditinstitut oder gleichwertig beaufsichtigtes
      Finanzinstitut (Art. 29 Abs. 9: Art. 29 gilt nicht!). -/
  | crdKreditOderFinanzinstitut
deriving DecidableEq, Repr

/-- Art. 29: Besteht eine Zulassungspflicht als Kreditvermittler nach Art. 29 Abs. 1? -/
def zulassungspflichtKreditvermittlerArt29 : VermittlerStatusArt29 → Bool
  | .regulaererKreditvermittler => true
  | .benannterVertreterArt31 erlaubt => !erlaubt
  | .gelegentlichRegulierterBeruf msAusnahme => !msAusnahme
  | .crdKreditOderFinanzinstitut => false

/-- Sachverhalt zur Prüfung des grenzüberschreitenden **EU-Passes** nach Art. 32 Abs. 1–4. -/
structure EuPassAnfrageArt32 where
  /-- Ist der Kreditvermittler im Herkunftsmitgliedstaat nach Art. 29 Abs. 1 für die beabsichtigten
      Tätigkeiten zugelassen? -/
  imHerkunftsMsZugelassenFuerTaetigkeit : Bool
  /-- Handelt es sich um einen benannten Vertreter (Art. 32 Abs. 2)? -/
  istBenannterVertreter : Bool
  /-- Sind benannte Vertreter im Aufnahmemitgliedstaat tätig werden zu dürfen berechtigt? -/
  aufnahmeMsErlaubtBenannteVertreter : Bool
  /-- Betrifft die Vermittlung Kreditverträge eines Nichtkreditinstituts (Art. 32 Abs. 1 Satz 2)? -/
  vermitteltFuerNichtkreditinstitut : Bool
  /-- Dürfen solche Nichtkreditinstitute im Aufnahmemitgliedstaat tätig werden? -/
  aufnahmeMsErlaubtNichtkreditinstitute : Bool
  /-- Wurde die Herkunftsbehörde unterrichtet und sind seit deren Unterrichtung über die
      Mitteilung an den Aufnahmemitgliedstaat mindestens `monateNachUnterrichtung ≥ 1` vergangen
      (Art. 32 Abs. 3 UAbs. 3)? -/
  herkunftsBehoerdeHatMitteilungBestaetigt : Bool
  monateNachUnterrichtung : Nat
deriving DecidableEq, Repr

/-- Art. 32 Abs. 1–3: Darf der Kreditvermittler bzw. benannte Vertreter die grenzüberschreitende
    Tätigkeit im Aufnahmemitgliedstaat ohne zusätzliche Zulassung aufnehmen? -/
def euPassTaetigkeitZulaessigArt32 (a : EuPassAnfrageArt32) : Bool :=
  a.imHerkunftsMsZugelassenFuerTaetigkeit &&
  (!a.istBenannterVertreter || a.aufnahmeMsErlaubtBenannteVertreter) &&
  (!a.vermitteltFuerNichtkreditinstitut || a.aufnahmeMsErlaubtNichtkreditinstitute) &&
  a.herkunftsBehoerdeHatMitteilungBestaetigt &&
  a.monateNachUnterrichtung ≥ fristTaetigkeitsaufnahmeMonateArt32Abs3

/-- Art. 32 Abs. 3 UAbs. 2 & Abs. 4 sowie Art. 33 Abs. 1–2: Prüft die Behörden- und
    Entzugsfristen im Kreditvermittler-Regime. -/
def behoerdenMitteilungFristgerechtArt32Abs3 (monate : Nat) : Bool :=
  monate ≤ fristPassMitteilungMonateArt32Abs3

def zweigniederlassungVorbereitungFristgerechtArt32Abs4 (monate : Nat) : Bool :=
  monate ≤ fristZweigniederlassungVorbereitungMonateArt32Abs4

def entzugWegenUntaetigkeitMoeglichArt33Abs1a (monateOhneTaetigkeit : Nat) : Bool :=
  monateOhneTaetigkeit ≥ untaetigkeitEntzugMonateArt33Abs1a

def entzugMitteilungFristgerechtArt33Abs2 (tage : Nat) : Bool :=
  tage ≤ fristEntzugMitteilungTageArt33Abs2

/-- Art. 5 Abs. 1: Darf die Stelle als zuständige Behörde für die Durchsetzung der MCD benannt
    werden? (Muss staatlich oder gesetzlich anerkannt sein und darf weder Kreditgeber noch
    Kreditvermittler noch benannter Vertreter sein.) -/
inductive BehoerdenStellungArt5 where
  | staatlicheOderAnerkannteStelle
  | kreditgeberOderVermittlerOderVertreter
  | nichtAnerkanntePrivateStelle
deriving DecidableEq, Repr

def behoerdeZulaessigArt5 (stellung : BehoerdenStellungArt5)
    (ermittlungsUndDurchsetzungsbefugnisse : Bool) : Bool :=
  stellung == .staatlicheOderAnerkannteStelle && ermittlungsUndDurchsetzungsbefugnisse

/-- Art. 38 Abs. 2: Darf die zuständige Behörde eine Verwaltungssanktion bekannt machen? -/
def sanktionBekanntmachungZulaessigArt38Abs2
    (gefaehrdetFinanzmarktstabilitaetErnstlich : Option Bool)
    (fuegtUnverhaeltnismaessigHohenSchadenZu : Option Bool) : Ergebnis :=
  ergebnisUnd (ergebnisNicht (vonOption gefaehrdetFinanzmarktstabilitaetErnstlich))
    (ergebnisNicht (vonOption fuegtUnverhaeltnismaessigHohenSchadenZu))

/-- Art. 39 Abs. 1: Besteht Zugang zu außergerichtlichen Beschwerde- und Rechtsbehelfsverfahren? -/
def adrZugangArt39 (istVerbraucher : Bool)
    (gegnerIstKreditgeberVermittlerOderVertreter : Bool)
    (streitImZusammenhangMitKreditvertrag : Bool) : Bool :=
  istVerbraucher && gegnerIstKreditgeberVermittlerOderVertreter &&
    streitImZusammenhangMitKreditvertrag

/-- **Sprachfassungslesart zu Art. 43 Abs. 1 UAbs. 1 (Stichtag 21. März 2016):**
    * DE („vor dem 21. März 2016 bereits bestehende Kreditverträge“) und EN („existing before
      21 March 2016“): Altverträge sind nur Verträge mit Abschluss `< 20160321`; ein am `21. 3. 2016`
      geschlossener Vertrag fällt bereits unter die MCD (im Einklang mit Art. 42 Abs. 2 „ab dem
      21. März 2016“).
    * FR („contrats de crédit en cours au 21 mars 2016“): Wortlaut erfasst auch am `21. 3. 2016`
      bestehende Verträge (`≤ 20160321`), sodass die MCD erst ab dem `22. 3. 2016` (`20160322`)
      unstreitig greift. -/
inductive LesartStichtag20160321 where
  | deEnVorDem21Maerz2016
  | frEnCoursAu21Mars2016
deriving DecidableEq, Repr

/-- Art. 42 Abs. 2 & Art. 43 Abs. 1 UAbs. 1: Findet die MCD zeitlich auf einen am `abschlussDatum`
    geschlossenen Kreditvertrag Anwendung? -/
def mcdZeitlichAnwendbarArt43 (lesart : LesartStichtag20160321) (abschlussDatum : DatumZahl) : Bool :=
  match lesart with
  | .deEnVorDem21Maerz2016 => abschlussDatum ≥ stichtagUmsetzungMcdArt42
  | .frEnCoursAu21Mars2016 => abschlussDatum > stichtagUmsetzungMcdArt42

/-- Art. 43 Abs. 1 UAbs. 2 (VO (EU) 2016/1011): Findet Art. 13 Abs. 1 Buchst. ea (Referenzwerte)
    zeitlich auf einen am `abschlussDatum` geschlossenen Vertrag Anwendung (in DE, EN und FR
    übereinstimmend „vor dem 1. Juli 2018“ / „before 1 July 2018“ / „avant le 1er juillet 2018“)? -/
def referenzwertPflichtAnwendbarArt43Abs1Uabs2 (abschlussDatum : DatumZahl) : Bool :=
  abschlussDatum ≥ stichtagReferenzwerteArt13Abs1ea

/-- Art. 43 Abs. 2: Darf ein vor dem `21. 3. 2016` tätiger, noch nicht nach MCD zugelassener
    Kreditvermittler am Datum `datum` noch aufgrund der Übergangsregelung (bis `21. 3. 2017`)
    tätig sein?
    Grundsätzlich nur innerhalb seines Herkunftsmitgliedstaats (kein EU-Pass), **es sei denn**,
    er erfüllt auch die erforderlichen rechtlichen Anforderungen des Aufnahmemitgliedstaats
    (Art. 43 Abs. 2 Satz 2 letzter Halbsatz). -/
def altvermittlerUebergangZulaessigArt43Abs2 (taetigVor21Maerz2016 : Bool)
    (nurImHerkunftsMs : Bool)
    (erfuelltRechtlicheAnforderungenAufnahmeMs : Bool)
    (datum : DatumZahl) : Bool :=
  taetigVor21Maerz2016 &&
  (nurImHerkunftsMs || erfuelltRechtlicheAnforderungenAufnahmeMs) &&
  datum ≤ stichtagUebergangVermittlerUndArt9

/-- Veraltete Referenzrichtlinien in `02014L0017-20231230` mit gesetzlichen Umleitungsnormen
    (Rechtsaktsebene; für die normgenaue Zuordnung einschl. Anhang-II-Fehlverweis siehe
    `McdVerweisStelle` und `loeseNormVerweisInMcd`). -/
inductive McdVeralteterVerweis where
  /-- Art. 3 Abs. 3 Buchst. a & e, Art. 4 Nr. 1, 12, 13, 14, 16, 18 → RL 2008/48/EG (CCD1),
      ab `20261120` umgeleitet auf RL (EU) 2023/2225 (CCD2) via Art. 47 UAbs. 4 & Anhang IV. -/
  | rl2008_48_ccd1
  /-- Art. 14 Abs. 6 UAbs. 6, Abs. 7 & 10, Anhang II Teil B → RL 2002/65/EG,
      ab `20260619` umgeleitet auf RL 2011/83/EU Kap. IIIa (Art. 16a–16e) via Art. 3 RL (EU) 2023/2673. -/
  | rl2002_65_finanzFernabsatz
  /-- Art. 18 Abs. 5 Buchst. b & Abs. 7, Art. 20 Abs. 5, Art. 21 Abs. 3 → RL 95/46/EG,
      ab `20180525` umgeleitet auf VO (EU) 2016/679 (DSGVO) via Art. 94 Abs. 2 DSGVO. -/
  | rl95_46_datenschutz
deriving DecidableEq, Repr

/-- Aktueller Zielrechtsakt eines veralteten Richtlinienverweises in der MCD am Kalenderdatum `datum`. -/
def zielnormVerweisInMcd (v : McdVeralteterVerweis) (datum : DatumZahl) : String :=
  match v with
  | .rl2008_48_ccd1 =>
    if datum ≥ stichtagCcd2Umleitung then
      "RL (EU) 2023/2225 (CCD2, Art. 47 UAbs. 4 & Anhang IV Umleitung)"
    else
      "RL 2008/48/EG (CCD1)"
  | .rl2002_65_finanzFernabsatz =>
    if datum ≥ stichtagVrrlFinanzFernabsatzUmleitung then
      "RL 2011/83/EU Kap. IIIa Art. 16a–16e (VRRL, Art. 3 & Anhang RL (EU) 2023/2673 Umleitung)"
    else
      "RL 2002/65/EG (Finanzdienstleistungen im Fernabsatz)"
  | .rl95_46_datenschutz =>
    if datum ≥ stichtagDsgvoUmleitung then
      "VO (EU) 2016/679 (DSGVO, Art. 94 Abs. 2 Umleitung)"
    else
      "RL 95/46/EG (Datenschutzrichtlinie)"

/-- Konkrete Verweisstellen innerhalb der MCD auf aufgehobene Unionsrechtsakte zur normgenauen
    Ausweisung der gesetzlichen Umleitungsziele (einschließlich des eigenständigen redaktionellen
    Fehlverweises in Anhang II Teil B Abschnitt 14 Nr. 2 MCD). -/
inductive McdVerweisStelle where
  /-- Art. 3 Abs. 3 Buchst. a MCD: Art. 4 & 5 sowie Anhänge II & III RL 2008/48/EG
      → ab `20261120` über Art. 47 UAbs. 4 & Anhang IV CCD2 präzise **Art. 8**, **Art. 10 Abs. 1,
      3 und 5–9**, **Art. 12 Abs. 1 Buchst. a–c und Abs. 2** sowie **Anhänge I–II RL (EU) 2023/2225**
      (ohne Art. 11, der Art. 6 CCD1 entspricht). -/
  | art3Abs3aCcdInfoUndAnhaenge
  /-- Art. 3 Abs. 3 Buchst. e MCD: Art. 2 Abs. 5 RL 2008/48/EG → ab `20261120` **Art. 2 Abs. 6 CCD2**. -/
  | art3Abs3eMitgliederOrganisation
  /-- Art. 4 Nr. 1 MCD: Art. 3 Buchst. a RL 2008/48/EG → ab `20261120` **Art. 3 Nr. 1 CCD2**. -/
  | art4Nr1Verbraucherbegriff
  /-- Art. 14 Abs. 6 UAbs. 6 MCD: Art. 6 RL 2002/65/EG → ab `20260619` **Art. 16b VRRL**. -/
  | art14Abs6Uabs6FernabsatzWiderruf
  /-- Art. 14 Abs. 7 MCD: Art. 3 Abs. 1 & Art. 5 Abs. 1 RL 2002/65/EG
      → ab `20260619` nach Anhang RL (EU) 2023/2673 **Art. 16a Abs. 1** (für Art. 3 Abs. 1) sowie
      **Art. 16a Abs. 1 UAbs. 1, Abs. 5 und Abs. 6 UAbs. 1 VRRL** (für Art. 5 Abs. 1). -/
  | art14Abs7FernabsatzVorvertrag
  /-- **Redaktioneller Fehlverweis in Anhang II Teil B Abschnitt 14 Nr. 2 MCD:**
      Zitiert den nicht existenten „Art. 3 Abs. 3 Buchst. g RL 2002/65/EG“; die Sprachinformation
      stand in **Art. 3 Abs. 1 Nr. 3 Buchst. g RL 2002/65/EG** und entspricht ab `20260619`
      **Art. 16a Abs. 1 Buchst. u VRRL** (RL 2011/83/EU). -/
  | anhangIITeilBAbschnitt14Nr2SpracheFehlverweis
  /-- Art. 18 Abs. 5 Buchst. b MCD: Art. 10 RL 95/46/EG → ab `20180525` **Art. 13 DSGVO**. -/
  | art18Abs5bDatenschutzVorabinfo
deriving DecidableEq, Repr

/-- Strukturiertes Ergebnis der normgenauen Verweisauflösung (trennt formale Umleitung von
    redaktionellen Fehlverweisen im Primärtext der MCD). -/
structure NormVerweisZielMcd where
  /-- Wörtlich zitierte Altnorm in `02014L0017-20231230`. -/
  zitierteAltnorm : String
  /-- Maßgebliche Zielnorm auf Artikelebene am Prüfdatum `datum`. -/
  zielnorm : String
  /-- Liegt im Wortlaut der MCD selbst ein redaktioneller Fehlverweis vor? -/
  redaktionellerFehlverweis : Bool
  /-- Inhaltlich zutreffende Altnorm bei redaktionellem Fehlverweis (sonst `none`). -/
  inhaltlicheAltnormBeiFehlverweis : Option String
deriving DecidableEq, Repr

/-- Normgenaue Auflösung der sieben zentralen Verweisstellen in der MCD zum Datum `datum`
    (einschließlich Art. 3 Abs. 3 Buchst. a → Anhang IV CCD2 und Anhang II Teil B Abschnitt 14 Nr. 2
    Fehlverweis → Art. 3 Abs. 1 Nr. 3 Buchst. g RL 2002/65/EG → Art. 16a Abs. 1 Buchst. u VRRL). -/
def loeseNormVerweisInMcd (s : McdVerweisStelle) (datum : DatumZahl) : NormVerweisZielMcd :=
  match s with
  | .art3Abs3aCcdInfoUndAnhaenge =>
    { zitierteAltnorm := "Art. 4 und 5 sowie Anhänge II und III RL 2008/48/EG"
    , zielnorm :=
        if datum ≥ stichtagCcd2Umleitung then
          "Art. 8, Art. 10 Abs. 1, 3 und 5–9, Art. 12 Abs. 1 Buchst. a–c und Abs. 2 sowie Anhänge I–II RL (EU) 2023/2225 (CCD2, Art. 47 UAbs. 4 & Anhang IV)"
        else
          "Art. 4 und 5 sowie Anhänge II und III RL 2008/48/EG (CCD1)"
    , redaktionellerFehlverweis := false
    , inhaltlicheAltnormBeiFehlverweis := none }
  | .art3Abs3eMitgliederOrganisation =>
    { zitierteAltnorm := "Art. 2 Abs. 5 RL 2008/48/EG"
    , zielnorm :=
        if datum ≥ stichtagCcd2Umleitung then
          "Art. 2 Abs. 6 RL (EU) 2023/2225 (CCD2, Art. 47 UAbs. 4 & Anhang IV)"
        else
          "Art. 2 Abs. 5 RL 2008/48/EG (CCD1)"
    , redaktionellerFehlverweis := false
    , inhaltlicheAltnormBeiFehlverweis := none }
  | .art4Nr1Verbraucherbegriff =>
    { zitierteAltnorm := "Art. 3 Buchst. a RL 2008/48/EG"
    , zielnorm :=
        if datum ≥ stichtagCcd2Umleitung then
          "Art. 3 Nr. 1 RL (EU) 2023/2225 (CCD2, Art. 47 UAbs. 4 & Anhang IV)"
        else
          "Art. 3 Buchst. a RL 2008/48/EG (CCD1)"
    , redaktionellerFehlverweis := false
    , inhaltlicheAltnormBeiFehlverweis := none }
  | .art14Abs6Uabs6FernabsatzWiderruf =>
    { zitierteAltnorm := "Art. 6 RL 2002/65/EG"
    , zielnorm :=
        if datum ≥ stichtagVrrlFinanzFernabsatzUmleitung then
          "Art. 16b RL 2011/83/EU (VRRL, Art. 3 & Anhang RL (EU) 2023/2673)"
        else
          "Art. 6 RL 2002/65/EG"
    , redaktionellerFehlverweis := false
    , inhaltlicheAltnormBeiFehlverweis := none }
  | .art14Abs7FernabsatzVorvertrag =>
    { zitierteAltnorm := "Art. 3 Abs. 1 und Art. 5 Abs. 1 RL 2002/65/EG"
    , zielnorm :=
        if datum ≥ stichtagVrrlFinanzFernabsatzUmleitung then
          "Art. 16a Abs. 1 (für Art. 3 Abs. 1) sowie Art. 16a Abs. 1 UAbs. 1, Abs. 5 und Abs. 6 UAbs. 1 (für Art. 5 Abs. 1) RL 2011/83/EU (VRRL, Art. 3 & Anhang RL (EU) 2023/2673)"
        else
          "Art. 3 Abs. 1 und Art. 5 Abs. 1 RL 2002/65/EG"
    , redaktionellerFehlverweis := false
    , inhaltlicheAltnormBeiFehlverweis := none }
  | .anhangIITeilBAbschnitt14Nr2SpracheFehlverweis =>
    { zitierteAltnorm := "Art. 3 Abs. 3 Buchst. g RL 2002/65/EG (existiert nicht)"
    , zielnorm :=
        if datum ≥ stichtagVrrlFinanzFernabsatzUmleitung then
          "Art. 16a Abs. 1 Buchst. u RL 2011/83/EU (VRRL, Entsprechung zu Art. 3 Abs. 1 Nr. 3 Buchst. g RL 2002/65/EG)"
        else
          "Art. 3 Abs. 1 Nr. 3 Buchst. g RL 2002/65/EG (inhaltliche Sprachnorm statt nicht existentem Art. 3 Abs. 3 Buchst. g)"
    , redaktionellerFehlverweis := true
    , inhaltlicheAltnormBeiFehlverweis := some "Art. 3 Abs. 1 Nr. 3 Buchst. g RL 2002/65/EG" }
  | .art18Abs5bDatenschutzVorabinfo =>
    { zitierteAltnorm := "Art. 10 RL 95/46/EG"
    , zielnorm :=
        if datum ≥ stichtagDsgvoUmleitung then
          "Art. 13 VO (EU) 2016/679 (DSGVO, Art. 94 Abs. 2 DSGVO)"
        else
          "Art. 10 RL 95/46/EG"
    , redaktionellerFehlverweis := false
    , inhaltlicheAltnormBeiFehlverweis := none }

/-! ## Live-Cross-Act-Brücke 1: MCD × `EuLawLean.Verbraucherkredit` (CCD2 RL (EU) 2023/2225) -/

/-- Vergleichendes Anwendungsprofil eines Verbraucherkredits unter **MCD (RL 2014/17/EU)** und
    **CCD2 (RL (EU) 2023/2225)** über Live-Aufruf von `Verbraucherkredit.pruefeAnwendungsbereich`. -/
structure AbgrenzungMcdVsCcd2 where
  mcdErgebnis : AnwendungsbereichErgebnisArt3
  ccd2Ergebnis : EuLawLean.Verbraucherkredit.AnwendungsbereichErgebnis
deriving DecidableEq, Repr

/-- Live-Projektion eines regulären Verbraucherkredits in beide Richtlinien (MCD Art. 3 Abs. 1 &
    Abs. 3 Buchst. a vs. CCD2 Art. 2 Abs. 2 Buchst. a–c & Abs. 3 bzw. für Abschlüsse vor dem
    `20. 11. 2026` Übergangsfortgeltung von **CCD1 RL 2008/48/EG** nach Art. 47 UAbs. 2 CCD2).
    Trennt die Besicherungsart (`ImmobilienBesicherungArt`: Wohnimmobilie vs. Nichtwohnimmobilie vs.
    unbesichert) und den Immobilienerwerbszweck (`ImmobilienErwerbsZweckArt3`: Wohnimmobilie vs.
    sonstiges Gebäude/Grundstück vs. kein Immobilienerwerb) sauber zwischen MCD und CCD1/CCD2. -/
def vergleicheGeltungMcdVsCcd2 (betragEur : Nat) (besicherung : ImmobilienBesicherungArt)
    (erwerbsZweck : ImmobilienErwerbsZweckArt3) (msTeilAusnahmeAbs3aAktiv : Bool)
    (zweckRenovierungWohnimmobilie : Bool) (abschlussDatum : DatumZahl) : AbgrenzungMcdVsCcd2 :=
  let mcdFall : GeltungsAnfrageArt3 :=
    { rechtsformKunde := .natuerlichePerson
    , zweckKunde := .reinPrivat
    , kreditgeberGewerblich := true
    , besicherung := besicherung
    , erwerbsZweck := erwerbsZweck
    , msTeilAusnahmeAbs3aMitCcdInfoAktiv := msTeilAusnahmeAbs3aAktiv
    , sonderKategorie := .regulaer }
  let ccd2Fall : EuLawLean.Verbraucherkredit.GeltungsFall :=
    { istVerbraucher := true
    , istKreditgeber := true
    , abschlussdatum := abschlussDatum
    , istUnbefristet := false
    , gesamtkreditbetragEur := betragEur
    -- Art. 2 Abs. 2 Buchst. a CCD2 erfasst jegliches unbewegliche Vermögen (Wohn- UND Nichtwohnimmobilien)!
    , immobilienbesichert := besicherung != .unbesichert
    -- Art. 2 Abs. 2 Buchst. b CCD2 erfasst Grundstücke und alle Gebäude:
    , eigentumserwerbOderErhaltungImmobilie := erwerbsZweck != .keinImmobilienerwerbOderErhalt
    , zweckRenovierungWohnimmobilie := zweckRenovierungWohnimmobilie
    , zinsUndGebuehrenfrei := false
    , binnenDreiMonatenGeringeKosten := some false
    , msErleichterungArt2Abs8Aktiv := false
    -- Regulärer entgeltlicher Verbraucherkredit unterlag vor dem 20. 11. 2026 innerhalb der
    -- Schwellen (200–75 000 EUR bzw. Renovierung nach Art. 2 Abs. 2a) der RL 2008/48/EG (CCD1):
    , vorherVonRL2008_48Erfasst := some true
    , vertragsArt := .regelKredit }
  { mcdErgebnis := anwendungsbereichArt3 mcdFall
  , ccd2Ergebnis :=
      EuLawLean.Verbraucherkredit.pruefeAnwendungsbereich
        .bestehendVorTagesbeginn .wortlautOhneForderungskaufKlausel ccd2Fall }

/-! ## Live-Cross-Act-Brücke 2: MCD × `EuLawLean.Zahlungskonten` (PAD RL 2014/92/EU & EuGH *AFUB* C-778/18) -/

/-- Vergleichendes Schutzprofil zwischen **MCD Art. 12 Abs. 2 Buchst. a** (Zahlungskonto-Kopplung),
    **PAD Art. 12 Abs. 3** (Auflösungsentgelt i. V. m. EuGH *AFUB* C-778/18 Tenor Nr. 2) und
    **PAD Art. 16 Abs. 9** (absolutes Kopplungsverbot beim Basiskonto). -/
structure InteraktionMcdVsPad where
  mcdKontokopplungZulaessig : Ergebnis
  padAufloesungsGeldentgeltZulaessig : Ergebnis
  padBasiskontoKopplungAnKreditZulaessig : Bool
deriving DecidableEq, Repr

/-- Live-Prüfung der *AFUB*-Konstellation (C-778/18, Tenor Nr. 1–2 & Rn. 60–62) gegen
    `Zahlungskonten.kontowechselEntgeltZulaessigArt12` und
    `Zahlungskonten.zugangsBedingungBasiskontoZulaessigArt16Abs9`:
    * `gesamteEinkuenfte = true` verstößt gegen MCD Art. 12 Abs. 2 Buchst. a (`.nein`).
    * Nationale Höchstdauer (`nationaleHoechstdauerJahre`) und Erforderlichkeit für den
      Sicherungszweck (`erforderlichFuerSicherungszweck`) werden sauber getrennt geprüft (keine
      unionsweite 10-Jahres-Obergrenze; bloße Teil-Einkommensbindung ohne Erforderlichkeit genügt
      nicht für `.ja`).
    * Bei Kontoauflösung ist der Wegfall eines Zinsvorteils nach *AFUB* Tenor Nr. 2 kein Geldentgelt
      (`aufloesungsGeldentgeltCent = 0` → PAD Art. 12 Abs. 3 `.ja`), während ein erhobenes
      Geldentgelt `> 0` den PSD2-Schranken unterliegt.
    * Ein Basiskonto darf nach PAD Art. 16 Abs. 9 niemals an den Abschluss eines Kredits gekoppelt
      werden (`false`). -/
def pruefeMcdPadKontokopplung (gesamteEinkuenfte : Bool)
    (erforderlichFuerSicherungszweck : Option Bool)
    (bindungsdauerJahre : Nat) (kreditlaufzeitJahre : Nat)
    (nationaleHoechstdauerJahre : Option Nat)
    (aufloesungsGeldentgeltCent : Cent)
    (psd2Konform : Option Bool) : InteraktionMcdVsPad :=
  { mcdKontokopplungZulaessig :=
      paketGeschaeftZulaessigArt12 .euEinheitlichEnFrInklFuehrung false
        (.zahlungsOderSparkontoAbs2a true true true gesamteEinkuenfte
          erforderlichFuerSicherungszweck bindungsdauerJahre
          kreditlaufzeitJahre nationaleHoechstdauerJahre)
  , padAufloesungsGeldentgeltZulaessig :=
      EuLawLean.Zahlungskonten.kontowechselEntgeltZulaessigArt12
        .kontoaufloesungAbs3 aufloesungsGeldentgeltCent psd2Konform none
  , padBasiskontoKopplungAnKreditZulaessig :=
      EuLawLean.Zahlungskonten.zugangsBedingungBasiskontoZulaessigArt16Abs9 true false false }

/-! ## Live-Cross-Act-Brücke 3: MCD × `EuLawLean.Verbraucherrechte` (VRRL Art. 3 Abs. 1b, Abs. 3 d–e, Art. 16b Abs. 6–7) -/

/-- Konkrete sektorale Einordnung eines Kreditvertrags für die Abgrenzung von
    VRRL Art. 16b Abs. 6–7, MCD Art. 14 Abs. 6, CCD1 Art. 14 und CCD2 Art. 26–27
    (ab 19. 6. 2026 bzw. ab 20. 11. 2026). -/
inductive KreditSektorLageVrrl where
  /-- Von Art. 3 MCD erfasster Wohnimmobilienkredit (Art. 14 Abs. 6 MCD gilt: Bedenkzeit,
      Widerrufsrecht oder Kombination). -/
  | mcdArt14Abs6Erfasst
  /-- Ausdrücklich nach **Art. 3 Abs. 2 MCD** ausgenommener Kredit (z. B. Immobilienverzehrkredit,
      Arbeitgeberkredit, zinsfreier Kredit): eröffnet das nationale Wahlrecht nach **Art. 16b
      Abs. 7 Buchst. a VRRL** zugunsten von Art. 14 Abs. 6 MCD. -/
  | mcdAusnahmeArt3Abs2 (msOptionArt16bAbs7aAktiv : Bool)
  /-- Vor dem `20. 11. 2026` von **CCD1 (RL 2008/48/EG)** erfasster Verbraucherkredit (z. B.
      regulärer unbesicherter Onlinekredit über `50 000 EUR` am `1. 10. 2026`): Sektorvorrang des
      Art. 16b Abs. 6 Satz 1 VRRL zugunsten von **Art. 14 CCD1** (`14` Kalendertage). -/
  | ccd1Art14Erfasst
  /-- Ab dem `20. 11. 2026` von der **CCD2 (RL (EU) 2023/2225)** erfasster Verbraucherkredit (z. B.
      regulärer unbesicherter Onlinekredit über `50 000 EUR` am `1. 12. 2026`): Sektorvorrang des
      Art. 16b Abs. 6 Satz 1 VRRL zugunsten von **Art. 26 CCD2** (`14` Kalendertage). -/
  | ccd2Art26Erfasst
  /-- Nach **Art. 2 Abs. 2 CCD2** vom Anwendungsbereich der CCD2 ausgenommener Kredit (insb.
      Buchst. c über `100 000 EUR` ohne Renovierungszweck — z. B. unbesicherter Onlinekredit über
      `120 000 EUR` ohne Renovierungszweck — oder Buchst. a/b Nichtwohnimmobilie): eröffnet das
      eigenständige mitgliedstaatliche Wahlrecht nach **Art. 16b Abs. 7 Buchst. b VRRL**
      (`msOptionArt16bAbs7bCcd2Ausnahme`, getrennt von Buchst. a!) zugunsten von **Art. 26 und 27
      CCD2**. -/
  | ccd2AusnahmeArt2Abs2 (msOptionArt16bAbs7bCcd2Ausnahme : Bool)
  /-- Sonstiger spezifischer Unionsrechtsakt mit eigenem Widerrufs- oder Bedenkzeitrecht
      (Art. 16b Abs. 6 VRRL). -/
  | sonstigerSektorrechtsaktMitWiderrufOderBedenkzeit
  /-- Weder von MCD Art. 14 Abs. 6 noch von CCD1/CCD2 noch von einem sonstigen Sektorrechtsakt
      oder einer Art.-16b-Abs.-7-Ausnahme erfasst (z. B. am `1. 10. 2026` ein unbesicherter
      `85 000 EUR`-Kredit oberhalb der CCD1-Grenze von `75 000 EUR` ohne Renovierung oder
      fakultative MCD-Ausnahme ohne CCD2-Bezug). -/
  | keinSektoralesWiderrufsrecht
deriving DecidableEq, Repr

/-- Leitet die konkrete `KreditSektorLageVrrl` aus einer Live-Abgrenzung `AbgrenzungMcdVsCcd2` ab,
    getrennt nach beiden mitgliedstaatlichen Optionen des Art. 16b Abs. 7 VRRL:
    * `msOptionArt16bAbs7aAktiv` (Buchst. a): nur für nach Art. 3 Abs. 2 MCD ausgenommene Verträge,
    * `msOptionArt16bAbs7bCcd2Ausnahme` (Buchst. b): eigenständig für nach Art. 2 Abs. 2 CCD2
      ausgenommene Verträge (insb. `> 100 000 EUR` ohne Renovierungszweck). -/
def sektorLageAusAbgrenzung (abg : AbgrenzungMcdVsCcd2)
    (msOptionArt16bAbs7aAktiv : Bool := false)
    (msOptionArt16bAbs7bCcd2Ausnahme : Bool := false) : KreditSektorLageVrrl :=
  match abg.mcdErgebnis with
  | .vollAnwendbar => .mcdArt14Abs6Erfasst
  | .ausgenommenZwingendAbs2 =>
    match abg.ccd2Ergebnis with
    | .vollAnwendbar | .anwendbarMitErleichterungArt2Abs8 => .ccd2Art26Erfasst
    | .altvertragFortgeltung2008 | .altvertragUnbefristetTeilGeltungCCD2 => .ccd1Art14Erfasst
    | .ausgenommen =>
      if msOptionArt16bAbs7aAktiv then .mcdAusnahmeArt3Abs2 true
      else if msOptionArt16bAbs7bCcd2Ausnahme then .ccd2AusnahmeArt2Abs2 true
      else .mcdAusnahmeArt3Abs2 false
    | _ => .mcdAusnahmeArt3Abs2 msOptionArt16bAbs7aAktiv
  | _ =>
    match abg.ccd2Ergebnis with
    | .vollAnwendbar | .anwendbarMitErleichterungArt2Abs8 => .ccd2Art26Erfasst
    | .altvertragFortgeltung2008 | .altvertragUnbefristetTeilGeltungCCD2 => .ccd1Art14Erfasst
    | .ausgenommen => .ccd2AusnahmeArt2Abs2 msOptionArt16bAbs7bCcd2Ausnahme
    | _ => .keinSektoralesWiderrufsrecht

/-- Ergebnis des Zusammenspiels von MCD Art. 14 Abs. 6, CCD1 Art. 14, CCD2 Art. 26–27 und VRRL
    Art. 3 Abs. 1b, Art. 3 Abs. 3 Buchst. d–e sowie Art. 16b Abs. 6–7 (ab 19. 6. 2026). -/
inductive WiderrufsRegimeMcdVsVrrl where
  /-- Stationär oder AGV bei von der MCD erfasstem Kredit: VRRL nach Art. 3 Abs. 3 Buchst. d
      ausgeschlossen; allein Art. 14 Abs. 6 MCD gilt. -/
  | stationaerAlleinMcdArt14Abs6
  /-- Stationär oder AGV bei vor dem `20. 11. 2026` von der CCD1 erfasstem Kredit: VRRL
      ausgeschlossen; allein Art. 14 CCD1 (RL 2008/48/EG) gilt. -/
  | stationaerAlleinCcd1Art14
  /-- Stationär oder AGV bei von der CCD2 erfasstem Kredit: VRRL ausgeschlossen; allein
      Art. 26 CCD2 gilt. -/
  | stationaerAlleinCcd2Art26
  /-- Stationär oder AGV bei sonstigem spezifischem Sektorrechtsakt: VRRL ausgeschlossen. -/
  | stationaerSonstigerSektorrechtsaktVrrlAusgeschlossen
  /-- Stationär oder AGV ohne MCD/CCD1/CCD2 (z. B. nach Art. 3 Abs. 2 MCD oder Art. 2 Abs. 2
      CCD2 ausgenommener Kredit): VRRL nach Art. 3 Abs. 3 Buchst. d ausgeschlossen und kein
      sektorales Widerrufsrecht. -/
  | stationaerKeinMcdUndVrrlAusgeschlossen
  /-- Fernabsatz eines von Art. 14 Abs. 6 MCD erfassten Kredits: VRRL-Sonderregime Art. 3 Abs. 1b
      gilt im Übrigen, aber für Widerruf/Bedenkzeit greift der ausdrückliche Sektorvorrang des
      Art. 16b Abs. 6 Satz 1–2 VRRL zugunsten von Art. 14 Abs. 6 MCD (auch bei reiner Bedenkzeit!). -/
  | fernabsatzSektorvorrangArt14Abs6Mcd
  /-- Fernabsatz eines vor dem `20. 11. 2026` von der CCD1 erfassten Verbraucherkredits:
      Sektorvorrang des Art. 16b Abs. 6 Satz 1 VRRL zugunsten von **Art. 14 CCD1** (RL 2008/48/EG,
      `14` Kalendertage). -/
  | fernabsatzSektorvorrangArt14Ccd1
  /-- Fernabsatz eines von der CCD2 erfassten Verbraucherkredits: Sektorvorrang des Art. 16b
      Abs. 6 Satz 1 VRRL zugunsten von Art. 26 CCD2 (`14` Kalendertage). -/
  | fernabsatzSektorvorrangArt26Ccd2
  /-- Fernabsatz eines von einem sonstigen spezifischen Unionsrechtsakt erfassten Finanzvertrags:
      Sektorvorrang des Art. 16b Abs. 6 VRRL. -/
  | fernabsatzSektorvorrangSonstigerRechtsakt
  /-- Fernabsatz eines nach Art. 3 Abs. 2 MCD ausgenommenen Kredits bei ausgeübtem nationalem
      Wahlrecht nach Art. 16b Abs. 7 Buchst. a VRRL → Art. 14 Abs. 6 MCD. -/
  | fernabsatzMsOptionArt16bAbs7aAufMcdArt14Abs6
  /-- Fernabsatz eines nach Art. 2 Abs. 2 CCD2 ausgenommenen Kredits (z. B. `> 100 000 EUR` ohne
      Renovierungszweck nach Buchst. c) bei ausgeübtem nationalem Wahlrecht nach **Art. 16b Abs. 7
      Buchst. b VRRL** → **Art. 26 und 27 CCD2**. -/
  | fernabsatzMsOptionArt16bAbs7bAufCcd2Art26Und27
  /-- Fernabsatz ohne Sektorvorrang und ohne ausgeübte Art.-16b-Abs.-7a/7b-Option: allgemeines
      14-tägiges Fernabsatz-Widerrufsrecht nach Art. 16b Abs. 1 VRRL. -/
  | fernabsatzVrrlArt16bAbs1
deriving DecidableEq, Repr

/-- Live-Prüfung der VRRL-Abgrenzung über direkten Aufruf von `EuLawLean.Verbraucherrechte.geltungsModus`
    und `EuLawLean.Verbraucherrechte.istFernabsatz` unter Berücksichtigung der konkreten Sektorregel
    und der beiden eigenständigen Ausnahmetatbestände des Art. 16b Abs. 7 Buchst. a und b VRRL.
    **Null-Entgelt-Fernabsatz (`entgeltCent = 0`):** Art. 3 Abs. 1b VRRL erfasst
    Finanzfernabsatzverträge zwischen Unternehmer und Verbraucher unabhängig von Art. 3 Abs. 1
    (also auch bei zins- und gebührenfreiem Kredit mit `entgeltCent = 0`), sodass der
    Fernabsatzzweig niemals auf das stationäre Ausschlussregime zurückfällt. -/
def bestimmeWiderrufsRegimeMcdVsVrrl (weg : EuLawLean.Verbraucherrechte.Vertriebsweg)
    (sektorLage : KreditSektorLageVrrl) (entgeltCent : Cent) :
    EuLawLean.Verbraucherrechte.GeltungsModus × WiderrufsRegimeMcdVsVrrl :=
  let istFern : Bool := EuLawLean.Verbraucherrechte.istFernabsatz weg
  let vrrlModus : EuLawLean.Verbraucherrechte.GeltungsModus :=
    if istFern then
      -- Art. 3 Abs. 1b VRRL gilt im Finanzfernabsatz unabhängig von der Preis-Schwelle des Art. 3 Abs. 1:
      EuLawLean.Verbraucherrechte.geltungsModus
        .finanzdienstleistung .dienstleistungsvertrag weg (.geldpreis (max entgeltCent 1))
    else
      EuLawLean.Verbraucherrechte.geltungsModus
        .finanzdienstleistung .dienstleistungsvertrag weg (.geldpreis entgeltCent)
  let regime :=
    if istFern then
      match sektorLage with
      | .mcdArt14Abs6Erfasst => .fernabsatzSektorvorrangArt14Abs6Mcd
      | .ccd1Art14Erfasst => .fernabsatzSektorvorrangArt14Ccd1
      | .ccd2Art26Erfasst => .fernabsatzSektorvorrangArt26Ccd2
      | .sonstigerSektorrechtsaktMitWiderrufOderBedenkzeit =>
        .fernabsatzSektorvorrangSonstigerRechtsakt
      | .mcdAusnahmeArt3Abs2 msOptionAktiv =>
        if msOptionAktiv then .fernabsatzMsOptionArt16bAbs7aAufMcdArt14Abs6
        else .fernabsatzVrrlArt16bAbs1
      | .ccd2AusnahmeArt2Abs2 msOptionArt16bAbs7bCcd2Ausnahme =>
        if msOptionArt16bAbs7bCcd2Ausnahme then .fernabsatzMsOptionArt16bAbs7bAufCcd2Art26Und27
        else .fernabsatzVrrlArt16bAbs1
      | .keinSektoralesWiderrufsrecht => .fernabsatzVrrlArt16bAbs1
    else
      match sektorLage with
      | .mcdArt14Abs6Erfasst => .stationaerAlleinMcdArt14Abs6
      | .ccd1Art14Erfasst => .stationaerAlleinCcd1Art14
      | .ccd2Art26Erfasst => .stationaerAlleinCcd2Art26
      | .sonstigerSektorrechtsaktMitWiderrufOderBedenkzeit =>
        .stationaerSonstigerSektorrechtsaktVrrlAusgeschlossen
      | .mcdAusnahmeArt3Abs2 _ | .ccd2AusnahmeArt2Abs2 _ | .keinSektoralesWiderrufsrecht =>
        .stationaerKeinMcdUndVrrlAusgeschlossen
  (vrrlModus, regime)

/-! ## Live-Cross-Act-Brücke 4: MCD × `EuLawLean.KlauselRL` (RL 93/13/EWG Art. 1 Abs. 2, Art. 4 Abs. 2 & EuGH C-471/24 *PKO BP*) -/

/-- Strukturiertes Ergebnis der Klauselkontrolle nach Art. 1 Abs. 2 und Art. 4 Abs. 2 RL 93/13/EWG
    im Zusammenspiel mit den MCD-Informationspflichten (*PKO BP* C-471/24 Tenor Nr. 1–2):
    trennt den Kontrollausschluss nach Art. 1 Abs. 2, das MCD-Transparenzindiz (*PKO BP* Tenor 2)
    und die eigenständige materielle Transparenzprüfung nach Art. 4 Abs. 2. -/
structure KlauselKontrolleMcdErgebnis where
  /-- Ausnahme nach Art. 1 Abs. 2 RL 93/13/EWG (`.ja` nur wenn weder Wahlfreiheit bestand noch
      die Wiedergabe einer zwingenden Rechtsvorschrift fehlt!). -/
  ausgenommenArt1Abs2 : Ergebnis
  /-- Indizwirkung vollständiger und unverzerrter MCD-Informationen nach *PKO BP* Tenor Nr. 2
      (bloßes Indiz, kein automatischer Kontrollausschluss!). -/
  mcdTransparenzIndiz : Ergebnis
  /-- Missbräuchlichkeitskontrollfähigkeit des Hauptgegenstands nach Art. 4 Abs. 2 RL 93/13/EWG
      über Live-Aufruf von `KlauselRL.kontrollfaehigNachArt4Abs2`. -/
  kontrollfaehigArt4Abs2 : Ergebnis
deriving DecidableEq, Repr

/-- Live-Prüfung einer Fremdwährungs- oder variablen Zinsklausel in einem Wohnimmobilienkredit
    über direkte Aufrufe von `KlauselRL.klauselAusgenommenArt1Abs2` und
    `KlauselRL.kontrollfaehigNachArt4Abs2` im Lichte von **EuGH C-26/13 (*Kásler*)** und
    **EuGH, Urt. v. 12. 2. 2026, C-471/24 (*J. J. / PKO BP*, ECLI:EU:C:2026:85, Rn. 87–89 &
    Tenor Nr. 1–2)**:
    * **Art. 1 Abs. 2 RL 93/13/EWG (*PKO BP* Tenor Nr. 1):** Konnte der Kreditgeber Referenzwert
      oder Marge frei wählen (`kreditgeberWaehlteReferenzwertOderMarge = true`), greift Art. 1 Abs. 2
      nicht (`.nein`). Umgekehrt folgt aus fehlender Wahlfreiheit (`false`) allein **noch nicht**
      Art. 1 Abs. 2 — zusätzlich muss eigens festgestellt sein, dass die Klausel tatsächlich eine
      zwingende Rechtsvorschrift wiedergibt (`klauselGibtZwingendeRechtsvorschriftWieder`).
    * **Art. 4 Abs. 2 RL 93/13/EWG (*PKO BP* Rn. 87–89 & Tenor Nr. 2):** Sowohl die vollständige
      und unverzerrte Erfüllung (`some true`) als auch die Nichterfüllung (`some false`) der
      MCD-Informationspflichten fließen ausschließlich als **Indiz** (`mcdTransparenzIndiz`) in die
      Gesamtwürdigung ein und ersetzen **in keiner Richtung** die eigenständige Feststellung zur
      materiellen Transparenz der konkreten Klausel (`materielleTransparenzKonkreterKlausel`):
      - `materielleTransparenzKonkreterKlausel = none` → `kontrollfaehigArt4Abs2 = .offen` (auch
        bei negativem MCD-Indiz `some false`!),
      - `materielleTransparenzKonkreterKlausel = some true` → `kontrollfaehigArt4Abs2 = .nein`
        (vorbehaltlich nationaler Art.-8-Erweiterung, auch wenn `mcdInfoVollstaendigUndUnverzerrt
        = some false`!),
      - `materielleTransparenzKonkreterKlausel = some false` → `kontrollfaehigArt4Abs2 = .ja`. -/
def klauselKontrolleMcdHauptgegenstand
    (kreditgeberWaehlteReferenzwertOderMarge : Bool)
    (klauselGibtZwingendeRechtsvorschriftWieder : Option Bool)
    (mcdInfoVollstaendigUndUnverzerrt : Option Bool)
    (materielleTransparenzKonkreterKlausel : Option Bool)
    (nat : EuLawLean.KlauselRL.NationaleKontrollerweiterungArt4Abs2) : KlauselKontrolleMcdErgebnis :=
  let rechtsgrundlage : EuLawLean.KlauselRL.RechtsgrundlageKlausel :=
    if kreditgeberWaehlteReferenzwertOderMarge then
      .keineGesetzlicheGrundlage
    else
      match klauselGibtZwingendeRechtsvorschriftWieder with
      | some true => .zwingendeRechtsvorschrift
      | some false => .keineGesetzlicheGrundlage
      | none => .unklar
  let ausgenommenArt1Abs2 :=
    EuLawLean.KlauselRL.klauselAusgenommenArt1Abs2 .inklDispositivErwG13EuGH rechtsgrundlage
  let kontrollfaehigArt4Abs2 :=
    EuLawLean.KlauselRL.kontrollfaehigNachArt4Abs2 .hauptgegenstand
      materielleTransparenzKonkreterKlausel nat
  { ausgenommenArt1Abs2 := ausgenommenArt1Abs2
  , mcdTransparenzIndiz := vonOption mcdInfoVollstaendigUndUnverzerrt
  , kontrollfaehigArt4Abs2 := kontrollfaehigArt4Abs2 }

/-! ## Live-Cross-Act-Brücke 5: MCD × `EuLawLean.Verbandsklagen` (Anhang I Nr. (45) & Art. 22 Stichtag 25. 6. 2023) -/

/-- Nummer der Wohnimmobilienkredit-Richtlinie 2014/17/EU in **Anhang I der Verbandsklagen-RL
    (EU) 2020/1828** (`02020L1828-20260802`): **Nr. `(45)`** (vollständig ohne
    Artikelbeschränkung; Nr. `(48)` ist MiFID II RL 2014/65/EU!). -/
def mcdAnhangINummerVerbandsklagen : Nat := 45

/-- Live-Prüfung der Verbandsklage-Eröffnung und des zeitlichen Regimes (Art. 22: Stichtag
    `25. 6. 2023`) für Verstöße gegen die MCD über direkte Aufrufe von
    `Verbandsklagen.anwendungsbereichEroeffnetArt2`, `Verbandsklagen.istVerbraucherArt3Nr1` und
    `Verbandsklagen.bestimmeRegimeArt22`. -/
def mcdVerbandsklageEroeffnetUndRegime
    (unternehmerVerstoss : Option Bool)
    (betroffenePerson : EuLawLean.Verbandsklagen.VerbraucherLageArt3Nr1)
    (kollektivinteressenBetroffen : Option Bool)
    (zeitstatus : EuLawLean.Verbandsklagen.VerstossZeitstatus)
    (klageErhebungsDatum : DatumZahl) :
    Ergebnis × EuLawLean.Verbandsklagen.AnwendbaresVerbandsklagenRegime :=
  let verbraucherOk := EuLawLean.Verbandsklagen.istVerbraucherArt3Nr1 betroffenePerson
  let lage : EuLawLean.Verbandsklagen.AnwendungsbereichLageArt2 :=
    { verstossDurchUnternehmer := unternehmerVerstoss
    , normInAnhangI := true -- Anhang I Nr. (45) RL (EU) 2020/1828
    , kollektivinteressenVerbraucherBetroffenOderBedroht := kollektivinteressenBetroffen
    , zeitstatus := zeitstatus
    , nationaleAusdehnungErwG18 := false }
  let eroeffnet :=
    ergebnisUnd verbraucherOk (EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2 lage)
  let regime := EuLawLean.Verbandsklagen.bestimmeRegimeArt22 klageErhebungsDatum
  (eroeffnet, regime)

/-! ## Beweise, beidseitige Grenzen und fünf Live-Cross-Act-Theoreme -/

/-- Art. 5, 29, 32, 33, 38, 39: Kreditvermittler-Zulassung, EU-Pass-Schranken und beidseitige
    Fristgrenzen (`0` vs. `1` Monat Tätigkeitsaufnahme, `1` vs. `2` Monate Behördenmitteilung,
    `2` vs. `3` Monate Zweigniederlassung, `5` vs. `6` Monate Untätigkeit, `14` vs. `15` Tage
    Entzugsmitteilung) sowie Behördenstellung, ADR und Sanktionsbekanntmachung. -/
theorem art29_bis_art39_vermittlerpass_und_durchsetzung :
    -- Art. 29: Zulassungspflicht für reguläre Vermittler, nicht für CRD-Kreditinstitute:
    zulassungspflichtKreditvermittlerArt29 .regulaererKreditvermittler = true ∧
    zulassungspflichtKreditvermittlerArt29 .crdKreditOderFinanzinstitut = false ∧
    zulassungspflichtKreditvermittlerArt29 (.benannterVertreterArt31 true) = false ∧
    -- Art. 32: EU-Pass-Wartefrist 0 vs. 1 Monat & Nichtkreditinstituts-/Vertreter-Schranke:
    euPassTaetigkeitZulaessigArt32 ⟨true, false, true, false, true, true, 0⟩ = false ∧
    euPassTaetigkeitZulaessigArt32 ⟨true, false, true, false, true, true, 1⟩ = true ∧
    euPassTaetigkeitZulaessigArt32 ⟨true, false, true, true, false, true, 1⟩ = false ∧
    euPassTaetigkeitZulaessigArt32 ⟨true, true, false, false, true, true, 1⟩ = false ∧
    -- Art. 32–33: Beidseitige Behörden- und Entzugsfristen:
    behoerdenMitteilungFristgerechtArt32Abs3 1 = true ∧
    behoerdenMitteilungFristgerechtArt32Abs3 2 = false ∧
    zweigniederlassungVorbereitungFristgerechtArt32Abs4 2 = true ∧
    zweigniederlassungVorbereitungFristgerechtArt32Abs4 3 = false ∧
    entzugWegenUntaetigkeitMoeglichArt33Abs1a 5 = false ∧
    entzugWegenUntaetigkeitMoeglichArt33Abs1a 6 = true ∧
    entzugMitteilungFristgerechtArt33Abs2 14 = true ∧
    entzugMitteilungFristgerechtArt33Abs2 15 = false ∧
    -- Art. 5, 38, 39: Behörde, Sanktionsbekanntmachung, ADR:
    behoerdeZulaessigArt5 .staatlicheOderAnerkannteStelle true = true ∧
    behoerdeZulaessigArt5 .kreditgeberOderVermittlerOderVertreter true = false ∧
    sanktionBekanntmachungZulaessigArt38Abs2 (some false) (some false) = .ja ∧
    sanktionBekanntmachungZulaessigArt38Abs2 none (some false) = .offen ∧
    adrZugangArt39 true true true = true ∧
    adrZugangArt39 false true true = false := by
  decide

/-- Art. 42–43: Beidseitige Stichtagsgrenzen (**21. 3. 2016** einschließlich Sprachdivergenz
    DE/EN vs. FR genau am `20160321`!, **1. 7. 2018** für Art. 13 Abs. 1 Buchst. ea,
    **21. 3. 2017** für Altvermittler-Übergang inkl. Aufnahmestaat-Ausnahme nach Art. 43 Abs. 2
    Satz 2 letzter Halbsatz) sowie gesetzliche Umleitung aller drei veralteten Referenzrichtlinien
    einschließlich normgenauer Verweisziele und des redaktionellen Fehlverweises in Anhang II
    Teil B Abschnitt 14 Nr. 2 MCD. -/
theorem art42_art43_stichtage_sprachdivergenz_und_umleitungen :
    -- Art. 43 Abs. 1 UAbs. 1: Beidseitige Kante `20160320` vs. `20160321` vs. `20160322` (DE/EN vs. FR!):
    mcdZeitlichAnwendbarArt43 .deEnVorDem21Maerz2016 20160320 = false ∧
    mcdZeitlichAnwendbarArt43 .deEnVorDem21Maerz2016 20160321 = true ∧
    mcdZeitlichAnwendbarArt43 .frEnCoursAu21Mars2016 20160321 = false ∧
    mcdZeitlichAnwendbarArt43 .frEnCoursAu21Mars2016 20160322 = true ∧
    -- Art. 43 Abs. 1 UAbs. 2: Referenzwerte `20180630` vs. `20180701`:
    referenzwertPflichtAnwendbarArt43Abs1Uabs2 20180630 = false ∧
    referenzwertPflichtAnwendbarArt43Abs1Uabs2 20180701 = true ∧
    -- Art. 43 Abs. 2: Altvermittler-Übergang `20170321` vs. `20170322` inkl. Aufnahmestaat-Ausnahme:
    altvermittlerUebergangZulaessigArt43Abs2 true true false 20170321 = true ∧
    altvermittlerUebergangZulaessigArt43Abs2 true true false 20170322 = false ∧
    altvermittlerUebergangZulaessigArt43Abs2 true false false 20170320 = false ∧
    altvermittlerUebergangZulaessigArt43Abs2 true false true 20170320 = true ∧
    altvermittlerUebergangZulaessigArt43Abs2 true false true 20170321 = true ∧
    altvermittlerUebergangZulaessigArt43Abs2 true false true 20170322 = false ∧
    -- Gesetzliche Verweisumleitungen auf Rechtsaktsebene (RL 95/46/EG, RL 2002/65/EG, RL 2008/48/EG):
    zielnormVerweisInMcd .rl95_46_datenschutz 20180524 = "RL 95/46/EG (Datenschutzrichtlinie)" ∧
    zielnormVerweisInMcd .rl95_46_datenschutz 20180525 = "VO (EU) 2016/679 (DSGVO, Art. 94 Abs. 2 Umleitung)" ∧
    zielnormVerweisInMcd .rl2002_65_finanzFernabsatz 20260618 =
      "RL 2002/65/EG (Finanzdienstleistungen im Fernabsatz)" ∧
    zielnormVerweisInMcd .rl2002_65_finanzFernabsatz 20260619 =
      "RL 2011/83/EU Kap. IIIa Art. 16a–16e (VRRL, Art. 3 & Anhang RL (EU) 2023/2673 Umleitung)" ∧
    zielnormVerweisInMcd .rl2008_48_ccd1 20261119 = "RL 2008/48/EG (CCD1)" ∧
    zielnormVerweisInMcd .rl2008_48_ccd1 20261120 =
      "RL (EU) 2023/2225 (CCD2, Art. 47 UAbs. 4 & Anhang IV Umleitung)" ∧
    -- Normgenaue Verweisauflösung (Art. 3 Abs. 3 Buchst. a → Anhang IV CCD2, Art. 14 Abs. 7 →
    -- Anhang RL (EU) 2023/2673 & Anhang-II-Fehlverweis):
    (loeseNormVerweisInMcd .art3Abs3aCcdInfoUndAnhaenge 20261119).zielnorm =
      "Art. 4 und 5 sowie Anhänge II und III RL 2008/48/EG (CCD1)" ∧
    (loeseNormVerweisInMcd .art3Abs3aCcdInfoUndAnhaenge 20261120).zielnorm =
      "Art. 8, Art. 10 Abs. 1, 3 und 5–9, Art. 12 Abs. 1 Buchst. a–c und Abs. 2 sowie Anhänge I–II RL (EU) 2023/2225 (CCD2, Art. 47 UAbs. 4 & Anhang IV)" ∧
    (loeseNormVerweisInMcd .art3Abs3aCcdInfoUndAnhaenge 20261120).redaktionellerFehlverweis = false ∧
    (loeseNormVerweisInMcd .art14Abs7FernabsatzVorvertrag 20260618).zielnorm =
      "Art. 3 Abs. 1 und Art. 5 Abs. 1 RL 2002/65/EG" ∧
    (loeseNormVerweisInMcd .art14Abs7FernabsatzVorvertrag 20260619).zielnorm =
      "Art. 16a Abs. 1 (für Art. 3 Abs. 1) sowie Art. 16a Abs. 1 UAbs. 1, Abs. 5 und Abs. 6 UAbs. 1 (für Art. 5 Abs. 1) RL 2011/83/EU (VRRL, Art. 3 & Anhang RL (EU) 2023/2673)" ∧
    (loeseNormVerweisInMcd .art14Abs7FernabsatzVorvertrag 20260619).redaktionellerFehlverweis = false ∧
    (loeseNormVerweisInMcd .anhangIITeilBAbschnitt14Nr2SpracheFehlverweis 20260619).redaktionellerFehlverweis = true ∧
    (loeseNormVerweisInMcd .anhangIITeilBAbschnitt14Nr2SpracheFehlverweis 20260619).inhaltlicheAltnormBeiFehlverweis =
      some "Art. 3 Abs. 1 Nr. 3 Buchst. g RL 2002/65/EG" ∧
    (loeseNormVerweisInMcd .anhangIITeilBAbschnitt14Nr2SpracheFehlverweis 20260619).zielnorm =
      "Art. 16a Abs. 1 Buchst. u RL 2011/83/EU (VRRL, Entsprechung zu Art. 3 Abs. 1 Nr. 3 Buchst. g RL 2002/65/EG)" := by
  repeat first | constructor | rfl

/-- Universeller Sprachdivergenz-Satz (Art. 43 Abs. 1 UAbs. 1 DE/EN vs. FR):
    Die deutsche/englische Fassung („vor dem 21. März 2016“ / „before 21 March 2016“) und die
    französische Fassung („en cours au 21 mars 2016“) weichen für ein beliebiges Kalenderdatum `d`
    **genau dann** im Ergebnis voneinander ab, wenn `d = 20160321` ist. -/
theorem art43_sprachdivergenz_genau_am_stichtag (d : Nat) :
    (mcdZeitlichAnwendbarArt43 .deEnVorDem21Maerz2016 d ≠
      mcdZeitlichAnwendbarArt43 .frEnCoursAu21Mars2016 d) ↔
    d = stichtagUmsetzungMcdArt42 := by
  unfold mcdZeitlichAnwendbarArt43 stichtagUmsetzungMcdArt42
  by_cases h : d = 20160321
  · subst h; decide
  · by_cases hlt : d < 20160321
    · have h1 : ¬(d ≥ 20160321) := by omega
      have h2 : ¬(d > 20160321) := by omega
      simp [h, h1, h2]
    · have h1 : d ≥ 20160321 := by omega
      have h2 : d > 20160321 := by omega
      simp [h, h1, h2]

/-- **Live-Cross-Act-Satz 1 (MCD × `EuLawLean.Verbraucherkredit` / CCD2):**
    Beweist strukturelle Abgrenzungen und Divergenzen zwischen MCD und CCD2 über echte
    Live-Aufrufe:
    1. **Grundpfandrechtlich besicherter Wohnimmobilienkredit (`250 000 EUR`):** MCD
       `.vollAnwendbar`, CCD2 `.ausgenommen` (Art. 2 Abs. 2 Buchst. a CCD2).
    2. **Durch Eigenheim besicherter Verbraucherkredit zum Erwerb einer privat genutzten Lagerhalle**
       (`sonstigesGebaeudeOderGrundstueck`, MS-Teilausnahme Art. 3 Abs. 3 Buchst. a aktiv): MCD
       `.teilAnwendbarOhneArt11Und14`, CCD2 `.ausgenommen`!
    3. **Durch Nichtwohnimmobilie besicherter Konsumkredit (`50 000 EUR`, kein Immobilienerwerb):**
       MCD `.ausgenommenPersoenlichOderSachlich` (Art. 3 Abs. 1a erfasst nur Wohnimmobilien),
       CCD2 `.ausgenommen` (Art. 2 Abs. 2a CCD2 erfasst auch Nichtwohnimmobilien)!
    4. **Unbesicherter Wohnimmobilien-Renovierungskredit `> 100 000 EUR` (`150 000 EUR`, kein
       Eigentumserwerb):** MCD `.ausgenommenPersoenlichOderSachlich`, CCD2 `.vollAnwendbar`
       (Rückausnahme Art. 2 Abs. 3 CCD2!).
    5. **Verbleibende Schutzlücke:** Unbesicherter sonstiger Verbraucherkredit `> 100 000 EUR`
       (`150 000 EUR`, weder Immobilienkauf noch Renovierung) fällt unter **weder** MCD **noch**
       CCD2!
    6. **Fristen- und Ermäßigungsdivergenz:** `7` Tage Mindestfrist (Art. 14 Abs. 6 MCD) vs. `14`
       Kalendertage Widerrufsrecht (`Verbraucherkredit.widerrufsfristKalendertage`);
       laufzeitunabhängige Kreditgeberkosten für bereits vollständig erbrachte Leistungen sind
       unter dem MCD-Mindeststandard (*UniCredit Bank Austria* C-555/21) ausgenommen (`.nein`),
       für noch ausstehende Leistungen hingegen einzubeziehen (`.ja`), während CCD2 Art. 29 Abs. 1
       (*Lexitor*) laufzeitunabhängige Kreditgeberkosten generell einbezieht (`true`)! -/
theorem cross_act_mcd_vs_ccd2 :
    let fallBesichert :=
      vergleicheGeltungMcdVsCcd2 250000 .besichertDurchWohnimmobilie
        .wohnimmobilieFuerErwerbOderErhalt false false 20261121
    let fallEigenheimFuerLagerhalle :=
      vergleicheGeltungMcdVsCcd2 80000 .besichertDurchWohnimmobilie
        .sonstigesGebaeudeOderGrundstueck true false 20261121
    let fallNichtwohnBesichertKonsum :=
      vergleicheGeltungMcdVsCcd2 50000 .besichertDurchSonstigeImmobilie
        .keinImmobilienerwerbOderErhalt false false 20261121
    let fallRenovierungUnbesichert :=
      vergleicheGeltungMcdVsCcd2 150000 .unbesichert
        .keinImmobilienerwerbOderErhalt false true 20261121
    let fallLueckeUeber100k :=
      vergleicheGeltungMcdVsCcd2 150000 .unbesichert
        .keinImmobilienerwerbOderErhalt false false 20261121
    -- 1. Besicherter Wohnimmobilienkredit → nur MCD:
    fallBesichert.mcdErgebnis = .vollAnwendbar ∧
    fallBesichert.ccd2Ergebnis = .ausgenommen ∧
    -- 2. Durch Eigenheim besicherter Kredit für private Lagerhalle (MS-Option Abs. 3a aktiv):
    fallEigenheimFuerLagerhalle.mcdErgebnis = .teilAnwendbarOhneArt11Und14 ∧
    fallEigenheimFuerLagerhalle.ccd2Ergebnis = .ausgenommen ∧
    -- 3. Durch Nichtwohnimmobilie besicherter Konsumkredit → weder MCD noch CCD2:
    fallNichtwohnBesichertKonsum.mcdErgebnis = .ausgenommenPersoenlichOderSachlich ∧
    fallNichtwohnBesichertKonsum.ccd2Ergebnis = .ausgenommen ∧
    -- 4. Unbesicherter Renovierungskredit > 100 000 EUR → nur CCD2 (Art. 2 Abs. 3 CCD2):
    fallRenovierungUnbesichert.mcdErgebnis = .ausgenommenPersoenlichOderSachlich ∧
    fallRenovierungUnbesichert.ccd2Ergebnis = .vollAnwendbar ∧
    -- 5. Unbesicherter sonstiger Kredit > 100 000 EUR → weder MCD noch CCD2:
    fallLueckeUeber100k.mcdErgebnis = .ausgenommenPersoenlichOderSachlich ∧
    fallLueckeUeber100k.ccd2Ergebnis = .ausgenommen ∧
    -- 6. Fristendivergenz (7 vs. 14 Tage) & Kostenermäßigungs-Divergenz (C-555/21 vs. CCD2 Art. 29):
    mindestBedenkOderWiderrufsTageArt14Abs6 = 7 ∧
    EuLawLean.Verbraucherkredit.widerrufsfristKalendertage = 14 ∧
    mindestBedenkOderWiderrufsTageArt14Abs6 < EuLawLean.Verbraucherkredit.widerrufsfristKalendertage ∧
    kostenInErmaessigungArt25Abs1 (.laufzeitunabhaengigNachgewiesen (some true)) false = .nein ∧
    kostenInErmaessigungArt25Abs1 (.laufzeitunabhaengigNachgewiesen (some false)) false = .ja ∧
    EuLawLean.Verbraucherkredit.inErmaessigungEinbezogenArt29Abs1 .laufzeitunabhaengigKreditgeber = true := by
  decide

/-- **Live-Cross-Act-Satz 2 (MCD × `EuLawLean.Zahlungskonten` / PAD & EuGH *AFUB* C-778/18):**
    1. Eine Pflicht zum Eingang **sämtlicher** Arbeitseinkünfte auf ein beim Kreditgeber geführtes
       Zahlungskonto verstößt gegen **Art. 12 Abs. 2 Buchst. a MCD** (*AFUB* Tenor Nr. 1: `.nein`).
    2. Eine erforderliche, sachlich begrenzte Kontobindung über `11` Jahre bei `20` Jahren
       Kreditlaufzeit ohne engere nationale Grenze ist unionsrechtlich zulässig (`.ja`), während
       eine nationale 10-Jahres-Obergrenze (`some 10`) oder fehlende Erforderlichkeit (`some false`)
       zur Unzulässigkeit (`.nein`) führt. Der bloße Verlust eines Zinsnachlasses bei
       Kontoauflösung ist nach *AFUB* Tenor Nr. 2 kein Geldentgelt i. S. d. **Art. 12 Abs. 3 PAD**
       (`0` Cent → `.ja`), während ein PSD2-widriges Geldentgelt (`5 000` Cent) gegen Art. 12
       Abs. 3 PAD verstößt (`.nein`).
    3. Umgekehrt bleibt die Kopplung eines **Basiskontos** an einen Wohnimmobilienkredit nach
       **Art. 16 Abs. 9 PAD** strikt unzulässig (`false`). -/
theorem cross_act_mcd_vs_pad_afub :
    let fallAfubUnzulaessig := pruefeMcdPadKontokopplung true (some true) 10 20 none 0 (some true)
    let fall11JahreErforderlich := pruefeMcdPadKontokopplung false (some true) 11 20 none 0 (some true)
    let fall11JahreMitFrLimit := pruefeMcdPadKontokopplung false (some true) 11 20 (some 10) 0 (some true)
    let fallTeilOhneErforderlichkeit := pruefeMcdPadKontokopplung false (some false) 10 20 none 0 (some true)
    let fallBegrenztMitUnzulaessigemEntgelt :=
      pruefeMcdPadKontokopplung false (some true) 10 20 none 5000 (some false)
    fallAfubUnzulaessig.mcdKontokopplungZulaessig = .nein ∧
    fall11JahreErforderlich.mcdKontokopplungZulaessig = .ja ∧
    fall11JahreMitFrLimit.mcdKontokopplungZulaessig = .nein ∧
    fallTeilOhneErforderlichkeit.mcdKontokopplungZulaessig = .nein ∧
    fall11JahreErforderlich.padAufloesungsGeldentgeltZulaessig = .ja ∧
    fallBegrenztMitUnzulaessigemEntgelt.padAufloesungsGeldentgeltZulaessig = .nein ∧
    fall11JahreErforderlich.padBasiskontoKopplungAnKreditZulaessig = false := by
  decide

/-- **Live-Cross-Act-Satz 3 (MCD × CCD1/CCD2 × `EuLawLean.Verbraucherrechte` / VRRL):**
    1. Stationärer Wohnimmobilienkredit: VRRL Art. 3 Abs. 3 Buchst. d schließt die VRRL aus
       (`.ausgeschlossen`), allein Art. 14 Abs. 6 MCD gilt; ein stationärer Nicht-MCD-Kredit
       liefert sauber `.stationaerKeinMcdUndVrrlAusgeschlossen`.
    2. Grundstückskaufvertrag selbst: VRRL Art. 3 Abs. 3 Buchst. e liefert ebenfalls
       `.ausgeschlossen`.
    3. Fernabsatz-Wohnimmobilienkredit (MCD erfasst): VRRL liefert `.sonderregimeFinanzFernabsatz`
       (Art. 3 Abs. 1b), aber beim Widerruf bzw. der Bedenkzeit verdrängt Art. 14 Abs. 6 MCD kraft
       **Art. 16b Abs. 6 Satz 1–2 VRRL** das VRRL-Widerrufsrecht (auch bei reiner Bedenkzeit!).
    4. Regulärer unbesicherter Onlinekredit über `50 000 EUR`:
       - Am `1. 12. 2026` (ab CCD2-Geltung): Sektorvorrang zugunsten von **Art. 26 CCD2**
         (`.fernabsatzSektorvorrangArt26Ccd2`).
       - Am `1. 10. 2026` (vor CCD2-Geltung `20. 11. 2026`, aber nach VRRL-Start `19. 6. 2026`):
         Sektorvorrang zugunsten von **Art. 14 CCD1** (RL 2008/48/EG,
         `.fernabsatzSektorvorrangArt14Ccd1`), nicht bloß der VRRL-Auffangzweig!
    5. **Null-Entgelt-Fernabsatz (`entgeltCent = 0`):** Nach Art. 3 Abs. 1b VRRL bleibt auch ein
       zins- und gebührenfreier Onlinekredit im Sonderregime `.sonderregimeFinanzFernabsatz`
       (z. B. mit Option Art. 16b Abs. 7 Buchst. a → `.fernabsatzMsOptionArt16bAbs7aAufMcdArt14Abs6`).
    6. **Getrennte Wahlrechte in Art. 16b Abs. 7 Buchst. a vs. Buchst. b VRRL:**
       - Buchst. a gilt für nach **Art. 3 Abs. 2 MCD** ausgenommene Fernabsatz-Kredite
         (→ `.fernabsatzMsOptionArt16bAbs7aAufMcdArt14Abs6`).
       - Buchst. b (`msOptionArt16bAbs7bCcd2Ausnahme`) gilt eigenständig für nach **Art. 2 Abs. 2
         CCD2** ausgenommene Kredite (z. B. unbesicherter Onlinekredit über `120 000 EUR` ohne
         Renovierungszweck nach Art. 2 Abs. 2 Buchst. c CCD2: mit Option Buchst. b →
         `.fernabsatzMsOptionArt16bAbs7bAufCcd2Art26Und27`, ohne Option Buchst. b →
         `.fernabsatzVrrlArt16bAbs1`, auch wenn Option Buchst. a aktiv ist!). -/
theorem cross_act_mcd_vs_vrrl :
    let online50k :=
      vergleicheGeltungMcdVsCcd2 50000 .unbesichert
        .keinImmobilienerwerbOderErhalt false false 20261201
    let online50kVorCcd2 :=
      vergleicheGeltungMcdVsCcd2 50000 .unbesichert
        .keinImmobilienerwerbOderErhalt false false 20261001
    let online85kVorCcd2 :=
      vergleicheGeltungMcdVsCcd2 85000 .unbesichert
        .keinImmobilienerwerbOderErhalt false false 20261001
    let online120k :=
      vergleicheGeltungMcdVsCcd2 120000 .unbesichert
        .keinImmobilienerwerbOderErhalt false false 20261201
    -- 1. Regulärer Onlinekredit 50 000 EUR ab 20. 11. 2026 → Art. 26 CCD2:
    online50k.ccd2Ergebnis = .vollAnwendbar ∧
    sektorLageAusAbgrenzung online50k true false = .ccd2Art26Erfasst ∧
    bestimmeWiderrufsRegimeMcdVsVrrl (.fernabsatz .onlineBenutzeroberflaeche)
        (sektorLageAusAbgrenzung online50k true false) 100000 =
      (.sonderregimeFinanzFernabsatz, .fernabsatzSektorvorrangArt26Ccd2) ∧
    -- 2. Regulärer Onlinekredit 50 000 EUR am 1. 10. 2026 (vor CCD2) → Art. 14 CCD1:
    online50kVorCcd2.ccd2Ergebnis = .altvertragFortgeltung2008 ∧
    sektorLageAusAbgrenzung online50kVorCcd2 false false = .ccd1Art14Erfasst ∧
    bestimmeWiderrufsRegimeMcdVsVrrl (.fernabsatz .onlineBenutzeroberflaeche)
        (sektorLageAusAbgrenzung online50kVorCcd2 false false) 100000 =
      (.sonderregimeFinanzFernabsatz, .fernabsatzSektorvorrangArt14Ccd1) ∧
    bestimmeWiderrufsRegimeMcdVsVrrl .geschaeftsraum
        (sektorLageAusAbgrenzung online50kVorCcd2 false false) 100000 =
      (.ausgeschlossen, .stationaerAlleinCcd1Art14) ∧
    -- 85 000 EUR am 1. 10. 2026 (über 75 000 EUR CCD1-Grenze, vor CCD2) → Art. 16b Abs. 1 VRRL:
    online85kVorCcd2.ccd2Ergebnis = .altvertragNationalOhneRL2008_48 ∧
    bestimmeWiderrufsRegimeMcdVsVrrl (.fernabsatz .onlineBenutzeroberflaeche)
        (sektorLageAusAbgrenzung online85kVorCcd2 false false) 100000 =
      (.sonderregimeFinanzFernabsatz, .fernabsatzVrrlArt16bAbs1) ∧
    -- 3. Unbesicherter Onlinekredit 120 000 EUR ohne Renovierung (Art. 2 Abs. 2c CCD2) → Option 16b Abs. 7b:
    online120k.ccd2Ergebnis = .ausgenommen ∧
    sektorLageAusAbgrenzung online120k false true = .ccd2AusnahmeArt2Abs2 true ∧
    bestimmeWiderrufsRegimeMcdVsVrrl (.fernabsatz .onlineBenutzeroberflaeche)
        (sektorLageAusAbgrenzung online120k false true) 100000 =
      (.sonderregimeFinanzFernabsatz, .fernabsatzMsOptionArt16bAbs7bAufCcd2Art26Und27) ∧
    bestimmeWiderrufsRegimeMcdVsVrrl (.fernabsatz .onlineBenutzeroberflaeche)
        (sektorLageAusAbgrenzung online120k true false) 100000 =
      (.sonderregimeFinanzFernabsatz, .fernabsatzVrrlArt16bAbs1) ∧
    bestimmeWiderrufsRegimeMcdVsVrrl .geschaeftsraum
        (sektorLageAusAbgrenzung online120k false true) 100000 =
      (.ausgeschlossen, .stationaerKeinMcdUndVrrlAusgeschlossen) ∧
    -- 4. Null-Entgelt-Fernabsatz (`entgeltCent = 0`) behält Art.-3-Abs.-1b-Fernabsatzzweig:
    bestimmeWiderrufsRegimeMcdVsVrrl (.fernabsatz .onlineBenutzeroberflaeche)
        (.mcdAusnahmeArt3Abs2 true) 0 =
      (.sonderregimeFinanzFernabsatz, .fernabsatzMsOptionArt16bAbs7aAufMcdArt14Abs6) ∧
    bestimmeWiderrufsRegimeMcdVsVrrl (.fernabsatz .onlineBenutzeroberflaeche)
        (.ccd2AusnahmeArt2Abs2 true) 0 =
      (.sonderregimeFinanzFernabsatz, .fernabsatzMsOptionArt16bAbs7bAufCcd2Art26Und27) ∧
    bestimmeWiderrufsRegimeMcdVsVrrl (.fernabsatz .onlineBenutzeroberflaeche)
        .keinSektoralesWiderrufsrecht 0 =
      (.sonderregimeFinanzFernabsatz, .fernabsatzVrrlArt16bAbs1) ∧
    bestimmeWiderrufsRegimeMcdVsVrrl .geschaeftsraum (.mcdAusnahmeArt3Abs2 true) 0 =
      (.ausgeschlossen, .stationaerKeinMcdUndVrrlAusgeschlossen) ∧
    -- 5. Stationäre & sonstige MCD/VRRL-Konstellationen:
    bestimmeWiderrufsRegimeMcdVsVrrl .geschaeftsraum .mcdArt14Abs6Erfasst 100000 =
      (.ausgeschlossen, .stationaerAlleinMcdArt14Abs6) ∧
    bestimmeWiderrufsRegimeMcdVsVrrl .geschaeftsraum .keinSektoralesWiderrufsrecht 100000 =
      (.ausgeschlossen, .stationaerKeinMcdUndVrrlAusgeschlossen) ∧
    bestimmeWiderrufsRegimeMcdVsVrrl (.fernabsatz .onlineBenutzeroberflaeche)
        .mcdArt14Abs6Erfasst 100000 =
      (.sonderregimeFinanzFernabsatz, .fernabsatzSektorvorrangArt14Abs6Mcd) ∧
    bestimmeWiderrufsRegimeMcdVsVrrl (.fernabsatz .onlineBenutzeroberflaeche)
        (.mcdAusnahmeArt3Abs2 true) 100000 =
      (.sonderregimeFinanzFernabsatz, .fernabsatzMsOptionArt16bAbs7aAufMcdArt14Abs6) ∧
    bestimmeWiderrufsRegimeMcdVsVrrl (.fernabsatz .onlineBenutzeroberflaeche)
        (.mcdAusnahmeArt3Abs2 false) 100000 =
      (.sonderregimeFinanzFernabsatz, .fernabsatzVrrlArt16bAbs1) ∧
    bestimmeWiderrufsRegimeMcdVsVrrl (.fernabsatz .onlineBenutzeroberflaeche)
        .keinSektoralesWiderrufsrecht 100000 =
      (.sonderregimeFinanzFernabsatz, .fernabsatzVrrlArt16bAbs1) ∧
    EuLawLean.Verbraucherrechte.geltungsModus
      .immobilienrechte .kaufvertrag .geschaeftsraum (.geldpreis 30000000) = .ausgeschlossen := by
  decide

/-- Universeller Null-Entgelt-Fernabsatz-Satz (Art. 3 Abs. 1b VRRL):
    Für jeden Fernabsatz-Vertriebsweg, jede sektorale Lage und jedes Entgelt (einschließlich
    `entgeltCent = 0`) liefert die Widerrufsbrücke stets das Finanzfernabsatz-Sonderregime
    `.sonderregimeFinanzFernabsatz`, und Null-Entgelt fällt niemals auf das stationäre Regime
    zurück. -/
theorem vrrl_fernabsatz_null_entgelt_bleibt_sonderregime
    (kanal : EuLawLean.Verbraucherrechte.FernabsatzKanal)
    (sektorLage : KreditSektorLageVrrl) (entgeltCent : Cent) :
    (bestimmeWiderrufsRegimeMcdVsVrrl (.fernabsatz kanal) sektorLage entgeltCent).1 =
      .sonderregimeFinanzFernabsatz ∧
    bestimmeWiderrufsRegimeMcdVsVrrl (.fernabsatz kanal) sektorLage 0 =
      bestimmeWiderrufsRegimeMcdVsVrrl (.fernabsatz kanal) sektorLage entgeltCent := by
  have hmax : max entgeltCent 1 > 0 := Nat.lt_of_lt_of_le (Nat.zero_lt_one) (Nat.le_max_right _ _)
  unfold bestimmeWiderrufsRegimeMcdVsVrrl
  simp [EuLawLean.Verbraucherrechte.istFernabsatz, EuLawLean.Verbraucherrechte.geltungsModus,
    EuLawLean.Verbraucherrechte.gegenleistungErfasst, hmax]

/-- **Live-Cross-Act-Satz 4 (MCD × `EuLawLean.KlauselRL` / RL 93/13/EWG & EuGH C-471/24 *PKO BP*):**
    Beweist das Zusammenspiel zwischen MCD-Informationspflichten (Art. 13 Abs. 1 Buchst. ea,
    Art. 23 Abs. 6) und Klauselkontrolle (Art. 1 Abs. 2 & Art. 4 Abs. 2 RL 93/13/EWG):
    * **Art. 1 Abs. 2 (*PKO BP* Tenor Nr. 1):** Konnte der Kreditgeber Referenzwert oder Marge
      wählen, greift Art. 1 Abs. 2 nicht (`.nein`); umgekehrt führt fehlende Wahlfreiheit allein
      ohne Wiedergabe einer zwingenden Rechtsvorschrift (`some false` → `.nein`, `none` → `.offen`)
      ebenfalls nicht automatisch zu `.ja`, sondern erst bei `some true`.
    * **Art. 4 Abs. 2 (*PKO BP* Rn. 87–89 & Tenor Nr. 2 — beide Richtungen):**
      - Positives MCD-Indiz (`some true`): `mcdTransparenzIndiz = .ja`, aber ohne konkrete
        Transparenzfeststellung (`none`) bleibt `kontrollfaehigArt4Abs2 = .offen`, bei
        `some false` → `.ja`, erst bei `some true` → `.nein` (vorbehaltlich Art.-8-Erweiterung).
      - Negatives MCD-Indiz (`some false`): `mcdTransparenzIndiz = .nein`, ersetzt aber ebenfalls
        **nicht** die konkrete Transparenzprüfung — bei `none` bleibt `kontrollfaehigArt4Abs2 =
        .offen`, bei unabhängig festgestellter materieller Transparenz (`some true`) → `.nein`,
        und nur bei `some false` → `.ja`! -/
theorem cross_act_mcd_vs_klauselrl :
    -- Art. 1 Abs. 2: Wahlfreiheit schließt Ausnahme aus; fehlende Wahlfreiheit braucht zwingende Norm!
    (klauselKontrolleMcdHauptgegenstand true (some true) (some true) (some true)
        EuLawLean.KlauselRL.ohneNationaleErweiterungArt4).ausgenommenArt1Abs2 = .nein ∧
    (klauselKontrolleMcdHauptgegenstand false (some false) (some true) (some true)
        EuLawLean.KlauselRL.ohneNationaleErweiterungArt4).ausgenommenArt1Abs2 = .nein ∧
    (klauselKontrolleMcdHauptgegenstand false none (some true) (some true)
        EuLawLean.KlauselRL.ohneNationaleErweiterungArt4).ausgenommenArt1Abs2 = .offen ∧
    (klauselKontrolleMcdHauptgegenstand false (some true) (some true) (some true)
        EuLawLean.KlauselRL.ohneNationaleErweiterungArt4).ausgenommenArt1Abs2 = .ja ∧
    -- Art. 4 Abs. 2 (*PKO BP* Rn. 87–89 & Tenor Nr. 2): Positives Indiz ersetzt konkrete Prüfung nicht:
    klauselKontrolleMcdHauptgegenstand true (some false) (some true) none
        EuLawLean.KlauselRL.ohneNationaleErweiterungArt4 = ⟨.nein, .ja, .offen⟩ ∧
    klauselKontrolleMcdHauptgegenstand true (some false) (some true) (some false)
        EuLawLean.KlauselRL.ohneNationaleErweiterungArt4 = ⟨.nein, .ja, .ja⟩ ∧
    klauselKontrolleMcdHauptgegenstand true (some false) (some true) (some true)
        EuLawLean.KlauselRL.ohneNationaleErweiterungArt4 = ⟨.nein, .ja, .nein⟩ ∧
    -- Art. 4 Abs. 2 (*PKO BP* Rn. 87–89 & Tenor Nr. 2): Negatives Indiz ersetzt konkrete Prüfung nicht:
    klauselKontrolleMcdHauptgegenstand true (some false) (some false) none
        EuLawLean.KlauselRL.ohneNationaleErweiterungArt4 = ⟨.nein, .nein, .offen⟩ ∧
    klauselKontrolleMcdHauptgegenstand true (some false) (some false) (some true)
        EuLawLean.KlauselRL.ohneNationaleErweiterungArt4 = ⟨.nein, .nein, .nein⟩ ∧
    klauselKontrolleMcdHauptgegenstand true (some false) (some false) (some false)
        EuLawLean.KlauselRL.ohneNationaleErweiterungArt4 = ⟨.nein, .nein, .ja⟩ ∧
    -- Nationale Kontrollerweiterung nach Art. 8 / Art. 8a RL 93/13/EWG:
    klauselKontrolleMcdHauptgegenstand true (some false) (some true) (some true) ⟨true, false⟩ =
      ⟨.nein, .ja, .ja⟩ := by
  decide

/-- Universeller *PKO-BP*-Trennungssatz (EuGH C-471/24 Rn. 87–89 & Tenor Nr. 2):
    In **beiden** Richtungen (`mcd = some true`, `some false` oder `none`) wird das MCD-Indiz
    eigenständig ausgewiesen (`mcdTransparenzIndiz = vonOption mcd`), während
    `kontrollfaehigArt4Abs2` ausschließlich aus der konkreten Transparenzfeststellung
    `materielleTransparenzKonkreterKlausel` und der nationalen Kontrollerweiterung folgt. -/
theorem pko_bp_mcd_indiz_ersetzt_nicht_konkrete_transparenz
    (wahlfreiheit : Bool) (zwingendeNorm : Option Bool)
    (mcdInfo : Option Bool) (matTransparenz : Option Bool)
    (nat : EuLawLean.KlauselRL.NationaleKontrollerweiterungArt4Abs2) :
    (klauselKontrolleMcdHauptgegenstand wahlfreiheit zwingendeNorm mcdInfo matTransparenz nat).mcdTransparenzIndiz =
      vonOption mcdInfo ∧
    (klauselKontrolleMcdHauptgegenstand wahlfreiheit zwingendeNorm mcdInfo matTransparenz nat).kontrollfaehigArt4Abs2 =
      EuLawLean.KlauselRL.kontrollfaehigNachArt4Abs2 .hauptgegenstand matTransparenz nat := by
  simp [klauselKontrolleMcdHauptgegenstand]

/-- **Live-Cross-Act-Satz 5 (MCD × `EuLawLean.Verbandsklagen` — Anhang I Nr. (45) & Art. 22):**
    Beweist für Verstöße gegen die MCD (Anhang I Nr. `(45)` RL (EU) 2020/1828):
    1. Bei betroffenen Verbrauchern ist der Verbandsklage-Anwendungsbereich eröffnet (`.ja`), bei
       gewerblichen Immobilienkäufern (juristische Personen) hingegen ausgeschlossen (`.nein`).
    2. Beidseitige Stichtagskante am **25. Juni 2023** über Live-Aufruf von
       `Verbandsklagen.bestimmeRegimeArt22`: Klage am `20230624` → `.altesRegimeRL2009_22`,
       Klage am `20230625` → `.neuesRegimeRL2020_1828`. -/
theorem cross_act_mcd_vs_verbandsklagen :
    let verbraucher : EuLawLean.Verbandsklagen.VerbraucherLageArt3Nr1 := ⟨true, some true⟩
    let unternehmen : EuLawLean.Verbandsklagen.VerbraucherLageArt3Nr1 := ⟨false, some false⟩
    mcdAnhangINummerVerbandsklagen = 45 ∧
    mcdVerbandsklageEroeffnetUndRegime (some true) verbraucher (some true) .fortdauernd 20230624 =
      (.ja, .altesRegimeRL2009_22) ∧
    mcdVerbandsklageEroeffnetUndRegime (some true) verbraucher (some true) .fortdauernd 20230625 =
      (.ja, .neuesRegimeRL2020_1828) ∧
    mcdVerbandsklageEroeffnetUndRegime (some true) unternehmen (some true) .fortdauernd 20230625 =
      (.nein, .neuesRegimeRL2020_1828) ∧
    mcdVerbandsklageEroeffnetUndRegime (some true) verbraucher none .fortdauernd 20230625 =
      (.offen, .neuesRegimeRL2020_1828) := by
  decide

end EuLawLean.Wohnimmobilienkredit
