import EuLawLean.MiCA.ArtEmtUndReserven
import EuLawLean.DORA.GeltungUndVerhaeltnismaessigkeit
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen
import EuLawLean.DSGVO.HaftungUndBussgeld

/-!
# MiCA: CASP-Zulassung, Reverse Solicitation, Eigenmittel, DORA-Brücke, Verwahrung, Marktmissbrauch und Sanktionen (Art. 59–61, 67–68, 70, 72, 75, 86–92, 111 und Anhang IV VO (EU) 2023/1114)

Rechtsakt: Verordnung (EU) 2023/1114 (MiCA), konsolidierte Fassung vom 9. 1. 2024
(`02023R1114-20240109`, einschließlich Berichtigung `32023R1114R(03)` ABl. L 2024/90275 vom
2. 5. 2024 zu Art. 92 Abs. 2 und Art. 111 Abs. 1 UAbs. 3 sowie Berichtigung `32023R1114R(04)`
ABl. L 2024/90658 vom 30. 10. 2024), Erwägungsgründe aus Erstfassung `32023R1114` (ErwG 75, 95)
sowie DORA (`EuLawLean.DORA.GeltungUndVerhaeltnismaessigkeit`), Verbandsklagen-RL
(`EuLawLean.Verbandsklagen.GeltungUndEinrichtungen`) und DSGVO
(`EuLawLean.DSGVO.HaftungUndBussgeld`).

Text-, Sprach- und Systembefunde im konsolidierten Normtext (`02023R1114-20240109`):
* **Art. 67 Abs. 2 (Schwere Übersetzungsabweichung in DE und FR vs. EN):**
  Die englische Fassung erfasst neu gegründete CASP im ersten Geschäftsjahr („Crypto-asset service
  providers that **have not been in business for one year** from the date on which they began
  providing services“ → Tätigkeitsdauer `< 12` Monate). Sowohl die deutsche Fassung („die ab dem
  Datum, zu dem sie mit der Erbringung der Dienstleistungen begonnen haben, **ein Jahr lang nicht
  tätig gewesen sind**“) als auch die französische Fassung („qui **sont restés sans activité
  pendant un an** à compter de la date à laquelle ils ont commencé à fournir leurs services“)
  verkehren dies wörtlich in eine einjährige *Untätigkeit* seit Tätigkeitsbeginn! Modelliert über
  `LesartArt67Abs2`.
* **Art. 68 Abs. 7–8 vs. DORA Art. 64 & Art. 2 Abs. 1 Buchst. f (Zeitversatz & sachliche Lücke):**
  MiCA-Titel III/IV gelten ab `30. 6. 2024`, Titel V ab `30. 12. 2024` (Art. 149 Abs. 2–3),
  während DORA nach Art. 64 VO (EU) 2022/2554 (`EuLawLean.DORA.geltungsbeginnDatum`) erst ab dem
  **17. Januar 2025** (`20250117`) gilt — es bestand somit eine 18-tägige zeitliche Lücke für
  CASP (`20241230`–`20250116`) und eine über sechsmonatige Lücke für ART-Emittenten
  (`20240630`–`20250116`), obwohl Art. 68 Abs. 7–8 und Art. 34 Abs. 10–11 bereits auf DORA
  verwiesen. Sachlich fallen zudem nach Art. 16 Abs. 2 ausgenommene ART-Emittenten und reine
  Titel-II-Anbieter nicht unter Art. 2 Abs. 1 Buchst. f DORA.
* **Art. 60 Abs. 3 & Abs. 4 (Asymmetrische Lücken im Notifizierungsprivileg):**
  Wertpapierfirmen (Art. 60 Abs. 3 Buchst. a–h) können über Notifizierung sämtliche MiFID-II-
  äquivalenten Dienste abdecken, **nicht jedoch** Transferdienstleistungen für Kryptowerte (Art. 3
  Abs. 1 Nr. 16 Buchst. j). E-Geld-Institute (Art. 60 Abs. 4) sind nur für **selbst ausgegebene**
  EMT privilegiert. Zudem bezeichnet Art. 59 Abs. 1 Buchst. b DE den Marktbetreiber fehlerhaft als
  „Marktteilnehmer“ (EN „market operator“, FR „opérateur de marché“; Art. 60 Abs. 6 DE korrekt
  „Marktbetreiber“).
* **Art. 61 Abs. 1 Satz 1 (DE-Syntaktische Sinnentstellung bei Reverse Solicitation):**
  Die deutsche Fassung formuliert grammatikalisch schief, der Kunde beginne „damit, eine
  Kryptowerte-Dienstleistung zu erbringen“ (EN „initiates … the provision of a crypto-asset service
  … by a third-country firm“, FR „lance … la fourniture d'un service … par une entreprise d'un pays
  tiers“). Materiell maßgeblich ist das ausschließlich eigene Betreiben des Kunden ohne jede
  Akquise, Werbung oder Umgehungsklausel (UAbs. 2–3) und ohne Vermarktung neuer Arten (Abs. 2).
* **Art. 86 Abs. 1 (Marktmissbrauchs-Schutzlücke für nicht zugelassene Primärangebote):**
  Titel VI (Art. 86–92) erfasst ausschließlich Kryptowerte, die zum Handel auf einer
  Handelsplattform zugelassen sind oder deren Zulassung zum Handel beantragt wurde (dann auch OTC
  und weltweit nach Abs. 2–3). Öffentlich angebotene Titel-II-Token ohne Handelszulassungsantrag
  und rein außerbörslich gehandelte Token fallen vollständig aus dem MiCA-Marktmissbrauchsregime!
* **Art. 111 Abs. 1 UAbs. 2 vs. UAbs. 3 (Stichtagsbruch nach Berichtigung `32023R1114R(03)`) &
  Art. 111 Abs. 3 vs. DSGVO Art. 83:**
  Berichtigung `32023R1114R(03)` verschob die Mitteilungsfrist der Mitgliedstaaten in Art. 111
  Abs. 1 UAbs. 3 auf den `30. Juni 2025`, beließ aber den Stichtag für das nationale
  Strafrechts-Opt-out in UAbs. 2 beim `30. Juni 2024` (sechs Monate vor Geltungsbeginn von
  Titel II, V und VI!). Zudem normiert Art. 111 *Mindest*-Höchstbeträge (nationale Verschärfung
  nach Abs. 6 zulässig), während Art. 83 DSGVO unmittelbar unionsweit einheitliche Obergrenzen
  setzt.
* **Cross-Act-Lücke Verbandsklagen-RL (`02020L1828-20260802`):**
  VO (EU) 2023/1114 (MiCA) ist **nicht** in Anhang I der Verbandsklagen-RL (EU) 2020/1828
  aufgenommen worden; unionsweite Verbraucher-Verbandsklagen greifen daher nur über flankierende
  Anhang-I-Rechtsakte (z. B. UGP-RL Nr. `(14)`, VRRL Nr. `(37)`, DSGVO Nr. `(56)`) oder nationale
  Ausdehnung nach ErwG 18 Verbandsklagen-RL.
* **Redaktionelle Amtsblatt-Versehen (DE, wirkungslos):** Art. 70 Abs. 2 („Eigentumsechte“ statt
  „Eigentumsrechte“), Art. 111 Abs. 5 Buchst. h („ja nach Fall“ statt „je nach Fall“), Art. 59
  Abs. 1 („Eine Person, darf“).

Lesarten:
* `LesartArt67Abs2`:
  - `enNeugruendungUnter1Jahr`: Maßgebliche englische (und systematische) Lesart — CASP, die seit
    Beginn der Dienstleistungserbringung noch kein volles Jahr (`< 12` Monate) geschäftstätig sind,
    nutzen ihre projizierten fixen Gemeinkosten für die ersten 12 Monate.
  - `deFrWortlautUntaetig1Jahr`: Wörtliche DE/FR-Fassung („ein Jahr lang nicht tätig gewesen sind“ /
    „restés sans activité pendant un an“), die neu gegründete, aktiv tätige CASP im ersten Jahr
    wortlautwidrig ausschließt.

Modelliert:
* **Art. 3 Abs. 1 Nr. 16, Art. 59 & Art. 60:** Alle 10 Kryptowerte-Dienstleistungen,
  Zulassungspflicht und Unions-Substanzanforderungen (Sitz, tatsächliche Geschäftsführung,
  mindestens ein in der Union ansässiger Geschäftsführer), Notifizierungsprivilegien aller 6
  Finanzunternehmensgruppen (`≥ 40` Arbeitstage Vorabmitteilung) mit exaktem Dienstumfang.
* **Art. 61 (Drittlandsfirmen & Reverse Solicitation):** Strenge Initiative-Prüfung,
  Akquiseverbot ungeachtet abweichender Vertragsklauseln und Disclaimer (Abs. 1 UAbs. 2–3),
  Verbot der Vermarktung neuer Arten von Kryptowerten oder Diensten (Abs. 2) sowie
  Konzernvorbehalt.
* **Art. 67 & Anhang IV (Aufsichtsrechtliche Eigenmittel):** Exakte 3-Klassen-Zuordnung
  (`50 000` / `125 000` / `150 000 EUR`), Maximumregel mit `1/4` der fixen Gemeinkosten ohne
  Rundungsverlust (`4 * betrag ≥ gemeinkosten`), Versicherungsalternative (Abs. 4–5: `≥ 1` Jahr
  Laufzeit, `≥ 90` Tage Kündigungsfrist) sowie `LesartArt67Abs2`.
