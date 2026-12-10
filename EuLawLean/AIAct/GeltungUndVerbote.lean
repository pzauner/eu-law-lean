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
  27. Juli 2026 (Art. 102 bis 110), 2. August 2026 (allgemeiner Geltungsbeginn, insb. Art. 50
  und Art. 101), 2. Dezember 2026 (Art. 5 Buchst. ba, bb und Abs. 1a, 1b), 2. Dezember 2027
  (Hochrisiko-KI nach Art. 6 Abs. 2 und Anhang III), 2. August 2028 (Hochrisiko-KI nach Art. 6
  Abs. 1 und Anhang I).
* **Art. 2 Abs. 1, 3, 4, 6, 8, 10, 12**: Territorialer und persönlicher Anwendungsbereich
  (Anbieter, Betreiber, Drittlands-Ausgabenverwendung in der Union, Einführer/Händler,
  Produkthersteller, Bevollmächtigte, betroffene Personen) sowie Ausschlüsse (Militär,
  Verteidigung, nationale Sicherheit; Drittlands-Strafverfolgung mit Grundrechtsgarantien;
  alleinige wissenschaftliche Forschung und Entwicklung; vor-marktliche Forschung/Tests außer
  Tests unter Realbedingungen; ausschließlich persönliche, nicht berufliche Betreiber-Nutzung;
  freie und quelloffene Lizenzen mit Rückausnahme für Hochrisiko-KI, Art. 5 und Art. 50).
* **Art. 5 Abs. 1 Buchst. a, b, ba, bb, c, d, e, f, g, h sowie Abs. 1a, 1b, 2 bis 5**:
  Alle verbotenen KI-Praktiken einschließlich der durch VO (EU) 2026/1744 eingefügten Verbote
  nicht einvernehmlicher intimer Inhalte (Buchst. ba) und CSAM-Materialien (Buchst. bb) samt
  deren Eingrenzungen in Abs. 1a und 1b, der Bereichsausnahmen (z. B. medizinische oder
  Sicherheitsgründe bei Buchst. f; Unterstützung menschlicher Bewertung auf objektiven Tatsachen
  bei Buchst. d; rechtmäßig erworbene Datensätze/Strafverfolgung bei Buchst. g) und der engen
  Ausnahmen zur biometrischen Echtzeit-Fernidentifizierung (Buchst. h mit 4-Jahres-Strafmaßgrenze
  und Abs. 2 bis 5 einschließlich 24-Stunden-Eilantragsfrist).

Lesarten:
* `LesartArt2Abs10` zu Art. 2 Abs. 10 (persönliche, nicht berufliche Nutzung):
  `nurBetreiberpflichten` folgt dem Wortlaut („gilt nicht für die Pflichten von Betreibern, die
  natürliche Personen sind …“) und nimmt ausschließlich Betreiberpflichten aus; `vollAusschluss`
  bildet die vereinzelt erwogene weite Lesart ab, die bei ausschließlich privater Nutzung
  auch andere Rollen (etwa private Eigenentwicklung) vollständig ausnimmt.

Nicht modelliert:
* Übergangsbestimmungen für bereits in Verkehr gebrachte KI-Systeme und GPAI-Modelle (Art. 111)
  sowie Sonderregeln für Groß-IT-Systeme in Anhang X (Art. 111 Abs. 1).
* Art. 2 Abs. 2 und Abs. 13 (Teilgeltung bzw. künftige delegierte Rechtsakte zur Begrenzung
  von Pflichten für Anhang-I-Produkte), Art. 2 Abs. 5, 7, 9, 11 (Verhältnis zu DSA, DSGVO,
  Verbraucherschutz und Arbeitsrecht).
* Detaillierte nationale Ermächtigungs-, Verfahrens- und Berichtspflichten zu Art. 5 Abs. 5
  bis 7 sowie die vollständige Subsumtion von Straftaten unter Anhang II oder RL 2011/93/EU
  (diese werden als Eingabeparameter übergeben).
* Tatbestandliche Wertungen unbestimmter Rechtsbegriffe („wesentlich“, „erheblicher Schaden“,
  „ungerechtfertigt oder unverhältnismäßig“, „unbedingt erforderlich“, „zumutbare und
  angemessene technische Sicherheitsmaßnahmen“); diese werden als `Ergebnis` übergeben und
  führen bei `.offen` zu einem offenen Gesamtergebnis.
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

