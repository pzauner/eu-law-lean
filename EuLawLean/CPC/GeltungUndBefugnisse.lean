import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# CPC-Verordnung: Geltungsbereich, Verstoßkategorien, Verjährung und Mindestbefugnisse (Art. 1–10, 41–42 VO (EU) 2017/2394)

Fassung: Konsolidierte Fassung vom 12. 9. 2026 (`02017R2394-20260912`, einschließlich der
Änderungen durch Geoblocking-VO (EU) 2018/302 [M1], DIRL (EU) 2019/770 [M2], WKRL (EU) 2019/771
[M3], Data Act VO (EU) 2023/2854 [M4], Recht-auf-Reparatur-RL (EU) 2024/1799 [M5] samt
Berichtigung ABl. L 90848 vom 7. 10. 2026 [C1] sowie ODR-Aufhebungs-VO (EU) 2024/3228 [M6]) der
Verordnung (EU) 2017/2394 des Europäischen Parlaments und des Rates vom 12. Dezember 2017 über die
Zusammenarbeit zwischen den für die Durchsetzung der Verbraucherschutzgesetze zuständigen
nationalen Behörden und zur Aufhebung der Verordnung (EG) Nr. 2006/2004; ergänzend Erstfassung
ABl. L 345 vom 27. 12. 2017, S. 1 (`32017R2394`) ausschließlich für Erwägungsgründe (ErwG 5, 6,
13, 14, 16, 18, 19, 46, 50, 52).

Quellen- und Geltungshinweise (streng anhand `02017R2394-20260912`):
* **Geltungsbeginn und Aufhebung der Vorgängerverordnung (Art. 41–42):** Die Verordnung gilt ab
  dem **17. Januar 2020** (`20200117`) und hebt die Verordnung (EG) Nr. 2006/2004 mit Wirkung von
  diesem Tag auf.
* **Keine unionsrechtlich harmonisierte Verjährungsfrist in Art. 4:** Anders als im ursprünglichen
  Kommissionsentwurf (der eine einheitliche 5-jährige Verjährungsfrist vorsah) harmonisiert der
  verabschiedete **Art. 4** die Verjährungsfristen für Durchsetzungsmaßnahmen nach Art. 9 Abs. 4
  **nicht**, sondern verpflichtet lediglich jede zentrale Verbindungsstelle, der Kommission die im
  eigenen Mitgliedstaat geltenden nationalen Verjährungsfristen mitzuteilen. Eine harte
  unionsrechtliche 5-Jahres-Frist findet sich in der CPC-VO stattdessen in **Art. 35 Abs. 3
  UAbs. 2** als **Höchstspeicherfrist** für Verstoßdaten in der elektronischen Datenbank (modelliert
  in `EuLawLean.CPC.KoordinationUndAlarme`).
* **Veralteter Verweis in Art. 2 Abs. 5:** Art. 2 Abs. 5 lässt weiterhin die zum 25. 6. 2023 durch
  Art. 21 Verbandsklagen-RL (EU) 2020/1828 aufgehobene **Richtlinie 2009/22/EG** unberührt; über
  die gesetzliche Umleitungsnorm des Art. 21 UAbs. 2 RL (EU) 2020/1828 gilt der Verweis rechtlich
  als Verweis auf die Verbandsklagen-RL fort.
* **Ausschluss des Amtshilfemechanismus in Art. 2 Abs. 10:** Kapitel III (bilaterale Amtshilfe
  nach Art. 11–14) gilt nicht für Verstöße innerhalb der Union gegen die Wohnimmobilienkredit-RL
  2014/17/EU (Anhang Nr. 23) und die Zahlungskonten-RL 2014/92/EU (Anhang Nr. 24), während
  koordinierte Aktionen nach Kapitel IV (mit EBA als Beobachter nach Art. 23 Abs. 3) anwendbar
  bleiben.
* **Redaktionelles Kasusversehen in der deutschen Fassung des Art. 9 Abs. 3 Buchst. a:** Im
  amtlichen Konsolidierungstext steht „in Bezug auf einem Verstoß“ (statt „einen Verstoß“); das
  wörtliche Zitat gibt die amtliche Fassung unverändert wieder.

Modelliert:
* **Art. 1, Art. 2 Abs. 1, 10, Art. 3 Nr. 1–5, 11–12, 14–15, Art. 41–42:** Zeitlicher und
  sachlicher Anwendungsbereich (B2C-Beschränkung, Anhang-Rechtsakt, kollektive Verbraucherinteressen,
  Einbeziehung bereits eingestellter Verstöße) sowie exakte Abgrenzung der drei Verstoßkategorien:
  - **Verstoß innerhalb der Union (Art. 3 Nr. 2):** Verbraucher in mindestens **1** anderen
    Mitgliedstaat als dem Anknüpfungsmitgliedstaat (Ursprung/Ort, Niederlassung oder
    Beweismittel/Vermögenswerte);
  - **Weitverbreiteter Verstoß (Art. 3 Nr. 3):** Buchst. a — mindestens **2** andere
    Mitgliedstaaten als der Anknüpfungsmitgliedstaat; Buchst. b — derselbe Unternehmer, gleichzeitig
    in mindestens **3** Mitgliedstaaten mit gemeinsamen Merkmalen;
  - **Weitverbreiteter Verstoß mit Unions-Dimension (Art. 3 Nr. 4):** weitverbreiteter Verstoß in
    mindestens **zwei Dritteln der Mitgliedstaaten** (`3 * betroffeneMS ≥ 2 * 27`, fest auf die
    27 EU-Mitgliedstaaten bezogen und aus den Verstoßzählern abgeleitet: exakt `18` vs. `17`), die
    zusammen mindestens **zwei Drittel der Bevölkerung der Union** ausmachen
    (`3 * betroffeneBev ≥ 2 * gesamtBev`, exakt ohne Division/Rundungsverlust).
* **Art. 4:** Benachrichtigungspflicht der zentralen Verbindungsstelle über nationale
  Verjährungsfristen und formale Abbildung der fehlenden Harmonisierung (nationales Verjährungsrecht
  → `.offen`, Fragmentierungsrisiko im grenzüberschreitenden Fall).
* **Art. 5, Art. 7:** Behördenbenennung, Inländergleichbehandlung (Art. 5 Abs. 2) sowie Anweisung
  benannter Stellen (Art. 7 Abs. 1, 3: zwingender Behördenkonsens und Auffangpflicht der
  anweisenden Behörde).
* **Art. 9 Abs. 1–8 und Art. 10 Abs. 1–2:** Mindestermittlungsbefugnisse (Abs. 3 Buchst. a–d,
  einschließlich verdeckter Testeinkäufe Buchst. d), Mindestdurchsetzungsbefugnisse (Abs. 4
  Buchst. a–h, einschließlich **Ultima-ratio-Voraussetzungen** für Online-Schnittstellen-, Hosting-
  und Domain-Sperrungen/Entfernungen in Buchst. g Ziff. i–iii), **Sanktionsbindung an den
  Anhang-Rechtsakt** (Abs. 5 Satz 1 vs. nationales Recht nach Satz 2), Amtswegigkeit (Abs. 6),
  Veröffentlichungsbefugnis (Abs. 7) sowie die vier Ausübungswege und das Verhältnismäßigkeits- und
  Charta-Gebot des Art. 10 Abs. 1–2.

Nicht modelliert:
* Innerstaatliche Behördenorganisation und Haushaltsausstattung (Art. 5 Abs. 3–5, Art. 6) sowie
  Mitteilungs- und Listenführungspflichten gegenüber der Kommission (Art. 8).
* Nationale gerichtliche Vorabgenehmigungsvorbehalte für Durchsuchungen oder Sperranordnungen
  (Art. 10 Abs. 2, ErwG 19): werden als expliziter Parameter `nationalesVerfahrensrechtEingehalten`
  ohne Standardwert übergeben und führen bei `none` ehrlich zu `.offen`.
* Amtshilfemechanismus, koordinierte Aktionen, Warnmeldungen und 5-Jahres-Datenbankfrist
  (Art. 11–28, 35 Abs. 3): folgen in `EuLawLean.CPC.KoordinationUndAlarme`; Anhang und
  Cross-Act-Durchsetzungsbrücken folgen in `EuLawLean.CPC.AnhangUndDurchsetzungsbruecken`.
-/

namespace EuLawLean.CPC

open EuLawLean

/-- Verordnung (EU) 2017/2394 über die Zusammenarbeit im Verbraucherschutz (CPC-VO) in der
    konsolidierten Fassung vom 12. 9. 2026. -/
def cpcVO : Rechtsakt where
  celex := "02017R2394-20260912"
  kurz := "CPC-VO"
  titel := "Verordnung (EU) 2017/2394 über die Zusammenarbeit zwischen den für die Durchsetzung der Verbraucherschutzgesetze zuständigen nationalen Behörden"
  fassung := "Konsolidierte Fassung vom 12. 9. 2026 (inkl. M1–M6 und Berichtigung C1 L 90848/2026); Erwägungsgründe aus Erstfassung 32017R2394"

/-- Kalenderstichtag im ganzzahligen Format `JJJJMMTT`. -/
abbrev DatumZahl := Nat

/-- Anwendungsbeginn der CPC-VO und Aufhebung der VO (EG) Nr. 2006/2004 (Art. 41, Art. 42 UAbs. 2):
    17. Januar 2020. -/
def stichtagCpcGeltung : DatumZahl := 20200117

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

/-- Überführung einer unsicheren Tatsache oder Wertung (`Option Bool`) in ein ehrliches `Ergebnis`. -/
def optionBoolZuErgebnis : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## Wörtliche Zitate (`02017R2394-20260912`, Erwägungsgründe aus `32017R2394`) -/

