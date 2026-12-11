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
     `RL 94/22/EG`-Genehmigung, die vom `1. 1. 2020` bis `31. 12. 2023` **kumulativ** weniger als
     `610 kt` Rohöläquivalent gefördert haben **und** weniger als `5 %` der gesamten EU-Förderung
     ausmachen. Exakte ganzzahlige pro-rata-Formel (`DelVO (EU) 2025/1477` Art. 4 Abs. 2).
   * Mitgliedstaatliche Befreiung (`Art. 23 Abs. 7–9`: Antrag vor Ende 2027, lokale FID-gesicherte
     Injektionskapazität übersteigt die Summe der individuellen Beiträge; Doppelzählungssperre in
     `Art. 23 Abs. 9`) sowie **Sanktions-Verweislücke in `Art. 23 Abs. 13`** (verpflichtet
     Mitgliedstaaten bis `30. 6. 2026` zu Sanktionen nur für „Verstöße … gegen ihre Verpflichtungen
     nach Absatz 3“, ohne die Planvorlagepflicht nach Abs. 4 und Jahresberichtspflicht nach Abs. 6
     zu nennen — zwei Auslegungslesarten explizit modelliert!).
2. **Öffentliche Auftragsvergabe (Art. 25, Art. 49 Abs. 3, DVO (EU) 2025/1178 & DVO (EU) 2026/718):**
   * Anwendungsbereich (`Art. 25 Abs. 1 & 7`): Vergaben nach `RL 2014/23/EU`, `2014/24/EU`,
     `2014/25/EU` für Technologien nach `Art. 4 Abs. 1 Buchst. a–k`.
   * **Übergangsregelung `Art. 49 Abs. 3` (bis `30. 6. 2026`)** mit beiden syntaktischen Lesarten
     (`kumulativ` vs. `alternativ` für zentrale Beschaffungsstellen und `≥ 25 Mio. EUR`) sowie
     Befund zum **leergelaufenen Übergangsfenster**: `DVO (EU) 2026/718` (erlassen `20. 3. 2026`,
     fast ein Jahr nach dem gesetzlichen Stichtag `30. 3. 2025`) gilt erst ab `30. 6. 2026` und
     regelt ausschließlich Windkraft-Rotorblätter (`≥ 70 %` Recyclingquote)!
   * **Resilienz-Auslöser (`Art. 25 Abs. 7 UAbs. 2`)**: `> 50 %` Lieferanteil eines einzelnen
     Drittlands **oder** `≥ 40 %` bei durchschnittlich `≥ 10 Prozentpunkten` Anstieg in zwei
     aufeinanderfolgenden Jahren → `≤ 50 %`-Wertdeckel (Endprodukt und wichtigste Bauteile) sowie
     anteilige Vertragsstrafe von mindestens `10 %` (`Art. 25 Abs. 7 Buchst. d`), vorbehaltlich des
     GPA- und Handelsabkommen-Vorbehalts (`Art. 25 Abs. 8`).
   * **Ausnahme-Asymmetrie (`Art. 25 Abs. 9–10` vs. `Art. 25 Abs. 11`)**: Die `> 20 %`-Kostenausnahme
     (`Art. 25 Abs. 9 Buchst. c` i. V. m. `Abs. 10`) gilt ausdrücklich nur für `Absätze 1 bis 4`,
     **nicht** für den Resilienzbeitrag nach `Absatz 7` (dort greift erst `Absatz 11` nach
     erfolgloser Erstausschreibung ohne geeignete Angebote!).
3. **Auktionen für erneuerbare Energien (Art. 26 & DVO (EU) 2025/1176):**
   * Geltung ab `30. 12. 2025` (`Art. 49 Abs. 4`); obligatorische Vorqualifikation (`Art. 26 Abs. 1
     Buchst. a`), Nachhaltigkeit und Resilienz (`Art. 26 Abs. 1 Buchst. b & Abs. 2`), Gewichtung
     als Zuschlagskriterium (`≥ 5 %` je Kriterium, `15 %–30 %` kombiniert, `Art. 26 Abs. 4`),
     Volumenquote (`≥ 30 %` des jährlichen Auktionsvolumens **oder** `≥ 6 GW` pro MS und Jahr,
     `Art. 26 Abs. 7`, mit `≤ 10 MW`-Ausnahme nach `Abs. 10`) sowie die **`> 15 %`-Kostenausnahme**
     (`Art. 26 Abs. 5`), die im Gegensatz zu `Art. 25 Abs. 9–10` den gesamten `Absatz 1`
     einschließlich Resilienz erfasst!
   * **Sekundärrechts-Ausweitung (`DVO (EU) 2025/1176` Art. 7 vs. `Art. 26 Abs. 2`)**: Während
     `Art. 26 Abs. 2` nur den `> 50 %`-Auslöser nennt, führt `DVO (EU) 2025/1176` Art. 7 zusätzlich
     die `≥ 40 % + 10 Pp.`-Regel, eine `> 85 %`-Bauteile-Flexibilisierung sowie in Art. 7 Abs. 3
     eine `≥ 75 %`-Diversifizierungspflicht für Windkraft und Elektrolyseure gegenüber der VR China
     selbst ohne Kommissionsfeststellung nach Art. 29 Abs. 2 ein.
