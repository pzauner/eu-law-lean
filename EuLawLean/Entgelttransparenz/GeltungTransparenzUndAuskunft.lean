import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Entgelttransparenz-Richtlinie (RL (EU) 2023/970): Geltungsbereich, Begriffe, Entgeltstrukturen, Vortransparenz, Auskunftsrecht und Barrierefreiheit (Art. 1–8)

Rechtsakt: Richtlinie (EU) 2023/970 des Europäischen Parlaments und des Rates vom 10. Mai 2023
zur Stärkung der Anwendung des Grundsatzes des gleichen Entgelts für Männer und Frauen bei
gleicher oder gleichwertiger Arbeit durch Entgelttransparenz und Durchsetzungsmechanismen
(ABl. L 132 vom 17. 5. 2023, S. 21; CELEX `32023L0970`).

Fassung / Stand: Einzige und verbindliche deutsche, englische und französische Fassung
(`32023L0970`, Stand `11. 12. 2026`, keine Änderungsrechtsakte; die Berichtigung `32023L0970R(01)`
vom 27. 7. 2023 und die Konsolidierung `02023L0970-20230517` existieren ausschließlich in
lettischer Sprachfassung `LAV`).

Modelliert:
* **Art. 1–2 (Gegenstand und Geltungsbereich):** Mindestanforderungen für öffentliche und private
  Arbeitgeber (`Art. 2 Abs. 1`), Arbeitnehmer nach nationalem Recht/Tarifvertrag/Gepflogenheiten
  unter Berücksichtigung der EuGH-Rechtsprechung (`Art. 2 Abs. 2`, ErwG 18: *Lawrie-Blum* 66/85,
  *Ruhrlandklinik* C-216/15 u. a.), interne Bewerber mit Doppelstatus (Arbeitnehmer und
  Stellenbewerber) sowie externe Stellenbewerber für `Art. 5` (`Art. 2 Abs. 3`) und `Art. 8`
  (ausdrückliche Nennung von Stellenbewerbern) mit expliziten Lesarten zum Spannungsverhältnis
  zu `Kapitel III` (Wortlaut „Arbeitnehmer“ trotz `Art. 18 Abs. 2`-Verweis auf `Art. 5`).
* **Art. 3 (Begriffsbestimmungen & Entgeltgefälle-Arithmetik):** Entgelt inkl. ergänzender/variabler
  Geld- und Sachleistungen (`Abs. 1 Buchst. a`, ErwG 21), Entgelthöhe (`Buchst. b`),
  geschlechtsspezifisches Entgeltgefälle mit männlichem Durchschnittsentgelt als Nenner (`Buchst. c`,
  symmetrisch zur Null hin gerundete Basispunkte mit `Option`-Durchschnitten für eingeschlechtliche
  Gruppen sowie exakte ganzzahlige Cent-Schwellenprüfungen `≥ 5 %` und `> 5 %`), Median-Entgelthöhe
  & mittleres Gefälle (`Buchst. d–e`), Entgeltquartil (`Buchst. f`), gleichwertige Arbeit & Gruppe
  von Arbeitnehmern (`Buchst. g–h`), unmittelbare/mittelbare Diskriminierung (`Buchst. i–j`),
  erweiterter Diskriminierungsbegriff inkl. intersektioneller Diskriminierung (`Abs. 2 Buchst. a–e`)
  sowie ausdrücklicher Ausschluss zusätzlicher Datenerhebungspflichten zu anderen Schutzgründen als
  dem Geschlecht (`Abs. 3`).
* **Art. 4 (Gleiche und gleichwertige Arbeit, geschlechtsneutrale Entgeltstrukturen):**
  Dreiwertige Prüfung der vier Pflichtfaktoren (Kompetenzen, Belastungen, Verantwortung,
  Arbeitsbedingungen), Einbindung der Arbeitnehmervertreter, geschlechtsneutrale Anwendung sowie
  Sprachfassungs-Lesarten zu `Art. 4 Abs. 4 Satz 5` (DE „soziale Kompetenzen“ vs. EN „soft skills“
  / FR „compétences non techniques“).
* **Art. 5 (Entgelttransparenz vor der Beschäftigung):** Informationsrecht über Einstiegsentgelt
  oder Spanne und einschlägige Tarifvertragsbestimmungen (`Abs. 1`), Verbot der Frage nach der
  bisherigen Vergütung (`Abs. 2`) mit Sprachfassungs-Lesarten (DE „Entgeltentwicklung“ vs. EN
  „pay history“ / FR „historique de rémunération“ und ErwG 33 „aktuelles Entgelt“) sowie
  geschlechtsneutrale Stellenausschreibungen und nichtdiskriminierende Einstellungsverfahren (`Abs. 3`).
* **Art. 6 (Transparenz der Entgeltfestlegung und -entwicklung):** Leicht zugängliche objektive,
  geschlechtsneutrale Kriterien (`Abs. 1`) sowie die mitgliedstaatliche Befreiungsoption für
  Arbeitgeber mit `< 50` Arbeitnehmern (`Abs. 2`, exakte Kante `49` vs. `50`), die strikt nur die
  **Entgeltentwicklung**, niemals aber die Kriterien der **Entgeltfestlegung** erfasst.
* **Art. 7 (Auskunftsrecht):** Schriftlicher Auskunftsanspruch über individuelles Entgelt und nach
  Geschlecht aufgeschlüsselte Durchschnitte der Vergleichsgruppe (`Abs. 1`), Ausübung direkt oder
  über Arbeitnehmervertreter/Gleichbehandlungsstelle sowie Klarstellungsanspruch (`Abs. 2`),
  jährliche Hinweispflicht (`Abs. 3`), harte **2-Monats-Höchstfrist** (`Abs. 4`, exakte Kante
  `2` vs. `3` Monate), Verbot von Gehaltsverschwiegenheitsklauseln (`Abs. 5`) sowie Abgrenzung zur
  Zweckbindung für Drittdaten (`Abs. 6`).
* **Art. 8 (Zugänglichkeit von Informationen):** Barrierefreies Format für Menschen mit
  Behinderungen für alle Informationen nach `Art. 5`, `6` und `7` (sowohl Arbeitnehmer als auch
  Stellenbewerber).

Nicht modelliert:
* Nationale Regelungen zur rechtlichen Anerkennung eines dritten/neutralen Geschlechts in
  Beschäftigung und Entgelt (gemäß ErwG 6 ausdrücklich unberührt gelassen).
* Konkrete Berechnungsmethodik nationaler Analyseinstrumente nach `Art. 4 Abs. 2` und mögliche
  Aktualisierungen der Kommissions- und EIGE-Leitlinien nach `Art. 4 Abs. 3`.
* Vollständige steuer- oder arbeitsrechtliche Bewertungsregeln für Sachleistungen im Einzelfall
  sowie die genaue kalendertägliche Berechnung von Monatsfristen nach nationalem Umsetzungsrecht.
-/

namespace EuLawLean.Entgelttransparenz

open EuLawLean

/-- Kalenderdatum als ganze Zahl im Format `YYYYMMDD` (z. B. `20260607` für den 7. Juni 2026). -/
abbrev DatumZahl := Nat

/-- Rechtsakt-Metadaten der Entgelttransparenz-Richtlinie (RL (EU) 2023/970). -/
def entgelttransparenzRL : Rechtsakt where
  celex := "32023L0970"
  kurz := "Entgelttransparenz-RL (EU) 2023/970"
  titel := "Richtlinie (EU) 2023/970 des Europäischen Parlaments und des Rates vom 10. Mai 2023 zur Stärkung der Anwendung des Grundsatzes des gleichen Entgelts für Männer und Frauen bei gleicher oder gleichwertiger Arbeit durch Entgelttransparenz und Durchsetzungsmechanismen (ABl. L 132 vom 17.5.2023, S. 21)"
  fassung := "Erstfassung ABl. L 132/21 vom 17. 5. 2023 (Stand 11. 12. 2026; einzige DE/EN/FR-Fassung)"

/-! ## Dreiwertige Kleene-Hilfsfunktionen -/

/-- Konjunktion auf dreiwertigem `Ergebnis` (Kleene-Logik). -/
def undErgebnis : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Disjunktion auf dreiwertigem `Ergebnis` (Kleene-Logik). -/
def oderErgebnis : Ergebnis → Ergebnis → Ergebnis
  | .ja, _ => .ja
  | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Negation auf dreiwertigem `Ergebnis`. -/
def nichtErgebnis : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Umwandlung eines `Bool` in ein bestimmtes `Ergebnis`. -/
def vonBool (b : Bool) : Ergebnis :=
  if b then .ja else .nein

/-- Umwandlung eines `Option Bool` in ein dreiwertiges `Ergebnis` (`none ↦ .offen`). -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Negierte Umwandlung eines `Option Bool` (`some true ↦ .nein`, `some false ↦ .ja`, `none ↦ .offen`). -/
def vonOptionNicht : Option Bool → Ergebnis
  | some true => .nein
  | some false => .ja
  | none => .offen

/-! ## Wörtliche Zitate (`32023L0970`, Art. 1–8 und Erwägungsgründe) -/

def erwG6_drittesGeschlecht : Zitat := zitat "32023L0970" "ErwG 6"
  "In einigen Mitgliedstaaten ist es derzeit möglich, sich rechtlich als ein drittes, oftmals neutrales, Geschlecht registrieren zu lassen. Diese Richtlinie berührt nicht die einschlägigen nationalen Vorschriften zur Umsetzung einer solchen Anerkennung in Bezug auf Beschäftigung und Entgelt."

def erwG18_arbeitnehmer : Zitat := zitat "32023L0970" "ErwG 18"
  "Die Feststellung des Vorliegens eines Beschäftigungsverhältnisses sollte sich an den Fakten orientieren, die sich auf die tatsächliche Arbeitsleistung beziehen, und nicht an der Beschreibung des Verhältnisses durch die Parteien."

