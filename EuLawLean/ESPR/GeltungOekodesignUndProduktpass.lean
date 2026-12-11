import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Ökodesign-Verordnung (ESPR): Geltungsbereich, Ökodesign-Anforderungen, Digitaler Produktpass, Etiketten & Selbstregulierung

Rechtsakt und Fassung:
* Verordnung (EU) 2024/1781 des Europäischen Parlaments und des Rates vom 13. Juni 2024 zur
  Schaffung eines Rahmens für die Festlegung von Ökodesign-Anforderungen für nachhaltige Produkte,
  zur Änderung der Richtlinie (EU) 2020/1828 und der Verordnung (EU) 2023/1542 und zur Aufhebung
  der Richtlinie 2009/125/EG (ESPR — Ecodesign for Sustainable Products Regulation).
* Konsolidierte Fassung vom 28. 6. 2024 einschließlich der Berichtigungen C1 (ABl. L 2024/90493
  vom 7. 8. 2024), C2 (ABl. L 2025/90356 vom 28. 4. 2025) und C3 (ABl. L 2025/90963 vom
  27. 11. 2025) (`02024R1781-20240628`).
* Amtsblatt-Erstfassung ABl. L, 2024/1781 vom 28. 6. 2024 (`32024R1781`) für Erwägungsgründe.

Modellierte Bestimmungen:
* **Art. 1–3, Art. 5 Abs. 5:** Sachlicher und zeitlicher Anwendungsbereich (physische Waren einschl.
  Bauteile und Zwischenprodukte), Ausnahmen (Lebensmittel, Futtermittel, Arzneimittel,
  Tierarzneimittel, lebende Pflanzen/Tiere/Mikroorganismen, Erzeugnisse menschlichen Ursprungs,
  Reproduktionserzeugnisse, sektorale Teilausnahme für Fahrzeuge nach VO 167/2013, 168/2013 und
  2018/858 sowie Verteidigung/nationale Sicherheit), freier Warenverkehr, Sperrwirkung für
  harmonisierte Parameter und Messe- sowie Ausstellungsausnahme (Art. 3 Abs. 5).
* **Art. 4–8, Art. 18, Art. 41 Abs. 4 (i. d. F. C2), Anhang I:** Delegierte Rechtsakte für
  Ökodesign-Anforderungen (16 Produktaspekte, Anhang-I-Parameter, Leistungs- vs.
  Informationsanforderungen, Verbot bloßer Null-Anforderungs-Rechtsakte für gesamte Produktgruppen
  nach Art. 4 Abs. 3, horizontale Ausnahme nach Art. 7 Abs. 2 UAbs. 3, 0,1-Massenprozent-SVHC-Grenze
  nach Art. 7 Abs. 6 Buchst. b, Konformitätsvermutung des EU-Umweltzeichens nach Art. 41 Abs. 4),
  beidseitige Zeit- und Fristkanten (Art. 4 Abs. 4: 18 Monate Mindestfrist vs. Ausnahmen;
  Art. 4 Abs. 7: frühestes Inkrafttreten `19. 7. 2025`; Art. 18 Abs. 6: Zement-Zeitfenster
  `31. 12. 2028` bis `1. 1. 2030`).
* **Art. 9–15, Anhang III:** Digitaler Produktpass (Datenträger, eindeutige Kennungen,
  DSGVO-Einwilligungsschranke Art. 10 Abs. 1 Buchst. e, 5-Arbeitstage-Bereitstellungsfrist
  Art. 10 Abs. 3 Buchst. b, Sicherungskopie bei unabhängigem Drittdienstleister Art. 10 Abs. 4,
  Insolvenzfestigkeit Art. 11 Buchst. e), DPP-Register (Stichtag `19. 7. 2026`, keine
  Konformitätsvermutung nach Art. 13 Abs. 5 Satz 2), Webportal (Art. 14) und
  EU-Single-Window-Zollkontrolle (`EU CSW-CERTEX`, Art. 15 Abs. 1–3). Explizite Lesarten für die
  Fehlverweise in Anhang III Buchst. g (`Art. 27 Abs. 7` statt `Art. 27 Abs. 6`) und Buchst. k
  (`Art. 15` statt `Art. 16` VO (EU) 2023/988).
* **Art. 16–17, Art. 21, Anhang VI:** Etiketten, Nachbildungsverbot (Art. 17) und
  Selbstregulierungsmaßnahmen (≥ 2 Wirtschaftsteilnehmer, ≥ 80 % Marktanteil, 3-Monats-Korrektur-
  und Überarbeitungsfristen).

Nicht modelliert:
* Einzelne produktspezifische delegierte Rechtsakte nach Art. 4 sowie Durchführungsrechtsakte zum
  DPP-Register (z. B. DVO (EU) 2026/1778) und zur Etikettengestaltung (Art. 16 Abs. 5).
* Verfahrensdetails des Ökodesign-Forums (Art. 19), der Sachverständigengruppe (Art. 20), der
  KMU-Förderprogramme (Art. 22) und der technischen Anhang-II-Berechnungsmethodik.
-/

namespace EuLawLean.ESPR

open EuLawLean

/-! ## Rechtsakt-Definitionen und zentrale Stichtage -/

/-- Verordnung (EU) 2024/1781 (ESPR), konsolidierte Fassung vom 28. 6. 2024 inkl. C1–C3. -/
def esprVO : Rechtsakt where
  celex := "02024R1781-20240628"
  kurz := "ESPR"
  titel := "Verordnung (EU) 2024/1781 zur Schaffung eines Rahmens für die Festlegung von \
    Ökodesign-Anforderungen für nachhaltige Produkte"
  fassung := "Konsolidierte Fassung vom 28. 6. 2024 (inkl. Berichtigungen C1 2024/90493, \
    C2 2025/90356 und C3 2025/90963)"

/-- Verordnung (EU) 2024/1781 (ESPR), Amtsblatt-Erstfassung (für Erwägungsgründe). -/
def esprVO_erstfassung : Rechtsakt where
  celex := "32024R1781"
  kurz := "ESPR (Erstfassung)"
  titel := "Verordnung (EU) 2024/1781 (ABl. L, 2024/1781, 28. 6. 2024)"
  fassung := "Amtsblatt-Erstfassung vom 28. 6. 2024 (Präambel / Erwägungsgründe)"

/-- Kalenderdatum im kompakten Format `YYYYMMDD` (z. B. `20240718` = 18. Juli 2024). -/
abbrev DatumZahl := Nat

/-- Art. 80: Inkrafttreten am zwanzigsten Tag nach Veröffentlichung am 28. Juni 2024:
    **18. Juli 2024**. -/
def stichtagInkrafttreten : DatumZahl := 20240718

/-- Art. 18 Abs. 5: Frist für den Erlass des ersten Arbeitsplans: **19. April 2025**. -/
def stichtagErsterArbeitsplan : DatumZahl := 20250419

/-- Art. 4 Abs. 7: Frühestes Inkrafttreten des ersten delegierten Rechtsakts: **19. Juli 2025**. -/
def stichtagFruehesterDelegierterRechtsakt : DatumZahl := 20250719

/-- Art. 13 Abs. 1: Frist zur Erstellung des digitalen Produktpassregisters: **19. Juli 2026**. -/
def stichtagDppRegister : DatumZahl := 20260719

/-- Art. 18 Abs. 6: Frühester Zeitpunkt für delegierten Zement-Rechtsakt: **31. Dezember 2028**. -/
def stichtagZementFruehestens : DatumZahl := 20281231

/-- Art. 18 Abs. 6: Spätester Zeitpunkt für delegierten Zement-Rechtsakt: **1. Januar 2030**. -/
def stichtagZementSpaetestens : DatumZahl := 20300101

/-- Art. 4 Abs. 4: Regel-Mindestabstand zwischen Inkrafttreten und Geltungsbeginn eines
    delegierten Rechtsakts in Monaten (`18`). -/
def mindestGeltungsfristMonateArt4Abs4 : Nat := 18

/-- Art. 7 Abs. 6 Buchst. b: Konzentrationsschwelle für besorgniserregende Stoffe nach Art. 2
    Nr. 27 Buchst. a (REACH Art. 57) in ppm (`1000 ppm = 0,1 Massenprozent`). -/
def svhcSchwellePpmArt7Abs6b : Nat := 1000

/-- Art. 10 Abs. 3 Buchst. b: Höchstfrist zur kostenlosen Bereitstellung der digitalen Kopie des
    Datenträgers bzw. Weblinks an Händler und Online-Marktplätze in Arbeitstagen (`5`). -/
def fristDppKopieArbeitstageArt10Abs3 : Nat := 5

/-- Art. 21 Abs. 3 Buchst. a: Mindestzahl unterbreitender Wirtschaftsteilnehmer für eine
    Selbstregulierungsmaßnahme (`2`). -/
def mindestUnterzeichnerArt21Abs3 : Nat := 2

/-- Art. 21 Abs. 3 Buchst. b: Mindestmarktanteil der Unterzeichner einer Selbstregulierungsmaßnahme
    in Prozent (`80 %`). -/
