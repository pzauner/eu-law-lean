import EuLawLean.SEPA.EchtzeitueberweisungenUndVoP
import EuLawLean.Verbandsklagen.FinanzierungVerjaehrungVergleich

/-!
# SEPA-Verordnung: Zuständige Behörden, Sanktionen, außergerichtliche Streitbeilegung, delegierte Rechtsakte und Überprüfung (Art. 10–15 VO (EU) Nr. 260/2012 i. d. F. VO (EU) 2024/886)

Fassung: Konsolidierte Fassung vom 8. 4. 2024 (`02012R0260-20240408`, Revision `002.004`,
einschließlich der durch VO (EU) 2024/886 eingefügten Art. 11 Abs. 1a–1d und Art. 15 Abs. 2–6);
ergänzend Erstfassung `32012R0260` (nur ErwG 26–28) und Änderungsverordnung `32024R0886`
(nur ErwG 27, 29) sowie für die Cross-Act-Brücke zum kollektiven Verbraucherrechtsschutz
Verbandsklagen-RL `02020L1828-20260802` (Anhang I Nr. (41)).

Modelliert:
* **Art. 10 (Zuständige Behörden):**
  - Benennung staatlicher oder ausdrücklich befugter Stellen (inkl. nationaler Zentralbanken),
    Notifizierung an Kommission (und spätere Änderungen an Kommission und EBA),
    Zusammenarbeitspflicht bei mehreren zuständigen Behörden im selben Mitgliedstaat sowie
    grenzüberschreitende Aufsichtskooperation (Hinweis: Verweis auf Art. 24 RL 2007/64/EG ist
    über Art. 114 Abs. 2 RL (EU) 2015/2366 aufgefangen — `V | W1`).
* **Art. 11 (Sanktionen — inkl. Abs. 1a, 1b, 1c, 1d und Abs. 2):**
  - **Abs. 1 und 1a (historischer Umsetzungs-Zeitversatz):** Während die materiellen Pflichten nach
    Art. 5a (Entgegennahme Euro-MS), Art. 5b (Entgeltgleichheit Euro-MS) und Art. 5d
    (Sanktionsscreening) bereits am **9. Januar 2025** (`20250109`) griffen, lief die
    mitgliedstaatliche Frist zur Festlegung der Sanktionsregeln für Art. 5a–5d („Abweichend von
    Absatz 1“) erst bis zum **9. April 2025** (`20250409`) — formal charakterisiert als
    historisches dreimonatiges Zeitversatzfenster `20250109 ≤ d < 20250409` (keine echte
    Durchsetzungslücke angesichts der allgemeinen Behördenbefugnisse nach Art. 10 Abs. 4 und des
    inzwischen abgelaufenen Zeitfensters).
  - **Abs. 1b (Harmonisiertes Sanktionsminimum für Verstöße gegen Art. 5d):**
    - Juristische Personen (`Buchst. a` + `UAbs. 2`): maximale Geldbußen von **mindestens 10 %**
      des jährlichen Gesamtnettoumsatzes im vorangegangenen Geschäftsjahr (bei Tochterunternehmen:
      konsolidierter Abschluss des **obersten Mutterunternehmens**!). Exakte ganzzahlige Prüfung
      `hoechstbusseCent * 10 ≥ massgeblicherUmsatzCent` ohne Rundungsverlust (zweiseitige `↔`-Grenze).
    - Natürliche Personen (`Buchst. b`): Höchstbetrag von **mindestens 5 000 000 EUR** (bzw.
      Gegenwert in Landeswährung am **8. April 2024** = `20240408`; zweiseitige Kante `4_999_999`
      vs. `5_000_000` EUR).
  - **Abs. 1c (Wartungs-Ausnahme von Sanktionen nach Abs. 1a):** Keine Sanktion bei Verstoß gegen
    die 24/7-Erreichbarkeit (Art. 5a Abs. 1 UAbs. 2), wenn Zahlungskonten wegen geplanter
    Wartungsmaßnahmen mit vorhersehbarer kurzzeitiger Nichtverfügbarkeit oder geplanter
    System-Nichtverfügbarkeit sämtlicher Echtzeitüberweisungen nicht erreichbar sind —
    **vorausgesetzt**, die Zahlungsdienstnutzer wurden **im Voraus informiert**.
  - **Abs. 1d (Justizbehörden-Öffnungsklausel)** für Mitgliedstaaten ohne Verwaltungssanktionen.
  - **Abs. 2 (Verbraucher-Sanktionsausschluss):** Die in Abs. 1 genannten Sanktionen werden nicht
    auf Verbraucher angewandt (z. B. Verbraucher als Zahler im Rahmen des Art. 9 Abs. 1).
