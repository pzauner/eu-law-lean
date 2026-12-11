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
* **Art. 40 TFR II vs. Art. 143 Abs. 3 & Art. 149 Abs. 2 MiCA (Grandfathering-Übergangskluft ab
  `30. 12. 2024`):**
  Beide Verordnungen gelten einheitlich ab dem **`30. Dezember 2024`** (`20241230`, Art. 40 UAbs. 2
  TFR II, Art. 149 Abs. 2 MiCA, ErwG 64 TFR II). Während MiCA in **Art. 143 Abs. 3** für vor dem
  `30. 12. 2024` nach nationalem Recht tätige Alt-CASP eine bis zu 18-monatige Übergangsfrist bis
  längstens **`1. Juli 2026`** (`20260701`) gewährt, enthält TFR II **keine** entsprechende
  Übergangsklausel. Alt-CASP unterliegen daher ab dem `30. 12. 2024` sofort und ab `0 EUR` der
  vollen Krypto-Travel-Rule (Art. 14–22 TFR II), obwohl sie unter MiCA noch ohne Art.-63-Zulassung
  fortarbeiten dürfen.
* **Art. 5 & Art. 23 TFR II vs. Art. 5a & Art. 5d SEPA-VO (Echtzeit-Sanktionsscreening & 10-Sekunden-Frist):**
  Art. 23 TFR II fordert interne Strategien, Verfahren und Kontrollen für restriktive Maßnahmen der
  Union und der Mitgliedstaaten bei Geldtransfers. Ab dem `9. Januar 2025` (`20250109`) **verbietet**
  jedoch **Art. 5d Abs. 2 UAbs. 1 SEPA-VO** (i. d. F. VO (EU) 2024/886 + Berichtigung
  `32024R0886R(03)`) transaktionsbasierte Prüfungen auf *gezielte finanzielle restriktive Maßnahmen
  nach Art. 215 AEUV* während einer Euro-Echtzeitüberweisung und ersetzt sie durch mindestens
  tägliches Bestandskunden-Screening (Art. 5d Abs. 1), während Art. 5d Abs. 2 UAbs. 2
  AML/CFT-Prüfungen und Nicht-Art.-215-Maßnahmen ausdrücklich unberührt lässt. Zugleich ist eine
  Vorab-Nachforderung fehlender TFR-II-Daten (mit `3`-Arbeitstage-Frist nach Art. 5 Abs. 2) mit der
  `10`-Sekunden-Ausführungsfrist des Art. 5a Abs. 4 Buchst. c und Abs. 5 SEPA-VO unvereinbar.
* **Art. 29 Buchst. c vs. Art. 21 (Asymmetrie der Mindestsanktionen für zwischengeschaltete CASP):**
  Art. 29 Buchst. c löst die Mindestsanktionen nach Art. 59 Abs. 2–3 RL (EU) 2015/849 beim
  Versäumnis wirksamer risikobasierter Verfahren für ZDL sowohl bei Art. 8 (Empfänger-ZDL) als auch
  bei **Art. 12** (zwischengeschalteter ZDL) aus — ohne Schweregrad-Erfordernis. Bei CASP nennt
  Art. 29 Buchst. c hingegen nur **Art. 17** (Begünstigten-CASP) und lässt **Art. 21**
  (zwischengeschalteter CASP) aus; letzterer unterfällt Art. 29 erst bei *schwerwiegendem* Verstoß
  über Art. 29 Buchst. d.
* **Art. 26 Abs. 3 (erledigte Alt-Übergangsvorschrift ab `25. Juni 2015`):**
  Art. 26 Abs. 3 wurde unverändert aus Art. 16 Abs. 3 der aufgehobenen VO (EU) 2015/847 in die
  Neufassung übernommen: die `5`-Jahres-Frist ab `25. 6. 2015` endete bereits `2020`, die
  optionale `+5`-Jahres-Verlängerung am **`25. Juni 2025`** — nur sechs Monate nach Geltungsbeginn
  der TFR II (`30. 12. 2024`), und die Norm erfasst ausschließlich Zahlungsdienstleister (keine CASP).
