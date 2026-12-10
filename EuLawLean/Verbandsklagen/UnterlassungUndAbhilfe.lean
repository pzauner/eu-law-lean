import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen

/-!
# Verbandsklagen-Richtlinie: Unterlassungs- und Abhilfeentscheidungen, Beweis und Sanktionen (Art. 7–9, 15, 17–19 RL (EU) 2020/1828)

Fassung: Konsolidierte Fassung vom 2. 8. 2026 (`02020L1828-20260802`) der Richtlinie (EU)
2020/1828 über Verbandsklagen zum Schutz der Kollektivinteressen der Verbraucher; ergänzend
Erstfassung ABl. L 409 vom 4. 12. 2020 (`32020L1828`) ausschließlich für Erwägungsgründe
(ErwG 10, 12, 33, 36, 40, 41, 42, 43, 45, 46, 50, 64, 67, 68, 69).

Modelliert:
* **Art. 7 Abs. 4–5:** Mindestrechte auf Klage auf Unterlassungs- und Abhilfeentscheidungen
  (Abs. 4) sowie optionale Bündelung in einer einzigen Verbandsklage bzw. Entscheidung (Abs. 5).
* **Art. 8 Abs. 1–4:** Einstweilige Verfügungen (Abs. 1 Buchst. a) und endgültige
  Unterlassungsentscheidungen (Abs. 1 Buchst. b), Feststellungs- und Veröffentlichungsanordnungen
  als nationale Option bei endgültigen Entscheidungen (Abs. 2; bei einstweiligen Verfügungen
  wegen Art. 1 Abs. 2 Satz 1 unionsrechtlich `.offen`, kein Verbot), zwingende Unabhängigkeit von
  individueller Verbraucher-Willensäußerung, tatsächlichem Verlust oder Schaden einzelner
  Verbraucher (Abs. 3 Buchst. a) sowie Vorsatz oder Fahrlässigkeit des Unternehmers (Abs. 3
  Buchst. b) und mitgliedstaatliche Option einer vorherigen Konsultationspflicht mit harter
  **2-Wochen-Frist (14 Tage)** ab Zugang des Konsultationsersuchens — tatbestandlich
  **beschränkt auf endgültige Unterlassungsentscheidungen nach Abs. 1 Buchst. b**, nicht auf
  einstweilige Verfügungen nach Abs. 1 Buchst. a (Abs. 4).
* **Art. 9 Abs. 1–4, 8 & ErwG 10, 42, 46:** Abhilfeentscheidungen in den sechs beispielhaft
  genannten sowie sonstigen nach Unions- oder nationalem Recht vorgesehenen Formen (Abs. 1;
  DE „in Form von“ enger als EN „such as“ / FR „tels que“), Wahlrecht der Mitgliedstaaten zwischen
  Opt-in, Opt-out und Kombination für im Gerichtsmitgliedstaat ansässige Verbraucher (Abs. 2),
  **zwingendes ausdrückliches Opt-in** ungeachtet Abs. 2 für Verbraucher ohne gewöhnlichen
  Aufenthaltsort im Mitgliedstaat des angerufenen Gerichts oder der Verwaltungsbehörde —
  einschließlich Drittstaatsverbrauchern (`Option Mitgliedstaat := none`) und entkoppelt von der
  Klageart nach Art. 3 Nr. 6–7 (Abs. 3), Sperrwirkung gegen parallele Verbandsklagen und
  Einzelklagen sowie **Verbot der Doppelentschädigung** aus demselben Klagegrund gegen denselben
  Unternehmer (Abs. 4, mit Rückzugsvorbehalt nach ErwG 46), kein vorgeschaltetes gesondertes
  Verstoßfeststellungsverfahren (Abs. 8) sowie **Ausschluss von Strafschadenersatz** nach
  ErwG 10 und 42 (mit ausdrücklicher Abbildung der Operativtext-vs.-Erwägungsgrund-Spannung).
* **Art. 15 & Art. 19:** Beweiswirkung rechtskräftiger Verstoßentscheidungen in Folgeklagen
  (Art. 15) sowie Sanktionen einschl. Geldbußen nach Art. 19 — tatbestandlich beschränkt auf
  Unterlassungsentscheidungen (Art. 8 Abs. 1 und Abs. 2 Buchst. b), Unternehmer-Informationspflichten
  (Art. 13 Abs. 3) und Beweisoffenlegung (Art. 18), ohne Erfassung von Abhilfeentscheidungen nach
  Art. 9.

Nur wörtlich zitiert (nicht eigenständig modelliert):
* **Art. 7 Abs. 1–3, 6–7 & ErwG 12, 36:** Klageerhebung durch benannte Einrichtungen (Abs. 1),
  hinreichende Angaben zu betroffenen Verbrauchern (Abs. 2), Zulässigkeitsprüfung durch Gerichte
  oder Verwaltungsbehörden gemäß Richtlinie und nationalem Recht (Abs. 3; das
  Nichtdiskriminierungsprinzip für grenzüberschreitende Zulässigkeitsvoraussetzungen ergibt sich
  aus ErwG 12), alleinige Parteistellung der qualifizierten Einrichtung bei Nutzenanspruch der
  betroffenen Verbraucher (Abs. 6, ErwG 36) sowie frühe Abweisung offensichtlich unbegründeter
  Klagen (Abs. 7).
* **Art. 9 Abs. 5–7, 9:** Gruppenfestlegung ohne Einzelnennung (Abs. 5), Durchsetzung ohne
  gesonderte Einzelklage (Abs. 6), Inanspruchnahmefristen und nicht abgerufene Abhilfebeträge
  (Abs. 7) sowie Unberührtheit weiterer nicht gegenständlicher Abhilfen (Abs. 9).
* **Art. 17 & Art. 18:** Verfahrensbeschleunigung und summarisches Verfahren bei einstweiligen
  Verfügungen (Art. 17) sowie wechselseitige Anordnung der Beweisoffenlegung (Art. 18).

Lesarten:
* `LesartStrafschadenersatzArt9`: Der Ausschluss von Strafschadenersatz findet sich wörtlich
  **ausschließlich** in den Erwägungsgründen (ErwG 10 und ErwG 42), nicht im operativen Wortlaut
  des Art. 9. `.unionsrechtlichAusgeschlossenGemaessErwG10Und42` verneint Strafschadenersatz im
  Rahmen einer Richtlinien-Verbandsklage verbindlich kraft richtlinienkonformer Auslegung im
  Lichte der ErwG 10 und 42; `.keinOperativesVerbotImArtikeltext` stuft die Frage mangels
  operativer Verbotsnorm in Art. 9 als `.offen` ein (abhängig vom nationalen Recht).

Nicht modelliert:
* Nationale Voraussetzungen der materiellen Anspruchsgrundlagen (Schadensberechnung, Kausalität,
  Verjährungseinzelheiten), die Art. 9 Abs. 1 und Art. 2 Abs. 2 unberührt lassen.
* Konkrete nationale Zwangsvollstreckungs- und Ordnungsgeldverfahren sowie Art. 13 (detaillierte
  Unterrichtungsmodalitäten) und Art. 14 (elektronische Datenbanken).
-/

namespace EuLawLean.Verbandsklagen

open EuLawLean

/-! ## Wörtliche Zitate (`02020L1828-20260802`, Erwägungsgründe aus `32020L1828`) -/

def art7_1_4 : Zitat := zitat "02020L1828-20260802" "Art. 7 Abs. 1–4"
  "Die Mitgliedstaaten stellen sicher, dass die in dieser Richtlinie vorgesehenen Verbandsklagen \
  vor ihren Gerichten oder Verwaltungsbehörden durch nach Artikel 4 benannte qualifizierte \
  Einrichtungen erhoben werden können. (2) Erhebt eine qualifizierte Einrichtung eine \
  Verbandsklage, so macht sie dem Gericht oder der Verwaltungsbehörde gegenüber hinreichende \
  Angaben zu den von der Verbandsklage betroffenen Verbrauchern. (3) Die Gerichte oder \
  Verwaltungsbehörden prüfen die Zulässigkeit einer bestimmten Verbandsklage gemäß dieser \
  Richtlinie und dem nationalen Recht. (4) Die Mitgliedstaaten stellen sicher, dass qualifizierte \
  Einrichtungen berechtigt sind, mindestens auf folgende Maßnahmen zu klagen: a) \
  Unterlassungsentscheidungen; b) Abhilfeentscheidungen."