def art2_3 : Zitat := zitat "02024R1689-20260727" "Art. 2 Abs. 3"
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

def art113_allgemein : Zitat := zitat "02024R1689-20260727" "Art. 113"
  "Sie gilt ab dem 2. August 2026."

def art113_a : Zitat := zitat "02024R1689-20260727" "Art. 113 Buchst. a"
  "Die Kapitel I und II gelten ab dem 2. Februar 2025, mit Ausnahme von Artikel 5 Absatz 1 \
  Unterabsatz 1 Buchstaben ba und bb und Artikel 5 Absätze 1a und 1b, die ab dem 2. Dezember 2026 \
  gelten;"

def art113_b : Zitat := zitat "02024R1689-20260727" "Art. 113 Buchst. b"
  "Kapitel III Abschnitt 4, Kapitel V, Kapitel VII und Kapitel XII sowie Artikel 78 gelten ab dem \
  2. August 2025, mit Ausnahme des Artikels 101;"

def art113_c_i : Zitat := zitat "02024R1689-20260727" "Art. 113 Buchst. c"
  "2. Dezember 2027 in Bezug auf KI-Systeme, die gemäß Artikel 6 Absatz 2 und Anhang III als \
  hochriskant eingestuft sind, und"

def art113_c_ii : Zitat := zitat "02024R1689-20260727" "Art. 113 Buchst. c"
  "2. August 2028 in Bezug auf KI-Systeme, die gemäß Artikel 6 Absatz 1 und Anhang I als \
  hochriskant eingestuft sind;"

def art113_d : Zitat := zitat "02024R1689-20260727" "Art. 113 Buchst. d"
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

def art5_1a_a : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1a"
  "Das Inverkehrbringen oder die Inbetriebnahme eines KI-Systems, das Material oder Darbietungen \
  im Sinne von Absatz 1 Unterabsatz 1 Buchstaben ba oder bb generiert oder manipuliert, ist nur \
  verboten, wenn"

def art5_1a_b : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1a"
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

def art5_1_h_iii : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 1 Buchst. h"
  "Aufspüren oder Identifizieren einer Person, die der Begehung einer Straftat verdächtigt wird, \
  zum Zwecke der Durchführung von strafrechtlichen Ermittlungen oder von Strafverfahren oder der \
  Vollstreckung einer Strafe für die in Anhang II aufgeführten Straftaten, die in dem betreffenden \
  Mitgliedstaat nach dessen Recht mit einer Freiheitsstrafe oder einer freiheitsentziehenden \
  Maßregel der Sicherung im Höchstmaß von mindestens vier Jahren bedroht ist."

def art5_2 : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 2"
  "Die Verwendung biometrischer Echtzeit-Fernidentifizierungssysteme in öffentlich zugänglichen \
  Räumen ist nur dann zu gestatten, wenn die Strafverfolgungsbehörde eine Folgenabschätzung im \
  Hinblick auf die Grundrechte gemäß Artikel 27 abgeschlossen und das System gemäß Artikel 49 in \
  der EU-Datenbank registriert hat. In hinreichend begründeten dringenden Fällen kann jedoch mit \
  der Verwendung solcher Systeme zunächst ohne Registrierung in der EU-Datenbank begonnen werden, \
  sofern diese Registrierung unverzüglich erfolgt."

def art5_3 : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 3"
  "In hinreichend begründeten dringenden Fällen kann jedoch mit der Verwendung eines solchen \
  Systems zunächst ohne Genehmigung begonnen werden, sofern eine solche Genehmigung unverzüglich, \
  spätestens jedoch innerhalb von 24 Stunden beantragt wird. Wird eine solche Genehmigung \
  abgelehnt, so wird die Verwendung mit sofortiger Wirkung eingestellt und werden alle Daten sowie \
  die Ergebnisse und Ausgaben dieser Verwendung unverzüglich verworfen und gelöscht."