* **Art. 28 Abs. 3 (DE-Tippfehler „Artikel 9a Buchstabe 7“):**
  DE nennt in Art. 28 Abs. 3 und ErwG 55 „Artikel 9a **Buchstabe** 7 der Verordnung (EU)
  Nr. 1093/2010“ statt korrekt **Absatz 7** (EN „Article 9a(7)“, FR „article 9 bis, paragraphe 7“).
* **Verweise auf RL (EU) 2015/849 (AMLD4) im Licht von AMLR (`32024R1624`) und AMLD6 (`32024L1640`):**
  Die zahlreichen Verweise der TFR II auf die RL (EU) 2015/849 sind bis zum **`9. Juli 2027`** noch
  geltendes Recht. Mit Wirkung vom **`10. Juli 2027`** (`20270710`) hebt **Art. 77 Abs. 1 RL (EU)
  2024/1640 (AMLD6)** die RL (EU) 2015/849 auf; **Art. 77 Abs. 2 AMLD6** und **Art. 89 VO (EU)
  2024/1624 (AMLR)** leiten sämtliche Bezugnahmen gesetzlich über die Entsprechungstabelle auf
  AMLD6 und AMLR um (rechtlich aufgefangen). Zudem sah Art. 37 Abs. 1 TFR II eine
  Überprüfungspflicht der Kommission binnen 12 Monaten nach Inkrafttreten der AMLR vor (`9. 7. 2025`),
  ohne dass bislang eine förmliche Änderungsverordnung zur TFR II erlassen wurde.

Modelliert:
* **Art. 23–27:** Interne Sanktionskontrollen (Art. 23), Auskunftspflicht ausschließlich gegenüber
  inländischen AML/CFT-Behörden mit unbestimmtem Zeitbegriff „unverzüglich“ (Art. 24), strenge
  AML/CFT-Zweckbindung und absolutes Verbot kommerzieller Weiterverarbeitung (Art. 25), `5`-Jahre-
  Regelaufbewahrung + bis zu `5` Jahre optionale nationale Verlängerung (`10` Jahre max.) samt
  Erforderlichkeits- und Verhältnismäßigkeitsprüfung (Art. 26 Abs. 1–2) sowie Altverfahrens-
  Übergangsregel ab `25. 6. 2015` (Art. 26 Abs. 3).
* **Art. 28–33, 35, 37, 40:** Sanktions- und Maßnahmensystem, Strafrechts-Opt-out (Art. 28 Abs. 1),
  Verantwortlichkeit juristischer Personen (Art. 28 Abs. 5–6), Mindestsanktions-Katalog inkl.
  Art.-29-Buchst.-c-Asymmetrie, Einzelfall-Bekanntmachung (Art. 30), interne Whistleblowing-Kanäle
  (Art. 32 Abs. 2), Drittlands-Währungsvereinbarungen mit `2/1/3/18`-Monats-Verfahrensfristen
  (Art. 35), Überprüfungsfristen (Art. 37) sowie Geltungsbeginn **`30. 12. 2024`** (Art. 40) und
  AMLD4-Aufhebungsstichtag **`10. 7. 2027`** (Art. 77 AMLD6).
* **Vier Live-Cross-Act-Brücken:**
  1. `EuLawLean.MiCA` (Geltungsbeginn `20241230`, Art.-143-Abs.-3-Grandfathering-Kluft, Art. 60 Abs. 3),
  2. `EuLawLean.SEPA` (Art. 5d Abs. 1–2 Sanktionsscreening-Verbot vs. Art. 23 TFR II; Art. 5a
     10-Sekunden-Frist vs. Art. 5 Abs. 2 `3`-Arbeitstage-Nachlieferung),
  3. `EuLawLean.PSD2` (Art. 3 Nr. 5 ZDL-Kategorien inkl. Art. 32 PSD2 / Art. 9 EMD2 ohne Art. 33 AISP;
     räumliche One-Leg-Geltungsbreite Art. 2 Abs. 1 TFR II vs. Art. 2 Abs. 4 PSD2),
  4. `EuLawLean.DSGVO` (Art. 26 TFR II `5 + 5 = 10` Jahre vs. Art. 17 Abs. 1 und Abs. 3 Buchst. b
     DSGVO sowie Art. 25 Abs. 2 Verbot kommerzieller Weiterverarbeitung vs. Art. 83 Abs. 5 Buchst. a
     DSGVO).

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

