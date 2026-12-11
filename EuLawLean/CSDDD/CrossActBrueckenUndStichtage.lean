import EuLawLean.CSDDD.GeltungSchwellenUndOmnibusUebergang
import EuLawLean.CSDDD.SorgfaltspflichtenHaftungUndAufsicht
import EuLawLean.Hinweisgeber.GeltungUndAnwendungsbereich
import EuLawLean.Hinweisgeber.SchutzUndCrossActBruecken
import EuLawLean.RomII.GeltungUndDelikt
import EuLawLean.RomII.Sonderdelikte
import EuLawLean.RomII.SonstigeUndRechtswahl
import EuLawLean.BruesselIa.GeltungUndGerichtsstaende
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen
import EuLawLean.Geschaeftsgeheimnisse.BegriffUndSchranken
import EuLawLean.Geschaeftsgeheimnisse.VerfahrenUndAbhilfen

/-!
# CSDDD: Vollständige Stichtagsarchitektur und fünf Live-Cross-Act-Brücken (RL (EU) 2024/1760 × RL (EU) 2026/470 × Hinweisgeber-RL × Rom II × Brüssel Ia × Verbandsklagen-RL × Geschäftsgeheimnis-RL)

Rechtsakte und Fassungen:
* **CSDDD:** konsolidierte Fassung vom 18. 3. 2026 (`02024L1760-20260318`), Erstfassung
  `32024L1760`, Stop-the-Clock `32025L0794`, Omnibus I `32026L0470`.
* **Fünf Live-Cross-Act-Brücken mit echten Funktionsaufrufen in bestehende Pakete (streng
  dreiwertig monoton, ohne fest verdrahtete `some true`/`some false`-Fallen):**
  1. **Hinweisgeber-RL (`EuLawLean.Hinweisgeber.*`, `02019L1937-20241230`):**
     Schnittstelle zwischen **Art. 14 CSDDD** (Beschwerdeverfahren & Meldemechanismus ohne
     Erfordernis eines beruflichen Kontexts) und **Art. 30 & Art. 32 CSDDD** (Einbeziehung der
     CSDDD in Anhang Teil I.E.2 Ziff. vii RL (EU) 2019/1937, 50-Beschäftigten-Schwelle statt
     Nullschwelle, beruflicher Kontext erforderlich, indirekte Verengung und Verschiebung auf
     `26. 7. 2029` durch Omnibus I sowie redaktionelles Falschdatum „13. Mai 2024“ statt
     „13. Juni 2024“ in Art. 32 CSDDD / Anhang Teil I.E.2 Ziff. vii in DE/EN/FR).
  2. **Rom-II-VO (`EuLawLean.RomII.*`, `32007R0864`):**
     Internationales Deliktsrecht und Eingriffsnormwirkung (`Art. 4`, `Art. 7`, `Art. 16` Rom II)
     im Vergleich zwischen **Art. 29 Abs. 7 a. F.** (zwingende Forum-Eingriffsnorm gegen
     Drittstaats-*lex loci damni*, aber wegen Art. 1 Abs. 4 Rom II nicht in Dänemark) und der
     **Streichung des Art. 29 Abs. 7 durch Omnibus I** (`32026L0470` Art. 4 Nr. 20 Buchst. f,
     ErwG 49): Bei reinen Menschenrechtsschäden in Drittstaaten (Art. 4 Abs. 1 Rom II) hängt die
     Eingriffsnormwirkung nach Omnibus I vollständig vom nationalen Recht des Forums ab
     (ehrlich `.offen`), während bei **Umweltschäden** das unionsrechtliche Handlungsort-Wahlrecht
     des **Art. 7 Rom II** unberührt fortbesteht (strukturelle Umwelt- vs. Menschenrechts-Asymmetrie).
  3. **Brüssel-Ia-VO (`EuLawLean.BruesselIa.*`, `02012R1215-20150226`):**
     Internationale Zuständigkeit für CSDDD-Zivilklagen gegenüber **EU-Unternehmen** (Art. 4
     Abs. 1, Art. 63 Abs. 1 Brüssel Ia), **Drittlandsunternehmen** nach Art. 2 Abs. 2 CSDDD trotz
     aufsichtsrechtlichem EU-Bevollmächtigtem nach Art. 23 CSDDD (kein EU-Wohnsitz → Rückfall
     auf nationales Recht nach **Art. 6 Abs. 1** Brüssel Ia inkl. exorbitanter Gerichtsstände nach
     Art. 6 Abs. 2) sowie **Streitgenossenschaft nach Art. 8 Nr. 1 Brüssel Ia** (erfasst nur
     EU-ansässige Tochterunternehmen/Partner, niemals Drittstaatentöchter!).
  4. **Verbandsklagen-RL (`EuLawLean.Verbandsklagen.*`, `02020L1828-20260802`):**
     Kollektiver Rechtsschutz: Die CSDDD steht **nicht in Anhang I** der RL (EU) 2020/1828 (und
     Betroffene sind häufig Beschäftigte, Gemeinschaften oder juristische Personen, keine
     Verbraucher nach Art. 3 Nr. 1). Zugleich strich Omnibus I **Art. 29 Abs. 3 Buchst. d CSDDD**
     (Ermächtigung von Gewerkschaften, Menschenrechts- oder Umwelt-NGOs und NHRIs), sodass nach
     `02024L1760-20260318` gar kein unionsrechtlich vorgeschriebener Kollektivrechtsschutz für
     CSDDD-Haftungsklagen verbleibt (nur freiwilliges nationales Recht nach ErwG 49 RL (EU) 2026/470).
  5. **Geschäftsgeheimnis-RL (`EuLawLean.Geschaeftsgeheimnisse.*`, `32016L0943`):**
     Schutz von Geschäftsgeheimnissen nach Art. 2 Nr. 1, Art. 3 Abs. 2 und Art. 9 RL (EU) 2016/943
     an drei ausdrücklichen CSDDD-Schnittstellen: Lieferketten-Offenlegung (**Art. 5 Abs. 3** mit
     Gegenausnahme für Partneridentität / wesentliche Risikoermittlungsdaten und absolutem Schutz
     für Verschlusssachen), Interessenträger-Konsultation (**Art. 13 Abs. 2** „unbeschadet der
     Richtlinie (EU) 2016/943“) und gerichtliche Beweisoffenlegung (**Art. 29 Abs. 3 Buchst. e**
     i. V. m. dem Vertraulichkeitsclub nach **Art. 9 Abs. 2–3 RL (EU) 2016/943**).

Nicht modelliert:
* Nationales Zivilprozess- und Deliktsrecht der Mitgliedstaaten (z. B. nationale
  Eingriffsnormen nach Streichung des Art. 29 Abs. 7, nationale Verbands- und Streitgenossen-
  Gerichtsstände gegen Drittstaatsbeklagte nach Art. 6 Abs. 1 Brüssel Ia) — diese bleiben bei
  `none` ehrlich `.offen`.
* Datenschutzrechtliche Einzelprüfung nach DSGVO (VO (EU) 2016/679) über den Verweis in
  Art. 27 Abs. 5 Satz 2 und ErwG 96 hinaus.
-/

namespace EuLawLean.CSDDD

open EuLawLean

/-! ## Wörtliche Zitate für die fünf Cross-Act-Schnittstellen -/

def zitat_art5_3_geheimnisse : Zitat := zitat "02024L1760-20260318" "Art. 5 Abs. 3"
  "Die Mitgliedstaaten stellen sicher, dass Geschäftspartner nicht verpflichtet sind, einem \
  Unternehmen, das den sich aus der vorliegenden Richtlinie ergebenden Verpflichtungen nachkommt, \
  Informationen offenzulegen, bei denen es sich um ein Geschäftsgeheimnis im Sinne von Artikel 2 \
  Nummer 1 der Richtlinie (EU) 2016/943 handelt, unbeschadet der Offenlegung der Identität der \
  direkten oder indirekten Geschäftspartner oder wesentlicher Informationen, die zur Ermittlung \
  tatsächlicher oder potenzieller negativer Auswirkungen notwendig sind, wenn diese Informationen \
  erforderlich und mit Blick auf die Einhaltung der Sorgfaltspflichten des Unternehmens hinreichend \
  begründet sind."

def zitat_art5_3_verschlusssachen : Zitat := zitat "02024L1760-20260318" "Art. 5 Abs. 3"
  "Geschäftspartner können nicht dazu verpflichtet werden, Verschlusssachen oder andere \
  Informationen offenzulegen, durch deren Offenlegung wesentliche Sicherheitsinteressen eines \
  Staates gefährdet würden."

def zitat_art13_2_geheimnisse : Zitat := zitat "02024L1760-20260318" "Art. 13 Abs. 2"
  "Um die Konsultationen mit Interessenträgern wirksam und transparent zu gestalten, stellen \
  Unternehmen den konsultierten Interessenträgern unbeschadet der Richtlinie (EU) 2016/943 \
  erforderlichenfalls sachdienliche und umfassende Informationen zur Verfügung."

def zitat_art23_1_bevollmaechtigter : Zitat := zitat "02024L1760-20260318" "Art. 23 Abs. 1"
  "Die Mitgliedstaaten fordern, dass ein in Artikel 2 Absatz 2 genanntes Unternehmen, das in einem \
  Mitgliedstaat tätig ist, als seinen Bevollmächtigten eine natürliche oder juristische Person \
  benennt, die in einem der Mitgliedstaaten, in dem das Unternehmen tätig ist, niedergelassen oder \
  ansässig ist."