def art5_4 : Zitat := zitat "02024R1689-20260727" "Art. 5 Abs. 4"
  "Unbeschadet des Absatzes 3 wird jede Verwendung eines biometrischen \
  Echtzeit-Fernidentifizierungssystems in öffentlich zugänglichen Räumen zu Strafverfolgungszwecken \
  der zuständigen Marktüberwachungsbehörde und der nationalen Datenschutzbehörde gemäß den in \
  Absatz 5 genannten nationalen Vorschriften mitgeteilt."

/-! ## Art. 113: Gestaffelter Geltungsbeginn -/

/-- Regelungsbereiche mit unterschiedlichem Geltungsbeginn nach Art. 113 (Fassung 27. 7. 2026). -/
inductive Regelungsbereich where
  /-- Kapitel I und II (ohne Art. 5 Abs. 1 UAbs. 1 Buchst. ba, bb sowie Abs. 1a, 1b): 2. 2. 2025. -/
  | kapitelIundII
  /-- Kapitel III Abschn. 4, Kapitel V (GPAI), VII, XII (ohne Art. 101) sowie Art. 78: 2. 8. 2025. -/
  | gpaiUndSanktionenOhneArt101
  /-- Art. 102 bis 110 (Änderung sektorspezifischer Rechtsakte): 27. 7. 2026. -/
  | art102Bis110
  /-- Allgemeiner Geltungsbeginn (u. a. Art. 50 Transparenz und Art. 101 GPAI-Geldbußen): 2. 8. 2026. -/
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

/-- Lesart zu Art. 2 Abs. 10 (ausschließlich persönliche, nicht berufliche Tätigkeit). -/
inductive LesartArt2Abs10 where
  /-- Wortlaut: nimmt ausschließlich Pflichten von Betreibern (natürlichen Personen) aus. -/
  | nurBetreiberpflichten
  /-- Weite Lesart: schließt die Anwendung auch über reine Betreiberpflichten hinaus aus. -/
  | vollAusschluss
deriving DecidableEq, Repr

/-- Sachverhalt für die Prüfung des Anwendungsbereichs nach Art. 2 Abs. 1, 3, 4, 6, 8, 10 und 12. -/
structure Geltungsfall where
  rolle : Akteursrolle
  /-- Abs. 3: Ausschließlich militärische Zwecke, Verteidigungszwecke oder nationale Sicherheit. -/
  ausschliesslichMilitaerOderNatSicherheit : Bool := false
  /-- Abs. 4: Drittlandsbehörde oder internationale Organisation in der Strafverfolgungs- oder
      Justizzusammenarbeit mit der Union/Mitgliedstaaten. -/
  drittlandStrafverfolgungZusammenarbeit : Bool := false
  /-- Abs. 4: Bietet das Drittland bzw. die internationale Organisation angemessene
      Grundrechtsgarantien? `none`, wenn ungeklärt. -/
  drittlandAngemesseneGarantien : Option Bool := none
  /-- Abs. 6: Eigens für den alleinigen Zweck wissenschaftlicher Forschung und Entwicklung
      entwickelt und in Betrieb genommen. -/
  alleinWissenschaftlicheForschung : Bool := false
  /-- Abs. 8: Forschungs-, Test- und Entwicklungstätigkeit vor Inverkehrbringen/Inbetriebnahme. -/
  vorMarktForschungOderTest : Bool := false
  /-- Abs. 8 Satz 3: Handelt es sich um Tests unter Realbedingungen (nicht ausgeschlossen)? -/
  testUnterRealbedingungen : Bool := false
  /-- Abs. 10: Natürliche Person handelt im Rahmen einer ausschließlich persönlichen und nicht
      beruflichen Tätigkeit. -/
  persoenlichNichtBeruflich : Bool := false
  /-- Abs. 12: Bereitstellung unter freien und quelloffenen Lizenzen. -/
  freieQuelloffeneLizenz : Bool := false
  /-- Abs. 12 Rückausnahme: Als Hochrisiko-KI-System in Verkehr gebracht oder in Betrieb genommen. -/
  istHochrisiko : Bool := false
  /-- Abs. 12 Rückausnahme: Fällt unter Art. 5 (verbotene Praktiken). -/
  faelltUnterArt5 : Bool := false
  /-- Abs. 12 Rückausnahme: Fällt unter Art. 50 (Transparenzpflichten). -/
  faelltUnterArt50 : Bool := false
