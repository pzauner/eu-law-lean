import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# P2B-VO: Geltungsbereich, Begriffe, AGB und Kontobeschränkungen (Art. 1–4 VO (EU) 2019/1150)

Rechtsakt: Verordnung (EU) 2019/1150 des Europäischen Parlaments und des Rates vom 20. Juni 2019
zur Förderung von Fairness und Transparenz für gewerbliche Nutzer von Online-Vermittlungsdiensten
(P2B-VO), Amtsblattfassung ABl. L 186 vom 11. 7. 2019, S. 57–79 (CELEX `32019R1150`; keine
Änderungs- oder konsolidierte Fassung vorhanden).

Modelliert:
* **Art. 1 Abs. 1–5 und Art. 2 Nr. 1–13**: Sachlicher und räumlicher Anwendungsbereich für
  Online-Vermittlungsdienste und Online-Suchmaschinen unabhängig vom Niederlassungsort oder Sitz
  des Anbieters sowie unabhängig vom ansonsten auf den Vertrag anzuwendenden Recht (doppelte
  kumulative EU-Anknüpfung: gewerblicher Nutzer bzw. Nutzer mit Unternehmenswebsite in der EU UND
  Angebot von Waren/Dienstleistungen an in der EU befindliche Verbraucher nach dem
  *Pammer/Alpenhof*-Ausrichtungskriterium aus ErwG 9, ohne Erfordernis eines Wohnsitzes oder einer
  Staatsangehörigkeit des Verbrauchers in der EU). Bereichsausnahmen nach Art. 1 Abs. 3
  (Online-Zahlungsdienste, Online-Werbeinstrumente und Online-Werbebörsen) sowie Ausschluss reiner
  P2P- und B2B-Dienste (ErwG 11). Definition der Online-Vermittlungsdienste (Art. 2 Nr. 2 Buchst.
  a–c, abschlussortunabhängig nach Buchst. b und ErwG 10) und der einseitig festgelegten AGB
  (Art. 2 Nr. 10, Gesamtbewertung trotz einzelner Verhandlungen).
* **Art. 3 Abs. 1–5**: Kumulative AGB-Anforderungen (Abs. 1 Buchst. a–e), Änderungsverfahren mit
  Unterrichtung auf dauerhaftem Datenträger und angemessener, verhältnismäßiger Vorlauffrist von
  **mindestens 15 Tagen** bzw. längerer Frist bei notwendigen technischen oder geschäftlichen
  Anpassungen (Abs. 2 UAbs. 1–2), Kündigungsrecht vor Fristablauf (Abs. 2 UAbs. 3) samt
  textlichem Fristenparadoxon bei verlängerten Änderungsfristen `> 15` Tage, Fristverzicht durch
  schriftliche Erklärung, eindeutige bestätigende Handlung oder Neueinstellen von Waren/Diensten
  einschließlich der Rückausnahme bei erheblichen Anpassungen (Abs. 2 UAbs. 4–5),
  **Nichtigkeitsfolge** (*erga omnes* und *ex tunc*, ErwG 20) bei Verstößen gegen Abs. 1 oder
  Abs. 2 (Abs. 3), Fristausnahmen bei gesetzlicher/behördlicher Pflicht oder unmittelbarer Gefahr
  — die jedoch nur die Frist nach Abs. 2 UAbs. 2, nicht die Mitteilungspflicht auf dauerhaftem
  Datenträger nach Abs. 2 UAbs. 1 entfallen lassen (Abs. 4) — sowie Erkennbarkeit der
  Unternehmensidentität (Abs. 5).
* **Art. 4 Abs. 1–5**: Einschränkung und Aussetzung in Bezug auf einzelne Waren/Dienstleistungen
  (Begründung auf dauerhaftem Datenträger vor oder gleichzeitig mit Wirksamwerden, Abs. 1),
  vollständige Beendigung (Begründung auf dauerhaftem Datenträger **mindestens 30 Tage** vor
  Wirksamwerden, Abs. 2), Klärung im internen Beschwerdemanagementsystem und umgehende
  Wiedereinsetzung inkl. Datenzugang bei Aufhebung (Abs. 3), Ausnahmen von der 30-Tage-Frist mit
  unverzüglicher Begründungspflicht (Abs. 4 Buchst. a–c und UAbs. 2) sowie Begründungsinhalt und
  vollständiger Wegfall der Begründungspflicht bei gesetzlichem/behördlichem Offenlegungsverbot
  oder nachgewiesenem wiederholtem AGB-Verstoß mit vollständiger Beendigung (Abs. 5).

Lesarten (offene Auslegungsfragen im Normtext):
* `LesartArt1Abs3`: Bezieht sich der Relativsatz in Art. 1 Abs. 3 („die nicht bereitgestellt werden,
  um die Anbahnung direkter Transaktionen zu vermitteln, und bei denen kein Vertragsverhältnis mit
  Verbrauchern besteht“) nur auf Werbeinstrumente und Werbebörsen (so ErwG 11: Zahlungsdienste
  sind stets ausgeschlossen) oder nach dem bloßen Satzbau auch auf Online-Zahlungsdienste?
* `LesartVerzichtGeschaeftlich`: Gilt die Rückausnahme gegen den automatischen Fristverzicht beim
  Einstellen neuer Waren/Dienstleistungen in Art. 3 Abs. 2 UAbs. 5 bei Fristen `> 15` Tage nur für
  „erhebliche technische Anpassungen“ (Wortlaut UAbs. 5) oder entsprechend ErwG 19 und Abs. 2
  UAbs. 2 Satz 3 auch für erhebliche geschäftliche Anpassungen?
* `LesartArt4Vollaussetzung`: Wie wird eine vorübergehende *vollständige Aussetzung* des gesamten
  Kontos behandelt, die vom Wortlaut weder in Art. 4 Abs. 1 („einzelne … Waren oder
  Dienstleistungen“) noch in Art. 4 Abs. 2 („vollständig zu beenden“) ausdrücklich genannt ist?

Nicht modelliert:
* Nationales Zivil- und Vertragsrecht (Art. 1 Abs. 4) sowie das parallele Wettbewerbs-, Datenschutz-,
  Verbraucherschutz- und E-Commerce-Recht (Art. 1 Abs. 5) in ihren materiellen Einzelheiten.
* Einzelfallwertungen zu unbestimmten Rechtsbegriffen („klar und verständlich“, „leicht verfügbar“,
  „angemessen und verhältnismäßig“, „offenkundig ausgerichtet“, „Gesamtbewertung“ der Einseitigkeit
  nach Art. 2 Nr. 10, „zwingender Grund“ nach nationalem Recht): diese werden über `Option Bool`
  ehrlich als `.offen` geführt.
* Cross-act-Vergleich zu Art. 17 DSA (Begründungspflicht ohne Ausnahme für wiederholte Verstöße):
  als struktureller Hinweis bei Art. 4 dokumentiert; die vertieften Vergleiche zu DMA, Data Act und
  DSA stehen in `EuLawLean.P2B.RankingUndDatenzugang` und
  `EuLawLean.P2B.BeschwerdeMediationDurchsetzung`.
-/

namespace EuLawLean.P2B

open EuLawLean

/-- Verordnung (EU) 2019/1150 (P2B-VO) in der Amtsblattfassung vom 11. 7. 2019. -/
def p2bVO : Rechtsakt where
  celex := "32019R1150"
  kurz := "P2B-VO"
  titel := "Verordnung (EU) 2019/1150 zur Förderung von Fairness und Transparenz für gewerbliche Nutzer von Online-Vermittlungsdiensten"
  fassung := "Amtsblattfassung ABl. L 186 vom 11. 7. 2019, S. 57–79 (CELEX 32019R1150)"

/-- Kalenderdatum als JJJJMMTT-Zahl für Stichtagsvergleiche innerhalb des P2B-Pakets. -/
abbrev DatumZahl := Nat

/-- Normadressat im Anwendungsbereich der P2B-VO (Art. 1 Abs. 2). -/
inductive P2BAdressat where
  /-- Anbieter von Online-Vermittlungsdiensten (Art. 2 Nr. 2 und 3). -/
  | onlineVermittlungsdienst
  /-- Anbieter von Online-Suchmaschinen (Art. 2 Nr. 5 und 6). -/
  | onlineSuchmaschine
deriving DecidableEq, Repr

/-! ## Wörtliche Zitate (`32019R1150`) -/

def art1_1 : Zitat := zitat "32019R1150" "Art. 1 Abs. 1"
  "Mit dieser Verordnung soll zum reibungslosen Funktionieren des Binnenmarkts beigetragen werden, \
  indem Vorschriften festgelegt werden, mit denen sichergestellt wird, dass für gewerbliche Nutzer \
  von Online-Vermittlungsdiensten und Nutzer mit Unternehmenswebsite im Hinblick auf Suchmaschinen \
  eine angemessene Transparenz, Fairness und wirksame Abhilfemöglichkeiten geschaffen werden."

def art1_2 : Zitat := zitat "32019R1150" "Art. 1 Abs. 2"
  "Diese Verordnung gilt für Online-Vermittlungsdienste und Online-Suchmaschinen, unabhängig vom \
  Niederlassungsort oder Sitz der Anbieter dieser Dienste und unabhängig vom ansonsten anzuwendenden \
  Recht, die gewerblichen Nutzern und Nutzern mit Unternehmenswebsite bereitgestellt bzw. zur \
  Bereitstellung angeboten werden, die ihre Niederlassung oder ihren Wohnsitz in der Europäischen \
  Union haben und die über diese Online-Vermittlungsdienste oder Online-Suchmaschinen Waren oder \
  Dienstleistungen in der Europäischen Union befindlichen Verbrauchern anbieten."

def art1_3 : Zitat := zitat "32019R1150" "Art. 1 Abs. 3"
  "Diese Verordnung gilt nicht für Online-Zahlungsdienste, Online-Werbeinstrumente oder \
  Online-Werbebörsen, die nicht bereitgestellt werden, um die Anbahnung direkter Transaktionen zu \
  vermitteln, und bei denen kein Vertragsverhältnis mit Verbrauchern besteht."