def zitat_art29_3_d_erstfassung : Zitat := zitat "32024L1760" "Art. 29 Abs. 3 Buchst. d"
  "unbeschadet der nationalen Zivilverfahrensordnungen werden angemessene Bedingungen vorgesehen, \
  unter denen ein mutmaßlich Geschädigter eine Gewerkschaft, eine nichtstaatliche Menschenrechts- \
  oder Umweltorganisation oder eine sonstige Nichtregierungsorganisation und — im Einklang mit dem \
  nationalen Recht — nationale Menschenrechtsinstitutionen mit Sitz in einem Mitgliedstaat \
  ermächtigen kann, Klagen zur Durchsetzung der Rechte des mutmaßlich Geschädigten zu erheben;"

def zitat_art29_7_erstfassung : Zitat := zitat "32024L1760" "Art. 29 Abs. 7"
  "Die Mitgliedstaaten stellen sicher, dass die nationalen Rechtsvorschriften zur Umsetzung dieses \
  Artikels zwingend Anwendung finden und Vorrang haben in Fällen, in denen das auf entsprechende \
  Ansprüche anzuwendende Recht nicht das nationale Recht eines Mitgliedstaats ist."

def zitat_art30_hinweisgeber : Zitat := zitat "02024L1760-20260318" "Art. 30"
  "Die Mitgliedstaaten treffen die erforderlichen Maßnahmen, um sicherzustellen, dass die \
  Richtlinie (EU) 2019/1937 für die Meldung von Verstößen gegen die nationalen Maßnahmen zur \
  Umsetzung dieser Richtlinie und den Schutz von Personen, die solche Verstöße melden, gilt."

def zitat_art32_aenderung_hinweisgeber : Zitat := zitat "02024L1760-20260318" "Art. 32"
  "In Teil I Nummer E.2 des Anhangs der Richtlinie (EU) 2019/1937 wird folgende Ziffer angefügt: \
  „vii) Richtlinie (EU) 2024/1760 des Europäischen Parlaments und des Rates vom 13. Mai 2024 über \
  die Sorgfaltspflichten von Unternehmen im Hinblick auf Nachhaltigkeit und zur Änderung der \
  Richtlinie (EU) 2019/1937 und Verordnung (EU) 2023/2859 (ABl. L, 2024/1760, 5.7.2024, ELI: \
  http://data.europa.eu/eli/dir/2024/1760/oj).“"

def zitat_erwg84_verbandsklagen : Zitat := zitat "32024L1760" "ErwG 84"
  "und sollte nicht so ausgelegt werden, dass für die Mitgliedstaaten eine Verpflichtung entsteht, \
  ihre Bestimmungen des nationalen Rechts über Verbandsklagen im Sinne der Richtlinie (EU) \
  2020/1828 des Europäischen Parlaments und des Rates (24) auszuweiten."

def zitat_omnibusI_erwg49_romII : Zitat := zitat "32026L0470" "ErwG 49"
  "Diese Streichung schränkt nicht die Möglichkeit der Mitgliedstaaten ein, vorzusehen, dass die \
  nationalen Rechtsvorschriften zur Umsetzung der Richtlinie (EU) 2024/1760 Eingriffsnormen gemäß \
  der Verordnung (EG) Nr. 864/2007 des Europäischen Parlaments und des Rates (14) sind, wenn das auf \
  entsprechende Ansprüche anzuwendende Recht nicht das nationale Recht eines Mitgliedstaats ist."

/-! ## Vollständige Stichtagsarchitektur (`02024L1760-20260318`, `20240725` bis `20310726`) -/

/-- Kommissions-Leitlinien zu freiwilligen Mustervertragsklauseln (Art. 18) sowie allgemeine und
    Risikofaktor-Leitlinien (Art. 19 Abs. 3 Satz 1): **26. Juli 2027**. -/
def stichtagLeitlinienUndMusterklauseln : DatumZahl := 20270726

/-- CSDDD-Umsetzung (Art. 37 Abs. 1), Mitteilung der Aufsichtsbehörden (Art. 24 Abs. 7) und
    Leitlinien Art. 19 Abs. 2 Buchst. f–g (Art. 19 Abs. 3 Satz 2): **26. Juli 2028**. -/
def stichtagUmsetzungUndBehoerdenmeldung : DatumZahl := 20280726

/-- Delegierte Rechtsakte der Kommission für Inhalt und Kriterien der Art.-16-Berichterstattung
    (Art. 16 Abs. 3): **31. März 2029**. -/
def stichtagDelegierteAkteArt16 : DatumZahl := 20290331

/-- Einheitlicher Geltungsbeginn der CSDDD-Sorgfaltspflichten nach Omnibus I (Art. 37 Abs. 1):
    **26. Juli 2029**. -/
def stichtagAnwendungEinheitlich : DatumZahl := 20290726

/-- Beginn des ersten berichtspflichtigen Geschäftsjahres nach Art. 16 (Art. 37 Abs. 1):
    **1. Januar 2030**. -/
def stichtagBerichtArt16 : DatumZahl := 20300101

/-- Benennung der ESAP-Sammelstelle (Art. 17 Abs. 3): **31. Dezember 2030**. -/
def stichtagEsapSammelstelle : DatumZahl := 20301231

/-- Beginn der ESAP-Übermittlungspflicht (Art. 17 Abs. 1): **1. Januar 2031**. -/
def stichtagEsapUebermittlung : DatumZahl := 20310101

/-- Erster Kommissions-Überprüfungsbericht (Art. 36 Abs. 2): **26. Juli 2031**. -/
def stichtagErsterBerichtArt36 : DatumZahl := 20310726

/-- Zeitphasen der CSDDD in der geltenden konsolidierten Fassung `02024L1760-20260318`. -/
inductive CsdddZeitPhase where
  | vorInkrafttreten
  | erstfassungVorStopTheClock
  | nachStopTheClockVorOmnibusI
  | nachOmnibusIVorLeitlinien2027
  | nachLeitlinienVorUmsetzung2028
  | umgesetztVorAnwendung2029
  | anwendungOhneArt16UndEsap
  | anwendungMitArt16VorEsap
  | vollanwendungMitEsap
deriving DecidableEq, Repr

/-- Bestimmt die geltende CSDDD-Phase am Stichtag `datum`. -/
def bestimmeCsdddPhase (datum : DatumZahl) : CsdddZeitPhase :=
  if datum < stichtagInkrafttretenCsddd2024 then .vorInkrafttreten
  else if datum < stichtagInkrafttretenStopTheClock then .erstfassungVorStopTheClock
  else if datum < stichtagInkrafttretenOmnibusI then .nachStopTheClockVorOmnibusI
  else if datum < stichtagLeitlinienUndMusterklauseln then .nachOmnibusIVorLeitlinien2027
  else if datum < stichtagUmsetzungUndBehoerdenmeldung then .nachLeitlinienVorUmsetzung2028
  else if datum < stichtagAnwendungEinheitlich then .umgesetztVorAnwendung2029
  else if datum < stichtagBerichtArt16 then .anwendungOhneArt16UndEsap
  else if datum < stichtagEsapUebermittlung then .anwendungMitArt16VorEsap
  else .vollanwendungMitEsap

/-! ## Brücke 1: Hinweisgeber-RL (`EuLawLean.Hinweisgeber.*`) × CSDDD Art. 14, 30, 32 -/

/-- Sachverhalt für die zweispurige Melde- und Schutzprüfung zwischen CSDDD (Art. 14, 30, 32)
    und Hinweisgeber-RL (EU) 2019/1937 (Art. 2, 4, 6).
    Alle optionalen Angaben bleiben bei Auslassung ehrlich `none` bzw. `.offen`. -/
structure HinweisgeberCsdddFall where
  /-- Prüfungsstichtag im Format `JJJJMMTT` (einheitlicher Omnibus-I-Geltungsbeginn: `20290726`). -/
  datum : DatumZahl
  /-- Fällt das konkrete Unternehmen in den Anwendungsbereich der CSDDD (z. B. Ergebnis aus
      `faelltInGeltungsbereichArt2`)? Maßgeblich für die verpflichtende Bereitstellung von Art. 14. -/
  unternehmenImAnwendungsbereichCsddd : Ergebnis := .offen
  /-- Ist das nationale CSDDD-Umsetzungsrecht im maßgeblichen Mitgliedstaat am `datum` anwendbar? -/
  nationalesUmsetzungsrechtAnwendbar : Option Bool := none
  /-- Personen- und Kontextkategorie nach Art. 4 RL (EU) 2019/1937. -/
  personKat : Hinweisgeber.PersonenKategorieArt4
  /-- Erlangung der Informationen im beruflichen Kontext (Art. 4 RL (EU) 2019/1937)? -/
  imBeruflichenKontext : Option Bool := none
  /-- Schutzvoraussetzungen nach Art. 6 Abs. 1 RL (EU) 2019/1937 — erfasst ausdrücklich auch den
      **begründeten (gutgläubigen) Irrtum** über Wahrheit (`hinreichenderGrundWahrheit`) und
      Anwendungsbereich (`hinreichenderGrundAnwendungsbereich`)! -/
  schutzLageArt6 : Hinweisgeber.SchutzLageArt6
  /-- Nationale Pflicht zur Bearbeitung anonymer Meldungen nach Art. 6 Abs. 2 RL (EU) 2019/1937. -/
  nationaleAnonymePflichtRL2019 : Option Bool := none
  /-- Beschwerdeführer-Kategorie nach Art. 14 Abs. 2 CSDDD. -/
  beschwerdeKatArt14 : BeschwerdefuehrerArt14
  /-- Berechtigte Bedenken hinsichtlich negativer Auswirkungen (Art. 14 Abs. 1 CSDDD)? -/
  berechtigteBedenkenArt14 : Option Bool := none
  /-- Betrifft die Beschwerde negative Umweltauswirkungen (erforderlich für Art. 14 Abs. 2 Buchst. c)? -/
  betrifftUmwelt : Option Bool := none
  /-- Informationen oder Bedenken über tatsächliche/potenzielle Auswirkungen für den
      Meldemechanismus nach Art. 14 Abs. 5 CSDDD? -/
  meldungInformationArt14Abs5 : Option Bool := none
