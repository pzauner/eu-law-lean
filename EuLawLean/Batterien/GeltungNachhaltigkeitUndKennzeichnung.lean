import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Batterien-Verordnung (VO (EU) 2023/1542): Geltungsbereich, Nachhaltigkeit, Entfernbarkeit, Kennzeichnung und Konformität (Art. 1–20, Anhänge I–VIII)

Rechtsakt: Verordnung (EU) 2023/1542 des Europäischen Parlaments und des Rates vom 12. Juli 2023
über Batterien und Altbatterien, zur Änderung der Richtlinie 2008/98/EG und der Verordnung (EU)
2019/1020 und zur Aufhebung der Richtlinie 2006/66/EG (Batterien-VO).

Fassung: Konsolidierte (nicht amtliche) Fassung vom 13. 8. 2026 (`02023R1542-20260813`, inkl.
VO (EU) 2024/1781 [ESPR], VO (EU) 2025/1561 [2-Jahres-Verschiebung Kapitel VII], VO (EU) 2026/1738
[Altfahrzeuge-VO] sowie der Berichtigungen bis ABl. L 90285 vom 10. 4. 2026 [`R(13)`]; spätere
Berichtigungen `R(14)` [28. 7. 2026, nur FIN] und `R(15)` [19. 10. 2026, nur BUL] betreffen
DE/EN/FR nicht) **sowie** die nach dem Konsolidierungsstichtag erlassene und am 11. 11. 2026 in
Kraft getretene Delegierte Verordnung (EU) 2026/1770 der Kommission vom 14. Juli 2026 (ABl. L
2026/1770 vom 22. 10. 2026, `32026R1770`), die **Art. 11 Abs. 2** neu fasst.

Modelliert:
* **Art. 1, Art. 3 (Anwendungsbereich, Ausnahmen & fünf Batteriekategorien):**
  - Bereichsausnahmen nach Art. 1 Abs. 5 (wesentliche Sicherheitsinteressen/Militär, Weltraum) sowie
    Teilausnahme nach Art. 1 Abs. 6 (Sicherheit kerntechnischer Anlagen: nur Kapitel III und IX
    ausgenommen);
  - Abgrenzung der fünf Batteriekategorien (`Gerätebatterie`, `LV-Batterie`, `Starterbatterie`,
    `Industriebatterie`, `Elektrofahrzeugbatterie`) als `Option BatterieKategorie` anhand getrennter
    Merkmale für Klasse M/N/O, typgenehmigte Klasse L (`> 25 kg` → EV, `≤ 25 kg` gekapselt → LV),
    sonstige leichte Radfahrzeuge (`≤ 25 kg` gekapselt → LV, `> 25 kg` → Industriebatterie, nicht
    EV!), Gewichtsschwelle `≤ 5 kg` vs. `> 5 kg` sowie ehrlichem `none` bei nicht gekapselten,
    nicht industriellen Batterien `≤ 5 kg` (Textlücke zwischen Art. 3 Nr. 9 und Nr. 13);
  - `> 2 kWh`-Kapazitätsschwelle (`> 2000 Wh` vs. `≤ 2000 Wh`) für Industriebatterien sowie
    Zweitnutzungs- und Wiederaufarbeitungsdefinition (Art. 3 Nr. 29–32: `≥ 90 %` Kapazität und
    `≤ 3 %` Zellen-Alterungszustandsabweichung).
* **Art. 5–6 & Anhang I (Allgemeines Sicherheitsgebot & Stoffbeschränkungen):**
  - Massenanteil-Obergrenzen in ppm (`1 % = 10.000 ppm`): Quecksilber `≤ 5 ppm` (`0,0005 %`) für
    alle Batterien; Cadmium `≤ 20 ppm` (`0,002 %`) für Gerätebatterien; Blei `≤ 100 ppm` (`0,01 %`)
    für Gerätebatterien ab `18. 8. 2024` mit befristeter Ausnahme für Zink-Luft-Knopfzellen bis
    `18. 8. 2028`; M1/N1-Fahrzeug-Grenzwerte für Cadmium (`0,01 %`), Blei (`0,1 %`) und Cr(VI)
    (`0,1 %`);
  - Ausdrückliche Ausklammerung des Art. 11 aus dem Pflichtenkatalog des Art. 5 Abs. 1 Buchst. a
    (sowie Art. 17 Abs. 1 und Art. 18 Abs. 1).
* **Art. 7 (CO₂-Fußabdruck — Erklärung, Leistungsklasse, Höchstwert):**
  - Geltung für Elektrofahrzeugbatterien, wiederaufladbare Industriebatterien **`> 2 kWh`** (exakt
    `2000 Wh` ist befreit!) und LV-Batterien mit gestaffelten Mindeststichtagen und einheitlicher
    Sekundärrechts-Semantik (`Option SekundaerrechtStand`: `none` = unbekannt → `.offen`,
    `some .nochNichtErlassen` → `.nein`, `some (.giltAb dSek)` → `datum ≥ max dGesetz dSek`);
  - Zweitnutzungsausnahme nach Art. 7 Abs. 5 ohne Frist- oder Nachweisklausel.
* **Art. 8 (Rezyklatgehalt):**
  - Dokumentation ab `18. 8. 2028` (LV-Batterien ab `18. 8. 2033`), Mindestquoten ab `18. 8. 2031`
    (`16 %` Co, `85 %` Pb, `6 %` Li, `6 %` Ni) und ab `18. 8. 2036` (`26 %` Co, `85 %` Pb, `12 %` Li,
    `15 %` Ni; inkl. LV-Batterien) für Industriebatterien **`> 2 kWh`** ohne reinen externen
    Speicher, Elektrofahrzeug- und Starterbatterien.
* **Art. 9–10 (Elektrochemische Leistung und Haltbarkeit):**
  - Allzweck-Gerätebatterien ohne Knopfzellen (Art. 9 mit `Option SekundaerrechtStand`) sowie
    wiederaufladbare Industriebatterien `> 2 kWh`, LV- und Elektrofahrzeugbatterien (Art. 10),
    einschließlich der asymmetrischen Nachweispflicht in Art. 10 Abs. 4 gegenüber Art. 7 Abs. 5 und
    Art. 8 Abs. 4.
* **Art. 11 (Entfernbarkeit und Austauschbarkeit ab `18. 2. 2027`, i. d. F. VO (EU) 2026/1770):**
  - Endnutzer-Entfernbarkeit für Gerätebatterien (Art. 11 Abs. 1), Fachleute-Entfernbarkeit inkl.
    einzelner Zellen für LV-Batterien (Art. 11 Abs. 5);
  - Datumsabhängige Fassungsbestimmung (`geltendeFassungArt11Abs2`: ab `11. 11. 2026` gilt stets
    Delegierte VO (EU) 2026/1770 `32026R1770` mit Buchst. `a–h`; optionaler historischer/
    kontrafaktischer Vergleich gegen `02023R1542-20260813` mit `a–b`), kumulatives
    Sicherheitserfordernis für `a, c–h` (nicht aber `b`) nach Art. 11 Abs. 2 UAbs. 2 sowie
    spezialgesetzlicher Vorbehalt (`.offen`) für elektrisches Spielzeug ab `1. 8. 2030` gemäß
    Art. 11 Abs. 1 UAbs. 4 i. V. m. ErwG 4 DelVO (EU) 2026/1770 (Spielzeug-VO (EU) 2025/2509);
  - Stromkontinuitäts- / Datenintegritätsausnahme (Art. 11 Abs. 3, Default `none` → `.offen`),
    5-Jahres-Ersatzteilverfügbarkeit (Art. 11 Abs. 7) und **kategorisches
    Software-Behinderungsverbot** (Art. 11 Abs. 8).
* **Art. 12–14 (Sicherheit stationärer BESS, Kennzeichnung/QR-Code, SoH & BMS-Daten):**
  - Sicherheit stationärer Batterie-Energiespeichersysteme (Art. 12);
  - Kennzeichnungsstichtage (`18. 8. 2025` Symbol „getrennte Sammlung“ mit `0,47 × 0,47 cm`-Ausnahme,
    **gleitender Stichtag** für allgemeine Kennzeichnung/Kapazität nach Art. 13 Abs. 1–3:
    `max 20260818 (DVO nach Art. 13 Abs. 10 + 18 Monate)` über `Option SekundaerrechtStand` —
    CELLAR weist bis heute keinen Durchführungsrechtsakt nach Art. 13 Abs. 10 aus!; `18. 2. 2027`
    QR-Code mit Verweis auf den Art.-52-Abs.-3-Bericht für Nicht-Pass-Batterien),
    Schwermetallzeichen (`Cd > 0,002 %`, `Pb > 0,004 %`);
  - BMS-Lesezugriff auf Alterungszustand/Lebensdauer ab `18. 8. 2024` (Art. 14 Abs. 1–2) sowie
    obligatorische Software-Reset-Funktion samt Haftungsausschluss des ursprünglichen Erzeugers
    (Art. 14 Abs. 3).
* **Art. 17–20 (Konformitätsbewertung, EU-Konformitätserklärung, CE-Kennzeichnung):**
  - Zulässige Module nach Art. 17 Abs. 1–3 (`Modul A`, `Modul D1`, `Modul G`, zwingende
    Drittbeteiligung bei Art. 7/8 erst ab 12 Monaten nach erster Veröffentlichung der
    Art.-30-Abs.-2-Liste gemäß Art. 96 Abs. 2 Buchst. b, reines Modul A bei Zweitnutzung für
    Art. 6, 9, 10, 12, 13, 14); Abdeckungsumfang von Art. 18 und CE-Anbringung (Art. 20) ohne
    Art. 11.

Fassungs- und Standtypen (keine abweichenden Rechtslesarten in diesem Modul):
* `FassungArt11Abs2`: Bildet den Normenstand von Art. 11 Abs. 2 ab (`konsolidierung20260813`
  mit `a–b` vs. `mitDelegierterVO2026_1770` mit `a–h` ab Inkrafttreten `11. 11. 2026`; im Regelfall
  automatisch aus dem Datum abgeleitet, optional für historische Fassungsvergleiche überschreibbar).
* `SekundaerrechtStand`: Einheitliche Trennung für Sekundärrechts-Stichtage (Art. 7, Art. 9,
  Art. 13 Abs. 1–3, Art. 17 Abs. 2) zwischen `some .nochNichtErlassen` (Pflicht gilt noch nicht →
  `.nein`), `some (.giltAb d)` (Vergleich gegen `max gesetzlStichtag d`) und `none` (im Sachverhalt
  unbekannt → `.offen`).

Nicht modelliert:
* Strengste-Kategorie-Kollisionsregel bei Mehrfachzuordnung nach Art. 1 Abs. 3 UAbs. 2 sowie die
  Gleichstellung einzelner Batteriezellen oder -module nach Art. 1 Abs. 4.
* Spezialgesetzliche Sicherheitsanforderungen für elektrisches Spielzeug ab `1. 8. 2030` nach der
  Spielzeug-Verordnung (EU) 2025/2509 (`32025R2509`, nicht im Manifest; Vorbehalt nach Art. 11
  Abs. 1 UAbs. 4 i. V. m. ErwG 4 DelVO (EU) 2026/1770 liefert daher `.offen`).
* Nicht verbindliche Kommissionsleitlinien zur Anwendung von Art. 11 (Bekanntmachung `C/2025/214`
  vom 10. 1. 2025 sowie aktualisierte Leitlinien `52026XC05531` vom 22. 10. 2026 — Auslegungshilfen,
  keine Rechtsakte; ebenso redaktionelle Kleinfehler in der EN-Fassung von `32026R1770` Buchst. d
  [„batteries. when“]).
* Einzelne technische Berechnungsformeln für den CO₂-Fußabdruck in Anhang II, die konkreten
  Parameterwerte der noch zu erlassenden delegierten Rechtsakte nach Art. 7–10 sowie die
  detaillierten Prüflisten der Anhänge III, IV, V und VII.
* Die Ausfüllung unbestimmter Rechtsbegriffe („leicht zu entfernen“, „angemessener Preis“,
  „erforderlich im Interesse der Sicherheit“, „Wahrung der Rechte des geistigen Eigentums“): diese
  werden als `Option Bool` übergeben und liefern bei `none` ehrlich `Ergebnis.offen`.
-/

namespace EuLawLean.Batterien

open EuLawLean

/-! ## Rechtsakt-Metadaten und gemeinsame Hilfstypen -/

/-- Verordnung (EU) 2023/1542 über Batterien und Altbatterien in der konsolidierten Fassung vom
    13. August 2026. -/
def batterienVO : Rechtsakt where
  celex := "02023R1542-20260813"
  kurz := "Batterien-VO"
  titel := "Verordnung (EU) 2023/1542 über Batterien und Altbatterien"
  fassung := "konsolidierte Fassung vom 13. 8. 2026 (inkl. VO (EU) 2024/1781, VO (EU) 2025/1561, VO (EU) 2026/1738 und Berichtigungen bis R(13) vom 10. 4. 2026)"