def erwg5 : Zitat := zitat "32017R2394" "ErwG 5"
  "Die Verbraucher sollten auch vor Verstößen nach dieser Verordnung geschützt werden, die bereits \
  eingestellt wurden, aber deren schädigende Folgen noch nachwirken können."

def erwg6 : Zitat := zitat "32017R2394" "ErwG 6"
  "Die zuständigen Behörden sollten über Mindestbefugnisse zur Ermittlung und Durchsetzung \
  verfügen, damit sie diese Verordnung anwenden, rascher und effizienter miteinander kooperieren \
  und Unternehmer davon abhalten können, Verstöße nach dieser Verordnung zu begehen."

def erwg13 : Zitat := zitat "32017R2394" "ErwG 13"
  "Die zuständigen Behörden sollten daher die Befugnis haben, Waren oder Dienstleistungen als \
  Testeinkäufe, erforderlichenfalls mit verdeckter Identität zu erwerben, um Verstöße nach dieser \
  Verordnung aufzudecken, wie zum Beispiel die Nichtgewährung des Widerrufsrechts der Verbraucher \
  bei Fernabsatzverträgen, und um Beweismaterial zu beschaffen."

def erwg14 : Zitat := zitat "32017R2394" "ErwG 14"
  "Außerdem sollten die zuständigen Behörden die Befugnis haben, die Anzeige eines ausdrücklichen \
  Warnhinweises an die Verbraucher beim Zugang zu einer Online-Schnittstelle anzuordnen oder die \
  Entfernung oder Änderung digitaler Inhalte anzuordnen, wenn keine anderen wirksamen Mittel \
  verfügbar sind, um eine illegale Praxis abzustellen."

def erwg16 : Zitat := zitat "32017R2394" "ErwG 16"
  "Die Mitgliedstaaten sollten nicht verpflichtet sein, ein neues Sanktionssystem für Verstöße nach \
  dieser Verordnung vorzusehen. Stattdessen sollten sie den zuständigen Behörden vorschreiben, das \
  geltende System für gleichartige Verstöße im Inland möglichst unter Berücksichtigung des Umfangs \
  und der Reichweite des betreffenden Verstoßes anzuwenden."

def erwg18 : Zitat := zitat "32017R2394" "ErwG 18"
  "Die Durchführung und die Ausübung von Befugnissen in Anwendung dieser Verordnung sollten \
  verhältnismäßig und der Art des Verstoßes gegen Unionsrecht zum Schutz der Verbraucherinteressen \
  und der dadurch bewirkten tatsächlichen oder potenziellen Schädigung angemessen sein."

def erwg19 : Zitat := zitat "32017R2394" "ErwG 19"
  "Den Mitgliedstaaten sollte es weiterhin freigestellt sein, in Übereinstimmung mit dem \
  Unionsrecht in ihrem nationalen Recht Bedingungen und Beschränkungen für die Ausübung der \
  Befugnisse festzulegen."

def erwg46 : Zitat := zitat "32017R2394" "ErwG 46"
  "Diese Verordnung lässt das — nationalem Recht unterliegende — Recht, individuelle oder kollektive \
  Entschädigung zu fordern, unberührt und sieht die Durchsetzung solcher Forderungen nicht vor."

def erwg50 : Zitat := zitat "32017R2394" "ErwG 50"
  "Angesichts der bestehenden Kooperationsmechanismen nach der Richtlinie 2014/17/EU und der \
  Richtlinie 2014/92/EU sollte der Amtshilfemechanismus nicht für Verstöße innerhalb der Union \
  gegen diese Richtlinien gelten."

def erwg52 : Zitat := zitat "32017R2394" "ErwG 52"
  "Bei der Ausübung der Mindestbefugnisse dieser Verordnung sollten die zuständigen Behörden für \
  ein angemessenes Gleichgewicht zwischen den durch Grundrechte geschützten Interessen wie einem \
  hohen Maß an Verbraucherschutz, der unternehmerischen Freiheit und der Informationsfreiheit \
  sorgen."

def art1 : Zitat := zitat "02017R2394-20260912" "Art. 1"
  "In dieser Verordnung werden die Bedingungen festgelegt, unter denen die zuständigen Behörden, \
  die in den Mitgliedstaaten als für die Durchsetzung des Unionsrechts zum Schutz der \
  Verbraucherinteressen verantwortlich benannt wurden, untereinander und mit der Kommission \
  zusammenarbeiten und Aktionen koordinieren, um die Einhaltung dieser Rechtsvorschriften und das \
  reibungslose Funktionieren des Binnenmarkts sicherzustellen und um den Schutz der \
  wirtschaftlichen Interessen der Verbraucher zu fördern."

def art2_1 : Zitat := zitat "02017R2394-20260912" "Art. 2 Abs. 1"
  "Diese Verordnung gilt für Verstöße innerhalb der Union, weitverbreitete Verstöße und \
  weitverbreitete Verstöße mit Unions-Dimension, selbst wenn diese Verstöße vor Beginn oder \
  Abschluss der Durchsetzung eingestellt wurden."

def art2_2 : Zitat := zitat "02017R2394-20260912" "Art. 2 Abs. 2"
  "Diese Verordnung berührt nicht die Unionsvorschriften im Bereich des Internationalen \
  Privatrechts, insbesondere nicht die Vorschriften über die Zuständigkeit der Gerichte und das \
  anwendbare Recht."

def art2_5 : Zitat := zitat "02017R2394-20260912" "Art. 2 Abs. 5"
  "Diese Verordnung berührt nicht die Richtlinie 2009/22/EG des Europäischen Parlaments und des \
  Rates"

def art2_6 : Zitat := zitat "02017R2394-20260912" "Art. 2 Abs. 6"
  "Diese Verordnung berührt nicht die Möglichkeit, weitere öffentliche oder private \
  Durchsetzungsmaßnahmen nach nationalem Recht durchzuführen."

def art2_8 : Zitat := zitat "02017R2394-20260912" "Art. 2 Abs. 8"
  "Diese Verordnung berührt nicht das nationale Recht zur Entschädigung von Verbrauchern für \
  Schäden, die durch die Verletzung des Unionsrechts zum Schutz der Verbraucherinteressen \
  entstanden sind."

def art2_10 : Zitat := zitat "02017R2394-20260912" "Art. 2 Abs. 10"
  "Kapitel III dieser Verordnung gilt nicht für Verstöße innerhalb der Union nach Richtlinie \
  2014/17/EU und Richtlinie 2014/92/EU."

def art3_1 : Zitat := zitat "02017R2394-20260912" "Art. 3 Nr. 1"
  "„Unionsrecht zum Schutz der Verbraucherinteressen“ die im Anhang aufgeführten Verordnungen und \
  Richtlinien, letztere in der in die innerstaatliche Rechtsordnung der Mitgliedstaaten umgesetzten \
  Form;"

def art3_2 : Zitat := zitat "02017R2394-20260912" "Art. 3 Nr. 2"
  "„Verstoß innerhalb der Union“ jede Handlung oder Unterlassung, die gegen Unionsrecht zum Schutz \
  der Verbraucherinteressen verstößt und die Kollektivinteressen von Verbrauchern geschädigt hat, \
  schädigt oder voraussichtlich schädigen kann, die in einem anderen Mitgliedstaat oder anderen \
  Mitgliedstaaten als dem Mitgliedstaat ansässig sind, in dem a) die Handlung oder die Unterlassung \
  ihren Ursprung hatte oder stattfand, b) der für die Handlung oder Unterlassung verantwortliche \
  Unternehmer niedergelassen ist, oder c) Beweismittel oder Vermögensgegenstände des Unternehmers \
  vorhanden sind, die einen Zusammenhang mit der Handlung oder der Unterlassung aufweisen;"

def art3_3 : Zitat := zitat "02017R2394-20260912" "Art. 3 Nr. 3"
  "„weitverbreiteter Verstoß“ a) jede Handlung oder Unterlassung, die gegen Unionsrecht zum Schutz \
  der Verbraucherinteressen verstößt und die Kollektivinteressen von Verbrauchern geschädigt hat, \
  schädigt oder voraussichtlich schädigen kann, die in mindestens zwei anderen Mitgliedstaaten als \
  dem Mitgliedstaat ansässig sind, in dem i) die Handlung oder die Unterlassung ihren Ursprung \
  hatte oder stattfand, ii) der für die Handlung oder Unterlassung verantwortliche Unternehmer \
  niedergelassen ist, oder iii) Beweismittel oder Vermögensgegenstände des Unternehmers vorhanden \
  sind, die einen Zusammenhang mit der Handlung oder der Unterlassung aufweisen, oder b) alle \
  Handlungen oder Unterlassungen desselben Unternehmers, die gegen Unionsrecht zum Schutz der \
  Verbraucherinteressen verstoßen und die Kollektivinteressen von Verbrauchern geschädigt haben, \
  schädigen oder voraussichtlich schädigen können, und in mindestens drei Mitgliedstaaten \
  gleichzeitig stattfinden sowie gemeinsame Merkmale aufweisen, einschließlich derselben unerlaubten \
  Verhaltensweise und derselben verletzten Interessen;"

def art3_4 : Zitat := zitat "02017R2394-20260912" "Art. 3 Nr. 4"
  "„weitverbreiteter Verstoß mit Unions-Dimension“ einen weitverbreiteten Verstoß, der in \
  mindestens zwei Dritteln der Mitgliedstaaten, die zusammen mindestens zwei Drittel der \
  Bevölkerung der Union ausmachen, die Kollektivinteressen von Verbrauchern geschädigt hat, \
  schädigt oder voraussichtlich schädigen kann;"

def art3_5 : Zitat := zitat "02017R2394-20260912" "Art. 3 Nr. 5"
  "„Verstöße nach dieser Verordnung“ Verstöße innerhalb der Union, weitverbreitete Verstöße und \
  weitverbreitete Verstöße mit Unions-Dimension;"