def mindestMarktanteilProzentArt21Abs3 : Nat := 80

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

/-- Ehrliche Konvertierung `Option Bool → Ergebnis` (`none` → `.offen`). -/
def optionBoolZuErgebnis : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Konvertierung `Bool → Ergebnis`. -/
def boolZuErgebnis (b : Bool) : Ergebnis :=
  if b then .ja else .nein

/-! ## Wörtliche Zitate (`02024R1781-20240628`, Erwägungsgründe `32024R1781`) -/

def art1_1 : Zitat := zitat "02024R1781-20240628" "Art. 1 Abs. 1"
  "Mit dieser Verordnung wird ein Rahmen für die Festlegung von Ökodesign-Anforderungen \
  geschaffen, die Produkte erfüllen müssen, um in Verkehr gebracht oder in Betrieb genommen zu \
  werden, um so die ökologische Nachhaltigkeit von Produkten zu verbessern, damit nachhaltige \
  Produkte zur Norm werden, der CO2-Fußabdruck und ihr Umweltfußabdruck über ihren gesamten \
  Lebenszyklus hinweg verringert wird und der freie Verkehr nachhaltiger Produkte im Binnenmarkt \
  sichergestellt ist."

def art1_2 : Zitat := zitat "02024R1781-20240628" "Art. 1 Abs. 2"
  "Diese Verordnung gilt für alle physischen Waren, die in Verkehr gebracht oder in Betrieb \
  genommen werden, einschließlich Bauteile und Zwischenprodukte. Sie gilt jedoch nicht für"

def art1_2_h : Zitat := zitat "02024R1781-20240628" "Art. 1 Abs. 2 Buchst. h"
  "Fahrzeuge im Sinne des Artikels 2 Absatz 1 der Verordnung (EU) Nr. 167/2013, des Artikels 2 \
  Absatz 1 der Verordnung (EU) Nr. 168/2013 und des Artikels 2 Absatz 1 der Verordnung (EU) \
  2018/858 in Bezug auf diejenigen Produktaspekte, für die in sektorspezifischen Rechtsakten der \
  Union, die für diese Fahrzeuge gelten, Anforderungen festgelegt sind."

def art2_1_bis_3 : Zitat := zitat "02024R1781-20240628" "Art. 2 Nr. 1–3"
  "1. „Produkt“ alle physischen Waren, die in Verkehr gebracht oder in Betrieb genommen werden; \
  2. „Bauteil“ ein Produkt, das zum Einbau in ein anderes Produkt bestimmt ist; \
  3. „Zwischenprodukt“ ein Produkt, das einer weiteren Handhabung oder Verarbeitung wie z. B. \
  Mischung, Beschichtung oder Zusammensetzung bedarf, um es für Endnutzer geeignet zu machen;"

def art2_28_bis_30 : Zitat := zitat "02024R1781-20240628" "Art. 2 Nr. 28–30"
  "28. „digitaler Produktpass“ einen produktspezifischen Datensatz, der die in dem gemäß \
  Artikel 4 erlassenen anwendbaren delegierten Rechtsakt genannten Informationen enthält und der \
  gemäß Kapitel III elektronisch über einen Datenträger zugänglich ist; \
  29. „Datenträger“ einen Strichcode, ein zweidimensionales Symbol oder ein anderes automatisches \
  Datenerfassungsmedium, das von einem Gerät gelesen werden kann; \
  30. „eindeutige Produktkennung“ eine eindeutige Zeichenfolge zur Identifizierung eines Produkts, \
  die auch einen Weblink zum digitalen Produktpass ermöglicht;"

def art3_1 : Zitat := zitat "02024R1781-20240628" "Art. 3 Abs. 1"
  "Produkte dürfen nur in Verkehr gebracht oder in Betrieb genommen werden, wenn sie die für diese \
  Produkte geltenden Ökodesign-Anforderungen erfüllen, die in den gemäß Artikel 4 erlassenen \
  delegierten Rechtsakten festgelegt sind."

def art3_3_unbeschadet : Zitat := zitat "02024R1781-20240628" "Art. 3 Abs. 3"
  "Unbeschadet des Absatzes 2 dieses Artikels werden die Mitgliedstaaten nicht daran gehindert, \
  Mindestanforderungen an die Gesamtenergieeffizienz gemäß Artikel 5 der Richtlinie (EU) \
  2024/1275 und Systemanforderungen gemäß Artikel 13 der genannten Richtlinie festzulegen."

def art3_5 : Zitat := zitat "02024R1781-20240628" "Art. 3 Abs. 5"
  "Die Mitgliedstaaten lassen es zu, dass bei Messen, Ausstellungen und ähnlichen Veranstaltungen \
  Produkte ausgestellt werden, die den in gemäß Artikel 4 erlassenen delegierten Rechtsakten \
  festgelegten Anforderungen nicht entsprechen, sofern ein sichtbares Schild deutlich darauf \
  hinweist, dass es sich um Produkte handelt, die mit den in diesen delegierten Rechtsakten \
  festgelegten Anforderungen nicht konform sind, und die erst verkauft werden dürfen, wenn ihre \
  Konformität hergestellt wurde."

def art4_2_3 : Zitat := zitat "02024R1781-20240628" "Art. 4 Abs. 2–3"
  "Die in Absatz 1 genannte Befugnis schließt die Möglichkeit ein, festzulegen, dass für bestimmte \
  in Anhang I genannte Produktparameter keine Leistungsanforderungen oder keine \
  Informationsanforderungen bzw. weder Leistungs- noch Informationsanforderungen festzulegen \
  sind, wenn sich eine Anforderung in Bezug auf diese spezifischen Produktparameter negativ auf \
  die für die betroffene Produktgruppe in Erwägung gezogenen Ökodesign-Anforderungen auswirken \
  würde. (3) Die in Absatz 1 genannte Befugnis schließt nicht die Möglichkeit ein, einen \
  delegierten Rechtsakt zu erlassen, in dem festgelegt wird, dass für eine Produktgruppe keine \
  Ökodesign-Anforderungen erforderlich sind."

def art4_4 : Zitat := zitat "02024R1781-20240628" "Art. 4 Abs. 4"
  "Der Geltungsbeginn eines delegierten Rechtsakts muss mindestens 18 Monate nach seinem \
  Inkrafttreten liegen; davon abweichend kann in hinreichend begründeten Ausnahmefällen für den \
  gesamten Rechtsakt oder für bestimmte spezifische Anforderungen oder in Fällen einer teilweisen \
  Aufhebung oder Änderung delegierter Rechtsakte ein früherer Geltungsbeginn festgelegt werden."

def art4_7 : Zitat := zitat "02024R1781-20240628" "Art. 4 Abs. 7"
  "Der erste nach diesem Artikel erlassene delegierte Rechtsakt tritt nicht vor dem 19. Juli 2025 \
  in Kraft."

def art5_5 : Zitat := zitat "02024R1781-20240628" "Art. 5 Abs. 5"
  "Produkte, die einzig der Verteidigung oder der nationalen Sicherheit dienen, werden von den \
  Produktgruppen ausgeschlossen."

def art6_3 : Zitat := zitat "02024R1781-20240628" "Art. 6 Abs. 3"
  "Leistungsanforderungen auf der Grundlage des in Anhang I Buchstabe f genannten Produktparameters \
  dürfen das Vorhandensein von Stoffen in Produkten nicht aus Gründen beschränken, die in erster \
  Linie mit der Stoffsicherheit zusammenhängen."

def art7_2_horizont : Zitat := zitat "02024R1781-20240628" "Art. 7 Abs. 2"
  "Enthält ein delegierter Rechtsakt horizontale Ökodesign-Anforderungen, so findet Buchstabe a \
  keine Anwendung."

def art7_6_b : Zitat := zitat "02024R1781-20240628" "Art. 7 Abs. 6 Buchst. b"
  "Besorgniserregende Stoffe im Sinne des Artikels 2 Nummer 27 Buchstabe a dürfen nicht ausgenommen \
  werden, wenn sie in Produkten, ihren betreffenden Bauteilen oder Ersatzteilen in einer \
  Konzentration von mehr als 0,1 Massenprozent enthalten sind; und"

def art9_1 : Zitat := zitat "02024R1781-20240628" "Art. 9 Abs. 1"
  "Die Informationsanforderungen sehen vor, dass Produkte nur dann in Verkehr gebracht oder in \
  Betrieb genommen werden dürfen, wenn ein digitaler Produktpass verfügbar ist, der im Einklang \
  mit den gemäß Artikel 4 sowie Artikel 10 und Artikel 11 erlassenen anwendbaren delegierten \
  Rechtsakten steht. Die Daten im digitalen Produktpass müssen richtig, vollständig und auf dem \
  neuesten Stand sein."

def art10_1_e : Zitat := zitat "02024R1781-20240628" "Art. 10 Abs. 1 Buchst. e"
  "Personenbezogene Daten, die sich auf die Kunden beziehen, dürfen nicht ohne deren ausdrückliche \
  Einwilligung im Einklang mit Artikel 6 der Verordnung (EU) 2016/679 im digitalen Produktpass \
  gespeichert werden;"

