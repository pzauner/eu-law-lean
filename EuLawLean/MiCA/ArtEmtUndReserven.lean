import EuLawLean.MiCA.GeltungUndTokenKategorien
import EuLawLean.PSD2.GeltungUndZugang

/-!
# MiCA: ART, EMT, Tauschmittel-Cap, Reservevermögen, Verzinsungsverbot, Signifikanz und PSD2-Brücke (Art. 16–17, 22–23, 35–38, 40, 43, 45, 48–50, 56, 58 VO (EU) 2023/1114)

Rechtsakt: Verordnung (EU) 2023/1114 (MiCA), konsolidierte Fassung vom 9. 1. 2024
(`02023R1114-20240109`), Erwägungsgründe aus der Amtsblatt-Erstfassung `32023R1114` (ErwG 61,
66, 93) sowie PSD2-Richtlinie (EU) 2015/2366 (`EuLawLean.PSD2.GeltungUndZugang`).

Text-, Sprach- und Systembefunde im konsolidierten Normtext (`02023R1114-20240109`):
* **Art. 23 Abs. 1 & Abs. 5 (Kumulatives „UND“, Hysterese-Band und DE/EN/IT/ES/NL vs. FR):**
  1. In allen sechs geprüften Amtssprachen (DE, EN, FR, IT, ES, NL) verlangt Art. 23 Abs. 1 für den
     Emissionsstopp kumulativ das Überschreiten **beider** täglichen Quartalsdurchschnittsschwellen:
     DE „die geschätzte durchschnittliche Zahl **und** der geschätzte durchschnittliche aggregierte
     Wert … eine Million Transaktionen **bzw.** 200 000 000 EUR“, EN „higher than 1 million
     transactions **and** EUR 200 000 000, respectively“, FR „supérieurs, respectivement, à
     1 million de transactions **et** à 200 000 000 EUR“. Ein Stablecoin mit `500 000`
     institutionellen Transaktionen zu je `1 000 EUR` (`500 000 000 EUR` Tagesvolumen) löst daher
     keinen Emissionsstopp aus.
  2. Zugleich entsteht kein bloßer Punkt und kein unauflösbarer Deadlock, sondern ein
     **Hysterese-Band** (bewiesen in `theorem art23_hysterese_band`): Jeder Wert mit genau einer
     überschrittenen Schwelle (einschließlich des Beispiels `(500 000, 500 000 000)`) oder exakt
     erreichter Schwelle löst nach Abs. 1 (`>`) keinen Emissionsstopp aus, sperrt aber nach einem
     einmal ausgelösten Stopp gemäß Abs. 5 (`<`, übereinstimmend in allen sechs Fassungen) die
     Wiederaufnahme der Emission. Eine Wiederaufnahme bleibt möglich, sobald beide Werte strikt
     unter die Schwellen fallen.
  3. Sprachfassungsabweichung in **Art. 23 Abs. 1 Buchst. b**: DE („unter“), EN („below“), IT
     („al di sotto“), ES („por debajo“) und NL („onder“) verlangen `< 1 Mio.` / `< 200 Mio. EUR`,
     während FR („ne dépassent pas“) `≤` genügen lässt.
* **Art. 143 Abs. 4–5 i. V. m. Art. 48 Abs. 1 & Art. 149 Abs. 3 (Fehlender EMT-Bestandsschutz):**
  Ab dem `30. 6. 2024` gelten Titel III und IV gleichermaßen; während Art. 143 Abs. 4–5 vor dem
  Stichtag tätigen ART-Emittenten Bestandsschutz bei Antrag/Mitteilung vor dem `30. 7. 2024`
  gewährt, fehlt für EMT-Emittenten ohne KI/EMI-Zulassung jede Übergangsregelung (bewiesen in
  `theorem art143_emt_ohne_bestandsschutz`).
