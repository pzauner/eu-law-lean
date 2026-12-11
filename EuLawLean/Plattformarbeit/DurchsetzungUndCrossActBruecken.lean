import EuLawLean.Plattformarbeit.AlgorithmischesManagementUndVerbote
import EuLawLean.AIAct.GeltungUndVerbote
import EuLawLean.AIAct.HochrisikoUndGPAI
import EuLawLean.DSGVO.Betroffenenrechte
import EuLawLean.DSGVO.HaftungUndBussgeld
import EuLawLean.P2B.GeltungUndAGB
import EuLawLean.P2B.BeschwerdeMediationDurchsetzung
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen
import EuLawLean.Hinweisgeber.GeltungUndAnwendungsbereich
import EuLawLean.Hinweisgeber.SchutzUndCrossActBruecken

/-!
# Plattformarbeit-Richtlinie: Transparenz, Rechtsdurchsetzung, Sanktionen und Live-Cross-Act-Brücken (Art. 16–28 RL (EU) 2024/2831)

Rechtsakt: Richtlinie (EU) 2024/2831 des Europäischen Parlaments und des Rates vom 23. Oktober 2024
zur Verbesserung der Arbeitsbedingungen in der Plattformarbeit (ABl. L, 2024/2831 vom
11. 11. 2024; amtliche deutsche Amtsblatt-Erstfassung `32024L2831`).

Modelliert:
* **Art. 16 und Art. 17 (Transparenz und Meldung von Plattformarbeit):**
  - Meldung der von *Plattformbeschäftigten* geleisteten Arbeit an die zuständigen Behörden des
    Tätigkeitsmitgliedstaats (Art. 16);
  - Informationszugang für Behörden und Vertreter über Anzahl/Status, allgemeine Bedingungen,
    durchschnittliche Dauer/Stunden/Entgelt (nur auf Anfrage, Art. 17 Abs. 3) und Vermittler
    (Art. 17 Abs. 1–2) mit halbjährlicher Aktualisierungspflicht (`≤ 6` Monate regulär, bei
    KMU/Kleinstunternehmen mit nationaler Ausnahme `≤ 12` Monate, Art. 17 Abs. 4) sowie
    Klarstellungsanspruch (Art. 17 Abs. 5).
* **Art. 18–23 (Rechtsbehelfe, Vertretung, Kommunikationskanäle, Beweiszugang und Schutz vor
  Benachteiligung und Kündigung):**
  - Anspruch auf zeitnahe, wirksame, unparteiische Streitbeilegung und Schadensersatz auch nach
    Beendigung des Vertragsverhältnisses, unbeschadet Art. 79 und 82 DSGVO (Art. 18);
  - Verfahrensbeteiligung und Vertretung durch Vertreter und berechtigte juristische Personen,
    unbeschadet Art. 80 DSGVO (Art. 19);
  - Private und sichere digitale Kommunikationskanäle mit striktem Zugriffs- und Beobachtungsverbot
    der digitalen Arbeitsplattform (Art. 20);
  - Gerichtliche und behördliche Offenlegungsanordnung für Beweismittel in der Verfügungsgewalt der
    Plattform (Art. 21 Abs. 1) einschließlich vertraulicher Informationen mit Schutzmaßnahmen durch
    nationale Gerichte (Art. 21 Abs. 2);
  - Schutz vor Benachteiligung oder negativen Konsequenzen einschließlich Vertretern (Art. 22);
  - Kündigungs- und Vertragsbeendigungsschutz einschließlich Vorbereitungen (Art. 23 Abs. 1),
    unverzüglicher schriftlicher Begründung (Abs. 2), **Beweislastumkehr zugunsten der betroffenen
    Person** bei Anscheinstatsachen (Abs. 3) sowie Ausnahmen für Amtsermittlungsverfahren (Abs. 4)
    und Strafverfahren (Abs. 5).
* **Art. 24 (Aufsicht und Sanktionen — einschl. DSGVO-Bußgeldverweis):**
  - Zuständigkeit der Datenschutzaufsichtsbehörden (Art. 51 DSGVO) für die Überwachung und
    Durchsetzung der **Art. 7 bis 11** im Einklang mit Kap. VI, VII und VIII DSGVO (Art. 24 Abs. 1
    UAbs. 1);
  - **Einheitliche Bußgeldobergrenze gemäß Art. 83 Abs. 5 DSGVO** (`20 Mio. EUR` oder `4 %` des
    weltweiten Vorjahresumsatzes) für **sämtliche Verstöße gegen Art. 7 bis 11** — also
    einschließlich der DSFA-Pflicht des Art. 8 (Art. 24 Abs. 1 UAbs. 2)!
  - Innerstaatliche und grenzüberschreitende Behördenzusammenarbeit (Art. 24 Abs. 2–4), nationale
    Sanktionen für sonstige Verstöße (Abs. 5) sowie Sanktionen bei Weigerung, einer
    Statusentscheidung nachzukommen (Abs. 6 — mit **Sprachfassungs-Lesart
    `LesartArt24Abs6Entscheidung`**: DE „gerichtliche Entscheidung“ vs. EN *„legal ruling“* / FR
    *„décision légale“*).
* **Art. 25–28 (Tarifverhandlungen, Regressionsverbot und Grenzen tarifvertraglicher Abweichung):**
  - Regressionsverbot und Günstigkeitsprinzip (Art. 26);
  - Abschließender Katalog der tarifvertraglichen Abweichungsermächtigung (Art. 28): spezifischere
    Datenschutzregeln zu Art. 9–11 (Satz 1); tarifvertragliche Abweichungen unter Wahrung des
    Gesamtschutzniveaus nur von Art. 12, Art. 13 und — bei Art.-29-Abs.-4-Übertragung — Art. 17,
    **niemals** jedoch von den Verboten des Art. 7 oder der DSFA-Pflicht des Art. 8 (Satz 2).
* **Fünf Live-Cross-Act-Brücken** mit direkten Funktionsaufrufen in bestehende `EuLawLean`-Module:
  1. **Plattformarbeit-RL × KI-VO (`EuLawLean.AIAct.*`):**
     - Normkollision bei **Emotionserkennung am Arbeitsplatz**: Art. 5 Abs. 1 Buchst. f KI-VO
       erlaubt Emotionserkennung aus medizinischen oder Sicherheitsgründen, während **Art. 7 Abs. 1
       Buchst. a Plattformarbeit-RL** sie für digitale Arbeitsplattformen ausnahmslos verbietet
       (auch für Selbstständige);
     - Zeitstaffelung mit **Anhang III Nr. 4 KI-VO** (Beschäftigung/Personalmanagement):
       Plattformarbeit-RL ab `2. 12. 2026` vs. Anhang-III-Hochrisiko-KI nach Art. 113 Abs. 3
       Buchst. c Ziff. i KI-VO (i. d. F. VO (EU) 2026/1744) erst ab `2. 12. 2027` (exakt 1 Jahr
       Vorlauf).
  2. **Plattformarbeit-RL × DSGVO (`EuLawLean.DSGVO.*`):**
     - **Bußgeld-Eskalation bei der DSFA:** Art. 35 DSGVO unterliegt nach Art. 83 Abs. 4 Buchst. a
       DSGVO nur Stufe 1 (`10 Mio. EUR` / `2 %`), während Art. 24 Abs. 1 UAbs. 2 Plattformarbeit-RL
       auch Art. 8 (DSFA) dem höheren Rahmen des Art. 83 Abs. 5 DSGVO (`20 Mio. EUR` / `4 %`)
       unterstellt;
     - **Erweiterte Datenübertragbarkeit:** Art. 9 Abs. 6 Plattformarbeit-RL gewährt Portabilität
       auch für generierte Bewertungen und Beurteilungen, wo Art. 20 Abs. 1 DSGVO mangels
       Bereitstellung durch die betroffene Person scheitert;
     - **Kontobeendigung Art. 10 Abs. 5 vs. Art. 22 DSGVO:** Eine nach Art. 22 Abs. 2 Buchst. a
       DSGVO (Vertragserfüllung mit Abs.-3-Garantien) zulässige vollautomatisierte Kontobeendigung
       bleibt unter Art. 10 Abs. 5 Plattformarbeit-RL absolut verboten.
  3. **Plattformarbeit-RL × P2B-VO (`EuLawLean.P2B.*`):**
     - **Doppel-Ausschluss für gewerbliche Nutzer kleiner digitaler Arbeitsplattformen**
       (`< 50` Beschäftigte und `≤ 10 Mio. EUR` Umsatz/Bilanz): Art. 11 Abs. 5 Plattformarbeit-RL
       schließt den gesamten Art. 11 für P2B-gewerbliche Nutzer aus, während Art. 11 Abs. 5 P2B-VO
       kleine Online-Vermittlungsdienste vom internen P2B-Beschwerdemanagementsystem befreit —
       dagegen bleiben Art. 10 Abs. 5 Plattformarbeit-RL (Mensch-Vorbehalt) und Art. 4 P2B-VO
       (Begründungspflicht) anwendbar; bei Status-Umklassifizierung über Art. 5 entfällt die
       P2B-Gewerblichkeit und Art. 11 Plattformarbeit-RL greift voll ein.
  4. **Plattformarbeit-RL × Verbandsklagen-RL (`EuLawLean.Verbandsklagen.*`):**
     - Fehlende Aufnahme der Plattformarbeit-RL in Anhang I der RL (EU) 2020/1828 (und
       Verbraucher-Erfordernis des Art. 3 Nr. 1) → kollektiver Rechtsschutz erfolgt über **Art. 19
       Plattformarbeit-RL**, während flankierende Verbraucher-Datenschutz- bzw. KI-Verstöße direkt
       über Anhang I Nr. `(56)` (DSGVO) bzw. zweite Nr. `(68)` (KI-VO) erfasst sind.
  5. **Plattformarbeit-RL × Hinweisgeber-RL (`EuLawLean.Hinweisgeber.*`):**
     - Fehlende Aufnahme der Plattformarbeit-RL in den Anhang der RL (EU) 2019/1937 → rein
       arbeitsrechtliche Verstöße fallen unionsrechtlich nur unter Art. 22–23 Plattformarbeit-RL,
       während gleichzeitige DSGVO-Verstöße (Anhang Teil I.J Ziff. ii) oder KI-VO-Verstöße
       (Art. 87 KI-VO) zusätzlich den vollen Hinweisgeberschutz der RL (EU) 2019/1937 auslösen.

