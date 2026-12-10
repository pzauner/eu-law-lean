import EuLawLean.DSGVO.FristenUndAuskunft

/-!
# DSGVO: Haftung, Schadenersatz und Geldbußen (Art. 82, Art. 83 VO (EU) 2016/679)

Fassung: Amtsblatt der Europäischen Union L 119/1 vom 4. 5. 2016 (`32016R0679`).

Modelliert:
* Art. 82 Abs. 1: Anspruch jeder Person auf Ersatz materiellen oder immateriellen Schadens wegen
  eines Verstoßes gegen die DSGVO (Verstoß, tatsächlicher Schaden und Kausalität kumulativ; keine
  Erheblichkeitsschwelle nach EuGH Rs. C-300/21 *Österreichische Post*).
* Art. 82 Abs. 2: Differenzierte Haftung — jeder beteiligte Verantwortliche haftet für jeden
  Schaden aus einer DSGVO-widrigen Verarbeitung; ein Auftragsverarbeiter haftet nur bei Verstoß
  gegen speziell den Auftragsverarbeitern auferlegte Pflichten oder bei Handeln außerhalb bzw.
  entgegen rechtmäßig erteilter Weisungen des Verantwortlichen.
* Art. 82 Abs. 3: Haftungsbefreiung (Exkulpation) nur bei Nachweis, in keinerlei Hinsicht für den
  schadensauslösenden Umstand verantwortlich zu sein.
* Art. 82 Abs. 4 und 5: Gesamtschuldnerische Haftung mehrerer Verantwortlicher bzw.
  Auftragsverarbeiter für den gesamten Schaden (Abs. 4) sowie Rückgriffsanspruch im Innenverhältnis
  nach vollständiger Zahlung (Abs. 5).
* Art. 83 Abs. 1 und 2: Einzelfallbemessung (wirksam, verhältnismäßig, abschreckend; Kriterien
  Buchst. a bis k). Beträge innerhalb der Obergrenze sind im Modell daher stets `.offen`, nie `.ja`;
  Beträge über der Obergrenze sind `.nein`.
* Art. 83 Abs. 3: Einheitliche Obergrenze bei mehreren Verstößen im Rahmen gleicher oder miteinander
  verbundener Verarbeitungsvorgänge (Gesamtbetrag übersteigt nicht den Betrag für den
  schwerwiegendsten Verstoß — Maximum, keine Addition).
* Art. 83 Abs. 4, 5 und 6: Zweistufiger Bußgeldrahmen — Stufe 1 (Abs. 4: bis zu 10 000 000 EUR oder
  bei Unternehmen bis zu 2 % des weltweiten Vorjahresumsatzes, je nachdem, welcher Betrag höher ist)
  und Stufe 2 (Abs. 5 und 6: bis zu 20 000 000 EUR oder bei Unternehmen bis zu 4 % des weltweiten
  Vorjahresumsatzes, je nachdem, welcher Betrag höher ist — einschließlich Verstößen gegen die
  Betroffenenrechte nach Art. 12 bis 22). Exakter Übergangspunkt zwischen Festbetrag und
  Umsatzprozentsatz bei 500 000 000 EUR Umsatz in beiden Stufen; Nicht-Unternehmen sind stets auf
  10 Mio. bzw. 20 Mio. EUR begrenzt.
* Art. 83 Abs. 7: Öffnungsklausel für mitgliedstaatliche Vorschriften über Geldbußen gegen Behörden
  und öffentliche Stellen.

Prozentrechnung ohne Division: Die Umsatzgrenze `b ≤ p % von u` wird exakt ohne Rundung als
`100 * b ≤ p * u` geprüft.

Lesarten und Fassungshinweis:
* Art. 83 Abs. 1 nennt in der modellierten Amtsblattfassung ABl. L 119/1 wörtlich „Verstöße gegen
  diese Verordnung gemäß den Absätzen 5 und 6“ (Redaktionsversehen; durch Berichtigung ABl. L 127/2
  vom 23. 5. 2018 auf „Absätzen 4, 5 und 6“ ergänzt). Das Modell wendet den Einzelfallvorbehalt
  einheitlich auf beide Bußgeldstufen (Abs. 4 sowie Abs. 5–6) an.
* Art. 83 Abs. 4 bis 6 „Unternehmen“: Der Unternehmensbegriff folgt nach ErwG 150 dem funktionalen
  Wettbewerbsrecht der Art. 101 und 102 AEUV (wirtschaftliche Einheit, ggf. Konzernumsatz;
  bestätigt durch EuGH Rs. C-807/21 *Deutsche Wohnen*). Ob der Adressat ein Unternehmen ist und wie
  hoch der relevante weltweite Jahresumsatz ist, wird als Parameter übergeben.