deriving DecidableEq, Repr

/-- Ergebnis der zweispurigen Melde- und Schutzprüfung zwischen CSDDD (Art. 14) und
    Hinweisgeber-RL (EU) 2019/1937 (Art. 2, 4, 6 i. V. m. Art. 30 und Art. 32 CSDDD). -/
structure HinweisgeberCsdddAbgleich where
  /-- Anhangsstellung der CSDDD in `02019L1937-20241230` (live aus `EuLawLean.Hinweisgeber`). -/
  anhangStellungCsddd : Hinweisgeber.AnhangStellung
  /-- Löst die CSDDD die 0-Beschäftigten-Schwelle nach Art. 8 Abs. 4 RL (EU) 2019/1937 aus?
      (Live-Aufruf: `false`, da Anhang Teil I.E.2 außerhalb von Teil I.B/II liegt!) -/
  nullSchwelleHinweisgeber : Bool
  /-- Ist der einheitliche unionsrechtliche Anwendungsstichtag (`26. 7. 2029` nach Art. 37 Abs. 1
      i. d. F. Omnibus I) erreicht? (Bloßes Fristmerkmal — ersetzt *nicht* die konkrete Erfassung
      des Unternehmens und die Anwendbarkeit des nationalen Umsetzungsrechts!) -/
  unionsrechtlicherStichtagErreicht : Bool
  /-- Greift der Hinweisgeberschutz nach Art. 2, 4, 6 Abs. 1 RL (EU) 2019/1937 i. V. m. Art. 30/32
      CSDDD? Erfordert Stichtag + anwendbares nationales Umsetzungsrecht + beruflichen Kontext +
      Art.-6-Schutzvoraussetzungen (schützt bei begründetem Irrtum über den Anwendungsbereich auch
      dann, wenn das konkrete Unternehmen tatsächlich außerhalb von Art. 2 CSDDD liegt!). -/
  hinweisgeberSchutzRL2019_1937 : Ergebnis
  /-- Pflicht zur Bearbeitung anonymer Meldungen nach Art. 6 Abs. 2 RL (EU) 2019/1937
      (live: ohne nationale Anordnung `.offen`). -/
  anonymePflichtHinweisgeberRL : Ergebnis
  /-- Besteht im konkreten Fall ein verpflichtender Zugang zum unternehmensinternen
      CSDDD-Beschwerde- oder Meldemechanismus nach Art. 14 Abs. 1–5?
      Verlangt Stichtag + konkrete CSDDD-Erfassung des Unternehmens + anwendbares nationales
      Umsetzungsrecht + Art.-14-Zulässigkeit (kein beruflicher Kontext erforderlich!). -/
  csdddArt14Zugang : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 1 (Live-Aufruf `EuLawLean.Hinweisgeber.*`):**
    Vergleicht für eine konkrete Meldekonstellation die unionsrechtliche Erfassung über
    **Art. 30/32 CSDDD × RL (EU) 2019/1937** mit dem **Art.-14-CSDDD-Mechanismus** unter strikter
    Trennung von unionsrechtlichem Stichtag (`26. 7. 2029`), konkreter Unternehmenserfassung,
    nationalem Umsetzungsrecht und gutgläubigem Irrtum nach Art. 6 Abs. 1 RL (EU) 2019/1937. -/
def brueckeHinweisgeberCsddd (fall : HinweisgeberCsdddFall) : HinweisgeberCsdddAbgleich :=
  let stellung := Hinweisgeber.anhangStellung .csddd_2024_1760
  let nullSchwelle := Hinweisgeber.unterliegtNullSchwelleArt8Abs4 .csddd_2024_1760
  let stichtagErreicht := zeitlichAnwendbarArt37 .omnibusI2026 .welle1Supergross fall.datum
  let rechtsrahmenAktiv :=
    ergebnisUnd (vonBool stichtagErreicht)
      (optionBoolZuErgebnis fall.nationalesUmsetzungsrechtAnwendbar)
  let sachlichWB := Hinweisgeber.sachlichErfasstArt2 (.anhangRechtsakt .umweltschutz)
  let persoenlichWB := Hinweisgeber.persoenlichErfasstArt4 fall.personKat fall.imBeruflichenKontext
  let schutzArt6 := Hinweisgeber.schutzAnspruchArt6Abs1 fall.schutzLageArt6
  let wbGesamt :=
    ergebnisUnd rechtsrahmenAktiv
      (ergebnisUnd sachlichWB (ergebnisUnd persoenlichWB schutzArt6))
  let anonymWB := Hinweisgeber.pflichtAnonymeMeldungBearbeitenArt6Abs2 false fall.nationaleAnonymePflichtRL2019
  let art14Beschwerde :=
    beschwerdebefugtArt14Abs2 fall.beschwerdeKatArt14 fall.berechtigteBedenkenArt14 fall.betrifftUmwelt
  let art14Meldung := meldungZulaessigArt14Abs5 fall.meldungInformationArt14Abs5
  let art14Gesamt :=
    ergebnisUnd rechtsrahmenAktiv
      (ergebnisUnd fall.unternehmenImAnwendungsbereichCsddd
        (ergebnisOder art14Beschwerde art14Meldung))
  { anhangStellungCsddd := stellung
    nullSchwelleHinweisgeber := nullSchwelle
    unionsrechtlicherStichtagErreicht := stichtagErreicht
    hinweisgeberSchutzRL2019_1937 := wbGesamt
    anonymePflichtHinweisgeberRL := anonymWB
    csdddArt14Zugang := art14Gesamt }

/-! ## Brücke 2: Rom-II-VO (`EuLawLean.RomII.*`) × CSDDD Art. 29 Abs. 7 a. F. vs. Omnibus I -/

/-- Art des behaupteten Lieferkettenschadens für die kollisionsrechtliche Weiche zwischen
    Art. 4 Rom II (allgemeines Delikt / Menschenrechte) und Art. 7 Rom II (Umweltschädigung). -/
inductive CsdddSchadensArtRomII where
  /-- Reine Menschenrechtsverletzung (kein Umweltschaden i. S. d. Art. 7 Rom II) → Art. 4 Rom II. -/
  | menschenrechteArt4 (fall : RomII.DeliktFall)
  /-- Umweltschädigung oder daraus herrührender Personen- oder Sachschaden → Art. 7 Rom II (Wahlrecht!). -/
  | umweltschaedigungArt7 (fall : RomII.UmweltFall)
deriving DecidableEq, Repr

/-- Prüft anhand des nach Rom II ermittelten Deliktsstatuts, ob das anwendbare Recht **nicht**
    das nationale Recht eines EU-Mitgliedstaats ist (Tatbestandsvoraussetzung des Art. 29 Abs. 7 a. F.).
    Ist Rom II nicht anwendbar (`.nichtAnwendbar`, z. B. vor dänischen Gerichten nach Art. 1 Abs. 4
    Rom II), lässt sich allein aus der Unanwendbarkeit der Rom-II-VO nicht schließen, ob das
    nationale Kollisionsrecht Dänemarks ein Drittstaatsstatut beruft → ehrlich `.offen`! -/
def statutIstKeinMitgliedstaatsrecht : RomII.Rechtsbestimmung → Ergebnis
  | .recht (.drittstaat _) => .ja
  | .recht (.mitgliedstaat _) => .nein
  | .unionsrechtsaktUnmittelbar => .nein
  | .nichtAnwendbar => .offen
  | .offen => .offen

/-- Ergebnis der kollisionsrechtlichen Prüfung nach Rom II × CSDDD Art. 29 Abs. 7 (a. F. vs. n. F.). -/
structure RomIICsdddAbgleich where
  /-- Nach Rom II (Art. 4 bzw. Art. 7) grundsätzlich berufenes Deliktsstatut (live aus `RomII`).
      Vor dänischen Gerichten (`.DK`) wegen Art. 1 Abs. 4 Rom II stets `.nichtAnwendbar`. -/
  deliktsstatutRomII : RomII.Rechtsbestimmung
  /-- Ordnet **Art. 29 Abs. 7 a. F.** selbst den zwingenden Vorrang des Umsetzungsrechts an?
      * Nur unter `erstfassung2024` / `stopTheClock2025` und **ausschließlich dann, wenn das nach
        dem einschlägigen Kollisionsrecht berufene Statut kein Mitgliedstaatsrecht ist** (bei z. B.
        französischem Deliktsstatut vor deutschem Forum → `.nein`!).
      * Nach Art. 29 Abs. 7 i. V. m. Art. 39 `RL (EU) 2024/1760` a. F. waren auch **dänische
        Gerichte** (`.DK`) vom eigenständigen Richtlinienvorrang erfasst, sofern das nach dänischem
        nationalem IPR berufene Statut Drittstaatsrecht war (`drittstaatsstatutNachNationalemIpr`:
        `none` → `.offen`, `some true` → `.ja`, `some false` → `.nein`).
      * Unter `omnibusI2026` stets `.nein` (Art. 29 Abs. 7 wurde gestrichen). -/
  richtlinienVorrangArt29Abs7 : Ergebnis
  /-- Greift unabhängig von Art. 29 Abs. 7 a. F. eine **eigenständige Eingriffsnorm des Forums**
      nach Art. 16 Rom II ein (`nationalesForumOrdnetEingriffsnormAn`; vor `.DK` wegen Art. 1 Abs. 4
      Rom II stets `.nein`)? -/
  eigenstaendigeForumEingriffsnormArt16RomII : Ergebnis
  /-- Gesamtergebnis für den Eingriffsnorm-Durchgriff nach **Art. 16 Rom II**
      (Disjunktion aus Richtlinienvorrang nach Art. 29 Abs. 7 a. F. und eigenständiger
      Forum-Eingriffsnorm; vor `.DK` wegen Art. 1 Abs. 4 Rom II stets `.nein`, weil Art. 16 Rom II
      in Dänemark nicht gilt!). -/
  forumEingriffsnormArt16RomII : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 2 (Live-Aufruf `EuLawLean.RomII.*`):**
    Bestimmt zuerst das Deliktsstatut (`art4DeliktRecht` / `art7UmweltRecht`), prüft anschließend
    den historischen Richtlinienvorrang des **Art. 29 Abs. 7 a. F.** streng gegen den
    Drittstaatsstatut-Status des ermittelten Statuts (vor dänischen Gerichten mangels Rom-II-Geltung
    über `drittstaatsstatutNachNationalemIpr`, Art. 29 Abs. 7 i. V. m. Art. 39 a. F.) und beurteilt
    den Eingriffsnorm-Durchgriff nach **Art. 16 Rom II** (`art16EingriffsnormAnwendbar`, vor `.DK`
    nach Art. 1 Abs. 4 Rom II stets `.nein`) gesondert. -/