Lesarten:
* `LesartArt24Abs6Entscheidung`: `.deWortlautNurGerichtlich` (DE: „gerichtlichen Entscheidung“) vs.
  `.enFrWortlautJedeRechtlicheEntscheidung` (EN: *„legal ruling“*, FR: *„décision légale“* —
  erfasst je nach nationaler Ordnung auch verbindliche behördliche Statusentscheidungen).

Nicht modelliert:
* Konkrete nationale Sanktionskataloge und Bußgeldbemessungen nach Art. 24 Abs. 5–6.
* Nationales Prozess- und Beweisrecht einschließlich konkreter Schutzmaßnahmen für vertrauliche
  Informationen nach Art. 21 Abs. 2.
-/

namespace EuLawLean.Plattformarbeit

open EuLawLean

/-! ## Wörtliche Zitate (`32024L2831`, Art. 16–28) -/

def art16_zitat : Zitat := zitat "32024L2831" "Art. 16"
  "Die Mitgliedstaaten schreiben vor, dass digitale Arbeitsplattformen den zuständigen Behörden des \
  Mitgliedstaats, in dem die Arbeit ausgeführt wird, die von Plattformbeschäftigten geleistete \
  Arbeit melden, wobei sie die im Recht der betreffenden Mitgliedstaaten festgelegten Vorschriften \
  und Verfahren einhalten. Dieser Artikel berührt nicht die spezifischen Verpflichtungen nach dem \
  Unionsrecht, wonach bei grenzüberschreitenden Situationen die Arbeit den zuständigen Behörden des \
  Mitgliedstaats zu melden ist."

def art17_1_bis_4 : Zitat := zitat "32024L2831" "Art. 17 Abs. 1–4"
  "(1) Die Mitgliedstaaten stellen sicher, dass digitale Arbeitsplattformen folgende Informationen \
  den zuständigen Behörden und den Vertretern von Personen, die Plattformarbeit leisten, zur \
  Verfügung stellen: a) die Anzahl der Personen, die Plattformarbeit über die betreffende digitale \
  Arbeitsplattform leisten, aufgeschlüsselt nach dem Umfang ihrer Tätigkeit sowie ihrem Vertrags- \
  oder Beschäftigungsstatus, b) die von der digitalen Arbeitsplattform festgelegten und für diese \
  Vertragsverhältnisse geltenden allgemeinen Bedingungen, c) die durchschnittliche Dauer der \
  Tätigkeit, die durchschnittliche wöchentliche Zahl der geleisteten Arbeitsstunden pro Person und \
  das durchschnittliche Entgelt für die Tätigkeit von Personen, die regelmäßig Plattformarbeit über \
  die betreffende digitale Arbeitsplattform leisten, d) die Vermittler, mit denen die digitale \
  Arbeitsplattform in einem Vertragsverhältnis steht. (2) Die Mitgliedstaaten stellen sicher, dass \
  digitale Arbeitsplattformen den zuständigen Behörden Informationen über die von Personen, die \
  Plattformarbeit leisten, geleistete Arbeit und ihren Beschäftigungsstatus bereitstellen. (3) Die \
  Informationen gemäß Absatz 1 werden für jeden Mitgliedstaat bereitgestellt, in dem Personen über \
  die betreffende digitale Arbeitsplattform Plattformarbeit leisten. In Bezug auf Absatz 1 \
  Buchstabe c werden die Informationen nur auf Anfrage bereitgestellt. (4) Die Informationen gemäß \
  Absatz 1 werden mindestens alle sechs Monate aktualisiert, und in Bezug auf Absatz 1 Buchstabe b \
  jedes Mal, wenn die Bedingungen inhaltlich geändert werden. In Bezug auf digitale \
  Arbeitsplattformen, bei denen es sich um KMU, einschließlich Kleinstunternehmen handelt, können die \
  Mitgliedstaaten ungeachtet des Satzes 1 bestimmen, dass die in Absatz 1 genannten Informationen, \
  zumindest einmal pro Jahr aktualisiert werden müssen."

def art18_zitat : Zitat := zitat "32024L2831" "Art. 18"
  "Unbeschadet der Artikel 79 und 82 der Verordnung (EU) 2016/679 stellen die Mitgliedstaaten \
  sicher, dass Personen, die Plattformarbeit leisten, einschließlich jener, deren Arbeitsverhältnis \
  oder sonstiges Vertragsverhältnis beendet ist, Zugang zu zeitnaher, wirksamer und unparteiischer \
  Streitbeilegung und zu Rechtsbehelfen haben, einschließlich eines Anspruchs auf einen angemessenen \
  Ersatz des entstandenen Schadens, wenn die ihnen aufgrund dieser Richtlinie zustehenden Rechte \
  verletzt werden."

def art19_zitat : Zitat := zitat "32024L2831" "Art. 19"
  "Unbeschadet des Artikels 80 der Verordnung (EU) 2016/679 stellen die Mitgliedstaaten sicher, dass \
  Vertreter von Personen, die Plattformarbeit leisten, und juristische Personen, die im Einklang mit \
  dem nationalen Recht oder den nationalen Gepflogenheiten ein berechtigtes Interesse daran haben \
  die Rechte von Personen, die Plattformarbeit leisten, zu verteidigen, sich an allen Gerichts- oder \
  Verwaltungsverfahren beteiligen können, um die sich aus dieser Richtlinie ergebenden Rechte oder \
  Pflichten durchzusetzen. Die Mitgliedstaaten stellen sicher, dass diese Vertreter und juristischen \
  Personen in der Lage sind — im Einklang mit dem nationalen Recht und nationalen Gepflogenheiten — \
  im Namen oder zur Unterstützung einer oder mehrerer Plattformarbeit leistender Personen handeln, \
  wenn gegen Rechte oder Pflichten aus dieser Richtlinie verstoßen wird."

def art20_zitat : Zitat := zitat "32024L2831" "Art. 20"
  "Die Mitgliedstaaten ergreifen die erforderlichen Maßnahmen, um sicherzustellen, dass digitale \
  Arbeitsplattformen Personen, die Plattformarbeit leisten, die Möglichkeit bieten, über die \
  digitale Infrastruktur der digitalen Arbeitsplattformen oder über ähnlich wirksame Mittel privat \
  und sicher miteinander in Kontakt zu treten und miteinander zu kommunizieren sowie ihre Vertreter \
  zu kontaktieren oder von diesen kontaktiert zu werden, wobei die Verordnung (EU) 2016/679 \
  einzuhalten ist. Mitgliedstaaten verpflichten digitale Arbeitsplattformen, es zu unterlassen, auf \
  diese Kontakte und Kommunikation zuzugreifen oder diese zu beobachten."