def erwG33_aktuellesEntgelt : Zitat := zitat "32023L0970" "ErwG 33"
  "Arbeitgebern sollte es nicht gestattet sein, sich nach dem aktuellen Entgelt oder der bisherigen Entgeltentwicklung eines Stellenbewerbers zu erkundigen oder proaktiv zu versuchen, Informationen darüber einzuholen."

def erwG35_kleinunternehmen : Zitat := zitat "32023L0970" "ErwG 35"
  "Die Mitgliedstaaten sollten Arbeitgeber, die Kleinstunternehmen oder kleine Unternehmen sind, von der Verpflichtung im Zusammenhang mit der Entgeltentwicklung befreien können, indem sie ihnen beispielsweise gestatten, die entsprechenden Kriterien auf Antrag der Arbeitnehmer zur Verfügung zu stellen."

def art1_gegenstand : Zitat := zitat "32023L0970" "Art. 1"
  "Diese Richtlinie enthält Mindestanforderungen zur Stärkung der Anwendung des Grundsatzes des gleichen Entgelts bei gleicher oder gleichwertiger Arbeit für Männer und Frauen (im Folgenden „Grundsatz des gleichen Entgelts“) nach Artikel 157 AEUV und des Diskriminierungsverbots nach Artikel 4 der Richtlinie 2006/54/EG, insbesondere durch Entgelttransparenz und verstärkte Durchsetzungsmechanismen."

def art2_1 : Zitat := zitat "32023L0970" "Art. 2 Abs. 1"
  "Diese Richtlinie gilt für Arbeitgeber in öffentlichen und privaten Sektoren."

def art2_2 : Zitat := zitat "32023L0970" "Art. 2 Abs. 2"
  "Diese Richtlinie gilt für alle Arbeitnehmer, die gemäß den in dem jeweiligen Mitgliedstaat geltenden Rechtsvorschriften, Tarifverträgen und/oder Gepflogenheiten einen Arbeitsvertrag haben oder in einem Beschäftigungsverhältnis stehen, wobei die Rechtsprechung des Gerichthofs zu berücksichtigen ist."

def art2_3 : Zitat := zitat "32023L0970" "Art. 2 Abs. 3"
  "Für die Zwecke von Artikel 5 gilt diese Richtlinie für Stellenbewerber."

def art3_1_a : Zitat := zitat "32023L0970" "Art. 3 Abs. 1 Buchst. a"
  "„Entgelt“ die üblichen Grund- oder Mindestlöhne und -gehälter sowie alle sonstigen Vergütungen, die ein Arbeitgeber aufgrund des Dienstverhältnisses einem Arbeitnehmer unmittelbar oder mittelbar (ergänzende oder variable Bestandteile) als Geld- oder Sachleistung zahlt;"

def art3_1_b : Zitat := zitat "32023L0970" "Art. 3 Abs. 1 Buchst. b"
  "„Entgelthöhe“ das Bruttojahresentgelt und das entsprechende Bruttostundenentgelt;"

def art3_1_c : Zitat := zitat "32023L0970" "Art. 3 Abs. 1 Buchst. c"
  "„geschlechtsspezifisches Entgeltgefälle“ die Differenz zwischen den durchschnittlichen Entgelthöhen von Arbeitnehmerinnen und Arbeitnehmern eines Arbeitgebers, ausgedrückt als Prozentsatz der durchschnittlichen Entgelthöhe männlicher Arbeitnehmer;"

def art3_1_d : Zitat := zitat "32023L0970" "Art. 3 Abs. 1 Buchst. d"
  "„Median-Entgelthöhe“ die Entgelthöhe, von der aus die Zahl der Arbeitnehmer eines Arbeitgebers, die mehr verdienen, gleich groß ist wie die der Arbeitnehmer dieses Arbeitgebers, die weniger verdienen;"

def art3_1_e : Zitat := zitat "32023L0970" "Art. 3 Abs. 1 Buchst. e"
  "„mittleres geschlechtsspezifisches Entgeltgefälle“ die Differenz zwischen der Median-Entgelthöhe von Arbeitnehmerinnen und Arbeitnehmern eines Arbeitgebers, ausgedrückt als Prozentsatz der Median-Entgelthöhe männlicher Arbeitnehmer;"

def art3_1_g : Zitat := zitat "32023L0970" "Art. 3 Abs. 1 Buchst. g"
  "„gleichwertige Arbeit“ Arbeit, die gemäß nichtdiskriminierenden und objektiven geschlechtsneutralen Kriterien nach Maßgabe von Artikel 4 Absatz 4 als gleichwertig gilt;"

def art3_1_h : Zitat := zitat "32023L0970" "Art. 3 Abs. 1 Buchst. h"
  "„Gruppe von Arbeitnehmern“ Arbeitnehmer, die gleiche oder gleichwertige Arbeit verrichten und die auf nicht willkürliche Weise auf der Grundlage nichtdiskriminierender und objektiver geschlechtsneutraler Kriterien nach Maßgabe von Artikel 4 Absatz 4 von ihrem Arbeitgeber und, gegebenenfalls, in Zusammenarbeit mit den Arbeitnehmervertretern im Einklang mit nationalen Rechtsvorschriften und/oder Gepflogenheiten, entsprechend eingeteilt werden;"

def art3_2_e : Zitat := zitat "32023L0970" "Art. 3 Abs. 2 Buchst. e"
  "intersektionelle Diskriminierung, das heißt Diskriminierung aufgrund des Geschlechts, kombiniert mit einer Diskriminierung in Bezug auf einen oder mehrere andere Schutzgründe nach Maßgabe der Richtlinie 2000/43/EG oder der Richtlinie 2000/78/EG."

def art3_3 : Zitat := zitat "32023L0970" "Art. 3 Abs. 3"
  "Aus Absatz 2 Buchstabe e erwachsen Arbeitgebern keine zusätzlichen Pflichten, Daten nach Maßgabe dieser Richtlinie in Bezug auf andere Schutzgründe als das Geschlecht zu erheben."

def art4_1 : Zitat := zitat "32023L0970" "Art. 4 Abs. 1"
  "Die Mitgliedstaaten ergreifen die notwendigen Maßnahmen, um sicherzustellen, dass Arbeitgeber über Vergütungsstrukturen verfügen, durch die gleiches Entgelt bei gleicher oder gleichwertiger Arbeit gewährleistet wird."

def art4_4 : Zitat := zitat "32023L0970" "Art. 4 Abs. 4"
  "Entgeltstrukturen sind so beschaffen, dass anhand objektiver, geschlechtsneutraler und mit den Arbeitnehmervertretern vereinbarter Kriterien, sofern es solche Vertreter gibt, beurteilt werden kann, ob sich die Arbeitnehmer im Hinblick auf den Wert der Arbeit in einer vergleichbaren Situation befinden. Diese Kriterien dürfen weder in unmittelbarem noch in mittelbarem Zusammenhang mit dem Geschlecht der Arbeitnehmer stehen. Sie umfassen Kompetenzen, Belastungen, Verantwortung und Arbeitsbedingungen und gegebenenfalls etwaige weitere Faktoren, die für den konkreten Arbeitsplatz oder die konkrete Position relevant sind. Sie werden auf objektive, geschlechtsneutrale Weise angewandt, wobei jede unmittelbare oder mittelbare Diskriminierung aufgrund des Geschlechts ausgeschlossen wird. Insbesondere dürfen relevante soziale Kompetenzen dabei nicht unterbewertet werden."

def art5_1 : Zitat := zitat "32023L0970" "Art. 5 Abs. 1"
  "Diese Informationen sind in einer Weise bereitzustellen, dass fundierte und transparente Verhandlungen über das Entgelt gewährleistet werden, wie beispielsweise in einer veröffentlichten Stellenausschreibung, vor dem Vorstellungsgespräch oder auf andere Weise."

def art5_1_a : Zitat := zitat "32023L0970" "Art. 5 Abs. 1 Buchst. a"
  "das auf objektiven, geschlechtsneutralen Kriterien beruhende Einstiegsentgelt für die betreffende Stelle oder dessen Spanne; und"

def art5_1_b : Zitat := zitat "32023L0970" "Art. 5 Abs. 1 Buchst. b"
  "gegebenenfalls die einschlägigen Bestimmungen des Tarifvertrags, den der Arbeitgeber in Bezug auf die Stelle anwendet."

def art5_2 : Zitat := zitat "32023L0970" "Art. 5 Abs. 2"
  "Der Arbeitgeber darf Bewerber nicht nach ihrer Entgeltentwicklung in ihren laufenden oder früheren Beschäftigungsverhältnissen befragen."

def art5_3 : Zitat := zitat "32023L0970" "Art. 5 Abs. 3"
  "Arbeitgeber stellen sicher, dass Stellenausschreibungen und Berufsbezeichnungen geschlechtsneutral sind und Einstellungsverfahren auf nichtdiskriminierende Weise geführt werden, um das Recht auf gleiches Entgelt bei gleicher oder gleichwertiger Arbeit (im Folgenden „Recht auf gleiches Entgelt“) nicht zu unterminieren."

def art6_1 : Zitat := zitat "32023L0970" "Art. 6 Abs. 1"
  "Arbeitgeber stellen ihren Arbeitnehmern Informationen darüber, welche Kriterien für die Festlegung ihres Entgelts, ihrer Entgelthöhen und ihrer Entgeltentwicklung verwendet werden, in leicht zugänglicher Weise zur Verfügung. Diese Kriterien müssen objektiv und geschlechtsneutral sein."

def art6_2 : Zitat := zitat "32023L0970" "Art. 6 Abs. 2"
  "Die Mitgliedstaaten können Arbeitgeber mit weniger als 50 Arbeitnehmern von der Verpflichtung im Zusammenhang mit der Entgeltentwicklung gemäß Absatz 1 ausnehmen."

def art7_1 : Zitat := zitat "32023L0970" "Art. 7 Abs. 1"
  "Arbeitnehmer haben das Recht, gemäß den Absätzen 2 und 4 Auskünfte über ihre individuelle Entgelthöhe und über die durchschnittlichen Entgelthöhen zu verlangen und in schriftlicher Form zu erhalten, aufgeschlüsselt nach Geschlecht und für die Gruppen von Arbeitnehmern, die gleiche Arbeit wie sie oder gleichwertige Arbeit verrichten."