def art3_11 : Zitat := zitat "02017R2394-20260912" "Art. 3 Nr. 11"
  "„Unternehmer“ jede natürliche oder juristische Person, unabhängig davon, ob letztere privater \
  oder öffentlicher Natur ist, die selbst oder durch eine andere Person, die in ihrem Namen oder \
  Auftrag handelt, zu Zwecken tätig wird, die ihrer gewerblichen, geschäftlichen, handwerklichen \
  oder beruflichen Tätigkeit zugerechnet werden können;"

def art3_12 : Zitat := zitat "02017R2394-20260912" "Art. 3 Nr. 12"
  "„Verbraucher“ jede natürliche Person, die zu Zwecken handelt, die außerhalb ihrer gewerblichen, \
  geschäftlichen, handwerklichen oder beruflichen Tätigkeit liegen;"

def art3_14 : Zitat := zitat "02017R2394-20260912" "Art. 3 Nr. 14"
  "„Schädigung der kollektiven Verbraucherinteressen“ die tatsächliche oder mögliche Schädigung \
  der Interessen mehrerer Verbraucher, die durch Verstöße innerhalb der Union, weitverbreitete \
  Verstöße oder weitverbreitete Verstöße mit Unions-Dimension betroffen sind;"

def art3_15 : Zitat := zitat "02017R2394-20260912" "Art. 3 Nr. 15"
  "„Online-Schnittstelle“ eine Software, einschließlich einer Internetseite, Teilen einer \
  Internetseite oder einer Anwendung, die von einem Unternehmer oder in dessen Auftrag betrieben \
  werden und dazu dienen, den Verbrauchern Zugang zu den Waren oder Dienstleistungen des \
  Unternehmers zu gewähren;"

def art4 : Zitat := zitat "02017R2394-20260912" "Art. 4"
  "Jede zentrale Verbindungsstelle benachrichtigt die Kommission über die in ihrem eigenen \
  Mitgliedstaat geltenden Verjährungsfristen für die Ergreifung von Durchsetzungsmaßnahmen nach \
  Artikel 9 Absatz 4. Die Kommission erstellt eine Übersicht der übermittelten Verjährungsfristen \
  und stellt sie den zuständigen Behörden zur Verfügung."

def art5_1 : Zitat := zitat "02017R2394-20260912" "Art. 5 Abs. 1"
  "Jeder Mitgliedstaat benennt die oder mehrere zuständigen Behörden und die zentrale \
  Verbindungsstelle, die für die Anwendung dieser Verordnung verantwortlich sind."

def art5_2 : Zitat := zitat "02017R2394-20260912" "Art. 5 Abs. 2"
  "Die zuständigen Behörden erfüllen ihre Verpflichtungen nach dieser Verordnung, als ob sie im \
  Interesse der Verbraucher ihres eigenen Mitgliedstaats und im eigenen Interesse handelten."

def art7_1 : Zitat := zitat "02017R2394-20260912" "Art. 7 Abs. 1"
  "Eine zuständige Behörde („anweisende Behörde“) kann gegebenenfalls und in Übereinstimmung mit \
  dem nationalen Recht eine benannte Stelle anweisen, die erforderlichen Informationen über einen \
  Verstoß nach dieser Verordnung zu sammeln oder die erforderlichen und ihr nach nationalem Recht \
  zur Verfügung stehenden Durchsetzungsmaßnahmen zu ergreifen, um die Einstellung oder Untersagung \
  dieses Verstoßes zu bewirken. Die anweisende Behörde weist eine benannte Stelle nur an, wenn nach \
  Abstimmung mit der ersuchenden Behörde oder den anderen von dem Verstoß nach dieser Verordnung \
  betroffenen zuständigen Behörden sowohl die ersuchende Behörde als auch die ersuchte Behörde oder \
  alle betroffenen zuständigen Behörden darin übereinstimmen, dass durch die benannte Stelle die \
  Einholung der erforderlichen Informationen oder die Einstellung oder Untersagung des Verstoßes \
  voraussichtlich in einer mindestens ebenso effizienten und wirksamen Weise bewirkt wird wie im \
  Fall eines Tätigwerdens der anweisenden Behörde."

def art7_3 : Zitat := zitat "02017R2394-20260912" "Art. 7 Abs. 3"
  "Die anweisende Behörde ist weiterhin dazu verpflichtet, die erforderlichen Informationen zu \
  beschaffen oder die erforderlichen Durchsetzungsmaßnahmen zu ergreifen, falls a) die benannte \
  Stelle die erforderlichen Informationen nicht einholen oder die Einstellung oder Untersagung des \
  Verstoßes nach dieser Verordnung nicht unverzüglich bewirken kann oder b) die von einem Verstoß \
  nach dieser Verordnung betroffenen zuständigen Behörden nicht darin übereinstimmen, dass die \
  benannte Stelle gemäß Absatz 1 angewiesen werden darf."

def art9_1 : Zitat := zitat "02017R2394-20260912" "Art. 9 Abs. 1"
  "Jede zuständige Behörde verfügt über die für die Anwendung dieser Verordnung erforderlichen \
  Mindestermittlungs- und Durchsetzungsbefugnisse nach den Absätzen 3, 4, 6 und 7 dieses Artikels \
  und übt diese gemäß Artikel 10 aus."

def art9_2 : Zitat := zitat "02017R2394-20260912" "Art. 9 Abs. 2"
  "Ungeachtet des Absatzes 1 können die Mitgliedstaaten beschließen, nicht jeder zuständigen \
  Behörde sämtliche Befugnisse zu übertragen, sofern jede dieser Befugnisse bei jedem Verstoß nach \
  dieser Verordnung gemäß Artikel 10 wirksam und soweit erforderlich ausgeübt werden kann."

def art9_3_a : Zitat := zitat "02017R2394-20260912" "Art. 9 Abs. 3 Buchst. a"
  "Zugang zu allen relevanten Dokumenten, Daten oder Informationen in Bezug auf einem Verstoß nach \
  dieser Verordnung, in jeder Form oder jedem Format zu erhalten, unabhängig von ihrem \
  Speichermedium oder dem Ort, an dem sie aufbewahrt werden;"

def art9_3_b : Zitat := zitat "02017R2394-20260912" "Art. 9 Abs. 3 Buchst. b"
  "von jeder Behörde, Stelle oder Agentur in ihrem Mitgliedstaat oder von jeder natürlichen oder \
  juristischen Person die Bereitstellung aller relevanten Informationen, Daten oder Dokumente in \
  jeder Form oder jedem Format, unabhängig von ihrem Speichermedium oder dem Ort, an dem sie \
  aufbewahrt werden, zu verlangen, und zwar zur Feststellung, ob ein Verstoß nach dieser Verordnung \
  stattgefunden hat oder gerade stattfindet, und zur Feststellung der Einzelheiten dieses \
  Verstoßes, wozu auch die Rückverfolgung von Daten- und Finanzströmen, die Feststellung der \
  Identität der an Daten- und Finanzströmen beteiligten Personen und die Feststellung der \
  Bankverbindung und des Inhabers von Internetseiten gehört;"

def art9_3_c : Zitat := zitat "02017R2394-20260912" "Art. 9 Abs. 3 Buchst. c"
  "erforderliche Prüfungen vor Ort vorzunehmen, einschließlich der Befugnis, alle Räumlichkeiten, \
  Grundstücke und Transportmittel zu betreten, die der von der Prüfung betroffene Unternehmer zu \
  Zwecken seiner gewerblichen, geschäftlichen, handwerklichen oder beruflichen Tätigkeit nutzt,"

def art9_3_d : Zitat := zitat "02017R2394-20260912" "Art. 9 Abs. 3 Buchst. d"
  "Waren oder Dienstleistungen als Testeinkäufe zu erwerben, erforderlichenfalls mit verdeckter \
  Identität, diese zu prüfen und zu betrachten, zu untersuchen, auseinanderzunehmen oder zu testen, \
  um Verstöße nach dieser Verordnung aufzudecken und Beweismaterial zu beschaffen."

def art9_4_a : Zitat := zitat "02017R2394-20260912" "Art. 9 Abs. 4 Buchst. a"
  "vorläufige Maßnahmen zur Vermeidung der Gefahr einer schwerwiegenden Schädigung der \
  Kollektivinteressen von Verbrauchern zu ergreifen;"

def art9_4_b : Zitat := zitat "02017R2394-20260912" "Art. 9 Abs. 4 Buchst. b"
  "zu versuchen, von dem für den Verstoß nach dieser Verordnung verantwortlichen Unternehmer \
  Zusagen zur Einstellung des Verstoßes zu erhalten, oder solche Zusagen zu akzeptieren;"

def art9_4_c : Zitat := zitat "02017R2394-20260912" "Art. 9 Abs. 4 Buchst. c"
  "vom Unternehmer auf dessen Initiative zusätzliche Abhilfezusagen zugunsten der von dem \
  mutmaßlichen Verstoß nach dieser Verordnung betroffenen Verbraucher entgegenzunehmen oder \
  gegebenenfalls zu versuchen, vom Unternehmer Zusagen zu erhalten, um den von diesem Verstoß \
  betroffenen Verbrauchern angemessene Abhilfe anzubieten;"

def art9_4_d : Zitat := zitat "02017R2394-20260912" "Art. 9 Abs. 4 Buchst. d"
  "gegebenenfalls Verbraucher, die vorbringen, infolge eines Verstoßes nach dieser Verordnung \
  geschädigt worden zu sein, in angemessener Weise darüber zu informieren, wie sie \
  Entschädigungsansprüche nach nationalem Recht geltend machen können;"

