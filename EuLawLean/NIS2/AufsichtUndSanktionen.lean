import EuLawLean.NIS2.RisikoUndMeldepflichten
import EuLawLean.DSGVO.HaftungUndBussgeld

/-!
# NIS-2-Richtlinie: Aufsichtsasymmetrie, Geldbußen und Ne-bis-in-idem-Verhältnis zur DSGVO (Art. 31–36 RL (EU) 2022/2555)

Rechtsakt: Richtlinie (EU) 2022/2555 (NIS-2-Richtlinie), konsolidierte Fassung vom 27. 12. 2022
inkl. Berichtigung ABl. L vom 22. 12. 2023, S. 1 (`32022L2555R(04)`)
(CELEX `02022L2555-20221227`; Erwägungsgründe `ErwG` aus der Amtsblatt-Erstfassung `32022L2555`;
ergänzend `EuLawLean.DSGVO.HaftungUndBussgeld` für Art. 83 DSGVO).

Berichtigungsgeschichte (Erstfassung `32022L2555` vs. konsolidierte Fassung `02022L2555-20221227`):
* In der Amtsblatt-Erstfassung `32022L2555` enthielt **Art. 33 Abs. 4 Einleitungssatz** den
  schwerwiegenden Redaktionsfehler „bei der Wahrnehmung ihrer Durchsetzungsbefugnisse in Bezug auf
  **wesentliche** Einrichtungen mindestens dazu befugt sind,“ (mitten in der Durchsetzungsnorm für
  *wichtige* Einrichtungen; Art. 33 Abs. 2 lautete bereits in `32022L2555` korrekt auf „wichtige
  Einrichtungen“). Durch die Berichtigung `32022L2555R(04)` (ABl. L vom 22. 12. 2023, S. 1, ELI
  `http://data.europa.eu/eli/dir/2022/2555/corrigendum/2023-12-22/oj`) wurde dies in der
  konsolidierten Fassung `02022L2555-20221227` korrekt zu „bei der Wahrnehmung ihrer
  Durchsetzungsbefugnisse in Bezug auf **wichtige** Einrichtungen mindestens dazu befugt sind,“
  berichtigt.

Modelliert:
* **Art. 31, Art. 32 vs. Art. 33 (Asymmetrie der Aufsichts- und Durchsetzungsregimes)**:
  - **Wesentliche Einrichtungen (Art. 32)**: umfassendes proaktives **Ex-ante- und Ex-post-Regime**
    einschließlich regelmäßiger Sicherheitsprüfungen (Abs. 2 Buchst. b), Ad-hoc-Prüfungen
    (Abs. 2 Buchst. c), Überwachungsbeauftragtem (Abs. 4 Buchst. g) sowie der Eskalationsstufe des
    **Art. 32 Abs. 5** (vorübergehende Aussetzung der Zertifizierung oder Genehmigung nach Buchst. a
    und vorübergehendes Leitungsverbot auf Geschäftsführungs- oder Vorstandsebene nach Buchst. b —
    erst nach Unwirksamkeit von Maßnahmen nach Abs. 4 Buchst. a–d, f und Ablauf einer Nachfrist,
    und nach **Abs. 5 UAbs. 3 niemals gegen Einrichtungen der öffentlichen Verwaltung**!).
  - **Wichtige Einrichtungen (Art. 33)**: rein reaktives **Ex-post-Regime**, ausgelöst
    ausschließlich bei Vorliegen von Nachweisen, Hinweisen oder Informationen über mutmaßliche
    Verstöße (Art. 33 Abs. 1); keine regelmäßigen Prüfungen, keine Ad-hoc-Prüfungen, kein
    Überwachungsbeauftragter und **kein Art. 32 Abs. 5** (weder Zertifizierungsaussetzung noch
    Leitungsverbot!).
  - **Persönliche Haftung natürlicher Personen (Art. 32 Abs. 6 i. V. m. Art. 33 Abs. 5)**: gilt
    im Unterschied zu Art. 32 Abs. 5 für **beide** Einrichtungsarten (wesentliche UND wichtige).
  - **Katalog der stets schweren Verstöße (Art. 32 Abs. 7 Buchst. a Ziff. i–v)** und
    **Mitgliedstaaten-Ermessen bei öffentlicher Verwaltung (Art. 31 Abs. 4)**.
* **Art. 34 Abs. 1–8 und Art. 36 (Geldbußen und sonstige Sanktionen)**:
  - **Mindesthöchstbeträge** (Mindestharmonisierung nach Art. 5!) in **Art. 34 Abs. 4–5** gelten
    ausschließlich für Verstöße gegen **Art. 21 oder Art. 23**. Bei sonstigen Verstößen
    wesentlicher oder wichtiger Einrichtungen (z. B. Art. 20, Art. 27, Art. 28) bleiben
    **Art. 34 Abs. 1–3** (allgemeine Bedingungen für Geldbußen gegen wesentliche und wichtige
    Einrichtungen) sowie das nationale Sanktionsrecht nach **Art. 36** (Mitteilungsfrist
    `17. 01. 2025`) anwendbar — lediglich die EU-Mindesthöchstbeträge der Abs. 4–5 greifen nicht.
  - **Domänennamen-Registrierungsdienste** (Art. 2 Abs. 4) fallen nicht unter die spezifischen
    Aufsichts-, Durchsetzungs- und Bußgeldkataloge der **Art. 32–34** (`.nein` bedeutet hier
    „kein Art.-32/33/34-Katalog“, ausdrücklich **nicht** Aufsichtsfreiheit!), sondern unterliegen
    weiterhin der allgemeinen wirksamen Beaufsichtigung nach **Art. 31 Abs. 1** sowie dem
    nationalen Sanktionsregime nach **Art. 36**.
  - **Zahlenrahmen der Art. 34 Abs. 4–5**:
    - **Wesentliche Einrichtungen (Art. 34 Abs. 4)**: Höchstbetrag von **mindestens 10 000 000 EUR**
      oder **mindestens 2 %** (`20 ‰`) des weltweiten Vorjahresumsatzes, je nachdem, welcher Betrag
      höher ist (exakter Schnittpunkt bei **500 000 000 EUR**, Null-Umsatz-Untergrenze
      `10 000 000 EUR`).
    - **Wichtige Einrichtungen (Art. 34 Abs. 5)**: Höchstbetrag von **mindestens 7 000 000 EUR**
      oder **mindestens 1,4 %** (`14 ‰`) des weltweiten Vorjahresumsatzes, je nachdem, welcher Betrag
      höher ist (identischer exakter Schnittpunkt bei **500 000 000 EUR**, Null-Umsatz-Untergrenze
      `7 000 000 EUR`).
  - Exakte Ganzzahl-Arithmetik in Promille (`1000 * b ≤ p * u`) ohne Rundung oder Division;
    beidseitige Grenzwertbeweise an Null-Umsatz, Schnittpunkt `500 000 000 EUR`, ersten
    Prozent-Überschreitungsschritten (`500 000 049`/`500 000 050` und `500 000 071`/`500 000 072`)
    sowie den nationalen Umsetzungs-Mindesthöchstgrenzen (`9 999 999`/`10 000 000`, `19`/`20`,
    `6 999 999`/`7 000 000`, `13`/`14`).
  - **Art. 34 Abs. 2**: Geldbußen werden **zusätzlich zu** Durchsetzungsmaßnahmen nach Art. 32
    Abs. 4 Buchst. a–h, Abs. 5 bzw. Art. 33 Abs. 4 Buchst. a–g verhängt (Kontrast zu DSGVO Art. 83
    Abs. 2: „zusätzlich zu oder anstelle von“).
  - **Art. 34 Abs. 7**: Mitgliedstaatliches Opt-out für Geldbußen gegen Einrichtungen der
    öffentlichen Verwaltung.
  - Direkte Vergleichsbrücke zu `EuLawLean.DSGVO.imBussgeldrahmenArt83` (Deckungsgleichheit der
    Zahlenwerte von NIS-2 Art. 34 Abs. 4 mit DSGVO Art. 83 Abs. 4 Stufe 1 bei gleichzeitigem
    Strukturunterschied Mindesthöchstbetrag vs. direkter Höchstbetrag).
* **Art. 35 Abs. 1–3 und Art. 36 (Kumulierungsverbot und *Ne bis in idem* mit der DSGVO)**:
  - Unverzügliche Unterrichtung der DSGVO-Aufsichtsbehörde (Abs. 1) sowie Zusatzinformation der
    eigenen mitgliedstaatlichen DSGVO-Aufsichtsbehörde bei ausländischer federführender
    DSGVO-Behörde (Abs. 3);
  - **Art. 35 Abs. 2 Satz 1**: Verbot einer NIS-2-Geldbuße nach Art. 34 für einen Verstoß gegen
    Art. 21 oder 23 aus demselben Verhalten, für das bereits eine DSGVO-Geldbuße nach Art. 58
    Abs. 2 Buchst. i DSGVO verhängt wurde;
  - **Art. 35 Abs. 2 Satz 2**: Sonstige Durchsetzungsmaßnahmen (Art. 32 Abs. 4 Buchst. a–h, Abs. 5
    und Art. 33 Abs. 4 Buchst. a–g) bleiben ausdrücklich zulässig;
  - **Einseitige Normasymmetrie**: Art. 35 Abs. 2 sperrt nur die Reihenfolge `DSGVO → NIS-2`,
    nicht umgekehrt die Reihenfolge `NIS-2 → DSGVO` (wo primärrechtlich allein Art. 50 GRC nach
    EuGH *bpost* / *Nordzucker* eingreift, daher ehrlich `.offen`).