* **Art. 12 (Außergerichtliche Beschwerde- und Rechtsbehelfsverfahren / ADR) & Cross-Act-Brücke
  zu `EuLawLean.Verbandsklagen` (`Anhang I Nr. (41) RL (EU) 2020/1828`):**
  - Pflicht zur Einrichtung angemessener und wirksamer ADR-Verfahren (Abs. 1), jedoch
    mitgliedstaatliche Beschränkungsoption nach **Art. 12 Abs. 3** auf nur Verbraucher oder nur
    Verbraucher und Kleinstunternehmen (`nationalesRechtUngeklaert → .offen`).
  - Formale Verknüpfung mit `EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2` und
    `stichtagAnwendungArt22Und24` auf Grundlage von **Anhang I Nr. (41) RL (EU) 2020/1828**
    (unter ausdrücklich offengelegter Behandlung des statischen ABl.-2012-Verweises als dynamischen
    Verweis einschließlich Art. 5a–5d): Verbandsklagen (Unterlassung und Abhilfe) stehen
    ausschließlich zum Schutz von **Verbrauchern** offen, während Unternehmen (einschließlich
    Kleinstunternehmen) weder Zugang zu Verbandsklagen noch unionsrechtlich zwingend Zugang zu
    ADR nach Art. 12 Abs. 3 haben.
* **Art. 13–14 (Delegierte Rechtsakte) und Art. 15 (Überprüfung und jährliche Meldungen):**
  - Befugnisübertragung zur Änderung des Anhangs (5-Jahres-Perioden ab 31. 3. 2012,
    Einwandsfrist 3 Monate + 3 Monate Verlängerung = max. 6 Monate).
  - Gesetzliche Berichts- und Meldestichtage (`20170201`, `20240609`, `20250409`, `20251009`,
    `20270409`, `20281009` mit Referenzdatum `20221026`).

Nicht modelliert:
* Nationale Bußgeldzumessungskriterien im Einzelfall (Angemessenheit, Verhältnismäßigkeit,
  Abschreckungswirkung innerhalb des gesetzlichen Rahmens) und die konkreten nationalen
  Umsetzungsgesetze zu Art. 11 und Art. 12.
* Konkrete EBA-Meldebögen (ITS nach Art. 15 Abs. 5) und historische Wechselkurse vom 8. April 2024
  für Nicht-Euro-Währungen nach Art. 11 Abs. 1b Buchst. b.
-/

namespace EuLawLean.SEPA

open EuLawLean

/-! ## Wörtliche Zitate (`02012R0260-20240408`, ErwG `32012R0260` / `32024R0886`, `02020L1828-20260802`) -/

def erwg27_2012 : Zitat := zitat "32012R0260" "ErwG 27"
  "Die Mitgliedstaaten sollten Vorschriften für Sanktionen für Verstöße gegen diese Verordnung \
  festlegen und sicherstellen, dass diese Sanktionen wirksam, verhältnismäßig und abschreckend \
  sind sowie angewandt werden. Diese Sanktionen sollten nicht für Verbraucher gelten."

def erwg28_2012 : Zitat := zitat "32012R0260" "ErwG 28"
  "Die Mitgliedstaaten sollten beschließen können, dass diese Verfahren nur für Verbraucher oder \
  nur für Verbraucher und Kleinstunternehmen gelten."

def erwg27_2024 : Zitat := zitat "32024R0886" "ErwG 27"
  "Es sollte möglich sein, Sanktionen nicht nur gegen Zahlungsdienstleister zu verhängen, sondern \
  auch gegen natürliche Personen, die Mitglieder der Geschäftsleitung oder des Leitungsorgans \
  eines Zahlungsdienstleisters sind."

def erwg29_2024 : Zitat := zitat "32024R0886" "ErwG 29"
  "Die Kommission sollte dem Europäischen Parlament und dem Rat einen Bericht mit einer Bewertung \
  der Entwicklung der Entgelte für Zahlungskonten sowie für nationale und grenzüberschreitende \
  Überweisungen und Echtzeitüberweisungen in Euro und in anderen Währungen seit der Annahme des \
  Gesetzgebungsvorschlags der Kommission für diese Änderungsverordnung, d. h. dem 26. Oktober \
  2022, vorlegen"

def art10_1_4 : Zitat := zitat "02012R0260-20240408" "Art. 10 Abs. 4"
  "Die zuständigen Behörden überwachen die Einhaltung dieser Verordnung durch die \
  Zahlungsdienstleister wirksam und treffen alle erforderlichen Maßnahmen, um diese Einhaltung \
  sicherzustellen. Sie kooperieren untereinander gemäß Artikel 24 der Richtlinie 2007/64/EG und \
  gemäß Artikel 31 der Verordnung (EU) Nr. 1093/2010."

def art11_1 : Zitat := zitat "02012R0260-20240408" "Art. 11 Abs. 1"
  "Die Mitgliedstaaten legen bis zum 1. Februar 2013 Regeln für die im Falle eines Verstoßes \
  gegen diese Verordnung geltenden Sanktionen fest und treffen alle erforderlichen Maßnahmen, um \
  sicherzustellen, dass diese angewandt werden. Die Sanktionen müssen wirksam, verhältnismäßig \
  und abschreckend sein."

