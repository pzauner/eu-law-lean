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
  - Wörtliches Zitat zur Meldepflicht für Plattformbeschäftigte (Art. 16) und zum
    Informationskatalog (Art. 17 Abs. 1–3);
  - Formalisierte Aktualisierungsfristen (`≤ 6` Monate regulär, bei KMU/Kleinstunternehmen mit
    nationaler Ausnahme `≤ 12` Monate, Art. 17 Abs. 4) mit expliziter **Auslegungslesart
    `LesartArt17Abs4KmuAusnahme`** zur Reichweite der KMU-Ausnahme (gesamter Satz 1 vs. nur
    6-Monats-Turnus bei fortbestehender anlassbezogener AGB-Pflicht).
* **Art. 18–23 (Rechtsbehelfe, Vertretung, Kommunikationskanäle, Beweiszugang und Schutz vor
  Benachteiligung und Kündigung):**
  - Wörtliche Zitate zu Streitbeilegung/Schadensersatz (Art. 18), Verfahrensbeteiligung (Art. 19)
    und Benachteiligungsschutz (Art. 22);
  - Private und sichere digitale Kommunikationskanäle mit striktem Zugriffs- und Beobachtungsverbot
    der digitalen Arbeitsplattform sowie offenem Datenschutz-Default (`none` → `.offen`, Art. 20);
  - Gerichtliche und behördliche Offenlegungsanordnung für Beweismittel in der Verfügungsgewalt der
    Plattform (Art. 21 Abs. 1–2 i. V. m. ErwG 63) mit expliziter **Auslegungslesart
    `LesartArt21BehoerdeVertraulich`** für vertrauliche Beweismittel bei Verwaltungsbehörden;
  - Kündigungs- und Vertragsbeendigungsschutz mit **Beweislastumkehr zugunsten der betroffenen
    Person** bei Anscheinstatsachen (Art. 23 Abs. 1–3) sowie Ausnahmen für Amtsermittlungsverfahren
    (Abs. 4) und Strafverfahren (Abs. 5; Default `none` für nationale Erstreckung).
* **Art. 24 (Aufsicht und Sanktionen — Trennung von Behördenzuständigkeit und Bußgeldobergrenze):**
  - **Art. 24 Abs. 1 UAbs. 1:** Zuständigkeit der Datenschutzaufsichtsbehörden (Art. 51 DSGVO)
    für die Überwachung und Durchsetzung der Art. 7 bis 11 **beschränkt auf
    Datenschutzangelegenheiten** (`datenschutzaufsichtZustaendigArt24Abs1UAbs1`, vgl. ErwG 64–65);
  - **Art. 24 Abs. 1 UAbs. 2:** Einheitliche **Bußgeldobergrenze gemäß Art. 83 Abs. 5 DSGVO**
    (`20 Mio. EUR` oder `4 %` des weltweiten Vorjahresumsatzes) für Verstöße gegen die Art. 7 bis
    11 — einschließlich der DSFA-Pflicht des Art. 8 (`unterliegtArt83Abs5DSGVOBussgeldArt24Abs1`);
  - Sanktionen bei Weigerung, einer Statusentscheidung nachzukommen (Art. 24 Abs. 6 — mit
    **Sprachfassungs-Lesart `LesartArt24Abs6Entscheidung`**: DE „gerichtliche Entscheidung“ vs.
    EN *„legal ruling“* / FR *„décision légale“*).
* **Art. 26 und Art. 28 (Regressionsverbot und abschließende Grenzen tarifvertraglicher Abweichung):**
  - Wörtliches Zitat zu Regressionsverbot und Günstigkeitsprinzip (Art. 26);
  - Abschließender Katalog der tarifvertraglichen Abweichungsermächtigung (Art. 28 Satz 2):
    Abweichungen unter nationaler Ermächtigung der Sozialpartner und Wahrung des
    Gesamtschutzniveaus **ausschließlich** von **Art. 12**, **Art. 13** sowie — unter den
    zusätzlichen Voraussetzungen einer Durchführungsübertragung nach **Art. 29 Abs. 4** — von
    **Art. 17**; **Art. 14** und **Art. 16** sind ebenso wie Art. 7–11 ausdrücklich ausgeschlossen.
* **Fünf Live-Cross-Act-Brücken** mit direkten Funktionsaufrufen in bestehende `EuLawLean`-Module:
  1. **Plattformarbeit-RL × KI-VO (`EuLawLean.AIAct.*`):**
     - Normkollision bei **biometrischer Emotionserkennung am Arbeitsplatz** (echte Emotionsinferenz,
       nicht rein körperliche Müdigkeit i. S. d. ErwG 18 KI-VO): Art. 5 Abs. 1 Buchst. f KI-VO
       nimmt medizinische oder Sicherheitsgründe von seinem Verbot aus (`.nein` betrifft nur Art. 5
       Abs. 1 Buchst. f KI-VO, keine allgemeine Zulässigkeit), während **Art. 7 Abs. 1 Buchst. a
       Plattformarbeit-RL** sie für digitale Arbeitsplattformen ausnahmslos verbietet;
     - Zeitstaffelung mit **Anhang III Nr. 4 KI-VO** (Beschäftigung/Personalmanagement):
       Plattformarbeit-RL ab `2. 12. 2026` vs. Anhang-III-Hochrisiko-KI nach Art. 113 Abs. 3
       Buchst. c Ziff. i KI-VO (i. d. F. VO (EU) 2026/1744) erst ab `2. 12. 2027` (exakt 1 Jahr
       Vorlauf; für bereits vor Beginn der Anwendung von Kapitel III in Verkehr gebrachte/in
       Betrieb genommene Bestandssysteme begrenzt Art. 111 Abs. 2 KI-VO die Anwendbarkeit auf
       erhebliche Konzeptionsänderungen — unbeschadet des Art. 5 KI-VO und vorbehaltlich der
       eigenen Übergangsfrist bis zum `2. August 2030` für Hochrisiko-KI-Systeme zur
       bestimmungsgemäßen Verwendung durch Behörden).
  2. **Plattformarbeit-RL × DSGVO (`EuLawLean.DSGVO.*`):**
     - **Bußgeld-Eskalation bei der DSFA:** Art. 35 DSGVO unterliegt nach Art. 83 Abs. 4 Buchst. a
       DSGVO nur Stufe 1 (`10 Mio. EUR` / `2 %`), während Art. 24 Abs. 1 UAbs. 2 Plattformarbeit-RL
       auch Art. 8 (DSFA) dem höheren Rahmen des Art. 83 Abs. 5 DSGVO (`20 Mio. EUR` / `4 %`)
       unterstellt;
     - **Erweiterte Datenübertragbarkeit:** Art. 9 Abs. 6 Plattformarbeit-RL gewährt das allgemeine
       Portabilitätsrecht auch für generierte Bewertungen und Beurteilungen, wo Art. 20 Abs. 1 DSGVO
       mangels Bereitstellung durch die betroffene Person scheitert (Direktübermittlung an Dritte
       wird gesondert über `direktuebermittlungPflichtArt9Abs6` geprüft);
     - **Kontobeendigung Art. 10 Abs. 5 vs. Art. 22 DSGVO:** Eine nach Art. 22 Abs. 2 Buchst. a
       DSGVO (Vertragserfüllung mit Abs.-3-Garantien) zulässige vollautomatisierte Kontobeendigung
       bleibt unter Art. 10 Abs. 5 Plattformarbeit-RL absolut verboten.
  3. **Plattformarbeit-RL × P2B-VO (`EuLawLean.P2B.*`):**
     - **Doppel-Ausschluss für gewerbliche Nutzer kleiner digitaler Arbeitsplattformen**
       (`< 50` Beschäftigte und `≤ 10 Mio. EUR` Umsatz/Bilanz): Art. 11 Abs. 5 Plattformarbeit-RL
       schließt den gesamten Art. 11 für P2B-gewerbliche Nutzer aus, während Art. 11 Abs. 5 P2B-VO
       kleine Online-Vermittlungsdienste anbieterbezogen vom internen P2B-Beschwerdemanagement-
       system befreit — dagegen bleiben Art. 10 Abs. 5 Plattformarbeit-RL (Mensch-Vorbehalt) und
       bei P2B-Anwendbarkeit Art. 4 Abs. 1, 2, 4 und 5 P2B-VO (parametrisiert über
       `P2B.LesartArt4Vollaussetzung` und `P2B.MassnahmeFallArt4`) anwendbar; entfällt
       nach rechtlicher Neueinstufung die P2B-Gewerblichkeit in derselben Vertragsbeziehung, greift
       Art. 11 Plattformarbeit-RL voll ein.
  4. **Plattformarbeit-RL × Verbandsklagen-RL (`EuLawLean.Verbandsklagen.*`):**
     - Fehlende Aufnahme der Plattformarbeit-RL in Anhang I der RL (EU) 2020/1828 (und
       Verbraucher-Erfordernis des Art. 3 Nr. 1) → kollektiver Rechtsschutz erfolgt über **Art. 19
       Plattformarbeit-RL**, während flankierende Verbraucher-Datenschutz- bzw. KI-Verstöße direkt
       über Anhang I Nr. `(56)` (DSGVO) bzw. zweite Nr. `(68)` (KI-VO, ab **27. Juli 2026** gemäß
       Art. 110 i. V. m. Art. 113 Buchst. d KI-VO) erfasst sind.
  5. **Plattformarbeit-RL × Hinweisgeber-RL (`EuLawLean.Hinweisgeber.*`):**
     - Prüft ausschließlich den **sachlichen Anwendungsbereich** nach Art. 2 der Hinweisgeber-RL
       (EU) 2019/1937: Fehlende Aufnahme der Plattformarbeit-RL in den Anhang → rein
       arbeitsrechtliche Verstöße fallen ohne nationale Ausdehnung nach Art. 2 Abs. 2 sachlich
       nicht unter die Hinweisgeber-RL, während gleichzeitige DSGVO-Verstöße (Anhang Teil I.J
       Ziff. ii) oder KI-VO-Verstöße (Art. 87 KI-VO) zusätzlich den **sachlichen Anwendungsbereich**
       der RL (EU) 2019/1937 eröffnen (der volle Hinweisgeberschutz setzt darüber hinaus den
       persönlichen Anwendungsbereich nach Art. 4 und die Schutzvoraussetzungen nach Art. 6
       Hinweisgeber-RL voraus; ebenso verlangt Art. 22 Plattformarbeit-RL eine Beschwerde bei der
       Plattform oder ein Verfahren zur Rechtsdurchsetzung).

