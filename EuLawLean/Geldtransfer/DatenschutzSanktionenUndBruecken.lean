import EuLawLean.Geldtransfer.KryptowerteTravelRule
import EuLawLean.MiCA.GeltungUndTokenKategorien
import EuLawLean.MiCA.CaspMarktmissbrauchUndDora
import EuLawLean.SEPA.EchtzeitueberweisungenUndVoP
import EuLawLean.PSD2.GeltungUndZugang
import EuLawLean.DSGVO.Betroffenenrechte
import EuLawLean.DSGVO.HaftungUndBussgeld

/-!
# Geldtransfer-Verordnung (TFR II): Datenschutz, `5 + 5` Jahre Aufbewahrung, Sanktionen, Geltungsbeginn und Live-Cross-Act-Brücken (Art. 23–40 VO (EU) 2023/1113)

Rechtsakt: Verordnung (EU) 2023/1113 (TFR II), konsolidierte Fassung vom 9. 6. 2023
(`02023R1113-20230609`, inkl. Berichtigung `32023R1113R(01)` ABl. L 2023/90032 vom 17. 10. 2023);
ergänzend Erstfassung `32023R1113` ausschließlich für Erwägungsgründe (ErwG 18, 19, 34, 46, 54,
55, 58, 59, 61, 64) sowie Live-Brücken zu:
* `EuLawLean.MiCA` (`02023R1114-20240109`),
* `EuLawLean.SEPA` (`02012R0260-20240408`),
* `EuLawLean.PSD2` (`02015L2366-20250117`),
* `EuLawLean.DSGVO` (`02016R0679-20160504`).

Text-, System- und Cross-Act-Befunde in Art. 23–40 (`02023R1113-20230609`):
* **Art. 3 Nr. 15 & Art. 40 TFR II vs. Art. 3 Abs. 1 Nr. 15 & Art. 143 Abs. 3 MiCA
  (Auslegungsfrage zur Adressatenstellung von Alt-CASP, zeitlich erledigt seit `1. 7. 2026`):**
  Beide Verordnungen gelten einheitlich ab dem **`30. Dezember 2024`** (`20241230`, Art. 40 UAbs. 2
  TFR II, Art. 149 Abs. 2 MiCA, ErwG 64 TFR II). Art. 3 Nr. 15 TFR II verweist jedoch auf die
  CASP-Definition in **Art. 3 Abs. 1 Nr. 15 MiCA**, die einen Anbieter verlangt, dem es „gestattet
  ist, gemäß **Artikel 59** Kryptowerte-Dienstleistungen zu erbringen“. Vor dem `30. 12. 2024` nach
  nationalem Recht tätige Alt-CASP, die lediglich unter der Übergangsfrist des **Art. 143 Abs. 3
  MiCA** (bis längstens **`1. Juli 2026`**, `20260701`) ohne Art.-59/63-Zulassung fortarbeiteten,
  erfüllen den Wortlaut des Art. 3 Abs. 1 Nr. 15 MiCA nicht; zugleich streicht **Art. 38 Nr. 1
  TFR II** die bisherigen VASP-Tatbestände (Art. 2 Abs. 1 Nr. 3 Buchst. g und h AMLD4). Ob Alt-CASP
  während der Übergangszeit überhaupt Adressaten der TFR II waren, ist daher eine Auslegungsfrage
  (Wortlaut „nur Art. 59“ vs. teleologische Einbeziehung von Art. 143 Abs. 3) und im Modell ohne
  festgelegte Lesart ehrlich `.offen` (`LesartAltCaspDefinition`). Seit dem `1. Juli 2026` ist die
  Übergangszeit ausgelaufen und die Frage zeitlich erledigt.
* **Art. 5, Art. 7 Abs. 5, Art. 8 Abs. 1 UAbs. 2 & Art. 23 TFR II vs. Art. 5a & Art. 5d SEPA-VO
  (Abgrenzung und Vereinbarkeit — keine Normkollision):**
  TFR II und SEPA-Echtzeitüberweisungen sind rechtlich miteinander vereinbar:
  1. **Art. 8 Abs. 1 UAbs. 2 Buchst. b TFR II** gestattet dem Empfänger-ZDL ausdrücklich, fehlende
     Angaben anzufordern, „**bevor oder nachdem** er die Gutschrift … ausführt“ — er muss die
     `10`-Sekunden-Ausführungsfrist des Art. 5a Abs. 4 Buchst. c SEPA-VO daher nicht durch ein
     Abwarten der `3`-Arbeitstage-Nachlieferung (Art. 5 Abs. 2) sprengen.
  2. **Art. 7 Abs. 5 TFR II** fingiert die Überprüfung der Empfängerangaben bei bestehendem
     AMLD4-KYC (Art. 13/40 oder Art. 14 Abs. 5 AMLD4) als ausgeführt.
  3. **Art. 5d Abs. 2 UAbs. 2 SEPA-VO** (i. d. F. VO (EU) 2024/886 + Berichtigung `32024R0886R(03)`)
     lässt das Unionsrecht zur Verhinderung von Geldwäsche und Terrorismusfinanzierung sowie
     Nicht-Art.-215-Maßnahmen ausdrücklich **unberührt**; das Verbot transaktionsbasierter Prüfungen
     nach Art. 5d Abs. 2 UAbs. 1 betrifft ab dem `9. 1. 2025` nur *gezielte finanzielle restriktive
     Maßnahmen nach Art. 215 AEUV* (ersetzt durch mindestens tägliches Bestandskunden-Screening nach
     Art. 5d Abs. 1).
  4. **Art. 23 TFR II** verlangt interne Strategien, Verfahren und Kontrollen zur Umsetzung
     restriktiver Maßnahmen, jedoch kein transaktionsbezogenes Einzelscreening jeder Überweisung.
* **Art. 29 Buchst. c vs. Art. 21 (Asymmetrie der Mindestsanktionen für zwischengeschaltete CASP):**
  Art. 29 Buchst. c löst die Mindestsanktionen nach Art. 59 Abs. 2–3 RL (EU) 2015/849 beim
  Versäumnis wirksamer risikobasierter Verfahren für ZDL sowohl bei Art. 8 (Empfänger-ZDL) als auch
  bei **Art. 12** (zwischengeschalteter ZDL) aus — ohne Schweregrad-Erfordernis. Bei CASP nennt
  Art. 29 Buchst. c hingegen nur **Art. 17** (Begünstigten-CASP) und lässt **Art. 21**
  (zwischengeschalteter CASP) aus; letzterer unterfällt Art. 29 erst bei *schwerwiegendem* Verstoß
  über Art. 29 Buchst. d (Art. 28 Abs. 1 sichert gleichwohl das Sanktions-Ob im nationalen Recht).
* **Art. 26 Abs. 3 (erledigte Alt-Übergangsvorschrift ab `25. Juni 2015`):**
  Art. 26 Abs. 3 wurde unverändert aus Art. 16 Abs. 3 der aufgehobenen VO (EU) 2015/847 in die
  Neufassung übernommen: die `5`-Jahres-Frist ab `25. 6. 2015` endete bereits `2020`, die
  optionale `+5`-Jahres-Verlängerung (Satz 2) am **`25. Juni 2025`** — nur sechs Monate nach
  Geltungsbeginn der TFR II (`30. 12. 2024`), und die Norm erfasst ausschließlich
  Zahlungsdienstleister (keine CASP).
* **DE-Redaktionsfehler (wirkungslos):** Art. 28 Abs. 3 und ErwG 55 („Artikel 9a **Buchstabe** 7“
  der VO (EU) Nr. 1093/2010 statt **Absatz 7**, EN „Article 9a(7)“, FR „article 9 bis, paragraphe
  7“); Art. 38 Nr. 2 Buchst. c („es sei denn, **der Kryptowert der Kryptowert** fällt“).
* **Verweise auf RL (EU) 2015/849 (AMLD4) im Licht von AMLR (`32024R1624`) und AMLD6 (`32024L1640`):**
  Die Verweise der TFR II auf die RL (EU) 2015/849 sind bis zum **`9. Juli 2027`** noch unmittelbar
  geltendes Recht. Mit Wirkung vom **`10. Juli 2027`** (`20270710`) hebt **Art. 77 UAbs. 1 RL (EU)
  2024/1640 (AMLD6)** die RL (EU) 2015/849 auf; **Art. 77 UAbs. 2 AMLD6** und **Art. 89 VO (EU)
  2024/1624 (AMLR)** leiten Bezugnahmen über die Entsprechungstabellen (Anhang VI AMLR und Anhang
  AMLD6) über. **Wichtige Tabellenlücke:** Die Entsprechungstabellen enthalten **keine Zeilen** für
  die erst durch Art. 38 TFR II in die AMLD4 eingefügten **Art. 18 Abs. 5–6, Art. 19a und Art. 19b
  AMLD4** (die Tabellen springen von Art. 19 → Art. 36 direkt zu Art. 20; inhaltlicher Nachfolger
  von Art. 19a ist Art. 40 AMLR). Zudem sah Art. 37 Abs. 1 TFR II eine Überprüfungspflicht der
  Kommission binnen 12 Monaten nach Inkrafttreten der AMLR vor (`9. 7. 2025`), ohne dass bislang
  eine förmliche Änderungsverordnung zur TFR II erlassen wurde.

Modelliert:
* **Art. 23–27:** Interne Sanktionskontrollen (Art. 23), Auskunftspflicht ausschließlich gegenüber
  inländischen AML/CFT-Behörden mit unbestimmtem Zeitbegriff „unverzüglich“ (Art. 24), strenge
  AML/CFT-Zweckbindung und absolutes Verbot kommerzieller Weiterverarbeitung (Art. 25 Abs. 2)
  getrennt von der eigenständigen Art.-13-DSGVO-Vorabinformationspflicht für Neukunden (Art. 25
  Abs. 3), `5`-Jahre-Regelaufbewahrung + bis zu `5` Jahre optionale nationale AML/CFT-Verlängerung
  (`10` Jahre max.) unter ausdrücklichem Vorbehalt anderweitiger nationaler Rechtsgrundlagen wie
  Steuer- oder Handelsrecht (Art. 26 Abs. 1–2) sowie Altverfahrens-Übergangsregel ab `25. 6. 2015`
  inkl. `+5`-Jahres-Satz 2 (Art. 26 Abs. 3).
* **Art. 28–33, 35, 37, 40:** Sanktions- und Maßnahmensystem, Strafrechts-Opt-out (Art. 28 Abs. 1),
  Verantwortlichkeit juristischer Personen (Art. 28 Abs. 5–6), Mindestsanktions-Katalog inkl.
  Art.-29-Buchst.-c-Asymmetrie, Einzelfall-Bekanntmachung (Art. 30), interne Whistleblowing-Kanäle
  (Art. 32 Abs. 2), Drittlands-Währungsvereinbarungen mit `18`-Monats-Entscheidungsfrist
  (Art. 35 Abs. 6 UAbs. 2), Überprüfungsfristen (Art. 37) sowie Geltungsbeginn **`30. 12. 2024`**
  (Art. 40) und AMLD4-Aufhebungsstichtag **`10. 7. 2027`** (Art. 77 UAbs. 1–2 AMLD6) mit
  Unterscheidung zwischen in den Entsprechungstabellen abgebildeten und nicht abgebildeten Normen.