Nicht modelliert:
* Einzelne Zumessungskriterien der Einzelfallbemessung (Art. 32 Abs. 7 Buchst. b–h, Art. 34
  Abs. 1 und 3): Beträge innerhalb des Rahmens liefern daher stets `.offen`, niemals `.ja`.
* Verfahrensgarantien und Anhörungsfristen (Art. 32 Abs. 8), Zwangsgelder (Art. 34 Abs. 6),
  Gerichtsmodell für Mitgliedstaaten ohne Verwaltungsbußen (Art. 34 Abs. 8), strafrechtliche
  Sanktionen nach nationalem Recht (Art. 36, ErwG 131) sowie grenzüberschreitende Amtshilfe
  (Art. 37).
-/

namespace EuLawLean.NIS2

open EuLawLean

/-! ## Wörtliche Zitate (`02022L2555-20221227`, Erwägungsgründe aus `32022L2555`) -/

def art31_1 : Zitat := zitat "02022L2555-20221227" "Art. 31 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass die zuständigen Behörden die Einhaltung der \
  Verpflichtungen aus dieser Richtlinie wirksam beaufsichtigen und die erforderlichen Maßnahmen \
  treffen."

def art31_4 : Zitat := zitat "02022L2555-20221227" "Art. 31 Abs. 4"
  "Die Mitgliedstaaten können entscheiden, ob diesen Einrichtungen im Einklang mit den nationalen \
  rechtlichen und institutionellen Rahmenbedingungen geeignete, verhältnismäßige und wirksame \
  Aufsichts- und Durchsetzungsmaßnahmen auferlegt werden."

def art32_1 : Zitat := zitat "02022L2555-20221227" "Art. 32 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass die Aufsichts- bzw. Durchsetzungsmaßnahmen, die \
  wesentlichen Einrichtungen in Bezug auf die in dieser Richtlinie festgelegten Verpflichtungen \
  auferlegt werden, unter Berücksichtigung der Umstände des Einzelfalls wirksam, verhältnismäßig \
  und abschreckend sind."

def art32_2 : Zitat := zitat "02022L2555-20221227" "Art. 32 Abs. 2"
  "Die Mitgliedstaaten stellen sicher, dass die zuständigen Behörden bei der Wahrnehmung ihrer \
  Aufsichtsaufgaben in Bezug auf wesentliche Einrichtungen befugt sind, in Bezug auf diese \
  Einrichtungen mindestens folgende Maßnahmen vorzunehmen: a) Vor-Ort-Kontrollen und externe \
  Aufsichtsmaßnahmen, einschließlich von geschulten Fachleuten durchgeführten Stichprobenkontrollen; \
  b) regelmäßige und gezielte Sicherheitsprüfungen, die von einer unabhängigen Stelle oder einer \
  zuständigen Behörde durchgeführt werden; c) Ad-hoc-Prüfungen, einschließlich solcher, die aufgrund \
  eines erheblichen Sicherheitsvorfalls oder Verstoßes gegen diese Richtlinie der wesentlichen \
  Einrichtung gerechtfertigt sind;"

def art32_4_g_i : Zitat := zitat "02022L2555-20221227" "Art. 32 Abs. 4 Buchst. g–i"
  "g) für einen bestimmten Zeitraum einen mit genau festgelegten Aufgaben betrauten \
  Überwachungsbeauftragten zu benennen, der die Einhaltung der Artikel 21 und 23 durch die \
  betreffenden Einrichtungen überwacht; h) die betreffenden Einrichtungen anzuweisen, Aspekte der \
  Verstöße gegen diese Richtlinie entsprechend bestimmten Vorgaben öffentlich bekannt zu machen; \
  i) gemäß einzelstaatlichem Recht zusätzlich zu jeglichen der unter den Buchstaben a bis h dieses \
  Absatzes genannten Maßnahmen eine Geldbuße gemäß Artikel 34 zu verhängen oder die zuständigen \
  Stellen oder Gerichte um die Verhängung einer solchen Geldbuße zu ersuchen."

def art32_5 : Zitat := zitat "02022L2555-20221227" "Art. 32 Abs. 5"
  "Erweisen sich die gemäß Absatz 4 Buchstaben a bis d und f ergriffenen Durchsetzungsmaßnahmen als \
  unwirksam, so stellen die Mitgliedstaaten sicher, dass ihre zuständigen Behörden befugt sind, eine \
  Frist festzusetzen, innerhalb derer die wesentliche Einrichtung die erforderlichen Maßnahmen \
  ergreifen muss, um die Mängel zu beheben oder die Anforderungen dieser Behörden zu erfüllen. Für \
  den Fall, dass die geforderten Maßnahmen nicht innerhalb der gesetzten Frist ergriffen werden, \
  stellen die Mitgliedstaaten sicher, dass ihre zuständigen Behörden befugt sind, a) die \
  Zertifizierung oder Genehmigung für einen Teil oder alle von der wesentlichen Einrichtung \
  erbrachten einschlägigen Dienste oder Tätigkeiten vorübergehend auszusetzen oder eine \
  Zertifizierungs- oder Genehmigungsstelle oder ein Gericht im Einklang mit dem nationalen Recht \
  aufzufordern, die Zertifizierung oder Genehmigung vorübergehend auszusetzen; b) zu verlangen, \
  dass die zuständigen Stellen oder Gerichte im Einklang mit dem nationalen Recht natürlichen \
  Personen, die auf Geschäftsführungs- bzw. Vorstandsebene oder Ebene des rechtlichen Vertreters \
  für Leitungsaufgaben in dieser wesentlichen Einrichtung zuständig sind, vorübergehend untersagen, \
  Leitungsaufgaben in dieser Einrichtung wahrzunehmen."

def art32_5_uabs3 : Zitat := zitat "02022L2555-20221227" "Art. 32 Abs. 5 UAbs. 3"
  "Die in diesem Absatz vorgesehenen Durchsetzungsmaßnahmen finden keine Anwendung auf Einrichtungen \
  der öffentlichen Verwaltung, die dieser Richtlinie unterliegen."

def art32_6 : Zitat := zitat "02022L2555-20221227" "Art. 32 Abs. 6"
  "Die Mitgliedstaaten stellen sicher, dass jede natürliche Person, die für eine wesentliche \
  Einrichtung verantwortlich ist oder auf der Grundlage ihrer Vertretungsbefugnis, der Befugnis, im \
  Namen der Einrichtung Entscheidungen zu treffen, oder ihrer Kontrollbefugnis über die Einrichtung \
  als Vertreterin der wesentlichen Einrichtung handelt, befugt ist zu gewährleisten, dass die \
  Einrichtung diese Richtlinie erfüllt. Die Mitgliedstaaten stellen sicher, dass diese natürlichen \
  Personen für Verstöße gegen ihre Pflichten zur Gewährleistung der Einhaltung dieser Richtlinie \
  haftbar gemacht werden können."

def art32_7_a : Zitat := zitat "02022L2555-20221227" "Art. 32 Abs. 7 Buchst. a"
  "die Schwere des Verstoßes und die Wichtigkeit der Bestimmungen, gegen die verstoßen wurde, wobei \
  u. a. Folgendes immer als schwerer Verstoß anzusehen ist: i) wiederholte Verstöße, ii) eine \
  unterlassene Meldung oder Behebung von erheblichen Sicherheitsvorfällen, iii) eine Nichtbehebung \
  von Mängeln nach verbindlicher Anweisung der zuständigen Behörden, iv) die Behinderung von \
  Prüfungen oder Überwachungstätigkeiten, die nach der Feststellung eines Verstoßes von der \
  zuständigen Behörde angeordnet wurden, sowie v) Übermittlung falscher oder grob verfälschender \
  Informationen in Bezug auf Risikomanagementmaßnahmen im Bereich der Cybersicherheit oder \
  Berichtspflichten gemäß den Artikeln 21 und 23."

def art33_1 : Zitat := zitat "02022L2555-20221227" "Art. 33 Abs. 1"
  "Werden Nachweise, Hinweise oder Informationen vorgelegt, wonach eine wichtige Einrichtung \
  mutmaßlich dieser Richtlinie, insbesondere deren Artikeln 21 und 23, nicht nachkommt, so stellen \
  die Mitgliedstaaten sicher, dass die zuständigen Behörden erforderlichenfalls im Wege von \
  nachträglichen Aufsichtsmaßnahmen tätig werden."

def art33_2 : Zitat := zitat "02022L2555-20221227" "Art. 33 Abs. 2"
  "Die Mitgliedstaaten stellen sicher, dass die zuständigen Behörden bei der Wahrnehmung ihrer \
  Aufsichtsaufgaben in Bezug auf wichtige Einrichtungen befugt sind, in Bezug auf diese \
  Einrichtungen mindestens folgende Maßnahmen vorzunehmen:"

def art33_4_einleitung_konsolidiert : Zitat := zitat "02022L2555-20221227" "Art. 33 Abs. 4"
  "Die Mitgliedstaaten stellen sicher, dass die zuständigen Behörden bei der Wahrnehmung ihrer \
  Durchsetzungsbefugnisse in Bezug auf wichtige Einrichtungen mindestens dazu befugt sind,"

def art33_4_h : Zitat := zitat "02022L2555-20221227" "Art. 33 Abs. 4 Buchst. h"
  "gemäß einzelstaatlichem Recht zusätzlich zu jeglichen der unter den Buchstaben a bis g dieses \
  Absatzes genannten Maßnahmen eine Geldbuße gemäß Artikel 34 zu verhängen oder die zuständigen \
  Stellen oder Gerichte um die Verhängung einer solchen Geldbuße zu ersuchen."

