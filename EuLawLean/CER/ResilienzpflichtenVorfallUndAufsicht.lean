import EuLawLean.CER.GeltungSektorenUndEinstufung

/-!
# CER-Richtlinie (RL (EU) 2022/2557): Resilienzpflichten, Zuverlässigkeitsüberprüfungen, Vorfallmeldung, europäische Bedeutung und Aufsicht (Art. 6 Abs. 3–5, Art. 11–22)

Rechtsakt und Fassung:
* **Richtlinie (EU) 2022/2557 des Europäischen Parlaments und des Rates vom 14. Dezember 2022**
  über die Resilienz kritischer Einrichtungen und zur Aufhebung der Richtlinie 2008/114/EG des
  Rates (CER-Richtlinie), Amtsblatt der Europäischen Union Nr. L 333 vom 27. 12. 2022, S. 164–198
  (CELEX `32022L2557`; DE/EN/FR unverändert; sprachlich begrenzte Berichtigungen
  `32022L2557R(01)` vom 30. 3. 2023 [FI/HR] und `32022L2557R(02)` vom 16. 10. 2025 [HU]).

CELLAR- und Mehrsprachenprüfung (DE/EN/FR, Stand Dezember 2026):
* **Art. 14 Abs. 1 Buchst. b (verifizierte DE/EN- vs. FR-Sprachabweichung):**
  - DE/EN: Zugriff auf Räumlichkeiten, Informationen **oder** Kontrollsysteme (alternativ — erfasst
    auch einen reinen Fernzugriff auf ein Kontrollsystem ohne Zugang zu Räumlichkeiten).
  - FR: verbindet Räumlichkeiten und Informations- oder Kontrollsysteme mit „*et*“ (isoliert
    kumulativ gelesen).
* **Art. 14 Abs. 1 Buchst. c (verifizierte DE- vs. EN/FR-Sprachabweichung):**
  - DE: „für die Besetzung von Positionen, die unter die in den Buchstaben a **und** b festgelegten
    Kriterien fallen“ (isoliert kumulativ gelesen).
  - EN/FR: ausdrücklich die Kriterien der Buchstaben a **oder** b (erfasst auch Bewerbungen für
    eine sensible Funktion nach Buchst. a ohne Zugriffsberechtigung nach Buchst. b).
* **Art. 21 Abs. 5 Satz 2 (verifizierte DE- vs. EN/FR-Sprachfassungsdivergenz):**
  - DE: „… in Bezug auf eine **in den Anwendungsbereich dieser Richtlinie** fallende Einrichtung
    auszuüben, die gemäß der vorliegenden Richtlinie als kritische Einrichtung eingestuft wurde.“
    (mehrdeutiger / tautologischer Verweis auf die CER-Richtlinie selbst, im Widerspruch zu DE
    ErwG 40: „in den Anwendungsbereich **jener** Richtlinie fallende Einrichtung“).
  - EN: *„in relation to an entity **under that Directive** that has been identified as a critical
    entity under this Directive“* (`that Directive` = NIS-2-RL (EU) 2022/2555).
  - FR: *„à l’égard d’une entité **relevant de ladite directive** qui a été désignée en tant
    qu’entité critique en vertu de la présente directive“* (`ladite directive` = NIS-2-RL).
  - Kompetenzvorbehalt: Auch bei isolierter DE-Lesart entsteht durch ein Amtshilfeersuchen keine
    Aufsichts- oder Durchsetzungsbefugnis einer NIS-2-Behörde gegenüber einem NIS-2-fremden
    Adressaten.
* **Art. 21 Abs. 2 (sprachübergreifend identische Formulierung in DE, EN und FR):**
  Alle drei Amtssprachen formulieren die behördliche Informations- und Auditnachweis-Befugnis
  des Art. 21 Abs. 2 ausdrücklich für „Einrichtungen gemäß der Richtlinie (EU) 2022/2555, die die
  Mitgliedstaaten gemäß dieser Richtlinie als kritische Einrichtungen eingestuft haben“. Ein
  praktisch tragfähiger Restfall setzt voraus, dass eine Einrichtung trotz Art. 2 Abs. 3 NIS-2
  außerhalb der NIS-2-RL liegt und zugleich trotz Art. 8 CER in Kapitel VI CER verbleibt.
* **Art. 15 Abs. 1 UAbs. 1 Satz 2 vs. ErwG 33 (sprachübergreifende Ankerspannung in DE/EN/FR):**
  - Operativer **Art. 15 Abs. 1**: Erstmeldung spätestens 24 Stunden nach Bewusstwerden,
    „gegebenenfalls gefolgt von einem ausführlichen Bericht spätestens einen Monat **danach**“
    (EN: *„no later than one month thereafter“*; FR: *„au plus tard un mois après“* — Anknüpfung
    an die Erstmeldung).
  - **ErwG 33**: „spätestens einen Monat **nach dem Sicherheitsvorfall**“ (EN: *„no later than
    one month after the incident“*; FR: *„au plus tard un mois après l’incident“*).
  - Rangverhältnis (EuGH Rs. C-162/97, *Nilsson*, Rn. 54): ErwG 33 kann Art. 15 Abs. 1 auslegen,
    begründet aber mangels Bindungswirkung keine eigenständige strengere Pflicht neben dem
    operativen Artikeltext; die Modellierung dokumentiert dieses Auslegungsrisiko.

Modelliert:
* **Art. 6 Abs. 3–5 & Art. 12 Abs. 1–2**: Mitteilung an die Einrichtung und an die NIS-2-Behörde
  binnen **1 Monat** nach Ermittlung (Art. 6 Abs. 3–4), **10-monatige Anlauffrist** ab Mitteilung
  für die Anwendbarkeit von Kapitel III (Art. 6 Abs. 3 UAbs. 2), vorgezogene **9-Monats-Frist**
  für die erste Risikobewertung durch die kritische Einrichtung („Ungeachtet der in Artikel 6
  Absatz 3 Unterabsatz 2 festgelegten Frist“, Art. 12 Abs. 1) und **4-Jahres-Zyklus**, sofortiger
  Wegfall der Kapitel-III-Pflichten bei Herabstufung ab Erhalt der Mitteilung (Art. 6 Abs. 5 Satz 3)
  sowie Anerkennung bestehender Risikobewertungen nach anderen Rechtsakten (Art. 12 Abs. 2 UAbs. 2).
* **Art. 13 Abs. 1–4**: Alle **6 verpflichtenden Resilienzmaßnahmen-Bereiche** (Buchst. a–f),
  Einbeziehung von Personal externer Dienstleister (Abs. 1 UAbs. 2), Resilienzplan oder
  gleichwertige Dokumente einschl. behördlicher Gleichwertigkeitserklärung (Abs. 2) sowie
  Benennung eines Verbindungsbeauftragten (Abs. 3).
* **Art. 14 Abs. 1–3**: Mitgliedstaatlicher Rechtsrahmen für Zuverlässigkeitsüberprüfungen,
  hinreichend begründeter Fall unter Berücksichtigung der MS-Risikobewertung, 3 rollengebundene
  Personenkategorien (Abs. 1 Buchst. a–c), Verhältnismäßigkeit, strikte Notwendigkeit und
  ausschließliche Zweckbindung (Abs. 2), Identitätsprüfung und positionsbezogene
  Strafregisterprüfung über ECRIS mit **10-Arbeitstage-Antwortfrist** (Abs. 3) sowie Wahrung
  von DSGVO (`VO (EU) 2016/679`) und JI-RL (`RL (EU) 2016/680`).
* **Art. 15 Abs. 1–4**: Unverzügliche Meldung erheblich störender Sicherheitsvorfälle,
  **24-Stunden-Erstmeldung** ab Bewusstwerden mit ausdrücklichem Vorbehalt operativer
  Unmöglichkeit, ausführlicher Bericht binnen **1 Monat** (mit beiden Lesarten `Art. 15 Abs. 1`
  vs. `ErwG 33`), die **3 Erheblichkeitsparameter** (Abs. 1 Buchst. a–c), Kommissionsmeldung
  bei `≥ 6` betroffenen Mitgliedstaaten (Abs. 1 UAbs. 2) sowie gesetzliches Haftungsprivileg
  (Abs. 2 Satz 2).
* **Art. 17–18**: Kritische Einrichtungen von besonderer Bedeutung für Europa (`≥ 6`
  Mitgliedstaaten, kumulative Kriterien Art. 17 Abs. 1 Buchst. a–c, Art.-8-Ausschluss),
  Beratungsmissionen (Antrag des ermittelnden MS oder Kommission/andere MS *mit Zustimmung* des
  ermittelnden MS, Art. 18 Abs. 1–2) und **3-Monats-Berichtsfrist** (Art. 18 Abs. 4).
* **Art. 21–22**: Aufsichts- und Durchsetzungsbefugnisse (Abs. 1–3), Verfahrensgarantien
  (Abs. 4), Art.-8- / Art.-1-Abs.-3- / Art.-1-Abs.-7-Sperren, Lesarten zu Art. 21 Abs. 2 und
  Art. 21 Abs. 5 Satz 2 sowie Sanktionsanforderungen (Art. 22).

Nicht modelliert:
* Unverbindliche Leitlinien und Durchführungsrechtsakte der Kommission nach Art. 13 Abs. 5–6 und
  Art. 18 Abs. 6 sowie die Zusammensetzung der CER-Gruppe (Art. 19) und Kommissionsunterstützung
  (Art. 20).
* Konkrete nationale Bußgeldtatbestände und Bußgeldhöhen (Art. 22 überlässt die Ausgestaltung
  den Mitgliedstaaten nach den Grundsätzen wirksam, verhältnismäßig, abschreckend).
-/

namespace EuLawLean.CER

open EuLawLean

/-! ## Wörtliche Zitate (`32022L2557`, Art. 6 Abs. 3–5, Art. 11–18, Art. 21–22, ErwG 33 & 40) -/

def art6_3 : Zitat := zitat "32022L2557" "Art. 6 Abs. 3"
  "Jeder Mitgliedstaat erstellt eine Liste der gemäß Absatz 2 ermittelten kritischen Einrichtungen \
  und stellt sicher, dass diesen kritischen Einrichtungen innerhalb eines Monats nach der \
  entsprechenden Ermittlung ihre Einstufung als kritische Einrichtung mitgeteilt wird. \
  Unbeschadet des Artikels 8 informieren die Mitgliedstaaten diese kritischen Einrichtungen über \
  ihre Verpflichtungen nach Kapiteln III und IV sowie über den Zeitpunkt, ab dem diese \
  Verpflichtungen auf sie Anwendung finden. Die Mitgliedstaaten informieren die kritischen \
  Einrichtungen in den in den Nummern 3, 4 und 8 der Tabelle des Anhangs genannten Sektoren \
  darüber, dass sie keine Verpflichtungen nach Kapiteln III und IV haben, es sei denn, in den \
  nationalen Maßnahmen ist etwas anderes bestimmt. Für die betreffenden kritischen Einrichtungen \
  gilt Kapitel III nach Ablauf von zehn Monaten ab dem Zeitpunkt der in Unterabsatz 1 des \
  vorliegenden Absatzes genannten Mitteilung."

def art6_4 : Zitat := zitat "32022L2557" "Art. 6 Abs. 4"
  "Die Mitgliedstaaten stellen sicher, dass ihre nach dieser Richtlinie zuständigen Behörden den \
  zuständigen Behörden gemäß der Richtlinie (EU) 2022/2555 innerhalb eines Monats nach der \
  entsprechenden Einstufung die Identität der kritischen Einrichtungen mitteilen, die sie gemäß \
  diesem Artikel ermittelt haben."

def art6_5 : Zitat := zitat "32022L2557" "Art. 6 Abs. 5"
  "Die Mitgliedstaaten überprüfen die in Absatz 3 genannten Liste der ermittelten kritischen \
  Einrichtungen im Bedarfsfall, mindestens jedoch alle vier Jahre, und aktualisieren sie \
  gegebenenfalls."

def art6_5_satz3 : Zitat := zitat "32022L2557" "Art. 6 Abs. 5 Satz 3"
  "Darüber hinaus stellen die Mitgliedstaaten sicher, dass Einrichtungen, die nach einer solchen \
  Aktualisierung nicht mehr als kritische Einrichtung eingestuft werden, hiervon rechtzeitig in \
  Kenntnis gesetzt und darüber informiert werden, dass sie ab dem Tag des Erhalts dieser \
  Mitteilung nicht mehr den Verpflichtungen nach Kapitel III unterliegen."

def art11_1 : Zitat := zitat "32022L2557" "Art. 11 Abs. 1"
  "Die Mitgliedstaaten konsultieren einander gegebenenfalls in Bezug auf kritische Einrichtungen \
  zur Sicherstellung der einheitlichen Anwendung dieser Richtlinie."

def art12_1 : Zitat := zitat "32022L2557" "Art. 12 Abs. 1"
  "Ungeachtet der in Artikel 6 Absatz 3 Unterabsatz 2 festgelegten Frist, stellen die \
  Mitgliedstaaten sicher, dass kritische Einrichtungen innerhalb von neun Monaten nach Erhalt der \
  in Artikel 6 Absatz 3 genannten Mitteilung und anschließend im Bedarfsfall, mindestens jedoch \
  alle vier Jahre, eine Risikobewertung auf der Grundlage der Risikobewertungen durch \
  Mitgliedstaaten und anderer entsprechender Informationsquellen durchführen, um alle \
  entsprechenden Risiken zu bewerten, die die Erbringung ihrer wesentlichen Dienste (im Folgenden \
  „Risikobewertung durch kritische Einrichtungen“) stören könnten."

def art12_2_uabs2 : Zitat := zitat "32022L2557" "Art. 12 Abs. 2 UAbs. 2"
  "Hat eine kritische Einrichtung aufgrund von Verpflichtungen aus anderen Rechtsakten, die für \
  ihre Risikobewertung durch kritische Einrichtungen relevant sind, andere Risikobewertungen \
  vorgenommen oder Dokumente erstellt, so kann sie diese Bewertungen und Dokumente verwenden, um \
  die in diesem Artikel festgelegten Anforderungen zu erfüllen."