* **Art. 43 Abs. 4 (Fehlverweis in DE auf „Absatz 22“):** Die deutsche Fassung des Art. 43 Abs. 4
  verweist auf „der gemäß **Absatz 22** eingegangenen Informationen“ — Art. 43 hat jedoch nur
  11 Absätze! EN („under Article 22“), FR („au titre de l'article 22“) und Art. 56 Abs. 3 DE
  („gemäß Artikel 22“) verweisen zutreffend auf **Artikel 22**.
* **Art. 48 Abs. 2, Art. 60 Abs. 4, Art. 70 Abs. 4 & ErwG 93 vs. PSD2 (Duale Zulassungspflicht für
  EMT-Transfers — Quellen- und Textbefund `B2`):**
  Art. 48 Abs. 2 fingiert E-Geld-Token als E-Geld (und damit über Art. 4 Nr. 25 PSD2 als
  „Geldbeträge“). Zugleich unterfallen Transferdienstleistungen für EMTs der MiCA-Zulassungspflicht
  (Art. 59 i. V. m. Art. 3 Abs. 1 Nr. 16 Buchst. j). ErwG 93 und Art. 70 Abs. 4 verweisen darüber
  hinaus auf eine PSD2-Zulassung als Zahlungsdienstleister, sobald der EMT-Transfer die Merkmale
  eines Zahlungsdienstes nach RL (EU) 2015/2366 erfüllt (vgl. EBA No-Action-Letter `EBA/Op/2025/08`
  vom 10. 6. 2025 und `EBA/OP/2026/01` vom 12. 2. 2026, ausgelaufen am 2. 3. 2026) — während
  Art. 60 Abs. 4 E-Geld-Instituten das MiCA-Notifizierungsprivileg **nur für selbst ausgegebene**
  EMTs gewährt, nicht für fremde EMTs.
* **Redaktionelle Amtsblatt-Versehen (DE, wirkungslos):** Art. 48 Abs. 1 („Personen, darf … wenn
  es sich bei der Person nicht um einen Emittenten solcher E-Geld-Token [fehlt: handelt] und
  sie“), Art. 49 Abs. 5 („Artikel 51 Unterabsatz 1 Absatz 1 Buchstabe d“ statt „Artikel 51
  Absatz 1 Unterabsatz 1 Buchstabe d“), Art. 56 Abs. 4 (Doppelung „gemäß Absatz 1 des
  vorliegenden Artikels … gemäß Absatz 1 des vorliegenden Artikels“).

Lesarten:
* `LesartArt23PlanZiel`:
  - `deEnStriktUnter`: DE „unter“ / EN „below“ / IT „al di sotto“ / ES „por debajo“ / NL „onder“ (`<`).
  - `frNichtUebersteigen`: FR „ne dépassent pas“ (`≤`).

Modelliert:
* **Art. 16 & Art. 17 (ART-Zulassung & Ausnahmen):** Zulassungspflicht, Kreditinstituts-Sonderpfad
  (Whitepaper-Genehmigung + `≥ 90` Arbeitstage Vorabbenachrichtigung), Ausnahmen nach Art. 16
  Abs. 2 (`≤ 5 000 000 EUR` 12-Monats-Durchschnitt ohne Emittenten-Netzwerk oder ausschließlich
  qualifizierte Anleger) einschließlich der zwingenden **Whitepaper-Restpflicht** (UAbs. 2) sowie
  Drittanbieter-Abhängigkeit vom Emittentenstatus nach Art. 16 Abs. 1 UAbs. 2.
* **Art. 22, Art. 23 & Art. 58 Abs. 3 (Tauschmittel-Bericht & Emissionsstopp):** Quartalsbericht ab
  `> 100 000 000 EUR`, kumulativer Emissionsstopp und 40-Arbeitstage-Plan bei `> 1 000 000`
  Transaktionen und `> 200 000 000 EUR`, allgemeines Hysterese-Band (`art23_hysterese_band`),
  Wiederaufnahme nach Art. 23 Abs. 5 (`<`), Sprachdivergenz in Abs. 1 Buchst. b, Anwendung auf alle
  ART sowie Nicht-EU-Währungs-EMT (Art. 58 Abs. 3), Befreiung für EU-Währungs-EMT.
* **Art. 35–38 & Art. 45 Abs. 5 (Reservevermögen, Verwahrung & Eigenmittel):** Rechtliche und
  operative Trennung, 100%-Marktwertdeckung, gesetzliche 30%-Mindestuntergrenze für die EBA-RTS
  nach Art. 36 Abs. 4 Buchst. d (RTS-Mandat bestätigt durch Berichtigung `32023R1114R(03)`),
  5-Arbeitstage-Verwahrfrist, Belastungs- und Verpfändungsverbot (Art. 37 Abs. 1 Buchst. a),
  Verlusthaftung mit äußerem-Ereignis-Exkulpation (Art. 37 Abs. 10), Anlagebeschränkung und
  Risikotragung durch den Emittenten (Art. 38 Abs. 1, 4), Eigenmittel
  `max(350 000 EUR, 2 % bzw. 3 % Reserve, 1/4 Gemeinkosten)`.
* **Art. 40 & Art. 50 (Verzinsungsverbot):** Unbedingtes Zinsverbot für Emittenten und CASP für
  ART und EMT einschließlich mittelbarer, dem Emittenten bzw. CASP zurechenbarer Vorteile über
  Dritte (Abs. 3); unabhängige Dritte außerhalb von Art. 40/50 Abs. 1–2 bleiben unberührt.
* **Art. 43 & Art. 56 (Signifikante ART & EMT):** Vollständiger 7-Kriterien-Katalog (a–g) mit
  dreiwertiger Zählung (`≥ 3` sichere → `.ja`, `< 3` mögliche → `.nein`, sonst `.offen`) und
  Berichtsperioden-Bedingung (erster Bericht oder zwei aufeinanderfolgende Berichte).
* **Art. 48–49 & Art. 143 Abs. 4–5 (EMT-Emittentenmonopol, Rücktausch & fehlender Bestandsschutz):**
  Emittentenmonopol (KI/EMI), E-Geld-Fiktion (Art. 48 Abs. 2), 40-Arbeitstage-Mitteilung (Abs. 6,
  auch bei EMD2-Ausnahme nach Art. 48 Abs. 4!), vollständige Titel-IV-Ausnahme bis auf Abs. 7 und
  Art. 51 bei EMD2 Art. 1 Abs. 4–5 (Art. 48 Abs. 5), jederzeitiges gebührenfreies Rücktauschrecht
  zum Nennwert (Art. 49) sowie Nachweis des fehlenden EMT-Bestandsschutzes gegenüber ART.

Nicht modelliert:
* Behördlicher Eigenmittelzuschlag von bis zu 20 % bei erhöhtem Risiko nach **Art. 35 Abs. 3**.
* Einzelheiten der EBA-RTS zur Liquiditätsstaffelung (Delegierte VO nach Art. 36 Abs. 4) und
  Schätzmethodik für Tauschmittel-Transaktionen (Art. 22 Abs. 6).
* Sanierungs- und Rücktauschpläne (Art. 46–47) sowie EBA-Aufsichtsgebühren und Kollegien.
-/

namespace EuLawLean.MiCA

open EuLawLean

/-! ## Wörtliche Zitate (`02023R1114-20240109` & `32023R1114`) -/

def art16_1 : Zitat := zitat "02023R1114-20240109" "Art. 16 Abs. 1"
  "Eine Person, darf einen vermögenswertereferenzierten Token in der Union nicht öffentlich \
  anbieten oder die Zulassung vermögenswertereferenzierter Token zum Handel beantragen, sofern sie \
  nicht Emittent dieses vermögenswertereferenzierten Token ist und a) eine juristische Person oder \
  ein anderes Unternehmen ist, die bzw. das in der Union niedergelassen ist und von der \
  zuständigen Behörde ihres bzw. seines Herkunftsmitgliedstaats gemäß Artikel 21 hierzu eine \
  Zulassung erhalten hat, oder b) ein Kreditinstitut ist, das Artikel 17 einhält."

def art16_1_uabs2 : Zitat := zitat "02023R1114-20240109" "Art. 16 Abs. 1 UAbs. 2"
  "Ungeachtet des Unterabsatzes 1 können mit schriftlicher Zustimmung des Emittenten eines \
  vermögenswertereferenzierten Token andere Personen diesen vermögenswertereferenzierten Token \
  öffentlich anbieten oder dessen Zulassung zum Handel beantragen. Diese Personen müssen die \
  Artikel 27, 29 und 40 einhalten."

def art16_2 : Zitat := zitat "02023R1114-20240109" "Art. 16 Abs. 2"
  "Absatz 1 findet keine Anwendung, wenn a) über einen Zeitraum von zwölf Monaten, berechnet am \
  Ende jedes Kalendertags, der durchschnittliche ausstehende Wert des vermögenswertereferenzierten \
  Token, der von einem Emittenten ausgegeben wurde, 5 000 000 EUR oder den Gegenwert in einer \
  anderen amtlichen Währung niemals überstiegen hat und der Emittent nicht mit einem Netzwerk \
  anderer ausgenommener Emittenten in Verbindung steht oder b) sich das öffentliche Angebot des \
  vermögenswertereferenzierten Token ausschließlich an qualifizierte Anleger richtet, und der \
  vermögenswertereferenzierten Token nur von solchen qualifizierten Anlegern gehalten werden kann. \
  Findet dieser Absatz Anwendung, so erstellen die Emittenten vermögenswertereferenzierter Token \
  ein Kryptowerte-Whitepaper gemäß Artikel 19 und übermitteln dieses Kryptowerte-Whitepaper und, \
  auf Antrag, sämtliche Marketingmitteilungen der zuständigen Behörde ihres Herkunftsmitgliedstaats."

def art17_1_b : Zitat := zitat "02023R1114-20240109" "Art. 17 Abs. 1 Buchst. b"
  "die jeweils zuständige Behörde mindestens 90 Arbeitstage vor der erstmaligen Ausgabe des \
  vermögenswertereferenzierten Token benachrichtigt, indem es folgende Informationen übermittelt:"

def art22_1 : Zitat := zitat "02023R1114-20240109" "Art. 22 Abs. 1"
  "Bei jedem vermögenswertereferenzierten Token mit einem Ausgabewert von mehr als \
  100 000 000 EUR berichtet der Emittent der zuständigen Behörde vierteljährlich folgende \
  Informationen:"

def art23_1 : Zitat := zitat "02023R1114-20240109" "Art. 23 Abs. 1"
  "Übersteigen bei einem bestimmten vermögenswertereferenzierten Token die geschätzte \
  durchschnittliche Zahl und der geschätzte durchschnittliche aggregierte Wert der Transaktionen \
  pro Tag im Zusammenhang mit der Verwendung als Tauschmittel für ein Quartal innerhalb eines \
  einheitlichen Währungsraums eine Million Transaktionen bzw. 200 000 000 EUR, so muss der \
  Emittent a) die Ausgabe dieses vermögenswertereferenzierten Token einstellen und b) der \
  zuständigen Behörde innerhalb von 40 Arbeitstagen nach Erreichen dieses Schwellenwerts einen \
  Plan vorlegen, um sicherzustellen, dass die geschätzte durchschnittliche Zahl und der \
  durchschnittliche aggregierte Wert dieser Transaktionen pro Tag unter einer Million \
  Transaktionen bzw. 200 000 000 EUR gehalten werden."

def art23_5 : Zitat := zitat "02023R1114-20240109" "Art. 23 Abs. 5"
  "Die zuständige Behörde darf es dem Emittenten nur dann gestatten, den \
  vermögenswertereferenzierten Token erneut auszugeben, wenn sie über Belege verfügt, dass die \
  geschätzte durchschnittliche Zahl und der durchschnittliche aggregierte Wert der Transaktionen \
  pro Tag im Zusammenhang mit seiner Verwendung als Tauschmittel innerhalb eines einheitlichen \
  Währungsraums weniger als eine Million Transaktionen bzw. 200 000 000 EUR betragen."

def art35_1 : Zitat := zitat "02023R1114-20240109" "Art. 35 Abs. 1"
  "Die Emittenten vermögenswertereferenzierter Token verfügen jederzeit über Eigenmittel in Höhe \
  eines Betrags, der mindestens dem höchsten der folgenden Beträge entspricht: a) EUR 350 000 ; \
  b) 2 % des Durchschnittsbetrags des in Artikel 36 genannten Reservevermögens; c) einem Viertel \
  der fixen Gemeinkosten des Vorjahres."

def art36_2_3 : Zitat := zitat "02023R1114-20240109" "Art. 36 Abs. 2–3"
  "(2) Die Vermögenswertreserve wird im Interesse der Inhaber vermögenswertereferenzierter Token \
  nach geltendem Recht vom Vermögen des Emittenten und von der Vermögenswertreserve anderer \
  vermögenswertereferenzierter Token in einer Weise rechtlich getrennt, dass die Gläubiger des \
  Emittenten — insbesondere bei Insolvenz — keinen Zugriff auf die Vermögenswertreserve haben. \
  (3) Die Emittenten vermögenswertereferenzierter Token stellen sicher, dass die \
  Vermögenswertreserve operativ von ihrem Vermögen und von der Vermögenswertreserve anderer Token \
  getrennt ist."

def art36_4_einl : Zitat := zitat "02023R1114-20240109" "Art. 36 Abs. 4 UAbs. 1–2"
  "Die EBA arbeitet in enger Zusammenarbeit mit der ESMA und der EZB Entwürfe technischer \
  Regulierungsstandards aus, in denen die Liquiditätsanforderungen unter Berücksichtigung des \
  Umfangs, der Komplexität und der Art der Vermögenswertreserve und des \
  vermögenswertereferenzierten Token weiter präzisiert werden. In dem technischen \
  Regulierungsstandard wird insbesondere Folgendes festgelegt:"

def art36_4_d : Zitat := zitat "02023R1114-20240109" "Art. 36 Abs. 4 Buchst. d"
  "die Mindestbeträge in jeder referenzierten amtlichen Währung, die als Einlagen bei \
  Kreditinstituten gehalten werden sollen, die nicht unter 30 % des in den einzelnen amtlichen \
  Währungen referenzierten Betrags liegen dürfen."

def art36_7 : Zitat := zitat "02023R1114-20240109" "Art. 36 Abs. 7"
  "Der Emittent eines vermögenswertreferenzierten Token ermittelt den aggregierten Wert der \
  Vermögenswertreserve anhand von Marktpreisen. Ihr aggregierter Wert entspricht mindestens dem \
  aggregierten Wert der Ansprüche der Inhaber des im Umlauf befindlichen \
  vermögenswertereferenzierten Tokens gegen den Emittenten."

def art37_1_a : Zitat := zitat "02023R1114-20240109" "Art. 37 Abs. 1 Buchst. a"
  "Die Emittenten vermögenswertereferenzierter Token müssen Strategien und Verfahren sowie \
  vertragliche Vereinbarungen für die Verwahrung festlegen, aufrechterhalten und umsetzen, um \
  jederzeit sicherzustellen, dass a) das Reservevermögen weder belastet noch als „Finanzsicherheit“ \
  im Sinne von Artikel 2 Absatz 1 Buchstabe a der Richtlinie 2002/47/EG des Europäischen \
  Parlaments und des Rates ( 13 ) verpfändet wird;"

def art37_3 : Zitat := zitat "02023R1114-20240109" "Art. 37 Abs. 3"
  "Das Reservevermögen wird bis höchstens fünf Arbeitstage nach Emission des \
  vermögenswertereferenzierten Token von einer oder mehreren der folgenden Stellen verwahrt:"

def art37_10 : Zitat := zitat "02023R1114-20240109" "Art. 37 Abs. 10"
  "Die betreffenden Anbieter von Kryptowerte-Dienstleistungen, Kreditinstitute oder \
  Wertpapierfirmen müssen keine Entschädigung oder Rückerstattung leisten, wenn sie nachweisen \
  können, dass der Verlust auf ein äußeres Ereignis zurückzuführen ist, das sich nach \
  vernünftigem Ermessen ihrer Kontrolle entzieht und dessen Folgen trotz aller zumutbaren \
  Anstrengungen nicht vermieden werden konnten."

def art38_1 : Zitat := zitat "02023R1114-20240109" "Art. 38 Abs. 1"
  "Emittenten vermögenswertereferenzierter Token, die einen Teil der Vermögenswertreserve \
  anlegen, investieren diese Vermögenswerte nur in hochliquide Finanzinstrumente mit minimalem \
  Marktrisiko, Kreditrisiko und Konzentrationsrisiko. Die Anlagen müssen schnell und mit \
  minimalem negativem Preiseffekt liquidierbar sein."

def art38_4 : Zitat := zitat "02023R1114-20240109" "Art. 38 Abs. 4"
  "Alle Gewinne oder Verluste, einschließlich der Wertschwankungen der in Absatz 1 genannten \
  Finanzinstrumente, sowie etwaige Gegenparteirisiken oder operationelle Risiken, die sich aus \
  der Anlage der Vermögenswertreserve ergeben, werden vom Emittenten des \
  vermögenswertereferenzierten Token getragen."

def art40_1_bis_3 : Zitat := zitat "02023R1114-20240109" "Art. 40 Abs. 1–3"
  "(1) Emittenten vermögenswertereferenzierter Token gewähren keine Zinsen im Zusammenhang mit \
  vermögenswertereferenzierten Token. (2) Bei der Erbringung von Kryptowerte-Dienstleistungen im \
  Zusammenhang mit vermögenswertereferenzierten Token gewähren die Anbieter von \
  Kryptowerte-Dienstleistungen keine Zinsen. (3) Für die Zwecke der Absätze 1 und 2 gelten alle \
  Vergütungen oder sonstigen Vorteile, die mit der Zeitspanne zusammenhängen, in der ein Inhaber \
  vermögenswertereferenzierter Token diese vermögenswertereferenzierten Token hält, als Zinsen. \
  Dazu gehören Nettovergütungen oder -abschläge, die einer vom Inhaber \
  vermögenswertereferenzierter Token erhaltenen Verzinsung gleichkommen, unabhängig davon, ob sie \
  unmittelbar vom Emittenten stammen oder durch Dritte gewährt werden, und unabhängig davon, ob \
  sie unmittelbar im Zusammenhang mit den vermögenswertereferenzierten Token stehen oder durch \
  die Vergütung oder Preisgestaltung anderer Produkte gewährt werden."

def art43_1_2 : Zitat := zitat "02023R1114-20240109" "Art. 43 Abs. 1–2"
  "(1) Für die Einstufung vermögenswertereferenzierter Token als signifikante \
  vermögenswertereferenzierte Token gelten folgende Kriterien, die in den gemäß Absatz 11 \
  erlassenen delegierten Rechtsakten näher ausgeführt werden: a) die Anzahl der Inhaber des \
  vermögenswertereferenzierten Token übersteigt 10 Mio., b) der Wert der ausgegebenen \
  vermögenswertereferenzierten Token, deren Marktkapitalisierung oder der Umfang der \
  Vermögenswertreserve des Emittenten der vermögenswertereferenzierten Token beträgt mehr als \
  5 000 000 000 EUR, c) die durchschnittliche Zahl und der geschätzte aggregierte Wert der \
  Geschäfte mit diesen vermögenswertereferenzierten Token pro Tag im relevanten Zeitraum liegen \
  über 2,5 Mio. Transaktionen bzw. 500 000 000 EUR, d) der Emittent des \
  vermögenswertereferenzierten Token ist ein Betreiber zentraler Plattformdienste, der gemäß der \
  Verordnung (EU) 2022/1925 des Europäischen Parlaments und des Rates ( 17 ) als Torwächter \
  benannt wurde, e) Bedeutung der Tätigkeiten des Emittenten des vermögenswertereferenzierten \
  Token auf internationaler Ebene, einschließlich der Verwendung der vermögenswertereferenzierten \
  Token für Zahlungen und Überweisungen, f) Verflechtung des vermögenswertereferenzierten Token \
  oder seines Emittenten mit dem Finanzsystem, g) derselbe Emittent gibt mindestens einen \
  zusätzlichen vermögenswertereferenzierten Token oder E-Geld-Token aus und erbringt mindestens \
  eine Kryptowerte-Dienstleistung . (2) Die EBA stuft vermögenswertereferenzierte Token als \
  signifikante vermögenswertereferenzierte Token ein, sofern zumindest drei der in Absatz 1 des \
  vorliegenden Artikels festgelegten Kriterien erfüllt sind:"

def art43_4_fehlverweis : Zitat := zitat "02023R1114-20240109" "Art. 43 Abs. 4"
  "Die zuständigen Behörden des Herkunftsmitgliedstaats des Emittenten berichten der EBA und der \
  EZB mindestens zweimal jährlich die Informationen, die zur Bewertung der Erfüllung der in \
  Absatz 1 des vorliegenden Artikels genannten Kriterien dienlich sind, einschließlich \
  einschlägigen falls der gemäß Absatz 22 eingegangenen Informationen."

def art45_5 : Zitat := zitat "02023R1114-20240109" "Art. 45 Abs. 5"
  "Der in Artikel 35 Absatz 1 Unterabsatz 1 Buchstabe b genannte Prozentsatz wird für Emittenten \
  signifikanter vermögenswertereferenzierter Token auf 3 % des durchschnittlichen Betrags des \
  Reservevermögens festgelegt."

def art48_1_bis_3 : Zitat := zitat "02023R1114-20240109" "Art. 48 Abs. 1–3"
  "(1) Personen, darf E-Geld-Token in der Union nicht öffentlich anbieten oder die Zulassung von \
  E-Geld-Token zum Handel beantragen, wenn es sich bei der Person nicht um einen Emittenten \
  solcher E-Geld-Token und sie a) als Kreditinstitut oder als E-Geld-Institut zugelassen ist und \
  b) der zuständigen Behörde ein Kryptowerte-Whitepaper übermittelt hat und dieses \
  Kryptowerte-Whitepaper gemäß Artikel 51 veröffentlicht hat. Ungeachtet des Unterabsatzes 1 \
  können mit schriftlicher Zustimmung des Emittenten andere Personen E-Geld-Token öffentlich \
  anbieten oder deren Zulassung zum Handel beantragen. Diese Personen müssen die Artikel 50 und \
  53 einhalten. (2) E-Geld-Token gelten als E-Geld. Beziehen sich E-Geld-Token auf eine amtliche \
  Währung eines Mitgliedstaats, wird von einem öffentlichen Angebot dieser Token in der Union \
  ausgegangen. (3) Die Titel II und III der Richtlinie 2009/110/EG gelten für E-Geld-Token, \
  sofern in dem vorliegenden Titel nichts anderes bestimmt ist."

def art48_4_5 : Zitat := zitat "02023R1114-20240109" "Art. 48 Abs. 4–5"
  "(4) Absatz 1 des vorliegenden Artikels gilt nicht für Emittenten von E-Geld-Token, die gemäß \
  Artikel 9 Absatz 1 der Richtlinie 2009/110/EG ausgenommen sind. (5) Mit Ausnahme von Absatz 7 \
  des vorliegenden Artikels und von Artikel 51 gilt dieser Titel nicht für Emittenten von \
  E-Geld-Token, die gemäß Artikel 1 Absätze 4 und 5 der Richtlinie 2009/110/EG unter die \
  Ausnahmeregelung fallen."

def art48_6_7 : Zitat := zitat "02023R1114-20240109" "Art. 48 Abs. 6–7"
  "(6) Wenn Emittenten von E-Geld-Token beabsichtigen, diese E-Geld-Token öffentlich anzubieten \
  oder ihre Zulassung zum Handel zu beantragen, müssen sie der für sie zuständigen Behörde diese \
  Absicht mindestens 40 Arbeitstage vor dem betreffenden Tag mitteilen. (7) In den Fällen, in \
  denen Absatz 4 oder 5 Anwendung findet, müssen die Emittenten von E-Geld-Token ein \
  Kryptowerte-Whitepaper erstellen und der zuständigen Behörde gemäß Artikel 51 übermitteln."

def art49_2_bis_6 : Zitat := zitat "02023R1114-20240109" "Art. 49 Abs. 2–6"
  "(2) Den Inhabern von E-Geld-Token steht gegen den Emittenten der betreffenden E-Geld-Token \
  ein Forderungsanspruch zu. (3) Emittenten von E-Geld-Token geben E-Geld-Token zum Nennwert des \
  entgegengenommenen Geldbetrags aus. (4) Auf Verlangen des Inhabers eines E-Geld-Token zahlt der \
  Emittent den monetären Wert dieses E-Geld-Token dem Inhaber dieses E-Geld-Token jederzeit und \
  zum Nennwert zurück. (5) Die Emittenten von E-Geld-Token geben in dem in Artikel 51 Unterabsatz \
  1 Absatz 1 Buchstabe d genannten Kryptowerte-Whitepaper an gut erkennbarer Stelle die \
  Bedingungen für den Rücktausch an. (6) Unbeschadet des Artikels 46 ist der Rücktausch von \
  E-Geld-Token nicht gebührenpflichtig."

def art50_1_bis_3 : Zitat := zitat "02023R1114-20240109" "Art. 50 Abs. 1–3"
  "(1) Abweichend von Artikel 12 der Richtlinie 2009/110/EG gewähren Emittenten von E-Geld-Token \
  keine Zinsen in Bezug auf E-Geld-Token. (2) Bei der Erbringung von Kryptowerte-Dienstleistungen \
  im Zusammenhang mit E-Geld-Token dürfen die Anbieter von Kryptowerte-Dienstleistungen keine \
  Zinsen gewähren. (3) Für die Zwecke der Absätze 1 und 2 gelten alle Vergütungen oder sonstigen \
  Vorteile, die mit der Zeitspanne zusammenhängen, in der ein Inhaber eines E-Geld-Token diesen \
  E-Geld-Token hält, als Zinsen."

def art56_1 : Zitat := zitat "02023R1114-20240109" "Art. 56 Abs. 1"
  "Die EBA stuft E-Geld-Token gemäß Artikel 43 Absatz 1 als signifikante E-Geld-Token ein, wenn \
  mindestens drei der in Artikel 43 Absatz 1 festgelegten Kriterien erfüllt sind:"

def art58_3 : Zitat := zitat "02023R1114-20240109" "Art. 58 Abs. 3"
  "Artikel 22, Artikel 23 und Artikel 24 Absatz 3 gelten für E-Geld-Token, die auf eine Währung \
  lauten, die keine amtliche Währung eines Mitgliedstaats ist."

def erwg61_tauschmittel : Zitat := zitat "32023R1114" "ErwG 61"
  "Es ist besonders wichtig, Transaktionen zu bewerten, die mit vermögenswertereferenzierten \
  Token, die mit der Verwendung als Tauschmittel innerhalb eines einheitlichen Währungsraums \
  verbunden sind, abgewickelt werden, insbesondere jene, die mit der Begleichung von Schulden \
  verbunden sind, einschließlich jener im Zusammenhang mit Geschäften mit Händlern."

def erwg93_emt_psd2 : Zitat := zitat "32023R1114" "ErwG 93"
  "Je nach den genauen Merkmalen der mit der Übertragung von E-Geld-Token verbundenen \
  Dienstleistungen könnten diese Dienstleistungen unter die Begriffsbestimmung von \
  Zahlungsdiensten gemäß der Richtlinie (EU) 2015/2366 fallen. In diesen Fällen sollten diese \
  Übertragungen durch einen Rechtsträger vorgenommen werden, der zur Erbringung solcher \
  Zahlungsdienste gemäß der genannten Richtlinie zugelassen ist."

/-! ## 1. Titel III: ART-Zulassung, Kreditinstituts-Sonderpfad & Ausnahme nach Art. 16 Abs. 2 -/

/-- Schwellenwert der Art.-16-Abs.-2-Buchst.-a-Ausnahme: `5 000 000 EUR` (12-Monats-Durchschnitt). -/
def artAusnahmeSchwelleEuro : Nat := 5_000_000

/-- Mindestfrist der Vorabbenachrichtigung für Kreditinstitute nach Art. 17 Abs. 1 Buchst. b: `90` Arbeitstage. -/
def artKreditinstitutVorabfristArbeitstage : Nat := 90

/-- Sachverhalt zur Prüfung der Zulassungspflicht für das öffentliche Angebot / Handelszulassung eines ART. -/
structure ArtZulassungsSachverhalt where
  /-- Handelt es sich um den Emittenten selbst (sonst ggf. Dritter mit schriftlicher Zustimmung)? -/
  istEmittent : Bool
  /-- Falls kein Emittent: liegt schriftliche Zustimmung des Emittenten vor (Art. 16 Abs. 1 UAbs. 2)? -/
  schriftlicheZustimmungEmittent : Bool
  /-- Ist der Emittent ein zugelassenes Kreditinstitut (Sonderpfad Art. 17)? -/
  istKreditinstitut : Bool
  /-- Hat der Emittent eine Zulassung nach Art. 21 im Herkunftsmitgliedstaat? -/
  hatZulassungArt21 : Bool
  /-- Für Kreditinstitute: ist das Whitepaper nach Art. 17 Abs. 1 Buchst. a genehmigt? -/
  whitepaperGenehmigtArt17 : Bool
  /-- Für Kreditinstitute: Arbeitstage der Vorabbenachrichtigung vor erstmaliger Ausgabe (Art. 17 Abs. 1 Buchst. b). -/
  vorabbenachrichtigungArbeitstage : Nat
  /-- Höchster am Ende eines Kalendertags über 12 Monate berechneter durchschnittlicher ausstehender Wert (EUR). -/
  maxDurchschnittAusstehend12MonateEuro : Nat
  /-- Steht der Emittent mit einem Netzwerk anderer ausgenommener Emittenten in Verbindung? -/
  verbundenMitNetzwerkAusgenommener : Ergebnis
  /-- Richtet sich das Angebot ausschließlich an qualifizierte Anleger UND nur von diesen haltbar (Art. 16 Abs. 2 Buchst. b)? -/
  nurQualifizierteAnlegerUndHaltbar : Bool
deriving DecidableEq, Repr

/-- Greift eine Ausnahme von der Zulassungspflicht nach Art. 16 Abs. 2? -/
def ausnahmeArt16Abs2 (s : ArtZulassungsSachverhalt) : Ergebnis :=
  if s.nurQualifizierteAnlegerUndHaltbar then .ja
  else if s.maxDurchschnittAusstehend12MonateEuro ≤ artAusnahmeSchwelleEuro then
    ergebnisNicht s.verbundenMitNetzwerkAusgenommener
  else .nein

/-- Ergebnis der ART-Zulassungs- und Whitepaper-Prüfung nach Art. 16 und Art. 17. -/
structure ArtZulassungsErgebnis where
  /-- Ist eine Zulassung nach Art. 21 oder das Kreditinstitutsverfahren nach Art. 17 erforderlich? -/
  zulassungOderArt17Erforderlich : Ergebnis
  /-- Darf der ART auf Grundlage der angegebenen Angaben derzeit öffentlich angeboten werden? -/
  angebotZulaessig : Ergebnis
  /-- Besteht die Pflicht zur Erstellung und Übermittlung eines Kryptowerte-Whitepapers nach Art. 19?
      Hinweis: Nach Art. 16 Abs. 2 UAbs. 2 besteht diese Pflicht auch im Ausnahmefall! -/
  whitepaperPflichtArt19 : Bool
deriving DecidableEq, Repr

/-- Prüft Zulassungspflicht, Zulässigkeit und Whitepaper-Restpflicht für einen ART (Art. 16–17).
    Für Drittanbieter nach Art. 16 Abs. 1 UAbs. 2 ist neben der schriftlichen Zustimmung des
    Emittenten zugleich erforderlich, dass der Emittent selbst zugelassen oder nach Abs. 2
    ausgenommen ist (`ergebnisUnd`). -/
def pruefeArtZulassung (s : ArtZulassungsSachverhalt) : ArtZulassungsErgebnis :=
  let ausnahme := ausnahmeArt16Abs2 s
  let erfuelltRegulaer : Bool :=
    if s.istKreditinstitut then
      s.whitepaperGenehmigtArt17 &&
      s.vorabbenachrichtigungArbeitstage ≥ artKreditinstitutVorabfristArbeitstage
    else
      s.hatZulassungArt21
  let emittentZulaessig := ergebnisOder ausnahme (vonBool erfuelltRegulaer)
  if !s.istEmittent then
    { zulassungOderArt17Erforderlich := .nein
      angebotZulaessig := ergebnisUnd (vonBool s.schriftlicheZustimmungEmittent) emittentZulaessig
      whitepaperPflichtArt19 := false }
  else
    { zulassungOderArt17Erforderlich := ergebnisNicht ausnahme
      angebotZulaessig := emittentZulaessig
      whitepaperPflichtArt19 := true }

/-! ## 2. Art. 22, Art. 23 & Art. 58 Abs. 3: Tauschmittel-Berichtspflicht & Emissionsstopp -/

/-- Berichtsschwelle nach Art. 22 Abs. 1: Ausgabewert `> 100 000 000 EUR`. -/
def art22BerichtsschwelleEuro : Nat := 100_000_000

/-- Tägliche Quartalsdurchschnittsschwelle (Anzahl) nach Art. 23 Abs. 1: `1 000 000` Transaktionen. -/
def art23TransaktionsSchwelle : Nat := 1_000_000

/-- Tägliche Quartalsdurchschnittsschwelle (Wert) nach Art. 23 Abs. 1: `200 000 000 EUR`. -/
def art23WertSchwelleEuro : Nat := 200_000_000

/-- Frist zur Vorlage des Begrenzungsplans nach Art. 23 Abs. 1 Buchst. b: `40` Arbeitstage. -/
def art23PlanFristArbeitstage : Nat := 40

/-- Währungskontext eines Stablecoins zur Prüfung der Anwendbarkeit von Art. 22–23 (inkl. Art. 58 Abs. 3). -/
inductive StablecoinWaehrungsTyp where
  /-- Vermögenswertereferenzierter Token (ART — stets von Art. 22–23 erfasst). -/
  | art
  /-- E-Geld-Token auf eine amtliche Währung eines EU-Mitgliedstaats (z. B. EUR — NICHT von Art. 22–23 erfasst!). -/
  | emtAmtlicheEuWaehrung
  /-- E-Geld-Token auf eine Nicht-EU-Währung (z. B. USD — über Art. 58 Abs. 3 von Art. 22–23 erfasst!). -/
  | emtNichtEuWaehrung
deriving DecidableEq, Repr

/-- Unterliegt der Token den Tauschmittel-Vorschriften der Art. 22 und Art. 23 (i. V. m. Art. 58 Abs. 3)? -/
def unterliegtArt22Und23 : StablecoinWaehrungsTyp → Bool
  | .art => true
  | .emtNichtEuWaehrung => true
  | .emtAmtlicheEuWaehrung => false

/-- Auslegungslesart zur Sprachdivergenz in Art. 23 Abs. 1 Buchst. b (DE „unter“ / EN „below“ /
    IT „al di sotto“ / ES „por debajo“ / NL „onder“ vs. FR „ne dépassent pas“). -/
inductive LesartArt23PlanZiel where
  /-- DE/EN/IT/ES/NL („unter“ / „below“): strikt `< 1 000 000` und `< 200 000 000 EUR`. -/
  | deEnStriktUnter
  /-- FR („ne dépassent pas“): `≤ 1 000 000` und `≤ 200 000 000 EUR`. -/
  | frNichtUebersteigen
deriving DecidableEq, Repr

/-- Besteht eine gesetzliche Quartalsberichtspflicht nach Art. 22 Abs. 1 (`> 100 000 000 EUR`)? -/
def gesetzlicheBerichtspflichtArt22Abs1 (typ : StablecoinWaehrungsTyp) (ausgabewertEuro : Nat) : Bool :=
  unterliegtArt22Und23 typ && ausgabewertEuro > art22BerichtsschwelleEuro

/-- Löst Art. 23 Abs. 1 den sofortigen Emissionsstopp und die 40-Arbeitstage-Planpflicht aus?
    Alle sechs geprüften Sprachfassungen (DE, EN, FR, IT, ES, NL) verlangen kumulativ das
    Überschreiten beider täglichen Quartalsdurchschnittsschwellen (`> 1 Mio.` UND `> 200 Mio. EUR`). -/
def emissionsstoppArt23Abs1 (typ : StablecoinWaehrungsTyp)
    (durchschnTransaktionenProTag durchschnWertProTagEuro : Nat) : Bool :=
  unterliegtArt22Und23 typ &&
  durchschnTransaktionenProTag > art23TransaktionsSchwelle &&
  durchschnWertProTagEuro > art23WertSchwelleEuro

/-- Genügt ein Zielwert dem Begrenzungsplan nach Art. 23 Abs. 1 Buchst. b (DE/EN `<` vs. FR `≤`)? -/
def planZielErfuelltArt23Abs1b (lesart : LesartArt23PlanZiel)
    (zielTransaktionenProTag zielWertProTagEuro : Nat) : Bool :=
  match lesart with
  | .deEnStriktUnter =>
      zielTransaktionenProTag < art23TransaktionsSchwelle &&
      zielWertProTagEuro < art23WertSchwelleEuro
  | .frNichtUebersteigen =>
      zielTransaktionenProTag ≤ art23TransaktionsSchwelle &&
      zielWertProTagEuro ≤ art23WertSchwelleEuro

/-- Darf die zuständige Behörde nach Art. 23 Abs. 5 die Wiederaufnahme der Emission gestatten?
    Übereinstimmend in DE („weniger als“), EN („lower than“) und FR („inférieurs“) strikt `<`. -/
def wiederaufnahmeZulaessigArt23Abs5 (durchschnTransaktionenProTag durchschnWertProTagEuro : Nat) : Bool :=
  durchschnTransaktionenProTag < art23TransaktionsSchwelle &&
  durchschnWertProTagEuro < art23WertSchwelleEuro

/-! ## 3. Reservevermögen, Verwahrung, Anlage & Eigenmittel (Art. 35–38, Art. 45 Abs. 5) -/

/-- Fixer Eigenmittel-Mindestbetrag für ART-Emittenten nach Art. 35 Abs. 1 Buchst. a: `350 000 EUR`. -/
def artEigenmittelFixEuro : Nat := 350_000

/-- Höchstfrist für die Verwahrung des Reservevermögens nach Emission (Art. 37 Abs. 3): `5` Arbeitstage. -/
def reserveVerwahrfristArbeitstage : Nat := 5

/-- Gesetzliche Untergrenze für die in den EBA-RTS nach Art. 36 Abs. 4 Buchst. d festzulegende
    Mindesteinlagenquote in jeder referenzierten amtlichen Währung bei Kreditinstituten (`30 %`;
    RTS-Mandat bestätigt durch Berichtigung `32023R1114R(03)` zu Art. 45 Abs. 4 UAbs. 1). -/
def reserveMindestEinlagenProzent : Nat := 30

/-- Prüft die Eigenmittelanforderung für ART-Emittenten nach Art. 35 Abs. 1 (und Art. 45 Abs. 5:
    `3 %` statt `2 %` bei signifikantem ART) exakt ohne Ganzzahl-Rundungsverlust:
    `eigenmittel ≥ 350_000`, `100 * eigenmittel ≥ p * durchschnReserve` und `4 * eigenmittel ≥ fixeGemeinkosten`. -/
def artEigenmittelAusreichend (istSignifikant : Bool)
    (eigenmittelEuro durchschnReserveEuro fixeGemeinkostenVorjahrEuro : Nat) : Bool :=
  let prozent : Nat := if istSignifikant then 3 else 2
  eigenmittelEuro ≥ artEigenmittelFixEuro &&
  100 * eigenmittelEuro ≥ prozent * durchschnReserveEuro &&
  4 * eigenmittelEuro ≥ fixeGemeinkostenVorjahrEuro

/-- Sachverhalt zur Prüfung der Reserve-, Verwahr- und Anlagepflichten nach Art. 36–38. -/
structure ReserveKonformitaetsSachverhalt where
  /-- Rechtliche Trennung nach Art. 36 Abs. 2 (Insolvenzfestigkeit)? -/
  rechtlichGetrennt : Bool
  /-- Operative Trennung nach Art. 36 Abs. 3? -/
  operativGetrennt : Bool
  /-- Aggregierter Marktwert der Reserve (EUR) und der Inhaberansprüche (EUR) nach Art. 36 Abs. 7. -/
  reserveMarktwertEuro : Nat
  anspruecheInhaberEuro : Nat
  /-- Einlagen bei Kreditinstituten in referenzierter amtlicher Währung vs. dort referenzierter
      Betrag (gesetzliche 30-%-RTS-Untergrenze nach Art. 36 Abs. 4 Buchst. d; höhere Quoten der
      EBA-RTS bleiben vorbehalten). -/
  einlagenBeiKreditinstitutenEuro : Nat
  referenzierterWaehrungsbetragEuro : Nat
  /-- Arbeitstage zwischen Emission und Überführung in Drittverwahrung (Art. 37 Abs. 3: `≤ 5`). -/
  verwahrungNachArbeitstagen : Nat
  /-- Reserve frei von Belastungen/Verpfändungen als Finanzsicherheit (Art. 37 Abs. 1 Buchst. a)? -/
  unbelastetUndUnverpfaendet : Bool
  /-- Bei Anlage eines Teils der Reserve: ausschließlich hochliquide Finanzinstrumente mit minimalem Risiko (Art. 38 Abs. 1)? -/
  anlageHochliquideMinimalRisiko : Ergebnis
  /-- Trägt der Emittent sämtliche Gewinne und Verluste der Reserveanlage (Art. 38 Abs. 4)? -/
  emittentTraegtAnlagerisiko : Bool
deriving DecidableEq, Repr

/-- Erfüllt die Vermögenswertreserve die gesetzlichen Kernanforderungen der Art. 36–38? -/
def reserveKonformArt36Bis38 (s : ReserveKonformitaetsSachverhalt) : Ergebnis :=
  let harteKriterien : Bool :=
    s.rechtlichGetrennt &&
    s.operativGetrennt &&
    s.reserveMarktwertEuro ≥ s.anspruecheInhaberEuro &&
    100 * s.einlagenBeiKreditinstitutenEuro ≥ reserveMindestEinlagenProzent * s.referenzierterWaehrungsbetragEuro &&
    s.verwahrungNachArbeitstagen ≤ reserveVerwahrfristArbeitstage &&
    s.unbelastetUndUnverpfaendet &&
    s.emittentTraegtAnlagerisiko
  if !harteKriterien then .nein
  else s.anlageHochliquideMinimalRisiko

/-- Haftet die Verwahrstelle nach Art. 37 Abs. 10 für den Verlust eines verwahrten Finanzinstruments
    oder Kryptowerts der Vermögenswertreserve (`.ja` = Entschädigung/Rückerstattung geschuldet)?
    Exkulpation nur bei Nachweis eines äußeren, unkontrollierbaren und unvermeidbaren Ereignisses. -/
def verwahrstellenHaftungArt37Abs10 (verlustEingetreten : Bool)
    (nachweisAeusseresUnvermeidbaresEreignis : Ergebnis) : Ergebnis :=
  if !verlustEingetreten then .nein
  else ergebnisNicht nachweisAeusseresUnvermeidbaresEreignis

/-! ## 4. Unbedingtes Verzinsungsverbot (Art. 40 für ART & Art. 50 für EMT) -/

/-- Normadressat bzw. Zurechnungspfad des Verzinsungsverbots nach Art. 40 / Art. 50 Abs. 1–3. -/
inductive ZinsAdressat where
  /-- Emittent des ART (Art. 40 Abs. 1) oder EMT (Art. 50 Abs. 1). -/
  | emittent
  /-- Anbieter von Kryptowerte-Dienstleistungen / CASP im Zusammenhang mit ART oder EMT (Abs. 2). -/
  | casp
  /-- Über einen Dritten gewährter, dem Emittenten bzw. CASP zurechenbarer Vorteil (Art. 40/50 Abs. 3). -/
  | dritterZurechenbarAnEmittentOderCasp
  /-- Unabhängiger Dritter ohne Zurechnung zu Emittent oder CASP (von Art. 40/50 Abs. 1–2 nicht erfasst;
      etwaige Renditen durch Nicht-CASP bleiben ein offener Prüfkandidat). -/
  | unabhaengigerDritter
deriving DecidableEq, Repr

/-- Ausgestaltung einer Vergütung oder eines Vorteils für Token-Inhaber (Art. 40 Abs. 3 / Art. 50 Abs. 3). -/
structure ZinsPruefungSachverhalt where
  /-- Betroffener Token (ART nach Art. 40 oder EMT nach Art. 50). -/
  istArtOderEmt : Bool
  /-- Gewährender Akteur bzw. Zurechnung nach Abs. 3. -/
  adressat : ZinsAdressat
  /-- Hängt die Vergütung, der Nettoabschlag oder der sonstige Vorteil mit der Haltedauer des Tokens zusammen? -/
  zusammenhangMitHaltedauer : Ergebnis
deriving DecidableEq, Repr

/-- Verstößt die Vergütung oder der Vorteil gegen das unbedingte Verzinsungsverbot (Art. 40 / Art. 50)?
    Abs. 1–2 binden ausschließlich Emittenten und CASP; Abs. 3 erfasst auch über Dritte gewährte
    Vorteile, soweit sie dem Emittenten bzw. CASP zuzurechnen sind. Unabhängige Dritte sind nicht erfasst. -/
def verstossGegenVerzinsungsverbot (s : ZinsPruefungSachverhalt) : Ergebnis :=
  if !s.istArtOderEmt then .nein
  else
    match s.adressat with
    | .emittent | .casp | .dritterZurechenbarAnEmittentOderCasp => s.zusammenhangMitHaltedauer
    | .unabhaengigerDritter => .nein

/-! ## 5. Einstufung als signifikanter ART (Art. 43) bzw. signifikanter EMT (Art. 56) -/

/-- Schwellenwert Kriterium a (Art. 43 Abs. 1 Buchst. a): `> 10 000 000` Inhaber. -/
def signifSchwelleInhaber : Nat := 10_000_000

/-- Schwellenwert Kriterium b (Art. 43 Abs. 1 Buchst. b): `> 5 000 000 000 EUR`. -/
def signifSchwelleWertEuro : Nat := 5_000_000_000

/-- Schwellenwert Kriterium c (Art. 43 Abs. 1 Buchst. c): `> 2 500 000` Transaktionen/Tag. -/
def signifSchwelleTransaktionenProTag : Nat := 2_500_000

/-- Schwellenwert Kriterium c (Art. 43 Abs. 1 Buchst. c): `> 500 000 000 EUR`/Tag. -/
def signifSchwelleTransaktionswertProTagEuro : Nat := 500_000_000

/-- Mindestanzahl erfüllter Kriterien aus den 7 Kriterien des Art. 43 Abs. 1 (Art. 43 Abs. 2 / Art. 56 Abs. 1). -/
def signifMindestKriterien : Nat := 3

/-- Aggregierte Kennzahlen eines ART oder EMT zur Prüfung der 7 Kriterien des Art. 43 Abs. 1 (i. V. m. Art. 56 Abs. 1). -/
structure SignifikanzDatenArt43 where
  /-- a) Anzahl der Inhaber (bei mehreren Emittenten desselben Tokens aggregiert nach Art. 43 Abs. 3 / Art. 56 Abs. 2). -/
  anzahlInhaber : Nat
  /-- b) Wert der ausgegebenen Token, Marktkapitalisierung und Umfang der Vermögenswertreserve (EUR). -/
  ausgabewertEuro : Nat
  marktkapitalisierungEuro : Nat
  reserveUmfangEuro : Nat
  /-- c) Durchschnittliche Transaktionszahl und aggregierter Transaktionswert pro Tag im relevanten Zeitraum. -/
  transaktionenProTag : Nat
  transaktionswertProTagEuro : Nat
  /-- d) Ist der Emittent gemäß VO (EU) 2022/1925 (DMA) als Torwächter benannt? -/
  istDmaTorwaechter : Bool
  /-- e) Bedeutung auf internationaler Ebene einschl. Zahlungen/Überweisungen (delegierter Rechtsakt / Wertung). -/
  internationaleBedeutung : Option Bool
  /-- f) Verflechtung mit dem Finanzsystem (delegierter Rechtsakt / Wertung). -/
  verflechtungFinanzsystem : Option Bool
  /-- g) Anzahl zusätzlicher vom selben Emittenten ausgegebener ART/EMT und erbrachter CASP-Dienste. -/
  zusaetzlicheArtOderEmt : Nat
  erbrachteCaspDienste : Nat
  /-- Zeitliche Erfüllung nach Art. 43 Abs. 2 / Art. 56 Abs. 1: erster Bericht ODER mindestens zwei aufeinanderfolgende Berichte? -/
  zeitlicheBedingungErfuellt : Bool
