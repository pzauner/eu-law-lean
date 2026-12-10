import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.CRA.GeltungUndFOSS
import EuLawLean.Produkthaftung.HaftungUndBeweislast

/-!
# Produktsicherheitsverordnung (GPSR): Geltungsbereich, Sicherheitsgebot, verantwortliche Person und Stichtage (Art. 1–8c, 16, 50–52 VO (EU) 2023/988)

Rechtsakt: Verordnung (EU) 2023/988 des Europäischen Parlaments und des Rates vom 10. Mai 2023
über die allgemeine Produktsicherheit, zur Änderung der Verordnung (EU) Nr. 1025/2012 und der
Richtlinie (EU) 2020/1828 sowie zur Aufhebung der Richtlinien 2001/95/EG und 87/357/EWG
(General Product Safety Regulation / GPSR).

Fassung: Konsolidierte (nicht amtliche EUR-Lex-)Fassung vom 29. 5. 2026 (`02023R0988-20260529`,
geändert durch Verordnung (EU) 2024/2748 vom 9. Oktober 2024, ABl. L vom 8. 11. 2024 —
Binnenmarkt-Notfallverfahren Kapitel IIa Art. 8a–8c und Art. 3 Nr. 29–30, anwendbar ab 29. 5. 2026 —
sowie berichtigt durch die verbindliche Amtsblatt-Berichtigung ABl. L 2023/90192 vom 19. 12. 2023,
ELI `http://data.europa.eu/eli/reg/2023/988/corrigendum/2023-12-19/oj`, die selbst anordnete, den
Ausdruck „E-Mail-Adresse“ [10× in `32023R0988`] durchgehend durch den im Berichtigungstext mit
Druckfehler abgedruckten Ausdruck „elekronische Adresse“ [10× in `02023R0988-20260529`, EN
„electronic address“] zu ersetzen). Sämtliche operativen Artikelzitate stammen aus
`02023R0988-20260529`; Erwägungsgründe stammen ausschließlich aus der Amtsblatt-Erstfassung
ABl. L 135 vom 23. 5. 2023 (`32023R0988`). Ergänzend wird Art. 11 der Cyberresilienz-Verordnung
(`02024R2847-20241120`) für die Cross-Act-Abgrenzung zitiert.

Modelliert:
* **Art. 50–52 (Zeitliche Anwendbarkeit & Übergangsbestimmung):** Exakte Stichtagsgrenze am
  **13. Dezember 2024** (`20241212` vs. `20241213`) sowie Übergangsbestimmung des Art. 51 für
  Altprodukte, die mit der RL 2001/95/EG konform sind und vor dem 13. Dezember 2024 in Verkehr
  gebracht wurden (mit expliziter `LesartArt51Uebergang`).
* **Art. 1–4 (Sachlicher Geltungsbereich, Ausnahmen, Fernabsatz & Harmonisierungsabgrenzung):**
  - Alle neun Bereichsausnahmen des Art. 2 Abs. 2 Buchst. a–i (Arzneimittel, Lebensmittel,
    Futtermittel, lebende Pflanzen/Tiere/GVO, tierische Nebenprodukte, Pflanzenschutzmittel,
    von Dienstleistungserbringern direkt bediente Beförderungsmittel, Luftfahrzeuge nach Art. 2
    Abs. 3 Buchst. d VO (EU) 2018/1139, Antiquitäten);
  - Produktzustand nach Art. 2 Abs. 3 (neu, gebraucht, repariert, wiederaufgearbeitet; Ausnahme für
    eindeutig gekennzeichnete reparatur- oder wiederaufarbeitungsbedürftige Produkte);
  - Kernbegriffe des Art. 3 (Produkt inkl. Migrationsprodukten nach ErwG 9, sicheres/gefährliches
    Produkt, Risiko, Wirtschaftsakteur, Online-Marktplatz, Fernabsatz, Rückruf, Rücknahme) sowie
    Ausrichtungsprinzip im Fernabsatz nach Art. 4 i. V. m. ErwG 21;
  - Kapitelgenaue Subsidiaritäts- und Harmonisierungsmatrix des Art. 2 Abs. 1 UAbs. 1–3 („soweit“)
    einschließlich der durch VO (EU) 2024/2748 ergänzten Ausnahme für **Kapitel IIa** und der
    textlichen Überschießung von Art. 2 Abs. 1 UAbs. 3 Buchst. b auf **Kapitel XI** (mit
    `LesartArt2Soweit`);
  - **Cross-Act-Brücke zu `EuLawLean.CRA` (Art. 11 CRA):** Formale Abbildung der Rückausnahme des
    Art. 11 VO (EU) 2024/2847 zugunsten von Kapitel III Abschnitt 1, V, VII, IX–XI für nicht vom
    CRA abgedeckte Risiken reiner CRA-Verbraucherprodukte — unter Aufdeckung der fehlenden
    Aufnahme von **Kapitel IIa** (Art. 8a–8c; eingefügt durch VO (EU) 2024/2748 vom 9. 10. 2024,
    ABl. L vom 8. 11. 2024, anwendbar ab 29. 5. 2026 — zwei Wochen *vor* Erlass des CRA am
    23. 10. 2024, ABl. L vom 20. 11. 2024, in Art. 11 CRA jedoch ausgelassen).
* **Art. 5–8c (Allgemeines Sicherheitsgebot, Bewertungskriterien, Konformitätsvermutung &
  Notfallverfahren):**
  - Bewertungsaspekte des Art. 6 Abs. 1 Buchst. a–h (einschließlich vernetzter/nicht eingebetteter
    Gegenstände Buchst. b–c, schutzbedürftiger Verbraucher Buchst. e, Lebensmittel-Nachahmungen
    und kinderattraktiver Gestaltung Buchst. f, Cybersicherheit Buchst. g sowie sich entwickelnder,
    lernender und prädiktiver KI-naher Funktionen Buchst. h) und Klarstellung des Art. 6 Abs. 2;
  - Konformitätsvermutung des Art. 7 Abs. 1 (Amtsblatt-EU-Normen oder subsidiär unionsrechtskonforme
    nationale Anforderungen) samt Durchgriffsvorbehalt der Marktüberwachung nach Art. 7 Abs. 3 sowie
    ergänzende Bewertungselemente nach Art. 8 Abs. 1;
  - Kumulative Aktivierungsvoraussetzungen des Notfallverfahrens nach Art. 8a Abs. 1–3 (Kapitel IIa).
* **Art. 16 (Verantwortliche Person in der Union) & Cross-Act-Brücke zu
  `EuLawLean.Produkthaftung` (Art. 8):**
  - Verbot des Inverkehrbringens ohne in der Union niedergelassenen verantwortlichen
    Wirtschaftsakteur (Art. 16 Abs. 1 i. V. m. Art. 4 Abs. 2–3 VO (EU) 2019/1020), Stufenkaskade
    (Hersteller → Einführer → Bevollmächtigter → Fulfilment-Dienstleister) und Kennzeichnungspflicht
    (Art. 16 Abs. 3);
  - Formale Gegenüberstellung mit `EuLawLean.Produkthaftung.akteurHaftbarArt8`: Im
    Drittlands-Direktversand (Post- oder Paketdienst, neutraler B2C-Marktplatz) sperrt Art. 16 Abs. 1
    GPSR das Inverkehrbringen öffentlich-rechtlich, ohne innerhalb der Haftungskaskade des Art. 8
    ProdHaftRL einen zivilrechtlich haftenden EU-Schuldner zu begründen.

Lesarten:
* `LesartArt2Soweit`: Zum wörtlichen Ausschluss von „Kapiteln IX bis XI“ in Art. 2 Abs. 1 UAbs. 3
  Buchst. b für harmonisierte Produkte (obwohl Art. 43 Haftung, Art. 44 Sanktionen und Art. 52
  Anwendungsbeginn in Kapitel XI stehen, während Kapitel II für Restrisiken sowie Kapitel III
  Abschnitt 2, IV, VI und VIII für harmonisierte Produkte gelten können): `.strengerWortlaut` folgt
  dem Wortlaut des Art. 2 Abs. 1 UAbs. 3 Buchst. b; `.teleologischKapitelXIAnwendbar` erstreckt
  Kapitel XI akzessorisch nur insoweit, wie mindestens eines der materiellen GPSR-Kapitel
  (Kapitel II, III Abschnitt 2, IV, VI oder VIII) in der konkreten Konstellation tatsächlich greift.
* `LesartArt51Uebergang`: Zur Reichweite des Bestandsschutzes in Art. 51 für vor dem 13. 12. 2024
  in Verkehr gebrachte RL-2001/95/EG-konforme Altprodukte: `.nurBereitstellungGeschuetzt` folgt
  dem Wortlaut von Art. 51 und ErwG 105 und schützt nur das weitere Bereitstellen auf dem Markt vor
  neuen Inverkehrbringens- und Kennzeichnungsanforderungen; `.umfassenderBestandsschutz` bildet
  lediglich eine schwache, im Wortlaut („Bereitstellen auf dem Markt … nicht behindern“) kaum
  gestützte Randlesart ab, nach der Altprodukte insgesamt auch von nachgelagerten GPSR-Folgepflichten
  freigestellt wären.

Hinweis zu Abbildungsprüfungen:
* `rfl`-Parameterunabhängigkeitslemmata (wie `art6_abs2_alternativprodukt_irrelevant`) sind
  strukturelle Repräsentationsprüfungen der formalisierten Regel, keine eigenständigen
  Rechtsbefunde i. S. v. `BEFUNDE.md`.

Nicht modelliert:
* Einzelne Durchführungsrechtsakte der Kommission zu spezifischen Sicherheitsanforderungen (Art. 7
  Abs. 2), Normungsaufträgen (Art. 48 / VO (EU) Nr. 1025/2012) sowie materielle Einzelheiten der
  Notfall-Konformitätsvermutung und Priorisierung (Art. 8b–8c).
* Materiell-rechtliche Ausfüllung unbestimmter Bewertungsbegriffe („annehmbares Risiko“,
  „vernünftigerweise vorhersehbare Verwendung“, „angemessene Cybersicherheitsmerkmale“,
  „Ausrichtung auf einen Mitgliedstaat“): diese werden ehrlich als `Option Bool` übergeben und
  liefern bei `none` `Ergebnis.offen`.
-/

namespace EuLawLean.GPSR

open EuLawLean

/-- Verordnung (EU) 2023/988 über die allgemeine Produktsicherheit (GPSR). -/
def gpsrVO : Rechtsakt where
  celex := "02023R0988-20260529"
  kurz := "GPSR"
  titel := "Verordnung (EU) 2023/988 über die allgemeine Produktsicherheit"
  fassung := "konsolidierte (nicht amtliche) Fassung vom 29. 5. 2026 inkl. VO (EU) 2024/2748 (Kapitel IIa) und verbindlicher Berichtigung ABl. L 2023/90192 vom 19. 12. 2023 (Erwägungsgründe aus Erstfassung 32023R0988)"

