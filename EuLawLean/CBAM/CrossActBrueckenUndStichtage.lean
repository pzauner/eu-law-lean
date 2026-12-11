import EuLawLean.CBAM.GeltungSchwellenUndAnmelder
import EuLawLean.CBAM.ErklaerungZertifikateUndSanktionen
import EuLawLean.EUDR.GeltungVerbotUndSorgfaltspflicht
import EuLawLean.EUDR.KontrollenBenchmarkingUndSanktionen
import EuLawLean.Zwangsarbeit.GeltungVerbotUndRisikodatenbank
import EuLawLean.Zwangsarbeit.UntersuchungEntscheidungUndZoll
import EuLawLean.Batterien.GeltungNachhaltigkeitUndKennzeichnung
import EuLawLean.Batterien.SorgfaltspflichtenUndAltbatterien
import EuLawLean.ESPR.GeltungOekodesignUndProduktpass
import EuLawLean.CSDDD.GeltungSchwellenUndOmnibusUebergang
import EuLawLean.DSGVO.Betroffenenrechte
import EuLawLean.Hinweisgeber.GeltungUndAnwendungsbereich
import EuLawLean.Hinweisgeber.SchutzUndCrossActBruecken

/-!
# CBAM-Verordnung (VO (EU) 2023/956 i. d. F. Omnibus-I VO (EU) 2025/2083): Fünf Live-Cross-Act-Brücken und Gesamt-Stichtagssynopse

Rechtsakte und Fassungen:
* **Verordnung (EU) 2023/956 (CBAM-VO)**, konsolidierte Fassung vom 20. 10. 2025
  (`02023R0956-20251020`), Amtsblatt-Erstfassung vom 16. 5. 2023 (`32023R0956`) sowie
  Omnibus-I-Verordnung (EU) 2025/2083 (`32025R2083`).
* **Verordnung (EU) 2023/1115 (EUDR)** i. d. F. `VO (EU) 2026/2102` (`EuLawLean.EUDR.*`).
* **Verordnung (EU) 2024/3015 (Zwangsarbeits-VO)** (`EuLawLean.Zwangsarbeit.*`).
* **Verordnung (EU) 2023/1542 (Batterien-VO)** (`EuLawLean.Batterien.*`).
* **Verordnung (EU) 2024/1781 (ESPR)** (`EuLawLean.ESPR.*`).
* **Richtlinie (EU) 2024/1760 (CSDDD)** i. d. F. Omnibus-I `RL (EU) 2026/470` (`EuLawLean.CSDDD.*`).
* **Verordnung (EU) 2016/679 (DSGVO)** (`02016R0679-20160504`, `EuLawLean.DSGVO.Betroffenenrechte`).
* **Richtlinie (EU) 2019/1937 (Hinweisgeber-RL)** (`02019L1937-20241230`, `EuLawLean.Hinweisgeber.*`).

Modellierte fünf Live-Cross-Act-Brücken (mit direkten Funktionsaufrufen in die importierten
Nachbarpakete und strenger Kleene-Informationsmonotonie `ergebnisInfoLe` ohne pauschale Hüllen):
1. **Brücke 1 — CBAM × EUDR & Zwangsarbeit (`EuLawLean.EUDR.*`, `EuLawLean.Zwangsarbeit.*`):**
   * Parallele Zoll-Überlassungskontrollen bei Überlassung zum zollrechtlich freien Verkehr
     (`Art. 201 UZK`) für Mehrpositions- oder Verbundsendungen (jedes Regime prüft eigenständig
     seinen sachlichen Produktbereich): Live-Verknüpfung von `CBAM.zollEinfuhrGestattetArt25`,
     `EUDR.zollUeberlassungZulaessigArt26` und `Zwangsarbeit.zollAussetzungGebotenArt28`.
   * Deskriptiver Schwellenwert- und Akteursvergleich (bewusste sektorale Ausgestaltung, keine
     planwidrige Lücke): CBAM-Omnibus-I gewährt `50 t` Jahres-Eigenmasseschwelle für vier Sektoren
     (Zement, Düngemittel, Eisen/Stahl, Aluminium), während EUDR (`erzeugnisImAnwendungsbereich`)
     und Zwangsarbeit (`verbotArt3Verletzt`) sowie CBAM-Strom/Wasserstoff (`Art. 2a Abs. 4`) keine
     Massenschwelle kennen; beim Drittlandseinführer trifft CBAM den indirekten Zollvertreter
     (`Art. 5 Abs. 2`, mit beiden Zollsperre-Lesarten zu `Art. 25 Abs. 1`), während EUDR Art. 7
     (`EUDR.effektiveRolleMitArt7`) auf den ersten EU-Bereitsteller überleitet und Zwangsarbeit
     Art. 28 eine mitgeteilte Art.-20-Entscheidung voraussetzt.
2. **Brücke 2 — CBAM × Batterien & ESPR (`EuLawLean.Batterien.*`, `EuLawLean.ESPR.*`):**
   * Überlappende Emissions-, CO2-Fußabdruck- und Produktpass-Pflichten (Stahl-, Aluminium- und
     Wasserstoff-Vorprodukte unter CBAM vs. EV- und Industrie-Batterie-CO2-Erklärung nach
     `Batterien.co2ErklaerungPflichtArt7Abs1` und Batteriepass nach `Batterien.batteriepassPflichtArt77Abs1`
     sowie ESPR-Ökodesign/DPP nach `ESPR.esprAnwendbarArt1`, `ESPR.dppGrundkonform`,
     `ESPR.zollUeberlassungZulaessigArt15` und `ESPR.zementZeitfensterKonformArt18Abs6`).
   * Normativer Kontext (`B2`): Weder die Batterien-CO2-Fußabdruckerklärung noch ein ESPR-DPP
     ersetzt die akkreditierte CBAM-Prüfung nach Art. 8 / Anhang VI (getrennte Rechtsgrundlagen
     und Systemgrenzen).
3. **Brücke 3 — CBAM × CSDDD (`EuLawLean.CSDDD.GeltungSchwellenUndOmnibusUebergang`):**
   * Deskriptiver Schwellenwert-Vergleich zweier Omnibus-I-Rechtsakte mit unterschiedlichen
     Regelungsgegenständen (`VO (EU) 2025/2083` CBAM `50 t`-Warenschwelle vs. `RL (EU) 2026/470`
     CSDDD Unternehmensschwellen `> 5 000` Beschäftigte und `> 1,5 Mrd. EUR` Nettoumsatz über
     `CSDDD.faelltInGeltungsbereichArt2`, zeitliche Aktivität für Welle 1 ab `26. 7. 2029`):
     gegenläufige Betroffenheit von mittelständischen Großimporteuren und Großkonzernen mit
     Kleinstmengen (ohne Behauptung einer planwidrigen Lücke).
4. **Brücke 4 — CBAM × DSGVO & EUDPR (`EuLawLean.DSGVO.Betroffenenrechte`, `VO (EU) 2018/1725`):**
   * Saubere Trennung der Datenschutzregime nach Verantwortlichem (`ErwG 75 VO 2023/956`):
     - Nationale zuständige Behörde / Anmelder im Mitgliedstaat (Art. 7 Abs. 6, Art. 9 Abs. 3,
       Art. 10a Abs. 6) → Live-Aufruf von **`DSGVO.art17LoeschungAnspruch`** (Art. 17 DSGVO).
     - **Europäische Kommission** bei Registerstreichung von Drittlandsbetreibern (**Art. 10 Abs. 8**)
       → **`VO (EU) 2018/1725` (EUDPR) Art. 19**, **nicht** Art. 17 DSGVO!
   * Ausdrückliche Prüfung des Personenbezugs natürlicher Personen
     (`personenbezogeneDatenNatuerlicherPerson : Option Bool := none`), da akkreditierte Prüfer
     nach **Art. 18 Abs. 2** juristische Personen sind und DSGVO/EUDPR nur personenbezogene Daten
     natürlicher Personen schützen!
   * Ausdrückliche Trennung von Zweckfortfall (`zweckNichtMehrNotwendigArt17Abs1a := none`),
     Erklärungsüberprüfung (`fuerErklaerungsUeberpruefungErforderlich := none`), gesetzlicher
     4-Jahres-Aufbewahrung (`Art. 17 Abs. 3 Buchst. b`) und Rechtsansprüchen (`Art. 17 Abs. 3
     Buchst. e`, Standard `none` — kein stiller optimistischer Default!).
5. **Brücke 5 — CBAM × Hinweisgeber-RL (`EuLawLean.Hinweisgeber.*`):**
   * Textgeprüfter Befund (`L`/`W2`/`B2`) gegen `02019L1937-20241230`: `VO (EU) 2023/956` steht
     **nicht** im Anhang der Hinweisgeber-RL (anders als `RL 2003/87/EG` EU-EHS in Anhang Teil I.E
     Umweltschutz). Damit besteht für die **CBAM-Kernpflichten** (Erklärungs-, Prüfungs- und
     Zertifikatsabgabepflichten) eine echte **Anhang-I-Schutzlücke**!
   * **Keine pauschale Abdeckung über Art. 2 Abs. 1 Buchst. b (`Art. 325 AEUV`):** CELLAR zeigt für
     2025/2026 **keinen** Ratsbeschluss zur Änderung des Eigenmittelbeschlusses `(EU, Euratom)
     2020/2053` zugunsten von CBAM-Zertifikatserlösen, und **Art. 20 Abs. 5a** erfasst lediglich
     Plattformgebühren als interne zweckgebundene Einnahmen während des ersten gemeinsamen Auftrags.
     Art. 2 Abs. 1 Buchst. b greift daher **nur**, soweit im Einzelfall konkret finanzielle
     Interessen der Union betroffen sind (z. B. Plattformgebühren oder begleitender Zoll- bzw.
     Eigenmittelbetrug mit EPPO-Bezug nach `Art. 13 Abs. 2`), nicht aber für isolierte Verletzungen
     der CBAM-Kernpflichten (dort ohne nationale Ausdehnung nach Art. 2 Abs. 2 kein objektiver
     Richtlinienschutz!).
   * Vollständige Trennung von objektivem Anwendungsbereich (`Art. 2`), ex-ante primärem
     Hinweisgeberschutz (`Art. 6 Abs. 1 Buchst. a–b` + `ErwG 32` über `Hinweisgeber.schutzAnspruchArt6Abs1`,
     mit ehrlichem Default `wegVoraussetzungenErfuellt := .offen`), Rollentrennung (`Art. 4 Abs. 1–3`
     vs. `Art. 4 Abs. 4`) und getrennten Haftungsausschlüssen (`Art. 21 Abs. 2 & 7` vs. `Art. 21 Abs. 3`).

Nicht modelliert:
* Nationales Zollstrafrecht und die mitgliedstaatliche Ausdehnung der Hinweisgeber-RL nach Art. 2
  Abs. 2 RL (EU) 2019/1937 (über den expliziten `Option Bool`-Parameter `nationaleAusdehnungArt2Abs2`
  abgebildet).
* Künftige Änderungen des EU-Eigenmittelbeschlusses (Beschluss (EU, Euratom) 2020/2053; Stand
  Dezember 2026 in CELLAR kein Änderungsbeschluss für CBAM) — abgebildet über die ausdrückliche
  Fallunterscheidung in `CbamVerstossArtHinweisgeber` (`.finanzielleInteressenUnionArt325` nur bei
  konkretem Haushalts- oder Eigenmittelbezug vs. `.isolierterCbamVerstossOhneArt2Abs1Anknuepfung`).
