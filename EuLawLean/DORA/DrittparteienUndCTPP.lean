import EuLawLean.DORA.RisikoUndVorfallmeldung

/-!
# DORA: Resilienztests, IKT-Drittparteienrisiko, CTPP-Überwachung und Sanktionen (Art. 24–33, 35, 42, 50–52, 54 VO (EU) 2022/2554)

Rechtsakt: Verordnung (EU) 2022/2554 (Digital Operational Resilience Act / DORA), konsolidierte
Fassung vom 27. 12. 2022 inkl. Berichtigung ABl. L 90822 vom 19. 12. 2024 (`02022R2554-20221227`;
Erwägungsgründe aus der Amtsblatt-Erstfassung `32022R2554`).

Modelliert:
* **Art. 24–27 (Testen der digitalen operationalen Resilienz)**:
  - Basistests (Art. 24–25): umfassendes Testprogramm und mindestens **jährliche** Prüfung aller
    IKT-Systeme zur Unterstützung kritischer oder wichtiger Funktionen (Art. 24 Abs. 6) für alle
    Finanzunternehmen **außer Kleinstunternehmen**; für Kleinstunternehmen stattdessen
    risikobasiert-strategische Tests ohne Jahreszwang (Art. 25 Abs. 3); zusätzliche
    Schwachstellenbewertung vor Einsatz oder Wiedereinsatz für Zentralverwahrer und zentrale
    Gegenparteien (Art. 25 Abs. 2).
  - Bedrohungsorientierte Penetrationstests **TLPT** (Art. 26–27): gesetzlicher Ausschluss sowohl
    für **Kleinstunternehmen** als auch für **Art.-16-Abs.-1-UAbs.-1-Institute** (Art. 26 Abs. 1
    Satz 1); Pflicht nur für behördlich ermittelte Finanzunternehmen im Regelturnus von **mindestens
    alle 3 Jahre** (`36` Monate, behördlich anpassbar); Prüferregeln nach Art. 26 Abs. 8 und Art. 27
    (ausschließlich externe Prüfer für bedeutende Kreditinstitute nach SSM; interne Prüfer sonst
    nur unter den drei kumulativen Voraussetzungen des Art. 27 Abs. 2 und mit externem Prüfer
    mindestens bei jedem dritten Test); gebündelte TLPT (Art. 26 Abs. 4) unter Beibehaltung der
    vollen Eigenverantwortung (Art. 26 Abs. 3, Abs. 7 UAbs. 2); redaktioneller Fehlverweis in
    Art. 26 Abs. 11 Buchst. a (`Absatz 8 Unterabsatz 2` statt `Unterabsatz 3`).
* **Art. 28–30 (IKT-Drittparteienrisiko und zwingende Vertragsbestandteile)**:
  - Unabdingbare volle Eigenverantwortung des Finanzunternehmens trotz Auslagerung (Art. 28 Abs. 1
    Buchst. a); Befreiung von der IKT-Drittparteienstrategie (Art. 28 Abs. 2) für Art.-16-Institute
    und Kleinstunternehmen; Informationsregister für alle Finanzunternehmen mit Trennung kritischer
    oder wichtiger Funktionen und jährlichem Behördenbericht (Art. 28 Abs. 3); redaktionelle
    ITS-vs.-RTS-Unstimmigkeit in Art. 28 Abs. 9 UAbs. 1 Satz 2; vier zwingende Kündigungsrechte
    (Art. 28 Abs. 7 Buchst. a–d); Ausstiegsstrategien ausschließlich bei kritischen oder wichtigen
    Funktionen (Art. 28 Abs. 8).
  - Zwingende Vertragsbestandteile: **9 Basiselemente nach Art. 30 Abs. 2 Buchst. a–i** für alle
    IKT-Dienstleistungsverträge gegenüber **6 verschärften Pflichten nach Art. 30 Abs. 3 Buchst.
    a–f** bei Unterstützung kritischer oder wichtiger Funktionen, einschließlich des
    **Kleinstunternehmens-Privilegs in Art. 30 Abs. 3 UAbs. 2** zur Übertragung der Audit- und
    Inspektionsrechte auf einen vom Drittdienstleister benannten unabhängigen Dritten.
* **Art. 31–33, 35 und 42 (Kritische IKT-Drittdienstleister — CTPP — und Überwachungsrahmen)**:
  - Einstufung durch die ESA anhand der 4 Kriterien des Art. 31 Abs. 2 erst nach Erlass des
    delegierten Rechtsakts der Kommission (Art. 31 Abs. 6–7); die **4 gesetzlichen Ausnahmen des
    Art. 31 Abs. 8 Ziff. i–iv** (Finanzunternehmen als IKT-Anbieter, Eurosystem-Überwachung nach
    Art. 127 Abs. 2 AEUV, gruppeninterne IKT-Dienstleister sowie **rein nationale
    IKT-Drittdienstleister** in nur einem Mitgliedstaat); freiwilliger Einstufungsantrag mit
    6-Monats-Entscheidungsfrist (Art. 31 Abs. 11); **Drittlands-CTPP-Tochtergesellschaftspflicht
    binnen 12 Monaten** als Verwendungsverbot zu Lasten der EU-Finanzunternehmen (Art. 31 Abs. 12).
  - **Durchsetzungsasymmetrie und Zwangsgelddeckel (Art. 35 Abs. 1, 6–11 vs. Art. 42)**: Das
    tägliche Zwangsgeld der federführenden ESA (**bis zu 1 % des durchschnittlichen weltweiten
    Tagesumsatzes im Vorjahr**, für **höchstens 6 Monate**, erst nach mindestens **30
    Kalendertagen** ab Mitteilung und vorheriger Anhörung — rechnerisch begrenzt auf maximal ca.
    `0,504 %` des weltweiten Jahresumsatzes!) ist **ausschließlich** für Befugnisse nach Art. 35
    Abs. 1 **Buchst. a, b oder c** (Auskunft, Untersuchung, Inspektion, Abhilfebericht) zulässig,
    **nicht** für inhaltliche Empfehlungen nach **Buchst. d**! Dort greifen lediglich öffentliche
    Bekanntmachung (Art. 42 Abs. 2) und als letztes Mittel die indirekte behördliche Anordnung an
    die **Finanzunternehmen**, die CTPP-Verträge auszusetzen oder zu kündigen (Art. 42 Abs. 4, 6).
* **Art. 50–52 und 54 (Verwaltungsrechtliche Sanktionen, Abhilfemaßnahmen und Strafrechtsvorbehalt)**:
  - Mindestkatalog der Befugnisse nach Art. 50 Abs. 4 Buchst. a–e und Organverantwortlichkeit nach
    nationalem Recht (Art. 50 Abs. 5); **völliges Fehlen harmonisierter EU-Bußgeldobergrenzen**
    (weder Euro-Betrag noch Umsatzprozentsatz) für Finanzunternehmen in Art. 50–51 — markanter
    Kontrast zu DSGVO Art. 83, AI Act Art. 99, CRA Art. 64 und DORA Art. 35 Abs. 8;
    **mitgliedstaatlicher Strafrechts-Opt-out nach Art. 52 Abs. 1**, wonach Mitgliedstaaten auf
    verwaltungsrechtliche Sanktionen und Abhilfemaßnahmen vollständig verzichten können; sowie die
    **5-Jahres-Höchstdauer** für öffentliche Bekanntmachungen nach Art. 54 Abs. 6.

Lesarten:
* `LesartArt26Abs11Verweis` zum redaktionellen Fehlverweis in Art. 26 Abs. 11 Buchst. a
  („die für die Zwecke der Anwendung von Absatz 8 Unterabsatz 2 herangezogenen Kriterien“ —
  Unterabsatz 2 regelt allein die externe Prüferpflicht bedeutender Kreditinstitute; die
  Ermittlungskriterien stehen in Unterabsatz 3): `wortlautUabs2Fehlverweis` vs.
  `korrigiertAufUabs3Kriterien`.

Nicht modelliert:
* Quantitative Schwellenwerte des delegierten Rechtsakts der Kommission nach Art. 31 Abs. 6
  (Delegierte VO (EU) 2024/1502) sowie Gebührenformeln nach Art. 43 Abs. 2.
* Verfahrenseinzelheiten der gemeinsamen Untersuchungsteams (Art. 40), der Drittlands-Inspektionen
  (Art. 36) und der internationalen Verwaltungsvereinbarungen (Art. 44).
* Konkrete mitgliedstaatliche Bußgeldtatbestände und Strafvorschriften zur Umsetzung von Art. 50–52
  (nationale Bußgeldhöhe bleibt daher im Unionsrechtsmodell ehrlich `.offen`).
-/

namespace EuLawLean.DORA

open EuLawLean

/-! ## Wörtliche Zitate (`02022R2554-20221227`, ErwG aus `32022R2554`) -/

def art24_1 : Zitat := zitat "02022R2554-20221227" "Art. 24 Abs. 1"
  "erstellen, pflegen und überprüfen Finanzunternehmen, die keine Kleinstunternehmen sind, unter \
  Berücksichtigung der in Artikel 4 Absatz 2 aufgeführten Kriterien ein solides und umfassendes \
  Programm für das Testen der digitalen operationalen Resilienz als integraler Bestandteil des in \
  Artikel 6 genannten IKT-Risikomanagementrahmens."