def art11_1a : Zitat := zitat "02012R0260-20240408" "Art. 11 Abs. 1a"
  "Abweichend von Absatz 1 dieses Artikels legen die Mitgliedstaaten bis zum 9. April 2025 Regeln \
  für die im Falle eines Verstoßes gegen die Artikel 5a bis 5d geltenden Sanktionen fest und \
  treffen alle erforderlichen Maßnahmen, um sicherzustellen, dass diese angewandt werden. Diese \
  Sanktionen müssen wirksam, verhältnismäßig und abschreckend sein."

def art11_1b : Zitat := zitat "02012R0260-20240408" "Art. 11 Abs. 1b"
  "Die Mitgliedstaaten stellen sicher, dass die bei Verstößen gegen Artikel 5d zu verhängenden \
  Sanktionen Folgendes umfassen: a) im Fall einer juristischen Person maximale Geldbußen von \
  mindestens 10 % des jährlichen Gesamtnettoumsatzes der juristischen Person im vorangegangenen \
  Geschäftsjahr; b) im Fall einer natürlichen Person Geldbußen mit einem Höchstbetrag von \
  mindestens 5 000 000 EUR bzw. in Mitgliedstaaten, deren Währung nicht der Euro ist, dem \
  Gegenwert in der Landeswährung am 8. April 2024."

def art11_1b_konzern : Zitat := zitat "02012R0260-20240408" "Art. 11 Abs. 1b UAbs. 2"
  "der Umsatz, der sich aus dem konsolidierten Abschluss des obersten Mutterunternehmens im \
  vorangegangenen Geschäftsjahr ergibt."

def art11_1c : Zitat := zitat "02012R0260-20240408" "Art. 11 Abs. 1c"
  "Die in Absatz 1a dieses Artikels genannten Sanktionen werden nicht bei Verstößen gegen das \
  Erfordernis der Erreichbarkeit nach Artikel 5a Absatz 1 Unterabsatz 2 verhängt, wenn die von \
  Zahlungsdienstleistern geführten Zahlungskonten aufgrund geplanter Wartungsmaßnahmen, die mit \
  einer vorhersehbaren kurzzeitigen Nichtverfügbarkeit einhergehen, oder aufgrund einer geplanten \
  Nichtverfügbarkeit sämtlicher Echtzeitüberweisungen im Rahmen des einschlägigen \
  Zahlungssystems nicht für Echtzeitüberweisungen erreichbar sind, vorausgesetzt die \
  Zahlungsdienstnutzer wurden im Voraus über die geplanten Wartungsmaßnahmen oder die geplante \
  Nichtverfügbarkeit informiert."

def art11_1d : Zitat := zitat "02012R0260-20240408" "Art. 11 Abs. 1d"
  "Abweichend von Absatz 1b kann dieser Artikel — wenn die Rechtsordnung des Mitgliedstaats keine \
  Verwaltungssanktionen vorsieht — so angewandt werden, dass die Sanktion von der zuständigen \
  Behörde in die Wege geleitet und von den Justizbehörden verhängt wird"

def art11_2 : Zitat := zitat "02012R0260-20240408" "Art. 11 Abs. 2"
  "Die in Absatz 1 genannten Sanktionen werden nicht auf Verbraucher angewandt."

def art12_1_3 : Zitat := zitat "02012R0260-20240408" "Art. 12 Abs. 1 und 3"
  "Die Mitgliedstaaten können beschließen, dass dieser Artikel nur für Zahlungsdienstnutzer gilt, \
  die Verbraucher sind, oder nur für solche, die Verbraucher und Kleinstunternehmen sind."

def art13_14 : Zitat := zitat "02012R0260-20240408" "Art. 13"
  "Der Kommission wird die Befugnis übertragen, gemäß Artikel 14 zur Änderung des Anhangs \
  delegierte Rechtsakte zu erlassen, um den technischen Fortschritt und Marktentwicklungen zu \
  berücksichtigen."

def art14_5 : Zitat := zitat "02012R0260-20240408" "Art. 14 Abs. 5"
  "Ein delegierter Rechtsakt, der gemäß Artikel 13 erlassen wurde, tritt nur in Kraft, wenn weder \
  das Europäische Parlament noch der Rat innerhalb einer Frist von drei Monaten nach Übermittlung \
  dieses Rechtsakts an das Europäische Parlament und den Rat Einwände erhoben haben oder wenn vor \
  Ablauf dieser Frist das Europäische Parlament und der Rat beide der Kommission mitgeteilt haben, \
  dass sie keine Einwände erheben werden. Auf Betreiben des Europäischen Parlaments oder des Rates \
  wird diese Frist um drei Monate verlängert."

def art15_2_6 : Zitat := zitat "02012R0260-20240408" "Art. 15 Abs. 2"
  "Die Kommission legt dem Europäischen Parlament und dem Rat spätestens bis zum 9. Oktober 2028 \
  einen Bericht vor, dem gegebenenfalls ein Gesetzgebungsvorschlag beigefügt ist."

def art15_3 : Zitat := zitat "02012R0260-20240408" "Art. 15 Abs. 3"
  "Die Zahlungsdienstleister legen diese Berichte alle zwölf Monate vor. Der erste Bericht wird am \
  9. April 2025 vorgelegt und enthält Informationen über die Höhe der Entgelte und über \
  verweigerten Zahlungsausführungen im Zeitraum vom 26. Oktober 2022 bis zum Ende des \
  vorangegangenen Kalenderjahrs."

