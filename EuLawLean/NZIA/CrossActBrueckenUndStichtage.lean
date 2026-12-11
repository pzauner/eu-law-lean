import EuLawLean.NZIA.GeltungBenchmarksUndStrategischeProjekte
import EuLawLean.NZIA.Co2SpeicherungVergabeAuktionenUndReallabore
import EuLawLean.Batterien.GeltungNachhaltigkeitUndKennzeichnung
import EuLawLean.Batterien.SorgfaltspflichtenUndAltbatterien
import EuLawLean.CBAM.GeltungSchwellenUndAnmelder
import EuLawLean.ESPR.GeltungOekodesignUndProduktpass
import EuLawLean.ESPR.MarktueberwachungUndCrossActBruecken
import EuLawLean.CSDDD.GeltungSchwellenUndOmnibusUebergang
import EuLawLean.CER.GeltungSektorenUndEinstufung
import EuLawLean.NIS2.GeltungUndEinrichtungen
import EuLawLean.Hinweisgeber.GeltungUndAnwendungsbereich
import EuLawLean.Hinweisgeber.SchutzUndCrossActBruecken
import EuLawLean.DSGVO.Betroffenenrechte

/-!
# Netto-Null-Industrie-Verordnung — NZIA (VO (EU) 2024/1735): Fünf Live-Cross-Act-Brücken und Gesamt-Stichtagssynopse

Rechtsakte und Fassungen:
* **Verordnung (EU) 2024/1735 (NZIA)**, konsolidierte Fassung vom 17. 8. 2025 (`02024R1735-20250817`),
  Amtsblatt-Erstfassung (`32024R1735`) sowie `DelVO (EU) 2025/1477`, `DVO (EU) 2025/1176`,
  `DVO (EU) 2025/1178` und `DVO (EU) 2026/718`.
* **Verordnung (EU) 2023/1542 (Batterien-VO)** (`02023R1542-20260813`, `EuLawLean.Batterien.*`).
* **Verordnung (EU) 2023/956 (CBAM-VO)** i. d. F. Omnibus-I `VO (EU) 2025/2083` (`EuLawLean.CBAM.*`).
* **Verordnung (EU) 2024/1781 (ESPR)** (`02024R1781-20240628`, `EuLawLean.ESPR.*`).
* **Richtlinie (EU) 2024/1760 (CSDDD)** i. d. F. Omnibus-I `RL (EU) 2026/470` (`EuLawLean.CSDDD.*`).
* **Richtlinie (EU) 2022/2557 (CER-RL)** (`EuLawLean.CER.*`) & **Richtlinie (EU) 2022/2555 (NIS-2-RL)** (`EuLawLean.NIS2.*`).
* **Richtlinie (EU) 2019/1937 (Hinweisgeber-RL)** (`02019L1937-20241230`, `EuLawLean.Hinweisgeber.*`).
* **Verordnung (EU) 2016/679 (DSGVO)** (`02016R0679-20160504`, `EuLawLean.DSGVO.Betroffenenrechte`)
  sowie Abgrenzung zur **EUDPR (`VO (EU) 2018/1725`)** bei Kommissionsregistern.

Modellierte fünf Live-Cross-Act-Brücken (mit direkten Funktionsaufrufen in alle Nachbarpakete
und strenger Kleene-Informationsmonotonie):
1. **Brücke 1 — NZIA × Batterien-VO (`EuLawLean.Batterien.*`):**
   * Live-Aufruf von `Batterien.co2ErklaerungPflichtArt7Abs1` und `Batterien.batteriepassPflichtArt77Abs1`.
   * Exakte Abgrenzung über **NZIA Anhang Fußnote (2)** (eingefügt durch `DelVO (EU) 2025/1463`):
     Erfasst als Endprodukt „Batterien“ ausschließlich `Art. 3 Nr. 13, 14 und 15 VO (EU) 2023/1542`
     (Industriebatterien, Elektrofahrzeugbatterien, stationäre Batterie-Energiespeichersysteme) —
     **nicht** jedoch **LV-Batterien (`Art. 3 Nr. 11`)**, obwohl LV-Batterien unter der
     Batterien-VO ebenfalls CO2-Fußabdruckerklärung (`Art. 7`) und Batteriepass (`Art. 77`)
     auslösen. Zugleich schließt `DVO (EU) 2026/718` ErwG 7 Batterien im Hinblick auf
     `Art. 85 Abs. 3` Batterien-VO ausdrücklich vom Anwendungsbereich der `DVO (EU) 2026/718` aus
     (Ausschluss, kein allgemeiner Normvorrang).
2. **Brücke 2 — NZIA × CBAM-VO (`EuLawLean.CBAM.*`):**
   * Live-Aufruf von `CBAM.imGrundAnwendungsbereichArt2`, `CBAM.faelltUnterMassenSchwelleArt2a`
     und `CBAM.istDeMinimisBefreit`.
   * Gegenüberstellung von NZIA `Art. 2 Abs. 3` (Dekarbonisierungsprojekte energieintensiver
     Industrien wie Stahl, Aluminium, Zement, Düngemittel: Genehmigungsbeschleunigung und
     strategischer Status `.ja`, aber ausgenommen von `Art. 5, 25, 26, 28`!) sowie
     Wasserstofftechnologien (`Art. 4 Abs. 1 Buchst. e`) mit dem CBAM-Omnibus-I-Schwellenregime
     (`50 t` für Stahl/Aluminium/Zement/Düngemittel vs. `0 t` für Wasserstoff und Strom!).
3. **Brücke 3 — NZIA × ESPR (`EuLawLean.ESPR.*`):**
   * Live-Aufruf von `ESPR.esprAnwendbarArt1`, `ESPR.dppGrundkonform` und
     `ESPR.kommissionAltErlassBefugnisArt79Abs1a`.
   * Exakte Gegenüberstellung des **öffentlichen Beschaffungsrechts**: `NZIA Art. 25 Abs. 1`
     erfasst **alle drei** Vergaberichtlinien (`RL 2014/23/EU` Konzessionen, `2014/24/EU`,
     `2014/25/EU`) und setzt per `DVO (EU) 2026/718` ab `30. 6. 2026` nur Windkraft-Rotorblätter
     (`≥ 70 %`) um, während **ESPR Art. 65 Abs. 1** nur `RL 2014/24/EU` und `2014/25/EU` erfasst
     (**ohne Konzessionsrichtlinie `RL 2014/23/EU`!**), dafür aber Zuschlagskriterien (`15–30 %`)
     und die beiden höchsten Leistungsklassen nach Art. 4 ESPR vorsieht (auf die `DVO (EU) 2025/1176`
     Art. 3 Buchst. g & Art. 9 bei NZIA-Auktionen ausdrücklich verweisen!).
4. **Brücke 4 — NZIA × CSDDD (`EuLawLean.CSDDD.*`) & CER/NIS-2 (`EuLawLean.CER.*`, `EuLawLean.NIS2.*`):**
   * Live-Aufruf von `art26KriterienVerbindlich`, `CSDDD.faelltInGeltungsbereichArt2`,
     `CER.kannAlsKritischeEinrichtungErmitteltWerdenArt6` und `NIS2.klassifiziereEinrichtung`.
   * **Kernelemente der Sorgfaltspflicht als Vorqualifikationskriterium (`DVO (EU) 2025/1176`
     Art. 4 Abs. 1, 3–4 × CSDDD Omnibus-I):** Ein mittelständischer Windpark- oder Solar-Bieter
     (`2 000` Beschäftigte, `600 Mio. EUR` Umsatz) wird durch CSDDD Omnibus-I (`RL (EU) 2026/470`)
     von der CSDDD freigestellt (`.nein`), muss aber bei einer in das mitgliedstaatliche
     Pflichtvolumen (`Art. 26 Abs. 7`) einbezogenen NZIA-Auktion ab **`30. 12. 2025`** die
     Kernelemente der Sorgfaltspflicht nach `Art. 5 Abs. 1 Buchst. a–g CSDDD` als
     Vorqualifikationskriterium erfüllen — kraft dynamischer CSRD-Verweisung in `DVO (EU) 2025/1176`
     Art. 4 Abs. 1 auf `RL 2013/34/EU` Art. 19a/29a (*„und deren späteren Änderungen“*). Für
     Nicht-CSRD-Bieter, natürliche Personen und EE-Gemeinschaften greift bei Projekten `> 10 MW`
     die Berichtspflicht nach `Art. 4 Abs. 3` oder (bei Ausübung der behördlichen Befugnis nach
     `Art. 4 Abs. 4`: *„können die Absätze 1 und 2 … anwenden“*) die volle Pflicht nach Abs. 1–2!
   * **Kritische Energie-, Wasserstoff- und Netz-Infrastrukturen (`CER` & `NIS-2`):** Live-Verknüpfung
     strategischer NZIA-Energie- und Wasserstoffinfrastrukturprojekte mit CER Art. 6 und NIS-2 Art. 3
     (CER-kritische Einrichtung → zwingend `.wesentlich` unter NIS-2; zudem bindet `DVO (EU) 2025/1176`
     Art. 5 Buchst. a Bieter an Maßnahmen nach `Art. 21 Abs. 2 NIS-2`).
5. **Brücke 5 — NZIA × Hinweisgeber-RL (`EuLawLean.Hinweisgeber.*`) & DSGVO (`EuLawLean.DSGVO.*`):**
   * Textgeprüfte **Anhang-I-Lücke (`02019L1937-20241230`)**: Weder die **NZIA (`VO (EU) 2024/1735`)**
     noch die **CCS-Richtlinie (`RL 2009/31/EG`)** stehen im Anhang der Hinweisgeber-RL!
   * Differenzierte objektive `Art. 2 Abs. 1`-Prüfung:
     - **Anhang Teil I.A (`LesartHinweisgeberNziaArt25`):** Ob materielle Vergabeanforderungen nach
       `Art. 25 NZIA` über die in Anhang Teil I.A genannten Verfahrensregeln der `RL 2014/23–25/EU`
       miterfasst werden, ist Auslegungsfrage und wird über beide Lesarten (`weiteLesartInklNziaArt25`
       vs. `strengeLesartNurVerfahrensregelnRL2014`) modelliert.
     - **Anhang Teil I.E / I.F / I.J:** Begleitende Verstöße gegen UVP (`RL 2011/92/EU`, einschl.
       Anhang I Nr. 23–24 für CO2-Pipelines und -Speicherstätten), EU-EHS (`RL 2003/87/EG` Anhang I,
       mit Teilabdeckung von CCS-Tätigkeiten), Umweltstrafrecht (`RL 2008/99/EG`), kerntechnische
       Sicherheit (`RL 2009/71/Euratom`) oder DSGVO/NIS-2.
     - **Art. 2 Abs. 1 Buchst. b / c:** Betrug zulasten von EU-Mitteln (Innovationsfonds,
       Kohäsion, ARF) oder Beihilfenrechtsverstöße (`Art. 107–108 AEUV` bei Auktionen/Förderprogrammen).
     - **Nicht erfasst nach Art. 2 Abs. 1 (ohne nationale Ausdehnung nach Art. 2 Abs. 2):** Isolierte
       Verstöße gegen `Art. 23 NZIA` (CO2-Injektionspflichten/Fortschrittsberichte außerhalb von
       EHS/UVP), `Art. 26 NZIA` (EE-Auktionen sind per `Art. 3 Nr. 27 NZIA` ausdrücklich von
       `RL 2014/23–25/EU` ausgenommen!), `Art. 13–14` (unrichtige Angaben im Anerkennungsantrag)
       oder `Art. 33` (Reallabore)!
   * Strikte Trennung von objektivem Anwendungsbereich (`Art. 2`), vollem ex-ante-Primärschutz
     (`Art. 6 Abs. 1 Buchst. a` auf Wahrheit **und** Anwendungsbereich, auch bei späterem
     Herausfallen aus Art. 2!), Rollentrennung (`Art. 4 Abs. 1–3` vs. abgeleiteter Kapitel-VI-Schutz
     nach `Art. 4 Abs. 4` für Mittler/verbundene juristische Personen) und Haftungsausschlüssen
     (`Art. 21 Abs. 2 & 7` vs. `Abs. 3`).
   * **DSGVO Art. 17 vs. EUDPR Art. 19 (`VO (EU) 2018/1725`)**: Live-Aufruf von
     `DSGVO.art17LoeschungAnspruch` für nationale Behörden (`Art. 6` zentrale Kontaktstellen,
     `Art. 33` Reallabor-Aufsicht, `Art. 42` Überwachung) mit expliziter Prüfung des Personenbezugs
     natürlicher Personen, Aufbewahrungs- und Aufgabensperre (`Art. 17 Abs. 3 Buchst. b`) sowie
     Rechtsansprüchen (`Art. 17 Abs. 3 Buchst. e`, Standard `none`), abgegrenzt von Registern und
     Berichten der **Europäischen Kommission** (`Art. 14 Abs. 9`, `Art. 23 Abs. 6` → `EUDPR Art. 19`).

