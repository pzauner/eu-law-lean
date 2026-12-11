import EuLawLean.AFIR.GeltungFlottenUndTenTZiele

/-!
# AFIR (VO (EU) 2023/1804): Ad-hoc-Laden, Zahlung, Preistransparenz, intelligentes Laden, Wasserstoffbetankung, NAP/IDRO-Daten und Strategierahmen

Rechtsakte und Fassungen:
* **Verordnung (EU) 2023/1804 (AFIR)**, konsolidierte Fassung vom 8. 1. 2026
  (`02023R1804-20260108`), sowie Amtsblatt-Erstfassung (`32023R1804`) für Erwägungsgründe.
* **Delegierte Verordnung (EU) 2025/645** vom 1. 4. 2025 (`32025R0645`, ABl. L 18.6.2025):
  gemeinsame technische Anforderungen an eine gemeinsame Anwendungsprogrammierschnittstelle (API).
* **Delegierte Verordnung (EU) 2025/656** vom 2. 4. 2025 (`32025R0656`, ABl. L 18.6.2025):
  technische Spezifikationen in Anhang II (insbesondere `EN ISO 15118-1..5` ab `8. 1. 2026` und
  `EN ISO 15118-20:2022` inkl. Plug & Charge ab `1. 1. 2027`).
* **Delegierte Verordnung (EU) 2025/671** vom 2. 4. 2025 (`32025R0671`, ABl. L 18.6.2025):
  zusätzliche Datenarten in `Art. 20 Abs. 2`.
* **Durchführungsverordnung (EU) 2025/655** vom 2. 4. 2025 (`32025R0655`, ABl. L 3.4.2025):
  Datenformat (DATEX II ab `14. 4. 2026`), Aktualisierungshäufigkeit (`≤ 24 h` statisch,
  `≤ 1 min` dynamisch) und Qualitätssicherung.

Modellierte Kernbestimmungen (Art. 5, 7, 14–21, Anhang II, DelVO 2025/645, 2025/656, 2025/671,
DVO 2025/655):
1. **Ad-hoc-Laden und gestaffelte Zahlungsinstrumente (`Art. 5 Abs. 1`):**
   * Pflicht zum punktuellen Aufladen ohne Registrierung, schriftliche Vereinbarung oder
     Zwangs-Abo-Bindung (`Art. 5 Abs. 1 UAbs. 1` i. V. m. `Art. 2 Nr. 47`).
   * Ab `13. 4. 2024` neu errichtete Ladepunkte: bei `≥ 50 kW` Zahlungskartenleser (`a`) oder
     kontaktloses Kartenlesegerät (`b`); bei `< 50 kW` zusätzlich sichere internetbasierte Zahlung
     z. B. über spezifischen dynamischen QR-Code (`c`).
   * Nachrüstpflicht ab `1. 1. 2027` (`Art. 5 Abs. 1 UAbs. 3`) für **vor dem 13. 4. 2024**
     errichtete `≥ 50 kW`-Ladepunkte **entlang des TEN-V-Straßennetzes oder auf sicheren und
     gesicherten Parkflächen** — bewiesener dauerhafter Bestandsschutz für Alt-Schnelllader
     außerhalb von TEN-V und sicheren Parkflächen!
   * Ausnahme für kostenlose Ladepunkte (`Art. 5 Abs. 1 UAbs. 5`).
2. **Automatische Authentifizierung (Plug & Charge), Preistransparenz und Preisdiskriminierung
   (`Art. 5 Abs. 2–6`):**
   * Opt-out-Recht bei automatischer Authentifizierung (`Art. 5 Abs. 2`) sowie parallele
     `EN ISO 15118-2:2016`- und `EN ISO 15118-20:2022`-Pflicht ab `1. 1. 2027` (`Anhang II
     Nr. 2.1.2` i. d. F. `DelVO 2025/656`).
   * Preispflichten für CPOs (`Art. 5 Abs. 3`: verhältnismäßig **und** objektiv gerechtfertigte
     Differenzierung) und MSPs (`Art. 5 Abs. 5`: Verbot von Zusatzentgelten für grenzüberschreitendes
     e-Roaming).
   * Ad-hoc-Preisstruktur und Ausweis (`Art. 5 Abs. 4`): `≥ 50 kW` zwingend kWh-basiert plus
     optionale Blockiergebühr pro Minute (jedoch nach `UAbs. 4` **nur für ab `13. 4. 2024`
     errichtete Ladepunkte!**); `< 50 kW` zwingende Darstellung aller Preisbestandteile in
     fester Reihenfolge (auch für Bestands-Ladepunkte!).
3. **Digitale Vernetzung, intelligentes Laden, festes DC-Kabel und Eigentümerpflicht
   (`Art. 5 Abs. 7–11`, `Art. 15 Abs. 3–4`):**
   * Digitale Vernetzung aller öffentlichen Ladepunkte bis `14. 10. 2024` (`Abs. 7`), intelligentes
     Laden für nach `13. 4. 2024` errichtete oder nach `14. 10. 2024` instand gesetzte Punkte
     (`Abs. 8`, mit `LesartStichtag13April`), festes DC-Ladekabel bis `14. 4. 2025` (`Abs. 10`),
     Eigentümer-Mitwirkungspflicht (`Abs. 11`, die nach dem Wortlaut nur `Abs. 2, 7, 8, 10` nennt
     und `Abs. 1` sowie `Abs. 4` auslässt — `LesartArt5Abs11Eigentuemer`!), sowie dreijährlicher
     Prüfauftrag zum bidirektionalen Laden ab `30. 6. 2024` (`Art. 15 Abs. 3–4`).
4. **Ad-hoc-Wasserstoffbetankung und Preisregeln (`Art. 7`):**
   * Zahlungskartenleser oder Kontaktlosgerät (`Art. 7 Abs. 1` — keine QR-Code-Alternative),
     bewiesene **Stichtagslücke exakt am `13. April 2024`** zwischen „nach dem 13. April 2024“
     und „vor dem 13. April 2024“ (`UAbs. 3`), Ad-hoc-Preis pro kg (`Abs. 3`), fehlendes
     Verbot grenzüberschreitender e-Roaming-Aufschläge (`Abs. 4` vs. `Art. 5 Abs. 5`).
5. **IDRO, kostenfreie statische und dynamische Daten, API, NAP und Strategie- und
   Berichtszyklus (`Art. 20–21`, `Art. 14–18`, `DelVO 2025/645 & 2025/671`, `DVO 2025/655`):**
   * IDRO-Codevergabe (`14. 4. 2025`), 7 Datenkategorien `a–g` (`Art. 20 Abs. 2` i. d. F.
     `DelVO 2025/671`), API-Pflicht (`Art. 20 Abs. 3` + `DelVO 2025/645`), NAP-Bereitstellung
     (`31. 12. 2024` — 104 Tage vor Betreiberpflicht `14. 4. 2025`!), Aktualisierungsfristen
     (`≤ 24 h` / `≤ 1 min`) und DATEX-II-Pflicht ab `14. 4. 2026` (`DVO 2025/655`), gemeinsamer
     europäischer Zugangspunkt (`31. 12. 2026`), sowie `LesartArt20RueckwirkungDelVO` zur
     rückwirkenden Geltungsanordnung sowohl bei `DVO 2025/655` (ABl. `3. 4. 2025`, Inkrafttreten
     `23. 4. 2025`, rückwirkendes Zeitfenster `14. 4.–22. 4. 2025`, `ErwG 12` & `Art. 5`) als auch
     bei `DelVO 2025/645 & 2025/671` (ABl. `18. 6. 2025`, Inkrafttreten `8. 7. 2025`, rückwirkendes
     Zeitfenster `14. 4.–7. 7. 2025`, `ErwG 9` & `Art. 2`).
   * Nationale Strategierahmen, Fortschrittsberichte, jährliche Flottenverfolgung (`Art. 14–18`)
     und explizite Abbildung des **Fehlens einer unionsrechtlichen Sanktionsnorm gegen private
     CPOs und MSPs** in der AFIR.

Nicht modelliert:
* Materielle Angemessenheits- und Missbrauchsprüfung konkreter kWh- oder kg-Endpreise
  („angemessen“, „objektiv gerechtfertigt“), die über `Option Bool`-Parameter offengehalten wird.
* Einzelne nationale Bußgeldtatbestände mangels unionsrechtlicher Sanktionsvorschrift in der AFIR.
-/

namespace EuLawLean.AFIR

open EuLawLean

/-! ## Rechtsakt-Metadaten der Sekundärrechtsakte (2025) -/

def delVO2025_645 : Rechtsakt where
  celex := "32025R0645"
  kurz := "DelVO (EU) 2025/645 (AFIR-API)"
  titel := "Delegierte Verordnung (EU) 2025/645 vom 1. April 2025 zu gemeinsamen technischen Anforderungen an eine gemeinsame API"
  fassung := "Amtsblatt-Fassung vom 18. 6. 2025"

def dvo2025_655 : Rechtsakt where
  celex := "32025R0655"
  kurz := "DVO (EU) 2025/655 (AFIR-Daten)"
  titel := "Durchführungsverordnung (EU) 2025/655 vom 2. April 2025 zu Datenformat, Häufigkeit, Qualität und NAP-Verfahren"
  fassung := "Amtsblatt-Fassung vom 3. 4. 2025"

def delVO2025_656 : Rechtsakt where
  celex := "32025R0656"
  kurz := "DelVO (EU) 2025/656 (AFIR-Anhang II)"
  titel := "Delegierte Verordnung (EU) 2025/656 vom 2. April 2025 zur Änderung von Anhang II der VO (EU) 2023/1804"
  fassung := "Amtsblatt-Fassung vom 18. 6. 2025"

def delVO2025_671 : Rechtsakt where
  celex := "32025R0671"
  kurz := "DelVO (EU) 2025/671 (AFIR-Datenarten)"
  titel := "Delegierte Verordnung (EU) 2025/671 vom 2. April 2025 zur Änderung von Art. 20 Abs. 2 der VO (EU) 2023/1804"
  fassung := "Amtsblatt-Fassung vom 18. 6. 2025"

/-! ## Zentrale Stichtage der Kapitel II (Art. 5, 7) und III–IV (Art. 14–21, Sekundärrecht) -/

/-- Art. 15 Abs. 3 & 4: Erste Bewertung zu Netzflexibilität und bidirektionalem Laden (`30. Juni 2024`). -/
def stichtagBewertungBidirektional : DatumZahl := 20240630

/-- Art. 5 Abs. 7, Art. 7 Abs. 1 UAbs. 3, Art. 16: Digitale Vernetzung, Alt-H2-Terminals & Leitlinien (`14. Oktober 2024`). -/
def stichtag14Oktober2024 : DatumZahl := 20241014

/-- Art. 18 Abs. 1: Erster jährlicher Flotten- und Ladeleistungsbericht (`31. März 2025`). -/
def stichtagErsterFlottenbericht : DatumZahl := 20250331

/-- Art. 5 Abs. 10, Art. 20 Abs. 1 & 2, Art. 2 DelVO 2025/645 & 2025/671, Art. 5 DVO 2025/655 (`14. April 2025`). -/
def stichtag14April2025 : DatumZahl := 20250414

