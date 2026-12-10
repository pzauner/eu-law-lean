import EuLawLean.RomI.GeltungUndRechtswahl

/-!
# Rom-I-Verordnung: Objektive Anknüpfung und Beförderungsverträge (Art. 4, 5, 19 VO (EG) Nr. 593/2008)

Fassung: Erstfassung im Amtsblatt ABl. L 177 vom 4. 7. 2008, S. 6 (`32008R0593`) der
Verordnung (EG) Nr. 593/2008 des Europäischen Parlaments und des Rates vom 17. Juni 2008
über das auf vertragliche Schuldverhältnisse anzuwendende Recht (Rom I).

Modelliert:
* Art. 4 Abs. 1 Buchst. a bis h: typisierte Anknüpfung mangels Rechtswahl für Kaufverträge über
  bewegliche Sachen (Verkäufer), Dienstleistungsverträge (Dienstleister), dingliche Rechte sowie
  Miete oder Pacht unbeweglicher Sachen (Belegenheitsstaat) einschließlich der 6-Monats-Ausnahme
  für vorübergehende private Ferien- oder Kurzzeitmiete bei gemeinsamem Aufenthaltsstaat von
  Vermieter und natürlicher Person als Mieter (Buchst. d), Franchiseverträge (Franchisenehmer),
  Vertriebsverträge (Vertriebshändler), Versteigerungen beweglicher Sachen (Versteigerungsort,
  sofern bestimmbar) und multilaterale Finanzinstrument-Systeme (Systemrecht; Verweis auf
  RL 2004/39/EG — MiFID I, aufgefangen durch Art. 94 RL 2014/65/EU — MiFID II).
* Art. 4 Abs. 2, 3 und 4: Subsidiäranknüpfung an den gewöhnlichen Aufenthalt des Erbringers der
  charakteristischen Leistung bei nicht erfassten oder gemischten Verträgen (Abs. 2),
  Ausweichklausel bei offensichtlich engerer Verbindung zu einem anderen Staat (Abs. 3, über
  `Option Bool` ehrlich `.offen`) sowie Auffanganknüpfung an die engste Verbindung (Abs. 4).
* Art. 5 Abs. 1 bis 3: Beförderungsverträge —
  * Güterbeförderung (Abs. 1): freie Rechtswahl nach Art. 3 zulässig; mangels Rechtswahl
    gewöhnlicher Aufenthalt des Beförderers bei Zusammentreffen mit Übernahmeort, Ablieferungsort
    oder gewöhnlichem Aufenthalt des Absenders, sonst Recht des vereinbarten Ablieferungsorts.
  * Personenbeförderung (Abs. 2): abschließender Katalog von fünf wählbaren Rechten (UAbs. 2
    Buchst. a bis e: Fahrgastaufenthalt, Befördereraufenthalt, Hauptverwaltung des Beförderers,
    Abgangsort, Bestimmungsort) — ohne Günstigkeitsvergleich zugunsten des Fahrgaststaates;
    mangels zulässiger Rechtswahl gewöhnlicher Aufenthalt der zu befördernden Person bei
    Zusammentreffen mit Abgangs- oder Bestimmungsort, sonst Befördereraufenthalt. Ausdrückliche
    Abgrenzung zu Pauschalreiseverträgen, die über die Gegenausnahme in Art. 6 Abs. 4 Buchst. b
    nicht Art. 5 Abs. 2, sondern dem Verbraucherschutz des Art. 6 unterliegen.
  * Ausweichklausel bei offensichtlich engerer Verbindung im Falle fehlender Rechtswahl (Abs. 3).
* Art. 19 Abs. 1 bis 3: Bestimmung des gewöhnlichen Aufenthalts (Hauptverwaltung juristischer
  Personen, Hauptniederlassung beruflich handelnder natürlicher Personen, Zweigniederlassung bei
  Vertragsschluss oder Erfüllungsverantwortung im Betrieb der Zweigniederlassung; Maßgeblichkeit
  des Vertragsschlusszeitpunkts).

Nicht modelliert:
* Qualifikation eines gemischten Vertrags nach seinem Schwerpunkt (ErwG 19) und Bestimmung, welche
  Leistung „charakteristisch“ ist (Art. 4 Abs. 2): die charakteristische Leistungspartei wird als
  `Option Staat` übergeben (`none` führt über Abs. 4 bei ungeklärter engster Verbindung zu
  `.offen`).
* Einzelfallwertung der „offensichtlich engeren Verbindung“ (Art. 4 Abs. 3, Art. 5 Abs. 3) sowie
  der „engsten Verbindung“ (Art. 4 Abs. 4): diese werden als `Option Bool` bzw. `Option Staat`
  übergeben und liefern bei `none` ehrlich `.offen`.
* Bestimmung des gewöhnlichen Aufenthalts nicht beruflich handelnder natürlicher Personen (von
  Art. 19 nicht legaldefiniert; wird als Eingabestaat übergeben).
* Vorrangige internationale Transportübereinkommen (z. B. Montrealer Übereinkommen, CMR, COTIF)
  nach Art. 25 Abs. 1.
-/

namespace EuLawLean.RomI

open EuLawLean

/-! ## Wörtliche Zitate (`32008R0593`) -/

