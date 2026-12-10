import EuLawLean.Verbandsklagen.UnterlassungUndAbhilfe

/-!
# Verbandsklagen-Richtlinie: Drittfinanzierung, Vergleich, Kosten, Verjährung, Unterstützung und Übergangsrecht (Art. 10–12, 16, 20–24 RL (EU) 2020/1828)

Fassung: Konsolidierte Fassung vom 2. 8. 2026 (`02020L1828-20260802`) der Richtlinie (EU)
2020/1828 über Verbandsklagen zum Schutz der Kollektivinteressen der Verbraucher; ergänzend
Erstfassung ABl. L 409 vom 4. 12. 2020 (`32020L1828`) ausschließlich für Erwägungsgründe
(ErwG 38, 52, 55, 56, 57, 65, 66, 70).

Modelliert:
* **Art. 10 Abs. 1–4:** Prozessfinanzierung durch Dritte — tatbestandlich beschränkt auf
  **Verbandsklagen auf Abhilfeentscheidungen** und nur soweit Drittfinanzierung nach nationalem
  Recht zulässig ist (Abs. 1); Vermeidung von Interessenkonflikten, Schutz der
  Entscheidungsunabhängigkeit einschließlich Vergleichen (Abs. 2 Buchst. a), **absolutes
  Wettbewerber- und Abhängigkeitsverbot** gegenüber dem Beklagten (Abs. 2 Buchst. b),
  Offenlegung einer Finanzierungsübersicht bei begründeten Zweifeln (Abs. 3; bei reinen
  Unterlassungsklagen konsistent mit Abs. 1 unionsrechtlich `.offen`) sowie gerichtliche oder
  behördliche Abhilfebefugnisse bis zum Entzug der Klagebefugnis — wobei der Entzug der
  Klagebefugnis **niemals** die Rechte der betroffenen Verbraucher berührt (Abs. 4 Satz 2);
  kombiniertes Schutzmodell unter ausdrücklicher Berücksichtigung öffentlicher Stellen nach
  Art. 4 Abs. 7.
* **Art. 11 Abs. 2–4:** Abhilfevergleiche — zwingende Kontrolle auf Widerspruch zu zwingendem
  nationalem Recht und auf Nichtvollstreckbarkeit sowie **mitgliedstaatliche Option** zur
  Ablehnung wegen Unfairness (Abs. 2 Satz 3), zwingende Verfahrensfortsetzung bei
  Nichtbestätigung (Abs. 3) und Bindungswirkung für Einrichtung, Unternehmer und betroffene
  Verbraucher mit **mitgliedstaatlicher Option** für ein individuelles Annahme- oder
  Ablehnungsrecht / Vergleichs-Opt-out (Abs. 4 Satz 2).
* **Art. 12 Abs. 2–3:** Grundsätzlicher **Verbraucherschutz vor Verfahrenskosten** bei
  Abhilfeklagen (Abs. 2) mit enger **Kann-Ausnahme** („kann in Ausnahmefällen … verurteilt
  werden“) ausschließlich für Verfahrenskosten, die durch Vorsatz oder Fahrlässigkeit des
  einzelnen Verbrauchers verursacht wurden (Abs. 3; ohne festgestellte Ausübung des
  Ausnahmeermessens ehrlich `.offen`).
* **Art. 16 Abs. 1–2:** Hemmung oder Unterbrechung von Verjährungsfristen für die betroffenen
  Verbraucher sowohl durch anhängige **Unterlassungsklagen** nach Art. 8 (Abs. 1, auch ohne
  individuelle Willensäußerung) als auch durch anhängige **Abhilfeklagen** nach Art. 9 Abs. 1
  (Abs. 2).
* **Art. 20 Abs. 3:** Mitgliedstaatliche Option einer **moderaten Beitrittsgebühr** bei
  Abhilfeklagen — samt Abgrenzung zum Verfahrenskostenschutz des Art. 12 Abs. 2.
* **Art. 21, Art. 22, Art. 23 & Art. 24:** Aufhebung der RL 2009/22/EG zum **25. Juni 2023**
  (Art. 21), Umsetzungsfrist **25. Dezember 2022** und Anwendungsstichtag **25. Juni 2023**
  (Art. 24 Abs. 1), Übergangsregeln nach Klageerhebungsdatum (Art. 22 Abs. 1–2), davon
  abweichende Übergangsregel nach **Verstoßzeitraum** (`verstossBeginn` / `verstossEnde` mit
  ausdrücklicher Dauerverstoß-Lesart) für die Verjährungshemmung nach Art. 16 (Art. 22 Abs. 3)
  sowie Stichtage für Mitgliedstaatenberichte (26. 6. 2027, Art. 23 Abs. 2), allgemeine Bewertung
  (**frühestens** 26. 6. 2028, Art. 23 Abs. 1) und Bericht zum Europäischen Bürgerbeauftragten
  (**bis zum** 26. 6. 2028, Art. 23 Abs. 3).

Nur wörtlich zitiert (nicht eigenständig modelliert):
* **Art. 11 Abs. 1 & 5:** Vergleichsinitiative (gemeinschaftlicher Vorschlag / gerichtliche
  Aufforderung, Abs. 1) und Unberührtheit weiterer nicht gegenständlicher Abhilfen (Abs. 5).
* **Art. 12 Abs. 1:** Verliererprinzip zwischen den Verfahrensparteien nach Maßgabe nationaler
  Bedingungen und Ausnahmen.
* **Art. 20 Abs. 1–2 & 4 (samt ErwG 70):** Mitgliedstaatliche Unterstützungsmaßnahmen gegen
  abschreckende Verfahrenskosten (ohne Finanzierungspflicht nach ErwG 70) sowie Förderung der
  Zusammenarbeit qualifizierter Einrichtungen.

Lesarten:
* `LesartDauerverstossArt22Abs3`: Auslegungsdimension für stichtagsübergreifende Dauerverstöße
  (`verstossBeginn < 20230625` und `verstossEnde ≥ 20230625`) im Verhältnis von Art. 22 Abs. 3
  Satz 1 („erfolgt sind“) zu ErwG 66 („entstanden sind“): `.abschnittAbStichtagErfasst` vs.
  `.einheitlicherErstbeginnErwG66`.

Nicht modelliert:
* Einzelheiten nationaler Verjährungsfristen (Dauer, Neubeginn vs. Ablaufhemmung nach
  Unterbrechung oder Hemmung) sowie nationale Kostenordnungen und Prozesskostenhilfeschwellen.
* Indirekte Finanzierungsformen (Mitgliedsbeiträge, CSR-Spenden, Crowdfunding) über die
  allgemeinen Kriterien von Art. 10 Abs. 1–2 und ErwG 52 hinaus.
-/

namespace EuLawLean.Verbandsklagen

open EuLawLean

/-! ## Wörtliche Zitate (`02020L1828-20260802`, Erwägungsgründe aus `32020L1828`) -/

def art10_1_2 : Zitat := zitat "02020L1828-20260802" "Art. 10 Abs. 1–2"
  "Die Mitgliedstaaten stellen sicher, dass bei einer von einem Dritten finanzierten \
  Verbandsklage auf Abhilfeentscheidungen, soweit eine Drittfinanzierung nach dem nationalen \
  Recht zulässig ist, Interessenkonflikte vermieden werden und dass bei einer Finanzierung durch \
  Dritte, die ein wirtschaftliches Interesse an der Erhebung oder am Ausgang der Verbandsklage \
  auf Abhilfeentscheidungen haben, der Schutz der Kollektivinteressen der Verbraucher im Rahmen \
  der Verbandsklage nicht aus dem Fokus gerät. (2) Für die Zwecke des Absatzes 1 stellen die \
  Mitgliedstaaten insbesondere sicher, dass a) die Entscheidungen qualifizierter Einrichtungen im \
  Zusammenhang mit einer Verbandsklage, einschließlich Entscheidungen über Vergleiche, nicht \
  ungebührlich von einem Dritten in einer Weise beeinflusst werden, die den Kollektivinteressen \
  der von der Verbandsklage betroffenen Verbraucher abträglich wäre; b) die Verbandsklage nicht \
  gegen einen Beklagten erhoben wird, der Wettbewerber des Finanzierers ist oder von dem der \
  Finanzierer abhängig ist."