def art7_2 : Zitat := zitat "32023L0970" "Art. 7 Abs. 2"
  "Arbeitnehmer haben die Möglichkeit, Auskünfte nach Absatz 1 über ihre Arbeitnehmervertreter im Einklang mit nationalen Rechtsvorschriften und/oder Gepflogenheiten zu verlangen und zu erhalten. Sie haben zudem die Möglichkeit, die Informationen über eine Gleichbehandlungsstelle anzufordern und zu erhalten."

def art7_3 : Zitat := zitat "32023L0970" "Art. 7 Abs. 3"
  "Arbeitgeber informieren alle Arbeitnehmer jährlich über ihr Recht, die Auskünfte nach Absatz 1 zu erhalten, und über die Schritte, die der Arbeitnehmer unternehmen muss, um dieses Recht wahrzunehmen."

def art7_4 : Zitat := zitat "32023L0970" "Art. 7 Abs. 4"
  "Arbeitgeber stellen die Auskünfte nach Absatz 1 innerhalb einer angemessenen Frist und auf jeden Fall innerhalb von zwei Monaten ab dem Tag, an dem der Antrag gestellt wird, zur Verfügung."

def art7_5 : Zitat := zitat "32023L0970" "Art. 7 Abs. 5"
  "Arbeitnehmer dürfen nicht daran gehindert werden, ihr Entgelt offenzulegen, um den Grundsatz des gleichen Entgelts durchzusetzen. Insbesondere ergreifen die Mitgliedstaaten Maßnahmen, um Vertragsbedingungen zu verbieten, durch die Arbeitnehmer davon abgehalten werden, Informationen über ihr Entgelt offenzulegen."

def art7_6 : Zitat := zitat "32023L0970" "Art. 7 Abs. 6"
  "Arbeitgeber können verlangen, dass Arbeitnehmer, die Informationen gemäß diesem Artikel erhalten haben, bei denen es sich nicht um Informationen betreffend ihr eigenes Entgelt oder ihre eigene Entgelthöhe handelt, diese Informationen nur zur Ausübung ihres Rechts auf gleiches Entgelt verwenden."

def art8_zugaenglichkeit : Zitat := zitat "32023L0970" "Art. 8"
  "Die Arbeitgeber stellen alle Informationen, die Arbeitnehmern oder Stellenbewerbern gemäß den Artikeln 5, 6 und 7 zur Verfügung gestellt werden, in einem Format bereit, das für Personen mit Behinderungen zugänglich ist und deren besonderen Bedürfnissen Rechnung trägt."

/-! ## 1. Geltungsbereich (Art. 1–2) -/

/-- Sektor des Arbeitgebers nach Art. 2 Abs. 1 (sowohl öffentlicher als auch privater Sektor erfasst). -/
inductive ArbeitgeberSektor where
  | oeffentlich
  | privat
deriving DecidableEq, Repr

/-- Stellung der betroffenen natürlichen Person nach Art. 2 Abs. 2–3. -/
inductive PersonenStatusArt2 where
  /-- Arbeitnehmer mit Arbeitsvertrag oder Beschäftigungsverhältnis nach nationalem Recht,
      Tarifvertrag, Gepflogenheiten oder EuGH-Arbeitnehmerbegriff (*Lawrie-Blum* 66/85, ErwG 18),
      der sich nicht zugleich auf eine Stelle bewirbt. -/
  | arbeitnehmer
  /-- Interner Stellenbewerber mit Doppelstatus: bereits Arbeitnehmer nach Art. 2 Abs. 2 **und**
      zugleich Stellenbewerber nach Art. 2 Abs. 3 (z. B. interne Stellenausschreibung). -/
  | internerBewerber
  /-- Externer Stellenbewerber (Art. 2 Abs. 3: ausdrücklich für Art. 5; Art. 8 nennt
      Stellenbewerber ebenfalls ausdrücklich; Spannungsverhältnis zu Kapitel III). -/
  | stellenbewerber
  /-- Echter Selbstständiger ohne Arbeitsvertrag/Beschäftigungsverhältnis i. S. d. Art. 2 Abs. 2. -/
  | echterSelbststaendiger
deriving DecidableEq, Repr

/-- Normbereich innerhalb der Richtlinie zur Prüfung der Erstreckung auf Stellenbewerber. -/
inductive RichtlinienBereichArt2 where
  /-- Art. 5 (Entgelttransparenz vor der Beschäftigung). -/
  | vorBeschaeftigungArt5
  /-- Art. 8 (Zugänglichkeit von Informationen für Menschen mit Behinderungen — nennt Stellenbewerber ausdrücklich!). -/
  | barrierefreiheitArt8
  /-- Art. 6–7, 9–10 (laufendes Arbeitsverhältnis). -/
  | laufendeTransparenzArt6Bis10
  /-- Kapitel III (Rechtsschutz Art. 14–16, Beweislast Art. 18, Viktimisierung Art. 25 — Wortlaut
      spricht meist von „Arbeitnehmern“, während Art. 18 Abs. 2 ausdrücklich Art. 5 einbezieht). -/
  | rechtsdurchsetzungKapitelIII
deriving DecidableEq, Repr

/-- Auslegungslesarten zum Spannungsverhältnis zwischen `Art. 2 Abs. 3` („Für die Zwecke von
    Artikel 5 gilt diese Richtlinie für Stellenbewerber“) und `Kapitel III` (Art. 14, 16, 18 Abs. 1,
    25 nennen „Arbeitnehmer“, Art. 18 Abs. 2 nennt jedoch ausdrücklich Art. 5).
    Hinweis: `Art. 8` nennt Stellenbewerber ausdrücklich im Wortlaut und gilt daher unter beiden
    Lesarten für Stellenbewerber (`.ja`). -/
inductive LesartArt2Abs3Stellenbewerber where
  /-- Strenger Wortlaut des Art. 2 Abs. 3 i. V. m. Kapitel III (Art. 14, 16, 18 Abs. 1):
      Externe Stellenbewerber sind im Wortlaut des Kapitels III nicht als Rechtsschutzträger
      genannt (`.nein`), während Art. 5 und Art. 8 (ausdrückliche Nennung) greifen (`.ja`). -/
  | strengerWortlautArt2Abs3
  /-- Systematisch-teleologische Lesart (*effet utile* i. V. m. Art. 18 Abs. 2):
      Stellenbewerber werden zusätzlich von den Art.-5-bezogenen Durchsetzungsnormen
      des Kapitels III erfasst, nicht jedoch von den laufenden Beschäftigtenrechten (Art. 6–7, 9–10). -/
  | systematischEffetUtile
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des persönlichen und sachlichen Geltungsbereichs nach Art. 2. -/
structure GeltungsbereichLageArt2 where
  sektor : ArbeitgeberSektor
  personenStatus : PersonenStatusArt2
  /-- Bei Status `.arbeitnehmer` oder `.internerBewerber`: Liegt nach nationalem Recht,
      Tarifvertrag, Gepflogenheiten oder den EuGH-Kriterien (*Lawrie-Blum* 66/85, ErwG 18)
      tatsächlich ein Beschäftigungsverhältnis vor? Bei Grenzfällen (z. B. Plattform- oder
      Abrufarbeit, Scheinselbstständigkeit) → `none`. -/
  beschaeftigungsverhaeltnisNachRechtOderEuGH : Option Bool
  normbereich : RichtlinienBereichArt2
deriving DecidableEq, Repr

/-- Art. 2 Abs. 1–3: Fällt die Konstellation in den Geltungsbereich der Richtlinie?
    * Beide Arbeitgebersektoren (`.oeffentlich` und `.privat`) sind uneingeschränkt erfasst.
    * Echte Selbstständige fallen heraus (`.nein`).
    * Bei reinen Arbeitnehmern ohne Bewerbung richtet sich die Einordnung (außer Art. 5) nach
      `beschaeftigungsverhaeltnisNachRechtOderEuGH` (dreiwertig, ErwG 18).
    * Bei **internen Bewerbern** (`.internerBewerber`, Doppelstatus Arbeitnehmer + Bewerber)
      greifen sowohl `Art. 5` und `Art. 8` (`.ja`) als auch die laufenden Beschäftigten- und
      Durchsetzungsrechte nach Maßgabe des Beschäftigungsverhältnisses.
    * Bei externen Stellenbewerbern sind `Art. 5` und `Art. 8` (ausdrückliche Nennung im Normtext!)
      stets `.ja`, `Art. 6–10` stets `.nein`, während `Kapitel III` zwischen strenger
      Wortlautlesart (`.nein`) und systematischer *Effet-utile*-Lesart (`.ja`) divergiert. -/
def imGeltungsbereichArt2 (l : LesartArt2Abs3Stellenbewerber)
    (g : GeltungsbereichLageArt2) : Ergebnis :=
  match g.personenStatus with
  | .echterSelbststaendiger => .nein
  | .arbeitnehmer =>
    match g.normbereich with
    | .vorBeschaeftigungArt5 => .nein
    | _ => vonOption g.beschaeftigungsverhaeltnisNachRechtOderEuGH
  | .internerBewerber =>
    match g.normbereich with
    | .vorBeschaeftigungArt5 => .ja
    | .barrierefreiheitArt8 => .ja
    | .laufendeTransparenzArt6Bis10 => vonOption g.beschaeftigungsverhaeltnisNachRechtOderEuGH
    | .rechtsdurchsetzungKapitelIII =>
      let bewerberZweig : Ergebnis :=
        match l with
        | .strengerWortlautArt2Abs3 => .nein
        | .systematischEffetUtile => .ja
      oderErgebnis (vonOption g.beschaeftigungsverhaeltnisNachRechtOderEuGH) bewerberZweig
  | .stellenbewerber =>
    match g.normbereich with
    | .vorBeschaeftigungArt5 => .ja
    | .barrierefreiheitArt8 => .ja
    | .laufendeTransparenzArt6Bis10 => .nein
    | .rechtsdurchsetzungKapitelIII =>
      match l with
      | .strengerWortlautArt2Abs3 => .nein
      | .systematischEffetUtile => .ja

