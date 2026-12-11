import EuLawLean.Entgelttransparenz.GeltungTransparenzUndAuskunft
import EuLawLean.Entgelttransparenz.BerichtspflichtUndGemeinsameBewertung
import EuLawLean.DSGVO.FristenUndAuskunft
import EuLawLean.DSGVO.Betroffenenrechte
import EuLawLean.Geschaeftsgeheimnisse.BegriffUndSchranken
import EuLawLean.Geschaeftsgeheimnisse.VerfahrenUndAbhilfen
import EuLawLean.Hinweisgeber.GeltungUndAnwendungsbereich
import EuLawLean.Hinweisgeber.SchutzUndCrossActBruecken
import EuLawLean.AIAct.GeltungUndVerbote
import EuLawLean.AIAct.HochrisikoUndGPAI
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen
import EuLawLean.Verbandsklagen.FinanzierungVerjaehrungVergleich

/-!
# Entgelttransparenz-Richtlinie (RL (EU) 2023/970): Rechtsdurchsetzung (Art. 14–26) und fünf Live-Cross-Act-Brücken (DSGVO, Geschäftsgeheimnis-RL, Hinweisgeber-RL, AI Act, Verbandsklagen-RL)

Rechtsakt: Richtlinie (EU) 2023/970 des Europäischen Parlaments und des Rates vom 10. Mai 2023
(ABl. L 132 vom 17. 5. 2023, S. 21; CELEX `32023L0970`, Stand `11. 12. 2026`).

Modelliert:
* **Art. 14–15 (Rechtsschutz & Klagebefugnis von Verbänden und Gleichbehandlungsstellen):**
  Gerichtlicher Rechtsschutz auch nach Beendigung des Beschäftigungsverhältnisses (`Art. 14`);
  Beteiligung und Handeln im Namen oder zur Unterstützung von Arbeitnehmern mit deren Zustimmung
  (`Art. 15`) samt Sprachfassungs-Lesart (`DE` „beteiligen“ vs. `FR` „engager“ und `EN` „engage in“).
* **Art. 16 (Vollständiger Schadensersatz ohne vorab festgelegte Obergrenze):**
  Vollständige Nachzahlung entgangener Entgelte, Boni und Sachleistungen, entgangener Chancen,
  immaterieller Schäden, intersektioneller Schäden sowie Verzugszinsen (`Abs. 3`); zwingendes
  Verbot jeder vorab festgelegten Obergrenze (`Abs. 4`, *Arjona Camacho* C-407/14).
* **Art. 17 (Sonstige Abhilfemaßnahmen & Zwangsgelder):** Unterlassungs- und Erfüllungsanordnungen
  zulasten der beklagten Partei (`Abs. 1`) sowie Zwangsgelder bei Nichtbefolgung (`Abs. 2`).
* **Art. 18 (Verlagerung der Beweislast):**
  - `Abs. 1`: Prima-facie-Beweislastumkehr bei Glaubhaftmachung von Diskriminierungstatsachen;
  - `Abs. 2`: Automatische Beweislastumkehr bei Nichterfüllung von Transparenzpflichten nach
    `Art. 5, 6, 7, 9, 10` (ohne `Art. 4` und `Art. 8`!) samt Gegenausnahme „offensichtlich
    unbeabsichtigt und geringfügig“ (`UAbs. 2`) und Konjunktions-Lesart (`und` vs. `oder` nach
    ErwG 52);
  - `Abs. 4`: Ausnahme für Amtsermittlungsverfahren erfasst ausdrücklich nur **`Abs. 1`**, nicht
    aber die automatische Beweislastumkehr nach **`Abs. 2`**!
  - `Abs. 5`: Ausschluss für Strafverfahren vorbehaltlich nationalen Rechts.
* **Art. 19 (Nachweis gleicher oder gleichwertiger Arbeit):** Einheitliche Quelle (`Abs. 1`,
  *Lawrence* C-320/00) samt DE vs. EN/FR Sprachdivergenz („**alle** relevanten Elemente“ in DE vs.
  „**the** elements of pay relevant“ in EN und „les éléments de rémunération pertinents“ in FR!),
  nicht gleichzeitige Beschäftigung (`Abs. 2`, *Macarthys* C-129/79) sowie hypothetische
  Vergleichsperson und Statistiken (`Abs. 3`).
* **Art. 20 (Zugang zu Beweismitteln & Vertraulichkeitsschutz):** Offenlegungsanordnung (`Abs. 1`),
  vertrauliche Informationen mit wirksamen gerichtlichen Schutzmaßnahmen (`Abs. 2`) sowie **DE vs.
  EN/FR Sprachdivergenz in `Art. 20 Abs. 3`** (DE verengt „rules which are more favourable to
  claimants“ / „règles plus favorables aux plaignants“ fehlerhaft auf „günstigere
  **Beweislastregelung**“!).
* **Art. 21 (Verjährungsfristen & Ausschlussfristen-Lücke):** Mindestfrist **3 Jahre** (`2` vs.
  `3` Jahre), kein Beginn vor Kenntnis oder zumutbarer Kenntnis (`Abs. 1`), Hemmung oder
  Unterbrechung bei Beschwerde beim Arbeitgeber oder Klage (`Abs. 2`), sowie die ausdrückliche
  **Totalausnahme für Vorschriften über das Erlöschen von Ansprüchen** (`Abs. 3`, EN „rules on the
  expiry of claims“, FR „délais de forclusion“).
* **Art. 22–26:** Verfahrenskostenbefreiung bei berechtigten Klagegründen (`Art. 22`), wirksame
  Sanktionen inkl. Geldbußen, intersektioneller Erschwerung und Wiederholungsverstößen (`Art. 23`),
  öffentliches Auftragswesen (`Art. 24 Abs. 2` mit strengem **`> 5 %`** bzw. `≥ 501 bp` im
  Gegensatz zu `≥ 5 %` bzw. `500 bp` in `Art. 10 Abs. 1 Buchst. a`!), Maßregelungsverbot
  (`Art. 25`, *Hakelbracht* C-404/18) sowie Erstreckung des Kapitels III auf `Art. 4 RL 2006/54/EG`
  (`Art. 26`).
* **Fünf Live-Cross-Act-Brücken** (echte Aufrufe bestehender Module auf `main`):
  1. **`EuLawLean.DSGVO`:** `Art. 12` (Re-Identifizierungsschutz & indirekte Offenlegung) gekoppelt
     mit `DSGVO.dsgvoAnwendbar`, `DSGVO.Rechtsgrundlage.rechtlicheVerpflichtungArt6Abs1c`,
     `DSGVO.art15Auskunftsumfang` und `DSGVO.art15KopieUngeschwaerztAnspruch`.
  2. **`EuLawLean.Geschaeftsgeheimnisse`:** `Art. 7 Abs. 5` (Verbot von
     Gehaltsverschwiegenheitsklauseln) und `Art. 20 Abs. 2` (Vertraulichkeitsschutz bei
     Offenlegung) gekoppelt mit `Geschaeftsgeheimnisse.handlungRechtmaessigArt3Abs2`,
     `Geschaeftsgeheimnisse.antragMussAbgelehntWerdenArt5`,
     `Geschaeftsgeheimnisse.schutzanspruchDemGrundeNach` und
     `Geschaeftsgeheimnisse.vertraulichkeitsClubKonformArt9`.
  3. **`EuLawLean.Hinweisgeber`:** `Art. 25` (Maßregelungsverbot) und `Art. 24` (öffentliches
     Auftragswesen) gekoppelt mit `Hinweisgeber.sachlichErfasstArt2` und
     `Hinweisgeber.repressalieNachBeweislastArt21Abs5` (Nachweis der Schutzlücke außerhalb des
     öffentlichen Auftragswesens ohne nationale Erweiterung).
  4. **`EuLawLean.AIAct`:** `Art. 4 Abs. 4` (geschlechtsneutrale Arbeitsbewertung und Einstufung)
     gekoppelt mit `AIAct.bereichAnwendbar` und `AIAct.hochrisikoAnhangIIISchiene` für
     `AnhangIIIBereich.beschaeftigungUndPersonal` (exakte **543-Tage-Übergangslücke** zwischen
     `7. 6. 2026` nach `Art. 34 RL 2023/970` und `2. 12. 2027` nach `VO (EU) 2026/1744`!).
  5. **`EuLawLean.Verbandsklagen`:** `Art. 15` (Verbands- und Gleichbehandlungsstellen-Beteiligung)
     gekoppelt mit `Verbandsklagen.bestimmeRegimeArt22` und
     `Verbandsklagen.anwendungsbereichEroeffnetArt2` (Arbeitsrecht außerhalb von Anhang I der
     Verbraucher-Verbandsklagen-RL (EU) 2020/1828!).

Nicht modelliert:
* Nationale Prozessordnungen für Schlichtungsverfahren (`Art. 14`), Qualifikationskriterien für
  Verbandsvertreter (ErwG 48) und konkrete Geldbußen-Bemessungstabellen (`Art. 23 Abs. 2`).
* Die allgemeine Grundfreiheiten- und Effektivitätskontrolle nationaler Ausschlussfristen nach
  EuGH-Rechtsprechung (*Preston* C-78/98, *Bulicke* C-246/09), die außerhalb des Art. 21 Abs. 3
  als ungeschriebene Schranke verbleibt.
-/

namespace EuLawLean.Entgelttransparenz

open EuLawLean

/-! ## Wörtliche Zitate (`32023L0970`, Art. 14–26 und Erwägungsgründe) -/

def erwG52_danfossUndEinzelverstoss : Zitat := zitat "32023L0970" "ErwG 52"
  "Entsprechend sollte die Beweislast auf die beklagte Partei verlagert werden, wenn ein Arbeitgeber die in dieser Richtlinie festgelegten Verpflichtungen zur Entgelttransparenz nicht erfüllt, beispielsweise indem er sich weigert, von den Arbeitnehmern angeforderte Informationen bereitzustellen, oder gegebenenfalls nicht über das geschlechtsspezifische Entgeltgefälle Bericht erstattet, es sei denn, der Arbeitgeber weist nach, dass ein solcher Verstoß offensichtlich unbeabsichtigt und geringfügig war."

def art14_rechtsschutz : Zitat := zitat "32023L0970" "Art. 14"
  "Diese Verfahren müssen für Arbeitnehmer und Personen, die in ihrem Namen handeln, selbst nach Beendigung des Beschäftigungsverhältnisses, während dessen die Diskriminierung vorgekommen sein soll, leicht zugänglich sein."