def brueckeRomIICsddd
    (fassung : CsdddFassung)
    (forum : Mitgliedstaat)
    (schaden : CsdddSchadensArtRomII)
    (nationalesForumOrdnetEingriffsnormAn : Option Bool := none)
    (drittstaatsstatutNachNationalemIpr : Option Bool := none) : RomIICsdddAbgleich :=
  let statut :=
    if !RomII.istRomIIMitgliedstaat (.mitgliedstaat forum) then .nichtAnwendbar
    else
      match schaden with
      | .menschenrechteArt4 d => RomII.art4DeliktRecht d
      | .umweltschaedigungArt7 u => RomII.art7UmweltRecht u
  let rlVorrang : Ergebnis :=
    match fassung with
    | .omnibusI2026 => .nein
    | .erstfassung2024 | .stopTheClock2025 =>
      if !RomII.istRomIIMitgliedstaat (.mitgliedstaat forum) then
        optionBoolZuErgebnis drittstaatsstatutNachNationalemIpr
      else
        match statutIstKeinMitgliedstaatsrecht statut with
        | .ja => RomII.art16EingriffsnormAnwendbar forum (.mitgliedstaat forum) (some true)
        | .nein => .nein
        | .offen => .offen
  let eigenstaendig :=
    RomII.art16EingriffsnormAnwendbar forum (.mitgliedstaat forum) nationalesForumOrdnetEingriffsnormAn
  let gesamt : Ergebnis :=
    if !RomII.istRomIIMitgliedstaat (.mitgliedstaat forum) then .nein
    else ergebnisOder rlVorrang eigenstaendig
  { deliktsstatutRomII := statut
    richtlinienVorrangArt29Abs7 := rlVorrang
    eigenstaendigeForumEingriffsnormArt16RomII := eigenstaendig
    forumEingriffsnormArt16RomII := gesamt }

/-! ## Brücke 3: Brüssel-Ia-VO (`EuLawLean.BruesselIa.*`) × CSDDD Art. 2 & Art. 23 -/

/-- Ergebnis der internationalen Zuständigkeitsprüfung nach Brüssel Ia für eine CSDDD-Zivilklage. -/
structure BruesselIaCsdddAbgleich where
  /-- Maßgebliches Zuständigkeitsregime nach Art. 4–6 Brüssel Ia (live aus `BruesselIa`, unter
      ausdrücklicher Weiterreichung aller Vorbehalte des Art. 6 Abs. 1 wie Art. 18 Abs. 1,
      Art. 21 Abs. 2, Art. 24 und Art. 25!). -/
  zustaendigkeitsRegime : BruesselIa.ZustaendigkeitsRegime
  /-- Besteht der allgemeine Gerichtsstand nach Art. 4 Abs. 1 Brüssel Ia im `forum`? -/
  allgemeinerGerichtsstandArt4 : Ergebnis
  /-- Sind nationale (auch exorbitante) Gerichtsstände nach Art. 5 Abs. 2 vs. Art. 6 Abs. 2
      zulässig? Bei Eingreifen eines Art.-6-Abs.-1-Vorbehalts (z. B. Art. 25
      Gerichtsstandsvereinbarung) stets `.nein`! -/
  exorbitanterGerichtsstandArt6 : Ergebnis
  /-- Kann ein mitverklagtes Tochterunternehmen bzw. ein Geschäftspartner über den
      Streitgenossengerichtsstand des **Art. 8 Nr. 1 Brüssel Ia** am EU-Ankerforum mitverklagt
      werden? (Nur bei EU-Wohnsitz des Mitbeklagten — niemals bei Drittstaatentochter!) -/
  streitgenossenGerichtsstandArt8Nr1 : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 3 (Live-Aufruf `EuLawLean.BruesselIa.*`):**
    Prüft die internationale zivilgerichtliche Zuständigkeit gegenüber EU-Unternehmen (Art. 2 Abs. 1),
    Drittlandsunternehmen (Art. 2 Abs. 2 — Beachte: der aufsichtsrechtliche Bevollmächtigte nach
    Art. 23 CSDDD begründet keinen Wohnsitz nach Art. 63 Abs. 1 Brüssel Ia!) und mitverklagten
    Tochterunternehmen (EU vs. Drittstaat) nach Art. 8 Nr. 1 Brüssel Ia.
    Reicht den Vorbehalt des Art. 6 Abs. 1 (`vorbehaltArt6`, explizit anzugeben — kein stilles
    Unterdrücken von Art. 18 Abs. 1, Art. 21 Abs. 2, Art. 24 oder Art. 25!) unmittelbar an
    `BruesselIa.zustaendigkeitsRegimeArt4Bis6` und `BruesselIa.exorbitanterGerichtsstandZulaessig`
    weiter. -/
def brueckeBruesselIaCsddd
    (forum : Mitgliedstaat)
    (hauptbeklagterWohnsitzArt63 : BruesselIa.Staat)
    (klaegerWohnsitz : BruesselIa.Staat)
    (vorbehaltArt6 : BruesselIa.DrittstaatsVorbehaltArt6)
    (mitbeklagterWohnsitz : BruesselIa.Staat)
    (zusammenVerklagt : Bool)
    (engeBeziehungKonnexitaet : Option Bool)
    (lArt26 : BruesselIa.LesartArt26Drittstaat := .wortlautArt6Abs1) : BruesselIaCsdddAbgleich :=
  let forumStaat := BruesselIa.Staat.mitgliedstaat forum
  let regime :=
    BruesselIa.zustaendigkeitsRegimeArt4Bis6 forumStaat hauptbeklagterWohnsitzArt63 vorbehaltArt6 lArt26
  let art4 := BruesselIa.allgemeinerGerichtsstandArt4 forumStaat hauptbeklagterWohnsitzArt63
    hauptbeklagterWohnsitzArt63
  let exorb :=
    match regime with
    | .bruesselIa => .nein
    | _ =>
      BruesselIa.exorbitanterGerichtsstandZulaessig forumStaat hauptbeklagterWohnsitzArt63
        klaegerWohnsitz vorbehaltArt6
  let art8 := BruesselIa.gerichtsstandStreitgenossenArt8Nr1 {
    forum := forumStaat
    ankerbeklagterWohnsitz := hauptbeklagterWohnsitzArt63
    mitbeklagterWohnsitz := mitbeklagterWohnsitz
    zusammenVerklagt := zusammenVerklagt
    engeBeziehungKonnexitaet := engeBeziehungKonnexitaet
  }
  { zustaendigkeitsRegime := regime
    allgemeinerGerichtsstandArt4 := art4
    exorbitanterGerichtsstandArt6 := exorb
    streitgenossenGerichtsstandArt8Nr1 := art8 }

/-! ## Brücke 4: Verbandsklagen-RL (`EuLawLean.Verbandsklagen.*`) × CSDDD Art. 29 Abs. 3 Buchst. d -/

/-- Ergebnis der Prüfung kollektiven Rechtsschutzes für CSDDD-Verstöße. -/
structure VerbandsklagenCsdddAbgleich where
  /-- Ist der unionsrechtliche Anwendungsbereich der Verbandsklagen-RL (EU) 2020/1828 eröffnet
      (live über `anwendungsbereichEroeffnetArt2` — CSDDD steht *nicht* in Anhang I!)? -/
  verbandsklagenRL2020_1828Eroeffnet : Ergebnis
  /-- Handelt es sich bei den Geschädigten um Verbraucher nach Art. 3 Nr. 1 RL (EU) 2020/1828
      (live über `istVerbraucherArt3Nr1`)? -/
  geschaedigteSindVerbraucherArt3Nr1 : Ergebnis
  /-- Besteht die unionsrechtlich vorgegebene Prozessstandschaft nach **Art. 29 Abs. 3 Buchst. d
      CSDDD**? Vor Omnibus I nach den Kriterien des Art. 29 Abs. 3 Buchst. d a. F.; nach Omnibus I
      stets `.nein` (ersatzlos gestrichen!). -/
  unionsrechtlicheProzessstandschaftArt29Abs3d : Ergebnis
  /-- Ist eine kollektive Klage / Verbandsklage nach dem jeweils anwendbaren Recht zulässig?
      * Vor Omnibus I: Art. 29 Abs. 3 Buchst. d a. F. ODER eigenständige nationale Verbandsklage.
      * Nach Omnibus I (`02024L1760-20260318`, ErwG 49 RL (EU) 2026/470): richtet sich
        **ausschließlich** nach den Voraussetzungen des anwendbaren nationalen Rechts — vollständig
        entkoppelt vom gestrichenen Art. 29 Abs. 3 Buchst. d a. F.! -/
  kollektiveKlageNachAnwendbaremRecht : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 4 (Live-Aufruf `EuLawLean.Verbandsklagen.*`):**
    Verknüpft die Verbandsklagen-RL (`02020L1828-20260802`) mit dem Wegfall des Art. 29 Abs. 3
    Buchst. d CSDDD durch Omnibus I (`RL (EU) 2026/470`, ErwG 49). -/