/-- Art. 5 Satz 1 DVO (EU) 2025/655 (ABl. 3. 4. 2025 + 20 Tage): Inkrafttreten DVO 2025/655 (`23. April 2025`). -/
def stichtagInkrafttretenDvo2025_655 : DatumZahl := 20250423

/-- Art. 2 Satz 1 DelVO (EU) 2025/645 & 2025/671 (ABl. 18. 6. 2025 + 20 Tage): Inkrafttreten (`8. Juli 2025`). -/
def stichtagInkrafttretenDelVO2025_645_671 : DatumZahl := 20250708

/-- Art. 2 DelVO (EU) 2025/656 & Anhang II: Geltungsbeginn aktualisierte Lade- und V2G-Normen (`8. Januar 2026`). -/
def stichtagAnhangII2026 : DatumZahl := 20260108

/-- Art. 1 Abs. 1 Buchst. b DVO (EU) 2025/655: Verbindlichkeit DATEX-II-Format CEN/TS 16157-10:2022 (`14. April 2026`). -/
def stichtagDatexII2026 : DatumZahl := 20260414

/-- Art. 17 Abs. 1, Art. 20 Abs. 5, Art. 24 Abs. 2: Europäischer Zugangspunkt & Kommissionsüberprüfung (`31. Dezember 2026`). -/
def stichtagEnde2026 : DatumZahl := 20261231

/-- Art. 5 Abs. 1 UAbs. 3 & Anhang II Nr. 2.1.2–2.1.3: Nachrüstung Alt-Schnelllader & ISO 15118-20 (`1. Januar 2027`). -/
def stichtagNachruestung2027 : DatumZahl := 20270101

/-! ## Wörtliche Primärtext-Zitate (`02023R1804-20260108`, `32025R0645`, `32025R0655`, `32025R0656`, `32025R0671`) -/

def zitat_art5_1_uabs1_2 : Zitat := zitat "02023R1804-20260108" "Art. 5 Abs. 1"
  "An öffentlich zugänglichen Ladepunkten, die ab dem 13. April 2024 errichtet werden, muss \
  punktuelles Aufladen unter Verwendung eines in der Union weitverbreiteten Zahlungsinstruments \
  möglich sein."

def zitat_art5_1_c : Zitat := zitat "02023R1804-20260108" "Art. 5 Abs. 1 Buchst. c"
  "für öffentlich zugängliche Ladepunkte mit einer Ladeleistung von weniger als 50 kW Geräte, \
  die eine Internetverbindung nutzen und einen sicheren Zahlungsvorgang ermöglichen, etwa \
  solche, die einen spezifischen Quick-Response-Code erzeugen."

def zitat_art5_1_uabs3 : Zitat := zitat "02023R1804-20260108" "Art. 5 Abs. 1"
  "Ab dem 1. Januar 2027 stellen die Betreiber von Ladepunkten sicher, dass alle von ihnen \
  betriebenen öffentlich zugänglichen Ladepunkte mit einer Ladeleistung von 50 kW oder mehr, die \
  entlang des TEN-V-Straßennetzes oder auf einem sicheren und gesicherten Parkplatz errichtet \
  werden, einschließlich Ladepunkten, die vor dem 13. April 2024 errichtet werden, den \
  Anforderungen in den Buchstaben a oder b entsprechen."

def zitat_art5_1_uabs5 : Zitat := zitat "02023R1804-20260108" "Art. 5 Abs. 1"
  "Die Anforderungen dieses Absatzes gelten nicht für öffentlich zugängliche Ladepunkte, an \
  denen keine Zahlung für den Aufladedienst verlangt wird."

def zitat_art5_2 : Zitat := zitat "02023R1804-20260108" "Art. 5 Abs. 2"
  "Wenn die Betreiber von Ladepunkten an einem von ihnen betriebenen öffentlich zugänglichen \
  Ladepunkt eine automatische Authentifizierung anbieten, so stellen sie sicher, dass die \
  Endnutzer stets das Recht haben, die automatische Authentifizierung nicht zu nutzen"

def zitat_art5_3 : Zitat := zitat "02023R1804-20260108" "Art. 5 Abs. 3"
  "Die von den Betreibern öffentlich zugänglicher Ladepunkte berechneten Preise müssen \
  angemessen, einfach und eindeutig vergleichbar, transparent und nichtdiskriminierend sein."

def zitat_art5_3_diff : Zitat := zitat "02023R1804-20260108" "Art. 5 Abs. 3"
  "Eine Differenzierung des Preisniveaus darf allerdings stattfinden, jedoch nur, wenn die \
  Differenzierung verhältnismäßig und objektiv gerechtfertigt ist."

def zitat_art5_4_uabs1 : Zitat := zitat "02023R1804-20260108" "Art. 5 Abs. 4"
  "An öffentlich zugänglichen Ladepunkten mit einer Ladeleistung von 50 kW oder mehr beruht der \
  vom Betreiber berechnete Ad-hoc-Preis auf dem Preis pro kWh für den gelieferten Strom. Darüber \
  hinaus können die Betreiber dieser Ladepunkte eine Nutzungsgebühr als Preis pro Minute erheben, \
  um eine lange Belegung des Ladepunkts zu verhindern."

def zitat_art5_4_uabs4 : Zitat := zitat "02023R1804-20260108" "Art. 5 Abs. 4"
  "Die Unterabsätze 1 und 2 gelten für alle Ladepunkte, die ab dem 13. April 2024 errichtet \
  werden."

def zitat_art5_5_preise : Zitat := zitat "02023R1804-20260108" "Art. 5 Abs. 5"
  "Die von Mobilitätsdienstleistern den Endnutzern berechneten Preise müssen angemessen, \
  transparent und nichtdiskriminierend sein."

def zitat_art5_5_roaming : Zitat := zitat "02023R1804-20260108" "Art. 5 Abs. 5"
  "Mobilitätsdienstleister dürfen keine zusätzlichen Entgelte für grenzüberschreitendes \
  e-Roaming erheben."

def zitat_art5_6 : Zitat := zitat "02023R1804-20260108" "Art. 5 Abs. 6"
  "Die Mitgliedstaaten stellen sicher, dass ihre Behörden den Markt für die Ladeinfrastruktur \
  regelmäßig überwachen und insbesondere die Einhaltung der Absätze 3 und 5 durch die Betreiber \
  von Ladepunkten und Mobilitätsdienstleister überwachen."

def zitat_art5_7 : Zitat := zitat "02023R1804-20260108" "Art. 5 Abs. 7"
  "Bis zum 14. Oktober 2024 stellen die Betreiber von Ladepunkten sicher, dass alle von ihnen \
  betriebenen öffentlich zugänglichen Ladepunkte digital vernetzte Ladepunkte sind."

def zitat_art5_8 : Zitat := zitat "02023R1804-20260108" "Art. 5 Abs. 8"
  "Die Betreiber von Ladepunkten stellen sicher, dass alle von ihnen betriebenen öffentlich \
  zugänglichen Ladepunkte, die nach dem 13. April 2024 errichtet werden oder nach dem \
  14. Oktober 2024 instand gesetzt werden, zu intelligentem Laden fähig sind."

def zitat_art5_10 : Zitat := zitat "02023R1804-20260108" "Art. 5 Abs. 10"
  "Bis zum 14. April 2025 stellen die Betreiber öffentlich zugänglicher Ladepunkte sicher, dass \
  alle öffentlich zugänglichen Gleichstrom-Ladepunkte, die von ihnen betrieben werden, über ein \
  fest installiertes Ladekabel verfügen."

def zitat_art5_11 : Zitat := zitat "02023R1804-20260108" "Art. 5 Abs. 11"
  "Ist der Betreiber eines Ladepunkts nicht dessen Eigentümer, so stellt der Eigentümer dem \
  Betreiber gemäß den zwischen ihnen getroffenen Vereinbarungen einen Ladepunkt mit den \
  technischen Merkmalen zur Verfügung, die es dem Betreiber ermöglichen, den Verpflichtungen in \
  den Absätzen 2, 7, 8 und 10 nachzukommen."

def zitat_art7_1_uabs3 : Zitat := zitat "02023R1804-20260108" "Art. 7 Abs. 1"
  "Für öffentlich zugängliche Wasserstoffzapfstellen, die nach dem 13. April 2024 errichtet \
  werden, gelten die Anforderungen gemäß diesem Absatz ab dem Zeitpunkt der Errichtung. Für \
  öffentlich zugängliche Zapfstellen, die vor dem 13. April 2024 errichtet werden, gelten die \
  Anforderungen gemäß diesem Absatz ab dem 14. Oktober 2024."

def zitat_art7_2 : Zitat := zitat "02023R1804-20260108" "Art. 7 Abs. 2"
  "Eine Differenzierung des Preisniveaus darf allerdings stattfinden, jedoch nur, wenn die \
  Differenzierung objektiv gerechtfertigt ist."

def zitat_art7_3_de_ladevorgang : Zitat := zitat "02023R1804-20260108" "Art. 7 Abs. 3"
  "Die Betreiber von Wasserstoff-Zapfstellen weisen die Informationen über den Ad-hoc-Preis pro \
  kg an den von ihnen betriebenen öffentlich zugänglichen Wasserstofftankstellen deutlich aus, \
  damit diese Informationen den Endnutzern vor Einleitung eines Ladevorgangs bekannt sind"

def zitat_art14_1_11 : Zitat := zitat "02023R1804-20260108" "Art. 14 Abs. 11"
  "Bis zum 31. Dezember 2025 erstellen die Mitgliedstaaten ihren endgültigen nationalen \
  Strategierahmen in einer leicht lesbaren und verständlichen Form und teilen ihn der Kommission \
  mit."

def zitat_art15_4 : Zitat := zitat "02023R1804-20260108" "Art. 15 Abs. 4"
  "Auf Grundlage der Beiträge der Übertragungs- und Verteilernetzbetreiber bewertet die \
  Regulierungsbehörde jedes Mitgliedstaats bis zum 30. Juni 2024 und danach alle drei Jahre, \
  inwieweit bidirektionales Laden zur Verringerung der Nutzer- und Systemkosten und zur \
  Steigerung des Anteils an Strom aus erneuerbaren Energiequellen im Stromsystem beiträgt."

def zitat_art18_2 : Zitat := zitat "02023R1804-20260108" "Art. 18 Abs. 2"
  "Unbeschadet des Verfahrens nach Artikel 258 AEUV kann die Kommission, wenn aus dem Bericht \
  nach Absatz 1 des vorliegenden Artikels oder den der Kommission vorliegenden Informationen \
  hervorgeht, dass ein Mitgliedstaat seine nationalen Ziele gemäß Artikel 3 Absatz 1 der \
  vorliegenden Verordnung verfehlt hat, eine entsprechende Feststellung treffen"

def zitat_art19_4_de_richtlinie : Zitat := zitat "02023R1804-20260108" "Art. 19 Abs. 4"
  "oder sind die Kennzeichnungsvorschriften nicht geeignet, um die Ziele der vorliegenden \
  Richtlinie zu erreichen"

