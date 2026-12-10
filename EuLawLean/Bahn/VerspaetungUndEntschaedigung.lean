import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.Bahn.GeltungUndDurchgang

/-!
# Bahnfahrgastrechte: Erstattung, Weiterreise, 100-Minuten-Regel und Entschädigung (Art. 18, 19 VO (EU) 2021/782)

Fassung: Amtsblatt der EU L 172 vom 17. 5. 2021, S. 1 (`32021R0782`, Neufassung).

Modelliert:
* Art. 18 Abs. 1, 2, 3 und 5: Auslösung des Wahlrechts (Erstattung, Fortsetzung/Weiterreise bei
  nächster Gelegenheit oder zu einem späteren Zeitpunkt) bei vernünftigerweise zu erwartender
  Zielverspätung von mindestens 60 Minuten; Verbot der Klassenherabstufung außer als einziger
  Beförderungsmöglichkeit (Abs. 2 Satz 4); **100-Minuten-Selbsthilferecht** (Abs. 3 UAbs. 2) mit
  ausdrücklicher Lesarten-Trennung (`Lesart100Minuten`), Begrenzung auf öffentliche
  Verkehrsdienste mit Eisenbahn, Reisebus oder Bus sowie Prüfung der unbestimmten Rechtsbegriffe
  „notwendige, angemessene und zumutbare Kosten“ (`Ergebnis.offen`); 30-Tage-Erstattungsfrist und
  Gutschein-Einwilligungserfordernis (Abs. 5).
* Art. 19 Abs. 1, 2, 3, 4, 7, 8, 9 und 10 (sowie ErwG 37): Mindestentschädigung von 25 % bei
  60 bis 119 Minuten und 50 % ab 120 Minuten Verspätung (ohne Erstattung nach Art. 18);
  Zeitfahrkarten-Regime (Abs. 2: Abs. 1 gilt, wiederholte Verspätungen nach den
  Entschädigungsbedingungen des Unternehmens → `Ergebnis.offen`); Berechnungsgrundlage bei
  Einzelfahrkarte, Hin- und Rückfahrkarte mit und ohne ausgewiesene Teilstreckenpreise
  (**Halbierungsregel**, Abs. 3) sowie sonstigen Mehrstreckenverträgen; Herausrechnung nachweislich
  außerhalb der Union eingetretener Verspätungen (Abs. 4); 1-Monats-Zahlungsfrist und Geldwahlrecht
  (Abs. 7); **4-EUR-Mindestbetrag** (höchstens 400 Cent pro Fahrkarte, Abs. 8); Ausschluss bei
  Vorabinformation vor Kauf oder Ankunftsverspätung unter 60 Minuten nach Weiterreise (Abs. 9);
  Befreiungstatbestände bei außergewöhnlichen Umständen, Fahrgastverschulden und Drittverhalten
  samt ausdrücklicher Gegenausnahme für **Streiks des eigenen Personals**, andere Unternehmen auf
  derselben Infrastruktur sowie Infrastruktur- und Bahnhofsbetreiber (Abs. 10 UAbs. 1 und 2).

Nicht modelliert:
* Haftung für weitere Schäden nach Anhang I Titel IV Kapitel II (Art. 17 i. V. m. Art. 32 CIV) und
  weitergehende nationale Rechts- und Verwaltungsvorschriften für die Weiterreise mit geänderter
  Streckenführung (Art. 18 Abs. 3 UAbs. 3, z. B. Taxikostenerstattung nach nationalem Recht).
* Barrierefreie alternative Dienste für PRM bei Weiterreise mit geänderter Streckenführung
  (Art. 18 Abs. 4) sowie das einheitliche EU-Antragsformular und verpflichtende Kommunikationswege
  (Art. 18 Abs. 5 Satz 2, Abs. 6 und 7; Art. 19 Abs. 5 und 6).
* Konkrete Berechnungskriterien in den Entschädigungsbedingungen einzelner Eisenbahnunternehmen für
  Zeitfahrkarten und für das optionale Zusammenrechnen wiederholter Verspätungen unter 60 Minuten
  (Art. 19 Abs. 2 Sätze 2 bis 4).
* Künftige EuGH-Auslegung der Abgrenzung von „extremen Witterungsbedingungen“ gegenüber normalen
  jahreszeitlichen Witterungsbedingungen (ErwG 37) sowie von Streiks außenstehender Dritter, die
  nicht unter Art. 19 Abs. 10 UAbs. 2 fallen.
-/

namespace EuLawLean.Bahn

open EuLawLean

-- Wörtliche Zitate --

def art18_1 : Zitat := zitat "32021R0782" "Art. 18 Abs. 1"
  "Muss entweder bei der Abfahrt oder im Falle eines verpassten Anschlusses oder eines Zugausfalls \
  vernünftigerweise davon ausgegangen werden, dass bei Ankunft am Zielort gemäß \
  Beförderungsvertrag die Verspätung 60 Minuten oder mehr betragen wird, so bietet das \
  Eisenbahnunternehmen, das den verspäteten oder ausfallenden Dienst betreibt, dem Fahrgast \
  unverzüglich an, sich für eine der folgenden Möglichkeiten zu entscheiden, und trifft die dazu \
  notwendigen Vorkehrungen:"

