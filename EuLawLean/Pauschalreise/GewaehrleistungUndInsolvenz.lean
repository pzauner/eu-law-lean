import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.Pauschalreise.BegriffeUndGeltung

/-!
# Pauschalreisen: Vertragswidrigkeit, Abhilfe, Schadenersatz, Insolvenzschutz und Unabdingbarkeit (Art. 13–14, 17, 19, 23 RL (EU) 2015/2302)

Fassung: Amtsblatt der EU L 326 vom 11. 12. 2015, S. 1 (`32015L2302`), derzeit geltende Fassung.

Richtliniencharakter (Art. 4, Art. 28 und Art. 31):
Die Art. 13–14, 17, 19 und 23 sind an die Mitgliedstaaten gerichtet (Art. 31) und seit dem
1. Juli 2018 über das nationale Umsetzungsrecht anwendbar (Art. 28 Abs. 2; in Deutschland z. B.
§§ 651i–651r, 651w, 651y BGB, in Österreich §§ 11–12, 15, 19 PRG). Im Verhältnis zwischen Privaten
entfalten sie erst über die nationale Umsetzung unmittelbare Wirkung (`umgesetzt : Option Bool`).
Einzelne Öffnungsklauseln erlaubt die Richtlinie ausdrücklich (etwa Mithaftung des
Reisevermittlers nach Art. 13 Abs. 1 UAbs. 2 oder völkerrechtliche Haftungsbeschränkungen nach
Art. 14 Abs. 4 Satz 2).

Modelliert:
* Art. 13 Abs. 1, 3, 4 und 6: Veranstalterhaftung für alle vertraglichen Reiseleistungen,
  Abhilfepflicht (Ausnahmen bei Unmöglichkeit oder unverhältnismäßigen Kosten), Selbstabhilfe
  samt Aufwendungsersatz (auch ohne Fristsetzung bei Verweigerung oder Dringlichkeit) sowie
  kostenfreies Rücktrittsrecht bei erheblichen Auswirkungen und ausbleibender Abhilfe.
* Art. 13 Abs. 7 und 8: Kostenübernahme für notwendige Unterbringung bei wegen unvermeidbarer,
  außergewöhnlicher Umstände unmöglicher Rückbeförderung für höchstens 3 Nächte pro Reisendem
  (Vorrang längerer Fristen nach Unions-Passagierrechten) sowie Entfall der 3-Nächte-Grenze bei
  schutzbedürftigen Personen (Mitteilung mindestens 48 Stunden vor Reisebeginn) und wenn der
  Beförderer sich nach Unionsrecht nicht auf unvermeidbare, außergewöhnliche Umstände berufen kann.
* Art. 14 Abs. 1 bis 4 und 6: Verschuldensunabhängige Preisminderung (Ausnahme nur bei Zurechnung
  zum Reisenden), Schadenersatz samt den drei Ausschlussgründen nach Abs. 3 (Reisender,
  unbeteiligter Dritter bei Unvorhersehbarkeit und Unvermeidbarkeit, unvermeidbare und
  außergewöhnliche Umstände), Grenzen vertraglicher Haftungsbeschränkungen (mindestens dreifacher
  Gesamtreisepreis, kein Personenschaden, kein Vorsatz oder Fahrlässigkeit) und
  Mindestverjährungsfrist von zwei Jahren (24 Monate).
* Art. 17 Abs. 1, 3 und 4: Umfassender Insolvenzschutz für Pauschalreisen (Erstattung aller
  Zahlungen und bei inbegriffener Beförderung Rückbeförderung, unabhängig von Wohnsitz, Abreise-
  oder Verkaufsort, auch bei Drittlandsveranstaltern mit Ausrichtung auf einen Mitgliedstaat).
* Art. 19 Abs. 1 bis 3: Eingeschränkter Insolvenzschutz bei verbundenen Reiseleistungen (nur vom
  Vermittler entgegengenommene Zahlungen bei dessen eigener Insolvenz; Rückbeförderung nur bei
  Beförderungsverantwortlichkeit des Vermittlers), vorvertragliche Informationspflicht (Abs. 2)
  und Sanktionsfolge bei Verletzung von Abs. 1 oder Abs. 2: Anwendung der Pauschalreiseregeln
  Art. 9, Art. 12 und Kapitel IV (Art. 13–16) nach Abs. 3.
* Art. 23 Abs. 1 bis 3: Zwingender, unabdingbarer Charakter der Richtlinie (keine Entbindung durch
  Selbstbezeichnung als bloßer Vermittler; Unverbindlichkeit von Verzichts-, Einschränkungs- oder
  Umgehungsvereinbarungen für den Reisenden).

Nicht modelliert:
* Unverzügliche Mängelanzeigepflicht des Reisenden (Art. 13 Abs. 2), Ersatzvorkehrungen und deren
  Ablehnung (Art. 13 Abs. 5), Kontaktaufnahme über den Reisevermittler (Art. 15) und
  Beistandspflicht in Schwierigkeiten (Art. 16).