def art24_6 : Zitat := zitat "02022R2554-20221227" "Art. 24 Abs. 6"
  "Finanzunternehmen, die keine Kleinstunternehmen sind, stellen sicher, dass bei allen \
  IKT-Systemen und -Anwendungen, die kritische oder wichtige Funktionen unterstützen, mindestens \
  einmal jährlich angemessene Tests durchgeführt werden."

def art25_2 : Zitat := zitat "02022R2554-20221227" "Art. 25 Abs. 2"
  "Zentralverwahrer und zentrale Gegenparteien führen Schwachstellenbewertungen durch, bevor \
  Anwendungen und Infrastrukturkomponenten sowie IKT-Dienstleistungen, die kritische oder wichtige \
  Funktionen des Finanzunternehmens unterstützen, eingesetzt oder wieder eingesetzt werden."

def art25_3 : Zitat := zitat "02022R2554-20221227" "Art. 25 Abs. 3"
  "Kleinstunternehmen führen die in Absatz 1 genannten Tests durch, indem sie einen risikobasierten \
  Ansatz mit einer strategischen Planung für IKT-Tests kombinieren"

def art26_1 : Zitat := zitat "02022R2554-20221227" "Art. 26 Abs. 1"
  "Gemäß Absatz 8 Unterabsatz 3 des vorliegenden Artikels ermittelte Finanzunternehmen, bei denen \
  es sich weder um die in Artikel 16 Absatz 1 Unterabsatz 1 genannten Unternehmen noch um \
  Kleinstunternehmen handelt, führen mindestens alle drei Jahre anhand von TLPT erweiterte Tests \
  durch. Auf der Grundlage des Risikoprofils des Finanzunternehmens und unter Berücksichtigung der \
  betrieblichen Gegebenheiten kann die zuständige Behörde das Finanzunternehmen erforderlichenfalls \
  auffordern, die Häufigkeit dieser Tests zu verringern oder zu erhöhen."

def art26_3 : Zitat := zitat "02022R2554-20221227" "Art. 26 Abs. 3"
  "Sind IKT-Drittdienstleister in das Spektrum der TLPT einbezogen, ergreift das Finanzunternehmen \
  alle erforderlichen Maßnahmen und Vorkehrungen, um die Einbindung dieser IKT-Drittdienstleister \
  in die TLPT sicherzustellen, und trägt jederzeit die volle Verantwortung für die Gewährleistung \
  der Einhaltung dieser Verordnung."

def art26_7_uabs2 : Zitat := zitat "02022R2554-20221227" "Art. 26 Abs. 7 UAbs. 2"
  "Unbeschadet einer solchen Bescheinigung bleiben Finanzunternehmen jederzeit in vollem Umfang für \
  die Auswirkungen der in Absatz 4 genannten Tests verantwortlich."

def art26_8_uabs1_2 : Zitat := zitat "02022R2554-20221227" "Art. 26 Abs. 8 UAbs. 1–2"
  "Finanzunternehmen beauftragen Tester für die Zwecke der Durchführung von TLPT gemäß Artikel 27. \
  Ziehen Finanzunternehmen für die Zwecke der Durchführung von TLPT interne Tester heran, so \
  beauftragen sie für jeden dritten Test einen externen Tester. Kreditinstitute, die gemäß \
  Artikel 6 Absatz 4 der Verordnung (EU) Nr. 1024/2013 als bedeutend eingestuft wurden, ziehen nur \
  externe Tester gemäß Artikel 27 Absatz 1 Buchstaben a bis e heran."

def art26_11_a : Zitat := zitat "02022R2554-20221227" "Art. 26 Abs. 11 Buchst. a"
  "die für die Zwecke der Anwendung von Absatz 8 Unterabsatz 2 herangezogenen Kriterien;"

def art27_2 : Zitat := zitat "02022R2554-20221227" "Art. 27 Abs. 2"
  "Beim Einsatz interner Tester gewährleisten Finanzunternehmen, dass neben den Anforderungen in \
  Absatz 1 auch folgende Bedingungen erfüllt sind: a) der Einsatz wurde von der jeweils zuständigen \
  Behörde oder von der gemäß Artikel 26 Absätze 9 und 10 benannten einzigen staatlichen Behörde \
  genehmigt; b) die jeweils zuständige Behörde hat überprüft, dass das Finanzunternehmen über \
  ausreichende Ressourcen verfügt und sichergestellt hat, dass während der Konzeptions- und \
  Durchführungsphase der Tests keine Interessenkonflikte entstehen; und c) der Anbieter von \
  Bedrohungsanalysen gehört nicht dem Finanzunternehmen an."

def art28_1_a : Zitat := zitat "02022R2554-20221227" "Art. 28 Abs. 1 Buchst. a"
  "Finanzunternehmen, die vertragliche Vereinbarungen über die Nutzung von IKT-Dienstleistungen für \
  die Ausübung ihrer Geschäftstätigkeit getroffen haben, bleiben jederzeit in vollem Umfang für die \
  Einhaltung und Erfüllung aller Verpflichtungen nach dieser Verordnung und nach dem anwendbaren \
  Finanzdienstleistungsrecht verantwortlich."

def art28_2_satz1 : Zitat := zitat "02022R2554-20221227" "Art. 28 Abs. 2 Satz 1"
  "Finanzinstitute, bei denen es sich weder um die in Artikel 16 Absatz 1 Unterabsatz 1 genannten \
  Unternehmen noch um Kleinstunternehmen handelt, beschließen im Rahmen ihres \
  IKT-Risikomanagementrahmens eine Strategie für das IKT-Drittparteienrisiko und überprüfen diese \
  regelmäßig, wobei gegebenenfalls die in Artikel 6 Absatz 9 genannte Strategie zur Nutzung \
  mehrerer Anbieter Berücksichtigung findet."

def art28_3_uabs1 : Zitat := zitat "02022R2554-20221227" "Art. 28 Abs. 3 UAbs. 1"
  "Finanzunternehmen führen und aktualisieren im Rahmen ihres IKT-Risikomanagementrahmens auf \
  Unternehmensebene sowie auf teilkonsolidierter und konsolidierter Ebene ein Informationsregister, \
  das sich auf alle vertraglichen Vereinbarungen über die Nutzung von durch IKT-Drittdienstleister \
  bereitgestellten IKT-Dienstleistungen bezieht."

def art28_7 : Zitat := zitat "02022R2554-20221227" "Art. 28 Abs. 7"
  "Finanzunternehmen stellen sicher, dass vertragliche Vereinbarungen über die Nutzung von \
  IKT-Dienstleistungen gekündigt werden können, wenn einer der folgenden Umstände vorliegt: a) ein \
  erheblicher Verstoß des IKT-Drittdienstleisters gegen geltende Gesetze, sonstige Vorschriften \
  oder Vertragsbedingungen; b) Umstände, die im Laufe der Überwachung des IKT-Drittparteienrisikos \
  festgestellt wurden und die als geeignet eingeschätzt werden, die Wahrnehmung der im Rahmen der \
  vertraglichen Vereinbarung vorgesehenen Funktionen zu beeinträchtigen, einschließlich \
  wesentlicher Änderungen, die sich auf die Vereinbarung oder die Verhältnisse des \
  IKT-Drittdienstleisters auswirken; c) nachweisliche Schwächen des IKT-Drittdienstleisters in \
  Bezug auf sein allgemeines IKT-Risikomanagement und insbesondere bei der Art und Weise, in der er \
  die Verfügbarkeit, Authentizität, Sicherheit und Vertraulichkeit von Daten gewährleistet, \
  unabhängig davon, ob es sich um personenbezogene oder anderweitig sensible Daten oder nicht \
  personenbezogene Daten handelt; d) die zuständige Behörde kann das Finanzunternehmen infolge der \
  Bedingungen der jeweiligen vertraglichen Vereinbarung oder der mit dieser Vereinbarung \
  verbundenen Umstände nicht mehr wirksam beaufsichtigen."

def art28_8_satz1 : Zitat := zitat "02022R2554-20221227" "Art. 28 Abs. 8 Satz 1"
  "Für IKT-Dienstleistungen, die kritische oder wichtige Funktionen unterstützen, richten \
  Finanzunternehmen Ausstiegsstrategien ein."

def art28_9_uabs1 : Zitat := zitat "02022R2554-20221227" "Art. 28 Abs. 9 UAbs. 1"
  "Die ESA erarbeiten über den Gemeinsamen Ausschuss Entwürfe technischer Durchführungsstandards, \
  um die Standardvorlagen für die Zwecke des in Absatz 3 genannten Informationsregisters \
  festzulegen, einschließlich Informationen, die allen vertraglichen Vereinbarungen über die \
  Nutzung von IKT-Dienstleistungen gemein sind. Die ESA übermitteln der Kommission diese Entwürfe \
  technischer Regulierungsstandards bis zum 17. Januar 2024."

def art30_2_eingang : Zitat := zitat "02022R2554-20221227" "Art. 30 Abs. 2"
  "Die vertraglichen Vereinbarungen über die Nutzung von IKT-Dienstleistungen umfassen mindestens \
  folgende Elemente:"