* **Art. 68 Abs. 7–8 & Cross-Act-Brücke zu `EuLawLean.DORA`:** Zuordnung der MiCA-Akteure zu
  `EuLawLean.DORA.FinanzunternehmenKategorie`, Nachweis der 18-tägigen bzw. 6,5-monatigen
  Zeitlücke vor dem `17. 1. 2025` und der sachlichen Lücke für Art.-16-Abs.-2-ART-Emittenten.
* **Art. 70, Art. 72 & Art. 75 (Verwahrung, Trennung & Interessenkonflikte):** Kundengeldtrennung
  bis Ende des nächsten Werktags (`≤ 1` Werktag, ohne EMT, Ausnahme für KI/PI/EMI), rechtliche,
  operative und On-Chain-Trennung, Marktwert-Haftung mit Exkulpation bei DLT-externen Ereignissen,
  Unterverwahrung nur bei Art.-59-CASP sowie jährliche Interessenkonflikt-Überprüfung (`≤ 12` Mon.).
* **Art. 86–92 (Marktmissbrauch):** Anwendungsbereich (Handelszulassung oder -antrag, OTC und
  Drittländer), Offenlegungspflicht mit 5-Jahres-Bereithaltung und kumulativen Aufschubkriterien
  (Art. 88), Verbote von Insiderhandel (Art. 89), unrechtmäßiger Offenlegung (Art. 90) und
  Marktmanipulation (Art. 91) sowie Verdachtsmeldepflicht (Art. 92).
* **Art. 111 & Cross-Act-Brücken zu `EuLawLean.DSGVO` und `EuLawLean.Verbandsklagen`:**
  Vollständige Mindest-Höchstbetrags-Matrix für natürliche und juristische Personen über alle
  Titel (II: `5 Mio./3 %`, III–IV: `5 Mio./12,5 %`, V: `5 Mio./5 %`, Art. 88: `2,5 Mio./2 %`,
  Art. 89–92: `15 Mio./15 %`; nat. Pers. `700 000` / `1 000 000` / `5 000 000 EUR`; `2×` bzw. `3×`
  Gewinnabschöpfung), exakte Umsatz-Kipppunkte ohne Rundungsverlust, Vergleich mit Art. 83 DSGVO
  sowie Anhang-I-Status in der Verbandsklagen-RL.

Nicht modelliert:
* Einzelne Zulassungsunterlagen und Verfahrensfristen der Behörden (Art. 62–63),
  Passporting-Verfahren (Art. 65), Inhaberkontrollverfahren (Art. 83–84) sowie
  dienstleistungsspezifische Wohlverhaltensregeln der Art. 76–82.
* Konkrete nationale Straf- und Bußgeldumsetzungen nach Art. 111 Abs. 1 UAbs. 2 und Abs. 6.
-/

namespace EuLawLean.MiCA

open EuLawLean

/-! ## Wörtliche Zitate (`02023R1114-20240109` & `32023R1114`) -/

def art3_1_nr16 : Zitat := zitat "02023R1114-20240109" "Art. 3 Abs. 1 Nr. 16"
  "a) Verwahrung und Verwaltung von Kryptowerten für Kunden; b) Betrieb einer Handelsplattform \
  für Kryptowerte; c) Tausch von Kryptowerten gegen einen Geldbetrag; d) Tausch von Kryptowerten \
  gegen andere Kryptowerte; e) Ausführung von Aufträgen über Kryptowerte für Kunden; f) \
  Platzierung von Kryptowerten; g) Annahme und Übermittlung von Aufträgen über Kryptowerte für \
  Kunden; h) Beratung zu Kryptowerten; i) Portfolioverwaltung von Kryptowerten; j) Erbringung \
  von Transferdienstleistungen für Kryptowerte für Kunden;"

def art59_1_2 : Zitat := zitat "02023R1114-20240109" "Art. 59 Abs. 1–2"
  "(1) Eine Person, darf in der Union Kryptowerte-Dienstleistungen nicht anbieten, sofern diese \
  Person nicht a) eine juristische Person oder ein anderes Unternehmen ist, die bzw. das gemäß \
  Artikel 63 als Anbieter von Kryptowerte-Dienstleistungen zugelassen wurde, oder b) ein \
  Kreditinstitut, ein Zentralverwahrer, eine Wertpapierfirma, ein Marktteilnehmer, ein \
  E-Geld-Institut, eine OGAW-Verwaltungsgesellschaft oder ein Verwalter alternativer \
  Investmentfonds ist, dem bzw. der es gemäß Artikel 60 gestattet ist, \
  Kryptowerte-Dienstleistungen zu erbringen. (2) Anbieter von Kryptowerte-Dienstleistungen, die \
  nach Artikel 63 zugelassen wurden, müssen einen Sitz in einem Mitgliedstaat haben, in dem sie \
  zumindest einen Teil ihrer Kryptowerte-Dienstleistungsgeschäfte ausführen. Sie müssen ihren Ort \
  der tatsächlichen Geschäftsführung in der Union haben, und mindestens einer der Geschäftsführer \
  muss in der Union ansässig sein."

def art60_1_bis_4 : Zitat := zitat "02023R1114-20240109" "Art. 60 Abs. 1–4"
  "(1) Ein Kreditinstitut darf Kryptowerte-Dienstleistungen erbringen, wenn es der zuständigen \
  Behörde seines Herkunftsmitgliedstaats spätestens 40 Arbeitstage vor der erstmaligen Erbringung \
  dieser Dienstleistungen die in Absatz 7 genannten Informationen übermittelt."

def art60_4_emi : Zitat := zitat "02023R1114-20240109" "Art. 60 Abs. 4"
  "Ein gemäß der Richtlinie 2009/110/EG zugelassenes E-Geld-Institut darf im Hinblick auf die von \
  ihm ausgegebenen E-Geld-Token die Verwahrung und Verwaltung von Kryptowerten im Namen von \
  Kunden und Transferdienstleistungen für Kryptowerte im Namen von Kunden erbringen, wenn es der \
  zuständigen Behörde des Herkunftsmitgliedstaats spätestens 40 Arbeitstage vor der erstmaligen \
  Erbringung dieser Dienstleistungen die in Absatz 7 des vorliegenden Artikels genannten \
  Informationen übermittelt."

def art60_6_marktbetreiber : Zitat := zitat "02023R1114-20240109" "Art. 60 Abs. 6"
  "Ein gemäß der Richtlinie 2014/65/EU zugelassener Marktbetreiber darf eine Handelsplattform für \
  Kryptowerte betreiben, wenn er der zuständigen Behörde des Herkunftsmitgliedstaats spätestens \
  40 Arbeitstage vor der erstmaligen Erbringung dieser Dienstleistung die in Absatz 7 des \
  vorliegenden Artikels genannten Informationen übermittelt."

def art61_1_2 : Zitat := zitat "02023R1114-20240109" "Art. 61 Abs. 1–2"
  "(1) Beginnt ein Kunde, der in der Union ansässig oder niedergelassen ist, auf ausschließlich \
  eigenes Betreiben durch ein Unternehmen aus einem Drittland damit, eine \
  Kryptowerte-Dienstleistung zu erbringen oder eine Tätigkeit im Zusammenhang mit Kryptowerten \
  auszuüben, so gilt die Anforderung einer Zulassung nach Artikel 59 nicht für die Erbringung \
  dieser Kryptowerte-Dienstleistung oder die Ausübung dieser Tätigkeit für diesen Kunden und auch \
  nicht für Beziehungen, die in direktem Zusammenhang mit der Erbringung dieser \
  Kryptowerte-Dienstleistung oder der Ausübung dieser Tätigkeit stehen. Unbeschadet \
  konzerninterner Beziehungen gilt unabhängig von den für die Akquise, die Absatzförderung oder \
  die Werbung in der Union verwendeten Kommunikationsmitteln eine Dienstleistung nicht als auf \
  ausschließlich eigenes Betreiben des Kunden erbrachte Dienstleistung, wenn ein Unternehmen aus \
  einem Drittland, auch über einen Rechtsträger, der in seinem Namen handelt oder enge \
  Beziehungen zu diesem Unternehmen aus einem Drittland oder einer anderen im Namen dieses \
  Rechtsträgers handelnden Person unterhält, Kunden oder potenzielle Kunden in der Union \
  akquiriert. Unterabsatz 2 gilt unbeschadet etwaiger Vertrags- oder Ausschlussklauseln, die \
  etwas anderes besagen, darunter auch etwaige Vertrags- oder Ausschlussklauseln, wonach die \
  Erbringung von Dienstleistungen durch ein Unternehmen aus einem Drittland als auf \
  ausschließlich eigenes Betreiben des Kunden erbrachte Dienstleistung gilt. (2) Ein in Absatz 1 \
  genanntes Ersuchen eines Kunden auf ausschließlich eigenes Betreiben berechtigt ein Unternehmen \
  aus einem Drittland nicht, diesem Kunden neue Arten von Kryptowerten oder \
  Kryptowerte-Dienstleistungen zu vermarkten."

def art67_1_2 : Zitat := zitat "02023R1114-20240109" "Art. 67 Abs. 1–2"
  "(1) Die Anbieter von Kryptowerte-Dienstleistungen verfügen jederzeit über prudentielle \
  aufsichtsrechtliche Sicherheitsvorkehrungen in Höhe eines Betrags, der mindestens dem höheren \
  der folgenden Beträge entspricht: a) dem Betrag der in Anhang IV aufgeführten permanenten \
  Mindestkapitalanforderungen entsprechend der Art der erbrachten Kryptowerte-Dienstleistungen; \
  b) einem Viertel der jährlich neu berechneten fixen Gemeinkosten des Vorjahres. (2) Anbieter \
  von Kryptowerte-Dienstleistungen, die ab dem Datum, zu dem sie mit der Erbringung der \
  Dienstleistungen begonnen haben, ein Jahr lang nicht tätig gewesen sind, verwenden für die \
  Berechnung gemäß Absatz 1 Buchstabe b die projizierten fixen Gemeinkosten aus ihren Prognosen \
  für die ersten zwölf Monate der Erbringung der Dienstleistungen, die sie mit ihrem \
  Zulassungsantrag vorgelegt haben."