-/

namespace EuLawLean.CBAM

open EuLawLean

/-! ## Wörtliche Brücken-Zitate (`02023R0956-20251020`, `32023R0956`, `02016R0679-20160504`, `02019L1937-20241230`) -/

def zitat_cbam_art10_8_kommission : Zitat := zitat "02023R0956-20251020" "Art. 10 Abs. 8"
  "Die Kommission streicht auf einen solchen Antrag und nach Unterrichtung der zuständigen Behörden \
  die Registrierung dieses Betreibers und seiner Anlage aus dem CBAM-Register, sofern die \
  betreffenden Informationen nicht für die Überprüfung eingereichter CBAM-Erklärungen erforderlich sind."

def zitat_cbam_art10a_6_loeschung : Zitat := zitat "02023R0956-20251020" "Art. 10a Abs. 6"
  "Die zuständige Behörde löscht die Angaben über diesen akkreditierten Prüfer aus dem CBAM-Register, \
  sofern diese Angaben nicht für die Überprüfung der vorgelegten CBAM-Erklärungen erforderlich sind."

def zitat_cbam_art18_2_juristische_person : Zitat := zitat "02023R0956-20251020" "Art. 18 Abs. 2"
  "Eine nationale Akkreditierungsstelle kann auf Ersuchen eine juristische Person als Prüfer für \
  die Zwecke der vorliegenden Verordnung akkreditieren"

def zitat_cbam_art13_2_eusta : Zitat := zitat "02023R0956-20251020" "Art. 13 Abs. 2"
  "Abweichend von Absatz 1 können die zuständigen Behörden und die Kommission diese Informationen \
  untereinander sowie an die Zollbehörden, die für verwaltungs- oder strafrechtliche Sanktionen \
  verantwortlichen Behörden und die Europäische Staatsanwaltschaft weitergeben, wenn es darum geht, \
  sicherzustellen, dass Personen ihre Verpflichtungen nach dieser Verordnung erfüllen und die \
  Zollvorschriften zur Anwendung kommen."

def zitat_cbam_art20_5a_haushalt : Zitat := zitat "02023R0956-20251020" "Art. 20 Abs. 5a"
  "Während der Laufzeit des ersten gemeinsamen öffentlichen Auftrags für die Einrichtung, den \
  Betrieb und die Verwaltung der zentralen gemeinsamen Plattform werden diese Kosten zunächst aus \
  dem Gesamthaushaltsplan der Union getragen. Zu diesem Zweck stellen die durch die Gebühren \
  erzielten Einnahmen interne zweckgebundene Einnahmen gemäß Artikel 21 Absatz 3 Buchstabe a der \
  Verordnung (EU, Euratom) 2024/2509 des Europäischen Parlaments und des Rates"

def zitat_cbam_erwg75_dsgvo : Zitat := zitat "32023R0956" "ErwG 75"
  "Die Bestimmungen dieser Verordnung lassen die Bestimmungen der Verordnungen (EU) 2016/679 (17) \
  und (EU) 2018/1725 (18) des Europäischen Parlaments und des Rates unberührt."

def zitat_cbam_erwg80_finanzielle_interessen : Zitat := zitat "32023R0956" "ErwG 80"
  "Die finanziellen Interessen der Union sollten während des gesamten Ausgabenzyklus durch \
  verhältnismäßige Maßnahmen geschützt werden, darunter Prävention, Aufdeckung und Untersuchung \
  von Unregelmäßigkeiten, Rückforderung entgangener, zu Unrecht gezahlter oder nicht \
  widmungsgemäß verwendeter Mittel und gegebenenfalls verwaltungsrechtliche und finanzielle \
  Sanktionen. Das CBAM sollte daher auf geeigneten und wirksamen Mechanismen zur Abwendung von \
  Einnahmeverlusten beruhen."

def zitat_dsgvo_art17_3_b : Zitat := zitat "02016R0679-20160504" "Art. 17 Abs. 3 Buchst. b"
  "zur Erfüllung einer rechtlichen Verpflichtung, die die Verarbeitung nach dem Recht der Union \
  oder der Mitgliedstaaten, dem der Verantwortliche unterliegt, erfordert, oder zur Wahrnehmung \
  einer Aufgabe, die im öffentlichen Interesse liegt oder in Ausübung öffentlicher Gewalt erfolgt, \
  die dem Verantwortlichen übertragen wurde;"

def zitat_hinweisgeber_anhang_e_ehs : Zitat := zitat "02019L1937-20241230" "Anhang Teil I.E"
  "Richtlinie 2003/87/EG des Europäischen Parlaments und des Rates vom 13. Oktober 2003 über ein \
  System für den Handel mit Treibhausgasemissionszertifikaten in der Gemeinschaft und zur Änderung \
  der Richtlinie 96/61/EG des Rates (ABl. L 275 vom 25.10.2003, S. 32);"

/-! ## Brücke 1 — CBAM × EUDR & Zwangsarbeit (Parallele Zoll-Überlassung & Schwellenasymmetrie) -/

/-- Ergebnisprofil der kumulativen Zoll-Überlassungsprüfung an der EU-Außengrenze (`Art. 201 UZK`)
    über CBAM (`Art. 25`), EUDR (`Art. 26`) und Zwangsarbeits-VO (`Art. 28`). -/
structure ZollDreiRegimeProfil where
  cbamUeberlassungArt25 : Ergebnis
  eudrUeberlassungArt26 : Ergebnis
  zwangsarbeitAussetzungGebotenArt28 : Ergebnis
  /-- Kumulative Zulässigkeit der Überlassung zum zollrechtlich freien Verkehr über alle drei
      Regime (Zoll darf nur freigeben, wenn CBAM und EUDR gestatten und Zwangsarbeit keine
      Aussetzung gebietet). -/
  gesamtUeberlassungZulaessig : Ergebnis
deriving DecidableEq, Repr

/-- **Live-Brücke 1A (CBAM × EUDR × Zwangsarbeit — Kumulative Zollfreigabe bei Mehrpositions- oder
    Verbundsendungen):**
    Ruft live `CBAM.zollEinfuhrGestattetArt25`, `EUDR.zollUeberlassungZulaessigArt26` und
    `Zwangsarbeit.zollAussetzungGebotenArt28` auf und verknüpft sie mittels dreiwertiger
    Kleene-Logik (keine Freigabe, sobald ein Regime sperrt!).
    Hinweis zum Produktbezug: Die drei Rechtsakte erfassen unterschiedliche Produktlisten
    (z. B. CBAM-Stahl und EUDR-Holz in einer gemeinsamen Mehrpositions- oder Verbundsendung unter
    Art. 201 UZK); jedes Regime prüft daher eigenständig seine sachliche Eingabe. -/
def pruefeZollDreiRegime
    (cbamLage : ZollFreigabeLageArt25)
    (eudrRolle : EuLawLean.EUDR.AkteursRolle)
    (eudrCswCertexEingerichtet : Bool)
    (eudrReferenzOderIdVorgelegt : Option Bool)
    (eudrUeberSchnittstelle : Bool)
    (eudrStatus : EuLawLean.EUDR.ZollStatusArt26)
    (eudrSonstigeZollFormalitaeten : Option Bool)
    (zwangsarbeitLage : EuLawLean.Zwangsarbeit.ZollAussetzungLageArt28)
    (lesartArt5Abs1a : LesartArt5Abs1a := .offenUngeklaert)
    (lesartZollsperre : LesartZollsperreBefreiterDrittlaender := .sperreNachArt5Abs2Und1a) :
    ZollDreiRegimeProfil :=
  let cbam := zollEinfuhrGestattetArt25 cbamLage lesartArt5Abs1a lesartZollsperre
  let eudr :=
    EuLawLean.EUDR.zollUeberlassungZulaessigArt26
      .ueberlassungFreierVerkehr eudrRolle eudrCswCertexEingerichtet
      eudrReferenzOderIdVorgelegt eudrUeberSchnittstelle eudrStatus eudrSonstigeZollFormalitaeten
  let zwAussetzung := EuLawLean.Zwangsarbeit.zollAussetzungGebotenArt28 zwangsarbeitLage
  let gesamt :=
    ergebnisUnd cbam (ergebnisUnd eudr (ergebnisNicht zwAussetzung))
  { cbamUeberlassungArt25 := cbam
    eudrUeberlassungArt26 := eudr
    zwangsarbeitAussetzungGebotenArt28 := zwAussetzung
    gesamtUeberlassungZulaessig := gesamt }

theorem pruefeZollDreiRegime_monoton_cbam
    (cbam₁ cbam₂ : ZollFreigabeLageArt25)
    (lesartArt5Abs1a : LesartArt5Abs1a := .offenUngeklaert)
    (lesartZollsperre : LesartZollsperreBefreiterDrittlaender := .sperreNachArt5Abs2Und1a)
    (hCbam : ergebnisInfoLe
      (zollEinfuhrGestattetArt25 cbam₁ lesartArt5Abs1a lesartZollsperre)
      (zollEinfuhrGestattetArt25 cbam₂ lesartArt5Abs1a lesartZollsperre))
    (eudrRolle : EuLawLean.EUDR.AkteursRolle)
    (eudrCsw : Bool) (eudrRef : Option Bool) (eudrSn : Bool)
    (eudrSt : EuLawLean.EUDR.ZollStatusArt26) (eudrSonst : Option Bool)
    (zw : EuLawLean.Zwangsarbeit.ZollAussetzungLageArt28) :
    ergebnisInfoLe
      (pruefeZollDreiRegime cbam₁ eudrRolle eudrCsw eudrRef eudrSn eudrSt eudrSonst zw
        lesartArt5Abs1a lesartZollsperre).gesamtUeberlassungZulaessig
      (pruefeZollDreiRegime cbam₂ eudrRolle eudrCsw eudrRef eudrSn eudrSt eudrSonst zw
        lesartArt5Abs1a lesartZollsperre).gesamtUeberlassungZulaessig :=
  ergebnisUnd_monoton hCbam (ergebnisInfoLe_refl _)

theorem pruefeZollDreiRegime_monoton_zwangsarbeit
    (cbam : ZollFreigabeLageArt25)
    (eudrRolle : EuLawLean.EUDR.AkteursRolle)
    (eudrCsw : Bool) (eudrRef : Option Bool) (eudrSn : Bool)
    (eudrSt : EuLawLean.EUDR.ZollStatusArt26) (eudrSonst : Option Bool)
    (zw₁ zw₂ : EuLawLean.Zwangsarbeit.ZollAussetzungLageArt28)
    (lesartArt5Abs1a : LesartArt5Abs1a := .offenUngeklaert)
    (lesartZollsperre : LesartZollsperreBefreiterDrittlaender := .sperreNachArt5Abs2Und1a)
    (h1 : zw₁.einfuhrOderAusfuhrVerfahren = zw₂.einfuhrOderAusfuhrVerfahren)
    (h2 : zw₁.art20EntscheidungMitgeteilt = zw₂.art20EntscheidungMitgeteilt)
    (h3 : optionBoolInfoLe zw₁.risikomanagementTreffer zw₂.risikomanagementTreffer) :
    ergebnisInfoLe
      (pruefeZollDreiRegime cbam eudrRolle eudrCsw eudrRef eudrSn eudrSt eudrSonst zw₁
        lesartArt5Abs1a lesartZollsperre).gesamtUeberlassungZulaessig
      (pruefeZollDreiRegime cbam eudrRolle eudrCsw eudrRef eudrSn eudrSt eudrSonst zw₂
        lesartArt5Abs1a lesartZollsperre).gesamtUeberlassungZulaessig := by
  have hZw : ergebnisInfoLe
      (EuLawLean.Zwangsarbeit.zollAussetzungGebotenArt28 zw₁)
      (EuLawLean.Zwangsarbeit.zollAussetzungGebotenArt28 zw₂) := by
    unfold EuLawLean.Zwangsarbeit.zollAussetzungGebotenArt28
    rw [← h1, ← h2]
    split
    · exact ergebnisInfoLe_refl _
    · rcases h3 with hNone | hEq
      · rw [hNone]; exact ergebnisInfoLe_offen _
      · rw [hEq]; exact ergebnisInfoLe_refl _
  exact ergebnisUnd_monoton (ergebnisInfoLe_refl _)
    (ergebnisUnd_monoton (ergebnisInfoLe_refl _) (ergebnisNicht_monoton hZw))