def art18_1_abc : Zitat := zitat "32021R0782" "Art. 18 Abs. 1"
  "a) Erstattung des vollen Fahrpreises unter den Bedingungen, zu denen er entrichtet wurde, für \
  den Teil oder die Teile der Fahrt, der bzw. die nicht durchgeführt wurde bzw. wurden, und für den \
  Teil oder die Teile, der bzw. die bereits durchgeführt wurde bzw. wurden, wenn die Fahrt nach den \
  ursprünglichen Reiseplänen des Fahrgasts sinnlos geworden ist, gegebenenfalls zusammen mit einer \
  Rückfahrt zum ersten Ausgangspunkt bei nächster Gelegenheit; b) Fortsetzung der Fahrt oder \
  Weiterreise mit geänderter Streckenführung unter vergleichbaren Beförderungsbedingungen bis zum \
  Zielort bei nächster Gelegenheit; c) Fortsetzung der Fahrt oder Weiterreise mit geänderter \
  Streckenführung unter vergleichbaren Beförderungsbedingungen bis zum Zielort zu einem späteren \
  Zeitpunkt nach Wahl des Fahrgasts."

def art18_2_herabstufung : Zitat := zitat "32021R0782" "Art. 18 Abs. 2"
  "Die Fahrgäste dürfen nur dann auf Verkehrsmittel in einer niedrigeren Klasse herabgestuft \
  werden, wenn diese die einzige anderweitige Beförderungsmöglichkeit darstellen."

def art18_3_uabs1 : Zitat := zitat "32021R0782" "Art. 18 Abs. 3"
  "Unbeschadet des Absatzes 2 kann das Eisenbahnunternehmen sich auf Anfrage des Fahrgasts damit \
  einverstanden erklären, dass der Fahrgast Verträge mit anderen Anbietern von Verkehrsdiensten \
  schließt, die es ihm ermöglichen, den Zielort unter vergleichbaren Bedingungen zu erreichen; in \
  diesem Fall erstatten das Eisenbahnunternehmen dem Fahrgast die ihm entstandenen Kosten."

def art18_3_uabs2 : Zitat := zitat "32021R0782" "Art. 18 Abs. 3"
  "Wenn dem Fahrgast die verfügbaren Optionen für eine Weiterreise mit geänderter Streckenführung \
  nicht binnen 100 Minuten nach der planmäßigen Abfahrtszeit des verspäteten oder ausgefallenen \
  Verkehrsdienstes oder des verpassten Anschlusses mitgeteilt werden, ist der Fahrgast berechtigt, \
  einen solchen Vertrag mit anderen Anbietern öffentlicher Verkehrsdienste mit der Eisenbahn, dem \
  Reisebus oder dem Bus zu schließen. Das Eisenbahnunternehmen erstattet dem Fahrgast die dadurch \
  entstandenen notwendigen, angemessenen und zumutbaren Kosten."

def art18_3_uabs3 : Zitat := zitat "32021R0782" "Art. 18 Abs. 3"
  "Dieser Absatz berührt nicht die nationale Rechts- und Verwaltungsvorschriften, die Fahrgästen \
  günstigere Bedingungen für die Weiterreise mit geänderter Streckenführung gewähren."

def art18_5 : Zitat := zitat "32021R0782" "Art. 18 Abs. 5"
  "Die Zahlung von Erstattungen nach Absatz 1 Buchstabe a und Absatz 3 erfolgt binnen 30 Tagen nach \
  Eingang des Antrags."

def art18_5_gutschein : Zitat := zitat "32021R0782" "Art. 18 Abs. 5"
  "Die Erstattung kann in Form von Gutscheinen und/oder der Erbringung anderer Leistungen erfolgen, \
  sofern die Bedingungen dieser Gutscheine und/oder Leistungen flexibel sind, insbesondere bezüglich \
  des Gültigkeitszeitraums und des Zielorts, und der Fahrgast sich damit einverstanden erklärt, \
  diese Gutscheine und/oder Leistungen zu akzeptieren. Der Erstattungsbetrag darf nicht um Kosten \
  der Finanztransaktion wie Gebühren, Telefonkosten oder Porti gekürzt werden."

def art19_1 : Zitat := zitat "32021R0782" "Art. 19 Abs. 1"
  "Ohne das Recht auf Beförderung zu verlieren, hat ein Fahrgast bei Verspätungen Anspruch auf eine \
  Entschädigung durch das Eisenbahnunternehmen, wenn er zwischen dem auf der Fahrkarte oder \
  Durchgangsfahrkarte angegebenen Abfahrts- und Zielort eine Verspätung erleidet, für die keine \
  Fahrpreiserstattung nach Artikel 18 erfolgt ist. Die Mindestentschädigung bei Verspätungen \
  beträgt a) 25 % des Preises der Fahrkarte bei einer Verspätung von 60 bis 119 Minuten; b) 50 % \
  des Preises der Fahrkarte ab einer Verspätung von 120 Minuten."

def art19_2 : Zitat := zitat "32021R0782" "Art. 19 Abs. 2"
  "Absatz 1 gilt auch für Fahrgäste, die eine Zeitfahrkarte besitzen. Wenn diesen Fahrgästen \
  während der Gültigkeitsdauer ihrer Zeitfahrkarte wiederholt Verspätungen oder Zugausfälle \
  widerfahren, haben sie Anspruch auf eine angemessene Entschädigung gemäß den \
  Entschädigungsbedingungen des Eisenbahnunternehmens."

def art19_2_zusammenrechnung : Zitat := zitat "32021R0782" "Art. 19 Abs. 2"
  "Treten während der Gültigkeitsdauer der Zeitfahrkarte wiederholt Verspätungen von weniger als 60 \
  Minuten auf, so können diese Verspätungen zusammengerechnet werden, und die Fahrgäste können dafür \
  gemäß den Entschädigungsbedingungen des Eisenbahnunternehmens entschädigt werden."