4. **Andere Formen der öffentlichen Intervention (Art. 28):**
   * Geltung ab `30. 12. 2025` (`Art. 49 Abs. 4`); Ausgleichs-Obergrenze von `5 %` bzw. `15 %` bei
     Energiearmut (`VO (EU) 2023/955`, `Art. 28 Abs. 2`).
   * **Textliche Deckel-Asymmetrie (`Art. 28 Abs. 2`):** Begrenzt den finanziellen Zusatzausgleich
     nach seinem Wortlaut in DE, EN und FR nur für den einleitenden Teil (Resilienz) sowie
     `Buchstaben b und c` (Innovation und Energiesystemintegration) und lässt `Buchstabe a`
     (ökologische Nachhaltigkeit) ungedeckelt!
5. **Akademien (Art. 30–31) und Reallabore für Netto-Null-Technologien (Art. 33–34):**
   * `9-Monats`-Gleichwertigkeitsprüfung der Mitgliedstaaten (`Art. 31 Abs. 1`), Kontaktstellen für
     Reallabore bis `30. 3. 2025` (`Art. 33 Abs. 1`), zwingende sofortige Aussetzung bei
     erheblichen Gesundheits-, Sicherheits- oder Umweltrisiken (`Art. 33 Abs. 5`), fortbestehende
     Drittschadenshaftung für materielle Schäden (`Art. 33 Abs. 6`), vorrangiger KMU- und
     Start-up-Zugang (`Art. 34 Abs. 1 Buchst. a`) sowie die **Antragsrechts-Asymmetrie** zwischen
     `Art. 2 Abs. 1` (erfasst „andere innovative Technologien“) und `Art. 33 Abs. 2 Satz 2` (nennt
     beim verpflichtenden Antragsverfahren nur „innovative Netto-Null-Technologien“).

Nicht modelliert:
* Individuelle Unternehmensquoten im Kommissionsbeschluss `(EU) 2025/1479` (konkrete Mengenanteile
  der 44 betroffenen Öl- und Gasproduzenten werden als Parameter übergeben).
* Beihilferechtliche Einzelfallprüfung nach `Art. 107–108 AEUV` und WTO-Subventionsprüfung, auf die
  `Art. 25 Abs. 12`, `Art. 26 Abs. 1`, `Art. 28 Abs. 1` und `Art. 34 Abs. 2` unbeschadet verweisen.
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

/-- Art. 49 Abs. 4 & `DVO (EU) 2025/1178` Art. 2: Geltungsbeginn der Art. 26 und 28 sowie der
    Resilienz-Bauteileliste (`30. Dezember 2025`). -/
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

def zitat_art20_1_2 : Zitat := zitat "02024R1735-20250817" "Art. 20 Abs. 1–2"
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

def zitat_art25_9_10 : Zitat := zitat "02024R1735-20250817" "Art. 25 Abs. 9–10"
  "Öffentliche Auftraggeber und Auftraggeber können ausnahmsweise beschließen, die Absätze 1 bis 4 \
  nicht anzuwenden, wenn"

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

def zitat_art26_4_5 : Zitat := zitat "02024R1735-20250817" "Art. 26 Abs. 4"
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

def zitat_art33_2 : Zitat := zitat "02024R1735-20250817" "Art. 33 Abs. 2"
  "auf Antrag eines Unternehmens, einer Organisation oder eines Konsortiums ein, das/die \
  innovative Netto-Null-Technologien entwickelt"

def zitat_art33_5_6 : Zitat := zitat "02024R1735-20250817" "Art. 33 Abs. 5"
  "zu einer sofortigen Aussetzung des Entwicklungs- und Testverfahrens führen, bis dieses Risiko \
  minimiert worden ist."

def zitat_art33_6_haftung : Zitat := zitat "02024R1735-20250817" "Art. 33 Abs. 6"
  "Die am Reallabor für Netto-Null-Technologien Beteiligten bleiben nach den geltenden \
  Haftungsvorschriften der Union und der Mitgliedstaaten für materielle Schäden haftbar, die \
  Dritten aus der Testung im Reallabor für Netto-Null-Technologien entstehen."

def zitat_art49_3_4 : Zitat := zitat "02024R1735-20250817" "Art. 49 Abs. 3–4"
  "Bis zum 30. Juni 2026 gilt Artikel 25 Absatz 1 nur für Aufträge, die von zentralen \
  Beschaffungsstellen im Sinne des Artikels 2 Absatz 1 Nummer 16 der Richtlinie 2014/24/EU und \
  Artikel 2 Absatz 1 Nummer 12 der Richtlinie 2014/25/EU geschlossen werden, und für Aufträge, \
  deren Wert 25 Mio. EUR oder mehr beträgt."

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

