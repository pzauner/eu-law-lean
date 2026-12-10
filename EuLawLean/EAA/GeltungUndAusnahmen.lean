import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# European Accessibility Act (EAA): Geltungsbereich, Ausnahmen, unverhältnismäßige Belastung und Übergangsfristen (Art. 1–6, 14, 31–32, 34 sowie Anhänge I, II, III und VI RL (EU) 2019/882)

Rechtsakt: Richtlinie (EU) 2019/882 des Europäischen Parlaments und des Rates vom 17. April 2019
über die Barrierefreiheitsanforderungen für Produkte und Dienstleistungen (Barrierefreiheitsrichtlinie
/ European Accessibility Act — EAA), Amtsblatt der EU L 151 vom 7. 6. 2019, S. 70 (`32019L0882`).

Quellen-, Berichtigungs- und Verweisungshinweise (CELLAR-Prüfung):
* Die Richtlinie (EU) 2019/882 ist in ihren operativen Artikeln und Anhängen unnovelliert.
* Eine konsolidierte Fassung `02019L0882-20190607` existiert auf CELLAR ausschließlich für die
  Sprachfassungen `EST`, `FIN`, `FRA` und `HRV` (infolge der fremdsprachigen Berichtigungen
  `32019L0882R(02)` bis `32019L0882R(05)`), **nicht** jedoch für Deutsch (`DEU`, HTTP 404).
* Die einzige deutsche Berichtigung `32019L0882R(01)` (ABl. L 212 vom 13. 8. 2019, S. 73) betrifft
  ausschließlich Erwägungsgrund 47 Satz 2 („… Diese Grundsätze haben auch für die vorliegende
  Richtlinie ~~(EU) 2016/2102~~ Bedeutung.“ → „… Diese Grundsätze haben auch für die vorliegende
  Richtlinie Bedeutung.“). Alle Zitate dieses Pakets stützen sich daher einheitlich auf den
  amtlichen deutschen Extrakt `sources/extracts/32019L0882.txt`.
* **Französische Berichtigung `32019L0882R(04)` (ABl. L 2026/90897 vom 19. 10. 2026):** Die
  französische Erstfassung enthielt drei inhaltlich erhebliche Sprachfehler, die erst durch R(04)
  berichtigt wurden (die deutsche Fassung war jeweils von Beginn an korrekt):
  1. Auslassung des Seeverkehrs (*par mer*) in **Art. 2 Abs. 2 Buchst. c**, **Art. 3 Nr. 34** und
     **Anhang I Abschnitt IV Buchst. c** (die FR-Erstfassung nannte nur Binnenschifffahrt statt
     See- und Binnenschiffsverkehr; DE: „Schiffsverkehr“);
  2. Bezeichnung der Notruf-112-Pflicht (u. a. **Art. 2 Abs. 3**, **Art. 4 Abs. 8**) als
     *réception* (Entgegennahme) statt *réponse* (Beantwortung; DE: „Beantwortung“);
  3. **Art. 23 Abs. 2** sprach von *formats appropriés* (geeignete Formate) statt *formats
     accessibles* (barrierefreie Formate; DE: „in barrierefreien Formaten“).
* **Statischer Verweis auf die aufgehobene Bahn-VO (EG) Nr. 1371/2007 (Art. 3 Nr. 33 und Art. 5):**
  Art. 3 Nr. 33 („im Sinne von Artikel 2 Absatz 1 der Verordnung (EG) Nr. 1371/2007 mit Ausnahme der
  in Artikel 2 Absatz 2 der genannten Verordnung genannten Dienstleistungen“) sowie Art. 5 verweisen
  im unnovellierten EAA-Text noch statisch auf die mit Wirkung vom 7. Juni 2023 durch Art. 40
  **VO (EU) 2021/782** aufgehobene VO (EG) Nr. 1371/2007. Über Art. 40 Abs. 2 VO (EU) 2021/782
  gelten Bezugnahmen auf die aufgehobene Verordnung als Bezugnahmen auf VO (EU) 2021/782 nach
  Maßgabe der Entsprechungstabelle in Anhang IV — **Anhang IV der VO (EU) 2021/782 ordnet jedoch
  dem alten Art. 2 Abs. 2 VO (EG) Nr. 1371/2007 keine Entsprechung (`—`) zu** (während alt
  Art. 2 Abs. 1 auf neu Art. 2 Abs. 1 verweist). Die Bahn-Brücke in
  `EuLawLean.EAA.MarktueberwachungUndRechtsbehelfe` nutzt VO (EU) 2021/782 über diese Umleitung.

Modelliert:
* **Art. 2 Abs. 1–4, Art. 3 Nr. 23–24, 28–36, 38–44:** Produktkatalog (Abs. 1 Buchst. a–e inkl.
  Universalrechner-Hardware und -Betriebssysteme ohne BIOS/Bootloader/Firmware nach Art. 3 Nr. 38,
  Zahlungsterminals an physischen Verkaufsstellen nach Art. 3 Nr. 29, Selbstbedienungsterminals
  mit Ausnahme fest in Fahrzeugen/Luftfahrzeugen/Schiffen/Schienenfahrzeugen eingebauter Terminals,
  Verbraucherendgeräte für elektronische Kommunikation und audiovisuelle Mediendienste sowie
  E-Book-Lesegeräte), Dienstleistungskatalog (Abs. 2 Buchst. a–f inkl. M2M-Ausnahme bei
  elektronischer Kommunikation und Einschränkung für Stadt-, Vorort- und Regionalverkehrsdienste
  auf Ziff. v — abschließend nur für Eisenbahn, Bus, U-Bahn, Straßenbahn und Trolleybus nach
  Art. 3 Nr. 35–36), Notrufe an 112 (Abs. 3) sowie sämtliche Website- und App-Inhaltsausnahmen
  (Abs. 4 Buchst. a–e inkl. Rückbedingung für Navigationskarten in Buchst. c und dreiwertiger
  Drittinhalte-Prüfung in Buchst. d).
* **Art. 3 Nr. 23–24 & Art. 4 Abs. 1–8 (i. V. m. Anhängen I–III):** Unternehmensgrößenklassen
  (Kleinstunternehmen: `< 10` Beschäftigte und Umsatz `≤ 2 Mio. EUR` oder Bilanzsumme `≤ 2 Mio. EUR`;
  KMU: `< 250` Beschäftigte und Umsatz `≤ 50 Mio. EUR` oder Bilanzsumme `≤ 43 Mio. EUR`, ausdrücklich
  „mit Ausnahme von Kleinstunternehmen“), Zuordnung der verpflichtenden Anhang-I-Abschnitte
  (Abschnitt I/II für Produkte mit Selbstbedienungsterminal-Ausnahme bei Abschnitt II; Abschnitt III/IV
  für Dienstleistungen mit Stadt-, Vorort- und Regionalverkehrs-Ausnahme bei Abschnitt III; Abschnitt V
  für Notrufe 112) sowie die **asymmetrische Kleinstunternehmen-Befreiung nach Art. 4 Abs. 5**
  (Vollbefreiung nur für **Dienstleistungen**, **nicht** für Produkte; Leitlinien/Instrumente durch
  Mitgliedstaaten nach Art. 4 Abs. 6).
* **Art. 14 Abs. 1–8 & Anhang VI:** Ausnahmen wegen grundlegender Veränderung der Wesensmerkmale
  (Abs. 1 Buchst. a) und unverhältnismäßiger Belastung (Abs. 1 Buchst. b anhand der Kriterien in
  Anhang VI), Dokumentations- und 5-Jahres-Aufbewahrungspflicht (Abs. 3) mit Befreiung für
  produktbezogene Kleinstunternehmen von der Dokumentation bei fortbestehender
  Faktenübermittlungspflicht auf Behördenverlangen (Abs. 4), Pflicht zur erneuten Beurteilung
  (mindestens alle 5 Jahre, bei Änderung oder Behördenaufforderung) ausschließlich für
  Dienstleistungserbringer bei unverhältnismäßiger Belastung (Abs. 5), **Drittmittel-Ausschluss**
  (Abs. 6: öffentliche oder private Fremdmittel zur Verbesserung der Barrierefreiheit sperren
  Abs. 1 Buchst. b, nicht aber Abs. 1 Buchst. a) sowie Anzeigepflicht an die zuständige Behörde
  mit Kleinstunternehmen-Befreiung (Abs. 8).
* **Art. 31–32 & Art. 34:** Stichtage (Inkrafttreten 27. 6. 2019, Umsetzungsfrist 28. 6. 2022,
  Geltungsbeginn 28. 6. 2025, optionale Notruf-112-Frist bis spätestens 28. 6. 2027),
  Übergangszeitraum bis 28. 6. 2030 für den Weitereinsatz von Produkten in Dienstleistungen
  (Art. 32 Abs. 1 UAbs. 1), Bestandsschutz unveränderter Altverträge vor dem 28. 6. 2025 bis
  Ablauf, längstens 5 Jahre bis 28. 6. 2030 (Art. 32 Abs. 1 UAbs. 2), sowie optionale
  mitgliedstaatliche 20-Jahres-Übergangsregelung für vor dem 28. 6. 2025 rechtmäßig eingesetzte
  Selbstbedienungsterminals bis längstens zum Ende der wirtschaftlichen Nutzungsdauer (Art. 32 Abs. 2).

Lesarten:
* `LesartStichtag20250628`: Spannungsverhältnis am exakten Stichtag **28. Juni 2025** (`20250628`)
  zwischen Art. 2 Abs. 1–2 („**nach dem** 28. Juni 2025“ → `datum > 20250628`) und Art. 31 Abs. 2
  („**ab dem** 28. Juni 2025“ → `datum ≥ 20250628`) sowie Art. 32 Abs. 1 UAbs. 2 / Abs. 2 („vor dem
  28. Juni 2025“ → `datum < 20250628`): `.strengerWortlautNach28Juni` vs. `.systematischAb28JuniArt31`.
* `LesartArt32Abs1VorDiesemDatum`: Redaktioneller Rückbezug von „vor diesem Datum“ in Art. 32 Abs. 1
  UAbs. 1 (identisch in DE, EN „before that date“ und FR „avant cette date“): grammatisch steht im
  Satz allein das Enddatum **28. Juni 2030** (`.grammatischVor20300628`), während ErwG 101 sowie
  Art. 32 Abs. 1 UAbs. 2 und Abs. 2 klar den Geltungsbeginn **28. Juni 2025** meinen
  (`.systematischVor20250628Erwg101`; inkl. Inverkehrbringen vor dem 28. 6. 2025 und Wegfall des
  Übergangsschutzes bei vorzeitiger Ersetzung nach ErwG 101).
* `LesartNahverkehrVsECommerce`: Konkurrenz zwischen der Nahverkehrsausnahme in Art. 2 Abs. 2
  Buchst. c (Stadt-, Vorort- und Regionalverkehrsdienste: nur Elemente unter Ziff. v) und
  Art. 2 Abs. 2 Buchst. f i. V. m. Art. 3 Nr. 30 (Dienstleistungen im elektronischen Geschäftsverkehr
  / Online-Ticketverkauf gemäß **ErwG 35** und **ErwG 43**): `.spezialitaetArt2Abs2c` vs.
  `.kumulativECommerceErwg35_43`.
* `LesartKleinstunternehmenArt3Nr23`: Berechnung der Kleinstunternehmen- und KMU-Schwellen in
  Art. 3 Nr. 23–24 vs. **ErwG 53** (Empfehlung 2003/361/EG samt Umgehungsrechtsprechung /
  Zurechnung verbundener und Partnerunternehmen nach EuGH *HaTeFo*, C-110/13):
  `.wortlautArt3Nr23EigeneKennzahlen` vs. `.erwg53Empfehlung2003_361Zurechnung`.

Nicht modelliert:
* Einzelne technische Prüfdetails der Barrierefreiheitsanforderungen in Anhang I Abschnitte I–VII,
  unverbindliche Lösungsbeispiele in Anhang II sowie nationale Ausgestaltung der fakultativen
  Anforderungen an die bauliche Umwelt nach Art. 4 Abs. 4 i. V. m. Anhang III.
* Materielle Abwägung der Kosten-Nutzen-Relation nach Anhang VI im Einzelfall sowie Bewertung
  unbestimmter Rechtsbegriffe („grundlegende Veränderung der Wesensmerkmale“, „unverhältnismäßige
  Belastung“, „wirtschaftliche Nutzungsdauer“): sie werden als `Option Bool` übergeben und liefern
  bei fehlender Klärung ehrlich `Ergebnis.offen`.
* Delegierte Rechtsakte der Kommission nach Art. 4 Abs. 9 und Art. 14 Abs. 7 sowie die
  Berichtspflicht nach Art. 33.
* Pflichten der einzelnen Wirtschaftsakteure, Konformitätsvermutung und CE-Kennzeichnung
  (Art. 7–13, 15–18, Anhänge IV–V) sowie Marktüberwachung, Rechtsdurchsetzung, Sanktionen und
  Cross-Act-Brücken (Art. 19–30): diese folgen in `EuLawLean.EAA.AkteureUndKonformitaet` und
  `EuLawLean.EAA.MarktueberwachungUndRechtsbehelfe`.
-/

namespace EuLawLean.EAA

open EuLawLean

/-- Richtlinie (EU) 2019/882 über die Barrierefreiheitsanforderungen für Produkte und
    Dienstleistungen (European Accessibility Act / Barrierefreiheitsrichtlinie). -/
def eaaRL : Rechtsakt where
  celex := "32019L0882"
  kurz := "EAA (RL (EU) 2019/882)"
  titel := "Richtlinie (EU) 2019/882 des Europäischen Parlaments und des Rates vom 17. April 2019 über die Barrierefreiheitsanforderungen für Produkte und Dienstleistungen"
  fassung := "Amtsblatt L 151 vom 7. 6. 2019, S. 70 (unnovelliert; deutsche Berichtigung 32019L0882R(01), ABl. L 212 vom 13. 8. 2019, S. 73 betrifft nur ErwG 47 Satz 2; 02019L0882-20190607 ohne deutsche Fassung auf CELLAR)"

/-- Kalenderstichtag als Ganzzahl im Format `YYYYMMDD` (z. B. `20250628` für den 28. Juni 2025). -/
abbrev DatumZahl := Nat

/-! ## Hilfsoperationen für ehrliche dreiwertige Logik -/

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

/-- Ehrliche Konvertierung `Option Bool → Ergebnis` (`none` → `.offen`). -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## Wörtliche Zitate (`32019L0882`) -/

def art1 : Zitat := zitat "32019L0882" "Art. 1"
  "Zweck dieser Richtlinie ist es, durch Angleichung der Rechts- und Verwaltungsvorschriften der \
  Mitgliedstaaten über die Barrierefreiheitsanforderungen für bestimmte Produkte und \
  Dienstleistungen einen Beitrag zum reibungslosen Funktionieren des Binnenmarkts zu leisten, \
  indem insbesondere durch unterschiedliche Barrierefreiheitsanforderungen in den Mitgliedstaaten \
  bedingte Hindernisse für den freien Verkehr von Produkten und Dienstleistungen, die Gegenstand \
  dieser Richtlinie sind, beseitigt werden bzw. die Errichtung derartiger Hindernisse verhindert \
  wird."

def art2_1 : Zitat := zitat "32019L0882" "Art. 2 Abs. 1"
  "(1) Diese Richtlinie gilt für folgende Produkte, die nach dem 28. Juni 2025 in Verkehr gebracht \
  werden: a) Hardwaresysteme und für diese Hardwaresysteme bestimmte Betriebssysteme für \
  Universalrechner für Verbraucher; b) die folgenden Selbstbedienungsterminals: i) \
  Zahlungsterminals; ii) die folgenden Selbstbedienungsterminals, die zur Erbringung der unter \
  diese Richtlinie fallenden Dienstleistungen bestimmt sind; — Geldautomaten; — \
  Fahrausweisautomaten; — Check-in-Automaten; — interaktive Selbstbedienungsterminals zur \
  Bereitstellung von Informationen (mit Ausnahme von Terminals, die als integrierte Bestandteile \
  von Fahrzeugen, Luftfahrzeugen, Schiffen oder Schienenfahrzeugen eingebaut sind); c) \
  Verbraucherendgeräte mit interaktivem Leistungsumfang, die für elektronische \
  Kommunikationsdienste verwendet werden; d) Verbraucherendgeräte mit interaktivem Leistungsumfang, \
  die für den Zugang zu audiovisuellen Mediendiensten verwendet werden; und e) E-Book-Lesegeräte."

