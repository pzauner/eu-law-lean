import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Plattformarbeit-Richtlinie: Geltungsbereich, Begriffe, Vermittler und Beschäftigungsvermutung (Art. 1–6, Art. 29–32 RL (EU) 2024/2831)

Rechtsakt: Richtlinie (EU) 2024/2831 des Europäischen Parlaments und des Rates vom 23. Oktober 2024
zur Verbesserung der Arbeitsbedingungen in der Plattformarbeit (ABl. L, 2024/2831 vom
11. 11. 2024, ELI: `http://data.europa.eu/eli/dir/2024/2831/oj`).

Fassung: Amtliche deutsche Amtsblatt-Erstfassung vom **11. 11. 2024** (`32024L2831`).

Berichtigungs- und Konsolidierungsprüfung (CELLAR-SPARQL):
* Für die deutsche Fassung liegen weder Konsolidierungen noch Amtsblatt-Berichtigungen vor.
* Die einzige existierende Berichtigung **`32024L2831R(01)`** (ABl. L, 2025/90196 vom 28. 2. 2025)
  und die darauf beruhende Konsolidierung `02024L2831-20241111` betreffen ausschließlich die
  englische (`ENG`) und maltesische (`MLT`) Sprachfassung zu **Art. 2 Abs. 1 Buchst. g** (in der
  englischen Erstfassung war der zweite Satzteil *„representatives of persons performing platform
  work other than platform workers;“* versehentlich abgeschnitten worden; die deutsche und
  französische Erstfassung waren bereits vollständig).

Modelliert:
* **Art. 29, 30, 31 und 32 (Stichtage und zeitlicher Rahmen):**
  - Veröffentlichung im Amtsblatt am `11. 11. 2024` (`20241111`), Inkrafttreten am 20. Tag danach
    am **`1. Dezember 2024`** (`20241201`, Art. 31);
  - Umsetzungsstichtag am **`2. Dezember 2026`** (`20261202`, Art. 29 Abs. 1) einschließlich
    Übertragbarkeit der Durchführung auf die Sozialpartner auf gemeinsamen Antrag (Art. 29 Abs. 4);
  - Überprüfungsstichtag der Kommission am **`2. Dezember 2029`** (`20291202`, Art. 30).
* **Art. 1 und Art. 2 (Räumlicher, sachlicher und persönlicher Anwendungsbereich):**
  - Räumliche Marktortanknüpfung (Art. 1 Abs. 3): erfasst alle digitalen Arbeitsplattformen, die
    in der Union geleistete Plattformarbeit organisieren, unabhängig vom Ort ihrer Niederlassung
    oder vom ansonsten anwendbaren Recht;
  - Die vier kumulativen Kriterien der „digitalen Arbeitsplattform“ (Art. 2 Abs. 1 Buchst. a
    Ziff. i–iv) sowie die Bereichsausnahmen nach Art. 2 Abs. 2 (Hauptzweck Nutzung/Angebot von
    Gütern wie kurzfristige Unterkunftsvermietung, privater Warenweiterverkauf) und ErwG 20
    (bloße Auflistungs- oder Aggregationsportale ohne Arbeitsorganisation, Freiwilligentätigkeit);
  - Systematische Zweiteilung des persönlichen Anwendungsbereichs nach **Art. 1 Abs. 2**:
    arbeitsrechtliche Schutzvorschriften (Art. 12–14, Art. 16) gelten ausschließlich für
    *Plattformbeschäftigte* (Art. 2 Abs. 1 Buchst. d), während Statusbestimmung (Kapitel II),
    Datenschutz- und algorithmisches Management (Art. 7–11), Transparenz (Art. 17) und
    Rechtsbehelfe (Art. 18–23) für **alle Plattformarbeit leistenden Personen einschließlich
    Selbstständiger ohne Arbeitsverhältnis** gelten (Art. 1 Abs. 2 UAbs. 2, Art. 2 Abs. 1
    Buchst. c).
* **Art. 3 (Vermittler und Unterauftragsketten — Vertragsstruktur-Invarianz):**
  - Gleichstellung von Personen, die Plattformarbeit über Vermittler oder Unterauftragsketten
    (Art. 2 Abs. 1 Buchst. e) leisten, mit Personen in unmittelbarem Vertragsverhältnis zur
    digitalen Arbeitsplattform (formalisiert als Invarianz des Schutzumfangs gegenüber der
    Vertragsstruktur; nationale Mechanismen wie gesamtschuldnerische Haftung sind nicht modelliert).
* **Art. 4 und Art. 5 (Bestimmung des korrekten Beschäftigungsstatus und gesetzliche Vermutung):**
  - Grundsatz des **Vorrangs der Tatsachen** (Art. 4 Abs. 2 i. V. m. ErwG 27): formalisiert als
    Invarianz des Art.-5-Vermutungsergebnisses gegenüber der vertraglichen Bezeichnung als
    „Selbstständiger“ (eine eigenständige materielle Statusprüfung anhand der tatsächlichen
    Arbeitsleistung nach nationalem Recht und EuGH-Rechtsprechung wird nicht modelliert, sondern
    über den Parameter `tatsachenSteuerungUndKontrolle` abgebildet);
  - Widerlegbare **gesetzliche Beschäftigungsvermutung** bei Tatsachen, die auf Steuerung und
    Kontrolle hindeuten, mit **Beweislastumkehr zulasten der digitalen Arbeitsplattform**
    (Art. 5 Abs. 1–2);
  - **Sachliche Bereichsspaltung** (Art. 5 Abs. 3 UAbs. 2): verpflichtende Geltung in allen
    einschlägigen Verwaltungs- und Gerichtsverfahren zur Statusbestimmung, aber **ausdrückliche
    Ausnahme für Steuer-, Straf- und Sozialversicherungsverfahren** (dort bloße mitgliedstaatliche
    Option nach nationalem Recht; bei unbekannter nationaler Rechtslage `none` → `.offen`);
  - Einleitungsbefugnis der betroffenen Personen, ihrer Vertreter und der zuständigen Behörden
    (Art. 5 Abs. 4–5);
  - **Zeitliches Nichtrückwirkungs-Cliff** (Art. 5 Abs. 6 i. V. m. ErwG 33): auch bei vor dem
    `2. Dezember 2026` eingegangenen und an diesem Tag noch bestehenden Vertragsverhältnissen gilt
    die gesetzliche Vermutung strikt erst für Zeiträume **ab dem `2. Dezember 2026`**.
* **Art. 6 (Rahmen für unterstützende Maßnahmen):**
  - Pflichtbausteine (Buchst. a–d) als kumulative Checkliste (`rahmenKonformArt6`).

Modellabdeckung:
* **Mit Entscheidungsfunktionen und Beweisen formalisiert:** Art. 1 Abs. 2–3, Art. 2 Abs. 1 Buchst. a
  und Abs. 2, Art. 5 Abs. 1–6 (zeitlicher/verfahrensrechtlicher Anwendungsbereich, Vermutungswirkung,
  Widerlegung, Einleitungsbefugnis), Art. 6 (Checkliste), Art. 29 Abs. 1, Art. 30, Art. 31.
* **Als Invarianz- bzw. Teilregel oder wörtliches Zitat abgebildet:** Art. 1 Abs. 1, Art. 2 Abs. 1
  Buchst. b–i, Art. 3 (Vertragsstruktur-Invarianz), Art. 4 (Vertragsbezeichnungs-Invarianz im
  Rahmen des Art. 5), Art. 29 Abs. 4 (in `DurchsetzungUndCrossActBruecken.lean` bei Art. 28
  verwendet), Art. 32.

Nicht modelliert:
* Mitgliedstaatliche Konkretisierungen des Arbeitnehmerbegriffs und der Indikatoren für „Steuerung
  und Kontrolle“ nach nationalem Recht, Tarifverträgen, Gepflogenheiten und EuGH-Rechtsprechung
  (Art. 4 Abs. 1, Art. 5 Abs. 1, ErwG 28 mit Verweis u. a. auf *Lawrie-Blum*, *Allonby*, *FNV
  Kunsten*, *Yodel*): ob solche Tatsachen vorliegen oder die Widerlegung gelingt, wird ehrlich als
  Parameter übergeben.