def art10_3_4 : Zitat := zitat "02020L1828-20260802" "Art. 10 Abs. 3–4"
  "Die Mitgliedstaaten stellen sicher, dass die Gerichte oder Verwaltungsbehörden im Rahmen einer \
  Verbandsklage auf Abhilfeentscheidungen befugt sind, die Einhaltung der Absätze 1 und 2 zu \
  überprüfen, falls begründete Zweifel an der Einhaltung entstehen. Zu diesem Zweck legen die \
  qualifizierten Einrichtungen dem Gericht oder der Verwaltungsbehörde eine Finanzierungsübersicht \
  offen, in der die für die Verbandsklage in Anspruch genommenen Finanzierungsquellen aufgelistet \
  sind. (4) Die Mitgliedstaaten stellen für die Zwecke der Absätze 1 und 2 sicher, dass die \
  Gerichte oder die Verwaltungsbehörden befugt sind, geeignete Maßnahmen zu ergreifen, \
  beispielsweise von der qualifizierten Einrichtung die Ablehnung oder Änderung der betreffenden \
  Finanzierung zu verlangen und nötigenfalls der qualifizierten Einrichtung die Klagebefugnis \
  für eine bestimmte Verbandsklage zu entziehen. Wird der qualifizierten Einrichtung die \
  Klagebefugnis für eine bestimmten Verbandsklage entzogen, so berührt diese Entziehung nicht die \
  Rechte der von dieser Verbandsklage betroffenen Verbraucher."

def art11_1_3 : Zitat := zitat "02020L1828-20260802" "Art. 11 Abs. 1–3"
  "Zur Bestätigung eines Vergleichs stellen die Mitgliedstaaten sicher, dass im Rahmen einer \
  Verbandsklage zur Erwirkung von Abhilfeentscheidungen Folgendes gegeben ist: a) Die \
  qualifizierte Einrichtung und der Unternehmer können dem Gericht oder der Verwaltungsbehörde \
  gemeinschaftlich einen Vergleich über Abhilfe für die betroffenen Verbraucher vorschlagen, oder \
  b) das Gericht oder die Verwaltungsbehörde kann nach Anhörung der qualifizierten Einrichtung \
  und des Unternehmers die qualifizierte Einrichtung und den Unternehmer auffordern, innerhalb \
  einer angemessenen Frist einen Vergleich über Abhilfe zu vereinbaren. (2) Die Vergleiche nach \
  Absatz 1 unterliegen der Prüfung durch das Gericht oder durch die Verwaltungsbehörde. Das \
  Gericht oder die Verwaltungsbehörde prüft, ob es bzw. sie die Bestätigung eines Vergleichs \
  ablehnen muss, der im Widerspruch zu zwingenden Bestimmungen des nationalen Rechts steht oder \
  Bedingungen enthält, die nicht vollstreckbar sind, wobei die Rechte und Interessen aller \
  Parteien, insbesondere die der betroffenen Verbraucher, berücksichtigt werden. Die \
  Mitgliedstaaten können Vorschriften erlassen, die es den Gerichten oder den Verwaltungsbehörden \
  ermöglichen, die Bestätigung eines Vergleichs mit der Begründung abzulehnen, dass der Vergleich \
  unfair ist. (3) Bestätigt das Gericht oder die Verwaltungsbehörde den Vergleich nicht, so setzt \
  das Gericht beziehungsweise die Verwaltungsbehörde das betreffende Verbandsklageverfahren fort."

def art11_4_5 : Zitat := zitat "02020L1828-20260802" "Art. 11 Abs. 4–5"
  "Die bestätigten Vergleiche sind für die qualifizierte Einrichtung, den Unternehmer und die \
  einzelnen betroffenen Verbraucher bindend. Die Mitgliedstaaten können Vorschriften erlassen, \
  durch die einzelne Verbraucher, die von der Verbandsklage und dem anschließenden Vergleich \
  betroffen sind, die Möglichkeit erhalten, den Vergleich nach Absatz 1 anzunehmen oder \
  abzulehnen. (5) Die durch einen bestätigten Vergleich nach Absatz 2 erwirkte Abhilfe erfolgt \
  unbeschadet etwaiger weiterer den Verbrauchern nach dem Unionsrecht oder dem nationalen Recht \
  zustehender Abhilfe, die nicht Gegenstand dieses Vergleichs war."

def art12_1_3 : Zitat := zitat "02020L1828-20260802" "Art. 12 Abs. 1–3"
  "Die Mitgliedstaaten stellen sicher, dass die in einer Verbandsklage auf Abhilfeentscheidungen \
  unterliegende Partei die von der obsiegenden Partei getragenen Verfahrenskosten nach Maßgabe \
  der im geltenden nationalen Recht für Gerichtsverfahren im Allgemeinen vorgesehenen Bedingungen \
  und Ausnahmen zahlt. (2) Einzelne von einer Verbandsklage auf Abhilfeentscheidungen betroffene \
  Verbraucher tragen nicht die Kosten des Verfahrens. (3) Abweichend von Absatz 2 kann in \
  Ausnahmefällen ein einzelner Verbraucher, der von einer Verbandsklage auf Abhilfeentscheidungen \
  betroffen ist, dazu verurteilt werden, Verfahrenskosten zu tragen, die durch Vorsatz oder \
  Fahrlässigkeit des einzelnen Verbrauchers verursacht wurden."

def art16_1_2 : Zitat := zitat "02020L1828-20260802" "Art. 16 Abs. 1–2"
  "Die Mitgliedstaaten stellen im Einklang mit dem nationalen Recht sicher, dass eine anhängige \
  Verbandsklage zur Erwirkung einer Unterlassungsentscheidung nach Artikel 8 eine Hemmung oder \
  Unterbrechung der geltenden Verjährungsfristen für die von dieser Verbandsklage betroffenen \
  Verbraucher bewirkt, sodass diese Verbraucher nicht dadurch daran gehindert werden, danach Klage \
  zur Erwirkung von Abhilfeentscheidungen im Zusammenhang mit dem mutmaßlichen Verstoß gemäß \
  Artikel 2 Absatz 1 zu erheben, dass während der Verfahrensdauer einer Verbandsklage zur \
  Erwirkung einer Unterlassungsentscheidung Verjährungsfristen abgelaufen sind. (2) Die \
  Mitgliedstaaten stellen ebenfalls sicher, dass eine anhängige Verbandsklage auf \
  Abhilfeentscheidungen gemäß Artikel 9 Absatz 1 für die von der Verbandsklage betroffenen \
  Verbraucher eine Hemmung oder Unterbrechung der geltenden Verjährungsfristen bewirkt."

def art20_1_4 : Zitat := zitat "02020L1828-20260802" "Art. 20 Abs. 1–4"
  "Die Mitgliedstaaten treffen Maßnahmen, die darauf abzielen sicherzustellen, dass die durch \
  Verbandsklagen entstehenden Kosten die qualifizierten Einrichtungen nicht davon abhalten, ihr \
  Recht auf Einleitung der Verfahren nach Artikel 7 wirksam auszuüben. (2) Die Maßnahmen nach \
  Absatz 1 können beispielsweise öffentliche Finanzierungen, einschließlich struktureller \
  Unterstützung für qualifizierte Einrichtungen, die Begrenzung der anwendbaren Gerichts- oder \
  Verwaltungsgebühren oder den Zugang zu Prozesskostenhilfe umfassen. (3) Die Mitgliedstaaten \
  können Vorschriften festlegen, die qualifizierten Einrichtungen die Möglichkeit geben, von den \
  Verbrauchern, die ihren Willen geäußert haben, bei einer konkreten Verbandsklage auf \
  Abhilfeentscheidungen von einer qualifizierten Einrichtung repräsentiert zu werden, für die \
  Beteiligung an der Verbandsklage eine moderate Beitrittsgebühr oder eine vergleichbare Gebühr \
  zu erheben. (4) Die Mitgliedstaaten und die Kommission unterstützen und fördern die \
  Zusammenarbeit der qualifizierten Einrichtungen sowie den Austausch und die Verbreitung ihrer \
  bewährten Verfahren und Erfahrungen im Hinblick auf das Vorgehen gegen innerstaatliche und \
  grenzüberschreitende Verstöße gemäß Artikel 2 Absatz 1."

def art21_aufhebung : Zitat := zitat "02020L1828-20260802" "Art. 21"
  "Die Richtlinie 2009/22/EG wird mit Wirkung vom 25. Juni 2023 unbeschadet des Artikels 22 \
  Absatz 2 der vorliegenden Richtlinie aufgehoben. Bezugnahmen auf die aufgehobene Richtlinie \
  gelten als Bezugnahmen auf die vorliegende Richtlinie und sind nach Maßgabe der \
  Entsprechungstabelle in Anhang II zu lesen."

def art22_1_3 : Zitat := zitat "02020L1828-20260802" "Art. 22 Abs. 1–3"
  "Die Mitgliedstaaten wenden die Rechts- und Verwaltungsvorschriften zur Umsetzung dieser \
  Richtlinie auf Verbandsklagen an, die am 25. Juni 2023 oder danach erhoben werden. (2) Die \
  Mitgliedstaaten wenden die Rechts- und Verwaltungsvorschriften zur Umsetzung der Richtlinie \
  2009/22/EG auf Verbandsklagen an, die vor dem 25. Juni 2023 erhoben werden. (3) Die \
  Mitgliedstaaten stellen sicher, dass Rechts- und Verwaltungsvorschriften zur Hemmung oder \
  Unterbrechung der Verjährung, die der Umsetzung von Artikel 16 dienen, lediglich auf \
  Abhilfeansprüche aufgrund von Verstößen gemäß Artikel 2 Absatz 1 angewendet werden, die am 25. \
  Juni 2023 oder danach erfolgt sind. Hierdurch darf jedoch die Anwendung bereits vor dem 25. \
  Juni 2023 geltender nationaler Vorschriften über die Hemmung oder Unterbrechung von \
  Verjährungsfristen für Abhilfeansprüche aufgrund von in Artikel 2 Absatz 1 genannten Verstößen, \
  die vor diesem Zeitpunkt erfolgt sind, nicht ausgeschlossen werden."