Modellabdeckung:
* **Mit Entscheidungsfunktionen und Beweisen formalisiert:** Art. 17 Abs. 4, Art. 20, Art. 21
  Abs. 1–2, Art. 23 Abs. 1 und 3–5, Art. 24 Abs. 1 (UAbs. 1 und UAbs. 2 getrennt) und Abs. 6,
  Art. 28 Satz 2 (i. V. m. Art. 29 Abs. 4) sowie die fünf Cross-Act-Brücken.
* **Überwiegend als wörtliches Zitat, Kommentar oder Teilregel abgebildet:** Art. 16, Art. 17
  Abs. 1–3 und 5, Art. 18, Art. 19, Art. 22, Art. 23 Abs. 2, Art. 24 Abs. 2–5, Art. 25–27,
  Art. 28 Satz 1.

Lesarten:
* `LesartArt17Abs4KmuAusnahme`: `.abweichungGesamterUAbs1` (wortlautnahe Abweichung vom gesamten
  Satz 1 bei KMU mit nationaler Ausnahmeregelung) vs. `.nurIntervallVerlaengerungAGBPflichtBleibt`
  (nur Verlängerung des 6-Monats-Turnus auf 12 Monate, anlassbezogene AGB-Aktualisierungspflicht
  bleibt unberührt).
* `LesartArt21BehoerdeVertraulich`: `.weiteLesartAbs1UndErwG63` (Art. 21 Abs. 1 i. V. m. ErwG 63
  erfasst auch zuständige Behörden für vertrauliche Beweismittel bei wirksamen Schutzmaßnahmen) vs.
  `.engeWortlautLesartAbs2` (Art. 21 Abs. 2 nennt im verbindlichen Normtext ausdrücklich nur
  nationale Gerichte → für Behörden `.offen`).
* `LesartArt24Abs6Entscheidung`: `.deWortlautNurGerichtlich` (DE: „gerichtlichen Entscheidung“) vs.
  `.enFrWortlautJedeRechtlicheEntscheidung` (EN: *„legal ruling“*, FR: *„décision légale“* —
  erfasst je nach nationaler Ordnung auch verbindliche behördliche Statusentscheidungen).

Nicht modelliert:
* Konkrete nationale Sanktionskataloge und Bußgeldbemessungen nach Art. 24 Abs. 5–6 sowie
  Behördenzusammenarbeit nach Art. 24 Abs. 2–4.
* Nationales Prozess- und Beweisrecht einschließlich konkreter Schutzmaßnahmen für vertrauliche
  Informationen nach Art. 21 Abs. 2.
* Konkrete nationale Ausgestaltung der KMU-Ausnahme nach Art. 17 Abs. 4 UAbs. 2 sowie der
  Sozialpartner-Ermächtigung nach Art. 28 und Art. 29 Abs. 4.
* Persönlicher Anwendungsbereich (Art. 4) und Schutzvoraussetzungen (Art. 6) der Hinweisgeber-RL
  sowie das Beschwerde- oder Verfahrens-Auslöseerfordernis des Art. 22 Plattformarbeit-RL in Brücke 5.
* Bestandsschutz für vor dem Stichtag in Verkehr gebrachte/in Betrieb genommene KI-Systeme nach
  Art. 111 Abs. 2 KI-VO in Brücke 1B.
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

def erwg63_beweisoffenlegung : Zitat := zitat "32024L2831" "ErwG 63"
  "Nationale Gerichte oder zuständige Behörden sollten daher in der Lage sein anzuordnen, dass \
  die digitale Arbeitsplattform alle relevanten Beweismittel offenlegt, die sich in ihrer \
  Verfügungsgewalt befinden, einschließlich vertraulicher Informationen, die wirksamen Maßnahmen \
  zu deren Schutz unterliegen."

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

def erwg65_behoerdenzusammenarbeit : Zitat := zitat "32024L2831" "ErwG 65"
  "Der Einsatz automatisierter Beobachtungssysteme und automatisierter Entscheidungssysteme im \
  Zusammenhang mit der Plattformarbeit ist mit der Verarbeitung personenbezogener Daten von \
  Personen, die Plattformarbeit leisten, verbunden und wirkt sich auf die Arbeitsbedingungen und \
  die Rechte der Plattformbeschäftigten aus, was sowohl datenschutzrechtliche Fragen als auch \
  Fragen in anderen Rechtsbereichen wie dem Arbeitsrecht aufwirft."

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

/-- **Auslegungslesart zur KMU-Ausnahme in Art. 17 Abs. 4 UAbs. 2** („ungeachtet des Satzes 1 …
    zumindest einmal pro Jahr aktualisiert werden müssen“):
    * `.abweichungGesamterUAbs1`: Wortlautnahe Lesart — „ungeachtet des Satzes 1“ ermächtigt die
      Mitgliedstaaten, bei KMU/Kleinstunternehmen eine jährliche Aktualisierung anstelle des
      gesamten Satzes 1 (also auch ohne gesonderte sofortige Zwischenaktualisierung bei inhaltlicher
      Änderung der allgemeinen Bedingungen nach Art. 17 Abs. 1 Buchst. b) vorzusehen; die konkrete
      Reichweite hängt von der nationalen Umsetzung der mitgliedstaatlichen Option ab.
    * `.nurIntervallVerlaengerungAGBPflichtBleibt`: Engere Lesart — die KMU-Ausnahme verlängert
      nur den regelmäßigen Turnus von `6` auf `12` Monate, lässt die anlassbezogene
      Aktualisierungspflicht bei inhaltlicher Änderung der allgemeinen Bedingungen nach Art. 17
      Abs. 1 Buchst. b aber unberührt. -/
inductive LesartArt17Abs4KmuAusnahme where
  | abweichungGesamterUAbs1
  | nurIntervallVerlaengerungAGBPflichtBleibt
deriving DecidableEq, Repr

