import EuLawLean.NZIA.GeltungBenchmarksUndStrategischeProjekte

/-!
# Netto-Null-Industrie-Verordnung — NZIA (VO (EU) 2024/1735): CO2-Speicherung, Vergabe, Auktionen, öffentliche Interventionen, Akademien und Reallabore

Rechtsakte und Fassungen:
* **Verordnung (EU) 2024/1735 (NZIA)**, konsolidierte Fassung vom 17. 8. 2025 (`02024R1735-20250817`)
  sowie Amtsblatt-Erstfassung vom 13. 6. 2024 (`32024R1735`).
* **Delegierte Verordnung (EU) 2025/1477** der Kommission vom 21. Mai 2025 zur Ergänzung des
  Art. 23 NZIA (Befreiungsschwellen, anteilige Berechnung und Fortschrittsberichte, `32025R1477`).
* **Durchführungsverordnung (EU) 2025/1176** der Kommission vom 23. Mai 2025 zur Präzisierung der
  Vorqualifikations- und Zuschlagskriterien bei Auktionen nach Art. 26 NZIA (`32025R1176`).
* **Durchführungsverordnung (EU) 2025/1178** der Kommission vom 23. Mai 2025 über die Liste der
  Endprodukte und wichtigsten spezifischen Bauteile für die Resilienzbewertung nach Art. 29 Abs. 2
  NZIA (`32025R1178`, Geltung ab `30. 12. 2025`).
* **Durchführungsverordnung (EU) 2026/718** der Kommission vom 20. März 2026 über verbindliche
  Mindestanforderungen an die ökologische Nachhaltigkeit bei der Vergabe öffentlicher Aufträge
  nach Art. 25 Abs. 5 NZIA (`32026R0718`, Geltung ab `30. 6. 2026`).

Modellierte Kernbestimmungen (Art. 20–34, 49):
1. **Unionsziel CO2-Injektionskapazität und anteilige Beiträge der Öl- und Gasproduzenten (Art. 20–24 & DelVO (EU) 2025/1477):**
   * Unionsziel von mindestens `50 Mio. t CO2/Jahr` bis 2030 in nach `RL 2009/31/EG` genehmigten
     Speicherstätten ohne tertiäre Kohlenwasserstoffförderung (`Art. 20 Abs. 1`) mit mindestens
     `5 Jahren` Betriebsauslegung (`Art. 20 Abs. 2`).
   * **Befreiungsschwelle (`DelVO (EU) 2025/1477` Art. 3 Abs. 1):** Ausgenommen sind Inhaber einer
     `RL 94/22/EG`-Genehmigung, die vom `1. 1. 2020` bis `31. 12. 2023` weniger als `610 kt`
     Rohöläquivalent gefördert haben und unter die `5 %`-Bedingung fallen — mit beiden
     Auslegungslesarten (`LesartDelVo1477Art3FuenfProzent`: Einzelschwelle vs. Gesamtschwelle aller
     Ausgenommenen nach ErwG 5). Exakte ganzzahlige pro-rata-Formel (`DelVO (EU) 2025/1477` Art. 4 Abs. 2).
   * Mitgliedstaatliche Befreiung (`Art. 23 Abs. 7–9`: Antrag vor Ende 2027, lokale FID-gesicherte
     Injektionskapazität übersteigt die Summe der individuellen Beiträge; Doppelzählungssperre in
     `Art. 23 Abs. 9` mit beiden Lesarten `bereitsInSummeEnthalten` vs. `additiv`) sowie
     **Sanktions-Verweislücke in `Art. 23 Abs. 13`** (verpflichtet Mitgliedstaaten bis `30. 6. 2026`
     zu Sanktionen nur für „Verstöße … gegen ihre Verpflichtungen nach Absatz 3“, obwohl Abs. 3
     nur eine Angabe der Kommission regelt und Abs. 4/Abs. 6 ungenannt bleiben — drei
     Auslegungslesarten explizit modelliert!).
2. **Öffentliche Auftragsvergabe (Art. 25, Art. 49 Abs. 3, DVO (EU) 2025/1178 & DVO (EU) 2026/718):**
   * Anwendungsbereich (`Art. 25 Abs. 1 & 7`): Vergaben nach `RL 2014/23/EU`, `2014/24/EU`,
     `2014/25/EU` für Technologien nach `Art. 4 Abs. 1 Buchst. a–k`.
   * **Übergangsregelung `Art. 49 Abs. 3` (bis `30. 6. 2026`)** mit beiden syntaktischen Lesarten
     (`kumulativ` vs. `alternativ` für zentrale Beschaffungsstellen und `≥ 25 Mio. EUR`) sowie
     Befund zum **leergelaufenen Übergangsfenster**: `DVO (EU) 2026/718` (erlassen `20. 3. 2026`,
     fast ein Jahr nach dem gesetzlichen Stichtag `30. 3. 2025`) gilt erst ab `30. 6. 2026` und
     regelt ausschließlich Windkraft-Rotorblätter (`≥ 70 %` Recyclingquote, eingebunden in
     `angebotErfuelltDvo718WindAnforderung`).
   * **Resilienz-Auslöser (`Art. 25 Abs. 7 UAbs. 2`)**: `> 50 %` Lieferanteil eines einzelnen
     Drittlands **oder** `≥ 40 %` bei durchschnittlich `≥ 10 Prozentpunkten` Anstieg in zwei
     aufeinanderfolgenden Jahren → `≤ 50 %`-Wertdeckel (Endprodukt und wichtigste Bauteile) sowie
     anteilige Vertragsstrafe von mindestens `10 %` (`Art. 25 Abs. 7 Buchst. d`), vorbehaltlich des
     GPA- und Handelsabkommen-Vorbehalts (`Art. 25 Abs. 8`). `Art. 49 Abs. 4` gilt **nicht** für
     `Art. 25 Abs. 7` (maßgeblich ist die ausdrückliche Kommissionsfeststellung nach `Art. 29 Abs. 2`,
     die sich praktisch auf die ab `30. 12. 2025` geltende `DVO (EU) 2025/1178` Art. 2 stützt).
   * **Ausnahme-Asymmetrie (`Art. 25 Abs. 9–10` vs. `Art. 25 Abs. 11`)**: `Art. 25 Abs. 9` erlaubt
     die **Abwahl per Beschluss** (`ausnahmeBeschlossenArt25Abs9 : Option Bool := none`) bei
     Vorliegen eines Grundes nach Buchst. a–c (einschließlich technischer Inkompatibilität und der
     `> 20 %`-Kostenvermutung nach Abs. 10) ausdrücklich nur für `Absätze 1 bis 4`, **nicht** für
     den Resilienzbeitrag nach `Absatz 7` (dort greift erst ein Beschluss nach `Absatz 11` nach
     erfolgloser Erstausschreibung ohne geeignete Angebote!).
3. **Auktionen für erneuerbare Energien (Art. 26 & DVO (EU) 2025/1176):**
   * Geltung ab `30. 12. 2025` (`Art. 49 Abs. 4`); obligatorische Vorqualifikation (`Art. 26 Abs. 1
     Buchst. a`), Nachhaltigkeit und Resilienz (`Art. 26 Abs. 1 Buchst. b & Abs. 2`), Gewichtung
     als Zuschlagskriterium (`≥ 5 %` je Kriterium, `15 %–30 %` kombiniert, `Art. 26 Abs. 4`),
     mitgliedstaatliche Jahres-Volumenquote (`≥ 30 %` des bereinigten jährlichen Auktionsvolumens
     **oder** `≥ 6 GW` pro MS und Jahr, `Art. 26 Abs. 7`, mit `≤ 10 MW`-Berechnungsausnahme nach
     `Art. 26 Abs. 10 Satz 1` im Nenner; Einzelauktion daher über `auktionImPflichtvolumenArt26Abs7 :
     Option Bool := none` gesteuert) sowie die **fakultative `> 15 %`-Kostenausnahme**
     (`Art. 26 Abs. 5`, `msBeruftSichAufUnverhaeltnismaessigkeit : Option Bool := none`), die im
     Gegensatz zu `Art. 25 Abs. 9–10` die Abwahl des gesamten `Absatz 1` einschließlich Resilienz
     erlaubt!
   * **Sekundärrechts-Ausweitung (`DVO (EU) 2025/1176` Art. 7 vs. `Art. 26 Abs. 2`)**: Formales
     Vergleichstheorem zwischen Basisakt (`Art. 26 Abs. 2` kennt nur `> 50 %`) und `DVO (EU)
     2025/1176` Art. 7 Abs. 1–3 (`≥ 40 % + 10 Pp.`, `> 85 %`-Bauteile-Regel, `≥ 75 %`-China-Regel
     spezifisch für Onshore-Wind, Offshore-Wind und Elektrolyseure — ohne sonstige Offshore-EE und
     ohne Brennstoffzellen!).
4. **Andere Formen der öffentlichen Intervention (Art. 28):**
   * Geltung ab `30. 12. 2025` (`Art. 49 Abs. 4`; davor explizit `.nichtAnwendbarVorStichtag`),
     Pflichtstruktur nach `Art. 28 Abs. 4 UAbs. 1` (Resilienz als Pflichtbestandteil + mindestens
     eines der Kriterien a, b oder c) und Ausgleichs-Obergrenze von `5 %` bzw. `15 %` bei
     Energiearmut (`VO (EU) 2023/955`, `Art. 28 Abs. 2`).
   * **Zwei Lesarten zur Deckel-Reichweite (`Art. 28 Abs. 2`, `LesartArt28Abs2`):** `gesamtDeckel`
     (jedes Programm beruht auf dem einleitenden Teil → Gesamtdeckel) vs. `zuordnungsLesartBuchstA`
     (nur der auf einleitenden Teil und Buchst. b/c entfallende Anteil ist gedeckelt, Buchst. a
     bleibt ungedeckelt).
5. **Akademien (Art. 30–31) und Reallabore für Netto-Null-Technologien (Art. 33–34):**
   * `9-Monats`-Gleichwertigkeitsprüfung der Mitgliedstaaten (`Art. 31 Abs. 1`), Kontaktstellen für
     Reallabore bis `30. 3. 2025` (`Art. 33 Abs. 1`), zwingende sofortige Aussetzung bei
     erheblichen Gesundheits-, Sicherheits- oder Umweltrisiken (`Art. 33 Abs. 5`), fortbestehende
     Drittschadenshaftung für materielle Schäden (`Art. 33 Abs. 6`), vorrangiger KMU- und
     Start-up-Zugang (`Art. 34 Abs. 1 Buchst. a`) sowie die **Antragsrechts-Asymmetrie** zwischen
     `Art. 2 Abs. 1` (erfasst „andere innovative Technologien“) und `Art. 33 Abs. 2 Satz 2` (nennt
     beim verpflichtenden Antragsverfahren nur „innovative Netto-Null-Technologien“, gebunden an
     das Inkrafttreten der Durchführungsrechtsakte nach `Art. 33 Abs. 3`).

Nicht modelliert:
* Individuelle Unternehmensquoten im Kommissionsbeschluss `(EU) 2025/1479` (konkrete Mengenanteile
  der 44 betroffenen Öl- und Gasproduzenten werden als Parameter übergeben).
* Beihilferechtliche Einzelfallprüfung nach `Art. 107–108 AEUV` und WTO-Subventionsprüfung, auf die
  `Art. 25 Abs. 12`, `Art. 26 Abs. 1`, `Art. 28 Abs. 1` und `Art. 34 Abs. 2` unbeschadet verweisen.
* `Art. 26 Abs. 10 Satz 2` (fakultative Ausnahme unterzeichneter Auktionsvolumina von Abs. 1–5)
  und `Art. 26 Abs. 11` (Zweijahres-Quotenbestimmung für Mitgliedstaaten mit höchstens zwei
  Auktionen pro Jahr in den vorangegangenen zwei Jahren).
-/

namespace EuLawLean.NZIA

open EuLawLean

/-! ## Rechtsakt-Metadaten der Sekundärrechtsakte und Stichtage Kapitel III–VI -/

def delVO2025_1477_CO2 : Rechtsakt where
  celex := "32025R1477"
  kurz := "DelVO (EU) 2025/1477 (CO2-Beiträge)"
  titel := "Delegierte Verordnung (EU) 2025/1477 zur Ermittlung zugelassener Öl- und Gasproduzenten und Berechnung ihrer CO2-Injektionsbeiträge"
  fassung := "Amtsblattfassung vom 25. 7. 2025"

def dvo2025_1176_Auktionen : Rechtsakt where
  celex := "32025R1176"
  kurz := "DVO (EU) 2025/1176 (EE-Auktionen)"
  titel := "Durchführungsverordnung (EU) 2025/1176 zur Präzisierung der Vorqualifikations- und Zuschlagskriterien bei Auktionen"
  fassung := "Amtsblattfassung vom 18. 6. 2025"

def dvo2025_1178_ResilienzListe : Rechtsakt where
  celex := "32025R1178"
  kurz := "DVO (EU) 2025/1178 (Resilienz-Liste)"
  titel := "Durchführungsverordnung (EU) 2025/1178 hinsichtlich der Liste der Endprodukte und wichtigsten spezifischen Bauteile"
  fassung := "Amtsblattfassung vom 18. 6. 2025 (Geltung ab 30. 12. 2025)"

def dvo2026_718_VergabeNachhaltigkeit : Rechtsakt where
  celex := "32026R0718"
  kurz := "DVO (EU) 2026/718 (Vergabe-Nachhaltigkeit)"
  titel := "Durchführungsverordnung (EU) 2026/718 über Mindestanforderungen an die ökologische Nachhaltigkeit bei der Vergabe öffentlicher Aufträge"
  fassung := "Amtsblattfassung vom 23. 3. 2026 (Geltung ab 30. 6. 2026)"

/-- Art. 23 Abs. 2: Meldung der Öl- und Gasproduzenten und Fördermengen 2020–2023 (`30. September 2024`). -/
def stichtagMeldungOelGasProduzenten : DatumZahl := 20240930

/-- Art. 21 Abs. 1–2: Veröffentlichung der CO2-Speicherdaten und erster MS-Bericht (`30. Dezember 2024`). -/
def stichtagCo2DatenTransparenz : DatumZahl := 20241230

/-- Art. 25 Abs. 5, Art. 26 Abs. 3, Art. 33 Abs. 1: Gesetzliche Frist für Durchführungsrechtsakte
    und Reallabor-Kontaktstellen (`30. März 2025`). -/
def stichtagReallaboreUndDurchfuehrungsakte : DatumZahl := 20250330

/-- Art. 23 Abs. 4: Vorlage der individuellen CO2-Beitragspläne (`30. Juni 2025`). -/
def stichtagCo2Beitragsplaene : DatumZahl := 20250630

/-- Art. 49 Abs. 4: Geltungsbeginn ausschließlich für **Art. 26 und Art. 28** (`30. Dezember 2025`).
    Gesondert gilt `DVO (EU) 2025/1178` Art. 2 (Liste der Endprodukte und wichtigsten spezifischen
    Bauteile für Art. 29 Abs. 2) ebenfalls ab dem `30. Dezember 2025`. -/
def stichtagAuktionenUndInterventionen : DatumZahl := 20251230