def art1_4 : Zitat := zitat "32019R1150" "Art. 1 Abs. 4"
  "Diese Verordnung gilt unbeschadet der Vorschriften der Mitgliedstaaten, durch die im Einklang mit \
  dem Unionsrecht einseitige Handlungen oder unlautere Geschäftspraktiken verboten oder geahndet \
  werden, soweit die relevanten Aspekte nicht durch diese Verordnung geregelt werden."

def art1_5 : Zitat := zitat "32019R1150" "Art. 1 Abs. 5"
  "Diese Verordnung gilt unbeschadet der Rechtsvorschriften der Union, insbesondere jener für die \
  Bereiche justizielle Zusammenarbeit in Zivilsachen, Wettbewerb, Datenschutz, Schutz von \
  Geschäftsgeheimnissen, Verbraucherschutz, elektronischer Geschäftsverkehr und \
  Finanzdienstleistungen."

def erwg9 : Zitat := zitat "32019R1150" "ErwG 9"
  "Dieses Kriterium sollte entsprechend der einschlägigen Rechtsprechung des Gerichtshofs der \
  Europäischen Union zu Artikel 17 Absatz 1 Buchstabe c der Verordnung (EU) Nr. 1215/2012 des \
  Europäischen Parlaments und des Rates (3) und zu Artikel 6 Absatz 1 Buchstabe b der Verordnung \
  (EG) Nr. 593/2008 des Europäischen Parlaments und des Rates (4) ausgelegt werden. Diese \
  Verbraucher sollten sich zwar in der Union befinden, müssen jedoch weder ihren Wohnsitz in der \
  Union haben noch die Staatsangehörigkeit eines Mitgliedstaats besitzen."

def erwg11 : Zitat := zitat "32019R1150" "ErwG 11"
  "Diese Verordnung sollte jedoch nicht für Peer-to-Peer-Online-Vermittlungsdienste ohne Beteiligung \
  gewerblicher Nutzer, reine Business-to-Business-Online-Vermittlungsdienste, die nicht Verbrauchern \
  angeboten werden, Online-Werbeplatzierungsinstrumente und Online-Werbebörsen gelten, die nicht \
  bereitgestellt werden, um die Anbahnung direkter Transaktionen zu vermitteln, und bei denen kein \
  Vertragsverhältnis mit Verbrauchern besteht."

def erwg11_zahlung : Zitat := zitat "32019R1150" "ErwG 11"
  "Diese Verordnung sollte auch nicht für Online-Zahlungsdienste gelten, da diese die geltenden \
  Anforderungen nicht selbst erfüllen, sondern eher ein mit der Transaktion der Bereitstellung von \
  Waren und Dienstleistungen für die betreffenden Verbraucher inhärent verbundener Dienst sind."

def art2_1 : Zitat := zitat "32019R1150" "Art. 2 Nr. 1"
  "„gewerblicher Nutzer“ jede im Rahmen einer geschäftlichen oder beruflichen Tätigkeit handelnde \
  Privatperson oder jede juristische Person, die über Online-Vermittlungsdienste und für Zwecke im \
  Zusammenhang mit ihrer gewerblichen, geschäftlichen, handwerklichen oder beruflichen Tätigkeit \
  Verbrauchern Waren oder Dienstleistungen anbietet;"

def art2_2 : Zitat := zitat "32019R1150" "Art. 2 Nr. 2"
  "„Online-Vermittlungsdienste“ Dienste, die alle nachstehenden Anforderungen erfüllen: a) Es handelt \
  sich um Dienste der Informationsgesellschaft im Sinne des Artikels 1 Absatz 1 Buchstabe b der \
  Richtlinie (EU) 2015/1535 des Europäischen Parlaments und des Rates (12). b) Sie ermöglichen es \
  gewerblichen Nutzern, Verbrauchern Waren oder Dienstleistungen anzubieten, indem sie die \
  Einleitung direkter Transaktionen zwischen diesen gewerblichen Nutzern und Verbrauchern vermitteln, \
  unabhängig davon, wo diese Transaktionen letztlich abgeschlossen werden. c) Sie werden gewerblichen \
  Nutzern auf der Grundlage eines Vertragsverhältnisses zwischen dem Anbieter dieser Dienste und den \
  gewerblichen Nutzern, die den Verbrauchern Waren oder Dienstleistungen anbieten, bereitgestellt;"

def art2_4 : Zitat := zitat "32019R1150" "Art. 2 Nr. 4"
  "„Verbraucher“ jede natürliche Person, die zu Zwecken handelt, die außerhalb der gewerblichen, \
  geschäftlichen, handwerklichen oder beruflichen Tätigkeit dieser Person liegen;"

def art2_5 : Zitat := zitat "32019R1150" "Art. 2 Nr. 5"
  "„Online-Suchmaschine“ einen digitalen Dienst, der es Nutzern ermöglicht, in Form eines Stichworts, \
  einer Spracheingabe, einer Wortgruppe oder einer anderen Eingabe Anfragen einzugeben, um prinzipiell \
  auf allen Websites oder auf allen Websites in einer bestimmten Sprache eine Suche zu einem \
  beliebigen Thema vorzunehmen und Ergebnisse in einem beliebigen Format angezeigt zu bekommen, über \
  die sie Informationen im Zusammenhang mit dem angeforderten Inhalt finden können;"

def art2_7 : Zitat := zitat "32019R1150" "Art. 2 Nr. 7"
  "„Nutzer mit Unternehmenswebsite“ eine natürliche oder juristische Person, die über eine \
  Online-Schnittstelle, d. h. über eine Software (darunter Websites oder Teile davon und \
  Anwendungen, einschließlich mobiler Anwendungen) und für Zwecke im Zusammenhang mit ihrer \
  gewerblichen, geschäftlichen, handwerklichen oder beruflichen Tätigkeit Verbrauchern Waren oder \
  Dienstleistungen anbietet;"

def art2_9 : Zitat := zitat "32019R1150" "Art. 2 Nr. 9"
  "„Kontrolle“ das Eigentum an einem Unternehmen oder die Fähigkeit, bestimmenden Einfluss auf ein \
  Unternehmen auszuüben, im Sinne von Artikel 3 Absatz 2 der Verordnung (EG) Nr. 139/2004 des Rates (13);"

def art2_10 : Zitat := zitat "32019R1150" "Art. 2 Nr. 10"
  "„allgemeine Geschäftsbedingungen“ alle Bedingungen oder Bestimmungen, die unabhängig von ihrer \
  Bezeichnung oder Form das Vertragsverhältnis zwischen dem Anbieter von Online-Vermittlungsdiensten \
  und ihren gewerblichen Nutzern regeln und einseitig vom Anbieter der Online-Vermittlungsdienste \
  festgelegt werden, wobei diese einseitige Festlegung auf der Grundlage einer Gesamtbewertung \
  festgestellt wird, im Rahmen derer die relative Größe der betroffenen Parteien, die Tatsache, dass \
  Verhandlungen stattgefunden haben, oder die Tatsache, dass einzelne Bestimmungen in diesen \
  Bedingungen möglicherweise Gegenstand von Verhandlungen waren und gemeinsam von dem jeweiligen \
  Anbieter und dem jeweiligen gewerblichen Nutzer festgelegt wurden, für sich genommen nicht \
  entscheidend ist;"

def art2_13 : Zitat := zitat "32019R1150" "Art. 2 Nr. 13"
  "„dauerhafter Datenträger“ jedes Medium, das es gewerblichen Nutzern gestattet, an sie persönlich \
  gerichtete Informationen so zu speichern, dass sie sie in der Folge für eine den Zwecken der \
  Informationen angemessene Dauer abrufen und einsehen können, und das die unveränderte Wiedergabe \
  der gespeicherten Informationen ermöglicht."

def art3_1 : Zitat := zitat "32019R1150" "Art. 3 Abs. 1"
  "Anbieter von Online-Vermittlungsdiensten stellen sicher, dass ihre allgemeinen Geschäftsbedingungen \
  a) klar und verständlich formuliert sind; b) für gewerbliche Nutzer zu jedem Zeitpunkt ihrer \
  Geschäftsbeziehung mit dem Anbieter von Online-Vermittlungsdiensten, auch während der Phase vor \
  Vertragsabschluss, leicht verfügbar sind; c) die Gründe benennen, bei deren Vorliegen entschieden \
  werden kann, die Bereitstellung ihrer Online-Vermittlungsdienste für gewerbliche Nutzer vollständig \
  oder teilweise auszusetzen oder zu beenden oder sie in irgendeiner anderen Art einzuschränken; \
  d) Informationen über zusätzliche Vertriebskanäle oder etwaige Partnerprogramme enthalten, über die \
  der Anbieter von Online-Vermittlungsdiensten die vom gewerblichen Nutzer angebotenen Waren und \
  Dienstleistungen vermarkten könnte; e) allgemeine Informationen zu den Auswirkungen der allgemeinen \
  Geschäftsbedingungen auf die Inhaberschaft und die Kontrolle von Rechten des geistigen Eigentums \
  gewerblicher Nutzer enthalten."

def art3_2_1 : Zitat := zitat "32019R1150" "Art. 3 Abs. 2 UAbs. 1"
  "Anbieter von Online-Vermittlungsdiensten unterrichten die betroffenen gewerblichen Nutzer auf \
  einem dauerhaften Datenträger über jegliche vorgeschlagene Änderung ihrer allgemeinen \
  Geschäftsbedingungen."

def art3_2_2 : Zitat := zitat "32019R1150" "Art. 3 Abs. 2 UAbs. 2"
  "Die vorgeschlagenen Änderungen dürfen erst nach Ablauf einer im Hinblick auf Art und Umfang der \
  geplanten Änderungen und deren Folgen für den betroffenen gewerblichen Nutzer angemessenen und \
  verhältnismäßigen Frist umgesetzt werden. Diese Frist beträgt mindestens 15 Tage ab dem Zeitpunkt, \
  an dem der Anbieter der Online-Vermittlungsdienste die betroffenen gewerblichen Nutzer über die \
  vorgeschlagenen Änderungen unterrichtet hat. Die Anbieter von Online-Vermittlungsdiensten müssen \
  längere Fristen einräumen, wenn dies erforderlich ist, um es gewerblichen Nutzern zu ermöglichen, \
  die aufgrund der Änderung notwendigen technischen oder geschäftlichen Anpassungen vorzunehmen."