def art19_3 : Zitat := zitat "32021R0782" "Art. 19 Abs. 3"
  "Wurde der Beförderungsvertrag für eine Hin- und Rückfahrt abgeschlossen, so wird die \
  Entschädigung für eine entweder auf der Hin- oder auf der Rückfahrt aufgetretene Verspätung auf \
  der Grundlage des Fahrpreises berechnet, der auf der Fahrkarte für die betreffende Teilstrecke \
  angegeben ist. Wenn der Fahrpreis für die Einzelstrecken der Reise nicht angegeben ist, wird die \
  Entschädigung dafür auf der Grundlage des halben entrichteten Fahrpreises berechnet."

def art19_4 : Zitat := zitat "32021R0782" "Art. 19 Abs. 4"
  "Verspätungen, für die das Eisenbahnunternehmen nachweisen kann, dass sie außerhalb der Union \
  eingetreten sind, werden bei der Berechnung der Verspätungsdauer nicht berücksichtigt."

def art19_7 : Zitat := zitat "32021R0782" "Art. 19 Abs. 7"
  "Die Zahlung der Entschädigung erfolgt innerhalb von einem Monat nach Einreichung des Antrags auf \
  Entschädigung. Die Entschädigung kann in Form von Gutscheinen und/oder anderen Leistungen \
  erfolgen, sofern deren Bedingungen flexibel sind, insbesondere bezüglich des Gültigkeitszeitraums \
  und des Zielorts. Die Entschädigung erfolgt auf Wunsch des Fahrgasts in Form eines Geldbetrags."

def art19_8 : Zitat := zitat "32021R0782" "Art. 19 Abs. 8"
  "Der Entschädigungsbetrag darf nicht um Kosten der Finanztransaktion wie Gebühren, Telefonkosten \
  oder Porti gekürzt werden. Die Eisenbahnunternehmen dürfen Mindestbeträge festlegen, unterhalb \
  deren keine Entschädigungszahlungen vorgenommen werden. Dieser Mindestbetrag darf höchstens 4 EUR \
  pro Fahrkarte betragen."

def art19_9 : Zitat := zitat "32021R0782" "Art. 19 Abs. 9"
  "Fahrgäste haben keinen Anspruch auf Entschädigung, wenn sie bereits vor dem Fahrkartenkauf über \
  eine Verspätung informiert wurden oder wenn bei ihrer Ankunft am Zielort eine Verspätung aufgrund \
  der Fortsetzung der Reise mit einem anderen Verkehrsdienst oder mit geänderter Streckenführung \
  weniger als 60 Minuten beträgt."

def art19_10 : Zitat := zitat "32021R0782" "Art. 19 Abs. 10"
  "(10) Eisenbahnunternehmen sind nicht zur Zahlung einer Entschädigung verpflichtet, wenn sie \
  nachweisen können, dass Verspätungen, verpasste Anschlüsse oder Zugausfälle als direkte Folge \
  von oder in untrennbarem Zusammenhang mit folgenden Umständen aufgetreten sind: a) außerhalb des \
  Eisenbahnbetriebs liegende, außergewöhnliche Umstände wie extreme Witterungsbedingungen, große \
  Naturkatastrophen oder schwere Krisen im Bereich der öffentlichen Gesundheit, die das \
  Eisenbahnunternehmen trotz Anwendung der nach Lage des Falles gebotenen Sorgfalt nicht vermeiden \
  und deren Folgen es nicht abwenden konnte, b) Verschulden des Fahrgasts oder c) Verhalten eines \
  Dritten wie Betreten der Gleise, Kabeldiebstahl, Notfälle im Zug, Strafverfolgungsmaßnahmen, \
  Sabotage oder Terrorismus, das das Eisenbahnunternehmen trotz Anwendung der nach Lage des Falles \
  gebotenen Sorgfalt nicht vermeiden und dessen Folgen es nicht abwenden konnte. Streiks des \
  Personals des Eisenbahnunternehmens, Handlungen oder Unterlassungen eines anderen Unternehmens, \
  das dieselbe Eisenbahninfrastruktur nutzt, und Handlungen oder Unterlassungen der \
  Infrastrukturbetreiber und Bahnhofsbetreiber fallen nicht unter die Ausnahme nach Unterabsatz 1 \
  Buchstabe c."

def erwg37_witterung : Zitat := zitat "32021R0782" "ErwG 37"
  "Solche Ereignisse sollten im Unterschied zu normalen jahreszeitlich bedingten \
  Witterungsbedingungen, wie Herbststürmen oder regelmäßig auftretenden städtischen Überflutungen \
  aufgrund der Gezeiten oder der Schneeschmelze, außergewöhnliche Naturkatastrophen darstellen."

-- Erstattung, Weiterreise und 100-Minuten-Selbsthilfe (Art. 18) --

/-- Art. 18 Abs. 1: Löst die voraussichtliche Verspätung am Zielort das unverzügliche Wahlrecht
    (Erstattung, sofortige oder spätere Weiterreise) aus?
    Erfordert eine vernünftigerweise zu erwartende Zielverspätung von mindestens 60 Minuten. Ist die
    Prognose („vernünftigerweise davon ausgegangen werden“) nicht gesichert (`none`), antwortet das
    Modell ehrlich mit `offen`. -/
def wahlrechtArt18Ausgeloest (erwarteteZielverspaetungMin : Option Nat) : Ergebnis :=
  match erwarteteZielverspaetungMin with
  | none => .offen
  | some min => if min ≥ 60 then .ja else .nein