/-- Art. 49 Abs. 3, Art. 23 Abs. 6 & 13, `DVO (EU) 2026/718` Art. 3: Ende der Übergangsbeschränkung
    für Art. 25 Abs. 1, erster CO2-Fortschrittsbericht, Sanktionsfrist und Geltungsbeginn der
    Windkraft-Mindestanforderung (`30. Juni 2026`). -/
def stichtagVergabeVollgeltungUndCo2Sanktionen : DatumZahl := 20260630

/-- Art. 20 Abs. 3 & Art. 24 Abs. 1: Erster CO2-Fortschritts- und Marktbewertungsbericht (`30. Juni 2027`). -/
def stichtagCo2MarktBewertung : DatumZahl := 20270630

/-- Art. 23 Abs. 7 Buchst. b & Art. 26 Abs. 8: Antragsfrist MS-CO2-Befreiung und erste
    Auktionsbewertung (`31. Dezember 2027`). -/
def stichtagCo2BefreiungUndAuktionsBewertung : DatumZahl := 20271231

/-- Art. 20 Abs. 5 & Art. 23 Abs. 11: Bewertung 2040-CO2-Ziel und Nachfrage-Ungleichgewicht (`31. Dezember 2028`). -/
def stichtagCo2Ziel2040UndUngleichgewicht : DatumZahl := 20281231

/-- Art. 5 Abs. 1 Buchst. a & Art. 20 Abs. 1: Zielhorizont 2030 (`31. Dezember 2030`). -/
def stichtagZielhorizont2030 : DatumZahl := 20301231

/-! ## Wörtliche Primärtext-Zitate (`02024R1735-20250817`, `32024R1735`, `32025R1477`, `32025R1176`, `32025R1178`, `32026R0718`) -/

def zitat_art20_1 : Zitat := zitat "02024R1735-20250817" "Art. 20 Abs. 1"
  "die nicht mit einer tertiären Kohlenwasserstoffförderung kombiniert werden, eine jährliche \
  Injektionskapazität von mindestens 50 Millionen Tonnen CO2 erreicht werden."

def zitat_art20_2 : Zitat := zitat "02024R1735-20250817" "Art. 20 Abs. 2"
  "Alle Speicherstätten müssen für einen Betrieb von mindestens fünf Jahren ausgelegt sein und \
  den Grundsätzen des fairen und offenen Zugangs, der transparent und diskriminierungsfrei \
  gesichert wird, im Sinne der Richtlinie 2009/31/EG entsprechen."

def zitat_art23_1_de_richtlinie : Zitat := zitat "02024R1735-20250817" "Art. 23 Abs. 1"
  "unterliegt einem individuellen Beitrag zu dem in Artikel 20 der vorliegenden Richtlinie \
  festgelegten unionsweiten Ziel für verfügbare CO2-Injektionskapazitäten."

def zitat_art23_7 : Zitat := zitat "02024R1735-20250817" "Art. 23 Abs. 7"
  "die Summe der individuellen Beiträge der in Absatz 1 des vorliegenden Artikels genannten \
  Einrichtungen im Zusammenhang mit den betreffenden Produktionstätigkeiten übersteigt"

def zitat_art23_9 : Zitat := zitat "02024R1735-20250817" "Art. 23 Abs. 9"
  "Gemäß Absatz 8 befreite Einrichtungen dürfen Vereinbarungen gemäß Absatz 5 Buchstaben b und c \
  nur für Injektionskapazitäten schließen, die den individuellen Beitrag, von dem sie befreit \
  sind, und die Summe der einzelnen Beiträge, die ausgenommen wurden, übersteigen."

def zitat_art23_13_sanktionen : Zitat := zitat "02024R1735-20250817" "Art. 23 Abs. 13"
  "Die Mitgliedstaaten legen spätestens am 30. Juni 2026 im Wege von Verwaltungsverfahren, \
  Gerichtsverfahren oder beidem Sanktionen fest, die bei Verstößen der in Artikel 23 Absatz 1 \
  genannten Einrichtungen gegen ihre Verpflichtungen nach Absatz 3 zu verhängen sind."

def zitat_delvo1477_art1_richtlinie : Zitat := zitat "32025R1477" "Art. 1 Nr. 2"
  "den Inhaber einer Genehmigung, der einem individuellen Beitrag zu dem in Artikel 20 Absatz 1 \
  der Richtlinie (EU) 2024/1735 festgelegten unionsweiten Ziel für verfügbare \
  CO2-Injektionskapazitäten unterliegt;"

def zitat_delvo1477_erwg5 : Zitat := zitat "32025R1477" "ErwG 5"
  "Bei der Festlegung des Grenzwerts für die Förderungsmengen muss zudem den KMU besondere \
  Aufmerksamkeit gelten und für eine gerechte Verteilung der ausgenommenen Injektionskapazität \
  unter den Einrichtungen gesorgt werden, die einem Beitrag unterliegen."

def zitat_delvo1477_art3_1 : Zitat := zitat "32025R1477" "Art. 3 Abs. 1"
  "Inhaber einer Genehmigung, die vom 1. Januar 2020 bis zum 31. Dezember 2023 weniger als 610 \
  Kilotonnen Rohöläquivalent Erdgas und Rohöl in der Union erzeugt haben und auf die im \
  betreffenden Zeitraum weniger als 5 % der gesamten Erdgas- und Rohölförderung in der Union \
  entfallen, sind als ausgenommene Einrichtungen zu betrachten."

def zitat_delvo1477_art4_2 : Zitat := zitat "32025R1477" "Art. 4 Abs. 2"
  "Der Prozentsatz des individuellen anteiligen Beitrags jeder Einrichtung, die einem Beitrag \
  unterliegt, wird auf der Grundlage der folgenden Formel in Kilotonnen Rohöläquivalent berechnet:"

def zitat_art25_1 : Zitat := zitat "02024R1735-20250817" "Art. 25 Abs. 1"
  "wenden öffentliche Auftraggeber und Auftraggeber verbindliche Mindestanforderungen an die \
  ökologische Nachhaltigkeit an, die in dem in Absatz 5 des vorliegenden Artikels genannten \
  Durchführungsrechtsakt festgelegt werden, wenn die in Artikel 4 Absatz 1 Buchstaben a bis k \
  dieser Verordnung aufgeführten Netto-Null-Technologien Teil der Aufträge sind"

def zitat_art25_7_ausloeser : Zitat := zitat "02024R1735-20250817" "Art. 25 Abs. 7"
  "mehr als 50 % der Lieferungen dieser spezifischen Netto-Null-Technologie oder ihrer wichtigsten \
  spezifischen Bauteile innerhalb der Union ausgemacht hat, oder hat die Kommission gemäß Artikel \
  29 Absatz 2 festgestellt, dass der Anteil der Lieferungen einer spezifischen \
  Netto-Null-Technologie oder ihrer wichtigsten spezifischen Bauteile mit Herkunft aus einem \
  Drittland innerhalb der Union in zwei aufeinanderfolgenden Jahren durchschnittlich um mindestens \
  10 Prozentpunkte gestiegen ist und mindestens 40 % der Lieferungen innerhalb der Union erreicht \
  hat"

def zitat_art25_7_d : Zitat := zitat "02024R1735-20250817" "Art. 25 Abs. 7 Buchst. d"
  "eine anteilige Strafgebühr im Falle einer Nichteinhaltung der unter den Buchstaben a oder b \
  genannten Verpflichtungen in Höhe von mindestens 10 % des Werts der spezifischen \
  Netto-Null-Technologien des Auftrags gemäß diesem Absatz zu zahlen."

def zitat_art25_8_gpa : Zitat := zitat "02024R1735-20250817" "Art. 25 Abs. 8"
  "wenden die öffentlichen Auftraggeber und Auftraggeber die Anforderungen der Absatzes 7 \
  Unterabsatz 2 Buchstaben a bis d nicht an, wenn die spezifische Netto-Null-Technologie oder ihre \
  wichtigsten spezifischen Bauteile aus Bezugsquellen stammen, die Unterzeichner dieser \
  Übereinkünfte sind."

def zitat_art25_9 : Zitat := zitat "02024R1735-20250817" "Art. 25 Abs. 9"
  "Öffentliche Auftraggeber und Auftraggeber können ausnahmsweise beschließen, die Absätze 1 bis 4 \
  nicht anzuwenden, wenn"

def zitat_art25_9_c : Zitat := zitat "02024R1735-20250817" "Art. 25 Abs. 9 Buchst. c"
  "deren Anwendung den öffentlichen Auftraggeber oder den Auftraggeber dazu zwingen würde, \
  Ausrüstungen anzuschaffen, die unverhältnismäßig hohe Kosten verursachen würden, oder zu \
  technischer Inkompatibilität bei Betrieb und Wartung führen würde."

def zitat_art25_10_kosten : Zitat := zitat "02024R1735-20250817" "Art. 25 Abs. 10"
  "Kostenunterschiede, die auf der Grundlage von objektiven und transparenten Daten auf über 20 % \
  geschätzt werden, können von öffentlichen Auftraggebern und Auftraggebern als unverhältnismäßig \
  angesehen werden."

def zitat_art25_11_resilienz : Zitat := zitat "02024R1735-20250817" "Art. 25 Abs. 11"
  "Hat die Anwendung des Beitrags zur Resilienz gemäß Absatz 7 dieses Artikels dazu geführt, dass \
  bei einem Verfahren zur Vergabe öffentlicher Aufträge keine geeigneten Angebote oder keine \
  geeigneten Teilnahmeanträge eingereicht wurden"

def zitat_art26_1 : Zitat := zitat "02024R1735-20250817" "Art. 26 Abs. 1"
  "Für die in Artikel 4 Absatz 1 Buchstaben a bis j aufgeführten Technologien, bei denen es sich \
  um Technologien für erneuerbare Energien handelt, nehmen die Mitgliedstaaten bei der Gestaltung \
  von Auktionen für die Nutzung von Energie aus erneuerbaren Quellen Folgendes auf:"

def zitat_art26_2_uabs2 : Zitat := zitat "02024R1735-20250817" "Art. 26 Abs. 2"
  "Auktionen tragen zur Resilienz unter Berücksichtigung des Anteils der Netto-Null-Technologie \
  oder ihrer wichtigsten spezifischen Bauteile bei, die aus einem Drittland stammen, auf den mehr \
  als 50 % der Lieferungen dieser spezifischen Netto-Null-Technologie oder ihrer wichtigsten \
  spezifischen Bauteile innerhalb der Union entfallen."

def zitat_art26_4 : Zitat := zitat "02024R1735-20250817" "Art. 26 Abs. 4"
  "eine Mindestgewichtung in Höhe von 5 % und eine kombinierte Gewichtung zwischen 15 % und 30 % \
  der Zuschlagskriterien zu."

def zitat_art26_5_kosten : Zitat := zitat "02024R1735-20250817" "Art. 26 Abs. 5"
  "Kostenunterschiede, die auf der Grundlage von objektiven und überprüfbaren Daten auf über 15 % \
  je Auktion geschätzt werden, können von den Mitgliedstaaten als unverhältnismäßig angesehen \
  werden."

def zitat_art26_7 : Zitat := zitat "02024R1735-20250817" "Art. 26 Abs. 7"
  "Die Absätze 1 bis 5 gelten für mindestens 30 % des jährlichen Auktionsvolumens pro \
  Mitgliedstaat oder alternativ für mindestens 6 Gigawatt pro Jahr und Mitgliedstaat."

def zitat_art26_10 : Zitat := zitat "02024R1735-20250817" "Art. 26 Abs. 10"
  "Bei der Berechnung des jährlichen Auktionsvolumens pro Mitgliedstaat können Auktionen für \
  Anlagen mit einer maximalen Projektgröße von 10 MW ausgenommen werden."

def zitat_art28_2 : Zitat := zitat "02024R1735-20250817" "Art. 28 Abs. 2"
  "aufgrund der Anwendung der in Absatz 4 Unterabsatz 1 einleitender Teil und Buchstaben b, und c \
  des vorliegenden Artikels genannten Kriterien gewährt wird, darf 5 % der Kosten des \
  Netto-Null-Technologie-Endprodukts für den Verbraucher nicht übersteigen, mit Ausnahme von \
  Programmen für Bürgerinnen und Bürger, die in Energiearmut"

def zitat_art28_4 : Zitat := zitat "02024R1735-20250817" "Art. 28 Abs. 4"
  "Grundlage für den Beitrag anderer Formen der öffentlichen Intervention zu Nachhaltigkeit und \
  Resilienz ist ihr Beitrag zur Resilienz unter Berücksichtigung des Anteils der \
  Netto-Null-Technologie oder ihrer wichtigsten spezifischen Bauteile, die aus einem Drittland \
  stammen, auf den mehr als 50 % der Lieferungen dieser spezifischen Netto-Null-Technologie \
  innerhalb der Union entfallen; und mindestens eines der folgenden Kriterien:"

def zitat_art33_2 : Zitat := zitat "02024R1735-20250817" "Art. 33 Abs. 2"
  "auf Antrag eines Unternehmens, einer Organisation oder eines Konsortiums ein, das/die \
  innovative Netto-Null-Technologien entwickelt"

def zitat_art33_3 : Zitat := zitat "02024R1735-20250817" "Art. 33 Abs. 3"
  "Die Regelungen und Bedingungen für die Einrichtung und den Betrieb der Reallabore für \
  Netto-Null-Technologien gemäß Absatz 2 werden im Wege von Durchführungsrechtsakten erlassen."

def zitat_art33_5 : Zitat := zitat "02024R1735-20250817" "Art. 33 Abs. 5"
  "zu einer sofortigen Aussetzung des Entwicklungs- und Testverfahrens führen, bis dieses Risiko \
  minimiert worden ist."

def zitat_art33_6_haftung : Zitat := zitat "02024R1735-20250817" "Art. 33 Abs. 6"
  "Die am Reallabor für Netto-Null-Technologien Beteiligten bleiben nach den geltenden \
  Haftungsvorschriften der Union und der Mitgliedstaaten für materielle Schäden haftbar, die \
  Dritten aus der Testung im Reallabor für Netto-Null-Technologien entstehen."

def zitat_art49_3 : Zitat := zitat "02024R1735-20250817" "Art. 49 Abs. 3"
  "Bis zum 30. Juni 2026 gilt Artikel 25 Absatz 1 nur für Aufträge, die von zentralen \
  Beschaffungsstellen im Sinne des Artikels 2 Absatz 1 Nummer 16 der Richtlinie 2014/24/EU und \
  Artikel 2 Absatz 1 Nummer 12 der Richtlinie 2014/25/EU geschlossen werden, und für Aufträge, \
  deren Wert 25 Mio. EUR oder mehr beträgt."

def zitat_art49_4 : Zitat := zitat "02024R1735-20250817" "Art. 49 Abs. 4"
  "Die Artikel 26 und 28 gelten ab dem 30. Dezember 2025."

def zitat_oj_erwg77_uebergang : Zitat := zitat "32024R1735" "ErwG 77"
  "sollte die Anwendung der einschlägigen Bestimmungen dieser Verordnung für öffentliche Käufer, \
  die keine zentralen Beschaffungsstellen sind, und für Aufträge mit einem Wert von unter \
  25 Mio. EUR um zwei Jahre verschoben werden."

def zitat_oj_art23_11_vor_berichtigung : Zitat := zitat "32024R1735" "Art. 23 Abs. 11"
  "auf der Grundlage der in Artikel 42 Absatz 1 Buchstabe c und Artikel 42 Absatz 8 genannten \
  Berichte"