/-- Hält die digitale Arbeitsplattform die Aktualisierungspflichten nach **Art. 17 Abs. 4** unter
    der gewählten `LesartArt17Abs4KmuAusnahme` ein?
    Hinweis zum Verhältnis zur nationalen Ausgestaltung: Art. 17 Abs. 4 UAbs. 2 ist eine
    mitgliedstaatliche Option („können die Mitgliedstaaten … bestimmen“); bei fehlender nationaler
    Ausnahme (`istKmuMitNationalerAusnahme = false`) gilt unter beiden Lesarten uneingeschränkt
    der 6-Monats-Turnus sowie die anlassbezogene Aktualisierungspflicht bei inhaltlicher Änderung
    der allgemeinen Bedingungen. -/
def aktualisierungKonformArt17Abs4
    (lesart : LesartArt17Abs4KmuAusnahme)
    (istKmuMitNationalerAusnahme : Bool)
    (monateSeitLetzterAktualisierung : Nat)
    (agbInhaltlichGeaendertOhneAktualisierung : Bool := false) : Bool :=
  let intervallOk :=
    decide (monateSeitLetzterAktualisierung ≤ aktualisierungsFristMonateArt17Abs4 istKmuMitNationalerAusnahme)
  let agbAnlassOk :=
    if !agbInhaltlichGeaendertOhneAktualisierung then true
    else
      match istKmuMitNationalerAusnahme, lesart with
      | true, .abweichungGesamterUAbs1 => true
      | _, _ => false
  intervallOk && agbAnlassOk

/-- Art. 20: Sachverhaltslage zur Prüfung der Konformität digitaler Kommunikationskanäle. -/
structure KommunikationskanalLageArt20 where
  /-- Kanal über digitale Infrastruktur oder ähnlich wirksame Mittel bereitgestellt. -/
  kanalBereitgestellt : Bool
  /-- Privater und sicherer Austausch untereinander sowie Kontakt zu/von Vertretern möglich. -/
  privatSicherUndVertreterKontakt : Bool
  /-- DSGVO-Konformität gewahrt? Default `none` (ungeklärt → `.offen`; niemals stillschweigend
      positiv vorausgesetzt!). -/
  dsgvoKonform : Option Bool := none
  /-- Greift die digitale Arbeitsplattform auf Kontakte/Kommunikation zu oder beobachtet sie?
      (Art. 20 Satz 2: striktes Unterlassungsgebot!) -/
  plattformGreiftZuOderBeobachtet : Bool := false
deriving DecidableEq, Repr

/-- Art. 20: Konformität des digitalen Kommunikationskanals (Zugriff oder Beobachtung durch die
    Plattform führt zwingend zu `.nein`; ungeklärte DSGVO-Konformität führt zu `.offen`). -/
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

/-- **Auslegungslesart zur behördlichen Offenlegungsbefugnis bei vertraulichen Beweismitteln
    nach Art. 21 Abs. 1–2 i. V. m. ErwG 63:**
    * `.weiteLesartAbs1UndErwG63`: Art. 21 Abs. 1 umfasst für nationale Gerichte **und**
      zuständige Behörden „alle relevanten Beweismittel“ in der Verfügungsgewalt der Plattform;
      ErwG 63 bezieht ausdrücklich beide Stellen auch auf vertrauliche Informationen unter
      wirksamen Schutzmaßnahmen (→ `.ja` bei wirksamen Schutzmaßnahmen, `.nein` ohne solche).
    * `.engeWortlautLesartAbs2`: Art. 21 Abs. 2 nennt im verbindlichen Normtext für Beweismittel
      mit vertraulichen Informationen ausdrücklich nur **nationale Gerichte**; eine unionsrechtliche
      Pflicht zur behördlichen Offenlegungsanordnung vertraulicher Daten bleibt daher offen
      (`.offen`, richtet sich nach nationalem Recht). -/
inductive LesartArt21BehoerdeVertraulich where
  | weiteLesartAbs1UndErwG63
  | engeWortlautLesartAbs2
deriving DecidableEq, Repr

/-- Art. 21 Abs. 1–2 (i. V. m. ErwG 63): Besteht unter der gewählten
    `LesartArt21BehoerdeVertraulich` eine unionsrechtlich vorgeschriebene Offenlegungsbefugnis
    gegenüber der digitalen Arbeitsplattform?
    * Für vertrauliche Beweismittel trägt `wirksameSchutzmassnahmenVerfuegbar` den offenen Default
      `none` (`Option Bool`), sodass eine weggelassene oder ungeklärte Angabe zu wirksamen
      Schutzmaßnahmen ehrlich `.offen` liefert (statt stillschweigend `true` vorauszusetzen). -/
def offenlegungsBefugnisArt21
    (lesart : LesartArt21BehoerdeVertraulich)
    (stelle : AnordnungsStelleArt21)
    (relevantUndInVerfuegungsgewalt : Bool)
    (enthaeltVertraulicheInformationen : Bool)
    (wirksameSchutzmassnahmenVerfuegbar : Option Bool := none) : Ergebnis :=
  if !relevantUndInVerfuegungsgewalt then .nein
  else if !enthaeltVertraulicheInformationen then .ja
  else
    match stelle with
    | .nationalesGericht => vonOption wirksameSchutzmassnahmenVerfuegbar
    | .zustaendigeBehoerde =>
      match lesart with
      | .weiteLesartAbs1UndErwG63 => vonOption wirksameSchutzmassnahmenVerfuegbar
      | .engeWortlautLesartAbs2 => .offen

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
      Strafverfahren (Art. 23 Abs. 4–5)? Default `none` (nationales Recht ungeklärt → `.offen`). -/
  nationaleErstreckungAbs4Oder5 : Option Bool := none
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

/-- Regelungsgegenstand innerhalb der Plattformarbeit-RL für die Zuordnung des Sanktions- und
    Aufsichtsregimes (Art. 24) sowie der abschließenden tarifvertraglichen Abweichungsermächtigung
    (Art. 28 Satz 2 — Art. 12, 13, 14, 16 und 17 sind einzeln aufgespalten!). -/
inductive VerstossArtikelPlattformRL where
  | art7VerboteneDatenverarbeitung
  | art8DatenschutzFolgenabschaetzung
  | art9TransparenzUndPortabilitaet
  | art10MenschlicheAufsichtUndKontobeendigung
  | art11MenschlicheUeberpruefung
  | art12SicherheitUndGesundheitsschutz
  | art13UnterrichtungUndAnhoerung
  | art14DirekteUnterrichtungOhneVertreter
  | art16MeldungPlattformarbeit
  | art17ZugangZuInformationen
  | art20Bis23KommunikationBeweisSchutz
  | weigerungStatusentscheidungArt24Abs6
deriving DecidableEq, Repr

/-- **Art. 24 Abs. 1 UAbs. 2 (Bußgeldobergrenze):** Unterliegt ein Verstoß gegen diesen Artikel der
    Plattformarbeit-RL der **Bußgeldobergrenze des Art. 83 Abs. 5 DSGVO** (`20 Mio. EUR` oder `4 %`
    des weltweiten Vorjahresumsatzes)?
    Hinweis: Diese Funktion betrifft **ausschließlich** die Bußgeldobergrenze des UAbs. 2 —
    **nicht** die Behördenzuständigkeit der Datenschutzaufsicht nach UAbs. 1 (dafür siehe
    `datenschutzaufsichtZustaendigArt24Abs1UAbs1`). -/
def unterliegtArt83Abs5DSGVOBussgeldArt24Abs1 : VerstossArtikelPlattformRL → Bool
  | .art7VerboteneDatenverarbeitung
  | .art8DatenschutzFolgenabschaetzung
  | .art9TransparenzUndPortabilitaet
  | .art10MenschlicheAufsichtUndKontobeendigung
  | .art11MenschlicheUeberpruefung => true
  | .art12SicherheitUndGesundheitsschutz
  | .art13UnterrichtungUndAnhoerung
  | .art14DirekteUnterrichtungOhneVertreter
  | .art16MeldungPlattformarbeit
  | .art17ZugangZuInformationen
  | .art20Bis23KommunikationBeweisSchutz
  | .weigerungStatusentscheidungArt24Abs6 => false