def art21_1_bis_2 : Zitat := zitat "32024L2831" "Art. 21 Abs. 1–2"
  "(1) Die Mitgliedstaaten stellen sicher, dass die nationalen Gerichte oder zuständigen Behörden \
  in Verfahren betreffend die Bestimmungen der vorliegenden Richtlinie anordnen können, dass die \
  digitale Arbeitsplattform alle relevanten Beweismittel offenlegt, die sich in ihrer \
  Verfügungsgewalt befinden. (2) Die Mitgliedstaaten gewährleisten, dass die nationalen Gerichte \
  befugt sind, die Offenlegung von Beweismitteln, die vertrauliche Informationen enthalten, \
  anzuordnen, wenn sie diese als relevant für das Verfahren erachten. Sie gewährleisten, dass die \
  nationalen Gerichte bei der Anordnung der Offenlegung solcher Informationen über wirksame \
  Maßnahmen zu deren Schutz verfügen."

def art22_zitat : Zitat := zitat "32024L2831" "Art. 22"
  "Die Mitgliedstaaten führen die notwendigen Maßnahmen ein, um Personen, die Plattformarbeit \
  leisten, einschließlich ihrer Vertreter, vor jedweder Benachteiligung durch die digitale \
  Arbeitsplattform und vor jedweden negativen Konsequenzen zu schützen, denen sie ausgesetzt sind, \
  weil sie Beschwerde bei der digitalen Arbeitsplattform eingereicht oder ein Verfahren angestrengt \
  haben mit dem Ziel, die Einhaltung der in dieser Richtlinie vorgesehenen Rechte durchzusetzen."

def art23_1_bis_5 : Zitat := zitat "32024L2831" "Art. 23 Abs. 1–5"
  "(1) Die Mitgliedstaaten ergreifen die Maßnahmen, die erforderlich sind, um die Kündigung oder \
  Beendigung des Vertrags von Personen, die Plattformarbeit leisten oder vergleichbare Maßnahme \
  sowie jegliche Vorbereitungen hierfür zu untersagen, wenn diese Maßnahmen oder Vorbereitungen \
  damit begründet werden, dass diese Personen die in dieser Richtlinie vorgesehenen Rechte in \
  Anspruch genommen haben. (2) Plattformarbeit leistende Personen, die der Ansicht sind, dass ihnen \
  aufgrund der Inanspruchnahme der in dieser Richtlinie vorgesehenen Rechte gekündigt worden ist, \
  ihr Vertrag deshalb beendet worden ist, oder dass sie deshalb einer Maßnahme gleicher Wirkung \
  ausgesetzt sind, können von der digitalen Arbeitsplattform verlangen, dass sie hinreichend genau \
  bezeichnete Gründe für die Kündigung, die Beendigung des Vertrags oder die vergleichbare Maßnahme \
  anführt. Die digitale Arbeitsplattform legt diese Gründe unverzüglich schriftlich dar. (3) Die \
  Mitgliedstaaten ergreifen die Maßnahmen, die erforderlich sind, um sicherzustellen, dass in \
  Fällen, in denen die in Absatz 2 genannten Personen, die Plattformarbeit leisten, vor einem Gericht \
  oder einer anderen zuständigen Behörde oder Stelle Tatsachen anführen, die darauf schließen lassen, \
  dass eine solche Kündigung, Beendigung des Vertrags oder vergleichbare Maßnahme erfolgt ist, die \
  digitale Arbeitsplattform nachzuweisen hat, dass die Kündigung, Beendigung des Vertrags oder \
  vergleichbare Maßnahme aus anderen als den in Absatz 1 angeführten Gründen erfolgt ist. (4) Die \
  Mitgliedstaaten sind nicht verpflichtet, Absatz 3 auf Verfahren anzuwenden, in denen die \
  Ermittlung des Sachverhalts dem Gericht oder einer anderen zuständigen Behörde oder Stelle \
  obliegt. (5) Sofern von den Mitgliedstaaten nicht anders geregelt, findet Absatz 3 in \
  Strafverfahren keine Anwendung."

def art24_1 : Zitat := zitat "32024L2831" "Art. 24 Abs. 1"
  "(1) Die für die Überwachung der Anwendung der Verordnung (EU) 2016/679 zuständige(n) \
  Aufsichtsbehörde(n) ist/sind auch für die Überwachung und Durchsetzung der Anwendung der Artikel 7 \
  bis 11 dieser Richtlinie auf Datenschutzangelegenheiten im Einklang mit den einschlägigen \
  Bestimmungen der Kapitel VI, VII und VIII der Verordnung (EU) 2016/679 zuständig. Die Obergrenze \
  für Bußgelder gemäß Artikel 83 Absatz 5 der genannten Verordnung findet auf Verstöße gegen die \
  Artikel 7 bis 11 der vorliegenden Richtlinie Anwendung."

def art24_5_bis_6 : Zitat := zitat "32024L2831" "Art. 24 Abs. 5–6"
  "(5) Unbeschadet der Anwendung der in Absatz 1 genannten Verordnung (EU) 2016/679 legen die \
  Mitgliedstaaten Regeln für Sanktionen fest, die bei Verstößen gegen nationale Rechtsvorschriften, \
  welche gemäß Bestimmungen dieser Richtlinie erlassen wurden, oder bei Verstößen gegen bereits \
  geltende einschlägige Vorschriften über Rechte, die unter diese Richtlinie fallen, anwendbar sind. \
  Die Sanktionen müssen wirksam, abschreckend und verhältnismäßig zur Art, Schwere und Dauer des \
  Verstoßes des Unternehmens und der Zahl der betroffenen Arbeitnehmer sein. (6) Im Fall von \
  Verstößen im Zusammenhang mit der Weigerung digitaler Arbeitsplattformen, einer gerichtlichen \
  Entscheidung zur Bestimmung des korrekten Beschäftigungsstatus von Personen, die Plattformarbeit \
  leisten, nachzukommen, sehen die Mitgliedstaaten Sanktionen vor, die auch finanzielle Sanktionen \
  umfassen können."

def art26_1_bis_3 : Zitat := zitat "32024L2831" "Art. 26 Abs. 1–3"
  "(1) Diese Richtlinie rechtfertigt nicht die Verringerung des den Plattformbeschäftigten in den \
  Mitgliedstaaten bereits jetzt gewährten allgemeinen Schutzniveaus, einschließlich in Bezug auf \
  bestehende Verfahren zur Bestimmung des korrekten Beschäftigungsstatus von Personen, die \
  Plattformarbeit leisten, sowie in Bezug auf bestehende Vorrechte ihrer Vertreter. (2) Diese \
  Richtlinie berührt nicht das Recht der Mitgliedstaaten, im Einklang mit den Zielen dieser \
  Richtlinie für Plattformbeschäftigte günstigere Rechts- oder Verwaltungsvorschriften anzuwenden \
  oder zu erlassen oder die Anwendung von für die Plattformbeschäftigten günstigeren Kollektiv- bzw. \
  Tarifverträgen zu fördern oder zuzulassen. (3) Diese Richtlinie lässt andere Rechte unberührt, die \
  Plattformarbeit leistenden Personen durch andere Rechtsakte der Union erteilt worden sind."

def art28_zitat : Zitat := zitat "32024L2831" "Art. 28"
  "Die Mitgliedstaaten können gemäß Artikel 26 Absatz 1 durch Gesetz oder durch Kollektiv- bzw. \
  Tarifverträge spezifischere Vorschriften vorsehen, um den Schutz der Rechte und Freiheiten bei der \
  Verarbeitung personenbezogener Daten von Personen, die Plattformarbeit leisten, gemäß den Artikeln \
  9, 10 und 11 zu gewährleisten. Die Mitgliedstaaten können den Sozialpartnern gestatten, im Einklang \
  mit dem nationalen Recht oder den nationalen Gepflogenheiten Kollektiv- bzw. Tarifverträge \
  beizubehalten, auszuhandeln, zu schließen und durchzusetzen, bei denen — unter Wahrung des \
  generellen Schutzniveaus für die Plattformbeschäftigten — Regelungen bezüglich der Plattformarbeit \
  getroffen werden, die von den in den Artikeln 12 und 13 genannten Regelungen und, wenn sie den \
  Sozialpartnern gemäß Artikel 29 Absatz 4 ihre Durchführung übertragen, von den in Artikel 17 \
  genannten Regelungen abweichen."

/-! ## Transparenz (Art. 16–17), Kommunikation (Art. 20), Beweiszugang (Art. 21) & Schutz (Art. 22–23) -/

/-- Art. 17 Abs. 4: Maximales Aktualisierungsintervall in Monaten für Informationen nach Art. 17
    Abs. 1: regulär `6` Monate; bei KMU (einschließlich Kleinstunternehmen) mit nationaler
    Ausnahmeregelung `12` Monate. -/
def aktualisierungsFristMonateArt17Abs4 (istKmuMitNationalerAusnahme : Bool) : Nat :=
  if istKmuMitNationalerAusnahme then 12 else 6