def zitat_cons_art23_11_nach_berichtigung : Zitat := zitat "02024R1735-20250817" "Art. 23 Abs. 11"
  "auf der Grundlage der in Artikel 42 Absatz 1 Buchstabe d und Artikel 42 Absatz 7 genannten \
  Berichte"

def zitat_dvo1176_art7_1 : Zitat := zitat "32025R1176" "Art. 7 Abs. 1"
  "in zwei aufeinanderfolgenden Jahren um durchschnittlich mindestens 10 Prozentpunkte gestiegen \
  sind und mindestens 40 % der Lieferungen innerhalb der Union erreichen"

def zitat_dvo1176_art7_3 : Zitat := zitat "32025R1176" "Art. 7 Abs. 3"
  "mindestens 75 % der Endprodukte, die Teil des Gebots sind, die in Absatz 1 festgelegten \
  Anforderungen in Bezug auf Endprodukte und die wichtigsten spezifischen Bauteile, die aus der \
  Volksrepublik China stammen oder dort montiert wurden, erfüllen."

def zitat_dvo1178_art2 : Zitat := zitat "32025R1178" "Art. 2"
  "Sie gilt ab dem 30. Dezember 2025."

def zitat_dvo718_art2_1 : Zitat := zitat "32026R0718" "Art. 2 Abs. 1"
  "Die Rotorblätter von Windkraftanlagen für Onshore- und Offshore-Windkrafttechnologien müssen \
  eine Recyclingquote von mindestens 70 % aufweisen."

def zitat_dvo718_erwg3 : Zitat := zitat "32026R0718" "ErwG 3"
  "sodass die Frist nicht eingehalten werden konnte."

def zitat_dvo718_art3 : Zitat := zitat "32026R0718" "Art. 3"
  "Sie gilt ab dem 30. Juni 2026."

/-! ## Kapitel III (Art. 20–24 & DelVO (EU) 2025/1477): CO2-Injektionskapazität und Beiträge -/

/-- Art. 20 Abs. 1: Unionsweites jährliches CO2-Injektionsziel bis 2030 (`50 Mio. Tonnen/Jahr`). -/
def co2Ziel2030MioTonnen : Nat := 50

/-- Art. 20 Abs. 2: Mindest-Auslegungsbetriebsdauer jeder Speicherstätte (`5 Jahre`). -/
def co2SpeicherMindestBetriebJahre : Nat := 5

/-- `DelVO (EU) 2025/1477` Art. 3 Abs. 1: Mengenschwelle in Kilotonnen Rohöläquivalent (`610 kt`)
    für den Referenzzeitraum `1. 1. 2020` bis `31. 12. 2023`. -/
def schwelleOelGasBefreiungKt : Nat := 610

/-- `DelVO (EU) 2025/1477` Art. 3 Abs. 1: Anteilsschwelle an der gesamten EU-Öl- und Gasförderung
    in Basispunkten (`500 bp = 5,00 %`). -/
def schwelleOelGasBefreiungAnteilBp : Nat := 500

/-- Prüft, ob eine CO2-Speicherstätte zum 50-Mio.-t-Unionsziel nach **Art. 20 Abs. 1–2** beiträgt. -/
structure Co2SpeicherstaetteLageArt20 where
  inUnionOderAwzOderFestlandsockel : Bool
  genehmigtNachRl2009_31 : Option Bool := none
  kombiniertMitTertiaererFoerderungEor : Bool := false
  ausgelegtFuerBetriebJahre : Nat
  fairerOffenerZugangGesichert : Option Bool := none
deriving DecidableEq, Repr

def zaehltFuerCo2UnionszielArt20 (s : Co2SpeicherstaetteLageArt20) : Ergebnis :=
  if !s.inUnionOderAwzOderFestlandsockel ||
     s.kombiniertMitTertiaererFoerderungEor ||
     s.ausgelegtFuerBetriebJahre < co2SpeicherMindestBetriebJahre then
    .nein
  else
    ergebnisUnd (optionBoolZuErgebnis s.genehmigtNachRl2009_31)
      (optionBoolZuErgebnis s.fairerOffenerZugangGesichert)

theorem zaehltFuerCo2UnionszielArt20_monoton (s₁ s₂ : Co2SpeicherstaetteLageArt20)
    (heq :
      s₁.inUnionOderAwzOderFestlandsockel = s₂.inUnionOderAwzOderFestlandsockel ∧
      s₁.kombiniertMitTertiaererFoerderungEor = s₂.kombiniertMitTertiaererFoerderungEor ∧
      s₁.ausgelegtFuerBetriebJahre = s₂.ausgelegtFuerBetriebJahre)
    (hg : optionBoolInfoLe s₁.genehmigtNachRl2009_31 s₂.genehmigtNachRl2009_31)
    (hz : optionBoolInfoLe s₁.fairerOffenerZugangGesichert s₂.fairerOffenerZugangGesichert) :
    ergebnisInfoLe (zaehltFuerCo2UnionszielArt20 s₁) (zaehltFuerCo2UnionszielArt20 s₂) := by
  rcases heq with ⟨hu, heor, hj⟩
  unfold zaehltFuerCo2UnionszielArt20
  rw [hu, heor, hj]
  split
  · exact ergebnisInfoLe_refl _
  · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hg) (optionBoolZuErgebnis_monoton hz)

/-- **Auslegungslesart zur `5 %`-Bedingung in `DelVO (EU) 2025/1477` Art. 3 Abs. 1:**
    Nach `Art. 3 Abs. 1` sind Inhaber einer `RL 94/22/EG`-Genehmigung ausgenommen, die 2020–2023
    weniger als `610 kt` Rohöläquivalent gefördert haben *„und auf die im betreffenden Zeitraum
    weniger als 5 % der gesamten Erdgas- und Rohölförderung in der Union entfallen“* (EN *„which
    represent a total production … accounting for less than 5 %“*, FR *„dont la production totale …
    représente moins de 5 %“*).
    Als Einzelschwelle pro Einrichtung wäre die `5 %`-Bedingung neben `610 kt` praktisch redundant;
    `ErwG 5` (*„gerechte Verteilung der ausgenommenen Injektionskapazität“*) spricht für eine
    Gesamtschwelle über alle ausgenommenen Einrichtungen. -/
inductive LesartDelVo1477Art3FuenfProzent where
  /-- Einzelschwellen-Lesart: Jede einzelne Einrichtung muss sowohl `< 610 kt` als auch `< 5 %`
      (`< 500 bp`) der gesamten EU-Förderung aufweisen. -/
  | einzelSchwelleProEinrichtung
  /-- Gesamtschwellen-Lesart (ErwG 5): Die Gesamtheit aller nach `< 610 kt` ausgenommenen
      Einrichtungen darf zusammen weniger als `5 %` (`< 500 bp`) der gesamten EU-Förderung ausmachen. -/
  | gesamtSchwelleAllerAusgenommenenErwg5
deriving DecidableEq, Repr

/-- **DelVO (EU) 2025/1477 Art. 3 Abs. 1:** Ist ein Inhaber einer Genehmigung nach `RL 94/22/EG`
    als **ausgenommene Einrichtung** von der CO2-Beitragspflicht befreit? -/
def istAusgenommeneEinrichtungArt23
    (lesart : LesartDelVo1477Art3FuenfProzent)
    (foerderungEinrichtungKt : Nat)
    (einzelAnteilEuGesamtBp : Nat)
    (summeAusgenommenerAnteilEuGesamtBp : Nat) : Bool :=
  foerderungEinrichtungKt < schwelleOelGasBefreiungKt &&
  match lesart with
  | .einzelSchwelleProEinrichtung =>
    einzelAnteilEuGesamtBp < schwelleOelGasBefreiungAnteilBp
  | .gesamtSchwelleAllerAusgenommenenErwg5 =>
    summeAusgenommenerAnteilEuGesamtBp < schwelleOelGasBefreiungAnteilBp

/-- Exakte ganzzahlige pro-rata-Berechnung des individuellen Jahresbeitrags in **Kilotonnen CO2/Jahr**
    (`50 000 kt = 50 Mio. t`) gemäß **`DelVO (EU) 2025/1477` Art. 4 Abs. 2** (Abrundung auf ganze kt;
    bei `summeBeitragspflichtigerKt = 0` gleich `0`). -/
def individuellerCo2BeitragKtProJahr
    (foerderungEinrichtungKt : Nat) (summeBeitragspflichtigerKt : Nat) : Nat :=
  if summeBeitragspflichtigerKt = 0 then
    0
  else
    (foerderungEinrichtungKt * 50_000) / summeBeitragspflichtigerKt

/-- **Art. 23 Abs. 7–8:** Prüft, ob ein Mitgliedstaat die Befreiung der in seinem Hoheitsgebiet
    tätigen Öl- und Gasproduzenten beantragen kann (`Antrag vor Ende 2027` und lokale FID-gesicherte
    Speicherkapazität übersteigt strikt die Summe der individuellen Beiträge). -/
def msBefreiungZulaessigArt23Abs7
    (antragsDatum : DatumZahl)
    (lokaleGenehmigteFidKapazitaetKt : Nat)
    (summeIndividuellerBeitraegeKt : Nat) : Bool :=
  antragsDatum ≤ stichtagCo2BefreiungUndAuktionsBewertung &&
  lokaleGenehmigteFidKapazitaetKt > summeIndividuellerBeitraegeKt

/-- **Auslegungslesart zur Doppelzählungs-Sperre in `Art. 23 Abs. 9`:**
    Nach `Art. 23 Abs. 9` dürfen gemäß Abs. 8 befreite Einrichtungen Vereinbarungen nach Abs. 5
    Buchst. b–c nur für Kapazitäten schließen, *„die den individuellen Beitrag, von dem sie befreit
    sind, und die Summe der einzelnen Beiträge, die ausgenommen wurden, übersteigen“*.
    Je nachdem, ob der eigene befreite Beitrag bereits in der Summe der ausgenommenen Beiträge
    enthalten ist oder gesondert addiert wird, ergeben sich unterschiedliche Schwellenwerte. -/
inductive LesartArt23Abs9BefreiteSumme where
  /-- Der eigene befreite Beitrag ist bereits Teil der Gesamtsumme aller ausgenommenen Beiträge
      (Vermeidung einer Doppelzählung des eigenen Anteils; maßgeblich ist `max eigener summe`). -/
  | bereitsInSummeEnthalten
  /-- Additiv-wörtliche Lesart: Eigener befreiter Beitrag zuzüglich einer gesonderten Summe
      weiterer ausgenommener Beiträge (`eigener + summe`). -/
  | additiv
deriving DecidableEq, Repr

/-- **Art. 23 Abs. 9 (Doppelzählungs-Sperre):** Prüft unter beiden Auslegungslesarten, ob eine
    nach Abs. 8 befreite Einrichtung eine Drittvereinbarung nach Abs. 5 Buchst. b–c schließen darf. -/
def drittvereinbarungZulaessigArt23Abs9
    (lesart : LesartArt23Abs9BefreiteSumme)
    (kapazitaetKt : Nat)
    (eigenerBefreiterBeitragKt : Nat)
    (summeAusgenommenerBeitraegeKt : Nat) : Bool :=
  match lesart with
  | .bereitsInSummeEnthalten =>
    kapazitaetKt > max eigenerBefreiterBeitragKt summeAusgenommenerBeitraegeKt
  | .additiv =>
    kapazitaetKt > eigenerBefreiterBeitragKt + summeAusgenommenerBeitraegeKt

/-- **Auslegungslesart zur Sanktions-Verweislücke in `Art. 23 Abs. 13`:**
    `Art. 23 Abs. 13` verpflichtet die Mitgliedstaaten bis `30. 6. 2026` zu Sanktionen bei
    *„Verstößen der in Artikel 23 Absatz 1 genannten Einrichtungen gegen ihre Verpflichtungen nach
    Absatz 3“* (DE/EN/FR wortgleich!).
    `Absatz 3` normiert jedoch überhaupt **keine** Pflicht der Einrichtungen (*„Die Kommission gibt
    … die Beiträge … an“*); selbst die Kernpflicht zur Bereitstellung der Injektionskapazität ergibt
    sich erst über eine teleologische Brücke zu `Absatz 1`, während Planvorlage (`Abs. 4`) und
    Jahresberichte (`Abs. 6`) ganz ungenannt bleiben. -/
inductive Art23VerstossTyp where
  /-- Nichterfüllung des nach Art. 23 Abs. 1 & 3 festgelegten individuellen Injektionsbeitrags. -/
  | nichterfuellungBeitragAbs1Und3
  /-- Nichtvorlage oder Verspätung des Plans bis 30. 6. 2025 (`Art. 23 Abs. 4`). -/
  | verstossPlanvorlageAbs4
  /-- Nichtvorlage oder Unvollständigkeit des jährlichen Fortschrittsberichts (`Art. 23 Abs. 6`). -/
  | verstossFortschrittsberichtAbs6
deriving DecidableEq, Repr

inductive LesartArt23Abs13Sanktionen where
  /-- Strenge Wortlautlesart (nulla poena / Bestimmtheitsgrundsatz): Art. 23 Abs. 3 enthält nur
      eine Angabepflicht der Kommission, keine Verpflichtung der Einrichtungen → ohne teleologische
      Brücke zu Abs. 1 greift Art. 23 Abs. 13 für keinen Verstoßtyp. -/
  | strengWoertlichAbs3OhneEinrichtungspflicht
  /-- Teleologische Kernpflicht-Lesart: Abs. 3 wird über Abs. 1 als Verweis auf die individuelle
      Injektionsbeitragspflicht gelesen; Abs. 4 (Plan) und Abs. 6 (Bericht) bleiben jedoch mangels
      Nennung sanktionsfrei. -/
  | teleologischKernpflichtAbs1UeberAbs3
  /-- Weite Effet-utile-Lesart: Neben der Kernpflicht (Abs. 1/3) gelten auch begleitende Plan-
      und Berichtspflichten (Abs. 4, Abs. 6) als sanktionsbewehrte Annex-Pflichten. -/
  | weitEffetUtileInklAbs4Und6
deriving DecidableEq, Repr

def sanktionspflichtigArt23Abs13
    (datum : DatumZahl) (lesart : LesartArt23Abs13Sanktionen) (verstoss : Art23VerstossTyp) : Bool :=
  if datum < stichtagVergabeVollgeltungUndCo2Sanktionen then
    false
  else
    match lesart, verstoss with
    | .strengWoertlichAbs3OhneEinrichtungspflicht, _ => false
    | .teleologischKernpflichtAbs1UeberAbs3, .nichterfuellungBeitragAbs1Und3 => true
    | .teleologischKernpflichtAbs1UeberAbs3, _ => false
    | .weitEffetUtileInklAbs4Und6, _ => true