def art30_3_eingang : Zitat := zitat "02022R2554-20221227" "Art. 30 Abs. 3"
  "Die vertraglichen Vereinbarungen über die Nutzung von IKT-Dienstleistungen zur Unterstützung \
  kritischer oder wichtiger Funktionen umfassen zusätzlich zu den in Absatz 2 genannten Elementen \
  mindestens Folgendes:"

def art30_3_uabs2 : Zitat := zitat "02022R2554-20221227" "Art. 30 Abs. 3 UAbs. 2"
  "Abweichend von Buchstabe e können der IKT-Drittdienstleister und das Finanzunternehmen, das ein \
  Kleinstunternehmen ist, vereinbaren, dass die Zugangs-, Inspektions- und Auditrechte des \
  Finanzunternehmens auf einen unabhängigen Dritten übertragen werden können, der vom \
  IKT-Drittdienstleister benannt wird, sowie dass das Finanzunternehmen von diesem Dritten \
  jederzeit Informationen und Gewähr in Bezug auf die Leistung des IKT-Drittdienstleisters \
  verlangen kann."

def art31_7 : Zitat := zitat "02022R2554-20221227" "Art. 31 Abs. 7"
  "Die Einstufung nach Absatz 1 Buchstabe a darf erst angewendet werden, wenn die Kommission einen \
  delegierten Rechtsakt gemäß Absatz 6 erlassen hat."

def art31_8 : Zitat := zitat "02022R2554-20221227" "Art. 31 Abs. 8"
  "Die Einstufung nach Absatz 1 Buchstabe a gilt nicht für: i) Finanzunternehmen, die \
  IKT-Dienstleistungen für andere Finanzunternehmen bereitstellen; ii) IKT-Drittdienstleister, die \
  Überwachungsrahmen unterliegen, die zur Unterstützung der in Artikel 127 Absatz 2 des Vertrags \
  über die Arbeitsweise der Europäischen Union genannten Aufgaben eingerichtet wurden; iii) \
  gruppeninterne IKT-Dienstleister; iv) IKT-Drittdienstleister, die IKT-Dienstleistungen \
  ausschließlich in einem Mitgliedstaat für Finanzunternehmen bereitstellen, die nur in diesem \
  Mitgliedstaat tätig sind."

def art31_11_uabs3 : Zitat := zitat "02022R2554-20221227" "Art. 31 Abs. 11 UAbs. 3"
  "Die in Unterabsatz 2 genannte Entscheidung wird innerhalb von 6 Monaten nach Eingang des Antrags \
  getroffen und dem IKT-Drittdienstleister mitgeteilt."

def art31_12 : Zitat := zitat "02022R2554-20221227" "Art. 31 Abs. 12"
  "Finanzunternehmen dürfen nur dann die Dienstleistungen eines IKT-Drittdienstleisters mit Sitz in \
  einem Drittland in Anspruch nehmen, der gemäß Absatz 1 Buchstabe a als kritisch eingestuft worden \
  ist, wenn er innerhalb von zwölf Monaten nach der Einstufung ein Tochterunternehmen in der Union \
  gegründet hat."

def art32_8 : Zitat := zitat "02022R2554-20221227" "Art. 32 Abs. 8"
  "Die in diesem Abschnitt dargelegten Anforderungen gelten unbeschadet der Anwendung der \
  Richtlinie (EU) 2022/2555 und anderer Überwachungsvorschriften der Union, die für Anbieter von \
  Cloud-Computing-Diensten gelten."

def art35_6 : Zitat := zitat "02022R2554-20221227" "Art. 35 Abs. 6"
  "Bei vollständiger oder teilweiser Nichteinhaltung der Maßnahmen, die infolge der Ausübung der \
  Befugnisse gemäß Absatz 1 Buchstaben a, b oder c zu ergreifen sind, und nach Ablauf einer Frist \
  von mindestens 30 Kalendertagen ab dem Tag, an dem der kritische IKT-Drittdienstleister eine \
  Mitteilung über die betreffenden Maßnahmen erhalten hat, erlässt die federführende \
  Überwachungsbehörde eine Entscheidung über die Verhängung eines Zwangsgelds, um den kritischen \
  IKT-Drittdienstleister zur Einhaltung dieser Maßnahmen zu zwingen."

def art35_7 : Zitat := zitat "02022R2554-20221227" "Art. 35 Abs. 7"
  "Das in Absatz 6 genannte Zwangsgeld wird täglich bis zur Einhaltung der Vorschriften und für \
  höchstens sechs Monate nach Mitteilung der Entscheidung über die Verhängung eines Zwangsgelds an \
  den kritischen IKT-Drittdienstleister verhängt."

def art35_8_satz1 : Zitat := zitat "02022R2554-20221227" "Art. 35 Abs. 8 Satz 1"
  "Die Höhe des Zwangsgelds, berechnet ab dem in der Entscheidung über die Verhängung des \
  Zwangsgelds genannten Zeitpunkt, beträgt bis zu 1 % des durchschnittlichen weltweiten \
  Tagesumsatzes, den der kritische IKT-Drittdienstleister im vorangegangenen Geschäftsjahr erzielt \
  hat."

def art35_11_satz1 : Zitat := zitat "02022R2554-20221227" "Art. 35 Abs. 11 Satz 1"
  "Die federführende Überwachungsbehörde gibt den Vertretern des dem Verfahren unterliegenden \
  kritischen IKT-Drittdienstleisters vor Verhängung eines Zwangsgeldes nach Absatz 6 Gelegenheit, zu \
  den Feststellungen angehört zu werden, und stützt ihre Entscheidungen ausschließlich auf \
  Feststellungen, zu denen sich der vom Verfahren betroffene kritische IKT-Drittdienstleister \
  äußern konnte."

def art42_1_satz1 : Zitat := zitat "02022R2554-20221227" "Art. 42 Abs. 1 Satz 1"
  "Kritische IKT-Drittdienstleister teilen entweder der federführenden Überwachungsbehörde \
  innerhalb von 60 Kalendertagen nach Eingang der Empfehlungen, die von der federführenden \
  Überwachungsbehörde gemäß Artikel 35 Absatz 1 Buchstabe d abgegeben werden, ihre Absicht mit, \
  diesen Empfehlungen Folge zu leisten, oder legen eine begründete Erklärung für die \
  Nichtbefolgung der Empfehlungen vor."

def art42_4 : Zitat := zitat "02022R2554-20221227" "Art. 42 Abs. 4"
  "Ist eine zuständige Behörde der Ansicht, dass ein Finanzunternehmen die in den Empfehlungen \
  festgestellten spezifischen Risiken bei seinem Management der IKT-Drittparteienrisiken nicht \
  oder nicht ausreichend berücksichtigt, teilt sie dem Finanzunternehmen mit, dass innerhalb von \
  60 Kalendertagen nach Eingang einer solchen Mitteilung eine Entscheidung gemäß Absatz 6 getroffen \
  werden kann, falls keine geeigneten vertraglichen Vereinbarungen zur Beseitigung dieser Risiken \
  bestehen."

def art42_6 : Zitat := zitat "02022R2554-20221227" "Art. 42 Abs. 6"
  "Im Einklang mit Artikel 50 können zuständige Behörden als letztes Mittel nach der Mitteilung und \
  gegebenenfalls der Abstimmung gemäß den Absätzen 4 und 5 eine Entscheidung treffen, mit der sie \
  von Finanzunternehmen verlangen, die Nutzung oder den Einsatz einer Dienstleistung, die von einem \
  kritischen IKT-Drittdienstleister bereitgestellt wird, vorübergehend teilweise oder vollständig \
  auszusetzen, bis die Risiken beseitigt sind, die in den an den kritischen IKT-Drittdienstleister \
  gerichteten Empfehlungen festgestellt wurden. Die Behörden können von Finanzunternehmen \
  erforderlichenfalls verlangen, die einschlägigen vertraglichen Vereinbarungen, die mit kritischen \
  IKT-Drittdienstleistern geschlossen wurden, ganz oder teilweise zu kündigen."

def art50_3 : Zitat := zitat "02022R2554-20221227" "Art. 50 Abs. 3"
  "Unbeschadet des Rechts der Mitgliedstaaten, strafrechtliche Sanktionen im Einklang mit \
  Artikel 52 zu verhängen, legen die Mitgliedstaaten angemessene verwaltungsrechtliche Sanktionen \
  und Abhilfemaßnahmen für Verstöße gegen diese Verordnung fest und sorgen für deren wirksame \
  Umsetzung. Diese Sanktionen und Maßnahmen müssen wirksam, verhältnismäßig und abschreckend sein."