deriving Repr

/-- Art. 2 Abs. 1, 3, 4, 6, 8, 10 und 12: Fällt der Sachverhalt in den Anwendungsbereich der KI-VO? -/
def imAnwendungsbereich (l : LesartArt2Abs10) (f : Geltungsfall) : Ergebnis :=
  if f.rolle == .keinUnionsbezug then .nein
  else if f.ausschliesslichMilitaerOderNatSicherheit then .nein
  else if f.alleinWissenschaftlicheForschung then .nein
  else if f.vorMarktForschungOderTest && !f.testUnterRealbedingungen then .nein
  else if f.persoenlichNichtBeruflich &&
      (l == .vollAusschluss || f.rolle.istBetreiberrolle) then .nein
  else if f.freieQuelloffeneLizenz &&
      !(f.istHochrisiko || f.faelltUnterArt5 || f.faelltUnterArt50) then .nein
  else if f.drittlandStrafverfolgungZusammenarbeit then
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

/-- Ziel der biometrischen Echtzeit-Fernidentifizierung zu Strafverfolgungszwecken nach Art. 5 Abs. 1 Buchst. h. -/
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

/-- Sachverhalt für die enge Ausnahme nach Art. 5 Abs. 1 Buchst. h und Abs. 2 bis 5. -/
structure EchtzeitBiometrieFall where
  ziel : EchtzeitBiometrieZiel
  /-- Buchst. h & Abs. 2 & Abs. 3 UAbs. 2: Unbedingt erforderlich und verhältnismäßig
      (unbestimmter Rechtsbegriff). -/
  unbedingtErforderlichUndVerhaeltnismaessig : Ergebnis
  /-- Abs. 5: Der Mitgliedstaat hat die Verwendung im nationalen Recht ermächtigt. -/
  nationaleErmaechtigung : Bool
  /-- Abs. 2 UAbs. 2: Grundrechte-Folgenabschätzung nach Art. 27 abgeschlossen. -/
  grundrechteFolgenabschaetzungArt27 : Bool
  /-- Abs. 2 UAbs. 2: Registrierung in der EU-Datenbank nach Art. 49 erfolgt. -/
  registrierungEuDatenbank : Bool
  /-- Abs. 3: Vorherige Genehmigung einer Justiz- oder unabhängigen Verwaltungsbehörde liegt vor. -/
  vorherigeGenehmigung : Bool
  /-- Abs. 2 UAbs. 2 & Abs. 3: Hinreichend begründeter dringender Fall. -/
  dringenderFall : Bool := false
  /-- Abs. 3 Satz 2: Bei dringendem Fall ohne vorherige Genehmigung — binnen wie vieler Stunden
      wurde die Genehmigung beantragt (Höchstfrist: 24 Stunden)? -/
  eilantragStunden : Nat := 0
  /-- Abs. 3 Satz 3: Wurde die nachträgliche Genehmigung abgelehnt? -/
  genehmigungAbgelehnt : Bool := false
  /-- Abs. 4: Mitteilung an Marktüberwachungs- und Datenschutzbehörde erfolgt. -/
  mitteilungAnBehoerden : Bool
  /-- Abs. 3 UAbs. 2 Satz 3: Eine nachteilige Rechtsfolge darf nicht ausschließlich auf der Ausgabe
      des Systems beruhen. -/
  ausschliesslichAufAusgabeGestuetzteNachteiligeEntscheidung : Bool := false
deriving Repr

/-- Prüfung der kumulativen Ausnahmevoraussetzungen nach Art. 5 Abs. 1 Buchst. h und Abs. 2 bis 5.
    Gibt `.ja` zurück, wenn die Ausnahme eingreift (Einsatz zulässig), `.nein`, wenn das Verbot
    greift, und `.offen`, wenn die Erforderlichkeit/Verhältnismäßigkeit offen ist. -/
