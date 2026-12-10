import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.EAA.GeltungUndAusnahmen
import EuLawLean.EAA.AkteureUndKonformitaet
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen
import EuLawLean.Bahn.GeltungUndDurchgang
import EuLawLean.Bahn.HilfeUndBeschwerde
import EuLawLean.Flug.Geltungsbereich
import EuLawLean.BusSchiff.BusFahrgastrechte
import EuLawLean.BusSchiff.SchiffFahrgastrechte

/-!
# European Accessibility Act (EAA): Marktüberwachung, Rechtsdurchsetzung, Sanktionen und Cross-Act-Brücken (Art. 19–30 RL (EU) 2019/882)

Rechtsakt: Richtlinie (EU) 2019/882 des Europäischen Parlaments und des Rates vom 17. April 2019
über die Barrierefreiheitsanforderungen für Produkte und Dienstleistungen (Barrierefreiheitsrichtlinie
/ European Accessibility Act — EAA), Amtsblatt der EU L 151 vom 7. 6. 2019, S. 70 (`32019L0882`,
unnovelliert; deutsche Berichtigung `32019L0882R(01)` betrifft nur ErwG 47 Satz 2;
`02019L0882-20190607` hat keine deutsche Sprachfassung auf CELLAR).

Verweisungshinweise:
* **Marktüberwachungs-Verweis (Art. 19 Abs. 1, Art. 20 Abs. 1 UAbs. 4):** EAA verweist auf
  Art. 15 Abs. 3, Art. 16–19, 21, 23–28 sowie Art. 29 Abs. 2–3 der VO (EG) Nr. 765/2008. Diese
  Marktüberwachungsartikel wurden mit Wirkung vom 16. Juli 2021 durch Art. 39 VO (EU) 2019/1020
  aufgehoben und über Art. 39 Abs. 2 VO (EU) 2019/1020 auf die Marktüberwachungsverordnung
  (EU) 2019/1020 umgeleitet (Art. 30 VO (EG) Nr. 765/2008 zur CE-Kennzeichnung in EAA Art. 17 gilt
  hingegen fort).
* **Statischer Bahn-Verweis auf aufgehobene VO (EG) Nr. 1371/2007 (Art. 3 Nr. 33 und Art. 5):**
  Art. 3 Nr. 33 und Art. 5 EAA verweisen noch statisch auf die mit Wirkung vom 7. Juni 2023 durch
  Art. 40 **VO (EU) 2021/782** aufgehobene VO (EG) Nr. 1371/2007. Die Bahn-Brücke nutzt VO (EU)
  2021/782 über deren Umleitung in Art. 40 Abs. 2 („nach Maßgabe der Entsprechungstabelle in
  Anhang IV“), weist jedoch ausdrücklich darauf hin, dass **Anhang IV der VO (EU) 2021/782 dem
  alten Art. 2 Abs. 2 VO (EG) Nr. 1371/2007 keine Entsprechung (`—`) zuordnet** (alt Art. 2 Abs. 1
  → neu Art. 2 Abs. 1; die Ausnahmeverweisung in EAA Art. 3 Nr. 33 läuft in Anhang IV ins Leere).
* **Verbandsklagen-RL (EU) 2020/1828 (`02020L1828-20260802`):** Entgegen verbreiteter Annahme ist
  RL (EU) 2019/882 **nicht** in Anhang I der Verbandsklagen-RL (EU) 2020/1828 enthalten — Anhang I
  Nr. `(66)` ist vielmehr die Warenkauf-RL (EU) 2019/771. Eine kollektive Rechtsdurchsetzung
  isolierter EAA-Verstöße richtet sich unionsrechtlich daher ausschließlich nach EAA Art. 29 Abs. 2
  Buchst. b (mit Einverständniserfordernis des Beschwerdeführers).

Modelliert:
* **Art. 19–22 (Produkt-Marktüberwachung, Schutzklauselverfahren und formale Nichtkonformität):**
  Dreistufige Pflichtprüfung bei Berufung auf Art. 14 (Art. 19 Abs. 2 Buchst. a–c),
  Verbraucher-Auskunftsanspruch im barrierefreien Format mit Vertraulichkeitsvorbehalt
  (Art. 19 Abs. 3), gestufte Eskalation in Art. 20 Abs. 1–4 (Korrekturfrist → Marktrücknahme erst
  nach erfolgloser erster Frist → vorläufige Behördenmaßnahmen erst nach erfolgloser zweiter Frist),
  tagesgenaue **3-Monats-Einwandsfrist** mit Rechtfertigungsfiktion (Art. 20 Abs. 7),
  Unions-Schutzklauselverfahren samt Folgeverfahren bei mangelhaften harmonisierten Normen
  (Art. 21 Abs. 3 → Art. 11 VO 1025/2012) oder mangelhaften technischen Spezifikationen
  (Art. 21 Abs. 4 → Durchführungsrechtsakt) sowie alle sieben Tatbestände der formalen
  Nichtkonformität mit zweistufiger Durchsetzung (Art. 22 Abs. 1–2).
* **Art. 23–25 (Konformität von Dienstleistungen & andere Rechtsakte der Union):**
  Prüf-, Beschwerde- und Korrekturverfahren samt sinngemäßer Art.-19-Abs.-2-Prüfung (Art. 23
  Abs. 1), Öffentlichkeitsinformation im barrierefreien Format (Art. 23 Abs. 2), verbindliche
  Zugänglichkeitserfordernisse in der öffentlichen Auftragsvergabe nach RL 2014/24/EU und
  RL 2014/25/EU (Art. 24 Abs. 1) sowie Vermutungswirkung für andere Unionsrechtsakte (Art. 24
  Abs. 2 & Art. 25).
* **Art. 29–30 (Rechtsdurchsetzung und Sanktionen):** Individualklage- und Beschwerdebefugnis für
  Verbraucher (Art. 29 Abs. 2 Buchst. a), Klagebefugnis öffentlicher Stellen sowie privater
  Verbände, Organisationen und juristischer Personen mit berechtigtem Interesse **im Namen oder im
  Interesse des Beschwerdeführers mit dessen Einverständnis** (Art. 29 Abs. 2 Buchst. b),
  ausdrückliche **Ausnahme für Vergabeverfahren** nach RL 2014/24/EU und RL 2014/25/EU (Art. 29
  Abs. 3, Art. 30 Abs. 5) sowie Sanktionsmaßstab und zwingende Flankierung durch wirksame
  Abhilfemaßnahmen bei Nichtbefolgung (Art. 30 Abs. 2 und 4).
* **Cross-Act-Brücken (ohne Änderung bestehender Module):**
  1. `EuLawLean.Verbandsklagen.GeltungUndEinrichtungen`: Nachweis, dass Anhang I Nr. `(66)` die
     Warenkauf-RL (EU) 2019/771 ist, RL (EU) 2019/882 nicht in Anhang I steht und sich die
     Verbandsklagen-RL daher nicht für isolierte EAA-Verstöße öffnet (wohl aber für parallele
     Verstöße gegen gelistete Fahrgastrechte- und Verbraucherrechtsakte).
  2. `EuLawLean.Bahn`, `EuLawLean.BusSchiff.Bus`, `EuLawLean.BusSchiff.Schiff` und
     `EuLawLean.Flug`: Geltungsbereichs- und Verweisungsbrücken nach EAA Art. 2 Abs. 2 Buchst. c,
     Art. 3 Nr. 31–36 und Art. 5 (inkl. Umleitung auf VO (EU) 2021/782 mit Hinweis auf die fehlende
     Anhang-IV-Entsprechung zu alt Art. 2 Abs. 2 VO 1371/2007, Nahverkehr-vs.-E-Commerce-Abgrenzung
     bei Bahn und Bus, Bus-Gelegenheitsverkehrs-Ausschluss, Nichtverengung des Schiffsverkehrs durch
     Art. 3 Nr. 35–36 sowie Auslegungsdivergenz bei Drittlandsabflügen in EAA Art. 3 Nr. 31 vs.
     ErwG 37 und VO (EG) Nr. 261/2004).

Lesarten:
* `LesartArt29Abs2bOhneBeschwerdefuehrer`: Ob EAA Art. 29 Abs. 2 Buchst. b i. V. m. Abs. 1 eine
  eigenständige Verbandsklage ohne konkreten Beschwerdeführer bzw. ohne dessen Einverständnis
  verlangt (`.strengerWortlautEinverstaendnisNoetig`: `.nein` als unionsrechtliche Mindestpflicht)
  oder eine entsprechende Befugnis nationalem Ermessen nach Art. 29 Abs. 1 überlässt
  (`.nationalesErmessenArt29Abs1`: `.offen`).
* `LesartLuftverkehrArt3Nr31`: Räumlicher Anwendungsbereich von Art. 3 Nr. 31 EAA bei Flügen aus
  einem Drittland zu einem EU-Flughafen durch ein Drittstaats-Luftfahrtunternehmen (z. B.
  Istanbul–Frankfurt): weite Wortlautlesart der Ankunftsklausel in Halbsatz 1
  (`.weiteAnkunftsklauselWortlaut`, die Halbsatz 2 leerlaufen ließe) vs. systematische Einschränkung
  nach **ErwG 37** und dem Vorbild des Art. 1 Abs. 3 VO (EG) Nr. 1107/2006
  (`.systematischErwg37UndVO1107`, wonach Drittlandsabflüge nur bei Luftfahrtunternehmen der Union
  erfasst sind — im Gleichlauf mit VO (EG) Nr. 261/2004 Art. 3 Abs. 1 Buchst. b).

Nicht modelliert:
* Verfahrensdetails der Befugnisübertragung (Art. 26), des Ausschussverfahrens (Art. 27) und der
  Kommissionsarbeitsgruppe (Art. 28).
