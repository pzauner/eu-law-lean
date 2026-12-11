import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Offenes Internet und Netzneutralität (VO (EU) 2015/2120): Geltungsbereich, Begriffsbestimmungen, Endnutzerrechte, Verkehrsmanagement, Zero-Rating-Rechtsprechung und Spezialdienste (Art. 1–3)

Rechtsakt: Verordnung (EU) 2015/2120 des Europäischen Parlaments und des Rates vom 25. November 2015
über Maßnahmen zum Zugang zum offenen Internet und zu Endkundenentgelten für regulierte
intra-EU-Kommunikation sowie zur Änderung der Richtlinie 2002/22/EG und der Verordnung (EU)
Nr. 531/2012.

Fassung: Konsolidierte Fassung vom 15. 5. 2024 (`02015R2120-20240515`, Stand `003.001`,
einschließlich der Änderungen durch RL (EU) 2018/1972 [EECC], VO (EU) 2018/1971 [GEREK-VO, Einfügung
Art. 5a] und VO (EU) 2024/1309 [Gigabit-Infrastrukturverordnung / GIA, Verlängerung und Ausbau von
Art. 5a sowie Art. 10 Abs. 5]); ergänzend Amtsblatt-Erstfassung ABl. L 310 vom 26. 11. 2015, S. 1
(`32015R2120`) für die Erwägungsgründe 1–35 sowie VO (EU) 2024/1309 (`32024R1309`) und
Durchführungsverordnung (EU) 2025/2592 (`32025R2592`).

Quellen-, Berichtigungs- und Sprachprüfung (CELLAR-Abgleich):
* Keine deutschen Berichtigungen zu `32015R2120`: Die drei im CELLAR verzeichneten Berichtigungen
  `32015R2120R(01)` (3. 2. 2016: FRA/ITA/POL), `32015R2120R(02)` (17. 10. 2025: POL) und
  `32015R2120R(03)` (3. 9. 2026: NLD) betreffen nicht die deutsche Sprachfassung; auch
  `32024R1309R(01)` (ABl. L 2024/90315 vom 24. 5. 2024) berichtigt ausschließlich Art. 18 Abs. 1 GIA
  und berührt Art. 17 GIA (Änderung der VO (EU) 2015/2120) nicht.
* **Fortgeltende Verweise auf aufgehobene Vorgängerakte:**
  - Art. 2 Einl. verweist im konsolidierten Wortlaut weiterhin auf Art. 2 der zum `21. 12. 2020`
    aufgehobenen Rahmenrichtlinie **2002/21/EG** (Umleitung über **Art. 125 RL (EU) 2018/1972**
    [EECC]), während die später angefügten Nr. 4 und Nr. 5 bereits unmittelbar auf RL (EU) 2018/1972
    verweisen.
  - Art. 3 Abs. 4 verweist im konsolidierten Wortlaut weiterhin auf die zum `25. 5. 2018` aufgehobene
    **RL 95/46/EG** (Umleitung über **Art. 94 Abs. 2 DSGVO**).
* **Sprachvergleich DE vs. EN/FR in Art. 3 Abs. 3 UAbs. 3 Buchst. c:** Die deutsche Fassung
  formuliert alternativ („eine drohende Netzüberlastung zu verhindern **oder** die Auswirkungen einer
  außergewöhnlichen oder vorübergehenden Netzüberlastung abzumildern“), während EN („prevent
  impending network congestion **and** mitigate the effects of exceptional or temporary network
  congestion“) und FR („prévenir une congestion imminente du réseau **et** atténuer les effets d’une
  congestion exceptionnelle ou temporaire du réseau“) kopulativ verknüpfen (ErwG 15 nennt hingegen
  auch im Englischen/Französischen alternativ „prevent or mitigate“). Beide Lesarten werden über
  `LesartArt3Abs3cSprache` abgebildet.

Modelliert:
* **Art. 1–2 (Geltungsbereich und Begriffsbestimmungen):**
  - Abgrenzung von `Anbieter öffentlicher elektronischer Kommunikation` (Art. 2 Nr. 1) und
    `Internetzugangsdienst` (Art. 2 Nr. 2, ErwG 4: technologieneutral, öffentlich zugänglich,
    Verbindung zu praktisch allen Abschlusspunkten des Internets);
  - Abgrenzung `Endnutzer` (Verbraucher **und** Geschäftskunden, geschützt durch Art. 3 sowie Art. 4
    Abs. 1 Buchst. a–d und Abs. 2) vs. `Verbraucher` (allein geschützt durch Art. 4 Abs. 1 Buchst. e,
    Art. 4 Abs. 4 und Art. 5a);
  - Abgrenzung zwischen `regulierte intra-EU-Kommunikation` (Art. 2 Nr. 3: setzt ganz oder teilweise
    nutzungsabhängige Abrechnung voraus — reine Pauschaltarife/Bundles fallen heraus!) und
    `Intra-EU-Kommunikation` (Art. 2 Nr. 7, eingefügt durch GIA VO (EU) 2024/1309: erfasst sämtliche
    nummerngebundene interpersonelle Verbraucherkommunikation in einen anderen Mitgliedstaat ohne
    Nutzungsabhängigkeits-Kriterium) sowie `inländische Kommunikation` (Art. 2 Nr. 6) und
    nummernunabhängigen Diensten (OTT, Art. 2 Nr. 5).
* **Art. 3 Abs. 1 (Endnutzerrechte und Endgerätefreiheit):**
  - Recht auf Abruf/Verbreitung von Informationen und Inhalten, Nutzung/Bereitstellung von
    Anwendungen und Diensten sowie freie Wahl des Endgeräts (Routerfreiheit, ErwG 5), unabhängig vom
    Standort, Ursprung oder Bestimmungsort, unbeschadet unionsrechtskonformer Vorschriften zur
    Rechtmäßigkeit von Inhalten, Anwendungen oder Diensten (UAbs. 2, ErwG 6).
* **Art. 3 Abs. 2 (Vereinbarungen und Geschäftspraxis):**
  - Verbot der Einschränkung von Endnutzerrechten aus Abs. 1 durch gewerbliche/technische
    Vereinbarungen (Preis, Datenvolumina, Geschwindigkeit) oder Geschäftspraktiken (mit
    Marktpositions- und Tragweitenprüfung nach ErwG 7).
* **Art. 3 Abs. 3 (Gleichbehandlungsgebot, angemessenes Verkehrsmanagement und Ausnahmen a–c):**
  - Grundsatz gleicher, diskriminierungs-, beschränkungs- und störungsfreier Verkehrsbehandlung
    (UAbs. 1);
  - Vier kumulative Kriterien angemessenen Verkehrsmanagements (UAbs. 2: transparent,
    nichtdiskriminierend, verhältnismäßig; keine kommerziellen Erwägungen, sondern objektiv
    unterschiedliche technische QoS-Anforderungen; keine Überwachung konkreter Inhalte [DPI-Verbot,
    ErwG 10]; nicht länger als erforderlich);
  - Verbot weitergehender Maßnahmen (Blockieren, Verlangsamen, Verändern, Einschränken, Stören,
    Verschlechtern, Diskriminieren; Ausnahme für nichtdiskriminierende inhaltswahrende
    Datenkomprimierung nach ErwG 11) vorbehaltlich genau drei eng auszulegender Ausnahmen
    (UAbs. 3 Buchst. a: Gesetzgebungsakte/Gerichts- und Behördenverfügungen; Buchst. b: Integrität
    und Sicherheit von Netz, Diensten und Endgeräten; Buchst. c: drohende oder außergewöhnliche bzw.
    vorübergehende Netzüberlastung bei Gleichbehandlung gleichwertiger Verkehrsarten — unter
    Ausschluss struktureller, wiederkehrender und länger dauernder Überlastung nach ErwG 15!).
* **EuGH-Rechtsprechung zum Zero-Rating vs. historische GEREK-Leitlinien (2016–2020):**
  - Verbindliche EuGH-Rechtsprechung: *Telenor Magyarország* (verb. Rs. C-807/18 und C-39/19 vom
    15. 9. 2020), *Vodafone* (Rs. C-854/19 vom 2. 9. 2021 — Roaming-Nulltarif, Rn. 32–34 zu Art. 3
    Abs. 3 VO (EU) 2015/2120), *Vodafone* (Rs. C-5/20 vom 2. 9. 2021 — Tethering) und
    *Telekom Deutschland* (Rs. C-34/20 vom 2. 9. 2021 — Bandbreitendrosselung bei Videostreaming);
  - Nach den Urteilen vom 2. 9. 2021 verstößt **jede** kommerzielle Nulltarif-Option, die
    bestimmte Partneranwendungen oder -dienste nicht auf das Datenvolumen anrechnet, **per se** gegen
    das allgemeine Gleichbehandlungsgebot des **Art. 3 Abs. 3 UAbs. 1** — **unabhängig von
    Art. 3 Abs. 2, unabhängig vom Marktanteil und unabhängig von etwaigen Sekundärbeschränkungen**
    (im Gegensatz zu den früheren GEREK-Leitlinien 2016/2020 auf Grundlage von ErwG 7).
  - Anwendungsneutrale Volumenerleichterungen (z. B. zeitfensterbezogene Nulltarife für *sämtlichen*
    Verkehr ohne Differenzierung nach Inhalten/Anwendungen) bleiben unberührt.
* **Art. 3 Abs. 5 (Spezialdienste / andere Dienste als Internetzugangsdienste):**
  - Fünf kumulative Zulässigkeitsvoraussetzungen (kein Internetzugangsdienst, objektive
    Erforderlichkeit der Optimierung für spezifisches Qualitätsniveau [ErwG 16], ausreichende
    zusätzliche Netzkapazität, kein Ersatz für Internetzugangsdienste, keine Nachteile für
    Verfügbarkeit oder allgemeine Qualität von Internetzugangsdiensten) samt ErwG-17-Differenzierung
    für Mobilfunknetze (unvermeidbare, äußerst geringfügige, kurzzeitige Effekte) und Unternehmens-VPN.