/-! ## 2. Begriffsbestimmungen & Entgeltgefälle-Arithmetik (Art. 3) -/

/-- Vergütungsbestandteil nach Art. 3 Abs. 1 Buchst. a i. V. m. ErwG 21. -/
inductive VerguetungsArtArt3 where
  /-- Üblicher Grund- oder Mindestlohn bzw. -gehalt. -/
  | grundOderMindestlohn
  /-- Ergänzende oder variable Geldleistung aufgrund des Dienstverhältnisses (Boni, Überstunden,
      Abfindung, Betriebsrente usw., ErwG 21). -/
  | ergaenzendVariabelGeld
  /-- Ergänzende oder variable Sachleistung (Dienstwagen, Wohnungs- oder Verpflegungszuschuss usw.). -/
  | ergaenzendVariabelSachleistung
  /-- Rein private oder gesetzlich drittfinanzierte Leistung ohne Zusammenhang mit dem
      Dienstverhältnis beim Arbeitgeber. -/
  | ohneDienstverhaeltnisBezug
deriving DecidableEq, Repr

/-- Art. 3 Abs. 1 Buchst. a: Gehört die Vergütung zum „Entgelt“ im Sinne der Richtlinie? -/
def istEntgeltArt3Abs1a : VerguetungsArtArt3 → Bool
  | .grundOderMindestlohn => true
  | .ergaenzendVariabelGeld => true
  | .ergaenzendVariabelSachleistung => true
  | .ohneDienstverhaeltnisBezug => false

/-- Entgelthöhe nach Art. 3 Abs. 1 Buchst. b: zwingend Bruttojahresentgelt UND entsprechendes
    Bruttostundenentgelt (in Cent). -/
structure EntgelthoeheArt3Abs1b where
  bruttoJahresentgeltCent : Nat
  bruttoStundenentgeltCent : Nat
deriving DecidableEq, Repr

/-- Diskriminierungsformen im Sinne von Art. 3 Abs. 1 Buchst. i–j und Abs. 2 Buchst. a–e. -/
inductive DiskriminierungsFormArt3 where
  | unmittelbar
  | mittelbar
  | belaestigungOderSexuelleBelaestigung
  | anweisungZurDiskriminierung
  | schwangerschaftOderMutterschaftsurlaub
  | vaterschaftsElternOderPflegeurlaub
  | intersektionell
deriving DecidableEq, Repr

/-- Art. 3 Abs. 3: Begründen die Vorschriften zur intersektionellen Diskriminierung (Art. 3 Abs. 2
    Buchst. e) zusätzliche Pflichten für Arbeitgeber, Daten zu anderen Schutzgründen als dem
    Geschlecht zu erheben? Stets `false`! -/
def datenerhebungspflichtAndereSchutzgruendeArt3Abs3 : Bool := false

/-- Art. 3 Abs. 1 Buchst. c und e: Vorzeichenbehaftetes geschlechtsspezifisches Entgeltgefälle in
    Basispunkten (`1 % = 100 bp`, `5 % = 500 bp`), ausgedrückt als Prozentsatz der durchschnittlichen
    (bzw. Median-) Entgelthöhe **männlicher Arbeitnehmer**:
    `Vorzeichen(m - w) * (|m - w| * 10000 / m)` (symmetrische Rundung zur Null hin!).
    * Fehlt in der Gruppe eines der Geschlechter (`weiblichDurchschnittCent = none` bei rein
      männlicher Gruppe oder `maennlichDurchschnittCent = none` bei rein weiblicher Gruppe) oder
      ist `maennlichDurchschnittCent = some 0`, ist kein geschlechtsspezifisches Gefälle
      definiert (`none`) — eine rein männliche Gruppe ergibt daher niemals fälschlich `100 %`!
    * Positiver Wert: Männer verdienen mehr als Frauen; negativer Wert: Frauen verdienen mehr als
      Männer; Rundung des Betrags symmetrisch zur Null hin (`5.000.001` vs. `4.999.999` bei
      `m = 5.000.000` liefern beide `some 0`). -/
def entgeltgefaelleVorzeichenBpArt3Abs1c
    (weiblichDurchschnittCent maennlichDurchschnittCent : Option Nat) : Option Int :=
  match weiblichDurchschnittCent, maennlichDurchschnittCent with
  | some w, some m =>
    if m == 0 then
      none
    else if m ≥ w then
      let absBp : Nat := ((m - w) * 10000) / m
      some (absBp : Int)
    else
      let absBp : Nat := ((w - m) * 10000) / m
      some (-((absBp : Int)))
  | _, _ => none

/-- Absoluter (betragsmäßiger) Unterschied in Basispunkten für Darstellungs- und
    Vergleichszwecke (Art. 3 Abs. 1 Buchst. c): `(|m - w| * 10000) / m` (abgerundet zur Null hin).
    Fehlt eines der Geschlechter (`none`) oder ist `m = 0`, nicht definiert (`none`).
    Hinweis: Für die exakten unionsrechtlichen `5-%`-Schwellen (`Art. 10 Abs. 1 Buchst. a`
    `≥ 5 %` und `Art. 24 Abs. 2` `> 5 %`) sind zwingend die rundungsfreien Cent-Funktionen
    `gefaelleMindestensFuenfProzentExakt` bzw. `gefaelleMehrAlsFuenfProzentExakt` zu verwenden! -/
def entgeltgefaelleBetragBpArt3Abs1c
    (weiblichDurchschnittCent maennlichDurchschnittCent : Option Nat) : Option Nat :=
  match weiblichDurchschnittCent, maennlichDurchschnittCent with
  | some w, some m =>
    if m == 0 then
      none
    else
      let absDiff : Nat := if m ≥ w then m - w else w - m
      some ((absDiff * 10000) / m)
  | _, _ => none

/-- Exakte ganzzahlige Cent-Prüfung auf ein geschlechtsspezifisches Entgeltgefälle von
    **mindestens 5 %** (`|m - w| * 100 ≥ 5 * m`, Art. 10 Abs. 1 Buchst. a).
    Fehlt eines der Geschlechter (`none`) oder ist `m = 0`, ist der Quotient nicht definiert (`none`). -/
def gefaelleMindestensFuenfProzentExakt
    (weiblichDurchschnittCent maennlichDurchschnittCent : Option Nat) : Option Bool :=
  match weiblichDurchschnittCent, maennlichDurchschnittCent with
  | some w, some m =>
    if m == 0 then
      none
    else
      let absDiff : Nat := if m ≥ w then m - w else w - m
      some (absDiff * 100 ≥ 5 * m)
  | _, _ => none

/-- Exakte ganzzahlige Cent-Prüfung auf ein geschlechtsspezifisches Entgeltgefälle von
    **mehr als 5 %** (`|m - w| * 100 > 5 * m`, Art. 24 Abs. 2).
    Vermeidet Rundungsfehler abgerundeter Basispunkte (z. B. `5,005 %` bei `4.749.750 / 5.000.000`
    Cent: `250.250 * 100 = 25.025.000 > 25.000.000 = 5 * 5.000.000` → `some true`, während
    abgerundete Basispunkte noch `500 bp` anzeigen).
    Fehlt eines der Geschlechter (`none`) oder ist `m = 0`, ist der Quotient nicht definiert (`none`). -/
def gefaelleMehrAlsFuenfProzentExakt
    (weiblichDurchschnittCent maennlichDurchschnittCent : Option Nat) : Option Bool :=
  match weiblichDurchschnittCent, maennlichDurchschnittCent with
  | some w, some m =>
    if m == 0 then
      none
    else
      let absDiff : Nat := if m ≥ w then m - w else w - m
      some (absDiff * 100 > 5 * m)
  | _, _ => none

/-! ## 3. Geschlechtsneutrale Entgeltstrukturen (Art. 4) -/

/-- Sprachfassungs-Lesart zu `Art. 4 Abs. 4 Satz 5`:
    * **DE:** „Insbesondere dürfen relevante **soziale Kompetenzen** dabei nicht unterbewertet werden.“
    * **EN:** „In particular, relevant **soft skills** shall not be undervalued.“
    * **FR:** „En particulier, les **compétences non techniques** pertinentes ne sont pas sous-évaluées.“ -/
inductive LesartArt4Abs4SozialeKompetenzen where
  /-- Enge deutsche Wortlautlesart: erfasst nur soziale Kompetenzen i. e. S. -/
  | deNurSozialeKompetenzen
  /-- Englische/französische Wortlautlesart: erfasst sämtliche relevanten nicht-technischen
      Kompetenzen (*soft skills*, z. B. Organisation, Kommunikations-, Koordinations- und
      emotionale Belastungskompetenzen). -/
  | enFrAlleNichtTechnischenSoftSkills
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung einer Entgeltstruktur nach Art. 4 Abs. 1 und Abs. 4.
    Alle wertungsbedürftigen Kriterien sind dreiwertig (`Option Bool`) modelliert. -/
structure EntgeltstrukturLageArt4Abs4 where
  /-- Gibt es im Betrieb/Unternehmen Arbeitnehmervertreter? -/
  arbeitnehmervertreterVorhanden : Bool
  /-- Falls Arbeitnehmervertreter vorhanden: Wurden die Kriterien mit ihnen vereinbart? -/
  mitArbeitnehmervertreternVereinbart : Option Bool
  /-- Objektive, geschlechtsneutrale Ausgestaltung ohne unmittelbaren oder mittelbaren
      Geschlechtsbezug (Art. 4 Abs. 4 Satz 1–2)? -/
  kriterienObjektivUndGeschlechtsneutral : Option Bool
  /-- Umfasst das System die vier unionsrechtlichen Pflichtfaktoren (Art. 4 Abs. 4 Satz 3)? -/
  umfasstKompetenzen : Bool
  umfasstBelastungen : Bool
  umfasstVerantwortung : Bool
  umfasstArbeitsbedingungen : Bool
  /-- Objektive, geschlechtsneutrale Anwendung ohne unmittelbare oder mittelbare Diskriminierung
      (Art. 4 Abs. 4 Satz 4)? -/
  anwendungDiskriminierungsfrei : Option Bool
  /-- Werden relevante soziale Kompetenzen i. e. S. angemessen (nicht unter-) bewertet? -/
  sozialeKompetenzenNichtUnterbewertet : Option Bool
  /-- Werden sonstige relevante nicht-technische Kompetenzen (*soft skills* / *compétences non
      techniques*, z. B. Organisation/Koordination) angemessen bewertet? -/
  sonstigeSoftSkillsNichtUnterbewertet : Option Bool