def art15_verfahrenVerbaende : Zitat := zitat "32023L0970" "Art. 15"
  "Die Mitgliedstaaten stellen sicher, dass Verbände, Organisationen, Gleichbehandlungsstellen und Arbeitnehmervertreter oder andere juristische Personen, die gemäß den im nationalen Recht festgelegten Kriterien ein berechtigtes Interesse an der Gewährleistung der Gleichstellung von Männern und Frauen haben, sich an Verwaltungs- oder Gerichtsverfahren betreffend eine mutmaßliche Verletzung der Rechte oder Pflichten im Zusammenhang mit dem Grundsatz des gleichen Entgelts beteiligen können. Sie können mit Zustimmung eines Arbeitnehmers, der mutmaßliches Opfer einer Verletzung von Rechten oder Pflichten im Zusammenhang mit dem Grundsatz des gleichen Entgelts ist, im Namen oder zur Unterstützung dieser Person handeln."

def art16_3 : Zitat := zitat "32023L0970" "Art. 16 Abs. 3"
  "Die Mitgliedstaaten stellen sicher, dass der Schadensersatz oder die Entschädigung die vollständige Nachzahlung entgangener Entgelte und damit verbundener Boni oder Sachleistungen sowie den Schadensersatz für entgangene Chancen, immateriellen Schaden, jeglichen Schaden, der durch andere relevante Faktoren verursacht wurde, zu denen auch intersektionelle Diskriminierung zählen kann, und Verzugszinsen umfasst."

def art16_4 : Zitat := zitat "32023L0970" "Art. 16 Abs. 4"
  "Der Schadensersatz oder die Entschädigung darf nicht durch eine vorab festgelegte Obergrenze beschränkt werden."

def art17_1 : Zitat := zitat "32023L0970" "Art. 17 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass die zuständigen Behörden oder nationalen Gerichte im Falle einer Verletzung von Rechten oder Pflichten im Zusammenhang mit dem Grundsatz des gleichen Entgelts im Einklang mit dem nationalen Recht auf Antrag der klagenden Partei und zulasten der beklagten Partei Folgendes anordnen können:"

def art17_2 : Zitat := zitat "32023L0970" "Art. 17 Abs. 2"
  "Kommt eine beklagte Partei einer Anordnung nach Absatz 1 nicht nach, so stellen die Mitgliedstaaten sicher, dass ihre zuständigen Behörden oder nationalen Gerichte in der Lage sind, gegebenenfalls Zwangsgelder zu verhängen, um die Erfüllung sicherzustellen."

def art18_1 : Zitat := zitat "32023L0970" "Art. 18 Abs. 1"
  "Die Mitgliedstaaten ergreifen im Einklang mit ihrem nationalen Justizsystem geeignete Maßnahmen, um sicherzustellen, dass in Fällen, in denen Arbeitnehmer, die sich durch die Nichtanwendung des Grundsatzes des gleichen Entgelts in ihren Rechten für verletzt halten, bei einer zuständigen Behörde oder einem nationalen Gericht Tatsachen glaubhaft machen, die das Vorliegen einer unmittelbaren oder mittelbaren Diskriminierung vermuten lassen, die beklagte Partei nachweisen muss, dass keine unmittelbare oder mittelbare Entgeltdiskriminierung vorliegt."

def art18_2_uabs1 : Zitat := zitat "32023L0970" "Art. 18 Abs. 2 UAbs. 1"
  "Die Mitgliedstaaten stellen sicher, dass in Verwaltungs- oder Gerichtsverfahren in Bezug auf mutmaßliche unmittelbare oder mittelbare Entgeltdiskriminierung, die Fälle betreffen, in denen der Arbeitgeber Pflichten im Zusammenhang mit der Entgelttransparenz nach den Artikeln 5, 6, 7, 9 und 10 nicht erfüllt hat, der Arbeitgeber nachweisen muss, dass keine derartige Diskriminierung vorliegt."

def art18_2_uabs2 : Zitat := zitat "32023L0970" "Art. 18 Abs. 2 UAbs. 2"
  "Unterabsatz 1 des vorliegenden Absatzes findet keine Anwendung, wenn der Arbeitgeber nachweist, dass der Verstoß gegen die Verpflichtungen nach den Artikeln 5, 6, 7, 9 und 10 offensichtlich unbeabsichtigt und geringfügig war."

def art18_4 : Zitat := zitat "32023L0970" "Art. 18 Abs. 4"
  "Die Mitgliedstaaten können davon absehen, Absatz 1 auf Verfahren anzuwenden, in denen die zuständige Behörde oder das Gericht den Sachverhalt ermittelt."

def art18_5 : Zitat := zitat "32023L0970" "Art. 18 Abs. 5"
  "Vorbehaltlich anderslautender nationaler Rechtsvorschriften gilt dieser Artikel nicht für Strafverfahren."

def art19_1 : Zitat := zitat "32023L0970" "Art. 19 Abs. 1"
  "Bei der Bewertung, ob Arbeitnehmerinnen und Arbeitnehmer die gleiche oder gleichwertige Arbeit verrichten, ist die Bewertung, ob sich die Arbeitnehmer in einer vergleichbaren Situation befinden, nicht auf Situationen beschränkt, in denen Arbeitnehmerinnen und Arbeitnehmer für denselben Arbeitgeber arbeiten, sondern wird auf eine einheitliche Quelle, die die Entgeltbedingungen festlegt, ausgeweitet. Eine einheitliche Quelle besteht, wenn diese alle für den Vergleich zwischen Arbeitnehmern relevanten Elemente des Entgelts festlegt."

def art19_2 : Zitat := zitat "32023L0970" "Art. 19 Abs. 2"
  "Die Bewertung, ob sich Arbeitnehmer in einer vergleichbaren Situation befinden, ist nicht auf Arbeitnehmer beschränkt, die zur gleichen Zeit wie der betreffende Arbeitnehmer beschäftigt sind."

def art19_3 : Zitat := zitat "32023L0970" "Art. 19 Abs. 3"
  "Wenn keine echte Vergleichsperson ermittelt werden kann, können andere Beweismittel zum Nachweis einer mutmaßlichen Entgeltdiskriminierung herangezogen werden, einschließlich Statistiken oder eines Vergleichs darüber, wie ein Arbeitnehmer in einer vergleichbaren Situation behandelt würde."

def art20_1 : Zitat := zitat "32023L0970" "Art. 20 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass zuständige Behörden oder nationale Gerichte in Verfahren betreffend Ansprüche auf gleiches Entgelt im Einklang mit den nationalen Rechtsvorschriften und Gepflogenheiten anordnen können, dass die beklagte Partei einschlägige Beweismittel, die sich in ihrer Verfügungsgewalt befinden, offenlegt."

def art20_2 : Zitat := zitat "32023L0970" "Art. 20 Abs. 2"
  "Die Mitgliedstaaten stellen sicher, dass die zuständigen Behörden oder die nationalen Gerichte befugt sind, die Offenlegung von Beweismitteln, die vertrauliche Informationen enthalten, anzuordnen, wenn sie diese als sachdienlich für den Anspruch auf gleiches Entgelt erachten. Die Mitgliedstaaten stellen sicher, dass die zuständigen Behörden oder die nationalen Gerichte bei der Anordnung der Offenlegung solcher Informationen im Einklang mit nationalem Verfahrensrecht über wirksame Maßnahmen zu deren Schutz verfügen."

def art20_3 : Zitat := zitat "32023L0970" "Art. 20 Abs. 3"
  "Dieser Artikel lässt das Recht der Mitgliedstaaten, eine für die klagende Partei günstigere Beweislastregelung aufrechtzuerhalten oder einzuführen, unberührt."

def art21_1 : Zitat := zitat "32023L0970" "Art. 21 Abs. 1"
  "Die Verjährungsfristen beginnen nicht, bevor die klagende Partei Kenntnis von einem Verstoß hat oder diese Kenntnis vernünftigerweise von ihm erwartet werden kann. Die Mitgliedstaaten können beschließen, dass Verjährungsfristen nicht beginnen, solange ein Verstoß weiter besteht, oder dass sie nicht vor Beendigung des Arbeitsvertrags oder des Beschäftigungsverhältnisses beginnen. Diese Verjährungsfristen dürfen nicht kürzer sein als drei Jahre."

def art21_2 : Zitat := zitat "32023L0970" "Art. 21 Abs. 2"
  "Die Mitgliedstaaten stellen sicher, dass Verjährungsfristen gehemmt oder — je nach nationalem Recht — unterbrochen werden, sobald eine klagende Partei tätig wird, indem sie den Arbeitgeber über eine Beschwerde in Kenntnis setzt oder indem sie, direkt oder über die Arbeitnehmervertreter, die Arbeitsaufsichtsbehörde oder die Gleichbehandlungsstelle ein Verfahren bei einem Gericht anstrengt."

def art21_3 : Zitat := zitat "32023L0970" "Art. 21 Abs. 3"
  "Dieser Artikel gilt nicht für Vorschriften über das Erlöschen von Ansprüchen."

def art22_kosten : Zitat := zitat "32023L0970" "Art. 22"
  "Die Mitgliedstaaten stellen sicher, dass in Fällen, in denen die beklagte Partei in einem Verfahren aufgrund eines Anspruchs wegen Entgeltdiskriminierung die obsiegende Partei ist, die nationalen Gerichte im Einklang mit dem nationalen Recht bewerten können, ob die unterlegene klagende Partei berechtigte Gründe hatte, den Anspruch geltend zu machen, und, wenn dies der Fall ist, zu beurteilen, ob es angemessen wäre, dass die unterlegene klagende Partei die Verfahrenskosten nicht tragen muss."

def art23_2_und_4 : Zitat := zitat "32023L0970" "Art. 23 Abs. 2"
  "Zu diesen Sanktionen gehören auch Geldbußen, die gemäß dem nationalen Recht festgesetzt werden."

def art23_4 : Zitat := zitat "32023L0970" "Art. 23 Abs. 4"
  "Die Mitgliedstaaten stellen sicher, dass für wiederholte Verletzungen der Rechte und Pflichten im Zusammenhang mit dem Grundsatz des gleichen Entgelts spezifische Sanktionen Anwendung finden."

def art24_2 : Zitat := zitat "32023L0970" "Art. 24 Abs. 2"
  "können öffentliche Auftraggeber einen Wirtschaftsteilnehmer von der Teilnahme an einem Vergabeverfahren ausschließen oder von den Mitgliedstaaten dazu angewiesen werden, wenn sie in geeigneter Form eine Verletzung der Pflichten nach Absatz 1 des vorliegenden Artikels im Zusammenhang mit der Nichteinhaltung der Pflichten hinsichtlich der Entgelttransparenz oder mit einem Entgeltgefälle von mehr als 5 % in einer Gruppe von Arbeitnehmern nachweisen und der Arbeitgeber diesen Unterschied nicht auf der Grundlage objektiver, geschlechtsneutraler Kriterien begründen kann."

def art25_1 : Zitat := zitat "32023L0970" "Art. 25 Abs. 1"
  "Arbeitnehmer und deren Arbeitnehmervertreter dürfen nicht deshalb ungünstiger behandelt werden, weil sie ihre Rechte in Bezug auf den Grundsatz des gleichen Entgelts ausgeübt haben oder eine andere Person beim Schutz ihrer Rechte unterstützt haben."