* **Vier Live-Cross-Act-Brücken:**
  1. `EuLawLean.MiCA` (Geltungsbeginn `20241230`, `LesartAltCaspDefinition` zu Art. 3 Nr. 15 TFR II
     i. V. m. Art. 3 Abs. 1 Nr. 15 & Art. 143 Abs. 3 MiCA, Art. 60 Abs. 3),
  2. `EuLawLean.SEPA` (Vereinbarkeitsnachweis: Art. 8 Abs. 1 UAbs. 2 Buchst. b & Art. 7 Abs. 5
     TFR II mit Art. 5a 10-Sekunden-Frist; Art. 23 TFR II mit Art. 5d Abs. 1–2 SEPA-VO),
  3. `EuLawLean.PSD2` (Art. 3 Nr. 5 ZDL-Kategorien inkl. Art. 32 PSD2 / Art. 9 EMD2 ohne Art. 33 AISP;
     räumliche One-Leg-Geltungsbreite Art. 2 Abs. 1 TFR II vs. Art. 2 Abs. 4 PSD2),
  4. `EuLawLean.DSGVO` (Art. 26 TFR II `5 + 5 = 10` Jahre TFR-II-Aufbewahrungsgrenze vs. Art. 17
     Abs. 1 und Abs. 3 Buchst. b DSGVO unter Berücksichtigung anderweitiger Rechtsgrundlagen sowie
     Art. 25 Abs. 2 Verbot kommerzieller Weiterverarbeitung vs. Art. 83 Abs. 5 Buchst. a DSGVO).

Nicht modelliert:
* Einzelne nationale Umsetzungen der Art.-28-Sanktionsvorschriften, nationale Strafrechts-Opt-outs
  und konkrete nationale Verlängerungsgesetze nach Art. 26 Abs. 2 (als Parameter bzw. `.offen`).
* Inhaltliche Einzelvorgaben der EBA- und EDSA-Leitlinien nach Art. 23, Art. 25 Abs. 4 UAbs. 2 und
  Art. 36.
-/

namespace EuLawLean.Geldtransfer

open EuLawLean

/-! ## Wörtliche Zitate (`02023R1113-20230609` & `32023R1113`) -/

def art23 : Zitat := zitat "02023R1113-20230609" "Art. 23"
  "Zahlungsdienstleister und Anbieter von Krypto-Dienstleistungen verfügen über interne Strategien, \
  Verfahren und Kontrollen, die die Umsetzung restriktiver Maßnahmen der Union und der \
  Mitgliedstaaten bei der Durchführung von Geldtransfers und Transfers von Kryptowerten im Rahmen \
  dieser Verordnung sicherstellen."

def art24 : Zitat := zitat "02023R1113-20230609" "Art. 24"
  "Zahlungsdienstleister und Anbieter von Krypto-Dienstleistungen beantworten vollständig und \
  unverzüglich, auch über eine zentrale Kontaktstelle gemäß Artikel 45 Absatz 9 der Richtlinie \
  (EU) 2015/849, falls eine solche Kontaktstelle benannt wurde, und unter Einhaltung der \
  Verfahrensvorschriften des Rechts des Mitgliedstaats, in dem sie ansässig sind oder \
  gegebenenfalls ihren Sitz haben, ausschließlich Anfragen der für die Verhinderung und die \
  Bekämpfung von Geldwäsche oder Terrorismusfinanzierung zuständigen Behörden dieses \
  Mitgliedstaats zu den nach dieser Verordnung vorgeschriebenen Angaben."

def art25_1_bis_3 : Zitat := zitat "02023R1113-20230609" "Art. 25 Abs. 1–3"
  "(1) Für die Verarbeitung personenbezogener Daten im Rahmen der vorliegenden Verordnung gilt die \
  Verordnung (EU) 2016/679. Für die Verarbeitung personenbezogener Daten im Rahmen der \
  vorliegenden Verordnung durch die Kommission oder die EBA gilt die Verordnung (EU) 2018/1725. (2) \
  Personenbezogene Daten dürfen von Zahlungsdienstleistern und Anbietern von \
  Krypto-Dienstleistungen auf der Grundlage dieser Verordnung ausschließlich für die Zwecke der \
  Verhinderung von Geldwäsche und Terrorismusfinanzierung verarbeitet werden und nicht in einer \
  Weise weiterverarbeitet werden, die mit diesen Zwecken unvereinbar ist. Es ist untersagt, \
  personenbezogene Daten auf der Grundlage dieser Verordnung für kommerzielle Zwecke zu \
  verarbeiten. (3) Zahlungsdienstleister und Anbieter von Krypto-Dienstleistungen stellen neuen \
  Kunden die nach Artikel 13 der Verordnung (EU) 2016/679 vorgeschriebenen Informationen zur \
  Verfügung, bevor sie eine Geschäftsbeziehung begründen oder gelegentliche Transaktionen \
  ausführen."

def art26_1_bis_3 : Zitat := zitat "02023R1113-20230609" "Art. 26 Abs. 1–3"
  "(1) Angaben zum Zahler oder zum Zahlungsempfänger bzw. zum Originator und zum Begünstigten \
  dürfen nicht länger als unbedingt erforderlich aufbewahrt werden. Die Zahlungsdienstleister des \
  Zahlers und des Zahlungsempfängers bewahren Aufzeichnungen der in den Artikeln 4 bis 7 genannten \
  Angaben und die Anbieter von Krypto-Dienstleistungen des Originators und des Begünstigten \
  Aufzeichnungen der in den Artikeln 14 bis 16 genannten Angaben fünf Jahre lang auf. (2) Nach \
  Ablauf der in Absatz 1 genannten Aufbewahrungsfrist stellen die Zahlungsdienstleister und die \
  Anbieter von Krypto-Dienstleistungen sicher, dass die personenbezogenen Daten gelöscht werden, \
  es sei denn, das nationale Recht enthält andere Bestimmungen, die regeln, unter welchen Umständen \
  Zahlungsdienstleister und Anbieter von Krypto-Dienstleistungen diese Daten länger aufbewahren \
  dürfen oder müssen. Die Mitgliedstaaten dürfen eine weitere Aufbewahrung nur nach einer \
  eingehenden Prüfung der Erforderlichkeit und Verhältnismäßigkeit einer solchen weiteren \
  Aufbewahrung gestatten oder vorschreiben, wenn sie dies für die Verhinderung, Aufdeckung oder \
  Ermittlung von Geldwäsche oder Terrorismusfinanzierung für erforderlich halten. Die Frist für \
  diese weitere Aufbewahrung darf einen Zeitraum von fünf Jahren nicht überschreiten. (3) Ist in \
  einem Mitgliedstaat am 25. Juni 2015 ein Gerichtsverfahren betreffend die Verhinderung, \
  Aufdeckung, Ermittlung oder Verfolgung von mutmaßlicher Geldwäsche oder Terrorismusfinanzierung \
  anhängig und besitzt ein Zahlungsdienstleister Informationen oder Unterlagen im Zusammenhang mit \
  diesem anhängigen Verfahren, so darf der Zahlungsdienstleister diese Informationen oder \
  Unterlagen im Einklang mit den nationalen Rechtsvorschriften ab dem 25. Juni 2015 fünf Jahre \
  lang aufbewahren. Die Mitgliedstaaten können unbeschadet ihrer Beweisregelungen im nationalen \
  Strafrecht, die auf laufende strafrechtliche Ermittlungen und Gerichtsverfahren Anwendung finden, \
  die Aufbewahrung dieser Informationen oder Unterlagen für weitere fünf Jahre gestatten oder \
  vorschreiben, sofern die Erforderlichkeit und Verhältnismäßigkeit dieser weiteren Aufbewahrung \
  für die Verhinderung, Aufdeckung, Ermittlung oder Verfolgung mutmaßlicher Geldwäsche oder \
  Terrorismusfinanzierung festgestellt wurde."

def art28_1_uabs2 : Zitat := zitat "02023R1113-20230609" "Art. 28 Abs. 1"
  "Die Mitgliedstaaten können beschließen, für Verstöße gegen die Vorschriften dieser Verordnung, \
  die nach ihrem nationalen Recht strafrechtlichen Sanktionen unterliegen, keine Vorschriften für \
  verwaltungsrechtliche Sanktionen oder Maßnahmen festzulegen. In diesem Fall teilen sie der \
  Kommission die einschlägigen strafrechtlichen Vorschriften mit."

def art28_3_de_tippfehler : Zitat := zitat "02023R1113-20230609" "Art. 28 Abs. 3"
  "Die Mitgliedstaaten teilen der Kommission und dem in Artikel 9a Buchstabe 7 der Verordnung (EU) \
  Nr. 1093/2010 genannten ständigen internen Ausschuss für die Bekämpfung von Geldwäsche und \
  Terrorismusfinanzierung die Vorschriften gemäß Absatz 1 mit."

def art28_5_6 : Zitat := zitat "02023R1113-20230609" "Art. 28 Abs. 5–6"
  "(5) Die Mitgliedstaaten stellen sicher, dass juristische Personen für Verstöße im Sinne des \
  Artikels 29 verantwortlich gemacht werden können, die zu ihren Gunsten von einer Person begangen \
  wurden, die allein oder als Teil eines Organs der juristischen Person gehandelt hat und die \
  aufgrund einer der folgenden Befugnisse eine Führungsposition innerhalb der juristischen Person \
  innehat: a) Befugnis zur Vertretung der juristischen Person; b) Befugnis, Entscheidungen im \
  Auftrag der juristischen Person zu treffen; c) Kontrollbefugnis innerhalb der juristischen \
  Person. (6) Die Mitgliedstaaten stellen ferner sicher, dass juristische Personen verantwortlich \
  gemacht werden können, wenn mangelnde Überwachung oder Kontrolle durch eine Person im Sinne des \
  Absatzes 5 dieses Artikels das Begehen eines der in Artikel 29 genannten Verstöße zugunsten der \
  juristischen Person durch eine ihr unterstellte Person ermöglicht hat."

def art29 : Zitat := zitat "02023R1113-20230609" "Art. 29"
  "Die Mitgliedstaaten gewährleisten, dass ihre verwaltungsrechtlichen Sanktionen und Maßnahmen \
  zumindest die verwaltungsrechtlichen Sanktionen und Maßnahmen nach Artikel 59 Absätze 2 und 3 \
  der Richtlinie (EU) 2015/849 umfassen, wenn folgende Verstöße gegen diese Verordnung vorliegen: \
  a) wiederholte oder systematische Nichtübermittlung vorgeschriebener Angaben zum Zahler oder zum \
  Zahlungsempfänger - bei einem Geldtransfer - durch einen Zahlungsdienstleister unter Verstoß \
  gegen die Artikel 4, 5 oder 6 bzw. wiederholte oder systematische Nichtübermittlung \
  vorgeschriebener Angaben zum Originator oder zum Begünstigten – bei einem Kryptowertetransfer - \
  durch einen Anbieter von Krypto-Dienstleistungen unter Verstoß gegen die Artikel 14 oder 15; b) \
  wiederholtes, systematisches oder schweres Versäumnis eines Zahlungsdienstleisters oder eines \
  Anbieters von Krypto-Dienstleistungen, die Aufbewahrung von Aufzeichnungen gemäß Artikel 26 \
  sicherzustellen; c) Versäumnis eines Zahlungsdienstleisters, wirksame risikobasierte Verfahren \
  einzuführen, unter Verstoß gegen Artikel 8 oder 12 bzw. eines Anbieters von \
  Krypto-Dienstleistungen, wirksame risikobasierte Verfahren einzuführen, unter Verstoß gegen \
  Artikel 17; d) schwerwiegender Verstoß eines zwischengeschalteten Zahlungsdienstleisters gegen \
  Artikel 11 oder 12 bzw. eines zwischengeschalteten Anbieters von Krypto-Dienstleistungen gegen \
  Artikel 19, 20 oder 21."