theorem co2_speicherung_beidseitige_grenzen :
    -- DelVO 2025/1477 Art. 3 Abs. 1: realistischer Einzelanteil 30 bp (0,30 %) bei 609 kt vs. 610 kt;
    -- Lesarten-Divergenz bei 500 bp (5,00 %) Gesamtsumme aller Ausgenommenen (ErwG 5):
    istAusgenommeneEinrichtungArt23 .einzelSchwelleProEinrichtung 609 30 499 = true ∧
    istAusgenommeneEinrichtungArt23 .gesamtSchwelleAllerAusgenommenenErwg5 609 30 499 = true ∧
    istAusgenommeneEinrichtungArt23 .einzelSchwelleProEinrichtung 609 30 500 = true ∧
    istAusgenommeneEinrichtungArt23 .gesamtSchwelleAllerAusgenommenenErwg5 609 30 500 = false ∧
    istAusgenommeneEinrichtungArt23 .einzelSchwelleProEinrichtung 610 30 499 = false ∧
    istAusgenommeneEinrichtungArt23 .gesamtSchwelleAllerAusgenommenenErwg5 610 30 499 = false ∧
    individuellerCo2BeitragKtProJahr 1000 5000 = 10_000 ∧
    msBefreiungZulaessigArt23Abs7 20271231 5001 5000 = true ∧
    msBefreiungZulaessigArt23Abs7 20271231 5000 5000 = false ∧
    msBefreiungZulaessigArt23Abs7 20280101 5001 5000 = false ∧
    -- Art. 23 Abs. 9: P7 (250 / 100 / 200) unter beiden Lesarten + Grenzen:
    drittvereinbarungZulaessigArt23Abs9 .bereitsInSummeEnthalten 200 100 200 = false ∧
    drittvereinbarungZulaessigArt23Abs9 .bereitsInSummeEnthalten 201 100 200 = true ∧
    drittvereinbarungZulaessigArt23Abs9 .bereitsInSummeEnthalten 250 100 200 = true ∧
    drittvereinbarungZulaessigArt23Abs9 .additiv 250 100 200 = false ∧
    drittvereinbarungZulaessigArt23Abs9 .additiv 300 100 200 = false ∧
    drittvereinbarungZulaessigArt23Abs9 .additiv 301 100 200 = true ∧
    zaehltFuerCo2UnionszielArt20
      { inUnionOderAwzOderFestlandsockel := true
        genehmigtNachRl2009_31 := some true
        kombiniertMitTertiaererFoerderungEor := false
        ausgelegtFuerBetriebJahre := 4
        fairerOffenerZugangGesichert := some true } = .nein ∧
    zaehltFuerCo2UnionszielArt20
      { inUnionOderAwzOderFestlandsockel := true
        genehmigtNachRl2009_31 := some true
        kombiniertMitTertiaererFoerderungEor := false
        ausgelegtFuerBetriebJahre := 5
        fairerOffenerZugangGesichert := some true } = .ja ∧
    -- Art. 23 Abs. 13: alle drei Lesarten (streng wörtlich vs. teleologisch Abs. 1 vs. weit Abs. 4/6):
    sanktionspflichtigArt23Abs13 20260629 .teleologischKernpflichtAbs1UeberAbs3 .nichterfuellungBeitragAbs1Und3 = false ∧
    sanktionspflichtigArt23Abs13 20260630 .strengWoertlichAbs3OhneEinrichtungspflicht .nichterfuellungBeitragAbs1Und3 = false ∧
    sanktionspflichtigArt23Abs13 20260630 .teleologischKernpflichtAbs1UeberAbs3 .nichterfuellungBeitragAbs1Und3 = true ∧
    sanktionspflichtigArt23Abs13 20260630 .teleologischKernpflichtAbs1UeberAbs3 .verstossPlanvorlageAbs4 = false ∧
    sanktionspflichtigArt23Abs13 20260630 .teleologischKernpflichtAbs1UeberAbs3 .verstossFortschrittsberichtAbs6 = false ∧
    sanktionspflichtigArt23Abs13 20260630 .weitEffetUtileInklAbs4Und6 .verstossFortschrittsberichtAbs6 = true := by
  decide

/-! ## Kapitel IV (Art. 25, Art. 29, Art. 49 Abs. 3, DVO 2025/1178 & DVO 2026/718): Öffentliche Vergabe -/

/-- Art. 49 Abs. 3: Auftragswert-Schwelle im Übergangszeitraum bis `30. 6. 2026` (`25 Mio. EUR`). -/
def schwelleVergabeUebergangEur : Nat := 25_000_000

/-- Art. 25 Abs. 7 UAbs. 2: Primäre Drittlands-Abhängigkeitsschwelle (`> 50 %`). -/
def schwelleResilienzAnteilProzent : Nat := 50

/-- Art. 25 Abs. 7 UAbs. 2: Dynamische Zweitschwelle (`≥ 40 %` und `+10 Pp./Jahr` über 2 Jahre). -/
def schwelleResilienzDynamischAnteilProzent : Nat := 40
def schwelleResilienzDynamischAnstiegPp : Nat := 10

/-- Art. 25 Abs. 7 Buchst. d: Mindest-Vertragsstrafe bei Verletzung der Resilienzklausel (`10 %`). -/
def mindestStrafgebuehrResilienzProzent : Nat := 10

/-- Art. 25 Abs. 10: Unverhältnismäßiger Kostenunterschied bei der öffentlichen Vergabe (`> 20 %`). -/
def schwelleUnverhaeltnismaessigeKostenVergabeProzent : Nat := 20

/-- `DVO (EU) 2026/718` Art. 2 Abs. 1: Mindest-Recyclingquote für Windkraft-Rotorblätter (`≥ 70 %`). -/
def mindestRecyclingQuoteWindRotorblaetterProzent : Nat := 70

/-- Syntaktische Auslegungslesart für `Art. 49 Abs. 3` („nur für Aufträge, die von zentralen
    Beschaffungsstellen … geschlossen werden, **und** für Aufträge, deren Wert 25 Mio. EUR oder
    mehr beträgt“ — ebenso EN „and for contracts“ / FR „et pour les marchés“; vgl. ErwG 77). -/
inductive LesartArt49Abs3Und where
  /-- Kumulative Lesart (ErwG 77: verschoben für Nicht-ZBS UND für Aufträge `< 25 Mio. EUR`):
      Im Übergangsfenster nur ZBS-Aufträge mit Wert `≥ 25 Mio. EUR`. -/
  | kumulativZbsUnd25Mio
  /-- Alternative Lesart (zwei getrennte Mengen: alle ZBS-Aufträge ODER alle Aufträge `≥ 25 Mio. EUR`). -/
  | alternativZbsOder25Mio
deriving DecidableEq, Repr

/-- Vergaberechtliche Richtlinie nach **Art. 3 Nr. 23** und **Art. 25 Abs. 1**. -/
inductive VergabeRichtlinieArt25 where
  | konzessionen2014_23
  | klassisch2014_24
  | sektoren2014_25
  | ausserhalbVergabeRichtlinien
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung von **Art. 25 Abs. 1–4, 7–11**, **Art. 49 Abs. 3** und
    **DVO (EU) 2026/718**. -/
structure VergabeLageArt25 where
  datum : DatumZahl
  richtlinie : VergabeRichtlinieArt25
  technologie : NettoNullTechnologieArt4
  istZentraleBeschaffungsstelle : Bool
  auftragswertEur : Nat
  /-- Dient die Beschaffung der Durchführung eines über eine Art.-26-Auktion vergebenen Projekts?
      (Nach `DVO (EU) 2025/1176` ErwG 7 & `DVO (EU) 2026/718` ErwG 4 dann keine Doppelanwendung von Art. 25!) -/
  dientArt26Auktionsprojekt : Bool := false
  /-- `DVO (EU) 2026/718` Art. 2 Abs. 1: Recyclingquote der Windkraft-Rotorblätter in % (falls relevant). -/
  rotorblattRecyclingQuoteProzent : Option Nat := none
  /-- Art. 25 Abs. 9: Hat der öffentliche Auftraggeber / Auftraggeber ausnahmsweise **beschlossen**,
      die Absätze 1 bis 4 nicht anzuwenden? („können ausnahmsweise beschließen“ — Ermessensentscheidung,
      ohne `some true`/`some false` bleibt das Ergebnis bei möglichem Grund `.offen`!) -/
  ausnahmeBeschlossenArt25Abs9 : Option Bool := none
  /-- Art. 25 Abs. 9 Buchst. a: Monopol eines einzigen Wirtschaftsteilnehmers ohne vernünftige
      Alternative oder Ersatzlösung (keine künstliche Wettbewerbseinschränkung)? -/
  monopolOhneAlternativeArt25Abs9a : Option Bool := none
  /-- Art. 25 Abs. 9 Buchst. b: Erfolglose ähnliche Vorausschreibung desselben Auftraggebers
      binnen 2 Jahren ohne geeignete Angebote/Teilnahmeanträge? -/
  erfolgloseVorausschreibungArt25Abs9b : Option Bool := none
  /-- Art. 25 Abs. 9 Buchst. c Var. 2: Würde die Anwendung zu technischer Inkompatibilität bei
      Betrieb und Wartung führen? -/
  technischeInkompatibilitaetArt25Abs9c : Option Bool := none
  /-- Art. 25 Abs. 9 Buchst. c Var. 1 & Abs. 10: Geschätzter Kostenunterschied in % (`> 20 %`
      dient als Vermutungsgrundlage für unverhältnismäßig hohe Kosten, bewirkt aber erst bei
      Abwahlbeschluss nach Abs. 9 die Nichtanwendung von Abs. 1–4!). -/
  geschaetzterKostenunterschiedProzent : Option Nat := none
  /-- Art. 25 Abs. 7 UAbs. 2: Kommissionsfeststellung nach Art. 29 Abs. 2 über Drittlandsanteil (`%`)
      und durchschnittlichen 2-Jahres-Anstieg (`Pp.`). -/
  kommissionDrittlandAnteilProzent : Option Nat := none
  kommissionZweiJahresAnstiegPp : Nat := 0
  /-- Art. 25 Abs. 8: Unterliegt der Auftrag Anlage I des GPA / einer bindenden Übereinkunft und
      stammen die Produkte aus einem Unterzeichnerstaat? -/
  gpaOderHandelsabkommenBefreitArt25Abs8 : Bool := false
  /-- Art. 25 Abs. 11: Blieb eine frühere Ausschreibung *wegen* Anwendung des Abs. 7 ohne
      geeignete Angebote (Voraussetzung einer ausnahmsweisen Abwahl für die Folgevergabe)? -/
  vorangehendeAusschreibungOhneAngeboteArt25Abs11 : Bool := false
  /-- Art. 25 Abs. 11 Buchst. b: Hat der Auftraggeber daraufhin ausnahmsweise **beschlossen**,
      Absatz 7 in der Folgevergabe nicht anzuwenden? -/
  ausnahmeBeschlossenArt25Abs11 : Option Bool := none
deriving DecidableEq, Repr

/-- Prüft, ob **Art. 25 Abs. 1** am Stichtag zeitlich und persönlich nach **Art. 49 Abs. 3**
    grundsätzlich aktiviert ist (noch vor Prüfung, ob bereits ein Art.-25-Abs.-5-Durchführungsrechtsakt
    für die konkrete Technologie in Kraft ist!). -/
def art25Abs1AktivNachArt49Abs3 (lesart : LesartArt49Abs3Und) (v : VergabeLageArt25) : Bool :=
  if v.datum < stichtagInkrafttretenUndGeltung ||
     v.richtlinie == .ausserhalbVergabeRichtlinien ||
     !v.technologie.inArt25VergabeKatalog ||
     v.dientArt26Auktionsprojekt then
    false
  else if v.datum > stichtagVergabeVollgeltungUndCo2Sanktionen then
    true
  else
    -- Bis einschließlich 30. Juni 2026 greift Art. 49 Abs. 3
    match lesart with
    | .kumulativZbsUnd25Mio =>
      v.istZentraleBeschaffungsstelle && v.auftragswertEur ≥ schwelleVergabeUebergangEur
    | .alternativZbsOder25Mio =>
      v.istZentraleBeschaffungsstelle || v.auftragswertEur ≥ schwelleVergabeUebergangEur

/-- Prüft, ob mindestens ein gesetzlicher Ausnahmegrund nach **Art. 25 Abs. 9 Buchst. a–c**
    (einschließlich technischer Inkompatibilität und der `> 20 %`-Kostenvermutung nach Abs. 10)
    vorliegt. -/
def ausnahmeGrundArt25Abs9Vorliegend (v : VergabeLageArt25) : Ergebnis :=
  let grundA := optionBoolZuErgebnis v.monopolOhneAlternativeArt25Abs9a
  let grundB := optionBoolZuErgebnis v.erfolgloseVorausschreibungArt25Abs9b
  let grundCInkomp := optionBoolZuErgebnis v.technischeInkompatibilitaetArt25Abs9c
  let grundCKosten : Ergebnis :=
    match v.geschaetzterKostenunterschiedProzent with
    | none => .offen
    | some k => boolZuErgebnis (k > schwelleUnverhaeltnismaessigeKostenVergabeProzent)
  ergebnisOder (ergebnisOder grundA grundB) (ergebnisOder grundCKosten grundCInkomp)

/-- Prüft, ob eine **verbindliche Mindestanforderung an die ökologische Nachhaltigkeit** nach
    **Art. 25 Abs. 1 i. V. m. DVO (EU) 2026/718** (Stand März 2026: ausschließlich Onshore- und
    Offshore-Windkraft-Rotorblätter `≥ 70 %`, gültig erst ab `30. 6. 2026`) greift und nicht durch
    einen **Abwahlbeschluss nach Art. 25 Abs. 9–10** (`ausnahmeBeschlossenArt25Abs9 = some true`
    bei vorliegendem Grund nach Buchst. a–c) abbedungen wird.
    Der `> 20 %`-Kostenunterschied dient gemäß `Art. 25 Abs. 10` nur als Vermutungsbasis: ohne
    Abwahlbeschluss (`none`) ergibt sich bei vorliegendem oder offenem Grund ehrlich `.offen`. -/
def art25UmweltMindestanforderungVerbindlich
    (lesart : LesartArt49Abs3Und) (v : VergabeLageArt25) : Ergebnis :=
  if !art25Abs1AktivNachArt49Abs3 lesart v then
    .nein
  else if v.datum < stichtagVergabeVollgeltungUndCo2Sanktionen then
    -- DVO (EU) 2026/718 gilt erst ab 30. Juni 2026; zuvor existierte kein Art.-25-Abs.-5-Akt!
    .nein
  else if v.technologie != .windUndOffshoreEE then
    -- Stand DVO (EU) 2026/718 nur Windkraft geregelt (Batterien/Wärmepumpen/PV ausgenommen bzw. offen)
    .nein
  else
    let ausnahmeWirksam :=
      ergebnisUnd (optionBoolZuErgebnis v.ausnahmeBeschlossenArt25Abs9)
                  (ausnahmeGrundArt25Abs9Vorliegend v)
    ergebnisNicht ausnahmeWirksam

/-- Prüft den **Resilienz-Auslöser nach Art. 25 Abs. 7 UAbs. 2**:
    `> 50 %` Lieferanteil aus einem einzelnen Drittland **ODER** (`≥ 40 %` **UND** durchschnittlicher
    Anstieg `≥ 10 Pp.` in zwei aufeinanderfolgenden Jahren). -/
def resilienzAusloeserArt25Abs7Erfuellt (anteilProzent : Nat) (zweiJahresAnstiegPp : Nat) : Bool :=
  anteilProzent > schwelleResilienzAnteilProzent ||
  (anteilProzent ≥ schwelleResilienzDynamischAnteilProzent &&
   zweiJahresAnstiegPp ≥ schwelleResilienzDynamischAnstiegPp)