def art33_5 : Zitat := zitat "02022L2555-20221227" "Art. 33 Abs. 5"
  "Artikel 32 Absätze 6, 7 und 8 gelten entsprechend für die Aufsichts- und Durchsetzungsmaßnahmen, \
  die in diesem Artikel für wichtige Einrichtungen vorgesehen sind."

def art34_1_3 : Zitat := zitat "02022L2555-20221227" "Art. 34 Abs. 1–3"
  "(1) Die Mitgliedstaaten stellen sicher, dass die Geldbußen, die gemäß dem vorliegenden Artikel \
  gegen wesentliche und wichtige Einrichtungen in Bezug auf Verstöße gegen diese Richtlinie \
  verhängt werden, unter Berücksichtigung der Umstände des Einzelfalls wirksam, verhältnismäßig und \
  abschreckend sind. (2) Geldbußen werden zusätzlich zu jeglichen der Maßnahmen nach Artikel 32 \
  Absatz 4 Buchstaben a bis h, Artikel 32 Absatz 5 und Artikel 33 Absatz 4 Buchstaben a bis g \
  verhängt. (3) Bei der Entscheidung über die Verhängung einer Geldbuße und deren Höhe sind in \
  jedem Einzelfall zumindest die in Artikel 32 Absatz 7 genannten Elemente gebührend zu \
  berücksichtigen."

def art34_4 : Zitat := zitat "02022L2555-20221227" "Art. 34 Abs. 4"
  "Die Mitgliedstaaten stellen sicher, dass gegen wesentliche Einrichtungen, die gegen Artikel 21 \
  oder 23 verstoßen, im Einklang mit den Absätzen 2 und 3 des vorliegenden Artikels Geldbußen mit \
  einem Höchstbetrag von mindestens 10 000 000 EUR oder mit einem Höchstbetrag von mindestens 2 % \
  des gesamten weltweiten im vorangegangenen Geschäftsjahr getätigten Umsatzes des Unternehmens, \
  dem die wesentliche Einrichtung angehört, verhängt werden, je nachdem, welcher Betrag höher ist."

def art34_5 : Zitat := zitat "02022L2555-20221227" "Art. 34 Abs. 5"
  "Die Mitgliedstaaten stellen sicher, dass gegen wichtige Einrichtungen, die gegen Artikel 21 oder \
  23 verstoßen, im Einklang mit den Absätzen 2 und 3 des vorliegenden Artikels Geldbußen mit einem \
  Höchstbetrag von mindestens 7 000 000 EUR oder mit einem Höchstbetrag von mindestens 1,4 % des \
  gesamten weltweiten im vorangegangenen Geschäftsjahr getätigten Umsatzes des Unternehmens, dem \
  die wichtige Einrichtung angehört, verhängt werden, je nachdem, welcher Betrag höher ist."

def art34_7 : Zitat := zitat "02022L2555-20221227" "Art. 34 Abs. 7"
  "Unbeschadet der Befugnisse der zuständigen Behörden gemäß den Artikeln 32 und 33 kann jeder \
  Mitgliedstaat Vorschriften dafür festlegen, ob und in welchem Umfang gegen Einrichtungen der \
  öffentlichen Verwaltung Geldbußen verhängt werden können."

def art35_1 : Zitat := zitat "02022L2555-20221227" "Art. 35 Abs. 1"
  "Stellen die zuständigen Behörden im Zuge der Beaufsichtigung oder Durchsetzung fest, dass der \
  Verstoß einer wesentlichen oder wichtigen Einrichtung gegen die in den Artikeln 21 und 23 der \
  vorliegenden Richtlinie festgelegten Verpflichtungen eine Verletzung des Schutzes \
  personenbezogener Daten im Sinne von Artikel 4 Nummer 12 der Verordnung (EU) 2016/679 zur Folge \
  haben kann, die gemäß Artikel 33 der genannten Verordnung zu melden ist, unterrichten sie \
  unverzüglich die in Artikel 55 oder 56 jener Verordnung genannten Aufsichtsbehörden."

def art35_2 : Zitat := zitat "02022L2555-20221227" "Art. 35 Abs. 2"
  "Verhängen die in Artikel 55 oder 56 der Verordnung (EU) 2016/679 genannten Aufsichtsbehörden \
  gemäß Artikel 58 Absatz 2 Buchstabe i der genannten Verordnung eine Geldbuße, so dürfen die \
  zuständigen Behörden für einen Verstoß im Sinne von Absatz 1 des vorliegenden Artikels, der sich \
  aus demselben Verhalten ergibt wie jener Verstoß, der Gegenstand der Geldbuße nach Artikel 58 \
  Absatz 2 Buchstabe i der Verordnung (EU) 2016/679 war, keine Geldbuße nach Artikel 34 der \
  vorliegenden Richtlinie verhängen. Die zuständigen Behörden können jedoch die \
  Durchsetzungsmaßnahmen gemäß Artikel 32 Absatz 4 Buchstaben a bis h, Artikel 32 Absatz 5 und \
  Artikel 33 Absatz 4 Buchstaben a bis g dieser Richtlinie anwenden bzw. verhängen."

def art35_3 : Zitat := zitat "02022L2555-20221227" "Art. 35 Abs. 3"
  "Ist die gemäß der Verordnung (EU) 2016/679 zuständige Aufsichtsbehörde in einem anderen \
  Mitgliedstaat angesiedelt als die zuständige Behörde, so setzt die zuständige Behörde die in \
  ihrem eigenen Mitgliedstaat angesiedelte Aufsichtsbehörde über die mögliche Verletzung des \
  Schutzes personenbezogener Daten nach Absatz 1 in Kenntnis."

def art36 : Zitat := zitat "02022L2555-20221227" "Art. 36"
  "Die Mitgliedstaaten erlassen Vorschriften über Sanktionen, die bei Verstößen gegen die gemäß \
  dieser Richtlinie erlassenen nationalen Maßnahmen zu verhängen sind, und treffen alle für die \
  Anwendung der Sanktionen erforderlichen Maßnahmen. Die vorgesehenen Sanktionen müssen wirksam, \
  verhältnismäßig und abschreckend sein. Die Mitgliedstaaten teilen der Kommission diese \
  Vorschriften und Maßnahmen bis zum 17. Januar 2025 mit und melden ihr unverzüglich alle \
  diesbezüglichen Änderungen."

def erwg122 : Zitat := zitat "32022L2555" "ErwG 122"
  "Daher sollten wesentliche Einrichtungen einem umfassenden Ex-ante- und Ex-post-Aufsichtssystem \
  unterliegen, während wichtige Einrichtungen einem einfachen, ausschließlich nachträglichen \
  Aufsichtssystem unterliegen sollten."

def erwg130 : Zitat := zitat "32022L2555" "ErwG 130"
  "Wird einer wesentlichen oder wichtigen Einrichtung, bei der es sich um ein Unternehmen handelt, \
  eine Geldbuße auferlegt, sollte zu diesem Zweck der Begriff „Unternehmen“ im Sinne der Artikel 101 \
  und 102 AEUV verstanden werden."

def erwg131 : Zitat := zitat "32022L2555" "ErwG 131"
  "Die Verhängung von strafrechtlichen Sanktionen für Verstöße gegen solche nationalen Vorschriften \
  und von entsprechenden verwaltungsrechtlichen Sanktionen sollte jedoch nicht zu einer Verletzung \
  des Grundsatzes „ne bis in idem“, wie er vom Gerichtshof der Europäischen Union ausgelegt worden \
  ist, führen."

/-! ## Aufsichts- und Durchsetzungsasymmetrie (Art. 31, Art. 32 vs. Art. 33) -/

/-- Anlass einer behördlichen Aufsichtsmaßnahme nach Art. 32 bzw. Art. 33. -/
inductive AufsichtsAnlass where
  /-- Proaktive anlasslose Aufsicht (Ex-ante). -/
  | proaktivExAnte
  /-- Nachträgliche Aufsicht aufgrund vorgelegter Nachweise, Hinweise oder Informationen über
      einen mutmaßlichen Verstoß (Ex-post, Art. 33 Abs. 1). -/
  | reaktivExPostMitAnhaltspunkt
deriving DecidableEq, Repr

/-- Typen von Aufsichtsmaßnahmen nach Art. 32 Abs. 2 (wesentliche Einrichtungen) und Art. 33 Abs. 2
    (wichtige Einrichtungen). -/
inductive AufsichtsMassnahme where
  /-- Art. 32 Abs. 2 Buchst. a (inkl. Stichproben) / Art. 33 Abs. 2 Buchst. a (nur nachträglich). -/
  | vorOrtOderExterneKontrolle
  /-- Art. 32 Abs. 2 Buchst. b: Regelmäßige Sicherheitsprüfung (NUR wesentliche Einrichtungen!). -/
  | regelmaessigeSicherheitspruefung
  /-- Art. 32 Abs. 2 Buchst. b / Art. 33 Abs. 2 Buchst. b: Gezielte Sicherheitsprüfung. -/
  | gezielteSicherheitspruefung
  /-- Art. 32 Abs. 2 Buchst. c: Ad-hoc-Prüfung (NUR wesentliche Einrichtungen!). -/
  | adHocPruefung
  /-- Art. 32 Abs. 2 Buchst. d / Art. 33 Abs. 2 Buchst. c: Sicherheitsscan. -/
  | sicherheitsScan
  /-- Art. 32 Abs. 2 Buchst. e–g / Art. 33 Abs. 2 Buchst. d–f: Informations-, Zugangs- und
      Nachweisanforderung. -/
  | informationsZugangsOderNachweisAnforderung