def art30 : Zitat := zitat "02023R1113-20230609" "Art. 30"
  "Im Einklang mit Artikel 60 Absätze 1, 2 und 3 der Richtlinie (EU) 2015/849 machen die \
  zuständigen Behörden verwaltungsrechtliche Sanktionen und Maßnahmen, die in den in den Artikeln \
  28 und 29 dieser Verordnung genannten Fällen verhängt werden, unverzüglich unter Nennung der Art \
  und des Wesens des Verstoßes und der Identität der für den Verstoß verantwortlichen Personen \
  öffentlich bekannt, falls dies nach einer Prüfung im Einzelfall erforderlich und verhältnismäßig \
  ist."

def art32_2 : Zitat := zitat "02023R1113-20230609" "Art. 32 Abs. 2"
  "Die Zahlungsdienstleister und Anbieter von Krypto-Dienstleistungen richten in Zusammenarbeit \
  mit den zuständigen Behörden angemessene interne Verfahren ein, über die ihre Mitarbeiter oder \
  Personen in einer vergleichbaren Position Verstöße intern über einen sicheren, unabhängigen, \
  spezifischen und anonymen Weg melden können und der in Bezug auf die Art und die Größe des \
  betreffenden Zahlungsdienstleisters oder Anbieters von Krypto-Dienstleistungen verhältnismäßig \
  ist."

def art35_6_uabs2 : Zitat := zitat "02023R1113-20230609" "Art. 35 Abs. 6"
  "Die Kommission erlässt auf jeden Fall innerhalb von 18 Monaten nach Eingang des Antrags eine \
  Entscheidung nach Unterabsatz 1 dieses Absatzes."

def art37_1_2 : Zitat := zitat "02023R1113-20230609" "Art. 37 Abs. 1–2"
  "(1) Innerhalb von 12 Monate nach Inkrafttreten einer Verordnung zur Verhinderung der Nutzung \
  des Finanzsystems zu Zwecken der Geldwäsche und der Terrorismusfinanzierung überprüft die \
  Kommission die vorliegende Verordnung und schlägt gegebenenfalls Änderungen vor, um eine \
  kohärente Vorgehensweise sowie eine Angleichung an die Verordnung zur Verhinderung der Nutzung \
  des Finanzsystems zu Zwecken der Geldwäsche und der Terrorismusfinanzierung sicherzustellen. (2) \
  Bis zum 1 Juli 2026 gibt die Kommission nach Konsultation der EBA einen Bericht heraus, in dem \
  die Risiken, die mit Transfers an selbst gehostete Adressen oder außerhalb der Union ansässige \
  Unternehmen oder von solchen Adressen oder Unternehmen stammenden Transfers verbunden sind, \
  sowie die Notwendigkeit spezifischer Maßnahmen zur Minderung dieser Risiken bewertet werden, und \
  schlägt gegebenenfalls Änderungen an der vorliegenden Verordnung vor."

def art38_nr1_streichung_vasp : Zitat := zitat "02023R1113-20230609" "Art. 38 Nr. 1"
  "Artikel 2 Absatz 1 Nummer 3 Buchstaben g und h werden gestrichen."

def art38_nr4_art19a : Zitat := zitat "02023R1113-20230609" "Art. 38 Nr. 4"
  "Die Mitgliedstaaten verpflichten Anbieter von Krypto-Dienstleistungen, das Risiko von \
  Geldwäsche und Terrorismusfinanzierung zu ermitteln und zu bewerten, das mit an eine selbst \
  gehostete Adresse gerichteten oder von dort stammenden Kryptowertetransfers verbunden ist."

def art40 : Zitat := zitat "02023R1113-20230609" "Art. 40"
  "Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft. Sie gilt ab dem 30 Dezember 2024. Diese Verordnung ist in allen \
  ihren Teilen verbindlich und gilt unmittelbar in jedem Mitgliedstaat."

def mica_art3_1_nr15 : Zitat := zitat "02023R1114-20240109" "Art. 3 Abs. 1 Nr. 15"
  "„Anbieter von Kryptowerte-Dienstleistungen“ jede juristische Person oder jedes andere \
  Unternehmen, deren bzw. dessen berufliche oder gewerbliche Tätigkeit darin besteht, eine oder \
  mehrere Kryptowerte-Dienstleistungen gewerblich für Kunden zu erbringen, und der bzw. dem es \
  gestattet ist, gemäß Artikel 59 Kryptowerte-Dienstleistungen zu erbringen;"

def erwg19_datenschutz : Zitat := zitat "32023R1113" "ErwG 19"
  "Die Weiterverarbeitung personenbezogener Daten für kommerzielle Zwecke sollte strengstens \
  untersagt sein. Die Bekämpfung der Geldwäsche und der Terrorismusfinanzierung wird von allen \
  Mitgliedstaaten als wichtiges öffentliches Interesse anerkannt."

def erwg54_aufbewahrung : Zitat := zitat "32023R1113" "ErwG 54"
  "Die Dauer der Aufbewahrung sollte fünf Jahre nicht überschreiten, nach deren Ablauf sämtliche \
  personenbezogenen Daten vorbehaltlich anderer Vorgaben nationalen Rechts gelöscht werden \
  sollten. Wenn dies zu Zwecken der Verhinderung, Aufdeckung oder Ermittlung von Geldwäsche oder \
  Terrorismusfinanzierung erforderlich ist, sollten die Mitgliedstaaten nach Durchführung einer \
  Prüfung der Erforderlichkeit und Verhältnismäßigkeit der Maßnahme die Aufbewahrung für einen \
  weiteren Zeitraum von nicht mehr als fünf Jahren gestatten oder vorschreiben können;"

def erwg64_kohärenz_mica : Zitat := zitat "32023R1113" "ErwG 64"
  "Zur Gewährleistung der Kohärenz mit der Verordnung (EU) 2023/1114 sollte die vorliegende \
  Verordnung ab dem Geltungsbeginn der erstgenannten Verordnung gelten. Bis zu diesem Zeitpunkt \
  sollten die Mitgliedstaaten auch die Änderungen der Richtlinie (EU) 2015/849 umsetzen."

/-! ## 1. Stichtage, Geltungsbeginn (Art. 40) & AMLD4-zu-AMLR/AMLD6-Verweiskette -/

/-- Inkrafttreten am 20. Tag nach Veröffentlichung im ABl. L 150 vom 9. 6. 2023 (Art. 40 UAbs. 1). -/
def inkrafttretenTfrIIDatum : DatumZahl := 20230629

/-- Geltungsbeginn der TFR II nach Art. 40 UAbs. 2 (zeitgleich mit MiCA-Titel V): **30. Dezember 2024**. -/
def geltungsbeginnTfrIIDatum : DatumZahl := 20241230

/-- Historischer Stichtag der Altverfahrens-Aufbewahrung in Art. 26 Abs. 3 (übernommen aus VO (EU)
    2015/847): `25. Juni 2015`; die maximale `5 + 5 = 10`-Jahres-Frist endete am `25. Juni 2025`. -/
def altverfahrenStichtagArt26Abs3Datum : DatumZahl := 20150625
def altverfahrenMaxEndeArt26Abs3Datum : DatumZahl := 20250625

/-- Stichtag der Aufhebung der RL (EU) 2015/849 (AMLD4) nach **Art. 77 UAbs. 1** RL (EU) 2024/1640
    (AMLD6) und allgemeiner Geltungsbeginn der VO (EU) 2024/1624 (AMLR, Art. 90): **10. Juli 2027**. -/
def amld4AufhebungUndAmlrGeltungDatum : DatumZahl := 20270710

/-- Gilt die Verordnung (EU) 2023/1113 am angegebenen Kalendertag (`datum ≥ 20241230`)? -/
def tfrIIZeitlichAnwendbar (datum : DatumZahl) : Bool :=
  datum ≥ geltungsbeginnTfrIIDatum

/-- Kategorie einer in der TFR II in Bezug genommenen Bestimmung der RL (EU) 2015/849 (AMLD4)
    im Hinblick auf die Entsprechungstabellen von AMLR (Anhang VI) und AMLD6 (Anhang). -/
inductive Amld4NormKategorie where
  /-- Stammnorm der AMLD4 mit ausdrücklicher Zeile in den Entsprechungstabellen (z. B. Art. 13,
      Art. 14 Abs. 5, Art. 40, Art. 45 Abs. 9, Art. 59, Art. 60). -/
  | mitEntsprechungstabellenZeile
  /-- Erst durch Art. 38 TFR II in die AMLD4 eingefügte Bestimmung **ohne** Zeile in den
      Entsprechungstabellen von Anhang VI AMLR und Anhang AMLD6: **Art. 18 Abs. 5–6, Art. 19a
      und Art. 19b AMLD4** (Tabellen springen von Art. 19 → Art. 36 direkt zu Art. 20;
      inhaltlicher Nachfolger von Art. 19a ist Art. 40 AMLR). -/
  | eingefuegtDurchArt38TfrIIOhneTabellenzeile
deriving DecidableEq, Repr

/-- Rechtsstatus der in der TFR II enthaltenen Verweise auf die RL (EU) 2015/849 (AMLD4) im Licht
    von Art. 77 UAbs. 1–2 RL (EU) 2024/1640 (AMLD6) und Art. 89–90 VO (EU) 2024/1624 (AMLR). -/
inductive Amld4VerweisStatus where
  /-- Bis 9. Juli 2027: RL (EU) 2015/849 (einschl. der Änderungen aus Art. 38 TFR II) steht noch
      unmittelbar in Kraft. -/
  | amld4NochInKraft
  /-- Ab 10. Juli 2027: RL (EU) 2015/849 ist nach Art. 77 UAbs. 1 AMLD6 aufgehoben; Bezugnahmen
      gelten kraft Art. 77 UAbs. 2 AMLD6 & Art. 89 AMLR über die Entsprechungstabellen als
      Verweise auf AMLD6 und AMLR. -/
  | umgeleitetUeberEntsprechungstabelle
  /-- Ab 10. Juli 2027: RL (EU) 2015/849 ist aufgehoben, aber die in Bezug genommene Norm
      (Art. 18 Abs. 5–6, 19a, 19b AMLD4) hat **keine Zeile** in den Entsprechungstabellen von
      AMLR (Anhang VI) und AMLD6 (Anhang) — gesetzliche Umleitungs-Lücke! -/
  | umleitungOhneTabellenzeileLuecke
deriving DecidableEq, Repr

/-- Bestimmt den Verweisstatus der AMLD4-Verweise in der TFR II am Stichtag `datum`. -/
def bestimmeAmld4VerweisStatus (datum : DatumZahl) (norm : Amld4NormKategorie) :
    Amld4VerweisStatus :=
  if datum < amld4AufhebungUndAmlrGeltungDatum then .amld4NochInKraft
  else
    match norm with
    | .mitEntsprechungstabellenZeile => .umgeleitetUeberEntsprechungstabelle
    | .eingefuegtDurchArt38TfrIIOhneTabellenzeile => .umleitungOhneTabellenzeileLuecke