* Einzelheiten nationaler Systeme gesamtschuldnerischer Haftung von Plattform und Vermittler
  (Art. 3 Satz 2) sowie Bestimmung der konkret verantwortlichen Arbeitgeberpartei (Art. 4 Abs. 3).
* Einzelheiten der Richtlinie 2008/104/EG über Leiharbeit (ErwG 26) und der Richtlinie (EU)
  2019/1152 für Zeiträume vor dem 2. Dezember 2026 (ErwG 33).
-/

namespace EuLawLean.Plattformarbeit

open EuLawLean

/-- Richtlinie (EU) 2024/2831 (Plattformarbeit-Richtlinie). -/
def plattformarbeitRL : Rechtsakt where
  celex := "32024L2831"
  kurz := "Plattformarbeit-RL"
  titel := "Richtlinie (EU) 2024/2831 zur Verbesserung der Arbeitsbedingungen in der Plattformarbeit"
  fassung := "Amtliche deutsche Amtsblatt-Erstfassung vom 11. 11. 2024 (ABl. L, 2024/2831; Berichtigung 32024L2831R(01) vom 28. 2. 2025 betrifft ausschließlich ENG/MLT zu Art. 2 Abs. 1 Buchst. g)"

/-- Kalenderdatum im ISO-Format `JJJJMMTT` (z. B. `20261202` = 2. Dezember 2026). -/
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

/-- Umwandlung einer optionalen Sachverhaltsklärung in `Ergebnis` (`none` → `.offen`). -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

theorem ergebnisUnd_eq_ja (a b : Ergebnis) :
    ergebnisUnd a b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> simp [ergebnisUnd]

theorem ergebnisOder_eq_ja (a b : Ergebnis) :
    ergebnisOder a b = .ja ↔ a = .ja ∨ b = .ja := by
  cases a <;> cases b <;> simp [ergebnisOder]

theorem ergebnisNicht_involutive (a : Ergebnis) :
    ergebnisNicht (ergebnisNicht a) = a := by
  cases a <;> rfl

/-! ## Wörtliche Zitate (`32024L2831`) -/

def art1_1 : Zitat := zitat "32024L2831" "Art. 1 Abs. 1"
  "Zweck dieser Richtlinie ist es, die Arbeitsbedingungen und den Schutz personenbezogener Daten \
  in der Plattformarbeit zu verbessern, indem a) Maßnahmen zur Erleichterung der Bestimmung des \
  korrekten Beschäftigungsstatus von Personen, die Plattformarbeit leisten, eingeführt werden, \
  b) die Transparenz, Fairness, Aufsicht durch Menschen, Sicherheit und Rechenschaft beim \
  algorithmischen Management bei Plattformarbeit gefördert werden und c) die Transparenz bei \
  Plattformarbeit, auch in grenzüberschreitenden Situationen, verbessert wird."

def art1_2 : Zitat := zitat "32024L2831" "Art. 1 Abs. 2"
  "In dieser Richtlinie werden die Mindestrechte festgelegt, die auf jede Person, die \
  Plattformarbeit in der Union leistet und die nach den Rechtsvorschriften, Kollektiv- bzw. \
  Tarifverträgen oder Gepflogenheiten der Mitgliedstaaten einen Arbeitsvertrag hat oder in einem \
  Arbeitsverhältnis steht bzw. bei der nach der Beurteilung des Sachverhaltes vom Bestehen eines \
  Arbeitsvertrags oder eines Arbeitsverhältnisses ausgegangen werden kann, Anwendung finden, wobei \
  die Rechtsprechung des Gerichtshofs zu berücksichtigen ist. Mit dieser Richtlinie werden auch \
  Vorschriften festgelegt, mit denen der Schutz natürlicher Personen im Zusammenhang mit der \
  Verarbeitung ihrer personenbezogenen Daten verbessert wird, indem Maßnahmen zum algorithmischen \
  Management vorgesehen werden, die für Personen gelten, die in der Union Plattformarbeit leisten, \
  einschließlich derjenigen, die weder über einen Arbeitsvertrag verfügen noch in einem \
  Arbeitsverhältnis stehen."

def art1_3 : Zitat := zitat "32024L2831" "Art. 1 Abs. 3"
  "Diese Richtlinie gilt für digitale Arbeitsplattformen, die in der Union geleistete \
  Plattformarbeit organisieren, unabhängig vom Ort ihrer Niederlassung oder von dem ansonsten \
  anwendbaren Recht."

def art2_1_a : Zitat := zitat "32024L2831" "Art. 2 Abs. 1 Buchst. a"
  "„digitale Arbeitsplattform“ eine natürliche oder juristische Person, die eine Dienstleistung \
  erbringt, die alle folgenden Anforderungen erfüllt: i) Sie wird zumindest teilweise auf \
  elektronischem Wege, z. B. über eine Website oder eine mobile Anwendung, aus der Ferne \
  bereitgestellt; ii) sie wird auf Verlangen eines Empfängers der Dienstleistung erbracht; iii) sie \
  umfasst als notwendigen und wesentlichen Bestandteil die Organisation der von Einzelpersonen \
  entgeltlich geleisteten Arbeit, unabhängig davon, ob diese Arbeit online oder an einem bestimmten \
  Ort ausgeführt wird; iv) sie geht mit dem Einsatz automatisierter Beobachtungssysteme oder \
  automatisierter Entscheidungssysteme einher;"

def art2_1_b_bis_d : Zitat := zitat "32024L2831" "Art. 2 Abs. 1 Buchst. b–d"
  "„Plattformarbeit“ Arbeit, die über eine digitale Arbeitsplattform organisiert und in der Union \
  von einer Einzelperson auf der Grundlage eines Vertragsverhältnisses zwischen der digitalen \
  Arbeitsplattform oder einem Vermittler und der Einzelperson ausgeführt wird, unabhängig davon, ob \
  ein Vertragsverhältnis zwischen der Einzelperson oder einem Vermittler und dem Empfänger der \
  Dienstleistung besteht; c) „Person, die Plattformarbeit leistet“ oder „Plattformarbeit leistende \
  Person“, eine Einzelperson, die Plattformarbeit leistet, unabhängig davon, welcher Art das \
  Vertragsverhältnis ist oder wie die beteiligten Parteien dieses Verhältnis bezeichnen; d) \
  „Plattformbeschäftigter“ jede Person, die Plattformarbeit leistet und nach den \
  Rechtsvorschriften, Kollektiv- bzw. Tarifverträgen oder Gepflogenheiten der Mitgliedstaaten einen \
  Arbeitsvertrag hat oder als in einem Arbeitsverhältnis stehend gilt, wobei die Rechtsprechung des \
  Gerichtshofs zu berücksichtigen ist;"

def art2_1_e_bis_g : Zitat := zitat "32024L2831" "Art. 2 Abs. 1 Buchst. e–g"
  "„Vermittler“ eine natürliche oder juristische Person, die — für die Zwecke der Bereitstellung \
  von Plattformarbeit für oder über eine digitale Arbeitsplattform — i) ein Vertragsverhältnis mit \
  dieser digitalen Arbeitsplattform und ein Vertragsverhältnis mit der Plattformarbeit leistenden \
  Person begründet, oder ii) sich in einer Unterauftragskette zwischen dieser digitalen \
  Arbeitsplattform und der Plattformarbeit leistenden Person befindet; f) „Arbeitnehmervertreter“ \
  die Vertreter der Plattformbeschäftigten, wie Gewerkschaften und Vertreter, die von den \
  Plattformbeschäftigten im Einklang mit den nationalen Rechtsvorschriften und Gepflogenheiten frei \
  gewählt werden; g) „Vertreter von Personen, die Plattformarbeit leisten“ Arbeitnehmervertreter \
  und, soweit in den nationalen Rechtsvorschriften und Gepflogenheiten vorgesehen, Vertreter von \
  Personen, die Plattformarbeit leisten, bei denen es sich nicht um Plattformbeschäftigte handelt;"