def brueckeVerbandsklagenCsddd
    (fassung : CsdddFassung)
    (verstossDurchUnternehmer : Option Bool)
    (verbraucherLage : Verbandsklagen.VerbraucherLageArt3Nr1)
    (kollektivinteressenVerbraucher : Option Bool)
    (nationaleAusdehnungErwG18 : Bool)
    (ermaechtigungArt29Abs3dAlt : Option Bool)
    (nationaleKollektivklageVoraussetzungenErfuellt : Option Bool) :
    VerbandsklagenCsdddAbgleich :=
  let vkl := Verbandsklagen.anwendungsbereichEroeffnetArt2 {
    verstossDurchUnternehmer := verstossDurchUnternehmer
    normInAnhangI := false -- RL (EU) 2024/1760 steht nicht in Anhang I der RL (EU) 2020/1828!
    kollektivinteressenVerbraucherBetroffenOderBedroht := kollektivinteressenVerbraucher
    zeitstatus := .fortdauernd
    nationaleAusdehnungErwG18 := nationaleAusdehnungErwG18
  }
  let verbraucher := Verbandsklagen.istVerbraucherArt3Nr1 verbraucherLage
  let unionArt29Abs3d :=
    match fassung with
    | .erstfassung2024 | .stopTheClock2025 => optionBoolZuErgebnis ermaechtigungArt29Abs3dAlt
    | .omnibusI2026 => .nein
  let kollektivGesamt :=
    match fassung with
    | .erstfassung2024 | .stopTheClock2025 =>
      ergebnisOder (optionBoolZuErgebnis ermaechtigungArt29Abs3dAlt)
        (optionBoolZuErgebnis nationaleKollektivklageVoraussetzungenErfuellt)
    | .omnibusI2026 =>
      optionBoolZuErgebnis nationaleKollektivklageVoraussetzungenErfuellt
  { verbandsklagenRL2020_1828Eroeffnet := vkl
    geschaedigteSindVerbraucherArt3Nr1 := verbraucher
    unionsrechtlicheProzessstandschaftArt29Abs3d := unionArt29Abs3d
    kollektiveKlageNachAnwendbaremRecht := kollektivGesamt }

/-! ## Brücke 5: Geschäftsgeheimnis-RL (`EuLawLean.Geschaeftsgeheimnisse.*`) × CSDDD Art. 5 Abs. 3, 13 Abs. 2, 29 Abs. 3 Buchst. e -/

/-- Gewählte gerichtliche Schutzmaßnahme bei Beweisoffenlegung nach Art. 29 Abs. 3 Buchst. e CSDDD.
    Art. 29 Abs. 3 Buchst. e verlangt „wirksame Maßnahmen“ zum Schutz vertraulicher Informationen —
    ein Vertraulichkeitsclub nach Art. 9 RL (EU) 2016/943 ist **keine** notwendige Bedingung, wenn
    andere wirksame Schutzmaßnahmen eingesetzt werden oder Art. 9 RL (EU) 2016/943 (Verfahren wegen
    rechtswidrigen Erwerbs/Nutzung/Offenlegung eines Geschäftsgeheimnisses) nicht einschlägig ist! -/
inductive SchutzmassnahmeArt29Abs3e where
  /-- Andere wirksame gerichtliche Schutzmaßnahme nach Art. 29 Abs. 3 Buchst. e UAbs. 3
      (z. B. Schwärzung, nichtvertrauliche Fassung, in-camera-Prüfung ohne Vertraulichkeitsclub). -/
  | andereWirksameSchutzmassnahme
  /-- Gerichtlicher Vertraulichkeitsclub: die spezifischen Anforderungen des Art. 9 Abs. 2–3
      RL (EU) 2016/943 (`vertraulichkeitsClubKonformArt9`) greifen nur, sofern Art. 9 RL (EU)
      2016/943 für das Verfahren einschlägig ist (`art9RL2016_943Einschlaegig`). -/
  | vertraulichkeitsClub
      (art9RL2016_943Einschlaegig : Option Bool)
      (club : Geschaeftsgeheimnisse.VertraulichkeitsClubLageArt9)
deriving DecidableEq, Repr

/-- Offenlegungskontext an der Schnittstelle von CSDDD und RL (EU) 2016/943. -/
inductive GeheimnisKontextCsddd where
  /-- Art. 5 Abs. 3: Geheimnisschutzschranke für Geschäftspartner gegenüber dem verpflichteten
      Unternehmen. Art. 5 Abs. 3 begrenzt den Geheimnisschutz bei Partneridentität / wesentlichen
      Risikoermittlungsdaten, begründet aber **nicht** aus sich heraus für jedes Nichtgeheimnis eine
      eigenständige Offenlegungspflicht (`anderweitigeOffenlegungsgrundlage` bleibt erforderlich!). -/
  | lieferketteArt5Abs3
      (verschlusssacheOderSicherheitsinteresse : Option Bool)
      (partnerIdentitaetOderWesentlicheRisikoInfo : Option Bool)
      (erforderlichUndHinreichendBegruendet : Option Bool)
      (anderweitigeOffenlegungsgrundlage : Option Bool := none)
  /-- Art. 13 Abs. 2: Informationsbereitstellung an konsultierte Interessenträger („unbeschadet
      der Richtlinie (EU) 2016/943“). -/
  | interessentraegerKonsultationArt13Abs2
      (informationSachdienlichUndRelevant : Option Bool)
  /-- Art. 29 Abs. 3 Buchst. e: Gerichtliche Anordnung zur Beweisoffenlegung im Zivilprozess
      (mit differenzierter Prüfung von Art. 9 RL (EU) 2016/943 nur bei Einschlägigkeit und Wahl
      eines Vertraulichkeitsclubs!). -/
  | gerichtsverfahrenBeweisArt29Abs3e
      (beweisLage : BeweisoffenlegungLageArt29Abs3e)
      (schutzmassnahme : Option SchutzmassnahmeArt29Abs3e := none)
deriving DecidableEq, Repr

/-- Ergebnis der Geheimnisschutz-Brücke zwischen CSDDD und RL (EU) 2016/943. -/
structure GeschaeftsgeheimnisCsdddAbgleich where
  /-- Liegt ein Geschäftsgeheimnis nach Art. 2 Nr. 1 RL (EU) 2016/943 vor (live)? -/
  istGeschaeftsgeheimnis : Ergebnis
  /-- Besteht eine CSDDD-Offenlegungspflicht bzw. zulässige gerichtliche Offenlegungsanordnung? -/
  offenlegungZulaessigOderPflicht : Ergebnis
  /-- Ist eine danach erfolgende Offenlegung über **Art. 3 Abs. 2 RL (EU) 2016/943** (live)
      als unionsrechtlich vorgeschrieben/erlaubt rechtmäßig? -/
  rechtmaessigkeitNachArt3Abs2RL2016_943 : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 5 (Live-Aufruf `EuLawLean.Geschaeftsgeheimnisse.*`):**
    Prüft die drei gesetzlich geregelten Schnittstellen zwischen CSDDD und Geschäftsgeheimnis-RL
    (`istGeschaeftsgeheimnis`, `handlungRechtmaessigArt3Abs2`, `vertraulichkeitsClubKonformArt9`). -/
def brueckeGeschaeftsgeheimnisseCsddd
    (kriterien : Geschaeftsgeheimnisse.GeschaeftsgeheimnisKriterien)
    (kontext : GeheimnisKontextCsddd) : GeschaeftsgeheimnisCsdddAbgleich :=
  let istGeh := Geschaeftsgeheimnisse.istGeschaeftsgeheimnis kriterien
  let offenlegung : Ergebnis :=
    match kontext with
    | .lieferketteArt5Abs3 verschluss wesentlich erfBegr offenlegungsGrundlage =>
      -- Verschlusssachen / wesentliche Sicherheitsinteressen schließen Pflicht stets aus!
      let sicherFrei := optionBoolNichtZuErgebnis verschluss
      let gegenausnahme :=
        ergebnisUnd (optionBoolZuErgebnis wesentlich) (optionBoolZuErgebnis erfBegr)
      let nichtDurchGeheimnisschutzGesperrt :=
        match istGeh with
        | .nein => sicherFrei
        | .ja => ergebnisUnd sicherFrei gegenausnahme
        | .offen => ergebnisUnd sicherFrei (ergebnisOder .offen gegenausnahme)
      -- Art. 5 Abs. 3 begründet für sich allein keine Offenlegungspflicht ohne anderweitige Grundlage!
      ergebnisUnd nichtDurchGeheimnisschutzGesperrt (optionBoolZuErgebnis offenlegungsGrundlage)
    | .interessentraegerKonsultationArt13Abs2 sachdienlich =>
      -- Art. 13 Abs. 2 gilt „unbeschadet der Richtlinie (EU) 2016/943“: bei Geschäftsgeheimnis keine Pflicht
      ergebnisUnd (ergebnisNicht istGeh) (optionBoolZuErgebnis sachdienlich)
    | .gerichtsverfahrenBeweisArt29Abs3e bLage schutz =>
      let beweisOk := beweisoffenlegungZulaessigArt29Abs3e bLage
      match istGeh with
      | .nein => beweisOk
      | .ja =>
        match schutz with
        | some .andereWirksameSchutzmassnahme => beweisOk
        | some (.vertraulichkeitsClub art9Einschlaegig club) =>
          let clubOk := Geschaeftsgeheimnisse.vertraulichkeitsClubKonformArt9 club
          match art9Einschlaegig with
          | some false => beweisOk
          | some true => ergebnisUnd beweisOk clubOk
          | none =>
            match clubOk with
            | .ja => beweisOk
            | _ => ergebnisUnd beweisOk .offen
        | none => ergebnisUnd beweisOk .offen
      | .offen =>
        match schutz with
        | some .andereWirksameSchutzmassnahme => beweisOk
        | some (.vertraulichkeitsClub (some false) _) => beweisOk
        | some (.vertraulichkeitsClub _ club) =>
          match Geschaeftsgeheimnisse.vertraulichkeitsClubKonformArt9 club with
          | .ja => beweisOk
          | _ => ergebnisUnd beweisOk .offen
        | none => ergebnisUnd beweisOk .offen
  let rechtmArt3Abs2 :=
    match offenlegung with
    | .ja => Geschaeftsgeheimnisse.handlungRechtmaessigArt3Abs2 (some true)
    | .nein => Geschaeftsgeheimnisse.handlungRechtmaessigArt3Abs2 (some false)
    | .offen => Geschaeftsgeheimnisse.handlungRechtmaessigArt3Abs2 none
  { istGeschaeftsgeheimnis := istGeh
    offenlegungZulaessigOderPflicht := offenlegung
    rechtmaessigkeitNachArt3Abs2RL2016_943 := rechtmArt3Abs2 }