/-- Delegierte Verordnung (EU) 2026/1770 der Kommission vom 14. Juli 2026 (ABl. L vom 22. 10. 2026,
    in Kraft ab 11. 11. 2026) zur Neufassung von Art. 11 Abs. 2 Batterien-VO. -/
def delegierteVO2026_1770 : Rechtsakt where
  celex := "32026R1770"
  kurz := "DelVO (EU) 2026/1770"
  titel := "Delegierte Verordnung (EU) 2026/1770 hinsichtlich der Ausnahmen in Bezug auf die Entfernbarkeit und Austauschbarkeit von Gerätebatterien"
  fassung := "Amtsblatt L, 2026/1770 vom 22. 10. 2026 (in Kraft seit 11. 11. 2026)"

/-- Kalenderdatum im ISO-Format `JJJJMMTT` (z. B. `20270218` = 18. Februar 2027). -/
abbrev DatumZahl := Nat

/-- Dreiwertige Konjunktion (`Ergebnis`): `.nein` dominiert, nur zwei `.ja` ergeben `.ja`. -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion (`Ergebnis`): `.ja` dominiert, nur zwei `.nein` ergeben `.nein`. -/
def ergebnisOder : Ergebnis → Ergebnis → Ergebnis
  | .ja, _ => .ja
  | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation (`Ergebnis`). -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Eindeutiger Wahrheitswert als `Ergebnis`. -/
def vonBool (b : Bool) : Ergebnis :=
  if b then .ja else .nein

/-- Ehrliche Umwandlung eines optional geklärten Sachverhaltsmerkmals (`none` → `.offen`). -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Einheitlicher Stand eines für den Geltungsbeginn erforderlichen Sekundärrechtsakts
    (Art. 7 Abs. 1, Art. 9 Abs. 1, Art. 13 Abs. 1–3 i. V. m. Abs. 10, Art. 17 Abs. 2 i. V. m.
    Art. 96 Abs. 2 Buchst. b sowie Art. 85 Abs. 2).
    * `some .nochNichtErlassen`: Erforderlicher delegierter oder Durchführungsrechtsakt (bzw. Liste
      nach Art. 30 Abs. 2) ist nachweislich noch nicht erlassen/veröffentlicht → Pflicht gilt sicher
      noch **nicht** (`.nein`).
    * `some (.giltAb d)`: Sekundärrechtsakt ist erlassen; der um die jeweilige Vorlauffrist
      verschobene Geltungsbeginn liegt am Datum `d`.
    * `none` (als `Option SekundaerrechtStand`): Stand des Sekundärrechtsakts ist im Sachverhalt
      unbekannt → ehrlich `.offen`. -/
inductive SekundaerrechtStand where
  | nochNichtErlassen
  | giltAb (geltungsbeginn : DatumZahl)
deriving DecidableEq, Repr

/-- Zentrale Stichtage der Kapitel I–IV (JJJJMMTT).
    Hinweis: `stichtagEVCo2Erklaerung`, `stichtagIndustrieCo2Erklaerung` und
    `stichtagAllgemeineKennzeichnungMindest` sind jeweils nur **gesetzliche Mindeststichtage**
    („je nachdem, welcher Zeitpunkt der spätere ist“ i. V. m. dem jeweiligen Sekundärrechtsakt!). -/
def stichtagInkrafttreten : DatumZahl := 20230817
def stichtagAllgemeineGeltung : DatumZahl := 20240218
def stichtagKapitelVIUndKonformitaet : DatumZahl := 20240818
def stichtagEVCo2Erklaerung : DatumZahl := 20250218
def stichtagGetrennteSammlungSymbol : DatumZahl := 20250818
def stichtagIndustrieCo2Erklaerung : DatumZahl := 20260218
/-- Gesetzlicher Mindeststichtag für Art. 13 Abs. 1–3 („ab dem 18. August 2026 oder 18 Monate nach
    Inkrafttreten des Durchführungsrechtsakts gemäß Absatz 10, je nachdem, welcher Zeitpunkt der
    spätere ist“). CELLAR weist bis heute keinen Durchführungsrechtsakt nach Art. 13 Abs. 10 aus. -/
def stichtagAllgemeineKennzeichnungMindest : DatumZahl := 20260818
def stichtagDelVO2026_1770Inkrafttreten : DatumZahl := 20261111
def stichtagArt11UndQRCode : DatumZahl := 20270218
def stichtagIndustrieLeistungMin : DatumZahl := 20270818
def stichtagRezyklatDokuUndZinkLuftEnde : DatumZahl := 20280818
def stichtagSpielzeugAusnahmeEnde : DatumZahl := 20300731
def stichtagRezyklatStufe1 : DatumZahl := 20310818
def stichtagLvRezyklatDoku : DatumZahl := 20330818
def stichtagRezyklatStufe2 : DatumZahl := 20360818

/-! ## Wörtliche Zitate (`02023R1542-20260813`, `32026R1770`) -/

def art1_3 : Zitat := zitat "02023R1542-20260813" "Art. 1 Abs. 3"
  "Diese Verordnung gilt für alle Kategorien von Batterien, namentlich Gerätebatterien, \
  Starterbatterien, Batterien für leichte Verkehrsmittel (im Folgenden „LV-Batterien“), \
  Elektrofahrzeugbatterien und Industriebatterien, unabhängig von Form, Volumen, Gewicht, \
  Gestaltung, stofflicher Zusammensetzung, Typ, chemischer Zusammensetzung, Verwendung oder Zweck, \
  auch unabhängig davon, ob sie in andere Produkte eingebaut sind oder ihnen beigefügt werden oder \
  dafür ausgelegt sind."

def art1_3_uabs2 : Zitat := zitat "02023R1542-20260813" "Art. 1 Abs. 3 UAbs. 2"
  "Wenn in Verkehr gebrachte Batterien unter mehrere Kategorien fallen können, gilt für die Zwecke \
  des Kapitels II für sie die Kategorie, für die die strengsten vorgesehenen Anforderungen gelten."

def art1_5 : Zitat := zitat "02023R1542-20260813" "Art. 1 Abs. 5"
  "Diese Verordnung findet keine Anwendung auf Batterien, die in die folgenden Ausrüstungsgegenstände \
  eingebaut oder speziell für den Einbau in die folgenden Ausrüstungsgegenstände ausgelegt sind: a) \
  Ausrüstungsgegenstände, die mit dem Schutz der wesentlichen Sicherheitsinteressen der \
  Mitgliedstaaten, Waffen, Munition und Kriegsgerät, ausgenommen Produkte, die nicht für speziell \
  militärische Zwecke bestimmt sind, in Zusammenhang stehen, und b) Ausrüstungsgegenstände für den \
  Einsatz im Weltraum."

def art1_6 : Zitat := zitat "02023R1542-20260813" "Art. 1 Abs. 6"
  "Die Kapitel III und IX der vorliegenden Verordnung gelten nicht für Ausrüstungsgegenstände, die \
  speziell für die Sicherheit kerntechnischer Anlagen im Sinne von Artikel 3 der Richtlinie \
  2009/71/Euratom des Rates"

def art3_9_geraete : Zitat := zitat "02023R1542-20260813" "Art. 3 Abs. 1 Nr. 9"
  "„Gerätebatterie“ eine Batterie, die gekapselt ist, 5 kg oder weniger wiegt, nicht speziell für \
  die industrielle Verwendung ausgelegt ist und bei der es sich nicht um eine \
  Elektrofahrzeugbatterie, eine LV-Batterie oder eine Starterbatterie handelt;"

def art3_11_lv : Zitat := zitat "02023R1542-20260813" "Art. 3 Abs. 1 Nr. 11"
  "„Batterie für leichte Verkehrsmittel“ bzw. „LV-Batterie“ eine Batterie, die gekapselt ist, 25 kg \
  oder weniger wiegt, die speziell auf die Lieferung elektrischer Energie für die Traktion von \
  Radfahrzeugen ausgelegt ist, die ausschließlich von einem Elektromotor oder durch eine Kombination \
  aus Motor- und Muskelkraft angetrieben werden können"

def art3_13_industrie : Zitat := zitat "02023R1542-20260813" "Art. 3 Abs. 1 Nr. 13"
  "„Industriebatterie“ eine Batterie, die speziell für die industrielle Verwendung ausgelegt ist, die \
  nach der Vorbereitung zur Wiederverwendung oder der Vorbereitung zur Umnutzung für die \
  industrielle Verwendung bestimmt ist, oder jede andere Batterie, die mehr als 5 kg wiegt und weder \
  eine LV-Batterie, eine Elektrofahrzeugbatterie noch eine Starterbatterie ist;"

def art3_14_ev : Zitat := zitat "02023R1542-20260813" "Art. 3 Abs. 1 Nr. 14"
  "„Elektrofahrzeugbatterien“ eine Batterie, die speziell auf die Lieferung elektrischer Energie für \
  die Traktion von Hybrid- oder Elektrofahrzeugen der Klasse L im Sinne der Verordnung (EU) Nr. \
  168/2013 ausgelegt ist und mehr als 25 kg wiegt, oder eine Batterie, die speziell auf die \
  Lieferung elektrischer Energie für die Traktion von Hybrid- oder Elektrofahrzeugen der Klassen M, \
  N oder O im Sinne der Verordnung (EU) 2018/858 ausgelegt ist;"

def art3_32_wiederaufarbeitung : Zitat := zitat "02023R1542-20260813" "Art. 3 Abs. 1 Nr. 32"
  "zur Wiederherstellung einer Batteriekapazität von mindestens 90 % der ursprünglichen \
  Bemessungskapazität umfasst, wobei die einzelnen Batteriezellen einen einheitlichen \
  Alterungszustand mit Abweichungen von maximal 3 % untereinander aufweisen"

def art5_1 : Zitat := zitat "02023R1542-20260813" "Art. 5 Abs. 1"
  "Batterien dürfen nur dann in Verkehr gebracht oder in Betrieb genommen werden, wenn sie folgenden \
  Anforderungen entsprechen: a) den Nachhaltigkeits- und Sicherheitsanforderungen gemäß den Artikeln \
  6 bis 10 und Artikel 12 und b) den Kennzeichnungs- und Informationsanforderungen gemäß Kapitel III."

def art6_1 : Zitat := zitat "02023R1542-20260813" "Art. 6 Abs. 1"
  "Zusätzlich zu den in Anhang XVII der Verordnung (EG) Nr. 1907/2006 und in Artikel 4 Absatz 2 \
  Buchstabe a der Richtlinie 2000/53/EG niedergelegten Beschränkungen dürfen Batterien keine Stoffe \
  enthalten, für die Anhang I eine Beschränkung enthält, es sei denn, die Bedingungen dieser \
  Beschränkung werden erfüllt."

def art7_1_uabs1 : Zitat := zitat "02023R1542-20260813" "Art. 7 Abs. 1"
  "Bei Elektrofahrzeugbatterien, wiederaufladbaren Industriebatterien mit einer Kapazität von mehr \
  als 2 kWh und LV-Batterien wird für jedes Batteriemodell pro Erzeugerbetrieb im Einklang mit dem \
  in Unterabsatz 4 genannten Durchführungsrechtsakt eine Erklärung zum CO2-Fußabdruck erstellt"

def art7_5 : Zitat := zitat "02023R1542-20260813" "Art. 7 Abs. 5"
  "Für zur Wiederverwendung oder zur Umnutzung vorbereitete oder umgenutzte oder wiederaufgearbeitete \
  Batterien gelten die Absätze 1, 2 und 3 nicht, wenn sie, bevor sie diese Verfahren haben, bereits \
  in Verkehr gebracht oder in Betrieb genommen waren."

def art8_2 : Zitat := zitat "02023R1542-20260813" "Art. 8 Abs. 2"
  "Ab dem 18. August 2031 muss bei Industriebatterien mit einer Kapazität von mehr als 2 kWh, \
  ausgenommen Industriebatterien, die nur einen externen Speicher haben, Elektrofahrzeugbatterien \
  und Starterbatterien, die Kobalt, Blei, Lithium oder Nickel in Aktivmaterialien enthalten"

def art8_3 : Zitat := zitat "02023R1542-20260813" "Art. 8 Abs. 3"
  "Ab dem 18. August 2036 muss bei Industriebatterien mit einer Kapazität von mehr als 2 kWh, \
  ausgenommen Industriebatterien, die nur einen externen Speicher haben, Elektrofahrzeugbatterien, \
  LV-Batterien und Starterbatterien"

def art9_1 : Zitat := zitat "02023R1542-20260813" "Art. 9 Abs. 1"
  "Ab dem 18. August 2028 oder 24 Monate nach dem Tag des Inkrafttretens des in Absatz 2 genannten \
  delegierten Rechtsakts, je nachdem, welcher Zeitpunkt der spätere ist, müssen die Parameter der \
  elektrochemischen Leistung und Haltbarkeit gemäß Anhang III bei Allzweck-Gerätebatterien, \
  ausgenommen Knopfzellen, die Mindestwerte erreichen"