def art13_1_einleitung : Zitat := zitat "32022L2557" "Art. 13 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass die kritischen Einrichtungen auf der Grundlage der von \
  den Mitgliedstaaten bereitgestellten entsprechenden Informationen über die Risikobewertung durch \
  Mitgliedstaaten sowie den Ergebnissen der Risikobewertung durch kritische Einrichtungen \
  geeignete und verhältnismäßige technische, sicherheitsbezogene und organisatorische Maßnahmen \
  zur Gewährleistung ihrer Resilienz ergreifen, unter anderem Maßnahmen, die erforderlich sind, um"

def art13_1_uabs2 : Zitat := zitat "32022L2557" "Art. 13 Abs. 1 UAbs. 2"
  "Für die Zwecke von Unterabsatz 1 Buchstabe e stellen die Mitgliedstaaten sicher, dass kritische \
  Einrichtungen das Personal externer Dienstleister bei der Festlegung der Kategorien von \
  Personal, das kritische Funktionen wahrnimmt, berücksichtigt;"

def art13_2_3 : Zitat := zitat "32022L2557" "Art. 13 Abs. 2–3"
  "Die Mitgliedstaaten stellen sicher, dass kritische Einrichtungen über einen Resilienzplan oder \
  ein gleichwertiges Dokument oder Dokumente, in denen die Maßnahmen gemäß Absatz 1 beschrieben \
  werden, verfügen und diese anwenden."

def art13_3 : Zitat := zitat "32022L2557" "Art. 13 Abs. 3"
  "Die Mitgliedstaaten stellen sicher, dass jede kritische Einrichtung einen \
  Verbindungsbeauftragten oder eine Person mit vergleichbarer Aufgabenstellung als Ansprechpartner \
  für die zuständigen Behörden benennt."

def art14_1 : Zitat := zitat "32022L2557" "Art. 14 Abs. 1"
  "Die Mitgliedstaaten legen die Bedingungen fest, unter denen eine kritische Einrichtung in \
  hinreichend begründeten Fällen und unter Berücksichtigung der Risikobewertung durch \
  Mitgliedstaaten Anträge auf Zuverlässigkeitsüberprüfungen von Personen stellen darf, die a) \
  sensible Funktionen in oder zugunsten der kritischen Einrichtung innehaben, insbesondere in \
  Bezug auf die Resilienz der kritischen Einrichtung; b) berechtigt sind, über einen direkten \
  Zugriff oder Fernzugriff auf ihre Räumlichkeiten, Informationen oder Kontrollsysteme zu \
  verfügen, auch im Zusammenhang mit der Sicherheit der kritischen Einrichtung; c) für die \
  Besetzung von Positionen, die unter die in den Buchstaben a und b festgelegten Kriterien fallen, \
  in Betracht gezogen werden."

def art14_2 : Zitat := zitat "32022L2557" "Art. 14 Abs. 2"
  "Anträge gemäß Absatz 1 des vorliegenden Artikels werden innerhalb eines angemessenen \
  Zeitrahmens geprüft und im Einklang mit dem nationalen Recht und Verfahren sowie dem \
  entsprechenden und geltenden Unionsrecht — einschließlich der Verordnung (EU) 2016/679 und der \
  Richtlinie (EU) 2016/680 des Europäischen Parlaments und des Rates (37) — bearbeitet. \
  Zuverlässigkeitsüberprüfungen müssen verhältnismäßig und strikt auf das Notwendige beschränkt \
  sein. Sie werden ausschließlich zum Zweck der Bewertung eines potenziellen Sicherheitsrisikos \
  für die betreffende kritische Einrichtung durchgeführt."

def art14_3 : Zitat := zitat "32022L2557" "Art. 14 Abs. 3"
  "Eine in Absatz 1 genannte Zuverlässigkeitsüberprüfung muss mindestens a) sich der Identität der \
  Person, die einer Zuverlässigkeitsüberprüfung unterzogen wird, vergewissern; b) eine \
  Strafregisterprüfung der Person in Bezug auf Straftaten, die für eine spezifische Position \
  relevant sind, enthalten."

def art14_3_ecris : Zitat := zitat "32022L2557" "Art. 14 Abs. 3 UAbs. 2"
  "Die in Artikel 3 Absatz 1 des Rahmenbeschlusses 2009/315/JI und Artikel 3 Nummer 5 der \
  Verordnung (EU) 2019/816 genannten Zentralbehörden beantworten Ersuchen um solche Informationen \
  im Einklang mit Artikel 8 Absatz 1 des Rahmenbeschlusses 2009/315/JI innerhalb von zehn \
  Arbeitstagen nach Eingang des Ersuchens gemäß Artikel 8 Absatz 1 des Rahmenbeschlusses \
  2009/315/JI."

def art15_1 : Zitat := zitat "32022L2557" "Art. 15 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass die kritischen Einrichtungen der zuständigen Behörde \
  Sicherheitsvorfälle, die die Erbringung wesentlicher Dienste erheblich stören oder erheblich \
  stören könnten, unverzüglich melden. Die Mitgliedstaaten stellen sicher, dass außer wenn dies in \
  operativer Hinsicht nicht möglich ist, kritische Einrichtungen eine erste Meldung bis spätestens \
  24 Stunden, nachdem sie sich eines Sicherheitsvorfalls bewusst geworden sind, übermitteln, \
  gegebenenfalls gefolgt von einem ausführlichen Bericht spätestens einen Monat danach."

def art15_1_uabs2 : Zitat := zitat "32022L2557" "Art. 15 Abs. 1 UAbs. 2"
  "Hat ein Sicherheitsvorfall erhebliche Auswirkungen auf die Kontinuität der Erbringung \
  wesentlicher Dienste für oder in sechs oder mehr Mitgliedstaaten oder könnte er solche \
  Auswirkungen haben, so melden die zuständigen Behörden der vom Sicherheitsvorfall betroffenen \
  Mitgliedstaaten diesen Sicherheitsvorfall der Kommission."

def art15_2_haftung : Zitat := zitat "32022L2557" "Art. 15 Abs. 2"
  "Solche Meldungen begründen keine höhere Haftung der betreffenden kritischen Einrichtung."

def erwg33_monatsfrist : Zitat := zitat "32022L2557" "ErwG 33"
  "Der Erstmeldung sollte gegebenenfalls spätestens einen Monat nach dem Sicherheitsvorfall ein \
  ausführlicher Bericht folgen."

def art17_1 : Zitat := zitat "32022L2557" "Art. 17 Abs. 1"
  "Eine Einrichtung gilt als kritische Einrichtung von besonderer Bedeutung für Europa, wenn sie \
  a) gemäß Artikel 6 Absatz 1 als kritische Einrichtung eingestuft wurde, b) für bzw. in sechs \
  oder mehr Mitgliedstaaten dieselben oder ähnliche wesentliche Dienste erbringt und c) gemäß \
  Absatz 3 dieses Artikels gemeldet wurde."

def art17_4 : Zitat := zitat "32022L2557" "Art. 17 Abs. 4"
  "Dieses Kapitel gilt für die betreffende kritische Einrichtung von besonderer Bedeutung für \
  Europa ab dem Tag des Eingangs der in Absatz 3 genannten Mitteilung."

def art18_1_2 : Zitat := zitat "32022L2557" "Art. 18 Abs. 1–2"
  "(1) Auf Antrag eines Mitgliedstaats, der eine kritische Einrichtung von besonderer Bedeutung für \
  Europa als kritische Einrichtung gemäß Artikel 6 Absatz 1 ermittelt hat, organisiert die \
  Kommission eine Beratungsmission zur Bewertung der Maßnahmen, die jene kritische Einrichtung \
  ergriffen hat, um ihren Verpflichtungen gemäß Kapitel III nachzukommen. (2) Aus eigenem \
  Entschluss oder auf Antrag eines oder mehrerer Mitgliedstaaten, für den/die bzw. in dem/denen \
  der wesentliche Dienst erbracht wird, und vorausgesetzt, der Mitgliedstaat, der eine kritische \
  Einrichtung von besonderer Bedeutung für Europa als kritische Einrichtung gemäß Artikel 6 \
  Absatz 1 ermittelt hat, stimmt dem zu, organisiert die Kommission eine Beratungsmission nach \
  Absatz 1 des vorliegenden Artikels."

def art18_4_satz1 : Zitat := zitat "32022L2557" "Art. 18 Abs. 4"
  "Die Beratungsmission erstattet der Kommission, dem Mitgliedstaat, der eine kritische \
  Einrichtung von besonderer Bedeutung für Europa als kritische Einrichtung gemäß Artikel 6 \
  Absatz 1 ermittelt hat, den Mitgliedstaaten, für die bzw. in denen der wesentliche Dienst \
  erbracht wird, und der betreffenden kritischen Einrichtung innerhalb von drei Monaten nach \
  Abschluss der Beratungsmission über ihre Ergebnisse Bericht."

def art21_1 : Zitat := zitat "32022L2557" "Art. 21 Abs. 1"
  "Im Hinblick auf die Beurteilung, ob die Einrichtungen, die die Mitgliedstaaten gemäß Artikel 6 \
  Absatz 1 als kritische Einrichtungen eingestuft haben, die in dieser Richtlinie festgelegten \
  Verpflichtungen erfüllen, stellen die Mitgliedstaaten sicher, dass die zuständigen Behörden über \
  die Befugnisse und Mittel verfügen, um a) Vor-Ort-Kontrollen der kritischen Infrastruktur und \
  der Räumlichkeiten, die die kritische Einrichtung für die Erbringung ihrer wesentlichen Dienste \
  nutzt, und externe Aufsichtsmaßnahmen bezüglich der von kritischen Einrichtungen ergriffenen \
  Maßnahmen gemäß Artikel 13 durchzuführen; b) Audits bei kritischen Einrichtungen durchzuführen \
  oder anzuordnen."

def art21_2 : Zitat := zitat "32022L2557" "Art. 21 Abs. 2"
  "Die Mitgliedstaaten stellen sicher, dass die zuständigen Behörden über die Befugnisse und \
  Mittel verfügen, von den Einrichtungen gemäß der Richtlinie (EU) 2022/2555, die die \
  Mitgliedstaaten gemäß dieser Richtlinie als kritische Einrichtungen eingestuft haben, — wenn \
  dies für die Wahrnehmung ihrer Aufgaben gemäß dieser Richtlinie erforderlich ist — zu verlangen, \
  dass sie innerhalb einer von diesen Behörden festgelegten angemessenen Frist Folgendes \
  übermitteln:"

def art21_4 : Zitat := zitat "32022L2557" "Art. 21 Abs. 4"
  "Die Mitgliedstaaten stellen sicher, dass die in den Absätzen 1, 2 und 3 vorgesehenen Befugnisse \
  nur vorbehaltlich angemessener Garantien ausgeübt werden können."

def art21_5 : Zitat := zitat "32022L2557" "Art. 21 Abs. 5"
  "Zu diesem Zweck stellen die Mitgliedstaaten sicher, dass nach dieser Richtlinie zuständige \
  Behörden die zuständigen Behörden gemäß der Richtlinie (EU) 2022/2555 ersuchen können, ihre \
  Aufsichts- und Durchsetzungsbefugnisse in Bezug auf eine in den Anwendungsbereich dieser \
  Richtlinie fallende Einrichtung auszuüben, die gemäß der vorliegenden Richtlinie als kritische \
  Einrichtung eingestuft wurde."

def erwg40_jener_richtlinie : Zitat := zitat "32022L2557" "ErwG 40"
  "die gemäß der Richtlinie (EU) 2022/2555 zuständigen Behörden ersuchen können, ihre Aufsichts- \
  und Durchsetzungsbefugnisse in Bezug auf eine in den Anwendungsbereich jener Richtlinie fallende \
  Einrichtung auszuüben, die gemäß der vorliegenden Richtlinie als eine kritische Einrichtung \
  eingestuft wurde."

def art22_zitat : Zitat := zitat "32022L2557" "Art. 22"
  "Die Mitgliedstaaten erlassen Vorschriften über Sanktionen, die bei Verstößen gegen die gemäß \
  dieser Richtlinie erlassenen nationalen Vorschriften zu verhängen sind, und treffen alle für die \
  Anwendung der Sanktionen erforderlichen Maßnahmen. Die vorgesehenen Sanktionen müssen wirksam, \
  verhältnismäßig und abschreckend sein. Die Mitgliedstaaten teilen der Kommission diese \
  Vorschriften und Maßnahmen bis zum 17. Oktober 2024 mit und melden ihr umgehend etwaige spätere \
  diesbezügliche Änderungen."

/-! ## Mitteilungs-, Anlauf- und Risikobewertungsfristen (Art. 6 Abs. 3–5, Art. 12 Abs. 1–2) -/

/-- Höchstfrist für die Mitteilung der Einstufung an die kritische Einrichtung (Art. 6 Abs. 3)
    sowie an die NIS-2-Behörde (Art. 6 Abs. 4): **1 Monat** nach Ermittlung. -/
def mitteilungNachErmittlungMaxMonate : Nat := 1

/-- Anlauffrist für die Geltung des Kapitels III ab dem Zeitpunkt der Mitteilung nach Art. 6 Abs. 3
    UAbs. 2: **10 Monate**. -/
def kapitelIIIAnlaufFristMonate : Nat := 10

/-- Frist für die erstmalige Risikobewertung durch die kritische Einrichtung nach Erhalt der
    Mitteilung gemäß **Art. 12 Abs. 1** („Ungeachtet der in Artikel 6 Absatz 3 Unterabsatz 2
    festgelegten Frist“): **9 Monate** (somit 1 Monat *vor* dem allgemeinen Kapitel-III-Beginn!). -/
def erstRisikobewertungFristMonate : Nat := 9

