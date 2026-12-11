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

/-- Ergebnis der zweispurigen Melde- und Schutzprüfung zwischen CSDDD (Art. 14) und
    Hinweisgeber-RL (EU) 2019/1937 (Art. 2, 4, 6 i. V. m. Art. 30 und Art. 32 CSDDD). -/
structure HinweisgeberCsdddAbgleich where
  /-- Anhangsstellung der CSDDD in `02019L1937-20241230` (live aus `EuLawLean.Hinweisgeber`). -/
  anhangStellungCsddd : Hinweisgeber.AnhangStellung
  /-- Löst die CSDDD die 0-Beschäftigten-Schwelle nach Art. 8 Abs. 4 RL (EU) 2019/1937 aus?
      (Live-Aufruf: `false`, da Anhang Teil I.E.2 außerhalb von Teil I.B/II liegt!) -/
  nullSchwelleHinweisgeber : Bool
  /-- Ist die CSDDD am `datum` im nationalen Umsetzungsrecht (Omnibus-I-Frist `26. 7. 2029`)
      materiell bereits als meldefähiger Rechtsverstoß anwendbar? -/
  csdddUmsetzungAnwendbar : Bool
  /-- Greift der Hinweisgeberschutz nach Art. 2, 4, 6 Abs. 1 RL (EU) 2019/1937 (erfordert
      beruflichen Kontext und Schutzvoraussetzungen nach Art. 6 Abs. 1)? -/
  hinweisgeberSchutzRL2019_1937 : Ergebnis
  /-- Pflicht zur Bearbeitung anonymer Meldungen nach Art. 6 Abs. 2 RL (EU) 2019/1937
      (live: ohne nationale Anordnung `.offen`). -/
  anonymePflichtHinweisgeberRL : Ergebnis
  /-- Ist alternativ der unternehmensinterne CSDDD-Beschwerde- oder Meldemechanismus nach
      Art. 14 Abs. 1–5 eröffnet (ohne beruflichen Kontext, mit anonymer/vertraulicher Meldung)? -/
  csdddArt14Zugang : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 1 (Live-Aufruf `EuLawLean.Hinweisgeber.*`):**
    Vergleicht für eine konkrete Meldekonstellation die unionsrechtliche Erfassung über
    **Art. 30/32 CSDDD × RL (EU) 2019/1937** mit dem **Art.-14-CSDDD-Mechanismus**. -/