def art10_3_b : Zitat := zitat "02024R1781-20240628" "Art. 10 Abs. 3 Buchst. b"
  "stellt die in Buchstabe a genannte digitale Kopie oder den Link zu einer Website unverzüglich, \
  in jedem Fall aber innerhalb von fünf Arbeitstagen nach Erhalt der entsprechenden Aufforderung \
  kostenlos zur Verfügung."

def art10_4 : Zitat := zitat "02024R1781-20240628" "Art. 10 Abs. 4"
  "Der Wirtschaftsteilnehmer stellt beim Inverkehrbringen des Produkts eine Sicherungskopie des \
  digitalen Produktpasses über einen unabhängigen Digitalproduktpass-Drittdienstleister zur \
  Verfügung."

def art11_e : Zitat := zitat "02024R1781-20240628" "Art. 11 Buchst. e"
  "Der digitale Produktpass bleibt während des Zeitraums, der in den gemäß Artikel 4 erlassenen \
  delegierten Rechtsakten festgelegt wurde, verfügbar, auch nach einer Insolvenz, einer \
  Liquidation oder der Einstellung der Tätigkeit des Wirtschaftsteilnehmers in der Union, der für \
  die Ausstellung des digitalen Produktpasses verantwortlich ist."

def art13_1_und_5 : Zitat := zitat "02024R1781-20240628" "Art. 13 Abs. 1"
  "Bis zum 19. Juli 2026 erstellt die Kommission ein digitales Register (im Folgenden „Register“), \
  in dem auf sichere Weise mindestens die eindeutigen Produktkennungen gespeichert werden."

def art13_5_keinNachweis : Zitat := zitat "02024R1781-20240628" "Art. 13 Abs. 5"
  "Diese Mitteilung des Registers gilt nicht als Nachweis der Einhaltung dieser Verordnung oder \
  anderem Unionsrecht."

def art14_webportal : Zitat := zitat "02024R1781-20240628" "Art. 14"
  "Die Kommission erstellt und pflegt ein öffentlich zugängliches Webportal, das es den \
  Interessenträgern ermöglicht, die in digitalen Produktpässen enthaltenen Daten zu suchen und zu \
  vergleichen."

def art15_2_und_3 : Zitat := zitat "02024R1781-20240628" "Art. 15 Abs. 2"
  "Die Zollbehörden dürfen ein Produkt nur dann in den zollrechtlich freien Verkehr überführen, \
  wenn sie mindestens überprüft haben, ob die in Artikel 13 Absatz 5 genannte eindeutige \
  Registrierungskennung und der ihnen mitgeteilte oder ihnen zur Verfügung gestellte Warencode \
  den im Register gespeicherten Daten entsprechen."

def art15_2_uabs2_certex_geltung : Zitat := zitat "02024R1781-20240628" "Art. 15 Abs. 2"
  "Die in Unterabsatz 1 des vorliegenden Absatzes genannte Überprüfung erfolgt elektronisch und \
  automatisch über die in Absatz 3 genannte Verknüpfung. Sie gilt ab dem Zeitpunkt, ab dem diese \
  Verknüpfung einsatzbereit ist."

def art15_2_keinNachweis : Zitat := zitat "02024R1781-20240628" "Art. 15 Abs. 2"
  "Die Überlassung zum zollrechtlich freien Verkehr gilt nicht als Nachweis für die Einhaltung \
  dieser Verordnung oder anderem Unionsrecht."

def art15_3_certex : Zitat := zitat "02024R1781-20240628" "Art. 15 Abs. 3"
  "Die Kommission verknüpft das Register mit dem Single-Window-System der EU für den Austausch von \
  Bescheinigungen im Zollbereich (EU CSW-CERTEX), wodurch der automatisierte Informationsaustausch \
  mit den nationalen Zollsystemen über die Single-Window-Umgebung der EU für den Zoll gemäß der \
  Verordnung (EU) 2022/2399 ermöglicht wird."

def art17_nachbildung : Zitat := zitat "02024R1781-20240628" "Art. 17"
  "Produkte, die Etiketten tragen oder mit Etiketten versehen sind, die geeignet sind, die Kunden \
  oder potenzielle Kunden durch Nachahmung der Etiketten gemäß Artikel 16 irrezuführen oder zu \
  verwirren, oder Produkte, denen andere Informationen beigefügt sind, die geeignet sind, die \
  Kunden oder potenzielle Kunden in Bezug auf die Etiketten gemäß dem genannten Artikel \
  irrezuführen oder zu verwirren, dürfen nicht in Verkehr gebracht oder in Betrieb genommen \
  werden."

def art18_6_zement : Zitat := zitat "02024R1781-20240628" "Art. 18 Abs. 6"
  "legt die Kommission nicht vor dem 31. Dezember 2028 und spätestens bis zum 1. Januar 2030 in \
  einem gemäß Artikel 4 erlassenen delegierten Rechtsakt Ökodesign-Anforderungen für Zement fest."

def art21_3_a_b : Zitat := zitat "02024R1781-20240628" "Art. 21 Abs. 3 Buchst. a–b"
  "a) die Selbstregulierungsmaßnahme wurde von mindestens zwei Wirtschaftsteilnehmern unterbreitet; \
  b) der mengenmäßige Marktanteil der Unterzeichner der Selbstregulierungsmaßnahme in Bezug auf \
  die unter diese Maßnahme fallenden Produkte beträgt mindestens 80 % der in Verkehr gebrachten \
  oder in Betrieb genommenen Einheiten;"

def art41_4_umweltzeichen : Zitat := zitat "02024R1781-20240628" "Art. 41 Abs. 4"
  "Bei Produkten, die unter einen gemäß Artikel 4 erlassenen delegierten Rechtsakt fallen und für \
  die das EU-Umweltzeichen gemäß der Verordnung (EG) Nr. 66/2010 vergeben wurde, wird davon \
  ausgegangen, dass sie die Ökodesign-Anforderungen des delegierten Rechtsakts erfüllen, soweit \
  diese Anforderungen von den Kriterien für das EU-Umweltzeichen gemäß Artikel 8 der genannten \
  Verordnung abgedeckt sind."

def art27_6_a_auffang : Zitat := zitat "02024R1781-20240628" "Art. 27 Abs. 6"
  "Bei Produkten, die unter einen gemäß Artikel 4 erlassenen delegierten Rechtsakt fallen, müssen \
  die Hersteller ihren Namen, ihren eingetragenen Handelsnamen oder ihre eingetragene \
  Handelsmarke, ihre Postanschrift und die elektronischen Kommunikationsmittel, über die sie \
  erreicht werden können, folgendermaßen angeben: a) im etwaigen öffentlichen Teil des digitalen \
  Produktpasses und"

def anhangIII_g_fehlverweis : Zitat := zitat "02024R1781-20240628" "Anhang III Buchst. g"
  "Informationen über den Hersteller, wie seine eindeutige Kennung des Wirtschaftsteilnehmers und \
  die in Artikel 27 Absatz 7 genannten Informationen;"

def anhangIII_k_fehlverweis : Zitat := zitat "02024R1781-20240628" "Anhang III Buchst. k"
  "Name, Kontaktdaten und eindeutige Kennung des in der Union ansässigen Wirtschaftsteilnehmers, \
  der für die Durchführung der Aufgaben gemäß Artikel 4 der Verordnung (EU) 2019/1020 oder \
  Artikel 15 der Verordnung (EU) 2023/988 oder für ähnliche Aufgaben gemäß anderen für das Produkt \
  geltendem Unionsrecht verantwortlich ist;"

def erwg25_verpackung : Zitat := zitat "32024R1781" "ErwG 25"
  "Die Anforderungen an das Inverkehrbringen von Verpackungen als Endprodukt sind zwar Gegenstand \
  der Richtlinie 94/62/EG des Europäischen Parlaments und des Rates (29), aber diese Verordnung \
  könnte die Richtlinie durch Produktanforderungen ergänzen, deren Schwerpunkt auf der Verpackung \
  spezifischer Produkte bei ihrem Inverkehrbringen liegt."

/-! ## 1. Sachlicher & zeitlicher Anwendungsbereich, Ausnahmen und freier Warenverkehr (Art. 1–3, Art. 5 Abs. 5) -/