def art25_2 : Zitat := zitat "32023L0970" "Art. 25 Abs. 2"
  "Die Mitgliedstaaten treffen im Rahmen ihrer nationalen Rechtsordnungen die erforderlichen Maßnahmen, um Arbeitnehmer, einschließlich Arbeitnehmer, die Arbeitnehmervertreter sind, vor Entlassung oder anderen Benachteiligungen durch einen Arbeitgeber zu schützen, die als Reaktion auf eine Beschwerde innerhalb der Organisation des Arbeitgebers oder auf die Einleitung eines Verwaltungsverfahrens oder eines Gerichtsverfahrens für die Zwecke der Durchsetzung von Rechten oder Pflichten im Zusammenhang mit dem Grundsatz des gleichen Entgelts erfolgen."

def art26_rl2006_54 : Zitat := zitat "32023L0970" "Art. 26"
  "Kapitel III der vorliegenden Richtlinie findet auf Verfahren betreffend die Rechte oder Pflichten im Zusammenhang mit dem Grundsatz des gleichen Entgelts nach Artikel 4 der Richtlinie 2006/54/EG Anwendung."

/-! ## 1. Rechtsschutz und Verbandsbeteiligung (Art. 14–15) -/

/-- Sprachfassungs-Lesart zu `Art. 15 Satz 1`:
    * **DE:** „sich an Verwaltungs- oder Gerichtsverfahren … **beteiligen** können“ (klingt nach
      bloßer Beteiligung an einem laufenden Verfahren).
    * **FR:** „puissent **engager** toute procédure administrative ou judiciaire“ (eigenständige
      Einleitung eines Verfahrens).
    * **EN:** „may **engage in** any administrative procedure or court proceedings“. -/
inductive LesartArt15Satz1Beteiligung where
  | deNurBeteiligungOhneEigenesInitiativrecht
  | frEnEigenstaendigesEinleitungsrecht
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Befugnis von Verbänden, Organisationen, Gleichbehandlungsstellen
    oder Arbeitnehmervertretern nach Art. 15. -/
structure VerbandsBeteiligungLageArt15 where
  /-- Besteht nach den Kriterien des nationalen Rechts ein berechtigtes Interesse an der
      Gewährleistung der Gleichstellung von Männern und Frauen? -/
  berechtigtesInteresseNachNationalemRecht : Option Bool
  /-- Handelt der Verband im Namen oder zur Unterstützung eines konkreten Arbeitnehmers? -/
  handelnImNamenOderZurUnterstuetzung : Bool
  /-- Falls ja: Liegt die Zustimmung dieses Arbeitnehmers vor (Art. 15 Satz 2)? -/
  zustimmungDesArbeitnehmersVorhanden : Bool
  /-- Möchte der Verband ein Verfahren eigenständig einleiten (statt nur beizutreten)? -/
  eigenstaendigeVerfahrenseinleitung : Bool
deriving DecidableEq, Repr

/-- Art. 15: Ist das Auftreten des Verbands oder der Gleichbehandlungsstelle unionsrechtlich
    gesichert? -/
def verbandsHandelnZulaessigArt15 (l : LesartArt15Satz1Beteiligung)
    (v : VerbandsBeteiligungLageArt15) : Ergebnis :=
  let basis : Ergebnis := vonOption v.berechtigtesInteresseNachNationalemRecht
  if v.handelnImNamenOderZurUnterstuetzung then
    if !v.zustimmungDesArbeitnehmersVorhanden then .nein
    else basis
  else if v.eigenstaendigeVerfahrenseinleitung then
    match l with
    | .deNurBeteiligungOhneEigenesInitiativrecht => .offen
    | .frEnEigenstaendigesEinleitungsrecht => basis
  else
    basis

/-- Art. 14: Ist der Zugang zu gerichtlichen Verfahren auch nach Beendigung des
    Beschäftigungsverhältnisses zwingend zu gewährleisten? -/
def gerichtszugangKonformArt14 (nachBeendigungZugaenglich : Bool)
    (leichtZugaenglich : Option Bool) : Ergebnis :=
  if !nachBeendigungZugaenglich then .nein
  else vonOption leichtZugaenglich

/-! ## 2. Schadensersatz ohne Obergrenze & Sonstige Abhilfen (Art. 16–17) -/

/-- Prüfung einer nationalen Schadensersatzregelung am Maßstab von Art. 16 Abs. 1–4. -/
structure SchadensersatzRegelungArt16 where
  umfasstVollstaendigeEntgeltnachzahlungUndSachleistungen : Bool
  umfasstEntgangeneChancen : Bool
  umfasstImmateriellenSchaden : Bool
  umfasstIntersektionelleUndSonstigeFaktoren : Bool
  umfasstVerzugszinsen : Bool
  /-- Art. 16 Abs. 4: Besteht eine vorab festgelegte Obergrenze? Falls `true` → stets `.nein`! -/
  hatVorabFestgelegteObergrenze : Bool
  /-- Art. 16 Abs. 2: Ist der Ersatz tatsächlich, wirksam, abschreckend und angemessen? -/
  wirksamAbschreckendUndAngemessen : Option Bool
deriving DecidableEq, Repr

/-- Art. 16 Abs. 1–4: Entspricht die Schadensersatzregelung der Richtlinie? -/
def schadensersatzRegelungKonformArt16 (s : SchadensersatzRegelungArt16) : Ergebnis :=
  if s.hatVorabFestgelegteObergrenze ||
     !s.umfasstVollstaendigeEntgeltnachzahlungUndSachleistungen ||
     !s.umfasstEntgangeneChancen ||
     !s.umfasstImmateriellenSchaden ||
     !s.umfasstIntersektionelleUndSonstigeFaktoren ||
     !s.umfasstVerzugszinsen then
    .nein
  else
    vonOption s.wirksamAbschreckendUndAngemessen

/-- Art. 17 Abs. 1–2: Genügen die behördlichen oder gerichtlichen Abhilfebefugnisse
    (Unterlassung, Erfüllungsmaßnahmen zulasten des Beklagten und Zwangsgeld)? -/
def abhilfebefugnisseKonformArt17 (unterlassungMoeglich erfuellungsmassnahmenMoeglich
    zulastenBeklagter zwangsgeldBeiNichtbefolgungMoeglich : Bool) : Bool :=
  unterlassungMoeglich && erfuellungsmassnahmenMoeglich &&
  zulastenBeklagter && zwangsgeldBeiNichtbefolgungMoeglich

/-! ## 3. Verlagerung der Beweislast (Art. 18) -/

/-- Verfahrensart zur Anwendung der Ausnahmen nach Art. 18 Abs. 4 und Abs. 5. -/
inductive VerfahrensartArt18 where
  | zivilOderArbeitsgericht
  | amtsermittlungsVerfahrenArt18Abs4
  | strafverfahrenArt18Abs5
deriving DecidableEq, Repr

/-- Sprachfassungs- und Auslegungslesart zur Aufzählung „nach den Artikeln 5, 6, 7, 9 **und** 10“
    in `Art. 18 Abs. 2 UAbs. 1` (DE „und“, EN „and“, FR „et“ vs. ErwG 52 „beispielsweise … **oder**“). -/
inductive LesartArt18Abs2Konjunktion where
  /-- Teleologische und systematische Lesart (ErwG 52): Bereits der Verstoß gegen **eine einzelne**
      der Pflichten aus Art. 5, 6, 7, 9 oder 10 löst die automatische Beweislastumkehr aus. -/
  | teleologischEinzelverstossErwG52
  /-- Überspitzte wörtliche Lesart des „und“: Alle fünf Pflichten müssten kumulativ verletzt sein
      (wäre für Arbeitgeber mit `< 100` AN rechtlich unerfüllbar). -/
  | woertlichKumulativAlleFuenf
deriving DecidableEq, Repr

/-- Konkreter Transparenzpflichtverstoß zur Prüfung der automatischen Beweislastumkehr nach
    Art. 18 Abs. 2. Beachte: `Art. 4` (Entgeltstrukturen) und `Art. 8` (Barrierefreiheit) sind im
    abschließenden Katalog des Art. 18 Abs. 2 **nicht** enthalten! -/
structure TransparenzVerstoesseArt18Abs2 where
  verstossArt5 : Bool := false
  verstossArt6 : Bool := false
  verstossArt7 : Bool := false
  verstossArt9 : Bool := false
  verstossArt10 : Bool := false
  /-- Nicht in Art. 18 Abs. 2 gelistet! Kann nur mittelbar über Art. 18 Abs. 1 wirken. -/
  verstossArt4OhneArt5Bis10 : Bool := false
  /-- Nicht in Art. 18 Abs. 2 gelistet! Kann nur mittelbar über Art. 18 Abs. 1 wirken. -/
  verstossArt8OhneArt5Bis10 : Bool := false
deriving DecidableEq, Repr

/-- Löst die Pflichtverletzung den Tatbestand des Art. 18 Abs. 2 UAbs. 1 aus? -/
def art18Abs2KatalogAusgeloest (l : LesartArt18Abs2Konjunktion)
    (v : TransparenzVerstoesseArt18Abs2) : Bool :=
  match l with
  | .teleologischEinzelverstossErwG52 =>
    v.verstossArt5 || v.verstossArt6 || v.verstossArt7 || v.verstossArt9 || v.verstossArt10
  | .woertlichKumulativAlleFuenf =>
    v.verstossArt5 && v.verstossArt6 && v.verstossArt7 && v.verstossArt9 && v.verstossArt10

/-- Vollständiger Sachverhalt zur Prüfung der Beweislastumkehr nach Art. 18 Abs. 1–5. -/
structure BeweislastLageArt18 where
  verfahrensart : VerfahrensartArt18
  /-- Art. 18 Abs. 4: Hat der Mitgliedstaat von der Befugnis Gebrauch gemacht, `Abs. 1` in
      Amtsermittlungsverfahren nicht anzuwenden? -/
  mitgliedstaatSchliesstAbs1BeiAmtsermittlungAus : Bool
  /-- Art. 18 Abs. 5: Erstreckt nationales Recht Art. 18 ausnahmsweise auf Strafverfahren? -/
  nationalesRechtErstrecktAufStrafverfahren : Bool
  /-- Art. 18 Abs. 1: Hat der Arbeitnehmer Tatsachen glaubhaft gemacht, die eine unmittelbare
      oder mittelbare Diskriminierung vermuten lassen? -/
  tatsachenFuerVermutungGlaubhaftGemachtArt18Abs1 : Option Bool
  /-- Art. 18 Abs. 2 UAbs. 1: Verletzte Transparenzpflichten des Arbeitgebers. -/
  transparenzVerstoesse : TransparenzVerstoesseArt18Abs2
  /-- Art. 18 Abs. 2 UAbs. 2 (Gegenausnahme — Beweislast beim Arbeitgeber!): Hat der Arbeitgeber
      nachgewiesen, dass der Verstoß **offensichtlich unbeabsichtigt und geringfügig** war? -/
  arbeitgeberWeistUnbeabsichtigtUndGeringfuegigNach : Option Bool