/-- **Art. 24 Abs. 1 UAbs. 1 (Zuständigkeit der Datenschutzaufsichtsbehörden nach Art. 51 DSGVO):**
    Die Datenschutzaufsichtsbehörden sind für die Überwachung und Durchsetzung der **Art. 7 bis
    11** nur insoweit zuständig, als es sich um **Datenschutzangelegenheiten** handelt (vgl.
    ErwG 64–65). Die bloße Artikelnummer (etwa Art. 11) begründet noch keine Zuständigkeit der
    Datenschutzaufsicht für rein nicht-datenschutzrechtliche Streitfragen (z. B. einen reinen
    Begründungsstreit über eine automatisiert unterstützte Zahlungsverweigerung außerhalb des
    Datenschutzes → `.nein`; bei ungeklärtem Datenschutzbezug `none` → `.offen`). -/
def datenschutzaufsichtZustaendigArt24Abs1UAbs1
    (artikel : VerstossArtikelPlattformRL)
    (betrifftDatenschutzangelegenheit : Option Bool) : Ergebnis :=
  if !unterliegtArt83Abs5DSGVOBussgeldArt24Abs1 artikel then .nein
  else vonOption betrifftDatenschutzangelegenheit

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

/-- Status der Übertragung der Durchführung der Richtlinie auf die Sozialpartner gemäß
    **Art. 29 Abs. 4** (erfordert gemeinsamen Antrag der Sozialpartner sowie staatliche Maßnahmen
    zur jederzeitigen Gewährleistung der Richtlinienergebnisse). -/
inductive UebertragungsStatusArt29Abs4 where
  /-- Keine Durchführungsübertragung nach Art. 29 Abs. 4 erfolgt. -/
  | nichtUebertragen
  /-- Übertragung nach Art. 29 Abs. 4 geprüft anhand ihrer beiden kumulativen Voraussetzungen:
      `gemeinsamerAntragSozialpartner` und `ergebnisGewaehrleistetDurchMitgliedstaat`. -/
  | uebertragen (gemeinsamerAntragSozialpartner : Bool)
      (ergebnisGewaehrleistetDurchMitgliedstaat : Option Bool)
  /-- Übertragungsstatus nach nationalem Recht ungeklärt. -/
  | ungeklaert
deriving DecidableEq, Repr

/-- Prüft die Voraussetzungen einer wirksamen Durchführungsübertragung an die Sozialpartner nach
    **Art. 29 Abs. 4**. -/
def uebertragungArt29Abs4Wirksam : UebertragungsStatusArt29Abs4 → Ergebnis
  | .nichtUebertragen => .nein
  | .uebertragen false _ => .nein
  | .uebertragen true ergebnisGewaehrleistet => vonOption ergebnisGewaehrleistet
  | .ungeklaert => .offen

/-- **Art. 28 Satz 2 i. V. m. Art. 29 Abs. 4:** Zulässigkeit einer tarifvertraglichen **Abweichung**
    von einzelnen Artikeln der Plattformarbeit-RL:
    * Abschließend erfasst sind **ausschließlich**:
      - **Art. 12** und **Art. 13** (vorbehaltlich nationaler Ermächtigung der Sozialpartner nach
        nationalem Recht/Gepflogenheiten **und** Wahrung des generellen Schutzniveaus für
        Plattformbeschäftigte);
      - **Art. 17** zusätzlich **nur** bei wirksamer Durchführungsübertragung auf die Sozialpartner
        gemäß **Art. 29 Abs. 4** (gemeinsamer Antrag + staatliche Ergebnisgewährleistung).
    * **Ausdrücklich ausgeschlossen (`.nein`)** sind insbesondere **Art. 14** (direkte
      Unterrichtung mangels Vertretern), **Art. 16** (behördliche Meldung von Plattformarbeit),
      **Art. 7** (absolute Datenverarbeitungsverbote), **Art. 8** (DSFA-Pflicht) sowie Art. 9–11
      (zu Art. 9–11 gestattet Art. 28 Satz 1 nur *spezifischere Schutzvorschriften* nach Art. 26
      Abs. 1, keine Abweichung nach unten). -/
def tarifvertraglicheAbweichungZulaessigArt28
    (artikel : VerstossArtikelPlattformRL)
    (sozialpartnerErmaechtigtNachNationalemRecht : Option Bool)
    (gesamtschutzniveauGewahrt : Option Bool)
    (uebertragungArt29Abs4 : UebertragungsStatusArt29Abs4 := .nichtUebertragen) : Ergebnis :=
  let basis :=
    ergebnisUnd (vonOption sozialpartnerErmaechtigtNachNationalemRecht)
      (vonOption gesamtschutzniveauGewahrt)
  match artikel with
  | .art12SicherheitUndGesundheitsschutz
  | .art13UnterrichtungUndAnhoerung => basis
  | .art17ZugangZuInformationen =>
    ergebnisUnd basis (uebertragungArt29Abs4Wirksam uebertragungArt29Abs4)
  | .art7VerboteneDatenverarbeitung
  | .art8DatenschutzFolgenabschaetzung
  | .art9TransparenzUndPortabilitaet
  | .art10MenschlicheAufsichtUndKontobeendigung
  | .art11MenschlicheUeberpruefung
  | .art14DirekteUnterrichtungOhneVertreter
  | .art16MeldungPlattformarbeit
  | .art20Bis23KommunikationBeweisSchutz
  | .weigerungStatusentscheidungArt24Abs6 => .nein

/-! ## Live-Cross-Act-Brücke 1: Plattformarbeit-RL × KI-VO (`EuLawLean.AIAct.*`) -/

/-- **Live-Brücke 1A (Biometrische Emotionserkennung am Arbeitsplatz: Art. 7 Abs. 1 Buchst. a
    Plattformarbeit-RL vs. Art. 5 Abs. 1 Buchst. f KI-VO):**
    Liefert das Paar `(verbotenNachKIVOArt5_1f, verbotenNachPlattformRLArt7_1a)` für ein
    vorausgesetztes automatisiertes System zur **biometrischen Emotionsinferenz** am Arbeitsplatz
    am Stichtag `datum` (z. B. biometrische Emotionsinferenz zur Erkennung akuter Panik- oder
    Aggressionszustände zu einem Sicherheitszweck; rein körperliche Zustände wie Müdigkeit sind
    hingegen nach **ErwG 18 KI-VO** ausdrücklich aus dem Begriff der Emotionserkennung ausgenommen).
    * Bei `medizinischeOderSicherheitsgruende = true` greift die Ausnahme des **Art. 5 Abs. 1
      Buchst. f KI-VO** (`AIAct.nachArt5Verboten ... = .nein` — dies betrifft **ausschließlich**
      das Verbot nach Art. 5 Abs. 1 Buchst. f KI-VO und belegt **keine** allgemeine Zulässigkeit
      nach DSGVO, sonstigen KI-VO-Pflichten oder nationalem Recht!).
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
    Gegenüberstellung der zeitlichen Anwendbarkeit am `datum` für ein neu in Verkehr gebrachtes
    algorithmisches Personal- und Aufgabenverteilungssystem einer digitalen Arbeitsplattform (mit
    Profiling):
    * Plattformarbeit-RL (Art. 7–11 einschl. Pflicht-DSFA Art. 8 und Mensch-Vorbehalt Art. 10 Abs. 5)
      gilt ab dem **`2. Dezember 2026`** (`20261202`, Art. 29 Abs. 1).
    * Hochrisiko-KI nach **Art. 6 Abs. 2 i. V. m. Anhang III Nr. 4 KI-VO** gilt gemäß
      Art. 113 Abs. 3 Buchst. c Ziff. i KI-VO (i. d. F. VO (EU) 2026/1744) erst ab dem
      **`2. Dezember 2027`** (`20271202`) — exakt ein Jahr später!
    * **Modellgrenze (Bestandsschutz Art. 111 Abs. 2 KI-VO):** Für Hochrisiko-KI-Systeme (außer
      IT-Großsystemen nach Abs. 1), die bereits vor dem Beginn der Anwendung des Kapitels III gemäß
      Art. 113 KI-VO in Verkehr gebracht oder in Betrieb genommen wurden, gilt die KI-VO gemäß
      Art. 111 Abs. 2 Satz 1 nur dann, wenn diese Systeme danach **in ihrer Konzeption erheblich
      verändert** wurden — **Art. 111 Abs. 2 lässt dabei die Anwendung des Art. 5 KI-VO (gemäß
      Art. 113 Abs. 3 Buchst. a) ausdrücklich unberührt** und sieht in Art. 111 Abs. 2 Satz 2 für
      Hochrisiko-KI-Systeme zur bestimmungsgemäßen Verwendung durch Behörden eine **eigene
      Übergangsfrist bis zum `2. August 2030`** vor. -/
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
    die nicht von der betroffenen Person selbst „bereitgestellt“ wurden und keine Rechte des
    Dienstleistungsempfängers nach der DSGVO beeinträchtigen) das Tripel:
    1. allgemeiner Erhaltungsanspruch nach Art. 20 Abs. 1 DSGVO (`DSGVO.art20ErhaltAnspruch`);
    2. allgemeiner Portabilitätsanspruch nach Art. 9 Abs. 6 UAbs. 1 Plattformarbeit-RL
       (`portabilitaetAnspruchArt9Abs6`);
    3. gesonderte Pflicht zur Direktübermittlung an einen Dritten auf Verlangen nach Art. 9 Abs. 6
       UAbs. 2 Satz 2 Plattformarbeit-RL (`direktuebermittlungPflichtArt9Abs6`). -/