def art50_4 : Zitat := zitat "02022R2554-20221227" "Art. 50 Abs. 4"
  "Die Mitgliedstaaten übertragen den zuständigen Behörden die Befugnis, bei Verstößen gegen diese \
  Verordnung mindestens die folgenden verwaltungsrechtlichen Sanktionen bzw. Abhilfemaßnahmen \
  anzuwenden: a) die Erteilung einer Anweisung, wonach die natürliche oder juristische Person gegen \
  diese Verordnung verstoßendes Verhalten zu unterlassen und von einer Wiederholung abzusehen hat; \
  b) das Verlangen, dass Praktiken oder Verhaltensweisen, die nach Ansicht der zuständigen Behörde \
  den Bestimmungen dieser Verordnung zuwiderlaufen, vorübergehend oder dauerhaft eingestellt und \
  nicht wiederholt werden; c) das Ergreifen jeder Art von Maßnahme, auch finanzieller Art, um \
  sicherzustellen, dass Finanzunternehmen weiterhin die rechtlichen Anforderungen erfüllen; d) das \
  Verlangen — soweit gemäß nationalem Recht zulässig — bereits existierender Aufzeichnungen von \
  Datenübermittlungen im Besitz einer Telekommunikationsgesellschaft, wenn der begründete Verdacht \
  auf einen Verstoß gegen die Verordnung besteht und diese Aufzeichnungen für eine Untersuchung von \
  Verstößen gegen diese Verordnung relevant sein könnten; und e) die Abgabe öffentlicher \
  Bekanntmachungen, einschließlich öffentlicher Bekanntgaben, in denen die Identität der natürlichen \
  oder juristischen Person und die Art des Verstoßes angegeben sind."

def art50_5 : Zitat := zitat "02022R2554-20221227" "Art. 50 Abs. 5"
  "Gelten Absatz 2 Buchstabe c und Absatz 4 für juristische Personen, so statten die \
  Mitgliedstaaten die zuständigen Behörden mit der Befugnis aus, Mitgliedern des Leitungsorgans \
  sowie anderen natürlichen Personen, die nach nationalem Recht für den Verstoß verantwortlich sind, \
  vorbehaltlich der nach nationalem Recht geltenden Bedingungen verwaltungsrechtliche Sanktionen \
  und Abhilfemaßnahmen aufzuerlegen."

def art52_1 : Zitat := zitat "02022R2554-20221227" "Art. 52 Abs. 1"
  "Mitgliedstaaten können beschließen, für Verstöße, die nach ihrem nationalen Recht strafrechtlichen \
  Sanktionen unterliegen, keine Vorschriften für verwaltungsrechtliche Sanktionen oder \
  Abhilfemaßnahmen festzulegen."

def art54_6 : Zitat := zitat "02022R2554-20221227" "Art. 54 Abs. 6"
  "Die zuständigen Behörden stellen sicher, dass die in den Absätzen 1 bis 4 genannten \
  Bekanntmachungen nur so lange auf ihrer amtlichen Website verbleiben, wie es zum Zwecke dieses \
  Artikels erforderlich ist. Dieser Zeitraum darf fünf Jahre ab dem Zeitpunkt der Veröffentlichung \
  nicht überschreiten."

def erwg85_national_wichtig : Zitat := zitat "32022R2554" "ErwG 85"
  "Der Überwachungsrahmen sollte die Befugnis der Mitgliedstaaten unberührt lassen, eigene \
  Aufsichts- oder Überwachungsmissionen in Bezug auf IKT-Drittdienstleister durchzuführen, die im \
  Rahmen dieser Verordnung zwar nicht als kritisch eingestuft werden, aber auf nationaler Ebene als \
  wichtig angesehen werden."

/-! ## Testen der digitalen operationalen Resilienz und TLPT (Art. 24–27) -/

/-- Testpflichtregime nach Kapitel IV (Art. 24–26). -/
inductive TestRegimeKapitelIV where
  /-- DORA nicht anwendbar. -/
  | nichtAnwendbar
  /-- Kleinstunternehmen: befreit von Art. 24 (inkl. jährlicher Testpflicht) und von TLPT (Art. 26);
      stattdessen risikobasierte strategische Tests nach Art. 25 Abs. 3. -/
  | kleinstunternehmenRisikobasiertArt25Abs3
  /-- Art.-16-Institut (kein Kleinstunternehmen): Basistests nach Art. 24–25 (jährlich für
      kritische oder wichtige Funktionen), jedoch gesetzlich von TLPT (Art. 26 Abs. 1) befreit. -/
  | basisTestsOhneTlptPflicht
  /-- Reguläres Finanzunternehmen, von der zuständigen Behörde NICHT für TLPT ermittelt:
      Basistests nach Art. 24–25 (mindestens jährlich für kritische oder wichtige Funktionen). -/
  | basisTestsNichtFuerTlptErmittelt
  /-- Behördlich nach Art. 26 Abs. 8 UAbs. 3 ermitteltes Finanzunternehmen: Basistests jährlich
      UND erweiterte bedrohungsorientierte Penetrationstests (TLPT) mindestens alle 3 Jahre. -/
  | basisTestsUndTlptPflichtArt26
  /-- Vorfrage offen (z. B. behördliche Ermittlung nach Art. 26 Abs. 8 UAbs. 3). -/
  | offen
deriving DecidableEq, Repr

/-- Bestimmt das anwendbare Testregime nach Art. 24–26. -/
def bestimmeTestRegime (regime : RisikomanagementRegime)
    (behoerdlichFuerTlptErmittelt : Option Bool) : TestRegimeKapitelIV :=
  match regime with
  | .nichtAnwendbar => .nichtAnwendbar
  | .offen => .offen
  | .vollrahmenMitKleinstprivilegien => .kleinstunternehmenRisikobasiertArt25Abs3
  | .vereinfachterRahmenArt16 => .basisTestsOhneTlptPflicht
  | .vollrahmenArt5Bis15 =>
    match behoerdlichFuerTlptErmittelt with
    | some true => .basisTestsUndTlptPflichtArt26
    | some false => .basisTestsNichtFuerTlptErmittelt
    | none => .offen

/-- Prüft die zusätzliche Schwachstellenbewertung vor Einsatz oder Wiedereinsatz nach Art. 25 Abs. 2
    (gilt ausschließlich für Zentralverwahrer und zentrale Gegenparteien). -/
def pflichtVorEinsatzSchwachstellenbewertungArt25Abs2 : FinanzunternehmenKategorie → Bool
  | .zentralverwahrer | .zentraleGegenpartei => true
  | _ => false

/-- Prüft die jährliche Basistestpflicht für kritische oder wichtige Funktionen nach Art. 24 Abs. 6
    (mindestens alle 12 Monate für alle Finanzunternehmen außer Kleinstunternehmen). -/
def jahresBasisTestEingehaltenArt24Abs6 (regime : RisikomanagementRegime)
    (fristSeitLetztemTest : VerstricheneFrist) : Ergebnis :=
  match regime with
  | .nichtAnwendbar => .ja
  | .offen => .offen
  | .vollrahmenMitKleinstprivilegien => .offen -- Art. 25 Abs. 3 risikobasiert ohne starre 12-Monats-Grenze
  | .vereinfachterRahmenArt16 | .vollrahmenArt5Bis15 =>
    vonBool (innerhalbMonate fristSeitLetztemTest 12)

/-- Sachverhalt zur Prüfung eines bedrohungsorientierten Penetrationstests (TLPT) nach Art. 26–27. -/
structure TlptPruefSachverhalt where
  kategorie : FinanzunternehmenKategorie
  regime : RisikomanagementRegime
  behoerdlichFuerTlptErmittelt : Option Bool
  /-- Verstrichene Zeit seit dem letzten TLPT (Regelfrist: 36 Monate = 3 Jahre nach Art. 26 Abs. 1). -/
  fristSeitLetztemTlpt : VerstricheneFrist
  /-- Behördlich angepasste Häufigkeit in Monaten (`none` = gesetzlicher Regelfall 36 Monate). -/
  behoerdlichAngepassteMonate : Option Nat
  /-- Handelt es sich um ein nach Art. 6 Abs. 4 VO 1024/2013 bedeutendes Kreditinstitut (SSM)? -/
  bedeutendesKreditinstitutSsm : Option Bool
  /-- Werden für diesen TLPT interne Tester eingesetzt? -/
  nutztInterneTester : Bool
  /-- Anzahl direkt vorangegangener TLPT mit internen Testern (bei `≥ 2` ist nach Art. 26 Abs. 8
      UAbs. 1 zwingend ein externer Tester als „jeder dritte Test“ erforderlich!). -/
  aufeinanderfolgendeInterneTestsVorher : Nat
  /-- Art. 27 Abs. 2 Buchst. a: Genehmigung des Einsatzes interner Tester durch Behörde. -/
  interneTesterGenehmigt : Option Bool
  /-- Art. 27 Abs. 2 Buchst. b: Behördliche Prüfung ausreichender Ressourcen und fehlender Interessenkonflikte. -/
  ressourcenUndUnabhaengigkeitGeprueft : Option Bool
  /-- Art. 27 Abs. 2 Buchst. c: Anbieter von Bedrohungsanalysen gehört nicht dem Finanzunternehmen an. -/
  bedrohungsanalyseExtern : Option Bool
deriving DecidableEq, Repr

/-- Prüft die Zulässigkeit der Tester-Auswahl für einen TLPT nach Art. 26 Abs. 8 und Art. 27 Abs. 2. -/
def tlptTesterZulaessigArt26Abs8UndArt27 (t : TlptPruefSachverhalt) : Ergebnis :=
  if !t.nutztInterneTester then
    .ja
  else
    let ssmSperre : Ergebnis :=
      match t.kategorie with
      | .kreditinstitut =>
        match t.bedeutendesKreditinstitutSsm with
        | some true => .nein -- Art. 26 Abs. 8 UAbs. 2: SSM-Kreditinstitute NUR externe Tester!
        | some false => .ja
        | none => .offen
      | _ => .ja
    let jederDritteExternOk := vonBool (t.aufeinanderfolgendeInterneTestsVorher < 2)
    let art27Abs2Ok :=
      ergebnisUnd (vonOption t.interneTesterGenehmigt)
        (ergebnisUnd (vonOption t.ressourcenUndUnabhaengigkeitGeprueft)
          (vonOption t.bedrohungsanalyseExtern))
    ergebnisUnd ssmSperre (ergebnisUnd jederDritteExternOk art27Abs2Ok)