/-- Höchstzyklus für nachfolgende Risikobewertungen durch die kritische Einrichtung (Art. 12 Abs. 1):
    mindestens alle **4 Jahre**. -/
def folgeRisikobewertungZyklusJahre : Nat := 4

/-- Prüft die 1-Monats-Mitteilungsfrist nach Art. 6 Abs. 3 UAbs. 1 bzw. Art. 6 Abs. 4. -/
def mitteilungsfristArt6Abs3Eingehalten (dauerNachErmittlung : MonatsDauer) : Bool :=
  innerhalbMonate dauerNachErmittlung mitteilungNachErmittlungMaxMonate

/-- Prüft, ob Kapitel III zeitlich bereits anwendbar ist (Art. 6 Abs. 3 UAbs. 2: nach Ablauf von
    **10 Monaten** ab dem Zeitpunkt der Mitteilung). -/
def kapitelIIIZeitlichAnwendbarNachMitteilung (dauerSeitMitteilung : MonatsDauer) : Bool :=
  mindestensMonate dauerSeitMitteilung kapitelIIIAnlaufFristMonate

/-- Prüft die 9-Monats-Frist für die erstmalige Risikobewertung durch die kritische Einrichtung
    (Art. 12 Abs. 1: innerhalb von 9 Monaten nach Erhalt der Mitteilung nach Art. 6 Abs. 3). -/
def erstRisikobewertungFristEingehaltenArt12 (dauerSeitMitteilung : MonatsDauer) : Bool :=
  innerhalbMonate dauerSeitMitteilung erstRisikobewertungFristMonate

/-- Prüft den 4-Jahres-Zyklus für Folge-Risikobewertungen nach Art. 12 Abs. 1. -/
def folgeRisikobewertungZyklusEingehaltenArt12 (jahreSeitLetzterBewertung : Nat) : Bool :=
  jahreSeitLetzterBewertung ≤ folgeRisikobewertungZyklusJahre

/-- Sachverhalt zur Prüfung der Risikobewertungspflicht durch eine kritische Einrichtung
    nach **Art. 12 Abs. 1–2** (inkl. Herabstufung nach Art. 6 Abs. 5 Satz 3). -/
structure RisikobewertungSachverhaltArt12 where
  /-- Unterliegt die Einrichtung materiell Kapitel III (insb. nicht nach Art. 8, Art. 1 Abs. 3
      oder Art. 1 Abs. 7 freigestellt)? -/
  kapitelIIIMateriellAnwendbar : Option Bool
  /-- Art. 6 Abs. 5 Satz 3: Wurde der Einrichtung bereits mitgeteilt, dass sie nicht mehr als
      kritische Einrichtung eingestuft ist (sofortiger Wegfall von Kapitel III ab Erhalt)? -/
  herabstufungsMitteilungErhaltenArt6Abs5 : Option Bool
  /-- Handelt es sich um die erstmalige Risikobewertung (9-Monats-Frist ab Mitteilung)? -/
  istErstbewertung : Bool
  /-- Verstrichene Zeit seit Erhalt der Mitteilung nach Art. 6 Abs. 3 (für Erstbewertung). -/
  dauerSeitMitteilung : MonatsDauer
  /-- Verstrichene Jahre seit letzter Risikobewertung (für Folgebewertung). -/
  jahreSeitLetzterBewertung : Nat
  /-- Art. 12 Abs. 2 UAbs. 1: Trägt die Bewertung allen relevanten natürlichen und vom Menschen
      verursachten Risiken sowie sektorübergreifenden/grenzüberschreitenden Abhängigkeiten Rechnung? -/
  alleRisikenUndAbhaengigkeitenBewertet : Option Bool
  /-- Art. 12 Abs. 2 UAbs. 2: Besteht eine behördlich als vollständig entsprechend erklärte
      Risikobewertung nach einem anderen Rechtsakt? -/
  bestehendeBewertungAlsVollEntsprechendErklaert : Option Bool
deriving DecidableEq, Repr

/-- Informationsordnung auf `RisikobewertungSachverhaltArt12`. -/
def risikobewertungArt12InfoLe (r₁ r₂ : RisikobewertungSachverhaltArt12) : Prop :=
  r₁.istErstbewertung = r₂.istErstbewertung ∧
  r₁.dauerSeitMitteilung = r₂.dauerSeitMitteilung ∧
  r₁.jahreSeitLetzterBewertung = r₂.jahreSeitLetzterBewertung ∧
  optionBoolInfoLe r₁.kapitelIIIMateriellAnwendbar r₂.kapitelIIIMateriellAnwendbar ∧
  optionBoolInfoLe r₁.herabstufungsMitteilungErhaltenArt6Abs5
    r₂.herabstufungsMitteilungErhaltenArt6Abs5 ∧
  optionBoolInfoLe r₁.alleRisikenUndAbhaengigkeitenBewertet
    r₂.alleRisikenUndAbhaengigkeitenBewertet ∧
  optionBoolInfoLe r₁.bestehendeBewertungAlsVollEntsprechendErklaert
    r₂.bestehendeBewertungAlsVollEntsprechendErklaert

/-- Gesamtprüfung der Risikobewertungspflicht nach **Art. 12 Abs. 1–2** i. V. m. **Art. 6 Abs. 5 Satz 3**.
    * Bei Nichtanwendbarkeit von Kapitel III oder nach Erhalt einer Herabstufungsmitteilung nach
      Art. 6 Abs. 5 Satz 3 besteht keine Pflicht mehr (`.ja` i. S. v. kein Verstoß).
    * Sonst müssen Frist (9 Monate Erstbewertung bzw. `≤ 4` Jahre Folgebewertung) UND inhaltliche
      Bewertung (oder eine als vollständig entsprechend erklärte bestehende Bewertung nach Art. 12
      Abs. 2 UAbs. 2) erfüllt sein. -/
def risikobewertungKonformArt12 (r : RisikobewertungSachverhaltArt12) : Ergebnis :=
  let pflichtEntfallen :=
    ergebnisOder (optionBoolNichtZuErgebnis r.kapitelIIIMateriellAnwendbar)
      (optionBoolZuErgebnis r.herabstufungsMitteilungErhaltenArt6Abs5)
  let fristOk : Ergebnis :=
    boolZuErgebnis (if r.istErstbewertung then
      erstRisikobewertungFristEingehaltenArt12 r.dauerSeitMitteilung
    else
      folgeRisikobewertungZyklusEingehaltenArt12 r.jahreSeitLetzterBewertung)
  let inhaltOk : Ergebnis :=
    ergebnisOder (optionBoolZuErgebnis r.alleRisikenUndAbhaengigkeitenBewertet)
      (optionBoolZuErgebnis r.bestehendeBewertungAlsVollEntsprechendErklaert)
  ergebnisOder pflichtEntfallen (ergebnisUnd fristOk inhaltOk)

theorem risikobewertungKonformArt12_monoton
    {r₁ r₂ : RisikobewertungSachverhaltArt12} (h : risikobewertungArt12InfoLe r₁ r₂) :
    ergebnisInfoLe (risikobewertungKonformArt12 r₁) (risikobewertungKonformArt12 r₂) := by
  rcases h with ⟨he, hd, hj, hk, hh, ha, hb⟩
  unfold risikobewertungKonformArt12
  rw [he, hd, hj]
  apply ergebnisOder_monoton
  · exact ergebnisOder_monoton (optionBoolNichtZuErgebnis_monoton hk) (optionBoolZuErgebnis_monoton hh)
  · apply ergebnisUnd_monoton (ergebnisInfoLe_refl _)
    exact ergebnisOder_monoton (optionBoolZuErgebnis_monoton ha) (optionBoolZuErgebnis_monoton hb)

/-! ## Resilienzmaßnahmen, Resilienzplan und sektorale Gleichwertigkeit (Art. 13) -/

/-- Alle **6 verpflichtenden Maßnahmenbereiche** der Resilienz kritischer Einrichtungen nach
    **Art. 13 Abs. 1 UAbs. 1 Buchst. a bis f**. -/
inductive ResilienzMassnahmenBereichArt13 where
  /-- Buchst. a: Verhinderung von Sicherheitsvorfällen (Katastrophenvorsorge, Klimaanpassung). -/
  | vorfallverhinderungUndKlimaanpassung
  /-- Buchst. b: Angemessener physischer Schutz (Zäune, Sperren, Überwachung, Zugangskontrollen). -/
  | physischerSchutz
  /-- Buchst. c: Reaktion, Abwehr und Folgenbegrenzung (Risiko- und Krisenmanagement, Alarmabläufe). -/
  | reaktionAbwehrFolgenbegrenzung
  /-- Buchst. d: Wiederherstellung nach Sicherheitsvorfällen (Betriebskontinuität, alternative Lieferketten). -/
  | wiederherstellungUndLieferketten
  /-- Buchst. e: Sicherheitsmanagement hinsichtlich der Mitarbeiter (kritische Funktionen,
      Zugangsrechte, Zuverlässigkeitsüberprüfungen Art. 14, Schulungen/Qualifikationen). -/
  | mitarbeiterSicherheitsmanagement
  /-- Buchst. f: Sensibilisierung des Personals (Schulungen, Informationsmaterial, Übungen). -/
  | sensibilisierungSchulungUebungen
deriving DecidableEq, Repr

namespace ResilienzMassnahmenBereichArt13

def alle : List ResilienzMassnahmenBereichArt13 :=
  [ .vorfallverhinderungUndKlimaanpassung, .physischerSchutz, .reaktionAbwehrFolgenbegrenzung,
    .wiederherstellungUndLieferketten, .mitarbeiterSicherheitsmanagement,
    .sensibilisierungSchulungUebungen ]

theorem alle_laenge : alle.length = 6 := rfl
theorem alle_nodup : alle.Nodup := by decide
theorem mem_alle (m : ResilienzMassnahmenBereichArt13) : m ∈ alle := by cases m <;> decide

end ResilienzMassnahmenBereichArt13

/-- Sachverhalt zur Prüfung der Resilienzpflichten nach **Art. 13 Abs. 1–3**. -/
structure ResilienzPlanSachverhaltArt13 where
  /-- Materiell unter Kapitel III (und 10-Monats-Anlauffrist nach Art. 6 Abs. 3 UAbs. 2 abgelaufen)? -/
  kapitelIIIAktiv : Option Bool
  /-- Umsetzung der 6 Maßnahmenbereiche nach Art. 13 Abs. 1 Buchst. a–f. -/
  massnahmeUmgesetzt : ResilienzMassnahmenBereichArt13 → Option Bool
  /-- Art. 13 Abs. 1 UAbs. 2: Personal externer Dienstleister bei der Festlegung kritischer
      Funktionen nach Buchst. e berücksichtigt? -/
  externeDienstleisterBeruecksichtigt : Option Bool
  /-- Art. 13 Abs. 2 Satz 1: Resilienzplan oder gleichwertige(s) Dokument(e) vorhanden und angewandt? -/
  resilienzplanVorhandenUndAngewandt : Option Bool
  /-- Art. 13 Abs. 3: Verbindungsbeauftragter oder vergleichbare Ansprechperson benannt? -/
  verbindungsbeauftragterBenannt : Option Bool
  /-- Art. 13 Abs. 1 Einleitung: Maßnahmen angemessen und verhältnismäßig (Wertung)? -/
  angemessenUndVerhaeltnismaessig : Option Bool
  /-- Art. 13 Abs. 2 Satz 3: Hat die zuständige Behörde bestehende Maßnahmen nach anderen
      Rechtsakten als vollständig den Anforderungen des Art. 13 entsprechend erklärt? -/
  bestehendeMassnahmenAlsVollEntsprechendErklaert : Option Bool

/-- Prüft kumulativ alle 6 Maßnahmenbereiche des Art. 13 Abs. 1 Buchst. a–f. -/
def alleSechsResilienzBereicheErfuellt (f : ResilienzMassnahmenBereichArt13 → Option Bool) : Ergebnis :=
  ResilienzMassnahmenBereichArt13.alle.foldl
    (fun acc b => ergebnisUnd acc (optionBoolZuErgebnis (f b))) .ja

theorem alleSechsResilienzBereicheErfuellt_monoton
    {f₁ f₂ : ResilienzMassnahmenBereichArt13 → Option Bool}
    (hf : ∀ b, optionBoolInfoLe (f₁ b) (f₂ b)) :
    ergebnisInfoLe (alleSechsResilienzBereicheErfuellt f₁)
      (alleSechsResilienzBereicheErfuellt f₂) := by
  unfold alleSechsResilienzBereicheErfuellt ResilienzMassnahmenBereichArt13.alle
  simp only [List.foldl]
  repeat' apply ergebnisUnd_monoton
  all_goals first | exact ergebnisInfoLe_refl _ | exact optionBoolZuErgebnis_monoton (hf _)

/-- Gesamtprüfung der Resilienzpflichten nach **Art. 13 Abs. 1–3**:
    * Bei Nichtanwendbarkeit von Kapitel III kein Verstoß (`.ja` i. S. v. pflichtenfrei).
    * Die behördliche Erklärung vollständiger Gleichwertigkeit bestehender Maßnahmen nach
      **Art. 13 Abs. 2 Satz 3** deckt ausschließlich die in Abs. 1 genannten technischen,
      sicherheitsbezogenen und organisatorischen Maßnahmen ab. Sie ersetzt ausdrücklich **weder**
      die Pflicht zu einem vorhandenen und angewandten Resilienzplan (oder gleichwertigen
      Dokumenten nach **Art. 13 Abs. 2 Satz 1–2**) **noch** die Benennung eines
      Verbindungsbeauftragten (**Art. 13 Abs. 3**)! -/