/-- Hält die digitale Arbeitsplattform das Aktualisierungsintervall nach Art. 17 Abs. 4 ein
    (einschließlich sofortiger Aktualisierung bei inhaltlicher Änderung der allgemeinen Bedingungen
    nach Art. 17 Abs. 1 Buchst. b)? -/
def aktualisierungKonformArt17Abs4
    (istKmuMitNationalerAusnahme : Bool)
    (monateSeitLetzterAktualisierung : Nat)
    (agbInhaltlichGeaendertOhneAktualisierung : Bool := false) : Bool :=
  !agbInhaltlichGeaendertOhneAktualisierung &&
  decide (monateSeitLetzterAktualisierung ≤ aktualisierungsFristMonateArt17Abs4 istKmuMitNationalerAusnahme)

/-- Art. 20: Sachverhaltslage zur Prüfung der Konformität digitaler Kommunikationskanäle. -/
structure KommunikationskanalLageArt20 where
  /-- Kanal über digitale Infrastruktur oder ähnlich wirksame Mittel bereitgestellt. -/
  kanalBereitgestellt : Bool
  /-- Privater und sicherer Austausch untereinander sowie Kontakt zu/von Vertretern möglich. -/
  privatSicherUndVertreterKontakt : Bool
  /-- DSGVO-Konformität gewahrt. -/
  dsgvoKonform : Option Bool := some true
  /-- Greift die digitale Arbeitsplattform auf Kontakte/Kommunikation zu oder beobachtet sie?
      (Art. 20 Satz 2: striktes Unterlassungsgebot!) -/
  plattformGreiftZuOderBeobachtet : Bool := false
deriving DecidableEq, Repr

/-- Art. 20: Konformität des digitalen Kommunikationskanals (Zugriff oder Beobachtung durch die
    Plattform führt zwingend zu `.nein`). -/
def kommunikationskanalKonformArt20 (k : KommunikationskanalLageArt20) : Ergebnis :=
  if !k.kanalBereitgestellt || !k.privatSicherUndVertreterKontakt || k.plattformGreiftZuOderBeobachtet then
    .nein
  else
    vonOption k.dsgvoKonform

/-- Anordnende Stelle bei der Beweismitteloffenlegung nach **Art. 21 Abs. 1–2**. -/
inductive AnordnungsStelleArt21 where
  | nationalesGericht
  | zustaendigeBehoerde
deriving DecidableEq, Repr

/-- Art. 21 Abs. 1–2: Besteht eine unionsrechtlich vorgeschriebene Offenlegungsbefugnis gegenüber
    der digitalen Arbeitsplattform?
    * Für nicht vertrauliche relevante Beweismittel: sowohl nationale Gerichte als auch zuständige
      Behörden (Art. 21 Abs. 1).
    * Für Beweismittel, die **vertrauliche Informationen** enthalten: Art. 21 Abs. 2 verpflichtet
      die Mitgliedstaaten ausdrücklich nur hinsichtlich **nationaler Gerichte** (mit wirksamen
      Schutzmaßnahmen); für Verwaltungsbehörden bleibt eine Offenlegungsbefugnis für vertrauliche
      Daten unionsrechtlich offen (`.offen`, richtet sich nach nationalem Recht). -/
def offenlegungsBefugnisArt21
    (stelle : AnordnungsStelleArt21)
    (relevantUndInVerfuegungsgewalt : Bool)
    (enthaeltVertraulicheInformationen : Bool)
    (wirksameSchutzmassnahmenVerfuegbar : Bool := true) : Ergebnis :=
  if !relevantUndInVerfuegungsgewalt then .nein
  else if !enthaeltVertraulicheInformationen then .ja
  else
    match stelle with
    | .nationalesGericht => vonBool wirksameSchutzmassnahmenVerfuegbar
    | .zustaendigeBehoerde => .offen

/-- Verfahrensart für die Beweislastumkehr beim Kündigungsschutz nach **Art. 23 Abs. 3–5**. -/
inductive VerfahrensartArt23 where
  /-- Reguläres arbeits- oder zivilgerichtliches Verfahren (Beibringungsgrundsatz). -/
  | regulaeresGerichtsOderBehoerdenverfahren
  /-- Art. 23 Abs. 4: Amtsermittlungsverfahren (Mitgliedstaaten nicht zur Anwendung des Abs. 3
      verpflichtet). -/
  | amtsermittlungsverfahren
  /-- Art. 23 Abs. 5: Strafverfahren (Abs. 3 gilt nur bei ausdrücklicher nationaler Anordnung). -/
  | strafverfahren
deriving DecidableEq, Repr

/-- Sachverhaltslage für den Kündigungs- und Vertragsbeendigungsschutz nach **Art. 23 Abs. 1–5**. -/
structure KuendigungsschutzLageArt23 where
  verfahrensart : VerfahrensartArt23 := .regulaeresGerichtsOderBehoerdenverfahren
  /-- Gilt die Beweislastumkehr kraft nationalen Rechts auch in Amtsermittlungs- oder
      Strafverfahren (Art. 23 Abs. 4–5)? -/
  nationaleErstreckungAbs4Oder5 : Option Bool := some false
  /-- Hat die betroffene Person Tatsachen angeführt, die auf eine unzulässige Kündigung,
      Vertragsbeendigung oder vergleichbare Maßnahme wegen Rechtsausübung schließen lassen
      (Art. 23 Abs. 3)? -/
  anscheinstatsachenAngeführt : Bool
  /-- Hat die digitale Arbeitsplattform nachgewiesen, dass die Maßnahme auf anderen als den in
      Art. 23 Abs. 1 genannten Gründen beruhte? -/
  plattformBeweistAndereGruende : Option Bool
deriving DecidableEq, Repr

/-- Prüft nach **Art. 23 Abs. 1 und 3–5**, ob die Kündigung, Vertragsbeendigung oder vergleichbare
    Maßnahme kraft Beweislastumkehr als verboten gilt (`.ja` = unzulässige Repressalien-Kündigung;
    `.nein` = zulässig, da Plattform andere Gründe bewiesen hat; `.offen` = reguläre Beweislast
    oder offene Beweiswürdigung). -/
def kuendigungUnzulaessigArt23 (k : KuendigungsschutzLageArt23) : Ergebnis :=
  let beweislastUmkehrGilt : Ergebnis :=
    match k.verfahrensart with
    | .regulaeresGerichtsOderBehoerdenverfahren => .ja
    | .amtsermittlungsverfahren | .strafverfahren => vonOption k.nationaleErstreckungAbs4Oder5
  match beweislastUmkehrGilt with
  | .ja =>
    if !k.anscheinstatsachenAngeführt then .offen
    else ergebnisNicht (vonOption k.plattformBeweistAndereGruende)
  | .nein | .offen => .offen

/-! ## Aufsicht, Sanktionen (Art. 24) und tarifvertragliche Abweichungsgrenzen (Art. 28) -/

/-- Regelungsgegenstand innerhalb der Plattformarbeit-RL für die Zuordnung des Sanktionsregimes
    nach **Art. 24 Abs. 1 vs. Abs. 5–6**. -/
inductive VerstossArtikelPlattformRL where
  | art7VerboteneDatenverarbeitung
  | art8DatenschutzFolgenabschaetzung
  | art9TransparenzUndPortabilitaet
  | art10MenschlicheAufsichtUndKontobeendigung
  | art11MenschlicheUeberpruefung
  | art12Bis14ArbeitsschutzUndBeteiligung
  | art16Bis17MeldungUndInformation
  | art20Bis23KommunikationBeweisSchutz
  | weigerungStatusentscheidungArt24Abs6
deriving DecidableEq, Repr

/-- Unterliegt ein Verstoß gegen diesen Artikel der Plattformarbeit-RL der Aufsicht der
    Datenschutzaufsichtsbehörden (Art. 51 DSGVO) und der **Bußgeldobergrenze des Art. 83 Abs. 5
    DSGVO** (`20 Mio. EUR` oder `4 %` des weltweiten Vorjahresumsatzes) gemäß **Art. 24 Abs. 1**? -/
def unterliegtArt83Abs5DSGVOBussgeldArt24Abs1 : VerstossArtikelPlattformRL → Bool
  | .art7VerboteneDatenverarbeitung
  | .art8DatenschutzFolgenabschaetzung
  | .art9TransparenzUndPortabilitaet
  | .art10MenschlicheAufsichtUndKontobeendigung
  | .art11MenschlicheUeberpruefung => true
  | .art12Bis14ArbeitsschutzUndBeteiligung
  | .art16Bis17MeldungUndInformation
  | .art20Bis23KommunikationBeweisSchutz
  | .weigerungStatusentscheidungArt24Abs6 => false