/-- Prüft die Einhaltung des TLPT-Turnus nach Art. 26 Abs. 1 (Standard: 36 Monate, behördlich
    anpassbar; für Kleinstunternehmen und Art.-16-Institute besteht keine TLPT-Pflicht). -/
def tlptTurnusEingehaltenArt26Abs1 (t : TlptPruefSachverhalt) : Ergebnis :=
  match bestimmeTestRegime t.regime t.behoerdlichFuerTlptErmittelt with
  | .nichtAnwendbar | .kleinstunternehmenRisikobasiertArt25Abs3
  | .basisTestsOhneTlptPflicht | .basisTestsNichtFuerTlptErmittelt => .ja
  | .offen => .offen
  | .basisTestsUndTlptPflichtArt26 =>
    let zielMonate := t.behoerdlichAngepassteMonate.getD 36
    vonBool (innerhalbMonate t.fristSeitLetztemTlpt zielMonate)

/-- Lesarten zum redaktionellen Fehlverweis in Art. 26 Abs. 11 Buchst. a
    („Absatz 8 Unterabsatz 2“ statt „Absatz 8 Unterabsatz 3“). -/
inductive LesartArt26Abs11Verweis where
  /-- Wortlaut: Unterabsatz 2 enthält keine Ermittlungskriterien, sondern die SSM-Prüferpflicht. -/
  | wortlautUabs2Fehlverweis
  /-- Systematische Korrektur auf Absatz 8 Unterabsatz 3 (Buchst. a–c). -/
  | korrigiertAufUabs3Kriterien
deriving DecidableEq, Repr

def art26Abs11BuchstAVerweisTreffend : LesartArt26Abs11Verweis → Ergebnis
  | .wortlautUabs2Fehlverweis => .nein
  | .korrigiertAufUabs3Kriterien => .ja

/-! ## IKT-Drittparteienrisiko und zwingende Vertragsbestandteile (Art. 28–30) -/

/-- Volle Eigenverantwortung des Finanzunternehmens bei IKT-Auslagerungen (Art. 28 Abs. 1 Buchst. a)
    und bei Einbindung von IKT-Drittdienstleistern in (gebündelte) TLPT (Art. 26 Abs. 3, Abs. 7 UAbs. 2). -/
def eigenverantwortungBeiDrittparteienArt28Abs1a (_vertraglichAusgelagert : Bool) : Bool :=
  true

/-- Pflicht zur Erstellung einer Strategie für das IKT-Drittparteienrisiko nach Art. 28 Abs. 2:
    befreit für Art.-16-Institute und Kleinstunternehmen! -/
def benoetigtDrittparteienStrategieArt28Abs2 : RisikomanagementRegime → Ergebnis
  | .vollrahmenArt5Bis15 => .ja
  | .vollrahmenMitKleinstprivilegien => .nein
  | .vereinfachterRahmenArt16 => .nein
  | .nichtAnwendbar => .nein
  | .offen => .offen

/-- Die 4 zwingenden vertraglichen Kündigungsgründe nach Art. 28 Abs. 7 Buchst. a–d. -/
inductive KuendigungsgrundArt28Abs7 where
  /-- Buchst. a: Erheblicher Verstoß gegen Gesetze, Vorschriften oder Vertragsbedingungen. -/
  | erheblicherVerstoss
  /-- Buchst. b: Festgestellte beeinträchtigende Umstände oder wesentliche Änderungen. -/
  | beeintraechtigendeUmstaendeOderWesentlicheAenderung
  /-- Buchst. c: Nachweisliche Schwächen im IKT-Risikomanagement oder Datenschutz des Dienstleisters. -/
  | nachweislicheSchwaechenIktRisikomanagement
  /-- Buchst. d: Zuständige Behörde kann das Finanzunternehmen nicht mehr wirksam beaufsichtigen. -/
  | fehlendeWirksameAufsicht
deriving DecidableEq, Repr

/-- Die 9 zwingenden Basis-Vertragsbestandteile für ALLE IKT-Dienstleistungsverträge nach Art. 30 Abs. 2 Buchst. a–i. -/
structure VertragsKlauselnBasisArt30Abs2 where
  a_leistungsbeschreibungUndUnterauftragsregelung : Bool
  b_standorteUndVorabbenachrichtigung : Bool
  c_verfuegbarkeitAuthentizitaetIntegritaetVertraulichkeit : Bool
  d_datenzugangWiederherstellungRueckgabeBeiInsolvenzOderEnde : Bool
  e_dienstleistungsguteBeschreibung : Bool
  f_unterstuetzungBeiIktVorfallKostenregelung : Bool
  g_zusammenarbeitMitBehoerdenUndAbwicklungsbehoerden : Bool
  h_kuendigungsrechteUndMindestkuendigungsfristen : Bool
  i_teilnahmeAnSchulungsUndSensibilisierungsprogrammen : Bool
deriving DecidableEq, Repr

/-- Prüft die Vollständigkeit der 9 Basisklauseln nach Art. 30 Abs. 2. -/
def basisKlauselnVollstaendigArt30Abs2 (b : VertragsKlauselnBasisArt30Abs2) : Bool :=
  b.a_leistungsbeschreibungUndUnterauftragsregelung &&
  b.b_standorteUndVorabbenachrichtigung &&
  b.c_verfuegbarkeitAuthentizitaetIntegritaetVertraulichkeit &&
  b.d_datenzugangWiederherstellungRueckgabeBeiInsolvenzOderEnde &&
  b.e_dienstleistungsguteBeschreibung &&
  b.f_unterstuetzungBeiIktVorfallKostenregelung &&
  b.g_zusammenarbeitMitBehoerdenUndAbwicklungsbehoerden &&
  b.h_kuendigungsrechteUndMindestkuendigungsfristen &&
  b.i_teilnahmeAnSchulungsUndSensibilisierungsprogrammen

/-- Die 6 verschärften Vertragsbestandteile bei Unterstützung kritischer oder wichtiger Funktionen
    nach Art. 30 Abs. 3 Buchst. a–f (zzgl. Kleinstunternehmens-Privileg nach Art. 30 Abs. 3 UAbs. 2). -/
structure VertragsKlauselnKritischArt30Abs3 where
  a_praeziseQuantitativeQualitativeLeistungsziele : Bool
  b_kuendigungsfristenUndBerichtspflichtenWesentlicheEntwicklungen : Bool
  c_notfallplaeneTestsUndIktSicherheitsrichtlinien : Bool
  d_tlptMitwirkungspflicht : Bool
  e_uneingeschraenkteZugangsInspektionsUndAuditrechte : Bool
  /-- Art. 30 Abs. 3 UAbs. 2: Alternative Übertragung der Auditrechte auf einen vom
      IKT-Drittdienstleister benannten unabhängigen Dritten (NUR für Kleinstunternehmen zulässig!). -/
  e_alt_kleinstunternehmenAuditDelegationAnUnabhaengigenDritten : Bool
  f_ausstiegsstrategieUndVerbindlicherUebergangszeitraum : Bool
deriving DecidableEq, Repr

/-- Prüft die Vollständigkeit der verschärften Vertragsklauseln nach Art. 30 Abs. 3 unter
    Berücksichtigung des Kleinstunternehmens-Privilegs in Abs. 3 UAbs. 2. -/
def kritischeKlauselnVollstaendigArt30Abs3 (istKleinst : Bool)
    (k : VertragsKlauselnKritischArt30Abs3) : Bool :=
  let eOk :=
    k.e_uneingeschraenkteZugangsInspektionsUndAuditrechte ||
    (istKleinst && k.e_alt_kleinstunternehmenAuditDelegationAnUnabhaengigenDritten)
  k.a_praeziseQuantitativeQualitativeLeistungsziele &&
  k.b_kuendigungsfristenUndBerichtspflichtenWesentlicheEntwicklungen &&
  k.c_notfallplaeneTestsUndIktSicherheitsrichtlinien &&
  k.d_tlptMitwirkungspflicht &&
  eOk &&
  k.f_ausstiegsstrategieUndVerbindlicherUebergangszeitraum

/-- Gesamtprüfung der Vertragskonformität nach Art. 30 Abs. 2 und Abs. 3 sowie der
    Ausstiegsstrategie nach Art. 28 Abs. 8. -/
def iktVertragKonformArt30 (unterstuetztKritischeOderWichtigeFunktion : Bool)
    (istKleinstunternehmen : Bool)
    (basis : VertragsKlauselnBasisArt30Abs2)
    (kritisch : VertragsKlauselnKritischArt30Abs3)
    (ausstiegsstrategieVorhandenArt28Abs8 : Bool) : Bool :=
  if !basisKlauselnVollstaendigArt30Abs2 basis then
    false
  else if unterstuetztKritischeOderWichtigeFunktion then
    kritischeKlauselnVollstaendigArt30Abs3 istKleinstunternehmen kritisch &&
    ausstiegsstrategieVorhandenArt28Abs8
  else
    true