deriving DecidableEq, Repr

/-- Wertet alle 7 Kriterien des Art. 43 Abs. 1 Buchst. a–g als Liste von `Ergebnis`-Werten aus.
    Kriterium c verlangt nach dem übereinstimmenden Wortlaut kumulativ beide Schwellen (`> 2,5 Mio.`
    UND `> 500 Mio. EUR`). -/
def bewerteSignifikanzKriterien (d : SignifikanzDatenArt43) : List Ergebnis :=
  let kritA : Ergebnis := vonBool (d.anzahlInhaber > signifSchwelleInhaber)
  let kritB : Ergebnis := vonBool
    (d.ausgabewertEuro > signifSchwelleWertEuro ||
     d.marktkapitalisierungEuro > signifSchwelleWertEuro ||
     d.reserveUmfangEuro > signifSchwelleWertEuro)
  let kritC : Ergebnis := vonBool
    (d.transaktionenProTag > signifSchwelleTransaktionenProTag &&
     d.transaktionswertProTagEuro > signifSchwelleTransaktionswertProTagEuro)
  let kritD : Ergebnis := vonBool d.istDmaTorwaechter
  let kritE : Ergebnis := vonOption d.internationaleBedeutung
  let kritF : Ergebnis := vonOption d.verflechtungFinanzsystem
  let kritG : Ergebnis := vonBool (d.zusaetzlicheArtOderEmt ≥ 1 && d.erbrachteCaspDienste ≥ 1)
  [kritA, kritB, kritC, kritD, kritE, kritF, kritG]

