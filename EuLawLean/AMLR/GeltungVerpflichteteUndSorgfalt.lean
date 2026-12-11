import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# EU-Geldwäscheverordnung (AMLR): Geltungsbeginn, Verpflichtete, Ausnahmen und Sorgfaltspflichten (Art. 1–7, 19–25, 33–45, 90, Anhang IV VO (EU) 2024/1624)

Rechtsakt: Verordnung (EU) 2024/1624 des Europäischen Parlaments und des Rates vom 31. Mai 2024
zur Verhinderung der Nutzung des Finanzsystems für Zwecke der Geldwäsche oder der
Terrorismusfinanzierung (AMLR), Amtsblattfassung ABl. L, 2024/1624, 19.6.2024 (`32024R1624`).
Hinweis zur Quellenlage (CELLAR): Die vier veröffentlichten sprachlichen Berichtigungen
`32024R1624R(01)` (FIN/SPA/SWE), `R(02)` (LAV), `R(03)` (HUN) und `R(04)` (CES) sowie die
konsolidierte Fassung `02024R1624-20240619` betreffen ausschließlich jene sechs Sprachfassungen
und nicht DE, EN oder FR; die deutsche, englische und französische Erstfassung stehen unverändert
in Geltung.

Sprachvergleichs- und Textbefunde (DE vs. EN/FR) in diesem Modul:
* **Art. 21 Abs. 3 UAbs. 2 (DE/FR-Sinnverkehrung gegenüber EN & ErwG 75):**
  EN verlangt Aufzeichnungen für Fälle, in denen Verpflichtete „refuse to enter into a business
  relationship, **terminate a business relationship or apply alternative measures** pursuant to
  paragraph 1“ (ebenso ErwG 75 DE: „eine bestehende Geschäftsbeziehung zu beenden … oder
  alternative Maßnahmen … anzuwenden“). Der deutsche Normtext von Art. 21 Abs. 3 UAbs. 2 zieht
  hingegen alle drei Objekte auf das Verb „**verweigern**“ zusammen („die Aufnahme einer
  Geschäftsbeziehung, **die Beendigung einer Geschäftsbeziehung oder alternative Maßnahmen** gemäß
  Absatz 1 **verweigern**“); die französische Fassung zieht zumindest die Beendigung unter
  „refusent“ („refusent de nouer une relation d’affaires ou **de mettre un terme** … ou appliquent
  des mesures de substitution“). Im Modell über `LesartArt21Abs3UAbs2` abgebildet.
* **Art. 34 Abs. 5 UAbs. 1 (DE-Fehlverweis „Artikel 4“ statt „Absatz 4“):**
  Bei vermögenden Privatkunden (≥ `5.000.000 EUR` verwaltetes Vermögen und ≥ `50.000.000 EUR`
  Gesamtvermögen ohne Privatwohnsitz) verweist DE auf „verstärkter Sorgfaltsmaßnahme gemäß
  **Artikel 4**“ (Glücksspielausnahmen!), während EN („pursuant to **paragraph 4**“) und FR
  („en vertu du **paragraphe 4**“) korrekt auf Art. 34 Abs. 4 verweisen (`LesartArt34Abs5Verweis`).
* **Art. 2 Abs. 1 Nr. 6 Buchst. a (DE-Doppelung):** DE nennt „eine Finanzholdinggesellschaft,
  einer finanziellen gemischten Holdinggesellschaft und einer finanziellen gemischten
  Holdinggesellschaft“ statt der gemischten Finanzholdinggesellschaft neben der finanziellen
  gemischten Holdinggesellschaft (EN: „a financial holding company, a mixed financial holding
  company and a financial mixed activity holding company“).
* **Art. 2 Abs. 1 Nr. 8–9 (CASP-Beratungsausnahme):** Reine Beratung zu Kryptowerten nach
  Art. 3 Abs. 1 Nr. 16 Buchst. h MiCA ist ausdrücklich aus dem AMLR-Begriff der
  Krypto-Dienstleistungen ausgenommen.

Modelliert:
* **Art. 90:** Inkrafttreten (`9. 7. 2024`), allgemeiner Geltungsbeginn (**`10. 7. 2027`**) und
  aufgeschobener Geltungsbeginn für Fußballvermittler und Profifußballvereine (**`10. 7. 2029`**).
* **Art. 1–7 & Anhang IV:** Verpflichtetenkreis (Kredit- und Finanzinstitute inkl. CASP- und
  AISP-Abgrenzung, freie Berufe, Immobilienmakler ≥ `10.000 EUR` Monatsmiete, Luxusgüterhändler
  nach Anhang IV mit strenger `>`-Schwelle, Kulturgüter/Freizonen ≥ `10.000 EUR`,
  Schwarmfinanzierung, Glücksspiel, Fußballvermittler und Profifußballvereine) sowie die
  Ausnahmeregelungen für Glücksspiel (Art. 4), Profifußballvereine (Art. 5, `< 5.000.000 EUR`
  Umsatz in beiden Vorjahren für die höchste Liga) und gelegentliche Finanztätigkeiten (Art. 6,
  `≤ 1.000 EUR` pro Kunde/Transaktion und `≤ 5 %` Gesamtumsatz) samt Kommissionsbestätigung
  binnen `2` Monaten (Art. 7).
* **Art. 19–21:** Sorgfaltspflichten-Auslöser und Schwellenwerte (`10.000,00 EUR` allgemeine
  gelegentliche Transaktion, `3.000,00 EUR` gelegentliche Barzahlung, `1.000,00 EUR` gelegentlicher
  Geldtransfer / Kryptowertetransfer inkl. `< 1.000,00 EUR` Mindest-Identifizierungspflicht für
  CASP nach Art. 19 Abs. 3 Buchst. b, `2.000,00 EUR` Glücksspiel, `150,00 EUR` nicht
  wiederaufladbares E-Geld-Privileg nach Art. 19 Abs. 7) einschließlich verbundener Transaktionen
  sowie Unmöglichkeit der CDD-Durchführung (Art. 21 Abs. 1–4 mit Rechtsberufe-Privileg und
  Sprachdivergenz in Abs. 3 UAbs. 2).
* **Art. 33–45:** Vereinfachte CDD (Art. 33, max. `60` Tage Aufschub der Identitätsüberprüfung),
  verstärkte CDD (Art. 34 inkl. Drittländer nach Art. 29–31 und UHNW `5 Mio. / 50 Mio. EUR`),
  CASP-Korrespondenzbeziehungen mit Drittlandsinstituten (Art. 37), Risikominderung für
  selbst gehostete Krypto-Adressen (Art. 40, ab `0 EUR`) sowie politisch exponierte Personen
  (Art. 42 & Art. 45 mit mindestens `12` Monaten Nachlaufzeit).

Nicht modelliert:
* Künftige technische Regulierungsstandards und Leitlinien der AMLA (Art. 19 Abs. 9, Art. 20 Abs. 3,
  Art. 21 Abs. 4, Art. 28, Art. 32, Art. 40 Abs. 2, Art. 42 Abs. 2) sowie konkrete nationale
  Risikobewertungen und einzelne Drittlandslisten nach Art. 29–31 (als Parameter bzw. `.offen`).
* Interne Governance, Auslagerung und gruppenweite Strategien im Detail (Art. 8–18).
-/

namespace EuLawLean.AMLR

open EuLawLean

/-- Verordnung (EU) 2024/1624 (AMLR) in der unveränderten deutschen Amtsblattfassung. -/
def amlrVO : Rechtsakt where
  celex := "32024R1624"
  kurz := "AMLR"
  titel := "Verordnung (EU) 2024/1624 (ABl. L, 2024/1624, 19.6.2024)"
  fassung := "Amtsblattfassung vom 19. 6. 2024 (DE/EN/FR ohne Berichtigung)"

/-- Kalendertag im ganzzahligen Format `YYYYMMDD` (z. B. `20270710` für den 10. Juli 2027). -/
abbrev DatumZahl := Nat

/-- Exakter Euro-Geldbetrag in ganzen Cent (`100` = `1,00 EUR`, `1_000_000` = `10.000,00 EUR`). -/
abbrev Cent := Nat

