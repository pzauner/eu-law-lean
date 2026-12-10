import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# AI Act: Anwendungsbereich, Geltungsbeginn und verbotene Praktiken (Art. 2, Art. 5, Art. 113 VO (EU) 2024/1689)

Rechtsakt: Verordnung (EU) 2024/1689 über künstliche Intelligenz (KI-VO / AI Act),
konsolidierte Fassung vom 27. 7. 2026 (geändert durch Verordnung (EU) 2026/1744, ABl. L 1744
vom 24. 7. 2026; CELEX `02024R1689-20260727`).

Modelliert:
* **Art. 113**: Gestaffelter Geltungsbeginn in der konsolidierten Fassung vom 27. 7. 2026:
  2. Februar 2025 (Kapitel I und II ohne Art. 5 Abs. 1 UAbs. 1 Buchst. ba, bb und Abs. 1a, 1b),
  2. August 2025 (Kapitel III Abschnitt 4, Kapitel V, VII, XII ohne Art. 101 sowie Art. 78),
  27. Juli 2026 (Art. 102 bis 110), 2. August 2026 (allgemeiner Geltungsbeginn, insb. Art. 49,
  Art. 50 und Art. 101), 2. Dezember 2026 (Art. 5 Buchst. ba, bb und Abs. 1a, 1b),
  2. Dezember 2027 (Hochrisiko-KI nach Art. 6 Abs. 2 und Anhang III), 2. August 2028
  (Hochrisiko-KI nach Art. 6 Abs. 1 und Anhang I).
* **Art. 2 Abs. 1, Abs. 3 UAbs. 2, Abs. 4, 6, 8, 10 und 12**: Territorialer und persönlicher
  Anwendungsbereich (Anbieter, Betreiber, Drittlands-Ausgabenverwendung in der Union,
  Einführer/Händler, Produkthersteller, Bevollmächtigte, betroffene Personen), differenziert
  nach Regelungsgegenstand (`kiSystem` vs. `gpaiModell`), sowie Ausschlüsse:
  Militär/Verteidigung/nationale Sicherheit (Abs. 3 UAbs. 2, nur für KI-Systeme);
  Drittlands-Strafverfolgung mit Grundrechtsgarantien (Abs. 4, nur für KI-Systeme);
  alleinige wissenschaftliche Forschung und Entwicklung (Abs. 6, für KI-Systeme und KI-Modelle);
  vor-marktliche Forschung/Tests außer Tests unter Realbedingungen (Abs. 8, für KI-Systeme und
  KI-Modelle); ausschließlich persönliche, nicht berufliche Betreiber-Nutzung (Abs. 10, nur für
  Pflichten von Betreibern von KI-Systemen); freie und quelloffene Lizenzen mit Rückausnahme für
  Hochrisiko-KI, Art. 5 und Art. 50 (Abs. 12, nur für KI-Systeme — Open-Source-GPAI-Modelle
  bleiben im Anwendungsbereich und unterliegen den Sonderregeln der Art. 53 Abs. 2, Art. 54 Abs. 6).
* **Art. 5 Abs. 1 Buchst. a, b, ba, bb, c, d, e, f, g, h sowie Abs. 1a, 1b, 2 bis 5**:
  Alle verbotenen KI-Praktiken einschließlich der durch VO (EU) 2026/1744 eingefügten Verbote
  nicht einvernehmlicher intimer Inhalte (Buchst. ba) und CSAM-Materialien (Buchst. bb) samt
  deren Eingrenzungen in Abs. 1a und 1b, der Bereichsausnahmen (z. B. medizinische oder
  Sicherheitsgründe bei Buchst. f; Unterstützung menschlicher Bewertung auf objektiven Tatsachen
  bei Buchst. d; Kennzeichnung oder Filterung rechtmäßig erworbener biometrischer Datensätze
  sowie Kategorisierung biometrischer Daten im Bereich der Strafverfolgung bei Buchst. g) und
  der engen Ausnahmen zur biometrischen Echtzeit-Fernidentifizierung in öffentlich zugänglichen
  Räumen zu Strafverfolgungszwecken (Buchst. h mit 4-Jahres-Strafmaßgrenze, Abs. 2 UAbs. 1
  Identitätsbestätigung der speziell betroffenen Person, Abs. 2 UAbs. 2 mit übergangsrechtlicher
  Offenheit vor Geltungsbeginn von Art. 49 am 2. 8. 2026 und Art. 27 am 2. 12. 2027, Abs. 3
  einschließlich unverzüglicher 24-Stunden-Eilantragsfrist, Abs. 5 nationale Ermächtigung sowie
  eigenständiges Prädikat für nachgelagerte Mitteilungs- und Verfahrenspflichten nach Abs. 4
  und Abs. 3 UAbs. 2 Satz 3).

Nicht modelliert:
* Übergangsbestimmungen für Groß-IT-Systeme in Anhang X (Art. 111 Abs. 1) und für bereits in
  Verkehr gebrachte Hochrisiko-KI-Systeme (Art. 111 Abs. 2); die Übergangsregeln des Art. 111
  Abs. 3 (GPAI) und Abs. 4 (Art. 50 Abs. 2) sind in `HochrisikoUndGPAI` bzw.
  `TransparenzUndSanktionen` modelliert.
* Art. 2 Abs. 2 und Abs. 13 (Teilgeltung bzw. künftige delegierte Rechtsakte zur Begrenzung
  von Pflichten für Anhang-I-Produkte), Art. 2 Abs. 3 UAbs. 1 (allgemeine Unionsrechts- und
  nationale Sicherheitszuständigkeit) und Art. 2 Abs. 3 UAbs. 3 (nicht in der Union in Verkehr
  gebrachte/in Betrieb genommene KI-Systeme, deren Ausgaben in der Union ausschließlich für
  militärische Zwecke, Verteidigungszwecke oder Zwecke der nationalen Sicherheit verwendet
  werden), sowie Art. 2 Abs. 5, 7, 9, 11 (Verhältnis zu DSA, DSGVO, Verbraucherschutz und
  Arbeitsrecht).
* Die einzelnen Abwägungsgesichtspunkte des Art. 5 Abs. 2 UAbs. 1 Buchst. a und b (Art der
  Situation, Folgen für Rechte und Freiheiten aller betroffenen Personen) werden nicht getrennt
  aufgeschlüsselt, sondern in den Wertungsparameter `unbedingtErforderlichUndVerhaeltnismaessig`
  aufgenommen; ebenso nicht modelliert sind detaillierte nationale Ermächtigungs-, Verfahrens-
  und Berichtspflichten (Art. 5 Abs. 5 bis 7) sowie die Subsumtion von Straftaten unter
  Anhang II oder RL 2011/93/EU (diese werden als Eingabeparameter übergeben).
* Tatbestandliche Wertungen unbestimmter Rechtsbegriffe („wesentlich“, „erheblicher Schaden“,
  „ungerechtfertigt oder unverhältnismäßig“, „unbedingt erforderlich“, „unverzüglich“,
  „zumutbare und angemessene technische Sicherheitsmaßnahmen“); diese werden als `Ergebnis`
  übergeben und führen bei `.offen` zu einem offenen Gesamtergebnis.
-/

namespace EuLawLean.AIAct

open EuLawLean

/-- Verordnung (EU) 2024/1689 über künstliche Intelligenz (konsolidierte Fassung vom 27. 7. 2026). -/
def aiActVO : Rechtsakt where
  celex := "02024R1689-20260727"
  kurz := "KI-VO (AI Act)"
  titel := "Verordnung (EU) 2024/1689 (Verordnung über künstliche Intelligenz)"
  fassung := "konsolidierte Fassung vom 27. 7. 2026 (geändert durch VO (EU) 2026/1744)"

/-- Kalenderstichtag im Format JJJJMMTT für Stichtagsvergleiche innerhalb des AI-Act-Pakets. -/
abbrev DatumZahl := Nat

