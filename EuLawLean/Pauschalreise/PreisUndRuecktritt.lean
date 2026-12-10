import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.Pauschalreise.BegriffeUndGeltung

/-!
# Pauschalreisen: Vertragsübertragung, Preis- und Vertragsänderung sowie Rücktritt (Art. 9–12 RL (EU) 2015/2302)

Fassung: Amtsblatt der EU L 326 vom 11. 12. 2015, S. 1 (`32015L2302`).

Richtliniencharakter (Art. 4, Art. 28 und Art. 31):
Die Art. 9–12 geben vollharmonisierend den Inhalt des nationalen Umsetzungsrechts vor (Anwendung ab
dem 1. Juli 2018 nach dem Datum des Vertragsschlusses `stichtag`, Art. 28 Abs. 2; in Deutschland
z. B. §§ 651e–651h BGB, in Österreich §§ 7–10 PRG). Private Ansprüche entstehen erst über das
nationale Umsetzungsrecht (`umgesetzt : Option Bool`); bei Altverträgen vor dem 1. Juli 2018 oder
fehlender Umsetzung liefern die Anspruchsfunktionen über `mitRichtlinienUmsetzung` `.offen`
(mögliche Geltung der RL 90/314/EWG bzw. Staatshaftung). Eine Ausnahme vom Vollharmonisierungsgebot
enthält die mitgliedstaatliche Öffnungsklausel in Art. 12 Abs. 5 (14-tägiges Widerrufsrecht bei
außerhalb von Geschäftsräumen geschlossenen Verträgen).

Modelliert:
* Art. 9 Abs. 1 und Abs. 2 Satz 3: Übertragung des Pauschalreisevertrags auf einen anderen
  Reisenden bei Mitteilung auf dauerhaftem Datenträger innerhalb angemessener Frist (spätestens
  7 Tage vor Reisebeginn in jedem Fall angemessen; unter 7 Tagen Einzelfallwertung `Option Bool`)
  sowie die Kostenobergrenze für Übertragungskosten (nicht unangemessen und nicht höher als die
  tatsächlichen Kosten des Veranstalters, Abs. 2 Satz 3).
* Art. 10 Abs. 1 bis 4: Einseitige Preiserhöhung nur bei ausdrücklichem Vertragsvorbehalt,
  symmetrischem Preissenkungsanspruch, Berechnungsangabe, einem der drei abschließenden
  Kostengründe (Treibstoff/Energie, Steuern/Abgaben Dritter, Wechselkurse), Mitteilung spätestens
  20 Tage vor Reisebeginn (Abs. 3) und Begrenzung auf höchstens 8 % des Gesamtreisepreises
  (Abs. 2 i. V. m. Art. 11 Abs. 2); spiegelbildlicher Preissenkungsanspruch (Abs. 4).
* Art. 11 Abs. 1, Abs. 2 UAbs. 1 Buchst. b und Abs. 5 Satz 1: Einseitige Änderung anderer
  Vertragsbedingungen nur bei Vorbehalt, Unerheblichkeit und Information auf dauerhaftem Datenträger
  (Abs. 1); kostenfreies Rücktrittsrecht bei erheblicher Änderung wesentlicher Eigenschaften,
  Nichterfüllbarkeit akzeptierter besonderer Vorgaben oder Preiserhöhung über 8 % (Abs. 2 UAbs. 1
  Buchst. b) samt 14-tägiger Erstattungsfrist (Abs. 5 Satz 1).
* Art. 12 Abs. 1 bis 5: Jederzeitiger Rücktritt des Reisenden vor Reisebeginn gegen angemessene
  Rücktrittsgebühr (Abs. 1); gebührenfreier Rücktritt ohne zusätzliche Entschädigung bei
  unvermeidbaren, außergewöhnlichen Umständen am Bestimmungsort oder in dessen unmittelbarer Nähe
  mit erheblicher Beeinträchtigung (Abs. 2); entschädigungslose Beendigung durch den Veranstalter
  bei Nichterreichen der Mindestteilnehmerzahl innerhalb gestaffelter Fristen nach Reisedauer in
  Stunden (20 Tage = 480 h bei > 144 h, 7 Tage = 168 h bei 48–144 h, 48 h bei < 48 h, Abs. 3
  Buchst. a) oder bei Verhinderung durch unvermeidbare, außergewöhnliche Umstände (Abs. 3 Buchst. b);
  14-tägige Erstattungsfrist (Abs. 4); mitgliedstaatliche Option für ein 14-tägiges Widerrufsrecht
  bei außerhalb von Geschäftsräumen geschlossenen Verträgen (Abs. 5).

Nicht modelliert:
* Gesamtschuldnerische Haftung von übertragendem und eintretendem Reisendem sowie
  Unterrichtungspflicht über die tatsächlichen Übertragungskosten (Art. 9 Abs. 2 Satz 1–2).
* Berechnung angemessener pauschaler oder konkreter Rücktrittsgebühren nach Art. 12 Abs. 1
  (ersparte Aufwendungen, anderweitige Verwendung) und Abzug tatsächlicher Verwaltungsausgaben bei
  Preissenkungen (Art. 10 Abs. 5) sowie Belegpflichten nach Art. 9 Abs. 3 und Art. 10 Abs. 5.