def art23_1 : Zitat := zitat "02020L1828-20260802" "Art. 23 Abs. 1"
  "Frühestens am 26. Juni 2028 nimmt die Kommission eine Bewertung dieser Richtlinie vor und \
  legt dem Europäischen Parlament, dem Rat und dem Europäischen Wirtschafts- und Sozialausschuss \
  einen Bericht mit den wichtigsten Ergebnissen vor."

def art23_3_buergerbeauftragter : Zitat := zitat "02020L1828-20260802" "Art. 23 Abs. 3"
  "Bis zum 26. Juni 2028 bewertet die Kommission, ob grenzüberschreitende Verbandsklagen am besten \
  auf Unionsebene behandelt werden können, indem das Amt eines Europäischen Bürgerbeauftragten für \
  Verbandsklagen auf Unterlassungsentscheidungen und Abhilfeentscheidungen geschaffen wird, und \
  legt dem Europäischen Parlament, dem Rat und dem Europäischen Wirtschafts- und Sozialausschuss \
  einen Bericht über ihre wichtigsten Ergebnisse vor, dem gegebenenfalls ein Gesetzgebungsvorschlag \
  beigefügt ist."

def art24_1 : Zitat := zitat "02020L1828-20260802" "Art. 24 Abs. 1"
  "Die Mitgliedstaaten erlassen und veröffentlichen bis zum 25. Dezember 2022 die erforderlichen \
  Rechts- und Verwaltungsvorschriften, um dieser Richtlinie nachzukommen. Sie setzen die \
  Kommission unverzüglich davon in Kenntnis. Sie wenden diese Vorschriften ab dem 25. Juni 2023 \
  an."

def erwg52_drittfinanzierung : Zitat := zitat "32020L1828" "ErwG 52"
  "Die direkte Finanzierung einer bestimmten Verbandsklage durch einen Unternehmer, der auf \
  demselben Markt wie der Beklagte tätig ist, sollte als Interessenkonflikt angesehen werden, da \
  der Wettbewerber ein wirtschaftliches Interesse am Ausgang der Verbandsklage haben könnte, das \
  nicht mit dem Verbraucherinteresse identisch wäre."

def erwg65_verjaehrung : Zitat := zitat "32020L1828" "ErwG 65"
  "Die Mitgliedstaaten sollten daher sicherstellen, dass eine anhängige Verbandsklage auf \
  Unterlassungsentscheidungen für die von der Verbandsklage betroffenen Verbraucher die Hemmung \
  oder Unterbrechung der anwendbaren Verjährungsfristen bewirkt, sodass diese Verbraucher, \
  unabhängig davon, ob sie als Einzelperson handeln oder von einer qualifizierten Einrichtung \
  repräsentiert werden, nicht dadurch an der späteren Erhebung einer Abhilfeklage gegen einen \
  mutmaßlichen Verstoß gehindert werden, dass Verjährungsfristen ablaufen, während die \
  Verbandsklage auf Unterlassungsentscheidungen anhängig ist."

def erwg66_verjaehrungStichtag : Zitat := zitat "32020L1828" "ErwG 66"
  "Damit Rechtssicherheit gewährleistet ist, sollte die Hemmung oder Unterbrechung von \
  Verjährungsfristen gemäß dieser Richtlinie nur auf Abhilfeansprüche angewandt werden, die auf \
  Verstößen beruhen, die am oder nach dem 25. Juni 2023 entstanden sind."

def erwg70_keineFinanzierungspflicht : Zitat := zitat "32020L1828" "ErwG 70"
  "Die Mitgliedstaaten sollten jedoch nicht verpflichtet werden, Verbandsklagen zu finanzieren."

/-! ## Art. 10: Prozessfinanzierung durch Dritte bei Verbandsklagen auf Abhilfeentscheidungen -/

/-- Art. 10 Abs. 1–4: Sachverhalt zur Drittfinanzierung einer Verbandsklage.
    Wichtig: Art. 10 gilt nach Überschrift und Wortlaut (`Verbandsklage auf Abhilfeentscheidungen`)
    ausschließlich für Abhilfeklagen (einschl. kombinierter Klagen mit Abhilfeantrag), **nicht**
    für reine Unterlassungsklagen nach Art. 8! -/
structure DrittfinanzierungLageArt10 where
  /-- Umfasst die Verbandsklage einen Antrag auf Abhilfeentscheidungen? -/
  massnahme : VerbandsklageMassnahmeArt7
  /-- Ist eine Drittfinanzierung nach dem nationalen Recht des Gerichtsstaats überhaupt
      zulässig (Art. 10 Abs. 1)? -/
  drittfinanzierungNachNationalemRechtZulaessig : Bool
  /-- Wird die Klage tatsächlich von einem Dritten finanziert? -/
  vonDrittemFinanziert : Bool
  /-- Ist der Beklagte Wettbewerber des Finanzierers (Abs. 2 Buchst. b)? -/
  beklagterIstWettbewerberDesFinanzierers : Bool
  /-- Ist der Finanzierer vom Beklagten abhängig (Abs. 2 Buchst. b)? -/
  finanziererAbhaengigVomBeklagten : Bool
  /-- Werden Entscheidungen der qualifizierten Einrichtung (einschl. Vergleichen) ungebührlich
      vom Dritten zum Nachteil der Kollektivinteressen der Verbraucher beeinflusst (Abs. 2
      Buchst. a)? -/
  ungebuehrlicheBeeinflussungDurchDritten : Option Bool
  /-- Besteht ein sonstiger Interessenkonflikt oder gerät der Verbraucherschutz aus dem Fokus
      (Abs. 1)? -/
  sonstigerInteressenkonfliktOderFokusverlust : Option Bool
deriving DecidableEq, Repr

/-- Prüft, ob die Maßnahme vom Anwendungsbereich des Art. 10 (Verbandsklage auf
    Abhilfeentscheidungen) erfasst ist. -/
def art10AnwendbarAufMassnahme : VerbandsklageMassnahmeArt7 → Bool
  | .unterlassung => false
  | .abhilfe => true
  | .unterlassungUndAbhilfeKombiniert => true

/-- Art. 10 Abs. 1–2: Ist die Drittfinanzierung im Rahmen von Art. 10 unionsrechtlich zulässig?
    * Nicht anwendbar auf reine Unterlassungsklagen (Ergebnis `.offen` mangels Regelung durch
      Art. 10 — es bleibt ggf. bei Art. 4 Abs. 3 Buchst. e oder nationalem Recht).
    * Ohne Drittfinanzierung -> `.ja`.
    * Bei nationalem Verbot der Drittfinanzierung -> `.nein`.
    * Bei Wettbewerber- oder Abhängigkeitsverhältnis (Abs. 2 Buchst. b) -> zwingend `.nein`.
    * Bei ungebührlicher Beeinflussung (Abs. 2 Buchst. a) oder sonstigem Interessenkonflikt
      (Abs. 1) -> `.nein` (bzw. `.offen`, falls noch ungeklärt). -/
def drittfinanzierungZulaessigArt10 (d : DrittfinanzierungLageArt10) : Ergebnis :=
  if !art10AnwendbarAufMassnahme d.massnahme then .offen
  else if !d.vonDrittemFinanziert then .ja
  else if !d.drittfinanzierungNachNationalemRechtZulaessig then .nein
  else if d.beklagterIstWettbewerberDesFinanzierers || d.finanziererAbhaengigVomBeklagten then
    .nein
  else
    ergebnisUnd
      (optionBoolNichtZuErgebnis d.ungebuehrlicheBeeinflussungDurchDritten)
      (optionBoolNichtZuErgebnis d.sonstigerInteressenkonfliktOderFokusverlust)

/-- Art. 10 Abs. 3: Ist das Gericht oder die Verwaltungsbehörde gemäß Art. 10 Abs. 3 berechtigt,
    die Einhaltung von Art. 10 Abs. 1–2 unter Offenlegung der Finanzierungsübersicht zu prüfen?
    Bei reinen Unterlassungsklagen ist Art. 10 Abs. 3 nicht anwendbar (weder unionsrechtlich
    geboten noch verboten — konsistent mit `drittfinanzierungZulaessigArt10` daher `.offen`,
    vorbehaltlich nationalen Rechts oder Art. 4 Abs. 3 Buchst. e). -/