/-- Art. 18 Abs. 2 Satz 4: Ist die Herabstufung des Fahrgasts in eine niedrigere Beförderungsklasse
    im Rahmen der Weiterreise mit geänderter Streckenführung zulässig? Nur wenn sie die einzige
    anderweitige Beförderungsmöglichkeit darstellt. -/
def herabstufungArt18Zulaessig (einzigeBefoerderungsmoeglichkeit : Bool) : Bool :=
  einzigeBefoerderungsmoeglichkeit

/-- Auslegungslesart zur 100-Minuten-Grenze in Art. 18 Abs. 3 UAbs. 2 („nicht binnen 100 Minuten
    nach der planmäßigen Abfahrtszeit … mitgeteilt“). -/
inductive Lesart100Minuten where
  /-- Mit Erreichen von 100 vollen Minuten ohne Mitteilung ist die Frist abgelaufen
      (`minutenOhneMitteilung ≥ 100`, Übergang 99 → 100). -/
  | abHundertMinuten
  /-- Erst nach Überschreiten der 100. Minute ist die Frist „binnen 100 Minuten“ versäumt
      (`minutenOhneMitteilung > 100`, Übergang 100 → 101). -/
  | nachAblaufVonHundertMinuten
deriving DecidableEq, Repr

/-- Art des vom Fahrgast selbst gebuchten alternativen Verkehrsmittels (Art. 18 Abs. 3). -/
inductive AlternativVerkehrsmittel where
  /-- Öffentliche Verkehrsdienste mit Eisenbahn, Reisebus oder Bus (Art. 18 Abs. 3 UAbs. 2). -/
  | oeffentlicheEisenbahnOderBus
  /-- Sonstige Verkehrsmittel (z. B. Taxi, Mietwagen, Flugzeug): nicht vom Selbsthilferecht nach
      Art. 18 Abs. 3 UAbs. 2 ohne Einverständnis erfasst (günstigeres nationales Recht nach UAbs. 3
      unberührt). -/
  | sonstigesVerkehrsmittel
deriving DecidableEq, Repr

/-- Art. 18 Abs. 3 UAbs. 1 bis 3: Ist der Fahrgast nach Art. 18 Abs. 3 berechtigt, selbst einen
    Beförderungsvertrag mit einem anderen Anbieter zu schließen?
    * Voraussetzung ist eine Situation nach Art. 18 Abs. 1 (erwartete Zielverspätung ≥ 60 Min.).
    * Bei Einverständnis des Eisenbahnunternehmens (UAbs. 1) besteht das Recht für jedes
      vergleichbare Verkehrsmittel (`.ja`).
    * Ohne Einverständnis greift die **100-Minuten-Regel** (UAbs. 2): Wurden binnen 100 Minuten nach
      planmäßiger Abfahrt keine Weiterreiseoptionen mitgeteilt, darf der Fahrgast Verträge mit
      Anbietern öffentlicher Eisenbahn-, Reisebus- oder Busdienste schließen. Bei sonstigen
      Verkehrsmitteln (z. B. Taxi) gewährt UAbs. 2 keinen unmittelbaren Unionsanspruch, lässt aber
      günstigeres nationales Recht unberührt (UAbs. 3 → `offen`). -/
def selbsthilfeVertragArt18Abs3 (lesart : Lesart100Minuten)
    (erwarteteZielverspaetungMin : Nat) (einverstaendnisUnternehmen : Bool)
    (optionenFristgerechtMitgeteilt : Bool) (minutenOhneMitteilung : Nat)
    (verkehrsmittel : AlternativVerkehrsmittel) : Ergebnis :=
  if erwarteteZielverspaetungMin < 60 then .nein
  else if einverstaendnisUnternehmen then .ja
  else if optionenFristgerechtMitgeteilt then .nein
  else
    let fristAbgelaufen : Bool :=
      match lesart with
      | .abHundertMinuten => minutenOhneMitteilung ≥ 100
      | .nachAblaufVonHundertMinuten => minutenOhneMitteilung > 100
    if !fristAbgelaufen then .nein
    else match verkehrsmittel with
      | .oeffentlicheEisenbahnOderBus => .ja
      | .sonstigesVerkehrsmittel => .offen -- Art. 18 Abs. 3 UAbs. 3: günstigeres nationales Recht

/-- Art. 18 Abs. 3 UAbs. 2 Satz 2: Besteht ein unionsrechtlicher Kostenerstattungsanspruch nach der
    100-Minuten-Regel? Die unbestimmten Rechtsbegriffe „notwendige, angemessene und zumutbare
    Kosten“ werden als `Option Bool` übergeben (`none` → `offen`). -/
def selbsthilfeKostenerstattungArt18Abs3 (lesart : Lesart100Minuten)
    (erwarteteZielverspaetungMin : Nat) (optionenFristgerechtMitgeteilt : Bool)
    (minutenOhneMitteilung : Nat) (verkehrsmittel : AlternativVerkehrsmittel)
    (kostenNotwendigAngemessenZumutbar : Option Bool) : Ergebnis :=
  match selbsthilfeVertragArt18Abs3 lesart erwarteteZielverspaetungMin false
      optionenFristgerechtMitgeteilt minutenOhneMitteilung verkehrsmittel with
  | .nein => .nein
  | .offen => .offen
  | .ja =>
    match kostenNotwendigAngemessenZumutbar with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Art. 18 Abs. 5 Satz 1: Erfolgte die Erstattung nach Abs. 1 Buchst. a oder Abs. 3 binnen
    30 Tagen nach Eingang des Antrags? -/
def erstattungsfristArt18Eingehalten (tageNachAntrag : Nat) : Bool :=
  tageNachAntrag ≤ 30