def zitat_art20_1 : Zitat := zitat "02023R1804-20260108" "Art. 20 Abs. 1"
  "Die Mitgliedstaaten benennen eine ID-Registrierungs-Organisation („IDRO“). Die IDRO vergibt \
  und verwaltet bis zum 14. April 2025 individuelle Identifizierungscodes („ID“), um mindestens \
  die Betreiber von Ladepunkten und Mobilitätsdienstleister zu identifizieren."

def zitat_art20_2 : Zitat := zitat "02023R1804-20260108" "Art. 20 Abs. 2"
  "Bis zum 14. April 2025 sorgen die Betreiber öffentlich zugänglicher Ladepunkte und Zapfstellen \
  für alternative Kraftstoffe oder — gemäß den zwischen ihnen getroffenen Vereinbarungen — deren \
  Eigentümer dafür, dass statische und dynamische Daten zu den von ihnen betriebenen \
  Infrastrukturen für alternative Kraftstoffe oder von ihnen erbrachten oder extern vergebenen, \
  untrennbar mit dieser Infrastruktur verbundenen Dienstleistungen kostenfrei verfügbar sind."

def zitat_art20_3 : Zitat := zitat "02023R1804-20260108" "Art. 20 Abs. 3"
  "richtet eine Anwendungsprogrammierschnittstelle (API) ein, die freien und uneingeschränkten \
  Zugang zu den in Absatz 2 genannten Daten bietet, und übermittelt den nationalen Zugangspunkten \
  Informationen über diese API."

def zitat_art20_4 : Zitat := zitat "02023R1804-20260108" "Art. 20 Abs. 4"
  "Bis zum 31. Dezember 2024 stellen die Mitgliedstaaten sicher, dass die Daten nach Absatz 2 des \
  vorliegenden Artikels allen Datennutzern in offener und nichtdiskriminierender Weise über ihre \
  nationalen Zugangspunkte"

def zitat_art20_5 : Zitat := zitat "02023R1804-20260108" "Art. 20 Abs. 5"
  "Bis zum 31. Dezember 2026 richtet die Kommission einen gemeinsamen europäischen Zugangspunkt \
  ein, der als Daten-Gateway fungiert"

def zitat_art20_8 : Zitat := zitat "02023R1804-20260108" "Art. 20 Abs. 8"
  "Die delegierten Rechtsakte und Durchführungsrechtsakte gemäß den Absätzen 6 und 7 enthalten \
  angemessene Übergangsfristen, bevor die darin enthaltenen Bestimmungen oder Änderungen daran \
  für die Betreiber oder Eigentümer von Ladepunkten und Zapfstellen für alternative Kraftstoffe \
  verbindlich werden."

def zitat_delvo645_erwg9 : Zitat := zitat "32025R0645" "ErwG 9"
  "Deshalb sollte diese Verordnung ab dem 14. April 2025 gelten, da dieser Tag mit dem \
  Geltungsbeginn des Artikels 20 Absatz 2 der Verordnung (EU) 2023/1804 zusammenfällt"

def zitat_delvo645_art2 : Zitat := zitat "32025R0645" "Art. 2"
  "Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft. Sie gilt ab dem 14. April 2025."

def zitat_delvo671_erwg9 : Zitat := zitat "32025R0671" "ErwG 9"
  "Deshalb sollte die vorliegende Verordnung ab dem 14. April 2025 gelten, da dieser Tag mit dem \
  Geltungsbeginn des Artikels 20 Absatz 2 der Verordnung (EU) 2023/1804 zusammenfällt."

def zitat_delvo671_art2 : Zitat := zitat "32025R0671" "Art. 2"
  "Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft. Sie gilt ab dem 14. April 2025."

def zitat_dvo655_erwg12 : Zitat := zitat "32025R0655" "ErwG 12"
  "Deshalb sollte die Anwendung der vorliegenden Verordnung auf den 14. April 2025 verschoben \
  werden, d. h. auf den Tag, an dem die Anforderungen gemäß Artikel 20 Absatz 2 der Verordnung \
  (EU) 2023/1804 wirksam werden."

def zitat_dvo655_art5 : Zitat := zitat "32025R0655" "Art. 5"
  "Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft. Sie gilt ab dem 14. April 2025."

def zitat_dvo655_art1_b : Zitat := zitat "32025R0655" "Art. 1 Abs. 1 Buchst. b"
  "dem einschlägigen Datenmodell für Daten über alternative Kraftstoffe im DATEX-II-Format, das \
  zumindest CEN/TS 16157-10:2022 zusätzlich zu den unter Buchstabe a genannten Spezifikationen \
  entspricht, ab dem 14. April 2026."

def zitat_dvo655_art2 : Zitat := zitat "32025R0655" "Art. 2"
  "statische Daten werden aktualisiert, sobald eine Änderung eintritt, in jedem Fall jedoch \
  spätestens innerhalb von 24 Stunden nach der Änderung;"

def zitat_dvo655_art2_b : Zitat := zitat "32025R0655" "Art. 2 Buchst. b"
  "dynamische Daten werden aktualisiert, sobald eine Änderung eintritt, in jedem Fall jedoch \
  spätestens innerhalb einer Minute nach der Änderung."

def zitat_anhangII_2_1_2 : Zitat := zitat "02023R1804-20260108" "Anhang II"
  "Bieten solche Ladepunkte automatische Authentifizierungs- und Autorisierungsdienste wie \
  Plug-and-Charge-Dienste an, so müssen sie aus Gründen der Interoperabilität und Sicherheit \
  sowohl der Norm EN ISO 15118-2:2016 als auch der Norm EN ISO 15118-20:2022 entsprechen."

/-! ## Art. 5 Abs. 1–2: Ad-hoc-Laden, Zahlungsterminals, Nachrüstung 2027 und Plug & Charge -/

/-- Zahlungsinstrumente für punktuelles Aufladen nach `Art. 5 Abs. 1 UAbs. 2 Buchst. a–c`. -/
inductive ZahlungsInstrumentArt5 where
  | kartenleser                  -- Buchst. a
  | kontaktlosKartenleser        -- Buchst. b
  | sichererDynamischerQrCode    -- Buchst. c (nur < 50 kW)
  | nurAppMitZwangsRegistrierung -- unzulässig als Ad-hoc-Instrument (Art. 2 Nr. 47)
  | keines
deriving DecidableEq, Repr

/-- Strenge Prüfung, ob ein Zahlungsinstrument Buchst. `a` oder `b` erfüllt (`≥ 50 kW` bzw. H2). -/
def erfuelltBuchstAoderB : ZahlungsInstrumentArt5 → Bool
  | .kartenleser | .kontaktlosKartenleser => true
  | _ => false

/-- Prüfung, ob ein Zahlungsinstrument Buchst. `a`, `b` oder `c` erfüllt (`< 50 kW` ab 13. 4. 2024). -/
def erfuelltBuchstAoderBoderC : ZahlungsInstrumentArt5 → Bool
  | .kartenleser | .kontaktlosKartenleser | .sichererDynamischerQrCode => true
  | _ => false

/-- Sachverhalt eines öffentlich zugänglichen Ladepunkts für die Zahlungspflicht (`Art. 5 Abs. 1`). -/
structure AdHocZahlungSachverhaltArt5 where
  stichtag : DatumZahl
  errichtungsDatum : DatumZahl
  ladeleistungW : Nat -- 50 kW = 50 000 W
  istOeffentlichZugaenglich : Bool
  entgeltfrei : Bool -- Art. 5 Abs. 1 UAbs. 5
  entlangTenVOderSichererParkplatz : Bool -- Art. 5 Abs. 1 UAbs. 3
  adHocOhneVertragUndRegistrierungMoeglich : Bool -- Art. 5 Abs. 1 UAbs. 1 i. V. m. Art. 2 Nr. 47
  vorhandenesInstrument : ZahlungsInstrumentArt5
  terminalDecktLadestandortAb : Bool := true -- Art. 5 Abs. 1 UAbs. 4
  sichererZahlungsvorgangNachgewiesen : Option Bool := none -- für Buchst. c relevant (offen bis Nachweis)
deriving DecidableEq, Repr

def adHocZahlungInfoLe (a b : AdHocZahlungSachverhaltArt5) : Prop :=
  a.stichtag = b.stichtag ∧ a.errichtungsDatum = b.errichtungsDatum ∧
  a.ladeleistungW = b.ladeleistungW ∧ a.istOeffentlichZugaenglich = b.istOeffentlichZugaenglich ∧
  a.entgeltfrei = b.entgeltfrei ∧
  a.entlangTenVOderSichererParkplatz = b.entlangTenVOderSichererParkplatz ∧
  a.adHocOhneVertragUndRegistrierungMoeglich = b.adHocOhneVertragUndRegistrierungMoeglich ∧
  a.vorhandenesInstrument = b.vorhandenesInstrument ∧
  a.terminalDecktLadestandortAb = b.terminalDecktLadestandortAb ∧
  optionBoolInfoLe a.sichererZahlungsvorgangNachgewiesen b.sichererZahlungsvorgangNachgewiesen

/-- **Art. 5 Abs. 1 UAbs. 2–3:** Welche Zahlungsterminal-Anforderung gilt für diesen Ladepunkt? -/
inductive ZahlungsTerminalPflichtArt5 where
  | nichtAnwendbar               -- vor 13.4.2024 Geltungsbeginn, nicht öffentlich oder entgeltfrei
  | nurGrundpflichtAdHocBestand  -- Alt-Ladepunkt vor 13.4.2024 ohne Nachrüstpflicht (UAbs. 1)
  | pflichtBuchstAoderB          -- ≥ 50 kW (neu ab 13.4.2024 oder TEN-V/Parkplatz ab 1.1.2027)
  | pflichtBuchstAoderBoderC     -- < 50 kW neu ab 13.4.2024
deriving DecidableEq, Repr

def bestimmeTerminalPflichtArt5 (stichtag errichtungsDatum ladeleistungW : Nat)
    (istOeffentlich entgeltfrei entlangTenVOderParkplatz : Bool) : ZahlungsTerminalPflichtArt5 :=
  if stichtag < stichtagGeltungsbeginn ∨ !istOeffentlich ∨ entgeltfrei then
    .nichtAnwendbar
  else if errichtungsDatum ≥ stichtagGeltungsbeginn then
    if ladeleistungW ≥ 50000 then .pflichtBuchstAoderB else .pflichtBuchstAoderBoderC
  else if stichtag ≥ stichtagNachruestung2027 ∧ ladeleistungW ≥ 50000 ∧
      entlangTenVOderParkplatz then
    .pflichtBuchstAoderB
  else
    .nurGrundpflichtAdHocBestand