* Konkrete Bußgeldtatbestände und Bußgeldrahmen der einzelnen Mitgliedstaaten (Art. 30 Abs. 1)
  sowie nationale ADR-Verfahren (ErwG 99).
-/

namespace EuLawLean.EAA

open EuLawLean

/-! ## Wörtliche Zitate (`32019L0882` sowie verifizierte Cross-Act-Zitate) -/

def art19_1_3 : Zitat := zitat "32019L0882" "Art. 19 Abs. 1–3"
  "(1) Für Produkte gelten Artikel 15 Absatz 3 und die Artikel 16 bis 19, Artikel 21, die Artikel \
  23 bis 28 sowie Artikel 29 Absätze 2 und 3 der Verordnung (EG) Nr. 765/2008. (2) Hat sich der \
  Wirtschaftsakteur auf Artikel 14 dieser Richtlinie berufen, so müssen die einschlägigen \
  Marktüberwachungsbehörden bei der Marktüberwachung von Produkten a) prüfen, ob die in Artikel 14 \
  genannte Beurteilung vom Wirtschaftsakteur durchgeführt worden ist, b) diese Beurteilung und ihre \
  Ergebnisse einschließlich der ordnungsgemäßen Anwendung der in Anhang VI genannten Kriterien \
  überprüfen und c) prüfen, ob die geltenden Barrierefreiheitsanforderungen eingehalten werden. (3) \
  Die Mitgliedstaaten gewährleisten, dass den Verbrauchern die den Marktüberwachungsbehörden \
  vorliegenden Informationen über die Einhaltung der geltenden Barrierefreiheitsanforderungen \
  dieser Richtlinie durch die Wirtschaftsakteure und die Beurteilung nach Artikel 14 auf Antrag in \
  einem barrierefreien Format zur Verfügung gestellt werden, es sei denn, diese Informationen \
  können gemäß Artikel 19 Absatz 5 der Verordnung (EG) Nr. 765/2008 aus Gründen der Vertraulichkeit \
  nicht erteilt werden."

def art20_1_4 : Zitat := zitat "32019L0882" "Art. 20 Abs. 1 und 4"
  "Gelangen die Marktüberwachungsbehörden im Verlauf der Untersuchung gemäß Unterabsatz 1 zu dem \
  Ergebnis, dass das Produkt die Anforderungen dieser Richtlinie nicht erfüllt, so schreiben sie \
  dem betroffenen Wirtschaftsakteur unverzüglich vor, innerhalb einer von den Behörden \
  vorgeschriebenen, der Art der Nichteinhaltung angemessenen Frist alle geeigneten \
  Korrekturmaßnahmen zu treffen, um die Übereinstimmung des Produkts mit diesen Anforderungen \
  herzustellen. Die Marktüberwachungsbehörden verpflichten den betreffenden Wirtschaftsakteur nur \
  dann dazu, das Produkt innerhalb einer zusätzlichen angemessenen Frist vom Markt zu nehmen, wenn \
  er innerhalb der in Unterabsatz 2 genannten Frist keine angemessenen Korrekturmaßnahmen \
  getroffen hat."

def art20_4_7 : Zitat := zitat "32019L0882" "Art. 20 Abs. 4–7"
  "(4) Ergreift der betreffende Wirtschaftsakteur innerhalb der in Absatz 1 Unterabsatz 3 \
  genannten Frist keine angemessenen Korrekturmaßnahmen, so treffen die Marktüberwachungsbehörden \
  alle geeigneten vorläufigen Maßnahmen, um das Produkt zu untersagen, seine Bereitstellung auf \
  ihren nationalen Märkten einzuschränken oder es vom Markt zu nehmen."

def art20_7 : Zitat := zitat "32019L0882" "Art. 20 Abs. 7"
  "(7) Erhebt weder ein Mitgliedstaat noch die Kommission innerhalb von drei Monaten nach Erhalt \
  der in Absatz 4 Unterabsatz 2 genannten Informationen einen Einwand gegen eine vorläufige \
  Maßnahme eines Mitgliedstaats, gilt diese Maßnahme als gerechtfertigt."

def art21_1_4 : Zitat := zitat "32019L0882" "Art. 21 Abs. 1–4"
  "(1) Wurden nach Abschluss des Verfahrens gemäß Artikel 20 Absätze 3 und 4 Einwände gegen eine \
  Maßnahme eines Mitgliedstaats erhoben oder kann die Kommission stichhaltig nachweisen, dass diese \
  nationale Maßnahme nicht mit dem Unionsrecht vereinbar ist, so konsultiert die Kommission \
  unverzüglich die Mitgliedstaaten und die betreffenden Wirtschaftsakteure und nimmt eine \
  Beurteilung der nationalen Maßnahme vor. Anhand der Ergebnisse dieser Beurteilung entscheidet die \
  Kommission, ob die nationale Maßnahme gerechtfertigt ist oder nicht. Die Kommission richtet ihren \
  Beschluss an alle Mitgliedstaaten und teilt ihn ihnen sowie dem betreffenden Wirtschaftsakteur \
  bzw. den betreffenden Wirtschaftsakteuren unverzüglich mit. (2) Hält die Kommission die nationale \
  Maßnahme gemäß Absatz 1 für gerechtfertigt, so ergreifen alle Mitgliedstaaten die erforderlichen \
  Maßnahmen, um zu gewährleisten, dass das nicht konforme Produkt von ihrem Markt genommen wird, \
  und unterrichten die Kommission darüber. Hält sie die nationale Maßnahme nicht für gerechtfertigt, \
  so muss der betreffende Mitgliedstaat sie zurücknehmen. (3) Gilt die nationale Maßnahme gemäß \
  Absatz 1 dieses Artikels als gerechtfertigt und wird die Nichtkonformität des Produkts mit \
  Mängeln der harmonisierten Normen nach Artikel 20 Absatz 5 Buchstabe b begründet, so leitet die \
  Kommission das Verfahren nach Artikel 11 der Verordnung (EU) Nr. 1025/2012 ein. (4) Gilt die \
  nationale Maßnahme gemäß Absatz 1 dieses Artikels als gerechtfertigt und wird die Nichtkonformität \
  des Produkts mit mangelhaften technischen Spezifikationen gemäß Artikel 20 Absatz 5 Buchstabe b \
  begründet, so erlässt die Kommission unverzüglich einen Durchführungsrechtsakt zur Änderung oder \
  Aufhebung der betreffenden technischen Spezifikation."

def art22_1_2 : Zitat := zitat "32019L0882" "Art. 22 Abs. 1–2"
  "(1) Unbeschadet des Artikels 20 fordert ein Mitgliedstaat den betreffenden Wirtschaftsakteur \
  dazu auf, die betreffende Nichtkonformität zu korrigieren, falls er einen der folgenden Fälle \
  feststellt: a) Die CE-Kennzeichnung wurde unter Verletzung von Artikel 30 der Verordnung (EG) \
  Nr. 765/2008 oder von Artikel 18 dieser Richtlinie angebracht; b) die CE-Kennzeichnung wurde \
  nicht angebracht; c) die EU-Konformitätserklärung wurde nicht ausgestellt; d) die \
  EU-Konformitätserklärung wurde nicht korrekt ausgestellt; e) die technische Dokumentation ist \
  entweder nicht verfügbar oder unvollständig; f) die in Artikel 7 Absatz 6 oder Artikel 9 Absatz \
  4 genannten Informationen fehlen, sind falsch oder unvollständig; g) eine andere \
  Verwaltungsanforderung nach Artikel 7 oder Artikel 9 ist nicht erfüllt. (2) Besteht die \
  Nichtkonformität gemäß Absatz 1 weiter, so trifft der betreffende Mitgliedstaat alle geeigneten \
  Maßnahmen, um die Bereitstellung des Produkts auf dem Markt einzuschränken oder zu untersagen \
  oder um dafür zu sorgen, dass es vom Markt genommen wird."

def art23_1_2 : Zitat := zitat "32019L0882" "Art. 23 Abs. 1–2"
  "(1) Die Mitgliedstaaten entwickeln, implementieren und aktualisieren regelmäßig geeignete \
  Verfahren, um a) die Übereinstimmung der Dienstleistungen mit den Anforderungen dieser Richtlinie \
  einschließlich der Beurteilung nach Artikel 14, wofür Artikel 19 Absatz 2 sinngemäß gilt, zu \
  kontrollieren; b) Beschwerden oder Berichten über Dienstleistungen nachzugehen, die die \
  Barrierefreiheitsanforderungen dieser Richtlinie nicht erfüllen; c) zu kontrollieren, dass der \
  Wirtschaftsakteur die notwendigen Korrekturmaßnahmen durchgeführt hat. (2) Die Mitgliedstaaten \
  benennen die Behörden, die bezüglich der Konformität von Dienstleistungen für die Anwendung der \
  Verfahren nach Absatz 1 zuständig sind. Die Mitgliedstaaten stellen sicher, dass die \
  Öffentlichkeit über die Existenz, die Zuständigkeiten, die Identität, die Arbeit und die \
  Entscheidungen der in Unterabsatz 1 genannten Behörden informiert ist. Diese Behörden stellen \
  diese Informationen auf Antrag in barrierefreien Formaten zur Verfügung."

def art24_1_2 : Zitat := zitat "32019L0882" "Art. 24 Abs. 1–2"
  "(1) Für die in Artikel 2 dieser Richtlinie genannten Produkte und Dienstleistungen stellen die \
  Barrierefreiheitsanforderungen gemäß deren Anhang I verpflichtende Zugänglichkeitserfordernisse \
  im Sinne von Artikel 42 Absatz 1 der Richtlinie 2014/24/EU und Artikel 60 Absatz 1 der \
  Richtlinie 2014/25/EU dar. (2) Erfüllen die Merkmale, Bestandteile oder Funktionen von Produkten \
  oder Dienstleistungen die Barrierefreiheitsanforderungen gemäß Anhang I dieser Richtlinie im \
  Einklang mit dessen Abschnitt VI, so wird vermutet, dass sie die einschlägigen Verpflichtungen \
  gemäß anderen Rechtsakten der Union als dieser Richtlinie hinsichtlich der Barrierefreiheit \
  dieser Merkmale, Bestandteile oder Funktionen erfüllen, sofern in diesen anderen Rechtsakten \
  nichts anderes festgelegt ist."