/-- Kalenderdatum im ISO-Format `JJJJMMTT` (z. B. `20241213` = 13. Dezember 2024). -/
abbrev DatumZahl := Nat

/-- Dreiwertige Konjunktion für kumulative Tatbestandsmerkmale. -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion für alternative Tatbestandsmerkmale. -/
def ergebnisOder : Ergebnis → Ergebnis → Ergebnis
  | .ja, _ => .ja
  | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation. -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Umwandlung eines geklärten Wahrheitswerts in `Ergebnis`. -/
def vonBool (b : Bool) : Ergebnis :=
  if b then .ja else .nein

/-- Ehrliche Umwandlung eines optional geklärten Sachverhaltsmerkmals in `Ergebnis`. -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## Wörtliche Zitate (`02023R0988-20260529`, ErwG aus `32023R0988`, CRA Art. 11 aus `02024R2847-20241120`) -/

def art1_1_2 : Zitat := zitat "02023R0988-20260529" "Art. 1 Abs. 1–2"
  "(1) Das Ziel der vorliegenden Verordnung besteht darin, die Funktionsweise des Binnenmarkts zu \
  verbessern und zugleich ein hohes Verbraucherschutzniveau zu gewährleisten. (2) Mit dieser \
  Verordnung werden wesentliche Vorschriften für die Sicherheit von Verbraucherprodukten \
  festgelegt, die in Verkehr gebracht oder auf dem Markt bereitgestellt werden."

def art2_1 : Zitat := zitat "02023R0988-20260529" "Art. 2 Abs. 1"
  "Diese Verordnung gilt für in Verkehr gebrachte oder auf dem Markt bereitgestellte Produkte \
  insoweit, als es im Rahmen des Unionsrechts keine spezifischen Bestimmungen über die Sicherheit \
  der betreffenden Produkte gibt, mit denen dasselbe Ziel verfolgt wird. Sind für Produkte im \
  Unionsrecht spezifische Sicherheitsanforderungen festgelegt, so gilt diese Verordnung nur für \
  diejenigen Aspekte und Risiken oder Risikokategorien, die nicht unter diese Anforderungen \
  fallen. Produkte, die spezifischen Anforderungen der Harmonisierungsrechtsvorschriften der Union \
  im Sinne des Artikels 3 Nummer 27 unterliegen, a) sind von Kapitel II ausgenommen, soweit es \
  sich um Risiken oder Risikokategorien handelt, die unter die betreffenden \
  Harmonisierungsrechtsvorschriften der Union fallen; b) sind von Kapitel IIa, Kapitel III \
  Abschnitt 1, den Kapiteln V und VII und den Kapiteln IX bis XI ausgenommen."

def art2_2 : Zitat := zitat "02023R0988-20260529" "Art. 2 Abs. 2"
  "Diese Verordnung gilt nicht für a) Human- und Tierarzneimittel, b) Lebensmittel, c) \
  Futtermittel, d) lebende Pflanzen und Tiere, genetisch veränderte Organismen und genetisch \
  veränderte Mikroorganismen in geschlossenen Systemen sowie Erzeugnisse von Pflanzen und Tieren, \
  die unmittelbar mit ihrer künftigen Reproduktion zusammenhängen, e) tierische Nebenprodukte und \
  Folgeprodukte, f) Pflanzenschutzmittel, g) Beförderungsmittel, mittels derer Verbraucher sich \
  fortbewegen oder reisen und die von Dienstleistungserbringern im Rahmen einer \
  Transportdienstleistung, die Verbrauchern erbracht wird, direkt bedient werden und nicht von den \
  Verbrauchern selbst bedient werden, h) Luftfahrzeuge gemäß Artikel 2 Absatz 3 Buchstabe d der \
  Verordnung (EU) 2018/1139, i) Antiquitäten."

def art2_3 : Zitat := zitat "02023R0988-20260529" "Art. 2 Abs. 3"
  "Diese Verordnung gilt für neue, gebrauchte, reparierte oder wiederaufgearbeitete Produkte, die \
  in Verkehr gebracht oder auf dem Markt bereitgestellt werden. Sie gilt nicht für Produkte, die \
  vor ihrer Verwendung repariert oder wiederaufgearbeitet werden müssen, wenn diese Produkte als \
  solche in Verkehr gebracht oder auf dem Markt bereitgestellt werden und eindeutig als solche \
  gekennzeichnet sind."

def art2_4_5 : Zitat := zitat "02023R0988-20260529" "Art. 2 Abs. 4–5"
  "(4) Diese Verordnung lässt die Vorschriften des Unionsrechts zum Verbraucherschutz unberührt. \
  (5) Diese Verordnung wird unter Berücksichtigung des Vorsorgeprinzips durchgeführt."

def art3_1_3 : Zitat := zitat "02023R0988-20260529" "Art. 3 Nr. 1–3"
  "1. „Produkt“ jeden Gegenstand, der für sich allein oder in Verbindung mit anderen Gegenständen \
  entgeltlich oder unentgeltlich — auch im Rahmen der Erbringung einer Dienstleistung — geliefert \
  oder bereitgestellt wird und für Verbraucher bestimmt ist oder unter vernünftigerweise \
  vorhersehbaren Bedingungen wahrscheinlich von Verbrauchern benutzt wird, selbst wenn er nicht \
  für diese bestimmt ist; 2. „sicheres Produkt“ jedes Produkt, das bei normaler oder \
  vernünftigerweise vorhersehbarer Verwendung, was auch die tatsächliche Gebrauchsdauer \
  einschließt, keine oder nur geringe mit seiner Verwendung zu vereinbarende, als annehmbar \
  erachtete und mit einem hohen Schutzniveau für die Gesundheit und Sicherheit der Verbraucher \
  vereinbare Risiken birgt; 3. „gefährliches Produkt“ jedes Produkt, bei dem es sich nicht um ein \
  sicheres Produkt handelt;"

def art3_4_7 : Zitat := zitat "02023R0988-20260529" "Art. 3 Nr. 4–7"
  "4. „Risiko“ das Verhältnis zwischen der Eintrittswahrscheinlichkeit einer Gefahr, die einen \
  Schaden verursacht, und der Schwere des Schadens; 5. „ernstes Risiko“ ein Risiko, das auf der \
  Grundlage einer Risikobewertung und unter Berücksichtigung der normalen und vorhersehbaren \
  Verwendung des Produkts ein rasches Eingreifen der Marktüberwachungsbehörden erforderlich macht, \
  auch wenn das Risiko keine unmittelbare Auswirkung hat; 6. „Bereitstellung auf dem Markt“ jede \
  entgeltliche oder unentgeltliche Abgabe eines Produkts zum Vertrieb, zum Verbrauch oder zur \
  Verwendung auf dem Unionsmarkt im Rahmen einer Geschäftstätigkeit; 7. „Inverkehrbringen“ die \
  erstmalige Bereitstellung eines Produkts auf dem Unionsmarkt;"

def art3_13_16 : Zitat := zitat "02023R0988-20260529" "Art. 3 Nr. 13–16"
  "13. „Wirtschaftsakteur“ den Hersteller, den Bevollmächtigten, den Einführer, den Händler, den \
  Fulfilment-Dienstleister oder jede andere natürliche oder juristische Person, die Pflichten im \
  Zusammenhang mit der Herstellung von Produkten oder deren Bereitstellung auf dem Markt gemäß \
  dieser Verordnung unterliegt; 14. „Anbieter eines Online-Marktplatzes“ einen Anbieter eines \
  Vermittlungsdienstes, der unter Einsatz einer Online-Schnittstelle, die es Verbrauchern \
  ermöglicht, mit Unternehmern Fernabsatzverträge über den Verkauf von Produkten abzuschließen; \
  15. „Online-Schnittstelle“ jede Software, einschließlich einer Website, eines Teils einer \
  Website oder einer Anwendung, einschließlich mobiler Anwendungen; 16. „Fernabsatzvertrag“ einen \
  Fernabsatzvertrag im Sinne des Artikels 2 Nummer 7 der Richtlinie 2011/83/EU;"

def art3_25_28 : Zitat := zitat "02023R0988-20260529" "Art. 3 Nr. 25–28"
  "25. „Rückruf“ jede Maßnahme, die auf Erwirkung der Rückgabe eines dem Verbraucher bereits \
  bereitgestellten Produkts abzielt; 26. „Rücknahme vom Markt“ jede Maßnahme, mit der verhindert \
  werden soll, dass ein in der Lieferkette befindliches Produkt auf dem Markt bereitgestellt wird; \
  27. „Harmonisierungsrechtsvorschriften der Union“ die in Anhang I der Verordnung (EU) 2019/1020 \
  aufgeführten Rechtsvorschriften der Union sowie alle sonstigen Rechtsvorschriften der Union zur \
  Harmonisierung der Bedingungen für die Vermarktung von Produkten, auf die jene Verordnung \
  Anwendung findet; 28. „Antiquitäten“ Produkte wie etwa Sammlerstücke oder Kunstwerke, bei denen \
  Verbraucher vernünftigerweise nicht erwarten können, dass sie den neuesten Sicherheitsnormen \
  entsprechen;"

def art4_fernabsatz : Zitat := zitat "02023R0988-20260529" "Art. 4"
  "Wird ein Produkt online oder über eine andere Form des Fernabsatzes zum Verkauf angeboten, so \
  gilt das Produkt als auf dem Markt bereitgestellt, wenn sich das Angebot an Verbraucher in der \
  Union richtet. Ein Verkaufsangebot gilt als an Verbraucher in der Union gerichtet, wenn der \
  betreffende Wirtschaftsakteur seine Tätigkeiten in irgendeiner Weise auf einen oder mehr als \
  einen Mitgliedstaat ausrichtet."

def art5_sicherheitsgebot : Zitat := zitat "02023R0988-20260529" "Art. 5"
  "Die Wirtschaftsakteure dürfen nur sichere Produkte in Verkehr bringen oder auf dem Markt \
  bereitstellen."