deriving DecidableEq, Repr

/-- Art. 18 Abs. 1–5: Wird die Beweislast darauf verlagert, dass die beklagte Partei (Arbeitgeber)
    nachweisen muss, dass keine Entgeltdiskriminierung vorliegt?
    * **Strafverfahren (Abs. 5):** `.nein`, sofern nicht nationales Recht Abweichendes bestimmt.
    * **Automatische Schiene (Abs. 2):** Greift bei Verstoß gegen Art. 5, 6, 7, 9 oder 10 —
      **auch** in Amtsermittlungsverfahren, weil `Art. 18 Abs. 4` ausdrücklich nur **`Abs. 1`**
      ausnimmt! Wird nur durch den Arbeitgebernachweis nach `Abs. 2 UAbs. 2` („offensichtlich
      unbeabsichtigt und geringfügig“) gesperrt.
    * **Prima-facie-Schiene (Abs. 1):** Greift bei glaubhaft gemachten Tatsachen, außer wenn
      `Abs. 4` im Amtsermittlungsverfahren greift. -/
def beweislastVerlagertArt18 (l : LesartArt18Abs2Konjunktion) (b : BeweislastLageArt18) : Ergebnis :=
  if b.verfahrensart == .strafverfahrenArt18Abs5 && !b.nationalesRechtErstrecktAufStrafverfahren then
    .nein
  else
    let schieneAbs2 : Ergebnis :=
      if art18Abs2KatalogAusgeloest l b.transparenzVerstoesse then
        vonOptionNicht b.arbeitgeberWeistUnbeabsichtigtUndGeringfuegigNach
      else
        .nein
    let schieneAbs1 : Ergebnis :=
      if b.verfahrensart == .amtsermittlungsVerfahrenArt18Abs4 &&
         b.mitgliedstaatSchliesstAbs1BeiAmtsermittlungAus then
        .nein
      else
        vonOption b.tatsachenFuerVermutungGlaubhaftGemachtArt18Abs1
    oderErgebnis schieneAbs2 schieneAbs1

/-! ## 4. Nachweis gleichwertiger Arbeit, Beweismittelzugang & Verjährung (Art. 19–21) -/

/-- Sprachfassungs-Lesart zu `Art. 19 Abs. 1 Satz 2` (Begriff der „einheitlichen Quelle“):
    * **DE:** „wenn diese **alle** für den Vergleich zwischen Arbeitnehmern relevanten Elemente des
      Entgelts festlegt“ (Allquantor „alle“).
    * **EN:** „where it stipulates **the elements of pay relevant** for the comparison of workers“.
    * **FR:** „lorsque celle-ci précise **les éléments de rémunération pertinents** pour la
      comparaison des travailleurs“. -/
inductive LesartArt19Abs1EinheitlicheQuelle where
  /-- Wörtliche deutsche Fassung: erfordert, dass die einheitliche Quelle **alle** relevanten
      Entgeltbestandteile festlegt (z. B. auch dezentrale Tochtergesellschafts-Boni). -/
  | deAlleRelevantenElemente
  /-- Verbindliche EN/FR-Fassung: genügt, dass die Quelle die für den konkreten Streitvergleich
      maßgeblichen Entgeltbestandteile festlegt (z. B. das streitige Tarif-Grundgehalt). -/
  | enFrStreitgegenstaendlicheElemente
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung einer zulässigen Vergleichsgrundlage nach Art. 19 Abs. 1–3. -/
structure VergleichsLageArt19 where
  derselbeArbeitgeber : Bool
  /-- Falls unterschiedliche Arbeitgeber: Legt eine einheitliche Quelle die für den konkreten
      Vergleich streitgegenständlichen Entgeltelemente fest? -/
  einheitlicheQuelleStreitElemente : Bool
  /-- Legt diese einheitliche Quelle sogar **alle** Entgeltelemente (inkl. lokaler Boni) fest? -/
  einheitlicheQuelleAlleElemente : Bool
  /-- Ist eine echte Vergleichsperson (gleichzeitig oder zeitlich versetzt, Abs. 2) ermittelbar? -/
  echteVergleichspersonErmittelbar : Bool
  /-- Falls keine echte Vergleichsperson ermittelbar (Abs. 3): Liegen andere Beweismittel
      (Statistiken oder hypothetische Vergleichsperson) vor? -/
  hypothetischeVergleichspersonOderStatistik : Bool
deriving DecidableEq, Repr

/-- Art. 19 Abs. 1–3: Steht dem Arbeitnehmer eine zulässige Vergleichsgrundlage (einschließlich
    zeitversetzter Vergleichsperson nach Abs. 2 und hypothetischer Vergleichsperson nach Abs. 3)
    zur Verfügung? -/
def vergleichsgrundlageZulaessigArt19 (l : LesartArt19Abs1EinheitlicheQuelle)
    (v : VergleichsLageArt19) : Bool :=
  let quellenBasis : Bool :=
    v.derselbeArbeitgeber ||
    match l with
    | .deAlleRelevantenElemente => v.einheitlicheQuelleAlleElemente
    | .enFrStreitgegenstaendlicheElemente => v.einheitlicheQuelleStreitElemente
  if v.echteVergleichspersonErmittelbar then
    quellenBasis
  else
    v.hypothetischeVergleichspersonOderStatistik

/-- Sprachfassungs-Lesart zu `Art. 20 Abs. 3`:
    * **DE:** „eine für die klagende Partei günstigere **Beweislastregelung**“ (verengt den Schutz
      im Artikel über *Zugang zu Beweismitteln* sachwidrig auf die Beweislast!).
    * **EN:** „**rules which are more favourable to claimants**“.
    * **FR:** „**des règles plus favorables aux plaignants**“. -/
inductive LesartArt20Abs3GuenstigereRegelung where
  | deVerengtAufBeweislastregelung
  | enFrAllgemeineKlaegerguenstigeVerfahrensUndOffenlegungsregeln
deriving DecidableEq, Repr

/-- Art. 20 Abs. 2: Zulässigkeit einer gerichtlichen oder behördlichen Offenlegungsanordnung
    für Beweismittel mit vertraulichen Informationen. -/
def offenlegungVertraulicherBeweiseZulaessigArt20Abs2
    (inVerfuegungsgewaltBeklagter : Bool)
    (sachdienlichFuerAnspruch : Option Bool)
    (wirksameSchutzmassnahmenVorhanden : Option Bool) : Ergebnis :=
  if !inVerfuegungsgewaltBeklagter then .nein
  else undErgebnis (vonOption sachdienlichFuerAnspruch) (vonOption wirksameSchutzmassnahmenVorhanden)

/-- Art. 20 Abs. 3: Bleibt eine nationale, für die klagende Partei günstigere **Offenlegungsregel**
    (die keine Beweislastregel ist) ausdrücklich nach Art. 20 Abs. 3 unberührt? -/
def guenstigereOffenlegungsregelUnberuehrtArt20Abs3
    (l : LesartArt20Abs3GuenstigereRegelung)
    (betrifftBeweislastStattNurOffenlegung : Bool) : Bool :=
  match l with
  | .deVerengtAufBeweislastregelung => betrifftBeweislastStattNurOffenlegung
  | .enFrAllgemeineKlaegerguenstigeVerfahrensUndOffenlegungsregeln => true

/-- Mindestdauer der Verjährungsfrist nach Art. 21 Abs. 1 Satz 4: **3 Jahre**. -/
def minVerjaehrungsfristJahreArt21 : Nat := 3

/-- Prüfung einer nationalen Fristregelung am Maßstab von Art. 21 Abs. 1–3. -/
structure FristRegelungArt21 where
  /-- Handelt es sich um eine Vorschrift über das **Erlöschen von Ansprüchen** (Ausschluss- oder
      Verfallfrist, FR „délais de forclusion“, EN „rules on the expiry of claims“)?
      Nach `Art. 21 Abs. 3` ist Art. 21 auf solche Vorschriften ausdrücklich **nicht anwendbar**! -/
  istAusschlussOderVerfallfristArt21Abs3 : Bool
  /-- Dauer der Verjährungsfrist in vollen Jahren (muss `≥ 3` sein, Kante `2` vs. `3`). -/
  verjaehrungsfristJahre : Nat
  /-- Beginnt die Frist erst ab Kenntnis oder zumutbarer Kenntnis des Verstoßes (Abs. 1 Satz 2)? -/
  keinBeginnVorKenntnisOderZumutbarerKenntnis : Bool
  /-- Tritt Hemmung oder Unterbrechung ein, sobald der Kläger den Arbeitgeber über eine
      Beschwerde informiert oder gerichtliche Schritte einleitet (Abs. 2)? -/
  hemmungOderUnterbrechungBeiBeschwerdeOderKlage : Bool
deriving DecidableEq, Repr

/-- Art. 21 Abs. 1–3: Verstößt die nationale Fristregelung gegen Art. 21?
    * Für Ausschluss- und Verfallfristen (`istAusschlussOderVerfallfristArt21Abs3 = true`) greift die
      Totalausnahme des `Art. 21 Abs. 3` — Art. 21 prüft sie nicht (`.offen` in Bezug auf
      ungeschriebene EuGH-Effektivitätsschranken wie *Preston* / *Bulicke*, jedoch kein Verstoß
      gegen Art. 21 selbst!).
    * Für Verjährungsfristen (`false`) gelten zwingend `≥ 3 Jahre`, subjektiver Fristbeginn und
      Hemmung/Unterbrechung. -/
def verjaehrungsRegelungKonformArt21 (f : FristRegelungArt21) : Ergebnis :=
  if f.istAusschlussOderVerfallfristArt21Abs3 then
    .offen
  else
    vonBool (f.verjaehrungsfristJahre ≥ minVerjaehrungsfristJahreArt21 &&
             f.keinBeginnVorKenntnisOderZumutbarerKenntnis &&
             f.hemmungOderUnterbrechungBeiBeschwerdeOderKlage)

/-! ## 5. Verfahrenskosten, Sanktionen, Öffentliche Aufträge & Viktimisierung (Art. 22–26) -/

/-- Art. 22: Besteht die richterliche Befugnis zur Kostenbefreiung einer unterlegenen klagenden
    Partei bei berechtigten Klagegründen? -/
def kostenbefreiungZulaessigArt22
    (beklagteObsiegt : Bool)
    (berechtigteGruendeFuerKlage : Option Bool)
    (kostenbefreiungAngemessen : Option Bool) : Ergebnis :=
  if !beklagteObsiegt then .nein
  else undErgebnis (vonOption berechtigteGruendeFuerKlage) (vonOption kostenbefreiungAngemessen)

