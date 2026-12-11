import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Geldtransfer-Verordnung (TFR II): Geltungsbereich, Ausnahmen, Fiat-Schwellen und ZDL-Pflichten (Art. 1–13 VO (EU) 2023/1113)

Rechtsakt: Verordnung (EU) 2023/1113 des Europäischen Parlaments und des Rates vom 31. Mai 2023
über die Übermittlung von Angaben bei Geldtransfers und Transfers bestimmter Kryptowerte und zur
Änderung der Richtlinie (EU) 2015/849 (Neufassung), konsolidierte Fassung vom 9. 6. 2023
(`02023R1113-20230609`, Revision `000.001`, einschließlich der deutschsprachigen Berichtigung
`32023R1113R(01)` ABl. L 2023/90032 vom 17. 10. 2023); ergänzend Erstfassung ABl. L 150 vom
9. 6. 2023, S. 1 (`32023R1113`) ausschließlich für Erwägungsgründe (ErwG 20, 22, 23, 25, 26, 27,
29, 32, 33, 40, 42, 44, 53).

Berichtigungs- und Konsolidierungshistorie (CELLAR-Audit):
* `02023R1113-20230609` ist die einzige und aktuellste deutschsprachige konsolidierte Fassung der
  Verordnung (EU) 2023/1113.
* **`32023R1113R(01)`** (ABl. L 2023/90032 vom 17. 10. 2023, ausschließlich `DEU`): berichtigt den
  Titel der deutschen Erstfassung `32023R1113`, die auf Deckblatt, Inhaltsverzeichnis und Seite 1
  fehlerhaft als „**Richtlinie** (EU) 2023/1113“ statt „**Verordnung** (EU) 2023/1113“ verkündet
  worden war. Die Berichtigung ist in `02023R1113-20230609` eingearbeitet.
* **`32023R1113R(02)`** (ABl. L 2025/90984 vom 3. 12. 2025, ausschließlich `SPA`): betrifft nur
  die spanische Sprachfassung (u. a. ErwG 42) und lässt die deutsche Fassung unberührt.
* Die Richtlinie (EU) 2024/1640 (AMLD6, Art. 77 UAbs. 1–2) hebt die in TFR II vielfältig
  referenzierte Richtlinie (EU) 2015/849 erst mit Wirkung vom **10. Juli 2027** auf und leitet
  Bezugnahmen über die Entsprechungstabellen von AMLD6 (Anhang) und AMLR (VO (EU) 2024/1624,
  Art. 89–90, Anhang VI) über — jedoch **ohne** Tabellenzeilen für die erst durch Art. 38 TFR II
  eingefügten Art. 18 Abs. 5–6, Art. 19a und Art. 19b AMLD4 (siehe Modul 3).

Text- und Sprachbefunde in Art. 1–13 (`02023R1113-20230609`):
* **Art. 4 Abs. 2 Buchst. c (schwerer deutschsprachiger Übersetzungsfehler — „LEI des Zahlers“ statt
  „LEI des Zahlungsempfängers“):**
  In Art. 4 Abs. 2 („Angaben zum **Zahlungsempfänger**“) fordert die deutsche Fassung unter Buchst. c
  „die aktuelle LEI des **Zahlers**“, obwohl die englische Fassung eindeutig „the current LEI of
  the **payee**“ und die französische Fassung „l’IEJ actuel du **bénéficiaire de fonds**“ verlangen
  (und ErwG 33 Satz 2 die LEI beider Seiten bezweckt). Nach dem Grundsatz der Gleichrangigkeit
  aller Amtssprachen (EuGH C-283/81 *CILFIT*, Rn. 18) und der Systematik des Art. 4 Abs. 2 ist die
  LEI des Zahlungsempfängers gemeint; beide Lesarten sind explizit in `LesartArt4Abs2BuchstC`
  modelliert.
* **Art. 2 Abs. 2 (bewusste Nicht-Ausnahme konzerninterner Zahlungen nach PSD2 Art. 3 Buchst. n):**
  Art. 2 Abs. 2 übernimmt Art. 3 Buchst. **a bis m und o** der RL (EU) 2015/2366, lässt jedoch
  **Buchst. n** (konzerninterne Zahlungsvorgänge ohne Zwischenschaltung eines externen ZDL) bewusst
  aus dem Ausnahmekatalog heraus.
* **Art. 7 Abs. 2 / Art. 8 Abs. 1 / Art. 11 Abs. 2 / Art. 12 Abs. 1 (LEI-Lücke bei der
  Vollständigkeitsprüfung):**
  Die Erkennungs- und Folgemaßnahmenpflichten von Empfänger-ZDL und zwischengeschalteten ZDL
  verweisen einheitlich nur auf Art. 4 Abs. 1 **Buchst. a, b und c** sowie Art. 4 Abs. 2
  **Buchst. a und b** — lassen also Art. 4 Abs. 1 **Buchst. d** und Abs. 2 **Buchst. c** (LEI /
  gleichwertige amtliche Kennung) außen vor (anders als bei Kryptowerten in Art. 16 Abs. 1 / Art. 17
  Abs. 1; die Übermittlungspflicht des Zahler-ZDL nach Art. 4 Abs. 1 Buchst. d und die
  Sanktionsnorm des Art. 29 Buchst. a bleiben hiervon unberührt).
* **Wirkungslose redaktionelle Versehen (DE):** Art. 5 Abs. 1 („Zahlungsdienstleisterin der Union“
  statt „Zahlungsdienstleister in der Union“), Art. 6 Abs. 2 UAbs. 2 Buchst. b („hat ... hat
  hinreichende Gründe“).

Lesarten:
* `LesartArt4Abs2BuchstC`:
  - `enFrSystematischEmpfaengerLei`: Systematisch-sprachvergleichende Lesart (EN „current LEI of
    the payee“ / FR „l’IEJ actuel du bénéficiaire de fonds“) — bei Angabe durch den Zahler und
    vorhandenem Feld ist die LEI des **Zahlungsempfängers** zu übermitteln.
  - `deWortlautZahlerLei`: Wörtliche deutsche Amtsblattfassung („die aktuelle LEI des Zahlers“),
    die Art. 4 Abs. 1 Buchst. d verdoppelt und die Empfänger-LEI verfehlt.

Modelliert:
* **Art. 1–2:** Räumlicher Anwendungsbereich (mindestens ein ZDL oder zwischengeschalteter ZDL in
  der Union, unabhängig von der Währung), PSD2-Ausnahmen (Art. 3 Buchst. a–m und o ohne n),
  Karten-, E-Geld- und Mobilgeräte-Ausnahme für reine Waren- und Dienstleistungszahlungen samt
  P2P-Verbraucher-Rückausnahme (Art. 2 Abs. 3, auch für E-Geld-Token), personenbezogene
  Adressatenausnahme nach Art. 2 Abs. 4 UAbs. 1 (Papier-zu-Daten-Dienstleister sowie reine
  Nachrichten-, Unterstützungs- und Clearing- oder Abwicklungssystemanbieter, nicht die über sie
  laufenden Transfers), sachliche Geldtransferausnahmen nach Art. 2 Abs. 4 UAbs. 2 (Bargeldabhebung
  vom eigenen Konto, Steuern/Bußgelder/Abgaben an Behörden im Mitgliedstaat, ZDL-zu-ZDL im eigenen
  Namen, Scheckeinzug) sowie nationale Option für Inlandsgeldtransfers für Waren/Dienstleistungen
  bis höchstens `1 000 EUR` (Art. 2 Abs. 5).
* **Art. 4:** Vollständige Zahler- und Empfängerangaben (Abs. 1–2 inkl. `LesartArt4Abs2BuchstC`),
  individuelle Transaktionskennziffer bei kontolosen Transfers (Abs. 3), Überprüfungspflicht und
  AMLD4-Überprüfungsfiktion (Abs. 4–5) sowie Ausführungsverbot vor Einhaltung (Abs. 6).
* **Art. 5 & Art. 6:** Vereinfachte innerunionale Übermittlung (Art. 5 Abs. 1), Nachlieferung binnen
  `3` Arbeitstagen differenziert nach `> 1 000 EUR` (inkl. verbundener Transfers) vs. `≤ 1 000 EUR`
  (Art. 5 Abs. 2), Sammeltransfers in Drittländer (Art. 6 Abs. 1), Drittlandstransfers bis
  `1 000 EUR` (Art. 6 Abs. 2) sowie ausnahmslose Prüfpflicht bei Bargeld, anonymem E-Geld oder
  AML/CFT-Verdacht (Art. 5 Abs. 3, Art. 6 Abs. 2 UAbs. 2).
* **Art. 7–13:** Erkennungs- und Überprüfungspflichten des Empfänger-ZDL (`> 1 000 EUR` inkl.
  verbundener Transfers sowie Bargeld/anonymes E-Geld/Verdacht, Art. 7 Abs. 1–5), Aufbewahrung und
  Erkennung durch zwischengeschaltete ZDL (Art. 10–11), risikobasierte Folgemaßnahmen und
  Eskalation mit Behördenmeldung bei wiederholten Versäumnissen (Art. 8, Art. 12) sowie
  Bewertungsfaktor für FIU-Verdachtsmeldungen (Art. 9, Art. 13).

Nicht modelliert:
* Einzelne Feldformate konkreter Zahlungsnachrichtenstandards (z. B. ISO 20022 / SEPA-Schema) sowie
  die EBA-Leitlinien zu Art. 7, 8, 11 und 12 nach Art. 36 (fließen als ehrliche Wertungsparameter
  bzw. `.offen` ein).
* Kryptowertetransfers (Art. 14–22 → `KryptowerteTravelRule.lean`) sowie Datenschutz, Aufbewahrung,
  Sanktionen, Geltungsbeginn und Cross-Act-Brücken (Art. 23–40 → `DatenschutzSanktionenUndBruecken.lean`).
-/

namespace EuLawLean.Geldtransfer

open EuLawLean

/-- Verordnung (EU) 2023/1113 (TFR II) in der konsolidierten Fassung vom 9. 6. 2023. -/
def geldtransferVO : Rechtsakt where
  celex := "02023R1113-20230609"
  kurz := "TFR II / Geldtransfer-VO"
  titel := "Verordnung (EU) 2023/1113 über die Übermittlung von Angaben bei Geldtransfers und Transfers bestimmter Kryptowerte"
  fassung := "konsolidierte Fassung vom 9. 6. 2023 inkl. Berichtigung 32023R1113R(01) ABl. L 2023/90032 vom 17. 10. 2023"

/-- Erstfassung der Verordnung (EU) 2023/1113 im Amtsblatt (ausschließlich für Erwägungsgründe;
    Titel im Amtsblatt ABl. L 150/1 vom 9. 6. 2023 trug vor R(01) versehentlich „Richtlinie“). -/
def geldtransferErstfassung : Rechtsakt where
  celex := "32023R1113"
  kurz := "TFR II (Erstfassung)"
  titel := "Verordnung (EU) 2023/1113 (ABl. L 150 vom 9. 6. 2023, S. 1)"
  fassung := "Amtsblatt-Erstfassung vom 9. 6. 2023 (ausschließlich für Erwägungsgründe)"

/-- Kalendertag als ganze Zahl `JJJJMMTT` (z. B. `20241230` für den 30. Dezember 2024). -/
abbrev DatumZahl := Nat

/-! ## Dreiwertige Kleene-Verknüpfungen über `EuLawLean.Ergebnis` -/

