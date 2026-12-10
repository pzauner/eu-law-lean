import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.EAA.GeltungUndAusnahmen

/-!
# European Accessibility Act (EAA): Akteurspflichten, Lieferkette, Konformität und CE-Kennzeichnung (Art. 7–18 sowie Anhänge IV und V RL (EU) 2019/882)

Rechtsakt: Richtlinie (EU) 2019/882 des Europäischen Parlaments und des Rates vom 17. April 2019
über die Barrierefreiheitsanforderungen für Produkte und Dienstleistungen (Barrierefreiheitsrichtlinie
/ European Accessibility Act — EAA), Amtsblatt der EU L 151 vom 7. 6. 2019, S. 70 (`32019L0882`,
unnovelliert; deutsche Berichtigung `32019L0882R(01)` betrifft nur ErwG 47 Satz 2;
`02019L0882-20190607` hat keine deutsche Sprachfassung auf CELLAR).

Modelliert:
* **Art. 7 Abs. 1–9 & Anhang IV (Herstellerpflichten & Interne Fertigungskontrolle / Modul A):**
  Konforme Gestaltung und Herstellung (Abs. 1), technische Dokumentation nach Anhang IV Nr. 2 und
  interne Fertigungskontrolle (Modul A, Anhang IV Nr. 1, 3–4), EU-Konformitätserklärung und
  CE-Kennzeichnung (Abs. 2), tagesgenaue **5-Jahres-Aufbewahrungspflicht** ab Inverkehrbringen
  (Abs. 3), Serienfertigungsverfahren (Abs. 4), Produktidentifikation (Abs. 5) und
  Herstellerkontaktanschrift mit zentraler Kontaktstelle (Abs. 6), Gebrauchsanleitung und
  Sicherheitsinformationen in mitgliedstaatlicher Sprache (Abs. 7), Korrekturmaßnahmen,
  Behördenunterrichtung und **Register nichtkonformer Produkte und Beschwerden** (Abs. 8) sowie
  Auskunfts- und Kooperationspflicht (Abs. 9).
* **Art. 8 Abs. 1–2 & Anhang IV Nr. 5 (Bevollmächtigter):** Schriftliche Benennung; zwingendes
  **Delegationsverbot** für Art. 7 Abs. 1 (konforme Gestaltung und Herstellung) und die Erstellung
  der technischen Dokumentation (Art. 8 Abs. 1 Satz 2); drei zwingende Mindestbefugnisse im
  Auftrag (5-Jahres-Aufbewahrung, Behördenaushändigung, Kooperation nach Art. 8 Abs. 2 Buchst. a–c);
  Delegierbarkeit von CE-Kennzeichnung und EU-Konformitätserklärung nach Anhang IV Nr. 5.
* **Art. 9 Abs. 1–9 (Importeure):** Nur konforme Produkte in Verkehr bringen (Abs. 1), Vorabprüfung
  (Anhang-IV-Verfahren, technische Dokumentation, CE, Begleitunterlagen, Art. 7 Abs. 5–6; Abs. 2),
  Inverkehrbringensverbot und Meldepflicht bei Nichtkonformitätsannahme (Abs. 3), eigene
  Kontaktangaben (Abs. 4), Sprache der Gebrauchsanleitung (Abs. 5), schadlose Lagerung und
  Beförderung (Abs. 6), **5-Jahres-Aufbewahrung** der Kopie der EU-Konformitätserklärung und
  Vorlagefähigkeit der technischen Dokumentation (Abs. 7) sowie Korrekturmaßnahmen,
  Behördenmeldung und **Registerpflicht** (Abs. 8).
* **Art. 10 Abs. 1–6 (Händler):** Sorgfaltspflicht (Abs. 1), Vorabprüfung (CE, Begleitunterlagen,
  Sprache, Art. 7 Abs. 5–6, Art. 9 Abs. 4 — ohne eigene Prüf- oder Aufbewahrungspflicht für die
  technische Dokumentation; Abs. 2), Bereitstellungsverbot und Meldepflicht bei
  Nichtkonformitätsannahme (Abs. 3), Lagerung und Beförderung (Abs. 4) sowie Korrekturmaßnahmen
  und Behördenmeldung (Abs. 5 — **keine** Registerpflicht wie bei Hersteller und Importeur).
* **Art. 11 (Herstellerfiktion):** Importeur oder Händler gilt als Hersteller mit vollen
  Art.-7-Pflichten bei Inverkehrbringen unter eigenem Namen oder eigener Marke **oder** bei
  Änderung eines bereits in Verkehr gebrachten Produkts, die die EAA-Konformität beeinträchtigen
  kann.
* **Art. 12 Abs. 1–3 (Lieferketten-Identifizierung):** Auskunftspflicht der Produkt-Wirtschaftsakteure
  über Bezug und Abgabe während **5 Jahren** ab Bezug bzw. Lieferung (oder eines per delegiertem
  Rechtsakt nach Abs. 3 verlängerten Zeitraums `> 5` Jahre).
* **Art. 13 Abs. 1–5 & Anhang V (Dienstleistungserbringer):** Gestaltung und Erbringung nach
  Anhang I (Abs. 1), Anhang-V-Informationen in AGB oder ähnlichem Dokument in schriftlicher und
  mündlicher Form sowie barrierefrei, Aufbewahrung für die **gesamte Angebotsdauer** (Abs. 2),
  Verfahren für fortlaufende Konformität (Abs. 3), Korrekturmaßnahmen und unverzügliche
  Behördenmeldung (Abs. 4) sowie Auskunft und Kooperation (Abs. 5) — jeweils unter expliziter
  Trennung zwischen **Befreiung nach Art. 4 Abs. 5** (`.befreitNachArt4Abs5`) und materieller
  Konformität nach Art. 13 (`.konformNachArt13` / `.nichtKonformNachArt13` / `.offen`).
* **Art. 15 Abs. 1–4 (Konformitätsvermutung):** Veröffentlichte harmonisierte Normen (Abs. 1)
  sowie Durchführungsrechtsakte mit technischen Spezifikationen bei kumulativer Erfüllung von
  Abs. 3 Buchst. a und b Ziff. i oder ii (Abs. 3–4), jeweils im Umfang der Abdeckung (Teil- vs.
  Vollabdeckung).
* **Art. 16–18 (EU-Konformitätserklärung & CE-Kennzeichnung):** Ausweisung in Anspruch genommener
  Art.-14-Ausnahmen (Art. 16 Abs. 1 Satz 2), Grundsatz der einzigen EU-Konformitätserklärung bei
  mehreren Unionsrechtsakten (Art. 16 Abs. 3), Übersetzungspflicht (Art. 16 Abs. 2 Satz 4),
  Anbringung der CE-Kennzeichnung vor dem Inverkehrbringen (Art. 18 Abs. 2) auf Produkt oder
  Datenplakette bzw. zulässigerweise nur ausnahmsweise auf Verpackung und Begleitunterlagen
  (Art. 18 Abs. 1).

Nicht modelliert:
* Verfahrens- und Befristungsvoraussetzungen für delegierte Rechtsakte der Kommission nach
  **Art. 12 Abs. 3** i. V. m. **Art. 26 Abs. 2** (Befugnisübertragung für einen Zeitraum von fünf
  Jahren ab 27. Juni 2019 mit stillschweigender Verlängerung sowie materielle Prüfung, ob der
  geänderte Zeitraum von mehr als fünf Jahren im Verhältnis zur wirtschaftlichen Nutzungsdauer des
  betreffenden Produkts steht; ebenso Art. 14 Abs. 7 für delegierte Rechtsakte zur Präzisierung der
  Anhang-VI-Kriterien bei unverhältnismäßiger Belastung). In `lieferkettenAuskunftspflichtAktivArt12`
  wird ein bereits wirksam erlassener verlängerter Zeitraum (`> 5` Jahre) als externer Parameter
  `Option Nat` übergeben.
* Einzelheiten des Normungsauftragsverfahrens nach VO (EU) Nr. 1025/2012 (Art. 15 Abs. 2) und des
  Prüfverfahrens nach Art. 27 Abs. 2 i. V. m. VO (EU) Nr. 182/2011.
* Graphische Proportionen der CE-Kennzeichnung nach Anhang II VO (EG) Nr. 765/2008 und nationale
  Sprachenfestlegungen der einzelnen Mitgliedstaaten (Art. 7 Abs. 7, Art. 9 Abs. 5, Art. 16 Abs. 2).