def art67_4_5 : Zitat := zitat "02023R1114-20240109" "Art. 67 Abs. 4–5"
  "(4) Die in Absatz 1 genannten prudentiellen aufsichtsrechtlichen Sicherheitsvorkehrungen können \
  wie folgt oder in einer Kombination daraus getroffen werden: a) in Form von Eigenmitteln, \
  bestehend aus den in den Artikeln 26 bis 30 der Verordnung (EU) Nr. 575/2013 genannten Posten \
  und Instrumenten des harten Kernkapitals nach vollständiger Anwendung der Abzüge gemäß Artikel \
  36 der genannten Verordnung und ohne Anwendung der Schwellenwerte für Ausnahmen gemäß den \
  Artikeln 46 und 48 der genannten Verordnung; b) in Form einer Versicherungspolice für die \
  Gebiete der Union, in denen Kryptowerte-Dienstleistungen erbracht werden, oder in Form einer \
  vergleichbaren Garantie. (5) Die in Absatz 4 Buchstabe b genannte Versicherungspolice wird auf \
  der Website des Anbieters von Kryptowerte-Dienstleistungen öffentlich zugänglich gemacht und \
  muss mindestens die folgenden Merkmale aufweisen: a) Die Anfangslaufzeit beträgt mindestens ein \
  Jahr; b) die Kündigungsfrist beträgt mindestens 90 Tage; c) sie wird bei einem Unternehmen \
  abgeschlossen, das gemäß dem Unionsrecht oder dem nationalen Recht zum Versicherungsgeschäft \
  zugelassen ist; d) sie wird von einem Drittunternehmen bereitgestellt."

def art68_7 : Zitat := zitat "02023R1114-20240109" "Art. 68 Abs. 7"
  "Zu diesem Zweck setzen die Anbieter von Kryptowerte-Dienstleistungen angemessene und \
  verhältnismäßige Ressourcen und Verfahren ein, einschließlich widerstandsfähiger und sicherer \
  IKT-Systeme gemäß den Anforderungen der Verordnung (EU) 2022/2554. Die Anbieter von \
  Kryptowerte-Dienstleistungen legen eine Strategie für die Fortführung des Geschäftsbetriebs \
  fest, die IKT-Geschäftsfortführungspläne sowie IKT-Reaktions- und Wiederherstellungspläne gemäß \
  den Artikeln 11 und 12 der Verordnung (EU) 2022/2554 umfasst"

def art70_1_bis_5 : Zitat := zitat "02023R1114-20240109" "Art. 70 Abs. 1–5"
  "(1) Anbieter von Kryptowerte-Dienstleistungen, die Kryptowerte von Kunden oder die Mittel für \
  den Zugang zu solchen Kryptowerten halten, treffen angemessene Vorkehrungen, um insbesondere im \
  Falle der Insolvenz des Anbieters von Kryptowerte-Dienstleistungen die Eigentumsrechte der \
  Kunden zu schützen und zu verhindern, dass die Kryptowerte von Kunden für eigene Rechnung \
  verwendet werden. (2) Erfordern das Geschäftsmodell oder die Kryptowerte-Dienstleistungen das \
  Halten von Geldbeträgen von Kunden, bei denen es sich nicht um E-Geld-Token handelt, so treffen \
  die Anbieter von Kryptowerte-Dienstleistungen angemessene Vorkehrungen, um die Eigentumsechte \
  der Kunden zu schützen und zu verhindern, dass Geldbeträge von Kunden für eigene Rechnung \
  verwendet werden. (3) Die Anbieter von Kryptowerte-Dienstleistungen zahlen diese Geldbeträge \
  bis zum Ende des Werktags, der auf den Tag folgt, an dem die Geldbeträge der Kunden, bei denen \
  es sich nicht um E-Geld-Token handelt, eingegangen sind, bei einem Kreditinstitut oder einer \
  Zentralbank ein."

def art70_4_5 : Zitat := zitat "02023R1114-20240109" "Art. 70 Abs. 4–5"
  "(4) Die Anbieter von Kryptowerte-Dienstleistungen können selbst oder über einen Dritten \
  Zahlungsdienste im Zusammenhang mit den von ihnen angebotenen Kryptowerte-Dienstleistungen \
  erbringen, sofern der Anbieter von Kryptowerte-Dienstleistungen selbst oder der Dritte im \
  Einklang mit der Richtlinie (EU) 2015/2366 für die Erbringung dieser Dienstleistungen \
  zugelassen ist."

def art72_4 : Zitat := zitat "02023R1114-20240109" "Art. 72 Abs. 4"
  "Die Anbieter von Kryptowerte-Dienstleistungen bewerten und überprüfen zumindest einmal jährlich \
  ihre Strategie für den Umgang mit Interessenkonflikten und ergreifen alle geeigneten Maßnahmen, \
  um etwaige diesbezügliche Mängel zu beheben."

def art75_7_bis_9 : Zitat := zitat "02023R1114-20240109" "Art. 75 Abs. 7–9"
  "Sie stellen sicher, dass Kryptowerte ihrer Kunden auf dem Distributed Ledger getrennt von \
  ihren eigenen Kryptowerten geführt werden. Die verwahrten Kryptowerte werden im Einklang mit \
  dem geltenden Recht im Interesse der Kunden des Anbieters von Kryptowerte-Dienstleistungen \
  rechtlich vom Vermögen des Anbieters von Kryptowerte-Dienstleistungen getrennt, sodass \
  Gläubiger des Anbieters von Kryptowerte-Dienstleistungen — insbesondere im Falle einer \
  Insolvenz — nicht auf Kryptowerte zurückgreifen können, die vom Anbieter von \
  Kryptowerte-Dienstleistungen verwahrt werden. Die Anbieter von Kryptowerte-Dienstleistungen \
  stellen sicher, dass die verwahrten Kryptowerte operativ vom Vermögen des Anbieters von \
  Kryptowerte-Dienstleistungen getrennt sind."

def art75_8_9 : Zitat := zitat "02023R1114-20240109" "Art. 75 Abs. 8–9"
  "Die Haftung der Anbieter von Kryptowerte-Dienstleistungen ist auf den Marktwert der verloren \
  gegangenen Kryptowerte zum Zeitpunkt des Verlusts begrenzt."

def art86_1_bis_3 : Zitat := zitat "02023R1114-20240109" "Art. 86 Abs. 1–3"
  "(1) Dieser Titel gilt für von jedweden Personen vorgenommene Handlungen im Zusammenhang mit \
  Kryptowerten, die zum Handel zugelassen sind oder deren Zulassung zum Handel beantragt wurde. \
  (2) Dieser Titel gilt auch für alle Geschäfte, Aufträge und Handlungen, die in Absatz 1 \
  genannte Kryptowerte betreffen, unabhängig davon, ob ein solches Geschäft, ein solcher Auftrag \
  oder eine solche Handlung auf einer Handelsplattform getätigt wurde. (3) Dieser Titel gilt für \
  Handlungen und Unterlassungen in der Union und in Drittländern im Zusammenhang mit den in \
  Absatz 1 genannten Kryptowerten."

def art88_1 : Zitat := zitat "02023R1114-20240109" "Art. 88 Abs. 1"
  "Emittenten, Anbieter oder Personen, die die Zulassung zum Handel beantragen, veröffentlichen \
  alle Insiderinformationen, die sie veröffentlichen müssen, auf ihrer Website und halten sie \
  mindestens fünf Jahre lang bereit."

def art89_2 : Zitat := zitat "02023R1114-20240109" "Art. 89 Abs. 2"
  "Niemand darf Insidergeschäfte tätigen oder versuchen, Insidergeschäfte zu tätigen, oder \
  Insiderinformationen über Kryptowerte nutzen, um diese Kryptowerte, direkt oder indirekt, für \
  eigene Rechnung oder für Rechnung eines Dritten, zu erwerben oder zu veräußern."

def art90_1 : Zitat := zitat "02023R1114-20240109" "Art. 90 Abs. 1"
  "Niemand, der über Insiderinformationen verfügt, darf diese Insiderinformationen unrechtmäßig \
  Dritten offenlegen, es sei denn, diese Offenlegung erfolgt im Zuge der normalen Ausübung einer \
  Beschäftigung oder eines Berufs oder der normalen Erfüllung von Aufgaben."

def art91_1 : Zitat := zitat "02023R1114-20240109" "Art. 91 Abs. 1"
  "Niemand darf Marktmanipulation betreiben oder einen entsprechenden Versuch unternehmen."

def art111_1_stichtage : Zitat := zitat "02023R1114-20240109" "Art. 111 Abs. 1"
  "Die Mitgliedstaaten können beschließen, keine Regelungen für verwaltungsrechtliche Sanktionen \
  festzulegen, sofern die in Unterabsatz 1 Buchstaben a, b, c, d oder e genannten Verstöße zum \
  30. Juni 2024 gemäß dem nationalen Recht bereits strafrechtlichen Sanktionen unterliegen. Im \
  Falle eines solchen Beschlusses teilen die Mitgliedstaaten der Kommission, der ESMA und der EBA \
  die entsprechenden Bestimmungen ihres Strafrechts im Detail mit. Die Mitgliedstaaten teilen der \
  Kommission, der EBA und der ESMA die in den Unterabsätzen 1 und 2 genannten Regelungen im \
  Detail bis zum 30. Juni 2025 mit."