def pruefungFinanzierungsuebersichtZulaessigArt10Abs3
    (massnahme : VerbandsklageMassnahmeArt7)
    (begruendeteZweifelAnEinhaltung : Bool) : Ergebnis :=
  if !art10AnwendbarAufMassnahme massnahme then .offen
  else if begruendeteZweifelAnEinhaltung then .ja else .nein

/-- Art. 10 Abs. 4: Gerichtliche oder behördliche Maßnahme bei Prüfung der Drittfinanzierung. -/
inductive GerichtlicheMassnahmeArt10Abs4 where
  | keineMassnahmeErforderlich
  | ablehnungAenderungOderEntzugKlagebefugnisZulaessig
  | pruefungOffen
deriving DecidableEq, Repr

/-- Art. 10 Abs. 4 Satz 1: Bestimmt die gerichtliche/behördliche Reaktionsbefugnis anhand der
    Zulässigkeitsprüfung nach Art. 10 Abs. 1–2. -/
def gerichtlicheMassnahmeArt10Abs4 (d : DrittfinanzierungLageArt10) :
    GerichtlicheMassnahmeArt10Abs4 :=
  match drittfinanzierungZulaessigArt10 d with
  | .ja => .keineMassnahmeErforderlich
  | .nein => .ablehnungAenderungOderEntzugKlagebefugnisZulaessig
  | .offen => .pruefungOffen

/-- Art. 10 Abs. 4 Satz 2: Fortbestand der materiellen Rechte der betroffenen Verbraucher trotz
    Entzugs der Klagebefugnis der qualifizierten Einrichtung für eine bestimmte Verbandsklage.
    Der Entzug der Klagebefugnis ändert den Bestand der materiellen Verbraucherrechte nicht. -/
def materielleVerbraucherrechteFortbestandArt10Abs4
    (materiellesRechtBesteht : Option Bool)
    (_klagebefugnisEntzogen : Bool) : Ergebnis :=
  optionBoolZuErgebnis materiellesRechtBesteht

/-- Kombiniertes Schutzmodell (Art. 4 Abs. 3 Buchst. e + Art. 4 Abs. 7 + Art. 10): Greift für eine
    gegebene Verbandsklage mindestens eine zwingende unionsrechtliche Unabhängigkeits- bzw.
    Drittfinanzierungskontrolle?
    * Bei Abhilfeklagen (auch innerstaatlich) greift Art. 10.
    * Bei privaten Einrichtungen (`istOeffentlicheStelleArt4Abs7 = false`) greift zusätzlich
      Art. 4 Abs. 3 Buchst. e für grenzüberschreitende Klagen sowie bei nationaler Übertragung
      nach Art. 4 Abs. 5.
    * Öffentliche Stellen nach Art. 4 Abs. 7 werden „ungeachtet der Absätze 3 und 4“ benannt,
      unterliegen also **nicht** Art. 4 Abs. 3 Buchst. e (bei reinen Unterlassungsklagen daher
      `false`).
    * Bei rein **innerstaatlichen Unterlassungsklagen** privater Einrichtungen ohne
      Art.-4-Abs.-5-Übertragung greift **keine** der beiden zwingenden unionsrechtlichen
      Kontrollen! -/
def zwingendeUnionsrechtlicheFinanzierungskontrolleGreift
    (klageArt : VerbandsklageArt)
    (massnahme : VerbandsklageMassnahmeArt7)
    (istOeffentlicheStelleArt4Abs7 : Bool)
    (mitgliedstaatWendetArt4Abs3InnerstaatlichAn : Bool) : Bool :=
  art10AnwendbarAufMassnahme massnahme ||
    (!istOeffentlicheStelleArt4Abs7 &&
      (klageArt == .grenzueberschreitend || mitgliedstaatWendetArt4Abs3InnerstaatlichAn))

/-! ## Art. 11: Abhilfevergleiche, gerichtliche Prüfung und Vergleichs-Opt-out -/

/-- Art. 11 Abs. 2: Sachverhalt zur gerichtlichen oder behördlichen Bestätigung eines
    Abhilfevergleichs. -/
structure VergleichPruefungLageArt11 where
  /-- Steht der Vergleich im Widerspruch zu zwingenden Bestimmungen des nationalen Rechts
      (zwingender Ablehnungsgrund, Abs. 2 Satz 2)? -/
  widerspruchZuZwingendemNationalemRecht : Option Bool
  /-- Enthält der Vergleich Bedingungen, die nicht vollstreckbar sind (zwingender
      Ablehnungsgrund, Abs. 2 Satz 2)? -/
  enthaeltNichtVollstreckbareBedingungen : Option Bool
  /-- Ist der Vergleich unfair? -/
  vergleichUnfair : Option Bool
  /-- Hat der Mitgliedstaat von der Option nach Art. 11 Abs. 2 Satz 3 Gebrauch gemacht,
      Gerichten/Behörden die Ablehnung wegen Unfairness zu ermöglichen? -/
  mitgliedstaatErlaubtUnfairnessAblehnungArt11Abs2Satz3 : Bool
deriving DecidableEq, Repr

/-- Art. 11 Abs. 2: Darf das Gericht oder die Verwaltungsbehörde den Abhilfevergleich bestätigen?
    * Bei Widerspruch zu zwingendem nationalem Recht oder Nichtvollstreckbarkeit -> `.nein`
      (zwingende Ablehnung, Abs. 2 Satz 2).
    * Bei Unfairness (`some true`) hängt die Ablehnbarkeit davon ab, ob der Mitgliedstaat die
      Option des Abs. 2 Satz 3 umgesetzt hat:
      - Option umgesetzt (`true`) -> `.nein` (Ablehnung wegen Unfairness möglich/geboten);
      - Option **nicht** umgesetzt (`false`) -> Unfairness allein sperrt die Bestätigung nach
        Art. 11 Abs. 2 unionsrechtlich nicht (`.ja`, sofern die zwingenden Gründe nicht greifen)! -/
def vergleichBestaetigungsfaehigArt11Abs2 (v : VergleichPruefungLageArt11) : Ergebnis :=
  let zwingendeKonformitaet :=
    ergebnisUnd
      (optionBoolNichtZuErgebnis v.widerspruchZuZwingendemNationalemRecht)
      (optionBoolNichtZuErgebnis v.enthaeltNichtVollstreckbareBedingungen)
  if !v.mitgliedstaatErlaubtUnfairnessAblehnungArt11Abs2Satz3 then
    zwingendeKonformitaet
  else
    ergebnisUnd zwingendeKonformitaet (optionBoolNichtZuErgebnis v.vergleichUnfair)

/-- Art. 11 Abs. 3: Rechtsfolge bei Nichtbestätigung eines Vergleichs: zwingende Fortsetzung des
    Verbandsklageverfahrens. -/
inductive VergleichVerfahrensfolgeArt11 where
  | vergleichBindendBestaetigt
  | verbandsklageverfahrenWirdFortgesetzt
  | pruefungOffen
deriving DecidableEq, Repr

/-- Art. 11 Abs. 2–3: Bestimmt die Verfahrensfolge aus der Vergleichsprüfung. -/
def vergleichVerfahrensfolgeArt11 (v : VergleichPruefungLageArt11) :
    VergleichVerfahrensfolgeArt11 :=
  match vergleichBestaetigungsfaehigArt11Abs2 v with
  | .ja => .vergleichBindendBestaetigt
  | .nein => .verbandsklageverfahrenWirdFortgesetzt
  | .offen => .pruefungOffen

/-- Art. 11 Abs. 4: Sachverhalt zur Bindung eines einzelnen von der Verbandsklage betroffenen
    Verbrauchers an einen bestätigten Abhilfevergleich. -/
structure VergleichBindungVerbraucherArt11Abs4 where
  /-- Ist der Verbraucher wirksam in der Abhilfeklage repräsentiert (Art. 9 Abs. 2–3)? -/
  verbraucherInKlageRepraesentiert : Ergebnis
  /-- Wurde der Vergleich nach Art. 11 Abs. 2 bestätigt? -/
  vergleichBestaetigt : Ergebnis
  /-- Hat der Mitgliedstaat die Option nach Art. 11 Abs. 4 Satz 2 (individuelles Annahme- oder
      Ablehnungsrecht / Vergleichs-Opt-out) eingeführt? -/
  mitgliedstaatSiehtVergleichsOptOutVorArt11Abs4Satz2 : Bool
  /-- Hat der Verbraucher den Vergleich fristgerecht abgelehnt? -/
  verbraucherLehntVergleichAb : Bool
deriving DecidableEq, Repr

/-- Art. 11 Abs. 4: Ist der bestätigte Vergleich für den einzelnen Verbraucher rechtlich bindend?
    Ohne nationale Vergleichs-Opt-out-Regelung (Abs. 4 Satz 2) bindet der bestätigte Vergleich den
    repräsentierten Verbraucher zwingend — selbst wenn dieser den Vergleich ablehnt! -/