/-- Prüft, ob die **verbindlichen Resilienzklauseln nach Art. 25 Abs. 7 UAbs. 2 Buchst. a–d**
    aufzunehmen sind.
    * **Zeitliche Geltung (`NZ-6`):** `Art. 49 Abs. 4` gilt nur für `Art. 26 und 28`, nicht für
      `Art. 25 Abs. 7`! Maßgeblich ist die allgemeine Geltung ab `29. 6. 2024` (`Art. 49 Abs. 2`)
      sowie das Vorliegen einer Kommissionsfeststellung nach `Art. 29 Abs. 2` (die sich praktisch
      auf die ab `30. 12. 2025` geltende Liste der `DVO (EU) 2025/1178` Art. 2 stützt, hier aber
      über das explizite Eingabefeld `kommissionDrittlandAnteilProzent` abgebildet wird).
    * **Ausnahme-Asymmetrie (`Art. 25 Abs. 9–10` vs. `Abs. 7 & 11`):** Die fakultative
      Abwahlmöglichkeit per Beschluss nach `Art. 25 Abs. 9–10` (u. a. bei `> 20 %`
      Kostenunterschied) gilt ausdrücklich nur für `Absätze 1 bis 4`, **nicht** für `Absatz 7`!
      Eine Befreiung von `Absatz 7` besteht nur bei GPA- oder Handelsabkommen-Bezug (`Abs. 8`) oder
      durch ausnahmsweisen Beschluss nach erfolgloser Vorausschreibung (`Abs. 11 Buchst. b`). -/
def art25ResilienzPflichtAbs7 (v : VergabeLageArt25) : Ergebnis :=
  if v.datum < stichtagInkrafttretenUndGeltung ||
     v.richtlinie == .ausserhalbVergabeRichtlinien ||
     !v.technologie.inArt25VergabeKatalog ||
     v.dientArt26Auktionsprojekt ||
     v.gpaOderHandelsabkommenBefreitArt25Abs8 then
    .nein
  else
    let abs11Abwahl :=
      ergebnisUnd (boolZuErgebnis v.vorangehendeAusschreibungOhneAngeboteArt25Abs11)
                  (optionBoolZuErgebnis v.ausnahmeBeschlossenArt25Abs11)
    let ausloeser : Ergebnis :=
      match v.kommissionDrittlandAnteilProzent with
      | none => .offen
      | some p => boolZuErgebnis (resilienzAusloeserArt25Abs7Erfuellt p v.kommissionZweiJahresAnstiegPp)
    ergebnisUnd (ergebnisNicht abs11Abwahl) ausloeser

/-- Prüft die Mindesthöhe der anteiligen Vertragsstrafe nach **Art. 25 Abs. 7 Buchst. d** (`≥ 10 %`). -/
def strafgebuehrArt25Abs7dAusreichend (strafgebuehrProzent : Nat) : Bool :=
  strafgebuehrProzent ≥ mindestStrafgebuehrResilienzProzent

/-- Prüft die Windkraft-Rotorblatt-Recyclingquote nach **`DVO (EU) 2026/718` Art. 2 Abs. 1** (`≥ 70 %`). -/
def rotorblattRecyclingKonformDvo718 (quoteProzent : Nat) : Bool :=
  quoteProzent ≥ mindestRecyclingQuoteWindRotorblaetterProzent

/-- Prüft, ob das Angebot die verbindliche Windkraft-Mindestanforderung (`≥ 70 %` Recyclingquote
    nach **`DVO (EU) 2026/718` Art. 2 Abs. 1**) einhält, indem `v.rotorblattRecyclingQuoteProzent`
    unmittelbar mit `art25UmweltMindestanforderungVerbindlich` verknüpft wird (Kleene-Implikation:
    greift keine Pflicht → `.ja`; greift die Pflicht → Prüfung von `≥ 70 %`; bei `none` → `.offen`). -/
def angebotErfuelltDvo718WindAnforderung
    (lesart : LesartArt49Abs3Und) (v : VergabeLageArt25) : Ergebnis :=
  let verbindlich := art25UmweltMindestanforderungVerbindlich lesart v
  let quoteOk : Ergebnis :=
    match v.rotorblattRecyclingQuoteProzent with
    | none => .offen
    | some q => boolZuErgebnis (rotorblattRecyclingKonformDvo718 q)
  ergebnisOder (ergebnisNicht verbindlich) quoteOk

theorem art25UmweltMindestanforderungVerbindlich_monoton
    (lesart : LesartArt49Abs3Und) (v₁ v₂ : VergabeLageArt25)
    (heq :
      v₁.datum = v₂.datum ∧
      v₁.richtlinie = v₂.richtlinie ∧
      v₁.technologie = v₂.technologie ∧
      v₁.istZentraleBeschaffungsstelle = v₂.istZentraleBeschaffungsstelle ∧
      v₁.auftragswertEur = v₂.auftragswertEur ∧
      v₁.dientArt26Auktionsprojekt = v₂.dientArt26Auktionsprojekt)
    (hbesch : optionBoolInfoLe v₁.ausnahmeBeschlossenArt25Abs9 v₂.ausnahmeBeschlossenArt25Abs9)
    (ha : optionBoolInfoLe v₁.monopolOhneAlternativeArt25Abs9a v₂.monopolOhneAlternativeArt25Abs9a)
    (hb : optionBoolInfoLe v₁.erfolgloseVorausschreibungArt25Abs9b v₂.erfolgloseVorausschreibungArt25Abs9b)
    (hc : optionBoolInfoLe v₁.technischeInkompatibilitaetArt25Abs9c v₂.technischeInkompatibilitaetArt25Abs9c)
    (hk : optionInfoLe v₁.geschaetzterKostenunterschiedProzent v₂.geschaetzterKostenunterschiedProzent) :
    ergebnisInfoLe
      (art25UmweltMindestanforderungVerbindlich lesart v₁)
      (art25UmweltMindestanforderungVerbindlich lesart v₂) := by
  rcases heq with ⟨hd, hr, ht, hz, haw, hauk⟩
  have hact : art25Abs1AktivNachArt49Abs3 lesart v₁ = art25Abs1AktivNachArt49Abs3 lesart v₂ := by
    unfold art25Abs1AktivNachArt49Abs3
    rw [hd, hr, ht, hz, haw, hauk]
  have hkosten : ergebnisInfoLe
      (match v₁.geschaetzterKostenunterschiedProzent with
       | none => .offen
       | some k => boolZuErgebnis (k > schwelleUnverhaeltnismaessigeKostenVergabeProzent))
      (match v₂.geschaetzterKostenunterschiedProzent with
       | none => .offen
       | some k => boolZuErgebnis (k > schwelleUnverhaeltnismaessigeKostenVergabeProzent)) := by
    cases h1 : v₁.geschaetzterKostenunterschiedProzent with
    | none => exact ergebnisInfoLe_offen _
    | some k₁ =>
      cases h2 : v₂.geschaetzterKostenunterschiedProzent with
      | none => rw [h1, h2] at hk; exact False.elim hk
      | some k₂ => rw [h1, h2] at hk; subst hk; exact ergebnisInfoLe_refl _
  have hgrund : ergebnisInfoLe (ausnahmeGrundArt25Abs9Vorliegend v₁) (ausnahmeGrundArt25Abs9Vorliegend v₂) := by
    unfold ausnahmeGrundArt25Abs9Vorliegend
    apply ergebnisOder_monoton
    · exact ergebnisOder_monoton (optionBoolZuErgebnis_monoton ha) (optionBoolZuErgebnis_monoton hb)
    · exact ergebnisOder_monoton hkosten (optionBoolZuErgebnis_monoton hc)
  unfold art25UmweltMindestanforderungVerbindlich
  rw [hact, hd, ht]
  split
  · exact ergebnisInfoLe_refl _
  · split
    · exact ergebnisInfoLe_refl _
    · split
      · exact ergebnisInfoLe_refl _
      · exact ergebnisNicht_monoton (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hbesch) hgrund)

theorem art25ResilienzPflichtAbs7_monoton
    (v₁ v₂ : VergabeLageArt25)
    (heq :
      v₁.datum = v₂.datum ∧
      v₁.richtlinie = v₂.richtlinie ∧
      v₁.technologie = v₂.technologie ∧
      v₁.dientArt26Auktionsprojekt = v₂.dientArt26Auktionsprojekt ∧
      v₁.kommissionZweiJahresAnstiegPp = v₂.kommissionZweiJahresAnstiegPp ∧
      v₁.gpaOderHandelsabkommenBefreitArt25Abs8 = v₂.gpaOderHandelsabkommenBefreitArt25Abs8 ∧
      v₁.vorangehendeAusschreibungOhneAngeboteArt25Abs11 = v₂.vorangehendeAusschreibungOhneAngeboteArt25Abs11)
    (hp : optionInfoLe v₁.kommissionDrittlandAnteilProzent v₂.kommissionDrittlandAnteilProzent)
    (h11 : optionBoolInfoLe v₁.ausnahmeBeschlossenArt25Abs11 v₂.ausnahmeBeschlossenArt25Abs11) :
    ergebnisInfoLe (art25ResilienzPflichtAbs7 v₁) (art25ResilienzPflichtAbs7 v₂) := by
  rcases heq with ⟨hd, hr, ht, hauk, hanst, hgpa, h11v⟩
  unfold art25ResilienzPflichtAbs7
  rw [hd, hr, ht, hauk, hanst, hgpa, h11v]
  split
  · exact ergebnisInfoLe_refl _
  · apply ergebnisUnd_monoton
    · exact ergebnisNicht_monoton (ergebnisUnd_monoton (ergebnisInfoLe_refl _) (optionBoolZuErgebnis_monoton h11))
    · cases h1 : v₁.kommissionDrittlandAnteilProzent with
      | none => exact ergebnisInfoLe_offen _
      | some p₁ =>
        cases h2 : v₂.kommissionDrittlandAnteilProzent with
        | none => rw [h1, h2] at hp; exact False.elim hp
        | some p₂ => rw [h1, h2] at hp; subst hp; exact ergebnisInfoLe_refl _

theorem angebotErfuelltDvo718WindAnforderung_monoton
    (lesart : LesartArt49Abs3Und) (v₁ v₂ : VergabeLageArt25)
    (heq :
      v₁.datum = v₂.datum ∧
      v₁.richtlinie = v₂.richtlinie ∧
      v₁.technologie = v₂.technologie ∧
      v₁.istZentraleBeschaffungsstelle = v₂.istZentraleBeschaffungsstelle ∧
      v₁.auftragswertEur = v₂.auftragswertEur ∧
      v₁.dientArt26Auktionsprojekt = v₂.dientArt26Auktionsprojekt)
    (hbesch : optionBoolInfoLe v₁.ausnahmeBeschlossenArt25Abs9 v₂.ausnahmeBeschlossenArt25Abs9)
    (ha : optionBoolInfoLe v₁.monopolOhneAlternativeArt25Abs9a v₂.monopolOhneAlternativeArt25Abs9a)
    (hb : optionBoolInfoLe v₁.erfolgloseVorausschreibungArt25Abs9b v₂.erfolgloseVorausschreibungArt25Abs9b)
    (hc : optionBoolInfoLe v₁.technischeInkompatibilitaetArt25Abs9c v₂.technischeInkompatibilitaetArt25Abs9c)
    (hk : optionInfoLe v₁.geschaetzterKostenunterschiedProzent v₂.geschaetzterKostenunterschiedProzent)
    (hq : optionInfoLe v₁.rotorblattRecyclingQuoteProzent v₂.rotorblattRecyclingQuoteProzent) :
    ergebnisInfoLe
      (angebotErfuelltDvo718WindAnforderung lesart v₁)
      (angebotErfuelltDvo718WindAnforderung lesart v₂) := by
  unfold angebotErfuelltDvo718WindAnforderung
  apply ergebnisOder_monoton
  · exact ergebnisNicht_monoton
      (art25UmweltMindestanforderungVerbindlich_monoton lesart v₁ v₂ heq hbesch ha hb hc hk)
  · cases h1 : v₁.rotorblattRecyclingQuoteProzent with
    | none => exact ergebnisInfoLe_offen _
    | some q₁ =>
      cases h2 : v₂.rotorblattRecyclingQuoteProzent with
      | none => rw [h1, h2] at hq; exact False.elim hq
      | some q₂ => rw [h1, h2] at hq; subst hq; exact ergebnisInfoLe_refl _

/-- **Formaler Beweis der zentralen Art.-25-Befunde und aller Schwellenwerte:**
    1. **Leergelaufenes Übergangsfenster (`Art. 49 Abs. 3` × `DVO (EU) 2026/718`):** Selbst für
       einen 30-Mio.-EUR-Windkraftauftrag einer zentralen Beschaffungsstelle am `29. 6. 2026` ist
       `art25Abs1AktivNachArt49Abs3 = true`, aber `art25UmweltMindestanforderungVerbindlich = .nein`,
       weil `DVO (EU) 2026/718` erst am `30. 6. 2026` gilt!
    2. **Kostenausnahme-Asymmetrie (`Art. 25 Abs. 9–10` vs. `Abs. 7 & 11`):** Ein geschätzter
       Kostenunterschied von `21 %` (`> 20 %`) erlaubt die **Abwahl per Beschluss**
       (`ausnahmeBeschlossenArt25Abs9 := some true` → Abs. 1–4 `.nein`; ohne Beschluss `none` →
       ehrlich `.offen`!), lässt aber die **Resilienzpflicht nach Art. 25 Abs. 7 unberührt (`.ja`)**!
       Ebenso erlaubt technische Inkompatibilität (`Buchst. c Var. 2`) eine Abwahl per Beschluss
       auch bei `≤ 20 %` Kostenunterschied (und ohne deren Ausschluss bleibt `20 %` `.offen`).
    3. **Keine Art.-49-Abs.-4-Datumssperre für `Art. 25 Abs. 7` (`NZ-6`):** Bei vorliegender
       Kommissionsfeststellung (`60 %`) greift `art25ResilienzPflichtAbs7` auch am `29. 12. 2025` (`.ja`).
    4. **Beidseitige Schwellengrenzen** bei `20 %`/`21 %`, `50 %`/`51 %`, `39 %`/`40 %` + `9`/`10 Pp.`,
       `9 %`/`10 %` Vertragsstrafe, `69 %`/`70 %` Recyclingquote (live verdrahtet in
       `angebotErfuelltDvo718WindAnforderung`), `24 999 999`/`25 000 000` EUR. -/