/-- Art. 18 Abs. 5 Satz 3: Darf die Erstattung nach Art. 18 in Form von Gutscheinen erfolgen?
    Erfordert flexible Bedingungen UND ausdrückliches Einverständnis des Fahrgasts. -/
def erstattungAlsGutscheinZulaessig (bedingungenFlexibel fahrgastEinverstanden : Bool) : Bool :=
  bedingungenFlexibel && fahrgastEinverstanden

-- Fahrpreisentschädigung und Ausnahmen (Art. 19) --

/-- Art. 19 Abs. 1 Buchst. a und b: Mindestentschädigungssatz in Prozent des maßgeblichen
    Fahrpreises (0 % unter 60 Min., 25 % bei 60 bis 119 Min., 50 % ab 120 Min.). -/
def entschaedigungsSatzProzent (anrechenbareVerspaetungMin : Nat) : Nat :=
  if anrechenbareVerspaetungMin < 60 then 0
  else if anrechenbareVerspaetungMin < 120 then 25
  else 50

/-- Art. 19 Abs. 4: Verspätungen, für die das Eisenbahnunternehmen nachweist, dass sie außerhalb der
    Union eingetreten sind, werden bei der Berechnung der Verspätungsdauer nicht berücksichtigt. -/
def anrechenbareVerspaetungMinuten (gesamtVerspaetungMin nachweislichAusserhalbEUMin : Nat) : Nat :=
  gesamtVerspaetungMin - nachweislichAusserhalbEUMin

/-- Struktur der Fahrkarte für die Berechnungsgrundlage der Entschädigung nach Art. 19 Abs. 3. -/
inductive FahrkartenPreisBasis where
  /-- Einfache Fahrt: tatsächlich entrichteter voller Preis. -/
  | einzelfahrt (preisCent : Cent)
  /-- Hin- und Rückfahrt mit ausgewiesenem Preis für die verspätete Teilstrecke. -/
  | hinUndRueckMitTeilstreckenpreis (teilstreckenPreisCent : Cent)
  /-- Hin- und Rückfahrt ohne Angabe der Einzelstreckenpreise: **Halbierungsregel** (Art. 19 Abs. 3
      Satz 3). -/
  | hinUndRueckOhneEinzelpreis (gesamtpreisCent : Cent)
deriving DecidableEq, Repr

/-- Art. 19 Abs. 3: Maßgebliche Berechnungsgrundlage in Cent für die Verspätungsentschädigung. -/
def berechnungsBasisCent : FahrkartenPreisBasis → Cent
  | .einzelfahrt preis => preis
  | .hinUndRueckMitTeilstreckenpreis teil => teil
  | .hinUndRueckOhneEinzelpreis gesamt => gesamt / 2

/-- Art. 19 Abs. 1 und 3: Berechnet die Mindestentschädigung in Cent (ganzzahlig abgerundet). -/
def mindestEntschaedigungCent (basis : FahrkartenPreisBasis)
    (anrechenbareVerspaetungMin : Nat) : Cent :=
  (berechnungsBasisCent basis * entschaedigungsSatzProzent anrechenbareVerspaetungMin) / 100

/-- Art. 19 Abs. 2: Entschädigungsprüfung bei einer Zeitfahrkarte.
    * Bei einer einzelnen Verspätung ab 60 Minuten gilt Art. 19 Abs. 1 (Grundsatz).
    * Bei wiederholten Verspätungen oder Zugausfällen während der Gültigkeitsdauer besteht ein
      Anspruch auf „angemessene Entschädigung gemäß den Entschädigungsbedingungen des
      Eisenbahnunternehmens“ — die konkrete Höhe und das optionale Zusammenrechnen von Verspätungen
      unter 60 Minuten hängen an den nicht modellierten Unternehmensbedingungen (`offen`). -/
def zeitfahrkarteEntschaedigung (wiederholteVerspaetungenOderAusfaelle : Bool)
    (einzelVerspaetungMin : Nat) : Ergebnis :=
  if wiederholteVerspaetungenOderAusfaelle then .offen
  else if einzelVerspaetungMin ≥ 60 then .ja
  else .nein

/-- Art. 19 Abs. 8 Satz 3: Ist ein vom Eisenbahnunternehmen festgelegter Mindestbetrag für die
    Auszahlung von Entschädigungen zulässig? Er darf höchstens 4 EUR (`400` Cent) pro Fahrkarte
    betragen. -/
def mindestbetragArt19Zulaessig (mindestbetragCent : Cent) : Bool :=
  mindestbetragCent ≤ 400

/-- Art. 19 Abs. 8 Sätze 2 und 3: Erreicht die berechnete Entschädigung den (auf höchstens 400 Cent
    gedeckelten) Mindestbetrag des Eisenbahnunternehmens, sodass eine Auszahlung erfolgen muss? -/
def auszahlungUeberMindestbetrag (entschaedigungCent festgesetzterMindestbetragCent : Cent) : Bool :=
  let wirksamerMindestbetrag := min festgesetzterMindestbetragCent 400
  entschaedigungCent ≥ wirksamerMindestbetrag

/-- Art. 19 Abs. 7 Satz 1: Erfolgte die Zahlung der Entschädigung innerhalb von einem Monat nach
    Einreichung des Antrags? -/
def entschaedigungsZahlungsfristEingehalten (monateNachAntrag : Nat) : Bool :=
  monateNachAntrag ≤ 1

/-- Art. 19 Abs. 7 Sätze 2 und 3: Darf die Entschädigung nach Art. 19 in Form von Gutscheinen
    erfolgen? Anders als bei Art. 18 Abs. 5 genügt hier Flexibilität der Gutscheinbedingungen,
    solange der Fahrgast nicht eine Auszahlung in Geld wünscht. -/