def art4_1_einleitung : Zitat := zitat "32008R0593" "Art. 4 Abs. 1"
  "Soweit die Parteien keine Rechtswahl gemäß Artikel 3 getroffen haben, bestimmt sich das auf den \
  Vertrag anzuwendende Recht unbeschadet der Artikel 5 bis 8 wie folgt:"

def art4_1_a : Zitat := zitat "32008R0593" "Art. 4 Abs. 1 Buchst. a"
  "Kaufverträge über bewegliche Sachen unterliegen dem Recht des Staates, in dem der Verkäufer \
  seinen gewöhnlichen Aufenthalt hat."

def art4_1_b : Zitat := zitat "32008R0593" "Art. 4 Abs. 1 Buchst. b"
  "Dienstleistungsverträge unterliegen dem Recht des Staates, in dem der Dienstleister seinen \
  gewöhnlichen Aufenthalt hat."

def art4_1_c : Zitat := zitat "32008R0593" "Art. 4 Abs. 1 Buchst. c"
  "Verträge, die ein dingliches Recht an unbeweglichen Sachen sowie die Miete oder Pacht \
  unbeweglicher Sachen zum Gegenstand haben, unterliegen dem Recht des Staates, in dem die \
  unbewegliche Sache belegen ist."

def art4_1_d : Zitat := zitat "32008R0593" "Art. 4 Abs. 1 Buchst. d"
  "Ungeachtet des Buchstabens c unterliegt die Miete oder Pacht unbeweglicher Sachen für höchstens \
  sechs aufeinander folgende Monate zum vorübergehenden privaten Gebrauch dem Recht des Staates, \
  in dem der Vermieter oder Verpächter seinen gewöhnlichen Aufenthalt hat, sofern der Mieter oder \
  Pächter eine natürliche Person ist und seinen gewöhnlichen Aufenthalt in demselben Staat hat."

def art4_1_e : Zitat := zitat "32008R0593" "Art. 4 Abs. 1 Buchst. e"
  "Franchiseverträge unterliegen dem Recht des Staates, in dem der Franchisenehmer seinen \
  gewöhnlichen Aufenthalt hat."

def art4_1_f : Zitat := zitat "32008R0593" "Art. 4 Abs. 1 Buchst. f"
  "Vertriebsverträge unterliegen dem Recht des Staates, in dem der Vertriebshändler seinen \
  gewöhnlichen Aufenthalt hat."

def art4_1_g : Zitat := zitat "32008R0593" "Art. 4 Abs. 1 Buchst. g"
  "Verträge über den Kauf beweglicher Sachen durch Versteigerung unterliegen dem Recht des \
  Staates, in dem die Versteigerung abgehalten wird, sofern der Ort der Versteigerung bestimmt \
  werden kann."

def art4_1_h : Zitat := zitat "32008R0593" "Art. 4 Abs. 1 Buchst. h"
  "Verträge, die innerhalb eines multilateralen Systems geschlossen werden, das die Interessen \
  einer Vielzahl Dritter am Kauf und Verkauf von Finanzinstrumenten im Sinne von Artikel 4 \
  Absatz 1 Nummer 17 der Richtlinie 2004/39/EG nach nicht diskretionären Regeln und nach Maßgabe \
  eines einzigen Rechts zusammenführt oder das Zusammenführen fördert, unterliegen diesem Recht."

def art4_2 : Zitat := zitat "32008R0593" "Art. 4 Abs. 2"
  "Fällt der Vertrag nicht unter Absatz 1 oder sind die Bestandteile des Vertrags durch mehr als \
  einen der Buchstaben a bis h des Absatzes 1 abgedeckt, so unterliegt der Vertrag dem Recht des \
  Staates, in dem die Partei, welche die für den Vertrag charakteristische Leistung zu erbringen \
  hat, ihren gewöhnlichen Aufenthalt hat."

def art4_3 : Zitat := zitat "32008R0593" "Art. 4 Abs. 3"
  "Ergibt sich aus der Gesamtheit der Umstände, dass der Vertrag eine offensichtlich engere \
  Verbindung zu einem anderen als dem nach Absatz 1 oder 2 bestimmten Staat aufweist, so ist das \
  Recht dieses anderen Staates anzuwenden."

def art4_4 : Zitat := zitat "32008R0593" "Art. 4 Abs. 4"
  "Kann das anzuwendende Recht nicht nach Absatz 1 oder 2 bestimmt werden, so unterliegt der \
  Vertrag dem Recht des Staates, zu dem er die engste Verbindung aufweist."

def art5_1 : Zitat := zitat "32008R0593" "Art. 5 Abs. 1"
  "Soweit die Parteien in Bezug auf einen Vertrag über die Beförderung von Gütern keine \
  Rechtswahl nach Artikel 3 getroffen haben, ist das Recht des Staates anzuwenden, in dem der \
  Beförderer seinen gewöhnlichen Aufenthalt hat, sofern sich in diesem Staat auch der \
  Übernahmeort oder der Ablieferungsort oder der gewöhnliche Aufenthalt des Absenders befindet. \
  Sind diese Voraussetzungen nicht erfüllt, so ist das Recht des Staates des von den Parteien \
  vereinbarten Ablieferungsorts anzuwenden."