def art2_1_h_bis_i : Zitat := zitat "32024L2831" "Art. 2 Abs. 1 Buchst. h–i"
  "„automatisierte Beobachtungssysteme“ Systeme, die zur Kontrolle, Beobachtung oder Bewertung \
  durch elektronische Hilfsmittel der Arbeitsleistung von Personen, die Plattformarbeit leisten, \
  oder der Tätigkeiten, die innerhalb der Arbeitsumgebung ausgeführt werden, einschließlich durch \
  Erhebung personenbezogener Daten, eingesetzt werden oder diese unterstützen; i) „automatisierte \
  Entscheidungssysteme“ Systeme, die eingesetzt werden, um durch elektronische Hilfsmittel \
  Entscheidungen zu treffen oder zu unterstützen, die sich erheblich auf Personen, die \
  Plattformarbeit leisten, einschließlich der Arbeitsbedingungen von Plattformbeschäftigten, \
  auswirken, insbesondere Entscheidungen, die sich auf ihre Einstellung, ihren Zugang zu den \
  Arbeitsaufträgen und deren Organisation, ihr Entgelt, einschließlich der Preisgestaltung \
  einzelner Aufträge, ihre Sicherheit und ihre Gesundheit, ihre Arbeitszeit, ihren Zugang zu \
  Fortbildung, ihre Beförderung oder Maßnahmen gleicher Wirkung und ihren vertraglichen Status, \
  einschließlich der Beschränkung, Aussetzung oder Beendigung ihres Kontos, auswirken."

def art2_2 : Zitat := zitat "32024L2831" "Art. 2 Abs. 2"
  "Die Definition des Begriffs „digitale Arbeitsplattformen“ in Absatz 1 Buchstabe a schließt \
  Anbieter von Dienstleistungen, deren Hauptzweck in der Nutzung oder im Angebot von Gütern besteht \
  oder über die Einzelpersonen privat Waren weiterverkaufen können, nicht ein."

def art3_zitat : Zitat := zitat "32024L2831" "Art. 3"
  "Die Mitgliedstaaten ergreifen geeignete Maßnahmen, um sicherzustellen, dass in Fällen, in denen \
  digitale Arbeitsplattformen Vermittler einsetzen, Personen, die Plattformarbeit leisten und ein \
  Vertragsverhältnis mit einem Vermittler haben, denselben Schutz gemäß dieser Richtlinie genießen \
  wie jene, die in einem unmittelbaren Vertragsverhältnis mit einer digitalen Arbeitsplattform \
  stehen. Zu diesem Zweck ergreifen die Mitgliedstaaten im Einklang mit den nationalen \
  Rechtsvorschriften und Gepflogenheiten Maßnahmen, um geeignete Mechanismen zu schaffen, zu denen \
  gegebenenfalls Systeme der gesamtschuldnerischen Haftung gehören."

def art4_1_bis_3 : Zitat := zitat "32024L2831" "Art. 4 Abs. 1–3"
  "(1) Die Mitgliedstaaten halten geeignete und wirksame Verfahren bereit, mit denen die korrekte \
  Bestimmung des korrekten Beschäftigungsstatus von Personen, die Plattformarbeit leisten, \
  überprüft und gewährleistet wird, um — unter Berücksichtigung der Rechtsprechung des Gerichtshofs \
  — feststellen zu können, ob ein Arbeitsverhältnis besteht, wie es in den Rechtsvorschriften, \
  Kollektiv- bzw. Tarifverträgen oder gemäß den Gepflogenheiten der Mitgliedstaaten bestimmt ist, \
  einschließlich über die Anwendung der gesetzlichen Vermutung eines Arbeitsverhältnisses gemäß \
  Artikel 5. (2) Die Feststellung, ob ein Arbeitsverhältnis besteht, stützt sich in erster Linie \
  auf die Tatsachen, die sich auf die tatsächliche Arbeitsleistung beziehen, einschließlich des \
  Einsatzes automatisierter Beobachtungssysteme oder automatisierter Entscheidungssysteme bei der \
  Organisation der Plattformarbeit, unabhängig davon, wie das Verhältnis in einer eventuell \
  zwischen den beteiligten Parteien geschlossenen vertraglichen Vereinbarung bezeichnet wird. \
  (3) Wird das Bestehen eines Arbeitsverhältnisses festgestellt, so ist nach der nationalen \
  Rechtsordnung eindeutig anzugeben, welche Partei oder Parteien für die Pflichten des Arbeitgebers \
  die Verantwortung übernimmt bzw. übernehmen."

def art5_1_bis_2 : Zitat := zitat "32024L2831" "Art. 5 Abs. 1–2"
  "(1) Es wird gesetzlich vermutet, dass das Vertragsverhältnis zwischen einer digitalen \
  Arbeitsplattform und einer Person, die Plattformarbeit über diese Plattform leistet, ein \
  Arbeitsverhältnis ist, wenn gemäß den nationalen Rechtsvorschriften, Kollektiv- bzw. \
  Tarifverträgen oder den Gepflogenheiten der Mitgliedstaaten und unter Berücksichtigung der \
  Rechtsprechung des Gerichtshofs Tatsachen, die auf Steuerung und Kontrolle hindeuten, vorliegen. \
  Möchte die digitale Arbeitsplattform die gesetzliche Vermutung widerlegen, hat sie zu beweisen, \
  dass das betreffende Vertragsverhältnis kein Arbeitsverhältnis im Sinne der in den \
  Mitgliedstaaten geltenden Rechtsvorschriften, Kollektiv- bzw. Tarifverträge oder Gepflogenheiten \
  ist, wobei die Rechtsprechung des Gerichtshofs zu berücksichtigen ist. (2) Für die Zwecke des \
  Absatzes 1 legen die Mitgliedstaaten eine wirksame widerlegbare gesetzliche Vermutung eines \
  Arbeitsverhältnisses fest, die eine Verfahrenserleichterung zugunsten von Personen, die \
  Plattformarbeit leisten, darstellt. Ferner stellen die Mitgliedstaaten sicher, dass die \
  gesetzliche Vermutung nicht dazu führt, dass die Belastung von Personen, die Plattformarbeit \
  leisten, oder von ihren Vertretern durch Anforderungen im Verfahren zur Bestimmung ihres \
  korrekten Beschäftigungsstatus erhöht wird."

def art5_3_bis_6 : Zitat := zitat "32024L2831" "Art. 5 Abs. 3–6"
  "(3) Die in diesem Artikel festgelegte gesetzliche Vermutung gilt in allen einschlägigen \
  Verwaltungs- oder Gerichtsverfahren, wenn es um die Bestimmung des korrekten Beschäftigungsstatus \
  der Person geht, die Plattformarbeit leistet. Die gesetzliche Vermutung gilt nicht in Steuer-, \
  Straf- oder Sozialversicherungsverfahren. Die Mitgliedstaaten können jedoch die gesetzliche \
  Vermutung in diesen Verfahren nach nationalem Recht anwenden. (4) Personen, die Plattformarbeit \
  leisten, und — im Einklang mit den nationalen Rechtsvorschriften und Gepflogenheiten — ihre \
  Vertreter haben das Recht, das in Absatz 3 Unterabsatz 1 genannte Verfahren zur Bestimmung des \
  korrekten Beschäftigungsstatus der Person, die Plattformarbeit leistet, einzuleiten. (5) Ist eine \
  zuständige nationale Behörde der Auffassung, dass eine Person, die Plattformarbeit leistet, \
  möglicherweise falsch eingestuft ist, so leitet sie im Einklang mit den nationalen \
  Rechtsvorschriften und Gepflogenheiten geeignete Maßnahmen oder Verfahren ein, um den korrekten \
  Beschäftigungsstatus dieser Person zu bestimmen. (6) Bei Vertragsverhältnissen, die vor dem \
  2. Dezember 2026 eingegangen wurden und an diesem Tag noch bestehen, gilt die in diesem Artikel \
  vorgesehene gesetzliche Vermutung nur für den Zeitraum ab diesem Tag."