def art10_1 : Zitat := zitat "02023R1542-20260813" "Art. 10 Abs. 1"
  "Ab dem 18. August 2024 müssen wiederaufladbaren Industriebatterien mit einer Kapazität von mehr \
  als 2 kWh, LV-Batterien und Elektrofahrzeugbatterien Unterlagen mit den Werten für die Parameter \
  der elektrochemischen Leistung und Haltbarkeit gemäß Anhang IV Teil A beiliegen."

def art10_4 : Zitat := zitat "02023R1542-20260813" "Art. 10 Abs. 4"
  "Für zur Wiederverwendung oder zur Umnutzung vorbereitete oder umgenutzte oder wiederaufgearbeitete \
  Batterien gelten die Absätze 1, 2 und 3 nicht, wenn der Wirtschaftsakteur, der die Batterien in \
  Verkehr bringt oder in Betrieb nimmt, den Nachweis dafür erbringt, dass die Batterien, bevor sie \
  diese Verfahren durchlaufen haben, bereits vor den für diese Verpflichtungen gemäß den genannten \
  Absätzen geltenden Fristen in Verkehr gebracht oder in Betrieb genommen waren."

def art11_1 : Zitat := zitat "02023R1542-20260813" "Art. 11 Abs. 1"
  "Natürliche oder juristische Personen, die Produkte, in die Gerätebatterien eingebaut sind, in \
  Verkehr bringen, sorgen dafür, dass diese Batterien vom Endnutzer jederzeit während der \
  Lebensdauer des Produkts leicht entfernt und ausgetauscht werden können. Diese Verpflichtung gilt \
  nicht für einzelne Zellen oder sonstige Teile einer Batterie, sondern nur für die ganze Batterie."

def art11_1_uabs4 : Zitat := zitat "02023R1542-20260813" "Art. 11 Abs. 1 UAbs. 4"
  "Im Zusammenhang mit der Entfernbarkeit und der Austauschbarkeit von Batterien durch Endnutzer \
  geltende besondere Bestimmungen zum besseren Schutz der Umwelt und der menschlichen Gesundheit, \
  die in Rechtsvorschriften der Union für Elektro- und Elektronikgeräte im Sinne von Artikel 3 \
  Absatz 1 Buchstabe a der Richtlinie 2012/19/EU festgelegt sind, bleiben von diesem Absatz \
  unberührt."

def delVO2026_1770_erwg4 : Zitat := zitat "32026R1770" "ErwG 4"
  "In der Verordnung (EU) 2025/2509 des Europäischen Parlaments und des Rates (3) ist festgelegt, \
  dass elektrisches Spielzeug mit Batterien, bei denen es sich um kleine Teile handelt, ab 1. \
  August 2030 so gestaltet werden muss, dass sichergestellt ist, dass die Batterie ohne den Einsatz \
  eines Werkzeugs nicht zugänglich ist, und dass, wenn die Größe oder Art des Spielzeugs dies \
  erfordert, eine wiederaufladbare Batterie stattdessen so gestaltet werden kann, dass sie \
  unzugänglich ist und nur von unabhängigen Fachleuten entfernt oder ausgetauscht werden kann."

def art11_2_konsolidiert : Zitat := zitat "02023R1542-20260813" "Art. 11 Abs. 2"
  "Abweichend von Absatz 1 können die folgenden Produkte, in die Gerätebatterien eingebaut sind, so \
  ausgelegt sein, dass die Batterie nur von unabhängigen Fachleuten entfernt und ausgetauscht werden \
  kann: a) abwaschbare oder abspülbare Geräte, die speziell für den Betrieb in einer Umgebung \
  ausgelegt sind, in der regelmäßig Spritzwasser-, Strahlwasser- oder Unter-Wasser-Bedingungen \
  herrschen; b) professionelle medizinische Bildgebungs- und Strahlentherapiegeräte im Sinne von \
  Artikel 2 Nummer 1 der Verordnung (EU) 2017/745 und In-vitro-Diagnostika im Sinne von Artikel 2 \
  Nummer 2 der Verordnung (EU) 2017/746. Die Ausnahme gemäß Buchstabe a gilt nur, wenn eine solche \
  Ausnahme im Interesse der Sicherheit des Nutzers und des Geräts erforderlich ist."

def art11_2_delVO2026_1770 : Zitat := zitat "32026R1770" "Art. 1"
  "Die Ausnahmen gemäß den Buchstaben a, c, d, e, f, g und h gelten nur, wenn eine solche Ausnahme \
  im Interesse der Sicherheit des Nutzers und des Geräts erforderlich ist."

def art11_2_d_spielzeug : Zitat := zitat "32026R1770" "Art. 1"
  "bis zum 31. Juli 2030 elektrisches Spielzeug, das wiederaufladbare Batterien enthält, wenn die \
  Ausnahme aufgrund der Art oder Größe des Spielzeugs erforderlich ist, um gemäß Artikel 10 Absatz 2 \
  der Richtlinie 2009/48/EG bei Verwendung des Spielzeugs dessen Sicherheit zu gewährleisten;"

def art11_3 : Zitat := zitat "02023R1542-20260813" "Art. 11 Abs. 3"
  "Die Vorgaben gemäß Absatz 1 gelten nicht, wenn die Kontinuität der Stromversorgung gewahrt werden \
  muss und eine dauerhafte Verbindung zwischen dem Produkt und der betreffenden Gerätebatterie aus \
  Gründen der Sicherheit des Nutzers und des Geräts oder — bei Produkten, deren Hauptfunktion darin \
  besteht, Daten zu sammeln und zu liefern — aus Gründen der Datenintegrität erforderlich ist."

def art11_5 : Zitat := zitat "02023R1542-20260813" "Art. 11 Abs. 5"
  "Natürliche oder juristische Personen, die Produkte, in die LV-Batterien eingebaut sind, in Verkehr \
  bringen, sorgen dafür, dass diese Batterien sowie die einzelnen im Batteriesatz enthaltenen \
  Batteriezellen von unabhängigen Fachleuten jederzeit während der Lebensdauer des Produkts leicht \
  entfernt und ausgetauscht werden können."

def art11_7 : Zitat := zitat "02023R1542-20260813" "Art. 11 Abs. 7"
  "Natürliche oder juristische Personen, die Produkte, in die Gerätebatterien oder LV-Batterien \
  eingebaut sind, in Verkehr bringen, sorgen dafür, dass diese Batterien nach dem Inverkehrbringen \
  der letzten Einheit des Ausrüstungsmodells noch für mindestens fünf Jahre zu einem angemessenen \
  und nichtdiskriminierenden Preis für unabhängige Fachleute und Endnutzer als Ersatzteil für den \
  batteriebetriebenen Ausrüstungsgegenstand erhältlich sind."

def art11_8 : Zitat := zitat "02023R1542-20260813" "Art. 11 Abs. 8"
  "Software darf nicht dazu verwendet werden, den Austausch einer Gerätebatterie oder einer \
  LV-Batterie, oder ihrer wesentlichen Komponenten, gegen eine andere kompatible Batterie oder \
  andere kompatible wesentliche Komponenten zu erschweren."

def art12_1 : Zitat := zitat "02023R1542-20260813" "Art. 12 Abs. 1"
  "In Verkehr gebrachte oder in Betrieb genommene stationäre Batterie-Energiespeichersysteme müssen \
  bei normalem Betrieb und bestimmungsgemäßer Verwendung sicher sein."

def art13_1 : Zitat := zitat "02023R1542-20260813" "Art. 13 Abs. 1"
  "Ab dem 18. August 2026 oder 18 Monate nach dem Tag des Inkrafttretens des in Absatz 10 genannten \
  Durchführungsrechtsakts, je nachdem, welcher Zeitpunkt der spätere ist, tragen Batterien eine \
  Kennzeichnung, die die in Anhang VI Teil A aufgeführten allgemeinen Informationen über Batterien \
  enthält."

def art13_10 : Zitat := zitat "02023R1542-20260813" "Art. 13 Abs. 10"
  "Die Kommission erlässt bis zum 18. August 2025 Durchführungsrechtsakte zur Festlegung \
  harmonisierter Spezifikationen für die in den Absätzen 1, 2 und 3 des vorliegenden Artikels \
  genannten Kennzeichnungsanforderungen."

def art13_4 : Zitat := zitat "02023R1542-20260813" "Art. 13 Abs. 4"
  "Ab dem 18. August 2025 werden alle Batterien mit dem Symbol „getrennte Sammlung“ gemäß den \
  Anforderungen in Anhang VI Teil B gekennzeichnet."

def art13_5 : Zitat := zitat "02023R1542-20260813" "Art. 13 Abs. 5"
  "Alle Batterien, die mehr als 0,002 % Cadmium oder mehr als 0,004 % Blei enthalten, sind mit dem \
  chemischen Zeichen für das betreffende Metall (Cd oder Pb) zu kennzeichnen."

def art13_6 : Zitat := zitat "02023R1542-20260813" "Art. 13 Abs. 6"
  "Ab dem 18. Februar 2027 werden alle Batterien im Einklang mit Anhang VI Teil C mit einem QR-Code \
  gekennzeichnet. Über den QR-Code kann auf Folgendes zugegriffen werden: a) bei LV-Batterien, \
  Industriebatterien mit einer Kapazität von mehr als 2 kWh und Elektrofahrzeugbatterien: auf den \
  Batteriepass gemäß Artikel 77; b) bei anderen Batterien: auf die einschlägigen Informationen gemäß \
  den Absätzen 1 bis 5: auf die Konformitätserklärung gemäß Artikel 18, den Bericht gemäß Artikel 52 \
  Absatz 3 und die Informationen über die Abfallvermeidung und Bewirtschaftung von Altbatterien \
  gemäß Artikel 74 Absatz 1 Buchstaben a bis f;"

def art14_1_2 : Zitat := zitat "02023R1542-20260813" "Art. 14 Abs. 1–2"
  "Ab dem 18. August 2024 sind im Batteriemanagementsystem von stationären \
  Batterie-Energiespeichersystemen, LV-Batterien und Elektrofahrzeugbatterien aktuelle Daten zu den \
  Parametern zur Bestimmung des Alterungszustands und der voraussichtlichen Lebensdauer der Batterie \
  gemäß Anhang VII enthalten."

def art14_3 : Zitat := zitat "02023R1542-20260813" "Art. 14 Abs. 3"
  "Das Batteriemanagementsystem umfasst eine Funktion zum Zurücksetzen der Software, damit \
  Wirtschaftsakteure, die die Batterie zur Wiederverwendung oder Umnutzung vorbereiten oder umnutzen \
  oder wiederaufarbeiten bei Bedarf eine andere Software für das Batteriemanagementsystem laden \
  können. Wird die Funktion zum Zurücksetzen der Software verwendet, so haftet der ursprüngliche \
  Batterieerzeuger nicht für Beeinträchtigungen der Sicherheit oder des Funktionierens der Batterie, \
  die möglicherweise darauf zurückzuführen sind, dass nach dem Inverkehrbringen der Batterie eine \
  neue Software für das Batteriemanagementsystem geladen wurde."

def art17_1_3 : Zitat := zitat "02023R1542-20260813" "Art. 17 Abs. 1"
  "Die Bewertung der Konformität von Batterien mit den in den Artikeln 6, 9, 10, 12, 13 und 14 \
  genannten Anforderungen erfolgt nach einem der folgenden Verfahren:"

def art18_1 : Zitat := zitat "02023R1542-20260813" "Art. 18 Abs. 1"
  "Mit der EU-Konformitätserklärung wird erklärt, dass die Erfüllung der in den Artikeln 6 bis 10 \
  sowie 12, 13 und 14 genannten Anforderungen nachgewiesen wurde."

def anhangI_quecksilber : Zitat := zitat "02023R1542-20260813" "Anhang I"
  "In Batterien darf der Massenanteil Quecksilber nicht mehr als 0,0005 % (ausgedrückt als \
  metallisches Quecksilber) betragen"

def anhangI_cadmium : Zitat := zitat "02023R1542-20260813" "Anhang I"
  "In Gerätebatterien darf der Massenanteil Cadmium nicht mehr als 0,002 % (ausgedrückt als \
  metallisches Cadmium) betragen"

def anhangI_blei : Zitat := zitat "02023R1542-20260813" "Anhang I"
  "Ab dem 18. August 2024 darf der Massenanteil Blei in Gerätebatterien nicht mehr als 0,01 % \
  (ausgedrückt als metallisches Blei) betragen, unabhängig davon, ob die Batterien in Geräten \
  enthalten oder verbaut sind. 2. Bis zum 18. August 2028 gilt die Beschränkung nach Nummer 1 nicht \
  für Zink-Luft-Gerätebatterien in Form von Knopfzellen."

/-! ## 1. Anwendungsbereich, Ausnahmen und fünf Batteriekategorien (Art. 1, Art. 3) -/