def resilienzPflichtenErfuelltArt13 (r : ResilienzPlanSachverhaltArt13) : Ergebnis :=
  let pflichtfrei := optionBoolNichtZuErgebnis r.kapitelIIIAktiv
  let massnahmenAbs1 :=
    ergebnisOder (optionBoolZuErgebnis r.bestehendeMassnahmenAlsVollEntsprechendErklaert)
      (ergebnisUnd (alleSechsResilienzBereicheErfuellt r.massnahmeUmgesetzt)
        (ergebnisUnd (optionBoolZuErgebnis r.externeDienstleisterBeruecksichtigt)
          (optionBoolZuErgebnis r.angemessenUndVerhaeltnismaessig)))
  let gesamtErfuellt :=
    ergebnisUnd massnahmenAbs1
      (ergebnisUnd (optionBoolZuErgebnis r.resilienzplanVorhandenUndAngewandt)
        (optionBoolZuErgebnis r.verbindungsbeauftragterBenannt))
  ergebnisOder pflichtfrei gesamtErfuellt

theorem resilienzPflichtenErfuelltArt13_monoton
    {r₁ r₂ : ResilienzPlanSachverhaltArt13}
    (hk : optionBoolInfoLe r₁.kapitelIIIAktiv r₂.kapitelIIIAktiv)
    (hm : ∀ b, optionBoolInfoLe (r₁.massnahmeUmgesetzt b) (r₂.massnahmeUmgesetzt b))
    (he : optionBoolInfoLe r₁.externeDienstleisterBeruecksichtigt r₂.externeDienstleisterBeruecksichtigt)
    (hp : optionBoolInfoLe r₁.resilienzplanVorhandenUndAngewandt r₂.resilienzplanVorhandenUndAngewandt)
    (hv : optionBoolInfoLe r₁.verbindungsbeauftragterBenannt r₂.verbindungsbeauftragterBenannt)
    (ha : optionBoolInfoLe r₁.angemessenUndVerhaeltnismaessig r₂.angemessenUndVerhaeltnismaessig)
    (hg : optionBoolInfoLe r₁.bestehendeMassnahmenAlsVollEntsprechendErklaert
      r₂.bestehendeMassnahmenAlsVollEntsprechendErklaert) :
    ergebnisInfoLe (resilienzPflichtenErfuelltArt13 r₁)
      (resilienzPflichtenErfuelltArt13 r₂) := by
  unfold resilienzPflichtenErfuelltArt13
  apply ergebnisOder_monoton (optionBoolNichtZuErgebnis_monoton hk)
  apply ergebnisUnd_monoton
  · apply ergebnisOder_monoton (optionBoolZuErgebnis_monoton hg)
    apply ergebnisUnd_monoton (alleSechsResilienzBereicheErfuellt_monoton hm)
    exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton he) (optionBoolZuErgebnis_monoton ha)
  · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hp) (optionBoolZuErgebnis_monoton hv)

/-! ## Zuverlässigkeitsüberprüfungen und ECRIS (Art. 14) -/

/-- Personenkategorien für zulässige Anträge auf Zuverlässigkeitsüberprüfungen nach
    **Art. 14 Abs. 1 Buchst. a–c** (systematische Lesart im Einklang mit DE/EN zu Buchst. b und
    EN/FR zu Buchst. c; die Sprachabweichungen in Buchst. b [FR „et“] und Buchst. c [DE „a und b“]
    werden zusätzlich über `LesartArt14Abs1BuchstB`, `LesartArt14Abs1BuchstC` und
    `personErfasstNachArt14Abs1` explizit modelliert). -/
inductive ZuverlaessigkeitsPersonenkategorieArt14 where
  /-- Buchst. a: Personen mit sensiblen Funktionen in oder zugunsten der kritischen Einrichtung. -/
  | sensibleFunktion
  /-- Buchst. b: Personen mit direktem Zugriff oder Fernzugriff auf Räumlichkeiten, Informationen
      oder Kontrollsysteme (DE/EN alternativ „oder“; FR verbindet Räumlichkeiten sowie
      Informations- und Kontrollsysteme mit „et“). -/
  | direktOderFernzugriff
  /-- Buchst. c: Bewerber für Positionen nach Buchst. a oder b (EN/FR ausdrücklich „oder“;
      DE nennt wörtlich „in den Buchstaben a und b festgelegten Kriterien“). -/
  | bewerberFuerSensibleOderZugriffsPosition
  /-- Sonstige Beschäftigte ohne Bezug zu Buchst. a–c (unzulässiger Anlass!). -/
  | sonstigeOhneBezug
deriving DecidableEq, Repr

/-- Ist die Personenkategorie nach der systematischen Lesart des Art. 14 Abs. 1 Buchst. a–c
    grundsätzlich überprüfungsfähig? -/
def ZuverlaessigkeitsPersonenkategorieArt14.istZulaessig :
    ZuverlaessigkeitsPersonenkategorieArt14 → Bool
  | .sonstigeOhneBezug => false
  | _ => true

/-- Auslegungslesart zur DE/EN-vs.-FR-Sprachabweichung in **Art. 14 Abs. 1 Buchst. b**:
    * `.deEnAlternativOder`: DE und EN nennen Zugriff auf Räumlichkeiten, Informationen **oder**
      Kontrollsysteme (auch ein reiner Fernzugriff auf ein Kontrollsystem ohne Räumlichkeitszugang
      genügt).
    * `.frKumulativEt`: FR verbindet Räumlichkeiten und Informations- oder Kontrollsysteme mit
      „*et*“ (isoliert gelesen wäre neben dem Systemzugriff zusätzlich Zugang zu Räumlichkeiten
      erforderlich). -/
inductive LesartArt14Abs1BuchstB where
  | deEnAlternativOder
  | frKumulativEt
deriving DecidableEq, Repr

/-- Auslegungslesart zur DE-vs.-EN/FR-Sprachabweichung in **Art. 14 Abs. 1 Buchst. c**:
    * `.enFrAlternativOder`: EN und FR verweisen ausdrücklich auf die Kriterien der Buchstaben
      a **oder** b (systematische Lesart: auch Bewerbungen für eine sensible Funktion nach Buchst. a
      ohne Zugriffsberechtigung nach Buchst. b sind erfasst).
    * `.deWortlautKumulativUnd`: Isolierter deutscher Wortlaut („in den Buchstaben a **und** b
      festgelegten Kriterien“) — würde Bewerber nur bei kumulativem Vorliegen von a und b erfassen. -/
inductive LesartArt14Abs1BuchstC where
  | enFrAlternativOder
  | deWortlautKumulativUnd
deriving DecidableEq, Repr

/-- Detailliertes Positions- und Bewerbungsprofil zur Abgrenzung der beiden Sprachabweichungen in
    **Art. 14 Abs. 1 Buchst. b und c**. -/
structure PersonenProfilArt14Abs1 where
  /-- Bewerbung auf eine Position (Buchst. c) vs. bereits bestehende Funktion/Berechtigung (a/b). -/
  istBewerberBuchstC : Bool
  /-- Buchst. a: Sensible Funktion in oder zugunsten der kritischen Einrichtung. -/
  sensibleFunktionBuchstA : Bool
  /-- Buchst. b Teil 1: Direkter Zugriff oder Fernzugriff auf Räumlichkeiten. -/
  zugriffAufRaeumlichkeiten : Bool
  /-- Buchst. b Teil 2: Direkter Zugriff oder Fernzugriff auf Informationen oder Kontrollsysteme. -/
  zugriffAufInformationenOderKontrollsysteme : Bool
deriving DecidableEq, Repr

/-- Prüft das Kriterium des **Art. 14 Abs. 1 Buchst. b** unter expliziter Lesart `lB`. -/
def erfuelltBuchstBArt14 (lB : LesartArt14Abs1BuchstB) (p : PersonenProfilArt14Abs1) : Bool :=
  match lB with
  | .deEnAlternativOder =>
    p.zugriffAufRaeumlichkeiten || p.zugriffAufInformationenOderKontrollsysteme
  | .frKumulativEt =>
    p.zugriffAufRaeumlichkeiten && p.zugriffAufInformationenOderKontrollsysteme

/-- Prüft die persönliche Erfassung nach **Art. 14 Abs. 1 Buchst. a–c** unter beiden
    Sprachfassungs-Lesarten (`lB` für Buchst. b, `lC` für Buchst. c). -/
def personErfasstNachArt14Abs1
    (lB : LesartArt14Abs1BuchstB)
    (lC : LesartArt14Abs1BuchstC)
    (p : PersonenProfilArt14Abs1) : Bool :=
  let a := p.sensibleFunktionBuchstA
  let b := erfuelltBuchstBArt14 lB p
  if !p.istBewerberBuchstC then
    a || b
  else
    match lC with
    | .enFrAlternativOder => a || b
    | .deWortlautKumulativUnd => a && b

/-- ECRIS-Antwortfrist der Zentralbehörden nach **Art. 14 Abs. 3 UAbs. 2** i. V. m. Art. 8 Abs. 1
    Rahmenbeschluss 2009/315/JI: **10 Arbeitstage** nach Eingang des Ersuchens. -/
def ecrisAntwortFristArbeitstageArt14 : Nat := 10

/-- Prüft die 10-Arbeitstage-ECRIS-Antwortfrist (Art. 14 Abs. 3 UAbs. 2). -/
def ecrisAntwortFristEingehaltenArt14 (arbeitstage : Nat) : Bool :=
  arbeitstage ≤ ecrisAntwortFristArbeitstageArt14

/-- Sachverhalt zur Rechtmäßigkeitsprüfung einer Zuverlässigkeitsüberprüfung nach **Art. 14 Abs. 1–3**. -/
structure ZuverlaessigkeitsPruefungSachverhaltArt14 where
  kategorie : ZuverlaessigkeitsPersonenkategorieArt14
  /-- Art. 14 Abs. 1: Hat der Mitgliedstaat gesetzliche Bedingungen/Ermächtigung festgelegt UND
      erfolgt der Antrag in einem hinreichend begründeten Fall unter Berücksichtigung der
      MS-Risikobewertung? -/
  nationaleBedingungenUndBegruendeterFall : Option Bool
  /-- Art. 14 Abs. 2 Satz 2: Verhältnismäßig und strikt auf das Notwendige beschränkt? -/
  verhaeltnismaessigUndStriktNotwendig : Option Bool
  /-- Art. 14 Abs. 2 Satz 3: Ausschließlich zum Zweck der Bewertung eines potenziellen
      Sicherheitsrisikos für die kritische Einrichtung durchgeführt? -/
  ausschliesslicherSicherheitszweck : Option Bool
  /-- Art. 14 Abs. 3 Buchst. a: Identitätsprüfung erfolgt? -/
  identitaetGeprueft : Option Bool
  /-- Art. 14 Abs. 3 Buchst. b: Strafregisterprüfung beschränkt auf positionsrelevante Straftaten? -/
  strafregisterPositionsrelevant : Option Bool
  /-- Art. 14 Abs. 2 Satz 1: Einklang mit nationalem Recht sowie DSGVO (`VO (EU) 2016/679`, insb.
      Art. 10) und JI-RL (`RL (EU) 2016/680`) gewahrt? -/
  datenschutzUndNationalrechtGewahrt : Option Bool
deriving DecidableEq, Repr

/-- Prüft die Unionsrechtskonformität einer Zuverlässigkeitsüberprüfung nach **Art. 14 Abs. 1–3**. -/
def zuverlaessigkeitsueberpruefungZulaessigArt14
    (z : ZuverlaessigkeitsPruefungSachverhaltArt14) : Ergebnis :=
  if !z.kategorie.istZulaessig then
    .nein
  else
    ergebnisUnd (optionBoolZuErgebnis z.nationaleBedingungenUndBegruendeterFall)
      (ergebnisUnd (optionBoolZuErgebnis z.verhaeltnismaessigUndStriktNotwendig)
        (ergebnisUnd (optionBoolZuErgebnis z.ausschliesslicherSicherheitszweck)
          (ergebnisUnd (optionBoolZuErgebnis z.identitaetGeprueft)
            (ergebnisUnd (optionBoolZuErgebnis z.strafregisterPositionsrelevant)
              (optionBoolZuErgebnis z.datenschutzUndNationalrechtGewahrt)))))

theorem zuverlaessigkeitsueberpruefungZulaessigArt14_monoton
    {z₁ z₂ : ZuverlaessigkeitsPruefungSachverhaltArt14}
    (hk : z₁.kategorie = z₂.kategorie)
    (h1 : optionBoolInfoLe z₁.nationaleBedingungenUndBegruendeterFall
      z₂.nationaleBedingungenUndBegruendeterFall)
    (h2 : optionBoolInfoLe z₁.verhaeltnismaessigUndStriktNotwendig
      z₂.verhaeltnismaessigUndStriktNotwendig)
    (h3 : optionBoolInfoLe z₁.ausschliesslicherSicherheitszweck
      z₂.ausschliesslicherSicherheitszweck)
    (h4 : optionBoolInfoLe z₁.identitaetGeprueft z₂.identitaetGeprueft)
    (h5 : optionBoolInfoLe z₁.strafregisterPositionsrelevant z₂.strafregisterPositionsrelevant)
    (h6 : optionBoolInfoLe z₁.datenschutzUndNationalrechtGewahrt
      z₂.datenschutzUndNationalrechtGewahrt) :
    ergebnisInfoLe (zuverlaessigkeitsueberpruefungZulaessigArt14 z₁)
      (zuverlaessigkeitsueberpruefungZulaessigArt14 z₂) := by
  unfold zuverlaessigkeitsueberpruefungZulaessigArt14
  rw [hk]
  split
  · exact ergebnisInfoLe_refl _
  · repeat' apply ergebnisUnd_monoton
    all_goals first
      | exact optionBoolZuErgebnis_monoton h1
      | exact optionBoolZuErgebnis_monoton h2
      | exact optionBoolZuErgebnis_monoton h3
      | exact optionBoolZuErgebnis_monoton h4
      | exact optionBoolZuErgebnis_monoton h5
      | exact optionBoolZuErgebnis_monoton h6

/-! ## Meldung von Sicherheitsvorfällen (Art. 15) -/