/-- **Art. 5 Abs. 1:** Ist der Ladepunkt hinsichtlich Ad-hoc-Laden und Zahlungsterminal konform? -/
def adHocZahlungKonformArt5Abs1 (s : AdHocZahlungSachverhaltArt5) : Ergebnis :=
  let pflicht :=
    bestimmeTerminalPflichtArt5 s.stichtag s.errichtungsDatum s.ladeleistungW
      s.istOeffentlichZugaenglich s.entgeltfrei s.entlangTenVOderSichererParkplatz
  match pflicht with
  | .nichtAnwendbar => .ja
  | .nurGrundpflichtAdHocBestand =>
    boolZuErgebnis s.adHocOhneVertragUndRegistrierungMoeglich
  | .pflichtBuchstAoderB =>
    boolZuErgebnis
      (s.adHocOhneVertragUndRegistrierungMoeglich ∧ s.terminalDecktLadestandortAb ∧
       erfuelltBuchstAoderB s.vorhandenesInstrument)
  | .pflichtBuchstAoderBoderC =>
    if !(s.adHocOhneVertragUndRegistrierungMoeglich ∧ s.terminalDecktLadestandortAb ∧
         erfuelltBuchstAoderBoderC s.vorhandenesInstrument) then
      .nein
    else if s.vorhandenesInstrument = .sichererDynamischerQrCode then
      optionBoolZuErgebnis s.sichererZahlungsvorgangNachgewiesen
    else
      .ja

theorem adHocZahlungKonformArt5Abs1_monoton {a b : AdHocZahlungSachverhaltArt5}
    (h : adHocZahlungInfoLe a b) :
    ergebnisInfoLe (adHocZahlungKonformArt5Abs1 a) (adHocZahlungKonformArt5Abs1 b) := by
  rcases h with ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩
  unfold adHocZahlungKonformArt5Abs1
  rw [h1, h2, h3, h4, h5, h6, h7, h8, h9]
  cases bestimmeTerminalPflichtArt5 b.stichtag b.errichtungsDatum b.ladeleistungW
      b.istOeffentlichZugaenglich b.entgeltfrei b.entlangTenVOderSichererParkplatz <;>
    simp [ergebnisInfoLe_refl]
  split
  · exact ergebnisInfoLe_refl _
  · split
    · exact optionBoolZuErgebnis_monoton h10
    · exact ergebnisInfoLe_refl _

/-- **Art. 5 Abs. 2 & Anhang II Nr. 2.1.2 (i. d. F. DelVO 2025/656):**
    Konformität bei Angebot automatischer Authentifizierung (Plug & Charge). -/
structure PlugAndChargeSachverhalt where
  datum : DatumZahl
  errichtungsOderInstandsetzungsDatum : DatumZahl
  bietetAutomatischeAuthentifizierung : Bool
  optOutZuAdHocOderAnderemVertragMoeglich : Bool
  optOutDeutlichAngezeigt : Option Bool
  unterstuetztIso15118_2 : Bool
  unterstuetztIso15118_20 : Bool
deriving DecidableEq, Repr

def plugAndChargeInfoLe (a b : PlugAndChargeSachverhalt) : Prop :=
  a.datum = b.datum ∧
  a.errichtungsOderInstandsetzungsDatum = b.errichtungsOderInstandsetzungsDatum ∧
  a.bietetAutomatischeAuthentifizierung = b.bietetAutomatischeAuthentifizierung ∧
  a.optOutZuAdHocOderAnderemVertragMoeglich = b.optOutZuAdHocOderAnderemVertragMoeglich ∧
  optionBoolInfoLe a.optOutDeutlichAngezeigt b.optOutDeutlichAngezeigt ∧
  a.unterstuetztIso15118_2 = b.unterstuetztIso15118_2 ∧
  a.unterstuetztIso15118_20 = b.unterstuetztIso15118_20

def plugAndChargeKonformArt5Abs2 (s : PlugAndChargeSachverhalt) : Ergebnis :=
  if !s.bietetAutomatischeAuthentifizierung then .ja
  else
    let optOutOk :=
      ergebnisUnd (boolZuErgebnis s.optOutZuAdHocOderAnderemVertragMoeglich)
        (optionBoolZuErgebnis s.optOutDeutlichAngezeigt)
    let normOk :=
      if s.datum ≥ stichtagNachruestung2027 ∧
         s.errichtungsOderInstandsetzungsDatum ≥ stichtagNachruestung2027 then
        boolZuErgebnis (s.unterstuetztIso15118_2 ∧ s.unterstuetztIso15118_20)
      else
        .ja
    ergebnisUnd optOutOk normOk

theorem plugAndChargeKonformArt5Abs2_monoton {a b : PlugAndChargeSachverhalt}
    (h : plugAndChargeInfoLe a b) :
    ergebnisInfoLe (plugAndChargeKonformArt5Abs2 a) (plugAndChargeKonformArt5Abs2 b) := by
  rcases h with ⟨h1, h2, h3, h4, h5, h6, h7⟩
  unfold plugAndChargeKonformArt5Abs2
  rw [h1, h2, h3, h4, h6, h7]
  split
  · exact ergebnisInfoLe_refl _
  · exact ergebnisUnd_monoton
      (ergebnisUnd_monoton (ergebnisInfoLe_refl _) (optionBoolZuErgebnis_monoton h5))
      (ergebnisInfoLe_refl _)

/-! ## Art. 5 Abs. 3–6: Preistransparenz, kWh-Pflicht, Bestands-Asymmetrie und Diskriminierungsverbot -/

/-- Sachverhalt zur Ad-hoc-Preisstruktur und Preistransparenz nach `Art. 5 Abs. 4`. -/
structure PreisTransparenzSachverhaltArt5Abs4 where
  datum : DatumZahl
  errichtungsDatum : DatumZahl
  ladeleistungW : Nat
  entgeltfrei : Bool := false
  adHocPreisBasiertAufKWh : Bool
  blockiergebuehrProMinuteFallsErhoben : Bool
  preisAnStationVorSitzungsbeginnAusgewiesen : Option Bool
  unter50kWAlleKomponentenInPflichtReihenfolge : Option Bool
deriving DecidableEq, Repr

def preisTransparenzInfoLe (a b : PreisTransparenzSachverhaltArt5Abs4) : Prop :=
  a.datum = b.datum ∧ a.errichtungsDatum = b.errichtungsDatum ∧
  a.ladeleistungW = b.ladeleistungW ∧ a.entgeltfrei = b.entgeltfrei ∧
  a.adHocPreisBasiertAufKWh = b.adHocPreisBasiertAufKWh ∧
  a.blockiergebuehrProMinuteFallsErhoben = b.blockiergebuehrProMinuteFallsErhoben ∧
  optionBoolInfoLe a.preisAnStationVorSitzungsbeginnAusgewiesen
    b.preisAnStationVorSitzungsbeginnAusgewiesen ∧
  optionBoolInfoLe a.unter50kWAlleKomponentenInPflichtReihenfolge
    b.unter50kWAlleKomponentenInPflichtReihenfolge

/-- **Art. 5 Abs. 4 UAbs. 1–4:**
    * `≥ 50 kW`: UAbs. 1 (kWh-Basis + optionale Blockiergebühr/min) und UAbs. 2 (Stationsausweis
      vor Sitzungsbeginn) gelten nach **UAbs. 4** ausdrücklich nur für **ab dem 13. April 2024**
      errichtete Ladepunkte! Alt-Schnelllader (`< 13. 4. 2024`) sind insoweit nicht erfasst.
    * `< 50 kW`: UAbs. 3 (klare Ausweisung aller Komponenten in fester Reihenfolge vor Beginn)
      unterliegt **keiner** Einschränkung durch UAbs. 4 und gilt damit auch für Bestands-Ladepunkte! -/
def preisTransparenzKonformArt5Abs4 (s : PreisTransparenzSachverhaltArt5Abs4) : Ergebnis :=
  if s.datum < stichtagGeltungsbeginn ∨ s.entgeltfrei then .ja
  else if s.ladeleistungW ≥ 50000 then
    if s.errichtungsDatum < stichtagGeltungsbeginn then
      .ja -- Bestands-Ausnahme nach Art. 5 Abs. 4 UAbs. 4!
    else
      ergebnisUnd (boolZuErgebnis (s.adHocPreisBasiertAufKWh ∧ s.blockiergebuehrProMinuteFallsErhoben))
        (optionBoolZuErgebnis s.preisAnStationVorSitzungsbeginnAusgewiesen)
  else
    ergebnisUnd (optionBoolZuErgebnis s.preisAnStationVorSitzungsbeginnAusgewiesen)
      (optionBoolZuErgebnis s.unter50kWAlleKomponentenInPflichtReihenfolge)

theorem preisTransparenzKonformArt5Abs4_monoton {a b : PreisTransparenzSachverhaltArt5Abs4}
    (h : preisTransparenzInfoLe a b) :
    ergebnisInfoLe (preisTransparenzKonformArt5Abs4 a) (preisTransparenzKonformArt5Abs4 b) := by
  rcases h with ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩
  unfold preisTransparenzKonformArt5Abs4
  rw [h1, h2, h3, h4, h5, h6]
  split
  · exact ergebnisInfoLe_refl _
  · split
    · split
      · exact ergebnisInfoLe_refl _
      · exact ergebnisUnd_monoton (ergebnisInfoLe_refl _) (optionBoolZuErgebnis_monoton h7)
    · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h7) (optionBoolZuErgebnis_monoton h8)

/-- **Art. 5 Abs. 3 (CPO) & Art. 5 Abs. 5 (MSP):** Preis- und Diskriminierungsprüfung.
    * Für **Ladepunktbetreiber (CPO, `istMsp = false`)** gilt `Art. 5 Abs. 3`: Preise müssen
      angemessen, vergleichbar, transparent und nichtdiskriminierend sein; eine Differenzierung
      des Preisniveaus ist nur zulässig, wenn sie **verhältnismäßig und objektiv gerechtfertigt**
      ist (`Abs. 3 Satz 3`).
    * Für **Mobilitätsdienstleister (MSP, `istMsp = true`)** gilt ausschließlich **`Art. 5 Abs. 5`**:
      Preise und Gebühren müssen **angemessen, transparent und nichtdiskriminierend** sein, und
      zusätzliche Entgelte für grenzüberschreitendes e-Roaming sind verboten (`Abs. 5 Satz 4`).
      Der CPO-Differenzierungsmaßstab aus `Abs. 3 Satz 3` findet auf MSPs keine Anwendung. -/
structure PreisDiskriminierungSachverhaltArt5 where
  preiseAngemessenUndTransparent : Option Bool
  preiseNichtdiskriminierend : Option Bool := none
  preisDifferenzierungVorhanden : Bool
  differenzierungVerhaeltnismaessig : Option Bool
  differenzierungObjektivGerechtfertigt : Option Bool
  istMsp : Bool
  erhebtGrenzueberschreitendesERoamingEntgelt : Bool
  erhebtZwangsAboFuerAdHoc : Bool
deriving DecidableEq, Repr

def preisDiskriminierungInfoLe (a b : PreisDiskriminierungSachverhaltArt5) : Prop :=
  optionBoolInfoLe a.preiseAngemessenUndTransparent b.preiseAngemessenUndTransparent ∧
  optionBoolInfoLe a.preiseNichtdiskriminierend b.preiseNichtdiskriminierend ∧
  a.preisDifferenzierungVorhanden = b.preisDifferenzierungVorhanden ∧
  optionBoolInfoLe a.differenzierungVerhaeltnismaessig b.differenzierungVerhaeltnismaessig ∧
  optionBoolInfoLe a.differenzierungObjektivGerechtfertigt b.differenzierungObjektivGerechtfertigt ∧
  a.istMsp = b.istMsp ∧
  a.erhebtGrenzueberschreitendesERoamingEntgelt = b.erhebtGrenzueberschreitendesERoamingEntgelt ∧
  a.erhebtZwangsAboFuerAdHoc = b.erhebtZwangsAboFuerAdHoc