def entschaedigungAlsGutscheinZulaessig (bedingungenFlexibel fahrgastWuenschtGeld : Bool) : Bool :=
  bedingungenFlexibel && !fahrgastWuenschtGeld

/-- Ursache einer Verspätung, eines verpassten Anschlusses oder eines Zugausfalls im Sinne des
    Art. 19 Abs. 10 und ErwG 37. -/
inductive VerspaetungsUrsache where
  /-- Betriebsinterne Ursache (z. B. Fahrzeugstörung, betrieblicher Personalmangel). -/
  | betriebsintern
  /-- Normale jahreszeitliche Witterung (z. B. Herbststurm, Schneeschmelze; ErwG 37): keine
      außergewöhnlichen Umstände nach Art. 19 Abs. 10 Buchst. a. -/
  | normaleJahreszeitlicheWitterung
  /-- Art. 19 Abs. 10 UAbs. 2: Streik des Personals des Eisenbahnunternehmens — ausdrücklich KEIN
      Befreiungsgrund! -/
  | streikEigenesPersonal
  /-- Art. 19 Abs. 10 UAbs. 2: Handlungen oder Unterlassungen eines anderen Unternehmens auf
      derselben Eisenbahninfrastruktur — ausdrücklich KEIN Befreiungsgrund! -/
  | anderesUnternehmenGleicheInfrastruktur
  /-- Art. 19 Abs. 10 UAbs. 2: Handlungen oder Unterlassungen von Infrastruktur- oder
      Bahnhofsbetreibern — ausdrücklich KEIN Befreiungsgrund! -/
  | infrastrukturOderBahnhofsbetreiber
  /-- Art. 19 Abs. 10 Buchst. a: Außerhalb des Eisenbahnbetriebs liegende außergewöhnliche Umstände
      (extreme Witterungsbedingungen, große Naturkatastrophen, schwere Krisen im Bereich der
      öffentlichen Gesundheit). -/
  | aussergewoehnlicheUmstaendeAbs10a
  /-- Art. 19 Abs. 10 Buchst. b: Verschulden des Fahrgasts. -/
  | verschuldenFahrgastAbs10b
  /-- Art. 19 Abs. 10 Buchst. c: Verhalten eines Dritten (Betreten der Gleise, Kabeldiebstahl,
      Notfälle im Zug, Strafverfolgungsmaßnahmen, Sabotage, Terrorismus). -/
  | verhaltenDritterAbs10c
  /-- Streik außenstehender Dritter, der nicht unter Art. 19 Abs. 10 UAbs. 2 fällt (z. B. externer
      Energieversorger): Abgrenzung zu Buchst. a/c einzelfall- und auslegungsabhängig → `offen`. -/
  | streikAussenstehenderDritter
deriving DecidableEq, Repr

/-- Art. 19 Abs. 10: Ist das Eisenbahnunternehmen von der Zahlung einer Entschädigung befreit?
    * `nachweisUndSorgfaltUnvermeidbar`: Kann das Unternehmen den Kausalzusammenhang nachweisen UND
      (bei Buchst. a und c) dass es das Ereignis und seine Folgen trotz gebotener Sorgfalt nicht
      vermeiden bzw. abwenden konnte? Wertungs- und Beweisfragen führen bei `none` zu `offen`.
    * **Lesart zu Art. 19 Abs. 10 UAbs. 2:** Der Wortlaut von UAbs. 2 verweist auf „die Ausnahme nach
      Unterabsatz 1 Buchstabe c“, während ErwG 37 allgemein festhält, dass Streiks des eigenen
      Personals sowie Handlungen anderer Infrastruktur- oder Bahnhofsbetreiber „sich nicht auf die
      Haftung für Verspätungen auswirken“ sollten. Da diese Ursachen zudem im Eisenbahnbetrieb
      liegen, scheidet auch Buchst. a aus — das Modell verneint eine Befreiung daher eindeutig
      (`.nein`). -/
def unternehmenVonEntschaedigungBefreit (ursache : VerspaetungsUrsache)
    (nachweisKausalitaet : Option Bool)
    (sorgfaltUndUnvermeidbarkeitNachgewiesen : Option Bool) : Ergebnis :=
  match ursache with
  | .betriebsintern
  | .normaleJahreszeitlicheWitterung
  | .streikEigenesPersonal
  | .anderesUnternehmenGleicheInfrastruktur
  | .infrastrukturOderBahnhofsbetreiber => .nein
  | .streikAussenstehenderDritter => .offen
  | .verschuldenFahrgastAbs10b =>
    match nachweisKausalitaet with
    | some true => .ja
    | some false => .nein
    | none => .offen
  | .aussergewoehnlicheUmstaendeAbs10a | .verhaltenDritterAbs10c =>
    match nachweisKausalitaet, sorgfaltUndUnvermeidbarkeitNachgewiesen with
    | some false, _ | _, some false => .nein
    | some true, some true => .ja
    | _, _ => .offen

/-- Art. 19 Abs. 1, 3, 4, 8, 9 und 10: Besteht für eine Einzelfahrkarte oder Hin- und Rückfahrkarte
    ein auszahlbarer unionsrechtlicher Entschädigungsanspruch?
    Prüft: keine Erstattung nach Art. 18 (Abs. 1), keine Information vor Kauf (Abs. 9),
    anrechenbare Zielverspätung ≥ 60 Min. nach Abzug nachweislicher Nicht-EU-Verspätung (Abs. 1,
    Abs. 4, Abs. 9), Erreichen des zulässigen Mindestbetrags (≤ 400 Cent, Abs. 8) sowie das Fehlen
    eines Befreiungstatbestands nach Abs. 10. -/