def vergleichBindetVerbraucherArt11Abs4 (b : VergleichBindungVerbraucherArt11Abs4) : Ergebnis :=
  let basis := ergebnisUnd b.verbraucherInKlageRepraesentiert b.vergleichBestaetigt
  if b.mitgliedstaatSiehtVergleichsOptOutVorArt11Abs4Satz2 && b.verbraucherLehntVergleichAb then
    .nein
  else
    basis

/-! ## Art. 12 und Art. 20: Kostenverteilung, Verbraucherkostenschutz und Beitrittsgebühr -/

/-- Art. 12 Abs. 1: Prozessausgang einer Verbandsklage auf Abhilfeentscheidungen. -/
inductive ProzessAusgangArt12 where
  | qualifizierteEinrichtungObsiegt
  | unternehmerObsiegt
  | teilobsiegen
deriving DecidableEq, Repr

/-- Art. 12 Abs. 2–3: Sachverhalt zur Verfahrenskostentragungspflicht eines einzelnen betroffenen
    Verbrauchers in einer Abhilfeklage. -/
structure VerbraucherKostenLageArt12 where
  /-- Prozessausgang (für den Kostenschutz des Verbrauchers nach Abs. 2 irrelevant!). -/
  ausgang : ProzessAusgangArt12
  /-- Handelt es sich um Verfahrenskosten, die durch Vorsatz oder Fahrlässigkeit dieses einzelnen
      Verbrauchers verursacht wurden (Ausnahmefall nach Art. 12 Abs. 3)? -/
  kostenDurchVorsatzOderFahrlaessigkeitVerursacht : Option Bool
  /-- Sieht das nationale Recht die Ausnahmeverurteilung nach Art. 12 Abs. 3 vor und übt das
      Gericht sein Ausnahmeermessen („kann in Ausnahmefällen … verurteilt werden“) positiv aus? -/
  gerichtlicheAusnahmeverurteilungNachArt12Abs3 : Option Bool
deriving DecidableEq, Repr

/-- Art. 12 Abs. 2–3: Trägt der einzelne betroffene Verbraucher Verfahrenskosten der Verbandsklage
    auf Abhilfeentscheidungen?
    * Ohne Vorsatz oder Fahrlässigkeit des einzelnen Verbrauchers (`some false`) -> zwingend
      `.nein` (Art. 12 Abs. 2, selbst bei vollständigem Unterliegen der qualifizierten Einrichtung
      und unabhängig vom Ermessensfeld).
    * Bei nachgewiesenem Vorsatz oder Fahrlässigkeit (`some true`) folgt wegen des Kann-Wortlauts
      („kann in Ausnahmefällen … verurteilt werden“) **keine** automatische Kostentragungspflicht:
      - bei offenem nationalen/gerichtlichen Ermessen (`none`) -> `.offen`;
      - bei ausgeübter Ausnahmeverurteilung (`some true`) -> `.ja`;
      - bei Verzicht / fehlender nationaler Umsetzung (`some false`) -> `.nein`. -/
def verbraucherTraegtVerfahrenskostenArt12 (k : VerbraucherKostenLageArt12) : Ergebnis :=
  ergebnisUnd
    (optionBoolZuErgebnis k.kostenDurchVorsatzOderFahrlaessigkeitVerursacht)
    (optionBoolZuErgebnis k.gerichtlicheAusnahmeverurteilungNachArt12Abs3)

/-- Art. 20 Abs. 3 vs. Art. 12 Abs. 2: Zulässigkeit einer moderaten Beitrittsgebühr der
    qualifizierten Einrichtung für die Beteiligung an einer Abhilfeklage. -/
structure BeitrittsgebuehrLageArt20Abs3 where
  massnahme : VerbandsklageMassnahmeArt7
  mitgliedstaatErlaubtBeitrittsgebuehrArt20Abs3 : Bool
  verbraucherHatRepraesentationswillenGeaeussert : Bool
  gebuehrIstModerat : Option Bool
deriving DecidableEq, Repr

/-- Art. 20 Abs. 3: Darf die qualifizierte Einrichtung eine Beitrittsgebühr vom Verbraucher
    erheben? (Nur bei Abhilfeklagen, nationaler Gestattung, geäußertem Repräsentationswillen und
    moderater Höhe; unbeschadet der Verfahrenskostenfreiheit nach Art. 12 Abs. 2!) -/
def beitrittsgebuehrZulaessigArt20Abs3 (g : BeitrittsgebuehrLageArt20Abs3) : Ergebnis :=
  if !art10AnwendbarAufMassnahme g.massnahme ||
     !g.mitgliedstaatErlaubtBeitrittsgebuehrArt20Abs3 ||
     !g.verbraucherHatRepraesentationswillenGeaeussert then
    .nein
  else
    optionBoolZuErgebnis g.gebuehrIstModerat

/-! ## Art. 16, Art. 21, Art. 22, Art. 23 und Art. 24: Verjährung und Stichtage (25. 6. 2023) -/

/-- Art. 24 Abs. 1 UAbs. 1: Umsetzungsfrist der Mitgliedstaaten (`20221225` = 25. Dezember 2022). -/
def stichtagUmsetzungArt24 : DatumZahl := 20221225

/-- Art. 21, Art. 22 Abs. 1–3 & Art. 24 Abs. 1 UAbs. 2: Anwendungsstichtag der Richtlinie und
    Aufhebungsdatum der RL 2009/22/EG (`20230625` = 25. Juni 2023). -/
def stichtagAnwendungArt22Und24 : DatumZahl := 20230625

/-- Art. 23 Abs. 2: Erstmalige Datenübermittlungspflicht der Mitgliedstaaten (`20270626` =
    26. Juni 2027). -/
def stichtagErstberichtMitgliedstaatenArt23Abs2 : DatumZahl := 20270626

/-- Art. 23 Abs. 1: **Frühester** Zeitpunkt („Frühestens am 26. Juni 2028“) für die allgemeine
    Kommissionsbewertung der Richtlinie (`20280626` — Untergrenze, `stichtag ≥ 20280626`). -/
def fruehestensBewertungKommissionArt23Abs1 : DatumZahl := 20280626

/-- Art. 23 Abs. 3: **Spätester** Zeitpunkt („Bis zum 26. Juni 2028“) für den Kommissionsbericht
    zur Schaffung eines Europäischen Bürgerbeauftragten für Verbandsklagen (`20280626` —
    Obergrenze, `stichtag ≤ 20280626`). -/
def spaetestensBerichtBuergerbeauftragterArt23Abs3 : DatumZahl := 20280626

/-- Art. 21 & Art. 22 Abs. 1–2: Anwendbares Unionsrechtsregime nach Klageerhebungsdatum. -/
inductive AnwendbaresVerbandsklagenRegime where
  /-- Klage vor dem 25. 6. 2023 erhoben: RL 2009/22/EG (Art. 22 Abs. 2). -/
  | altesRegimeRL2009_22
  /-- Klage am 25. 6. 2023 oder danach erhoben: RL (EU) 2020/1828 (Art. 22 Abs. 1). -/
  | neuesRegimeRL2020_1828
deriving DecidableEq, Repr

/-- Art. 22 Abs. 1–2: Bestimmt das anwendbare Richtlinienregime nach dem Datum der
    Klageerhebung (Format `YYYYMMDD`). -/
def bestimmeRegimeArt22 (klageErhebungsDatum : DatumZahl) : AnwendbaresVerbandsklagenRegime :=
  if klageErhebungsDatum ≥ stichtagAnwendungArt22Und24 then
    .neuesRegimeRL2020_1828
  else
    .altesRegimeRL2009_22

/-- Art. 22 Abs. 3 Satz 1 & ErwG 66: Auslegungslesart für stichtagsübergreifende Dauerverstöße
    (Beginn vor dem 25. 6. 2023, Fortdauer am oder nach dem 25. 6. 2023). -/
inductive LesartDauerverstossArt22Abs3 where
  /-- Zeitabschnittsweise Lesart (Art. 22 Abs. 3 Satz 1 „erfolgt sind“): Bei einem vor dem
      25. 6. 2023 begonnenen und darüber hinaus fortdauernden Dauerverstoß greift Art. 16 für den
      ab dem 25. 6. 2023 fortdauernden Verstoßteil (`.ja`); nur der Vor-Stichtags-Teil bleibt auf
      Satz 2 verwiesen. -/
  | abschnittAbStichtagErfasst
  /-- Strenge Erstbeginn-Lesart (ErwG 66 „entstanden sind“): Ein einheitlicher Dauerverstoß mit
      Beginn vor dem 25. 6. 2023 gilt insgesamt als vor dem Stichtag entstanden, sodass Art. 16
      nicht greift (`.nein`, vorbehaltlich nationaler Altregeln nach Satz 2). -/
  | einheitlicherErstbeginnErwG66
deriving DecidableEq, Repr