def anhangI_nr41_verbandsklagen : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (41)"
  "(41) Verordnung (EU) Nr. 260/2012 des Europäischen Parlaments und des Rates vom 14. März 2012 \
  zur Festlegung der technischen Vorschriften und der Geschäftsanforderungen für Überweisungen und \
  Lastschriften in Euro und zur Änderung der Verordnung (EG) Nr. 924/2009 (ABl. L 94 vom \
  30.3.2012, S. 22)."

/-! ## Art. 10–11: Zuständige Behörden, Sanktionsstichtage, Art.-5d-Mindesthöchstbußen und Ausnahmen -/

/-- Stichtage der Aufsichts- und Sanktionsvorschriften (Art. 10, Art. 11). -/
def stichtagBehoerdenNotifizierungArt10Abs2 : DatumZahl := 20130201
def stichtagSanktionenAllgemeinArt11Abs1 : DatumZahl := 20130201
def stichtagSanktionenEchtzeitArt11Abs1a : DatumZahl := 20250409
def stichtagWechselkursArt11Abs1b : DatumZahl := 20240408

/-- Prüft, ob am Datum `d` die mitgliedstaatliche Umsetzungsfrist nach Art. 11 Abs. 1a zur
    Festlegung der Sanktionsregeln für Art. 5a–5d (`9. April 2025`) bereits abgelaufen ist.
    Unberührt bleiben die allgemeinen Überwachungs- und Sicherstellungsbefugnisse der zuständigen
    Behörden nach Art. 10 Abs. 4 sowie etwaige bereits vor dem 9. April 2025 erlassene nationale
    Sanktionsvorschriften. -/
def sanktionsUmsetzungsfristArt11Abs1aAbgelaufen (d : DatumZahl) : Bool :=
  d ≥ stichtagSanktionenEchtzeitArt11Abs1a

/-- Historisches dreimonatiges Umsetzungs-Zeitversatzfenster (9. 1. 2025 bis 8. 4. 2025) zwischen
    dem materiellen Geltungsbeginn der ersten Stufe (Art. 5a Entgegennahme Euro-MS, Art. 5b
    Entgeltgleichheit Euro-MS, Art. 5d Bestandskundenscreening ab `20250109`) und der
    mitgliedstaatlichen Frist zur Festlegung der Sanktionsregeln nach **Art. 11 Abs. 1a**
    (`20250409`).
    Dies stellt keine echte Durchsetzungslücke dar, da die allgemeinen Aufsichts- und
    Sicherstellungsbefugnisse der zuständigen Behörden nach Art. 10 Abs. 4 fortgalten und das
    Zeitfenster inzwischen abgelaufen ist; der Satz charakterisiert exakt über `↔` die
    Datumswerte `d`, an denen die materiellen Pflichten der ersten Stufe bereits konkret greifen,
    während die mitgliedstaatliche Art.-11-Abs.-1a-Frist noch nicht abgelaufen war. -/
theorem art11Abs1a_zeitversatz_sanktionsumsetzung (d : DatumZahl) :
    (pflichtArt5aZeitlichAktiv .euroMitgliedstaat .kreditinstitutOderSonstigerZdl .entgegennahme d = true ∧
     entgeltVerstossArt5bAbs1
       { gebiet := .euroMitgliedstaat
       , datum := d
       , entgeltEchtzeitCent := 50
       , entgeltStandardCent := 0
       , entsprechendeArt := some true } = .ja ∧
     bestandskundenScreeningKonformArt5dAbs1 true d 0 (some true) = .nein ∧
     sanktionsUmsetzungsfristArt11Abs1aAbgelaufen d = false) ↔
      20250109 ≤ d ∧ d < 20250409 := by
  unfold pflichtArt5aZeitlichAktiv stichtagPflichtArt5a stichtagArt5aEuroEntgegennahme
    entgeltVerstossArt5bAbs1 stichtagPflichtArt5b stichtagArt5bEuro
    bestandskundenScreeningKonformArt5dAbs1 stichtagArt5dEinheitlich
    sanktionsUmsetzungsfristArt11Abs1aAbgelaufen stichtagSanktionenEchtzeitArt11Abs1a
    optionBoolZuErgebnis
  constructor
  · rintro ⟨h5a, _, _, h11⟩
    simp only [decide_eq_true_eq] at h5a
    simp only [decide_eq_false_iff_not, Nat.not_le] at h11
    exact ⟨h5a, h11⟩
  · rintro ⟨h1, h2⟩
    have hNotLt : ¬ (d < 20250109) := Nat.not_lt.mpr h1
    have hNotGe : ¬ (20250409 ≤ d) := Nat.not_le.mpr h2
    simp [h1, hNotLt, hNotGe]

/-- Gesetzliche Untergrenze für den Bußgeld-Höchstbetrag gegen natürliche Personen bei Verstößen
    gegen Art. 5d nach Art. 11 Abs. 1b Buchst. b: **5 000 000 EUR**. -/