theorem art25_vergabe_befunde_und_grenzen :
    let windZbs29Juni : VergabeLageArt25 :=
      { datum := 20260629
        richtlinie := .sektoren2014_25
        technologie := .windUndOffshoreEE
        istZentraleBeschaffungsstelle := true
        auftragswertEur := 30_000_000
        monopolOhneAlternativeArt25Abs9a := some false
        erfolgloseVorausschreibungArt25Abs9b := some false
        technischeInkompatibilitaetArt25Abs9c := some false
        geschaetzterKostenunterschiedProzent := some 10
        kommissionDrittlandAnteilProzent := some 55 }
    let wind21OhneBeschluss : VergabeLageArt25 :=
      { windZbs29Juni with
        datum := 20260701
        ausnahmeBeschlossenArt25Abs9 := none
        geschaetzterKostenunterschiedProzent := some 21 }
    let wind21MitBeschluss : VergabeLageArt25 :=
      { wind21OhneBeschluss with ausnahmeBeschlossenArt25Abs9 := some true }
    let wind20AlleGruendeAusgeschlossen : VergabeLageArt25 :=
      { wind21OhneBeschluss with geschaetzterKostenunterschiedProzent := some 20 }
    let wind20InkompOffen : VergabeLageArt25 :=
      { wind20AlleGruendeAusgeschlossen with technischeInkompatibilitaetArt25Abs9c := none }
    let windInkompMitBeschluss : VergabeLageArt25 :=
      { wind20AlleGruendeAusgeschlossen with
        geschaetzterKostenunterschiedProzent := some 0
        technischeInkompatibilitaetArt25Abs9c := some true
        ausnahmeBeschlossenArt25Abs9 := some true }
    let wind29Dez2025 : VergabeLageArt25 :=
      { windZbs29Juni with datum := 20251229, kommissionDrittlandAnteilProzent := some 60 }
    let windNichtZbs25Mio : VergabeLageArt25 :=
      { windZbs29Juni with istZentraleBeschaffungsstelle := false, auftragswertEur := 25_000_000 }
    let windZbsUnter25Mio : VergabeLageArt25 :=
      { windZbs29Juni with auftragswertEur := 24_999_999 }
    art25Abs1AktivNachArt49Abs3 .kumulativZbsUnd25Mio windZbs29Juni = true ∧
    art25UmweltMindestanforderungVerbindlich .kumulativZbsUnd25Mio windZbs29Juni = .nein ∧
    art25Abs1AktivNachArt49Abs3 .kumulativZbsUnd25Mio windNichtZbs25Mio = false ∧
    art25Abs1AktivNachArt49Abs3 .alternativZbsOder25Mio windNichtZbs25Mio = true ∧
    art25Abs1AktivNachArt49Abs3 .kumulativZbsUnd25Mio windZbsUnter25Mio = false ∧
    art25UmweltMindestanforderungVerbindlich .kumulativZbsUnd25Mio wind20AlleGruendeAusgeschlossen = .ja ∧
    art25UmweltMindestanforderungVerbindlich .kumulativZbsUnd25Mio wind20InkompOffen = .offen ∧
    art25UmweltMindestanforderungVerbindlich .kumulativZbsUnd25Mio wind21OhneBeschluss = .offen ∧
    art25UmweltMindestanforderungVerbindlich .kumulativZbsUnd25Mio wind21MitBeschluss = .nein ∧
    art25UmweltMindestanforderungVerbindlich .kumulativZbsUnd25Mio windInkompMitBeschluss = .nein ∧
    art25ResilienzPflichtAbs7 wind21MitBeschluss = .ja ∧
    art25ResilienzPflichtAbs7 wind29Dez2025 = .ja ∧
    angebotErfuelltDvo718WindAnforderung .kumulativZbsUnd25Mio
      { wind20AlleGruendeAusgeschlossen with rotorblattRecyclingQuoteProzent := none } = .offen ∧
    angebotErfuelltDvo718WindAnforderung .kumulativZbsUnd25Mio
      { wind20AlleGruendeAusgeschlossen with rotorblattRecyclingQuoteProzent := some 69 } = .nein ∧
    angebotErfuelltDvo718WindAnforderung .kumulativZbsUnd25Mio
      { wind20AlleGruendeAusgeschlossen with rotorblattRecyclingQuoteProzent := some 70 } = .ja ∧
    resilienzAusloeserArt25Abs7Erfuellt 50 0 = false ∧
    resilienzAusloeserArt25Abs7Erfuellt 51 0 = true ∧
    resilienzAusloeserArt25Abs7Erfuellt 39 10 = false ∧
    resilienzAusloeserArt25Abs7Erfuellt 40 9 = false ∧
    resilienzAusloeserArt25Abs7Erfuellt 40 10 = true ∧
    strafgebuehrArt25Abs7dAusreichend 9 = false ∧
    strafgebuehrArt25Abs7dAusreichend 10 = true ∧
    rotorblattRecyclingKonformDvo718 69 = false ∧
    rotorblattRecyclingKonformDvo718 70 = true := by
  decide

/-! ## Art. 26 & DVO (EU) 2025/1176: Auktionen für erneuerbare Energiequellen -/

/-- Art. 26 Abs. 4: Mindestgewichtung je Nachhaltigkeits- und Resilienzkriterium (`5 %`) und
    kombinierte Gewichtungsspanne (`15 %` bis `30 %`). -/
def minGewichtungEinzelKriteriumArt26Prozent : Nat := 5
def minGewichtungKombiniertArt26Prozent : Nat := 15
def maxGewichtungKombiniertArt26Prozent : Nat := 30

/-- Art. 26 Abs. 5: Unverhältnismäßiger Kostenunterschied je Auktion (`> 15 %`). -/
def schwelleUnverhaeltnismaessigeKostenAuktionProzent : Nat := 15

/-- Art. 26 Abs. 7: Pflichtvolumen je Mitgliedstaat und Jahr (`≥ 30 %` ODER `≥ 6 GW = 6 000 MW`). -/
def minAuktionsVolumenAnteilProzent : Nat := 30
def minAuktionsVolumenAbsolutMW : Nat := 6000

/-- Art. 26 Abs. 10: Maximale Anlagengröße für die fakultative Kleinstprojekt-Ausnahme (`≤ 10 MW`). -/
def schwelleKleinprojektAuktionMW : Nat := 10

/-- `DVO (EU) 2025/1176` Art. 7 Abs. 1 UAbs. 2 & Abs. 2 UAbs. 2: Bauteile-Sonderschwelle (`> 85 %`). -/
def schwelleBauteileDvo1176Prozent : Nat := 85

/-- `DVO (EU) 2025/1176` Art. 7 Abs. 3: Sonderquote (`≥ 75 %`) für Onshore-Windkraft,
    Offshore-Windkraft und Elektrolyseure gegenüber der VR China ohne vorherige Feststellung
    der Kommission nach Art. 29 Abs. 2. -/
def chinaDiversifizierungsQuoteDvo1176Prozent : Nat := 75

/-- Prüft die Jahres-Volumenquote eines Mitgliedstaats nach **Art. 26 Abs. 7** (`≥ 30 %` des
    bereinigten jährlichen Auktionsvolumens **ODER** `≥ 6 000 MW = 6 GW`).
    **Art. 26 Abs. 10 Satz 1 (`≤ 10 MW`)** greift ausschließlich im **Nenner** der Berechnung des
    jährlichen Auktionsvolumens, nicht als pauschale Einzelauktions-Ausnahme! -/
def auktionsVolumenQuoteArt26Abs7Erfuellt
    (volumenMitArt26KriterienMW : Nat)
    (gesamtAuktionsVolumenMW : Nat)
    (msNimmtKleinprojekteAusArt26Abs10 : Bool := false)
    (kleinprojekteBis10MwVolumenMW : Nat := 0) : Bool :=
  if volumenMitArt26KriterienMW ≥ minAuktionsVolumenAbsolutMW then
    true
  else
    let nennerMW :=
      if msNimmtKleinprojekteAusArt26Abs10 then
        gesamtAuktionsVolumenMW - kleinprojekteBis10MwVolumenMW
      else
        gesamtAuktionsVolumenMW
    if nennerMW = 0 then
      false
    else
      volumenMitArt26KriterienMW * 100 ≥ minAuktionsVolumenAnteilProzent * nennerMW

/-- Prüft die Gewichtungsregeln für Zuschlagskriterien nach **Art. 26 Abs. 4**
    (jedes Kriterium `≥ 5 %`, kombiniert `15 % ≤ w ≤ 30 %`; unbeschadet höherer Gewichtung der
    Nachhaltigkeits-, Innovations- und Integrationskriterien nach Abs. 4 Satz 2!). -/
def zuschlagGewichtungArt26Abs4Konform
    (kleinstesEinzelKriteriumProzent : Nat)
    (kombinierteGewichtungProzent : Nat)
    (hoehereGewichtungNachAbs2UAbs4 : Bool := false) : Bool :=
  kleinstesEinzelKriteriumProzent ≥ minGewichtungEinzelKriteriumArt26Prozent &&
  kombinierteGewichtungProzent ≥ minGewichtungKombiniertArt26Prozent &&
  (hoehereGewichtungNachAbs2UAbs4 || kombinierteGewichtungProzent ≤ maxGewichtungKombiniertArt26Prozent)

/-- Sachverhalt zur Prüfung einer Einzelauktion nach **Art. 26 Abs. 1, 5, 7**.
    * **Pflichtvolumen (`Art. 26 Abs. 7`, `NZ-2`):** Abs. 1–5 gelten nicht pauschal für jede
      Einzelauktion, sondern für das mitgliedstaatliche Pflichtvolumen (`≥ 30 %` oder `≥ 6 GW`).
      Ohne Angabe zu `auktionImPflichtvolumenArt26Abs7` ergibt sich ehrlich `.offen`!
    * **Ermessensausnahme (`Art. 26 Abs. 5`, `NZ-1`):** Kostenunterschiede `> 15 %` dienen nur als
      Vermutungsgrundlage (*„können … als unverhältnismäßig angesehen werden“*); erst bei
      Inanspruchnahme durch den Mitgliedstaat (`msBeruftSichAufUnverhaeltnismaessigkeit := some true`)
      entfallen die gesamten Kriterien des `Absatz 1` einschließlich Resilienz! -/
structure AuktionsLageArt26 where
  datum : DatumZahl
  technologie : NettoNullTechnologieArt4
  istErneuerbareEnergie : Option Bool := none
  maxProjektgroesseMW : Nat
  /-- Hat der Mitgliedstaat diese Auktion in das Pflichtvolumen nach Art. 26 Abs. 7 (`≥ 30 %`
      oder `≥ 6 GW`) einbezogen? Ohne Angabe → `.offen`. -/
  auktionImPflichtvolumenArt26Abs7 : Option Bool := none
  /-- Art. 26 Abs. 5: Beruft sich der Mitgliedstaat auf unverhältnismäßig hohe Kosten?
      (`> 15 %` dient als Vermutungsbasis; ohne `some true` ergibt sich bei `> 15 %` `.offen`!) -/
  msBeruftSichAufUnverhaeltnismaessigkeit : Option Bool := none
  geschaetzterKostenunterschiedProzent : Option Nat := none
deriving DecidableEq, Repr

def art26KriterienVerbindlich (a : AuktionsLageArt26) : Ergebnis :=
  if a.datum < stichtagAuktionenUndInterventionen ||
     !a.technologie.inArt26AuktionsBereichBuchstABisJ then
    .nein
  else
    let eeStatus : Ergebnis :=
      match a.technologie.istErneuerbareEnergieTechnologieArt26 with
      | some b => boolZuErgebnis b
      | none => optionBoolZuErgebnis a.istErneuerbareEnergie
    let pflichtVolumen : Ergebnis := optionBoolZuErgebnis a.auktionImPflichtvolumenArt26Abs7
    let kostenVermutung : Ergebnis :=
      match a.geschaetzterKostenunterschiedProzent with
      | none => .offen
      | some k => boolZuErgebnis (k > schwelleUnverhaeltnismaessigeKostenAuktionProzent)
    let kostenPflichtBesteht : Ergebnis :=
      ergebnisNicht (ergebnisUnd (optionBoolZuErgebnis a.msBeruftSichAufUnverhaeltnismaessigkeit)
                                 kostenVermutung)
    ergebnisUnd eeStatus (ergebnisUnd pflichtVolumen kostenPflichtBesteht)

theorem art26KriterienVerbindlich_monoton (a₁ a₂ : AuktionsLageArt26)
    (heq :
      a₁.datum = a₂.datum ∧
      a₁.technologie = a₂.technologie ∧
      a₁.maxProjektgroesseMW = a₂.maxProjektgroesseMW)
    (hee : optionBoolInfoLe a₁.istErneuerbareEnergie a₂.istErneuerbareEnergie)
    (hvol : optionBoolInfoLe a₁.auktionImPflichtvolumenArt26Abs7 a₂.auktionImPflichtvolumenArt26Abs7)
    (hber : optionBoolInfoLe a₁.msBeruftSichAufUnverhaeltnismaessigkeit a₂.msBeruftSichAufUnverhaeltnismaessigkeit)
    (hk : optionInfoLe a₁.geschaetzterKostenunterschiedProzent a₂.geschaetzterKostenunterschiedProzent) :
    ergebnisInfoLe (art26KriterienVerbindlich a₁) (art26KriterienVerbindlich a₂) := by
  rcases heq with ⟨hd, ht, _⟩
  have hkv : ergebnisInfoLe
      (match a₁.geschaetzterKostenunterschiedProzent with
       | none => .offen
       | some k => boolZuErgebnis (k > schwelleUnverhaeltnismaessigeKostenAuktionProzent))
      (match a₂.geschaetzterKostenunterschiedProzent with
       | none => .offen
       | some k => boolZuErgebnis (k > schwelleUnverhaeltnismaessigeKostenAuktionProzent)) := by
    cases h1 : a₁.geschaetzterKostenunterschiedProzent with
    | none => exact ergebnisInfoLe_offen _
    | some k₁ =>
      cases h2 : a₂.geschaetzterKostenunterschiedProzent with
      | none => rw [h1, h2] at hk; exact False.elim hk
      | some k₂ => rw [h1, h2] at hk; subst hk; exact ergebnisInfoLe_refl _
  unfold art26KriterienVerbindlich
  rw [hd, ht]
  split
  · exact ergebnisInfoLe_refl _
  · apply ergebnisUnd_monoton
    · cases a₂.technologie.istErneuerbareEnergieTechnologieArt26 with
      | some _ => exact ergebnisInfoLe_refl _
      | none => exact optionBoolZuErgebnis_monoton hee
    · apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hvol)
      exact ergebnisNicht_monoton (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hber) hkv)

/-- Spezifische Auktions-Untertechnologien nach **`DVO (EU) 2025/1176` Art. 7 Abs. 1 & 3**:
    trennt ausdrücklich Onshore- und Offshore-Windkraft von sonstiger Offshore-EE (Gezeiten- und Wellenenergie)
    sowie Elektrolyseure von Brennstoffzellen und sonstiger Wasserstofftechnik (`NZ-13`). -/
inductive AuktionsUntertechnologieDvo1176 where
  | photovoltaikSolar
  | onshoreWindkraft
  | offshoreWindkraft
  | sonstigeOffshoreEeOhneWind
  | elektrolyseur
  | brennstoffzelleOderSonstWasserstoff
  | waermepumpe
  | sonstigeArt26EeTechnologie
deriving DecidableEq, Repr

/-- **`DVO (EU) 2025/1176` Art. 7 Abs. 3:** Eng auf Onshore-Windkraft, Offshore-Windkraft und
    Elektrolyseure beschränkte China-Sonderregel (`≥ 75 %` Diversifizierung, wenn die Kommission
    keine `> 50 %`- oder `≥ 40 % + 10 Pp.`-Feststellung nach Art. 29 Abs. 2 getroffen hat).
    Sonstige Offshore-EE (Gezeiten/Wellen) und Brennstoffzellen fallen **nicht** darunter! -/