/-- Waren- bzw. Ausschlusskategorie nach Art. 1 Abs. 2 und Art. 5 Abs. 5 ESPR. -/
inductive WarenkategorieArt1 where
  /-- Reguläre physische Ware (Art. 1 Abs. 2 Satz 1, Art. 2 Nr. 1). -/
  | physischeWare
  /-- Bauteil zum Einbau in ein anderes Produkt (Art. 1 Abs. 2 Satz 1, Art. 2 Nr. 2). -/
  | bauteil
  /-- Zwischenprodukt zur weiteren Verarbeitung (Art. 1 Abs. 2 Satz 1, Art. 2 Nr. 3). -/
  | zwischenprodukt
  /-- Keine physische Ware (z. B. reine Dienstleistung oder immaterielles Gut). -/
  | nichtPhysischeWare
  /-- Art. 1 Abs. 2 Buchst. a: Lebensmittel i. S. d. Art. 2 VO (EG) Nr. 178/2002. -/
  | lebensmittel
  /-- Art. 1 Abs. 2 Buchst. b: Futtermittel i. S. d. Art. 3 Nr. 4 VO (EG) Nr. 178/2002. -/
  | futtermittel
  /-- Art. 1 Abs. 2 Buchst. c: Arzneimittel i. S. d. Art. 1 Nr. 2 RL 2001/83/EG. -/
  | arzneimittel
  /-- Art. 1 Abs. 2 Buchst. d: Tierarzneimittel i. S. d. Art. 4 Nr. 1 VO (EU) 2019/6. -/
  | tierarzneimittel
  /-- Art. 1 Abs. 2 Buchst. e: Lebende Pflanzen, Tiere und Mikroorganismen. -/
  | lebendePflanzenTiereMikroorganismen
  /-- Art. 1 Abs. 2 Buchst. f: Erzeugnisse menschlichen Ursprungs. -/
  | erzeugnisMenschlichenUrsprungs
  /-- Art. 1 Abs. 2 Buchst. g: Pflanzen- und Tiererzeugnisse unmittelbar für künftige Reproduktion. -/
  | reproduktionsErzeugnisPflanzenTiere
  /-- Art. 1 Abs. 2 Buchst. h: Typgenehmigungspflichtige Fahrzeuge nach VO (EU) Nr. 167/2013,
      VO (EU) Nr. 168/2013 oder VO (EU) 2018/858 (Teilausnahme nur für sektoral geregelte
      Produktaspekte!). -/
  | fahrzeugTypgenehmigt
  /-- Art. 5 Abs. 5: Produkte, die einzig der Verteidigung oder nationalen Sicherheit dienen. -/
  | verteidigungOderNationaleSicherheit
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des Anwendungsbereichs der ESPR nach Art. 1 Abs. 2, Art. 5 Abs. 5 und
    Art. 80. -/
structure GeltungsLageArt1 where
  stichtag : DatumZahl
  kategorie : WarenkategorieArt1
  /-- Wird das Produkt auf dem Unionsmarkt in Verkehr gebracht oder in Betrieb genommen? -/
  inVerkehrGebrachtOderInBetriebGenommen : Bool
  /-- Nur relevant bei `fahrzeugTypgenehmigt`: Sind für den konkreten Produktaspekt bereits
      Anforderungen in sektorspezifischen EU-Rechtsakten für diese Fahrzeuge festgelegt?
      `some true` = ausgeschlossen; `some false` = ESPR greift ergänzend; `none` = `.offen`. -/
  fahrzeugAspektSektoralGeregelt : Option Bool := none
deriving DecidableEq, Repr

/-- Art. 1 Abs. 2, Art. 5 Abs. 5 und Art. 80: Fällt das Produkt in den sachlichen und zeitlichen
    Anwendungsbereich der ESPR?
    Wichtig: Fahrzeuge nach Art. 1 Abs. 2 Buchst. h sind **nicht** pauschal ausgeschlossen,
    sondern nur hinsichtlich derjenigen Produktaspekte, für die sektorspezifisches EU-Fahrzeugrecht
    Anforderungen festlegt. -/
def esprAnwendbarArt1 (g : GeltungsLageArt1) : Ergebnis :=
  if g.stichtag < stichtagInkrafttreten then .nein
  else if !g.inVerkehrGebrachtOderInBetriebGenommen then .nein
  else
    match g.kategorie with
    | .physischeWare | .bauteil | .zwischenprodukt => .ja
    | .nichtPhysischeWare
    | .lebensmittel
    | .futtermittel
    | .arzneimittel
    | .tierarzneimittel
    | .lebendePflanzenTiereMikroorganismen
    | .erzeugnisMenschlichenUrsprungs
    | .reproduktionsErzeugnisPflanzenTiere
    | .verteidigungOderNationaleSicherheit => .nein
    | .fahrzeugTypgenehmigt =>
      match g.fahrzeugAspektSektoralGeregelt with
      | some true => .nein
      | some false => .ja
      | none => .offen

/-- Art. 3 Abs. 1 und Abs. 5: Darf ein Produkt, für das ein delegierter Rechtsakt nach Art. 4
    gilt, auf dem Unionsmarkt in Verkehr gebracht, in Betrieb genommen oder ausgestellt werden? -/
inductive MarktHandlungArt3 where
  /-- Reguläres Inverkehrbringen oder Inbetriebnehmen (Art. 3 Abs. 1). -/
  | inverkehrbringenOderInbetriebnahme
  /-- Ausstellung auf einer Messe, Ausstellung oder ähnlichen Veranstaltung (Art. 3 Abs. 5). -/
  | messeOderAusstellung (sichtbaresHinweisSchild : Bool)
deriving DecidableEq, Repr

/-- Art. 3 Abs. 1 und Abs. 5 i. V. m. Art. 17: Zulässigkeit der Markthandlung im Hinblick auf
    geltende Ökodesign-Anforderungen und das Nachbildungsverbot des Art. 17.
    * Art. 17 untersagt ausschließlich das **Inverkehrbringen oder die Inbetriebnahme** von
      Produkten mit irreführenden Etikettennachahmungen, nicht hingegen das Ausstellen auf Messen
      oder Ausstellungen nach Art. 3 Abs. 5.
    * Monotonie: Ein konformes Produkt (`some true`) ist bei jeder Markthandlung mindestens so
      zulässig wie ein nichtkonformes Produkt (`some false`); bei unbekannter Konformität ohne
      Hinweisschild auf einer Messe gilt ehrlich `.offen`. -/
def marktHandlungZulaessigArt3 (erfuelltDelegiertenRechtsakt : Option Bool)
    (irrefuehrendeEtikettenNachahmungArt17 : Bool) (handlung : MarktHandlungArt3) : Ergebnis :=
  match handlung with
  | .inverkehrbringenOderInbetriebnahme =>
    if irrefuehrendeEtikettenNachahmungArt17 then .nein
    else optionBoolZuErgebnis erfuelltDelegiertenRechtsakt
  | .messeOderAusstellung schild =>
    match erfuelltDelegiertenRechtsakt with
    | some true => .ja
    | some false => if schild then .ja else .nein
    | none => if schild then .ja else .offen

/-- Art. 3 Abs. 2–4: Art der nationalen Maßnahme eines Mitgliedstaats. -/
inductive NationaleMassnahmeArt3 where
  /-- Untersagung, Beschränkung oder Behinderung des Inverkehrbringens oder der Inbetriebnahme
      eines ESPR-konformen Produkts (Art. 3 Abs. 2 und Abs. 4). -/
  | beschraenkungInverkehrbringenOderInbetriebnahme
  /-- Festlegung von Mindestanforderungen an die Gesamtenergieeffizienz (Art. 5 RL (EU) 2024/1275)
      oder Systemanforderungen (Art. 13 RL (EU) 2024/1275) nach Art. 3 Abs. 3
      („Unbeschadet des Absatzes 2“). -/
  | gebaeudeOderSystemanforderungRL2024_1275
deriving DecidableEq, Repr

/-- Art. 3 Abs. 2–4: Zulässigkeit einer nationalen Maßnahme gegenüber einem ESPR-konformen Produkt.
    * `beschraenkungInverkehrbringenOderInbetriebnahme`: Bei einem vom delegierten Rechtsakt
      erfassten oder nach Art. 4 Abs. 2 ausdrücklich anforderungsfrei gestellten Anhang-I-Parameter
      stets unzulässig (`.nein`); andernfalls `.offen` (allgemeine AEUV-Schranken Art. 34–36).
    * `gebaeudeOderSystemanforderungRL2024_1275`: Nach Art. 3 Abs. 3 („Unbeschadet des Absatzes 2“)
      grundsätzlich zulässig (`.ja`), wenn kein durch Abs. 2 gesperrter Produktparameter betroffen
      ist. Berührt die Gebäude- oder Systemanforderung hingegen einen von Abs. 2 erfassten Parameter,
      darf sie Abs. 2 nicht unterlaufen: nur bei feststehender Nichtbeeinträchtigung des
      Inverkehrbringens/der Inbetriebnahme (`some false`) gilt `.ja`, bei Beeinträchtigung
      (`some true`) `.nein`, sonst ehrlich `.offen`. -/
def nationaleBeschraenkungZulaessigArt3 (massnahme : NationaleMassnahmeArt3)
    (parameterVonDelegiertemAktErfasstOderFreigestellt : Bool)
    (beeintraechtigtInverkehrbringenAbs2 : Option Bool := none) : Ergebnis :=
  match massnahme with
  | .beschraenkungInverkehrbringenOderInbetriebnahme =>
    if parameterVonDelegiertemAktErfasstOderFreigestellt then .nein else .offen
  | .gebaeudeOderSystemanforderungRL2024_1275 =>
    if !parameterVonDelegiertemAktErfasstOderFreigestellt then .ja
    else
      match beeintraechtigtInverkehrbringenAbs2 with
      | some true => .nein
      | some false => .ja
      | none => .offen

