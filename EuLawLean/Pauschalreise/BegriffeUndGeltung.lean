import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Pauschalreisen: Geltungsbereich, Begriffe und Abgrenzung zu verbundenen Reiseleistungen (RL (EU) 2015/2302)

Fassung: Amtsblatt der EU L 326 vom 11. 12. 2015, S. 1 (`32015L2302`), derzeit geltende Fassung
(die erst ab 2029 anzuwendende Änderungsfassung ist nicht Gegenstand dieses Modells).

Richtliniencharakter und Vollharmonisierung (Art. 4, Art. 28 und Art. 31):
Die RL (EU) 2015/2302 ist eine an die Mitgliedstaaten gerichtete vollharmonisierende Richtlinie
(Art. 4, Art. 31). Die Mitgliedstaaten hatten die Umsetzungsvorschriften bis zum 1. Januar 2018 zu
erlassen und ab dem 1. Juli 2018 anzuwenden (Art. 28 Abs. 1 und 2). Zwischen Privaten entfaltet die
Richtlinie ohne nationale Umsetzung keine unmittelbare horizontale Wirkung; private Streitigkeiten
richten sich nach dem jeweiligen nationalen Umsetzungsrecht (z. B. §§ 651a ff. BGB in Deutschland,
Pauschalreisegesetz – PRG in Österreich). Die Funktionen bilden den unionsrechtlich vorgegebenen
Inhalt des umgesetzten nationalen Rechts ab und nehmen den Umsetzungsstand über `umgesetzt` auf.
Nach Art. 4 dürfen Mitgliedstaaten innerhalb des Anwendungsbereichs weder strengere noch weniger
strenge abweichende Vorschriften beibehalten oder einführen, sofern die Richtlinie nichts anderes
bestimmt (z. B. Art. 12 Abs. 5, Art. 13 Abs. 1 UAbs. 2, Art. 14 Abs. 4 Satz 2); außerhalb des
Anwendungsbereichs bleiben nationale Erstreckungen im Einklang mit dem Unionsrecht unberührt
(ErwG 21).

Modelliert:
* Art. 2 Abs. 1 und 2 (Buchst. a, b, c): Anwendungsbereich für angebotene/verkaufte Pauschalreisen
  und vermittelte verbundene Reiseleistungen sowie die drei gesetzlichen Ausnahmen (Kurzreisen
  unter 24 Stunden ohne Übernachtung, gelegentliche nicht gewinnorientierte Angebote für eine
  begrenzte Gruppe, Geschäftsreisen auf Grundlage einer allgemeinen Rahmenvereinbarung).
* Art. 3 Nr. 1, Nr. 2 (Buchst. a, Buchst. b Ziff. i–v, UAbs. 2), Nr. 5 (Buchst. a, b, UAbs. 2) und
  Nr. 8: Vier Arten von Reiseleistungen, Abgrenzung von Pauschalreise (einschließlich
  Click-through-Online-Buchung mit Übermittlung von Name, Zahlungsdaten und E-Mail binnen
  24 Stunden), verbundenen Reiseleistungen (einziger Kontakt mit getrennter Auswahl/Zahlung oder
  gezielte Vermittlung binnen 24 Stunden ohne vollständige Datenübermittlung) und Einzelleistungen
  sowie die Veranstaltereigenschaft (einschließlich Datenübermittler nach Art. 3 Nr. 2 Buchst. b
  Ziff. v).
* Trennung von Wortlaut und Erwägungsgrund 18 bei Kombination mit anderen touristischen Leistungen
  (Art. 3 Nr. 2 UAbs. 2, Nr. 5 UAbs. 2): `ErheblichkeitsLesart` unterscheidet den offenen
  Normwortlaut („erheblicher Anteil am Gesamtwert“) von der 25-%-Richtgröße aus ErwG 18.
* Art. 4, Art. 28 Abs. 1 und 2, Art. 31: Vollharmonisierung, Umsetzungs- und Anwendungsstichtag
  (1. Juli 2018) sowie Adressatenstellung der Mitgliedstaaten.

Nicht modelliert:
* Vorvertragliche Informationspflichten und Standardformblätter nach Art. 5–8 und Anhang I/II sowie
  die Abgrenzung, ob eine Leistung im Einzelfall „wesensmäßig Bestandteil“ einer anderen
  Reiseleistung ist (Art. 3 Nr. 1 Buchst. b, d; ErwG 17).
* Allgemeine nationale Vertragsrechtsfragen nach Art. 2 Abs. 3 (Wirksamkeit, Zustandekommen,
  Wirkungen eines Vertrags) sowie nationale Erstreckungen auf vom Anwendungsbereich ausgenommene
  Bereiche (ErwG 21).
* Besondere Fragen des internationalen Privatrechts (Rom I, Brüssel Ia; ErwG 49–50) und die
  Aufhebung der Richtlinie 90/314/EWG nach Art. 29.
-/

namespace EuLawLean.Pauschalreise

open EuLawLean

/-- Datum als Ganzzahl im Format `YYYYMMDD` (z. B. `20180701` für den 1. Juli 2018). -/
abbrev DatumZahl := Nat

/-- Anwendungsstichtag der nationalen Umsetzungsvorschriften nach Art. 28 Abs. 2 (1. Juli 2018). -/
def anwendungsStichtag : DatumZahl := 20180701