* Tatsächliche Wertungen („angemessen berücksichtigt“, „gebührende Sorgfalt“, „leicht verständliche
  Sprache“, „Konformität beeinträchtigen kann“): sie werden als `Option Bool` übergeben und liefern
  bei `none` ehrlich `Ergebnis.offen`.
-/

namespace EuLawLean.EAA

open EuLawLean

/-! ## Wörtliche Zitate (`32019L0882`) -/

def art7_1_4 : Zitat := zitat "32019L0882" "Art. 7 Abs. 1–4"
  "(1) Die Hersteller gewährleisten, dass die Produkte, die sie in Verkehr bringen, gemäß etwaig \
  geltender und in dieser Richtlinie enthaltenen Barrierefreiheitsanforderungen gestaltet und \
  hergestellt worden sind. (2) Die Hersteller erstellen die technische Dokumentation im Einklang \
  mit Anhang IV und führen das in diesem Anhang beschriebene Konformitätsbewertungsverfahren durch \
  oder lassen es durchführen. Wurde die Konformität eines Produkts mit den geltenden \
  Barrierefreiheitsanforderungen im Rahmen dieses Verfahrens nachgewiesen, stellen die Hersteller \
  eine EU-Konformitätserklärung aus und bringen die CE-Kennzeichnung an. (3) Die Hersteller \
  bewahren die technische Dokumentation und die EU-Konformitätserklärung nach dem Inverkehrbringen \
  des Produkts fünf Jahre lang auf. (4) Die Hersteller gewährleisten durch entsprechende \
  Verfahren, dass bei Serienfertigung stets Konformität mit dieser Richtlinie sichergestellt ist."

def art7_5_8 : Zitat := zitat "32019L0882" "Art. 7 Abs. 5–8"
  "(5) Die Hersteller gewährleisten, dass ihre Produkte eine Typen-, Chargen- oder Seriennummer \
  oder ein anderes Kennzeichen zu ihrer Identifikation tragen, oder, falls dies aufgrund der Größe \
  oder Art des Produkts nicht möglich ist, dass die erforderlichen Informationen auf der Verpackung \
  oder in einer dem Produkt beigefügten Unterlage angegeben werden. (6) Die Hersteller geben ihren \
  Namen, ihren eingetragenen Handelsnamen oder ihre eingetragene Handelsmarke und ihre \
  Kontaktanschrift entweder auf dem Produkt selbst oder, wenn dies nicht möglich ist, auf der \
  Verpackung oder in einer dem Produkt beigefügten Unterlage an. In der Anschrift muss eine \
  zentrale Stelle angegeben sein, an der der Hersteller kontaktiert werden kann."

def art7_8_register : Zitat := zitat "32019L0882" "Art. 7 Abs. 8"
  "(8) Hersteller, die der Auffassung sind oder Grund zur Annahme haben, dass ein von ihnen in \
  Verkehr gebrachtes Produkt nicht dieser Richtlinie entspricht, ergreifen unverzüglich die \
  erforderlichen Korrekturmaßnahmen, um die Konformität dieses Produkts herzustellen oder es \
  gegebenenfalls zurückzunehmen. Außerdem unterrichten die Hersteller, wenn das Produkt den \
  Barrierefreiheitsanforderungen dieser Richtlinie nicht genügt, darüber unverzüglich die \
  zuständigen nationalen Behörden der Mitgliedstaaten, in denen sie das Produkt auf dem Markt \
  bereitgestellt haben; dabei machen sie ausführliche Angaben, insbesondere über die \
  Nichtkonformität und die ergriffenen Korrekturmaßnahmen. In solchen Fällen führen die Hersteller \
  ein Register der Produkte, die die geltenden Barrierefreiheitsanforderungen nicht erfüllen, und \
  der diesbezüglichen Beschwerden."

def art8_1_2 : Zitat := zitat "32019L0882" "Art. 8 Abs. 1–2"
  "(1) Ein Hersteller kann schriftlich einen Bevollmächtigten benennen. Die Pflichten gemäß \
  Artikel 7 Absatz 1 und die Erstellung der technischen Dokumentation sind nicht Teil des Auftrags \
  eines Bevollmächtigten. (2) Ein Bevollmächtigter nimmt die Aufgaben wahr, die im Auftrag des \
  Herstellers festgelegt sind. Der Auftrag muss dem Bevollmächtigten gestatten, mindestens folgende \
  Aufgaben wahrzunehmen: a) Aufbewahrung der EU-Konformitätserklärung und der technischen \
  Dokumentation für die Marktüberwachungsbehörden während eines Zeitraums von fünf Jahren; b) auf \
  begründetes Verlangen einer zuständigen nationalen Behörde: Aushändigung aller erforderlichen \
  Informationen und Unterlagen zum Nachweis der Konformität eines Produkts an diese Behörde; c) \
  auf Verlangen der zuständigen nationalen Behörden: Kooperation bei allen Maßnahmen zur \
  Beseitigung der Nichteinhaltung der geltenden Barrierefreiheitsanforderungen bei Produkten, \
  welche zu ihrem Aufgabenbereich gehören."

def art9_1_3 : Zitat := zitat "32019L0882" "Art. 9 Abs. 1–3"
  "(1) Die Importeure bringen nur konforme Produkte in Verkehr. (2) Die Importeure gewährleisten vor \
  dem Inverkehrbringen eines Produkts, dass der Hersteller das Konformitätsbewertungsverfahren \
  gemäß Anhang IV durchgeführt hat. Sie gewährleisten, dass der Hersteller die nach dem genannten \
  Anhang vorgeschriebene technische Dokumentation erstellt hat, dass das Produkt mit der \
  CE-Kennzeichnung versehen ist, dass dem Produkt die erforderlichen Unterlagen beigefügt sind und \
  dass der Hersteller die Anforderungen von Artikel 7 Absätze 5 und 6 erfüllt hat. (3) Ist ein \
  Importeur der Auffassung oder hat er Grund zur Annahme, dass ein Produkt die geltenden \
  Barrierefreiheitsanforderungen dieser Richtlinie nicht erfüllt, so darf der Importeur dieses \
  Produkt erst in Verkehr bringen, wenn die Konformität des Produkts hergestellt worden ist. Wenn \
  das Produkt den geltenden Barrierefreiheitsanforderungen nicht genügt, unterrichten die \
  Importeure außerdem den Hersteller und die Marktüberwachungsbehörden."

def art9_7_8 : Zitat := zitat "32019L0882" "Art. 9 Abs. 7–8"
  "(7) Die Importeure bewahren fünf Jahre lang eine Kopie der EU-Konformitätserklärung für die \
  Marktüberwachungsbehörden auf und sorgen dafür, dass sie ihnen die technische Dokumentation auf \
  Verlangen vorlegen können. (8) Importeure, die der Auffassung sind oder Grund zur Annahme haben, \
  dass ein von ihnen in Verkehr gebrachtes Produkt nicht dieser Richtlinie entspricht, ergreifen \
  unverzüglich die erforderlichen Korrekturmaßnahmen, um die Konformität dieses Produkts \
  herzustellen oder es gegebenenfalls zurückzunehmen. Außerdem unterrichten die Importeure, wenn \
  das Produkt den geltenden Barrierefreiheitsanforderungen nicht genügt, darüber unverzüglich die \
  zuständigen nationalen Behörden der Mitgliedstaaten, in denen sie das Produkt auf dem Markt \
  bereitgestellt haben; dabei machen sie ausführliche Angaben, insbesondere über die \
  Nichtkonformität und die ergriffenen Korrekturmaßnahmen. In solchen Fällen führen die Importeure \
  ein Register der Produkte, die die geltenden Barrierefreiheitsanforderungen nicht erfüllen, und \
  der diesbezüglichen Beschwerden."