/-! ## Kritische IKT-Drittdienstleister (CTPP): Einstufung, Ausnahmen, Zwangsgeld und Art. 42 (Art. 31–33, 35, 42) -/

/-- Die 4 gesetzlichen Ausschlussgründe gegen eine Einstufung als kritischer IKT-Drittdienstleister
    (CTPP) nach Art. 31 Abs. 8 Ziff. i–iv. -/
inductive CtppAusnahmegrundArt31Abs8 where
  /-- Ziff. i: Finanzunternehmen, das IKT-Dienstleistungen für andere Finanzunternehmen erbringt. -/
  | finanzunternehmenAlsIktAnbieter
  /-- Ziff. ii: Unterliegt Überwachungsrahmen zur Unterstützung von Art. 127 Abs. 2 AEUV (Eurosystem). -/
  | eurosystemArt127Abs2Aeuv
  /-- Ziff. iii: Gruppeninterner IKT-Dienstleister (Art. 3 Nr. 20). -/
  | gruppeninternerIktDienstleister
  /-- Ziff. iv: Erbringt IKT-Dienstleistungen ausschließlich in einem Mitgliedstaat für
      Finanzunternehmen, die nur in diesem Mitgliedstaat tätig sind. -/
  | reinNationalerDienstleisterEinMitgliedstaat
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung, ob ein IKT-Drittdienstleister nach Art. 31 als kritisch (CTPP)
    eingestuft werden darf. -/
structure CtppEinstufungsSachverhalt where
  /-- Art. 31 Abs. 6–7: Hat die Kommission den delegierten Rechtsakt zur Präzisierung der
      Einstufungskriterien bereits erlassen? -/
  delegierterRechtsaktArt31Abs6Erlassen : Bool
  /-- Greift einer der vier gesetzlichen Ausschlussgründe des Art. 31 Abs. 8? -/
  ausnahmeArt31Abs8 : Option CtppAusnahmegrundArt31Abs8
  /-- Liegt eine Bewertung nach den vier Kriterien des Art. 31 Abs. 2 vor, die Systemrelevanz bejaht? -/
  kritikalitaetsKriterienArt31Abs2Erfuellt : Option Bool
deriving DecidableEq, Repr

/-- Prüft die rechtliche Zulässigkeit der Einstufung als kritischer IKT-Drittdienstleister (CTPP)
    nach Art. 31 Abs. 1, 2, 7 und 8. -/
def ctppEinstufungZulaessigArt31 (s : CtppEinstufungsSachverhalt) : Ergebnis :=
  if !s.delegierterRechtsaktArt31Abs6Erlassen then
    .nein
  else
    match s.ausnahmeArt31Abs8 with
    | some _ => .nein
    | none => vonOption s.kritikalitaetsKriterienArt31Abs2Erfuellt

/-- Prüft nach Art. 31 Abs. 12, ob EU-Finanzunternehmen die Dienstleistungen eines als kritisch
    eingestuften Drittlands-IKT-Drittdienstleisters (weiterhin) in Anspruch nehmen dürfen.
    * Ohne EU-Tochtergesellschaft nur innerhalb der 12-Monats-Frist nach Einstufung zulässig;
      danach greift ein gesetzliches Verwendungsverbot zu Lasten der Finanzunternehmen (`.nein`)! -/
def nutzungDrittlandsCtppZulaessigArt31Abs12
    (fristSeitEinstufung : VerstricheneFrist) (euTochtergesellschaftGegruendet : Bool) : Bool :=
  euTochtergesellschaftGegruendet || innerhalbMonate fristSeitEinstufung 12

/-- Prüft die 6-Monats-Entscheidungsfrist bei freiwilligem CTPP-Antrag nach Art. 31 Abs. 11 UAbs. 3. -/
def freiwilligerCtppAntragFristgerechtArt31Abs11 (fristSeitAntrag : VerstricheneFrist) : Bool :=
  innerhalbMonate fristSeitAntrag 6

/-- Die vier Überwachungsbefugnisse der federführenden Überwachungsbehörde nach Art. 35 Abs. 1 Buchst. a–d. -/
inductive UeberwachungsBefugnisArt35Abs1 where
  /-- Buchst. a: Anforderung von Informationen und Unterlagen (Art. 37). -/
  | auskunftsersuchenArt37
  /-- Buchst. b: Allgemeine Untersuchungen und Vor-Ort-Inspektionen (Art. 38–39). -/
  | untersuchungOderInspektionArt38_39
  /-- Buchst. c: Anforderung von Berichten über Abhilfemaßnahmen nach Abschluss der Überwachung. -/
  | abhilfeBerichtNachAbschluss
  /-- Buchst. d: Inhaltliche Empfehlungen zu Sicherheitsanforderungen, Vertragsbedingungen oder
      Unterauftragsvergabe (einschl. Absehen von Drittlands-Unterauftragsvergabe). -/
  | inhaltlicheEmpfehlungArt35Abs1d
deriving DecidableEq, Repr

/-- Prüft nach dem Wortlaut des Art. 35 Abs. 6, ob eine Befugnis durch tägliches Zwangsgeld
    erzwungen werden darf: ausschließlich Buchst. a, b und c — NICHT Buchst. d! -/
def befugnisIstZwangsgeldbewehrtArt35Abs6 : UeberwachungsBefugnisArt35Abs1 → Bool
  | .auskunftsersuchenArt37 => true
  | .untersuchungOderInspektionArt38_39 => true
  | .abhilfeBerichtNachAbschluss => true
  | .inhaltlicheEmpfehlungArt35Abs1d => false

/-- Sachverhalt zur Prüfung der Rechtmäßigkeit eines täglichen Zwangsgelds der federführenden ESA
    gegen einen CTPP nach Art. 35 Abs. 6–8 und 11. -/
structure CtppZwangsgeldSachverhalt where
  befugnis : UeberwachungsBefugnisArt35Abs1
  /-- Art. 35 Abs. 6: Verstrichene Kalendertage seit Mitteilung der Maßnahmen (mindestens 30). -/
  kalendertageSeitMitteilung : Nat
  /-- Art. 35 Abs. 11: Rechtliches Gehör vor Verhängung des Zwangsgelds gewährt? -/
  anhoerungGewaehrt : Option Bool
  /-- Art. 35 Abs. 7: Verstrichene Laufzeit seit Mitteilung des Zwangsgeldbeschlusses (höchstens 6 Monate). -/
  laufzeitSeitZwangsgeldMitteilung : VerstricheneFrist
  /-- Festgesetztes tägliches Zwangsgeld in Euro. -/
  tagesZwangsgeldEuro : Nat
  /-- Durchschnittlicher weltweiter Tagesumsatz des CTPP im vorangegangenen Geschäftsjahr in Euro. -/
  durchschnittlicherWeltweiterTagesumsatzEuro : Nat
deriving DecidableEq, Repr

/-- Exakte Prüfung der 1-%-Obergrenze des Art. 35 Abs. 8 Satz 1 ohne Division:
    `tagesZwangsgeld ≤ 1 % von Tagesumsatz` ⇔ `100 * tagesZwangsgeld ≤ Tagesumsatz`. -/
def innerhalbEinProzentTagesumsatzArt35Abs8 (tagesZwangsgeldEuro tagesumsatzEuro : Nat) : Bool :=
  100 * tagesZwangsgeldEuro ≤ tagesumsatzEuro

/-- Prüft die rechtliche Zulässigkeit der Verhängung und Höhe eines CTPP-Zwangsgelds nach
    Art. 35 Abs. 6–8 und 11.
    * Bei Überschreitung von 1 %, Ablauf von > 6 Monaten, < 30 Tagen Frist, fehlender Anhörung oder
      bei einer inhaltlichen Empfehlung nach **Art. 35 Abs. 1 Buchst. d** eindeutig `.nein`.
    * Innerhalb aller gesetzlichen Grenzen liefert die konkrete Bemessung (Art. 35 Abs. 8 Buchst.
      a–c: Schwere, Vorsatz/Fahrlässigkeit, Kooperation) ehrlich `.offen`! -/
def ctppZwangsgeldZulaessigArt35 (z : CtppZwangsgeldSachverhalt) : Ergebnis :=
  if !befugnisIstZwangsgeldbewehrtArt35Abs6 z.befugnis then
    .nein
  else if z.kalendertageSeitMitteilung < 30 then
    .nein
  else if !innerhalbMonate z.laufzeitSeitZwangsgeldMitteilung 6 then
    .nein
  else if !innerhalbEinProzentTagesumsatzArt35Abs8 z.tagesZwangsgeldEuro
      z.durchschnittlicherWeltweiterTagesumsatzEuro then
    .nein
  else
    match z.anhoerungGewaehrt with
    | some false => .nein
    | some true => .offen -- Konkrete Höhe innerhalb bis 1 % hängt an Ermessen (Abs. 8 Buchst. a–c)
    | none => .offen

/-- Prüft die Zulässigkeit einer indirekten Aussetzungs- oder Kündigungsanordnung gegen ein
    Finanzunternehmen nach Art. 42 Abs. 4 und 6 als letztes Mittel bei Nichtbefolgung einer
    CTPP-Empfehlung (Art. 35 Abs. 1 Buchst. d). -/