Nicht modelliert:
* Mitgliedstaatliche Ausdehnungen der Hinweisgeber-RL nach Art. 2 Abs. 2 RL (EU) 2019/1937 (über
  den expliziten `Option Bool`-Parameter `nationaleAusdehnungArt2Abs2` abgebildet).
* Künftige delegierte ESPR-Produktgruppenrechtsakte nach Art. 4 ESPR und Durchführungsrechtsakte
  nach Art. 65 ESPR (über explizite `Option Bool`-Parameter offengehalten).
-/

namespace EuLawLean.NZIA

open EuLawLean

/-! ## Wörtliche Brücken-Zitate (`02024R1735-20250817`, `32024R1735`, `32025R1176`, `32026R0718`, `02023R1542-20260813`, `02024R1781-20240628`, `02016R0679-20160504`, `02019L1937-20241230`) -/

def zitat_nzia_anhang_fn2_batterien : Zitat := zitat "02024R1735-20250817" "Anhang"
  "Batterien im Sinne des Artikels 3 Nummern 13, 14 und 15 der Verordnung (EU) 2023/1542 des \
  Europäischen Parlaments und des Rates vom 12. Juli 2023 über Batterien und Altbatterien."

def zitat_dvo718_erwg7_batterien : Zitat := zitat "32026R0718" "ErwG 7"
  "Ebenso werden gemäß Artikel 85 Absatz 3 der Verordnung (EU) 2023/1542 des Europäischen \
  Parlaments und des Rates (8) Zuschlagskriterien im Zusammenhang mit der ökologischen \
  Nachhaltigkeit bei der Vergabe öffentlicher Aufträge für Batterien oder Produkte, die Batterien \
  enthalten, festgelegt. Daher sollte die vorliegende Verordnung nicht für Batterien gelten."

def zitat_espr_art65_1_vergabe : Zitat := zitat "02024R1781-20240628" "Art. 65 Abs. 1"
  "Öffentliche Auftraggeber und Auftraggeber vergeben im Einklang mit der Richtlinie 2014/24/EU \
  bzw. der Richtlinie 2014/25/EU öffentliche Aufträge gemäß den Mindestanforderungen nach Absatz 2 \
  des vorliegenden Artikels"

def zitat_dvo1176_art3_g_espr : Zitat := zitat "32025R1176" "Art. 3 Buchst. g"
  "sofern in delegierten Rechtsakten gemäß Artikel 4 der Verordnung (EU) 2024/1781 \
  Leistungsklassen in Bezug auf Netto-Null-Technologien festgelegt sind, beruhen die einschlägigen \
  Kriterien der Auktion für den Einsatz solcher Netto-Null-Technologien auf diesen Leistungsklassen."

def zitat_dvo1176_art4_1_csddd : Zitat := zitat "32025R1176" "Art. 4 Abs. 1"
  "Maßnahmen zu ergreifen, um bei ihren Geschäftstätigkeiten im Zusammenhang mit der Auktion die \
  Kernelemente der Sorgfaltspflicht gemäß Artikel 5 Absatz 1 Buchstaben a bis g der Richtlinie \
  (EU) 2024/1760 über die Sorgfaltspflichten von Unternehmen im Hinblick auf Nachhaltigkeit zu \
  erfüllen."

def zitat_dvo1176_art4_3_bericht : Zitat := zitat "32025R1176" "Art. 4 Abs. 3"
  "die ein Angebot für Projekte mit einer Kapazität von mehr als 10 MW einreichen, vor, dass sie \
  im Rahmen ihrer Geschäftstätigkeiten im Zusammenhang mit der Auktion über die Kernelemente der \
  Sorgfaltspflicht gemäß Anhang I Nummer 61 Buchstaben c und d der Delegierten Verordnung (EU) \
  2023/2772 oder gegebenenfalls unter Verwendung von freiwillig anwendbaren Standards für die \
  Nachhaltigkeitsberichterstattung, die auf Unionsebene empfohlen werden, Bericht erstatten."

def zitat_dvo1176_art4_4_option : Zitat := zitat "32025R1176" "Art. 4 Abs. 4"
  "Die zuständigen Behörden können die Absätze 1 und 2 auf natürliche Personen, Unternehmen, die \
  nicht in den Anwendungsbereich der Richtlinie 2013/34/EU im Sinne ihrer Artikel 19a und 29a und \
  deren späteren Änderungen fallen, und Erneuerbare-Energie-Gemeinschaften, die ein Gebot für \
  Projekte mit einer Kapazität von mehr als 10 MW abgeben, anwenden. Wenden sie diese Absätze auf \
  diese Bieter an, so findet Absatz 3 keine Anwendung."

def zitat_dvo1176_art5_a_nis2 : Zitat := zitat "32025R1176" "Art. 5 Buchst. a"
  "gegebenenfalls einschließlich der in Artikel 21 Absatz 2 der Richtlinie (EU) 2022/2555 \
  aufgeführten Maßnahmen;"

def zitat_nzia_art3_27_auktion_ausschluss : Zitat := zitat "02024R1735-20250817" "Art. 3 Nr. 27"
  "einen Mechanismus für wettbewerbliche Vergabeverfahren zur Förderung der Erzeugung oder des \
  Verbrauchs von Energie aus erneuerbaren Quellen, der nicht unter die Richtlinie 2009/81/EG"

def zitat_nzia_art14_9_register : Zitat := zitat "02024R1735-20250817" "Art. 14 Abs. 9"
  "Die Kommission erstellt und führt ein öffentlich zugängliches Register der strategischen \
  Projekte für Netto-Null-Technologien."

def zitat_nzia_art23_6_berichte : Zitat := zitat "02024R1735-20250817" "Art. 23 Abs. 6"
  "Die in Absatz 1 genannten Einrichtungen legen bis zum 30. Juni 2026 und danach jedes Jahr der \
  Kommission einen Bericht vor, in dem sie ihre Fortschritte bei der Erbringung ihres Beitrags \
  darlegen. Die Kommission veröffentlicht diese Berichte."

def zitat_hinweisgeber_anhang_a_vergabe : Zitat := zitat "02019L1937-20241230" "Anhang Teil I.A"
  "Richtlinie 2014/24/EU des Europäischen Parlaments und des Rates vom 26. Februar 2014 über die \
  öffentliche Auftragsvergabe und zur Aufhebung der Richtlinie 2004/18/EG"

def zitat_hinweisgeber_anhang_e_uvp : Zitat := zitat "02019L1937-20241230" "Anhang Teil I.E"
  "Richtlinie 2011/92/EU des Europäischen Parlaments und des Rates vom 13. Dezember 2011 über die \
  Umweltverträglichkeitsprüfung bei bestimmten öffentlichen und privaten Projekten"

def zitat_dsgvo_art17_3_b_nzia : Zitat := zitat "02016R0679-20160504" "Art. 17 Abs. 3 Buchst. b"
  "zur Erfüllung einer rechtlichen Verpflichtung, die die Verarbeitung nach dem Recht der Union \
  oder der Mitgliedstaaten, dem der Verantwortliche unterliegt, erfordert, oder zur Wahrnehmung \
  einer Aufgabe, die im öffentlichen Interesse liegt oder in Ausübung öffentlicher Gewalt erfolgt, \
  die dem Verantwortlichen übertragen wurde;"

/-! ## Brücke 1 — NZIA × Batterien-VO (`EuLawLean.Batterien.*`) -/

/-- **NZIA Anhang Fußnote (2) (i. d. F. `DelVO (EU) 2025/1463`):** Erfasst als Endprodukt
    „Batterien“ ausschließlich `Art. 3 Nr. 13` (Industriebatterien), `Nr. 14` (EV-Batterien) und
    `Nr. 15` (stationäre Batterie-Energiespeichersysteme als Teilmenge der Industriebatterien) —
    **nicht** aber Geräte-, LV- oder Starterbatterien! -/
def inNziaAnhangFn2Batterie : EuLawLean.Batterien.BatterieKategorie → Bool
  | .industrieBatterie | .elektrofahrzeugBatterie => true
  | .geraeteBatterie | .lvBatterie | .starterBatterie => false

structure NziaBatterienProfil where
  nziaAnwendbar : Ergebnis
  inNziaAnhangEndproduktBatterie : Bool
  batterienCo2ErklaerungArt7 : Ergebnis
  batterienPassArt77 : Bool
  /-- `DVO (EU) 2026/718` ErwG 7 (live über `art25UmweltMindestanforderungVerbindlich` berechnet):
      Batterien sind mit Blick auf `Art. 85 Abs. 3` Batterien-VO vom Anwendungsbereich der
      `DVO (EU) 2026/718` **ausgeschlossen** (`.nein`; kein allgemeiner Normvorrang). -/
  dvo718NachhaltigkeitsAnforderungFuerBatterien : Ergebnis
deriving DecidableEq, Repr

/-- **Live-Brücke 1 (NZIA × Batterien-VO):** Ruft live `nziaAnwendbarArt2`,
    `art25UmweltMindestanforderungVerbindlich`, `Batterien.co2ErklaerungPflichtArt7Abs1` und
    `Batterien.batteriepassPflichtArt77Abs1` auf. -/