def art10_1_5 : Zitat := zitat "32019L0882" "Art. 10 Abs. 1–5"
  "(1) Wenn die Händler ein Produkt auf dem Markt bereitstellen, berücksichtigen sie die \
  Anforderungen dieser Richtlinie mit gebührender Sorgfalt. (2) Bevor sie ein Produkt auf dem \
  Markt bereitstellen, prüfen die Händler, dass das Produkt mit der CE-Kennzeichnung versehen ist, \
  dass ihm die vorgeschriebenen Unterlagen sowie eine Gebrauchsanleitung und \
  Sicherheitsinformationen in einer Sprache beigefügt sind, die von den Verbrauchern und anderen \
  Endnutzern in dem Mitgliedstaat, in dem das Produkt auf dem Markt bereitgestellt werden soll, \
  leicht verstanden werden kann, und dass der Hersteller und der Importeur die Anforderungen von \
  Artikel 7 Absätze 5 und 6 sowie Artikel 9 Absatz 4 erfüllt haben. (3) Ist ein Händler der \
  Auffassung oder hat er Grund zur Annahme, dass ein Produkt nicht den geltenden \
  Barrierefreiheitsanforderungen dieser Richtlinie entspricht, so darf der Händler dieses Produkt \
  erst auf dem Markt bereitstellen, wenn die Konformität des Produkts hergestellt worden ist. Wenn \
  das Produkt den geltenden Barrierefreiheitsanforderungen nicht genügt, unterrichtet der Händler \
  außerdem den Hersteller oder den Importeur und die Marktüberwachungsbehörden."

def art10_5 : Zitat := zitat "32019L0882" "Art. 10 Abs. 5"
  "(5) Händler, die der Auffassung sind oder Grund zur Annahme haben, dass ein von ihnen auf dem \
  Markt bereitgestelltes Produkt nicht dieser Richtlinie entspricht, stellen sicher, dass die \
  erforderlichen Korrekturmaßnahmen ergriffen werden, um die Konformität dieses Produkts \
  herzustellen oder es gegebenenfalls zurückzunehmen. Wenn das Produkt den geltenden \
  Barrierefreiheitsanforderungen nicht genügt, unterrichten die Händler außerdem unverzüglich die \
  zuständigen nationalen Behörden der Mitgliedstaaten, in denen sie das Produkt auf dem Markt \
  bereitgestellt haben; dabei machen sie ausführliche Angaben, insbesondere über die \
  Nichtkonformität und die ergriffenen Korrekturmaßnahmen."

def art11 : Zitat := zitat "32019L0882" "Art. 11"
  "Ein Importeur oder Händler gilt als Hersteller für die Zwecke dieser Richtlinie und hat die \
  Pflichten eines Herstellers nach Artikel 7, wenn er ein Produkt unter seinem eigenen Namen oder \
  seiner eigenen Marke in Verkehr bringt oder ein bereits in Verkehr gebrachtes Produkt so ändert, \
  dass dessen Konformität mit den Anforderungen dieser Richtlinie beeinträchtigt werden kann."

def art12_1_3 : Zitat := zitat "32019L0882" "Art. 12 Abs. 1–3"
  "(1) Die in den Artikeln 7 bis 10 genannten Wirtschaftsakteure nennen den \
  Marktüberwachungsbehörden auf Verlangen a) jegliche andere Wirtschaftsakteure, von denen sie ein \
  Produkt bezogen haben; b) jegliche andere Wirtschaftsakteure, an die sie ein Produkt abgegeben \
  haben. (2) Die in den Artikeln 7 bis 10 genannten Wirtschaftsakteure müssen die in Absatz 1 \
  dieses Artikels genannten Informationen während eines Zeitraums von fünf Jahren nach dem Bezug \
  des Produkts bzw. nach der Lieferung des Produkts vorlegen können. (3) Der Kommission wird die \
  Befugnis übertragen, gemäß Artikel 26 delegierte Rechtsakte zu erlassen, um diese Richtlinie zur \
  Änderung des in Absatz 2 dieses Artikels genannten Zeitraums für bestimmte Produkte zu ändern. \
  Dieser geänderte Zeitraum sollte mehr als fünf Jahre betragen und im Verhältnis zur \
  wirtschaftlichen Nutzungsdauer des betreffenden Produkts stehen."

def art13_1_5 : Zitat := zitat "32019L0882" "Art. 13 Abs. 1–5"
  "(1) Die Dienstleistungserbringer gewährleisten, dass ihre Dienstleistungen im Einklang mit den \
  Barrierefreiheitsanforderungen dieser Richtlinie gestaltet und erbracht werden. (2) Die \
  Dienstleistungserbringer erstellen die notwendigen Informationen im Einklang mit Anhang V und \
  erläutern darin, inwiefern die Dienstleistungen die geltenden Barrierefreiheitsanforderungen \
  erfüllen. Diese Informationen werden der Allgemeinheit in schriftlicher und mündlicher Form \
  bereitgestellt, auch in einer für Menschen mit Behinderungen barrierefreien Form. Die \
  Dienstleistungserbringer bewahren die Informationen so lange auf, wie die Dienstleistung \
  angeboten wird. (3) Unbeschadet des Artikels 32 gewährleisten die Dienstleistungserbringer durch \
  entsprechende Verfahren, dass die geltenden Barrierefreiheitsanforderungen bei der Erbringung \
  der Dienstleistung stets erfüllt werden."

def art13_4_5 : Zitat := zitat "32019L0882" "Art. 13 Abs. 4–5"
  "(4) Bei Nichtkonformität ergreifen die Dienstleistungserbringer die erforderlichen \
  Korrekturmaßnahmen, um die Konformität der Dienstleistung mit den geltenden \
  Barrierefreiheitsanforderungen herzustellen. Wenn die Dienstleistung den geltenden \
  Barrierefreiheitsanforderungen nicht genügt, unterrichten die Dienstleistungserbringer außerdem \
  unverzüglich die zuständigen nationalen Behörden der Mitgliedstaaten, in denen die \
  Dienstleistung erbracht wird, darüber; dabei machen sie ausführliche Angaben, insbesondere über \
  die Nichtkonformität und die ergriffenen Korrekturmaßnahmen. (5) Die Dienstleistungserbringer \
  händigen der zuständigen Behörde auf deren begründetes Verlangen alle Informationen aus, die für \
  den Nachweis der Konformität der Dienstleistung mit den geltenden Barrierefreiheitsanforderungen \
  erforderlich sind."

def art15_1_4 : Zitat := zitat "32019L0882" "Art. 15 Abs. 1–4"
  "(1) Bei Produkten und Dienstleistungen, die den harmonisierten Normen oder Teilen davon, deren \
  Fundstellen im Amtsblatt der Europäischen Union veröffentlicht wurden, entsprechen, wird insofern \
  eine Konformität mit den Barrierefreiheitsanforderungen dieser Richtlinie vermutet, als sich \
  diese Normen oder Teile davon auf diese Anforderungen erstrecken."

def art15_3_4 : Zitat := zitat "32019L0882" "Art. 15 Abs. 3–4"
  "(3) Die Kommission kann Durchführungsrechtsakte zur Festlegung technischer Spezifikationen \
  erlassen, die den Barrierefreiheitsanforderungen dieser Richtlinie entsprechen, wenn die \
  folgenden Bedingungen erfüllt sind: a) Im Amtsblatt der Europäischen Union ist keine Fundstelle \
  von harmonisierten Normen im Einklang mit der Verordnung (EU) Nr. 1025/2012 veröffentlicht \
  worden, und b) entweder: i) die Kommission hat eine oder mehrere europäische \
  Normungsorganisationen mit der Erarbeitung harmonisierter Normen beauftragt, und beim \
  Normungsverfahren treten übermäßige Verzögerungen auf, oder der Auftrag wurde von keiner der \
  europäischen Normungsorganisationen angenommen, oder: ii) die Kommission kann nachweisen, dass \
  eine technische Spezifikation den Anforderungen gemäß Anhang II der Verordnung (EU) Nr. \
  1025/2012 mit Ausnahme der Anforderung, dass die technischen Spezifikationen von einer \
  gemeinnützigen Organisation erarbeitet worden sein sollten, entspricht. Diese \
  Durchführungsrechtsakte werden gemäß dem in Artikel 27 Absatz 2 genannten Prüfverfahren erlassen. \
  (4) Produkte und Dienstleistungen, die den technischen Spezifikationen oder Teilen davon \
  entsprechen, gelten als konform mit den Barrierefreiheitsanforderungen dieser Richtlinie, sofern \
  diese Anforderungen durch diese technischen Spezifikationen oder Teile davon abgedeckt werden."