def brueckePortabilitaetBewertungenDSGVOVsPlattformRL
    (direktuebermittlungVerlangt : Bool := false) : Ergebnis × Ergebnis × Ergebnis :=
  let dsgvoArt20 :=
    DSGVO.art20ErhaltAnspruch
      { vonBetroffenerBereitgestellt := false
        rechtsgrundlage := .vertragArt6Abs1b
        automatisiert := true
        erforderlichFuerOeffentlicheAufgabe := false
        beeintraechtigtRechteAnderer := .nein }
  let lage : PortabilitaetLageArt9Abs6 :=
    { durchPlattformarbeitGeneriert := true
      beeintraechtigtRechteDienstleistungsempfaenger := some false
      direktuebermittlungAnDrittenVerlangt := direktuebermittlungVerlangt }
  let plattformArt9Abs6 := portabilitaetAnspruchArt9Abs6 lage
  let plattformDirektuebermittlung := direktuebermittlungPflichtArt9Abs6 lage
  (dsgvoArt20, plattformArt9Abs6, plattformDirektuebermittlung)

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

/-- Strukturiertes Ergebnis der **Live-Brücke 3 (Plattformarbeit-RL × P2B-VO)** mit klaren
    Bezugsgrößen (Person vs. Anbieter): -/
structure BrueckeP2BErgebnis where
  /-- **Personenbezogen (Art. 11 Abs. 5 Plattformarbeit-RL):** Ist Art. 11 Plattformarbeit-RL für
      diese Person in dieser Vertragsbeziehung anwendbar (`.nein` bei gewerblichem P2B-Nutzer)? -/
  plattformArt11AnwendbarFuerPerson : Ergebnis
  /-- **Anbieterbezogen (Art. 11 Abs. 1 & 5 P2B-VO):** Trifft den Online-Vermittlungsdienst als
      **Anbieter** die Pflicht zur Einrichtung eines internen P2B-Beschwerdemanagementsystems
      (`.nein` bei kleinem Unternehmen `< 50` Beschäftigte und `≤ 10 Mio. EUR`; bleibt für einen
      größeren Anbieter `.ja`, unabhängig davon, ob eine konkrete Einzelperson P2B-Nutzer ist)? -/
  anbieterPflichtP2BBeschwerdesystemArt11 : Ergebnis
  /-- **Personenbezogen (Art. 10 Abs. 5 Plattformarbeit-RL):** Zulässigkeit einer
      vollautomatisierten Kontobeendigung (stets `.nein` — auch für gewerbliche P2B-Nutzer!). -/
  vollautomatischeKontobeendigungZulaessigArt10Abs5 : Ergebnis
  /-- **Vertragsbezogen (Art. 4 Abs. 1, 2, 4 und 5 P2B-VO, parametrisiert über
      `lesartP2BArt4` und `p2bMassnahmeArt4`):** Konformität der übergebenen Maßnahme nach
      Art. 4 Abs. 1, 2, 4 und 5 P2B-VO (Einschränkung, Aussetzung — einschließlich vorübergehender
      Vollaussetzung unter der gewählten `P2B.LesartArt4Vollaussetzung` — oder vollständige
      Beendigung); `some (...)` nur sofern `istGewerblicherNutzerP2B = true`, da die P2B-VO für
      Nicht-P2B-Nutzer in dieser Vertragsbeziehung nicht gilt (`none`). -/
  p2bArt4MassnahmeKonform : Option Ergebnis
deriving DecidableEq, Repr

/-- **Live-Brücke 3 (Doppel-Ausschluss für gewerbliche Nutzer auf kleinen digitalen
    Arbeitsplattformen: Art. 11 Abs. 5 Plattformarbeit-RL × Art. 11 Abs. 5 P2B-VO):**
    Vermeidet fest eingebaute 30-Tage-Standardannahmen und verdeckte Lesartenfestlegungen durch
    explizite Übergabe von `lesartP2BArt4 : P2B.LesartArt4Vollaussetzung` und
    `p2bMassnahmeArt4 : P2B.MassnahmeFallArt4` für Maßnahmen nach Art. 4 Abs. 1, 2, 4 und 5 P2B-VO
    und trennt klar zwischen personenbezogenen Rechten und der anbieterbezogenen Pflicht aus
    Art. 11 P2B-VO. -/
def brueckeP2BVsPlattformRL
    (istGewerblicherNutzerP2B : Bool)
    (kmu : P2B.KmuKennzahlen)
    (lesartP2BArt4 : P2B.LesartArt4Vollaussetzung)
    (p2bMassnahmeArt4 : P2B.MassnahmeFallArt4) : BrueckeP2BErgebnis where
  plattformArt11AnwendbarFuerPerson := art11Anwendbar istGewerblicherNutzerP2B
  anbieterPflichtP2BBeschwerdesystemArt11 :=
    P2B.beschwerdesystemPflichtArt11 .onlineVermittlungsdienst kmu
  vollautomatischeKontobeendigungZulaessigArt10Abs5 :=
    entscheidungZulaessigArt10Abs5 .beendigungVertragOderKonto false
      .selbststaendigerOhneArbeitsverhaeltnis istGewerblicherNutzerP2B
  p2bArt4MassnahmeKonform :=
    if istGewerblicherNutzerP2B then
      some (P2B.massnahmeKonformArt4 lesartP2BArt4 p2bMassnahmeArt4)
    else
      none

/-! ## Live-Cross-Act-Brücke 4: Plattformarbeit-RL × Verbandsklagen-RL (`EuLawLean.Verbandsklagen.*`) -/

/-- **Live-Brücke 4 (Kollektiver Rechtsschutz: Art. 19 Plattformarbeit-RL vs. Verbandsklagen-RL
    (EU) 2020/1828):**
    Prüft am Stichtag `datum`:
    1. Eröffnung der Verbandsklagen-RL für einen isolierten Verstoß gegen die Plattformarbeit-RL
       (nicht in Anhang I RL (EU) 2020/1828 gelistet → `.nein`);
    2. Verbrauchereigenschaft einer Person, die beruflich/erwerbsmäßig Plattformarbeit leistet
       (`Verbandsklagen.istVerbraucherArt3Nr1` → `.nein`);
    3. Anhang-I-Status der flankierenden Datenschutz- und KI-Rechtsakte (`DSGVO` Nr. `(56)`,
       `AI Act` zweite Nr. `(68)` ab **`27. Juli 2026`** gemäß Art. 110 i. V. m. Art. 113
       Buchst. d VO (EU) 2024/1689). -/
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