* Einzelne Informationspflichten und Erklärungsfristen nach Art. 11 Abs. 3, Ersatzreisen und
  Preisminderung nach Art. 11 Abs. 2 UAbs. 2 und Abs. 4, nationale Folgen des Schweigens
  (Art. 11 Abs. 3 Buchst. c) sowie die entsprechende Anwendung von Art. 14 Abs. 2 bis 6 nach
  Art. 11 Abs. 5 Satz 2.
* Nationale Fristberechnungsregeln (z. B. Kalendertage nach §§ 187, 188 BGB): Für die
  Reisedauerstufen und gestaffelten Vorlaufzeiten in Art. 12 Abs. 3 Buchst. a (6 Tage / 2 Tage bzw.
  20 Tage / 7 Tage / 48 Stunden) werden Tage einheitlich als 24-Stunden-Einheiten abgebildet.
-/

namespace EuLawLean.Pauschalreise

open EuLawLean

def art9_1 : Zitat := zitat "32015L2302" "Art. 9 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass ein Reisender den Pauschalreisevertrag auf eine Person, \
  die alle Vertragsbedingungen erfüllt, übertragen kann, nachdem er den Reiseveranstalter auf einem \
  dauerhaften Datenträger innerhalb einer angemessenen Frist vor Beginn der Pauschalreise davon in \
  Kenntnis gesetzt hat. Eine Mitteilung spätestens sieben Tage vor Beginn der Pauschalreise gilt in \
  jedem Fall als angemessen."

def art9_2 : Zitat := zitat "32015L2302" "Art. 9 Abs. 2"
  "Der Reisende, der den Pauschalreisevertrag überträgt, und die Person, die in den Vertrag \
  eintritt, haften dem Reiseveranstalter als Gesamtschuldner für den noch ausstehenden Betrag des \
  Reisepreises und die durch die Übertragung entstehenden zusätzlichen Gebühren, Entgelte und \
  sonstigen Kosten. Der Reiseveranstalter unterrichtet den Reisenden, der den Vertrag überträgt, \
  über die tatsächlichen Kosten der Übertragung. Diese Kosten dürfen nicht unangemessen sein und \
  dürfen die tatsächlichen Kosten des Reiseveranstalters infolge der Übertragung des \
  Pauschalreisevertrags nicht übersteigen."

def art10_1 : Zitat := zitat "32015L2302" "Art. 10 Abs. 1 Einleitung"
  "Die Mitgliedstaaten stellen sicher, dass nach Abschluss des Pauschalreisevertrags Preise nur \
  dann erhöht werden dürfen, wenn diese Möglichkeit im Vertrag ausdrücklich vorbehalten ist und \
  wenn im Vertrag angegeben ist, dass der Reisende Anspruch auf Preissenkung gemäß Absatz 4 hat. \
  In diesem Fall ist im Pauschalreisevertrag anzugeben, wie Preisänderungen zu berechnen sind. Eine \
  Preiserhöhung ist nur dann möglich, wenn sie sich unmittelbar ergibt aus einer Änderung"

def art10_1_a : Zitat := zitat "32015L2302" "Art. 10 Abs. 1 Buchst. a"
  "des Preises für die Beförderung von Personen infolge der Kosten von Treibstoff oder anderen \
  Energiequellen;"

def art10_1_b : Zitat := zitat "32015L2302" "Art. 10 Abs. 1 Buchst. b"
  "der Höhe der für Reiseleistungen, die Bestandteil des Vertrags sind, zu entrichtenden Steuern \
  und Abgaben, die von Dritten erhoben werden, die nicht unmittelbar an der Erbringung der \
  Pauschalreise mitwirken, einschließlich Aufenthaltsgebühren, Landegebühren, Ein- oder \
  Ausschiffungsgebühren in Häfen und entsprechender Gebühren auf Flughäfen, oder"

def art10_1_c : Zitat := zitat "32015L2302" "Art. 10 Abs. 1 Buchst. c"
  "der für die betreffende Pauschalreise relevanten Wechselkurse."

def art10_2 : Zitat := zitat "32015L2302" "Art. 10 Abs. 2"
  "Wenn die Preiserhöhung gemäß Absatz 1 des vorliegenden Artikels 8 % des Preises der \
  Pauschalreise übersteigt, findet Artikel 11 Absätze 2 bis 5 Anwendung."

def art10_3 : Zitat := zitat "32015L2302" "Art. 10 Abs. 3"
  "Eine Preiserhöhung ist unabhängig von ihrer Höhe nur dann möglich, wenn der Reiseveranstalter \
  den Reisenden hiervon klar und verständlich spätestens 20 Tage vor Beginn der Pauschalreise auf \
  einem dauerhaften Datenträger unter Angabe von Gründen für die Preiserhöhung und mit einer \
  Berechnung dafür in Kenntnis gesetzt hat."

def art10_4 : Zitat := zitat "32015L2302" "Art. 10 Abs. 4"
  "Ist im Pauschalreisevertrag die Möglichkeit von Preiserhöhungen vorgesehen, so hat der Reisende \
  Anspruch auf eine Preissenkung, die jeglicher Verringerung der in Absatz 1 Buchstaben a, b und c \
  genannten Kosten nach Abschluss des Vertrags vor Beginn der Pauschalreise entspricht."

def art11_1 : Zitat := zitat "32015L2302" "Art. 11 Abs. 1 Einleitung"
  "Die Mitgliedstaaten stellen sicher, dass der Reiseveranstalter vor Beginn der Pauschalreise \
  andere Bedingungen des Pauschalreisevertrags als den Preis (Änderung gemäß Artikel 10) nur dann \
  einseitig ändern kann, wenn"