/-- Zählt sichere `.ja`-Kriterien. -/
def anzahlSichereJa (xs : List Ergebnis) : Nat :=
  xs.foldl (fun acc e => if e == .ja then acc + 1 else acc) 0

/-- Zählt mögliche `.ja`-Kriterien (`.ja` oder `.offen`). -/
def anzahlMoeglicheJa (xs : List Ergebnis) : Nat :=
  xs.foldl (fun acc e => if e != .nein then acc + 1 else acc) 0

/-- Muss die EBA den ART (Art. 43 Abs. 2) bzw. EMT (Art. 56 Abs. 1) als signifikant einstufen?
    Ehrliche dreiwertige Auswertung: `≥ 3` sichere Kriterien → `.ja`, `< 3` mögliche → `.nein`,
    dazwischen (wegen unbewerteter Kriterien e/f) → `.offen`. -/
def einstufungSignifikantArt43Oder56 (d : SignifikanzDatenArt43) : Ergebnis :=
  if !d.zeitlicheBedingungErfuellt then .nein
  else
    let kriterien := bewerteSignifikanzKriterien d
    if anzahlSichereJa kriterien ≥ signifMindestKriterien then .ja
    else if anzahlMoeglicheJa kriterien < signifMindestKriterien then .nein
    else .offen