def mindestHoechstbusseNatuerlichEurArt11Abs1b : Nat := 5000000

/-- Adressat und Umsatzbasis zur Prüfung der harmonisierten Mindesthöchstbußen nach Art. 11 Abs. 1b
    bei Verstößen gegen Art. 5d. -/
inductive SanktionsAdressatArt11Abs1b where
  /-- Eigenständige juristische Person: maßgeblich ist ihr eigener jährlicher Gesamtnettoumsatz
      im vorangegangenen Geschäftsjahr (in Cent). -/
  | juristischePersonEigenstaendig (jahresNettoUmsatzCent : Nat)
  /-- Tochterunternehmen eines Mutterunternehmens i. S. d. Art. 2 Nr. 9 RL 2013/34/EU oder eines
      sonstigen beherrschenden Unternehmens (Art. 11 Abs. 1b UAbs. 2): maßgeblich ist der
      konsolidierte Gesamtnettoumsatz des **obersten Mutterunternehmens** im vorangegangenen
      Geschäftsjahr (in Cent), nicht der Einzelumsatz der Tochter! -/
  | juristischePersonTochter (einzelUmsatzCent konzernUmsatzOberstesMutterCent : Nat)
  /-- Natürliche Person (z. B. Mitglied der Geschäftsleitung oder des Leitungsorgans, ErwG 27
      VO 2024/886): maßgeblich ist der absolute Mindest-Höchstbetrag von 5 000 000 EUR. -/
  | natuerlichePerson
deriving DecidableEq, Repr

/-- Berechnet den maßgeblichen Jahresnettoumsatz (in Cent) nach Art. 11 Abs. 1b Buchst. a und UAbs. 2. -/
def massgeblicherUmsatzArt11Abs1bCent : SanktionsAdressatArt11Abs1b → Option Nat
  | .juristischePersonEigenstaendig u => some u
  | .juristischePersonTochter _ konzernUmsatz => some konzernUmsatz
  | .natuerlichePerson => none

/-- Art. 11 Abs. 1b: Genügt der im nationalen Recht vorgesehene Bußgeld-Höchstbetrag
    (`hoechstbusseCent`, in Cent) dem unionsrechtlichen Minimum für Verstöße gegen Art. 5d?
    - Juristische Person: exakt `hoechstbusseCent * 10 ≥ massgeblicherUmsatzCent` (mindestens 10 %
      ohne ganzzahlige Abrundung!).
    - Natürliche Person: exakt `hoechstbusseCent ≥ 500_000_000` Cent (= 5 000 000 EUR). -/
def nationalerBussgeldrahmenKonformArt11Abs1b (adressat : SanktionsAdressatArt11Abs1b)
    (hoechstbusseCent : Nat) : Bool :=
  match adressat with
  | .juristischePersonEigenstaendig u => hoechstbusseCent * 10 ≥ u
  | .juristischePersonTochter _ konzernUmsatz => hoechstbusseCent * 10 ≥ konzernUmsatz
  | .natuerlichePerson => hoechstbusseCent ≥ mindestHoechstbusseNatuerlichEurArt11Abs1b * 100

theorem bussgeldrahmen_juristisch_10prozent_iff (u b : Nat) :
    nationalerBussgeldrahmenKonformArt11Abs1b (.juristischePersonEigenstaendig u) b = true ↔
      u ≤ b * 10 := by
  simp [nationalerBussgeldrahmenKonformArt11Abs1b]

theorem bussgeldrahmen_natuerlich_5mio_iff (b : Nat) :
    nationalerBussgeldrahmenKonformArt11Abs1b .natuerlichePerson b = true ↔
      500000000 ≤ b := by
  simp [nationalerBussgeldrahmenKonformArt11Abs1b, mindestHoechstbusseNatuerlichEurArt11Abs1b]

/-- Struktureller Kantencheck zu Art. 11 Abs. 1b (natürliche Person `4 999 999,99` vs.
    `5 000 000,00 EUR` sowie Konzernumsatz-Durchgriff bei einem Tochterunternehmen mit
    `10 Mio. EUR` Einzelumsatz und `1 Mrd. EUR` Konzernumsatz des obersten Mutterunternehmens). -/
theorem bussgeldrahmen_art11Abs1b_beidseitige_beispiele :
    nationalerBussgeldrahmenKonformArt11Abs1b .natuerlichePerson 499999999 = false ∧
    nationalerBussgeldrahmenKonformArt11Abs1b .natuerlichePerson 500000000 = true ∧
    nationalerBussgeldrahmenKonformArt11Abs1b
      (.juristischePersonTochter 1000000000 100000000000) 1000000000 = false ∧
    nationalerBussgeldrahmenKonformArt11Abs1b
      (.juristischePersonTochter 1000000000 100000000000) 9999999999 = false ∧
    nationalerBussgeldrahmenKonformArt11Abs1b
      (.juristischePersonTochter 1000000000 100000000000) 10000000000 = true := by
  decide

/-- Ursache einer Nichterreichbarkeit für Echtzeitüberweisungen (Art. 5a Abs. 1 UAbs. 2) im
    Rahmen der Sanktionsausnahme des Art. 11 Abs. 1c. -/