def art2_2 : Zitat := zitat "32019L0882" "Art. 2 Abs. 2"
  "(2) Unbeschadet ihres Artikels 32 gilt diese Richtlinie für folgende Dienstleistungen, die für \
  Verbraucher nach dem 28. Juni 2025 erbracht werden: a) elektronische Kommunikationsdienste mit \
  Ausnahme von Übertragungsdiensten zur Bereitstellung von Diensten der \
  Maschine-Maschine-Kommunikation; b) Dienste, die den Zugang zu audiovisuellen Mediendiensten \
  ermöglichen; c) folgende Elemente von Personenverkehrsdiensten im Luft-, Bus-, Schienen- und \
  Schiffsverkehr mit Ausnahme von Stadt-, Vorort- und Regionalverkehrsdiensten, für die nur die \
  Elemente unter Ziffer v gelten: i) Websites; ii) auf Mobilgeräten angebotene Dienstleistungen, \
  einschließlich mobiler Anwendungen; iii) elektronische Tickets und elektronische Ticketdienste; \
  iv) die Bereitstellung von Informationen in Bezug auf den Verkehrsdienst, einschließlich \
  Reiseinformationen in Echtzeit, wobei dies in Bezug auf Informationsbildschirme auf interaktive \
  Bildschirme im Hoheitsgebiet der Union beschränkt ist; und v) interaktive \
  Selbstbedienungsterminals im Hoheitsgebiet der Union, mit Ausnahme der Terminals, die als \
  integrierte Bestandteile von Fahrzeugen, Luftfahrzeugen, Schiffen und Schienenfahrzeugen \
  eingebaut sind und für die Erbringung von solchen Personenverkehrsdiensten verwendet werden; d) \
  Bankdienstleistungen für Verbraucher; e) E-Books und hierfür bestimmte Software; und f) \
  Dienstleistungen im elektronischen Geschäftsverkehr."

def art2_3 : Zitat := zitat "32019L0882" "Art. 2 Abs. 3"
  "(3) Diese Richtlinie gilt für die Beantwortung von an die einheitliche europäische Notrufnummer \
  112 gerichteten Notrufen."

def art2_4 : Zitat := zitat "32019L0882" "Art. 2 Abs. 4"
  "(4) Diese Richtlinie gilt nicht für den folgenden Inhalt von Websites und mobilen Anwendungen: \
  a) aufgezeichnete zeitbasierte Medien, die vor dem 28. Juni 2025 veröffentlicht wurden; b) \
  Dateiformate von Büro-Anwendungen, die vor dem 28. Juni 2025 veröffentlicht wurden; c) \
  Online-Karten und Kartendienste, sofern bei Karten für Navigationszwecke wesentliche \
  Informationen barrierefrei zugänglich in digitaler Form bereitgestellt werden; d) Inhalte von \
  Dritten, die von dem betreffenden Wirtschaftsakteur weder finanziert oder entwickelt werden noch \
  deren Kontrolle unterliegen; e) Inhalte von Websites und mobilen Anwendungen, die als Archive \
  gelten, das heißt deren Inhalte nach dem 28. Juni 2025 weder aktualisiert noch überarbeitet \
  werden."

def art2_5 : Zitat := zitat "32019L0882" "Art. 2 Abs. 5"
  "(5) Die Richtlinie (EU) 2017/1564 und die Verordnung (EU) 2017/1563 bleiben von dieser \
  Richtlinie unberührt."

def art3_1 : Zitat := zitat "32019L0882" "Art. 3 Nr. 1"
  "„Menschen mit Behinderungen“ Menschen, die langfristige körperliche, seelische, geistige oder \
  Sinnesbeeinträchtigungen haben, welche sie in Wechselwirkung mit verschiedenen Barrieren an der \
  vollen, wirksamen und gleichberechtigten Teilhabe an der Gesellschaft hindern können;"

def art3_15_16 : Zitat := zitat "32019L0882" "Art. 3 Nr. 15–16"
  "„Bereitstellung auf dem Markt“ jede entgeltliche oder unentgeltliche Abgabe eines Produkts zum \
  Vertrieb, zum Ge- oder zum Verbrauch auf dem Unionsmarkt im Rahmen einer Geschäftstätigkeit; 16. \
  „Inverkehrbringen“ die erstmalige Bereitstellung eines Produkts auf dem Unionsmarkt;"

def art3_21_22 : Zitat := zitat "32019L0882" "Art. 3 Nr. 21–22"
  "„Wirtschaftsakteur“ den Hersteller, Bevollmächtigten, Importeur, Händler oder \
  Dienstleistungserbringer; 22. „Verbraucher“ jede natürliche Person, die das unter die Richtlinie \
  fallende Produkt oder die unter die Richtlinie fallende Dienstleistung zu Zwecken kauft bzw. \
  empfängt, die nicht ihrer gewerblichen, geschäftlichen, handwerklichen oder beruflichen \
  Tätigkeit zugerechnet werden können;"

def art3_23_24 : Zitat := zitat "32019L0882" "Art. 3 Nr. 23–24"
  "„Kleinstunternehmen“ ein Unternehmen, das weniger als zehn Personen beschäftigt und das entweder \
  einen Jahresumsatz von höchstens 2 Mio. EUR erzielt oder dessen Jahresbilanzsumme sich auf \
  höchstens 2 Mio. EUR beläuft; 24. „kleine und mittlere Unternehmen“ oder KMU, Unternehmen, die \
  weniger als 250 Personen beschäftigen und die entweder einen Jahresumsatz von höchstens 50 Mio. \
  EUR erzielen oder deren Jahresbilanzsumme sich auf höchstens 43 Mio. EUR beläuft, mit Ausnahme \
  von Kleinstunternehmen;"

def art3_29_30 : Zitat := zitat "32019L0882" "Art. 3 Nr. 29–30"
  "„Zahlungsterminal“ ein Gerät, dessen Hauptzweck es ist, Zahlungen mithilfe von \
  Zahlungsinstrumenten im Sinne der Begriffsbestimmung in Artikel 4 Nummer 14 der Richtlinie (EU) \
  2015/2366 an einer physischen Verkaufsstelle vorzunehmen, nicht jedoch in einer virtuellen \
  Umgebung; 30. „Dienstleistungen im elektronischen Geschäftsverkehr“ Ferndienstleistungen, die \
  über Websites und auf Mobilgeräten angebotenen Dienstleistungen, elektronisch und auf \
  individuelle Anfrage eines Verbrauchers im Hinblick auf den Abschluss eines Verbrauchervertrags \
  erbracht werden;"

/-- Art. 3 Nr. 31–34. Hinweis zu Nr. 33 (und Art. 5): Der unnovellierte EAA-Wortlaut verweist
    statisch auf die mit Wirkung vom 7. 6. 2023 durch Art. 40 VO (EU) 2021/782 aufgehobene
    VO (EG) Nr. 1371/2007; Anhang IV VO (EU) 2021/782 ordnet deren altem Art. 2 Abs. 2 keine
    Entsprechung (`—`) zu. -/
def art3_31_34 : Zitat := zitat "32019L0882" "Art. 3 Nr. 31–34"
  "„Personenbeförderungsdienste im Luftverkehr“ gewerbliche Passagierflugdienste gemäß Artikel 2 \
  Buchstabe l der Verordnung (EG) Nr. 1107/2006, wenn von einem Flughafen, der im Hoheitsgebiet \
  eines Mitgliedstaats liegt, abgeflogen, auf einem solchen angekommen oder ein solcher im Transit \
  benutzt wird; einschließlich Flüge ab einem in einem Drittland gelegenen Flughafen zu einem im \
  Hoheitsgebiet eines Mitgliedstaats gelegenen Flughafen, wenn diese Dienste von einem \
  Luftfahrtunternehmen der Union betrieben werden; 32. „Personenbeförderungsdienste im Busverkehr“ \
  Dienstleistungen, die Gegenstand von Artikel 2 Absätze 1 und 2 der Verordnung (EU) Nr. 181/2011 \
  sind; 33. „Personenbeförderungsdienste im Schienenverkehr“ alle Dienstleistungen für Fahrgäste \
  im Schienenverkehr im Sinne von Artikel 2 Absatz 1 der Verordnung (EG) Nr. 1371/2007 mit \
  Ausnahme der in Artikel 2 Absatz 2 der genannten Verordnung genannten Dienstleistungen; 34. \
  „Personenbeförderungsdienste im Schiffsverkehr“ alle Dienstleistungen für Fahrgäste im \
  Schiffsverkehr im Sinne von Artikel 2 Absatz 1 der Verordnung (EU) Nr. 1177/2010 mit Ausnahme \
  der in Artikel 2 Absatz 2 der genannten Verordnung genannten Dienstleistungen;"

def art3_35_36 : Zitat := zitat "32019L0882" "Art. 3 Nr. 35–36"
  "„Stadt- und Vorortverkehrsdienste“ Stadt- und Vorortverkehrsdienste gemäß Artikel 3 Nummer 6 \
  der Richtlinie 2012/34/EU des Europäischen Parlaments und des Rates (34); für die Zwecke der \
  vorliegenden Richtlinie schließt dies jedoch nur folgende Verkehrsträger mit ein: Eisenbahn, \
  Bus, U-Bahn, Straßenbahn und Trolleybus. 36. „Regionalverkehrsdienste“ Regionalverkehrsdienste \
  gemäß Artikel 3 Nummer 7 der Richtlinie 2012/34/EU; für die Zwecke der vorliegenden Richtlinie \
  schließt dies jedoch nur folgende Verkehrsträger mit ein: Eisenbahn, Bus, U-Bahn, Straßenbahn und \
  Trolleybus."

def art3_38_39 : Zitat := zitat "32019L0882" "Art. 3 Nr. 38–39"
  "„Betriebssystem“ die Software, die unter anderem die Schnittstelle zur peripheren Hardware \
  steuert, Aufgaben plant, Speicherplatz zuweist und dem Verbraucher eine Standardschnittstelle \
  anzeigt, wenn kein Anwenderprogramm läuft, einschließlich einer grafischen Nutzerschnittstelle, \
  unabhängig davon, ob diese Software integraler Bestandteil der Hardware für Universalrechner für \
  Verbraucher ist oder als externe Software zur Ausführung auf der Hardware für Universalrechner \
  für Verbraucher bestimmt ist; ausgeschlossen sind Lader eines Betriebssystems, ein BIOS oder eine \
  andere Firmware, die beim Hochfahren oder beim Installieren des Betriebssystems erforderlich \
  ist; 39. „Hardwaresystem für Universalrechner für Verbraucher“ die Kombination von Hardware, die \
  einen vollständigen Computer bildet und durch ihren Mehrzweckcharakter und ihre Fähigkeit \
  gekennzeichnet ist, mit der geeigneten Software die vom Verbraucher geforderten üblichen \
  Computeraufgaben durchzuführen, und dazu bestimmt ist, von Verbrauchern bedient zu werden; \
  einschließlich Personal Computer, insbesondere Desktops, Notebooks, Smartphones und Tablets;"

def art4_1_3 : Zitat := zitat "32019L0882" "Art. 4 Abs. 1–3"
  "(1) Gemäß den Absätzen 2, 3 und 5 dieses Artikels und unbeschadet des Artikels 14 dieser \
  Richtlinie gewährleisten die Mitgliedstaaten, dass die Wirtschaftsakteure nur Produkte in \
  Verkehr bringen und nur Dienstleistungen erbringen, die die Barrierefreiheitsanforderungen in \
  Anhang I erfüllen. (2) Alle Produkte müssen die Barrierefreiheitsanforderungen, die in Anhang I \
  Abschnitt I festgelegt sind, erfüllen. Alle Produkte, mit Ausnahme der Selbstbedienungsterminals, \
  müssen die Barrierefreiheitsanforderungen, die in Anhang I Abschnitt II festgelegt sind, \
  erfüllen. (3) Unbeschadet Absatz 5 dieses Artikels müssen alle Dienstleistungen mit Ausnahme von \
  Stadt- und Vorortverkehrsdiensten sowie Regionalverkehrsdiensten die in Anhang I Abschnitt III \
  festgelegten Barrierefreiheitsanforderungen erfüllen. Unbeschadet Absatz 5 dieses Artikels \
  müssen alle Dienstleistungen die einschlägigen Barrierefreiheitsanforderungen, die in Anhang I \
  Abschnitt IV festgelegt sind, erfüllen."

def art4_4_8 : Zitat := zitat "32019L0882" "Art. 4 Abs. 4–8"
  "(4) Die Mitgliedstaaten können je nach den nationalen Gegebenheiten bestimmen, dass die bauliche \
  Umwelt, die von Kunden von durch diese Richtlinie abgedeckten Dienstleistungen genutzt wird, die \
  Barrierefreiheitsanforderungen des Anhangs III erfüllen muss, um ihre Nutzung durch Menschen mit \
  Behinderungen, zu maximieren. (5) Kleinstunternehmen, die Dienstleistungen anbieten, sind von \
  der Erfüllung der Barrierefreiheitsanforderungen nach Absatz 3 dieses Artikels und von allen \
  Verpflichtungen im Zusammenhang mit der Erfüllung dieser Anforderungen ausgenommen. (6) Die \
  Mitgliedstaaten sehen Leitlinien und Instrumente für Kleinstunternehmen vor, um diesen die \
  Anwendung der einzelstaatlichen Maßnahmen zur Umsetzung dieser Richtlinie zu erleichtern. Die \
  Mitgliedstaaten arbeiten diese Instrumente in Absprache mit den einschlägigen Interessensträgern \
  aus. (7) Die Mitgliedstaaten können Wirtschaftsakteure über in Anhang II enthaltene indikative \
  Beispiele möglicher Lösungen, die zur Erfüllung der Barrierefreiheitsanforderungen in Anhang I \
  beitragen, informieren. (8) Die Mitgliedstaaten gewährleisten, dass die Beantwortung von an die \
  einheitliche europäische Notrufnummer 112 gerichteten Notrufen durch die am besten geeignete \
  Notrufabfragestelle im Einklang mit den spezifischen Barrierefreiheitsanforderungen gemäß \
  Anhang I Abschnitt V und in der Weise erfolgt, die der Organisation der nationalen Notrufdienste \
  am besten entspricht."

def art5 : Zitat := zitat "32019L0882" "Art. 5"
  "Bei Dienstleistungen, die den in den Verordnungen (EG) Nr. 261/2004, (EG) Nr. 1107/2006, (EG) \
  Nr. 1371/2007, (EU) Nr. 1177/2010 und (EU) Nr. 181/2011 und den auf Grundlage der Richtlinie \
  2008/57/EG angenommenen einschlägigen Rechtsakten festgelegten Vorschriften über die \
  Bereitstellung von zugänglichen Informationen und Informationen zur Barrierefreiheit \
  entsprechen, wird davon ausgegangen, dass sie die entsprechenden Anforderungen der vorliegenden \
  Richtlinie erfüllen. Enthält die vorliegende Richtlinie Anforderungen, die über die in den \
  genannten Verordnungen und Rechtsakten enthaltenen Anforderungen hinausgehen, so finden die \
  zusätzlichen Anforderungen in vollem Umfang Anwendung."

def art6 : Zitat := zitat "32019L0882" "Art. 6"
  "Die Mitgliedstaaten dürfen die Bereitstellung von Produkten, die dieser Richtlinie genügen, auf \
  dem Markt in ihrem Hoheitsgebiet oder die Erbringung von Dienstleistungen, die dieser Richtlinie \
  genügen, in ihrem Hoheitsgebiet nicht aus Gründen verbieten, die mit \
  Barrierefreiheitsanforderungen in Zusammenhang stehen."

def art14_1_4 : Zitat := zitat "32019L0882" "Art. 14 Abs. 1–4"
  "(1) Die Barrierefreiheitsanforderungen nach Artikel 4 gelten nur insoweit, als deren Einhaltung \
  a) keine wesentliche Änderung eines Produkts oder einer Dienstleistung erfordert, die zu einer \
  grundlegenden Veränderung der Wesensmerkmale des Produkts oder der Dienstleistung führt, und b) \
  zu keiner unverhältnismäßigen Belastung der betreffenden Wirtschaftsakteure führt. (2) Die \
  Wirtschaftsakteure nehmen eine Beurteilung vor, ob die Einhaltung der \
  Barrierefreiheitsanforderungen nach Artikel 4 eine grundlegende Veränderung mit sich bringen \
  würde oder aufgrund der in Anhang VI angeführten einschlägigen Kriterien zu einer \
  unverhältnismäßigen Belastung gemäß Absatz 1 dieses Artikels führen würde. (3) Die \
  Wirtschaftsakteure dokumentieren die Beurteilung nach Absatz 2. Die Wirtschaftsakteure bewahren \
  alle einschlägigen Ergebnisse für einen Zeitraum von fünf Jahren ab der letzten Bereitstellung \
  eines Produkts auf dem Markt oder nach der letzten Erbringung einer Dienstleistung, soweit \
  zutreffend, auf. Auf Verlangen der Marktüberwachungsbehörden oder der für die Überprüfung der \
  Konformität der Dienstleistungen zuständigen Behörden legen sie den Behörden eine Kopie der in \
  Absatz 2 genannten Beurteilung vor. (4) In Abweichung von Absatz 3 sind Kleinstunternehmen, die \
  mit Produkten befasst sind, von der Anforderung, ihre Beurteilung zu dokumentieren, ausgenommen. \
  Auf Verlangen der Marktüberwachungsbehörde übermitteln Kleinstunternehmen, die mit Produkten \
  befasst sind und die entschieden haben, sich auf Absatz 1 zu berufen, der Behörde jedoch die für \
  die Beurteilung nach Absatz 2 maßgeblichen Fakten."