deriving DecidableEq, Repr

/-- Prüft, ob die zuständige Behörde nach **Art. 32 Abs. 2** bzw. **Art. 33 Abs. 1–2** überhaupt
    über die gesetzliche Aufsichtsbefugnis für diese Kombination aus Einrichtungsart, Anlass und
    Maßnahme verfügt:
    * Für wichtige Einrichtungen ist jede `proaktivExAnte`-Aufsicht unzulässig (`.nein`).
    * Regelmäßige Sicherheitsprüfungen und Ad-hoc-Prüfungen stehen im Mindestkatalog nur gegenüber
      wesentlichen Einrichtungen zur Verfügung (`.nein` bei wichtigen Einrichtungen).
    * Für Domänennamen-Registrierungsdienste (`.domaenennamenRegistrierungsdienstSonderregime`)
      bedeutet `.nein` ausschließlich, dass die Kataloge der Art. 32–33 nicht anwendbar sind —
      die allgemeine Aufsichtspflicht nach **Art. 31 Abs. 1** bleibt unberührt!
    * Liegt die gesetzliche Befugnis dem Grunde nach vor, bleibt die konkrete Ausübung im
      Einzelfall an Verhältnismäßigkeit und Erforderlichkeit gebunden (`.offen`), es sei denn,
      `einzelfallVerhaeltnismaessig` ist ausdrücklich geprüft. -/
def aufsichtsmassnahmeZulaessig
    (art : EinrichtungsArt)
    (anlass : AufsichtsAnlass)
    (massnahme : AufsichtsMassnahme)
    (einzelfallVerhaeltnismaessig : Option Bool) : Ergebnis :=
  match art with
  | .nichtErfasst | .domaenennamenRegistrierungsdienstSonderregime => .nein
  | .offen => .offen
  | .wesentlich =>
    -- Art. 32 Abs. 1–2: sowohl Ex-ante als auch Ex-post, voller Maßnahmenkatalog.
    vonOption einzelfallVerhaeltnismaessig
  | .wichtig =>
    -- Art. 33 Abs. 1–2: ausschließlich Ex-post bei Anhaltspunkten und ohne regelmäßige/Ad-hoc-Prüfung.
    match anlass with
    | .proaktivExAnte => .nein
    | .reaktivExPostMitAnhaltspunkt =>
      match massnahme with
      | .regelmaessigeSicherheitspruefung | .adHocPruefung => .nein
      | .vorOrtOderExterneKontrolle
      | .gezielteSicherheitspruefung
      | .sicherheitsScan
      | .informationsZugangsOderNachweisAnforderung =>
        vonOption einzelfallVerhaeltnismaessig

/-- Durchsetzungsmaßnahmen nach **Art. 32 Abs. 4–5** und **Art. 33 Abs. 4**. -/
inductive DurchsetzungsMassnahme where
  /-- Art. 32 Abs. 4 Buchst. a / Art. 33 Abs. 4 Buchst. a: Warnung über Verstöße. -/
  | warnung
  /-- Art. 32 Abs. 4 Buchst. b–d, f / Art. 33 Abs. 4 Buchst. b–d, f: Verbindliche Anweisung. -/
  | verbindlicheAnweisung
  /-- Art. 32 Abs. 4 Buchst. e / Art. 33 Abs. 4 Buchst. e: Unterrichtung betroffener Kunden. -/
  | nutzerunterrichtungBedrohung
  /-- Art. 32 Abs. 4 Buchst. g: Überwachungsbeauftragter (NUR wesentliche Einrichtungen!). -/
  | ueberwachungsbeauftragter
  /-- Art. 32 Abs. 4 Buchst. h / Art. 33 Abs. 4 Buchst. g: Öffentliche Bekanntmachung. -/
  | oeffentlicheBekanntmachung
  /-- Art. 32 Abs. 4 Buchst. i / Art. 33 Abs. 4 Buchst. h: Geldbuße nach Art. 34. -/
  | geldbusseArt34
  /-- Art. 32 Abs. 5 Buchst. a: Vorübergehende Aussetzung der Zertifizierung oder Genehmigung
      (NUR wesentliche, NICHT öffentliche Verwaltung!). -/
  | aussetzungZertifizierungOderGenehmigung
  /-- Art. 32 Abs. 5 Buchst. b: Vorübergehendes Leitungsverbot auf Geschäftsführungs- oder
      Vorstandsebene (NUR wesentliche, NICHT öffentliche Verwaltung!). -/
  | voruebergehendesLeitungsverbot
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung einer Durchsetzungsmaßnahme nach Art. 32 Abs. 4–5 und Art. 33 Abs. 4
    (ohne versteckte Standardwerte). -/
structure DurchsetzungsSachverhalt where
  einrichtungsArt : EinrichtungsArt
  istOeffentlicheVerwaltung : Bool
  massnahme : DurchsetzungsMassnahme
  /-- Art. 32 Abs. 5: Haben sich zuvor ergriffene Maßnahmen nach Art. 32 Abs. 4 Buchst. a–d und f
      als unwirksam erwiesen? -/
  vorherigeMassnahmenUnwirksam : Option Bool
  /-- Art. 32 Abs. 5: Wurde eine Nachfrist gesetzt und sind die geforderten Maßnahmen nicht
      innerhalb dieser Frist ergriffen worden? -/
  nachfristFruchtlosAbgelaufen : Option Bool
  /-- Art. 31 Abs. 4 Satz 2: Hat der Mitgliedstaat bei Einrichtungen der öffentlichen Verwaltung
      Durchsetzungsmaßnahmen vorgesehen? -/
  mitgliedstaatSiehtDurchsetzungGegenOeffVerwVor : Option Bool
deriving DecidableEq, Repr

/-- Prüft die gesetzliche Zulässigkeit einer Durchsetzungsmaßnahme nach Art. 31 Abs. 4,
    Art. 32 Abs. 4–5 und Art. 33 Abs. 4.
    * Wegen der Einzelfallverhältnismäßigkeit (Art. 32 Abs. 1, Abs. 7, Art. 33 Abs. 1) liefert eine
      gesetzlich zulässige Maßnahme ehrlich `.offen`; unzulässige Maßnahmen (z. B. Art. 32 Abs. 5
      bei wichtigen Einrichtungen oder bei öffentlicher Verwaltung, Überwachungsbeauftragter bei
      wichtigen Einrichtungen) liefern sicher `.nein`.
    * Bei `.domaenennamenRegistrierungsdienstSonderregime` bedeutet `.nein` allein, dass die
      spezifischen Kataloge der Art. 32–33 nicht greifen; allgemeine Beaufsichtigung nach
      **Art. 31 Abs. 1** und nationale Sanktionen nach **Art. 36** bleiben unberührt. -/
def durchsetzungsmassnahmeZulaessig (s : DurchsetzungsSachverhalt) : Ergebnis :=
  match s.einrichtungsArt with
  | .nichtErfasst | .domaenennamenRegistrierungsdienstSonderregime => .nein
  | .offen => .offen
  | .wichtig =>
    match s.massnahme with
    | .ueberwachungsbeauftragter
    | .aussetzungZertifizierungOderGenehmigung
    | .voruebergehendesLeitungsverbot => .nein
    | _ =>
      if s.istOeffentlicheVerwaltung then
        match s.mitgliedstaatSiehtDurchsetzungGegenOeffVerwVor with
        | some false => .nein
        | some true | none => .offen
      else
        .offen
  | .wesentlich =>
    match s.massnahme with
    | .aussetzungZertifizierungOderGenehmigung
    | .voruebergehendesLeitungsverbot =>
      -- Art. 32 Abs. 5 UAbs. 3: niemals auf Einrichtungen der öffentlichen Verwaltung anwendbar!
      if s.istOeffentlicheVerwaltung then
        .nein
      else
        match ergebnisUnd (vonOption s.vorherigeMassnahmenUnwirksam)
            (vonOption s.nachfristFruchtlosAbgelaufen) with
        | .nein => .nein
        | .ja | .offen => .offen
    | _ =>
      if s.istOeffentlicheVerwaltung then
        match s.mitgliedstaatSiehtDurchsetzungGegenOeffVerwVor with
        | some false => .nein
        | some true | none => .offen
      else
        .offen

/-- Prüft, ob die persönliche Verantwortlichkeit natürlicher Personen nach **Art. 32 Abs. 6**
    (über **Art. 33 Abs. 5** entsprechend für wichtige Einrichtungen) dem Grunde nach anwendbar
    ist. Anders als Art. 32 Abs. 5 gilt Art. 32 Abs. 6 für **wesentliche und wichtige**
    Einrichtungen! -/
def persoenlicheHaftungArt32Abs6Anwendbar : EinrichtungsArt → Ergebnis
  | .wesentlich | .wichtig => .ja
  | .nichtErfasst | .domaenennamenRegistrierungsdienstSonderregime => .nein
  | .offen => .offen

/-- Die fünf nach **Art. 32 Abs. 7 Buchst. a Ziff. i–v** (i. V. m. Art. 33 Abs. 5) stets als
    schwerer Verstoß geltenden Fallgruppen. -/
inductive AutomatischSchwererVerstossArt32Abs7a where
  | wiederholteVerstoesse
  | unterlasseneMeldungOderBehebung
  | nichtbehebungNachVerbindlicherAnweisung
  | behinderungVonPruefungenOderUeberwachung
  | falscheOderGrobVerfaelschendeAngabenArt21Oder23