/-- **Live-Brücke 1B (Schwellenwert-Vergleich `50 t` vs. `0 t`):**
    Vergleicht für eine gegebene CBAM-Einfuhr (`DeMinimisLage`), eine EUDR-Produktlage und eine
    Zwangsarbeits-Verbotslage die jeweils geltende sachliche Erfassung:
    * CBAM Omnibus-I entlastet `≤ 50 000 kg` in vier Sektoren (`.ja` befreit → `.nein` CBAM-Pflicht),
      belässt Strom und Wasserstoff jedoch bei `0` Schwelle (`.ja` CBAM-Pflicht).
    * EUDR und Zwangsarbeits-VO kennen **keine** Massenschwelle (`0 kg`). -/
structure SchwellenAsymmetrieDreiRegime where
  cbamPflichtigNachArt2a : Ergebnis
  eudrErfasst : Ergebnis
  zwangsarbeitVerbotVerletzt : Ergebnis
deriving DecidableEq, Repr

def vergleicheSchwellenDreiRegime
    (cbamDeMinimis : DeMinimisLage)
    (eudrLage : EuLawLean.EUDR.ErzeugnisAnwendungsLage)
    (zwLage : EuLawLean.Zwangsarbeit.VerbotLageArt3) :
    SchwellenAsymmetrieDreiRegime :=
  { cbamPflichtigNachArt2a :=
      ergebnisNicht (istDeMinimisBefreit .omnibusI2025_50Tonnen cbamDeMinimis)
    eudrErfasst := EuLawLean.EUDR.erzeugnisImAnwendungsbereich eudrLage
    zwangsarbeitVerbotVerletzt := EuLawLean.Zwangsarbeit.verbotArt3Verletzt zwLage }

/-! ## Brücke 2 — CBAM × Batterien & ESPR (Emissions-, CO2-Fußabdruck- & Produktpass-Überlappung) -/

/-- Kombiniertes Emissions-, CO2-Fußabdruck- und Produktpass-Profil über CBAM, Batterien-VO und
    ESPR ohne Verschmelzung der jeweiligen Rechtsgrundlagen (normativer `B2`-Kontext: weder
    Art. 7 Batterien-VO noch ein ESPR-DPP nach Art. 9–11 ESPR ersetzt die akkreditierte
    CBAM-Prüfung nach Art. 8 / Anhang VI). -/
structure EmissionenUndDppDreiRegimeProfil where
  cbamGrundErfasst : Ergebnis
  cbamNurDirekteEmissionenAnhangII : Bool
  batterienCo2ErklaerungArt7 : Ergebnis
  batterienPassArt77 : Bool
  esprAnwendbarArt1 : Ergebnis
  esprDppGrundkonform : Ergebnis
  esprZollUeberlassungArt15 : Ergebnis
deriving DecidableEq, Repr

/-- **Live-Brücke 2 (CBAM × Batterien × ESPR):**
    Ruft live `CBAM.imGrundAnwendungsbereichArt2`, `Batterien.co2ErklaerungPflichtArt7Abs1`,
    `Batterien.batteriepassPflichtArt77Abs1`, `ESPR.esprAnwendbarArt1`, `ESPR.dppGrundkonform`
    und `ESPR.zollUeberlassungZulaessigArt15` auf. -/
def pruefeEmissionenUndDppDreiRegime
    (cbamGrund : GrundGeltungsLageArt2)
    (battCo2 : EuLawLean.Batterien.Co2SachverhaltArt7)
    (battKernSicherheit : Bool)
    (esprGeltung : EuLawLean.ESPR.GeltungsLageArt1)
    (esprDpp : EuLawLean.ESPR.DppKonformitaetsLage)
    (esprRegBereit esprCswBereit esprKennungUebermittelt : Bool)
    (esprKennungStimmt : Option Bool) :
    EmissionenUndDppDreiRegimeProfil :=
  let ware := massgeblicheCbamWare cbamGrund.eingefuehrteWare cbamGrund.verfahren
  { cbamGrundErfasst := imGrundAnwendungsbereichArt2 cbamGrund
    cbamNurDirekteEmissionenAnhangII := nurDirekteEmissionenAnhangII ware
    batterienCo2ErklaerungArt7 := EuLawLean.Batterien.co2ErklaerungPflichtArt7Abs1 battCo2
    batterienPassArt77 :=
      EuLawLean.Batterien.batteriepassPflichtArt77Abs1
        battCo2.datum battCo2.kategorie battCo2.kapazitaetWh battKernSicherheit
    esprAnwendbarArt1 := EuLawLean.ESPR.esprAnwendbarArt1 esprGeltung
    esprDppGrundkonform := EuLawLean.ESPR.dppGrundkonform esprDpp
    esprZollUeberlassungArt15 :=
      EuLawLean.ESPR.zollUeberlassungZulaessigArt15
        esprRegBereit esprCswBereit esprKennungUebermittelt esprKennungStimmt }

theorem pruefeEmissionenUndDppDreiRegime_monoton_cbam
    (g₁ g₂ : GrundGeltungsLageArt2)
    (hG : ergebnisInfoLe (imGrundAnwendungsbereichArt2 g₁) (imGrundAnwendungsbereichArt2 g₂))
    (battCo2 : EuLawLean.Batterien.Co2SachverhaltArt7) (battKern : Bool)
    (esprG : EuLawLean.ESPR.GeltungsLageArt1) (esprD : EuLawLean.ESPR.DppKonformitaetsLage)
    (r1 r2 r3 : Bool) (r4 : Option Bool) :
    ergebnisInfoLe
      (pruefeEmissionenUndDppDreiRegime g₁ battCo2 battKern esprG esprD r1 r2 r3 r4).cbamGrundErfasst
      (pruefeEmissionenUndDppDreiRegime g₂ battCo2 battKern esprG esprD r1 r2 r3 r4).cbamGrundErfasst :=
  hG

/-! ## Brücke 3 — CBAM × CSDDD (Deskriptiver Omnibus-I-Schwellenwert-Vergleich `VO 2025/2083` vs. `RL 2026/470`) -/

/-- Ergebnis des deskriptiven Omnibus-I-Schwellenwert-Vergleichs zwischen CBAM (`VO (EU) 2025/2083`)
    und CSDDD (`RL (EU) 2026/470`) für ein EU- oder Drittlandsunternehmen (unterschiedliche
    Regelungsgegenstände: warenbezogene Einfuhrschwelle vs. unternehmensbezogene Sorgfaltspflicht). -/
structure OmnibusICbamCsdddVergleich where
  cbamPflichtigOmnibusI : Ergebnis
  csdddErfasstErstfassung2024 : Ergebnis
  csdddErfasstOmnibusI2026 : Ergebnis
  /-- Zeitliche Anwendbarkeit der CSDDD-Omnibus-I-Fassung für **Welle 1** (`.welle1Supergross`,
      Anwendungsbeginn `26. Juli 2029` nach `RL (EU) 2026/470`). -/
  csdddZeitlichAktivOmnibusIWelle1 : Bool
  /-- Wird das Unternehmen durch CSDDD-Omnibus-I entlastet (`2024 = .ja`, `2026 = .nein`), bleibt
      aber unter CBAM-Omnibus-I voll pflichtig? -/
  csdddEntlastetAberCbamPflichtig : Bool
  /-- Umgekehrter Fall: CSDDD-Omnibus-I erfasst (`.ja`), aber CBAM-Omnibus-I befreit (`.nein`)? -/
  csdddPflichtigAberCbamBefreit : Bool
deriving DecidableEq, Repr

/-- **Live-Brücke 3 (CBAM × CSDDD — Deskriptiver Omnibus-I-Schwellenwert-Vergleich):**
    Ruft live `CBAM.istDeMinimisBefreit` sowie `CSDDD.faelltInGeltungsbereichArt2` (für beide
    Fassungen `erstfassung2024` und `omnibusI2026`) und `CSDDD.zeitlichAnwendbarArt37`
    (für **Welle 1**, `.welle1Supergross`) auf. -/
def vergleicheOmnibusICbamUndCsddd
    (stichtag : DatumZahl)
    (cbamDeMinimis : DeMinimisLage)
    (csdddFall : EuLawLean.CSDDD.GeltungsFallArt2) :
    OmnibusICbamCsdddVergleich :=
  let cbamPflicht := ergebnisNicht (istDeMinimisBefreit .omnibusI2025_50Tonnen cbamDeMinimis)
  let csddd2024 := EuLawLean.CSDDD.faelltInGeltungsbereichArt2 .erstfassung2024 csdddFall
  let csddd2026 := EuLawLean.CSDDD.faelltInGeltungsbereichArt2 .omnibusI2026 csdddFall
  let csdddAktivWelle1 :=
    EuLawLean.CSDDD.zeitlichAnwendbarArt37 .omnibusI2026 .welle1Supergross stichtag
  { cbamPflichtigOmnibusI := cbamPflicht
    csdddErfasstErstfassung2024 := csddd2024
    csdddErfasstOmnibusI2026 := csddd2026
    csdddZeitlichAktivOmnibusIWelle1 := csdddAktivWelle1
    csdddEntlastetAberCbamPflichtig :=
      (csddd2024 == .ja) && (csddd2026 == .nein) && (cbamPflicht == .ja)
    csdddPflichtigAberCbamBefreit :=
      (csddd2026 == .ja) && (cbamPflicht == .nein) }

theorem vergleicheOmnibusICbamUndCsddd_monoton_cbam
    (stichtag : DatumZahl) (d₁ d₂ : DeMinimisLage)
    (hDem : ergebnisInfoLe
      (istDeMinimisBefreit .omnibusI2025_50Tonnen d₁)
      (istDeMinimisBefreit .omnibusI2025_50Tonnen d₂))
    (csdddFall : EuLawLean.CSDDD.GeltungsFallArt2) :
    ergebnisInfoLe
      (vergleicheOmnibusICbamUndCsddd stichtag d₁ csdddFall).cbamPflichtigOmnibusI
      (vergleicheOmnibusICbamUndCsddd stichtag d₂ csdddFall).cbamPflichtigOmnibusI :=
  ergebnisNicht_monoton hDem

/-! ## Brücke 4 — CBAM × DSGVO & EUDPR (Art. 17 DSGVO vs. Art. 19 VO (EU) 2018/1725 & juristische Personen) -/