def art14_5_8 : Zitat := zitat "32019L0882" "Art. 14 Abs. 5–8"
  "(5) Dienstleistungserbringer, die sich auf Absatz 1 Buchstabe b berufen, führen ihre \
  Beurteilung in Bezug auf das Vorliegen einer unverhältnismäßigen Belastung für jede \
  Dienstleistungskategorie oder -art erneut aus: a) wenn die angebotene Dienstleistung verändert \
  wird oder b) wenn sie von den für die Prüfung der Konformität der Dienstleistungen zuständigen \
  Behörden dazu aufgefordert werden und c) mindestens aber alle fünf Jahre. (6) Wenn \
  Wirtschaftsakteure zu Zwecken der Verbesserung der Barrierefreiheit nichteigene — öffentliche \
  oder private — Mittel erhalten, sind sie nicht dazu berechtigt, sich auf Absatz 1 Buchstabe b zu \
  berufen."

def art14_8 : Zitat := zitat "32019L0882" "Art. 14 Abs. 8"
  "(8) Wenn sich die Wirtschaftsakteure bei einem bestimmten Produkt oder einer bestimmten \
  Dienstleistung auf Absatz 1 berufen, übermitteln sie Informationen zu diesem Zweck an die \
  zuständigen Marktüberwachungsbehörden oder die für die Überprüfung der Konformität der \
  Dienstleistungen zuständigen Behörden des Mitgliedstaats, in dem das betreffende Produkt in \
  Verkehr gebracht bzw. die betreffende Dienstleistung erbracht wird. Unterabsatz 1 gilt nicht für \
  Kleinstunternehmen."

def art31_1_3 : Zitat := zitat "32019L0882" "Art. 31 Abs. 1–3"
  "(1) Die Mitgliedstaaten erlassen und veröffentlichen bis zum 28. Juni 2022 die Rechts- und \
  Verwaltungsvorschriften, die erforderlich sind, um dieser Richtlinie nachzukommen. Sie teilen \
  der Kommission umgehend den Wortlaut dieser Vorschriften mit. (2) Sie wenden diese Vorschriften \
  ab dem 28. Juni 2025 an. (3) Abweichend von Absatz 2 dieses Artikels können die Mitgliedstaaten \
  beschließen, die Vorschriften hinsichtlich der Verpflichtungen nach Artikel 4 Absatz 8 spätestens \
  28. Juni 2027 anzuwenden."

def art32_1_2 : Zitat := zitat "32019L0882" "Art. 32 Abs. 1–2"
  "(1) Unbeschadet des Absatzes 2 dieses Artikels sehen die Mitgliedstaaten einen Übergangszeitraum \
  vor, der am 28. Juni 2030 endet und in dem die Dienstleistungserbringer ihre Dienstleistungen \
  weiterhin unter Einsatz von Produkten erbringen können, die von ihnen bereits vor diesem Datum \
  zur Erbringung ähnlicher Dienstleistungen rechtmäßig eingesetzt wurden. Vor dem 28. Juni 2025 \
  vereinbarte Dienstleistungsverträge dürfen bis zu ihrem Ablauf, allerdings nicht länger als fünf \
  Jahre ab diesem Datum unverändert fortbestehen. (2) Die Mitgliedstaaten können festlegen, dass \
  Selbstbedienungsterminals, die von den Dienstleistungserbringern vor dem 28. Juni 2025 \
  rechtmäßig zur Erbringung von Dienstleistungen eingesetzt werden, bis zum Ende ihrer \
  wirtschaftlichen Nutzungsdauer, aber nicht länger als 20 Jahre nach ihrer Ingebrauchnahme, weiter \
  zur Erbringung vergleichbarer Dienstleistungen eingesetzt werden dürfen."

def art34 : Zitat := zitat "32019L0882" "Art. 34"
  "Diese Richtlinie tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft."

def anhangI_abschnII : Zitat := zitat "32019L0882" "Anhang I Abschnitt II"
  "Barrierefreiheitsanforderungen in Bezug auf die Produkte gemäß Artikel 2 Absatz 1, mit Ausnahme \
  von Selbstbedienungsterminals gemäß Artikel 2 Absatz 1 Buchstabe b"

def anhangI_abschnIV_d : Zitat := zitat "32019L0882" "Anhang I Abschnitt IV Buchst. d"
  "d) bei Stadt- und Vorortverkehrsdienste sowie Regionalverkehrsdiensten: Gewährleistung der \
  Barrierefreiheit der zur Erbringung der Dienstleistung verwendeten Selbstbedienungsterminals \
  gemäß Abschnitt I dieses Anhangs;"

def anhangI_abschnIV_e_ii : Zitat := zitat "32019L0882" "Anhang I Abschnitt IV Buchst. e Ziff. ii"
  "Gewährleistung, dass die Informationen verständlich sind und ihr Schwierigkeitsgrad nicht über \
  dem Sprachniveau B2 (Höhere Mittelstufe) des Gemeinsamen europäischen Referenzrahmens für \
  Sprachen (GERR) des Europarats liegt."

def anhangII_kopf : Zitat := zitat "32019L0882" "Anhang II"
  "INDIKATIVE UNVERBINDLICHE BEISPIELE MÖGLICHER LÖSUNGEN, DIE ZUR ERFÜLLUNG DER \
  BARRIEREFREIHEITSANFORDERUNGEN IN ANHANG I BEITRAGEN"

def anhangVI_kriterien : Zitat := zitat "32019L0882" "Anhang VI Nr. 1"
  "Verhältnis der mit der Einhaltung der Barrierefreiheitsanforderungen verbundenen Nettokosten zu \
  den Gesamtkosten (Betriebs- und Investitionsausgaben) der Herstellung, des Vertriebs oder der \
  Einfuhr des Produkts bzw. der Erbringung der Dienstleistung für die Wirtschaftsakteure."

def anhangVI_nr2_3 : Zitat := zitat "32019L0882" "Anhang VI Nr. 2–3"
  "2. Die geschätzten Kosten und Vorteile für die Wirtschaftsakteure, einschließlich \
  Produktionsprozessen und Investitionen, im Verhältnis zu dem geschätzten Nutzen für Menschen mit \
  Behinderungen, wobei die Anzahl der Nutzungen und die Nutzungshäufigkeit des betreffenden \
  Produkts bzw. der betreffenden Dienstleistung zu berücksichtigen sind. 3. Verhältnis der mit der \
  Einhaltung der Barrierefreiheitsanforderungen verbundenen Nettokosten zum Nettoumsatz des \
  Wirtschaftsakteurs."

def erwg35_nahverkehr_ecommerce : Zitat := zitat "32019L0882" "ErwG 35"
  "Da die vorliegende Richtlinie die überwiegende Mehrheit der privaten Erbringer von \
  Verkehrsdiensten verpflichten wird, ihre Websites für den Online-Ticketverkauf barrierefrei zu \
  gestalten, ist es nicht notwendig, weitere Anforderungen für die Websites von Erbringern von \
  Stadt- und Vorortverkehrsdiensten sowie Regionalverkehrsdiensten in die vorliegende Richtlinie \
  aufzunehmen."

def erwg43_ecommerce_ueberlagerung : Zitat := zitat "32019L0882" "ErwG 43"
  "Die Barrierefreiheitsanforderungen an Dienstleistungen im elektronischen Geschäftsverkehr nach \
  dieser Richtlinie sollten für den Online-Verkauf von jeglichen Produkten oder Dienstleistungen \
  gelten und sollten daher auch für den Verkauf eines Produkts oder einer Dienstleistung gelten, \
  die für sich genommen unter diese Richtlinie fällt."

/-- ErwG 47 Satz 2 im Amtsblatt `32019L0882` (erst durch Berichtigung `32019L0882R(01)`, ABl. L 212
    vom 13. 8. 2019, S. 73, bereinigt: Streichung des redaktionellen Zusatzes „(EU) 2016/2102“). -/
def erwg47_berichtigung : Zitat := zitat "32019L0882" "ErwG 47 Satz 2"
  "Diese Grundsätze haben auch für die vorliegende Richtlinie (EU) 2016/2102 Bedeutung."

def erwg53_kleinstunternehmen_umgehung : Zitat := zitat "32019L0882" "ErwG 53"
  "Damit Kleinstunternehmen und KMU diese Richtlinie in Anspruch nehmen können, müssen sie die \
  Anforderungen der Empfehlung der Kommission 2003/361/EG (17) und der einschlägigen \
  Rechtsprechung, die darauf ausgerichtet ist, eine Umgehung der Bestimmungen der Empfehlung zu \
  unterbinden, wirklich erfüllen."

def erwg66_teilbefreiung : Zitat := zitat "32019L0882" "ErwG 66"
  "Der Wirtschaftsakteur sollte unter diese Richtlinie fallende Dienstleistungen oder Produkte \
  aber insoweit durch Anwendung dieser Anforderungen möglichst barrierefrei gestalten, als dadurch \
  keine unverhältnismäßige Belastung entsteht. Diese Barrierefreiheitsanforderungen, die aus Sicht \
  des Wirtschaftsakteurs keine unverhältnismäßige Belastung darstellen, sollten uneingeschränkt \
  zur Anwendung kommen."

def erwg66_keineBerechtigtenGruende : Zitat := zitat "32019L0882" "ErwG 66"
  "Bei der Beurteilung, inwieweit Barrierefreiheitsanforderungen nicht erfüllt werden können, weil \
  sie eine unverhältnismäßige Belastung bewirken würden, sollten nur berechtigte Gründe \
  berücksichtigt werden. Mangelnde Priorität, Zeit oder Kenntnis sollten nicht als berechtigte \
  Gründe gelten."

def erwg70_kleinstunternehmen : Zitat := zitat "32019L0882" "ErwG 70"
  "Die Anforderungen und Verpflichtungen gemäß dieser Richtlinie sollten daher nicht für \
  Kleinstunternehmen gelten, die Dienstleistungen innerhalb des Geltungsbereichs dieser Richtlinie \
  erbringen."

def erwg101_uebergang : Zitat := zitat "32019L0882" "ErwG 101"
  "Damit die Dienstleistungserbringer ausreichend Zeit zur Anpassung an die Anforderungen dieser \
  Richtlinie haben, bedarf es eines Übergangszeitraums von fünf Jahren ab dem Geltungsbeginn dieser \
  Richtlinie, während dessen Produkte zur Erbringung einer Dienstleistung, die vor diesem Zeitpunkt \
  in Verkehr gebracht worden sind, nicht die Barrierefreiheitsanforderungen dieser Richtlinie \
  erfüllen müssen, es sei denn, sie werden von den Dienstleistungserbringern während dieses \
  Übergangszeitraums ersetzt. In Anbetracht der Kosten und der langen Lebensdauer von \
  Selbstbedienungsterminals sollte verfügt werden, dass diese Terminals, wenn sie für die Erbringung \
  von Dienstleistungen genutzt werden, bis zum Ende ihrer Lebensdauer weiterverwendet werden \
  dürfen, solange sie in diesem Zeitraum nicht ersetzt werden, aber nicht länger als 20 Jahre."

/-! ## 1. Stichtage und Übergangsfristen (Art. 2 Abs. 1–2, Art. 31–32, Art. 34) -/

/-- Inkrafttreten am 20. Tag nach Veröffentlichung am 7. Juni 2019 (Art. 34): 27. Juni 2019. -/
def stichtagInkrafttreten : DatumZahl := 20190627

/-- Umsetzungsfrist nach Art. 31 Abs. 1: 28. Juni 2022. -/
def stichtagUmsetzung : DatumZahl := 20220628

/-- Allgemeiner Geltungsbeginn nach Art. 31 Abs. 2: 28. Juni 2025. -/
def stichtagGeltung : DatumZahl := 20250628

/-- Spätester Geltungsbeginn für Notruf-112-Beantwortung nach Art. 31 Abs. 3: 28. Juni 2027. -/
def stichtagNotrufe112Spaetestens : DatumZahl := 20270628

/-- Ende des fünfjährigen Übergangszeitraums für Bestandsprodukte in Dienstleistungen und
    unveränderte Altverträge nach Art. 32 Abs. 1: 28. Juni 2030. -/
def stichtagUebergangEnde : DatumZahl := 20300628

/-- Tagesgenaues 5-Jahres-Intervall im `YYYYMMDD`-Format (`50000`). -/
def intervallFuenfJahre : Nat := 50000

/-- Tagesgenaues 20-Jahres-Intervall im `YYYYMMDD`-Format (`200000`, Art. 32 Abs. 2). -/
def intervallZwanzigJahre : Nat := 200000

/-- Auslegungslesart zum exakten Stichtag **28. Juni 2025** (`20250628`):
    * Art. 31 Abs. 2 schreibt die Anwendung **ab dem** 28. Juni 2025 (`datum ≥ 20250628`) vor.
    * Art. 2 Abs. 1 und 2 erfassen dem Wortlaut nach (DE wie EN „after 28 June 2025“) nur Produkte
      und Dienstleistungen, die **nach dem** 28. Juni 2025 (`datum > 20250628`) in Verkehr gebracht
      bzw. erbracht werden, während Art. 2 Abs. 4 Buchst. a–b und Art. 32 Abs. 1 UAbs. 2 / Abs. 2
      Bestandsschutz nur für Ereignisse **vor dem** 28. Juni 2025 (`datum < 20250628`) vorsehen. -/
inductive LesartStichtag20250628 where
  /-- Strenger Wortlaut des Art. 2 Abs. 1–2 („nach dem 28. Juni 2025“): `datum > 20250628`.
      Am Stichtag `20250628` selbst entsteht eine eintägige Lücke zwischen Art. 2 und Art. 32. -/
  | strengerWortlautNach28Juni
  /-- Systematische Harmonisierung mit Art. 31 Abs. 2 („ab dem 28. Juni 2025“): `datum ≥ 20250628`. -/
  | systematischAb28JuniArt31
deriving DecidableEq, Repr

/-- Prüft, ob ein Produkt-Inverkehrbringen bzw. eine Dienstleistungserbringung am `datum` zeitlich
    in den regulären Geltungsbereich fällt (Art. 2 Abs. 1–2 i. V. m. Art. 31 Abs. 2). -/
def imZeitlichenGeltungsbereich (lesart : LesartStichtag20250628) (datum : DatumZahl) : Bool :=
  match lesart with
  | .strengerWortlautNach28Juni => datum > stichtagGeltung
  | .systematischAb28JuniArt31 => datum ≥ stichtagGeltung

/-- Auslegungslesart zum redaktionellen Rückbezug „vor diesem Datum“ in Art. 32 Abs. 1 UAbs. 1
    (identisch in DE, EN „before that date“ und FR „avant cette date“):
    Der Satz nennt grammatisch allein das Übergangsende `28. Juni 2030`, meint aber nach ErwG 101
    sowie Art. 32 Abs. 1 UAbs. 2 und Abs. 2 den Geltungsbeginn `28. Juni 2025`. -/
inductive LesartArt32Abs1VorDiesemDatum where
  /-- Systematisch-teleologische Lesart nach ErwG 101 und Art. 32 Abs. 1 UAbs. 2 / Abs. 2:
      nur bereits vor dem **28. Juni 2025** rechtmäßig eingesetzte Produkte genießen bis zum
      28. Juni 2030 Übergangsschutz. -/
  | systematischVor20250628Erwg101
  /-- Streng grammatische Wortlautlesart von Art. 32 Abs. 1 UAbs. 1: „vor diesem Datum“ bezieht
      sich auf das einzige im Satz genannte Datum **28. Juni 2030** (würde auch 2025–2030 neu
      eingesetzte Produkte einschließen). -/
  | grammatischVor20300628
deriving DecidableEq, Repr

/-- Art. 32 Abs. 1 UAbs. 1 i. V. m. ErwG 101 Satz 1: Darf ein Dienstleistungserbringer ein Produkt
    am `pruefdatum` im Rahmen der fünfjährigen Übergangsregelung (bis 28. Juni 2030) weiter zur
    Erbringung ähnlicher Dienstleistungen einsetzen?
    Bedingungen nach Art. 32 Abs. 1 UAbs. 1 und **ErwG 101 Satz 1**:
    * Einsatz für ähnliche Dienstleistungen bis spätestens `20300628` (`pruefdatum ≤ 20300628`);
    * **Wegfall bei vorzeitiger Ersetzung** (`waehrendUebergangErsetzt = true` → `false`,
      ErwG 101: „es sei denn, sie werden von den Dienstleistungserbringern während dieses
      Übergangszeitraums ersetzt“);
    * unter `.systematischVor20250628Erwg101`: das Produkt muss **vor dem 28. Juni 2025 in Verkehr
      gebracht** (`inverkehrbringenProdukt < 20250628`, ErwG 101 Satz 1) **und** bereits vor dem
      28. Juni 2025 rechtmäßig eingesetzt worden sein (`erstmaligerRechtmaessigerEinsatz < 20250628`);
    * unter `.grammatischVor20300628`: der bloße Satzwortlaut von Art. 32 Abs. 1 UAbs. 1 knüpft
      nur an den Einsatz vor dem 28. Juni 2030 an (`erstmaligerRechtmaessigerEinsatz < 20300628`). -/