def pruefeNziaBatterienBruecke
    (battLage : EuLawLean.Batterien.Co2SachverhaltArt7)
    (speziellFuerKerntechnischeSicherheit : Bool := false) : NziaBatterienProfil :=
  let nzia :=
    nziaAnwendbarArt2
      { datum := battLage.datum
        gegenstand := .nettoNullTechnologie .batterienUndEnergiespeicher
        bereich := .allgemeinGenehmigungUndStrategisch }
  let inFn2 := inNziaAnhangFn2Batterie battLage.kategorie
  let co2 := EuLawLean.Batterien.co2ErklaerungPflichtArt7Abs1 battLage
  let pass :=
    EuLawLean.Batterien.batteriepassPflichtArt77Abs1
      battLage.datum battLage.kategorie battLage.kapazitaetWh speziellFuerKerntechnischeSicherheit
  let dvo718Batt :=
    art25UmweltMindestanforderungVerbindlich .kumulativZbsUnd25Mio
      { datum := battLage.datum
        richtlinie := .klassisch2014_24
        technologie := .batterienUndEnergiespeicher
        istZentraleBeschaffungsstelle := true
        auftragswertEur := 30_000_000
        ausnahmeBeschlossenArt25Abs9 := some false }
  { nziaAnwendbar := nzia
    inNziaAnhangEndproduktBatterie := inFn2
    batterienCo2ErklaerungArt7 := co2
    batterienPassArt77 := pass
    dvo718NachhaltigkeitsAnforderungFuerBatterien := dvo718Batt }

/-! ## Brücke 2 — NZIA × CBAM-VO (`EuLawLean.CBAM.*`) -/

structure NziaCbamProfil where
  nziaGenehmigungAnwendbar : Ergebnis
  nziaMarktzugangArt5_25_26_28Anwendbar : Ergebnis
  cbamGrundAnwendbar : Ergebnis
  cbamFaelltUnter50tSchwelle : Bool
  cbamDeMinimisBefreitOmnibusI : Ergebnis
deriving DecidableEq, Repr

/-- **Live-Brücke 2 (NZIA × CBAM-VO):** Ruft live `nziaAnwendbarArt2`,
    `CBAM.imGrundAnwendungsbereichArt2`, `CBAM.faelltUnterMassenSchwelleArt2a` und
    `CBAM.istDeMinimisBefreit` auf und stellt energieintensive Dekarbonisierungsprojekte
    (`Art. 2 Abs. 3 NZIA`: Genehmigung `.ja`, Art. 5/25/26/28 `.nein`) sowie Wasserstoff
    (`Art. 4 Abs. 1 Buchst. e NZIA`) dem CBAM-Schwellenregime (`50 t` vs. `0 t`) gegenüber. -/
def pruefeNziaCbamBruecke
    (nziaGegenstand : GegenstandArt2)
    (inLieferketteMitErheblicherSenkung : Option Bool)
    (cbamGrund : EuLawLean.CBAM.GrundGeltungsLageArt2)
    (cbamMengen : EuLawLean.CBAM.DeMinimisLage) : NziaCbamProfil :=
  let nziaGen :=
    nziaAnwendbarArt2
      { datum := cbamGrund.datum
        gegenstand := nziaGegenstand
        bereich := .allgemeinGenehmigungUndStrategisch
        inLieferketteMitErheblicherSenkung := inLieferketteMitErheblicherSenkung }
  let nziaMarkt :=
    nziaAnwendbarArt2
      { datum := cbamGrund.datum
        gegenstand := nziaGegenstand
        bereich := .richtwerteUndMarktzugangArt5_25_26_28
        inLieferketteMitErheblicherSenkung := inLieferketteMitErheblicherSenkung }
  let cbamG := EuLawLean.CBAM.imGrundAnwendungsbereichArt2 cbamGrund
  let hat50t := EuLawLean.CBAM.faelltUnterMassenSchwelleArt2a cbamMengen.kategorie
  let befreit := EuLawLean.CBAM.istDeMinimisBefreit .omnibusI2025_50Tonnen cbamMengen
  { nziaGenehmigungAnwendbar := nziaGen
    nziaMarktzugangArt5_25_26_28Anwendbar := nziaMarkt
    cbamGrundAnwendbar := cbamG
    cbamFaelltUnter50tSchwelle := hat50t
    cbamDeMinimisBefreitOmnibusI := befreit }

/-! ## Brücke 3 — NZIA × ESPR (`EuLawLean.ESPR.*`) -/

/-- **Normbefund Vergaberechts-Asymmetrie (`NZIA Art. 25 Abs. 1` vs. `ESPR Art. 65 Abs. 1`):**
    `ESPR Art. 65 Abs. 1` gilt nur für `RL 2014/24/EU` und `RL 2014/25/EU` — **ohne** die
    Konzessionsrichtlinie `RL 2014/23/EU`, die hingegen von `NZIA Art. 25 Abs. 1` erfasst wird! -/
def vergabeRichtlinieVonEsprArt65Erfasst : VergabeRichtlinieArt25 → Bool
  | .klassisch2014_24 | .sektoren2014_25 => true
  | .konzessionen2014_23 | .ausserhalbVergabeRichtlinien => false

structure NziaEsprVergabeProfil where
  nziaArt25UmweltMindestVerbindlich : Ergebnis
  nziaArt25ResilienzPflicht : Ergebnis
  esprAnwendbarArt1 : Ergebnis
  esprDppGrundkonform : Ergebnis
  esprArt65RichtlinieErfasst : Bool
  esprAltErlassBefugnisPvAktivArt79 : Bool
deriving DecidableEq, Repr

/-- **Live-Brücke 3 (NZIA × ESPR):** Ruft live `art25UmweltMindestanforderungVerbindlich`,
    `art25ResilienzPflichtAbs7`, `ESPR.esprAnwendbarArt1`, `ESPR.dppGrundkonform` und
    `ESPR.kommissionAltErlassBefugnisArt79Abs1a` auf. -/
def pruefeNziaEsprBruecke
    (vergabe : VergabeLageArt25)
    (esprGeltung : EuLawLean.ESPR.GeltungsLageArt1)
    (esprDpp : EuLawLean.ESPR.DppKonformitaetsLage)
    (altErlassKategorie : EuLawLean.ESPR.AltErlassBefugnisKategorieArt79a) : NziaEsprVergabeProfil :=
  { nziaArt25UmweltMindestVerbindlich :=
      art25UmweltMindestanforderungVerbindlich .kumulativZbsUnd25Mio vergabe
    nziaArt25ResilienzPflicht := art25ResilienzPflichtAbs7 vergabe
    esprAnwendbarArt1 := EuLawLean.ESPR.esprAnwendbarArt1 esprGeltung
    esprDppGrundkonform := EuLawLean.ESPR.dppGrundkonform esprDpp
    esprArt65RichtlinieErfasst := vergabeRichtlinieVonEsprArt65Erfasst vergabe.richtlinie
    esprAltErlassBefugnisPvAktivArt79 :=
      EuLawLean.ESPR.kommissionAltErlassBefugnisArt79Abs1a vergabe.datum altErlassKategorie }

/-! ## Brücke 4 — NZIA × CSDDD (`EuLawLean.CSDDD.*`) & CER/NIS-2 (`EuLawLean.CER.*`, `EuLawLean.NIS2.*`) -/

structure NziaCsdddCerNis2Profil where
  /-- Gilt die CSDDD i. d. F. Omnibus-I `RL (EU) 2026/470` (`> 5 000` Besch., `> 1,5 Mrd. EUR`)? -/
  csdddOmnibusIErfasst : Ergebnis
  /-- `DVO (EU) 2025/1176` Art. 4 Abs. 1 & Abs. 4 (i. V. m. `art26KriterienVerbindlich` /
      `Art. 26 Abs. 7` Pflichtvolumen): Muss der Bieter bei der NZIA-Auktion ab `30. 12. 2025` die
      Kernelemente der Sorgfaltspflicht nach `Art. 5 Abs. 1 Buchst. a–g CSDDD` als
      Vorqualifikationskriterium erfüllen (kraft dynamischer CSRD-Verweisung `und deren späteren
      Änderungen` oder kraft mitgliedstaatlicher Ausübung der `> 10 MW`-Option nach Art. 4 Abs. 4)? -/
  nziaAuktionSorgfaltspflichtDvo1176 : Ergebnis
  /-- `DVO (EU) 2025/1176` Art. 4 Abs. 3 & Abs. 4 Satz 2: Greift für Nicht-CSRD-Bieter, natürliche
      Personen oder EE-Gemeinschaften bei Projekten `> 10 MW` die vereinfachte Berichtspflicht über
      die Sorgfaltspflicht-Kernelemente (ESRS 2 / freiwillige EU-Standards), sofern die Behörde
      nicht Abs. 1–2 nach Art. 4 Abs. 4 anwendet? -/
  nziaAuktionBerichtspflichtDvo1176Art4Abs3 : Ergebnis
  /-- Kann der Betreiber nach `CER-RL Art. 6` als kritische Einrichtung ermittelt werden? -/
  cerErmittelbarArt6 : Ergebnis
  /-- Einstufung des Betreibers unter `NIS-2-RL Art. 2–3` (`klassifiziereEinrichtung`). -/
  nis2EinrichtungsArt : EuLawLean.NIS2.EinrichtungsArt
deriving DecidableEq, Repr

/-- **Live-Brücke 4 (NZIA × CSDDD & CER/NIS-2):** Ruft live `art26KriterienVerbindlich`,
    `CSDDD.faelltInGeltungsbereichArt2`, `CER.kannAlsKritischeEinrichtungErmitteltWerdenArt6` und
    `NIS2.klassifiziereEinrichtung` auf. Propagiert `Art. 26 Abs. 7` (`auktionImPflichtvolumenArt26Abs7`)
    sowie `DVO (EU) 2025/1176` Art. 4 Abs. 3 (`> 10 MW` Berichtspflicht) und Art. 4 Abs. 4
    (fakultative Anwendung von Abs. 1–2 durch die Behörde; ohne Angabe ehrlich `.offen`!). -/
def pruefeNziaCsdddCerNis2Bruecke
    (auktionsLage : AuktionsLageArt26)
    (bieterInCsrdArt19aOder29a : Option Bool)
    (istNatuerlichePersonOderEeGemeinschaft : Bool)
    (behoerdeWendetAbs1Und2NachArt4Abs4An : Option Bool := none)
    (csdddFall : EuLawLean.CSDDD.GeltungsFallArt2)
    (cerFall : EuLawLean.CER.EinstufungsSachverhaltArt6)
    (nis2Fall : EuLawLean.NIS2.GeltungsSachverhalt) : NziaCsdddCerNis2Profil :=
  let csddd := EuLawLean.CSDDD.faelltInGeltungsbereichArt2 .omnibusI2026 csdddFall
  let auktionPflicht := art26KriterienVerbindlich auktionsLage
  let istCsrdUnternehmen : Ergebnis :=
    if istNatuerlichePersonOderEeGemeinschaft then .nein
    else optionBoolZuErgebnis bieterInCsrdArt19aOder29a
  let ueber10Mw : Bool := auktionsLage.maxProjektgroesseMW > schwelleKleinprojektAuktionMW
  let nichtCsrdUeber10MwOption : Ergebnis :=
    if ueber10Mw then optionBoolZuErgebnis behoerdeWendetAbs1Und2NachArt4Abs4An else .nein
  let auktionSorgfalt : Ergebnis :=
    ergebnisUnd auktionPflicht (ergebnisOder istCsrdUnternehmen nichtCsrdUeber10MwOption)
  let auktionBerichtAbs3 : Ergebnis :=
    if !ueber10Mw then .nein
    else
      ergebnisUnd auktionPflicht
        (ergebnisUnd (ergebnisNicht istCsrdUnternehmen)
          (optionBoolNichtZuErgebnis behoerdeWendetAbs1Und2NachArt4Abs4An))
  let cer := EuLawLean.CER.kannAlsKritischeEinrichtungErmitteltWerdenArt6 cerFall
  let nis2 := EuLawLean.NIS2.klassifiziereEinrichtung nis2Fall
  { csdddOmnibusIErfasst := csddd
    nziaAuktionSorgfaltspflichtDvo1176 := auktionSorgfalt
    nziaAuktionBerichtspflichtDvo1176Art4Abs3 := auktionBerichtAbs3
    cerErmittelbarArt6 := cer
    nis2EinrichtungsArt := nis2 }