* Anrechnung von Ansprüchen nach Passagierrechte-Verordnungen (VO (EG) Nr. 261/2004 usw.) und
  völkerrechtlichen Übereinkünften zur Vermeidung einer Überkompensation (Art. 14 Abs. 4 Satz 1–2
  und Abs. 5).
* Gegenseitige Anerkennung des Insolvenzschutzes und zentrale Kontaktstellen (Art. 18),
  Haftung des Reisevermittlers bei außerhalb des EWR niedergelassenem Veranstalter (Art. 20),
  Buchungsfehler (Art. 21), Regressansprüche (Art. 22) sowie Durchsetzung und Sanktionen
  (Art. 24–25).
-/

namespace EuLawLean.Pauschalreise

open EuLawLean

def art13_1 : Zitat := zitat "32015L2302" "Art. 13 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass der Reiseveranstalter für die Erbringung der in dem \
  Pauschalreisevertrag enthaltenen Reiseleistungen haftet, unabhängig davon, ob diese Leistungen \
  vom Reiseveranstalter oder anderen Erbringern von Reiseleistungen zu erbringen sind."

def art13_3 : Zitat := zitat "32015L2302" "Art. 13 Abs. 3"
  "Bei Vertragswidrigkeit einer Reiseleistung hilft der Reiseveranstalter dem Mangel ab, es sei \
  denn, dies ist"

def art13_3_a : Zitat := zitat "32015L2302" "Art. 13 Abs. 3"
  "unmöglich oder"

def art13_3_b : Zitat := zitat "32015L2302" "Art. 13 Abs. 3"
  "unter Berücksichtigung des Ausmaßes des Mangels und des Werts der betroffenen Reiseleistung mit \
  unverhältnismäßigen Kosten verbunden."

def art13_4 : Zitat := zitat "32015L2302" "Art. 13 Abs. 4"
  "Schafft der Reiseveranstalter unbeschadet der Ausnahmen nach Absatz 3 innerhalb einer vom \
  Reisenden festgesetzten angemessenen Frist keine Abhilfe für die Vertragswidrigkeit, so kann \
  dies der Reisende selbst tun und die Rückzahlung der erforderlichen Ausgaben verlangen. Eine \
  Fristsetzung durch den Reisenden ist nicht erforderlich, wenn der Reiseveranstalter sich \
  weigert, Abhilfe für die Vertragswidrigkeit zu schaffen, oder wenn unverzügliche Abhilfe \
  notwendig ist."

def art13_6 : Zitat := zitat "32015L2302" "Art. 13 Abs. 6"
  "Hat die Vertragswidrigkeit erhebliche Auswirkungen auf die Erbringung der vertraglichen \
  Pauschalreiseleistungen und hat der Reiseveranstalter es versäumt, innerhalb einer vom Reisenden \
  gesetzten angemessenen Frist Abhilfe zu schaffen, so kann der Reisende ohne Zahlung einer \
  Rücktrittsgebühr vom Pauschalreisevertrag zurücktreten und gegebenenfalls gemäß Artikel 14 eine \
  Preisminderung und/oder Schadenersatz verlangen."

def art13_7 : Zitat := zitat "32015L2302" "Art. 13 Abs. 7"
  "Ist die in dem Pauschalreisevertrag vereinbarte Rückbeförderung des Reisenden aufgrund \
  unvermeidbarer, außergewöhnlicher Umstände nicht möglich, so übernimmt der Reiseveranstalter \
  die Kosten für die notwendige Unterbringung, nach Möglichkeit in einer gleichwertigen Kategorie, \
  für einen Zeitraum von höchstens drei Nächten pro Reisendem. Sind in den Unionsvorschriften über \
  Passagierrechte für das die Rückbeförderung des Reisenden betreffende Beförderungsmittel längere \
  Zeiträume vorgesehen, so gelten diese Zeiträume."

def art13_8 : Zitat := zitat "32015L2302" "Art. 13 Abs. 8"
  "Die Kostenbeschränkung gemäß Absatz 7 des vorliegenden Artikels gilt nicht für Personen mit \
  eingeschränkter Mobilität im Sinne des Artikels 2 Buchstabe a der Verordnung (EG) Nr. 1107/2006 \
  und deren Begleitpersonen, Schwangere und unbegleitete Minderjährige sowie Personen, die \
  besondere medizinische Betreuung benötigen, sofern der Reiseveranstalter mindestens 48 Stunden \
  vor Beginn der Pauschalreise von ihren besonderen Bedürfnissen in Kenntnis gesetzt wurde. Zur \
  Beschränkung der Haftung nach Absatz 7 kann der Reiseveranstalter keine unvermeidbaren, \
  außergewöhnlichen Umstände geltend machen, wenn sich der betreffende Beförderer nach geltendem \
  Unionsrecht nicht auf solche Umstände berufen kann."

def art14_1 : Zitat := zitat "32015L2302" "Art. 14 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass der Reisende Anspruch auf eine angemessene \
  Preisminderung für jeden Zeitraum hat, in dem eine Vertragswidrigkeit vorlag, es sei denn, der \
  Reiseveranstalter belegt, dass die Vertragswidrigkeit dem Reisenden zuzurechnen ist."