Lesarten:
* `LesartZeroRating`: Gegenüberstellung des verbindlichen **EuGH-2021-Per-se-Verbots** unter
  Art. 3 Abs. 3 (`.eugh2021StrengesPerSeVerbotArt3Abs3`) und der historischen **GEREK-2016/2020-Lesart**
  unter Art. 3 Abs. 2 i. V. m. ErwG 7 (`.gerek2016Bis2020EinzelfallArt3Abs2Erwg7`).
* `LesartArt3Abs3cSprache`: Gegenüberstellung der alternativen **DE-Fassung / ErwG 15** („verhindern
  **oder** … abzumildern“, `.deAlternativOder`) und des strikten **EN/FR-Wortlauts** („prevent …
  **and** mitigate“ / „prévenir … **et** atténuer“, `.enFrKumulativWortlaut`).

Nicht modelliert:
* Technische Detailkriterien der GEREK-Leitlinien zur Messung von Verzögerung, Jitter und
  Paketverlust (Art. 5 Abs. 3) sowie nationales Zivil- und Telekommunikationsvertragsrecht.
* Unbestimmte Rechtsbegriffe („erforderlich“, „verhältnismäßig“, „objektiv unterschiedlich“,
  „wesentlich eingeschränkt“, „ausreichende Netzkapazität“) werden ehrlich als `Option Bool`
  übergeben und liefern bei `none` stets `Ergebnis.offen`.
-/

namespace EuLawLean.OffenesInternet

open EuLawLean

/-- Kalenderdatum als Ganzzahl im Format `YYYYMMDD` (z. B. `20160430` für den 30. April 2016). -/
abbrev DatumZahl := Nat

/-- Verordnung (EU) 2015/2120 (Offenes Internet / Netzneutralität & Intra-EU-Kommunikation). -/
def offenesInternetVO : Rechtsakt where
  celex := "02015R2120-20240515"
  kurz := "Offenes-Internet-VO (VO (EU) 2015/2120)"
  titel := "Verordnung (EU) 2015/2120 des Europäischen Parlaments und des Rates vom 25. November 2015 über Maßnahmen zum Zugang zum offenen Internet und zu Endkundenentgelten für regulierte intra-EU-Kommunikation sowie zur Änderung der Richtlinie 2002/22/EG und der Verordnung (EU) Nr. 531/2012"
  fassung := "Konsolidierte Fassung vom 15. 5. 2024 (003.001, inkl. RL (EU) 2018/1972, VO (EU) 2018/1971 und VO (EU) 2024/1309; keine DE-Berichtigungen; Erwägungsgründe aus 32015R2120 und 32024R1309; DVO (EU) 2025/2592 aus 32025R2592)"

/-! ## Dreiwertige Ergebnis-Verknüpfungen -/

/-- Konjunktion für dreiwertige Prüfergebnisse (`nein` dominiert, dann `offen`, sonst `ja`). -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ | _, .nein => .nein
  | .offen, _ | _, .offen => .offen
  | .ja, .ja => .ja

/-- Disjunktion für dreiwertige Prüfergebnisse (`ja` dominiert, dann `offen`, sonst `nein`). -/
def ergebnisOder : Ergebnis → Ergebnis → Ergebnis
  | .ja, _ | _, .ja => .ja
  | .offen, _ | _, .offen => .offen
  | .nein, .nein => .nein

/-- Negation eines dreiwertigen Prüfergebnisses. -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Konvertiert ein entschiedenes `Bool` in ein bestimmtes `Ergebnis`. -/
def vonBool : Bool → Ergebnis
  | true => .ja
  | false => .nein

/-- Konvertiert ein optionales Tatsachen- oder Wertungsmerkmal ehrlich in ein `Ergebnis`. -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## Wörtliche Zitate (`02015R2120-20240515` und `32015R2120`) -/

def art1_1 : Zitat := zitat "02015R2120-20240515" "Art. 1 Abs. 1"
  "In dieser Verordnung werden gemeinsame Regeln zur Wahrung der gleichberechtigten und nichtdiskriminierenden Behandlung des Verkehrs bei der Bereitstellung von Internetzugangsdiensten und der damit verbundenen Rechte der Endnutzer festgelegt."

def art1_3 : Zitat := zitat "02015R2120-20240515" "Art. 1 Abs. 3"
  "Mit dieser Verordnung werden ferner gemeinsame Regeln festgelegt, um sicherzustellen, dass den Verbrauchern keine überhöhten Preise für die nummerngebundene interpersonelle Kommunikation in Rechnung gestellt werden, die der Verbraucher aus dem Mitgliedstaat seines inländischen Anbieters zu einer Festnetz- oder Mobilfunknummer in einem anderen Mitgliedstaat tätigt."

def art2_einl : Zitat := zitat "02015R2120-20240515" "Art. 2"
  "Für die Zwecke dieser Verordnung gelten die Begriffsbestimmungen des Artikels 2 der Richtlinie 2002/21/EG."

def art2_nr1 : Zitat := zitat "02015R2120-20240515" "Art. 2 Nr. 1"
  "„Anbieter öffentlicher elektronischer Kommunikation“: ein Unternehmen, das öffentliche Kommunikationsnetze oder öffentlich zugängliche elektronische Kommunikationsdienste bereitstellt;"

def art2_nr2 : Zitat := zitat "02015R2120-20240515" "Art. 2 Nr. 2"
  "„Internetzugangsdienst“: ein öffentlich zugänglicher elektronischer Kommunikationsdienst, der unabhängig von der verwendeten Netztechnologie und den verwendeten Endgeräten Zugang zum Internet und somit Verbindungen zu praktisch allen Abschlusspunkten des Internets bietet;"

def art2_nr3 : Zitat := zitat "02015R2120-20240515" "Art. 2 Nr. 3"
  "„Regulierte intra-EU-Kommunikation“: ein nummerngebundener interpersoneller Kommunikationsdienst mit Kommunikation aus dem Mitgliedstaat des inländischen Anbieters des Verbrauchers zu einer Festnetz- oder Mobilfunknummer des nationalen Nummerierungsplans eines anderen Mitgliedstaats, der ganz oder teilweise auf der Grundlage der tatsächlichen Nutzung abgerechnet wird;"

def art2_nr6 : Zitat := zitat "02015R2120-20240515" "Art. 2 Nr. 6"
  "„inländische Kommunikation“: ein nummerngebundener interpersoneller Kommunikationsdienst mit Kommunikation aus dem Mitgliedstaat des inländischen Anbieters des Verbrauchers zu einer Festnetz- oder Mobilfunknummer des nationalen Nummerierungsplans desselben Mitgliedstaats;"

def art2_nr7 : Zitat := zitat "02015R2120-20240515" "Art. 2 Nr. 7"
  "„Intra-EU-Kommunikation“: ein nummerngebundener interpersoneller Kommunikationsdienst mit Kommunikation aus dem Mitgliedstaat des inländischen Anbieters des Verbrauchers zu einer Festnetz- oder Mobilfunknummer des nationalen Nummerierungsplans eines anderen Mitgliedstaats."

def art3_1 : Zitat := zitat "02015R2120-20240515" "Art. 3 Abs. 1"
  "Endnutzer haben das Recht, über ihren Internetzugangsdienst, unabhängig vom Standort des Endnutzers oder des Anbieters und unabhängig von Standort, Ursprung oder Bestimmungsort der Informationen, Inhalte, Anwendungen oder Dienste, Informationen und Inhalte abzurufen und zu verbreiten, Anwendungen und Dienste zu nutzen und bereitzustellen und Endgeräte ihrer Wahl zu nutzen."

def art3_1_uabs2 : Zitat := zitat "02015R2120-20240515" "Art. 3 Abs. 1 UAbs. 2"
  "Dieser Absatz lässt das Unionsrecht und das mit dem Unionsrecht im Einklang stehende nationale Recht in Bezug auf die Rechtmäßigkeit von Inhalten, Anwendungen oder Diensten unberührt."

def art3_2 : Zitat := zitat "02015R2120-20240515" "Art. 3 Abs. 2"
  "Vereinbarungen zwischen Anbietern von Internetzugangsdiensten und Endnutzern über die gewerblichen und technischen Bedingungen und die Merkmale von Internetzugangsdiensten wie Preis, Datenvolumina oder Geschwindigkeit sowie die Geschäftspraxis der Anbieter von Internetzugangsdiensten dürfen die Ausübung der Rechte der Endnutzer gemäß Absatz 1 nicht einschränken."

def art3_3_uabs1 : Zitat := zitat "02015R2120-20240515" "Art. 3 Abs. 3 UAbs. 1"
  "Anbieter von Internetzugangsdiensten behandeln den gesamten Verkehr bei der Erbringung von Internetzugangsdiensten gleich, ohne Diskriminierung, Beschränkung oder Störung, sowie unabhängig von Sender und Empfänger, den abgerufenen oder verbreiteten Inhalten, den genutzten oder bereitgestellten Anwendungen oder Diensten oder den verwendeten Endgeräten."

def art3_3_uabs2 : Zitat := zitat "02015R2120-20240515" "Art. 3 Abs. 3 UAbs. 2"
  "Unterabsatz 1 hindert die Anbieter von Internetzugangsdiensten nicht daran, angemessene Verkehrsmanagementmaßnahmen anzuwenden. Damit derartige Maßnahmen als angemessen gelten, müssen sie transparent, nichtdiskriminierend und verhältnismäßig sein und dürfen nicht auf kommerziellen Erwägungen, sondern auf objektiv unterschiedlichen technischen Anforderungen an die Dienstqualität bestimmter Datenverkehrskategorien beruhen. Mit diesen Maßnahmen darf nicht der konkrete Inhalt überwacht werden, und sie dürfen nicht länger als erforderlich aufrechterhalten werden."

def art3_3_uabs3 : Zitat := zitat "02015R2120-20240515" "Art. 3 Abs. 3 UAbs. 3"
  "Anbieter von Internetzugangsdiensten wenden keine Verkehrsmanagementmaßnahmen an, die über die Maßnahmen gemäß Unterabsatz 2 hinausgehen; insbesondere dürfen sie nicht bestimmte Inhalte, Anwendungen oder Dienste — oder bestimmte Kategorien von diesen — blockieren, verlangsamen, verändern, einschränken, stören, verschlechtern oder diskriminieren, außer soweit und solange es erforderlich ist, um"