def art6_1_a_e : Zitat := zitat "02023R0988-20260529" "Art. 6 Abs. 1 Buchst. a–e"
  "Bei der Bewertung, ob es sich bei einem Produkt um ein sicheres Produkt handelt, werden \
  insbesondere die folgenden Aspekte berücksichtigt: a) die Eigenschaften des Produkts, unter \
  anderem seine Gestaltung, seine technischen Merkmale, seine Zusammensetzung, seine Verpackung, \
  die Anweisungen für seinen Zusammenbau sowie gegebenenfalls für seine Installation, Verwendung \
  und Wartung; b) seine Einwirkung auf andere Produkte, wenn eine gemeinsame Verwendung des \
  Produkts mit anderen Produkten, einschließlich der Verbindung dieser Produkte, vernünftigerweise \
  vorhersehbar ist; c) die mögliche Einwirkung anderer Produkte auf das zu bewertende Produkt, \
  wenn eine gemeinsame Verwendung anderer Produkte mit dem Produkt vernünftigerweise vorhersehbar \
  ist, wobei bei der Bewertung der Sicherheit des zu bewertenden Produkts die Einwirkung nicht \
  eingebetteter Gegenstände, die die Funktionsweise des zu bewertenden Produkts beeinflussen, \
  verändern oder vervollständigen sollen, zu berücksichtigen ist; d) die Aufmachung des Produkts, \
  seine Etikettierung, einschließlich der Alterskennzeichnung hinsichtlich seiner Eignung für \
  Kinder, etwaige Warnhinweise und Anweisungen für seine sichere Verwendung und Entsorgung sowie \
  alle sonstigen produktbezogenen Angaben oder Informationen; e) die Verbraucherkategorien, die \
  das Produkt verwenden, vor allem durch eine Bewertung des Risikos für schutzbedürftige \
  Verbraucher, wie etwa Kinder, ältere Menschen und Menschen mit Behinderungen, sowie die \
  Auswirkungen geschlechtsspezifischer Unterschiede auf Gesundheit und Sicherheit;"

def art6_1_f_h_und_2 : Zitat := zitat "02023R0988-20260529" "Art. 6 Abs. 1 Buchst. f–h und Abs. 2"
  "f) das Erscheinungsbild des Produkts, wenn es Verbraucher dazu verleiten kann, das Produkt in \
  einer anderen Weise als derjenigen zu verwenden, für die es bestimmt war, insbesondere dann, i) \
  wenn ein Produkt zwar kein Lebensmittel ist, aber aufgrund seiner Form, seines Geruchs, seiner \
  Farbe, seines Aussehens, seiner Verpackung, seiner Kennzeichnung, seines Volumens, seiner Größe \
  oder anderer Eigenschaften einem Lebensmittel ähnelt und leicht damit verwechselt werden kann \
  und daher von Verbrauchern, insbesondere von Kindern, zum Mund geführt, gelutscht oder geschluckt \
  werden könnte; ii) wenn ein Produkt, obwohl es für die Verwendung durch Kinder weder konzipiert \
  noch bestimmt ist, aufgrund seiner Gestaltung, seiner Verpackung oder seiner Eigenschaften \
  wahrscheinlich von Kindern verwendet wird oder einem Objekt ähnelt, das gemeinhin als für Kinder \
  attraktiv oder für die Verwendung durch Kinder bestimmt erscheint; g) sofern aufgrund der Art \
  des Produkts erforderlich, die angemessenen Cybersicherheitsmerkmale, die erforderlich sind, um \
  das Produkt vor äußeren Einflüssen, einschließlich böswilliger Dritter, zu schützen, sofern sich \
  ein solcher Einfluss auf die Sicherheit des Produkts auswirken könnte, einschließlich eines \
  möglichen Ausfalls der Verbindung; h) sofern die Art des Produkts dies erfordert, die sich \
  entwickelnden, lernenden und prädiktiven Funktionen des Produkts. (2) Die Möglichkeit, ein \
  höheres Sicherheitsniveau zu erreichen, oder die Verfügbarkeit anderer Produkte, von denen ein \
  geringeres Risiko ausgeht, ist kein Grund, ein Produkt als gefährliches Produkt anzusehen."

def art7_1_und_3 : Zitat := zitat "02023R0988-20260529" "Art. 7 Abs. 1"
  "Für die Zwecke dieser Verordnung wird vermutet, dass ein Produkt mit dem allgemeinen \
  Sicherheitsgebot gemäß Artikel 5 dieser Verordnung konform ist, wenn a) es den anwendbaren \
  europäischen Normen oder Teilen davon in Bezug auf die Risiken und Risikokategorien gerecht \
  wird, die durch diese Normen geregelt werden, deren Fundstellen gemäß Artikel 10 Absatz 7 der \
  Verordnung (EU) Nr. 1025/2012 im Amtsblatt der Europäischen Union veröffentlicht worden sind, \
  oder b) das Produkt in Ermangelung anwendbarer europäischer Normen gemäß Buchstabe a des \
  vorliegenden Absatzes nationalen Anforderungen gerecht wird, die in Bezug auf die Risiken und \
  Risikokategorien, die in Gesundheits- und Sicherheitsanforderungen im nationalen Recht des \
  Mitgliedstaats festgelegt sind, in dem es auf dem Markt bereitgestellt wird, sofern dieses Recht \
  mit dem Unionsrecht in Einklang steht."

def art7_3 : Zitat := zitat "02023R0988-20260529" "Art. 7 Abs. 3"
  "Die Vermutung der Konformität mit dem allgemeinen Sicherheitsgebot nach Absatz 1 hindert die \
  Marktüberwachungsbehörden jedoch nicht daran, alle geeigneten Maßnahmen im Rahmen dieser \
  Verordnung zu ergreifen, wenn es Anzeichen dafür gibt, dass ein Produkt trotz dieser Vermutung \
  gefährlich ist."

def art8_1 : Zitat := zitat "02023R0988-20260529" "Art. 8 Abs. 1"
  "Für die Zwecke des Artikels 6 und wenn die Vermutung der Sicherheit gemäß Artikel 7 nicht gilt, \
  werden bei der Bewertung der Sicherheit eines Produkts insbesondere, soweit verfügbar, die \
  folgenden Elemente berücksichtigt:"

def art8a_notfall : Zitat := zitat "02023R0988-20260529" "Art. 8a Abs. 1–3"
  "(1) Die Artikel 8b und 8c der vorliegenden Verordnung gelten nur, wenn die Kommission einen \
  Durchführungsrechtsakt gemäß Artikel 28 der Verordnung (EU) 2024/2747 in Bezug auf unter die \
  vorliegende Verordnung fallende Produkte erlassen hat. (2) Die Artikel 8b und 8c der \
  vorliegenden Verordnung gelten ausschließlich für unter die vorliegende Verordnung fallende \
  Produkte, die gemäß Artikel 18 Absatz 4 der Verordnung (EU) 2024/2747 als krisenrelevante Waren \
  eingestuft wurden. (3) Die Artikel 8b und 8c der vorliegenden Verordnung gelten ausschließlich \
  während des Notfallmodus für den Binnenmarkt, der gemäß Artikel 18 der Verordnung (EU) 2024/2747 \
  aktiviert wurde."

def art16_1_3 : Zitat := zitat "02023R0988-20260529" "Art. 16 Abs. 1–3"
  "(1) Ein unter diese Verordnung fallendes Produkt darf nicht in Verkehr gebracht werden, es sei \
  denn, es gibt einen in der Union niedergelassenen Wirtschaftsakteur, der in Bezug auf jenes \
  Produkt für die in Artikel 4 Absatz 3 der Verordnung (EU) 2019/1020 genannten Aufgaben \
  verantwortlich ist. Artikel 4 Absätze 2 und 3 jener Verordnung findet auf Produkte Anwendung, \
  die unter die vorliegende Verordnung fallen. Für die Zwecke der vorliegenden Verordnung sind \
  Bezugnahmen auf „Harmonisierungsrechtsvorschriften der Union“ und „anwendbare \
  Harmonisierungsrechtsvorschriften der Union“ in Artikel 4 Absatz 3 jener Verordnung als „die \
  vorliegende Verordnung“ zu verstehen. (2) Unbeschadet jeglicher Pflichten der Wirtschaftsakteure \
  nach der vorliegenden Verordnung überprüft der Wirtschaftsakteur nach Absatz 1 des vorliegenden \
  Artikels, zusätzlich zu den Aufgaben nach Artikel 4 Absatz 3 der Verordnung (EU) 2019/1020 und \
  um die Sicherheit des Produkts zu gewährleisten, für das er verantwortlich ist, sofern dies \
  angesichts der möglicherweise mit einem Produkt verbundenen Risiken angemessen ist, regelmäßig, \
  a) dass das Produkt den technischen Unterlagen nach Artikel 9 Absatz 2 der vorliegenden \
  Verordnung entspricht; b) dass das Produkt den Anforderungen nach Artikel 9 Absätze 5, 6 und 7 \
  dieser Verordnung entspricht. Der Wirtschaftsakteur nach Absatz 1 des vorliegenden Artikels \
  stellt auf Verlangen der Marktüberwachungsbehörden dokumentierte Nachweise über die \
  durchgeführten Überprüfungen bereit. (3) Auf dem Produkt oder auf seiner Verpackung, auf dem \
  Paket oder in einer Begleitunterlage werden der Name, der eingetragene Handelsname oder die \
  eingetragene Handelsmarke und die Kontaktdaten, einschließlich der Postanschrift und der \
  elekronische Adresse , des Wirtschaftsakteurs nach Absatz 1 angegeben."

def art50_1 : Zitat := zitat "02023R0988-20260529" "Art. 50 Abs. 1"
  "Die Richtlinien 87/357/EWG und 2001/95/EG werden mit Wirkung vom 13. Dezember 2024 aufgehoben."

def art51_uebergang : Zitat := zitat "02023R0988-20260529" "Art. 51"
  "Die Mitgliedstaaten dürfen das Bereitstellen auf dem Markt von unter die Richtlinie 2001/95/EG \
  fallenden Produkten nicht behindern, die mit jener Richtlinie konform sind und vor dem 13. \
  Dezember 2024 in Verkehr gebracht wurden."

def art52_anwendung : Zitat := zitat "02023R0988-20260529" "Art. 52"
  "Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft. Sie gilt ab dem 13. Dezember 2024. Diese Verordnung ist in allen \
  ihren Teilen verbindlich und gilt unmittelbar in jedem Mitgliedstaat."

def cra_art11_gpsr : Zitat := zitat "02024R2847-20241120" "Art. 11"
  "Abweichend von Artikel 2 Absatz 1 Unterabsatz 3 Buchstabe b der Verordnung (EU) 2023/988 finden \
  Kapitel III Abschnitt 1, Kapitel V und VII sowie die Kapitel IX bis XI der genannten Verordnung \
  Anwendung auf Produkte mit digitalen Elementen in Bezug auf Aspekte und Risiken oder \
  Risikokategorien, die nicht unter die vorliegende Verordnung fallen, sofern diese Produkte keinen \
  besonderen Sicherheitsanforderungen unterliegen, die in anderen \
  „Harmonisierungsrechtsvorschriften der Union“ im Sinne von Artikel 3 Nummer 27 der Verordnung \
  (EU) 2023/988 festgelegt sind."