/-! ## 2. Datenschutz (Art. 25), Auskunft (Art. 24) & `5 + 5 = 10` Jahre Aufbewahrung (Art. 26) -/

/-- Regelaufbewahrungsfrist nach Art. 26 Abs. 1 Satz 2: **5 Jahre**. -/
def aufbewahrungRegelfristJahreArt26Abs1 : Nat := 5

/-- Höchstdauer der optionalen nationalen Verlängerung nach Art. 26 Abs. 2 Satz 3: **5 weitere Jahre**. -/
def aufbewahrungVerlaengerungMaxJahreArt26Abs2 : Nat := 5

/-- Unionsrechtliche Gesamtobergrenze der Aufbewahrung nach Art. 26 Abs. 1–2: **10 Jahre**. -/
def aufbewahrungHoechstfristJahreArt26 : Nat :=
  aufbewahrungRegelfristJahreArt26Abs1 + aufbewahrungVerlaengerungMaxJahreArt26Abs2

/-- Zweck einer Verarbeitung von nach TFR II erhobenen personenbezogenen Daten (Art. 25 Abs. 2). -/
inductive VerarbeitungsZweckTfrII where
  /-- Ausschließlich Verhinderung von Geldwäsche und Terrorismusfinanzierung (zulässig). -/
  | amlCftVerhinderung
  /-- Kommerzielle Zwecke (z. B. Werbung, Profiling, Datenverkauf — Art. 25 Abs. 2 Satz 2: verboten!). -/
  | kommerziellerZweck
  /-- Sonstiger mit AML/CFT unvereinbarer Zweck (Art. 25 Abs. 2 Satz 1: verboten!). -/
  | unvereinbarerSonstigerZweck
  /-- Vereinbarkeit mit AML/CFT tatsächlich/rechtlich ungeklärt (ehrlich `.offen`). -/
  | vereinbarkeitUngeklaert
deriving DecidableEq, Repr

/-- **Art. 25 Abs. 2:** Ist die Verarbeitung personenbezogener Daten auf Grundlage der TFR II
    zweckgebunden zulässig (ausschließlich AML/CFT, absolutes Verbot kommerzieller und sonstiger
    unvereinbarer Zwecke)?
    Die eigenständige Transparenzpflicht gegenüber Neukunden nach Art. 25 Abs. 3 (Art. 13 DSGVO)
    wird getrennt über `informationspflichtErfuelltArt25Abs3` geprüft; ein Informationsmangel macht
    die gesetzliche AML/CFT-Verarbeitung nach Abs. 2 nicht selbst unzulässig. -/
def verarbeitungZulaessigArt25Abs2 (zweck : VerarbeitungsZweckTfrII) : Ergebnis :=
  match zweck with
  | .amlCftVerhinderung => .ja
  | .kommerziellerZweck | .unvereinbarerSonstigerZweck => .nein
  | .vereinbarkeitUngeklaert => .offen

/-- **Art. 25 Abs. 3:** Eigenständige Vorabinformationspflicht nach Art. 13 DSGVO gegenüber
    **neuen Kunden** vor Begründung einer Geschäftsbeziehung oder Ausführung gelegentlicher
    Transaktionen. -/
def informationspflichtErfuelltArt25Abs3 (istNeukunde : Bool)
    (art13DsgvoVorabInformiert : Bool) : Bool :=
  !istNeukunde || art13DsgvoVorabInformiert

/-- Art. 24: Ist die Beantwortung einer behördlichen Informationsanfrage zulässig und pflichtgemäß?
    Nur Anfragen der für AML/CFT zuständigen Behörden des *Sitzmitgliedstaats* sind zu beantworten;
    die Rechtzeitigkeit („unverzüglich“) bleibt als unbestimmter Rechtsbegriff ehrlich `Ergebnis`. -/
def auskunftspflichtKonformArt24 (anfrageVonInlaendischerAmlBehoerde : Bool)
    (vollstaendigBeantwortet : Bool) (unverzueglichBeantwortet : Ergebnis) : Ergebnis :=
  if !anfrageVonInlaendischerAmlBehoerde then .nein
  else if !vollstaendigBeantwortet then .nein
  else unverzueglichBeantwortet

/-- Sachverhalt zur Aufbewahrung und Löschung nach Art. 26 Abs. 1–2. -/
structure AufbewahrungsFallArt26 where
  /-- Anzahl der seit dem Transfer **vollständig verstrichenen vollen Jahre**
      (`0` = 1. Aufbewahrungsjahr, `4` = 5. Aufbewahrungsjahr noch innerhalb der 5-Jahres-Frist;
      `5` = 5 volle Jahre abgelaufen; `9` = 10. Jahr; `10` = 10 volle Jahre abgelaufen). -/
  vollendeteJahre : Nat
  /-- Optionale mitgliedstaatliche AML/CFT-Verlängerungsdauer in Jahren (0 = keine nationale
      Verlängerung; nach Art. 26 Abs. 2 Satz 3 unionsrechtlich gedeckelt auf höchstens `5` Jahre). -/
  nationaleVerlaengerungJahre : Nat
  /-- Wurde die eingehende Prüfung der Erforderlichkeit und Verhältnismäßigkeit durch den
      Mitgliedstaat durchgeführt und für AML/CFT für erforderlich befunden (`none` → `.offen`)? -/
  erforderlichkeitUndVerhaeltnismaessigkeitGeprueft : Option Bool
deriving DecidableEq, Repr

/-- **Art. 26 Abs. 1–2 (TFR-II-Aufbewahrungsgrundlage):** Besteht nach `vollendeteJahre` noch eine
    **auf TFR II gestützte** Aufbewahrungspflicht bzw. AML/CFT-Verlängerungsbefugnis (`.ja`), ist
    die auf TFR II gestützte Aufbewahrung abgelaufen (`.nein`), oder hängt die nationale
    Verlängerung an einer ungeklärten Erforderlichkeitsprüfung (`.offen`)?
    * `vollendeteJahre < 5`: innerhalb der zwingenden 5-Jahres-Pflichtfrist (Art. 26 Abs. 1 Satz 2) → `.ja`.
    * `vollendeteJahre ≥ 10`: die `5 + 5 = 10`-Jahres-Höchstfrist der TFR II ist abgelaufen → `.nein`!
    * `5 ≤ vollendeteJahre < 10`: nur gedeckt, wenn nationale AML/CFT-Verlängerung diesen Zeitraum
      abdeckt (`vollendeteJahre < 5 + min nationaleVerlaengerungJahre 5`) UND Erforderlichkeit sowie
      Verhältnismäßigkeit geprüft wurden! -/
def aufbewahrungAufTfrIIGestuetztArt26 (f : AufbewahrungsFallArt26) : Ergebnis :=
  if f.vollendeteJahre < aufbewahrungRegelfristJahreArt26Abs1 then
    .ja
  else if f.vollendeteJahre ≥ aufbewahrungHoechstfristJahreArt26 then
    .nein
  else if f.vollendeteJahre ≥ aufbewahrungRegelfristJahreArt26Abs1 +
      min f.nationaleVerlaengerungJahre aufbewahrungVerlaengerungMaxJahreArt26Abs2 then
    .nein
  else
    vonOption f.erforderlichkeitUndVerhaeltnismaessigkeitGeprueft

/-- Löschungspflicht nach **Art. 26 Abs. 2 Satz 1** unter ausdrücklicher Beachtung des Vorbehalts
    „es sei denn, das nationale Recht enthält andere Bestimmungen“ (z. B. Steuer- oder Handelsrecht,
    `anderweitigeNationaleRechtsgrundlage : Option Bool`):
    * Solange TFR II die Aufbewahrung trägt (`.ja`) → keine Löschungspflicht (`.nein`).
    * Besteht eine anderweitige nationale Rechtsgrundlage (`some true`) → keine Löschungspflicht
      aus Art. 26 Abs. 2 Satz 1 (`.nein`).
    * Ist die TFR-II-Grundlage abgelaufen (`.nein`) und besteht gesichert keine andere
      Rechtsgrundlage (`some false`) → Löschungspflicht (`.ja`); bei ungeklärter anderer
      Rechtsgrundlage (`none`) ehrlich `.offen`! -/
def loeschungspflichtArt26Abs2 (f : AufbewahrungsFallArt26)
    (anderweitigeNationaleRechtsgrundlage : Option Bool) : Ergebnis :=
  match aufbewahrungAufTfrIIGestuetztArt26 f with
  | .ja => .nein
  | .nein =>
      match anderweitigeNationaleRechtsgrundlage with
      | some false => .ja
      | some true => .nein
      | none => .offen
  | .offen =>
      match anderweitigeNationaleRechtsgrundlage with
      | some true => .nein
      | _ => .offen

/-! ## 3. Sanktionen, Verantwortlichkeit juristischer Personen & Überwachung (Art. 28–33, 35) -/

/-- Verstöße im Katalog des **Art. 29** (Mindestsanktionen nach Art. 59 Abs. 2–3 RL (EU) 2015/849)
    einschließlich der strukturellen Lücke bei Art. 29 Buchst. c für zwischengeschaltete CASP. -/
inductive VerstossKategorieArt29 where
  /-- Buchst. a Alt. 1: Wiederholte/systematische Nichtübermittlung von ZDL-Angaben (Art. 4, 5 oder 6). -/
  | zdlNichtuebermittlungArt4_6 (wiederholtOderSystematisch : Bool)
  /-- Buchst. a Alt. 2: Wiederholte/systematische Nichtübermittlung von CASP-Angaben (Art. 14 oder 15). -/
  | caspNichtuebermittlungArt14_15 (wiederholtOderSystematisch : Bool)
  /-- Buchst. b: Wiederholtes, systematisches oder schweres Aufbewahrungsversäumnis (Art. 26). -/
  | aufbewahrungsversaeumnisArt26 (wiederholtSystematischOderSchwer : Bool)
  /-- Buchst. c Alt. 1: Fehlende wirksame risikobasierte Verfahren beim Empfänger-ZDL (Art. 8)
      oder **zwischengeschalteten ZDL (Art. 12)** — ohne Schweregrad-Vorbehalt! -/
  | zdlFehlendeRisikoverfahrenArt8Oder12
  /-- Buchst. c Alt. 2: Fehlende wirksame risikobasierte Verfahren beim Begünstigten-CASP (Art. 17)
      — ohne Schweregrad-Vorbehalt! -/
  | beguenstigterCaspFehlendeRisikoverfahrenArt17
  /-- **Systemlücke Art. 29 Buchst. c vs. d:** Fehlende risikobasierte Verfahren beim
      *zwischengeschalteten CASP (Art. 21)* fehlen in Buchst. c und lösen Art. 29 nur bei
      *schwerwiegendem* Verstoß über Buchst. d aus! -/
  | zwischengeschalteterCaspFehlendeRisikoverfahrenArt21 (schwerwiegend : Bool)
  /-- Buchst. d Alt. 1: Schwerwiegender Verstoß eines zwischengeschalteten ZDL (Art. 11 oder 12). -/
  | zwischengeschalteterZdlVerstossArt11_12 (schwerwiegend : Bool)
  /-- Buchst. d Alt. 2: Schwerwiegender Verstoß eines zwischengeschalteten CASP (Art. 19, 20 oder 21). -/
  | zwischengeschalteterCaspVerstossArt19_21 (schwerwiegend : Bool)