/-- Art. 23 Abs. 1–5: Genügt das nationale Sanktionsregime den unionsrechtlichen Vorgaben? -/
structure SanktionsRegimeArt23 where
  wirksamVerhaeltnismaessigAbschreckend : Option Bool
  umfasstGeldbussenAbs2 : Bool
  beruecksichtigtErschwerendeUndMilderndeUmstaendeAbs3 : Bool
  spezifischeSanktionenBeiWiederholungAbs4 : Bool
  inPraxisWirksamAngewendetAbs5 : Option Bool
deriving DecidableEq, Repr

/-- Art. 23 Abs. 1–5: Gesamtprüfung des Sanktionsregimes. -/
def sanktionsRegimeKonformArt23 (s : SanktionsRegimeArt23) : Ergebnis :=
  if !s.umfasstGeldbussenAbs2 ||
     !s.beruecksichtigtErschwerendeUndMilderndeUmstaendeAbs3 ||
     !s.spezifischeSanktionenBeiWiederholungAbs4 then
    .nein
  else
    undErgebnis (vonOption s.wirksamVerhaeltnismaessigAbschreckend)
      (vonOption s.inPraxisWirksamAngewendetAbs5)

/-- Schwelle für den fakultativen oder verpflichtenden Vergabeausschluss nach Art. 24 Abs. 2:
    **mehr als 5 %** (`> 500 bp`, also erst ab `501 bp`!) — im direkten Gegensatz zu
    **mindestens 5 %** (`≥ 500 bp`) in `Art. 10 Abs. 1 Buchst. a`! -/
def schwelleVergabeAusschlussBpArt24Abs2 : Nat := 500

/-- Art. 24 Abs. 2: Liegt ein Vergabeausschlussgrund wegen Entgeltgefälles (`> 5 %`) oder wegen
    Nichteinhaltung von Entgelttransparenzpflichten vor? -/
def vergabeAusschlussGrundArt24Abs2
    (transparenzPflichtVerletzt : Bool)
    (kategorieGefaelleAbsBp : Nat)
    (durchObjektiveKriterienBegruendet : Option Bool) : Ergebnis :=
  if transparenzPflichtVerletzt then
    .ja
  else if kategorieGefaelleAbsBp > schwelleVergabeAusschlussBpArt24Abs2 then
    vonOptionNicht durchObjektiveKriterienBegruendet
  else
    .nein

/-- Art. 25 Abs. 1–2: Ist eine Maßnahme des Arbeitgebers als unzulässige Viktimisierung
    (Maßregelung) verboten? -/
def viktimisierungVerbotenArt25
    (betroffenerIstArbeitnehmerOderVertreter : Bool)
    (unguenstigereBehandlungOderEntlassung : Bool)
    (reaktionAufRechtsausuebungUnterstuetzungBeschwerdeOderVerfahren : Option Bool) : Ergebnis :=
  if !betroffenerIstArbeitnehmerOderVertreter || !unguenstigereBehandlungOderEntlassung then
    .nein
  else
    vonOption reaktionAufRechtsausuebungUnterstuetzungBeschwerdeOderVerfahren

/-! ## 6. Fünf Live-Cross-Act-Brücken (echte Modul-Aufrufe) -/

/-! ### Live-Brücke 1: DSGVO (`EuLawLean.DSGVO`) × Art. 12 RL (EU) 2023/970 -/

/-- Ergebnis der kombinierten Datenschutz- und Auskunftsprüfung zwischen Art. 12 RL (EU) 2023/970
    und der DSGVO (`VO (EU) 2016/679`). -/
structure DsgvoArt12BrueckenErgebnis where
  dsgvoAnwendbar : Ergebnis
  rechtsgrundlage : DSGVO.Rechtsgrundlage
  eigenDatenArt15Umfang : DSGVO.Auskunftsumfang
  drittDatenUngeschwaerztArt15Abs4 : Ergebnis
  art12OffenlegungAnEmpfaenger : Ergebnis
deriving DecidableEq, Repr

/-- **Live-Brücke 1 (`EuLawLean.DSGVO`):** Koppelt `Art. 12 RL (EU) 2023/970` mit
    `DSGVO.dsgvoAnwendbar`, `DSGVO.Rechtsgrundlage.rechtlicheVerpflichtungArt6Abs1c`,
    `DSGVO.art15Auskunftsumfang` und `DSGVO.art15KopieUngeschwaerztAnspruch`.
    * Bei Kleingruppen (`reIdentifizierungKollege = .ja`) versagen sowohl die ungeschwärzte
      DSGVO-Kopie von Drittdaten (`Art. 15 Abs. 4 DSGVO` → `.nein`) als auch die direkte
      Offenlegung nach `Art. 12 Abs. 3` (`empfaenger = .arbeitnehmerDirekt` → `.nein`), während
      die Auskunft über das eigene Entgelt (`Art. 15 Abs. 1 DSGVO`), die indirekte Beratung über
      Vertreter oder Gleichbehandlungsstelle (`Art. 12 Abs. 3 Satz 2`) und der uneingeschränkte
      Zugang der Überwachungsstelle (`Art. 12 Abs. 3 Satz 3`) unberührt bleiben! -/
def dsgvoArt12Bruecke
    (datum : DatumZahl)
    (reIdentifizierungKollege : Option Bool)
    (mitgliedstaatNutztSchrankeArt12Abs3 : Bool)
    (empfaenger : EmpfaengerArt12) : DsgvoArt12BrueckenErgebnis :=
  let sachlich : DSGVO.SachlicherBereich :=
    { personenbezogen := .ja
      verarbeitungsart := .automatisiert
      haushaltsausnahme := some false
      sonstigeAusnahmeArt2 := false }
  let raeumlich : DSGVO.RaeumlicherBereich :=
    { niederlassungInUnion := .ja }
  let dsgvoGilt := DSGVO.dsgvoAnwendbar datum sachlich raeumlich
  let drittKopie :=
    DSGVO.art15KopieUngeschwaerztAnspruch true (vonOption reIdentifizierungKollege)
  let art12Ergebnis :=
    offenlegungZulaessigArt12
      { personenbezogeneDatenBetroffen := true
        dsgvoKonform := dsgvoGilt
        nurFuerGrundsatzGleichenEntgeltsArt12Abs2 := true
        fuehrtZuIdentifizierbarkeitArt12Abs3 := reIdentifizierungKollege
        mitgliedstaatNutztSchrankeArt12Abs3 := mitgliedstaatNutztSchrankeArt12Abs3
        empfaenger := empfaenger }
  { dsgvoAnwendbar := dsgvoGilt
    rechtsgrundlage := .rechtlicheVerpflichtungArt6Abs1c
    eigenDatenArt15Umfang := DSGVO.art15Auskunftsumfang true
    drittDatenUngeschwaerztArt15Abs4 := drittKopie
    art12OffenlegungAnEmpfaenger := art12Ergebnis }

/-! ### Live-Brücke 2: Geschäftsgeheimnis-RL (`EuLawLean.Geschaeftsgeheimnisse`) × Art. 7 Abs. 5 & Art. 20 Abs. 2 -/

/-- Ergebnis der Live-Brücke zur Geschäftsgeheimnis-RL (`RL (EU) 2016/943`):
    (1) Gehaltsverschwiegenheitsklauseln sind nach Art. 7 Abs. 5 verboten und können nicht über
    Geschäftsgeheimnisansprüche durchgesetzt werden (`Art. 3 Abs. 2` und `Art. 5 Buchst. c–d` RL
    2016/943); (2) bei gerichtlicher Offenlegung vertraulicher Arbeitgeber-Entgeltdaten nach
    `Art. 20 Abs. 2` gelten die Mindestgarantien des gerichtlichen Vertraulichkeitsclubs (`Art. 9`
    RL 2016/943). -/
structure GeschaeftsgeheimnisBrueckenErgebnis where
  verschwiegenheitsklauselZulaessigArt7Abs5 : Bool
  offenlegungRechtmaessigRL2016_943Art3Abs2 : Ergebnis
  antragAbzulehnenRL2016_943Art5 : Ergebnis
  geheimnisSchutzanspruchArbeitgeber : Ergebnis
  vertraulichkeitsClubKonformArt9 : Ergebnis
deriving DecidableEq, Repr

/-- **Live-Brücke 2 (`EuLawLean.Geschaeftsgeheimnisse`):** Koppelt `Art. 7 Abs. 5` und
    `Art. 20 Abs. 2 RL (EU) 2023/970` live mit `Geschaeftsgeheimnisse.handlungRechtmaessigArt3Abs2`,
    `Geschaeftsgeheimnisse.antragMussAbgelehntWerdenArt5`,
    `Geschaeftsgeheimnisse.schutzanspruchDemGrundeNach` und
    `Geschaeftsgeheimnisse.vertraulichkeitsClubKonformArt9`. -/
def geschaeftsgeheimnisseBruecke
    (offenlegungAnArbeitnehmervertreter : Bool)
    (natuerlichePersonenKlaeger natuerlichePersonenBeklagter : Nat) :
    GeschaeftsgeheimnisBrueckenErgebnis :=
  let klauselZulaessig := verwendungsbeschraenkungZulaessigArt7Abs5Und6 .eigenesEntgelt true
  let rechtmaessigArt3Abs2 := Geschaeftsgeheimnisse.handlungRechtmaessigArt3Abs2 (some true)
  let ausnahmeArt5 : Geschaeftsgeheimnisse.AusnahmePruefungArt5 :=
    { meinungsUndMedienfreiheit := some false
      whistleblowingFehlverhaltenOderIllegal := some false
      whistleblowingAbsichtOeffentlichesInteresse := some false
      arbeitnehmerAnVertreterRechtmaessig := some offenlegungAnArbeitnehmervertreter
      arbeitnehmerOffenlegungErforderlich := some offenlegungAnArbeitnehmervertreter
      anerkanntesLegitimesInteresse := some true }
  let ablehnungArt5 := Geschaeftsgeheimnisse.antragMussAbgelehntWerdenArt5 ausnahmeArt5
  let geheimnisLage : Geschaeftsgeheimnisse.GeschaeftsgeheimnisKriterien :=
    { geheim := some true
      kommerziellerWertWeilGeheim := some true
      angemesseneGeheimhaltungsmassnahmen := some true
      rechtmaessigeKontrolle := some true
      nurBelanglosOderNormaleBerufserfahrung := some false }
  let anspruch :=
    Geschaeftsgeheimnisse.schutzanspruchDemGrundeNach geheimnisLage .nein ausnahmeArt5
  let club :=
    Geschaeftsgeheimnisse.vertraulichkeitsClubKonformArt9
      { begruendeterAntragOderAmtswegen := true
        natuerlichePersonenKlaeger := natuerlichePersonenKlaeger
        natuerlichePersonenBeklagter := natuerlichePersonenBeklagter
        vertreterZugang := .vertreterBestelltMitZugang
        nichtGroesserAlsErforderlich := some true
        verhaeltnismaessigArt9Abs3 := some true }
  { verschwiegenheitsklauselZulaessigArt7Abs5 := klauselZulaessig
    offenlegungRechtmaessigRL2016_943Art3Abs2 := rechtmaessigArt3Abs2
    antragAbzulehnenRL2016_943Art5 := ablehnungArt5
    geheimnisSchutzanspruchArbeitgeber := anspruch
    vertraulichkeitsClubKonformArt9 := club }