inductive UrsacheNichterreichbarkeitArt11Abs1c where
  /-- Geplante Wartungsmaßnahme des ZDL; ob die damit verbundene Nichtverfügbarkeit
      „vorhersehbar“ und „kurzzeitig“ ist, ist ein unbestimmter Rechtsbegriff (`Option Bool`). -/
  | geplanteWartung (vorhersehbarKurzzeitig : Option Bool)
  /-- Geplante Nichtverfügbarkeit sämtlicher Echtzeitüberweisungen im Rahmen des einschlägigen
      Zahlungssystems (z. B. geplantes Wartungsfenster von TIPS / RT1). -/
  | geplanteSystemNichtverfuegbarkeit
  /-- Ungeplante Störung oder sonstiger Verstoß (nicht von Art. 11 Abs. 1c gedeckt). -/
  | ungeplanteStoerungOderSonstiges
deriving DecidableEq, Repr

/-- Art. 11 Abs. 1c: Ist die Verhängung von Sanktionen nach Art. 11 Abs. 1a wegen fehlender
    24/7-Erreichbarkeit (Art. 5a Abs. 1 UAbs. 2) ausgeschlossen?
    Zwingende Voraussetzung ist in beiden Fallgruppen die **Vorabinformation** der
    Zahlungsdienstnutzer. -/
def sanktionsAusschlussWartungArt11Abs1c (ursache : UrsacheNichterreichbarkeitArt11Abs1c)
    (nutzerImVorausInformiert : Bool) : Ergebnis :=
  if !nutzerImVorausInformiert then
    .nein
  else
    match ursache with
    | .geplanteWartung kurzzeitig => optionBoolZuErgebnis kurzzeitig
    | .geplanteSystemNichtverfuegbarkeit => .ja
    | .ungeplanteStoerungOderSonstiges => .nein

/-- Struktureller Tabellencheck zu Art. 11 Abs. 1c (Wartungs-Ausnahme mit Vorabinformation). -/
theorem wartungsAusschluss_art11Abs1c_faelle :
    sanktionsAusschlussWartungArt11Abs1c (.geplanteWartung (some true)) true = .ja ∧
    sanktionsAusschlussWartungArt11Abs1c (.geplanteWartung (some true)) false = .nein ∧
    sanktionsAusschlussWartungArt11Abs1c (.geplanteWartung none) true = .offen ∧
    sanktionsAusschlussWartungArt11Abs1c .geplanteSystemNichtverfuegbarkeit true = .ja ∧
    sanktionsAusschlussWartungArt11Abs1c .ungeplanteStoerungOderSonstiges true = .nein := by
  decide

/-- Art. 11 Abs. 2: Dürfen Sanktionen nach Art. 11 Abs. 1 (z. B. bei Verstoß gegen Art. 9 Abs. 1)
    gegen einen Zahlungsdienstnutzer verhängt werden? Gegen **Verbraucher** stets ausgeschlossen! -/
def sanktionArt11Abs1ZulaessigGegenNutzer (nutzer : NutzerStatus) : Bool :=
  nutzer != .verbraucher

/-- Struktureller Tabellencheck zu Art. 11 Abs. 2 (Verbraucher-Sanktionsausschluss). -/
theorem verbraucher_keine_sanktion_art11Abs2 :
    sanktionArt11Abs1ZulaessigGegenNutzer .verbraucher = false ∧
    sanktionArt11Abs1ZulaessigGegenNutzer .kleinstunternehmen = true ∧
    sanktionArt11Abs1ZulaessigGegenNutzer .sonstigesUnternehmenOderBehoerde = true := by
  decide

/-! ## Art. 12: Außergerichtliche Beschwerde- und Rechtsbehelfsverfahren (ADR) & Cross-Act-Brücke zu Verbandsklagen -/

/-- Nutzung der mitgliedstaatlichen Beschränkungsoption in Art. 12 Abs. 3. -/
inductive AdrUmfangMitgliedstaatArt12Abs3 where
  /-- Mitgliedstaat hat keine Beschränkung nach Abs. 3 erlassen: ADR steht allen
      Zahlungsdienstnutzern offen (Regelfall Art. 12 Abs. 1). -/
  | alleZahlungsdienstnutzer
  /-- Mitgliedstaat hat ADR auf Verbraucher und Kleinstunternehmen beschränkt (Art. 12 Abs. 3 Alt. 2). -/
  | nurVerbraucherUndKleinstunternehmen
  /-- Mitgliedstaat hat ADR ausschließlich auf Verbraucher beschränkt (Art. 12 Abs. 3 Alt. 1). -/
  | nurVerbraucher
  /-- Nationales Umsetzungsrecht im konkreten Mitgliedstaat nicht im Modell hinterlegt (`→ .offen`). -/
  | nationalesRechtUngeklaert
deriving DecidableEq, Repr

/-- Art. 12 Abs. 1 und 3: Besteht für den Zahlungsdienstnutzer unionsrechtlich ein Zugang zu
    außergerichtlichen Beschwerde- und Rechtsbehelfsverfahren (ADR)? -/