/-- **DelVO (EU) 2025/1477 Art. 3 Abs. 1:** Ist ein Inhaber einer Genehmigung nach `RL 94/22/EG`
    als **ausgenommene Einrichtung** von der CO2-Beitragspflicht befreit?
    Befreiung greift **kumulativ** nur, wenn die EU-Förderung 2020–2023 **unter 610 kt** Rohöläquivalent
    liegt **UND** weniger als **5 %** (`< 500` Basispunkte) der gesamten EU-Förderung ausmacht! -/
def istAusgenommeneEinrichtungArt23
    (foerderung2020_2023Kt : Nat) (anteilAnEuGesamtfoerderungBp : Nat) : Bool :=
  foerderung2020_2023Kt < schwelleOelGasBefreiungKt &&
  anteilAnEuGesamtfoerderungBp < schwelleOelGasBefreiungAnteilBp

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

/-- **Art. 23 Abs. 9 (Doppelzählungs-Sperre):** Eine nach Abs. 8 befreite Einrichtung darf
    Drittvereinbarungen nach Abs. 5 Buchst. b–c nur für Kapazitäten schließen, die die Summe aus
    ihrem befreiten Eigenbeitrag und den ausgenommenen Beiträgen strikt übersteigen. -/
def drittvereinbarungZulaessigArt23Abs9
    (kapazitaetKt : Nat) (eigenerBefreiterBeitragKt : Nat) (summeAusgenommenerBeitraegeKt : Nat) : Bool :=
  kapazitaetKt > eigenerBefreiterBeitragKt + summeAusgenommenerBeitraegeKt

/-- **Auslegungslesart zur Sanktions-Verweislücke in `Art. 23 Abs. 13`:**
    `Art. 23 Abs. 13` verpflichtet die Mitgliedstaaten bis `30. 6. 2026` zu Sanktionen bei
    *„Verstößen der in Artikel 23 Absatz 1 genannten Einrichtungen gegen ihre Verpflichtungen nach
    Absatz 3“* (DE/EN/FR wortgleich!). `Absatz 3` regelt aber allein die Festlegung durch die
    Kommission, während Planvorlage (`Abs. 4`) und Jahresberichte (`Abs. 6`) eigene Pflichten sind. -/
inductive Art23VerstossTyp where
  /-- Nichterfüllung des nach Art. 23 Abs. 1 & 3 festgelegten individuellen Injektionsbeitrags. -/
  | nichterfuellungBeitragAbs1Und3
  /-- Nichtvorlage oder Verspätung des Plans bis 30. 6. 2025 (`Art. 23 Abs. 4`). -/
  | verstossPlanvorlageAbs4
  /-- Nichtvorlage oder Unvollständigkeit des jährlichen Fortschrittsberichts (`Art. 23 Abs. 6`). -/
  | verstossFortschrittsberichtAbs6
deriving DecidableEq, Repr

inductive LesartArt23Abs13Sanktionen where
  /-- Enge Wortlautlesart (nulla poena / Bestimmtheitsgrundsatz): Art. 23 Abs. 13 erfasst nur
      Verstöße gegen die nach Abs. 3 festgelegte Beitragspflicht selbst, nicht Abs. 4 oder Abs. 6. -/
  | engNachWortlautNurAbs3
  /-- Weite Effet-utile-Lesart: Auch begleitende Plan- und Berichtspflichten (Abs. 4, 6) gelten
      als sanktionsbewehrte Annex-Pflichten zu Abs. 3. -/
  | weitEffetUtileInklAbs4Und6
deriving DecidableEq, Repr

def sanktionspflichtigArt23Abs13
    (datum : DatumZahl) (lesart : LesartArt23Abs13Sanktionen) (verstoss : Art23VerstossTyp) : Bool :=
  if datum < stichtagVergabeVollgeltungUndCo2Sanktionen then
    false
  else
    match verstoss with
    | .nichterfuellungBeitragAbs1Und3 => true
    | .verstossPlanvorlageAbs4 | .verstossFortschrittsberichtAbs6 =>
      lesart == .weitEffetUtileInklAbs4Und6