def art3_2_3 : Zitat := zitat "32019R1150" "Art. 3 Abs. 2 UAbs. 3"
  "Der betroffene gewerbliche Nutzer hat das Recht, den Vertrag mit dem Anbieter der \
  Online-Vermittlungsdienste vor Ablauf der Frist zu kündigen. Eine entsprechende Kündigung entfaltet \
  innerhalb von 15 Tagen nach Eingang der Mitteilung gemäß Unterabsatz 1 Wirkung, sofern für den \
  Vertrag keine kürzere Frist gilt."

def art3_2_4 : Zitat := zitat "32019R1150" "Art. 3 Abs. 2 UAbs. 4"
  "Die betroffenen gewerblichen Nutzer können nach Erhalt der Mitteilung nach Unterabsatz 1 jederzeit \
  entweder durch eine schriftliche Erklärung oder eine eindeutige bestätigende Handlung auf die in \
  Unterabsatz 2 genannte Frist verzichten."

def art3_2_5 : Zitat := zitat "32019R1150" "Art. 3 Abs. 2 UAbs. 5"
  "Das Einstellen neuer Waren oder Dienstleistungen in den Online-Vermittlungsdiensten vor Ablauf \
  der Frist ist als eindeutige bestätigende Handlung zu betrachten, durch die auf die Frist \
  verzichtet wird, außer in den Fällen, in denen die angemessene und verhältnismäßige Frist mehr als \
  15 Tage beträgt, weil der gewerbliche Nutzer aufgrund der Änderungen der allgemeinen \
  Geschäftsbedingungen erhebliche technische Anpassungen an seinen Waren oder Dienstleistungen \
  vornehmen muss. In diesen Fällen gilt das Einstellen neuer Waren und Dienstleistungen durch den \
  gewerblichen Nutzer nicht automatisch als Verzicht auf die Frist."

def erwg19 : Zitat := zitat "32019R1150" "ErwG 19"
  "Wenn sich jedoch die angemessene und verhältnismäßige Frist auf mehr als 15 Tage beläuft, da der \
  gewerbliche Nutzer wegen der Änderungen der allgemeinen Geschäftsbedingungen erhebliche technische \
  oder geschäftliche Anpassungen an seinen Waren oder Dienstleistungen vornehmen muss, sollte nicht \
  automatisch davon ausgegangen werden, dass auf die Frist verzichtet wird, wenn der gewerbliche \
  Nutzer neue oder aktualisierte Waren und Dienstleistungen einstellt."

def erwg20 : Zitat := zitat "32019R1150" "ErwG 20"
  "Zum Schutz der gewerblichen Nutzer und um Rechtssicherheit für beide Parteien zu schaffen, sollten \
  allgemeine Geschäftsbedingungen, die dem nicht entsprechen, nichtig sein, d. h. sie sollten mit \
  Wirkung erga omnes und ex tunc so behandelt werden, als hätten sie nie bestanden."

def art3_3 : Zitat := zitat "32019R1150" "Art. 3 Abs. 3"
  "Allgemeine Geschäftsbedingungen oder darin enthaltene Einzelbestimmungen, die den Anforderungen \
  des Absatzes 1 nicht genügen, sowie vom Anbieter von Online-Vermittlungsdiensten vorgenommene \
  Änderungen der allgemeinen Geschäftsbedingungen, die den Bestimmungen von Absatz 2 zuwiderlaufen, \
  sind nichtig."

def art3_4 : Zitat := zitat "32019R1150" "Art. 3 Abs. 4"
  "Die Frist nach Absatz 2 Unterabsatz 2 gilt nicht, wenn ein Anbieter von Online-Vermittlungsdiensten \
  a) aufgrund gesetzlicher oder behördlich angeordneter Verpflichtungen Änderungen der allgemeinen \
  Geschäftsbedingungen in einer Art und Weise vornehmen muss, die es ihm nicht gestatten, die in \
  Absatz 2 Unterabsatz 2 genannte Frist einzuhalten; b) in Ausnahmefällen seine allgemeinen \
  Geschäftsbedingungen zur Abwehr einer unvorhergesehenen und unmittelbar drohenden Gefahr ändern \
  muss, um die Online-Vermittlungsdienste, Verbraucher oder gewerbliche Nutzer vor Betrug, \
  Schadsoftware, Spam, Verletzungen des Datenschutzes oder anderen Cybersicherheitsrisiken zu schützen."

def art3_5 : Zitat := zitat "32019R1150" "Art. 3 Abs. 5"
  "Anbieter von Online-Vermittlungsdiensten stellen sicher, dass die Identität der gewerblichen \
  Nutzer, die Waren und Dienstleistungen über die Online-Vermittlungsdienste anbieten, klar erkennbar ist."

def art4_1 : Zitat := zitat "32019R1150" "Art. 4 Abs. 1"
  "Beschließt ein Anbieter von Online-Vermittlungsdiensten, die Bereitstellung seiner \
  Online-Vermittlungsdienste für einen bestimmten gewerblichen Nutzer in Bezug auf einzelne von \
  diesem gewerblichen Nutzer angebotene Waren oder Dienstleistungen einzuschränken oder auszusetzen, \
  so übermittelt er dem betroffenen gewerblichen Nutzer vor oder gleichzeitig mit dem Wirksamwerden \
  der Aussetzung oder Einschränkung auf einem dauerhaften Datenträger eine Begründung dieser \
  Entscheidung."

def art4_2 : Zitat := zitat "32019R1150" "Art. 4 Abs. 2"
  "Beschließt ein Anbieter von Online-Vermittlungsdiensten, die Bereitstellung seiner \
  Online-Vermittlungsdienste für einen bestimmten gewerblichen Nutzer vollständig zu beenden, so \
  übermittelt er dem betroffenen gewerblichen Nutzer mindestens 30 Tage vor dem Wirksamwerden der \
  Beendigung auf einem dauerhaften Datenträger eine Begründung dieser Entscheidung."

def art4_3 : Zitat := zitat "32019R1150" "Art. 4 Abs. 3"
  "Im Falle einer Einschränkung, Aussetzung oder Beendigung bietet der Anbieter von \
  Online-Vermittlungsdiensten dem gewerblichen Nutzer die Möglichkeit, die Tatsachen und Umstände im \
  Rahmen des internen Beschwerdemanagementverfahrens gemäß Artikel 11 zu klären. Wird die \
  Einschränkung, Aussetzung oder Beendigung durch den Anbieter von Online-Vermittlungsdiensten \
  aufgehoben, setzt er den gewerblichen Nutzer umgehend wieder ein, wozu auch der Zugang zu \
  personenbezogenen oder sonstigen Daten oder beidem gehört, die durch die Nutzung der einschlägigen \
  Online-Vermittlungsdienste vor dem Wirksamwerden der Einschränkung, Aussetzung oder Beendigung \
  generiert wurden."

def art4_4 : Zitat := zitat "32019R1150" "Art. 4 Abs. 4"
  "Die Frist gemäß Absatz 2 gilt nicht, wenn ein Anbieter von Online-Vermittlungsdiensten a) \
  gesetzlichen oder behördlich angeordneten Verpflichtungen unterliegt, die eine vollständige \
  Beendigung der Bereitstellung der Online-Vermittlungsdienste für einen bestimmten gewerblichen \
  Nutzer erfordern und ihm dabei keine Einhaltung der Frist erlauben; b) sein Recht auf Beendigung \
  aufgrund eines zwingenden Grunds nach nationalem Recht, das im Einklang mit dem Unionsrecht steht, \
  ausübt; c) nachweisen kann, dass der betroffene gewerbliche Nutzer wiederholt gegen die geltenden \
  allgemeinen Geschäftsbedingungen verstoßen hat, was zur vollständigen Beendigung der betreffenden \
  Online-Vermittlungsdienste geführt hat. In den Fällen, in denen die in Absatz 2 genannte Frist \
  nicht gilt, stellt der Anbieter von Online-Vermittlungsdiensten dem betroffenen gewerblichen \
  Nutzer unverzüglich eine Begründung für seine Entscheidung auf einem dauerhaften Datenträger zur \
  Verfügung."

def art4_5_1 : Zitat := zitat "32019R1150" "Art. 4 Abs. 5 UAbs. 1"
  "In der in den Absätzen 1 und 2 und Absatz 4 Unterabsatz 2 genannten Begründung gibt der Anbieter \
  der Online-Vermittlungsdienste die konkreten Tatsachen oder Umstände, einschließlich des Inhalts \
  der Mitteilungen Dritter, die ihn zu seiner Entscheidung bewogen haben, und die für diese \
  Entscheidung geltenden Gründe gemäß Artikel 3 Absatz 1 Buchstabe c an."

def art4_5_2 : Zitat := zitat "32019R1150" "Art. 4 Abs. 5 UAbs. 2"
  "Ein Anbieter von Online-Vermittlungsdiensten ist nicht verpflichtet, eine Begründung abzugeben, \
  wenn er aufgrund gesetzlicher oder behördlich angeordneter Verpflichtungen die konkreten Tatsachen \
  oder Umstände und den zutreffenden Grund bzw. die zutreffenden Gründe nicht offenlegen darf, oder \
  wenn er nachweisen kann, dass der betroffene gewerbliche Nutzer wiederholt gegen die geltenden \
  allgemeinen Geschäftsbedingungen verstoßen hat, was zur vollständigen Beendigung der betreffenden \
  Online-Vermittlungsdienste geführt hat."

/-! ## Hilfsoperationen für dreiwertige Prüfung -/