def entschaedigungsAnspruchArt19 (basis : FahrkartenPreisBasis)
    (erstattungNachArt18Erfolgt vorKaufUeberVerspaetungInformiert : Bool)
    (zielVerspaetungMin nachweislichAusserhalbEUMin : Nat)
    (festgesetzterMindestbetragCent : Cent) (ursache : VerspaetungsUrsache)
    (nachweisKausalitaet sorgfaltUndUnvermeidbarkeit : Option Bool) : Ergebnis :=
  if erstattungNachArt18Erfolgt || vorKaufUeberVerspaetungInformiert then .nein
  else
    let anrechenbar := anrechenbareVerspaetungMinuten zielVerspaetungMin nachweislichAusserhalbEUMin
    if anrechenbar < 60 then .nein
    else
      let betrag := mindestEntschaedigungCent basis anrechenbar
      if !auszahlungUeberMindestbetrag betrag festgesetzterMindestbetragCent then .nein
      else
        match unternehmenVonEntschaedigungBefreit ursache nachweisKausalitaet
            sorgfaltUndUnvermeidbarkeit with
        | .ja => .nein
        | .nein => .ja
        | .offen => .offen

-- Schwellen-, Grenz- und Struktursätze --

theorem art18_60_und_100_minuten_grenzen :
    -- Art. 18 Abs. 1: 59 vs. 60 Minuten + Prognose offen
    wahlrechtArt18Ausgeloest (some 59) = .nein ∧
    wahlrechtArt18Ausgeloest (some 60) = .ja ∧
    wahlrechtArt18Ausgeloest none = .offen ∧
    -- Art. 18 Abs. 2: Herabstufung nur als einzige Möglichkeit
    herabstufungArt18Zulaessig false = false ∧
    herabstufungArt18Zulaessig true = true ∧
    -- Art. 18 Abs. 3: 100-Minuten-Regel in beiden Lesarten (99/100 und 100/101)
    selbsthilfeVertragArt18Abs3 .abHundertMinuten 60 false false 99 .oeffentlicheEisenbahnOderBus = .nein ∧
    selbsthilfeVertragArt18Abs3 .abHundertMinuten 60 false false 100 .oeffentlicheEisenbahnOderBus = .ja ∧
    selbsthilfeVertragArt18Abs3 .nachAblaufVonHundertMinuten 60 false false 100 .oeffentlicheEisenbahnOderBus = .nein ∧
    selbsthilfeVertragArt18Abs3 .nachAblaufVonHundertMinuten 60 false false 101 .oeffentlicheEisenbahnOderBus = .ja ∧
    -- Unter 60 Min. Zielverspätung kein Selbsthilferecht trotz 100 Min.
    selbsthilfeVertragArt18Abs3 .abHundertMinuten 59 false false 120 .oeffentlicheEisenbahnOderBus = .nein ∧
    -- Sonstiges Verkehrsmittel (z. B. Taxi) ohne Einverständnis: nationales Recht (UAbs. 3) → offen
    selbsthilfeVertragArt18Abs3 .abHundertMinuten 60 false false 100 .sonstigesVerkehrsmittel = .offen ∧
    -- Mit Einverständnis (UAbs. 1) auch für sonstiges Verkehrsmittel zulässig
    selbsthilfeVertragArt18Abs3 .abHundertMinuten 60 true false 10 .sonstigesVerkehrsmittel = .ja ∧
    -- Kostenerstattung hängt an „notwendig, angemessen und zumutbar“ → offen bei none
    selbsthilfeKostenerstattungArt18Abs3 .abHundertMinuten 60 false 100 .oeffentlicheEisenbahnOderBus none = .offen ∧
    selbsthilfeKostenerstattungArt18Abs3 .abHundertMinuten 60 false 100 .oeffentlicheEisenbahnOderBus (some true) = .ja ∧
    selbsthilfeKostenerstattungArt18Abs3 .abHundertMinuten 60 false 100 .oeffentlicheEisenbahnOderBus (some false) = .nein ∧
    -- Art. 18 Abs. 5: 30-Tage-Frist (30 vs. 31) und Gutschein-Einverständnis
    erstattungsfristArt18Eingehalten 30 = true ∧
    erstattungsfristArt18Eingehalten 31 = false ∧
    erstattungAlsGutscheinZulaessig true true = true ∧
    erstattungAlsGutscheinZulaessig true false = false := by
  decide