def art25 : Zitat := zitat "32019L0882" "Art. 25"
  "Ist die Konformität mit harmonisierten Normen und technischen Spezifikationen oder Teilen \
  davon, die gemäß Artikel 15 angenommen werden, gegeben, so wird die Einhaltung von Artikel 24 \
  vermutet, soweit diese Normen und technischen Spezifikationen oder Teile davon die \
  Barrierefreiheitsanforderungen dieser Richtlinie erfüllen."

def art29_1_3 : Zitat := zitat "32019L0882" "Art. 29 Abs. 1–3"
  "(1) Die Mitgliedstaaten sorgen dafür, dass angemessene und wirksame Mittel vorhanden sind, mit \
  denen die Befolgung dieser Richtlinie sichergestellt wird. (2) Zu den in Absatz 1 genannten \
  Mitteln zählen: a) Bestimmungen, wonach ein Verbraucher die Gerichte oder die zuständigen \
  Verwaltungsbehörden anrufen kann, um die Einhaltung der innerstaatlichen Vorschriften zur \
  Umsetzung dieser Richtlinie sicherzustellen; b) Bestimmungen, wonach öffentliche Stellen oder \
  private Verbände, Organisationen oder andere juristische Personen, die ein berechtigtes \
  Interesse daran haben, dass diese Richtlinie eingehalten wird, entweder im Namen oder im \
  Interesse des Beschwerdeführers mit dessen Einverständnis in zur Durchsetzung der nach dieser \
  Richtlinie geltenden Verpflichtungen Gerichts- oder Verwaltungsverfahren die Gerichte oder die \
  zuständigen Verwaltungsbehörden anrufen können. (3) Dieser Artikel findet keine Anwendung auf \
  Vergabeverfahren, die der Richtlinie 2014/24/EU oder der Richtlinie 2014/25/EU unterliegen."

def art30_1_5 : Zitat := zitat "32019L0882" "Art. 30 Abs. 1–5"
  "(1) Die Mitgliedstaaten legen für Verstöße gegen aufgrund dieser Richtlinie erlassene \
  innerstaatliche Vorschriften Sanktionen fest und treffen alle für deren Anwendung erforderlichen \
  Vorkehrungen. (2) Die Sanktionen müssen wirksam, verhältnismäßig und abschreckend sein. Für den \
  Fall, dass der Wirtschaftsakteur nicht Folge leistet, müssen diese Sanktionen auch von wirksamen \
  Abhilfemaßnahmen flankiert sein. (3) Die Mitgliedstaaten teilen der Kommission diese Vorschriften \
  und Maßnahmen sowie spätere Änderungen unverzüglich mit. (4) Bei den Sanktionen sind der Umfang \
  des Verstoßes (unter anderem dessen Ernsthaftigkeit und die Zahl der betroffenen nicht konformen \
  Produkte bzw. Dienstleistungen) sowie die Zahl der betroffenen Personen zu berücksichtigen. (5) \
  Dieser Artikel findet keine Anwendung auf Vergabeverfahren, die der Richtlinie 2014/24/EU oder \
  der Richtlinie 2014/25/EU unterliegen."

def erwg37_luftverkehr : Zitat := zitat "32019L0882" "ErwG 37"
  "Im Fall des Luftverkehrs sollten Luftfahrtunternehmen in der Union hingegen sicherstellen, dass \
  die geltenden Anforderungen dieser Richtlinie auch bei Flügen erfüllt sind, die von einem \
  Flughafen in einem Drittland abgehen und einen Flughafen im Hoheitsgebiet eines Mitgliedstaats zum \
  Ziel haben. Zudem sollten sämtliche Luftfahrtunternehmen — auch die nicht in der Union \
  zugelassenen Unternehmen —sicherstellen, dass die geltenden Anforderungen dieser Richtlinie in \
  Fällen erfüllt sind, in denen die Flüge vom Unionsgebiet in ein Drittland führen."

/-- Cross-Act-Zitat aus VO (EU) 2021/782 (`32021R0782`): ErwG 31 verknüpft Bahnfahrgastrechte
    ausdrücklich mit RL (EU) 2019/882 ab 28. Juni 2025 samt Art. 32 und Art. 2 Abs. 2 Buchst. c. -/
def bahn_erwg31_eaa : Zitat := zitat "32021R0782" "ErwG 31"
  "Wird in der vorliegenden Verordnung auf Bestimmungen der Richtlinie (EU) 2019/882 Bezug \
  genommen, so sollten diese Bestimmungen von den Mitgliedstaaten ab dem 28. Juni 2025 und im \
  Einklang mit den Übergangsmaßnahmen gemäß Artikel 32 der genannten Richtlinie angewendet werden. \
  In Bezug auf Schienenpersonenverkehrsdienste ist der Anwendungsbereich dieser Bestimmungen in \
  Artikel 2 Absatz 2 Buchstabe c der genannten Richtlinie festgelegt."

/-- Cross-Act-Zitat aus VO (EU) 2021/782 (`32021R0782`): Art. 22 Abs. 1 verlangt barrierefreie
    PRM-Informationen im Einklang mit RL (EU) 2019/882. -/
def bahn_art22_1_eaa : Zitat := zitat "32021R0782" "Art. 22 Abs. 1"
  "(1) Auf Anfrage informieren die Bahnhofsbetreiber, die Eisenbahnunternehmen, die \
  Fahrkartenverkäufer oder die Reiseveranstalter Personen mit Behinderungen und Personen mit \
  eingeschränkter Mobilität – auch in barrierefreien Formaten gemäß den Bestimmungen der \
  Verordnungen (EU) Nr. 454/2011 und (EU) Nr. 1300/2014 und der Richtlinie (EU) 2019/882 – über \
  die Zugänglichkeit des Bahnhofs und der zugehörigen Einrichtungen"

/-- Cross-Act-Zitat aus VO (EU) 2021/782 (`32021R0782`): Art. 40 hebt VO (EG) Nr. 1371/2007 zum
    7. Juni 2023 auf und leitet Bezugnahmen nach Maßgabe von Anhang IV (Entsprechungstabelle) um,
    wobei Anhang IV dem alten Art. 2 Abs. 2 VO (EG) Nr. 1371/2007 keine Entsprechung (`—`) zuordnet. -/
def bahn_art40_umleitung : Zitat := zitat "32021R0782" "Art. 40"
  "Die Verordnung (EG) Nr. 1371/2007 wird mit Wirkung vom 7. Juni 2023 aufgehoben. Bezugnahmen auf \
  die aufgehobene Verordnung gelten als Bezugnahmen auf die vorliegende Verordnung und sind nach \
  Maßgabe der Entsprechungstabelle in Anhang IV zu lesen."

/-! ## 1. Marktüberwachung bei Produkten, Schutzklauselverfahren und formale Nichtkonformität (Art. 19–22) -/

/-- Verstrichene Frist in vollen Monaten zuzüglich zusätzlicher Tage (für die exakte
    3-Monats-Einwandsfrist nach Art. 20 Abs. 7). -/
structure VerstricheneFristEAA where
  monate : Nat
  zusaetzlicheTage : Nat
deriving DecidableEq, Repr

/-- Prüft, ob eine verstrichene Frist noch innerhalb von höchstens `maxMonate` Monaten liegt. -/
def innerhalbMonateEAA (f : VerstricheneFristEAA) (maxMonate : Nat) : Bool :=
  f.monate < maxMonate || (f.monate == maxMonate && f.zusaetzlicheTage == 0)

/-- Art. 19 Abs. 2 Buchst. a–c (und sinngemäß Art. 23 Abs. 1 Buchst. a für Dienstleistungen):
    Umfang der Pflichtprüfung durch die Aufsichtsbehörde, wenn sich ein Wirtschaftsakteur auf
    Art. 14 berufen hat. -/
structure BehoerdenPruefungArt19Abs2 where
  beurteilungDurchgefuehrtGeprueft : Bool
  beurteilungUndAnhangVIKriterienUeberprueft : Bool
  einhaltungBarrierefreiheitsanforderungenGeprueft : Bool
deriving DecidableEq, Repr

/-- Art. 19 Abs. 2: Hat die Marktüberwachungsbehörde (bzw. nach Art. 23 Abs. 1 Buchst. a die
    Dienstleistungsbehörde) alle drei zwingenden Prüfschritte bei Berufung auf Art. 14 erfüllt? -/
def pruefungArt14VollstaendigArt19Abs2 (p : BehoerdenPruefungArt19Abs2) : Bool :=
  p.beurteilungDurchgefuehrtGeprueft &&
  p.beurteilungUndAnhangVIKriterienUeberprueft &&
  p.einhaltungBarrierefreiheitsanforderungenGeprueft

/-- Art. 19 Abs. 3: Hat ein Verbraucher auf Antrag Anspruch auf Bereitstellung der den
    Marktüberwachungsbehörden vorliegenden Konformitäts- und Art.-14-Informationen im
    barrierefreien Format?
    Ausnahme nur bei Vertraulichkeitsgründen nach Art. 19 Abs. 5 VO (EG) Nr. 765/2008 (`Option Bool`). -/