deriving DecidableEq, Repr

/-- Art. 4 Abs. 4: Entspricht die Entgeltstruktur des Arbeitgebers den Anforderungen für gleiche
    und gleichwertige Arbeit? -/
def entgeltstrukturKonformArt4Abs4 (l : LesartArt4Abs4SozialeKompetenzen)
    (e : EntgeltstrukturLageArt4Abs4) : Ergebnis :=
  let vierFaktoren : Ergebnis :=
    vonBool (e.umfasstKompetenzen && e.umfasstBelastungen &&
             e.umfasstVerantwortung && e.umfasstArbeitsbedingungen)
  let vertreterVereinbarung : Ergebnis :=
    if e.arbeitnehmervertreterVorhanden then
      vonOption e.mitArbeitnehmervertreternVereinbart
    else
      .ja
  let softSkillsPruefung : Ergebnis :=
    match l with
    | .deNurSozialeKompetenzen => vonOption e.sozialeKompetenzenNichtUnterbewertet
    | .enFrAlleNichtTechnischenSoftSkills =>
      undErgebnis (vonOption e.sozialeKompetenzenNichtUnterbewertet)
        (vonOption e.sonstigeSoftSkillsNichtUnterbewertet)
  undErgebnis vierFaktoren
    (undErgebnis vertreterVereinbarung
      (undErgebnis (vonOption e.kriterienObjektivUndGeschlechtsneutral)
        (undErgebnis (vonOption e.anwendungDiskriminierungsfrei) softSkillsPruefung)))

/-! ## 4. Entgelttransparenz vor der Beschäftigung (Art. 5) -/

/-- Sachverhalt zur vorvertraglichen Informationspflicht nach Art. 5 Abs. 1. -/
structure BewerberTransparenzLageArt5Abs1 where
  /-- Wurde das Einstiegsentgelt oder eine Einstiegsentgeltspanne mitgeteilt? -/
  einstiegsentgeltOderSpanneAngegeben : Bool
  /-- Beruht das angegebene Einstiegsentgelt / die Spanne auf objektiven, geschlechtsneutralen
      Kriterien (Art. 5 Abs. 1 Buchst. a)? -/
  beruhtAufObjektivenGeschlechtsneutralenKriterien : Option Bool
  /-- Wendet der Arbeitgeber auf die Stelle einen Tarifvertrag an? -/
  tarifvertragAnwendbar : Bool
  /-- Falls Tarifvertrag anwendbar: Wurden die einschlägigen Bestimmungen mitgeteilt (Buchst. b)? -/
  tarifvertragBestimmungenMitgeteilt : Bool
  /-- Rechtzeitige Bereitstellung (z. B. Ausschreibung, vor Vorstellungsgespräch oder sonst vor
      Vertragsschluss), sodass fundierte und transparente Verhandlungen gewährleistet sind? -/
  gewaehrleistetFundierteVerhandlung : Option Bool
deriving DecidableEq, Repr

/-- Art. 5 Abs. 1: Erfüllt der künftige Arbeitgeber die Entgelttransparenzpflicht vor der
    Beschäftigung? -/
def vorBeschaeftigungTransparenzKonformArt5Abs1
    (b : BewerberTransparenzLageArt5Abs1) : Ergebnis :=
  let tarifErfuellt : Bool := !b.tarifvertragAnwendbar || b.tarifvertragBestimmungenMitgeteilt
  undErgebnis (vonBool (b.einstiegsentgeltOderSpanneAngegeben && tarifErfuellt))
    (undErgebnis (vonOption b.beruhtAufObjektivenGeschlechtsneutralenKriterien)
      (vonOption b.gewaehrleistetFundierteVerhandlung))

/-- Gegenstand einer Frage des Arbeitgebers im Bewerbungsverfahren nach Art. 5 Abs. 2. -/
inductive BewerberFrageArt5Abs2 where
  /-- Frage nach dem einzelnen aktuellen Gehalt im laufenden Arbeitsverhältnis. -/
  | aktuellesGehaltEinzelwert
  /-- Frage nach der bisherigen Gehaltsentwicklung in laufenden oder früheren Verhältnissen. -/
  | bisherigeEntgeltentwicklung
  /-- Frage nach der eigenen künftigen Gehaltsvorstellung des Bewerbers (nicht verboten). -/
  | eigeneGehaltsvorstellung
deriving DecidableEq, Repr

/-- Sprachfassungs-Lesart zu `Art. 5 Abs. 2`:
    * **DE Art. 5 Abs. 2:** „nach ihrer **Entgeltentwicklung** in ihren laufenden oder früheren
      Beschäftigungsverhältnissen“ (während **DE ErwG 33** ausdrücklich „nach dem **aktuellen
      Entgelt** oder der bisherigen Entgeltentwicklung“ nennt).
    * **EN Art. 5 Abs. 2:** „about their **pay history** during their current or previous
      employment relationships“.
    * **FR Art. 5 Abs. 2:** „leur **historique de rémunération** au cours de leurs relations de
      travail actuelles ou antérieures“. -/
inductive LesartArt5Abs2Entgeltentwicklung where
  /-- Isoliert-wörtliche DE-Lesart: „Entgeltentwicklung“ erfasst nur den zeitlichen Verlauf, nicht
      eindeutig den punktuellen aktuellen Gehaltswert (widerspricht aber ErwG 33, EN und FR!). -/
  | deIsoliertNurEntwicklung
  /-- Unionsrechtliche Lesart (EN/FR + DE ErwG 33): Verbot erfasst sowohl das aktuelle Entgelt
      als auch die gesamte bisherige Vergütungshistorie. -/
  | unionsrechtlichInklAktuellesEntgelt
deriving DecidableEq, Repr

/-- Art. 5 Abs. 2: Ist die Frage des Arbeitgebers im Bewerbungsverfahren verboten? -/
def frageNachVerguetungVerbotenArt5Abs2 (l : LesartArt5Abs2Entgeltentwicklung)
    (frage : BewerberFrageArt5Abs2) : Ergebnis :=
  match frage with
  | .bisherigeEntgeltentwicklung => .ja
  | .eigeneGehaltsvorstellung => .nein
  | .aktuellesGehaltEinzelwert =>
    match l with
    | .deIsoliertNurEntwicklung => .offen
    | .unionsrechtlichInklAktuellesEntgelt => .ja

/-- Art. 5 Abs. 3: Genügen Stellenausschreibung, Berufsbezeichnung und Einstellungsverfahren den
    Anforderungen der Geschlechtsneutralität und Nichtdiskriminierung? -/
def stellenausschreibungKonformArt5Abs3
    (ausschreibungUndTitelGeschlechtsneutral : Option Bool)
    (einstellungsverfahrenNichtDiskriminierend : Option Bool) : Ergebnis :=
  undErgebnis (vonOption ausschreibungUndTitelGeschlechtsneutral)
    (vonOption einstellungsverfahrenNichtDiskriminierend)

/-! ## 5. Transparenz der Entgeltfestlegung und -entwicklung (Art. 6) -/

/-- Schwellenwert für die mitgliedstaatliche Befreiungsoption nach Art. 6 Abs. 2:
    „weniger als 50 Arbeitnehmer“ (`< 50`; ab `50` ist eine Befreiung unzulässig). -/
def schwelleEntgeltentwicklungArt6Abs2 : Nat := 50

/-- Art. 6 Abs. 2: Darf ein Mitgliedstaat diesen Arbeitgeber von der Verpflichtung im Zusammenhang
    mit der **Entgeltentwicklung** ausnehmen? Exakte Kante `49` (`true`) vs. `50` (`false`). -/
def kannVonEntgeltentwicklungAusgenommenWerdenArt6Abs2 (arbeitnehmerzahl : Nat) : Bool :=
  arbeitnehmerzahl < schwelleEntgeltentwicklungArt6Abs2

/-- Sachverhalt zur Transparenzpflicht nach Art. 6 Abs. 1–2. -/
structure EntgeltkriterienLageArt6 where
  arbeitnehmerzahl : Nat
  /-- Hat der Mitgliedstaat von der Befreiungsoption nach Art. 6 Abs. 2 Gebrauch gemacht? -/
  mitgliedstaatNutztBefreiungArt6Abs2 : Bool
  /-- Kriterien für die **Entgeltfestlegung** und **Entgelthöhen** leicht zugänglich gemacht? -/
  festlegungskriterienLeichtZugaenglich : Option Bool
  /-- Kriterien für die **Entgeltentwicklung** leicht zugänglich gemacht? -/
  entwicklungskriterienLeichtZugaenglich : Option Bool
  /-- Sind alle verwendeten Kriterien objektiv und geschlechtsneutral (Art. 6 Abs. 1 Satz 2)? -/
  kriterienObjektivUndGeschlechtsneutral : Option Bool
deriving DecidableEq, Repr

/-- Art. 6 Abs. 1–2: Erfüllt der Arbeitgeber seine Transparenzpflichten?
    Wichtig: Die Befreiung nach `Art. 6 Abs. 2` gilt **nur** bei `< 50` Arbeitnehmern **und**
    nur für die **Entgeltentwicklung** — niemals für die Kriterien der **Entgeltfestlegung** und
    **Entgelthöhen** und niemals für deren Objektivität und Geschlechtsneutralität! -/