/-- Höchstfrist für die Erstmeldung eines Sicherheitsvorfalls ab Bewusstwerden (Art. 15 Abs. 1):
    **24 Stunden** (vorbehaltlich operativer Unmöglichkeit). -/
def erstmeldungMaxStundenArt15 : Nat := 24

/-- Höchstfrist für den ausführlichen Bericht (Art. 15 Abs. 1): **1 Monat**. -/
def ausfuehrlicherBerichtMaxMonateArt15 : Nat := 1

/-- Mitgliedstaaten-Schwelle für die Weiterleitung/Meldung eines Sicherheitsvorfalls an die
    Kommission nach **Art. 15 Abs. 1 UAbs. 2**: **6 oder mehr Mitgliedstaaten**. -/
def kommissionsMeldungSchwelleMsArt15 : Nat := 6

/-- Die 3 gesetzlichen Erheblichkeitsparameter nach **Art. 15 Abs. 1 UAbs. 1 Buchst. a–c**. -/
inductive ErheblichkeitsParameterArt15 where
  | anzahlUndAnteilBetroffenerNutzer
  | dauerDerStoerung
  | betroffenesUndIsoliertesGeografischesGebiet
deriving DecidableEq, Repr

namespace ErheblichkeitsParameterArt15

def alle : List ErheblichkeitsParameterArt15 :=
  [ .anzahlUndAnteilBetroffenerNutzer, .dauerDerStoerung,
    .betroffenesUndIsoliertesGeografischesGebiet ]

theorem alle_laenge : alle.length = 3 := rfl
theorem alle_nodup : alle.Nodup := by decide
theorem mem_alle (p : ErheblichkeitsParameterArt15) : p ∈ alle := by cases p <;> decide

end ErheblichkeitsParameterArt15

/-- Auslegungslesart zum Fristbeginn des **ausführlichen Monatsberichts** (sprachübergreifende
    Ankerspannung zwischen operativem Art. 15 Abs. 1 und ErwG 33 in DE, EN und FR):
    * `.art15Abs1AbErstmeldung`: Verbindlicher operativer Wortlaut des **Art. 15 Abs. 1**
      („spätestens einen Monat **danach**“ / EN *„one month thereafter“* / FR *„un mois après“* —
      Anker ist die Erstmeldung).
    * `.erwg33AbSicherheitsvorfall`: Nicht verbindlicher Erwägungsgrund **ErwG 33** („spätestens
      einen Monat **nach dem Sicherheitsvorfall**“ / EN *„one month after the incident“* / FR
      *„un mois après l’incident“*). Nach EuGH Rs. C-162/97 (*Nilsson*, Rn. 54) kann ein
      Erwägungsgrund den Artikel auslegen, begründet aber keine eigenständige strengere Pflicht;
      diese Lesart dokumentiert daher das praktische **Auslegungsrisiko** bei verspäteter Entdeckung. -/
inductive LesartArt15MonatsfristAnker where
  | art15Abs1AbErstmeldung
  | erwg33AbSicherheitsvorfall
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung einer Vorfallmeldung nach **Art. 15 Abs. 1–2**. -/
structure VorfallMeldungSachverhaltArt15 where
  /-- Art. 15 Abs. 1 Satz 1: Stört der Sicherheitsvorfall die Erbringung wesentlicher Dienste
      erheblich oder könnte er sie erheblich stören (anhand der Parameter a–c)?
      Bei `some false` besteht keine Meldepflicht nach Art. 15 Abs. 1! -/
  erheblicheStoerungOderPotenzial : Option Bool
  /-- Stunden zwischen Bewusstwerden des Sicherheitsvorfalls und Übermittlung der Erstmeldung. -/
  stundenBisErstmeldung : Nat
  /-- Art. 15 Abs. 1 Satz 1 („unverzüglich“): Wurde ohne vermeidbare Verzögerung gemeldet? -/
  unverzueglichGemeldet : Option Bool
  /-- Art. 15 Abs. 1 Satz 2 („außer wenn dies in operativer Hinsicht nicht möglich ist“):
      War die Einhaltung der 24-Stunden-Frist in operativer Hinsicht unmöglich? -/
  operativUnmoeglich : Option Bool
  /-- Art. 15 Abs. 1 Satz 2 („gegebenenfalls gefolgt von einem ausführlichen Bericht“):
      Ist nach Art/Umfang des Vorfalls ein ausführlicher Monatsbericht erforderlich? -/
  ausfuehrlicherBerichtErforderlich : Option Bool
  /-- Dauer zwischen Erstmeldung und ausführlichem Bericht (Anker Art. 15 Abs. 1). -/
  dauerBerichtAbErstmeldung : MonatsDauer
  /-- Dauer zwischen Sicherheitsvorfall und ausführlichem Bericht (Anker ErwG 33). -/
  dauerBerichtAbVorfall : MonatsDauer
  /-- Art. 15 Abs. 1 UAbs. 2: Zahl der Mitgliedstaaten, für oder in denen erhebliche Auswirkungen
      auf die Kontinuität wesentlicher Dienste bestehen oder bestehen könnten. -/
  betroffeneMitgliedstaaten : Nat
deriving DecidableEq, Repr

/-- Prüft die Erfüllung/Fristgerechtigkeit der **Erstmeldung** nach **Art. 15 Abs. 1** unter
    Auswertung der Meldepflicht-Schwelle (`erheblicheStoerungOderPotenzial`):
    * Fehlt eine erhebliche Störung bzw. ein Störungspotenzial (`erheblicheStoerungOderPotenzial =
      some false`), besteht keine Meldepflicht nach Art. 15 Abs. 1 → `.ja` (kein Fristverstoß).
    * Bei bestehender Meldepflicht (`some true`):
      - Unverzügliche Meldung ist stets erforderlich (`unverzueglichGemeldet = some false` → `.nein`).
      - Bei `≤ 24 h` entscheidet allein `unverzueglichGemeldet` (`some true` → `.ja`, `none` → `.offen`).
      - Bei `> 24 h` führt fehlende operative Unmöglichkeit (`operativUnmoeglich = some false`)
        zwingend zu `.nein`; bei bestätigter operativer Unmöglichkeit (`some true`) entscheidet
        weiterhin `unverzueglichGemeldet`, bei `none` ehrlich `.offen`.
    * Ist die Erheblichkeit unbekannt (`none`), liefert eine fristgerechte Meldung `.ja` und eine
      verspätete Meldung ehrlich `.offen`.
    Wichtiger Unterschied zu NIS-2 Art. 23 Abs. 4 Buchst. a („in jedem Fall aber innerhalb von
    24 Stunden“ ohne operative Ausnahme)! -/
def erstmeldungFristgerechtArt15 (v : VorfallMeldungSachverhaltArt15) : Ergebnis :=
  let pflichtfrei := optionBoolNichtZuErgebnis v.erheblicheStoerungOderPotenzial
  let frist24OderOperativUnmoeglich : Ergebnis :=
    if v.stundenBisErstmeldung ≤ erstmeldungMaxStundenArt15 then
      .ja
    else
      optionBoolZuErgebnis v.operativUnmoeglich
  let fristOk :=
    ergebnisUnd (optionBoolZuErgebnis v.unverzueglichGemeldet) frist24OderOperativUnmoeglich
  ergebnisOder pflichtfrei fristOk

theorem erstmeldungFristgerechtArt15_monoton
    {v₁ v₂ : VorfallMeldungSachverhaltArt15}
    (he : optionBoolInfoLe v₁.erheblicheStoerungOderPotenzial v₂.erheblicheStoerungOderPotenzial)
    (hs : v₁.stundenBisErstmeldung = v₂.stundenBisErstmeldung)
    (hu : optionBoolInfoLe v₁.unverzueglichGemeldet v₂.unverzueglichGemeldet)
    (ho : optionBoolInfoLe v₁.operativUnmoeglich v₂.operativUnmoeglich) :
    ergebnisInfoLe (erstmeldungFristgerechtArt15 v₁) (erstmeldungFristgerechtArt15 v₂) := by
  unfold erstmeldungFristgerechtArt15
  rw [hs]
  apply ergebnisOder_monoton (optionBoolNichtZuErgebnis_monoton he)
  apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hu)
  split
  · exact ergebnisInfoLe_refl _
  · exact optionBoolZuErgebnis_monoton ho

/-- Prüft die 1-Monats-Frist für den **ausführlichen Bericht** nach **Art. 15 Abs. 1** (bzw.
    Auslegungsrisiko **ErwG 33**) unter expliziter Auswertung sowohl der **Erheblichkeit**
    (`erheblicheStoerungOderPotenzial`) als auch der **Erforderlichkeit** („gegebenenfalls“,
    `ausfuehrlicherBerichtErforderlich`):
    * Ist die Störung nicht erheblich (`some false`) ODER ist ein ausführlicher Bericht nicht
      erforderlich (`some false`), besteht keine Berichtspflicht → `.ja`.
    * Andernfalls gilt bei fristgerechter Vorlage `.ja`, bei Überschreitung (und bestätigter
      Erheblichkeit sowie Erforderlichkeit) `.nein`, bei unbekannter Erheblichkeit oder
      Erforderlichkeit und Fristüberschreitung ehrlich `.offen`. -/
def ausfuehrlicherBerichtFristgerechtArt15
    (lesart : LesartArt15MonatsfristAnker) (v : VorfallMeldungSachverhaltArt15) : Ergebnis :=
  let pflichtfrei :=
    ergebnisOder (optionBoolNichtZuErgebnis v.erheblicheStoerungOderPotenzial)
      (optionBoolNichtZuErgebnis v.ausfuehrlicherBerichtErforderlich)
  let dauer :=
    match lesart with
    | .art15Abs1AbErstmeldung => v.dauerBerichtAbErstmeldung
    | .erwg33AbSicherheitsvorfall => v.dauerBerichtAbVorfall
  let fristOk := boolZuErgebnis (innerhalbMonate dauer ausfuehrlicherBerichtMaxMonateArt15)
  ergebnisOder pflichtfrei fristOk

theorem ausfuehrlicherBerichtFristgerechtArt15_monoton
    (lesart : LesartArt15MonatsfristAnker)
    {v₁ v₂ : VorfallMeldungSachverhaltArt15}
    (he : optionBoolInfoLe v₁.erheblicheStoerungOderPotenzial v₂.erheblicheStoerungOderPotenzial)
    (hb : optionBoolInfoLe v₁.ausfuehrlicherBerichtErforderlich v₂.ausfuehrlicherBerichtErforderlich)
    (hd1 : v₁.dauerBerichtAbErstmeldung = v₂.dauerBerichtAbErstmeldung)
    (hd2 : v₁.dauerBerichtAbVorfall = v₂.dauerBerichtAbVorfall) :
    ergebnisInfoLe (ausfuehrlicherBerichtFristgerechtArt15 lesart v₁)
      (ausfuehrlicherBerichtFristgerechtArt15 lesart v₂) := by
  unfold ausfuehrlicherBerichtFristgerechtArt15
  cases lesart <;> simp only [hd1, hd2]
  · apply ergebnisOder_monoton _ (ergebnisInfoLe_refl _)
    exact ergebnisOder_monoton (optionBoolNichtZuErgebnis_monoton he)
      (optionBoolNichtZuErgebnis_monoton hb)
  · apply ergebnisOder_monoton _ (ergebnisInfoLe_refl _)
    exact ergebnisOder_monoton (optionBoolNichtZuErgebnis_monoton he)
      (optionBoolNichtZuErgebnis_monoton hb)

/-- **Art. 15 Abs. 1 UAbs. 2 (reine Schwellenprüfung)**: Erreicht die Zahl der betroffenen
    Mitgliedstaaten die gesetzliche Schwelle (`≥ 6` Mitgliedstaaten)? -/
def kommissionsMeldungErforderlichArt15 (betroffeneMs : Nat) : Bool :=
  betroffeneMs ≥ kommissionsMeldungSchwelleMsArt15

/-- **Art. 15 Abs. 1 UAbs. 2 (Gesamtprüfung inkl. Erheblichkeit)**: Müssen die zuständigen
    Behörden der betroffenen Mitgliedstaaten den Sicherheitsvorfall an die Kommission melden? -/
def kommissionsMeldungPflichtArt15 (v : VorfallMeldungSachverhaltArt15) : Ergebnis :=
  ergebnisUnd (optionBoolZuErgebnis v.erheblicheStoerungOderPotenzial)
    (boolZuErgebnis (kommissionsMeldungErforderlichArt15 v.betroffeneMitgliedstaaten))

theorem kommissionsMeldungPflichtArt15_monoton
    {v₁ v₂ : VorfallMeldungSachverhaltArt15}
    (he : optionBoolInfoLe v₁.erheblicheStoerungOderPotenzial v₂.erheblicheStoerungOderPotenzial)
    (hm : v₁.betroffeneMitgliedstaaten = v₂.betroffeneMitgliedstaaten) :
    ergebnisInfoLe (kommissionsMeldungPflichtArt15 v₁) (kommissionsMeldungPflichtArt15 v₂) := by
  unfold kommissionsMeldungPflichtArt15
  rw [hm]
  exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton he) (ergebnisInfoLe_refl _)

/-- **Art. 15 Abs. 2 Satz 2**: Bloße Vorfallmeldungen begründen keine höhere Haftung der
    betreffenden kritischen Einrichtung. -/
def blosseMeldungBegruendetHoehereHaftungArt15 : Bool := false

/-! ## Kritische Einrichtungen von besonderer Bedeutung für Europa und Beratungsmissionen (Art. 17–18) -/

/-- Schwelle der Mitgliedstaaten nach **Art. 17 Abs. 1 Buchst. b**: **6 oder mehr Mitgliedstaaten**. -/
def europaeischeBedeutungSchwelleMsArt17 : Nat := 6

/-- Berichtsfrist einer Beratungsmission nach deren Abschluss (**Art. 18 Abs. 4 Satz 1**):
    **3 Monate**. -/
def beratungsmissionBerichtFristMonateArt18 : Nat := 3