def art111_2_d : Zitat := zitat "02023R1114-20240109" "Art. 111 Abs. 2 Buchst. d"
  "im Falle einer natürlichen Person maximale Verwaltungsgeldbußen von mindestens 700 000 EUR"

def art111_3 : Zitat := zitat "02023R1114-20240109" "Art. 111 Abs. 3"
  "a) 5 000 000 EUR oder in den Mitgliedstaaten, deren amtliche Währung nicht der Euro ist, der \
  Gegenwert in der amtlichen Währung am 29. Juni 2023 für Verstöße gemäß Absatz 1 Unterabsatz 1 \
  Buchstaben a bis d; b) 3 % des jährlichen Gesamtumsatzes der juristischen Person gemäß dem \
  letzten verfügbaren vom Leitungsorgan gebilligten Abschluss für Verstöße gemäß Absatz 1 \
  Unterabsatz 1 Buchstabe a; c) 5 % des jährlichen Gesamtumsatzes der juristischen Person gemäß \
  dem letzten verfügbaren vom Leitungsorgan gebilligten Abschluss für Verstöße gemäß Absatz 1 \
  Unterabsatz 1 Buchstabe d; d) 12,5 % des jährlichen Gesamtumsatzes der juristischen Person \
  gemäß dem letzten verfügbaren vom Leitungsorgan gebilligten Abschluss für Verstöße gemäß Absatz \
  1 Unterabsatz 1 Buchstaben b und c."

def art111_5_h_bis_j : Zitat := zitat "02023R1114-20240109" "Art. 111 Abs. 5 Buchst. h–j"
  "h) maximale Verwaltungsgeldbußen in mindestens dreifacher Höhe der infolge des Verstoßes \
  erzielten Gewinne oder vermiedenen Verluste, soweit sich diese beziffern lassen, auch wenn sie \
  — ja nach Fall — über die unter Buchstabe i oder j, genannten Maximalbeträge hinausgehen; i) \
  bei natürlichen Personen maximale Verwaltungsgeldbußen in Höhe von mindestens 1 000 000 EUR für \
  Verstöße gegen Artikel 88 und 5 000 000 EUR für Verstöße gegen die Artikel 89 bis 92 bzw. in \
  den Mitgliedstaaten, deren amtliche Währung nicht der Euro ist, dem Gegenwert in der \
  Landeswährung zum 29. Juni 2023; j) bei juristischen Personen maximale Verwaltungsgeldbußen in \
  Höhe von mindestens 2 500 000 EUR für Verstöße gegen Artikel 88 und 15 000 000 EUR für \
  Verstöße gegen die Artikel 89 bis 92 oder 2 % für Verstöße gegen Artikel 88 und 15 % für \
  Verstöße gegen die Artikel 89 bis 92 des jährlichen Gesamtumsatzes der juristischen Person"

def art111_6 : Zitat := zitat "02023R1114-20240109" "Art. 111 Abs. 6"
  "Die Mitgliedstaaten können den zuständigen Behörden zusätzlich zu den in den Absätzen 2 bis 5 \
  genannten Befugnissen weitere Befugnisse übertragen und sowohl gegen natürliche als auch gegen \
  juristische Personen, die für den Verstoß verantwortlich sind, höhere als die in jenen Absätzen \
  genannten Sanktionen vorsehen."

def anhangIV_zitat : Zitat := zitat "02023R1114-20240109" "Anhang IV"
  "Klasse 1 Anbieter von Kryptowerte-Dienstleistungen mit einer Zulassung für folgende \
  Kryptowerte-Dienstleistungen: — Auftragsausführung für Kunden, — Platzierung von Kryptowerten, \
  — Transferdienstleistungen für Kryptowerte für Kunden, — Annahme und Übermittlung von Aufträgen \
  über Kryptowerte für Kunden — Beratung zu Kryptowerten und/oder — Portfolioverwaltung von \
  Kryptowerten. 50 000 EUR Klasse 2 Anbieter von Kryptowerte-Dienstleistungen mit einer Zulassung \
  für die Kryptowerte-Dienstleistungen der Klasse 1 und für — Verwahrung und Verwaltung von \
  Kryptowerten für Kunden, — Tausch von Kryptowerten gegen Geldbeträge und/oder — Tausch von \
  Kryptowerten gegen andere Kryptowerte. 125 000 EUR Klasse 3 Anbieter von \
  Kryptowerte-Dienstleistungen mit einer Zulassung für die Kryptowerte-Dienstleistungen der \
  Klasse 2 und für — Betrieb einer Handelsplattform für Kryptowerte. 150 000 EUR"

def erwg75_reverse_solicitation : Zitat := zitat "32023R1114" "ErwG 75"
  "Akquiriert ein Unternehmen aus einem Drittland Kunden oder potenzielle Kunden in der Union \
  oder bewirbt oder inseriert es Kryptowerte-Dienstleistungen oder -Tätigkeiten in der Union, \
  sollten seine Dienstleistungen nicht als auf eigenes Betreiben des Kunden erbrachte \
  Kryptowerte-Dienstleistungen gelten."

/-! ## 1. Titel V: Die 10 Kryptowerte-Dienstleistungen, Zulassung (Art. 59) & Notifizierung (Art. 60) -/

/-- Die 10 Kryptowerte-Dienstleistungen nach Art. 3 Abs. 1 Nr. 16 Buchst. a–j. -/
inductive KryptoDienstleistung where
  /-- a) Verwahrung und Verwaltung von Kryptowerten für Kunden. -/
  | verwahrungUndVerwaltung
  /-- b) Betrieb einer Handelsplattform für Kryptowerte. -/
  | betriebHandelsplattform
  /-- c) Tausch von Kryptowerten gegen einen Geldbetrag. -/
  | tauschGegenGeldbetrag
  /-- d) Tausch von Kryptowerten gegen andere Kryptowerte. -/
  | tauschGegenKryptowerte
  /-- e) Ausführung von Aufträgen über Kryptowerte für Kunden. -/
  | ausfuehrungAuftraege
  /-- f) Platzierung von Kryptowerten. -/
  | platzierung
  /-- g) Annahme und Übermittlung von Aufträgen über Kryptowerte für Kunden. -/
  | annahmeUndUebermittlung
  /-- h) Beratung zu Kryptowerten. -/
  | beratung
  /-- i) Portfolioverwaltung von Kryptowerten. -/
  | portfolioverwaltung
  /-- j) Erbringung von Transferdienstleistungen für Kryptowerte für Kunden. -/
  | transferdienstleistung
deriving DecidableEq, Repr

namespace KryptoDienstleistung

/-- Vollständige Liste aller 10 Kryptowerte-Dienstleistungen nach Art. 3 Abs. 1 Nr. 16 Buchst. a–j. -/
def alle : List KryptoDienstleistung :=
  [ .verwahrungUndVerwaltung, .betriebHandelsplattform, .tauschGegenGeldbetrag,
    .tauschGegenKryptowerte, .ausfuehrungAuftraege, .platzierung,
    .annahmeUndUebermittlung, .beratung, .portfolioverwaltung, .transferdienstleistung ]

theorem alle_laenge : alle.length = 10 := rfl

theorem alle_nodup : alle.Nodup := by decide

theorem mem_alle (d : KryptoDienstleistung) : d ∈ alle := by
  cases d <;> decide

end KryptoDienstleistung

/-- Vorabmitteilungsfrist für regulierte Finanzunternehmen nach Art. 60 Abs. 1–6: `40` Arbeitstage. -/
def notifizierungsFristArt60Arbeitstage : Nat := 40

/-- Die 6 über Art. 60 Abs. 1–6 privilegierten Finanzunternehmenskategorien (Art. 59 Abs. 1 Buchst. b). -/
inductive PrivilegiertesFinanzunternehmenArt60 where
  /-- Art. 60 Abs. 1: Kreditinstitut (alle 10 Kryptowerte-Dienstleistungen). -/
  | kreditinstitut
  /-- Art. 60 Abs. 2: Zentralverwahrer / CSDR (nur Verwahrung und Verwaltung). -/
  | zentralverwahrer
  /-- Art. 60 Abs. 3: Wertpapierfirma / MiFID II (Buchst. a–i entsprechend MiFID-II-Erlaubnis, OHNE j Transfer!). -/
  | wertpapierfirma
  /-- Art. 60 Abs. 4: E-Geld-Institut / EMD2 (nur Verwahrung und Transfer, NUR für eigene EMT!). -/
  | eGeldInstitut (nurEigeneEmt : Bool)
  /-- Art. 60 Abs. 5: OGAW-Verwaltungsgesellschaft oder AIFM (Annahme/Übermittlung nur AIFM, Beratung, Portfolioverwaltung). -/
  | ogawOderAifm (istAifm : Bool)
  /-- Art. 60 Abs. 6: MiFID-II-Marktbetreiber (nur Betrieb einer Handelsplattform; in Art. 59 Abs. 1 b DE „Marktteilnehmer“). -/
  | marktbetreiber
deriving DecidableEq, Repr

/-- Darf das regulierte Finanzunternehmen die konkrete Kryptowerte-Dienstleistung im Wege des
    Notifizierungsprivilegs (Art. 60) statt einer Vollzulassung nach Art. 63 erbringen? -/