/-- **Live-Brücke 5 (Sachlicher Anwendungsbereich: Art. 2 Hinweisgeber-RL (EU) 2019/1937 im
    Vergleich zur Plattformarbeit-RL):**
    Prüft **ausschließlich den sachlichen Anwendungsbereich** (`Hinweisgeber.sachlichErfasstArt2`)
    und die Anhangsstellung (`Hinweisgeber.anhangStellung`) der Hinweisgeber-RL (EU) 2019/1937:
    1. Die Plattformarbeit-RL ist **nicht** im Anhang der Hinweisgeber-RL (EU) 2019/1937
       aufgeführt: ein rein arbeitsrechtlicher Verstoß ohne nationale Ausdehnung nach Art. 2 Abs. 2
       RL (EU) 2019/1937 ist sachlich nicht erfasst (`.nein`, bei ungeklärtem nationalem Recht
       `.offen`).
    2. Betrifft derselbe Vorgang zugleich die **DSGVO** (Anhang Teil I.J Ziff. ii) oder die
       **KI-VO** (Art. 87 KI-VO), ist der **sachliche Anwendungsbereich** des Art. 2 RL (EU)
       2019/1937 eröffnet (`.ja`).
    * **Nicht mitgeprüfte Zusatzvoraussetzungen:** Für den tatsächlichen Hinweisgeberschutz nach
      RL (EU) 2019/1937 müssen zusätzlich der **persönliche Anwendungsbereich (Art. 4)** und die
      **Schutzvoraussetzungen (Art. 6)** erfüllt sein; ebenso setzt der Benachteiligungsschutz des
      **Art. 22 Plattformarbeit-RL** eine Beschwerde bei der digitalen Arbeitsplattform oder ein
      angestrengtes Verfahren zur Rechtsdurchsetzung voraus. -/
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
    Monate bei KMU mit nationaler Ausnahmeregelung) sowie ausdrückliche Divergenz der beiden
    KMU-Lesarten bei inhaltlicher AGB-Änderung (`abweichungGesamterUAbs1` → `true` vs.
    `nurIntervallVerlaengerungAGBPflichtBleibt` → `false`). -/
theorem art17_abs4_aktualisierungsfristen_beidseitig :
    aktualisierungKonformArt17Abs4 .nurIntervallVerlaengerungAGBPflichtBleibt false 6 false = true ∧
    aktualisierungKonformArt17Abs4 .nurIntervallVerlaengerungAGBPflichtBleibt false 7 false = false ∧
    aktualisierungKonformArt17Abs4 .nurIntervallVerlaengerungAGBPflichtBleibt true 12 false = true ∧
    aktualisierungKonformArt17Abs4 .nurIntervallVerlaengerungAGBPflichtBleibt true 13 false = false ∧
    aktualisierungKonformArt17Abs4 .abweichungGesamterUAbs1 false 1 true = false ∧
    aktualisierungKonformArt17Abs4 .nurIntervallVerlaengerungAGBPflichtBleibt true 1 true = false ∧
    aktualisierungKonformArt17Abs4 .abweichungGesamterUAbs1 true 1 true = true := by
  decide

/-- Art. 20: Jede Beobachtung oder jeder Zugriff der digitalen Arbeitsplattform auf den privaten
    Kommunikationskanal verletzt Art. 20 Satz 2 (`.nein`); bei ausgelassener DSGVO-Angabe liefert
    das Modell ehrlich `.offen` statt `.ja`. -/
theorem art20_beobachtung_stets_unzulaessig (b1 b2 : Bool) (d : Option Bool) :
    kommunikationskanalKonformArt20
      { kanalBereitgestellt := b1
        privatSicherUndVertreterKontakt := b2
        dsgvoKonform := d
        plattformGreiftZuOderBeobachtet := true } = .nein := by
  cases b1 <;> cases b2 <;> rfl

/-- Art. 20: Offener Datenschutz-Default (`dsgvoKonform` ausgelassen → `.offen`), Konformität erst
    bei ausdrücklicher DSGVO-Konformität (`some true` → `.ja`). -/
theorem art20_dsgvo_default_offen :
    kommunikationskanalKonformArt20
      { kanalBereitgestellt := true, privatSicherUndVertreterKontakt := true } = .offen ∧
    kommunikationskanalKonformArt20
      { kanalBereitgestellt := true, privatSicherUndVertreterKontakt := true,
        dsgvoKonform := some true } = .ja ∧
    kommunikationskanalKonformArt20
      { kanalBereitgestellt := true, privatSicherUndVertreterKontakt := true,
        dsgvoKonform := some false } = .nein := by
  decide

/-- Art. 21 Abs. 1–2 i. V. m. ErwG 63: Beweismitteloffenlegung für nationale Gerichte und
    zuständige Behörden unter beiden benannten Lesarten (`weiteLesartAbs1UndErwG63` vs.
    `engeWortlautLesartAbs2`) einschließlich des offenen Defaults `none` für
    `wirksameSchutzmassnahmenVerfuegbar` (→ `.offen` bei weggelassener Schutzangabe). -/
theorem art21_offenlegung_gericht_vs_behoerde :
    offenlegungsBefugnisArt21 .engeWortlautLesartAbs2 .nationalesGericht true false = .ja ∧
    offenlegungsBefugnisArt21 .engeWortlautLesartAbs2 .zustaendigeBehoerde true false = .ja ∧
    offenlegungsBefugnisArt21 .engeWortlautLesartAbs2 .nationalesGericht true true = .offen ∧
    offenlegungsBefugnisArt21 .engeWortlautLesartAbs2 .nationalesGericht true true (some true) = .ja ∧
    offenlegungsBefugnisArt21 .engeWortlautLesartAbs2 .nationalesGericht true true (some false) = .nein ∧
    offenlegungsBefugnisArt21 .weiteLesartAbs1UndErwG63 .zustaendigeBehoerde true true = .offen ∧
    offenlegungsBefugnisArt21 .weiteLesartAbs1UndErwG63 .zustaendigeBehoerde true true (some true) = .ja ∧
    offenlegungsBefugnisArt21 .weiteLesartAbs1UndErwG63 .zustaendigeBehoerde true true (some false) = .nein ∧
    offenlegungsBefugnisArt21 .engeWortlautLesartAbs2 .zustaendigeBehoerde true true (some true) = .offen ∧
    offenlegungsBefugnisArt21 .weiteLesartAbs1UndErwG63 .zustaendigeBehoerde false true (some true) = .nein := by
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

/-- Art. 24 Abs. 1 — **Trennung von Behördenzuständigkeit (UAbs. 1) und Bußgeldobergrenze
    (UAbs. 2):** Für Art. 11 greift zwar pauschal die Bußgeldobergrenze des Art. 83 Abs. 5 DSGVO
    (`true`), aber die Zuständigkeit der Datenschutzaufsicht nach UAbs. 1 besteht nur für
    **Datenschutzangelegenheiten** — bei einem reinen Begründungsstreit über eine automatisiert
    unterstützte Zahlungsverweigerung außerhalb des Datenschutzes (`some false`) ist die
    Datenschutzaufsicht nicht zuständig (`.nein`), bei ungeklärtem Datenschutzbezug `.offen`. -/
theorem art24_abs1_zustaendigkeit_vs_bussgeldobergrenze_getrennt :
    unterliegtArt83Abs5DSGVOBussgeldArt24Abs1 .art11MenschlicheUeberpruefung = true ∧
    datenschutzaufsichtZustaendigArt24Abs1UAbs1 .art11MenschlicheUeberpruefung (some false) = .nein ∧
    datenschutzaufsichtZustaendigArt24Abs1UAbs1 .art11MenschlicheUeberpruefung (some true) = .ja ∧
    datenschutzaufsichtZustaendigArt24Abs1UAbs1 .art11MenschlicheUeberpruefung none = .offen ∧
    unterliegtArt83Abs5DSGVOBussgeldArt24Abs1 .art12SicherheitUndGesundheitsschutz = false ∧
    datenschutzaufsichtZustaendigArt24Abs1UAbs1 .art12SicherheitUndGesundheitsschutz (some true) = .nein := by
  decide

/-- Art. 24 Abs. 6 — **Sprachfassungsabweichung DE vs. EN/FR:** DE („gerichtliche Entscheidung“)
    schließt behördliche Statusentscheidungen aus (`.nein`), während EN (*„legal ruling“*) und FR
    (*„décision légale“*) sie erfassen können (`.ja`). -/
theorem art24_abs6_sprachabweichung_de_vs_en_fr :
    sanktionArt24Abs6BeiBehoerdenentscheidung .deWortlautNurGerichtlich = .nein ∧
    sanktionArt24Abs6BeiBehoerdenentscheidung .enFrWortlautJedeRechtlicheEntscheidung = .ja := by
  decide

/-- Art. 28 Satz 2 i. V. m. Art. 29 Abs. 4: Tarifvertragliche Abweichungen sind ausschließlich für
    **Art. 12**, **Art. 13** (mit nationaler Ermächtigung der Sozialpartner und Wahrung des
    Gesamtschutzniveaus) sowie **Art. 17** (zusätzlich nur bei wirksamer Übertragung nach Art. 29
    Abs. 4) zulässig; **Art. 14** und **Art. 16** sind ebenso wie Art. 7 und Art. 8 ausdrücklich
    ausgeschlossen (`.nein`)! -/