theorem pruefeNziaCsdddCerNis2Bruecke_monoton
    (a₁ a₂ : AuktionsLageArt26)
    (heqA :
      a₁.datum = a₂.datum ∧
      a₁.technologie = a₂.technologie ∧
      a₁.maxProjektgroesseMW = a₂.maxProjektgroesseMW)
    (hee : optionBoolInfoLe a₁.istErneuerbareEnergie a₂.istErneuerbareEnergie)
    (hvol : optionBoolInfoLe a₁.auktionImPflichtvolumenArt26Abs7 a₂.auktionImPflichtvolumenArt26Abs7)
    (hber : optionBoolInfoLe a₁.msBeruftSichAufUnverhaeltnismaessigkeit a₂.msBeruftSichAufUnverhaeltnismaessigkeit)
    (hk : optionInfoLe a₁.geschaetzterKostenunterschiedProzent a₂.geschaetzterKostenunterschiedProzent)
    {c₁ c₂ o₁ o₂ : Option Bool}
    (hc : optionBoolInfoLe c₁ c₂)
    (ho : optionBoolInfoLe o₁ o₂)
    (nat : Bool)
    (csdddFall : EuLawLean.CSDDD.GeltungsFallArt2)
    (cerFall : EuLawLean.CER.EinstufungsSachverhaltArt6)
    (nis2Fall : EuLawLean.NIS2.GeltungsSachverhalt) :
    ergebnisInfoLe
      (pruefeNziaCsdddCerNis2Bruecke a₁ c₁ nat o₁ csdddFall cerFall nis2Fall).nziaAuktionSorgfaltspflichtDvo1176
      (pruefeNziaCsdddCerNis2Bruecke a₂ c₂ nat o₂ csdddFall cerFall nis2Fall).nziaAuktionSorgfaltspflichtDvo1176 ∧
    ergebnisInfoLe
      (pruefeNziaCsdddCerNis2Bruecke a₁ c₁ nat o₁ csdddFall cerFall nis2Fall).nziaAuktionBerichtspflichtDvo1176Art4Abs3
      (pruefeNziaCsdddCerNis2Bruecke a₂ c₂ nat o₂ csdddFall cerFall nis2Fall).nziaAuktionBerichtspflichtDvo1176Art4Abs3 := by
  have hauk := art26KriterienVerbindlich_monoton a₁ a₂ heqA hee hvol hber hk
  have hcsrd : ergebnisInfoLe
      (if nat then .nein else optionBoolZuErgebnis c₁)
      (if nat then .nein else optionBoolZuErgebnis c₂) := by
    cases nat
    · exact optionBoolZuErgebnis_monoton hc
    · exact ergebnisInfoLe_refl _
  rcases heqA with ⟨_, _, hm⟩
  unfold pruefeNziaCsdddCerNis2Bruecke
  dsimp only
  rw [hm]
  constructor
  · apply ergebnisUnd_monoton hauk
    apply ergebnisOder_monoton hcsrd
    split
    · exact optionBoolZuErgebnis_monoton ho
    · exact ergebnisInfoLe_refl _
  · split
    · exact ergebnisInfoLe_refl _
    · exact ergebnisUnd_monoton hauk
        (ergebnisUnd_monoton (ergebnisNicht_monoton hcsrd) (optionBoolNichtZuErgebnis_monoton ho))

/-! ## Brücke 5 — NZIA × Hinweisgeber-RL (`EuLawLean.Hinweisgeber.*`) & DSGVO/EUDPR (`EuLawLean.DSGVO.*`) -/

/-- **Auslegungslesart zur Reichweite von Anhang Teil I.A RL (EU) 2019/1937 für `Art. 25 NZIA` (`NZ-12`):**
    Anhang Teil I.A erfasst *„Verfahrensregeln für die Vergabe öffentlicher Aufträge … gemäß“*
    `RL 2014/23/EU`, `2014/24/EU`, `2014/25/EU` und `2009/81/EG`. Da `VO (EU) 2024/1735` selbst
    nicht im Anhang steht, ist es eine Auslegungsfrage, ob eigenständige `Art.-25-NZIA`-Anforderungen
    über Teil I.A erfasst sind. -/
inductive LesartHinweisgeberNziaArt25 where
  /-- Weite Lesart: Art.-25-NZIA-Pflichten innerhalb eines Vergabeverfahrens nach RL 2014/23–25/EU
      werden über Anhang Teil I.A miterfasst. -/
  | weiteLesartInklNziaArt25
  /-- Strenge Lesart: Anhang Teil I.A erfasst nur die Verfahrensregeln der dort genannten
      Vergaberichtlinien; mangels Listung der VO (EU) 2024/1735 fallen eigenständige Art.-25-Pflichten
      ohne nationale Ausdehnung nach Art. 2 Abs. 2 aus Art. 2 Abs. 1 heraus. -/
  | strengeLesartNurVerfahrensregelnRL2014
deriving DecidableEq, Repr

/-- Konkrete NZIA-bezogene Verstoßkategorie zur exakten Zuordnung in `Art. 2 Abs. 1 RL (EU) 2019/1937`
    (gegen `02019L1937-20241230` geprüft: weder `VO (EU) 2024/1735` noch `RL 2009/31/EG` stehen im Anhang!). -/
inductive NziaVerstossArtHinweisgeber where
  /-- Art. 25 NZIA innerhalb eines Vergabeverfahrens nach RL 2014/23/EU, 2014/24/EU oder 2014/25/EU
      (Anhang Teil I.A je nach `LesartHinweisgeberNziaArt25`!). -/
  | vergabeverfahrenArt25UnterRl2014_23_25
  /-- Begleitender Verstoß gegen eine in Anhang Teil I.E gelistete Umweltrichtlinie (insb. UVP-RL
      2011/92/EU einschl. Anhang I Nr. 23–24 für CO2-Pipelines und -Speicherstätten, EU-EHS RL 2003/87/EG
      Anhang I mit Teilabdeckung von CCS-Tätigkeiten, Umweltstrafrecht RL 2008/99/EG). -/
  | begleitenderUmweltrechtsVerstossAnhangIE
  /-- Begleitender Verstoß gegen kerntechnische Sicherheit / Strahlenschutz (Anhang Teil I.F,
      z. B. RL 2009/71/Euratom bei Kernspaltungsprojekten nach Art. 4 Abs. 1 Buchst. i). -/
  | begleitenderKerntechnikVerstossAnhangIF
  /-- Betrug/Unregelmäßigkeit zulasten von EU-Mitteln (Art. 2 Abs. 1 Buchst. b i. V. m. Art. 325 AEUV,
      z. B. EHS-Innovationsfonds, Kohäsionsfonds, ARF). -/
  | finanzielleInteressenUnionArt325
  /-- Verstoß gegen EU-Beihilfenrecht (Art. 107–108 AEUV) bei Auktionen (Art. 26) oder
      Förderprogrammen (Art. 28) → Art. 2 Abs. 1 Buchst. c. -/
  | beihilfenrechtsVerstossArt107_108Aeuv
  /-- Begleitender DSGVO- oder NIS-2-Verstoß (Anhang Teil I.J). -/
  | begleitenderDatenschutzOderNis2AnhangIJ
  /-- **Anhang-I-Lücke:** Isolierter Verstoß gegen NZIA-Kernpflichten ohne gleichzeitigen Verstoß
      gegen einen Anhang-I-Akt oder Art. 325/107–108 AEUV — insb. Art. 23 CO2-Injektionspflichten
      und Fortschrittsberichte außerhalb von EHS/UVP (auch RL 2009/31/EG fehlt im Anhang!),
      Art. 26 EE-Auktionen (per Art. 3 Nr. 27 NZIA aus RL 2014/23–25/EU ausgeschlossen!),
      Art. 13–14 falsche Angaben im Anerkennungsantrag oder Art. 33 Reallabore! -/
  | isolierterNziaVerstossOhneArt2Abs1Anknuepfung
deriving DecidableEq, Repr

def nziaVerstossZuHinweisgeberBereich
    (lesartArt25 : LesartHinweisgeberNziaArt25) :
    NziaVerstossArtHinweisgeber → EuLawLean.Hinweisgeber.SachbereichArt2
  | .vergabeverfahrenArt25UnterRl2014_23_25 =>
    match lesartArt25 with
    | .weiteLesartInklNziaArt25 => .anhangRechtsakt .oeffentlichesAuftragswesen
    | .strengeLesartNurVerfahrensregelnRL2014 => .nichtInArt2Abs1
  | .begleitenderUmweltrechtsVerstossAnhangIE => .anhangRechtsakt .umweltschutz
  | .begleitenderKerntechnikVerstossAnhangIF => .anhangRechtsakt .strahlenschutzUndKerntechnik
  | .finanzielleInteressenUnionArt325 => .finanzielleInteressenArt325
  | .beihilfenrechtsVerstossArt107_108Aeuv => .binnenmarktWettbewerbBeihilfenKSt
  | .begleitenderDatenschutzOderNis2AnhangIJ => .anhangRechtsakt .datenschutzUndNetzsicherheit
  | .isolierterNziaVerstossOhneArt2Abs1Anknuepfung => .nichtInArt2Abs1

structure MeldeSchutzLageNzia where
  verstossArt : NziaVerstossArtHinweisgeber
  nationaleAusdehnungArt2Abs2 : Option Bool := none
  rolleMeldendePerson : EuLawLean.Hinweisgeber.PersonenKategorieArt4
  informationenImBeruflichenKontext : Option Bool := none
  /-- Art. 6 Abs. 1 Buchst. a Var. 1: Hinreichender Grund zur Annahme der Wahrheit ex ante. -/
  exAnteHinreichenderGrundWahrheit : Option Bool := none
  /-- Art. 6 Abs. 1 Buchst. a Var. 2: Hinreichender Grund zur Annahme des Anwendungsbereichs ex ante. -/
  exAnteHinreichenderGrundAnwendungsbereich : Option Bool := none
  meldeweg : EuLawLean.Hinweisgeber.MeldeWegArt6
  wegVoraussetzungenErfuellt : Ergebnis := .offen
  keineArt3Abs2Abs3Sperre : Ergebnis := .offen
  hinreichenderGrundNotwendigkeitArt21 : Option Bool := none
  beschaffungEigenstaendigeStraftatArt21Abs3 : Option Bool := none
deriving DecidableEq, Repr

structure MeldeSchutzProfilNzia where
  objektivInAnwendungsbereichArt2 : Ergebnis
  istPrimaererHinweisgeberArt4 : Bool
  istAbgeleiteterSchutzArt4Abs4 : Bool
  exAntePrimaerSchutzArt6Abs1 : Ergebnis
  haftungsausschlussMeldungArt21Abs2Und7 : Ergebnis
  haftungsausschlussBeschaffungArt21Abs3 : Ergebnis