def art5_2_uabs1 : Zitat := zitat "32008R0593" "Art. 5 Abs. 2 UAbs. 1"
  "Soweit die Parteien in Bezug auf einen Vertrag über die Beförderung von Personen keine \
  Rechtswahl nach Unterabsatz 2 getroffen haben, ist das anzuwendende Recht das Recht des \
  Staates, in dem die zu befördernde Person ihren gewöhnlichen Aufenthalt hat, sofern sich in \
  diesem Staat auch der Abgangsort oder der Bestimmungsort befindet. Sind diese Voraussetzungen \
  nicht erfüllt, so ist das Recht des Staates anzuwenden, in dem der Beförderer seinen \
  gewöhnlichen Aufenthalt hat."

def art5_2_uabs2 : Zitat := zitat "32008R0593" "Art. 5 Abs. 2 UAbs. 2"
  "Als auf einen Vertrag über die Beförderung von Personen anzuwendendes Recht können die \
  Parteien im Einklang mit Artikel 3 nur das Recht des Staates wählen,"

def art5_2_a : Zitat := zitat "32008R0593" "Art. 5 Abs. 2 Buchst. a"
  "in dem die zu befördernde Person ihren gewöhnlichen Aufenthalt hat oder"

def art5_2_b : Zitat := zitat "32008R0593" "Art. 5 Abs. 2 Buchst. b"
  "in dem der Beförderer seinen gewöhnlichen Aufenthalt hat oder"

def art5_2_c : Zitat := zitat "32008R0593" "Art. 5 Abs. 2 Buchst. c"
  "in dem der Beförderer seine Hauptverwaltung hat oder"

def art5_2_d : Zitat := zitat "32008R0593" "Art. 5 Abs. 2 Buchst. d"
  "in dem sich der Abgangsort befindet oder"

def art5_2_e : Zitat := zitat "32008R0593" "Art. 5 Abs. 2 Buchst. e"
  "in dem sich der Bestimmungsort befindet."

def art5_3 : Zitat := zitat "32008R0593" "Art. 5 Abs. 3"
  "Ergibt sich aus der Gesamtheit der Umstände, dass der Vertrag im Falle fehlender Rechtswahl \
  eine offensichtlich engere Verbindung zu einem anderen als dem nach Absatz 1 oder 2 bestimmten \
  Staat aufweist, so ist das Recht dieses anderen Staates anzuwenden."

def art19_1 : Zitat := zitat "32008R0593" "Art. 19 Abs. 1"
  "Für die Zwecke dieser Verordnung ist der Ort des gewöhnlichen Aufenthalts von Gesellschaften, \
  Vereinen und juristischen Personen der Ort ihrer Hauptverwaltung. Der gewöhnliche Aufenthalt \
  einer natürlichen Person, die im Rahmen der Ausübung ihrer beruflichen Tätigkeit handelt, ist \
  der Ort ihrer Hauptniederlassung."

def art19_2 : Zitat := zitat "32008R0593" "Art. 19 Abs. 2"
  "Wird der Vertrag im Rahmen des Betriebs einer Zweigniederlassung, Agentur oder sonstigen \
  Niederlassung geschlossen oder ist für die Erfüllung gemäß dem Vertrag eine solche \
  Zweigniederlassung, Agentur oder sonstigen Niederlassung verantwortlich, so steht der Ort des \
  gewöhnlichen Aufenthalts dem Ort gleich, an dem sich die Zweigniederlassung, Agentur oder \
  sonstige Niederlassung befindet."

def art19_3 : Zitat := zitat "32008R0593" "Art. 19 Abs. 3"
  "Für die Bestimmung des gewöhnlichen Aufenthalts ist der Zeitpunkt des Vertragsschlusses \
  maßgebend."

/-! ## Gewöhnlicher Aufenthalt (Art. 19) -/

/-- Art. 19 Abs. 1 und 2: Bestimmung des gewöhnlichen Aufenthalts eines Unternehmens oder einer
    beruflich handelnden natürlichen Person zum Zeitpunkt des Vertragsschlusses (Abs. 3).
    Greift die Zweigniederlassungsanknüpfung nach Abs. 2 (Vertragsschluss im Betrieb oder
    Erfüllungsverantwortung einer Zweigniederlassung/Agentur), geht deren Ort vor. -/
def gewoehnlicherAufenthaltArt19 (hauptverwaltungOderHauptniederlassung : Staat)
    (zweigniederlassungMassgeblich : Option Staat) : Staat :=
  match zweigniederlassungMassgeblich with
  | some z => z
  | none => hauptverwaltungOderHauptniederlassung

/-! ## Objektive Anknüpfung mangels Rechtswahl (Art. 4) -/

/-- Höchstdauer der vorübergehenden privaten Miete oder Pacht in aufeinander folgenden Monaten
    für die Sonderanknüpfung nach Art. 4 Abs. 1 Buchst. d. -/
def hoechstdauerFerienmieteMonate : Nat := 6

/-- Vertragstyp für die typisierte Anknüpfung nach Art. 4 Abs. 1 Buchst. a bis h sowie
    nicht erfasste bzw. gemischte Verträge nach Art. 4 Abs. 2. -/