def art9_4_e : Zitat := zitat "02017R2394-20260912" "Art. 9 Abs. 4 Buchst. e"
  "die Einstellung von Verstößen durch den Unternehmer nach dieser Verordnung schriftlich \
  anzuordnen;"

def art9_4_f : Zitat := zitat "02017R2394-20260912" "Art. 9 Abs. 4 Buchst. f"
  "die Einstellung oder Untersagung von Verstößen nach dieser Verordnung zu bewirken;"

def art9_4_g : Zitat := zitat "02017R2394-20260912" "Art. 9 Abs. 4 Buchst. g"
  "wenn keine anderen wirksamen Mittel zur Verfügung stehen, um die Einstellung oder Untersagung \
  des Verstoßes nach dieser Verordnung zu bewirken, und um das Risiko einer schwerwiegenden \
  Schädigung der Kollektivinteressen von Verbrauchern zu verhindern, i) Inhalte von Online- \
  Schnittstellen zu entfernen oder den Zugang zu einer Online-Schnittstelle zu beschränken oder \
  anzuordnen, dass beim Zugriff auf die Online-Schnittstelle ein ausdrücklicher Warnhinweis an die \
  Verbraucher angezeigt wird, ii) anzuordnen, dass Anbieter von Hosting-Diensten den Zugang zu \
  einer Online-Schnittstelle entfernen, sperren oder beschränken, oder iii) gegebenenfalls \
  anzuordnen, dass Register oder Registrierungsstellen für Domänennamen einen vollständigen \
  Domänennamen entfernen, und der betreffenden zuständigen Behörde seine Registrierung zu \
  gestatten,"

def art9_4_h : Zitat := zitat "02017R2394-20260912" "Art. 9 Abs. 4 Buchst. h"
  "Sanktionen, wie beispielsweise Geldbußen oder Zwangsgelder, für Verstöße nach dieser Verordnung \
  sowie für das Versäumnis, Entscheidungen, Anordnungen, vorläufige Maßnahmen, Zusagen des \
  Unternehmers oder anderen nach dieser Verordnung ergriffenen Maßnahmen Folge zu leisten, zu \
  verhängen. Die in Buchstabe h genannten Sanktionen müssen wirksam, angemessen und abschreckend \
  sein und im Einklang mit den Anforderungen des Unionsrechts zum Schutz der Verbraucherinteressen \
  stehen. Insbesondere ist gegebenenfalls die Art, Schwere und Dauer des betreffenden Verstoßes \
  gebührend zu berücksichtigen."

def art9_5 : Zitat := zitat "02017R2394-20260912" "Art. 9 Abs. 5"
  "Die Befugnis zur Verhängung von Sanktionen, wie beispielsweise Geldbußen oder Zwangsgelder, für \
  Verstöße nach dieser Verordnung gilt für jeden Verstoß gegen das Unionsrecht zum Schutz der \
  Verbraucherinteressen, sofern in dem einschlägigen im Anhang genannten Unionsrechtsakt Sanktionen \
  vorgesehen sind. Dies berührt nicht die Befugnis der nationalen Behörden, nach nationalem Recht \
  Sanktionen, wie beispielsweise Bußgelder oder andere Geldstrafen oder Zwangsgelder, zu verhängen, \
  wenn in den im Anhang genannten Unionsrechtsakten keine Sanktionen vorgesehen sind."

def art9_6 : Zitat := zitat "02017R2394-20260912" "Art. 9 Abs. 6"
  "Die zuständigen Behörden sind befugt, von sich aus Ermittlungen oder Verfahren einzuleiten, um \
  die Einstellung oder Untersagung von Verstößen nach dieser Verordnung zu bewirken."

def art9_7 : Zitat := zitat "02017R2394-20260912" "Art. 9 Abs. 7"
  "Die zuständigen Behörden können sämtliche abschließenden Entscheidungen, Zusagen des \
  Unternehmers oder nach dieser Verordnung erlassene Anordnungen veröffentlichen, wozu auch die \
  Offenlegung der Identität des für den Verstoß nach dieser Verordnung verantwortlichen \
  Unternehmers gehört."

def art9_8 : Zitat := zitat "02017R2394-20260912" "Art. 9 Abs. 8"
  "Die zuständigen Behörden können gegebenenfalls Verbraucherorganisationen, Unternehmerverbände, \
  benannte Stellen oder weitere betroffene Personen zur Wirksamkeit der vorgeschlagenen Zusagen zur \
  Einstellung des Verstoßes nach dieser Verordnung konsultieren."

def art10_1 : Zitat := zitat "02017R2394-20260912" "Art. 10 Abs. 1"
  "Die Ausübung der Befugnisse nach Artikel 9 erfolgt entweder a) unmittelbar durch die zuständigen \
  Behörden in eigener Verantwortung, b) gegebenenfalls durch Befassung anderer zuständiger Behörden \
  oder anderer Behörden, c) gegebenenfalls durch Anweisung benannter Stellen oder d) im Wege eines \
  Antrags an die Gerichte, die für den Erlass der erforderlichen Entscheidung zuständig sind, \
  gegebenenfalls auch im Wege eines Rechtsbehelfs, wenn der Antrag auf Erlass der erforderlichen \
  Entscheidung keinen Erfolg hatte."

def art10_2 : Zitat := zitat "02017R2394-20260912" "Art. 10 Abs. 2"
  "Die in Anwendung dieser Verordnung erfolgende Durchführung und Ausübung der Befugnisse nach \
  Artikel 9 muss verhältnismäßig sein und im Einklang mit dem Unionsrecht und dem nationalen Recht, \
  einschließlich der geltenden Verfahrensgarantien und der Grundsätze der Charta der Grundrechte \
  der Europäischen Union, stehen. Die in Anwendung dieser Verordnung ergriffenen Ermittlungs- und \
  Durchsetzungsmaßnahmen müssen der Art und dem tatsächlichen oder potenziellen Gesamtschaden des \
  Verstoßes gegen Unionsrecht zum Schutz der Verbraucherinteressen angemessen sein."

def art41 : Zitat := zitat "02017R2394-20260912" "Art. 41"
  "Die Verordnung (EG) Nr. 2006/2004 wird mit Wirkung vom 17. Januar 2020 aufgehoben."

def art42 : Zitat := zitat "02017R2394-20260912" "Art. 42"
  "Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft. Sie gilt ab 17. Januar 2020."

/-! ## Art. 1–3 und Art. 42: Geltungsbereich und Verstoßkategorien -/

/-- Zeitlicher Zustand eines Verstoßes bei Beginn oder während der Durchsetzung (Art. 2 Abs. 1). -/
inductive VerstossZeitstatusArt2 where
  | fortdauernd
  | vorBeginnEingestellt
  | vorAbschlussEingestellt
deriving DecidableEq, Repr

/-- **Art. 2 Abs. 1 (ErwG 5):** Jeder Zeitstatus (fortdauernd, vor Beginn oder vor Abschluss der
    Durchsetzung eingestellt) ist vom zeitlichen Anwendungsbereich erfasst. -/
def zeitstatusVonArt2Abs1Erfasst : VerstossZeitstatusArt2 → Bool
  | .fortdauernd => true
  | .vorBeginnEingestellt => true
  | .vorAbschlussEingestellt => true

/-- Aktuelle Gesamtzahl der Mitgliedstaaten der Europäischen Union (`27`) für die 2/3-Schwelle
    des Art. 3 Nr. 4 (fest vorgegeben, damit keine inkonsistente Gesamtzahl wie „1 von 1“ gewählt
    werden kann). -/
def anzahlMitgliedstaatenUnion : Nat := 27

/-- Sachverhalt zur Prüfung des zeitlichen und sachlichen Anwendungsbereichs sowie der
    Verstoßkategorie nach Art. 2 Abs. 1 und Art. 3 Nr. 1–5, 11–12, 14. -/
structure VerstossTatbestandArt3 where
  /-- Maßgeblicher Stichtag (`JJJJMMTT`), zu prüfen gegen `stichtagCpcGeltung` (`20200117`). -/
  stichtag : DatumZahl
  /-- Fällt die verletzte Unionsvorschrift (einschl. nationaler Umsetzung) in den CPC-Anhang
      (Art. 3 Nr. 1)? -/
  normImAnhangErfasst : Bool
  /-- Handelt es sich um ein B2C-Verhältnis (Unternehmer nach Art. 3 Nr. 11 gegenüber Verbraucher
      nach Art. 3 Nr. 12)? -/
  verbraucherB2C : Bool
  /-- Hat die Handlung oder Unterlassung die Kollektivinteressen mehrerer Verbraucher geschädigt,
      schädigt sie diese oder kann sie diese voraussichtlich schädigen (Art. 3 Nr. 14)? -/
  kollektivinteressenGeschaedigtOderDrohend : Option Bool
  /-- Zeitstatus des Verstoßes (Art. 2 Abs. 1: auch eingestellte Verstöße sind erfasst). -/
  zeitstatus : VerstossZeitstatusArt2
  /-- Zahl der anderen Mitgliedstaaten (neben Ursprungs-, Niederlassungs- oder Beweismittel- bzw.
      Vermögensmitgliedstaat), in denen betroffene Verbraucher ansässig sind (Art. 3 Nr. 2,
      Nr. 3 Buchst. a). -/
  andereBetroffeneMSZuAnknuepfung : Nat
  /-- Sind neben den anderen Mitgliedstaaten auch Verbraucher im Anknüpfungsmitgliedstaat selbst
      betroffen? Koppelt die Gesamtzahl betroffener Mitgliedstaaten für Art. 3 Nr. 4 konsistent an
      `andereBetroffeneMSZuAnknuepfung`. -/
  anknuepfungsMSVerbraucherBetroffen : Bool
  /-- Zahl der Mitgliedstaaten, in denen Handlungen/Unterlassungen desselben Unternehmers
      gleichzeitig stattfinden (Art. 3 Nr. 3 Buchst. b). -/
  gleichzeitigeBetroffeneMS : Nat
  /-- Weisen die gleichzeitigen Handlungen desselben Unternehmers gemeinsame Merkmale i. S. d.
      Art. 3 Nr. 3 Buchst. b auf (z. B. dieselbe unerlaubte Verhaltensweise und dieselben
      verletzten Interessen)? -/
  gemeinsameMerkmaleArt3Nr3b : Option Bool
  /-- Gesamtbevölkerung der betroffenen Mitgliedstaaten (in beliebiger einheitlicher Einheit,
      z. B. Einwohner). -/
  betroffeneUnionsbevoelkerung : Nat
  /-- Gesamtbevölkerung der Europäischen Union in derselben Einheit. -/
  gesamtUnionsbevoelkerung : Nat