def produktUebergangFuerDienstleistungArt32Abs1
    (lesart : LesartArt32Abs1VorDiesemDatum)
    (inverkehrbringenProdukt : DatumZahl)
    (erstmaligerRechtmaessigerEinsatz : DatumZahl)
    (aehnlicheDienstleistung : Bool)
    (waehrendUebergangErsetzt : Bool)
    (pruefdatum : DatumZahl) : Bool :=
  if !aehnlicheDienstleistung || waehrendUebergangErsetzt ||
     pruefdatum > stichtagUebergangEnde ||
     inverkehrbringenProdukt > erstmaligerRechtmaessigerEinsatz ||
     pruefdatum < erstmaligerRechtmaessigerEinsatz then
    false
  else
    match lesart with
    | .systematischVor20250628Erwg101 =>
      inverkehrbringenProdukt < stichtagGeltung &&
      erstmaligerRechtmaessigerEinsatz < stichtagGeltung
    | .grammatischVor20300628 =>
      erstmaligerRechtmaessigerEinsatz < stichtagUebergangEnde

/-- Art. 32 Abs. 1 UAbs. 2: Darf ein Dienstleistungsvertrag am `pruefdatum` noch unverändert
    fortbestehen, ohne an die EAA-Barrierefreiheitsanforderungen angepasst zu werden?
    Voraussetzungen: vor dem 28. Juni 2025 vereinbart (`< 20250628`), unverändert, noch nicht
    abgelaufen und nicht länger als 5 Jahre ab dem 28. Juni 2025 (`pruefdatum ≤ 20300628`). -/
def altvertragBestandsschutzArt32Abs1
    (vertragsschluss : DatumZahl)
    (vertragsablauf : DatumZahl)
    (unveraendert : Bool)
    (pruefdatum : DatumZahl) : Bool :=
  vertragsschluss < stichtagGeltung &&
  unveraendert &&
  pruefdatum ≤ vertragsablauf &&
  pruefdatum ≤ stichtagGeltung + intervallFuenfJahre

/-- Art. 32 Abs. 2 i. V. m. ErwG 101 Satz 2: Sachverhalt zur optionalen 20-Jahres-Übergangsregelung
    für Selbstbedienungsterminals, die vor dem 28. Juni 2025 rechtmäßig eingesetzt wurden. -/
structure SelbstbedienungsterminalUebergangArt32Abs2 where
  /-- Hat der Mitgliedstaat von der Option des Art. 32 Abs. 2 Gebrauch gemacht? -/
  mitgliedstaatNutztOption : Bool
  /-- Datum der erstmaligen Ingebrauchnahme des Selbstbedienungsterminals (`YYYYMMDD`; muss nach
      Art. 32 Abs. 2 i. V. m. ErwG 101 Satz 2 vor dem 28. Juni 2025 liegen). -/
  ingebrauchnahme : DatumZahl
  /-- Wurde das Terminal bereits vor dem 28. Juni 2025 rechtmäßig zur Dienstleistungserbringung
      eingesetzt? -/
  rechtmaessigVorStichtagEingesetzt : Bool
  /-- Wird das Terminal weiterhin zur Erbringung vergleichbarer Dienstleistungen eingesetzt? -/
  vergleichbareDienstleistung : Bool
  /-- Wurde das Terminal während des Übergangszeitraums vorzeitig ersetzt (ErwG 101 Satz 2:
      „solange sie in diesem Zeitraum nicht ersetzt werden“)? Bei `true` entfällt der
      Übergangsschutz. -/
  waehrendUebergangErsetzt : Bool := false
  /-- Ist die wirtschaftliche Nutzungsdauer des Terminals am `pruefdatum` noch nicht abgelaufen?
      Wertungs- und Tatsachenfrage (`none` → `.offen`). -/
  innerhalbWirtschaftlicherNutzungsdauer : Option Bool
  /-- Prüfzeitpunkt (`YYYYMMDD`). -/
  pruefdatum : DatumZahl
deriving DecidableEq, Repr

/-- Art. 32 Abs. 2 i. V. m. ErwG 101 Satz 2: Darf ein vor dem 28. Juni 2025 rechtmäßig eingesetztes
    Selbstbedienungsterminal am `pruefdatum` noch ohne EAA-Konformität weiterbetrieben werden?
    Voraussetzungen: nationale Option, erstmaliger rechtmäßiger Einsatz vor dem 28. Juni 2025,
    vergleichbare Dienstleistung, **keine vorzeitige Ersetzung** (ErwG 101 Satz 2) sowie
    Obergrenze des früheren Endes von wirtschaftlicher Nutzungsdauer und 20 Jahren nach
    Ingebrauchnahme (`pruefdatum ≤ ingebrauchnahme + 200000`). -/
def selbstbedienungsterminalUebergangZulaessigArt32Abs2
    (s : SelbstbedienungsterminalUebergangArt32Abs2) : Ergebnis :=
  if !s.mitgliedstaatNutztOption || !s.rechtmaessigVorStichtagEingesetzt ||
     !(s.ingebrauchnahme < stichtagGeltung) || !s.vergleichbareDienstleistung ||
     s.waehrendUebergangErsetzt then
    .nein
  else if s.pruefdatum < s.ingebrauchnahme then
    .nein
  else if s.pruefdatum > s.ingebrauchnahme + intervallZwanzigJahre then
    .nein
  else
    vonOption s.innerhalbWirtschaftlicherNutzungsdauer

/-- Art. 31 Abs. 2–3 i. V. m. Art. 4 Abs. 8: Gilt die Pflicht zur barrierefreien Beantwortung von
    Notrufen an die einheitliche europäische Notrufnummer 112 am `pruefdatum`?
    * Vor dem 28. Juni 2025: noch nicht (`.nein`).
    * Vom 28. Juni 2025 bis zum 27. Juni 2027: gilt grundsätzlich (`.ja`), es sei denn, der
      Mitgliedstaat hat einen Aufschub bis `aufschubBis` (höchstens `20270628`) beschlossen.
    * Ab dem 28. Juni 2027 (`≥ 20270628`): unionsweit zwingend (`.ja`), unabhängig von einem
      nationalen Aufschubbeschluss! -/
def notrufe112PflichtAktivArt31Abs3
    (pruefdatum : DatumZahl)
    (mitgliedstaatAufschubBis : Option DatumZahl) : Ergebnis :=
  if pruefdatum < stichtagGeltung then
    .nein
  else if pruefdatum ≥ stichtagNotrufe112Spaetestens then
    .ja
  else
    match mitgliedstaatAufschubBis with
    | none => .ja
    | some ziel =>
      let wirksamerBeginn := min ziel stichtagNotrufe112Spaetestens
      if pruefdatum ≥ wirksamerBeginn then .ja else .nein

/-! ## 2. Sachlicher Produkt- und Dienstleistungskatalog sowie Website-Ausnahmen (Art. 2, Art. 3) -/

/-- Produktkategorien nach Art. 2 Abs. 1 (inkl. Abgrenzungen aus Art. 3 Nr. 29, 38–39, 42). -/
inductive ProduktKategorieArt2Abs1 where
  /-- Hardwaresystem für Universalrechner für Verbraucher (Art. 2 Abs. 1 Buchst. a, Art. 3 Nr. 39). -/
  | universalrechnerHardware
  /-- Betriebssystem für Universalrechner für Verbraucher (Art. 2 Abs. 1 Buchst. a, Art. 3 Nr. 38). -/
  | betriebssystemUniversalrechner
  /-- Bootloader, BIOS oder Hochfahr- bzw. Installations-Firmware (ausdrücklich ausgenommen durch
      Art. 3 Nr. 38 Halbsatz 2). -/
  | biosBootloaderOderFirmware
  /-- Zahlungsterminal an einer physischen Verkaufsstelle (Art. 2 Abs. 1 Buchst. b Ziff. i,
      Art. 3 Nr. 29). -/
  | zahlungsterminalPhysisch
  /-- Virtuelle Zahlungsumgebung (kein Zahlungsterminal nach Art. 3 Nr. 29; ggf. als Dienstleistung
      nach Art. 2 Abs. 2 Buchst. d/f zu prüfen). -/
  | zahlungsumgebungVirtuell
  /-- Geldautomat für unter die Richtlinie fallende Dienstleistungen (Art. 2 Abs. 1 Buchst. b
      Ziff. ii 1. Spiegelstrich). -/
  | geldautomat (fuerErfassteDienstleistung : Bool)
  /-- Fahrausweisautomat für unter die Richtlinie fallende Dienstleistungen (2. Spiegelstrich). -/
  | fahrausweisautomat (fuerErfassteDienstleistung : Bool)
  /-- Check-in-Automat für unter die Richtlinie fallende Dienstleistungen (3. Spiegelstrich). -/
  | checkInAutomat (fuerErfassteDienstleistung : Bool)
  /-- Interaktives Selbstbedienungsterminal zur Bereitstellung von Informationen (4. Spiegelstrich);
      ausgenommen sind fest in Fahrzeuge, Luftfahrzeuge, Schiffe oder Schienenfahrzeuge eingebaute
      Terminals (`festInFahrzeugEingebaut = true`). -/
  | interaktivesInfoTerminal (fuerErfassteDienstleistung : Bool) (festInFahrzeugEingebaut : Bool)
  /-- Verbraucherendgerät mit interaktivem Leistungsumfang für elektronische Kommunikationsdienste
      (Art. 2 Abs. 1 Buchst. c, z. B. Smartphone, Router, Modem gemäß ErwG 30). -/
  | verbraucherendgeraetKommunikation
  /-- Verbraucherendgerät mit interaktivem Leistungsumfang für den Zugang zu audiovisuellen
      Mediendiensten (Art. 2 Abs. 1 Buchst. d, Art. 3 Nr. 7). -/
  | verbraucherendgeraetAudiovisuell
  /-- E-Book-Lesegerät (Art. 2 Abs. 1 Buchst. e, Art. 3 Nr. 42). -/
  | eBookLesegeraet
  /-- Sonstiges Produkt außerhalb des abschließenden Katalogs des Art. 2 Abs. 1. -/
  | sonstigesProduktNichtErfasst
deriving DecidableEq, Repr

/-- Fällt eine Produktkategorie sachlich in den Produktkatalog des Art. 2 Abs. 1? -/
def produktSachlichErfasstArt2Abs1 : ProduktKategorieArt2Abs1 → Bool
  | .universalrechnerHardware => true
  | .betriebssystemUniversalrechner => true
  | .biosBootloaderOderFirmware => false
  | .zahlungsterminalPhysisch => true
  | .zahlungsumgebungVirtuell => false
  | .geldautomat d => d
  | .fahrausweisautomat d => d
  | .checkInAutomat d => d
  | .interaktivesInfoTerminal d eingebaut => d && !eingebaut
  | .verbraucherendgeraetKommunikation => true
  | .verbraucherendgeraetAudiovisuell => true
  | .eBookLesegeraet => true
  | .sonstigesProduktNichtErfasst => false

/-- Handelt es sich um ein Selbstbedienungsterminal im Sinne des Art. 2 Abs. 1 Buchst. b (für das
    nach Art. 4 Abs. 2 UAbs. 2 die Verpackungs- und Anleitungsregeln des Anhangs I Abschnitt II nicht
    gelten)? -/
def istSelbstbedienungsterminalArt2Abs1b : ProduktKategorieArt2Abs1 → Bool
  | .zahlungsterminalPhysisch => true
  | .geldautomat d => d
  | .fahrausweisautomat d => d
  | .checkInAutomat d => d
  | .interaktivesInfoTerminal d eingebaut => d && !eingebaut
  | _ => false

/-- Verkehrsträger bei Personenverkehrsdiensten nach Art. 2 Abs. 2 Buchst. c und Art. 3 Nr. 31–36. -/
inductive VerkehrstraegerEAA where
  | luft
  | bus
  | schiene
  | schiff
  | uBahnStrassenbahnTrolleybus
deriving DecidableEq, Repr

/-- Gilt ein Verkehrsträger im Rahmen der Stadt-, Vorort- und Regionalverkehrs-Einschränkung nach
    Art. 3 Nr. 35–36? Ausdrücklich **nur** Eisenbahn, Bus, U-Bahn, Straßenbahn und Trolleybus —
    **nicht** Luft- und **nicht** Schiffsverkehr! -/
def verkehrstraegerFaelltUnterNahverkehrsdefinitionArt3Nr35_36 : VerkehrstraegerEAA → Bool
  | .bus | .schiene | .uBahnStrassenbahnTrolleybus => true
  | .luft | .schiff => false

/-- Die fünf Elemente von Personenverkehrsdiensten in Art. 2 Abs. 2 Buchst. c Ziff. i–v.
    Für Websites (Ziff. i), mobile Dienste/Apps (Ziff. ii) und elektronische Tickets/Ticketdienste
    (Ziff. iii) erfasst `mitOnlineVertragsschluss`, ob über den jeweiligen Kanal ein Online-Verkauf /
    Verbraucher-Vertragsschluss im Sinne des Art. 3 Nr. 30 (Dienstleistung im elektronischen
    Geschäftsverkehr, vgl. ErwG 35 und ErwG 43) stattfindet. -/
inductive VerkehrsdienstElementArt2Abs2c where
  /-- Ziff. i: Websites (`mitOnlineVertragsschluss = true` bei Online-Ticket-Shop nach Art. 3 Nr. 30,
      `false` bei reiner Fahrplan- oder Informationswebsite). -/
  | website (mitOnlineVertragsschluss : Bool)
  /-- Ziff. ii: auf Mobilgeräten angebotene Dienstleistungen einschl. mobiler Anwendungen
      (`mitOnlineVertragsschluss = true` bei Ticket-Shop-App nach Art. 3 Nr. 30). -/
  | mobilDienstOderApp (mitOnlineVertragsschluss : Bool)
  /-- Ziff. iii: elektronische Tickets und elektronische Ticketdienste
      (`mitOnlineVertragsschluss = true` bei elektronischem Ticketverkauf auf individuelle
      Verbraucheranfrage nach Art. 3 Nr. 30). -/
  | elektronischesTicketOderTicketdienst (mitOnlineVertragsschluss : Bool)
  /-- Ziff. iv: Verkehrsdienstinformationen inkl. Reiseinformationen in Echtzeit (bei
      Informationsbildschirmen beschränkt auf interaktive Bildschirme im Hoheitsgebiet der Union). -/
  | verkehrsInfo (istNichtInteraktiverBildschirm : Bool) (imUnionsgebiet : Bool)
  /-- Ziff. v: interaktive Selbstbedienungsterminals im Hoheitsgebiet der Union (mit Ausnahme
      fest in Fahrzeuge/Luftfahrzeuge/Schiffe/Schienenfahrzeuge eingebauter Terminals). -/
  | interaktivesSelbstbedienungsterminal (imUnionsgebiet : Bool) (festInFahrzeugEingebaut : Bool)
deriving DecidableEq, Repr

/-- Erfüllt das Element eines Personenverkehrsdienstes zugleich die Tatbestandsmerkmale einer
    Dienstleistung im elektronischen Geschäftsverkehr nach Art. 2 Abs. 2 Buchst. f i. V. m.
    Art. 3 Nr. 30 (Ferndienstleistung über Website oder Mobilgerät im Hinblick auf den Abschluss
    eines Verbrauchervertrags, vgl. ErwG 35 und ErwG 43)? -/
def elementIstECommerceArt3Nr30 : VerkehrsdienstElementArt2Abs2c → Bool
  | .website mitVertragsschluss => mitVertragsschluss
  | .mobilDienstOderApp mitVertragsschluss => mitVertragsschluss
  | .elektronischesTicketOderTicketdienst mitVertragsschluss => mitVertragsschluss
  | .verkehrsInfo _ _ => false
  | .interaktivesSelbstbedienungsterminal _ _ => false

/-- Auslegungslesart zur Normkonkurrenz zwischen der Nahverkehrsausnahme in Art. 2 Abs. 2 Buchst. c
    (Stadt-, Vorort- und Regionalverkehrsdienste: nur Elemente unter Ziff. v) und Art. 2 Abs. 2
    Buchst. f i. V. m. Art. 3 Nr. 30 (Dienstleistungen im elektronischen Geschäftsverkehr /
    Online-Ticketverkauf gemäß ErwG 35 und ErwG 43). -/
inductive LesartNahverkehrVsECommerce where
  /-- **Spezialitätslesart (Art. 2 Abs. 2 Buchst. c als lex specialis):** Die ausdrückliche
      Beschränkung von Stadt-, Vorort- und Regionalverkehrsdiensten auf Ziff. v (Art. 2 Abs. 2
      Buchst. c) und die Befreiung von Anhang I Abschnitt III (Art. 4 Abs. 3 UAbs. 1) sperren
      auch Online-Ticket-Websites und Ticket-Shop-Apps im Nahverkehr. -/
  | spezialitaetArt2Abs2c
  /-- **Kumulative E-Commerce-Überlagerung (ErwG 35 & ErwG 43 i. V. m. Art. 2 Abs. 2 Buchst. f):**
      Bietet ein Stadt-, Vorort- oder Regionalverkehrsunternehmen eine Website, mobile App oder
      einen elektronischen Ticketdienst mit Verbraucher-Vertragsschlussfunktion (Online-Ticketverkauf)
      nach Art. 3 Nr. 30 an, greift neben Art. 2 Abs. 2 Buchst. c eigenständig Art. 2 Abs. 2
      Buchst. f samt Anhang I Abschnitten III und IV (Buchst. g); nur reine
      Informations-Websites/Apps ohne Online-Vertragsschluss bleiben ausgenommen. -/
  | kumulativECommerceErwg35_43