/-- Richtlinie (EU) 2015/2302 über Pauschalreisen und verbundene Reiseleistungen. -/
def pauschalreiseRL : Rechtsakt where
  celex := "32015L2302"
  kurz := "Pauschalreise-RL"
  titel := "Richtlinie (EU) 2015/2302 über Pauschalreisen und verbundene Reiseleistungen"
  fassung := "Amtsblatt L 326 vom 11. 12. 2015"

def art2_1 : Zitat := zitat "32015L2302" "Art. 2 Abs. 1"
  "Diese Richtlinie gilt für Pauschalreisen, die Reisenden von Unternehmern zum Verkauf angeboten \
  oder verkauft werden, und für verbundene Reiseleistungen, die Reisenden von Unternehmern \
  vermittelt wurden."

def art2_2_a : Zitat := zitat "32015L2302" "Art. 2 Abs. 2"
  "Pauschalreisen und verbundene Reiseleistungen, die weniger als 24 Stunden dauern, es sei denn, \
  es ist eine Übernachtung inbegriffen;"

def art2_2_b : Zitat := zitat "32015L2302" "Art. 2 Abs. 2"
  "Pauschalreisen und verbundene Reiseleistungen, die gelegentlich und ohne Gewinnabsicht und nur \
  einer begrenzten Gruppe von Reisenden angeboten oder vermittelt werden;"

def art2_2_c : Zitat := zitat "32015L2302" "Art. 2 Abs. 2"
  "Pauschalreisen und verbundene Reiseleistungen, die auf der Grundlage einer allgemeinen \
  Vereinbarung für die Organisation von Geschäftsreisen zwischen einem Unternehmer und einer \
  anderen natürlichen oder juristischen Person, die zu Zwecken handelt, die ihrer gewerblichen, \
  geschäftlichen, handwerklichen oder beruflichen Tätigkeit zugerechnet werden können, erworben \
  werden."

def art3_1_a : Zitat := zitat "32015L2302" "Art. 3 Nr. 1"
  "die Beförderung von Personen;"

def art3_1_b : Zitat := zitat "32015L2302" "Art. 3 Nr. 1"
  "die Unterbringung, bei der es sich nicht um einen wesensmäßigen Bestandteil der Beförderung von \
  Personen handelt und zu anderen Zwecken als Wohnzwecken;"

def art3_1_c : Zitat := zitat "32015L2302" "Art. 3 Nr. 1"
  "die Autovermietung oder die Vermietung anderer Kraftfahrzeuge im Sinne des Artikels 3 Nummer 11 \
  der Richtlinie 2007/46/EG des Europäischen Parlaments und des Rates (16) oder von Krafträdern \
  der Führerscheinklasse A gemäß Artikel 4 Absatz 3 Buchstabe c der Richtlinie 2006/126/EG des \
  Europäischen Parlaments und des Rates (17);"

def art3_1_d : Zitat := zitat "32015L2302" "Art. 3 Nr. 1"
  "jede andere touristische Leistung, die nicht wesensmäßig Bestandteil einer Reiseleistung im \
  Sinne der Buchstaben a, b oder c ist;"

def art3_2_kopf : Zitat := zitat "32015L2302" "Art. 3 Nr. 2"
  "„Pauschalreise“ eine Kombination aus mindestens zwei verschiedenen Arten von Reiseleistungen \
  für den Zweck derselben Reise, wenn"

def art3_2_a : Zitat := zitat "32015L2302" "Art. 3 Nr. 2"
  "diese Leistungen von einem Unternehmer auf Wunsch oder entsprechend einer Auswahl des Reisenden \
  vor Abschluss eines einzigen Vertrags über sämtliche Leistungen zusammengestellt werden oder"

def art3_2_b_i : Zitat := zitat "32015L2302" "Art. 3 Nr. 2"
  "in einer einzigen Vertriebsstelle erworben werden und diese Leistungen vor der Zustimmung des \
  Reisenden zur Zahlung ausgewählt wurden,"

def art3_2_b_ii : Zitat := zitat "32015L2302" "Art. 3 Nr. 2"
  "zu einem Pauschal- oder Gesamtpreis angeboten, verkauft oder in Rechnung gestellt werden,"

def art3_2_b_iii : Zitat := zitat "32015L2302" "Art. 3 Nr. 2"
  "unter der Bezeichnung „Pauschalreise“ oder einer ähnlichen Bezeichnung beworben oder verkauft \
  werden,"

def art3_2_b_iv : Zitat := zitat "32015L2302" "Art. 3 Nr. 2"
  "nach Abschluss eines Vertrags, in dem der Unternehmer den Reisenden dazu berechtigt, eine \
  Auswahl unter verschiedenen Arten von Reiseleistungen zu treffen, zusammengestellt werden oder"

def art3_2_b_v : Zitat := zitat "32015L2302" "Art. 3 Nr. 2"
  "von einzelnen Unternehmern über verbundene Online-Buchungsverfahren erworben werden, bei denen \
  der Name des Reisenden, Zahlungsdaten und die E-Mail-Adresse von dem Unternehmer, mit dem der \
  erste Vertrag geschlossen wurde, an einen oder mehrere andere Unternehmer übermittelt werden und \
  ein Vertrag mit Letztgenanntem/n spätestens 24 Stunden nach Bestätigung der Buchung der ersten \
  Reiseleistung abgeschlossen wird."