/-- Vollständige Bereichsausnahmen nach Art. 1 Abs. 5. -/
inductive AusschlussArt1Abs5 where
  | keiner
  /-- Wesentliche Sicherheitsinteressen, Waffen, Munition, Kriegsgerät (Art. 1 Abs. 5 Buchst. a). -/
  | militaerischUndSicherheit
  /-- Einsatz im Weltraum (Art. 1 Abs. 5 Buchst. b). -/
  | weltraum
deriving DecidableEq, Repr

/-- Die fünf Batteriekategorien nach Art. 1 Abs. 3 und Art. 3 Abs. 1 Nr. 9–14. -/
inductive BatterieKategorie where
  /-- Art. 3 Nr. 9: gekapselt, `≤ 5 kg`, nicht industriell/EV/LV/Starter. -/
  | geraeteBatterie
  /-- Art. 3 Nr. 11: gekapselt, `≤ 25 kg`, Traktion leichter Radfahrzeuge (inkl. Klasse L). -/
  | lvBatterie
  /-- Art. 3 Nr. 12: Starter-, Beleuchtungs- oder Zündbatterie (SLI). -/
  | starterBatterie
  /-- Art. 3 Nr. 13: industriell ausgelegt oder `> 5 kg` (sofern nicht LV/EV/Starter). -/
  | industrieBatterie
  /-- Art. 3 Nr. 14: Traktion Klasse L `> 25 kg` oder Klassen M, N, O. -/
  | elektrofahrzeugBatterie
deriving DecidableEq, Repr

/-- Lebenszyklus- und Zweitnutzungsstatus einer Batterie (Art. 3 Nr. 29–32). -/
inductive ZweitnutzungStatus where
  | neu
  | vorbereitetZurWiederverwendung
  | vorbereitetZurUmnutzung
  | umgenutzt
  | wiederaufgearbeitet
deriving DecidableEq, Repr

/-- Ist die Batterie in einem der vier Zweitnutzungsverfahren nach Art. 3 Nr. 29–32 gewesen? -/
def istZweitnutzung : ZweitnutzungStatus → Bool
  | .neu => false
  | _ => true

/-- Art. 3 Abs. 1 Nr. 32: Erfüllt ein technisches Verfahren an einer gebrauchten Batterie die
    quantitativen Schwellenwerte für eine „Wiederaufarbeitung“ (`≥ 90 %` ursprüngliche
    Bemessungskapazität und `≤ 3 %` Abweichung des Alterungszustands zwischen Einzelzellen)? -/
def erfuelltWiederaufarbeitungsSchwellenArt3Nr32
    (wiederhergestellteKapazitaetProzent : Nat)
    (maxZellAbweichungProzent : Nat)
    (gleicherUrsprungszweck : Bool) : Bool :=
  gleicherUrsprungszweck &&
    wiederhergestellteKapazitaetProzent ≥ 90 &&
    maxZellAbweichungProzent ≤ 3

/-- Sachverhalt zur Bestimmung der Batteriekategorie nach Art. 3 Abs. 1 Nr. 9–14.
    Wichtig (Art. 3 Nr. 11 vs. Nr. 14): Typgenehmigte Fahrzeuge der **Klasse L** (VO (EU) Nr.
    168/2013) und **sonstige leichte Radfahrzeuge** (z. B. Pedelecs / Lastenrad-Pedelecs außerhalb
    der Klasse L) werden sauber getrennt, da Traktionsbatterien `> 25 kg` nur bei Klasse L
    (oder Klassen M/N/O) Elektrofahrzeugbatterien sind! -/
structure KategorieMerkmaleArt3 where
  /-- Gewicht der Batterie in Gramm (`5000` = `5 kg`, `25000` = `25 kg`). -/
  gewichtGramm : Nat
  /-- Ist die Batterie gekapselt? (Erforderlich für Gerätebatterie Nr. 9 und LV-Batterie Nr. 11). -/
  gekapselt : Bool
  /-- Traktion für Hybrid- / Elektrofahrzeug der Klassen M, N oder O (VO (EU) 2018/858)? -/
  fuerTraktionKlasseMNO : Bool
  /-- Traktion für typgenehmigtes Fahrzeug der Klasse L (VO (EU) Nr. 168/2013)? -/
  fuerTraktionKlasseL : Bool
  /-- Traktion für sonstiges leichtes Radfahrzeug (Elektromotor oder Kombination Motor/Muskelkraft)
      außerhalb der Klasse L (z. B. Pedelec / Lastenrad-Pedelec bis 25 km/h)? -/
  fuerTraktionSonstigesRadfahrzeug : Bool
  /-- Speziell für Anlasser, Beleuchtung oder Zündung (SLI) ausgelegt? -/
  fuerStarterBeleuchtungZuendung : Bool
  /-- Speziell für industrielle Verwendung ausgelegt oder nach Zweitnutzung dafür bestimmt? -/
  fuerIndustrielleVerwendung : Bool
deriving DecidableEq, Repr

/-- Bestimmung der Batteriekategorie nach Art. 3 Abs. 1 Nr. 9–14 als `Option BatterieKategorie`:
    * Traktion Klassen M, N, O → `some .elektrofahrzeugBatterie` (Nr. 14 Alt. 2);
    * Traktion Klasse L mit `> 25.000 g` → `some .elektrofahrzeugBatterie` (Nr. 14 Alt. 1);
    * Traktion Klasse L oder sonstiges Radfahrzeug mit `≤ 25.000 g` und gekapselt →
      `some .lvBatterie` (Nr. 11);
    * Starter/Beleuchtung/Zündung → `some .starterBatterie` (Nr. 12);
    * Industrielle Verwendung ODER Gewicht `> 5.000 g` (u. a. Traktionsakku `> 25 kg` für ein
      Nicht-Klasse-L-Radfahrzeug, z. B. Lastenrad-Pedelec!) → `some .industrieBatterie` (Nr. 13);
    * Gekapselt, `≤ 5.000 g`, nicht industriell/EV/LV/SLI → `some .geraeteBatterie` (Nr. 9);
    * **Nicht gekapselt, `≤ 5.000 g`, nicht industriell, nicht EV/LV/SLI** → **`none`**
      (Textlücke zwischen Art. 3 Nr. 9 [verlangt „gekapselt“] und Nr. 13 [verlangt industrielle
      Auslegung oder `> 5 kg`]; keine künstliche Zuordnung zur Industriebatterie!). -/
def bestimmeBatterieKategorie (m : KategorieMerkmaleArt3) : Option BatterieKategorie :=
  if m.fuerTraktionKlasseMNO then
    some .elektrofahrzeugBatterie
  else if m.fuerTraktionKlasseL && m.gewichtGramm > 25000 then
    some .elektrofahrzeugBatterie
  else if (m.fuerTraktionKlasseL || m.fuerTraktionSonstigesRadfahrzeug) &&
      m.gekapselt && m.gewichtGramm ≤ 25000 then
    some .lvBatterie
  else if m.fuerStarterBeleuchtungZuendung then
    some .starterBatterie
  else if m.fuerIndustrielleVerwendung || m.gewichtGramm > 5000 then
    some .industrieBatterie
  else if m.gekapselt then
    some .geraeteBatterie
  else
    none

/-- Anwendungsbereichsprüfung nach Art. 1 Abs. 5 und Abs. 6 für ein bestimmtes Kapitel
    (`istKapitelIIIoderIX = true` für Kapitel III Kennzeichnung und Kapitel IX Batteriepass). -/
def imAnwendungsbereichArt1
    (ausschluss : AusschlussArt1Abs5)
    (speziellFuerKerntechnischeSicherheit : Bool)
    (istKapitelIIIoderIX : Bool) : Bool :=
  match ausschluss with
  | .militaerischUndSicherheit | .weltraum => false
  | .keiner =>
      if speziellFuerKerntechnischeSicherheit && istKapitelIIIoderIX then false else true

/-- Zentrale Schwellenfunktion der Batterien-VO: Überschreitet eine Industriebatterie die
    **`> 2 kWh`-Kapazitätsgrenze** (`kapazitaetWh > 2000`)?
    Exakt `2000 Wh` (`2,0 kWh`) fällt **nicht** unter Art. 7, Art. 8, Art. 10 und Art. 77! -/
def istIndustrieUeber2kWh (kat : BatterieKategorie) (kapazitaetWh : Nat) : Bool :=
  kat == .industrieBatterie && kapazitaetWh > 2000

/-! ## 2. Stoffbeschränkungen (Art. 6 und Anhang I) -/

/-- Sachverhalt zur Prüfung der Stoffbeschränkungen nach Art. 6 Abs. 1 und Anhang I.
    Alle Massenanteile werden ganzzahlig in **ppm** angegeben (`1 % = 10.000 ppm`,
    `0,0005 % = 5 ppm`, `0,002 % = 20 ppm`, `0,004 % = 40 ppm`, `0,01 % = 100 ppm`,
    `0,1 % = 1.000 ppm`). -/
structure StoffSachverhaltArt6 where
  datum : DatumZahl
  kategorie : BatterieKategorie
  /-- Quecksilber-Massenanteil in ppm (Grenzwert: `≤ 5 ppm` = `0,0005 %`). -/
  quecksilberPpm : Nat
  /-- Cadmium-Massenanteil in ppm (Gerätebatterien: `≤ 20 ppm` = `0,002 %`). -/
  cadmiumPpm : Nat
  /-- Blei-Massenanteil in ppm (Gerätebatterien ab 18. 8. 2024: `≤ 100 ppm` = `0,01 %`). -/
  bleiPpm : Nat
  /-- Handelt es sich um eine Zink-Luft-Gerätebatterie in Form einer Knopfzelle (Anhang I Nr. 3.2:
      Blei-Ausnahme bis `18. 8. 2028`)? -/
  istZinkLuftKnopfzelle : Bool := false
  /-- In Fahrzeug der Klasse M1 oder N1 (VO (EU) 2018/858) eingebaut? -/
  inFahrzeugM1N1Eingebaut : Bool := false
  /-- Sechswertiges Chrom in homogenem Werkstoff in ppm (M1/N1: `≤ 1000 ppm` = `0,1 %`). -/
  chromVIPpm : Nat := 0
  /-- Greift eine der M1/N1-Altfahrzeug- / 12V- / 24V-Befreiungen nach Anhang I Nr. 2.3, 3.4, 3.6, 3.8? -/
  m1n1AusnahmeAnhangI : Bool := false
  /-- Verwendung im Rahmen wissenschaftlicher FuE (Art. 6 Abs. 3; gilt nur für nach Abs. 2 neu
      erlassene Beschränkungen, nicht für bestehende Anhang-I-Einträge). -/
  fuerWissenschaftlicheFuE : Bool := false
deriving DecidableEq, Repr

/-- Prüfung der Stoffkonformität nach Art. 6 Abs. 1 i. V. m. Anhang I (`02023R1542-20260813`). -/
def stoffKonformArt6 (s : StoffSachverhaltArt6) : Bool :=
  let hgOk := s.quecksilberPpm ≤ 5
  let cdGeraetOk := !(s.kategorie == .geraeteBatterie) || s.cadmiumPpm ≤ 20
  let pbGeraetPflicht :=
    s.kategorie == .geraeteBatterie &&
    s.datum ≥ stichtagKapitelVIUndKonformitaet &&
    !(s.istZinkLuftKnopfzelle && s.datum ≤ stichtagRezyklatDokuUndZinkLuftEnde)
  let pbGeraetOk := !pbGeraetPflicht || s.bleiPpm ≤ 100
  let m1n1CrOk := !s.inFahrzeugM1N1Eingebaut || s.chromVIPpm ≤ 1000
  let m1n1CdOk :=
    !(s.inFahrzeugM1N1Eingebaut &&
      (s.kategorie == .elektrofahrzeugBatterie || s.kategorie == .starterBatterie) &&
      !s.m1n1AusnahmeAnhangI) || s.cadmiumPpm ≤ 100
  let m1n1PbOk :=
    !(s.inFahrzeugM1N1Eingebaut &&
      (s.kategorie == .geraeteBatterie || s.kategorie == .elektrofahrzeugBatterie ||
       s.kategorie == .starterBatterie) &&
      !s.m1n1AusnahmeAnhangI) || s.bleiPpm ≤ 1000
  hgOk && cdGeraetOk && pbGeraetOk && m1n1CrOk && m1n1CdOk && m1n1PbOk

/-! ## 3. CO₂-Fußabdruck (Art. 7), Rezyklatgehalt (Art. 8) und Leistung/Haltbarkeit (Art. 9–10) -/