def art16_1_4 : Zitat := zitat "32019L0882" "Art. 16 Abs. 1–4"
  "(1) Aus der EU-Konformitätserklärung geht hervor, dass die geltenden \
  Barrierefreiheitsanforderungen nachweislich erfüllt sind. Wurde ausnahmsweise von Artikel 14 \
  Gebrauch gemacht, so geht aus der EU-Konformitätserklärung hervor, welche \
  Barrierefreiheitsanforderungen von dieser Ausnahmeregelung betroffen sind. (2) Die \
  EU-Konformitätserklärung entspricht in ihrem Aufbau dem Muster in Anhang III des Beschlusses \
  Nr. 768/2008/EG. Sie enthält die in Anhang IV dieser Richtlinie angegebenen Elemente und wird \
  auf dem neuesten Stand gehalten. Die Anforderungen an die technische Dokumentation dürfen \
  Kleinstunternehmen sowie KMU keinen übermäßigen Aufwand auferlegen. Sie wird in die Sprache bzw. \
  in die Sprachen übersetzt, die der Mitgliedstaat vorschreibt, in dem das Produkt in Verkehr \
  gebracht oder bereitgestellt wird. (3) Unterliegt ein Produkt mehreren Rechtsakten der Union, in \
  denen jeweils eine EU-Konformitätserklärung vorgeschrieben ist, so wird eine einzige \
  EU-Konformitätserklärung für sämtliche Rechtsakte der Union ausgestellt. In dieser Erklärung \
  werden die betreffenden Rechtsakten samt Fundstelle angegeben. (4) Mit der Ausstellung der \
  EU-Konformitätserklärung übernimmt der Hersteller die Verantwortung dafür, dass das Produkt die \
  Anforderungen dieser Richtlinie erfüllt."

def art17_18 : Zitat := zitat "32019L0882" "Art. 17"
  "Für die CE-Kennzeichnung gelten die allgemeinen Grundsätze nach Artikel 30 der Verordnung (EG) \
  Nr. 765/2008."

def art18_1_3 : Zitat := zitat "32019L0882" "Art. 18 Abs. 1–3"
  "(1) Die CE-Kennzeichnung wird gut sichtbar, leserlich und dauerhaft auf dem Produkt oder seiner \
  Datenplakette angebracht. Falls die Art des Produkts dies nicht zulässt oder nicht rechtfertigt, \
  wird sie auf der Verpackung und den Begleitunterlagen angebracht. (2) Die CE-Kennzeichnung wird \
  vor dem Inverkehrbringen des Produkts angebracht. (3) Die Mitgliedstaaten stützen sich auf \
  bestehende Mechanismen, um eine ordnungsgemäße Durchführung der Regelung für die CE-Kennzeichnung \
  sicherzustellen, und leiten im Fall einer missbräuchlichen Verwendung dieser Kennzeichnung \
  angemessene Maßnahmen ein."

def anhangIV_nr1_5 : Zitat := zitat "32019L0882" "Anhang IV Nr. 1 und 5"
  "Bei der internen Fertigungskontrolle handelt es sich um das Konformitätsbewertungsverfahren, \
  mit dem der Hersteller die in den Nummern 2, 3 und 4 dieses Anhangs genannten Verpflichtungen \
  erfüllt sowie gewährleistet und auf eigene Verantwortung erklärt, dass die betreffenden Produkte \
  den einschlägigen Anforderungen dieser Richtlinie genügen."

def anhangIV_nr5 : Zitat := zitat "32019L0882" "Anhang IV Nr. 5"
  "Die in Nummer 4 genannten Verpflichtungen des Herstellers können von seinem Bevollmächtigten in \
  seinem Auftrag und unter seiner Verantwortung erfüllt werden, falls sie im Auftrag festgelegt \
  sind."

def anhangV_nr1 : Zitat := zitat "32019L0882" "Anhang V Nr. 1"
  "Der Dienstleistungserbringer gibt in den allgemeinen Geschäftsbedingungen oder einem ähnlichen \
  Dokument an, wie die Dienstleistung die Barrierefreiheitsanforderungen gemäß Artikel 4 erfüllt."

def erwg79_modulA : Zitat := zitat "32019L0882" "ErwG 79"
  "Für die Konformitätsbewertung von Produkten sollte diese Richtlinie das in Anhang II des \
  Beschlusses Nr. 768/2008/EG beschriebene Verfahren „Interne Fertigungskontrolle (Modul A)“ \
  nutzen"

/-! ## 1. Produkt-Wirtschaftsakteure, Bevollmächtigter und Herstellerfiktion (Art. 7–11) -/

/-- Rollen der Produkt-Wirtschaftsakteure in der Lieferkette (Art. 3 Nr. 17–20, Art. 7–10). -/
inductive ProduktAkteursRolle where
  | hersteller
  | bevollmaechtigter
  | importeur
  | haendler
deriving DecidableEq, Repr

/-- Art. 7 Abs. 8 Satz 3, Art. 9 Abs. 8 Satz 3 vs. Art. 10 Abs. 5:
    Besteht für die jeweilige Produkt-Akteursrolle bei Nichtkonformität eine ausdrückliche Pflicht
    zur Führung eines **Registers der nicht konformen Produkte und der diesbezüglichen
    Beschwerden**?
    * Hersteller (Art. 7 Abs. 8 Satz 3) und Importeur (Art. 9 Abs. 8 Satz 3): `true`.
    * Händler (Art. 10 Abs. 5): `false` (keine Registerpflicht im Richtlinientext!).
    * Bevollmächtigter (Art. 8): `false` (nicht Teil der gesetzlichen Mindestpflichten). -/
def registerpflichtNichtkonformeProdukte : ProduktAkteursRolle → Bool
  | .hersteller | .importeur => true
  | .haendler | .bevollmaechtigter => false

/-- Art. 7 Abs. 3 & Art. 9 Abs. 7: Besteht am `pruefdatum` noch die 5-Jahres-Aufbewahrungspflicht
    für technische Dokumentation und EU-Konformitätserklärung (Hersteller, Art. 7 Abs. 3) bzw.
    Kopie der EU-Konformitätserklärung und Vorlagefähigkeit der technischen Dokumentation
    (Importeur, Art. 9 Abs. 7) ab dem Inverkehrbringen? -/
def aufbewahrungspflichtProduktDokuAktiv (inverkehrbringen pruefdatum : DatumZahl) : Bool :=
  pruefdatum ≥ inverkehrbringen &&
  pruefdatum ≤ inverkehrbringen + intervallFuenfJahre

/-- Aufgabenkatalog für den schriftlichen Auftrag an einen Bevollmächtigten (Art. 8, Anhang IV Nr. 5). -/
inductive BevollmaechtigterAufgabe where
  /-- Art. 7 Abs. 1: konforme Gestaltung und Herstellung (zwingend **nicht** delegierbar!). -/
  | gestaltungUndHerstellungArt7Abs1
  /-- Art. 7 Abs. 2 / Anhang IV Nr. 2: Erstellung der technischen Dokumentation (zwingend **nicht**
      delegierbar!). -/
  | erstellungTechnischeDokumentation
  /-- Art. 8 Abs. 2 Buchst. a: 5-Jahres-Aufbewahrung von EU-Konformitätserklärung und technischer
      Dokumentation (zwingende Mindestaufgabe). -/
  | aufbewahrung5JahreArt8Abs2a
  /-- Art. 8 Abs. 2 Buchst. b: Aushändigung von Konformitätsunterlagen an zuständige Behörden auf
      begründetes Verlangen (zwingende Mindestaufgabe). -/
  | aushaendigungAnBehoerdenArt8Abs2b
  /-- Art. 8 Abs. 2 Buchst. c: Kooperation mit zuständigen Behörden zur Beseitigung von
      Nichtkonformität (zwingende Mindestaufgabe). -/
  | kooperationMitBehoerdenArt8Abs2c
  /-- Anhang IV Nr. 5 i. V. m. Nr. 4: Anbringung der CE-Kennzeichnung und Ausstellung der
      EU-Konformitätserklärung (zulässig delegierbar, wenn im Auftrag festgelegt). -/
  | ceUndKonformitaetserklaerungAnhangIVNr5
deriving DecidableEq, Repr

/-- Art. 8 Abs. 1 Satz 2 & Anhang IV Nr. 5: Darf diese Aufgabe einem Bevollmächtigten übertragen
    werden? -/