def art7_5_7 : Zitat := zitat "02020L1828-20260802" "Art. 7 Abs. 5–7"
  "Die Mitgliedstaaten können qualifizierte Einrichtungen dazu berechtigen, die Maßnahmen nach \
  Absatz 4 gegebenenfalls im Rahmen einer einzigen Verbandsklage geltend zu machen. Die \
  Mitgliedstaaten können bestimmen, dass diese Entscheidungen im Rahmen einer Entscheidung \
  zusammengefasst werden können. (6) Die Mitgliedstaaten stellen sicher, dass die Interessen der \
  Verbraucher im Rahmen von Verbandsklagen von qualifizierten Einrichtungen repräsentiert werden \
  und dass diese qualifizierten Einrichtungen die Rechte und Pflichten einer antragstellenden \
  Verfahrenspartei haben. Die von einer Verbandsklage betroffenen Verbraucher sind befugt, den \
  Nutzen aus der in Absatz 4 in Bezug genommenen Maßnahmen ziehen zu können. (7) Die \
  Mitgliedstaaten sorgen dafür, dass Gerichte oder Verwaltungsbehörden offensichtlich unbegründete \
  Klagen in einem möglichst frühen Verfahrensstadium nach dem nationalen Recht abweisen können."

def art8_1_2 : Zitat := zitat "02020L1828-20260802" "Art. 8 Abs. 1–2"
  "Die Mitgliedstaaten stellen sicher, dass es Unterlassungsentscheidungen gemäß Artikel 7 Absatz \
  4 Buchstabe a in folgenden Arten gibt: a) einstweilige Verfügungen zur Beendigung einer Praktik \
  oder gegebenenfalls zum Verbot einer Praktik, sofern diese Praktik als Verstoß gemäß Artikel 2 \
  Absatz 1 betrachtet wird; b) endgültige Entscheidungen zur Beendigung einer Praktik oder \
  gegebenenfalls zum Verbot einer Praktik, sofern diese Praktik einen Verstoß gemäß Artikel 2 \
  Absatz 1 darstellt. (2) Sofern dies im nationalen Recht vorgesehen ist, können Entscheidungen \
  nach Absatz 1 Buchstabe b, Folgendes enthalten: a) eine Entscheidung, mit der festgestellt wird, \
  dass die Praktik einen Verstoß gemäß Artikel 2 Absatz 1 darstellt, und b) die Verpflichtung, die \
  Entscheidung im vollständigen Wortlaut oder in Auszügen in einer vom Gericht oder von der \
  Verwaltungsbehörde für angemessen erachteten Form zu veröffentlichen oder die Verpflichtung, \
  eine berichtigende Erklärung zu veröffentlichen."

def art8_3 : Zitat := zitat "02020L1828-20260802" "Art. 8 Abs. 3"
  "Damit eine qualifizierte Einrichtung eine Unterlassungsentscheidung erwirken kann, müssen \
  einzelne Verbraucher nicht ihren Willen äußern, sich durch diese qualifizierte Einrichtung \
  repräsentieren zu lassen. Die qualifizierte Einrichtung ist nicht verpflichtet folgendes \
  nachzuweisen: a) den tatsächlichen Verlust oder Schaden, der einzelnen von dem gemäß Artikel 2 \
  Absatz 1 genannten Verstoß betroffenen Verbrauchern entstanden ist, oder b) das Vorliegen von \
  Vorsatz oder Fahrlässigkeit beim Unternehmer."

def art8_4 : Zitat := zitat "02020L1828-20260802" "Art. 8 Abs. 4"
  "Die Mitgliedstaaten können in ihrem nationalen Recht Bestimmungen einführen oder beibehalten, \
  aufgrund deren eine qualifizierte Einrichtung Unterlassungsentscheidungen gemäß Absatz 1 \
  Buchstabe b nur beantragen kann, nachdem sie Konsultationen mit dem Unternehmer mit dem Ziel \
  aufgenommen hat, dass dieser den Verstoß gemäß Artikel 2 Absatz 1 beendet. Beendet der \
  Unternehmer den Verstoß nicht innerhalb von zwei Wochen nach Erhalt des Konsultationsersuchens, \
  so kann die qualifizierte Einrichtung unmittelbar eine Verbandsklage auf eine \
  Unterlassungsentscheidung erheben."

/-- Art. 9 Abs. 1–2 — **DE vs. EN/FR:** Wie in Art. 3 Nr. 10 formuliert die deutsche Fassung
    „Abhilfe in Form von“ enger als EN („remedies such as“) und FR („mesures de réparation tels
    que“); der Katalog der sechs Abhilfeformen ist daher nicht abschließend (vgl.
    `AbhilfeForm.sonstigeNachUnionsOderNationalemRecht`). -/
def art9_1_2 : Zitat := zitat "02020L1828-20260802" "Art. 9 Abs. 1–2"
  "Durch eine Abhilfeentscheidung wird der Unternehmer verpflichtet, den betroffenen Verbrauchern, \
  je nach Fall und soweit dies im Unionsrecht oder im nationalen Recht vorgesehen ist, Abhilfe in \
  Form von Schadenersatz, Reparatur, Ersatzleistung, Preisminderung, Vertragsauflösung oder \
  Erstattung des gezahlten Preises zu leisten. (2) Die Mitgliedstaaten legen Vorschriften dazu \
  fest, auf welche Weise und in welchem Stadium einer Verbandsklage auf Abhilfeentscheidungen die \
  einzelnen von einer Verbandsklage betroffenen Verbraucher nach Erhebung der Verbandsklage \
  innerhalb einer angemessenen Frist ausdrücklich oder stillschweigend ihren Willen äußern können, \
  ob sie durch die qualifizierte Einrichtung im Rahmen der Verbandsklage auf Abhilfeentscheidungen \
  repräsentiert werden wollen und an das Ergebnis der Verbandsklage gebunden sein wollen."

def art9_3 : Zitat := zitat "02020L1828-20260802" "Art. 9 Abs. 3"
  "Ungeachtet des Absatzes 2 stellen die Mitgliedstaaten sicher, dass einzelne Verbraucher, die \
  ihren gewöhnlichen Aufenthaltsort nicht in dem Mitgliedstaat des Gerichts oder der \
  Verwaltungsbehörde haben, vor dem beziehungsweise vor der eine Verbandsklage erhoben worden \
  ist, ihren Willen, bei der Klage repräsentiert zu sein, ausdrücklich äußern müssen, damit diese \
  Verbraucher an das Ergebnis des Verbandsklageverfahrens gebunden sind."

def art9_4 : Zitat := zitat "02020L1828-20260802" "Art. 9 Abs. 4"
  "Die Mitgliedstaaten legen Vorschriften fest, um sicherzustellen, dass Verbraucher, die \
  ausdrücklich oder stillschweigend ihren Willen geäußert haben, sich in einer Verbandsklage \
  repräsentieren zu lassen, sich weder in anderen Verbandsklagen dieser Art aus demselben \
  Klagegrund und gegen denselben Unternehmer repräsentieren lassen können, noch die Möglichkeit \
  haben, eine Einzelklage aus demselben Klagegrund und gegen denselben Unternehmer zu erheben. \
  Die Mitgliedstaaten legen ferner Vorschriften fest, um sicherzustellen, dass Verbraucher nicht \
  mehr als einmal eine Entschädigung aus demselben Klagegrund gegen denselben Unternehmer \
  erhalten."