/-- Sachverhalt zur Prüfung des Status als kritische Einrichtung von besonderer Bedeutung für
    Europa nach **Art. 17 Abs. 1–4** (unter Beachtung der Art.-8-Ausnahme!). -/
structure EuropaeischeBedeutungSachverhaltArt17 where
  sektor : SektorCER
  /-- Art. 17 Abs. 1 Buchst. a: Gemäß Art. 6 Abs. 1 als kritische Einrichtung eingestuft? -/
  alsKritischeEinrichtungEingestuftArt6 : Option Bool
  /-- Art. 17 Abs. 1 Buchst. b: Zahl der Mitgliedstaaten, für bzw. in denen dieselben oder ähnliche
      wesentliche Dienste erbracht werden (`≥ 6`). -/
  anzahlMitgliedstaatenWesentlicherDienst : Nat
  /-- Art. 17 Abs. 1 Buchst. c i. V. m. Abs. 3–4: Mitteilung der Kommission über die zuständige
      Behörde an die kritische Einrichtung eingegangen? -/
  kommissionsMitteilungArt17Abs3Eingegangen : Option Bool
  /-- Art. 1 Abs. 7: Hat der Mitgliedstaat Kapitel IV für diese spezifische sicherheitsbezogene
      Einrichtung ausgenommen? -/
  ausgenommenNachArt1Abs7 : Option Bool
deriving DecidableEq, Repr

/-- Prüft, ob Kapitel IV (**kritische Einrichtung von besonderer Bedeutung für Europa**) nach
    **Art. 17 Abs. 1 & 4** i. V. m. **Art. 8** und **Art. 1 Abs. 7** anwendbar ist.
    Beachte: **Art. 8** schließt Kapitel IV für Bankwesen, Finanzmarktinfrastrukturen und digitale
    Infrastruktur zwingend aus (`.nein`), selbst wenn `≥ 6` Mitgliedstaaten beliefert werden! -/
def istKritischeEinrichtungBesondererEuropaeischerBedeutungArt17
    (e : EuropaeischeBedeutungSachverhaltArt17) : Ergebnis :=
  if istArt8Sektor e.sektor then
    .nein
  else
    ergebnisUnd (optionBoolNichtZuErgebnis e.ausgenommenNachArt1Abs7)
      (ergebnisUnd (optionBoolZuErgebnis e.alsKritischeEinrichtungEingestuftArt6)
        (ergebnisUnd
          (boolZuErgebnis (e.anzahlMitgliedstaatenWesentlicherDienst ≥ europaeischeBedeutungSchwelleMsArt17))
          (optionBoolZuErgebnis e.kommissionsMitteilungArt17Abs3Eingegangen)))

theorem istKritischeEinrichtungBesondererEuropaeischerBedeutungArt17_monoton
    {e₁ e₂ : EuropaeischeBedeutungSachverhaltArt17}
    (hs : e₁.sektor = e₂.sektor)
    (hn : e₁.anzahlMitgliedstaatenWesentlicherDienst = e₂.anzahlMitgliedstaatenWesentlicherDienst)
    (h1 : optionBoolInfoLe e₁.alsKritischeEinrichtungEingestuftArt6
      e₂.alsKritischeEinrichtungEingestuftArt6)
    (h2 : optionBoolInfoLe e₁.kommissionsMitteilungArt17Abs3Eingegangen
      e₂.kommissionsMitteilungArt17Abs3Eingegangen)
    (h3 : optionBoolInfoLe e₁.ausgenommenNachArt1Abs7 e₂.ausgenommenNachArt1Abs7) :
    ergebnisInfoLe (istKritischeEinrichtungBesondererEuropaeischerBedeutungArt17 e₁)
      (istKritischeEinrichtungBesondererEuropaeischerBedeutungArt17 e₂) := by
  unfold istKritischeEinrichtungBesondererEuropaeischerBedeutungArt17
  rw [hs, hn]
  split
  · exact ergebnisInfoLe_refl _
  · apply ergebnisUnd_monoton (optionBoolNichtZuErgebnis_monoton h3)
    apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h1)
    exact ergebnisUnd_monoton (ergebnisInfoLe_refl _) (optionBoolZuErgebnis_monoton h2)

/-- Initiator einer Beratungsmission nach **Art. 18 Abs. 1–2**. -/
inductive BeratungsmissionInitiatorArt18 where
  /-- Art. 18 Abs. 1: Antrag des Mitgliedstaats, der die Einrichtung nach Art. 6 Abs. 1 ermittelt hat. -/
  | ermittelnderMitgliedstaat
  /-- Art. 18 Abs. 2 Alt. 1: Eigener Entschluss der Kommission (erfordert Zustimmung des ermittelnden MS!). -/
  | kommissionEigenentschluss
  /-- Art. 18 Abs. 2 Alt. 2: Antrag eines oder mehrerer anderer belieferter Mitgliedstaaten
      (erfordert ebenfalls Zustimmung des ermittelnden MS!). -/
  | andererBelieferterMitgliedstaat
deriving DecidableEq, Repr

/-- Prüft die verfahrensrechtliche Zulässigkeit einer Beratungsmission nach **Art. 18 Abs. 1–2**:
    Bei Eigenentschluss der Kommission oder Antrag anderer Mitgliedstaaten ist die Zustimmung
    des ermittelnden Mitgliedstaats zwingend (Vetorecht des Sitz- bzw. Ermittlungsstaats!). -/
def beratungsmissionZulaessigArt18
    (istEuropaeischeBedeutung : Option Bool)
    (initiator : BeratungsmissionInitiatorArt18)
    (zustimmungErmittelnderMs : Option Bool) : Ergebnis :=
  let zustimmungErfuellt : Ergebnis :=
    match initiator with
    | .ermittelnderMitgliedstaat => .ja
    | .kommissionEigenentschluss | .andererBelieferterMitgliedstaat =>
      optionBoolZuErgebnis zustimmungErmittelnderMs
  ergebnisUnd (optionBoolZuErgebnis istEuropaeischeBedeutung) zustimmungErfuellt

theorem beratungsmissionZulaessigArt18_monoton
    (initiator : BeratungsmissionInitiatorArt18)
    {b₁ b₂ z₁ z₂ : Option Bool}
    (hb : optionBoolInfoLe b₁ b₂) (hz : optionBoolInfoLe z₁ z₂) :
    ergebnisInfoLe (beratungsmissionZulaessigArt18 b₁ initiator z₁)
      (beratungsmissionZulaessigArt18 b₂ initiator z₂) := by
  unfold beratungsmissionZulaessigArt18
  apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hb)
  cases initiator
  · exact ergebnisInfoLe_refl _
  · exact optionBoolZuErgebnis_monoton hz
  · exact optionBoolZuErgebnis_monoton hz

/-- Prüft die 3-Monats-Berichtsfrist einer Beratungsmission nach Abschluss (Art. 18 Abs. 4 Satz 1). -/
def beratungsmissionBerichtFristgerechtArt18 (dauerNachAbschluss : MonatsDauer) : Bool :=
  innerhalbMonate dauerNachAbschluss beratungsmissionBerichtFristMonateArt18

/-! ## Aufsicht, Durchsetzung und Sanktionen (Art. 21–22) -/

/-- Aufsichts- und Durchsetzungsmaßnahmen der zuständigen Behörden nach **Art. 21 Abs. 1–3**. -/
inductive AufsichtsBefugnisArt21 where
  /-- Art. 21 Abs. 1 Buchst. a: Vor-Ort-Kontrollen und externe Aufsichtsmaßnahmen zu Art. 13. -/
  | vorOrtKontrolleOderExterneAufsicht
  /-- Art. 21 Abs. 1 Buchst. b: Durchführung oder Anordnung von Audits. -/
  | auditDurchfuehrenOderAnordnen
  /-- Art. 21 Abs. 2 Buchst. a–b: Verlangen von Informationen und Wirksamkeitsnachweisen (einschl.
      unabhängiger Prüfer-Auditergebnisse auf Kosten der Einrichtung). -/
  | informationsOderNachweisVerlangenAbs2
  /-- Art. 21 Abs. 3: Verhältnismäßige Behebungsanweisung mit angemessener Frist. -/
  | behebungsAnweisungAbs3
deriving DecidableEq, Repr

/-- Auslegungslesart zur sprachübergreifend (DE/EN/FR) identischen Adressierung in
    **Art. 21 Abs. 2** („von den Einrichtungen gemäß der Richtlinie (EU) 2022/2555, die die
    Mitgliedstaaten gemäß dieser Richtlinie als kritische Einrichtungen eingestuft haben“):
    * `.strengerWortlautNurNis2Einrichtungen`: Konditionale Wortlautlesart — Abs. 2 greift nur,
      wenn die kritische Einrichtung auch in den Anwendungsbereich der NIS-2-RL (EU) 2022/2555
      fällt. Wichtig: Da **Art. 2 Abs. 3 NIS-2** ermittelte kritische Einrichtungen grundsätzlich
      in NIS-2 einbezieht und **Art. 8 CER** Finanz- und Digitalinfrastrukturen (inkl. DORA
      Art. 2 Abs. 4 / NIS-2 Art. 2 Abs. 10) bereits aus Kapitel VI CER herausnimmt, setzt ein
      praktisch relevanter Restfall voraus, dass eine Einrichtung trotz Art. 2 Abs. 3 NIS-2
      außerhalb von NIS-2 und zugleich trotz Art. 8 CER innerhalb von Kapitel VI CER verbleibt
      (zudem wirken Art. 21 Abs. 1, 3 und 4 fort).
    * `.teleologischAlleKritischenEinrichtungen`: Systematisch-teleologische Lesart im Einklang mit
      Art. 21 Abs. 1 — Abs. 2 gilt für alle nach Art. 6 Abs. 1 ermittelten kritischen Einrichtungen
      (außerhalb von Art. 8 / Art. 1 Abs. 3 / Art. 1 Abs. 7). -/
inductive LesartArt21Abs2Nis2Einschraenkung where
  | strengerWortlautNurNis2Einrichtungen
  | teleologischAlleKritischenEinrichtungen
deriving DecidableEq, Repr

/-- Auslegungslesart zur verifizierten DE-vs.-EN/FR-Sprachfassungsdivergenz in
    **Art. 21 Abs. 5 Satz 2**:
    * `.enFrUndErwg40Nis2Einrichtung`: Folgt EN (*„entity under that Directive“*), FR (*„entité
      relevant de ladite directive“*) und DE ErwG 40 („in den Anwendungsbereich **jener**
      Richtlinie“) — das Amtshilfeersuchen an die NIS-2-Behörde setzt voraus, dass die Einrichtung
      in den Anwendungsbereich der **NIS-2-RL** fällt.
    * `.wortlautDeTautologischCer`: Folgt dem redaktionell mehrdeutigen bzw. tautologischen
      deutschen Wortlaut („in den Anwendungsbereich **dieser** Richtlinie“ = CER).
      Kompetenzvorbehalt: Selbst bei isolierter DE-Lesart begründet ein Amtshilfeersuchen keine
      Aufsichts- oder Durchsetzungsbefugnis der NIS-2-Behörde gegenüber einem nicht unter NIS-2
      fallenden Adressaten! -/
inductive LesartArt21Abs5Sprachfassung where
  | enFrUndErwg40Nis2Einrichtung
  | wortlautDeTautologischCer
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung einer Aufsichts- oder Durchsetzungsmaßnahme nach **Art. 21 Abs. 1–4**. -/
structure AufsichtsSachverhaltArt21 where
  sektor : SektorCER
  befugnis : AufsichtsBefugnisArt21
  /-- Einrichtung nach Art. 6 Abs. 1 als kritische Einrichtung eingestuft? -/
  alsKritischeEinrichtungEingestuft : Option Bool
  /-- Fällt die Einrichtung auch in den Anwendungsbereich der NIS-2-RL (EU) 2022/2555
      (relevant für `informationsOderNachweisVerlangenAbs2` unter der strengen Wortlautlesart)? -/
  faelltUnterNis2 : Option Bool
  /-- Sperren von Kapitel VI für die konkret geprüfte Verpflichtung nach Art. 1 Abs. 3 (anerkannte
      sektorale Gleichwertigkeit der entsprechenden Pflicht) oder Art. 1 Abs. 7 (mitgliedstaatliche
      Kapitel-VI-Befreiung)? -/
  gesperrtDurchArt1Abs3OderAbs7 : Option Bool
  /-- Art. 21 Abs. 4: Angemessene Garantien gewahrt (Objektivität, Transparenz,
      Verhältnismäßigkeit, Schutz von Geschäftsgeheimnissen, Anhörung, Verteidigung, wirksamer
      gerichtlicher Rechtsbehelf)? -/
  verfahrensgarantienArt21Abs4Gewahrt : Option Bool
deriving DecidableEq, Repr

/-- Prüft die Zulässigkeit einer Aufsichts- oder Durchsetzungsmaßnahme nach **Art. 21 Abs. 1–4**
    i. V. m. **Art. 8**, **Art. 1 Abs. 3** und **Art. 1 Abs. 7**. -/
def aufsichtsmassnahmeZulaessigArt21
    (lesartAbs2 : LesartArt21Abs2Nis2Einschraenkung)
    (a : AufsichtsSachverhaltArt21) : Ergebnis :=
  if istArt8Sektor a.sektor then
    .nein
  else
    let abs2Zusatz : Ergebnis :=
      match a.befugnis, lesartAbs2 with
      | .informationsOderNachweisVerlangenAbs2, .strengerWortlautNurNis2Einrichtungen =>
        optionBoolZuErgebnis a.faelltUnterNis2
      | _, _ => .ja
    ergebnisUnd (optionBoolZuErgebnis a.alsKritischeEinrichtungEingestuft)
      (ergebnisUnd (optionBoolNichtZuErgebnis a.gesperrtDurchArt1Abs3OderAbs7)
        (ergebnisUnd abs2Zusatz (optionBoolZuErgebnis a.verfahrensgarantienArt21Abs4Gewahrt)))