/-- **Art. 5 Abs. 1, 3, 5:** Prüft die Preis- und Nichtdiskriminierungskonformität getrennt nach
    Rolle: MSP anhand `Art. 5 Abs. 5` (angemessen, transparent, nichtdiskriminierend + kein
    grenzüberschreitendes e-Roaming-Entgelt) vs. CPO anhand `Art. 5 Abs. 1, 3` (inkl.
    `Abs. 3 Satz 3`: verhältnismäßig und objektiv gerechtfertigte Preisdifferenzierung). -/
def preisUndDiskriminierungKonformArt5 (s : PreisDiskriminierungSachverhaltArt5) : Ergebnis :=
  if s.erhebtZwangsAboFuerAdHoc then .nein
  else if s.istMsp then
    if s.erhebtGrenzueberschreitendesERoamingEntgelt then .nein
    else
      ergebnisUnd (optionBoolZuErgebnis s.preiseAngemessenUndTransparent)
        (optionBoolZuErgebnis s.preiseNichtdiskriminierend)
  else
    let basis :=
      ergebnisUnd (optionBoolZuErgebnis s.preiseAngemessenUndTransparent)
        (optionBoolZuErgebnis s.preiseNichtdiskriminierend)
    let diffOk :=
      if !s.preisDifferenzierungVorhanden then .ja
      else
        ergebnisUnd (optionBoolZuErgebnis s.differenzierungVerhaeltnismaessig)
          (optionBoolZuErgebnis s.differenzierungObjektivGerechtfertigt)
    ergebnisUnd basis diffOk

theorem preisUndDiskriminierungKonformArt5_monoton {a b : PreisDiskriminierungSachverhaltArt5}
    (h : preisDiskriminierungInfoLe a b) :
    ergebnisInfoLe (preisUndDiskriminierungKonformArt5 a)
      (preisUndDiskriminierungKonformArt5 b) := by
  rcases h with ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩
  unfold preisUndDiskriminierungKonformArt5
  rw [h3, h6, h7, h8]
  split
  · exact ergebnisInfoLe_refl _
  · split
    · split
      · exact ergebnisInfoLe_refl _
      · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h1)
          (optionBoolZuErgebnis_monoton h2)
    · apply ergebnisUnd_monoton
        (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h1) (optionBoolZuErgebnis_monoton h2))
      split
      · exact ergebnisInfoLe_refl _
      · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h4)
          (optionBoolZuErgebnis_monoton h5)

/-! ## Art. 5 Abs. 7–11 & Art. 7: Vernetzung, intelligentes Laden, Eigentümerpflicht und Wasserstoff -/

/-- Lesarten zur **Stichtagsformulierung „nach dem 13. April 2024“** (`Art. 5 Abs. 8` und
    `Art. 7 Abs. 1 UAbs. 3`, DE/EN/FR übereinstimmend):
    Im Unterschied zu `Art. 5 Abs. 1 UAbs. 2` und `Art. 5 Abs. 4 UAbs. 4` („ab dem 13. April 2024“)
    schreiben `Art. 5 Abs. 8` und `Art. 7 Abs. 1 UAbs. 3` streng „nach dem 13. April 2024“
    (bzw. in `Art. 7 Abs. 1 UAbs. 3` „vor dem 13. April 2024“), sodass der Stichtag `20240413`
    selbst nach dem strengen Wortlaut zwischen beiden Regelungen liegt! -/
inductive LesartStichtag13April where
  | wortlautStrengNach13April       -- > 20240413 (Stichtagslücke exakt am 20240413!)
  | systematischAb13AprilInklusiv   -- ≥ 20240413 (im Gleichlauf mit Art. 26 & Art. 5 Abs. 1)
deriving DecidableEq, Repr

/-- **Art. 5 Abs. 8:** Instandsetzungsstatus eines Ladepunkts. Trennt sauber zwischen
    „nie instand gesetzt“ (`.nieInstandGesetzt`), „am bekannten Datum instand gesetzt“
    (`.instandGesetztAm d`) und „unbekannt“ (`.unbekannt`). -/
inductive InstandsetzungsStatus where
  | nieInstandGesetzt
  | instandGesetztAm (datum : DatumZahl)
  | unbekannt
deriving DecidableEq, Repr

/-- Informationsordnung auf `InstandsetzungsStatus`: `.unbekannt` enthält weniger Information. -/
def instandsetzungsStatusInfoLe : InstandsetzungsStatus → InstandsetzungsStatus → Prop
  | .unbekannt, _ => True
  | .nieInstandGesetzt, .nieInstandGesetzt => True
  | .instandGesetztAm d₁, .instandGesetztAm d₂ => d₁ = d₂
  | _, _ => False

theorem instandsetzungsStatusInfoLe_refl (s : InstandsetzungsStatus) :
    instandsetzungsStatusInfoLe s s := by
  cases s <;> simp [instandsetzungsStatusInfoLe]

/-- **Art. 5 Abs. 7, 8, 10:** Technische Pflichten des Ladepunktbetreibers (Vernetzung ab 14. 10. 2024,
    intelligentes Laden nach Errichtung/Instandsetzung, festes DC-Kabel ab 14. 4. 2025). -/
structure TechnikPflichtenArt5Abs7_10 where
  stichtag : DatumZahl
  errichtungsDatum : DatumZahl
  instandsetzung : InstandsetzungsStatus
  istGleichstromDC : Bool
  istDigitalVernetzt : Bool
  istIntelligentLadefaehig : Bool
  hatFestesLadekabel : Bool
deriving DecidableEq, Repr

def technikPflichtenInfoLe (a b : TechnikPflichtenArt5Abs7_10) : Prop :=
  a.stichtag = b.stichtag ∧ a.errichtungsDatum = b.errichtungsDatum ∧
  instandsetzungsStatusInfoLe a.instandsetzung b.instandsetzung ∧
  a.istGleichstromDC = b.istGleichstromDC ∧ a.istDigitalVernetzt = b.istDigitalVernetzt ∧
  a.istIntelligentLadefaehig = b.istIntelligentLadefaehig ∧
  a.hatFestesLadekabel = b.hatFestesLadekabel

def intelligentesLadenPflichtigArt5Abs8 (l : LesartStichtag13April)
    (errichtungsDatum : DatumZahl) (instandsetzung : InstandsetzungsStatus) : Ergebnis :=
  let neuErfasst : Bool :=
    match l with
    | .wortlautStrengNach13April => decide (errichtungsDatum > stichtagGeltungsbeginn)
    | .systematischAb13AprilInklusiv => decide (errichtungsDatum ≥ stichtagGeltungsbeginn)
  if neuErfasst then .ja
  else
    match instandsetzung with
    | .nieInstandGesetzt => .nein
    | .instandGesetztAm d => boolZuErgebnis (d > stichtag14Oktober2024)
    | .unbekannt => .offen

theorem intelligentesLadenPflichtigArt5Abs8_monoton (l : LesartStichtag13April)
    (err : DatumZahl) {a b : InstandsetzungsStatus} (h : instandsetzungsStatusInfoLe a b) :
    ergebnisInfoLe (intelligentesLadenPflichtigArt5Abs8 l err a)
      (intelligentesLadenPflichtigArt5Abs8 l err b) := by
  unfold intelligentesLadenPflichtigArt5Abs8
  cases l <;> dsimp only <;> split
  · exact ergebnisInfoLe_refl _
  · cases a with
    | unbekannt => trivial
    | nieInstandGesetzt =>
      cases b <;> simp_all [instandsetzungsStatusInfoLe, ergebnisInfoLe]
    | instandGesetztAm d₁ =>
      cases b with
      | instandGesetztAm d₂ => cases h; exact ergebnisInfoLe_refl _
      | _ => exact False.elim h
  · exact ergebnisInfoLe_refl _
  · cases a with
    | unbekannt => trivial
    | nieInstandGesetzt =>
      cases b <;> simp_all [instandsetzungsStatusInfoLe, ergebnisInfoLe]
    | instandGesetztAm d₁ =>
      cases b with
      | instandGesetztAm d₂ => cases h; exact ergebnisInfoLe_refl _
      | _ => exact False.elim h

def technikKonformArt5Abs7_10 (l : LesartStichtag13April)
    (s : TechnikPflichtenArt5Abs7_10) : Ergebnis :=
  let vernetzungOk :=
    if s.stichtag ≥ stichtag14Oktober2024 then boolZuErgebnis s.istDigitalVernetzt else .ja
  let kabelOk :=
    if s.stichtag ≥ stichtag14April2025 ∧ s.istGleichstromDC then
      boolZuErgebnis s.hatFestesLadekabel
    else .ja
  let smartPflicht := intelligentesLadenPflichtigArt5Abs8 l s.errichtungsDatum s.instandsetzung
  let smartOk :=
    match smartPflicht with
    | .nein => .ja
    | .ja => boolZuErgebnis s.istIntelligentLadefaehig
    | .offen => if s.istIntelligentLadefaehig then .ja else .offen
  ergebnisUnd vernetzungOk (ergebnisUnd kabelOk smartOk)

theorem technikKonformArt5Abs7_10_monoton (l : LesartStichtag13April)
    {a b : TechnikPflichtenArt5Abs7_10} (h : technikPflichtenInfoLe a b) :
    ergebnisInfoLe (technikKonformArt5Abs7_10 l a) (technikKonformArt5Abs7_10 l b) := by
  rcases h with ⟨h1, h2, h3, h4, h5, h6, h7⟩
  unfold technikKonformArt5Abs7_10
  rw [h1, h2, h4, h5, h6, h7]
  apply ergebnisUnd_monoton (ergebnisInfoLe_refl _)
  apply ergebnisUnd_monoton (ergebnisInfoLe_refl _)
  have hm := intelligentesLadenPflichtigArt5Abs8_monoton l b.errichtungsDatum h3
  generalize intelligentesLadenPflichtigArt5Abs8 l b.errichtungsDatum a.instandsetzung = x at hm ⊢
  generalize intelligentesLadenPflichtigArt5Abs8 l b.errichtungsDatum b.instandsetzung = y at hm ⊢
  cases x <;> cases y <;> cases b.istIntelligentLadefaehig <;> simp_all [ergebnisInfoLe, boolZuErgebnis]

/-- Lesarten zur **Lücke in `Art. 5 Abs. 11` (Eigentümer-Mitwirkungspflicht)**:
    `Art. 5 Abs. 11` erfasst nach dem übereinstimmenden Wortlaut in DE/EN/FR nur die
    Verpflichtungen der **Absätze 2, 7, 8 und 10** — nicht jedoch **Absatz 1** (Zahlungsterminals!)
    und **Absatz 4** (Preisanzeige am Ladepunkt!), anders als `Art. 7 Abs. 1 UAbs. 4` bei Wasserstoff! -/