deriving DecidableEq, Repr

/-- Konsistent aus den Zählern nach Art. 3 Nr. 3 Buchst. a und b abgeleitete Gesamtzahl
    betroffener Mitgliedstaaten für die Unions-Dimension (Art. 3 Nr. 4): Maximum aus
    `andereBetroffeneMSZuAnknuepfung + (1 falls Anknüpfungs-MS ebenfalls betroffen)` und
    `gleichzeitigeBetroffeneMS`. -/
def betroffeneMSArt3Nr4 (v : VerstossTatbestandArt3) : Nat :=
  let ueberAnknuepfung :=
    v.andereBetroffeneMSZuAnknuepfung + if v.anknuepfungsMSVerbraucherBetroffen then 1 else 0
  max ueberAnknuepfung v.gleichzeitigeBetroffeneMS

/-- Exakte Ganzzahl-Prüfung ohne Rundungsverlust (Art. 3 Nr. 4): mindestens zwei Drittel der
    `27` Mitgliedstaaten der Union (`3 * betroffeneMS ≥ 2 * 27`, also exakt `≥ 18`). -/
def erfuelltZweiDrittelMS (betroffeneMS : Nat) : Bool :=
  3 * betroffeneMS ≥ 2 * anzahlMitgliedstaatenUnion

/-- Exakte Ganzzahl-Prüfung ohne Rundungsverlust (Art. 3 Nr. 4): mindestens zwei Drittel der
    Bevölkerung der Union (`3 * betroffeneBev ≥ 2 * gesamtBev`). -/
def erfuelltZweiDrittelBevoelkerung (betroffeneBev gesamtBev : Nat) : Bool :=
  gesamtBev > 0 && 3 * betroffeneBev ≥ 2 * gesamtBev

/-- Gemeinsame Grundvoraussetzungen eines Verstoßes nach der CPC-VO (Art. 2 Abs. 1, Art. 3 Nr. 1,
    11–12, 14, Art. 42 UAbs. 2): Stichtag ab 17. 1. 2020, Norm im Anhang, B2C-Verhältnis, erfasster
    Zeitstatus (auch eingestellte Verstöße) und tatsächliche oder mögliche Schädigung kollektiver
    Verbraucherinteressen. -/
def grundvoraussetzungenArt2Und3 (v : VerstossTatbestandArt3) : Ergebnis :=
  if v.stichtag < stichtagCpcGeltung || !v.normImAnhangErfasst || !v.verbraucherB2C ||
     !zeitstatusVonArt2Abs1Erfasst v.zeitstatus then
    .nein
  else
    optionBoolZuErgebnis v.kollektivinteressenGeschaedigtOderDrohend

/-- **Art. 3 Nr. 2:** Verstoß innerhalb der Union — Verbraucher in mindestens **1** anderen
    Mitgliedstaat als dem Anknüpfungsmitgliedstaat (Ursprung/Handlungsort, Niederlassung oder
    Beweismittel/Vermögenswerte). Rein innerstaatliche Sachverhalte (`0`) sind ausgeschlossen. -/
def istVerstossInnerhalbDerUnionArt3Nr2 (v : VerstossTatbestandArt3) : Ergebnis :=
  ergebnisUnd (grundvoraussetzungenArt2Und3 v)
    (if v.andereBetroffeneMSZuAnknuepfung ≥ 1 then .ja else .nein)

/-- **Art. 3 Nr. 3 Buchst. a:** Weitverbreiteter Verstoß über den Anknüpfungsbezug — betroffene
    Verbraucher in mindestens **2** anderen Mitgliedstaaten als dem Anknüpfungsmitgliedstaat. -/
def istWeitverbreitetBuchstA (v : VerstossTatbestandArt3) : Ergebnis :=
  ergebnisUnd (grundvoraussetzungenArt2Und3 v)
    (if v.andereBetroffeneMSZuAnknuepfung ≥ 2 then .ja else .nein)

/-- **Art. 3 Nr. 3 Buchst. b:** Weitverbreiteter Verstoß über Gleichzeitigkeit — Handlungen oder
    Unterlassungen desselben Unternehmers in mindestens **3** Mitgliedstaaten gleichzeitig mit
    gemeinsamen Merkmalen. -/
def istWeitverbreitetBuchstB (v : VerstossTatbestandArt3) : Ergebnis :=
  ergebnisUnd (grundvoraussetzungenArt2Und3 v)
    (if v.gleichzeitigeBetroffeneMS ≥ 3 then
      optionBoolZuErgebnis v.gemeinsameMerkmaleArt3Nr3b
    else
      .nein)

/-- **Art. 3 Nr. 3:** Weitverbreiteter Verstoß (Buchst. a oder Buchst. b). -/
def istWeitverbreiteterVerstossArt3Nr3 (v : VerstossTatbestandArt3) : Ergebnis :=
  ergebnisOder (istWeitverbreitetBuchstA v) (istWeitverbreitetBuchstB v)

/-- **Art. 3 Nr. 4:** Weitverbreiteter Verstoß mit Unions-Dimension — setzt einen weitverbreiteten
    Verstoß (Art. 3 Nr. 3) sowie kumulativ mindestens **2/3 der 27 Mitgliedstaaten** (abgeleitet
    über `betroffeneMSArt3Nr4`) UND mindestens **2/3 der Bevölkerung der Union** voraus. -/
def istWeitverbreiteterVerstossMitUnionsDimensionArt3Nr4 (v : VerstossTatbestandArt3) : Ergebnis :=
  ergebnisUnd (istWeitverbreiteterVerstossArt3Nr3 v)
    (if erfuelltZweiDrittelMS (betroffeneMSArt3Nr4 v) &&
        erfuelltZweiDrittelBevoelkerung v.betroffeneUnionsbevoelkerung v.gesamtUnionsbevoelkerung
     then .ja else .nein)

/-- **Art. 2 Abs. 1 i. V. m. Art. 3 Nr. 5:** Ist die CPC-Verordnung überhaupt anwendbar (Vorliegen
    eines Verstoßes innerhalb der Union, eines weitverbreiteten Verstoßes oder eines
    weitverbreiteten Verstoßes mit Unions-Dimension)? -/
def cpcAnwendbarArt2 (v : VerstossTatbestandArt3) : Ergebnis :=
  ergebnisOder
    (istVerstossInnerhalbDerUnionArt3Nr2 v)
    (istWeitverbreiteterVerstossArt3Nr3 v)

/-! ## Art. 4: Benachrichtigung über nationale Verjährungsfristen (keine Harmonisierung) -/

/-- Sachverhalt zu Art. 4: Nationale Verjährungsordnung je Mitgliedstaat für Durchsetzungsmaßnahmen
    nach Art. 9 Abs. 4 sowie Erfüllung der mitgliedstaatlichen Mitteilungspflicht. -/
structure VerjaehrungsLageArt4 where
  /-- Mitgliedstaat, dessen Behörde Durchsetzungsmaßnahmen nach Art. 9 Abs. 4 ergreifen will. -/
  mitgliedstaat : Mitgliedstaat
  /-- Nationale Verjährungsprüfung je Mitgliedstaat (`some true` = nach nationalem Recht dieses
      Mitgliedstaats bereits verjährt, `some false` = nicht verjährt, `none` = nationales Recht
      ungeklärt). Art. 4 harmonisiert keine EU-Verjährungsfrist. -/
  nationaleVerjaehrung : Mitgliedstaat → Option Bool
  /-- Hat die zentrale Verbindungsstelle dieses Mitgliedstaats der Kommission die geltenden
      nationalen Verjährungsfristen mitgeteilt (Art. 4 Satz 1)? -/
  kommissionBenachrichtigt : Bool

/-- **Art. 4:** Steht der Ergreifung einer Durchsetzungsmaßnahme nach Art. 9 Abs. 4 keine nationale
    Verjährung entgegen? Da Art. 4 keine unionsrechtliche Verjährungsfrist normiert, wird direkt
    die nationale Verjährungsordnung für `v.mitgliedstaat` ausgewertet (`.offen` bei `none`). -/
def durchsetzungNichtVerjaehrtArt4 (v : VerjaehrungsLageArt4) : Ergebnis :=
  ergebnisNicht (optionBoolZuErgebnis (v.nationaleVerjaehrung v.mitgliedstaat))

/-- **Art. 4 Satz 1:** Erfüllt die zentrale Verbindungsstelle ihre Benachrichtigungspflicht? -/
def benachrichtigungspflichtArt4Erfuellt (v : VerjaehrungsLageArt4) : Ergebnis :=
  if v.kommissionBenachrichtigt then .ja else .nein

/-! ## Art. 5 und Art. 7: Zuständige Behörden und benannte Stellen -/