def echtzeitBiometrieAusnahmeErfuellt (f : EchtzeitBiometrieFall) : Ergebnis :=
  let zielOk : Bool :=
    match f.ziel with
    | .keines => false
    | .opfersucheOderVermisste => true
    | .gefahrLebenOderTerror => true
    | .straftatAnhangII inAnhangII jahre => inAnhangII && decide (jahre ≥ 4)
  let registrierungOk : Bool := f.registrierungEuDatenbank || f.dringenderFall
  let genehmigungOk : Bool :=
    if f.vorherigeGenehmigung then !f.genehmigungAbgelehnt
    else f.dringenderFall && decide (f.eilantragStunden ≤ 24) && !f.genehmigungAbgelehnt
  let formaleVoraussetzungen : Bool :=
    zielOk &&
    f.nationaleErmaechtigung &&
    f.grundrechteFolgenabschaetzungArt27 &&
    registrierungOk &&
    genehmigungOk &&
    f.mitteilungAnBehoerden &&
    !f.ausschliesslichAufAusgabeGestuetzteNachteiligeEntscheidung
  if !formaleVoraussetzungen then .nein
  else f.unbedingtErforderlichUndVerhaeltnismaessig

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
  /-- Buchst. g: Biometrische Kategorisierung zur Ableitung sensibler Merkmale, außer rechtmäßige
      Kennzeichnung oder Filterung von Datensätzen oder Strafverfolgung. -/
  | biometrischeKategorisierungSensibel
      (sensiblesMerkmalAbgeleitet : Bool)
      (rechtmaessigeFilterungOderStrafverfolgung : Bool)
  /-- Buchst. h i. V. m. Abs. 2 bis 5: Biometrische Echtzeit-Fernidentifizierung in öffentlich
      zugänglichen Räumen zu Strafverfolgungszwecken. -/
  | echtzeitFernidentifizierung (fall : EchtzeitBiometrieFall)
deriving Repr

/-- Welcher Geltungsbeginn aus Art. 113 Buchst. a gilt für die jeweilige Praktik nach Art. 5? -/
def praktikRegelungsbereich : PraktikArt5 → Regelungsbereich
  | .intimeInhalteOhneEinwilligung _ _ _ => .art5IntimeInhalteUndCsam
  | .csamMaterial _ _ => .art5IntimeInhalteUndCsam
  | _ => .kapitelIundII

/-- Art. 5 Abs. 1 bis 5 i. V. m. Art. 113 Buchst. a: Ist die beschriebene KI-Praktik am
    `stichtag` nach Art. 5 verboten?
    * `.ja`: Verbot nach Art. 5 greift.
    * `.nein`: Art. 5 verbietet diese Praktik am `stichtag` nicht (unbeschadet anderer
      Unionsrechtsvorschriften nach Art. 5 Abs. 8, etwa DSGVO).
    * `.offen`: Das Ergebnis hängt an einer nicht entschiedenen tatbestandlichen Wertung oder
      nationalem Recht. -/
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
      ergebnisNicht (echtzeitBiometrieAusnahmeErfuellt fall)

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

