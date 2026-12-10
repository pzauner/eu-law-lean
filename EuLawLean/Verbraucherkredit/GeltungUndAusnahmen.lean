import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Verbraucherkreditrichtlinie (CCD2): Geltungsbereich, Ausnahmen, BNPL und Übergangsrecht (Art. 1–3, 42–43, 47–48, Anhang IV RL (EU) 2023/2225)

Rechtsakt: Richtlinie (EU) 2023/2225 des Europäischen Parlaments und des Rates vom 18. Oktober 2023
über Verbraucherkreditverträge und zur Aufhebung der Richtlinie 2008/48/EG (ABl. L 2225 vom
30. 10. 2023, S. 1), konsolidierte Fassung vom 30. 10. 2023 einschließlich Berichtigung ABl. L 90798
vom 22. 9. 2026, S. 1 (`02023L2225-20231030`; Erwägungsgründe aus der Amtsblatt-Erstfassung
`32023L2225`).

Berichtigungs- und Redaktionshinweise (`02023L2225-20231030` vs. `32023L2225`):
* Die Berichtigung ABl. L 90798 vom 22. 9. 2026 hat in **Art. 2 Abs. 7** den Binnenverweis von
  „Buchstaben a bis h sowie l und r“ auf „Buchstaben a bis h sowie l und s“ korrigiert (Recht auf
  vorzeitige Rückzahlung nach Art. 21 Abs. 1 UAbs. 1 Buchst. s statt verbundene Kreditverträge nach
  Buchst. r), in **Art. 3 Nr. 20 Buchst. a** den Wortlaut geglättet und in **Art. 10 Abs. 5
  Buchst. d** den Verweis von „Anhang III Teil II Buchstabe b“ auf „Anhang III Teil II Buchstabe c“
  berichtigt (während Anhang I Teil „Zusätzliche Informationen“ Nr. 1 den Verweis auf Buchstabe b
  unberichtigt fortführt).
* In **Art. 2 Abs. 2 Buchst. h UAbs. 2 Ziff. i** enthält die deutsche Fassung das redaktionelle
  Kasusversehen „noch erwirbt ein Dritter ein Zahlungsanspruch“ (statt „einen Zahlungsanspruch“);
  in **Art. 2 Abs. 2 Buchst. e** steht „Nummer l“ (Kleinbuchstabe L statt Ziffer 1). Die wörtlichen
  Zitate geben den amtlichen Konsolidierungstext originalgetreu wieder.

Modelliert:
* **Art. 1 und Art. 3 Nr. 1–3, 10, 12, 18–20**: Gegenstand, Begriffe Verbraucher, Kreditgeber,
  Kreditvertrag (einschließlich der Bereichsausnahme für wiederkehrende Waren- oder Dienstleistungs-
  lieferungen gegen Teilzahlung in Nr. 3 Hs. 2), Gesamtkreditbetrag, Kreditvermittler,
  Überziehungsmöglichkeit, Überschreitung und verbundener Kreditvertrag.
* **Art. 2 Abs. 1, Abs. 2 Buchst. a–l und Abs. 3 i. V. m. ErwG 15–17, 20**:
  - Erstmalige Einbeziehung bisher nach RL 2008/48/EG ausgenommener Kredite: **Kleinkredite unter
    200 EUR**, **zins- und gebührenfreie Kredite** (insbesondere BNPL-Drittfinanzierungen),
    **kurzfristige Kredite binnen 3 Monaten mit geringen Kosten**, **Überziehungsmöglichkeiten mit
    Rückzahlung binnen 1 Monat** sowie **Miet- und Leasingverträge mit Kaufoption**.
  - **100 000-EUR-Obergrenze** (Art. 2 Abs. 2 Buchst. c, angehoben gegenüber 75 000 EUR in
    RL 2008/48/EG) mit der **Renovierungs-Rückausnahme** in Art. 2 Abs. 3 für unbesicherte
    Wohnimmobilien-Renovierungskredite über 100 000 EUR; Abgrenzung zu Wohnimmobilienkrediten
    (Buchst. a–b, RL 2014/17/EU) sowie allen übrigen Ausnahmen (Buchst. d–g, i–k).
  - **Enge Zahlungsaufschub- / BNPL-Ausnahme in Art. 2 Abs. 2 Buchst. h (UAbs. 1 vs. UAbs. 2)**:
    * Allgemeine Lieferanten-Zahlungsaufschübe (KMU oder rein stationäre Nicht-KMU ohne
      ISS-Fernabsatzangebot): zins- und gebührenfrei (außer begrenzten Verzugskosten nach
      nationalem Recht), **binnen 50 Tagen** nach Lieferung/Erbringung, ohne Kreditangebot eines
      Dritten (UAbs. 1).
    * Nicht-KMU-Anbieter, die Dienste der Informationsgesellschaft (RL (EU) 2015/1535) für
      Verbraucher-Fernabsatzverträge (Art. 2 Nr. 7 RL 2011/83/EU) **überhaupt anbieten**
      (anbieterbezogenes Kriterium in UAbs. 2 — erfasst damit auch **stationäre / In-Store-**
      Zahlungsaufschübe von Omnichannel-Großhändlern, nicht nur den Online-Checkout!): verschärft
      auf **binnen 14 Tagen** und ausdrückliche Rückausnahme, sobald ein Dritter einen Kredit
      anbietet **oder einen Zahlungsanspruch erwirbt** (Factoring / BNPL-Zwischenschaltung,
      UAbs. 2).
* **Teilweise Anwendung und mitgliedstaatliche Öffnungsklauseln (Art. 2 Abs. 4–8)**:
  - Überschreitungen (Abs. 4: reduzierter Artikelkatalog, Art. 18 fakultativ abbedingbar),
  - Debitkarten mit Zahlungsaufschub (Abs. 5: MS-Ausnahme bei Kredit- oder Zahlungsinstitut, ≤ 40 Tage,
    zinsfrei mit geringen Zahlungsdienstgebühren),
  - gemeinnützige Mitglieder-Organisationen (Abs. 6: reduzierter Katalog sowie Totalausnahme bei
    < 1 % Marktanteil),
  - Stundungs- oder Umschuldungsvereinbarungen bei Zahlungsschwierigkeiten (Abs. 7: reduzierter Katalog),
  - fakultative Erleichterungen für < 200 EUR, zins- und gebührenfreie Kredite und ≤ 3 Monate mit
    geringen Kosten (Abs. 8: Abbedingung nur einzelner Werbe- und Informationsangaben, keine
    Herausnahme aus dem Anwendungsbereich!).
* **Art. 42 Abs. 1, Art. 43 Abs. 1–2, Art. 47–48 und Anhang IV**:
  - Vollharmonisierung und Unabdingbarkeit einschließlich Umgehungsverbot (Art. 43 Abs. 2),
  - Umsetzungsfrist 20. November 2025 und **Geltungsbeginn / Aufhebung der RL 2008/48/EG zum
    20. November 2026** (`20261120`),
  - **Prüfungsreihenfolge**: Sachliche Bereichsausnahmen (Art. 2 Abs. 2 Buchst. a–k, Art. 3 Nr. 3
    Hs. 2, Art. 2 Abs. 5–6 Totalausnahmen) werden **vor** den Übergangsregeln des Art. 2 Abs. 2
    Buchst. l / Art. 47 geprüft — ein bestehender unbefristeter grundpfandrechtlich besicherter
    Immobilienkredit wird niemals Art. 23, 24, 25, 28 oder 39 CCD2 unterworfen.
  - Übergangsregime für am 20. 11. 2026 bestehende Altverträge: Fortgeltung der RL 2008/48/EG
    **nur**, soweit der Vertrag überhaupt dem Anwendungsbereich der RL 2008/48/EG unterlag
    (insbesondere `200 EUR ≤ Betrag ≤ 75 000 EUR` [vorbehaltlich Renovierungs-Rückausnahme],
    nicht zins- und gebührenfrei, nicht ≤ 3 Monate mit geringen Kosten, sowie sonstige
    2008/48-Kriterien); für sachlich erfasste bestehende **unbefristete** Altverträge gelten
    sofort Art. 23, 24, Art. 25 Abs. 1 Satz 2 und Abs. 2, Art. 28 und 39 CCD2 (abgeleitet aus dem
    abschließenden Normkatalog `katalogArt47UAbs3`, unter Aussparung u. a. von Art. 25 Abs. 4–5,
    Art. 31 und Art. 35!),
  - Entsprechungstabelle nach Art. 47 UAbs. 4 i. V. m. Anhang IV (Brücke u. a. für den Altverweis
    in VRRL Art. 15 Abs. 1 auf Art. 15 RL 2008/48/EG → Art. 27 RL (EU) 2023/2225).

Lesarten:
* `LesartStichtag20261120`: Stichtagsüberlappung am **20. November 2026** (`20261120`) zwischen
  Art. 2 Abs. 2 Buchst. l / Art. 47 UAbs. 2 („Kreditverträge, die am 20. November 2026 bestehen“;
  EN: „existing on 20 November 2026“, FR: „en cours le 20 novembre 2026“) einerseits und Art. 48
  Abs. 1 UAbs. 2 („wenden diese Vorschriften ab dem 20. November 2026 an“) andererseits:
  - `bestehendVorTagesbeginn`: Altverträge sind nur Verträge mit Abschluss vor Tagesbeginn des
    20. 11. 2026 (`abschlussdatum < 20261120`); Neuabschlüsse am 20. 11. 2026 unterliegen bereits
    voll der CCD2.
  - `bestehendEinschliesslichStichtag`: Streng wortlautorientierte Lesart von „am 20. November 2026
    bestehen“ (`abschlussdatum ≤ 20261120`), sodass erst ab dem 21. 11. 2026 (`20261121`) zweifelsfrei
    Neurecht gilt.
* `LesartForderungskaufAbs2h`: In Art. 2 Abs. 2 Buchst. h schließt **UAbs. 2 Ziff. i** (Nicht-KMU
  mit ISS-Fernabsatzangebot) den Zahlungsaufschub ausdrücklich aus, wenn „ein Dritter ein
  Zahlungsanspruch“ erwirbt (Factoring). In **UAbs. 1 Ziff. i** (KMU oder rein stationäre Nicht-KMU
  ohne ISS-Fernabsatzangebot) fehlt dieser Zusatz — genannt ist nur „ohne dass ein Dritter einen
  Kredit anbietet“.
  - `wortlautOhneForderungskaufKlausel` folgt dem engeren Wortlaut von UAbs. 1 Ziff. i: Ein bloßer
    Forderungskauf ohne eigenes Kreditangebot des Dritten lässt die 50-Tage-Ausnahme für KMU und
    rein stationäre Nicht-KMU bestehen.
  - `umgehungsverbotArt43Abs2` prüft bei zwischengeschaltetem Forderungskauf eines Dritten eine
    wirtschaftliche BNPL-Umgehung nach Art. 43 Abs. 2 (Ergebnis `.offen`, da von den Umständen
    der Vertragsgestaltung abhängig).