/-! ## 6. Titel IV (EMT, Art. 48–49) & Cross-Act-Brücke zu `EuLawLean.PSD2` -/

/-- Vorabmitteilungsfrist für EMT-Emittenten nach Art. 48 Abs. 6: mindestens `40` Arbeitstage. -/
def emtVorabmitteilungArbeitstage : Nat := 40

/-- Emittentenkategorie zur Prüfung des Emittentenmonopols nach Art. 48 Abs. 1, 4, 5. -/
inductive EmtEmittentenStatus where
  /-- Zugelassenes Kreditinstitut (Art. 48 Abs. 1 Buchst. a). -/
  | kreditinstitut
  /-- Zugelassenes E-Geld-Institut (Art. 48 Abs. 1 Buchst. a). -/
  | eGeldInstitut
  /-- Nach Art. 9 Abs. 1 RL 2009/110/EG (EMD2) ausgenommenes E-Geld-Institut (Art. 48 Abs. 4). -/
  | emd2AusnahmeArt9Abs1
  /-- Nach Art. 1 Abs. 4–5 RL 2009/110/EG ausgenommener Emittent (Art. 48 Abs. 5: begrenztes Netz / Telekom). -/
  | emd2AusnahmeArt1Abs4Oder5
  /-- Sonstiges Unternehmen ohne Kreditinstituts- oder E-Geld-Instituts-Zulassung. -/
  | sonstigesUnternehmen
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Zulässigkeit eines öffentlichen EMT-Angebots nach Art. 48. -/
structure EmtAngebotsSachverhalt where
  emittentenStatus : EmtEmittentenStatus
  whitepaperUebermitteltUndVeroeffentlicht : Bool
  vorabmitteilungArbeitstage : Nat
  /-- Bezieht sich der EMT auf eine amtliche Währung eines EU-Mitgliedstaats (Art. 48 Abs. 2 UAbs. 2)? -/
  bezugAufEuAmtlicheWaehrung : Bool