def art9_5_9 : Zitat := zitat "02020L1828-20260802" "Art. 9 Abs. 5–9"
  "Werden in der Abhilfeentscheidung nicht einzelne Verbraucher aufgeführt, die Anspruch auf die \
  in der Abhilfeentscheidung vorgesehene Abhilfe haben, so muss darin zumindest die Gruppe von \
  Verbrauchern festgelegt werden, die Anspruch auf die genannte Abhilfe hat. (6) Die \
  Mitgliedstaaten stellen sicher, dass Verbraucher aufgrund einer Abhilfeentscheidung Anspruch \
  darauf haben, dass ihnen die in diesen Abhilfeentscheidungen vorgesehene Abhilfe zugutekommt, \
  ohne eine gesonderte Klage erheben zu müssen. (7) Die Mitgliedstaaten erlassen Vorschriften oder \
  behalten Vorschriften bei, in denen die Fristen geregelt werden, innerhalb deren der einzelne \
  Verbraucher Abhilfeentscheidungen in Anspruch nehmen kann. Die Mitgliedstaaten können \
  Vorschriften bezüglich der Zweckbestimmung nicht in Anspruch genommener Abhilfebeträge, die \
  während der festgelegten Fristen nicht abgerufen werden, festlegen. (8) Die Mitgliedstaaten \
  stellen sicher, dass für qualifizierte Einrichtungen die Möglichkeit besteht, Verbandsklagen \
  zur Erwirkung von Abhilfeentscheidungen zu erheben, ohne dass ein Gericht oder eine \
  Verwaltungsbehörde vorher in einem gesonderten Verfahren das Vorliegen eines Verstoßes gemäß \
  Artikel 2 Absatz 1 festgestellt haben muss. (9) Die durch Abhilfeentscheidungen im Rahmen einer \
  Verbandsklage gewährte Abhilfe erfolgt unbeschadet etwaiger weiterer den Verbrauchern nach dem \
  Unionsrecht oder dem nationalen Recht zustehenden Abhilfe, die nicht Gegenstand der \
  Verbandsklage war."

def art15_beweiswirkung : Zitat := zitat "02020L1828-20260802" "Art. 15"
  "Die Mitgliedstaaten stellen sicher, dass die rechtskräftige Entscheidung eines Gerichts oder \
  einer Verwaltungsbehörde eines Mitgliedstaats über das Vorliegen eines Verstoßes zum Schaden \
  der Kollektivinteressen der Verbraucher von allen Parteien als Beweismittel gemäß dem \
  nationalen Recht über die Beweismittelwürdigung im Rahmen anderer Klagen vor ihren nationalen \
  Gerichten oder Verwaltungsbehörden, mit denen Abhilfeentscheidungen gegen denselben \
  Unternehmer wegen derselben Praktik angestrebt werden, vorgelegt werden kann."

def art17_beschleunigung : Zitat := zitat "02020L1828-20260802" "Art. 17"
  "Die Mitgliedstaaten stellen sicher, dass Verbandsklagen zur Erwirkung von \
  Unterlassungsentscheidungen nach Artikel 8 zügig behandelt werden. (2) Verbandsklagen zur \
  Erwirkung von Unterlassungsentscheidungen nach Artikel 8 Absatz 1 Buchstabe a werden \
  gegebenenfalls im Rahmen eines summarischen Verfahrens behandelt."

def art18_offenlegung : Zitat := zitat "02020L1828-20260802" "Art. 18"
  "Die Mitgliedstaaten stellen sicher, dass, wenn eine qualifizierte Einrichtung alle unter \
  zumutbarem Aufwand zugänglichen Beweismittel vorgelegt hat, die zur Stützung einer \
  Verbandsklage ausreichen, und darauf hingewiesen hat, dass zusätzliche Beweismittel der \
  Verfügung des Beklagten oder eines Dritten unterliegen, auf Antrag dieser qualifizierten \
  Einrichtung das Gericht oder die Verwaltungsbehörde nach Maßgabe der nationalen \
  Verfahrensvorschriften anordnen kann, dass diese Beweismittel vorbehaltlich der geltenden \
  unionsrechtlichen und nationalen Vorschriften über Vertraulichkeit und Verhältnismäßigkeit vom \
  Beklagten oder dem Dritten offengelegt werden. Die Mitgliedstaaten stellen sicher, dass auf \
  Antrag des Beklagten das Gericht oder die Verwaltungsbehörde im Einklang mit dem nationalen \
  Verfahrensrecht ebenfalls anordnen kann, dass die qualifizierte Einrichtung oder Dritte \
  einschlägige Beweismittel offenlegen."

def art19_sanktionen : Zitat := zitat "02020L1828-20260802" "Art. 19"
  "Die Mitgliedstaaten erlassen Vorschriften über Sanktionen, die im Falle der Nichteinhaltung \
  oder der Nichtbefolgung des Folgenden zu verhängen sind: a) Unterlassungsentscheidungen nach \
  Artikel 8 Absatz 1 oder Artikel 8 Absatz 2 Buchstabe b oder b) Pflichten gemäß Artikel 13 \
  Absatz 3 und Artikel 18. Die Mitgliedstaaten ergreifen alle Maßnahmen, die erforderlich sind, \
  um zu gewährleisten, dass diese Vorschriften angewendet werden. Die vorgesehenen Sanktionen \
  müssen wirksam, verhältnismäßig und abschreckend sein. (2) Die Mitgliedstaaten stellen sicher, \
  dass Sanktionen unter anderem in Form von Geldbußen verhängt werden können."

def erwg10_strafschadenersatz : Zitat := zitat "32020L1828" "ErwG 10"
  "Um den Missbrauch von Verbandsklagen zu verhindern, sollte die Gewährung von \
  Strafschadenersatz vermieden werden und Vorschriften zu bestimmten Verfahrensaspekten, wie der \
  Benennung und der Finanzierung qualifizierter Einrichtungen, festgelegt werden."

def erwg12_nichtdiskriminierung : Zitat := zitat "32020L1828" "ErwG 12"
  "Gemäß dem Grundsatz der Nichtdiskriminierung sollten die für konkrete grenzüberschreitende \
  Verbandsklagen erforderlichen Zulässigkeitsvoraussetzungen nicht von den Voraussetzungen \
  abweichen, die für entsprechende innerstaatliche Verbandsklagen gelten."

def erwg36_keineParteistellungVerbraucher : Zitat := zitat "32020L1828" "ErwG 36"
  "Die Mitgliedstaaten sollten einzelnen von der Klage betroffenen Verbrauchern bestimmte Rechte \
  im Rahmen der Verbandsklage zuerkennen können, aber diese einzelnen Verbraucher sollten keine \
  antragstellenden Verfahrensparteien sein."

def erwg42_strafschadenersatz : Zitat := zitat "32020L1828" "ErwG 42"
  "Eine Verbandsklage auf Abhilfe nach dieser Richtlinie sollte nur erhoben werden können, wenn \
  das Unionsrecht oder das nationale Recht diese materiellen Rechte vorsieht. Diese Richtlinie \
  sollte es nicht ermöglichen, dem zuwiderhandelnden Unternehmer nach nationalem Recht \
  Strafschadenersatz aufzuerlegen."

def erwg43_optInOptOut : Zitat := zitat "32020L1828" "ErwG 43"
  "Um ihre eigenen Rechtstraditionen bestmöglich zu berücksichtigen, sollten die Mitgliedstaaten \
  einen Opt-in- oder einen Opt-out-Mechanismus oder eine Kombination beider Möglichkeiten \
  vorsehen."

def erwg46_rueckzugAusnahme : Zitat := zitat "32020L1828" "ErwG 46"
  "Dies sollte jedoch nicht gelten, wenn ein Verbraucher, der ausdrücklich oder stillschweigend \
  seinen Willen geäußert hat, bei einer Verbandsklage auf Abhilfe repräsentiert zu werden, sich \
  im Einklang mit den nationalen Rechtsvorschriften zu einem späteren Zeitpunkt aus dieser \
  Verbandsklage zurückzieht, zum Beispiel wenn er zu einem späteren Zeitpunkt einen Vergleich \
  ablehnt."