def art3_2_uabs2 : Zitat := zitat "32015L2302" "Art. 3 Nr. 2"
  "Eine Kombination von Reiseleistungen, bei denen nicht mehr als eine Art der Reiseleistung im \
  Sinne der Nummer 1 Buchstaben a, b oder c mit einer oder mehr als einer touristischen Leistung \
  im Sinne der Nummer 1 Buchstabe d kombiniert wird, ist keine Pauschalreise, wenn die \
  letztgenannten Leistungen"

def art3_2_uabs2_a : Zitat := zitat "32015L2302" "Art. 3 Nr. 2"
  "keinen erheblichen Anteil am Gesamtwert der Kombination ausmachen und nicht als wesentliches \
  Merkmal der Kombination beworben werden und auch nicht sonst ein wesentliches Merkmal der \
  Kombination darstellen oder"

def art3_2_uabs2_b : Zitat := zitat "32015L2302" "Art. 3 Nr. 2"
  "erst nach Beginn der Erbringung einer Reiseleistung im Sinne der Nummer 1 Buchstaben a, b oder c \
  ausgewählt und erworben werden;"

def art3_5_kopf : Zitat := zitat "32015L2302" "Art. 3 Nr. 5"
  "„verbundene Reiseleistungen“ mindestens zwei verschiedene Arten von Reiseleistungen, die für \
  den Zweck derselben Reise erworben werden, bei der es sich nicht um eine Pauschalreise handelt, \
  die zu dem Abschluss von separaten Verträgen mit den jeweiligen Erbringern der Reiseleistungen \
  führen, wenn ein Unternehmer Folgendes vermittelt:"

def art3_5_a : Zitat := zitat "32015L2302" "Art. 3 Nr. 5"
  "anlässlich eines einzigen Besuchs in seiner Vertriebsstelle oder eines einzigen Kontakts mit \
  seiner Vertriebsstelle die getrennte Auswahl und die getrennte Zahlung jeder Reiseleistung durch \
  die Reisenden oder"

def art3_5_b : Zitat := zitat "32015L2302" "Art. 3 Nr. 5"
  "in gezielter Weise den Erwerb mindestens einer weiteren Reiseleistung eines anderen \
  Unternehmers, sofern ein Vertrag mit diesem anderen Unternehmer spätestens 24 Stunden nach \
  Bestätigung der Buchung der ersten Reiseleistung geschlossen wird."

def art3_5_uabs2 : Zitat := zitat "32015L2302" "Art. 3 Nr. 5"
  "Wird nicht mehr als eine Art der Reiseleistung im Sinne der Nummer 1 Buchstaben a, b oder c und \
  eine oder mehr als eine touristische Leistung im Sinne der Nummer 1 Buchstabe d erworben, so \
  handelt es sich dabei nicht um verbundene Reiseleistungen, wenn die letztgenannten Leistungen \
  keinen erheblichen Anteil am Wert der Kombination ausmachen und nicht als wesentliches Merkmal \
  der Kombination beworben werden und auch nicht sonst ein wesentliches Merkmal der Reise \
  darstellen;"

def art3_8 : Zitat := zitat "32015L2302" "Art. 3 Nr. 8"
  "„Reiseveranstalter“ einen Unternehmer, der entweder direkt oder über einen anderen Unternehmer \
  oder gemeinsam mit einem anderen Unternehmer Pauschalreisen zusammenstellt und verkauft oder zum \
  Verkauf anbietet, oder den Unternehmer, der die Daten des Reisenden im Einklang mit Nummer 2 \
  Buchstabe b Ziffer v an einen anderen Unternehmer übermittelt;"

def art4_vollharmonisierung : Zitat := zitat "32015L2302" "Art. 4"
  "Sofern diese Richtlinie nichts anderes bestimmt, erhalten die Mitgliedstaaten weder von den \
  Bestimmungen dieser Richtlinie abweichende nationale Rechtsvorschriften aufrecht noch führen sie \
  solche ein; dies gilt auch für strengere oder weniger strenge Rechtsvorschriften zur \
  Gewährleistung eines anderen Schutzniveaus für den Reisenden."

def art28_1 : Zitat := zitat "32015L2302" "Art. 28 Abs. 1"
  "Die Mitgliedstaaten erlassen und veröffentlichen bis 1. Januar 2018 die Rechts- und \
  Verwaltungsvorschriften, die erforderlich sind, um dieser Richtlinie nachzukommen."

def art28_2 : Zitat := zitat "32015L2302" "Art. 28 Abs. 2"
  "Sie wenden diese Maßnahmen ab 1. Juli 2018 an."

def art31_adressaten : Zitat := zitat "32015L2302" "Art. 31"
  "Diese Richtlinie ist an die Mitgliedstaaten gerichtet."

def erwG18_25prozent : Zitat := zitat "32015L2302" "ErwG 18"
  "Machen andere touristische Leistungen 25 % oder mehr des Werts der Kombination aus, so sollten \
  diese als Leistungen angesehen werden, die einen erheblichen Teil des Werts der Pauschalreise \
  oder der verbundenen Reiseleistungen darstellen."