def notifizierungArt60Abgedeckt (u : PrivilegiertesFinanzunternehmenArt60)
    (d : KryptoDienstleistung) : Bool :=
  match u with
  | .kreditinstitut => true
  | .zentralverwahrer => d == .verwahrungUndVerwaltung
  | .wertpapierfirma =>
      -- Art. 60 Abs. 3 Buchst. a–h deckt alle Dienste AUSSER j) Transferdienstleistungen ab!
      d != .transferdienstleistung
  | .eGeldInstitut nurEigene =>
      nurEigene && (d == .verwahrungUndVerwaltung || d == .transferdienstleistung)
  | .ogawOderAifm istAifm =>
      match d with
      | .beratung | .portfolioverwaltung => true
      | .annahmeUndUebermittlung => istAifm  -- Art. 60 Abs. 5 Buchst. a verweist nur auf Art. 6 Abs. 4 b iii AIFMD!
      | _ => false
  | .marktbetreiber => d == .betriebHandelsplattform

/-- Prüft, ob die Unions-Substanzanforderungen für nach Art. 63 zugelassene CASP erfüllt sind (Art. 59 Abs. 2). -/
structure CaspUnionsSubstanzArt59Abs2 where
  sitzInMitgliedstaatMitTeiltaetigkeit : Bool
  ortTatsaechlicherGeschaeftsfuehrungInUnion : Bool
  mindestensEinGeschaeftsfuehrerInUnionAnsaessig : Bool
deriving DecidableEq, Repr

def erfuelltCaspSubstanzArt59Abs2 (s : CaspUnionsSubstanzArt59Abs2) : Bool :=
  s.sitzInMitgliedstaatMitTeiltaetigkeit &&
  s.ortTatsaechlicherGeschaeftsfuehrungInUnion &&
  s.mindestensEinGeschaeftsfuehrerInUnionAnsaessig

/-! ## 2. Art. 61: Drittlandsfirmen & Reverse Solicitation -/

/-- Sachverhalt zur Prüfung der Reverse-Solicitation-Ausnahme nach Art. 61. -/
structure ReverseSolicitationSachverhalt where
  /-- Beginnt der in der Union ansässige Kunde auf ausschließlich eigenes Betreiben? -/
  ausschliesslichEigenesBetreiben : Ergebnis
  /-- Akquiriert oder wirbt das Drittlandsunternehmen (auch mittelbar über Dritte/Verbundene) in der Union? -/
  akquiseOderWerbungInUnion : Ergebnis
  /-- Liegt eine konzerninterne Beziehung vor (Art. 61 Abs. 1 UAbs. 2: „Unbeschadet konzerninterner Beziehungen“)? -/
  konzerninterneBeziehung : Bool
  /-- Enthält der Vertrag eine Disclaimer- oder Ausschlussklausel zur Fiktion eigenen Betreibens?
      Nach Art. 61 Abs. 1 UAbs. 3 rechtlich UNWIRKSAM! -/
  vertraglicheDisclaimerKlausel : Bool
  /-- Werden dem Kunden infolge des Ersuchens neue Arten von Kryptowerten oder Diensten vermarktet (Art. 61 Abs. 2)? -/
  vermarktungNeuerArten : Bool
deriving DecidableEq, Repr

/-- Greift die Ausnahme von der Zulassungspflicht nach Art. 61 (Reverse Solicitation)?
    Disclaimer-Klauseln sind nach Abs. 1 UAbs. 3 wirkungslos; die Vermarktung neuer Arten ist nach
    Abs. 2 stets unzulässig. -/
def reverseSolicitationZulaessigArt61 (s : ReverseSolicitationSachverhalt) : Ergebnis :=
  if s.vermarktungNeuerArten then .nein
  else if s.konzerninterneBeziehung then .ja
  else
    -- Art. 61 Abs. 1 UAbs. 2–3: Jede Akquise in der Union schließt Reverse Solicitation zwingend aus,
    -- ungeachtet etwaiger Vertragsklauseln oder Disclaimer (`vertraglicheDisclaimerKlausel` hat keinen Einfluss).
    ergebnisUnd s.ausschliesslichEigenesBetreiben (ergebnisNicht s.akquiseOderWerbungInUnion)

/-! ## 3. Art. 67 & Anhang IV: Eigenmittelanforderungen & Sprachdivergenz Art. 67 Abs. 2 -/

/-- Die drei Mindestkapitalklassen des Anhangs IV i. V. m. Art. 67 Abs. 1 Buchst. a. -/
inductive MindestkapitalKlasse where
  | klasse1  -- 50 000 EUR
  | klasse2  -- 125 000 EUR
  | klasse3  -- 150 000 EUR
deriving DecidableEq, Repr

/-- Permanent vorzuhaltendes Mindestkapital nach Anhang IV (in EUR). -/
def mindestkapitalEuro : MindestkapitalKlasse → Nat
  | .klasse1 => 50_000
  | .klasse2 => 125_000
  | .klasse3 => 150_000

/-- Zuordnung jeder einzelnen Kryptowerte-Dienstleistung zur Mindestkapitalklasse nach Anhang IV. -/
def klasseFuerDienst : KryptoDienstleistung → MindestkapitalKlasse
  | .betriebHandelsplattform => .klasse3
  | .verwahrungUndVerwaltung | .tauschGegenGeldbetrag | .tauschGegenKryptowerte => .klasse2
  | .ausfuehrungAuftraege | .platzierung | .transferdienstleistung
  | .annahmeUndUebermittlung | .beratung | .portfolioverwaltung => .klasse1

/-- Höchstes erforderliches Mindestkapital über eine Liste zugelassener Kryptowerte-Dienstleistungen (EUR). -/
def mindestkapitalFuerDienste (dienste : List KryptoDienstleistung) : Nat :=
  dienste.foldl (fun acc d => max acc (mindestkapitalEuro (klasseFuerDienst d))) 0

/-- Auslegungslesart zur gravierenden Übersetzungsabweichung in Art. 67 Abs. 2
    (EN „have not been in business for one year“ vs. DE „ein Jahr lang nicht tätig gewesen sind“ /
    FR „sont restés sans activité pendant un an“). -/
inductive LesartArt67Abs2 where
  /-- Maßgebliche englische/systematische Lesart: CASP im ersten Geschäftsjahr (`monateAktiv < 12`). -/
  | enNeugruendungUnter1Jahr
  /-- Wörtliche DE/FR-Fassung: CASP war ab Tätigkeitsbeginn ein ganzes Jahr lang untätig (`monateUntaetig ≥ 12`). -/
  | deFrWortlautUntaetig1Jahr
deriving DecidableEq, Repr

/-- Sind nach Art. 67 Abs. 2 die projizierten fixen Gemeinkosten für die ersten 12 Monate heranzuziehen? -/
def nutztProjizierteGemeinkostenArt67Abs2 (lesart : LesartArt67Abs2)
    (monateAktivSeitBeginn monateUntaetigSeitBeginn : Nat) : Bool :=
  match lesart with
  | .enNeugruendungUnter1Jahr => monateAktivSeitBeginn < 12
  | .deFrWortlautUntaetig1Jahr => monateUntaetigSeitBeginn ≥ 12

/-- Prüft die aufsichtsrechtlichen Sicherheitsvorkehrungen nach Art. 67 Abs. 1 exakt ohne Rundung:
    `sicherheitsvorkehrungenEuro ≥ mindestkapital` UND `4 * sicherheitsvorkehrungenEuro ≥ fixeGemeinkosten`. -/
def sicherheitsvorkehrungenAusreichendArt67 (dienste : List KryptoDienstleistung)
    (fixeGemeinkostenEuro sicherheitsvorkehrungenEuro : Nat) : Bool :=
  sicherheitsvorkehrungenEuro ≥ mindestkapitalFuerDienste dienste &&
  4 * sicherheitsvorkehrungenEuro ≥ fixeGemeinkostenEuro

/-- Prüft die Mindestanforderungen an eine Versicherungspolice nach Art. 67 Abs. 5 Buchst. a–d. -/
structure VersicherungsPoliceArt67Abs5 where
  oeffentlichAufWebsite : Bool
  anfangslaufzeitMonate : Nat
  kuendigungsfristTage : Nat
  zugelassenerDrittversicherer : Bool
deriving DecidableEq, Repr

def versicherungsPoliceKonformArt67Abs5 (p : VersicherungsPoliceArt67Abs5) : Bool :=
  p.oeffentlichAufWebsite &&
  p.anfangslaufzeitMonate ≥ 12 &&
  p.kuendigungsfristTage ≥ 90 &&
  p.zugelassenerDrittversicherer

/-! ## 4. Art. 68 Abs. 7–8 & Cross-Act-Brücke zu `EuLawLean.DORA` -/

/-- MiCA-Akteurstyp zur Abbildung auf den DORA-Anwendungsbereich (Art. 2 Abs. 1 DORA). -/
inductive MicaAkteurFuerDora where
  /-- Nach Art. 59/63 zugelassener CASP → DORA Art. 2 Abs. 1 Buchst. f. -/
  | zugelassenerCasp
  /-- Nach Art. 21 zugelassener ART-Emittent → DORA Art. 2 Abs. 1 Buchst. f. -/
  | zugelassenerArtEmittent
  /-- EMT-Emittent als Kreditinstitut → DORA Art. 2 Abs. 1 Buchst. a. -/
  | emtEmittentKreditinstitut
  /-- EMT-Emittent als E-Geld-Institut → DORA Art. 2 Abs. 1 Buchst. d. -/
  | emtEmittentEGeldInstitut
  /-- Nach Art. 16 Abs. 2 ausgenommener ART-Emittent (ohne Art.-21-Zulassung) → NICHT in DORA Art. 2 Abs. 1! -/
  | ausgenommenerArtEmittentArt16Abs2
  /-- Reiner Anbieter eines Titel-II-Kryptowerts (kein CASP/ART/EMT) → NICHT in DORA Art. 2 Abs. 1! -/
  | reinerTitelIIAnbieter