def art25_1_bis_4 : Zitat := zitat "02023R1113-20230609" "Art. 25 Abs. 1–4"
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
  lang aufbewahren."

def art28_1_bis_3 : Zitat := zitat "02023R1113-20230609" "Art. 28 Abs. 1–3"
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

def art35_1_6 : Zitat := zitat "02023R1113-20230609" "Art. 35 Abs. 6"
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

def art38_nr4_art19a : Zitat := zitat "02023R1113-20230609" "Art. 38 Nr. 4"
  "Die Mitgliedstaaten verpflichten Anbieter von Krypto-Dienstleistungen, das Risiko von \
  Geldwäsche und Terrorismusfinanzierung zu ermitteln und zu bewerten, das mit an eine selbst \
  gehostete Adresse gerichteten oder von dort stammenden Kryptowertetransfers verbunden ist."

def art39_40 : Zitat := zitat "02023R1113-20230609" "Art. 40"
  "Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft. Sie gilt ab dem 30 Dezember 2024. Diese Verordnung ist in allen \
  ihren Teilen verbindlich und gilt unmittelbar in jedem Mitgliedstaat."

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

/-- Stichtag der Aufhebung der RL (EU) 2015/849 (AMLD4) nach Art. 77 Abs. 1 RL (EU) 2024/1640
    (AMLD6) und allgemeiner Geltungsbeginn der VO (EU) 2024/1624 (AMLR, Art. 90): **10. Juli 2027**. -/
def amld4AufhebungUndAmlrGeltungDatum : DatumZahl := 20270710

/-- Gilt die Verordnung (EU) 2023/1113 am angegebenen Kalendertag (`datum ≥ 20241230`)? -/
def tfrIIZeitlichAnwendbar (datum : DatumZahl) : Bool :=
  datum ≥ geltungsbeginnTfrIIDatum

/-- Rechtsstatus der in der TFR II enthaltenen Verweise auf die RL (EU) 2015/849 (AMLD4) im Licht
    von Art. 77 RL (EU) 2024/1640 (AMLD6) und Art. 89–90 VO (EU) 2024/1624 (AMLR). -/
inductive Amld4VerweisStatus where
  /-- Bis 9. Juli 2027: RL (EU) 2015/849 (einschl. der Änderungen aus Art. 38 TFR II) steht noch
      unmittelbar in Kraft. -/
  | amld4NochInKraft
  /-- Ab 10. Juli 2027: RL (EU) 2015/849 ist aufgehoben; Bezugnahmen gelten kraft gesetzlicher
      Umleitungsnorm (Art. 77 Abs. 2 AMLD6 & Art. 89 AMLR) als Verweise auf AMLD6 und AMLR. -/
  | umgeleitetAufAmlrUndAmld6
deriving DecidableEq, Repr

/-- Bestimmt den Verweisstatus der AMLD4-Verweise in der TFR II am Stichtag `datum`. -/
def bestimmeAmld4VerweisStatus (datum : DatumZahl) : Amld4VerweisStatus :=
  if datum < amld4AufhebungUndAmlrGeltungDatum then .amld4NochInKraft
  else .umgeleitetAufAmlrUndAmld6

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

/-- Art. 25 Abs. 2–3: Ist die Verarbeitung personenbezogener Daten auf Grundlage der TFR II
    zweckgebunden und informationskonform (Art. 13/12 DSGVO vorab an neue Kunden)? -/