def aufgabeDelegierbarAnBevollmaechtigtenArt8 : BevollmaechtigterAufgabe → Bool
  | .gestaltungUndHerstellungArt7Abs1 => false
  | .erstellungTechnischeDokumentation => false
  | .aufbewahrung5JahreArt8Abs2a => true
  | .aushaendigungAnBehoerdenArt8Abs2b => true
  | .kooperationMitBehoerdenArt8Abs2c => true
  | .ceUndKonformitaetserklaerungAnhangIVNr5 => true

/-- Sachverhalt zur Prüfung der Ordnungsmäßigkeit eines Bevollmächtigten-Auftrags nach Art. 8. -/
structure BevollmaechtigterAuftragLageArt8 where
  schriftlichBenannt : Bool
  inUnionAnsaessig : Bool
  umfasstAufbewahrung5Jahre : Bool
  umfasstAushaendigungAnBehoerden : Bool
  umfasstKooperationMitBehoerden : Bool
  versuchtDelegationArt7Abs1OderTechDoku : Bool
deriving DecidableEq, Repr

/-- Art. 8 Abs. 1–2 i. V. m. Art. 3 Nr. 18: Ist der Auftrag an den Bevollmächtigten unionsrechtlich
    ordnungsgemäß? Verlangt Ansässigkeit in der Union, schriftliche Benennung, sämtliche drei
    Mindestbefugnisse des Art. 8 Abs. 2 Buchst. a–c und die Einhaltung des Delegationsverbots des
    Art. 8 Abs. 1 Satz 2. -/
def auftragBevollmaechtigterOrdnungsgemaessArt8 (a : BevollmaechtigterAuftragLageArt8) : Bool :=
  a.schriftlichBenannt &&
  a.inUnionAnsaessig &&
  a.umfasstAufbewahrung5Jahre &&
  a.umfasstAushaendigungAnBehoerden &&
  a.umfasstKooperationMitBehoerden &&
  !a.versuchtDelegationArt7Abs1OderTechDoku

/-- Art. 7 Abs. 1–7 & Anhang IV: Sachverhalt der zentralen Herstellerpflichten vor dem
    Inverkehrbringen eines Produkts. -/
structure HerstellerKonformitaetsLageArt7 where
  gemaessAnhangIGestaltet : Option Bool
  technischeDokuAnhangIVErstellt : Bool
  interneFertigungskontrolleDurchgefuehrt : Bool
  euKonformitaetserklaerungAusgestellt : Bool
  ceKennzeichnungAngebracht : Bool
  serienfertigungsVerfahrenVorhanden : Option Bool
  identifikationskennzeichenVorhanden : Bool
  herstellerNameUndZentraleKontaktstelleAngegeben : Bool
  gebrauchsanleitungInMitgliedstaatSprache : Option Bool
deriving DecidableEq, Repr

/-- Art. 7 Abs. 1–7: Erfüllt der Hersteller seine primären Inverkehrbringenspflichten? -/
def herstellerPflichtenErfuelltArt7 (h : HerstellerKonformitaetsLageArt7) : Ergebnis :=
  if !h.technischeDokuAnhangIVErstellt || !h.interneFertigungskontrolleDurchgefuehrt ||
     !h.euKonformitaetserklaerungAusgestellt || !h.ceKennzeichnungAngebracht ||
     !h.identifikationskennzeichenVorhanden ||
     !h.herstellerNameUndZentraleKontaktstelleAngegeben then
    .nein
  else
    ergebnisUnd (vonOption h.gemaessAnhangIGestaltet) <|
    ergebnisUnd (vonOption h.serienfertigungsVerfahrenVorhanden)
      (vonOption h.gebrauchsanleitungInMitgliedstaatSprache)

/-- Art. 9 Abs. 1–5: Sachverhalt der Importeur-Vorabprüfung vor Inverkehrbringen. -/
structure ImporteurVorabpruefungArt9 where
  herstellerAnhangIVDurchgefuehrt : Bool
  herstellerTechDokuErstellt : Bool
  ceKennzeichnungVorhanden : Bool
  erforderlicheUnterlagenBeigefuegt : Bool
  herstellerArt7Abs5Und6Erfuellt : Bool
  importeurNameUndAnschriftAngegeben : Bool
  gebrauchsanleitungInMitgliedstaatSprache : Option Bool
  grundZurAnnahmeNichtkonformitaet : Bool
deriving DecidableEq, Repr

/-- Art. 9 Abs. 1–5: Darf der Importeur das Produkt in Verkehr bringen?
    Bei Grund zur Annahme der Nichtkonformität (Art. 9 Abs. 3) zwingend `.nein` (Verbot bis zur
    Herstellung der Konformität; zugleich Meldepflicht an Hersteller und Marktüberwachungsbehörden). -/
def importeurDarfInVerkehrBringenArt9 (i : ImporteurVorabpruefungArt9) : Ergebnis :=
  if i.grundZurAnnahmeNichtkonformitaet || !i.herstellerAnhangIVDurchgefuehrt ||
     !i.herstellerTechDokuErstellt || !i.ceKennzeichnungVorhanden ||
     !i.erforderlicheUnterlagenBeigefuegt || !i.herstellerArt7Abs5Und6Erfuellt ||
     !i.importeurNameUndAnschriftAngegeben then
    .nein
  else
    vonOption i.gebrauchsanleitungInMitgliedstaatSprache

/-- Art. 10 Abs. 2–3: Sachverhalt der Händler-Vorabprüfung vor Bereitstellung auf dem Markt.
    Beachte: Anders als der Importeur (Art. 9 Abs. 2) prüft der Händler **nicht**, ob der
    Hersteller die technische Dokumentation erstellt oder Modul A durchgeführt hat. -/
structure HaendlerVorabpruefungArt10 where
  ceKennzeichnungVorhanden : Bool
  vorgeschriebeneUnterlagenUndSpracheOk : Option Bool
  herstellerArt7Abs5Und6Erfuellt : Bool
  importeurArt9Abs4Erfuellt : Bool
  grundZurAnnahmeNichtkonformitaet : Bool
deriving DecidableEq, Repr

/-- Art. 10 Abs. 2–3: Darf der Händler das Produkt auf dem Markt bereitstellen? -/
def haendlerDarfBereitstellenArt10 (h : HaendlerVorabpruefungArt10) : Ergebnis :=
  if h.grundZurAnnahmeNichtkonformitaet || !h.ceKennzeichnungVorhanden ||
     !h.herstellerArt7Abs5Und6Erfuellt || !h.importeurArt9Abs4Erfuellt then
    .nein
  else
    vonOption h.vorgeschriebeneUnterlagenUndSpracheOk

/-- Art. 11: Sachverhalt zur Herstellerfiktion für Importeure und Händler. -/
structure HerstellerfiktionLageArt11 where
  /-- Rolle muss Importeur oder Händler sein. -/
  istImporteurOderHaendler : Bool
  /-- Alternative 1: Inverkehrbringen unter eigenem Namen oder eigener Marke. -/
  unterEigenemNamenOderMarke : Bool
  /-- Alternative 2: Änderung eines bereits in Verkehr gebrachten Produkts, die die Konformität
      mit den EAA-Anforderungen beeinträchtigen kann (`none` → `.offen`). -/
  aenderungKannKonformitaetBeeintraechtigen : Option Bool
deriving DecidableEq, Repr

/-- Art. 11: Gilt der Importeur oder Händler als Hersteller mit vollen Pflichten nach Art. 7? -/
def giltAlsHerstellerArt11 (l : HerstellerfiktionLageArt11) : Ergebnis :=
  if !l.istImporteurOderHaendler then
    .nein
  else if l.unterEigenemNamenOderMarke then
    .ja
  else
    vonOption l.aenderungKannKonformitaetBeeintraechtigen

/-! ## 2. Lieferketten-Auskunftspflicht (Art. 12) -/