Nicht modelliert:
* Bemessung der konkreten Schadenshöhe nach nationalem Recht (unter Wahrung von Äquivalenz- und
  Effektivitätsgrundsatz) sowie gerichtliche Zuständigkeit nach Art. 82 Abs. 6 i. V. m. Art. 79.
* Einzelne Zumessungskriterien des Art. 83 Abs. 2 Buchst. a bis k, Verschuldenserfordernis im
  Bußgeldverfahren (EuGH Rs. C-807/21), Verfahrensgarantien (Art. 83 Abs. 8), dänisches/estnisches
  Gerichtsmodell (Art. 83 Abs. 9) sowie sonstige Sanktionen nach Art. 84.
-/

namespace EuLawLean.DSGVO

open EuLawLean

/-! ## Zitate -/

def art82_1 : Zitat := zitat "32016R0679" "Art. 82 Abs. 1"
  "Jede Person, der wegen eines Verstoßes gegen diese Verordnung ein materieller oder immaterieller \
  Schaden entstanden ist, hat Anspruch auf Schadenersatz gegen den Verantwortlichen oder gegen den \
  Auftragsverarbeiter."

def art82_2 : Zitat := zitat "32016R0679" "Art. 82 Abs. 2"
  "Jeder an einer Verarbeitung beteiligte Verantwortliche haftet für den Schaden, der durch eine \
  nicht dieser Verordnung entsprechende Verarbeitung verursacht wurde. Ein Auftragsverarbeiter \
  haftet für den durch eine Verarbeitung verursachten Schaden nur dann, wenn er seinen speziell den \
  Auftragsverarbeitern auferlegten Pflichten aus dieser Verordnung nicht nachgekommen ist oder \
  unter Nichtbeachtung der rechtmäßig erteilten Anweisungen des für die Datenverarbeitung \
  Verantwortlichen oder gegen diese Anweisungen gehandelt hat."

def art82_3 : Zitat := zitat "32016R0679" "Art. 82 Abs. 3"
  "Der Verantwortliche oder der Auftragsverarbeiter wird von der Haftung gemäß Absatz 2 befreit, \
  wenn er nachweist, dass er in keinerlei Hinsicht für den Umstand, durch den der Schaden \
  eingetreten ist, verantwortlich ist."

def art82_4 : Zitat := zitat "32016R0679" "Art. 82 Abs. 4"
  "Ist mehr als ein Verantwortlicher oder mehr als ein Auftragsverarbeiter bzw. sowohl ein \
  Verantwortlicher als auch ein Auftragsverarbeiter an derselben Verarbeitung beteiligt und sind sie \
  gemäß den Absätzen 2 und 3 für einen durch die Verarbeitung verursachten Schaden verantwortlich, \
  so haftet jeder Verantwortliche oder jeder Auftragsverarbeiter für den gesamten Schaden, damit \
  ein wirksamer Schadensersatz für die betroffene Person sichergestellt ist."

def art82_5 : Zitat := zitat "32016R0679" "Art. 82 Abs. 5"
  "Hat ein Verantwortlicher oder Auftragsverarbeiter gemäß Absatz 4 vollständigen Schadenersatz für \
  den erlittenen Schaden gezahlt, so ist dieser Verantwortliche oder Auftragsverarbeiter berechtigt, \
  von den übrigen an derselben Verarbeitung beteiligten für die Datenverarbeitung Verantwortlichen \
  oder Auftragsverarbeitern den Teil des Schadenersatzes zurückzufordern, der unter den in Absatz 2 \
  festgelegten Bedingungen ihrem Anteil an der Verantwortung für den Schaden entspricht."

def art83_1 : Zitat := zitat "32016R0679" "Art. 83 Abs. 1"
  "Jede Aufsichtsbehörde stellt sicher, dass die Verhängung von Geldbußen gemäß diesem Artikel für \
  Verstöße gegen diese Verordnung gemäß den Absätzen 5 und 6 in jedem Einzelfall wirksam, \
  verhältnismäßig und abschreckend ist."

def art83_3 : Zitat := zitat "32016R0679" "Art. 83 Abs. 3"
  "Verstößt ein Verantwortlicher oder ein Auftragsverarbeiter bei gleichen oder miteinander \
  verbundenen Verarbeitungsvorgängen vorsätzlich oder fahrlässig gegen mehrere Bestimmungen dieser \
  Verordnung, so übersteigt der Gesamtbetrag der Geldbuße nicht den Betrag für den \
  schwerwiegendsten Verstoß."

def art83_4 : Zitat := zitat "32016R0679" "Art. 83 Abs. 4"
  "Bei Verstößen gegen die folgenden Bestimmungen werden im Einklang mit Absatz 2 Geldbußen von bis \
  zu 10 000 000 EUR oder im Fall eines Unternehmens von bis zu 2 % seines gesamten weltweit \
  erzielten Jahresumsatzes des vorangegangenen Geschäftsjahrs verhängt, je nachdem, welcher der \
  Beträge höher ist:"