/-- Sachverhalt für die Pflichten nach Art. 7 (CO₂-Fußabdruck). -/
structure Co2SachverhaltArt7 where
  datum : DatumZahl
  kategorie : BatterieKategorie
  wiederaufladbar : Bool
  kapazitaetWh : Nat
  nurExternerSpeicher : Bool := false
  zweitnutzung : ZweitnutzungStatus := .neu
  /-- War die Batterie vor dem Zweitnutzungsverfahren bereits in Verkehr gebracht oder in Betrieb
      genommen (Art. 7 Abs. 5)? -/
  vorherBereitsInVerkehr : Bool := false
  /-- Stand des nach Art. 7 Abs. 1 UAbs. 4 maßgeblichen delegierten / Durchführungsrechtsakts inkl.
      12- oder 18-Monats-Vorlauf (`none` = unbekannt → `.offen`, `some .nochNichtErlassen` → `.nein`,
      `some (.giltAb dSek)` → Prüfung gegen `max dGesetz dSek`). -/
  sekundaerrechtStand : Option SekundaerrechtStand := none
deriving DecidableEq, Repr

/-- Sachlicher Anwendungsbereich des Art. 7 (ohne Stichtag): Elektrofahrzeugbatterien,
    wiederaufladbare Industriebatterien **`> 2000 Wh`** und LV-Batterien, ausgenommen bereits zuvor
    in Verkehr gebrachte Zweitnutzungsbatterien (Art. 7 Abs. 5). -/
def inArt7SachlichErfasst (s : Co2SachverhaltArt7) : Bool :=
  if istZweitnutzung s.zweitnutzung && s.vorherBereitsInVerkehr then
    false
  else
    match s.kategorie with
    | .elektrofahrzeugBatterie => true
    | .lvBatterie => true
    | .industrieBatterie => s.wiederaufladbar && s.kapazitaetWh > 2000
    | .geraeteBatterie | .starterBatterie => false

/-- Gesetzlicher Mindeststichtag für die CO₂-Fußabdruck-Erklärung nach Art. 7 Abs. 1 UAbs. 2. -/
def gesetzlicherStichtagCo2ErklaerungArt7 (kat : BatterieKategorie) (nurExtern : Bool) :
    Option DatumZahl :=
  match kat with
  | .elektrofahrzeugBatterie => some stichtagEVCo2Erklaerung
  | .industrieBatterie => some (if nurExtern then 20300818 else stichtagIndustrieCo2Erklaerung)
  | .lvBatterie => some stichtagRezyklatDokuUndZinkLuftEnde
  | .geraeteBatterie | .starterBatterie => none

/-- Besteht am `datum` eine verbindliche Pflicht zur CO₂-Fußabdruck-Erklärung (Art. 7 Abs. 1)?
    * Ist die Batterie sachlich nicht erfasst oder liegt `datum` vor dem gesetzlichen
      Mindeststichtag → `.nein`.
    * Ab dem gesetzlichen Mindeststichtag entscheidet `sekundaerrechtStand`:
      `some .nochNichtErlassen` → `.nein` (Pflicht sicher noch nicht anwendbar),
      `none` → `.offen` (im Sachverhalt unbekannt),
      `some (.giltAb dSek)` → `.ja` genau dann, wenn `datum ≥ max dGesetz dSek`. -/
def co2ErklaerungPflichtArt7Abs1 (s : Co2SachverhaltArt7) : Ergebnis :=
  if !inArt7SachlichErfasst s then
    .nein
  else
    match gesetzlicherStichtagCo2ErklaerungArt7 s.kategorie s.nurExternerSpeicher with
    | none => .nein
    | some dGesetz =>
        if s.datum < dGesetz then
          .nein
        else
          match s.sekundaerrechtStand with
          | none => .offen
          | some .nochNichtErlassen => .nein
          | some (.giltAb dSek) => vonBool (s.datum ≥ max dGesetz dSek)

/-- Sachverhalt für die Rezyklatgehalt-Pflichten nach Art. 8 (Mindestanteile in Prozent). -/
structure RezyklatSachverhaltArt8 where
  datum : DatumZahl
  kategorie : BatterieKategorie
  kapazitaetWh : Nat
  nurExternerSpeicher : Bool := false
  enthaeltRelevanteAktivmaterialien : Bool := true
  zweitnutzung : ZweitnutzungStatus := .neu
  vorherBereitsInVerkehr : Bool := false
  /-- Tatsächlicher Rezyklatanteil in Prozent (nur geprüft, wenn Stoff enthalten). -/
  kobaltProzent : Nat := 0
  bleiProzent : Nat := 0
  lithiumProzent : Nat := 0
  nickelProzent : Nat := 0
  enthaeltKobalt : Bool := true
  enthaeltBlei : Bool := false
  enthaeltLithium : Bool := true
  enthaeltNickel : Bool := true
deriving DecidableEq, Repr

/-- Fällt die Batterie sachlich unter die Mindest-Rezyklatgehalte des Art. 8 Abs. 2 (`2031`) bzw.
    Abs. 3 (`2036`)? Beachte:
    * Industriebatterien mit `≤ 2000 Wh` oder nur externem Speicher sind ausgenommen!
    * LV-Batterien unterliegen erst ab `18. 8. 2036` (Art. 8 Abs. 3) den Mindestquoten, noch nicht
      ab `18. 8. 2031` (Art. 8 Abs. 2)! -/
def inArt8MindestquotenErfasst (s : RezyklatSachverhaltArt8) : Bool :=
  if !s.enthaeltRelevanteAktivmaterialien then false
  else if istZweitnutzung s.zweitnutzung && s.vorherBereitsInVerkehr then false
  else
    match s.kategorie with
    | .elektrofahrzeugBatterie | .starterBatterie => s.datum ≥ stichtagRezyklatStufe1
    | .industrieBatterie =>
        s.kapazitaetWh > 2000 && !s.nurExternerSpeicher && s.datum ≥ stichtagRezyklatStufe1
    | .lvBatterie => s.datum ≥ stichtagRezyklatStufe2
    | .geraeteBatterie => false

/-- Prüfung der Mindest-Rezyklatanteile nach Art. 8 Abs. 2 (ab `18. 8. 2031`: `16/85/6/6 %`) und
    Art. 8 Abs. 3 (ab `18. 8. 2036`: `26/85/12/15 %`). -/
def rezyklatMindestquotenErfuelltArt8 (s : RezyklatSachverhaltArt8) : Bool :=
  if !inArt8MindestquotenErfasst s then
    true
  else if s.datum ≥ stichtagRezyklatStufe2 then
    (!s.enthaeltKobalt || s.kobaltProzent ≥ 26) &&
    (!s.enthaeltBlei || s.bleiProzent ≥ 85) &&
    (!s.enthaeltLithium || s.lithiumProzent ≥ 12) &&
    (!s.enthaeltNickel || s.nickelProzent ≥ 15)
  else
    (!s.enthaeltKobalt || s.kobaltProzent ≥ 16) &&
    (!s.enthaeltBlei || s.bleiProzent ≥ 85) &&
    (!s.enthaeltLithium || s.lithiumProzent ≥ 6) &&
    (!s.enthaeltNickel || s.nickelProzent ≥ 6)

/-- Art. 9 Abs. 1: Fällt eine Gerätebatterie unter die Mindestleistungs- und Haltbarkeitsvorgaben?
    (Nur Allzweck-Gerätebatterien nach Art. 3 Nr. 10, ausgenommen Knopfzellen, ab `18. 8. 2028`
    oder +24 Monate nach delegiertem Rechtsakt; einheitliche `Option SekundaerrechtStand`-Semantik). -/
def allzweckLeistungsPflichtArt9
    (datum : DatumZahl)
    (istAllzweckGeraeteBatterie : Bool)
    (istKnopfzelle : Bool)
    (sekundaerrechtStand : Option SekundaerrechtStand) : Ergebnis :=
  if !istAllzweckGeraeteBatterie || istKnopfzelle then
    .nein
  else if datum < stichtagRezyklatDokuUndZinkLuftEnde then
    .nein
  else
    match sekundaerrechtStand with
    | none => .offen
    | some .nochNichtErlassen => .nein
    | some (.giltAb dSek) => vonBool (datum ≥ max stichtagRezyklatDokuUndZinkLuftEnde dSek)

/-- Art. 10 Abs. 1 und Abs. 4: Besteht die Pflicht zur Beifügung von Leistungs- und
    Haltbarkeitsunterlagen (ab `18. 8. 2024`)?
    Asymmetrie gegenüber Art. 7 Abs. 5 und Art. 8 Abs. 4: Nach **Art. 10 Abs. 4** greift die
    Zweitnutzungsausnahme nur, wenn der Wirtschaftsakteur nachweist, dass die Batterie **bereits vor
    der jeweiligen Frist** (`18. 8. 2024`) in Verkehr gebracht/in Betrieb genommen war! -/
def leistungsDokuPflichtArt10Abs1
    (datum : DatumZahl)
    (kat : BatterieKategorie)
    (wiederaufladbar : Bool)
    (kapazitaetWh : Nat)
    (zweitnutzung : ZweitnutzungStatus)
    (nachweisVorFristInVerkehr : Option Bool) : Ergebnis :=
  let erfasst :=
    match kat with
    | .elektrofahrzeugBatterie | .lvBatterie => true
    | .industrieBatterie => wiederaufladbar && kapazitaetWh > 2000
    | .geraeteBatterie | .starterBatterie => false
  if !erfasst || datum < stichtagKapitelVIUndKonformitaet then
    .nein
  else if istZweitnutzung zweitnutzung then
    -- Art. 10 Abs. 4: Befreiung nur bei Nachweis des Inverkehrbringens VOR der Frist!
    ergebnisNicht (vonOption nachweisVorFristInVerkehr)
  else
    .ja

/-! ## 4. Entfernbarkeit und Austauschbarkeit (Art. 11 inkl. Delegierter VO (EU) 2026/1770) -/

/-- Normenstand von Art. 11 Abs. 2 (Konsolidierung `13. 8. 2026` vs. Delegierte VO (EU) 2026/1770
    ab Inkrafttreten am `11. 11. 2026`). -/
inductive FassungArt11Abs2 where
  /-- Historischer Stand `02023R1542-20260813` (vor Inkrafttreten von `32026R1770` am `11. 11. 2026`):
      nur Buchst. a (Feuchtraumgeräte) und Buchst. b (medizinische Bildgebungs- /
      Strahlentherapiegeräte und IVD). -/
  | konsolidierung20260813
  /-- Geltende Fassung ab `11. 11. 2026` nach Art. 1 Delegierte VO (EU) 2026/1770 (`32026R1770`):
      Buchst. a–h (inkl. Wearables, elektrisches Spielzeug bis `31. 7. 2030`, Lebensmittel-Fühler,
      ATEX-Produkte, OBDS, Land- / Baumaschinen-Dachtelematik). -/
  | mitDelegierterVO2026_1770
deriving DecidableEq, Repr

/-- Leitet die am Kalenderdatum `datum` geltende Fassung von Art. 11 Abs. 2 ab:
    Da Delegierte VO (EU) 2026/1770 (`32026R1770`) am `11. 11. 2026` (`20261111`) in Kraft trat,
    gilt für jedes Datum ab dem Art.-11-Geltungsbeginn (`18. 2. 2027`) ausschließlich
    `.mitDelegierterVO2026_1770`. -/
def geltendeFassungArt11Abs2 (datum : DatumZahl) : FassungArt11Abs2 :=
  if datum ≥ stichtagDelVO2026_1770Inkrafttreten then
    .mitDelegierterVO2026_1770
  else
    .konsolidierung20260813

/-- Produktkategorien für die Fachleute-Ausnahme nach Art. 11 Abs. 2 (a–h i. d. F. VO 2026/1770). -/
inductive ProduktAusnahmeArt11Abs2 where
  | keine
  /-- Buchst. a: abwaschbare/abspülbare Feuchtraumgeräte (i. d. F. VO 2026/1770 ausdrücklich inkl.
      am Körper tragbarer Geräte). -/
  | feuchtraumGeraetBuchstA
  /-- Buchst. b: professionelle medizinische Bildgebungs- / Strahlentherapiegeräte (VO 2017/745)
      und In-vitro-Diagnostika (VO 2017/746) — **ohne** UAbs.-2-Sicherheitstest! -/
  | medizinBildgebungOderIvdBuchstB
  /-- Buchst. c (VO 2026/1770): am Körper tragbare Geräte (Smartwatches, Fitness-Tracker,
      Datenbrillen etc.), die zu klein oder auf kompaktes abgedichtetes Gehäuse angewiesen sind. -/
  | wearableBuchstC
  /-- Buchst. d (VO 2026/1770): elektrisches Spielzeug mit wiederaufladbaren Batterien —
      **befristet bis 31. Juli 2030** (`datum ≤ 20300731`); ab `1. August 2030` greift der
      spezialgesetzliche Vorbehalt des Art. 11 Abs. 1 UAbs. 4 i. V. m. ErwG 4 DelVO 2026/1770
      (Spielzeug-VO (EU) 2025/2509, nicht modelliert → `.offen`)! -/
  | elektrischesSpielzeugBuchstD
  /-- Buchst. e (VO 2026/1770): drahtlose Temperaturfühler für Lebensmittelkontakt. -/
  | lebensmittelTemperaturfuehlerBuchstE
  /-- Buchst. f (VO 2026/1770): ATEX-Produkte (Art. 1 RL 2014/34/EU). -/
  | atexProduktBuchstF
  /-- Buchst. g (VO 2026/1770): am Körper getragene Arzneimittel-Verabreichungssysteme (OBDS). -/
  | obdsVerabreichungssystemBuchstG
  /-- Buchst. h (VO 2026/1770): Dach-Telematikgeräte für Land- und Baumaschinen. -/
  | dachTelematikLandBaumaschinenBuchstH