/-- Konjunktion zweier `Option Bool`-Wertungen als `Ergebnis`: `some false` schlägt `none`,
    erst wenn alle Bedingungen `some true` sind, lautet das Ergebnis `.ja`. -/
def konjOption (a b : Option Bool) : Option Bool :=
  match a, b with
  | some false, _ | _, some false => some false
  | some true, some true => some true
  | _, _ => none

/-- Umwandlung einer `Option Bool`-Wertung in ein ehrliches `Ergebnis`. -/
def optionZuErgebnis : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## Art. 1–2: Anwendungsbereich, Online-Vermittlungsdienste und AGB-Begriff -/

/-- Abschlussort der vermittelten Transaktion zwischen gewerblichem Nutzer und Verbraucher
    (Art. 2 Nr. 2 Buchst. b, ErwG 10). -/
inductive AbschlussOrt where
  | onlineAufPlattform
  | onlineAufNutzerWebsite
  | offline
  | keinAbschluss
deriving DecidableEq, Repr

/-- Tatbestandsmerkmale eines Online-Vermittlungsdienstes nach Art. 2 Nr. 2 Buchst. a–c. -/
structure VermittlungsdienstMerkmale where
  istInformationsgesellschaftsdienst : Option Bool
  vermitteltAnbahnungDirekterTransaktionen : Option Bool
  vertragsverhaeltnisMitGewerblichemNutzer : Option Bool
  abschlussOrt : AbschlussOrt
deriving DecidableEq, Repr

/-- Prüfung der drei kumulativen Merkmale des Online-Vermittlungsdienstes (Art. 2 Nr. 2).
    Der tatsächliche Abschlussort (einschließlich Offline- oder Nichtabschluss) ist irrelevant. -/
def istOnlineVermittlungsdienst (m : VermittlungsdienstMerkmale) : Ergebnis :=
  optionZuErgebnis <|
    konjOption m.istInformationsgesellschaftsdienst
      (konjOption m.vermitteltAnbahnungDirekterTransaktionen
        m.vertragsverhaeltnisMitGewerblichemNutzer)

theorem vermittlungsdienst_abschlussort_irrelevant (m : VermittlungsdienstMerkmale)
    (o : AbschlussOrt) :
    istOnlineVermittlungsdienst { m with abschlussOrt := o } = istOnlineVermittlungsdienst m := rfl

theorem vermittlungsdienst_alle_erfuellt (o : AbschlussOrt) :
    istOnlineVermittlungsdienst
      { istInformationsgesellschaftsdienst := some true
        vermitteltAnbahnungDirekterTransaktionen := some true
        vertragsverhaeltnisMitGewerblichemNutzer := some true
        abschlussOrt := o } = .ja := rfl

theorem vermittlungsdienst_ohne_vertrag_nein (a b : Option Bool) (o : AbschlussOrt) :
    istOnlineVermittlungsdienst
      { istInformationsgesellschaftsdienst := a
        vermitteltAnbahnungDirekterTransaktionen := b
        vertragsverhaeltnisMitGewerblichemNutzer := some false
        abschlussOrt := o } = .nein := by
  cases a with
  | none =>
    cases b with
    | none => rfl
    | some b => cases b <;> rfl
  | some a =>
    cases a <;> cases b with
    | none => rfl
    | some b => cases b <;> rfl

/-- Eingeordnete Dienstart zur Prüfung von Art. 1 Abs. 2 und 3 sowie ErwG 11. -/
inductive DienstTyp where
  | onlineVermittlungsdienst
  | onlineSuchmaschine
  | onlineZahlungsdienst
  | onlineWerbeinstrument
  | onlineWerbebörse
  | p2pOhneGewerbliche
  | reinerB2BDienst
  | sonstigerDienst
deriving DecidableEq, Repr

/-- Lesarten zur Reichweite des Relativsatzes in Art. 1 Abs. 3. -/
inductive LesartArt1Abs3 where
  /-- ErwG 11: Online-Zahlungsdienste sind stets ausgeschlossen; der Relativsatz gilt für
      Werbeinstrumente und Werbebörsen. -/
  | zahlungsdienstAbsolutAusgenommen
  /-- Enger Satzbau von Art. 1 Abs. 3: Der Relativsatz „die nicht bereitgestellt werden, um die
      Anbahnung direkter Transaktionen zu vermitteln, und bei denen kein Vertragsverhältnis mit
      Verbrauchern besteht“ schränkt auch die Ausnahme für Online-Zahlungsdienste ein. -/
  | relativsatzFuerAlleDrei
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des räumlich-sachlichen Anwendungsbereichs nach Art. 1 Abs. 2–3. -/
structure Geltungsfall where
  dienstTyp : DienstTyp
  /-- Sitz oder Niederlassung des Plattform- oder Suchmaschinenanbieters in der EU (irrelevant). -/
  anbieterNiederlassungInEU : Bool
  /-- Wahl eines Drittlandsrechts für den Vertrag (irrelevant nach Art. 1 Abs. 2). -/
  drittlandsRechtswahl : Bool
  /-- Kumulative Bedingung 1: Gewerblicher Nutzer bzw. Nutzer mit Unternehmenswebsite hat
      Niederlassung oder Wohnsitz in der EU. -/
  nutzerInEU : Bool
  /-- Kumulative Bedingung 2: Offenkundige Ausrichtung auf in der EU befindliche Verbraucher
      (ErwG 9 i. V. m. Art. 17 Abs. 1 Buchst. c Brüssel Ia / Art. 6 Abs. 1 Buchst. b Rom I). -/
  ausrichtungAufVerbraucherInEU : Option Bool
  /-- Wohnsitz oder Staatsangehörigkeit des Verbrauchers in der EU (irrelevant nach ErwG 9). -/
  verbraucherWohnsitzInEU : Bool
  /-- Für Art. 1 Abs. 3: Vermittelt der Dienst die Anbahnung direkter Transaktionen? -/
  vermitteltAnbahnung : Bool
  /-- Für Art. 1 Abs. 3: Besteht ein Vertragsverhältnis mit Verbrauchern? -/
  vertragsverhaeltnisMitVerbrauchern : Bool
deriving DecidableEq, Repr

/-- Prüft die Bereichsausnahme des Art. 1 Abs. 3: `true` bedeutet, der Dienst ist ausgenommen. -/
def ausgenommenNachArt1Abs3 (l : LesartArt1Abs3) (f : Geltungsfall) : Bool :=
  let relativsatzErfuellt := !f.vermitteltAnbahnung && !f.vertragsverhaeltnisMitVerbrauchern
  match f.dienstTyp with
  | .onlineZahlungsdienst =>
      match l with
      | .zahlungsdienstAbsolutAusgenommen => true
      | .relativsatzFuerAlleDrei => relativsatzErfuellt
  | .onlineWerbeinstrument | .onlineWerbebörse => relativsatzErfuellt
  | _ => false

/-- Prüft die Anwendbarkeit der P2B-VO nach Art. 1 Abs. 2 und 3 (ohne zeitlichen Stichtag,
    siehe Art. 19 in `BeschwerdeMediationDurchsetzung.lean`). -/
def p2bAnwendbar (l : LesartArt1Abs3) (f : Geltungsfall) : Ergebnis :=
  if ausgenommenNachArt1Abs3 l f then
    .nein
  else
    match f.dienstTyp with
    | .p2pOhneGewerbliche | .reinerB2BDienst | .sonstigerDienst => .nein
    | .onlineVermittlungsdienst | .onlineSuchmaschine
    | .onlineZahlungsdienst | .onlineWerbeinstrument | .onlineWerbebörse =>
        if !f.nutzerInEU then .nein
        else optionZuErgebnis f.ausrichtungAufVerbraucherInEU

/-- Art. 1 Abs. 2: Der Niederlassungsort des Plattform- oder Suchmaschinenanbieters ist unerheblich
    (Marktortprinzip). -/
theorem p2b_anbieter_sitz_irrelevant (l : LesartArt1Abs3) (f : Geltungsfall) (sitz : Bool) :
    p2bAnwendbar l { f with anbieterNiederlassungInEU := sitz } = p2bAnwendbar l f := by
  cases l <;> cases f <;> rfl

/-- Art. 1 Abs. 2: Eine Drittlandsrechtswahl kann die P2B-VO nicht abbedingen (international
    zwingende Eingriffsnorm). -/
theorem p2b_rechtswahl_irrelevant (l : LesartArt1Abs3) (f : Geltungsfall) (rw : Bool) :
    p2bAnwendbar l { f with drittlandsRechtswahl := rw } = p2bAnwendbar l f := by
  cases l <;> cases f <;> rfl

/-- ErwG 9: Wohnsitz und Staatsangehörigkeit des in der EU befindlichen Verbrauchers sind
    unerheblich. -/
theorem p2b_verbraucher_wohnsitz_irrelevant (l : LesartArt1Abs3) (f : Geltungsfall) (w : Bool) :
    p2bAnwendbar l { f with verbraucherWohnsitzInEU := w } = p2bAnwendbar l f := by
  cases l <;> cases f <;> rfl

/-- Fehlt die EU-Niederlassung/der EU-Wohnsitz des gewerblichen Nutzers, gilt die P2B-VO nicht —
    selbst wenn sich die Verbraucher in der EU befinden. -/
theorem p2b_ohne_eu_nutzer_nein (l : LesartArt1Abs3) (f : Geltungsfall)
    (h : f.nutzerInEU = false) : p2bAnwendbar l f = .nein := by
  cases f with
  | mk dt an rw nu au vw va vv =>
    simp only at h
    subst h
    cases l <;> cases dt <;> simp [p2bAnwendbar, ausgenommenNachArt1Abs3]

/-- Richtet sich ein EU-gewerblicher Nutzer nicht an Verbraucher in der EU (z. B. reiner Export in
    Drittstaaten), gilt die P2B-VO nicht. -/