def entgeltkriterienKonformArt6 (k : EntgeltkriterienLageArt6) : Ergebnis :=
  let entwicklungBefreit : Bool :=
    k.mitgliedstaatNutztBefreiungArt6Abs2 &&
    kannVonEntgeltentwicklungAusgenommenWerdenArt6Abs2 k.arbeitnehmerzahl
  let entwicklungErfuellt : Ergebnis :=
    if entwicklungBefreit then .ja else vonOption k.entwicklungskriterienLeichtZugaenglich
  undErgebnis (vonOption k.festlegungskriterienLeichtZugaenglich)
    (undErgebnis entwicklungErfuellt (vonOption k.kriterienObjektivUndGeschlechtsneutral))

/-! ## 6. Auskunftsrecht, 2-Monats-Frist und Verbot von Verschwiegenheitsklauseln (Art. 7) -/

/-- Höchstfrist für die Erteilung der Entgeltauskunft nach Art. 7 Abs. 4: **2 Monate** ab dem
    Tag der Antragstellung („innerhalb einer angemessenen Frist und auf jeden Fall innerhalb von
    zwei Monaten“). -/
def auskunftsfristMaxMonateArt7Abs4 : Nat := 2

/-- Antrags- und Übermittlungsweg nach Art. 7 Abs. 1–2. -/
inductive AuskunftsWegArt7 where
  | direktDurchArbeitnehmer
  | ueberArbeitnehmervertreter
  | ueberGleichbehandlungsstelle
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung einer Entgeltauskunft nach Art. 7 Abs. 1, 2 und 4 (einschließlich
    des Vorbehalts einer rechtmäßigen Kleingruppen-Umlenkung nach Art. 12 Abs. 3).
    Die Monatsangabe (`antwortImMonat`) folgt der Repo-Konvention aus `DSGVO.FristfallArt12`
    (Ordnungszahl des Kalendermonats nach Antragseingang bis zum Fristende nach Art. 3 Abs. 2
    Buchst. c VO (EWG, Euratom) Nr. 1182/71: `1` = innerhalb des ersten Monats, `0` wird ebenfalls
    als innerhalb des ersten Monats gewertet, `2` = innerhalb des zweiten Monats, `≥ 3` = nach
    Ablauf der 2-Monats-Höchstfrist). -/
structure AuskunftsErteilungLageArt7 where
  weg : AuskunftsWegArt7
  /-- Schriftliche Form gewahrt (Art. 7 Abs. 1)? -/
  schriftlicheForm : Bool
  /-- Individuelle Entgelthöhe des Arbeitnehmers enthalten? -/
  individuelleEntgelthoeheEnthalten : Bool
  /-- Durchschnittliche Entgelthöhen nach Geschlecht für die Gruppe gleicher/gleichwertiger Arbeit
      unmittelbar in der Auskunft an den Arbeitnehmer enthalten? -/
  durchschnittNachGeschlechtEnthalten : Bool
  /-- Art. 12 Abs. 3: Falls der Mitgliedstaat die Re-Identifizierungsschranke für Kleingruppen
      nutzt und die Gruppendurchschnitte rechtmäßig an Arbeitnehmervertreter, Arbeitsaufsichtsbehörde
      oder Gleichbehandlungsstelle umgelenkt wurden (mit Beratung des Arbeitnehmers ohne Offenlegung
      von Einzelentgelten), liegt kein Verstoß gegen Art. 7 vor! -/
  durchschnittNachArt12Abs3RechtmaessigUmgelenkt : Bool := false
  /-- Ordnungszahl des Kalendermonats nach Antragseingang, in dem die Auskunft erteilt wird
      (`≤ 2` = innerhalb der 2-Monats-Höchstfrist bis zum Fristende nach Art. 3 Abs. 2 Buchst. c
      VO (EWG, Euratom) Nr. 1182/71; `≥ 3` = nach Ablauf von zwei Monaten). -/
  antwortImMonat : Nat
  /-- Wurde die Auskunft innerhalb der 2-Monats-Grenze zugleich „innerhalb einer angemessenen
      Frist“ erteilt (unbestimmter Rechtsbegriff in Art. 7 Abs. 4)? -/
  innerhalbZweiMonateAuchAngemessen : Option Bool
deriving DecidableEq, Repr

/-- Art. 7 Abs. 4: Ist die absolute 2-Monats-Höchstfrist gewahrt? Exakte Kante `2` (innerhalb des
    2. Monats bis zum Fristende nach Art. 3 Abs. 2 Buchst. c VO 1182/71) vs. `3` (nach Ablauf). -/
def auskunftsHoechstfristEingehaltenArt7Abs4 (antwortImMonat : Nat) : Bool :=
  antwortImMonat ≤ auskunftsfristMaxMonateArt7Abs4

/-- Art. 7 Abs. 1, 2 und 4 (i. V. m. Art. 12 Abs. 3): Entspricht die erteilte Auskunft den
    unionsrechtlichen Anforderungen?
    * Die Pflicht zur Mitteilung der geschlechtsspezifischen Gruppendurchschnitte ist entweder
      durch direkte Angabe (`durchschnittNachGeschlechtEnthalten = true`) **oder** durch
      rechtmäßige Umlenkung bei Kleingruppen nach `Art. 12 Abs. 3`
      (`durchschnittNachArt12Abs3RechtmaessigUmgelenkt = true`) gewahrt.
    * Überschreitung der 2-Monats-Höchstfrist (`antwortImMonat > 2`) führt zwingend zu `.nein`.
    * Innerhalb der 2 Monate bleibt die Angemessenheit (Art. 7 Abs. 4: „innerhalb einer
      angemessenen Frist“) dreiwertig prüfbar (`.offen`, falls nicht bewertet). -/
def auskunftKonformArt7Abs1Bis4 (a : AuskunftsErteilungLageArt7) : Ergebnis :=
  let durchschnittErfuellt : Bool :=
    a.durchschnittNachGeschlechtEnthalten || a.durchschnittNachArt12Abs3RechtmaessigUmgelenkt
  if !a.schriftlicheForm || !a.individuelleEntgelthoeheEnthalten ||
     !durchschnittErfuellt ||
     !auskunftsHoechstfristEingehaltenArt7Abs4 a.antwortImMonat then
    .nein
  else
    vonOption a.innerhalbZweiMonateAuchAngemessen

/-- Art. 7 Abs. 3: Erfüllt der Arbeitgeber die jährliche Hinweispflicht gegenüber allen Arbeitnehmern? -/
def jahresHinweisKonformArt7Abs3
    (jaehrlichAlleArbeitnehmerInformiert : Bool)
    (ueberRechtUndSchritteInformiert : Bool) : Bool :=
  jaehrlichAlleArbeitnehmerInformiert && ueberRechtUndSchritteInformiert

/-- Gegenstand und Zweck einer arbeitsvertraglichen Vertraulichkeits- oder Verwendungsbeschränkung
    im Verhältnis von Art. 7 Abs. 5 und Art. 7 Abs. 6. -/
inductive EntgeltDatenKategorieArt7 where
  /-- Eigenes Entgelt / eigene Entgelthöhe des Arbeitnehmers (Art. 7 Abs. 5). -/
  | eigenesEntgelt
  /-- Über Art. 7 erhaltene Daten anderer Gruppen / Durchschnitte (Art. 7 Abs. 6). -/
  | drittUndGruppendatenArt7
deriving DecidableEq, Repr

/-- Art. 7 Abs. 5 und Abs. 6: Darf der Arbeitgeber durch Vertragsklausel oder Weisung verhindern,
    dass der Arbeitnehmer die betreffenden Entgeltinformationen offenlegt bzw. außerhalb der
    Durchsetzung des Rechts auf gleiches Entgelt verwendet?
    * **Art. 7 Abs. 5:** Vertragsklauseln, die Arbeitnehmer an der Offenlegung ihres **eigenen
      Entgelts** hindern (Gehaltsverschwiegenheitsklauseln), sind stets unzulässig (`.nein`),
      sobald die Offenlegung der Durchsetzung des Grundsatzes des gleichen Entgelts dient
      (und nach Art. 7 Abs. 5 Satz 2 allgemein als vertragliches Offenlegungsverbot zu untersagen).
    * **Art. 7 Abs. 6:** Nur für **Dritt- oder Gruppendaten** nach Art. 7 (nicht eigenes Entgelt!) darf
      der Arbeitgeber eine Zweckbindung auf die Ausübung des Rechts auf gleiches Entgelt verlangen. -/
def verwendungsbeschraenkungZulaessigArt7Abs5Und6
    (kategorie : EntgeltDatenKategorieArt7)
    (dientRechtAufGleichesEntgelt : Bool) : Bool :=
  match kategorie with
  | .eigenesEntgelt => false
  | .drittUndGruppendatenArt7 => !dientRechtAufGleichesEntgelt

/-! ## 7. Zugänglichkeit von Informationen (Art. 8) -/

/-- Sachverhalt zur Barrierefreiheitsprüfung nach Art. 8 (für Art. 5, 6 und 7). -/
structure BarrierefreiheitLageArt8 where
  /-- Betrifft die Information einen der in Art. 8 genannten Artikel (Art. 5, 6 oder 7)? -/
  ausArt5Bis7 : Bool
  /-- Ist das bereitgestellte Format für Personen mit Behinderungen zugänglich und trägt es deren
      besonderen Bedürfnissen Rechnung (Art. 8 i. V. m. ErwG 37)? -/
  formatZugaenglichUndBeduerfnisgerecht : Option Bool
deriving DecidableEq, Repr

/-- Art. 8: Genügt die Informationsbereitstellung (an Arbeitnehmer oder Stellenbewerber) der
    Barrierefreiheitspflicht?
    * Ist `ausArt5Bis7 = false`, ist Art. 8 **nicht einschlägig** (betrifft keine Information nach
      Art. 5, 6 oder 7); das Ergebnis `.offen` bringt zum Ausdruck, dass Art. 8 keinen Maßstab
      trifft (unbeschadet sonstiger Barrierefreiheitspflichten nach Unions- oder nationalem Recht). -/