deriving DecidableEq, Repr

/-- Dienstleistungskategorien nach Art. 2 Abs. 2 (für Verbraucher erbracht). -/
inductive DienstleistungsKategorieArt2Abs2 where
  /-- Art. 2 Abs. 2 Buchst. a: elektronische Kommunikationsdienste (ohne reine M2M-Übertragung). -/
  | elektronischeKommunikation (nurM2mUebertragungsdienst : Bool)
  /-- Art. 2 Abs. 2 Buchst. b: Dienste, die den Zugang zu audiovisuellen Mediendiensten
      ermöglichen (inkl. EPG nach Art. 3 Nr. 6). -/
  | zugangAudiovisuelleMediendienste
  /-- Art. 2 Abs. 2 Buchst. c: Elemente von Personenverkehrsdiensten.
      `istStadtVorortOderRegional` kennzeichnet Stadt-, Vorort- oder Regionalverkehr im Sinne von
      Art. 3 Nr. 35–36 (greift nach dem Wortlaut nur für Eisenbahn, Bus, U-Bahn, Straßenbahn und
      Trolleybus!). -/
  | personenbefoerderung (traeger : VerkehrstraegerEAA)
      (istStadtVorortOderRegional : Bool) (element : VerkehrsdienstElementArt2Abs2c)
  /-- Art. 2 Abs. 2 Buchst. d: Bankdienstleistungen für Verbraucher (Art. 3 Nr. 28). -/
  | bankdienstleistungVerbraucher
  /-- Art. 2 Abs. 2 Buchst. e: E-Books und hierfür bestimmte Software (Art. 3 Nr. 41). -/
  | eBookUndSoftware
  /-- Art. 2 Abs. 2 Buchst. f: Dienstleistungen im elektronischen Geschäftsverkehr (Art. 3 Nr. 30). -/
  | elektronischerGeschaeftsverkehr
  /-- Sonstige Dienstleistung außerhalb des abschließenden Katalogs des Art. 2 Abs. 2. -/
  | sonstigeDienstleistungNichtErfasst
deriving DecidableEq, Repr

/-- Fällt eine Dienstleistung sachlich unter den Katalog des Art. 2 Abs. 2?
    * Bei `personenbefoerderung`: Stadt-, Vorort- und Regionalverkehr (nur bei den Verkehrsträgern
      des Art. 3 Nr. 35–36) erfasst nach Art. 2 Abs. 2 Buchst. c unmittelbar nur Ziff. v
      (`interaktivesSelbstbedienungsterminal` im Unionsgebiet, nicht fest im Fahrzeug eingebaut).
      Bei Online-Ticketverkauf (Website/App/Ticketdienst mit Vertragsschluss nach Art. 3 Nr. 30)
      entscheidet `lesart` (`LesartNahverkehrVsECommerce`) über die kumulative Überlagerung durch
      Art. 2 Abs. 2 Buchst. f gemäß ErwG 35 und ErwG 43!
    * Bei Ziff. iv sind nicht-interaktive Informationsbildschirme sowie Bildschirme außerhalb des
      Unionsgebiets ausgenommen.
    * Bei `uBahnStrassenbahnTrolleybus` ohne Stadt-, Vorort- oder Regionalcharakter: im Grundsatz
      sind in Art. 2 Abs. 2 Buchst. c nur Luft-, Bus-, Schienen- und Schiffsverkehr genannt; im
      Stadt-, Vorort- und Regionalverkehr greift über Art. 3 Nr. 35–36 Ziff. v (und unter
      `.kumulativECommerceErwg35_43` ggf. Buchst. f für Ticket-Shops). -/
def dienstleistungSachlichErfasstArt2Abs2
    (lesart : LesartNahverkehrVsECommerce) : DienstleistungsKategorieArt2Abs2 → Bool
  | .elektronischeKommunikation nurM2m => !nurM2m
  | .zugangAudiovisuelleMediendienste => true
  | .personenbefoerderung traeger istNahverkehr element =>
    let nahverkehrsRegime :=
      istNahverkehr && verkehrstraegerFaelltUnterNahverkehrsdefinitionArt3Nr35_36 traeger
    if nahverkehrsRegime then
      match element with
      | .interaktivesSelbstbedienungsterminal inEu eingebaut => inEu && !eingebaut
      | _ =>
        match lesart with
        | .spezialitaetArt2Abs2c => false
        | .kumulativECommerceErwg35_43 => elementIstECommerceArt3Nr30 element
    else
      match traeger with
      | .uBahnStrassenbahnTrolleybus => false
      | _ =>
        match element with
        | .website _ | .mobilDienstOderApp _ | .elektronischesTicketOderTicketdienst _ => true
        | .verkehrsInfo nichtInteraktiv inEu => !nichtInteraktiv && inEu
        | .interaktivesSelbstbedienungsterminal inEu eingebaut => inEu && !eingebaut
  | .bankdienstleistungVerbraucher => true
  | .eBookUndSoftware => true
  | .elektronischerGeschaeftsverkehr => true
  | .sonstigeDienstleistungNichtErfasst => false

/-- Handelt es sich um einen Stadt-, Vorort- oder Regionalverkehrsdienst im Sinne des Art. 3
    Nr. 35–36 (für den nach Art. 4 Abs. 3 UAbs. 1 Anhang I Abschnitt III entfällt und allein
    Anhang I Abschnitt IV Buchst. d gilt)? -/
def istNahverkehrsdienstArt3Nr35_36 : DienstleistungsKategorieArt2Abs2 → Bool
  | .personenbefoerderung traeger true _ =>
    verkehrstraegerFaelltUnterNahverkehrsdefinitionArt3Nr35_36 traeger
  | _ => false

/-- Inhaltsarten von Websites und mobilen Anwendungen für die Ausnahmen des Art. 2 Abs. 4. -/
inductive WebsiteOderAppInhaltArt2Abs4 where
  /-- Regulärer Inhalt ohne Ausnahmetatbestand des Art. 2 Abs. 4. -/
  | regulaererInhalt
  /-- Buchst. a: aufgezeichnete zeitbasierte Medien mit Veröffentlichungsdatum (`YYYYMMDD`).
      Ausgenommen nur bei Veröffentlichung **vor dem 28. Juni 2025**. -/
  | aufgezeichnetesZeitbasiertesMedium (veroeffentlicht : DatumZahl)
  /-- Buchst. b: Dateiformat einer Büro-Anwendung mit Veröffentlichungsdatum (`YYYYMMDD`).
      Ausgenommen nur bei Veröffentlichung **vor dem 28. Juni 2025**. -/
  | bueroDateiformat (veroeffentlicht : DatumZahl)
  /-- Buchst. c: Online-Karte / Kartendienst. Bei Navigationszwecken gilt die Ausnahme **nur**,
      sofern wesentliche Informationen barrierefrei zugänglich in digitaler Form bereitgestellt
      werden (`wesentlicheInfosBarrierefreiDigital = some true`). -/
  | onlineKarte (fuerNavigationszwecke : Bool)
      (wesentlicheInfosBarrierefreiDigital : Option Bool)
  /-- Buchst. d: Inhalte von Dritten — ausgenommen nur, wenn vom Wirtschaftsakteur **weder**
      finanziert **noch** entwickelt **noch** unter dessen Kontrolle stehend. -/
  | drittinhalt (vomAkteurFinanziert : Option Bool)
      (vomAkteurEntwickelt : Option Bool)
      (unterKontrolleDesAkteurs : Option Bool)
  /-- Buchst. e: Archiv-Inhalt — ausgenommen nur, wenn nach dem 28. Juni 2025 weder aktualisiert
      noch überarbeitet. -/
  | archivInhalt (nachStichtagAktualisiertOderUeberarbeitet : Bool)
deriving DecidableEq, Repr

/-- Art. 2 Abs. 4: Ist ein bestimmter Inhalt einer Website oder mobilen Anwendung vom
    Geltungsbereich der Richtlinie **ausgenommen**?
    * `.ja` = Inhalt ist nach Art. 2 Abs. 4 ausgenommen.
    * `.nein` = Inhalt ist nicht ausgenommen (unterliegt der Richtlinie).
    * `.offen` = Ausnahme hängt an einer ungeklärten Tatsachen- oder Wertungsfrage (`none`). -/
def websiteInhaltAusgenommenArt2Abs4 : WebsiteOderAppInhaltArt2Abs4 → Ergebnis
  | .regulaererInhalt => .nein
  | .aufgezeichnetesZeitbasiertesMedium veroeff => vonBool (veroeff < stichtagGeltung)
  | .bueroDateiformat veroeff => vonBool (veroeff < stichtagGeltung)
  | .onlineKarte fuerNav wesentlBarrierefrei =>
    if !fuerNav then .ja else vonOption wesentlBarrierefrei
  | .drittinhalt fin entw kontr =>
    -- Ausgenommen nur, wenn alle drei Kriterien verneint (`some false`) sind.
    ergebnisUnd (ergebnisNicht (vonOption fin)) <|
    ergebnisUnd (ergebnisNicht (vonOption entw))
      (ergebnisNicht (vonOption kontr))
  | .archivInhalt aktualisiert => vonBool (!aktualisiert)

/-! ## 3. Unternehmensgrößen, Kleinstunternehmen-Befreiung und Anhang-I-Anforderungen (Art. 3 Nr. 23–24, Art. 4) -/

/-- Einfache Unternehmenskennzahlen (Beschäftigte, Jahresumsatz und Jahresbilanzsumme in vollen Euro). -/
structure EinzelKennzahlen where
  /-- Anzahl der beschäftigten Personen. -/
  beschaeftigte : Nat
  /-- Jahresumsatz in Euro. -/
  jahresumsatzEur : Nat
  /-- Jahresbilanzsumme in Euro. -/
  jahresbilanzsummeEur : Nat
deriving DecidableEq, Repr

/-- Kennzahlen eines Unternehmens für Art. 3 Nr. 23 und Nr. 24 (in vollen Euro), einschließlich
    optionaler Konzern- oder Verbundkennzahlen nach Empfehlung 2003/361/EG (Zurechnung verbundener und
    Partnerunternehmen sowie Umgehungsrechtsprechung wie EuGH *HaTeFo*, C-110/13, gem. ErwG 53).
    Bei `zugerechneteGesamtKennzahlen = none` liegt ein eigenständiges Unternehmen vor. -/
structure UnternehmensKennzahlen where
  /-- Eigene Anzahl der beschäftigten Personen der Rechtseinheit. -/
  beschaeftigte : Nat
  /-- Eigener Jahresumsatz der Rechtseinheit in Euro. -/
  jahresumsatzEur : Nat
  /-- Eigene Jahresbilanzsumme der Rechtseinheit in Euro. -/
  jahresbilanzsummeEur : Nat
  /-- Optionale Gesamtkennzahlen nach Zurechnung verbundener und Partnerunternehmen gemäß
      Empfehlung 2003/361/EG und Umgehungsrechtsprechung (EuGH C-110/13 *HaTeFo*, ErwG 53). -/
  zugerechneteGesamtKennzahlen : Option EinzelKennzahlen := none
deriving DecidableEq, Repr

/-- Auslegungslesart zur Berechnung der Unternehmensgrößen-Schwellen (Art. 3 Nr. 23–24 vs. ErwG 53):
    * Der operative Wortlaut des Art. 3 Nr. 23–24 enthält keinen ausdrücklichen Verweis auf die
      KMU-Empfehlung 2003/361/EG und nennt allein die Schwellenwerte „des Unternehmens“.
    * **ErwG 53** verlangt demgegenüber ausdrücklich, dass Kleinstunternehmen und KMU „die
      Anforderungen der Empfehlung der Kommission 2003/361/EG und der einschlägigen Rechtsprechung,
      die darauf ausgerichtet ist, eine Umgehung der Bestimmungen der Empfehlung zu unterbinden,
      wirklich erfüllen“ (insbesondere Zurechnung verbundener und Partnerunternehmen sowie
      EuGH C-110/13 *HaTeFo*). -/
inductive LesartKleinstunternehmenArt3Nr23 where
  /-- Reiner Art.-3-Nr.-23-Wortlaut: maßgeblich sind allein die eigenen Kennzahlen der
      Rechtseinheit (ohne Zurechnung verbundener oder Partnerunternehmen). -/
  | wortlautArt3Nr23EigeneKennzahlen
  /-- Systematisch-teleologische Lesart nach **ErwG 53**: Zurechnung verbundener und
      Partnerunternehmen nach Empfehlung 2003/361/EG samt Umgehungsrechtsprechung
      (EuGH C-110/13 *HaTeFo*). -/
  | erwg53Empfehlung2003_361Zurechnung
deriving DecidableEq, Repr

/-- Bestimmt die nach der gewählten `LesartKleinstunternehmenArt3Nr23` maßgeblichen Kennzahlen.
    Bei Zurechnung nach ErwG 53 können Verbundkennzahlen die eigenen Kennzahlen nie unterschreiten
    (`max`). -/
def massgeblicheKennzahlenArt3 (lesart : LesartKleinstunternehmenArt3Nr23)
    (u : UnternehmensKennzahlen) : EinzelKennzahlen :=
  match lesart with
  | .wortlautArt3Nr23EigeneKennzahlen =>
    ⟨u.beschaeftigte, u.jahresumsatzEur, u.jahresbilanzsummeEur⟩
  | .erwg53Empfehlung2003_361Zurechnung =>
    match u.zugerechneteGesamtKennzahlen with
    | none => ⟨u.beschaeftigte, u.jahresumsatzEur, u.jahresbilanzsummeEur⟩
    | some v =>
      ⟨max u.beschaeftigte v.beschaeftigte,
       max u.jahresumsatzEur v.jahresumsatzEur,
       max u.jahresbilanzsummeEur v.jahresbilanzsummeEur⟩

/-- Beschäftigtenschwelle für Kleinstunternehmen (Art. 3 Nr. 23): `< 10` Personen. -/
def schwelleKleinstBeschaeftigte : Nat := 10

/-- Finanzschwelle für Kleinstunternehmen (Art. 3 Nr. 23): `≤ 2 000 000 EUR` Umsatz oder Bilanz. -/
def schwelleKleinstEur : Nat := 2000000

/-- Beschäftigtenschwelle für KMU (Art. 3 Nr. 24): `< 250` Personen. -/
def schwelleKmuBeschaeftigte : Nat := 250

/-- Umsatzschwelle für KMU (Art. 3 Nr. 24): `≤ 50 000 000 EUR`. -/
def schwelleKmuUmsatzEur : Nat := 50000000

/-- Bilanzsummenschwelle für KMU (Art. 3 Nr. 24): `≤ 43 000 000 EUR`. -/
def schwelleKmuBilanzEur : Nat := 43000000

/-- Unternehmensgrößenklasse nach Art. 3 Nr. 23–24 (disjunkt, da Nr. 24 Kleinstunternehmen
    ausdrücklich ausnimmt). -/
inductive UnternehmensgroesseEAA where
  /-- Art. 3 Nr. 23: `< 10` Beschäftigte und (Umsatz `≤ 2 Mio. EUR` oder Bilanz `≤ 2 Mio. EUR`). -/
  | kleinstunternehmen
  /-- Art. 3 Nr. 24: kein Kleinstunternehmen, `< 250` Beschäftigte und (Umsatz `≤ 50 Mio. EUR` oder
      Bilanz `≤ 43 Mio. EUR`). -/
  | kmuOhneKleinstunternehmen
  /-- Großunternehmen (oberhalb der KMU-Schwellen). -/
  | grossunternehmen
deriving DecidableEq, Repr

/-- Art. 3 Nr. 23 (i. V. m. ErwG 53): Ist das Unternehmen ein Kleinstunternehmen? -/
def istKleinstunternehmenArt3Nr23 (lesart : LesartKleinstunternehmenArt3Nr23)
    (u : UnternehmensKennzahlen) : Bool :=
  let k := massgeblicheKennzahlenArt3 lesart u
  k.beschaeftigte < schwelleKleinstBeschaeftigte &&
  (k.jahresumsatzEur ≤ schwelleKleinstEur || k.jahresbilanzsummeEur ≤ schwelleKleinstEur)

/-- Art. 3 Nr. 24 (i. V. m. ErwG 53): Ist das Unternehmen ein KMU (mit Ausnahme von
    Kleinstunternehmen)? -/
def istKmuOhneKleinstArt3Nr24 (lesart : LesartKleinstunternehmenArt3Nr23)
    (u : UnternehmensKennzahlen) : Bool :=
  let k := massgeblicheKennzahlenArt3 lesart u
  !istKleinstunternehmenArt3Nr23 lesart u &&
  k.beschaeftigte < schwelleKmuBeschaeftigte &&
  (k.jahresumsatzEur ≤ schwelleKmuUmsatzEur || k.jahresbilanzsummeEur ≤ schwelleKmuBilanzEur)