theorem p2b_ohne_eu_verbraucher_nein (l : LesartArt1Abs3) (f : Geltungsfall)
    (h : f.ausrichtungAufVerbraucherInEU = some false) : p2bAnwendbar l f = .nein := by
  cases f with
  | mk dt an rw nu au vw va vv =>
    simp only at h
    subst h
    cases l <;> cases dt <;> cases nu <;> cases va <;> cases vv <;>
      simp [p2bAnwendbar, ausgenommenNachArt1Abs3, optionZuErgebnis]

/-- Ist die Ausrichtung auf EU-Verbraucher (ErwG 9 / *Pammer-Alpenhof*) ungeklärt, bleibt die
    Anwendbarkeit ehrlich `.offen`. -/
theorem p2b_ausrichtung_unklar_offen (l : LesartArt1Abs3) (an rw vw va vv : Bool) :
    p2bAnwendbar l
      { dienstTyp := .onlineVermittlungsdienst
        anbieterNiederlassungInEU := an
        drittlandsRechtswahl := rw
        nutzerInEU := true
        ausrichtungAufVerbraucherInEU := none
        verbraucherWohnsitzInEU := vw
        vermitteltAnbahnung := va
        vertragsverhaeltnisMitVerbrauchern := vv } = .offen := by
  cases l <;> rfl

/-- Standard-Anwendungsfall: US-Plattform mit US-Rechtswahl, EU-Händler, Ausrichtung auf
    EU-Verbraucher (auch ohne EU-Wohnsitz des Verbrauchers). -/
theorem p2b_drittlands_plattform_erfasst (l : LesartArt1Abs3) :
    p2bAnwendbar l
      { dienstTyp := .onlineVermittlungsdienst
        anbieterNiederlassungInEU := false
        drittlandsRechtswahl := true
        nutzerInEU := true
        ausrichtungAufVerbraucherInEU := some true
        verbraucherWohnsitzInEU := false
        vermitteltAnbahnung := true
        vertragsverhaeltnisMitVerbrauchern := true } = .ja := by
  cases l <;> rfl

/-- Art. 1 Abs. 3: Online-Werbeinstrumente und -Werbebörsen ohne Transaktionsanbahnung und ohne
    Verbrauchervertrag sind unter beiden Lesarten ausgeschlossen. -/
theorem p2b_werbeboerse_ausgenommen (l : LesartArt1Abs3) (an rw nu vw : Bool) (au : Option Bool) :
    p2bAnwendbar l
      { dienstTyp := .onlineWerbebörse
        anbieterNiederlassungInEU := an
        drittlandsRechtswahl := rw
        nutzerInEU := nu
        ausrichtungAufVerbraucherInEU := au
        verbraucherWohnsitzInEU := vw
        vermitteltAnbahnung := false
        vertragsverhaeltnisMitVerbrauchern := false } = .nein := by
  cases l <;> rfl

/-- ErwG 11: Reine P2P- und reine B2B-Vermittlungsdienste fallen nicht unter die P2B-VO. -/
theorem p2b_p2p_und_b2b_nein (l : LesartArt1Abs3) (f : Geltungsfall)
    (h : f.dienstTyp = .p2pOhneGewerbliche ∨ f.dienstTyp = .reinerB2BDienst) :
    p2bAnwendbar l f = .nein := by
  rcases h with h | h <;> simp [p2bAnwendbar, ausgenommenNachArt1Abs3, h]

/-- Lesarten-Divergenz zu Art. 1 Abs. 3: Bei einem Online-Zahlungsdienst, der (etwa als
    Checkout-Wallet) zugleich Transaktionen anbahnt oder ein Verbrauchervertragsverhältnis
    unterhält, schließen ErwG 11 (`zahlungsdienstAbsolutAusgenommen`) und der Satzbau des
    Art. 1 Abs. 3 (`relativsatzFuerAlleDrei`) einander gegensätzlich aus. -/
theorem lesart_art1_abs3_divergenz_zahlungsdienst :
    let fall : Geltungsfall :=
      { dienstTyp := .onlineZahlungsdienst
        anbieterNiederlassungInEU := true
        drittlandsRechtswahl := false
        nutzerInEU := true
        ausrichtungAufVerbraucherInEU := some true
        verbraucherWohnsitzInEU := true
        vermitteltAnbahnung := true
        vertragsverhaeltnisMitVerbrauchern := true }
    p2bAnwendbar .zahlungsdienstAbsolutAusgenommen fall = .nein ∧
    p2bAnwendbar .relativsatzFuerAlleDrei fall = .ja :=
  ⟨rfl, rfl⟩

/-- Prüfung der AGB-Eigenschaft nach Art. 2 Nr. 10: Relative Parteigröße, stattgefundene
    Verhandlungen oder einzeln ausgehandelte Klauseln sind für sich genommen nicht entscheidend;
    maßgeblich ist die Gesamtbewertung der einseitigen Festlegung. -/
structure AgbBegriffFall where
  regeltVertragsverhaeltnisPlattformNutzer : Bool
  verhandlungenStattgefunden : Bool
  einzelbestimmungenAusgehandelt : Bool
  gesamtbewertungEinseitigFestgelegt : Option Bool
deriving DecidableEq, Repr

def sindAgbNachArt2Nr10 (f : AgbBegriffFall) : Ergebnis :=
  if !f.regeltVertragsverhaeltnisPlattformNutzer then .nein
  else optionZuErgebnis f.gesamtbewertungEinseitigFestgelegt

theorem art2_nr10_verhandlungen_allein_irrelevant (f : AgbBegriffFall) (v e : Bool) :
    sindAgbNachArt2Nr10
      { f with verhandlungenStattgefunden := v, einzelbestimmungenAusgehandelt := e } =
    sindAgbNachArt2Nr10 f := rfl

/-! ## Art. 3: AGB-Anforderungen, 15-Tage-Frist, Verlängerung, Verzicht, Kündigung und Nichtigkeit -/

/-- Kumulative Anforderungen an allgemeine Geschäftsbedingungen nach Art. 3 Abs. 1 Buchst. a–e. -/
structure AgbAnforderungenArt3Abs1 where
  /-- Buchst. a: klar und verständlich formuliert (Wertung). -/
  klarUndVerstaendlich : Option Bool
  /-- Buchst. b: jederzeit leicht verfügbar, auch vor Vertragsabschluss (Wertung). -/
  jederzeitLeichtVerfuegbar : Option Bool
  /-- Buchst. c: Gründe für vollständige/teilweise Aussetzung, Beendigung oder Einschränkung. -/
  gruendeAussetzungBeendigungEinschraenkung : Bool
  /-- Buchst. d: Informationen über zusätzliche Vertriebskanäle oder Partnerprogramme. -/
  infoZusaetzlicheVertriebskanaele : Bool
  /-- Buchst. e: allgemeine Informationen zu Auswirkungen auf Rechte des geistigen Eigentums. -/
  infoGeistigesEigentum : Bool
deriving DecidableEq, Repr

/-- Genügen die AGB allen fünf Anforderungen des Art. 3 Abs. 1? -/
def agbKonformArt3Abs1 (a : AgbAnforderungenArt3Abs1) : Ergebnis :=
  if !a.gruendeAussetzungBeendigungEinschraenkung ||
     !a.infoZusaetzlicheVertriebskanaele ||
     !a.infoGeistigesEigentum then
    .nein
  else
    optionZuErgebnis (konjOption a.klarUndVerstaendlich a.jederzeitLeichtVerfuegbar)

/-- Rechtsfolge nach Art. 3 Abs. 3 bei Verstoß gegen Art. 3 Abs. 1: Nichtigkeit *erga omnes* und
    *ex tunc* (ErwG 20). -/
def nichtigWegenArt3Abs1 (a : AgbAnforderungenArt3Abs1) : Ergebnis :=
  match agbKonformArt3Abs1 a with
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

theorem art3_abs1_vollstaendig_wirksam :
    let a : AgbAnforderungenArt3Abs1 :=
      { klarUndVerstaendlich := some true
        jederzeitLeichtVerfuegbar := some true
        gruendeAussetzungBeendigungEinschraenkung := true
        infoZusaetzlicheVertriebskanaele := true
        infoGeistigesEigentum := true }
    agbKonformArt3Abs1 a = .ja ∧ nichtigWegenArt3Abs1 a = .nein :=
  ⟨rfl, rfl⟩

theorem art3_abs1_fehlende_sperrgruende_nichtig (k v : Option Bool) (b1 b2 : Bool) :
    nichtigWegenArt3Abs1
      { klarUndVerstaendlich := k
        jederzeitLeichtVerfuegbar := v
        gruendeAussetzungBeendigungEinschraenkung := false
        infoZusaetzlicheVertriebskanaele := b1
        infoGeistigesEigentum := b2 } = .ja := rfl

theorem art3_abs1_fehlende_ip_info_nichtig (k v : Option Bool) (c d : Bool) :
    nichtigWegenArt3Abs1
      { klarUndVerstaendlich := k
        jederzeitLeichtVerfuegbar := v
        gruendeAussetzungBeendigungEinschraenkung := c
        infoZusaetzlicheVertriebskanaele := d
        infoGeistigesEigentum := false } = .ja := by
  cases c <;> cases d <;> rfl

theorem art3_abs1_unklare_verstaendlichkeit_offen :
    nichtigWegenArt3Abs1
      { klarUndVerstaendlich := none
        jederzeitLeichtVerfuegbar := some true
        gruendeAussetzungBeendigungEinschraenkung := true
        infoZusaetzlicheVertriebskanaele := true
        infoGeistigesEigentum := true } = .offen := rfl

/-- Notwendiger Anpassungsbedarf des gewerblichen Nutzers aufgrund einer AGB-Änderung
    (Art. 3 Abs. 2 UAbs. 2 Satz 3 und UAbs. 5, ErwG 18–19). -/
inductive Anpassungsbedarf where
  /-- Kein über die Regel-Mindestfrist von 15 Tagen hinausgehender Anpassungsbedarf. -/
  | keiner
  /-- Erhebliche geschäftliche Anpassungen erfordern `erforderlicheTage` Tage. -/
  | geschaeftlichErheblich (erforderlicheTage : Nat)
  /-- Erhebliche technische Anpassungen erfordern `erforderlicheTage` Tage. -/
  | technischErheblich (erforderlicheTage : Nat)