def erwg8_harmonisierung : Zitat := zitat "32023R0988" "ErwG 8"
  "Die Bestimmungen der vorliegenden Verordnung bezüglich der Pflichten der Anbieter von \
  Online-Marktplätzen, der Pflichten von Wirtschaftsakteuren bei Unfällen, des Rechts auf Auskunft \
  und auf Abhilfe für Verbraucher sowie Produktsicherheitsrückrufen sollten für Produkte gelten, \
  die unter die Harmonisierungsrechtsvorschriften der Union fallen, soweit diese \
  Harmonisierungsrechtsvorschriften der Union keine speziellen Bestimmungen mit dem gleichen Zweck \
  enthalten."

def erwg9_migrationsprodukte : Zitat := zitat "32023R0988" "ErwG 9"
  "Für Produkte, die zur ausschließlich gewerblichen Nutzung konzipiert sind, die jedoch \
  anschließend auf den Verbrauchermarkt gelangt sind, sollte die vorliegende Verordnung ebenfalls \
  gelten, da sie unter vernünftigerweise vorhersehbaren Bedingungen die Gesundheit und Sicherheit \
  von Verbrauchern gefährden könnten."

def erwg21_ausrichtung : Zitat := zitat "32023R0988" "ErwG 21"
  "Die bloße Zugänglichkeit der Website der Wirtschaftsakteure oder der Anbieter von \
  Online-Marktplätzen in dem Mitgliedstaat, in dem der Verbraucher niedergelassen oder ansässig \
  ist, reicht bei Online-Verkäufen als Kriterium nicht aus."

def erwg39_verantwortlichePerson : Zitat := zitat "32023R0988" "ErwG 39"
  "Um die wirksame Durchsetzung dieser Verordnung zu gewährleisten, sollte die in Artikel 4 Absätze \
  1, 2 und 3 der Verordnung (EU) 2019/1020 festgelegte Pflicht auf Produkte ausgeweitet werden, die \
  nicht den Harmonisierungsrechtsvorschriften der Union unterliegen, um sicherzustellen, dass es \
  einen in der Union niedergelassenen verantwortlichen Wirtschaftsakteur gibt"

def erwg105_uebergang : Zitat := zitat "32023R0988" "ErwG 105"
  "Um Wirtschaftsakteuren und Anbietern von Online-Marktplätzen genügend Zeit einzuräumen, sich an \
  die Anforderungen dieser Verordnung, einschließlich der Informationsanforderungen, anzupassen, \
  ist es erforderlich, nach dem Inkrafttreten dieser Verordnung einen ausreichenden \
  Übergangszeitraum vorzusehen, in dem Produkte, die unter die Richtlinie 2001/95/EG fallen und \
  mit der genannten Richtlinie konform sind, noch in Verkehr gebracht werden dürfen. Die \
  Mitgliedstaaten sollten daher das Bereitstellen solcher Produkte auf dem Markt, einschließlich \
  Angeboten zum Kauf, nicht behindern."

/-! ## 1. Zeitlicher Geltungsbeginn und Übergangsbestimmung (Art. 50–52) -/

/-- Geltungsbeginn der GPSR nach Art. 52 Abs. 2 (und Aufhebungsstichtag der RL 2001/95/EG nach
    Art. 50 Abs. 1): 13. Dezember 2024 (`20241213`). -/
def stichtagGPSR : DatumZahl := 20241213

/-- Gilt die GPSR am angegebenen Prüfdatum nach Art. 52 Abs. 2? -/
def gpsrZeitlichAnwendbar (pruefdatum : DatumZahl) : Bool :=
  stichtagGPSR ≤ pruefdatum

/-- Auslegungslesart zur Reichweite der Übergangsbestimmung des Art. 51 für vor dem 13. 12. 2024
    in Verkehr gebrachte, mit RL 2001/95/EG konforme Altprodukte:
    * `nurBereitstellungGeschuetzt`: Maßgebliche, dem Wortlaut von Art. 51 („Bereitstellen auf dem
      Markt … nicht behindern“) und ErwG 105 entsprechende Lesart — geschützt sind lediglich das
      weitere Bereitstellen und neue Inverkehrbringens- bzw. Kennzeichnungsanforderungen; nach dem
      13. 12. 2024 ausgelöste Folgepflichten (z. B. Rückruf-Abhilfemaßnahmen nach Art. 37 oder
      Unfallmeldungen nach Art. 20) bleiben anwendbar.
    * `umfassenderBestandsschutz`: Schwache, am Wortlaut („Bereitstellen auf dem Markt … nicht
      behindern“) und Zweck des Art. 51 kaum gestützte Randlesart, die lediglich als
      Gegenüberstellung abbildet, wie das Ergebnis ausfiele, wenn RL-2001/95/EG-konforme Altprodukte
      insgesamt auch von nachgelagerten GPSR-Folgepflichten freigestellt würden. -/
inductive LesartArt51Uebergang where
  | nurBereitstellungGeschuetzt
  | umfassenderBestandsschutz
deriving DecidableEq, Repr

/-- Art. 51 i. V. m. Art. 52: Ist ein Produkt am `pruefdatum` vom Bestandsschutz des Art. 51
    (keine Behinderung des Bereitstellens auf dem Markt) erfasst?
    * Vor dem 13. 12. 2024 (`pruefdatum < 20241213`) gilt die GPSR noch nicht (`.nein`, da Art. 51
      erst ab Geltungsbeginn eingreift; stattdessen gilt noch RL 2001/95/EG).
    * Wurde das Produkt ab dem 13. 12. 2024 in Verkehr gebracht (`20241213 ≤ inverkehrbringen`),
      greift Art. 51 nicht (`.nein`).
    * Wurde es vor dem 13. 12. 2024 in Verkehr gebracht (`inverkehrbringen < 20241213`), hängt der
      Schutz von der Konformität mit RL 2001/95/EG (`Option Bool`) sowie — bei
      `nurBereitstellungGeschuetzt` — davon ab, ob die Maßnahme das Bereitstellen auf dem Markt
      betrifft. -/
def altproduktGeschuetztArt51 (lesart : LesartArt51Uebergang)
    (pruefdatum : DatumZahl)
    (inverkehrbringen : DatumZahl)
    (fielUnterRL2001_95 : Bool)
    (konformMitRL2001_95 : Option Bool)
    (betrifftBereitstellungAufMarkt : Bool) : Ergebnis :=
  if !gpsrZeitlichAnwendbar pruefdatum then
    .nein
  else if stichtagGPSR ≤ inverkehrbringen || !fielUnterRL2001_95 then
    .nein
  else
    match lesart with
    | .nurBereitstellungGeschuetzt =>
        if !betrifftBereitstellungAufMarkt then .nein
        else vonOption konformMitRL2001_95
    | .umfassenderBestandsschutz =>
        vonOption konformMitRL2001_95

/-! ## 2. Sachlicher Geltungsbereich, Ausnahmen, Fernabsatz & Harmonisierungsabgrenzung (Art. 2–4) -/

/-- Ausdrückliche Bereichsausnahmen nach Art. 2 Abs. 2 Buchst. a–i. -/
inductive AusschlussArt2Abs2 where
  /-- Keine Bereichsausnahme nach Art. 2 Abs. 2. -/
  | keiner
  /-- Human- und Tierarzneimittel (Buchst. a). -/
  | arzneimittel
  /-- Lebensmittel (Buchst. b). -/
  | lebensmittel
  /-- Futtermittel (Buchst. c). -/
  | futtermittel
  /-- Lebende Pflanzen und Tiere, GVO/GVM in geschlossenen Systemen, Reproduktionserzeugnisse (Buchst. d). -/
  | lebendePflanzenTiereGVO
  /-- Tierische Nebenprodukte und Folgeprodukte (Buchst. e). -/
  | tierischeNebenprodukte
  /-- Pflanzenschutzmittel (Buchst. f). -/
  | pflanzenschutzmittel
  /-- Beförderungsmittel, die von Dienstleistungserbringern direkt bedient werden (Buchst. g). -/
  | befoerderungsmittelDurchDienstleisterBedient
  /-- Luftfahrzeuge gemäß Art. 2 Abs. 3 Buchst. d VO (EU) 2018/1139 (Buchst. h). -/
  | luftfahrzeugeArt2Abs3d
  /-- Antiquitäten (Buchst. i i. V. m. Art. 3 Nr. 28). -/
  | antiquitaeten
deriving DecidableEq, Repr

/-- Zustand des Produkts im Sinne von Art. 2 Abs. 3. -/
inductive ProduktZustandArt2Abs3 where
  | neu
  | gebraucht
  | repariertOderWiederaufgearbeitet
  /-- Reparatur- oder wiederaufarbeitungsbedürftig UND eindeutig als solches gekennzeichnet
      (ausgenommen nach Art. 2 Abs. 3 Satz 2). -/
  | reparaturbeduerftigEindeutigGekennzeichnet
  /-- Reparatur- oder wiederaufarbeitungsbedürftig, aber NICHT eindeutig als solches gekennzeichnet
      (nicht ausgenommen!). -/
  | reparaturbeduerftigNichtGekennzeichnet
deriving DecidableEq, Repr

/-- Verbraucherbezug eines Gegenstands nach Art. 3 Nr. 1 i. V. m. ErwG 9 (Migrationsprodukte). -/
inductive VerbraucherbezugArt3Nr1 where
  /-- Für Verbraucher bestimmt. -/
  | fuerVerbraucherBestimmt
  /-- Nicht für Verbraucher bestimmt, wird aber unter vernünftigerweise vorhersehbaren Bedingungen
      wahrscheinlich von Verbrauchern benutzt (Migrationsprodukt, ErwG 9). -/
  | wahrscheinlichVonVerbrauchernBenutzt
  /-- Ausschließlich gewerbliches Produkt ohne vernünftigerweise vorhersehbare Verbrauchernutzung. -/
  | reinGewerblichOhneVerbrauchernutzung
  /-- Verbrauchernutzung unter vernünftigerweise vorhersehbaren Bedingungen ungeklärt. -/
  | ungeklaert
deriving DecidableEq, Repr

/-- Kapitelstruktur der GPSR (Fassung `02023R0988-20260529` inkl. Kapitel IIa nach VO (EU) 2024/2748)
    für die differenzierte Harmonisierungsabgrenzung des Art. 2 Abs. 1 UAbs. 3. -/