/-- Art. 16 Abs. 1–2 i. V. m. Art. 22 Abs. 1 und Abs. 3: Sachverhalt zur Hemmung oder
    Unterbrechung der Verjährungsfristen durch eine anhängige Verbandsklage.
    Unterscheidet punktuelle Einzelverstöße (`verstossBeginn = verstossEnde`) von
    fortdauernden / stichtagsübergreifenden Dauerverstößen (`verstossBeginn < verstossEnde`). -/
structure VerjaehrungsHemmungLageArt16Und22 where
  /-- Art der anhängigen Verbandsklage (sowohl Unterlassung nach Abs. 1 als auch Abhilfe nach
      Abs. 2 lösen Art. 16 aus!). -/
  massnahme : VerbandsklageMassnahmeArt7
  /-- Ist die Verbandsklage tatsächlich anhängig und betrifft sie den betroffenen Verbraucher? -/
  klageAnhaengigUndVerbraucherBetroffen : Bool
  /-- Datum der Klageerhebung (`YYYYMMDD`, maßgeblich für Art. 22 Abs. 1–2). -/
  klageErhebungsDatum : DatumZahl
  /-- Beginn des mutmaßlichen Verstoßes gegen Anhang I (`YYYYMMDD`; bei Einzelverstoß gleich
      `verstossEnde`). -/
  verstossBeginn : DatumZahl
  /-- Ende bzw. Fortdauerstand des mutmaßlichen Verstoßes gegen Anhang I (`YYYYMMDD`; bei
      Einzelverstoß gleich `verstossBeginn`). -/
  verstossEnde : DatumZahl
  /-- Gab es bereits vor dem 25. 6. 2023 eine nationale Vorschrift zur Hemmung oder Unterbrechung
      der Verjährung für Altverstöße (Art. 22 Abs. 3 Satz 2)? -/
  nationaleAltRegelVor25Juni2023Besteht : Bool
deriving DecidableEq, Repr

/-- Art. 16 Abs. 1–2 i. V. m. Art. 22 Abs. 3: Bewirkt die Umsetzungsvorschrift zu **Art. 16**
    (unionsrechtliche Pflichthemmung oder -unterbrechung) die Hemmung/Unterbrechung der
    Verjährung?
    * Voraussetzung 1: Anhängige Verbandsklage (Unterlassung oder Abhilfe) für betroffenen
      Verbraucher.
    * Voraussetzung 2: Klageerhebung ab 25. 6. 2023 (Art. 22 Abs. 1).
    * Voraussetzung 3 (Art. 22 Abs. 3 Satz 1):
      - Vollständig vor dem 25. 6. 2023 abgeschlossener Verstoß (`verstossEnde < 20230625`,
        einschl. punktueller Altverstöße) -> `.nein`.
      - Vollständig ab dem 25. 6. 2023 erfolgter Verstoß (`verstossBeginn ≥ 20230625`) -> `.ja`.
      - Stichtagsübergreifender Dauerverstoß (`verstossBeginn < 20230625 ∧ verstossEnde ≥ 20230625`)
        -> abhängig von `lesart` (`.abschnittAbStichtagErfasst` erfasst den post-`20230625`-Teil
        mit `.ja`, `.einheitlicherErstbeginnErwG66` verneint mit `.nein`).
      - Inkonsistentes Intervall (`verstossEnde < verstossBeginn`) -> `.offen`. -/
def verjaehrungGehemmtDurchArt16Umsetzung
    (lesart : LesartDauerverstossArt22Abs3)
    (v : VerjaehrungsHemmungLageArt16Und22) : Ergebnis :=
  if !v.klageAnhaengigUndVerbraucherBetroffen then .nein
  else if v.klageErhebungsDatum < stichtagAnwendungArt22Und24 then .nein
  else if v.verstossEnde < v.verstossBeginn then .offen
  else if v.verstossEnde < stichtagAnwendungArt22Und24 then .nein
  else if v.verstossBeginn ≥ stichtagAnwendungArt22Und24 then .ja
  else
    match lesart with
    | .abschnittAbStichtagErfasst => .ja
    | .einheitlicherErstbeginnErwG66 => .nein

/-- Art. 16 i. V. m. Art. 22 Abs. 3 Satz 1–2: Gesamtergebnis zur Verjährungshemmung einschließlich
    fortbestehender nationaler Alt-Vorschriften vor dem 25. 6. 2023 (Art. 22 Abs. 3 Satz 2). -/
def verjaehrungGehemmtGesamtArt16Und22Abs3
    (lesart : LesartDauerverstossArt22Abs3)
    (v : VerjaehrungsHemmungLageArt16Und22) : Ergebnis :=
  if !v.klageAnhaengigUndVerbraucherBetroffen then .nein
  else if v.verstossEnde < v.verstossBeginn then .offen
  else if verjaehrungGehemmtDurchArt16Umsetzung lesart v = .ja then .ja
  else if v.verstossBeginn < stichtagAnwendungArt22Und24 &&
          v.nationaleAltRegelVor25Juni2023Besteht then .ja
  else .nein

/-! ## Beweise, beidseitige Stichtagsgrenzen, Interaktions- und Divergenzsätze -/

/-- Art. 10 Abs. 2 Buchst. b: Wettbewerberfinanzierung und Finanzierung durch vom Beklagten
    abhängige Dritte sind bei Abhilfeklagen ausnahmslos verboten (`.nein`), selbst wenn keine
    ungebührliche Beeinflussung nachgewiesen ist. -/
theorem art10Abs2b_wettbewerberUndAbhaengigkeit_absolutVerboten :
    let basis : DrittfinanzierungLageArt10 :=
      { massnahme := .abhilfe
        drittfinanzierungNachNationalemRechtZulaessig := true
        vonDrittemFinanziert := true
        beklagterIstWettbewerberDesFinanzierers := false
        finanziererAbhaengigVomBeklagten := false
        ungebuehrlicheBeeinflussungDurchDritten := some false
        sonstigerInteressenkonfliktOderFokusverlust := some false }
    drittfinanzierungZulaessigArt10 basis = .ja ∧
    drittfinanzierungZulaessigArt10 { basis with beklagterIstWettbewerberDesFinanzierers := true } = .nein ∧
    drittfinanzierungZulaessigArt10 { basis with finanziererAbhaengigVomBeklagten := true } = .nein ∧
    drittfinanzierungZulaessigArt10 { basis with ungebuehrlicheBeeinflussungDurchDritten := some true } = .nein := by
  decide

/-- Art. 10 Abs. 1 & 3: Konsistenz bei reinen Unterlassungsklagen — sowohl die materielle
    Drittfinanzierungsprüfung (Abs. 1) als auch die Offenlegung der Finanzierungsübersicht (Abs. 3)
    sind für reine Unterlassungsklagen unionsrechtlich nicht geregelt (`.offen`), während bei
    Abhilfeklagen begründete Zweifel die Prüfung auslösen (`.ja`). -/
theorem art10Abs3_unterlassung_offen_konsistentMitArt10Abs1 :
    pruefungFinanzierungsuebersichtZulaessigArt10Abs3 .unterlassung true = .offen ∧
    pruefungFinanzierungsuebersichtZulaessigArt10Abs3 .unterlassung false = .offen ∧
    pruefungFinanzierungsuebersichtZulaessigArt10Abs3 .abhilfe true = .ja ∧
    pruefungFinanzierungsuebersichtZulaessigArt10Abs3 .abhilfe false = .nein := by
  decide

/-- **Zentrales Lücken- und Interaktionstheorem (Art. 10 vs. Art. 4 Abs. 3 Buchst. e, Abs. 4–5 &
    Abs. 7):**
    Art. 10 gilt ausschließlich für **Abhilfeklagen** (`abhilfe`, `unterlassungUndAbhilfeKombiniert`),
    nicht für reine **Unterlassungsklagen** (`unterlassung`). Folglich greift
    1. bei einer rein **innerstaatlichen Unterlassungsklage** einer privaten Einrichtung ohne
       Art.-4-Abs.-5-Übertragung **keine** zwingende unionsrechtliche Drittfinanzierungskontrolle;
    2. bei einer **öffentlichen Stelle** nach Art. 4 Abs. 7 („ungeachtet der Absätze 3 und 4“)
       greift Art. 4 Abs. 3 Buchst. e auch bei grenzüberschreitenden Unterlassungsklagen nicht
       (`false`), wohl aber Art. 10 bei Abhilfeklagen (`true`). -/
theorem art10_lueckeBeiInnerstaatlicherUnterlassungsklage :
    zwingendeUnionsrechtlicheFinanzierungskontrolleGreift .innerstaatlich .unterlassung false false = false ∧
    zwingendeUnionsrechtlicheFinanzierungskontrolleGreift .innerstaatlich .abhilfe false false = true ∧
    zwingendeUnionsrechtlicheFinanzierungskontrolleGreift .grenzueberschreitend .unterlassung false false = true ∧
    zwingendeUnionsrechtlicheFinanzierungskontrolleGreift .innerstaatlich .unterlassung false true = true ∧
    zwingendeUnionsrechtlicheFinanzierungskontrolleGreift .grenzueberschreitend .unterlassung true false = false ∧
    zwingendeUnionsrechtlicheFinanzierungskontrolleGreift .grenzueberschreitend .abhilfe true false = true := by
  decide