def art3_3_uabs3_a : Zitat := zitat "02015R2120-20240515" "Art. 3 Abs. 3 Buchst. a"
  "Gesetzgebungsakten der Union oder mit dem Unionsrecht im Einklang stehenden nationalen Rechtsvorschriften, denen der Internetzugangsanbieter unterliegt, oder mit dem Unionsrecht im Einklang stehenden Maßnahmen zur Umsetzung dieser Gesetzgebungsakte der Union oder dieser nationalen Rechtsvorschriften zu entsprechen, einschließlich Verfügungen von Gerichten oder Behörden, die über die entsprechenden Befugnisse verfügen;"

def art3_3_uabs3_b : Zitat := zitat "02015R2120-20240515" "Art. 3 Abs. 3 Buchst. b"
  "die Integrität und Sicherheit des Netzes, der über dieses Netz erbrachten Dienste und der Endgeräte der Endnutzer zu wahren;"

def art3_3_uabs3_c : Zitat := zitat "02015R2120-20240515" "Art. 3 Abs. 3 Buchst. c"
  "eine drohende Netzüberlastung zu verhindern oder die Auswirkungen einer außergewöhnlichen oder vorübergehenden Netzüberlastung abzumildern, sofern gleichwertige Verkehrsarten gleich behandelt werden."

def art3_4 : Zitat := zitat "02015R2120-20240515" "Art. 3 Abs. 4"
  "Im Zuge etwaiger Verkehrsmanagementmaßnahmen dürfen personenbezogene Daten nur verarbeitet werden, wenn diese Verarbeitung zur Erreichung der in Absatz 3 genannten Ziele erforderlich und verhältnismäßig ist. Die Verarbeitung solcher Daten muss nach Maßgabe der Richtlinie 95/46/EG des Europäischen Parlaments und des Rates ("

def art3_5_uabs1 : Zitat := zitat "02015R2120-20240515" "Art. 3 Abs. 5 UAbs. 1"
  "Den Anbietern öffentlicher elektronischer Kommunikation, einschließlich der Internetzugangsanbieter und der Anbieter von Inhalten, Anwendungen und Diensten, steht es frei, andere Dienste, die keine Internetzugangsdienste sind, anzubieten, die für bestimmte Inhalte, Anwendungen oder Dienste oder eine Kombination derselben optimiert sind, wenn die Optimierung erforderlich ist, um den Anforderungen der Inhalte, Anwendungen oder Dienste an ein bestimmtes Qualitätsniveau zu genügen."

def art3_5_uabs2 : Zitat := zitat "02015R2120-20240515" "Art. 3 Abs. 5 UAbs. 2"
  "Die Anbieter öffentlicher elektronischer Kommunikation einschließlich der Internetzugangsanbieter dürfen diese anderen Dienste nur dann anbieten oder ermöglichen, wenn die Netzkapazität ausreicht, um sie zusätzlich zu den bereitgestellten Internetzugangsdiensten zu erbringen. Diese anderen Dienste dürfen nicht als Ersatz für Internetzugangsdienste nutzbar sein oder angeboten werden und dürfen nicht zu Nachteilen bei der Verfügbarkeit oder der allgemeinen Qualität der Internetzugangsdienste für Endnutzer führen."

def erwg5_endgeraete : Zitat := zitat "32015R2120" "ErwG 5"
  "Die Internetzugangsanbieter sollten über die von den Herstellern oder Händlern der Endgeräte im Einklang mit dem Unionsrecht angewandten Beschränkungen hinaus keine weiteren Beschränkungen auf die Nutzung von Endgeräten, die die Verbindung zum Netz herstellen, anwenden."

def erwg7_marktposition : Zitat := zitat "32015R2120" "ErwG 7"
  "Daher sollte bei der Bewertung von Vereinbarungen und Geschäftsgepflogenheiten unter anderem der jeweiligen Marktposition der betreffenden Internetzugangsanbieter und Anbieter von Inhalten, Anwendungen und Diensten Rechnung getragen werden."

def erwg11_komprimierung : Zitat := zitat "32015R2120" "ErwG 11"
  "Regeln gegen die Veränderung von Inhalten, Anwendungen oder Diensten beziehen sich auf eine Veränderung des Inhalts der Kommunikation, sind aber nicht mit einem Verbot nichtdiskriminierender Datenkomprimierungstechniken verbunden, mit denen die Größe einer Datei ohne irgendeine Veränderung des Inhalts reduziert wird."

def erwg15_strukturelleUeberlastung : Zitat := zitat "32015R2120" "ErwG 15"
  "Für wiederkehrende und länger dauernde Fälle von Netzüberlastungen, bei denen es sich weder um außergewöhnliche noch um zeitweilige Überlastungen handelt, sollte nicht auf diese Ausnahmen zurückgegriffen werden können, sondern sie sollten vielmehr im Wege einer Erweiterung der Netzkapazität angegangen werden."

def erwg17_mobilnetzAusnahme : Zitat := zitat "32015R2120" "ErwG 17"
  "Für Mobilnetze sollte nicht gelten, dass eine Verschlechterung der allgemeinen Qualität der Internetzugangsdienste für Endnutzer vorliegt, wenn die gebündelten negativen Auswirkungen von anderen Diensten, die keine Internetzugangsdienste sind, unvermeidbar, äußerst geringfügig und nur von kurzer Dauer sind."

/-! ## 1. Geltungsbereich und Begriffsbestimmungen (Art. 1–2) -/

/-- Stichtag der Aufhebung der RL 2002/21/EG und gesetzlichen Umleitung auf RL (EU) 2018/1972 (EECC)
    nach Art. 125 RL (EU) 2018/1972: `21. Dezember 2020`. -/
def stichtagEeccUmleitung : DatumZahl := 20201221

/-- Kategorie des Endnutzers (entscheidend für die Abgrenzung zwischen Art. 3 / Art. 4 Abs. 1 a–d, 2
    [alle Endnutzer] und Art. 4 Abs. 1 e, Art. 4 Abs. 4, Art. 5a [nur Verbraucher]). -/
inductive EndnutzerKategorie where
  | verbraucher
  | geschaeftskunde
deriving DecidableEq, Repr

/-- Maßgebliche Verweisungsbasis der Begriffsbestimmungen des Art. 2 Einl. am `datum`. -/
inductive BegriffsVerweisBasisArt2 where
  /-- Bis 20. 12. 2020: unmittelbar Art. 2 RL 2002/21/EG (Rahmenrichtlinie). -/
  | rahmenrichtlinie2002_21
  /-- Ab 21. 12. 2020: Art. 2 RL (EU) 2018/1972 (EECC) über gesetzliche Umleitungsnorm Art. 125 EECC. -/
  | eecc2018_1972UeberArt125
deriving DecidableEq, Repr

/-- Art. 2 Einl. i. V. m. Art. 125 RL (EU) 2018/1972: Bestimmt das geltende Begriffsregime. -/
def begriffsBasisArt2 (datum : DatumZahl) : BegriffsVerweisBasisArt2 :=
  if datum < stichtagEeccUmleitung then
    .rahmenrichtlinie2002_21
  else
    .eecc2018_1972UeberArt125

/-- Maßgeblicher Netztyp für die asymmetrischen Geschwindigkeitsangaben nach Art. 4 Abs. 1
    Buchst. d VO (EU) 2015/2120 i. V. m. GEREK-Leitlinien BoR (22) 81, Rn. 141a–b.
    * `.festnetz`: drahtgebundener Festnetzanschluss **oder** stationärer Festfunkanschluss
      (z. B. 5G Fixed Wireless Access an einem festen Standort mit dediziertem Endgerät und
      reservierter Kapazität; GEREK Rn. 141a): verlangt **4** Download- und Upload-Werte
      (minimal, normalerweise verfügbar, maximal, beworben).
    * `.mobilfunknetz`: tatsächlich mobiler Zugangsdienst (GEREK Rn. 141b): verlangt nur **2**
      Download- und Upload-Werte (geschätzt maximal, beworben). -/
inductive NetzTypArt4 where
  /-- Festnetz i. S. d. Art. 4 Abs. 1 Buchst. d (einschließlich stationärem 5G-Festfunk / FWA
      nach GEREK BoR (22) 81, Rn. 141a): **4** Download- und Upload-Werte (minimal, normalerweise
      verfügbar, maximal, beworben). -/
  | festnetz
  /-- Mobilfunknetz i. S. d. Art. 4 Abs. 1 Buchst. d (tatsächlich mobiler Zugangsdienst nach
      GEREK BoR (22) 81, Rn. 141b): nur **2** Download- und Upload-Werte (geschätzt maximal,
      beworben). -/
  | mobilfunknetz
deriving DecidableEq, Repr

/-- Merkmale eines Dienstes zur Prüfung, ob ein `Internetzugangsdienst` i. S. d. Art. 2 Nr. 2
    vorliegt, einschließlich der für Art. 4 Abs. 1 Buchst. d maßgeblichen Netztypeinordnung.
    * `netztechnologieFestnetz` beschreibt ausschließlich die physische Übertragungstechnologie
      (drahtgebunden vs. Mobilfunk/4G/5G/Satellit) und ist nach Art. 2 Nr. 2 strikt
      technologieneutral (für `istInternetzugangsdienstArt2Nr2` unerheblich).
    * `netztypArt4` bildet davon unabhängig die regulierungsrechtliche Einordnung für Art. 4
      Abs. 1 Buchst. d nach GEREK BoR (22) 81, Rn. 141a–b ab: Ein stationärer 5G-Festfunkanschluss
      (FWA) an einem festen Standort mit dediziertem Endgerät und reservierter Kapazität hat
      `netztechnologieFestnetz = false` (Funktechnologie), unterliegt aber gleichwohl den
      Festnetzanforderungen (`netztypArt4 = .festnetz`). -/