deriving DecidableEq, Repr

/-- Löst der Verstoß die unionsrechtliche Pflicht zu den Mindestsanktionen und -maßnahmen nach
    Art. 29 i. V. m. Art. 59 Abs. 2–3 RL (EU) 2015/849 aus? -/
def loestMindestsanktionArt29Aus : VerstossKategorieArt29 → Bool
  | .zdlNichtuebermittlungArt4_6 w => w
  | .caspNichtuebermittlungArt14_15 w => w
  | .aufbewahrungsversaeumnisArt26 w => w
  | .zdlFehlendeRisikoverfahrenArt8Oder12 => true
  | .beguenstigterCaspFehlendeRisikoverfahrenArt17 => true
  | .zwischengeschalteterCaspFehlendeRisikoverfahrenArt21 schwer => schwer
  | .zwischengeschalteterZdlVerstossArt11_12 schwer => schwer
  | .zwischengeschalteterCaspVerstossArt19_21 schwer => schwer

/-- Art. 28 Abs. 5–6: Kann eine juristische Person für einen Art.-29-Verstoß verantwortlich gemacht
    werden (Führungsperson mit Vertretungs-, Entscheidungs- oder Kontrollbefugnis nach Abs. 5 ODER
    mangelnde Überwachung/Kontrolle, die Verstoß durch unterstellte Person zugunsten der juristischen
    Person ermöglichte, nach Abs. 6)? -/
def verantwortlichkeitJuristischePersonArt28 (verstossNachArt29 : Bool)
    (zuGunstenDerJuristischenPerson : Bool) (durchFuehrungspersonAbs5 : Bool)
    (mangelndeUeberwachungErmoeglichteUnterstelltenAbs6 : Bool) : Bool :=
  verstossNachArt29 &&
  zuGunstenDerJuristischenPerson &&
  (durchFuehrungspersonAbs5 || mangelndeUeberwachungErmoeglichteUnterstelltenAbs6)

/-- Art. 30: Öffentliche Bekanntmachung („Naming and Shaming“) verhängter Sanktionen — nur wenn
    nach Einzelfallprüfung erforderlich und verhältnismäßig (unbestimmte Wertung → im Zweifel `.offen`). -/
def bekanntmachungSanktionZulaessigArt30 (sanktionNachArt28Oder29 : Bool)
    (erforderlichUndVerhaeltnismaessigEinzelfall : Ergebnis) : Ergebnis :=
  if !sanktionNachArt28Oder29 then .nein
  else erforderlichUndVerhaeltnismaessigEinzelfall

/-- Art. 32 Abs. 2: Erfüllt der interne Meldekanal (Whistleblowing) die vier kumulativen
    Qualitätsmerkmale (sicher, unabhängig, spezifisch, anonym) sowie Verhältnismäßigkeit? -/
def internerMeldekanalKonformArt32Abs2 (sicher unabhaengig spezifisch anonym : Bool)
    (verhaeltnismaessigZuArtUndGroesse : Ergebnis) : Ergebnis :=
  if !(sicher && unabhaengig && spezifisch && anonym) then .nein
  else verhaeltnismaessigZuArtUndGroesse

/-- Art. 35 Abs. 6 UAbs. 2: Höchstfrist für die Durchführungsentscheidung der Kommission über eine
    Ausnahmevereinbarung mit einem Nicht-Unionsgebiet im Währungsverbund: **18 Monate**. -/
def kommissionsEntscheidungsFristMonateArt35Abs6 : Nat := 18

def entscheidungFristgerechtArt35Abs6 (verstricheneMonate : Nat) : Bool :=
  verstricheneMonate ≤ kommissionsEntscheidungsFristMonateArt35Abs6

/-! ## 4. LIVE Cross-Act-Brücke 1: TFR II vs. `EuLawLean.MiCA` -/

/-- Auslegungslesart zur Adressatenstellung von Alt-CASP unter **Art. 3 Nr. 15 TFR II** i. V. m.
    **Art. 3 Abs. 1 Nr. 15** und **Art. 143 Abs. 3 MiCA** (während des Übergangsfensters
    `30. 12. 2024` bis längstens `1. 7. 2026`, mittlerweile zeitlich erledigt):
    - `wortlautNurArt59MiCA`: Strenger Wortlaut von Art. 3 Nr. 15 TFR II → Art. 3 Abs. 1 Nr. 15
      MiCA („dem es gestattet ist, gemäß Artikel 59 Kryptowerte-Dienstleistungen zu erbringen“).
      Alt-CASP unter Art. 143 Abs. 3 MiCA erfüllen dies nicht; zugleich streicht Art. 38 Nr. 1
      TFR II die alten VASP-Tatbestände (Art. 2 Abs. 1 Nr. 3 Buchst. g–h AMLD4).
    - `teleologischMitArt143Abs3`: Teleologisch-systematische Einbeziehung der unter Art. 143
      Abs. 3 MiCA vorläufig fortarbeitenden Alt-CASP zur Vermeidung eines AML- und Travel-Rule-Vakuums. -/
inductive LesartAltCaspDefinition where
  | wortlautNurArt59MiCA
  | teleologischMitArt143Abs3
deriving DecidableEq, Repr

/-- Prüft ehrlich dreiwertig, ob ein in der Union tätiger Krypto-Dienstleister die
    CASP-Eigenschaft nach **Art. 3 Nr. 15 TFR II** i. V. m. **Art. 3 Abs. 1 Nr. 15 MiCA** erfüllt:
    * Mit erteilter MiCA-Art.-59/63-Zulassung → stets `.ja`.
    * Ohne Art.-59-Zulassung, aber im zulässigen Art.-143-Abs.-3-Grandfathering (`.ja`):
      - ohne festgelegte Auslegungslesart (`none`) → ehrlich `.offen`!
      - unter `.wortlautNurArt59MiCA` → `.nein`!
      - unter `.teleologischMitArt143Abs3` → `.ja`!
    * Bei offenem Grandfathering (`.offen`) → `.offen` (außer Wortlautlesart → `.nein`).
    * Weder Art.-59-Zulassung noch Grandfathering → `.nein`. -/
def istAltCaspAdressatArt3Nr15 (hatArt59Zulassung : Bool) (micaGrandfathering : Ergebnis)
    (lesart : Option LesartAltCaspDefinition) : Ergebnis :=
  if hatArt59Zulassung then .ja
  else
    match micaGrandfathering with
    | .nein => .nein
    | .ja =>
        match lesart with
        | none => .offen
        | some .wortlautNurArt59MiCA => .nein
        | some .teleologischMitArt143Abs3 => .ja
    | .offen =>
        match lesart with
        | some .wortlautNurArt59MiCA => .nein
        | _ => .offen

/-- Vergleichendes Ergebnis der Live-Brücke zwischen TFR II (Art. 3 Nr. 15, Art. 14, Art. 40) und
    MiCA (Art. 3 Abs. 1 Nr. 15, Art. 143 Abs. 3, Art. 149 Abs. 2) für einen vor dem `30. 12. 2024`
    tätigen Alt-CASP ohne bisherige Art.-59/63-Zulassung. -/
structure VergleichTfrIIVsMiCaAltCasp where
  micaTitelVAktiveGeltung : Bool
  micaAltCaspGrandfathering : Ergebnis
  tfrIIAktiv : Bool
  altCaspIstTfrIIAdressat : Ergebnis
  tfrIIKryptoTravelRuleGilt : Ergebnis
deriving DecidableEq, Repr

/-- Wertet MiCA (`EuLawLean.MiCA.micaTitelZeitlichAnwendbar`, `EuLawLean.MiCA.caspGrandfatheringZulaessig`)
    und TFR II (`tfrIIZeitlichAnwendbar`, `istAltCaspAdressatArt3Nr15`) live parallel aus, **ohne**
    die CASP-Eigenschaft ungeprüft als `true` vorauszusetzen! -/
def pruefeTfrIIUndMiCaAltCasp (datum : DatumZahl)
    (nationaleMiCaFrist : EuLawLean.MiCA.NationaleUebergangsfristArt143Abs3)
    (lesart : Option LesartAltCaspDefinition)
    (konstellation : KryptoTransferKonstellation) (assetKategorie : KryptoAssetKategorieTfr)
    (kartenEGeldAusnahmeFuerEmt : Option KartenEGeldMobilZahlungArt2Abs3)
    (betragEuro : Nat) : VergleichTfrIIVsMiCaAltCasp :=
  let micaSachverhalt : EuLawLean.MiCA.CaspGrandfatheringSachverhalt :=
    { erbrachtNachGeltendemRechtVor20241230 := true
    , pruefDatum := datum
    , entscheidungArt63BereitsErfolgt := false
    , nationaleRegelung := nationaleMiCaFrist }
  let micaGf := EuLawLean.MiCA.caspGrandfatheringZulaessig micaSachverhalt
  let tfrAktiv := tfrIIZeitlichAnwendbar datum
  let adressat := istAltCaspAdressatArt3Nr15 false micaGf lesart
  let sachlichErfasst : Bool :=
    kryptoTravelRuleGiltFuerBetrag
      { mindestensEinCaspMitSitzInUnion := true
      , konstellation := konstellation
      , assetKategorie := assetKategorie
      , kartenEGeldAusnahmeFuerEmt := kartenEGeldAusnahmeFuerEmt }
      betragEuro
  { micaTitelVAktiveGeltung := EuLawLean.MiCA.micaTitelZeitlichAnwendbar .titelV datum
  , micaAltCaspGrandfathering := micaGf
  , tfrIIAktiv := tfrAktiv
  , altCaspIstTfrIIAdressat := adressat
  , tfrIIKryptoTravelRuleGilt :=
      ergebnisUnd (vonBool (tfrAktiv && sachlichErfasst)) adressat }

/-- **Live-Cross-Act-Theorem 1a (Geltungsbeginn-Synchronität `30. 12. 2024`):**
    Art. 40 UAbs. 2 TFR II und Art. 149 Abs. 2 MiCA (Titel V) gelten ab exakt demselben Stichtag
    `20241230`, mit identischer beidseitiger Kante `20241229` vs. `20241230`. -/
theorem tfrII_vs_mica_geltungsbeginn_gleich_20241230 :
    geltungsbeginnTfrIIDatum = EuLawLean.MiCA.geltungsbeginnAllgemeinDatum ∧
    tfrIIZeitlichAnwendbar 20241229 = false ∧
    EuLawLean.MiCA.micaTitelZeitlichAnwendbar .titelV 20241229 = false ∧
    tfrIIZeitlichAnwendbar 20241230 = true ∧
    EuLawLean.MiCA.micaTitelZeitlichAnwendbar .titelV 20241230 = true := by
  decide