Nicht modelliert:
* Währungsumrechnung und 10-EUR-Rundungsspielraum für Nicht-Euro-Mitgliedstaaten (Art. 4),
  Schwarmfinanzierungs-Bewertungsauftrag (Art. 46 Abs. 2, ErwG 22) sowie die detaillierte
  Berechnung der KMU-Schwellenwerte der Empfehlung 2003/361/EG (wird als `KmuStatus` übergeben).
* Unbestimmte Rechtsbegriffe („geringe Kosten“, „begrenzte Kosten bei Zahlungsverzug“, „unbedeutend“
  in Art. 2 Abs. 6 UAbs. 2) werden als `Option Bool` ohne versteckte Standardwerte modelliert und
  liefern bei `none` ehrlich `Ergebnis.offen`.
-/

namespace EuLawLean.Verbraucherkredit

open EuLawLean

/-- Richtlinie (EU) 2023/2225 über Verbraucherkreditverträge (CCD2). -/
def ccd2RL : Rechtsakt where
  celex := "02023L2225-20231030"
  kurz := "CCD2"
  titel := "Richtlinie (EU) 2023/2225 (Verbraucherkreditrichtlinie)"
  fassung := "konsolidierte Fassung vom 30. 10. 2023 inkl. Berichtigung ABl. L 90798 vom 22. 9. 2026 (Erwägungsgründe aus Erstfassung 32023L2225)"

/-- Kalenderstichtag als JJJJMMTT-Zahl für Stichtagsvergleiche innerhalb des CCD2-Pakets. -/
abbrev DatumZahl := Nat