deriving DecidableEq, Repr

/-- Ordnet jeden MiCA-Akteur seiner korrespondierenden `EuLawLean.DORA.FinanzunternehmenKategorie` zu. -/
def zuDoraKategorie : MicaAkteurFuerDora → Option EuLawLean.DORA.FinanzunternehmenKategorie
  | .zugelassenerCasp => some .kryptoDienstleisterOderArtEmittent
  | .zugelassenerArtEmittent => some .kryptoDienstleisterOderArtEmittent
  | .emtEmittentKreditinstitut => some .kreditinstitut
  | .emtEmittentEGeldInstitut => some .eGeldInstitut
  | .ausgenommenerArtEmittentArt16Abs2 => none
  | .reinerTitelIIAnbieter => none

/-- Maßgeblicher MiCA-Titel des Akteurs für den zeitlichen Vergleich mit DORA (Art. 64 DORA: `20250117`). -/
def micaTitelFuerAkteur : MicaAkteurFuerDora → MicaTitel
  | .zugelassenerCasp => .titelV
  | .zugelassenerArtEmittent | .ausgenommenerArtEmittentArt16Abs2 => .titelIII
  | .emtEmittentKreditinstitut | .emtEmittentEGeldInstitut => .titelIV
  | .reinerTitelIIAnbieter => .titelII

/-- Besteht am `datum` für den Akteur bereits eine MiCA-Geltung mit DORA-Verweis (Art. 68 Abs. 7–8
    bzw. Art. 34 Abs. 10–11), obwohl DORA selbst nach `EuLawLean.DORA.doraZeitlichAnwendbar` noch
    nicht anwendbar ist (Zeitversatz-Lücke vor dem `17. Januar 2025`)? -/
def inMicaDoraZeitversatzLuecke (a : MicaAkteurFuerDora) (datum : DatumZahl) : Bool :=
  (zuDoraKategorie a).isSome &&
  micaTitelZeitlichAnwendbar (micaTitelFuerAkteur a) datum &&
  !(EuLawLean.DORA.doraZeitlichAnwendbar datum)

/-! ## 5. Verwahrung, Kundengeldtrennung & Interessenkonflikte (Art. 70, Art. 72, Art. 75) -/

/-- Sachverhalt zur Prüfung der Kundengeldtrennung nach Art. 70 Abs. 2, 3 und 5. -/
structure KundengeldTrennungArt70 where
  /-- Ist der CASP ein Kreditinstitut, Zahlungsinstitut oder E-Geld-Institut (Ausnahme nach Art. 70 Abs. 5)? -/
  istKiPiOderEmi : Bool
  /-- Handelt es sich um E-Geld-Token (ausdrücklich aus Abs. 2–3 ausgeklammert!)? -/
  sindGeldbetraegeEmt : Bool
  /-- Werktage nach Eingang bis zur Einzahlung bei Kreditinstitut oder Zentralbank (`≤ 1` nach Abs. 3). -/
  einzahlungNachWerktagen : Nat
  /-- Auf separat identifizierbaren Konten getrennt von eigenen Geldern geführt (Abs. 3 UAbs. 2)? -/
  aufSeparatemKontoGefuehrt : Bool
  /-- Keine Verwendung für eigene Rechnung (Abs. 2)? -/
  keineVerwendungFuerEigeneRechnung : Bool
deriving DecidableEq, Repr

/-- Erfüllt der CASP die Kundengeldsicherungspflicht des Art. 70 Abs. 2–3, 5? -/
def kundengeldKonformArt70 (k : KundengeldTrennungArt70) : Bool :=
  if k.istKiPiOderEmi || k.sindGeldbetraegeEmt then true
  else
    k.einzahlungNachWerktagen ≤ 1 &&
    k.aufSeparatemKontoGefuehrt &&
    k.keineVerwendungFuerEigeneRechnung

/-- Sachverhalt zur Verwahrung von Kunden-Kryptowerten nach Art. 75 Abs. 7–9. -/
structure VerwahrKonformitaetArt75 where
  /-- Rechtliche Trennung (insolvenzfest, Abs. 7 UAbs. 2). -/
  rechtlichGetrennt : Bool
  /-- Operative Trennung (Abs. 7 UAbs. 3). -/
  operativGetrennt : Bool
  /-- Getrennte Führung auf dem Distributed Ledger (Abs. 7 UAbs. 1). -/
  onChainGetrennt : Bool
  /-- Falls Unterverwahrung: ist der Unterverwahrer nach Art. 59 zugelassen und wurden Kunden informiert (Abs. 9)? -/
  unterverwahrungGenutzt : Bool
  unterverwahrerZugelassenArt59 : Bool
  kundenUeberUnterverwahrungInformiert : Bool
deriving DecidableEq, Repr

def verwahrungKonformArt75 (v : VerwahrKonformitaetArt75) : Bool :=
  v.rechtlichGetrennt && v.operativGetrennt && v.onChainGetrennt &&
  (!v.unterverwahrungGenutzt || (v.unterverwahrerZugelassenArt59 && v.kundenUeberUnterverwahrungInformiert))

/-- Haftungshöchstbetrag des Verwahrers nach Art. 75 Abs. 8 (Marktwert zum Verlustzeitpunkt;
    Haftung entfällt bei Nachweis eines nicht zuzuschreibenden externen Ereignisses, z. B. DLT-Fehler). -/
def verwahrHaftungArt75Abs8 (verlustEingetreten : Bool)
    (nachweisNichtZuzuschreibendesEreignis : Ergebnis) : Ergebnis :=
  if !verlustEingetreten then .nein
  else ergebnisNicht nachweisNichtZuzuschreibendesEreignis

/-- Prüft die Mindestanforderungen an das Interessenkonfliktmanagement nach Art. 72 Abs. 1–4. -/
def interessenkonfliktKonformArt72 (strategieVorhanden websiteOffengelegt : Bool)
    (ueberpruefungsIntervallMonate : Nat) : Bool :=
  strategieVorhanden && websiteOffengelegt && ueberpruefungsIntervallMonate ≤ 12

/-! ## 6. Titel VI: Marktmissbrauch (Art. 86–92) -/

/-- Sachverhalt zum Anwendungsbereich des Titels VI (Art. 86 Abs. 1–3). -/
structure MarktmissbrauchGeltungArt86 where
  /-- Ist der Kryptowert auf einer Handelsplattform zum Handel zugelassen? -/
  zumHandelZugelassen : Bool
  /-- Wurde die Zulassung zum Handel beantragt? -/
  zulassungZumHandelBeantragt : Bool
  /-- Handelt es sich um ein OTC-Geschäft außerhalb einer Handelsplattform (nach Abs. 2 erfasst!)? -/
  ausserhalbHandelsplattformOtc : Bool
  /-- Findet die Handlung oder Unterlassung in einem Drittland statt (nach Abs. 3 erfasst!)? -/
  handlungInDrittland : Bool
deriving DecidableEq, Repr

/-- Gilt Titel VI (Art. 86–92: Insiderhandel, Offenlegung, Marktmanipulation) für die Handlung?
    Entscheidend ist ausschließlich Abs. 1 (Handelszulassung oder -antrag); OTC (Abs. 2) und
    Drittlandsbezug (Abs. 3) schließen die Geltung NICHT aus. -/
def titelVIMarktmissbrauchGilt (s : MarktmissbrauchGeltungArt86) : Bool :=
  s.zumHandelZugelassen || s.zulassungZumHandelBeantragt

/-- Zulässigkeit des Aufschubs der Offenlegung von Insiderinformationen nach Art. 88 Abs. 2
    (alle drei Bedingungen Buchst. a–c kumulativ!). -/
def aufschubInsiderOffenlegungZulaessigArt88Abs2
    (berechtigteInteressenBeeintraechtigt : Ergebnis)
    (keineIrrefuehrungDerOeffentlichkeit : Ergebnis)
    (vertraulichkeitGewaehrleistet : Ergebnis) : Ergebnis :=
  ergebnisUnd berechtigteInteressenBeeintraechtigt
    (ergebnisUnd keineIrrefuehrungDerOeffentlichkeit vertraulichkeitGewaehrleistet)

/-- Bereithaltungsfrist veröffentlichter Insiderinformationen auf der Website nach Art. 88 Abs. 1: `5` Jahre. -/
def insiderWebsiteBereithaltungJahre : Nat := 5

/-- Ist die Offenlegung von Insiderinformationen an Dritte nach Art. 90 Abs. 1 verboten (`.ja` = Verstoß)?
    Ausnahme nur bei normaler Ausübung einer Beschäftigung, eines Berufs oder der Erfüllung von Aufgaben. -/
def unrechtmaessigeOffenlegungVerstossArt90 (titelVIGilt : Bool)
    (imBesitzVonInsiderinfo : Bool)
    (imZugeNormalerBerufsausuebung : Ergebnis) : Ergebnis :=
  if !titelVIGilt || !imBesitzVonInsiderinfo then .nein
  else ergebnisNicht imZugeNormalerBerufsausuebung

/-! ## 7. Titel VII: Verwaltungssanktionen (Art. 111) & Cross-Act-Brücken zu DSGVO und Verbandsklagen-RL -/