/-! ## Beweise für Stichtage und alle fünf Live-Cross-Act-Brücken -/

/-- Strenge chronologische Ordnung der gesamten CSDDD-Stichtagskette (`20240725` bis `20310726`). -/
theorem stichtags_kette_streng_monoton :
    stichtagInkrafttretenCsddd2024 < stichtagInkrafttretenStopTheClock ∧
    stichtagInkrafttretenStopTheClock < stichtagInkrafttretenOmnibusI ∧
    stichtagInkrafttretenOmnibusI < stichtagLeitlinienUndMusterklauseln ∧
    stichtagLeitlinienUndMusterklauseln < stichtagUmsetzungUndBehoerdenmeldung ∧
    stichtagUmsetzungUndBehoerdenmeldung < stichtagDelegierteAkteArt16 ∧
    stichtagDelegierteAkteArt16 < stichtagAnwendungEinheitlich ∧
    stichtagAnwendungEinheitlich < stichtagBerichtArt16 ∧
    stichtagBerichtArt16 < stichtagEsapSammelstelle ∧
    stichtagEsapSammelstelle < stichtagEsapUebermittlung ∧
    stichtagEsapUebermittlung < stichtagErsterBerichtArt36 := by
  decide

/-- **Brücke 1 (Beweis):**
    * Ein nicht beruflich verbundener betroffener Anwohner einer Lieferkettenfabrik (`unbeteiligterDritter`)
      hat ab dem `26. 7. 2029` bei erfasstem Unternehmen und anwendbarem Umsetzungsrecht Zugang
      zum **Art.-14-CSDDD-Mechanismus** (`.ja`), aber **keinen** Schutz nach **RL (EU) 2019/1937** (`.nein`).
    * Am `26. 7. 2029` allein — ohne feststehende Unternehmenserfassung oder ohne anwendbares
      nationales Umsetzungsrecht — bleiben sowohl Art.-14-Zugang als auch RL-2019/1937-Schutz
      ehrlich **`.offen`**!
    * **Begründeter Irrtum (Art. 6 Abs. 1 RL (EU) 2019/1937):** Liegt das konkrete Unternehmen
      tatsächlich *außerhalb* der CSDDD (`.nein`), besteht kein Art.-14-Zugang (`.nein`), der
      gutgläubige Arbeitnehmer bleibt bei anwendbarem Umsetzungsrecht aber nach Art. 6 RL 2019/1937
      geschützt (`.ja`; bei offenem `hinreichenderGrundAnwendungsbereich := none` ehrlich `.offen`).
    * Vor dem `26. 7. 2029` (`20290725`) ist die CSDDD unionsrechtlich noch nicht anwendbar (`.nein`). -/
theorem bruecke1_hinweisgeber_zweispurigkeit_und_stichtag :
    let schutzOk : Hinweisgeber.SchutzLageArt6 := {
      hinreichenderGrundWahrheit := some true
      hinreichenderGrundAnwendungsbereich := some true
      meldeweg := .internArt7
      wegVoraussetzungenErfuellt := .ja
    }
    let schutzIrrtumOffen : Hinweisgeber.SchutzLageArt6 := {
      schutzOk with hinreichenderGrundAnwendungsbereich := none
    }
    let basisAnwohner : HinweisgeberCsdddFall := {
      datum := 20290726
      unternehmenImAnwendungsbereichCsddd := .ja
      nationalesUmsetzungsrechtAnwendbar := some true
      personKat := .unbeteiligterDritter
      imBeruflichenKontext := some false
      schutzLageArt6 := schutzOk
      nationaleAnonymePflichtRL2019 := none
      beschwerdeKatArt14 := .betroffenePersonOderVertreter
      berechtigteBedenkenArt14 := some true
      betrifftUmwelt := some true
      meldungInformationArt14Abs5 := some true
    }
    let anwohner := brueckeHinweisgeberCsddd basisAnwohner
    let arbeitnehmer := brueckeHinweisgeberCsddd {
      basisAnwohner with
      personKat := .arbeitnehmerArt45AEUV
      imBeruflichenKontext := some true
    }
    let offenAmStichtag := brueckeHinweisgeberCsddd {
      basisAnwohner with
      unternehmenImAnwendungsbereichCsddd := .offen
      nationalesUmsetzungsrechtAnwendbar := none
      personKat := .arbeitnehmerArt45AEUV
      imBeruflichenKontext := some true
    }
    let gutglaeubigerIrrtum := brueckeHinweisgeberCsddd {
      basisAnwohner with
      unternehmenImAnwendungsbereichCsddd := .nein
      personKat := .arbeitnehmerArt45AEUV
      imBeruflichenKontext := some true
    }
    let irrtumOffen := brueckeHinweisgeberCsddd {
      basisAnwohner with
      personKat := .arbeitnehmerArt45AEUV
      imBeruflichenKontext := some true
      schutzLageArt6 := schutzIrrtumOffen
    }
    let vorGeltung := brueckeHinweisgeberCsddd {
      basisAnwohner with
      datum := 20290725
      personKat := .arbeitnehmerArt45AEUV
      imBeruflichenKontext := some true
    }
    anwohner.anhangStellungCsddd = .teilIAusserhalbIB ∧
    anwohner.nullSchwelleHinweisgeber = false ∧
    anwohner.unionsrechtlicherStichtagErreicht = true ∧
    anwohner.hinweisgeberSchutzRL2019_1937 = .nein ∧
    anwohner.csdddArt14Zugang = .ja ∧
    anwohner.anonymePflichtHinweisgeberRL = .offen ∧
    arbeitnehmer.hinweisgeberSchutzRL2019_1937 = .ja ∧
    arbeitnehmer.csdddArt14Zugang = .ja ∧
    offenAmStichtag.unionsrechtlicherStichtagErreicht = true ∧
    offenAmStichtag.csdddArt14Zugang = .offen ∧
    offenAmStichtag.hinweisgeberSchutzRL2019_1937 = .offen ∧
    gutglaeubigerIrrtum.csdddArt14Zugang = .nein ∧
    gutglaeubigerIrrtum.hinweisgeberSchutzRL2019_1937 = .ja ∧
    irrtumOffen.hinweisgeberSchutzRL2019_1937 = .offen ∧
    vorGeltung.hinweisgeberSchutzRL2019_1937 = .nein ∧
    vorGeltung.csdddArt14Zugang = .nein := by
  decide

/-- **Brücke 2 (Beweis — Rom II × Art. 29 Abs. 7 a. F. bei Drittstaats- vs. MS-Statut & Omnibus I):**
    * **Deutsches Forum + französisches Deliktsstatut (`FR`, Mitgliedstaatsrecht!):**
      Selbst unter `erstfassung2024` greift Art. 29 Abs. 7 a. F. **nicht** (`.nein`), weil das
      anwendbare Recht bereits das Recht eines Mitgliedstaats ist! Ohne eigenständige
      Forum-Eingriffsnorm bleibt `forumEingriffsnormArt16RomII = .nein` (bei `none` ehrlich `.offen`).
    * **Menschenrechtsschaden in Drittstaat (`"BD"`), EU-Mutter in `DE`:**
      Art. 4 Abs. 1 Rom II beruft drittstaatliches Recht (`.recht (.drittstaat "BD")`). Unter
      `erstfassung2024` griff Art. 29 Abs. 7 a. F. zwingend durch (`.ja`); unter `omnibusI2026`
      entfällt der Richtlinienvorrang (`.nein`) und die Eingriffsnormwirkung hängt allein vom
      nationalen Recht des Forums ab (`.offen` bei `none`, `.nein` bei `some false`).
    * **Umweltschaden in Drittstaat (`"BD"`), Handlungsort/Zentrale in `DE`:**
      Über das Wahlrecht des **Art. 7 Rom II** kann der Geschädigte auch *nach* Omnibus I
      weiterhin deutsches Recht (`.recht (.mitgliedstaat .DE)`) wählen — selbst ohne Art. 29 Abs. 7!
    * **Dänemark-Sonderlage (`Art. 1 Abs. 4 Rom II` vs. `Art. 29 Abs. 7 & Art. 39 CSDDD` a. F.):**
      Vor einem dänischen Gericht (`.DK`) bleibt `deliktsstatutRomII = .nichtAnwendbar` und
      `forumEingriffsnormArt16RomII = .nein` (Art. 16 Rom II gilt nicht in Dänemark). Der
      eigenständige Richtlinienvorrang nach Art. 29 Abs. 7 a. F. (`richtlinienVorrangArt29Abs7`)
      erfasste jedoch auch Dänemark und richtet sich nach dem durch dänisches nationales IPR
      berufenen Statut (`none` → `.offen`, `some true` → `.ja`, `some false` → `.nein`; unter
      `omnibusI2026` auch bei `some true` stets `.nein`). -/