inductive VertragstypArt4 where
  /-- Art. 4 Abs. 1 Buchst. a: Kaufvertrag über bewegliche Sachen (Verkäuferaufenthalt). -/
  | kaufBeweglicheSachen (verkaeufer : Staat)
  /-- Art. 4 Abs. 1 Buchst. b: Dienstleistungsvertrag (Dienstleisteraufenthalt). -/
  | dienstleistung (dienstleister : Staat)
  /-- Art. 4 Abs. 1 Buchst. c und d: Dingliches Recht an einer unbeweglichen Sache oder Miete bzw.
      Pacht einer unbeweglichen Sache. Buchst. d greift als Ausnahme zu Buchst. c genau dann, wenn
      es sich um Miete oder Pacht handelt, die Dauer höchstens sechs aufeinander folgende Monate
      beträgt (`dauerMonate ≤ 6`), ein vorübergehender privater Gebrauch vorliegt, der Mieter oder
      Pächter eine natürliche Person ist und Vermieter und Mieter ihren gewöhnlichen Aufenthalt in
      demselben Staat haben. -/
  | immobilie (belegenheit : Staat) (istMieteOderPacht : Bool) (dauerMonate : Nat)
      (voruebergehendPrivat : Bool) (vermieter : Staat) (mieterNatuerlichePerson : Bool)
      (mieter : Staat)
  /-- Art. 4 Abs. 1 Buchst. e: Franchisevertrag (Franchisenehmeraufenthalt). -/
  | franchise (franchisenehmer : Staat)
  /-- Art. 4 Abs. 1 Buchst. f: Vertriebsvertrag (Vertriebshändleraufenthalt). -/
  | vertrieb (vertriebshaendler : Staat)
  /-- Art. 4 Abs. 1 Buchst. g: Kauf beweglicher Sachen durch Versteigerung (Versteigerungsort,
      sofern bestimmbar; bei `none` Rückfall auf Abs. 2). -/
  | versteigerung (versteigerungsort : Option Staat)
  /-- Art. 4 Abs. 1 Buchst. h: Vertrag innerhalb eines multilateralen Finanzinstrument-Systems
      (einheitliches Systemrecht). -/
  | multilateralesFinanzsystem (systemrecht : Staat)
  /-- Art. 4 Abs. 2: Nicht unter Abs. 1 fallender oder gemischter Vertrag (mehr als ein Buchstabe
      des Abs. 1 abgedeckt). -/
  | nichtTypisiertOderGemischt
deriving DecidableEq, Repr

/-- Eingaben für die objektive Anknüpfung mangels Rechtswahl nach Art. 4 Abs. 1 bis 4. -/
structure Art4Anfrage where
  /-- Vertragstyp nach Art. 4 Abs. 1 oder Abs. 2. -/
  vertragstyp : VertragstypArt4
  /-- Art. 4 Abs. 2: Gewöhnlicher Aufenthalt der Partei, die die charakteristische Leistung zu
      erbringen hat (nur relevant, falls Abs. 1 kein Recht bestimmt). -/
  charakteristischeLeistung : Option Staat
  /-- Art. 4 Abs. 3 (Ausweichklausel): Ergibt sich aus der Gesamtheit der Umstände eine
      offensichtlich engere Verbindung zu einem anderen Staat? `none` führt ehrlich zu `.offen`. -/
  offensichtlichEngereVerbindung : Option Bool
  /-- Bei `offensichtlichEngereVerbindung = some true`: der andere Staat mit offensichtlich
      engerer Verbindung. -/
  andererStaatEnger : Option Staat
  /-- Art. 4 Abs. 4 (Auffanganknüpfung): Staat der engsten Verbindung, wenn weder Abs. 1 noch
      Abs. 2 ein anwendbares Recht bestimmen können. `none` führt ehrlich zu `.offen`. -/
  engsteVerbindung : Option Staat
deriving DecidableEq, Repr

/-- Art. 4 Abs. 1 und 2: Basisanknüpfung ohne Ausweichklausel (Abs. 3) und Auffanganknüpfung
    (Abs. 4). -/
def basisAnknuepfungArt4 (t : VertragstypArt4) (charakteristischeLeistung : Option Staat) :
    Option Staat :=
  match t with
  | .kaufBeweglicheSachen verkaeufer => some verkaeufer
  | .dienstleistung dienstleister => some dienstleister
  | .immobilie belegenheit istMieteOderPacht dauerMonate voruebergehendPrivat
      vermieter mieterNatuerlichePerson mieter =>
    if istMieteOderPacht &&
       decide (dauerMonate ≤ hoechstdauerFerienmieteMonate) &&
       voruebergehendPrivat &&
       mieterNatuerlichePerson &&
       (vermieter == mieter) then
      some vermieter
    else
      some belegenheit
  | .franchise franchisenehmer => some franchisenehmer
  | .vertrieb vertriebshaendler => some vertriebshaendler
  | .versteigerung (some ort) => some ort
  | .versteigerung none => charakteristischeLeistung
  | .multilateralesFinanzsystem systemrecht => some systemrecht
  | .nichtTypisiertOderGemischt => charakteristischeLeistung

/-- Wendet die Ausweichklausel (Art. 4 Abs. 3 bzw. Art. 5 Abs. 3: „offensichtlich engere
    Verbindung zu einem anderen Staat“) auf ein zuvor bestimmtes Basisrecht an. -/
def wendeAusweichklauselAn (basis : Staat) (offensichtlichEnger : Option Bool)
    (andererStaat : Option Staat) : Rechtsbestimmung :=
  match offensichtlichEnger with
  | some false => .bestimmt basis
  | none => .offen
  | some true =>
    match andererStaat with
    | some s => if s != basis then .bestimmt s else .offen
    | none => .offen