deriving DecidableEq, Repr

/-- Ergebnis der Art.-11-Entfernbarkeitsprüfung. -/
inductive EntfernbarkeitsPflichtArt11 where
  /-- Art. 11 gilt noch nicht (vor `18. 2. 2027`) oder andere Batteriekategorie. -/
  | nichtAnwendbar
  /-- Endnutzer muss die ganze Batterie leicht entfernen und austauschen können (Art. 11 Abs. 1). -/
  | durchEndnutzer
  /-- Batterie (bzw. bei LV inkl. Einzelzellen) muss nur durch unabhängige Fachleute entfernbar und
      austauschbar sein (Art. 11 Abs. 2 oder Abs. 5). -/
  | nurDurchUnabhaengigeFachleute
  /-- Dauerhafte Verbindung zulässig (Art. 11 Abs. 3: Stromkontinuität + Sicherheit/Datenintegrität). -/
  | dauerhafteVerbindungZulaessig
  /-- Wertungsabhängig (z. B. Sicherheitserfordernis nach Abs. 2 UAbs. 2 oder Abs. 3 ungeklärt)
      oder spezialgesetzlicher Vorbehalt nach Art. 11 Abs. 1 UAbs. 4 (elektrisches Spielzeug ab
      `1. 8. 2030` i. V. m. VO (EU) 2025/2509, nicht modelliert). -/
  | offen
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung von Art. 11 (Entfernbarkeit, Austauschbarkeit, Ersatzteile, Software). -/
structure EntfernbarkeitSachverhaltArt11 where
  datum : DatumZahl
  kategorie : BatterieKategorie
  inProduktEingebaut : Bool
  /-- Optionaler **historischer / kontrafaktischer Fassungsvergleich** für Art. 11 Abs. 2:
      Bei `none` (Regelfall) wird der geltende Normenstand automatisch aus `datum` über
      `geltendeFassungArt11Abs2 datum` abgeleitet (`mitDelegierterVO2026_1770` ab `11. 11. 2026`). -/
  historischerVergleichFassungAbs2 : Option FassungArt11Abs2 := none
  ausnahmeAbs2 : ProduktAusnahmeArt11Abs2 := .keine
  /-- Art. 11 Abs. 2 UAbs. 2: Ist die Ausnahme im Interesse der Sicherheit des Nutzers und des
      Geräts erforderlich? (Erforderlich für `a, c–h`; **nicht** erforderlich für `b`!). -/
  ausnahmeImSicherheitsinteresseErforderlich : Option Bool := none
  /-- Art. 11 Abs. 3: Stromkontinuität + dauerhafte Verbindung wegen Sicherheit oder Datenintegrität
      erforderlich? Default ist `none` (→ `.offen`), um stille Ausblendungen von Abs. 3 zu verhindern! -/
  stromkontinuitaetDauerhaftErforderlich : Option Bool := none
deriving DecidableEq, Repr

/-- Bestimmung der anwendbaren Entfernbarkeitspflicht nach Art. 11 Abs. 1–5 (ab `18. 2. 2027`).
    Beachte für elektrisches Spielzeug (Buchst. d) ab dem `1. 8. 2030` (`datum > 20300731`):
    Nach Art. 11 Abs. 1 UAbs. 4 bleiben strengere Spezialvorschriften des Unionsrechts für
    Elektro- und Elektronikgeräte unberührt; ErwG 4 DelVO (EU) 2026/1770 verweist für die Zeit ab
    `1. 8. 2030` ausdrücklich auf die Spielzeug-VO (EU) 2025/2509 (`32025R2509`, nicht modelliert).
    Daher liefert die Funktion ab `20300801` ehrlich `.offen` statt fest `.durchEndnutzer`! -/
def pruefeEntfernbarkeitArt11 (s : EntfernbarkeitSachverhaltArt11) : EntfernbarkeitsPflichtArt11 :=
  if s.datum < stichtagArt11UndQRCode || !s.inProduktEingebaut then
    .nichtAnwendbar
  else
    let fassung := s.historischerVergleichFassungAbs2.getD (geltendeFassungArt11Abs2 s.datum)
    match s.kategorie with
    | .lvBatterie => .nurDurchUnabhaengigeFachleute
    | .geraeteBatterie =>
        match s.stromkontinuitaetDauerhaftErforderlich with
        | some true => .dauerhafteVerbindungZulaessig
        | none => .offen
        | some false =>
            if s.ausnahmeAbs2 == .elektrischesSpielzeugBuchstD &&
                s.datum > stichtagSpielzeugAusnahmeEnde then
              -- Art. 11 Abs. 1 UAbs. 4 i. V. m. ErwG 4 DelVO (EU) 2026/1770:
              -- Spielzeug-VO (EU) 2025/2509 ab 1. 8. 2030 bleibt unberührt (nicht modelliert).
              .offen
            else
              let abs2Tatbestand : Bool :=
                match s.ausnahmeAbs2, fassung with
                | .keine, _ => false
                | .feuchtraumGeraetBuchstA, _ => true
                | .medizinBildgebungOderIvdBuchstB, _ => true
                | .elektrischesSpielzeugBuchstD, .mitDelegierterVO2026_1770 =>
                    s.datum ≤ stichtagSpielzeugAusnahmeEnde
                | .wearableBuchstC, .mitDelegierterVO2026_1770
                | .lebensmittelTemperaturfuehlerBuchstE, .mitDelegierterVO2026_1770
                | .atexProduktBuchstF, .mitDelegierterVO2026_1770
                | .obdsVerabreichungssystemBuchstG, .mitDelegierterVO2026_1770
                | .dachTelematikLandBaumaschinenBuchstH, .mitDelegierterVO2026_1770 => true
                | _, .konsolidierung20260813 => false
              if !abs2Tatbestand then
                .durchEndnutzer
              else if s.ausnahmeAbs2 == .medizinBildgebungOderIvdBuchstB then
                -- Art. 11 Abs. 2 UAbs. 2 nimmt Buchst. b vom Sicherheitstest aus!
                .nurDurchUnabhaengigeFachleute
              else
                match s.ausnahmeImSicherheitsinteresseErforderlich with
                | some true => .nurDurchUnabhaengigeFachleute
                | some false => .durchEndnutzer
                | none => .offen
    | .starterBatterie | .industrieBatterie | .elektrofahrzeugBatterie => .nichtAnwendbar

/-- Art. 11 Abs. 7: Besteht die 5-Jahres-Ersatzteilverfügbarkeitspflicht (für Geräte- und
    LV-Batterien ab `18. 2. 2027`, gemessen in vollen Jahren nach Inverkehrbringen der letzten
    Einheit des Ausrüstungsmodells: `< 5` Jahre)? -/
def ersatzteilPflichtArt11Abs7
    (datum : DatumZahl)
    (kat : BatterieKategorie)
    (inProduktEingebaut : Bool)
    (jahreSeitLetzterEinheit : Nat) : Bool :=
  datum ≥ stichtagArt11UndQRCode &&
    inProduktEingebaut &&
    (kat == .geraeteBatterie || kat == .lvBatterie) &&
    jahreSeitLetzterEinheit < 5

/-- Art. 11 Abs. 8: Ist der Einsatz von Software (z. B. BMS-Serialisierung / Parts-Pairing), die
    den Austausch einer Geräte- oder LV-Batterie oder ihrer wesentlichen Komponenten gegen eine
    kompatible Batterie erschwert, zulässig?
    **Kategorisches Verbot** ohne Rechtfertigungsvorbehalt (im Gegensatz zu Art. 5 Abs. 6 Satz 1
    RL (EU) 2024/1799)! -/
def softwareAustauschErschwerungZulaessigArt11Abs8
    (datum : DatumZahl)
    (kat : BatterieKategorie)
    (erschwertAustauschGegenKompatible : Option Bool) : Ergebnis :=
  if datum < stichtagArt11UndQRCode then
    .offen
  else if kat != .geraeteBatterie && kat != .lvBatterie then
    .offen
  else
    ergebnisNicht (vonOption erschwertAustauschGegenKompatible)

/-! ## 5. Sicherheit BESS (Art. 12), Kennzeichnung & QR-Code (Art. 13), SoH/BMS (Art. 14) -/

/-- Art. 12 Abs. 1–2: Besteht die BESS-Sicherheitsdokumentationspflicht (stationäre
    Batterie-Energiespeichersysteme ab `18. 8. 2024`)? -/
def bessSicherheitsDokuPflichtArt12
    (datum : DatumZahl) (istStationaeresBess : Bool) : Bool :=
  istStationaeresBess && datum ≥ stichtagKapitelVIUndKonformitaet

/-- Art. 13 Abs. 1–3 i. V. m. Abs. 10 und Art. 1 Abs. 6: Gleitender Kennzeichnungsstichtag für
    allgemeine Kennzeichnung (Abs. 1), Kapazitätsangabe (Abs. 2) und Mindestbetriebsdauer /
    „nicht wiederaufladbar“ (Abs. 3):
    „Ab dem 18. August 2026 oder 18 Monate nach dem Tag des Inkrafttretens des in Absatz 10
    genannten Durchführungsrechtsakts, je nachdem, welcher Zeitpunkt der spätere ist.“
    * Da CELLAR bis heute keinen Durchführungsrechtsakt nach Art. 13 Abs. 10 ausweist (Frist
      `18. 8. 2025` verstrichen), gilt die Pflicht bei `some .nochNichtErlassen` noch **nicht**
      (`.nein`), obwohl der Mindeststichtag `18. 8. 2026` verstrichen ist!
    * Bei `none` (im Sachverhalt unbekannt) → `.offen`.
    * Bei `some (.giltAb dDvoPlus18)` → `.ja` genau dann, wenn `datum ≥ max 20260818 dDvoPlus18`. -/
def allgemeineKennzeichnungPflichtArt13Abs1Bis3
    (datum : DatumZahl)
    (dvoAbs10Plus18Monate : Option SekundaerrechtStand)
    (speziellFuerKerntechnischeSicherheit : Bool := false) : Ergebnis :=
  if speziellFuerKerntechnischeSicherheit || datum < stichtagAllgemeineKennzeichnungMindest then
    .nein
  else
    match dvoAbs10Plus18Monate with
    | none => .offen
    | some .nochNichtErlassen => .nein
    | some (.giltAb dDvoPlus18) =>
        vonBool (datum ≥ max stichtagAllgemeineKennzeichnungMindest dDvoPlus18)

/-- Art. 13 Abs. 5: Muss die Batterie das chemische Zeichen `Cd` (`> 0,002 %` = `> 20 ppm`) bzw.
    `Pb` (`> 0,004 %` = `> 40 ppm`) tragen?
    Beachte das Intervall `41–100 ppm` Blei bei Gerätebatterien: nach Art. 6 / Anhang I Nr. 3.1
    zulässig (`≤ 100 ppm`), aber nach Art. 13 Abs. 5 zwingend mit `Pb` zu kennzeichnen! -/
def erfordertSchwermetallZeichenCdArt13Abs5 (cadmiumPpm : Nat) : Bool :=
  cadmiumPpm > 20

def erfordertSchwermetallZeichenPbArt13Abs5 (bleiPpm : Nat) : Bool :=
  bleiPpm > 40

/-- Art. 13 Abs. 4 UAbs. 4: Muss das Symbol „getrennte Sammlung“ auf der Batterie selbst angebracht
    werden, oder genügt die Anbringung auf der Verpackung (`≥ 1 × 1 cm`), weil die Symbolgröße auf
    der Batterie `< 0,47 × 0,47 cm` (`< 2209` Hundertstel-mm², hier als Seitenlänge `< 47` in
    `0,1 mm`) betragen würde? -/
def symbolNurAufVerpackungZulaessigArt13Abs4
    (symbolSeitenlaengeZehntelMm : Nat) : Bool :=
  symbolSeitenlaengeZehntelMm < 47

/-- Zielinhalt des ab `18. 2. 2027` vorgeschriebenen QR-Codes nach Art. 13 Abs. 6. -/
inductive QrCodeZielArt13Abs6 where
  | nochNichtErforderlich
  /-- Buchst. a: Zugang zum Digitalen Batteriepass (Art. 77) für LV, Industrie `> 2 kWh`, EV. -/
  | batteriepassArt77
  /-- Buchst. b: Zugang zu Etikett-Infos, EU-KE (Art. 18), **Art.-52-Abs.-3-Bericht** und Art. 74
      für Gerätebatterien, Industrie `≤ 2 kWh` und Starterbatterien (letztere + Buchst. c Rezyklat). -/
  | oeffentlicheInfosInklArt52Abs3Bericht