/-- Art. 12 Abs. 1–3: Besteht am `pruefdatum` die Pflicht der Produkt-Wirtschaftsakteure (Art. 7–10),
    den Marktüberwachungsbehörden auf Verlangen Bezugs- und Abgabe-Wirtschaftsakteure zu nennen?
    * Regelfrist nach Abs. 2: **5 Jahre** (`50000` im `YYYYMMDD`-Format) ab Bezug bzw. Lieferung.
    * Delegierter Rechtsakt nach Abs. 3: setzt einen wirksam gemäß Art. 26 (5-Jahres-Übertragungszeitraum
      ab 27. 6. 2019 mit stillschweigender Verlängerung) erlassenen delegierten Rechtsakt voraus und
      darf den Zeitraum für bestimmte Produkte nur auf **mehr als fünf Jahre** verlängern
      (`delegierterZeitraumJahre > 5` → `jahre * 10000`; die materielle Verhältnismäßigkeit zur
      wirtschaftlichen Nutzungsdauer des Produkts wird nicht intern geprüft, Werte `≤ 5` verkürzen
      die gesetzliche Regelfrist des Abs. 2 nicht). -/
def lieferkettenAuskunftspflichtAktivArt12
    (bezugsOderLieferdatum pruefdatum : DatumZahl)
    (delegierterZeitraumJahre : Option Nat) : Bool :=
  let wirksameJahre : Nat :=
    match delegierterZeitraumJahre with
    | some j => if j > 5 then j else 5
    | none => 5
  pruefdatum ≥ bezugsOderLieferdatum &&
  pruefdatum ≤ bezugsOderLieferdatum + wirksameJahre * 10000

/-! ## 3. Pflichten der Dienstleistungserbringer (Art. 13 & Anhang V) -/

/-- Art. 13 Abs. 1–4 & Anhang V: Sachverhalt der Pflichten eines Dienstleistungserbringers. -/
structure DienstleistungserbringerLageArt13 where
  unternehmen : UnternehmensKennzahlen
  dienstleistungWirdNochAngeboten : Bool
  gemaessAnhangIGestaltetUndErbracht : Option Bool
  anhangVInfosInAgbOderAehnlichemDokument : Bool
  schriftlichUndMuendlichBereitgestellt : Bool
  barrierefreiesFormatBereitgestellt : Option Bool
  fortlaufendeKonformitaetsVerfahrenVorhanden : Option Bool
deriving DecidableEq, Repr

/-- Ergebnis der Prüfung eines Dienstleistungserbringers nach Art. 13 i. V. m. Art. 4 Abs. 5 und
    Anhang V.
    Trennt ausdrücklich zwischen der **Befreiung als Kleinstunternehmen nach Art. 4 Abs. 5** und der
    materiellen **Konformität nach Art. 13**, sodass befreite Kleinstunternehmen nicht irreführend
    als „konform nach Art. 13“ ausgewiesen werden. -/
inductive DienstleistungserbringerStatusArt13 where
  /-- Nach Art. 4 Abs. 5 vollständig von Art. 4 Abs. 3 und allen damit zusammenhängenden Pflichten
      (einschl. Art. 13 und Anhang V) befreites Kleinstunternehmen. -/
  | befreitNachArt4Abs5
  /-- Pflichtiger Dienstleistungserbringer erfüllt alle geprüften Anforderungen des Art. 13 und
      Anhangs V. -/
  | konformNachArt13
  /-- Pflichtiger Dienstleistungserbringer verletzt Art. 13 oder Anhang V. -/
  | nichtKonformNachArt13
  /-- Pflichtiger Dienstleistungserbringer, aber Tatsachen- oder Wertungsfragen ungeklärt (`none`). -/
  | offen
deriving DecidableEq, Repr

/-- Art. 13 i. V. m. Art. 4 Abs. 5: Unterliegt der Dienstleistungserbringer überhaupt den Pflichten
    des Art. 13? Kleinstunternehmen (nach gewählter `LesartKleinstunternehmenArt3Nr23`) sind nach
    Art. 4 Abs. 5 vollständig ausgenommen (`false`). -/
def art13Pflichtig (lesartKleinst : LesartKleinstunternehmenArt3Nr23)
    (u : UnternehmensKennzahlen) : Bool :=
  !istKleinstunternehmenArt3Nr23 lesartKleinst u

/-- Art. 13 Abs. 2 Satz 3: Besteht die Aufbewahrungspflicht für die Anhang-V-Informationen?
    Im Unterschied zur starren 5-Jahres-Frist bei Produkten (Art. 7 Abs. 3) gilt sie exakt
    „so lange …, wie die Dienstleistung angeboten wird“ (vorbehaltlich Art. 4 Abs. 5). -/
def aufbewahrungAnhangVInfosErforderlichArt13Abs2
    (lesartKleinst : LesartKleinstunternehmenArt3Nr23)
    (u : UnternehmensKennzahlen)
    (dienstleistungWirdAngeboten : Bool) : Bool :=
  art13Pflichtig lesartKleinst u && dienstleistungWirdAngeboten

/-- Art. 13 Abs. 1–3 i. V. m. Art. 4 Abs. 5 und Anhang V: Bestimmt den Status eines
    Dienstleistungserbringers:
    * Kleinstunternehmen nach Art. 4 Abs. 5 → `.befreitNachArt4Abs5` (keine Bindung an Art. 13).
    * Pflichtiger Dienstleistungserbringer → `.konformNachArt13`, `.nichtKonformNachArt13` oder
      `.offen` je nach Erfüllung von Anhang I, Anhang-V-Informationen (schriftlich, mündlich,
      barrierefrei) und fortlaufenden Konformitätsverfahren. -/
def dienstleistungserbringerKonformArt13
    (lesartKleinst : LesartKleinstunternehmenArt3Nr23)
    (d : DienstleistungserbringerLageArt13) : DienstleistungserbringerStatusArt13 :=
  if !art13Pflichtig lesartKleinst d.unternehmen then
    .befreitNachArt4Abs5
  else if !d.anhangVInfosInAgbOderAehnlichemDokument ||
          !d.schriftlichUndMuendlichBereitgestellt then
    .nichtKonformNachArt13
  else
    match ergebnisUnd (vonOption d.gemaessAnhangIGestaltetUndErbracht)
            (ergebnisUnd (vonOption d.barrierefreiesFormatBereitgestellt)
              (vonOption d.fortlaufendeKonformitaetsVerfahrenVorhanden)) with
    | .ja => .konformNachArt13
    | .nein => .nichtKonformNachArt13
    | .offen => .offen

/-! ## 4. Konformitätsvermutung (Art. 15) -/

/-- Abdeckung der geltenden Barrierefreiheitsanforderungen durch eine harmonisierte Norm oder
    technische Spezifikation (Art. 15 Abs. 1 und Abs. 4). -/
inductive NormAbdeckungArt15 where
  /-- Keine harmonisierte Norm und keine technische Spezifikation angewandt. -/
  | keine
  /-- Harmonisierte Norm (Fundstelle im ABl. veröffentlicht, Art. 15 Abs. 1): `vollstaendig = true`
      deckt alle geltenden Anforderungen ab, `false` nur einen Teil. -/
  | harmonisierteNorm (fundstelleImAblVeroeffentlicht : Bool) (vollstaendigAbgedeckt : Bool)
  /-- Technische Spezifikation der Kommission (Durchführungsrechtsakt nach Art. 15 Abs. 3–4). -/
  | technischeSpezifikation (durchfuehrungsrechtsaktGueltig : Bool) (vollstaendigAbgedeckt : Bool)
deriving DecidableEq, Repr

/-- Ergebnis der Konformitätsvermutung nach Art. 15 Abs. 1 und 4. -/
inductive KonformitaetsvermutungArt15 where
  /-- Volle Konformitätsvermutung für alle geltenden Barrierefreiheitsanforderungen. -/
  | vollstaendigVermutet
  /-- Konformitätsvermutung nur für den durch die Norm/Spezifikation abgedeckten Teil. -/
  | teilweiseVermutet
  /-- Keine Konformitätsvermutung. -/
  | keineVermutung
deriving DecidableEq, Repr

/-- Art. 15 Abs. 1 und 4: Bestimmt die Reichweite der Konformitätsvermutung. -/
def pruefeKonformitaetsvermutungArt15 : NormAbdeckungArt15 → KonformitaetsvermutungArt15
  | .keine => .keineVermutung
  | .harmonisierteNorm pub voll =>
    if !pub then .keineVermutung
    else if voll then .vollstaendigVermutet else .teilweiseVermutet
  | .technischeSpezifikation gueltig voll =>
    if !gueltig then .keineVermutung
    else if voll then .vollstaendigVermutet else .teilweiseVermutet