/-- Art. 2 Abs. 1, 3, 4, 6, 8, 10 und 12: Grundfälle, Ausnahmen, Rückausnahmen und Lesart-Divergenz. -/
theorem art2_anwendungsbereich_beispiele :
    -- Drittlandsanbieter mit Ausgabe in der Union fällt in den Anwendungsbereich (Abs. 1 Buchst. c)
    imAnwendungsbereich .nurBetreiberpflichten
      { rolle := .drittlandAusgabeInUnion false } = .ja ∧
    -- Militär / nationale Sicherheit ausgeschlossen (Abs. 3)
    imAnwendungsbereich .nurBetreiberpflichten
      { rolle := .anbieterInUnion, ausschliesslichMilitaerOderNatSicherheit := true } = .nein ∧
    -- Wissenschaftliche F&E ausgeschlossen (Abs. 6)
    imAnwendungsbereich .nurBetreiberpflichten
      { rolle := .anbieterInUnion, alleinWissenschaftlicheForschung := true } = .nein ∧
    -- Vor-marktliche Tests ausgeschlossen, außer Tests unter Realbedingungen (Abs. 8)
    imAnwendungsbereich .nurBetreiberpflichten
      { rolle := .anbieterInUnion, vorMarktForschungOderTest := true,
        testUnterRealbedingungen := false } = .nein ∧
    imAnwendungsbereich .nurBetreiberpflichten
      { rolle := .anbieterInUnion, vorMarktForschungOderTest := true,
        testUnterRealbedingungen := true } = .ja ∧
    -- Drittlands-Strafverfolgung: bei ungeklärten Garantien `.offen` (Abs. 4)
    imAnwendungsbereich .nurBetreiberpflichten
      { rolle := .drittlandAusgabeInUnion true,
        drittlandStrafverfolgungZusammenarbeit := true,
        drittlandAngemesseneGarantien := none } = .offen ∧
    imAnwendungsbereich .nurBetreiberpflichten
      { rolle := .drittlandAusgabeInUnion true,
        drittlandStrafverfolgungZusammenarbeit := true,
        drittlandAngemesseneGarantien := some true } = .nein ∧
    -- Persönliche, nicht berufliche Nutzung: Betreiber ausgenommen (Abs. 10), Lesart-Divergenz bei Anbieter
    imAnwendungsbereich .nurBetreiberpflichten
      { rolle := .betreiberInUnion, persoenlichNichtBeruflich := true } = .nein ∧
    imAnwendungsbereich .nurBetreiberpflichten
      { rolle := .anbieterInUnion, persoenlichNichtBeruflich := true } = .ja ∧
    imAnwendungsbereich .vollAusschluss
      { rolle := .anbieterInUnion, persoenlichNichtBeruflich := true } = .nein ∧
    -- Open-Source-Ausnahme (Abs. 12): ausgenommen, außer bei Hochrisiko, Art. 5 oder Art. 50
    imAnwendungsbereich .nurBetreiberpflichten
      { rolle := .anbieterInUnion, freieQuelloffeneLizenz := true } = .nein ∧
    imAnwendungsbereich .nurBetreiberpflichten
      { rolle := .anbieterInUnion, freieQuelloffeneLizenz := true, istHochrisiko := true } = .ja ∧
    imAnwendungsbereich .nurBetreiberpflichten
      { rolle := .anbieterInUnion, freieQuelloffeneLizenz := true, faelltUnterArt5 := true } = .ja ∧
    imAnwendungsbereich .nurBetreiberpflichten
      { rolle := .anbieterInUnion, freieQuelloffeneLizenz := true, faelltUnterArt50 := true } = .ja := by
  decide

/-- Struktursatz zu Art. 2 Abs. 12: Freie und quelloffene Lizenzen befreien nicht von Art. 5,
    Hochrisiko-Anforderungen oder Art. 50, wenn kein anderer Ausschlussgrund vorliegt. -/
theorem art2_12_opensource_befreit_nicht_bei_art5_hochrisiko_art50
    (l : LesartArt2Abs10) (hr a5 a50 : Bool) (h : hr = true ∨ a5 = true ∨ a50 = true) :
    imAnwendungsbereich l
      { rolle := .anbieterInUnion, freieQuelloffeneLizenz := true,
        istHochrisiko := hr, faelltUnterArt5 := a5, faelltUnterArt50 := a50 } = .ja := by
  rcases h with rfl | rfl | rfl <;> cases l <;> simp [imAnwendungsbereich]

/-- Referenzfall für eine zulässige Ausnahme bei biometrischer Echtzeit-Fernidentifizierung
    (Art. 5 Abs. 1 Buchst. h Ziff. iii, Abs. 2 bis 5). -/
def echtzeitZulaessigFall : EchtzeitBiometrieFall where
  ziel := .straftatAnhangII true 4
  unbedingtErforderlichUndVerhaeltnismaessig := .ja
  nationaleErmaechtigung := true
  grundrechteFolgenabschaetzungArt27 := true
  registrierungEuDatenbank := true
  vorherigeGenehmigung := true
  mitteilungAnBehoerden := true