def verbraucherAuskunftBarrierefreiArt19Abs3 (antragGestellt : Bool)
    (informationenVorliegen : Bool) (vertraulichkeitsgrund : Option Bool) : Ergebnis :=
  if !antragGestellt || !informationenVorliegen then .nein
  else ergebnisNicht (vonOption vertraulichkeitsgrund)

/-- Verfahrensstufe im nationalen Marktüberwachungsverfahren nach Art. 20 Abs. 1–4. -/
inductive EskalationsStufeArt20 where
  /-- Produkt ist konform: keine Maßnahme nach Art. 20. -/
  | keineMassnahme
  /-- Stufe 1 (Art. 20 Abs. 1 UAbs. 2): Aufforderung zu geeigneten Korrekturmaßnahmen innerhalb
      angemessener Frist. -/
  | aufforderungKorrekturmassnahmen
  /-- Stufe 2 (Art. 20 Abs. 1 UAbs. 3): Verpflichtung des Wirtschaftsakteurs zur Marktrücknahme
      innerhalb zusätzlicher angemessener Frist (**nur** nach fruchtlosem Ablauf von Stufe 1!). -/
  | verpflichtungMarktruecknahme
  /-- Stufe 3 (Art. 20 Abs. 4): Behördliche vorläufige Maßnahmen (Untersagung, Einschränkung oder
      Rücknahme) samt unverzüglicher Mitteilung an Kommission und Mitgliedstaaten (**nur** nach
      fruchtlosem Ablauf von Stufe 2!). -/
  | vorlaeufigeBehoerdenMassnahmeUndMeldung
deriving DecidableEq, Repr

/-- Art. 20 Abs. 1 und 4: Bestimmt die unionsrechtlich zulässige und gebotene Eskalationsstufe. -/
def naechsteMassnahmeArt20 (nichtkonformFestgestellt : Bool)
    (ersteKorrekturfristErfolglos : Bool)
    (zusaetzlicheFristErfolglos : Bool) : EskalationsStufeArt20 :=
  if !nichtkonformFestgestellt then .keineMassnahme
  else if !ersteKorrekturfristErfolglos then .aufforderungKorrekturmassnahmen
  else if !zusaetzlicheFristErfolglos then .verpflichtungMarktruecknahme
  else .vorlaeufigeBehoerdenMassnahmeUndMeldung

/-- Art. 20 Abs. 7: Wurde ein Einwand eines anderen Mitgliedstaats oder der Kommission gegen eine
    vorläufige Maßnahme fristgerecht innerhalb von **drei Monaten** nach Erhalt der Mitteilung
    erhoben? -/
def einwandFristgerechtArt20Abs7 (verstricheneFrist : VerstricheneFristEAA) : Bool :=
  innerhalbMonateEAA verstricheneFrist 3

/-- Art. 20 Abs. 7 & Art. 21 Abs. 1–2: Ergebnis des Schutzklauselverfahrens nach einer gemeldeten
    vorläufigen nationalen Maßnahme. -/
inductive SchutzklauselErgebnisArt21 where
  /-- Kein fristgerechter Einwand innerhalb von 3 Monaten (und kein Kommissionsnachweis):
      Maßnahme gilt kraft Gesetzes als gerechtfertigt (Art. 20 Abs. 7). -/
  | kraftFristGerechtfertigtArt20Abs7
  /-- Fristgerechter Einwand oder Kommissionsprüfung (Art. 21 Abs. 1): Kommission hält Maßnahme
      für gerechtfertigt → alle Mitgliedstaaten müssen Marktrücknahme gewährleisten (Abs. 2 Satz 1). -/
  | kommissionGerechtfertigtUnionsweiteRuecknahme
  /-- Kommissionsprüfung: Maßnahme nicht gerechtfertigt → nationaler Mitgliedstaat muss sie
      zurücknehmen (Art. 21 Abs. 2 Satz 2). -/
  | kommissionUngerechtfertigtRuecknahmePflicht
  /-- Kommissionsentscheidung steht noch aus (`none`). -/
  | offenKommissionsentscheidung
deriving DecidableEq, Repr

/-- Art. 20 Abs. 7 & Art. 21 Abs. 1–2: Bestimmt das Ergebnis des Schutzklauselverfahrens. -/
def schutzklauselVerfahrenArt21
    (einwandErhoben : Bool)
    (einwandFrist : VerstricheneFristEAA)
    (kommissionNachweisUnvereinbarkeit : Bool)
    (kommissionHaeltFuerGerechtfertigt : Option Bool) : SchutzklauselErgebnisArt21 :=
  let verfahrenAusgeloest :=
    (einwandErhoben && einwandFristgerechtArt20Abs7 einwandFrist) ||
    kommissionNachweisUnvereinbarkeit
  if !verfahrenAusgeloest then
    .kraftFristGerechtfertigtArt20Abs7
  else
    match kommissionHaeltFuerGerechtfertigt with
    | some true => .kommissionGerechtfertigtUnionsweiteRuecknahme
    | some false => .kommissionUngerechtfertigtRuecknahmePflicht
    | none => .offenKommissionsentscheidung

/-- Ursache der Nichtkonformität nach Art. 20 Abs. 5 Buchst. a–b für die Folgepflichten nach
    Art. 21 Abs. 3–4. -/
inductive NichtkonformitaetsUrsacheArt20Abs5 where
  | produktVerstoesstGegenAnforderungen
  | mangelhafteHarmonisierteNorm
  | mangelhafteTechnischeSpezifikation
deriving DecidableEq, Repr

/-- Unionsrechtliche Folgepflicht der Kommission, wenn die nationale Maßnahme nach Art. 21 Abs. 1
    als gerechtfertigt gilt (Art. 21 Abs. 3–4). -/
inductive KommissionsFolgepflichtArt21 where
  | keineNormOderSpezifikationsMassnahme
  /-- Art. 21 Abs. 3: Einleitung des Einwandverfahrens nach Art. 11 VO (EU) Nr. 1025/2012. -/
  | verfahrenArt11VO1025
  /-- Art. 21 Abs. 4: Unverzügliches Durchführungsrechtsakt-Verfahren zur Änderung oder Aufhebung
      der technischen Spezifikation. -/
  | durchfuehrungsrechtsaktAenderungOderAufhebung
deriving DecidableEq, Repr

/-- Art. 21 Abs. 3–4: Bestimmt die Folgepflicht der Kommission bei gerechtfertigter nationaler
    Maßnahme. -/
def kommissionsFolgepflichtArt21Abs3_4 (massnahmeGerechtfertigt : Bool)
    (ursache : NichtkonformitaetsUrsacheArt20Abs5) : KommissionsFolgepflichtArt21 :=
  if !massnahmeGerechtfertigt then .keineNormOderSpezifikationsMassnahme
  else match ursache with
    | .produktVerstoesstGegenAnforderungen => .keineNormOderSpezifikationsMassnahme
    | .mangelhafteHarmonisierteNorm => .verfahrenArt11VO1025
    | .mangelhafteTechnischeSpezifikation => .durchfuehrungsrechtsaktAenderungOderAufhebung

/-- Die sieben abschließend genannten Tatbestände formaler Nichtkonformität nach Art. 22 Abs. 1
    Buchst. a–g. -/
inductive FormaleNichtkonformitaetArt22 where
  | ceVerletzungArt30OderArt18
  | ceNichtAngebracht
  | euKeNichtAusgestellt
  | euKeNichtKorrektAusgestellt
  | techDokuNichtVerfuegbarOderUnvollstaendig
  | kontaktangabenArt7Abs6OderArt9Abs4Mangelhaft
  | andereVerwaltungsanforderungArt7OderArt9
deriving DecidableEq, Repr

/-- Art. 22 Abs. 1–2: Gestufte Reaktion bei formaler Nichtkonformität — zunächst Aufforderung zur
    Korrektur (Abs. 1); erst wenn die formale Nichtkonformität **weiterbesteht**, darf/muss der
    Mitgliedstaat Einschränkung, Untersagung oder Marktrücknahme ergreifen (Abs. 2). -/
def zwangsmassnahmeBeiFormalerNichtkonformitaetArt22
    (_fall : FormaleNichtkonformitaetArt22)
    (korrekturAufforderungErfolgt : Bool)
    (nichtkonformitaetBestehtWeiter : Bool) : Bool :=
  korrekturAufforderungErfolgt && nichtkonformitaetBestehtWeiter

/-! ## 2. Dienstleistungen, andere Rechtsakte der Union, Rechtsdurchsetzung und Sanktionen (Art. 23–25, 29–30) -/

/-- Art. 24 Abs. 1–2 & Art. 25: Vermutungswirkung der EAA-Barrierefreiheitsanforderungen (bzw.
    harmonisierter Normen/technischer Spezifikationen nach Art. 15) für andere Unionsrechtsakte. -/
def vermutungFuerAndereUnionsrechtsakteArt24_25
    (andererRechtsaktBestimmtAnderes : Bool)
    (anhangIAbschnittVIOderArt15Erfuellt : Option Bool) : Ergebnis :=
  if andererRechtsaktBestimmtAnderes then .nein
  else vonOption anhangIAbschnittVIOderArt15Erfuellt

/-- Art. 29 Abs. 2: Kategorie des Rechtsbehelfs-Antragstellers. -/
inductive RechtsbehelfAkteurArt29 where
  /-- Art. 29 Abs. 2 Buchst. a: einzelner Verbraucher. -/
  | verbraucher
  /-- Art. 29 Abs. 2 Buchst. b: öffentliche Stelle mit berechtigtem Interesse. -/
  | oeffentlicheStelleMitBerechtigtemInteresse
  /-- Art. 29 Abs. 2 Buchst. b: privater Verband, Organisation oder andere juristische Person mit
      berechtigtem Interesse. -/
  | privaterVerbandMitBerechtigtemInteresse
  /-- Sonstige Stelle ohne berechtigtes Interesse. -/
  | ohneBerechtigtesInteresse