/-! ## Art. 7 und Art. 8: Klagearten, Unterlassungsentscheidungen und Konsultationsfrist -/

/-- Art. 7 Abs. 4: Typ der begehrten Verbandsklage-Maßnahme. -/
inductive VerbandsklageMassnahmeArt7 where
  | unterlassung
  | abhilfe
  | unterlassungUndAbhilfeKombiniert
deriving DecidableEq, Repr

/-- Art. 7 Abs. 4–5: Muss ein Mitgliedstaat die jeweilige Maßnahme im Rahmen einer Verbandsklage
    ermöglichen? Einzelne Klagen auf Unterlassung oder Abhilfe sind zwingend (Abs. 4); die
    Bündelung beider in einer einzigen Klage ist eine mitgliedstaatliche Option (Abs. 5). -/
def massnahmeZulaessigArt7
    (massnahme : VerbandsklageMassnahmeArt7)
    (mitgliedstaatErlaubtBuendelungArt7Abs5 : Bool) : Ergebnis :=
  match massnahme with
  | .unterlassung => .ja
  | .abhilfe => .ja
  | .unterlassungUndAbhilfeKombiniert =>
    if mitgliedstaatErlaubtBuendelungArt7Abs5 then .ja else .nein

/-- Art. 8 Abs. 1: Art der begehrten Unterlassungsentscheidung. -/
inductive UnterlassungsArtArt8 where
  /-- Abs. 1 Buchst. a: Einstweilige Verfügung zur Beendigung oder zum Verbot. -/
  | einstweiligeVerfuegung
  /-- Abs. 1 Buchst. b: Endgültige Entscheidung zur Beendigung oder zum Verbot. -/
  | endgueltigeEntscheidung
deriving DecidableEq, Repr

/-- Art. 8 Abs. 4: Höchstdauer der mitgliedstaatlich vorschreibbaren vorherigen Konsultationsfrist
    vor Erhebung einer endgültigen Unterlassungsklage (2 Wochen = 14 Tage ab Erhalt des
    Konsultationsersuchens). -/
def konsultationsFristTageArt8Abs4 : Nat := 14

/-- Art. 8 Abs. 1–4: Sachverhalt zur Erhebung und Erwirkung einer Unterlassungsentscheidung. -/
structure UnterlassungsLageArt8 where
  /-- Einstweilige Verfügung (Abs. 1 Buchst. a) oder endgültige Entscheidung (Abs. 1 Buchst. b). -/
  unterlassungsArt : UnterlassungsArtArt8
  /-- Stellt die Praktik einen Verstoß nach Art. 2 Abs. 1 dar (bzw. wird als solcher betrachtet)? -/
  verstossArt2Abs1 : Ergebnis
  /-- Haben einzelne Verbraucher ihren Willen geäußert, repräsentiert zu werden?
      (Nach Art. 8 Abs. 3 Satz 1 NICHT erforderlich!) -/
  einzelneVerbraucherWillensaeusserung : Bool
  /-- Ist ein tatsächlicher Verlust oder Schaden einzelner Verbraucher nachgewiesen?
      (Nach Art. 8 Abs. 3 Buchst. a NICHT erforderlich!) -/
  tatsaechlicherVerlustOderSchadenNachgewiesen : Bool
  /-- Ist Vorsatz oder Fahrlässigkeit beim Unternehmer nachgewiesen?
      (Nach Art. 8 Abs. 3 Buchst. b NICHT erforderlich!) -/
  vorsatzOderFahrlaessigkeitNachgewiesen : Bool
  /-- Sieht das nationale Recht eine vorherige Konsultationspflicht nach Art. 8 Abs. 4 vor? -/
  nationaleKonsultationspflichtArt8Abs4 : Bool
  /-- Wurde ein Konsultationsersuchen an den Unternehmer gerichtet? -/
  konsultationsersuchenZugegangen : Bool
  /-- Hat der Unternehmer den Verstoß bereits beendet? -/
  verstossDurchUnternehmerBeendet : Bool
  /-- Anzahl vollständig abgelaufener Tage seit Zugang des Konsultationsersuchens beim
      Unternehmer (`≥ 14` bedeutet: 2 Wochen ohne Beendigung abgelaufen -> unmittelbare Klage). -/
  tageSeitZugangKonsultationsersuchen : Nat
deriving DecidableEq, Repr

/-- Art. 8 Abs. 4 i. V. m. Art. 2 Abs. 1 Satz 3: Ist die vorherige Konsultationspflicht erfüllt
    bzw. nicht anwendbar?
    * Bei **einstweiligen Verfügungen** (Abs. 1 Buchst. a) greift Art. 8 Abs. 4 **niemals**
      (Wortlaut bezieht sich ausdrücklich nur auf „Absatz 1 Buchstabe b“).
    * Ohne nationale Konsultationspflicht ist eine Konsultation niemals erforderlich (`.ja`).
    * Bei nationaler Konsultationspflicht für endgültige Entscheidungen (Abs. 1 Buchst. b):
      - ohne zugegangenes Konsultationsersuchen -> `.nein`;
      - bei fortdauerndem Verstoß vor Ablauf von 14 Tagen (`< 14`) -> `.nein`;
      - bei fortdauerndem Verstoß ab Ablauf von 14 Tagen (`≥ 14`) -> `.ja` (unmittelbare Klage);
      - beendet der Unternehmer den Verstoß auf das Ersuchen hin, entfällt das automatische
        Klagerecht aus Art. 8 Abs. 4 Satz 2, während Art. 2 Abs. 1 Satz 3 und ErwG 40 Klagen wegen
        eingestellter Verstöße (Wiederholungsgefahr / Feststellung nach Abs. 2 Buchst. a) nicht
        generell ausschließen -> ehrlich `.offen`. -/
def konsultationsVoraussetzungErfuelltArt8Abs4 (u : UnterlassungsLageArt8) : Ergebnis :=
  match u.unterlassungsArt with
  | .einstweiligeVerfuegung => .ja
  | .endgueltigeEntscheidung =>
    if !u.nationaleKonsultationspflichtArt8Abs4 then .ja
    else if !u.konsultationsersuchenZugegangen then .nein
    else if u.verstossDurchUnternehmerBeendet then .offen
    else if u.tageSeitZugangKonsultationsersuchen ≥ konsultationsFristTageArt8Abs4 then .ja
    else .nein

/-- Art. 8 Abs. 1, 3 und 4: Darf die qualifizierte Einrichtung die Unterlassungsentscheidung
    unmittelbar beantragen und erwirken?
    Weder Verbraucher-Willensäußerung noch Schaden noch Verschulden (Vorsatz/Fahrlässigkeit)
    dürfen verlangt werden (Art. 8 Abs. 3). -/
def unterlassungsEntscheidungZulaessigArt8 (u : UnterlassungsLageArt8) : Ergebnis :=
  ergebnisUnd (konsultationsVoraussetzungErfuelltArt8Abs4 u) u.verstossArt2Abs1

/-- Art. 8 Abs. 2 i. V. m. Art. 1 Abs. 2 Satz 1: Sind Nebenanordnungen (Feststellung des Verstoßes
    Buchst. a; Veröffentlichung oder berichtigende Erklärung Buchst. b) unionsrechtlich ausdrücklich
    gedeckt?
    * Ohne nationale Rechtsgrundlage -> `.nein` („Sofern dies im nationalen Recht vorgesehen ist“).
    * Bei **endgültigen** Unterlassungsentscheidungen (Abs. 1 Buchst. b) mit nationaler Grundlage
      -> `.ja` (ausdrücklich durch Art. 8 Abs. 2 vorgesehen).
    * Bei **einstweiligen Verfügungen** (Abs. 1 Buchst. a) mit nationaler Grundlage -> `.offen`
      (Art. 8 Abs. 2 regelt Nebenanordnungen nur für Abs. 1 Buchst. b, **verbietet** jedoch
      weitergehende nationale einstweilige Verfahrensmittel gemäß Art. 1 Abs. 2 Satz 1 nicht!). -/