/-- Bestimmt die eindeutige Unternehmensgrößenklasse nach Art. 3 Nr. 23–24 (i. V. m. ErwG 53). -/
def unternehmensgroesseArt3 (lesart : LesartKleinstunternehmenArt3Nr23)
    (u : UnternehmensKennzahlen) : UnternehmensgroesseEAA :=
  if istKleinstunternehmenArt3Nr23 lesart u then .kleinstunternehmen
  else if istKmuOhneKleinstArt3Nr24 lesart u then .kmuOhneKleinstunternehmen
  else .grossunternehmen

/-- Tätigkeitsart des Wirtschaftsakteurs im Hinblick auf die asymmetrische Befreiung nach
    Art. 4 Abs. 5 und Art. 14 Abs. 4 / Abs. 8. -/
inductive TaetigkeitsbereichAkteur where
  /-- Mit Produkten befasster Wirtschaftsakteur (Hersteller, Bevollmächtigter, Importeur, Händler). -/
  | produkt
  /-- Dienstleistungserbringer (Art. 3 Nr. 4). -/
  | dienstleistung
deriving DecidableEq, Repr

/-- Art. 4 Abs. 5: Ist das Unternehmen von den Barrierefreiheitsanforderungen nach Art. 4 und allen
    damit zusammenhängenden Verpflichtungen ausgenommen?
    **Zentrale Asymmetrie der Richtlinie:** Die Vollbefreiung des Art. 4 Abs. 5 gilt ausschließlich
    für Kleinstunternehmen, die **Dienstleistungen** anbieten — **nicht** für Kleinstunternehmen,
    die mit **Produkten** befasst sind (ErwG 70 vs. ErwG 71). -/
def befreitAlsKleinstunternehmenArt4Abs5 (lesart : LesartKleinstunternehmenArt3Nr23)
    (bereich : TaetigkeitsbereichAkteur)
    (u : UnternehmensKennzahlen) : Bool :=
  match bereich with
  | .dienstleistung => istKleinstunternehmenArt3Nr23 lesart u
  | .produkt => false

/-- Übersicht der für ein Produkt bzw. eine Dienstleistung einschlägigen verbindlichen Abschnitte
    des Anhangs I gemäß Art. 4 Abs. 2, 3, 5 und 8. -/
structure AnhangIPflichtAbschnitte where
  abschnittI : Bool
  abschnittII : Bool
  abschnittIII : Bool
  abschnittIV : Bool
  abschnittV : Bool
deriving DecidableEq, Repr

/-- Art. 4 Abs. 2: Verpflichtende Abschnitte des Anhangs I für ein sachlich erfasstes Produkt.
    Alle erfassten Produkte müssen Abschnitt I erfüllen; Abschnitt II (Verpackung/Anleitungen) gilt
    für alle erfassten Produkte **mit Ausnahme von Selbstbedienungsterminals** (Art. 4 Abs. 2
    UAbs. 2). Kleinstunternehmen sind bei Produkten **nicht** befreit. -/
def anhangIPflichtFuerProduktArt4Abs2 (k : ProduktKategorieArt2Abs1) : AnhangIPflichtAbschnitte :=
  if !produktSachlichErfasstArt2Abs1 k then
    ⟨false, false, false, false, false⟩
  else
    ⟨true, !istSelbstbedienungsterminalArt2Abs1b k, false, false, false⟩

/-- Art. 4 Abs. 3 und Abs. 5: Verpflichtende Abschnitte des Anhangs I für eine sachlich erfasste
    Dienstleistung.
    * Kleinstunternehmen (Art. 4 Abs. 5, nach gewählter `lesartKleinst`): vollständig befreit
      (alle Felder `false`).
    * Stadt-, Vorort- und Regionalverkehrsdienste (Art. 4 Abs. 3 UAbs. 1): für
      Selbstbedienungsterminals (Ziff. v) entfällt Abschnitt III, es gilt allein Abschnitt IV
      Buchst. d. Greift hingegen unter `lesartNah = .kumulativECommerceErwg35_43` für einen
      Online-Ticket-Shop eigenständig Art. 2 Abs. 2 Buchst. f (elektronischer Geschäftsverkehr,
      ErwG 35 & 43), gelten sowohl Abschnitt III als auch Abschnitt IV (Buchst. g)!
    * Alle übrigen erfassten Dienstleistungen (Nicht-Kleinstunternehmen): Abschnitt III und IV. -/
def anhangIPflichtFuerDienstleistungArt4Abs3
    (lesartNah : LesartNahverkehrVsECommerce)
    (lesartKleinst : LesartKleinstunternehmenArt3Nr23)
    (k : DienstleistungsKategorieArt2Abs2)
    (u : UnternehmensKennzahlen) : AnhangIPflichtAbschnitte :=
  if !dienstleistungSachlichErfasstArt2Abs2 lesartNah k ||
     istKleinstunternehmenArt3Nr23 lesartKleinst u then
    ⟨false, false, false, false, false⟩
  else if istNahverkehrsdienstArt3Nr35_36 k then
    match k with
    | .personenbefoerderung _ _ el =>
      if lesartNah == .kumulativECommerceErwg35_43 && elementIstECommerceArt3Nr30 el then
        ⟨false, false, true, true, false⟩
      else
        ⟨false, false, false, true, false⟩
    | _ => ⟨false, false, false, true, false⟩
  else
    ⟨false, false, true, true, false⟩

/-! ## 4. Grundlegende Veränderung und unverhältnismäßige Belastung (Art. 14 & Anhang VI) -/

/-- Sachverhalt zur **anforderungsbezogenen** Prüfung einer Ausnahme nach Art. 14 Abs. 1–8
    i. V. m. Anhang VI.
    Wichtig (Art. 14 Abs. 1 „nur insoweit“, ErwG 66 & 69, Art. 16 Abs. 1 Satz 2): Die Beurteilung
    bezieht sich stets auf eine **konkrete einzelne Barrierefreiheitsanforderung** (bzw. ein
    konkret abgrenzbares Anforderungsbündel) — niemals pauschal als Alles-oder-nichts-Befreiung
    für das gesamte Produkt oder die gesamte Dienstleistung! -/
structure AusnahmeLageArt14 where
  /-- Produktakteur oder Dienstleistungserbringer. -/
  bereich : TaetigkeitsbereichAkteur
  /-- Unternehmenskennzahlen (Art. 3 Nr. 23–24 i. V. m. ErwG 53). -/
  unternehmen : UnternehmensKennzahlen
  /-- Art. 14 Abs. 1 Buchst. a: Würde die Einhaltung **dieser konkreten Anforderung** eine
      wesentliche Änderung erfordern, die zu einer grundlegenden Veränderung der Wesensmerkmale
      des Produkts/der Dienstleistung führt? -/
  grundlegendeVeraenderung : Option Bool
  /-- Art. 14 Abs. 1 Buchst. b i. V. m. Anhang VI (und ErwG 66: keine bloße mangelnde Priorität,
      Zeit oder Kenntnis): Führt die Einhaltung **dieser konkreten Anforderung** zu einer
      unverhältnismäßigen Belastung? -/
  unverhaeltnismaessigeBelastungAnhangVI : Option Bool
  /-- Art. 14 Abs. 6: Hat der Wirtschaftsakteur zu Zwecken der Verbesserung der Barrierefreiheit
      nichteigene (öffentliche oder private) Mittel erhalten? -/
  erhaeltFremdmittelFuerBarrierefreiheit : Bool
deriving DecidableEq, Repr

/-- Art. 14 Abs. 1 Buchst. a: Ist die Berufung auf eine grundlegende Veränderung der Wesensmerkmale
    für die konkret geprüfte Anforderung begründet? (Wird durch Fremdmittel nach Art. 14 Abs. 6
    **nicht** ausgeschlossen!) -/
def ausnahmeGrundlegendeVeraenderungArt14Abs1a (l : AusnahmeLageArt14) : Ergebnis :=
  vonOption l.grundlegendeVeraenderung

/-- Art. 14 Abs. 1 Buchst. b i. V. m. Abs. 6: Ist die Berufung auf eine unverhältnismäßige
    Belastung für die konkret geprüfte Anforderung zulässig und begründet?
    Bei Erhalt nichteigener öffentlicher oder privater Mittel zur Verbesserung der Barrierefreiheit
    ist die Berufung auf Abs. 1 Buchst. b zwingend ausgeschlossen (`.nein`, Art. 14 Abs. 6). -/
def ausnahmeUnverhaeltnismaessigeBelastungArt14Abs1b (l : AusnahmeLageArt14) : Ergebnis :=
  if l.erhaeltFremdmittelFuerBarrierefreiheit then .nein
  else vonOption l.unverhaeltnismaessigeBelastungAnhangVI

/-- Art. 14 Abs. 1 und Abs. 6 („nur insoweit“): Greift für die **konkret geprüfte
    Barrierefreiheitsanforderung** eine Ausnahme nach Art. 14 Abs. 1 (grundlegende Veränderung
    **oder** zulässige unverhältnismäßige Belastung)?
    * **Teilbefreiung statt Gesamtbefreiung:** Alle übrigen Barrierefreiheitsanforderungen des
      Anhangs I, die weder eine grundlegende Veränderung noch eine unverhältnismäßige Belastung
      bewirken, bleiben uneingeschränkt anwendbar (ErwG 66 & 69; Ausweisung der konkret betroffenen
      Anforderungen in der EU-Konformitätserklärung nach Art. 16 Abs. 1 Satz 2).
    * Kleinstunternehmen-Dienstleistungserbringer sind bereits vollständig nach Art. 4 Abs. 5
      ausgenommen und bedürfen keiner Art.-14-Beurteilung (ErwG 70). -/
def ausnahmeNachArt14Abs1Begruendet (l : AusnahmeLageArt14) : Ergebnis :=
  ergebnisOder
    (ausnahmeGrundlegendeVeraenderungArt14Abs1a l)
    (ausnahmeUnverhaeltnismaessigeBelastungArt14Abs1b l)

/-- Anforderungsbezogene Rechtsfolge des Art. 14 Abs. 1 („nur insoweit“, ErwG 66 & 69):
    trennt ausdrücklich zwischen der **Teilbefreiung nur für die betroffene Anforderung** (bei
    Fortgeltung aller übrigen Anhang-I-Anforderungen) und der vollen Bindung. -/
inductive Art14TeilbefreiungErgebnis where
  /-- Die konkret geprüfte Barrierefreiheitsanforderung entfällt nach Art. 14 Abs. 1; alle übrigen
      Barrierefreiheitsanforderungen gelten uneingeschränkt fort (ErwG 66). -/
  | teilbefreiungNurFuerDieseAnforderung
  /-- Keine Ausnahme nach Art. 14 Abs. 1: auch diese Anforderung gilt uneingeschränkt. -/
  | volleBindungAuchFuerDieseAnforderung
  /-- Tatsachen- oder Wertungsgrundlage ungeklärt (`none`). -/
  | offen
deriving DecidableEq, Repr

/-- Art. 14 Abs. 1 („nur insoweit“): Bestimmt die anforderungsbezogene Teilbefreiungswirkung. -/
def art14AnforderungsbezogeneWirkung (l : AusnahmeLageArt14) : Art14TeilbefreiungErgebnis :=
  match ausnahmeNachArt14Abs1Begruendet l with
  | .ja => .teilbefreiungNurFuerDieseAnforderung
  | .nein => .volleBindungAuchFuerDieseAnforderung
  | .offen => .offen

/-- Art. 14 Abs. 3–4: Besteht eine Pflicht zur **Dokumentation** der Beurteilung nach Art. 14 Abs. 2?
    * Dienstleistungs-Kleinstunternehmen: vollständig von Art. 4 Abs. 3 und allen damit
      zusammenhängenden Pflichten befreit (Art. 4 Abs. 5 → `false`).
    * Produkt-Kleinstunternehmen: ausdrücklich von der **Dokumentationspflicht** des Abs. 3
      ausgenommen (Art. 14 Abs. 4 Satz 1 → `false`), müssen aber auf Behördenverlangen die
      maßgeblichen Fakten übermitteln (Art. 14 Abs. 4 Satz 2)!
    * Alle übrigen Wirtschaftsakteure: dokumentationspflichtig (`true`). -/
def dokumentationspflichtArt14Abs3_4 (lesart : LesartKleinstunternehmenArt3Nr23)
    (bereich : TaetigkeitsbereichAkteur)
    (u : UnternehmensKennzahlen) : Bool :=
  match bereich with
  | .dienstleistung => !istKleinstunternehmenArt3Nr23 lesart u
  | .produkt => !istKleinstunternehmenArt3Nr23 lesart u

/-- Art. 14 Abs. 4 Satz 2: Besteht auf Verlangen der Marktüberwachungsbehörde die Pflicht eines
    produktbezogenen Kleinstunternehmens, das sich auf Art. 14 Abs. 1 beruft, die maßgeblichen
    Fakten zu übermitteln? -/
def faktenUebermittlungAufVerlangenArt14Abs4 (lesart : LesartKleinstunternehmenArt3Nr23)
    (bereich : TaetigkeitsbereichAkteur)
    (u : UnternehmensKennzahlen) (beruftSichAufArt14Abs1 : Bool) : Bool :=
  bereich == .produkt && istKleinstunternehmenArt3Nr23 lesart u && beruftSichAufArt14Abs1

/-- Art. 14 Abs. 3 Satz 2: Liegt das `pruefdatum` noch innerhalb der **5-Jahres-Aufbewahrungsfrist**
    ab der letzten Bereitstellung des Produkts auf dem Markt bzw. der letzten Erbringung der
    Dienstleistung? -/
def aufbewahrungspflichtArt14Abs3Aktiv (letzteBereitstellungOderErbringung pruefdatum : DatumZahl) :
    Bool :=
  pruefdatum ≥ letzteBereitstellungOderErbringung &&
  pruefdatum ≤ letzteBereitstellungOderErbringung + intervallFuenfJahre

/-- Art. 14 Abs. 5: Muss ein Dienstleistungserbringer, der sich auf unverhältnismäßige Belastung
    (Art. 14 Abs. 1 Buchst. b) beruft, seine Beurteilung am `pruefdatum` erneut ausführen?
    * Gilt **nur** für Dienstleistungserbringer (nicht für Produkthersteller!) und nur bei Berufung
      auf Abs. 1 Buchst. b (nicht Abs. 1 Buchst. a), nicht für befreite Kleinstunternehmen.
    * Auslöser (alternativ): (a) Veränderung der angebotenen Dienstleistung, (b) Aufforderung der
      zuständigen Behörde oder (c) Ablauf von mehr als fünf Kalenderjahren seit der letzten
      Beurteilung (`pruefdatum > letzteBeurteilung + 50000`). -/
def neubewertungErforderlichArt14Abs5
    (lesart : LesartKleinstunternehmenArt3Nr23)
    (bereich : TaetigkeitsbereichAkteur)
    (u : UnternehmensKennzahlen)
    (berufungAufAbs1b : Bool)
    (dienstleistungVeraendert : Bool)
    (behoerdeFordertAuf : Bool)
    (letzteBeurteilung pruefdatum : DatumZahl) : Bool :=
  if bereich != .dienstleistung || istKleinstunternehmenArt3Nr23 lesart u || !berufungAufAbs1b then
    false
  else
    dienstleistungVeraendert || behoerdeFordertAuf ||
    pruefdatum > letzteBeurteilung + intervallFuenfJahre

/-- Art. 14 Abs. 8: Muss der Wirtschaftsakteur die zuständige Marktüberwachungs- oder
    Dienstleistungs-Konformitätsbehörde unterrichten, wenn er sich auf Art. 14 Abs. 1 beruft?
    Unterabsatz 2 nimmt **sämtliche Kleinstunternehmen** (sowohl für Produkte als auch für
    Dienstleistungen) ausdrücklich von dieser Anzeigepflicht aus! -/
def anzeigepflichtBehoerdeArt14Abs8 (lesart : LesartKleinstunternehmenArt3Nr23)
    (u : UnternehmensKennzahlen) (beruftSichAufArt14Abs1 : Bool) :
    Bool :=
  beruftSichAufArt14Abs1 && !istKleinstunternehmenArt3Nr23 lesart u

/-! ## Beweise, beidseitige Grenzwerte, Asymmetrien und Lesarten-Divergenzen -/

/-- Art. 2 Abs. 1–2 vs. Art. 31 Abs. 2: Exakter beidseitiger Grenzwertsatz und eintägige
    Lesarten-Divergenz am Stichtag **28. Juni 2025** (`20250628`).
    * Am `20250627`: unter beiden Lesarten `false`.
    * Am `20250628`: `.strengerWortlautNach28Juni` liefert `false` („nach dem 28. Juni 2025“),
      `.systematischAb28JuniArt31` liefert `true` („ab dem 28. Juni 2025“).
    * Am `20250629`: unter beiden Lesarten `true`. -/