def art6_zitat : Zitat := zitat "32024L2831" "Art. 6"
  "Die Mitgliedstaaten legen einen Rahmen für die unterstützenden Maßnahmen fest, um die wirksame \
  Umsetzung und die Einhaltung der gesetzlichen Vermutung zu gewährleisten. Sie müssen insbesondere \
  a) geeignete Leitlinien für digitale Arbeitsplattformen, Personen, die Plattformarbeit leisten, \
  und die Sozialpartner entwickeln, einschließlich in Form von konkreten und praktischen \
  Empfehlungen, damit diese die gesetzliche Vermutung verstehen und umsetzen können, auch in Bezug \
  auf die Verfahren zur Widerlegung dieser Vermutung; b) im Einklang mit den nationalen \
  Rechtsvorschriften und Gepflogenheiten für die zuständigen nationalen Behörden Leitlinien \
  aufstellen und geeignete Verfahren festlegen, einschließlich zur Zusammenarbeit zwischen den \
  zuständigen nationalen Behörden, damit diese digitale Arbeitsplattformen, die die Vorschriften \
  zur korrekten Bestimmung des korrekten Beschäftigungsstatus der Personen, die Plattformarbeit \
  leisten, nicht einhalten, proaktiv ermitteln, erfassen und verfolgen können; c) wirksame \
  Kontrollen und Überprüfungen, die von den zuständigen nationalen Behörden im Einklang mit den \
  nationalen Rechtsvorschriften oder Gepflogenheiten durchgeführt werden, vorsehen und insbesondere \
  gegebenenfalls Kontrollen und Überprüfungen auf bestimmten digitalen Arbeitsplattformen vorsehen, \
  bei denen das Vorliegen eines Arbeitsverhältnisses zwischen der Plattform und einer Person, die \
  Plattformarbeit leistet, von einer nationalen zuständigen Behörde festgestellt wurde, wobei \
  sicherzustellen ist, dass diese Kontrollen und Überprüfungen verhältnismäßig und \
  nichtdiskriminierend sind; d) geeignete Schulungen für die nationalen zuständigen Behörden \
  bereitstellen und sicherstellen, dass Fachkenntnisse im Bereich des algorithmischen Managements \
  vorhanden sind, um diese Behörden in die Lage zu versetzen, die in Buchstabe b aufgeführten \
  Aufgaben wahrzunehmen."

def art29_1 : Zitat := zitat "32024L2831" "Art. 29 Abs. 1"
  "(1) Die Mitgliedstaaten setzen die Rechts- und Verwaltungsvorschriften in Kraft, die erforderlich \
  sind, um dieser Richtlinie bis zum 2. Dezember 2026 nachzukommen. Sie setzen die Kommission \
  unverzüglich davon in Kenntnis."

def art29_4 : Zitat := zitat "32024L2831" "Art. 29 Abs. 4"
  "Die Mitgliedstaaten können den Sozialpartnern die Durchführung dieser Richtlinie übertragen, \
  wenn die Sozialpartner dies gemeinsam beantragen und sofern die Mitgliedstaaten alle \
  erforderlichen Maßnahmen treffen, um jederzeit gewährleisten zu können, dass die mit dieser \
  Richtlinie angestrebten Ergebnisse erzielt werden."

def art30_zitat : Zitat := zitat "32024L2831" "Art. 30"
  "Nach Anhörung der Mitgliedstaaten und der Sozialpartner auf Unionsebene sowie wichtiger \
  Interessenträger wie auch unter Berücksichtigung der Auswirkungen auf KMU, einschließlich \
  Kleinstunternehmen, überprüft die Kommission spätestens bis zum 2. Dezember 2029 die Umsetzung \
  dieser Richtlinie und schlägt gegebenenfalls die notwendigen Änderungen der Rechtsvorschriften \
  vor. Bei ihrer Überprüfung richtet die Kommission besonderes Augenmerk auf die Auswirkungen des \
  Einsatzes von Vermittlern auf die Umsetzung dieser Richtlinie im Allgemeinen sowie auf die \
  Wirksamkeit der gesetzlichen Vermutung."

def art31_zitat : Zitat := zitat "32024L2831" "Art. 31"
  "Diese Richtlinie tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft."

def art32_zitat : Zitat := zitat "32024L2831" "Art. 32"
  "Diese Richtlinie ist an die Mitgliedstaaten gerichtet."

def erwg20_ausnahmen : Zitat := zitat "32024L2831" "ErwG 20"
  "Online-Plattformen, die die Arbeit von Einzelpersonen nicht organisieren, sondern — ohne weiter \
  involviert zu sein — lediglich die Mittel bereitstellen, mit denen Dienstleistungsanbieter den \
  Endnutzer erreichen können, indem sie beispielsweise Angebot oder Nachfrage nach Dienstleistungen \
  auflisten oder verfügbare Dienstleistungsanbieter in einem bestimmten Bereich aggregieren und \
  anzeigen, sollten nicht als digitale Arbeitsplattform betrachtet werden. Die Anbieter von \
  Dienstleistungen, deren Hauptzweck in der Nutzung oder im Angebot von Gütern (z. B. kurzfristige \
  Vermietung von Unterkünften) besteht, oder über die Einzelpersonen privat Waren weiterverkaufen \
  können, oder Plattformen, die Freiwilligentätigkeit organisieren, sollten nicht unter die \
  Begriffsbestimmung „digitale Arbeitsplattformen“ fallen."

def erwg33_nichtrueckwirkung : Zitat := zitat "32024L2831" "ErwG 33"
  "Im Interesse der Rechtssicherheit sollte die gesetzliche Vermutung keine rückwirkende \
  Rechtswirkung in Bezug auf die Zeit vor dem 2. Dezember 2026 entfalten und daher nur für den \
  Zeitraum ab diesem Tag gelten, auch bei Vertragsverhältnissen, die vor diesem Tag eingegangen \
  wurden und an diesem Tag noch bestehen."

/-! ## Stichtage (Art. 29–31) -/

/-- Veröffentlichung im Amtsblatt der Europäischen Union (ABl. L, 2024/2831): `11. November 2024`. -/
def stichtagVeroeffentlichung : DatumZahl := 20241111

/-- Art. 31: Inkrafttreten am 20. Tag nach Veröffentlichung im ABl. (`11. 11. 2024` + 20 Tage =
    `1. Dezember 2024`). -/
def stichtagInkrafttreten : DatumZahl := 20241201

/-- Art. 29 Abs. 1 & Art. 5 Abs. 6: Ablauf der Umsetzungsfrist und Stichtag für die Anwendung der
    gesetzlichen Beschäftigungsvermutung (`2. Dezember 2026`). -/
def stichtagUmsetzung : DatumZahl := 20261202

/-- Art. 30: Spätester Stichtag für die Kommissionsüberprüfung (`2. Dezember 2029`). -/
def stichtagKommissionsueberpruefung : DatumZahl := 20291202

/-- Ist die Richtlinie am Kalenderdatum `datum` bereits in Kraft getreten (Art. 31)? -/
def istInKraftAmDatum (datum : DatumZahl) : Bool :=
  datum ≥ stichtagInkrafttreten

/-- Ist die Umsetzungsfrist am Kalenderdatum `datum` erreicht (Art. 29 Abs. 1)? -/
def umsetzungsfristErreichtAmDatum (datum : DatumZahl) : Bool :=
  datum ≥ stichtagUmsetzung

/-- Ist der Kommissions-Überprüfungsstichtag am Kalenderdatum `datum` erreicht (Art. 30)? -/
def ueberpruefungsstichtagErreichtAmDatum (datum : DatumZahl) : Bool :=
  datum ≥ stichtagKommissionsueberpruefung

/-! ## Sachlicher, räumlicher und persönlicher Anwendungsbereich (Art. 1–3) -/

/-- Sachverhaltslage zur Prüfung, ob ein Dienstleistungsanbieter eine **digitale Arbeitsplattform**
    im Anwendungsbereich der Richtlinie ist (Art. 1 Abs. 3, Art. 2 Abs. 1 Buchst. a & Abs. 2,
    ErwG 20). -/