deriving DecidableEq, Repr

/-- **Live-Brücke 5A (NZIA × Hinweisgeber-RL):** Strikte Trennung von objektivem Anwendungsbereich
    (`Art. 2`, einschl. expliziter `LesartHinweisgeberNziaArt25` für Art. 25), ex-ante primärem
    Hinweisgeberschutz (`Art. 6 Abs. 1 Buchst. a` auf Wahrheit UND Anwendungsbereich, unabhängig
    vom ex-post-Ergebnis zu Art. 2!), Rollentrennung (`Art. 4 Abs. 1–3` vs. `Art. 4 Abs. 4`
    abgeleiteter Kapitel-VI-Schutz für Mittler und verbundene juristische Personen) sowie
    Haftungsausschlüssen (`Art. 21 Abs. 2 & 7` vs. `Abs. 3`). -/
def pruefeMeldeSchutzNzia
    (lesartArt25 : LesartHinweisgeberNziaArt25) (m : MeldeSchutzLageNzia) : MeldeSchutzProfilNzia :=
  let objektiv :=
    EuLawLean.Hinweisgeber.sachlichErfasstArt2
      (nziaVerstossZuHinweisgeberBereich lesartArt25 m.verstossArt) m.nationaleAusdehnungArt2Abs2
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

theorem pruefeMeldeSchutzNzia_monoton
    (lesartArt25 : LesartHinweisgeberNziaArt25) (m₁ m₂ : MeldeSchutzLageNzia)
    (heq :
      m₁.verstossArt = m₂.verstossArt ∧
      m₁.rolleMeldendePerson = m₂.rolleMeldendePerson ∧
      m₁.meldeweg = m₂.meldeweg)
    (hn : optionBoolInfoLe m₁.nationaleAusdehnungArt2Abs2 m₂.nationaleAusdehnungArt2Abs2)
    (hk : optionBoolInfoLe m₁.informationenImBeruflichenKontext m₂.informationenImBeruflichenKontext)
    (hw : optionBoolInfoLe m₁.exAnteHinreichenderGrundWahrheit m₂.exAnteHinreichenderGrundWahrheit)
    (ha : optionBoolInfoLe m₁.exAnteHinreichenderGrundAnwendungsbereich m₂.exAnteHinreichenderGrundAnwendungsbereich)
    (hweg : ergebnisInfoLe m₁.wegVoraussetzungenErfuellt m₂.wegVoraussetzungenErfuellt)
    (hsperre : ergebnisInfoLe m₁.keineArt3Abs2Abs3Sperre m₂.keineArt3Abs2Abs3Sperre)
    (hnotw : optionBoolInfoLe m₁.hinreichenderGrundNotwendigkeitArt21 m₂.hinreichenderGrundNotwendigkeitArt21)
    (hstraf : optionBoolInfoLe m₁.beschaffungEigenstaendigeStraftatArt21Abs3 m₂.beschaffungEigenstaendigeStraftatArt21Abs3) :
    ergebnisInfoLe
      (pruefeMeldeSchutzNzia lesartArt25 m₁).objektivInAnwendungsbereichArt2
      (pruefeMeldeSchutzNzia lesartArt25 m₂).objektivInAnwendungsbereichArt2 ∧
    ergebnisInfoLe
      (pruefeMeldeSchutzNzia lesartArt25 m₁).exAntePrimaerSchutzArt6Abs1
      (pruefeMeldeSchutzNzia lesartArt25 m₂).exAntePrimaerSchutzArt6Abs1 ∧
    ergebnisInfoLe
      (pruefeMeldeSchutzNzia lesartArt25 m₁).haftungsausschlussMeldungArt21Abs2Und7
      (pruefeMeldeSchutzNzia lesartArt25 m₂).haftungsausschlussMeldungArt21Abs2Und7 ∧
    ergebnisInfoLe
      (pruefeMeldeSchutzNzia lesartArt25 m₁).haftungsausschlussBeschaffungArt21Abs3
      (pruefeMeldeSchutzNzia lesartArt25 m₂).haftungsausschlussBeschaffungArt21Abs3 := by
  rcases heq with ⟨hv, hrolle, hmelde⟩
  have hUnd : ∀ {a₁ a₂ b₁ b₂ : Ergebnis}, ergebnisInfoLe a₁ a₂ → ergebnisInfoLe b₁ b₂ →
      ergebnisInfoLe (EuLawLean.Hinweisgeber.ergebnisUnd a₁ b₁) (EuLawLean.Hinweisgeber.ergebnisUnd a₂ b₂) := by
    intro a₁ a₂ b₁ b₂ ha' hb'
    cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;>
      simp_all [ergebnisInfoLe, EuLawLean.Hinweisgeber.ergebnisUnd]
  have hNicht : ∀ {a₁ a₂ : Ergebnis}, ergebnisInfoLe a₁ a₂ →
      ergebnisInfoLe (EuLawLean.Hinweisgeber.ergebnisNicht a₁) (EuLawLean.Hinweisgeber.ergebnisNicht a₂) := by
    intro a₁ a₂ ha'
    cases a₁ <;> cases a₂ <;> simp_all [ergebnisInfoLe, EuLawLean.Hinweisgeber.ergebnisNicht]
  have hVonOpt : ∀ {o₁ o₂ : Option Bool}, optionBoolInfoLe o₁ o₂ →
      ergebnisInfoLe (EuLawLean.Hinweisgeber.vonOption o₁) (EuLawLean.Hinweisgeber.vonOption o₂) := by
    intro o₁ o₂ ho'
    cases o₁ with
    | none => trivial
    | some x =>
      cases o₂ with
      | none => exact False.elim ho'
      | some y => cases ho'; cases x <;> trivial
  have hobj : ergebnisInfoLe
      (EuLawLean.Hinweisgeber.sachlichErfasstArt2
        (nziaVerstossZuHinweisgeberBereich lesartArt25 m₁.verstossArt) m₁.nationaleAusdehnungArt2Abs2)
      (EuLawLean.Hinweisgeber.sachlichErfasstArt2
        (nziaVerstossZuHinweisgeberBereich lesartArt25 m₂.verstossArt) m₂.nationaleAusdehnungArt2Abs2) := by
    rw [hv]
    cases nziaVerstossZuHinweisgeberBereich lesartArt25 m₂.verstossArt <;>
      simp only [EuLawLean.Hinweisgeber.sachlichErfasstArt2]
    · exact ergebnisInfoLe_refl _
    · exact ergebnisInfoLe_refl _
    · exact ergebnisInfoLe_refl _
    · exact ergebnisInfoLe_refl _
    · exact hVonOpt hn
  have hpers : ergebnisInfoLe
      (EuLawLean.Hinweisgeber.persoenlichErfasstArt4 m₁.rolleMeldendePerson m₁.informationenImBeruflichenKontext)
      (EuLawLean.Hinweisgeber.persoenlichErfasstArt4 m₂.rolleMeldendePerson m₂.informationenImBeruflichenKontext) := by
    rw [hrolle]
    unfold EuLawLean.Hinweisgeber.persoenlichErfasstArt4
    split
    · exact ergebnisInfoLe_refl _
    · split
      · exact hVonOpt hk
      · exact ergebnisInfoLe_refl _
  have hart6 : ergebnisInfoLe
      (EuLawLean.Hinweisgeber.schutzAnspruchArt6Abs1
        { hinreichenderGrundWahrheit := m₁.exAnteHinreichenderGrundWahrheit
          hinreichenderGrundAnwendungsbereich := m₁.exAnteHinreichenderGrundAnwendungsbereich
          meldeweg := m₁.meldeweg
          wegVoraussetzungenErfuellt := m₁.wegVoraussetzungenErfuellt })
      (EuLawLean.Hinweisgeber.schutzAnspruchArt6Abs1
        { hinreichenderGrundWahrheit := m₂.exAnteHinreichenderGrundWahrheit
          hinreichenderGrundAnwendungsbereich := m₂.exAnteHinreichenderGrundAnwendungsbereich
          meldeweg := m₂.meldeweg
          wegVoraussetzungenErfuellt := m₂.wegVoraussetzungenErfuellt }) := by
    rw [hmelde]
    unfold EuLawLean.Hinweisgeber.schutzAnspruchArt6Abs1
    apply hUnd (hUnd (hVonOpt hw) (hVonOpt ha))
    cases m₂.meldeweg <;> dsimp only
    · exact hweg
    · exact hweg
    · exact hweg
    · exact hweg
    · exact ergebnisInfoLe_refl _
  have hprim : ergebnisInfoLe
      (if !EuLawLean.Hinweisgeber.istPrimaererHinweisgeberArt4 m₁.rolleMeldendePerson then .nein
       else ergebnisUnd
         (EuLawLean.Hinweisgeber.persoenlichErfasstArt4 m₁.rolleMeldendePerson m₁.informationenImBeruflichenKontext)
         (EuLawLean.Hinweisgeber.schutzAnspruchArt6Abs1
           { hinreichenderGrundWahrheit := m₁.exAnteHinreichenderGrundWahrheit
             hinreichenderGrundAnwendungsbereich := m₁.exAnteHinreichenderGrundAnwendungsbereich
             meldeweg := m₁.meldeweg
             wegVoraussetzungenErfuellt := m₁.wegVoraussetzungenErfuellt }))
      (if !EuLawLean.Hinweisgeber.istPrimaererHinweisgeberArt4 m₂.rolleMeldendePerson then .nein
       else ergebnisUnd
         (EuLawLean.Hinweisgeber.persoenlichErfasstArt4 m₂.rolleMeldendePerson m₂.informationenImBeruflichenKontext)
         (EuLawLean.Hinweisgeber.schutzAnspruchArt6Abs1
           { hinreichenderGrundWahrheit := m₂.exAnteHinreichenderGrundWahrheit
             hinreichenderGrundAnwendungsbereich := m₂.exAnteHinreichenderGrundAnwendungsbereich
             meldeweg := m₂.meldeweg
             wegVoraussetzungenErfuellt := m₂.wegVoraussetzungenErfuellt })) := by
    rw [hrolle] at hpers ⊢
    split
    · exact ergebnisInfoLe_refl _
    · exact ergebnisUnd_monoton hpers hart6
  unfold pruefeMeldeSchutzNzia
  dsimp only
  refine ⟨hobj, hprim, ?_, ?_⟩
  · unfold EuLawLean.Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7
    exact hUnd (hUnd hprim hsperre) (hVonOpt hnotw)
  · unfold EuLawLean.Hinweisgeber.haftungsausschlussBeschaffungArt21Abs3
    exact hUnd hprim (hNicht (hVonOpt hstraf))

/-- Datenschutz-Regimezuordnung nach Verantwortlichem (nationale Behörde vs. EU-Kommission). -/
inductive NziaDatenschutzRegime where
  /-- Nationale Behörde (Art. 6 zentrale Kontaktstelle, Art. 33 Reallabor-Aufsicht, Art. 42) → DSGVO Art. 17. -/
  | dsgvoArt17NationaleBehoerde
  /-- Europäische Kommission (Art. 14 Abs. 9 Register strategischer Projekte, Art. 23 Abs. 6 Berichte)
      → VO (EU) 2018/1725 (EUDPR) Art. 19, nicht DSGVO Art. 17! -/
  | eudprArt19Kommission