deriving DecidableEq, Repr

/-- Auslegungslesart zur Frage, ob Verbände oder öffentliche Stellen nach EAA Art. 29 ohne
    Einverständnis eines konkreten Beschwerdeführers klagen können:
    * Art. 29 Abs. 2 Buchst. b verlangt wörtlich ein Handeln „entweder im Namen oder im Interesse
      des Beschwerdeführers mit dessen Einverständnis“ (EN: „with his or her approval“).
    * Art. 29 Abs. 1 verpflichtet die Mitgliedstaaten allgemein zu „angemessenen und wirksamen
      Mitteln“ (Mindeststandard — nationale weitergehende Verbandsklagerechte bleiben zulässig). -/
inductive LesartArt29Abs2bOhneBeschwerdefuehrer where
  /-- Strenger Wortlaut des Art. 29 Abs. 2 Buchst. b: Unionsrechtlich zwingend geboten ist eine
      Klagebefugnis nur mit Einverständnis des Beschwerdeführers (ohne Einverständnis → `.nein`). -/
  | strengerWortlautEinverstaendnisNoetig
  /-- Öffnungsklausel-Lesart über Art. 29 Abs. 1: Weitergehende objektive Verbandsklagen ohne
      Beschwerdeführer-Einverständnis sind unionsrechtlich nicht vorgeschrieben, hängen aber vom
      nationalen Umsetzungsrecht ab (`.offen`). -/
  | nationalesErmessenArt29Abs1
deriving DecidableEq, Repr

/-- Art. 29 Abs. 2–3: Besteht nach der EAA unionsrechtlich ein Anspruch auf Zugang zu Gerichten
    oder zuständigen Verwaltungsbehörden?
    * **Vergabe-Ausnahme (Art. 29 Abs. 3):** Bei Vergabeverfahren nach RL 2014/24/EU oder
      RL 2014/25/EU gilt Art. 29 ausdrücklich **nicht** (`.nein`).
    * Verbraucher (Abs. 2 Buchst. a): `.ja`.
    * Öffentliche Stellen und private Verbände mit berechtigtem Interesse (Abs. 2 Buchst. b):
      mit Einverständnis des Beschwerdeführers `.ja`; ohne Einverständnis nach gewählter Lesart
      `.nein` bzw. `.offen`; bei ungeklärtem Einverständnis (`none`) `.offen`. -/
def klagebefugnisNachEAAArt29
    (lesart : LesartArt29Abs2bOhneBeschwerdefuehrer)
    (vergabeverfahrenRL2014_24_Oder_25 : Bool)
    (akteur : RechtsbehelfAkteurArt29)
    (einverstaendnisBeschwerdefuehrer : Option Bool) : Ergebnis :=
  if vergabeverfahrenRL2014_24_Oder_25 then
    .nein
  else
    match akteur with
    | .verbraucher => .ja
    | .ohneBerechtigtesInteresse => .nein
    | .oeffentlicheStelleMitBerechtigtemInteresse
    | .privaterVerbandMitBerechtigtemInteresse =>
      match einverstaendnisBeschwerdefuehrer with
      | some true => .ja
      | none => .offen
      | some false =>
        match lesart with
        | .strengerWortlautEinverstaendnisNoetig => .nein
        | .nationalesErmessenArt29Abs1 => .offen

/-- Art. 30 Abs. 1–5: Genügt eine nationale Sanktionsregelung bzw. -anwendung den unionsrechtlichen
    Anforderungen der EAA?
    * Bei Vergabeverfahren nach RL 2014/24/EU oder RL 2014/25/EU gilt Art. 30 nicht (Abs. 5 →
      `.nein` i. S. v. Art.-30-Regime unanwendbar).
    * Andernfalls verlangt Abs. 2 wirksame, verhältnismäßige und abschreckende Sanktionen sowie
      bei Nichtbefolgung zwingend flankierende wirksame Abhilfemaßnahmen; Abs. 4 verlangt die
      Berücksichtigung von Ernsthaftigkeit, Zahl nicht konformer Produkte/Dienstleistungen und
      Zahl betroffener Personen. -/
def sanktionenAnwendbarUndKonformArt30
    (vergabeverfahrenRL2014_24_Oder_25 : Bool)
    (wirksamVerhaeltnismaessigAbschreckend : Option Bool)
    (nichtbefolgungVorliegend : Bool)
    (flankiertDurchWirksameAbhilfe : Option Bool)
    (umfangUndBetroffenenzahlBeruecksichtigt : Option Bool) : Ergebnis :=
  if vergabeverfahrenRL2014_24_Oder_25 then
    .nein
  else
    let abhilfeOk :=
      if nichtbefolgungVorliegend then vonOption flankiertDurchWirksameAbhilfe else .ja
    ergebnisUnd (vonOption wirksamVerhaeltnismaessigAbschreckend) <|
    ergebnisUnd abhilfeOk (vonOption umfangUndBetroffenenzahlBeruecksichtigt)

/-! ## 3. Cross-Act-Brücken (Verbandsklagen-RL & Personenbeförderungs-Verordnungen) -/

/-- **Cross-Act-Brücke 1 (EAA Art. 29 vs. Verbandsklagen-RL (EU) 2020/1828):**
    Prüfung direkt gegen `EuLawLean.Verbandsklagen`:
    1. Anhang I Nr. `(66)` der RL (EU) 2020/1828 (`02020L1828-20260802`) ist **nicht** die EAA
       RL (EU) 2019/882, sondern die **Warenkauf-RL (EU) 2019/771** (`.direktInAnhangI 66` —
       innerhalb Leans aus `EuLawLean.Verbandsklagen` bewiesen).
    2. **Offenlegung zur Eingabe `normInAnhangI := false`:** Dass RL (EU) 2019/882 in Anhang I der
       RL (EU) 2020/1828 vollständig fehlt, wird hier als **empirische Eingabe** aus dem Abgleich
       gegen den konsolidierten Primärtext `sources/extracts/02020L1828-20260802.txt` übergeben
       und **nicht** innerhalb Leans aus `EuLawLean.Verbandsklagen` abgeleitet (da der dortige
       Typ `FormalisierterRechtsakt` keinen vollständigen Anhang-I-Negativkatalog enthält). Auf
       dieser Grundlage eröffnet ein isolierter EAA-Verstoß den unionsrechtlichen
       Pflicht-Anwendungsbereich der Verbandsklagen-RL **nicht**
       (`anwendungsbereichEroeffnetArt2 = .nein`), selbst wenn ein Mitgliedstaat sein nationales
       Recht nach ErwG 18 freiwillig ausdehnt.
    3. Kollektive Rechtsdurchsetzung isolierter EAA-Verstöße stützt sich unionsrechtlich daher
       allein auf EAA Art. 29 Abs. 2 Buchst. b (die das Einverständnis des Beschwerdeführers
       voraussetzt!) — anders als bei parallelen Verstößen gegen in Anhang I gelistete Rechtsakte
       (z. B. Warenkauf Nr. `(66)`, Bahn-VO Nr. `(18)` ab `20230607`, Bus-VO Nr. `(38)`,
       Schiff-VO Nr. `(35)`, Flug-VO Nr. `(13)` — innerhalb Leans bewiesen). -/
theorem bruecke_eaa_art29_vs_verbandsklagen_anhangI (stichtag : DatumZahl)
    (hAb20230607 : stichtag ≥ 20230607) :
    EuLawLean.Verbandsklagen.anhangIStatusFormalisiert stichtag .warenkauf_2019_771 =
      .direktInAnhangI 66 ∧
    EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2
      { verstossDurchUnternehmer := some true
        normInAnhangI := false
        kollektivinteressenVerbraucherBetroffenOderBedroht := some true
        zeitstatus := .fortdauernd
        nationaleAusdehnungErwG18 := true } = .nein ∧
    klagebefugnisNachEAAArt29 .strengerWortlautEinverstaendnisNoetig false
      .privaterVerbandMitBerechtigtemInteresse (some true) = .ja ∧
    klagebefugnisNachEAAArt29 .strengerWortlautEinverstaendnisNoetig false
      .privaterVerbandMitBerechtigtemInteresse (some false) = .nein ∧
    EuLawLean.Verbandsklagen.vonAnhangIErfasst stichtag .bahn_2021_782 = true ∧
    EuLawLean.Verbandsklagen.vonAnhangIErfasst stichtag .bus_181_2011 = true ∧
    EuLawLean.Verbandsklagen.vonAnhangIErfasst stichtag .schiff_1177_2010 = true ∧
    EuLawLean.Verbandsklagen.vonAnhangIErfasst stichtag .fluggastrechte_261_2004 = true := by
  refine ⟨rfl, rfl, rfl, rfl, ?_, rfl, rfl, rfl⟩
  unfold EuLawLean.Verbandsklagen.vonAnhangIErfasst
    EuLawLean.Verbandsklagen.anhangIStatusFormalisiert
    EuLawLean.Verbandsklagen.stichtagBahnUmleitung
  simp [hAb20230607]