deriving DecidableEq, Repr

/-! ## Geldbußen und Mindesthöchstbeträge (Art. 34 und Art. 36) -/

/-- Gegenstand des Verstoßes zur Abgrenzung von **Art. 34 Abs. 4–5** (EU-Mindesthöchstbeträge
    ausschließlich für Verstöße gegen Art. 21 oder Art. 23) gegenüber sonstigen Verstößen
    wesentlicher oder wichtiger Einrichtungen (z. B. Art. 20, Art. 27, Art. 28), für die
    **Art. 34 Abs. 1–3** und **Art. 36** ohne die EU-Mindesthöchstbeträge der Abs. 4–5 gelten. -/
inductive VerstossGegenstandNis2 where
  | art21Risikomanagement
  | art23Berichtspflicht
  | sonstigerVerstossArt36
deriving DecidableEq, Repr

/-- Mindest-Festbetragshöchstgrenze nach **Art. 34 Abs. 4** (`10 000 000 EUR` für wesentliche
    Einrichtungen) und **Art. 34 Abs. 5** (`7 000 000 EUR` für wichtige Einrichtungen). -/
def mindestFestbetragEuroArt34 : EinrichtungsArt → Option Nat
  | .wesentlich => some 10_000_000
  | .wichtig => some 7_000_000
  | _ => none

/-- Mindest-Umsatzhöchstsatz in **Promille** (`‰`) nach **Art. 34 Abs. 4** (`2 % = 20 ‰`) und
    **Art. 34 Abs. 5** (`1,4 % = 14 ‰`) zur exakten Berechnung ohne Division. -/
def mindestUmsatzPromilleArt34 : EinrichtungsArt → Option Nat
  | .wesentlich => some 20
  | .wichtig => some 14
  | _ => none

/-- Exakter Schnittpunkt-Jahresumsatz in Euro, bei dem Festbetrag und Umsatzprozentsatz sowohl in
    Art. 34 Abs. 4 (`2 % von 500 Mio. = 10 Mio.`) als auch in Art. 34 Abs. 5
    (`1,4 % von 500 Mio. = 7 Mio.`) exakt gleich groß sind. -/
def schnittpunktUmsatzArt34Euro : Nat := 500_000_000

/-- Exakte Prüfung ohne Division, ob ein Bußgeldbetrag `busseEuro` innerhalb des unionsrechtlichen
    **Mindesthöchstbetrags** des Art. 34 Abs. 4 (wesentliche: `max(10 Mio. EUR, 2 % Umsatz)`) bzw.
    Art. 34 Abs. 5 (wichtige: `max(7 Mio. EUR, 1,4 % Umsatz)`) liegt:
    `busseEuro ≤ festbetrag ∨ 1000 * busseEuro ≤ promille * jahresumsatzEuro`. -/
def imMindesthoechstbetragArt34
    (art : EinrichtungsArt) (busseEuro jahresumsatzEuro : Nat) : Option Bool :=
  match mindestFestbetragEuroArt34 art, mindestUmsatzPromilleArt34 art with
  | some fest, some promille =>
    some (decide (busseEuro ≤ fest ∨ 1000 * busseEuro ≤ promille * jahresumsatzEuro))
  | _, _ => none

/-- Prüft, ob ein nationaler gesetzlicher Bußgeld-Höchstbetrag (`nationalFestEuro`,
    `nationalPromille`) die Mindestharmonisierungs-Vorgaben des **Art. 34 Abs. 4–5** erfüllt
    („Höchstbetrag von mindestens …“). -/
def nationalerHoechstbetragKonformArt34
    (art : EinrichtungsArt) (nationalFestEuro nationalPromille : Nat) : Ergebnis :=
  match mindestFestbetragEuroArt34 art, mindestUmsatzPromilleArt34 art with
  | some mindestFest, some mindestPromille =>
    vonBool (nationalFestEuro ≥ mindestFest && nationalPromille ≥ mindestPromille)
  | _, _ =>
    match art with
    | .offen => .offen
    | _ => .nein

/-- Sachverhalt zur Prüfung einer NIS-2-Geldbuße nach **Art. 34 Abs. 1–7** (ohne versteckte
    Standardwerte). -/
structure BussgeldSachverhaltArt34 where
  einrichtungsArt : EinrichtungsArt
  verstossGegenstand : VerstossGegenstandNis2
  istOeffentlicheVerwaltung : Bool
  /-- Art. 34 Abs. 7: Erlaubt das nationale Recht Geldbußen gegen Einrichtungen der öffentlichen
      Verwaltung? -/
  nationalesBussgeldGegenOeffVerwErlaubt : Option Bool
  /-- Konkret verhängte Geldbuße in vollen Euro. -/
  busseEuro : Nat
  /-- Weltweiter Vorjahresumsatz des Unternehmens (Art. 101/102 AEUV, ErwG 130) in vollen Euro. -/
  weltweiterVorjahresumsatzEuro : Nat
  /-- Art. 34 Abs. 4–5 sind Mindesthöchstbeträge (Art. 5): liegt ein darüber hinausgehender
      höherer nationaler Bußgeldrahmen vor? (`some false` = Mitgliedstaat hat genau den
      EU-Mindesthöchstbetrag umgesetzt; `some true` = höherer nationaler Höchstbetrag;
      `none` = nationaler Rahmen nicht geklärt). -/
  hoehererNationalerHoechstbetragVorhanden : Option Bool
deriving DecidableEq, Repr

/-- Prüfung einer Geldbuße nach **Art. 34 Abs. 1–7**:
    * Nur für wesentliche und wichtige Einrichtungen bei Verstößen gegen Art. 21 oder Art. 23
      greifen die EU-Mindesthöchstbeträge des Art. 34 Abs. 4–5; bei sonstigen Verstößen
      (`.sonstigerVerstossArt36`) bleiben **Art. 34 Abs. 1–3** sowie nationales Sanktionsrecht
      nach **Art. 36** ohne die EU-Mindesthöchstbeträge anwendbar (daher ehrlich `.offen` für
      erfasste Einrichtungen).
    * Für Domänennamen-Registrierungsdienste (`.domaenennamenRegistrierungsdienstSonderregime`)
      bedeutet `.nein` lediglich, dass der Bußgeldkatalog des Art. 34 nicht anwendbar ist;
      allgemeine Beaufsichtigung nach **Art. 31 Abs. 1** und nationale Sanktionen nach **Art. 36**
      bleiben unberührt.
    * Schließt der Mitgliedstaat nach **Art. 34 Abs. 7** Geldbußen gegen öffentliche Verwaltung aus
      (`some false`), ist die Geldbuße zwingend unzulässig (`.nein`).
    * Übersteigt der Betrag den EU-Mindesthöchstbetrag und hat der Mitgliedstaat keinen höheren
      nationalen Höchstbetrag eingeführt (`hoehererNationalerHoechstbetragVorhanden = some false`),
      ist der Betrag unzulässig (`.nein`); innerhalb des Rahmens bleibt die Einzelfallbemessung
      (Art. 34 Abs. 1, 3) ehrlich `.offen`. -/
def geldbusseZulaessigArt34 (s : BussgeldSachverhaltArt34) : Ergebnis :=
  match s.einrichtungsArt with
  | .nichtErfasst | .domaenennamenRegistrierungsdienstSonderregime => .nein
  | .offen => .offen
  | .wesentlich | .wichtig =>
    -- Art. 34 Abs. 7: Öffentliche Verwaltung Opt-out
    let oeffVerwSperre : Ergebnis :=
      if s.istOeffentlicheVerwaltung then
        match s.nationalesBussgeldGegenOeffVerwErlaubt with
        | some false => .nein
        | some true | none => .offen
      else .ja
    match oeffVerwSperre with
    | .nein => .nein
    | _ =>
      match s.verstossGegenstand with
      | .sonstigerVerstossArt36 =>
        -- Kein EU-Mindesthöchstbetrag in Art. 34 Abs. 4–5; richtet sich nach nationalem Art. 36.
        .offen
      | .art21Risikomanagement | .art23Berichtspflicht =>
        match imMindesthoechstbetragArt34 s.einrichtungsArt s.busseEuro s.weltweiterVorjahresumsatzEuro with
        | some true => .offen
        | some false =>
          match s.hoehererNationalerHoechstbetragVorhanden with
          | some false => .nein
          | some true | none => .offen
        | none => .offen

/-- Frist für die Mitteilung der nationalen Sanktionsvorschriften nach **Art. 36**
    (`17. Januar 2025` — drei Monate nach dem Anwendungsbeginn der Richtlinie am `18. 10. 2024`!). -/
def datumSanktionsmitteilungArt36 : DatumZahl := 20250117

def sanktionsmitteilungArt36Fristgerecht (datum : DatumZahl) : Bool :=
  datum ≤ datumSanktionsmitteilungArt36

/-! ## Kumulierungsverbot und Ne bis in idem mit der DSGVO (Art. 35) -/

/-- Sachverhalt zur Prüfung des Art. 35 (Verstöße gegen Art. 21 oder 23 mit möglicher
    Datenschutzverletzung nach Art. 4 Nr. 12 / Art. 33 DSGVO, ohne versteckte Standardwerte). -/