/-- Sachverhalt zur Anweisung einer benannten Stelle nach Art. 7 Abs. 1 und 3. -/
structure BenannteStelleAnweisungLageArt7 where
  /-- Besteht die nach nationalem Recht vorgesehene Möglichkeit, eine benannte Stelle anzuweisen? -/
  nachNationalemRechtZulaessig : Bool
  /-- Stimmen ersuchende und ersuchte Behörde bzw. alle betroffenen zuständigen Behörden darin
      überein, dass die benannte Stelle mindestens ebenso effizient und wirksam handelt (Art. 7
      Abs. 1 Satz 2)? -/
  behoerdenUebereinstimmungEffizienz : Option Bool
  /-- Kann die benannte Stelle die erforderlichen Informationen einholen bzw. die Einstellung oder
      Untersagung unverzüglich bewirken (Art. 7 Abs. 3 Buchst. a)? -/
  benannteStelleKannUnverzueglichBewirken : Option Bool
deriving DecidableEq, Repr

/-- **Art. 7 Abs. 1:** Darf die anweisende Behörde eine benannte Stelle anweisen? -/
def anweisungBenannterStelleZulaessigArt7 (l : BenannteStelleAnweisungLageArt7) : Ergebnis :=
  if !l.nachNationalemRechtZulaessig then .nein
  else optionBoolZuErgebnis l.behoerdenUebereinstimmungEffizienz

/-- **Art. 7 Abs. 3:** Bleibt die anweisende Behörde selbst zur Informationsbeschaffung oder
    Durchsetzung verpflichtet (Auffangverantwortung bei fehlender Übereinstimmung oder Unvermögen
    der benannten Stelle)? -/
def auffangpflichtAnweisendeBehoerdeArt7Abs3 (l : BenannteStelleAnweisungLageArt7) : Ergebnis :=
  ergebnisOder
    (ergebnisNicht (optionBoolZuErgebnis l.behoerdenUebereinstimmungEffizienz))
    (ergebnisNicht (optionBoolZuErgebnis l.benannteStelleKannUnverzueglichBewirken))

/-! ## Art. 9 und Art. 10: Mindestermittlungs- und Mindestdurchsetzungsbefugnisse -/

/-- Mindestermittlungsbefugnisse der zuständigen Behörden nach Art. 9 Abs. 3 Buchst. a–d. -/
inductive ErmittlungsbefugnisArt9Abs3 where
  | zugangDokumenteDaten_a
  | auskunftsverlangenDatenFinanzstroeme_b
  | pruefungVorOrt_c
  | testeinkaufVerdeckteIdentitaet_d
deriving DecidableEq, Repr

/-- Mindestdurchsetzungsbefugnisse der zuständigen Behörden nach Art. 9 Abs. 4 Buchst. a–h. -/
inductive DurchsetzungsbefugnisArt9Abs4 where
  | vorlaeufigeMassnahmen_a
  | zusagenEinstellung_b
  | abhilfezusagen_c
  | verbraucherinformationEntschaedigung_d
  | schriftlicheEinstellungsanordnung_e
  | einstellungUntersagung_f
  | onlineSchnittstelleEntfernungSperrungWarnung_g_i
  | hostingSperrungEntfernung_g_ii
  | domainEntfernungUndRegistrierung_g_iii
  | sanktionenGeldbussenZwangsgelder_h
deriving DecidableEq, Repr

/-- Vier gleichwertige Ausübungswege nach Art. 10 Abs. 1 Buchst. a–d. Bei Wahl des Weges über
    eine benannte Stelle (Buchst. c) sind zwingend die Voraussetzungen des Art. 7 Abs. 1 zu
    erfüllen. -/
inductive AusuebungswegArt10Abs1 where
  | unmittelbarEigeneVerantwortung_a
  | befassungAndererBehoerden_b
  | anweisungBenannterStelle_c (anweisung : BenannteStelleAnweisungLageArt7)
  | antragAnGerichte_d
deriving DecidableEq, Repr

/-- **Art. 10 Abs. 1 i. V. m. Art. 7 Abs. 1:** Ist der gewählte Ausübungsweg zulässig? -/
def ausuebungswegZulaessigArt10Abs1 : AusuebungswegArt10Abs1 → Ergebnis
  | .unmittelbarEigeneVerantwortung_a => .ja
  | .befassungAndererBehoerden_b => .ja
  | .anweisungBenannterStelle_c anweisung => anweisungBenannterStelleZulaessigArt7 anweisung
  | .antragAnGerichte_d => .ja

/-- Gemeinsamer Schutz- und Verhältnismäßigkeitsrahmen nach Art. 10 Abs. 1–2 (ErwG 18–19, 52). -/
structure AusuebungsRahmenArt10 where
  /-- Liegt ein von der CPC-VO erfasster Verstoß vor (`cpcAnwendbarArt2`)? -/
  cpcVerstossErfasst : Ergebnis
  /-- Gewählter Ausübungsweg nach Art. 10 Abs. 1 Buchst. a–d (bei Buchst. c geprüft über Art. 7
      Abs. 1). -/
  ausuebungsweg : AusuebungswegArt10Abs1
  /-- Ist die Maßnahme verhältnismäßig, der Art und dem Gesamtschaden angemessen und mit der
      EU-Grundrechtecharta vereinbar (Art. 10 Abs. 2)? -/
  verhaeltnismaessigUndChartaKonform : Option Bool
  /-- Werden die geltenden nationalen Verfahrensgarantien und Bedingungen (z. B. richterlicher
      Vorbehalt nach ErwG 19) eingehalten? -/
  nationalesVerfahrensrechtEingehalten : Option Bool
deriving DecidableEq, Repr

/-- **Art. 10 Abs. 1–2:** Grundvoraussetzungen für jede Ausübung einer Befugnis nach Art. 9
    (einschließlich Art.-7-Prüfung bei Wahl des Ausübungswegs Buchst. c). -/
def ausuebungsRahmenZulaessigArt10 (r : AusuebungsRahmenArt10) : Ergebnis :=
  ergebnisUnd r.cpcVerstossErfasst
    (ergebnisUnd (ausuebungswegZulaessigArt10Abs1 r.ausuebungsweg)
      (ergebnisUnd
        (optionBoolZuErgebnis r.verhaeltnismaessigUndChartaKonform)
        (optionBoolZuErgebnis r.nationalesVerfahrensrechtEingehalten)))

/-- **Art. 9 Abs. 3 Buchst. d:** Zulässigkeit eines Testeinkaufs (Mystery Shopping), bei Einsatz
    verdeckter Identität zusätzlich gebunden an die Erforderlichkeit (`erforderlichenfalls`). -/
def testeinkaufZulaessigArt9Abs3d
    (r : AusuebungsRahmenArt10)
    (mitVerdeckterIdentitaet : Bool)
    (verdeckteIdentitaetErforderlich : Option Bool) : Ergebnis :=
  let deckung : Ergebnis :=
    if !mitVerdeckterIdentitaet then .ja
    else optionBoolZuErgebnis verdeckteIdentitaetErforderlich
  ergebnisUnd (ausuebungsRahmenZulaessigArt10 r) deckung

/-- **Art. 9 Abs. 4 Buchst. a:** Vorläufige Maßnahmen zur Vermeidung der Gefahr einer
    schwerwiegenden Schädigung der Kollektivinteressen von Verbrauchern. -/
def vorlaeufigeMassnahmeZulaessigArt9Abs4a
    (r : AusuebungsRahmenArt10)
    (gefahrSchwerwiegenderSchaedigung : Option Bool) : Ergebnis :=
  ergebnisUnd (ausuebungsRahmenZulaessigArt10 r)
    (optionBoolZuErgebnis gefahrSchwerwiegenderSchaedigung)

/-- Sachverhalt zur **Ultima-ratio-Befugnis** des Art. 9 Abs. 4 Buchst. g Ziff. i–iii (Entfernung
    von Inhalten, Sperrung von Online-Schnittstellen, Hosting-Sperrung, Domain-Entfernung). -/
structure OnlineSperrungLageArt9Abs4g where
  rahmen : AusuebungsRahmenArt10
  /-- Stehen keine anderen wirksamen Mittel zur Verfügung, um die Einstellung oder Untersagung des
      Verstoßes zu bewirken? (`some false` = milderes wirksames Mittel vorhanden → Sperre!) -/
  keineAnderenWirksamenMittel : Option Bool
  /-- Dient die Maßnahme dazu, das Risiko einer schwerwiegenden Schädigung der Kollektivinteressen
      von Verbrauchern zu verhindern? -/
  risikoSchwerwiegenderSchaedigung : Option Bool
deriving DecidableEq, Repr

/-- **Art. 9 Abs. 4 Buchst. g:** Zulässigkeit von Online-Schnittstellen-, Hosting- oder
    Domain-Maßnahmen nur bei kumulativem Vorliegen von Ultima-ratio-Erforderlichkeit, Risiko einer
    schwerwiegenden Schädigung und Art.-10-Abs.-2-Verhältnismäßigkeit. -/
def onlineSchnittstellenMassnahmeZulaessigArt9Abs4g
    (l : OnlineSperrungLageArt9Abs4g) : Ergebnis :=
  ergebnisUnd (ausuebungsRahmenZulaessigArt10 l.rahmen)
    (ergebnisUnd
      (optionBoolZuErgebnis l.keineAnderenWirksamenMittel)
      (optionBoolZuErgebnis l.risikoSchwerwiegenderSchaedigung))