def verarbeitungZulaessigArt25 (zweck : VerarbeitungsZweckTfrII)
    (art13DsgvoVorabInformiert : Bool) : Ergebnis :=
  if !art13DsgvoVorabInformiert then .nein
  else
    match zweck with
    | .amlCftVerhinderung => .ja
    | .kommerziellerZweck | .unvereinbarerSonstigerZweck => .nein
    | .vereinbarkeitUngeklaert => .offen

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
  /-- Verstrichene Dauer seit dem Transfer in vollen Jahren. -/
  alterJahre : Nat
  /-- Optionale mitgliedstaatliche Verlängerungsdauer in Jahren (0 = keine nationale Verlängerung;
      nach Art. 26 Abs. 2 Satz 3 unionsrechtlich gedeckelt auf höchstens `5` Jahre). -/
  nationaleVerlaengerungJahre : Nat
  /-- Wurde die eingehende Prüfung der Erforderlichkeit und Verhältnismäßigkeit durch den
      Mitgliedstaat durchgeführt und für AML/CFT für erforderlich befunden (`none` → `.offen`)? -/
  erforderlichkeitUndVerhaeltnismaessigkeitGeprueft : Option Bool
deriving DecidableEq, Repr

/-- Art. 26 Abs. 1–2: Besteht im Zeitpunkt `alterJahre` eine unionsrechtlich wirksame
    Aufbewahrungspflicht bzw. -befugnis (`.ja`), muss zwingend gelöscht werden (`.nein`), oder
    hängt die Verlängerung an einer ungeklärten Erforderlichkeitsprüfung (`.offen`)?
    * `alterJahre ≤ 5`: Zwingende 5-Jahre-Pflichtaufbewahrung (Art. 26 Abs. 1 Satz 2) → `.ja`.
    * `alterJahre > 10`: Absolutes Überschreiten der `5 + 5 = 10`-Jahre-Obergrenze → `.nein`!
    * `5 < alterJahre ≤ 10`: Nur zulässig, wenn nationale Verlängerung diesen Zeitraum deckt
      (`alterJahre ≤ 5 + min nationaleVerlaengerungJahre 5`) UND Erforderlichkeit sowie
      Verhältnismäßigkeit geprüft wurden! -/
def aufbewahrungZulaessigArt26 (f : AufbewahrungsFallArt26) : Ergebnis :=
  if f.alterJahre ≤ aufbewahrungRegelfristJahreArt26Abs1 then
    .ja
  else if f.alterJahre > aufbewahrungHoechstfristJahreArt26 then
    .nein
  else if f.alterJahre > aufbewahrungRegelfristJahreArt26Abs1 +
      min f.nationaleVerlaengerungJahre aufbewahrungVerlaengerungMaxJahreArt26Abs2 then
    .nein
  else
    vonOption f.erforderlichkeitUndVerhaeltnismaessigkeitGeprueft

/-- Spiegelbildliche Löschungspflicht nach Art. 26 Abs. 2 Satz 1: Daten müssen gelöscht werden,
    sobald keine wirksame Aufbewahrungsgrundlage nach Art. 26 Abs. 1–2 mehr besteht. -/
def loeschungspflichtArt26Abs2 (f : AufbewahrungsFallArt26) : Ergebnis :=
  ergebnisNicht (aufbewahrungZulaessigArt26 f)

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

/-- Vergleichendes Ergebnis der Live-Brücke zwischen TFR II (Art. 14, Art. 40) und MiCA
    (Art. 143 Abs. 3, Art. 149 Abs. 2) für einen vor dem `30. 12. 2024` tätigen Alt-CASP. -/
structure VergleichTfrIIVsMiCaAltCasp where
  micaTitelVAktiveGeltung : Bool
  micaAltCaspGrandfathering : Ergebnis
  tfrIIAktiv : Bool
  tfrIIKryptoTravelRuleGilt : Bool
deriving DecidableEq, Repr