def indirekteKuendigungsanordnungZulaessigArt42Abs6
    (ctppEmpfehlungNichtBefolgt : Bool)
    (risikoDurchFinanzunternehmenNichtAusreichendBeruecksichtigt : Option Bool)
    (vorankuendigung60KalendertageAbgelaufen : Bool)
    (geeigneteVertragsvereinbarungFehlt : Option Bool)
    (alsLetztesMittelVerhaeltnismaessig : Option Bool) : Ergebnis :=
  if !ctppEmpfehlungNichtBefolgt || !vorankuendigung60KalendertageAbgelaufen then
    .nein
  else
    ergebnisUnd (vonOption risikoDurchFinanzunternehmenNichtAusreichendBeruecksichtigt)
      (ergebnisUnd (vonOption geeigneteVertragsvereinbarungFehlt)
        (vonOption alsLetztesMittelVerhaeltnismaessig))

/-! ## Verwaltungsrechtliche Sanktionen, Abhilfemaßnahmen und Strafrechts-Opt-out (Art. 50–52, 54) -/

/-- Die 5 unionsrechtlichen Mindestbefugnisse nach Art. 50 Abs. 4 Buchst. a–e. -/
inductive MindestSanktionArt50Abs4 where
  | unterlassungsanweisung -- Buchst. a
  | voruebergehendeOderDauerhafteEinstellung -- Buchst. b
  | massnahmeEinschlFinanziellerArt -- Buchst. c
  | telekommunikationsVerkehrsdatenNachNationalemRecht -- Buchst. d
  | oeffentlicheBekanntmachungMitIdentitaet -- Buchst. e
deriving DecidableEq, Repr

/-- Markanter Strukturvergleich: Anders als DSGVO Art. 83, AI Act Art. 99, CRA Art. 64 und DORA
    Art. 35 Abs. 8 (CTPP-Zwangsgeld) legt DORA in Art. 50–51 für Finanzunternehmen weder einen
    harmonisierten Umsatzprozentsatz noch eine harmonisierte Euro-Bußgeldobergrenze fest. -/
def harmonisierteEuBussgeldObergrenzeProzentArt50 : Option Nat := none
def harmonisierteEuBussgeldObergrenzeEuroArt50 : Option Nat := none

/-- Ergebnis der Sanktionsprüfung gegen ein Finanzunternehmen nach Art. 50 und Art. 52 Abs. 1. -/
inductive SanktionsRegimeFinanzunternehmen where
  /-- Mitgliedstaat hat nach Art. 52 Abs. 1 beschlossen, wegen nationaler Strafvorschriften keine
      verwaltungsrechtlichen Sanktionen oder Abhilfemaßnahmen festzulegen. -/
  | strafrechtsOptOutArt52Abs1
  /-- Verwaltungsrechtliche Sanktionen und Abhilfemaßnahmen gelten nach nationalem Umsetzungsrecht
      (Mindestkatalog Art. 50 Abs. 4; konkrete Geldstrafenhöhe ist unionsrechtlich nicht harmonisiert). -/
  | verwaltungssanktionenNachNationalemRechtOhneEuDeckel
  /-- Nationale Entscheidung nach Art. 52 Abs. 1 unbekannt. -/
  | offen
deriving DecidableEq, Repr

/-- Bestimmt das anwendbare Sanktionsregime für ein Finanzunternehmen nach Art. 50 und Art. 52 Abs. 1. -/
def bestimmeSanktionsRegimeFinanzunternehmen
    (verstossNationalStrafbewehrt : Option Bool)
    (mitgliedstaatNutztArt52Abs1OptOut : Option Bool) : SanktionsRegimeFinanzunternehmen :=
  match verstossNationalStrafbewehrt, mitgliedstaatNutztArt52Abs1OptOut with
  | some true, some true => .strafrechtsOptOutArt52Abs1
  | some false, _ => .verwaltungssanktionenNachNationalemRechtOhneEuDeckel
  | _, some false => .verwaltungssanktionenNachNationalemRechtOhneEuDeckel
  | _, _ => .offen

/-- Prüft die 5-Jahres-Höchstdauer (60 Monate) für die Veröffentlichung verwaltungsrechtlicher
    Sanktionen auf der Website der zuständigen Behörde nach Art. 54 Abs. 6. -/
def veroeffentlichungsDauerZulaessigArt54Abs6 (dauer : VerstricheneFrist) : Bool :=
  innerhalbMonate dauer 60

/-! ## Grenzfälle, Beispiele und strukturelle Sätze -/

/-- Gesetzlicher TLPT-Ausschluss nach Art. 26 Abs. 1 Satz 1: Weder Kleinstunternehmen noch
    Art.-16-Institute dürfen zu TLPT verpflichtet werden, selbst wenn die Behörde sie ermitteln wollte. -/
theorem tlpt_ausschluss_fuer_kleinst_und_art16 :
    bestimmeTestRegime .vollrahmenMitKleinstprivilegien (some true) =
      .kleinstunternehmenRisikobasiertArt25Abs3 ∧
    bestimmeTestRegime .vereinfachterRahmenArt16 (some true) =
      .basisTestsOhneTlptPflicht ∧
    bestimmeTestRegime .vollrahmenArt5Bis15 (some true) =
      .basisTestsUndTlptPflichtArt26 := ⟨rfl, rfl, rfl⟩

/-- Basistests nach Art. 24 Abs. 6: `(12, 0)` Monate eingehalten, `(12, 1)` verspätet; bei
    Kleinstunternehmen bleibt Art. 25 Abs. 3 ohne Jahreszwang ehrlich `.offen`. -/
theorem basis_tests_art24_abs6_grenzen :
    jahresBasisTestEingehaltenArt24Abs6 .vollrahmenArt5Bis15 ⟨12, 0⟩ = .ja ∧
    jahresBasisTestEingehaltenArt24Abs6 .vollrahmenArt5Bis15 ⟨12, 1⟩ = .nein ∧
    jahresBasisTestEingehaltenArt24Abs6 .vollrahmenMitKleinstprivilegien ⟨18, 0⟩ = .offen :=
  ⟨rfl, rfl, rfl⟩

/-- TLPT-Turnus (Art. 26 Abs. 1) und Prüferregeln (Art. 26 Abs. 8, Art. 27 Abs. 2):
    * 36 Monate (`(36, 0)`) eingehalten, `(36, 1)` verspätet;
    * bedeutendes Kreditinstitut (SSM) darf niemals interne Tester einsetzen (`.nein`);
    * anderes TLPT-Institut darf interne Tester höchstens zweimal in Folge nutzen (3. Test zwingend extern!). -/
theorem tlpt_turnus_und_prueferregeln_grenzen :
    let basisTlpt : TlptPruefSachverhalt := {
      kategorie := .wertpapierfirma
      regime := .vollrahmenArt5Bis15
      behoerdlichFuerTlptErmittelt := some true
      fristSeitLetztemTlpt := ⟨36, 0⟩
      behoerdlichAngepassteMonate := none
      bedeutendesKreditinstitutSsm := some false
      nutztInterneTester := true
      aufeinanderfolgendeInterneTestsVorher := 1
      interneTesterGenehmigt := some true
      ressourcenUndUnabhaengigkeitGeprueft := some true
      bedrohungsanalyseExtern := some true
    }
    tlptTurnusEingehaltenArt26Abs1 basisTlpt = .ja ∧
    tlptTurnusEingehaltenArt26Abs1 { basisTlpt with fristSeitLetztemTlpt := ⟨36, 1⟩ } = .nein ∧
    tlptTesterZulaessigArt26Abs8UndArt27 basisTlpt = .ja ∧
    tlptTesterZulaessigArt26Abs8UndArt27
      { basisTlpt with aufeinanderfolgendeInterneTestsVorher := 2 } = .nein ∧
    tlptTesterZulaessigArt26Abs8UndArt27
      { basisTlpt with kategorie := .kreditinstitut, bedeutendesKreditinstitutSsm := some true } = .nein :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Redaktioneller Fehlverweis in Art. 26 Abs. 11 Buchst. a trennt die beiden Lesarten. -/
theorem art26_abs11_verweis_lesarten_divergieren :
    art26Abs11BuchstAVerweisTreffend .wortlautUabs2Fehlverweis = .nein ∧
    art26Abs11BuchstAVerweisTreffend .korrigiertAufUabs3Kriterien = .ja := ⟨rfl, rfl⟩

/-- Zweistufiges Vertragsregime des Art. 30 Abs. 2 vs. Abs. 3 und Kleinstunternehmens-Privileg
    (Art. 30 Abs. 3 UAbs. 2):
    * Nicht-kritischer Vertrag braucht nur die 9 Basisklauseln (Abs. 2);
    * Kritischer Vertrag verlangt zusätzlich die 6 verschärften Klauseln (Abs. 3) + Ausstiegsstrategie;
    * Audit-Delegation an unabhängigen Dritten des Anbieters heilt Buchst. e NUR für Kleinstunternehmen! -/