theorem stichtag20250628_grenzen_und_divergenz (datum : DatumZahl) :
    (datum < 20250628 →
      imZeitlichenGeltungsbereich .strengerWortlautNach28Juni datum = false ∧
      imZeitlichenGeltungsbereich .systematischAb28JuniArt31 datum = false) ∧
    (datum > 20250628 →
      imZeitlichenGeltungsbereich .strengerWortlautNach28Juni datum = true ∧
      imZeitlichenGeltungsbereich .systematischAb28JuniArt31 datum = true) ∧
    imZeitlichenGeltungsbereich .strengerWortlautNach28Juni 20250628 = false ∧
    imZeitlichenGeltungsbereich .systematischAb28JuniArt31 20250628 = true ∧
    altvertragBestandsschutzArt32Abs1 20250628 20291231 true 20260101 = false := by
  refine ⟨?_, ?_, by decide, by decide, by decide⟩
  · intro hlt
    unfold imZeitlichenGeltungsbereich stichtagGeltung
    have h1 : ¬ (datum > 20250628) := Nat.not_lt.mpr (Nat.le_of_lt hlt)
    have h2 : ¬ (datum ≥ 20250628) := Nat.not_le.mpr hlt
    simp [h1, h2]
  · intro hgt
    unfold imZeitlichenGeltungsbereich stichtagGeltung
    have hge : datum ≥ 20250628 := Nat.le_of_lt hgt
    simp [hgt, hge]

/-- Art. 32 Abs. 1 UAbs. 1 („vor diesem Datum“) i. V. m. ErwG 101 Satz 1:
    * Produkte, die vor dem 28. Juni 2025 in Verkehr gebracht und rechtmäßig eingesetzt wurden und
      nicht ersetzt werden, genießen Übergangsschutz bis exakt `20300628` (nicht `20300629`).
    * Bei vorzeitiger Ersetzung während des Übergangszeitraums entfällt der Übergangsschutz sofort
      (`false`, ErwG 101 Satz 1).
    * **Lesarten-Divergenz:** Produkte, die erst zwischen dem 28. Juni 2025 und dem 27. Juni 2030
      in Verkehr gebracht und erstmals eingesetzt wurden (hier am `20260115`, geprüft am `20280101`),
      erhalten systematisch nach ErwG 101 keinen Übergangsschutz (`false`), nach dem bloßen
      grammatischen Satzbezug auf „28. Juni 2030“ hingegen `true`! -/
theorem art32Abs1_vorDiesemDatum_divergenz :
    produktUebergangFuerDienstleistungArt32Abs1 .systematischVor20250628Erwg101
      20240501 20250627 true false 20300628 = true ∧
    produktUebergangFuerDienstleistungArt32Abs1 .systematischVor20250628Erwg101
      20240501 20250627 true false 20300629 = false ∧
    produktUebergangFuerDienstleistungArt32Abs1 .systematischVor20250628Erwg101
      20240501 20250627 true true 20280101 = false ∧
    produktUebergangFuerDienstleistungArt32Abs1 .systematischVor20250628Erwg101
      20250701 20250701 true false 20280101 = false ∧
    produktUebergangFuerDienstleistungArt32Abs1 .systematischVor20250628Erwg101
      20260115 20260115 true false 20280101 = false ∧
    produktUebergangFuerDienstleistungArt32Abs1 .grammatischVor20300628
      20260115 20260115 true false 20280101 = true := by
  decide

/-- Art. 32 Abs. 1 UAbs. 2: Beidseitige Grenzen für unveränderte Altverträge (Vertragsschluss
    `20250627` vs. `20250628`, Fristende `20300628` vs. `20300629`, Veränderung bricht Schutz). -/
theorem altvertrag_beidseitige_grenzen (pruefdatum : DatumZahl) :
    (pruefdatum ≤ 20300628 →
      altvertragBestandsschutzArt32Abs1 20250627 20350101 true pruefdatum = true) ∧
    (pruefdatum > 20300628 →
      altvertragBestandsschutzArt32Abs1 20250627 20350101 true pruefdatum = false) ∧
    altvertragBestandsschutzArt32Abs1 20250627 20350101 false 20260101 = false ∧
    altvertragBestandsschutzArt32Abs1 20250627 20280101 true 20280102 = false := by
  refine ⟨?_, ?_, by decide, by decide⟩
  · intro hle
    unfold altvertragBestandsschutzArt32Abs1 stichtagGeltung intervallFuenfJahre
    have h1 : pruefdatum ≤ 20350101 := Nat.le_trans hle (by decide)
    simp [Nat.reduceAdd, h1, hle]
  · intro hgt
    unfold altvertragBestandsschutzArt32Abs1 stichtagGeltung intervallFuenfJahre
    have h2 : ¬ (pruefdatum ≤ 20300628) := Nat.not_le.mpr hgt
    simp [Nat.reduceAdd, h2]

/-- Muster-Sachverhalt für die 20-Jahres-Übergangsprüfung eines Selbstbedienungsterminals
    (Ingebrauchnahme 1. Juni 2020, Art. 32 Abs. 2 i. V. m. ErwG 101 Satz 2). -/
def musterTerminalUebergangArt32Abs2 (p : DatumZahl) (nutz : Option Bool)
    (ersetzt : Bool := false) :
    SelbstbedienungsterminalUebergangArt32Abs2 where
  mitgliedstaatNutztOption := true
  ingebrauchnahme := 20200601
  rechtmaessigVorStichtagEingesetzt := true
  vergleichbareDienstleistung := true
  waehrendUebergangErsetzt := ersetzt
  innerhalbWirtschaftlicherNutzungsdauer := nutz
  pruefdatum := p

/-- Art. 32 Abs. 2 i. V. m. ErwG 101 Satz 2: Beidseitiger Grenzwertsatz zur 20-Jahres-Höchstgrenze
    für Selbstbedienungsterminals, Wegfall des Übergangsschutzes bei vorzeitiger Ersetzung sowie
    ehrliche Offenheit bei ungeklärter wirtschaftlicher Nutzungsdauer (`none` → `.offen`). -/
theorem selbstbedienungsterminal_20Jahre_grenzen (pruefdatum : DatumZahl) :
    (20200601 ≤ pruefdatum → pruefdatum ≤ 20400601 →
      selbstbedienungsterminalUebergangZulaessigArt32Abs2
        (musterTerminalUebergangArt32Abs2 pruefdatum (some true)) = .ja) ∧
    (pruefdatum > 20400601 →
      selbstbedienungsterminalUebergangZulaessigArt32Abs2
        (musterTerminalUebergangArt32Abs2 pruefdatum (some true)) = .nein) ∧
    selbstbedienungsterminalUebergangZulaessigArt32Abs2
      (musterTerminalUebergangArt32Abs2 20400601 (some true)) = .ja ∧
    selbstbedienungsterminalUebergangZulaessigArt32Abs2
      (musterTerminalUebergangArt32Abs2 20400602 (some true)) = .nein ∧
    selbstbedienungsterminalUebergangZulaessigArt32Abs2
      (musterTerminalUebergangArt32Abs2 20300101 (some true) true) = .nein ∧
    selbstbedienungsterminalUebergangZulaessigArt32Abs2
      (musterTerminalUebergangArt32Abs2 20350101 none) = .offen ∧
    selbstbedienungsterminalUebergangZulaessigArt32Abs2
      (musterTerminalUebergangArt32Abs2 20350101 (some false)) = .nein := by
  refine ⟨?_, ?_, by decide, by decide, by decide, by decide, by decide⟩
  · intro hge hle
    unfold selbstbedienungsterminalUebergangZulaessigArt32Abs2 musterTerminalUebergangArt32Abs2
      stichtagGeltung intervallZwanzigJahre vonOption
    have h1 : ¬ (pruefdatum < 20200601) := Nat.not_lt.mpr hge
    have h2 : ¬ (pruefdatum > 20400601) := Nat.not_lt.mpr hle
    simp only [Bool.not_true, Bool.false_or, Bool.or_false]
    have h3 : (20200601 : Nat) < 20250628 := by decide
    have hsum : (20200601 : Nat) + 200000 = 20400601 := by decide
    rw [hsum]
    simp [h1, h2, h3]
  · intro hgt
    unfold selbstbedienungsterminalUebergangZulaessigArt32Abs2 musterTerminalUebergangArt32Abs2
      stichtagGeltung intervallZwanzigJahre
    have hge : 20200601 ≤ pruefdatum :=
      Nat.le_trans (show (20200601 : Nat) ≤ 20400601 by decide) (Nat.le_of_lt hgt)
    have h1 : ¬ (pruefdatum < 20200601) := Nat.not_lt.mpr hge
    have h3 : (20200601 : Nat) < 20250628 := by decide
    have hsum : (20200601 : Nat) + 200000 = 20400601 := by decide
    rw [hsum]
    simp [h1, hgt, h3]

/-- Art. 31 Abs. 3 i. V. m. Art. 4 Abs. 8: Beidseitige Stichtagsgrenzen für Notrufe 112 — vor dem
    28. 6. 2025 nie aktiv, ab dem 28. 6. 2027 selbst bei nationaler Aufschuberklärung über 2027
    hinaus zwingend aktiv (Deckelung auf `20270628`). -/
theorem notrufe112_stichtag_grenzen (pruefdatum : DatumZahl) (aufschub : Option DatumZahl) :
    (pruefdatum < 20250628 → notrufe112PflichtAktivArt31Abs3 pruefdatum aufschub = .nein) ∧
    (pruefdatum ≥ 20270628 → notrufe112PflichtAktivArt31Abs3 pruefdatum aufschub = .ja) ∧
    notrufe112PflichtAktivArt31Abs3 20250628 none = .ja ∧
    notrufe112PflichtAktivArt31Abs3 20250628 (some 20270628) = .nein ∧
    notrufe112PflichtAktivArt31Abs3 20270627 (some 20270628) = .nein ∧
    notrufe112PflichtAktivArt31Abs3 20270628 (some 20290101) = .ja := by
  refine ⟨?_, ?_, by decide, by decide, by decide, by decide⟩
  · intro hlt
    unfold notrufe112PflichtAktivArt31Abs3 stichtagGeltung
    simp [hlt]
  · intro hge
    unfold notrufe112PflichtAktivArt31Abs3 stichtagGeltung stichtagNotrufe112Spaetestens
    have h1 : ¬ (pruefdatum < 20250628) := Nat.not_lt.mpr (Nat.le_trans (by decide) hge)
    simp [h1, hge]

/-- Art. 3 Nr. 23–24: Exakte beidseitige Schwellenwerte für eigenständige Kleinstunternehmen
    (`9` vs. `10` Beschäftigte, `2 000 000` vs. `2 000 001` EUR) und KMU (`249` vs. `250`
    Beschäftigte, `50 Mio.` Umsatz / `43 Mio.` Bilanzsumme) sowie Disjunktheit beider Klassen
    unter jeder `LesartKleinstunternehmenArt3Nr23`. -/
theorem unternehmensgroesse_schwellen_und_disjunktheit
    (lesart : LesartKleinstunternehmenArt3Nr23) (u : UnternehmensKennzahlen) :
    (istKleinstunternehmenArt3Nr23 lesart u = true → istKmuOhneKleinstArt3Nr24 lesart u = false) ∧
    unternehmensgroesseArt3 lesart ⟨9, 2000000, 5000000, none⟩ = .kleinstunternehmen ∧
    unternehmensgroesseArt3 lesart ⟨9, 5000000, 2000000, none⟩ = .kleinstunternehmen ∧
    unternehmensgroesseArt3 lesart ⟨9, 2000001, 2000001, none⟩ = .kmuOhneKleinstunternehmen ∧
    unternehmensgroesseArt3 lesart ⟨10, 100000, 100000, none⟩ = .kmuOhneKleinstunternehmen ∧
    unternehmensgroesseArt3 lesart ⟨249, 50000000, 99000000, none⟩ = .kmuOhneKleinstunternehmen ∧
    unternehmensgroesseArt3 lesart ⟨249, 99000000, 43000000, none⟩ = .kmuOhneKleinstunternehmen ∧
    unternehmensgroesseArt3 lesart ⟨249, 50000001, 43000001, none⟩ = .grossunternehmen ∧
    unternehmensgroesseArt3 lesart ⟨250, 1000000, 1000000, none⟩ = .grossunternehmen := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro hkl
    unfold istKmuOhneKleinstArt3Nr24
    simp [hkl]
  all_goals cases lesart <;> decide

/-- **Lesarten-Divergenz zu Art. 3 Nr. 23 vs. ErwG 53 (Empfehlung 2003/361/EG & EuGH C-110/13
    *HaTeFo* — Auslösefall für Karte `907`):**
    Betreibt ein Konzern seinen Online-Shop über eine rechtlich selbständige Tochtergesellschaft
    mit **8 Beschäftigten**, **1,9 Mio. EUR Jahresumsatz** und **1,5 Mio. EUR Bilanzsumme**
    (Konzernverbund: 500 Beschäftigte, 120 Mio. EUR Umsatz, 80 Mio. EUR Bilanzsumme), so divergieren
    die beiden Lesarten:
    1. Nach dem reinen Wortlaut des Art. 3 Nr. 23 (`.wortlautArt3Nr23EigeneKennzahlen`) gälte die
       Tochtergesellschaft als Kleinstunternehmen (`true`) und wäre nach Art. 4 Abs. 5 vollständig
       von den Barrierefreiheitsanforderungen für ihren Online-Shop befreit.
    2. Nach **ErwG 53** (`.erwg53Empfehlung2003_361Zurechnung` — Zurechnung verbundener und
       Partnerunternehmen nach Empfehlung 2003/361/EG samt Umgehungsrechtsprechung *HaTeFo*) ist
       sie Großunternehmen (`false`), nicht nach Art. 4 Abs. 5 befreit und voll an Anhang I
       Abschnitte III und IV gebunden!
    3. Bei einem tatsächlich eigenständigen Kleinstunternehmen (`zugerechneteGesamtKennzahlen =
       none`) stimmen beide Lesarten überein. -/
theorem kleinstunternehmen_konzernTochter_erwg53_divergenz :
    let konzernOnlineShopTochter : UnternehmensKennzahlen :=
      ⟨8, 1900000, 1500000, some ⟨500, 120000000, 80000000⟩⟩
    let eigenstaendigerShop : UnternehmensKennzahlen :=
      ⟨8, 1900000, 1500000, none⟩
    istKleinstunternehmenArt3Nr23 .wortlautArt3Nr23EigeneKennzahlen konzernOnlineShopTochter = true ∧
    istKleinstunternehmenArt3Nr23 .erwg53Empfehlung2003_361Zurechnung konzernOnlineShopTochter = false ∧
    unternehmensgroesseArt3 .wortlautArt3Nr23EigeneKennzahlen konzernOnlineShopTochter =
      .kleinstunternehmen ∧
    unternehmensgroesseArt3 .erwg53Empfehlung2003_361Zurechnung konzernOnlineShopTochter =
      .grossunternehmen ∧
    befreitAlsKleinstunternehmenArt4Abs5 .wortlautArt3Nr23EigeneKennzahlen .dienstleistung
      konzernOnlineShopTochter = true ∧
    befreitAlsKleinstunternehmenArt4Abs5 .erwg53Empfehlung2003_361Zurechnung .dienstleistung
      konzernOnlineShopTochter = false ∧
    anhangIPflichtFuerDienstleistungArt4Abs3 .kumulativECommerceErwg35_43
      .wortlautArt3Nr23EigeneKennzahlen .elektronischerGeschaeftsverkehr konzernOnlineShopTochter =
      ⟨false, false, false, false, false⟩ ∧
    anhangIPflichtFuerDienstleistungArt4Abs3 .kumulativECommerceErwg35_43
      .erwg53Empfehlung2003_361Zurechnung .elektronischerGeschaeftsverkehr konzernOnlineShopTochter =
      ⟨false, false, true, true, false⟩ ∧
    istKleinstunternehmenArt3Nr23 .wortlautArt3Nr23EigeneKennzahlen eigenstaendigerShop = true ∧
    istKleinstunternehmenArt3Nr23 .erwg53Empfehlung2003_361Zurechnung eigenstaendigerShop = true := by
  decide

/-- **Zentrale Asymmetrie der Kleinstunternehmen-Regelung (Art. 4 Abs. 5 vs. Art. 14 Abs. 4 & 8):**
    Für jedes Kleinstunternehmen (`istKleinstunternehmenArt3Nr23 lesart u = true`) gilt:
    1. Als **Dienstleistungserbringer**: vollständig befreit nach Art. 4 Abs. 5 (keine
       Anhang-I-Pflichten nach Art. 4 Abs. 3).
    2. Als **Produktakteur**: **nicht** nach Art. 4 Abs. 5 befreit (volle Anhang-I-Pflichten für
       erfasste Produkte), jedoch von der Dokumentationspflicht (Art. 14 Abs. 4 Satz 1) und der
       Behördenanzeige (Art. 14 Abs. 8 UAbs. 2) ausgenommen — bei fortbestehender Pflicht zur
       Faktenübermittlung auf Behördenverlangen nach Art. 14 Abs. 4 Satz 2! -/