structure Art35Sachverhalt where
  einrichtungsArt : EinrichtungsArt
  /-- Betrifft der Verstoß Art. 21 oder Art. 23 NIS-2? -/
  verstossGegenArt21Oder23 : Bool
  /-- Kann der Verstoß eine Verletzung des Schutzes personenbezogener Daten i. S. d. Art. 4 Nr. 12
      DSGVO zur Folge haben? -/
  moeglicheDatenschutzverletzungArt4Nr12 : Option Bool
  /-- Ist diese Verletzung gemäß Art. 33 DSGVO meldepflichtig? -/
  meldepflichtigNachArt33Dsgvo : Option Bool
  /-- Haben die DSGVO-Aufsichtsbehörden (Art. 55 oder 56 DSGVO) bereits eine Geldbuße gemäß
      Art. 58 Abs. 2 Buchst. i DSGVO verhängt? -/
  dsgvoGeldbusseArt58Abs2iVerhaengt : Option Bool
  /-- Ergibt sich der NIS-2-Verstoß aus demselben Verhalten wie der mit der DSGVO-Geldbuße
      geahndete Verstoß? -/
  dasselbeVerhalten : Option Bool
  /-- Ist die zuständige DSGVO-Aufsichtsbehörde in einem anderen Mitgliedstaat angesiedelt als
      die zuständige NIS-2-Behörde (Art. 35 Abs. 3)? -/
  dsgvoBehoerdeInAnderemMs : Option Bool
deriving DecidableEq, Repr

/-- **Art. 35 Abs. 1**: Pflicht der NIS-2-Behörde zur unverzüglichen Unterrichtung der
    zuständigen DSGVO-Aufsichtsbehörde nach Art. 55 oder 56 DSGVO. -/
def unterrichtungspflichtDsgvoArt35Abs1 (s : Art35Sachverhalt) : Ergebnis :=
  match unterliegtKapitelIV s.einrichtungsArt with
  | .nein => .nein
  | .offen => .offen
  | .ja =>
    if !s.verstossGegenArt21Oder23 then .nein
    else
      ergebnisUnd (vonOption s.moeglicheDatenschutzverletzungArt4Nr12)
        (vonOption s.meldepflichtigNachArt33Dsgvo)

/-- **Art. 35 Abs. 3**: Zusätzliche Unterrichtungspflicht gegenüber der im eigenen Mitgliedstaat
    angesiedelten DSGVO-Aufsichtsbehörde, wenn die federführende DSGVO-Behörde in einem anderen
    Mitgliedstaat sitzt. -/
def zusatzunterrichtungHeimatDsgvoArt35Abs3 (s : Art35Sachverhalt) : Ergebnis :=
  ergebnisUnd (unterrichtungspflichtDsgvoArt35Abs1 s) (vonOption s.dsgvoBehoerdeInAnderemMs)

/-- **Art. 35 Abs. 2 Satz 1 (Kumulierungsverbot)**: Darf die NIS-2-Behörde im Hinblick auf
    Art. 35 Abs. 2 eine Geldbuße nach Art. 34 verhängen?
    * `.nein`, wenn es sich um einen Verstoß i. S. d. Art. 35 Abs. 1 aus **demselben Verhalten**
      handelt UND die DSGVO-Aufsichtsbehörde eine Geldbuße nach Art. 58 Abs. 2 Buchst. i DSGVO
      verhängt hat (zwingende Bußgeldsperre!).
    * `.ja` (keine Sperre aus Art. 35 Abs. 2), wenn kein Art.-21/23-Verstoß vorliegt, keine
      DSGVO-Geldbuße verhängt wurde oder ein anderes Verhalten betroffen ist.
    * `.offen`, wenn mindestens eine Tatsache nicht geklärt ist. -/
def nis2GeldbusseNachArt35Abs2Unversperrt (s : Art35Sachverhalt) : Ergebnis :=
  if !s.verstossGegenArt21Oder23 then
    .ja
  else
    let sperreAktiv :=
      ergebnisUnd (vonOption s.dsgvoGeldbusseArt58Abs2iVerhaengt)
        (vonOption s.dasselbeVerhalten)
    ergebnisNicht sperreAktiv

/-- **Art. 35 Abs. 2 Satz 2**: Trotz einer nach Satz 1 gesperrten NIS-2-Geldbuße bleiben sämtliche
    sonstigen Durchsetzungsmaßnahmen nach Art. 32 Abs. 4 Buchst. a–h, Art. 32 Abs. 5 und Art. 33
    Abs. 4 Buchst. a–g ausdrücklich zulässig (kein Durchsetzungsverbot, nur Bußgeldverbot!). -/
def durchsetzungTrotzDsgvoBusseZulaessigArt35Abs2Satz2
    (m : DurchsetzungsMassnahme) : Bool :=
  match m with
  | .geldbusseArt34 => false
  | _ => true

/-- **Struktureller Offenheits-Marker für die umgekehrte Reihenfolge
    (`NIS-2-Buße zuerst → DSGVO-Buße danach`)**:
    Art. 35 Abs. 2 NIS-2 richtet sich ausschließlich an die NIS-2-Behörden und enthält keine
    Änderung des Art. 83 DSGVO. Eine zuvor verhängte NIS-2-Geldbuße löst daher **keine**
    ausdrückliche sekundärrechtliche Sperre gegen eine spätere DSGVO-Geldbuße aus — die
    Zulässigkeit einer zweiten Sanktion hängt allein an der primärrechtlichen Prüfung nach
    Art. 50 GRC (EuGH *bpost* C-117/20, *Nordzucker* C-151/20). Die Funktion dokumentiert diese
    sekundärrechtliche Regelungslücke bewusst als konstantes `.offen` (strukturelle Modelleigenschaft). -/
def dsgvoBusseNachNis2BusseGesperrtDurchArt35Abs2
    (_nis2BusseZuerstVerhaengt : Bool) (_dasselbeVerhalten : Bool) : Ergebnis :=
  .offen

/-! ## Beweise, zweiseitige Grenzwertsätze und Strukturtheoreme -/

/-- **Aufsichtsasymmetrie Art. 32 vs. Art. 33**:
    * Wichtige Einrichtungen unterliegen **niemals** einer proaktiven Ex-ante-Aufsicht (`.nein`).
    * Regelmäßige Prüfungen und Ad-hoc-Prüfungen sind auch im Ex-post-Fall bei wichtigen
      Einrichtungen nicht im Katalog des Art. 33 Abs. 2 vorgesehen (`.nein`), während gezielte
      Prüfungen und Sicherheitsscans bei Anhaltspunkt statthaft sind.
    * Wesentliche Einrichtungen unterliegen dem vollen Ex-ante- und Ex-post-Katalog. -/
theorem aufsichtsasymmetrie_art32_vs_art33 :
    aufsichtsmassnahmeZulaessig .wichtig .proaktivExAnte .vorOrtOderExterneKontrolle (some true) = .nein ∧
    aufsichtsmassnahmeZulaessig .wichtig .reaktivExPostMitAnhaltspunkt .regelmaessigeSicherheitspruefung (some true) = .nein ∧
    aufsichtsmassnahmeZulaessig .wichtig .reaktivExPostMitAnhaltspunkt .adHocPruefung (some true) = .nein ∧
    aufsichtsmassnahmeZulaessig .wichtig .reaktivExPostMitAnhaltspunkt .gezielteSicherheitspruefung (some true) = .ja ∧
    aufsichtsmassnahmeZulaessig .wesentlich .proaktivExAnte .regelmaessigeSicherheitspruefung (some true) = .ja ∧
    aufsichtsmassnahmeZulaessig .wesentlich .proaktivExAnte .adHocPruefung (some true) = .ja := by
  decide

/-- **Durchsetzungsasymmetrie Art. 32 Abs. 4–5 vs. Art. 33 Abs. 4–5**:
    * Überwachungsbeauftragter (Art. 32 Abs. 4 Buchst. g), Zertifizierungsaussetzung (Abs. 5a) und
      Leitungsverbot (Abs. 5b) sind bei **wichtigen** Einrichtungen stets `.nein`.
    * Bei **wesentlichen Einrichtungen der öffentlichen Verwaltung** sind Art.-32-Abs.-5-Maßnahmen
      kraft Abs. 5 UAbs. 3 ebenfalls stets `.nein`.
    * Die **persönliche Haftung natürlicher Personen** (Art. 32 Abs. 6 i. V. m. Art. 33 Abs. 5)
      gilt hingegen für **beide** Einrichtungsarten (`.ja`). -/
theorem durchsetzungsasymmetrie_und_oeffentliche_verwaltung :
    let wichtigBeauftragter : DurchsetzungsSachverhalt :=
      { einrichtungsArt := .wichtig
        istOeffentlicheVerwaltung := false
        massnahme := .ueberwachungsbeauftragter
        vorherigeMassnahmenUnwirksam := some true
        nachfristFruchtlosAbgelaufen := some true
        mitgliedstaatSiehtDurchsetzungGegenOeffVerwVor := none }
    let wichtigLeitungsverbot : DurchsetzungsSachverhalt :=
      { wichtigBeauftragter with massnahme := .voruebergehendesLeitungsverbot }
    let wesentlichOeffVerwLeitungsverbot : DurchsetzungsSachverhalt :=
      { wichtigLeitungsverbot with
        einrichtungsArt := .wesentlich
        istOeffentlicheVerwaltung := true }
    let wesentlichPrivatOhneNachfrist : DurchsetzungsSachverhalt :=
      { wichtigLeitungsverbot with
        einrichtungsArt := .wesentlich
        nachfristFruchtlosAbgelaufen := some false }
    let wesentlichPrivatMitNachfrist : DurchsetzungsSachverhalt :=
      { wichtigLeitungsverbot with einrichtungsArt := .wesentlich }
    durchsetzungsmassnahmeZulaessig wichtigBeauftragter = .nein ∧
    durchsetzungsmassnahmeZulaessig wichtigLeitungsverbot = .nein ∧
    durchsetzungsmassnahmeZulaessig wesentlichOeffVerwLeitungsverbot = .nein ∧
    durchsetzungsmassnahmeZulaessig wesentlichPrivatOhneNachfrist = .nein ∧
    durchsetzungsmassnahmeZulaessig wesentlichPrivatMitNachfrist = .offen ∧
    persoenlicheHaftungArt32Abs6Anwendbar .wesentlich = .ja ∧
    persoenlicheHaftungArt32Abs6Anwendbar .wichtig = .ja := by
  decide