theorem art30_vertragsklauseln_stufung_und_kleinstprivileg :
    let basisOk : VertragsKlauselnBasisArt30Abs2 :=
      ⟨true, true, true, true, true, true, true, true, true⟩
    let kritischLeer : VertragsKlauselnKritischArt30Abs3 :=
      ⟨false, false, false, false, false, false, false⟩
    let kritischMitDelegation : VertragsKlauselnKritischArt30Abs3 :=
      ⟨true, true, true, true, false, true, true⟩
    iktVertragKonformArt30 false false basisOk kritischLeer false = true ∧
    iktVertragKonformArt30 true false basisOk kritischLeer true = false ∧
    iktVertragKonformArt30 true true basisOk kritischMitDelegation true = true ∧
    iktVertragKonformArt30 true false basisOk kritischMitDelegation true = false :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Art. 31 Abs. 8 Ziff. i–iv schließt vier Anbietergruppen kategorisch von der CTPP-Einstufung aus,
    selbst wenn sämtliche Systemrelevanz-Kriterien des Art. 31 Abs. 2 bejaht werden — darunter auch
    rein nationale Anbieter (Ziff. iv), selbst bei nationaler Systemrelevanz (vgl. ErwG 85). -/
theorem art31_abs8_ausnahmen_sperren_ctpp_einstufung (g : CtppAusnahmegrundArt31Abs8) :
    ctppEinstufungZulaessigArt31 ⟨true, some g, some true⟩ = .nein := by
  cases g <;> rfl

/-- Drittlands-CTPP-Tochtergesellschaftspflicht nach Art. 31 Abs. 12: genau 12 Monate ohne
    EU-Tochtergesellschaft noch zulässig (`true`), ab `(12, 1)` Nutzung für EU-Finanzunternehmen
    unzulässig (`false`). -/
theorem art31_abs12_drittlands_ctpp_12_monats_klippe :
    nutzungDrittlandsCtppZulaessigArt31Abs12 ⟨12, 0⟩ false = true ∧
    nutzungDrittlandsCtppZulaessigArt31Abs12 ⟨12, 1⟩ false = false ∧
    nutzungDrittlandsCtppZulaessigArt31Abs12 ⟨12, 1⟩ true = true := ⟨rfl, rfl, rfl⟩

/-- Zentrale Durchsetzungsasymmetrie des CTPP-Überwachungsrahmens (Art. 35 Abs. 6 vs. Art. 35 Abs. 1
    Buchst. d): Die federführende ESA kann das tägliche Zwangsgeld NIEMALS wegen Missachtung einer
    inhaltlichen Empfehlung nach Buchst. d verhängen — unabhängig von Fristablauf, Anhörung und Höhe! -/
theorem ctpp_kein_zwangsgeld_fuer_inhaltliche_empfehlung_art35_abs1_d
    (z : CtppZwangsgeldSachverhalt) (h : z.befugnis = .inhaltlicheEmpfehlungArt35Abs1d) :
    ctppZwangsgeldZulaessigArt35 z = .nein := by
  simp [ctppZwangsgeldZulaessigArt35, befugnisIstZwangsgeldbewehrtArt35Abs6, h]

/-- Grenzfälle des CTPP-Zwangsgelds nach Art. 35 Abs. 6–8:
    * `29` Tage seit Mitteilung → `.nein`, `30` Tage → `.offen` (innerhalb Bemessungsermessen);
    * Laufzeit `(6, 0)` Monate zulässig (`.offen`), `(6, 1)` Monate → `.nein`;
    * genau `1 %` des Tagesumsatzes zulässig (`.offen`), `1 Euro` darüber → `.nein`. -/
theorem ctpp_zwangsgeld_grenzen_art35_abs6_bis_8 :
    let ok : CtppZwangsgeldSachverhalt :=
      ⟨.auskunftsersuchenArt37, 30, some true, ⟨6, 0⟩, 10000, 1000000⟩
    ctppZwangsgeldZulaessigArt35 ok = .offen ∧
    ctppZwangsgeldZulaessigArt35 { ok with kalendertageSeitMitteilung := 29 } = .nein ∧
    ctppZwangsgeldZulaessigArt35 { ok with laufzeitSeitZwangsgeldMitteilung := ⟨6, 1⟩ } = .nein ∧
    ctppZwangsgeldZulaessigArt35 { ok with tagesZwangsgeldEuro := 10001 } = .nein :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Rechnerischer Jahresumsatz-Deckel des CTPP-Zwangsgelds (Art. 35 Abs. 7–8):
    Bei maximal `1 %` des durchschnittlichen weltweiten Tagesumsatzes (`365 * tagesumsatz ≤ jahresumsatz`)
    über höchstens 6 Kalendermonate (`tage ≤ 184`) bleibt das gesamte kumulierte Zwangsgeld
    `tage * tagesZwangsgeld` stets strikt unter `184 / 36500` (≈ `0,504 %`) des weltweiten
    Jahresumsatzes! -/
theorem ctpp_zwangsgeld_6_monate_unter_halben_prozent_jahresumsatz
    (tagesZwangsgeld tagesumsatz jahresumsatz tage : Nat)
    (h1pct : 100 * tagesZwangsgeld ≤ tagesumsatz)
    (htage : tage ≤ 184)
    (hjahr : 365 * tagesumsatz ≤ jahresumsatz) :
    36500 * (tage * tagesZwangsgeld) ≤ 184 * jahresumsatz := by
  have h1 : 36500 * tagesZwangsgeld ≤ jahresumsatz := by omega
  have h2 : tage * (36500 * tagesZwangsgeld) ≤ 184 * jahresumsatz :=
    Nat.mul_le_mul htage h1
  have h3 : 36500 * (tage * tagesZwangsgeld) = tage * (36500 * tagesZwangsgeld) := by
    rw [Nat.mul_left_comm]
  omega

/-- Markanter Sanktionskontrast: Für Finanzunternehmen enthält DORA (Art. 50–51) keinerlei
    harmonisierte EU-Bußgeldobergrenze und erlaubt in Art. 52 Abs. 1 den vollständigen nationalen
    Strafrechts-Opt-out weg von verwaltungsrechtlichen Sanktionen. -/
theorem art50_52_kein_eu_bussgelddeckel_und_strafrechts_opt_out :
    harmonisierteEuBussgeldObergrenzeProzentArt50 = none ∧
    harmonisierteEuBussgeldObergrenzeEuroArt50 = none ∧
    bestimmeSanktionsRegimeFinanzunternehmen (some true) (some true) =
      .strafrechtsOptOutArt52Abs1 ∧
    bestimmeSanktionsRegimeFinanzunternehmen (some false) none =
      .verwaltungssanktionenNachNationalemRechtOhneEuDeckel := ⟨rfl, rfl, rfl, rfl⟩

/-- Indirekte Durchsetzung nach Art. 42 Abs. 4 und 6 erfordert abgelaufene 60-Tage-Vorankündigung
    und Verhältnismäßigkeit als letztes Mittel. -/
theorem art42_abs6_indirekte_kuendigung_voraussetzungen :
    indirekteKuendigungsanordnungZulaessigArt42Abs6 true (some true) false (some true) (some true) = .nein ∧
    indirekteKuendigungsanordnungZulaessigArt42Abs6 true (some true) true (some true) (some true) = .ja ∧
    indirekteKuendigungsanordnungZulaessigArt42Abs6 true (some true) true (some true) none = .offen :=
  ⟨rfl, rfl, rfl⟩

/-- 5-Jahres-Höchstdauer für Sanktionsveröffentlichungen (Art. 54 Abs. 6): `(60, 0)` zulässig,
    `(60, 1)` unzulässig. -/
theorem art54_abs6_veroeffentlichungsdauer_grenze :
    veroeffentlichungsDauerZulaessigArt54Abs6 ⟨60, 0⟩ = true ∧
    veroeffentlichungsDauerZulaessigArt54Abs6 ⟨60, 1⟩ = false := ⟨rfl, rfl⟩

/-- Art. 31 Abs. 7 sperrt jede CTPP-Einstufung vor Erlass des delegierten Rechtsakts der Kommission
    nach Art. 31 Abs. 6; Art. 31 Abs. 11 setzt für freiwillige Anträge eine 6-Monats-Frist. -/
theorem art31_abs7_sperre_und_abs11_sechs_monate :
    ctppEinstufungZulaessigArt31 ⟨false, none, some true⟩ = .nein ∧
    ctppEinstufungZulaessigArt31 ⟨true, none, some true⟩ = .ja ∧
    freiwilligerCtppAntragFristgerechtArt31Abs11 ⟨6, 0⟩ = true ∧
    freiwilligerCtppAntragFristgerechtArt31Abs11 ⟨6, 1⟩ = false := ⟨rfl, rfl, rfl, rfl⟩

/-- Art. 28 Abs. 2 befreit Kleinstunternehmen und Art.-16-Institute von der Pflicht zur Erstellung
    einer gesonderten Strategie für das IKT-Drittparteienrisiko. -/
theorem art28_abs2_strategie_befreiung :
    benoetigtDrittparteienStrategieArt28Abs2 .vollrahmenArt5Bis15 = .ja ∧
    benoetigtDrittparteienStrategieArt28Abs2 .vollrahmenMitKleinstprivilegien = .nein ∧
    benoetigtDrittparteienStrategieArt28Abs2 .vereinfachterRahmenArt16 = .nein := ⟨rfl, rfl, rfl⟩

end EuLawLean.DORA