theorem art19_stufen_halbierung_und_4eur_grenzen :
    -- Art. 19 Abs. 1: 59/60 und 119/120 Minuten
    entschaedigungsSatzProzent 59 = 0 ∧
    entschaedigungsSatzProzent 60 = 25 ∧
    entschaedigungsSatzProzent 119 = 25 ∧
    entschaedigungsSatzProzent 120 = 50 ∧
    -- Art. 19 Abs. 3: Hin- und Rückfahrkarte ohne Einzelpreis → Halbierungsregel
    berechnungsBasisCent (.einzelfahrt 10000) = 10000 ∧
    berechnungsBasisCent (.hinUndRueckOhneEinzelpreis 10000) = 5000 ∧
    berechnungsBasisCent (.hinUndRueckMitTeilstreckenpreis 6000) = 6000 ∧
    mindestEntschaedigungCent (.hinUndRueckOhneEinzelpreis 10000) 60 = 1250 ∧
    mindestEntschaedigungCent (.hinUndRueckOhneEinzelpreis 10000) 120 = 2500 ∧
    -- Art. 19 Abs. 2: Zeitfahrkarte bei wiederholten Verspätungen → offen
    zeitfahrkarteEntschaedigung true 30 = .offen ∧
    zeitfahrkarteEntschaedigung false 59 = .nein ∧
    zeitfahrkarteEntschaedigung false 60 = .ja ∧
    -- Art. 19 Abs. 8: 4-EUR-Höchstschwelle (400 vs. 401 Cent) und Auszahlungsgrenze (399 vs. 400 Cent)
    mindestbetragArt19Zulaessig 400 = true ∧
    mindestbetragArt19Zulaessig 401 = false ∧
    auszahlungUeberMindestbetrag 399 400 = false ∧
    auszahlungUeberMindestbetrag 400 400 = true ∧
    -- Überhöhter unternehmensseitiger Mindestbetrag (500 Cent) wird bei 400 Cent gedeckelt
    auszahlungUeberMindestbetrag 400 500 = true ∧
    -- Art. 19 Abs. 7: 1-Monats-Frist (1 vs. 2) und Geldwahlrecht
    entschaedigungsZahlungsfristEingehalten 1 = true ∧
    entschaedigungsZahlungsfristEingehalten 2 = false ∧
    entschaedigungAlsGutscheinZulaessig true false = true ∧
    entschaedigungAlsGutscheinZulaessig true true = false := by
  decide

theorem art19_ausnahmen_streik_und_gesamtanspruch :
    -- Art. 19 Abs. 10 UAbs. 2: Streik des eigenen Personals befreit NICHT
    unternehmenVonEntschaedigungBefreit .streikEigenesPersonal (some true) (some true) = .nein ∧
    unternehmenVonEntschaedigungBefreit .anderesUnternehmenGleicheInfrastruktur (some true) (some true) = .nein ∧
    unternehmenVonEntschaedigungBefreit .infrastrukturOderBahnhofsbetreiber (some true) (some true) = .nein ∧
    unternehmenVonEntschaedigungBefreit .normaleJahreszeitlicheWitterung (some true) (some true) = .nein ∧
    -- Art. 19 Abs. 10 Buchst. a–c: Befreiung nur bei Nachweis und gebotener Sorgfalt
    unternehmenVonEntschaedigungBefreit .aussergewoehnlicheUmstaendeAbs10a (some true) (some true) = .ja ∧
    unternehmenVonEntschaedigungBefreit .aussergewoehnlicheUmstaendeAbs10a (some true) none = .offen ∧
    unternehmenVonEntschaedigungBefreit .aussergewoehnlicheUmstaendeAbs10a (some true) (some false) = .nein ∧
    unternehmenVonEntschaedigungBefreit .verschuldenFahrgastAbs10b (some true) none = .ja ∧
    unternehmenVonEntschaedigungBefreit .verhaltenDritterAbs10c (some true) (some true) = .ja ∧
    unternehmenVonEntschaedigungBefreit .streikAussenstehenderDritter (some true) (some true) = .offen ∧
    -- Gesamtprüfung: 15,96 EUR Ticket bei 25 % = 399 Cent < 400 Cent → nein; 16,00 EUR = 400 Cent → ja
    entschaedigungsAnspruchArt19 (.einzelfahrt 1596) false false 60 0 400 .betriebsintern none none = .nein ∧
    entschaedigungsAnspruchArt19 (.einzelfahrt 1600) false false 60 0 400 .betriebsintern none none = .ja ∧
    -- Streik des eigenen Personals: Anspruch bleibt bestehen (.ja)
    entschaedigungsAnspruchArt19 (.einzelfahrt 4000) false false 90 0 400 .streikEigenesPersonal (some true) (some true) = .ja ∧
    -- Nachgewiesene außergewöhnliche Umstände: kein Entschädigungsanspruch (.nein)
    entschaedigungsAnspruchArt19 (.einzelfahrt 4000) false false 90 0 400 .aussergewoehnlicheUmstaendeAbs10a (some true) (some true) = .nein ∧
    -- Vorabinformation vor Kauf (Abs. 9) schließt Anspruch aus
    entschaedigungsAnspruchArt19 (.einzelfahrt 4000) false true 90 0 400 .betriebsintern none none = .nein ∧
    -- Art. 19 Abs. 4: 100 Min. Gesamtverspätung minus 41 Min. außerhalb der EU = 59 Min. → nein; minus 40 = 60 Min. → ja
    entschaedigungsAnspruchArt19 (.einzelfahrt 4000) false false 100 41 400 .betriebsintern none none = .nein ∧
    entschaedigungsAnspruchArt19 (.einzelfahrt 4000) false false 100 40 400 .betriebsintern none none = .ja := by
  decide

/-- Art. 19 Abs. 10 UAbs. 2: Ein Streik des eigenen Personals befreit unabhängig von Beweis- und
    Sorgfaltsvortrag niemals von der Entschädigungspflicht. -/
theorem streik_eigenes_personal_nie_befreit (k s : Option Bool) :
    unternehmenVonEntschaedigungBefreit .streikEigenesPersonal k s = .nein := rfl

/-- Art. 19 Abs. 8: Ab 4,00 EUR (400 Cent) Entschädigung wird jeder (auch überhöhte)
    unternehmensseitige Mindestbetrag erreicht. -/
theorem auszahlung_ab_400_cent_immer (e m : Cent) (h : e ≥ 400) :
    auszahlungUeberMindestbetrag e m = true := by
  simp only [auszahlungUeberMindestbetrag, decide_eq_true_eq]
  exact Nat.le_trans (Nat.min_le_right m 400) h

end EuLawLean.Bahn