def art11_1_a : Zitat := zitat "32015L2302" "Art. 11 Abs. 1 Buchst. a"
  "er sich dieses Recht im Vertrag vorbehalten hat;"

def art11_1_b : Zitat := zitat "32015L2302" "Art. 11 Abs. 1 Buchst. b"
  "die Änderung unerheblich ist und"

def art11_1_c : Zitat := zitat "32015L2302" "Art. 11 Abs. 1 Buchst. c"
  "er den Reisenden über die Änderung klar, verständlich und deutlich auf einem dauerhaften \
  Datenträger in Kenntnis setzt."

def art11_2 : Zitat := zitat "32015L2302" "Art. 11 Abs. 2 UAbs. 1 Einleitung"
  "Ist der Reiseveranstalter vor Beginn der Pauschalreise gezwungen, eine der wesentlichen \
  Eigenschaften der Reiseleistungen im Sinne des Artikels 5 Absatz 1 Unterabsatz 1 Buchstabe a \
  erheblich zu ändern oder kann er die besonderen Vorgaben des Reisenden im Sinne des Artikels 7 \
  Absatz 2 Buchstabe a nicht erfüllen oder schlägt er vor, den Gesamtpreis der Pauschalreise nach \
  Artikel 10 Absatz 2 um mehr als 8 % zu erhöhen, so kann der Reisende innerhalb einer vom \
  Reiseveranstalter festgelegten angemessenen Frist"

def art11_2_b : Zitat := zitat "32015L2302" "Art. 11 Abs. 2 UAbs. 1 Buchst. b"
  "den Vertrag ohne Zahlung einer Rücktrittsgebühr beenden."

def art11_5 : Zitat := zitat "32015L2302" "Art. 11 Abs. 5 Satz 1"
  "Tritt der Reisende gemäß Absatz 2 Unterabsatz 1 Buchstabe b des vorliegenden Artikels vom \
  Pauschalreisevertrag zurück und akzeptiert keine als Ersatz angebotene Pauschalreise, so \
  erstattet ihm der Reiseveranstalter unverzüglich und in jedem Fall spätestens 14 Tage nach \
  Beendigung des Vertrags alle von dem Reisenden oder in seinem Namen geleisteten Zahlungen."

def art12_1 : Zitat := zitat "32015L2302" "Art. 12 Abs. 1 Satz 1–2"
  "Die Mitgliedstaaten stellen sicher, dass der Reisende vor Beginn der Pauschalreise jederzeit \
  vom Pauschalreisevertrag zurücktreten kann. Tritt der Reisende gemäß diesem Absatz vom \
  Pauschalreisevertrag zurück, so kann der Reiseveranstalter die Zahlung einer angemessenen und \
  vertretbaren Rücktrittsgebühr verlangen."

def art12_2 : Zitat := zitat "32015L2302" "Art. 12 Abs. 2"
  "Ungeachtet des Absatzes 1 hat der Reisende das Recht, vor Beginn der Pauschalreise ohne Zahlung \
  einer Rücktrittsgebühr vom Pauschalreisevertrag zurückzutreten, wenn am Bestimmungsort oder in \
  dessen unmittelbarer Nähe unvermeidbare, außergewöhnliche Umstände auftreten, die die \
  Durchführung der Pauschalreise oder die Beförderung von Personen an den Bestimmungsort erheblich \
  beeinträchtigen. Im Fall des Rücktritts vom Pauschalreisevertrag gemäß diesem Absatz hat der \
  Reisende Anspruch auf volle Erstattung aller für die Pauschalreise getätigten Zahlungen, jedoch \
  auf keine zusätzliche Entschädigung."

def art12_3_kopf : Zitat := zitat "32015L2302" "Art. 12 Abs. 3 Einleitung"
  "Der Reiseveranstalter kann den Pauschalreisevertrag beenden und dem Reisenden alle für die \
  Pauschalreise getätigten Zahlungen voll erstatten, ohne jedoch eine zusätzliche Entschädigung \
  leisten zu müssen, wenn"

def art12_3_a : Zitat := zitat "32015L2302" "Art. 12 Abs. 3 Buchst. a Einleitung"
  "sich für die Pauschalreise weniger Personen als die im Vertrag angegebene Mindestteilnehmerzahl \
  angemeldet haben und der Reiseveranstalter den Reisenden innerhalb der im Vertrag gesetzten Frist \
  vom Rücktritt vom Vertrag in Kenntnis setzt, jedoch spätestens:"

def art12_3_a_i : Zitat := zitat "32015L2302" "Art. 12 Abs. 3 Buchst. a Ziff. i"
  "20 Tage vor Beginn der Pauschalreise bei Reisen von mehr als sechs Tagen,"

def art12_3_a_ii : Zitat := zitat "32015L2302" "Art. 12 Abs. 3 Buchst. a Ziff. ii"
  "sieben Tage vor Beginn der Pauschalreise bei Reisen zwischen zwei und sechs Tagen,"

def art12_3_a_iii : Zitat := zitat "32015L2302" "Art. 12 Abs. 3 Buchst. a Ziff. iii"
  "48 Stunden vor Beginn der Pauschalreise, bei Reisen, die weniger als zwei Tage dauern,"