theorem aufsichtsmassnahmeZulaessigArt21_monoton
    (lesartAbs2 : LesartArt21Abs2Nis2Einschraenkung)
    {a₁ a₂ : AufsichtsSachverhaltArt21}
    (hs : a₁.sektor = a₂.sektor)
    (hb : a₁.befugnis = a₂.befugnis)
    (h1 : optionBoolInfoLe a₁.alsKritischeEinrichtungEingestuft a₂.alsKritischeEinrichtungEingestuft)
    (h2 : optionBoolInfoLe a₁.faelltUnterNis2 a₂.faelltUnterNis2)
    (h3 : optionBoolInfoLe a₁.gesperrtDurchArt1Abs3OderAbs7 a₂.gesperrtDurchArt1Abs3OderAbs7)
    (h4 : optionBoolInfoLe a₁.verfahrensgarantienArt21Abs4Gewahrt
      a₂.verfahrensgarantienArt21Abs4Gewahrt) :
    ergebnisInfoLe (aufsichtsmassnahmeZulaessigArt21 lesartAbs2 a₁)
      (aufsichtsmassnahmeZulaessigArt21 lesartAbs2 a₂) := by
  unfold aufsichtsmassnahmeZulaessigArt21
  rw [hs, hb]
  split
  · exact ergebnisInfoLe_refl _
  · apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h1)
    apply ergebnisUnd_monoton (optionBoolNichtZuErgebnis_monoton h3)
    apply ergebnisUnd_monoton _ (optionBoolZuErgebnis_monoton h4)
    cases a₂.befugnis <;> cases lesartAbs2 <;>
      first | exact ergebnisInfoLe_refl _ | exact optionBoolZuErgebnis_monoton h2

/-- Isolierte Normverweis-Teilprüfung zu **Art. 21 Abs. 5 Satz 2** unter beiden Sprachfassungslesarten
    (`enFrUndErwg40Nis2Einrichtung` vs. `wortlautDeTautologischCer`), ohne vorgelagerte Prüfung der
    Anwendbarkeit von Kapitel VI. Für die rechtliche Zulässigkeit eines Amtshilfeersuchens ist
    stets `amtshilfeErsuchenAnNis2ZulaessigArt21Abs5` (mit Art.-8- sowie Kapitel-VI-Prüfung)
    maßgeblich! -/
def amtshilfeNormverweisErfuelltArt21Abs5
    (lesart : LesartArt21Abs5Sprachfassung)
    (alsKritischeEinrichtungEingestuft : Option Bool)
    (faelltUnterNis2 : Option Bool) : Ergebnis :=
  match lesart with
  | .enFrUndErwg40Nis2Einrichtung =>
    ergebnisUnd (optionBoolZuErgebnis alsKritischeEinrichtungEingestuft)
      (optionBoolZuErgebnis faelltUnterNis2)
  | .wortlautDeTautologischCer =>
    optionBoolZuErgebnis alsKritischeEinrichtungEingestuft

theorem amtshilfeNormverweisErfuelltArt21Abs5_monoton
    (lesart : LesartArt21Abs5Sprachfassung)
    {k₁ k₂ n₁ n₂ : Option Bool}
    (hk : optionBoolInfoLe k₁ k₂) (hn : optionBoolInfoLe n₁ n₂) :
    ergebnisInfoLe (amtshilfeNormverweisErfuelltArt21Abs5 lesart k₁ n₁)
      (amtshilfeNormverweisErfuelltArt21Abs5 lesart k₂ n₂) := by
  cases lesart with
  | enFrUndErwg40Nis2Einrichtung =>
    exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hk) (optionBoolZuErgebnis_monoton hn)
  | wortlautDeTautologischCer =>
    exact optionBoolZuErgebnis_monoton hk

/-- Prüft die Zulässigkeit eines Amtshilfeersuchens an die NIS-2-Behörde nach **Art. 21 Abs. 5
    Satz 2** einschließlich der vorgelagerten Anwendbarkeit von **Kapitel VI** (**Art. 8** für
    Banken, FMI und digitale Infrastruktur sowie das Kapitel-VI-Ergebnis nach **Art. 1 Abs. 3**
    und **Art. 1 Abs. 7**, z. B. aus `(kapitelGeltungsProfilCER s).kapitelVIKraftUnionsrechts`):
    * Für die drei Art.-8-Sektoren sperrt Art. 8 Kapitel VI insgesamt — beide Lesarten liefern
      zwingend `.nein`.
    * Ist Kapitel VI auch außerhalb von Art. 8 nicht anwendbar (`.nein`, etwa durch eine
      Art.-1-Abs.-7-Ausnahme für Kapitel VI), liefern ebenfalls beide Lesarten `.nein`.
    * Bei aktivem Kapitel VI (`.ja`) gilt die sprachfassungsabhängige Normverweis-Prüfung
      (`amtshilfeNormverweisErfuelltArt21Abs5`). Beachte den Kompetenzvorbehalt: Ein Ersuchen
      verschafft der NIS-2-Behörde keine Befugnisse außerhalb des NIS-2-Anwendungsbereichs. -/
def amtshilfeErsuchenAnNis2ZulaessigArt21Abs5
    (lesart : LesartArt21Abs5Sprachfassung)
    (sektor : SektorCER)
    (kapitelVIKraftUnionsrechts : Ergebnis)
    (alsKritischeEinrichtungEingestuft : Option Bool)
    (faelltUnterNis2 : Option Bool) : Ergebnis :=
  if istArt8Sektor sektor then
    .nein
  else
    ergebnisUnd kapitelVIKraftUnionsrechts
      (amtshilfeNormverweisErfuelltArt21Abs5 lesart alsKritischeEinrichtungEingestuft faelltUnterNis2)

theorem amtshilfeErsuchenAnNis2ZulaessigArt21Abs5_art8_sperrt
    (lesart : LesartArt21Abs5Sprachfassung)
    (sektor : SektorCER) (hArt8 : istArt8Sektor sektor = true)
    (kapVI : Ergebnis) (k n : Option Bool) :
    amtshilfeErsuchenAnNis2ZulaessigArt21Abs5 lesart sektor kapVI k n = .nein := by
  simp [amtshilfeErsuchenAnNis2ZulaessigArt21Abs5, hArt8]

theorem amtshilfeErsuchenAnNis2ZulaessigArt21Abs5_kapitelVI_nein_sperrt
    (lesart : LesartArt21Abs5Sprachfassung)
    (sektor : SektorCER) (k n : Option Bool) :
    amtshilfeErsuchenAnNis2ZulaessigArt21Abs5 lesart sektor .nein k n = .nein := by
  unfold amtshilfeErsuchenAnNis2ZulaessigArt21Abs5
  split
  · rfl
  · rfl

theorem amtshilfeErsuchenAnNis2ZulaessigArt21Abs5_monoton
    (lesart : LesartArt21Abs5Sprachfassung)
    (sektor : SektorCER)
    {v₁ v₂ : Ergebnis} (hv : ergebnisInfoLe v₁ v₂)
    {k₁ k₂ n₁ n₂ : Option Bool}
    (hk : optionBoolInfoLe k₁ k₂) (hn : optionBoolInfoLe n₁ n₂) :
    ergebnisInfoLe (amtshilfeErsuchenAnNis2ZulaessigArt21Abs5 lesart sektor v₁ k₁ n₁)
      (amtshilfeErsuchenAnNis2ZulaessigArt21Abs5 lesart sektor v₂ k₂ n₂) := by
  unfold amtshilfeErsuchenAnNis2ZulaessigArt21Abs5
  split
  · exact ergebnisInfoLe_refl _
  · exact ergebnisUnd_monoton hv (amtshilfeNormverweisErfuelltArt21Abs5_monoton lesart hk hn)

/-- Prüft die unionsrechtlichen Mindestanforderungen an mitgliedstaatliche Sanktionsvorschriften
    nach **Art. 22** (wirksam, verhältnismäßig, abschreckend sowie fristgerechte Mitteilung bis
    `17. 10. 2024`). -/
def sanktionsRahmenKonformArt22
    (wirksam verhaeltnismaessig abschreckend : Option Bool)
    (mitteilungsDatum : DatumZahl) : Ergebnis :=
  ergebnisUnd (boolZuErgebnis (mitteilungsDatum ≤ datumUmsetzungsfristCER))
    (ergebnisUnd (optionBoolZuErgebnis wirksam)
      (ergebnisUnd (optionBoolZuErgebnis verhaeltnismaessig)
        (optionBoolZuErgebnis abschreckend)))

theorem sanktionsRahmenKonformArt22_monoton
    (mitteilungsDatum : DatumZahl)
    {w₁ w₂ v₁ v₂ a₁ a₂ : Option Bool}
    (hw : optionBoolInfoLe w₁ w₂) (hv : optionBoolInfoLe v₁ v₂) (ha : optionBoolInfoLe a₁ a₂) :
    ergebnisInfoLe (sanktionsRahmenKonformArt22 w₁ v₁ a₁ mitteilungsDatum)
      (sanktionsRahmenKonformArt22 w₂ v₂ a₂ mitteilungsDatum) := by
  unfold sanktionsRahmenKonformArt22
  apply ergebnisUnd_monoton (ergebnisInfoLe_refl _)
  apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hw)
  exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hv) (optionBoolZuErgebnis_monoton ha)

/-! ## Beidseitige Frist-, Schwellen- und Lesartenbeweise -/

/-- **Beidseitige Frist- und Schwellenwertgrenzen** für Art. 6 Abs. 3–4 (`1` Monat Mitteilung,
    `10` Monate Kapitel-III-Anlauf), Art. 12 Abs. 1 (`9` Monate Erstbewertung, `4` Jahre Zyklus),
    Art. 14 Abs. 3 (`10` Arbeitstage ECRIS), Art. 15 Abs. 1 (`6` Mitgliedstaaten Kommissionsmeldung)
    und Art. 18 Abs. 4 (`3` Monate Beratungsmission-Bericht). -/
theorem kapitelIII_IV_VI_beidseitige_grenzen :
    mitteilungsfristArt6Abs3Eingehalten ⟨1, 0⟩ = true ∧
    mitteilungsfristArt6Abs3Eingehalten ⟨1, 1⟩ = false ∧
    erstRisikobewertungFristEingehaltenArt12 ⟨9, 0⟩ = true ∧
    erstRisikobewertungFristEingehaltenArt12 ⟨9, 1⟩ = false ∧
    kapitelIIIZeitlichAnwendbarNachMitteilung ⟨9, 30⟩ = false ∧
    kapitelIIIZeitlichAnwendbarNachMitteilung ⟨10, 0⟩ = true ∧
    folgeRisikobewertungZyklusEingehaltenArt12 4 = true ∧
    folgeRisikobewertungZyklusEingehaltenArt12 5 = false ∧
    ecrisAntwortFristEingehaltenArt14 10 = true ∧
    ecrisAntwortFristEingehaltenArt14 11 = false ∧
    kommissionsMeldungErforderlichArt15 5 = false ∧
    kommissionsMeldungErforderlichArt15 6 = true ∧
    beratungsmissionBerichtFristgerechtArt18 ⟨3, 0⟩ = true ∧
    beratungsmissionBerichtFristgerechtArt18 ⟨3, 1⟩ = false := by
  decide

/-- **Zeitliche Inversion zwischen Art. 12 Abs. 1 (9 Monate) und Art. 6 Abs. 3 UAbs. 2 (10 Monate)**:
    Nach genau 9 Monaten und 1 Tag (`⟨9, 1⟩`) ist die allgemeine Kapitel-III-Anlauffrist von
    10 Monaten noch **nicht** abgelaufen (`false`), die Frist für die erstmalige Risikobewertung
    nach Art. 12 Abs. 1 („Ungeachtet der in Artikel 6 Absatz 3 Unterabsatz 2 festgelegten Frist“)
    jedoch bereits **überschritten** (`false`)! -/
theorem art12_neun_monate_vor_art6_zehn_monaten :
    erstRisikobewertungFristEingehaltenArt12 ⟨9, 0⟩ = true ∧
    kapitelIIIZeitlichAnwendbarNachMitteilung ⟨9, 0⟩ = false ∧
    erstRisikobewertungFristEingehaltenArt12 ⟨9, 1⟩ = false ∧
    kapitelIIIZeitlichAnwendbarNachMitteilung ⟨9, 1⟩ = false ∧
    kapitelIIIZeitlichAnwendbarNachMitteilung ⟨10, 0⟩ = true := by
  decide

/-- **Art. 13 Abs. 2 Satz 1 & 3 (Regression)**: Eine behördliche Gleichwertigkeitserklärung für
    bestehende Maßnahmen (`bestehendeMassnahmenAlsVollEntsprechendErklaert = some true`) ersetzt
    **niemals** einen fehlenden Resilienzplan / fehlende gleichwertige Unterlagen (`some false` →
    `.nein`, `none` → `.offen`) und auch nicht den fehlenden Verbindungsbeauftragten nach Art. 13
    Abs. 3 (`some false` → `.nein`). -/
theorem art13_gleichwertigkeit_ersetzt_nicht_resilienzplan_oder_verbindungsbeauftragten :
    let basis : ResilienzPlanSachverhaltArt13 :=
      { kapitelIIIAktiv := some true
        massnahmeUmgesetzt := fun _ => some true
        externeDienstleisterBeruecksichtigt := some true
        resilienzplanVorhandenUndAngewandt := some true
        verbindungsbeauftragterBenannt := some true
        angemessenUndVerhaeltnismaessig := some true
        bestehendeMassnahmenAlsVollEntsprechendErklaert := some true }
    resilienzPflichtenErfuelltArt13 { basis with resilienzplanVorhandenUndAngewandt := some false } = .nein ∧
    resilienzPflichtenErfuelltArt13 { basis with resilienzplanVorhandenUndAngewandt := none } = .offen ∧
    resilienzPflichtenErfuelltArt13 { basis with verbindungsbeauftragterBenannt := some false } = .nein ∧
    resilienzPflichtenErfuelltArt13 basis = .ja := by
  decide