structure DigitaleArbeitsplattformLageArt2 where
  /-- Art. 2 Abs. 1 Buchst. a Ziff. i: Zumindest teilweise elektronisch aus der Ferne bereitgestellt. -/
  elektronischAusDerFerne : Bool
  /-- Art. 2 Abs. 1 Buchst. a Ziff. ii: Auf Verlangen eines Empfängers der Dienstleistung erbracht. -/
  aufVerlangenEmpfaenger : Bool
  /-- Art. 2 Abs. 1 Buchst. a Ziff. iii (i. V. m. ErwG 20): Umfasst als notwendigen und wesentlichen
      Bestandteil die Organisation entgeltlich von Einzelpersonen geleisteter Arbeit (online oder
      ortsgebunden; `some false` z. B. bei reinen Auflistungs- oder Aggregationsportalen). -/
  organisationEntgeltlicherArbeitWesentlich : Option Bool
  /-- Art. 2 Abs. 1 Buchst. a Ziff. iv: Geht mit dem Einsatz automatisierter Beobachtungs- oder
      Entscheidungssysteme einher. -/
  einsatzAutomatisierterSysteme : Bool
  /-- Art. 2 Abs. 2 Alt. 1 (ErwG 20): Hauptzweck besteht in der Nutzung oder im Angebot von Gütern
      (z. B. kurzfristige Vermietung von Unterkünften). -/
  hauptzweckGueternutzungOderAngebot : Bool := false
  /-- Art. 2 Abs. 2 Alt. 2: Dienst ermöglicht privaten Warenweiterverkauf durch Einzelpersonen. -/
  privaterWarenweiterverkauf : Bool := false
  /-- ErwG 20: Plattform organisiert ausschließlich unentgeltliche Freiwilligentätigkeit. -/
  nurFreiwilligentaetigkeit : Bool := false
  /-- Art. 1 Abs. 3: Wird die organisierte Plattformarbeit in der Union geleistet? -/
  arbeitInUnionGeleistet : Bool := true
  /-- Art. 1 Abs. 3 (irrelevanter Parameter): Niederlassung der Plattform in der Union? -/
  niederlassungInUnion : Bool := true
  /-- Art. 1 Abs. 3 (irrelevanter Parameter): Unterliegt der Vertrag dem Recht eines Mitgliedstaats? -/
  vertragsrechtEinesMitgliedstaats : Bool := true
deriving DecidableEq, Repr

/-- Prüft nach Art. 2 Abs. 1 Buchst. a und Abs. 2 (i. V. m. ErwG 20), ob der Anbieter eine
    **digitale Arbeitsplattform** ist. -/
def istDigitaleArbeitsplattformArt2 (p : DigitaleArbeitsplattformLageArt2) : Ergebnis :=
  if p.hauptzweckGueternutzungOderAngebot || p.privaterWarenweiterverkauf || p.nurFreiwilligentaetigkeit then
    .nein
  else if !p.elektronischAusDerFerne || !p.aufVerlangenEmpfaenger || !p.einsatzAutomatisierterSysteme then
    .nein
  else
    vonOption p.organisationEntgeltlicherArbeitWesentlich

/-- Prüft nach Art. 1 Abs. 3 i. V. m. Art. 2, ob die digitale Arbeitsplattform in den räumlichen
    und sachlichen Anwendungsbereich der Richtlinie fällt (Marktortprinzip: entscheidend ist
    ausschließlich, dass die Plattformarbeit in der Union geleistet wird — unabhängig vom
    Niederlassungsort oder vom ansonsten anwendbaren Recht). -/
def plattformImAnwendungsbereichArt1Abs3 (p : DigitaleArbeitsplattformLageArt2) : Ergebnis :=
  if !p.arbeitInUnionGeleistet then .nein
  else istDigitaleArbeitsplattformArt2 p

/-- Beschäftigungsstatus einer Einzelperson, die Plattformarbeit in der Union leistet
    (Art. 1 Abs. 2, Art. 2 Abs. 1 Buchst. c und d). -/
inductive BeschaeftigungsstatusArt1Und2 where
  /-- Art. 2 Abs. 1 Buchst. d: Plattformbeschäftigter (Arbeitsvertrag oder Arbeitsverhältnis). -/
  | plattformbeschaeftigter
  /-- Art. 1 Abs. 2 UAbs. 2 & Art. 2 Abs. 1 Buchst. c: Person, die Plattformarbeit ohne
      Arbeitsvertrag bzw. Arbeitsverhältnis leistet (echter Selbstständiger). -/
  | selbststaendigerOhneArbeitsverhaeltnis
  /-- Status ist noch nicht geklärt oder streitig. -/
  | statusUngeklaert
deriving DecidableEq, Repr

/-- Regelungsbereiche der Plattformarbeit-Richtlinie im Hinblick auf den persönlichen
    Anwendungsbereich des Art. 1 Abs. 2. -/
inductive RegelungsbereichPlattformRL where
  /-- Kapitel II (Art. 4–6): Bestimmung des korrekten Beschäftigungsstatus & gesetzliche Vermutung. -/
  | beschaeftigungsstatusKapII
  /-- Kapitel III Datenschutz & algorithmisches Management (Art. 7–11): gilt ausdrücklich auch für
      Selbstständige (Art. 1 Abs. 2 UAbs. 2; beachte Sonderregeln in Art. 11 Abs. 5 für P2B). -/
  | algorithmischesManagementArt7Bis11
  /-- Kapitel III Arbeitsschutz & Arbeitnehmerbeteiligung (Art. 12–14): nur für Plattformbeschäftigte
      (ErwG 54 Satz 4). -/
  | arbeitsschutzUndBeteiligungArt12Bis14
  /-- Art. 16: Meldung von Plattformarbeit durch Plattformbeschäftigte an Behörden. -/
  | meldungPlattformarbeitArt16
  /-- Art. 17: Zugang zu Informationen über Plattformarbeit. -/
  | informationZugangArt17
  /-- Kapitel V (Art. 18–23): Rechtsbehelfe, Vertretung, Kommunikationskanäle, Beweiszugang,
      Benachteiligungs- und Kündigungsschutz. -/
  | rechtsbehelfeUndSchutzKapV
deriving DecidableEq, Repr

/-- Persönliche Anwendbarkeit der jeweiligen Regelungsbereiche nach Art. 1 Abs. 2 i. V. m. ErwG 54:
    * Art. 12–14 und Art. 16 gelten unionsrechtlich **nur für Plattformbeschäftigte** (`.nein` bei
      Selbstständigen ohne Arbeitsverhältnis, `.offen` bei ungeklärtem Status).
    * Kapitel II, Art. 7–11, Art. 17 und Kapitel V gelten **für alle Personen, die Plattformarbeit
      in der Union leisten**, einschließlich Selbstständiger ohne Arbeitsverhältnis (`.ja`). -/
def persoenlichAnwendbarArt1Abs2
    (status : BeschaeftigungsstatusArt1Und2)
    (bereich : RegelungsbereichPlattformRL) : Ergebnis :=
  match bereich with
  | .arbeitsschutzUndBeteiligungArt12Bis14 | .meldungPlattformarbeitArt16 =>
    match status with
    | .plattformbeschaeftigter => .ja
    | .selbststaendigerOhneArbeitsverhaeltnis => .nein
    | .statusUngeklaert => .offen
  | .beschaeftigungsstatusKapII
  | .algorithmischesManagementArt7Bis11
  | .informationZugangArt17
  | .rechtsbehelfeUndSchutzKapV => .ja

/-- Vertragsgestaltung zwischen digitaler Arbeitsplattform und Plattformarbeit leistender Person
    nach Art. 2 Abs. 1 Buchst. b und e sowie Art. 3. -/
inductive VertragsstrukturArt3 where
  /-- Unmittelbares Vertragsverhältnis mit der digitalen Arbeitsplattform. -/
  | unmittelbarMitPlattform
  /-- Art. 2 Abs. 1 Buchst. e Ziff. i: Vertragsverhältnis über einen unmittelbaren Vermittler. -/
  | ueberDirektenVermittler
  /-- Art. 2 Abs. 1 Buchst. e Ziff. ii: Vertragsverhältnis in einer Unterauftragskette. -/
  | ueberUnterauftragskette
deriving DecidableEq, Repr

/-- Art. 3: Personen, die Plattformarbeit über Vermittler oder Unterauftragsketten leisten, genießen
    denselben Schutz wie Personen in unmittelbarem Vertragsverhältnis mit der Plattform. -/
def schutzniveauBeiVertragsstrukturArt3
    (_struktur : VertragsstrukturArt3)
    (status : BeschaeftigungsstatusArt1Und2)
    (bereich : RegelungsbereichPlattformRL) : Ergebnis :=
  persoenlichAnwendbarArt1Abs2 status bereich