/-- Verstoßkategorien des Art. 111 Abs. 1–5 mit ihren unterschiedlichen Mindest-Höchstbeträgen. -/
inductive SanktionsKategorieArt111 where
  /-- Art. 111 Abs. 1 Buchst. a: Titel II (Art. 4–14). -/
  | titelII
  /-- Art. 111 Abs. 1 Buchst. b: Titel III (ART: Art. 16, 17, 19, 22, 23, 25, 27–41, 46–47). -/
  | titelIII_ART
  /-- Art. 111 Abs. 1 Buchst. c: Titel IV (EMT: Art. 48–51, 53–55). -/
  | titelIV_EMT
  /-- Art. 111 Abs. 1 Buchst. d: Titel V (CASP: Art. 59, 60, 64, 65–83). -/
  | titelV_CASP
  /-- Art. 111 Abs. 1 Buchst. e i. V. m. Abs. 5: Titel VI Offenlegung (Art. 88). -/
  | titelVI_Art88
  /-- Art. 111 Abs. 1 Buchst. e i. V. m. Abs. 5: Titel VI Insiderhandel/Manipulation/Prävention (Art. 89–92). -/
  | titelVI_Art89Bis92
deriving DecidableEq, Repr

/-- Mindest-Höchstbetrag der Verwaltungsgeldbuße für **natürliche Personen** (EUR, Art. 111 Abs. 2 d, Abs. 5 i). -/
def mindestHoechstbusseNatuerlichePersonEuro : SanktionsKategorieArt111 → Nat
  | .titelII | .titelIII_ART | .titelIV_EMT | .titelV_CASP => 700_000
  | .titelVI_Art88 => 1_000_000
  | .titelVI_Art89Bis92 => 5_000_000

/-- Fixer Mindest-Höchstbetrag für **juristische Personen** (EUR, Art. 111 Abs. 3 a, Abs. 5 j). -/
def mindestHoechstbusseJurPersonFixEuro : SanktionsKategorieArt111 → Nat
  | .titelII | .titelIII_ART | .titelIV_EMT | .titelV_CASP => 5_000_000
  | .titelVI_Art88 => 2_500_000
  | .titelVI_Art89Bis92 => 15_000_000

/-- Umsatzbezogener Mindest-Höchstsatz für **juristische Personen** in **Promille** (`‰`, wegen `12,5 % = 125 ‰`
    für exakte Ganzzahlarithmetik ohne Rundungsverlust; Art. 111 Abs. 3 b–d, Abs. 5 j). -/
def mindestHoechstbusseJurPersonPromille : SanktionsKategorieArt111 → Nat
  | .titelII => 30            -- 3 %
  | .titelIII_ART => 125      -- 12,5 %
  | .titelIV_EMT => 125       -- 12,5 %
  | .titelV_CASP => 50        -- 5 %
  | .titelVI_Art88 => 20      -- 2 %
  | .titelVI_Art89Bis92 => 150 -- 15 %

/-- Gewinnabschöpfungs-Multiplikator nach Art. 111 Abs. 2 Buchst. c (`2×`) bzw. Abs. 5 Buchst. h (`3×`). -/
def gewinnMultiplikatorArt111 : SanktionsKategorieArt111 → Nat
  | .titelII | .titelIII_ART | .titelIV_EMT | .titelV_CASP => 2
  | .titelVI_Art88 | .titelVI_Art89Bis92 => 3

/-- Übersteigt die umsatzbezogene Mindest-Höchstbuße (`promille ‰` von `umsatzEuro`) den Festbetrag?
    Exakte Prüfung ohne Division: `promille * umsatzEuro > 1000 * fixEuro`. -/
def umsatzSchwelleDominiertFixbetrag (kat : SanktionsKategorieArt111) (umsatzEuro : Nat) : Bool :=
  mindestHoechstbusseJurPersonPromille kat * umsatzEuro >
  1000 * mindestHoechstbusseJurPersonFixEuro kat

/-- Erfüllt ein nationales gesetzliches Höchstmaß (`nationalesMaximumEuro`) für juristische Personen
    die unionsrechtliche Mindestanforderung des Art. 111 Abs. 3 / Abs. 5 Buchst. j (sowie Gewinn-
    multiplikator nach Abs. 2 c / Abs. 5 h)? (Mitgliedstaaten dürfen nach Abs. 6 höhere Werte setzen!) -/
def nationalesHoechstmassErfuelltArt111JurPerson (kat : SanktionsKategorieArt111)
    (umsatzEuro erzielterGewinnEuro nationalesMaximumEuro : Nat) : Bool :=
  nationalesMaximumEuro ≥ mindestHoechstbusseJurPersonFixEuro kat &&
  1000 * nationalesMaximumEuro ≥ mindestHoechstbusseJurPersonPromille kat * umsatzEuro &&
  nationalesMaximumEuro ≥ gewinnMultiplikatorArt111 kat * erzielterGewinnEuro

/-- Stichtage in Art. 111 Abs. 1 UAbs. 2 vs. UAbs. 3 (nach Berichtigung `32023R1114R(03)`):
    Strafrechts-Opt-out-Stichtag verblieb bei `20240630`, Mitteilungsfrist verschoben auf `20250630`. -/
def art111StrafrechtsOptOutStichtag : DatumZahl := 20240630
def art111MitteilungsFristBerichtigt : DatumZahl := 20250630

/-- Cross-Act-Status von MiCA in Anhang I der Verbandsklagen-RL (EU) 2020/1828 (`02020L1828-20260802`):
    MiCA ist nicht in Anhang I aufgenommen (`AnhangIStatus.nichtInAnhangI`). -/
def micaStatusInVerbandsklagenAnhangI : EuLawLean.Verbandsklagen.AnhangIStatus :=
  .nichtInAnhangI

/-! ## 8. Formale Beweise, Grenzwerte & Cross-Act-Theoreme -/

/-- Art. 60 Abs. 1–6: Asymmetrische Reichweite des Notifizierungsprivilegs —
    Kreditinstitute decken alle 10 Dienste ab; Wertpapierfirmen decken 9 Dienste ab, **nicht** aber
    Transferdienstleistungen; E-Geld-Institute nur Verwahrung/Transfer für **eigene** EMT;
    AIFM (nicht OGAW) decken Annahme/Übermittlung; Marktbetreiber nur Handelsplattformen. -/
theorem art60_notifizierungsprivileg_grenzen :
    notifizierungArt60Abgedeckt .kreditinstitut .transferdienstleistung = true ∧
    notifizierungArt60Abgedeckt .wertpapierfirma .verwahrungUndVerwaltung = true ∧
    notifizierungArt60Abgedeckt .wertpapierfirma .transferdienstleistung = false ∧
    notifizierungArt60Abgedeckt (.eGeldInstitut true) .transferdienstleistung = true ∧
    notifizierungArt60Abgedeckt (.eGeldInstitut false) .transferdienstleistung = false ∧
    notifizierungArt60Abgedeckt (.ogawOderAifm true) .annahmeUndUebermittlung = true ∧
    notifizierungArt60Abgedeckt (.ogawOderAifm false) .annahmeUndUebermittlung = false ∧
    notifizierungArt60Abgedeckt .marktbetreiber .betriebHandelsplattform = true ∧
    notifizierungArt60Abgedeckt .marktbetreiber .verwahrungUndVerwaltung = false := by
  decide

/-- Art. 61 Abs. 1–2 (Reverse Solicitation): Disclaimer-Klauseln können eine Akquise in der Union
    niemals heilen; die Vermarktung neuer Arten von Kryptowerten/Diensten ist stets verboten;
    bei unklarer Eigeninitiative bleibt das Ergebnis ehrlich `.offen`. -/
theorem art61_reverse_solicitation_und_disclaimer_unwirksam :
    reverseSolicitationZulaessigArt61 ⟨.ja, .nein, false, false, false⟩ = .ja ∧
    reverseSolicitationZulaessigArt61 ⟨.ja, .ja, false, true, false⟩ = .nein ∧
    reverseSolicitationZulaessigArt61 ⟨.ja, .nein, false, false, true⟩ = .nein ∧
    reverseSolicitationZulaessigArt61 ⟨.offen, .nein, false, false, false⟩ = .offen ∧
    reverseSolicitationZulaessigArt61 ⟨.nein, .ja, true, false, false⟩ = .ja := by
  decide

/-- Art. 67 Abs. 1 & Anhang IV: Beidseitige Eigenmittel-Grenzbeweise für Klasse 1 (`50 000 EUR`),
    Klasse 2 (`125 000 EUR`), Klasse 3 (`150 000 EUR`) sowie `1/4` der fixen Gemeinkosten ohne
    Rundungsverlust (`600 000` vs. `600 001` EUR Gemeinkosten bei Klasse 3). -/
theorem art67_und_anhangIV_eigenmittel_grenzen :
    mindestkapitalFuerDienste [.beratung, .transferdienstleistung] = 50_000 ∧
    mindestkapitalFuerDienste [.beratung, .verwahrungUndVerwaltung] = 125_000 ∧
    mindestkapitalFuerDienste [.verwahrungUndVerwaltung, .betriebHandelsplattform] = 150_000 ∧
    sicherheitsvorkehrungenAusreichendArt67 [.betriebHandelsplattform] 600_000 150_000 = true ∧
    sicherheitsvorkehrungenAusreichendArt67 [.betriebHandelsplattform] 600_001 150_000 = false ∧
    sicherheitsvorkehrungenAusreichendArt67 [.betriebHandelsplattform] 600_001 150_001 = true ∧
    versicherungsPoliceKonformArt67Abs5 ⟨true, 12, 90, true⟩ = true ∧
    versicherungsPoliceKonformArt67Abs5 ⟨true, 12, 89, true⟩ = false := by
  decide