/-- **Exakte Schnittpunkt-Gleichheit bei 500 000 000 EUR Umsatz (Art. 34 Abs. 4 und Abs. 5)**:
    Sowohl bei wesentlichen Einrichtungen (`2 %` vs. `10 000 000 EUR`) als auch bei wichtigen
    Einrichtungen (`1,4 %` vs. `7 000 000 EUR`) liegt der exakte Übergangspunkt zwischen
    Festbetrag und Umsatzprozentsatz bei **500 000 000 EUR** weltweitem Vorjahresumsatz. -/
theorem art34_exakter_schnittpunkt_500mio :
    20 * schnittpunktUmsatzArt34Euro = 1000 * 10_000_000 ∧
    14 * schnittpunktUmsatzArt34Euro = 1000 * 7_000_000 := by
  decide

/-- **Zweiseitige Grenzwertsätze für Geldbußen gegen wesentliche Einrichtungen (Art. 34 Abs. 4)**:
    * Null-Umsatz-Untergrenze (`0 EUR`): `10 000 000 EUR` zulässig, `10 000 001 EUR` überschreitet.
    * Schnittpunkt (`500 000 000 EUR`): `10 000 000 EUR` zulässig, `10 000 001 EUR` überschreitet.
    * Erster Umsatzschritt über Schnittpunkt (`500 000 049` vs. `500 000 050 EUR`): erst ab
      `500 000 050 EUR` deckt `2 %` exakt `10 000 001 EUR`.
    * Umsatzbeispiel `1 000 000 000 EUR`: `20 000 000 EUR` zulässig, `20 000 001 EUR` überschreitet. -/
theorem art34_abs4_wesentlich_beidseitige_grenzen :
    imMindesthoechstbetragArt34 .wesentlich 10_000_000 0 = some true ∧
    imMindesthoechstbetragArt34 .wesentlich 10_000_001 0 = some false ∧
    imMindesthoechstbetragArt34 .wesentlich 10_000_000 500_000_000 = some true ∧
    imMindesthoechstbetragArt34 .wesentlich 10_000_001 500_000_000 = some false ∧
    imMindesthoechstbetragArt34 .wesentlich 10_000_001 500_000_049 = some false ∧
    imMindesthoechstbetragArt34 .wesentlich 10_000_001 500_000_050 = some true ∧
    imMindesthoechstbetragArt34 .wesentlich 20_000_000 1_000_000_000 = some true ∧
    imMindesthoechstbetragArt34 .wesentlich 20_000_001 1_000_000_000 = some false := by
  decide

/-- **Zweiseitige Grenzwertsätze für Geldbußen gegen wichtige Einrichtungen (Art. 34 Abs. 5)**:
    * Null-Umsatz-Untergrenze (`0 EUR`): `7 000 000 EUR` zulässig, `7 000 001 EUR` überschreitet.
    * Schnittpunkt (`500 000 000 EUR`): `7 000 000 EUR` zulässig, `7 000 001 EUR` überschreitet.
    * Erster Umsatzschritt über Schnittpunkt (`500 000 071` vs. `500 000 072 EUR`): erst ab
      `500 000 072 EUR` erreicht `1,4 %` (`14/1000`) mindestens `7 000 001 EUR`.
    * Umsatzbeispiel `1 000 000 000 EUR`: `14 000 000 EUR` zulässig, `14 000 001 EUR` überschreitet. -/
theorem art34_abs5_wichtig_beidseitige_grenzen :
    imMindesthoechstbetragArt34 .wichtig 7_000_000 0 = some true ∧
    imMindesthoechstbetragArt34 .wichtig 7_000_001 0 = some false ∧
    imMindesthoechstbetragArt34 .wichtig 7_000_000 500_000_000 = some true ∧
    imMindesthoechstbetragArt34 .wichtig 7_000_001 500_000_000 = some false ∧
    imMindesthoechstbetragArt34 .wichtig 7_000_001 500_000_071 = some false ∧
    imMindesthoechstbetragArt34 .wichtig 7_000_001 500_000_072 = some true ∧
    imMindesthoechstbetragArt34 .wichtig 14_000_000 1_000_000_000 = some true ∧
    imMindesthoechstbetragArt34 .wichtig 14_000_001 1_000_000_000 = some false := by
  decide

/-- **Zweiseitige Umsetzungsgrenzen für nationale Bußgeld-Höchstbeträge (Art. 34 Abs. 4–5 i. V. m.
    Art. 5 Mindestharmonisierung)** sowie **Art. 36 Sanktionsmitteilungsfrist** (`17. 01. 2025`). -/
theorem art34_nationale_umsetzung_und_art36_grenzen :
    nationalerHoechstbetragKonformArt34 .wesentlich 10_000_000 20 = .ja ∧
    nationalerHoechstbetragKonformArt34 .wesentlich 9_999_999 20 = .nein ∧
    nationalerHoechstbetragKonformArt34 .wesentlich 10_000_000 19 = .nein ∧
    nationalerHoechstbetragKonformArt34 .wichtig 7_000_000 14 = .ja ∧
    nationalerHoechstbetragKonformArt34 .wichtig 6_999_999 14 = .nein ∧
    nationalerHoechstbetragKonformArt34 .wichtig 7_000_000 13 = .nein ∧
    sanktionsmitteilungArt36Fristgerecht 20250117 = true ∧
    sanktionsmitteilungArt36Fristgerecht 20250118 = false := by
  decide

/-- **Monotonie**: Jeder im Mindesthöchstbetrag für wichtige Einrichtungen (Art. 34 Abs. 5)
    liegende Betrag liegt stets auch im Mindesthöchstbetrag für wesentliche Einrichtungen
    (Art. 34 Abs. 4). -/
theorem art34_wichtig_impliziert_wesentlich (b u : Nat)
    (h : imMindesthoechstbetragArt34 .wichtig b u = some true) :
    imMindesthoechstbetragArt34 .wesentlich b u = some true := by
  simp only [imMindesthoechstbetragArt34, mindestFestbetragEuroArt34,
    mindestUmsatzPromilleArt34, Option.some.injEq, decide_eq_true_eq] at h ⊢
  omega

/-- **Rechnerische Deckungsgleichheit von NIS-2 Art. 34 Abs. 4 mit DSGVO Art. 83 Abs. 4 Stufe 1**
    (für Unternehmen): Für alle Bußgeld- und Umsatzwerte stimmen die Schwellenwerte `10 Mio. EUR`
    und `2 %` exakt überein (struktureller Unterschied: NIS-2 normiert einen *Mindest*höchstbetrag
    für die nationale Umsetzung, DSGVO Art. 83 einen unmittelbaren Höchstbetrag). -/