/-- Die vier Arten von Reiseleistungen nach Art. 3 Nr. 1 Buchst. a bis d. -/
inductive ReiseleistungsArt where
  /-- Art. 3 Nr. 1 Buchst. a: Beförderung von Personen. -/
  | befoerderung
  /-- Art. 3 Nr. 1 Buchst. b: Unterbringung (nicht wesensmäßiger Bestandteil der Beförderung,
      nicht zu Wohnzwecken). -/
  | unterbringung
  /-- Art. 3 Nr. 1 Buchst. c: Autovermietung / bestimmte Kraftfahrzeuge oder Krafträder Klasse A. -/
  | fahrzeugvermietung
  /-- Art. 3 Nr. 1 Buchst. d: Jede andere touristische Leistung, die nicht wesensmäßig Bestandteil
      einer Leistung nach Buchst. a, b oder c ist. -/
  | andereTouristischeLeistung
deriving DecidableEq, Repr

/-- Ist die Reiseleistung eine der drei Kernleistungsarten nach Art. 3 Nr. 1 Buchst. a, b oder c? -/
def ReiseleistungsArt.istKernleistung : ReiseleistungsArt → Bool
  | .andereTouristischeLeistung => false
  | _ => true

/-- Lesart für den „erheblichen Anteil am Gesamtwert“ bei Kombination von höchstens einer
    Kernleistung (Art. 3 Nr. 1 Buchst. a–c) mit anderen touristischen Leistungen (Buchst. d).
    Der Normtext (Art. 3 Nr. 2 UAbs. 2 Buchst. a, Nr. 5 UAbs. 2) nennt keinen festen Prozentsatz;
    erst Erwägungsgrund 18 formuliert die 25-%-Richtgröße. -/
inductive ErheblichkeitsLesart where
  /-- Reiner Wortlaut des Art. 3: Keine feste Prozentgrenze im Normtext; die Erheblichkeit folgt
      ausschließlich aus der Einzelfallbewertung (`erheblicherAnteilBewertung`). -/
  | wortlautOffen
  /-- Richtwert aus ErwG 18: Beträgt der Wert der anderen touristischen Leistungen mindestens
      25 % des Gesamtwerts der Kombination (`wertAndere * 4 ≥ gesamtWert` bei `gesamtWert > 0`),
      liegt ein erheblicher Anteil vor; darunter wird nach dem Richtwert kein erheblicher Anteil
      angenommen. -/
  | erwG18Richtwert25
deriving DecidableEq, Repr

/-- Art. 3 Nr. 2 UAbs. 2 Buchst. a, Nr. 5 UAbs. 2 und ErwG 18: Machen die anderen touristischen
    Leistungen einen erheblichen Anteil am Gesamtwert der Kombination aus? -/
def hatErheblichenWertanteil (lesart : ErheblichkeitsLesart)
    (wertAndereLeistungen gesamtWert : Nat)
    (erheblicherAnteilBewertung : Option Bool) : Ergebnis :=
  match lesart with
  | .wortlautOffen =>
    match erheblicherAnteilBewertung with
    | some true => .ja
    | some false => .nein
    | none => .offen
  | .erwG18Richtwert25 =>
    if gesamtWert == 0 then .offen
    else if wertAndereLeistungen * 4 ≥ gesamtWert then .ja
    else .nein

/-- Art. 28 Abs. 2 und Art. 31: Grundvoraussetzung für die Anwendbarkeit des nach der Richtlinie
    umgesetzten nationalen Rechts in einem privaten Rechtsverhältnis.
    * Vor dem 1. Juli 2018 (`stichtag < 20180701`): Die Richtlinie verlangt noch keine Anwendung
      (`.nein`; etwaiges früheres nationales Recht nach RL 90/314/EWG nicht modelliert).
    * Ab dem 1. Juli 2018: Hängt die horizontale Geltung zwischen Privaten von der nationalen
      Umsetzung ab (`some true` → `.ja`, `some false` → `.nein`, `none` → `.offen`). -/
def richtlinienUmsetzungAktiv (stichtag : DatumZahl) (umgesetzt : Option Bool) : Ergebnis :=
  if stichtag < anwendungsStichtag then .nein
  else match umgesetzt with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Art. 4: Ist eine abweichende (strengere oder weniger strenge) nationale Vorschrift mit dem
    Vollharmonisierungsgebot der Richtlinie vereinbar?
    * `imAnwendungsbereich = false`: Außerhalb des Anwendungsbereichs der Richtlinie ist die
      Zulässigkeit nationaler Vorschriften nach sonstigem Unionsrecht zu beurteilen (`offen`,
      vgl. ErwG 21).
    * `weichtAb = false`: Keine Abweichung von der Richtlinie → zulässig (`ja`).
    * `richtlinieBestimmtAnderes = true`: Soweit die Richtlinie eine Öffnungsklausel vorsieht
      (z. B. Art. 12 Abs. 5, Art. 13 Abs. 1 UAbs. 2), greift das Abweichungsverbot nicht (`ja`).
    * Sonst: Innerhalb des Anwendungsbereichs ohne Öffnungsklausel unzulässig (`nein`). -/
def abweichendesNationalesRechtZulaessig (imAnwendungsbereich richtlinieBestimmtAnderes
    weichtAb : Bool) : Ergebnis :=
  if !imAnwendungsbereich then .offen
  else if !weichtAb || richtlinieBestimmtAnderes then .ja
  else .nein