theorem co2_speicherung_beidseitige_grenzen :
    istAusgenommeneEinrichtungArt23 609 499 = true ∧
    istAusgenommeneEinrichtungArt23 610 499 = false ∧
    istAusgenommeneEinrichtungArt23 609 500 = false ∧
    individuellerCo2BeitragKtProJahr 1000 5000 = 10_000 ∧
    msBefreiungZulaessigArt23Abs7 20271231 5001 5000 = true ∧
    msBefreiungZulaessigArt23Abs7 20271231 5000 5000 = false ∧
    msBefreiungZulaessigArt23Abs7 20280101 5001 5000 = false ∧
    drittvereinbarungZulaessigArt23Abs9 300 100 200 = false ∧
    drittvereinbarungZulaessigArt23Abs9 301 100 200 = true ∧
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
    sanktionspflichtigArt23Abs13 20260629 .engNachWortlautNurAbs3 .nichterfuellungBeitragAbs1Und3 = false ∧
    sanktionspflichtigArt23Abs13 20260630 .engNachWortlautNurAbs3 .nichterfuellungBeitragAbs1Und3 = true ∧
    sanktionspflichtigArt23Abs13 20260630 .engNachWortlautNurAbs3 .verstossFortschrittsberichtAbs6 = false ∧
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
  /-- Art. 25 Abs. 9 Buchst. a–b: Monopol ohne Alternative oder erfolglose Vor-Ausschreibung binnen 2 Jahren? -/
  ausnahmeMonopolOderVorverfahrenArt25Abs9ab : Bool := false
  /-- Art. 25 Abs. 9 Buchst. c & Abs. 10: Geschätzter Kostenunterschied in % (`> 20 %` unverhältnismäßig). -/
  geschaetzterKostenunterschiedProzent : Option Nat := none
  /-- Art. 25 Abs. 7 UAbs. 2: Kommissionsfeststellung nach Art. 29 Abs. 2 über Drittlandsanteil (`%`)
      und durchschnittlichen 2-Jahres-Anstieg (`Pp.`). -/
  kommissionDrittlandAnteilProzent : Option Nat := none
  kommissionZweiJahresAnstiegPp : Nat := 0
  /-- Art. 25 Abs. 8: Unterliegt der Auftrag Anlage I des GPA / einer bindenden Übereinkunft und
      stammen die Produkte aus einem Unterzeichnerstaat? -/
  gpaOderHandelsabkommenBefreitArt25Abs8 : Bool := false
  /-- Art. 25 Abs. 11: Blieb eine frühere Ausschreibung *wegen* Anwendung des Abs. 7 ohne
      geeignete Angebote (Ausnahme-Freigabe für Folgevergabe)? -/
  vorangehendeAusschreibungOhneAngeboteArt25Abs11 : Bool := false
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

/-- Prüft, ob eine **verbindliche Mindestanforderung an die ökologische Nachhaltigkeit** nach
    **Art. 25 Abs. 1 i. V. m. DVO (EU) 2026/718** (Stand März 2026: ausschließlich Onshore- und
    Offshore-Windkraft-Rotorblätter `≥ 70 %`, gültig erst ab `30. 6. 2026`) tatsächlich greift und nicht durch
    **Art. 25 Abs. 9–10** (`> 20 %` Kostenunterschied) ausgeschlossen wird. -/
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
  else if v.ausnahmeMonopolOderVorverfahrenArt25Abs9ab then
    .nein
  else
    match v.geschaetzterKostenunterschiedProzent with
    | none => .offen
    | some k => boolZuErgebnis (k ≤ schwelleUnverhaeltnismaessigeKostenVergabeProzent)

/-- Prüft den **Resilienz-Auslöser nach Art. 25 Abs. 7 UAbs. 2**:
    `> 50 %` Lieferanteil aus einem einzelnen Drittland **ODER** (`≥ 40 %` **UND** durchschnittlicher
    Anstieg `≥ 10 Pp.` in zwei aufeinanderfolgenden Jahren). -/
def resilienzAusloeserArt25Abs7Erfuellt (anteilProzent : Nat) (zweiJahresAnstiegPp : Nat) : Bool :=
  anteilProzent > schwelleResilienzAnteilProzent ||
  (anteilProzent ≥ schwelleResilienzDynamischAnteilProzent &&
   zweiJahresAnstiegPp ≥ schwelleResilienzDynamischAnstiegPp)

/-- Prüft, ob die **verbindlichen Resilienzklauseln nach Art. 25 Abs. 7 UAbs. 2 Buchst. a–d**
    aufzunehmen sind.
    **Zentraler Normbefund:** Die `> 20 %`-Kostenausnahme aus `Art. 25 Abs. 9 Buchst. c` & `Abs. 10`
    gilt ausdrücklich nur für `Absätze 1 bis 4`, **nicht** für `Absatz 7`! Eine Befreiung von
    `Absatz 7` besteht nur bei GPA-Bezug (`Abs. 8`) oder nach erfolgloser Vorausschreibung (`Abs. 11`). -/
def art25ResilienzPflichtAbs7 (v : VergabeLageArt25) : Ergebnis :=
  if v.datum < stichtagAuktionenUndInterventionen ||
     v.richtlinie == .ausserhalbVergabeRichtlinien ||
     !v.technologie.inArt25VergabeKatalog ||
     v.dientArt26Auktionsprojekt ||
     v.gpaOderHandelsabkommenBefreitArt25Abs8 ||
     v.vorangehendeAusschreibungOhneAngeboteArt25Abs11 then
    .nein
  else
    match v.kommissionDrittlandAnteilProzent with
    | none => .offen
    | some p => boolZuErgebnis (resilienzAusloeserArt25Abs7Erfuellt p v.kommissionZweiJahresAnstiegPp)

/-- Prüft die Mindesthöhe der anteiligen Vertragsstrafe nach **Art. 25 Abs. 7 Buchst. d** (`≥ 10 %`). -/
def strafgebuehrArt25Abs7dAusreichend (strafgebuehrProzent : Nat) : Bool :=
  strafgebuehrProzent ≥ mindestStrafgebuehrResilienzProzent