/-- Art. 4 Abs. 1 bis 4: Vollständige objektive Anknüpfung mangels Rechtswahl.
    * Bestimmt Abs. 1 oder Abs. 2 ein Basisrecht, entscheidet Art. 4 Abs. 3 über eine etwaige
      Ausweichung (bei `offensichtlichEngereVerbindung = none` ehrlich `.offen`).
    * Kann weder nach Abs. 1 noch nach Abs. 2 ein Recht bestimmt werden (z. B. Tauschvertrag oder
      Versteigerung mit unbestimmbarem Ort ohne charakteristische Leistung), greift Art. 4 Abs. 4
      (engste Verbindung; bei `none` ehrlich `.offen`). -/
def objektiveAnknuepfungArt4 (a : Art4Anfrage) : Rechtsbestimmung :=
  match basisAnknuepfungArt4 a.vertragstyp a.charakteristischeLeistung with
  | some basis =>
    wendeAusweichklauselAn basis a.offensichtlichEngereVerbindung a.andererStaatEnger
  | none =>
    match a.engsteVerbindung with
    | some s => .bestimmt s
    | none => .offen

/-! ## Beförderungsverträge (Art. 5) -/

/-- Eingaben für die objektive Anknüpfung eines Güterbeförderungsvertrags mangels Rechtswahl
    (Art. 5 Abs. 1 und Abs. 3). -/
structure GueterbefoerderungAnfrage where
  /-- Gewöhnlicher Aufenthalt des Beförderers. -/
  befoerderer : Staat
  /-- Übernahmeort der Güter. -/
  uebernahmeort : Staat
  /-- Vereinbarter Ablieferungsort der Güter. -/
  ablieferungsort : Staat
  /-- Gewöhnlicher Aufenthalt des Absenders. -/
  absender : Staat
  /-- Art. 5 Abs. 3: Offensichtlich engere Verbindung zu einem anderen Staat? `none` → `.offen`. -/
  offensichtlichEngereVerbindung : Option Bool
  /-- Anderer Staat mit offensichtlich engerer Verbindung (bei `some true`). -/
  andererStaatEnger : Option Staat
deriving DecidableEq, Repr

/-- Art. 5 Abs. 1: Basisrecht eines Güterbeförderungsvertrags mangels Rechtswahl.
    Anzuwenden ist das Recht des Befördereraufenthalts, sofern dort auch der Übernahmeort, der
    Ablieferungsort oder der gewöhnliche Aufenthalt des Absenders liegt; sonst das Recht des
    vereinbarten Ablieferungsorts. -/
def gueterbefoerderungBasisArt5Abs1 (a : GueterbefoerderungAnfrage) : Staat :=
  if a.befoerderer == a.uebernahmeort ||
     a.befoerderer == a.ablieferungsort ||
     a.befoerderer == a.absender then
    a.befoerderer
  else
    a.ablieferungsort

/-- Art. 5 Abs. 1 und Abs. 3: Anzuwendendes Recht auf einen Güterbeförderungsvertrag mangels
    Rechtswahl (mit Ausweichklausel nach Abs. 3). -/
def gueterbefoerderungRechtArt5 (a : GueterbefoerderungAnfrage) : Rechtsbestimmung :=
  wendeAusweichklauselAn (gueterbefoerderungBasisArt5Abs1 a)
    a.offensichtlichEngereVerbindung a.andererStaatEnger

/-- Eingaben für einen Personenbeförderungsvertrag nach Art. 5 Abs. 2 und Abs. 3 (mit Abgrenzung
    zu Pauschalreiseverträgen nach Art. 6 Abs. 4 Buchst. b). -/
structure PersonenbefoerderungAnfrage where
  /-- Gewöhnlicher Aufenthalt der zu befördernden Person (Art. 5 Abs. 2 UAbs. 1 und Buchst. a). -/
  fahrgast : Staat
  /-- Gewöhnlicher Aufenthalt des Beförderers (UAbs. 1 Satz 2 und Buchst. b). -/
  befoerdererAufenthalt : Staat
  /-- Ort der Hauptverwaltung des Beförderers (Buchst. c). -/
  befoerdererHauptverwaltung : Staat
  /-- Abgangsort der Beförderung (UAbs. 1 Satz 1 und Buchst. d). -/
  abgangsort : Staat
  /-- Bestimmungsort der Beförderung (UAbs. 1 Satz 1 und Buchst. e). -/
  bestimmungsort : Staat
  /-- Handelt es sich um einen Pauschalreisevertrag (Art. 6 Abs. 4 Buchst. b Gegenausnahme)?
      Bei `true` greift für Verbraucherverträge Art. 6 statt der isolierten Beförderungsregel des
      Art. 5 Abs. 2. -/
  istPauschalreise : Bool
  /-- Getroffene Rechtswahl (falls vorhanden). -/
  gewaehltesRecht : Option Staat
  /-- Art. 5 Abs. 3: Offensichtlich engere Verbindung im Falle fehlender Rechtswahl. -/
  offensichtlichEngereVerbindung : Option Bool
  /-- Anderer Staat mit offensichtlich engerer Verbindung (bei `some true`). -/
  andererStaatEnger : Option Staat
deriving DecidableEq, Repr

/-- Art. 5 Abs. 2 UAbs. 2 Buchst. a bis e: Gehört `gewaehlt` zum abschließenden Katalog der fünf
    wählbaren Rechte für Personenbeförderungsverträge? -/