/-- Dreiwertige Konjunktion für kumulative Tatbestandsmerkmale. -/
def ergebnisUnd (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .nein, _ | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion für alternative Tatbestandsmerkmale. -/
def ergebnisOder (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .ja, _ | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation. -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Umwandlung eines eindeutigen Wahrheitswerts in `Ergebnis`. -/
def vonBool (b : Bool) : Ergebnis :=
  if b then .ja else .nein

/-! ## Wörtliche Zitate (Art. 2, Art. 5, Art. 113) -/

def art2_1_a : Zitat := zitat "02024R1689-20260727" "Art. 2 Abs. 1 Buchst. a"
  "Anbieter, die in der Union KI-Systeme in Verkehr bringen oder in Betrieb nehmen oder KI-Modelle \
  mit allgemeinem Verwendungszweck in Verkehr bringen, unabhängig davon, ob diese Anbieter in der \
  Union oder in einem Drittland niedergelassen sind;"

def art2_1_b : Zitat := zitat "02024R1689-20260727" "Art. 2 Abs. 1 Buchst. b"
  "Betreiber von KI-Systemen, die ihren Sitz in der Union haben oder in der Union befinden;"

def art2_1_c : Zitat := zitat "02024R1689-20260727" "Art. 2 Abs. 1 Buchst. c"
  "Anbieter und Betreiber von KI-Systemen, die ihren Sitz in einem Drittland haben oder sich in \
  einem Drittland befinden, wenn die vom KI-System hervorgebrachte Ausgabe in der Union verwendet \
  wird;"

def art2_1_d : Zitat := zitat "02024R1689-20260727" "Art. 2 Abs. 1 Buchst. d"
  "Einführer und Händler von KI-Systemen;"

def art2_1_e : Zitat := zitat "02024R1689-20260727" "Art. 2 Abs. 1 Buchst. e"
  "Produkthersteller, die KI-Systeme zusammen mit ihrem Produkt unter ihrem eigenen Namen oder ihrer \
  Handelsmarke in Verkehr bringen oder in Betrieb nehmen;"

def art2_1_f : Zitat := zitat "02024R1689-20260727" "Art. 2 Abs. 1 Buchst. f"
  "Bevollmächtigte von Anbietern, die nicht in der Union niedergelassen sind;"

def art2_1_g : Zitat := zitat "02024R1689-20260727" "Art. 2 Abs. 1 Buchst. g"
  "betroffene Personen, die sich in der Union befinden."

def art2_3 : Zitat := zitat "02024R1689-20260727" "Art. 2 Abs. 3 UAbs. 2"
  "Diese Verordnung gilt nicht für KI-Systeme, wenn und soweit sie ausschließlich für militärische \
  Zwecke, Verteidigungszwecke oder Zwecke der nationalen Sicherheit in Verkehr gebracht, in \
  Betrieb genommen oder, mit oder ohne Änderungen, verwendet werden, unabhängig von der Art der \
  Einrichtung, die diese Tätigkeiten ausübt."

def art2_4 : Zitat := zitat "02024R1689-20260727" "Art. 2 Abs. 4"
  "Diese Verordnung gilt weder für Behörden in Drittländern noch für internationale Organisationen, \
  die gemäß Absatz 1 in den Anwendungsbereich dieser Verordnung fallen, soweit diese Behörden oder \
  Organisationen KI-Systeme im Rahmen der internationalen Zusammenarbeit oder internationaler \
  Übereinkünfte im Bereich der Strafverfolgung und justiziellen Zusammenarbeit mit der Union oder \
  mit einem oder mehreren Mitgliedstaaten verwenden und sofern ein solches Drittland oder eine \
  solche internationale Organisation angemessene Garantien hinsichtlich des Schutz der \
  Privatsphäre, der Grundrechte und der Grundfreiheiten von Personen bietet."

def art2_6 : Zitat := zitat "02024R1689-20260727" "Art. 2 Abs. 6"
  "Diese Verordnung gilt nicht für KI-Systeme oder KI-Modelle, einschließlich ihrer Ausgabe, die \
  eigens für den alleinigen Zweck der wissenschaftlichen Forschung und Entwicklung entwickelt und \
  in Betrieb genommen werden."

def art2_8 : Zitat := zitat "02024R1689-20260727" "Art. 2 Abs. 8"
  "Diese Verordnung gilt nicht für Forschungs-, Test- und Entwicklungstätigkeiten zu KI-Systemen \
  oder KI-Modellen, bevor diese in Verkehr gebracht oder in Betrieb genommen werden. Solche \
  Tätigkeiten werden im Einklang mit dem geltenden Unionsrecht durchgeführt. Tests unter \
  Realbedingungen fallen nicht unter diesen Ausschluss."

def art2_10 : Zitat := zitat "02024R1689-20260727" "Art. 2 Abs. 10"
  "Diese Verordnung gilt nicht für die Pflichten von Betreibern, die natürliche Personen sind und \
  KI-Systeme im Rahmen einer ausschließlich persönlichen und nicht beruflichen Tätigkeit verwenden."

def art2_12 : Zitat := zitat "02024R1689-20260727" "Art. 2 Abs. 12"
  "Diese Verordnung gilt nicht für KI-Systeme, die unter freien und quelloffenen Lizenzen \
  bereitgestellt werden, es sei denn, sie werden als Hochrisiko-KI-Systeme oder als ein KI-System, \
  das unter Artikel 5 oder 50 fällt, in Verkehr gebracht oder in Betrieb genommen."

def art113_allgemein : Zitat := zitat "02024R1689-20260727" "Art. 113 Abs. 2"
  "Sie gilt ab dem 2. August 2026."

def art113_a : Zitat := zitat "02024R1689-20260727" "Art. 113 Abs. 3 Buchst. a"
  "Die Kapitel I und II gelten ab dem 2. Februar 2025, mit Ausnahme von Artikel 5 Absatz 1 \
  Unterabsatz 1 Buchstaben ba und bb und Artikel 5 Absätze 1a und 1b, die ab dem 2. Dezember 2026 \
  gelten;"

def art113_b : Zitat := zitat "02024R1689-20260727" "Art. 113 Abs. 3 Buchst. b"
  "Kapitel III Abschnitt 4, Kapitel V, Kapitel VII und Kapitel XII sowie Artikel 78 gelten ab dem \
  2. August 2025, mit Ausnahme des Artikels 101;"

def art113_c_einleitung : Zitat := zitat "02024R1689-20260727" "Art. 113 Abs. 3 Buchst. c"
  "Kapitel III Abschnitte 1, 2 und 3, mit Ausnahme von Artikel 6 Absatz 5, gelten ab dem:"

def art113_c_i : Zitat := zitat "02024R1689-20260727" "Art. 113 Abs. 3 Buchst. c Ziff. i"
  "2. Dezember 2027 in Bezug auf KI-Systeme, die gemäß Artikel 6 Absatz 2 und Anhang III als \
  hochriskant eingestuft sind, und"

def art113_c_ii : Zitat := zitat "02024R1689-20260727" "Art. 113 Abs. 3 Buchst. c Ziff. ii"
  "2. August 2028 in Bezug auf KI-Systeme, die gemäß Artikel 6 Absatz 1 und Anhang I als \
  hochriskant eingestuft sind;"

def art113_d : Zitat := zitat "02024R1689-20260727" "Art. 113 Abs. 3 Buchst. d"
  "Die Artikel 102 bis 110 gelten ab dem 27. Juli 2026."

def art5_1_a : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1 Buchst. a"
  "das Inverkehrbringen, die Inbetriebnahme oder die Verwendung eines KI-Systems, das Techniken \
  der unterschwelligen Beeinflussung außerhalb des Bewusstseins einer Person oder absichtlich \
  manipulative oder täuschende Techniken mit dem Ziel oder der Wirkung einsetzt, das Verhalten \
  einer Person oder einer Gruppe von Personen wesentlich zu verändern, indem ihre Fähigkeit, eine \
  fundierte Entscheidung zu treffen, deutlich beeinträchtigt wird, wodurch sie veranlasst wird, \
  eine Entscheidung zu treffen, die sie andernfalls nicht getroffen hätte, und zwar in einer Weise, \
  die dieser Person, einer anderen Person oder einer Gruppe von Personen erheblichen Schaden \
  zufügt oder mit hinreichender Wahrscheinlichkeit zufügen wird."

def art5_1_b : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1 Buchst. b"
  "das Inverkehrbringen, die Inbetriebnahme oder die Verwendung eines KI-Systems, das eine \
  Vulnerabilität oder Schutzbedürftigkeit einer natürlichen Person oder einer bestimmten Gruppe \
  von Personen aufgrund ihres Alters, einer Behinderung oder einer bestimmten sozialen oder \
  wirtschaftlichen Situation mit dem Ziel oder der Wirkung ausnutzt, das Verhalten dieser Person \
  oder einer dieser Gruppe angehörenden Person in einer Weise wesentlich zu verändern, die dieser \
  Person oder einer anderen Person erheblichen Schaden zufügt oder mit hinreichender \
  Wahrscheinlichkeit zufügen wird;"

def art5_1_ba : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1 Buchst. ba"
  "das Inverkehrbringen, die Inbetriebnahme oder die Verwendung eines KI-Systems, das realistische \
  Bild-, Video-, Ton- oder ähnliche Inhalte erzeugt oder manipuliert, in denen intime Körperteile \
  einer bestimmbaren natürlichen Person dargestellt werden oder eine an eindeutig sexuellen \
  Handlungen beteiligte bestimmbare Person dargestellt wird, ohne dass die betreffende Person eine \
  aus freien Stücken erfolgende, spezifische, aufgeklärte, eindeutige und ausdrückliche Zustimmung \
  zu dieser Erzeugung oder Manipulation erteilt hat;"

def art5_1_bb : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1 Buchst. bb"
  "das Inverkehrbringen, die Inbetriebnahme oder die Verwendung eines KI-Systems, das Material \
  oder Darbietungen im Sinne von Artikel 2 Buchstaben c und e der Richtlinie 2011/93/EU erzeugt \
  oder manipuliert, es sei denn, nach nationalem Recht gilt das „unrechtmäßige“ Verhalten als \
  gerechtfertigt;"

def art5_1a_a : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1a Buchst. a"
  "Das Inverkehrbringen oder die Inbetriebnahme eines KI-Systems, das Material oder Darbietungen \
  im Sinne von Absatz 1 Unterabsatz 1 Buchstaben ba oder bb generiert oder manipuliert, ist nur \
  verboten, wenn"

def art5_1a_a_i : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1a Buchst. a Ziff. i"
  "die Erzeugung oder Manipulation die Zweckbestimmung des KI-Systems sind oder"

def art5_1a_a_ii : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1a Buchst. a Ziff. ii"
  "aufgrund der Gestaltung, des Trainings, der Architektur, der Fähigkeiten oder der nutzerseitigen \
  Funktionen des Systems diese Erzeugung oder Manipulation ein nach vernünftigem Ermessen \
  absehbares und reproduzierbares Ergebnis ist, ohne dass erhebliche technische Änderungen \
  erforderlich sind, und das System nicht über zumutbare und angemessene technische \
  Sicherheitsmaßnahmen und andere Schutzvorkehrungen verfügt, um diese Erzeugung oder Manipulation \
  unter Berücksichtigung einer nach vernünftigem Ermessen absehbaren missbräuchlichen Nutzung \
  zuverlässig zu verhindern und eine beobachtete oder gemeldete missbräuchliche Nutzung zu \
  korrigieren."

def art5_1a_b : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1a Buchst. b"
  "Die Verwendung eines KI-Systems, mit dem Material oder Darbietungen im Sinne von Absatz 1 \
  Unterabsatz 1 Buchstaben ba und bb erzeugt oder manipuliert werden, ist nur verboten, wenn der \
  Betreiber das System zum Zwecke der Erzeugung oder der Manipulation solchen Materials oder \
  solcher Darbietungen verwendet."

def art5_1b : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1b"
  "Für die Zwecke von Absatz 1 Unterabsatz 1 Buchstabe ba gilt ein KI-System, mit dem das Material \
  in einer Weise manipuliert wird, die die Sichtbarkeit der dargestellten intimen Körperteile \
  weder erhöht noch die Art der dargestellten eindeutig sexuellen Handlungen verändert, nicht als \
  manipulativ."

def art5_1_c : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1 Buchst. c"
  "das Inverkehrbringen, die Inbetriebnahme oder die Verwendung von KI-Systemen zur Bewertung oder \
  Einstufung von natürlichen Personen oder Gruppen von Personen über einen bestimmten Zeitraum auf \
  der Grundlage ihres sozialen Verhaltens oder bekannter, abgeleiteter oder vorhergesagter \
  persönlicher Eigenschaften oder Persönlichkeitsmerkmale, wobei die soziale Bewertung zu einem \
  oder beiden der folgenden Ergebnisse führt:"

def art5_1_c_i : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1 Buchst. c Ziff. i"
  "Schlechterstellung oder Benachteiligung bestimmter natürlicher Personen oder Gruppen von \
  Personen in sozialen Zusammenhängen, die in keinem Zusammenhang zu den Umständen stehen, unter \
  denen die Daten ursprünglich erzeugt oder erhoben wurden;"

def art5_1_c_ii : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1 Buchst. c Ziff. ii"
  "Schlechterstellung oder Benachteiligung bestimmter natürlicher Personen oder Gruppen von \
  Personen in einer Weise, die im Hinblick auf ihr soziales Verhalten oder dessen Tragweite \
  ungerechtfertigt oder unverhältnismäßig ist;"

def art5_1_d : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1 Buchst. d"
  "das Inverkehrbringen, die Inbetriebnahme für diesen spezifischen Zweck oder die Verwendung \
  eines KI-Systems zur Durchführung von Risikobewertungen in Bezug auf natürliche Personen, um das \
  Risiko, dass eine natürliche Person eine Straftat begeht, ausschließlich auf der Grundlage des \
  Profiling einer natürlichen Person oder der Bewertung ihrer persönlichen Merkmale und \
  Eigenschaften zu bewerten oder vorherzusagen; dieses Verbot gilt nicht für KI-Systeme, die dazu \
  verwendet werden, die durch Menschen durchgeführte Bewertung der Beteiligung einer Person an \
  einer kriminellen Aktivität, die sich bereits auf objektive und überprüfbare Tatsachen stützt, \
  die in unmittelbarem Zusammenhang mit einer kriminellen Aktivität stehen, zu unterstützen;"

def art5_1_e : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1 Buchst. e"
  "das Inverkehrbringen, die Inbetriebnahme für diesen spezifischen Zweck oder die Verwendung von \
  KI-Systemen, die Datenbanken zur Gesichtserkennung durch das ungezielte Auslesen von \
  Gesichtsbildern aus dem Internet oder von Überwachungsaufnahmen erstellen oder erweitern;"

def art5_1_f : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1 Buchst. f"
  "das Inverkehrbringen, die Inbetriebnahme für diesen spezifischen Zweck oder die Verwendung von \
  KI-Systemen zur Ableitung von Emotionen einer natürlichen Person am Arbeitsplatz und in \
  Bildungseinrichtungen, es sei denn, die Verwendung des KI-Systems soll aus medizinischen Gründen \
  oder Sicherheitsgründen eingeführt oder auf den Markt gebracht werden;"

def art5_1_g : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1 Buchst. g"
  "das Inverkehrbringen, die Inbetriebnahme für diesen spezifischen Zweck oder die Verwendung von \
  Systemen zur biometrischen Kategorisierung, mit denen natürliche Personen individuell auf der \
  Grundlage ihrer biometrischen Daten kategorisiert werden, um ihre Rasse, ihre politischen \
  Einstellungen, ihre Gewerkschaftszugehörigkeit, ihre religiösen oder weltanschaulichen \
  Überzeugungen, ihr Sexualleben oder ihre sexuelle Ausrichtung zu erschließen oder abzuleiten; \
  dieses Verbot gilt nicht für die Kennzeichnung oder Filterung rechtmäßig erworbener biometrischer \
  Datensätze, wie z. B. Bilder auf der Grundlage biometrischer Daten oder die Kategorisierung \
  biometrischer Daten im Bereich der Strafverfolgung;"

def art5_1_h : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1 Buchst. h"
  "die Verwendung biometrischer Echtzeit-Fernidentifizierungssysteme in öffentlich zugänglichen \
  Räumen zu Strafverfolgungszwecken, außer wenn und insoweit dies im Hinblick auf eines der \
  folgenden Ziele unbedingt erforderlich ist:"

def art5_1_h_i : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1 Buchst. h Ziff. i"
  "gezielte Suche nach bestimmten Opfern von Entführung, Menschenhandel oder sexueller Ausbeutung \
  sowie die Suche nach vermissten Personen;"

def art5_1_h_ii : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1 Buchst. h Ziff. ii"
  "Abwenden einer konkreten, erheblichen und unmittelbaren Gefahr für das Leben oder die \
  körperliche Unversehrtheit natürlicher Personen oder einer tatsächlichen und bestehenden oder \
  tatsächlichen und vorhersehbaren Gefahr eines Terroranschlags;"

def art5_1_h_iii : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1 Buchst. h Ziff. iii"
  "Aufspüren oder Identifizieren einer Person, die der Begehung einer Straftat verdächtigt wird, \
  zum Zwecke der Durchführung von strafrechtlichen Ermittlungen oder von Strafverfahren oder der \
  Vollstreckung einer Strafe für die in Anhang II aufgeführten Straftaten, die in dem betreffenden \
  Mitgliedstaat nach dessen Recht mit einer Freiheitsstrafe oder einer freiheitsentziehenden \
  Maßregel der Sicherung im Höchstmaß von mindestens vier Jahren bedroht ist."

def art5_1_uabs2 : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1 UAbs. 2"
  "Unterabsatz 1 Buchstabe h gilt unbeschadet des Artikels 9 der Verordnung (EU) 2016/679 für die \
  Verarbeitung biometrischer Daten zu anderen Zwecken als der Strafverfolgung."

def art5_2_uabs1 : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 2 UAbs. 1"
  "Die Verwendung biometrischer Echtzeit-Fernidentifizierungssysteme in öffentlich zugänglichen \
  Räumen zu Strafverfolgungszwecken im Hinblick auf die in Absatz 1 Unterabsatz 1 Buchstabe h \
  genannten Ziele darf für die in jenem Buchstaben genannten Zwecke nur zur Bestätigung der \
  Identität der speziell betroffenen Person erfolgen, wobei folgende Elemente berücksichtigt werden:"

def art5_2 : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 2 UAbs. 2 Satz 2–3"
  "Die Verwendung biometrischer Echtzeit-Fernidentifizierungssysteme in öffentlich zugänglichen \
  Räumen ist nur dann zu gestatten, wenn die Strafverfolgungsbehörde eine Folgenabschätzung im \
  Hinblick auf die Grundrechte gemäß Artikel 27 abgeschlossen und das System gemäß Artikel 49 in \
  der EU-Datenbank registriert hat. In hinreichend begründeten dringenden Fällen kann jedoch mit \
  der Verwendung solcher Systeme zunächst ohne Registrierung in der EU-Datenbank begonnen werden, \
  sofern diese Registrierung unverzüglich erfolgt."

def art5_3_uabs1_satz1 : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 3 UAbs. 1 Satz 1"
  "Für die Zwecke des Absatz 1 Unterabsatz 1 Buchstabe h und des Absatzes 2 ist für jede \
  Verwendung eines biometrischen Echtzeit-Fernidentifizierungssystems in öffentlich zugänglichen \
  Räumen zu Strafverfolgungszwecken eine vorherige Genehmigung erforderlich, die von einer \
  Justizbehörde oder einer unabhängigen Verwaltungsbehörde des Mitgliedstaats, in dem die \
  Verwendung erfolgen soll, auf begründeten Antrag und gemäß den in Absatz 5 genannten \
  detaillierten nationalen Rechtsvorschriften erteilt wird, wobei deren Entscheidung bindend ist."

def art5_3 : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 3 UAbs. 1 Satz 2–3"
  "In hinreichend begründeten dringenden Fällen kann jedoch mit der Verwendung eines solchen \
  Systems zunächst ohne Genehmigung begonnen werden, sofern eine solche Genehmigung unverzüglich, \
  spätestens jedoch innerhalb von 24 Stunden beantragt wird. Wird eine solche Genehmigung \
  abgelehnt, so wird die Verwendung mit sofortiger Wirkung eingestellt und werden alle Daten sowie \
  die Ergebnisse und Ausgaben dieser Verwendung unverzüglich verworfen und gelöscht."

def art5_3_uabs2_satz3 : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 3 UAbs. 2 Satz 3"
  "Eine Entscheidung, aus der sich eine nachteilige Rechtsfolge für eine Person ergibt, darf nicht \
  ausschließlich auf der Grundlage der Ausgabe des biometrischen \
  Echtzeit-Fernidentifizierungssystems getroffen werden."

def art5_4 : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 4 Satz 1"
  "Unbeschadet des Absatzes 3 wird jede Verwendung eines biometrischen \
  Echtzeit-Fernidentifizierungssystems in öffentlich zugänglichen Räumen zu Strafverfolgungszwecken \
  der zuständigen Marktüberwachungsbehörde und der nationalen Datenschutzbehörde gemäß den in \
  Absatz 5 genannten nationalen Vorschriften mitgeteilt."

def art5_5_satz1 : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 5 Satz 1"
  "Ein Mitgliedstaat kann die Möglichkeit einer vollständigen oder teilweisen Ermächtigung zur \
  Verwendung biometrischer Echtzeit-Fernidentifizierungssysteme in öffentlich zugänglichen Räumen \
  zu Strafverfolgungszwecken innerhalb der in Absatz 1 Unterabsatz 1 Buchstabe h sowie Absätze 2 \
  und 3 aufgeführten Grenzen und unter den dort genannten Bedingungen vorsehen."

/-! ## Art. 113: Gestaffelter Geltungsbeginn -/

/-- Regelungsbereiche mit unterschiedlichem Geltungsbeginn nach Art. 113 (Fassung 27. 7. 2026). -/
inductive Regelungsbereich where
  /-- Kapitel I und II (ohne Art. 5 Abs. 1 UAbs. 1 Buchst. ba, bb sowie Abs. 1a, 1b): 2. 2. 2025. -/
  | kapitelIundII
  /-- Kapitel III Abschn. 4, Kapitel V (GPAI), VII, XII (ohne Art. 101) sowie Art. 78: 2. 8. 2025. -/
  | gpaiUndSanktionenOhneArt101
  /-- Art. 102 bis 110 (Änderung sektorspezifischer Rechtsakte): 27. 7. 2026. -/
  | art102Bis110
  /-- Allgemeiner Geltungsbeginn (u. a. Art. 49 EU-Datenbank, Art. 50 Transparenz, Art. 101): 2. 8. 2026. -/
  | allgemeinUndArt50UndArt101
  /-- Art. 5 Abs. 1 UAbs. 1 Buchst. ba, bb sowie Abs. 1a, 1b (VO (EU) 2026/1744): 2. 12. 2026. -/
  | art5IntimeInhalteUndCsam
  /-- Kapitel III Abschn. 1 bis 3 (ohne Art. 6 Abs. 5) für Anhang-III-Hochrisiko-KI: 2. 12. 2027. -/
  | hochrisikoAnhangIII
  /-- Kapitel III Abschn. 1 bis 3 (ohne Art. 6 Abs. 5) für Anhang-I-Hochrisiko-KI: 2. 8. 2028. -/
  | hochrisikoAnhangI
deriving DecidableEq, Repr

/-- Maßgeblicher Geltungsbeginn nach Art. 113 in der Fassung vom 27. 7. 2026. -/
def geltungsbeginn : Regelungsbereich → DatumZahl
  | .kapitelIundII => 20250202
  | .gpaiUndSanktionenOhneArt101 => 20250802
  | .art102Bis110 => 20260727
  | .allgemeinUndArt50UndArt101 => 20260802
  | .art5IntimeInhalteUndCsam => 20261202
  | .hochrisikoAnhangIII => 20271202
  | .hochrisikoAnhangI => 20280802

/-- Gilt der Regelungsbereich `b` am angegebenen `stichtag`? -/
def bereichAnwendbar (stichtag : DatumZahl) (b : Regelungsbereich) : Bool :=
  stichtag ≥ geltungsbeginn b

/-! ## Art. 2: Territorialer und persönlicher Anwendungsbereich -/

/-- Regelungsgegenstand im Anwendungsbereich nach Art. 2:
    Art. 2 Abs. 3 UAbs. 2, Abs. 4, Abs. 10 und Abs. 12 gelten nach dem Wortlaut nur für
    KI-Systeme, nicht für KI-Modelle mit allgemeinem Verwendungszweck (GPAI-Modelle);
    Art. 2 Abs. 6 und Abs. 8 erfassen dagegen KI-Systeme und KI-Modelle. -/
inductive Gegenstand where
  | kiSystem
  | gpaiModell
deriving DecidableEq, Repr

/-- Anknüpfungspunkte des räumlichen und persönlichen Anwendungsbereichs nach Art. 2 Abs. 1. -/
inductive Akteursrolle where
  /-- Abs. 1 Buchst. a: Anbieter, die KI-Systeme oder GPAI-Modelle in der Union in Verkehr bringen
      oder KI-Systeme in der Union in Betrieb nehmen (unabhängig vom Sitz). -/
  | anbieterInUnion
  /-- Abs. 1 Buchst. b: Betreiber mit Sitz oder Aufenthalt in der Union. -/
  | betreiberInUnion
  /-- Abs. 1 Buchst. c: Anbieter oder Betreiber in einem Drittland, wenn die Ausgabe in der Union
      verwendet wird. -/
  | drittlandAusgabeInUnion (istBetreiber : Bool)
  /-- Abs. 1 Buchst. d: Einführer oder Händler von KI-Systemen. -/
  | einfuehrerOderHaendler
  /-- Abs. 1 Buchst. e: Produkthersteller, die KI-Systeme mit ihrem Produkt unter eigenem Namen
      oder eigener Handelsmarke in Verkehr bringen oder in Betrieb nehmen. -/
  | produkthersteller
  /-- Abs. 1 Buchst. f: Bevollmächtigte nicht in der Union niedergelassener Anbieter. -/
  | bevollmaechtigter
  /-- Abs. 1 Buchst. g: Betroffene Personen in der Union. -/
  | betroffenePersonInUnion
  /-- Kein Anknüpfungspunkt nach Art. 2 Abs. 1. -/
  | keinUnionsbezug
deriving DecidableEq, Repr

/-- Ist die Rolle (auch) eine Betreiberrolle i. S. v. Art. 2 Abs. 10? -/
def Akteursrolle.istBetreiberrolle : Akteursrolle → Bool
  | .betreiberInUnion => true
  | .drittlandAusgabeInUnion true => true
  | _ => false

/-- Sachverhalt für die Prüfung des Anwendungsbereichs nach Art. 2 Abs. 1, 3, 4, 6, 8, 10 und 12. -/
structure Geltungsfall where
  rolle : Akteursrolle
  /-- Regelungsgegenstand (KI-System oder GPAI-Modell). Art. 2 Abs. 3 UAbs. 2, Abs. 4, Abs. 10
      und Abs. 12 erfassen nach ihrem Wortlaut nur KI-Systeme; für Open-Source-GPAI-Modelle gelten
      statt Art. 2 Abs. 12 die Sonderregeln der Art. 53 Abs. 2 und Art. 54 Abs. 6. -/
  gegenstand : Gegenstand := .kiSystem
  /-- Abs. 3 UAbs. 2 (nur für KI-Systeme): Ausschließlich militärische Zwecke, Verteidigungszwecke
      oder nationale Sicherheit. -/
  ausschliesslichMilitaerOderNatSicherheit : Bool := false
  /-- Abs. 4 (nur für KI-Systeme): Drittlandsbehörde oder internationale Organisation in der
      Strafverfolgungs- oder Justizzusammenarbeit mit der Union/Mitgliedstaaten. -/
  drittlandStrafverfolgungZusammenarbeit : Bool := false
  /-- Abs. 4: Bietet das Drittland bzw. die internationale Organisation angemessene
      Grundrechtsgarantien? `none`, wenn ungeklärt. -/
  drittlandAngemesseneGarantien : Option Bool := none
  /-- Abs. 6 (KI-Systeme und KI-Modelle): Eigens für den alleinigen Zweck wissenschaftlicher
      Forschung und Entwicklung entwickelt und in Betrieb genommen. -/
  alleinWissenschaftlicheForschung : Bool := false
  /-- Abs. 8 (KI-Systeme und KI-Modelle): Forschungs-, Test- und Entwicklungstätigkeit vor
      Inverkehrbringen/Inbetriebnahme. -/
  vorMarktForschungOderTest : Bool := false
  /-- Abs. 8 Satz 3: Handelt es sich um Tests unter Realbedingungen (nicht ausgeschlossen)? -/
  testUnterRealbedingungen : Bool := false
  /-- Abs. 10 (nur Pflichten von Betreibern von KI-Systemen): Natürliche Person handelt im Rahmen
      einer ausschließlich persönlichen und nicht beruflichen Tätigkeit. Betroffene Personen in der
      Union (Abs. 1 Buchst. g) und andere Rollen werden hiervon nicht ausgenommen. -/
  persoenlichNichtBeruflich : Bool := false
  /-- Abs. 12 (nur für KI-Systeme): Bereitstellung unter freien und quelloffenen Lizenzen. -/
  freieQuelloffeneLizenz : Bool := false
  /-- Abs. 12 Rückausnahme: Als Hochrisiko-KI-System in Verkehr gebracht oder in Betrieb genommen. -/
  istHochrisiko : Bool := false
  /-- Abs. 12 Rückausnahme: Fällt unter Art. 5 (verbotene Praktiken). -/
  faelltUnterArt5 : Bool := false
  /-- Abs. 12 Rückausnahme: Fällt unter Art. 50 (Transparenzpflichten). -/
  faelltUnterArt50 : Bool := false
deriving Repr

/-- Art. 2 Abs. 1, Abs. 3 UAbs. 2, Abs. 4, 6, 8, 10 und 12: Fällt der Sachverhalt in den
    Anwendungsbereich der KI-VO? -/
def imAnwendungsbereich (f : Geltungsfall) : Ergebnis :=
  if f.rolle == .keinUnionsbezug then .nein
  else if f.gegenstand == .kiSystem && f.ausschliesslichMilitaerOderNatSicherheit then .nein
  else if f.alleinWissenschaftlicheForschung then .nein
  else if f.vorMarktForschungOderTest && !f.testUnterRealbedingungen then .nein
  else if f.gegenstand == .kiSystem && f.persoenlichNichtBeruflich && f.rolle.istBetreiberrolle then
    .nein
  else if f.gegenstand == .kiSystem && f.freieQuelloffeneLizenz &&
      !(f.istHochrisiko || f.faelltUnterArt5 || f.faelltUnterArt50) then .nein
  else if f.gegenstand == .kiSystem && f.drittlandStrafverfolgungZusammenarbeit then
    match f.drittlandAngemesseneGarantien with
    | some true => .nein
    | some false => .ja
    | none => .offen
  else .ja

/-! ## Art. 5: Verbotene Praktiken im KI-Bereich -/

/-- Handlungsform für die Eingrenzung nach Art. 5 Abs. 1a (Buchst. ba und bb). -/
inductive HandlungsformArt5Abs1a where
  /-- Inverkehrbringen oder Inbetriebnahme (Abs. 1a Buchst. a): verboten nur bei Zweckbestimmung
      (Ziff. i) oder absehbarem, reproduzierbarem Ergebnis ohne zumutbare Schutzvorkehrungen (Ziff. ii). -/
  | inverkehrOderInbetrieb
      (zweckbestimmung : Bool)
      (absehbarUndReproduzierbar : Ergebnis)
      (zumutbareSchutzvorkehrungen : Ergebnis)
  /-- Verwendung durch Betreiber (Abs. 1a Buchst. b): verboten nur bei Verwendung zu diesem Zweck. -/
  | verwendung (zuDiesemZweck : Bool)
deriving Repr

/-- Ziel der biometrischen Echtzeit-Fernidentifizierung in öffentlich zugänglichen Räumen zu
    Strafverfolgungszwecken nach Art. 5 Abs. 1 Buchst. h. -/
inductive EchtzeitBiometrieZiel where
  /-- Keines der drei abschließend genannten Ziele. -/
  | keines
  /-- Ziff. i: Gezielte Suche nach bestimmten Opfern von Entführung, Menschenhandel oder sexueller
      Ausbeutung sowie nach vermissten Personen. -/
  | opfersucheOderVermisste
  /-- Ziff. ii: Abwenden einer konkreten, erheblichen und unmittelbaren Gefahr für Leben oder
      körperliche Unversehrtheit oder einer Terroranschlagsgefahr. -/
  | gefahrLebenOderTerror
  /-- Ziff. iii: Aufspüren/Identifizieren einer verdächtigen Person bei Anhang-II-Straftat mit
      nationalem Strafhöchstmaß in Jahren (erforderlich: mindestens 4 Jahre). -/
  | straftatAnhangII (inAnhangII : Bool) (hoechststrafeJahre : Nat)
deriving DecidableEq, Repr

/-- Sachverhalt für die enge Ausnahme nach Art. 5 Abs. 1 Buchst. h und Abs. 2 bis 5.
    Hinweis zum Anwendungsbereich des Art. 5 Abs. 1 Buchst. h: Das Verbot und diese Ausnahme
    erfassen ausschließlich die Verwendung biometrischer Echtzeit-Fernidentifizierungssysteme
    **in öffentlich zugänglichen Räumen zu Strafverfolgungszwecken** (Art. 5 Abs. 1 UAbs. 2 lässt
    Art. 9 DSGVO für andere Zwecke als die Strafverfolgung unberührt). -/
structure EchtzeitBiometrieFall where
  ziel : EchtzeitBiometrieZiel
  /-- Abs. 2 UAbs. 1: Die Verwendung erfolgt nur zur Bestätigung der Identität der speziell
      betroffenen Person. -/
  nurBestaetigungIdentitaetBetroffenerPerson : Bool
  /-- Buchst. h, Abs. 2 UAbs. 1 Buchst. a–b & Abs. 3 UAbs. 2: Unbedingt erforderlich und
      verhältnismäßig (unbestimmter Rechtsbegriff). -/
  unbedingtErforderlichUndVerhaeltnismaessig : Ergebnis
  /-- Abs. 5: Der Mitgliedstaat hat die Verwendung im nationalen Recht ermächtigt. -/
  nationaleErmaechtigung : Bool
  /-- Abs. 2 UAbs. 2 Satz 2: Grundrechte-Folgenabschätzung nach Art. 27 abgeschlossen.
      Hinweis (Art. 113): Art. 27 gilt für Anhang-III-Systeme erst ab dem 2. 12. 2027. -/
  grundrechteFolgenabschaetzungArt27 : Bool
  /-- Abs. 2 UAbs. 2 Satz 2: Vorherige Registrierung in der EU-Datenbank nach Art. 49 erfolgt.
      Hinweis (Art. 113): Art. 49 gilt erst ab dem 2. 8. 2026. -/
  registrierungEuDatenbank : Bool
  /-- Abs. 2 UAbs. 2 Satz 3: Bei dringendem Fall ohne vorherige Registrierung — wurde die
      Registrierung in der EU-Datenbank unverzüglich nachgeholt (`some true`), unterblieben/verspätet
      (`some false`) oder ist dies ungeklärt (`none`)? -/
  registrierungNachgeholt : Option Bool := none
  /-- Abs. 3 UAbs. 1 Satz 1: Vorherige Genehmigung einer Justiz- oder unabhängigen
      Verwaltungsbehörde liegt vor. -/
  vorherigeGenehmigung : Bool
  /-- Abs. 2 UAbs. 2 Satz 3 & Abs. 3 UAbs. 1 Satz 2: Hinreichend begründeter dringender Fall. -/
  dringenderFall : Bool := false
  /-- Abs. 3 UAbs. 1 Satz 2: Bei dringendem Fall ohne vorherige Genehmigung — binnen wie vieler
      Stunden wurde die Genehmigung beantragt (Höchstfrist: 24 Stunden; `none` = nicht beantragt)? -/
  eilantragStunden : Option Nat := none
  /-- Abs. 3 UAbs. 1 Satz 2: Erfolgte der Eilantrag zudem „unverzüglich“ (unbestimmter
      Rechtsbegriff neben der 24-Stunden-Höchstgrenze)? -/
  antragUnverzueglich : Ergebnis := .offen
  /-- Abs. 3 UAbs. 1 Satz 3: Wurde die (nachträgliche) Genehmigung abgelehnt? -/
  genehmigungAbgelehnt : Bool := false
  /-- Abs. 4 (nachgelagerte Mitteilungspflicht, siehe `echtzeitBiometrieNachgelagertePflichtenErfuellt`):
      Mitteilung an Marktüberwachungs- und Datenschutzbehörde erfolgt. -/
  mitteilungAnBehoerden : Bool
  /-- Abs. 3 UAbs. 2 Satz 3 (nachgelagerte Verfahrenspflicht, siehe
      `echtzeitBiometrieNachgelagertePflichtenErfuellt`): Beruht eine Entscheidung mit nachteiliger
      Rechtsfolge ausschließlich auf der Systemausgabe? -/
  ausschliesslichAufAusgabeGestuetzteNachteiligeEntscheidung : Bool := false
deriving Repr

/-- Prüfung der kumulativen Ausnahmevoraussetzungen nach Art. 5 Abs. 1 Buchst. h, Abs. 2, Abs. 3
    UAbs. 1 und Abs. 5 am angegebenen `stichtag`.
    * Gibt `.ja` zurück, wenn die Ausnahme eingreift (Einsatz nach Art. 5 zulässig), `.nein`, wenn
      das Verbot greift, und `.offen`, wenn eine Wertung (Erforderlichkeit/Verhältnismäßigkeit,
      Unverzüglichkeit) oder eine zeitliche Übergangsfrage offen ist.
    * **Zeitliche Übergangsfrage zu Art. 5 Abs. 2 UAbs. 2**: Art. 5 gilt ab dem 2. 2. 2025,
      während Art. 49 (EU-Datenbank) nach Art. 113 Abs. 2 erst ab dem 2. 8. 2026 und Art. 27
      (Grundrechte-Folgenabschätzung) nach Art. 113 Abs. 3 Buchst. c Ziff. i erst ab dem
      2. 12. 2027 gelten. Fehlt vor dem jeweiligen Geltungsbeginn der Verweisnorm die dort
      genannte Voraussetzung (bei Erfüllung aller sonstigen zwingenden Voraussetzungen), liefert
      die Funktion ehrlich `.offen` statt eines vorzeitigen Verbots.
    * Nachgelagerte Pflichten nach Abs. 4 und Abs. 3 UAbs. 2 Satz 3 werden getrennt in
      `echtzeitBiometrieNachgelagertePflichtenErfuellt` geprüft; ihre Verletzung macht den Einsatz
      nicht rückwirkend zur verbotenen Praktik nach Art. 5 Abs. 1 Buchst. h. -/
def echtzeitBiometrieAusnahmeErfuellt (stichtag : DatumZahl) (f : EchtzeitBiometrieFall) : Ergebnis :=
  let zielOk : Bool :=
    match f.ziel with
    | .keines => false
    | .opfersucheOderVermisste => true
    | .gefahrLebenOderTerror => true
    | .straftatAnhangII inAnhangII jahre => inAnhangII && decide (jahre ≥ 4)
  let art27Ok : Ergebnis :=
    if f.grundrechteFolgenabschaetzungArt27 then .ja
    else if bereichAnwendbar stichtag .hochrisikoAnhangIII then .nein
    else .offen
  let registrierungOk : Ergebnis :=
    if f.registrierungEuDatenbank then .ja
    else if f.dringenderFall then
      match f.registrierungNachgeholt with
      | some true => .ja
      | some false =>
        if bereichAnwendbar stichtag .allgemeinUndArt50UndArt101 then .nein else .offen
      | none => .offen
    else if bereichAnwendbar stichtag .allgemeinUndArt50UndArt101 then .nein
    else .offen
  let genehmigungOk : Ergebnis :=
    if f.genehmigungAbgelehnt then .nein
    else if f.vorherigeGenehmigung then .ja
    else if !f.dringenderFall then .nein
    else
      match f.eilantragStunden with
      | none => .nein
      | some std =>
        if decide (std ≤ 24) then f.antragUnverzueglich
        else .nein
  if !(zielOk && f.nurBestaetigungIdentitaetBetroffenerPerson && f.nationaleErmaechtigung) then
    .nein
  else
    ergebnisUnd art27Ok
      (ergebnisUnd registrierungOk
        (ergebnisUnd genehmigungOk f.unbedingtErforderlichUndVerhaeltnismaessig))

/-- Nachgelagerte Mitteilungs- und Verfahrenspflichten bei biometrischer Echtzeit-Fernidentifizierung
    nach Art. 5 Abs. 4 (Mitteilung an Marktüberwachungs- und Datenschutzbehörde) und Art. 5 Abs. 3
    UAbs. 2 Satz 3 (Verbot einer ausschließlich auf die Systemausgabe gestützten nachteiligen
    Entscheidung). Ein Verstoß gegen diese Pflichten ist eigenständig rechtswidrig, macht den
    Einsatz aber nicht rückwirkend zu einer verbotenen Praktik nach Art. 5 Abs. 1 Buchst. h. -/
def echtzeitBiometrieNachgelagertePflichtenErfuellt (f : EchtzeitBiometrieFall) : Bool :=
  f.mitteilungAnBehoerden && !f.ausschliesslichAufAusgabeGestuetzteNachteiligeEntscheidung

/-- Eingrenzung nach Art. 5 Abs. 1a für Buchst. ba und bb: Ist die jeweilige Handlungsform vom
    Verbot erfasst? -/
def art5Abs1aErfasst : HandlungsformArt5Abs1a → Ergebnis
  | .verwendung zuDiesemZweck => vonBool zuDiesemZweck
  | .inverkehrOderInbetrieb zweckbestimmung absehbar schutz =>
    if zweckbestimmung then .ja
    else ergebnisUnd absehbar (ergebnisNicht schutz)

/-- Tatbestand einer möglicherweise nach Art. 5 Abs. 1 verbotenen KI-Praktik. -/
inductive PraktikArt5 where
  /-- Buchst. a: Unterschwellige, absichtlich manipulative oder täuschende Techniken. -/
  | manipulation
      (setztTechnikEin : Bool)
      (wesentlicheVerhaltensveraenderung : Ergebnis)
      (erheblicherSchaden : Ergebnis)
  /-- Buchst. b: Ausnutzung einer Vulnerabilität (Alter, Behinderung, soziale/wirtschaftliche Lage). -/
  | vulnerabilitaet
      (nutztVulnerabilitaetAus : Bool)
      (wesentlicheVerhaltensveraenderung : Ergebnis)
      (erheblicherSchaden : Ergebnis)
  /-- Buchst. ba i. V. m. Abs. 1a und 1b (ab 2. 12. 2026): Realistische intime oder eindeutig
      sexuelle Inhalte einer bestimmbaren natürlichen Person ohne ausdrückliche Einwilligung. -/
  | intimeInhalteOhneEinwilligung
      (ausdruecklicheEinwilligung : Bool)
      (nurUnerheblicheManipulationAbs1b : Bool)
      (handlungsform : HandlungsformArt5Abs1a)
  /-- Buchst. bb i. V. m. Abs. 1a (ab 2. 12. 2026): Material oder Darbietungen nach Art. 2
      Buchst. c und e RL 2011/93/EU (CSAM). -/
  | csamMaterial
      (nachNationalemRechtGerechtfertigt : Option Bool)
      (handlungsform : HandlungsformArt5Abs1a)
  /-- Buchst. c: Soziales Bewertungssystem (Social Scoring). -/
  | socialScoring
      (sozialeBewertung : Bool)
      (kontextfremdeBenachteiligung : Bool)
      (ungerechtfertigtOderUnverhaeltnismaessig : Ergebnis)
  /-- Buchst. d: Straftat-Risikobewertung ausschließlich auf Profiling/Persönlichkeitsmerkmalen. -/
  | predictivePolicing
      (ausschliesslichProfilingOderMerkmale : Bool)
      (unterstuetztMenschAufObjektivenTatsachen : Bool)
  /-- Buchst. e: Ungezieltes Auslesen von Gesichtsbildern (Internet/Überwachungsaufnahmen) für
      Gesichtserkennungsdatenbanken. -/
  | gesichtsbilderScraping (ungezieltesAuslesen : Bool)
  /-- Buchst. f: Emotionserkennung am Arbeitsplatz oder in Bildungseinrichtungen, außer aus
      medizinischen Gründen oder Sicherheitsgründen. -/
  | emotionserkennungArbeitBildung
      (amArbeitsplatzOderBildung : Bool)
      (medizinischeOderSicherheitsgruende : Bool)
  /-- Buchst. g: Biometrische Kategorisierung zur Ableitung sensibler Merkmale. Die enge Ausnahme
      erfasst nach dem Wortlaut ausschließlich die Kennzeichnung oder Filterung rechtmäßig
      erworbener biometrischer Datensätze (z. B. Bilder) oder die Kategorisierung biometrischer
      Daten im Bereich der Strafverfolgung — keine pauschale Strafverfolgungsausnahme. -/
  | biometrischeKategorisierungSensibel
      (sensiblesMerkmalAbgeleitet : Bool)
      (filterungRechtmaessigerBiomDatensaetzeOderKategorisierungStrafverfolgung : Bool)
  /-- Buchst. h i. V. m. Abs. 2 bis 5: Verwendung biometrischer Echtzeit-Fernidentifizierungssysteme
      ausschließlich in öffentlich zugänglichen Räumen zu Strafverfolgungszwecken (für andere
      Zwecke bleibt Art. 9 DSGVO nach Art. 5 Abs. 1 UAbs. 2 unberührt). -/
  | echtzeitFernidentifizierung (fall : EchtzeitBiometrieFall)
deriving Repr

/-- Welcher Geltungsbeginn aus Art. 113 Abs. 3 Buchst. a gilt für die jeweilige Praktik nach Art. 5? -/
def praktikRegelungsbereich : PraktikArt5 → Regelungsbereich
  | .intimeInhalteOhneEinwilligung _ _ _ => .art5IntimeInhalteUndCsam
  | .csamMaterial _ _ => .art5IntimeInhalteUndCsam
  | _ => .kapitelIundII

/-- Art. 5 Abs. 1 bis 5 i. V. m. Art. 113 Abs. 3 Buchst. a: Ist die beschriebene KI-Praktik am
    `stichtag` nach Art. 5 verboten?
    * `.ja`: Verbot nach Art. 5 greift.
    * `.nein`: Art. 5 verbietet diese Praktik am `stichtag` nicht (unbeschadet anderer
      Unionsrechtsvorschriften nach Art. 5 Abs. 8, etwa DSGVO).
    * `.offen`: Das Ergebnis hängt an einer nicht entschiedenen tatbestandlichen Wertung,
      nationalem Recht oder (bei Buchst. h) dem noch nicht eingetretenen Geltungsbeginn der
      Verweisnormen Art. 27 bzw. Art. 49. -/
def nachArt5Verboten (stichtag : DatumZahl) (p : PraktikArt5) : Ergebnis :=
  if !bereichAnwendbar stichtag (praktikRegelungsbereich p) then .nein
  else
    match p with
    | .manipulation setztEin verhalten schaden =>
      if !setztEin then .nein
      else ergebnisUnd verhalten schaden
    | .vulnerabilitaet nutztAus verhalten schaden =>
      if !nutztAus then .nein
      else ergebnisUnd verhalten schaden
    | .intimeInhalteOhneEinwilligung einwilligung unerheblichAbs1b handlung =>
      if einwilligung || unerheblichAbs1b then .nein
      else art5Abs1aErfasst handlung
    | .csamMaterial gerechtfertigt handlung =>
      match gerechtfertigt with
      | some true => .nein
      | some false => art5Abs1aErfasst handlung
      | none =>
        match art5Abs1aErfasst handlung with
        | .nein => .nein
        | _ => .offen
    | .socialScoring bewertung kontextfremd unverhaeltnismaessig =>
      if !bewertung then .nein
      else ergebnisOder (vonBool kontextfremd) unverhaeltnismaessig
    | .predictivePolicing nurProfiling unterstuetztMensch =>
      vonBool (nurProfiling && !unterstuetztMensch)
    | .gesichtsbilderScraping ungezieltesAuslesen =>
      vonBool ungezieltesAuslesen
    | .emotionserkennungArbeitBildung arbeitOderBildung medOderSicherheit =>
      vonBool (arbeitOderBildung && !medOderSicherheit)
    | .biometrischeKategorisierungSensibel sensibel ausnahme =>
      vonBool (sensibel && !ausnahme)
    | .echtzeitFernidentifizierung fall =>
      ergebnisNicht (echtzeitBiometrieAusnahmeErfuellt stichtag fall)

/-! ## Schwellen-, Grenz- und Struktursätze -/

/-- Alle sieben Stichtage des Art. 113 (Fassung vom 27. 7. 2026) beidseitig geprüft. -/
theorem art113_stichtage_beidseitig :
    bereichAnwendbar 20250201 .kapitelIundII = false ∧
    bereichAnwendbar 20250202 .kapitelIundII = true ∧
    bereichAnwendbar 20250801 .gpaiUndSanktionenOhneArt101 = false ∧
    bereichAnwendbar 20250802 .gpaiUndSanktionenOhneArt101 = true ∧
    bereichAnwendbar 20260726 .art102Bis110 = false ∧
    bereichAnwendbar 20260727 .art102Bis110 = true ∧
    bereichAnwendbar 20260801 .allgemeinUndArt50UndArt101 = false ∧
    bereichAnwendbar 20260802 .allgemeinUndArt50UndArt101 = true ∧
    bereichAnwendbar 20261201 .art5IntimeInhalteUndCsam = false ∧
    bereichAnwendbar 20261202 .art5IntimeInhalteUndCsam = true ∧
    bereichAnwendbar 20271201 .hochrisikoAnhangIII = false ∧
    bereichAnwendbar 20271202 .hochrisikoAnhangIII = true ∧
    bereichAnwendbar 20280801 .hochrisikoAnhangI = false ∧
    bereichAnwendbar 20280802 .hochrisikoAnhangI = true := by
  decide

/-- Art. 2 Abs. 1, Abs. 3 UAbs. 2, Abs. 4, 6, 8, 10 und 12: Grundfälle, Gegenbeispiele,
    KI-System- vs. GPAI-Differenzierung, Ausnahmen und Rückausnahmen. -/
theorem art2_anwendungsbereich_beispiele :
    -- Kein Unionsbezug: außerhalb des Anwendungsbereichs (Abs. 1)
    imAnwendungsbereich { rolle := .keinUnionsbezug } = .nein ∧
    -- Drittlandsanbieter mit Ausgabe in der Union fällt in den Anwendungsbereich (Abs. 1 Buchst. c)
    imAnwendungsbereich { rolle := .drittlandAusgabeInUnion false } = .ja ∧
    -- Militär / nationale Sicherheit (Abs. 3 UAbs. 2): KI-System ausgeschlossen, GPAI-Modell nicht
    imAnwendungsbereich
      { rolle := .anbieterInUnion, ausschliesslichMilitaerOderNatSicherheit := true } = .nein ∧
    imAnwendungsbereich
      { rolle := .anbieterInUnion, gegenstand := .gpaiModell,
        ausschliesslichMilitaerOderNatSicherheit := true } = .ja ∧
    -- Wissenschaftliche F&E (Abs. 6): KI-System und GPAI-Modell ausgeschlossen
    imAnwendungsbereich
      { rolle := .anbieterInUnion, alleinWissenschaftlicheForschung := true } = .nein ∧
    imAnwendungsbereich
      { rolle := .anbieterInUnion, gegenstand := .gpaiModell,
        alleinWissenschaftlicheForschung := true } = .nein ∧
    -- Vor-marktliche Tests ausgeschlossen, außer Tests unter Realbedingungen (Abs. 8)
    imAnwendungsbereich
      { rolle := .anbieterInUnion, vorMarktForschungOderTest := true,
        testUnterRealbedingungen := false } = .nein ∧
    imAnwendungsbereich
      { rolle := .anbieterInUnion, vorMarktForschungOderTest := true,
        testUnterRealbedingungen := true } = .ja ∧
    -- Drittlands-Strafverfolgung (Abs. 4): Garantien `none` → `.offen`, `some true` → `.nein`,
    -- `some false` → `.ja`; GPAI-Modell nicht von Abs. 4 ausgenommen
    imAnwendungsbereich
      { rolle := .drittlandAusgabeInUnion true,
        drittlandStrafverfolgungZusammenarbeit := true,
        drittlandAngemesseneGarantien := none } = .offen ∧
    imAnwendungsbereich
      { rolle := .drittlandAusgabeInUnion true,
        drittlandStrafverfolgungZusammenarbeit := true,
        drittlandAngemesseneGarantien := some true } = .nein ∧
    imAnwendungsbereich
      { rolle := .drittlandAusgabeInUnion true,
        drittlandStrafverfolgungZusammenarbeit := true,
        drittlandAngemesseneGarantien := some false } = .ja ∧
    imAnwendungsbereich
      { rolle := .drittlandAusgabeInUnion true, gegenstand := .gpaiModell,
        drittlandStrafverfolgungZusammenarbeit := true,
        drittlandAngemesseneGarantien := some true } = .ja ∧
    -- Persönliche, nicht berufliche Nutzung (Abs. 10): nur Betreiberpflichten ausgenommen,
    -- weder Anbieter noch betroffene Personen in der Union
    imAnwendungsbereich
      { rolle := .betreiberInUnion, persoenlichNichtBeruflich := true } = .nein ∧
    imAnwendungsbereich
      { rolle := .anbieterInUnion, persoenlichNichtBeruflich := true } = .ja ∧
    imAnwendungsbereich
      { rolle := .betroffenePersonInUnion, persoenlichNichtBeruflich := true } = .ja ∧
    -- Open-Source-Ausnahme (Abs. 12): gilt nur für KI-Systeme (mit Rückausnahmen Hochrisiko,
    -- Art. 5, Art. 50); GPAI mit Open-Source-Lizenz bleibt im Anwendungsbereich (`.ja`)
    imAnwendungsbereich
      { rolle := .anbieterInUnion, freieQuelloffeneLizenz := true } = .nein ∧
    imAnwendungsbereich
      { rolle := .anbieterInUnion, gegenstand := .gpaiModell,
        freieQuelloffeneLizenz := true } = .ja ∧
    imAnwendungsbereich
      { rolle := .anbieterInUnion, freieQuelloffeneLizenz := true, istHochrisiko := true } = .ja ∧
    imAnwendungsbereich
      { rolle := .anbieterInUnion, freieQuelloffeneLizenz := true, faelltUnterArt5 := true } = .ja ∧
    imAnwendungsbereich
      { rolle := .anbieterInUnion, freieQuelloffeneLizenz := true, faelltUnterArt50 := true } = .ja := by
  decide

-- Definitionssätze zu Art. 2 Abs. 12 --

/-- Art. 2 Abs. 12: Freie und quelloffene Lizenzen befreien ein KI-System nicht von Art. 5,
    Hochrisiko-Anforderungen oder Art. 50, wenn kein anderer Ausschlussgrund vorliegt. -/
theorem art2_12_opensource_befreit_nicht_bei_art5_hochrisiko_art50_definition
    (hr a5 a50 : Bool) (h : hr = true ∨ a5 = true ∨ a50 = true) :
    imAnwendungsbereich
      { rolle := .anbieterInUnion, freieQuelloffeneLizenz := true,
        istHochrisiko := hr, faelltUnterArt5 := a5, faelltUnterArt50 := a50 } = .ja := by
  rcases h with rfl | rfl | rfl <;> simp [imAnwendungsbereich]

/-- Art. 2 Abs. 12: Die Open-Source-Ausnahme des Art. 2 Abs. 12 gilt nur für KI-Systeme;
    Open-Source-GPAI-Modelle bleiben im Anwendungsbereich (Ausnahmen dort nur nach
    Art. 53 Abs. 2 / Art. 54 Abs. 6). -/
theorem art2_12_opensource_schliesst_gpai_nicht_aus_definition (hr a5 a50 : Bool) :
    imAnwendungsbereich
      { rolle := .anbieterInUnion, gegenstand := .gpaiModell,
        freieQuelloffeneLizenz := true,
        istHochrisiko := hr, faelltUnterArt5 := a5, faelltUnterArt50 := a50 } = .ja := by
  simp [imAnwendungsbereich]

/-- Referenzfall für eine zulässige Ausnahme bei biometrischer Echtzeit-Fernidentifizierung
    in öffentlich zugänglichen Räumen zu Strafverfolgungszwecken
    (Art. 5 Abs. 1 Buchst. h Ziff. iii, Abs. 2 bis 5). -/
def echtzeitZulaessigFall : EchtzeitBiometrieFall where
  ziel := .straftatAnhangII true 4
  nurBestaetigungIdentitaetBetroffenerPerson := true
  unbedingtErforderlichUndVerhaeltnismaessig := .ja
  nationaleErmaechtigung := true
  grundrechteFolgenabschaetzungArt27 := true
  registrierungEuDatenbank := true
  vorherigeGenehmigung := true
  mitteilungAnBehoerden := true

/-- Art. 5: Grenzwerte, Bereichsausnahmen, neue Verbote ab 2. 12. 2026, Gegenbeispiele und `.offen`-Wertungen. -/
theorem art5_verbote_grenzfaelle :
    -- Buchst. a: Stichtag 2. 2. 2025 beidseitig und offene Schadenswertung
    nachArt5Verboten 20250201 (.manipulation true .ja .ja) = .nein ∧
    nachArt5Verboten 20250202 (.manipulation true .ja .ja) = .ja ∧
    nachArt5Verboten 20250202 (.manipulation true .ja .offen) = .offen ∧
    -- Buchst. b: Vulnerabilität
    nachArt5Verboten 20250202 (.vulnerabilitaet true .ja .ja) = .ja ∧
    nachArt5Verboten 20250202 (.vulnerabilitaet true .nein .ja) = .nein ∧
    -- Buchst. ba & Abs. 1a, 1b: Stichtag 2. 12. 2026 beidseitig, Einwilligung, Abs. 1b und Abs. 1a-Gegenbeispiele
    nachArt5Verboten 20261201
      (.intimeInhalteOhneEinwilligung false false (.verwendung true)) = .nein ∧
    nachArt5Verboten 20261202
      (.intimeInhalteOhneEinwilligung false false (.verwendung true)) = .ja ∧
    nachArt5Verboten 20261202
      (.intimeInhalteOhneEinwilligung false false (.verwendung false)) = .nein ∧
    nachArt5Verboten 20261202
      (.intimeInhalteOhneEinwilligung true false (.verwendung true)) = .nein ∧
    nachArt5Verboten 20261202
      (.intimeInhalteOhneEinwilligung false true (.verwendung true)) = .nein ∧
    nachArt5Verboten 20261202
      (.intimeInhalteOhneEinwilligung false false (.inverkehrOderInbetrieb true .nein .ja)) = .ja ∧
    nachArt5Verboten 20261202
      (.intimeInhalteOhneEinwilligung false false (.inverkehrOderInbetrieb false .ja .ja)) = .nein ∧
    nachArt5Verboten 20261202
      (.intimeInhalteOhneEinwilligung false false (.inverkehrOderInbetrieb false .ja .nein)) = .ja ∧
    nachArt5Verboten 20261202
      (.intimeInhalteOhneEinwilligung false false (.inverkehrOderInbetrieb false .nein .nein)) = .nein ∧
    nachArt5Verboten 20261202
      (.intimeInhalteOhneEinwilligung false false (.inverkehrOderInbetrieb false .ja .offen)) = .offen ∧
    -- Buchst. bb: CSAM vor Stichtag 2. 12. 2026 und ab Stichtag mit nationaler Rechtfertigung `.offen` / `.nein` / `.ja`
    nachArt5Verboten 20261201
      (.csamMaterial (some false) (.verwendung true)) = .nein ∧
    nachArt5Verboten 20261202
      (.csamMaterial (some false) (.verwendung true)) = .ja ∧
    nachArt5Verboten 20261202
      (.csamMaterial (some true) (.verwendung true)) = .nein ∧
    nachArt5Verboten 20261202
      (.csamMaterial none (.verwendung true)) = .offen ∧
    nachArt5Verboten 20261202
      (.csamMaterial none (.verwendung false)) = .nein ∧
    -- Buchst. c: Social Scoring (kontextfremd reicht auch bei offener Verhältnismäßigkeit)
    nachArt5Verboten 20250202 (.socialScoring true true .offen) = .ja ∧
    nachArt5Verboten 20250202 (.socialScoring true false .offen) = .offen ∧
    nachArt5Verboten 20250202 (.socialScoring true false .nein) = .nein ∧
    -- Buchst. d: Predictive Policing mit Ausnahme für objektive Tatsachen
    nachArt5Verboten 20250202 (.predictivePolicing true false) = .ja ∧
    nachArt5Verboten 20250202 (.predictivePolicing true true) = .nein ∧
    -- Buchst. e: Gesichtsbilder-Scraping
    nachArt5Verboten 20250202 (.gesichtsbilderScraping true) = .ja ∧
    nachArt5Verboten 20250202 (.gesichtsbilderScraping false) = .nein ∧
    -- Buchst. f: Emotionserkennung Arbeitsplatz/Bildung, Ausnahme Medizin/Sicherheit
    nachArt5Verboten 20250202 (.emotionserkennungArbeitBildung true false) = .ja ∧
    nachArt5Verboten 20250202 (.emotionserkennungArbeitBildung true true) = .nein ∧
    -- Buchst. g: Biometrische Kategorisierung sensibler Merkmale mit enger Datensatz-/Strafverfolgungsausnahme
    nachArt5Verboten 20250202 (.biometrischeKategorisierungSensibel true false) = .ja ∧
    nachArt5Verboten 20250202 (.biometrischeKategorisierungSensibel true true) = .nein := by
  decide

/-- Art. 5 Abs. 1 Buchst. h und Abs. 2 bis 5: 4-Jahres-Grenze (Ziff. iii), Anhang-II-Erfordernis,
    unverzügliche 24-Stunden-Eilfrist (Abs. 3), nachgeholte EU-Registrierung (Abs. 2 UAbs. 2),
    Übergangsgrenzen zu Art. 49 (2. 8. 2026) und Art. 27 (2. 12. 2027) sowie Trennung von
    nachgelagerten Pflichten (Abs. 4, Abs. 3 UAbs. 2 Satz 3). -/
theorem art5_echtzeit_biometrie_grenzen :
    -- Alle Voraussetzungen erfüllt (4 Jahre Höchststrafe): nicht verboten
    nachArt5Verboten 20271202 (.echtzeitFernidentifizierung echtzeitZulaessigFall) = .nein ∧
    -- 3 Jahre Höchststrafe (< 4) oder Straftat nicht in Anhang II: verboten
    nachArt5Verboten 20271202
      (.echtzeitFernidentifizierung { echtzeitZulaessigFall with ziel := .straftatAnhangII true 3 }) = .ja ∧
    nachArt5Verboten 20271202
      (.echtzeitFernidentifizierung { echtzeitZulaessigFall with ziel := .straftatAnhangII false 10 }) = .ja ∧
    -- Abs. 2 UAbs. 1: Nicht nur Bestätigung der Identität der speziell betroffenen Person → verboten
    nachArt5Verboten 20271202
      (.echtzeitFernidentifizierung
        { echtzeitZulaessigFall with nurBestaetigungIdentitaetBetroffenerPerson := false }) = .ja ∧
    -- Eilfall ohne vorherige Genehmigung (Abs. 3):
    -- `none` (nicht beantragt) → verboten; 24 h + unverzüglich `.ja` → zulässig;
    -- 24 h + unverzüglich `.offen` → `.offen`; 24 h + unverzüglich `.nein` → verboten; 25 h → verboten
    nachArt5Verboten 20271202
      (.echtzeitFernidentifizierung
        { echtzeitZulaessigFall with
          vorherigeGenehmigung := false, dringenderFall := true, eilantragStunden := none }) = .ja ∧
    nachArt5Verboten 20271202
      (.echtzeitFernidentifizierung
        { echtzeitZulaessigFall with
          vorherigeGenehmigung := false, dringenderFall := true,
          eilantragStunden := some 24, antragUnverzueglich := .ja }) = .nein ∧
    nachArt5Verboten 20271202
      (.echtzeitFernidentifizierung
        { echtzeitZulaessigFall with
          vorherigeGenehmigung := false, dringenderFall := true,
          eilantragStunden := some 24, antragUnverzueglich := .offen }) = .offen ∧
    nachArt5Verboten 20271202
      (.echtzeitFernidentifizierung
        { echtzeitZulaessigFall with
          vorherigeGenehmigung := false, dringenderFall := true,
          eilantragStunden := some 24, antragUnverzueglich := .nein }) = .ja ∧
    nachArt5Verboten 20271202
      (.echtzeitFernidentifizierung
        { echtzeitZulaessigFall with
          vorherigeGenehmigung := false, dringenderFall := true,
          eilantragStunden := some 25, antragUnverzueglich := .ja }) = .ja ∧
    -- Abgelehnte Genehmigung (Abs. 3 UAbs. 1 Satz 3): verboten
    nachArt5Verboten 20271202
      (.echtzeitFernidentifizierung { echtzeitZulaessigFall with genehmigungAbgelehnt := true }) = .ja ∧
    -- Dringender Fall ohne vorherige Registrierung (Abs. 2 UAbs. 2 Satz 3): nachgeholt vs. nicht nachgeholt vs. ungeklärt
    nachArt5Verboten 20271202
      (.echtzeitFernidentifizierung
        { echtzeitZulaessigFall with
          registrierungEuDatenbank := false, dringenderFall := true,
          registrierungNachgeholt := some true }) = .nein ∧
    nachArt5Verboten 20271202
      (.echtzeitFernidentifizierung
        { echtzeitZulaessigFall with
          registrierungEuDatenbank := false, dringenderFall := true,
          registrierungNachgeholt := some false }) = .ja ∧
    nachArt5Verboten 20271202
      (.echtzeitFernidentifizierung
        { echtzeitZulaessigFall with
          registrierungEuDatenbank := false, dringenderFall := true,
          registrierungNachgeholt := none }) = .offen ∧
    -- Zeitliche Übergangsfrage Art. 5 Abs. 2 UAbs. 2:
    -- Fehlende EU-Registrierung (Art. 49 gilt ab 2. 8. 2026): vorher `.offen`, ab 2. 8. 2026 `.ja`
    nachArt5Verboten 20260801
      (.echtzeitFernidentifizierung { echtzeitZulaessigFall with registrierungEuDatenbank := false }) = .offen ∧
    nachArt5Verboten 20260802
      (.echtzeitFernidentifizierung { echtzeitZulaessigFall with registrierungEuDatenbank := false }) = .ja ∧
    -- Fehlende Folgenabschätzung (Art. 27 gilt ab 2. 12. 2027): vorher `.offen`, ab 2. 12. 2027 `.ja`
    nachArt5Verboten 20271201
      (.echtzeitFernidentifizierung
        { echtzeitZulaessigFall with grundrechteFolgenabschaetzungArt27 := false }) = .offen ∧
    nachArt5Verboten 20271202
      (.echtzeitFernidentifizierung
        { echtzeitZulaessigFall with grundrechteFolgenabschaetzungArt27 := false }) = .ja ∧
    -- Fehlende nationale Ermächtigung (Abs. 5): verboten
    nachArt5Verboten 20271202
      (.echtzeitFernidentifizierung { echtzeitZulaessigFall with nationaleErmaechtigung := false }) = .ja ∧
    -- Nachgelagerte Pflichten (Abs. 4 und Abs. 3 UAbs. 2 Satz 3): Verletzung macht den Einsatz
    -- nicht rückwirkend zu einer verbotenen Praktik nach Abs. 1 Buchst. h, verletzt aber das
    -- eigenständige Pflichtenprädikat
    nachArt5Verboten 20271202
      (.echtzeitFernidentifizierung { echtzeitZulaessigFall with mitteilungAnBehoerden := false }) = .nein ∧
    echtzeitBiometrieNachgelagertePflichtenErfuellt echtzeitZulaessigFall = true ∧
    echtzeitBiometrieNachgelagertePflichtenErfuellt
      { echtzeitZulaessigFall with mitteilungAnBehoerden := false } = false ∧
    echtzeitBiometrieNachgelagertePflichtenErfuellt
      { echtzeitZulaessigFall with ausschliesslichAufAusgabeGestuetzteNachteiligeEntscheidung := true } = false ∧
    -- Offene Erforderlichkeit/Verhältnismäßigkeit: `.offen`
    nachArt5Verboten 20271202
      (.echtzeitFernidentifizierung
        { echtzeitZulaessigFall with unbedingtErforderlichUndVerhaeltnismaessig := .offen }) = .offen := by
  decide

end EuLawLean.AIAct