def nebenanordnungZulaessigArt8Abs2
    (art : UnterlassungsArtArt8) (imNationalenRechtVorgesehen : Bool) : Ergebnis :=
  if !imNationalenRechtVorgesehen then .nein
  else match art with
    | .endgueltigeEntscheidung => .ja
    | .einstweiligeVerfuegung => .offen

/-! ## Art. 9: Abhilfeentscheidungen, Opt-in/Opt-out, Doppelentschädigung und Strafschadenersatz -/

/-- Art. 9 Abs. 2 & ErwG 43: Mitgliedstaatlich gewählter Repräsentationsmechanismus für im
    Gerichtsmitgliedstaat ansässige Verbraucher. -/
inductive BeteiligungsMechanismusArt9 where
  | optIn
  | optOut
  | kombinationOptInUndOptOut
deriving DecidableEq, Repr

/-- Art. 9 Abs. 2–3: Verhalten bzw. Willensäußerung eines einzelnen betroffenen Verbrauchers
    innerhalb der angemessenen Frist nach Klageerhebung. -/
inductive VerbraucherWillensaeusserungArt9 where
  /-- Ausdrückliche Erklärung, repräsentiert und gebunden werden zu wollen (Opt-in). -/
  | ausdruecklichBeigetreten
  /-- Keine ausdrückliche Erklärung (Schweigen / Passivität innerhalb der Frist). -/
  | stillschweigendPassiv
  /-- Ausdrückliche Erklärung, NICHT repräsentiert werden zu wollen (Opt-out). -/
  | ausdruecklichAusgetreten
deriving DecidableEq, Repr

/-- Art. 9 Abs. 2–3: Sachverhalt zur Bindung eines einzelnen Verbrauchers an das Ergebnis einer
    Verbandsklage auf Abhilfeentscheidungen. -/
structure VerbraucherBindungLageArt9 where
  /-- Vom Mitgliedstaat des Gerichts oder der Behörde nach Art. 9 Abs. 2 gewählter Mechanismus. -/
  mechanismus : BeteiligungsMechanismusArt9
  /-- Bei Kombinationsmodell: gilt für die konkrete Fallgruppe im Gerichtsstaat Opt-out? -/
  kombinationNutztOptOutFuerFallgruppe : Option Bool
  /-- Mitgliedstaat des angerufenen Gerichts oder der angerufenen Verwaltungsbehörde. -/
  gerichtsStaat : Mitgliedstaat
  /-- Gewöhnlicher Aufenthaltsort des einzelnen Verbrauchers: `some ms` für einen
      EU-Mitgliedstaat `ms`, `none` für einen Drittstaat außerhalb der EU (löst ebenfalls
      zwingendes Opt-in nach Art. 9 Abs. 3 aus!). -/
  verbraucherAufenthaltsStaat : Option Mitgliedstaat
  /-- Art der Verbandsklage nach Art. 3 Nr. 6–7 (für Art. 9 Abs. 3 bewusst NICHT maßgeblich!). -/
  verbandsklageArt : VerbandsklageArt
  /-- Willensäußerung des einzelnen Verbrauchers innerhalb der Frist. -/
  willensaeusserung : VerbraucherWillensaeusserungArt9
deriving DecidableEq, Repr

/-- Art. 9 Abs. 2 und Abs. 3: Ist der einzelne Verbraucher wirksam in der Abhilfeklage
    repräsentiert und an deren Ergebnis gebunden?
    * **Ausdrücklicher Austritt (`ausdruecklichAusgetreten`)** -> stets `.nein`.
    * **Ausdrücklicher Beitritt (`ausdruecklichBeigetreten`)** -> stets `.ja`.
    * **Stillschweigende Passivität (`stillschweigendPassiv`)**:
      - Hat der Verbraucher seinen gewöhnlichen Aufenthaltsort **nicht** im Gerichtsmitgliedstaat
        (`verbraucherAufenthaltsStaat ≠ some gerichtsStaat` — d. h. anderer EU-Mitgliedstaat oder
        Drittstaat `none`), greift zwingend **Art. 9 Abs. 3**: ungeachtet des nationalen
        Mechanismus (selbst bei `.optOut`!) -> stets `.nein`!
      - Hat der Verbraucher seinen gewöhnlichen Aufenthaltsort **im** Gerichtsmitgliedstaat
        (`verbraucherAufenthaltsStaat = some gerichtsStaat`), entscheidet der nationale Mechanismus
        nach **Art. 9 Abs. 2**: `.optIn` -> `.nein`, `.optOut` -> `.ja`,
        `.kombinationOptInUndOptOut` -> `optionBoolZuErgebnis`. -/
def verbraucherGebundenArt9 (l : VerbraucherBindungLageArt9) : Ergebnis :=
  match l.willensaeusserung with
  | .ausdruecklichBeigetreten => .ja
  | .ausdruecklichAusgetreten => .nein
  | .stillschweigendPassiv =>
    if l.verbraucherAufenthaltsStaat != some l.gerichtsStaat then
      -- Art. 9 Abs. 3: Zwingendes ausdrückliches Opt-in für auswärtige und Drittstaatsverbraucher!
      .nein
    else
      match l.mechanismus with
      | .optIn => .nein
      | .optOut => .ja
      | .kombinationOptInUndOptOut =>
        optionBoolZuErgebnis l.kombinationNutztOptOutFuerFallgruppe

/-- Art. 9 Abs. 4 & ErwG 46: Sachverhalt zur Sperrwirkung gegen parallele Klagen und zum Verbot
    der Doppelentschädigung. -/
structure DoppelklageUndEntschaedigungLageArt9Abs4 where
  /-- Ist der Verbraucher in einer ersten Verbandsklage wirksam repräsentiert (ausdrücklich oder
      stillschweigend nach Art. 9 Abs. 2–3)? -/
  inErsterVerbandsklageRepraesentiert : Bool
  /-- Hat sich der Verbraucher später rechtmäßig nach nationalem Recht aus dieser Verbandsklage
      zurückgezogen (z. B. durch Ablehnung eines Vergleichs, ErwG 46)? -/
  spaeterRechtmaessigZurueckgezogenErwG46 : Bool
  /-- Betrifft die zweite Klage bzw. Entschädigung denselben Klagegrund und denselben
      Unternehmer? -/
  derselbeKlagegrundUndUnternehmer : Bool
  /-- Hat der Verbraucher bereits einmal eine Entschädigung aus demselben Klagegrund gegen
      denselben Unternehmer erhalten? -/
  bereitsEntschaedigungErhalten : Bool
deriving DecidableEq, Repr

/-- Art. 9 Abs. 4 Satz 1 & ErwG 46: Ist eine weitere Beteiligung an einer anderen Verbandsklage
    oder eine Einzelklage des Verbrauchers zulässig?
    Bei fortbestehender Repräsentation in einer Verbandsklage aus demselben Klagegrund gegen
    denselben Unternehmer -> `.nein`; nach rechtmäßigem Rückzug (ErwG 46) oder bei anderem
    Klagegrund/Unternehmer -> `.ja` (sofern keine Doppelentschädigung). -/
def weitereKlageZulaessigArt9Abs4 (l : DoppelklageUndEntschaedigungLageArt9Abs4) : Ergebnis :=
  if l.derselbeKlagegrundUndUnternehmer &&
     l.inErsterVerbandsklageRepraesentiert &&
     !l.spaeterRechtmaessigZurueckgezogenErwG46 then
    .nein
  else .ja

/-- Art. 9 Abs. 4 Satz 2: Darf der Verbraucher eine erneute Entschädigung aus demselben
    Klagegrund gegen denselben Unternehmer erhalten?
    Niemals (`.nein`), auch nicht nach einem Rückzug nach ErwG 46! -/