def personenbefoerderungRechtswahlImKatalogArt5Abs2 (a : PersonenbefoerderungAnfrage)
    (gewaehlt : Staat) : Bool :=
  gewaehlt == a.fahrgast ||
  gewaehlt == a.befoerdererAufenthalt ||
  gewaehlt == a.befoerdererHauptverwaltung ||
  gewaehlt == a.abgangsort ||
  gewaehlt == a.bestimmungsort

/-- Art. 5 Abs. 2 UAbs. 2: Ist die Rechtswahl zugunsten von `gewaehlt` bei einem isolierten
    Personenbeförderungsvertrag (keine Pauschalreise) nach dem beschränkten Katalog des Art. 5
    Abs. 2 Buchst. a bis e zulässig?
    Bei Pauschalreisen (`istPauschalreise = true`) greift nicht der Katalog des Art. 5 Abs. 2,
    sondern (bei Verbraucherverträgen) Art. 6 Abs. 1 und 2 über Art. 6 Abs. 4 Buchst. b. -/
def personenbefoerderungRechtswahlZulaessigArt5Abs2 (a : PersonenbefoerderungAnfrage)
    (gewaehlt : Staat) : Ergebnis :=
  if a.istPauschalreise then .offen
  else if personenbefoerderungRechtswahlImKatalogArt5Abs2 a gewaehlt then .ja
  else .nein

/-- Art. 5 Abs. 2 UAbs. 1: Objektives Basisrecht eines Personenbeförderungsvertrags mangels
    zulässiger Rechtswahl.
    Anzuwenden ist das Recht des Fahrgastaufenthalts, sofern dort auch Abgangs- oder Bestimmungsort
    liegt; sonst das Recht des gewöhnlichen Aufenthalts des Beförderers. -/
def personenbefoerderungBasisArt5Abs2 (a : PersonenbefoerderungAnfrage) : Staat :=
  if a.fahrgast == a.abgangsort || a.fahrgast == a.bestimmungsort then
    a.fahrgast
  else
    a.befoerdererAufenthalt

/-- Art. 5 Abs. 2 und Abs. 3: Bestimmung des anzuwendenden Rechts für einen isolierten
    Personenbeförderungsvertrag.
    * Bei Pauschalreisen (`istPauschalreise = true`): `.nichtAnwendbar` (Verweis auf Art. 6 über
      Art. 6 Abs. 4 Buchst. b).
    * Bei zulässiger Rechtswahl nach Art. 5 Abs. 2 UAbs. 2 Buchst. a bis e: `.bestimmt g` (ohne
      Günstigkeitsvergleich zugunsten des Fahrgaststaats und ohne Ausweichklausel nach Abs. 3, da
      Abs. 3 ausdrücklich nur „im Falle fehlender Rechtswahl“ gilt).
    * Ohne (oder bei unzulässiger) Rechtswahl: objektive Anknüpfung nach UAbs. 1 mit
      Ausweichklausel nach Abs. 3. -/
def personenbefoerderungRechtArt5 (a : PersonenbefoerderungAnfrage) : Rechtsbestimmung :=
  if a.istPauschalreise then
    .nichtAnwendbar
  else
    match a.gewaehltesRecht with
    | some g =>
      if personenbefoerderungRechtswahlImKatalogArt5Abs2 a g then
        .bestimmt g
      else
        wendeAusweichklauselAn (personenbefoerderungBasisArt5Abs2 a)
          a.offensichtlichEngereVerbindung a.andererStaatEnger
    | none =>
      wendeAusweichklauselAn (personenbefoerderungBasisArt5Abs2 a)
        a.offensichtlichEngereVerbindung a.andererStaatEnger

/-! ## Beweise, Grenzfälle und Struktursätze -/

/-- Art. 4 Abs. 1 Buchst. a bis h: Alle typisierten Vertragstypen sowie die scharfe
    6-Monats-Grenze der Ferienmiete-Ausnahme in Buchst. d (`6` Monate vs. `7` Monate) samt
    Gegenproben (juristische Person als Mieter, gewerblicher Gebrauch, abweichender Aufenthalt,
    dingliches Recht). -/
theorem art4_1_vertragstypen_und_ferienmiete_grenze :
    let de := Staat.mitgliedstaat .DE
    let es := Staat.mitgliedstaat .ES
    let fr := Staat.mitgliedstaat .FR
    let ch := Staat.drittstaat "CH"
    -- a) Kauf → Verkäufer; b) Dienstleistung → Dienstleister
    basisAnknuepfungArt4 (.kaufBeweglicheSachen ch) none = some ch ∧
    basisAnknuepfungArt4 (.dienstleistung fr) none = some fr ∧
    -- c) Dingliches Recht an Grundstück in ES → ES (auch wenn Parteien in DE sitzen)
    basisAnknuepfungArt4 (.immobilie es false 3 true de true de) none = some es ∧
    -- d) Beidseitige 6-Monats-Grenze: Ferienhaus in ES, Vermieter & Mieter (nat. Person) in DE
    basisAnknuepfungArt4 (.immobilie es true 6 true de true de) none = some de ∧
    basisAnknuepfungArt4 (.immobilie es true 7 true de true de) none = some es ∧
    -- d) Gegenproben: gewerblich, juristische Person als Mieter, verschiedener Aufenthalt → c (ES)
    basisAnknuepfungArt4 (.immobilie es true 3 false de true de) none = some es ∧
    basisAnknuepfungArt4 (.immobilie es true 3 true de false de) none = some es ∧
    basisAnknuepfungArt4 (.immobilie es true 3 true de true fr) none = some es ∧
    -- e) Franchise → Franchisenehmer; f) Vertrieb → Vertriebshändler
    basisAnknuepfungArt4 (.franchise fr) none = some fr ∧
    basisAnknuepfungArt4 (.vertrieb de) none = some de ∧
    -- g) Versteigerung: Ort bestimmbar → Ort; Ort unbestimmbar → Rückfall auf Abs. 2
    basisAnknuepfungArt4 (.versteigerung (some ch)) (some de) = some ch ∧
    basisAnknuepfungArt4 (.versteigerung none) (some de) = some de ∧
    -- h) Multilaterales Finanzsystem → Systemrecht
    basisAnknuepfungArt4 (.multilateralesFinanzsystem de) none = some de := by
  decide