def art83_4_a : Zitat := zitat "32016R0679" "Art. 83 Abs. 4 Buchst. a"
  "die Pflichten der Verantwortlichen und der Auftragsverarbeiter gemäß den Artikeln 8, 11, 25 bis \
  39, 42 und 43;"

def art83_4_b : Zitat := zitat "32016R0679" "Art. 83 Abs. 4 Buchst. b"
  "die Pflichten der Zertifizierungsstelle gemäß den Artikeln 42 und 43;"

def art83_4_c : Zitat := zitat "32016R0679" "Art. 83 Abs. 4 Buchst. c"
  "die Pflichten der Überwachungsstelle gemäß Artikel 41 Absatz 4."

def art83_5 : Zitat := zitat "32016R0679" "Art. 83 Abs. 5"
  "Bei Verstößen gegen die folgenden Bestimmungen werden im Einklang mit Absatz 2 Geldbußen von bis \
  zu 20 000 000 EUR oder im Fall eines Unternehmens von bis zu 4 % seines gesamten weltweit \
  erzielten Jahresumsatzes des vorangegangenen Geschäftsjahrs verhängt, je nachdem, welcher der \
  Beträge höher ist:"

def art83_5_a : Zitat := zitat "32016R0679" "Art. 83 Abs. 5 Buchst. a"
  "die Grundsätze für die Verarbeitung, einschließlich der Bedingungen für die Einwilligung, gemäß \
  den Artikeln 5, 6, 7 und 9;"

def art83_5_b : Zitat := zitat "32016R0679" "Art. 83 Abs. 5 Buchst. b"
  "die Rechte der betroffenen Person gemäß den Artikeln 12 bis 22;"

def art83_5_c : Zitat := zitat "32016R0679" "Art. 83 Abs. 5 Buchst. c"
  "die Übermittlung personenbezogener Daten an einen Empfänger in einem Drittland oder an eine \
  internationale Organisation gemäß den Artikeln 44 bis 49;"

def art83_5_d : Zitat := zitat "32016R0679" "Art. 83 Abs. 5 Buchst. d"
  "alle Pflichten gemäß den Rechtsvorschriften der Mitgliedstaaten, die im Rahmen des Kapitels IX \
  erlassen wurden;"

def art83_5_e : Zitat := zitat "32016R0679" "Art. 83 Abs. 5 Buchst. e"
  "Nichtbefolgung einer Anweisung oder einer vorübergehenden oder endgültigen Beschränkung oder \
  Aussetzung der Datenübermittlung durch die Aufsichtsbehörde gemäß Artikel 58 Absatz 2 oder \
  Nichtgewährung des Zugangs unter Verstoß gegen Artikel 58 Absatz 1."

def art83_6 : Zitat := zitat "32016R0679" "Art. 83 Abs. 6"
  "Bei Nichtbefolgung einer Anweisung der Aufsichtsbehörde gemäß Artikel 58 Absatz 2 werden im \
  Einklang mit Absatz 2 des vorliegenden Artikels Geldbußen von bis zu 20 000 000 EUR oder im Fall \
  eines Unternehmens von bis zu 4 % seines gesamten weltweit erzielten Jahresumsatzes des \
  vorangegangenen Geschäftsjahrs verhängt, je nachdem, welcher der Beträge höher ist."

def art83_7 : Zitat := zitat "32016R0679" "Art. 83 Abs. 7"
  "Unbeschadet der Abhilfebefugnisse der Aufsichtsbehörden gemäß Artikel 58 Absatz 2 kann jeder \
  Mitgliedstaat Vorschriften dafür festlegen, ob und in welchem Umfang gegen Behörden und \
  öffentliche Stellen, die in dem betreffenden Mitgliedstaat niedergelassen sind, Geldbußen \
  verhängt werden können."

/-! ## Art. 82: Haftung und Recht auf Schadenersatz -/

/-- Schadensart nach Art. 82 Abs. 1: sowohl materieller als auch immaterieller Schaden ist
    ersatzfähig. -/
inductive Schadensart where
  | materiell
  | immateriell
deriving DecidableEq, Repr

/-- Rolle des in Anspruch genommenen Akteurs nach Art. 82 Abs. 2. -/
inductive AkteurArt82 where
  /-- An der Verarbeitung beteiligter Verantwortlicher (Abs. 2 Satz 1). -/
  | verantwortlicher
  /-- Auftragsverarbeiter (Abs. 2 Satz 2): haftet nur bei Verletzung spezifischer
      Auftragsverarbeiterpflichten oder bei weisungswidrigem Handeln. -/
  | auftragsverarbeiter
      (verstossGegenAuftragsverarbeiterPflicht : Bool)
      (handelnGegenRechtmaessigeWeisung : Bool)