/-- Art. 67 Abs. 2 (Schwere Übersetzungsabweichung DE/FR vs. EN):
    Für ein neu gegründetes, seit 6 Monaten aktiv tätiges CASP (`monateAktiv = 6`, `monateUntaetig = 0`)
    bejaht die englische Fassung („have not been in business for one year“) die Prognoseberechnung,
    während der wörtliche DE/FR-Text („ein Jahr lang nicht tätig gewesen sind“ / „restés sans
    activité pendant un an“) sie verneint. -/
theorem art67_abs2_sprachdivergenz_neugruendung :
    ∃ monateAktiv monateUntaetig : Nat,
      nutztProjizierteGemeinkostenArt67Abs2 .enNeugruendungUnter1Jahr monateAktiv monateUntaetig = true ∧
      nutztProjizierteGemeinkostenArt67Abs2 .deFrWortlautUntaetig1Jahr monateAktiv monateUntaetig = false := by
  exact ⟨6, 0, rfl, rfl⟩

/-- Art. 68 Abs. 7–8 & Cross-Act-Brücke zu `EuLawLean.DORA`:
    1. Zugelassene CASP und ART-Emittenten sind Finanzunternehmen i. S. d. Art. 2 Abs. 1 Buchst. f
       DORA; ausgenommene Art.-16-Abs.-2-ART-Emittenten nicht.
    2. Zwischen dem `30. 12. 2024` und dem `16. 1. 2025` (18 Tage) galt Titel V MiCA bereits,
       während DORA erst ab dem `17. 1. 2025` (`EuLawLean.DORA.geltungsbeginnDatum`) anwendbar war;
       für ART-Emittenten dauerte diese Verweislücke sogar vom `30. 6. 2024` bis `16. 1. 2025`. -/
theorem art68_abs7_cross_act_dora_bruecke :
    zuDoraKategorie .zugelassenerCasp = some .kryptoDienstleisterOderArtEmittent ∧
    zuDoraKategorie .ausgenommenerArtEmittentArt16Abs2 = none ∧
    inMicaDoraZeitversatzLuecke .zugelassenerCasp 20241230 = true ∧
    inMicaDoraZeitversatzLuecke .zugelassenerCasp 20250116 = true ∧
    inMicaDoraZeitversatzLuecke .zugelassenerCasp 20250117 = false ∧
    inMicaDoraZeitversatzLuecke .zugelassenerArtEmittent 20240630 = true ∧
    EuLawLean.DORA.geltungsbeginnDatum = 20250117 := by
  decide

/-- Art. 70, 72 & 75: Beidseitige Grenzen für Kundengeldtrennung (`1` vs. `2` Werktage, EMT-Ausschluss,
    KI/PI/EMI-Ausnahme), Verwahrungstrennung & Haftung sowie Interessenkonflikt-Überprüfung (`12` vs. `13` Mon.). -/
theorem art70_72_75_verwahrung_und_interessenkonflikte :
    kundengeldKonformArt70 ⟨false, false, 1, true, true⟩ = true ∧
    kundengeldKonformArt70 ⟨false, false, 2, true, true⟩ = false ∧
    kundengeldKonformArt70 ⟨false, true, 5, false, false⟩ = true ∧
    kundengeldKonformArt70 ⟨true, false, 5, false, false⟩ = true ∧
    verwahrungKonformArt75 ⟨true, true, true, true, true, true⟩ = true ∧
    verwahrungKonformArt75 ⟨true, true, true, true, false, true⟩ = false ∧
    verwahrHaftungArt75Abs8 true .nein = .ja ∧
    verwahrHaftungArt75Abs8 true .ja = .nein ∧
    verwahrHaftungArt75Abs8 true .offen = .offen ∧
    interessenkonfliktKonformArt72 true true 12 = true ∧
    interessenkonfliktKonformArt72 true true 13 = false := by
  decide

/-- Art. 86–90 (Marktmissbrauch): Ein nicht zum Handel zugelassener Token (ohne Antrag) fällt
    aus dem gesamten Titel VI heraus; ist er hingegen zugelassen oder beantragt, gelten Titel VI
    auch für OTC-Geschäfte (Abs. 2) und Handlungen in Drittländern (Abs. 3). -/
theorem art86_marktmissbrauch_primarmarkt_luecke_und_otc :
    titelVIMarktmissbrauchGilt ⟨false, false, true, false⟩ = false ∧
    titelVIMarktmissbrauchGilt ⟨true, false, true, true⟩ = true ∧
    titelVIMarktmissbrauchGilt ⟨false, true, true, true⟩ = true ∧
    aufschubInsiderOffenlegungZulaessigArt88Abs2 .ja .ja .ja = .ja ∧
    aufschubInsiderOffenlegungZulaessigArt88Abs2 .ja .nein .ja = .nein ∧
    aufschubInsiderOffenlegungZulaessigArt88Abs2 .ja .ja .offen = .offen ∧
    unrechtmaessigeOffenlegungVerstossArt90 true true .nein = .ja ∧
    unrechtmaessigeOffenlegungVerstossArt90 true true .ja = .nein ∧
    unrechtmaessigeOffenlegungVerstossArt90 true true .offen = .offen := by
  decide

/-- Art. 111 Abs. 2–5: Exakte Umsatz-Kipppunkte aller fünf Sanktionsstufen für juristische Personen
    ohne Rundungsverlust (Titel III/IV `12,5 %` kippt bei `40 Mio. EUR`, Titel V `5 %` und Art. 89–92
    `15 %` bei `100 Mio. EUR`, Art. 88 `2 %` bei `125 Mio. EUR`, Titel II `3 %` bei `166 666 667 EUR`)
    sowie Nachweis des Stichtagsbruchs nach Berichtigung `32023R1114R(03)` (`20240630 < 20241230 < 20250630`). -/
theorem art111_sanktionen_kipppunkte_und_stichtagsbruch :
    umsatzSchwelleDominiertFixbetrag .titelIII_ART 40_000_000 = false ∧
    umsatzSchwelleDominiertFixbetrag .titelIII_ART 40_000_001 = true ∧
    umsatzSchwelleDominiertFixbetrag .titelV_CASP 100_000_000 = false ∧
    umsatzSchwelleDominiertFixbetrag .titelV_CASP 100_000_001 = true ∧
    umsatzSchwelleDominiertFixbetrag .titelVI_Art89Bis92 100_000_000 = false ∧
    umsatzSchwelleDominiertFixbetrag .titelVI_Art89Bis92 100_000_001 = true ∧
    umsatzSchwelleDominiertFixbetrag .titelVI_Art88 125_000_000 = false ∧
    umsatzSchwelleDominiertFixbetrag .titelVI_Art88 125_000_001 = true ∧
    umsatzSchwelleDominiertFixbetrag .titelII 166_666_666 = false ∧
    umsatzSchwelleDominiertFixbetrag .titelII 166_666_667 = true ∧
    nationalesHoechstmassErfuelltArt111JurPerson .titelIII_ART 80_000_000 0 10_000_000 = true ∧
    nationalesHoechstmassErfuelltArt111JurPerson .titelIII_ART 80_000_000 0 9_999_999 = false ∧
    nationalesHoechstmassErfuelltArt111JurPerson .titelVI_Art89Bis92 10_000_000 10_000_000 30_000_000 = true ∧
    nationalesHoechstmassErfuelltArt111JurPerson .titelVI_Art89Bis92 10_000_000 10_000_000 29_999_999 = false ∧
    art111StrafrechtsOptOutStichtag < geltungsbeginnAllgemeinDatum ∧
    geltungsbeginnAllgemeinDatum < art111MitteilungsFristBerichtigt := by
  decide

/-- Cross-Act-Brücken zu `EuLawLean.DSGVO` und `EuLawLean.Verbandsklagen`:
    1. Bei schweren Marktmissbrauchsverstößen (Art. 89–92) übersteigt MiCAs umsatzbezogene
       Mindest-Höchstgrenze (`15 %`) die schwerste DSGVO-Stufe (`4 %` nach Art. 83 Abs. 5) um das
       Dreidreiviertelfache — bei einem Unternehmen mit `1 Mrd. EUR` Umsatz verlangt MiCA
       mindestens `150 Mio. EUR`, während DSGVO Art. 83 Abs. 5 bei `40 Mio. EUR` deckelt.
    2. Während die DSGVO (`Nr. (56)`) und die VRRL (`Nr. (37)`) in Anhang I der Verbandsklagen-RL
       stehen, ist MiCA nicht in Anhang I aufgenommen. -/
theorem art111_cross_act_dsgvo_und_verbandsklagen :
    nationalesHoechstmassErfuelltArt111JurPerson .titelVI_Art89Bis92 1_000_000_000 0 150_000_000 = true ∧
    nationalesHoechstmassErfuelltArt111JurPerson .titelVI_Art89Bis92 1_000_000_000 0 40_000_000 = false ∧
    EuLawLean.DSGVO.imBussgeldrahmenArt83 .stufe2 true 40_000_000 1_000_000_000 = true ∧
    EuLawLean.DSGVO.imBussgeldrahmenArt83 .stufe2 true 40_000_001 1_000_000_000 = false ∧
    EuLawLean.Verbandsklagen.anhangIStatusFormalisiert 20260802 .dsgvo_2016_679 = .direktInAnhangI 56 ∧
    EuLawLean.Verbandsklagen.anhangIStatusFormalisiert 20260802 .verbraucherrechte_2011_83 = .direktInAnhangI 37 ∧
    micaStatusInVerbandsklagenAnhangI = .nichtInAnhangI := by
  decide

end EuLawLean.MiCA