/-- Art. 4 Abs. 2, 3 und 4: Subsidiäranknüpfung an die charakteristische Leistung, Ausweichklausel
    (ehrliches `.offen` bei `none`, Abweichung bei `some true`) sowie Auffanganknüpfung nach
    Abs. 4 bei fehlender charakteristischer Leistung (z. B. Tauschvertrag). -/
theorem art4_2_3_4_ausweichklausel_und_auffang :
    let de := Staat.mitgliedstaat .DE
    let fr := Staat.mitgliedstaat .FR
    let ch := Staat.drittstaat "CH"
    -- Abs. 1 + Abs. 3: Ausweichklausel verneint → Verkäuferrecht; ungeklärt → offen; bejaht → anderer Staat
    objektiveAnknuepfungArt4 ⟨.kaufBeweglicheSachen de, none, some false, none, none⟩ = .bestimmt de ∧
    objektiveAnknuepfungArt4 ⟨.kaufBeweglicheSachen de, none, none, none, none⟩ = .offen ∧
    objektiveAnknuepfungArt4 ⟨.kaufBeweglicheSachen de, none, some true, some fr, none⟩ = .bestimmt fr ∧
    -- Abs. 2: Gemischter Vertrag → charakteristische Leistung
    objektiveAnknuepfungArt4 ⟨.nichtTypisiertOderGemischt, some ch, some false, none, none⟩ =
      .bestimmt ch ∧
    -- Abs. 4: Weder Abs. 1 noch Abs. 2 greift → engste Verbindung (oder ehrlich offen)
    objektiveAnknuepfungArt4 ⟨.nichtTypisiertOderGemischt, none, some false, none, some fr⟩ =
      .bestimmt fr ∧
    objektiveAnknuepfungArt4 ⟨.nichtTypisiertOderGemischt, none, some false, none, none⟩ = .offen := by
  decide

/-- Struktursatz zu Art. 4 Abs. 3: Bestimmt Art. 4 Abs. 1 oder 2 ein Basisrecht, bleibt die
    Anknüpfung bei ungeklärter Ausweichklausel (`offensichtlichEngereVerbindung = none`) stets
    ehrlich `.offen`. -/
theorem art4_3_ungeklaerte_ausweichklausel_offen (a : Art4Anfrage) (basis : Staat)
    (hBasis : basisAnknuepfungArt4 a.vertragstyp a.charakteristischeLeistung = some basis)
    (hOffen : a.offensichtlichEngereVerbindung = none) :
    objektiveAnknuepfungArt4 a = .offen := by
  simp [objektiveAnknuepfungArt4, hBasis, hOffen, wendeAusweichklauselAn]

/-- Art. 5 Abs. 1 und Abs. 3: Güterbeförderung mangels Rechtswahl — Befördererrecht bei
    Zusammentreffen mit Übernahmeort, Ablieferungsort oder Absenderaufenthalt, sonst
    Ablieferungsort; Ausweichklausel liefert bei `none` ehrlich `.offen`. -/
theorem art5_1_gueterbefoerderung_beispiele :
    let de := Staat.mitgliedstaat .DE
    let fr := Staat.mitgliedstaat .FR
    let nl := Staat.mitgliedstaat .NL
    let pl := Staat.mitgliedstaat .PL
    -- Zusammentreffen Beförderer = Übernahmeort → Beförderer (PL)
    gueterbefoerderungRechtArt5 ⟨pl, pl, fr, de, some false, none⟩ = .bestimmt pl ∧
    -- Zusammentreffen Beförderer = Ablieferungsort → Beförderer (FR)
    gueterbefoerderungRechtArt5 ⟨fr, pl, fr, de, some false, none⟩ = .bestimmt fr ∧
    -- Zusammentreffen Beförderer = Absender → Beförderer (DE)
    gueterbefoerderungRechtArt5 ⟨de, pl, fr, de, some false, none⟩ = .bestimmt de ∧
    -- Kein Zusammentreffen (Beförderer PL, Übernahme NL, Ablieferung FR, Absender DE) → Ablieferungsort FR
    gueterbefoerderungRechtArt5 ⟨pl, nl, fr, de, some false, none⟩ = .bestimmt fr ∧
    -- Ausweichklausel Art. 5 Abs. 3 ungeklärt → ehrlich offen
    gueterbefoerderungRechtArt5 ⟨pl, nl, fr, de, none, none⟩ = .offen ∧
    -- Ausweichklausel bejaht → anderer Staat (DE)
    gueterbefoerderungRechtArt5 ⟨pl, nl, fr, de, some true, some de⟩ = .bestimmt de := by
  decide