/-- Art. 5: Grenzwerte, Bereichsausnahmen, neue Verbote ab 2. 12. 2026 und `.offen`-Wertungen. -/
theorem art5_verbote_grenzfaelle :
    -- Buchst. a: Stichtag 2. 2. 2025 beidseitig und offene Schadenswertung
    nachArt5Verboten 20250201 (.manipulation true .ja .ja) = .nein ∧
    nachArt5Verboten 20250202 (.manipulation true .ja .ja) = .ja ∧
    nachArt5Verboten 20250202 (.manipulation true .ja .offen) = .offen ∧
    -- Buchst. b: Vulnerabilität
    nachArt5Verboten 20250202 (.vulnerabilitaet true .ja .ja) = .ja ∧
    nachArt5Verboten 20250202 (.vulnerabilitaet true .nein .ja) = .nein ∧
    -- Buchst. ba & Abs. 1a, 1b: Stichtag 2. 12. 2026 beidseitig und Ausnahmen
    nachArt5Verboten 20261201
      (.intimeInhalteOhneEinwilligung false false (.verwendung true)) = .nein ∧
    nachArt5Verboten 20261202
      (.intimeInhalteOhneEinwilligung false false (.verwendung true)) = .ja ∧
    nachArt5Verboten 20261202
      (.intimeInhalteOhneEinwilligung true false (.verwendung true)) = .nein ∧
    nachArt5Verboten 20261202
      (.intimeInhalteOhneEinwilligung false true (.verwendung true)) = .nein ∧
    nachArt5Verboten 20261202
      (.intimeInhalteOhneEinwilligung false false (.inverkehrOderInbetrieb false .ja .offen)) = .offen ∧
    -- Buchst. bb: CSAM mit nationaler Rechtfertigung `.offen` / `.nein` / `.ja`
    nachArt5Verboten 20261202
      (.csamMaterial (some false) (.verwendung true)) = .ja ∧
    nachArt5Verboten 20261202
      (.csamMaterial (some true) (.verwendung true)) = .nein ∧
    nachArt5Verboten 20261202
      (.csamMaterial none (.verwendung true)) = .offen ∧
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
    -- Buchst. g: Biometrische Kategorisierung sensibler Merkmale mit Ausnahme
    nachArt5Verboten 20250202 (.biometrischeKategorisierungSensibel true false) = .ja ∧
    nachArt5Verboten 20250202 (.biometrischeKategorisierungSensibel true true) = .nein := by
  decide

/-- Art. 5 Abs. 1 Buchst. h und Abs. 2 bis 5: 4-Jahres-Grenze (Ziff. iii), 24-Stunden-Eilfrist
    (Abs. 3) sowie zwingende Schutzvorkehrungen. -/
theorem art5_echtzeit_biometrie_grenzen :
    -- Alle Voraussetzungen erfüllt (4 Jahre Höchststrafe): nicht verboten
    nachArt5Verboten 20250202 (.echtzeitFernidentifizierung echtzeitZulaessigFall) = .nein ∧
    -- 3 Jahre Höchststrafe (< 4): verboten
    nachArt5Verboten 20250202
      (.echtzeitFernidentifizierung { echtzeitZulaessigFall with ziel := .straftatAnhangII true 3 }) = .ja ∧
    -- Eilfall ohne vorherige Genehmigung: Antrag nach 24 h zulässig, nach 25 h verboten
    nachArt5Verboten 20250202
      (.echtzeitFernidentifizierung
        { echtzeitZulaessigFall with
          vorherigeGenehmigung := false, dringenderFall := true, eilantragStunden := 24 }) = .nein ∧
    nachArt5Verboten 20250202
      (.echtzeitFernidentifizierung
        { echtzeitZulaessigFall with
          vorherigeGenehmigung := false, dringenderFall := true, eilantragStunden := 25 }) = .ja ∧
    -- Fehlende nationale Ermächtigung (Abs. 5): verboten
    nachArt5Verboten 20250202
      (.echtzeitFernidentifizierung { echtzeitZulaessigFall with nationaleErmaechtigung := false }) = .ja ∧
    -- Fehlende Mitteilung an Behörden (Abs. 4): verboten
    nachArt5Verboten 20250202
      (.echtzeitFernidentifizierung { echtzeitZulaessigFall with mitteilungAnBehoerden := false }) = .ja ∧
    -- Offene Erforderlichkeit/Verhältnismäßigkeit: `.offen`
    nachArt5Verboten 20250202
      (.echtzeitFernidentifizierung
        { echtzeitZulaessigFall with unbedingtErforderlichUndVerhaeltnismaessig := .offen }) = .offen := by
  decide

end EuLawLean.AIAct