/-- Sachverhalt zur Sanktionsbefugnis nach Art. 9 Abs. 4 Buchst. h und Abs. 5. -/
structure SanktionsbefugnisLageArt9Abs5 where
  rahmen : AusuebungsRahmenArt10
  /-- Sieht der einschlägige im Anhang genannte Unionsrechtsakt selbst Sanktionen vor
      (Art. 9 Abs. 5 Satz 1)? -/
  anhangRechtsaktSiehtSanktionenVor : Bool
  /-- Sieht das nationale Recht unabhängig davon Sanktionen vor (Art. 9 Abs. 5 Satz 2)? -/
  nationalesRechtSiehtSanktionenVor : Option Bool
  /-- Ist die beabsichtigte Sanktion wirksam, angemessen und abschreckend (Art. 9 Abs. 4
      UAbs. 2)? -/
  sanktionWirksamAngemessenAbschreckend : Option Bool
deriving DecidableEq, Repr

/-- **Art. 9 Abs. 4 Buchst. h i. V. m. Abs. 5 Satz 1:** Unionsrechtliche Mindestsanktionsbefugnis
    nur, sofern im einschlägigen im Anhang genannten Unionsrechtsakt Sanktionen vorgesehen sind. -/
def unionsrechtlicheSanktionsbefugnisArt9Abs5Satz1
    (l : SanktionsbefugnisLageArt9Abs5) : Ergebnis :=
  if !l.anhangRechtsaktSiehtSanktionenVor then .nein
  else ergebnisUnd (ausuebungsRahmenZulaessigArt10 l.rahmen)
    (optionBoolZuErgebnis l.sanktionWirksamAngemessenAbschreckend)

/-- **Art. 9 Abs. 5 Satz 1–2:** Gesamtbefugnis zur Sanktionsverhängung einschließlich der
    unberührten nationalen Auffangbefugnis nach Satz 2 (wenn der Anhang-Rechtsakt keine Sanktionen
    vorsieht). -/
def sanktionsbefugnisGesamtArt9Abs5 (l : SanktionsbefugnisLageArt9Abs5) : Ergebnis :=
  let rechtsgrundlage : Ergebnis :=
    if l.anhangRechtsaktSiehtSanktionenVor then .ja
    else optionBoolZuErgebnis l.nationalesRechtSiehtSanktionenVor
  ergebnisUnd (ausuebungsRahmenZulaessigArt10 l.rahmen)
    (ergebnisUnd rechtsgrundlage (optionBoolZuErgebnis l.sanktionWirksamAngemessenAbschreckend))

/-! ## Sätze, Grenzkanten und Nicht-Leerheitszeugen -/

/-- Basis-Sachverhalt für Grenzkantenbeweise (B2C-Verstoß gegen einen Anhang-Rechtsakt mit
    feststehender Schädigung kollektiver Verbraucherinteressen ab 17. 1. 2020). -/
private def basisVerstoss : VerstossTatbestandArt3 where
  stichtag := 20260912
  normImAnhangErfasst := true
  verbraucherB2C := true
  kollektivinteressenGeschaedigtOderDrohend := some true
  zeitstatus := .fortdauernd
  andereBetroffeneMSZuAnknuepfung := 1
  anknuepfungsMSVerbraucherBetroffen := true
  gleichzeitigeBetroffeneMS := 1
  gemeinsameMerkmaleArt3Nr3b := some true
  betroffeneUnionsbevoelkerung := 100000000
  gesamtUnionsbevoelkerung := 450000000

/-- **Art. 42 UAbs. 2 (Zweiseitige Stichtagsgrenze 16. vs. 17. Januar 2020):**
    Am 16. 1. 2020 (`20200116`) gilt die CPC-VO noch nicht (`.nein`); am 17. 1. 2020 (`20200117`)
    ist sie anwendbar (`.ja`). -/
theorem art42_stichtag_zweiseitig :
    cpcAnwendbarArt2 { basisVerstoss with stichtag := 20200116 } = .nein ∧
    cpcAnwendbarArt2 { basisVerstoss with stichtag := 20200117 } = .ja := by
  decide

/-- **Art. 3 Nr. 2 (Grenze Inland vs. Binnenmarkt `0` vs. `1`):**
    Ein rein innerstaatlicher Verstoß (`0` andere MS, `1` gleichzeitiger MS) fällt nicht unter
    die CPC-VO (`.nein`); bereits `1` anderer Mitgliedstaat eröffnet Art. 3 Nr. 2 (`.ja`). -/
theorem art3_nr2_grenze_inland_vs_binnenmarkt :
    istVerstossInnerhalbDerUnionArt3Nr2 { basisVerstoss with andereBetroffeneMSZuAnknuepfung := 0 } = .nein ∧
    cpcAnwendbarArt2 { basisVerstoss with andereBetroffeneMSZuAnknuepfung := 0, gleichzeitigeBetroffeneMS := 1 } = .nein ∧
    istVerstossInnerhalbDerUnionArt3Nr2 { basisVerstoss with andereBetroffeneMSZuAnknuepfung := 1 } = .ja := by
  decide

/-- **Art. 3 Nr. 3 (Zweiseitige Schwellengrenzen in Buchst. a [`1` vs. `2` andere MS] und
    Buchst. b [`2` vs. `3` gleichzeitige MS]):**
    * Buchst. a greift exakt ab **2** anderen Mitgliedstaaten (`1` → `.nein`, `2` → `.ja`).
    * Buchst. b greift exakt ab **3** Mitgliedstaaten gleichzeitig (`2` → `.nein`, `3` → `.ja`),
      und liefert bei ungeklärten gemeinsamen Merkmalen (`none`) ehrlich `.offen`. -/
theorem art3_nr3_zweiseitige_grenzen_buchst_a_und_b :
    istWeitverbreitetBuchstA { basisVerstoss with andereBetroffeneMSZuAnknuepfung := 1 } = .nein ∧
    istWeitverbreitetBuchstA { basisVerstoss with andereBetroffeneMSZuAnknuepfung := 2 } = .ja ∧
    istWeitverbreitetBuchstB { basisVerstoss with gleichzeitigeBetroffeneMS := 2 } = .nein ∧
    istWeitverbreitetBuchstB { basisVerstoss with gleichzeitigeBetroffeneMS := 3 } = .ja ∧
    istWeitverbreiteterVerstossArt3Nr3
      { basisVerstoss with
          andereBetroffeneMSZuAnknuepfung := 0
          gleichzeitigeBetroffeneMS := 3
          gemeinsameMerkmaleArt3Nr3b := none } = .offen := by
  decide

/-- **Art. 3 Nr. 4 (Zweiseitige 2/3-Schwellen ohne Rundungsverlust — `17` vs. `18` von fest 27 MS
    mit gekoppelten Zählern und exakter Bevölkerungsgrenze):**
    Bei fest `27` Mitgliedstaaten (`anzahlMitgliedstaatenUnion`) und `450 000 000` Einwohnern gilt:
    1. `17` andere MS ohne Betroffenheit im Anknüpfungs-MS (`betroffeneMSArt3Nr4 = 17`) genügen
       nicht (`.nein`), mit Betroffenheit im Anknüpfungs-MS (`17 + 1 = 18`) hingegen schon (`.ja`).
    2. `299 999 999` Einwohner genügen nicht (`.nein`), `300 000 000` Einwohner genügen (`.ja`).
    3. Beide Schwellen sind unabhängig kumulativ: `18` kleine MS unter `2/3` Bevölkerung genügen
       ebenso wenig wie `12` bevölkerungsreiche MS über `2/3` Bevölkerung! -/
theorem art3_nr4_unionsdimension_zweiseitige_schwellen :
    let v : Nat → Bool → Nat → VerstossTatbestandArt3 := fun andereMS anknuepfungBetroffen bev =>
      { basisVerstoss with
          andereBetroffeneMSZuAnknuepfung := andereMS
          anknuepfungsMSVerbraucherBetroffen := anknuepfungBetroffen
          gleichzeitigeBetroffeneMS := andereMS
          betroffeneUnionsbevoelkerung := bev
          gesamtUnionsbevoelkerung := 450000000 }
    betroffeneMSArt3Nr4 (v 17 false 300000000) = 17 ∧
    betroffeneMSArt3Nr4 (v 17 true 300000000) = 18 ∧
    istWeitverbreiteterVerstossMitUnionsDimensionArt3Nr4 (v 17 false 300000000) = .nein ∧
    istWeitverbreiteterVerstossMitUnionsDimensionArt3Nr4 (v 17 true 300000000) = .ja ∧
    istWeitverbreiteterVerstossMitUnionsDimensionArt3Nr4 (v 18 false 299999999) = .nein ∧
    istWeitverbreiteterVerstossMitUnionsDimensionArt3Nr4 (v 12 false 360000000) = .nein ∧
    istWeitverbreiteterVerstossMitUnionsDimensionArt3Nr4 (v 18 false 200000000) = .nein := by
  decide

/-- **Art. 3 Nr. 4 → Art. 3 Nr. 3 (Hierarchie der Verstoßkategorien):**
    Jeder weitverbreitete Verstoß mit Unions-Dimension ist zwingend ein weitverbreiteter Verstoß. -/
theorem art3_nr4_impliziert_art3_nr3 (v : VerstossTatbestandArt3) :
    istWeitverbreiteterVerstossMitUnionsDimensionArt3Nr4 v = .ja →
    istWeitverbreiteterVerstossArt3Nr3 v = .ja := by
  unfold istWeitverbreiteterVerstossMitUnionsDimensionArt3Nr4
  cases h : istWeitverbreiteterVerstossArt3Nr3 v <;> split <;> simp [ergebnisUnd]

/-- **Art. 2 Abs. 1 (Invarianzsatz / Definitionssatz — eingestellte Verstöße bleiben erfasst):**
    `zeitstatusVonArt2Abs1Erfasst` bildet alle drei Varianten von `VerstossZeitstatusArt2`
    identisch auf `true` ab; die Anwendbarkeit nach Art. 2 Abs. 1 ist daher invariant gegenüber
    einer vorherigen Einstellung des Verstoßes. -/