/-- Dreiwertige Konjunktion nach Kleene (ehrlich gegenüber `.offen`). -/
def ergebnisUnd (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion nach Kleene. -/
def ergebnisOder (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .ja, _ => .ja
  | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation. -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Konvertiert ein entschiedenes `Bool` in `Ergebnis`. -/
def vonBool (b : Bool) : Ergebnis :=
  if b then .ja else .nein

/-- Konvertiert eine optionale Tatsache in `Ergebnis` (`none` → `.offen`). -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## Wörtliche Zitate (`32024R1624`) -/

def art1 : Zitat := zitat "32024R1624" "Art. 1"
  "Mit dieser Verordnung wird Folgendes geregelt: a) die Maßnahmen, die Verpflichtete anzuwenden \
  haben, um Geldwäsche und Terrorismusfinanzierung zu verhindern; b) die Anforderungen für die \
  Transparenz des wirtschaftlichen Eigentums bei juristischen Personen, Express Trusts und \
  ähnlichen Rechtsvereinbarungen; c) die Maßnahmen zur Eindämmung des Missbrauchs anonymer \
  Instrumente."

def art2_nr6_a_aisp : Zitat := zitat "32024R1624" "Art. 2 Abs. 1 Nr. 6 Buchst. a"
  "ein Unternehmen, das kein Kreditinstitut und keine Wertpapierfirma ist und das eine oder \
  mehrere der in Anhang I Nummern 2 bis 12, 14 und 15 der Richtlinie 2013/36/EU des Europäischen \
  Parlaments und des Rates (32) aufgeführten Tätigkeiten ausübt, einschließlich der Tätigkeiten \
  von Wechselstuben (bureaux de change) — mit Ausnahme der in Anhang I Nummer 8 der Richtlinie \
  (EU) 2015/2366 aufgeführten Tätigkeiten –, oder ein Unternehmen, dessen Haupttätigkeit im Erwerb \
  von Beteiligungen besteht, einschließlich einer Finanzholdinggesellschaft, einer finanziellen \
  gemischten Holdinggesellschaft und einer finanziellen gemischten Holdinggesellschaft;"

def art2_nr8_9_casp : Zitat := zitat "32024R1624" "Art. 2 Abs. 1 Nr. 8–9"
  "„Krypto-Dienstleistungen“ Krypto-Dienstleistungen im Sinne von Artikel 3 Absatz 1 Nummer 16 der \
  Verordnung (EU) 2023/1114 mit Ausnahme der Beratung zu Kryptowerten gemäß Artikel 3 Absatz 1 \
  Nummer 16 Buchstabe h jener Verordnung; 9. „Anbieter von Kryptowerte-Dienstleistungen“ einen \
  Anbieter von Kryptowerte-Dienstleistungen im Sinne von Artikel 3 Absatz 1 Nummer 15 der \
  Verordnung (EU) 2023/1114, wenn er eine oder mehrere Krypto-Dienstleistungen erbringt;"

def art2_nr14_selbstgehostet : Zitat := zitat "32024R1624" "Art. 2 Abs. 1 Nr. 14"
  "„selbst gehostete Adresse“ eine selbst gehostete Adresse im Sinne von Artikel 3 Nummer 20 der \
  Verordnung (EU) 2023/1113;"

def art2_nr25_privacy_coins : Zitat := zitat "32024R1624" "Art. 2 Abs. 1 Nr. 25"
  "„anonymitätsverstärkende Kryptowährungen“ Kryptowerte mit eingebauten Merkmalen, mit denen \
  Informationen über Kryptowertetransfers entweder systematisch oder optional anonymisiert werden \
  sollen;"

def art2_nr49_sanktionen : Zitat := zitat "32024R1624" "Art. 2 Abs. 1 Nr. 49"
  "„gezielte finanzielle Sanktionen“ sowohl das Einfrieren von Vermögenswerten als auch das \
  Verbot, Gelder oder andere Vermögenswerte unmittelbar oder mittelbar zugunsten der Personen und \
  Organisationen bereitzustellen, die in Beschlüssen des Rates auf der Grundlage von Artikel 29 \
  EUV und in Verordnungen des Rates auf der Grundlage von Artikel 215 AEUV benannt wurden;"

def art2_nr54_hochwertige_gueter : Zitat := zitat "32024R1624" "Art. 2 Abs. 1 Nr. 54"
  "„hochwertige Güter“ die in Anhang IV aufgeführten Güter;"

def art3_auszug : Zitat := zitat "32024R1624" "Art. 3"
  "Die folgenden Unternehmen gelten für die Zwecke dieser Verordnung als Verpflichtete: 1. \
  Kreditinstitute, 2. Finanzinstitute, 3. die folgenden natürlichen oder juristischen Personen bei \
  der Ausübung ihrer beruflichen Tätigkeit:"

def art3_nr3_immobilien_luxus_fussball : Zitat := zitat "32024R1624" "Art. 3 Nr. 3"
  "d) Immobilienmakler und andere Fachkräfte im Immobilienbereich, soweit sie als Vermittler bei \
  Immobilientransaktionen tätig sind, auch im Zusammenhang mit der Vermietung von Immobilien in \
  Bezug auf Transaktionen, bei denen sich die monatliche Miete unabhängig vom Zahlungsmittel auf \
  mindestens 10 000 EUR oder den Gegenwert in Landeswährung beläuft; e) Personen, deren \
  regelmäßige oder hauptberufliche Tätigkeit im Handel mit Edelmetallen und Edelsteinen besteht; \
  f) Personen, deren regelmäßige oder hauptberufliche Tätigkeit im Handel mit hochwertigen Gütern \
  besteht; g) Anbieter von Glücksspieldiensten; h) Schwarmfinanzierungsdienstleister und \
  Schwarmfinanzierungsvermittler;"

def art3_nr3_n_o_fussball : Zitat := zitat "32024R1624" "Art. 3 Nr. 3 Buchst. n–o"
  "n) Fußballvermittler; o) Profifußballvereine in Bezug auf folgende Transaktionen: i) \
  Transaktionen mit einem Anleger; ii) Transaktionen mit einem Sponsor; iii) Transaktionen mit \
  Fußballvermittlern oder anderen Vermittlern handelt; iv) Transaktionen für den Zweck des \
  Transfers eines Fußballspielers."

def art4_1 : Zitat := zitat "32024R1624" "Art. 4 Abs. 1"
  "(1) Die Mitgliedstaaten können beschließen, Anbieter von Glücksspieldiensten ganz oder teilweise \
  von den Anforderungen dieser Verordnung auszunehmen, wenn von der Art und gegebenenfalls dem \
  Umfang der Tätigkeiten dieser Dienste nachgewiesenermaßen ein geringes Risiko ausgeht. Die \
  Ausnahme gemäß Unterabsatz 1 gilt nicht für a) Kasinos; b) Anbieter von Glücksspieldiensten, \
  deren Haupttätigkeit in der Erbringung von Diensten in den Bereichen Online-Glücksspiele oder \
  Sportwetten besteht, mit Ausnahme von i) Online-Glücksspieldienste, die von einem Staat über \
  eine Behörde oder ein Unternehmen oder eine staatlich kontrollierte Einrichtung betrieben \
  werden; ii) Online-Glücksspieldienste, deren Organisation, Betrieb und Verwaltung staatlich \
  geregelt sind."

def art5_1 : Zitat := zitat "32024R1624" "Art. 5 Abs. 1"
  "(1) Die Mitgliedstaaten können beschließen, Profifußballvereine, die in der höchsten Liga der \
  nationalen Fußballliga spielen und in den beiden vorangegangenen Kalenderjahren jeweils einen \
  jährlichen Gesamtumsatz von weniger als 5 000 000 EUR oder dem Gegenwert in Landeswährung \
  erzielt haben, ganz oder teilweise von den Anforderungen dieser Verordnung auszunehmen, wenn von \
  der Art und dem Umfang der Tätigkeiten dieser Profifußballvereine nachgewiesenermaßen ein \
  geringes Risiko ausgeht. Die Mitgliedstaaten können beschließen, Profifußballvereine, die in \
  einer Liga unter der höchsten Liga der nationalen Fußballliga spielen, ganz oder teilweise von \
  den Anforderungen dieser Verordnung auszunehmen, wenn von der Art und dem Umfang der Tätigkeiten \
  dieser Profifußballvereine nachgewiesenermaßen ein geringes Risiko ausgeht."

def art6_3_4 : Zitat := zitat "32024R1624" "Art. 6 Abs. 3–4"
  "Er muss so niedrig sein, dass sichergestellt ist, dass die fraglichen Transaktionen für Zwecke \
  der Geldwäsche oder Terrorismusfinanzierung nicht praktikabel und ungeeignet sind, und darf \
  unabhängig vom Zahlungsmittel 1 000 EUR oder den entsprechenden Betrag in der Landeswährung \
  nicht übersteigen. (4) Für die Zwecke des Absatzes 1 Buchstabe c schreiben die Mitgliedstaaten \
  vor, dass der Umsatz der Finanztätigkeit 5 % des Gesamtumsatzes der betreffenden natürlichen \
  oder juristischen Person nicht übersteigen darf."

def art7_2 : Zitat := zitat "32024R1624" "Art. 7 Abs. 2"
  "(2) Binnen zwei Monaten nach der in Absatz 1 genannten Unterrichtung unternimmt die Kommission \
  einen der folgenden Schritte: a) sie bestätigt, dass die Ausnahme auf der Grundlage der von dem \
  Mitgliedstaat angegebenen Begründung gewährt werden darf; b) sie erlässt eine mit Gründen \
  versehene Verfügung, wonach die Ausnahme nicht gewährt werden darf."

def art19_1_bis_5 : Zitat := zitat "32024R1624" "Art. 19 Abs. 1–5"
  "(1) Sorgfaltsmaßnahmen gegenüber Kunden sind vom Verpflichteten immer dann anzuwenden, wenn a) \
  eine Geschäftsbeziehung begründet wird; b) der Verpflichtete eine gelegentliche Transaktion mit \
  einem Wert von 10 000 EUR oder mehr bzw. dem entsprechenden Gegenwert in Landeswährung ausführt, \
  und zwar unabhängig davon, ob die Transaktion in einem einzigen Vorgang oder über verbundene \
  Transaktionen erfolgt, wobei nach Absatz 9 auch ein niedrigerer Wert festgelegt werden kann; c) \
  der Verpflichtete sich an der Gründung einer juristischen Person, an der Errichtung einer \
  Rechtsvereinbarung oder — im Fall der in Artikel 3 Nummer 3 Buchstaben a, b oder c genannten \
  Verpflichteten — an der Übertragung des Eigentums an einer juristischen Person, unabhängig vom \
  Wert der Transaktion, beteiligt; d) ungeachtet etwaiger Ausnahmeregelungen, Befreiungen oder \
  Schwellenwerte ein Verdacht auf Geldwäsche oder Terrorismusfinanzierung besteht; e) Zweifel an \
  der Echtheit oder Angemessenheit zuvor erhaltener Kundenidentifikationsdaten bestehen; f) \
  Zweifel daran bestehen, dass es sich bei der Person, mit der er interagiert, um denjenigen \
  Kunden oder diejenige Person handelt, der/die befugt ist, im Namen des Kunden zu handeln. (2) \
  Zusätzlich zu den in Absatz 1 genannten Fällen wenden Kredit- und Finanzinstitute, mit Ausnahme \
  von Anbietern von Kryptowerte-Dienstleistungen, Sorgfaltsmaßnahmen gegenüber Kunden an, wenn sie \
  gelegentliche Transaktionen, die einen Geldtransfer im Sinne von Artikel 3 Nummer 9 der \
  Verordnung (EU) 2023/1113 darstellen, im Wert von 1 000 EUR oder mehr oder dem Gegenwert in \
  Landeswährung initiieren oder ausführen, und zwar unabhängig davon, ob die Transaktion in einem \
  einzigen Vorgang oder über verbundene Transaktionen erfolgt. (3) Abweichend von Absatz 1 \
  Buchstabe b müssen Anbieter von Kryptowerte-Dienstleistungen a) bei der Durchführung einer \
  gelegentlichen Transaktion im Wert von 1 000 EUR oder mehr oder dem Gegenwert in Landeswährung \
  Sorgfaltsmaßnahmen gegenüber Kunden anwenden, und zwar unabhängig davon, ob die Transaktion in \
  einem einzigen Vorgang oder über verbundene Transaktionen erfolgt; b) bei der Durchführung einer \
  gelegentlichen Transaktion im Wert von weniger als 1 000 EUR bzw. dem Gegenwert in Landeswährung \
  mindestens die in Artikel 20 Absatz 1 Buchstabe a genannten Sorgfaltsmaßnahmen gegenüber Kunden \
  anwenden, und zwar unabhängig davon, ob die Transaktion in einem einzigen Vorgang oder über \
  verbundene Transaktionen erfolgt. (4) Abweichend von Absatz 1 Buchstabe b wenden die \
  Verpflichteten bei der Durchführung einer gelegentlichen Barzahlung über große Beträge im Wert \
  von 3 000 EUR oder mehr bzw. dem Gegenwert in Landeswährung mindestens die in Artikel 20 Absatz \
  1 Buchstabe a genannten Sorgfaltsmaßnahmen gegenüber Kunden an, und zwar unabhängig davon, ob die \
  Transaktion in einem einzigen Vorgang oder über verbundene Transaktionen erfolgt. Unterabsatz 1 \
  dieses Absatzes findet keine Anwendung, wenn die Mitgliedstaaten gemäß Artikel 80 Absätze 2 und \
  3 eine Obergrenze für große Barzahlungen von 3 000 EUR oder weniger oder der gleiche Wert in \
  nationaler Währung haben, außer in den Fällen nach Absatz 4 Buchstabe b des genannten Artikels. \
  (5) Zusätzlich zu den in Absatz 1 genannten Umständen wenden Anbieter von Glücksspieldiensten im \
  Zusammenhang mit Gewinnen und/oder Einsätzen bei Glücksspielen Sorgfaltsmaßnahmen gegenüber \
  Kunden an, wenn Transaktionen in Höhe von 2 000 EUR oder mehr bzw. dem Gegenwert in \
  Landeswährung vorgenommen werden, und zwar unabhängig davon, ob die Transaktion in einem \
  einzigen Vorgang oder in mehreren miteinander in Verbindung stehenden Vorgängen erfolgt."

def art19_7 : Zitat := zitat "32024R1624" "Art. 19 Abs. 7"
  "(7) Die Aufseher können Verpflichtete direkt oder in Zusammenarbeit mit anderen Behörden dieses \
  Mitgliedstaats von der Anwendung der in Artikel 20 Absatz 1 Buchstaben a, b und c genannten \
  Sorgfaltsmaßnahmen gegenüber Kunden in Bezug auf E-Geld auf der Grundlage des nachweislich \
  geringen Risikos, das von der Art des Produkts ausgeht, ganz oder teilweise freistellen, wenn \
  alle folgenden risikomindernden Bedingungen erfüllt sind: a) das Zahlungsinstrument kann nicht \
  wieder aufgeladen werden, und der elektronisch gespeicherte Betrag übersteigt nicht den Wert von \
  150 EUR oder dem Gegenwert in Landeswährung; b) das Zahlungsinstrument wird ausschließlich für \
  den Erwerb von Gütern oder Dienstleistungen verwendet, die vom Emittenten oder innerhalb eines \
  Netzes von Dienstleistern bereitgestellt werden; c) das Zahlungsinstrument ist nicht an ein \
  Zahlungskonto gebunden und erlaubt keinen Tausch eines gespeicherten Betrags gegen Bargeld oder \
  Kryptowerte; d) der Emittent überwacht die Transaktionen oder die Geschäftsbeziehung in \
  ausreichendem Umfang, um die Aufdeckung ungewöhnlicher oder verdächtiger Transaktionen zu \
  ermöglichen."

def art20_1_auszug : Zitat := zitat "32024R1624" "Art. 20 Abs. 1"
  "(1) Für die Zwecke der Erfüllung von Sorgfaltspflichten gegenüber Kunden treffen die \
  Verpflichteten alle folgenden Maßnahmen: a) sie stellen die Identität des Kunden fest und \
  überprüfen diese; b) sie ermitteln den/die wirtschaftlichen Eigentümer und ergreifen angemessene \
  Maßnahmen, um dessen/deren Identität zu überprüfen, sodass sie davon ausgehen können, den \
  wirtschaftlichen Eigentümer zu kennen und die Eigentümer- und Kontrollstruktur des Kunden zu \
  verstehen; c) sie bewerten und beschaffen gegebenenfalls Informationen über und verstehen den \
  Zweck und die angestrebte Art der Geschäftsbeziehung oder der gelegentlichen Transaktionen; d) \
  sie überprüfen, ob der Kunde oder die wirtschaftlichen Eigentümer gezielten finanziellen \
  Sanktionen unterliegt bzw. unterliegen, und im Fall eines Kunden oder einer Partei einer \
  Rechtsvereinbarung, bei der es sich um eine juristische Person handelt, ob natürliche oder \
  juristische Personen, die gezielten finanziellen Sanktionen unterliegen, die juristische Person \
  kontrollieren oder einzeln oder kollektiv mehr als 50 % der Eigentumsrechte oder eine \
  Mehrheitsbeteiligung an dieser juristischen Person haben;"

def art21_1_bis_4 : Zitat := zitat "32024R1624" "Art. 21 Abs. 1–4"
  "(1) Kann ein Verpflichteter der in Artikel 20 Absatz 1 festgelegten Anforderung, \
  Sorgfaltsmaßnahmen gegenüber Kunden anzuwenden, nicht nachkommen, sieht er von der Durchführung \
  einer Transaktion oder Begründung einer Geschäftsbeziehung ab, beendet die Geschäftsbeziehung \
  und zieht in Bezug auf den Kunden eine Meldung verdächtiger Transaktionen an die zentrale \
  Meldestelle gemäß Artikel 69 in Betracht."

def art21_1_uabs4_lebensversicherung : Zitat := zitat "32024R1624" "Art. 21 Abs. 1 UAbs. 4"
  "Im Fall von Lebensversicherungsverträgen führen die Verpflichteten — soweit dies als \
  Alternative zur Beendigung der Geschäftsbeziehung erforderlich ist — keine Transaktionen für den \
  Kunden durch, einschließlich Auszahlungen an Begünstigte, bis den Sorgfaltsmaßnahmen gegenüber \
  Kunden des Artikels 20 Absatz 1 entsprochen ist."

def art21_3_uabs2_divergenz : Zitat := zitat "32024R1624" "Art. 21 Abs. 3"
  "Die Verpflichtung gemäß Unterabsatz 1 dieses Absatzes, Aufzeichnungen zu führen, gilt auch für \
  Situationen, in denen Verpflichtete die Aufnahme einer Geschäftsbeziehung, die Beendigung einer \
  Geschäftsbeziehung oder alternative Maßnahmen gemäß Absatz 1 verweigern."

def art21_4_pad : Zitat := zitat "32024R1624" "Art. 21 Abs. 4"
  "(4) Die AMLA gibt mit der Europäischen Bankenaufsichtsbehörde bis zum 10. Juli 2027 gemeinsame \
  Leitlinien zu den Maßnahmen heraus, die von Kredit- und Finanzinstituten ergriffen werden \
  können, um die Einhaltung der Vorschriften zur Bekämpfung von Geldwäsche und \
  Terrorismusfinanzierung bei der Umsetzung der Anforderungen der Richtlinie 2014/92/EU \
  sicherzustellen, auch in Bezug auf Geschäftsbeziehungen, die am stärksten von \
  Risikominderungspraktiken betroffen sind."

def art33_1_a : Zitat := zitat "32024R1624" "Art. 33 Abs. 1"
  "(1) Ist die Geschäftsbeziehung oder Transaktion unter Berücksichtigung der in den Anhängen II \
  und III festgelegten Risikofaktoren mit einem geringen Risiko verbunden, können die \
  Verpflichteten die nachstehend genannten vereinfachten Sorgfaltsmaßnahmen anwenden: a) \
  Überprüfung der Identität des Kunden und des wirtschaftlichen Eigentümers nachdem die \
  Geschäftsbeziehung begründet wurde, sofern das ermittelte geringere Risiko einen solchen \
  Aufschub rechtfertigt; sie müssen dies aber spätestens 60 Tage nach Begründung der \
  Geschäftsbeziehung getan haben;"

def art33_5_ausschluss : Zitat := zitat "32024R1624" "Art. 33 Abs. 5"
  "(5) Von vereinfachten Sorgfaltsmaßnahmen sehen die Verpflichteten immer dann ab, wenn a) sie \
  Zweifel an der Richtigkeit der vom Kunden oder wirtschaftlichen Eigentümer auf der Stufe der \
  Identifizierung gelieferten Angaben haben oder sie bei diesen Angaben Unstimmigkeiten entdecken; \
  b) die Faktoren, die auf ein geringeres Risiko schließen lassen, nicht mehr gegeben sind; c) die \
  Überwachung der Transaktionen des Kunden und die im Zusammenhang mit der Geschäftsbeziehung \
  eingeholten Informationen das Szenario eines geringeren Risikos ausschließen; d) ein Verdacht \
  auf Geldwäsche oder Terrorismusfinanzierung besteht; e) ein Verdacht besteht, dass der Kunde oder \
  die im Namen des Kunden handelnde Person versucht, gezielte finanzielle Sanktionen zu umgehen \
  oder sich diesen zu entziehen."

def art34_1_2 : Zitat := zitat "32024R1624" "Art. 34 Abs. 1–2"
  "(1) Zur angemessenen Steuerung und Minderung erhöhter Risiken wenden die Verpflichteten in den \
  in den Artikeln 29, 30, 31 und 36 bis 46 genannten Fällen sowie in anderen Fällen mit erhöhtem \
  Risiko, die sie gemäß Artikel 20 Absatz 2 Unterabsatz 2 ermittelt haben, verstärkte \
  Sorgfaltsmaßnahmen an. (2) Die Verpflichteten überprüfen Herkunft und Bestimmung der \
  betreffenden Gelder sowie den Zweck aller Transaktionen, die zumindest eine der folgenden \
  Voraussetzungen erfüllen: a) Die Transaktion ist komplex; b) die Transaktion ist ungewöhnlich \
  hoch; c) die Transaktion folgt einem ungewöhnlichen Muster; d) die Transaktion hat keinen \
  offensichtlichen wirtschaftlichen oder rechtmäßigen Zweck."

def art34_5_fehlverweis : Zitat := zitat "32024R1624" "Art. 34 Abs. 5"
  "(5) Umfasst eine Geschäftsbeziehung, bei der ein erhöhtes Risiko ermittelt wurde, die Verwaltung \
  von Vermögenswerten im Wert von mindestens 5 000 000 EUR oder dem Gegenwert in Landeswährung \
  oder in einer Fremdwährung durch personalisierte Dienstleistungen für einen Kunden, der über \
  Vermögenswerte im Gesamtwert von mindestens 50 000 000 EUR oder dem Gegenwert in Landeswährung \
  oder in einer Fremdwährung in Form von Finanz-, Anlage- oder Immobilienwerten oder einer \
  Kombination davon mit Ausnahme seines privaten Wohnsitzes verfügt, so wenden Kredit- und \
  Finanzinstitute sowie Dienstleister für Trusts oder Gesellschaften zusätzlich zur Anwendung \
  jeglicher verstärkter Sorgfaltsmaßnahme gemäß Artikel 4 die folgenden verstärkten \
  Sorgfaltsmaßnahmen an:"

def art37_1 : Zitat := zitat "32024R1624" "Art. 37 Abs. 1"
  "(1) Abweichend von Artikel 36 sind Anbieter von Kryptowerte-Dienstleistungen in Bezug auf \
  grenzüberschreitende Korrespondenzbankbeziehungen, in deren Rahmen Krypto-Dienstleistungen mit \
  einer Respondenzeinrichtung ausgeführt werden, die nicht in der Union ansässig ist und ähnliche \
  Dienstleistungen erbringt, einschließlich Kryptowertetransfers, bei Aufnahme einer \
  Geschäftsbeziehung mit einer solchen Einrichtung zusätzlich zu den in Artikel 20 festgelegten \
  Sorgfaltsmaßnahmen gegenüber Kunden dazu verpflichtet,"

def art40_1 : Zitat := zitat "32024R1624" "Art. 40 Abs. 1"
  "(1) Anbieter von Kryptowerte-Dienstleistungen ermitteln und bewerten das Risiko von Geldwäsche \
  und Terrorismusfinanzierung, das mit an eine selbst gehostete Adresse gerichteten oder von dort \
  stammenden Kryptowertetransfers verbunden ist. Anbieter von Kryptowerte-Dienstleistungen verfügen \
  diesbezüglich über interne Strategien, Verfahren und Kontrollen. Anbieter von \
  Kryptowerte-Dienstleistungen wenden Risikominderungsmaßnahmen an, die den ermittelten Risiken \
  angemessen sind. Die Risikominderungsmaßnahmen umfassen mindestens eine der folgenden \
  Maßnahmen:"

def art42_1 : Zitat := zitat "32024R1624" "Art. 42 Abs. 1"
  "(1) Zusätzlich zu den in Artikel 20 festgelegten Sorgfaltsmaßnahmen gegenüber Kunden wenden die \
  Verpflichteten in Bezug auf gelegentliche Transaktionen oder Geschäftsbeziehungen mit politisch \
  exponierten Personen die folgenden Maßnahmen an: a) Sie holen das Einverständnis ihrer \
  Führungsebene ein, bevor sie gelegentliche Transaktionen durchführen oder Geschäftsbeziehungen \
  mit politisch exponierten Personen eingehen oder fortführen; b) sie treffen angemessene \
  Maßnahmen, um die Herkunft des Vermögens und der Gelder, die im Rahmen von Geschäftsbeziehungen \
  oder gelegentlichen Transaktionen mit politisch exponierten Personen eingesetzt werden, zu \
  bestimmen; c) sie unterziehen diese Geschäftsbeziehungen einer verstärkten fortlaufenden \
  Überwachung."

def art45_2 : Zitat := zitat "32024R1624" "Art. 45 Abs. 2"
  "(2) Zur Minderung der mit der politisch exponierten Person verbundenen Risiken wenden die \
  Verpflichteten eine oder mehrere der in Artikel 34 Absatz 4 genannten Maßnahmen an, und zwar so \
  lange, bis die in Absatz 1 des vorliegenden Artikels genannten Risiken nicht mehr bestehen, auf \
  jeden Fall aber mindestens zwölf Monate ab dem Zeitpunkt, zu dem die Person nicht mehr mit einem \
  wichtigen öffentlichen Amt betraut ist."

def art90 : Zitat := zitat "32024R1624" "Art. 90"
  "Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft. Sie gilt ab dem 10. Juli 2027 mit Ausnahme für in Artikel 3 Ziffer \
  3 Buchstaben n und o genannten Verpflichteten, für die sie ab dem 10. Juli 2029 gilt. Diese \
  Verordnung ist in allen ihren Teilen verbindlich und gilt unmittelbar in jedem Mitgliedstaat."

def anhangIV_luxusgueter : Zitat := zitat "32024R1624" "Anhang IV"
  "Liste der hochwertigen Güter nach Artikel 2 Absatz 1 Nummer 54: 1. Schmuck, Gold- und \
  Silberschmiedewaren im Wert von mehr als 10 000 EUR oder dem Gegenwert in Landeswährung, 2. \
  Uhren im Wert von mehr als 10 000 EUR oder dem Gegenwert in Landeswährung, 3. Kraftfahrzeuge zu \
  einem Preis von mehr als 250 000 EUR oder dem Gegenwert in Landeswährung, 4. Luftfahrzeuge zu \
  einem Preis von mehr als 7 500 000 EUR oder dem Gegenwert in Landeswährung, 5. Wasserfahrzeuge \
  zu einem Preis von mehr als 7 500 000 EUR oder dem Gegenwert in Landeswährung."

def erwg75_beendigung : Zitat := zitat "32024R1624" "ErwG 75"
  "Entscheidet sich der Verpflichtete gegen die Aufnahme einer Geschäftsbeziehung mit einem \
  angehenden Kunden oder dafür, eine bestehende Geschäftsbeziehung zu beenden, die Durchführung \
  einer gelegentlichen Transaktion zu verweigern oder alternative Maßnahmen zur Beendigung einer \
  Geschäftsbeziehung anzuwenden, so sollten in den Aufzeichnungen über die Sorgfaltsprüfung \
  gegenüber Kunden auch die Gründe für diese Entscheidung festgehalten werden."

/-! ## 1. Geltungsbeginn (Art. 90), Verpflichtetenkreis (Art. 1–3, Anhang IV) & Ausnahmen (Art. 4–7) -/

/-- Inkrafttreten der AMLR (20. Tag nach Veröffentlichung am 19. 6. 2024, Art. 90 UAbs. 1):
    **9. Juli 2024**. -/
def inkrafttretenAmlrDatum : DatumZahl := 20240709

/-- Allgemeiner Geltungsbeginn der AMLR (Art. 90 UAbs. 2 Alt. 1): **10. Juli 2027**. -/
def geltungsbeginnAllgemeinDatum : DatumZahl := 20270710

/-- Aufgeschobener Geltungsbeginn für Fußballvermittler und Profifußballvereine nach
    Art. 3 Nr. 3 Buchst. n und o (Art. 90 UAbs. 2 Alt. 2): **10. Juli 2029**. -/
def geltungsbeginnFussballDatum : DatumZahl := 20290710

/-- Art. 2 Abs. 1 Nr. 54 i. V. m. Anhang IV: Kategorien hochwertiger Güter (Luxusgüter). -/
inductive HochwertigesGutKategorie where
  /-- Anhang IV Nr. 1: Schmuck, Gold- und Silberschmiedewaren (> `10.000 EUR`). -/
  | schmuckGoldSilber
  /-- Anhang IV Nr. 2: Uhren (> `10.000 EUR`). -/
  | uhren
  /-- Anhang IV Nr. 3: Kraftfahrzeuge (> `250.000 EUR`). -/
  | kraftfahrzeug
  /-- Anhang IV Nr. 4: Luftfahrzeuge (> `7.500.000 EUR`). -/
  | luftfahrzeug
  /-- Anhang IV Nr. 5: Wasserfahrzeuge (> `7.500.000 EUR`). -/
  | wasserfahrzeug
deriving DecidableEq, Repr

/-- Wertgrenze in Cent nach Anhang IV (strenge Überschreitung `wertCent > schwelle`!). -/
def anhangIVSchwelleCent : HochwertigesGutKategorie → Cent
  | .schmuckGoldSilber => 1_000_000
  | .uhren => 1_000_000
  | .kraftfahrzeug => 25_000_000
  | .luftfahrzeug => 750_000_000
  | .wasserfahrzeug => 750_000_000

/-- Fällt ein Gut mit dem angegebenen Preis/Wert unter Anhang IV („im Wert / zu einem Preis von
    **mehr als** …“, also streng `wertCent > anhangIVSchwelleCent k`)? -/
def istHochwertigesGutAnhangIV (k : HochwertigesGutKategorie) (wertCent : Cent) : Bool :=
  wertCent > anhangIVSchwelleCent k

/-- Kataloggeschäfte eines Profifußballvereins nach Art. 3 Nr. 3 Buchst. o Ziff. i–iv. -/
inductive FussballvereinTransaktionArt3 where
  | mitAnleger
  | mitSponsor
  | mitFussballvermittlerOderVermittler
  | spielertransfer
  | sonstigeAlltagstransaktion
deriving DecidableEq, Repr

/-- Akteurskategorien zur Prüfung der Verpflichtetenstellung nach Art. 3 (i. V. m. Art. 2). -/
inductive AkteurKategorieArt3 where
  /-- Art. 3 Nr. 1: Kreditinstitut. -/
  | kreditinstitut
  /-- Art. 3 Nr. 2 i. V. m. Art. 2 Abs. 1 Nr. 6 (ohne AISP nach Anhang I Nr. 8 PSD2). -/
  | finanzinstitutSonstiges
  /-- Art. 2 Abs. 1 Nr. 6 Buchst. a a. E.: Reiner Kontoinformationsdienstleister (AISP,
      Anhang I Nr. 8 PSD2) — ausdrücklich ausgenommen! -/
  | kontoinformationsdienstleisterAISP
  /-- Art. 3 Nr. 2 i. V. m. Art. 2 Abs. 1 Nr. 6 Buchst. i, Nr. 8–9: CASP mit mind. einer
      nicht-beratenden MiCA-Kryptowerte-Dienstleistung (Art. 3 Abs. 1 Nr. 16 Buchst. a–g, i–j MiCA). -/
  | caspMitAmlrDienst
  /-- Art. 2 Abs. 1 Nr. 8–9: CASP, der ausschließlich Beratung zu Kryptowerten nach
      Art. 3 Abs. 1 Nr. 16 Buchst. h MiCA erbringt — ausdrücklich ausgenommen! -/
  | caspNurBeratungArt2Nr8
  /-- Art. 3 Nr. 3 Buchst. a–c: Abschlussprüfer, Steuerberater, Notare/Rechtsanwälte (bei
      Kataloggeschäften) oder TCSP. -/
  | rechtsSteuerOderTcspBeruf (kataloggeschaeftErfuellt : Bool)
  /-- Art. 3 Nr. 3 Buchst. d: Immobilienmakler (Kauf/Verkauf oder Vermietung mit Monatsmiete
      `≥ 10.000 EUR`). -/
  | immobilienmakler (istVermietung : Bool) (monatsmieteCent : Cent)
  /-- Art. 3 Nr. 3 Buchst. e: Regelmäßiger/hauptberuflicher Handel mit Edelmetallen/Edelsteinen. -/
  | edelmetallEdelsteinHaendler
  /-- Art. 3 Nr. 3 Buchst. f i. V. m. Anhang IV: Personen, deren regelmäßige oder hauptberufliche
      Tätigkeit im Handel mit hochwertigen Gütern (Anhang IV, Preis/Wert streng `> Schwelle`)
      besteht — der Verpflichtetenstatus knüpft an die regelmäßige/hauptberufliche Geschäftstätigkeit
      an, nicht an den Preis eines einzelnen Verkaufsgeschäfts! -/
  | luxusgueterHaendler (handeltRegelmaessigOderHauptberuflichMitAnhangIVGuetern : Bool)
  /-- Art. 3 Nr. 3 Buchst. g: Anbieter von Glücksspieldiensten. -/
  | gluecksspielAnbieter
  /-- Art. 3 Nr. 3 Buchst. h: Schwarmfinanzierungsdienstleister und -vermittler. -/
  | schwarmfinanzierung
  /-- Art. 3 Nr. 3 Buchst. i–j: Kulturgüterhändler oder Freizonen- und Zolllager-Händler
      (Transaktion oder verbundene Transaktionen `≥ 10.000 EUR`). -/
  | kulturgueterOderFreizone (transaktionCent : Cent)
  /-- Art. 3 Nr. 3 Buchst. k: Unabhängiger Hypotheken- oder Verbraucherkreditvermittler. -/
  | kreditvermittlerUnabhaengig
  /-- Art. 3 Nr. 3 Buchst. l: Investitionsmigrationsberater. -/
  | investitionsmigrationsberater
  /-- Art. 3 Nr. 3 Buchst. m: Nichtfinanzielle gemischte Holdinggesellschaft. -/
  | nichtfinanzielleGemischteHolding
  /-- Art. 3 Nr. 3 Buchst. n: Fußballvermittler (Geltungsbeginn `10. 7. 2029`!). -/
  | fussballvermittler
  /-- Art. 3 Nr. 3 Buchst. o: Profifußballverein (Geltungsbeginn `10. 7. 2029`!, nur für die
      vier Katalogtransaktionen i–iv!). -/
  | profifussballverein (tx : FussballvereinTransaktionArt3)
  /-- Sonstiger nicht genannter Gewerbetreibender (unterliegt ggf. dennoch Art. 80 Bargeldgrenze). -/
  | sonstigerGewerbetreibender
deriving DecidableEq, Repr

/-- Ist der Akteur im genannten Sachverhalt Verpflichteter nach Art. 3 (ohne mitgliedstaatliche
    Ausnahme nach Art. 4–6)? -/
def istVerpflichteterArt3 : AkteurKategorieArt3 → Bool
  | .kreditinstitut => true
  | .finanzinstitutSonstiges => true
  | .kontoinformationsdienstleisterAISP => false
  | .caspMitAmlrDienst => true
  | .caspNurBeratungArt2Nr8 => false
  | .rechtsSteuerOderTcspBeruf kat => kat
  | .immobilienmakler istVermietung mieteCent =>
      if istVermietung then mieteCent ≥ 1_000_000 else true
  | .edelmetallEdelsteinHaendler => true
  | .luxusgueterHaendler regelmaessigMitAnhangIV => regelmaessigMitAnhangIV
  | .gluecksspielAnbieter => true
  | .schwarmfinanzierung => true
  | .kulturgueterOderFreizone txCent => txCent ≥ 1_000_000
  | .kreditvermittlerUnabhaengig => true
  | .investitionsmigrationsberater => true
  | .nichtfinanzielleGemischteHolding => true
  | .fussballvermittler => true
  | .profifussballverein tx =>
      match tx with
      | .sonstigeAlltagstransaktion => false
      | _ => true
  | .sonstigerGewerbetreibender => false

/-- Geltungsbeginn der AMLR nach Art. 90 UAbs. 2 in Abhängigkeit vom Akteur:
    `10. 7. 2029` für Fußballvermittler (Art. 3 Nr. 3 Buchst. n) und Profifußballvereine
    (Art. 3 Nr. 3 Buchst. o), sonst `10. 7. 2027`. -/
def geltungsbeginnFuerAkteurArt90 : AkteurKategorieArt3 → DatumZahl
  | .fussballvermittler | .profifussballverein _ => geltungsbeginnFussballDatum
  | _ => geltungsbeginnAllgemeinDatum

/-- Gilt die AMLR am Kalendertag `datum` zeitlich für den genannten Akteur (Art. 90 UAbs. 2)? -/
def amlrZeitlichAnwendbarFuerAkteur (a : AkteurKategorieArt3) (datum : DatumZahl) : Bool :=
  datum ≥ geltungsbeginnFuerAkteurArt90 a

/-- Glücksspiel-Typ zur Prüfung der Ausschlussklausel in Art. 4 Abs. 1 UAbs. 2. -/
inductive GluecksspielArt4 where
  /-- Kasino: Ausnahme nach Art. 4 Abs. 1 UAbs. 2 Buchst. a stets ausgeschlossen! -/
  | kasino
  /-- Privates Online-Glücksspiel oder Sportwetten ohne staatlichen Betrieb/Regelung:
      Ausnahme nach Buchst. b stets ausgeschlossen! -/
  | onlineOderSportwettenPrivat
  /-- Staatlich betriebenes oder staatlich geregeltes Online-Glücksspiel (Buchst. b Ziff. i–ii):
      ausnahmefähig bei nachweislich geringem Risiko. -/
  | onlineStaatlichBetriebenOderGeregelt
  /-- Sonstiges landbasiertes Glücksspiel (z. B. Lotterie): ausnahmefähig bei geringem Risiko. -/
  | sonstigesLandbasiert
deriving DecidableEq, Repr

/-- **Art. 4 & Art. 7:** Darf ein Mitgliedstaat den Glücksspielanbieter von der AMLR ausnehmen?
    Kasinos und private Online-Glücksspiele sowie Sportwetten sind zwingend nicht ausnahmefähig (`.nein`);
    im Übrigen bedarf es nachweislich geringen Risikos und Kommissionsbestätigung nach Art. 7 Abs. 2. -/
def gluecksspielAusnahmeZulaessigArt4 (art : GluecksspielArt4)
    (geringesRisikoNachgewiesen : Option Bool) (kommissionBestaetigtArt7 : Option Bool) :
    Ergebnis :=
  match art with
  | .kasino | .onlineOderSportwettenPrivat => .nein
  | .onlineStaatlichBetriebenOderGeregelt | .sonstigesLandbasiert =>
      ergebnisUnd (vonOption geringesRisikoNachgewiesen) (vonOption kommissionBestaetigtArt7)

/-- Umsatzgrenze für Erstliga-Profifußballvereine nach Art. 5 Abs. 1 UAbs. 1:
    **weniger als `5.000.000 EUR`** (`500_000_000` Cent) in beiden vorangegangenen Kalenderjahren. -/
def fussballErstligaUmsatzGrenzeCentArt5 : Cent := 500_000_000

/-- **Art. 5 & Art. 7:** Ist ein Profifußballverein ausnahmefähig?
    * Höchste nationale Liga: nur wenn der Jahresumsatz in **beiden** vorangegangenen
      Kalenderjahren streng `< 5.000.000 EUR` lag, geringes Risiko nachgewiesen ist und die
      Kommission nach Art. 7 bestätigt.
    * Liga unterhalb der höchsten Liga: ohne Umsatzgrenze, bei nachgewiesenem geringem Risiko und
      Kommissionsbestätigung. -/
def fussballAusnahmeZulaessigArt5 (spieltInHoechsterLiga : Bool)
    (umsatzVorjahr1Cent umsatzVorjahr2Cent : Cent)
    (geringesRisikoNachgewiesen : Option Bool) (kommissionBestaetigtArt7 : Option Bool) :
    Ergebnis :=
  let umsatzKriterium : Bool :=
    !spieltInHoechsterLiga ||
    (umsatzVorjahr1Cent < fussballErstligaUmsatzGrenzeCentArt5 &&
     umsatzVorjahr2Cent < fussballErstligaUmsatzGrenzeCentArt5)
  if !umsatzKriterium then .nein
  else ergebnisUnd (vonOption geringesRisikoNachgewiesen) (vonOption kommissionBestaetigtArt7)

/-- Höchstgrenzen für gelegentliche Finanztätigkeiten nach Art. 6 Abs. 3 und 4:
    `1.000 EUR` (`100_000` Cent) pro Kunde und Transaktion sowie `5 %` des Gesamtumsatzes. -/
def finanzAusnahmeMaxTransaktionCentArt6Abs3 : Cent := 100_000
def finanzAusnahmeMaxUmsatzAnteilProzentArt6Abs4 : Nat := 5

/-- Sachverhalt zur Prüfung der Ausnahme für gelegentliche Finanztätigkeiten (Art. 6 Abs. 1–4). -/
structure FinanzAusnahmeFallArt6 where
  /-- Finanztransfers i. S. d. Art. 4 Nr. 22 PSD2 sind nach Art. 6 Abs. 1 stets ausgeschlossen! -/
  istFinanztransferPsd2 : Bool
  /-- National festgelegter Transaktions-Höchstwert pro Kunde (Art. 6 Abs. 3: darf `1.000 EUR`
      nicht übersteigen). -/
  maxTransaktionCent : Cent
  /-- Tatsächlicher Einzeltransaktionsbetrag pro Kunde in Cent (Art. 6 Abs. 3). -/
  einzelTransaktionCent : Cent
  /-- Tatsächliche Gesamtsumme potenziell verbundener Transaktionen pro Kunde in Cent (Art. 6 Abs. 3). -/
  verbundeneTransaktionenGesamtCent : Cent
  /-- Besteht eine Verbindung zwischen den Transaktionen (`none` → ehrlich `.offen`, falls erst
      die Gesamtsumme den nationalen Transaktionshöchstwert übersteigt)? -/
  transaktionenVerbunden : Option Bool := none
  /-- National festgelegte absolute Umsatzgrenze für die Finanztätigkeit nach Art. 6 Abs. 2
      (`none` → nationaler Schwellenwert nicht angegeben → ehrlich `.offen`). -/
  nationaleAbsoluteUmsatzGrenzeCent : Option Cent
  /-- Umsatz der Finanztätigkeit in Cent (Art. 6 Abs. 2 & 4). -/
  finanzUmsatzCent : Cent
  /-- Gesamtumsatz des Unternehmens in Cent (Art. 6 Abs. 4: exakte `5 %`-Prüfung ohne Division). -/
  gesamtUmsatzCent : Cent
  /-- Nebentätigkeit mit unmittelbarem Bezug zur Haupttätigkeit, nur für Hauptkunden, keine
      Ausschluss-Haupttätigkeit nach Art. 3 Nr. 3 Buchst. a–d oder g (Art. 6 Abs. 1 Buchst. d–f). -/
  nebenTaetigkeitUndKundenKriterienErfuellt : Bool
  geringesRisikoNachgewiesen : Option Bool
  kommissionBestaetigtArt7 : Option Bool
deriving DecidableEq, Repr

/-- **Art. 6 & Art. 7:** Darf die gelegentliche Finanztätigkeit ausgenommen werden?
    Prüft kumulativ:
    * keinen PSD2-Finanztransfer (Abs. 1), Nebentätigkeits- und Hauptkundenkriterien (Abs. 1 Buchst. d–f),
    * unionsrechtliche Obergrenze des nationalen Transaktionshöchstwerts `≤ 1.000 EUR` (Abs. 3),
    * Einhaltung der `5 %`-Grenze exakt divisionsfrei (`100 * finanzUmsatzCent ≤ 5 * gesamtUmsatzCent`,
      Abs. 4),
    * Einhaltung der nationalen absoluten Umsatzgrenze (`finanzUmsatzCent ≤ cap`, Abs. 2),
    * Einhaltung des nationalen Transaktionshöchstwerts für Einzel- und verbundene Transaktionen
      (Abs. 3),
    * nachweislich geringes Risiko (Abs. 1) und Kommissionsbestätigung nach Art. 7 Abs. 2. -/
def finanzAusnahmeZulaessigArt6 (f : FinanzAusnahmeFallArt6) : Ergebnis :=
  if f.istFinanztransferPsd2 then .nein
  else if !f.nebenTaetigkeitUndKundenKriterienErfuellt then .nein
  else if f.maxTransaktionCent > finanzAusnahmeMaxTransaktionCentArt6Abs3 then .nein
  else if f.gesamtUmsatzCent == 0 then .nein
  else if 100 * f.finanzUmsatzCent >
      finanzAusnahmeMaxUmsatzAnteilProzentArt6Abs4 * f.gesamtUmsatzCent then .nein
  else
    let absUmsatzOk : Ergebnis :=
      match f.nationaleAbsoluteUmsatzGrenzeCent with
      | none => .offen
      | some cap => vonBool (f.finanzUmsatzCent ≤ cap)
    let txOk : Ergebnis :=
      if f.einzelTransaktionCent > f.maxTransaktionCent then .nein
      else if f.verbundeneTransaktionenGesamtCent ≤ f.maxTransaktionCent then .ja
      else ergebnisNicht (vonOption f.transaktionenVerbunden)
    ergebnisUnd absUmsatzOk
      (ergebnisUnd txOk
        (ergebnisUnd (vonOption f.geringesRisikoNachgewiesen)
          (vonOption f.kommissionBestaetigtArt7)))

/-- Entscheidungsfrist der Kommission nach Art. 7 Abs. 2: **2 Monate**. -/
def kommissionsFristAusnahmeMonateArt7Abs2 : Nat := 2

/-! ## 2. Sorgfaltspflichten-Auslöser, Schwellenwerte & E-Geld-Befreiung (Art. 19–20) -/

/-- Art. 19 Abs. 1 Buchst. b: Allgemeine Schwelle für gelegentliche Transaktionen (**`10.000,00 EUR`**). -/
def schwelleGelegentlicheTransaktionAllgemeinCent : Cent := 1_000_000

/-- Art. 19 Abs. 4: Schwelle für gelegentliche Barzahlungen (Mindest-Identifizierung nach
    Art. 20 Abs. 1 Buchst. a: **`3.000,00 EUR`**). -/
def schwelleGelegentlicheBarzahlungCent : Cent := 300_000

/-- Art. 19 Abs. 2 & Abs. 3: Schwelle für gelegentliche Geldtransfers (Art. 19 Abs. 2) und
    gelegentliche Kryptowertetransaktionen von CASP (Art. 19 Abs. 3 Buchst. a: **`1.000,00 EUR`**). -/
def schwelleGelegentlicheKryptoUndGeldtransferCent : Cent := 100_000

/-- Art. 19 Abs. 5: Schwelle für Glücksspieldienste (**`2.000,00 EUR`**). -/
def schwelleGluecksspielCent : Cent := 200_000

/-- Art. 19 Abs. 7 Buchst. a: Höchstspeicherbetrag für nicht wiederaufladbares E-Geld mit
    möglicher CDD-Freistellung (**`150,00 EUR`**). -/
def grenzeEGeldBefreiungCent : Cent := 15_000

/-- Art der gelegentlichen Transaktion zur Schwellenbestimmung nach Art. 19 Abs. 1–5. -/
inductive TransaktionsArtArt19 where
  /-- Allgemeine gelegentliche Transaktion eines Verpflichteten (Art. 19 Abs. 1 Buchst. b:
      `≥ 10.000 EUR`). -/
  | allgemein
  /-- Gelegentlicher Geldtransfer nach Art. 3 Nr. 9 TFR II durch Kredit- oder Finanzinstitut ohne CASP
      (Art. 19 Abs. 2: `≥ 1.000 EUR`). -/
  | geldtransferKreditOderFinanzinstitut
  /-- Gelegentliche Transaktion eines CASP (Art. 19 Abs. 3: `≥ 1.000 EUR` volle CDD,
      `< 1.000 EUR` mind. Art. 20 Abs. 1 Buchst. a Kunden-ID!). -/
  | kryptoTransaktionCasp
  /-- Gelegentliche Barzahlung (Art. 19 Abs. 4: `≥ 3.000 EUR` mind. Art. 20 Abs. 1 Buchst. a,
      `≥ 10.000 EUR` volle CDD; UAbs. 2 Nichtanwendung bei nationaler Bar-Obergrenze `≤ 3.000 EUR`,
      außer Bank- oder ZDL-Räumlichkeiten nach Art. 80 Abs. 4 Buchst. b!). -/
  | barzahlung (nationaleBarObergrenzeBis3000 : Bool) (inBankRaeumlichkeitenArt80Abs4b : Bool)
  /-- Glücksspiel-Gewinn oder -Einsatz (Art. 19 Abs. 5: `≥ 2.000 EUR`). -/
  | gluecksspiel
deriving DecidableEq, Repr

/-- Erforderlicher Umfang der Sorgfaltsmaßnahmen gegenüber Kunden nach Art. 19–20. -/
inductive SorgfaltsUmfangArt19 where
  /-- Kein Schwellenwert und kein sonstiger Auslöser des Art. 19 erfüllt. -/
  | keinePflicht
  /-- Mindestens Feststellung und Überprüfung der Kundenidentität (Art. 20 Abs. 1 Buchst. a),
      z. B. CASP `< 1.000 EUR` (Art. 19 Abs. 3 Buchst. b) oder Barzahlung `3.000–9.999,99 EUR`
      (Art. 19 Abs. 4). -/
  | mindestensIdentifizierungArt20Abs1a
  /-- Volle Sorgfaltsmaßnahmen gegenüber Kunden (Art. 20 Abs. 1 Buchst. a–i). -/
  | volleSorgfaltArt20Abs1
  /-- Hängt von ungeklärter Verbindung mehrerer Teiltransaktionen ab (ehrlich offen). -/
  | offen
deriving DecidableEq, Repr

/-- Prüft, ob ein Betrag (Einzeltransaktion oder verbundene Transaktionen) mindestens die
    angegebene Schwelle `schwelleCent` erreicht (ehrlich dreiwertig bei unklarer Verbindung). -/
def erreichtSchwelleMitVerbindung (einzelCent verbundeneGesamtCent schwelleCent : Cent)
    (verbunden : Option Bool) : Ergebnis :=
  if einzelCent ≥ schwelleCent then .ja
  else if verbundeneGesamtCent < schwelleCent then .nein
  else vonOption verbunden

/-- Sachverhalt einer CDD-Auslöseprüfung nach Art. 19 Abs. 1–5. -/
structure SorgfaltsAusloeserFallArt19 where
  /-- Art. 19 Abs. 1 Buchst. a: Begründung einer Geschäftsbeziehung? -/
  geschaeftsbeziehungBegruendet : Bool := false
  /-- Art. 19 Abs. 1 Buchst. c: Gründung einer juristischen Person / Errichtung einer
      Rechtsvereinbarung / Eigentumsübertragung (Art. 3 Nr. 3 Buchst. a–c)? -/
  gruendungOderUebertragungArt19Abs1c : Bool := false
  /-- Art. 19 Abs. 1 Buchst. d: Verdacht auf Geldwäsche oder Terrorismusfinanzierung
      (sticht alle Schwellenwerte und Befreiungen!). -/
  verdachtGeldwaescheOderTerror : Bool := false
  /-- Art. 19 Abs. 1 Buchst. e–f: Zweifel an Echtheit/Angemessenheit bisheriger ID-Daten oder
      an Identität/Vertretungsbefugnis der handelnden Person? -/
  zweifelAnIdentitaetOderDaten : Bool := false
  /-- Art der gelegentlichen Transaktion. -/
  transaktionsArt : TransaktionsArtArt19 := .allgemein
  /-- Betrag der einzelnen Transaktion in Cent. -/
  einzelbetragCent : Cent := 0
  /-- Gesamtsumme mit etwaigen verbundenen Transaktionen in Cent. -/
  verbundeneGesamtCent : Cent := 0
  /-- Besteht eine Verbindung zwischen den Einzeltransaktionen (`none` als ehrlicher Default →
      `.offen`, sobald erst die Gesamtsumme die Schwelle erreicht)? -/
  verbunden : Option Bool := none
deriving DecidableEq, Repr

/-- **Art. 19 Abs. 1–5:** Bestimmt den unionsrechtlich geschuldeten Sorgfaltsumfang
    (inkl. verbundener Transaktionen und aller Sonder-Schwellenwerte `10.000 / 3.000 / 2.000 /
    1.000 EUR`). -/
def bestimmeSorgfaltsUmfangArt19 (f : SorgfaltsAusloeserFallArt19) : SorgfaltsUmfangArt19 :=
  if f.geschaeftsbeziehungBegruendet || f.gruendungOderUebertragungArt19Abs1c ||
     f.verdachtGeldwaescheOderTerror || f.zweifelAnIdentitaetOderDaten then
    .volleSorgfaltArt20Abs1
  else
    match f.transaktionsArt with
    | .allgemein =>
        match erreichtSchwelleMitVerbindung f.einzelbetragCent f.verbundeneGesamtCent
            schwelleGelegentlicheTransaktionAllgemeinCent f.verbunden with
        | .ja => .volleSorgfaltArt20Abs1
        | .nein => .keinePflicht
        | .offen => .offen
    | .geldtransferKreditOderFinanzinstitut =>
        match erreichtSchwelleMitVerbindung f.einzelbetragCent f.verbundeneGesamtCent
            schwelleGelegentlicheKryptoUndGeldtransferCent f.verbunden with
        | .ja => .volleSorgfaltArt20Abs1
        | .nein => .keinePflicht
        | .offen => .offen
    | .kryptoTransaktionCasp =>
        -- Art. 19 Abs. 3: ≥ 1.000 EUR volle CDD; < 1.000 EUR mind. Art. 20 Abs. 1 Buchst. a!
        match erreichtSchwelleMitVerbindung f.einzelbetragCent f.verbundeneGesamtCent
            schwelleGelegentlicheKryptoUndGeldtransferCent f.verbunden with
        | .ja => .volleSorgfaltArt20Abs1
        | .nein => .mindestensIdentifizierungArt20Abs1a
        | .offen => .offen
    | .barzahlung natGrenzeBis3000 inBank =>
        let voll := erreichtSchwelleMitVerbindung f.einzelbetragCent f.verbundeneGesamtCent
            schwelleGelegentlicheTransaktionAllgemeinCent f.verbunden
        match voll with
        | .ja => .volleSorgfaltArt20Abs1
        | .offen => .offen
        | .nein =>
            -- Art. 19 Abs. 4 UAbs. 2: Bei nationaler Bar-Obergrenze ≤ 3.000 EUR greift Abs. 4
            -- nur in Fällen des Art. 80 Abs. 4 Buchst. b (Bank-/ZDL-Räumlichkeiten).
            if natGrenzeBis3000 && !inBank then .keinePflicht
            else
              match erreichtSchwelleMitVerbindung f.einzelbetragCent f.verbundeneGesamtCent
                  schwelleGelegentlicheBarzahlungCent f.verbunden with
              | .ja => .mindestensIdentifizierungArt20Abs1a
              | .nein => .keinePflicht
              | .offen => .offen
    | .gluecksspiel =>
        match erreichtSchwelleMitVerbindung f.einzelbetragCent f.verbundeneGesamtCent
            schwelleGluecksspielCent f.verbunden with
        | .ja => .volleSorgfaltArt20Abs1
        | .nein => .keinePflicht
        | .offen => .offen

/-- Sachverhalt zur E-Geld-CDD-Freistellung nach Art. 19 Abs. 7 (nur für Art. 20 Abs. 1 Buchst. a–c,
    nicht bei Verdacht nach Art. 19 Abs. 1 Buchst. d!). -/
structure EGeldBefreiungFallArt19Abs7 where
  /-- Verdacht auf Geldwäsche/Terrorismusfinanzierung (Art. 19 Abs. 1 Buchst. d schließt jede
      Befreiung aus!). -/
  verdachtBesteht : Bool
  /-- Buchst. a Alt. 1: Zahlungsinstrument ist **nicht** wiederaufladbar. -/
  nichtWiederaufladbar : Bool
  /-- Buchst. a Alt. 2: Elektronisch gespeicherter Betrag in Cent (`≤ 15.000` = `150,00 EUR`). -/
  gespeicherterBetragCent : Cent
  /-- Buchst. b: Ausschließlich für Erwerb von Gütern/Dienstleistungen beim Emittenten oder in
      einem Dienstleisternetz verwendbar. -/
  nurGeschlossenesNetzOderEmittent : Bool
  /-- Buchst. c: Nicht an Zahlungskonto gebunden und kein Tausch gegen Bargeld oder Kryptowerte. -/
  keinZahlungskontoUndKeinBarKryptoTausch : Bool
  /-- Buchst. d: Ausreichende Transaktions- und Geschäftsbeziehungsüberwachung durch den Emittenten. -/
  ausreichendeUeberwachungEmittent : Bool
  /-- Nachweislich geringes Risiko und tatsächliche Freistellung durch den Aufseher („können …
      freistellen“ → ohne Bestätigung ehrlich `.offen`). -/
  aufseherHatFreigestelltBeiGeringemRisiko : Option Bool
deriving DecidableEq, Repr

/-- **Art. 19 Abs. 7:** Darf der Verpflichtete für das E-Geld-Instrument von Art. 20 Abs. 1
    Buchst. a, b und c freigestellt sein? -/
def egeldCddFreistellungZulaessigArt19Abs7 (e : EGeldBefreiungFallArt19Abs7) : Ergebnis :=
  if e.verdachtBesteht then .nein
  else if !e.nichtWiederaufladbar then .nein
  else if e.gespeicherterBetragCent > grenzeEGeldBefreiungCent then .nein
  else if !e.nurGeschlossenesNetzOderEmittent then .nein
  else if !e.keinZahlungskontoUndKeinBarKryptoTausch then .nein
  else if !e.ausreichendeUeberwachungEmittent then .nein
  else vonOption e.aufseherHatFreigestelltBeiGeringemRisiko

/-! ## 3. Vereinfachte & verstärkte CDD, PEPs, Hochrisiko-Drittländer, Art. 37/40 & Art. 21 -/

/-- Art. 33 Abs. 1 Buchst. a: Höchstdauer des Aufschubs der Identitätsüberprüfung bei
    vereinfachten Sorgfaltsmaßnahmen nach Begründung der Geschäftsbeziehung: **60 Tage**. -/
def vereinfachteCddUeberpruefungsAufschubMaxTageArt33 : Nat := 60

/-- Ausschlussgründe für vereinfachte Sorgfaltsmaßnahmen nach **Art. 33 Abs. 5 Buchst. a–e**
    (zwingendes Absehen, insbesondere bei Verdacht auf Geldwäsche oder Terrorismusfinanzierung
    nach Buchst. d oder Sanktionsumgehungsverdacht nach Buchst. e). -/
structure AusschlussVereinfachteCddArt33Abs5 where
  /-- Buchst. a: Zweifel an Richtigkeit oder Unstimmigkeiten bei Identifizierungsangaben. -/
  zweifelOderUnstimmigkeitenBuchstA : Bool := false
  /-- Buchst. b–c: Geringeres Risiko nicht mehr gegeben oder durch Überwachung ausgeschlossen. -/
  geringeresRisikoEntfallenBuchstBC : Bool := false
  /-- Buchst. d: Verdacht auf Geldwäsche oder Terrorismusfinanzierung. -/
  verdachtGeldwaescheOderTerrorBuchstD : Bool := false
  /-- Buchst. e: Verdacht auf Umgehung/Entziehung gezielter finanzieller Sanktionen. -/
  verdachtSanktionsumgehungBuchstE : Bool := false
deriving DecidableEq, Repr

/-- Liegt mindestens ein Ausschlussgrund des Art. 33 Abs. 5 Buchst. a–e vor? -/
def ausschlussgrundVereinfachteCddArt33Abs5Vorliegt (a : AusschlussVereinfachteCddArt33Abs5) :
    Bool :=
  a.zweifelOderUnstimmigkeitenBuchstA ||
  a.geringeresRisikoEntfallenBuchstBC ||
  a.verdachtGeldwaescheOderTerrorBuchstD ||
  a.verdachtSanktionsumgehungBuchstE

/-- Ist der Aufschub der Identitätsüberprüfung bei vereinfachten Sorgfaltsmaßnahmen nach
    Art. 33 Abs. 1 Buchst. a i. V. m. Abs. 5 zulässig?
    Sobald ein Ausschlussgrund nach Abs. 5 Buchst. a–e (insbesondere ein Verdacht nach Buchst. d)
    vorliegt oder `60` Tage überschritten sind, ist der Aufschub zwingend unzulässig (`.nein`). -/
def vereinfachteCddAufschubZulaessigArt33 (geringesRisiko : Ergebnis) (tageSeitBegruendung : Nat)
    (ausschlussArt33Abs5 : AusschlussVereinfachteCddArt33Abs5) : Ergebnis :=
  if ausschlussgrundVereinfachteCddArt33Abs5Vorliegt ausschlussArt33Abs5 then .nein
  else if tageSeitBegruendung > vereinfachteCddUeberpruefungsAufschubMaxTageArt33 then .nein
  else geringesRisiko

/-- Art. 34 Abs. 5: Schwellenwerte für zwingende zusätzliche verstärkte Sorgfaltsmaßnahmen bei
    personalisierten Dienstleistungen für sehr vermögende Kunden (UHNW):
    `5.000.000 EUR` verwaltetes Vermögen UND `50.000.000 EUR` Gesamtvermögen ohne Privatwohnsitz. -/
def schwelleUhnwVerwaltetCentArt34Abs5 : Cent := 500_000_000
def schwelleUhnwGesamtvermoegenCentArt34Abs5 : Cent := 5_000_000_000

/-- Auslegungslesart zum deutschen Redaktionsfehler in **Art. 34 Abs. 5 UAbs. 1**:
    - `absatz4_EN_FR_Korrekt`: Verbindlicher Verweis auf Art. 34 **Absatz 4** (EN „paragraph 4“,
      FR „paragraphe 4“), also allgemeine verstärkte Sorgfaltsmaßnahmen.
    - `artikel4_DE_WortlautFehler`: Wörtlicher deutscher Fehlverweis „gemäß **Artikel 4**“
      (Glücksspielausnahmen — offensichtliches Übersetzungsversehen ohne materielle Wirkung auf
      die Bestimmbarkeit der Zusatzpflichten Buchst. a–c). -/
inductive LesartArt34Abs5Verweis where
  | absatz4_EN_FR_Korrekt
  | artikel4_DE_WortlautFehler
deriving DecidableEq, Repr

/-- Zielnorm des Verweises in Art. 34 Abs. 5 UAbs. 1 je nach Sprachlesart. -/
inductive VerweisZielArt34Abs5 where
  /-- EN „paragraph 4“ / FR „paragraphe 4“: Art. 34 Abs. 4 (allgemeine verstärkte CDD). -/
  | art34Abs4VerstaerkteCdd
  /-- Wörtlicher DE-Fehlverweis „gemäß Artikel 4“: Art. 4 AMLR (Glücksspielausnahmen — sachfremd). -/
  | art4GluecksspielAusnahmenFehlverweis
deriving DecidableEq, Repr

/-- Löst das Verweisziel in Art. 34 Abs. 5 UAbs. 1 nach der gewählten Sprachlesart auf. -/
def verweisZielArt34Abs5 : LesartArt34Abs5Verweis → VerweisZielArt34Abs5
  | .absatz4_EN_FR_Korrekt => .art34Abs4VerstaerkteCdd
  | .artikel4_DE_WortlautFehler => .art4GluecksspielAusnahmenFehlverweis

/-- Strukturiertes Ergebnis der UHNW-Prüfung nach Art. 34 Abs. 5: trennt die materiellen
    Zusatzpflichten nach Buchst. a–c (unter beiden Sprachlesarten identisch bestimmbar) vom
    wörtlichen Ziel des vorangestellten Verweises („Absatz 4“ vs. „Artikel 4“). -/
structure UhnwPruefungErgebnisArt34Abs5 where
  zusatzPflichtenBuchstACGreifen : Bool
  basisVerweisZiel : VerweisZielArt34Abs5
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung von **Art. 34 Abs. 1, 2 und 4** sowie Art. 29–31, 36–46 (trennt den
    Transaktions-Prüfungstatbestand des **Art. 34 Abs. 2** sauber vom Tatbestand der verstärkten
    Sorgfaltsmaßnahmen nach **Art. 34 Abs. 1 und 4**!). -/
structure VerstaerkteCddFall where
  /-- Hochrisiko-Drittland nach Art. 29, 30 oder 31 (Art. 34 Abs. 1)? -/
  hochrisikoDrittlandArt29Bis31 : Bool := false
  /-- Sonstiger Katalogfall der Art. 36–41, 43–44 oder 46 (Art. 34 Abs. 1)? -/
  sonstigerKatalogfallArt36Bis46 : Bool := false
  /-- Komplexe, ungewöhnlich hohe, ungewöhnlichem Muster folgende oder wirtschaftlich
      zwecklose Transaktion (**Art. 34 Abs. 2** — löst zunächst die gezielte Prüfung von Herkunft,
      Bestimmung und Zweck aus, nicht automatisch ohne Weiteres die volle Rechtsfolge des Abs. 1/4!). -/
  auffaelligeTransaktionArt34Abs2 : Bool := false
  /-- Aktuelle politisch exponierte Person (Art. 42) oder Familienmitglied / nahestehende Person
      (Art. 46)? -/
  istAktuellePep : Bool := false
  /-- Ehemalige PEP (Art. 45): Monate seit Ende des wichtigen öffentlichen Amtes (`none`, falls
      keine ehemalige PEP). Mindestens `12` Monate zwingend verstärkte Maßnahmen! -/
  monateSeitPepAmtsende : Option Nat := none
  /-- Fortbestehendes PEP-Risiko nach Ablauf von 12 Monaten (Art. 45 Abs. 1–2). -/
  pepRisikoBestehtFortNach12Monaten : Option Bool := some false
  /-- Sonstiges im Einzelfall ermitteltes erhöhtes Risiko (Art. 20 Abs. 2 UAbs. 2 / Art. 34 Abs. 1). -/
  sonstigesErhoehtesRisiko : Ergebnis := .nein
deriving DecidableEq, Repr

/-- Art. 45 Abs. 2: Mindest-Nachlaufzeit für verstärkte Maßnahmen bei ehemaligen PEPs: **12 Monate**. -/
def pepNachlaufMindestMonateArt45 : Nat := 12

/-- Löst der Sachverhalt zwingend die **verstärkten Sorgfaltsmaßnahmen** nach **Art. 34 Abs. 1 und 4**
    (Art. 29–31, 36–46, Art. 42, Art. 45 oder sonstiges erhöhtes Risiko nach Art. 20 Abs. 2 UAbs. 2)
    aus? Eine bloße Transaktionsauffälligkeit nach Art. 34 Abs. 2 allein genügt ohne erhöhtes
    Risiko / Abs.-1-Tatbestand hierfür **nicht** (löst stattdessen die gezielte Herkunfts-,
    Bestimmungs- und Zweckprüfung nach Art. 34 Abs. 2 aus). -/
def verstaerkteCddErforderlich (f : VerstaerkteCddFall) : Ergebnis :=
  if f.hochrisikoDrittlandArt29Bis31 || f.sonstigerKatalogfallArt36Bis46 || f.istAktuellePep then
    .ja
  else
    let ehemPepPflicht : Ergebnis :=
      match f.monateSeitPepAmtsende with
      | none => .nein
      | some m =>
          if m < pepNachlaufMindestMonateArt45 then .ja
          else vonOption f.pepRisikoBestehtFortNach12Monaten
    ergebnisOder ehemPepPflicht f.sonstigesErhoehtesRisiko

/-- Löst der Sachverhalt die gezielte Prüfung von Herkunft, Bestimmung und Zweck der Transaktion
    nach **Art. 34 Abs. 2** aus? -/
def transaktionsPruefungArt34Abs2Erforderlich (f : VerstaerkteCddFall) : Bool :=
  f.auffaelligeTransaktionArt34Abs2

/-- Differenzierte Rechtsfolge des **Art. 34 Abs. 1, 2 und 4** (trennt die gezielte
    Transaktionsprüfung des Abs. 2 sauber von verstärkten Sorgfaltsmaßnahmen nach Abs. 1 und 4). -/
inductive RechtsfolgeArt34 where
  | keineVerstaerkteMassnahme
  | nurPruefungHerkunftBestimmungZweckArt34Abs2
  | verstaerkteCddArt34Abs1Und4
  | verstaerkteCddUndTransaktionsPruefungArt34Abs1Bis4
  | offenVerstaerkteCddMitTransaktionsPruefungArt34Abs2
  | offen
deriving DecidableEq, Repr

/-- Bestimmt die präzise Rechtsfolge nach Art. 34 Abs. 1, 2 und 4. -/
def bestimmeRechtsfolgeArt34 (f : VerstaerkteCddFall) : RechtsfolgeArt34 :=
  match verstaerkteCddErforderlich f, f.auffaelligeTransaktionArt34Abs2 with
  | .nein, false => .keineVerstaerkteMassnahme
  | .nein, true => .nurPruefungHerkunftBestimmungZweckArt34Abs2
  | .ja, false => .verstaerkteCddArt34Abs1Und4
  | .ja, true => .verstaerkteCddUndTransaktionsPruefungArt34Abs1Bis4
  | .offen, true => .offenVerstaerkteCddMitTransaktionsPruefungArt34Abs2
  | .offen, false => .offen

/-- **Art. 34 Abs. 5:** Prüft die zwingenden UHNW-Zusatzpflichten (Buchst. a–c) bei erhöhtem
    Risiko, personalisierten Dienstleistungen durch Kredit- oder Finanzinstitut oder TCSP,
    verwaltetem Vermögen `≥ 5.000.000 EUR` und Gesamtvermögen ohne Privatwohnsitz `≥ 50.000.000 EUR`,
    und weist zugleich das Verweisziel der gewählten Sprachlesart (`LesartArt34Abs5Verweis`) aus. -/
def uhnwZusatzPflichtArt34Abs5 (l : LesartArt34Abs5Verweis)
    (erhoehtesRisiko : Bool) (istKreditFinanzOderTcsp : Bool)
    (personalisierteDienstleistung : Bool)
    (verwalteteVermoegenswerteCent gesamtvermoegenOhnePrivatwohnsitzCent : Cent) :
    UhnwPruefungErgebnisArt34Abs5 :=
  { zusatzPflichtenBuchstACGreifen :=
      erhoehtesRisiko && istKreditFinanzOderTcsp && personalisierteDienstleistung &&
      decide (verwalteteVermoegenswerteCent ≥ schwelleUhnwVerwaltetCentArt34Abs5) &&
      decide (gesamtvermoegenOhnePrivatwohnsitzCent ≥ schwelleUhnwGesamtvermoegenCentArt34Abs5)
  , basisVerweisZiel := verweisZielArt34Abs5 l }

/-- **Art. 42 Abs. 1:** Erfüllt der Verpflichtete die drei kumulativen PEP-Pflichten
    (Führungsebenen-Einverständnis vorab, Herkunft von Vermögen & Geldern, verstärkte
    fortlaufende Überwachung)? -/
def pepPflichtenErfuelltArt42Abs1 (einverstaendnisFuehrungsebeneVorab : Bool)
    (herkunftVermoegenUndGelderBestimmt : Ergebnis)
    (verstaerkteFortlaufendeUeberwachung : Bool) : Ergebnis :=
  if !einverstaendnisFuehrungsebeneVorab || !verstaerkteFortlaufendeUeberwachung then .nein
  else herkunftVermoegenUndGelderBestimmt

/-- **Art. 37 Abs. 1:** Spezifische verstärkte Sorgfaltsmaßnahmen eines CASP bei
    grenzüberschreitenden Korrespondenzbeziehungen mit einer **Drittlands-Respondenzeinrichtung**
    (kumulative Voraussetzungen a–e sowie bei Durchlaufkonten zusätzlich f). -/
structure CaspKorrespondenzPruefungArt37 where
  respondenzInDrittland : Bool
  zulassungOderEintragungFestgestellt : Bool
  geschaeftsartRufAufsichtBewertet : Bool
  amlKontrollenBewertet : Bool
  einverstaendnisFuehrungsebeneVorab : Bool
  verantwortlichkeitenDokumentiert : Bool
  durchlaufkontenVorhanden : Bool
  durchlaufkontenCddVergewissert : Bool
deriving DecidableEq, Repr

/-- Genügt die CASP-Korrespondenzbeziehung den spezifischen Anforderungen des Art. 37 Abs. 1? -/
def caspKorrespondenzKonformArt37 (c : CaspKorrespondenzPruefungArt37) : Bool :=
  if !c.respondenzInDrittland then true
  else
    c.zulassungOderEintragungFestgestellt &&
    c.geschaeftsartRufAufsichtBewertet &&
    c.amlKontrollenBewertet &&
    c.einverstaendnisFuehrungsebeneVorab &&
    c.verantwortlichkeitenDokumentiert &&
    (!c.durchlaufkontenVorhanden || c.durchlaufkontenCddVergewissert)

/-- **Art. 40 Abs. 1:** Risikominderung eines CASP bei Transaktionen mit einer **selbst gehosteten
    Adresse** (gilt **ab `0 EUR`** ohne Betragsschwelle!): Risikoermittlung und -bewertung, interne
    Kontrollen und mindestens eine der vier Maßnahmen Buchst. a–d (Angemessenheit als `Ergebnis`). -/
structure SelbstGehosteteAdressePruefungArt40 where
  risikoErmitteltUndBewertet : Bool
  interneStrategienUndKontrollenVorhanden : Bool
  /-- Mindestens eine Maßnahme nach Art. 40 Abs. 1 UAbs. 2 Buchst. a, b, c oder d ergriffen? -/
  mindestensEineMassnahmeArt40Abs1Ergriffen : Bool
  /-- Ist die gewählte Maßnahme dem ermittelten Risiko angemessen (Wertung → im Zweifel `.offen`)? -/
  massnahmeRisikoangemessen : Ergebnis
deriving DecidableEq, Repr

/-- Genügt der CASP den Pflichten des Art. 40 Abs. 1 für einen Transfer mit einer selbst gehosteten
    Adresse (unabhängig vom Transferbetrag `betragCent`)? -/
def selbstGehosteteAdresseKonformArt40 (p : SelbstGehosteteAdressePruefungArt40)
    (_betragCent : Cent) : Ergebnis :=
  if !(p.risikoErmitteltUndBewertet && p.interneStrategienUndKontrollenVorhanden &&
       p.mindestensEineMassnahmeArt40Abs1Ergriffen) then .nein
  else p.massnahmeRisikoangemessen

/-- **Art. 21 Abs. 1–2:** Rechtsfolge bei Unmöglichkeit, die nach Art. 20 Abs. 1 vorgeschriebenen
    Sorgfaltsmaßnahmen durchzuführen. -/
inductive RechtsfolgeUnmoeglichkeitArt21 where
  /-- Art. 21 Abs. 1 UAbs. 1: Zwingendes Absehen von Transaktion/Begründung bzw. Beendigung der
      Geschäftsbeziehung sowie Prüfung einer Verdachtsmeldung nach Art. 69. -/
  | absehenBeendenUndVerdachtsmeldungPruefen
  /-- Art. 21 Abs. 1 UAbs. 4 (Lebensversicherungsverträge): Soweit als Alternative zur Beendigung
      erforderlich, Sperre aller Transaktionen für den Kunden einschließlich Auszahlungen an
      Begünstigte bis den CDD-Anforderungen des Art. 20 Abs. 1 entsprochen ist (neben Prüfung
      einer Verdachtsmeldung nach Art. 69). -/
  | lebensversicherungTransaktionsUndAuszahlungssperreBisCddArt21Abs1UAbs4
  /-- Art. 21 Abs. 1 UAbs. 4: Lebensversicherungsvertrag, aber Erforderlichkeit der alternativen
      Sperre gegenüber einer Beendigung noch nicht geklärt (`none` → ehrlich offen). -/
  | offenLebensversicherungAlternativePruefen
  /-- Art. 21 Abs. 2 UAbs. 1: Befreiung für Rechts- und Steuerberufe bei Rechtslagenbeurteilung oder
      Gerichtsvertretung und -verteidigung (sofern keine Beteiligung/Missbrauch nach UAbs. 2!). -/
  | berufsrechtsPrivilegArt21Abs2
  /-- Art. 20 Abs. 1 konnte erfüllt werden: keine Abbruchpflicht nach Art. 21 Abs. 1. -/
  | cddErfuelltKeinAbbruch
deriving DecidableEq, Repr

/-- Bestimmt die Rechtsfolge nach Art. 21 Abs. 1 (einschließlich UAbs. 4 für
    Lebensversicherungsverträge) und Abs. 2. -/
def pruefeUnmoeglichkeitCddArt21 (cddErfuellt : Bool)
    (istPrivilegierterRechtsSteuerBerufBeiRechtsberatungOderProzess : Bool)
    (beteiligungOderMissbrauchArt21Abs2UAbs2 : Bool)
    (istLebensversicherungsvertrag : Bool)
    (alternativeZurBeendigungErforderlich : Option Bool) : RechtsfolgeUnmoeglichkeitArt21 :=
  if cddErfuellt then .cddErfuelltKeinAbbruch
  else if istPrivilegierterRechtsSteuerBerufBeiRechtsberatungOderProzess &&
      !beteiligungOderMissbrauchArt21Abs2UAbs2 then
    .berufsrechtsPrivilegArt21Abs2
  else if istLebensversicherungsvertrag then
    match alternativeZurBeendigungErforderlich with
    | some true => .lebensversicherungTransaktionsUndAuszahlungssperreBisCddArt21Abs1UAbs4
    | some false => .absehenBeendenUndVerdachtsmeldungPruefen
    | none => .offenLebensversicherungAlternativePruefen
  else
    .absehenBeendenUndVerdachtsmeldungPruefen

/-- Konkreter Vorgang nach Art. 21 Abs. 1 für die Aufzeichnungspflicht nach Art. 21 Abs. 3 UAbs. 2. -/
inductive VorgangArt21Abs3UAbs2 where
  /-- Verweigerung der Aufnahme einer Geschäftsbeziehung. -/
  | aufnahmeVerweigert
  /-- Beendigung einer bestehenden Geschäftsbeziehung wegen CDD-Unmöglichkeit. -/
  | geschaeftsbeziehungBeendet
  /-- Anwendung alternativer Maßnahmen nach Art. 21 Abs. 1 (z. B. Lebensversicherung UAbs. 4). -/
  | alternativeMassnahmeAngewandt
deriving DecidableEq, Repr

/-- **Sprachfassungs-Lesarten zu Art. 21 Abs. 3 UAbs. 2 (DE/FR vs. EN & ErwG 75):**
    - `enUndErwg75`: Maßgebliche englische Fassung („refuse to enter into a business relationship,
      terminate a business relationship or apply alternative measures“) und ErwG 75 DE — alle drei
      Fälle unterliegen der Dokumentationspflicht!
    - `deWortlautVerweigern`: Wörtlicher deutscher Normtext („die Aufnahme …, die Beendigung …
      oder alternative Maßnahmen … verweigern“) — erfasst nach dem strengen Wortlaut weder die
      tatsächliche Beendigung noch die Anwendung alternativer Maßnahmen!
    - `frWortlautGemischt`: Französischer Normtext („refusent de nouer … ou de mettre un terme … ou
      appliquent des mesures de substitution“) — erfasst Aufnahmeverweigerung und Anwendung
      alternativer Maßnahmen, invertiert aber die Beendigung! -/
inductive LesartArt21Abs3UAbs2 where
  | enUndErwg75
  | deWortlautVerweigern
  | frWortlautGemischt
deriving DecidableEq, Repr

/-- Löst der Vorgang nach der jeweiligen Sprachfassung von Art. 21 Abs. 3 UAbs. 2 wörtlich die
    Dokumentationspflicht aus? -/
def dokumentationspflichtWortlautArt21Abs3UAbs2 (l : LesartArt21Abs3UAbs2) :
    VorgangArt21Abs3UAbs2 → Bool
  | .aufnahmeVerweigert => true
  | .geschaeftsbeziehungBeendet =>
      match l with
      | .enUndErwg75 => true
      | .deWortlautVerweigern | .frWortlautGemischt => false
  | .alternativeMassnahmeAngewandt =>
      match l with
      | .enUndErwg75 | .frWortlautGemischt => true
      | .deWortlautVerweigern => false

/-! ## 4. Formale Beweise, Schwellen-Kanten & Sprachdivergenzen -/

/-- **Beidseitige Stichtagskanten nach Art. 90 UAbs. 2:**
    Allgemeiner Geltungsbeginn `10. 7. 2027` (`20270709` vs. `20270710`) und aufgeschobener
    Geltungsbeginn `10. 7. 2029` (`20290709` vs. `20290710`) für Fußballvermittler und
    Profifußballvereine (exakt zweijähriger Aufschub). -/
theorem art90_stichtags_kanten_allgemein_und_fussball :
    amlrZeitlichAnwendbarFuerAkteur .kreditinstitut 20270709 = false ∧
    amlrZeitlichAnwendbarFuerAkteur .kreditinstitut 20270710 = true ∧
    amlrZeitlichAnwendbarFuerAkteur .fussballvermittler 20270710 = false ∧
    amlrZeitlichAnwendbarFuerAkteur .fussballvermittler 20290709 = false ∧
    amlrZeitlichAnwendbarFuerAkteur .fussballvermittler 20290710 = true ∧
    amlrZeitlichAnwendbarFuerAkteur (.profifussballverein .spielertransfer) 20290709 = false ∧
    amlrZeitlichAnwendbarFuerAkteur (.profifussballverein .spielertransfer) 20290710 = true := by
  decide

/-- **Beidseitige Cent-Kanten aller fünf CDD-Schwellenwerte des Art. 19:**
    1. Allgemein (`Art. 19 Abs. 1 Buchst. b`): `9.999,99 EUR` vs. `10.000,00 EUR`.
    2. Barzahlung (`Art. 19 Abs. 4`): `2.999,99 EUR` vs. `3.000,00 EUR` (Identifizierung) vs.
       `10.000,00 EUR` (volle CDD).
    3. CASP-Krypto (`Art. 19 Abs. 3`): `999,99 EUR` (mind. Art. 20(1)(a), niemals `.keinePflicht`!)
       vs. `1.000,00 EUR` (volle CDD).
    4. Glücksspiel (`Art. 19 Abs. 5`): `1.999,99 EUR` vs. `2.000,00 EUR`.
    5. Nicht wiederaufladbares E-Geld (`Art. 19 Abs. 7`): `150,00 EUR` vs. `150,01 EUR`. -/
theorem art19_alle_fuenf_schwellenkanten :
    bestimmeSorgfaltsUmfangArt19
      { transaktionsArt := .allgemein, einzelbetragCent := 999_999, verbundeneGesamtCent := 999_999 }
      = .keinePflicht ∧
    bestimmeSorgfaltsUmfangArt19
      { transaktionsArt := .allgemein, einzelbetragCent := 1_000_000, verbundeneGesamtCent := 1_000_000 }
      = .volleSorgfaltArt20Abs1 ∧
    bestimmeSorgfaltsUmfangArt19
      { transaktionsArt := .barzahlung false false, einzelbetragCent := 299_999, verbundeneGesamtCent := 299_999 }
      = .keinePflicht ∧
    bestimmeSorgfaltsUmfangArt19
      { transaktionsArt := .barzahlung false false, einzelbetragCent := 300_000, verbundeneGesamtCent := 300_000 }
      = .mindestensIdentifizierungArt20Abs1a ∧
    bestimmeSorgfaltsUmfangArt19
      { transaktionsArt := .kryptoTransaktionCasp, einzelbetragCent := 99_999, verbundeneGesamtCent := 99_999 }
      = .mindestensIdentifizierungArt20Abs1a ∧
    bestimmeSorgfaltsUmfangArt19
      { transaktionsArt := .kryptoTransaktionCasp, einzelbetragCent := 100_000, verbundeneGesamtCent := 100_000 }
      = .volleSorgfaltArt20Abs1 ∧
    bestimmeSorgfaltsUmfangArt19
      { transaktionsArt := .gluecksspiel, einzelbetragCent := 199_999, verbundeneGesamtCent := 199_999 }
      = .keinePflicht ∧
    bestimmeSorgfaltsUmfangArt19
      { transaktionsArt := .gluecksspiel, einzelbetragCent := 200_000, verbundeneGesamtCent := 200_000 }
      = .volleSorgfaltArt20Abs1 ∧
    egeldCddFreistellungZulaessigArt19Abs7
      { verdachtBesteht := false, nichtWiederaufladbar := true, gespeicherterBetragCent := 15_000,
        nurGeschlossenesNetzOderEmittent := true, keinZahlungskontoUndKeinBarKryptoTausch := true,
        ausreichendeUeberwachungEmittent := true,
        aufseherHatFreigestelltBeiGeringemRisiko := some true } = .ja ∧
    egeldCddFreistellungZulaessigArt19Abs7
      { verdachtBesteht := false, nichtWiederaufladbar := true, gespeicherterBetragCent := 15_001,
        nurGeschlossenesNetzOderEmittent := true, keinZahlungskontoUndKeinBarKryptoTausch := true,
        ausreichendeUeberwachungEmittent := true,
        aufseherHatFreigestelltBeiGeringemRisiko := some true } = .nein := by
  decide

/-- **CASP-Null-Bagatelle (Art. 19 Abs. 3):** Bei jeder gelegentlichen Kryptowertetransaktion
    eines CASP — selbst bei `1 Cent` (`einzelbetragCent = 1`) — ergibt sich niemals `.keinePflicht`. -/
theorem art19_abs3_casp_niemals_ohne_sorgfaltspflicht (einzel gesamt : Cent)
    (verb : Option Bool) :
    bestimmeSorgfaltsUmfangArt19
      { transaktionsArt := .kryptoTransaktionCasp,
        einzelbetragCent := einzel,
        verbundeneGesamtCent := gesamt,
        verbunden := verb } ≠ .keinePflicht := by
  unfold bestimmeSorgfaltsUmfangArt19
  simp only [Bool.false_or]
  cases h : erreichtSchwelleMitVerbindung einzel gesamt
      schwelleGelegentlicheKryptoUndGeldtransferCent verb <;> simp

/-- **Verbundene Transaktionen (Art. 19 Abs. 1 Buchst. b):** Zwei Teiltransaktionen von je
    `5.000,00 EUR` (`10.000,00 EUR` gesamt) lösen bei bejahter Verbindung volle CDD, bei
    verneinter Verbindung keine CDD und bei ungeklärter Verbindung ehrlich `.offen` aus. -/
theorem art19_verbundene_transaktionen_dreiwertig :
    bestimmeSorgfaltsUmfangArt19
      { transaktionsArt := .allgemein, einzelbetragCent := 500_000,
        verbundeneGesamtCent := 1_000_000, verbunden := some true } = .volleSorgfaltArt20Abs1 ∧
    bestimmeSorgfaltsUmfangArt19
      { transaktionsArt := .allgemein, einzelbetragCent := 500_000,
        verbundeneGesamtCent := 1_000_000, verbunden := some false } = .keinePflicht ∧
    bestimmeSorgfaltsUmfangArt19
      { transaktionsArt := .allgemein, einzelbetragCent := 500_000,
        verbundeneGesamtCent := 1_000_000, verbunden := none } = .offen := by
  decide

/-- **Verdachtsvorrang (Art. 19 Abs. 1 Buchst. d):** Besteht ein Geldwäsche- oder
    Terrorismusfinanzierungsverdacht, greift unabhängig von jedem Betrag und jeder Transaktionsart
    stets die volle CDD-Pflicht, und eine E-Geld-Befreiung nach Art. 19 Abs. 7 ist ausgeschlossen. -/
theorem art19_verdacht_bricht_alle_schwellen (f : SorgfaltsAusloeserFallArt19)
    (hv : f.verdachtGeldwaescheOderTerror = true) :
    bestimmeSorgfaltsUmfangArt19 f = .volleSorgfaltArt20Abs1 := by
  unfold bestimmeSorgfaltsUmfangArt19
  simp [hv]

/-- **Dreiseitige Sprachdivergenz in Art. 21 Abs. 3 UAbs. 2 (DE vs. FR vs. EN/ErwG 75):**
    Bei tatsächlicher Beendigung einer Geschäftsbeziehung divergieren DE und FR vom englischen
    Normtext (und ErwG 75 DE); bei Anwendung alternativer Maßnahmen weicht allein DE von sowohl
    EN als auch FR ab! -/
theorem art21_abs3_uabs2_sprachdivergenz_de_fr_en :
    dokumentationspflichtWortlautArt21Abs3UAbs2 .enUndErwg75 .geschaeftsbeziehungBeendet = true ∧
    dokumentationspflichtWortlautArt21Abs3UAbs2 .deWortlautVerweigern .geschaeftsbeziehungBeendet = false ∧
    dokumentationspflichtWortlautArt21Abs3UAbs2 .frWortlautGemischt .geschaeftsbeziehungBeendet = false ∧
    dokumentationspflichtWortlautArt21Abs3UAbs2 .enUndErwg75 .alternativeMassnahmeAngewandt = true ∧
    dokumentationspflichtWortlautArt21Abs3UAbs2 .frWortlautGemischt .alternativeMassnahmeAngewandt = true ∧
    dokumentationspflichtWortlautArt21Abs3UAbs2 .deWortlautVerweigern .alternativeMassnahmeAngewandt = false := by
  decide

/-- **Ausnahmen-Kanten (Art. 3, 4, 5, 6, 19, 33, 34, 45 & Anhang IV):**
    * Kasinos sind nach Art. 4 Abs. 1 Buchst. a niemals ausnahmefähig.
    * Erstliga-Fußballvereine: `4.999.999,99 EUR` ausnahmefähig vs. `5.000.000,00 EUR` gesperrt.
    * Gelegentliche Finanztätigkeiten (Art. 6 Abs. 1–4): nationale absolute Umsatzgrenze und
      verbundener Transaktionshöchstwert sperren die Ausnahme bei Überschreitung (`.nein`) bzw.
      bleiben ohne Angabe ehrlich `.offen`.
    * Vereinfachte CDD (Art. 33 Abs. 1 Buchst. a & Abs. 5): `60` Tage zulässig vs. `61` Tage
      unzulässig; Verdacht nach Abs. 5 Buchst. d sperrt bereits am Tag `30` (`.nein`).
    * Art. 34 Abs. 2 vs. Abs. 1/4: bloße Transaktionsauffälligkeit löst die gezielte Herkunfts-,
      Bestimmungs- und Zweckprüfung aus, nicht automatisch verstärkte CDD nach Abs. 1/4.
    * Art. 34 Abs. 5 UHNW: Zusatzpflichten greifen unter beiden Sprachlesarten an der exakten
      `5 Mio. / 50 Mio. EUR`-Kante, während das Verweisziel zwischen EN/FR und DE divergiert.
    * Ehemalige PEP (Art. 45 Abs. 2): Monat `11` zwingend verstärkte CDD vs. Monat `12` ohne
      fortbestehendes Risiko keine verstärkte CDD.
    * Art. 3 Nr. 3 Buchst. f vs. Anhang IV: regelmäßiger Luxusgüterhändler bleibt Verpflichteter
      unabhängig vom Einzelpreis (`250.000,00 EUR` kein Anhang-IV-Gut, `250.000,01 EUR` schon). -/
theorem ausnahmen_und_sorgfaltskanten_art4_bis_45 :
    gluecksspielAusnahmeZulaessigArt4 .kasino (some true) (some true) = .nein ∧
    fussballAusnahmeZulaessigArt5 true 499_999_999 499_999_999 (some true) (some true) = .ja ∧
    fussballAusnahmeZulaessigArt5 true 500_000_000 400_000_000 (some true) (some true) = .nein ∧
    finanzAusnahmeZulaessigArt6
      { istFinanztransferPsd2 := false, maxTransaktionCent := 100_000,
        einzelTransaktionCent := 50_000, verbundeneTransaktionenGesamtCent := 50_000,
        transaktionenVerbunden := some false,
        nationaleAbsoluteUmsatzGrenzeCent := some 50_000,
        finanzUmsatzCent := 50_000, gesamtUmsatzCent := 1_000_000,
        nebenTaetigkeitUndKundenKriterienErfuellt := true,
        geringesRisikoNachgewiesen := some true, kommissionBestaetigtArt7 := some true } = .ja ∧
    finanzAusnahmeZulaessigArt6
      { istFinanztransferPsd2 := false, maxTransaktionCent := 100_000,
        einzelTransaktionCent := 50_000, verbundeneTransaktionenGesamtCent := 50_000,
        transaktionenVerbunden := some false,
        nationaleAbsoluteUmsatzGrenzeCent := some 40_000,
        finanzUmsatzCent := 50_000, gesamtUmsatzCent := 1_000_000,
        nebenTaetigkeitUndKundenKriterienErfuellt := true,
        geringesRisikoNachgewiesen := some true, kommissionBestaetigtArt7 := some true } = .nein ∧
    finanzAusnahmeZulaessigArt6
      { istFinanztransferPsd2 := false, maxTransaktionCent := 100_000,
        einzelTransaktionCent := 60_000, verbundeneTransaktionenGesamtCent := 120_000,
        transaktionenVerbunden := some true,
        nationaleAbsoluteUmsatzGrenzeCent := some 50_000,
        finanzUmsatzCent := 50_000, gesamtUmsatzCent := 1_000_000,
        nebenTaetigkeitUndKundenKriterienErfuellt := true,
        geringesRisikoNachgewiesen := some true, kommissionBestaetigtArt7 := some true } = .nein ∧
    bestimmeSorgfaltsUmfangArt19
      { transaktionsArt := .kryptoTransaktionCasp, einzelbetragCent := 60_000,
        verbundeneGesamtCent := 120_000 } = .offen ∧
    vereinfachteCddAufschubZulaessigArt33 .ja 60 {} = .ja ∧
    vereinfachteCddAufschubZulaessigArt33 .ja 61 {} = .nein ∧
    vereinfachteCddAufschubZulaessigArt33 .ja 30
      { verdachtGeldwaescheOderTerrorBuchstD := true } = .nein ∧
    verstaerkteCddErforderlich
      { auffaelligeTransaktionArt34Abs2 := true, sonstigesErhoehtesRisiko := .nein } = .nein ∧
    bestimmeRechtsfolgeArt34
      { auffaelligeTransaktionArt34Abs2 := true, sonstigesErhoehtesRisiko := .nein } =
      .nurPruefungHerkunftBestimmungZweckArt34Abs2 ∧
    (uhnwZusatzPflichtArt34Abs5 .absatz4_EN_FR_Korrekt true true true 500_000_000 5_000_000_000).zusatzPflichtenBuchstACGreifen = true ∧
    (uhnwZusatzPflichtArt34Abs5 .artikel4_DE_WortlautFehler true true true 500_000_000 5_000_000_000).zusatzPflichtenBuchstACGreifen = true ∧
    (uhnwZusatzPflichtArt34Abs5 .absatz4_EN_FR_Korrekt true true true 500_000_000 5_000_000_000).basisVerweisZiel = .art34Abs4VerstaerkteCdd ∧
    (uhnwZusatzPflichtArt34Abs5 .artikel4_DE_WortlautFehler true true true 500_000_000 5_000_000_000).basisVerweisZiel = .art4GluecksspielAusnahmenFehlverweis ∧
    verstaerkteCddErforderlich { monateSeitPepAmtsende := some 11 } = .ja ∧
    verstaerkteCddErforderlich
      { monateSeitPepAmtsende := some 12,
        pepRisikoBestehtFortNach12Monaten := some false } = .nein ∧
    istHochwertigesGutAnhangIV .kraftfahrzeug 25_000_000 = false ∧
    istHochwertigesGutAnhangIV .kraftfahrzeug 25_000_001 = true ∧
    istVerpflichteterArt3 (.luxusgueterHaendler true) = true ∧
    istVerpflichteterArt3 (.luxusgueterHaendler false) = false ∧
    istVerpflichteterArt3 .caspMitAmlrDienst = true ∧
    istVerpflichteterArt3 .caspNurBeratungArt2Nr8 = false ∧
    istVerpflichteterArt3 .kontoinformationsdienstleisterAISP = false := by
  decide

/-- **Art. 21 Abs. 1 (inkl. UAbs. 4 Lebensversicherung) & Abs. 2:**
    * Reguläre CDD-Unmöglichkeit: Absehen/Beendigung + Verdachtsmeldungsprüfung.
    * Lebensversicherungsvertrag mit erforderlicher Alternativmaßnahme (Art. 21 Abs. 1 UAbs. 4):
      Sperre aller Transaktionen einschließlich Auszahlungen an Begünstigte bis zur CDD-Erfüllung.
    * Rechtsberufe-Privileg greift nur bei Rechtslagenbeurteilung/Prozessvertretung ohne eigene
      Beteiligung oder Missbrauch. -/
theorem art21_unmoeglichkeit_und_berufsprivileg :
    pruefeUnmoeglichkeitCddArt21 false false false false (some false) =
      .absehenBeendenUndVerdachtsmeldungPruefen ∧
    pruefeUnmoeglichkeitCddArt21 false false false true (some true) =
      .lebensversicherungTransaktionsUndAuszahlungssperreBisCddArt21Abs1UAbs4 ∧
    pruefeUnmoeglichkeitCddArt21 false false false true none =
      .offenLebensversicherungAlternativePruefen ∧
    pruefeUnmoeglichkeitCddArt21 false true false false (some false) =
      .berufsrechtsPrivilegArt21Abs2 ∧
    pruefeUnmoeglichkeitCddArt21 false true true false (some false) =
      .absehenBeendenUndVerdachtsmeldungPruefen ∧
    pruefeUnmoeglichkeitCddArt21 true false false true (some true) =
      .cddErfuelltKeinAbbruch := by
  decide

end EuLawLean.AMLR