structure InternetzugangsdienstMerkmale where
  oeffentlichZugaenglich : Bool
  elektronischerKommunikationsdienst : Bool
  verbindungPraktischAlleAbschlusspunkte : Bool
  /-- Physische Übertragungstechnologie (drahtgebundenes Festnetz vs. 4G/5G/Satellit); für die
      Qualifikation nach Art. 2 Nr. 2 strikt technologieneutral. -/
  netztechnologieFestnetz : Bool
  /-- Regulierungsrechtliche Einordnung für Art. 4 Abs. 1 Buchst. d nach GEREK BoR (22) 81,
      Rn. 141a–b (`.festnetz` für drahtgebundenes Festnetz sowie stationären 5G-Festfunk / FWA;
      `.mobilfunknetz` für tatsächlich mobile Zugangsdienste). -/
  netztypArt4 : NetzTypArt4
deriving DecidableEq, Repr

/-- Art. 2 Nr. 2 i. V. m. ErwG 2 und 4: Liegt ein `Internetzugangsdienst` vor?
    Unabhängig von der verwendeten Netztechnologie und den Endgeräten. -/
def istInternetzugangsdienstArt2Nr2 (m : InternetzugangsdienstMerkmale) : Bool :=
  m.oeffentlichZugaenglich &&
  m.elektronischerKommunikationsdienst &&
  m.verbindungPraktischAlleAbschlusspunkte

/-- Merkmale einer Kommunikationsverbindung zur Prüfung der Art. 2 Nr. 3, 6 und 7. -/
structure KommunikationsVerbindungArt2 where
  endnutzer : EndnutzerKategorie
  nummerngebunden : Bool
  ursprungImMitgliedstaatInlaendischerAnbieter : Mitgliedstaat
  zielMitgliedstaat : Mitgliedstaat
  /-- Festnetz- oder Mobilfunknummer des nationalen Nummerierungsplans des Zielmitgliedstaats. -/
  zielImNationalenNummerierungsplan : Bool
  /-- Art. 2 Nr. 3: Wird der Dienst ganz oder teilweise auf Grundlage der tatsächlichen Nutzung
      abgerechnet? (Reine Pauschaltarife / Bundles ohne nutzungsabhängige Abrechnung = `false`!) -/
  ganzOderTeilweiseNutzungsbasiert : Bool
deriving DecidableEq, Repr

/-- Art. 2 Nr. 6 (eingefügt durch VO (EU) 2024/1309): Liegt `inländische Kommunikation` vor? -/
def istInlaendischeKommunikationArt2Nr6 (k : KommunikationsVerbindungArt2) : Bool :=
  k.endnutzer == .verbraucher &&
  k.nummerngebunden &&
  k.zielImNationalenNummerierungsplan &&
  k.zielMitgliedstaat == k.ursprungImMitgliedstaatInlaendischerAnbieter

/-- Art. 2 Nr. 7 (eingefügt durch VO (EU) 2024/1309): Liegt `Intra-EU-Kommunikation` (weit,
    unabhängig von nutzungsabhängiger Abrechnung, maßgeblich ab Art. 5a Abs. 7–8) vor? -/
def istIntraEuKommunikationArt2Nr7 (k : KommunikationsVerbindungArt2) : Bool :=
  k.endnutzer == .verbraucher &&
  k.nummerngebunden &&
  k.zielImNationalenNummerierungsplan &&
  k.zielMitgliedstaat != k.ursprungImMitgliedstaatInlaendischerAnbieter

/-- Art. 2 Nr. 3 (eingefügt durch VO (EU) 2018/1971): Liegt `regulierte intra-EU-Kommunikation`
    (eng, maßgeblich für die Preisobergrenzen des Art. 5a Abs. 1) vor?
    Erfordert zusätzlich `ganzOderTeilweiseNutzungsbasiert = true`! -/
def istRegulierteIntraEuKommunikationArt2Nr3 (k : KommunikationsVerbindungArt2) : Bool :=
  istIntraEuKommunikationArt2Nr7 k && k.ganzOderTeilweiseNutzungsbasiert

/-! ## 2. Endnutzerrechte und Vereinbarungen / Geschäftspraxis (Art. 3 Abs. 1–2) -/

/-- Art. 3 Abs. 1: Art der vom Endnutzer über seinen Internetzugangsdienst ausgeübten Handlung. -/
inductive EndnutzerHandlungArt3Abs1 where
  | abrufOderVerbreitungInhalte
  | nutzungOderBereitstellungAnwendungenDienste
  | nutzungEndgeraetEigenerWahl
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des Endnutzerrechts nach Art. 3 Abs. 1 (inkl. Routerfreiheit ErwG 5
    und Einordnung des Geräts am Netzabschlusspunkt / NTP gemäß Art. 3 Abs. 1 & KOM-Bericht
    COM(2023) 233 / `52023DC0233`). -/
structure EndnutzerRechtLageArt3Abs1 where
  dienst : InternetzugangsdienstMerkmale
  handlung : EndnutzerHandlungArt3Abs1
  /-- Art. 3 Abs. 1 UAbs. 2: Stehen der Inhalt, die Anwendung oder der Dienst im Einklang mit dem
      Unionsrecht und dem unionsrechtskonformen nationalen Recht? -/
  inhaltOderDienstRechtmaessig : Option Bool
  /-- Art. 3 Abs. 1, ErwG 5 & KOM-Bericht `COM(2023) 233` (`52023DC0233`): Ist das betroffene Gerät
      nach der nationalen Festlegung des Netzabschlusspunkts (NTP) als Endgerät des Endnutzers
      eingeordnet (`some true` = Endgerät hinter dem NTP; `some false` = Bestandteil des
      öffentlichen Netzes vor dem NTP; `none` = NTP-Abgrenzung ungeklärt)? -/
  geraetAlsEndgeraetAmNetzabschlusspunkt : Option Bool
  /-- ErwG 5: Beschränkt der Internetzugangsanbieter die Endgerätenutzung über unionsrechtskonforme
      Hersteller- oder Händlerbeschränkungen hinaus (z. B. Routerzwang)? -/
  anbieterBeschraenktEndgeraetZusaetzlich : Bool
deriving DecidableEq, Repr

/-- Art. 3 Abs. 1 i. V. m. ErwG 5–6: Ist die Handlung des Endnutzers geschützt (bzw. ein
    Routerzwang unzulässig)?
    Bei der Endgerätewahl setzt Art. 3 Abs. 1 voraus, dass das Gerät am Netzabschlusspunkt (NTP)
    als Endgerät eingeordnet ist (`COM(2023) 233`). -/
def endnutzerRechtGeschuetztArt3Abs1 (l : EndnutzerRechtLageArt3Abs1) : Ergebnis :=
  if !istInternetzugangsdienstArt2Nr2 l.dienst then
    .offen
  else
    match l.handlung with
    | .nutzungEndgeraetEigenerWahl =>
      vonOption l.geraetAlsEndgeraetAmNetzabschlusspunkt
    | .abrufOderVerbreitungInhalte | .nutzungOderBereitstellungAnwendungenDienste =>
      vonOption l.inhaltOderDienstRechtmaessig

/-- Art. 3 Abs. 1 i. V. m. ErwG 5 & `COM(2023) 233` (`52023DC0233`): Ist eine vom
    Internetzugangsanbieter auferlegte zusätzliche Gerätebeschränkung (z. B. Routerzwang) zulässig?
    * Nur wenn das Gerät am Netzabschlusspunkt (NTP) als Endgerät eingeordnet ist (`some true`),
      verbietet Art. 3 Abs. 1 zusätzliche Anbieterbeschränkungen (`.nein`).
    * Bei ungeklärter NTP-Einordnung (`none`) oder wenn das Gerät nach nationaler NTP-Festlegung
      zum öffentlichen Netz gehört (`some false`), greift die Endgerätefreiheit des Art. 3 Abs. 1
      nicht (`.offen`). -/
def routerZwangZulaessigArt3Abs1 (l : EndnutzerRechtLageArt3Abs1) : Ergebnis :=
  if !istInternetzugangsdienstArt2Nr2 l.dienst then
    .offen
  else
    match l.geraetAlsEndgeraetAmNetzabschlusspunkt with
    | some true =>
      if l.anbieterBeschraenktEndgeraetZusaetzlich then .nein else .ja
    | some false | none =>
      .offen

/-- Sachverhalt zur Prüfung einer Vereinbarung oder Geschäftspraxis nach Art. 3 Abs. 2 i. V. m. ErwG 7. -/
structure GeschaeftspraxisLageArt3Abs2 where
  dienst : InternetzugangsdienstMerkmale
  /-- Begrenzt die Vereinbarung (z. B. Datenvolumen, Geschwindigkeit, Preis) oder Geschäftspraxis die
      Ausübung der Endnutzerrechte aus Art. 3 Abs. 1? -/
  schraenktEndnutzerRechteArt3Abs1Ein : Option Bool
  /-- ErwG 7: Führt die Vereinbarung oder Geschäftspraxis unter Berücksichtigung der Marktposition
      und Tragweite zu einer wesentlichen Einschränkung der Auswahlmöglichkeit bzw. Aushöhlung des
      Rechts im Kern? -/
  wesentlicheAuswahlEinschraenkungNachMarktposition : Option Bool
deriving DecidableEq, Repr

/-- Art. 3 Abs. 2 i. V. m. ErwG 7: Ist eine Vereinbarung über gewerbliche/technische Bedingungen oder
    eine Geschäftspraxis des Internetzugangsanbieters zulässig? -/
def vereinbarungOderPraxisZulaessigArt3Abs2 (g : GeschaeftspraxisLageArt3Abs2) : Ergebnis :=
  if !istInternetzugangsdienstArt2Nr2 g.dienst then
    .offen
  else
    match g.schraenktEndnutzerRechteArt3Abs1Ein with
    | some true => .nein
    | some false =>
      match g.wesentlicheAuswahlEinschraenkungNachMarktposition with
      | some true => .nein
      | some false => .ja
      | none => .offen
    | none =>
      match g.wesentlicheAuswahlEinschraenkungNachMarktposition with
      | some true => .nein
      | _ => .offen

/-! ## 3. Gleichbehandlung, Verkehrsmanagement und Ausnahmen (Art. 3 Abs. 3) -/