/-- Prüft die Windkraft-Rotorblatt-Recyclingquote nach **`DVO (EU) 2026/718` Art. 2 Abs. 1** (`≥ 70 %`). -/
def rotorblattRecyclingKonformDvo718 (quoteProzent : Nat) : Bool :=
  quoteProzent ≥ mindestRecyclingQuoteWindRotorblaetterProzent

theorem art25UmweltMindestanforderungVerbindlich_monoton
    (lesart : LesartArt49Abs3Und) (v : VergabeLageArt25) (k : Nat)
    (hnone : v.geschaetzterKostenunterschiedProzent = none) :
    ergebnisInfoLe
      (art25UmweltMindestanforderungVerbindlich lesart v)
      (art25UmweltMindestanforderungVerbindlich lesart { v with geschaetzterKostenunterschiedProzent := some k }) := by
  have hact : art25Abs1AktivNachArt49Abs3 lesart { v with geschaetzterKostenunterschiedProzent := some k } =
      art25Abs1AktivNachArt49Abs3 lesart v := by
    unfold art25Abs1AktivNachArt49Abs3; rfl
  unfold art25UmweltMindestanforderungVerbindlich
  rw [hact, hnone]
  dsimp only
  split
  · exact ergebnisInfoLe_refl _
  · split
    · exact ergebnisInfoLe_refl _
    · split
      · exact ergebnisInfoLe_refl _
      · split
        · exact ergebnisInfoLe_refl _
        · exact ergebnisInfoLe_offen _

theorem art25ResilienzPflichtAbs7_monoton
    (v : VergabeLageArt25) (p : Nat)
    (hnone : v.kommissionDrittlandAnteilProzent = none) :
    ergebnisInfoLe
      (art25ResilienzPflichtAbs7 v)
      (art25ResilienzPflichtAbs7 { v with kommissionDrittlandAnteilProzent := some p }) := by
  unfold art25ResilienzPflichtAbs7
  rw [hnone]
  dsimp only
  split
  · exact ergebnisInfoLe_refl _
  · exact ergebnisInfoLe_offen _

/-- **Formaler Beweis der drei zentralen Art.-25-Befunde und aller Schwellenwerte:**
    1. **Leergelaufenes Übergangsfenster (`Art. 49 Abs. 3` × `DVO (EU) 2026/718`):** Selbst für
       einen 30-Mio.-EUR-Windkraftauftrag einer zentralen Beschaffungsstelle am `29. 6. 2026` ist
       `art25Abs1AktivNachArt49Abs3 = true`, aber `art25UmweltMindestanforderungVerbindlich = .nein`,
       weil `DVO (EU) 2026/718` erst am `30. 6. 2026` gilt!
    2. **Kostenausnahme-Asymmetrie (`Art. 25 Abs. 9–10` vs. `Abs. 7 & 11`):** Ein geschätzter
       Kostenunterschied von `21 %` (`> 20 %`) schaltet die Umwelt-Mindestanforderung ab (`.nein`),
       lässt aber die **Resilienzpflicht nach Art. 25 Abs. 7 unberührt (`.ja`)**!
    3. Beidseitige Schwellengrenzen bei `20 %`/`21 %`, `50 %`/`51 %`, `39 %`/`40 %` + `9`/`10 Pp.`,
       `9 %`/`10 %` Vertragsstrafe, `69 %`/`70 %` Recyclingquote, `24 999 999`/`25 000 000` EUR. -/
theorem art25_vergabe_befunde_und_grenzen :
    let windZbs29Juni : VergabeLageArt25 :=
      { datum := 20260629
        richtlinie := .sektoren2014_25
        technologie := .windUndOffshoreEE
        istZentraleBeschaffungsstelle := true
        auftragswertEur := 30_000_000
        geschaetzterKostenunterschiedProzent := some 10
        kommissionDrittlandAnteilProzent := some 55 }
    let wind21ProzentTeurer : VergabeLageArt25 :=
      { windZbs29Juni with
        datum := 20260701
        geschaetzterKostenunterschiedProzent := some 21 }
    let wind20ProzentTeurer : VergabeLageArt25 :=
      { wind21ProzentTeurer with geschaetzterKostenunterschiedProzent := some 20 }
    let windNichtZbs25Mio : VergabeLageArt25 :=
      { windZbs29Juni with istZentraleBeschaffungsstelle := false, auftragswertEur := 25_000_000 }
    let windZbsUnter25Mio : VergabeLageArt25 :=
      { windZbs29Juni with auftragswertEur := 24_999_999 }
    art25Abs1AktivNachArt49Abs3 .kumulativZbsUnd25Mio windZbs29Juni = true ∧
    art25UmweltMindestanforderungVerbindlich .kumulativZbsUnd25Mio windZbs29Juni = .nein ∧
    art25Abs1AktivNachArt49Abs3 .kumulativZbsUnd25Mio windNichtZbs25Mio = false ∧
    art25Abs1AktivNachArt49Abs3 .alternativZbsOder25Mio windNichtZbs25Mio = true ∧
    art25Abs1AktivNachArt49Abs3 .kumulativZbsUnd25Mio windZbsUnter25Mio = false ∧
    art25UmweltMindestanforderungVerbindlich .kumulativZbsUnd25Mio wind20ProzentTeurer = .ja ∧
    art25UmweltMindestanforderungVerbindlich .kumulativZbsUnd25Mio wind21ProzentTeurer = .nein ∧
    art25ResilienzPflichtAbs7 wind21ProzentTeurer = .ja ∧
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