/-- Einschlägiges EU-Datenschutzregime nach Verantwortlichem (`ErwG 75 VO (EU) 2023/956`):
    * Nationale zuständige Behörde / Anmelder im Mitgliedstaat → **DSGVO (`VO (EU) 2016/679`, Art. 17)**.
    * **Europäische Kommission** (CBAM-Register, Art. 10 Abs. 8) → **EUDPR (`VO (EU) 2018/1725`, Art. 19)**. -/
inductive CbamDatenschutzRegime where
  | dsgvoArt17NationaleStelle
  | eudprArt19Kommission
deriving DecidableEq, Repr

/-- Art der betroffenen Daten und zuständiger Verantwortlicher im CBAM-Kontext
    (`ErwG 75 VO 2023/956`, `Art. 7 Abs. 6`, `Art. 9 Abs. 3`, `Art. 10 Abs. 8`,
    `Art. 10a Abs. 6`, `Art. 14`, `Art. 18 Abs. 2`). -/
inductive CbamDatenKategorieDatenschutz where
  /-- Aufzeichnungen, Prüfberichte und CO2-Preis-Nachweise eines zugelassenen CBAM-Anmelders
      (gesetzliche 4-Jahres-Aufbewahrung bis Ende `erklaerungsJahr + 4` nach Art. 7 Abs. 6 und
      Art. 9 Abs. 3; Verantwortlicher im Mitgliedstaat → **DSGVO Art. 17**). -/
  | anmelderNachweiseArt7Abs6UndArt9Abs3 (erklaerungsJahr : Nat)
  /-- Angaben eines aus dem CBAM-Register gestrichenen akkreditierten Prüfers (**Art. 10a Abs. 6**):
      Löschung durch die **nationale zuständige Behörde** → **DSGVO Art. 17**, jedoch nach
      **Art. 18 Abs. 2** nur, soweit personenbezogene Daten einer **natürlichen Person** betroffen
      sind (akkreditierte Prüfer sind juristische Personen!). -/
  | gestrichenerPrueferNationaleBehoerdeArt10aAbs6
  /-- Angaben eines aus dem CBAM-Register gestrichenen Drittlandsbetreibers (**Art. 10 Abs. 8**):
      Streichung durch die **Europäische Kommission** → **VO (EU) 2018/1725 (EUDPR) Art. 19**,
      **nicht** DSGVO Art. 17 (und ebenfalls nur für personenbezogene Daten natürlicher Personen,
      Art. 3 Nr. 1 VO (EU) 2018/1725)! -/
  | gestrichenerBetreiberKommissionArt10Abs8
deriving DecidableEq, Repr

/-- Ordnet die Datenkategorie dem jeweils anwendbaren EU-Datenschutzregime zu (`ErwG 75`). -/
def datenschutzRegimeCbam : CbamDatenKategorieDatenschutz → CbamDatenschutzRegime
  | .anmelderNachweiseArt7Abs6UndArt9Abs3 _ => .dsgvoArt17NationaleStelle
  | .gestrichenerPrueferNationaleBehoerdeArt10aAbs6 => .dsgvoArt17NationaleStelle
  | .gestrichenerBetreiberKommissionArt10Abs8 => .eudprArt19Kommission

/-- Sachverhalt zur Live-Prüfung eines datenschutzrechtlichen Löschungsanspruchs im CBAM-Kontext
    (DSGVO Art. 17 bei nationalem Verantwortlichem vs. EUDPR Art. 19 bei der Kommission).
    * **Personenbezug (`personenbezogeneDatenNatuerlicherPerson := none`):** Da akkreditierte
      Prüfer nach Art. 18 Abs. 2 juristische Personen sind (und auch Betreiber/Anmelder typischerweise
      juristische Personen sind), erfordern DSGVO und EUDPR ausdrücklich personenbezogene Daten
      einer **natürlichen Person** (`some true`; `none` → `.offen`, `some false` → `.nein`).
    * **Keine stillen optimistischen Defaults:** Alle Sachverhaltsflags stehen standardmäßig auf
      `none` (→ `.offen`), sodass fehlende Angaben zu Zweckfortfall, Aufbewahrungspflicht,
      Erklärungsüberprüfung oder Rechtsansprüchen (Art. 17 Abs. 3 Buchst. e) niemals still `.ja`
      liefern! -/
structure CbamDatenschutzLoeschungsLage where
  pruefJahr : Nat
  datenKategorie : CbamDatenKategorieDatenschutz
  /-- Betreffen die Daten eine identifizierte oder identifizierbare **natürliche Person**
      (Art. 4 Nr. 1 DSGVO / Art. 3 Nr. 1 VO (EU) 2018/1725)? Standard `none` → `.offen`. -/
  personenbezogeneDatenNatuerlicherPerson : Option Bool := none
  /-- Eigenständige Prüfung des Zweckfortfalls (**Art. 17 Abs. 1 Buchst. a DSGVO** /
      **Art. 19 Abs. 1 Buchst. a EUDPR**; bei Unklarheit `none` → niemals `.ja`!). -/
  zweckNichtMehrNotwendigArt17Abs1a : Option Bool := none
  /-- Bei `anmelderNachweiseArt7Abs6UndArt9Abs3`: Sind die konkreten personenbezogenen Daten
      tatsächlich Gegenstand der gesetzlichen Aufbewahrungspflicht nach Art. 7 Abs. 6 / Art. 9
      Abs. 3? Standard `none` → `.offen` innerhalb der 4-Jahres-Frist. -/
  vonAufbewahrungsPflichtUmfasst : Option Bool := none
  /-- Bei `gestrichenerPrueferNationaleBehoerdeArt10aAbs6` / `gestrichenerBetreiberKommissionArt10Abs8`:
      Sind die Angaben noch für die Überprüfung vorgelegter CBAM-Erklärungen erforderlich
      (`Art. 10 Abs. 8` / `Art. 10a Abs. 6`)? Standard `none` → `.offen`. -/
  fuerErklaerungsUeberpruefungErforderlich : Option Bool := none
  /-- Besteht ein anhängiger Rechtsstreit (`Art. 24 Abs. 3`) oder ein Sanktions- bzw. Beitreibungs-
      verfahren (`Art. 26`), für das die Speicherung nach **Art. 17 Abs. 3 Buchst. e DSGVO** /
      **Art. 19 Abs. 3 Buchst. e EUDPR** erforderlich ist? Standard `none` → `.offen`! -/
  fuerRechtsanspruecheErforderlichArt17Abs3e : Option Bool := none
deriving DecidableEq, Repr

/-- Strukturiertes Ergebnis der Brücke 4 mit expliziter Trennung von **DSGVO Art. 17** und
    **EUDPR Art. 19** (`VO (EU) 2018/1725`). -/
structure CbamDatenschutzLoeschungsProfil where
  regime : CbamDatenschutzRegime
  /-- Live-Anspruch nach **Art. 17 DSGVO** (`EuLawLean.DSGVO.art17LoeschungAnspruch`):
      nur bei nationalem Verantwortlichem einschlägig; bei der Kommission stets `.nein`. -/
  dsgvoArt17Anspruch : Ergebnis
  /-- Anspruch nach **Art. 19 VO (EU) 2018/1725 (EUDPR)** bei Löschung durch die Europäische
      Kommission (`Art. 10 Abs. 8`); bei nationalem Verantwortlichem stets `.nein`. -/
  eudprArt19KommissionAnspruch : Ergebnis
deriving DecidableEq, Repr

/-- **Live-Brücke 4 (CBAM × DSGVO Art. 17 & EUDPR Art. 19):**
    Trennt streng nach Verantwortlichem (nationale Stelle → Live-Aufruf
    `EuLawLean.DSGVO.art17LoeschungAnspruch`, Europäische Kommission nach Art. 10 Abs. 8 →
    `VO (EU) 2018/1725` Art. 19), prüft vorab den Personenbezug natürlicher Personen
    (`personenbezogeneDatenNatuerlicherPerson`) und gibt niemals `.ja` zurück, solange Zweckfortfall
    (`zweckNichtMehrNotwendigArt17Abs1a`) oder Rechtsansprüche (`fuerRechtsanspruecheErforderlichArt17Abs3e`)
    ungeklärt (`none`) sind. -/
def pruefeDatenschutzLoeschungCbam (l : CbamDatenschutzLoeschungsLage) :
    CbamDatenschutzLoeschungsProfil :=
  let persBezug := optionBoolZuErgebnis l.personenbezogeneDatenNatuerlicherPerson
  let zweckFortfall := optionBoolZuErgebnis l.zweckNichtMehrNotwendigArt17Abs1a
  let sperreRechtsansprueche := optionBoolZuErgebnis l.fuerRechtsanspruecheErforderlichArt17Abs3e
  match l.datenKategorie with
  | .anmelderNachweiseArt7Abs6UndArt9Abs3 erklaerungsJahr =>
    let innerhalb4Jahre : Bool := l.pruefJahr ≤ aufbewahrungsEndeJahrArt7Abs6 erklaerungsJahr
    let sperreArt17Abs3b : Ergebnis :=
      if innerhalb4Jahre then optionBoolZuErgebnis l.vonAufbewahrungsPflichtUmfasst else .nein
    let fallB : EuLawLean.DSGVO.LoeschungsfallArt17 :=
      { grund := some .nichtMehrNotwendig
        grundErfuellt := zweckFortfall
        ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe
        ausnahmeErforderlich := sperreArt17Abs3b }
    let fallE : EuLawLean.DSGVO.LoeschungsfallArt17 :=
      { grund := some .nichtMehrNotwendig
        grundErfuellt := zweckFortfall
        ausnahme := some .rechtsansprueche
        ausnahmeErforderlich := sperreRechtsansprueche }
    let anspruch :=
      ergebnisUnd persBezug
        (ergebnisUnd
          (EuLawLean.DSGVO.art17LoeschungAnspruch fallB)
          (EuLawLean.DSGVO.art17LoeschungAnspruch fallE))
    { regime := .dsgvoArt17NationaleStelle
      dsgvoArt17Anspruch := anspruch
      eudprArt19KommissionAnspruch := .nein }
  | .gestrichenerPrueferNationaleBehoerdeArt10aAbs6 =>
    let registerLoeschVoraussetzung :=
      optionBoolNichtZuErgebnis l.fuerErklaerungsUeberpruefungErforderlich
    let grundGesamt := ergebnisUnd registerLoeschVoraussetzung zweckFortfall
    let fallB : EuLawLean.DSGVO.LoeschungsfallArt17 :=
      { grund := some .rechtlicheVerpflichtungZurLoeschung
        grundErfuellt := grundGesamt
        ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe
        ausnahmeErforderlich := optionBoolZuErgebnis l.fuerErklaerungsUeberpruefungErforderlich }
    let fallE : EuLawLean.DSGVO.LoeschungsfallArt17 :=
      { grund := some .rechtlicheVerpflichtungZurLoeschung
        grundErfuellt := grundGesamt
        ausnahme := some .rechtsansprueche
        ausnahmeErforderlich := sperreRechtsansprueche }
    let anspruch :=
      ergebnisUnd persBezug
        (ergebnisUnd
          (EuLawLean.DSGVO.art17LoeschungAnspruch fallB)
          (EuLawLean.DSGVO.art17LoeschungAnspruch fallE))
    { regime := .dsgvoArt17NationaleStelle
      dsgvoArt17Anspruch := anspruch
      eudprArt19KommissionAnspruch := .nein }
  | .gestrichenerBetreiberKommissionArt10Abs8 =>
    -- Art. 10 Abs. 8: Löschung im CBAM-Register durch die Europäische Kommission → EUDPR Art. 19
    -- (VO (EU) 2018/1725), nicht DSGVO Art. 17!
    let registerLoeschVoraussetzung :=
      optionBoolNichtZuErgebnis l.fuerErklaerungsUeberpruefungErforderlich
    let grundEudpr := ergebnisUnd registerLoeschVoraussetzung zweckFortfall
    let keineAusnahmeEudpr :=
      ergebnisUnd
        (optionBoolNichtZuErgebnis l.fuerErklaerungsUeberpruefungErforderlich)
        (ergebnisNicht sperreRechtsansprueche)
    let anspruchEudpr := ergebnisUnd persBezug (ergebnisUnd grundEudpr keineAusnahmeEudpr)
    { regime := .eudprArt19Kommission
      dsgvoArt17Anspruch := .nein
      eudprArt19KommissionAnspruch := anspruchEudpr }