def art14_2 : Zitat := zitat "32015L2302" "Art. 14 Abs. 2"
  "Der Reisende hat gegen den Reiseveranstalter Anspruch auf angemessenen Ersatz des Schadens, den \
  er infolge der Vertragswidrigkeit erlitten hat. Der Schadenersatz ist unverzüglich zu leisten."

def art14_3 : Zitat := zitat "32015L2302" "Art. 14 Abs. 3"
  "Der Reisende hat keinen Anspruch auf Schadenersatz, wenn der Reiseveranstalter nachweist, dass \
  die Vertragswidrigkeit"

def art14_3_a : Zitat := zitat "32015L2302" "Art. 14 Abs. 3"
  "dem Reisenden zuzurechnen ist,"

def art14_3_b : Zitat := zitat "32015L2302" "Art. 14 Abs. 3"
  "einem Dritten zuzurechnen ist, der an der Erbringung der in dem Pauschalreisevertrag \
  inbegriffenen Reiseleistungen nicht beteiligt ist, und die Vertragswidrigkeit weder vorhersehbar \
  noch vermeidbar war oder"

def art14_3_c : Zitat := zitat "32015L2302" "Art. 14 Abs. 3"
  "durch unvermeidbare, außergewöhnliche Umstände bedingt war."

def art14_4_satz3 : Zitat := zitat "32015L2302" "Art. 14 Abs. 4"
  "In anderen Fällen kann der vom Reiseveranstalter zu leistende Schadenersatz im \
  Pauschalreisevertrag eingeschränkt werden, sofern diese Einschränkung nicht für Personenschäden \
  oder vorsätzlich oder fahrlässig herbeigeführte Schäden gilt und nicht weniger beträgt als das \
  Dreifache des Gesamtreisepreises der Pauschalreise."

def art14_6 : Zitat := zitat "32015L2302" "Art. 14 Abs. 6"
  "Die Verjährungsfrist für Ansprüche nach diesem Artikel darf nicht weniger als zwei Jahre \
  betragen."

def art17_1 : Zitat := zitat "32015L2302" "Art. 17 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass in ihrem Hoheitsgebiet niedergelassene \
  Reiseveranstalter Sicherheit für die Erstattung aller von Reisenden oder in deren Namen \
  geleisteten Zahlungen leisten, sofern die betreffenden Leistungen infolge der Insolvenz des \
  Reiseveranstalters nicht erbracht werden. Soweit die Beförderung von Personen im \
  Pauschalreisevertrag inbegriffen ist, leisten die Reiseveranstalter auch Sicherheit für die \
  Rückbeförderung der Reisenden."

def art17_1_uabs2 : Zitat := zitat "32015L2302" "Art. 17 Abs. 1"
  "Reiseveranstalter, die nicht in einem Mitgliedstaat niedergelassen sind und die in einem \
  Mitgliedstaat Pauschalreisen verkaufen oder zum Verkauf anbieten oder in irgendeiner Weise \
  solche Tätigkeiten auf einen Mitgliedstaat ausrichten, sind verpflichtet, nach dem Recht dieses \
  Mitgliedstaats Sicherheit zu leisten."

def art17_3 : Zitat := zitat "32015L2302" "Art. 17 Abs. 3"
  "Die Insolvenzabsicherung eines Veranstalters kommt Reisenden ungeachtet ihres Wohnsitzes, des \
  Orts der Abreise oder des Verkaufsorts der Pauschalreise und unabhängig von dem Mitgliedstaat, \
  in dem die Einrichtung, die für die Insolvenzabsicherung zuständig ist, ansässig ist, zugute."

def art19_1 : Zitat := zitat "32015L2302" "Art. 19 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass Unternehmer, die verbundene Reiseleistungen \
  vermitteln, Sicherheit für die Erstattung aller Zahlungen bieten, die sie von Reisenden \
  erhalten, soweit eine Reiseleistung, die Teil von verbundenen Reiseleistungen ist, infolge ihrer \
  Insolvenz nicht erbracht wird. Ist ein solcher Unternehmer für die Beförderung von Personen \
  verantwortlich, so deckt die Sicherheit auch die Rückbeförderung des Reisenden ab."

def art19_2 : Zitat := zitat "32015L2302" "Art. 19 Abs. 2"
  "Bevor der Reisende durch einen Vertrag, der zum Zustandekommen verbundener Reiseleistungen \
  führt, oder ein entsprechendes Vertragsangebot gebunden ist, informiert ihn der Unternehmer, der \
  verbundene Reiseleistungen vermittelt, auch wenn er nicht in einem Mitgliedstaat niedergelassen \
  ist, solche Tätigkeiten jedoch auf einen Mitgliedstaat ausrichtet, klar, verständlich und \
  deutlich darüber, dass"