/-- Wertet MiCA (`EuLawLean.MiCA.micaTitelZeitlichAnwendbar`, `EuLawLean.MiCA.caspGrandfatheringZulaessig`)
    und TFR II (`tfrIIZeitlichAnwendbar`, `kryptoTravelRuleGiltFuerBetrag`) live parallel aus. -/
def pruefeTfrIIUndMiCaAltCasp (datum : DatumZahl)
    (nationaleMiCaFrist : EuLawLean.MiCA.NationaleUebergangsfristArt143Abs3)
    (transferFall : KryptoGeltungsFall) (betragEuro : Nat) : VergleichTfrIIVsMiCaAltCasp :=
  let micaSachverhalt : EuLawLean.MiCA.CaspGrandfatheringSachverhalt :=
    { erbrachtNachGeltendemRechtVor20241230 := true
    , pruefDatum := datum
    , entscheidungArt63BereitsErfolgt := false
    , nationaleRegelung := nationaleMiCaFrist }
  let tfrAktiv := tfrIIZeitlichAnwendbar datum
  { micaTitelVAktiveGeltung := EuLawLean.MiCA.micaTitelZeitlichAnwendbar .titelV datum
  , micaAltCaspGrandfathering := EuLawLean.MiCA.caspGrandfatheringZulaessig micaSachverhalt
  , tfrIIAktiv := tfrAktiv
  , tfrIIKryptoTravelRuleGilt := tfrAktiv && kryptoTravelRuleGiltFuerBetrag transferFall betragEuro }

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

/-- **Live-Cross-Act-Theorem 1b (Übergangs-Asymmetrie / „Grandfathering-Kluft“ `20241230`–`20260701`):**
    Für JEDES Datum `d` im 18-monatigen Übergangsfenster `20241230 ≤ d ≤ 20260701` und JEDEN
    Transferbetrag `b : Nat` (selbst `0` oder `1 EUR`!) gilt:
    - Unter `EuLawLean.MiCA.caspGrandfatheringZulaessig` darf ein vor dem `30. 12. 2024` tätiger
      Alt-CASP ohne MiCA-Art.-63-Zulassung weiterarbeiten (`.ja`),
    - unter TFR II greift mangels Übergangsklausel bereits ab dem `30. 12. 2024` uneingeschränkt
      die volle Kryptowerte-Travel-Rule (`true`)! -/
theorem tfrII_vs_mica_art143_altcasp_uebergangskluft (d b : Nat)
    (hdLo : 20241230 ≤ d) (hdHi : d ≤ 20260701) :
    pruefeTfrIIUndMiCaAltCasp d .vollBis1Juli2026 beispielCaspTransferInUnion b =
      { micaTitelVAktiveGeltung := true
      , micaAltCaspGrandfathering := .ja
      , tfrIIAktiv := true
      , tfrIIKryptoTravelRuleGilt := true } := by
  have hNotLt : ¬ (d < EuLawLean.MiCA.geltungsbeginnAllgemeinDatum) := by
    simp only [EuLawLean.MiCA.geltungsbeginnAllgemeinDatum]; omega
  have hNotGt : ¬ (d > EuLawLean.MiCA.caspGrandfatheringMaxDatum) := by
    simp only [EuLawLean.MiCA.caspGrandfatheringMaxDatum]; omega
  have hGeMica : d ≥ EuLawLean.MiCA.geltungsbeginnAllgemeinDatum := hdLo
  have hGeTfr : d ≥ geltungsbeginnTfrIIDatum := hdLo
  simp [pruefeTfrIIUndMiCaAltCasp, EuLawLean.MiCA.micaTitelZeitlichAnwendbar,
    EuLawLean.MiCA.geltungsbeginnTitel, EuLawLean.MiCA.caspGrandfatheringZulaessig,
    tfrIIZeitlichAnwendbar, kryptoTravelRuleGiltFuerBetrag,
    kryptowertetransferImGeltungsbereichArt2, beispielCaspTransferInUnion,
    hNotLt, hNotGt, hGeMica, hGeTfr]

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