theorem art28_tarifabweichung_grenzen :
    let uebertragungOk : UebertragungsStatusArt29Abs4 := .uebertragen true (some true)
    let uebertragungOhneAntrag : UebertragungsStatusArt29Abs4 := .uebertragen false (some true)
    tarifvertraglicheAbweichungZulaessigArt28 .art7VerboteneDatenverarbeitung (some true) (some true) uebertragungOk = .nein ∧
    tarifvertraglicheAbweichungZulaessigArt28 .art8DatenschutzFolgenabschaetzung (some true) (some true) uebertragungOk = .nein ∧
    tarifvertraglicheAbweichungZulaessigArt28 .art12SicherheitUndGesundheitsschutz (some true) (some true) .nichtUebertragen = .ja ∧
    tarifvertraglicheAbweichungZulaessigArt28 .art12SicherheitUndGesundheitsschutz (some false) (some true) .nichtUebertragen = .nein ∧
    tarifvertraglicheAbweichungZulaessigArt28 .art12SicherheitUndGesundheitsschutz none (some true) .nichtUebertragen = .offen ∧
    tarifvertraglicheAbweichungZulaessigArt28 .art13UnterrichtungUndAnhoerung (some true) (some true) .nichtUebertragen = .ja ∧
    -- Art. 14 und Art. 16 sind in Art. 28 Satz 2 ausdrücklich NICHT erfasst!
    tarifvertraglicheAbweichungZulaessigArt28 .art14DirekteUnterrichtungOhneVertreter (some true) (some true) uebertragungOk = .nein ∧
    tarifvertraglicheAbweichungZulaessigArt28 .art16MeldungPlattformarbeit (some true) (some true) uebertragungOk = .nein ∧
    -- Art. 17 verlangt zusätzlich wirksame Durchführungsübertragung nach Art. 29 Abs. 4
    tarifvertraglicheAbweichungZulaessigArt28 .art17ZugangZuInformationen (some true) (some true) .nichtUebertragen = .nein ∧
    tarifvertraglicheAbweichungZulaessigArt28 .art17ZugangZuInformationen (some true) (some true) uebertragungOhneAntrag = .nein ∧
    tarifvertraglicheAbweichungZulaessigArt28 .art17ZugangZuInformationen (some true) (some true) uebertragungOk = .ja := by
  decide

/-- **Cross-Act-Beweis 1A (Biometrische Emotionserkennung am Arbeitsplatz: KI-VO Art. 5 Abs. 1
    Buchst. f vs. Plattformarbeit-RL Art. 7 Abs. 1 Buchst. a):**
    Am `2. Dezember 2026` (`20261202`) unterfällt ein vorausgesetztes System zur biometrischen
    Emotionsinferenz zu einem Sicherheitszweck (nicht rein körperliche Müdigkeit i. S. d. ErwG 18
    KI-VO) **nicht** dem Verbot des **Art. 5 Abs. 1 Buchst. f KI-VO** (`.nein` — ohne allgemeine
    Zulässigkeit nach sonstigem Recht zu begründen), wird aber durch **Art. 7 Abs. 1 Buchst. a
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
    Für ein neu in Verkehr gebrachtes System greifen am `2. Dezember 2026` (`20261202`) Art. 7–11
    Plattformarbeit-RL (`true`), während die Hochrisiko-KI-Pflichten nach Art. 6 Abs. 2 i. V. m.
    Anhang III Nr. 4 KI-VO erst exakt ein Jahr später am `2. Dezember 2027` (`20271202`) wirksam
    werden (`.nein` am `20261202` und `20271201`, `.ja` ab `20271202`; Bestandsschutz nach Art. 111
    Abs. 2 KI-VO für Altsysteme — unbeschadet des Art. 5 KI-VO und der Übergangsfrist bis zum
    `2. August 2030` für behördlich zu verwendende Hochrisiko-KI-Systeme — bleibt als Grenze
    vorbehalten). -/
theorem bruecke_kiVO_anhangIII_nr4_zeitstaffelung_vs_plattformRL :
    brueckeHochrisikoAnhangIIINr4VsPlattformRL 20261202 = (true, .nein) ∧
    brueckeHochrisikoAnhangIIINr4VsPlattformRL 20271201 = (true, .nein) ∧
    brueckeHochrisikoAnhangIIINr4VsPlattformRL 20271202 = (true, .ja) := by
  decide

/-- **Cross-Act-Beweis 2A (DSFA-Bußgeldeskalation: Art. 24 Abs. 1 UAbs. 2 Plattformarbeit-RL vs.
    Art. 83 Abs. 4 Buchst. a DSGVO):**
    Für ein Unternehmen mit `400 000 000 EUR` weltweitem Jahresumsatz liegt eine Geldbuße von
    `15 000 000 EUR` für einen DSFA-Verstoß nach Art. 35 DSGVO außerhalb des Stufen-1-Rahmens
    des Art. 83 Abs. 4 Buchst. a DSGVO (max. `10 Mio. EUR`, da `10 Mio. EUR > 2 % = 8 Mio. EUR`
    → `.nein`), liegt aber bei einem DSFA-Verstoß gegen **Art. 8 Plattformarbeit-RL** infolge der
    Verweisung des **Art. 24 Abs. 1 UAbs. 2** auf **Art. 83 Abs. 5 DSGVO** (`20 Mio. EUR`, da
    `20 Mio. EUR > 4 % = 16 Mio. EUR`) innerhalb des zulässigen Bußgeldrahmens (`.offen`)! -/
theorem bruecke_dsgvo_art83_dsfa_bussgeld_eskalation :
    brueckeDsfaBussgeldArt24Abs1VsArt83DSGVO 15_000_000 400_000_000 = (.nein, .offen) ∧
    brueckeDsfaBussgeldArt24Abs1VsArt83DSGVO 10_000_000 400_000_000 = (.offen, .offen) ∧
    brueckeDsfaBussgeldArt24Abs1VsArt83DSGVO 10_000_001 400_000_000 = (.nein, .offen) ∧
    brueckeDsfaBussgeldArt24Abs1VsArt83DSGVO 20_000_000 400_000_000 = (.nein, .offen) ∧
    brueckeDsfaBussgeldArt24Abs1VsArt83DSGVO 20_000_001 400_000_000 = (.nein, .nein) := by
  decide

/-- **Cross-Act-Beweis 2B & 2C (Portabilität & Direktübermittlung Art. 9 Abs. 6 vs. Art. 20 DSGVO;
    Kontobeendigung Art. 10 Abs. 5 vs. Art. 22 DSGVO):**
    1. Generierte Plattform-Bewertungen scheitern an Art. 20 Abs. 1 DSGVO (`.nein`), sind aber nach
       Art. 9 Abs. 6 Plattformarbeit-RL allgemein übertragbar (`.ja`); die Pflicht zur
       Direktübermittlung an einen Dritten hängt gesondert vom Verlangen ab (`.nein` vs. `.ja`).
    2. Eine unter Art. 22 Abs. 2 Buchst. a & Abs. 3 DSGVO zulässige vollautomatisierte
       Kontobeendigung (`.ja`) ist nach Art. 10 Abs. 5 Plattformarbeit-RL absolut verboten (`.nein`)
       — auch gegenüber Selbstständigen ohne Arbeitsverhältnis. -/
theorem bruecke_dsgvo_art20_und_art22_vs_plattformRL :
    brueckePortabilitaetBewertungenDSGVOVsPlattformRL false = (.nein, .ja, .nein) ∧
    brueckePortabilitaetBewertungenDSGVOVsPlattformRL true = (.nein, .ja, .ja) ∧
    brueckeKontobeendigungArt22DSGVOVsArt10Abs5PlattformRL .plattformbeschaeftigter = (.ja, .nein) ∧
    brueckeKontobeendigungArt22DSGVOVsArt10Abs5PlattformRL .selbststaendigerOhneArbeitsverhaeltnis = (.ja, .nein) := by
  decide