/-- Art. 10 Abs. 4 Satz 1–2: Unzulässige Drittfinanzierung (z. B. Wettbewerberfinanzierung)
    ermächtigt Gericht oder Behörde zu Abhilfemaßnahmen bis zum Entzug der Klagebefugnis, lässt
    jedoch den Bestand der materiellen Rechte der betroffenen Verbraucher vollständig invariant. -/
theorem art10Abs4_massnahmeUndInvarianzDerVerbraucherrechte
    (materiellesRecht : Option Bool) :
    let wettbewerberFall : DrittfinanzierungLageArt10 :=
      { massnahme := .abhilfe
        drittfinanzierungNachNationalemRechtZulaessig := true
        vonDrittemFinanziert := true
        beklagterIstWettbewerberDesFinanzierers := true
        finanziererAbhaengigVomBeklagten := false
        ungebuehrlicheBeeinflussungDurchDritten := some false
        sonstigerInteressenkonfliktOderFokusverlust := some false }
    gerichtlicheMassnahmeArt10Abs4 wettbewerberFall =
      .ablehnungAenderungOderEntzugKlagebefugnisZulaessig ∧
    materielleVerbraucherrechteFortbestandArt10Abs4 materiellesRecht true =
      materielleVerbraucherrechteFortbestandArt10Abs4 materiellesRecht false := by
  exact ⟨by decide, rfl⟩

/-- **Zentrales Interaktionstheorem (Art. 9 Abs. 2 Opt-out + Art. 11 Abs. 2 Satz 3 & Abs. 4
    Satz 2):**
    Wenn ein Mitgliedstaat im Rahmen von Art. 9 Abs. 2 einen **Opt-out-Mechanismus** wählt, aber
    weder die Unfairness-Prüfungsoption (Art. 11 Abs. 2 Satz 3) noch das individuelle
    Vergleichs-Opt-out (Art. 11 Abs. 4 Satz 2) umsetzt, wird ein im Gerichtsmitgliedstaat
    ansässiger passiver Verbraucher rechtlich an einen **unfairen** (aber vollstreckbaren und
    nicht gegen zwingendes Recht verstoßenden) Vergleich gebunden — selbst wenn er den Vergleich
    ausdrücklich ablehnt! Sobald der Mitgliedstaat eine der beiden Optionen umsetzt, entfällt
    diese Bindung. -/
theorem art11_optOutBindungAnUnfairenVergleich_ohneOptionen :
    let passiverInlaender : VerbraucherBindungLageArt9 :=
      { mechanismus := .optOut
        kombinationNutztOptOutFuerFallgruppe := none
        gerichtsStaat := .NL
        verbraucherAufenthaltsStaat := some .NL
        verbandsklageArt := .innerstaatlich
        willensaeusserung := .stillschweigendPassiv }
    let unfairerVergleichOhneOption : VergleichPruefungLageArt11 :=
      { widerspruchZuZwingendemNationalemRecht := some false
        enthaeltNichtVollstreckbareBedingungen := some false
        vergleichUnfair := some true
        mitgliedstaatErlaubtUnfairnessAblehnungArt11Abs2Satz3 := false }
    let unfairerVergleichMitUnfairnessOption : VergleichPruefungLageArt11 :=
      { unfairerVergleichOhneOption with
        mitgliedstaatErlaubtUnfairnessAblehnungArt11Abs2Satz3 := true }
    let bindungOhneOptOut : VergleichBindungVerbraucherArt11Abs4 :=
      { verbraucherInKlageRepraesentiert := verbraucherGebundenArt9 passiverInlaender
        vergleichBestaetigt := vergleichBestaetigungsfaehigArt11Abs2 unfairerVergleichOhneOption
        mitgliedstaatSiehtVergleichsOptOutVorArt11Abs4Satz2 := false
        verbraucherLehntVergleichAb := true }
    let bindungMitOptOut : VergleichBindungVerbraucherArt11Abs4 :=
      { bindungOhneOptOut with mitgliedstaatSiehtVergleichsOptOutVorArt11Abs4Satz2 := true }
    vergleichBestaetigungsfaehigArt11Abs2 unfairerVergleichOhneOption = .ja ∧
    vergleichBestaetigungsfaehigArt11Abs2 unfairerVergleichMitUnfairnessOption = .nein ∧
    vergleichVerfahrensfolgeArt11 unfairerVergleichMitUnfairnessOption = .verbandsklageverfahrenWirdFortgesetzt ∧
    vergleichBindetVerbraucherArt11Abs4 bindungOhneOptOut = .ja ∧
    vergleichBindetVerbraucherArt11Abs4 bindungMitOptOut = .nein := by
  decide

/-- Art. 11 Abs. 2–3: Widerspruch zu zwingendem nationalem Recht oder Nichtvollstreckbarkeit
    zwingen in jedem Mitgliedstaat (unabhängig von der Unfairness-Option) zur Ablehnung des
    Vergleichs und zur Fortsetzung des Verbandsklageverfahrens. -/
theorem art11Abs2_zwingendeAblehnung_fuehrtZuFortsetzung (opt : Bool) :
    vergleichVerfahrensfolgeArt11 ⟨some true, some false, some false, opt⟩ =
      .verbandsklageverfahrenWirdFortgesetzt ∧
    vergleichVerfahrensfolgeArt11 ⟨some false, some true, some false, opt⟩ =
      .verbandsklageverfahrenWirdFortgesetzt := by
  cases opt <;> decide

/-- Art. 12 Abs. 2–3: Der Kostenschutz des einzelnen Verbrauchers gilt **unabhängig vom
    Prozessausgang** — selbst bei vollständigem Unterliegen der qualifizierten Einrichtung trägt
    der Verbraucher keine Verfahrenskosten, solange kein Vorsatz oder keine Fahrlässigkeit seinerseits
    vorliegt. -/
theorem art12Abs2_kostenschutz_unabhaengig_von_prozessausgang
    (a1 a2 : ProzessAusgangArt12) (vf ermessen : Option Bool) :
    verbraucherTraegtVerfahrenskostenArt12 ⟨a1, vf, ermessen⟩ =
    verbraucherTraegtVerfahrenskostenArt12 ⟨a2, vf, ermessen⟩ := by
  rfl

/-- Art. 12 Abs. 2–3 & Art. 20 Abs. 3: Interaktion zwischen Verfahrenskostenfreiheit, Kann-Ausnahme
    bei Verbraucherverschulden („kann in Ausnahmefällen … verurteilt werden“) und moderater
    Beitrittsgebühr:
    * Schuldloser Verbraucher -> stets `.nein` (selbst bei Unterliegen und `ermessen := some true`).
    * Verschulden ohne geklärte Ausnahmeverurteilung (`none`) -> `.offen` (keine Automatik!).
    * Verschulden mit gerichtlicher Ausnahmeverurteilung (`some true`) -> `.ja`.
    * Moderate Beitrittsgebühr nach Art. 20 Abs. 3 ist nur bei Abhilfeklagen zulässig. -/
theorem art12Abs2_vs_art20Abs3_verfahrenskostenFreiAberBeitrittsgebuehrMoeglich :
    verbraucherTraegtVerfahrenskostenArt12 ⟨.unternehmerObsiegt, some false, some true⟩ = .nein ∧
    verbraucherTraegtVerfahrenskostenArt12 ⟨.unternehmerObsiegt, some true, none⟩ = .offen ∧
    verbraucherTraegtVerfahrenskostenArt12 ⟨.unternehmerObsiegt, some true, some true⟩ = .ja ∧
    verbraucherTraegtVerfahrenskostenArt12 ⟨.unternehmerObsiegt, some true, some false⟩ = .nein ∧
    beitrittsgebuehrZulaessigArt20Abs3 ⟨.abhilfe, true, true, some true⟩ = .ja ∧
    beitrittsgebuehrZulaessigArt20Abs3 ⟨.unterlassung, true, true, some true⟩ = .nein := by
  decide

/-- Art. 22 Abs. 1–2: Beidseitiger allgemeiner Stichtagssatz zum 25. Juni 2023 (`20230625`). -/
theorem art22_stichtag_allgemein (datum : DatumZahl) :
    (datum < 20230625 → bestimmeRegimeArt22 datum = .altesRegimeRL2009_22) ∧
    (datum ≥ 20230625 → bestimmeRegimeArt22 datum = .neuesRegimeRL2020_1828) := by
  unfold bestimmeRegimeArt22 stichtagAnwendungArt22Und24
  constructor
  · intro hlt
    simp [Nat.not_le.mpr hlt]
  · intro hge
    simp [hge]

/-- Art. 22 Abs. 1–2: Konkrete beidseitige Stichtagsgrenzen `20230624` (<), `20230625` (=) und
    `20230626` (>). -/