theorem bruecke2_romII_omnibusI_eingriffsnorm_und_umweltasymmetrie :
    let menschenrechtsFallDrittstaat : RomII.DeliktFall := {
      handlungsort := .mitgliedstaat .DE
      erfolgsort := .drittstaat "BD"
      indirekterFolgeort := none
      aufenthaltHaftpflichtiger := .mitgliedstaat .DE
      aufenthaltGeschaedigter := .drittstaat "BD"
      offensichtlichEngereVerbindung := some false
      engereVerbindungStaat := none
    }
    let menschenrechtsFallFrankreich : RomII.DeliktFall := {
      handlungsort := .mitgliedstaat .DE
      erfolgsort := .mitgliedstaat .FR
      indirekterFolgeort := none
      aufenthaltHaftpflichtiger := .mitgliedstaat .DE
      aufenthaltGeschaedigter := .mitgliedstaat .FR
      offensichtlichEngereVerbindung := some false
      engereVerbindungStaat := none
    }
    let umweltFallMitWahl : RomII.UmweltFall := {
      handlungsort := .mitgliedstaat .DE
      erfolgsort := .drittstaat "BD"
      aufenthaltHaftpflichtiger := .mitgliedstaat .DE
      aufenthaltGeschaedigter := .drittstaat "BD"
      geschaedigterWaehltHandlungsort := some true
    }
    let mrAltDrittstaat :=
      brueckeRomIICsddd .erstfassung2024 .DE (.menschenrechteArt4 menschenrechtsFallDrittstaat) none
    let mrAltFrankreichNein :=
      brueckeRomIICsddd .erstfassung2024 .DE (.menschenrechteArt4 menschenrechtsFallFrankreich) (some false)
    let mrAltFrankreichOffen :=
      brueckeRomIICsddd .erstfassung2024 .DE (.menschenrechteArt4 menschenrechtsFallFrankreich) none
    let mrNeuOffen :=
      brueckeRomIICsddd .omnibusI2026 .DE (.menschenrechteArt4 menschenrechtsFallDrittstaat) none
    let mrNeuNein :=
      brueckeRomIICsddd .omnibusI2026 .DE (.menschenrechteArt4 menschenrechtsFallDrittstaat) (some false)
    let umweltNeu :=
      brueckeRomIICsddd .omnibusI2026 .DE (.umweltschaedigungArt7 umweltFallMitWahl) (some false)
    let mrDaenemark :=
      brueckeRomIICsddd .erstfassung2024 .DK (.menschenrechteArt4 menschenrechtsFallDrittstaat) (some true)
    let mrDaenemarkDrittstaat :=
      brueckeRomIICsddd .erstfassung2024 .DK (.menschenrechteArt4 menschenrechtsFallDrittstaat)
        (some true) (some true)
    let mrDaenemarkMitgliedstaat :=
      brueckeRomIICsddd .erstfassung2024 .DK (.menschenrechteArt4 menschenrechtsFallDrittstaat)
        (some true) (some false)
    let mrDaenemarkOmnibus :=
      brueckeRomIICsddd .omnibusI2026 .DK (.menschenrechteArt4 menschenrechtsFallDrittstaat)
        (some true) (some true)
    mrAltDrittstaat.deliktsstatutRomII = .recht (.drittstaat "BD") ∧
    mrAltDrittstaat.richtlinienVorrangArt29Abs7 = .ja ∧
    mrAltDrittstaat.forumEingriffsnormArt16RomII = .ja ∧
    mrAltFrankreichNein.deliktsstatutRomII = .recht (.mitgliedstaat .FR) ∧
    mrAltFrankreichNein.richtlinienVorrangArt29Abs7 = .nein ∧
    mrAltFrankreichNein.forumEingriffsnormArt16RomII = .nein ∧
    mrAltFrankreichOffen.richtlinienVorrangArt29Abs7 = .nein ∧
    mrAltFrankreichOffen.forumEingriffsnormArt16RomII = .offen ∧
    mrNeuOffen.richtlinienVorrangArt29Abs7 = .nein ∧
    mrNeuOffen.forumEingriffsnormArt16RomII = .offen ∧
    mrNeuNein.forumEingriffsnormArt16RomII = .nein ∧
    umweltNeu.deliktsstatutRomII = .recht (.mitgliedstaat .DE) ∧
    umweltNeu.forumEingriffsnormArt16RomII = .nein ∧
    statutIstKeinMitgliedstaatsrecht .nichtAnwendbar = .offen ∧
    mrDaenemark.deliktsstatutRomII = .nichtAnwendbar ∧
    mrDaenemark.richtlinienVorrangArt29Abs7 = .offen ∧
    mrDaenemark.eigenstaendigeForumEingriffsnormArt16RomII = .nein ∧
    mrDaenemark.forumEingriffsnormArt16RomII = .nein ∧
    mrDaenemarkDrittstaat.deliktsstatutRomII = .nichtAnwendbar ∧
    mrDaenemarkDrittstaat.richtlinienVorrangArt29Abs7 = .ja ∧
    mrDaenemarkDrittstaat.forumEingriffsnormArt16RomII = .nein ∧
    mrDaenemarkMitgliedstaat.richtlinienVorrangArt29Abs7 = .nein ∧
    mrDaenemarkMitgliedstaat.forumEingriffsnormArt16RomII = .nein ∧
    mrDaenemarkOmnibus.richtlinienVorrangArt29Abs7 = .nein ∧
    mrDaenemarkOmnibus.forumEingriffsnormArt16RomII = .nein := by
  decide

/-- **Brücke 3 (Beweis — Brüssel Ia × EU-Unternehmen vs. Drittlandsunternehmen, Art.-6-Vorbehalte & Drittstaatentochter):**
    * EU-Unternehmen (`DE`) als Beklagter in `DE`: Brüssel-Ia-Regime, Art. 4 `.ja`, exorbitante
      Gerichtsstände verboten (`.nein`); EU-Tochter (`FR`) über Art. 8 Nr. 1 mitverklagbar (`.ja` bei
      Konnexität, `.offen` bei ungeklärter Konnexität).
    * **Drittstaatentochter (`"BD"`)** kann selbst neben einer EU-Mutter (`DE`) **nicht** über
      Art. 8 Nr. 1 Brüssel Ia mitverklagt werden (`.nein`)!
    * **Drittlandsunternehmen (`"US"`) ohne Art.-6-Abs.-1-Vorbehalt (`.keiner`):** fällt aus Art. 4
      Abs. 1 heraus (`.nein`) ins nationale Zuständigkeitsrecht nach Art. 6 Abs. 1 Brüssel Ia
      (`.nationalesRechtForum`; bei Klägerwohnsitz im Forum exorbitanter Gerichtsstand nach Art. 6 Abs. 2 `.ja`).
    * **Drittlandsunternehmen (`"US"`) mit wirksamer Gerichtsstandsvereinbarung nach Art. 25
      (`.gerichtsstandsvereinbarungArt25`):** Vorbehalt des Art. 6 Abs. 1 greift → `.bruesselIa`
      und Ausschluss exorbitanter nationaler Gerichtsstände (`.nein`)! -/
theorem bruecke3_bruesselIa_eu_vs_drittland_und_drittstaatentochter :
    let euMitEuTochter := brueckeBruesselIaCsddd .DE (.mitgliedstaat .DE) (.drittstaat "BD")
      .keiner (.mitgliedstaat .FR) true (some true)
    let euMitEuTochterOffen := brueckeBruesselIaCsddd .DE (.mitgliedstaat .DE) (.drittstaat "BD")
      .keiner (.mitgliedstaat .FR) true none
    let euMitDrittTochter := brueckeBruesselIaCsddd .DE (.mitgliedstaat .DE) (.drittstaat "BD")
      .keiner (.drittstaat "BD") true (some true)
    let drittlandGrundfall := brueckeBruesselIaCsddd .DE (.drittstaat "US") (.mitgliedstaat .DE)
      .keiner (.drittstaat "BD") true (some true)
    let drittlandMitArt25 := brueckeBruesselIaCsddd .DE (.drittstaat "US") (.mitgliedstaat .DE)
      .gerichtsstandsvereinbarungArt25 (.drittstaat "BD") true (some true)
    euMitEuTochter.zustaendigkeitsRegime = .bruesselIa ∧
    euMitEuTochter.allgemeinerGerichtsstandArt4 = .ja ∧
    euMitEuTochter.exorbitanterGerichtsstandArt6 = .nein ∧
    euMitEuTochter.streitgenossenGerichtsstandArt8Nr1 = .ja ∧
    euMitEuTochterOffen.streitgenossenGerichtsstandArt8Nr1 = .offen ∧
    euMitDrittTochter.streitgenossenGerichtsstandArt8Nr1 = .nein ∧
    drittlandGrundfall.zustaendigkeitsRegime = .nationalesRechtForum ∧
    drittlandGrundfall.allgemeinerGerichtsstandArt4 = .nein ∧
    drittlandGrundfall.exorbitanterGerichtsstandArt6 = .ja ∧
    drittlandMitArt25.zustaendigkeitsRegime = .bruesselIa ∧
    drittlandMitArt25.allgemeinerGerichtsstandArt4 = .nein ∧
    drittlandMitArt25.exorbitanterGerichtsstandArt6 = .nein := by
  decide