def art12_3_b : Zitat := zitat "32015L2302" "Art. 12 Abs. 3 Buchst. b"
  "der Reiseveranstalter aufgrund unvermeidbarer, außergewöhnlicher Umstände an der Erfüllung des \
  Vertrags gehindert ist und er den Reisenden unverzüglich vor Beginn der Pauschalreise von der \
  Beendigung des Vertrags in Kenntnis setzt."

def art12_4 : Zitat := zitat "32015L2302" "Art. 12 Abs. 4 Satz 2"
  "Der Reisende erhält diese Erstattungen oder Rückzahlungen unverzüglich und in jedem Fall \
  innerhalb von spätestens 14 Tagen nach Beendigung des Pauschalreisevertrags."

def art12_5 : Zitat := zitat "32015L2302" "Art. 12 Abs. 5"
  "In Bezug auf außerhalb von Geschäftsräumen geschlossene Verträge können die Mitgliedstaaten in \
  ihren nationalen Rechtsvorschriften bestimmen, dass der Reisende das Recht hat, den \
  Pauschalreisevertrag innerhalb einer Frist von 14 Tagen ohne Angabe von Gründen zu widerrufen."

/-- Abschließender Katalog zulässiger Kostenfaktoren für Preisänderungen nach Art. 10 Abs. 1
    Buchst. a bis c (zuzüglich eines nicht zulässigen sonstigen Grunds). -/
inductive Preisaenderungsgrund where
  /-- Art. 10 Abs. 1 Buchst. a: Treibstoff oder andere Energiequellen für die Personenbeförderung. -/
  | treibstoffOderEnergie
  /-- Art. 10 Abs. 1 Buchst. b: Steuern und Abgaben Dritter (Aufenthalts-, Lande-, Hafen-,
      Flughafengebühren). -/
  | steuernUndAbgabenDritter
  /-- Art. 10 Abs. 1 Buchst. c: Für die Pauschalreise relevante Wechselkurse. -/
  | wechselkurse
  /-- Sonstiger nicht im Katalog des Art. 10 Abs. 1 genannter Kostengrund. -/
  | sonstigerGrund
deriving DecidableEq, Repr

/-- Art. 9 Abs. 1: Kann der Reisende den Pauschalreisevertrag auf eine andere Person übertragen?
    * Die eintretende Person muss alle Vertragsbedingungen erfüllen, und die Mitteilung muss auf
      einem dauerhaften Datenträger erfolgen.
    * Eine Mitteilung spätestens 7 Tage vor Beginn (`tageVorBeginn ≥ 7`) gilt in jedem Fall als
      angemessen.
    * Bei weniger als 7 Tagen (`tageVorBeginn < 7`) ist die Übertragung nicht automatisch
      ausgeschlossen, sondern hängt von der Angemessenheit im Einzelfall ab
      (`fristAngemessenEinzelfall`: `none` → `.offen`). -/