def adrZugangArt12 (msOption : AdrUmfangMitgliedstaatArt12Abs3) (nutzer : NutzerStatus) :
    Ergebnis :=
  match nutzer with
  | .verbraucher => .ja
  | .kleinstunternehmen =>
    match msOption with
    | .alleZahlungsdienstnutzer | .nurVerbraucherUndKleinstunternehmen => .ja
    | .nurVerbraucher => .nein
    | .nationalesRechtUngeklaert => .offen
  | .sonstigesUnternehmenOderBehoerde =>
    match msOption with
    | .alleZahlungsdienstnutzer => .ja
    | .nurVerbraucherUndKleinstunternehmen | .nurVerbraucher => .nein
    | .nationalesRechtUngeklaert => .offen

/-- Verbraucher haben nach Art. 12 Abs. 1 und 3 **unabhängig von der nationalen Option** stets
    Zugang zu außergerichtlichen Beschwerde- und Rechtsbehelfsverfahren. -/
theorem adr_verbraucher_immer_zugang_art12 (opt : AdrUmfangMitgliedstaatArt12Abs3) :
    adrZugangArt12 opt .verbraucher = .ja := rfl

/-- Struktureller Tabellencheck zu Art. 12 Abs. 3 (Unternehmen und Kleinstunternehmen hängen vom
    nationalen Umsetzungsrecht ab). -/
theorem adr_unternehmen_abhaengig_von_art12Abs3 :
    adrZugangArt12 .nurVerbraucher .kleinstunternehmen = .nein ∧
    adrZugangArt12 .nurVerbraucherUndKleinstunternehmen .kleinstunternehmen = .ja ∧
    adrZugangArt12 .nurVerbraucherUndKleinstunternehmen .sonstigesUnternehmenOderBehoerde = .nein ∧
    adrZugangArt12 .nationalesRechtUngeklaert .kleinstunternehmen = .offen := by
  decide

/-- Cross-Act-Brücke zu `EuLawLean.Verbandsklagen` (`Anhang I Nr. (41) RL (EU) 2020/1828`):
    Prüft über die echte Bezugnahme auf `EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2`
    (mit `EuLawLean.Verbandsklagen.AnwendungsbereichLageArt2`) und den zeitlichen Geltungsbeginn
    `EuLawLean.Verbandsklagen.stichtagAnwendungArt22Und24` (`25. Juni 2023`, Art. 24 Abs. 1), ob
    bei einem Verstoß eines Unternehmers/ZDL gegen die SEPA-VO eine Verbandsklage (Unterlassung
    und/oder Abhilfe) nach RL (EU) 2020/1828 eröffnet ist.
    * **Verbraucherbeschränkung:** Gemäß Art. 2 Abs. 1 und ErwG 14 RL (EU) 2020/1828 sind
      Verbandsklagen ausschließlich zum Schutz der **Kollektivinteressen der Verbraucher** eröffnet
      (nicht zugunsten von Kleinstunternehmen oder sonstigen Unternehmen).
    * **Offengelegte Auslegungsannahme (statischer vs. dynamischer Verweis):** Anhang I Nr. (41)
      RL (EU) 2020/1828 verweist seinem Wortlaut nach statisch auf die Erstfassungs-Fundstelle
      `ABl. L 94 vom 30.3.2012, S. 22` der VO (EU) Nr. 260/2012. Diese Modellierung behandelt
      Anhang I Nr. (41) ausdrücklich als **dynamischen Verweis** auf die geltende konsolidierte
      SEPA-VO einschließlich der durch VO (EU) 2024/886 eingefügten Art. 5a–5d (`normInAnhangI := true`). -/
def verbandsklageFuerSepaVerstossZulaessig (datum : DatumZahl) (nutzer : NutzerStatus)
    (kollektivInteressenBeeintraechtigt : Option Bool)
    (zeitstatus : EuLawLean.Verbandsklagen.VerstossZeitstatus := .fortdauernd) : Ergebnis :=
  if datum < EuLawLean.Verbandsklagen.stichtagAnwendungArt22Und24 then
    .nein
  else
    let verbraucherBetroffen : Option Bool :=
      match nutzer with
      | .verbraucher => kollektivInteressenBeeintraechtigt
      | .kleinstunternehmen | .sonstigesUnternehmenOderBehoerde => some false
    EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2
      { verstossDurchUnternehmer := some true
      , normInAnhangI := true
      , kollektivinteressenVerbraucherBetroffenOderBedroht := verbraucherBetroffen
      , zeitstatus := zeitstatus
      , nationaleAusdehnungErwG18 := false }

/-- Durchsetzungsasymmetrie zwischen Verbrauchern und Unternehmen (inkl. Kleinstunternehmen)
    im Zusammenspiel von Art. 12 Abs. 3 SEPA-VO und Anhang I Nr. (41) RL (EU) 2020/1828 (unter der
    offengelegten dynamischen Auslegung von Anhang I Nr. (41) inkl. Art. 5a–5d):
    Verbraucher genießen ab dem 25. 6. 2023 sowohl zwingenden ADR-Zugang als auch kollektiven
    Rechtsschutz über `EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2`, während
    Unternehmen beide Rechtsbehelfe verlieren können. -/