/-- Dreiwertige Konjunktion für kumulative Tatbestandsmerkmale. -/
def ergebnisUnd (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .nein, _ | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion für alternative Tatbestandsmerkmale. -/
def ergebnisOder (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .ja, _ | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation. -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Konvertiert ein optionales Wahrheitsmerkmal ohne versteckten Standardwert in `Ergebnis`. -/
def optionBoolZuErgebnis : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## Gesetzliche Frist- und Schwellenkonstanten -/

/-- Umsetzungsfrist nach Art. 48 Abs. 1 UAbs. 1: 20. November 2025. -/
def umsetzungsfristCCD2 : DatumZahl := 20251120

/-- Geltungsbeginn und Aufhebung der RL 2008/48/EG nach Art. 47 UAbs. 1 und Art. 48 Abs. 1 UAbs. 2:
    20. November 2026. -/
def geltungsbeginnCCD2 : DatumZahl := 20261120

/-- Obergrenze des Gesamtkreditbetrags nach Art. 2 Abs. 2 Buchst. c: 100 000 EUR
    (angehoben gegenüber 75 000 EUR in RL 2008/48/EG). -/
def obergrenzeEur : Nat := 100000

/-- Frühere Obergrenze des Gesamtkreditbetrags unter Art. 2 Abs. 2 Buchst. c RL 2008/48/EG:
    75 000 EUR (maßgeblich für die Prüfung, ob ein Altvertrag überhaupt der RL 2008/48/EG
    unterlag). -/
def obergrenzeRL2008_48Eur : Nat := 75000

/-- Kleinkreditschwelle in Art. 2 Abs. 8 Buchst. a (vormals Ausschlussgrenze der RL 2008/48/EG):
    unter 200 EUR. -/
def kleinkreditSchwelleEur : Nat := 200

/-- Allgemeine Höchstfrist für ausgenommene Lieferanten-Zahlungsaufschübe nach Art. 2 Abs. 2
    Buchst. h UAbs. 1 Ziff. iii: 50 Tage. -/
def zahlungsaufschubTageAllgemein : Nat := 50

/-- Verschärfte Höchstfrist nach Art. 2 Abs. 2 Buchst. h UAbs. 2 Ziff. ii für Nicht-KMU-Anbieter,
    die Dienste der Informationsgesellschaft für Verbraucher-Fernabsatzverträge anbieten
    (anbieterbezogenes Kriterium — gilt auch für stationäre / In-Store-Zahlungsaufschübe von
    Omnichannel-Nicht-KMU!): 14 Tage. -/
def zahlungsaufschubTageNichtKmuMitIss : Nat := 14

/-- Höchstfrist für die mitgliedstaatliche Ausnahme bei Debitkarten mit Zahlungsaufschub nach
    Art. 2 Abs. 5 Buchst. b: 40 Tage. -/
def debitkarteZahlungsaufschubTage : Nat := 40

/-- Laufzeitgrenze für die mitgliedstaatliche Erleichterung nach Art. 2 Abs. 8 Buchst. c: 3 Monate. -/
def kurzfristigMonate : Nat := 3

/-! ## Wörtliche Zitate (`02023L2225-20231030` und `32023L2225` für Erwägungsgründe) -/

def art1 : Zitat := zitat "02023L2225-20231030" "Art. 1"
  "Mit dieser Richtlinie wird ein gemeinsamer Rahmen für die Harmonisierung bestimmter Aspekte der \
  Rechts- und Verwaltungsvorschriften der Mitgliedstaaten über Verbraucherkreditverträge festgelegt."

def art2_1 : Zitat := zitat "02023L2225-20231030" "Art. 2 Abs. 1"
  "Diese Richtlinie gilt für Kreditverträge."

def art2_2_a : Zitat := zitat "02023L2225-20231030" "Art. 2 Abs. 2 Buchst. a"
  "Kreditverträge, die entweder durch eine Hypothek oder eine vergleichbare Sicherheit, die in \
  einem Mitgliedstaat gewöhnlich für unbewegliches Vermögen genutzt wird, oder durch ein Recht an \
  unbeweglichem Vermögen besichert sind;"

def art2_2_b : Zitat := zitat "02023L2225-20231030" "Art. 2 Abs. 2 Buchst. b"
  "Kreditverträge, die für den Erwerb oder die Erhaltung von Eigentumsrechten an einem Grundstück \
  oder einem bestehenden oder geplanten Gebäude, einschließlich gewerblich oder beruflich \
  genutzter Räumlichkeiten, bestimmt sind;"

def art2_2_c : Zitat := zitat "02023L2225-20231030" "Art. 2 Abs. 2 Buchst. c"
  "Kreditverträge, bei denen der Gesamtkreditbetrag mehr als 100 000 EUR beträgt;"

def art2_2_d : Zitat := zitat "02023L2225-20231030" "Art. 2 Abs. 2 Buchst. d"
  "Kreditverträge, bei denen Arbeitgeber ihren Arbeitnehmern den Kredit als Nebenleistung entweder \
  zinsfrei gewähren oder zu einem niedrigeren effektiven Jahreszins als dem marktüblichen anbieten \
  und die nicht der breiten Öffentlichkeit angeboten werden;"

def art2_2_f : Zitat := zitat "02023L2225-20231030" "Art. 2 Abs. 2 Buchst. f"
  "Kreditverträge, die Ergebnis eines Vergleichs vor einem Richter oder einer anderen gesetzlich \
  befugten Stelle sind;"

def art2_2_g : Zitat := zitat "02023L2225-20231030" "Art. 2 Abs. 2 Buchst. g"
  "Miet- oder Leasingverträge, bei denen weder in dem Vertrag selbst noch in einem gesonderten \
  Vertrag eine Verpflichtung zum Erwerb des Miet- bzw. Leasinggegenstands oder eine Option für \
  einen solchen Erwerb vorgesehen ist;"

def art2_2_h_uabs1 : Zitat := zitat "02023L2225-20231030" "Art. 2 Abs. 2 Buchst. h UAbs. 1"
  "Zahlungsaufschübe, bei denen: i) ein Warenlieferant oder Dienstleistungserbringer – ohne dass \
  ein Dritter einen Kredit anbietet – dem Verbraucher eine Frist für die Bezahlung der von diesem \
  Warenlieferanten gelieferten Waren oder von diesem Dienstleistungserbringer erbrachten \
  Dienstleistungen einräumt, ii) der Kaufpreis zins- und gebührenfrei zu zahlen ist - mit \
  lediglich begrenzten Kosten, die vom Verbraucher bei Zahlungsverzug im Einklang mit dem \
  nationalen Recht zu zahlen sind, und iii) die Zahlung vollständig binnen 50 Tagen nach der \
  Lieferung der Ware oder der Erbringung der Dienstleistung zu leisten ist."

def art2_2_h_uabs2 : Zitat := zitat "02023L2225-20231030" "Art. 2 Abs. 2 Buchst. h UAbs. 2"
  "Im Fall von Zahlungsaufschüben, die von Warenlieferanten oder Dienstleistungserbringern, die \
  keine Kleinstunternehmen oder kleine oder mittlere Unternehmen im Sinne der Empfehlung \
  2003/361/EG sind, angeboten werden, wenn diese Warenlieferanten oder Dienstleistungserbringer \
  Dienstleistungen der Informationsgesellschaft im Sinne von Artikel 1 Absatz 1 Buchstabe b der \
  Richtlinie (EU) 2015/1535 des Europäischen Parlaments und des Rates ( 2 ), für die mit \
  Verbrauchern Fernabsatzverträge über den Verkauf von Waren oder die Erbringung von \
  Dienstleistungen im Sinne von Artikel 2 Nummer 7 der Richtlinie 2011/83/EU geschlossen werden, \
  anbieten, ist diese Ausnahme vom Anwendungsbereich der vorliegenden Richtlinie auf Fälle \
  beschränkt, in denen folgende Bedingungen erfüllt sind: i) ein Dritter bietet weder einen Kredit \
  an noch erwirbt ein Dritter ein Zahlungsanspruch; ii) die Zahlung ist vollständig binnen \
  14 Tagen nach der Lieferung der Waren oder der Erbringung der Dienstleistungen zu leisten; und \
  iii) der Kaufpreis ist zins- und gebührenfrei zu zahlen mit lediglich begrenzten Kosten, die vom \
  Verbraucher bei Zahlungsverzug im Einklang mit dem nationalen Recht zu zahlen sind;"

def art2_2_i : Zitat := zitat "02023L2225-20231030" "Art. 2 Abs. 2 Buchst. i"
  "Kreditverträge, die die unentgeltliche Stundung einer bestehenden Forderung zum Gegenstand haben;"

def art2_2_j : Zitat := zitat "02023L2225-20231030" "Art. 2 Abs. 2 Buchst. j"
  "Kreditverträge, bei denen der Verbraucher zur Hinterlegung eines Gegenstands als Sicherheit \
  beim Kreditgeber verpflichtet ist und bei denen sich die Haftung des Verbrauchers ausschließlich \
  auf diesen hinterlegten Gegenstand beschränkt;"

def art2_2_k : Zitat := zitat "02023L2225-20231030" "Art. 2 Abs. 2 Buchst. k"
  "Kreditverträge, die Darlehen zum Gegenstand haben, die einem begrenzten Kundenkreis im Rahmen \
  gesetzlicher Bestimmungen im Gemeinwohlinteresse gewährt werden, sei es zu einem niedrigeren als \
  dem marktüblichen Sollzinssatz oder zinslos oder zu anderen, für den Verbraucher günstigeren als \
  den marktüblichen Bedingungen;"

def art2_2_l : Zitat := zitat "02023L2225-20231030" "Art. 2 Abs. 2 Buchst. l"
  "Kreditverträge, die am 20. November 2026 bestehen; für alle unbefristeten Kreditverträge, die am \
  20. November 2026 bestehen, gelten jedoch die Artikel 23 und 24, Artikel 25 Absatz 1 Satz 2 und \
  Absatz 2 sowie die Artikel 28 und 39."

def art2_3 : Zitat := zitat "02023L2225-20231030" "Art. 2 Abs. 3"
  "Ungeachtet von Absatz 2 Buchstabe c gilt diese Richtlinie für Kreditverträge, bei denen der \
  Gesamtkreditbetrag mehr als 100 000 EUR beträgt und die nicht durch eine Hypothek oder eine \
  vergleichbare Sicherheit, die in einem Mitgliedstaat gewöhnlich für unbewegliches Vermögen \
  genutzt wird, oder durch ein Recht an unbeweglichem Vermögen besichert sind, wenn der Zweck \
  dieser Kreditverträge die Renovierung einer Wohnimmobilie ist."

def art2_4 : Zitat := zitat "02023L2225-20231030" "Art. 2 Abs. 4"
  "Auf Kreditverträge in Form von Überschreitung finden lediglich die folgenden Artikel Anwendung: \
  a) Artikel 1, 2, 3, 17, 19, 25, 31, 35, 36 und 39 bis 50 und b) Artikel 18, sofern die \
  Mitgliedstaaten nichts anderes festlegen."

def art2_5 : Zitat := zitat "02023L2225-20231030" "Art. 2 Abs. 5"
  "Die Mitgliedstaaten können Kreditverträge in Form von Debitkarten mit Zahlungsaufschub von der \
  Anwendung dieser Richtlinie ausnehmen, a) die von einem Kredit- oder Zahlungsinstitut \
  bereitgestellt werden, b) nach denen der Kredit binnen 40 Tagen zurückzuzahlen ist und c) die \
  zinsfrei sind und bei denen nur geringe Gebühren für die Erbringung der Zahlungsdienstleistung \
  anfallen."

def art2_6_uabs2 : Zitat := zitat "02023L2225-20231030" "Art. 2 Abs. 6 UAbs. 2"
  "Die Mitgliedstaaten können Kreditverträge, die von einer in Unterabsatz 1 genannten Organisation \
  geschlossen werden, vom Anwendungsbereich dieser Richtlinie ausnehmen, wenn der Gesamtwert aller \
  bestehenden Kreditverträge dieser Organisation im Verhältnis zum Gesamtwert aller bestehenden \
  Kreditverträge in dem Mitgliedstaat, in dem die Organisation ihren Standort hat, unbedeutend ist \
  und der Gesamtwert aller bestehenden Kreditverträge aller derartigen Organisationen in dem \
  betreffenden Mitgliedstaat weniger als 1 % des Gesamtwerts aller bestehenden Kreditverträge in \
  diesem Mitgliedstaat ausmacht."

def art2_7 : Zitat := zitat "02023L2225-20231030" "Art. 2 Abs. 7"
  "Die Mitgliedstaaten können festlegen, dass nur die Artikel 1, 2, 3, 7, 8, 11, 19 und 20, \
  Artikel 21 Absatz 1 Unterabsatz 1 Buchstaben a bis h sowie l und s, Artikel 21 Absatz 3 sowie \
  die Artikel 23, 25, 28 bis 38 und 40 bis 50 für Kreditverträge zwischen dem Kreditgeber und dem \
  Verbraucher über eine Stundung oder über Rückzahlungsmodalitäten gelten, wenn der Verbraucher \
  seinen Verpflichtungen aus dem ursprünglichen Kreditvertrag nicht nachgekommen ist oder \
  wahrscheinlich nicht nachkommen wird und sofern die folgenden Voraussetzungen erfüllt sind: \
  a) durch die Vereinbarung wird voraussichtlich die Möglichkeit eines gerichtlichen Verfahrens \
  aufgrund der Nichterfüllung des Verbrauchers abgewendet; b) der Verbraucher wird durch den \
  Abschluss der Vereinbarung im Vergleich zum ursprünglichen Kreditvertrag nicht schlechter \
  gestellt."

def art2_8 : Zitat := zitat "02023L2225-20231030" "Art. 2 Abs. 8"
  "Die Mitgliedstaaten können festlegen, dass Artikel 8 Absatz 3 Buchstaben d, e und f, Artikel 10 \
  Absatz 5, Artikel 11 Absatz 4 und Artikel 21 Absatz 3 für einen oder mehrere der folgenden \
  Kreditverträge nicht gelten: a) Kreditverträge, bei denen der Gesamtkreditbetrag weniger als \
  200 EUR beträgt; b) zins- und gebührenfreie Kreditverträge; c) Kreditverträge, nach denen der \
  Kredit binnen drei Monaten zurückzuzahlen ist und bei denen nur geringe Kosten anfallen."

def art3_1 : Zitat := zitat "02023L2225-20231030" "Art. 3 Nr. 1"
  "„Verbraucher“ eine natürliche Person, die zu einem Zweck handelt, der nicht ihrer beruflichen \
  oder gewerblichen Tätigkeit zugerechnet werden kann;"

def art3_2 : Zitat := zitat "02023L2225-20231030" "Art. 3 Nr. 2"
  "„Kreditgeber“ eine natürliche oder juristische Person, die in Ausübung ihrer gewerblichen oder \
  beruflichen Tätigkeit einen Kredit gewährt oder zu gewähren verspricht;"

def art3_3 : Zitat := zitat "02023L2225-20231030" "Art. 3 Nr. 3"
  "„Kreditvertrag“ einen Vertrag, bei dem ein Kreditgeber einem Verbraucher einen Kredit in Form \
  eines Zahlungsaufschubs, eines Darlehens oder einer sonstigen ähnlichen Finanzierungshilfe \
  gewährt oder zu gewähren verspricht; ausgenommen sind Verträge über die wiederkehrende \
  Erbringung von Dienstleistungen oder über die Lieferung von Waren gleicher Art, bei denen der \
  Verbraucher für die Dauer der Erbringung oder Lieferung Teilzahlungen für diese Dienstleistungen \
  oder Waren leistet;"

def art3_12 : Zitat := zitat "02023L2225-20231030" "Art. 3 Nr. 12"
  "„Kreditvermittler“ eine natürliche oder juristische Person, die nicht als Kreditgeber oder Notar \
  handelt und die nicht lediglich einen Verbraucher direkt oder indirekt mit einem Kreditgeber in \
  Kontakt bringt, und die in Ausübung ihrer gewerblichen oder beruflichen Tätigkeit gegen eine \
  Vergütung, die aus einer Geldzahlung oder einem sonstigen vereinbarten wirtschaftlichen Vorteil \
  bestehen kann,"

def art3_18 : Zitat := zitat "02023L2225-20231030" "Art. 3 Nr. 18"
  "„Überziehungsmöglichkeit“ einen ausdrücklichen Kreditvertrag, bei dem der Kreditgeber dem \
  Verbraucher Beträge zur Verfügung stellt, die das aktuelle Guthaben auf dem laufenden Konto des \
  Verbrauchers überschreiten;"

def art3_19 : Zitat := zitat "02023L2225-20231030" "Art. 3 Nr. 19"
  "„Überschreitung“ eine stillschweigend akzeptierte Überziehung, bei der der Kreditgeber dem \
  Verbraucher Beträge zur Verfügung stellt, die das aktuelle Guthaben auf dem laufenden Konto des \
  Verbrauchers oder die vereinbarte Überziehungsmöglichkeit überschreiten;"

def art3_20 : Zitat := zitat "02023L2225-20231030" "Art. 3 Nr. 20"
  "„verbundener Kreditvertrag“ einen Kreditvertrag, bei dem a) der Kredit ausschließlich der \
  Finanzierung eines Vertrags über die Lieferung bestimmter Waren oder über die Erbringung einer \
  bestimmten Dienstleistung dient und b) diese beiden Verträge objektiv betrachtet eine \
  wirtschaftliche Einheit bilden;"

def art42_1 : Zitat := zitat "02023L2225-20231030" "Art. 42 Abs. 1"
  "Soweit diese Richtlinie harmonisierte Bestimmungen enthält, dürfen die Mitgliedstaaten in ihrem \
  nationalen Recht keine Bestimmungen aufrechterhalten oder einführen, die von den Bestimmungen \
  dieser Richtlinie abweichen, es sei denn, in dieser Richtlinie ist etwas anderes bestimmt."

def art43_1 : Zitat := zitat "02023L2225-20231030" "Art. 43 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass die Verbraucher auf die Rechte, die ihnen mit den \
  nationalen Maßnahmen eingeräumt werden, die zur Umsetzung dieser Richtlinie erlassen wurden, \
  nicht verzichten können."

def art43_2 : Zitat := zitat "02023L2225-20231030" "Art. 43 Abs. 2"
  "Die Mitgliedstaaten stellen sicher, dass die zur Umsetzung dieser Richtlinie erlassenen \
  Bestimmungen nicht durch eine besondere Gestaltung der Verträge umgangen werden können."

def art47_voll : Zitat := zitat "02023L2225-20231030" "Art. 47"
  "Die Richtlinie 2008/48/EG wird mit Wirkung vom 20. November 2026 aufgehoben. Ungeachtet des \
  Unterabsatzes 1 gilt für Kreditverträge, die am 20. November 2026 bestehen, bis zu deren \
  Beendigung weiter die Richtlinie 2008/48/EG. Die Artikel 23 und 24, Artikel 25 Absatz 1 Satz 2 \
  und Absatz 2 sowie die Artikel 28 und 39 der vorliegenden Richtlinie gelten jedoch für alle am \
  20. November 2026 bestehenden unbefristeten Kreditverträge. Bezugnahmen auf die aufgehobene \
  Richtlinie gelten als Bezugnahmen auf die vorliegende Richtlinie und sind nach Maßgabe der \
  Entsprechungstabelle in Anhang IV zu lesen."

def art48_1 : Zitat := zitat "02023L2225-20231030" "Art. 48 Abs. 1"
  "Die Mitgliedstaaten erlassen und veröffentlichen bis zum 20. November 2025 die Rechts- und \
  Verwaltungsvorschriften, die erforderlich sind, um dieser Richtlinie nachzukommen. Sie teilen \
  der Kommission unverzüglich den Wortlaut dieser Vorschriften mit. Sie wenden diese Vorschriften \
  ab dem 20. November 2026 an."

def anhangIV_art15_art27 : Zitat := zitat "02023L2225-20231030" "Anhang IV"
  "Artikel 14 Artikel 26 Artikel 15 Artikel 27 Artikel 16 Artikel 29"

def erwg15_einbeziehung : Zitat := zitat "32023L2225" "ErwG 15"
  "Insofern sollten Miet- oder Leasingverträge mit Kaufoption, Kreditverträge in Form von \
  Überziehungsmöglichkeiten, bei denen der Kredit binnen einem Monat zurückzuzahlen ist, zins- und \
  gebührenfreie Kreditverträge sowie Kreditverträge, nach denen der Kredit binnen drei Monaten \
  zurückzuzahlen ist und bei denen nur geringe Kosten anfallen, nicht vom Anwendungsbereich dieser \
  Richtlinie ausgenommen werden."

def erwg16_bnpl : Zitat := zitat "32023L2225" "ErwG 16"
  "„Jetzt kaufen, später bezahlen“-Modelle, bei denen der Kreditgeber einem Verbraucher einen \
  Kredit gewährt, der ausschließlich dem Erwerb von Waren oder Dienstleistungen eines Anbieters \
  dient, und bei denen es sich um neue digitale Finanzinstrumente handelt, die es Verbrauchern \
  ermöglichen, Käufe zu tätigen und diese im Laufe der Zeit abzuzahlen, werden häufig zins- und \
  gebührenfrei gewährt und sollten daher in den Anwendungsbereich dieser Richtlinie aufgenommen \
  werden."

def erwg17_gross_online : Zitat := zitat "32023L2225" "ErwG 17"
  "Dieser Ausschluss sollte für bestimmte große Online-Warenlieferanten oder \
  -Dienstleistungserbringer, die Zugang zu einem großen Kundenstamm haben, auf Fälle beschränkt \
  werden, bei denen kein Dritter einen Kredit anbietet oder den Zahlungsanspruch des Anbieters \
  erwirbt und bei denen die Zahlung vollständig binnen 14 Tagen nach der Lieferung der Waren oder \
  der Erbringung der Dienstleistungen zins- und gebührenfrei – mit lediglich begrenzten Kosten, \
  die vom Verbraucher bei Zahlungsverzug im Einklang mit dem nationalen Recht zu zahlen sind – zu \
  leisten ist."

def erwg20_100000 : Zitat := zitat "32023L2225" "ErwG 20"
  "Darüber hinaus sollten alle Kreditverträge über bis zu 100 000 EUR in den Anwendungsbereich \
  dieser Richtlinie aufgenommen werden. Der in der vorliegenden Richtlinie festgelegte obere \
  Schwellenwert für Kreditverträge sollte höher sein als der in der Richtlinie 2008/48/EG \
  festgelegte, um der Indexierung der Auswirkungen der Inflation seit 2008 und in den kommenden \
  Jahren Rechnung zu tragen."

/-! ## Zahlungsaufschub- und BNPL-Ausnahme (Art. 2 Abs. 2 Buchst. h) -/

/-- KMU-Status des Warenlieferanten oder Dienstleistungserbringers nach Empfehlung 2003/361/EG
    (maßgeblich für die Trennung zwischen Art. 2 Abs. 2 Buchst. h UAbs. 1 und UAbs. 2). -/
inductive KmuStatus where
  | kmu
  | nichtKmu
  | offen
deriving DecidableEq, Repr

/-- Lesarten zur Asymmetrie beim Forderungskauf (Factoring) zwischen Art. 2 Abs. 2 Buchst. h
    UAbs. 1 Ziff. i (KMU oder rein stationäre Nicht-KMU ohne ISS-Fernabsatzangebot: kein Verbot des
    Forderungserwerbs im Wortlaut) und UAbs. 2 Ziff. i (Nicht-KMU-Anbieter, die Dienste der
    Informationsgesellschaft für Fernabsatzverträge anbieten — anbieterbezogen inkl. stationärer
    Omnichannel-Filialen: ausdrückliches Verbot „noch erwirbt ein Dritter ein Zahlungsanspruch“). -/
inductive LesartForderungskaufAbs2h where
  /-- Strenger Wortlaut: UAbs. 1 Ziff. i schließt nur das Kreditangebot eines Dritten aus,
      nicht den bloßen Erwerb des Zahlungsanspruchs durch einen Dritten. -/
  | wortlautOhneForderungskaufKlausel
  /-- Umgehungsprüfung über Art. 43 Abs. 2: Der Erwerb des Zahlungsanspruchs durch einen
      Dritten im UAbs.-1-Bereich bleibt `.offen` (Prüfung einer wirtschaftlichen BNPL-Umgehung). -/
  | umgehungsverbotArt43Abs2
deriving DecidableEq, Repr

/-- Sachverhalt eines Zahlungsaufschubs zur Prüfung der Bereichsausnahme nach Art. 2 Abs. 2
    Buchst. h UAbs. 1 und UAbs. 2. Keine versteckten Standardwerte. -/
structure ZahlungsaufschubFall where
  /-- Räumt der Warenlieferant oder Dienstleistungserbringer selbst die Zahlungsfrist ein? -/
  anbieterIstLieferant : Bool
  /-- Bietet ein Dritter einen Kredit an (klassisches BNPL-Drittmodell)? -/
  dritterBietetKredit : Bool
  /-- Erwirbt ein Dritter den Zahlungsanspruch des Lieferanten (Factoring / Forderungskauf)? -/
  dritterErwirbtZahlungsanspruch : Bool
  /-- Zins- und gebührenfrei mit lediglich begrenzten Verzugskosten im Einklang mit nationalem Recht? -/
  zinsUndGebuehrenfreiMitBegrenztenVerzugskosten : Option Bool
  /-- Zahlungsfrist in Tagen ab Lieferung der Ware oder Erbringung der Dienstleistung. -/
  zahlungsfristTage : Nat
  /-- KMU-Status des Lieferanten nach Empfehlung 2003/361/EG. -/
  kmuStatus : KmuStatus
  /-- Bietet der Lieferant überhaupt Dienste der Informationsgesellschaft (Art. 1 Abs. 1 Buchst. b
      RL (EU) 2015/1535) an, für die Verbraucher-Fernabsatzverträge (Art. 2 Nr. 7 RL 2011/83/EU)
      geschlossen werden?
      Achtung (anbieterbezogenes Kriterium in Art. 2 Abs. 2 Buchst. h UAbs. 2): Sobald ein
      Nicht-KMU einen Online-Shop / ISS-Fernabsatz betreibt (`true`), greift die verschärfte
      14-Tage- und Forderungskauf-Grenze nach dem Wortlaut von UAbs. 2 **auch für dessen stationäre
      (In-Store-)Zahlungsaufschübe** (Omnichannel-Händler), nicht erst beim Online-Checkout! -/
  anbieterBietetIssFernabsatzAn : Bool
deriving DecidableEq, Repr

/-- Prüft, ob ein Zahlungsaufschub nach Art. 2 Abs. 2 Buchst. h vom Anwendungsbereich der CCD2
    **ausgenommen** ist (`.ja` = ausgenommen, `.nein` = von der CCD2 erfasst, `.offen` = offen). -/
def zahlungsaufschubAusgenommen
    (lesart : LesartForderungskaufAbs2h)
    (z : ZahlungsaufschubFall) : Ergebnis :=
  -- Rückausnahme: Kein Lieferanten-Zahlungsaufschub oder ein Dritter bietet Kredit an → erfasst.
  if !z.anbieterIstLieferant || z.dritterBietetKredit then
    .nein
  else
    let kostenOk := optionBoolZuErgebnis z.zinsUndGebuehrenfreiMitBegrenztenVerzugskosten
    match z.kmuStatus, z.anbieterBietetIssFernabsatzAn with
    -- Art. 2 Abs. 2 Buchst. h UAbs. 2: Nicht-KMU-Anbieter mit ISS-Fernabsatzangebot (anbieterbezogen,
    -- umfasst auch stationäre / In-Store-Zahlungsaufschübe von Omnichannel-Nicht-KMU)
    | .nichtKmu, true =>
      if z.dritterErwirbtZahlungsanspruch then
        .nein
      else if z.zahlungsfristTage ≤ zahlungsaufschubTageNichtKmuMitIss then
        kostenOk
      else
        .nein
    -- KMU-Status ungeklärt bei ISS-Fernabsatzangebot: nur bei > 50 Tagen oder fehlender Kostenfreiheit
    -- sicher erfasst; zwischen ≤ 14 und 15..50 Tagen (oder bei Forderungskauf) entscheidet der KMU-Status.
    | .offen, true =>
      if z.zahlungsfristTage > zahlungsaufschubTageAllgemein then
        .nein
      else if kostenOk == .nein then
        .nein
      else if z.zahlungsfristTage ≤ zahlungsaufschubTageNichtKmuMitIss && !z.dritterErwirbtZahlungsanspruch then
        kostenOk
      else
        .offen
    -- Art. 2 Abs. 2 Buchst. h UAbs. 1: KMU (online oder stationär) oder rein stationäres Nicht-KMU
    -- ohne jegliches ISS-Fernabsatzangebot
    | _, false | .kmu, true =>
      if z.zahlungsfristTage > zahlungsaufschubTageAllgemein then
        .nein
      else if z.dritterErwirbtZahlungsanspruch then
        match lesart with
        | .wortlautOhneForderungskaufKlausel => kostenOk
        | .umgehungsverbotArt43Abs2 =>
          match kostenOk with
          | .nein => .nein
          | _ => .offen
      else
        kostenOk

/-! ## Übergangsrecht und Fortgeltung einzelner Normen für unbefristete Altverträge (Art. 2 Abs. 2 Buchst. l, Art. 47, Art. 48) -/

/-- Lesarten zur Stichtagsüberlappung am **20. November 2026** (`20261120`):
    Art. 2 Abs. 2 Buchst. l und Art. 47 UAbs. 2 nehmen „Kreditverträge, die am 20. November 2026
    bestehen“ (EN: „existing on 20 November 2026“, FR: „en cours le 20 novembre 2026“) aus bzw.
    unterstellen sie der Fortgeltung der RL 2008/48/EG, während Art. 48 Abs. 1 UAbs. 2 die
    Anwendung der CCD2 „ab dem 20. November 2026“ anordnet. -/
inductive LesartStichtag20261120 where
  /-- Systematisch-teleologische Lesart: „am 20. November 2026 bestehen“ erfasst nur vor Beginn
      des 20. 11. 2026 abgeschlossene Altverträge (`abschlussdatum < 20261120`); am 20. 11. 2026
      neu geschlossene Verträge unterliegen im Einklang mit Art. 48 Abs. 1 UAbs. 2 bereits der CCD2. -/
  | bestehendVorTagesbeginn
  /-- Wortlautorientierte Lesart: Auch ein am 20. 11. 2026 geschlossener Vertrag besteht „am
      20. November 2026“ (`abschlussdatum ≤ 20261120`) und fällt in das Altvertragsregime; CCD2
      greift unstreitig erst ab dem 21. 11. 2026 (`20261121`). -/
  | bestehendEinschliesslichStichtag
deriving DecidableEq, Repr

/-- Entscheidet nach der gewählten Stichtagslesart, ob ein am `abschlussdatum` geschlossener
    Vertrag als am 20. November 2026 bestehender Altvertrag (Art. 2 Abs. 2 Buchst. l, Art. 47
    UAbs. 2–3) einzuordnen ist. -/
def istAltvertragStichtag
    (lesartStichtag : LesartStichtag20261120)
    (abschlussdatum : DatumZahl) : Bool :=
  match lesartStichtag with
  | .bestehendVorTagesbeginn => abschlussdatum < geltungsbeginnCCD2
  | .bestehendEinschliesslichStichtag => abschlussdatum ≤ geltungsbeginnCCD2

/-- Normgruppen zur Prüfung der asymmetrischen Fortgeltung der CCD2 für am 20. 11. 2026 bestehende
    unbefristete Altverträge nach Art. 2 Abs. 2 Buchst. l und Art. 47 UAbs. 3. -/
inductive AltvertragsNorm where
  /-- Art. 23: Information über Änderung des Sollzinssatzes. -/
  | art23_sollzinssatz
  /-- Art. 24 Abs. 1–2: Regelmäßige Kontoauszüge und Zinserhöhungsinfo bei Überziehungsmöglichkeit. -/
  | art24_abs1_2_kontoauszug
  /-- Art. 24 Abs. 3–4: 30-Tage-Vorankündigung und 12-Monats-Ratenzahlungsrecht bei
      Kürzung/Streichung einer Überziehungsmöglichkeit. -/
  | art24_abs3_4_kuendigungRatenzahlung
  /-- Art. 25 Abs. 1 Satz 2 und Abs. 2: Regelmäßige Info und >1-Monats-Überschreitungsinfo. -/
  | art25_abs1s2_abs2_ueberschreitungInfo
  /-- Art. 25 Abs. 4–5: 30-Tage-Vorankündigung und 12-Monats-Ratenzahlungsrecht bei
      Kürzung/Streichung einer Überschreitung — in Art. 47 UAbs. 3 NICHT genannt! -/
  | art25_abs4_5_kuendigungRatenzahlung
  /-- Art. 28: Kündigung und Entziehung der Inanspruchnahme bei unbefristeten Kreditverträgen. -/
  | art28_unbefristeteKuendigung
  /-- Art. 39: Forderungsabtretung und Einwendungserhalt. -/
  | art39_forderungsabtretung
  /-- Art. 31: Zinsobergrenzen — nicht in Art. 47 UAbs. 3 genannt. -/
  | art31_zinsobergrenzen
  /-- Art. 35: Nachsichtsmaßnahmen — nicht in Art. 47 UAbs. 3 genannt. -/
  | art35_nachsicht
  /-- Übrige neue CCD2-Bestimmungen (z. B. Art. 14, 18, 26, 29). -/
  | sonstigeCCD2Norm
deriving DecidableEq, Repr

/-- Abschließender Gesetzeskatalog aus dem Wortlaut von Art. 2 Abs. 2 Buchst. l Hs. 2 und Art. 47
    UAbs. 3 („Die Artikel 23 und 24, Artikel 25 Absatz 1 Satz 2 und Absatz 2 sowie die Artikel 28
    und 39“). -/
def katalogArt47UAbs3 : List AltvertragsNorm :=
  [ .art23_sollzinssatz
  , .art24_abs1_2_kontoauszug
  , .art24_abs3_4_kuendigungRatenzahlung
  , .art25_abs1s2_abs2_ueberschreitungInfo
  , .art28_unbefristeteKuendigung
  , .art39_forderungsabtretung ]

/-- Gilt die jeweilige CCD2-Norm ab dem 20. 11. 2026 für einen sachlich erfassten bestehenden
    **unbefristeten** Altvertrag nach Art. 2 Abs. 2 Buchst. l Hs. 2 und Art. 47 UAbs. 3?
    Direkt abgeleitet aus dem wörtlichen Normkatalog `katalogArt47UAbs3`. -/
def altvertragUnbefristetGiltCCD2Norm (n : AltvertragsNorm) : Bool :=
  katalogArt47UAbs3.contains n

/-! ## Verweisumleitung RL 2008/48/EG → RL (EU) 2023/2225 (Art. 47 UAbs. 4, Anhang IV) -/

/-- Zentrale Artikel der aufgehobenen RL 2008/48/EG für die gesetzliche Verweisumleitung
    nach Art. 47 UAbs. 4 i. V. m. Anhang IV. -/
inductive ArtikelRL2008_48 where
  | art2_1
  | art8_kreditwuerdigkeit
  | art14_widerruf
  | art15_verbundeneVertraege
  | art16_vorzeitigeRueckzahlung
  | art17_abtretung
  | art18_ueberschreitung
  | art23_sanktionen
deriving DecidableEq, Repr

/-- Zielartikel in RL (EU) 2023/2225 gemäß Anhang IV (Entsprechungstabelle). -/
def umleitungAnhangIV : ArtikelRL2008_48 → String
  | .art2_1 => "Art. 2 Abs. 1"
  | .art8_kreditwuerdigkeit => "Art. 18"
  | .art14_widerruf => "Art. 26"
  | .art15_verbundeneVertraege => "Art. 27"
  | .art16_vorzeitigeRueckzahlung => "Art. 29"
  | .art17_abtretung => "Art. 39"
  | .art18_ueberschreitung => "Art. 25"
  | .art23_sanktionen => "Art. 44"

/-! ## Vollständige Anwendungsbereichsprüfung (Art. 2 Abs. 1–8, Art. 3, Art. 47) -/

/-- Vertragskategorie zur Einordnung im Anwendungsbereich nach Art. 2 und Art. 3. -/
inductive KreditvertragsArt where
  /-- Regulärer Verbraucherkredit (einschl. Kleinkredit < 200 EUR, unentgeltlicher Kredit,
      kurzfristiger Kredit ≤ 3 Monate). -/
  | regelKredit
  /-- Ausdrückliche Überziehungsmöglichkeit (Art. 3 Nr. 18; auch bei Rückzahlung binnen 1 Monat
      voll erfasst, ErwG 15). -/
  | ueberziehungsmoeglichkeit
  /-- Stillschweigend akzeptierte Überschreitung (Art. 3 Nr. 19; Teilregime Art. 2 Abs. 4). -/
  | ueberschreitung
  /-- Zahlungsaufschub / BNPL (Art. 2 Abs. 2 Buchst. h). -/
  | zahlungsaufschub (fall : ZahlungsaufschubFall)
  /-- Debitkarte mit Zahlungsaufschub (Art. 2 Abs. 5). -/
  | debitkarteZahlungsaufschub
      (vonKreditOderZahlungsinstitut : Bool)
      (rueckzahlungTage : Nat)
      (zinsfreiNurGeringeZahlungsgebuehren : Option Bool)
      (msAusnahmeAktiv : Bool)
  /-- Miet- oder Leasingvertrag (Art. 2 Abs. 2 Buchst. g: Kaufpflicht oder Kaufoption?). -/
  | mietOderLeasing (kaufpflichtOderOption : Bool)
  /-- Gerichtlicher oder behördlicher Vergleich (Art. 2 Abs. 2 Buchst. f). -/
  | vergleichVorStelle
  /-- Arbeitgeberkredit als Nebenleistung (Art. 2 Abs. 2 Buchst. d). -/
  | arbeitnehmerkredit (zinsfreiOderUnterMarkt : Bool) (nichtOeffentlich : Bool)
  /-- Wertpapierfinanzierung unter Beteiligung der Wertpapierfirma / des Kreditinstituts (Buchst. e). -/
  | wertpapierfinanzierung
  /-- Unentgeltliche Stundung einer bestehenden Forderung (Buchst. i). -/
  | unentgeltlicheStundungBestandsforderung
  /-- Reiner Pfandkredit mit auf den Pfandgegenstand beschränkter Haftung (Buchst. j). -/
  | pfandkreditHaftungBeschraenkt
  /-- Gesetzliches Gemeinwohldarlehen für begrenzten Kundenkreis zu günstigeren Bedingungen (Buchst. k). -/
  | gemeinwohldarlehen
  /-- Kredit einer gemeinnützigen Mitglieder-Organisation (Art. 2 Abs. 6). -/
  | mitgliederOrganisation
      (voraussetzungenAbs6Erfuellt : Bool)
      (msTeilregimeAktiv : Bool)
      (msTotalausnahmeAktiv : Bool)
      (marktanteilUnbedeutendUndUnter1Prozent : Option Bool)
  /-- Stundungs- oder Umschuldungsvereinbarung bei Zahlungsschwierigkeiten (Art. 2 Abs. 7). -/
  | umschuldungZahlungsschwierigkeiten
      (nichterfuellungOderWahrscheinlich : Bool)
      (wendetGerichtsverfahrenAb : Option Bool)
      (nichtSchlechterGestellt : Option Bool)
      (msTeilregimeAktiv : Bool)
  /-- Wiederkehrende Waren- oder Dienstleistungslieferung gegen Teilzahlung (Art. 3 Nr. 3 Hs. 2). -/
  | wiederkehrendeLieferungTeilzahlung
deriving DecidableEq, Repr

/-- Ergebnis der Anwendungsbereichsprüfung nach Art. 2, 3 und 47 RL (EU) 2023/2225. -/
inductive AnwendungsbereichErgebnis where
  /-- Volle Anwendung der RL (EU) 2023/2225. -/
  | vollAnwendbar
  /-- Teilweise Anwendung nach Art. 2 Abs. 4 (Überschreitung: Art. 1–3, 17, 19, 25, 31, 35–36,
      39–50 sowie Art. 18 vorbehaltlich MS-Abbedingung). -/
  | teilAnwendungUeberschreitung
  /-- Teilweise Anwendung nach Art. 2 Abs. 6 UAbs. 1 (Mitglieder-Organisation). -/
  | teilAnwendungArt2Abs6
  /-- Teilweise Anwendung nach Art. 2 Abs. 7 (Stundungs- oder Umschuldungsvereinbarung). -/
  | teilAnwendungArt2Abs7
  /-- Anwendung mit mitgliedstaatlicher Erleichterung nach Art. 2 Abs. 8 (nur Art. 8 Abs. 3 d–f,
      Art. 10 Abs. 5, Art. 11 Abs. 4, Art. 21 Abs. 3 abbedungen; Richtlinie gilt im Übrigen voll). -/
  | anwendbarMitErleichterungArt2Abs8
  /-- Befristeter Altvertrag, der dem Anwendungsbereich der RL 2008/48/EG unterlag:
      RL 2008/48/EG gilt nach Art. 47 UAbs. 2 bis zur Beendigung weiter. -/
  | altvertragFortgeltung2008
  /-- Befristeter Altvertrag innerhalb des sachlichen CCD2-Bereichs, der jedoch **nicht** von
      RL 2008/48/EG erfasst war (z. B. < 200 EUR, > 75 000 EUR ohne Renovierung, zins- und
      gebührenfrei, ≤ 3 Monate mit geringen Kosten oder sonstige 2008/48-Ausnahme): keine
      CCD2-Geltung und keine unionsrechtliche Fortgeltung der RL 2008/48/EG (nationales Recht). -/
  | altvertragNationalOhneRL2008_48
  /-- Unbefristeter Altvertrag innerhalb des sachlichen CCD2-Bereichs, der von RL 2008/48/EG
      erfasst war: RL 2008/48/EG gilt fort, aber Art. 23, 24, Art. 25 Abs. 1 Satz 2 & Abs. 2,
      Art. 28 und 39 CCD2 gelten unmittelbar (Art. 2 Abs. 2 Buchst. l Hs. 2, Art. 47 UAbs. 3). -/
  | altvertragUnbefristetTeilGeltungCCD2
  /-- Unbefristeter Altvertrag innerhalb des sachlichen CCD2-Bereichs, der **nicht** von
      RL 2008/48/EG erfasst war: Art. 23, 24, Art. 25 Abs. 1 Satz 2 & Abs. 2, Art. 28 und 39 CCD2
      gelten unmittelbar (Art. 2 Abs. 2 Buchst. l Hs. 2, Art. 47 UAbs. 3), im Übrigen nationales
      Recht ohne Fortgeltung der RL 2008/48/EG. -/
  | altvertragUnbefristetNurTeilGeltungCCD2
  /-- Vom Anwendungsbereich der RL (EU) 2023/2225 sachlich oder persönlich ausgenommen (gilt
      auch für Altverträge — ein bestehender grundpfandrechtlicher Immobilienkredit wird niemals
      Art. 23, 24, 25, 28 oder 39 CCD2 unterworfen). -/
  | ausgenommen
  /-- Anwendungsbereich hängt an offenen Wertungen oder Tatsachen. -/
  | offen
deriving DecidableEq, Repr

/-- Vollständiger Sachverhalt für die Anwendungsbereichsprüfung der CCD2.
    Keine versteckten Standardwerte für optionale Merkmale. -/
structure GeltungsFall where
  /-- Handelt der Kreditnehmer als Verbraucher i. S. d. Art. 3 Nr. 1? -/
  istVerbraucher : Bool
  /-- Handelt der Kreditgeber als Kreditgeber i. S. d. Art. 3 Nr. 2? -/
  istKreditgeber : Bool
  /-- Abschlussdatum des Kreditvertrags als JJJJMMTT. -/
  abschlussdatum : DatumZahl
  /-- Handelt es sich um einen unbefristeten Kreditvertrag? -/
  istUnbefristet : Bool
  /-- Gesamtkreditbetrag in EUR (Art. 3 Nr. 10). -/
  gesamtkreditbetragEur : Nat
  /-- Durch Hypothek, vergleichbare Grundpfandsicherheit oder Recht an unbeweglichem Vermögen
      besichert (Art. 2 Abs. 2 Buchst. a)? -/
  immobilienbesichert : Bool
  /-- Bestimmt für Erwerb oder Erhaltung von Eigentumsrechten an Grundstück/Gebäude (Buchst. b)? -/
  eigentumserwerbOderErhaltungImmobilie : Bool
  /-- Zweck des Kredits ist die Renovierung einer Wohnimmobilie (Rückausnahme Art. 2 Abs. 3)? -/
  zweckRenovierungWohnimmobilie : Bool
  /-- Ist der Kredit zins- und gebührenfrei (Art. 2 Abs. 8 Buchst. b)? -/
  zinsUndGebuehrenfrei : Bool
  /-- Rückzahlung binnen 3 Monaten bei nur geringen Kosten (Art. 2 Abs. 8 Buchst. c)? -/
  binnenDreiMonatenGeringeKosten : Option Bool
  /-- Hat der Mitgliedstaat die Erleichterung nach Art. 2 Abs. 8 für diesen Vertragstyp aktiviert? -/
  msErleichterungArt2Abs8Aktiv : Bool
  /-- Nur für Altverträge relevant: Unterlag der Vertrag (über die objektiv geprüften Schwellen
      200..75 000 EUR, Entgeltlichkeit und Laufzeit > 3 Monate hinaus) dem Anwendungsbereich der
      RL 2008/48/EG (z. B. `some false` bei 1-Monats-Überziehung nach Art. 2 Abs. 2 Buchst. e
      RL 2008/48/EG oder Leasing mit bloßer Kaufoption statt Kaufpflicht nach Art. 2 Abs. 2
      Buchst. d RL 2008/48/EG; `none` = nicht geklärt → `.offen` im Altvertragszweig)? -/
  vorherVonRL2008_48Erfasst : Option Bool
  /-- Spezifische Vertragskategorie. -/
  vertragsArt : KreditvertragsArt
deriving DecidableEq, Repr

/-- Prüft, ob die Erleichterungsvoraussetzungen des Art. 2 Abs. 8 Buchst. a–c vorliegen. -/
def art2Abs8Tatbestand (f : GeltungsFall) : Ergebnis :=
  if f.gesamtkreditbetragEur < kleinkreditSchwelleEur || f.zinsUndGebuehrenfrei then
    .ja
  else
    optionBoolZuErgebnis f.binnenDreiMonatenGeringeKosten

/-- Prüft für einen sachlich nicht nach Art. 2 Abs. 2 Buchst. a–k ausgenommenen Altvertrag, ob er
    vor dem 20. 11. 2026 dem Anwendungsbereich der RL 2008/48/EG unterlag (nur dann greift die
    Fortgeltung der RL 2008/48/EG nach Art. 47 UAbs. 2).
    * `< 200 EUR` (Art. 2 Abs. 2 Buchst. c RL 2008/48/EG) → `.nein`
    * `> 75 000 EUR` ohne Renovierungs-Rückausnahme (Art. 2 Abs. 2 Buchst. c / Abs. 2a RL 2008/48/EG) → `.nein`
    * zins- und gebührenfrei (Art. 2 Abs. 2 Buchst. f Alt. 1 RL 2008/48/EG) → `.nein`
    * binnen 3 Monaten bei nur geringen Kosten (Art. 2 Abs. 2 Buchst. f Alt. 2 RL 2008/48/EG) → `.nein`
    * im Übrigen maßgeblich `f.vorherVonRL2008_48Erfasst` (und `binnenDreiMonatenGeringeKosten` bei `none`). -/
def unterliegtRL2008_48 (f : GeltungsFall) : Ergebnis :=
  if f.gesamtkreditbetragEur < kleinkreditSchwelleEur ||
     (f.gesamtkreditbetragEur > obergrenzeRL2008_48Eur && !f.zweckRenovierungWohnimmobilie) ||
     f.zinsUndGebuehrenfrei ||
     f.binnenDreiMonatenGeringeKosten == some true then
    .nein
  else
    ergebnisUnd
      (ergebnisNicht (optionBoolZuErgebnis f.binnenDreiMonatenGeringeKosten))
      (optionBoolZuErgebnis f.vorherVonRL2008_48Erfasst)

/-- Prüft die sachlichen Bereichsausnahmen (Art. 2 Abs. 2 Buchst. a–k, Art. 3 Nr. 3 Hs. 2 sowie
    fakultative Totalausnahmen nach Art. 2 Abs. 5 und Art. 2 Abs. 6 UAbs. 2) **vor** dem
    zeitlichen Übergangsrecht (Art. 2 Abs. 2 Buchst. l, Art. 47).
    * `.ja` = vom sachlichen Anwendungsbereich der CCD2 ausgenommen,
    * `.nein` = sachlich im Anwendungsbereich der CCD2,
    * `.offen` = sachliche Ausnahme hängt an ungeklärten Tatsachen/Wertungen. -/
def sachlichAusgenommen
    (lesart : LesartForderungskaufAbs2h)
    (f : GeltungsFall) : Ergebnis :=
  -- Grundpfand- und Immobilienerwerbsausnahmen (Art. 2 Abs. 2 Buchst. a–b)
  if f.immobilienbesichert || f.eigentumserwerbOderErhaltungImmobilie then
    .ja
  -- 100 000-EUR-Obergrenze mit Renovierungs-Rückausnahme (Art. 2 Abs. 2 Buchst. c & Abs. 3)
  else if f.gesamtkreditbetragEur > obergrenzeEur && !f.zweckRenovierungWohnimmobilie then
    .ja
  else
    match f.vertragsArt with
    | .wiederkehrendeLieferungTeilzahlung => .ja
    | .vergleichVorStelle => .ja
    | .wertpapierfinanzierung => .ja
    | .unentgeltlicheStundungBestandsforderung => .ja
    | .pfandkreditHaftungBeschraenkt => .ja
    | .gemeinwohldarlehen => .ja
    | .arbeitnehmerkredit zinsfreiOderUnterMarkt nichtOeffentlich =>
      if zinsfreiOderUnterMarkt && nichtOeffentlich then .ja else .nein
    | .mietOderLeasing kaufpflichtOderOption =>
      if kaufpflichtOderOption then .nein else .ja
    | .zahlungsaufschub z =>
      zahlungsaufschubAusgenommen lesart z
    | .debitkarteZahlungsaufschub institut tage kosten msAktiv =>
      if !msAktiv || !institut || tage > debitkarteZahlungsaufschubTage then
        .nein
      else
        optionBoolZuErgebnis kosten
    | .mitgliederOrganisation voraus _ msTotal marktanteil =>
      if !voraus || !msTotal then
        .nein
      else
        optionBoolZuErgebnis marktanteil
    | .regelKredit | .ueberziehungsmoeglichkeit | .ueberschreitung
    | .umschuldungZahlungsschwierigkeiten _ _ _ _ => .nein

/-- Entscheidet den Anwendungsbereich der RL (EU) 2023/2225 für `f` unter expliziter Angabe beider
    Auslegungslesarten (`lesartStichtag` für den 20. 11. 2026 und `lesartForderungskauf` für
    Art. 2 Abs. 2 Buchst. h UAbs. 1).
    Prüfungsreihenfolge:
    1. Persönlicher Anwendungsbereich (Art. 3 Nr. 1–2),
    2. Sachliche Bereichsausnahmen (Art. 2 Abs. 2 Buchst. a–k, Art. 3 Nr. 3 Hs. 2, Art. 2 Abs. 5–6),
    3. Zeitlicher Anwendungsbereich / Übergangsrecht (Art. 2 Abs. 2 Buchst. l, Art. 47–48) —
       erst nach Bestehen von Schritt 2, sodass sachlich ausgenommene Altverträge (wie
       Immobilienkredite) niemals Art. 23, 24, 25, 28 oder 39 CCD2 unterworfen werden,
    4. Teilregime und Erleichterungen für Neuverträge (Art. 2 Abs. 4, 6, 7, 8). -/
def pruefeAnwendungsbereich
    (lesartStichtag : LesartStichtag20261120)
    (lesartForderungskauf : LesartForderungskaufAbs2h)
    (f : GeltungsFall) : AnwendungsbereichErgebnis :=
  -- 1. Persönlicher Anwendungsbereich (Art. 3 Nr. 1–2)
  if !f.istVerbraucher || !f.istKreditgeber then
    .ausgenommen
  else
    -- 2. Sachliche Bereichsausnahmen (Art. 2 Abs. 2 Buchst. a–k etc.) VOR dem Übergangsrecht!
    match sachlichAusgenommen lesartForderungskauf f with
    | .ja => .ausgenommen
    | .offen => .offen
    | .nein =>
      -- 3. Zeitlicher Anwendungsbereich / Übergangsrecht (Art. 2 Abs. 2 Buchst. l, Art. 47, Art. 48)
      if istAltvertragStichtag lesartStichtag f.abschlussdatum then
        match unterliegtRL2008_48 f with
        | .ja =>
          if f.istUnbefristet then
            .altvertragUnbefristetTeilGeltungCCD2
          else
            .altvertragFortgeltung2008
        | .nein =>
          if f.istUnbefristet then
            .altvertragUnbefristetNurTeilGeltungCCD2
          else
            .altvertragNationalOhneRL2008_48
        | .offen => .offen
      else
        -- 4. Neuverträge unter CCD2: Teilregime (Abs. 4, 6, 7) und Erleichterungen (Abs. 8)
        let regelOderAbs8 : AnwendungsbereichErgebnis :=
          if !f.msErleichterungArt2Abs8Aktiv then
            .vollAnwendbar
          else
            match art2Abs8Tatbestand f with
            | .ja => .anwendbarMitErleichterungArt2Abs8
            | .nein => .vollAnwendbar
            | .offen => .offen
        match f.vertragsArt with
        | .ueberschreitung => .teilAnwendungUeberschreitung
        | .mitgliederOrganisation voraus msTeil _ _ =>
          if voraus && msTeil then .teilAnwendungArt2Abs6 else regelOderAbs8
        | .umschuldungZahlungsschwierigkeiten nichterfuellung wendetAb nichtSchlechter msTeil =>
          if !msTeil || !nichterfuellung then
            regelOderAbs8
          else
            match ergebnisUnd (optionBoolZuErgebnis wendetAb) (optionBoolZuErgebnis nichtSchlechter) with
            | .ja => .teilAnwendungArt2Abs7
            | .nein => regelOderAbs8
            | .offen => .offen
        | _ => regelOderAbs8

/-! ## Beispiele und Grenzfall-Theoreme -/

/-- Basis-Verbraucherkredit ab dem 21. 11. 2026 (`20261121`, unter beiden Stichtagslesarten
    Neurecht) für Grenzfalltests. -/
private def basisKredit (betragEur : Nat) (art : KreditvertragsArt) : GeltungsFall where
  istVerbraucher := true
  istKreditgeber := true
  abschlussdatum := 20261121
  istUnbefristet := false
  gesamtkreditbetragEur := betragEur
  immobilienbesichert := false
  eigentumserwerbOderErhaltungImmobilie := false
  zweckRenovierungWohnimmobilie := false
  zinsUndGebuehrenfrei := false
  binnenDreiMonatenGeringeKosten := some false
  msErleichterungArt2Abs8Aktiv := false
  vorherVonRL2008_48Erfasst := some true
  vertragsArt := art

/-- Exakte Obergrenze 100 000 EUR vs. 100 001 EUR (Art. 2 Abs. 2 Buchst. c) sowie
    Renovierungs-Rückausnahme nach Art. 2 Abs. 3 vs. Grundpfand-Ausschluss nach Buchst. a. -/
theorem grenze_100000_vs_100001_eur
    (lesartStichtag : LesartStichtag20261120)
    (lesart : LesartForderungskaufAbs2h) :
    pruefeAnwendungsbereich lesartStichtag lesart (basisKredit 100000 .regelKredit) = .vollAnwendbar ∧
    pruefeAnwendungsbereich lesartStichtag lesart (basisKredit 100001 .regelKredit) = .ausgenommen ∧
    pruefeAnwendungsbereich lesartStichtag lesart
      { basisKredit 150000 .regelKredit with zweckRenovierungWohnimmobilie := true }
      = .vollAnwendbar ∧
    pruefeAnwendungsbereich lesartStichtag lesart
      { basisKredit 150000 .regelKredit with
        zweckRenovierungWohnimmobilie := true, immobilienbesichert := true }
      = .ausgenommen := by
  cases lesartStichtag <;> cases lesart <;> decide

/-- Erstmalige Einbeziehung unter CCD2: Kleinkredite unter 200 EUR (199 EUR vs. 200 EUR),
    zins- und gebührenfreie Kredite, kurzfristige Kredite ≤ 3 Monate sowie Überziehungsmöglichkeiten
    sind stets im Anwendungsbereich; Art. 2 Abs. 8 eröffnet Mitgliedstaaten lediglich punktuelle
    Erleichterungen bei einzelnen Informationspflichten, keine Bereichsausnahme. -/
theorem kleinkredit_unter_200_und_abs8_erleichterung
    (lesartStichtag : LesartStichtag20261120)
    (lesart : LesartForderungskaufAbs2h) :
    pruefeAnwendungsbereich lesartStichtag lesart (basisKredit 199 .regelKredit) = .vollAnwendbar ∧
    pruefeAnwendungsbereich lesartStichtag lesart
      { basisKredit 199 .regelKredit with msErleichterungArt2Abs8Aktiv := true }
      = .anwendbarMitErleichterungArt2Abs8 ∧
    pruefeAnwendungsbereich lesartStichtag lesart
      { basisKredit 200 .regelKredit with msErleichterungArt2Abs8Aktiv := true }
      = .vollAnwendbar ∧
    pruefeAnwendungsbereich lesartStichtag lesart
      { basisKredit 500 .regelKredit with
        zinsUndGebuehrenfrei := true, msErleichterungArt2Abs8Aktiv := true }
      = .anwendbarMitErleichterungArt2Abs8 ∧
    pruefeAnwendungsbereich lesartStichtag lesart (basisKredit 500 .ueberziehungsmoeglichkeit) =
      .vollAnwendbar := by
  cases lesartStichtag <;> cases lesart <;> decide

/-- Exakte BNPL- und Zahlungsaufschub-Grenzen nach Art. 2 Abs. 2 Buchst. h (inkl. anbieterbezogenem
    UAbs.-2-Kriterium für Omnichannel-Nicht-KMU):
    * Nicht-KMU mit ISS-Fernabsatzangebot (UAbs. 2 — gilt anbieterbezogen auch für dessen
      stationäre / In-Store-Zahlungsaufschübe!): 14 Tage ausgenommen, 15 Tage erfasst.
    * KMU (auch mit Online-Shop) oder rein stationäres Nicht-KMU ohne jegliches ISS-Fernabsatzangebot
      (UAbs. 1): 50 Tage ausgenommen, 51 Tage erfasst.
    * Rückausnahme für zwischengeschaltete dritte Kreditgeber: selbst bei 10 Tagen zinsfrei
      stets von der CCD2 erfasst (`.nein` bei `zahlungsaufschubAusgenommen`). -/
theorem bnpl_grenzen_14_15_50_51_tage (lesart : LesartForderungskaufAbs2h) :
    let nichtKmuMitIss (tage : Nat) : ZahlungsaufschubFall :=
      { anbieterIstLieferant := true
        dritterBietetKredit := false
        dritterErwirbtZahlungsanspruch := false
        zinsUndGebuehrenfreiMitBegrenztenVerzugskosten := some true
        zahlungsfristTage := tage
        kmuStatus := .nichtKmu
        anbieterBietetIssFernabsatzAn := true }
    let kmuMitIss (tage : Nat) : ZahlungsaufschubFall :=
      { nichtKmuMitIss tage with kmuStatus := .kmu }
    let reinStationaerNichtKmu (tage : Nat) : ZahlungsaufschubFall :=
      { nichtKmuMitIss tage with anbieterBietetIssFernabsatzAn := false }
    let dritterKreditgeber : ZahlungsaufschubFall :=
      { kmuMitIss 10 with dritterBietetKredit := true }
    zahlungsaufschubAusgenommen lesart (nichtKmuMitIss 14) = .ja ∧
    zahlungsaufschubAusgenommen lesart (nichtKmuMitIss 15) = .nein ∧
    zahlungsaufschubAusgenommen lesart (kmuMitIss 50) = .ja ∧
    zahlungsaufschubAusgenommen lesart (kmuMitIss 51) = .nein ∧
    zahlungsaufschubAusgenommen lesart (reinStationaerNichtKmu 50) = .ja ∧
    zahlungsaufschubAusgenommen lesart (reinStationaerNichtKmu 51) = .nein ∧
    zahlungsaufschubAusgenommen lesart dritterKreditgeber = .nein := by
  cases lesart <;> decide

/-- Textasymmetrie beim Forderungskauf (Factoring) in Art. 2 Abs. 2 Buchst. h UAbs. 1 vs. UAbs. 2:
    * Bei Nicht-KMU mit ISS-Fernabsatzangebot (UAbs. 2 Ziff. i — anbieterbezogen inkl. stationärer
      Omnichannel-Verkäufe) schließt der Forderungserwerb eines Dritten die Ausnahme in **beiden**
      Lesarten zwingend aus (`.nein`, also CCD2 anwendbar).
    * Bei KMU oder rein stationären Nicht-KMU ohne ISS-Fernabsatzangebot (UAbs. 1 Ziff. i) fehlt
      die Klausel „noch erwirbt ein Dritter ein Zahlungsanspruch“: nach strengem Wortlaut bleibt
      die 50-Tage-Ausnahme bestehen (`.ja`), nach der Umgehungslesart über Art. 43 Abs. 2 bleibt
      das Ergebnis `.offen`. -/
theorem bnpl_forderungskauf_asymmetrie_abs2h :
    let factoringNichtKmuMitIss : ZahlungsaufschubFall :=
      { anbieterIstLieferant := true
        dritterBietetKredit := false
        dritterErwirbtZahlungsanspruch := true
        zinsUndGebuehrenfreiMitBegrenztenVerzugskosten := some true
        zahlungsfristTage := 14
        kmuStatus := .nichtKmu
        anbieterBietetIssFernabsatzAn := true }
    let factoringKmuMitIss : ZahlungsaufschubFall :=
      { factoringNichtKmuMitIss with kmuStatus := .kmu, zahlungsfristTage := 30 }
    zahlungsaufschubAusgenommen .wortlautOhneForderungskaufKlausel factoringNichtKmuMitIss = .nein ∧
    zahlungsaufschubAusgenommen .umgehungsverbotArt43Abs2 factoringNichtKmuMitIss = .nein ∧
    zahlungsaufschubAusgenommen .wortlautOhneForderungskaufKlausel factoringKmuMitIss = .ja ∧
    zahlungsaufschubAusgenommen .umgehungsverbotArt43Abs2 factoringKmuMitIss = .offen := by
  decide

/-- Exakte 40- vs. 41-Tage-Grenze für die mitgliedstaatliche Ausnahme bei Debitkarten mit
    Zahlungsaufschub (Art. 2 Abs. 5) sowie Teilregime für Überschreitungen (Art. 2 Abs. 4). -/
theorem debitkarte_40_vs_41_tage_und_ueberschreitung
    (lesartStichtag : LesartStichtag20261120)
    (lesart : LesartForderungskaufAbs2h) :
    pruefeAnwendungsbereich lesartStichtag lesart
      (basisKredit 1500 (.debitkarteZahlungsaufschub true 40 (some true) true)) = .ausgenommen ∧
    pruefeAnwendungsbereich lesartStichtag lesart
      (basisKredit 1500 (.debitkarteZahlungsaufschub true 41 (some true) true)) = .vollAnwendbar ∧
    pruefeAnwendungsbereich lesartStichtag lesart
      (basisKredit 1500 (.debitkarteZahlungsaufschub true 40 (some true) false)) = .vollAnwendbar ∧
    pruefeAnwendungsbereich lesartStichtag lesart
      (basisKredit 500 .ueberschreitung) = .teilAnwendungUeberschreitung := by
  cases lesartStichtag <;> cases lesart <;> decide

/-- Stichtag **20. November 2026** (`20261120`), exakte Lesartendivergenz zwischen Art. 2 Abs. 2
    Buchst. l / Art. 47 UAbs. 2 („am 20. November 2026 bestehen“) und Art. 48 Abs. 1 UAbs. 2
    („ab dem 20. November 2026“) sowie abgeleiteter Katalog für unbefristete Altverträge:
    * `20261119`: in **beiden** Stichtagslesarten Altvertrag (`.altvertragFortgeltung2008` bzw.
      `.altvertragUnbefristetTeilGeltungCCD2`).
    * `20261120`: exakte Divergenz — `.vollAnwendbar` unter `bestehendVorTagesbeginn` vs.
      `.altvertragFortgeltung2008` unter `bestehendEinschliesslichStichtag`!
    * `20261121`: in **beiden** Stichtagslesarten Neurecht (`.vollAnwendbar`).
    * Unbefristete Altverträge (aus `katalogArt47UAbs3` abgeleitet): Art. 24 Abs. 3–4 und Art. 25
      Abs. 1 Satz 2 & Abs. 2 gelten, Art. 25 Abs. 4–5, Art. 31 und Art. 35 gelten **nicht**! -/
theorem stichtag_20261120_und_altvertrag_asymmetrie_art47 (lesart : LesartForderungskaufAbs2h) :
    -- 19. 11. 2026: immer Altvertrag (beide Lesarten)
    pruefeAnwendungsbereich .bestehendVorTagesbeginn lesart
      { basisKredit 5000 .regelKredit with abschlussdatum := 20261119, istUnbefristet := false }
      = .altvertragFortgeltung2008 ∧
    pruefeAnwendungsbereich .bestehendEinschliesslichStichtag lesart
      { basisKredit 5000 .regelKredit with abschlussdatum := 20261119, istUnbefristet := false }
      = .altvertragFortgeltung2008 ∧
    pruefeAnwendungsbereich .bestehendVorTagesbeginn lesart
      { basisKredit 5000 .ueberziehungsmoeglichkeit with
        abschlussdatum := 20261119, istUnbefristet := true }
      = .altvertragUnbefristetTeilGeltungCCD2 ∧
    -- 20. 11. 2026: exakte Lesartendivergenz zwischen Art. 47 UAbs. 2 und Art. 48 Abs. 1 UAbs. 2
    pruefeAnwendungsbereich .bestehendVorTagesbeginn lesart
      { basisKredit 5000 .regelKredit with abschlussdatum := 20261120, istUnbefristet := false }
      = .vollAnwendbar ∧
    pruefeAnwendungsbereich .bestehendEinschliesslichStichtag lesart
      { basisKredit 5000 .regelKredit with abschlussdatum := 20261120, istUnbefristet := false }
      = .altvertragFortgeltung2008 ∧
    -- 21. 11. 2026: immer Neurecht (beide Lesarten)
    pruefeAnwendungsbereich .bestehendVorTagesbeginn lesart
      { basisKredit 5000 .regelKredit with abschlussdatum := 20261121, istUnbefristet := false }
      = .vollAnwendbar ∧
    pruefeAnwendungsbereich .bestehendEinschliesslichStichtag lesart
      { basisKredit 5000 .regelKredit with abschlussdatum := 20261121, istUnbefristet := false }
      = .vollAnwendbar ∧
    -- Abgeleiteter Katalog Art. 47 UAbs. 3
    katalogArt47UAbs3.Nodup ∧
    altvertragUnbefristetGiltCCD2Norm .art23_sollzinssatz = true ∧
    altvertragUnbefristetGiltCCD2Norm .art24_abs3_4_kuendigungRatenzahlung = true ∧
    altvertragUnbefristetGiltCCD2Norm .art25_abs1s2_abs2_ueberschreitungInfo = true ∧
    altvertragUnbefristetGiltCCD2Norm .art25_abs4_5_kuendigungRatenzahlung = false ∧
    altvertragUnbefristetGiltCCD2Norm .art28_unbefristeteKuendigung = true ∧
    altvertragUnbefristetGiltCCD2Norm .art39_forderungsabtretung = true ∧
    altvertragUnbefristetGiltCCD2Norm .art31_zinsobergrenzen = false ∧
    altvertragUnbefristetGiltCCD2Norm .art35_nachsicht = false := by
  cases lesart <;> decide

/-- Vorrang sachlicher Bereichsausnahmen (Art. 2 Abs. 2 Buchst. a–k) vor dem Übergangsrecht
    (Art. 47) sowie korrekte Abgrenzung der RL-2008/48/EG-Fortgeltung:
    * Ein bestehender unbefristeter **grundpfandrechtlich besicherter Immobilienkredit** (Buchst. a)
      oder ein unbefristeter Kredit > 100 000 EUR ohne Renovierungszweck (Buchst. c) ist
      `.ausgenommen` und wird **niemals** Art. 23, 24, 25, 28 oder 39 CCD2 unterworfen.
    * Befristete Altverträge außerhalb des Anwendungsbereichs der RL 2008/48/EG (`150 EUR < 200`,
      `85 000 EUR > 75 000`, zins- und gebührenfrei, oder sonstige 2008/48-Ausnahme) liefern
      `.altvertragNationalOhneRL2008_48` statt `.altvertragFortgeltung2008`; unbefristete solche
      Altverträge liefern `.altvertragUnbefristetNurTeilGeltungCCD2`; ungeklärte 2008/48-Erfassung
      liefert ehrlich `.offen`. -/
theorem altvertrag_ausnahmen_vorrang_und_rl2008_48_grenzen
    (lesartStichtag : LesartStichtag20261120)
    (lesart : LesartForderungskaufAbs2h) :
    -- Sachliche Ausnahmen schlagen Art. 47 UAbs. 3 auch bei unbefristeten Altverträgen!
    pruefeAnwendungsbereich lesartStichtag lesart
      { basisKredit 50000 .regelKredit with
        abschlussdatum := 20261119, istUnbefristet := true, immobilienbesichert := true }
      = .ausgenommen ∧
    pruefeAnwendungsbereich lesartStichtag lesart
      { basisKredit 150000 .regelKredit with
        abschlussdatum := 20261119, istUnbefristet := true }
      = .ausgenommen ∧
    -- Keine Fortgeltung der RL 2008/48/EG bei Altverträgen außerhalb ihres Anwendungsbereichs
    pruefeAnwendungsbereich lesartStichtag lesart
      { basisKredit 150 .regelKredit with abschlussdatum := 20261119, istUnbefristet := false }
      = .altvertragNationalOhneRL2008_48 ∧
    pruefeAnwendungsbereich lesartStichtag lesart
      { basisKredit 85000 .regelKredit with abschlussdatum := 20261119, istUnbefristet := false }
      = .altvertragNationalOhneRL2008_48 ∧
    pruefeAnwendungsbereich lesartStichtag lesart
      { basisKredit 5000 .regelKredit with
        abschlussdatum := 20261119, istUnbefristet := false, zinsUndGebuehrenfrei := true }
      = .altvertragNationalOhneRL2008_48 ∧
    pruefeAnwendungsbereich lesartStichtag lesart
      { basisKredit 5000 .ueberziehungsmoeglichkeit with
        abschlussdatum := 20261119, istUnbefristet := true,
        vorherVonRL2008_48Erfasst := some false }
      = .altvertragUnbefristetNurTeilGeltungCCD2 ∧
    pruefeAnwendungsbereich lesartStichtag lesart
      { basisKredit 5000 .regelKredit with
        abschlussdatum := 20261119, istUnbefristet := false,
        vorherVonRL2008_48Erfasst := none }
      = .offen := by
  cases lesartStichtag <;> cases lesart <;> decide

/-- Brücke zu VRRL Art. 15 Abs. 1 und anderen Altverweisen auf RL 2008/48/EG:
    Art. 47 UAbs. 4 i. V. m. Anhang IV leitet Verweise auf Art. 15 RL 2008/48/EG (verbundene
    Kreditverträge) auf Art. 27 RL (EU) 2023/2225 um. -/
theorem verweisumleitung_vrrl_art15_auf_ccd2_art27 :
    umleitungAnhangIV .art15_verbundeneVertraege = "Art. 27" ∧
    umleitungAnhangIV .art14_widerruf = "Art. 26" ∧
    umleitungAnhangIV .art16_vorzeitigeRueckzahlung = "Art. 29" ∧
    umleitungAnhangIV .art8_kreditwuerdigkeit = "Art. 18" := by
  decide

/-- Miet- und Leasingverträge mit Kaufoption werden unter CCD2 erfasst; reine Miet- oder Leasingverträge
    ohne Kaufpflicht oder Kaufoption bleiben ausgenommen (Art. 2 Abs. 2 Buchst. g). -/
theorem miet_leasing_kaufoption_art2_2_g
    (lesartStichtag : LesartStichtag20261120)
    (lesart : LesartForderungskaufAbs2h) :
    pruefeAnwendungsbereich lesartStichtag lesart (basisKredit 25000 (.mietOderLeasing true)) =
      .vollAnwendbar ∧
    pruefeAnwendungsbereich lesartStichtag lesart (basisKredit 25000 (.mietOderLeasing false)) =
      .ausgenommen := by
  cases lesartStichtag <;> cases lesart <;> decide

end EuLawLean.Verbraucherkredit