deriving DecidableEq, Repr

/-- Bestimmung des QR-Code-Ziels nach Art. 13 Abs. 6 (ab `18. 2. 2027`; kerntechnische Anlagen
    nach Art. 1 Abs. 6 ausgenommen). -/
def qrCodeZielArt13Abs6
    (datum : DatumZahl)
    (kat : BatterieKategorie)
    (kapazitaetWh : Nat)
    (speziellFuerKerntechnischeSicherheit : Bool := false) : QrCodeZielArt13Abs6 :=
  if datum < stichtagArt11UndQRCode || speziellFuerKerntechnischeSicherheit then
    .nochNichtErforderlich
  else
    match kat with
    | .lvBatterie | .elektrofahrzeugBatterie => .batteriepassArt77
    | .industrieBatterie =>
        if kapazitaetWh > 2000 then .batteriepassArt77
        else .oeffentlicheInfosInklArt52Abs3Bericht
    | .geraeteBatterie | .starterBatterie => .oeffentlicheInfosInklArt52Abs3Bericht

/-- Art. 14 Abs. 1–2: Besteht ab `18. 8. 2024` die BMS-Pflicht zur Bereitstellung aktueller
    SoH- / Lebensdauer-Daten (Anhang VII) und diskriminierungsfreiem Lesezugriff?
    Gilt für stationäre BESS, LV-Batterien und Elektrofahrzeugbatterien. -/
def bmsSohDatenPflichtArt14
    (datum : DatumZahl)
    (kat : BatterieKategorie)
    (istStationaeresBess : Bool) : Bool :=
  datum ≥ stichtagKapitelVIUndKonformitaet &&
    (istStationaeresBess || kat == .lvBatterie || kat == .elektrofahrzeugBatterie)

/-- Art. 14 Abs. 3 Satz 2: Haftungsausschluss des ursprünglichen Batterieerzeugers nach Nutzung der
    BMS-Software-Reset-Funktion bei Schäden/Beeinträchtigungen, die auf nach dem Inverkehrbringen
    aufgespielte neue BMS-Software zurückzuführen sein können. -/
def urspruenglicherErzeugerHaftungsfreiArt14Abs3
    (softwareResetVerwendet : Bool)
    (beeintraechtigungAufNeueBmsSoftwareZurueckfuehrbar : Option Bool) : Ergebnis :=
  if !softwareResetVerwendet then
    .nein
  else
    vonOption beeintraechtigungAufNeueBmsSoftwareZurueckfuehrbar

/-! ## 6. Konformitätsbewertung und EU-Konformitätserklärung (Art. 5, Art. 17–20) -/

/-- Konformitätsbewertungsmodule nach Art. 17 und Anhang VIII. -/
inductive KonformitaetsModul where
  /-- Anhang VIII Teil A: Interne Fertigungskontrolle (ohne notifizierte Stelle). -/
  | modulA
  /-- Anhang VIII Teil B: Qualitätssicherung bezogen auf den Produktionsprozess (notifizierte Stelle). -/
  | modulD1
  /-- Anhang VIII Teil C: Einzelüberprüfung (notifizierte Stelle). -/
  | modulG
deriving DecidableEq, Repr

/-- Art. 96 Abs. 2 Buchst. b: Gilt Art. 17 Abs. 2 (zwingende Drittbeteiligung nach Modul D1/G für
    Art. 7 und Art. 8) am `datum`? Geltungsbeginn liegt erst **12 Monate nach der ersten
    Veröffentlichung der in Art. 30 Abs. 2 genannten Liste notifizierter Stellen**! -/
def art17Abs2Aktiv
    (datum : DatumZahl)
    (listeArt30Abs2Plus12Monate : Option SekundaerrechtStand) : Ergebnis :=
  match listeArt30Abs2Plus12Monate with
  | none => .offen
  | some .nochNichtErlassen => .nein
  | some (.giltAb dStart) => vonBool (datum ≥ dStart)

/-- Art. 17 Abs. 1–3 i. V. m. Art. 96 Abs. 2 Buchst. b: Ist das gewählte
    Konformitätsbewertungsmodul am `datum` zulässig?
    * Vor dem `18. 8. 2024` gilt Art. 17 Abs. 1 und 3 noch nicht (→ `.offen`).
    * Für Art. 7 und Art. 8 (`betrifftArt7Oder8 = true`, außer Art.-7(5)/8(4)-befreiter
      Zweitnutzung) greift Art. 17 Abs. 2 erst ab 12 Monaten nach Veröffentlichung der
      Art.-30-Abs.-2-Liste (`listeArt30Abs2Plus12Monate`): erst ab dann ist Modul A ausgeschlossen
      (`.nein`) und zwingend `modulD1` (Serie) bzw. `modulG` (Einzelstück) vorgeschrieben!
      Vor Geltungsbeginn oder bei unbekanntem Listenstand liefert die Prüfung ehrlich `.offen`.
    * Bei Zweitnutzung nach Art. 17 Abs. 3 (`betrifftArt7Oder8 = false`) erfolgt die weitere
      Bewertung für Art. 6, 9, 10, 12, 13 und 14 nach `modulA`. -/
def modulZulaessigArt17
    (datum : DatumZahl)
    (serienmaessig : Bool)
    (betrifftArt7Oder8 : Bool)
    (zweitnutzung : ZweitnutzungStatus)
    (modul : KonformitaetsModul)
    (listeArt30Abs2Plus12Monate : Option SekundaerrechtStand := none) : Ergebnis :=
  if betrifftArt7Oder8 then
    match art17Abs2Aktiv datum listeArt30Abs2Plus12Monate with
    | .ja => vonBool (if serienmaessig then modul == .modulD1 else modul == .modulG)
    | .nein | .offen => .offen
  else if datum < stichtagKapitelVIUndKonformitaet then
    .offen
  else if istZweitnutzung zweitnutzung then
    vonBool (modul == .modulA)
  else if serienmaessig then
    vonBool (modul == .modulA || modul == .modulD1)
  else
    vonBool (modul == .modulA || modul == .modulG)

/-- Materielle Vorschriften der Kapitel II–III zur Prüfung, ob sie vom Inverkehrbringens-,
    Konformitätsbewertungs- und EU-Konformitätserklärungs-Katalog (Art. 5 Abs. 1, Art. 17 Abs. 1,
    Art. 18 Abs. 1) erfasst sind. -/
inductive VorschriftKapitelIIoderIII where
  | art6Stoffe
  | art7Co2
  | art8Rezyklat
  | art9AllzweckLeistung
  | art10IndustrieLvEvLeistung
  | art11EntfernbarkeitUndSoftware
  | art12BessSicherheit
  | art13Kennzeichnung
  | art14SohBms
deriving DecidableEq, Repr

/-- Wird die Vorschrift von der EU-Konformitätserklärung (Art. 18 Abs. 1) und dem
    Inverkehrbringensverbot für Batterien (Art. 5 Abs. 1) erfasst?
    **Art. 11 (Entfernbarkeit, Ersatzteile, Software-Verbot) ist ausdrücklich ausgenommen!** -/
def vonEuKonformitaetserklaerungErfasstArt18 : VorschriftKapitelIIoderIII → Bool
  | .art11EntfernbarkeitUndSoftware => false
  | _ => true

/-! ## 7. Theoreme, Schwellengrenzen und Gegenbeispiele -/

/-- Schwellen-Cliff `5 kg` (Art. 3 Nr. 9 vs. Nr. 13): Eine gekapselte nicht-industrielle Batterie
    mit exakt `5000 g` ist Gerätebatterie; bei `5001 g` kippt sie zur Industriebatterie. -/
theorem schwelle_5kg_geraete_vs_industrie :
    bestimmeBatterieKategorie ⟨5000, true, false, false, false, false, false⟩ =
      some .geraeteBatterie ∧
    bestimmeBatterieKategorie ⟨5001, true, false, false, false, false, false⟩ =
      some .industrieBatterie := by
  decide

/-- Schwellen-Cliff `25 kg` bei typgenehmigter **Klasse L** (Art. 3 Nr. 11 vs. Nr. 14):
    Eine gekapselte Klasse-L-Traktionsbatterie mit exakt `25.000 g` ist LV-Batterie; bei
    `25.001 g` wird sie zur Elektrofahrzeugbatterie. -/
theorem schwelle_25kg_lv_vs_ev :
    bestimmeBatterieKategorie ⟨25000, true, false, true, false, false, false⟩ =
      some .lvBatterie ∧
    bestimmeBatterieKategorie ⟨25001, true, false, true, false, false, false⟩ =
      some .elektrofahrzeugBatterie := by
  decide

/-- **25-kg-Kante außerhalb der Klasse L & Kategorienlücke bei nicht gekapselten Batterien `≤ 5 kg`
    (Art. 3 Nr. 9, 11, 13, 14):**
    * Ein gekapselter `26 kg`-Traktionsakku für ein leichtes Radfahrzeug **außerhalb der Klasse L**
      (z. B. Lastenrad-Pedelec bis 25 km/h) ist **keine** Elektrofahrzeugbatterie (Art. 3 Nr. 14
      erfordert Klasse L oder M/N/O!) und **keine** LV-Batterie (`> 25 kg`), sondern fällt in die
      Auffangkategorie **Industriebatterie** (`some .industrieBatterie`)!
    * Eine **nicht gekapselte**, nicht industrielle Batterie `≤ 5 kg` (ohne Traktions- oder SLI-Zweck)
      erfüllt keine der fünf gesetzlichen Definitionen (`none`: Nr. 9 verlangt „gekapselt“, Nr. 13
      verlangt industrielle Auslegung oder `> 5 kg`). -/
theorem kategorie_kanten_lastenrad_26kg_und_ungekapselt_bis_5kg :
    bestimmeBatterieKategorie ⟨25000, true, false, false, true, false, false⟩ =
      some .lvBatterie ∧
    bestimmeBatterieKategorie ⟨26000, true, false, false, true, false, false⟩ =
      some .industrieBatterie ∧
    bestimmeBatterieKategorie ⟨3000, false, false, false, false, false, false⟩ = none := by
  decide

/-- Zentraler `> 2 kWh`-Cliff (`2000 Wh` vs. `2001 Wh`) über **vier Regelungskomplexe zugleich**
    (Art. 7 CO₂-Fußabdruck, Art. 8 Rezyklatgehalt, Art. 10 Leistung/Haltbarkeit, Art. 13 Abs. 6 /
    Art. 77 Batteriepass): Eine wiederaufladbare Industriebatterie mit exakt `2000 Wh` (`2,0 kWh`)
    ist von allen vier Regimen vollständig befreit; bei `2001 Wh` greifen alle vier! -/