/-! ## 2. Ökodesign-Delegierte Rechtsakte, Produktaspekte, Parameter & Fristkanten (Art. 4–8, Art. 18, Art. 41 Abs. 4) -/

/-- Die 16 Produktaspekte nach Art. 5 Abs. 1 Buchst. a–p ESPR. -/
inductive ProduktaspektArt5 where
  | funktionsbestaendigkeit          -- Buchst. a
  | zuverlaessigkeit                 -- Buchst. b
  | wiederverwendbarkeit             -- Buchst. c
  | nachruestbarkeit                 -- Buchst. d
  | reparierbarkeit                  -- Buchst. e
  | wartungUndInstandsetzung         -- Buchst. f
  | besorgniserregendeStoffe         -- Buchst. g
  | energieverbrauchUndEffizienz     -- Buchst. h
  | wassernutzungUndEffizienz        -- Buchst. i
  | ressourcennutzungUndEffizienz    -- Buchst. j
  | rezyklatanteil                   -- Buchst. k
  | wiederaufarbeitung               -- Buchst. l
  | recyclingfaehigkeit              -- Buchst. m
  | materialverwertung               -- Buchst. n
  | umweltauswirkungenCo2Fussabdruck -- Buchst. o
  | voraussichtlicherAbfall          -- Buchst. p
deriving DecidableEq, Repr

/-- Zentrale Produktparameter aus Anhang I ESPR (Auswahl der Kernparameter Buchst. a–t). -/
inductive AnhangIParameter where
  | funktionsbestaendigkeitUndZuverlaessigkeit  -- (a)
  | reparaturUndWartung                         -- (b)
  | nachruestungWiederverwendungInstandsetzung  -- (c)
  | recyclingorientierteGestaltung              -- (d)
  | vermeidungAbtraeglicherTechnischerLoesungen -- (e)
  | besorgniserregendeStoffe                    -- (f)
  | energieWasserRessourcenVerbrauch            -- (g)
  | rezyklatanteilUndKritischeRohstoffe         -- (h)
  | verpackungsverhaeltnis                      -- (j)
  | umweltfussabdruck                           -- (m)
  | co2Fussabdruck                              -- (n)
  | materialfussabdruck                         -- (o)
  | mikroUndNanoplastik                         -- (p)
  | abfallmengenInklVerpackung                  -- (r)
deriving DecidableEq, Repr

/-- Art. 5 Abs. 9: Art der im delegierten Rechtsakt festgelegten Ökodesign-Anforderung. -/
inductive AnforderungsArtArt5 where
  | nurLeistungsanforderung
  | nurInformationsanforderung
  | leistungsUndInformationsanforderung
deriving DecidableEq, Repr

/-- Art. 4 Abs. 7: Darf der erste delegierte Rechtsakt nach Art. 4 an `inkrafttreten` in Kraft
    treten? (Frühestens am `19. 7. 2025`.) -/
def ersterDelegierterRechtsaktZulaessigArt4Abs7 (inkrafttreten : DatumZahl) : Bool :=
  inkrafttreten ≥ stichtagFruehesterDelegierterRechtsakt

/-- Art. 4 Abs. 4: Genügt der Abstand zwischen Inkrafttreten und Geltungsbeginn eines delegierten
    Rechtsakts (in vollen Monaten) der 18-Monats-Regel?
    * `≥ 18` Monate: stets `.ja`.
    * `< 18` Monate: zulässig bei teilweiser Aufhebung/Änderung (`true` → `.ja`) oder in
      hinreichend begründeten Ausnahmefällen (`some true` → `.ja`, `some false` → `.nein`,
      `none` → `.offen`). -/
def geltungsbeginnFristKonformArt4Abs4 (monateNachInkrafttreten : Nat)
    (hinreichendBegruendeterAusnahmefall : Option Bool)
    (teilweiseAufhebungOderAenderung : Bool) : Ergebnis :=
  if monateNachInkrafttreten ≥ mindestGeltungsfristMonateArt4Abs4 then .ja
  else if teilweiseAufhebungOderAenderung then .ja
  else optionBoolZuErgebnis hinreichendBegruendeterAusnahmefall

/-- Art. 4 Abs. 2 und Abs. 3: Zulässigkeit eines delegierten Rechtsakts, der Null-Anforderungen
    festlegt.
    * Für *einzelne* Produktparameter zulässig, wenn Anforderungen sich negativ auf andere
      Ökodesign-Anforderungen auswirken würden (Abs. 2).
    * Für eine *gesamte Produktgruppe* („keine Ökodesign-Anforderungen erforderlich“) stets
      unzulässig (Abs. 3). -/
def nullAnforderungZulaessigArt4 (fuerGesamteProduktgruppe : Bool)
    (negativeAuswirkungAufAndereAnforderungen : Option Bool) : Ergebnis :=
  if fuerGesamteProduktgruppe then .nein
  else optionBoolZuErgebnis negativeAuswirkungAufAndereAnforderungen

/-- Art. 7 Abs. 2 UAbs. 1 Buchst. a und UAbs. 3: Muss ein delegierter Rechtsakt mit
    Informationsanforderungen zwingend Anforderungen zu Digitalem Produktpass und
    besorgniserregenden Stoffen enthalten?
    Bei *horizontalen* Ökodesign-Anforderungen (Art. 5 Abs. 7) entfällt diese Pflicht ausdrücklich
    (Art. 7 Abs. 2 UAbs. 3). -/
def dppUndSvhcPflichtInInformationsanforderungArt7 (istHorizontalerRechtsakt : Bool) : Bool :=
  !istHorizontalerRechtsakt

/-- Art. 7 Abs. 6 Buchst. b Satz 2: Darf ein besorgniserregender Stoff i. S. d. Art. 2 Nr. 27
    Buchst. a (REACH-Art.-57-Kandidatenstoff) von der Rückverfolgungs-Informationspflicht
    ausgenommen werden?
    Bei einer Konzentration `> 0,1 Massenprozent` (`> 1000 ppm`) ist eine Ausnahme absolut
    unzulässig (`.nein`). Bei `≤ 1000 ppm` hängt sie an hinreichender Begründung (`Option Bool`). -/
def svhcAusnahmeZulaessigArt7Abs6b (istReachArt57Stoff : Bool) (konzentrationPpm : Nat)
    (hinreichendBegruendet : Option Bool) : Ergebnis :=
  if istReachArt57Stoff && konzentrationPpm > svhcSchwellePpmArt7Abs6b then .nein
  else optionBoolZuErgebnis hinreichendBegruendet

/-- Art. 6 Abs. 3: Darf eine Leistungsanforderung auf Grundlage von Anhang I Buchst. f Stoffe in
    erster Linie aus Gründen der Stoffsicherheit beschränken? (`true` → `.nein`). -/
def stoffLeistungsanforderungZulaessigArt6Abs3 (primaerAusStoffsicherheitsgruenden : Bool) : Bool :=
  !primaerAusStoffsicherheitsgruenden

/-- Art. 18 Abs. 6: Liegt der Erlasszeitpunkt eines delegierten Zement-Rechtsakts (sofern keine
    angemessenen BauPVO-Anforderungen bestehen) im gesetzlichen Zeitfenster
    `[31. 12. 2028, 1. 1. 2030]`? -/
def zementZeitfensterKonformArt18Abs6 (datum : DatumZahl)
    (angemesseneBauPVOAnforderungen : Bool) : Ergebnis :=
  if angemesseneBauPVOAnforderungen then .nein
  else if datum ≥ stichtagZementFruehestens && datum ≤ stichtagZementSpaetestens then .ja
  else .nein

/-- Art. 41 Abs. 4 (berichtigt durch C2 `32024R1781R(02)` auf Art. 8 VO (EG) Nr. 66/2010 statt
    Erstfassung Art. 16 Abs. 2): Begründet das EU-Umweltzeichen eine Konformitätsvermutung für
    die Ökodesign-Anforderungen des delegierten Rechtsakts? -/
def euUmweltzeichenKonformitaetsvermutungArt41Abs4 (euUmweltzeichenVergeben : Bool)
    (anforderungVonArt8KriterienAbgedeckt : Option Bool) : Ergebnis :=
  if !euUmweltzeichenVergeben then .nein
  else optionBoolZuErgebnis anforderungVonArt8KriterienAbgedeckt

/-! ## 3. Digitaler Produktpass, Register, Webportal & Zollkontrollen (Art. 9–15, Anhang III) -/

/-- Art. 9 Abs. 2 Buchst. d und Art. 10 Abs. 1 Buchst. f: Granularitätsebene des DPP. -/
inductive DppEbene where
  | modell
  | charge
  | artikel
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Grundanforderungen an einen Digitalen Produktpass nach
    Art. 9–11 ESPR. -/