/-! ## Beschäftigungsstatus und gesetzliche Vermutung (Art. 4–6) -/

/-- Verfahrensart im Sinne des Art. 5 Abs. 3 UAbs. 1 und UAbs. 2. -/
inductive VerfahrensartArt5Abs3 where
  /-- Einschlägiges arbeitsrechtliches oder sonstiges Verwaltungs- oder Gerichtsverfahren zur
      Statusbestimmung (Art. 5 Abs. 3 UAbs. 1: Pflichtgeltung der gesetzlichen Vermutung). -/
  | arbeitsOderAllgemeinesStatusverfahren
  /-- Steuerverfahren (Art. 5 Abs. 3 UAbs. 2: unionsrechtlich ausgenommen; nationale Option). -/
  | steuerverfahren
  /-- Strafverfahren (Art. 5 Abs. 3 UAbs. 2: unionsrechtlich ausgenommen; nationale Option). -/
  | strafverfahren
  /-- Sozialversicherungsverfahren (Art. 5 Abs. 3 UAbs. 2: unionsrechtlich ausgenommen; nationale Option). -/
  | sozialversicherungsverfahren
deriving DecidableEq, Repr

/-- Ergebnis der Widerlegung der gesetzlichen Vermutung durch die digitale Arbeitsplattform
    (Art. 5 Abs. 1 Satz 2: Beweislast liegt bei der digitalen Arbeitsplattform!). -/
inductive WiderlegungsStatusArt5 where
  /-- Plattform hat den Gegenbeweis (kein Arbeitsverhältnis) geführt. -/
  | widerlegungBewiesen
  /-- Plattform hat den Gegenbeweis nicht erbracht bzw. Beweislosigkeit (*non liquet*). -/
  | nichtWiderlegtOderNonLiquet
  /-- Beweisaufnahme oder richterliche Würdigung der Widerlegung noch offen. -/
  | pruefungOffen
deriving DecidableEq, Repr

/-- Sachverhaltslage für die Prüfung der gesetzlichen Beschäftigungsvermutung nach Art. 4–5. -/
structure BeschaeftigungsvermutungLageArt5 where
  /-- Art des Verwaltungs- oder Gerichtsverfahrens (Art. 5 Abs. 3). -/
  verfahrensart : VerfahrensartArt5Abs3
  /-- Hat der Mitgliedstaat die gesetzliche Vermutung nach Art. 5 Abs. 3 UAbs. 2 Satz 2 im
      nationalen Recht freiwillig auf Steuer-, Straf- oder Sozialversicherungsverfahren erstreckt?
      (`some true` = nationales Opt-in; `some false` = ausdrücklich keine nationale Erstreckung;
      `none` = nationales Recht nicht geklärt → `.offen`). -/
  nationaleErstreckungArt5Abs3UAbs2 : Option Bool := none
  /-- Datum, für das die Beschäftigungsvermutung geltend gemacht wird (Art. 5 Abs. 6: keine
      Rückwirkung auf Zeiträume vor dem `2. Dezember 2026`, auch bei Altverträgen!). -/
  betrachteterZeitraumDatum : DatumZahl
  /-- War das Vertragsverhältnis bereits vor dem 2. Dezember 2026 eingegangen worden und bestand
      es an diesem Tag fort (Art. 5 Abs. 6, ErwG 33)? -/
  altvertragVorStichtag : Bool := false
  /-- Art. 4 Abs. 2 (Vorrang der Tatsachen): Bezeichnet der Vertrag die Person formal als
      „Selbstständigen“ oder „unabhängigen Auftragnehmer“? (Rechtlich irrelevant!) -/
  vertraglicheBezeichnungAlsSelbststaendig : Bool := true
  /-- Art. 5 Abs. 1 Satz 1: Liegen Tatsachen vor, die nach nationalem Recht, Tarifverträgen,
      Gepflogenheiten und EuGH-Rechtsprechung auf Steuerung und Kontrolle hindeuten? -/
  tatsachenSteuerungUndKontrolle : Option Bool
  /-- Art. 5 Abs. 1 Satz 2: Status des von der digitalen Arbeitsplattform zu führenden Gegenbeweises. -/
  widerlegungDurchPlattform : WiderlegungsStatusArt5 := .nichtWiderlegtOderNonLiquet
deriving DecidableEq, Repr

/-- Prüft nach **Art. 5 Abs. 3 und Abs. 6 ausschließlich den zeitlichen und verfahrensrechtlichen
    Anwendungsbereich** der gesetzlichen Beschäftigungsvermutung — **nicht** das Vorliegen
    materieller Tatsachen für Steuerung und Kontrolle nach Art. 5 Abs. 1 (diese prüft erst
    `arbeitsverhaeltnisNachVermutungArt5`):
    * Zeiträume vor dem `2. Dezember 2026` (`< 20261202`): stets `.nein` (Art. 5 Abs. 6, ErwG 33).
    * Einschlägige Statusverfahren ab `2. Dezember 2026`: stets `.ja` (Art. 5 Abs. 3 UAbs. 1).
    * Steuer-, Straf- oder Sozialversicherungsverfahren ab `2. Dezember 2026`: unionsrechtlich
      ausgenommen; die Anwendbarkeit hängt allein von `nationaleErstreckungArt5Abs3UAbs2` ab
      (Default `none` → `.offen`, `some false` → `.nein`, `some true` → `.ja`). -/
def vermutungZeitlichUndVerfahrensrechtlichAnwendbarArt5
    (l : BeschaeftigungsvermutungLageArt5) : Ergebnis :=
  if l.betrachteterZeitraumDatum < stichtagUmsetzung then
    .nein
  else
    match l.verfahrensart with
    | .arbeitsOderAllgemeinesStatusverfahren => .ja
    | .steuerverfahren | .strafverfahren | .sozialversicherungsverfahren =>
      vonOption l.nationaleErstreckungArt5Abs3UAbs2

/-- Prüft nach Art. 4 Abs. 2 und Art. 5 Abs. 1–3, 6 das Ergebnis der gesetzlichen
    Beschäftigungsvermutung:
    * Greift die Vermutung zeitlich oder verfahrensrechtlich nicht (z. B. Zeitraum vor `2. 12. 2026`
      oder Steuer-, Straf- oder Sozialversicherungsverfahren ohne geklärtes nationales Opt-in),
      bestimmt Art. 5 den Status nicht (`.offen` — reguläre Statusprüfung nach nationalem Recht
      ohne Vermutungswirkung).
    * Fehlen Tatsachen für Steuerung und Kontrolle (`some false`) oder sind sie ungeklärt (`none`),
      löst Art. 5 keine Vermutung aus (`.offen`).
    * Liegen Tatsachen für Steuerung und Kontrolle vor (`some true`), trägt die digitale
      Arbeitsplattform die Beweislast (Art. 5 Abs. 1 Satz 2):
      - `.nichtWiderlegtOderNonLiquet` → `.ja` (Arbeitsverhältnis vermutet!);
      - `.widerlegungBewiesen` → `.nein` (Vermutung wirksam widerlegt);
      - `.pruefungOffen` → `.offen`. -/
def arbeitsverhaeltnisNachVermutungArt5 (l : BeschaeftigungsvermutungLageArt5) : Ergebnis :=
  match vermutungZeitlichUndVerfahrensrechtlichAnwendbarArt5 l with
  | .nein | .offen => .offen
  | .ja =>
    match l.tatsachenSteuerungUndKontrolle with
    | some true =>
      match l.widerlegungDurchPlattform with
      | .nichtWiderlegtOderNonLiquet => .ja
      | .widerlegungBewiesen => .nein
      | .pruefungOffen => .offen
    | some false | none => .offen

/-- Antrags- und Einleitungsberechtigte für Statusverfahren nach Art. 5 Abs. 4 und Abs. 5. -/
inductive EinleitungsBerechtigterArt5 where
  /-- Art. 5 Abs. 4 Var. 1: Die Plattformarbeit leistende Person selbst. -/
  | plattformarbeitLeistendePerson
  /-- Art. 5 Abs. 4 Var. 2: Vertreter (im Einklang mit nationalem Recht und Gepflogenheiten). -/
  | vertreter
  /-- Art. 5 Abs. 5: Zuständige nationale Behörde von Amts wegen bei Verdacht auf Falscheinstufung. -/
  | zustaendigeNationaleBehoerde
  /-- Unbeteiligter Dritter ohne Vertretungsbefugnis. -/
  | unbeteiligterDritter