/-- **Cross-Act-Brücke 2a (EAA Art. 2 Abs. 2 Buchst. c & f, Art. 3 Nr. 33, Art. 4 Abs. 3, Art. 5 vs.
    Bahnfahrgastrechte VO (EU) 2021/782):**
    * **Verweisungs- und Umleitungshinweis (Aufhebung VO (EG) Nr. 1371/2007):** EAA Art. 3 Nr. 33
      und Art. 5 verweisen im unnovellierten Richtlinientext weiterhin statisch auf die zum
      7. Juni 2023 aufgehobene **VO (EG) Nr. 1371/2007**. Diese Brücke nutzt **VO (EU) 2021/782**
      über deren Umleitungsklausel in Art. 40 Abs. 2; dabei ist zu beachten, dass **Anhang IV
      (Entsprechungstabelle) der VO (EU) 2021/782 dem alten Art. 2 Abs. 2 VO (EG) Nr. 1371/2007
      keine Entsprechung (`—`) zuordnet** (nur alt Art. 2 Abs. 1 → neu Art. 2 Abs. 1).
    * **Spannungsverhältnis im Stadt-, Vorort- und Regionalbahnverkehr:**
      1. Unter **VO (EU) 2021/782** (`EuLawLean.Bahn.voAnwendbar`) gehört Art. 22 (PRM-Informationen
         „auch in barrierefreien Formaten gemäß den Bestimmungen … der Richtlinie (EU) 2019/882“)
         zum **unabdingbaren Kernbestand** nach Art. 2 Abs. 8 UAbs. 1 — gilt also auch im Stadt-,
         Vorort- und Regionalverkehr zwingend (`.ja`), selbst bei umfassender nationaler
         Ausnahmeerklärung!
      2. Unter der **EAA** selbst (Art. 2 Abs. 2 Buchst. c, Art. 4 Abs. 3 UAbs. 1, vgl. ErwG 31
         Satz 3 VO (EU) 2021/782) sind **reine Informations-Websites** (`.website false`) im
         Stadt-, Vorort- und Regionalbahnverkehr unter **beiden** Lesarten ausgenommen (`false`),
         während interaktive Selbstbedienungsterminals (Ziff. v) allein Anhang I Abschnitt IV
         Buchst. d unterfallen — und bei einer **Online-Ticket-Website** (`.website true`) die
         Lesarten-Divergenz zwischen `.spezialitaetArt2Abs2c` (`false`) und
         `.kumulativECommerceErwg35_43` (`true`, Art. 2 Abs. 2 Buchst. f i. V. m. ErwG 35 & 43,
         Abschnitte III und IV) greift! -/
theorem bruecke_eaa_vs_bahn_nahverkehr_kernbestand (stichtag : DatumZahl)
    (hAb20250628 : stichtag ≥ stichtagGeltung) :
    let gross : UnternehmensKennzahlen := ⟨500, 100000000, 100000000, none⟩
    EuLawLean.Bahn.voAnwendbar stichtag true .stadtOderVorortverkehr
      .kernbestandArt2Abs8UAbs1 (some true) (some false) none = .ja ∧
    EuLawLean.Bahn.voAnwendbar stichtag true .regionalverkehr
      .kernbestandArt2Abs8UAbs1 (some true) (some false) none = .ja ∧
    dienstleistungSachlichErfasstArt2Abs2 .spezialitaetArt2Abs2c
      (.personenbefoerderung .schiene true (.website false)) = false ∧
    dienstleistungSachlichErfasstArt2Abs2 .kumulativECommerceErwg35_43
      (.personenbefoerderung .schiene true (.website false)) = false ∧
    dienstleistungSachlichErfasstArt2Abs2 .spezialitaetArt2Abs2c
      (.personenbefoerderung .schiene true (.website true)) = false ∧
    dienstleistungSachlichErfasstArt2Abs2 .kumulativECommerceErwg35_43
      (.personenbefoerderung .schiene true (.website true)) = true ∧
    dienstleistungSachlichErfasstArt2Abs2 .spezialitaetArt2Abs2c
      (.personenbefoerderung .schiene true (.interaktivesSelbstbedienungsterminal true false)) = true ∧
    anhangIPflichtFuerDienstleistungArt4Abs3 .kumulativECommerceErwg35_43
      .erwg53Empfehlung2003_361Zurechnung
      (.personenbefoerderung .schiene true (.interaktivesSelbstbedienungsterminal true false)) gross =
      ⟨false, false, false, true, false⟩ ∧
    anhangIPflichtFuerDienstleistungArt4Abs3 .kumulativECommerceErwg35_43
      .erwg53Empfehlung2003_361Zurechnung
      (.personenbefoerderung .schiene true (.website true)) gross =
      ⟨false, false, true, true, false⟩ ∧
    anhangIPflichtFuerDienstleistungArt4Abs3 .spezialitaetArt2Abs2c
      .erwg53Empfehlung2003_361Zurechnung
      (.personenbefoerderung .schiene false (.website false)) gross =
      ⟨false, false, true, true, false⟩ := by
  have hBahn : stichtag ≥ 20230607 :=
    Nat.le_trans (show (20230607 : Nat) ≤ 20250628 by decide) hAb20250628
  have hNotLt : ¬ (stichtag < 20230607) := Nat.not_lt.mpr hBahn
  refine ⟨?_, ?_, by decide, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩
  · unfold EuLawLean.Bahn.voAnwendbar; simp [hNotLt]
  · unfold EuLawLean.Bahn.voAnwendbar; simp [hNotLt]

/-- Art. 3 Nr. 32 EAA: Abbildung des Schutzumfangs der Bus-Fahrgastrechte-VO (EU) Nr. 181/2011
    (`EuLawLean.BusSchiff.Bus.Schutzumfang`) auf den sachlichen Busverkehrs-Begriff der EAA.
    Art. 3 Nr. 32 erfasst exakt Art. 2 Abs. 1 (`.vollstaendig`) und Art. 2 Abs. 2
    (`.kernrechteUnter250km`), **nicht** jedoch Gelegenheitsverkehrsdienste nach Art. 2 Abs. 3
    (`.gelegenheitsverkehr`). -/
def busSchutzumfangErfasstNachEAAArt3Nr32 : EuLawLean.BusSchiff.Bus.Schutzumfang → Bool
  | .vollstaendig | .kernrechteUnter250km => true
  | .gelegenheitsverkehr | .nichtAnwendbar => false

/-- **Cross-Act-Brücke 2b (EAA Art. 3 Nr. 32 & Art. 2 Abs. 2 Buchst. c/f vs. Bus-Fahrgastrechte-VO
    (EU) Nr. 181/2011):**
    Beweist mittels `EuLawLean.BusSchiff.Bus.schutzumfang`, dass Linienbusverkehr sowohl ab 250 km
    als auch unter 250 km unter EAA Art. 3 Nr. 32 fällt, **Gelegenheitsverkehr** (Art. 2 Abs. 3
    VO (EU) Nr. 181/2011) jedoch ausgeschlossen bleibt — während bei einem Stadt- oder Regionalbus
    unter 250 km reine Informations-Websites (`.website false`) unter beiden Lesarten ausgenommen
    sind, Selbstbedienungsterminals (Ziff. v) stets erfasst bleiben und Online-Ticket-Shops
    (`.website true` / `.mobilDienstOderApp true`) zwischen `.spezialitaetArt2Abs2c` (`false`) und
    `.kumulativECommerceErwg35_43` (`true`, Art. 2 Abs. 2 Buchst. f i. V. m. ErwG 35 & 43)
    divergieren. -/
theorem bruecke_eaa_vs_bus_linien_vs_gelegenheitsverkehr :
    let uFern := EuLawLean.BusSchiff.Bus.schutzumfang 20250701 true false (.linienverkehr 300)
    let uKurz := EuLawLean.BusSchiff.Bus.schutzumfang 20250701 true false (.linienverkehr 80)
    let uGel  := EuLawLean.BusSchiff.Bus.schutzumfang 20250701 true false .gelegenheitsverkehr
    busSchutzumfangErfasstNachEAAArt3Nr32 uFern = true ∧
    busSchutzumfangErfasstNachEAAArt3Nr32 uKurz = true ∧
    busSchutzumfangErfasstNachEAAArt3Nr32 uGel = false ∧
    dienstleistungSachlichErfasstArt2Abs2 .spezialitaetArt2Abs2c
      (.personenbefoerderung .bus false (.website false)) = true ∧
    dienstleistungSachlichErfasstArt2Abs2 .spezialitaetArt2Abs2c
      (.personenbefoerderung .bus true (.website false)) = false ∧
    dienstleistungSachlichErfasstArt2Abs2 .kumulativECommerceErwg35_43
      (.personenbefoerderung .bus true (.website false)) = false ∧
    dienstleistungSachlichErfasstArt2Abs2 .spezialitaetArt2Abs2c
      (.personenbefoerderung .bus true (.website true)) = false ∧
    dienstleistungSachlichErfasstArt2Abs2 .kumulativECommerceErwg35_43
      (.personenbefoerderung .bus true (.website true)) = true ∧
    dienstleistungSachlichErfasstArt2Abs2 .spezialitaetArt2Abs2c
      (.personenbefoerderung .bus true (.interaktivesSelbstbedienungsterminal true false)) = true := by
  decide

/-- Art. 3 Nr. 34 EAA: Abbildung des Schutzumfangs der Schiff-Fahrgastrechte-VO (EU) Nr. 1177/2010
    (`EuLawLean.BusSchiff.Schiff.Schutzumfang`) auf den sachlichen Schiffsverkehrs-Begriff der EAA
    (Art. 2 Abs. 1 ohne Art. 2 Abs. 2 VO (EU) Nr. 1177/2010). -/
def schiffSchutzumfangErfasstNachEAAArt3Nr34 : EuLawLean.BusSchiff.Schiff.Schutzumfang → Ergebnis
  | .personenverkehrsdienst | .kreuzfahrt => .ja
  | .nichtAnwendbar => .nein
  | .offenWegenNationalerAusnahme | .offenWegenEinordnung => .offen