deriving DecidableEq, Repr

/-- Gesetzliche Mindestvorlauffrist in Tagen nach Art. 3 Abs. 2 UAbs. 2 (stets mindestens 15 Tage,
    bei notwendigen technischen oder geschäftlichen Anpassungen entsprechend länger). -/
def mindestFristTageArt3 : Anpassungsbedarf → Nat
  | .keiner => 15
  | .geschaeftlichErheblich t => max 15 t
  | .technischErheblich t => max 15 t

theorem mindestFristTageArt3_ge_15 (b : Anpassungsbedarf) : 15 ≤ mindestFristTageArt3 b := by
  cases b with
  | keiner => simp [mindestFristTageArt3]
  | geschaeftlichErheblich t => simp [mindestFristTageArt3]; omega
  | technischErheblich t => simp [mindestFristTageArt3]; omega

/-- Art eines Fristverzichts durch den gewerblichen Nutzer nach Erhalt der Änderungsmitteilung
    (Art. 3 Abs. 2 UAbs. 4–5). -/
inductive VerzichtArt where
  | keinVerzicht
  | schriftlicheErklaerung
  | eindeutigeBestaetigendeHandlung
  | einstellenNeuerWarenOderDienste
deriving DecidableEq, Repr

/-- Lesarten zur Reichweite der Rückausnahme in Art. 3 Abs. 2 UAbs. 5 gegenüber ErwG 19:
    Der verbindliche Text von UAbs. 5 nennt nur „erhebliche technische Anpassungen“, während
    Abs. 2 UAbs. 2 Satz 3 und ErwG 19 „technische oder geschäftliche Anpassungen“ nennen. -/
inductive LesartVerzichtGeschaeftlich where
  /-- Strenger Wortlaut von Art. 3 Abs. 2 UAbs. 5: Rückausnahme greift nur bei erheblichen
      technischen Anpassungen (> 15 Tage). -/
  | wortlautNurTechnisch
  /-- Teleologische Lesart nach ErwG 19: Rückausnahme greift sowohl bei erheblichen technischen
      als auch bei erheblichen geschäftlichen Anpassungen (> 15 Tage). -/
  | erwg19TechnischOderGeschaeftlich
deriving DecidableEq, Repr

/-- Prüft, ob ein wirksamer Fristverzicht nach Art. 3 Abs. 2 UAbs. 4–5 vorliegt. -/
def verzichtWirksamArt3 (l : LesartVerzichtGeschaeftlich) (b : Anpassungsbedarf)
    (v : VerzichtArt) : Bool :=
  match v with
  | .keinVerzicht => false
  | .schriftlicheErklaerung | .eindeutigeBestaetigendeHandlung => true
  | .einstellenNeuerWarenOderDienste =>
      match b with
      | .keiner => true
      | .technischErheblich t => decide (t ≤ 15)
      | .geschaeftlichErheblich t =>
          match l with
          | .wortlautNurTechnisch => true
          | .erwg19TechnischOderGeschaeftlich => decide (t ≤ 15)

/-- Ausnahmen von der Änderungsfrist nach Art. 3 Abs. 4 Buchst. a und b. -/
inductive FristausnahmeArt3Abs4 where
  | keine
  /-- Buchst. a: gesetzliche oder behördlich angeordnete Verpflichtung verhindert Fristeinhaltung. -/
  | gesetzlichOderBehoerdlich
  /-- Buchst. b: Ausnahmefall zur Abwehr unvorhergesehener, unmittelbar drohender Gefahr
      (Betrug, Schadsoftware, Spam, Datenschutzverletzung, Cybersicherheitsrisiken). -/
  | abwehrUnmittelbareGefahr
deriving DecidableEq, Repr

/-- Sachverhalt einer vorgeschlagenen AGB-Änderung nach Art. 3 Abs. 2–4. -/
structure AgbAenderungFall where
  /-- ErwG 18: rein redaktionelle Veränderung ohne Änderung von Inhalt oder Bedeutung. -/
  reinRedaktionell : Bool
  /-- Art. 3 Abs. 2 UAbs. 1: Unterrichtung auf dauerhaftem Datenträger. -/
  mitteilungAufDauerhaftemDatentraeger : Bool
  /-- Tatsächlich eingeräumte Vorlauffrist in Tagen vor Umsetzung. -/
  eingeraeumteFristTage : Nat
  /-- Anpassungsbedarf des betroffenen gewerblichen Nutzers. -/
  anpassungsbedarf : Anpassungsbedarf
  /-- Etwaiger Verzicht des Nutzers nach Erhalt der Mitteilung (UAbs. 4–5). -/
  verzicht : VerzichtArt
  /-- Etwaige Fristausnahme nach Art. 3 Abs. 4. -/
  fristausnahme : FristausnahmeArt3Abs4
  /-- Einzelfallwertung, ob die eingeräumte Frist im Übrigen angemessen und verhältnismäßig ist. -/
  imUebrigenAngemessen : Option Bool
deriving DecidableEq, Repr

/-- Ist eine AGB-Änderung nach Art. 3 Abs. 2 und 4 wirksam (`.ja`) oder nach Art. 3 Abs. 3
    nichtig (`.nein`)?
    Wichtig: Art. 3 Abs. 4 befreit nach seinem Wortlaut ausdrücklich nur von der „Frist nach
    Absatz 2 Unterabsatz 2“, nicht von der Unterrichtung auf dauerhaftem Datenträger (UAbs. 1). -/
def aenderungWirksamArt3 (l : LesartVerzichtGeschaeftlich) (f : AgbAenderungFall) : Ergebnis :=
  if f.reinRedaktionell then
    .ja
  else if !f.mitteilungAufDauerhaftemDatentraeger then
    .nein
  else if f.fristausnahme != .keine || verzichtWirksamArt3 l f.anpassungsbedarf f.verzicht then
    .ja
  else if f.eingeraeumteFristTage < mindestFristTageArt3 f.anpassungsbedarf then
    .nein
  else
    optionZuErgebnis f.imUebrigenAngemessen

/-- Rechtsfolge nach Art. 3 Abs. 3 für AGB-Änderungen: Verstoß gegen Abs. 2 führt zur Nichtigkeit. -/
def aenderungNichtigArt3Abs3 (l : LesartVerzichtGeschaeftlich) (f : AgbAenderungFall) : Ergebnis :=
  match aenderungWirksamArt3 l f with
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-! ### Beidseitige Grenzwertbeweise zur 15-Tage-Frist und Verlängerung (Art. 3 Abs. 2–4) -/

/-- Hilfsfall für eine reguläre AGB-Änderung ohne Ausnahme und ohne Verzicht. -/
def standardAenderung (tage : Nat) (bedarf : Anpassungsbedarf) : AgbAenderungFall where
  reinRedaktionell := false
  mitteilungAufDauerhaftemDatentraeger := true
  eingeraeumteFristTage := tage
  anpassungsbedarf := bedarf
  verzicht := .keinVerzicht
  fristausnahme := .keine
  imUebrigenAngemessen := some true

/-- 14 Tage verletzen die Mindestfrist des Art. 3 Abs. 2 UAbs. 2: Änderung ist nichtig. -/
theorem art3_frist_14_tage_nichtig (l : LesartVerzichtGeschaeftlich) :
    aenderungWirksamArt3 l (standardAenderung 14 .keiner) = .nein ∧
    aenderungNichtigArt3Abs3 l (standardAenderung 14 .keiner) = .ja := by
  cases l <;> exact ⟨rfl, rfl⟩

/-- Genau 15 Tage genügen ohne weitergehenden Anpassungsbedarf (bei Angemessenheit). -/
theorem art3_frist_15_tage_wirksam (l : LesartVerzichtGeschaeftlich) :
    aenderungWirksamArt3 l (standardAenderung 15 .keiner) = .ja ∧
    aenderungNichtigArt3Abs3 l (standardAenderung 15 .keiner) = .nein := by
  cases l <;> exact ⟨rfl, rfl⟩

/-- 16 Tage genügen ebenso. -/
theorem art3_frist_16_tage_wirksam (l : LesartVerzichtGeschaeftlich) :
    aenderungWirksamArt3 l (standardAenderung 16 .keiner) = .ja := by
  cases l <;> rfl

/-- Allgemeine beidseitige Schwellencharakterisierung für die 15-Tage-Grenze (Art. 3 Abs. 2). -/
theorem art3_frist_15_grenze_allgemein (l : LesartVerzichtGeschaeftlich) (t : Nat) :
    (t < 15 → aenderungWirksamArt3 l (standardAenderung t .keiner) = .nein) ∧
    (15 ≤ t → aenderungWirksamArt3 l (standardAenderung t .keiner) = .ja) := by
  constructor
  · intro h
    have hlt : ¬(15 ≤ t) := by omega
    cases l <;> simp [aenderungWirksamArt3, standardAenderung, verzichtWirksamArt3,
      mindestFristTageArt3, h]
  · intro h
    have hnlt : ¬(t < 15) := by omega
    cases l <;> simp [aenderungWirksamArt3, standardAenderung, verzichtWirksamArt3,
      mindestFristTageArt3, hnlt, optionZuErgebnis]

/-- Beidseitige Grenze bei verlängerter Frist (30 Tage technischer Anpassungsbedarf):
    29 Tage nichtig, 30 Tage und 31 Tage wirksam. -/
theorem art3_verlaengerung_30_tage_grenze (l : LesartVerzichtGeschaeftlich) :
    aenderungWirksamArt3 l (standardAenderung 29 (.technischErheblich 30)) = .nein ∧
    aenderungWirksamArt3 l (standardAenderung 30 (.technischErheblich 30)) = .ja ∧
    aenderungWirksamArt3 l (standardAenderung 31 (.technischErheblich 30)) = .ja := by
  cases l <;> exact ⟨rfl, rfl, rfl⟩