deriving DecidableEq, Repr

/-- Ist das öffentliche Angebot des EMT nach Art. 48 zulässig (Art. 48 Abs. 1, 4–7)?
    * Nach **Art. 48 Abs. 4** (EMD2 Art. 9 Abs. 1) entfällt nur Abs. 1; die 40-Arbeitstage-Mitteilung
      nach Abs. 6 und die Whitepaper-Pflicht nach Abs. 7 bleiben bestehen!
    * Nach **Art. 48 Abs. 5** (EMD2 Art. 1 Abs. 4–5) entfällt der gesamte Titel IV mit Ausnahme von
      Abs. 7 und Art. 51 (Whitepaper-Pflicht). -/
def emtAngebotZulaessigArt48 (s : EmtAngebotsSachverhalt) : Bool :=
  match s.emittentenStatus with
  | .kreditinstitut | .eGeldInstitut =>
      s.whitepaperUebermitteltUndVeroeffentlicht &&
      s.vorabmitteilungArbeitstage ≥ emtVorabmitteilungArbeitstage
  | .emd2AusnahmeArt9Abs1 =>
      -- Art. 48 Abs. 4 schaltet nur Abs. 1 ab; Abs. 6 (40 Arbeitstage) und Abs. 7 (Whitepaper) gelten fort!
      s.whitepaperUebermitteltUndVeroeffentlicht &&
      s.vorabmitteilungArbeitstage ≥ emtVorabmitteilungArbeitstage
  | .emd2AusnahmeArt1Abs4Oder5 =>
      -- Art. 48 Abs. 5 nimmt Titel IV mit Ausnahme von Abs. 7 und Art. 51 aus.
      s.whitepaperUebermitteltUndVeroeffentlicht
  | .sonstigesUnternehmen => false