/-- Hilfslemma: `EuLawLean.DSGVO.art17LoeschungAnspruch` ist monoton bezüglich `ergebnisInfoLe`. -/
theorem dsgvoArt17_monoton (g : Option EuLawLean.DSGVO.Loeschungsgrund)
    (a : Option EuLawLean.DSGVO.Loeschungsausnahme)
    {gr₁ gr₂ au₁ au₂ : Ergebnis}
    (hgr : ergebnisInfoLe gr₁ gr₂) (hau : ergebnisInfoLe au₁ au₂) :
    ergebnisInfoLe
      (EuLawLean.DSGVO.art17LoeschungAnspruch ⟨g, gr₁, a, au₁⟩)
      (EuLawLean.DSGVO.art17LoeschungAnspruch ⟨g, gr₂, a, au₂⟩) := by
  cases g <;> cases a <;> cases gr₁ <;> cases gr₂ <;> cases au₁ <;> cases au₂ <;>
    simp_all [EuLawLean.DSGVO.art17LoeschungAnspruch, EuLawLean.DSGVO.undErgebnis,
      EuLawLean.DSGVO.nichtErgebnis, ergebnisInfoLe]

theorem pruefeDatenschutzLoeschungCbam_monoton (l₁ l₂ : CbamDatenschutzLoeschungsLage)
    (hj : l₁.pruefJahr = l₂.pruefJahr)
    (hk : l₁.datenKategorie = l₂.datenKategorie)
    (hp : optionBoolInfoLe l₁.personenbezogeneDatenNatuerlicherPerson
          l₂.personenbezogeneDatenNatuerlicherPerson)
    (hz : optionBoolInfoLe l₁.zweckNichtMehrNotwendigArt17Abs1a l₂.zweckNichtMehrNotwendigArt17Abs1a)
    (ha : optionBoolInfoLe l₁.vonAufbewahrungsPflichtUmfasst l₂.vonAufbewahrungsPflichtUmfasst)
    (hu : optionBoolInfoLe l₁.fuerErklaerungsUeberpruefungErforderlich
          l₂.fuerErklaerungsUeberpruefungErforderlich)
    (hr : optionBoolInfoLe l₁.fuerRechtsanspruecheErforderlichArt17Abs3e
          l₂.fuerRechtsanspruecheErforderlichArt17Abs3e) :
    ergebnisInfoLe
      (pruefeDatenschutzLoeschungCbam l₁).dsgvoArt17Anspruch
      (pruefeDatenschutzLoeschungCbam l₂).dsgvoArt17Anspruch ∧
    ergebnisInfoLe
      (pruefeDatenschutzLoeschungCbam l₁).eudprArt19KommissionAnspruch
      (pruefeDatenschutzLoeschungCbam l₂).eudprArt19KommissionAnspruch := by
  cases l₁ with | mk j₁ k₁ p₁ z₁ a₁ u₁ r₁ =>
  cases l₂ with | mk j₂ k₂ p₂ z₂ a₂ u₂ r₂ =>
  simp only at hj hk hp hz ha hu hr
  subst hj; subst hk
  unfold pruefeDatenschutzLoeschungCbam
  cases k₁ with
  | anmelderNachweiseArt7Abs6UndArt9Abs3 eJahr =>
    constructor
    · refine ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hp) (ergebnisUnd_monoton ?_ ?_)
      · refine dsgvoArt17_monoton _ _ (optionBoolZuErgebnis_monoton hz) ?_
        split
        · exact optionBoolZuErgebnis_monoton ha
        · exact ergebnisInfoLe_refl _
      · exact dsgvoArt17_monoton _ _ (optionBoolZuErgebnis_monoton hz) (optionBoolZuErgebnis_monoton hr)
    · exact ergebnisInfoLe_refl _
  | gestrichenerPrueferNationaleBehoerdeArt10aAbs6 =>
    constructor
    · have hGr := ergebnisUnd_monoton
        (optionBoolNichtZuErgebnis_monoton hu) (optionBoolZuErgebnis_monoton hz)
      exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hp)
        (ergebnisUnd_monoton
          (dsgvoArt17_monoton _ _ hGr (optionBoolZuErgebnis_monoton hu))
          (dsgvoArt17_monoton _ _ hGr (optionBoolZuErgebnis_monoton hr)))
    · exact ergebnisInfoLe_refl _
  | gestrichenerBetreiberKommissionArt10Abs8 =>
    constructor
    · exact ergebnisInfoLe_refl _
    · have hGr := ergebnisUnd_monoton
        (optionBoolNichtZuErgebnis_monoton hu) (optionBoolZuErgebnis_monoton hz)
      have hAus := ergebnisUnd_monoton
        (optionBoolNichtZuErgebnis_monoton hu)
        (ergebnisNicht_monoton (optionBoolZuErgebnis_monoton hr))
      exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hp) (ergebnisUnd_monoton hGr hAus)

/-! ## Brücke 5 — CBAM × Hinweisgeber-RL (`RL (EU) 2019/1937`) -/

/-- Konkreter Gegenstand einer Meldung im CBAM-Kontext zur Bestimmung des sachlichen
    Anwendungsbereichs nach **Art. 2 Abs. 1–2 RL (EU) 2019/1937**.
    * **Normativer `L`/`W2`/`B2`-Befund (Anhang-I-Schutzlücke):** Laut Textprüfung gegen
      `02019L1937-20241230` steht `VO (EU) 2023/956` (CBAM-VO) **nicht** im Anhang der
      Hinweisgeber-RL (im Gegensatz zu `RL 2003/87/EG` EU-EHS in Anhang Teil I.E Umweltschutz).
    * **Keine pauschale Deckung über Art. 2 Abs. 1 Buchst. b (`Art. 325 AEUV`):** CELLAR zeigt
      für 2025/2026 **keinen** Ratsbeschluss zur Änderung des Eigenmittelbeschlusses
      `(EU, Euratom) 2020/2053` für CBAM-Zertifikatserlöse, und **Art. 20 Abs. 5a** betrifft
      ausschließlich Plattformgebühren als interne zweckgebundene Einnahmen. Damit greift
      Art. 2 Abs. 1 Buchst. b **nur**, soweit im Einzelfall konkret finanzielle Interessen der
      Union betroffen sind — für isolierte Verletzungen der **CBAM-Kernpflichten** besteht ohne
      nationale Ausdehnung nach Art. 2 Abs. 2 eine echte **Schutzlücke**! -/
inductive CbamVerstossArtHinweisgeber where
  /-- Verstoß mit **konkretem** Bezug zu finanziellen Interessen der Union (**Art. 325 AEUV**):
      etwa Hinterziehung von Plattformgebühren (`Art. 20 Abs. 5a` als interne zweckgebundene
      Einnahmen des Unionshaushalts) oder begleitender Zoll-, KN-Code- bzw. Ursprungsbetrug mit
      Auswirkung auf traditionelle Eigenmittel (EPPO-Informationsaustausch `Art. 13 Abs. 2`,
      `ErwG 80 VO 2023/956`). **Nicht** einschlägig für allgemeine CBAM-Kernpflichten ohne
      konkrete Betroffenheit des Unionshaushalts (mangels Änderung von Beschluss 2020/2053). -/
  | finanzielleInteressenUnionArt325
  /-- Begleitender Verstoß gegen **EU-EHS (`RL 2003/87/EG`)**, die ausdrücklich in Anhang Teil I.E
      (Umweltschutz) der Hinweisgeber-RL gelistet ist. -/
  | begleitenderEuEhsVerstossAnhangIE
  /-- Begleitender **DSGVO-Verstoß** im CBAM-Register oder bei Nachweisdaten (Anhang Teil I.J). -/
  | begleitenderDsgvoVerstossAnhangIJ
  /-- **CBAM-Kernpflichtverstoß (Schutzlücke `L`/`W2`/`B2`):** Isolierter Verstoß gegen
      CBAM-Erklärungs-, Prüfungs-, Zulassungs- oder Zertifikatsabgabepflichten ohne konkrete
      Berührung von Unions-Haushalts- oder Eigenmitteln, EU-EHS oder DSGVO — mangels Anhang-I-Listung
      der CBAM-VO objektiv **nur** bei nationaler Ausdehnung nach Art. 2 Abs. 2 erfasst! -/
  | isolierterCbamVerstossOhneArt2Abs1Anknuepfung
deriving DecidableEq, Repr

/-- Bildet eine CBAM-Verstoßart auf den entsprechenden `Hinweisgeber.SachbereichArt2` ab. -/
def cbamVerstossZuHinweisgeberBereich :
    CbamVerstossArtHinweisgeber → EuLawLean.Hinweisgeber.SachbereichArt2
  | .finanzielleInteressenUnionArt325 => .finanzielleInteressenArt325
  | .begleitenderEuEhsVerstossAnhangIE => .anhangRechtsakt .umweltschutz
  | .begleitenderDsgvoVerstossAnhangIJ => .anhangRechtsakt .datenschutzUndNetzsicherheit
  | .isolierterCbamVerstossOhneArt2Abs1Anknuepfung => .nichtInArt2Abs1

/-- Sachverhalt zur vollständigen Hinweisgeber-Prüfung im CBAM-Kontext (getrennt nach objektivem
    Anwendungsbereich Art. 2, persönlichem Status & Rollentrennung Art. 4 Abs. 1–4, ex-ante
    Schutz Art. 6 Abs. 1 und getrennten Haftungsausschlüssen Art. 21 Abs. 2/7 vs. Abs. 3).
    * **Keine stillen optimistischen Defaults:** `wegVoraussetzungenErfuellt`,
      `keineArt3Abs2Abs3Sperre`, `hinreichenderGrundNotwendigkeitArt21` und
      `beschaffungEigenstaendigeStraftatArt21Abs3` stehen standardmäßig auf `.offen` bzw. `none`
      (so erzeugt insbesondere eine Offenlegung nach Art. 15 ohne geklärte Voraussetzungen niemals
      still Primärschutz `.ja`!). -/