theorem nis2_art34_abs4_deckungsgleich_mit_dsgvo_art83_stufe1 (b u : Nat) :
    imMindesthoechstbetragArt34 .wesentlich b u =
      some (EuLawLean.DSGVO.imBussgeldrahmenArt83 .stufe1 true b u) := by
  simp only [imMindesthoechstbetragArt34, mindestFestbetragEuroArt34,
    mindestUmsatzPromilleArt34, EuLawLean.DSGVO.imBussgeldrahmenArt83,
    EuLawLean.DSGVO.BussgeldStufe.festbetragEuro, EuLawLean.DSGVO.BussgeldStufe.prozentsatz,
    ite_true, Option.some.injEq]
  by_cases h : b ≤ 10_000_000 ∨ 1000 * b ≤ 20 * u
  · have h' : b ≤ 10_000_000 ∨ 100 * b ≤ 2 * u := by omega
    simp [h, h']
  · have h' : ¬(b ≤ 10_000_000 ∨ 100 * b ≤ 2 * u) := by omega
    simp [h, h']

/-- **Art. 34 Abs. 7 (Opt-out für öffentliche Verwaltung)**: Schließt der Mitgliedstaat Geldbußen
    gegen Einrichtungen der öffentlichen Verwaltung aus, ist selbst eine geringe Geldbuße
    unzulässig (`.nein`); bei Zulassung im nationalen Recht bleibt die konkrete Bemessung `.offen`. -/
theorem art34_abs7_oeffentliche_verwaltung_opt_out :
    let basis : BussgeldSachverhaltArt34 :=
      { einrichtungsArt := .wesentlich
        verstossGegenstand := .art21Risikomanagement
        istOeffentlicheVerwaltung := true
        nationalesBussgeldGegenOeffVerwErlaubt := some false
        busseEuro := 100_000
        weltweiterVorjahresumsatzEuro := 0
        hoehererNationalerHoechstbetragVorhanden := some false }
    geldbusseZulaessigArt34 basis = .nein ∧
    geldbusseZulaessigArt34 { basis with nationalesBussgeldGegenOeffVerwErlaubt := some true } = .offen ∧
    geldbusseZulaessigArt34 { basis with
      nationalesBussgeldGegenOeffVerwErlaubt := some true
      busseEuro := 10_000_001 } = .nein := by
  decide

/-- **Kumulierungsverbot Art. 35 Abs. 2 mit der DSGVO und einseitige Normasymmetrie**:
    * Verhängt eine DSGVO-Behörde eine Geldbuße nach Art. 58 Abs. 2 Buchst. i DSGVO für dasselbe
      Verhalten, ist eine NIS-2-Geldbuße nach Art. 34 zwingend gesperrt (`.nein`).
    * Bei einem **anderen Verhalten** oder ohne DSGVO-Geldbuße greift Art. 35 Abs. 2 nicht (`.ja`).
    * **Sonstige Durchsetzungsmaßnahmen** (z. B. verbindliche Anweisung, Leitungsverbot) bleiben
      nach Art. 35 Abs. 2 Satz 2 ausdrücklich zulässig (`true`).
    * In der **umgekehrten Reihenfolge** (`NIS-2-Buße zuerst → DSGVO-Art.-83-Buße`) dokumentiert
      der strukturelle Offenheits-Marker `dsgvoBusseNachNis2BusseGesperrtDurchArt35Abs2` (`.offen`),
      dass Art. 35 Abs. 2 NIS-2 keine sekundärrechtliche Sperre gegen DSGVO-Bußen enthält (allein
      Art. 50 GRC maßgeblich). -/
theorem art35_ne_bis_in_idem_und_asymmetrie :
    let basis : Art35Sachverhalt :=
      { einrichtungsArt := .wesentlich
        verstossGegenArt21Oder23 := true
        moeglicheDatenschutzverletzungArt4Nr12 := some true
        meldepflichtigNachArt33Dsgvo := some true
        dsgvoGeldbusseArt58Abs2iVerhaengt := some true
        dasselbeVerhalten := some true
        dsgvoBehoerdeInAnderemMs := some true }
    unterrichtungspflichtDsgvoArt35Abs1 basis = .ja ∧
    zusatzunterrichtungHeimatDsgvoArt35Abs3 basis = .ja ∧
    nis2GeldbusseNachArt35Abs2Unversperrt basis = .nein ∧
    nis2GeldbusseNachArt35Abs2Unversperrt { basis with dasselbeVerhalten := some false } = .ja ∧
    nis2GeldbusseNachArt35Abs2Unversperrt { basis with dsgvoGeldbusseArt58Abs2iVerhaengt := some false } = .ja ∧
    durchsetzungTrotzDsgvoBusseZulaessigArt35Abs2Satz2 .verbindlicheAnweisung = true ∧
    durchsetzungTrotzDsgvoBusseZulaessigArt35Abs2Satz2 .voruebergehendesLeitungsverbot = true ∧
    durchsetzungTrotzDsgvoBusseZulaessigArt35Abs2Satz2 .geldbusseArt34 = false ∧
    dsgvoBusseNachNis2BusseGesperrtDurchArt35Abs2 true true = .offen := by
  decide

/-- **Sonstige Verstöße (`.sonstigerVerstossArt36`) und Art. 32–34 bei
    Domänennamen-Registrierungsdiensten**:
    * Bei wesentlichen oder wichtigen Einrichtungen greifen für sonstige Verstöße (z. B. Art. 20,
      Art. 27, Art. 28) nicht die EU-Mindesthöchstbeträge der Art. 34 Abs. 4–5, sondern
      Art. 34 Abs. 1–3 und nationales Sanktionsrecht nach Art. 36 (daher `.offen` auch bei einem
      Betrag oberhalb der Art.-34-Abs.-4-Schwelle; bei öffentlicher Verwaltung mit Art.-34-Abs.-7-
      Opt-out bleibt die Geldbuße jedoch `.nein`).
    * Bei Domänennamen-Registrierungsdiensten (Art. 2 Abs. 4) greifen die Kataloge der Art. 32–34
      nicht (`.nein` bzw. `none` — bedeutet „kein Art.-32/33/34-Katalog“, ausdrücklich **nicht**
      Aufsichtsfreiheit, da Art. 31 Abs. 1 und Art. 36 fortgelten!). -/
theorem art34_sonstiger_verstoss_art36_und_domaenenregistrar :
    let sonstigerPrivat : BussgeldSachverhaltArt34 :=
      { einrichtungsArt := .wesentlich
        verstossGegenstand := .sonstigerVerstossArt36
        istOeffentlicheVerwaltung := false
        nationalesBussgeldGegenOeffVerwErlaubt := none
        busseEuro := 50_000_000
        weltweiterVorjahresumsatzEuro := 0
        hoehererNationalerHoechstbetragVorhanden := some false }
    let sonstigerOeffOptOut : BussgeldSachverhaltArt34 :=
      { sonstigerPrivat with
        istOeffentlicheVerwaltung := true
        nationalesBussgeldGegenOeffVerwErlaubt := some false }
    let registrarDurchsetzung : DurchsetzungsSachverhalt :=
      { einrichtungsArt := .domaenennamenRegistrierungsdienstSonderregime
        istOeffentlicheVerwaltung := false
        massnahme := .verbindlicheAnweisung
        vorherigeMassnahmenUnwirksam := some false
        nachfristFruchtlosAbgelaufen := some false
        mitgliedstaatSiehtDurchsetzungGegenOeffVerwVor := none }
    let registrarBusse : BussgeldSachverhaltArt34 :=
      { sonstigerPrivat with
        einrichtungsArt := .domaenennamenRegistrierungsdienstSonderregime
        verstossGegenstand := .art21Risikomanagement
        busseEuro := 1_000 }
    geldbusseZulaessigArt34 sonstigerPrivat = .offen ∧
    geldbusseZulaessigArt34 { sonstigerPrivat with einrichtungsArt := .wichtig } = .offen ∧
    geldbusseZulaessigArt34 sonstigerOeffOptOut = .nein ∧
    aufsichtsmassnahmeZulaessig .domaenennamenRegistrierungsdienstSonderregime
      .reaktivExPostMitAnhaltspunkt .vorOrtOderExterneKontrolle (some true) = .nein ∧
    durchsetzungsmassnahmeZulaessig registrarDurchsetzung = .nein ∧
    persoenlicheHaftungArt32Abs6Anwendbar .domaenennamenRegistrierungsdienstSonderregime = .nein ∧
    imMindesthoechstbetragArt34 .domaenennamenRegistrierungsdienstSonderregime 1_000 0 = none ∧
    geldbusseZulaessigArt34 registrarBusse = .nein := by
  decide

/-- **Gesamtbeweis zu Art. 2 Abs. 8 (Teilbefreiung erhält Kapitel-VII-Aufsicht)**:
    Wird eine wesentliche Einrichtung nach Art. 2 Abs. 8 für bestimmte Verteidigungs- oder
    Sicherheitstätigkeiten von Art. 21 und Art. 23 teilbefreit, bleibt sie `.wesentlich` — Art. 20
    (Governance), Art. 27 (ENISA-Register) sowie die Aufsichts- und Durchsetzungsbefugnisse nach
    Kapitel VII (Art. 32) bleiben aktiv, während ausschließlich Art. 21 und Art. 23 für diese
    Tätigkeiten ruhen. -/
theorem art2_abs8_teilbefreiung_kapitel_VII_aufsicht_bleibt_aktiv :
    let daten : UnternehmensDaten :=
      { beschaeftigte := 300
        jahresumsatzEuro := 80_000_000
        jahresbilanzsummeEuro := 60_000_000
        oeffentlicheBeteiligungMind25Prozent := false
        aggregierteKlasseMitPartnern := some none
        mitgliedstaatWendetUnabhaengigkeitErwG16An := some false }
    let sAbs8 : GeltungsSachverhalt :=
      { datum := datumAnwendungsbeginn
        rolle := .sonstigeAnhangI .digitaleInfrastruktur
        groessenDaten := some daten
        erbringtDiensteOderTaetigkeitInUnion := some true
        istJustizParlamentOderZentralbank := some false
        oeffentlicheVerwaltungSicherheitVerteidigungStrafverfolgung := some false
        nationaleAusnahmeSicherheitArt2Abs8 := some .art21UndArt23
        doraArt2Abs4NationalAusgenommen := some false
        istKritischeEinrichtungCER := some false
        einstufungArt2Abs2BbisE := some .nichtEingestuft
        altBetreiberWesentlicherDiensteArt3Abs1g := some false
        mitgliedstaatNutztOptInArt2Abs5 := some false }
    let art := klassifiziereEinrichtung sAbs8
    let durchsetzung : DurchsetzungsSachverhalt :=
      { einrichtungsArt := art
        istOeffentlicheVerwaltung := false
        massnahme := .verbindlicheAnweisung
        vorherigeMassnahmenUnwirksam := some false
        nachfristFruchtlosAbgelaufen := some false
        mitgliedstaatSiehtDurchsetzungGegenOeffVerwVor := none }
    art = .wesentlich ∧
    art20GovernanceAnwendbar sAbs8 = .ja ∧
    art27RegisterpflichtAnwendbar sAbs8 true = .ja ∧
    art21RisikomanagementAnwendbar sAbs8 = .nein ∧
    art23MeldepflichtAnwendbar sAbs8 = .nein ∧
    aufsichtsmassnahmeZulaessig art .proaktivExAnte
      .informationsZugangsOderNachweisAnforderung (some true) = .ja ∧
    durchsetzungsmassnahmeZulaessig durchsetzung = .offen ∧
    persoenlicheHaftungArt32Abs6Anwendbar art = .ja := by
  decide

end EuLawLean.NIS2