deriving DecidableEq, Repr

inductive NziaDatenKategorie where
  | genehmigungsakteKontaktstelleArt6
  | reallaborAufsichtsdatenArt33
  | kommissionRegisterStrategischArt14Abs9
  | kommissionCo2FortschrittsberichtArt23Abs6
deriving DecidableEq, Repr

def datenschutzRegimeVonNziaKategorie : NziaDatenKategorie → NziaDatenschutzRegime
  | .genehmigungsakteKontaktstelleArt6 | .reallaborAufsichtsdatenArt33 =>
    .dsgvoArt17NationaleBehoerde
  | .kommissionRegisterStrategischArt14Abs9 | .kommissionCo2FortschrittsberichtArt23Abs6 =>
    .eudprArt19Kommission

structure NziaDatenschutzLoeschungsLage where
  datenKategorie : NziaDatenKategorie
  /-- Betrifft das Löschungsbegehren personenbezogene Daten einer *natürlichen* Person
      (im Unterschied zu reinen juristischen Unternehmensdaten)? -/
  personenbezogeneDatenNatuerlicherPerson : Option Bool := none
  /-- Art. 17 Abs. 1 Buchst. a: Sind die Daten für den Genehmigungs-, Aufsichts- oder
      Registerzweck nicht mehr notwendig? -/
  zweckNichtMehrNotwendigArt17Abs1a : Option Bool := none
  /-- Art. 17 Abs. 3 Buchst. b: Besteht eine gesetzliche Aufbewahrungspflicht oder ist die
      Verarbeitung zur Wahrnehmung einer Aufgabe im öffentlichen Interesse / öffentlicher Gewalt
      (z. B. laufendes Genehmigungsverfahren Art. 6–16 oder Reallabor-Aufsicht Art. 33 Abs. 4–5)
      erforderlich? -/
  gesetzlicheAufbewahrungOderOeffentlicheAufgabeArt17Abs3b : Option Bool := none
  /-- Art. 17 Abs. 3 Buchst. e: Erforderlich zur Geltendmachung, Ausübung oder Verteidigung von
      Rechtsansprüchen (z. B. Rechtsbehelfsverfahren Art. 9 Abs. 12 / Drittschadenshaftung Art. 33 Abs. 6)? -/
  fuerRechtsanspruecheErforderlichArt17Abs3e : Option Bool := none
deriving DecidableEq, Repr

structure NziaDatenschutzLoeschungsProfil where
  regime : NziaDatenschutzRegime
  dsgvoArt17LoeschungAnspruch : Ergebnis
  eudprArt19LoeschungAnspruch : Ergebnis
deriving DecidableEq, Repr

/-- **Live-Brücke 5B (NZIA × DSGVO Art. 17 & EUDPR Art. 19):** Ruft für nationale Behörden live
    `EuLawLean.DSGVO.art17LoeschungAnspruch` auf und trennt strikt von der Kommissions-Verarbeitung
    unter `VO (EU) 2018/1725` (EUDPR Art. 19), ohne stille optimistische Defaults. -/
def pruefeNziaDatenschutzLoeschung (l : NziaDatenschutzLoeschungsLage) : NziaDatenschutzLoeschungsProfil :=
  let regime := datenschutzRegimeVonNziaKategorie l.datenKategorie
  let pers := optionBoolZuErgebnis l.personenbezogeneDatenNatuerlicherPerson
  let dsgvoKernB :=
    EuLawLean.DSGVO.art17LoeschungAnspruch
      { grund := some .nichtMehrNotwendig
        grundErfuellt := optionBoolZuErgebnis l.zweckNichtMehrNotwendigArt17Abs1a
        ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe
        ausnahmeErforderlich := optionBoolZuErgebnis l.gesetzlicheAufbewahrungOderOeffentlicheAufgabeArt17Abs3b }
  let dsgvoKernE :=
    EuLawLean.DSGVO.art17LoeschungAnspruch
      { grund := some .nichtMehrNotwendig
        grundErfuellt := optionBoolZuErgebnis l.zweckNichtMehrNotwendigArt17Abs1a
        ausnahme := some .rechtsansprueche
        ausnahmeErforderlich := optionBoolZuErgebnis l.fuerRechtsanspruecheErforderlichArt17Abs3e }
  let anspruch := ergebnisUnd pers (ergebnisUnd dsgvoKernB dsgvoKernE)
  match regime with
  | .dsgvoArt17NationaleBehoerde =>
    { regime := regime
      dsgvoArt17LoeschungAnspruch := anspruch
      eudprArt19LoeschungAnspruch := .nein }
  | .eudprArt19Kommission =>
    { regime := regime
      dsgvoArt17LoeschungAnspruch := .nein
      eudprArt19LoeschungAnspruch := anspruch }

theorem pruefeNziaDatenschutzLoeschung_monoton
    (l₁ l₂ : NziaDatenschutzLoeschungsLage)
    (hk : l₁.datenKategorie = l₂.datenKategorie)
    (hp : optionBoolInfoLe l₁.personenbezogeneDatenNatuerlicherPerson l₂.personenbezogeneDatenNatuerlicherPerson)
    (hz : optionBoolInfoLe l₁.zweckNichtMehrNotwendigArt17Abs1a l₂.zweckNichtMehrNotwendigArt17Abs1a)
    (hb : optionBoolInfoLe l₁.gesetzlicheAufbewahrungOderOeffentlicheAufgabeArt17Abs3b
                           l₂.gesetzlicheAufbewahrungOderOeffentlicheAufgabeArt17Abs3b)
    (he : optionBoolInfoLe l₁.fuerRechtsanspruecheErforderlichArt17Abs3e
                           l₂.fuerRechtsanspruecheErforderlichArt17Abs3e) :
    ergebnisInfoLe
      (pruefeNziaDatenschutzLoeschung l₁).dsgvoArt17LoeschungAnspruch
      (pruefeNziaDatenschutzLoeschung l₂).dsgvoArt17LoeschungAnspruch ∧
    ergebnisInfoLe
      (pruefeNziaDatenschutzLoeschung l₁).eudprArt19LoeschungAnspruch
      (pruefeNziaDatenschutzLoeschung l₂).eudprArt19LoeschungAnspruch := by
  have hd : ∀ (g₁ g₂ a₁ a₂ : Option Bool),
      optionBoolInfoLe g₁ g₂ → optionBoolInfoLe a₁ a₂ →
      ∀ (aus : EuLawLean.DSGVO.Loeschungsausnahme),
      ergebnisInfoLe
        (EuLawLean.DSGVO.art17LoeschungAnspruch
          { grund := some .nichtMehrNotwendig, grundErfuellt := optionBoolZuErgebnis g₁,
            ausnahme := some aus, ausnahmeErforderlich := optionBoolZuErgebnis a₁ })
        (EuLawLean.DSGVO.art17LoeschungAnspruch
          { grund := some .nichtMehrNotwendig, grundErfuellt := optionBoolZuErgebnis g₂,
            ausnahme := some aus, ausnahmeErforderlich := optionBoolZuErgebnis a₂ }) := by
    intro g₁ g₂ a₁ a₂ hg ha aus
    rcases g₁ with _ | (_ | _) <;> rcases g₂ with _ | (_ | _) <;>
      rcases a₁ with _ | (_ | _) <;> rcases a₂ with _ | (_ | _) <;>
      simp_all [optionBoolInfoLe, optionBoolZuErgebnis, EuLawLean.DSGVO.art17LoeschungAnspruch,
                EuLawLean.DSGVO.undErgebnis, EuLawLean.DSGVO.nichtErgebnis, ergebnisInfoLe]
  have hkern : ergebnisInfoLe
      (ergebnisUnd (optionBoolZuErgebnis l₁.personenbezogeneDatenNatuerlicherPerson)
        (ergebnisUnd
          (EuLawLean.DSGVO.art17LoeschungAnspruch
            { grund := some .nichtMehrNotwendig,
              grundErfuellt := optionBoolZuErgebnis l₁.zweckNichtMehrNotwendigArt17Abs1a,
              ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe,
              ausnahmeErforderlich := optionBoolZuErgebnis l₁.gesetzlicheAufbewahrungOderOeffentlicheAufgabeArt17Abs3b })
          (EuLawLean.DSGVO.art17LoeschungAnspruch
            { grund := some .nichtMehrNotwendig,
              grundErfuellt := optionBoolZuErgebnis l₁.zweckNichtMehrNotwendigArt17Abs1a,
              ausnahme := some .rechtsansprueche,
              ausnahmeErforderlich := optionBoolZuErgebnis l₁.fuerRechtsanspruecheErforderlichArt17Abs3e })))
      (ergebnisUnd (optionBoolZuErgebnis l₂.personenbezogeneDatenNatuerlicherPerson)
        (ergebnisUnd
          (EuLawLean.DSGVO.art17LoeschungAnspruch
            { grund := some .nichtMehrNotwendig,
              grundErfuellt := optionBoolZuErgebnis l₂.zweckNichtMehrNotwendigArt17Abs1a,
              ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe,
              ausnahmeErforderlich := optionBoolZuErgebnis l₂.gesetzlicheAufbewahrungOderOeffentlicheAufgabeArt17Abs3b })
          (EuLawLean.DSGVO.art17LoeschungAnspruch
            { grund := some .nichtMehrNotwendig,
              grundErfuellt := optionBoolZuErgebnis l₂.zweckNichtMehrNotwendigArt17Abs1a,
              ausnahme := some .rechtsansprueche,
              ausnahmeErforderlich := optionBoolZuErgebnis l₂.fuerRechtsanspruecheErforderlichArt17Abs3e }))) := by
    apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hp)
    exact ergebnisUnd_monoton (hd _ _ _ _ hz hb _) (hd _ _ _ _ hz he _)
  unfold pruefeNziaDatenschutzLoeschung
  rw [hk]
  cases datenschutzRegimeVonNziaKategorie l₂.datenKategorie
  · exact ⟨hkern, ergebnisInfoLe_refl _⟩
  · exact ⟨ergebnisInfoLe_refl _, hkern⟩

/-! ## Formale Live-Cross-Act-Theoreme (alle 5 Brücken + Gesamt-Stichtagssynopse) -/

/-- **Live-Beweis Brücke 1 (NZIA × Batterien-VO):**
    * **EV-Batterie (`60 kWh`, `2027-03-01`)**: Fällt sowohl in den NZIA-Anhang Fn. (2) (`true`) als
      auch unter Batterien-VO Art. 7 CO2-Erklärung (`.ja`) und Art. 77 Batteriepass (`true`).
    * **LV-Batterie (`E-Bike`, `1 kWh`, `2027-03-01`)**: Löst unter Batterien-VO ebenfalls
      CO2-Erklärung (bei Sekundärrecht) bzw. Batteriepass (`true`) aus, ist aber durch
      **NZIA Anhang Fußnote (2)** (`Art. 3 Nr. 13, 14, 15`) ausdrücklich vom Endprodukt „Batterien“
      ausgenommen (`inNziaAnhangEndproduktBatterie = false`)! -/