structure MeldeSchutzLageCbam where
  verstossArt : CbamVerstossArtHinweisgeber
  nationaleAusdehnungArt2Abs2 : Option Bool := none
  /-- Rolle der **meldenden Person selbst** (Art. 4 Abs. 1–3 primärer Hinweisgeber vs. Art. 4
      Abs. 4 abgeleiteter Schutz für Mittler/verbundene Dritte, die nicht primär melden). -/
  rolleMeldendePerson : EuLawLean.Hinweisgeber.PersonenKategorieArt4
  informationenImBeruflichenKontext : Option Bool
  /-- Art. 6 Abs. 1 Buchst. a Var. 1 & ErwG 32: Ex-ante hinreichender Grund zur Annahme der
      Wahrheit (gutgläubiger Irrtum schadet nicht!). -/
  exAnteHinreichenderGrundWahrheit : Option Bool
  /-- Art. 6 Abs. 1 Buchst. a Var. 2: Ex-ante hinreichender Grund zur Annahme, dass der Verstoß
      in den Anwendungsbereich der Richtlinie fällt (auch bei objektiv unzutreffender Annahme!). -/
  exAnteHinreichenderGrundAnwendungsbereich : Option Bool
  meldeweg : EuLawLean.Hinweisgeber.MeldeWegArt6
  wegVoraussetzungenErfuellt : Ergebnis := .offen
  keineArt3Abs2Abs3Sperre : Ergebnis := .offen
  hinreichenderGrundNotwendigkeitArt21 : Option Bool := none
  beschaffungEigenstaendigeStraftatArt21Abs3 : Option Bool := none
deriving DecidableEq, Repr

/-- Strukturiertes Ergebnis der Hinweisgeber-Brücke mit strenger Trennung der Rechtsfolgen. -/
structure MeldeSchutzProfilCbam where
  objektivInAnwendungsbereichArt2 : Ergebnis
  istPrimaererHinweisgeberArt4 : Bool
  istAbgeleiteterSchutzArt4Abs4 : Bool
  exAntePrimaerSchutzArt6Abs1 : Ergebnis
  haftungsausschlussMeldungArt21Abs2Und7 : Ergebnis
  haftungsausschlussBeschaffungArt21Abs3 : Ergebnis
deriving DecidableEq, Repr

/-- **Live-Brücke 5 (CBAM × Hinweisgeber-RL):**
    Ruft live `Hinweisgeber.sachlichErfasstArt2`, `Hinweisgeber.istPrimaererHinweisgeberArt4`,
    `Hinweisgeber.istMittelbarGeschuetztArt4Abs4`, `Hinweisgeber.persoenlichErfasstArt4`,
    `Hinweisgeber.schutzAnspruchArt6Abs1`, `Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7`
    und `Hinweisgeber.haftungsausschlussBeschaffungArt21Abs3` auf.
    * Beachte die ex-ante-Entkopplung nach **Art. 6 Abs. 1 Buchst. a & ErwG 32**: Ein primärer
      Hinweisgeber, der gutgläubig von einem Unions-Finanzinteressen- oder EU-EHS-Verstoß ausgeht,
      genießt Schutz selbst dann, wenn sich der gemeldete Sachverhalt ex post als isolierter
      CBAM-Verstoß außerhalb Art. 2 Abs. 1 herausstellt!
    * Rollentrennung nach **Art. 4 Abs. 1–3 vs. Abs. 4**: Ein Mittler oder verbundener Dritter
      erhält keinen *primären* Schutz als meldende Person (`exAntePrimaerSchutzArt6Abs1 = .nein`),
      sondern abgeleiteten Kapitel-VI-Schutz (`istAbgeleiteterSchutzArt4Abs4 = true`). -/
def pruefeMeldeSchutzCbam (m : MeldeSchutzLageCbam) : MeldeSchutzProfilCbam :=
  let objektiv :=
    EuLawLean.Hinweisgeber.sachlichErfasstArt2
      (cbamVerstossZuHinweisgeberBereich m.verstossArt) m.nationaleAusdehnungArt2Abs2
  let istPrimaer := EuLawLean.Hinweisgeber.istPrimaererHinweisgeberArt4 m.rolleMeldendePerson
  let istMittelbar := EuLawLean.Hinweisgeber.istMittelbarGeschuetztArt4Abs4 m.rolleMeldendePerson
  let persoenlich :=
    EuLawLean.Hinweisgeber.persoenlichErfasstArt4
      m.rolleMeldendePerson m.informationenImBeruflichenKontext
  let schutzArt6 :=
    EuLawLean.Hinweisgeber.schutzAnspruchArt6Abs1
      { hinreichenderGrundWahrheit := m.exAnteHinreichenderGrundWahrheit
        hinreichenderGrundAnwendungsbereich := m.exAnteHinreichenderGrundAnwendungsbereich
        meldeweg := m.meldeweg
        wegVoraussetzungenErfuellt := m.wegVoraussetzungenErfuellt }
  let primaerSchutz :=
    if !istPrimaer then .nein else ergebnisUnd persoenlich schutzArt6
  let haftungLage : EuLawLean.Hinweisgeber.HaftungsLageArt21 :=
    { schutzVoraussetzungenErfuellt := primaerSchutz
      keineArt3Abs2Abs3Sperre := m.keineArt3Abs2Abs3Sperre
      hinreichenderGrundNotwendigkeit := m.hinreichenderGrundNotwendigkeitArt21
      beschaffungEigenstaendigeStraftat := m.beschaffungEigenstaendigeStraftatArt21Abs3 }
  { objektivInAnwendungsbereichArt2 := objektiv
    istPrimaererHinweisgeberArt4 := istPrimaer
    istAbgeleiteterSchutzArt4Abs4 := istMittelbar
    exAntePrimaerSchutzArt6Abs1 := primaerSchutz
    haftungsausschlussMeldungArt21Abs2Und7 :=
      EuLawLean.Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7 haftungLage
    haftungsausschlussBeschaffungArt21Abs3 :=
      EuLawLean.Hinweisgeber.haftungsausschlussBeschaffungArt21Abs3 haftungLage }

theorem pruefeMeldeSchutzCbam_monoton_objektiv
    (m₁ m₂ : MeldeSchutzLageCbam)
    (hv : m₁.verstossArt = m₂.verstossArt)
    (hn : optionBoolInfoLe m₁.nationaleAusdehnungArt2Abs2 m₂.nationaleAusdehnungArt2Abs2) :
    ergebnisInfoLe
      (pruefeMeldeSchutzCbam m₁).objektivInAnwendungsbereichArt2
      (pruefeMeldeSchutzCbam m₂).objektivInAnwendungsbereichArt2 := by
  unfold pruefeMeldeSchutzCbam
  rw [← hv]
  cases m₁.verstossArt with
  | finanzielleInteressenUnionArt325 => exact ergebnisInfoLe_refl _
  | begleitenderEuEhsVerstossAnhangIE => exact ergebnisInfoLe_refl _
  | begleitenderDsgvoVerstossAnhangIJ => exact ergebnisInfoLe_refl _
  | isolierterCbamVerstossOhneArt2Abs1Anknuepfung =>
    simp only [cbamVerstossZuHinweisgeberBereich, EuLawLean.Hinweisgeber.sachlichErfasstArt2]
    rcases hn with hNone | hEq
    · rw [hNone]; exact ergebnisInfoLe_offen _
    · rw [hEq]; exact ergebnisInfoLe_refl _

/-! ## Formale Live-Cross-Act-Theoreme (alle 5 Brücken + Gesamt-Stichtagssynopse) -/

/-- **Live-Beweis Brücke 1 (CBAM × EUDR & Zwangsarbeit — Kumulative Zoll-Überlassung bei
    Mehrpositions- oder Verbundsendungen, 50-t- vs. 0-t-Schwellenvergleich und Stichtagsabfolge
    `20260101 < 20261230 < 20271214`):**
    * **Schwellen-Vergleich (deskriptiv):** Ein 10-t-Stahlimport (`10 000 kg`) ist nach CBAM Art. 2a
      befreit (`.nein` pflichtig), während eine Kleinstmenge Holz unter EUDR (`.ja`) und jedes
      Produkt aus Zwangsarbeit ab `14. 12. 2027` (`.ja`) ohne Massenschwelle erfasst sind — und
      `1 kg` Wasserstoff unter CBAM ebenfalls bei `0`-Schwelle pflichtig bleibt (`.ja`).
    * **Zollfreigabe-Kumulierung (Mehrpositions- oder Verbundsendung unter Art. 201 UZK):** Selbst bei
      CBAM- und EUDR-Konformität sperrt eine mitgeteilte Art.-20-Zwangsarbeitsentscheidung mit
      Risikotreffer die Überlassung (`.nein`), während die bloße Zwangsarbeits-Risikodatenbank ohne
      Art.-20-Entscheidung den Zoll **nicht** sperrt (`.ja`). -/
theorem bruecke1_cbam_eudr_zwangsarbeit_live :
    stichtagRegelphaseBeginn < EuLawLean.EUDR.stichtagGeltungAllgemein ∧
    EuLawLean.EUDR.stichtagGeltungAllgemein < EuLawLean.Zwangsarbeit.stichtagAllgemeineGeltung ∧
    let eudrHolz : EuLawLean.EUDR.ErzeugnisAnwendungsLage :=
      { rohstoff := .holz
        anhangI := .regulaerImAnhangI
        enthaeltOderVerwendetRohstoff := true
        artOderMaterialAusgenommenAnm1Bis4 := false
        musterOderPruefungAnm5 := false
        ausschliesslichLebenszyklusAbfall := false
        nebenproduktAusNichtAbfall := false
        sonstigePositionsAusnahme := false
        verpackung := .eigenstaendigesErzeugnis
        geschaeftsvorgang := .erstmaligesInverkehrbringen
        erzeugungsDatumRohstoff := 20240101
        handelsDatum := 20280301
        altHolzNachVO995_2010 := false }
    let zwVerbot : EuLawLean.Zwangsarbeit.VerbotLageArt3 :=
      { stichtag := 20271214
        istWirtschaftsakteur := true
        groesse := .kmu
        kategorie := .erzeugtOderHergestellt
        hatGeldwertUndHandelsfaehig := some true
        zwangsarbeitsForm := .privatIao29
        aufBeliebigerStufeEingesetzt := some true
        handlung := .inverkehrbringen
        fernabsatzAufMitgliedstaatAusgerichtet := none
        sorgfaltspflichtenErfuellt := true }
    let vStahl10t := vergleicheSchwellenDreiRegime
      { kategorie := .eisenUndStahl, kumulierteJahresEigenmasseKg := 10_000 } eudrHolz zwVerbot
    let vH2_1kg := vergleicheSchwellenDreiRegime
      { kategorie := .wasserstoff, kumulierteJahresEigenmasseKg := 1 } eudrHolz zwVerbot
    let cbamFrei : ZollFreigabeLageArt25 :=
      { grund :=
          { datum := 20280301
            eingefuehrteWare := .eisenStahlSonstigeAnhangI
            verfahren := .ueberlassungFreierVerkehrArt201
            ursprung := .sonstigesDrittland
            militaerischeAktivitaetArt2Abs3 := some false }
        mengenLage := { kumulierteJahresEigenmasseKg := 10_000 }
        konstellation := .euEinfuehrerSelbst
        anmelderStatus := .keinAntrag }
    let pNurDatenbank := pruefeZollDreiRegime cbamFrei .marktteilnehmer true (some true) false
      .keinKontrollbedarf (some true) EuLawLean.Zwangsarbeit.beispielZollNurRisikodatenbank
    let pMitEntscheidung := pruefeZollDreiRegime cbamFrei .marktteilnehmer true (some true) false
      .keinKontrollbedarf (some true) EuLawLean.Zwangsarbeit.beispielZollMitArt20Entscheidung
    vStahl10t = { cbamPflichtigNachArt2a := .nein, eudrErfasst := .ja, zwangsarbeitVerbotVerletzt := .ja } ∧
    vH2_1kg = { cbamPflichtigNachArt2a := .ja, eudrErfasst := .ja, zwangsarbeitVerbotVerletzt := .ja } ∧
    pNurDatenbank.gesamtUeberlassungZulaessig = .ja ∧
    pMitEntscheidung.gesamtUeberlassungZulaessig = .nein := by
  decide