inductive LesartArt5Abs11Eigentuemer where
  | wortlautNurAbs2_7_8_10
  | analogArt7Abs1UAbs4InklAbs1
deriving DecidableEq, Repr

inductive PflichtGegenstandArt5 where
  | zahlungsTerminalAbs1
  | automatischeAuthAbs2
  | preisAnzeigeAbs4
  | digitaleVernetzungAbs7
  | intelligentesLadenAbs8
  | festesDcKabelAbs10
deriving DecidableEq, Repr

def eigentuemerMitwirkungspflichtigArt5Abs11 (l : LesartArt5Abs11Eigentuemer)
    (gegenstand : PflichtGegenstandArt5) : Bool :=
  match gegenstand with
  | .automatischeAuthAbs2 | .digitaleVernetzungAbs7
  | .intelligentesLadenAbs8 | .festesDcKabelAbs10 => true
  | .zahlungsTerminalAbs1 =>
    match l with
    | .wortlautNurAbs2_7_8_10 => false
    | .analogArt7Abs1UAbs4InklAbs1 => true
  | .preisAnzeigeAbs4 => false

/-- **Art. 7 Abs. 1–4:** Ad-hoc-Wasserstoffbetankung (stets Kartenleser `a` oder Kontaktlos `b`,
    keine QR-Code-Option!) samt der Stichtagslücke exakt am `13. April 2024` in `Art. 7 Abs. 1 UAbs. 3`. -/
inductive H2TerminalFristStatusArt7 where
  | abErrichtung        -- nach dem 13. April 2024 errichtet
  | ab14Oktober2024     -- vor dem 13. April 2024 errichtet
  | stichtagLuecke13Apr -- exakt am 13. April 2024 (wörtliche Lücke in DE/EN/FR!)
deriving DecidableEq, Repr

def h2TerminalFristStatus (l : LesartStichtag13April) (errichtungsDatum : DatumZahl) :
    H2TerminalFristStatusArt7 :=
  if errichtungsDatum < stichtagGeltungsbeginn then
    .ab14Oktober2024
  else if errichtungsDatum > stichtagGeltungsbeginn then
    .abErrichtung
  else
    match l with
    | .wortlautStrengNach13April => .stichtagLuecke13Apr
    | .systematischAb13AprilInklusiv => .abErrichtung

/-- **Art. 7 Abs. 1:** Ist das Zahlungsterminal an einer öffentlichen H2-Zapfstelle am Stichtag
    verbindlich und konform (nur Buchst. `a` oder `b`, keine QR-Code-Option)? -/
def h2AdHocZahlungKonformArt7Abs1 (l : LesartStichtag13April)
    (stichtag errichtungsDatum : DatumZahl) (instrument : ZahlungsInstrumentArt5) : Ergebnis :=
  match h2TerminalFristStatus l errichtungsDatum with
  | .stichtagLuecke13Apr => .offen
  | .abErrichtung =>
    if stichtag < errichtungsDatum then .ja else boolZuErgebnis (erfuelltBuchstAoderB instrument)
  | .ab14Oktober2024 =>
    if stichtag < stichtag14Oktober2024 then .ja else boolZuErgebnis (erfuelltBuchstAoderB instrument)

/-- **Art. 7 Abs. 2 vs. Art. 5 Abs. 3 & Art. 7 Abs. 4 vs. Art. 5 Abs. 5:**
    Bei Wasserstoff genügt nach dem Wortlaut des `Art. 7 Abs. 2` eine „objektiv gerechtfertigte“
    Preisdifferenzierung (ohne das kumulative Wort „verhältnismäßig“ aus `Art. 5 Abs. 3`), und
    `Art. 7 Abs. 4` enthält kein ausdrückliches Verbot von Zusatzentgelten für grenzüberschreitendes
    e-Roaming! -/
def h2PreisDifferenzierungZulaessigArt7Abs2 (objektivGerechtfertigt : Option Bool) : Ergebnis :=
  optionBoolZuErgebnis objektivGerechtfertigt

theorem h2PreisDifferenzierungZulaessigArt7Abs2_monoton {a b : Option Bool}
    (h : optionBoolInfoLe a b) :
    ergebnisInfoLe (h2PreisDifferenzierungZulaessigArt7Abs2 a)
      (h2PreisDifferenzierungZulaessigArt7Abs2 b) :=
  optionBoolZuErgebnis_monoton h

/-! ## Art. 20–21 & Sekundärrecht 2025: IDRO, kostenfreie Daten, API, NAP und Rückwirkung -/

/-- Lesarten zur **rückwirkenden Geltungsanordnung im AFIR-Daten-Sekundärrecht 2025**
    (Befund-Kandidat 3 — Rückwirkung unter Berücksichtigung von `ErwG 9` der `DelVO (EU) 2025/645`
    & `DelVO (EU) 2025/671` sowie `ErwG 12` & `Art. 5` der `DVO (EU) 2025/655`):
    * **`DVO (EU) 2025/655`** (Datenformat, Häufigkeit `≤ 24 h` / `≤ 1 min`, Qualität):
      veröffentlicht am `3. 4. 2025`, Inkrafttreten nach `Art. 5 Satz 1` am **`23. 4. 2025`**,
      ordnet in `Art. 5 Satz 2` i. V. m. `ErwG 12` („Anwendung … auf den 14. April 2025
      verschoben“) Geltung ab **`14. 4. 2025`** an → **9-tägiges Rückwirkungsfenster
      `14. 4.–22. 4. 2025`**.
    * **`DelVO (EU) 2025/645` (API) & `DelVO (EU) 2025/671` (erweiterte Datenarten Art. 20 Abs. 2)**:
      veröffentlicht am `18. 6. 2025`, Inkrafttreten nach `Art. 2 Satz 1` am **`8. 7. 2025`**,
      ordnen in `Art. 2 Satz 2` i. V. m. `ErwG 9` (Verweis auf Gleichlauf mit `Art. 20 Abs. 2` AFIR
      trotz `Art. 20 Abs. 8` AFIR „angemessene Übergangsfristen“) Geltung ab **`14. 4. 2025`** an →
      **85-tägiges Rückwirkungsfenster `14. 4.–7. 7. 2025`** (65 Tage vor Veröffentlichung!).
    * Beide Lesarten stehen im Spannungsverhältnis zur EuGH-Rechtsprechung zur ausnahmsweisen
      echten Rückwirkung (Zweck erfordert sie und berechtigtes Vertrauen gewahrt). -/
inductive LesartArt20RueckwirkungDelVO where
  /-- Wörtliche Anwendung von `Art. 2` (`DelVO 2025/645 & 2025/671`) und `Art. 5` (`DVO 2025/655`):
      jeweils ab `14. 4. 2025`. -/
  | wortlautArt2Ab14April2025
  /-- Rechtsstaatliche Lesart im Lichte von `Art. 20 Abs. 8` AFIR und Rückwirkungsverbot:
      `DVO 2025/655` gilt erst ab ihrem Inkrafttreten (`23. 4. 2025`, schützt `14. 4.–22. 4. 2025`),
      `DelVO 2025/645 & 2025/671` gelten erst ab ihrem Inkrafttreten (`8. 7. 2025`, schützt
      `14. 4.–7. 7. 2025`). -/
  | rechtsstaatlichAbJeweiligemInkrafttreten
deriving DecidableEq, Repr

/-- Sachverhalt zur Datenbereitstellung nach `Art. 20 Abs. 1–4`, `DelVO 2025/645 & 2025/671` und
    `DVO (EU) 2025/655`. -/
structure DatenBereitstellungSachverhaltArt20 where
  datum : DatumZahl
  idroCodeVorhanden : Bool
  statischeUndDynamischeDatenKostenfrei : Bool
  erweiterteDatenartenDelVO671Vollstaendig : Bool
  apiFreiUndUneingeschraenktUebermittelt : Bool
  apiErfuelltDelVO645Anforderungen : Option Bool
  statischAktualisierungStunden : Option Nat  -- ≤ 24 h nach DVO 2025/655 Art. 2 Buchst. a
  dynamischAktualisierungSekunden : Option Nat -- ≤ 60 s (1 min) nach DVO 2025/655 Art. 2 Buchst. b
  datexIIFormatKonform : Bool                  -- verbindlich ab 14. 4. 2026 nach DVO 2025/655 Art. 1 Abs. 1 Buchst. b
deriving DecidableEq, Repr

def datenBereitstellungInfoLe (a b : DatenBereitstellungSachverhaltArt20) : Prop :=
  a.datum = b.datum ∧ a.idroCodeVorhanden = b.idroCodeVorhanden ∧
  a.statischeUndDynamischeDatenKostenfrei = b.statischeUndDynamischeDatenKostenfrei ∧
  a.erweiterteDatenartenDelVO671Vollstaendig = b.erweiterteDatenartenDelVO671Vollstaendig ∧
  a.apiFreiUndUneingeschraenktUebermittelt = b.apiFreiUndUneingeschraenktUebermittelt ∧
  optionBoolInfoLe a.apiErfuelltDelVO645Anforderungen b.apiErfuelltDelVO645Anforderungen ∧
  optionInfoLe a.statischAktualisierungStunden b.statischAktualisierungStunden ∧
  optionInfoLe a.dynamischAktualisierungSekunden b.dynamischAktualisierungSekunden ∧
  a.datexIIFormatKonform = b.datexIIFormatKonform

/-- Wirksamkeitsdatum der `DVO (EU) 2025/655` (Aktualisierungshäufigkeiten `≤ 24 h` / `≤ 60 s`)
    unter gewählter Lesart (`14. 4. 2025` Wortlaut vs. `23. 4. 2025` Inkrafttreten). -/
def wirksamkeitsDatumDvo2025_655 : LesartArt20RueckwirkungDelVO → DatumZahl
  | .wortlautArt2Ab14April2025 => stichtag14April2025
  | .rechtsstaatlichAbJeweiligemInkrafttreten => stichtagInkrafttretenDvo2025_655

/-- Wirksamkeitsdatum der delegierten Verordnungen `2025/645` und `2025/671` unter gewählter Lesart
    (`14. 4. 2025` Wortlaut vs. `8. 7. 2025` Inkrafttreten). -/
def wirksamkeitsDatumDelVO645_671 : LesartArt20RueckwirkungDelVO → DatumZahl
  | .wortlautArt2Ab14April2025 => stichtag14April2025
  | .rechtsstaatlichAbJeweiligemInkrafttreten => stichtagInkrafttretenDelVO2025_645_671

/-- **Art. 20 Abs. 1–3 + DelVO 2025/645 + DelVO 2025/671 + DVO 2025/655:**
    Prüft die Konformität eines CPO / Zapfstellenbetreibers bei Datenbereitstellung, API,
    Aktualisierungsfristen (`≤ 24 h` statisch, `≤ 60 s` dynamisch nach `DVO 2025/655` ab
    `wirksamkeitsDatumDvo2025_655`) und DATEX II (`ab 14. 4. 2026`). -/