/-- Art. 2 Abs. 2 Buchst. a–c: Greift eine der drei gesetzlichen Bereichsausnahmen?
    * Buchst. a: Dauer `< 24` Stunden und keine Übernachtung inbegriffen.
    * Buchst. b: Gelegentlich **und** ohne Gewinnabsicht **und** nur einer begrenzten Gruppe
      angeboten oder vermittelt.
    * Buchst. c: Erwerb auf der Grundlage einer allgemeinen Vereinbarung für die Organisation von
      Geschäftsreisen (B2B-Rahmenvertrag; einzelne Geschäftsreisen ohne Rahmenvereinbarung sind
      nicht ausgenommen, vgl. ErwG 7). -/
def istVomAnwendungsbereichAusgenommen (dauerStunden : Nat) (uebernachtungInbegriffen
    gelegentlich ohneGewinnabsicht begrenzteGruppe geschaeftsreiseRahmenvereinbarung : Bool) :
    Bool :=
  (dauerStunden < 24 && !uebernachtungInbegriffen) ||
  (gelegentlich && ohneGewinnabsicht && begrenzteGruppe) ||
  geschaeftsreiseRahmenvereinbarung

/-- Art. 2 Abs. 1 und 2 i. V. m. Art. 28 Abs. 2 und Art. 31: Unterfällt ein Angebot oder Verkauf
    einer Pauschalreise bzw. eine Vermittlung verbundener Reiseleistungen dem umgesetzten
    Anwendungsbereich der Richtlinie? -/