/-- **Live-Cross-Act-Theorem 1b (Auslegungsdivergenz zu Alt-CASP `20241230`–`20260701`,
    zeitlich erledigt ab `20260702`):**
    Für JEDES Datum `d` im 18-monatigen Übergangsfenster `20241230 ≤ d ≤ 20260701` und JEDEN
    Transferbetrag `b : Nat` gilt für einen Alt-CASP ohne MiCA-Art.-59/63-Zulassung:
    1. Ohne festgelegte Auslegungslesart (`none`) bleibt die Anwendbarkeit der TFR II ehrlich
       **`.offen`** (da Art. 3 Nr. 15 TFR II auf Art. 3 Abs. 1 Nr. 15 MiCA „gemäß Artikel 59“
       verweist, während Art. 38 Nr. 1 TFR II die alten AMLD4-VASP-Tatbestände streicht).
    2. Unter der strengen Wortlautlesart (`.wortlautNurArt59MiCA`) fällt der Alt-CASP **nicht**
       unter die TFR II (`.nein`).
    3. Unter der teleologischen Lesart (`.teleologischMitArt143Abs3`) greift die Travel Rule ab
       `0 EUR` (`.ja`).
    4. Nach Ablauf des `1. Juli 2026` (`d > 20260701`) endet das Art.-143-Abs.-3-Grandfathering
       unabhängig von der Lesart (`.nein`) — die Übergangsfrage ist zeitlich erledigt. -/
theorem tfrII_vs_mica_art143_altcasp_auslegungsdivergenz (d b : Nat)
    (hdLo : 20241230 ≤ d) (hdHi : d ≤ 20260701) :
    (pruefeTfrIIUndMiCaAltCasp d .vollBis1Juli2026 none .caspZuCasp .regulaererKryptowert none b).tfrIIKryptoTravelRuleGilt = .offen ∧
    (pruefeTfrIIUndMiCaAltCasp d .vollBis1Juli2026 (some .wortlautNurArt59MiCA) .caspZuCasp .regulaererKryptowert none b).tfrIIKryptoTravelRuleGilt = .nein ∧
    (pruefeTfrIIUndMiCaAltCasp d .vollBis1Juli2026 (some .teleologischMitArt143Abs3) .caspZuCasp .regulaererKryptowert none b).tfrIIKryptoTravelRuleGilt = .ja ∧
    (pruefeTfrIIUndMiCaAltCasp 20260702 .vollBis1Juli2026 none .caspZuCasp .regulaererKryptowert none b).micaAltCaspGrandfathering = .nein := by
  have hNotLt : ¬ (d < 20241230) := by omega
  have hNotGt : ¬ (20260701 < d) := by omega
  have hGeTfr : d ≥ geltungsbeginnTfrIIDatum := hdLo
  simp [pruefeTfrIIUndMiCaAltCasp, EuLawLean.MiCA.caspGrandfatheringZulaessig,
    EuLawLean.MiCA.geltungsbeginnAllgemeinDatum, EuLawLean.MiCA.caspGrandfatheringMaxDatum,
    tfrIIZeitlichAnwendbar, istAltCaspAdressatArt3Nr15, kryptoTravelRuleGiltFuerBetrag,
    kryptowertetransferImGeltungsbereichArt2, ergebnisUnd, vonBool,
    hNotLt, hNotGt, hGeTfr]

/-- **Live-Cross-Act-Theorem 1c (MiCA Art. 60 Abs. 3 Wertpapierfirmen-Lücke bei Transfers):**
    Nach `EuLawLean.MiCA.notifizierungArt60Abgedeckt` können MiFID-II-Wertpapierfirmen
    Transferdienstleistungen für Kryptowerte (Art. 3 Abs. 1 Nr. 16 Buchst. j MiCA — Kerngegenstand
    der TFR II nach Art. 3 Nr. 15, 17) **niemals** über das Notifizierungsprivileg abdecken,
    während Kreditinstitute alle 10 Dienste notifizieren dürfen. -/
theorem tfrII_transferdienst_mica_art60_wertpapierfirma_vs_kreditinstitut
    (erlaubnis : EuLawLean.MiCA.KryptoDienstleistung → Bool) (tage : Nat) (ht : 40 ≤ tage) :
    EuLawLean.MiCA.notifizierungArt60Abgedeckt .wertpapierfirma erlaubnis tage
      .transferdienstleistung = false ∧
    EuLawLean.MiCA.notifizierungArt60Abgedeckt .kreditinstitut erlaubnis tage
      .transferdienstleistung = true := by
  have hGe : tage ≥ EuLawLean.MiCA.notifizierungsFristArt60Arbeitstage := ht
  simp [EuLawLean.MiCA.notifizierungArt60Abgedeckt, hGe]

/-! ## 5. LIVE Cross-Act-Brücke 2: TFR II vs. `EuLawLean.SEPA` (Instant Payments Art. 5a & 5d) -/

/-- Vergleichendes Ergebnis der Live-Brücke zwischen TFR II (Art. 5, Art. 23) und SEPA-VO
    (Art. 5a 10-Sekunden-Frist, Art. 5d Sanktionsscreening-Verbot). -/
structure VergleichTfrIIVsSepaEchtzeit where
  tfrIIVersandDatensatzInnerUnion : ErforderlicherDatensatzVersendung
  sepaTransaktionsScreeningVerbotenArt215Gezielt : Bool
  sepaTransaktionsScreeningVerbotenAmlCft : Bool
  sepaTransaktionsScreeningVerbotenNichtArt215 : Bool
  sepaAusfuehrung10sFrist : Nat
  tfrIINachlieferungArbeitstage : Nat
deriving DecidableEq, Repr

/-- Wertet TFR II (`erforderlicherVersandDatensatzZahlerZdl`, `nachlieferungsFristArbeitstageArt5Abs2`)
    und SEPA-VO (`EuLawLean.SEPA.transaktionsScreeningVerbotenArt5dAbs2`,
    `EuLawLean.SEPA.ausfuehrungsfristSekundenArt5a`) live parallel aus. -/
def pruefeTfrIIUndSepaEchtzeit (datum : DatumZahl) (pruef : GeldtransferPruefungsFall) :
    VergleichTfrIIVsSepaEchtzeit where
  tfrIIVersandDatensatzInnerUnion :=
    erforderlicherVersandDatensatzZahlerZdl .alleInUnion false pruef
  sepaTransaktionsScreeningVerbotenArt215Gezielt :=
    EuLawLean.SEPA.transaktionsScreeningVerbotenArt5dAbs2 .verbotGemaessBerichtigung2025 datum
      .gezielteFinanzielleArt215AEUV
  sepaTransaktionsScreeningVerbotenAmlCft :=
    EuLawLean.SEPA.transaktionsScreeningVerbotenArt5dAbs2 .verbotGemaessBerichtigung2025 datum
      .amlCftUnionsrecht
  sepaTransaktionsScreeningVerbotenNichtArt215 :=
    EuLawLean.SEPA.transaktionsScreeningVerbotenArt5dAbs2 .verbotGemaessBerichtigung2025 datum
      .nichtArt215AEUV
  sepaAusfuehrung10sFrist := EuLawLean.SEPA.ausfuehrungsfristSekundenArt5a
  tfrIINachlieferungArbeitstage := nachlieferungsFristArbeitstageArt5Abs2

/-- **Live-Cross-Act-Theorem 2a (Abgrenzung und Vereinbarkeit Art. 23 TFR II mit Art. 5d SEPA-VO ab `9. 1. 2025`):**
    Für JEDES Datum `d ≥ 20250109` gilt für innerunionale Euro-Echtzeitüberweisungen:
    1. TFR II begnügt sich beim Versand mit dem vereinfachten Datensatz nach Art. 5 Abs. 1.
    2. Für *gezielte finanzielle restriktive Maßnahmen nach Art. 215 AEUV* untersagt Art. 5d
       Abs. 2 UAbs. 1 SEPA-VO (in der berichtigten Fassung `32024R0886R(03)`) die transaktionsbasierte
       Überprüfung während der Ausführung (`true`) und verlagert sie auf das mindestens tägliche
       Bestandskunden-Screening (Art. 5d Abs. 1 SEPA-VO) — was mit Art. 23 TFR II (interne
       Strategien, Verfahren und Kontrollen ohne Pflicht zum transaktionsweisen Einzelscreening)
       vollständig vereinbar ist.
    3. Demgegenüber bleiben AML/CFT-Prüfungen der TFR II (`amlCftUnionsrecht`) und nationale bzw.
       sonstige Sanktionsprüfungen (`nichtArt215AEUV`) nach Art. 5d Abs. 2 UAbs. 2 SEPA-VO
       ausdrücklich **unberührt** (`false`). -/
theorem tfrII_vs_sepa_art5d_sanktionsscreening_abgrenzung (d : DatumZahl) (hd : 20250109 ≤ d)
    (pruef : GeldtransferPruefungsFall) :
    pruefeTfrIIUndSepaEchtzeit d pruef =
      { tfrIIVersandDatensatzInnerUnion := .vereinfachtInnerUnionArt5Abs1
      , sepaTransaktionsScreeningVerbotenArt215Gezielt := true
      , sepaTransaktionsScreeningVerbotenAmlCft := false
      , sepaTransaktionsScreeningVerbotenNichtArt215 := false
      , sepaAusfuehrung10sFrist := 10
      , tfrIINachlieferungArbeitstage := 3 } := by
  have hNotLt : ¬ (d < EuLawLean.SEPA.stichtagArt5dEinheitlich) :=
    Nat.not_lt.mpr hd
  simp [pruefeTfrIIUndSepaEchtzeit, erforderlicherVersandDatensatzZahlerZdl,
    EuLawLean.SEPA.transaktionsScreeningVerbotenArt5dAbs2,
    EuLawLean.SEPA.ausfuehrungsfristSekundenArt5a,
    nachlieferungsFristArbeitstageArt5Abs2, hNotLt]

/-- Art. 8 Abs. 1 UAbs. 2 Buchst. b TFR II gestattet dem Empfänger-ZDL ausdrücklich, fehlende
    Angaben „bevor oder **nachdem** er die Gutschrift zugunsten des Zahlungskontos des
    Zahlungsempfängers ausführt“ anzufordern — keine Kollision mit der 10-Sekunden-Frist des
    Art. 5a SEPA-VO! -/
inductive ZeitpunktNachforderungArt8Abs1b where
  | vorGutschrift
  | nachGutschrift
deriving DecidableEq, Repr

/-- Ist die gewählte Nachforderungs-Strategie des Empfänger-ZDL bei einer SEPA-Echtzeitüberweisung
    sowohl mit Art. 8 Abs. 1 UAbs. 2 Buchst. b TFR II als auch mit der 10-Sekunden-Ausführungsfrist
    des Art. 5a Abs. 4 Buchst. c SEPA-VO vereinbar? -/
def nachforderungMitSepa10sVereinbar (z : ZeitpunktNachforderungArt8Abs1b)
    (ausfuehrungsSekunden : Nat) : Bool :=
  match z with
  | .nachGutschrift => EuLawLean.SEPA.ausfuehrungFristgerechtArt5aAbs4c ausfuehrungsSekunden
  | .vorGutschrift => EuLawLean.SEPA.ausfuehrungFristgerechtArt5aAbs4c ausfuehrungsSekunden