/-- **Live-Cross-Act-Theorem 2a (Spannungsverhältnis Art. 23 TFR II vs. Art. 5d SEPA-VO ab `9. 1. 2025`):**
    Für JEDES Datum `d ≥ 20250109` gilt für innerunionale Euro-Echtzeitüberweisungen:
    1. TFR II begnügt sich beim Versand mit dem vereinfachten Datensatz nach Art. 5 Abs. 1.
    2. Für *gezielte finanzielle restriktive Maßnahmen nach Art. 215 AEUV* **verbietet** Art. 5d
       Abs. 2 UAbs. 1 SEPA-VO (in der berichtigten Fassung `32024R0886R(03)`) die transaktionsbasierte
       Überprüfung während der Ausführung (`true`) und verlagert Art. 23 TFR II insoweit auf das
       tägliche Bestandskunden-Screening des Art. 5d Abs. 1 SEPA-VO.
    3. Demgegenüber bleiben AML/CFT-Prüfungen der TFR II (`amlCftUnionsrecht`) und nationale bzw.
       sonstige Sanktionsprüfungen (`nichtArt215AEUV`) nach Art. 5d Abs. 2 UAbs. 2 SEPA-VO
       ausdrücklich **nicht verboten** (`false`). -/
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

/-- **Live-Cross-Act-Theorem 2b (Zeitkollision Art. 5 Abs. 2 TFR II vs. Art. 5a Abs. 4–5 SEPA-VO):**
    Eine nach Art. 5 Abs. 2 TFR II fristgerechte Nachlieferung am 1. Arbeitstag (`1 ≤ 3`, entsprechend
    `86 400` Sekunden) überschreitet die `10`-Sekunden-Ausführungsgrenze der SEPA-Echtzeitüberweisung
    massiv (`EuLawLean.SEPA.ausfuehrungFristgerechtArt5aAbs4c 86400 = false`) und löst zwingend die
    Rückbuchungspflicht nach Art. 5a Abs. 5 SEPA-VO (`.ja`) aus — weshalb ein Empfänger-ZDL bei
    Echtzeitüberweisungen fehlende TFR-II-Angaben nicht vor Gutschrift abwarten kann, sondern sofort
    zurückweisen oder nachgelagert prüfen muss. -/
theorem tfrII_art5_drei_tage_vs_sepa_art5a_zehn_sekunden :
    nachlieferungFristgerechtArt5Abs2 1 = true ∧
    nachlieferungFristgerechtArt5Abs2 3 = true ∧
    EuLawLean.SEPA.ausfuehrungFristgerechtArt5aAbs4c 10 = true ∧
    EuLawLean.SEPA.ausfuehrungFristgerechtArt5aAbs4c 11 = false ∧
    EuLawLean.SEPA.ausfuehrungFristgerechtArt5aAbs4c 86400 = false ∧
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

/-- Koppelt die Aufbewahrungs- und Löschungspflicht nach **Art. 26 TFR II** live mit dem
    DSGVO-Löschungsanspruch nach **Art. 17 DSGVO** (`EuLawLean.DSGVO.art17LoeschungAnspruch`):
    * Solange Art. 26 TFR II die Aufbewahrung vorschreibt/gestattet (`.ja`), greift die
      gesetzliche Löschungsausnahme des **Art. 17 Abs. 3 Buchst. b DSGVO** (rechtliche
      Verpflichtung / Aufgabe im öffentlichen Interesse) → kein Löschungsanspruch (`.nein`).
    * Sobald die TFR-II-Aufbewahrungsfrist abgelaufen ist (`.nein`), greift der gesetzliche
      Löschungsgrund des **Art. 17 Abs. 1 Buchst. e DSGVO** (rechtliche Verpflichtung zur Löschung
      nach Art. 26 Abs. 2 Satz 1 TFR II) ohne Ausnahme → zwingender Löschungsanspruch (`.ja`).
    * Ist die nationale Verlängerungsprüfung nach Art. 26 Abs. 2 offen (`.offen`), bleibt auch der
      DSGVO-Löschungsanspruch ehrlich `.offen`. -/