/-! ### Live-Brücke 3: Hinweisgeber-RL (`EuLawLean.Hinweisgeber`) × Art. 24 & Art. 25 -/

/-- Vergleich des Repressalienschutzes zwischen `Art. 25 RL (EU) 2023/970` und der
    Hinweisgeber-RL (`RL (EU) 2019/1937`) bei reiner Entgeltdiskriminierung vs. Verstoß im
    öffentlichen Auftragswesen (`Art. 24`). -/
structure HinweisgeberBrueckenErgebnis where
  art25ViktimisierungVerboten : Ergebnis
  hinweisgeberSachlichErfasstArt2 : Ergebnis
  hinweisgeberBeweislastArt21Abs5 : Ergebnis
deriving DecidableEq, Repr

/-- **Live-Brücke 3 (`EuLawLean.Hinweisgeber`):** Koppelt `Art. 25` und `Art. 24 RL (EU) 2023/970`
    live mit `Hinweisgeber.sachlichErfasstArt2` und `Hinweisgeber.repressalieNachBeweislastArt21Abs5`.
    * **Reine Entgeltdiskriminierung (`imOeffentlichenAuftragswesen = false`):** Fällt **nicht** in
      den unionsrechtlichen Kernkatalog des `Art. 2 Abs. 1 RL (EU) 2019/1937` (ohne nationale
      Ausdehnung nach `Art. 2 Abs. 2` → `.offen` bzw. `.nein`). Damit greifen weder die
      Meldekanalpflicht noch die gesetzliche Repressalienvermutung des `Art. 21 Abs. 5`!
    * **Verstoß im öffentlichen Auftragswesen (`imOeffentlichenAuftragswesen = true`, Art. 24):**
      Fällt über `SachbereichAnhangTeilI.oeffentlichesAuftragswesen` (Art. 2 Abs. 1 Buchst. a
      Ziff. i RL 2019/1937) unmittelbar in den Unionskernkatalog (`.ja`) und eröffnet die
      Beweislastumkehr nach `Art. 21 Abs. 5 RL (EU) 2019/1937`! -/
def hinweisgeberBruecke
    (imOeffentlichenAuftragswesen : Bool)
    (nationaleAusdehnungHinweisgeber : Option Bool)
    (reaktionAufBeschwerdeBelegt : Option Bool) : HinweisgeberBrueckenErgebnis :=
  let art25 := viktimisierungVerbotenArt25 true true reaktionAufBeschwerdeBelegt
  let sachbereich : Hinweisgeber.SachbereichArt2 :=
    if imOeffentlichenAuftragswesen then
      .anhangRechtsakt .oeffentlichesAuftragswesen
    else
      .nichtInArt2Abs1
  let wbSachlich := Hinweisgeber.sachlichErfasstArt2 sachbereich nationaleAusdehnungHinweisgeber
  let wbBeweislast :=
    if wbSachlich == .ja then
      Hinweisgeber.repressalieNachBeweislastArt21Abs5 .enFrWortlautDarlegenNachweisen
        { meldungUndBenachteiligungNachgewiesen := true
          kausalitaetGeltendGemacht := true
          gegenbeweisGerechtfertigteGruende := some false }
    else
      .nein
  { art25ViktimisierungVerboten := art25
    hinweisgeberSachlichErfasstArt2 := wbSachlich
    hinweisgeberBeweislastArt21Abs5 := wbBeweislast }

/-! ### Live-Brücke 4: AI Act (`EuLawLean.AIAct`) × Art. 4 Abs. 4 RL (EU) 2023/970 -/

/-- Vergleichender Regulierungsstatus für KI-gestützte Arbeitsbewertungs-, Einstufungs- oder
    Einstellungssysteme im Beschäftigungsbereich (RL (EU) 2023/970 Art. 4 Abs. 4 vs. AI Act
    Anhang III Nr. 4 i. d. F. VO (EU) 2026/1744). -/
structure AiActBeschaeftigungsKiErgebnis where
  entgelttransparenzUmsetzungAktiv : Bool
  entgeltstrukturKonformArt4Abs4 : Ergebnis
  aiActAnhangIIIAnwendbar : Bool
  aiActHochrisikoPflichtig : Ergebnis
deriving DecidableEq, Repr

/-- **Live-Brücke 4 (`EuLawLean.AIAct`):** Koppelt `Art. 4 Abs. 4` und `Art. 34 RL (EU) 2023/970`
    live mit `AIAct.bereichAnwendbar` und `AIAct.hochrisikoAnhangIIISchiene` für
    `AIAct.AnhangIIIBereich.beschaeftigungUndPersonal` (Anhang III Nr. 4, Stichtag `2. 12. 2027`
    nach `VO (EU) 2026/1744`).
    * **543-Tage-Übergangslücke (`20260607` bis `20271201`):** Ab dem `7. Juni 2026` müssen
      Arbeitgeber bereits geschlechtsneutrale, diskriminierungsfreie Arbeitsbewertungs- und
      Einstufungssysteme nach `Art. 4 Abs. 4` betreiben, während die Hochrisiko-KI-Pflichten des
      AI Act für Beschäftigungs-KI (`Anhang III Nr. 4`) erst ab dem **`2. Dezember 2027`** greifen! -/
def aiActBeschaeftigungsKiBruecke
    (datum : DatumZahl)
    (strukturLage : EntgeltstrukturLageArt4Abs4)
    (kiSystemNutztProfiling : Bool) : AiActBeschaeftigungsKiErgebnis :=
  let kiFall : AIAct.AnhangIIIHochrisikoFall :=
    { bereich := .beschaeftigungUndPersonal
      anwendungsfallErfuellt := true
      profilingNatuerlicherPersonen := kiSystemNutztProfiling
      ausnahmeBedingung := .keine }
  { entgelttransparenzUmsetzungAktiv := umsetzungspflichtAktivArt34 datum
    entgeltstrukturKonformArt4Abs4 :=
      entgeltstrukturKonformArt4Abs4 .enFrAlleNichtTechnischenSoftSkills strukturLage
    aiActAnhangIIIAnwendbar := AIAct.bereichAnwendbar datum .hochrisikoAnhangIII
    aiActHochrisikoPflichtig := AIAct.hochrisikoAnhangIIISchiene .kumulativ datum kiFall }

/-! ### Live-Brücke 5: Verbandsklagen-RL (`EuLawLean.Verbandsklagen`) × Art. 15 RL (EU) 2023/970 -/

/-- Vergleichender Kollektivrechtsschutz-Status zwischen `Art. 15 RL (EU) 2023/970` und der
    Verbandsklagen-RL (`RL (EU) 2020/1828`, Anhang I). -/
structure VerbandsklagenBrueckenErgebnis where
  art15VerbandsBeteiligung : Ergebnis
  verbandsklagenRegimeArt22 : Verbandsklagen.AnwendbaresVerbandsklagenRegime
  verbandsklagenAnwendungsbereichArt2 : Ergebnis
deriving DecidableEq, Repr

/-- **Live-Brücke 5 (`EuLawLean.Verbandsklagen`):** Koppelt `Art. 15 RL (EU) 2023/970` live mit
    `Verbandsklagen.bestimmeRegimeArt22` und `Verbandsklagen.anwendungsbereichEroeffnetArt2`.
    * Die Entgelttransparenz-RL (EU) 2023/970 betrifft Arbeits- und Beschäftigungsrecht (Art. 157
      AEUV) und ist **nicht** im Verbraucher-Anhang I der Verbandsklagen-RL (EU) 2020/1828
      gelistet (`normInAnhangI = false` → `anwendungsbereichEroeffnetArt2 = .nein`).
    * Kollektive Entgeltgleichheitsklagen richten sich unionsrechtlich daher ausschließlich nach
      `Art. 15 RL (EU) 2023/970` (einschließlich des Zustimmungserfordernisses für Handeln im Namen
      eines Arbeitnehmers nach `Art. 15 Satz 2`). -/
def verbandsklagenBruecke
    (klageDatum : DatumZahl)
    (verbandsLage : VerbandsBeteiligungLageArt15)
    (nationaleAusdehnungErwG18 : Bool) : VerbandsklagenBrueckenErgebnis :=
  let vklLage : Verbandsklagen.AnwendungsbereichLageArt2 :=
    { verstossDurchUnternehmer := some true
      normInAnhangI := false
      kollektivinteressenVerbraucherBetroffenOderBedroht := some false
      zeitstatus := .fortdauernd
      nationaleAusdehnungErwG18 := nationaleAusdehnungErwG18 }
  { art15VerbandsBeteiligung :=
      verbandsHandelnZulaessigArt15 .frEnEigenstaendigesEinleitungsrecht verbandsLage
    verbandsklagenRegimeArt22 := Verbandsklagen.bestimmeRegimeArt22 klageDatum
    verbandsklagenAnwendungsbereichArt2 := Verbandsklagen.anwendungsbereichEroeffnetArt2 vklLage }

/-! ## Beweise, beidseitige Grenzsätze, Sprachdivergenzen und Live-Brücken-Theoreme -/

/-- Art. 15: Ohne Zustimmung des Arbeitnehmers ist das Handeln im Namen unzulässig (`.nein`);
    bei eigenständiger Verfahrenseinleitung ohne konkretes Mandat divergieren DE- und FR/EN-Lesart. -/
theorem art15_zustimmung_und_sprachdivergenz :
    let mitZustimmung : VerbandsBeteiligungLageArt15 :=
      { berechtigtesInteresseNachNationalemRecht := some true
        handelnImNamenOderZurUnterstuetzung := true
        zustimmungDesArbeitnehmersVorhanden := true
        eigenstaendigeVerfahrenseinleitung := true }
    let ohneZustimmung : VerbandsBeteiligungLageArt15 :=
      { mitZustimmung with zustimmungDesArbeitnehmersVorhanden := false }
    let eigenstaendig : VerbandsBeteiligungLageArt15 :=
      { berechtigtesInteresseNachNationalemRecht := some true
        handelnImNamenOderZurUnterstuetzung := false
        zustimmungDesArbeitnehmersVorhanden := false
        eigenstaendigeVerfahrenseinleitung := true }
    verbandsHandelnZulaessigArt15 .deNurBeteiligungOhneEigenesInitiativrecht mitZustimmung = .ja ∧
    verbandsHandelnZulaessigArt15 .frEnEigenstaendigesEinleitungsrecht ohneZustimmung = .nein ∧
    verbandsHandelnZulaessigArt15 .deNurBeteiligungOhneEigenesInitiativrecht eigenstaendig = .offen ∧
    verbandsHandelnZulaessigArt15 .frEnEigenstaendigesEinleitungsrecht eigenstaendig = .ja := by
  decide