/-- **Live-Cross-Act-Theorem 2b (Vereinbarkeitsnachweis TFR II & SEPA-Echtzeitüberweisung — keine
    Normkollision):**
    1. Nach **Art. 8 Abs. 1 UAbs. 2 Buchst. b TFR II** darf der Empfänger-ZDL binnen `10` Sekunden
       gutschreiben (`ausfuehrungFristgerechtArt5aAbs4c 10 = true`) und fehlende Angaben
       **nachgelagert** (mit `3`-Arbeitstage-Antwortfrist des Zahler-ZDL nach Art. 5 Abs. 2)
       anfordern, ohne Art. 5a Abs. 4–5 SEPA-VO zu verletzen.
    2. Nach **Art. 7 Abs. 5 TFR II** entfällt bei bestehendem AMLD4-KYC zudem jede erneute
       Vorab-Überprüfung der Empfängerangaben (`ueberpruefungspflichtGeldtransfer ... = .nein`).
    3. Nur ein freiwilliges Zuwarten vor Gutschrift über `10` Sekunden hinaus (z. B. `11` Sekunden
       oder `1` Arbeitstag = `86 400` Sekunden) verstößt gegen Art. 5a SEPA-VO und löst die
       Rückbuchungspflicht (`.ja`) aus — die TFR II erzwingt ein solches Zuwarten jedoch nicht! -/
theorem tfrII_art8_und_art7_vereinbar_mit_sepa_art5a_echtzeit :
    let fallMitAmlFiktion : GeldtransferPruefungsFall :=
      { basisGeldtransferFall 5000 5000 with
        amlFiktion := { identitaetNachArt13UndArt40Amld4 := true, art14Abs5Amld4Anwendbar := false } }
    nachforderungMitSepa10sVereinbar .nachGutschrift 10 = true ∧
    nachlieferungFristgerechtArt5Abs2 3 = true ∧
    ueberpruefungspflichtGeldtransfer fallMitAmlFiktion = .nein ∧
    EuLawLean.SEPA.ausfuehrungFristgerechtArt5aAbs4c 10 = true ∧
    EuLawLean.SEPA.ausfuehrungFristgerechtArt5aAbs4c 11 = false ∧
    EuLawLean.SEPA.rueckbuchungspflichtArt5aAbs5 86400 (some true) = .ja := by
  decide

/-! ## 6. LIVE Cross-Act-Brücke 3: TFR II vs. `EuLawLean.PSD2` -/

/-- Bildet die PSD2-Zahlungsdienstleister-Kategorien (`EuLawLean.PSD2.ZahlungsdienstleisterKategorie`)
    auf die Legaldefinition „Zahlungsdienstleister“ in **Art. 3 Nr. 5 TFR II** ab:
    * Erfasst sind alle 6 Kategorien des Art. 1 Abs. 1 PSD2, nach Art. 32 PSD2 ausgenommene
      Zahlungsinstitute und nach Art. 9 RL 2009/110/EG ausgenommene E-Geld-Institute (sofern sie
      Geldtransferdienstleistungen erbringen).
    * **Nicht** erfasst sind reine Kontoinformationsdienstleister (Art. 33 PSD2, da sie keine
      Geldtransfers ausführen) sowie Stellen ohne ZDL-Eigenschaft (`keinZdl`). -/
def psd2ZdlKategorieErfasstInTfrII (k : EuLawLean.PSD2.ZahlungsdienstleisterKategorie)
    (erbringtGeldtransferdienste : Bool) : Bool :=
  if !erbringtGeldtransferdienste then false
  else
    match k with
    | .kreditinstitut | .egeldInstitut | .postscheckamt | .zahlungsinstitut
    | .zentralbankNichtHoheitlich | .gebietskoerperschaftNichtHoheitlich
    | .ausgenommenesZahlungsinstitutArt32 | .ausgenommenesEgeldInstitutEmd2Art9 => true
    | .kontoinformationsdienstleisterArt33 | .keinZdl => false

/-- **Live-Cross-Act-Theorem 3a (Art. 3 Nr. 5 TFR II vs. `EuLawLean.PSD2.istZahlungsdienstleister`):**
    Alle PSD2-Art.-1-Kategorien sowie ausgenommene Art.-32-Zahlungsinstitute und Art.-9-E-Geld-Institute
    fallen unter Art. 3 Nr. 5 TFR II (bei Geldtransfererbringung), während ein reiner
    Kontoinformationsdienstleister (`kontoinformationsdienstleisterArt33`) zwar PSD2-ZDL ist
    (`istZahlungsdienstleister = true`), aber von Art. 3 Nr. 5 TFR II nicht erfasst wird (`false`). -/
theorem tfrII_art3_nr5_vs_psd2_zdl_kategorien :
    psd2ZdlKategorieErfasstInTfrII .kreditinstitut true = true ∧
    psd2ZdlKategorieErfasstInTfrII .zahlungsinstitut true = true ∧
    psd2ZdlKategorieErfasstInTfrII .ausgenommenesZahlungsinstitutArt32 true = true ∧
    psd2ZdlKategorieErfasstInTfrII .ausgenommenesEgeldInstitutEmd2Art9 true = true ∧
    EuLawLean.PSD2.istZahlungsdienstleister .kontoinformationsdienstleisterArt33 = true ∧
    psd2ZdlKategorieErfasstInTfrII .kontoinformationsdienstleisterArt33 true = false ∧
    psd2ZdlKategorieErfasstInTfrII .keinZdl true = false := by
  decide

/-- **Live-Cross-Act-Theorem 3b (One-Leg-Geltungsbreite: Art. 2 Abs. 1 TFR II vs. Art. 2 Abs. 4 PSD2):**
    Bei einem One-Leg-Geldtransfer in Drittstaatswährung (EU-Zahler-ZDL an Drittlands-Empfänger-ZDL)
    reduziert `EuLawLean.PSD2.bestimmeGeltungsRegimeArt2` die PSD2 auf das eingeschränkte
    One-Leg-Regime (`.oneLegArt2Abs4`, u. a. ohne Art. 76–77 und Art. 89 PSD2), während TFR II nach
    Art. 2 Abs. 1 Satz 1 („gleich welcher Währung“) **voll anwendbar** bleibt (`.ja`) und bei
    `> 1 000 EUR` den vollständigen Art.-4-Datensatz erzwingt! -/
theorem tfrII_vs_psd2_one_leg_geltungsbreite :
    let psd2Regime :=
      EuLawLean.PSD2.bestimmeGeltungsRegimeArt2 .nurEinZdlInUnionOneLeg .drittstaatWaehrung
    let tfrFall : GeldtransferGeltungsFall :=
      { standort := .zahlerInUnionEmpfaengerDrittland
      , psd2Ausnahme := .keine
      , kartenZahlung := none
      , ausnahmeAbs4 := .keine
      , inlandsOptionAbs5 := none }
    psd2Regime = .oneLegArt2Abs4 ∧
    EuLawLean.PSD2.art89AnwendbarNachArt2 psd2Regime = false ∧
    EuLawLean.PSD2.art76_77AnwendbarNachArt2 psd2Regime = false ∧
    geldtransferImGeltungsbereichArt2 tfrFall = .ja ∧
    erforderlicherVersandDatensatzZahlerZdl .zahlerInUnionEmpfaengerDrittland false
      (basisGeldtransferFall 1500 1500) = .vollstaendigArt4 := by
  decide

/-! ## 7. LIVE Cross-Act-Brücke 4: TFR II (Art. 25–26) vs. `EuLawLean.DSGVO` (Art. 17 & Art. 83) -/

/-- Koppelt die Aufbewahrungs- und Löschungsregelung nach **Art. 26 TFR II** live mit dem
    DSGVO-Löschungsanspruch nach **Art. 17 DSGVO** (`EuLawLean.DSGVO.art17LoeschungAnspruch`)
    unter Berücksichtigung anderweitiger gesetzlicher Aufbewahrungspflichten (z. B. Steuer- oder
    Handelsrecht über Art. 26 Abs. 2 Satz 1 „es sei denn, das nationale Recht enthält andere
    Bestimmungen“ und Art. 17 Abs. 3 Buchst. b DSGVO):
    * Solange die TFR II die Aufbewahrung trägt (`.ja`), greift Art. 17 Abs. 3 Buchst. b DSGVO →
      kein Löschungsanspruch (`.nein`).
    * Besteht eine anderweitige gesetzliche Aufbewahrungspflicht (`anderweitigeRechtsgrundlage =
      some true`), greift ebenfalls Art. 17 Abs. 3 Buchst. b DSGVO → kein Löschungsanspruch (`.nein`).
    * Ist die auf TFR II gestützte Aufbewahrung abgelaufen (`.nein`) UND besteht gesichert keine
      anderweitige Rechtsgrundlage (`some false`), greift Art. 17 Abs. 1 Buchst. e DSGVO ohne
      Ausnahme → Löschungsanspruch (`.ja`).
    * Ist das Bestehen anderweitiger Rechtsgrundlagen ungeklärt (`none`) oder die nationale
      AML/CFT-Verlängerungsprüfung offen (`.offen`), bleibt der DSGVO-Löschungsanspruch ehrlich
      `.offen`. -/
def dsgvoLoeschungsanspruchBeiTfrIIDaten (f : AufbewahrungsFallArt26)
    (anderweitigeRechtsgrundlage : Option Bool) : Ergebnis :=
  match aufbewahrungAufTfrIIGestuetztArt26 f with
  | .ja =>
      EuLawLean.DSGVO.art17LoeschungAnspruch
        { grund := some .nichtMehrNotwendig
        , grundErfuellt := .ja
        , ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe
        , ausnahmeErforderlich := .ja }
  | .nein =>
      match anderweitigeRechtsgrundlage with
      | some false =>
          EuLawLean.DSGVO.art17LoeschungAnspruch
            { grund := some .rechtlicheVerpflichtungZurLoeschung
            , grundErfuellt := .ja
            , ausnahme := none }
      | some true =>
          EuLawLean.DSGVO.art17LoeschungAnspruch
            { grund := some .nichtMehrNotwendig
            , grundErfuellt := .ja
            , ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe
            , ausnahmeErforderlich := .ja }
      | none =>
          EuLawLean.DSGVO.art17LoeschungAnspruch
            { grund := some .rechtlicheVerpflichtungZurLoeschung
            , grundErfuellt := .ja
            , ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe
            , ausnahmeErforderlich := .offen }
  | .offen =>
      match anderweitigeRechtsgrundlage with
      | some true =>
          EuLawLean.DSGVO.art17LoeschungAnspruch
            { grund := some .nichtMehrNotwendig
            , grundErfuellt := .ja
            , ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe
            , ausnahmeErforderlich := .ja }
      | _ =>
          EuLawLean.DSGVO.art17LoeschungAnspruch
            { grund := some .rechtlicheVerpflichtungZurLoeschung
            , grundErfuellt := .ja
            , ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe
            , ausnahmeErforderlich := .offen }

/-- **Live-Cross-Act-Theorem 4a (Beidseitige Grenzsätze nach `4/5` und `9/10` vollendeten Jahren
    in Art. 26 TFR II & Art. 17 DSGVO):**
    1. `4` vollendete Jahre (im 5. Jahr): TFR-II-Pflichtaufbewahrung (`.ja`), Art. 17 Abs. 3
       Buchst. b DSGVO sperrt die Löschung (`.nein`).
    2. `5` vollendete Jahre (5-Jahres-Frist abgelaufen) ohne nationale Verlängerung:
       - TFR-II-Grundlage endet (`.nein`);
       - ohne anderweitige Rechtsgrundlage (`some false`) → Löschungspflicht `.ja` & DSGVO `.ja`;
       - bei anderweitiger Rechtsgrundlage (`some true`, z. B. Steuer- oder Handelsrecht) → `.nein`;
       - bei ungeklärter anderer Rechtsgrundlage (`none`) → ehrlich `.offen`.
    3. `9` vollendete Jahre (im 10. Jahr) mit maximaler nationaler `+5`-Jahre-AML/CFT-Verlängerung:
       - bei geprüfter Erforderlichkeit/Verhältnismäßigkeit (`some true`) → TFR-II-Aufbewahrung
         `.ja`, DSGVO-Löschung `.nein`;
       - bei ungeklärter Prüfung (`none`) → ehrlich `.offen`.
    4. `10` vollendete Jahre (`5 + 5 = 10` Jahre abgelaufen): auf TFR II gestützte Aufbewahrung
       endet zwingend (`.nein`), DSGVO-Löschungsanspruch hängt an anderweitigen Rechtsgrundlagen! -/