def erneuteEntschaedigungZulaessigArt9Abs4 (l : DoppelklageUndEntschaedigungLageArt9Abs4) :
    Ergebnis :=
  if l.derselbeKlagegrundUndUnternehmer && l.bereitsEntschaedigungErhalten then .nein
  else .ja

/-- Art. 9 Abs. 1 i. V. m. ErwG 10 und ErwG 42: Offene Auslegungsdimension zum Ausschluss von
    Strafschadenersatz (`punitive damages`).
    Das Verbot von Strafschadenersatz steht wörtlich in ErwG 10 und ErwG 42, findet sich jedoch
    nicht als eigenständige Verbotsklausel im operativen Text des Art. 9. -/
inductive LesartStrafschadenersatzArt9 where
  /-- Richtlinienkonforme Auslegung anhand ErwG 10 und ErwG 42: Im Rahmen einer Verbandsklage nach
      RL (EU) 2020/1828 darf kein Strafschadenersatz auferlegt werden. -/
  | unionsrechtlichAusgeschlossenGemaessErwG10Und42
  /-- Strenge Operativtext-Lesart: Da Art. 9 Abs. 1 keinen ausdrücklichen Ausschluss von
      Strafschadenersatz enthält, bleibt die Bindungswirkung der bloßen Erwägungsgründe gegenüber
      nationalem Recht offen. -/
  | keinOperativesVerbotImArtikeltext
deriving DecidableEq, Repr

/-- Art. 9 Abs. 1, 8 & ErwG 10, 42: Ist die beantragte Abhilfeentscheidung unionsrechtlich
    statthaft?
    * Vorausgesetzt ist ein materieller Abhilfeanspruch nach Unions- oder nationalem Recht (Abs. 1,
      ErwG 42).
    * Ein vorheriges gesondertes Verstoßfeststellungsverfahren darf **nicht** verlangt werden
      (Art. 9 Abs. 8).
    * Bei Begehren von Strafschadenersatz divergieren die Lesarten (`.nein` vs. `.offen`). -/
structure AbhilfeBegehrenLageArt9 where
  abhilfeForm : AbhilfeForm
  materiellesRechtSiehtAbhilfeVor : Option Bool
  begehrtStrafschadenersatz : Bool
  vorherigeGesonderteVerstossfeststellungVorhanden : Bool
deriving DecidableEq, Repr

/-- Art. 9 Abs. 1, 8 & ErwG 10, 42: Prüft die Statthaftigkeit einer Abhilfeentscheidung. -/
def abhilfeBegehrenStatthaftArt9
    (lesart : LesartStrafschadenersatzArt9)
    (a : AbhilfeBegehrenLageArt9) : Ergebnis :=
  if a.begehrtStrafschadenersatz then
    match lesart with
    | .unionsrechtlichAusgeschlossenGemaessErwG10Und42 => .nein
    | .keinOperativesVerbotImArtikeltext => .offen
  else
    optionBoolZuErgebnis a.materiellesRechtSiehtAbhilfeVor

/-! ## Art. 15, Art. 17, Art. 18 und Art. 19: Beweiswirkung, Eile, Offenlegung und Sanktionen -/

/-- Art. 15: Sachverhalt zur Vorlage einer rechtskräftigen Verstoßentscheidung als Beweismittel
    in einer nachfolgenden Abhilfeklage. -/
structure FolgeklageBeweisLageArt15 where
  entscheidungRechtskraeftig : Bool
  betrifftVorliegenEinesVerstosses : Bool
  derselbeUnternehmerUndDieselbePraktik : Bool
deriving DecidableEq, Repr

/-- Art. 15: Muss das nationale Recht allen Parteien ermöglichen, die rechtskräftige
    Verstoßentscheidung als Beweismittel vorzulegen (vorbehaltlich nationaler Beweiswürdigung)? -/
def rechtskraeftigeEntscheidungAlsBeweismittelVorlegbarArt15 (f : FolgeklageBeweisLageArt15) :
    Ergebnis :=
  if f.entscheidungRechtskraeftig &&
     f.betrifftVorliegenEinesVerstosses &&
     f.derselbeUnternehmerUndDieselbePraktik then .ja
  else .nein

/-- Art. 19 Abs. 1: Pflichten, deren Nichtbefolgung zwingend mit wirksamen, verhältnismäßigen und
    abschreckenden Sanktionen (einschl. Geldbußen nach Abs. 2) zu bewehren ist. -/
inductive PflichtKategorieArt19 where
  /-- Art. 8 Abs. 1 (einstweilige oder endgültige Unterlassungsentscheidung). -/
  | unterlassungsentscheidungArt8Abs1
  /-- Art. 8 Abs. 2 Buchst. b (Veröffentlichung oder berichtigende Erklärung). -/
  | veroeffentlichungOderBerichtigungArt8Abs2b
  /-- Art. 13 Abs. 3 (Unterrichtung der Verbraucher durch den Unternehmer). -/
  | unternehmerInformationArt13Abs3
  /-- Art. 18 (Anordnung zur Offenlegung von Beweismitteln). -/
  | beweisoffenlegungArt18
  /-- Art. 9 (Abhilfeentscheidung — nicht im Katalog des Art. 19 Abs. 1 genannt!). -/
  | abhilfeentscheidungArt9
deriving DecidableEq, Repr

/-- Art. 19 Abs. 1–2: Verlangt die Richtlinie zwingend Sanktionen (einschl. Geldbußen) bei
    Nichtbefolgung der jeweiligen Pflicht? -/
def sanktionspflichtArt19 : PflichtKategorieArt19 → Bool
  | .unterlassungsentscheidungArt8Abs1 => true
  | .veroeffentlichungOderBerichtigungArt8Abs2b => true
  | .unternehmerInformationArt13Abs3 => true
  | .beweisoffenlegungArt18 => true
  | .abhilfeentscheidungArt9 => false

/-! ## Beweise, beidseitige Grenzwerte, Invarianz- und Divergenzsätze -/

/-- Art. 8 Abs. 3: Bei Unterlassungsentscheidungen sind Verbraucher-Willensäußerung, Nachweis
    eines tatsächlichen Verlusts/Schadens einzelner Verbraucher (Buchst. a) und Nachweis von
    Vorsatz oder Fahrlässigkeit beim Unternehmer (Buchst. b) vollständig unerheblich! -/
theorem art8Abs3_unabhaengig_von_willeSchadenVerschulden
    (u : UnterlassungsLageArt8) (w1 w2 s1 s2 v1 v2 : Bool) :
    unterlassungsEntscheidungZulaessigArt8
      { u with
        einzelneVerbraucherWillensaeusserung := w1
        tatsaechlicherVerlustOderSchadenNachgewiesen := s1
        vorsatzOderFahrlaessigkeitNachgewiesen := v1 } =
    unterlassungsEntscheidungZulaessigArt8
      { u with
        einzelneVerbraucherWillensaeusserung := w2
        tatsaechlicherVerlustOderSchadenNachgewiesen := s2
        vorsatzOderFahrlaessigkeitNachgewiesen := v2 } := by
  rfl

/-- Konkreter Muster-Sachverhalt einer endgültigen Unterlassungsklage mit nationaler
    Konsultationspflicht (Art. 8 Abs. 4) ohne Schaden- oder Verschuldensnachweis (Art. 8 Abs. 3). -/
def musterUnterlassungMitKonsultation (art : UnterlassungsArtArt8) (tage : Nat) :
    UnterlassungsLageArt8 where
  unterlassungsArt := art
  verstossArt2Abs1 := .ja
  einzelneVerbraucherWillensaeusserung := false
  tatsaechlicherVerlustOderSchadenNachgewiesen := false
  vorsatzOderFahrlaessigkeitNachgewiesen := false
  nationaleKonsultationspflichtArt8Abs4 := true
  konsultationsersuchenZugegangen := true
  verstossDurchUnternehmerBeendet := false
  tageSeitZugangKonsultationsersuchen := tage