/-- **Brücke 4 (Beweis — Verbandsklagen-RL × Streichung Art. 29 Abs. 3 Buchst. d durch Omnibus I):**
    * RL (EU) 2020/1828 ist für CSDDD-Verstöße niemals unionsrechtlich eröffnet (`.nein`), da
      `RL (EU) 2024/1760` nicht in Anhang I aufgenommen wurde; zudem sind juristische Personen
      oder im beruflichen Kontext geschädigte Beschäftigte keine Verbraucher (`.nein`).
    * Die unionsrechtliche Prozessstandschaft nach Art. 29 Abs. 3 Buchst. d galt unter
      `erstfassung2024` (`.ja`), entfällt aber unter `omnibusI2026` vollständig (`.nein`).
    * Nach Omnibus I hängt eine eigenständige nationale Verbandsklage **allein** vom nationalen
      Recht ab: selbst bei fehlender früherer Art.-29-Abs.-3-Buchst.-d-Ermächtigung (`some false`)
      ergibt zulässiges nationales Recht (`some true`) ehrlich **`.ja`** (und bei `none` `.offen`)! -/
theorem bruecke4_verbandsklagen_kollektiver_rechtsschutz_luecke :
    let jurPerson : Verbandsklagen.VerbraucherLageArt3Nr1 := {
      natuerlichePerson := false
      ausserhalbGewerblicherGeschaeftlicherBeruflicherTaetigkeit := some false
    }
    let alt := brueckeVerbandsklagenCsddd .erstfassung2024 (some true) jurPerson (some false)
      false (some true) none
    let neuOffen := brueckeVerbandsklagenCsddd .omnibusI2026 (some true) jurPerson (some false)
      false (some true) none
    let neuNein := brueckeVerbandsklagenCsddd .omnibusI2026 (some true) jurPerson (some false)
      false (some true) (some false)
    let neuEigenstaendigNational := brueckeVerbandsklagenCsddd .omnibusI2026 (some true) jurPerson
      (some false) false (some false) (some true)
    alt.verbandsklagenRL2020_1828Eroeffnet = .nein ∧
    alt.geschaedigteSindVerbraucherArt3Nr1 = .nein ∧
    alt.unionsrechtlicheProzessstandschaftArt29Abs3d = .ja ∧
    alt.kollektiveKlageNachAnwendbaremRecht = .ja ∧
    neuOffen.verbandsklagenRL2020_1828Eroeffnet = .nein ∧
    neuOffen.unionsrechtlicheProzessstandschaftArt29Abs3d = .nein ∧
    neuOffen.kollektiveKlageNachAnwendbaremRecht = .offen ∧
    neuNein.kollektiveKlageNachAnwendbaremRecht = .nein ∧
    neuEigenstaendigNational.unionsrechtlicheProzessstandschaftArt29Abs3d = .nein ∧
    neuEigenstaendigNational.kollektiveKlageNachAnwendbaremRecht = .ja := by
  decide

/-- **Brücke 5 (Beweis — Geschäftsgeheimnis-RL × Art. 5 Abs. 3, Art. 13 Abs. 2, Art. 29 Abs. 3 Buchst. e):**
    * **Art. 5 Abs. 3 (Lieferkette):** Ein echtes Geschäftsgeheimnis muss grundsätzlich *nicht*
      offengelegt werden (`.nein`), *wohl aber* bei der gesetzlichen Gegenausnahme (Partneridentität /
      wesentliche Risikoermittlungsdaten, erforderlich & begründet) *und* bestehender rechtlicher bzw.
      vertraglicher Offenlegungsgrundlage (`.ja`, zugleich rechtmäßig nach Art. 3 Abs. 2 RL 2016/943!).
      Für ein Nicht-Geschäftsgeheimnis begründet Art. 5 Abs. 3 allein **keine** Offenlegungspflicht
      ohne anderweitige Grundlage (`some false` → `.nein`, `none` → `.offen`). Verschlusssachen stets `.nein`.
    * **Art. 13 Abs. 2 (Interessenträger):** Echte Geschäftsgeheimnisse sind geschützt (`.nein`),
      Nicht-Geschäftsgeheimnisse bei Sachdienlichkeit offenzulegen (`.ja`).
    * **Art. 29 Abs. 3 Buchst. e × Art. 9 RL (EU) 2016/943 (Zivilprozess):**
      - Bei anderen wirksamen Schutzmaßnahmen (`.andereWirksameSchutzmassnahme`) ist die
        Beweisoffenlegung auch ohne Vertraulichkeitsclub zulässig (`.ja`).
      - Die Club-Regeln des Art. 9 RL (EU) 2016/943 greifen nur bei Einschlägigkeit von Art. 9
        (`some true`) und Wahl eines Vertraulichkeitsclubs (`natuerlichePersonenKlaeger = 0` → `.nein`,
        `≥ 1` bei Verhältnismäßigkeit → `.ja`). -/
theorem bruecke5_geschaeftsgeheimnisse_drei_schnittstellen :
    let echtesGeheimnis : Geschaeftsgeheimnisse.GeschaeftsgeheimnisKriterien := {
      geheim := some true
      kommerziellerWertWeilGeheim := some true
      angemesseneGeheimhaltungsmassnahmen := some true
      rechtmaessigeKontrolle := some true
      nurBelanglosOderNormaleBerufserfahrung := some false
    }
    let keinGeheimnis : Geschaeftsgeheimnisse.GeschaeftsgeheimnisKriterien := {
      echtesGeheimnis with geheim := some false
    }
    let beweisOk : BeweisoffenlegungLageArt29Abs3e := {
      klageErhoben := true
      plausibilitaetHinreichendBegruendet := some true
      beweismittelInVerfuegungsgewaltUnternehmen := some true
      erforderlichUndVerhaeltnismaessig := some true
      enthaeltVertraulicheInfos := true
      sachdienlichFuerKlage := some true
      wirksameSchutzmassnahmenVerfuegbar := some true
    }
    let clubKonform : Geschaeftsgeheimnisse.VertraulichkeitsClubLageArt9 := {
      begruendeterAntragOderAmtswegen := true
      natuerlichePersonenKlaeger := 1
      natuerlichePersonenBeklagter := 1
      vertreterZugang := .vertreterBestelltMitZugang
      nichtGroesserAlsErforderlich := some true
      verhaeltnismaessigArt9Abs3 := some true
    }
    let clubOhneKlaegerPerson : Geschaeftsgeheimnisse.VertraulichkeitsClubLageArt9 := {
      clubKonform with natuerlichePersonenKlaeger := 0
    }
    let ketteNormal := brueckeGeschaeftsgeheimnisseCsddd echtesGeheimnis
      (.lieferketteArt5Abs3 (some false) (some false) (some true) (some true))
    let ketteAusnahme := brueckeGeschaeftsgeheimnisseCsddd echtesGeheimnis
      (.lieferketteArt5Abs3 (some false) (some true) (some true) (some true))
    let ketteNichtGeheimnisOhneGrundlage := brueckeGeschaeftsgeheimnisseCsddd keinGeheimnis
      (.lieferketteArt5Abs3 (some false) (some false) (some true) (some false))
    let ketteNichtGeheimnisOffen := brueckeGeschaeftsgeheimnisseCsddd keinGeheimnis
      (.lieferketteArt5Abs3 (some false) (some false) (some true) none)
    let ketteVerschluss := brueckeGeschaeftsgeheimnisseCsddd echtesGeheimnis
      (.lieferketteArt5Abs3 (some true) (some true) (some true) (some true))
    let konsGeheim := brueckeGeschaeftsgeheimnisseCsddd echtesGeheimnis
      (.interessentraegerKonsultationArt13Abs2 (some true))
    let konsOffen := brueckeGeschaeftsgeheimnisseCsddd keinGeheimnis
      (.interessentraegerKonsultationArt13Abs2 (some true))
    let gerichtAndereSchutzmassnahme := brueckeGeschaeftsgeheimnisseCsddd echtesGeheimnis
      (.gerichtsverfahrenBeweisArt29Abs3e beweisOk (some .andereWirksameSchutzmassnahme))
    let gerichtClubArt9Konform := brueckeGeschaeftsgeheimnisseCsddd echtesGeheimnis
      (.gerichtsverfahrenBeweisArt29Abs3e beweisOk (some (.vertraulichkeitsClub (some true) clubKonform)))
    let gerichtClubArt9Unzulaessig := brueckeGeschaeftsgeheimnisseCsddd echtesGeheimnis
      (.gerichtsverfahrenBeweisArt29Abs3e beweisOk (some (.vertraulichkeitsClub (some true) clubOhneKlaegerPerson)))
    let gerichtClubOhneArt9 := brueckeGeschaeftsgeheimnisseCsddd echtesGeheimnis
      (.gerichtsverfahrenBeweisArt29Abs3e beweisOk (some (.vertraulichkeitsClub (some false) clubOhneKlaegerPerson)))
    ketteNormal.istGeschaeftsgeheimnis = .ja ∧
    ketteNormal.offenlegungZulaessigOderPflicht = .nein ∧
    ketteAusnahme.offenlegungZulaessigOderPflicht = .ja ∧
    ketteAusnahme.rechtmaessigkeitNachArt3Abs2RL2016_943 = .ja ∧
    ketteNichtGeheimnisOhneGrundlage.offenlegungZulaessigOderPflicht = .nein ∧
    ketteNichtGeheimnisOffen.offenlegungZulaessigOderPflicht = .offen ∧
    ketteVerschluss.offenlegungZulaessigOderPflicht = .nein ∧
    konsGeheim.offenlegungZulaessigOderPflicht = .nein ∧
    konsOffen.offenlegungZulaessigOderPflicht = .ja ∧
    gerichtAndereSchutzmassnahme.offenlegungZulaessigOderPflicht = .ja ∧
    gerichtClubArt9Konform.offenlegungZulaessigOderPflicht = .ja ∧
    gerichtClubArt9Konform.rechtmaessigkeitNachArt3Abs2RL2016_943 = .ja ∧
    gerichtClubArt9Unzulaessig.offenlegungZulaessigOderPflicht = .nein ∧
    gerichtClubOhneArt9.offenlegungZulaessigOderPflicht = .ja := by
  decide

end EuLawLean.CSDDD