/-- **Live-Beweis Brücke 1b (Deskriptiver Drittlandseinführer-Vergleich CBAM Art. 5 Abs. 2 /
    Art. 25 Abs. 1 vs. EUDR Art. 7):**
    Bei einem nicht in der Union niedergelassenen Einführer trifft die Zulassungspflicht im CBAM
    den **indirekten Zollvertreter** — selbst unterhalb der 50-t-Schwelle (`10 t` Stahl →
    Zulassungspflicht `.ja`; bei der Zollsperre nach Art. 25 Abs. 1 liefert die strenge Lesart
    `.nein`, die Gegenlesart über *„Unbeschadet des Artikels 2a“* `.ja`) —, während **Art. 7 EUDR**
    (`EUDR.effektiveRolleMitArt7`) die Marktteilnehmerpflichten stattdessen auf die erste in der
    Union niedergelassene Person verlagert, die das Erzeugnis auf dem Unionsmarkt bereitstellt
    (`.haendler` → `.marktteilnehmer`). -/
theorem bruecke1_drittlandseinfuehrer_akteursasymmetrie_live :
    let stahl10t : DeMinimisLage :=
      { kategorie := .eisenUndStahl, kumulierteJahresEigenmasseKg := 10_000 }
    let grundStahl : GrundGeltungsLageArt2 :=
      { datum := 20270501
        eingefuehrteWare := .eisenStahlSonstigeAnhangI
        verfahren := .ueberlassungFreierVerkehrArt201
        ursprung := .sonstigesDrittland
        militaerischeAktivitaetArt2Abs3 := some false }
    let lageDrittland : ZollFreigabeLageArt25 :=
      { grund := grundStahl, mengenLage := { kumulierteJahresEigenmasseKg := 10_000 }
        konstellation := .drittlandsEinfuehrerMitIndirektemZollvertreter
        anmelderStatus := .keinAntrag }
    istDeMinimisBefreit .omnibusI2025_50Tonnen stahl10t = .ja ∧
    zulassungsPflichtVorEinfuhrArt5 .drittlandsEinfuehrerMitIndirektemZollvertreter .ja = .ja ∧
    zollEinfuhrGestattetArt25 lageDrittland .offenUngeklaert .sperreNachArt5Abs2Und1a = .nein ∧
    zollEinfuhrGestattetArt25 lageDrittland .offenUngeklaert .vorbehaltArt2aBefreitEinfuhr = .ja ∧
    EuLawLean.EUDR.effektiveRolleMitArt7 .haendler true true = .marktteilnehmer ∧
    EuLawLean.EUDR.effektiveRolleMitArt7 .haendler false true = .haendler := by
  decide

/-- **Live-Beweis Brücke 2 (CBAM × Batterien & ESPR — Vorprodukt- vs. Fertigprodukt-Überlappung
    und Zement-Zeitfenster):**
    * Aluminium-Vorprodukt (`20270301`) fällt unter CBAM (nur direkte Emissionen), während die
      daraus gefertigte EV-Batterie ab `18. 2. 2027` der CO2-Fußabdruckerklärung (`Art. 7` bei
      geltendem Sekundärrecht) und dem Batteriepass (`Art. 77`) unterliegt (normativer
      `B2`-Kontext: getrennte Rechtsgrundlagen, keine gegenseitige Ersetzbarkeit).
    * Zement fällt ab `20260101` unter CBAM (direkte + indirekte Emissionen), während der delegierte
      ESPR-Zementrechtsakt erst im Fenster `[31. 12. 2028, 1. 1. 2030]` zulässig ist und die
      ESPR-Zollsperre ohne CSW-CERTEX ehrlich `.offen` bleibt. -/
theorem bruecke2_cbam_batterien_espr_live :
    let aluGrund : GrundGeltungsLageArt2 :=
      { datum := 20270301
        eingefuehrteWare := .aluminiumAnhangI
        verfahren := .ueberlassungFreierVerkehrArt201
        ursprung := .sonstigesDrittland
        militaerischeAktivitaetArt2Abs3 := some false }
    let evBatt : EuLawLean.Batterien.Co2SachverhaltArt7 :=
      { datum := 20270301
        kategorie := .elektrofahrzeugBatterie
        wiederaufladbar := true
        kapazitaetWh := 60_000
        sekundaerrechtStand := some (.giltAb 20260218) }
    let esprG : EuLawLean.ESPR.GeltungsLageArt1 :=
      { stichtag := 20270301
        kategorie := .physischeWare
        inVerkehrGebrachtOderInBetriebGenommen := true }
    let esprDpp : EuLawLean.ESPR.DppKonformitaetsLage :=
      { datentraegerUndEindeutigeProduktkennung := true
        offeneInteroperableStandardsOhneAnbieterbindung := true
        datenRichtigVollstaendigAktuell := some true
        enthaeltPersonenbezogeneKundendaten := false
        ausdruecklicheDsgvoEinwilligung := none
        sicherungskopieBeiUnabhaengigemDrittdienstleister := true
        verfuegbarkeitMindestensLebensdauerInsolvenzfest := some true }
    let profil := pruefeEmissionenUndDppDreiRegime aluGrund evBatt false esprG esprDpp true false true (some true)
    profil.cbamGrundErfasst = .ja ∧
    profil.cbamNurDirekteEmissionenAnhangII = true ∧
    profil.batterienCo2ErklaerungArt7 = .ja ∧
    profil.batterienPassArt77 = true ∧
    profil.esprAnwendbarArt1 = .ja ∧
    profil.esprDppGrundkonform = .ja ∧
    profil.esprZollUeberlassungArt15 = .offen ∧
    EuLawLean.ESPR.zementZeitfensterKonformArt18Abs6 20281230 false = .nein ∧
    EuLawLean.ESPR.zementZeitfensterKonformArt18Abs6 20281231 false = .ja := by
  decide

/-- **Live-Beweis Brücke 3 (CBAM × CSDDD — Deskriptiver Omnibus-I-Schwellenwert-Vergleich):**
    Unterschiedliche Regelungsgegenstände (keine planwidrige Lücke), aber gegenläufige
    Schwellenwirkungen (zeitliche Aktivität für CSDDD-Welle 1 ab `26. 7. 2029`):
    * **Fall A (Mittelständischer Stahlimporteur: `2 000` Besch., `600 Mio. EUR` Umsatz, `10 000 t`
      Stahl):** Fiel 2024 unter CSDDD (`.ja`), wird durch CSDDD-Omnibus-I `RL (EU) 2026/470`
      entlastet (`.nein`), bleibt aber unter CBAM-Omnibus-I `VO (EU) 2025/2083` CBAM-pflichtig
      (`.ja`) → `csdddEntlastetAberCbamPflichtig = true`.
    * **Fall B (Großkonzern: `6 000` Besch., `2 Mrd. EUR` Umsatz, `30 t` Aluminium):** Unterliegt
      CSDDD-Omnibus-I (`.ja`), ist aber unter CBAM Art. 2a befreit (`.nein`) →
      `csdddPflichtigAberCbamBefreit = true`.
    * **Fall C (Derselbe Großkonzern mit `1 kg` Wasserstoff):** In **beiden** Regimen pflichtig. -/
theorem bruecke3_cbam_csddd_omnibusI_schwellenvergleich_live :
    let mittelstandKennzahlen : EuLawLean.CSDDD.GeschaeftsjahrKennzahlen :=
      { einzelBeschaeftigte := some 2_000
        einzelNettoumsatzEur := some 600_000_000
        istObersteMuttergesellschaft := false
        franchiseBedingungenErfuellt := some false }
    let mittelstandCsddd : EuLawLean.CSDDD.GeltungsFallArt2 :=
      { rechtsform := some .euAnhangIoderII
        gruendungsOrt := .mitgliedstaat .DE
        warBereitsErfasst := false
        vorvorJahr := mittelstandKennzahlen
        vorJahr := mittelstandKennzahlen }
    let konzernKennzahlen : EuLawLean.CSDDD.GeschaeftsjahrKennzahlen :=
      { einzelBeschaeftigte := some 6_000
        einzelNettoumsatzEur := some 2_000_000_000
        istObersteMuttergesellschaft := false
        franchiseBedingungenErfuellt := some false }
    let konzernCsddd : EuLawLean.CSDDD.GeltungsFallArt2 :=
      { rechtsform := some .euAnhangIoderII
        gruendungsOrt := .mitgliedstaat .DE
        warBereitsErfasst := false
        vorvorJahr := konzernKennzahlen
        vorJahr := konzernKennzahlen }
    let fallA := vergleicheOmnibusICbamUndCsddd 20290726
      { kategorie := .eisenUndStahl, kumulierteJahresEigenmasseKg := 10_000_000 } mittelstandCsddd
    let fallB := vergleicheOmnibusICbamUndCsddd 20290726
      { kategorie := .aluminium, kumulierteJahresEigenmasseKg := 30_000 } konzernCsddd
    let fallC := vergleicheOmnibusICbamUndCsddd 20290726
      { kategorie := .wasserstoff, kumulierteJahresEigenmasseKg := 1 } konzernCsddd
    fallA.csdddEntlastetAberCbamPflichtig = true ∧
    fallA.csdddZeitlichAktivOmnibusIWelle1 = true ∧
    fallB.csdddPflichtigAberCbamBefreit = true ∧
    fallC.csdddErfasstOmnibusI2026 = .ja ∧
    fallC.cbamPflichtigOmnibusI = .ja := by
  decide

/-- **Live-Beweis Brücke 4 (CBAM × DSGVO Art. 17 & EUDPR Art. 19 — Regimetrennung, Personenbezug
    und keine stillen Defaults):**
    * **Anmelder-Nachweise (`Art. 7 Abs. 6`, nationale Stelle → DSGVO Art. 17):**
      - Im Jahr `2031` sperrt **Art. 17 Abs. 3 Buchst. b** bei bestätigter Aufbewahrungspflicht (`.nein`).
      - Im Jahr `2032` besteht bei bestätigtem Personenbezug, Zweckfortfall und fehlenden
        Rechtsansprüchen Anspruch nach DSGVO Art. 17 (`.ja`), bleibt aber bei ungeklärtem
        Zweckfortfall (`none`) oder ungeklärten Rechtsansprüchen (`none`) ehrlich `.offen`!
    * **Gestrichener Prüfer (`Art. 10a Abs. 6`, nationale Behörde → DSGVO Art. 17):**
      - Juristische Person ohne Daten natürlicher Personen (`some false`) → `.nein`; bei offenem
        Personenbezug (`none`) → `.offen` (niemals `.ja`!); bei personenbezogenen Daten einer
        natürlichen Person mit Zweckfortfall und ohne Prüf- oder Rechtsanspruchsbedarf → `.ja`.
    * **Gestrichener Drittlandsbetreiber (`Art. 10 Abs. 8`, Europäische Kommission → EUDPR Art. 19):**
      - Regime ist `.eudprArt19Kommission`: **DSGVO Art. 17** ist `.nein`, während
        **EUDPR Art. 19** (`VO (EU) 2018/1725`) bei geklärten Voraussetzungen `.ja` liefert (und
        bei `zweckNichtMehrNotwendigArt17Abs1a := none` ehrlich `.offen` bleibt!). -/