inductive GPSRKapitel where
  /-- Kapitel I (Art. 1–4): Allgemeine Bestimmungen. -/
  | kapitelI
  /-- Kapitel II (Art. 5–8): Sicherheitsanforderungen. -/
  | kapitelII
  /-- Kapitel IIa (Art. 8a–8c, eingefügt durch VO (EU) 2024/2748): Notfallverfahren. -/
  | kapitelIIa
  /-- Kapitel III Abschnitt 1 (Art. 9–18): Pflichten der Wirtschaftsakteure (inkl. Art. 13, 16). -/
  | kapitelIIIAbschnitt1
  /-- Kapitel III Abschnitt 2 (Art. 19–21): Fernabsatz, Unfallmeldung, elektronische Angaben. -/
  | kapitelIIIAbschnitt2
  /-- Kapitel IV (Art. 22): Anbieter von Online-Marktplätzen. -/
  | kapitelIV
  /-- Kapitel V (Art. 23–24): Marktüberwachung und Durchführung. -/
  | kapitelV
  /-- Kapitel VI (Art. 25–27): Schnellwarnsystem Safety Gate und Safety-Business-Gateway. -/
  | kapitelVI
  /-- Kapitel VII (Art. 28–32): Rolle der Kommission und Koordinierung der Durchsetzung. -/
  | kapitelVII
  /-- Kapitel VIII (Art. 33–39): Recht auf Auskunft und auf Abhilfe (inkl. Art. 35–37, 39). -/
  | kapitelVIII
  /-- Kapitel IX (Art. 40): Internationale Zusammenarbeit. -/
  | kapitelIX
  /-- Kapitel X (Art. 41–42): Finanzierungsbestimmungen. -/
  | kapitelX
  /-- Kapitel XI (Art. 43–52): Schlussbestimmungen (inkl. Art. 43 Haftung, Art. 44 Sanktionen, Art. 52). -/
  | kapitelXI
deriving DecidableEq, Repr

/-- Auslegungslesart zu Art. 2 Abs. 1 UAbs. 3 Buchst. b („soweit“ und „Kapiteln IX bis XI“):
    * `strengerWortlaut`: Wortlautgetreue Anwendung von Art. 2 Abs. 1 UAbs. 3 Buchst. b — auch
      Kapitel XI (einschließlich Art. 44 Sanktionen und Art. 43 Haftung) ist für harmonisierte
      Produkte ausgenommen, selbst wenn Kapitel II, Kapitel III Abschnitt 2, IV, VI oder VIII für
      sie eingreifen.
    * `teleologischKapitelXIAnwendbar`: Systematisch-teleologische Korrektur, wonach Kapitel XI
      (insbesondere Art. 44 Sanktionen und Art. 52 Anwendung) für harmonisierte Produkte genau
      insoweit anwendbar bleibt, wie in der konkreten Konstellation mindestens eines der materiellen
      GPSR-Kapitel (Kapitel II für nicht abgedeckte Risiken oder Kapitel III Abschnitt 2, IV, VI
      bzw. VIII mangels spezifischer Bestimmungen mit demselben Ziel) eingreift (`.ja` bei
      Eingreifen mindestens eines dieser Kapitel, `.nein` bei vollständiger Verdrängung, `.offen`
      bei ungeklärter Abgrenzung). -/
inductive LesartArt2Soweit where
  | strengerWortlaut
  | teleologischKapitelXIAnwendbar
deriving DecidableEq, Repr

/-- Sachverhalt für die Grundgeltungs- und Kapitelprüfung nach Art. 2, Art. 3 und Art. 4. -/
structure GeltungsSachverhaltGPSR where
  /-- Handelt es sich um einen Gegenstand (Art. 3 Nr. 1; reine Dienstleistungen ohne Produktbezug
      sind nach ErwG 17 ausgeschlossen)? -/
  istGegenstand : Bool
  /-- Verbraucherbezug (Art. 3 Nr. 1, ErwG 9). -/
  verbraucherbezug : VerbraucherbezugArt3Nr1
  /-- Im Rahmen einer Geschäftstätigkeit in Verkehr gebracht oder auf dem Unionsmarkt bereitgestellt
      (Art. 3 Nr. 6–7) — oder über Fernabsatz an Verbraucher in der Union ausgerichtet (Art. 4)?
      (`none` = Ausrichtung nach Art. 4 / ErwG 21 ungeklärt). -/
  aufUnionsmarktBereitgestelltOderAusgerichtet : Option Bool
  /-- Greift eine Bereichsausnahme des Art. 2 Abs. 2 Buchst. a–i ein? -/
  ausschlussAbs2 : AusschlussArt2Abs2
  /-- Produktzustand nach Art. 2 Abs. 3. -/
  zustandAbs3 : ProduktZustandArt2Abs3
  /-- Unterliegt das Produkt spezifischen Anforderungen der Harmonisierungsrechtsvorschriften der
      Union im Sinne des Art. 3 Nr. 27 (Anhang I VO (EU) 2019/1020 u. a.)? -/
  unterliegtHarmonisierungArt3Nr27 : Bool
  /-- Für Kapitel II (Art. 2 Abs. 1 UAbs. 2 und UAbs. 3 Buchst. a): Ist das konkret zu bewertende
      Risiko bzw. die Risikokategorie durch die spezifischen Sicherheitsanforderungen der
      Harmonisierungsrechtsvorschriften abgedeckt? (`none` = fachliche Abgrenzung offen). -/
  risikoDurchHarmonisierungAbgedeckt : Option Bool
  /-- Für Kapitel III Abschnitt 2, IV, VI und VIII (Art. 2 Abs. 1 UAbs. 1, ErwG 8): Bestehen im
      einschlägigen Unionsrecht spezifische Bestimmungen mit demselben Ziel (z. B. eigene
      Unfallmelde-, Marktplatz-, Schnellwarn- oder Rückrufabhilferegeln)? (`none` = Abgrenzung offen). -/
  spezifischeBestimmungMitSelbemZiel : Option Bool
deriving DecidableEq, Repr

/-- Grundlegende sachliche Anwendbarkeit der GPSR vor der kapitelspezifischen Harmonisierungsprüfung
    (Art. 2 Abs. 2–3, Art. 3 Nr. 1, 6–7, Art. 4). -/
def faelltInGrundGeltungArt2 (s : GeltungsSachverhaltGPSR) : Ergebnis :=
  if !s.istGegenstand then
    .nein
  else if s.ausschlussAbs2 != .keiner then
    .nein
  else if s.zustandAbs3 == .reparaturbeduerftigEindeutigGekennzeichnet then
    .nein
  else
    let verbErg : Ergebnis :=
      match s.verbraucherbezug with
      | .fuerVerbraucherBestimmt | .wahrscheinlichVonVerbrauchernBenutzt => .ja
      | .reinGewerblichOhneVerbrauchernutzung => .nein
      | .ungeklaert => .offen
    ergebnisUnd verbErg (vonOption s.aufUnionsmarktBereitgestelltOderAusgerichtet)

/-- Kapitelgenaue Anwendbarkeit der GPSR nach Art. 2 Abs. 1 UAbs. 1–3 (`02023R0988-20260529`).
    Bildet die „soweit“-Auffangfunktion für harmonisierte Produkte exakt ab:
    * Nicht harmonisierte Produkte: alle Kapitel anwendbar (sofern Grundgeltung `.ja`).
    * Harmonisierte Produkte (Art. 3 Nr. 27):
      - Kapitel I (Allgemeine Bestimmungen/Abgrenzungsregeln): anwendbar;
      - Kapitel II: nur soweit das konkrete Risiko nicht durch die Harmonisierungsrechtsvorschriften
        abgedeckt ist (Art. 2 Abs. 1 UAbs. 3 Buchst. a);
      - Kapitel III Abschnitt 2, IV, VI und VIII: anwendbar, soweit im Unionsrecht keine spezifischen
        Bestimmungen mit demselben Ziel bestehen (Art. 2 Abs. 1 UAbs. 1, ErwG 8);
      - Kapitel IIa, III Abschnitt 1, V, VII, IX und X: ausgenommen (Art. 2 Abs. 1 UAbs. 3 Buchst. b);
      - Kapitel XI: nach `lesart` entweder wörtlich ausgenommen (`strengerWortlaut`) oder
        akzessorisch genau dann anwendbar (`teleologischKapitelXIAnwendbar`), wenn mindestens eines
        der materiellen GPSR-Kapitel (Kapitel II, III Abschnitt 2, IV, VI oder VIII) in der
        konkreten Konstellation eingreift (andernfalls `.nein` bzw. `.offen`). -/
def kapitelAnwendbarArt2 (lesart : LesartArt2Soweit) (kap : GPSRKapitel)
    (s : GeltungsSachverhaltGPSR) : Ergebnis :=
  let grund := faelltInGrundGeltungArt2 s
  if grund != .ja then
    grund
  else if !s.unterliegtHarmonisierungArt3Nr27 then
    .ja
  else
    match kap with
    | .kapitelI => .ja
    | .kapitelII => ergebnisNicht (vonOption s.risikoDurchHarmonisierungAbgedeckt)
    | .kapitelIIIAbschnitt2 | .kapitelIV | .kapitelVI | .kapitelVIII =>
        ergebnisNicht (vonOption s.spezifischeBestimmungMitSelbemZiel)
    | .kapitelIIa | .kapitelIIIAbschnitt1 | .kapitelV | .kapitelVII | .kapitelIX | .kapitelX =>
        .nein
    | .kapitelXI =>
        match lesart with
        | .strengerWortlaut => .nein
        | .teleologischKapitelXIAnwendbar =>
            -- Akzessorisch zu den materiellen GPSR-Kapiteln (II, III Abschn. 2, IV, VI, VIII)
            ergebnisOder
              (ergebnisNicht (vonOption s.risikoDurchHarmonisierungAbgedeckt))
              (ergebnisNicht (vonOption s.spezifischeBestimmungMitSelbemZiel))

/-- Cross-Act-Regel (Art. 11 CRA `02024R2847-20241120` i. V. m. Art. 2 Abs. 1 UAbs. 3 Buchst. b GPSR):
    Für Verbraucherprodukte mit digitalen Elementen, die in den Anwendungsbereich des CRA fallen
    (`EuLawLean.CRA.faelltInAnwendungsbereich`), jedoch keinen *anderen* Harmonisierungsrechtsvorschriften
    unterliegen (`weitereHarmonisierungNebenCRA = false`), hebt Art. 11 CRA für nicht vom CRA
    abgedeckte Risiken den Ausschluss des Art. 2 Abs. 1 UAbs. 3 Buchst. b GPSR für
    **Kapitel III Abschnitt 1, V, VII sowie IX bis XI** wieder auf — lässt jedoch **Kapitel IIa**
    (Art. 8a–8c; eingefügt durch VO (EU) 2024/2748 vom 9. 10. 2024, ABl. L vom 8. 11. 2024,
    anwendbar ab 29. 5. 2026; der zwei Wochen später am 23. 10. 2024 erlassene CRA, ABl. L vom
    20. 11. 2024, übernahm Kapitel IIa nicht in die Aufzählung des Art. 11 CRA) außen vor! -/