def art19_3 : Zitat := zitat "32015L2302" "Art. 19 Abs. 3"
  "Für den Fall, dass ein Unternehmer, der verbundene Reiseleistungen vermittelt, die in den \
  Absätzen 1 und 2 des vorliegenden Artikels angeführten Anforderungen nicht erfüllt, gelten die \
  Rechte und Pflichten gemäß den Artikeln 9 und 12 sowie Kapitel IV im Hinblick auf die in \
  verbundenen Reiseleistungen inbegriffenen Reiseleistungen."

def art23_1 : Zitat := zitat "32015L2302" "Art. 23 Abs. 1"
  "Die Erklärung eines Veranstalters einer Pauschalreise oder eines Unternehmers, der verbundene \
  Reiseleistungen vermittelt, dass er ausschließlich als Erbringer einer Reiseleistung, als \
  Vermittler oder in anderer Eigenschaft handelt oder dass eine Pauschalreise oder verbundene \
  Reiseleistungen keine Pauschalreise bzw. keine verbundenen Reiseleistungen darstellt, entbindet \
  diesen Reiseveranstalter oder Unternehmer nicht von den Pflichten, die ihm aus dieser Richtlinie \
  obliegen."

def art23_2 : Zitat := zitat "32015L2302" "Art. 23 Abs. 2"
  "Reisende dürfen nicht auf die Rechte verzichten, die ihnen aus den nationalen Maßnahmen zur \
  Umsetzung dieser Richtlinie zustehen."

def art23_3 : Zitat := zitat "32015L2302" "Art. 23 Abs. 3"
  "Vertragliche Vereinbarungen oder Erklärungen des Reisenden, die einen Verzicht auf die sich \
  aus dieser Richtlinie ergebenden Rechte oder deren Einschränkung unmittelbar oder mittelbar \
  bewirken oder die darauf gerichtet sind, die Anwendung dieser Richtlinie zu umgehen, sind für \
  den Reisenden nicht bindend."

/-- Art. 13 Abs. 1 und 3: Ist der Reiseveranstalter verpflichtet, einer Vertragswidrigkeit
    abzuhelfen? Ausgeschlossen nur bei Unmöglichkeit (Buchst. a) oder unverhältnismäßigen Kosten
    (Buchst. b; in diesen Fällen gilt Art. 14). -/