/-- **Sprachfassungs-Lesart zu Art. 24 Abs. 6** (Sanktionen bei Weigerung digitaler
    Arbeitsplattformen, einer Entscheidung zur Bestimmung des korrekten Beschäftigungsstatus
    nachzukommen):
    * `.deWortlautNurGerichtlich`: DE spricht enger von „einer **gerichtlichen** Entscheidung“.
    * `.enFrWortlautJedeRechtlicheEntscheidung`: EN (*„a **legal ruling**“*) und FR (*„une
      **décision légale**“*) umfassen je nach nationaler Ordnung auch verbindliche behördliche
      Statusentscheidungen (vgl. Art. 5 Abs. 3 und 5). -/
inductive LesartArt24Abs6Entscheidung where
  | deWortlautNurGerichtlich
  | enFrWortlautJedeRechtlicheEntscheidung
deriving DecidableEq, Repr

/-- Löst die Weigerung der Plattform, einer verbindlichen behördlichen Statusentscheidung
    (keine Gerichtsentscheidung) nachzukommen, die Sanktionspflicht des Art. 24 Abs. 6 aus? -/
def sanktionArt24Abs6BeiBehoerdenentscheidung (l : LesartArt24Abs6Entscheidung) : Ergebnis :=
  match l with
  | .deWortlautNurGerichtlich => .nein
  | .enFrWortlautJedeRechtlicheEntscheidung => .ja

/-- Art. 28: Zulässigkeit einer tarifvertraglichen **Abweichung** (Satz 2) von einzelnen Artikeln
    unter Wahrung des generellen Schutzniveaus für Plattformbeschäftigte:
    * Zulässig bei **Art. 12** und **Art. 13** sowie — wenn die Durchführung gemäß Art. 29 Abs. 4
      den Sozialpartnern übertragen wurde — bei **Art. 17**.
    * **Unzulässig** (`.nein`) bei **Art. 7** (absolute Datenverarbeitungsverbote) und **Art. 8**
      (DSFA-Pflicht); zu Art. 9–11 erlaubt Art. 28 Satz 1 lediglich *spezifischere Schutzvorschriften*
      gemäß Art. 26 Abs. 1, keine Abweichungen nach unten. -/
def tarifvertraglicheAbweichungZulaessigArt28
    (artikel : VerstossArtikelPlattformRL)
    (durchfuehrungUebertragenArt29Abs4 : Bool)
    (gesamtschutzniveauGewahrt : Option Bool) : Ergebnis :=
  match artikel with
  | .art12Bis14ArbeitsschutzUndBeteiligung => vonOption gesamtschutzniveauGewahrt
  | .art16Bis17MeldungUndInformation =>
    if durchfuehrungUebertragenArt29Abs4 then vonOption gesamtschutzniveauGewahrt else .nein
  | .art7VerboteneDatenverarbeitung
  | .art8DatenschutzFolgenabschaetzung
  | .art9TransparenzUndPortabilitaet
  | .art10MenschlicheAufsichtUndKontobeendigung
  | .art11MenschlicheUeberpruefung
  | .art20Bis23KommunikationBeweisSchutz
  | .weigerungStatusentscheidungArt24Abs6 => .nein

/-! ## Live-Cross-Act-Brücke 1: Plattformarbeit-RL × KI-VO (`EuLawLean.AIAct.*`) -/

/-- **Live-Brücke 1A (Emotionserkennung am Arbeitsplatz: Art. 7 Abs. 1 Buchst. a Plattformarbeit-RL
    vs. Art. 5 Abs. 1 Buchst. f KI-VO):**
    Liefert das Paar `(verbotenNachKIVOArt5_1f, verbotenNachPlattformRLArt7_1a)` für ein
    automatisiertes Emotionserkennungssystem am Arbeitsplatz am Stichtag `datum`.
    * Bei `medizinischeOderSicherheitsgruende = true` (z. B. Müdigkeits- oder Stressüberwachung
      von Plattformfahrern aus Verkehrssicherheitsgründen) greift die ausdrückliche Ausnahme des
      **Art. 5 Abs. 1 Buchst. f KI-VO** (`AIAct.nachArt5Verboten ... = .nein`).
    * **Art. 7 Abs. 1 Buchst. a Plattformarbeit-RL** kennt hingegen **keine** medizinische oder
      Sicherheitsausnahme und verbietet die Verarbeitung (ab Umsetzungsstichtag `2. 12. 2026`)
      absolut (`.ja`) — sowohl für Plattformbeschäftigte als auch für Selbstständige! -/
def brueckeEmotionserkennungKIVOVsPlattformRL
    (datum : DatumZahl)
    (medizinischeOderSicherheitsgruende : Bool)
    (status : BeschaeftigungsstatusArt1Und2) : Ergebnis × Ergebnis :=
  let verbotenKIVO :=
    AIAct.nachArt5Verboten datum
      (.emotionserkennungArbeitBildung true medizinischeOderSicherheitsgruende)
  let verbotenPlattformRL :=
    if datum < stichtagUmsetzung then .nein
    else
      verarbeitungVerbotenArt7
        { verarbeitungsart := .emotionalerOderPsychischerZustand
          systemtyp := .automatisiertesBeobachtungssystem
          status := status
          medizinischeOderSicherheitsgruende := medizinischeOderSicherheitsgruende }
  (verbotenKIVO, verbotenPlattformRL)

/-- **Live-Brücke 1B (Hochrisiko-KI nach Anhang III Nr. 4 KI-VO vs. Art. 7–11 Plattformarbeit-RL):**
    Gegenüberstellung der zeitlichen Anwendbarkeit am `datum` für ein algorithmisches
    Personal- und Aufgabenverteilungssystem einer digitalen Arbeitsplattform (mit Profiling):
    * Plattformarbeit-RL (Art. 7–11 einschl. Pflicht-DSFA Art. 8 und Mensch-Vorbehalt Art. 10 Abs. 5)
      gilt ab dem **`2. Dezember 2026`** (`20261202`, Art. 29 Abs. 1).
    * Hochrisiko-KI nach **Art. 6 Abs. 2 i. V. m. Anhang III Nr. 4 KI-VO** gilt gemäß
      Art. 113 Abs. 3 Buchst. c Ziff. i KI-VO (i. d. F. VO (EU) 2026/1744) erst ab dem
      **`2. Dezember 2027`** (`20271202`) — exakt ein Jahr später! -/
def brueckeHochrisikoAnhangIIINr4VsPlattformRL (datum : DatumZahl) : Bool × Ergebnis :=
  let plattformRLAktiv := umsetzungsfristErreichtAmDatum datum
  let kiVOHochrisiko :=
    AIAct.hochrisikoAnhangIIISchiene .kumulativ datum
      { bereich := .beschaeftigungUndPersonal
        anwendungsfallErfuellt := true
        profilingNatuerlicherPersonen := true }
  (plattformRLAktiv, kiVOHochrisiko)

/-! ## Live-Cross-Act-Brücke 2: Plattformarbeit-RL × DSGVO (`EuLawLean.DSGVO.*`) -/

/-- **Live-Brücke 2A (Bußgeld-Eskalation bei der DSFA: Art. 24 Abs. 1 UAbs. 2 Plattformarbeit-RL
    vs. Art. 83 Abs. 4 Buchst. a & Abs. 5 DSGVO):**
    Berechnet für dieselbe Geldbuße `busseEuro` bei einem Unternehmen mit `jahresumsatzEuro` das
    Paar `(zulaessigUnterArt83Abs4DSGVOFuerArt35DSFA, zulaessigUnterArt24Abs1PlattformRLFuerArt8DSFA)`.
    Während ein isolierter DSFA-Verstoß nach Art. 35 DSGVO unter **Art. 83 Abs. 4 Buchst. a DSGVO**
    nur der **Stufe 1** (`10 Mio. EUR` / `2 %`) unterliegt, ordnet **Art. 24 Abs. 1 UAbs. 2
    Plattformarbeit-RL** pauschal für alle Art. 7–11 — einschließlich **Art. 8 (DSFA)** — die
    Obergrenze des **Art. 83 Abs. 5 DSGVO (Stufe 2: `20 Mio. EUR` / `4 %`)** an! -/