structure DppKonformitaetsLage where
  datentraegerUndEindeutigeProduktkennung : Bool
  offeneInteroperableStandardsOhneAnbieterbindung : Bool
  datenRichtigVollstaendigAktuell : Option Bool
  /-- Art. 10 Abs. 1 Buchst. e: Werden personenbezogene Kundendaten im DPP gespeichert? -/
  enthaeltPersonenbezogeneKundendaten : Bool
  /-- Art. 10 Abs. 1 Buchst. e: Liegt ggf. eine ausdrückliche Einwilligung nach Art. 6 DSGVO vor? -/
  ausdruecklicheDsgvoEinwilligung : Option Bool
  /-- Art. 10 Abs. 4: Sicherungskopie bei unabhängigem DPP-Drittdienstleister bereitgestellt? -/
  sicherungskopieBeiUnabhaengigemDrittdienstleister : Bool
  /-- Art. 9 Abs. 2 Buchst. i & Art. 11 Buchst. e: Verfügbarkeit mindestens für die
      voraussichtliche Lebensdauer auch nach Insolvenz/Liquidation sichergestellt? -/
  verfuegbarkeitMindestensLebensdauerInsolvenzfest : Option Bool
deriving DecidableEq, Repr

/-- Art. 9 Abs. 1, Art. 10 Abs. 1 & 4, Art. 11 Buchst. e: Erfüllt der Digitale Produktpass die
    zwingenden gesetzlichen Grundanforderungen? -/
def dppGrundkonform (d : DppKonformitaetsLage) : Ergebnis :=
  if !d.datentraegerUndEindeutigeProduktkennung ||
     !d.offeneInteroperableStandardsOhneAnbieterbindung ||
     !d.sicherungskopieBeiUnabhaengigemDrittdienstleister then
    .nein
  else
    let dsgvoOk : Ergebnis :=
      if !d.enthaeltPersonenbezogeneKundendaten then .ja
      else optionBoolZuErgebnis d.ausdruecklicheDsgvoEinwilligung
    ergebnisUnd dsgvoOk
      (ergebnisUnd (optionBoolZuErgebnis d.datenRichtigVollstaendigAktuell)
        (optionBoolZuErgebnis d.verfuegbarkeitMindestensLebensdauerInsolvenzfest))

/-- Art. 10 Abs. 3 Buchst. b: Einhaltung der Bereitstellungsfrist für die kostenlose digitale
    Kopie des Datenträgers oder den Weblink an Händler/Online-Marktplätze („unverzüglich, in
    jedem Fall aber innerhalb von fünf Arbeitstagen“). -/
def dppKopieFristKonformArt10Abs3 (arbeitstage : Nat) (kostenlos : Bool)
    (unverzueglich : Option Bool) : Ergebnis :=
  if !kostenlos || arbeitstage > fristDppKopieArbeitstageArt10Abs3 then .nein
  else optionBoolZuErgebnis unverzueglich

/-- Art. 13 Abs. 5 Satz 2 & Art. 15 Abs. 2 UAbs. 3: Weder die Erteilung der eindeutigen
    Registrierungskennung durch das DPP-Register noch die zollrechtliche Überlassung zum freien
    Verkehr begründen einen Nachweis für die Einhaltung der ESPR. -/
def registerOderZollFreigabeIstKonformitaetsnachweis : Bool := false

/-- Art. 15 Abs. 1–3: Darf die Zollbehörde ein unter einen Art.-4-delegierten Rechtsakt fallendes
    Produkt in den zollrechtlich freien Verkehr überführen?
    * Nach Art. 15 Abs. 2 UAbs. 2 Satz 2 gilt die automatisierte Überlassungssperre des Art. 15
      Abs. 2 UAbs. 1 erst ab dem Zeitpunkt, ab dem die Verknüpfung des Registers mit
      **EU CSW-CERTEX** (Abs. 3; Frist 4 Jahre ab Inkrafttreten des DVO nach Art. 13 Abs. 5, also
      über DVO (EU) 2026/1778 vom 6. 8. 2026 bis spätestens **6. 8. 2030**) einsatzbereit ist.
    * Solange Register **oder** EU CSW-CERTEX noch nicht einsatzbereit sind, greift die Sperre des
      Art. 15 Abs. 2 UAbs. 1 noch nicht (`.offen` im Hinblick auf allgemeine Zoll- und
      Marktüberwachungskontrollen nach VO 952/2013 & VO 2019/1020 gemäß Art. 15 Abs. 5 — niemals
      `.nein` aus Art. 15 Abs. 2!).
    * Ab Einsatzbereitschaft von Register und EU CSW-CERTEX ist eine Überlassung nur bei
      Übermittlung und Übereinstimmung von eindeutiger Registrierungskennung und Warencode zulässig. -/
def zollUeberlassungZulaessigArt15 (registerEinsatzbereit : Bool) (cswCertexEinsatzbereit : Bool)
    (registrierungskennungUebermittelt : Bool)
    (kennungUndWarencodeStimmenUeberein : Option Bool) : Ergebnis :=
  if !registerEinsatzbereit || !cswCertexEinsatzbereit then .offen
  else if !registrierungskennungUebermittelt then .nein
  else optionBoolZuErgebnis kennungUndWarencodeStimmenUeberein

/-- Auslegungslesart zu den beiden redaktionellen Fehlverweisen in **Anhang III ESPR**
    (identisch in DE, EN und FR, von C1–C3 unberichtigt):
    * **Anhang III Buchst. g** nennt für Herstellerangaben im DPP „die in Artikel 27 Absatz 7
      genannten Informationen“ (Art. 27 Abs. 7 = *digitale Gebrauchsanleitung*;
      Hersteller-Kontaktdaten stehen in **Art. 27 Abs. 6**, parallel zu Buchst. j → Art. 29 Abs. 3).
    * **Anhang III Buchst. k** nennt den EU-verantwortlichen Wirtschaftsteilnehmer nach „Artikel 15
      der Verordnung (EU) 2023/988“ (Art. 15 GPSR = *Behördenkooperation*; die verantwortliche
      Person in der Union nach Art. 4 VO 2019/1020 steht in **Art. 16 GPSR**!). -/
inductive AnhangIIIVerweisLesart where
  /-- Strenger Wortlaut: verweist wörtlich auf Art. 27 Abs. 7 ESPR bzw. Art. 15 GPSR. -/
  | strengerWortlaut
  /-- Teleologische Korrektur: liest Art. 27 Abs. 6 ESPR (Herstellerkontakt) bzw. Art. 16 GPSR
      (verantwortliche Person in der Union). -/
  | teleologischeKorrektur
deriving DecidableEq, Repr

/-- Materieller Regelungsgegenstand, der über Anhang III Buchst. g bzw. Buchst. k im Digitalen
    Produktpass abgebildet werden soll. -/
inductive AnhangIIIPflichtInhalt where
  /-- Herstellerkontaktdaten (Name, Handelsmarke, Postanschrift, elektronische Erreichbarkeit:
      geregelt in Art. 27 Abs. 6 ESPR). -/
  | herstellerKontaktdatenArt27Abs6
  /-- Digitale Gebrauchsanleitung (geregelt in Art. 27 Abs. 7 ESPR). -/
  | digitaleGebrauchsanleitungArt27Abs7
  /-- In der Union ansässige verantwortliche Person (geregelt in Art. 16 GPSR / Art. 4 VO 2019/1020). -/
  | verantwortlichePersonInUnionArt16GPSR
  /-- Zusammenarbeit der Wirtschaftsakteure mit Marktüberwachungsbehörden (geregelt in Art. 15 GPSR). -/
  | behoerdenkooperationArt15GPSR
deriving DecidableEq, Repr

/-- Erfasst der konkrete Anhang-III-Verweis (Buchst. g bzw. Buchst. k) den jeweiligen materiellen
    Inhalt — unter optionaler Berücksichtigung der gesetzlichen Auffangnormen
    (`Art. 27 Abs. 6 Buchst. a` für Herstellerangaben im öffentlichen DPP-Teil bzw.
    „oder für ähnliche Aufgaben gemäß anderen für das Produkt geltendem Unionsrecht“ in
    Anhang III Buchst. k)? -/
def anhangIIIPflichtErfasst (lesart : AnhangIIIVerweisLesart) (mitAuffangnorm : Bool) :
    AnhangIIIPflichtInhalt → Bool
  | .herstellerKontaktdatenArt27Abs6 =>
    mitAuffangnorm || lesart == .teleologischeKorrektur
  | .digitaleGebrauchsanleitungArt27Abs7 =>
    lesart == .strengerWortlaut
  | .verantwortlichePersonInUnionArt16GPSR =>
    mitAuffangnorm || lesart == .teleologischeKorrektur
  | .behoerdenkooperationArt15GPSR =>
    lesart == .strengerWortlaut

/-- Welchen Artikel der GPSR (VO (EU) 2023/988) referenziert Anhang III Buchst. k ESPR je nach
    Auslegungslesart? -/