def dvo1176SonderResilienzChinaGreift
    (unterTech : AuktionsUntertechnologieDvo1176)
    (kommissionHatUeber50Oder40Festgestellt : Bool) : Bool :=
  !kommissionHatUeber50Oder40Festgestellt &&
  match unterTech with
  | .onshoreWindkraft | .offshoreWindkraft | .elektrolyseur => true
  | _ => false

/-- Sachverhalt zum formalen Vergleich der Resilienzauslöser zwischen Basisrechtsakt
    (**Art. 26 Abs. 2 UAbs. 2 NZIA**) und Durchführungsrechtsakt (**DVO (EU) 2025/1176 Art. 7 Abs. 1–3**). -/
structure ResilienzTriggerLageArt26 where
  unterTech : AuktionsUntertechnologieDvo1176
  endproduktDrittlandAnteilProzent : Nat
  endproduktZweiJahresAnstiegPp : Nat := 0
  bauteilDrittlandAnteilProzent : Nat := 0
  bauteilZweiJahresAnstiegPp : Nat := 0
deriving DecidableEq, Repr

/-- Basisrechtsakt **Art. 26 Abs. 2 UAbs. 2 NZIA**: nennt ausschließlich den `> 50 %`-Auslöser
    (weder `≥ 40 % + 10 Pp.`, noch `> 85 %`-Bauteileschwelle, noch `≥ 75 %`-China-Sonderregel!). -/
def resilienzAusloeserBasisaktArt26Abs2 (l : ResilienzTriggerLageArt26) : Bool :=
  l.endproduktDrittlandAnteilProzent > schwelleResilienzAnteilProzent ||
  l.bauteilDrittlandAnteilProzent > schwelleResilienzAnteilProzent

/-- **`DVO (EU) 2025/1176` Art. 7 Abs. 1 UAbs. 1:** Endprodukt-Auslöser (`> 50 %` ODER
    `≥ 40 %` + durchschnittlicher 2-Jahres-Anstieg `≥ 10 Pp.`). -/
def dvo1176Art7Abs1EndproduktAusloeser (l : ResilienzTriggerLageArt26) : Bool :=
  resilienzAusloeserArt25Abs7Erfuellt l.endproduktDrittlandAnteilProzent l.endproduktZweiJahresAnstiegPp

/-- **`DVO (EU) 2025/1176` Art. 7 Abs. 1 UAbs. 2:** Zusätzliche `> 85 %`-Bauteileschwelle. -/
def dvo1176Art7Abs1UAbs2Bauteil85 (l : ResilienzTriggerLageArt26) : Bool :=
  dvo1176Art7Abs1EndproduktAusloeser l &&
  l.bauteilDrittlandAnteilProzent > schwelleBauteileDvo1176Prozent

/-- **`DVO (EU) 2025/1176` Art. 7 Abs. 2:** Isolierter Bauteil-Auslöser (`> 50 %` ODER
    `≥ 40 % + 10 Pp.`), wenn Abs. 1 nicht greift. -/
def dvo1176Art7Abs2BauteilAusloeser (l : ResilienzTriggerLageArt26) : Bool :=
  !dvo1176Art7Abs1EndproduktAusloeser l &&
  resilienzAusloeserArt25Abs7Erfuellt l.bauteilDrittlandAnteilProzent l.bauteilZweiJahresAnstiegPp

/-- **`DVO (EU) 2025/1176` Art. 7 Abs. 3:** China-Sonderregel (`≥ 75 %`) für Onshore-Wind,
    Offshore-Wind und Elektrolyseure bei fehlender Kommissionsfeststellung nach Abs. 1. -/
def dvo1176Art7Abs3ChinaSonderregel (l : ResilienzTriggerLageArt26) : Bool :=
  dvo1176SonderResilienzChinaGreift l.unterTech (dvo1176Art7Abs1EndproduktAusloeser l)

/-- Greift mindestens einer der in **`DVO (EU) 2025/1176` Art. 7 Abs. 1–3** normierten
    Resilienzauslöser? -/
def resilienzAusloeserDvo1176Art7Aktiv (l : ResilienzTriggerLageArt26) : Bool :=
  dvo1176Art7Abs1EndproduktAusloeser l ||
  dvo1176Art7Abs2BauteilAusloeser l ||
  dvo1176Art7Abs3ChinaSonderregel l

/-- **Formales Vergleichstheorem (`Art. 26 Abs. 2` vs. `DVO (EU) 2025/1176 Art. 7 Abs. 1–3` —
    B1-Nachweis für Sekundärrechts-Ausweitung):**
    Zeigt drei scharfe Erweiterungstatbestände, in denen der Basisrechtsakt (`> 50 %`) nicht greift
    (bzw. keine Sonderregel kennt), `DVO (EU) 2025/1176 Art. 7` aber neue Pflichten auslöst:
    1. Dynamische `≥ 40 % + 10 Pp.`-Schwelle (Art. 7 Abs. 1 & Abs. 2) bei `40 %` / `+10 Pp.`;
    2. Zusätzliche `> 85 %`-Bauteileschwelle (Art. 7 Abs. 1 UAbs. 2: `85 %` → `false`, `86 %` → `true`);
    3. `≥ 75 %`-China-Regel (Art. 7 Abs. 3) ohne Kommissionsfeststellung bei `30 %` Anteil — eng
       begrenzt auf Onshore-Wind, Offshore-Wind und Elektrolyseure (nicht für Gezeiten- oder Wellenenergie
       und nicht für Brennstoffzellen!). -/
theorem vergleich_art26_abs2_vs_dvo1176_art7_ausweitung :
    let pvDynamisch40 : ResilienzTriggerLageArt26 :=
      { unterTech := .photovoltaikSolar
        endproduktDrittlandAnteilProzent := 40
        endproduktZweiJahresAnstiegPp := 10 }
    let bauteilDynamisch40 : ResilienzTriggerLageArt26 :=
      { unterTech := .waermepumpe
        endproduktDrittlandAnteilProzent := 20
        bauteilDrittlandAnteilProzent := 40
        bauteilZweiJahresAnstiegPp := 10 }
    let pvBauteil85 : ResilienzTriggerLageArt26 :=
      { unterTech := .photovoltaikSolar
        endproduktDrittlandAnteilProzent := 60
        bauteilDrittlandAnteilProzent := 85 }
    let pvBauteil86 : ResilienzTriggerLageArt26 :=
      { pvBauteil85 with bauteilDrittlandAnteilProzent := 86 }
    let windOnshore30 : ResilienzTriggerLageArt26 :=
      { unterTech := .onshoreWindkraft, endproduktDrittlandAnteilProzent := 30 }
    let windOffshore30 : ResilienzTriggerLageArt26 :=
      { unterTech := .offshoreWindkraft, endproduktDrittlandAnteilProzent := 30 }
    let elektrolyseur30 : ResilienzTriggerLageArt26 :=
      { unterTech := .elektrolyseur, endproduktDrittlandAnteilProzent := 30 }
    let gezeitenOffshore30 : ResilienzTriggerLageArt26 :=
      { unterTech := .sonstigeOffshoreEeOhneWind, endproduktDrittlandAnteilProzent := 30 }
    let brennstoffzelle30 : ResilienzTriggerLageArt26 :=
      { unterTech := .brennstoffzelleOderSonstWasserstoff, endproduktDrittlandAnteilProzent := 30 }
    resilienzAusloeserBasisaktArt26Abs2 pvDynamisch40 = false ∧
    dvo1176Art7Abs1EndproduktAusloeser pvDynamisch40 = true ∧
    resilienzAusloeserDvo1176Art7Aktiv pvDynamisch40 = true ∧
    resilienzAusloeserBasisaktArt26Abs2 bauteilDynamisch40 = false ∧
    dvo1176Art7Abs2BauteilAusloeser bauteilDynamisch40 = true ∧
    dvo1176Art7Abs1UAbs2Bauteil85 pvBauteil85 = false ∧
    dvo1176Art7Abs1UAbs2Bauteil85 pvBauteil86 = true ∧
    resilienzAusloeserBasisaktArt26Abs2 windOnshore30 = false ∧
    dvo1176Art7Abs3ChinaSonderregel windOnshore30 = true ∧
    resilienzAusloeserBasisaktArt26Abs2 windOffshore30 = false ∧
    dvo1176Art7Abs3ChinaSonderregel windOffshore30 = true ∧
    resilienzAusloeserBasisaktArt26Abs2 elektrolyseur30 = false ∧
    dvo1176Art7Abs3ChinaSonderregel elektrolyseur30 = true ∧
    dvo1176Art7Abs3ChinaSonderregel gezeitenOffshore30 = false ∧
    dvo1176Art7Abs3ChinaSonderregel brennstoffzelle30 = false := by
  decide

theorem art26_auktionen_beidseitige_grenzen :
    -- Art. 26 Abs. 7 & Abs. 10 S. 1 (≤ 10 MW nur im Nenner!):
    auktionsVolumenQuoteArt26Abs7Erfuellt 290 1000 false 100 = false ∧
    auktionsVolumenQuoteArt26Abs7Erfuellt 290 1000 true 100 = true ∧
    auktionsVolumenQuoteArt26Abs7Erfuellt 300 1000 false 0 = true ∧
    auktionsVolumenQuoteArt26Abs7Erfuellt 5999 50000 false 0 = false ∧
    auktionsVolumenQuoteArt26Abs7Erfuellt 6000 50000 false 0 = true ∧
    zuschlagGewichtungArt26Abs4Konform 4 20 = false ∧
    zuschlagGewichtungArt26Abs4Konform 5 14 = false ∧
    zuschlagGewichtungArt26Abs4Konform 5 15 = true ∧
    zuschlagGewichtungArt26Abs4Konform 5 30 = true ∧
    zuschlagGewichtungArt26Abs4Konform 5 31 false = false ∧
    zuschlagGewichtungArt26Abs4Konform 5 31 true = true ∧
    -- Art. 26 Abs. 1, 5, 7 (P2 & P2b):
    art26KriterienVerbindlich
      { datum := 20251229, technologie := .solar, maxProjektgroesseMW := 50,
        auktionImPflichtvolumenArt26Abs7 := some true,
        geschaetzterKostenunterschiedProzent := some 10 } = .nein ∧
    art26KriterienVerbindlich
      { datum := 20251230, technologie := .solar, maxProjektgroesseMW := 11,
        auktionImPflichtvolumenArt26Abs7 := none,
        geschaetzterKostenunterschiedProzent := some 0 } = .offen ∧
    art26KriterienVerbindlich
      { datum := 20251230, technologie := .solar, maxProjektgroesseMW := 50,
        auktionImPflichtvolumenArt26Abs7 := some true,
        geschaetzterKostenunterschiedProzent := some 15 } = .ja ∧
    art26KriterienVerbindlich
      { datum := 20251230, technologie := .solar, maxProjektgroesseMW := 500,
        auktionImPflichtvolumenArt26Abs7 := some true,
        msBeruftSichAufUnverhaeltnismaessigkeit := none,
        geschaetzterKostenunterschiedProzent := some 16 } = .offen ∧
    art26KriterienVerbindlich
      { datum := 20251230, technologie := .solar, maxProjektgroesseMW := 500,
        auktionImPflichtvolumenArt26Abs7 := some true,
        msBeruftSichAufUnverhaeltnismaessigkeit := some true,
        geschaetzterKostenunterschiedProzent := some 16 } = .nein ∧
    art26KriterienVerbindlich
      { datum := 20251230, technologie := .solar, maxProjektgroesseMW := 500,
        auktionImPflichtvolumenArt26Abs7 := some true,
        msBeruftSichAufUnverhaeltnismaessigkeit := some false,
        geschaetzterKostenunterschiedProzent := some 16 } = .ja ∧
    art26KriterienVerbindlich
      { datum := 20251230, technologie := .solar, maxProjektgroesseMW := 10,
        auktionImPflichtvolumenArt26Abs7 := some true,
        geschaetzterKostenunterschiedProzent := some 10 } = .ja ∧
    art26KriterienVerbindlich
      { datum := 20251230, technologie := .wasserkraft, maxProjektgroesseMW := 50,
        auktionImPflichtvolumenArt26Abs7 := some true,
        geschaetzterKostenunterschiedProzent := some 10 } = .nein ∧
    dvo1176SonderResilienzChinaGreift .onshoreWindkraft false = true ∧
    dvo1176SonderResilienzChinaGreift .offshoreWindkraft false = true ∧
    dvo1176SonderResilienzChinaGreift .elektrolyseur false = true ∧
    dvo1176SonderResilienzChinaGreift .sonstigeOffshoreEeOhneWind false = false ∧
    dvo1176SonderResilienzChinaGreift .brennstoffzelleOderSonstWasserstoff false = false ∧
    dvo1176SonderResilienzChinaGreift .photovoltaikSolar false = false := by
  decide

/-! ## Art. 28: Andere Formen der öffentlichen Intervention (Kaufanreize für Haushalte/Verbraucher) -/

/-- Art. 28 Abs. 2: Obergrenze des zusätzlichen finanziellen Ausgleichs (`5 %` regulär, `15 %` bei
    Programmen für Bürgerinnen und Bürger in Energiearmut nach `VO (EU) 2023/955` Art. 2 Nr. 1). -/
def maxAusgleichArt28RegulaerProzent : Nat := 5
def maxAusgleichArt28EnergiearmutProzent : Nat := 15

/-- **Auslegungslesart zur Obergrenze des zusätzlichen finanziellen Ausgleichs (`Art. 28 Abs. 2`
    i. V. m. `Art. 28 Abs. 4 UAbs. 1`, `NZ-4`):**
    Nach `Art. 28 Abs. 4 UAbs. 1` ist der Beitrag zur Resilienz (*einleitender Teil*) **zwingender
    Pflichtbestandteil** jedes Förderprogramms, kombiniert mit mindestens einem der Kriterien `a`,
    `b` oder `c` (eine Förderung allein über Buchst. a ohne Resilienz lässt das Gesetz nicht zu!).
    `Art. 28 Abs. 2` nennt als Deckel-Bezugspunkt jedoch wortgleich in DE, EN und FR nur
    *„einleitender Teil und Buchstaben b, und c“* — nicht Buchst. a! -/
inductive LesartArt28Abs2 where
  /-- Gesamt-Lesart: Weil jedes zulässige Förderprogramm nach Art. 28 Abs. 4 UAbs. 1 zwingend auf
      dem einleitenden Teil (Resilienz) mitberuht, gilt der `5 %`/`15 %`-Deckel für den gesamten
      zusätzlichen finanziellen Ausgleich (`ausgleichResilienzUndBCProzent + ausgleichBuchstAProzent`). -/
  | gesamtDeckel
  /-- Zuordnungs-Lesart: Nur der auf den einleitenden Teil (Resilienz) sowie Buchst. b und c
      entfallende Ausgleichsanteil unterliegt der `5 %`/`15 %`-Obergrenze; ein getrennt ausgewiesener
      Ausgleichsanteil für Buchst. a (ökologische Nachhaltigkeit) bleibt ungedeckelt. -/
  | zuordnungsLesartBuchstA
deriving DecidableEq, Repr