def brueckeDsfaBussgeldArt24Abs1VsArt83DSGVO
    (busseEuro jahresumsatzEuro : Nat) : Ergebnis × Ergebnis :=
  let stufeDSGVOArt35 :=
    DSGVO.VerstossKategorieArt83.pflichtenVerantwortlicherOderAuftragsverarbeiter.stufe
  let dsgvoArt35Zulaessig :=
    DSGVO.art83GeldbusseZulaessig stufeDSGVOArt35 true busseEuro jahresumsatzEuro
  let plattformArt8Zulaessig :=
    if unterliegtArt83Abs5DSGVOBussgeldArt24Abs1 .art8DatenschutzFolgenabschaetzung then
      DSGVO.art83GeldbusseZulaessig .stufe2 true busseEuro jahresumsatzEuro
    else
      .offen
  (dsgvoArt35Zulaessig, plattformArt8Zulaessig)

/-- **Live-Brücke 2B (Erweiterte Datenübertragbarkeit: Art. 9 Abs. 6 Plattformarbeit-RL vs. Art. 20
    DSGVO):**
    Prüft für durch Plattformarbeit generierte Daten (insbesondere Bewertungen und Beurteilungen,
    die nicht von der betroffenen Person selbst „bereitgestellt“ wurden) parallel Art. 20 Abs. 1
    DSGVO (`DSGVO.art20ErhaltAnspruch`) und Art. 9 Abs. 6 Plattformarbeit-RL
    (`portabilitaetAnspruchArt9Abs6`). -/
def brueckePortabilitaetBewertungenDSGVOVsPlattformRL : Ergebnis × Ergebnis :=
  let dsgvoArt20 :=
    DSGVO.art20ErhaltAnspruch
      { vonBetroffenerBereitgestellt := false
        rechtsgrundlage := .vertragArt6Abs1b
        automatisiert := true
        erforderlichFuerOeffentlicheAufgabe := false
        beeintraechtigtRechteAnderer := .nein }
  let plattformArt9Abs6 :=
    portabilitaetAnspruchArt9Abs6
      { durchPlattformarbeitGeneriert := true
        beeintraechtigtRechteDienstleistungsempfaenger := some false
        direktuebermittlungAnDrittenVerlangt := true }
  (dsgvoArt20, plattformArt9Abs6)

/-- **Live-Brücke 2C (Vollautomatisierte Kontobeendigung: Art. 10 Abs. 5 Plattformarbeit-RL vs.
    Art. 22 DSGVO):**
    Eine ausschließlich automatisierte Kontobeendigung kann unter Art. 22 Abs. 2 Buchst. a und
    Abs. 3 DSGVO (Vertragserfüllung mit nachträglichen Mindestgarantien) zulässig sein, verstößt
    aber gegen den absoluten Mensch-Vorbehalt des **Art. 10 Abs. 5 Plattformarbeit-RL** — auch bei
    Selbstständigen ohne Arbeitsverhältnis! -/
def brueckeKontobeendigungArt22DSGVOVsArt10Abs5PlattformRL
    (status : BeschaeftigungsstatusArt1Und2) : Ergebnis × Ergebnis :=
  let dsgvoArt22 :=
    DSGVO.art22EntscheidungZulaessig
      { entscheidungImSinneArt22 := .ja
        ausschliesslichAutomatisiert := .ja
        rechtlicheOderErheblicheWirkung := .ja
        ausnahme := .vertrag .ja
        garantienAbs3 :=
          { eingreifenEinerPerson := true
            darlegungEigenerStandpunkt := true
            anfechtungEntscheidung := true
            angemesseneMassnahmenGesamt := .ja } }
  let plattformArt10Abs5 :=
    entscheidungZulaessigArt10Abs5 .beendigungVertragOderKonto false status false
  (dsgvoArt22, plattformArt10Abs5)

/-! ## Live-Cross-Act-Brücke 3: Plattformarbeit-RL × P2B-VO (`EuLawLean.P2B.*`) -/

/-- **Live-Brücke 3 (Doppel-Ausschluss für gewerbliche Nutzer auf kleinen digitalen
    Arbeitsplattformen: Art. 11 Abs. 5 Plattformarbeit-RL × Art. 11 Abs. 5 P2B-VO):**
    Liefert das Quadrupel:
    1. Anwendbarkeit des **Art. 11 Plattformarbeit-RL** (`art11Anwendbar`);
    2. Pflicht zum internen Beschwerdesystem nach **Art. 11 P2B-VO**
       (`P2B.beschwerdesystemPflichtArt11`);
    3. Fortgeltung des Mensch-Vorbehalts nach **Art. 10 Abs. 5 Plattformarbeit-RL** für eine
       vollautomatisierte Kontobeendigung (`entscheidungZulaessigArt10Abs5`);
    4. Konformität einer ordentlichen P2B-Kontobeendigung mit 30-Tage-Vorlauf nach **Art. 4 Abs. 2
       P2B-VO** (`P2B.massnahmeKonformArt4`). -/
def brueckeP2BVsPlattformRL
    (istGewerblicherNutzerP2B : Bool)
    (kmu : P2B.KmuKennzahlen) : Ergebnis × Ergebnis × Ergebnis × Ergebnis :=
  let plattformArt11 := art11Anwendbar istGewerblicherNutzerP2B
  let p2bArt11 := P2B.beschwerdesystemPflichtArt11 .onlineVermittlungsdienst kmu
  let plattformArt10Abs5 :=
    entscheidungZulaessigArt10Abs5 .beendigungVertragOderKonto false
      .selbststaendigerOhneArbeitsverhaeltnis istGewerblicherNutzerP2B
  let p2bArt4Beendigung30Tage :=
    P2B.massnahmeKonformArt4 .analogAbs1 (P2B.standardBeendigung 30)
  (plattformArt11, p2bArt11, plattformArt10Abs5, p2bArt4Beendigung30Tage)

/-! ## Live-Cross-Act-Brücke 4: Plattformarbeit-RL × Verbandsklagen-RL (`EuLawLean.Verbandsklagen.*`) -/

/-- **Live-Brücke 4 (Kollektiver Rechtsschutz: Art. 19 Plattformarbeit-RL vs. Verbandsklagen-RL
    (EU) 2020/1828):**
    Prüft am Stichtag `datum`:
    1. Eröffnung der Verbandsklagen-RL für einen isolierten Verstoß gegen die Plattformarbeit-RL
       (nicht in Anhang I RL (EU) 2020/1828 gelistet → `.nein`);
    2. Verbrauchereigenschaft einer Person, die beruflich/erwerbsmäßig Plattformarbeit leistet
       (`Verbandsklagen.istVerbraucherArt3Nr1` → `.nein`);
    3. Anhang-I-Status der flankierenden Datenschutz- und KI-Rechtsakte (`DSGVO` Nr. `(56)`,
       `AI Act` zweite Nr. `(68)`). -/
def brueckeVerbandsklagenVsPlattformRL (datum : DatumZahl) :
    Ergebnis × Ergebnis × Verbandsklagen.AnhangIStatus × Verbandsklagen.AnhangIStatus :=
  let verbandsklagePlattformRL :=
    Verbandsklagen.anwendungsbereichEroeffnetArt2
      { verstossDurchUnternehmer := some true
        normInAnhangI := false
        kollektivinteressenVerbraucherBetroffenOderBedroht := some false
        zeitstatus := .fortdauernd
        nationaleAusdehnungErwG18 := false }
  let plattformarbeiterAlsVerbraucher :=
    Verbandsklagen.istVerbraucherArt3Nr1
      { natuerlichePerson := true
        ausserhalbGewerblicherGeschaeftlicherBeruflicherTaetigkeit := some false }
  let dsgvoStatus := Verbandsklagen.anhangIStatusFormalisiert datum .dsgvo_2016_679
  let kiVOStatus := Verbandsklagen.anhangIStatusFormalisiert datum .aiAct_2024_1689
  (verbandsklagePlattformRL, plattformarbeiterAlsVerbraucher, dsgvoStatus, kiVOStatus)

/-! ## Live-Cross-Act-Brücke 5: Plattformarbeit-RL × Hinweisgeber-RL (`EuLawLean.Hinweisgeber.*`) -/

/-- **Live-Brücke 5 (Meldeschutz: Art. 22–23 Plattformarbeit-RL vs. Hinweisgeber-RL (EU) 2019/1937):**
    Die Plattformarbeit-RL ist **nicht** im Anhang der Hinweisgeber-RL (EU) 2019/1937 aufgeführt:
    1. Rein arbeitsrechtlicher Verstoß gegen die Plattformarbeit-RL ohne nationale Ausdehnung nach
       Art. 2 Abs. 2 RL (EU) 2019/1937 → `Hinweisgeber.sachlichErfasstArt2` liefert `.nein` (bei
       ungeklärtem nationalem Recht `.offen`); unionsrechtlich greift allein der spezifische
       Schutz nach Art. 22–23 (sowie Art. 20) Plattformarbeit-RL.
    2. Betrifft derselbe Vorgang zugleich die **DSGVO** (Anhang Teil I.J Ziff. ii) oder die
       **KI-VO** (Art. 87 KI-VO), greift der volle Hinweisgeberschutz der RL (EU) 2019/1937
       kumulativ (`.ja`)! -/