/-- `DVO (EU) 2025/1176` Art. 7 Abs. 3: Sonderquote (`≥ 75 %`) für Windkraft und Elektrolyseure
    gegenüber der VR China ohne vorherige `> 50 %`-Feststellung der Kommission. -/
def chinaDiversifizierungsQuoteDvo1176Prozent : Nat := 75

/-- Prüft die Jahres-Volumenquote eines Mitgliedstaats nach **Art. 26 Abs. 7** (`≥ 30 %` **ODER**
    `≥ 6 000 MW = 6 GW`). -/
def auktionsVolumenQuoteArt26Abs7Erfuellt (anteilProzent : Nat) (volumenMW : Nat) : Bool :=
  anteilProzent ≥ minAuktionsVolumenAnteilProzent || volumenMW ≥ minAuktionsVolumenAbsolutMW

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

/-- Prüft, ob die **Art.-26-Abs.-1-Kriterien** (einschließlich Resilienz!) bei einer Auktion
    anzuwenden sind.
    Beachte den scharfen Kontrast zu `Art. 25 Abs. 9–10`: Nach **Art. 26 Abs. 5** befreit ein
    geschätzter Kostenunterschied `> 15 %` von den gesamten Kriterien des `Absatz 1` — also
    **einschließlich Resilienz**! -/
structure AuktionsLageArt26 where
  datum : DatumZahl
  technologie : NettoNullTechnologieArt4
  istErneuerbareEnergie : Option Bool := none
  maxProjektgroesseMW : Nat
  msNimmtKleinprojekteAusArt26Abs10 : Bool := false
  geschaetzterKostenunterschiedProzent : Option Nat := none
deriving DecidableEq, Repr

def art26KriterienVerbindlich (a : AuktionsLageArt26) : Ergebnis :=
  if a.datum < stichtagAuktionenUndInterventionen ||
     !a.technologie.inArt26AuktionsBereichBuchstABisJ ||
     (a.msNimmtKleinprojekteAusArt26Abs10 && a.maxProjektgroesseMW ≤ schwelleKleinprojektAuktionMW) then
    .nein
  else
    let eeStatus : Ergebnis :=
      match a.technologie.istErneuerbareEnergieTechnologieArt26 with
      | some b => boolZuErgebnis b
      | none => optionBoolZuErgebnis a.istErneuerbareEnergie
    let kostenOk : Ergebnis :=
      match a.geschaetzterKostenunterschiedProzent with
      | none => .offen
      | some k => boolZuErgebnis (k ≤ schwelleUnverhaeltnismaessigeKostenAuktionProzent)
    ergebnisUnd eeStatus kostenOk

theorem art26KriterienVerbindlich_monoton (a₁ a₂ : AuktionsLageArt26)
    (heq :
      a₁.datum = a₂.datum ∧
      a₁.technologie = a₂.technologie ∧
      a₁.maxProjektgroesseMW = a₂.maxProjektgroesseMW ∧
      a₁.msNimmtKleinprojekteAusArt26Abs10 = a₂.msNimmtKleinprojekteAusArt26Abs10)
    (hee : optionBoolInfoLe a₁.istErneuerbareEnergie a₂.istErneuerbareEnergie)
    (hk : a₁.geschaetzterKostenunterschiedProzent = a₂.geschaetzterKostenunterschiedProzent) :
    ergebnisInfoLe (art26KriterienVerbindlich a₁) (art26KriterienVerbindlich a₂) := by
  rcases heq with ⟨hd, ht, hm, hkl⟩
  unfold art26KriterienVerbindlich
  rw [hd, ht, hm, hkl, hk]
  split
  · exact ergebnisInfoLe_refl _
  · apply ergebnisUnd_monoton _ (ergebnisInfoLe_refl _)
    cases a₂.technologie.istErneuerbareEnergieTechnologieArt26 with
    | some _ => exact ergebnisInfoLe_refl _
    | none => exact optionBoolZuErgebnis_monoton hee

/-- **DVO (EU) 2025/1176 Art. 7 Abs. 3 vs. Art. 26 Abs. 2:** Zeigt die gezielte Ausweitung des
    Resilienzkriteriums im Durchführungsrecht auf Onshore-Wind, Offshore-Wind und Elektrolyseure
    (Mindestanteil `75 %` diversifiziert gegenüber der VR China, selbst wenn die Kommission keine
    `> 50 %`-Feststellung nach Art. 29 Abs. 2 getroffen hat!). -/
def dvo1176SonderResilienzChinaGreift
    (tech : NettoNullTechnologieArt4)
    (kommissionHatUeber50Oder40Festgestellt : Bool) : Bool :=
  !kommissionHatUeber50Oder40Festgestellt &&
  (tech == .windUndOffshoreEE || tech == .wasserstoff)