def datenBereitstellungKonformArt20 (l : LesartArt20RueckwirkungDelVO)
    (s : DatenBereitstellungSachverhaltArt20) : Ergebnis :=
  if s.datum < stichtag14April2025 then .ja
  else
    let basis :=
      boolZuErgebnis
        (s.idroCodeVorhanden ∧ s.statischeUndDynamischeDatenKostenfrei ∧
         s.apiFreiUndUneingeschraenktUebermittelt)
    let delvoStichtag := wirksamkeitsDatumDelVO645_671 l
    let delvoOk :=
      if s.datum ≥ delvoStichtag then
        ergebnisUnd (boolZuErgebnis s.erweiterteDatenartenDelVO671Vollstaendig)
          (optionBoolZuErgebnis s.apiErfuelltDelVO645Anforderungen)
      else .ja
    let dvoStichtag := wirksamkeitsDatumDvo2025_655 l
    let haeufigkeitOk :=
      if s.datum ≥ dvoStichtag then
        ergebnisUnd (optionNatLe s.statischAktualisierungStunden 24)
          (optionNatLe s.dynamischAktualisierungSekunden 60)
      else .ja
    let datexOk :=
      if s.datum ≥ stichtagDatexII2026 then boolZuErgebnis s.datexIIFormatKonform else .ja
    ergebnisUnd basis (ergebnisUnd delvoOk (ergebnisUnd haeufigkeitOk datexOk))

theorem datenBereitstellungKonformArt20_monoton (l : LesartArt20RueckwirkungDelVO)
    {a b : DatenBereitstellungSachverhaltArt20} (h : datenBereitstellungInfoLe a b) :
    ergebnisInfoLe (datenBereitstellungKonformArt20 l a) (datenBereitstellungKonformArt20 l b) := by
  rcases h with ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩
  unfold datenBereitstellungKonformArt20
  rw [h1, h2, h3, h4, h5, h9]
  split
  · exact ergebnisInfoLe_refl _
  · apply ergebnisUnd_monoton (ergebnisInfoLe_refl _)
    apply ergebnisUnd_monoton
    · split
      · exact ergebnisUnd_monoton (ergebnisInfoLe_refl _) (optionBoolZuErgebnis_monoton h6)
      · exact ergebnisInfoLe_refl _
    · apply ergebnisUnd_monoton
      · split
        · exact ergebnisUnd_monoton (optionNatLe_monoton h7) (optionNatLe_monoton h8)
        · exact ergebnisInfoLe_refl _
      · exact ergebnisInfoLe_refl _

/-! ## Art. 14–18: Nationale Strategierahmen, Berichterstattung und fehlende Sanktionsnorm -/

/-- Pflichttermine im Strategierahmen- und Berichtszyklus (`Art. 14–18`). -/
inductive StrategieUndBerichtsPflicht where
  | leitlinienKommissionArt16          -- 14. 10. 2024
  | entwurfStrategierahmenArt14Abs1    -- 31. 12. 2024
  | napZugangMitgliedstaatenArt20Abs4  -- 31. 12. 2024 (vor Betreiberpflicht!)
  | ersterFlottenberichtArt18Abs1      -- 31. 3. 2025
  | endgueltigerStrategierahmenArt14Abs11 -- 31. 12. 2025
  | kommissionsBewertungArt17Abs1      -- 31. 12. 2026
  | ersterFortschrittsberichtArt15Abs1 -- 31. 12. 2027 (danach alle 2 Jahre)
deriving DecidableEq, Repr

def fristStrategieUndBericht : StrategieUndBerichtsPflicht → DatumZahl
  | .leitlinienKommissionArt16 => stichtag14Oktober2024
  | .entwurfStrategierahmenArt14Abs1 => stichtagEnde2024
  | .napZugangMitgliedstaatenArt20Abs4 => stichtagEnde2024
  | .ersterFlottenberichtArt18Abs1 => stichtagErsterFlottenbericht
  | .endgueltigerStrategierahmenArt14Abs11 => stichtagEnde2025
  | .kommissionsBewertungArt17Abs1 => stichtagEnde2026
  | .ersterFortschrittsberichtArt15Abs1 => stichtagEnde2027

/-- **Durchsetzungs- und Sanktionsarchitektur der AFIR (`Art. 5 Abs. 6`, `Art. 18 Abs. 2`):**
    Die AFIR enthält **keine** eigenständige unionsrechtliche Sanktions- oder Bußgeldvorschrift
    gegen private Ladepunktbetreiber oder Mobilitätsdienstleister; gegen Mitgliedstaaten verweist
    `Art. 18 Abs. 2` auf das Vertragsverletzungsverfahren nach `Art. 258 AEUV`, während die
    Durchsetzung gegenüber privaten Betreibern nationalem Recht oder flankierendem Verbraucherrecht
    (insbesondere `UGP-RL`, `Art. 5 Abs. 6` Satz 2) überlassen bleibt. -/
inductive AfirDurchsetzungsPfad where
  | art258AeuvGegenMitgliedstaat    -- Art. 18 Abs. 2 (insb. Verfehlung Art. 3 Abs. 1)
  | nationaleMarktueberwachungArt5Abs6 -- Marktüberwachung CPO/MSP nach nationalem Recht
  | keinUnionsrechtlicherBussgeldrahmen -- kein direkter AFIR-Sanktionsartikel
deriving DecidableEq, Repr

def durchsetzungsPfadAfir (istMitgliedstaat : Bool) : AfirDurchsetzungsPfad :=
  if istMitgliedstaat then .art258AeuvGegenMitgliedstaat
  else .keinUnionsrechtlicherBussgeldrahmen

/-! ## Beidseitige Schwellen-, Frist- und Asymmetrie-Theoreme (Modul 2) -/

/-- **Beidseitige Leistungs- und Nachrüstgrenze `Art. 5 Abs. 1` (`49 999 W` vs. `50 000 W`,
    `13. 4. 2024`, `1. 1. 2027`) inkl. dauerhaftem Bestandsschutz außerhalb TEN-V/Parkplatz:**
    * Ab `13. 4. 2024` neu: `49 999 W` erlaubt dynamischen QR-Code, `50 000 W` verlangt Karte/Kontaktlos.
    * Alt-Schnelllader (`< 13. 4. 2024`, `≥ 50 kW`) entlang TEN-V: am `31. 12. 2026` noch ohne
      Terminal zulässig, ab `1. 1. 2027` nachrüstpflichtig.
    * Alt-Schnelllader (`< 13. 4. 2024`, `≥ 50 kW`) **außerhalb** TEN-V/Parkplatz: selbst am
      `1. 1. 2027` dauerhaft ohne Kartenleser/Kontaktlos zulässig! -/
theorem art5_abs1_grenzen_und_bestandsschutz :
    let neu49kW : AdHocZahlungSachverhaltArt5 :=
      { stichtag := 20240413, errichtungsDatum := 20240413, ladeleistungW := 49999
        istOeffentlichZugaenglich := true, entgeltfrei := false
        entlangTenVOderSichererParkplatz := true
        adHocOhneVertragUndRegistrierungMoeglich := true
        vorhandenesInstrument := .sichererDynamischerQrCode
        sichererZahlungsvorgangNachgewiesen := some true }
    let neu50kW : AdHocZahlungSachverhaltArt5 := { neu49kW with ladeleistungW := 50000 }
    let altTenV2026 : AdHocZahlungSachverhaltArt5 :=
      { neu50kW with stichtag := 20261231, errichtungsDatum := 20240412 }
    let altTenV2027 : AdHocZahlungSachverhaltArt5 := { altTenV2026 with stichtag := 20270101 }
    let altAusserhalbTenV2027 : AdHocZahlungSachverhaltArt5 :=
      { altTenV2027 with entlangTenVOderSichererParkplatz := false }
    adHocZahlungKonformArt5Abs1 neu49kW = .ja ∧
    adHocZahlungKonformArt5Abs1 { neu49kW with sichererZahlungsvorgangNachgewiesen := none } = .offen ∧
    adHocZahlungKonformArt5Abs1 neu50kW = .nein ∧
    adHocZahlungKonformArt5Abs1 { neu50kW with vorhandenesInstrument := .kontaktlosKartenleser } = .ja ∧
    adHocZahlungKonformArt5Abs1 altTenV2026 = .ja ∧
    adHocZahlungKonformArt5Abs1 altTenV2027 = .nein ∧
    adHocZahlungKonformArt5Abs1 altAusserhalbTenV2027 = .ja := by
  decide

/-- **Rollentrennung `Art. 5 Abs. 3` (CPO) vs. `Art. 5 Abs. 5` (MSP):**
    Ein Mobilitätsdienstleister (MSP) ohne grenzüberschreitendes e-Roaming-Entgelt mit angemessenen,
    transparenten und nichtdiskriminierenden Preisen ist nach `Art. 5 Abs. 5` konform (`.ja`),
    ohne am CPO-Differenzierungsmaßstab des `Art. 5 Abs. 3 Satz 3` gemessen zu werden; ein CPO mit
    unverhältnismäßiger Preisdifferenzierung verletzt dagegen `Art. 5 Abs. 3` (`.nein`). -/
theorem art5_abs3_vs_abs5_cpo_msp_massstab :
    let mspFall : PreisDiskriminierungSachverhaltArt5 :=
      { preiseAngemessenUndTransparent := some true
        preiseNichtdiskriminierend := some true
        preisDifferenzierungVorhanden := true
        differenzierungVerhaeltnismaessig := some false
        differenzierungObjektivGerechtfertigt := some false
        istMsp := true
        erhebtGrenzueberschreitendesERoamingEntgelt := false
        erhebtZwangsAboFuerAdHoc := false }
    let cpoFall : PreisDiskriminierungSachverhaltArt5 := { mspFall with istMsp := false }
    preisUndDiskriminierungKonformArt5 mspFall = .ja ∧
    preisUndDiskriminierungKonformArt5 { mspFall with preiseNichtdiskriminierend := none } = .offen ∧
    preisUndDiskriminierungKonformArt5 { mspFall with erhebtGrenzueberschreitendesERoamingEntgelt := true } = .nein ∧
    preisUndDiskriminierungKonformArt5 cpoFall = .nein ∧
    preisUndDiskriminierungKonformArt5
      { cpoFall with differenzierungVerhaeltnismaessig := some true, differenzierungObjektivGerechtfertigt := some true } = .ja := by
  decide

/-- **Bestands-Asymmetrie `Art. 5 Abs. 4 UAbs. 4` (`≥ 50 kW` vs. `< 50 kW` für Alt-Ladepunkte):**
    Ein vor dem `13. 4. 2024` errichteter `≥ 50 kW`-Schnelllader ohne kWh-Preis und ohne
    Stationsanzeige ist nach `Art. 5 Abs. 4 UAbs. 4` konform (`.ja`), während ein gleich alter
    `< 50 kW`-Ladepunkt ohne Stationsanzeige nach `UAbs. 3` unkonform (`.nein`) ist! -/