def brueckeHinweisgeberVsPlattformRL (nationaleAusdehnungArt2Abs2 : Option Bool) :
    Ergebnis × Ergebnis × Ergebnis × Hinweisgeber.AnhangStellung × Hinweisgeber.AnhangStellung :=
  let reinPlattformArbeitsrecht :=
    Hinweisgeber.sachlichErfasstArt2 .nichtInArt2Abs1 nationaleAusdehnungArt2Abs2
  let mitDSGVOVerstoss :=
    Hinweisgeber.sachlichErfasstArt2 (.anhangRechtsakt .datenschutzUndNetzsicherheit)
  let mitKIVOVerstoss :=
    Hinweisgeber.sachlichErfasstArt2 .erstreckungDurchAnwendungsbefehlAusserhalbAnhang
  let dsgvoAnhang := Hinweisgeber.anhangStellung .dsgvo_2016_679
  let kiVOAnhang := Hinweisgeber.anhangStellung .kiVO_2024_1689
  (reinPlattformArbeitsrecht, mitDSGVOVerstoss, mitKIVOVerstoss, dsgvoAnhang, kiVOAnhang)

/-! ## Schwellen-, Grenz- und Cross-Act-Beweise -/

/-- Art. 17 Abs. 4: Beidseitige Aktualisierungsfristen (`6` vs. `7` Monate regulär; `12` vs. `13`
    Monate bei KMU mit nationaler Ausnahmeregelung) sowie sofortige Aktualisierungspflicht bei
    inhaltlicher AGB-Änderung. -/
theorem art17_abs4_aktualisierungsfristen_beidseitig :
    aktualisierungKonformArt17Abs4 false 6 false = true ∧
    aktualisierungKonformArt17Abs4 false 7 false = false ∧
    aktualisierungKonformArt17Abs4 true 12 false = true ∧
    aktualisierungKonformArt17Abs4 true 13 false = false ∧
    aktualisierungKonformArt17Abs4 false 1 true = false := by
  decide

/-- Art. 20: Jede Beobachtung oder jeder Zugriff der digitalen Arbeitsplattform auf den privaten
    Kommunikationskanal verletzt Art. 20 Satz 2 (`.nein`). -/
theorem art20_beobachtung_stets_unzulaessig (b1 b2 : Bool) (d : Option Bool) :
    kommunikationskanalKonformArt20
      { kanalBereitgestellt := b1
        privatSicherUndVertreterKontakt := b2
        dsgvoKonform := d
        plattformGreiftZuOderBeobachtet := true } = .nein := by
  cases b1 <;> cases b2 <;> rfl

/-- Art. 21 Abs. 1–2: Beweismitteloffenlegung — bei vertraulichen Informationen erfasst Art. 21
    Abs. 2 ausdrücklich nur nationale Gerichte (mit Schutzmaßnahmen), während eine entsprechende
    Anordnungskompetenz für Verwaltungsbehörden unionsrechtlich offen bleibt. -/
theorem art21_offenlegung_gericht_vs_behoerde :
    offenlegungsBefugnisArt21 .nationalesGericht true false true = .ja ∧
    offenlegungsBefugnisArt21 .zustaendigeBehoerde true false true = .ja ∧
    offenlegungsBefugnisArt21 .nationalesGericht true true true = .ja ∧
    offenlegungsBefugnisArt21 .nationalesGericht true true false = .nein ∧
    offenlegungsBefugnisArt21 .zustaendigeBehoerde true true true = .offen := by
  decide

/-- Art. 23 Abs. 3–5: Beweislastumkehr beim Kündigungsschutz greift im regulären Verfahren, nicht
    aber unionsrechtlich zwingend in Amtsermittlungs- oder Strafverfahren. -/
theorem art23_kuendigungsschutz_beweislastumkehr :
    kuendigungUnzulaessigArt23
      { anscheinstatsachenAngeführt := true, plattformBeweistAndereGruende := some false } = .ja ∧
    kuendigungUnzulaessigArt23
      { anscheinstatsachenAngeführt := true, plattformBeweistAndereGruende := some true } = .nein ∧
    kuendigungUnzulaessigArt23
      { verfahrensart := .strafverfahren, anscheinstatsachenAngeführt := true,
        plattformBeweistAndereGruende := some false } = .offen ∧
    kuendigungUnzulaessigArt23
      { verfahrensart := .amtsermittlungsverfahren, anscheinstatsachenAngeführt := true,
        plattformBeweistAndereGruende := some false } = .offen := by
  decide

/-- Art. 24 Abs. 6 — **Sprachfassungsabweichung DE vs. EN/FR:** DE („gerichtliche Entscheidung“)
    schließt behördliche Statusentscheidungen aus (`.nein`), während EN (*„legal ruling“*) und FR
    (*„décision légale“*) sie erfassen können (`.ja`). -/
theorem art24_abs6_sprachabweichung_de_vs_en_fr :
    sanktionArt24Abs6BeiBehoerdenentscheidung .deWortlautNurGerichtlich = .nein ∧
    sanktionArt24Abs6BeiBehoerdenentscheidung .enFrWortlautJedeRechtlicheEntscheidung = .ja := by
  decide

/-- Art. 28: Tarifvertragliche Abweichungen sind von den Verboten des Art. 7 und der DSFA-Pflicht
    des Art. 8 stets ausgeschlossen; von Art. 17 nur bei Durchführungsübertragung nach Art. 29
    Abs. 4. -/
theorem art28_tarifabweichung_grenzen :
    tarifvertraglicheAbweichungZulaessigArt28 .art7VerboteneDatenverarbeitung true (some true) = .nein ∧
    tarifvertraglicheAbweichungZulaessigArt28 .art8DatenschutzFolgenabschaetzung true (some true) = .nein ∧
    tarifvertraglicheAbweichungZulaessigArt28 .art12Bis14ArbeitsschutzUndBeteiligung false (some true) = .ja ∧
    tarifvertraglicheAbweichungZulaessigArt28 .art16Bis17MeldungUndInformation false (some true) = .nein ∧
    tarifvertraglicheAbweichungZulaessigArt28 .art16Bis17MeldungUndInformation true (some true) = .ja := by
  decide

/-- **Cross-Act-Beweis 1A (Emotionserkennung am Arbeitsplatz: KI-VO Art. 5 Abs. 1 Buchst. f vs.
    Plattformarbeit-RL Art. 7 Abs. 1 Buchst. a):**
    Am `2. Dezember 2026` (`20261202`) ist ein Emotionserkennungssystem aus Sicherheits- oder
    medizinischen Gründen (z. B. Müdigkeitserkennung bei Plattformfahrern) nach **Art. 5 Abs. 1
    Buchst. f KI-VO** **nicht verboten** (`.nein`), wird aber durch **Art. 7 Abs. 1 Buchst. a
    Plattformarbeit-RL** für digitale Arbeitsplattformen **absolut verboten** (`.ja`) — sowohl für
    Plattformbeschäftigte als auch für Selbstständige! Am `1. Dezember 2026` (`20261201`) greift
    hingegen noch keines der beiden Verbote. -/
theorem bruecke_kiVO_art5_1f_vs_plattformRL_art7_1a_emotionserkennung_kollision :
    brueckeEmotionserkennungKIVOVsPlattformRL 20261202 true .plattformbeschaeftigter = (.nein, .ja) ∧
    brueckeEmotionserkennungKIVOVsPlattformRL 20261202 true .selbststaendigerOhneArbeitsverhaeltnis = (.nein, .ja) ∧
    brueckeEmotionserkennungKIVOVsPlattformRL 20261202 false .plattformbeschaeftigter = (.ja, .ja) ∧
    brueckeEmotionserkennungKIVOVsPlattformRL 20261201 true .plattformbeschaeftigter = (.nein, .nein) := by
  decide

/-- **Cross-Act-Beweis 1B (Anhang III Nr. 4 KI-VO Zeitstaffelung vs. Plattformarbeit-RL):**
    Am `2. Dezember 2026` (`20261202`) greifen Art. 7–11 Plattformarbeit-RL (`true`), während die
    Hochrisiko-KI-Pflichten nach Art. 6 Abs. 2 i. V. m. Anhang III Nr. 4 KI-VO erst exakt ein Jahr
    später am `2. Dezember 2027` (`20271202`) wirksam werden (`.nein` am `20261202` und `20271201`,
    `.ja` ab `20271202`). -/