def vertragsuebertragungArt9 (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (erfuelltAlleVertragsbedingungen dauerhafterDatentraeger : Bool)
    (tageVorBeginn : Nat) (fristAngemessenEinzelfall : Option Bool) : Ergebnis :=
  mitRichtlinienUmsetzung stichtag umgesetzt <|
    if !erfuelltAlleVertragsbedingungen || !dauerhafterDatentraeger then .nein
    else if tageVorBeginn ≥ 7 then .ja
    else match fristAngemessenEinzelfall with
      | some true => .ja
      | some false => .nein
      | none => .offen

/-- Art. 9 Abs. 2 Satz 3: Sind die vom Reiseveranstalter verlangten Übertragungskosten zulässig?
    Sie dürfen die tatsächlichen Kosten des Veranstalters nicht übersteigen (`> tatsaechlicheKosten`
    → `.nein`) und darüber hinaus nicht unangemessen sein (`angemessen : Option Bool`). -/
def uebertragungskostenZulaessigArt9 (tatsaechlicheKostenCent verlangteKostenCent : Nat)
    (angemessen : Option Bool) : Ergebnis :=
  if verlangteKostenCent > tatsaechlicheKostenCent then .nein
  else match angemessen with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Art. 10 Abs. 2 i. V. m. Art. 11 Abs. 2: Übersteigt eine Preiserhöhung 8 % des Gesamtpreises der
    Pauschalreise? Exakte Ganzzahlarithmetik ohne Rundungsverlust:
    `erhoehungCent * 100 > gesamtpreisCent * 8` (bei `gesamtpreisCent > 0`). -/
def preiserhoehungUeber8Prozent (gesamtpreisCent erhoehungCent : Nat) : Bool :=
  gesamtpreisCent > 0 && erhoehungCent * 100 > gesamtpreisCent * 8

/-- Art. 10 Abs. 1 bis 3: Ist eine einseitige Preiserhöhung durch den Reiseveranstalter ohne
    Zustimmung des Reisenden zulässig?
    Voraussetzungen:
    1. Vertragsvorbehalt, Angabe des Preissenkungsanspruchs nach Abs. 4 und Berechnungsweise (Abs. 1).
    2. Unmittelbare Folge eines zulässigen Kostengrunds nach Abs. 1 Buchst. a–c.
    3. Klare und verständliche Mitteilung mit Gründen und Berechnung auf dauerhaftem Datenträger
       spätestens 20 Tage vor Beginn der Pauschalreise (`tageVorBeginn ≥ 20`, Abs. 3).
    4. Die Erhöhung übersteigt 8 % des Gesamtreisepreises nicht (über 8 % greift das
       Zustimmungs- und Rücktrittsregime nach Art. 10 Abs. 2 i. V. m. Art. 11 Abs. 2; nach
       Art. 11 Abs. 3 Buchst. c kann nationales Recht ein Schweigen des Reisenden innerhalb der
       gesetzten Frist als Zustimmung regeln). -/
def einseitigePreiserhoehungZulaessigArt10 (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (imVertragVorbehalten senkungsanspruchAngegeben berechnungsweiseAngegeben : Bool)
    (grund : Preisaenderungsgrund) (mitteilungFormgerecht : Bool)
    (tageVorBeginn gesamtpreisCent erhoehungCent : Nat) : Ergebnis :=
  mitRichtlinienUmsetzung stichtag umgesetzt <|
    if !imVertragVorbehalten || !senkungsanspruchAngegeben || !berechnungsweiseAngegeben then .nein
    else if grund == .sonstigerGrund then .nein
    else if !mitteilungFormgerecht || tageVorBeginn < 20 then .nein
    else if gesamtpreisCent == 0 then .offen
    else if preiserhoehungUeber8Prozent gesamtpreisCent erhoehungCent then .nein
    else .ja

/-- Art. 10 Abs. 4: Hat der Reisende Anspruch auf eine Preissenkung bei Verringerung der in
    Art. 10 Abs. 1 Buchst. a–c genannten Kosten zwischen Vertragsschluss und Reisebeginn? -/
def preissenkungsAnspruchArt10Abs4 (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (erhoehungsmoeglichkeitImVertrag kostenVerringertVorBeginn : Bool)
    (grund : Preisaenderungsgrund) : Ergebnis :=
  mitRichtlinienUmsetzung stichtag umgesetzt <|
    if !erhoehungsmoeglichkeitImVertrag || !kostenVerringertVorBeginn || grund == .sonstigerGrund then
      .nein
    else .ja

/-- Art. 11 Abs. 1: Darf der Reiseveranstalter andere Vertragsbedingungen als den Preis vor
    Reisebeginn einseitig ändern?
    Die „Unerheblichkeit“ der Änderung (Buchst. b) ist ein unbestimmter Rechtsbegriff
    (`aenderungUnerheblich : Option Bool`). -/
def einseitigeVertragsaenderungArt11Abs1 (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (imVertragVorbehalten klarAufDauerhaftemDatentraeger : Bool)
    (aenderungUnerheblich : Option Bool) : Ergebnis :=
  mitRichtlinienUmsetzung stichtag umgesetzt <|
    if !imVertragVorbehalten || !klarAufDauerhaftemDatentraeger then .nein
    else match aenderungUnerheblich with
      | some true => .ja
      | some false => .nein
      | none => .offen

/-- Art. 11 Abs. 2 UAbs. 1 Buchst. b (i. V. m. Art. 10 Abs. 2): Hat der Reisende das Recht, den
    Pauschalreisevertrag ohne Zahlung einer Rücktrittsgebühr zu beenden?
    Auslöser sind:
    * erhebliche Änderung einer wesentlichen Eigenschaft der Reiseleistungen (Art. 5 Abs. 1
      UAbs. 1 Buchst. a),
    * Nichterfüllbarkeit akzeptierter besonderer Vorgaben des Reisenden (Art. 7 Abs. 2 Buchst. a)
      oder
    * Vorschlag einer Preiserhöhung um mehr als 8 % des Gesamtpreises (Art. 10 Abs. 2).
    Hinweis zu Art. 11 Abs. 3 Buchst. c: Die Folgen eines Schweigens des Reisenden innerhalb der
    vom Veranstalter gesetzten angemessenen Frist (z. B. Zustimmungsfiktion) kann nationales Recht
    regeln. -/
def kostenfreierRuecktrittBeiAenderungArt11Abs2 (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (erheblicheAenderungWesentlicherEigenschaft besondereVorgabeNichtErfuellbar : Bool)
    (gesamtpreisCent vorgeschlageneErhoehungCent : Nat)
    (innerhalbAngemessenerFrist : Bool) : Ergebnis :=
  mitRichtlinienUmsetzung stichtag umgesetzt <|
    let ausloeser :=
      erheblicheAenderungWesentlicherEigenschaft ||
      besondereVorgabeNichtErfuellbar ||
      preiserhoehungUeber8Prozent gesamtpreisCent vorgeschlageneErhoehungCent
    if !ausloeser || !innerhalbAngemessenerFrist then .nein
    else .ja

/-- Art. 12 Abs. 1: Recht des Reisenden zum jederzeitigen Rücktritt vor Beginn der Pauschalreise
    (gegen Zahlung einer angemessenen und vertretbaren Rücktrittsgebühr). -/
def ruecktrittReisenderArt12Abs1 (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (vorBeginnDerPauschalreise : Bool) : Ergebnis :=
  mitRichtlinienUmsetzung stichtag umgesetzt <|
    if !vorBeginnDerPauschalreise then .nein else .ja

/-- Art. 12 Abs. 2: Recht des Reisenden zum Rücktritt vor Reisebeginn **ohne Zahlung einer
    Rücktrittsgebühr** (bei Anspruch auf volle Erstattung, aber ohne zusätzliche Entschädigung).
    Das Vorliegen unvermeidbarer, außergewöhnlicher Umstände sowie die erhebliche Beeinträchtigung
    sind Einzelfallwertungen (`Option Bool`). -/
def kostenfreierRuecktrittUmstaendeArt12Abs2 (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (vorBeginnDerPauschalreise amBestimmungsortOderUnmittelbareNaehe : Bool)
    (unvermeidbareAussergewoehnlicheUmstaende erheblicheBeeintraechtigung : Option Bool) :
    Ergebnis :=
  mitRichtlinienUmsetzung stichtag umgesetzt <|
    if !vorBeginnDerPauschalreise || !amBestimmungsortOderUnmittelbareNaehe then .nein
    else match unvermeidbareAussergewoehnlicheUmstaende, erheblicheBeeintraechtigung with
      | some true, some true => .ja
      | some false, _ => .nein
      | _, some false => .nein
      | _, _ => .offen

/-- Art. 12 Abs. 3 Buchst. a Ziff. i bis iii: Gesetzliche Mindestvorlaufzeit (in Stunden) vor
    Beginn der Pauschalreise für den Veranstalterrücktritt wegen Nichterreichens der
    Mindestteilnehmerzahl, gestaffelt nach `reisedauerStunden` (Tage als 24-Stunden-Einheiten):
    * Reisen von mehr als 6 Tagen (`reisedauerStunden > 144`): spätestens 20 Tage (= 480 Stunden)
      vor Beginn;
    * Reisen zwischen 2 und 6 Tagen (`48 ≤ reisedauerStunden ≤ 144`): spätestens 7 Tage
      (= 168 Stunden) vor Beginn;
    * Reisen von weniger als 2 Tagen (`reisedauerStunden < 48`): spätestens 48 Stunden vor Beginn. -/
def mindestVorlaufStundenArt12Abs3 (reisedauerStunden : Nat) : Nat :=
  if reisedauerStunden > 144 then 20 * 24
  else if reisedauerStunden ≥ 48 then 7 * 24
  else 48

/-- Art. 12 Abs. 3 Buchst. a: Darf der Reiseveranstalter den Vertrag wegen Nichterreichens der
    Mindestteilnehmerzahl entschädigungslos (gegen volle Erstattung) beenden? -/
def veranstalterRuecktrittMindestteilnehmerArt12Abs3a (stichtag : DatumZahl)
    (umgesetzt : Option Bool) (mindestteilnehmerImVertragAngegeben innerhalbVertraglicherFrist : Bool)
    (angemeldeteTeilnehmer mindestteilnehmerzahl reisedauerStunden stundenVorBeginn : Nat) :
    Ergebnis :=
  mitRichtlinienUmsetzung stichtag umgesetzt <|
    if !mindestteilnehmerImVertragAngegeben || !innerhalbVertraglicherFrist then .nein
    else if angemeldeteTeilnehmer ≥ mindestteilnehmerzahl then .nein
    else if stundenVorBeginn < mindestVorlaufStundenArt12Abs3 reisedauerStunden then .nein
    else .ja

/-- Art. 12 Abs. 3 Buchst. b: Darf der Reiseveranstalter den Vertrag wegen Verhinderung durch
    unvermeidbare, außergewöhnliche Umstände entschädigungslos (gegen volle Erstattung) beenden? -/
def veranstalterRuecktrittUmstaendeArt12Abs3b (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (vorBeginnUnverzueglichInformiert : Bool)
    (verhinderungDurchUnvermeidbareUmstaende : Option Bool) : Ergebnis :=
  mitRichtlinienUmsetzung stichtag umgesetzt <|
    if !vorBeginnUnverzueglichInformiert then .nein
    else match verhinderungDurchUnvermeidbareUmstaende with
      | some true => .ja
      | some false => .nein
      | none => .offen

/-- Art. 11 Abs. 5 Satz 1 und Art. 12 Abs. 4 Satz 2: Ist die gesetzliche Höchstfrist von 14 Tagen
    nach Beendigung des Pauschalreisevertrags für die Erstattung gewahrt? (Unbeschadet des
    zusätzlichen Gebots der Unverzüglichkeit.) -/
def erstattungsfrist14TageGewahrt (tageSeitBeendigung : Nat) : Bool :=
  tageSeitBeendigung ≤ 14

/-- Art. 12 Abs. 5: Besteht bei einem außerhalb von Geschäftsräumen geschlossenen
    Pauschalreisevertrag ein 14-tägiges Widerrufsrecht ohne Angabe von Gründen?
    Da Art. 12 Abs. 5 eine mitgliedstaatliche Option („können die Mitgliedstaaten … bestimmen“)
    darstellt, hängt das Ergebnis zusätzlich an `mitgliedstaatSiehtWiderrufsrechtVor`.
    Fristbeginn und etwaige Verlängerung bei unterbliebener Belehrung nach nationalem Recht. -/
def widerrufsrechtAusserhalbGeschaeftsraeumenArt12Abs5 (stichtag : DatumZahl)
    (umgesetzt : Option Bool) (mitgliedstaatSiehtWiderrufsrechtVor : Option Bool)
    (ausserhalbGeschaeftsraeumen : Bool) (tageSeitFristbeginn : Nat) : Ergebnis :=
  mitRichtlinienUmsetzung stichtag umgesetzt <|
    if !ausserhalbGeschaeftsraeumen || tageSeitFristbeginn > 14 then .nein
    else match mitgliedstaatSiehtWiderrufsrechtVor with
      | some false => .nein
      | some true => .ja
      | none => .offen

-- Zweiseitige Schwellen- und Grenzsätze --

/-- Grenzen zur Vertragsübertragung (Art. 9 Abs. 1 und Abs. 2 Satz 3):
    * 7 Tage vor Beginn ist stets angemessen; 6 Tage ohne Einzelfallwertung bleibt `.offen`.
    * Kosten über den tatsächlichen Kosten sind unzulässig.
    * Altverträge vor dem 1. Juli 2018 und fehlende Umsetzung liefern `.offen`. -/
theorem vertragsuebertragung_grenzen :
    vertragsuebertragungArt9 20180701 (some true) true true 7 none = .ja ∧
    vertragsuebertragungArt9 20180701 (some true) true true 6 none = .offen ∧
    vertragsuebertragungArt9 20180701 (some true) true true 6 (some true) = .ja ∧
    vertragsuebertragungArt9 20180701 (some true) true true 6 (some false) = .nein ∧
    vertragsuebertragungArt9 20180701 (some true) false true 10 none = .nein ∧
    vertragsuebertragungArt9 20180701 (some true) true false 10 none = .nein ∧
    vertragsuebertragungArt9 20180630 (some true) true true 7 none = .offen ∧
    vertragsuebertragungArt9 20180701 (some false) true true 7 none = .offen ∧
    uebertragungskostenZulaessigArt9 5000 5000 (some true) = .ja ∧
    uebertragungskostenZulaessigArt9 5000 5001 (some true) = .nein ∧
    uebertragungskostenZulaessigArt9 5000 5000 none = .offen := by
  decide

/-- Zweiseitige Grenzen zu Art. 10 und Art. 11 Abs. 2:
    * 8-%-Preiserhöhungsgrenze (800/10000 = 8 % zulässig vs. 801/10000 und 900/10000 = 9 % lösen
      kostenfreies Rücktrittsrecht nach Art. 11 Abs. 2 aus).
    * 20-Tage-Frist nach Art. 10 Abs. 3 (19 vs. 20 Tage vor Reisebeginn).
    * Unzulässiger sonstiger Kostengrund und Preissenkungsanspruch nach Art. 10 Abs. 4. -/
theorem preisaenderung_8prozent_und_20tage_grenzen :
    einseitigePreiserhoehungZulaessigArt10 20180701 (some true) true true true
      .treibstoffOderEnergie true 20 10000 800 = .ja ∧
    einseitigePreiserhoehungZulaessigArt10 20180701 (some true) true true true
      .treibstoffOderEnergie true 20 10000 801 = .nein ∧
    einseitigePreiserhoehungZulaessigArt10 20180701 (some true) true true true
      .treibstoffOderEnergie true 20 10000 900 = .nein ∧
    einseitigePreiserhoehungZulaessigArt10 20180701 (some true) true true true
      .treibstoffOderEnergie true 19 10000 500 = .nein ∧
    einseitigePreiserhoehungZulaessigArt10 20180701 (some true) true true true
      .sonstigerGrund true 30 10000 500 = .nein ∧
    einseitigePreiserhoehungZulaessigArt10 20180630 (some true) true true true
      .treibstoffOderEnergie true 20 10000 800 = .offen ∧
    einseitigePreiserhoehungZulaessigArt10 20180701 (some false) true true true
      .treibstoffOderEnergie true 20 10000 800 = .offen ∧
    kostenfreierRuecktrittBeiAenderungArt11Abs2 20180701 (some true) false false 10000 800 true =
      .nein ∧
    kostenfreierRuecktrittBeiAenderungArt11Abs2 20180701 (some true) false false 10000 801 true =
      .ja ∧
    kostenfreierRuecktrittBeiAenderungArt11Abs2 20180701 (some true) false false 10000 900 true =
      .ja ∧
    preissenkungsAnspruchArt10Abs4 20180701 (some true) true true .wechselkurse = .ja ∧
    preissenkungsAnspruchArt10Abs4 20180701 (some true) false true .wechselkurse = .nein := by
  decide

/-- Zweiseitige Grenzen für alle drei Friststufen und Staffelübergänge des Veranstalterrücktritts
    wegen Mindestteilnehmerzahl in Stunden (Art. 12 Abs. 3 Buchst. a):
    * Reisedauer > 6 Tage (`145` h): `479` h (< 20 Tage) vs. `480` h (= 20 Tage).
    * Reisedauer 2–6 Tage (`144` h und `48` h): `167` h (< 7 Tage) vs. `168` h (= 7 Tage).
    * Reisedauer < 2 Tage (`47` h): `47` h vs. `48` h.
    * Teilnehmerzahl: `9 < 10` zulässig vs. `10 ≥ 10` unzulässig. -/
theorem veranstalter_ruecktritt_mindestteilnehmer_grenzen :
    veranstalterRuecktrittMindestteilnehmerArt12Abs3a 20180701 (some true) true true 9 10 145 479 =
      .nein ∧
    veranstalterRuecktrittMindestteilnehmerArt12Abs3a 20180701 (some true) true true 9 10 145 480 =
      .ja ∧
    veranstalterRuecktrittMindestteilnehmerArt12Abs3a 20180701 (some true) true true 9 10 144 167 =
      .nein ∧
    veranstalterRuecktrittMindestteilnehmerArt12Abs3a 20180701 (some true) true true 9 10 144 168 =
      .ja ∧
    veranstalterRuecktrittMindestteilnehmerArt12Abs3a 20180701 (some true) true true 9 10 48 167 =
      .nein ∧
    veranstalterRuecktrittMindestteilnehmerArt12Abs3a 20180701 (some true) true true 9 10 48 168 =
      .ja ∧
    veranstalterRuecktrittMindestteilnehmerArt12Abs3a 20180701 (some true) true true 9 10 47 47 =
      .nein ∧
    veranstalterRuecktrittMindestteilnehmerArt12Abs3a 20180701 (some true) true true 9 10 47 48 =
      .ja ∧
    veranstalterRuecktrittMindestteilnehmerArt12Abs3a 20180701 (some true) true true 10 10 145 500 =
      .nein := by
  decide

/-- Zweiseitige Fristgrenzen für die 14-Tage-Erstattungsfrist und die 14-Tage-Widerrufsfrist bei
    außerhalb von Geschäftsräumen geschlossenen Verträgen (Art. 11 Abs. 5, Art. 12 Abs. 4–5). -/
theorem erstattung_und_widerruf_grenzen :
    erstattungsfrist14TageGewahrt 14 = true ∧
    erstattungsfrist14TageGewahrt 15 = false ∧
    widerrufsrechtAusserhalbGeschaeftsraeumenArt12Abs5 20180701 (some true) (some true) true 14 =
      .ja ∧
    widerrufsrechtAusserhalbGeschaeftsraeumenArt12Abs5 20180701 (some true) (some true) true 15 =
      .nein ∧
    widerrufsrechtAusserhalbGeschaeftsraeumenArt12Abs5 20180630 (some true) (some true) true 14 =
      .offen ∧
    widerrufsrechtAusserhalbGeschaeftsraeumenArt12Abs5 20180701 (some false) (some true) true 14 =
      .offen := by
  decide

-- Definitionssätze zu Art. 11 Abs. 1 und Art. 12 Abs. 1, 2, 3 Buchst. b und 5 --

/-- Fallunterscheidungen zu einseitiger Vertragsänderung (Art. 11 Abs. 1), Rücktrittsrechten
    (Art. 12 Abs. 1, 2 und 3 Buchst. b) und mitgliedstaatlicher Widerrufsoption bei außerhalb von
    Geschäftsräumen geschlossenen Verträgen (Art. 12 Abs. 5). -/
theorem ruecktritt_und_widerruf_option_definition :
    einseitigeVertragsaenderungArt11Abs1 20180701 (some true) true true (some true) = .ja ∧
    einseitigeVertragsaenderungArt11Abs1 20180701 (some true) true true none = .offen ∧
    einseitigeVertragsaenderungArt11Abs1 20180701 (some true) true true (some false) = .nein ∧
    ruecktrittReisenderArt12Abs1 20180701 (some true) true = .ja ∧
    ruecktrittReisenderArt12Abs1 20180701 (some true) false = .nein ∧
    kostenfreierRuecktrittUmstaendeArt12Abs2 20180701 (some true) true true (some true) (some true) =
      .ja ∧
    kostenfreierRuecktrittUmstaendeArt12Abs2 20180701 (some true) true true (some true) none =
      .offen ∧
    kostenfreierRuecktrittUmstaendeArt12Abs2 20180701 (some true) true false (some true)
      (some true) = .nein ∧
    veranstalterRuecktrittUmstaendeArt12Abs3b 20180701 (some true) true (some true) = .ja ∧
    veranstalterRuecktrittUmstaendeArt12Abs3b 20180701 (some true) true none = .offen ∧
    veranstalterRuecktrittUmstaendeArt12Abs3b 20180701 (some true) false (some true) = .nein ∧
    widerrufsrechtAusserhalbGeschaeftsraeumenArt12Abs5 20180701 (some true) (some false) true 14 =
      .nein ∧
    widerrufsrechtAusserhalbGeschaeftsraeumenArt12Abs5 20180701 (some true) none true 14 =
      .offen ∧
    widerrufsrechtAusserhalbGeschaeftsraeumenArt12Abs5 20180701 (some true) (some true) false 14 =
      .nein := by
  decide

/-- Bei aktivem Umsetzungsrecht (Vertragsschluss ab dem 1. Juli 2018) ist jede Preiserhöhung
    innerhalb der 20-Tage-Sperrfrist vor Reisebeginn nach Art. 10 Abs. 3 unabhängig von ihrer Höhe
    unzulässig. -/
theorem preiserhoehung_sperrfrist_20_tage (stichtag : DatumZahl)
    (h : anwendungsStichtag ≤ stichtag)
    (v s b m : Bool) (g : Preisaenderungsgrund) (tage preis erh : Nat) (ht : tage < 20) :
    einseitigePreiserhoehungZulaessigArt10 stichtag (some true) v s b g m tage preis erh = .nein := by
  have hlt : ¬ stichtag < anwendungsStichtag := Nat.not_lt.mpr h
  unfold einseitigePreiserhoehungZulaessigArt10 mitRichtlinienUmsetzung richtlinienUmsetzungAktiv
  simp only [hlt, ↓reduceIte]
  by_cases h1 : (!v || !s || !b) = true
  · simp [h1]
  · by_cases h2 : (g == .sonstigerGrund) = true
    · simp [h1, h2]
    · simp [h1, h2, ht]

end EuLawLean.Pauschalreise