def anhangIII_k_gpsrArtikel : AnhangIIIVerweisLesart → Nat
  | .strengerWortlaut => 15
  | .teleologischeKorrektur => 16

/-- Welchen Absatz des Art. 27 ESPR referenziert Anhang III Buchst. g ESPR je nach
    Auslegungslesart? -/
def anhangIII_g_art27Absatz : AnhangIIIVerweisLesart → Nat
  | .strengerWortlaut => 7
  | .teleologischeKorrektur => 6

/-! ## 4. Selbstregulierungsmaßnahmen (Art. 21 & Anhang VI) -/

/-- Sachverhalt zur Anerkennungsfähigkeit einer Selbstregulierungsmaßnahme nach Art. 21 Abs. 1–3
    und Anhang VI ESPR. -/
structure SelbstregulierungsLageArt21 where
  /-- Fällt das Produkt bereits unter einen delegierten Rechtsakt nach Art. 4 oder den
      Arbeitsplan (Art. 21 Abs. 1)? (`true` schließt Selbstregulierung aus!) -/
  bereitsInDelegiertemAktOderArbeitsplan : Bool
  /-- Anzahl der unterbreitenden Wirtschaftsteilnehmer (Art. 21 Abs. 3 Buchst. a: ≥ 2). -/
  anzahlWirtschaftsteilnehmer : Nat
  /-- Mengenmäßiger Marktanteil der Unterzeichner in vollen Prozent (Art. 21 Abs. 3 Buchst. b:
      ≥ 80 %). -/
  marktanteilProzent : Nat
  /-- Art. 21 Abs. 3 Buchst. c: Schneller oder kostengünstiger als delegierter Rechtsakt? -/
  schnellerOderKostenguenstiger : Option Bool
  /-- Art. 21 Abs. 3 Buchst. d: Alle Anhang-VI-Kriterien (Offenheit, unabhängiger Prüfer,
      quantifizierte Ziele, Beteiligung Zivilgesellschaft, Kostenwirksamkeit) erfüllt? -/
  anhangVIKriterienErfuellt : Option Bool
  /-- Art. 21 Abs. 3 Buchst. e: Vereinbar mit Unionsrecht (insb. Art. 101 AEUV) und
      internationalen Handelsverpflichtungen? -/
  unionsUndHandelsrechtsKonform : Option Bool
deriving DecidableEq, Repr

/-- Art. 21 Abs. 1 und Abs. 3: Erfüllt die Selbstregulierungsmaßnahme die Kriterien für die
    Aufnahme in die Kommissionsliste (Durchführungsrechtsakt nach Art. 21 Abs. 3 UAbs. 2)? -/
def selbstregulierungAnerkennungsfaehigArt21 (s : SelbstregulierungsLageArt21) : Ergebnis :=
  if s.bereitsInDelegiertemAktOderArbeitsplan then .nein
  else if s.anzahlWirtschaftsteilnehmer < mindestUnterzeichnerArt21Abs3 then .nein
  else if s.marktanteilProzent < mindestMarktanteilProzentArt21Abs3 then .nein
  else
    ergebnisUnd (optionBoolZuErgebnis s.schnellerOderKostenguenstiger)
      (ergebnisUnd (optionBoolZuErgebnis s.anhangVIKriterienErfuellt)
        (optionBoolZuErgebnis s.unionsUndHandelsrechtsKonform))

/-- Art. 21 Abs. 2 Buchst. e und Abs. 4: Einhaltung der 3-Monats-Frist (Streichung säumiger
    Unterzeichner bzw. Vorlage einer überarbeiteten Fassung auf Kommissionsaufforderung). -/
def selbstregulierungDreiMonatsFristKonform (monate : Nat) : Bool :=
  monate ≤ 3

/-! ## Beidseitige Grenzwert-, Stichtags- und Strukturtheoreme -/

/-- Stichtags-Cliff Art. 80: Am 17. 7. 2024 gilt die ESPR noch nicht. -/
theorem inkrafttreten_cliff_davor :
    esprAnwendbarArt1
      { stichtag := 20240717
        kategorie := .physischeWare
        inVerkehrGebrachtOderInBetriebGenommen := true } = .nein := rfl

/-- Stichtags-Cliff Art. 80: Ab dem 18. 7. 2024 gilt die ESPR für physische Waren. -/
theorem inkrafttreten_cliff_ab :
    esprAnwendbarArt1
      { stichtag := 20240718
        kategorie := .physischeWare
        inVerkehrGebrachtOderInBetriebGenommen := true } = .ja := rfl

/-- Art. 1 Abs. 2 Satz 1: Auch Bauteile und Zwischenprodukte fallen in den Anwendungsbereich. -/
theorem bauteile_und_zwischenprodukte_erfasst :
    esprAnwendbarArt1
      { stichtag := 20260101, kategorie := .bauteil,
        inVerkehrGebrachtOderInBetriebGenommen := true } = .ja ∧
    esprAnwendbarArt1
      { stichtag := 20260101, kategorie := .zwischenprodukt,
        inVerkehrGebrachtOderInBetriebGenommen := true } = .ja := by
  decide

/-- Art. 1 Abs. 2 Buchst. h: Fahrzeuge sind nur sektoral-aspektbezogen ausgenommen — ein nicht
    sektoral geregelter Produktaspekt bleibt von der ESPR erfasst, bei Unklarheit `.offen`. -/
theorem fahrzeug_teilausnahme_aspektbezogen :
    esprAnwendbarArt1
      { stichtag := 20260101, kategorie := .fahrzeugTypgenehmigt,
        inVerkehrGebrachtOderInBetriebGenommen := true,
        fahrzeugAspektSektoralGeregelt := some true } = .nein ∧
    esprAnwendbarArt1
      { stichtag := 20260101, kategorie := .fahrzeugTypgenehmigt,
        inVerkehrGebrachtOderInBetriebGenommen := true,
        fahrzeugAspektSektoralGeregelt := some false } = .ja ∧
    esprAnwendbarArt1
      { stichtag := 20260101, kategorie := .fahrzeugTypgenehmigt,
        inVerkehrGebrachtOderInBetriebGenommen := true,
        fahrzeugAspektSektoralGeregelt := none } = .offen := by
  decide

/-- Art. 5 Abs. 5: Reine Verteidigungs- und nationale Sicherheitsprodukte sind ausgeschlossen. -/
theorem verteidigung_ausgeschlossen (stichtag : DatumZahl) (inVerkehr : Bool) :
    esprAnwendbarArt1
      { stichtag := stichtag, kategorie := .verteidigungOderNationaleSicherheit,
        inVerkehrGebrachtOderInBetriebGenommen := inVerkehr } = .nein := by
  unfold esprAnwendbarArt1
  split <;> try rfl
  split <;> rfl

/-- Art. 3 Abs. 5 & Art. 17:
    1. Auf Messen dürfen nichtkonforme Produkte nur mit sichtbarem Hinweisschild ausgestellt werden.
    2. Art. 17 sperrt ausschließlich das Inverkehrbringen/die Inbetriebnahme, nicht die
       Messeausstellung.
    3. **Monotonie:** Ein konformes Produkt (`some true`) ist für jede Etikettenlage und jede
       Markthandlung zulässig, sobald das nichtkonforme Produkt (`some false`) zulässig ist. -/
theorem messe_ausnahme_und_monotonie_art3 :
    marktHandlungZulaessigArt3 (some false) false (.messeOderAusstellung true) = .ja ∧
    marktHandlungZulaessigArt3 (some false) false (.messeOderAusstellung false) = .nein ∧
    marktHandlungZulaessigArt3 (some true) true (.messeOderAusstellung true) = .ja ∧
    marktHandlungZulaessigArt3 (some true) true .inverkehrbringenOderInbetriebnahme = .nein ∧
    marktHandlungZulaessigArt3 none false (.messeOderAusstellung false) = .offen := by
  decide

/-- Allgemeine Monotonie des Art. 3 Abs. 1, 5 & Art. 17: Ist eine Markthandlung für ein
    nichtkonformes Produkt zulässig (`.ja`), so ist sie erst recht für ein konformes Produkt
    zulässig (`.ja`). -/
theorem marktHandlung_monoton_art3 (nachahmung : Bool) (h : MarktHandlungArt3) :
    marktHandlungZulaessigArt3 (some false) nachahmung h = .ja →
    marktHandlungZulaessigArt3 (some true) nachahmung h = .ja := by
  cases h with
  | inverkehrbringenOderInbetriebnahme =>
    cases nachahmung <;> decide
  | messeOderAusstellung schild =>
    cases nachahmung <;> cases schild <;> decide

/-- Art. 3 Abs. 2–4: „Unbeschadet des Absatzes 2“ — Gebäude- und Systemanforderungen nach
    RL (EU) 2024/1275 überschreiben nicht blind die Sperrwirkung des Art. 3 Abs. 2 für
    harmonisierte Produktparameter. -/