def abhilfepflichtArt13Abs3 (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (vertragswidrigkeitVorliegt abhilfeUnmoeglich unverhaeltnismaessigeKosten : Bool) : Ergebnis :=
  if !vertragswidrigkeitVorliegt || abhilfeUnmoeglich || unverhaeltnismaessigeKosten then .nein
  else richtlinienUmsetzungAktiv stichtag umgesetzt

/-- Art. 13 Abs. 4: Kann der Reisende selbst Abhilfe schaffen und die Rückzahlung der erforderlichen
    Ausgaben verlangen?
    * Steht unter dem Vorbehalt „unbeschadet der Ausnahmen nach Absatz 3“ (bei Unmöglichkeit oder
      unverhältnismäßigen Kosten greift kein Selbstabhilferecht).
    * Eine Fristsetzung ist entbehrlich, wenn der Veranstalter die Abhilfe verweigert oder
      unverzügliche Abhilfe notwendig ist. -/
def selbstabhilfeArt13Abs4 (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (vertragswidrigkeitVorliegt abhilfeAusgenommenNachAbs3
      angemesseneFristAbgelaufen veranstalterVerweigertAbhilfe
      unverzueglicheAbhilfeNotwendig : Bool) : Ergebnis :=
  if !vertragswidrigkeitVorliegt || abhilfeAusgenommenNachAbs3 then .nein
  else if angemesseneFristAbgelaufen || veranstalterVerweigertAbhilfe ||
      unverzueglicheAbhilfeNotwendig then
    richtlinienUmsetzungAktiv stichtag umgesetzt
  else .nein

/-- Art. 13 Abs. 6: Kann der Reisende wegen einer Vertragswidrigkeit ohne Zahlung einer
    Rücktrittsgebühr vom Pauschalreisevertrag zurücktreten?
    Die „erheblichen Auswirkungen“ auf die Erbringung der Pauschalreiseleistungen sind eine
    Einzelfallwertung (`Option Bool`). -/
def ruecktrittBeiVertragswidrigkeitArt13Abs6 (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (vertragswidrigkeitVorliegt angemesseneFristVerstrichen : Bool)
    (erheblicheAuswirkungen : Option Bool) : Ergebnis :=
  if !vertragswidrigkeitVorliegt || !angemesseneFristVerstrichen then .nein
  else match erheblicheAuswirkungen with
    | some true => richtlinienUmsetzungAktiv stichtag umgesetzt
    | some false => .nein
    | none =>
      match richtlinienUmsetzungAktiv stichtag umgesetzt with
      | .nein => .nein
      | _ => .offen

/-- Art. 13 Abs. 7 und 8: Greift die 3-Nächte-Kostenbeschränkung bei aufgrund unvermeidbarer,
    außergewöhnlicher Umstände unmöglicher Rückbeförderung, oder entfällt sie nach Abs. 8?
    Entfall nach Abs. 8 in zwei Fällen:
    1. Schutzbedürftige Personengruppe (eingeschränkte Mobilität samt Begleitperson, Schwangere,
       unbegleitete Minderjährige, besonderer medizinischer Betreuungsbedarf) **und** Mitteilung
       an den Reiseveranstalter mindestens 48 Stunden vor Reisebeginn (`≥ 48`).
    2. Der betreffende Beförderer darf sich nach geltendem Unionsrecht nicht auf unvermeidbare,
       außergewöhnliche Umstände berufen (`befoerdererDarfSichBerufen = false`). -/
def dreiNaechteGrenzeAnwendbarArt13Abs8 (befoerdererDarfSichBerufen : Bool)
    (besondererSchutzbedarf : Bool) (mitteilungStundenVorBeginn : Nat) : Bool :=
  befoerdererDarfSichBerufen && !(besondererSchutzbedarf && mitteilungStundenVorBeginn ≥ 48)

/-- Art. 13 Abs. 7 und 8: Muss der Reiseveranstalter bei aufgrund unvermeidbarer, außergewöhnlicher
    Umstände unmöglicher Rückbeförderung die Kosten der notwendigen Unterbringung für
    `beantragteNaechte` Nächte übernehmen?
    * Standardgrenze: höchstens 3 Nächte pro Reisendem (Abs. 7 Satz 1).
    * Längere Zeiträume nach Unions-Passagierrechten gehen vor (`passagierrechteNaechte`, Abs. 7
      Satz 2).
    * Entfällt die Kostenbeschränkung nach Abs. 8, besteht keine 3-Nächte-Obergrenze. -/
def unterbringungBeiRueckbefoerderungsausfallArt13Abs7 (stichtag : DatumZahl)
    (umgesetzt : Option Bool) (rueckbefoerderungUnmoeglichWegenUmstaenden : Bool)
    (befoerdererDarfSichBerufen besondererSchutzbedarf : Bool)
    (mitteilungStundenVorBeginn : Nat) (passagierrechteNaechte : Option Nat)
    (beantragteNaechte : Nat) : Ergebnis :=
  if !rueckbefoerderungUnmoeglichWegenUmstaenden then .nein
  else if !dreiNaechteGrenzeAnwendbarArt13Abs8 befoerdererDarfSichBerufen
      besondererSchutzbedarf mitteilungStundenVorBeginn then
    richtlinienUmsetzungAktiv stichtag umgesetzt
  else
    let hoechstNaechte := match passagierrechteNaechte with
      | some n => Nat.max 3 n
      | none => 3
    if beantragteNaechte ≤ hoechstNaechte then
      richtlinienUmsetzungAktiv stichtag umgesetzt
    else .nein

/-- Art. 14 Abs. 1: Besteht Anspruch auf eine angemessene Preisminderung für den Zeitraum einer
    Vertragswidrigkeit?
    Ausgeschlossen **nur**, wenn der Reiseveranstalter belegt, dass die Vertragswidrigkeit dem
    Reisenden zuzurechnen ist (unvermeidbare, außergewöhnliche Umstände schließen die
    Preisminderung gerade nicht aus). -/
def preisminderungArt14Abs1 (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (vertragswidrigkeitVorlag demReisendenZuzurechnen : Bool) : Ergebnis :=
  if !vertragswidrigkeitVorlag || demReisendenZuzurechnen then .nein
  else richtlinienUmsetzungAktiv stichtag umgesetzt

/-- Art. 14 Abs. 2 und 3: Besteht Anspruch auf Schadenersatz infolge einer Vertragswidrigkeit?
    Ausgeschlossen bei Nachweis durch den Veranstalter, dass die Vertragswidrigkeit
    * dem Reisenden zuzurechnen ist (Abs. 3 Buchst. a),
    * einem unbeteiligten Dritten zuzurechnen und weder vorhersehbar noch vermeidbar war (Buchst. b)
      oder
    * durch unvermeidbare, außergewöhnliche Umstände bedingt war (Buchst. c). -/
def schadenersatzArt14Abs2Und3 (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (vertragswidrigkeitVorlag schadenErlitten
      demReisendenZuzurechnen
      unbeteiligterDritterUnvorhersehbarUnvermeidbar
      unvermeidbareAussergewoehnlicheUmstaende : Bool) : Ergebnis :=
  if !vertragswidrigkeitVorlag || !schadenErlitten then .nein
  else if demReisendenZuzurechnen || unbeteiligterDritterUnvorhersehbarUnvermeidbar ||
      unvermeidbareAussergewoehnlicheUmstaende then .nein
  else richtlinienUmsetzungAktiv stichtag umgesetzt

/-- Art. 14 Abs. 4 Satz 3: Ist eine vertragliche Einschränkung des vom Reiseveranstalter zu
    leistenden Schadenersatzes (außerhalb völkerrechtlicher Übereinkünfte nach Satz 1–2) zulässig?
    Sie darf weder für Personenschäden noch für vorsätzlich oder fahrlässig herbeigeführte Schäden
    gelten und das Dreifache des Gesamtreisepreises nicht unterschreiten. -/
def haftungsbeschraenkungZulaessigArt14Abs4 (personenschaden vorsatzOderFahrlaessigkeit : Bool)
    (gesamtpreisCent haftungsgrenzeCent : Nat) : Bool :=
  !personenschaden && !vorsatzOderFahrlaessigkeit && haftungsgrenzeCent ≥ gesamtpreisCent * 3

/-- Art. 14 Abs. 6: Erfüllt eine nationale Verjährungsfrist (in Monaten) für Ansprüche nach Art. 14
    die unionsrechtliche Mindestdauer von zwei Jahren (24 Monaten)? -/
def verjaehrungsfristZulaessigArt14Abs6 (monate : Nat) : Bool :=
  monate ≥ 24

/-- Art. 17 Abs. 1 und 3: Besteht für den Reisenden bei Insolvenz des Reiseveranstalters
    Insolvenzschutz für die Erstattung gezahlter Beträge?
    Gilt unabhängig von Wohnsitz, Abreiseort und Verkaufsort (Abs. 3) sowie für Veranstalter aus
    Drittstaaten, die ihre Tätigkeit auf einen Mitgliedstaat ausrichten (Abs. 1 UAbs. 2). -/
def insolvenzschutzPauschalreiseArt17 (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (inMitgliedstaatNiedergelassenOderAusgerichtet
      insolvenzDesVeranstalters leistungenNichtErbracht : Bool) : Ergebnis :=
  if !inMitgliedstaatNiedergelassenOderAusgerichtet || !insolvenzDesVeranstalters ||
      !leistungenNichtErbracht then .nein
  else richtlinienUmsetzungAktiv stichtag umgesetzt

/-- Art. 17 Abs. 1 Satz 2: Deckt die Insolvenzsicherheit des Reiseveranstalters auch die
    Rückbeförderung des Reisenden ab? (Ja, sofern die Personenbeförderung im Pauschalreisevertrag
    inbegriffen ist.) -/
def rueckbefoerderungInsolvenzPauschalreiseArt17 (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (inMitgliedstaatNiedergelassenOderAusgerichtet
      insolvenzDesVeranstalters befoerderungInbegriffen : Bool) : Ergebnis :=
  if !inMitgliedstaatNiedergelassenOderAusgerichtet || !insolvenzDesVeranstalters ||
      !befoerderungInbegriffen then .nein
  else richtlinienUmsetzungAktiv stichtag umgesetzt

/-- Art. 19 Abs. 1: Besteht bei verbundenen Reiseleistungen Insolvenzschutz für Zahlungserstattung?
    Anders als bei der Pauschalreise (Art. 17) schützt Art. 19 Abs. 1 **nur** Zahlungen, die der
    Vermittler verbundener Reiseleistungen selbst erhalten hat, und **nur** gegen dessen eigene
    Insolvenz (nicht gegen die Insolvenz eines Dritt-Leistungserbringers). -/
def insolvenzschutzVRLArt19Abs1 (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (inMitgliedstaatNiedergelassenOderAusgerichtet
      zahlungAnVermittlerGeleistet insolvenzDesVermittlers leistungNichtErbracht : Bool) :
    Ergebnis :=
  if !inMitgliedstaatNiedergelassenOderAusgerichtet || !zahlungAnVermittlerGeleistet ||
      !insolvenzDesVermittlers || !leistungNichtErbracht then .nein
  else richtlinienUmsetzungAktiv stichtag umgesetzt

/-- Art. 19 Abs. 1 Satz 2: Deckt der Insolvenzschutz bei verbundenen Reiseleistungen auch die
    Rückbeförderung ab? (Nur, wenn der Vermittler selbst für die Personenbeförderung
    verantwortlich ist.) -/
def rueckbefoerderungInsolvenzVRLArt19Abs1 (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (inMitgliedstaatNiedergelassenOderAusgerichtet
      vermittlerFuerBefoerderungVerantwortlich insolvenzDesVermittlers : Bool) : Ergebnis :=
  if !inMitgliedstaatNiedergelassenOderAusgerichtet ||
      !vermittlerFuerBefoerderungVerantwortlich || !insolvenzDesVermittlers then .nein
  else richtlinienUmsetzungAktiv stichtag umgesetzt

/-- Art. 19 Abs. 3 (Sanktionsfolge bei Pflichtverstoß im VRL-Regime):
    Erfüllt der Unternehmer, der verbundene Reiseleistungen vermittelt, die Anforderungen an den
    Insolvenzschutz (Abs. 1) **oder** die vorvertragliche Informationspflicht (Abs. 2) nicht,
    gelten zugunsten des Reisenden die Pauschalreise-Vorschriften der Art. 9 (Vertragsübertragung),
    Art. 12 (Rücktritt vor Reisebeginn) und Kapitel IV (Art. 13–16: Gewährleistung, Abhilfe,
    Preisminderung, Schadenersatz, Beistand). -/
def pauschalreiseRegelnBeiVRLVerstossArt19Abs3 (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (insolvenzschutzNachAbs1Erfuellt informationspflichtNachAbs2Erfuellt : Bool) : Ergebnis :=
  if insolvenzschutzNachAbs1Erfuellt && informationspflichtNachAbs2Erfuellt then .nein
  else richtlinienUmsetzungAktiv stichtag umgesetzt

/-- Art. 23 Abs. 1: Entbindet eine einseitige Erklärung des Reiseveranstalters oder
    VRL-Vermittlers (etwa er handle nur als Vermittler oder es liege keine Pauschalreise vor) von
    den Pflichten nach der Richtlinie? -/
def selbstbezeichnungEntbindetArt23Abs1 (stichtag : DatumZahl) (umgesetzt : Option Bool) :
    Ergebnis :=
  match richtlinienUmsetzungAktiv stichtag umgesetzt with
  | .ja => .nein
  | _ => .offen

/-- Art. 23 Abs. 2 und 3: Ist eine vertragliche Vereinbarung oder Erklärung des Reisenden, die
    einen Verzicht auf die Richtlinienrechte, deren Einschränkung oder eine Umgehung bewirkt, für
    den Reisenden bindend?
    * Bei Verzicht, Einschränkung oder Umgehung unter aktivem Umsetzungsrecht: nicht bindend
      (`.nein`).
    * Bei fehlender Beeinträchtigung (z. B. günstigere Bedingungen) richtet sich die Bindung nach
      allgemeinem nationalem Vertragsrecht (`.offen`, vgl. Art. 2 Abs. 3). -/
def vertragsklauselBindendArt23Abs3 (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (verzichtEinschraenkungOderUmgehung : Bool) : Ergebnis :=
  if !verzichtEinschraenkungOderUmgehung then .offen
  else match richtlinienUmsetzungAktiv stichtag umgesetzt with
    | .ja => .nein
    | _ => .offen

-- Zweiseitige Schwellen- und Grenzsätze --

/-- Abhilfe, Selbstabhilfe und Rücktritt bei Vertragswidrigkeit (Art. 13 Abs. 3, 4 und 6). -/
theorem abhilfe_und_selbstabhilfe_faelle :
    abhilfepflichtArt13Abs3 20180701 (some true) true false false = .ja ∧
    abhilfepflichtArt13Abs3 20180701 (some true) true true false = .nein ∧
    abhilfepflichtArt13Abs3 20180701 (some true) true false true = .nein ∧
    selbstabhilfeArt13Abs4 20180701 (some true) true false true false false = .ja ∧
    selbstabhilfeArt13Abs4 20180701 (some true) true false false true false = .ja ∧
    selbstabhilfeArt13Abs4 20180701 (some true) true false false false true = .ja ∧
    selbstabhilfeArt13Abs4 20180701 (some true) true false false false false = .nein ∧
    selbstabhilfeArt13Abs4 20180701 (some true) true true true false false = .nein ∧
    ruecktrittBeiVertragswidrigkeitArt13Abs6 20180701 (some true) true true (some true) = .ja ∧
    ruecktrittBeiVertragswidrigkeitArt13Abs6 20180701 (some true) true true none = .offen ∧
    ruecktrittBeiVertragswidrigkeitArt13Abs6 20180701 (some true) true true (some false) = .nein := by
  decide

/-- Zweiseitige Grenzen der 3-Nächte-Unterbringungsgrenze und ihrer Ausnahmen (Art. 13 Abs. 7–8):
    * Regelfall: 3 Nächte gedeckt vs. 4 Nächte nicht gedeckt.
    * Schutzbedürftige Personen: 47 Stunden Vorabmitteilung (Grenze gilt → 4 Nächte `.nein`) vs.
      48 Stunden Vorabmitteilung (Grenze entfällt → 4 Nächte `.ja`).
    * Beförderer darf sich nicht auf unvermeidbare Umstände berufen: 5 Nächte `.ja`.
    * Längere Passagierrechte-Frist (z. B. 5 Nächte): 5 Nächte `.ja` vs. 6 Nächte `.nein`. -/
theorem drei_naechte_unterbringung_grenzen :
    unterbringungBeiRueckbefoerderungsausfallArt13Abs7 20180701 (some true)
      true true false 0 none 3 = .ja ∧
    unterbringungBeiRueckbefoerderungsausfallArt13Abs7 20180701 (some true)
      true true false 0 none 4 = .nein ∧
    unterbringungBeiRueckbefoerderungsausfallArt13Abs7 20180701 (some true)
      true true true 47 none 4 = .nein ∧
    unterbringungBeiRueckbefoerderungsausfallArt13Abs7 20180701 (some true)
      true true true 48 none 4 = .ja ∧
    unterbringungBeiRueckbefoerderungsausfallArt13Abs7 20180701 (some true)
      true false false 0 none 5 = .ja ∧
    unterbringungBeiRueckbefoerderungsausfallArt13Abs7 20180701 (some true)
      true true false 0 (some 5) 5 = .ja ∧
    unterbringungBeiRueckbefoerderungsausfallArt13Abs7 20180701 (some true)
      true true false 0 (some 5) 6 = .nein := by
  decide

/-- Kontrast zwischen Preisminderung (Art. 14 Abs. 1) und Schadenersatz (Art. 14 Abs. 2–3) sowie
    Grenzen für Haftungsbeschränkung (3-facher Reisepreis) und Verjährung (24 Monate):
    * Bei unvermeidbaren, außergewöhnlichen Umständen besteht Anspruch auf Preisminderung, aber
      kein Anspruch auf Schadenersatz.
    * 299 999 Cent vs. 300 000 Cent bei 100 000 Cent Reisepreis; 23 vs. 24 Monate Verjährung. -/
theorem minderung_schadenersatz_und_grenzen_art14 :
    preisminderungArt14Abs1 20180701 (some true) true false = .ja ∧
    preisminderungArt14Abs1 20180701 (some true) true true = .nein ∧
    schadenersatzArt14Abs2Und3 20180701 (some true) true true false false false = .ja ∧
    schadenersatzArt14Abs2Und3 20180701 (some true) true true true false false = .nein ∧
    schadenersatzArt14Abs2Und3 20180701 (some true) true true false true false = .nein ∧
    schadenersatzArt14Abs2Und3 20180701 (some true) true true false false true = .nein ∧
    haftungsbeschraenkungZulaessigArt14Abs4 false false 100000 299999 = false ∧
    haftungsbeschraenkungZulaessigArt14Abs4 false false 100000 300000 = true ∧
    haftungsbeschraenkungZulaessigArt14Abs4 true false 100000 500000 = false ∧
    haftungsbeschraenkungZulaessigArt14Abs4 false true 100000 500000 = false ∧
    verjaehrungsfristZulaessigArt14Abs6 23 = false ∧
    verjaehrungsfristZulaessigArt14Abs6 24 = true := by
  decide

/-- Insolvenzschutz bei Pauschalreisen (Art. 17) vs. verbundenen Reiseleistungen (Art. 19),
    einschließlich der Sanktionsfalle des Art. 19 Abs. 3 bei fehlender Vorabinformation oder
    fehlendem Insolvenzschutz sowie Unabdingbarkeit nach Art. 23. -/
theorem insolvenzschutz_vrl_falle_und_art23 :
    insolvenzschutzPauschalreiseArt17 20180701 (some true) true true true = .ja ∧
    rueckbefoerderungInsolvenzPauschalreiseArt17 20180701 (some true) true true true = .ja ∧
    rueckbefoerderungInsolvenzPauschalreiseArt17 20180701 (some true) true true false = .nein ∧
    insolvenzschutzVRLArt19Abs1 20180701 (some true) true true true true = .ja ∧
    insolvenzschutzVRLArt19Abs1 20180701 (some true) true false true true = .nein ∧
    insolvenzschutzVRLArt19Abs1 20180701 (some true) true true false true = .nein ∧
    rueckbefoerderungInsolvenzVRLArt19Abs1 20180701 (some true) true true true = .ja ∧
    rueckbefoerderungInsolvenzVRLArt19Abs1 20180701 (some true) true false true = .nein ∧
    pauschalreiseRegelnBeiVRLVerstossArt19Abs3 20180701 (some true) true true = .nein ∧
    pauschalreiseRegelnBeiVRLVerstossArt19Abs3 20180701 (some true) true false = .ja ∧
    pauschalreiseRegelnBeiVRLVerstossArt19Abs3 20180701 (some true) false true = .ja ∧
    pauschalreiseRegelnBeiVRLVerstossArt19Abs3 20180701 (some true) false false = .ja ∧
    selbstbezeichnungEntbindetArt23Abs1 20180701 (some true) = .nein ∧
    vertragsklauselBindendArt23Abs3 20180701 (some true) true = .nein ∧
    vertragsklauselBindendArt23Abs3 20180701 (some true) false = .offen := by
  decide

/-- Unterlässt ein Vermittler verbundener Reiseleistungen seine Informationspflicht nach
    Art. 19 Abs. 2, gelten bei aktivem Umsetzungsrecht stets die Pauschalreiseregeln (Art. 9, 12
    und Kapitel IV), selbst wenn der Insolvenzschutz nach Art. 19 Abs. 1 vorhanden war. -/
theorem vrl_ohne_info_loest_pauschalreiseregeln_aus (stichtag : DatumZahl)
    (insolvenzVorhanden : Bool) (h : anwendungsStichtag ≤ stichtag) :
    pauschalreiseRegelnBeiVRLVerstossArt19Abs3 stichtag (some true) insolvenzVorhanden false =
      .ja := by
  have hlt : ¬ stichtag < anwendungsStichtag := Nat.not_lt.mpr h
  simp [pauschalreiseRegelnBeiVRLVerstossArt19Abs3, richtlinienUmsetzungAktiv, hlt]

end EuLawLean.Pauschalreise