theorem kleinstunternehmen_asymmetrie_dienstleistung_vs_produkt
    (lesartNah : LesartNahverkehrVsECommerce)
    (lesartKleinst : LesartKleinstunternehmenArt3Nr23)
    (u : UnternehmensKennzahlen)
    (hKleinst : istKleinstunternehmenArt3Nr23 lesartKleinst u = true) :
    befreitAlsKleinstunternehmenArt4Abs5 lesartKleinst .dienstleistung u = true ∧
    befreitAlsKleinstunternehmenArt4Abs5 lesartKleinst .produkt u = false ∧
    anhangIPflichtFuerDienstleistungArt4Abs3 lesartNah lesartKleinst
      .elektronischerGeschaeftsverkehr u =
      ⟨false, false, false, false, false⟩ ∧
    anhangIPflichtFuerProduktArt4Abs2 .universalrechnerHardware =
      ⟨true, true, false, false, false⟩ ∧
    dokumentationspflichtArt14Abs3_4 lesartKleinst .produkt u = false ∧
    anzeigepflichtBehoerdeArt14Abs8 lesartKleinst u true = false ∧
    faktenUebermittlungAufVerlangenArt14Abs4 lesartKleinst .produkt u true = true := by
  unfold befreitAlsKleinstunternehmenArt4Abs5 anhangIPflichtFuerDienstleistungArt4Abs3
    anhangIPflichtFuerProduktArt4Abs2 dokumentationspflichtArt14Abs3_4
    anzeigepflichtBehoerdeArt14Abs8 faktenUebermittlungAufVerlangenArt14Abs4
  simp [hKleinst, produktSachlichErfasstArt2Abs1, istSelbstbedienungsterminalArt2Abs1b,
    dienstleistungSachlichErfasstArt2Abs2]

/-- Art. 4 Abs. 2 UAbs. 2 & Art. 4 Abs. 3 UAbs. 1: Anhang-I-Abschnittszuordnung —
    Selbstbedienungsterminals sind von Abschnitt II befreit; im Stadt-, Vorort- und Regionalverkehr
    (Bus/Schiene) unterliegen Selbstbedienungsterminals (Ziff. v) allein Abschnitt IV Buchst. d und
    reine Informations-Websites ohne Online-Vertragsschluss sind ausgenommen, während Websites mit
    Online-Ticketverkauf unter `.kumulativECommerceErwg35_43` (ErwG 35 & 43) den E-Commerce-Pflichten
    (Abschnitte III und IV) unterfallen. -/
theorem anhangI_zuordnung_beispiele :
    let gross : UnternehmensKennzahlen := ⟨300, 60000000, 60000000, none⟩
    anhangIPflichtFuerProduktArt4Abs2 .universalrechnerHardware =
      ⟨true, true, false, false, false⟩ ∧
    anhangIPflichtFuerProduktArt4Abs2 .zahlungsterminalPhysisch =
      ⟨true, false, false, false, false⟩ ∧
    anhangIPflichtFuerProduktArt4Abs2 .biosBootloaderOderFirmware =
      ⟨false, false, false, false, false⟩ ∧
    anhangIPflichtFuerProduktArt4Abs2 (.interaktivesInfoTerminal true true) =
      ⟨false, false, false, false, false⟩ ∧
    anhangIPflichtFuerDienstleistungArt4Abs3 .kumulativECommerceErwg35_43
      .erwg53Empfehlung2003_361Zurechnung (.elektronischeKommunikation true) gross =
      ⟨false, false, false, false, false⟩ ∧
    anhangIPflichtFuerDienstleistungArt4Abs3 .kumulativECommerceErwg35_43
      .erwg53Empfehlung2003_361Zurechnung (.elektronischeKommunikation false) gross =
      ⟨false, false, true, true, false⟩ ∧
    anhangIPflichtFuerDienstleistungArt4Abs3 .kumulativECommerceErwg35_43
      .erwg53Empfehlung2003_361Zurechnung
      (.personenbefoerderung .bus true (.interaktivesSelbstbedienungsterminal true false)) gross =
      ⟨false, false, false, true, false⟩ ∧
    anhangIPflichtFuerDienstleistungArt4Abs3 .kumulativECommerceErwg35_43
      .erwg53Empfehlung2003_361Zurechnung
      (.personenbefoerderung .bus true (.website false)) gross =
      ⟨false, false, false, false, false⟩ ∧
    anhangIPflichtFuerDienstleistungArt4Abs3 .kumulativECommerceErwg35_43
      .erwg53Empfehlung2003_361Zurechnung
      (.personenbefoerderung .bus true (.website true)) gross =
      ⟨false, false, true, true, false⟩ ∧
    anhangIPflichtFuerDienstleistungArt4Abs3 .spezialitaetArt2Abs2c
      .erwg53Empfehlung2003_361Zurechnung
      (.personenbefoerderung .bus true (.website true)) gross =
      ⟨false, false, false, false, false⟩ ∧
    anhangIPflichtFuerDienstleistungArt4Abs3 .spezialitaetArt2Abs2c
      .erwg53Empfehlung2003_361Zurechnung
      (.personenbefoerderung .schiff true (.website false)) gross =
      ⟨false, false, true, true, false⟩ := by
  decide

/-- **Lesarten-Divergenz zwischen Art. 2 Abs. 2 Buchst. c (Nahverkehrsausnahme) und Art. 2 Abs. 2
    Buchst. f i. V. m. ErwG 35 & ErwG 43 (Online-Ticketverkauf / E-Commerce — Auslösefall für
    Karte `914`):**
    Betreibt ein privates Regionalbusunternehmen mit **300 Beschäftigten** (Großunternehmen, keine
    öffentliche Stelle i. S. d. RL (EU) 2016/2102) eine **Ticket-Shop-App** (oder
    Online-Ticket-Website) mit Verbraucher-Vertragsschlussfunktion nach Art. 3 Nr. 30, so
    divergieren die beiden Lesarten:
    1. Nach der **Spezialitätslesart** (`.spezialitaetArt2Abs2c`: Art. 2 Abs. 2 Buchst. c nimmt
       Stadt-, Vorort- und Regionalverkehr pauschal bis auf Ziff. v aus) bleibt die Ticket-Shop-App
       nicht erfasst (`false`) und löst keine Anhang-I-Pflichten aus.
    2. Nach der **kumulativen E-Commerce-Überlagerung** (`.kumulativECommerceErwg35_43` gemäß
       ErwG 35 & ErwG 43) greift für die Ticket-Shop-App eigenständig Art. 2 Abs. 2 Buchst. f
       (`true`) mit vollen Pflichten nach Anhang I Abschnitten III und IV!
    3. Reine Fahrplan- oder Informations-Apps ohne Online-Vertragsschluss (`.mobilDienstOderApp false`)
       bleiben hingegen unter **beiden** Lesarten ausgenommen (`false`), während ein
       Selbstbedienungsterminal (Ziff. v) unter beiden Lesarten allein Abschnitt IV Buchst. d
       unterfällt und ein Kleinstunternehmen-Regionalbusbetrieb nach Art. 4 Abs. 5 stets befreit ist. -/
theorem nahverkehr_ticketShop_ecommerce_divergenz :
    let regionalBusPriv300 : UnternehmensKennzahlen := ⟨300, 60000000, 45000000, none⟩
    let regionalBusKleinst : UnternehmensKennzahlen := ⟨8, 1500000, 1200000, none⟩
    let ticketShopApp := DienstleistungsKategorieArt2Abs2.personenbefoerderung
      .bus true (.mobilDienstOderApp true)
    let reineInfoApp := DienstleistungsKategorieArt2Abs2.personenbefoerderung
      .bus true (.mobilDienstOderApp false)
    let fahrkartenAutomat := DienstleistungsKategorieArt2Abs2.personenbefoerderung
      .bus true (.interaktivesSelbstbedienungsterminal true false)
    dienstleistungSachlichErfasstArt2Abs2 .spezialitaetArt2Abs2c ticketShopApp = false ∧
    dienstleistungSachlichErfasstArt2Abs2 .kumulativECommerceErwg35_43 ticketShopApp = true ∧
    anhangIPflichtFuerDienstleistungArt4Abs3 .spezialitaetArt2Abs2c
      .erwg53Empfehlung2003_361Zurechnung ticketShopApp regionalBusPriv300 =
      ⟨false, false, false, false, false⟩ ∧
    anhangIPflichtFuerDienstleistungArt4Abs3 .kumulativECommerceErwg35_43
      .erwg53Empfehlung2003_361Zurechnung ticketShopApp regionalBusPriv300 =
      ⟨false, false, true, true, false⟩ ∧
    dienstleistungSachlichErfasstArt2Abs2 .spezialitaetArt2Abs2c reineInfoApp = false ∧
    dienstleistungSachlichErfasstArt2Abs2 .kumulativECommerceErwg35_43 reineInfoApp = false ∧
    anhangIPflichtFuerDienstleistungArt4Abs3 .kumulativECommerceErwg35_43
      .erwg53Empfehlung2003_361Zurechnung fahrkartenAutomat regionalBusPriv300 =
      ⟨false, false, false, true, false⟩ ∧
    anhangIPflichtFuerDienstleistungArt4Abs3 .kumulativECommerceErwg35_43
      .erwg53Empfehlung2003_361Zurechnung ticketShopApp regionalBusKleinst =
      ⟨false, false, false, false, false⟩ := by
  decide

/-- Art. 2 Abs. 4 Buchst. a–e: Beidseitige Grenzen und ehrliche Dreiwertigkeit bei Website- und
    App-Inhaltsausnahmen (Stichtag `20250627` vs. `20250628`, Navigationskarten-Rückbedingung in
    Buchst. c, kumulative Negation bei Drittinhalten in Buchst. d). -/
theorem website_ausnahmen_art2Abs4_grenzen :
    websiteInhaltAusgenommenArt2Abs4 (.aufgezeichnetesZeitbasiertesMedium 20250627) = .ja ∧
    websiteInhaltAusgenommenArt2Abs4 (.aufgezeichnetesZeitbasiertesMedium 20250628) = .nein ∧
    websiteInhaltAusgenommenArt2Abs4 (.bueroDateiformat 20250627) = .ja ∧
    websiteInhaltAusgenommenArt2Abs4 (.bueroDateiformat 20250628) = .nein ∧
    websiteInhaltAusgenommenArt2Abs4 (.onlineKarte false none) = .ja ∧
    websiteInhaltAusgenommenArt2Abs4 (.onlineKarte true (some true)) = .ja ∧
    websiteInhaltAusgenommenArt2Abs4 (.onlineKarte true (some false)) = .nein ∧
    websiteInhaltAusgenommenArt2Abs4 (.onlineKarte true none) = .offen ∧
    websiteInhaltAusgenommenArt2Abs4 (.drittinhalt (some false) (some false) (some false)) = .ja ∧
    websiteInhaltAusgenommenArt2Abs4 (.drittinhalt (some true) (some false) none) = .nein ∧
    websiteInhaltAusgenommenArt2Abs4 (.drittinhalt (some false) none (some false)) = .offen ∧
    websiteInhaltAusgenommenArt2Abs4 (.archivInhalt false) = .ja ∧
    websiteInhaltAusgenommenArt2Abs4 (.archivInhalt true) = .nein := by
  decide

/-- **Art. 14 Abs. 1 („nur insoweit“ — anforderungsbezogene Teilbefreiung, ErwG 66 & 69):**
    Beweist, dass Art. 14 Abs. 1 stets nur diejenige konkrete Barrierefreiheitsanforderung betrifft,
    deren Einhaltung eine grundlegende Veränderung oder unverhältnismäßige Belastung auslöst
    (`.teilbefreiungNurFuerDieseAnforderung`), während jede andere Anforderung desselben Produkts
    oder derselben Dienstleistung ohne diese Voraussetzungen uneingeschränkt verbindlich bleibt
    (`.volleBindungAuchFuerDieseAnforderung`). -/
theorem art14Abs1_anforderungsbezogene_teilbefreiung :
    let u : UnternehmensKennzahlen := ⟨120, 20000000, 15000000, none⟩
    let anforderungA : AusnahmeLageArt14 := ⟨.dienstleistung, u, some false, some true, false⟩
    let anforderungB : AusnahmeLageArt14 := ⟨.dienstleistung, u, some false, some false, false⟩
    let anforderungC : AusnahmeLageArt14 := ⟨.dienstleistung, u, some false, none, false⟩
    art14AnforderungsbezogeneWirkung anforderungA = .teilbefreiungNurFuerDieseAnforderung ∧
    art14AnforderungsbezogeneWirkung anforderungB = .volleBindungAuchFuerDieseAnforderung ∧
    art14AnforderungsbezogeneWirkung anforderungC = .offen := by
  decide

/-- **Art. 14 Abs. 6 (Drittmittel-Ausschluss):** Nichteigene (öffentliche oder private) Mittel zur
    Verbesserung der Barrierefreiheit schließen zwingend die Berufung auf unverhältnismäßige
    Belastung (Abs. 1 Buchst. b) aus (`.nein`), lassen die Berufung auf eine grundlegende
    Veränderung der Wesensmerkmale (Abs. 1 Buchst. a) jedoch unberührt! -/
theorem art14Abs6_fremdmittel_sperrt_nur_abs1b (l : AusnahmeLageArt14)
    (hFremd : l.erhaeltFremdmittelFuerBarrierefreiheit = true) :
    ausnahmeUnverhaeltnismaessigeBelastungArt14Abs1b l = .nein ∧
    (l.grundlegendeVeraenderung = some true → ausnahmeNachArt14Abs1Begruendet l = .ja) ∧
    (l.grundlegendeVeraenderung = some false → ausnahmeNachArt14Abs1Begruendet l = .nein) ∧
    (l.grundlegendeVeraenderung = none → ausnahmeNachArt14Abs1Begruendet l = .offen) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold ausnahmeUnverhaeltnismaessigeBelastungArt14Abs1b; simp [hFremd]
  · intro hg
    unfold ausnahmeNachArt14Abs1Begruendet ausnahmeGrundlegendeVeraenderungArt14Abs1a
      ausnahmeUnverhaeltnismaessigeBelastungArt14Abs1b vonOption ergebnisOder
    simp [hFremd, hg]
  · intro hg
    unfold ausnahmeNachArt14Abs1Begruendet ausnahmeGrundlegendeVeraenderungArt14Abs1a
      ausnahmeUnverhaeltnismaessigeBelastungArt14Abs1b vonOption ergebnisOder
    simp [hFremd, hg]
  · intro hg
    unfold ausnahmeNachArt14Abs1Begruendet ausnahmeGrundlegendeVeraenderungArt14Abs1a
      ausnahmeUnverhaeltnismaessigeBelastungArt14Abs1b vonOption ergebnisOder
    simp [hFremd, hg]

/-- Art. 14 Abs. 3 & Abs. 5: Beidseitige 5-Jahres-Grenzwerte für Aufbewahrung (Abs. 3) und
    Neubewertung (Abs. 5) sowie die Asymmetrie, dass Abs. 5 nur für Dienstleistungserbringer gilt. -/
theorem art14_fuenfJahre_grenzen_und_dienstleistungsAsymmetrie
    (lesart : LesartKleinstunternehmenArt3Nr23) (letzte pruef : DatumZahl) :
    let gross : UnternehmensKennzahlen := ⟨100, 10000000, 10000000, none⟩
    (letzte ≤ pruef → pruef ≤ letzte + 50000 →
      aufbewahrungspflichtArt14Abs3Aktiv letzte pruef = true) ∧
    (pruef > letzte + 50000 →
      aufbewahrungspflichtArt14Abs3Aktiv letzte pruef = false) ∧
    (pruef ≤ letzte + 50000 →
      neubewertungErforderlichArt14Abs5 lesart .dienstleistung gross true false false letzte pruef = false) ∧
    (pruef > letzte + 50000 →
      neubewertungErforderlichArt14Abs5 lesart .dienstleistung gross true false false letzte pruef = true) ∧
    neubewertungErforderlichArt14Abs5 lesart .produkt gross true true true 20250701 20350101 = false := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro hge hle
    unfold aufbewahrungspflichtArt14Abs3Aktiv intervallFuenfJahre
    simp [hge, hle]
  · intro hgt
    unfold aufbewahrungspflichtArt14Abs3Aktiv intervallFuenfJahre
    have hnot : ¬ (pruef ≤ letzte + 50000) := Nat.not_le.mpr hgt
    simp [hnot]
  · intro hle
    cases lesart <;> (
      unfold neubewertungErforderlichArt14Abs5 istKleinstunternehmenArt3Nr23
        massgeblicheKennzahlenArt3 schwelleKleinstBeschaeftigte intervallFuenfJahre
      have hnot : ¬ (pruef > letzte + 50000) := Nat.not_lt.mpr hle
      simp [hnot])
  · intro hgt
    cases lesart <;> (
      unfold neubewertungErforderlichArt14Abs5 istKleinstunternehmenArt3Nr23
        massgeblicheKennzahlenArt3 schwelleKleinstBeschaeftigte intervallFuenfJahre
      simp [hgt])
  · cases lesart <;> decide

end EuLawLean.EAA