/-- Sachverhalt eines Förderprogramms nach **Art. 28 Abs. 1, 2 & 4**. -/
structure FoerderprogrammArt28Lage where
  datum : DatumZahl
  fuerEnergiearmut : Bool := false
  /-- Pflichtbestandteil nach Art. 28 Abs. 4 UAbs. 1 (einleitender Teil): Resilienzkriterium. -/
  enthaeltResilienzEinleitenderTeil : Bool := true
  /-- Art. 28 Abs. 4 UAbs. 1 Buchst. a: ökologische Nachhaltigkeit über Mindestanforderungen hinaus. -/
  enthaeltBuchstAOekologischeNachhaltigkeit : Bool := false
  /-- Art. 28 Abs. 4 UAbs. 1 Buchst. b: Beitrag zur Innovation. -/
  enthaeltBuchstBInnovation : Bool := false
  /-- Art. 28 Abs. 4 UAbs. 1 Buchst. c: Beitrag zur Integration des Energiesystems. -/
  enthaeltBuchstCEnergiesystemIntegration : Bool := false
  /-- Auf den einleitenden Teil (Resilienz) sowie Buchst. b und c entfallender Anteil des
      zusätzlichen finanziellen Ausgleichs (in % der Verbraucher-Endproduktkosten). -/
  ausgleichResilienzUndBCProzent : Nat := 0
  /-- Auf Buchst. a (ökologische Nachhaltigkeit) entfallender Anteil des zusätzlichen finanziellen
      Ausgleichs (in % der Verbraucher-Endproduktkosten). -/
  ausgleichBuchstAProzent : Nat := 0
deriving DecidableEq, Repr

/-- Expliziter Prüfstatus für **Art. 28 Abs. 2 & 4** (trennt zeitliche Nichtanwendbarkeit vor dem
    `30. 12. 2025` und strukturelle Unzulässigkeit ohne Resilienz sauber von „eingehalten“). -/
inductive Art28DeckelStatus where
  | nichtAnwendbarVorStichtag
  | strukturArt28Abs4Unzulaessig
  | eingehalten
  | ueberschritten
deriving DecidableEq, Repr

def pruefeAusgleichObergrenzeArt28Abs2
    (lesart : LesartArt28Abs2) (p : FoerderprogrammArt28Lage) : Art28DeckelStatus :=
  if p.datum < stichtagAuktionenUndInterventionen then
    .nichtAnwendbarVorStichtag
  else if !p.enthaeltResilienzEinleitenderTeil ||
          !(p.enthaeltBuchstAOekologischeNachhaltigkeit ||
            p.enthaeltBuchstBInnovation ||
            p.enthaeltBuchstCEnergiesystemIntegration) then
    .strukturArt28Abs4Unzulaessig
  else
    let grenze :=
      if p.fuerEnergiearmut then maxAusgleichArt28EnergiearmutProzent
      else maxAusgleichArt28RegulaerProzent
    let gedeckelterBetrag :=
      match lesart with
      | .gesamtDeckel => p.ausgleichResilienzUndBCProzent + p.ausgleichBuchstAProzent
      | .zuordnungsLesartBuchstA => p.ausgleichResilienzUndBCProzent
    if gedeckelterBetrag ≤ grenze then .eingehalten else .ueberschritten

theorem art28_ausgleich_grenzen_und_beide_lesarten :
    let vorStichtag : FoerderprogrammArt28Lage :=
      { datum := 20251229
        enthaeltResilienzEinleitenderTeil := true
        enthaeltBuchstBInnovation := true
        ausgleichResilienzUndBCProzent := 20 }
    let nurBuchstAOhneResilienz : FoerderprogrammArt28Lage :=
      { datum := 20251230
        enthaeltResilienzEinleitenderTeil := false
        enthaeltBuchstAOekologischeNachhaltigkeit := true
        ausgleichBuchstAProzent := 100 }
    let resilienzUndB5 : FoerderprogrammArt28Lage :=
      { datum := 20251230
        enthaeltResilienzEinleitenderTeil := true
        enthaeltBuchstBInnovation := true
        ausgleichResilienzUndBCProzent := 5 }
    let resilienzUndB6 : FoerderprogrammArt28Lage :=
      { resilienzUndB5 with ausgleichResilienzUndBCProzent := 6 }
    let energiearmut15 : FoerderprogrammArt28Lage :=
      { resilienzUndB5 with fuerEnergiearmut := true, ausgleichResilienzUndBCProzent := 15 }
    let energiearmut16 : FoerderprogrammArt28Lage :=
      { energiearmut15 with ausgleichResilienzUndBCProzent := 16 }
    let resilienzPlusBuchstA : FoerderprogrammArt28Lage :=
      { datum := 20251230
        enthaeltResilienzEinleitenderTeil := true
        enthaeltBuchstAOekologischeNachhaltigkeit := true
        ausgleichResilienzUndBCProzent := 5
        ausgleichBuchstAProzent := 15 }
    pruefeAusgleichObergrenzeArt28Abs2 .gesamtDeckel vorStichtag = .nichtAnwendbarVorStichtag ∧
    pruefeAusgleichObergrenzeArt28Abs2 .zuordnungsLesartBuchstA vorStichtag = .nichtAnwendbarVorStichtag ∧
    pruefeAusgleichObergrenzeArt28Abs2 .zuordnungsLesartBuchstA nurBuchstAOhneResilienz = .strukturArt28Abs4Unzulaessig ∧
    pruefeAusgleichObergrenzeArt28Abs2 .gesamtDeckel resilienzUndB5 = .eingehalten ∧
    pruefeAusgleichObergrenzeArt28Abs2 .gesamtDeckel resilienzUndB6 = .ueberschritten ∧
    pruefeAusgleichObergrenzeArt28Abs2 .gesamtDeckel energiearmut15 = .eingehalten ∧
    pruefeAusgleichObergrenzeArt28Abs2 .gesamtDeckel energiearmut16 = .ueberschritten ∧
    pruefeAusgleichObergrenzeArt28Abs2 .gesamtDeckel resilienzPlusBuchstA = .ueberschritten ∧
    pruefeAusgleichObergrenzeArt28Abs2 .zuordnungsLesartBuchstA resilienzPlusBuchstA = .eingehalten := by
  decide

/-! ## Art. 30–34: Akademien und Reallabore für Netto-Null-Technologien -/

/-- Art. 31 Abs. 1: Frist für die mitgliedstaatliche Gleichwertigkeitsprüfung nach Fertigstellung
    der Akademie-Lerninhalte (`9 Monate`). -/
def fristAkademieGleichwertigkeitMonate : Nat := 9

/-- **Auslegungslesart zur Antragsrechts-Asymmetrie bei Reallaboren (`Art. 2 Abs. 1` vs. `Art. 33 Abs. 2`):**
    * `Art. 2 Abs. 1 Satz 1` erstreckt die Artikel 33 und 34 auf „innovative Netto-Null-Technologien
      **und andere innovative Technologien**“ (ebenso `Art. 33 Abs. 4` und `Abs. 5`).
    * `Art. 33 Abs. 2 Satz 2` verpflichtet die Mitgliedstaaten zur Einrichtung auf Antrag jedoch
      (wortgleich in DE, EN und FR!) nur bei Antragstellern, die *„innovative Netto-Null-Technologien“*
      entwickeln — „andere innovative Technologien“ fehlen im Satz 2! -/
inductive LesartArt33Abs2Antragsrecht where
  /-- Wörtlich nach Art. 33 Abs. 2 Satz 2: Pflichteinrichtung auf Antrag nur für innovative
      Netto-Null-Technologien; andere innovative Technologien nur über MS-Eigeninitiative (Satz 1). -/
  | woertlichNurInnovativeNettoNull
  /-- Systematisch nach Art. 2 Abs. 1 i. V. m. Art. 33 Abs. 4–5: Antragsrecht auch für andere
      innovative Technologien i. S. d. Art. 3 Nr. 13. -/
  | systematischAuchAndereInnovative
deriving DecidableEq, Repr

inductive ReallaborTechnologieArt where
  | innovativeNettoNullArt3Nr12
  | andereInnovativeArt3Nr13
  | nichtInnovativ
deriving DecidableEq, Repr

structure ReallaborLageArt33 where
  datum : DatumZahl
  technologieArt : ReallaborTechnologieArt
  /-- Art. 33 Abs. 2 S. 2 i. V. m. Abs. 3: Sind die Durchführungsrechtsakte mit den
      Förderfähigkeits- und Auswahlkriterien sowie dem Auswahlverfahren in Kraft?
      (Die Frist `30. 3. 2025` in Art. 33 Abs. 1 betrifft allein die Kontaktstellen, nicht
      die materiellen Antragsvoraussetzungen des Abs. 2 S. 2!) -/
  durchfuehrungsakteArt33Abs3InKraft : Option Bool := none
  erfuelltAuswahlkriterienUndAusgewaehlt : Option Bool := none
  istKmuOderStartUp : Bool := false
  erheblichesRisikoFestgestelltArt33Abs5 : Option Bool := none
  aussergewoehnlichesRisikoOhneSchutzmassnahmen : Option Bool := none
deriving DecidableEq, Repr

/-- Prüft, ob die Mitgliedstaaten nach **Art. 33 Abs. 2 Satz 2** auf Antrag zur Einrichtung eines
    Reallabors verpflichtet sind (gebunden an die allgemeine Geltung ab `29. 6. 2024` und das
    Inkrafttreten der Durchführungsrechtsakte nach `Art. 33 Abs. 3`, nicht an die Kontaktstellenfrist
    des `Art. 33 Abs. 1`). -/
def reallaborEinrichtungAufAntragPflichtArt33
    (lesart : LesartArt33Abs2Antragsrecht) (r : ReallaborLageArt33) : Ergebnis :=
  if r.datum < stichtagInkrafttretenUndGeltung then
    .nein
  else
    let techOk : Bool :=
      match r.technologieArt with
      | .innovativeNettoNullArt3Nr12 => true
      | .andereInnovativeArt3Nr13 => lesart == .systematischAuchAndereInnovative
      | .nichtInnovativ => false
    if !techOk then
      .nein
    else
      ergebnisUnd (optionBoolZuErgebnis r.durchfuehrungsakteArt33Abs3InKraft)
        (ergebnisUnd (optionBoolZuErgebnis r.erfuelltAuswahlkriterienUndAusgewaehlt)
          (optionBoolNichtZuErgebnis r.aussergewoehnlichesRisikoOhneSchutzmassnahmen))

/-- Prüft, ob eine **sofortige Aussetzung** des Entwicklungs- und Testverfahrens nach
    **Art. 33 Abs. 5 Satz 3** zwingend geboten ist. -/
def reallaborSofortigeAussetzungGebotenArt33Abs5 (r : ReallaborLageArt33) : Ergebnis :=
  optionBoolZuErgebnis r.erheblichesRisikoFestgestelltArt33Abs5

theorem reallaborSofortigeAussetzungGebotenArt33Abs5_monoton
    (r₁ r₂ : ReallaborLageArt33)
    (h : optionBoolInfoLe r₁.erheblichesRisikoFestgestelltArt33Abs5 r₂.erheblichesRisikoFestgestelltArt33Abs5) :
    ergebnisInfoLe (reallaborSofortigeAussetzungGebotenArt33Abs5 r₁)
      (reallaborSofortigeAussetzungGebotenArt33Abs5 r₂) :=
  optionBoolZuErgebnis_monoton h

/-- Prüft den **vorrangigen Zugang für KMU und Start-up-Unternehmen** nach **Art. 34 Abs. 1 Buchst. a**. -/
def reallaborVorrangKmuArt34 (lesart : LesartArt33Abs2Antragsrecht) (r : ReallaborLageArt33) : Ergebnis :=
  if !r.istKmuOderStartUp then
    .nein
  else
    reallaborEinrichtungAufAntragPflichtArt33 lesart r

theorem reallaborEinrichtungAufAntragPflichtArt33_monoton
    (lesart : LesartArt33Abs2Antragsrecht) (r₁ r₂ : ReallaborLageArt33)
    (heq : r₁.datum = r₂.datum ∧ r₁.technologieArt = r₂.technologieArt)
    (hd : optionBoolInfoLe r₁.durchfuehrungsakteArt33Abs3InKraft r₂.durchfuehrungsakteArt33Abs3InKraft)
    (ha : optionBoolInfoLe r₁.erfuelltAuswahlkriterienUndAusgewaehlt r₂.erfuelltAuswahlkriterienUndAusgewaehlt)
    (hr : optionBoolInfoLe r₁.aussergewoehnlichesRisikoOhneSchutzmassnahmen
                           r₂.aussergewoehnlichesRisikoOhneSchutzmassnahmen) :
    ergebnisInfoLe (reallaborEinrichtungAufAntragPflichtArt33 lesart r₁)
      (reallaborEinrichtungAufAntragPflichtArt33 lesart r₂) := by
  rcases heq with ⟨hdat, ht⟩
  unfold reallaborEinrichtungAufAntragPflichtArt33
  rw [hdat, ht]
  split
  · exact ergebnisInfoLe_refl _
  · dsimp only
    cases r₂.technologieArt <;> dsimp only <;> split
    · exact ergebnisInfoLe_refl _
    · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hd)
        (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton ha) (optionBoolNichtZuErgebnis_monoton hr))
    · exact ergebnisInfoLe_refl _
    · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hd)
        (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton ha) (optionBoolNichtZuErgebnis_monoton hr))
    · exact ergebnisInfoLe_refl _
    · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hd)
        (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton ha) (optionBoolNichtZuErgebnis_monoton hr))

theorem reallabore_art33_34_grenzen_und_asymmetrie :
    let lageAndere : ReallaborLageArt33 :=
      { datum := 20250330
        technologieArt := .andereInnovativeArt3Nr13
        durchfuehrungsakteArt33Abs3InKraft := some true
        erfuelltAuswahlkriterienUndAusgewaehlt := some true
        istKmuOderStartUp := true
        erheblichesRisikoFestgestelltArt33Abs5 := some true
        aussergewoehnlichesRisikoOhneSchutzmassnahmen := some false }
    let lage29MaerzMitDvo : ReallaborLageArt33 :=
      { lageAndere with datum := 20250329, technologieArt := .innovativeNettoNullArt3Nr12 }
    let lageOhneDvoAbs3 : ReallaborLageArt33 :=
      { lage29MaerzMitDvo with durchfuehrungsakteArt33Abs3InKraft := none }
    let lageDvoAbs3NochNichtInKraft : ReallaborLageArt33 :=
      { lage29MaerzMitDvo with durchfuehrungsakteArt33Abs3InKraft := some false }
    reallaborEinrichtungAufAntragPflichtArt33 .woertlichNurInnovativeNettoNull lage29MaerzMitDvo = .ja ∧
    reallaborEinrichtungAufAntragPflichtArt33 .woertlichNurInnovativeNettoNull lageOhneDvoAbs3 = .offen ∧
    reallaborEinrichtungAufAntragPflichtArt33 .woertlichNurInnovativeNettoNull lageDvoAbs3NochNichtInKraft = .nein ∧
    reallaborEinrichtungAufAntragPflichtArt33 .woertlichNurInnovativeNettoNull lageAndere = .nein ∧
    reallaborEinrichtungAufAntragPflichtArt33 .systematischAuchAndereInnovative lageAndere = .ja ∧
    reallaborVorrangKmuArt34 .systematischAuchAndereInnovative lageAndere = .ja ∧
    reallaborSofortigeAussetzungGebotenArt33Abs5 lageAndere = .ja := by
  decide

end EuLawLean.NZIA