theorem art2_abs1_eingestellte_verstoesse_erfasst (v : VerstossTatbestandArt3)
    (z1 z2 : VerstossZeitstatusArt2) :
    cpcAnwendbarArt2 { v with zeitstatus := z1 } =
    cpcAnwendbarArt2 { v with zeitstatus := z2 } := by
  cases z1 <;> cases z2 <;> rfl

/-- **Art. 1, Art. 3 Nr. 11–12 (B2C-Schranke) und Art. 3 Nr. 14 (Unbestimmter Rechtsbegriff):**
    Reine B2B-Sachverhalte (`verbraucherB2C = false`) sind ausgeschlossen (`.nein`); ist die
    Schädigung kollektiver Verbraucherinteressen ungeklärt (`none`), bleibt die Anwendbarkeit
    ehrlich `.offen`. -/
theorem art2_b2c_schranke_und_kollektivinteresse_offen :
    cpcAnwendbarArt2 { basisVerstoss with verbraucherB2C := false } = .nein ∧
    cpcAnwendbarArt2 { basisVerstoss with kollektivinteressenGeschaedigtOderDrohend := none } = .offen := by
  decide

/-- **Art. 4 (Definitionssatz zur fehlenden Harmonisierung nationaler Verjährungsfristen):**
    Bei derselben mitgliedstaatlich fragmentierten Verjährungsfunktion `nationaleFristen` ist ein
    grenzüberschreitender Verstoß in `DE` noch durchsetzbar (`.ja`), in `FR` bereits verjährt
    (`.nein`) und in `IT` bei unbekannter nationaler Frist ehrlich `.offen`. (Reiner
    Definitionssatz des Modells; der fehlende Unionsstandard ist quellenbelegt über Art. 4
    `02017R2394-20260912` — Nachweisgrad `B2`.) -/
theorem art4_verjaehrung_fragmentierung_und_offen :
    let nationaleFristen : Mitgliedstaat → Option Bool := fun
      | .DE => some false
      | .FR => some true
      | _ => none
    durchsetzungNichtVerjaehrtArt4 ⟨.DE, nationaleFristen, true⟩ = .ja ∧
    durchsetzungNichtVerjaehrtArt4 ⟨.FR, nationaleFristen, true⟩ = .nein ∧
    durchsetzungNichtVerjaehrtArt4 ⟨.IT, nationaleFristen, false⟩ = .offen ∧
    benachrichtigungspflichtArt4Erfuellt ⟨.DE, nationaleFristen, true⟩ = .ja ∧
    benachrichtigungspflichtArt4Erfuellt ⟨.IT, nationaleFristen, false⟩ = .nein := by
  decide

/-- **Art. 7 Abs. 1 und 3 (Benannte Stellen — Konsens- und Auffangregel):**
    Ohne Übereinstimmung der betroffenen Behörden ist die Anweisung unzulässig (`.nein`) und die
    anweisende Behörde bleibt zwingend selbst verpflichtet (`.ja`); dasselbe gilt, wenn die
    benannte Stelle die Maßnahme nicht unverzüglich bewirken kann. -/
theorem art7_benannte_stelle_konsens_und_auffangpflicht :
    anweisungBenannterStelleZulaessigArt7 ⟨true, some true, some true⟩ = .ja ∧
    anweisungBenannterStelleZulaessigArt7 ⟨true, some false, some true⟩ = .nein ∧
    auffangpflichtAnweisendeBehoerdeArt7Abs3 ⟨true, some false, some true⟩ = .ja ∧
    auffangpflichtAnweisendeBehoerdeArt7Abs3 ⟨true, some true, some false⟩ = .ja ∧
    auffangpflichtAnweisendeBehoerdeArt7Abs3 ⟨true, some true, some true⟩ = .nein := by
  decide

/-- **Art. 9 Abs. 4 Buchst. g (Ultima-ratio-Schranke für Online-Schnittstellen- und
    Domain-Sperrungen):**
    Stehen andere wirksame Mittel zur Verfügung (`some false`) oder fehlt das Risiko einer
    schwerwiegenden Schädigung (`some false`), ist eine Sperrung zwingend unzulässig (`.nein`);
    bei ungeklärter Verhältnismäßigkeit nach Art. 10 Abs. 2 bleibt sie ehrlich `.offen`. -/
theorem art9_abs4g_ultima_ratio_und_art10_abs2 :
    let rOk : AusuebungsRahmenArt10 :=
      ⟨.ja, .unmittelbarEigeneVerantwortung_a, some true, some true⟩
    let rOffen : AusuebungsRahmenArt10 :=
      ⟨.ja, .antragAnGerichte_d, none, some true⟩
    onlineSchnittstellenMassnahmeZulaessigArt9Abs4g ⟨rOk, some true, some true⟩ = .ja ∧
    onlineSchnittstellenMassnahmeZulaessigArt9Abs4g ⟨rOk, some false, some true⟩ = .nein ∧
    onlineSchnittstellenMassnahmeZulaessigArt9Abs4g ⟨rOk, some true, some false⟩ = .nein ∧
    onlineSchnittstellenMassnahmeZulaessigArt9Abs4g ⟨rOffen, some true, some true⟩ = .offen := by
  decide

/-- **Art. 9 Abs. 3 Buchst. d (Testeinkauf / Mystery Shopping unter verdeckter Identität):**
    Ein offener Testeinkauf bedarf keiner Erforderlichkeitsprüfung der verdeckten Identität (`.ja`),
    ein verdeckter Testeinkauf ist ohne Erforderlichkeit unzulässig (`.nein`) und bei ungeklärter
    Erforderlichkeit ehrlich `.offen`. -/
theorem art9_abs3d_testeinkauf_offen_vs_verdeckt :
    let rOk : AusuebungsRahmenArt10 :=
      ⟨.ja, .unmittelbarEigeneVerantwortung_a, some true, some true⟩
    testeinkaufZulaessigArt9Abs3d rOk false none = .ja ∧
    testeinkaufZulaessigArt9Abs3d rOk true (some true) = .ja ∧
    testeinkaufZulaessigArt9Abs3d rOk true (some false) = .nein ∧
    testeinkaufZulaessigArt9Abs3d rOk true none = .offen := by
  decide

/-- **Art. 9 Abs. 5 (Sanktionsbindung an den einschlägigen Anhang-Rechtsakt):**
    Sieht der im Anhang genannte Unionsrechtsakt selbst keine Sanktionen vor (`false`), begründet
    Art. 9 Abs. 5 Satz 1 keine unionsrechtliche Sanktionsbefugnis (`.nein`); die Gesamtbefugnis
    hängt dann gemäß Satz 2 allein vom nationalen Recht ab (`.ja` / `.nein` / `.offen`). -/
theorem art9_abs5_sanktionsbindung_an_anhang :
    let rOk : AusuebungsRahmenArt10 :=
      ⟨.ja, .unmittelbarEigeneVerantwortung_a, some true, some true⟩
    unionsrechtlicheSanktionsbefugnisArt9Abs5Satz1 ⟨rOk, true, none, some true⟩ = .ja ∧
    unionsrechtlicheSanktionsbefugnisArt9Abs5Satz1 ⟨rOk, false, some true, some true⟩ = .nein ∧
    sanktionsbefugnisGesamtArt9Abs5 ⟨rOk, false, some true, some true⟩ = .ja ∧
    sanktionsbefugnisGesamtArt9Abs5 ⟨rOk, false, some false, some true⟩ = .nein ∧
    sanktionsbefugnisGesamtArt9Abs5 ⟨rOk, false, none, some true⟩ = .offen := by
  decide

/-- **Art. 10 Abs. 1 Buchst. c i. V. m. Art. 7 Abs. 1 (Kontrast der Ausübungswege):**
    Übt eine Behörde eine Befugnis über die Anweisung einer benannten Stelle aus, scheitert der
    Ausübungsrahmen ohne Behördenkonsens (`.nein`) und bleibt bei ungeklärtem Konsens `.offen`;
    erst mit Konsens (oder bei unmittelbarer Ausübung nach Buchst. a) ist der Rahmen erfüllt (`.ja`). -/
theorem art10_abs1_ausuebungsweg_benannte_stelle :
    ausuebungsRahmenZulaessigArt10
      ⟨.ja, .anweisungBenannterStelle_c ⟨true, some false, some true⟩, some true, some true⟩ = .nein ∧
    ausuebungsRahmenZulaessigArt10
      ⟨.ja, .anweisungBenannterStelle_c ⟨true, none, some true⟩, some true, some true⟩ = .offen ∧
    ausuebungsRahmenZulaessigArt10
      ⟨.ja, .anweisungBenannterStelle_c ⟨true, some true, some true⟩, some true, some true⟩ = .ja ∧
    ausuebungsRahmenZulaessigArt10
      ⟨.ja, .unmittelbarEigeneVerantwortung_a, some true, some true⟩ = .ja := by
  decide

/-- **Art. 10 Abs. 2 (Unverzichtbare Verhältnismäßigkeits- und Charta-Schranke):**
    Verstößt eine Maßnahme gegen die Verhältnismäßigkeit oder die Grundrechtecharta (`some false`),
    ist ihre Ausübung unabhängig vom Ausübungsweg nach Art. 10 Abs. 1 zwingend unzulässig (`.nein`). -/
theorem art10_abs2_unverhaeltnismaessig_immer_nein
    (r : AusuebungsRahmenArt10)
    (h : r.verhaeltnismaessigUndChartaKonform = some false) :
    ausuebungsRahmenZulaessigArt10 r = .nein := by
  unfold ausuebungsRahmenZulaessigArt10
  cases r.cpcVerstossErfasst <;> cases ausuebungswegZulaessigArt10Abs1 r.ausuebungsweg <;>
    simp [ergebnisUnd, optionBoolZuErgebnis, h]

end EuLawLean.CPC