/-- Rücktauschprüfung nach Art. 49 Abs. 2–6: Besteht ein jederzeitiger, gebührenfreier Anspruch auf
    Rücktausch zum Nennwert? (Ausnahme nur im Rahmen eines Sanierungsplans nach Art. 46.) -/
def ruecktauschZumNennwertGebuehrenfreiArt49 (inhaberVerlangtRuecktausch : Bool)
    (sanierungsplanArt46Ausnahme : Bool) : Ergebnis :=
  if !inhaberVerlangtRuecktausch then .nein
  else if sanierungsplanArt46Ausnahme then .offen
  else .ja

/-! ## 7. Formale Beweise, Grenzwerte & Cross-Act-Theoreme -/

/-- Art. 16 Abs. 1–2 & Art. 17: Beidseitige Grenzbeweise (`5 000 000` vs. `5 000 001` EUR; `89` vs.
    `90` Arbeitstage für Kreditinstitute), fortbestehende Whitepaper-Restpflicht nach Art. 16 Abs. 2
    UAbs. 2 sowie Nachweis, dass ein Drittanbieter nach Art. 16 Abs. 1 UAbs. 2 mit schriftlicher
    Zustimmung eines nicht zugelassenen, nicht ausgenommenen Emittenten unzulässig bleibt. -/
theorem art16_und_17_schwellen_und_whitepaper_restpflicht :
    let art5Mio : ArtZulassungsSachverhalt :=
      { istEmittent := true
        schriftlicheZustimmungEmittent := false
        istKreditinstitut := false
        hatZulassungArt21 := false
        whitepaperGenehmigtArt17 := false
        vorabbenachrichtigungArbeitstage := 0
        maxDurchschnittAusstehend12MonateEuro := 5_000_000
        verbundenMitNetzwerkAusgenommener := .nein
        nurQualifizierteAnlegerUndHaltbar := false }
    let art5Mio1 := { art5Mio with maxDurchschnittAusstehend12MonateEuro := 5_000_001 }
    let ki89 := { art5Mio1 with
        istKreditinstitut := true, whitepaperGenehmigtArt17 := true, vorabbenachrichtigungArbeitstage := 89 }
    let ki90 := { ki89 with vorabbenachrichtigungArbeitstage := 90 }
    let dritterUnzulaessigerEmittent :=
      { art5Mio with
        istEmittent := false
        schriftlicheZustimmungEmittent := true
        maxDurchschnittAusstehend12MonateEuro := 999_000_000 }
    let dritterZugelassenerEmittent := { dritterUnzulaessigerEmittent with hatZulassungArt21 := true }
    (pruefeArtZulassung art5Mio).zulassungOderArt17Erforderlich = .nein ∧
    (pruefeArtZulassung art5Mio).whitepaperPflichtArt19 = true ∧
    (pruefeArtZulassung art5Mio1).zulassungOderArt17Erforderlich = .ja ∧
    (pruefeArtZulassung art5Mio1).angebotZulaessig = .nein ∧
    (pruefeArtZulassung ki89).angebotZulaessig = .nein ∧
    (pruefeArtZulassung ki90).angebotZulaessig = .ja ∧
    (pruefeArtZulassung dritterUnzulaessigerEmittent).angebotZulaessig = .nein ∧
    (pruefeArtZulassung dritterZugelassenerEmittent).angebotZulaessig = .ja ∧
    (pruefeArtZulassung { art5Mio with verbundenMitNetzwerkAusgenommener := .offen }).angebotZulaessig = .offen := by
  decide

/-- Art. 23 Abs. 1 & Abs. 5 (Kumulatives „UND“, Hysterese-Band & Sprachdivergenz DE/EN/IT/ES/NL vs. FR):
    1. Nach dem übereinstimmenden Wortlaut aller sechs geprüften Amtssprachen lösen `500 000`
       Transaktionen im Gesamtwert von `500 000 000 EUR`/Tag (2,5-fache Wertschwelle) keinen
       Emissionsstopp aus, sperren nach einem Stopp aber zugleich die Wiederaufnahme nach Abs. 5.
    2. Auch auf der Gleichheitskante `(1 000 000, 200 000 000)` greift Abs. 1 (`>`) nicht, während
       Abs. 5 (`<`) die Wiederaufnahme erst unterhalb beider Schwellen (`999 999`, `199 999 999`) erlaubt.
    3. In Art. 23 Abs. 1 Buchst. b weichen DE/EN/IT/ES/NL (`<`) und FR (`≤`) exakt bei
       `(1 000 000, 200 000 000)` ab.
    4. Nach Art. 58 Abs. 3 gilt Art. 23 für USD-EMT (`.emtNichtEuWaehrung`), nicht aber für EUR-EMT. -/
theorem art23_kumulativ_hysterese_und_sprachdivergenz :
    emissionsstoppArt23Abs1 .art 500_000 500_000_000 = false ∧
    wiederaufnahmeZulaessigArt23Abs5 500_000 500_000_000 = false ∧
    emissionsstoppArt23Abs1 .art 1_000_000 200_000_000 = false ∧
    emissionsstoppArt23Abs1 .art 1_000_001 200_000_001 = true ∧
    wiederaufnahmeZulaessigArt23Abs5 1_000_000 200_000_000 = false ∧
    wiederaufnahmeZulaessigArt23Abs5 999_999 199_999_999 = true ∧
    planZielErfuelltArt23Abs1b .deEnStriktUnter 1_000_000 200_000_000 = false ∧
    planZielErfuelltArt23Abs1b .frNichtUebersteigen 1_000_000 200_000_000 = true ∧
    emissionsstoppArt23Abs1 .emtNichtEuWaehrung 1_000_001 200_000_001 = true ∧
    emissionsstoppArt23Abs1 .emtAmtlicheEuWaehrung 1_000_001 200_000_001 = false := by
  decide

/-- Art. 23 Abs. 1 & Abs. 5 (Allgemeines Hysterese-Band inkl. Gegenband und Gleichheitskante):
    Für jeden Wert mit genau einer überschrittenen Schwelle (`n > 1 Mio. ∧ v ≤ 200 Mio.` sowie das
    Gegenband `n ≤ 1 Mio. ∧ v > 200 Mio.`) und auf der Gleichheitskante (`n = 1 Mio.` oder
    `v = 200 Mio.` ohne Überschreitung der anderen Schwelle) gilt gleichzeitig:
    * Art. 23 Abs. 1 löst keinen Emissionsstopp aus (`false`), und
    * Art. 23 Abs. 5 sperrt nach einem vorausgegangenen Stopp die Wiederaufnahme (`false`).
    Es liegt kein Deadlock vor, weil die Wiederaufnahme nach Unterschreiten beider Schwellen
    möglich bleibt (`wiederaufnahmeZulaessigArt23Abs5 999_999 199_999_999 = true`). -/
theorem art23_hysterese_band (typ : StablecoinWaehrungsTyp) (n v : Nat) :
    ((n > art23TransaktionsSchwelle ∧ v ≤ art23WertSchwelleEuro) →
      emissionsstoppArt23Abs1 typ n v = false ∧ wiederaufnahmeZulaessigArt23Abs5 n v = false) ∧
    ((n ≤ art23TransaktionsSchwelle ∧ v > art23WertSchwelleEuro) →
      emissionsstoppArt23Abs1 typ n v = false ∧ wiederaufnahmeZulaessigArt23Abs5 n v = false) ∧
    ((n ≤ art23TransaktionsSchwelle ∧ v ≤ art23WertSchwelleEuro ∧
      (n = art23TransaktionsSchwelle ∨ v = art23WertSchwelleEuro)) →
      emissionsstoppArt23Abs1 typ n v = false ∧ wiederaufnahmeZulaessigArt23Abs5 n v = false) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro ⟨hn, hv⟩
    simp [emissionsstoppArt23Abs1, wiederaufnahmeZulaessigArt23Abs5]
    omega
  · rintro ⟨hn, hv⟩
    simp [emissionsstoppArt23Abs1, wiederaufnahmeZulaessigArt23Abs5]
    omega
  · rintro ⟨hn, hv, hEq⟩
    simp [emissionsstoppArt23Abs1, wiederaufnahmeZulaessigArt23Abs5]
    omega