theorem tfrII_art26_vs_dsgvo_art17_loeschung_dreiphasen :
    let ohneVerlaengerung (j : Nat) : AufbewahrungsFallArt26 :=
      { vollendeteJahre := j, nationaleVerlaengerungJahre := 0
      , erforderlichkeitUndVerhaeltnismaessigkeitGeprueft := some true }
    let mitMaxVerlaengerung (j : Nat) (geprueft : Option Bool) : AufbewahrungsFallArt26 :=
      { vollendeteJahre := j, nationaleVerlaengerungJahre := 5
      , erforderlichkeitUndVerhaeltnismaessigkeitGeprueft := geprueft }
    -- Grenze 4 vs. 5 vollendete Jahre ohne nationale Verlängerung
    (aufbewahrungAufTfrIIGestuetztArt26 (ohneVerlaengerung 4) = .ja ∧
     loeschungspflichtArt26Abs2 (ohneVerlaengerung 4) (some false) = .nein ∧
     dsgvoLoeschungsanspruchBeiTfrIIDaten (ohneVerlaengerung 4) (some false) = .nein) ∧
    (aufbewahrungAufTfrIIGestuetztArt26 (ohneVerlaengerung 5) = .nein ∧
     loeschungspflichtArt26Abs2 (ohneVerlaengerung 5) (some false) = .ja ∧
     dsgvoLoeschungsanspruchBeiTfrIIDaten (ohneVerlaengerung 5) (some false) = .ja ∧
     dsgvoLoeschungsanspruchBeiTfrIIDaten (ohneVerlaengerung 5) (some true) = .nein ∧
     dsgvoLoeschungsanspruchBeiTfrIIDaten (ohneVerlaengerung 5) none = .offen) ∧
    -- Grenze 9 vs. 10 vollendete Jahre mit maximaler (+5 Jahre) nationaler Verlängerung
    (aufbewahrungAufTfrIIGestuetztArt26 (mitMaxVerlaengerung 9 (some true)) = .ja ∧
     dsgvoLoeschungsanspruchBeiTfrIIDaten (mitMaxVerlaengerung 9 (some true)) (some false) = .nein) ∧
    (aufbewahrungAufTfrIIGestuetztArt26 (mitMaxVerlaengerung 9 none) = .offen ∧
     dsgvoLoeschungsanspruchBeiTfrIIDaten (mitMaxVerlaengerung 9 none) (some false) = .offen) ∧
    (aufbewahrungAufTfrIIGestuetztArt26 (mitMaxVerlaengerung 10 (some true)) = .nein ∧
     loeschungspflichtArt26Abs2 (mitMaxVerlaengerung 10 (some true)) (some false) = .ja ∧
     dsgvoLoeschungsanspruchBeiTfrIIDaten (mitMaxVerlaengerung 10 (some true)) (some false) = .ja ∧
     dsgvoLoeschungsanspruchBeiTfrIIDaten (mitMaxVerlaengerung 10 (some true)) (some true) = .nein ∧
     dsgvoLoeschungsanspruchBeiTfrIIDaten (mitMaxVerlaengerung 10 (some true)) none = .offen) := by
  decide

/-- Universeller Obergrenzen-Satz zu Art. 26 Abs. 2 Satz 3 TFR II i. V. m. Art. 17 DSGVO:
    Unabhängig von der nationalen AML/CFT-Verlängerungsfrist `v : Nat` endet die **auf TFR II
    gestützte Aufbewahrung** nach spätestens `10` vollendeten Jahren (`10 ≤ j`) ausnahmslos
    (`.nein`). Ein DSGVO-Löschungsanspruch ergibt sich daraus aber nur, wenn keine anderweitige
    Rechtsgrundlage (z. B. Steuer- oder Handelsrecht nach Art. 26 Abs. 2 Satz 1 / Art. 17 Abs. 3
    Buchst. b DSGVO) eingreift (`some false` → `.ja`, `none` → `.offen`, `some true` → `.nein`). -/
theorem art26_tfrII_aufbewahrung_endet_nach_10_jahren (j v : Nat) (g : Option Bool) (hj : 10 ≤ j) :
    let f : AufbewahrungsFallArt26 :=
      { vollendeteJahre := j, nationaleVerlaengerungJahre := v
      , erforderlichkeitUndVerhaeltnismaessigkeitGeprueft := g }
    aufbewahrungAufTfrIIGestuetztArt26 f = .nein ∧
    dsgvoLoeschungsanspruchBeiTfrIIDaten f (some false) = .ja ∧
    dsgvoLoeschungsanspruchBeiTfrIIDaten f none = .offen ∧
    dsgvoLoeschungsanspruchBeiTfrIIDaten f (some true) = .nein := by
  have hNotLt5 : ¬ (j < aufbewahrungRegelfristJahreArt26Abs1) := by
    simp only [aufbewahrungRegelfristJahreArt26Abs1]; omega
  have hGe10 : j ≥ aufbewahrungHoechstfristJahreArt26 := by
    simp only [aufbewahrungHoechstfristJahreArt26, aufbewahrungRegelfristJahreArt26Abs1,
      aufbewahrungVerlaengerungMaxJahreArt26Abs2]; omega
  simp [aufbewahrungAufTfrIIGestuetztArt26,
    dsgvoLoeschungsanspruchBeiTfrIIDaten, EuLawLean.DSGVO.art17LoeschungAnspruch,
    EuLawLean.DSGVO.undErgebnis, EuLawLean.DSGVO.nichtErgebnis, hNotLt5, hGe10]

/-- **Live-Cross-Act-Theorem 4b (Art. 25 Abs. 2 TFR II Kommerzverbot, eigenständige Art.-25-Abs.-3-
    Informationspflicht vs. Art. 83 Abs. 5 Buchst. a DSGVO):**
    1. Die Weiterverarbeitung von TFR-II-Daten zu kommerziellen Zwecken ist nach Art. 25 Abs. 2
       Satz 2 TFR II absolut verboten (`.nein`) und löst als Zweckbindungsverstoß (Art. 5 Abs. 1
       Buchst. b DSGVO) die höhere DSGVO-Bußgeldstufe 2 (`20 Mio. EUR` oder `4 %` Umsatz) aus.
    2. Die Vorabinformationspflicht nach Art. 25 Abs. 3 (Art. 13 DSGVO) gilt eigenständig für
       Neukunden, macht aber die gesetzliche AML/CFT-Verarbeitung nach Art. 25 Abs. 2 nicht selbst
       unzulässig. -/
theorem tfrII_art25_abs2_kommerzielles_verbot_und_dsgvo_art83_stufe2 :
    verarbeitungZulaessigArt25Abs2 .kommerziellerZweck = .nein ∧
    verarbeitungZulaessigArt25Abs2 .amlCftVerhinderung = .ja ∧
    verarbeitungZulaessigArt25Abs2 .vereinbarkeitUngeklaert = .offen ∧
    informationspflichtErfuelltArt25Abs3 true false = false ∧
    informationspflichtErfuelltArt25Abs3 true true = true ∧
    informationspflichtErfuelltArt25Abs3 false false = true ∧
    EuLawLean.DSGVO.VerstossKategorieArt83.grundsaetzeUndEinwilligung.stufe = .stufe2 ∧
    EuLawLean.DSGVO.BussgeldStufe.stufe2.festbetragEuro = 20_000_000 ∧
    EuLawLean.DSGVO.BussgeldStufe.stufe2.prozentsatz = 4 := by
  decide

/-! ## 8. Weitere Grenzsätze & Systemtheoreme (Art. 26 Abs. 3, Art. 29, Art. 35, AMLD4-Umleitung) -/

/-- **Asymmetrie in Art. 29 Buchst. c vs. Buchst. d (Mindestsanktionen nach Art. 59 AMLD4):**
    Das Fehlen wirksamer risikobasierter Verfahren löst bei zwischengeschalteten Zahlungsdienstleistern
    (Art. 12) über Art. 29 Buchst. c **sofort** die Mindestsanktionen aus (`true`), bei
    zwischengeschalteten CASP (Art. 21) hingegen **nicht** über Buchst. c, sondern erst bei
    *schwerwiegendem* Verstoß über Buchst. d (`false` vs. `true`)! -/
theorem art29_buchst_c_asymmetrie_zwischengeschalteter_casp_vs_zdl :
    loestMindestsanktionArt29Aus .zdlFehlendeRisikoverfahrenArt8Oder12 = true ∧
    loestMindestsanktionArt29Aus .beguenstigterCaspFehlendeRisikoverfahrenArt17 = true ∧
    loestMindestsanktionArt29Aus (.zwischengeschalteterCaspFehlendeRisikoverfahrenArt21 false) = false ∧
    loestMindestsanktionArt29Aus (.zwischengeschalteterCaspFehlendeRisikoverfahrenArt21 true) = true := by
  decide

/-- Beidseitiger Grenzsatz zur AMLD4-Aufhebung und gesetzlichen Umleitung nach **Art. 77 UAbs. 1–2**
    RL (EU) 2024/1640 (AMLD6) & Art. 89–90 VO (EU) 2024/1624 (AMLR) (`20270709` vs. `20270710`)
    einschließlich der Tabellenlücke für die durch Art. 38 TFR II eingefügten Normen
    (Art. 18 Abs. 5–6, Art. 19a, Art. 19b AMLD4). -/
theorem amld4_verweis_umleitung_20270710_kante :
    bestimmeAmld4VerweisStatus 20270709 .mitEntsprechungstabellenZeile = .amld4NochInKraft ∧
    bestimmeAmld4VerweisStatus 20270709 .eingefuegtDurchArt38TfrIIOhneTabellenzeile = .amld4NochInKraft ∧
    bestimmeAmld4VerweisStatus 20270710 .mitEntsprechungstabellenZeile = .umgeleitetUeberEntsprechungstabelle ∧
    bestimmeAmld4VerweisStatus 20270710 .eingefuegtDurchArt38TfrIIOhneTabellenzeile = .umleitungOhneTabellenzeileLuecke := by
  decide

/-- Beidseitiger Grenzsatz zur `18`-Monats-Höchstfrist der Kommission nach Art. 35 Abs. 6 UAbs. 2
    sowie historischer Befund zu Art. 26 Abs. 3 (`20241230 < 20250625`, erledigte Altfrist). -/
theorem art35_18_monate_kante_und_art26_abs3_altfrist :
    entscheidungFristgerechtArt35Abs6 18 = true ∧
    entscheidungFristgerechtArt35Abs6 19 = false ∧
    altverfahrenStichtagArt26Abs3Datum < geltungsbeginnTfrIIDatum ∧
    geltungsbeginnTfrIIDatum < altverfahrenMaxEndeArt26Abs3Datum := by
  decide

end EuLawLean.Geldtransfer