deriving DecidableEq, Repr

/-- Berechtigung zur Einleitung eines Statusverfahrens nach Art. 5 Abs. 4 und Abs. 5. -/
def einleitungsberechtigtArt5
    (akteur : EinleitungsBerechtigterArt5)
    (nationaleVertretungsbefugnis : Option Bool := none)
    (behoerdeSiehtMoeglicheFalscheinstufung : Option Bool := none) : Ergebnis :=
  match akteur with
  | .plattformarbeitLeistendePerson => .ja
  | .vertreter => vonOption nationaleVertretungsbefugnis
  | .zustaendigeNationaleBehoerde => vonOption behoerdeSiehtMoeglicheFalscheinstufung
  | .unbeteiligterDritter => .nein

/-- Rahmen für unterstützende Maßnahmen der Mitgliedstaaten nach Art. 6 Buchst. a–d. -/
structure UnterstuetzungsRahmenArt6 where
  /-- Buchst. a: Leitlinien und praktische Empfehlungen für Plattformen, Personen und Sozialpartner. -/
  leitlinienFuerBeteiligte : Bool
  /-- Buchst. b: Leitlinien und Verfahren für zuständige Behörden inkl. proaktiver Verfolgung. -/
  behoerdenLeitlinienUndZusammenarbeit : Bool
  /-- Buchst. c: Wirksame, verhältnismäßige und nichtdiskriminierende Kontrollen und Überprüfungen. -/
  wirksameKontrollenUndUeberpruefungen : Bool
  /-- Buchst. d: Schulungen und Fachkenntnisse im Bereich des algorithmischen Managements. -/
  schulungenUndAlgoFachkenntnisse : Bool
deriving DecidableEq, Repr

/-- Erfüllt der nationale Umsetzungsrahmen sämtliche vier Mindestpflichten des Art. 6 Buchst. a–d? -/
def rahmenKonformArt6 (r : UnterstuetzungsRahmenArt6) : Bool :=
  r.leitlinienFuerBeteiligte &&
  r.behoerdenLeitlinienUndZusammenarbeit &&
  r.wirksameKontrollenUndUeberpruefungen &&
  r.schulungenUndAlgoFachkenntnisse

/-! ## Schwellen-, Grenz- und Struktursätze -/

/-- Beidseitige Grenzwertbeweise zu allen Stichtagen der Richtlinie (Art. 29 Abs. 1, Art. 30,
    Art. 31): Inkrafttreten `1. 12. 2024`, Umsetzung `2. 12. 2026`, Überprüfung `2. 12. 2029`. -/
theorem stichtage_beidseitig :
    istInKraftAmDatum 20241130 = false ∧
    istInKraftAmDatum 20241201 = true ∧
    umsetzungsfristErreichtAmDatum 20261201 = false ∧
    umsetzungsfristErreichtAmDatum 20261202 = true ∧
    ueberpruefungsstichtagErreichtAmDatum 20291201 = false ∧
    ueberpruefungsstichtagErreichtAmDatum 20291202 = true := by
  decide

/-- Art. 1 Abs. 3 (Marktortprinzip): Weder der Niederlassungsort der digitalen Arbeitsplattform
    noch das vertraglich gewählte Recht beeinflussen den räumlichen Anwendungsbereich der
    Richtlinie. -/
theorem art1_3_niederlassung_und_vertragsrecht_irrelevant
    (p : DigitaleArbeitsplattformLageArt2) (nied recht : Bool) :
    plattformImAnwendungsbereichArt1Abs3
      { p with niederlassungInUnion := nied, vertragsrechtEinesMitgliedstaats := recht } =
    plattformImAnwendungsbereichArt1Abs3 p := by
  simp [plattformImAnwendungsbereichArt1Abs3, istDigitaleArbeitsplattformArt2]

/-- Art. 2 Abs. 1 Buchst. a und Abs. 2 (i. V. m. ErwG 20): Positiv- und Negativbeispiele für
    digitale Arbeitsplattformen (Lieferdienst in EU auch mit Drittlandssitz → `.ja`; Unterkunfts-
    vermietung, privater Warenweiterverkauf, Freiwilligenportal, reines Auflistungsportal und
    reine Drittlandsarbeit → `.nein`). -/
theorem art2_plattformbegriff_beispiele :
    let lieferplattformDrittland : DigitaleArbeitsplattformLageArt2 :=
      { elektronischAusDerFerne := true
        aufVerlangenEmpfaenger := true
        organisationEntgeltlicherArbeitWesentlich := some true
        einsatzAutomatisierterSysteme := true
        arbeitInUnionGeleistet := true
        niederlassungInUnion := false
        vertragsrechtEinesMitgliedstaats := false }
    let unterkunftsPlattform : DigitaleArbeitsplattformLageArt2 :=
      { lieferplattformDrittland with hauptzweckGueternutzungOderAngebot := true }
    let secondHandPlattform : DigitaleArbeitsplattformLageArt2 :=
      { lieferplattformDrittland with privaterWarenweiterverkauf := true }
    let freiwilligenPlattform : DigitaleArbeitsplattformLageArt2 :=
      { lieferplattformDrittland with nurFreiwilligentaetigkeit := true }
    let reinesBranchenbuch : DigitaleArbeitsplattformLageArt2 :=
      { lieferplattformDrittland with organisationEntgeltlicherArbeitWesentlich := some false }
    let arbeitAusserhalbEU : DigitaleArbeitsplattformLageArt2 :=
      { lieferplattformDrittland with arbeitInUnionGeleistet := false }
    let organisationUngeklaert : DigitaleArbeitsplattformLageArt2 :=
      { lieferplattformDrittland with organisationEntgeltlicherArbeitWesentlich := none }
    plattformImAnwendungsbereichArt1Abs3 lieferplattformDrittland = .ja ∧
    plattformImAnwendungsbereichArt1Abs3 unterkunftsPlattform = .nein ∧
    plattformImAnwendungsbereichArt1Abs3 secondHandPlattform = .nein ∧
    plattformImAnwendungsbereichArt1Abs3 freiwilligenPlattform = .nein ∧
    plattformImAnwendungsbereichArt1Abs3 reinesBranchenbuch = .nein ∧
    plattformImAnwendungsbereichArt1Abs3 arbeitAusserhalbEU = .nein ∧
    plattformImAnwendungsbereichArt1Abs3 organisationUngeklaert = .offen := by
  decide

/-- Art. 1 Abs. 2 UAbs. 2: Das algorithmische Management (Art. 7–11), Kapitel II und Kapitel V
    gelten auch für Selbstständige ohne Arbeitsverhältnis, während Arbeitsschutz/Beteiligung
    (Art. 12–14) und Meldung (Art. 16) auf Plattformbeschäftigte beschränkt sind. -/
theorem art1_2_zweiteilung_selbststaendige_vs_beschaeftigte :
    persoenlichAnwendbarArt1Abs2 .selbststaendigerOhneArbeitsverhaeltnis .algorithmischesManagementArt7Bis11 = .ja ∧
    persoenlichAnwendbarArt1Abs2 .selbststaendigerOhneArbeitsverhaeltnis .rechtsbehelfeUndSchutzKapV = .ja ∧
    persoenlichAnwendbarArt1Abs2 .selbststaendigerOhneArbeitsverhaeltnis .arbeitsschutzUndBeteiligungArt12Bis14 = .nein ∧
    persoenlichAnwendbarArt1Abs2 .selbststaendigerOhneArbeitsverhaeltnis .meldungPlattformarbeitArt16 = .nein ∧
    persoenlichAnwendbarArt1Abs2 .plattformbeschaeftigter .arbeitsschutzUndBeteiligungArt12Bis14 = .ja ∧
    persoenlichAnwendbarArt1Abs2 .plattformbeschaeftigter .meldungPlattformarbeitArt16 = .ja := by
  decide