/-- Lesart zur Sprachfassungsabweichung in Art. 3 Abs. 3 UAbs. 3 Buchst. c:
    DE „verhindern **oder** … abzumildern“ (und ErwG 15 in allen Sprachen) vs. EN „prevent … **and**
    mitigate“ / FR „prévenir … **et** atténuer“. -/
inductive LesartArt3Abs3cSprache where
  /-- **DE-Wortlaut und ErwG 15 (herrschende Auslegung):** Prävention drohender Überlastung *oder*
      Abmilderung außergewöhnlicher/vorübergehender Überlastung genügen jeweils alternativ. -/
  | deAlternativOder
  /-- **Strenger isolierter EN/FR-Wortlaut („and“ / „et“):** Verlangt kumulatives Vorliegen von
      Prävention drohender Überlastung *und* Abmilderung außergewöhnlicher/vorübergehender
      Überlastung. -/
  | enFrKumulativWortlaut
deriving DecidableEq, Repr

/-- Art einer Netzüberlastung im Sinne des Art. 3 Abs. 3 UAbs. 3 Buchst. c und ErwG 15. -/
inductive UeberlastungsArtArt3Abs3c where
  /-- Drohende, sich abzeichnende Netzüberlastung (Prävention). -/
  | drohend
  /-- Außergewöhnliche, unvorhersehbare und unvermeidbare Netzüberlastung (ErwG 15: z. B. Kabelbruch,
      Notfall). -/
  | aussergewoehnlich
  /-- Vorübergehende / zeitweilige Netzüberlastung kurzer Dauer (ErwG 15). -/
  | voruebergehend
  /-- Gleichzeitig drohende und außergewöhnliche/vorübergehende Überlastung. -/
  | drohendUndAussergewoehnlichOderVoruebergehend
  /-- Wiederkehrende und länger dauernde strukturelle Netzüberlastung: **nach ErwG 15 nicht von
      Buchst. c gedeckt**, sondern durch Netzausbau zu lösen! -/
  | strukturellWiederkehrendLaengerDauernd
deriving DecidableEq, Repr

/-- Rechtfertigungsgrund für eine über angemessenes Verkehrsmanagement hinausgehende Maßnahme
    nach Art. 3 Abs. 3 UAbs. 3 Buchst. a–c. -/
inductive AusnahmeGrundArt3Abs3Uabs3 where
  /-- Kein Ausnahmegrund. -/
  | keine
  /-- Buchst. a: Unionsgesetzgebungsakt, unionsrechtskonformes nationales Recht oder
      Gerichts- oder Behördenverfügung einer entsprechend befugten Stelle. -/
  | rechtsbefolgung_a
      (rechtsgrundlageUnionsrechtskonform : Option Bool)
      (anbieterUnterliegtOderVerfuegungBefugt : Option Bool)
  /-- Buchst. b: Wahrung der Integrität und Sicherheit des Netzes, der darüber erbrachten Dienste
      und der Endgeräte der Endnutzer (ErwG 14: z. B. Cyberangriffe, Schadsoftware). -/
  | netzintegritaetSicherheit_b
      (gefahrFuerIntegritaetOderSicherheit : Option Bool)
  /-- Buchst. c: Verhinderung drohender oder Abmilderung außergewöhnlicher/vorübergehender
      Netzüberlastung bei Gleichbehandlung gleichwertiger Verkehrsarten. -/
  | netzueberlastung_c
      (art : UeberlastungsArtArt3Abs3c)
      (gleichwertigeVerkehrsartenGleichBehandelt : Bool)
deriving DecidableEq, Repr

/-- Sachverhalt einer Verkehrsmanagementmaßnahme nach Art. 3 Abs. 3. -/
structure VerkehrsmanagementLageArt3Abs3 where
  dienst : InternetzugangsdienstMerkmale
  /-- Unterscheidet die Maßnahme überhaupt zwischen Verkehr (bei `false` greift UAbs. 1 direkt)? -/
  differenziertVerkehr : Bool
  /-- ErwG 11: Handelt es sich ausschließlich um nichtdiskriminierende, den Inhalt unverändert
      lassende Datenkomprimierung? -/
  nurInhaltswahrendeNichtdiskrKomprimierung : Bool
  -- Kriterien des Art. 3 Abs. 3 UAbs. 2 (angemessenes Verkehrsmanagement):
  transparent : Bool
  nichtdiskriminierend : Bool
  verhaeltnismaessig : Option Bool
  aufKommerziellenErwaegungenBeruhend : Bool
  objektivUnterschiedlicheTechnischeQosAnforderungen : Option Bool
  ueberwachtKonkretenInhalt : Bool
  laengerAlsErforderlichAufrechterhalten : Bool
  /-- Greift die Maßnahme über UAbs. 2 hinaus (Blockieren, Verlangsamen, Verändern, Einschränken,
      Stören, Verschlechtern oder Diskriminieren bestimmter Inhalte, Anwendungen, Dienste oder
      Kategorien)? -/
  gehtUeberAngemessenesManagementHinaus : Bool
  /-- Ausnahmegrund nach UAbs. 3 Buchst. a, b oder c. -/
  ausnahmeGrund : AusnahmeGrundArt3Abs3Uabs3
  /-- UAbs. 3 Einl.: Ist die weitergehende Maßnahme „soweit und solange erforderlich“? -/
  soweitUndSolangeErforderlich : Option Bool
deriving DecidableEq, Repr

/-- Art. 3 Abs. 3 UAbs. 2: Handelt es sich um eine **angemessene Verkehrsmanagementmaßnahme**?
    Zwingende Ausschlussgründe: Intransparenz, Diskriminierung, kommerzielle Erwägungen,
    Inhaltsüberwachung (DPI), Aufrechterhaltung länger als erforderlich oder Überschreiten von
    UAbs. 2. -/
def istAngemessenesVerkehrsmanagementArt3Abs3Uabs2 (v : VerkehrsmanagementLageArt3Abs3) : Ergebnis :=
  if v.gehtUeberAngemessenesManagementHinaus ||
     !v.transparent ||
     !v.nichtdiskriminierend ||
     v.aufKommerziellenErwaegungenBeruhend ||
     v.ueberwachtKonkretenInhalt ||
     v.laengerAlsErforderlichAufrechterhalten then
    .nein
  else
    ergebnisUnd (vonOption v.verhaeltnismaessig)
                (vonOption v.objektivUnterschiedlicheTechnischeQosAnforderungen)

/-- Art. 3 Abs. 3 UAbs. 3 Buchst. a–c: Greift eine der drei abschließenden Ausnahmen für eine
    weitergehende Verkehrsmanagementmaßnahme? -/
def ausnahmeArt3Abs3Uabs3Greift
    (lesartC : LesartArt3Abs3cSprache)
    (v : VerkehrsmanagementLageArt3Abs3) : Ergebnis :=
  if v.laengerAlsErforderlichAufrechterhalten then
    .nein
  else
    let grund : Ergebnis :=
      match v.ausnahmeGrund with
      | .keine => .nein
      | .rechtsbefolgung_a konform befugt =>
        ergebnisUnd (vonOption konform) (vonOption befugt)
      | .netzintegritaetSicherheit_b gefahr =>
        vonOption gefahr
      | .netzueberlastung_c art gleich =>
        if !gleich then
          .nein
        else
          match art with
          | .strukturellWiederkehrendLaengerDauernd => .nein
          | .drohendUndAussergewoehnlichOderVoruebergehend => .ja
          | .drohend | .aussergewoehnlich | .voruebergehend =>
            match lesartC with
            | .deAlternativOder => .ja
            | .enFrKumulativWortlaut => .nein
    ergebnisUnd grund (vonOption v.soweitUndSolangeErforderlich)

/-- Art. 3 Abs. 3 UAbs. 1–3: Gesamtprüfung der Zulässigkeit einer Verkehrsmanagementmaßnahme.
    Wichtig (Art. 3 Abs. 3 UAbs. 2 Satz 3 & UAbs. 3): Die Überwachung konkreter Inhalte (DPI) ist
    **auch bei gleichmäßiger Behandlung sämtlichen Verkehrs** (`differenziertVerkehr = false`)
    unzulässig, sofern kein enger Ausnahmegrund nach UAbs. 3 Buchst. a–c greift! -/
def verkehrsmanagementZulaessigArt3Abs3
    (lesartC : LesartArt3Abs3cSprache)
    (v : VerkehrsmanagementLageArt3Abs3) : Ergebnis :=
  if !istInternetzugangsdienstArt2Nr2 v.dienst then
    .offen
  else if v.ueberwachtKonkretenInhalt || v.gehtUeberAngemessenesManagementHinaus then
    -- Überwachung konkreter Inhalte (auch gleichmäßig über allen Verkehr!) und jede über UAbs. 2
    -- hinausgehende Maßnahme ist nur im Rahmen der drei abschließenden Ausnahmen (UAbs. 3 a–c) zulässig.
    ausnahmeArt3Abs3Uabs3Greift lesartC v
  else if !v.differenziertVerkehr || v.nurInhaltswahrendeNichtdiskrKomprimierung then
    .ja
  else
    istAngemessenesVerkehrsmanagementArt3Abs3Uabs2 v

/-! ## 4. EuGH-Zero-Rating-Rechtsprechung (C-807/18, C-39/19, C-854/19, C-5/20, C-34/20) vs. GEREK 2016–2020 -/

/-- Auslegungslesart zu kommerziellen Nulltarif-Optionen („Zero-Rating“) unter Art. 3 Abs. 2 und 3:
    * `.eugh2021StrengesPerSeVerbotArt3Abs3`: Verbindliche Rechtsprechung des EuGH seit dem
      2. September 2021 (*Vodafone* C-854/19 [Roaming, Rn. 32–34], *Vodafone* C-5/20 [Tethering],
      *Telekom Deutschland* C-34/20 [Videodrosselung]):
      Jede Nulltarif-Option, die auf kommerziellen Erwägungen beruhend bestimmte Partneranwendungen
      oder -dienste nicht auf das Datenvolumen anrechnet, verstößt **per se** gegen das allgemeine
      Gleichbehandlungsgebot des **Art. 3 Abs. 3 UAbs. 1** — **unabhängig von Art. 3 Abs. 2,
      unabhängig vom Marktanteil und unabhängig von etwaigen Zusatzbeschränkungen**.
    * `.gerek2016Bis2020EinzelfallArt3Abs2Erwg7`: Historische Lesart der GEREK-Leitlinien 2016/2020
      vor dem 2. September 2021: Reines Zero-Rating ohne Blockierung/Drosselung nach
      Volumenverbrauch wurde am Maßstab des Art. 3 Abs. 2 i. V. m. ErwG 7 (Marktposition und
      Tragweite) einzelfallbezogen geprüft. -/