theorem bruecke4_cbam_dsgvo_und_eudpr_loeschung_live :
    let basisAnmelder : CbamDatenschutzLoeschungsLage :=
      { pruefJahr := 2031
        datenKategorie := .anmelderNachweiseArt7Abs6UndArt9Abs3 2027
        personenbezogeneDatenNatuerlicherPerson := some true
        zweckNichtMehrNotwendigArt17Abs1a := some true
        vonAufbewahrungsPflichtUmfasst := some true
        fuerRechtsanspruecheErforderlichArt17Abs3e := some false }
    let basisPruefer : CbamDatenschutzLoeschungsLage :=
      { pruefJahr := 2028
        datenKategorie := .gestrichenerPrueferNationaleBehoerdeArt10aAbs6
        personenbezogeneDatenNatuerlicherPerson := some true
        zweckNichtMehrNotwendigArt17Abs1a := some true
        fuerErklaerungsUeberpruefungErforderlich := some false
        fuerRechtsanspruecheErforderlichArt17Abs3e := some false }
    let basisBetreiberKomm : CbamDatenschutzLoeschungsLage :=
      { pruefJahr := 2028
        datenKategorie := .gestrichenerBetreiberKommissionArt10Abs8
        personenbezogeneDatenNatuerlicherPerson := some true
        zweckNichtMehrNotwendigArt17Abs1a := some true
        fuerErklaerungsUeberpruefungErforderlich := some false
        fuerRechtsanspruecheErforderlichArt17Abs3e := some false }
    (pruefeDatenschutzLoeschungCbam basisAnmelder).dsgvoArt17Anspruch = .nein ∧
    (pruefeDatenschutzLoeschungCbam { basisAnmelder with pruefJahr := 2032 }).dsgvoArt17Anspruch = .ja ∧
    (pruefeDatenschutzLoeschungCbam
      { basisAnmelder with pruefJahr := 2032, zweckNichtMehrNotwendigArt17Abs1a := none }).dsgvoArt17Anspruch = .offen ∧
    (pruefeDatenschutzLoeschungCbam
      { basisAnmelder with pruefJahr := 2032, fuerRechtsanspruecheErforderlichArt17Abs3e := none }).dsgvoArt17Anspruch = .offen ∧
    (pruefeDatenschutzLoeschungCbam
      { basisAnmelder with pruefJahr := 2032, fuerRechtsanspruecheErforderlichArt17Abs3e := some true }).dsgvoArt17Anspruch = .nein ∧
    (pruefeDatenschutzLoeschungCbam
      { basisPruefer with personenbezogeneDatenNatuerlicherPerson := some false }).dsgvoArt17Anspruch = .nein ∧
    (pruefeDatenschutzLoeschungCbam
      { basisPruefer with personenbezogeneDatenNatuerlicherPerson := none }).dsgvoArt17Anspruch = .offen ∧
    (pruefeDatenschutzLoeschungCbam
      { basisPruefer with zweckNichtMehrNotwendigArt17Abs1a := none }).dsgvoArt17Anspruch = .offen ∧
    (pruefeDatenschutzLoeschungCbam basisPruefer).dsgvoArt17Anspruch = .ja ∧
    (pruefeDatenschutzLoeschungCbam
      { basisPruefer with fuerErklaerungsUeberpruefungErforderlich := some true }).dsgvoArt17Anspruch = .nein ∧
    (pruefeDatenschutzLoeschungCbam basisBetreiberKomm).regime = .eudprArt19Kommission ∧
    (pruefeDatenschutzLoeschungCbam basisBetreiberKomm).dsgvoArt17Anspruch = .nein ∧
    (pruefeDatenschutzLoeschungCbam basisBetreiberKomm).eudprArt19KommissionAnspruch = .ja ∧
    (pruefeDatenschutzLoeschungCbam
      { basisBetreiberKomm with zweckNichtMehrNotwendigArt17Abs1a := none }).eudprArt19KommissionAnspruch = .offen := by
  decide

/-- **Live-Beweis Brücke 5 (CBAM × Hinweisgeber-RL — Anhang-I-Schutzlücke `L`/`W2`/`B2` für
    CBAM-Kernpflichten, enge Reichweite des Art. 2 Abs. 1 Buchst. b, Ex-ante-Schutz Art. 6 Abs. 1,
    Offenlegungs-Default `.offen` und Rollentrennung Art. 4 Abs. 4):**
    * **Schutzlücke für CBAM-Kernpflichten:** Da `VO (EU) 2023/956` im Anhang der RL (EU) 2019/1937
      fehlt und CELLAR 2025/2026 keinen Änderungsbeschluss zu Eigenmittelbeschluss `2020/2053`
      enthält (Art. 20 Abs. 5a betrifft nur Plattformgebühren), ist ein isolierter CBAM-Verstoß
      objektiv ohne nationale Ausdehnung (Art. 2 Abs. 2) **nicht** erfasst (`.nein`; bei unbekannter
      nationaler Rechtslage `.offen`)!
    * **Konkreter Haushaltsbezug (Art. 2 Abs. 1 Buchst. b):** Nur bei konkreter Betroffenheit
      finanzieller Interessen der Union (z. B. Plattformgebühren Art. 20 Abs. 5a oder begleitender
      Zoll- oder Eigenmittelbetrug) ist Art. 2 Abs. 1 Buchst. b eröffnet (`.ja`); bei strafbarer
      Informationsbeschaffung entfällt Art. 21 Abs. 3 (`.nein`), während Art. 21 Abs. 2 & 7 bleibt (`.ja`).
    * **Offenlegung Art. 15 mit ehrlichem Default:** Ohne bestätigte Wegvoraussetzungen
      (`wegVoraussetzungenErfuellt := .offen`) ergibt selbst eine gutgläubige Offenlegung ehrlich
      `.offen` (niemals stilles `.ja`!).
    * **Ex-ante-Schutz & Rollentrennung:** Gutgläubige Meldung (Art. 6 Abs. 1 Buchst. a) schützt
      primär (`.ja`) auch bei objektiv isoliertem CBAM-Verstoß; ein Mittler (Art. 4 Abs. 4) erhält
      keinen Primärschutz (`.nein`), sondern abgeleiteten Kapitel-VI-Schutz (`true`). -/
theorem bruecke5_cbam_hinweisgeber_live :
    let arbeitnehmerFinanz : MeldeSchutzLageCbam :=
      { verstossArt := .finanzielleInteressenUnionArt325
        rolleMeldendePerson := .arbeitnehmerArt45AEUV
        informationenImBeruflichenKontext := some true
        exAnteHinreichenderGrundWahrheit := some true
        exAnteHinreichenderGrundAnwendungsbereich := some true
        meldeweg := .externArt10
        wegVoraussetzungenErfuellt := .ja
        keineArt3Abs2Abs3Sperre := .ja
        hinreichenderGrundNotwendigkeitArt21 := some true
        beschaffungEigenstaendigeStraftatArt21Abs3 := some false }
    let pFinanz := pruefeMeldeSchutzCbam arbeitnehmerFinanz
    let pStraftatBeschaffung := pruefeMeldeSchutzCbam
      { arbeitnehmerFinanz with beschaffungEigenstaendigeStraftatArt21Abs3 := some true }
    let pIsoliertOffen := pruefeMeldeSchutzCbam
      { arbeitnehmerFinanz with
        verstossArt := .isolierterCbamVerstossOhneArt2Abs1Anknuepfung
        nationaleAusdehnungArt2Abs2 := none }
    let pGutglaeubigIsoliert := pruefeMeldeSchutzCbam
      { arbeitnehmerFinanz with
        verstossArt := .isolierterCbamVerstossOhneArt2Abs1Anknuepfung
        nationaleAusdehnungArt2Abs2 := some false }
    let pOffenlegungDefault := pruefeMeldeSchutzCbam
      { verstossArt := .finanzielleInteressenUnionArt325
        rolleMeldendePerson := .arbeitnehmerArt45AEUV
        informationenImBeruflichenKontext := some true
        exAnteHinreichenderGrundWahrheit := some true
        exAnteHinreichenderGrundAnwendungsbereich := some true
        meldeweg := .offenlegungArt15 }
    let pMittler := pruefeMeldeSchutzCbam
      { arbeitnehmerFinanz with rolleMeldendePerson := .mittler }
    pFinanz.objektivInAnwendungsbereichArt2 = .ja ∧
    pFinanz.exAntePrimaerSchutzArt6Abs1 = .ja ∧
    pFinanz.haftungsausschlussMeldungArt21Abs2Und7 = .ja ∧
    pFinanz.haftungsausschlussBeschaffungArt21Abs3 = .ja ∧
    pStraftatBeschaffung.haftungsausschlussMeldungArt21Abs2Und7 = .ja ∧
    pStraftatBeschaffung.haftungsausschlussBeschaffungArt21Abs3 = .nein ∧
    pIsoliertOffen.objektivInAnwendungsbereichArt2 = .offen ∧
    pGutglaeubigIsoliert.objektivInAnwendungsbereichArt2 = .nein ∧
    pGutglaeubigIsoliert.exAntePrimaerSchutzArt6Abs1 = .ja ∧
    pOffenlegungDefault.exAntePrimaerSchutzArt6Abs1 = .offen ∧
    pMittler.istPrimaererHinweisgeberArt4 = false ∧
    pMittler.istAbgeleiteterSchutzArt4Abs4 = true ∧
    pMittler.exAntePrimaerSchutzArt6Abs1 = .nein := by
  decide

/-- **Gesamt-Stichtagssynopse über alle 6 verknüpften Rechtsakte (`2023`–`2029`):**
    Beweist formal die streng geordnete zeitliche Abfolge der Kern-Meilensteine von CBAM, ESPR,
    EUDR, Batterien-VO, Zwangsarbeits-VO und CSDDD-Omnibus-I. -/
theorem gesamt_stichtagssynopse_cbam_und_nachbarakte :
    stichtagUebergangBeginn < EuLawLean.ESPR.stichtagInkrafttreten ∧
    EuLawLean.ESPR.stichtagInkrafttreten < stichtagOmnibusIInkrafttreten ∧
    stichtagOmnibusIInkrafttreten < stichtagRegelphaseBeginn ∧
    stichtagRegelphaseBeginn < EuLawLean.ESPR.stichtagDppRegister ∧
    EuLawLean.ESPR.stichtagDppRegister < EuLawLean.EUDR.stichtagGeltungAllgemein ∧
    EuLawLean.EUDR.stichtagGeltungAllgemein < stichtagZertifikatsVerkaufStart ∧
    stichtagZertifikatsVerkaufStart < EuLawLean.Batterien.stichtagBatteriepass ∧
    EuLawLean.Batterien.stichtagBatteriepass < stichtagErsteErklaerungUndAbgabe ∧
    stichtagErsteErklaerungUndAbgabe < stichtagErsteLoeschung2026 ∧
    stichtagErsteLoeschung2026 < EuLawLean.Zwangsarbeit.stichtagAllgemeineGeltung ∧
    EuLawLean.Zwangsarbeit.stichtagAllgemeineGeltung <
      EuLawLean.CSDDD.anwendungsbeginnAllgemeinArt37 .omnibusI2026 .welle1Supergross := by
  decide

end EuLawLean.CBAM