deriving DecidableEq, Repr

/-- Sachverhalt eines Schadenersatzanspruchs nach Art. 82 Abs. 1 bis 3. -/
structure HaftungsfallArt82 where
  akteur : AkteurArt82
  /-- Liegt ein Verstoß gegen die DSGVO vor? -/
  verstossGegenDSGVO : Ergebnis
  /-- Art des eingetretenen Schadens (`none`, wenn kein Schaden entstanden ist). -/
  schadensart : Option Schadensart
  /-- Steht der Eintritt des (materiellen oder immateriellen) Schadens fest? -/
  schadenEntstanden : Ergebnis := .ja
  /-- Kausalzusammenhang zwischen Verstoß und Schaden. -/
  kausalitaet : Ergebnis := .ja
  /-- Art. 82 Abs. 3: Hat der Akteur nachgewiesen, in **keinerlei Hinsicht** für den
      schadensauslösenden Umstand verantwortlich zu sein? -/
  exkulpationInKeinerleiHinsichtNachgewiesen : Ergebnis := .nein
deriving DecidableEq, Repr

/-- Dreiwertige Konjunktion für Tatbestandsmerkmale. -/
private def undE (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .nein, _ | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Negation für Exkulpationstatbestände. -/
private def nichtE : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Art. 82 Abs. 2: Liegt ein haftungsbegründender Pflichtenkreis des Akteurs vor? -/
def AkteurArt82.imHaftungskreis : AkteurArt82 → Bool
  | .verantwortlicher => true
  | .auftragsverarbeiter pflichtVerletzt weisungswidrig => pflichtVerletzt || weisungswidrig

/-- Art. 82 Abs. 1 bis 3: Besteht ein Schadenersatzanspruch dem Grunde nach?
    (Die konkrete Schadenshöhe richtet sich nach nationalem Recht und bleibt offen.) -/
def art82HaftungDemGrundeNach (f : HaftungsfallArt82) : Ergebnis :=
  if !f.akteur.imHaftungskreis then .nein
  else
    let schadenStatus : Ergebnis :=
      match f.schadensart with
      | none => .nein
      | some _ => f.schadenEntstanden
    undE f.verstossGegenDSGVO
      (undE schadenStatus
        (undE f.kausalitaet (nichtE f.exkulpationInKeinerleiHinsichtNachgewiesen)))

/-- Art. 82 Abs. 4: Gesamtschuldnerische Haftung für den gesamten Schaden, wenn mehrere
    Verantwortliche oder Auftragsverarbeiter an derselben Verarbeitung beteiligt und nach Abs. 2
    und 3 verantwortlich sind.
    * `anzahlHaftenderBeteiligter ≥ 2` und der betrachtete Akteur haftet nach Abs. 2–3 (`.ja`) →
      gesamtschuldnerische Haftung für den gesamten Schaden (`.ja`).
    * Bei nur einem Haftenden greift Abs. 4 nicht (`.nein`; Einzelhaftung folgt unmittelbar aus
      Abs. 1–3). -/
def art82GesamtschuldnerischeHaftung (anzahlHaftenderBeteiligter : Nat)
    (haftungDiesesAkteurs : Ergebnis) : Ergebnis :=
  if anzahlHaftenderBeteiligter < 2 then .nein
  else haftungDiesesAkteurs

/-- Art. 82 Abs. 5: Rückgriffsanspruch eines nach Abs. 4 in Anspruch genommenen Akteurs gegen
    übrige mitverantwortliche Beteiligte im Innenverhältnis. -/
def art82RueckgriffAnspruch (vollstaendigGezahlt : Bool)
    (mitverantwortungAndererBeteiligter : Ergebnis) : Ergebnis :=
  if !vollstaendigGezahlt then .nein
  else mitverantwortungAndererBeteiligter

/-! ## Art. 83: Geldbußen (Zweistufiger Bußgeldrahmen und Tateinheit) -/

/-- Die beiden Bußgeldstufen nach Art. 83 Abs. 4 sowie Abs. 5 und 6. -/
inductive BussgeldStufe where
  /-- Art. 83 Abs. 4: bis zu 10 000 000 EUR oder bei Unternehmen bis zu 2 % des weltweiten
      Vorjahresumsatzes (je nachdem, welcher Betrag höher ist). -/
  | stufe1
  /-- Art. 83 Abs. 5 und 6: bis zu 20 000 000 EUR oder bei Unternehmen bis zu 4 % des weltweiten
      Vorjahresumsatzes (je nachdem, welcher Betrag höher ist). -/
  | stufe2
deriving DecidableEq, Repr

/-- Festbetrags-Obergrenze in vollen Euro. -/
def BussgeldStufe.festbetragEuro : BussgeldStufe → Nat
  | .stufe1 => 10_000_000
  | .stufe2 => 20_000_000

/-- Umsatz-Höchstsatz in Prozent (nur für Unternehmen). -/
def BussgeldStufe.prozentsatz : BussgeldStufe → Nat
  | .stufe1 => 2
  | .stufe2 => 4

/-- Schwerwiegendere von zwei Bußgeldstufen (für Art. 83 Abs. 3). -/
def BussgeldStufe.schwerer : BussgeldStufe → BussgeldStufe → BussgeldStufe
  | .stufe2, _ => .stufe2
  | _, .stufe2 => .stufe2
  | .stufe1, .stufe1 => .stufe1

/-- Kategorien von Verstößen nach Art. 83 Abs. 4, 5 und 6. -/
inductive VerstossKategorieArt83 where
  /-- Art. 83 Abs. 4 Buchst. a: Pflichten nach Art. 8, 11, 25–39, 42, 43. -/
  | pflichtenVerantwortlicherOderAuftragsverarbeiter
  /-- Art. 83 Abs. 4 Buchst. b: Pflichten der Zertifizierungsstelle (Art. 42, 43). -/
  | zertifizierungsstelle
  /-- Art. 83 Abs. 4 Buchst. c: Pflichten der Überwachungsstelle (Art. 41 Abs. 4). -/
  | ueberwachungsstelle
  /-- Art. 83 Abs. 5 Buchst. a: Grundsätze und Einwilligung (Art. 5, 6, 7, 9). -/
  | grundsaetzeUndEinwilligung
  /-- Art. 83 Abs. 5 Buchst. b: Rechte der betroffenen Person (Art. 12 bis 22). -/
  | betroffenenrechteArt12bis22
  /-- Art. 83 Abs. 5 Buchst. c: Drittlandübermittlung (Art. 44 bis 49). -/
  | drittlanduebermittlung
  /-- Art. 83 Abs. 5 Buchst. d: Mitgliedstaatliche Pflichten im Rahmen von Kapitel IX. -/
  | kapitelIXPflichten
  /-- Art. 83 Abs. 5 Buchst. e und Abs. 6: Nichtbefolgung einer Anweisung der Aufsichtsbehörde
      (Art. 58 Abs. 2) oder Nichtgewährung des Zugangs (Art. 58 Abs. 1). -/
  | behoerdenAnweisungArt58
deriving DecidableEq, Repr

/-- Zuordnung der Verstoßkategorie zur Bußgeldstufe nach Art. 83 Abs. 4 bis 6. -/
def VerstossKategorieArt83.stufe : VerstossKategorieArt83 → BussgeldStufe
  | .pflichtenVerantwortlicherOderAuftragsverarbeiter
  | .zertifizierungsstelle
  | .ueberwachungsstelle => .stufe1
  | .grundsaetzeUndEinwilligung
  | .betroffenenrechteArt12bis22
  | .drittlanduebermittlung
  | .kapitelIXPflichten
  | .behoerdenAnweisungArt58 => .stufe2

/-- Art. 83 Abs. 3: Maßgebliche Bußgeldstufe bei mehreren Verstößen im Rahmen gleicher oder
    miteinander verbundener Verarbeitungsvorgänge (schwerwiegendster Verstoß — Maximum, keine
    Summierung). -/
def gesamtStufeArt83Abs3 : List VerstossKategorieArt83 → Option BussgeldStufe
  | [] => none
  | v :: vs => some (vs.foldl (fun acc x => acc.schwerer x.stufe) v.stufe)

/-- Exakter Vergleich gegen den Bußgeldrahmen des Art. 83 Abs. 4 bis 6 ohne Division:
    * Bei Nicht-Unternehmen gilt ausschließlich der Festbetrag (10 Mio. bzw. 20 Mio. EUR).
    * Bei Unternehmen gilt der höhere Betrag aus Festbetrag und Umsatzprozentsatz
      (`busseEuro ≤ festbetragEuro ∨ 100 * busseEuro ≤ prozentsatz * jahresumsatzEuro`). -/
def imBussgeldrahmenArt83 (stufe : BussgeldStufe) (istUnternehmen : Bool)
    (busseEuro jahresumsatzEuro : Nat) : Bool :=
  if istUnternehmen then
    decide (busseEuro ≤ stufe.festbetragEuro ∨
      100 * busseEuro ≤ stufe.prozentsatz * jahresumsatzEuro)
  else
    decide (busseEuro ≤ stufe.festbetragEuro)

/-- Art. 83 Abs. 1, 2, 4, 5, 6 und 7: Ist eine Geldbuße in Höhe von `busseEuro` mit dem
    Bußgeldrahmen der DSGVO vereinbar?
    * Über der Obergrenze stets `.nein`.
    * Innerhalb der Obergrenze stets `.offen` (Einzelfallbemessung nach Abs. 1 und 2; bei Behörden
      und öffentlichen Stellen zusätzlich nationale Regelung nach Abs. 7). -/
def art83GeldbusseZulaessig (stufe : BussgeldStufe) (istUnternehmen : Bool)
    (busseEuro jahresumsatzEuro : Nat) : Ergebnis :=
  if imBussgeldrahmenArt83 stufe istUnternehmen busseEuro jahresumsatzEuro then .offen else .nein

/-- Art. 83 Abs. 3 i. V. m. Abs. 4 bis 6: Zulässigkeit einer Gesamtgeldbuße bei mehreren
    Verstößen im Rahmen gleicher oder miteinander verbundener Verarbeitungsvorgänge. -/
def art83MehrfachverstossZulaessig (verstoesse : List VerstossKategorieArt83)
    (istUnternehmen : Bool) (gesamtBusseEuro jahresumsatzEuro : Nat) : Ergebnis :=
  match gesamtStufeArt83Abs3 verstoesse with
  | none => if gesamtBusseEuro = 0 then .offen else .nein
  | some s => art83GeldbusseZulaessig s istUnternehmen gesamtBusseEuro jahresumsatzEuro

/-! ## Schwellen-, Grenz- und Struktursätze -/

/-- Art. 82 Abs. 1 bis 5: Materieller und immaterieller Schaden, Verantwortlicher vs.
    Auftragsverarbeiter, Exkulpation, Gesamtschuld und Rückgriff. -/
theorem art82_haftung_beispiele :
    let basisVerantw : HaftungsfallArt82 :=
      { akteur := .verantwortlicher,
        verstossGegenDSGVO := .ja,
        schadensart := some .immateriell }
    -- Immaterieller und materieller Schaden beim Verantwortlichen → .ja
    art82HaftungDemGrundeNach basisVerantw = .ja ∧
    art82HaftungDemGrundeNach { basisVerantw with schadensart := some .materiell } = .ja ∧
    -- Bloßer Verstoß ohne Schaden → .nein
    art82HaftungDemGrundeNach { basisVerantw with schadensart := none } = .nein ∧
    -- Exkulpation nach Abs. 3 nachgewiesen („in keinerlei Hinsicht verantwortlich“) → .nein
    art82HaftungDemGrundeNach
      { basisVerantw with exkulpationInKeinerleiHinsichtNachgewiesen := .ja } = .nein ∧
    -- Exkulpation streitig → .offen
    art82HaftungDemGrundeNach
      { basisVerantw with exkulpationInKeinerleiHinsichtNachgewiesen := .offen } = .offen ∧
    -- Auftragsverarbeiter ohne Verletzung eigener Pflichten oder Weisungswidrigkeit → .nein
    art82HaftungDemGrundeNach
      { basisVerantw with akteur := .auftragsverarbeiter false false } = .nein ∧
    -- Auftragsverarbeiter bei Weisungswidrigkeit oder Pflichtverletzung → .ja
    art82HaftungDemGrundeNach
      { basisVerantw with akteur := .auftragsverarbeiter true false } = .ja ∧
    art82HaftungDemGrundeNach
      { basisVerantw with akteur := .auftragsverarbeiter false true } = .ja ∧
    -- Gesamtschuldnerische Haftung nach Abs. 4: ab 2 Beteiligten (.ja), bei 1 Beteiligtem (.nein)
    art82GesamtschuldnerischeHaftung 1 .ja = .nein ∧
    art82GesamtschuldnerischeHaftung 2 .ja = .ja ∧
    -- Rückgriff nach Abs. 5 nur nach vollständiger Zahlung
    art82RueckgriffAnspruch false .ja = .nein ∧
    art82RueckgriffAnspruch true .ja = .ja ∧
    art82RueckgriffAnspruch true .offen = .offen := by
  decide

/-- Nach Art. 82 Abs. 3 befreit der Nachweis fehlender Verantwortlichkeit in jeder Hinsicht stets
    von der Haftung. -/
theorem art82_3_exkulpation_befreit (f : HaftungsfallArt82)
    (h : f.exkulpationInKeinerleiHinsichtNachgewiesen = .ja) :
    art82HaftungDemGrundeNach f = .nein := by
  unfold art82HaftungDemGrundeNach
  split
  · rfl
  · rw [h]
    cases f.verstossGegenDSGVO <;> cases f.schadensart <;> cases f.schadenEntstanden <;>
      cases f.kausalitaet <;> rfl

/-- Art. 83 Abs. 4 bis 6: Beidseitige Übergangspunkte (500 Mio. EUR Umsatz) in Stufe 1 (10 Mio.
    vs. 2 %) und Stufe 2 (20 Mio. vs. 4 %), Nicht-Unternehmens-Deckel sowie Zuordnung von Art. 12–22
    zu Stufe 2. -/
theorem art83_stufen_und_crossover :
    -- Betroffenenrechte (Art. 12–22) gehören zur höheren Stufe 2 (Art. 83 Abs. 5 Buchst. b)
    VerstossKategorieArt83.betroffenenrechteArt12bis22.stufe = .stufe2 ∧
    -- Stufe 1 am exakten Crossover (500 Mio. EUR Umsatz: 2 % = 10 Mio. EUR)
    art83GeldbusseZulaessig .stufe1 true 10_000_000 500_000_000 = .offen ∧
    art83GeldbusseZulaessig .stufe1 true 10_000_001 500_000_000 = .nein ∧
    -- Stufe 1 knapp über Crossover (500 000 050 EUR Umsatz: 2 % = 10 000 001 EUR)
    art83GeldbusseZulaessig .stufe1 true 10_000_001 500_000_050 = .offen ∧
    art83GeldbusseZulaessig .stufe1 true 10_000_002 500_000_050 = .nein ∧
    -- Stufe 1 bei 1 Mrd. EUR Umsatz (2 % = 20 Mio. EUR)
    art83GeldbusseZulaessig .stufe1 true 20_000_000 1_000_000_000 = .offen ∧
    art83GeldbusseZulaessig .stufe1 true 20_000_001 1_000_000_000 = .nein ∧
    -- Stufe 2 am exakten Crossover (500 Mio. EUR Umsatz: 4 % = 20 Mio. EUR)
    art83GeldbusseZulaessig .stufe2 true 20_000_000 500_000_000 = .offen ∧
    art83GeldbusseZulaessig .stufe2 true 20_000_001 500_000_000 = .nein ∧
    -- Stufe 2 knapp über Crossover (500 000 025 EUR Umsatz: 4 % = 20 000 001 EUR)
    art83GeldbusseZulaessig .stufe2 true 20_000_001 500_000_025 = .offen ∧
    art83GeldbusseZulaessig .stufe2 true 20_000_002 500_000_025 = .nein ∧
    -- Stufe 2 bei 1 Mrd. EUR Umsatz (4 % = 40 Mio. EUR)
    art83GeldbusseZulaessig .stufe2 true 40_000_000 1_000_000_000 = .offen ∧
    art83GeldbusseZulaessig .stufe2 true 40_000_001 1_000_000_000 = .nein ∧
    -- Nicht-Unternehmen bleiben auch bei 1 Mrd. EUR Bezugsgröße auf 10 Mio. / 20 Mio. EUR gedeckelt
    art83GeldbusseZulaessig .stufe1 false 10_000_000 1_000_000_000 = .offen ∧
    art83GeldbusseZulaessig .stufe1 false 10_000_001 1_000_000_000 = .nein ∧
    art83GeldbusseZulaessig .stufe2 false 20_000_000 1_000_000_000 = .offen ∧
    art83GeldbusseZulaessig .stufe2 false 20_000_001 1_000_000_000 = .nein := by
  decide

/-- Art. 83 Abs. 3: Bei mehreren Verstößen im Rahmen miteinander verbundener Verarbeitungsvorgänge
    gilt der Rahmen des schwerwiegendsten Verstoßes (keine Addition auf 30 Mio. EUR / 6 %). -/
theorem art83_3_tateinheit_keine_addition :
    let kombiniert : List VerstossKategorieArt83 :=
      [.pflichtenVerantwortlicherOderAuftragsverarbeiter, .betroffenenrechteArt12bis22]
    gesamtStufeArt83Abs3 kombiniert = some .stufe2 ∧
    -- Bei 100 Mio. EUR Umsatz gilt der 20-Mio.-Rahmen, nicht 10 + 20 = 30 Mio.
    art83MehrfachverstossZulaessig kombiniert true 20_000_000 100_000_000 = .offen ∧
    art83MehrfachverstossZulaessig kombiniert true 20_000_001 100_000_000 = .nein ∧
    -- Zwei Stufe-1-Verstöße zusammen bleiben in Stufe 1 (10 Mio. EUR)
    art83MehrfachverstossZulaessig
      [.pflichtenVerantwortlicherOderAuftragsverarbeiter, .zertifizierungsstelle]
      true 10_000_000 100_000_000 = .offen ∧
    art83MehrfachverstossZulaessig
      [.pflichtenVerantwortlicherOderAuftragsverarbeiter, .zertifizierungsstelle]
      true 10_000_001 100_000_000 = .nein := by
  decide

/-- Exakter allgemeiner Übergangssatz für Unternehmen: Bis 500 Mio. EUR Umsatz dominiert in beiden
    Bußgeldstufen der Festbetrag (10 Mio. bzw. 20 Mio. EUR); ab 500 Mio. EUR dominiert der
    Prozentsatz (2 % bzw. 4 %). -/
theorem art83_crossover_500mio (s : BussgeldStufe) (b u : Nat) :
    (u ≤ 500_000_000 → imBussgeldrahmenArt83 s true b u = decide (b ≤ s.festbetragEuro)) ∧
    (500_000_000 ≤ u → imBussgeldrahmenArt83 s true b u = decide (100 * b ≤ s.prozentsatz * u)) := by
  constructor
  · intro hu
    cases s <;> simp only [imBussgeldrahmenArt83, BussgeldStufe.festbetragEuro,
      BussgeldStufe.prozentsatz, ↓reduceIte] <;> exact decide_eq_decide.mpr (by omega)
  · intro hu
    cases s <;> simp only [imBussgeldrahmenArt83, BussgeldStufe.festbetragEuro,
      BussgeldStufe.prozentsatz, ↓reduceIte] <;> exact decide_eq_decide.mpr (by omega)

/-- Die Höhe einer Geldbuße im Einzelfall bejaht das Modell nie (Art. 83 Abs. 1, 2 und 7). -/
theorem art83_nie_ja (s : BussgeldStufe) (uFlag : Bool) (b u : Nat) :
    art83GeldbusseZulaessig s uFlag b u ≠ .ja := by
  unfold art83GeldbusseZulaessig
  split <;> decide

/-- Charakterisierung des Bußgeldrahmens als logische Äquivalenz. -/
theorem imBussgeldrahmenArt83_iff (s : BussgeldStufe) (uFlag : Bool) (b u : Nat) :
    imBussgeldrahmenArt83 s uFlag b u = true ↔
      b ≤ s.festbetragEuro ∨ (uFlag = true ∧ 100 * b ≤ s.prozentsatz * u) := by
  cases uFlag <;> simp [imBussgeldrahmenArt83]

/-- Monotonie im Umsatz: Ein höherer Jahresumsatz verkleinert den Bußgeldrahmen nicht. -/
theorem art83_monoton_umsatz (s : BussgeldStufe) (uFlag : Bool) (b u u' : Nat) (hu : u ≤ u')
    (h : art83GeldbusseZulaessig s uFlag b u = .offen) :
    art83GeldbusseZulaessig s uFlag b u' = .offen := by
  by_cases hr : imBussgeldrahmenArt83 s uFlag b u = true
  · have hr' : imBussgeldrahmenArt83 s uFlag b u' = true := by
      rw [imBussgeldrahmenArt83_iff] at hr ⊢
      rcases hr with hb | ⟨huFlag, hp⟩
      · exact Or.inl hb
      · exact Or.inr ⟨huFlag, Nat.le_trans hp (Nat.mul_le_mul_left _ hu)⟩
    simp [art83GeldbusseZulaessig, hr']
  · simp [art83GeldbusseZulaessig, hr] at h

/-- Antitonie in der Bußgeldhöhe: Eine niedrigere Geldbuße bleibt im Rahmen. -/
theorem art83_antiton_busse (s : BussgeldStufe) (uFlag : Bool) (b b' u : Nat) (hb : b' ≤ b)
    (h : art83GeldbusseZulaessig s uFlag b u = .offen) :
    art83GeldbusseZulaessig s uFlag b' u = .offen := by
  by_cases hr : imBussgeldrahmenArt83 s uFlag b u = true
  · have hr' : imBussgeldrahmenArt83 s uFlag b' u = true := by
      rw [imBussgeldrahmenArt83_iff] at hr ⊢
      rcases hr with hf | ⟨huFlag, hp⟩
      · exact Or.inl (Nat.le_trans hb hf)
      · exact Or.inr ⟨huFlag, Nat.le_trans (Nat.mul_le_mul_left _ hb) hp⟩
    simp [art83GeldbusseZulaessig, hr']
  · simp [art83GeldbusseZulaessig, hr] at h

/-- Stufe 1 ist stets strenger als (oder gleich eng wie) Stufe 2. -/
theorem art83_stufe1_im_rahmen_von_stufe2 (uFlag : Bool) (b u : Nat)
    (h : art83GeldbusseZulaessig .stufe1 uFlag b u = .offen) :
    art83GeldbusseZulaessig .stufe2 uFlag b u = .offen := by
  by_cases hr : imBussgeldrahmenArt83 .stufe1 uFlag b u = true
  · have hr' : imBussgeldrahmenArt83 .stufe2 uFlag b u = true := by
      rw [imBussgeldrahmenArt83_iff] at hr ⊢
      simp only [BussgeldStufe.festbetragEuro, BussgeldStufe.prozentsatz] at hr ⊢
      rcases hr with hf | ⟨huFlag, hp⟩
      · exact Or.inl (by omega)
      · exact Or.inr ⟨huFlag, by omega⟩
    simp [art83GeldbusseZulaessig, hr']
  · simp [art83GeldbusseZulaessig, hr] at h

end EuLawLean.DSGVO