def dsgvoLoeschungsanspruchBeiTfrIIDaten (f : AufbewahrungsFallArt26) : Ergebnis :=
  match aufbewahrungZulaessigArt26 f with
  | .ja =>
      EuLawLean.DSGVO.art17LoeschungAnspruch
        { grund := some .nichtMehrNotwendig
        , grundErfuellt := .ja
        , ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe
        , ausnahmeErforderlich := .ja }
  | .nein =>
      EuLawLean.DSGVO.art17LoeschungAnspruch
        { grund := some .rechtlicheVerpflichtungZurLoeschung
        , grundErfuellt := .ja
        , ausnahme := none }
  | .offen =>
      EuLawLean.DSGVO.art17LoeschungAnspruch
        { grund := some .rechtlicheVerpflichtungZurLoeschung
        , grundErfuellt := .ja
        , ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe
        , ausnahmeErforderlich := .offen }

/-- **Live-Cross-Act-Theorem 4a (Beidseitige Grenzsätze `5` und `10` Jahre in Art. 26 TFR II &
    Art. 17 DSGVO):**
    1. Jahre `0` bis `5`: TFR-II-Pflichtaufbewahrung (`.ja`), Art. 17 Abs. 3 Buchst. b DSGVO sperrt
       die Löschung (`.nein`).
    2. Jahr `6` ohne nationale Verlängerung: TFR-II-Löschungspflicht (`.ja`) & DSGVO-Löschungsrecht
       (`.ja`).
    3. Jahre `6` bis `10` mit nationaler `+5`-Jahre-Verlängerung:
       - bei geprüfter Erforderlichkeit/Verhältnismäßigkeit (`some true`): Aufbewahrung `.ja`,
         DSGVO-Löschung `.nein`;
       - bei ungeklärter Prüfung (`none`): ehrlich `.offen`.
    4. Ab Jahr `11` (`> 10` Jahre): auch nationale Verlängerung überschreitet die unionsrechtliche
       `5 + 5 = 10`-Jahre-Obergrenze → TFR-II-Löschungspflicht `.ja` & DSGVO-Löschungsrecht `.ja`! -/
theorem tfrII_art26_vs_dsgvo_art17_loeschung_dreiphasen :
    let ohneVerlaengerung (j : Nat) : AufbewahrungsFallArt26 :=
      { alterJahre := j, nationaleVerlaengerungJahre := 0
      , erforderlichkeitUndVerhaeltnismaessigkeitGeprueft := some true }
    let mitMaxVerlaengerung (j : Nat) (geprueft : Option Bool) : AufbewahrungsFallArt26 :=
      { alterJahre := j, nationaleVerlaengerungJahre := 5
      , erforderlichkeitUndVerhaeltnismaessigkeitGeprueft := geprueft }
    -- Grenze 5 vs. 6 Jahre ohne nationale Verlängerung
    (aufbewahrungZulaessigArt26 (ohneVerlaengerung 5) = .ja ∧
     loeschungspflichtArt26Abs2 (ohneVerlaengerung 5) = .nein ∧
     dsgvoLoeschungsanspruchBeiTfrIIDaten (ohneVerlaengerung 5) = .nein) ∧
    (aufbewahrungZulaessigArt26 (ohneVerlaengerung 6) = .nein ∧
     loeschungspflichtArt26Abs2 (ohneVerlaengerung 6) = .ja ∧
     dsgvoLoeschungsanspruchBeiTfrIIDaten (ohneVerlaengerung 6) = .ja) ∧
    -- Grenze 10 vs. 11 Jahre mit maximaler (+5 Jahre) nationaler Verlängerung
    (aufbewahrungZulaessigArt26 (mitMaxVerlaengerung 10 (some true)) = .ja ∧
     dsgvoLoeschungsanspruchBeiTfrIIDaten (mitMaxVerlaengerung 10 (some true)) = .nein) ∧
    (aufbewahrungZulaessigArt26 (mitMaxVerlaengerung 10 none) = .offen ∧
     dsgvoLoeschungsanspruchBeiTfrIIDaten (mitMaxVerlaengerung 10 none) = .offen) ∧
    (aufbewahrungZulaessigArt26 (mitMaxVerlaengerung 11 (some true)) = .nein ∧
     loeschungspflichtArt26Abs2 (mitMaxVerlaengerung 11 (some true)) = .ja ∧
     dsgvoLoeschungsanspruchBeiTfrIIDaten (mitMaxVerlaengerung 11 (some true)) = .ja) := by
  decide