inductive LesartZeroRating where
  | eugh2021StrengesPerSeVerbotArt3Abs3
  | gerek2016Bis2020EinzelfallArt3Abs2Erwg7
deriving DecidableEq, Repr

/-- Konfiguration einer Nulltarif-Option („Zero-Rating“) zur Prüfung nach Art. 3 Abs. 2 und 3. -/
structure ZeroRatingTarifKonfiguration where
  dienst : InternetzugangsdienstMerkmale
  /-- Werden bestimmte Partneranwendungen, -inhalte oder -dienste auf kommerzieller Grundlage nicht
      auf das im Tarif enthaltene Datenvolumen angerechnet (anwendungsspezifisches Zero-Rating)?
      Bei `false` handelt es sich um eine anwendungsneutrale Volumenerleichterung (z. B.
      zeitabhängige „Happy Hour“ für sämtlichen Verkehr). -/
  partnerAnwendungenVomDatenvolumenAusgenommen : Bool
  /-- *Telenor Magyarország* (verb. Rs. C-807/18 & C-39/19): Wird nach Erschöpfung des
      Inklusivvolumens der übrige Verkehr blockiert oder gedrosselt, während Partnerdienste weiter
      unbeschränkt laufen? -/
  drosselungOderBlockierungNachVolumenverbrauch : Bool
  /-- *Vodafone* (Rs. C-5/20): Beschränkung der Nulltarif-Option bei Nutzung über Tethering
      (Endgerätefreiheit / Ungleichbehandlung nach Endgerät). -/
  tetheringBeschraenkung : Bool
  /-- *Vodafone* (Rs. C-854/19, Rn. 32–34 zu Art. 3 Abs. 3 VO (EU) 2015/2120): Ausschluss der
      Nulltarif-Option bzw. Anrechnung auf das Datenvolumen beim EU-Roaming. -/
  roamingAnrechnungOderSperre : Bool
  /-- *Telekom Deutschland* (Rs. C-34/20, „StreamOn“): Bandbreitenbegrenzung für Videostreaming
      innerhalb der Nulltarif-Option. -/
  videoBandbreitenDrosselung : Bool
  /-- ErwG 7 / GEREK 2016–2020: Führt die Tarifoption angesichts der Marktposition und Tragweite zu
      einer wesentlichen Einschränkung der Auswahlmöglichkeiten der Endnutzer? -/
  marktanteilUndTragweiteWesentlich : Option Bool
deriving DecidableEq, Repr

/-- Art. 3 Abs. 2–3 i. V. m. EuGH-Rechtsprechung (C-807/18, C-39/19, C-854/19, C-5/20, C-34/20):
    Prüft die Zulässigkeit einer Zero-Rating-Option unter beiden Lesarten. -/
def zeroRatingZulaessig (lesart : LesartZeroRating) (z : ZeroRatingTarifKonfiguration) : Ergebnis :=
  if !istInternetzugangsdienstArt2Nr2 z.dienst then
    .offen
  else if !z.partnerAnwendungenVomDatenvolumenAusgenommen then
    -- Anwendungsneutrale Volumenerleichterung (z. B. für allen Verkehr nachts): nur unzulässig,
    -- wenn dennoch technische Sekundärdiskriminierungen vorliegen.
    if z.drosselungOderBlockierungNachVolumenverbrauch ||
       z.tetheringBeschraenkung ||
       z.roamingAnrechnungOderSperre ||
       z.videoBandbreitenDrosselung then
      .nein
    else
      .ja
  else
    match lesart with
    | .eugh2021StrengesPerSeVerbotArt3Abs3 =>
      -- EuGH 2. 9. 2021 (C-854/19, C-5/20, C-34/20): Verstoß gegen Art. 3 Abs. 3 UAbs. 1 per se,
      -- unabhängig von Art. 3 Abs. 2, Marktanteil oder Sekundärbeschränkungen!
      .nein
    | .gerek2016Bis2020EinzelfallArt3Abs2Erwg7 =>
      -- Historische GEREK-2016/2020-Lesart: Technische Diskriminierungen (Telenor-Blockierung,
      -- Videodrosselung, Tethering-/Roaming-Beschränkung) verstoßen gegen Art. 3 Abs. 3; reines
      -- Zero-Rating ohne technische Differenzierung hing an Marktposition/Tragweite nach ErwG 7.
      if z.drosselungOderBlockierungNachVolumenverbrauch ||
         z.tetheringBeschraenkung ||
         z.roamingAnrechnungOderSperre ||
         z.videoBandbreitenDrosselung then
        .nein
      else
        ergebnisNicht (vonOption z.marktanteilUndTragweiteWesentlich)

/-! ## 5. Spezialdienste / andere Dienste als Internetzugangsdienste (Art. 3 Abs. 5) -/

/-- Sachverhalt eines Spezialdienstes nach Art. 3 Abs. 5 i. V. m. ErwG 16–17. -/
structure SpezialdienstLageArt3Abs5 where
  /-- Handelt es sich um einen anderen Dienst als einen Internetzugangsdienst (z. B. VoLTE, IPTV,
      Telemedizin, M2M)? -/
  andererDienstAlsInternetzugang : Bool
  /-- Art. 3 Abs. 5 UAbs. 1 & ErwG 16: Ist die Optimierung objektiv erforderlich, um den
      Anforderungen der Inhalte, Anwendungen oder Dienste an ein bestimmtes Qualitätsniveau zu
      genügen? -/
  optimierungObjektivErforderlichFuerQualitaetsniveau : Option Bool
  /-- Art. 3 Abs. 5 UAbs. 2 Satz 1: Reicht die Netzkapazität aus, um den Spezialdienst zusätzlich
      zu den bereitgestellten Internetzugangsdiensten zu erbringen? -/
  netzkapazitaetAusreichend : Option Bool
  /-- Art. 3 Abs. 5 UAbs. 2 Satz 2 Alt. 1: Ist der Spezialdienst als Ersatz für
      Internetzugangsdienste nutzbar oder wird er als solcher angeboten? -/
  alsErsatzFuerInternetzugangNutzbarOderAngeboten : Bool
  /-- Art. 3 Abs. 5 UAbs. 2 Satz 2 Alt. 2 (erster Teil): Führt der Spezialdienst zu Nachteilen bei
      der **Verfügbarkeit** der Internetzugangsdienste für Endnutzer?
      (Wichtig: ErwG 17 gilt ausschließlich für die Bewertung der *allgemeinen Qualität* und
      rechtfertigt **keinen** Verfügbarkeitsnachteil!) -/
  nachteilFuerVerfuegbarkeitInternetzugang : Option Bool
  /-- Art. 3 Abs. 5 UAbs. 2 Satz 2 Alt. 2 (zweiter Teil): Führt der Spezialdienst zu Nachteilen bei
      der **allgemeinen Qualität** der Internetzugangsdienste für Endnutzer? -/
  nachteilFuerAllgemeineQualitaetInternetzugang : Option Bool
  /-- ErwG 17 Satz 6: Liegt ein Mobilfunknetz vor, in dem die gebündelten negativen Auswirkungen auf
      die **allgemeine Qualität** unvermeidbar, äußerst geringfügig und nur von kurzer Dauer sind?
      Übergeht weder einen Verfügbarkeitsnachteil noch eine offene Nachteilsprüfung (`none`)! -/
  mobilnetzUnvermeidbarGeringfuegigKurzzeitig : Bool
deriving DecidableEq, Repr

/-- Art. 3 Abs. 5 i. V. m. ErwG 16–17: Ist das Anbieten oder Ermöglichen dieses Spezialdienstes
    zulässig?
    * Verfügbarkeitsnachteile und Nachteile für die allgemeine Qualität werden getrennt geprüft.
    * ErwG 17 greift ausschließlich für festgestellte, unvermeidbare, äußerst geringfügige und nur
      kurzzeitige Effekte auf die **allgemeine Qualität** in Mobilfunknetzen — niemals bei einem
      Verfügbarkeitsnachteil oder bei ungeklärter (`none`) Nachteilsprüfung! -/
def spezialdienstZulaessigArt3Abs5 (s : SpezialdienstLageArt3Abs5) : Ergebnis :=
  if !s.andererDienstAlsInternetzugang || s.alsErsatzFuerInternetzugangNutzbarOderAngeboten then
    .nein
  else
    let verfuegbarkeitOk : Ergebnis :=
      ergebnisNicht (vonOption s.nachteilFuerVerfuegbarkeitInternetzugang)
    let qualitaetOk : Ergebnis :=
      match s.nachteilFuerAllgemeineQualitaetInternetzugang with
      | some false => .ja
      | some true => if s.mobilnetzUnvermeidbarGeringfuegigKurzzeitig then .ja else .nein
      | none => .offen
    ergebnisUnd (vonOption s.optimierungObjektivErforderlichFuerQualitaetsniveau)
      (ergebnisUnd (vonOption s.netzkapazitaetAusreichend)
        (ergebnisUnd verfuegbarkeitOk qualitaetOk))

/-! ## 6. Musterfälle und Theoreme (Beispiele, Grenzfälle und Struktursätze) -/

/-- Muster-Internetzugangsdienst (öffentlich zugänglich, tatsächlich mobiler Zugangsdienst). -/
def musterInternetzugang : InternetzugangsdienstMerkmale where
  oeffentlichZugaenglich := true
  elektronischerKommunikationsdienst := true
  verbindungPraktischAlleAbschlusspunkte := true
  netztechnologieFestnetz := false
  netztypArt4 := .mobilfunknetz