theorem bruecke1_nzia_batterien_live :
    let evBatt : EuLawLean.Batterien.Co2SachverhaltArt7 :=
      { datum := 20270301
        kategorie := .elektrofahrzeugBatterie
        wiederaufladbar := true
        kapazitaetWh := 60_000
        sekundaerrechtStand := some (.giltAb 20260218) }
    let lvBatt : EuLawLean.Batterien.Co2SachverhaltArt7 :=
      { datum := 20270301
        kategorie := .lvBatterie
        wiederaufladbar := true
        kapazitaetWh := 1_000
        sekundaerrechtStand := some (.giltAb 20280818) }
    let pEv := pruefeNziaBatterienBruecke evBatt
    let pLv := pruefeNziaBatterienBruecke lvBatt
    pEv.nziaAnwendbar = .ja ∧
    pEv.inNziaAnhangEndproduktBatterie = true ∧
    pEv.batterienCo2ErklaerungArt7 = .ja ∧
    pEv.batterienPassArt77 = true ∧
    pEv.dvo718NachhaltigkeitsAnforderungFuerBatterien = .nein ∧
    pLv.inNziaAnhangEndproduktBatterie = false ∧
    pLv.batterienPassArt77 = true := by
  decide

/-- **Live-Beweis Brücke 2 (NZIA × CBAM-VO):**
    * **Stahl-Dekarbonisierungsprojekt (`Art. 2 Abs. 3 NZIA`) mit 30-t-Stahlimport**: Erhält
      NZIA-Genehmigungsbeschleunigung (`.ja`), ist aber von NZIA `Art. 5, 25, 26, 28` ausgenommen
      (`.nein`), während der 30-t-Import unter CBAM Omnibus-I (`50-t-Schwelle`) de-minimis-befreit ist (`.ja`).
    * **Wasserstoff-Elektrolyseur-Projekt (`Art. 4 Abs. 1 Buchst. e NZIA`) mit 1-kg-Wasserstoffimport**:
      Volle NZIA-Geltung (`.ja` / `.ja`), aber unter CBAM `Art. 2a Abs. 4` gilt die 50-t-Schwelle
      nicht (`cbamFaelltUnter50tSchwelle = false`, `cbamDeMinimisBefreitOmnibusI = .nein`)! -/
theorem bruecke2_nzia_cbam_live :
    let stahlGrund : EuLawLean.CBAM.GrundGeltungsLageArt2 :=
      { datum := 20270501
        eingefuehrteWare := .eisenStahlSonstigeAnhangI
        verfahren := .ueberlassungFreierVerkehrArt201
        ursprung := .sonstigesDrittland
        militaerischeAktivitaetArt2Abs3 := some false }
    let h2Grund : EuLawLean.CBAM.GrundGeltungsLageArt2 :=
      { stahlGrund with eingefuehrteWare := .wasserstoffAnhangI }
    let pStahl := pruefeNziaCbamBruecke .dekarbonisierungEnergieintensiv (some true)
      stahlGrund { kategorie := .eisenUndStahl, kumulierteJahresEigenmasseKg := 30_000 }
    let pH2 := pruefeNziaCbamBruecke (.nettoNullTechnologie .wasserstoff) none
      h2Grund { kategorie := .wasserstoff, kumulierteJahresEigenmasseKg := 1 }
    pStahl.nziaGenehmigungAnwendbar = .ja ∧
    pStahl.nziaMarktzugangArt5_25_26_28Anwendbar = .nein ∧
    pStahl.cbamGrundAnwendbar = .ja ∧
    pStahl.cbamFaelltUnter50tSchwelle = true ∧
    pStahl.cbamDeMinimisBefreitOmnibusI = .ja ∧
    pH2.nziaGenehmigungAnwendbar = .ja ∧
    pH2.nziaMarktzugangArt5_25_26_28Anwendbar = .ja ∧
    pH2.cbamFaelltUnter50tSchwelle = false ∧
    pH2.cbamDeMinimisBefreitOmnibusI = .nein := by
  decide

/-- **Live-Beweis Brücke 3 (NZIA × ESPR):**
    * Bei einer **Baukonzession (`RL 2014/23/EU`)** über Windkraftanlagen am `1. 7. 2026` greifen
      sowohl `NZIA Art. 25 Abs. 1` (über `DVO (EU) 2026/718`: `.ja`) als auch `NZIA Art. 25 Abs. 7`
      (`.ja`), während **ESPR Art. 65 Abs. 1** Konzessionen nach `RL 2014/23/EU` **nicht erfasst**
      (`esprArt65RichtlinieErfasst = false`), obwohl die Anlage als physische Ware unter `ESPR Art. 1`
      (`.ja`) fällt und die ESPR-Art.-79-Übergangsbefugnis für PV bis `31. 12. 2026` noch aktiv ist (`.ja`)! -/