theorem industrie_2kwh_cliff_vierfach_synchron
    (d : DatumZahl) (hd : d ≥ stichtagRezyklatStufe1) (dSek : DatumZahl) (hSek : d ≥ dSek) :
    let co2_2000 : Co2SachverhaltArt7 :=
      { datum := d, kategorie := .industrieBatterie, wiederaufladbar := true,
        kapazitaetWh := 2000, sekundaerrechtStand := some (.giltAb dSek) }
    let co2_2001 : Co2SachverhaltArt7 :=
      { co2_2000 with kapazitaetWh := 2001 }
    let rez_2000 : RezyklatSachverhaltArt8 :=
      { datum := d, kategorie := .industrieBatterie, kapazitaetWh := 2000 }
    let rez_2001 : RezyklatSachverhaltArt8 :=
      { rez_2000 with kapazitaetWh := 2001 }
    co2ErklaerungPflichtArt7Abs1 co2_2000 = .nein ∧
    co2ErklaerungPflichtArt7Abs1 co2_2001 = .ja ∧
    inArt8MindestquotenErfasst rez_2000 = false ∧
    inArt8MindestquotenErfasst rez_2001 = true ∧
    leistungsDokuPflichtArt10Abs1 d .industrieBatterie true 2000 .neu none = .nein ∧
    leistungsDokuPflichtArt10Abs1 d .industrieBatterie true 2001 .neu none = .ja ∧
    qrCodeZielArt13Abs6 d .industrieBatterie 2000 = .oeffentlicheInfosInklArt52Abs3Bericht ∧
    qrCodeZielArt13Abs6 d .industrieBatterie 2001 = .batteriepassArt77 := by
  simp only [co2ErklaerungPflichtArt7Abs1, inArt7SachlichErfasst,
    gesetzlicherStichtagCo2ErklaerungArt7, inArt8MindestquotenErfasst,
    leistungsDokuPflichtArt10Abs1, qrCodeZielArt13Abs6, istZweitnutzung, vonBool,
    stichtagRezyklatStufe1, stichtagIndustrieCo2Erklaerung,
    stichtagKapitelVIUndKonformitaet, stichtagArt11UndQRCode]
  have hd' : 20310818 ≤ d := hd
  have h1 : ¬(d < 20260218) := Nat.not_lt.mpr (Nat.le_trans (by decide) hd')
  have h2 : max 20260218 dSek ≤ d := Nat.max_le.mpr ⟨Nat.le_trans (by decide) hd', hSek⟩
  have h3 : ¬(d < 20240818) := Nat.not_lt.mpr (Nat.le_trans (by decide) hd')
  have h4 : ¬(d < 20270218) := Nat.not_lt.mpr (Nat.le_trans (by decide) hd')
  simp [hd', h1, h2, h3, h4]

/-- **Gleitender Kennzeichnungsstichtag Art. 13 Abs. 1–3 vs. QR-Code-Pflicht Art. 13 Abs. 6:**
    Solange der Durchführungsrechtsakt nach Art. 13 Abs. 10 noch nicht erlassen ist
    (`some .nochNichtErlassen`), greifen die allgemeinen Kennzeichnungspflichten nach Art. 13
    Abs. 1–3 auch am und nach dem `18. 2. 2027` noch **nicht** (`.nein`), während Art. 13 Abs. 6
    Buchst. b bereits ab dem `18. 2. 2027` den QR-Code mit Zugang zu den „einschlägigen Informationen
    gemäß den Absätzen 1 bis 5“ vorschreibt! Bei unbekanntem DVO-Stand (`none`) liefert die Prüfung
    ehrlich `.offen`. -/
theorem kennzeichnung_art13_gleitend_vs_qr_code (d : DatumZahl)
    (hd : d ≥ stichtagArt11UndQRCode) :
    allgemeineKennzeichnungPflichtArt13Abs1Bis3 d (some .nochNichtErlassen) = .nein ∧
    allgemeineKennzeichnungPflichtArt13Abs1Bis3 d none = .offen ∧
    qrCodeZielArt13Abs6 d .geraeteBatterie 50 = .oeffentlicheInfosInklArt52Abs3Bericht := by
  have hd' : 20270218 ≤ d := hd
  have hMind : ¬(d < stichtagAllgemeineKennzeichnungMindest) := by
    dsimp only [DatumZahl, stichtagAllgemeineKennzeichnungMindest] at *; omega
  have hQr : ¬(d < stichtagArt11UndQRCode) := by
    dsimp only [DatumZahl, stichtagArt11UndQRCode] at *; omega
  simp [allgemeineKennzeichnungPflichtArt13Abs1Bis3, qrCodeZielArt13Abs6, hMind, hQr]

/-- Blei-Kennzeichnungs-vs.-Verbots-Korridor (Art. 6 / Anhang I Nr. 3.1 vs. Art. 13 Abs. 5):
    Für jede Gerätebatterie mit einem Blei-Massenanteil von `41` bis `100 ppm` (`0,0041 %`–`0,01 %`)
    ist die Batterie nach Art. 6 stofflich zulässig, muss aber zwingend das `Pb`-Zeichen tragen. -/
theorem blei_korridor_zulaessig_aber_kennzeichnungspflichtig
    (d pb : Nat) (hLow : pb > 40) (hHigh : pb ≤ 100) :
    stoffKonformArt6 { datum := d, kategorie := .geraeteBatterie, quecksilberPpm := 0,
                       cadmiumPpm := 0, bleiPpm := pb } = true ∧
    erfordertSchwermetallZeichenPbArt13Abs5 pb = true := by
  unfold stoffKonformArt6 erfordertSchwermetallZeichenPbArt13Abs5
  simp [hLow, hHigh]

/-- **Historischer / kontrafaktischer Fassungsvergleich** zu Art. 11 Abs. 2 (Konsolidierung
    `02023R1542-20260813` vs. geltende Delegierte VO (EU) 2026/1770 `32026R1770`, in Kraft seit
    `11. 11. 2026`): Da `32026R1770` bereits vor dem Art.-11-Geltungsbeginn (`18. 2. 2027`) in
    Kraft trat, leitet `pruefeEntfernbarkeitArt11` im Regelfall (`historischerVergleichFassungAbs2 :=
    none`) automatisch `.mitDelegierterVO2026_1770` ab und ordnet ein kompaktes Wearable
    (`.wearableBuchstC`) mit bejahtem Sicherheitserfordernis `.nurDurchUnabhaengigeFachleute` zu;
    im historischen Vergleich ohne `32026R1770` hätte noch `.durchEndnutzer` gegolten. -/
theorem wearable_divergenz_konsolidierung_vs_delVO2026_1770 (d : DatumZahl)
    (hd : d ≥ stichtagArt11UndQRCode) :
    pruefeEntfernbarkeitArt11
      { datum := d, kategorie := .geraeteBatterie, inProduktEingebaut := true,
        historischerVergleichFassungAbs2 := some .konsolidierung20260813,
        ausnahmeAbs2 := .wearableBuchstC,
        ausnahmeImSicherheitsinteresseErforderlich := some true,
        stromkontinuitaetDauerhaftErforderlich := some false } = .durchEndnutzer ∧
    pruefeEntfernbarkeitArt11
      { datum := d, kategorie := .geraeteBatterie, inProduktEingebaut := true,
        ausnahmeAbs2 := .wearableBuchstC,
        ausnahmeImSicherheitsinteresseErforderlich := some true,
        stromkontinuitaetDauerhaftErforderlich := some false } =
      .nurDurchUnabhaengigeFachleute := by
  have h : ¬(d < stichtagArt11UndQRCode) := by
    dsimp only [DatumZahl, stichtagArt11UndQRCode] at *; omega
  have hDel : stichtagDelVO2026_1770Inkrafttreten ≤ d := by
    dsimp only [DatumZahl, stichtagArt11UndQRCode, stichtagDelVO2026_1770Inkrafttreten] at *; omega
  simp [pruefeEntfernbarkeitArt11, geltendeFassungArt11Abs2, h, hDel]

/-- Befristete Spielzeug-Ausnahme nach Art. 11 Abs. 2 Buchst. d i. d. F. VO (EU) 2026/1770 und
    spezialgesetzlicher Vorbehalt ab `1. 8. 2030`:
    * Am `31. 7. 2030` greift die Fachleute-Ausnahme nach Art. 11 Abs. 2 Buchst. d noch;
    * ab `1. 8. 2030` endet Buchst. d, doch wegen Art. 11 Abs. 1 UAbs. 4 i. V. m. ErwG 4 DelVO
      (EU) 2026/1770 bleiben strengere Spezialvorschriften der Spielzeug-VO (EU) 2025/2509
      (`32025R2509`, nicht modelliert) unberührt → ehrlich `.offen` statt fest `.durchEndnutzer`! -/
theorem spielzeug_ausnahme_stichtag_20300731 :
    pruefeEntfernbarkeitArt11
      { datum := 20300731, kategorie := .geraeteBatterie, inProduktEingebaut := true,
        ausnahmeAbs2 := .elektrischesSpielzeugBuchstD,
        ausnahmeImSicherheitsinteresseErforderlich := some true,
        stromkontinuitaetDauerhaftErforderlich := some false } =
      .nurDurchUnabhaengigeFachleute ∧
    pruefeEntfernbarkeitArt11
      { datum := 20300801, kategorie := .geraeteBatterie, inProduktEingebaut := true,
        ausnahmeAbs2 := .elektrischesSpielzeugBuchstD,
        ausnahmeImSicherheitsinteresseErforderlich := some true,
        stromkontinuitaetDauerhaftErforderlich := some false } = .offen := by
  decide

/-- Asymmetrie innerhalb von Art. 11 Abs. 2 UAbs. 2: Medizinische Bildgebungs- / Strahlentherapiegeräte
    und IVD (Buchst. b) bedürfen keines Sicherheitstests (`none` → bereits `.nurDurchUnabhaengigeFachleute`),
    während alle übrigen Ausnahmen (`a, c–h`) bei ungeklärtem Sicherheitsinteresse `.offen` bleiben.
    Bei ungeklärter Stromkontinuitätsausnahme (`stromkontinuitaetDauerhaftErforderlich := none`)
    bleibt auch die Grundprüfung ehrlich `.offen`. -/
theorem art11_abs2_uabs2_medizin_ohne_sicherheitstest (d : DatumZahl)
    (hd : d ≥ stichtagArt11UndQRCode) :
    pruefeEntfernbarkeitArt11
      { datum := d, kategorie := .geraeteBatterie, inProduktEingebaut := true,
        ausnahmeAbs2 := .medizinBildgebungOderIvdBuchstB,
        ausnahmeImSicherheitsinteresseErforderlich := none,
        stromkontinuitaetDauerhaftErforderlich := some false } = .nurDurchUnabhaengigeFachleute ∧
    pruefeEntfernbarkeitArt11
      { datum := d, kategorie := .geraeteBatterie, inProduktEingebaut := true,
        ausnahmeAbs2 := .feuchtraumGeraetBuchstA,
        ausnahmeImSicherheitsinteresseErforderlich := none,
        stromkontinuitaetDauerhaftErforderlich := some false } = .offen ∧
    pruefeEntfernbarkeitArt11
      { datum := d, kategorie := .geraeteBatterie, inProduktEingebaut := true,
        ausnahmeAbs2 := .keine } = .offen := by
  have h : ¬(d < stichtagArt11UndQRCode) := by
    dsimp only [DatumZahl, stichtagArt11UndQRCode] at *; omega
  simp [pruefeEntfernbarkeitArt11, h]

/-- Zweitnutzungs-Asymmetrie zwischen Art. 7 Abs. 5 / Art. 8 Abs. 4 einerseits und Art. 10 Abs. 4
    andererseits: Bei einer umgenutzten wiederaufladbaren `5 kWh`-Industriebatterie, die vor der
    Umnutzung bereits (jedoch erst nach dem `18. 8. 2024`) in Verkehr gebracht wurde, greifen Art. 7
    und Art. 8 nicht, wohl aber Art. 10 Abs. 1! -/
theorem zweitnutzung_asymmetrie_art7_art8_vs_art10 (d : DatumZahl)
    (hd : d ≥ stichtagRezyklatStufe1) :
    inArt7SachlichErfasst
      { datum := d, kategorie := .industrieBatterie, wiederaufladbar := true,
        kapazitaetWh := 5000, zweitnutzung := .umgenutzt, vorherBereitsInVerkehr := true } = false ∧
    inArt8MindestquotenErfasst
      { datum := d, kategorie := .industrieBatterie, kapazitaetWh := 5000,
        zweitnutzung := .umgenutzt, vorherBereitsInVerkehr := true } = false ∧
    leistungsDokuPflichtArt10Abs1 d .industrieBatterie true 5000 .umgenutzt (some false) = .ja := by
  have hd_kap6 : ¬(d < stichtagKapitelVIUndKonformitaet) := by
    dsimp only [DatumZahl, stichtagRezyklatStufe1, stichtagKapitelVIUndKonformitaet] at *; omega
  simp [inArt7SachlichErfasst, inArt8MindestquotenErfasst, leistungsDokuPflichtArt10Abs1,
    istZweitnutzung, hd_kap6, ergebnisNicht, vonOption]

/-- **Definitionssatz (Konsistenzprüfung, Beweiswert B2):** Art. 11 (Entfernbarkeit, Ersatzteile,
    Software-Verbot) ist gemäß der gesetzlichen Aufzählung in Art. 5 Abs. 1, Art. 17 Abs. 1 und
    Art. 18 Abs. 1 als einzige Vorschrift der Kapitel II–III aus der EU-Konformitätserklärung
    ausgenommen. -/
theorem art11_aus_eu_konformitaetserklaerung_ausgeklammert (v : VorschriftKapitelIIoderIII) :
    vonEuKonformitaetserklaerungErfasstArt18 v = false ↔
      v = .art11EntfernbarkeitUndSoftware := by
  cases v <;> decide

/-- Art. 17 Abs. 2 i. V. m. Art. 96 Abs. 2 Buchst. b: Sobald 12 Monate nach erster Veröffentlichung
    der Liste notifizierter Stellen (Art. 30 Abs. 2) verstrichen sind (`d ≥ dListePlus12`), ist
    die interne Fertigungskontrolle (`modulA`) für Art. 7 und Art. 8 ausgeschlossen (`.nein`) —
    vorher bzw. bei noch nicht veröffentlichter Liste bleibt Art. 17 Abs. 2 hingegen noch inaktiv
    (`.offen`). -/
theorem art17_abs2_schliesst_modulA_aus (d dListePlus12 : DatumZahl) (hd : d ≥ dListePlus12)
    (serienmaessig : Bool) :
    modulZulaessigArt17 d serienmaessig true .neu .modulA (some (.giltAb dListePlus12)) = .nein ∧
    modulZulaessigArt17 d serienmaessig true .neu .modulA (some .nochNichtErlassen) = .offen := by
  have hd' : dListePlus12 ≤ d := hd
  cases serienmaessig <;> simp [modulZulaessigArt17, art17Abs2Aktiv, vonBool, hd']

end EuLawLean.Batterien