theorem art3_3_unbeschadet_abs2 :
    nationaleBeschraenkungZulaessigArt3 .beschraenkungInverkehrbringenOderInbetriebnahme true = .nein ∧
    nationaleBeschraenkungZulaessigArt3 .gebaeudeOderSystemanforderungRL2024_1275 false = .ja ∧
    nationaleBeschraenkungZulaessigArt3 .gebaeudeOderSystemanforderungRL2024_1275 true none = .offen ∧
    nationaleBeschraenkungZulaessigArt3 .gebaeudeOderSystemanforderungRL2024_1275 true (some true) = .nein ∧
    nationaleBeschraenkungZulaessigArt3 .gebaeudeOderSystemanforderungRL2024_1275 true (some false) = .ja := by
  decide

/-- Art. 4 Abs. 7: Beidseitiger Stichtags-Cliff für den ersten delegierten Rechtsakt
    (`18. 7. 2025` unzulässig vs. `19. 7. 2025` zulässig). -/
theorem erster_delegierter_rechtsakt_cliff :
    ersterDelegierterRechtsaktZulaessigArt4Abs7 20250718 = false ∧
    ersterDelegierterRechtsaktZulaessigArt4Abs7 20250719 = true := by
  decide

/-- Art. 4 Abs. 4: Beidseitiger Frist-Cliff für den Regel-Geltungsbeginn eines delegierten
    Rechtsakts (`17` Monate ohne Ausnahme unzulässig vs. `18` Monate stets zulässig). -/
theorem geltungsbeginn_18_monate_cliff :
    geltungsbeginnFristKonformArt4Abs4 17 (some false) false = .nein ∧
    geltungsbeginnFristKonformArt4Abs4 18 (some false) false = .ja ∧
    geltungsbeginnFristKonformArt4Abs4 12 (some true) false = .ja ∧
    geltungsbeginnFristKonformArt4Abs4 6 (some false) true = .ja ∧
    geltungsbeginnFristKonformArt4Abs4 12 none false = .offen := by
  decide

/-- Art. 4 Abs. 2 vs. Abs. 3: Für eine gesamte Produktgruppe ist eine Null-Anforderung stets
    unzulässig. -/
theorem null_anforderung_gesamtgruppe_verboten (neg : Option Bool) :
    nullAnforderungZulaessigArt4 true neg = .nein := rfl

/-- Art. 7 Abs. 6 Buchst. b: Beidseitiger Schwellen-Cliff an exakt `0,1 Massenprozent`
    (`1000 ppm` vs. `1001 ppm`) für REACH-Art.-57-Stoffe. -/
theorem svhc_01_prozent_cliff :
    svhcAusnahmeZulaessigArt7Abs6b true 1000 (some true) = .ja ∧
    svhcAusnahmeZulaessigArt7Abs6b true 1001 (some true) = .nein := by
  decide

/-- Art. 18 Abs. 6: Beidseitiges Zeitfenster für Zement (`30. 12. 2028` zu früh,
    `31. 12. 2028` und `1. 1. 2030` zulässig, `2. 1. 2030` zu spät). -/
theorem zement_zeitfenster_beidseitig :
    zementZeitfensterKonformArt18Abs6 20281230 false = .nein ∧
    zementZeitfensterKonformArt18Abs6 20281231 false = .ja ∧
    zementZeitfensterKonformArt18Abs6 20300101 false = .ja ∧
    zementZeitfensterKonformArt18Abs6 20300102 false = .nein := by
  decide

/-- Art. 10 Abs. 1 Buchst. e: Ohne ausdrückliche DSGVO-Einwilligung ist die Speicherung
    personenbezogener Kundendaten im DPP unzulässig. -/
theorem dpp_dsgvo_einwilligung_erforderlich :
    dppGrundkonform
      { datentraegerUndEindeutigeProduktkennung := true
        offeneInteroperableStandardsOhneAnbieterbindung := true
        datenRichtigVollstaendigAktuell := some true
        enthaeltPersonenbezogeneKundendaten := true
        ausdruecklicheDsgvoEinwilligung := some false
        sicherungskopieBeiUnabhaengigemDrittdienstleister := true
        verfuegbarkeitMindestensLebensdauerInsolvenzfest := some true } = .nein := rfl

/-- Art. 10 Abs. 3 Buchst. b: Beidseitiger 5-Arbeitstage-Cliff für die kostenlose DPP-Kopie. -/
theorem dpp_kopie_5_arbeitstage_cliff :
    dppKopieFristKonformArt10Abs3 5 true (some true) = .ja ∧
    dppKopieFristKonformArt10Abs3 6 true (some true) = .nein ∧
    dppKopieFristKonformArt10Abs3 3 false (some true) = .nein := by
  decide

/-- Art. 15 Abs. 2: Bei einsatzbereitem Register und EU CSW-CERTEX sperrt eine fehlende
    Übermittlung oder fehlende Übereinstimmung von Registrierungskennung und Warencode die
    Zollüberlassung; vor Einsatzbereitschaft von EU CSW-CERTEX (Frist über DVO (EU) 2026/1778 bis
    max. 6. 8. 2030) greift die Sperre des Art. 15 Abs. 2 UAbs. 1 hingegen noch nicht (`.offen`). -/
theorem zoll_csw_certex_sperre_beidseitig :
    zollUeberlassungZulaessigArt15 true true true (some true) = .ja ∧
    zollUeberlassungZulaessigArt15 true true true (some false) = .nein ∧
    zollUeberlassungZulaessigArt15 true true false (some true) = .nein ∧
    zollUeberlassungZulaessigArt15 true false false none = .offen := by
  decide

/-- Art. 15 Abs. 2 UAbs. 2 Satz 2: Solange die Verknüpfung mit EU CSW-CERTEX noch nicht
    einsatzbereit ist, liefert Art. 15 Abs. 2 unabhängig von der Kennungsübermittlung niemals
    `.nein`, sondern `.offen`. -/
theorem zoll_csw_certex_erst_ab_einsatzbereitschaft (regBereit regUebermittelt : Bool)
    (uebereinstimmung : Option Bool) :
    zollUeberlassungZulaessigArt15 regBereit false regUebermittelt uebereinstimmung = .offen := by
  cases regBereit <;> rfl

/-- Anhang III Buchst. g und k: Isoliert ohne Auffangnorm weichen wörtliche und teleologische
    Lesart für Herstellerkontaktdaten (Art. 27 Abs. 6 vs. 7) und EU-verantwortliche Person
    (Art. 16 vs. 15 GPSR) auseinander; mit den gesetzlichen Auffangnormen (Art. 27 Abs. 6 Buchst. a
    ESPR bzw. „oder für ähnliche Aufgaben“ in Anhang III Buchst. k) werden beide Inhalte jedoch
    unabhängig von der Verweislesart erfasst (`W1`). -/
theorem anhangIII_fehlverweise_und_auffangnormen :
    anhangIIIPflichtErfasst .strengerWortlaut false .herstellerKontaktdatenArt27Abs6 = false ∧
    anhangIIIPflichtErfasst .teleologischeKorrektur false .herstellerKontaktdatenArt27Abs6 = true ∧
    anhangIIIPflichtErfasst .strengerWortlaut true .herstellerKontaktdatenArt27Abs6 = true ∧
    anhangIIIPflichtErfasst .strengerWortlaut false .verantwortlichePersonInUnionArt16GPSR = false ∧
    anhangIIIPflichtErfasst .teleologischeKorrektur false .verantwortlichePersonInUnionArt16GPSR = true ∧
    anhangIIIPflichtErfasst .strengerWortlaut true .verantwortlichePersonInUnionArt16GPSR = true := by
  decide

/-- Art. 21 Abs. 3 Buchst. a–b: Beidseitige Schwellen-Cliffs für Selbstregulierungsmaßnahmen
    (`1` vs. `2` Wirtschaftsteilnehmer und `79 %` vs. `80 %` Marktanteil). -/
theorem selbstregulierung_schwellen_cliffs :
    selbstregulierungAnerkennungsfaehigArt21
      { bereitsInDelegiertemAktOderArbeitsplan := false
        anzahlWirtschaftsteilnehmer := 1
        marktanteilProzent := 80
        schnellerOderKostenguenstiger := some true
        anhangVIKriterienErfuellt := some true
        unionsUndHandelsrechtsKonform := some true } = .nein ∧
    selbstregulierungAnerkennungsfaehigArt21
      { bereitsInDelegiertemAktOderArbeitsplan := false
        anzahlWirtschaftsteilnehmer := 2
        marktanteilProzent := 79
        schnellerOderKostenguenstiger := some true
        anhangVIKriterienErfuellt := some true
        unionsUndHandelsrechtsKonform := some true } = .nein ∧
    selbstregulierungAnerkennungsfaehigArt21
      { bereitsInDelegiertemAktOderArbeitsplan := false
        anzahlWirtschaftsteilnehmer := 2
        marktanteilProzent := 80
        schnellerOderKostenguenstiger := some true
        anhangVIKriterienErfuellt := some true
        unionsUndHandelsrechtsKonform := some true } = .ja := by
  decide

end EuLawLean.ESPR