/-- Art. 3 (Vertragsstruktur-Invarianz): Der Einsatz eines Vermittlers oder einer
    Unterauftragskette lässt den unionsrechtlichen Schutzumfang im Modell unverändert (die
    nationale Ausgestaltung gesamtschuldnerischer Haftung nach Art. 3 Satz 2 ist nicht Teil dieses
    Satzes). -/
theorem art3_vermittler_schutzniveau_invariant
    (s1 s2 : VertragsstrukturArt3)
    (status : BeschaeftigungsstatusArt1Und2)
    (bereich : RegelungsbereichPlattformRL) :
    schutzniveauBeiVertragsstrukturArt3 s1 status bereich =
    schutzniveauBeiVertragsstrukturArt3 s2 status bereich := rfl

/-- Art. 4 Abs. 2 (Vertragsbezeichnungs-Invarianz): Die bloße vertragliche Bezeichnung als
    „Selbstständiger“ hat im Art.-5-Vermutungsmodell keinerlei Einfluss auf das Ergebnis (der Satz
    beweist diese Bezeichnungs-Invarianz, keine eigenständige materielle Statusprüfung anhand der
    tatsächlichen Arbeitsleistung). -/
theorem art4_abs2_vertragsbezeichnung_irrelevant
    (l : BeschaeftigungsvermutungLageArt5) (bez : Bool) :
    arbeitsverhaeltnisNachVermutungArt5 { l with vertraglicheBezeichnungAlsSelbststaendig := bez } =
    arbeitsverhaeltnisNachVermutungArt5 l := by
  simp [arbeitsverhaeltnisNachVermutungArt5, vermutungZeitlichUndVerfahrensrechtlichAnwendbarArt5]

/-- Art. 5 Abs. 6 (i. V. m. ErwG 33) — **Zeitliches Nichtrückwirkungs-Cliff (`20261201` vs.
    `20261202`):** Für dasselbe bestehende Altvertragsverhältnis mit Tatsachen für Steuerung und
    Kontrolle ohne Widerlegung greift die gesetzliche Vermutung am `1. Dezember 2026` nicht
    (`vermutungZeitlichUndVerfahrensrechtlichAnwendbarArt5 = .nein`, Status bleibt `.offen`), ab
    dem `2. Dezember 2026` hingegen zwingend (`.ja`, Arbeitsverhältnis `.ja`). -/
theorem art5_abs6_nichtrueckwirkung_cliff :
    let basis (d : DatumZahl) : BeschaeftigungsvermutungLageArt5 :=
      { verfahrensart := .arbeitsOderAllgemeinesStatusverfahren
        betrachteterZeitraumDatum := d
        altvertragVorStichtag := true
        vertraglicheBezeichnungAlsSelbststaendig := true
        tatsachenSteuerungUndKontrolle := some true
        widerlegungDurchPlattform := .nichtWiderlegtOderNonLiquet }
    vermutungZeitlichUndVerfahrensrechtlichAnwendbarArt5 (basis 20261201) = .nein ∧
    arbeitsverhaeltnisNachVermutungArt5 (basis 20261201) = .offen ∧
    vermutungZeitlichUndVerfahrensrechtlichAnwendbarArt5 (basis 20261202) = .ja ∧
    arbeitsverhaeltnisNachVermutungArt5 (basis 20261202) = .ja := by
  decide

/-- Art. 5 Abs. 3 UAbs. 2 — **Sachliche Bereichsspaltung und offener Default (`none`):**
    1. Bei ausgelassener Angabe zu `nationaleErstreckungArt5Abs3UAbs2` (Default `none`) liefern
       Steuer-, Straf- und Sozialversicherungsverfahren ab `2. Dezember 2026` ehrlich `.offen`
       (Status ebenfalls `.offen`).
    2. Bei ausdrücklich fehlender nationaler Erstreckung (`some false`) liefert die zeitliche und
       verfahrensrechtliche Prüfung `.nein` (Status `.offen`); erst `some true` aktiviert die
       Vermutung auch dort (`.ja`).
    3. Im regulären Statusverfahren liefert `vermutungZeitlichUndVerfahrensrechtlichAnwendbarArt5`
       auch bei `tatsachenSteuerungUndKontrolle := none` noch `.ja` (zeitlich/verfahrensrechtlich
       eröffnet), während `arbeitsverhaeltnisNachVermutungArt5` mangels Nachweises von Steuerung und
       Kontrolle `.offen` liefert. -/
theorem art5_abs3_bereichsspaltung_steuer_straf_sozialversicherung :
    let mkDefault (v : VerfahrensartArt5Abs3) : BeschaeftigungsvermutungLageArt5 :=
      { verfahrensart := v
        betrachteterZeitraumDatum := 20261202
        tatsachenSteuerungUndKontrolle := some true
        widerlegungDurchPlattform := .nichtWiderlegtOderNonLiquet }
    let mk (v : VerfahrensartArt5Abs3) (opt : Option Bool) : BeschaeftigungsvermutungLageArt5 :=
      { mkDefault v with nationaleErstreckungArt5Abs3UAbs2 := opt }
    let ohneTatsachen : BeschaeftigungsvermutungLageArt5 :=
      { verfahrensart := .arbeitsOderAllgemeinesStatusverfahren
        betrachteterZeitraumDatum := 20261202
        tatsachenSteuerungUndKontrolle := none }
    vermutungZeitlichUndVerfahrensrechtlichAnwendbarArt5 (mkDefault .steuerverfahren) = .offen ∧
    vermutungZeitlichUndVerfahrensrechtlichAnwendbarArt5 (mkDefault .strafverfahren) = .offen ∧
    vermutungZeitlichUndVerfahrensrechtlichAnwendbarArt5 (mkDefault .sozialversicherungsverfahren) = .offen ∧
    arbeitsverhaeltnisNachVermutungArt5 (mk .arbeitsOderAllgemeinesStatusverfahren (some false)) = .ja ∧
    vermutungZeitlichUndVerfahrensrechtlichAnwendbarArt5 (mk .steuerverfahren (some false)) = .nein ∧
    vermutungZeitlichUndVerfahrensrechtlichAnwendbarArt5 (mk .strafverfahren (some false)) = .nein ∧
    vermutungZeitlichUndVerfahrensrechtlichAnwendbarArt5 (mk .sozialversicherungsverfahren (some false)) = .nein ∧
    arbeitsverhaeltnisNachVermutungArt5 (mk .sozialversicherungsverfahren (some false)) = .offen ∧
    arbeitsverhaeltnisNachVermutungArt5 (mk .sozialversicherungsverfahren (some true)) = .ja ∧
    vermutungZeitlichUndVerfahrensrechtlichAnwendbarArt5 ohneTatsachen = .ja ∧
    arbeitsverhaeltnisNachVermutungArt5 ohneTatsachen = .offen := by
  decide

/-- Art. 5 Abs. 1 Satz 2 (Widerlegung und Beweislastumkehr): Gelingt der Plattform der Gegenbeweis,
    wird die Vermutung widerlegt (`.nein`); bei *non liquet* verbleibt es bei `.ja`. -/
theorem art5_abs1_widerlegung_und_beweislast :
    let basis (w : WiderlegungsStatusArt5) : BeschaeftigungsvermutungLageArt5 :=
      { verfahrensart := .arbeitsOderAllgemeinesStatusverfahren
        betrachteterZeitraumDatum := 20261202
        tatsachenSteuerungUndKontrolle := some true
        widerlegungDurchPlattform := w }
    arbeitsverhaeltnisNachVermutungArt5 (basis .nichtWiderlegtOderNonLiquet) = .ja ∧
    arbeitsverhaeltnisNachVermutungArt5 (basis .widerlegungBewiesen) = .nein ∧
    arbeitsverhaeltnisNachVermutungArt5 (basis .pruefungOffen) = .offen := by
  decide

/-- Art. 6 Buchst. a–d: Konformität verlangt alle vier Bausteine kumulativ. -/
theorem art6_rahmen_beispiele :
    rahmenKonformArt6 ⟨true, true, true, true⟩ = true ∧
    rahmenKonformArt6 ⟨true, true, true, false⟩ = false ∧
    rahmenKonformArt6 ⟨false, true, true, true⟩ = false := by
  decide

end EuLawLean.Plattformarbeit