/-- Art. 8 Abs. 4: Beidseitiger allgemeiner Grenzwertsatz zur 2-Wochen-Konsultationsfrist (14 Tage)
    bei endgültigen Unterlassungsentscheidungen:
    * `< 14` Tage nach Zugang: Konsultationsfrist läuft noch -> `.nein`.
    * `≥ 14` Tage ohne Beendigung: unmittelbare Klage zulässig -> `.ja`. -/
theorem art8Abs4_zweiWochenFrist_allgemein (tage : Nat) :
    (tage < 14 →
      unterlassungsEntscheidungZulaessigArt8
        (musterUnterlassungMitKonsultation .endgueltigeEntscheidung tage) = .nein) ∧
    (tage ≥ 14 →
      unterlassungsEntscheidungZulaessigArt8
        (musterUnterlassungMitKonsultation .endgueltigeEntscheidung tage) = .ja) := by
  constructor
  · intro hlt
    unfold unterlassungsEntscheidungZulaessigArt8 konsultationsVoraussetzungErfuelltArt8Abs4
      musterUnterlassungMitKonsultation konsultationsFristTageArt8Abs4
    have hnot : ¬ (tage ≥ 14) := by omega
    simp [hnot, ergebnisUnd]
  · intro hge
    unfold unterlassungsEntscheidungZulaessigArt8 konsultationsVoraussetzungErfuelltArt8Abs4
      musterUnterlassungMitKonsultation konsultationsFristTageArt8Abs4
    simp [hge, ergebnisUnd]

/-- Art. 8 Abs. 4: Konkrete beidseitige Grenzwerte `13` (< 14), `14` (= 14) und `15` (> 14) Tage
    für endgültige Unterlassungsklagen sowie sofortige Zulässigkeit einer einstweiligen Verfügung
    selbst bei Tag `0` (weil Art. 8 Abs. 4 nur Abs. 1 Buchst. b erfasst!). -/
theorem art8Abs4_beidseitigeGrenzwerte_und_einstweiligeFrei :
    unterlassungsEntscheidungZulaessigArt8
      (musterUnterlassungMitKonsultation .endgueltigeEntscheidung 13) = .nein ∧
    unterlassungsEntscheidungZulaessigArt8
      (musterUnterlassungMitKonsultation .endgueltigeEntscheidung 14) = .ja ∧
    unterlassungsEntscheidungZulaessigArt8
      (musterUnterlassungMitKonsultation .endgueltigeEntscheidung 15) = .ja ∧
    unterlassungsEntscheidungZulaessigArt8
      (musterUnterlassungMitKonsultation .einstweiligeVerfuegung 0) = .ja := by
  decide

/-- Art. 8 Abs. 4: Auch ohne jedes Konsultationsersuchen sperrt eine nationale
    Konsultationspflicht niemals eine einstweilige Verfügung nach Abs. 1 Buchst. a. -/
theorem einstweiligeVerfuegung_nieDurchKonsultationGesperrt (u : UnterlassungsLageArt8)
    (hart : u.unterlassungsArt = .einstweiligeVerfuegung) :
    unterlassungsEntscheidungZulaessigArt8 u = u.verstossArt2Abs1 := by
  unfold unterlassungsEntscheidungZulaessigArt8 konsultationsVoraussetzungErfuelltArt8Abs4
  rw [hart]
  cases u.verstossArt2Abs1 <;> rfl

/-- Art. 8 Abs. 4 vs. Art. 2 Abs. 1 Satz 3: Beendet der Unternehmer den Verstoß auf das
    Konsultationsersuchen hin, entfällt das automatische Klagerecht (Ergebnis `.offen` wegen
    möglichen Feststellungs- bzw. Wiederholungsgefahrinteresses nach Art. 2 Abs. 1 Satz 3). -/
theorem art8Abs4_beendigungNachKonsultation_fuehrtZuOffen :
    unterlassungsEntscheidungZulaessigArt8
      { musterUnterlassungMitKonsultation .endgueltigeEntscheidung 10 with
        verstossDurchUnternehmerBeendet := true } = .offen := by
  decide

/-- Art. 8 Abs. 2 i. V. m. Art. 1 Abs. 2 Satz 1: Bei endgültigen Unterlassungsentscheidungen mit
    nationaler Grundlage sind Nebenanordnungen ausdrücklich zulässig (`.ja`), bei einstweiligen
    Verfügungen mit nationaler Grundlage unionsrechtlich `.offen` (kein Verbot weitergehender
    nationaler Verfahrensmittel nach Art. 1 Abs. 2 Satz 1), ohne nationale Grundlage stets `.nein`. -/
theorem art8Abs2_nebenanordnung_endgueltigVsEinstweilig :
    nebenanordnungZulaessigArt8Abs2 .endgueltigeEntscheidung true = .ja ∧
    nebenanordnungZulaessigArt8Abs2 .endgueltigeEntscheidung false = .nein ∧
    nebenanordnungZulaessigArt8Abs2 .einstweiligeVerfuegung true = .offen ∧
    nebenanordnungZulaessigArt8Abs2 .einstweiligeVerfuegung false = .nein := by
  decide

/-- **Zentrales Theorem zu Art. 9 Abs. 3 (zwingendes Opt-in für auswärtige und
    Drittstaatsverbraucher):**
    Hat ein Verbraucher seinen gewöhnlichen Aufenthaltsort **nicht** im Mitgliedstaat des
    angerufenen Gerichts oder der Verwaltungsbehörde
    (`verbraucherAufenthaltsStaat ≠ some gerichtsStaat` — gleich ob in einem anderen
    EU-Mitgliedstaat oder in einem Drittstaat `none`), so bindet stillschweigende Passivität ihn
    **niemals** — selbst dann nicht, wenn der Gerichtsmitgliedstaat nach Art. 9 Abs. 2 ein reines
    Opt-out-System gewählt hat und es sich um eine innerstaatliche Verbandsklage handelt! -/
theorem art9Abs3_stillschweigendBindetNieAuswaertigeVerbraucher
    (l : VerbraucherBindungLageArt9)
    (hAuswaertig : l.verbraucherAufenthaltsStaat ≠ some l.gerichtsStaat)
    (hPassiv : l.willensaeusserung = .stillschweigendPassiv) :
    verbraucherGebundenArt9 l = .nein := by
  unfold verbraucherGebundenArt9
  simp [hPassiv, hAuswaertig]

/-- Art. 9 Abs. 2 vs. Abs. 3: Vollständige Entkopplung der Wohnsitz-Opt-in-Pflicht (Art. 9 Abs. 3)
    von der Klageart (Art. 3 Nr. 6–7): Die Bindung hängt ausschließlich vom Verhältnis zwischen
    `verbraucherAufenthaltsStaat` und `some gerichtsStaat` ab, nicht von `verbandsklageArt`. -/
theorem art9_bindung_unabhaengig_von_verbandsklageArt
    (l : VerbraucherBindungLageArt9) (k1 k2 : VerbandsklageArt) :
    verbraucherGebundenArt9 { l with verbandsklageArt := k1 } =
    verbraucherGebundenArt9 { l with verbandsklageArt := k2 } := by
  rfl

/-- Art. 9 Abs. 2 vs. Abs. 3: Konkrete Divergenz im Opt-out-Gerichtsstaat (`NL`):
    Ein in `NL` ansässiger passiver Verbraucher ist gebunden (`.ja`), ein in `DE` oder in einem
    Drittstaat (`none`) ansässiger passiver Verbraucher hingegen nicht (`.nein`), sondern erst bei
    ausdrücklichem Opt-in (`.ja`). -/