/-- Art. 16 Abs. 3–4: Eine vorab festgelegte Obergrenze macht die Schadensersatzregelung stets
    richtlinienwidrig (`.nein`), selbst wenn alle Schadensposten dem Grunde nach erfasst sind. -/
theorem art16_4_obergrenzenverbot :
    let vollstaendig : SchadensersatzRegelungArt16 :=
      { umfasstVollstaendigeEntgeltnachzahlungUndSachleistungen := true
        umfasstEntgangeneChancen := true
        umfasstImmateriellenSchaden := true
        umfasstIntersektionelleUndSonstigeFaktoren := true
        umfasstVerzugszinsen := true
        hatVorabFestgelegteObergrenze := false
        wirksamAbschreckendUndAngemessen := some true }
    let gedeckelt : SchadensersatzRegelungArt16 :=
      { vollstaendig with hatVorabFestgelegteObergrenze := true }
    schadensersatzRegelungKonformArt16 vollstaendig = .ja ∧
    schadensersatzRegelungKonformArt16 gedeckelt = .nein := by
  decide

/-- Art. 18 Abs. 1–5:
    * Automatische Beweislastumkehr nach `Abs. 2` bei Art.-7-Verstoß (`.ja`), gesperrt nur bei
      Arbeitgebernachweis „offensichtlich unbeabsichtigt und geringfügig“ (`.nein`) bzw. `.offen`;
    * Asymmetrie `Art. 18 Abs. 4`: Im Amtsermittlungsverfahren entfällt nur `Abs. 1`, NICHT `Abs. 2`;
    * Kataloglücke: Verstöße allein gegen `Art. 4` oder `Art. 8` lösen `Abs. 2` nicht aus;
    * Konjunktions-Lesart (`und` vs. `oder`): Bei isoliertem Art.-7-Verstoß divergieren beide Lesarten;
    * Strafverfahren (`Abs. 5`): ohne nationale Erweiterung stets `.nein`. -/
theorem art18_beweislast_automatik_amtsermittlung_und_katalogluecke :
    let art7Verstoss : TransparenzVerstoesseArt18Abs2 := { verstossArt7 := true }
    let nurArt8Verstoss : TransparenzVerstoesseArt18Abs2 := { verstossArt8OhneArt5Bis10 := true }
    let basisAbs2 : BeweislastLageArt18 :=
      { verfahrensart := .zivilOderArbeitsgericht
        mitgliedstaatSchliesstAbs1BeiAmtsermittlungAus := true
        nationalesRechtErstrecktAufStrafverfahren := false
        tatsachenFuerVermutungGlaubhaftGemachtArt18Abs1 := some false
        transparenzVerstoesse := art7Verstoss
        arbeitgeberWeistUnbeabsichtigtUndGeringfuegigNach := some false }
    let gegenausnahme : BeweislastLageArt18 :=
      { basisAbs2 with arbeitgeberWeistUnbeabsichtigtUndGeringfuegigNach := some true }
    let gegenausnahmeOffen : BeweislastLageArt18 :=
      { basisAbs2 with arbeitgeberWeistUnbeabsichtigtUndGeringfuegigNach := none }
    let amtsermittlungAbs2 : BeweislastLageArt18 :=
      { basisAbs2 with verfahrensart := .amtsermittlungsVerfahrenArt18Abs4 }
    let amtsermittlungNurAbs1 : BeweislastLageArt18 :=
      { verfahrensart := .amtsermittlungsVerfahrenArt18Abs4
        mitgliedstaatSchliesstAbs1BeiAmtsermittlungAus := true
        nationalesRechtErstrecktAufStrafverfahren := false
        tatsachenFuerVermutungGlaubhaftGemachtArt18Abs1 := some true
        transparenzVerstoesse := {}
        arbeitgeberWeistUnbeabsichtigtUndGeringfuegigNach := some false }
    let art8Fall : BeweislastLageArt18 :=
      { basisAbs2 with transparenzVerstoesse := nurArt8Verstoss }
    let strafFall : BeweislastLageArt18 :=
      { basisAbs2 with verfahrensart := .strafverfahrenArt18Abs5 }
    beweislastVerlagertArt18 .teleologischEinzelverstossErwG52 basisAbs2 = .ja ∧
    beweislastVerlagertArt18 .woertlichKumulativAlleFuenf basisAbs2 = .nein ∧
    beweislastVerlagertArt18 .teleologischEinzelverstossErwG52 gegenausnahme = .nein ∧
    beweislastVerlagertArt18 .teleologischEinzelverstossErwG52 gegenausnahmeOffen = .offen ∧
    beweislastVerlagertArt18 .teleologischEinzelverstossErwG52 amtsermittlungAbs2 = .ja ∧
    beweislastVerlagertArt18 .teleologischEinzelverstossErwG52 amtsermittlungNurAbs1 = .nein ∧
    beweislastVerlagertArt18 .teleologischEinzelverstossErwG52 art8Fall = .nein ∧
    beweislastVerlagertArt18 .teleologischEinzelverstossErwG52 strafFall = .nein := by
  decide

/-- Art. 19 Abs. 1–3: DE-Sprachdivergenz bei der einheitlichen Quelle („alle relevanten Elemente“
    vs. EN/FR „the elements of pay relevant“) sowie Zulässigkeit der hypothetischen Vergleichsperson
    nach Abs. 3 bei fehlender realer Vergleichsperson. -/
theorem art19_einheitliche_quelle_sprachdivergenz_und_hypothetische_vergleichsperson :
    let konzernTarifOhneLokalbonus : VergleichsLageArt19 :=
      { derselbeArbeitgeber := false
        einheitlicheQuelleStreitElemente := true
        einheitlicheQuelleAlleElemente := false
        echteVergleichspersonErmittelbar := true
        hypothetischeVergleichspersonOderStatistik := false }
    let hypothetisch : VergleichsLageArt19 :=
      { derselbeArbeitgeber := true
        einheitlicheQuelleStreitElemente := false
        einheitlicheQuelleAlleElemente := false
        echteVergleichspersonErmittelbar := false
        hypothetischeVergleichspersonOderStatistik := true }
    vergleichsgrundlageZulaessigArt19 .deAlleRelevantenElemente konzernTarifOhneLokalbonus = false ∧
    vergleichsgrundlageZulaessigArt19 .enFrStreitgegenstaendlicheElemente konzernTarifOhneLokalbonus = true ∧
    vergleichsgrundlageZulaessigArt19 .deAlleRelevantenElemente hypothetisch = true := by
  decide

/-- Art. 20 Abs. 3 (DE vs. EN/FR Sprachdivergenz): Eine klägergünstigere nationale Offenlegungsregel
    (keine Beweislastregel) ist nach EN/FR ausdrücklich von Art. 20 Abs. 3 gedeckt (`true`), nach
    dem verengten DE-Wortlaut („Beweislastregelung“) hingegen nicht (`false`). -/
theorem art20_3_beweislastregelung_de_vs_en_fr_divergenz :
    guenstigereOffenlegungsregelUnberuehrtArt20Abs3 .deVerengtAufBeweislastregelung false = false ∧
    guenstigereOffenlegungsregelUnberuehrtArt20Abs3
      .enFrAllgemeineKlaegerguenstigeVerfahrensUndOffenlegungsregeln false = true ∧
    guenstigereOffenlegungsregelUnberuehrtArt20Abs3 .deVerengtAufBeweislastregelung true = true := by
  decide

/-- Beidseitige Verjährungsgrenze nach Art. 21 Abs. 1 (`2` vs. `3` Jahre) sowie Totalausnahme des
    Art. 21 Abs. 3 für Ausschluss- und Verfallfristen (*délais de forclusion*). -/
theorem art21_verjaehrung_2_vs_3_jahre_und_abs3_ausschlussfristen_luecke :
    let frist2Jahre : FristRegelungArt21 :=
      { istAusschlussOderVerfallfristArt21Abs3 := false
        verjaehrungsfristJahre := 2
        keinBeginnVorKenntnisOderZumutbarerKenntnis := true
        hemmungOderUnterbrechungBeiBeschwerdeOderKlage := true }
    let frist3Jahre : FristRegelungArt21 := { frist2Jahre with verjaehrungsfristJahre := 3 }
    let ausschlussfrist3Monate : FristRegelungArt21 :=
      { istAusschlussOderVerfallfristArt21Abs3 := true
        verjaehrungsfristJahre := 0
        keinBeginnVorKenntnisOderZumutbarerKenntnis := false
        hemmungOderUnterbrechungBeiBeschwerdeOderKlage := false }
    verjaehrungsRegelungKonformArt21 frist2Jahre = .nein ∧
    verjaehrungsRegelungKonformArt21 frist3Jahre = .ja ∧
    verjaehrungsRegelungKonformArt21 ausschlussfrist3Monate = .offen := by
  decide

/-- Exakte 5,00-%-Kanten-Asymmetrie zwischen `Art. 10 Abs. 1 Buchst. a` (`≥ 500 bp`) und
    `Art. 24 Abs. 2` (`> 500 bp`, also erst ab `501 bp`): Bei exakt `500 bp` (`5,00 %`)
    ungerechtfertigtem Entgeltgefälle wird die gemeinsame Entgeltbewertung nach Art. 10 ausgelöst
    (`.ja`), der entgeltgefällebezogene Vergabeausschluss nach Art. 24 Abs. 2 hingegen noch **nicht**
    (`.nein`) — erst ab `501 bp` (`5,01 %`) greifen beide (`.ja`). -/
theorem art10_vs_art24_fuenf_prozent_kanten_asymmetrie :
    let lage500 : GemeinsameBewertungLageArt10Abs1 :=
      { arbeitnehmerzahl := 250
        datum := 20270607
        nationaleBerichtspflichtUnter100 := false
        freiwilligerBerichtUnter100 := false
        maxKategorieGefaelleAbsBp := 500
        durchObjektiveKriterienGerechtfertigt := some false
        unterschiedKorrigiert := false
        korrekturMonateSeitBericht := 0 }
    let lage501 : GemeinsameBewertungLageArt10Abs1 :=
      { lage500 with maxKategorieGefaelleAbsBp := 501 }
    gemeinsameBewertungAusgeloestArt10Abs1 .freiwilligNiePflichtNationalOffen lage500 = .ja ∧
    vergabeAusschlussGrundArt24Abs2 false 500 (some false) = .nein ∧
    gemeinsameBewertungAusgeloestArt10Abs1 .freiwilligNiePflichtNationalOffen lage501 = .ja ∧
    vergabeAusschlussGrundArt24Abs2 false 501 (some false) = .ja := by
  decide