def kapitelAnwendbarMitArt11CRA (lesartGPSR : LesartArt2Soweit)
    (lesartCRA : EuLawLean.CRA.LesartFossGeschaeftstaetigkeit)
    (craSachverhalt : EuLawLean.CRA.GeltungsSachverhalt)
    (weitereHarmonisierungNebenCRA : Bool)
    (kap : GPSRKapitel)
    (gpsrSachverhalt : GeltungsSachverhaltGPSR) : Ergebnis :=
  let basis := kapitelAnwendbarArt2 lesartGPSR kap gpsrSachverhalt
  let imCRA := EuLawLean.CRA.faelltInAnwendungsbereich lesartCRA craSachverhalt
  if faelltInGrundGeltungArt2 gpsrSachverhalt == .ja &&
     gpsrSachverhalt.unterliegtHarmonisierungArt3Nr27 &&
     imCRA == .ja &&
     !weitereHarmonisierungNebenCRA then
    match kap with
    | .kapitelIIIAbschnitt1 | .kapitelV | .kapitelVII
    | .kapitelIX | .kapitelX | .kapitelXI =>
        -- Art. 11 CRA reaktiviert diese Kapitel für nicht vom CRA abgedeckte Risiken
        ergebnisNicht (vonOption gpsrSachverhalt.risikoDurchHarmonisierungAbgedeckt)
    | _ => basis
  else
    basis

/-! ## 3. Allgemeines Sicherheitsgebot, Bewertungsaspekte, Konformitätsvermutung und Kapitel IIa (Art. 5–8c) -/

/-- Bewertungsaspekte der Produktsicherheit nach Art. 6 Abs. 1 Buchst. a–h und Abs. 2.
    Alle wertungsbedürftigen Kriterien werden als `Option Bool` übergeben (`some true` = Aspekt
    erfüllt / kein unannehmbares Risiko; `some false` = sicherheitsrelevanter Mangel / unannehmbares
    Risiko; `none` = fachliche Risikobewertung offen). -/
structure SicherheitsBewertungArt6 where
  /-- Buchst. a: Produkteigenschaften, Gestaltung, Verpackung, Anweisungen. -/
  eigenschaftenSicher : Option Bool
  /-- Buchst. b–c: Wechselwirkung mit anderen Produkten inkl. nicht eingebetteter Gegenstände. -/
  wechselwirkungMitAnderenProduktenSicher : Option Bool
  /-- Buchst. d: Aufmachung, Etikettierung, Alterskennzeichnung, Warnhinweise. -/
  aufmachungUndWarnhinweiseSicher : Option Bool
  /-- Buchst. e: Risiko für schutzbedürftige Verbraucher (Kinder, Ältere, Menschen mit Behinderungen)
      sowie geschlechtsspezifische Auswirkungen. -/
  schutzbeduerftigeUndGeschlechtSicher : Option Bool
  /-- Buchst. f: Erscheinungsbild (Lebensmittel-Nachahmung Ziff. i, Kinderattraktivität Ziff. ii). -/
  erscheinungsbildUnbedenklich : Option Bool
  /-- Buchst. g: Erfordert die Art des Produkts Cybersicherheitsmerkmale? -/
  cybersicherheitErforderlich : Bool
  /-- Buchst. g: Sind angemessene Cybersicherheitsmerkmale gegen äußere Einflüsse / böswillige
      Dritte (inkl. Verbindungsausfall) vorhanden? -/
  cybersicherheitAngemessen : Option Bool
  /-- Buchst. h: Erfordert die Art des Produkts eine Bewertung sich entwickelnder, lernender und
      prädiktiver (KI-naher) Funktionen? -/
  lernendeFunktionenRelevant : Bool
  /-- Buchst. h: Bleibt das Produkt trotz sich entwickelnder, lernender und prädiktiver Funktionen
      sicher? -/
  lernendeFunktionenSicher : Option Bool
  /-- Art. 6 Abs. 2: Existiert ein anderes Produkt mit noch geringerem Risiko bzw. ein erreichbares
      höheres Sicherheitsniveau? (Darf das Produkt für sich genommen NICHT gefährlich machen!) -/
  sichereresAlternativproduktVerfuegbar : Bool
deriving DecidableEq, Repr

/-- Bewertung nach Art. 6 Abs. 1 und Abs. 2, ob die geprüften Sicherheitsaspekte ein sicheres Produkt
    (Art. 3 Nr. 2) tragen. Gemäß Art. 6 Abs. 2 ist `sichereresAlternativproduktVerfuegbar` ohne
    Einfluss auf das Ergebnis. -/
def bewertungSicherArt6 (b : SicherheitsBewertungArt6) : Ergebnis :=
  let cyberErg : Ergebnis :=
    if b.cybersicherheitErforderlich then vonOption b.cybersicherheitAngemessen else .ja
  let kiErg : Ergebnis :=
    if b.lernendeFunktionenRelevant then vonOption b.lernendeFunktionenSicher else .ja
  ergebnisUnd (vonOption b.eigenschaftenSicher)
    (ergebnisUnd (vonOption b.wechselwirkungMitAnderenProduktenSicher)
      (ergebnisUnd (vonOption b.aufmachungUndWarnhinweiseSicher)
        (ergebnisUnd (vonOption b.schutzbeduerftigeUndGeschlechtSicher)
          (ergebnisUnd (vonOption b.erscheinungsbildUnbedenklich)
            (ergebnisUnd cyberErg kiErg)))))

/-- Art. 7 Abs. 1: Greift die Vermutung der Konformität mit dem allgemeinen Sicherheitsgebot (Art. 5)
    hinsichtlich der geregelten Risiken ein?
    * Buchst. a: Produkt erfüllt im Amtsblatt veröffentlichte europäische Normen.
    * Buchst. b: Nur *in Ermangelung* anwendbarer europäischer Normen nach Buchst. a genügt die
      Konformität mit unionsrechtskonformen nationalen Gesundheits- und Sicherheitsanforderungen. -/
def konformitaetsvermutungArt7Abs1
    (anwendbareAmtsblattEuNormVorhanden : Bool)
    (entsprichtAmtsblattEuNorm : Bool)
    (entsprichtNationalerAnforderung : Bool)
    (nationalesRechtUnionsrechtskonform : Option Bool) : Ergebnis :=
  if anwendbareAmtsblattEuNormVorhanden then
    vonBool entsprichtAmtsblattEuNorm
  else if !entsprichtNationalerAnforderung then
    .nein
  else
    vonOption nationalesRechtUnionsrechtskonform

/-- Art. 7 Abs. 3: Hindert eine bestehende Konformitätsvermutung nach Art. 7 Abs. 1 die
    Marktüberwachungsbehörden am Eingreifen, wenn Anzeichen dafür vorliegen, dass das Produkt
    trotzdem gefährlich ist? Nein — bei Vorliegen solcher Anzeichen bleiben geeignete Maßnahmen
    stets zulässig (`.ja`). -/
def marktueberwachungZulaessigArt7Abs3 (_vermutungGreift : Ergebnis)
    (anzeichenFuerGefaehrlichkeit : Option Bool) : Ergebnis :=
  vonOption anzeichenFuerGefaehrlichkeit

/-- Art. 5 i. V. m. Art. 3 Nr. 2–3, Art. 6 und Art. 7: Darf der Wirtschaftsakteur das Produkt nach
    dem allgemeinen Sicherheitsgebot in Verkehr bringen oder auf dem Markt bereitstellen?
    * Greift eine unwiderlegte Konformitätsvermutung nach Art. 7 Abs. 1 für die maßgeblichen Risiken
      ohne gegenteilige Gefährlichkeitsanzeichen (`anzeichenFuerGefaehrlichkeit = some false`),
      so ist das Gebot erfüllt (`.ja`).
    * Bei Widerlegung/Fehlen der Vermutung entscheidet die Gesamtbewertung nach Art. 6 (und Art. 8). -/
def sicherheitsgebotArt5Erfuellt (vermutungArt7 : Ergebnis)
    (anzeichenGefaehrlichTrotzVermutung : Option Bool)
    (bewertungArt6 : SicherheitsBewertungArt6) : Ergebnis :=
  match vermutungArt7, anzeichenGefaehrlichTrotzVermutung with
  | .ja, some false => .ja
  | _, some true => .nein
  | _, _ => bewertungSicherArt6 bewertungArt6

/-- Art. 8a Abs. 1–3 (Kapitel IIa, eingefügt durch VO (EU) 2024/2748): Gelten die Notfallverfahren
    der Art. 8b und 8c? Erfordert kumulativ: (1) Durchführungsrechtsakt der Kommission nach Art. 28
    VO (EU) 2024/2747, (2) Einstufung als krisenrelevante Ware nach Art. 18 Abs. 4 VO (EU) 2024/2747
    und (3) aktivierten Notfallmodus für den Binnenmarkt nach Art. 18 VO (EU) 2024/2747. -/
def notfallverfahrenAnwendbarArt8a
    (durchfuehrungsrechtsaktArt28Erlassen : Bool)
    (alsKrisenrelevanteWareEingestuft : Bool)
    (notfallmodusAktiv : Bool) : Bool :=
  durchfuehrungsrechtsaktArt28Erlassen &&
    alsKrisenrelevanteWareEingestuft &&
    notfallmodusAktiv

/-! ## 4. Verantwortliche Person in der Union (Art. 16 GPSR) & Brücke zur Produkthaftung (Art. 8) -/

/-- Stufenkaskade der in der Union niedergelassenen verantwortlichen Person gemäß Art. 16 Abs. 1
    GPSR i. V. m. Art. 4 Abs. 2 VO (EU) 2019/1020. -/
inductive VerantwortlichePersonArt16 where
  | herstellerInEU
  | einfuehrerInEU
  | bevollmaechtigterInEU
  | fulfilmentDienstleisterInEU
  | keineInEU
deriving DecidableEq, Repr

/-- Sachverhalt zur Bestimmung der verantwortlichen Person nach Art. 16 Abs. 1 und Abs. 3. -/
structure VerantwortlichePersonLageArt16 where
  herstellerInEU : Bool
  einfuehrerInEU : Bool
  bevollmaechtigterInEU : Bool
  fulfilmentDienstleisterInEU : Bool
  /-- Art. 16 Abs. 3: Name/Marke, Postanschrift und elektronische Adresse der verantwortlichen
      Person auf Produkt, Verpackung, Paket oder Begleitunterlage angegeben. -/
  angabenAbs3Vorhanden : Bool
deriving DecidableEq, Repr

/-- Bestimmt die vorrangig verantwortliche Person in der Union gemäß der Kaskade des Art. 4 Abs. 2
    VO (EU) 2019/1020 i. V. m. Art. 16 Abs. 1 GPSR:
    1. Hersteller in der Union,
    2. Einführer (wenn Hersteller außerhalb der Union),
    3. Bevollmächtigter mit schriftlichem Auftrag,
    4. Fulfilment-Dienstleister in der Union (wenn keiner der vorgenannten in der Union niedergelassen). -/