theorem art26_auktionen_beidseitige_grenzen :
    auktionsVolumenQuoteArt26Abs7Erfuellt 29 5999 = false ∧
    auktionsVolumenQuoteArt26Abs7Erfuellt 30 0 = true ∧
    auktionsVolumenQuoteArt26Abs7Erfuellt 0 6000 = true ∧
    zuschlagGewichtungArt26Abs4Konform 4 20 = false ∧
    zuschlagGewichtungArt26Abs4Konform 5 14 = false ∧
    zuschlagGewichtungArt26Abs4Konform 5 15 = true ∧
    zuschlagGewichtungArt26Abs4Konform 5 30 = true ∧
    zuschlagGewichtungArt26Abs4Konform 5 31 false = false ∧
    zuschlagGewichtungArt26Abs4Konform 5 31 true = true ∧
    art26KriterienVerbindlich
      { datum := 20251229, technologie := .solar, maxProjektgroesseMW := 50,
        geschaetzterKostenunterschiedProzent := some 10 } = .nein ∧
    art26KriterienVerbindlich
      { datum := 20251230, technologie := .solar, maxProjektgroesseMW := 50,
        geschaetzterKostenunterschiedProzent := some 15 } = .ja ∧
    art26KriterienVerbindlich
      { datum := 20251230, technologie := .solar, maxProjektgroesseMW := 50,
        geschaetzterKostenunterschiedProzent := some 16 } = .nein ∧
    art26KriterienVerbindlich
      { datum := 20251230, technologie := .solar, maxProjektgroesseMW := 10,
        msNimmtKleinprojekteAusArt26Abs10 := true,
        geschaetzterKostenunterschiedProzent := some 10 } = .nein ∧
    art26KriterienVerbindlich
      { datum := 20251230, technologie := .solar, maxProjektgroesseMW := 11,
        msNimmtKleinprojekteAusArt26Abs10 := true,
        geschaetzterKostenunterschiedProzent := some 10 } = .ja ∧
    art26KriterienVerbindlich
      { datum := 20251230, technologie := .wasserkraft, maxProjektgroesseMW := 50,
        geschaetzterKostenunterschiedProzent := some 10 } = .nein ∧
    dvo1176SonderResilienzChinaGreift .windUndOffshoreEE false = true ∧
    dvo1176SonderResilienzChinaGreift .solar false = false := by
  decide

/-! ## Art. 28: Andere Formen der öffentlichen Intervention (Kaufanreize für Haushalte/Verbraucher) -/

/-- Art. 28 Abs. 2: Obergrenze des zusätzlichen finanziellen Ausgleichs (`5 %` regulär, `15 %` bei
    Programmen für Bürgerinnen und Bürger in Energiearmut nach `VO (EU) 2023/955` Art. 2 Nr. 1). -/
def maxAusgleichArt28RegulaerProzent : Nat := 5
def maxAusgleichArt28EnergiearmutProzent : Nat := 15

/-- Welches Kriterium des **Art. 28 Abs. 4 UAbs. 1** löst den zusätzlichen finanziellen Ausgleich aus?
    **Textbefund (DE/EN/FR identisch):** `Art. 28 Abs. 2` deckelt den Ausgleich ausdrücklich nur für
    den *einleitenden Teil* (Resilienz) sowie *Buchstaben b und c* (Innovation, Integration des
    Energiesystems) — **Buchstabe a (ökologische Nachhaltigkeit)** ist vom `5 %`/`15 %`-Deckel
    **nicht erfasst**! -/
inductive KriteriumArt28Abs4 where
  | resilienzEinleitenderTeil
  | oekologischeNachhaltigkeitBuchstA
  | innovationBuchstB
  | energiesystemIntegrationBuchstC
deriving DecidableEq, Repr

def ausgleichObergrenzeArt28Abs2Eingehalten
    (datum : DatumZahl)
    (kriterium : KriteriumArt28Abs4)
    (fuerEnergiearmut : Bool)
    (zusatzAusgleichProzent : Nat) : Bool :=
  if datum < stichtagAuktionenUndInterventionen then
    true
  else
    match kriterium with
    | .oekologischeNachhaltigkeitBuchstA => true
    | .resilienzEinleitenderTeil | .innovationBuchstB | .energiesystemIntegrationBuchstC =>
      zusatzAusgleichProzent ≤ (if fuerEnergiearmut then maxAusgleichArt28EnergiearmutProzent
                                else maxAusgleichArt28RegulaerProzent)