/-- Dreiwertiges UND (Kleene): `.nein` dominiert, `.offen` propagiert ohne `.nein`. -/
def ergebnisUnd (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .nein, _ | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertiges ODER (Kleene): `.ja` dominiert, `.offen` propagiert ohne `.ja`. -/
def ergebnisOder (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .ja, _ | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertiges NICHT (Kleene). -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Konvertiert ein feststehendes `Bool` in ein bestimmtes `Ergebnis`. -/
def vonBool (b : Bool) : Ergebnis :=
  if b then .ja else .nein

/-- Konvertiert eine optionale Tatsache oder Wertung ehrlich (`none` → `.offen`). -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

theorem ergebnisUnd_eq_ja (a b : Ergebnis) :
    ergebnisUnd a b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> decide

theorem ergebnisOder_eq_ja (a b : Ergebnis) :
    ergebnisOder a b = .ja ↔ a = .ja ∨ b = .ja := by
  cases a <;> cases b <;> decide

/-! ## Wörtliche Zitate (`02023R1113-20230609` & `32023R1113`) -/

def art1 : Zitat := zitat "02023R1113-20230609" "Art. 1"
  "In dieser Verordnung werden Vorschriften zu den Angaben zu Zahlern und Zahlungsempfängern und \
  zu den Angaben zu Originatoren und Begünstigten festgelegt, die für die Zwecke der Verhinderung, \
  Aufdeckung und Ermittlung von Geldwäsche und Terrorismusfinanzierung bei Geldtransfers gleich \
  welcher Währung bzw. Kryptowertetransfers zu übermitteln sind, wenn mindestens einer der am \
  Geldtransfer bzw. Kryptowertetransfer beteiligten Zahlungsdienstleister bzw. Anbieter von \
  Krypto-Dienstleistungen in der Union ansässig ist oder gegebenenfalls dort seinen Sitz hat."

def art2_1 : Zitat := zitat "02023R1113-20230609" "Art. 2 Abs. 1"
  "Diese Verordnung gilt für Geldtransfers gleich welcher Währung von oder an in der Union \
  ansässige(n) Zahlungsdienstleister(n) oder zwischengeschaltete(n) Zahlungsdienstleister(n). Sie \
  gilt auch für Kryptowertetransfers, einschließlich über Krypto-Geldautomaten abgewickelte \
  Kryptowertetransfers, bei denen der Anbieter von Krypto-Dienstleistungen oder der \
  zwischengeschaltete Anbieter von Krypto-Dienstleistungen des Originators oder des Begünstigten \
  seinen Sitz in der Union hat."

def art2_2 : Zitat := zitat "02023R1113-20230609" "Art. 2 Abs. 2"
  "Diese Verordnung gilt nicht für die in Artikel 3 Buchstaben a bis m und o der Richtlinie (EU) \
  2015/2366 aufgeführten Dienste."

def art2_3 : Zitat := zitat "02023R1113-20230609" "Art. 2 Abs. 3"
  "Diese Verordnung gilt nicht für Geldtransfers oder Transfers von E-Geld-Token im Sinne von \
  Artikel 3 Absatz 1 Nummer 7 der Verordnung (EU) 2023/1114, die mit einer Zahlungskarte, einem \
  E-Geld-Instrument oder einem Mobiltelefon oder einem anderen im Voraus oder im Nachhinein \
  bezahlten digitalen oder IT-Gerät mit ähnlichen Merkmalen durchgeführt werden, sofern die \
  folgenden Bedingungen erfüllt sind: a) Die Karte, das Instrument oder das Gerät wird \
  ausschließlich zur Bezahlung von Waren oder Dienstleistungen verwendet, und b) bei allen im Zuge \
  der Transaktion durchgeführten Transfers wird die Nummer der Karte, des Instruments oder des \
  Geräts übermittelt. Diese Verordnung gilt jedoch, wenn eine Zahlungskarte, ein E-Geld-Instrument, \
  ein Mobiltelefon oder ein anderes im Voraus oder im Nachhinein bezahltes digitales oder IT-Gerät \
  mit ähnlichen Merkmalen verwendet wird, um einen Geldtransfer oder einen Transfer von \
  E-Geld-Token zwischen natürlichen Personen, die als Verbraucher handeln, für andere Zwecke als \
  gewerbliche, geschäftliche oder berufliche Tätigkeiten durchzuführen."

def art2_4_uabs1_personen : Zitat := zitat "02023R1113-20230609" "Art. 2 Abs. 4"
  "Diese Verordnung gilt nicht für Personen, die lediglich Papierdokumente in elektronische Daten \
  umwandeln und im Rahmen eines Vertrags mit einem Zahlungsdienstleister tätig sind, oder Personen, \
  die Zahlungsdienstleistern lediglich ein System zur Übermittlung von Nachrichten oder sonstige \
  Systeme zur Unterstützung der Übermittlung von Finanzmitteln oder ein Clearing- und \
  Abwicklungssystem zur Verfügung stellen."

def art2_4_uabs2_geld : Zitat := zitat "02023R1113-20230609" "Art. 2 Abs. 4"
  "Diese Verordnung gilt nicht für Geldtransfers, wenn dabei eine der folgenden Bedingungen erfüllt \
  ist: a) Der Zahler hebt dabei Bargeld von seinem eigenen Zahlungskonto ab; b) es handelt sich \
  dabei um einen Geldtransfer, der zur Begleichung von Steuern, Bußgeldern oder anderen Abgaben \
  innerhalb eines Mitgliedstaats an Behörden erfolgt; c) sowohl der Zahler als auch der \
  Zahlungsempfänger sind in eigenem Namen handelnde Zahlungsdienstleister; d) der Geldtransfer \
  mittels eines Austauschs von eingelesenen Schecks, einschließlich beleglosem Scheckeinzug, \
  durchgeführt wird."

def art2_5 : Zitat := zitat "02023R1113-20230609" "Art. 2 Abs. 5"
  "Ein Mitgliedstaat kann entscheiden, diese Verordnung nicht auf Inlandsgeldtransfers auf ein \
  Zahlungskonto eines Zahlungsempfängers anzuwenden, auf das ausschließlich Zahlungen für die \
  Lieferung von Gütern oder Dienstleistungen vorgenommen werden können, wenn alle folgenden \
  Bedingungen erfüllt sind: a) Der Zahlungsdienstleister des Zahlungsempfängers unterliegt der \
  Richtlinie (EU) 2015/849, b) der Zahlungsdienstleister des Zahlungsempfängers ist in der Lage, \
  anhand einer individuellen Transaktionskennziffer über den Zahlungsempfänger den Geldtransfer \
  bis zu der Person zurückzuverfolgen, die mit dem Zahlungsempfänger eine Vereinbarung über die \
  Lieferung von Gütern oder Dienstleistungen getroffen hat, c) der überwiesene Betrag beträgt \
  höchstens 1 000 EUR."

def art3_nr5 : Zitat := zitat "02023R1113-20230609" "Art. 3 Nr. 5"
  "„Zahlungsdienstleister“ die Kategorien von Zahlungsdienstleistern nach Artikel 1 Absatz 1 der \
  Richtlinie (EU) 2015/2366, natürliche oder juristische Personen, für die eine Ausnahmeregelung \
  gemäß Artikel 32 jener Richtlinie gilt, und juristische Personen, für die eine Ausnahmeregelung \
  gemäß Artikel 9 der Richtlinie 2009/110/EG gilt, die Geldtransferdienstleistungen erbringen;"

def art4_1 : Zitat := zitat "02023R1113-20230609" "Art. 4 Abs. 1"
  "Der Zahlungsdienstleister des Zahlers stellt sicher, dass bei Geldtransfers folgende Angaben \
  zum Zahler übermittelt werden: a) der Name des Zahlers, b) die Nummer des Zahlungskontos des \
  Zahlers, c) die Anschrift des Zahlers, einschließlich der Angabe des Landes, der Nummer eines \
  amtlichen persönlichen Dokuments des Zahlers und der Kundennummer oder alternativ hierzu das \
  Geburtsdatum und der Geburtsort des Zahlers; und d) die aktuelle LEI des Zahlers oder, in \
  Ermangelung dessen, eine verfügbare gleichwertige amtliche Kennung, sofern das erforderliche \
  Feld im entsprechenden Format der Zahlungsnachricht vorhanden ist und sofern der Zahler sie \
  seinem Zahlungsdienstleister zur Verfügung gestellt hat."

/-- Art. 4 Abs. 2 — **deutschsprachiger Übersetzungsfehler in Buchst. c:** nennt unter den Angaben
    zum *Zahlungsempfänger* „die aktuelle LEI des Zahlers“ (EN: „the current LEI of the payee“,
    FR: „l’IEJ actuel du bénéficiaire de fonds“). -/
def art4_2_de_fehler : Zitat := zitat "02023R1113-20230609" "Art. 4 Abs. 2"
  "Der Zahlungsdienstleister des Zahlers stellt sicher, dass bei Geldtransfers folgende Angaben \
  zum Zahlungsempfänger übermittelt werden: a) der Name des Zahlungsempfängers, b) die Nummer des \
  Zahlungskontos des Zahlungsempfängers; und c) die aktuelle LEI des Zahlers oder, in Ermangelung \
  dessen, eine verfügbare gleichwertige amtliche Kennung, sofern das erforderliche Feld im \
  entsprechenden Format der Zahlungsnachricht vorhanden ist und sofern der Zahler sie seinem \
  Zahlungsdienstleister zur Verfügung gestellt hat."

def art4_3_bis_6 : Zitat := zitat "02023R1113-20230609" "Art. 4 Abs. 3–6"
  "(3) Abweichend von Absatz 1 Buchstabe b und Absatz 2 Buchstabe b stellt der \
  Zahlungsdienstleister des Zahlers im Falle, dass ein Geldtransfer nicht auf ein Zahlungskonto \
  oder von einem Zahlungskonto erfolgt, sicher, dass anstelle der Nummer des Zahlungskontos bzw. \
  der Zahlungskonten eine individuelle Transaktionskennziffer übermittelt wird. (4) Vor \
  Durchführung von Geldtransfers überprüft der Zahlungsdienstleister des Zahlers die Richtigkeit \
  der in Absatz 1 und gegebenenfalls in Absatz 3 genannten Angaben anhand von Dokumenten, Daten \
  oder Informationen aus einer verlässlichen und unabhängigen Quelle. (5) Die in Absatz 4 dieses \
  Artikels genannte Überprüfung gilt als ausgeführt, wenn eine der folgenden Bedingungen erfüllt \
  ist: a) Die Identität des Zahlers wurde gemäß Artikel 13 der Richtlinie (EU) 2015/849 \
  überprüft, und die bei dieser Überprüfung ermittelten Daten wurden gemäß Artikel 40 jener \
  Richtlinie aufbewahrt, b) Artikel 14 Absatz 5 der Richtlinie (EU) 2015/849 findet auf den Zahler \
  Anwendung. (6) Unbeschadet der in den Artikeln 5 und 6 vorgesehenen Ausnahmen führt der \
  Zahlungsdienstleister des Zahlers keine Geldtransfers durch, bevor die uneingeschränkte \
  Einhaltung dieses Artikels sichergestellt wurde."

def art5_1_bis_3 : Zitat := zitat "02023R1113-20230609" "Art. 5 Abs. 1–3"
  "(1) Abweichend von Artikel 4 Absätze 1 und 2 werden bei Geldtransfers, bei denen alle am \
  Zahlungsvorgang beteiligten Zahlungsdienstleisterin der Union ansässig sind, zumindest die \
  Nummern der Zahlungskonten des Zahlers und des Zahlungsempfängers oder, wenn Artikel 4 Absatz 3 \
  zur Anwendung kommt, die individuelle Transaktionskennziffer übermittelt; dies gilt \
  gegebenenfalls unbeschadet der in der Verordnung (EU) Nr. 260/2012 enthaltenen \
  Informationspflichten. (2) Ungeachtet des Absatzes 1 stellt der Zahlungsdienstleister des \
  Zahlers dem Zahlungsdienstleister des Zahlungsempfängers oder dem zwischengeschalteten \
  Zahlungsdienstleister auf dessen Antrag auf Übermittlung von Angaben innerhalb von drei \
  Arbeitstagen nach Erhalt des Antrags Folgendes zur Verfügung: a) bei Geldtransfers von mehr als \
  1 000 EUR, unabhängig davon, ob solche Transfers in einem einzigen Transfer oder in mehreren \
  Transfers, die verbunden zu sein scheinen, erfolgen, Angaben zum Zahler oder zum \
  Zahlungsempfänger gemäß Artikel 4; b) bei Geldtransfers von bis zu 1 000 EUR, bei denen es keine \
  Anhaltspunkte dafür gibt, dass eine Verbindung zu anderen Geldtransfers besteht, die zusammen \
  mit dem fraglichen Geldtransfer 1 000 EUR übersteigen, zumindest: i) die Namen des Zahlers und \
  des Zahlungsempfängers und ii) die Nummern der Zahlungskonten des Zahlers und des \
  Zahlungsempfängers oder, wenn Artikel 4 Absatz 3 zur Anwendung kommt, die individuelle \
  Transaktionskennziffer. (3) Abweichend von Artikel 4 Absatz 4 braucht der Zahlungsdienstleister \
  des Zahlers bei Geldtransfers nach Absatz 2 Buchstabe b dieses Artikels die Angaben zum Zahler \
  nicht zu überprüfen, es sei denn, der Zahlungsdienstleister des Zahlers hat a) die zu \
  transferierenden Gelder in Form von Bargeld oder anonymem E-Geld entgegengenommen oder b) \
  hinreichende Gründe für einen Verdacht auf Geldwäsche oder Terrorismusfinanzierung."

def art6_1_2 : Zitat := zitat "02023R1113-20230609" "Art. 6 Abs. 1–2"
  "(1) Bei einem Sammeltransfer eines einzigen Zahlers an Zahlungsempfänger, deren \
  Zahlungsdienstleister außerhalb der Union ansässig sind, findet Artikel 4 Absatz 1 keine \
  Anwendung auf die in diesem Sammeltransfer gebündelten Einzeltransfers, sofern der \
  Sammeltransfer die in Artikel 4 Absätze 1, 2 und 3 enthaltenen Angaben enthält, diese Angaben \
  gemäß Artikel 4 Absätze 4 und 5 überprüft wurden und die Einzeltransfers mit der Nummer des \
  Zahlungskontos des Zahlers oder, wenn Artikel 4 Absatz 3 zur Anwendung kommt, der individuellen \
  Transaktionskennziffer versehen sind. (2) Abweichend von Artikel 4 Absatz 1 und gegebenenfalls \
  unbeschadet der gemäß der Verordnung (EU) Nr. 260/2012 erforderlichen Angaben, werden in Fällen, \
  in denen der Zahlungsdienstleister des Zahlungsempfängers außerhalb der Union ansässig ist, bei \
  Geldtransfers von bis zu 1 000 EUR, bei denen es keine Anhaltspunkte dafür gibt, dass eine \
  Verbindung zu anderen Geldtransfers besteht, die zusammen mit dem fraglichen Geldtransfer \
  1 000 EUR übersteigen, zumindest folgende Angaben übermittelt: a) die Namen des Zahlers und des \
  Zahlungsempfängers und b) die Nummern der Zahlungskonten des Zahlers und des Zahlungsempfängers \
  oder, wenn Artikel 4 Absatz 3 zur Anwendung kommt, die individuelle Transaktionskennziffer. \
  Abweichend von Artikel 4 Absatz 4 braucht der Zahlungsdienstleister des Zahlers die in diesem \
  Absatz genannten Angaben zum Zahler nicht auf ihre Richtigkeit zu überprüfen, es sei denn, der \
  Zahlungsdienstleister des Zahlers hat a) die zu transferierenden Gelder in Form von Bargeld oder \
  anonymem E-Geld entgegengenommen oder b) hat hinreichende Gründe für einen Verdacht auf \
  Geldwäsche oder Terrorismusfinanzierung."

def art7_2_bis_5 : Zitat := zitat "02023R1113-20230609" "Art. 7 Abs. 2–5"
  "(2) Der Zahlungsdienstleister des Zahlungsempfängers richtet wirksame Verfahren ein, \
  einschließlich – soweit angebracht – einer Überwachung nach den oder während der Transfers, mit \
  deren Hilfe er feststellen kann, ob folgende Angaben zum Zahler oder zum Zahlungsempfänger \
  fehlen: a) im Falle von Geldtransfers, bei denen der Zahlungsdienstleister des Zahlers in der \
  Union ansässig ist, die in Artikel 5 genannten Angaben; b) im Falle von Geldtransfers, bei denen \
  der Zahlungsdienstleister des Zahlers seinen Sitz außerhalb der Union hat, die in Artikel 4 \
  Absatz 1 Buchstaben a, b und c und in Artikel 4 Absatz 2 Buchstaben a und b genannten Angaben; \
  c) im Falle von Sammeltransfers, bei denen der Zahlungsdienstleister des Zahlers außerhalb der \
  Union ansässig ist, die in Artikel 4 Absatz 1 Buchstaben a, b und c und in Artikel 4 Absatz 2 \
  Buchstaben a und b genannten Angaben in Bezug auf den Sammeltransfer. (3) Im Falle von \
  Geldtransfers von mehr als 1 000 EUR, unabhängig davon, ob diese Transfers in einem einzigen \
  Transfer oder in mehreren Transfers, die verbunden zu sein scheinen, erfolgen, überprüft der \
  Zahlungsdienstleister des Zahlungsempfängers vor Ausführung der Gutschrift auf dem Zahlungskonto \
  des Zahlungsempfängers oder Bereitstellung des Geldbetrags an den Zahlungsempfänger die \
  Richtigkeit der in Absatz 2 dieses Artikels genannten Angaben zum Zahlungsempfänger anhand von \
  Dokumenten, Daten oder Informationen aus einer verlässlichen und unabhängigen Quelle, \
  unbeschadet der in den Artikeln 83 und 84 der Richtlinie (EU) 2015/2366 festgelegten \
  Anforderungen. (4) Im Falle von Geldtransfers von bis zu 1 000 EUR, bei denen es keine \
  Anhaltspunkte dafür gibt, dass eine Verbindung zu anderen Geldtransfers besteht, die zusammen \
  mit dem fraglichen Geldtransfer 1 000 EUR übersteigen, braucht der Zahlungsdienstleister des \
  Zahlungsempfängers die Richtigkeit der Angaben zum Zahlungsempfänger nicht zu überprüfen, es sei \
  denn, der Zahlungsdienstleister des Zahlungsempfängers a) zahlt den Geldbetrag in Form von \
  Bargeld oder anonymem E-Geld aus oder b) hat hinreichende Gründe für einen Verdacht auf \
  Geldwäsche oder Terrorismusfinanzierung. (5) Die in den Absätzen 3 und 4 dieses Artikels \
  genannte Überprüfung gilt als ausgeführt, wenn eine der folgenden Bedingungen erfüllt ist: a) \
  Die Identität des Zahlungsempfängers wurde gemäß Artikel 13 der Richtlinie (EU) 2015/849 \
  überprüft, und die bei dieser Überprüfung ermittelten Daten wurden gemäß Artikel 40 jener \
  Richtlinie aufbewahrt, b) Artikel 14 Absatz 5 der Richtlinie (EU) 2015/849 findet auf den \
  Zahlungsempfänger Anwendung."

def art8_1 : Zitat := zitat "02023R1113-20230609" "Art. 8 Abs. 1"
  "(1) Der Zahlungsdienstleister des Zahlungsempfängers richtet wirksame risikobasierte Verfahren \
  ein, einschließlich Verfahren, die sich auf die in Artikel 13 der Richtlinie (EU) 2015/849 \
  genannte risikoorientierte Grundlage stützen, mit deren Hilfe festgestellt werden kann, ob ein \
  Geldtransfer, bei dem die vorgeschriebenen vollständigen Angaben zum Zahler und zum \
  Zahlungsempfänger fehlen, auszuführen, zurückzuweisen oder auszusetzen ist, und welche \
  Folgemaßnahmen angemessenerweise zu treffen sind. Stellt der Zahlungsdienstleister des \
  Zahlungsempfängers bei Erhalt eines Geldtransfers fest, dass die in Artikel 4 Absatz 1 \
  Buchstaben a, b und c, Artikel 4 Absatz 2 Buchstaben a und b, Artikel 5 Absatz 1 oder Artikel 6 \
  genannten Angaben fehlen oder unvollständig sind oder nicht, wie in Artikel 7 Absatz 1 \
  vorgegeben, unter Verwendung der im Einklang mit den Übereinkünften über das Nachrichten- oder \
  Zahlungs- und Abwicklungssystem zulässigen Buchstaben oder Einträge ausgefüllt wurden, so \
  verfährt der Zahlungsdienstleister des Zahlungsempfängers auf risikoorientierter Grundlage wie \
  folgt: a) Er weist den Transferauftrag zurück oder b) fordert die vorgeschriebenen Angaben zum \
  Zahler und zum Zahlungsempfänger an, bevor oder nachdem er die Gutschrift zugunsten des \
  Zahlungskontos des Zahlungsempfängers ausführt oder dem Zahlungsempfänger den Geldbetrag zur \
  Verfügung stellt."

def art8_2 : Zitat := zitat "02023R1113-20230609" "Art. 8 Abs. 2"
  "Versäumt es ein Zahlungsdienstleister wiederholt, die vorgeschriebenen Angaben zum Zahler oder \
  zum Zahlungsempfänger vorzulegen, so verfährt der Zahlungsdienstleister des Zahlungsempfängers \
  wie folgt: a) er ergreift Maßnahmen, die anfänglich Verwarnungen und Fristsetzungen umfassen \
  können, bevor er zu einer Zurückweisung, Beschränkung oder Beendigung im Sinne von Buchstabe b \
  übergeht, sofern die erforderlichen Informationen weiterhin nicht vorgelegt wurden, oder b) er \
  weist alle künftigen Transferaufträge dieses Zahlungsdienstleisters direkt zurück oder \
  beschränkt oder beendet die Geschäftsbeziehungen zu diesem Zahlungsdienstleister. Der \
  Zahlungsdienstleister des Zahlungsempfängers meldet dieses Versäumnis sowie die ergriffenen \
  Maßnahmen der für die Überwachung der Einhaltung der Vorschriften über die Bekämpfung von \
  Geldwäsche und Terrorismusfinanzierung zuständigen Behörde."

def art9 : Zitat := zitat "02023R1113-20230609" "Art. 9"
  "Bei der Bewertung, ob ein Geldtransfer oder eine damit verbundene Transaktion verdächtig ist \
  und der zentralen Meldestelle gemäß der Richtlinie (EU) 2015/849 zu melden ist, berücksichtigt \
  der Zahlungsdienstleister des Zahlungsempfängers als einen Faktor, ob Angaben zum Zahler oder \
  zum Zahlungsempfänger fehlen oder unvollständig sind."

def art10 : Zitat := zitat "02023R1113-20230609" "Art. 10"
  "Zwischengeschaltete Zahlungsdienstleister sorgen dafür, dass alle bei einem Geldtransfer \
  erhaltenen Angaben zum Zahler und zum Zahlungsempfänger mit dem Transfer aufbewahrt werden."

def art11_2 : Zitat := zitat "02023R1113-20230609" "Art. 11 Abs. 2"
  "Der zwischengeschaltete Zahlungsdienstleister richtet wirksame Verfahren ein, einschließlich – \
  soweit angebracht – einer Überwachung nach den oder während der Transfers, mit deren Hilfe er \
  feststellen kann, ob folgende Angaben zum Zahler oder zum Zahlungsempfänger fehlen: a) im Falle \
  von Geldtransfers, bei denen die Zahlungsdienstleister des Zahlers und des Zahlungsempfängers in \
  der Union ansässig sind, die in Artikel 5 genannten Angaben; b) im Falle von Geldtransfers, bei \
  denen der Zahlungsdienstleister des Zahlers oder des Zahlungsempfängers außerhalb der Union \
  ansässig sind, die in Artikel 4 Absatz 1 Buchstaben a, b und c und in Artikel 4 Absatz 2 \
  Buchstaben a und b genannten Angaben; c) im Falle von Sammeltransfers, bei denen der \
  Zahlungsdienstleister des Zahlers oder des Zahlungsempfängers außerhalb der Union ansässig ist, \
  die in Artikel 4 Absatz 1 Buchstaben a, b und c und in Artikel 4 Absatz 2 Buchstaben a und b \
  genannten Angaben in Bezug auf den Sammeltransfer."

def art12_1 : Zitat := zitat "02023R1113-20230609" "Art. 12 Abs. 1"
  "Der zwischengeschaltete Zahlungsdienstleister richtet wirksame risikobasierte Verfahren ein, \
  mit deren Hilfe festgestellt werden kann, ob ein Geldtransfer, bei dem die vorgeschriebenen \
  Angaben zum Zahler oder zum Zahlungsempfänger fehlen, auszuführen, zurückzuweisen oder \
  auszusetzen ist, und welche Folgemaßnahmen angemessenerweise zu treffen sind."

def art13 : Zitat := zitat "02023R1113-20230609" "Art. 13"
  "Bei der Bewertung, ob ein Geldtransfer oder eine damit verbundene Transaktion verdächtig ist \
  und ob diese(r) der zentralen Meldestelle gemäß der Richtlinie (EU) 2015/849 zu melden ist, \
  berücksichtigt der zwischengeschaltete Zahlungsdienstleister als einen Faktor, ob Angaben zum \
  Zahler oder zum Zahlungsempfänger fehlen."

def erwg23_ausnahmen : Zitat := zitat "32023R1113" "ErwG 23"
  "Die Verwendung einer Zahlungskarte, eines E-Geld-Instruments, eines Mobiltelefons oder eines \
  anderen im Voraus oder im Nachhinein bezahlten digitalen oder IT-Geräts mit ähnlichen Merkmalen \
  für einen Geldtransfer oder einen Transfer von E-Geld-Token zwischen natürlichen Personen, die zu \
  anderen Zwecken als in Ausübung einer gewerblichen, geschäftlichen oder beruflichen Tätigkeit \
  als Verbraucher handeln, fällt dagegen in den Geltungsbereich dieser Verordnung."

def erwg29_1000eur : Zitat := zitat "32023R1113" "ErwG 29"
  "sollte bei Geldtransfers, bei denen die Überprüfung noch nicht ausgeführt worden ist, die \
  Pflicht zur Überprüfung der Richtigkeit der Angaben zum Zahler und zum Zahlungsempfänger nur bei \
  Einzelgeldtransfers, die 1 000 EUR übersteigen, bestehen, es sei denn, dass es Anhaltspunkte \
  dafür gibt, dass eine Verbindung zu anderen Geldtransfers besteht, die zusammen 1 000 EUR \
  übersteigen würden, dass das Geld als Bargeld oder anonymes E-Geld entgegengenommen oder \
  ausgezahlt wurde, oder dass hinreichende Gründe für einen Verdacht auf Geldwäsche oder \
  Terrorismusfinanzierung vorliegen."

def erwg53_arbeitstage : Zitat := zitat "32023R1113" "ErwG 53"
  "Die Anzahl der Tage, über die ein Zahlungsdienstleister verfügt, um einem Auskunftsersuchen \
  zum Zahler nachzukommen, richtet sich nach der Anzahl der vergehenden Arbeitstage im \
  Mitgliedstaat des Zahlungsdienstleisters des Zahlers."

/-! ## 1. Anwendungsbereich & Ausnahmen für Geldtransfers (Art. 1–2) -/

/-- Schwellenwert für Geldtransfers in Euro nach Art. 2 Abs. 5, Art. 5 Abs. 2, Art. 6 Abs. 2
    und Art. 7 Abs. 3–4: **1 000 EUR** (Auslösekante für Überprüfung/Vollangaben: `> 1 000 EUR`,
    Ausnahme/Erleichterung bis höchstens `≤ 1 000 EUR`). -/
def schwelleGeldtransferEuro : Nat := 1000

/-- Nachlieferungsfrist nach Art. 5 Abs. 2 UAbs. 1: **3 Arbeitstage** nach Erhalt des Antrags
    (gezählt nach Arbeitstagen im Mitgliedstaat des Zahler-ZDL, ErwG 53). -/
def nachlieferungsFristArbeitstageArt5Abs2 : Nat := 3

/-- Räumliche Konstellation der an einem Geldtransfer beteiligten Zahlungsdienstleister (Art. 2 Abs. 1,
    Art. 5 Abs. 1, Art. 6, Art. 7 Abs. 2, Art. 11 Abs. 2). -/
inductive ZdlStandortKonstellationTfr where
  /-- Alle beteiligten ZDL (Zahler, Empfänger, ggf. zwischengeschaltete) sind in der Union ansässig (Art. 5). -/
  | alleInUnion
  /-- Zahler-ZDL in der Union, Empfänger-ZDL außerhalb der Union (Art. 6: ausgehender Drittlandstransfer). -/
  | zahlerInUnionEmpfaengerDrittland
  /-- Zahler-ZDL außerhalb der Union, Empfänger-ZDL in der Union (Art. 7 Abs. 2 Buchst. b: eingehender Drittlandstransfer). -/
  | zahlerDrittlandEmpfaengerInUnion
  /-- Zahler- und Empfänger-ZDL außerhalb der Union, aber ein zwischengeschalteter ZDL in der Union (Art. 2 Abs. 1, Art. 10–13). -/
  | nurZwischengeschalteterInUnion
  /-- Kein beteiligter ZDL oder zwischengeschalteter ZDL in der Union ansässig (außerhalb Art. 2 Abs. 1). -/
  | keinerInUnion
deriving DecidableEq, Repr

/-- Art. 2 Abs. 1 Satz 1: Liegt ein räumlicher Unionsbezug vor (mindestens ein beteiligter ZDL oder
    zwischengeschalteter ZDL in der Union, unabhängig von der Währung)? -/
def hatUnionsbezugGeldtransfer : ZdlStandortKonstellationTfr → Bool
  | .keinerInUnion => false
  | _ => true

/-- Bereichsausnahme über Art. 2 Abs. 2 i. V. m. Art. 3 RL (EU) 2015/2366 (PSD2).
    Beachte die bewusste Lücke: Art. 3 **Buchst. n** PSD2 (konzerninterne Zahlungen ohne externen ZDL)
    ist in Art. 2 Abs. 2 TFR II **nicht** ausgenommen! -/
inductive Psd2AusnahmeArt2Abs2 where
  /-- Kein Ausnahmedienst nach Art. 3 PSD2. -/
  | keine
  /-- Dienst nach Art. 3 Buchst. a bis m oder o der RL (EU) 2015/2366 → ausgenommen! -/
  | psd2Art3BuchstABisMOderO
  /-- Konzerninterner Zahlungsvorgang nach Art. 3 **Buchst. n** RL (EU) 2015/2366 →
      von Art. 2 Abs. 2 TFR II NICHT ausgenommen! -/
  | psd2Art3BuchstNKonzernintern
deriving DecidableEq, Repr

/-- Greift die PSD2-Verweisausnahme des Art. 2 Abs. 2? -/
def ausgenommenNachArt2Abs2 : Psd2AusnahmeArt2Abs2 → Bool
  | .psd2Art3BuchstABisMOderO => true
  | .keine | .psd2Art3BuchstNKonzernintern => false

/-- Sachverhalt zur Karten-, E-Geld- und Mobilgeräte-Ausnahme nach Art. 2 Abs. 3 (gilt sowohl für
    Geldtransfers als auch für Transfers von E-Geld-Token i. S. d. Art. 3 Abs. 1 Nr. 7 MiCA). -/
structure KartenEGeldMobilZahlungArt2Abs3 where
  /-- Wird die Zahlung mit einer Zahlungskarte, einem E-Geld-Instrument, einem Mobiltelefon oder
      einem vergleichbaren im Voraus/Nachhinein bezahlten digitalen/IT-Gerät durchgeführt? -/
  mitKarteEGeldOderMobilgeraet : Bool
  /-- Buchst. a: Ausschließliche Verwendung zur Bezahlung von Waren oder Dienstleistungen? -/
  ausschliesslichWarenOderDienstleistungen : Bool
  /-- Buchst. b: Begleitet die Nummer der Karte, des Instruments oder Geräts alle im Zuge der
      Transaktion durchgeführten Transfers? -/
  nummerBegleitetAlleTransfers : Bool
  /-- UAbs. 2 (Rückausnahme): Transfer zwischen natürlichen Personen, die als Verbraucher außerhalb
      gewerblicher, geschäftlicher oder beruflicher Tätigkeit handeln (P2P)? -/
  p2pZwischenVerbrauchern : Bool
deriving DecidableEq, Repr

/-- Greift die Bereichsausnahme des Art. 2 Abs. 3 (kein Schwellenwert, aber Rückausnahme bei
    Verbraucher-P2P-Transfers nach UAbs. 2)? -/
def ausgenommenNachArt2Abs3 (k : KartenEGeldMobilZahlungArt2Abs3) : Bool :=
  k.mitKarteEGeldOderMobilgeraet &&
  !k.p2pZwischenVerbrauchern &&
  k.ausschliesslichWarenOderDienstleistungen &&
  k.nummerBegleitetAlleTransfers

/-- Personenbezogene Bereichsausnahme nach **Art. 2 Abs. 4 UAbs. 1**:
    Ausgenommen sind allein die technischen Dienstleister selbst als Adressaten (Papier-zu-Daten-
    Umwandler sowie bloße Nachrichten-, Unterstützungs- und Clearing- oder Abwicklungssystemanbieter),
    **nicht** hingegen die über ihre Systeme laufenden Geldtransfers der Zahlungsdienstleister! -/
inductive AkteurRolleArt2Abs4Uabs1 where
  /-- Regulärer Zahlungsdienstleister, zwischengeschalteter ZDL oder CASP → nicht ausgenommen. -/
  | zahlungsdienstleisterOderCasp
  /-- Person, die lediglich Papierdokumente im Vertrag mit einem ZDL in elektronische Daten umwandelt. -/
  | nurPapierZuDatenImVertragMitZdl
  /-- Person, die ZDL lediglich ein Nachrichten-, Unterstützungs- oder Clearing- und Abwicklungssystem bereitstellt. -/
  | nurNachrichtenUnterstuetzungsOderClearingSystemAnbieter
deriving DecidableEq, Repr

/-- Greift die personenbezogene Adressatenausnahme nach Art. 2 Abs. 4 UAbs. 1? -/
def akteurAusgenommenNachArt2Abs4Uabs1 : AkteurRolleArt2Abs4Uabs1 → Bool
  | .zahlungsdienstleisterOderCasp => false
  | .nurPapierZuDatenImVertragMitZdl
  | .nurNachrichtenUnterstuetzungsOderClearingSystemAnbieter => true

/-- Sachliche Bereichsausnahmen für Geldtransfers nach **Art. 2 Abs. 4 UAbs. 2** Buchst. a–d. -/
inductive GeldtransferAusnahmeArt2Abs4 where
  /-- Keine sachliche Transferausnahme nach Art. 2 Abs. 4 UAbs. 2 einschlägig. -/
  | keine
  /-- UAbs. 2 Buchst. a: Bargeldabhebung des Zahlers von seinem eigenen Zahlungskonto. -/
  | bargeldabhebungEigenesKonto
  /-- UAbs. 2 Buchst. b: Zahlung von Steuern, Bußgeldern oder Abgaben innerhalb eines Mitgliedstaats an Behörden. -/
  | steuernBussgelderAbgabenAnBehoerdenInMS
  /-- UAbs. 2 Buchst. c: Sowohl Zahler als auch Zahlungsempfänger sind im eigenen Namen handelnde ZDL. -/
  | beideZdlInEigenemNamen
  /-- UAbs. 2 Buchst. d: Austausch eingelesener Schecks einschl. beleglosem Scheckeinzug. -/
  | eingeleseneSchecks
deriving DecidableEq, Repr

/-- Greift eine sachliche Geldtransfer-Bereichsausnahme nach Art. 2 Abs. 4 UAbs. 2? -/
def ausgenommenNachArt2Abs4Geld : GeldtransferAusnahmeArt2Abs4 → Bool
  | .keine => false
  | _ => true

/-- Sachverhalt zur mitgliedstaatlichen Wahlrechtsausnahme nach Art. 2 Abs. 5 für
    Inlandsgeldtransfers für Waren oder Dienstleistungen bis höchstens `1 000 EUR`. -/
structure InlandsAusnahmeArt2Abs5 where
  /-- Hat der Mitgliedstaat von der Option des Art. 2 Abs. 5 Gebrauch gemacht (`none` → `.offen`)? -/
  mitgliedstaatNutztOption : Option Bool
  /-- Handelt es sich um einen Inlandsgeldtransfer innerhalb dieses Mitgliedstaats? -/
  istInlandsgeldtransfer : Bool
  /-- Können auf das Zahlungskonto des Zahlungsempfängers ausschließlich Zahlungen für die
      Lieferung von Gütern oder Dienstleistungen vorgenommen werden? -/
  empfaengerkontoNurWarenOderDienstleistungen : Bool
  /-- Buchst. a: Unterliegt der ZDL des Zahlungsempfängers der RL (EU) 2015/849 (ab 10. 7. 2027 AMLR/AMLD6)? -/
  empfaengerZdlUnterliegtAml : Bool
  /-- Buchst. b: Ist der Empfänger-ZDL in der Lage, den Transfer über eine individuelle
      Transaktionskennziffer bis zum Vertragspartner zurückzuverfolgen? -/
  rueckverfolgbarUeberKennziffer : Bool
  /-- Buchst. c: Überwiesener Betrag in ganzen Euro (`≤ 1 000 EUR`). -/
  betragEuro : Nat
deriving DecidableEq, Repr

/-- Greift die mitgliedstaatliche Ausnahme nach Art. 2 Abs. 5 (`.ja` = ausgenommen, `.nein` = nicht
    ausgenommen, `.offen` = hängt an ungeklärter nationaler Optionsausübung)? -/
def ausgenommenNachArt2Abs5 (i : InlandsAusnahmeArt2Abs5) : Ergebnis :=
  if !i.istInlandsgeldtransfer || !i.empfaengerkontoNurWarenOderDienstleistungen ||
     !i.empfaengerZdlUnterliegtAml || !i.rueckverfolgbarUeberKennziffer ||
     i.betragEuro > schwelleGeldtransferEuro then
    .nein
  else
    vonOption i.mitgliedstaatNutztOption

/-- Gesamtsachverhalt für die Anwendbarkeit der TFR II auf einen Geldtransfer nach Art. 2 Abs. 1–5. -/
structure GeldtransferGeltungsFall where
  standort : ZdlStandortKonstellationTfr
  psd2Ausnahme : Psd2AusnahmeArt2Abs2
  kartenZahlung : Option KartenEGeldMobilZahlungArt2Abs3
  ausnahmeAbs4 : GeldtransferAusnahmeArt2Abs4
  inlandsOptionAbs5 : Option InlandsAusnahmeArt2Abs5
deriving DecidableEq, Repr

/-- Prüft, ob die Verordnung (EU) 2023/1113 auf den Geldtransfer anwendbar ist (Art. 2 Abs. 1–5). -/
def geldtransferImGeltungsbereichArt2 (f : GeldtransferGeltungsFall) : Ergebnis :=
  if !hatUnionsbezugGeldtransfer f.standort then .nein
  else if ausgenommenNachArt2Abs2 f.psd2Ausnahme then .nein
  else if ausgenommenNachArt2Abs4Geld f.ausnahmeAbs4 then .nein
  else
    let kartenAusnahme : Bool :=
      match f.kartenZahlung with
      | some k => ausgenommenNachArt2Abs3 k
      | none => false
    if kartenAusnahme then .nein
    else
      match f.inlandsOptionAbs5 with
      | none => .ja
      | some i => ergebnisNicht (ausgenommenNachArt2Abs5 i)

/-! ## 2. Pflichtangaben, Überprüfung & Sprachdivergenz Art. 4 Abs. 2 Buchst. c -/

/-- Auslegungslesarten zum deutschen Übersetzungsfehler in **Art. 4 Abs. 2 Buchst. c**:
    - `enFrSystematischEmpfaengerLei`: EN „the current LEI of the payee“ / FR „l’IEJ actuel du
      bénéficiaire de fonds“ (im Einklang mit der Überschrift „Angaben zum Zahlungsempfänger“).
    - `deWortlautZahlerLei`: Wörtliche deutsche Amtsblattfassung („die aktuelle LEI des Zahlers“). -/
inductive LesartArt4Abs2BuchstC where
  | enFrSystematischEmpfaengerLei
  | deWortlautZahlerLei
deriving DecidableEq, Repr

/-- Übermittelte Angaben zum Zahler und zum Zahlungsempfänger nach Art. 4 Abs. 1–3. -/
structure GeldtransferAngabenArt4 where
  /-- Art. 4 Abs. 1 Buchst. a: Name des Zahlers vorhanden? -/
  nameZahler : Bool
  /-- Art. 4 Abs. 1 Buchst. b (oder Abs. 3): Zahlungskontonummer des Zahlers bzw. individuelle
      Transaktionskennziffer (bei kontolosem Transfer) vorhanden? -/
  kontoOderKennzifferZahler : Bool
  /-- Art. 4 Abs. 1 Buchst. c: Anschrift inkl. Land, Nummer eines amtlichen persönlichen Dokuments
      und Kundennummer ODER alternativ Geburtsdatum und Geburtsort des Zahlers vorhanden? -/
  anschriftDokumentKundeOderGeburtZahler : Bool
  /-- Art. 4 Abs. 1 Buchst. d: Feld im Zahlungsnachrichtenformat vorhanden UND vom Zahler bereitgestellt? -/
  zahlerLeiImFormatUndBereitgestellt : Bool
  /-- Art. 4 Abs. 1 Buchst. d: Aktuelle LEI (oder gleichwertige amtliche Kennung) des Zahlers übermittelt? -/
  zahlerLeiUebermittelt : Bool
  /-- Art. 4 Abs. 2 Buchst. a: Name des Zahlungsempfängers vorhanden? -/
  nameEmpfaenger : Bool
  /-- Art. 4 Abs. 2 Buchst. b (oder Abs. 3): Zahlungskontonummer des Empfängers bzw. individuelle
      Transaktionskennziffer vorhanden? -/
  kontoOderKennzifferEmpfaenger : Bool
  /-- Art. 4 Abs. 2 Buchst. c: Feld im Zahlungsnachrichtenformat vorhanden UND vom Zahler bereitgestellt? -/
  empfaengerLeiImFormatUndBereitgestellt : Bool
  /-- Art. 4 Abs. 2 Buchst. c: Aktuelle LEI (oder gleichwertige amtliche Kennung) des Zahlungsempfängers übermittelt? -/
  empfaengerLeiUebermittelt : Bool
deriving DecidableEq, Repr

/-- Erfüllt der Datensatz die Pflichtangaben zum Zahler nach Art. 4 Abs. 1 (und ggf. Abs. 3)? -/
def zahlerAngabenVollstaendigArt4Abs1 (a : GeldtransferAngabenArt4) : Bool :=
  a.nameZahler &&
  a.kontoOderKennzifferZahler &&
  a.anschriftDokumentKundeOderGeburtZahler &&
  (!a.zahlerLeiImFormatUndBereitgestellt || a.zahlerLeiUebermittelt)

/-- Erfüllt der Datensatz die Pflichtangaben zum Zahlungsempfänger nach Art. 4 Abs. 2 (und ggf. Abs. 3)
    unter der gewählten Sprachlesart `lesart` zu Buchst. c? -/
def empfaengerAngabenVollstaendigArt4Abs2 (lesart : LesartArt4Abs2BuchstC)
    (a : GeldtransferAngabenArt4) : Bool :=
  let buchstC : Bool :=
    match lesart with
    | .enFrSystematischEmpfaengerLei =>
        !a.empfaengerLeiImFormatUndBereitgestellt || a.empfaengerLeiUebermittelt
    | .deWortlautZahlerLei =>
        !a.zahlerLeiImFormatUndBereitgestellt || a.zahlerLeiUebermittelt
  a.nameEmpfaenger && a.kontoOderKennzifferEmpfaenger && buchstC

/-- Vollständiger Art.-4-Datensatz (Abs. 1, 2 und ggf. 3) unter der gewählten Sprachlesart. -/
def vollstaendigeAngabenArt4 (lesart : LesartArt4Abs2BuchstC) (a : GeldtransferAngabenArt4) : Bool :=
  zahlerAngabenVollstaendigArt4Abs1 a && empfaengerAngabenVollstaendigArt4Abs2 lesart a

/-- Vereinfachter Kerndatensatz nach Art. 5 Abs. 1 (innerunionale Transfers: zumindest Kontonummern
    beider Seiten bzw. individuelle Transaktionskennziffer nach Art. 4 Abs. 3). -/
def vereinfachteAngabenArt5Abs1 (a : GeldtransferAngabenArt4) : Bool :=
  a.kontoOderKennzifferZahler && a.kontoOderKennzifferEmpfaenger

/-- Reduzierter Datensatz für unverknüpfte Transfers `≤ 1 000 EUR` (Art. 5 Abs. 2 Buchst. b bei
    Nachlieferung sowie Art. 6 Abs. 2 bei Drittlandstransfers): Namen + Kontonummern/Kennziffer. -/
def reduzierteAngabenBis1000Art5Abs2b_6Abs2 (a : GeldtransferAngabenArt4) : Bool :=
  a.nameZahler && a.nameEmpfaenger &&
  a.kontoOderKennzifferZahler && a.kontoOderKennzifferEmpfaenger

/-- Umfang der vom Empfänger-ZDL (Art. 7 Abs. 2 Buchst. b–c, Art. 8 Abs. 1) und zwischengeschalteten
    ZDL (Art. 11 Abs. 2 Buchst. b–c, Art. 12 Abs. 1) bei Drittlandstransfers zu erkennenden
    Mindestangaben: nur Art. 4 Abs. 1 **Buchst. a, b, c** und Art. 4 Abs. 2 **Buchst. a, b**
    (OHNE die LEI nach Art. 4 Abs. 1 Buchst. d und Abs. 2 Buchst. c!). -/
def erkennungsPflichtDatensatzDrittlandArt7_11 (a : GeldtransferAngabenArt4) : Bool :=
  a.nameZahler &&
  a.kontoOderKennzifferZahler &&
  a.anschriftDokumentKundeOderGeburtZahler &&
  a.nameEmpfaenger &&
  a.kontoOderKennzifferEmpfaenger

/-- Fiktion der ausgeführten Überprüfung nach Art. 4 Abs. 5 bzw. Art. 7 Abs. 5. -/
structure AmlUeberpruefungsFiktion where
  /-- Buchst. a: Identität nach Art. 13 RL (EU) 2015/849 überprüft UND Daten nach Art. 40 aufbewahrt. -/
  identitaetNachArt13UndArt40Amld4 : Bool
  /-- Buchst. b: Art. 14 Abs. 5 RL (EU) 2015/849 (bestehende Kundenbeziehung) findet Anwendung. -/
  art14Abs5Amld4Anwendbar : Bool
deriving DecidableEq, Repr

/-- Gilt die Überprüfung nach Art. 4 Abs. 5 bzw. Art. 7 Abs. 5 bereits als ausgeführt? -/
def giltAlsUeberprueftArt4Abs5_7Abs5 (f : AmlUeberpruefungsFiktion) : Bool :=
  f.identitaetNachArt13UndArt40Amld4 || f.art14Abs5Amld4Anwendbar

/-! ## 3. Die `1 000 EUR`-Schwelle, verbundene Transfers, Bargeld & 3-Arbeitstage-Frist (Art. 4–7) -/

/-- Sachverhalt zur Prüfung der `1 000 EUR`-Schwelle und der Überprüfungspflicht bei Geldtransfers
    (Art. 4 Abs. 4–5, Art. 5 Abs. 2–3, Art. 6 Abs. 2, Art. 7 Abs. 3–5). -/
structure GeldtransferPruefungsFall where
  /-- Betrag des Einzeltransfers in ganzen Euro. -/
  einzelbetragEuro : Nat
  /-- Bestehen Anhaltspunkte für eine Verbindung zu anderen Geldtransfers (`some true` = ja,
      `some false` = nein, `none` = tatsächliche Verknüpfung ungeklärt → ggf. `.offen`)? -/
  anhaltspunkteVerbundeneTransfers : Option Bool
  /-- Gesamtsumme des fraglichen Transfers zusammen mit den verbundenen Transfers in Euro. -/
  gesamtbetragMitVerbundenenEuro : Nat
  /-- Werden die Gelder in Form von Bargeld oder anonymem E-Geld entgegengenommen (Art. 5 Abs. 3 a,
      Art. 6 Abs. 2 UAbs. 2 a) bzw. ausgezahlt (Art. 7 Abs. 4 a)? -/
  bargeldOderAnonymesEGeld : Bool
  /-- Bestehen hinreichende Gründe für einen Verdacht auf Geldwäsche oder Terrorismusfinanzierung
      (unbestimmter Rechtsbegriff → im Zweifel `.offen`)? -/
  verdachtGeldwaescheOderTerrorismus : Ergebnis
  /-- Gilt die Identitätsüberprüfung bereits nach Art. 4 Abs. 5 bzw. Art. 7 Abs. 5 als ausgeführt? -/
  amlFiktion : AmlUeberpruefungsFiktion
deriving DecidableEq, Repr

/-- Prüft, ob die `1 000 EUR`-Schwelle überschritten ist (Einzeltransfer `> 1 000 EUR` ODER
    Anhaltspunkte für verbundene Transfers mit Gesamtsumme `> 1 000 EUR`). -/
def uebersteigt1000EuroSchwelleGeld (f : GeldtransferPruefungsFall) : Ergebnis :=
  if f.einzelbetragEuro > schwelleGeldtransferEuro then
    .ja
  else if f.gesamtbetragMitVerbundenenEuro ≤ schwelleGeldtransferEuro then
    .nein
  else
    vonOption f.anhaltspunkteVerbundeneTransfers

/-- Besteht eine Pflicht des Zahler-ZDL (Art. 4 Abs. 4–5, Art. 5 Abs. 3, Art. 6 Abs. 2 UAbs. 2)
    bzw. des Empfänger-ZDL (Art. 7 Abs. 3–5) zur Überprüfung der Richtigkeit der Angaben anhand
    einer verlässlichen und unabhängigen Quelle?
    * Gilt die Überprüfung nach Art. 4 Abs. 5 / Art. 7 Abs. 5 bereits als ausgeführt → `.nein`.
    * Bei Bargeld oder anonymem E-Geld → **stets `.ja`** (auch bei `0` oder `1 EUR`!).
    * Bei Einzel- oder verbundenem Betrag `> 1 000 EUR` → `.ja`.
    * Bei `≤ 1 000 EUR` unverknüpft und ohne Bargeld/anonymes E-Geld → nur bei AML/CFT-Verdacht. -/
def ueberpruefungspflichtGeldtransfer (f : GeldtransferPruefungsFall) : Ergebnis :=
  if giltAlsUeberprueftArt4Abs5_7Abs5 f.amlFiktion then
    .nein
  else if f.bargeldOderAnonymesEGeld then
    .ja
  else
    ergebnisOder (uebersteigt1000EuroSchwelleGeld f) f.verdachtGeldwaescheOderTerrorismus

/-- Erforderlicher Informationsumfang bei Versendung eines Geldtransfers durch den Zahler-ZDL
    (Art. 4 Abs. 1–2, Art. 5 Abs. 1, Art. 6 Abs. 1–2). -/
inductive ErforderlicherDatensatzVersendung where
  /-- Art. 5 Abs. 1: Vereinfachte Übermittlung (Kontonummern bzw. individuelle Kennziffer) bei
      innerunionalen Transfers (unbeschadet der SEPA-VO-Pflichten). -/
  | vereinfachtInnerUnionArt5Abs1
  /-- Art. 6 Abs. 1: Sammeltransfer in ein Drittland (volle Angaben im Sammeltransfer,
      Kontonummer/Kennziffer des Zahlers im Einzeltransfer). -/
  | sammeltransferDrittlandArt6Abs1
  /-- Art. 6 Abs. 2: Reduzierte Angaben (Namen + Kontonummern/Kennziffer) bei unverknüpften
      Drittlandstransfers bis `1 000 EUR`. -/
  | reduziertDrittlandBis1000Art6Abs2
  /-- Art. 4 Abs. 1–3: Vollständige Angaben zu Zahler und Zahlungsempfänger. -/
  | vollstaendigArt4
  /-- Offen (z. B. wenn bei Drittlandstransfer `≤ 1 000 EUR` unklar ist, ob verbundene Transfers
      die `1 000 EUR`-Schwelle überschreiten). -/
  | offen
  /-- Zahler-ZDL ist außerhalb der Union ansässig: Art. 4–6 begründen keine Versandpflicht für
      Drittlands-Zahler-ZDL (maßgeblich sind stattdessen Art. 7–13 für nachgelagerte Unions-ZDL). -/
  | keineZahlerZdlPflichtAusserhalbUnion
deriving DecidableEq, Repr

/-- Bestimmt den vom in der Union ansässigen Zahler-ZDL bei Versendung mitzuliefernden
    Mindestdatensatz (Art. 4–6). Für Zahler-ZDL außerhalb der Union begründen Art. 4–6 keine
    unionsrechtliche Versandpflicht (`.keineZahlerZdlPflichtAusserhalbUnion`). -/
def erforderlicherVersandDatensatzZahlerZdl (standort : ZdlStandortKonstellationTfr)
    (istSammeltransferEinzigerZahler : Bool) (pruef : GeldtransferPruefungsFall) :
    ErforderlicherDatensatzVersendung :=
  match standort with
  | .alleInUnion => .vereinfachtInnerUnionArt5Abs1
  | .zahlerInUnionEmpfaengerDrittland =>
      if istSammeltransferEinzigerZahler then
        .sammeltransferDrittlandArt6Abs1
      else
        match uebersteigt1000EuroSchwelleGeld pruef with
        | .ja => .vollstaendigArt4
        | .nein => .reduziertDrittlandBis1000Art6Abs2
        | .offen => .offen
  | .zahlerDrittlandEmpfaengerInUnion
  | .nurZwischengeschalteterInUnion
  | .keinerInUnion => .keineZahlerZdlPflichtAusserhalbUnion

/-- Art. 4 Abs. 6: Darf der in der Union ansässige Zahler-ZDL den Geldtransfer ausführen?
    Verboten, solange die nach Art. 4–6 erforderlichen Angaben nicht vollständig vorliegen oder
    eine bestehende Überprüfungspflicht noch nicht erfüllt wurde.
    * Bei Sammeltransfers in Drittländer nach **Art. 6 Abs. 1** müssen die Angaben des
      Sammeltransfers **stets** nach Art. 4 Abs. 4 und 5 überprüft sein (unabhängig von der
      `1 000 EUR`-Schwelle!).
    * Für Zahler-ZDL außerhalb der Union begründet Art. 4 Abs. 6 keine Ausführungssperre (`.ja`). -/
def ausfuehrungZulaessigArt4Abs6 (lesart : LesartArt4Abs2BuchstC)
    (standort : ZdlStandortKonstellationTfr) (istSammeltransfer : Bool)
    (pruef : GeldtransferPruefungsFall) (angaben : GeldtransferAngabenArt4)
    (ueberpruefungTatsaechlichDurchgefuehrt : Bool) : Ergebnis :=
  let erfDatensatz := erforderlicherVersandDatensatzZahlerZdl standort istSammeltransfer pruef
  match erfDatensatz with
  | .keineZahlerZdlPflichtAusserhalbUnion => .ja
  | _ =>
      let datenOk : Ergebnis :=
        match erfDatensatz with
        | .vereinfachtInnerUnionArt5Abs1 => vonBool (vereinfachteAngabenArt5Abs1 angaben)
        | .sammeltransferDrittlandArt6Abs1 =>
            vonBool (vollstaendigeAngabenArt4 lesart angaben && angaben.kontoOderKennzifferZahler)
        | .reduziertDrittlandBis1000Art6Abs2 =>
            vonBool (reduzierteAngabenBis1000Art5Abs2b_6Abs2 angaben)
        | .vollstaendigArt4 => vonBool (vollstaendigeAngabenArt4 lesart angaben)
        | .offen =>
            if vollstaendigeAngabenArt4 lesart angaben then .ja
            else if !reduzierteAngabenBis1000Art5Abs2b_6Abs2 angaben then .nein
            else .offen
        | .keineZahlerZdlPflichtAusserhalbUnion => .ja
      let pruefungOk : Ergebnis :=
        match erfDatensatz with
        | .sammeltransferDrittlandArt6Abs1 =>
            -- Art. 6 Abs. 1 verlangt Überprüfung nach Art. 4 Abs. 4–5 ohne Betragsschwelle!
            vonBool (ueberpruefungTatsaechlichDurchgefuehrt ||
                     giltAlsUeberprueftArt4Abs5_7Abs5 pruef.amlFiktion)
        | _ =>
            if ueberpruefungTatsaechlichDurchgefuehrt then .ja
            else ergebnisNicht (ueberpruefungspflichtGeldtransfer pruef)
      ergebnisUnd datenOk pruefungOk

/-- Prüft die 3-Arbeitstage-Nachlieferungsfrist nach Art. 5 Abs. 2 UAbs. 1 (`≤ 3` Arbeitstage im
    Mitgliedstaat des Zahler-ZDL, ErwG 53). -/
def nachlieferungFristgerechtArt5Abs2 (verstricheneArbeitstage : Nat) : Bool :=
  verstricheneArbeitstage ≤ nachlieferungsFristArbeitstageArt5Abs2

/-- Auf Antrag nach Art. 5 Abs. 2 binnen `3` Arbeitstagen nachzuliefernder Umfang:
    - bei `> 1 000 EUR` (auch verbunden): volle Angaben nach Art. 4 (Buchst. a);
    - bei `≤ 1 000 EUR` unverknüpft: Namen + Kontonummern/Kennziffer (Buchst. b). -/
def nachlieferungAusreichendArt5Abs2 (lesart : LesartArt4Abs2BuchstC)
    (pruef : GeldtransferPruefungsFall) (angaben : GeldtransferAngabenArt4)
    (verstricheneArbeitstage : Nat) : Ergebnis :=
  if !nachlieferungFristgerechtArt5Abs2 verstricheneArbeitstage then
    .nein
  else
    match uebersteigt1000EuroSchwelleGeld pruef with
    | .ja => vonBool (vollstaendigeAngabenArt4 lesart angaben)
    | .nein => vonBool (reduzierteAngabenBis1000Art5Abs2b_6Abs2 angaben)
    | .offen =>
        if vollstaendigeAngabenArt4 lesart angaben then .ja
        else if !reduzierteAngabenBis1000Art5Abs2b_6Abs2 angaben then .nein
        else .offen

/-! ## 4. Pflichten des Empfänger-ZDL (Art. 7–9) & zwischengeschalteter ZDL (Art. 10–13) -/

/-- Rolle des nachgelagerten Zahlungsdienstleisters im Zahlungsverkehr. -/
inductive NachgelagerterZdlRolle where
  /-- Zahlungsdienstleister des Zahlungsempfängers (Art. 7–9). -/
  | empfaengerZdl
  /-- Zwischengeschalteter Zahlungsdienstleister (Art. 10–13). -/
  | zwischengeschalteterZdl
deriving DecidableEq, Repr

/-- Art. 7 Abs. 1–2 & Art. 11 Abs. 1–2: Fehlen nach dem gesetzlichen Prüfprogramm Pflichtangaben
    oder wurden unzulässige Zeichen/Einträge verwendet?
    * Alle ZDL in der Union: Maßstab Art. 5 Abs. 1 (Kontonummern bzw. Kennziffer).
    * Mindestens ein ZDL außerhalb der Union: Maßstab Art. 4 Abs. 1 Buchst. a–c und Abs. 2 Buchst. a–b
      (bzw. bei Art. 6 Abs. 2 Drittland `≤ 1 000 EUR` unverknüpft nach Art. 8 Abs. 1 / Art. 12 Abs. 1
      auch der reduzierte Art.-6-Abs.-2-Satz; beachte die Auslassung der LEI in Art. 7 Abs. 2 / Art. 11 Abs. 2). -/
def angabenFehlenNachArt7_11 (standort : ZdlStandortKonstellationTfr)
    (zulaessigeSystemzeichenVerwendet : Bool) (angaben : GeldtransferAngabenArt4) : Bool :=
  !zulaessigeSystemzeichenVerwendet ||
  match standort with
  | .alleInUnion => !vereinfachteAngabenArt5Abs1 angaben
  | _ => !erkennungsPflichtDatensatzDrittlandArt7_11 angaben

/-- Art. 8 Abs. 1 UAbs. 2 & Art. 12 Abs. 1 UAbs. 2: Besteht eine Reaktionspflicht (Zurückweisung oder
    Nachforderung auf risikoorientierter Grundlage), sobald fehlende/unvollständige Angaben erkannt
    werden? Die konkrete Auswahl zwischen Zurückweisung, Aussetzung und Nachforderung vor/nach
    Gutschrift ist ein unbestimmter risikoorientierter Ermessensspielraum und bleibt ehrlich `.offen`. -/
def reaktionspflichtFehlendeAngabenArt8_12 (angabenFehlen : Bool) : Bool :=
  angabenFehlen

/-- Konkrete Auswahl der Folgemaßnahme (Ausführung, Zurückweisung, Aussetzung, Nachforderung) nach
    Art. 8 Abs. 1 / Art. 12 Abs. 1: ohne feststehende risikobasierte Behörden- oder Institutsbewertung
    stets ehrlich `.offen`, wenn Angaben fehlen; bei vollständigen Angaben kein Zurückweisungsgrund (`.nein`). -/
def zurueckweisungZwingendArt8Abs1_12Abs1 (angabenFehlen : Bool) : Ergebnis :=
  if angabenFehlen then .offen else .nein

/-- Art. 8 Abs. 2 & Art. 12 Abs. 2: Bei **wiederholtem** Versäumnis eines vorgelagerten ZDL sind
    Eskalationsmaßnahmen (Verwarnung/Fristsetzung oder direkte Zurückweisung/Beschränkung/Beendigung)
    **und zwingend** eine Meldung an die zuständige AML/CFT-Aufsichtsbehörde vorgeschrieben. -/
structure WiederholtesVersaeumnisFallArt8_12 where
  wiederholtesVersaeumnisVorliegend : Bool
  verwarnungOderFristsetzungErfolgt : Bool
  weitereInformationAusgeblieben : Bool
  direkteZurueckweisungBeschraenkungOderBeendigung : Bool
  behoerdenmeldungErfolgt : Bool
deriving DecidableEq, Repr

/-- Erfüllt der Empfänger-ZDL bzw. zwischengeschaltete ZDL die Pflichten nach Art. 8 Abs. 2 bzw.
    Art. 12 Abs. 2 bei wiederholten Versäumnissen? -/
def eskalationKonformArt8Abs2_12Abs2 (w : WiederholtesVersaeumnisFallArt8_12) : Bool :=
  if !w.wiederholtesVersaeumnisVorliegend then true
  else
    let massnahmeOk : Bool :=
      w.direkteZurueckweisungBeschraenkungOderBeendigung ||
      (w.verwarnungOderFristsetzungErfolgt && !w.weitereInformationAusgeblieben)
    massnahmeOk && w.behoerdenmeldungErfolgt

/-- Art. 9 & Art. 13: Fehlende oder unvollständige Angaben sind zwingend als *ein Faktor* in die
    Verdachtsbewertung einzustellen; ob der Transfer insgesamt der FIU zu melden ist, bleibt ohne
    vollständige Einzelfallbewertung ehrlich `.offen`. -/
def verdachtsmeldungFiuArt9_13 (angabenFehlenOderUnvollstaendig : Bool)
    (gesamtverdachtBewertung : Option Bool) : Ergebnis :=
  match gesamtverdachtBewertung with
  | some true => .ja
  | some false => if angabenFehlenOderUnvollstaendig then .offen else .nein
  | none => .offen

/-! ## 5. Beidseitige Grenzsätze, Kontrast- und Divergenztheoreme (Art. 1–13) -/

/-- Beispiel-Grundfall für die `1 000 EUR`-Schwelle bei Geldtransfers (ohne Bargeld, ohne Verdacht,
    ohne bereits ausgeführte AMLD4-Prüfung). -/
def basisGeldtransferFall (einzel gesamt : Nat) (verbunden : Option Bool := some false) :
    GeldtransferPruefungsFall where
  einzelbetragEuro := einzel
  anhaltspunkteVerbundeneTransfers := verbunden
  gesamtbetragMitVerbundenenEuro := gesamt
  bargeldOderAnonymesEGeld := false
  verdachtGeldwaescheOderTerrorismus := .nein
  amlFiktion := { identitaetNachArt13UndArt40Amld4 := false, art14Abs5Amld4Anwendbar := false }

/-- Beidseitiger Grenzsatz zur `1 000 EUR`-Schwelle im Fiat-Geldtransfer (Art. 4 Abs. 4, Art. 5
    Abs. 2–3, Art. 6 Abs. 2, Art. 7 Abs. 3–4): `999 EUR` und exakt `1 000 EUR` lösen keine
    Überprüfungspflicht aus (`.nein`), ab `1 001 EUR` greift die Überprüfungspflicht (`.ja`). -/
theorem schwelle_1000_fiat_beidseitig :
    ueberpruefungspflichtGeldtransfer (basisGeldtransferFall 999 999) = .nein ∧
    ueberpruefungspflichtGeldtransfer (basisGeldtransferFall 1000 1000) = .nein ∧
    ueberpruefungspflichtGeldtransfer (basisGeldtransferFall 1001 1001) = .ja := by
  decide

/-- Charakterisierung der `1 000 EUR`-Schwelle für unverknüpfte Einzeltransfers. -/
theorem schwelle_1000_einzeltransfer_iff (b : Nat) :
    uebersteigt1000EuroSchwelleGeld (basisGeldtransferFall b b) = .ja ↔ 1000 < b := by
  unfold uebersteigt1000EuroSchwelleGeld basisGeldtransferFall schwelleGeldtransferEuro
  by_cases h : b > 1000
  · simp [h]
  · have hle : b ≤ 1000 := Nat.le_of_not_lt h
    simp [h, hle]

/-- Verknüpfungsschutz („Smurfing“-Sperre) bei Fiat-Geldtransfers (Art. 5 Abs. 2, Art. 6 Abs. 2,
    Art. 7 Abs. 3–4):
    * Zwei verbundene Transfers à `500 EUR` (`1 000 EUR` gesamt) bleiben unterhalb der Schwelle (`.nein`).
    * Zwei verbundene Transfers à `501 EUR` (`1 002 EUR` gesamt) oder `600 EUR` (`1 200 EUR` gesamt)
      lösen die volle Überprüfungspflicht aus (`.ja`).
    * Bei ungeklärten Anhaltspunkten einer Verbindung (`none`) und Gesamtsumme `> 1 000 EUR` bleibt
      das Ergebnis ehrlich `.offen`. -/
theorem smurfing_verbundene_transfers_fiat :
    ueberpruefungspflichtGeldtransfer (basisGeldtransferFall 500 1000 (some true)) = .nein ∧
    ueberpruefungspflichtGeldtransfer (basisGeldtransferFall 501 1002 (some true)) = .ja ∧
    ueberpruefungspflichtGeldtransfer (basisGeldtransferFall 600 1200 (some true)) = .ja ∧
    ueberpruefungspflichtGeldtransfer (basisGeldtransferFall 600 1200 none) = .offen := by
  decide

/-- Ausnahmslose Überprüfungspflicht bei Bargeld oder anonymem E-Geld (Art. 5 Abs. 3 Buchst. a,
    Art. 6 Abs. 2 UAbs. 2 Buchst. a, Art. 7 Abs. 4 Buchst. a):
    Für JEDEN Betrag `b : Nat` (selbst `0 EUR` oder `1 EUR`) erzwingt die Entgegennahme/Auszahlung
    in Bargeld oder anonymem E-Geld die Überprüfung, solange keine AMLD4-Fiktion greift. -/
theorem bargeld_und_anonymes_egeld_immer_pruefpflichtig (b : Nat) :
    ueberpruefungspflichtGeldtransfer
      { basisGeldtransferFall b b with bargeldOderAnonymesEGeld := true } = .ja := by
  simp [ueberpruefungspflichtGeldtransfer, giltAlsUeberprueftArt4Abs5_7Abs5, basisGeldtransferFall]

/-- Die AMLD4-Überprüfungsfiktion (Art. 4 Abs. 5 / Art. 7 Abs. 5) erledigt die erneute
    Überprüfungspflicht unabhängig von Betrag und Zahlungsmittel. -/
theorem aml_fiktion_erledigt_ueberpruefung (f : GeldtransferPruefungsFall)
    (h : giltAlsUeberprueftArt4Abs5_7Abs5 f.amlFiktion = true) :
    ueberpruefungspflichtGeldtransfer f = .nein := by
  simp [ueberpruefungspflichtGeldtransfer, h]

/-- Beidseitiger Grenzsatz zur `3`-Arbeitstage-Nachlieferungsfrist nach Art. 5 Abs. 2:
    `3` Arbeitstage sind fristgerecht (`true`), `4` Arbeitstage überschreiten die Frist (`false`). -/
theorem art5_abs2_drei_arbeitstage_kante :
    nachlieferungFristgerechtArt5Abs2 0 = true ∧
    nachlieferungFristgerechtArt5Abs2 3 = true ∧
    nachlieferungFristgerechtArt5Abs2 4 = false := by
  decide

theorem nachlieferungFristgerechtArt5Abs2_iff (t : Nat) :
    nachlieferungFristgerechtArt5Abs2 t = true ↔ t ≤ 3 := by
  by_cases h : t ≤ 3 <;>
    simp [nachlieferungFristgerechtArt5Abs2, nachlieferungsFristArbeitstageArt5Abs2, h]

/-- Beidseitiger Grenzsatz zu Art. 2 Abs. 5 (mitgliedstaatliche Inlandsausnahme für
    Waren- und Dienstleistungskonten): `1 000 EUR` ausgenommen, `1 001 EUR` nicht ausgenommen;
    bei unbekannter mitgliedstaatlicher Ausübung (`none`) ehrlich `.offen`. -/
theorem art2_abs5_inland_1000_kante :
    let basis (b : Nat) (opt : Option Bool) : InlandsAusnahmeArt2Abs5 :=
      { mitgliedstaatNutztOption := opt
      , istInlandsgeldtransfer := true
      , empfaengerkontoNurWarenOderDienstleistungen := true
      , empfaengerZdlUnterliegtAml := true
      , rueckverfolgbarUeberKennziffer := true
      , betragEuro := b }
    ausgenommenNachArt2Abs5 (basis 999 (some true)) = .ja ∧
    ausgenommenNachArt2Abs5 (basis 1000 (some true)) = .ja ∧
    ausgenommenNachArt2Abs5 (basis 1001 (some true)) = .nein ∧
    ausgenommenNachArt2Abs5 (basis 1000 (some false)) = .nein ∧
    ausgenommenNachArt2Abs5 (basis 1000 none) = .offen := by
  decide

/-- Art. 2 Abs. 3: Rückausnahme für Verbraucher-P2P-Transfers mit Karte, E-Geld oder Mobiltelefon:
    Während eine reine Waren- und Dienstleistungszahlung mit übermittelter Kartennummer ausgenommen ist
    (`.nein`), fällt ein P2P-Transfer zwischen Verbrauchern über dasselbe Instrument in den
    Anwendungsbereich der Verordnung (`.ja`). -/
theorem art2_abs3_p2p_verbraucher_rueckausnahme :
    let warenkauf : GeldtransferGeltungsFall :=
      { standort := .alleInUnion
      , psd2Ausnahme := .keine
      , kartenZahlung := some
          { mitKarteEGeldOderMobilgeraet := true
          , ausschliesslichWarenOderDienstleistungen := true
          , nummerBegleitetAlleTransfers := true
          , p2pZwischenVerbrauchern := false }
      , ausnahmeAbs4 := .keine
      , inlandsOptionAbs5 := none }
    let p2pVerbraucher : GeldtransferGeltungsFall :=
      { warenkauf with
        kartenZahlung := some
          { mitKarteEGeldOderMobilgeraet := true
          , ausschliesslichWarenOderDienstleistungen := true
          , nummerBegleitetAlleTransfers := true
          , p2pZwischenVerbrauchern := true } }
    geldtransferImGeltungsbereichArt2 warenkauf = .nein ∧
    geldtransferImGeltungsbereichArt2 p2pVerbraucher = .ja := by
  decide

/-- Art. 2 Abs. 2: Bewusste Nicht-Ausnahme konzerninterner Zahlungen (PSD2 Art. 3 Buchst. n)
    gegenüber den ausgenommenen PSD2-Diensten (Art. 3 Buchst. a–m und o). -/
theorem art2_abs2_konzernintern_nicht_ausgenommen :
    ausgenommenNachArt2Abs2 .psd2Art3BuchstABisMOderO = true ∧
    ausgenommenNachArt2Abs2 .psd2Art3BuchstNKonzernintern = false := by
  decide

/-- Konkreter Zeuge & Divergenztheorem zum deutschen Übersetzungsfehler in **Art. 4 Abs. 2
    Buchst. c** („LEI des Zahlers“ statt EN „LEI of the payee“ / FR „IEJ du bénéficiaire“):
    1. Wird die LEI des Zahlers übermittelt, fehlt aber die vom Zahler bereitgestellte LEI des
       Zahlungsempfängers im vorhandenen Feld, genügt der Datensatz wörtlich der deutschen Fassung
       (`true`), verletzt aber die verbindliche systematische EN/FR-Lesart (`false`).
    2. Umgekehrt: Fehlt die vom Zahler bereitgestellte LEI des *Zahlers* im vorhandenen Feld,
       während keine Empfänger-LEI bereitgestellt wurde, versagt die wörtliche deutsche Fassung
       (`false`), während die systematische EN/FR-Lesart Art. 4 Abs. 2 erfüllt (`true`, der Mangel
       liegt allein in Art. 4 Abs. 1 Buchst. d). -/
theorem art4_abs2c_de_vs_enFr_lei_divergenz :
    let datenOhneEmpfaengerLei : GeldtransferAngabenArt4 :=
      { nameZahler := true
      , kontoOderKennzifferZahler := true
      , anschriftDokumentKundeOderGeburtZahler := true
      , zahlerLeiImFormatUndBereitgestellt := true
      , zahlerLeiUebermittelt := true
      , nameEmpfaenger := true
      , kontoOderKennzifferEmpfaenger := true
      , empfaengerLeiImFormatUndBereitgestellt := true
      , empfaengerLeiUebermittelt := false }
    let datenOhneZahlerLei : GeldtransferAngabenArt4 :=
      { datenOhneEmpfaengerLei with
        zahlerLeiImFormatUndBereitgestellt := true
      , zahlerLeiUebermittelt := false
      , empfaengerLeiImFormatUndBereitgestellt := false
      , empfaengerLeiUebermittelt := false }
    (empfaengerAngabenVollstaendigArt4Abs2 .deWortlautZahlerLei datenOhneEmpfaengerLei = true ∧
     empfaengerAngabenVollstaendigArt4Abs2 .enFrSystematischEmpfaengerLei datenOhneEmpfaengerLei = false) ∧
    (empfaengerAngabenVollstaendigArt4Abs2 .deWortlautZahlerLei datenOhneZahlerLei = false ∧
     empfaengerAngabenVollstaendigArt4Abs2 .enFrSystematischEmpfaengerLei datenOhneZahlerLei = true) := by
  decide

/-- Art. 2 Abs. 4 UAbs. 1 ist eine personenbezogene Adressatenausnahme, keine Transferausnahme:
    Der bloße Anbieter eines Nachrichten- oder Clearingsystems ist selbst ausgenommen (`true`),
    während ein Zahlungsdienstleister nicht ausgenommen ist (`false`) und der über das System
    laufende Geldtransfer im Anwendungsbereich der TFR II bleibt (`.ja`). -/
theorem art2_abs4_uabs1_personenausnahme_nicht_transferausnahme :
    let transferUeberClearingSystem : GeldtransferGeltungsFall :=
      { standort := .alleInUnion
      , psd2Ausnahme := .keine
      , kartenZahlung := none
      , ausnahmeAbs4 := .keine
      , inlandsOptionAbs5 := none }
    akteurAusgenommenNachArt2Abs4Uabs1 .nurNachrichtenUnterstuetzungsOderClearingSystemAnbieter = true ∧
    akteurAusgenommenNachArt2Abs4Uabs1 .nurPapierZuDatenImVertragMitZdl = true ∧
    akteurAusgenommenNachArt2Abs4Uabs1 .zahlungsdienstleisterOderCasp = false ∧
    geldtransferImGeltungsbereichArt2 transferUeberClearingSystem = .ja := by
  decide

/-- Art. 6 Abs. 1 (Sammeltransfer in Drittland): Die Überprüfungspflicht nach Art. 4 Abs. 4 und 5
    gilt bei Sammeltransfers **ohne Betragsschwelle** — auch ein Sammeltransfer von `500 EUR` darf
    ohne erfolgte Überprüfung bzw. Art.-4-Abs.-5-Fiktion nicht ausgeführt werden (`.nein`), mit
    Überprüfung oder Fiktion hingegen schon (`.ja`). -/
theorem art6_abs1_sammeltransfer_immer_ueberpruefungspflichtig :
    let vollDaten : GeldtransferAngabenArt4 :=
      { nameZahler := true
      , kontoOderKennzifferZahler := true
      , anschriftDokumentKundeOderGeburtZahler := true
      , zahlerLeiImFormatUndBereitgestellt := false
      , zahlerLeiUebermittelt := false
      , nameEmpfaenger := true
      , kontoOderKennzifferEmpfaenger := true
      , empfaengerLeiImFormatUndBereitgestellt := false
      , empfaengerLeiUebermittelt := false }
    let fall500MitFiktion : GeldtransferPruefungsFall :=
      { basisGeldtransferFall 500 500 with
        amlFiktion := { identitaetNachArt13UndArt40Amld4 := true, art14Abs5Amld4Anwendbar := false } }
    ausfuehrungZulaessigArt4Abs6 .enFrSystematischEmpfaengerLei .zahlerInUnionEmpfaengerDrittland
      true (basisGeldtransferFall 500 500) vollDaten false = .nein ∧
    ausfuehrungZulaessigArt4Abs6 .enFrSystematischEmpfaengerLei .zahlerInUnionEmpfaengerDrittland
      true (basisGeldtransferFall 500 500) vollDaten true = .ja ∧
    ausfuehrungZulaessigArt4Abs6 .enFrSystematischEmpfaengerLei .zahlerInUnionEmpfaengerDrittland
      true fall500MitFiktion vollDaten false = .ja := by
  decide

/-- Art. 4–6 begründen keine Versandpflicht für außerhalb der Union ansässige Zahler-ZDL
    (maßgeblich sind in diesen Konstellationen die Empfangs- und Zwischenpflichten nach Art. 7–13). -/
theorem art4_6_keine_versandpflicht_fuer_drittlands_zahler_zdl (b : Nat) :
    erforderlicherVersandDatensatzZahlerZdl .zahlerDrittlandEmpfaengerInUnion false
      (basisGeldtransferFall b b) = .keineZahlerZdlPflichtAusserhalbUnion ∧
    erforderlicherVersandDatensatzZahlerZdl .nurZwischengeschalteterInUnion false
      (basisGeldtransferFall b b) = .keineZahlerZdlPflichtAusserhalbUnion ∧
    erforderlicherVersandDatensatzZahlerZdl .keinerInUnion false
      (basisGeldtransferFall b b) = .keineZahlerZdlPflichtAusserhalbUnion := by
  simp [erforderlicherVersandDatensatzZahlerZdl]

/-- Art. 7 Abs. 2 / Art. 11 Abs. 2 LEI-Erkennungslücke: Selbst wenn das Nachrichtenfeld existiert
    und der Zahler beide LEIs bereitgestellt hat, sie aber beide fehlen, meldet das
    Erkennungsverfahren nach Art. 7 Abs. 2 Buchst. b / Art. 11 Abs. 2 Buchst. b keinen Mangel
    (`false`), weil Art. 7 Abs. 2 / Art. 11 Abs. 2 nur Art. 4 Abs. 1 Buchst. a–c und Abs. 2
    Buchst. a–b (nicht 1 d / 2 c) referenzieren! -/
theorem art7_11_lei_nicht_in_erkennungspflicht :
    let datenOhneBeideLeis : GeldtransferAngabenArt4 :=
      { nameZahler := true
      , kontoOderKennzifferZahler := true
      , anschriftDokumentKundeOderGeburtZahler := true
      , zahlerLeiImFormatUndBereitgestellt := true
      , zahlerLeiUebermittelt := false
      , nameEmpfaenger := true
      , kontoOderKennzifferEmpfaenger := true
      , empfaengerLeiImFormatUndBereitgestellt := true
      , empfaengerLeiUebermittelt := false }
    vollstaendigeAngabenArt4 .enFrSystematischEmpfaengerLei datenOhneBeideLeis = false ∧
    angabenFehlenNachArt7_11 .zahlerDrittlandEmpfaengerInUnion true datenOhneBeideLeis = false := by
  decide

/-- Art. 8 Abs. 2 / Art. 12 Abs. 2: Ohne Meldung an die zuständige AML/CFT-Behörde ist die
    Reaktion auf wiederholte Versäumnisse eines vorgelagerten ZDL stets unzureichend (`false`). -/
theorem art8_12_wiederholtes_versaeumnis_fordert_behoerdenmeldung
    (w : WiederholtesVersaeumnisFallArt8_12)
    (hw : w.wiederholtesVersaeumnisVorliegend = true)
    (hm : w.behoerdenmeldungErfolgt = false) :
    eskalationKonformArt8Abs2_12Abs2 w = false := by
  simp [eskalationKonformArt8Abs2_12Abs2, hw, hm]

end EuLawLean.Geldtransfer