/-- **Art. 14 Abs. 1 Buchst. b & c (DE/EN/FR-Sprachabweichungen)**:
    * Buchst. b: Reiner Fernzugriff auf ein Kontrollsystem ohne Zugang zu Räumlichkeiten ist nach
      DE/EN („oder“) erfasst (`true`), bei isolierter FR-Lesart („et“) jedoch nicht (`false`).
    * Buchst. c: Bewerbung für eine sensible Funktion nach Buchst. a ohne Zugriffsberechtigung nach
      Buchst. b ist nach EN/FR („oder“) erfasst (`true`), bei isolierter DE-Lesart („a und b“)
      jedoch nicht (`false`). -/
theorem art14_abs1_sprachdivergenzen_buchst_b_und_c :
    let fernzugriffOhneRaeumlichkeiten : PersonenProfilArt14Abs1 :=
      { istBewerberBuchstC := false
        sensibleFunktionBuchstA := false
        zugriffAufRaeumlichkeiten := false
        zugriffAufInformationenOderKontrollsysteme := true }
    let bewerberSensibleFunktionOhneZugriff : PersonenProfilArt14Abs1 :=
      { istBewerberBuchstC := true
        sensibleFunktionBuchstA := true
        zugriffAufRaeumlichkeiten := false
        zugriffAufInformationenOderKontrollsysteme := false }
    personErfasstNachArt14Abs1 .deEnAlternativOder .enFrAlternativOder fernzugriffOhneRaeumlichkeiten = true ∧
    personErfasstNachArt14Abs1 .frKumulativEt .enFrAlternativOder fernzugriffOhneRaeumlichkeiten = false ∧
    personErfasstNachArt14Abs1 .deEnAlternativOder .enFrAlternativOder bewerberSensibleFunktionOhneZugriff = true ∧
    personErfasstNachArt14Abs1 .deEnAlternativOder .deWortlautKumulativUnd bewerberSensibleFunktionOhneZugriff = false ∧
    ZuverlaessigkeitsPersonenkategorieArt14.direktOderFernzugriff.istZulaessig = true ∧
    ZuverlaessigkeitsPersonenkategorieArt14.bewerberFuerSensibleOderZugriffsPosition.istZulaessig = true := by
  decide

/-- **Art. 15 Abs. 1 (Erheblichkeit, Erforderlichkeit, 24h-Grenze & ErwG-33-Ankerspannung)**:
    * Bei erheblicher Störung: `24 h` (unverzüglich) → `.ja`; `25 h` ohne operative Unmöglichkeit →
      `.nein`; `25 h` *mit* operativer Unmöglichkeit (und Unverzüglichkeit) → `.ja`.
    * Ohne erhebliche Störung (`erheblicheStoerungOderPotenzial = some false`) besteht keine
      Meldepflicht (`.ja` selbst bei `25 h` ohne operative Unmöglichkeit); bei unbekannter
      Erheblichkeit (`none`) und Fristüberschreitung bleibt das Ergebnis ehrlich `.offen`.
    * Wird ein erheblicher Vorfall erst 14 Tage nach Eintritt entdeckt und am Folgetag gemeldet,
      liefert der 20 Tage nach Erstmeldung (= 35 Tage nach dem Vorfall) vorgelegte erforderliche
      Bericht nach **Art. 15 Abs. 1** („einen Monat danach“) `.ja`, nach der nicht verbindlichen
      **ErwG-33-Anknüpfung** („einen Monat nach dem Sicherheitsvorfall“, Auslegungsrisiko ohne
      eigenständige Pflichtwirkung nach EuGH Rs. C-162/97, Rn. 54) hingegen `.nein`; entfällt die
      Erforderlichkeit („gegebenenfalls“, `some false`), ergibt sich unter beiden Ankern `.ja`. -/
theorem art15_erstmeldung_und_monatsbericht_divergenz :
    let v24 : VorfallMeldungSachverhaltArt15 :=
      { erheblicheStoerungOderPotenzial := some true
        stundenBisErstmeldung := 24
        unverzueglichGemeldet := some true
        operativUnmoeglich := some false
        ausfuehrlicherBerichtErforderlich := some true
        dauerBerichtAbErstmeldung := ⟨0, 20⟩
        dauerBerichtAbVorfall := ⟨1, 5⟩
        betroffeneMitgliedstaaten := 6 }
    let v25OhneAusnahme : VorfallMeldungSachverhaltArt15 :=
      { v24 with stundenBisErstmeldung := 25 }
    let v25OperativUnmoeglich : VorfallMeldungSachverhaltArt15 :=
      { v24 with stundenBisErstmeldung := 25, operativUnmoeglich := some true }
    let vNichtErheblich : VorfallMeldungSachverhaltArt15 :=
      { v25OhneAusnahme with erheblicheStoerungOderPotenzial := some false }
    let vErheblichkeitOffen : VorfallMeldungSachverhaltArt15 :=
      { v25OhneAusnahme with erheblicheStoerungOderPotenzial := none }
    let vBerichtNichtErforderlich : VorfallMeldungSachverhaltArt15 :=
      { v24 with ausfuehrlicherBerichtErforderlich := some false }
    erstmeldungFristgerechtArt15 v24 = .ja ∧
    erstmeldungFristgerechtArt15 v25OhneAusnahme = .nein ∧
    erstmeldungFristgerechtArt15 v25OperativUnmoeglich = .ja ∧
    erstmeldungFristgerechtArt15 vNichtErheblich = .ja ∧
    erstmeldungFristgerechtArt15 vErheblichkeitOffen = .offen ∧
    ausfuehrlicherBerichtFristgerechtArt15 .art15Abs1AbErstmeldung v24 = .ja ∧
    ausfuehrlicherBerichtFristgerechtArt15 .erwg33AbSicherheitsvorfall v24 = .nein ∧
    ausfuehrlicherBerichtFristgerechtArt15 .erwg33AbSicherheitsvorfall vBerichtNichtErforderlich = .ja ∧
    kommissionsMeldungPflichtArt15 v24 = .ja ∧
    kommissionsMeldungPflichtArt15 vNichtErheblich = .nein := by
  decide

/-- **Art. 17 Abs. 1 (6-MS-Schwelle & Art.-8-Sperre) und Art. 18 Abs. 2 (MS-Zustimmungsvorbehalt)**:
    * Im Energiesektor: `5` MS → `.nein`, `6` MS → `.ja`.
    * Im Bankensektor (Art. 8): selbst bei `12` MS kraft Art. 8 zwingend `.nein`!
    * Beratungsmission auf Kommissionsinitiative ohne Zustimmung des ermittelnden MS → `.nein`. -/
theorem art17_und_art18_schwellen_und_art8_sperre :
    let energie5 : EuropaeischeBedeutungSachverhaltArt17 :=
      { sektor := .energie
        alsKritischeEinrichtungEingestuftArt6 := some true
        anzahlMitgliedstaatenWesentlicherDienst := 5
        kommissionsMitteilungArt17Abs3Eingegangen := some true
        ausgenommenNachArt1Abs7 := some false }
    let energie6 : EuropaeischeBedeutungSachverhaltArt17 :=
      { energie5 with anzahlMitgliedstaatenWesentlicherDienst := 6 }
    let bank12 : EuropaeischeBedeutungSachverhaltArt17 :=
      { energie5 with sektor := .bankwesen, anzahlMitgliedstaatenWesentlicherDienst := 12 }
    istKritischeEinrichtungBesondererEuropaeischerBedeutungArt17 energie5 = .nein ∧
    istKritischeEinrichtungBesondererEuropaeischerBedeutungArt17 energie6 = .ja ∧
    istKritischeEinrichtungBesondererEuropaeischerBedeutungArt17 bank12 = .nein ∧
    beratungsmissionZulaessigArt18 (some true) .kommissionEigenentschluss (some false) = .nein ∧
    beratungsmissionZulaessigArt18 (some true) .kommissionEigenentschluss (some true) = .ja ∧
    beratungsmissionZulaessigArt18 (some true) .ermittelnderMitgliedstaat (some false) = .ja := by
  decide

/-- **Art. 21 Abs. 2 (konditionale Lesartenwirkung bei unterstelltem Nicht-NIS-2-Status)**:
    Zeigt die Modellwirkung beider Lesarten unter der Annahme `faelltUnterNis2 = some false`
    (unabhängig von der vorgeschalteten Rechtsfrage, ob trotz Art. 2 Abs. 3 NIS-2 und Art. 8 CER
    ein praktisch relevanter Restfall innerhalb von Kapitel VI CER besteht). -/
theorem art21_abs2_lesarten_konditional :
    let a : AufsichtsSachverhaltArt21 :=
      { sektor := .oeffentlicheVerwaltung
        befugnis := .informationsOderNachweisVerlangenAbs2
        alsKritischeEinrichtungEingestuft := some true
        faelltUnterNis2 := some false
        gesperrtDurchArt1Abs3OderAbs7 := some false
        verfahrensgarantienArt21Abs4Gewahrt := some true }
    aufsichtsmassnahmeZulaessigArt21 .strengerWortlautNurNis2Einrichtungen a = .nein ∧
    aufsichtsmassnahmeZulaessigArt21 .teleologischAlleKritischenEinrichtungen a = .ja := by
  decide

/-- **Art. 21 Abs. 5 Satz 2 (DE-vs.-EN/FR-Sprachdivergenz & Art.-8- sowie Kapitel-VI-Sperre)**:
    1. Bei **aktivem Kapitel VI** (z. B. Trinkwasserversorger außerhalb von Art. 8) und unterstelltem
       Nicht-NIS-2-Status (`some false`) divergiert die EN/FR- und ErwG-40-Lesart (`.nein`) von der
       isolierten DE-Wortlautlesart („dieser Richtlinie“ → `.ja`), ohne dass daraus eine
       Aufsichtsbefugnis der NIS-2-Behörde gegenüber einem NIS-2-fremden Adressaten folgt.
    2. Für eine nach Art. 6 ermittelte Einrichtung im Sektor **Digitale Infrastruktur** (Art. 8)
       sperrt Art. 8 Kapitel VI (`kapitelVIKraftUnionsrechts = .nein`), sodass **beide** Lesarten
       für das Amtshilfeersuchen `.nein` liefern — selbst bei bestätigtem NIS-2-Status!
    3. Gleiches gilt bei einer **Art.-1-Abs.-7-Befreiung von Kapitel VI** (`.nein` in beiden
       Lesarten). -/
theorem art21_abs5_satz2_sprachdivergenz_de_vs_en_fr :
    let basisDig : EinstufungsSachverhaltArt6 :=
      { stichtag := datumErmittlungKritischeEinrichtungenFrist
        umgesetzt := some true
        sektor := .digitaleInfrastruktur
        erbringtWesentlichenDienstArt6Abs2a := some true
        imHoheitsgebietTaetigUndInfrastrukturDortArt6Abs2b := some true
        erheblicheStoerungArt6Abs2c := some true
        ausschlussLage := keineAusschluesseArt1 }
    let pDig := kapitelGeltungsProfilCER basisDig
    let pWasser := kapitelGeltungsProfilCER { basisDig with sektor := .trinkwasser }
    let pArt1Abs7KapVI := kapitelGeltungsProfilCER
      { basisDig with
        sektor := .trinkwasser
        ausschlussLage := { keineAusschluesseArt1 with
          taetigkeitOderAusschliesslicherDienstFuerArt1Abs6 := some true
          teilAusnahmeUmfangArt1Abs7 :=
            { TeilAusnahmeArt1Abs7Umfang.keine with kapitelVIAusgenommen := some true } } }
    -- 1. Isolierte Sprachdivergenz und aktives Kapitel VI:
    amtshilfeNormverweisErfuelltArt21Abs5 .enFrUndErwg40Nis2Einrichtung (some true) (some false) = .nein ∧
    amtshilfeNormverweisErfuelltArt21Abs5 .wortlautDeTautologischCer (some true) (some false) = .ja ∧
    pWasser.kapitelVIKraftUnionsrechts = .ja ∧
    amtshilfeErsuchenAnNis2ZulaessigArt21Abs5 .enFrUndErwg40Nis2Einrichtung .trinkwasser
      pWasser.kapitelVIKraftUnionsrechts (some true) (some false) = .nein ∧
    amtshilfeErsuchenAnNis2ZulaessigArt21Abs5 .wortlautDeTautologischCer .trinkwasser
      pWasser.kapitelVIKraftUnionsrechts (some true) (some false) = .ja ∧
    -- 2. Art.-8-Sperre (Digitale Infrastruktur unter NIS-2): Kapitel VI = .nein -> beide Lesarten .nein!
    pDig.kapitelVIKraftUnionsrechts = .nein ∧
    amtshilfeErsuchenAnNis2ZulaessigArt21Abs5 .enFrUndErwg40Nis2Einrichtung .digitaleInfrastruktur
      pDig.kapitelVIKraftUnionsrechts (some true) (some true) = .nein ∧
    amtshilfeErsuchenAnNis2ZulaessigArt21Abs5 .wortlautDeTautologischCer .digitaleInfrastruktur
      pDig.kapitelVIKraftUnionsrechts (some true) (some true) = .nein ∧
    -- 3. Art.-1-Abs.-7-Ausnahme für Kapitel VI -> beide Lesarten .nein!
    pArt1Abs7KapVI.kapitelVIKraftUnionsrechts = .nein ∧
    amtshilfeErsuchenAnNis2ZulaessigArt21Abs5 .enFrUndErwg40Nis2Einrichtung .trinkwasser
      pArt1Abs7KapVI.kapitelVIKraftUnionsrechts (some true) (some true) = .nein ∧
    amtshilfeErsuchenAnNis2ZulaessigArt21Abs5 .wortlautDeTautologischCer .trinkwasser
      pArt1Abs7KapVI.kapitelVIKraftUnionsrechts (some true) (some true) = .nein := by
  decide

end EuLawLean.CER