def imAnwendungsbereichArt2 (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (istPauschalreiseOderVRL : Bool) (dauerStunden : Nat) (uebernachtungInbegriffen
    gelegentlich ohneGewinnabsicht begrenzteGruppe geschaeftsreiseRahmenvereinbarung : Bool) :
    Ergebnis :=
  if !istPauschalreiseOderVRL then .nein
  else if istVomAnwendungsbereichAusgenommen dauerStunden uebernachtungInbegriffen
      gelegentlich ohneGewinnabsicht begrenzteGruppe geschaeftsreiseRahmenvereinbarung then .nein
  else richtlinienUmsetzungAktiv stichtag umgesetzt

/-- Vertriebs- und Buchungsweg für die Abgrenzung von Pauschalreise (Art. 3 Nr. 2),
    verbundenen Reiseleistungen (Art. 3 Nr. 5) und eigenständigen Einzelleistungen. -/
inductive Buchungsweg where
  /-- Art. 3 Nr. 2 Buchst. a: Einziger Vertrag über sämtliche vom Unternehmer zusammengestellte
      Leistungen. -/
  | einzelvertrag
  /-- Art. 3 Nr. 2 Buchst. b Ziff. i: Separate Verträge, aber Erwerb in einer einzigen
      Vertriebsstelle mit Auswahl vor Zustimmung zur Zahlung. -/
  | einzigeVertriebsstelleVorZahlung
  /-- Art. 3 Nr. 2 Buchst. b Ziff. ii: Angebot, Verkauf oder Rechnungsstellung zu einem
      Pauschal- oder Gesamtpreis. -/
  | pauschalOderGesamtpreis
  /-- Art. 3 Nr. 2 Buchst. b Ziff. iii: Bewerbung oder Verkauf unter der Bezeichnung
      „Pauschalreise“ oder einer ähnlichen Bezeichnung. -/
  | bezeichnungPauschalreise
  /-- Art. 3 Nr. 2 Buchst. b Ziff. iv: Zusammenstellung nach Abschluss eines Auswahlvertrags
      (z. B. Reise-Geschenkbox). -/
  | auswahlvertrag
  /-- Art. 3 Nr. 2 Buchst. b Ziff. v vs. Art. 3 Nr. 5 Buchst. b: Verbundenes Online-Verfahren bzw.
      gezielte Vermittlung einer weiteren Reiseleistung eines anderen Unternehmers.
      * `nameUebermittelt`, `zahlungsdatenUebermittelt`, `emailUebermittelt`: Übermittlung der
        Reisendendaten an den anderen Unternehmer (alle drei kumulativ + Vertragsschluss binnen
        24 Stunden → Pauschalreise nach Art. 3 Nr. 2 Buchst. b Ziff. v).
      * `gezielteVermittlung`: Gezielte Vermittlung durch den ersten Unternehmer (ohne vollständige
        Übermittlung aller drei Datensätze + Vertragsschluss binnen 24 Stunden → verbundene
        Reiseleistungen nach Art. 3 Nr. 5 Buchst. b).
      * `stundenNachBestaetigung`: Stunden zwischen Bestätigung der ersten Buchung und Abschluss
        des weiteren Vertrags (Grenze: `≤ 24` Stunden). -/
  | clickThroughOderVermittlung
      (nameUebermittelt zahlungsdatenUebermittelt emailUebermittelt gezielteVermittlung : Bool)
      (stundenNachBestaetigung : Nat)
  /-- Art. 3 Nr. 5 Buchst. a: Einziger Besuch/Kontakt in/mit der Vertriebsstelle mit getrennter
      Auswahl und getrennter Zahlung jeder Reiseleistung (separate Verträge). -/
  | einzigerKontaktGetrennteAuswahlUndZahlung
  /-- Unabhängige Einzelbuchungen ohne Vermittlung oder bloße allgemeine Verlinkung (ErwG 12). -/
  | unabhaengig
deriving DecidableEq, Repr

/-- Rechtliche Einordnung einer Kombination von Reiseleistungen nach Art. 3 Nr. 2 und Nr. 5. -/
inductive ReiseproduktTyp where
  /-- Pauschalreise im Sinne des Art. 3 Nr. 2. -/
  | pauschalreise
  /-- Verbundene Reiseleistungen im Sinne des Art. 3 Nr. 5. -/
  | verbundeneReiseleistungen
  /-- Weder Pauschalreise noch verbundene Reiseleistungen (z. B. Einzelleistung oder Ausnahme nach
      Art. 3 Nr. 2 UAbs. 2 / Nr. 5 UAbs. 2). -/
  | keineKombinationImSinneDerRL
  /-- Einordnung hängt an einer offenen Wertung (z. B. „erheblicher Anteil“ nach Wortlautlesart). -/
  | offen
deriving DecidableEq, Repr

/-- Sachverhaltsangaben zu einer Kombination von Reiseleistungen nach Art. 3 Nr. 1, 2 und 5. -/
structure KombinationsSachverhalt where
  /-- Werden die Leistungen für den Zweck derselben Reise erworben? -/
  dieselbeReise : Bool
  /-- Anzahl verschiedener Kernleistungsarten nach Art. 3 Nr. 1 Buchst. a, b oder c (0 bis 3). -/
  anzahlKernleistungsArten : Nat
  /-- Ist mindestens eine andere touristische Leistung nach Art. 3 Nr. 1 Buchst. d enthalten? -/
  hatAndereTouristischeLeistung : Bool
  /-- Wert der anderen touristischen Leistungen (in gleicher Währungseinheit wie `gesamtWert`). -/
  wertAndereLeistungen : Nat
  /-- Gesamtwert der Kombination. -/
  gesamtWert : Nat
  /-- Einzelfallbewertung des „erheblichen Anteils“ (für `ErheblichkeitsLesart.wortlautOffen`). -/
  erheblicherAnteilBewertung : Option Bool
  /-- Werden die anderen touristischen Leistungen als wesentliches Merkmal beworben oder stellen
      sie sonst ein wesentliches Merkmal dar? -/
  wesentlichesMerkmal : Bool
  /-- Wurden die anderen touristischen Leistungen erst nach Beginn der Erbringung einer
      Kernleistung (Art. 3 Nr. 1 Buchst. a–c) ausgewählt und erworben? (Art. 3 Nr. 2 UAbs. 2
      Buchst. b). -/
  erstNachBeginnErworben : Bool
  /-- Art des Buchungs- oder Vermittlungswegs. -/
  buchungsweg : Buchungsweg
deriving DecidableEq, Repr

/-- Art. 3 Nr. 2 und Nr. 5: Gesamtzahl der verschiedenen Reiseleistungsarten in der Kombination. -/
def KombinationsSachverhalt.anzahlVerschiedenerArten (s : KombinationsSachverhalt) : Nat :=
  s.anzahlKernleistungsArten + if s.hatAndereTouristischeLeistung then 1 else 0

/-- Art. 3 Nr. 2: Erfüllt der Buchungsweg eine der alternativen Voraussetzungen des Art. 3 Nr. 2
    Buchst. a oder Buchst. b Ziff. i bis v? -/
def erfuelltPauschalreiseBuchungsweg : Buchungsweg → Bool
  | .einzelvertrag => true
  | .einzigeVertriebsstelleVorZahlung => true
  | .pauschalOderGesamtpreis => true
  | .bezeichnungPauschalreise => true
  | .auswahlvertrag => true
  | .clickThroughOderVermittlung name zahlung email _ stunden =>
      name && zahlung && email && stunden ≤ 24
  | .einzigerKontaktGetrennteAuswahlUndZahlung => false
  | .unabhaengig => false

/-- Art. 3 Nr. 5: Erfüllt der Buchungsweg eine der Vermittlungsvarianten für verbundene
    Reiseleistungen (sofern keine Pauschalreise vorliegt)? -/
def erfuelltVRLBuchungsweg : Buchungsweg → Bool
  | .einzigerKontaktGetrennteAuswahlUndZahlung => true
  | .clickThroughOderVermittlung name zahlung email gezielt stunden =>
      !(name && zahlung && email) && gezielt && stunden ≤ 24
  | _ => false

/-- Art. 3 Nr. 2 und Nr. 5 (samt ErwG 18 über `lesart`): Einordnung einer Kombination von
    Reiseleistungen als Pauschalreise, verbundene Reiseleistungen oder keines von beiden.
    * Mindestens zwei verschiedene Reiseleistungsarten für dieselbe Reise erforderlich.
    * Bei höchstens einer Kernleistung (Art. 3 Nr. 1 Buchst. a–c) kombiniert mit anderen
      touristischen Leistungen (Buchst. d):
      - Für Pauschalreisen gilt Art. 3 Nr. 2 UAbs. 2 Buchst. b (erst nach Beginn erworben → keine
        Pauschalreise) und Buchst. a (weder erheblicher Anteil noch wesentliches Merkmal → keine
        Pauschalreise).
      - Für verbundene Reiseleistungen gilt Art. 3 Nr. 5 UAbs. 2 (weder erheblicher Anteil noch
        wesentliches Merkmal → keine verbundenen Reiseleistungen).
    * Bei `clickThroughOderVermittlung`: Werden Name, Zahlungsdaten und E-Mail binnen 24 Stunden
      übermittelt, entsteht eine Pauschalreise (Art. 3 Nr. 2 Buchst. b Ziff. v); fehlt mindestens
      eines dieser drei Daten, liegt bei gezielter Vermittlung binnen 24 Stunden eine verbundene
      Reiseleistung vor (Art. 3 Nr. 5 Buchst. b). -/
def einordnungReiseprodukt (lesart : ErheblichkeitsLesart) (s : KombinationsSachverhalt) :
    ReiseproduktTyp :=
  if !s.dieselbeReise || s.anzahlVerschiedenerArten < 2 then
    .keineKombinationImSinneDerRL
  else if erfuelltPauschalreiseBuchungsweg s.buchungsweg then
    if s.anzahlKernleistungsArten ≥ 2 then
      .pauschalreise
    else if s.erstNachBeginnErworben then
      .keineKombinationImSinneDerRL
    else if s.wesentlichesMerkmal then
      .pauschalreise
    else
      match hatErheblichenWertanteil lesart s.wertAndereLeistungen s.gesamtWert
          s.erheblicherAnteilBewertung with
      | .ja => .pauschalreise
      | .nein => .keineKombinationImSinneDerRL
      | .offen => .offen
  else if erfuelltVRLBuchungsweg s.buchungsweg then
    if s.anzahlKernleistungsArten ≥ 2 then
      .verbundeneReiseleistungen
    else if s.wesentlichesMerkmal then
      .verbundeneReiseleistungen
    else
      match hatErheblichenWertanteil lesart s.wertAndereLeistungen s.gesamtWert
          s.erheblicherAnteilBewertung with
      | .ja => .verbundeneReiseleistungen
      | .nein => .keineKombinationImSinneDerRL
      | .offen => .offen
  else
    .keineKombinationImSinneDerRL

/-- Art. 3 Nr. 8: Ist ein Unternehmer „Reiseveranstalter“?
    Dies gilt sowohl bei Zusammenstellung und Verkauf/Angebot einer Pauschalreise (direkt, über
    einen anderen Unternehmer oder gemeinsam) als auch für den Unternehmer, der im
    Click-through-Verfahren nach Art. 3 Nr. 2 Buchst. b Ziff. v Name, Zahlungsdaten und E-Mail
    an einen anderen Unternehmer übermittelt (sofern binnen 24 Stunden ein weiterer Vertrag
    geschlossen wird und eine Pauschalreise entsteht). -/
def istReiseveranstalter (stelltZusammenUndBietetAn : Bool)
    (uebermitteltClickThroughDatenNachArt3Nr2bv : Bool) : Bool :=
  stelltZusammenUndBietetAn || uebermitteltClickThroughDatenNachArt3Nr2bv

-- Grenzsätze, Beispiele und Lesartenvergleiche --

/-- Beispiel einer Flug-und-Hotel-Kombination (zwei Kernleistungsarten) für die Abgrenzung
    zwischen Click-through-Pauschalreise, verbundener Reiseleistung und Einzelleistungen. -/
private def flugUndHotel (weg : Buchungsweg) : KombinationsSachverhalt where
  dieselbeReise := true
  anzahlKernleistungsArten := 2
  hatAndereTouristischeLeistung := false
  wertAndereLeistungen := 0
  gesamtWert := 1000
  erheblicherAnteilBewertung := none
  wesentlichesMerkmal := false
  erstNachBeginnErworben := false
  buchungsweg := weg

/-- Beispiel einer Kombination aus Unterbringung (1 Kernleistung) und Konzertkarte (andere
    touristische Leistung nach Art. 3 Nr. 1 Buchst. d). -/
private def hotelUndKonzert (wertKonzert gesamtWert : Nat) (bewertung : Option Bool)
    (wesentlich nachBeginn : Bool) : KombinationsSachverhalt where
  dieselbeReise := true
  anzahlKernleistungsArten := 1
  hatAndereTouristischeLeistung := true
  wertAndereLeistungen := wertKonzert
  gesamtWert := gesamtWert
  erheblicherAnteilBewertung := bewertung
  wesentlichesMerkmal := wesentlich
  erstNachBeginnErworben := nachBeginn
  buchungsweg := .einzelvertrag

/-- Zweiseitige Schwellensätze zum Anwendungsbereich (Art. 2 Abs. 2 und Art. 28 Abs. 2):
    * 23 vs. 24 Stunden ohne Übernachtung sowie 23 Stunden mit Übernachtung (Art. 2 Abs. 2 Buchst. a).
    * Kumulation aller drei Merkmale in Art. 2 Abs. 2 Buchst. b.
    * Geschäftsreisen mit vs. ohne allgemeine Rahmenvereinbarung (Art. 2 Abs. 2 Buchst. c).
    * Anwendungsstichtag 30. Juni 2018 vs. 1. Juli 2018 und Umsetzungsstand (Art. 28 Abs. 2). -/
theorem anwendungsbereich_grenzen :
    imAnwendungsbereichArt2 20180701 (some true) true 23 false false false false false = .nein ∧
    imAnwendungsbereichArt2 20180701 (some true) true 24 false false false false false = .ja ∧
    imAnwendungsbereichArt2 20180701 (some true) true 23 true false false false false = .ja ∧
    imAnwendungsbereichArt2 20180701 (some true) true 48 true true true true false = .nein ∧
    imAnwendungsbereichArt2 20180701 (some true) true 48 true true true false false = .ja ∧
    imAnwendungsbereichArt2 20180701 (some true) true 48 true false false false true = .nein ∧
    imAnwendungsbereichArt2 20180630 (some true) true 48 true false false false false = .nein ∧
    imAnwendungsbereichArt2 20180701 (some false) true 48 true false false false false = .nein ∧
    imAnwendungsbereichArt2 20180701 none true 48 true false false false false = .offen ∧
    imAnwendungsbereichArt2 20180701 (some true) false 48 true false false false false = .nein := by
  decide

/-- Click-through-Abgrenzung (Art. 3 Nr. 2 Buchst. b Ziff. v vs. Art. 3 Nr. 5 Buchst. b):
    * 24 vs. 25 Stunden Fristgrenze für Pauschalreise und verbundene Reiseleistungen.
    * Übermittlung von Name, Zahlungsdaten UND E-Mail führt zur Pauschalreise; fehlt eines dieser
      drei Daten, entsteht bei gezielter Vermittlung binnen 24 Stunden eine verbundene
      Reiseleistung. -/
theorem clickThrough_und_vrl_grenzen :
    einordnungReiseprodukt .erwG18Richtwert25
      (flugUndHotel (.clickThroughOderVermittlung true true true true 24)) = .pauschalreise ∧
    einordnungReiseprodukt .erwG18Richtwert25
      (flugUndHotel (.clickThroughOderVermittlung true true true true 25)) =
      .keineKombinationImSinneDerRL ∧
    einordnungReiseprodukt .erwG18Richtwert25
      (flugUndHotel (.clickThroughOderVermittlung true false true true 24)) =
      .verbundeneReiseleistungen ∧
    einordnungReiseprodukt .erwG18Richtwert25
      (flugUndHotel (.clickThroughOderVermittlung true false true true 25)) =
      .keineKombinationImSinneDerRL ∧
    einordnungReiseprodukt .erwG18Richtwert25
      (flugUndHotel (.clickThroughOderVermittlung false false false false 1)) =
      .keineKombinationImSinneDerRL ∧
    einordnungReiseprodukt .erwG18Richtwert25
      (flugUndHotel .einzigerKontaktGetrennteAuswahlUndZahlung) = .verbundeneReiseleistungen ∧
    einordnungReiseprodukt .erwG18Richtwert25
      (flugUndHotel .einzigeVertriebsstelleVorZahlung) = .pauschalreise := by
  decide

/-- Trennung von Wortlaut und Erwägungsgrund 18 (25-%-Grenze) bei Kombination aus einer
    Kernleistung und einer anderen touristischen Leistung (Art. 3 Nr. 2 UAbs. 2):
    * 249/1000 (< 25 %) vs. 250/1000 (= 25 %) nach `erwG18Richtwert25`.
    * Nach `wortlautOffen` ohne Einzelfallbewertung bleibt derselbe 250/1000-Fall `.offen`.
    * Wesentliches Merkmal begründet auch unter 25 % eine Pauschalreise; Erwerb erst nach Beginn
      der Kernleistung schließt die Pauschalreise stets aus (Buchst. b). -/
theorem erheblicher_anteil_lesarten_und_grenzen :
    einordnungReiseprodukt .erwG18Richtwert25 (hotelUndKonzert 249 1000 none false false) =
      .keineKombinationImSinneDerRL ∧
    einordnungReiseprodukt .erwG18Richtwert25 (hotelUndKonzert 250 1000 none false false) =
      .pauschalreise ∧
    einordnungReiseprodukt .wortlautOffen (hotelUndKonzert 250 1000 none false false) = .offen ∧
    einordnungReiseprodukt .wortlautOffen (hotelUndKonzert 250 1000 (some true) false false) =
      .pauschalreise ∧
    einordnungReiseprodukt .wortlautOffen (hotelUndKonzert 250 1000 (some false) false false) =
      .keineKombinationImSinneDerRL ∧
    einordnungReiseprodukt .erwG18Richtwert25 (hotelUndKonzert 100 1000 none true false) =
      .pauschalreise ∧
    einordnungReiseprodukt .erwG18Richtwert25 (hotelUndKonzert 500 1000 none true true) =
      .keineKombinationImSinneDerRL := by
  decide

/-- Vollharmonisierung (Art. 4) und Veranstaltereigenschaft (Art. 3 Nr. 8). -/
theorem vollharmonisierung_und_veranstalter :
    abweichendesNationalesRechtZulaessig true false true = .nein ∧
    abweichendesNationalesRechtZulaessig true true true = .ja ∧
    abweichendesNationalesRechtZulaessig true false false = .ja ∧
    abweichendesNationalesRechtZulaessig false false true = .offen ∧
    istReiseveranstalter false true = true ∧
    istReiseveranstalter false false = false := by
  decide

/-- Eine Einzelleistung (weniger als zwei verschiedene Reiseleistungsarten) ist unabhängig vom
    Buchungsweg und der Erheblichkeitslesart weder Pauschalreise noch verbundene Reiseleistung. -/
theorem einzelleistung_nie_pauschalreise (lesart : ErheblichkeitsLesart)
    (s : KombinationsSachverhalt) (h : s.anzahlVerschiedenerArten < 2) :
    einordnungReiseprodukt lesart s = .keineKombinationImSinneDerRL := by
  simp [einordnungReiseprodukt, h]

end EuLawLean.Pauschalreise