/-- Art. 5 Abs. 2 und Abs. 3: Personenbeförderung — beschränkter Rechtswahlkatalog (Buchst. a–e),
    Unwirksamkeit der Wahl eines unbeteiligten Drittstaats, objektive Anknüpfung (Fahrgaststaat bei
    Abgang/Bestimmung dort, sonst Befördererstaat) sowie Abgrenzung zu Pauschalreisen nach Art. 6
    Abs. 4 Buchst. b. -/
theorem art5_2_personenbefoerderung_beispiele :
    let de := Staat.mitgliedstaat .DE
    let ie := Staat.mitgliedstaat .IE
    let es := Staat.mitgliedstaat .ES
    let fr := Staat.mitgliedstaat .FR
    let ch := Staat.drittstaat "CH"
    let us := Staat.drittstaat "US"
    let basis : PersonenbefoerderungAnfrage := {
      fahrgast := de
      befoerdererAufenthalt := ie
      befoerdererHauptverwaltung := ch
      abgangsort := fr
      bestimmungsort := es
      istPauschalreise := false
      gewaehltesRecht := none
      offensichtlichEngereVerbindung := some false
      andererStaatEnger := none
    }
    -- Alle fünf Katalogstaaten (Buchst. a–e) sind wählbar
    personenbefoerderungRechtswahlZulaessigArt5Abs2 basis de = .ja ∧
    personenbefoerderungRechtswahlZulaessigArt5Abs2 basis ie = .ja ∧
    personenbefoerderungRechtswahlZulaessigArt5Abs2 basis ch = .ja ∧
    personenbefoerderungRechtswahlZulaessigArt5Abs2 basis fr = .ja ∧
    personenbefoerderungRechtswahlZulaessigArt5Abs2 basis es = .ja ∧
    -- Sechster unbeteiligter Staat (US) ist unzulässig
    personenbefoerderungRechtswahlZulaessigArt5Abs2 basis us = .nein ∧
    -- Zulässige Wahl des Befördererrechts (IE oder Hauptverwaltung CH) setzt sich direkt durch
    personenbefoerderungRechtArt5 { basis with gewaehltesRecht := some ie } = .bestimmt ie ∧
    personenbefoerderungRechtArt5 { basis with gewaehltesRecht := some ch } = .bestimmt ch ∧
    -- Unzulässige Rechtswahl (US) fällt auf objektive Anknüpfung zurück (hier Beförderer IE,
    -- da Fahrgast DE weder Abgangsort FR noch Bestimmungsort ES ist)
    personenbefoerderungRechtArt5 { basis with gewaehltesRecht := some us } = .bestimmt ie ∧
    -- Mangels Rechtswahl: Fahrgast in DE, Abgang in DE → Fahrgastrecht (DE)
    personenbefoerderungRechtArt5 { basis with abgangsort := de } = .bestimmt de ∧
    -- Mangels Rechtswahl: Fahrgast in DE, Bestimmung in DE → Fahrgastrecht (DE)
    personenbefoerderungRechtArt5 { basis with bestimmungsort := de } = .bestimmt de ∧
    -- Mangels Rechtswahl + ungeklärte Ausweichklausel → ehrlich offen
    personenbefoerderungRechtArt5 { basis with offensichtlichEngereVerbindung := none } = .offen ∧
    -- Pauschalreise fällt nicht isoliert unter Art. 5 Abs. 2 (sondern über Art. 6 Abs. 4 Buchst. b unter Art. 6)
    personenbefoerderungRechtArt5 { basis with istPauschalreise := true } = .nichtAnwendbar := by
  decide

/-- Art. 5 Abs. 2 UAbs. 2 Buchst. b und c: Bei einer isolierten Personenbeförderung (keine
    Pauschalreise) ist die Wahl des Rechts am gewöhnlichen Aufenthalt oder an der Hauptverwaltung
    des Beförderers stets zulässig — auch gegenüber einem Verbraucher mit anderem Wohnsitzstaat,
    und ohne dass Art. 5 Abs. 2 einen Günstigkeitsvergleich vorsieht. -/
theorem art5_2_befoerdererrecht_stets_waehlbar (a : PersonenbefoerderungAnfrage)
    (hKeinePauschalreise : a.istPauschalreise = false) :
    personenbefoerderungRechtArt5
      { a with gewaehltesRecht := some a.befoerdererAufenthalt } =
      .bestimmt a.befoerdererAufenthalt ∧
    personenbefoerderungRechtArt5
      { a with gewaehltesRecht := some a.befoerdererHauptverwaltung } =
      .bestimmt a.befoerdererHauptverwaltung := by
  simp [personenbefoerderungRechtArt5, personenbefoerderungRechtswahlImKatalogArt5Abs2,
    hKeinePauschalreise]

/-- Art. 19 Abs. 1 bis 2: Vorrang der Zweigniederlassung gegenüber der Hauptverwaltung. -/
theorem art19_zweigniederlassung_beispiele :
    gewoehnlicherAufenthaltArt19 (.mitgliedstaat .DE) none = .mitgliedstaat .DE ∧
    gewoehnlicherAufenthaltArt19 (.mitgliedstaat .DE) (some (.mitgliedstaat .FR)) =
      .mitgliedstaat .FR := by
  decide

end EuLawLean.RomI