theorem art9Abs2_vs_abs3_optOutDivergenzInlandVsAusland :
    let nlVerbraucherPassiv : VerbraucherBindungLageArt9 :=
      { mechanismus := .optOut
        kombinationNutztOptOutFuerFallgruppe := none
        gerichtsStaat := .NL
        verbraucherAufenthaltsStaat := some .NL
        verbandsklageArt := .innerstaatlich
        willensaeusserung := .stillschweigendPassiv }
    let deVerbraucherPassiv : VerbraucherBindungLageArt9 :=
      { nlVerbraucherPassiv with verbraucherAufenthaltsStaat := some .DE }
    let deVerbraucherOptIn : VerbraucherBindungLageArt9 :=
      { deVerbraucherPassiv with willensaeusserung := .ausdruecklichBeigetreten }
    let drittstaatVerbraucherPassiv : VerbraucherBindungLageArt9 :=
      { nlVerbraucherPassiv with verbraucherAufenthaltsStaat := none }
    let drittstaatVerbraucherOptIn : VerbraucherBindungLageArt9 :=
      { drittstaatVerbraucherPassiv with willensaeusserung := .ausdruecklichBeigetreten }
    verbraucherGebundenArt9 nlVerbraucherPassiv = .ja ∧
    verbraucherGebundenArt9 deVerbraucherPassiv = .nein ∧
    verbraucherGebundenArt9 deVerbraucherOptIn = .ja ∧
    verbraucherGebundenArt9 drittstaatVerbraucherPassiv = .nein ∧
    verbraucherGebundenArt9 drittstaatVerbraucherOptIn = .ja := by
  decide

/-- Art. 9 Abs. 2–3: Erschöpfungssatz für alle Kombinationen von Willensäußerung, Mechanismus und
    Ansässigkeit (einschl. Drittstaatsverbrauchern `none`): Ein ausdrücklicher Austritt führt immer
    zu `.nein`, ein ausdrücklicher Beitritt immer zu `.ja`, und eine stillschweigende Bindung
    (`.ja`) ist **ausschließlich** bei Ansässigkeit im Gerichtsmitgliedstaat
    (`verbraucherAufenthaltsStaat = some gerichtsStaat`) möglich. -/
theorem art9_bindung_erschoepfend (l : VerbraucherBindungLageArt9) :
    verbraucherGebundenArt9 { l with willensaeusserung := .ausdruecklichBeigetreten } = .ja ∧
    verbraucherGebundenArt9 { l with willensaeusserung := .ausdruecklichAusgetreten } = .nein ∧
    (l.willensaeusserung = .stillschweigendPassiv →
      verbraucherGebundenArt9 l = .ja →
      l.verbraucherAufenthaltsStaat = some l.gerichtsStaat) := by
  refine ⟨rfl, rfl, ?_⟩
  intro hPassiv hJa
  by_cases hEq : l.verbraucherAufenthaltsStaat = some l.gerichtsStaat
  · exact hEq
  · have hNein := art9Abs3_stillschweigendBindetNieAuswaertigeVerbraucher l hEq hPassiv
    rw [hNein] at hJa
    cases hJa

/-- Art. 9 Abs. 4 & ErwG 46:
    1. Fortbestehende Repräsentation sperrt jede weitere Verbands- oder Einzelklage aus demselben
       Klagegrund gegen denselben Unternehmer (`.nein`).
    2. Rechtmäßiger späterer Rückzug (ErwG 46) öffnet zwar den Klageweg wieder (`.ja`),
       **durchbricht aber niemals das Verbot der Doppelentschädigung** (Art. 9 Abs. 4 Satz 2). -/
theorem art9Abs4_sperrwirkungUndDoppelentschaedigungsverbot :
    let reprAktiv : DoppelklageUndEntschaedigungLageArt9Abs4 :=
      { inErsterVerbandsklageRepraesentiert := true
        spaeterRechtmaessigZurueckgezogenErwG46 := false
        derselbeKlagegrundUndUnternehmer := true
        bereitsEntschaedigungErhalten := false }
    let nachRueckzugMitEntschaedigung : DoppelklageUndEntschaedigungLageArt9Abs4 :=
      { reprAktiv with
        spaeterRechtmaessigZurueckgezogenErwG46 := true
        bereitsEntschaedigungErhalten := true }
    weitereKlageZulaessigArt9Abs4 reprAktiv = .nein ∧
    weitereKlageZulaessigArt9Abs4 nachRueckzugMitEntschaedigung = .ja ∧
    erneuteEntschaedigungZulaessigArt9Abs4 nachRueckzugMitEntschaedigung = .nein := by
  decide

/-- Art. 9 Abs. 8: Eine Abhilfeklage erfordert niemals ein vorheriges gesondertes
    Verstoßfeststellungsverfahren (Invarianz hinsichtlich
    `vorherigeGesonderteVerstossfeststellungVorhanden`). -/
theorem art9Abs8_keinVorherigesFeststellungsverfahren
    (lesart : LesartStrafschadenersatzArt9) (a : AbhilfeBegehrenLageArt9) (v1 v2 : Bool) :
    abhilfeBegehrenStatthaftArt9 lesart
      { a with vorherigeGesonderteVerstossfeststellungVorhanden := v1 } =
    abhilfeBegehrenStatthaftArt9 lesart
      { a with vorherigeGesonderteVerstossfeststellungVorhanden := v2 } := by
  rfl

/-- Art. 9 Abs. 1 vs. ErwG 10/42: Lesarten-Divergenz beim Strafschadenersatz (`.nein` nach
    ErwG 10/42 vs. `.offen` nach bloßem Operativtext) bei vollständiger Übereinstimmung für
    kompensatorischen Schadenersatz sowie sonstige im Unions- oder nationalen Recht vorgesehene
    Abhilfen (EN „such as“ / FR „tels que“). -/
theorem art9_strafschadenersatz_lesartenDivergenz :
    let kompensatorisch : AbhilfeBegehrenLageArt9 :=
      { abhilfeForm := .schadenersatz
        materiellesRechtSiehtAbhilfeVor := some true
        begehrtStrafschadenersatz := false
        vorherigeGesonderteVerstossfeststellungVorhanden := false }
    let sonstigeAbhilfe : AbhilfeBegehrenLageArt9 :=
      { kompensatorisch with abhilfeForm := .sonstigeNachUnionsOderNationalemRecht }
    let strafschaden : AbhilfeBegehrenLageArt9 :=
      { kompensatorisch with begehrtStrafschadenersatz := true }
    abhilfeBegehrenStatthaftArt9 .unionsrechtlichAusgeschlossenGemaessErwG10Und42 kompensatorisch = .ja ∧
    abhilfeBegehrenStatthaftArt9 .keinOperativesVerbotImArtikeltext kompensatorisch = .ja ∧
    abhilfeBegehrenStatthaftArt9 .unionsrechtlichAusgeschlossenGemaessErwG10Und42 sonstigeAbhilfe = .ja ∧
    abhilfeBegehrenStatthaftArt9 .unionsrechtlichAusgeschlossenGemaessErwG10Und42 strafschaden = .nein ∧
    abhilfeBegehrenStatthaftArt9 .keinOperativesVerbotImArtikeltext strafschaden = .offen := by
  decide

/-- Art. 19 Abs. 1: Die unionsrechtliche Sanktionspflicht (einschl. Geldbußen) erfasst
    Unterlassungsentscheidungen, Informationspflichten und Beweisoffenlegung, **nicht** hingegen
    die Nichtbefolgung von Abhilfeentscheidungen nach Art. 9. -/
theorem art19_sanktionen_asymmetrieUnterlassungVsAbhilfe :
    sanktionspflichtArt19 .unterlassungsentscheidungArt8Abs1 = true ∧
    sanktionspflichtArt19 .veroeffentlichungOderBerichtigungArt8Abs2b = true ∧
    sanktionspflichtArt19 .unternehmerInformationArt13Abs3 = true ∧
    sanktionspflichtArt19 .beweisoffenlegungArt18 = true ∧
    sanktionspflichtArt19 .abhilfeentscheidungArt9 = false := by
  decide

end EuLawLean.Verbandsklagen