/-- Art. 3 Abs. 4 befreit von der 15-Tage-Frist, aber NICHT von der Unterrichtung auf einem
    dauerhaften Datenträger (Art. 3 Abs. 2 UAbs. 1): ohne Datenträger bleibt die Änderung nichtig. -/
theorem art3_abs4_erfordert_weiterhin_datentraeger (l : LesartVerzichtGeschaeftlich)
    (a : FristausnahmeArt3Abs4) :
    aenderungNichtigArt3Abs3 l
      { reinRedaktionell := false
        mitteilungAufDauerhaftemDatentraeger := false
        eingeraeumteFristTage := 0
        anpassungsbedarf := .keiner
        verzicht := .keinVerzicht
        fristausnahme := a
        imUebrigenAngemessen := some true } = .ja := by
  cases l <;> cases a <;> rfl

/-- Mit dauerhaftem Datenträger erlaubt Art. 3 Abs. 4 Buchst. a/b eine sofortige Umsetzung
    (0 Tage Vorlauf). -/
theorem art3_abs4_sofort_mit_datentraeger_wirksam (l : LesartVerzichtGeschaeftlich) :
    aenderungWirksamArt3 l
      { reinRedaktionell := false
        mitteilungAufDauerhaftemDatentraeger := true
        eingeraeumteFristTage := 0
        anpassungsbedarf := .keiner
        verzicht := .keinVerzicht
        fristausnahme := .abwehrUnmittelbareGefahr
        imUebrigenAngemessen := none } = .ja := by
  cases l <;> rfl

/-- Art. 3 Abs. 2 UAbs. 5 (unstreitiger Kern): Bei erheblichen *technischen* Anpassungen
    (> 15 Tage) führt das Einstellen neuer Waren unter beiden Lesarten NICHT automatisch zum
    Fristverzicht. -/
theorem art3_neueinstellen_kein_verzicht_bei_technischer_anpassung
    (l : LesartVerzichtGeschaeftlich) :
    verzichtWirksamArt3 l (.technischErheblich 30) .einstellenNeuerWarenOderDienste = false := by
  cases l <;> rfl

/-- Lesarten-Divergenz Art. 3 Abs. 2 UAbs. 5 vs. ErwG 19: Bei erheblichen *geschäftlichen*
    Anpassungen (z. B. 30 Tage) führt das Einstellen neuer Waren nach dem Wortlaut von UAbs. 5
    zum sofortigen Fristverzicht (Änderung schon nach 5 Tagen wirksam), nach ErwG 19 hingegen
    nicht (Änderung nach 5 Tagen nichtig). -/
theorem art3_verzicht_geschaeftlich_lesarten_divergenz :
    let fall : AgbAenderungFall :=
      { reinRedaktionell := false
        mitteilungAufDauerhaftemDatentraeger := true
        eingeraeumteFristTage := 5
        anpassungsbedarf := .geschaeftlichErheblich 30
        verzicht := .einstellenNeuerWarenOderDienste
        fristausnahme := .keine
        imUebrigenAngemessen := some true }
    aenderungWirksamArt3 .wortlautNurTechnisch fall = .ja ∧
    aenderungWirksamArt3 .erwg19TechnischOderGeschaeftlich fall = .nein :=
  ⟨rfl, rfl⟩

/-! ### Kündigungsrecht und zeitliches Paradoxon in Art. 3 Abs. 2 UAbs. 3 -/

/-- Ist die Kündigung nach Art. 3 Abs. 2 UAbs. 3 Satz 1 rechtzeitig vor Ablauf der Änderungsfrist
    erklärt? -/
def kuendigungRechtzeitigArt3 (kuendigungTag aenderungsFristTage : Nat) : Bool :=
  kuendigungTag < aenderungsFristTage

/-- Spätester Wirkungstag einer Kündigung nach dem Wortlaut von Art. 3 Abs. 2 UAbs. 3 Satz 2
    („innerhalb von 15 Tagen nach Eingang der Mitteilung gemäß Unterabsatz 1, sofern für den
    Vertrag keine kürzere Frist gilt“). -/
def kuendigungWirkungsFristAbMitteilung (vertraglichKuerzer : Option Nat) : Nat :=
  match vertraglichKuerzer with
  | some k => min 15 k
  | none => 15

/-- Befund Art. 3 Abs. 2 UAbs. 3 Satz 1 vs. Satz 2: Bei jeder verlängerten Änderungsfrist
    `frist > 15` (nach UAbs. 2 Satz 3) existiert ein Kündigungstag `t`, der nach UAbs. 3 Satz 1
    rechtzeitig vor Fristablauf liegt (`t < frist`), aber bereits strikt nach Ablauf der in
    UAbs. 3 Satz 2 genannten 15-Tage-Wirkungsfrist ab Eingang der Mitteilung (`15 < t`). -/
theorem art3_abs2_kuendigungs_paradoxon (frist : Nat) (h : 16 < frist)
    (vk : Option Nat) :
    ∃ t : Nat,
      kuendigungRechtzeitigArt3 t frist = true ∧
      kuendigungWirkungsFristAbMitteilung vk < t := by
  refine ⟨16, ?_, ?_⟩
  · simp [kuendigungRechtzeitigArt3, h]
  · cases vk with
    | none => simp [kuendigungWirkungsFristAbMitteilung]
    | some k => simp [kuendigungWirkungsFristAbMitteilung]; omega

/-! ## Art. 4: Einschränkung, Aussetzung und Beendigung -/

/-- Maßnahmentyp nach Art. 4 Abs. 1 und 2 (einschließlich des textlich ungeregelten Zwischenfalls
    einer vorübergehenden vollständigen Kontosperrung/Aussetzung). -/
inductive MassnahmeArt4 where
  /-- Art. 4 Abs. 1: Einschränkung in Bezug auf einzelne Waren/Dienstleistungen. -/
  | einschraenkungEinzelne
  /-- Art. 4 Abs. 1: Aussetzung in Bezug auf einzelne Waren/Dienstleistungen. -/
  | aussetzungEinzelne
  /-- Zwischenfall: vorübergehende vollständige Aussetzung des gesamten Kontos (vgl. Art. 3 Abs. 1
      Buchst. c „vollständig oder teilweise auszusetzen“, in Art. 4 Abs. 1/2 nicht ausdrücklich
      genannt). -/
  | vollstaendigeAussetzung
  /-- Art. 4 Abs. 2: vollständige Beendigung der Bereitstellung der Online-Vermittlungsdienste. -/
  | vollstaendigeBeendigung
deriving DecidableEq, Repr

/-- Lesarten zur Einordnung der vorübergehenden *vollständigen Aussetzung* in Art. 4. -/
inductive LesartArt4Vollaussetzung where
  /-- Enger Wortlaut: Weder Art. 4 Abs. 1 („einzelne Waren oder Dienstleistungen“) noch Abs. 2
      („vollständig zu beenden“) nennt die vorübergehende Vollaussetzung -> rechtlich `.offen`. -/
  | wortlautLuecke
  /-- Erst-recht-Analogie zu Art. 4 Abs. 1: Begründung vor oder gleichzeitig mit Wirksamwerden,
      keine 30-Tage-Frist. -/
  | analogAbs1
  /-- Funktionale Gleichstellung mit Art. 4 Abs. 2: 30-Tage-Vorlauffrist (vorbehaltlich Abs. 4). -/
  | analogAbs2
deriving DecidableEq, Repr

/-- Ausnahmetatbestände von der 30-Tage-Frist nach Art. 4 Abs. 4 Buchst. a–c. -/
inductive BeendigungsAusnahmeArt4 where
  | keine
  /-- Buchst. a: gesetzliche oder behördlich angeordnete Verpflichtung. -/
  | gesetzlichOderBehoerdlich
  /-- Buchst. b: Beendigungsrecht aufgrund zwingenden Grundes nach unionsrechtskonformem
      nationalem Recht. -/
  | zwingenderGrundNationalesRecht
  /-- Buchst. c: nachgewiesener wiederholter Verstoß gegen die geltenden AGB, der zur
      vollständigen Beendigung geführt hat. -/
  | wiederholterAgbVerstoss
deriving DecidableEq, Repr

/-- Sachverhalt einer Einschränkung, Aussetzung oder Beendigung nach Art. 4. -/
structure MassnahmeFallArt4 where
  massnahme : MassnahmeArt4
  /-- Begründung auf dauerhaftem Datenträger übermittelt? -/
  dauerhafterDatentraeger : Bool
  /-- Inhalt nach Art. 4 Abs. 5 UAbs. 1 vollständig (konkrete Tatsachen/Umstände inkl.
      Drittmitteilungen + einschlägiger AGB-Grund nach Art. 3 Abs. 1 Buchst. c)? -/
  begruendungInhaltVollstaendig : Bool
  /-- Für Art. 4 Abs. 1: vor oder gleichzeitig mit Wirksamwerden übermittelt? -/
  vorOderBeiWirksamwerden : Bool
  /-- Für Art. 4 Abs. 2: Vorlauffrist in Tagen vor Wirksamwerden (`≥ 30`). -/
  vorlaufTage : Nat
  /-- Für Art. 4 Abs. 4 UAbs. 2: unverzüglich bereitgestellt? -/
  unverzueglichBereitgestellt : Bool
  /-- Ausnahme von der 30-Tage-Frist nach Art. 4 Abs. 4. -/
  ausnahmeAbs4 : BeendigungsAusnahmeArt4
  /-- Art. 4 Abs. 5 UAbs. 2 Alt. 1: gesetzliches oder behördliches Offenlegungsverbot. -/
  gesetzlichesOffenlegungsverbot : Bool
deriving DecidableEq, Repr

/-- Besteht nach Art. 4 Abs. 5 UAbs. 2 überhaupt eine Begründungspflicht?
    Sie entfällt (1) bei gesetzlichem/behördlichem Offenlegungsverbot ODER (2) bei nachgewiesenem
    wiederholtem AGB-Verstoß, der zur vollständigen Beendigung geführt hat. -/