theorem art28_ausgleich_grenzen_und_buchst_a_asymmetrie :
    ausgleichObergrenzeArt28Abs2Eingehalten 20251230 .resilienzEinleitenderTeil false 5 = true ∧
    ausgleichObergrenzeArt28Abs2Eingehalten 20251230 .resilienzEinleitenderTeil false 6 = false ∧
    ausgleichObergrenzeArt28Abs2Eingehalten 20251230 .resilienzEinleitenderTeil true 15 = true ∧
    ausgleichObergrenzeArt28Abs2Eingehalten 20251230 .resilienzEinleitenderTeil true 16 = false ∧
    ausgleichObergrenzeArt28Abs2Eingehalten 20251230 .oekologischeNachhaltigkeitBuchstA false 20 = true := by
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
  erfuelltAuswahlkriterienUndAusgewaehlt : Option Bool := none
  istKmuOderStartUp : Bool := false
  erheblichesRisikoFestgestelltArt33Abs5 : Option Bool := none
  aussergewoehnlichesRisikoOhneSchutzmassnahmen : Option Bool := none
deriving DecidableEq, Repr

/-- Prüft, ob die Mitgliedstaaten nach **Art. 33 Abs. 2 Satz 2** auf Antrag zur Einrichtung eines
    Reallabors verpflichtet sind. -/
def reallaborEinrichtungAufAntragPflichtArt33
    (lesart : LesartArt33Abs2Antragsrecht) (r : ReallaborLageArt33) : Ergebnis :=
  if r.datum < stichtagReallaboreUndDurchfuehrungsakte then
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
      ergebnisUnd (optionBoolZuErgebnis r.erfuelltAuswahlkriterienUndAusgewaehlt)
        (optionBoolNichtZuErgebnis r.aussergewoehnlichesRisikoOhneSchutzmassnahmen)

/-- Prüft, ob eine **sofortige Aussetzung** des Entwicklungs- und Testverfahrens nach
    **Art. 33 Abs. 5 Satz 3** zwingend geboten ist. -/
def reallaborSofortigeAussetzungGebotenArt33Abs5 (r : ReallaborLageArt33) : Ergebnis :=
  optionBoolZuErgebnis r.erheblichesRisikoFestgestelltArt33Abs5

/-- Prüft den **vorrangigen Zugang für KMU und Start-up-Unternehmen** nach **Art. 34 Abs. 1 Buchst. a**. -/
def reallaborVorrangKmuArt34 (lesart : LesartArt33Abs2Antragsrecht) (r : ReallaborLageArt33) : Ergebnis :=
  if !r.istKmuOderStartUp then
    .nein
  else
    reallaborEinrichtungAufAntragPflichtArt33 lesart r

theorem reallaborEinrichtungAufAntragPflichtArt33_monoton
    (lesart : LesartArt33Abs2Antragsrecht) (r₁ r₂ : ReallaborLageArt33)
    (heq : r₁.datum = r₂.datum ∧ r₁.technologieArt = r₂.technologieArt)
    (ha : optionBoolInfoLe r₁.erfuelltAuswahlkriterienUndAusgewaehlt r₂.erfuelltAuswahlkriterienUndAusgewaehlt)
    (hr : optionBoolInfoLe r₁.aussergewoehnlichesRisikoOhneSchutzmassnahmen
                           r₂.aussergewoehnlichesRisikoOhneSchutzmassnahmen) :
    ergebnisInfoLe (reallaborEinrichtungAufAntragPflichtArt33 lesart r₁)
      (reallaborEinrichtungAufAntragPflichtArt33 lesart r₂) := by
  rcases heq with ⟨hd, ht⟩
  unfold reallaborEinrichtungAufAntragPflichtArt33
  rw [hd, ht]
  split
  · exact ergebnisInfoLe_refl _
  · dsimp only
    cases r₂.technologieArt <;> dsimp only <;> split
    · exact ergebnisInfoLe_refl _
    · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton ha) (optionBoolNichtZuErgebnis_monoton hr)
    · exact ergebnisInfoLe_refl _
    · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton ha) (optionBoolNichtZuErgebnis_monoton hr)
    · exact ergebnisInfoLe_refl _
    · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton ha) (optionBoolNichtZuErgebnis_monoton hr)

theorem reallabore_art33_34_grenzen_und_asymmetrie :
    let lageAndere : ReallaborLageArt33 :=
      { datum := 20250330
        technologieArt := .andereInnovativeArt3Nr13
        erfuelltAuswahlkriterienUndAusgewaehlt := some true
        istKmuOderStartUp := true
        erheblichesRisikoFestgestelltArt33Abs5 := some true
        aussergewoehnlichesRisikoOhneSchutzmassnahmen := some false }
    let lageVorStichtag : ReallaborLageArt33 :=
      { lageAndere with datum := 20250329, technologieArt := .innovativeNettoNullArt3Nr12 }
    reallaborEinrichtungAufAntragPflichtArt33 .woertlichNurInnovativeNettoNull lageVorStichtag = .nein ∧
    reallaborEinrichtungAufAntragPflichtArt33 .woertlichNurInnovativeNettoNull lageAndere = .nein ∧
    reallaborEinrichtungAufAntragPflichtArt33 .systematischAuchAndereInnovative lageAndere = .ja ∧
    reallaborVorrangKmuArt34 .systematischAuchAndereInnovative lageAndere = .ja ∧
    reallaborSofortigeAussetzungGebotenArt33Abs5 lageAndere = .ja := by
  decide

end EuLawLean.NZIA