def brueckeHinweisgeberCsddd
    (datum : DatumZahl)
    (personKat : Hinweisgeber.PersonenKategorieArt4)
    (imBeruflichenKontext : Option Bool)
    (schutzLage : Hinweisgeber.SchutzLageArt6)
    (nationaleAnonymePflichtRL2019 : Option Bool)
    (beschwerdeKatArt14 : BeschwerdefuehrerArt14)
    (berechtigteBedenkenArt14 : Option Bool)
    (betrifftUmwelt : Option Bool)
    (meldungInformationArt14Abs5 : Option Bool) : HinweisgeberCsdddAbgleich :=
  let stellung := Hinweisgeber.anhangStellung .csddd_2024_1760
  let nullSchwelle := Hinweisgeber.unterliegtNullSchwelleArt8Abs4 .csddd_2024_1760
  let csdddAktiv := zeitlichAnwendbarArt37 .omnibusI2026 .welle1Supergross datum
  let sachlichWB := Hinweisgeber.sachlichErfasstArt2 (.anhangRechtsakt .umweltschutz)
  let persoenlichWB := Hinweisgeber.persoenlichErfasstArt4 personKat imBeruflichenKontext
  let schutzArt6 := Hinweisgeber.schutzAnspruchArt6Abs1 schutzLage
  let wbGesamt :=
    if !csdddAktiv then .nein
    else ergebnisUnd sachlichWB (ergebnisUnd persoenlichWB schutzArt6)
  let anonymWB := Hinweisgeber.pflichtAnonymeMeldungBearbeitenArt6Abs2 false nationaleAnonymePflichtRL2019
  let art14Beschwerde := beschwerdebefugtArt14Abs2 beschwerdeKatArt14 berechtigteBedenkenArt14 betrifftUmwelt
  let art14Meldung := meldungZulaessigArt14Abs5 meldungInformationArt14Abs5
  let art14Gesamt :=
    if !csdddAktiv then .nein
    else ergebnisOder art14Beschwerde art14Meldung
  { anhangStellungCsddd := stellung
    nullSchwelleHinweisgeber := nullSchwelle
    csdddUmsetzungAnwendbar := csdddAktiv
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

/-- Ergebnis der kollisionsrechtlichen Prüfung nach Rom II × CSDDD Art. 29 Abs. 7 (a. F. vs. n. F.). -/
structure RomIICsdddAbgleich where
  /-- Nach Rom II (Art. 4 bzw. Art. 7) grundsätzlich berufenes Deliktsstatut (live aus `RomII`). -/
  deliktsstatutRomII : RomII.Rechtsbestimmung
  /-- Greift das CSDDD-Umsetzungsrecht des Forums als zwingende Eingriffsnorm nach **Art. 16
      Rom II** durch?
      * Vor einem dänischen Gericht (`.DK`) wegen Art. 1 Abs. 4 Rom II stets `.nein`!
      * Unter `erstfassung2024` / `stopTheClock2025`: Art. 29 Abs. 7 verpflichtete alle Rom-II-MS
        zur Anordnung als Eingriffsnorm (`.ja`).
      * Unter `omnibusI2026`: Art. 29 Abs. 7 ist gestrichen — hängt ausschließlich vom Parameter
        `nationalesForumOrdnetEingriffsnormAn : Option Bool` ab (bei `none` ehrlich `.offen`!). -/
  forumEingriffsnormArt16RomII : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 2 (Live-Aufruf `EuLawLean.RomII.*`):**
    Bestimmt Deliktsstatut (`art4DeliktRecht` / `art7UmweltRecht`) und Eingriffsnorm-Durchgriff
    (`art16EingriffsnormAnwendbar`) im Vorher- und Nachher-Vergleich zu Art. 29 Abs. 7 CSDDD. -/
def brueckeRomIICsddd
    (fassung : CsdddFassung)
    (forum : Mitgliedstaat)
    (schaden : CsdddSchadensArtRomII)
    (nationalesForumOrdnetEingriffsnormAn : Option Bool) : RomIICsdddAbgleich :=
  let statut :=
    if !RomII.istRomIIMitgliedstaat (.mitgliedstaat forum) then .nichtAnwendbar
    else
      match schaden with
      | .menschenrechteArt4 d => RomII.art4DeliktRecht d
      | .umweltschaedigungArt7 u => RomII.art7UmweltRecht u
  let eingriffFlag : Option Bool :=
    match fassung with
    | .erstfassung2024 | .stopTheClock2025 => some true
    | .omnibusI2026 => nationalesForumOrdnetEingriffsnormAn
  let eingriff := RomII.art16EingriffsnormAnwendbar forum (.mitgliedstaat forum) eingriffFlag
  { deliktsstatutRomII := statut
    forumEingriffsnormArt16RomII := eingriff }

/-! ## Brücke 3: Brüssel-Ia-VO (`EuLawLean.BruesselIa.*`) × CSDDD Art. 2 & Art. 23 -/

/-- Ergebnis der internationalen Zuständigkeitsprüfung nach Brüssel Ia für eine CSDDD-Zivilklage. -/
structure BruesselIaCsdddAbgleich where
  /-- Maßgebliches Zuständigkeitsregime nach Art. 4–6 Brüssel Ia (live aus `BruesselIa`). -/
  zustaendigkeitsRegime : BruesselIa.ZustaendigkeitsRegime
  /-- Besteht der allgemeine Gerichtsstand nach Art. 4 Abs. 1 Brüssel Ia im `forum`? -/
  allgemeinerGerichtsstandArt4 : Ergebnis
  /-- Sind nationale (auch exorbitante) Gerichtsstände nach Art. 5 Abs. 2 vs. Art. 6 Abs. 2
      zulässig (relevant insb. bei Drittlandsunternehmen nach Art. 2 Abs. 2 CSDDD trotz Art. 23)? -/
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
    Tochterunternehmen (EU vs. Drittstaat) nach Art. 8 Nr. 1 Brüssel Ia. -/
def brueckeBruesselIaCsddd
    (forum : Mitgliedstaat)
    (hauptbeklagterWohnsitzArt63 : BruesselIa.Staat)
    (klaegerWohnsitz : BruesselIa.Staat)
    (mitbeklagterWohnsitz : BruesselIa.Staat)
    (zusammenVerklagt : Bool)
    (engeBeziehungKonnexitaet : Option Bool) : BruesselIaCsdddAbgleich :=
  let forumStaat := BruesselIa.Staat.mitgliedstaat forum
  let regime := BruesselIa.zustaendigkeitsRegimeArt4Bis6 forumStaat hauptbeklagterWohnsitzArt63
  let art4 := BruesselIa.allgemeinerGerichtsstandArt4 forumStaat hauptbeklagterWohnsitzArt63
    hauptbeklagterWohnsitzArt63
  let exorb := BruesselIa.exorbitanterGerichtsstandZulaessig forumStaat hauptbeklagterWohnsitzArt63
    klaegerWohnsitz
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
  /-- Besteht eine gewerkschaftliche, NGO- oder NHRI-Prozessstandschaft nach **Art. 29 Abs. 3 Buchst. d
      CSDDD** (vor Omnibus I unionsrechtlich geboten; nach Omnibus I gestrichen → nur optionales
      nationales Recht)? -/
  prozessstandschaftArt29Abs3d : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 4 (Live-Aufruf `EuLawLean.Verbandsklagen.*`):**
    Verknüpft die Verbandsklagen-RL (`02020L1828-20260802`) mit dem Wegfall des Art. 29 Abs. 3
    Buchst. d CSDDD durch Omnibus I (`RL (EU) 2026/470`). -/
def brueckeVerbandsklagenCsddd
    (fassung : CsdddFassung)
    (verstossDurchUnternehmer : Option Bool)
    (verbraucherLage : Verbandsklagen.VerbraucherLageArt3Nr1)
    (kollektivinteressenVerbraucher : Option Bool)
    (nationaleAusdehnungErwG18 : Bool)
    (ermächtigungUndNationaleKriterienArt29Abs3d : Option Bool)
    (nationalesRechtErlaubtVerbandsklageNachOmnibusI : Option Bool) :
    VerbandsklagenCsdddAbgleich :=
  let vkl := Verbandsklagen.anwendungsbereichEroeffnetArt2 {
    verstossDurchUnternehmer := verstossDurchUnternehmer
    normInAnhangI := false -- RL (EU) 2024/1760 steht nicht in Anhang I der RL (EU) 2020/1828!
    kollektivinteressenVerbraucherBetroffenOderBedroht := kollektivinteressenVerbraucher
    zeitstatus := .fortdauernd
    nationaleAusdehnungErwG18 := nationaleAusdehnungErwG18
  }
  let verbraucher := Verbandsklagen.istVerbraucherArt3Nr1 verbraucherLage
  let standArt29 :=
    match fassung with
    | .erstfassung2024 | .stopTheClock2025 =>
      optionBoolZuErgebnis ermächtigungUndNationaleKriterienArt29Abs3d
    | .omnibusI2026 =>
      ergebnisUnd
        (optionBoolZuErgebnis nationalesRechtErlaubtVerbandsklageNachOmnibusI)
        (optionBoolZuErgebnis ermächtigungUndNationaleKriterienArt29Abs3d)
  { verbandsklagenRL2020_1828Eroeffnet := vkl
    geschaedigteSindVerbraucherArt3Nr1 := verbraucher
    prozessstandschaftArt29Abs3d := standArt29 }

/-! ## Brücke 5: Geschäftsgeheimnis-RL (`EuLawLean.Geschaeftsgeheimnisse.*`) × CSDDD Art. 5 Abs. 3, 13 Abs. 2, 29 Abs. 3 Buchst. e -/

/-- Offenlegungskontext an der Schnittstelle von CSDDD und RL (EU) 2016/943. -/
inductive GeheimnisKontextCsddd where
  /-- Art. 5 Abs. 3: Offenlegung eines Geschäftspartners gegenüber dem verpflichteten Unternehmen. -/
  | lieferketteArt5Abs3
      (verschlusssacheOderSicherheitsinteresse : Option Bool)
      (partnerIdentitaetOderWesentlicheRisikoInfo : Option Bool)
      (erforderlichUndHinreichendBegruendet : Option Bool)
  /-- Art. 13 Abs. 2: Informationsersuchen konsultierter Interessenträger („unbeschadet der
      Richtlinie (EU) 2016/943“). -/
  | interessentraegerKonsultationArt13Abs2
      (informationSachdienlichUndRelevant : Option Bool)
  /-- Art. 29 Abs. 3 Buchst. e: Gerichtliche Anordnung zur Beweisoffenlegung im Zivilprozess
      (verknüpft mit dem gerichtlichen Vertraulichkeitsclub nach Art. 9 RL (EU) 2016/943). -/
  | gerichtsverfahrenBeweisArt29Abs3e
      (beweisLage : BeweisoffenlegungLageArt29Abs3e)
      (vertraulichkeitsClub : Geschaeftsgeheimnisse.VertraulichkeitsClubLageArt9)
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
    | .lieferketteArt5Abs3 verschluss wesentlich erfBegr =>
      -- Verschlusssachen / wesentliche Sicherheitsinteressen schließen Pflicht stets aus!
      match verschluss with
      | some true => .nein
      | _ =>
        let sicherFrei := optionBoolNichtZuErgebnis verschluss
        let gegenausnahme :=
          ergebnisUnd (optionBoolZuErgebnis wesentlich) (optionBoolZuErgebnis erfBegr)
        match istGeh with
        | .nein => ergebnisUnd sicherFrei (optionBoolZuErgebnis erfBegr)
        | .ja => ergebnisUnd sicherFrei gegenausnahme
        | .offen =>
          match gegenausnahme with
          | .ja => ergebnisUnd sicherFrei .ja
          | _ => ergebnisUnd sicherFrei .offen
    | .interessentraegerKonsultationArt13Abs2 sachdienlich =>
      -- Art. 13 Abs. 2 gilt „unbeschadet der Richtlinie (EU) 2016/943“: bei Geschäftsgeheimnis keine Pflicht
      ergebnisUnd (ergebnisNicht istGeh) (optionBoolZuErgebnis sachdienlich)
    | .gerichtsverfahrenBeweisArt29Abs3e bLage club =>
      let beweisOk := beweisoffenlegungZulaessigArt29Abs3e bLage
      match istGeh with
      | .nein => beweisOk
      | .ja => ergebnisUnd beweisOk (Geschaeftsgeheimnisse.vertraulichkeitsClubKonformArt9 club)
      | .offen =>
        match beweisOk with
        | .nein => .nein
        | _ =>
          match Geschaeftsgeheimnisse.vertraulichkeitsClubKonformArt9 club with
          | .ja => ergebnisUnd beweisOk .ja
          | _ => .offen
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
      hat nach dem `26. 7. 2029` Zugang zum **Art.-14-CSDDD-Mechanismus** (`.ja`), aber **keinen**
      Schutz nach **RL (EU) 2019/1937** (`.nein`).
    * Ein Arbeitnehmer mit beruflichem Kontext und ordnungsgemäßer interner Meldung genießt ab dem
      `26. 7. 2029` **beide** Schutzwege (`.ja` / `.ja`), während die CSDDD im Anhang Teil I.E.2
      keine 0-Arbeitnehmer-Schwelle auslöst (`false`) und vor dem `26. 7. 2029` (z. B. `20290725`)
      noch nicht anwendbar ist. -/
theorem bruecke1_hinweisgeber_zweispurigkeit_und_stichtag :
    let schutzOk : Hinweisgeber.SchutzLageArt6 := {
      hinreichenderGrundWahrheit := some true
      hinreichenderGrundAnwendungsbereich := some true
      meldeweg := .internArt7
      wegVoraussetzungenErfuellt := .ja
    }
    let anwohner := brueckeHinweisgeberCsddd 20290726 .unbeteiligterDritter (some false) schutzOk
      none .betroffenePersonOderVertreter (some true) (some true) (some true)
    let arbeitnehmer := brueckeHinweisgeberCsddd 20290726 .arbeitnehmerArt45AEUV (some true) schutzOk
      none .betroffenePersonOderVertreter (some true) (some true) (some true)
    let vorGeltung := brueckeHinweisgeberCsddd 20290725 .arbeitnehmerArt45AEUV (some true) schutzOk
      none .betroffenePersonOderVertreter (some true) (some true) (some true)
    anwohner.anhangStellungCsddd = .teilIAusserhalbIB ∧
    anwohner.nullSchwelleHinweisgeber = false ∧
    anwohner.hinweisgeberSchutzRL2019_1937 = .nein ∧
    anwohner.csdddArt14Zugang = .ja ∧
    anwohner.anonymePflichtHinweisgeberRL = .offen ∧
    arbeitnehmer.hinweisgeberSchutzRL2019_1937 = .ja ∧
    arbeitnehmer.csdddArt14Zugang = .ja ∧
    vorGeltung.hinweisgeberSchutzRL2019_1937 = .nein ∧
    vorGeltung.csdddArt14Zugang = .nein := by
  decide

/-- **Brücke 2 (Beweis — Rom II × Streichung Art. 29 Abs. 7 durch Omnibus I):**
    * **Menschenrechtsschaden in Drittstaat (`"BD"`), EU-Mutter in `DE`:**
      Art. 4 Abs. 1 Rom II beruft drittstaatliches Recht (`.recht (.drittstaat "BD")`). Unter
      `erstfassung2024` griff Art. 29 Abs. 7 zwingend über Art. 16 Rom II ein (`.ja`); unter
      `omnibusI2026` bleibt dies ohne nationale Eingriffsnorm ehrlich `.offen` (bzw. `.nein` bei
      `some false`).
    * **Umweltschaden in Drittstaat (`"BD"`), Handlungsort/Zentrale in `DE`:**
      Über das Wahlrecht des **Art. 7 Rom II** kann der Geschädigte auch *nach* Omnibus I
      weiterhin deutsches Recht (`.recht (.mitgliedstaat .DE)`) wählen — selbst ohne Art. 29 Abs. 7!
    * **Dänemark-Ausschluss (`Art. 1 Abs. 4 Rom II`):** Vor einem dänischen Gericht (`.DK`) greift
      Art. 16 Rom II selbst unter altem Art. 29 Abs. 7 niemals (`.nein`). -/
theorem bruecke2_romII_omnibusI_eingriffsnorm_und_umweltasymmetrie :
    let menschenrechtsFall : RomII.DeliktFall := {
      handlungsort := .mitgliedstaat .DE
      erfolgsort := .drittstaat "BD"
      indirekterFolgeort := none
      aufenthaltHaftpflichtiger := .mitgliedstaat .DE
      aufenthaltGeschaedigter := .drittstaat "BD"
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
    let mrAlt := brueckeRomIICsddd .erstfassung2024 .DE (.menschenrechteArt4 menschenrechtsFall) none
    let mrNeuOffen := brueckeRomIICsddd .omnibusI2026 .DE (.menschenrechteArt4 menschenrechtsFall) none
    let mrNeuNein := brueckeRomIICsddd .omnibusI2026 .DE (.menschenrechteArt4 menschenrechtsFall) (some false)
    let umweltNeu := brueckeRomIICsddd .omnibusI2026 .DE (.umweltschaedigungArt7 umweltFallMitWahl) (some false)
    let mrDaenemark := brueckeRomIICsddd .erstfassung2024 .DK (.menschenrechteArt4 menschenrechtsFall) (some true)
    mrAlt.deliktsstatutRomII = .recht (.drittstaat "BD") ∧
    mrAlt.forumEingriffsnormArt16RomII = .ja ∧
    mrNeuOffen.forumEingriffsnormArt16RomII = .offen ∧
    mrNeuNein.forumEingriffsnormArt16RomII = .nein ∧
    umweltNeu.deliktsstatutRomII = .recht (.mitgliedstaat .DE) ∧
    umweltNeu.forumEingriffsnormArt16RomII = .nein ∧
    mrDaenemark.deliktsstatutRomII = .nichtAnwendbar ∧
    mrDaenemark.forumEingriffsnormArt16RomII = .nein := by
  decide

/-- **Brücke 3 (Beweis — Brüssel Ia × EU-Unternehmen vs. Drittlandsunternehmen & Drittstaatentochter):**
    * EU-Unternehmen (`DE`) als Beklagter in `DE`: Brüssel-Ia-Regime, Art. 4 `.ja`, exorbitante
      Gerichtsstände verboten (`.nein`); EU-Tochter (`FR`) über Art. 8 Nr. 1 mitverklagbar (`.ja` bei
      Konnexität, `.offen` bei ungeklärter Konnexität).
    * **Drittstaatentochter (`"BD"`)** kann selbst neben einer EU-Mutter (`DE`) **nicht** über
      Art. 8 Nr. 1 Brüssel Ia mitverklagt werden (`.nein`)!
    * **Drittlandsunternehmen nach Art. 2 Abs. 2 CSDDD (`"US"`)** (trotz EU-Bevollmächtigtem nach
      Art. 23 CSDDD!): fällt aus Art. 4 Abs. 1 heraus (`.nein`) ins nationale Zuständigkeitsrecht
      nach Art. 6 Abs. 1 Brüssel Ia (`.nationalesRechtForum`; bei Klägerwohnsitz im Forum
      exorbitanter Gerichtsstand nach Art. 6 Abs. 2 `.ja`). -/
theorem bruecke3_bruesselIa_eu_vs_drittland_und_drittstaatentochter :
    let euMitEuTochter := brueckeBruesselIaCsddd .DE (.mitgliedstaat .DE) (.drittstaat "BD")
      (.mitgliedstaat .FR) true (some true)
    let euMitEuTochterOffen := brueckeBruesselIaCsddd .DE (.mitgliedstaat .DE) (.drittstaat "BD")
      (.mitgliedstaat .FR) true none
    let euMitDrittTochter := brueckeBruesselIaCsddd .DE (.mitgliedstaat .DE) (.drittstaat "BD")
      (.drittstaat "BD") true (some true)
    let drittlandUnternehmen := brueckeBruesselIaCsddd .DE (.drittstaat "US") (.mitgliedstaat .DE)
      (.drittstaat "BD") true (some true)
    euMitEuTochter.zustaendigkeitsRegime = .bruesselIa ∧
    euMitEuTochter.allgemeinerGerichtsstandArt4 = .ja ∧
    euMitEuTochter.exorbitanterGerichtsstandArt6 = .nein ∧
    euMitEuTochter.streitgenossenGerichtsstandArt8Nr1 = .ja ∧
    euMitEuTochterOffen.streitgenossenGerichtsstandArt8Nr1 = .offen ∧
    euMitDrittTochter.streitgenossenGerichtsstandArt8Nr1 = .nein ∧
    drittlandUnternehmen.zustaendigkeitsRegime = .nationalesRechtForum ∧
    drittlandUnternehmen.allgemeinerGerichtsstandArt4 = .nein ∧
    drittlandUnternehmen.exorbitanterGerichtsstandArt6 = .ja := by
  decide

/-- **Brücke 4 (Beweis — Verbandsklagen-RL × Streichung Art. 29 Abs. 3 Buchst. d durch Omnibus I):**
    * RL (EU) 2020/1828 ist für CSDDD-Verstöße niemals unionsrechtlich eröffnet (`.nein`), da
      `RL (EU) 2024/1760` nicht in Anhang I aufgenommen wurde; zudem sind juristische Personen
      oder im beruflichen Kontext geschädigte Beschäftigte keine Verbraucher (`.nein`).
    * Die gewerkschaftliche/NGO-Prozessstandschaft nach Art. 29 Abs. 3 Buchst. d war unter
      `erstfassung2024` unionsrechtlich garantiert (`.ja`), hängt aber unter `omnibusI2026`
      vollständig vom nationalen Recht ab (`.offen` bei `none`, `.nein` bei `some false`). -/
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
    alt.verbandsklagenRL2020_1828Eroeffnet = .nein ∧
    alt.geschaedigteSindVerbraucherArt3Nr1 = .nein ∧
    alt.prozessstandschaftArt29Abs3d = .ja ∧
    neuOffen.verbandsklagenRL2020_1828Eroeffnet = .nein ∧
    neuOffen.prozessstandschaftArt29Abs3d = .offen ∧
    neuNein.prozessstandschaftArt29Abs3d = .nein := by
  decide

/-- **Brücke 5 (Beweis — Geschäftsgeheimnis-RL × Art. 5 Abs. 3, Art. 13 Abs. 2, Art. 29 Abs. 3 Buchst. e):**
    * **Art. 5 Abs. 3 (Lieferkette):** Ein echtes Geschäftsgeheimnis muss grundsätzlich *nicht*
      offengelegt werden (`.nein`), *wohl aber* bei der gesetzlichen Gegenausnahme (Partneridentität /
      wesentliche Risikoermittlungsdaten, erforderlich & begründet → `.ja`, zugleich rechtmäßig nach
      Art. 3 Abs. 2 RL (EU) 2016/943!); bei Verschlusssachen stets `.nein`.
    * **Art. 13 Abs. 2 (Interessenträger):** Echte Geschäftsgeheimnisse sind gegenüber konsultierten
      Interessenträgern geschützt (`.nein`), Nicht-Geschäftsgeheimnisse bei Sachdienlichkeit
      offenzulegen (`.ja`).
    * **Art. 29 Abs. 3 Buchst. e × Art. 9 RL (EU) 2016/943 (Zivilprozess):** Gerichtliche
      Offenlegung vertraulicher Beweise erfordert einen Art.-9-konformen Vertraulichkeitsclub mit
      mindestens `1` natürlichen Person je Partei (`natuerlichePersonenKlaeger = 0` → `.nein`,
      `≥ 1` bei Verhältnismäßigkeit → `.ja`, offen bei `none` → `.offen`). -/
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
      (.lieferketteArt5Abs3 (some false) (some false) (some true))
    let ketteAusnahme := brueckeGeschaeftsgeheimnisseCsddd echtesGeheimnis
      (.lieferketteArt5Abs3 (some false) (some true) (some true))
    let ketteVerschluss := brueckeGeschaeftsgeheimnisseCsddd echtesGeheimnis
      (.lieferketteArt5Abs3 (some true) (some true) (some true))
    let konsGeheim := brueckeGeschaeftsgeheimnisseCsddd echtesGeheimnis
      (.interessentraegerKonsultationArt13Abs2 (some true))
    let konsOffen := brueckeGeschaeftsgeheimnisseCsddd keinGeheimnis
      (.interessentraegerKonsultationArt13Abs2 (some true))
    let gerichtKonform := brueckeGeschaeftsgeheimnisseCsddd echtesGeheimnis
      (.gerichtsverfahrenBeweisArt29Abs3e beweisOk clubKonform)
    let gerichtUnzulaessig := brueckeGeschaeftsgeheimnisseCsddd echtesGeheimnis
      (.gerichtsverfahrenBeweisArt29Abs3e beweisOk clubOhneKlaegerPerson)
    ketteNormal.istGeschaeftsgeheimnis = .ja ∧
    ketteNormal.offenlegungZulaessigOderPflicht = .nein ∧
    ketteAusnahme.offenlegungZulaessigOderPflicht = .ja ∧
    ketteAusnahme.rechtmaessigkeitNachArt3Abs2RL2016_943 = .ja ∧
    ketteVerschluss.offenlegungZulaessigOderPflicht = .nein ∧
    konsGeheim.offenlegungZulaessigOderPflicht = .nein ∧
    konsOffen.offenlegungZulaessigOderPflicht = .ja ∧
    gerichtKonform.offenlegungZulaessigOderPflicht = .ja ∧
    gerichtKonform.rechtmaessigkeitNachArt3Abs2RL2016_943 = .ja ∧
    gerichtUnzulaessig.offenlegungZulaessigOderPflicht = .nein := by
  decide

end EuLawLean.CSDDD