/-- **Cross-Act-Brücke 2c (EAA Art. 3 Nr. 34–36 vs. Schiff-Fahrgastrechte-VO (EU) Nr. 1177/2010):**
    1. Personenverkehrsdienste (ab 500 m, > 12 Fahrgäste, > 3 Besatzung) und Kreuzfahrten nach
       Art. 2 Abs. 1 VO (EU) Nr. 1177/2010 fallen unter EAA Art. 3 Nr. 34, während Kleinschiffe
       (≤ 12 Fahrgäste, Art. 2 Abs. 2) ausgenommen sind.
    2. **Systembruch gegenüber Bus und Bahn (Art. 3 Nr. 35–36):** Da die Nahverkehrsdefinitionen
       des Art. 3 Nr. 35–36 abschließend nur „Eisenbahn, Bus, U-Bahn, Straßenbahn und Trolleybus“
       nennen, greift die Stadt-, Vorort- und Regionalverkehrs-Ausnahme **nicht** für
       Personenfähren im Stadt- oder Regionalverkehr — selbst reine Informations-Websites und
       elektronische Tickets bleiben unabhängig von der E-Commerce-Lesart voll von der EAA erfasst! -/
theorem bruecke_eaa_vs_schiff_keine_nahverkehrsausnahme (lesart : LesartNahverkehrVsECommerce) :
    let faehreGross : EuLawLean.BusSchiff.Schiff.SchiffMerkmale :=
      ⟨120, 6, 2000, false, false⟩
    let kleinboot : EuLawLean.BusSchiff.Schiff.SchiffMerkmale :=
      ⟨12, 4, 2000, false, false⟩
    let uFaehre := EuLawLean.BusSchiff.Schiff.schutzumfang .nurHistorischeBis36 20250701
      true true true .personenverkehrsdienst faehreGross false none
    let uKlein := EuLawLean.BusSchiff.Schiff.schutzumfang .nurHistorischeBis36 20250701
      true true true .personenverkehrsdienst kleinboot false none
    schiffSchutzumfangErfasstNachEAAArt3Nr34 uFaehre = .ja ∧
    schiffSchutzumfangErfasstNachEAAArt3Nr34 uKlein = .nein ∧
    verkehrstraegerFaelltUnterNahverkehrsdefinitionArt3Nr35_36 .schiff = false ∧
    dienstleistungSachlichErfasstArt2Abs2 lesart
      (.personenbefoerderung .schiff true (.website false)) = true ∧
    dienstleistungSachlichErfasstArt2Abs2 lesart
      (.personenbefoerderung .schiff true (.elektronischesTicketOderTicketdienst false)) = true := by
  cases lesart <;> decide

/-- Auslegungslesart zum räumlichen Anwendungsbereich von **Art. 3 Nr. 31 EAA** im Luftverkehr:
    * Halbsatz 1 nennt pauschal Flüge, bei denen von einem EU-Flughafen „abgeflogen, auf einem
      solchen angekommen oder ein solcher im Transit benutzt wird“ (angelehnt an Art. 1 Abs. 2
      VO (EG) Nr. 1107/2006 für flughafenseitige Hilfen).
    * Halbsatz 2 ergänzt „einschließlich Flüge ab einem in einem Drittland gelegenen Flughafen zu
      einem im Hoheitsgebiet eines Mitgliedstaats gelegenen Flughafen, wenn diese Dienste von einem
      Luftfahrtunternehmen der Union betrieben werden“ (angelehnt an Art. 1 Abs. 3 VO (EG)
      Nr. 1107/2006 und **ErwG 37** Satz 3–4).
    * Beide Halbsätze stehen bei Drittlandsabflügen zu einem EU-Flughafen durch ein
      **Drittstaats-Luftfahrtunternehmen** (z. B. Istanbul–Frankfurt) in einem offenen
      Auslegungsspannungsverhältnis! -/
inductive LesartLuftverkehrArt3Nr31 where
  /-- **Weite Wortlautlesart (Ankunftsklausel in Halbsatz 1):** Jeder Flug mit Ankunft auf einem
      EU-Flughafen fällt bereits unter Halbsatz 1 (`.ja`), auch wenn er von einem
      Drittstaats-Luftfahrtunternehmen betrieben wird; Halbsatz 2 („einschließlich …
      Luftfahrtunternehmen der Union“) läuft damit bei Drittlandsabflügen leer. -/
  | weiteAnkunftsklauselWortlaut
  /-- **Systematische Lesart nach ErwG 37 und Art. 1 Abs. 3 VO (EG) Nr. 1107/2006:** Abflüge aus
      einem Drittland zu einem EU-Flughafen fallen für den Luftverkehrsdienst nur dann unter die
      EAA, wenn ein **Luftfahrtunternehmen der Union** den Dienst betreibt (`.gemeinschaft` → `.ja`,
      `.ewrOderSchweiz` → `.offen`, `.drittstaat` → `.nein`, vorbehaltlich rein im Unionsgebiet
      erbrachter Einzelelemente nach ErwG 37 Satz 2). Dadurch bleibt Halbsatz 2 („einschließlich“)
      bei widerspruchsfreien Eingaben konstitutiv und erreichbar! -/
  | systematischErwg37UndVO1107
deriving DecidableEq, Repr

/-- Art. 3 Nr. 31 EAA (i. V. m. ErwG 37 und VO (EG) Nr. 1107/2006): Räumliche Erfassung von
    Personenbeförderungsdiensten im Luftverkehr.
    * Abflug im Unionsgebiet (`.abflugInMitgliedstaat`): unter **beiden** Lesarten für sämtliche
      Luftfahrtunternehmen (auch Drittstaats-Carrier) erfasst (`.ja`, ErwG 37 Satz 4).
    * Abflug in EWR/Schweiz (`.abflugEwrOderSchweiz`): `.offen` (gesonderte Abkommen).
    * Abflug im Drittland mit Ziel EU-Flughafen (`.drittstaatZuMitgliedstaat`):
      - unter `.weiteAnkunftsklauselWortlaut`: stets `.ja` (Halbsatz 1);
      - unter `.systematischErwg37UndVO1107`: erfasst nur bei Luftfahrtunternehmen der Union
        (`.gemeinschaft` → `.ja`, `.ewrOderSchweiz` → `.offen`, `.drittstaat` → `.nein`).
    * Drittland → Drittland (`.drittstaatZuDrittstaat`): erfasst genau bei **Transit** über einen
      EU-Flughafen (`euFlughafenImTransitGenutzt = true` → `.ja`, sonst `.nein`). -/
def luftverkehrRaeumlichErfasstEAAArt3Nr31
    (lesart : LesartLuftverkehrArt3Nr31)
    (strecke : EuLawLean.Flug.Streckenart)
    (unternehmen : EuLawLean.Flug.LuftfahrtunternehmenHerkunft)
    (euFlughafenImTransitGenutzt : Bool) : Ergebnis :=
  match strecke with
  | .abflugInMitgliedstaat => .ja
  | .abflugEwrOderSchweiz => .offen
  | .drittstaatZuMitgliedstaat =>
    match lesart with
    | .weiteAnkunftsklauselWortlaut => .ja
    | .systematischErwg37UndVO1107 =>
      match unternehmen with
      | .gemeinschaft => .ja
      | .ewrOderSchweiz => .offen
      | .drittstaat => .nein
  | .drittstaatZuDrittstaat =>
    if euFlughafenImTransitGenutzt then .ja else .nein

/-- Art. 5 EAA: Konformitätsvermutung und Kumulationsregel im Verhältnis zu den
    Personenbeförderungs-Verordnungen (VO 261/2004, VO 1107/2006, VO 1371/2007 → VO 2021/782,
    VO 1177/2010, VO 181/2011):
    * Soweit eine Verkehrsdienst-Verordnung entsprechende Informations- und
      Barrierefreiheitsvorschriften enthält und eingehalten wird, gilt Konformität als vermutet.
    * Enthält die EAA **zusätzliche** Anforderungen, finden diese in vollem Umfang Anwendung. -/
def verkehrsdienstKonformArt5
    (erfuelltVerordnungsInfoPflichten : Option Bool)
    (zusaetzlicheEaaAnforderungenVorhanden : Bool)
    (erfuelltZusaetzlicheEaaAnforderungen : Option Bool) : Ergebnis :=
  if !zusaetzlicheEaaAnforderungenVorhanden then
    vonOption erfuelltVerordnungsInfoPflichten
  else
    ergebnisUnd
      (vonOption erfuelltVerordnungsInfoPflichten)
      (vonOption erfuelltZusaetzlicheEaaAnforderungen)

/-- **Cross-Act-Brücke 2d (EAA Art. 3 Nr. 31 & Art. 5 vs. Fluggastrechte-VO (EG) Nr. 261/2004):**
    1. **Keine pauschale räumliche Abweichung bei Drittlandsabflügen:** Unter der systematischen
       ErwG-37- und VO-1107/2006-Lesart (`.systematischErwg37UndVO1107`) verläuft EAA Art. 3 Nr. 31
       bei Abflügen aus einem Drittland zu einem EU-Flughafen **im Gleichlauf** mit Art. 3 Abs. 1
       Buchst. b VO (EG) Nr. 261/2004: Luftfahrtunternehmen der Union sind erfasst (`.ja` —
       Halbsatz 2 ist erreichbar und nicht vakuumhaft!), Drittstaats-Luftfahrtunternehmen hingegen
       nicht (`.nein`). Eine Abweichung entsteht allein unter der weiten Wortlautlesart der
       Ankunftsklausel (`.weiteAnkunftsklauselWortlaut` → `.ja`) sowie bei EU-Transit auf einer
       Drittland–Drittland-Strecke (`.drittstaatZuDrittstaat` mit `euFlughafenImTransitGenutzt =
       true`).
    2. Bei Abflügen von einem EU-Flughafen erfassen sowohl VO (EG) Nr. 261/2004 als auch EAA
       Art. 3 Nr. 31 unter beiden Lesarten auch Drittstaats-Luftfahrtunternehmen (`.ja`).
    3. Nach EAA Art. 5 Satz 2 reicht die Erfüllung der bestehenden Fahrgastrechte-Verordnungen
       allein nicht aus, wenn die EAA weitergehende Barrierefreiheitsanforderungen stellt. -/