def barrierefreiheitKonformArt8 (b : BarrierefreiheitLageArt8) : Ergebnis :=
  if !b.ausArt5Bis7 then .offen
  else vonOption b.formatZugaenglichUndBeduerfnisgerecht

/-! ## Beweise, beidseitige Grenzsätze und Nicht-Leerheits-Zeugen (Art. 1–8) -/

/-- Art. 2 Abs. 1–2: Öffentliche und private Arbeitgeber sind gleichermaßen erfasst; echte
    Selbstständige fallen heraus; ungeklärter Arbeitnehmerstatus (ErwG 18) bleibt ehrlich `.offen`. -/
theorem art2_geltungsbereich_sektoren_und_status :
    let oeffAN : GeltungsbereichLageArt2 :=
      { sektor := .oeffentlich, personenStatus := .arbeitnehmer
        beschaeftigungsverhaeltnisNachRechtOderEuGH := some true
        normbereich := .laufendeTransparenzArt6Bis10 }
    let privAN : GeltungsbereichLageArt2 := { oeffAN with sektor := .privat }
    let plattformOffen : GeltungsbereichLageArt2 :=
      { oeffAN with beschaeftigungsverhaeltnisNachRechtOderEuGH := none }
    let selbststaendig : GeltungsbereichLageArt2 :=
      { oeffAN with personenStatus := .echterSelbststaendiger }
    imGeltungsbereichArt2 .systematischEffetUtile oeffAN = .ja ∧
    imGeltungsbereichArt2 .systematischEffetUtile privAN = .ja ∧
    imGeltungsbereichArt2 .systematischEffetUtile plattformOffen = .offen ∧
    imGeltungsbereichArt2 .systematischEffetUtile selbststaendig = .nein := by
  decide

/-- Art. 2 Abs. 3 vs. Art. 8 & Kapitel III (sowie Doppelstatus interner Bewerber):
    * Externe Stellenbewerber sind bei `Art. 5` und `Art. 8` (ausdrückliche Nennung im Normtext!)
      unter beiden Lesarten erfasst (`.ja`), bei laufenden Beschäftigtenrechten (`Art. 6–10`) nie
      (`.nein`), während `Kapitel III` zwischen strenger Wortlautlesart (`.nein`) und systematischer
      *Effet-utile*-Lesart (`.ja`) divergiert.
    * Interne Bewerber (`.internerBewerber`) genießen dank Doppelstatus zugleich `Art. 5` (`.ja`),
      `Art. 8` (`.ja`) und die laufenden Arbeitnehmerrechte (`Art. 6–10` → `.ja`). -/
theorem art2_3_stellenbewerber_lesarten_divergenz :
    let bewArt5 : GeltungsbereichLageArt2 :=
      { sektor := .privat, personenStatus := .stellenbewerber
        beschaeftigungsverhaeltnisNachRechtOderEuGH := none
        normbereich := .vorBeschaeftigungArt5 }
    let bewArt8 : GeltungsbereichLageArt2 := { bewArt5 with normbereich := .barrierefreiheitArt8 }
    let bewKapIII : GeltungsbereichLageArt2 :=
      { bewArt5 with normbereich := .rechtsdurchsetzungKapitelIII }
    let bewLaufend : GeltungsbereichLageArt2 :=
      { bewArt5 with normbereich := .laufendeTransparenzArt6Bis10 }
    let internArt5 : GeltungsbereichLageArt2 :=
      { sektor := .privat, personenStatus := .internerBewerber
        beschaeftigungsverhaeltnisNachRechtOderEuGH := some true
        normbereich := .vorBeschaeftigungArt5 }
    let internLaufend : GeltungsbereichLageArt2 :=
      { internArt5 with normbereich := .laufendeTransparenzArt6Bis10 }
    imGeltungsbereichArt2 .strengerWortlautArt2Abs3 bewArt5 = .ja ∧
    imGeltungsbereichArt2 .systematischEffetUtile bewArt5 = .ja ∧
    imGeltungsbereichArt2 .strengerWortlautArt2Abs3 bewArt8 = .ja ∧
    imGeltungsbereichArt2 .systematischEffetUtile bewArt8 = .ja ∧
    imGeltungsbereichArt2 .strengerWortlautArt2Abs3 bewKapIII = .nein ∧
    imGeltungsbereichArt2 .systematischEffetUtile bewKapIII = .ja ∧
    imGeltungsbereichArt2 .systematischEffetUtile bewLaufend = .nein ∧
    imGeltungsbereichArt2 .strengerWortlautArt2Abs3 internArt5 = .ja ∧
    imGeltungsbereichArt2 .strengerWortlautArt2Abs3 internLaufend = .ja := by
  decide

/-- Art. 3 Abs. 1 Buchst. c: Symmetrische Basispunkt-Rundung zur Null hin, Behandlung
    eingeschlechtlicher Gruppen (`none` statt `100 %` bei fehlenden Frauen oder Männern) sowie
    exakte ganzzahlige Cent-Schwellen (`5,000 %` vs. `5,005 %`). -/
theorem art3_1_c_entgeltgefaelle_berechnung_und_nenner_null :
    entgeltgefaelleVorzeichenBpArt3Abs1c (some 4750000) (some 5000000) = some 500 ∧
    entgeltgefaelleBetragBpArt3Abs1c (some 4750000) (some 5000000) = some 500 ∧
    entgeltgefaelleVorzeichenBpArt3Abs1c (some 5250000) (some 5000000) = some (-500) ∧
    entgeltgefaelleBetragBpArt3Abs1c (some 5250000) (some 5000000) = some 500 ∧
    entgeltgefaelleVorzeichenBpArt3Abs1c (some 5000001) (some 5000000) = some 0 ∧
    entgeltgefaelleVorzeichenBpArt3Abs1c (some 4999999) (some 5000000) = some 0 ∧
    entgeltgefaelleVorzeichenBpArt3Abs1c none (some 5000000) = none ∧
    entgeltgefaelleVorzeichenBpArt3Abs1c (some 4000000) none = none ∧
    entgeltgefaelleVorzeichenBpArt3Abs1c (some 4000000) (some 0) = none ∧
    entgeltgefaelleBetragBpArt3Abs1c (some 4749750) (some 5000000) = some 500 ∧
    gefaelleMindestensFuenfProzentExakt (some 4750000) (some 5000000) = some true ∧
    gefaelleMehrAlsFuenfProzentExakt (some 4750000) (some 5000000) = some false ∧
    gefaelleMehrAlsFuenfProzentExakt (some 4749750) (some 5000000) = some true := by
  decide

/-- Art. 3 Abs. 1 Buchst. a & Abs. 3: Variable Geld- und Sachleistungen zählen zum Entgelt;
    intersektionelle Diskriminierung löst keine zusätzlichen Datenerhebungspflichten aus. -/
theorem art3_entgeltbestandteile_und_abs3_keine_datenerhebung :
    istEntgeltArt3Abs1a .grundOderMindestlohn = true ∧
    istEntgeltArt3Abs1a .ergaenzendVariabelGeld = true ∧
    istEntgeltArt3Abs1a .ergaenzendVariabelSachleistung = true ∧
    istEntgeltArt3Abs1a .ohneDienstverhaeltnisBezug = false ∧
    datenerhebungspflichtAndereSchutzgruendeArt3Abs3 = false := by
  decide

/-- Art. 4 Abs. 4 Satz 5 (DE vs. EN/FR): Wird eine nicht-technische Organisationskompetenz
    (*soft skill*) unterbewertet, während soziale Kompetenzen i. e. S. angemessen bewertet sind,
    divergieren DE-Lesart (`.ja`) und EN/FR-Lesart (`.nein`). Fehlt einer der vier Pflichtfaktoren,
    scheitert die Entgeltstruktur unter beiden Lesarten (`.nein`). -/
theorem art4_4_soft_skills_sprachdivergenz_und_pflichtfaktoren :
    let fallSoftSkillUnterbewertet : EntgeltstrukturLageArt4Abs4 :=
      { arbeitnehmervertreterVorhanden := true
        mitArbeitnehmervertreternVereinbart := some true
        kriterienObjektivUndGeschlechtsneutral := some true
        umfasstKompetenzen := true
        umfasstBelastungen := true
        umfasstVerantwortung := true
        umfasstArbeitsbedingungen := true
        anwendungDiskriminierungsfrei := some true
        sozialeKompetenzenNichtUnterbewertet := some true
        sonstigeSoftSkillsNichtUnterbewertet := some false }
    let fallOhneBelastungen : EntgeltstrukturLageArt4Abs4 :=
      { fallSoftSkillUnterbewertet with
        umfasstBelastungen := false
        sonstigeSoftSkillsNichtUnterbewertet := some true }
    let fallOffen : EntgeltstrukturLageArt4Abs4 :=
      { fallSoftSkillUnterbewertet with
        anwendungDiskriminierungsfrei := none
        sonstigeSoftSkillsNichtUnterbewertet := some true }
    entgeltstrukturKonformArt4Abs4 .deNurSozialeKompetenzen fallSoftSkillUnterbewertet = .ja ∧
    entgeltstrukturKonformArt4Abs4 .enFrAlleNichtTechnischenSoftSkills fallSoftSkillUnterbewertet = .nein ∧
    entgeltstrukturKonformArt4Abs4 .deNurSozialeKompetenzen fallOhneBelastungen = .nein ∧
    entgeltstrukturKonformArt4Abs4 .enFrAlleNichtTechnischenSoftSkills fallOhneBelastungen = .nein ∧
    entgeltstrukturKonformArt4Abs4 .enFrAlleNichtTechnischenSoftSkills fallOffen = .offen := by
  decide

/-- Art. 5 Abs. 2 (DE vs. EN/FR + ErwG 33): Die Frage nach der bisherigen Gehaltsentwicklung ist
    stets verboten (`.ja`), die Frage nach der eigenen Gehaltsvorstellung stets zulässig (`.nein`);
    bei der isolierten Frage nach dem aktuellen Einzelgehalt weicht der verengte DE-Wortlaut
    („Entgeltentwicklung“ → `.offen`) von EN/FR/ErwG 33 (`.ja`) ab. -/