theorem art22_stichtag_beidseitigeGrenzwerte :
    bestimmeRegimeArt22 20230624 = .altesRegimeRL2009_22 ∧
    bestimmeRegimeArt22 20230625 = .neuesRegimeRL2020_1828 ∧
    bestimmeRegimeArt22 20230626 = .neuesRegimeRL2020_1828 := by
  decide

/-- Art. 16 Abs. 1–2: Sowohl eine anhängige Unterlassungsklage (Abs. 1) als auch eine anhängige
    Abhilfeklage (Abs. 2) hemmen bzw. unterbrechen die Verjährung bei Verstößen ab dem
    25. Juni 2023 (unter beiden Dauerverstoß-Lesarten). -/
theorem art16_unterlassungUndAbhilfe_hemmenBeideAbStichtag
    (lesart : LesartDauerverstossArt22Abs3) :
    verjaehrungGehemmtDurchArt16Umsetzung lesart
      ⟨.unterlassung, true, 20230625, 20230625, 20230625, false⟩ = .ja ∧
    verjaehrungGehemmtDurchArt16Umsetzung lesart
      ⟨.abhilfe, true, 20230625, 20230625, 20230625, false⟩ = .ja ∧
    verjaehrungGehemmtDurchArt16Umsetzung lesart
      ⟨.unterlassungUndAbhilfeKombiniert, true, 20230625, 20230625, 20230625, false⟩ = .ja := by
  cases lesart <;> decide

/-- **Zentrales zeitliches Spaltungstheorem (Art. 22 Abs. 1 vs. Art. 22 Abs. 3 Satz 1–2 i. V. m.
    Art. 2 Abs. 1 Satz 3 und Art. 16):**
    Wird am **25. Juni 2023** (`20230625`) eine Verbandsklage wegen eines einen Tag zuvor — am
    **24. Juni 2023** (`20230624`) — punktuell erfolgten und abgeschlossenen Verstoßes erhoben:
    1. Für die Verbandsklage selbst gilt gemäß **Art. 22 Abs. 1** bereits das **neue Regime der
       RL (EU) 2020/1828** (einschließlich Abhilfeklagen, auch für eingestellte Verstöße nach
       Art. 2 Abs. 1 Satz 3).
    2. Die unionsrechtliche **Verjährungshemmung nach Art. 16** greift jedoch gemäß **Art. 22
       Abs. 3 Satz 1** („lediglich auf Abhilfeansprüche aufgrund von Verstößen …, die am 25. Juni
       2023 oder danach erfolgt sind“) unter **beiden** Lesarten **nicht** (`.nein`)!
    3. Nur wenn bereits vor dem 25. 6. 2023 eine nationale Hemmungs- oder Unterbrechungsregel
       bestand (Art. 22 Abs. 3 Satz 2), bleibt die Verjährung gehemmt (`.ja`).
    4. Bereits einen Tag später beim Verstoßdatum (`20230625`) greift Art. 16 unmittelbar (`.ja`). -/
theorem uebergangsSpaltung_art22Abs1_vs_abs3 (lesart : LesartDauerverstossArt22Abs3) :
    let altverstossOhneAltregel : VerjaehrungsHemmungLageArt16Und22 :=
      { massnahme := .unterlassung
        klageAnhaengigUndVerbraucherBetroffen := true
        klageErhebungsDatum := 20230625
        verstossBeginn := 20230624
        verstossEnde := 20230624
        nationaleAltRegelVor25Juni2023Besteht := false }
    let altverstossMitAltregel : VerjaehrungsHemmungLageArt16Und22 :=
      { altverstossOhneAltregel with nationaleAltRegelVor25Juni2023Besteht := true }
    let neuverstoss : VerjaehrungsHemmungLageArt16Und22 :=
      { altverstossOhneAltregel with verstossBeginn := 20230625, verstossEnde := 20230625 }
    bestimmeRegimeArt22 altverstossOhneAltregel.klageErhebungsDatum = .neuesRegimeRL2020_1828 ∧
    verjaehrungGehemmtDurchArt16Umsetzung lesart altverstossOhneAltregel = .nein ∧
    verjaehrungGehemmtGesamtArt16Und22Abs3 lesart altverstossOhneAltregel = .nein ∧
    verjaehrungGehemmtGesamtArt16Und22Abs3 lesart altverstossMitAltregel = .ja ∧
    verjaehrungGehemmtDurchArt16Umsetzung lesart neuverstoss = .ja := by
  cases lesart <;> decide

/-- Art. 22 Abs. 3 & ErwG 66 — **Dauerverstoß-Divergenzsatz:**
    Bei einem vor dem Stichtag begonnenen und darüber hinaus fortdauernden Dauerverstoß (z. B.
    Beginn `20230101`, Fortdauer bis `20240630`) greift Art. 16 nach der zeitabschnittsweisen
    Lesart (`.abschnittAbStichtagErfasst`) für den ab dem 25. 6. 2023 fortdauernden Teil (`.ja` —
    kein pauschales `.nein`!), während die strenge Erstbeginn-Lesart (`.einheitlicherErstbeginnErwG66`)
    Art. 16 verneint (`.nein`) und auf nationale Altregeln nach Satz 2 verweist. -/
theorem art22Abs3_dauerverstoss_lesartenDivergenz :
    let dauerverstoss : VerjaehrungsHemmungLageArt16Und22 :=
      { massnahme := .abhilfe
        klageAnhaengigUndVerbraucherBetroffen := true
        klageErhebungsDatum := 20240701
        verstossBeginn := 20230101
        verstossEnde := 20240630
        nationaleAltRegelVor25Juni2023Besteht := false }
    let dauerverstossMitAltregel : VerjaehrungsHemmungLageArt16Und22 :=
      { dauerverstoss with nationaleAltRegelVor25Juni2023Besteht := true }
    verjaehrungGehemmtDurchArt16Umsetzung .abschnittAbStichtagErfasst dauerverstoss = .ja ∧
    verjaehrungGehemmtDurchArt16Umsetzung .einheitlicherErstbeginnErwG66 dauerverstoss = .nein ∧
    verjaehrungGehemmtGesamtArt16Und22Abs3 .einheitlicherErstbeginnErwG66 dauerverstossMitAltregel = .ja := by
  decide

/-- Art. 22 Abs. 3: Allgemeiner beidseitiger Grenzwertsatz für punktuelle Einzelverstöße
    (`verstossBeginn = verstossEnde = verstossDatum`) am Stichtag `20230625` bei einer ab dem
    25. 6. 2023 anhängigen Verbandsklage (invariant über beide Dauerverstoß-Lesarten). -/
theorem art22Abs3_verstossDatum_grenzeAllgemein
    (lesart : LesartDauerverstossArt22Abs3)
    (m : VerbandsklageMassnahmeArt7) (klageDatum verstossDatum : DatumZahl)
    (hKlage : klageDatum ≥ 20230625) :
    (verstossDatum < 20230625 →
      verjaehrungGehemmtDurchArt16Umsetzung lesart
        ⟨m, true, klageDatum, verstossDatum, verstossDatum, false⟩ = .nein) ∧
    (verstossDatum ≥ 20230625 →
      verjaehrungGehemmtDurchArt16Umsetzung lesart
        ⟨m, true, klageDatum, verstossDatum, verstossDatum, false⟩ = .ja) := by
  unfold verjaehrungGehemmtDurchArt16Umsetzung stichtagAnwendungArt22Und24
  have hnotK : ¬ (klageDatum < 20230625) := Nat.not_lt.mpr hKlage
  have hnotSelf : ¬ (verstossDatum < verstossDatum) := Nat.lt_irrefl verstossDatum
  constructor
  · intro hlt
    simp [hnotK, hnotSelf, hlt]
  · intro hge
    have hnotV : ¬ (verstossDatum < 20230625) := Nat.not_lt.mpr hge
    simp [hnotK, hnotSelf, hnotV, hge]

/-- Chronologische Ordnung der gesetzlichen Stichtage in Art. 24, Art. 22, Art. 5 Abs. 1 und
    Art. 23 (einschließlich der Trennung zwischen Art. 23 Abs. 1 „Frühestens am 26. Juni 2028“
    und Art. 23 Abs. 3 „Bis zum 26. Juni 2028“). -/
theorem stichtage_chronologischeOrdnung :
    stichtagUmsetzungArt24 < stichtagAnwendungArt22Und24 ∧
    stichtagAnwendungArt22Und24 < fristVerzeichnisMitteilungArt5Abs1 ∧
    fristVerzeichnisMitteilungArt5Abs1 < stichtagErstberichtMitgliedstaatenArt23Abs2 ∧
    stichtagErstberichtMitgliedstaatenArt23Abs2 < fruehestensBewertungKommissionArt23Abs1 ∧
    fruehestensBewertungKommissionArt23Abs1 = spaetestensBerichtBuergerbeauftragterArt23Abs3 := by
  decide

end EuLawLean.Verbandsklagen