theorem bruecke_eaa_vs_flug_territorial_und_art5 :
    EuLawLean.Flug.territorialAnwendbar .drittstaatZuMitgliedstaat .drittstaat (some false) = .nein ∧
    luftverkehrRaeumlichErfasstEAAArt3Nr31 .systematischErwg37UndVO1107
      .drittstaatZuMitgliedstaat .drittstaat false = .nein ∧
    luftverkehrRaeumlichErfasstEAAArt3Nr31 .weiteAnkunftsklauselWortlaut
      .drittstaatZuMitgliedstaat .drittstaat false = .ja ∧
    EuLawLean.Flug.territorialAnwendbar .drittstaatZuMitgliedstaat .gemeinschaft (some false) = .ja ∧
    luftverkehrRaeumlichErfasstEAAArt3Nr31 .systematischErwg37UndVO1107
      .drittstaatZuMitgliedstaat .gemeinschaft false = .ja ∧
    EuLawLean.Flug.territorialAnwendbar .abflugInMitgliedstaat .drittstaat none = .ja ∧
    luftverkehrRaeumlichErfasstEAAArt3Nr31 .systematischErwg37UndVO1107
      .abflugInMitgliedstaat .drittstaat false = .ja ∧
    EuLawLean.Flug.territorialAnwendbar .drittstaatZuDrittstaat .drittstaat none = .nein ∧
    luftverkehrRaeumlichErfasstEAAArt3Nr31 .systematischErwg37UndVO1107
      .drittstaatZuDrittstaat .drittstaat true = .ja ∧
    verkehrsdienstKonformArt5 (some true) false none = .ja ∧
    verkehrsdienstKonformArt5 (some true) true (some false) = .nein ∧
    verkehrsdienstKonformArt5 (some true) true none = .offen := by
  decide

/-- **Lesarten-Divergenz zu EAA Art. 3 Nr. 31 vs. ErwG 37 am konkreten Beispiel Istanbul–Frankfurt
    (Auslösefall für Karte `915`):**
    Fliegt ein **Drittstaats-Luftfahrtunternehmen** auf der Strecke **Istanbul → Frankfurt**
    (`.drittstaatZuMitgliedstaat`, `.drittstaat`, kein EU-Transit), so divergieren die beiden
    Lesarten von Art. 3 Nr. 31 unmittelbar:
    1. Nach der **weiten Wortlautlesart der Ankunftsklausel** (`.weiteAnkunftsklauselWortlaut`,
       Halbsatz 1 „auf einem solchen angekommen“) ist der Flug erfasst (`.ja`), womit Halbsatz 2
       („einschließlich … Luftfahrtunternehmen der Union“) redundant wird.
    2. Nach der **systematischen ErwG-37- und VO-1107/2006-Lesart** (`.systematischErwg37UndVO1107`)
       ist der Flug **nicht** erfasst (`.nein`), genau wie unter VO (EG) Nr. 261/2004 — während
       derselbe Flug Istanbul → Frankfurt bei einem **Luftfahrtunternehmen der Union**
       (`.gemeinschaft`) unter **beiden** Lesarten erfasst ist (`.ja`), sodass Halbsatz 2
       („einschließlich“) bei widerspruchsfreier Eingabe echt trägt!
    3. Auf dem Rückflug **Frankfurt → Istanbul** (`.abflugInMitgliedstaat`) ist dasselbe
       Drittstaats-Luftfahrtunternehmen unter **beiden** Lesarten erfasst (`.ja`). -/
theorem art3Nr31_luftverkehr_istanbul_frankfurt_divergenz :
    luftverkehrRaeumlichErfasstEAAArt3Nr31 .weiteAnkunftsklauselWortlaut
      .drittstaatZuMitgliedstaat .drittstaat false = .ja ∧
    luftverkehrRaeumlichErfasstEAAArt3Nr31 .systematischErwg37UndVO1107
      .drittstaatZuMitgliedstaat .drittstaat false = .nein ∧
    EuLawLean.Flug.territorialAnwendbar .drittstaatZuMitgliedstaat .drittstaat (some false) = .nein ∧
    luftverkehrRaeumlichErfasstEAAArt3Nr31 .weiteAnkunftsklauselWortlaut
      .drittstaatZuMitgliedstaat .gemeinschaft false = .ja ∧
    luftverkehrRaeumlichErfasstEAAArt3Nr31 .systematischErwg37UndVO1107
      .drittstaatZuMitgliedstaat .gemeinschaft false = .ja ∧
    luftverkehrRaeumlichErfasstEAAArt3Nr31 .weiteAnkunftsklauselWortlaut
      .abflugInMitgliedstaat .drittstaat false = .ja ∧
    luftverkehrRaeumlichErfasstEAAArt3Nr31 .systematischErwg37UndVO1107
      .abflugInMitgliedstaat .drittstaat false = .ja := by
  decide

/-! ## 4. Beweise zu Marktüberwachung, Schutzklausel, formaler Nichtkonformität, Art. 29 und Art. 30 -/

/-- Art. 20 Abs. 1–4: Beweis der streng gestuften Eskalation — Marktrücknahme erst nach erfolgloser
    erster Korrekturfrist, vorläufige Zwangsmaßnahmen erst nach erfolgloser zusätzlicher Frist. -/
theorem art20_stufenfolge_marktueberwachung :
    naechsteMassnahmeArt20 false false false = .keineMassnahme ∧
    naechsteMassnahmeArt20 true false false = .aufforderungKorrekturmassnahmen ∧
    naechsteMassnahmeArt20 true true false = .verpflichtungMarktruecknahme ∧
    naechsteMassnahmeArt20 true true true = .vorlaeufigeBehoerdenMassnahmeUndMeldung := by
  decide

/-- Art. 20 Abs. 7 & Art. 21: Exakter beidseitiger Grenzwertsatz zur 3-Monats-Einwandsfrist
    (`⟨3, 0⟩` fristgerecht vs. `⟨3, 1⟩` verfristet → Rechtfertigungsfiktion) sowie Folgepflichten
    nach Art. 21 Abs. 3–4. -/
theorem art20Abs7_art21_dreimonatsfrist_und_folgen :
    einwandFristgerechtArt20Abs7 ⟨2, 30⟩ = true ∧
    einwandFristgerechtArt20Abs7 ⟨3, 0⟩ = true ∧
    einwandFristgerechtArt20Abs7 ⟨3, 1⟩ = false ∧
    schutzklauselVerfahrenArt21 true ⟨3, 1⟩ false (some false) =
      .kraftFristGerechtfertigtArt20Abs7 ∧
    schutzklauselVerfahrenArt21 true ⟨3, 0⟩ false (some false) =
      .kommissionUngerechtfertigtRuecknahmePflicht ∧
    schutzklauselVerfahrenArt21 true ⟨3, 0⟩ false (some true) =
      .kommissionGerechtfertigtUnionsweiteRuecknahme ∧
    schutzklauselVerfahrenArt21 true ⟨3, 0⟩ false none =
      .offenKommissionsentscheidung ∧
    kommissionsFolgepflichtArt21Abs3_4 true .mangelhafteHarmonisierteNorm =
      .verfahrenArt11VO1025 ∧
    kommissionsFolgepflichtArt21Abs3_4 true .mangelhafteTechnischeSpezifikation =
      .durchfuehrungsrechtsaktAenderungOderAufhebung ∧
    kommissionsFolgepflichtArt21Abs3_4 false .mangelhafteHarmonisierteNorm =
      .keineNormOderSpezifikationsMassnahme := by
  decide

/-- Art. 22 Abs. 1–2: Zwangsmittel bei formaler Nichtkonformität setzen zwingend voraus, dass
    zuvor eine Korrekturaufforderung ergangen ist und der Mangel weiterbesteht. -/
theorem art22_formaleNichtkonformitaet_stufen (f : FormaleNichtkonformitaetArt22) :
    zwangsmassnahmeBeiFormalerNichtkonformitaetArt22 f false true = false ∧
    zwangsmassnahmeBeiFormalerNichtkonformitaetArt22 f true false = false ∧
    zwangsmassnahmeBeiFormalerNichtkonformitaetArt22 f true true = true := by
  exact ⟨rfl, rfl, rfl⟩

/-- Art. 29 Abs. 3 & Art. 30 Abs. 5: Vergabeverfahren nach RL 2014/24/EU und RL 2014/25/EU sind
    sowohl von der EAA-Rechtsdurchsetzung (Art. 29) als auch vom EAA-Sanktionsregime (Art. 30)
    vollständig ausgenommen; Lesarten-Divergenz bei Art. 29 Abs. 2 Buchst. b ohne Einverständnis. -/
theorem art29_art30_vergabeAusnahme_und_lesartenDivergenz
    (lesart : LesartArt29Abs2bOhneBeschwerdefuehrer)
    (a : RechtsbehelfAkteurArt29) (einv : Option Bool) :
    klagebefugnisNachEAAArt29 lesart true a einv = .nein ∧
    sanktionenAnwendbarUndKonformArt30 true (some true) false (some true) (some true) = .nein ∧
    klagebefugnisNachEAAArt29 .strengerWortlautEinverstaendnisNoetig false
      .oeffentlicheStelleMitBerechtigtemInteresse (some false) = .nein ∧
    klagebefugnisNachEAAArt29 .nationalesErmessenArt29Abs1 false
      .oeffentlicheStelleMitBerechtigtemInteresse (some false) = .offen ∧
    sanktionenAnwendbarUndKonformArt30 false (some true) true (some false) (some true) = .nein ∧
    sanktionenAnwendbarUndKonformArt30 false (some true) true (some true) (some true) = .ja ∧
    sanktionenAnwendbarUndKonformArt30 false (some true) true none (some true) = .offen := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

end EuLawLean.EAA