theorem art5_2_gehaltsfrage_sprachdivergenz :
    frageNachVerguetungVerbotenArt5Abs2 .deIsoliertNurEntwicklung .bisherigeEntgeltentwicklung = .ja ∧
    frageNachVerguetungVerbotenArt5Abs2 .unionsrechtlichInklAktuellesEntgelt .bisherigeEntgeltentwicklung = .ja ∧
    frageNachVerguetungVerbotenArt5Abs2 .deIsoliertNurEntwicklung .aktuellesGehaltEinzelwert = .offen ∧
    frageNachVerguetungVerbotenArt5Abs2 .unionsrechtlichInklAktuellesEntgelt .aktuellesGehaltEinzelwert = .ja ∧
    frageNachVerguetungVerbotenArt5Abs2 .unionsrechtlichInklAktuellesEntgelt .eigeneGehaltsvorstellung = .nein := by
  decide

/-- Art. 5 Abs. 1: Nicht-Leerheit — fehlende Tarifvertragsangabe bei tarifgebundener Stelle führt
    trotz angegebener Gehaltsspanne zu `.nein`. -/
theorem art5_1_vorvertragliche_transparenz_beispiele :
    let konform : BewerberTransparenzLageArt5Abs1 :=
      { einstiegsentgeltOderSpanneAngegeben := true
        beruhtAufObjektivenGeschlechtsneutralenKriterien := some true
        tarifvertragAnwendbar := true
        tarifvertragBestimmungenMitgeteilt := true
        gewaehrleistetFundierteVerhandlung := some true }
    let ohneTarifAngabe : BewerberTransparenzLageArt5Abs1 :=
      { konform with tarifvertragBestimmungenMitgeteilt := false }
    let verhandlungOffen : BewerberTransparenzLageArt5Abs1 :=
      { konform with gewaehrleistetFundierteVerhandlung := none }
    vorBeschaeftigungTransparenzKonformArt5Abs1 konform = .ja ∧
    vorBeschaeftigungTransparenzKonformArt5Abs1 ohneTarifAngabe = .nein ∧
    vorBeschaeftigungTransparenzKonformArt5Abs1 verhandlungOffen = .offen := by
  decide

/-- Beidseitige Schwellengrenze nach Art. 6 Abs. 2: `49` Arbeitnehmer (Befreiung für
    Entgeltentwicklung zulässig) vs. `50` Arbeitnehmer (Befreiung unionsrechtlich ausgeschlossen). -/
theorem art6_2_schwelle_49_vs_50_grenze :
    kannVonEntgeltentwicklungAusgenommenWerdenArt6Abs2 49 = true ∧
    kannVonEntgeltentwicklungAusgenommenWerdenArt6Abs2 50 = false := by
  decide

/-- Art. 6 Abs. 1–2: Beidseitige Prüfung der Kante `49` vs. `50` sowie Nachweis, dass selbst ein
    Kleinbetrieb (`49` AN) bei aktiver MS-Befreiung nur von den **Entgeltentwicklungskriterien**,
    niemals aber von den **Entgeltfestlegungskriterien** befreit ist! -/
theorem art6_teilbefreiung_kante_49_vs_50_und_festlegungspflicht :
    let betrieb49 : EntgeltkriterienLageArt6 :=
      { arbeitnehmerzahl := 49
        mitgliedstaatNutztBefreiungArt6Abs2 := true
        festlegungskriterienLeichtZugaenglich := some true
        entwicklungskriterienLeichtZugaenglich := some false
        kriterienObjektivUndGeschlechtsneutral := some true }
    let betrieb50 : EntgeltkriterienLageArt6 := { betrieb49 with arbeitnehmerzahl := 50 }
    let betrieb49OhneFestlegung : EntgeltkriterienLageArt6 :=
      { betrieb49 with festlegungskriterienLeichtZugaenglich := some false }
    entgeltkriterienKonformArt6 betrieb49 = .ja ∧
    entgeltkriterienKonformArt6 betrieb50 = .nein ∧
    entgeltkriterienKonformArt6 betrieb49OhneFestlegung = .nein := by
  decide

/-- Beidseitige Fristgrenze nach Art. 7 Abs. 4 (`2` vs. `3` als Ordnungszahl des Kalendermonats
    nach Art. 3 Abs. 2 Buchst. c VO 1182/71) sowie Vorbehalt der rechtmäßigen Kleingruppen-Umlenkung
    nach Art. 12 Abs. 3 (kein Art.-7-Verstoß bei zulässiger indirekter Auskunft). -/
theorem art7_4_zwei_monats_frist_grenze :
    let frist2Konform : AuskunftsErteilungLageArt7 :=
      { weg := .direktDurchArbeitnehmer
        schriftlicheForm := true
        individuelleEntgelthoeheEnthalten := true
        durchschnittNachGeschlechtEnthalten := true
        durchschnittNachArt12Abs3RechtmaessigUmgelenkt := false
        antwortImMonat := 2
        innerhalbZweiMonateAuchAngemessen := some true }
    let frist2Offen : AuskunftsErteilungLageArt7 :=
      { frist2Konform with innerhalbZweiMonateAuchAngemessen := none }
    let frist3ZuSpaet : AuskunftsErteilungLageArt7 :=
      { frist2Konform with antwortImMonat := 3 }
    let kleingruppeOhneUmleitung : AuskunftsErteilungLageArt7 :=
      { frist2Konform with
        durchschnittNachGeschlechtEnthalten := false
        durchschnittNachArt12Abs3RechtmaessigUmgelenkt := false }
    let kleingruppeMitArt12Abs3Umleitung : AuskunftsErteilungLageArt7 :=
      { frist2Konform with
        weg := .ueberArbeitnehmervertreter
        durchschnittNachGeschlechtEnthalten := false
        durchschnittNachArt12Abs3RechtmaessigUmgelenkt := true }
    auskunftsHoechstfristEingehaltenArt7Abs4 2 = true ∧
    auskunftsHoechstfristEingehaltenArt7Abs4 3 = false ∧
    auskunftKonformArt7Abs1Bis4 frist2Konform = .ja ∧
    auskunftKonformArt7Abs1Bis4 frist2Offen = .offen ∧
    auskunftKonformArt7Abs1Bis4 frist3ZuSpaet = .nein ∧
    auskunftKonformArt7Abs1Bis4 kleingruppeOhneUmleitung = .nein ∧
    auskunftKonformArt7Abs1Bis4 kleingruppeMitArt12Abs3Umleitung = .ja := by
  decide

/-- Art. 7 Abs. 5 vs. Abs. 6: Gehaltsverschwiegenheitsklauseln über das eigene Entgelt sind stets
    unzulässig (`false`); eine Zweckbindung auf das Recht auf gleiches Entgelt ist nur für
    über Art. 7 erlangte Dritt- oder Gruppendaten zulässig. -/
theorem art7_5_und_6_verschwiegenheitsverbot_asymmetrie :
    verwendungsbeschraenkungZulaessigArt7Abs5Und6 .eigenesEntgelt true = false ∧
    verwendungsbeschraenkungZulaessigArt7Abs5Und6 .eigenesEntgelt false = false ∧
    verwendungsbeschraenkungZulaessigArt7Abs5Und6 .drittUndGruppendatenArt7 true = false ∧
    verwendungsbeschraenkungZulaessigArt7Abs5Und6 .drittUndGruppendatenArt7 false = true := by
  decide

/-- Art. 8: Nicht-Leerheits-Zeugen für barrierefreie vs. unzugängliche Informationsbereitstellung
    sowie den nicht einschlägigen Fall (`ausArt5Bis7 = false` → `.offen` i. S. v. Art. 8 nicht
    einschlägig). -/
theorem art8_barrierefreiheit_beispiele :
    barrierefreiheitKonformArt8 ⟨true, some true⟩ = .ja ∧
    barrierefreiheitKonformArt8 ⟨true, some false⟩ = .nein ∧
    barrierefreiheitKonformArt8 ⟨true, none⟩ = .offen ∧
    barrierefreiheitKonformArt8 ⟨false, some true⟩ = .offen := by
  decide

/-- Universelle Struktursätze zu Art. 3 Abs. 1 Buchst. c, Art. 5 Abs. 3, Art. 6 Abs. 2, Art. 7 Abs. 3
    und Art. 7 Abs. 5: Eingeschlechtliche Gruppen und Nenner-Null bleiben stets undefiniert; die
    `< 50`-Kante trennt exakt; Gehaltsverschwiegenheitsklauseln über das eigene Entgelt sind
    universell unzulässig. -/
theorem art3_5_6_7_universelle_struktursaetze :
    (∀ w : Option Nat, entgeltgefaelleVorzeichenBpArt3Abs1c w (some 0) = none) ∧
    (∀ m : Option Nat, entgeltgefaelleVorzeichenBpArt3Abs1c none m = none) ∧
    (∀ n : Nat, kannVonEntgeltentwicklungAusgenommenWerdenArt6Abs2 n = true ↔ n < 50) ∧
    (∀ b : Bool, verwendungsbeschraenkungZulaessigArt7Abs5Und6 .eigenesEntgelt b = false) ∧
    stellenausschreibungKonformArt5Abs3 (some true) (some true) = .ja ∧
    stellenausschreibungKonformArt5Abs3 (some false) (some true) = .nein ∧
    stellenausschreibungKonformArt5Abs3 (some true) none = .offen ∧
    jahresHinweisKonformArt7Abs3 true true = true ∧
    jahresHinweisKonformArt7Abs3 true false = false := by
  refine ⟨?_, ?_, ?_, ?_, by decide, by decide, by decide, by decide, by decide⟩
  · intro w; cases w <;> rfl
  · intro m; rfl
  · intro n
    unfold kannVonEntgeltentwicklungAusgenommenWerdenArt6Abs2 schwelleEntgeltentwicklungArt6Abs2
    exact decide_eq_true_iff
  · intro b; rfl

end EuLawLean.Entgelttransparenz