def bestimmeVerantwortlichePersonArt16 (l : VerantwortlichePersonLageArt16) :
    VerantwortlichePersonArt16 :=
  if l.herstellerInEU then .herstellerInEU
  else if l.einfuehrerInEU then .einfuehrerInEU
  else if l.bevollmaechtigterInEU then .bevollmaechtigterInEU
  else if l.fulfilmentDienstleisterInEU then .fulfilmentDienstleisterInEU
  else .keineInEU

/-- Art. 16 Abs. 1 und Abs. 3: Darf ein nicht harmonisiertes GPSR-Produkt in der Union in Verkehr
    gebracht werden?
    * Ohne in der Union niedergelassenen verantwortlichen Wirtschaftsakteur gilt das absolute
      Inverkehrbringensverbot des Art. 16 Abs. 1 (`.nein`).
    * Fehlende Kontaktdaten nach Art. 16 Abs. 3 begründen ebenfalls fehlende Konformität (`.nein`). -/
def inverkehrbringenZulaessigArt16 (l : VerantwortlichePersonLageArt16) : Ergebnis :=
  match bestimmeVerantwortlichePersonArt16 l with
  | .keineInEU => .nein
  | _ => vonBool l.angabenAbs3Vorhanden

/-! ## Beidseitige Grenzen, Beispiele, Cross-Act-Theoreme und universelle Sätze -/

/-! ### Zeitlicher Geltungsbeginn & Übergangsbestimmung (Art. 51–52: `20241212` vs. `20241213`) -/

/-- Beidseitige Stichtagsgrenze des Art. 52 Abs. 2: Am 12. 12. 2024 gilt die GPSR noch nicht,
    ab dem 13. 12. 2024 gilt sie unmittelbar. -/
theorem stichtag_art52_beidseitig :
    gpsrZeitlichAnwendbar 20241212 = false ∧
    gpsrZeitlichAnwendbar 20241213 = true := by
  decide

/-- Universeller Stichtagssatz zu Art. 52 Abs. 2. -/
theorem gpsrZeitlichAnwendbar_iff (d : DatumZahl) :
    gpsrZeitlichAnwendbar d = true ↔ stichtagGPSR ≤ d := by
  simp [gpsrZeitlichAnwendbar]

/-- Beidseitige Grenze für die Übergangsbestimmung des Art. 51:
    * Ein am 12. 12. 2024 in Verkehr gebrachtes, mit RL 2001/95/EG konformes Produkt genießt ab
      dem 13. 12. 2024 Schutz beim weiteren Bereitstellen auf dem Markt (`.ja`);
    * ein am 13. 12. 2024 in Verkehr gebrachtes Produkt fällt nicht mehr unter Art. 51 (`.nein`). -/
theorem uebergang_art51_beidseitig :
    altproduktGeschuetztArt51 .nurBereitstellungGeschuetzt 20241213 20241212 true (some true) true = .ja ∧
    altproduktGeschuetztArt51 .nurBereitstellungGeschuetzt 20241213 20241213 true (some true) true = .nein ∧
    altproduktGeschuetztArt51 .nurBereitstellungGeschuetzt 20241212 20241212 true (some true) true = .nein := by
  decide

/-- Gegenüberstellung der maßgeblichen Lesart (`nurBereitstellungGeschuetzt`) mit der schwachen,
    textlich kaum gestützten Randlesart (`umfassenderBestandsschutz`) bei nachgelagerten Pflichten
    (nicht bloßes Bereitstellen) für ein vor dem 13. 12. 2024 in Verkehr gebrachtes Altprodukt. -/
theorem uebergang_art51_lesartendivergenz :
    altproduktGeschuetztArt51 .nurBereitstellungGeschuetzt 20250601 20241212 true (some true) false = .nein ∧
    altproduktGeschuetztArt51 .umfassenderBestandsschutz 20250601 20241212 true (some true) false = .ja := by
  decide

/-- Ohne Klärung der RL-2001/95/EG-Konformität bleibt Art. 51 ehrlich `.offen`. -/
theorem uebergang_art51_konformitaet_offen :
    altproduktGeschuetztArt51 .nurBereitstellungGeschuetzt 20250115 20241101 true none true = .offen := by
  decide

/-! ### Sachlicher Geltungsbereich & Harmonisierungsabgrenzung (Art. 2–4) -/

/-- Standard-Verbraucherprodukt ohne Harmonisierungsrechtsvorschriften (z. B. einfaches Möbelstück). -/
def beispielStandardProdukt : GeltungsSachverhaltGPSR where
  istGegenstand := true
  verbraucherbezug := .fuerVerbraucherBestimmt
  aufUnionsmarktBereitgestelltOderAusgerichtet := some true
  ausschlussAbs2 := .keiner
  zustandAbs3 := .neu
  unterliegtHarmonisierungArt3Nr27 := false
  risikoDurchHarmonisierungAbgedeckt := none
  spezifischeBestimmungMitSelbemZiel := none

/-- Harmonisiertes Verbraucherprodukt (z. B. Spielzeug/Elektrogerät) mit nicht harmonisiertem
    Restrisiko und ohne sektorspezifische Online-Marktplatz- oder Rückrufabhilferegelung. -/
def beispielHarmonisiertesProduktRestrisiko : GeltungsSachverhaltGPSR where
  istGegenstand := true
  verbraucherbezug := .fuerVerbraucherBestimmt
  aufUnionsmarktBereitgestelltOderAusgerichtet := some true
  ausschlussAbs2 := .keiner
  zustandAbs3 := .neu
  unterliegtHarmonisierungArt3Nr27 := true
  risikoDurchHarmonisierungAbgedeckt := some false
  spezifischeBestimmungMitSelbemZiel := some false

/-- Alle neun Ausnahmen des Art. 2 Abs. 2 schließen die Grundgeltung unbedingt aus. -/
theorem ausschluss_art2_abs2_wirkt (s : GeltungsSachverhaltGPSR)
    (h : s.ausschlussAbs2 ≠ .keiner) :
    faelltInGrundGeltungArt2 s = .nein := by
  cases ha : s.ausschlussAbs2 <;> simp [faelltInGrundGeltungArt2, ha] at h ⊢

/-- Art. 2 Abs. 3 Satz 2: Nur *eindeutig gekennzeichnete* reparaturbedürftige Produkte sind
    ausgenommen; unmarkierte defekte Gebrauchtwaren bleiben erfasst. -/
theorem reparaturbeduerftig_kennzeichnung_entscheidet :
    faelltInGrundGeltungArt2
      { beispielStandardProdukt with zustandAbs3 := .reparaturbeduerftigEindeutigGekennzeichnet } = .nein ∧
    faelltInGrundGeltungArt2
      { beispielStandardProdukt with zustandAbs3 := .reparaturbeduerftigNichtGekennzeichnet } = .ja := by
  decide

/-- Art. 2 Abs. 1 UAbs. 3 („soweit“): Bei harmonisierten Produkten greift Kapitel II für nicht
    abgedeckte Risiken als Auffangnetz (`.ja`), entfällt für abgedeckte Risiken (`.nein`), während
    Kapitel III Abschnitt 2, IV, VI und VIII anwendbar bleiben und Kapitel IIa, III Abschnitt 1, V,
    VII, IX und X ausgenommen sind. -/
theorem harmonisierung_kapitelmatrix :
    kapitelAnwendbarArt2 .strengerWortlaut .kapitelII beispielHarmonisiertesProduktRestrisiko = .ja ∧
    kapitelAnwendbarArt2 .strengerWortlaut .kapitelII
      { beispielHarmonisiertesProduktRestrisiko with risikoDurchHarmonisierungAbgedeckt := some true } = .nein ∧
    kapitelAnwendbarArt2 .strengerWortlaut .kapitelIIIAbschnitt1 beispielHarmonisiertesProduktRestrisiko = .nein ∧
    kapitelAnwendbarArt2 .strengerWortlaut .kapitelIIIAbschnitt2 beispielHarmonisiertesProduktRestrisiko = .ja ∧
    kapitelAnwendbarArt2 .strengerWortlaut .kapitelIV beispielHarmonisiertesProduktRestrisiko = .ja ∧
    kapitelAnwendbarArt2 .strengerWortlaut .kapitelVI beispielHarmonisiertesProduktRestrisiko = .ja ∧
    kapitelAnwendbarArt2 .strengerWortlaut .kapitelVIII beispielHarmonisiertesProduktRestrisiko = .ja ∧
    kapitelAnwendbarArt2 .strengerWortlaut .kapitelIIa beispielHarmonisiertesProduktRestrisiko = .nein := by
  decide

/-- Befund zu Art. 2 Abs. 1 UAbs. 3 Buchst. b vs. Kapitel XI (Art. 44 Sanktionen):
    * Greift für ein harmonisiertes Produkt mindestens ein materielles GPSR-Kapitel ein (hier
      Kapitel II, III Abschnitt 2, IV, VI und VIII), divergieren die Lesarten bei Kapitel XI:
      `.strengerWortlaut` schließt Kapitel XI pauschal aus (`.nein`), während
      `.teleologischKapitelXIAnwendbar` es akzessorisch anwendet (`.ja`).
    * Sind hingegen sämtliche materiellen GPSR-Kapitel (II, III Abschnitt 2, IV, VI, VIII) durch
      spezifisches Unionsrecht verdrängt, liefert auch `.teleologischKapitelXIAnwendbar` `.nein`
      (bzw. `.offen` bei ungeklärter Verdrängung) — Kapitel XI wird also nicht bedingungslos
      angewendet. -/
theorem kapitelXI_harmonisierte_lesartendivergenz :
    kapitelAnwendbarArt2 .strengerWortlaut .kapitelVIII beispielHarmonisiertesProduktRestrisiko = .ja ∧
    kapitelAnwendbarArt2 .strengerWortlaut .kapitelXI beispielHarmonisiertesProduktRestrisiko = .nein ∧
    kapitelAnwendbarArt2 .teleologischKapitelXIAnwendbar .kapitelXI beispielHarmonisiertesProduktRestrisiko = .ja ∧
    kapitelAnwendbarArt2 .teleologischKapitelXIAnwendbar .kapitelXI
      { beispielHarmonisiertesProduktRestrisiko with
        risikoDurchHarmonisierungAbgedeckt := some true,
        spezifischeBestimmungMitSelbemZiel := some true } = .nein ∧
    kapitelAnwendbarArt2 .teleologischKapitelXIAnwendbar .kapitelXI
      { beispielHarmonisiertesProduktRestrisiko with
        risikoDurchHarmonisierungAbgedeckt := some true,
        spezifischeBestimmungMitSelbemZiel := none } = .offen := by
  decide