/-- Muster-5G-Festfunkanschluss (Fixed Wireless Access / FWA an einem festen Standort mit
    dediziertem Endgerät und reservierter Kapazität): physisch Funktechnologie
    (`netztechnologieFestnetz = false`), nach GEREK BoR (22) 81, Rn. 141a für Art. 4 Abs. 1
    Buchst. d aber als Festnetz (`netztypArt4 = .festnetz`) einzuordnen. -/
def musterStationaer5gFwa : InternetzugangsdienstMerkmale where
  oeffentlichZugaenglich := true
  elektronischerKommunikationsdienst := true
  verbindungPraktischAlleAbschlusspunkte := true
  netztechnologieFestnetz := false
  netztypArt4 := .festnetz

/-- Geschlossenes Firmen-Intranet ohne Verbindung zu praktisch allen Abschlusspunkten des Internets. -/
def musterGeschlossenesNetz : InternetzugangsdienstMerkmale where
  oeffentlichZugaenglich := false
  elektronischerKommunikationsdienst := true
  verbindungPraktischAlleAbschlusspunkte := false
  netztechnologieFestnetz := true
  netztypArt4 := .festnetz

theorem internetzugang_positiv :
    istInternetzugangsdienstArt2Nr2 musterInternetzugang = true := rfl

theorem stationaer_5g_fwa_ist_internetzugang :
    istInternetzugangsdienstArt2Nr2 musterStationaer5gFwa = true := rfl

theorem geschlossenes_netz_kein_internetzugang :
    istInternetzugangsdienstArt2Nr2 musterGeschlossenesNetz = false := rfl

/-- Art. 2 Nr. 2 & ErwG 2: Die Qualifikation als Internetzugangsdienst ist strikt
    technologieneutral (Festnetz vs. Mobilfunk spielt keine Rolle). -/
theorem internetzugang_technologieneutral (m : InternetzugangsdienstMerkmale) :
    istInternetzugangsdienstArt2Nr2 { m with netztechnologieFestnetz := true } =
    istInternetzugangsdienstArt2Nr2 { m with netztechnologieFestnetz := false } := rfl

/-- Art. 2 Nr. 2 & ErwG 2: Die Qualifikation als Internetzugangsdienst ist sowohl von der
    physischen Netztechnologie (`netztechnologieFestnetz`) als auch von der regulierungsrechtlichen
    Art.-4-Netztypeinordnung (`netztypArt4`) vollständig unabhängig. -/
theorem internetzugang_technologie_und_netztyp_neutral
    (m : InternetzugangsdienstMerkmale)
    (tech1 tech2 : Bool) (nt1 nt2 : NetzTypArt4) :
    istInternetzugangsdienstArt2Nr2
      { m with netztechnologieFestnetz := tech1, netztypArt4 := nt1 } =
    istInternetzugangsdienstArt2Nr2
      { m with netztechnologieFestnetz := tech2, netztypArt4 := nt2 } := rfl

/-- Art. 2 Einl. i. V. m. Art. 125 EECC: Stichtagsgrenze `20201220` vs. `20201221`. -/
theorem begriffsbasis_vor_eecc :
    begriffsBasisArt2 20201220 = .rahmenrichtlinie2002_21 := rfl

theorem begriffsbasis_ab_eecc :
    begriffsBasisArt2 20201221 = .eecc2018_1972UeberArt125 := rfl

/-- Art. 2 Nr. 3 vs. Nr. 7: Ein reiner Pauschaltarif (Flatrate/Bundle ohne nutzungsabhängige
    Abrechnung) ist `Intra-EU-Kommunikation` nach Nr. 7, aber **keine** `regulierte
    intra-EU-Kommunikation` nach Nr. 3! -/
def musterIntraEuFlatrate : KommunikationsVerbindungArt2 where
  endnutzer := .verbraucher
  nummerngebunden := true
  ursprungImMitgliedstaatInlaendischerAnbieter := .DE
  zielMitgliedstaat := .FR
  zielImNationalenNummerierungsplan := true
  ganzOderTeilweiseNutzungsbasiert := false

theorem art2_flatrate_lücke_nr3_vs_nr7 :
    istIntraEuKommunikationArt2Nr7 musterIntraEuFlatrate = true ∧
    istRegulierteIntraEuKommunikationArt2Nr3 musterIntraEuFlatrate = false := ⟨rfl, rfl⟩

/-- Art. 2 Nr. 3 & Nr. 7: Geschäftskunden sind in beiden Definitionen vollständig ausgeschlossen. -/
theorem art2_intraEu_nur_verbraucher (k : KommunikationsVerbindungArt2)
    (hg : k.endnutzer = .geschaeftskunde) :
    istIntraEuKommunikationArt2Nr7 k = false ∧
    istRegulierteIntraEuKommunikationArt2Nr3 k = false := by
  simp [istIntraEuKommunikationArt2Nr7, istRegulierteIntraEuKommunikationArt2Nr3, hg]

/-- Art. 2 Nr. 6 vs. Nr. 7: Inländische Kommunikation und Intra-EU-Kommunikation schließen einander
    strikterweise aus. -/
theorem art2_inland_und_intraEu_disjunkt (k : KommunikationsVerbindungArt2) :
    !(istInlaendischeKommunikationArt2Nr6 k && istIntraEuKommunikationArt2Nr7 k) := by
  simp only [istInlaendischeKommunikationArt2Nr6, istIntraEuKommunikationArt2Nr7]
  cases hk : (k.zielMitgliedstaat == k.ursprungImMitgliedstaatInlaendischerAnbieter) <;>
    simp [bne, hk]

/-- Art. 3 Abs. 1, ErwG 5 & KOM-Bericht `COM(2023) 233`: Routerzwang durch den
    Internetzugangsanbieter ist unzulässig, sofern das Gerät am Netzabschlusspunkt (NTP) als
    Endgerät eingeordnet ist; bei offener oder verneinter NTP-Einordnung bleibt das Ergebnis
    ehrlich `.offen`. -/
theorem routerzwang_unzulässig :
    routerZwangZulaessigArt3Abs1
      { dienst := musterInternetzugang
        handlung := .nutzungEndgeraetEigenerWahl
        inhaltOderDienstRechtmaessig := some true
        geraetAlsEndgeraetAmNetzabschlusspunkt := some true
        anbieterBeschraenktEndgeraetZusaetzlich := true } = .nein := rfl

theorem routerzwang_ntp_unklar_oder_netzbestandteil_offen :
    routerZwangZulaessigArt3Abs1
      { dienst := musterInternetzugang
        handlung := .nutzungEndgeraetEigenerWahl
        inhaltOderDienstRechtmaessig := some true
        geraetAlsEndgeraetAmNetzabschlusspunkt := none
        anbieterBeschraenktEndgeraetZusaetzlich := true } = .offen ∧
    routerZwangZulaessigArt3Abs1
      { dienst := musterInternetzugang
        handlung := .nutzungEndgeraetEigenerWahl
        inhaltOderDienstRechtmaessig := some true
        geraetAlsEndgeraetAmNetzabschlusspunkt := some false
        anbieterBeschraenktEndgeraetZusaetzlich := true } = .offen :=
  ⟨rfl, rfl⟩

/-- Art. 3 Abs. 3 UAbs. 2: Angemessenes Verkehrsmanagement (transparent, nichtdiskriminierend,
    verhältnismäßig, technisch begründet, ohne DPI und zeitlich begrenzt) ist zulässig. -/
def musterAngemessenesManagement : VerkehrsmanagementLageArt3Abs3 where
  dienst := musterInternetzugang
  differenziertVerkehr := true
  nurInhaltswahrendeNichtdiskrKomprimierung := false
  transparent := true
  nichtdiskriminierend := true
  verhaeltnismaessig := some true
  aufKommerziellenErwaegungenBeruhend := false
  objektivUnterschiedlicheTechnischeQosAnforderungen := some true
  ueberwachtKonkretenInhalt := false
  laengerAlsErforderlichAufrechterhalten := false
  gehtUeberAngemessenesManagementHinaus := false
  ausnahmeGrund := .keine
  soweitUndSolangeErforderlich := none

theorem art3_3_angemessenes_management_zulaessig :
    verkehrsmanagementZulaessigArt3Abs3 .deAlternativOder musterAngemessenesManagement = .ja := rfl

/-- Art. 3 Abs. 3 UAbs. 2: Inhaltsüberwachung (DPI) oder kommerzielle Erwägungen schließen
    angemessenes Verkehrsmanagement zwingend aus. -/
theorem art3_3_dpi_unzulässig (v : VerkehrsmanagementLageArt3Abs3)
    (hd : v.ueberwachtKonkretenInhalt = true) :
    istAngemessenesVerkehrsmanagementArt3Abs3Uabs2 v = .nein := by
  simp [istAngemessenesVerkehrsmanagementArt3Abs3Uabs2, hd]

theorem art3_3_kommerziell_unzulässig (v : VerkehrsmanagementLageArt3Abs3)
    (hk : v.aufKommerziellenErwaegungenBeruhend = true) :
    istAngemessenesVerkehrsmanagementArt3Abs3Uabs2 v = .nein := by
  simp [istAngemessenesVerkehrsmanagementArt3Abs3Uabs2, hk]

/-- Art. 3 Abs. 3 UAbs. 2–3: Auch **gleichmäßige Inhaltsüberwachung** über sämtlichen Verkehr
    (`differenziertVerkehr := false`, `ueberwachtKonkretenInhalt := true`) ohne Ausnahmegrund nach
    UAbs. 3 Buchst. a–c ist strikt unzulässig (`.nein`). -/
theorem art3_3_gleichmaessige_inhaltsueberwachung_ohne_ausnahme_unzulässig
    (lesart : LesartArt3Abs3cSprache) :
    verkehrsmanagementZulaessigArt3Abs3 lesart
      { musterAngemessenesManagement with
        differenziertVerkehr := false
        ueberwachtKonkretenInhalt := true
        gehtUeberAngemessenesManagementHinaus := false
        ausnahmeGrund := .keine
        soweitUndSolangeErforderlich := none } = .nein := by
  cases lesart <;> rfl