theorem durchsetzungsasymmetrie_verbraucher_vs_unternehmen (d : DatumZahl)
    (hd : EuLawLean.Verbandsklagen.stichtagAnwendungArt22Und24 ≤ d) :
    (adrZugangArt12 .nurVerbraucher .verbraucher = .ja ∧
     verbandsklageFuerSepaVerstossZulaessig d .verbraucher (some true) = .ja) ∧
    (adrZugangArt12 .nurVerbraucher .kleinstunternehmen = .nein ∧
     verbandsklageFuerSepaVerstossZulaessig d .kleinstunternehmen (some true) = .nein) := by
  have hlt : ¬ (d < EuLawLean.Verbandsklagen.stichtagAnwendungArt22Und24) := Nat.not_lt.mpr hd
  simp [adrZugangArt12, verbandsklageFuerSepaVerstossZulaessig, hlt,
        EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2,
        EuLawLean.Verbandsklagen.ergebnisUnd,
        EuLawLean.Verbandsklagen.optionBoolZuErgebnis]

/-! ## Art. 13–14 (Delegierte Rechtsakte) und Art. 15 (Überprüfung und Meldungen) -/

/-- Regel-Einwandsfrist und maximale verlängerte Einwandsfrist (in Monaten) für delegierte
    Rechtsakte der Kommission zur Änderung des Anhangs nach Art. 13 und Art. 14 Abs. 5. -/
def einwandsfristMonateArt14Abs5 : Nat := 3
def maxEinwandsfristVerlaengertMonateArt14Abs5 : Nat := 6

/-- Prüft, ob ein delegierter Rechtsakt nach Art. 13 / Art. 14 Abs. 5 in Kraft treten darf
    (weder EP noch Rat haben innerhalb der maßgeblichen Frist Einwände erhoben, oder beide haben
    vorab Verzicht auf Einwände mitgeteilt). -/
def delegierterRechtsaktKannInKraftTretenArt14Abs5
    (einwandErhoben : Bool) (verlaengert : Bool) (monateSeitUebermittlung : Nat)
    (beideVerzichtMitgeteilt : Bool) : Bool :=
  if einwandErhoben then
    false
  else if beideVerzichtMitgeteilt then
    true
  else
    let frist :=
      if verlaengert then maxEinwandsfristVerlaengertMonateArt14Abs5
      else einwandsfristMonateArt14Abs5
    monateSeitUebermittlung ≥ frist

/-- Struktureller Kantencheck zu Art. 14 Abs. 5 (`2`/`3` bzw. `5`/`6` Monate, Einwand, Verzicht). -/
theorem delegierterRechtsakt_einwandsfrist_kanten :
    delegierterRechtsaktKannInKraftTretenArt14Abs5 false false 2 false = false ∧
    delegierterRechtsaktKannInKraftTretenArt14Abs5 false false 3 false = true ∧
    delegierterRechtsaktKannInKraftTretenArt14Abs5 false true 5 false = false ∧
    delegierterRechtsaktKannInKraftTretenArt14Abs5 false true 6 false = true ∧
    delegierterRechtsaktKannInKraftTretenArt14Abs5 true false 6 false = false ∧
    delegierterRechtsaktKannInKraftTretenArt14Abs5 false true 1 true = true := by
  decide

/-- Gesetzliche Berichts- und Meldestichtage nach Art. 15 Abs. 1 bis 6. -/
def stichtagBerichtErstfassungArt15Abs1 : DatumZahl := 20170201
def stichtagEbaMeldeboegenEntwurfArt15Abs5 : DatumZahl := 20240609
def stichtagErsteZdlMeldungArt15Abs3 : DatumZahl := 20250409
def stichtagErsteBehoerdenMeldungArt15Abs4 : DatumZahl := 20251009
def stichtagBerichtHindernisseArt15Abs6 : DatumZahl := 20270409
def stichtagBerichtEntgelteUndArt5dArt15Abs2 : DatumZahl := 20281009
def referenzdatumEntgeltentwicklungArt15Abs2_3 : DatumZahl := 20221026

/-- Struktureller Tabellencheck der zeitlichen Reihenfolge der Überprüfungs- und Meldestichtage
    in Art. 15 Abs. 2–6. -/
theorem art15_melde_und_berichtskaskade_geordnet :
    referenzdatumEntgeltentwicklungArt15Abs2_3 < stichtagEbaMeldeboegenEntwurfArt15Abs5 ∧
    stichtagEbaMeldeboegenEntwurfArt15Abs5 < stichtagErsteZdlMeldungArt15Abs3 ∧
    stichtagErsteZdlMeldungArt15Abs3 < stichtagErsteBehoerdenMeldungArt15Abs4 ∧
    stichtagErsteBehoerdenMeldungArt15Abs4 < stichtagBerichtHindernisseArt15Abs6 ∧
    stichtagBerichtHindernisseArt15Abs6 < stichtagBerichtEntgelteUndArt5dArt15Abs2 := by
  decide

end EuLawLean.SEPA