/-! ### Cross-Act-Brücke GPSR ↔ CRA (Art. 11 VO (EU) 2024/2847 vs. Art. 2 Abs. 1 UAbs. 3 Buchst. b GPSR) -/

/-- Kommerzielles Verbraucher-Smart-Gerät, das allein dem CRA (nicht aber weiteren
    Harmonisierungsrechtsvorschriften) unterliegt und ein nicht vom CRA erfasstes physisches Risiko
    aufweist. -/
def beispielCraVerbraucherProdukt : EuLawLean.CRA.GeltungsSachverhalt where
  angebot := .hardwareOderSoftwareProdukt
  hatDatenverbindung := some true
  vertriebsmodell := .keineFossGeschaeftlich
  aufUnionsmarktAbgegeben := true
  ausnahme := .keine

/-- Cross-Act-Theorem GPSR ↔ CRA (Art. 11 CRA vs. Art. 2 Abs. 1 UAbs. 3 Buchst. b GPSR in der
    Fassung `02023R0988-20260529` nach VO (EU) 2024/2748):
    1. Ohne Art. 11 CRA wären Kapitel III Abschnitt 1, V, VII, IX–XI und IIa nach Art. 2 Abs. 1
       UAbs. 3 Buchst. b GPSR ausgeschlossen.
    2. Art. 11 CRA reaktiviert für nicht vom CRA abgedeckte Risiken reiner CRA-Produkte
       Kapitel III Abschnitt 1 (einschließlich Art. 16 verantwortliche Person), V, VII und IX–XI.
    3. **Koordinationslücke bei Kapitel IIa (VO (EU) 2024/2748 vs. Art. 11 CRA):** VO (EU) 2024/2748
       wurde bereits am 9. 10. 2024 erlassen (ABl. L vom 8. 11. 2024; Kapitel IIa anwendbar ab
       29. 5. 2026), der CRA zwei Wochen später am 23. 10. 2024 (ABl. L vom 20. 11. 2024). Gleichwohl
       nahm Art. 11 CRA das in Art. 2 Abs. 1 UAbs. 3 Buchst. b GPSR ausgenommene **Kapitel IIa**
       (Notfallverfahren Art. 8a–8c) nicht in seine Rückausnahme auf, sodass es ausgeschlossen bleibt. -/
theorem cross_act_cra_art11_reaktivierung_und_kapitelIIa_luecke :
    EuLawLean.CRA.faelltInAnwendungsbereich .erwg18Monetarisierung beispielCraVerbraucherProdukt = .ja ∧
    kapitelAnwendbarArt2 .strengerWortlaut .kapitelIIIAbschnitt1 beispielHarmonisiertesProduktRestrisiko = .nein ∧
    kapitelAnwendbarMitArt11CRA .strengerWortlaut .erwg18Monetarisierung
      beispielCraVerbraucherProdukt false .kapitelIIIAbschnitt1 beispielHarmonisiertesProduktRestrisiko = .ja ∧
    kapitelAnwendbarMitArt11CRA .strengerWortlaut .erwg18Monetarisierung
      beispielCraVerbraucherProdukt false .kapitelXI beispielHarmonisiertesProduktRestrisiko = .ja ∧
    kapitelAnwendbarMitArt11CRA .strengerWortlaut .erwg18Monetarisierung
      beispielCraVerbraucherProdukt false .kapitelIIa beispielHarmonisiertesProduktRestrisiko = .nein := by
  decide

/-! ### Allgemeines Sicherheitsgebot, Art. 6 Abs. 2, Art. 7 und Art. 8a -/

/-- Beispiel für ein in allen geprüften Aspekten sicheres vernetztes Produkt. -/
def beispielSicheresVernetztesProdukt : SicherheitsBewertungArt6 where
  eigenschaftenSicher := some true
  wechselwirkungMitAnderenProduktenSicher := some true
  aufmachungUndWarnhinweiseSicher := some true
  schutzbeduerftigeUndGeschlechtSicher := some true
  erscheinungsbildUnbedenklich := some true
  cybersicherheitErforderlich := true
  cybersicherheitAngemessen := some true
  lernendeFunktionenRelevant := true
  lernendeFunktionenSicher := some true
  sichereresAlternativproduktVerfuegbar := false

/-- Strukturelle Abbildungsprüfung (kein eigenständiger Rechtsbefund i. S. v. `BEFUNDE.md`):
    Verifiziert per `rfl`, dass das Feld `sichereresAlternativproduktVerfuegbar` in
    `bewertungSicherArt6` entsprechend Art. 6 Abs. 2 bewusst unberücksichtigt bleibt. -/
theorem art6_abs2_alternativprodukt_irrelevant (b : SicherheitsBewertungArt6) :
    bewertungSicherArt6 { b with sichereresAlternativproduktVerfuegbar := true } =
    bewertungSicherArt6 { b with sichereresAlternativproduktVerfuegbar := false } := by
  rfl

/-- Art. 6 Abs. 1 Buchst. g–h: Mangelnde Cybersicherheit oder unsichere lernende Funktionen machen
    ein entsprechendes Produkt nach Art. 5 unsicher; bei fehlender Bewertung bleibt das Ergebnis
    ehrlich `.offen`. -/
theorem art6_cyber_und_ki_entscheiden :
    bewertungSicherArt6 beispielSicheresVernetztesProdukt = .ja ∧
    bewertungSicherArt6 { beispielSicheresVernetztesProdukt with cybersicherheitAngemessen := some false } = .nein ∧
    bewertungSicherArt6 { beispielSicheresVernetztesProdukt with lernendeFunktionenSicher := some false } = .nein ∧
    bewertungSicherArt6 { beispielSicheresVernetztesProdukt with lernendeFunktionenSicher := none } = .offen := by
  decide

/-- Art. 7 Abs. 1 und Abs. 3: Nationale Anforderungen begründen nur bei Fehlen einer Amtsblatt-EU-Norm
    eine Konformitätsvermutung; Anzeichen für Gefährlichkeit durchbrechen auch eine bestehende
    Konformitätsvermutung (Art. 7 Abs. 3). -/
theorem art7_vermutung_und_durchgriff :
    konformitaetsvermutungArt7Abs1 true true false (some false) = .ja ∧
    konformitaetsvermutungArt7Abs1 true false true (some true) = .nein ∧
    konformitaetsvermutungArt7Abs1 false false true (some true) = .ja ∧
    sicherheitsgebotArt5Erfuellt .ja (some false) beispielSicheresVernetztesProdukt = .ja ∧
    sicherheitsgebotArt5Erfuellt .ja (some true) beispielSicheresVernetztesProdukt = .nein := by
  decide

/-- Art. 8a Abs. 1–3: Alle drei Voraussetzungen des Notfallverfahrens sind kumulativ. -/
theorem notfallverfahren_art8a_kumulativ (a b c : Bool) :
    notfallverfahrenAnwendbarArt8a a b c = true ↔ a = true ∧ b = true ∧ c = true := by
  cases a <;> cases b <;> cases c <;> decide

/-! ### Verantwortliche Person (Art. 16 GPSR) & Cross-Act-Vergleich mit Produkthaftung (Art. 8) -/

/-- Stufenkaskade des Art. 16 Abs. 1: Bei Sitz des Herstellers in der EU ist dieser vorrangig;
    fehlt jeder der vier Akteure in der Union, ist das Inverkehrbringen verboten. -/
theorem verantwortlichePerson_kaskade_und_verbot :
    bestimmeVerantwortlichePersonArt16 ⟨true, true, true, true, true⟩ = .herstellerInEU ∧
    bestimmeVerantwortlichePersonArt16 ⟨false, true, true, true, true⟩ = .einfuehrerInEU ∧
    bestimmeVerantwortlichePersonArt16 ⟨false, false, true, true, true⟩ = .bevollmaechtigterInEU ∧
    bestimmeVerantwortlichePersonArt16 ⟨false, false, false, true, true⟩ = .fulfilmentDienstleisterInEU ∧
    bestimmeVerantwortlichePersonArt16 ⟨false, false, false, false, true⟩ = .keineInEU ∧
    inverkehrbringenZulaessigArt16 ⟨false, false, false, false, true⟩ = .nein ∧
    inverkehrbringenZulaessigArt16 ⟨false, false, false, true, false⟩ = .nein ∧
    inverkehrbringenZulaessigArt16 ⟨false, false, false, true, true⟩ = .ja := by
  decide

/-- Cross-Act-Sachverhalt Drittlands-Direktversand (Post- oder Paketdienst, neutraler B2C-Marktplatz
    ohne Anschein eigenen Angebots nach Art. 6 Abs. 3 DSA, kein EU-Einführer, kein Bevollmächtigter,
    kein Fulfilment-Dienstleister). -/
def beispielDirektversandProdHaft : EuLawLean.Produkthaftung.HaftungskaskadeLage where
  herstellerSitzInEU := false
  komponenteUnterKontrolleUndUrsache := false
  komponenteSelbstProduktAusserhalbKontrolle := false
  aenderungWesentlich := some false
  aenderungAusserhalbHerstellerkontrolle := false
  nachAenderungBereitgestelltOderInBetrieb := false
  importeurVorhanden := false
  importeurSitzInEU := false
  bevollmaechtigterInEUVorhanden := false
  fulfilmentBeteiligt := false
  lieferantBeteiligt := false
  abs1AkteurInEUErmittelbar := false
  aufforderungDurchGeschaedigten := true
  benennung := .keineBenennung
  plattformB2CFernabsatz := true
  plattformIstSelbstWirtschaftsakteur := false
  art6Abs3DSAErfuellt := some false

/-- Cross-Act-Theorem GPSR Art. 16 ↔ Produkthaftungsrichtlinie Art. 8
    (`EuLawLean.Produkthaftung.akteurHaftbarArt8`):
    Im rechtswidrigen Drittlands-Direktversand ohne EU-verantwortliche Person untersagt
    **Art. 16 Abs. 1 GPSR** das Inverkehrbringen öffentlich-rechtlich (`.nein`), während innerhalb
    der zivilrechtlichen Haftungskaskade des **Art. 8 RL (EU) 2024/2853** weder der beteiligte
    Post- oder Paketdienst noch der neutrale B2C-Online-Marktplatz (mangels Art. 6 Abs. 3 DSA)
    einen haftenden EU-Schuldner stellt (`.nein`). -/
theorem cross_act_gpsr_art16_vs_produkthaftung_art8 :
    inverkehrbringenZulaessigArt16 ⟨false, false, false, false, false⟩ = .nein ∧
    EuLawLean.Produkthaftung.akteurHaftbarArt8 .postOderPaketdienst beispielDirektversandProdHaft = .nein ∧
    EuLawLean.Produkthaftung.akteurHaftbarArt8 .onlinePlattform beispielDirektversandProdHaft = .nein := by
  decide

end EuLawLean.GPSR