/-- **Cross-Act-Beweis 3 (Doppel-Ausschluss für gewerbliche Nutzer auf kleinen digitalen
    Arbeitsplattformen: Art. 11 Abs. 5 Plattformarbeit-RL × Art. 11 Abs. 5 P2B-VO):**
    1. Für einen selbstständigen Plattformarbeiter, der „gewerblicher Nutzer“ (Art. 2 Nr. 1 P2B-VO)
       einer **kleinen digitalen Arbeitsplattform** (`35` Beschäftigte `< 50`, `6 Mio. EUR` Umsatz
       `≤ 10 Mio. EUR`) ist, greift weder **Art. 11 Plattformarbeit-RL** (`.nein`) noch trifft den
       **Anbieter** die Pflicht zum internen **P2B-Beschwerdemanagementsystem** (`.nein` nach Art. 11
       Abs. 5 P2B-VO). Gleichwohl bleibt eine vollautomatisierte Kontobeendigung nach **Art. 10
       Abs. 5 Plattformarbeit-RL** verboten (`.nein`), und die parametrisierte P2B-Art.-4-Prüfung
       weist `29` Tage als unkonform (`some .nein`) und `30` Tage als konform (`some .ja`) aus.
    2. Für eine **vorübergehende Vollaussetzung** mit `0` Tagen Vorlauf und vollständiger
       Begründung spiegelt die Brücke unter den drei P2B-Lesarten (`wortlautLuecke`, `analogAbs1`,
       `analogAbs2`) exakt die drei P2B-Ergebnisse `[some .offen, some .ja, some .nein]` wider.
    3. Auf einer **mittleren/großen Plattform** (`60` Beschäftigte `≥ 50`) trifft den **Anbieter**
       die Pflicht zum P2B-Beschwerdesystem nach Art. 11 P2B-VO (`.ja`).
    4. **Statuswechsel unter der Voraussetzung, dass rechtliche Neueinstufung (etwa über Art. 5)
       und Wegfall der P2B-Rolle (`istGewerblicherNutzerP2B = false`) in derselben
       Vertragsbeziehung eintreten:** Art. 11 Plattformarbeit-RL greift dann voll ein (`.ja`),
       während Art. 4 P2B-VO für diese Vertragsbeziehung nicht mehr einschlägig ist (`none`); die
       anbieterbezogene Pflicht nach Art. 11 P2B-VO hängt dagegen weiter allein von der Größe des
       Anbieters ab (`.nein` bei kleiner, `.ja` bei großer Plattform). -/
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
    let vollaussetzungOhneVorlauf : P2B.MassnahmeFallArt4 :=
      { massnahme := .vollstaendigeAussetzung
        dauerhafterDatentraeger := true
        begruendungInhaltVollstaendig := true
        vorOderBeiWirksamwerden := true
        vorlaufTage := 0
        unverzueglichBereitgestellt := true
        ausnahmeAbs4 := .keine
        gesetzlichesOffenlegungsverbot := false }
    -- Doppel-Ausschluss: weder Art. 11 Plattformarbeit-RL noch anbieterbezogene P2B-Art.-11-Pflicht;
    -- parametrisierte Art.-4-P2B-Beendigung: 29 Tage → some .nein, 30 Tage → some .ja
    brueckeP2BVsPlattformRL true kleinePlattform .wortlautLuecke (P2B.standardBeendigung 29) =
      ⟨.nein, .nein, .nein, some .nein⟩ ∧
    brueckeP2BVsPlattformRL true kleinePlattform .wortlautLuecke (P2B.standardBeendigung 30) =
      ⟨.nein, .nein, .nein, some .ja⟩ ∧
    -- Vorübergehende Vollaussetzung: alle drei P2B-Lesarten durchgereicht → [some .offen, some .ja, some .nein]
    (brueckeP2BVsPlattformRL true kleinePlattform .wortlautLuecke vollaussetzungOhneVorlauf).p2bArt4MassnahmeKonform =
      some .offen ∧
    (brueckeP2BVsPlattformRL true kleinePlattform .analogAbs1 vollaussetzungOhneVorlauf).p2bArt4MassnahmeKonform =
      some .ja ∧
    (brueckeP2BVsPlattformRL true kleinePlattform .analogAbs2 vollaussetzungOhneVorlauf).p2bArt4MassnahmeKonform =
      some .nein ∧
    -- Große Plattform: Anbieter trifft P2B-Art.-11-Beschwerdesystempflicht
    brueckeP2BVsPlattformRL true grossePlattform .wortlautLuecke (P2B.standardBeendigung 30) =
      ⟨.nein, .ja, .nein, some .ja⟩ ∧
    -- Vorausgesetzter Wegfall der P2B-Rolle in derselben Vertragsbeziehung (nach Neueinstufung):
    -- Art. 11 Plattformarbeit-RL greift (.ja), P2B Art. 4 nicht einschlägig (none),
    -- anbieterbezogene P2B-Art.-11-Pflicht bleibt größenabhängig (.nein klein / .ja groß)
    brueckeP2BVsPlattformRL false kleinePlattform .wortlautLuecke (P2B.standardBeendigung 30) =
      ⟨.ja, .nein, .nein, none⟩ ∧
    brueckeP2BVsPlattformRL false grossePlattform .wortlautLuecke (P2B.standardBeendigung 30) =
      ⟨.ja, .ja, .nein, none⟩ := by
  decide

/-- **Cross-Act-Beweis 4 (Verbandsklagen-RL (EU) 2020/1828 vs. Art. 19 Plattformarbeit-RL —
    beidseitiger KI-VO-Stichtag `20260726` vs. `20260727` sowie `20261202`):**
    Die Plattformarbeit-RL steht nicht in Anhang I der RL (EU) 2020/1828 (und beruflich tätige
    Plattformarbeiter sind keine Verbraucher nach Art. 3 Nr. 1). Die flankierende KI-VO tritt gemäß
    Art. 110 i. V. m. Art. 113 Buchst. d VO (EU) 2024/1689 bereits am **`27. Juli 2026`**
    (`20260727`) als zweite Nr. `(68)` in Anhang I ein (`20260726` → `.nichtInAnhangI`, `20260727`
    und `20261202` → `.direktInAnhangI 68`); die DSGVO ist durchgängig unter Nr. `(56)` gelistet. -/
theorem bruecke_verbandsklagen_nicht_in_anhangI_vs_art19_und_dsgvo :
    brueckeVerbandsklagenVsPlattformRL 20260726 =
      (.nein, .nein, .direktInAnhangI 56, .nichtInAnhangI) ∧
    brueckeVerbandsklagenVsPlattformRL 20260727 =
      (.nein, .nein, .direktInAnhangI 56, .direktInAnhangI 68) ∧
    brueckeVerbandsklagenVsPlattformRL 20261202 =
      (.nein, .nein, .direktInAnhangI 56, .direktInAnhangI 68) := by
  decide

/-- **Cross-Act-Beweis 5 (Sachlicher Anwendungsbereich nach Art. 2 Hinweisgeber-RL (EU) 2019/1937
    vs. Plattformarbeit-RL):**
    Rein arbeitsrechtliche Verstöße gegen die Plattformarbeit-RL fallen mangels Anhangsnennung
    nicht in den sachlichen Anwendungsbereich des Art. 2 Abs. 1 Hinweisgeber-RL (`.nein` ohne
    nationale Ausdehnung nach Art. 2 Abs. 2, `.offen` bei ungeklärtem nationalem Recht), während
    gleichzeitige DSGVO-Verstöße (Anhang Teil I.J Ziff. ii) oder KI-VO-Verstöße (Art. 87 KI-VO)
    den **sachlichen Anwendungsbereich** des Art. 2 Hinweisgeber-RL eröffnen (`.ja`). Persönlicher
    Anwendungsbereich (Art. 4), Schutzvoraussetzungen (Art. 6) der Hinweisgeber-RL sowie der
    Auslöser nach Art. 22 Plattformarbeit-RL sind nicht Gegenstand dieses Satzes. -/
theorem bruecke_hinweisgeber_arbeitsrecht_vs_datenschutz_und_kivo :
    brueckeHinweisgeberVsPlattformRL (some false) =
      (.nein, .ja, .ja, .teilIAusserhalbIB, .erstreckungDurchAnwendungsbefehlAusserhalbAnhang) ∧
    brueckeHinweisgeberVsPlattformRL none =
      (.offen, .ja, .ja, .teilIAusserhalbIB, .erstreckungDurchAnwendungsbefehlAusserhalbAnhang) := by
  decide

end EuLawLean.Plattformarbeit