/-- **Live-Brücken-Theorem 1 (`EuLawLean.DSGVO`):** Bei drohender Re-Identifizierung in einer
    Kleingruppe sperren sowohl `DSGVO Art. 15 Abs. 4` (Drittdaten) als auch `Art. 12 Abs. 3`
    (direkte Offenlegung an den Arbeitnehmer) die Herausgabe (`.nein`), während die eigene
    DSGVO-Auskunft (`.datenUndInformationen`), die indirekte Beratung durch Arbeitnehmervertreter
    und der uneingeschränkte Zugang der Überwachungsstelle (`Art. 29`) wirksam bleiben (`.ja`). -/
theorem bruecke_dsgvo_art12_kleingruppe_und_art29 :
    let direkt := dsgvoArt12Bruecke 20260607 (some true) true .arbeitnehmerDirekt
    let vertreter := dsgvoArt12Bruecke 20260607 (some true) true .arbeitnehmervertreter
    let ueberwachung := dsgvoArt12Bruecke 20260607 (some true) true .ueberwachungsstelleArt29
    direkt.dsgvoAnwendbar = .ja ∧
    direkt.rechtsgrundlage = .rechtlicheVerpflichtungArt6Abs1c ∧
    direkt.eigenDatenArt15Umfang = .datenUndInformationen ∧
    direkt.drittDatenUngeschwaerztArt15Abs4 = .nein ∧
    direkt.art12OffenlegungAnEmpfaenger = .nein ∧
    vertreter.art12OffenlegungAnEmpfaenger = .ja ∧
    ueberwachung.art12OffenlegungAnEmpfaenger = .ja := by
  decide

/-- **Live-Brücken-Theorem 2 (`EuLawLean.Geschaeftsgeheimnisse`):** Gehaltsverschwiegenheitsklauseln
    sind nach `Art. 7 Abs. 5` verboten (`false`) und über `RL (EU) 2016/943 Art. 3 Abs. 2` und
    `Art. 5` nicht durchsetzbar (`geheimnisSchutzanspruchArbeitgeber = .nein`); der gerichtliche
    Vertraulichkeitsclub (`Art. 20 Abs. 2` × `RL 2016/943 Art. 9`) verlangt mindestens eine
    natürliche Person je Partei (`0` → `.nein`, `1` → `.ja`). -/
theorem bruecke_geschaeftsgeheimnisse_art7_und_art20 :
    let clubKonform := geschaeftsgeheimnisseBruecke true 1 1
    let clubOhneKlaeger := geschaeftsgeheimnisseBruecke true 0 1
    clubKonform.verschwiegenheitsklauselZulaessigArt7Abs5 = false ∧
    clubKonform.offenlegungRechtmaessigRL2016_943Art3Abs2 = .ja ∧
    clubKonform.antragAbzulehnenRL2016_943Art5 = .ja ∧
    clubKonform.geheimnisSchutzanspruchArbeitgeber = .nein ∧
    clubKonform.vertraulichkeitsClubKonformArt9 = .ja ∧
    clubOhneKlaeger.vertraulichkeitsClubKonformArt9 = .nein := by
  decide

/-- **Live-Brücken-Theorem 3 (`EuLawLean.Hinweisgeber`):** Reine Entgeltdiskriminierung fällt ohne
    nationale Ausdehnung **nicht** in den Kernkatalog der Hinweisgeber-RL (`Art. 2 Abs. 1`,
    `.offen` / keine `Art. 21 Abs. 5`-Vermutung), während ein Verstoß im öffentlichen
    Auftragswesen (`Art. 24 RL 2023/970`) über Anhang Teil I.A unmittelbar erfasst ist (`.ja`)
    und die Repressalienvermutung des `Art. 21 Abs. 5 RL (EU) 2019/1937` auslöst (`.ja`). -/
theorem bruecke_hinweisgeber_art25_vs_art24_vergabe :
    let privatOhneErweiterung := hinweisgeberBruecke false none (some true)
    let privatAusdruecklichNichtErweitert := hinweisgeberBruecke false (some false) (some true)
    let oeffentlicheVergabe := hinweisgeberBruecke true none (some true)
    privatOhneErweiterung.art25ViktimisierungVerboten = .ja ∧
    privatOhneErweiterung.hinweisgeberSachlichErfasstArt2 = .offen ∧
    privatOhneErweiterung.hinweisgeberBeweislastArt21Abs5 = .nein ∧
    privatAusdruecklichNichtErweitert.hinweisgeberSachlichErfasstArt2 = .nein ∧
    oeffentlicheVergabe.hinweisgeberSachlichErfasstArt2 = .ja ∧
    oeffentlicheVergabe.hinweisgeberBeweislastArt21Abs5 = .ja := by
  decide

/-- **Live-Brücken-Theorem 4 (`EuLawLean.AIAct`):** Beweist die exakte **543-Tage-Übergangslücke**
    zwischen dem Umsetzungsstichtag der Entgelttransparenz-RL (`7. 6. 2026`, `20260607`) und dem
    durch `VO (EU) 2026/1744` verschobenen Hochrisiko-Stichtag für Beschäftigungs-KI nach AI Act
    Anhang III Nr. 4 (`2. 12. 2027`, `20271202`): Vom `7. 6. 2026` bis einschließlich `1. 12. 2027`
    gilt Art. 4 Abs. 4 bereits, während `AIAct.hochrisikoAnhangIIISchiene` noch `.nein` liefert —
    erst am `2. 12. 2027` schaltet die Hochrisiko-Pflicht auf `.ja` um! -/
theorem bruecke_ai_act_anhangIII_nr4_zeitluecke_2026_2027 :
    let musterStruktur : EntgeltstrukturLageArt4Abs4 :=
      { arbeitnehmervertreterVorhanden := true
        mitArbeitnehmervertreternVereinbart := some true
        kriterienObjektivUndGeschlechtsneutral := some true
        umfasstKompetenzen := true
        umfasstBelastungen := true
        umfasstVerantwortung := true
        umfasstArbeitsbedingungen := true
        anwendungDiskriminierungsfrei := some true
        sozialeKompetenzenNichtUnterbewertet := some true
        sonstigeSoftSkillsNichtUnterbewertet := some true }
    let vorUmsetzung := aiActBeschaeftigungsKiBruecke 20260606 musterStruktur true
    let abUmsetzung := aiActBeschaeftigungsKiBruecke 20260607 musterStruktur true
    let letzterLueckenTag := aiActBeschaeftigungsKiBruecke 20271201 musterStruktur true
    let abAiActHochrisiko := aiActBeschaeftigungsKiBruecke 20271202 musterStruktur true
    vorUmsetzung.entgelttransparenzUmsetzungAktiv = false ∧
    abUmsetzung.entgelttransparenzUmsetzungAktiv = true ∧
    abUmsetzung.aiActAnhangIIIAnwendbar = false ∧
    abUmsetzung.aiActHochrisikoPflichtig = .nein ∧
    letzterLueckenTag.entgelttransparenzUmsetzungAktiv = true ∧
    letzterLueckenTag.aiActAnhangIIIAnwendbar = false ∧
    letzterLueckenTag.aiActHochrisikoPflichtig = .nein ∧
    abAiActHochrisiko.entgelttransparenzUmsetzungAktiv = true ∧
    abAiActHochrisiko.aiActAnhangIIIAnwendbar = true ∧
    abAiActHochrisiko.aiActHochrisikoPflichtig = .ja := by
  decide

/-- **Live-Brücken-Theorem 5 (`EuLawLean.Verbandsklagen`):** Selbst nach dem Anwendungsstichtag
    der Verbandsklagen-RL (`25. 6. 2023`, `.neuesRegimeRL2020_1828`) liegt die
    Entgelttransparenz-RL außerhalb von Anhang I der RL (EU) 2020/1828
    (`verbandsklagenAnwendungsbereichArt2 = .nein`), während `Art. 15 RL (EU) 2023/970` bei
    berechtigtem Interesse und Arbeitnehmerzustimmung greift (`.ja`). -/
theorem bruecke_verbandsklagen_arbeitsrecht_ausserhalb_anhangI :
    let mitZustimmung : VerbandsBeteiligungLageArt15 :=
      { berechtigtesInteresseNachNationalemRecht := some true
        handelnImNamenOderZurUnterstuetzung := true
        zustimmungDesArbeitnehmersVorhanden := true
        eigenstaendigeVerfahrenseinleitung := true }
    let ergebnis := verbandsklagenBruecke 20260607 mitZustimmung false
    let mitNatAusdehnung := verbandsklagenBruecke 20260607 mitZustimmung true
    ergebnis.art15VerbandsBeteiligung = .ja ∧
    ergebnis.verbandsklagenRegimeArt22 = .neuesRegimeRL2020_1828 ∧
    ergebnis.verbandsklagenAnwendungsbereichArt2 = .nein ∧
    mitNatAusdehnung.verbandsklagenAnwendungsbereichArt2 = .nein := by
  decide

/-- Universelle Struktursätze und Nicht-Leerheits-Zeugen zu Art. 14, 16 Abs. 4, 17, 20 Abs. 2,
    22 und 23: Jede vorab festgelegte Schadensersatzobergrenze verstößt universell gegen
    Art. 16 Abs. 4. -/
theorem art14_16_17_20_22_23_universelle_struktursaetze :
    (∀ s : SchadensersatzRegelungArt16,
      s.hatVorabFestgelegteObergrenze = true → schadensersatzRegelungKonformArt16 s = .nein) ∧
    gerichtszugangKonformArt14 true (some true) = .ja ∧
    gerichtszugangKonformArt14 false (some true) = .nein ∧
    abhilfebefugnisseKonformArt17 true true true true = true ∧
    abhilfebefugnisseKonformArt17 true true true false = false ∧
    offenlegungVertraulicherBeweiseZulaessigArt20Abs2 true (some true) (some true) = .ja ∧
    offenlegungVertraulicherBeweiseZulaessigArt20Abs2 false (some true) (some true) = .nein ∧
    kostenbefreiungZulaessigArt22 true (some true) (some true) = .ja ∧
    kostenbefreiungZulaessigArt22 false (some true) (some true) = .nein ∧
    sanktionsRegimeKonformArt23 ⟨some true, true, true, true, some true⟩ = .ja ∧
    sanktionsRegimeKonformArt23 ⟨some true, true, true, false, some true⟩ = .nein := by
  refine ⟨?_, by decide, by decide, by decide, by decide, by decide, by decide,
    by decide, by decide, by decide, by decide⟩
  · intro s h
    simp [schadensersatzRegelungKonformArt16, h]

end EuLawLean.Entgelttransparenz