theorem bruecke3_nzia_espr_live :
    let windKonzession : VergabeLageArt25 :=
      { datum := 20260701
        richtlinie := .konzessionen2014_23
        technologie := .windUndOffshoreEE
        istZentraleBeschaffungsstelle := false
        auftragswertEur := 10_000_000
        ausnahmeBeschlossenArt25Abs9 := some false
        geschaetzterKostenunterschiedProzent := some 10
        kommissionDrittlandAnteilProzent := some 60 }
    let esprG : EuLawLean.ESPR.GeltungsLageArt1 :=
      { stichtag := 20260701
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
    let p := pruefeNziaEsprBruecke windKonzession esprG esprDpp .neunzehnProduktgruppenBis2026
    p.nziaArt25UmweltMindestVerbindlich = .ja ∧
    p.nziaArt25ResilienzPflicht = .ja ∧
    p.esprAnwendbarArt1 = .ja ∧
    p.esprDppGrundkonform = .ja ∧
    p.esprArt65RichtlinieErfasst = false ∧
    p.esprAltErlassBefugnisPvAktivArt79 = true := by
  decide

/-- **Live-Beweis Brücke 4 (NZIA × CSDDD Omnibus-I & CER/NIS-2):**
    * Ein mittelständischer Wind- und Wasserstoffbetreiber (`2 000` Besch., `600 Mio. EUR` Umsatz)
      fällt **nicht** unter CSDDD Omnibus-I (`.nein`), unterliegt aber bei NZIA-Auktionen bereits ab
      `30. 12. 2025` über `DVO (EU) 2025/1176` Art. 4 Abs. 1 den CSDDD-Sorgfaltspflichten-Kernelementen
      (`.ja`) — und wird als kritischer Wasserstoff-Betreiber unter CER Art. 6 (`.ja`) zugleich
      zwingend als **wesentliche Einrichtung** unter NIS-2 eingestuft (`.wesentlich`)! -/
theorem bruecke4_nzia_csddd_cer_nis2_live :
    let mittelstandKennzahlen : EuLawLean.CSDDD.GeschaeftsjahrKennzahlen :=
      { einzelBeschaeftigte := some 2_000
        einzelNettoumsatzEur := some 600_000_000
        istObersteMuttergesellschaft := false
        franchiseBedingungenErfuellt := some false }
    let csdddFall : EuLawLean.CSDDD.GeltungsFallArt2 :=
      { rechtsform := some .euAnhangIoderII
        gruendungsOrt := .mitgliedstaat .DE
        warBereitsErfasst := false
        vorvorJahr := mittelstandKennzahlen
        vorJahr := mittelstandKennzahlen }
    let keineAusnahmeCer : EuLawLean.CER.AusschlussUndVorrangLageArt1 :=
      { angelegenheitUnterNis2Art1Abs2 := some false
        sektoraleGleichwertigkeitAnerkanntArt1Abs3 := some false
        gleichwertigkeitErfasstGesamtesKapitelIIIArt1Abs3 := some false
        istJustizParlamentOderZentralbankArt2Nr10 := some false
        oeffentlicheVerwaltungUeberwiegendSicherheitArt1Abs6 := some false
        nurGeringfuegigerSicherheitsBezugErwg11 := some false
        nurRegulierungsbefugnisseKeineStrafverfolgungErwg11 := some false
        taetigkeitOderAusschliesslicherDienstFuerArt1Abs6 := some false
        teilAusnahmeUmfangArt1Abs7 :=
          { artikel11Ausgenommen := some false
            kapitelIIIAusgenommen := some false
            kapitelIVAusgenommen := some false
            kapitelVIAusgenommen := some false }
        sektoraleAnhangsAusnahmeGreift := some false
        nationaleVerschaerfungArt8Satz2 := some false }
    let cerFall : EuLawLean.CER.EinstufungsSachverhaltArt6 :=
      { stichtag := 20260801
        umgesetzt := some true
        sektor := .energie
        erbringtWesentlichenDienstArt6Abs2a := some true
        imHoheitsgebietTaetigUndInfrastrukturDortArt6Abs2b := some true
        erheblicheStoerungArt6Abs2c := some true
        ausschlussLage := keineAusnahmeCer }
    let nis2Fall : EuLawLean.NIS2.GeltungsSachverhalt :=
      { datum := 20260801
        rolle := .sonstigeAnhangI .energie
        groessenDaten := some
          { beschaeftigte := 2_000
            jahresumsatzEuro := 600_000_000
            jahresbilanzsummeEuro := 500_000_000
            oeffentlicheBeteiligungMind25Prozent := false
            aggregierteKlasseMitPartnern := some none
            mitgliedstaatWendetUnabhaengigkeitErwG16An := some false }
        erbringtDiensteOderTaetigkeitInUnion := some true
        istJustizParlamentOderZentralbank := some false
        oeffentlicheVerwaltungSicherheitVerteidigungStrafverfolgung := some false
        nationaleAusnahmeSicherheitArt2Abs8 := none
        doraArt2Abs4NationalAusgenommen := some false
        istKritischeEinrichtungCER := some true
        einstufungArt2Abs2BbisE := none
        altBetreiberWesentlicherDiensteArt3Abs1g := some false
        mitgliedstaatNutztOptInArt2Abs5 := some false }
    let auktionPflicht : AuktionsLageArt26 :=
      { datum := 20251230
        technologie := .windUndOffshoreEE
        maxProjektgroesseMW := 50
        auktionImPflichtvolumenArt26Abs7 := some true
        geschaetzterKostenunterschiedProzent := some 10 }
    let auktionVolumenOffen : AuktionsLageArt26 :=
      { auktionPflicht with auktionImPflichtvolumenArt26Abs7 := none }
    let p := pruefeNziaCsdddCerNis2Bruecke auktionPflicht (some true) false none csdddFall cerFall nis2Fall
    let pOffenVol := pruefeNziaCsdddCerNis2Bruecke auktionVolumenOffen (some true) false none csdddFall cerFall nis2Fall
    let pNichtCsrdOffen := pruefeNziaCsdddCerNis2Bruecke auktionPflicht (some false) false none csdddFall cerFall nis2Fall
    let pNichtCsrdBericht := pruefeNziaCsdddCerNis2Bruecke auktionPflicht (some false) false (some false) csdddFall cerFall nis2Fall
    let pNichtCsrdOptionJa := pruefeNziaCsdddCerNis2Bruecke auktionPflicht (some false) false (some true) csdddFall cerFall nis2Fall
    p.csdddOmnibusIErfasst = .nein ∧
    p.nziaAuktionSorgfaltspflichtDvo1176 = .ja ∧
    p.nziaAuktionBerichtspflichtDvo1176Art4Abs3 = .nein ∧
    pOffenVol.nziaAuktionSorgfaltspflichtDvo1176 = .offen ∧
    pNichtCsrdOffen.nziaAuktionSorgfaltspflichtDvo1176 = .offen ∧
    pNichtCsrdOffen.nziaAuktionBerichtspflichtDvo1176Art4Abs3 = .offen ∧
    pNichtCsrdBericht.nziaAuktionSorgfaltspflichtDvo1176 = .nein ∧
    pNichtCsrdBericht.nziaAuktionBerichtspflichtDvo1176Art4Abs3 = .ja ∧
    pNichtCsrdOptionJa.nziaAuktionSorgfaltspflichtDvo1176 = .ja ∧
    pNichtCsrdOptionJa.nziaAuktionBerichtspflichtDvo1176Art4Abs3 = .nein ∧
    p.cerErmittelbarArt6 = .ja ∧
    p.nis2EinrichtungsArt = .wesentlich := by
  decide

/-- **Live-Beweis Brücke 5A (NZIA × Hinweisgeber-RL — Anhang-I-Lücke, Art.-25-Lesarten, Ex-ante-Schutz & Rollentrennung):**
    * **Art.-25-Vergabeverstoß (`RL 2014/24/EU`)**: Unter `weiteLesartInklNziaArt25` objektiv erfasst
      über Anhang Teil I.A (`.ja`); unter `strengeLesartNurVerfahrensregelnRL2014` ohne nationale
      Ausdehnung `.nein` (bei `none` ehrlich `.offen`)!
    * **Isolierter Art.-23-CO2-, Art.-26-Auktions- oder Art.-33-Reallabor-Verstoß**: Ohne nationale
      Ausdehnung (`some false`) objektiv **außerhalb** Art. 2 Abs. 1 (`.nein`), bei ungeklärter
      nationaler Ausdehnung (`none`) ehrlich `.offen` — **ABER** bei gutgläubigem ex-ante-Glauben
      an Wahrheit UND Anwendungsbereich bleibt der primäre Hinweisgeberschutz nach `Art. 6 Abs. 1
      Buchst. a` voll bestehen (`.ja`)!
    * **Rollentrennung (`Art. 4 Abs. 1–3` vs. `Art. 4 Abs. 4`)**: Ein Mittler (`mittler`) oder eine
      verbundene juristische Person (`verbundeneJuristischePerson`) erhält keinen primären
      Hinweisgeberschutz (`exAntePrimaerSchutzArt6Abs1 = .nein`), sondern abgeleiteten
      Kapitel-VI-Schutz (`istAbgeleiteterSchutzArt4Abs4 = true`)! -/
theorem bruecke5a_nzia_hinweisgeber_live :
    let basisVergabe : MeldeSchutzLageNzia :=
      { verstossArt := .vergabeverfahrenArt25UnterRl2014_23_25
        nationaleAusdehnungArt2Abs2 := some false
        rolleMeldendePerson := .arbeitnehmerArt45AEUV
        informationenImBeruflichenKontext := some true
        exAnteHinreichenderGrundWahrheit := some true
        exAnteHinreichenderGrundAnwendungsbereich := some true
        meldeweg := .internArt7
        wegVoraussetzungenErfuellt := .ja
        keineArt3Abs2Abs3Sperre := .ja
        hinreichenderGrundNotwendigkeitArt21 := some true
        beschaffungEigenstaendigeStraftatArt21Abs3 := some false }
    let vergabeAusdehnungOffen : MeldeSchutzLageNzia :=
      { basisVergabe with nationaleAusdehnungArt2Abs2 := none }
    let isoliertCo2OhneAusdehnung : MeldeSchutzLageNzia :=
      { basisVergabe with verstossArt := .isolierterNziaVerstossOhneArt2Abs1Anknuepfung }
    let isoliertCo2Offen : MeldeSchutzLageNzia :=
      { isoliertCo2OhneAusdehnung with nationaleAusdehnungArt2Abs2 := none }
    let mittlerFall : MeldeSchutzLageNzia :=
      { basisVergabe with rolleMeldendePerson := .mittler }
    let jurPersonFall : MeldeSchutzLageNzia :=
      { basisVergabe with rolleMeldendePerson := .verbundeneJuristischePerson }
    let pVergWeit := pruefeMeldeSchutzNzia .weiteLesartInklNziaArt25 basisVergabe
    let pVergStreng := pruefeMeldeSchutzNzia .strengeLesartNurVerfahrensregelnRL2014 basisVergabe
    let pVergStrengOffen := pruefeMeldeSchutzNzia .strengeLesartNurVerfahrensregelnRL2014 vergabeAusdehnungOffen
    let pIso := pruefeMeldeSchutzNzia .weiteLesartInklNziaArt25 isoliertCo2OhneAusdehnung
    let pOffen := pruefeMeldeSchutzNzia .weiteLesartInklNziaArt25 isoliertCo2Offen
    let pMit := pruefeMeldeSchutzNzia .weiteLesartInklNziaArt25 mittlerFall
    let pJur := pruefeMeldeSchutzNzia .weiteLesartInklNziaArt25 jurPersonFall
    pVergWeit.objektivInAnwendungsbereichArt2 = .ja ∧
    pVergWeit.exAntePrimaerSchutzArt6Abs1 = .ja ∧
    pVergWeit.haftungsausschlussMeldungArt21Abs2Und7 = .ja ∧
    pVergWeit.haftungsausschlussBeschaffungArt21Abs3 = .ja ∧
    pVergStreng.objektivInAnwendungsbereichArt2 = .nein ∧
    pVergStrengOffen.objektivInAnwendungsbereichArt2 = .offen ∧
    pIso.objektivInAnwendungsbereichArt2 = .nein ∧
    pIso.exAntePrimaerSchutzArt6Abs1 = .ja ∧
    pOffen.objektivInAnwendungsbereichArt2 = .offen ∧
    pMit.istPrimaererHinweisgeberArt4 = false ∧
    pMit.istAbgeleiteterSchutzArt4Abs4 = true ∧
    pMit.exAntePrimaerSchutzArt6Abs1 = .nein ∧
    pJur.istPrimaererHinweisgeberArt4 = false ∧
    pJur.istAbgeleiteterSchutzArt4Abs4 = true ∧
    pJur.exAntePrimaerSchutzArt6Abs1 = .nein := by
  decide

/-- **Live-Beweis Brücke 5B (NZIA × DSGVO Art. 17 & EUDPR Art. 19):**
    * **Reallabor-Aufsichtsdaten (nationale Behörde, Art. 33)**: Solange Aufbewahrung/Aufsicht
      erforderlich (`some true`) → DSGVO Art. 17 sperrt (`.nein`); nach Abschluss ohne
      Aufbewahrungs- oder Rechtsanspruchsbedarf → `.ja`; bei ungeklärten Rechtsansprüchen (`none`)
      ehrlich `.offen`; bei rein juristischen Daten (`some false`) → `.nein`.
    * **Kommissionsregister strategischer Projekte (Art. 14 Abs. 9)**: Zuständig ist die
      Europäische Kommission → **DSGVO Art. 17 = `.nein`**, stattdessen **EUDPR Art. 19 = `.ja`**! -/
theorem bruecke5b_nzia_dsgvo_eudpr_live :
    let reallaborAktiv : NziaDatenschutzLoeschungsLage :=
      { datenKategorie := .reallaborAufsichtsdatenArt33
        personenbezogeneDatenNatuerlicherPerson := some true
        zweckNichtMehrNotwendigArt17Abs1a := some true
        gesetzlicheAufbewahrungOderOeffentlicheAufgabeArt17Abs3b := some true
        fuerRechtsanspruecheErforderlichArt17Abs3e := some false }
    let reallaborBeendet : NziaDatenschutzLoeschungsLage :=
      { reallaborAktiv with gesetzlicheAufbewahrungOderOeffentlicheAufgabeArt17Abs3b := some false }
    let reallaborRechtsanspruchOffen : NziaDatenschutzLoeschungsLage :=
      { reallaborBeendet with fuerRechtsanspruecheErforderlichArt17Abs3e := none }
    let reallaborJuristischePerson : NziaDatenschutzLoeschungsLage :=
      { reallaborBeendet with personenbezogeneDatenNatuerlicherPerson := some false }
    let kommissionRegister : NziaDatenschutzLoeschungsLage :=
      { reallaborBeendet with datenKategorie := .kommissionRegisterStrategischArt14Abs9 }
    (pruefeNziaDatenschutzLoeschung reallaborAktiv).dsgvoArt17LoeschungAnspruch = .nein ∧
    (pruefeNziaDatenschutzLoeschung reallaborBeendet).dsgvoArt17LoeschungAnspruch = .ja ∧
    (pruefeNziaDatenschutzLoeschung reallaborRechtsanspruchOffen).dsgvoArt17LoeschungAnspruch = .offen ∧
    (pruefeNziaDatenschutzLoeschung reallaborJuristischePerson).dsgvoArt17LoeschungAnspruch = .nein ∧
    (pruefeNziaDatenschutzLoeschung kommissionRegister).regime = .eudprArt19Kommission ∧
    (pruefeNziaDatenschutzLoeschung kommissionRegister).dsgvoArt17LoeschungAnspruch = .nein ∧
    (pruefeNziaDatenschutzLoeschung kommissionRegister).eudprArt19LoeschungAnspruch = .ja := by
  decide

/-! ## Gesamt-Stichtagssynopse der NZIA (2024–2030) -/

/-- Schwach monotone Chronologie aller gesetzlichen NZIA-Schlüsselstichtage (`29. 6. 2024` bis
    `31. 12. 2030`): streng ansteigend zwischen den 13 distinkten Terminen; zwei gesetzliche
    Stichtagspaare fallen auf denselben Kalendertag (`30. 12. 2024` und `30. 3. 2025`). -/
theorem stichtagSynopseNZIA :
    stichtagInkrafttretenUndGeltung < stichtagMeldungOelGasProduzenten ∧
    stichtagMeldungOelGasProduzenten < stichtagZentraleKontaktstellen ∧
    stichtagZentraleKontaktstellen = stichtagCo2DatenTransparenz ∧
    stichtagCo2DatenTransparenz < stichtagLeitlinienArt13 ∧
    stichtagLeitlinienArt13 < stichtagReallaboreUndDurchfuehrungsakte ∧
    stichtagReallaboreUndDurchfuehrungsakte = stichtagAnhangDelegierterAkt ∧
    stichtagReallaboreUndDurchfuehrungsakte < stichtagCo2Beitragsplaene ∧
    stichtagCo2Beitragsplaene < stichtagAuktionenUndInterventionen ∧
    stichtagAuktionenUndInterventionen < stichtagVergabeVollgeltungUndCo2Sanktionen ∧
    stichtagVergabeVollgeltungUndCo2Sanktionen < stichtagUeberwachungsbericht ∧
    stichtagUeberwachungsbericht < stichtagCo2MarktBewertung ∧
    stichtagCo2MarktBewertung < stichtagCo2BefreiungUndAuktionsBewertung ∧
    stichtagCo2BefreiungUndAuktionsBewertung < stichtagGesamtbewertungArt46 ∧
    stichtagGesamtbewertungArt46 < stichtagCo2Ziel2040UndUngleichgewicht ∧
    stichtagCo2Ziel2040UndUngleichgewicht < stichtagZielhorizont2030 := by
  decide

end EuLawLean.NZIA