/-- Art. 15 Abs. 3: Darf die Kommission Durchführungsrechtsakte zur Festlegung technischer
    Spezifikationen erlassen? Erfordert kumulativ:
    (a) keine Fundstelle harmonisierter Normen im ABl. veröffentlicht, UND
    (b) entweder (i) Normungsauftrag erteilt mit übermäßigen Verzögerungen oder Nichtannahme,
        ODER (ii) nachgewiesene Erfüllung von Anhang II VO (EU) Nr. 1025/2012 (ohne
        Gemeinnützigkeitserfordernis). -/
def kommissionDarfTechSpezifikationErlassenArt15Abs3
    (fundstelleImAblVeroeffentlicht : Bool)
    (auftragVerzoegertOderNichtAngenommen : Option Bool)
    (anhangII1025ErfuelltOhneGemeinnuetzigkeit : Option Bool) : Ergebnis :=
  if fundstelleImAblVeroeffentlicht then
    .nein
  else
    ergebnisOder
      (vonOption auftragVerzoegertOderNichtAngenommen)
      (vonOption anhangII1025ErfuelltOhneGemeinnuetzigkeit)

/-! ## 5. EU-Konformitätserklärung und CE-Kennzeichnung (Art. 16–18) -/

/-- Sachverhalt zur Prüfung einer EU-Konformitätserklärung nach Art. 16. -/
structure EuKonformitaetserklaerungLageArt16 where
  nachweisErfuellungEnthalten : Bool
  art14InAnspruchGenommen : Bool
  betroffeneArt14AnforderungenAusgewiesen : Bool
  musterBeschluss768UndAnhangIVEingehalten : Bool
  aufNeuestemStand : Bool
  inMitgliedstaatSpracheUebersetzt : Bool
  mehrereUnionsrechtsakteMitEuKe : Bool
  einzigeEuKeMitAllenFundstellen : Bool
deriving DecidableEq, Repr

/-- Art. 16 Abs. 1–3: Genügt die EU-Konformitätserklärung allen unionsrechtlichen Anforderungen?
    Insbesondere muss bei Berufung auf Art. 14 ausdrücklich angegeben sein, welche
    Barrierefreiheitsanforderungen betroffen sind (Abs. 1 Satz 2), und bei mehreren
    Unionsrechtsakten eine einzige EU-Konformitätserklärung mit allen Fundstellen ausgestellt
    werden (Abs. 3). -/
def euKonformitaetserklaerungKonformArt16 (e : EuKonformitaetserklaerungLageArt16) : Bool :=
  e.nachweisErfuellungEnthalten &&
  (!e.art14InAnspruchGenommen || e.betroffeneArt14AnforderungenAusgewiesen) &&
  e.musterBeschluss768UndAnhangIVEingehalten &&
  e.aufNeuestemStand &&
  e.inMitgliedstaatSpracheUebersetzt &&
  (!e.mehrereUnionsrechtsakteMitEuKe || e.einzigeEuKeMitAllenFundstellen)

/-- Ort der Anbringung der CE-Kennzeichnung (Art. 18 Abs. 1). -/
inductive CeAnbringungsOrt where
  | aufProduktOderDatenplakette
  | aufVerpackungUndBegleitunterlagen
  | nurAufVerpackung
  | garNichtAngebracht
deriving DecidableEq, Repr

/-- Art. 18 Abs. 1–2: Ist die Anbringung der CE-Kennzeichnung rechtmäßig?
    * Muss **vor dem Inverkehrbringen** angebracht werden (Abs. 2).
    * Muss gut sichtbar, leserlich und dauerhaft sein (Abs. 1 Satz 1).
    * Ausweichen auf Verpackung **und** Begleitunterlagen ist nur zulässig, wenn die Art des
      Produkts eine Anbringung auf Produkt oder Datenplakette nicht zulässt oder nicht
      rechtfertigt (`artDesProduktsErlaubtDirektanbringung = some false`). -/
def ceKennzeichnungOrdnungsgemaessArt18
    (vorInverkehrbringenAngebracht : Bool)
    (sichtbarLeserlichDauerhaft : Option Bool)
    (ort : CeAnbringungsOrt)
    (artDesProduktsErlaubtDirektanbringung : Option Bool) : Ergebnis :=
  if !vorInverkehrbringenAngebracht then
    .nein
  else
    match ort with
    | .garNichtAngebracht | .nurAufVerpackung => .nein
    | .aufProduktOderDatenplakette => vonOption sichtbarLeserlichDauerhaft
    | .aufVerpackungUndBegleitunterlagen =>
      ergebnisUnd
        (vonOption sichtbarLeserlichDauerhaft)
        (ergebnisNicht (vonOption artDesProduktsErlaubtDirektanbringung))

/-! ## Beweise, Grenzwerte und Asymmetriesätze -/

/-- Art. 8 Abs. 1 Satz 2 & Anhang IV Nr. 5: Zwingendes Delegationsverbot für Produktgestaltung
    (Art. 7 Abs. 1) und Erstellung der technischen Dokumentation, bei zulässiger Delegation von
    Aufbewahrung, Behördenkooperation sowie CE/EU-Konformitätserklärung. -/
theorem bevollmaechtigter_delegationsgrenzen_art8 :
    aufgabeDelegierbarAnBevollmaechtigtenArt8 .gestaltungUndHerstellungArt7Abs1 = false ∧
    aufgabeDelegierbarAnBevollmaechtigtenArt8 .erstellungTechnischeDokumentation = false ∧
    aufgabeDelegierbarAnBevollmaechtigtenArt8 .aufbewahrung5JahreArt8Abs2a = true ∧
    aufgabeDelegierbarAnBevollmaechtigtenArt8 .aushaendigungAnBehoerdenArt8Abs2b = true ∧
    aufgabeDelegierbarAnBevollmaechtigtenArt8 .kooperationMitBehoerdenArt8Abs2c = true ∧
    aufgabeDelegierbarAnBevollmaechtigtenArt8 .ceUndKonformitaetserklaerungAnhangIVNr5 = true ∧
    auftragBevollmaechtigterOrdnungsgemaessArt8 ⟨true, true, true, true, true, false⟩ = true ∧
    auftragBevollmaechtigterOrdnungsgemaessArt8 ⟨true, true, true, true, true, true⟩ = false ∧
    auftragBevollmaechtigterOrdnungsgemaessArt8 ⟨true, false, true, true, true, false⟩ = false := by
  decide

/-- Art. 7 Abs. 8 vs. Art. 9 Abs. 8 vs. Art. 10 Abs. 5: Registerpflicht-Asymmetrie — Hersteller
    und Importeure müssen ein Register nichtkonformer Produkte und Beschwerden führen, Händler
    hingegen nicht. -/
theorem registerpflicht_asymmetrie_lieferkette :
    registerpflichtNichtkonformeProdukte .hersteller = true ∧
    registerpflichtNichtkonformeProdukte .importeur = true ∧
    registerpflichtNichtkonformeProdukte .haendler = false ∧
    registerpflichtNichtkonformeProdukte .bevollmaechtigter = false := by
  decide

/-- Art. 11 (Herstellerfiktion): Eigenmarke begründet stets Herstellerstatus (`.ja`); eine
    Änderung ohne Eigenmarke richtet sich ehrlich dreiwertig nach der Beeinträchtigungsmöglichkeit. -/
theorem herstellerfiktion_art11_faelle (aend : Option Bool) :
    giltAlsHerstellerArt11 ⟨false, true, some true⟩ = .nein ∧
    giltAlsHerstellerArt11 ⟨true, true, aend⟩ = .ja ∧
    giltAlsHerstellerArt11 ⟨true, false, some true⟩ = .ja ∧
    giltAlsHerstellerArt11 ⟨true, false, some false⟩ = .nein ∧
    giltAlsHerstellerArt11 ⟨true, false, none⟩ = .offen := by
  refine ⟨rfl, ?_, rfl, rfl, rfl⟩
  unfold giltAlsHerstellerArt11
  simp

/-- Art. 7 Abs. 3, Art. 9 Abs. 7 & Art. 12 Abs. 2–3: Beidseitige tagesgenaue 5-Jahres-Grenzwerte
    sowie Verlängerung durch delegierten Rechtsakt nach Art. 12 Abs. 3 (Mindestdauer > 5 Jahre). -/