theorem art5_abs4_bestands_asymmetrie :
    let altSchnell : PreisTransparenzSachverhaltArt5Abs4 :=
      { datum := 20270101, errichtungsDatum := 20240412, ladeleistungW := 150000
        adHocPreisBasiertAufKWh := false, blockiergebuehrProMinuteFallsErhoben := false
        preisAnStationVorSitzungsbeginnAusgewiesen := some false
        unter50kWAlleKomponentenInPflichtReihenfolge := some false }
    let altNormal : PreisTransparenzSachverhaltArt5Abs4 := { altSchnell with ladeleistungW := 22000 }
    let neuSchnell : PreisTransparenzSachverhaltArt5Abs4 := { altSchnell with errichtungsDatum := 20240413 }
    preisTransparenzKonformArt5Abs4 altSchnell = .ja ∧
    preisTransparenzKonformArt5Abs4 altNormal = .nein ∧
    preisTransparenzKonformArt5Abs4 neuSchnell = .nein := by
  decide

/-- **Plug & Charge + ISO 15118-20 Errichtungs- und Instandsetzungsschwelle (`31. 12. 2026` vs.
    `1. 1. 2027`, `Anhang II Nr. 2.1.2`) und Opt-out (`Art. 5 Abs. 2`):**
    Ein bereits am `31. 12. 2026` errichteter Ladepunkt unterliegt am `1. 1. 2027` noch nicht der
    ISO-15118-20-Pflicht (`.ja`), während ein ab `1. 1. 2027` errichteter oder instand gesetzter
    Ladepunkt ohne ISO 15118-20 unkonform ist (`.nein`). -/
theorem art5_abs2_plug_and_charge_grenze :
    let bestand2026 : PlugAndChargeSachverhalt :=
      { datum := 20270101, errichtungsOderInstandsetzungsDatum := 20261231
        bietetAutomatischeAuthentifizierung := true
        optOutZuAdHocOderAnderemVertragMoeglich := true
        optOutDeutlichAngezeigt := some true
        unterstuetztIso15118_2 := true, unterstuetztIso15118_20 := false }
    let neu2027 : PlugAndChargeSachverhalt :=
      { bestand2026 with errichtungsOderInstandsetzungsDatum := 20270101 }
    plugAndChargeKonformArt5Abs2 { bestand2026 with datum := 20261231 } = .ja ∧
    plugAndChargeKonformArt5Abs2 bestand2026 = .ja ∧
    plugAndChargeKonformArt5Abs2 neu2027 = .nein ∧
    plugAndChargeKonformArt5Abs2 { neu2027 with unterstuetztIso15118_20 := true } = .ja ∧
    plugAndChargeKonformArt5Abs2 { bestand2026 with optOutZuAdHocOderAnderemVertragMoeglich := false } = .nein ∧
    plugAndChargeKonformArt5Abs2 { bestand2026 with optOutDeutlichAngezeigt := none } = .offen := by
  decide

/-- **Stichtagslücke `13. April 2024` in `Art. 7 Abs. 1 UAbs. 3` und `Art. 5 Abs. 8`:**
    * Eine exakt am `13. April 2024` errichtete Wasserstoffzapfstelle fällt nach strengem Wortlaut
      weder unter „nach dem 13. April 2024“ noch unter „vor dem 13. April 2024“ (`.offen`).
    * Ein exakt am `13. April 2024` errichteter Ladepunkt ist nach strengem Wortlaut von
      `Art. 5 Abs. 8` ohne Instandsetzung (`.nieInstandGesetzt`) oder bei Instandsetzung am
      `14. Oktober 2024` (`.instandGesetztAm 20241014`) **nicht** zur intelligenten Ladefähigkeit
      verpflichtet (`.nein` vs. `.ja` unter systematischer Lesart; bei unbekanntem Status `.offen`,
      erst ab Instandsetzung am `15. Oktober 2024` `.ja`)! -/
theorem stichtag_luecke_13_april_2024 :
    h2TerminalFristStatus .wortlautStrengNach13April 20240413 = .stichtagLuecke13Apr ∧
    h2TerminalFristStatus .systematischAb13AprilInklusiv 20240413 = .abErrichtung ∧
    h2AdHocZahlungKonformArt7Abs1 .wortlautStrengNach13April 20250101 20240413 .keines = .offen ∧
    h2AdHocZahlungKonformArt7Abs1 .systematischAb13AprilInklusiv 20250101 20240413 .keines = .nein ∧
    h2AdHocZahlungKonformArt7Abs1 .systematischAb13AprilInklusiv 20250101 20240414
      .sichererDynamischerQrCode = .nein ∧
    intelligentesLadenPflichtigArt5Abs8 .wortlautStrengNach13April 20240413 .nieInstandGesetzt = .nein ∧
    intelligentesLadenPflichtigArt5Abs8 .wortlautStrengNach13April 20240413 (.instandGesetztAm 20241014) = .nein ∧
    intelligentesLadenPflichtigArt5Abs8 .wortlautStrengNach13April 20240413 (.instandGesetztAm 20241015) = .ja ∧
    intelligentesLadenPflichtigArt5Abs8 .wortlautStrengNach13April 20240413 .unbekannt = .offen ∧
    intelligentesLadenPflichtigArt5Abs8 .systematischAb13AprilInklusiv 20240413 .nieInstandGesetzt = .ja ∧
    intelligentesLadenPflichtigArt5Abs8 .systematischAb13AprilInklusiv 20240413 (.instandGesetztAm 20241014) = .ja := by
  decide

/-- **Eigentümer-Lücke `Art. 5 Abs. 11`:** Zahlungsterminals (`Abs. 1`) und Preisanzeige (`Abs. 4`)
    fehlen im Katalog des `Art. 5 Abs. 11` („Absätzen 2, 7, 8 und 10“). -/
theorem art5_abs11_eigentuemer_luecke :
    eigentuemerMitwirkungspflichtigArt5Abs11 .wortlautNurAbs2_7_8_10 .zahlungsTerminalAbs1 = false ∧
    eigentuemerMitwirkungspflichtigArt5Abs11 .analogArt7Abs1UAbs4InklAbs1 .zahlungsTerminalAbs1 = true ∧
    eigentuemerMitwirkungspflichtigArt5Abs11 .wortlautNurAbs2_7_8_10 .preisAnzeigeAbs4 = false ∧
    eigentuemerMitwirkungspflichtigArt5Abs11 .wortlautNurAbs2_7_8_10 .festesDcKabelAbs10 = true := by
  decide

/-- **Rückwirkungs-Divergenz `DVO (EU) 2025/655` (`14. 4.–22. 4. 2025` vs. Inkrafttreten `23. 4. 2025`)
    und `DelVO (EU) 2025/645 & 2025/671` (`14. 4.–7. 7. 2025` vs. Inkrafttreten `8. 7. 2025`)
    sowie DATEX II (`14. 4. 2026`):**
    * Am `15. April 2025` (im 9-tägigen Rückwirkungsfenster der `DVO 2025/655`) verletzt eine
      48-Stunden-Aktualisierung nach Wortlaut (`Art. 5 Satz 2`) die DVO (`.nein`), während sie
      unter der rechtsstaatlichen Lesart bis `22. 4. 2025` noch konform (`.ja`) und erst ab
      `23. 4. 2025` unkonform (`.nein`) ist!
    * Am `1. Mai 2025` (nach Inkrafttreten der DVO 2025/655, aber vor Veröffentlichung der DelVO
      2025/645 & 2025/671 am `18. 6. 2025`!) verletzt ein Betreiber ohne die neuen
      DelVO-2025/671-Datenarten nach dem Wortlaut (`Art. 2`) bereits die Verordnung (`.nein`),
      während er unter der rechtsstaatlichen Lesart bis `7. 7. 2025` noch konform ist (`.ja`)! -/
theorem art20_rueckwirkung_und_dvo655_grenzen :
    let fall15April2025_48h : DatenBereitstellungSachverhaltArt20 :=
      { datum := 20250415, idroCodeVorhanden := true
        statischeUndDynamischeDatenKostenfrei := true
        erweiterteDatenartenDelVO671Vollstaendig := true
        apiFreiUndUneingeschraenktUebermittelt := true
        apiErfuelltDelVO645Anforderungen := some true
        statischAktualisierungStunden := some 48
        dynamischAktualisierungSekunden := some 60
        datexIIFormatKonform := false }
    let fallMai2025 : DatenBereitstellungSachverhaltArt20 :=
      { datum := 20250501, idroCodeVorhanden := true
        statischeUndDynamischeDatenKostenfrei := true
        erweiterteDatenartenDelVO671Vollstaendig := false
        apiFreiUndUneingeschraenktUebermittelt := true
        apiErfuelltDelVO645Anforderungen := some true
        statischAktualisierungStunden := some 24
        dynamischAktualisierungSekunden := some 60
        datexIIFormatKonform := false }
    let fallDatex2026 : DatenBereitstellungSachverhaltArt20 :=
      { fallMai2025 with datum := 20260414, erweiterteDatenartenDelVO671Vollstaendig := true }
    datenBereitstellungKonformArt20 .wortlautArt2Ab14April2025 fall15April2025_48h = .nein ∧
    datenBereitstellungKonformArt20 .rechtsstaatlichAbJeweiligemInkrafttreten fall15April2025_48h = .ja ∧
    datenBereitstellungKonformArt20 .rechtsstaatlichAbJeweiligemInkrafttreten
      { fall15April2025_48h with datum := 20250422 } = .ja ∧
    datenBereitstellungKonformArt20 .rechtsstaatlichAbJeweiligemInkrafttreten
      { fall15April2025_48h with datum := 20250423 } = .nein ∧
    datenBereitstellungKonformArt20 .wortlautArt2Ab14April2025 fallMai2025 = .nein ∧
    datenBereitstellungKonformArt20 .rechtsstaatlichAbJeweiligemInkrafttreten fallMai2025 = .ja ∧
    datenBereitstellungKonformArt20 .rechtsstaatlichAbJeweiligemInkrafttreten
      { fallMai2025 with datum := 20250707 } = .ja ∧
    datenBereitstellungKonformArt20 .rechtsstaatlichAbJeweiligemInkrafttreten
      { fallMai2025 with datum := 20250708 } = .nein ∧
    datenBereitstellungKonformArt20 .wortlautArt2Ab14April2025
      { fallDatex2026 with datum := 20260413 } = .ja ∧
    datenBereitstellungKonformArt20 .wortlautArt2Ab14April2025 fallDatex2026 = .nein ∧
    datenBereitstellungKonformArt20 .wortlautArt2Ab14April2025
      { fallDatex2026 with datexIIFormatKonform := true, dynamischAktualisierungSekunden := some 61 } = .nein ∧
    datenBereitstellungKonformArt20 .wortlautArt2Ab14April2025
      { fallDatex2026 with datexIIFormatKonform := true, statischAktualisierungStunden := some 25 } = .nein := by
  decide

/-- **Stichtags-Inversion `Art. 20 Abs. 4` vs. `Art. 20 Abs. 1–2`:** Die NAP-Zugangspflicht der
    Mitgliedstaaten (`31. 12. 2024`) tritt zeitlich strikt **vor** der Datenbereitstellungspflicht
    der Betreiber und der IDRO-Codevergabe (`14. 4. 2025`) ein! -/
theorem art20_abs4_vor_art20_abs2_inversion :
    fristStrategieUndBericht .napZugangMitgliedstaatenArt20Abs4 < stichtag14April2025 := by
  decide

end EuLawLean.AFIR