def begruendungspflichtBestehtArt4 (f : MassnahmeFallArt4) : Bool :=
  if f.gesetzlichesOffenlegungsverbot then
    false
  else if f.massnahme == .vollstaendigeBeendigung && f.ausnahmeAbs4 == .wiederholterAgbVerstoss then
    false
  else
    true

/-- Gilt die 30-Tage-Vorlauffrist nach Art. 4 Abs. 2 i. V. m. Abs. 4? -/
def fristDreissigTageGiltArt4 (f : MassnahmeFallArt4) : Bool :=
  f.massnahme == .vollstaendigeBeendigung && f.ausnahmeAbs4 == .keine

/-- Prüft die Konformität einer Maßnahme nach Art. 4 Abs. 1, 2, 4 und 5. -/
def massnahmeKonformArt4 (l : LesartArt4Vollaussetzung) (f : MassnahmeFallArt4) : Ergebnis :=
  let begruendungOk := f.dauerhafterDatentraeger && f.begruendungInhaltVollstaendig
  let pruefeAbs1 : Ergebnis :=
    if !begruendungspflichtBestehtArt4 f then .ja
    else if begruendungOk && f.vorOderBeiWirksamwerden then .ja
    else .nein
  let pruefeAbs2 : Ergebnis :=
    match f.ausnahmeAbs4 with
    | .keine =>
        if !begruendungspflichtBestehtArt4 f then
          if 30 ≤ f.vorlaufTage then .ja else .nein
        else if begruendungOk && 30 ≤ f.vorlaufTage then .ja
        else .nein
    | .gesetzlichOderBehoerdlich | .zwingenderGrundNationalesRecht =>
        if !begruendungspflichtBestehtArt4 f then .ja
        else if begruendungOk && f.unverzueglichBereitgestellt then .ja
        else .nein
    | .wiederholterAgbVerstoss =>
        -- Bei vollständiger Beendigung entfallen nach Abs. 4 Buchst. c und Abs. 5 UAbs. 2 sowohl
        -- die 30-Tage-Frist als auch die Begründungspflicht.
        if !begruendungspflichtBestehtArt4 f then .ja
        else if begruendungOk && f.unverzueglichBereitgestellt then .ja
        else .nein
  match f.massnahme with
  | .einschraenkungEinzelne | .aussetzungEinzelne => pruefeAbs1
  | .vollstaendigeBeendigung => pruefeAbs2
  | .vollstaendigeAussetzung =>
      match l with
      | .wortlautLuecke => .offen
      | .analogAbs1 => pruefeAbs1
      | .analogAbs2 => pruefeAbs2

/-! ### Beidseitige Grenzwertbeweise zur 30-Tage-Frist und Ausnahmen (Art. 4) -/

/-- Hilfsfall einer ordentlichen vollständigen Beendigung ohne Ausnahmetatbestand. -/
def standardBeendigung (vorlaufTage : Nat) : MassnahmeFallArt4 where
  massnahme := .vollstaendigeBeendigung
  dauerhafterDatentraeger := true
  begruendungInhaltVollstaendig := true
  vorOderBeiWirksamwerden := true
  vorlaufTage := vorlaufTage
  unverzueglichBereitgestellt := true
  ausnahmeAbs4 := .keine
  gesetzlichesOffenlegungsverbot := false

/-- 29 Tage Vorlauf verletzen Art. 4 Abs. 2. -/
theorem art4_abs2_29_tage_nein (l : LesartArt4Vollaussetzung) :
    massnahmeKonformArt4 l (standardBeendigung 29) = .nein := rfl

/-- Genau 30 Tage Vorlauf erfüllen Art. 4 Abs. 2. -/
theorem art4_abs2_30_tage_ja (l : LesartArt4Vollaussetzung) :
    massnahmeKonformArt4 l (standardBeendigung 30) = .ja := rfl

/-- 31 Tage Vorlauf erfüllen Art. 4 Abs. 2. -/
theorem art4_abs2_31_tage_ja (l : LesartArt4Vollaussetzung) :
    massnahmeKonformArt4 l (standardBeendigung 31) = .ja := rfl

/-- Allgemeine beidseitige Schwellencharakterisierung der 30-Tage-Frist (Art. 4 Abs. 2). -/
theorem art4_abs2_grenze_allgemein (l : LesartArt4Vollaussetzung) (t : Nat) :
    (t < 30 → massnahmeKonformArt4 l (standardBeendigung t) = .nein) ∧
    (30 ≤ t → massnahmeKonformArt4 l (standardBeendigung t) = .ja) := by
  constructor
  · intro h
    have hge : ¬(30 ≤ t) := by omega
    simp [massnahmeKonformArt4, standardBeendigung, begruendungspflichtBestehtArt4, hge]
  · intro h
    simp [massnahmeKonformArt4, standardBeendigung, begruendungspflichtBestehtArt4, h]

/-- Art. 4 Abs. 1: Bei Einschränkung/Aussetzung einzelner Waren genügt Begründung gleichzeitig
    mit Wirksamwerden (`vorlaufTage = 0`). -/
theorem art4_abs1_sofort_mit_begruendung_ja (l : LesartArt4Vollaussetzung) :
    massnahmeKonformArt4 l
      { massnahme := .einschraenkungEinzelne
        dauerhafterDatentraeger := true
        begruendungInhaltVollstaendig := true
        vorOderBeiWirksamwerden := true
        vorlaufTage := 0
        unverzueglichBereitgestellt := true
        ausnahmeAbs4 := .keine
        gesetzlichesOffenlegungsverbot := false } = .ja := rfl

/-- Art. 4 Abs. 4 Buchst. b (zwingender Grund nach nationalem Recht): 30-Tage-Frist entfällt,
    aber die unverzügliche Begründungspflicht nach Abs. 4 UAbs. 2 bleibt zwingend! -/
theorem art4_abs4_b_unverzuegliche_begruendung_pflicht (l : LesartArt4Vollaussetzung) :
    let ohneBegruendung : MassnahmeFallArt4 :=
      { massnahme := .vollstaendigeBeendigung
        dauerhafterDatentraeger := false
        begruendungInhaltVollstaendig := false
        vorOderBeiWirksamwerden := false
        vorlaufTage := 0
        unverzueglichBereitgestellt := false
        ausnahmeAbs4 := .zwingenderGrundNationalesRecht
        gesetzlichesOffenlegungsverbot := false }
    let mitBegruendung : MassnahmeFallArt4 :=
      { ohneBegruendung with
        dauerhafterDatentraeger := true
        begruendungInhaltVollstaendig := true
        unverzueglichBereitgestellt := true }
    massnahmeKonformArt4 l ohneBegruendung = .nein ∧
    massnahmeKonformArt4 l mitBegruendung = .ja :=
  ⟨rfl, rfl⟩

/-- Befund Art. 4 Abs. 4 Buchst. c i. V. m. Abs. 5 UAbs. 2: Bei nachgewiesenem wiederholtem
    AGB-Verstoß mit vollständiger Beendigung entfallen sowohl die 30-Tage-Frist ALS AUCH die
    Begründungspflicht vollständig — im scharfen Kontrast zu Art. 17 Abs. 1 DSA, der für
    Hostingdienste/Online-Plattformen bei AGB-bedingten Beendigungen keine entsprechende
    Begründungsausnahme für wiederholte Verstöße kennt. -/
theorem art4_wiederholter_verstoss_weder_frist_noch_begruendung (l : LesartArt4Vollaussetzung) :
    let fall : MassnahmeFallArt4 :=
      { massnahme := .vollstaendigeBeendigung
        dauerhafterDatentraeger := false
        begruendungInhaltVollstaendig := false
        vorOderBeiWirksamwerden := false
        vorlaufTage := 0
        unverzueglichBereitgestellt := false
        ausnahmeAbs4 := .wiederholterAgbVerstoss
        gesetzlichesOffenlegungsverbot := false }
    fristDreissigTageGiltArt4 fall = false ∧
    begruendungspflichtBestehtArt4 fall = false ∧
    massnahmeKonformArt4 l fall = .ja :=
  ⟨rfl, rfl, rfl⟩

/-- Lesarten-Divergenz zur vorübergehenden vollständigen Kontoaussetzung (ohne 30-Tage-Vorlauf,
    mit sofortiger Begründung): `wortlautLuecke` liefert `.offen`, `analogAbs1` `.ja`,
    `analogAbs2` `.nein`. -/
theorem art4_vollaussetzung_lesarten_divergenz :
    let fall : MassnahmeFallArt4 :=
      { massnahme := .vollstaendigeAussetzung
        dauerhafterDatentraeger := true
        begruendungInhaltVollstaendig := true
        vorOderBeiWirksamwerden := true
        vorlaufTage := 0
        unverzueglichBereitgestellt := true
        ausnahmeAbs4 := .keine
        gesetzlichesOffenlegungsverbot := false }
    massnahmeKonformArt4 .wortlautLuecke fall = .offen ∧
    massnahmeKonformArt4 .analogAbs1 fall = .ja ∧
    massnahmeKonformArt4 .analogAbs2 fall = .nein :=
  ⟨rfl, rfl, rfl⟩

/-- Art. 4 Abs. 3 Satz 2: Bei Aufhebung der Maßnahme erfordert die umgehende Wiedereinsetzung
    auch die Wiederherstellung des Zugangs zu den zuvor generierten Daten. -/
structure WiedereinsetzungFallArt4Abs3 where
  massnahmeAufgehoben : Bool
  umgehendWiedereingesetzt : Bool
  zugangZuVorherigenDatenWiederhergestellt : Bool
deriving DecidableEq, Repr

def wiedereinsetzungKonformArt4Abs3 (f : WiedereinsetzungFallArt4Abs3) : Bool :=
  if !f.massnahmeAufgehoben then true
  else f.umgehendWiedereingesetzt && f.zugangZuVorherigenDatenWiederhergestellt

theorem art4_abs3_ohne_datenzugang_verstoss :
    wiedereinsetzungKonformArt4Abs3
      { massnahmeAufgehoben := true
        umgehendWiedereingesetzt := true
        zugangZuVorherigenDatenWiederhergestellt := false } = false := rfl

end EuLawLean.P2B