theorem bruecke_kiVO_anhangIII_nr4_zeitstaffelung_vs_plattformRL :
    brueckeHochrisikoAnhangIIINr4VsPlattformRL 20261202 = (true, .nein) ∧
    brueckeHochrisikoAnhangIIINr4VsPlattformRL 20271201 = (true, .nein) ∧
    brueckeHochrisikoAnhangIIINr4VsPlattformRL 20271202 = (true, .ja) := by
  decide

/-- **Cross-Act-Beweis 2A (DSFA-Bußgeldeskalation: Art. 24 Abs. 1 UAbs. 2 Plattformarbeit-RL vs.
    Art. 83 Abs. 4 Buchst. a DSGVO):**
    Für ein Unternehmen mit `400 000 000 EUR` weltweitem Jahresumsatz liegt eine Geldbuße von
    `15 000 000 EUR` für einen DSFA-Verstoß nach Art. 35 DSGVO außerhalb des Stufen-1-Rahmens
    des Art. 83 Abs. 4 Buchst. a DSGVO (max. `10 Mio. EUR` / `2 %` = `8 Mio. EUR` → `.nein`),
    liegt aber bei einem DSFA-Verstoß gegen **Art. 8 Plattformarbeit-RL** infolge der pauschalen
    Verweisung des **Art. 24 Abs. 1 UAbs. 2** auf **Art. 83 Abs. 5 DSGVO** (`20 Mio. EUR` / `4 %`)
    innerhalb des zulässigen Bußgeldrahmens (`.offen`)! -/
theorem bruecke_dsgvo_art83_dsfa_bussgeld_eskalation :
    brueckeDsfaBussgeldArt24Abs1VsArt83DSGVO 15_000_000 400_000_000 = (.nein, .offen) ∧
    brueckeDsfaBussgeldArt24Abs1VsArt83DSGVO 10_000_000 400_000_000 = (.offen, .offen) ∧
    brueckeDsfaBussgeldArt24Abs1VsArt83DSGVO 20_000_001 400_000_000 = (.nein, .nein) := by
  decide

/-- **Cross-Act-Beweis 2B & 2C (Portabilität Art. 9 Abs. 6 vs. Art. 20 DSGVO; Kontobeendigung
    Art. 10 Abs. 5 vs. Art. 22 DSGVO):**
    1. Generierte Plattform-Bewertungen scheitern an Art. 20 Abs. 1 DSGVO (`.nein`), sind aber nach
       Art. 9 Abs. 6 Plattformarbeit-RL übertragbar (`.ja`).
    2. Eine unter Art. 22 Abs. 2 Buchst. a & Abs. 3 DSGVO zulässige vollautomatisierte
       Kontobeendigung (`.ja`) ist nach Art. 10 Abs. 5 Plattformarbeit-RL absolut verboten (`.nein`)
       — auch gegenüber Selbstständigen ohne Arbeitsverhältnis. -/
theorem bruecke_dsgvo_art20_und_art22_vs_plattformRL :
    brueckePortabilitaetBewertungenDSGVOVsPlattformRL = (.nein, .ja) ∧
    brueckeKontobeendigungArt22DSGVOVsArt10Abs5PlattformRL .plattformbeschaeftigter = (.ja, .nein) ∧
    brueckeKontobeendigungArt22DSGVOVsArt10Abs5PlattformRL .selbststaendigerOhneArbeitsverhaeltnis = (.ja, .nein) := by
  decide

/-- **Cross-Act-Beweis 3 (Doppel-Ausschluss für gewerbliche Nutzer auf kleinen digitalen
    Arbeitsplattformen: Art. 11 Abs. 5 Plattformarbeit-RL × Art. 11 Abs. 5 P2B-VO):**
    1. Für einen selbstständigen Plattformarbeiter, der „gewerblicher Nutzer“ (Art. 2 Nr. 1 P2B-VO)
       einer **kleinen digitalen Arbeitsplattform** (`35` Beschäftigte `< 50`, `6 Mio. EUR` Umsatz
       `≤ 10 Mio. EUR`) ist, greift weder **Art. 11 Plattformarbeit-RL** (`.nein` wegen Art. 11
       Abs. 5 Plattformarbeit-RL) noch das interne **P2B-Beschwerdemanagementsystem** (`.nein`
       wegen Art. 11 Abs. 5 P2B-VO)! Gleichwohl bleibt eine vollautomatisierte Kontobeendigung nach
       **Art. 10 Abs. 5 Plattformarbeit-RL** verboten (`.nein`) und eine ordentliche
       P2B-Beendigung erfordert 30 Tage Vorlauf nach **Art. 4 Abs. 2 P2B-VO** (`.ja`).
    2. Auf einer **mittleren/großen Plattform** (`60` Beschäftigte `≥ 50`) greift hingegen das
       P2B-Beschwerdesystem nach Art. 11 P2B-VO (`.ja`).
    3. Wird derselbe Plattformarbeiter (etwa über Art. 5 Plattformarbeit-RL) als
       Plattformbeschäftigter eingestuft (`istGewerblicherNutzerP2B = false`), greift **Art. 11
       Plattformarbeit-RL** (`.ja`) auch gegenüber der kleinen Plattform! -/
theorem bruecke_p2b_doppelausschluss_kleine_plattform_und_statuswechsel :
    let kleinePlattform : P2B.KmuKennzahlen :=
      { beschaeftigte := 35
        jahresumsatzEuro := 6_000_000
        jahresbilanzsummeEuro := 4_000_000
        verbundKonsolidiert := true
        schwellenStatusStabil := some true
        vorjahresStatus := some true }
    let grossePlattform : P2B.KmuKennzahlen :=
      { beschaeftigte := 60
        jahresumsatzEuro := 15_000_000
        jahresbilanzsummeEuro := 12_000_000
        verbundKonsolidiert := true
        schwellenStatusStabil := some true
        vorjahresStatus := some false }
    -- Doppel-Ausschluss: weder Art. 11 Plattformarbeit-RL noch Art. 11 P2B-VO!
    brueckeP2BVsPlattformRL true kleinePlattform = (.nein, .nein, .nein, .ja) ∧
    -- Große Plattform: P2B-Art.-11-Beschwerdesystem greift ersatzweise
    brueckeP2BVsPlattformRL true grossePlattform = (.nein, .ja, .nein, .ja) ∧
    -- Nach Umklassifizierung zum Arbeitnehmer (kein P2B-gewerblicher Nutzer): Art. 11 Plattformarbeit-RL greift!
    brueckeP2BVsPlattformRL false kleinePlattform = (.ja, .nein, .nein, .ja) := by
  decide

/-- **Cross-Act-Beweis 4 (Verbandsklagen-RL (EU) 2020/1828 vs. Art. 19 Plattformarbeit-RL):**
    Die Plattformarbeit-RL steht nicht in Anhang I der RL (EU) 2020/1828 (und beruflich tätige
    Plattformarbeiter sind keine Verbraucher nach Art. 3 Nr. 1), weshalb kollektiver Rechtsschutz
    über Art. 19 Plattformarbeit-RL läuft; flankierende Verbraucher-Datenschutz- und KI-Verstöße
    bleiben über Anhang I Nr. `(56)` (DSGVO) und zweite Nr. `(68)` (KI-VO) erfasst. -/
theorem bruecke_verbandsklagen_nicht_in_anhangI_vs_art19_und_dsgvo :
    brueckeVerbandsklagenVsPlattformRL 20261202 =
      (.nein, .nein, .direktInAnhangI 56, .direktInAnhangI 68) := by
  decide

/-- **Cross-Act-Beweis 5 (Hinweisgeber-RL (EU) 2019/1937 vs. Art. 22–23 Plattformarbeit-RL):**
    Rein arbeitsrechtliche Verstöße gegen die Plattformarbeit-RL sind nicht im Anhang der
    Hinweisgeber-RL enthalten (`.nein` ohne nationale Ausdehnung nach Art. 2 Abs. 2, `.offen` bei
    ungeklärtem nationalem Recht), während gleichzeitige DSGVO-Verstöße (Anhang Teil I.J Ziff. ii)
    oder KI-VO-Verstöße (Art. 87 KI-VO) zusätzlich den vollen Hinweisgeberschutz auslösen (`.ja`). -/
theorem bruecke_hinweisgeber_arbeitsrecht_vs_datenschutz_und_kivo :
    brueckeHinweisgeberVsPlattformRL (some false) =
      (.nein, .ja, .ja, .teilIAusserhalbIB, .erstreckungDurchAnwendungsbefehlAusserhalbAnhang) ∧
    brueckeHinweisgeberVsPlattformRL none =
      (.offen, .ja, .ja, .teilIAusserhalbIB, .erstreckungDurchAnwendungsbefehlAusserhalbAnhang) := by
  decide

end EuLawLean.Plattformarbeit