theorem fuenfJahre_aufbewahrung_und_lieferkette_grenzen (start pruef : DatumZahl) :
    (start ≤ pruef → pruef ≤ start + 50000 →
      aufbewahrungspflichtProduktDokuAktiv start pruef = true ∧
      lieferkettenAuskunftspflichtAktivArt12 start pruef none = true) ∧
    (pruef > start + 50000 →
      aufbewahrungspflichtProduktDokuAktiv start pruef = false ∧
      lieferkettenAuskunftspflichtAktivArt12 start pruef none = false) ∧
    lieferkettenAuskunftspflichtAktivArt12 20250701 20300701 none = true ∧
    lieferkettenAuskunftspflichtAktivArt12 20250701 20300702 none = false ∧
    lieferkettenAuskunftspflichtAktivArt12 20250701 20350701 (some 10) = true ∧
    lieferkettenAuskunftspflichtAktivArt12 20250701 20350702 (some 10) = false ∧
    lieferkettenAuskunftspflichtAktivArt12 20250701 20300701 (some 3) = true := by
  refine ⟨?_, ?_, by decide, by decide, by decide, by decide, by decide⟩
  · intro hge hle
    unfold aufbewahrungspflichtProduktDokuAktiv lieferkettenAuskunftspflichtAktivArt12
      intervallFuenfJahre
    simp [hge, hle]
  · intro hgt
    unfold aufbewahrungspflichtProduktDokuAktiv lieferkettenAuskunftspflichtAktivArt12
      intervallFuenfJahre
    have hnot : ¬ (pruef ≤ start + 50000) := Nat.not_le.mpr hgt
    simp [hnot]

/-- Art. 13 & Anhang V i. V. m. Art. 4 Abs. 5 und ErwG 53:
    * Ein Kleinstunternehmen-Dienstleistungserbringer unterliegt nicht Art. 13 und nicht der
      Aufbewahrungspflicht des Art. 13 Abs. 2; `dienstleistungserbringerKonformArt13` weist es
      ausdrücklich als `.befreitNachArt4Abs5` (nicht als `.konformNachArt13`) aus.
    * Für größere Dienstleistungserbringer gilt die Aufbewahrungspflicht genau solange, wie die
      Dienstleistung angeboten wird, und eine Verletzung der Anhang-V-Pflichten führt zu
      `.nichtKonformNachArt13`.
    * Bei einer Konzern-Tochtergesellschaft (8 Beschäftigte, 1,9 Mio. EUR Umsatz, Konzernverbund
      500 Beschäftigte) divergiert der Status zwischen `.befreitNachArt4Abs5` (Wortlaut) und
      `.nichtKonformNachArt13` (ErwG 53). -/
theorem art13_kleinstunternehmen_und_angebotsdauer
    (lesart : LesartKleinstunternehmenArt3Nr23) (u : UnternehmensKennzahlen) :
    let lageUnkonform (x : UnternehmensKennzahlen) : DienstleistungserbringerLageArt13 :=
      ⟨x, true, some false, false, false, some false, some false⟩
    let lageKonform (x : UnternehmensKennzahlen) : DienstleistungserbringerLageArt13 :=
      ⟨x, true, some true, true, true, some true, some true⟩
    let konzernTochter : UnternehmensKennzahlen :=
      ⟨8, 1900000, 1500000, some ⟨500, 120000000, 80000000⟩⟩
    (istKleinstunternehmenArt3Nr23 lesart u = true →
      art13Pflichtig lesart u = false ∧
      aufbewahrungAnhangVInfosErforderlichArt13Abs2 lesart u true = false ∧
      dienstleistungserbringerKonformArt13 lesart (lageUnkonform u) = .befreitNachArt4Abs5) ∧
    (istKleinstunternehmenArt3Nr23 lesart u = false →
      aufbewahrungAnhangVInfosErforderlichArt13Abs2 lesart u true = true ∧
      aufbewahrungAnhangVInfosErforderlichArt13Abs2 lesart u false = false ∧
      dienstleistungserbringerKonformArt13 lesart (lageKonform u) = .konformNachArt13 ∧
      dienstleistungserbringerKonformArt13 lesart (lageUnkonform u) = .nichtKonformNachArt13) ∧
    dienstleistungserbringerKonformArt13 .wortlautArt3Nr23EigeneKennzahlen
      (lageUnkonform konzernTochter) = .befreitNachArt4Abs5 ∧
    dienstleistungserbringerKonformArt13 .erwg53Empfehlung2003_361Zurechnung
      (lageUnkonform konzernTochter) = .nichtKonformNachArt13 := by
  refine ⟨?_, ?_, by decide, by decide⟩
  · intro hkl
    unfold aufbewahrungAnhangVInfosErforderlichArt13Abs2 dienstleistungserbringerKonformArt13
      art13Pflichtig
    simp [hkl]
  · intro hnkl
    unfold aufbewahrungAnhangVInfosErforderlichArt13Abs2 dienstleistungserbringerKonformArt13
      art13Pflichtig vonOption ergebnisUnd
    simp [hnkl]

/-- Art. 15 Abs. 1, 3 und 4: Konformitätsvermutung nur bei ABl.-Veröffentlichung bzw. gültigem
    Durchführungsrechtsakt; Teil- vs. Vollabdeckung sowie Sperrwirkung veröffentlichter
    harmonisierter Normen gegen Durchführungsrechtsakte nach Art. 15 Abs. 3 Buchst. a. -/
theorem art15_konformitaetsvermutung_und_subsidiaritaet (b1 b2 : Option Bool) :
    pruefeKonformitaetsvermutungArt15 (.harmonisierteNorm true true) = .vollstaendigVermutet ∧
    pruefeKonformitaetsvermutungArt15 (.harmonisierteNorm true false) = .teilweiseVermutet ∧
    pruefeKonformitaetsvermutungArt15 (.harmonisierteNorm false true) = .keineVermutung ∧
    pruefeKonformitaetsvermutungArt15 (.technischeSpezifikation true true) = .vollstaendigVermutet ∧
    kommissionDarfTechSpezifikationErlassenArt15Abs3 true b1 b2 = .nein ∧
    kommissionDarfTechSpezifikationErlassenArt15Abs3 false (some true) none = .ja ∧
    kommissionDarfTechSpezifikationErlassenArt15Abs3 false (some false) (some true) = .ja ∧
    kommissionDarfTechSpezifikationErlassenArt15Abs3 false (some false) (some false) = .nein ∧
    kommissionDarfTechSpezifikationErlassenArt15Abs3 false none (some false) = .offen := by
  refine ⟨rfl, rfl, rfl, rfl, ?_, rfl, rfl, rfl, rfl⟩
  unfold kommissionDarfTechSpezifikationErlassenArt15Abs3
  simp

/-- Art. 16 & Art. 18: Fehlende Art.-14-Ausweisung in der EU-Konformitätserklärung oder
    CE-Anbringung erst nach dem Inverkehrbringen bzw. allein auf der Verpackung ist unzulässig. -/
theorem art16_art18_konformitaetserklaerung_und_ce :
    euKonformitaetserklaerungKonformArt16 ⟨true, true, true, true, true, true, true, true⟩ = true ∧
    euKonformitaetserklaerungKonformArt16 ⟨true, true, false, true, true, true, true, true⟩ = false ∧
    euKonformitaetserklaerungKonformArt16 ⟨true, false, false, true, true, true, true, false⟩ = false ∧
    ceKennzeichnungOrdnungsgemaessArt18 true (some true) .aufProduktOderDatenplakette (some true) = .ja ∧
    ceKennzeichnungOrdnungsgemaessArt18 false (some true) .aufProduktOderDatenplakette (some true) = .nein ∧
    ceKennzeichnungOrdnungsgemaessArt18 true (some true) .nurAufVerpackung (some false) = .nein ∧
    ceKennzeichnungOrdnungsgemaessArt18 true (some true) .aufVerpackungUndBegleitunterlagen (some false) = .ja ∧
    ceKennzeichnungOrdnungsgemaessArt18 true (some true) .aufVerpackungUndBegleitunterlagen (some true) = .nein ∧
    ceKennzeichnungOrdnungsgemaessArt18 true (some true) .aufVerpackungUndBegleitunterlagen none = .offen := by
  decide

end EuLawLean.EAA