/-- Universeller Obergrenzen-Satz zu Art. 26 Abs. 2 Satz 3 TFR II i. V. m. Art. 17 DSGVO:
    Unabhängig davon, welche (selbst überlange) nationale Verlängerungsfrist `v : Nat` ein
    Mitgliedstaat anordnet, führt jedes Alter `j > 10` zwingend zur TFR-II-Löschungspflicht und
    zum DSGVO-Löschungsanspruch (`.ja`). -/
theorem art26_ueber_10_jahre_immer_loeschungspflicht (j v : Nat) (g : Option Bool) (hj : 10 < j) :
    let f : AufbewahrungsFallArt26 :=
      { alterJahre := j, nationaleVerlaengerungJahre := v
      , erforderlichkeitUndVerhaeltnismaessigkeitGeprueft := g }
    aufbewahrungZulaessigArt26 f = .nein ∧
    loeschungspflichtArt26Abs2 f = .ja ∧
    dsgvoLoeschungsanspruchBeiTfrIIDaten f = .ja := by
  have hNotLe5 : ¬ (j ≤ aufbewahrungRegelfristJahreArt26Abs1) := by
    simp only [aufbewahrungRegelfristJahreArt26Abs1]; omega
  have hGt10 : j > aufbewahrungHoechstfristJahreArt26 := by
    simp only [aufbewahrungHoechstfristJahreArt26, aufbewahrungRegelfristJahreArt26Abs1,
      aufbewahrungVerlaengerungMaxJahreArt26Abs2]; omega
  simp [aufbewahrungZulaessigArt26, loeschungspflichtArt26Abs2,
    dsgvoLoeschungsanspruchBeiTfrIIDaten, EuLawLean.DSGVO.art17LoeschungAnspruch,
    EuLawLean.DSGVO.undErgebnis, ergebnisNicht, hNotLe5, hGt10]

/-- **Live-Cross-Act-Theorem 4b (Art. 25 Abs. 2 TFR II Kommerzverbot vs. Art. 83 Abs. 5 Buchst. a
    DSGVO):**
    Die Weiterverarbeitung von TFR-II-Daten zu kommerziellen Zwecken ist nach Art. 25 Abs. 2 Satz 2
    TFR II absolut verboten (`.nein`) und löst als Zweckbindungsverstoß (Art. 5 Abs. 1 Buchst. b
    DSGVO) die höhere DSGVO-Bußgeldstufe 2 (`20 Mio. EUR` oder `4 %` Umsatz) aus. -/
theorem tfrII_art25_abs2_kommerzielles_verbot_und_dsgvo_art83_stufe2 :
    verarbeitungZulaessigArt25 .kommerziellerZweck true = .nein ∧
    verarbeitungZulaessigArt25 .amlCftVerhinderung true = .ja ∧
    verarbeitungZulaessigArt25 .vereinbarkeitUngeklaert true = .offen ∧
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

/-- Beidseitiger Grenzsatz zur AMLD4-Aufhebung und gesetzlichen Umleitung auf AMLR/AMLD6 nach
    Art. 77 RL (EU) 2024/1640 (`20270709` vs. `20270710`). -/
theorem amld4_verweis_umleitung_20270710_kante :
    bestimmeAmld4VerweisStatus 20270709 = .amld4NochInKraft ∧
    bestimmeAmld4VerweisStatus 20270710 = .umgeleitetAufAmlrUndAmld6 := by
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