/-- Art. 22 Abs. 1: Beidseitiger Grenzbeweis der Berichtsschwelle (`100 000 000` vs. `100 000 001` EUR). -/
theorem art22_abs1_berichtsschwelle_grenze :
    gesetzlicheBerichtspflichtArt22Abs1 .art 100_000_000 = false ∧
    gesetzlicheBerichtspflichtArt22Abs1 .art 100_000_001 = true ∧
    gesetzlicheBerichtspflichtArt22Abs1 .emtAmtlicheEuWaehrung 500_000_000 = false := by
  decide

/-- Art. 35 Abs. 1 & Art. 45 Abs. 5: Eigenmittel-Grenzbeweise für reguläre (`2 %`) und signifikante
    (`3 %`) ART-Emittenten (Kipppunkt `2 %` bei `17 500 000` vs. `17 500 001 EUR` Reserve,
    Kipppunkt `3 %` bei `11 666 666` vs. `11 666 667 EUR` Reserve). -/
theorem art35_und_45_eigenmittel_grenzen :
    artEigenmittelAusreichend false 350_000 17_500_000 1_400_000 = true ∧
    artEigenmittelAusreichend false 349_999 17_500_000 1_400_000 = false ∧
    artEigenmittelAusreichend false 350_000 17_500_001 1_400_000 = false ∧
    artEigenmittelAusreichend true 350_000 11_666_666 1_400_000 = true ∧
    artEigenmittelAusreichend true 350_000 11_666_667 1_400_000 = false ∧
    artEigenmittelAusreichend true 525_000 17_500_000 1_400_000 = true ∧
    artEigenmittelAusreichend true 524_999 17_500_000 1_400_000 = false := by
  decide

/-- Art. 36–38: Beidseitige Reserve- und Verwahrungsgrenzen (`30 %` gesetzliche RTS-Mindestquote,
    `5` vs. `6` Arbeitstage Verwahrfrist, und `.offen` bei offener Hochliquiditätswertung). -/
theorem art36_bis_38_reserve_grenzen :
    let ok : ReserveKonformitaetsSachverhalt :=
      { rechtlichGetrennt := true
        operativGetrennt := true
        reserveMarktwertEuro := 10_000_000
        anspruecheInhaberEuro := 10_000_000
        einlagenBeiKreditinstitutenEuro := 3_000_000
        referenzierterWaehrungsbetragEuro := 10_000_000
        verwahrungNachArbeitstagen := 5
        unbelastetUndUnverpfaendet := true
        anlageHochliquideMinimalRisiko := .ja
        emittentTraegtAnlagerisiko := true }
    reserveKonformArt36Bis38 ok = .ja ∧
    reserveKonformArt36Bis38 { ok with einlagenBeiKreditinstitutenEuro := 2_999_999 } = .nein ∧
    reserveKonformArt36Bis38 { ok with verwahrungNachArbeitstagen := 6 } = .nein ∧
    reserveKonformArt36Bis38 { ok with anlageHochliquideMinimalRisiko := .offen } = .offen ∧
    verwahrstellenHaftungArt37Abs10 true .nein = .ja ∧
    verwahrstellenHaftungArt37Abs10 true .ja = .nein ∧
    verwahrstellenHaftungArt37Abs10 true .offen = .offen := by
  decide

/-- Art. 40 & Art. 50: Das Verzinsungsverbot bindet Emittenten und CASP (einschließlich ihnen
    zurechenbarer, über Dritte gewährter Haltedauer-Vorteile nach Abs. 3), nicht aber unabhängige
    Dritte und nicht rein zeitunabhängige Vorteile. -/
theorem art40_und_50_verzinsungsverbot_umgehung :
    verstossGegenVerzinsungsverbot ⟨true, .emittent, .ja⟩ = .ja ∧
    verstossGegenVerzinsungsverbot ⟨true, .casp, .ja⟩ = .ja ∧
    verstossGegenVerzinsungsverbot ⟨true, .dritterZurechenbarAnEmittentOderCasp, .ja⟩ = .ja ∧
    verstossGegenVerzinsungsverbot ⟨true, .unabhaengigerDritter, .ja⟩ = .nein ∧
    verstossGegenVerzinsungsverbot ⟨true, .emittent, .nein⟩ = .nein ∧
    verstossGegenVerzinsungsverbot ⟨true, .casp, .offen⟩ = .offen := by
  decide

/-- Art. 43 & Art. 56: Signifikanz-Grenzbeweise (`≥ 3` aus 7 Kriterien, exakte Kanten bei
    `10 Mio.` Inhabern, `5 Mrd. EUR` Reserve, `2,5 Mio.` Transaktionen / `500 Mio. EUR` und
    dreiwertige `.offen`-Wertung bei 2 sicheren + 1 offenem Kriterium). -/
theorem art43_und_56_signifikanz_grenzen :
    let dreiSicher : SignifikanzDatenArt43 :=
      { anzahlInhaber := 10_000_001
        ausgabewertEuro := 5_000_000_001
        marktkapitalisierungEuro := 0
        reserveUmfangEuro := 0
        transaktionenProTag := 2_500_001
        transaktionswertProTagEuro := 500_000_001
        istDmaTorwaechter := false
        internationaleBedeutung := some false
        verflechtungFinanzsystem := some false
        zusaetzlicheArtOderEmt := 0
        erbrachteCaspDienste := 0
        zeitlicheBedingungErfuellt := true }
    let exaktKante := { dreiSicher with anzahlInhaber := 10_000_000 }
    let zweiSicherEineOffen := { exaktKante with internationaleBedeutung := none }
    einstufungSignifikantArt43Oder56 dreiSicher = .ja ∧
    einstufungSignifikantArt43Oder56 exaktKante = .nein ∧
    einstufungSignifikantArt43Oder56 zweiSicherEineOffen = .offen ∧
    einstufungSignifikantArt43Oder56 { dreiSicher with zeitlicheBedingungErfuellt := false } = .nein := by
  decide

/-- Art. 48–49 (EMT-Emittentenmonopol, 40-Arbeitstage-Mitteilung auch bei Art. 48 Abs. 4 vs.
    Titel-IV-Ausnahme bei Art. 48 Abs. 5, Rücktausch zum Nennwert und PSD2-E-Geld-Institut-Status). -/
theorem art48_und_49_emt_grenzen :
    emtAngebotZulaessigArt48 ⟨.eGeldInstitut, true, 39, true⟩ = false ∧
    emtAngebotZulaessigArt48 ⟨.eGeldInstitut, true, 40, true⟩ = true ∧
    emtAngebotZulaessigArt48 ⟨.sonstigesUnternehmen, true, 40, true⟩ = false ∧
    emtAngebotZulaessigArt48 ⟨.emd2AusnahmeArt9Abs1, false, 40, true⟩ = false ∧
    emtAngebotZulaessigArt48 ⟨.emd2AusnahmeArt9Abs1, true, 0, true⟩ = false ∧
    emtAngebotZulaessigArt48 ⟨.emd2AusnahmeArt9Abs1, true, 40, true⟩ = true ∧
    emtAngebotZulaessigArt48 ⟨.emd2AusnahmeArt1Abs4Oder5, true, 0, true⟩ = true ∧
    ruecktauschZumNennwertGebuehrenfreiArt49 true false = .ja ∧
    EuLawLean.PSD2.istZahlungsdienstleister .egeldInstitut = true := by
  decide

/-- Art. 143 Abs. 4–5 i. V. m. Art. 48 Abs. 1 & Art. 149 Abs. 3 (Fehlender Bestandsschutz für
    EMT-Emittenten ohne KI/EMI-Zulassung ab dem `30. 6. 2024`):
    Beide Titel III (ART) und Titel IV (EMT) gelten ab dem `30. 6. 2024`. Während vor dem Stichtag
    tätige ART-Emittenten bei Antragstellung vor dem `30. 7. 2024` Bestandsschutz nach Art. 143
    Abs. 4–5 genießen (`true`), ist einem sonstigen Unternehmen ohne Kreditinstituts- oder
    E-Geld-Instituts-Zulassung jedes öffentliche EMT-Angebot nach Art. 48 Abs. 1 unabhängig von
    Whitepaper und Vorabmitteilung versperrt (`false`), da Art. 143 für EMT keine Übergangsfrist
    vorsieht. -/
theorem art143_emt_ohne_bestandsschutz (wp : Bool) (vorab : Nat) (eu : Bool) :
    micaTitelZeitlichAnwendbar .titelIII 20240630 = true ∧
    micaTitelZeitlichAnwendbar .titelIV 20240630 = true ∧
    artGrandfatheringZulaessig ⟨true, some 20240729, false⟩ = true ∧
    artGrandfatheringZulaessig ⟨true, some 20240730, false⟩ = false ∧
    emtAngebotZulaessigArt48 ⟨.sonstigesUnternehmen, wp, vorab, eu⟩ = false := by
  simp [micaTitelZeitlichAnwendbar, geltungsbeginnTitel, geltungsbeginnArtEmtDatum,
    artGrandfatheringZulaessig, artGrandfatheringFristDatum, emtAngebotZulaessigArt48]

end EuLawLean.MiCA