/-- Art. 3 Abs. 3 UAbs. 3 Buchst. c i. V. m. ErwG 15: Strukturelle, wiederkehrende und länger
    dauernde Netzüberlastung rechtfertigt **niemals** eine Verkehrsmanagement-Ausnahme — unabhängig
    von der Sprachlesart! -/
theorem art3_3c_strukturelle_ueberlastung_nie_zulaessig
    (lesart : LesartArt3Abs3cSprache)
    (v : VerkehrsmanagementLageArt3Abs3)
    (h1 : istInternetzugangsdienstArt2Nr2 v.dienst = true)
    (h4 : v.gehtUeberAngemessenesManagementHinaus = true)
    (h5 : v.ausnahmeGrund = .netzueberlastung_c .strukturellWiederkehrendLaengerDauernd true) :
    verkehrsmanagementZulaessigArt3Abs3 lesart v = .nein := by
  simp [verkehrsmanagementZulaessigArt3Abs3, ausnahmeArt3Abs3Uabs3Greift,
        ergebnisUnd, h1, h4, h5]

/-- Sprachfassungsabweichung Art. 3 Abs. 3 UAbs. 3 Buchst. c (DE „oder“ vs. EN „and“ / FR „et“):
    Bei bloß drohender Netzüberlastung (ohne bereits eingetretene außergewöhnliche/vorübergehende
    Überlastung) divergieren DE-Lesart/ErwG 15 (`.ja`) und isolierter EN/FR-Wortlaut (`.nein`). -/
def musterDrohendeUeberlastung : VerkehrsmanagementLageArt3Abs3 :=
  { musterAngemessenesManagement with
    gehtUeberAngemessenesManagementHinaus := true
    ausnahmeGrund := .netzueberlastung_c .drohend true
    soweitUndSolangeErforderlich := some true }

theorem art3_3c_sprachabweichung_drohende_ueberlastung :
    verkehrsmanagementZulaessigArt3Abs3 .deAlternativOder musterDrohendeUeberlastung = .ja ∧
    verkehrsmanagementZulaessigArt3Abs3 .enFrKumulativWortlaut musterDrohendeUeberlastung = .nein :=
  ⟨rfl, rfl⟩

/-- **EuGH-Zero-Rating-Kernsatz (C-854/19, C-5/20, C-34/20):** Unter der verbindlichen
    EuGH-Rechtsprechung vom 2. 9. 2021 ist **jede** kommerzielle Nulltarif-Option für ausgewählte
    Partneranwendungen auf einem Internetzugangsdienst nach Art. 3 Abs. 3 UAbs. 1 unzulässig —
    **unabhängig vom Marktanteil (`marktanteilUndTragweiteWesentlich`) und unabhängig davon, ob
    Tethering-, Roaming-, Drosselungs- oder Nachlauf-Beschränkungen vorliegen**. -/
theorem eugh2021_zero_rating_per_se_unzulässig (z : ZeroRatingTarifKonfiguration)
    (hd : istInternetzugangsdienstArt2Nr2 z.dienst = true)
    (hp : z.partnerAnwendungenVomDatenvolumenAusgenommen = true) :
    zeroRatingZulaessig .eugh2021StrengesPerSeVerbotArt3Abs3 z = .nein := by
  simp [zeroRatingZulaessig, hd, hp]

/-- Reines Zero-Rating eines kleinen Nischenanbieters (`marktanteilUndTragweiteWesentlich = some false`,
    keine Tethering-, Roaming- oder Drosselungsbeschränkung): Divergenz zwischen historischer
    GEREK-2016/2020-Lesart (`.ja`) und verbindlicher EuGH-2021-Rechtsprechung (`.nein`). -/
def musterReinesZeroRatingKleinerAnbieter : ZeroRatingTarifKonfiguration where
  dienst := musterInternetzugang
  partnerAnwendungenVomDatenvolumenAusgenommen := true
  drosselungOderBlockierungNachVolumenverbrauch := false
  tetheringBeschraenkung := false
  roamingAnrechnungOderSperre := false
  videoBandbreitenDrosselung := false
  marktanteilUndTragweiteWesentlich := some false

theorem zero_rating_wende_gerek_vs_eugh2021 :
    zeroRatingZulaessig .gerek2016Bis2020EinzelfallArt3Abs2Erwg7 musterReinesZeroRatingKleinerAnbieter = .ja ∧
    zeroRatingZulaessig .eugh2021StrengesPerSeVerbotArt3Abs3 musterReinesZeroRatingKleinerAnbieter = .nein :=
  ⟨rfl, rfl⟩

/-- Konkrete EuGH-Leitentscheidungen: *Telenor* (C-807/18), *Vodafone Roaming* (C-854/19,
    Rn. 32–34 zu Art. 3 Abs. 3 VO (EU) 2015/2120), *Vodafone Tethering* (C-5/20) und
    *Telekom Deutschland StreamOn* (C-34/20) sind nach **beiden** Lesarten unzulässig. -/
theorem eugh_telenor_unzulässig (lesart : LesartZeroRating) :
    zeroRatingZulaessig lesart
      { musterReinesZeroRatingKleinerAnbieter with
        drosselungOderBlockierungNachVolumenverbrauch := true } = .nein := by
  cases lesart <;> rfl

theorem eugh_vodafone_c854_19_roaming_unzulässig (lesart : LesartZeroRating) :
    zeroRatingZulaessig lesart
      { musterReinesZeroRatingKleinerAnbieter with roamingAnrechnungOderSperre := true } = .nein := by
  cases lesart <;> rfl

theorem eugh_vodafone_c5_20_tethering_unzulässig (lesart : LesartZeroRating) :
    zeroRatingZulaessig lesart
      { musterReinesZeroRatingKleinerAnbieter with tetheringBeschraenkung := true } = .nein := by
  cases lesart <;> rfl

theorem eugh_telekom_c34_20_streamon_unzulässig (lesart : LesartZeroRating) :
    zeroRatingZulaessig lesart
      { musterReinesZeroRatingKleinerAnbieter with videoBandbreitenDrosselung := true } = .nein := by
  cases lesart <;> rfl

/-- Anwendungsneutrale Volumenerleichterung (z. B. nächtliche Happy-Hour für *sämtlichen* Verkehr
    ohne Bevorzugung bestimmter Partneranwendungen) ist unter beiden Lesarten zulässig. -/
theorem anwendungsneutrales_zero_rating_zulaessig (lesart : LesartZeroRating) :
    zeroRatingZulaessig lesart
      { musterReinesZeroRatingKleinerAnbieter with
        partnerAnwendungenVomDatenvolumenAusgenommen := false } = .ja := by
  cases lesart <;> rfl

/-- Art. 3 Abs. 5: Zulässiger Spezialdienst (z. B. VoLTE/Telemedizin) vs. unzulässiger
    Ersatzdienst, Verfügbarkeitsnachteil oder Kapazitätsverdrängung. -/
def musterSpezialdienstVoLTE : SpezialdienstLageArt3Abs5 where
  andererDienstAlsInternetzugang := true
  optimierungObjektivErforderlichFuerQualitaetsniveau := some true
  netzkapazitaetAusreichend := some true
  alsErsatzFuerInternetzugangNutzbarOderAngeboten := false
  nachteilFuerVerfuegbarkeitInternetzugang := some false
  nachteilFuerAllgemeineQualitaetInternetzugang := some false
  mobilnetzUnvermeidbarGeringfuegigKurzzeitig := false

theorem art3_5_spezialdienst_zulaessig :
    spezialdienstZulaessigArt3Abs5 musterSpezialdienstVoLTE = .ja := rfl

theorem art3_5_spezialdienst_ersatz_unzulässig :
    spezialdienstZulaessigArt3Abs5
      { musterSpezialdienstVoLTE with alsErsatzFuerInternetzugangNutzbarOderAngeboten := true } =
      .nein := rfl

theorem art3_5_spezialdienst_qualitaetsnachteil_festnetz_unzulässig :
    spezialdienstZulaessigArt3Abs5
      { musterSpezialdienstVoLTE with nachteilFuerAllgemeineQualitaetInternetzugang := some true } =
      .nein := rfl

theorem art3_5_spezialdienst_erwg17_mobilnetz_ausnahme :
    spezialdienstZulaessigArt3Abs5
      { musterSpezialdienstVoLTE with
        nachteilFuerAllgemeineQualitaetInternetzugang := some true
        mobilnetzUnvermeidbarGeringfuegigKurzzeitig := true } = .ja := rfl

/-- Art. 3 Abs. 5 i. V. m. ErwG 17: Der Mobilfunkvorbehalt des ErwG 17 betrifft ausschließlich die
    **allgemeine Qualität** und übergeht weder einen **Verfügbarkeitsnachteil** (`.nein`) noch eine
    **offene Nachteilsprüfung** (`none` → `.offen`)! -/
theorem art3_5_erwg17_uebergeht_weder_verfuegbarkeit_noch_offene_pruefung :
    spezialdienstZulaessigArt3Abs5
      { musterSpezialdienstVoLTE with
        nachteilFuerVerfuegbarkeitInternetzugang := some true
        mobilnetzUnvermeidbarGeringfuegigKurzzeitig := true } = .nein ∧
    spezialdienstZulaessigArt3Abs5
      { musterSpezialdienstVoLTE with
        nachteilFuerVerfuegbarkeitInternetzugang := none
        mobilnetzUnvermeidbarGeringfuegigKurzzeitig := true } = .offen ∧
    spezialdienstZulaessigArt3Abs5
      { musterSpezialdienstVoLTE with
        nachteilFuerAllgemeineQualitaetInternetzugang := none
        mobilnetzUnvermeidbarGeringfuegigKurzzeitig := true } = .offen :=
  ⟨rfl, rfl, rfl⟩

theorem art3_5_spezialdienst_ungeklaerte_kapazitaet_offen :
    spezialdienstZulaessigArt3Abs5
      { musterSpezialdienstVoLTE with netzkapazitaetAusreichend := none } = .offen := rfl

end EuLawLean.OffenesInternet
