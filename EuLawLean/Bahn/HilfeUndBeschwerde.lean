import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.Bahn.GeltungUndDurchgang
import EuLawLean.Bahn.VerspaetungUndEntschaedigung

/-!
# Bahnfahrgastrechte: Hilfeleistungen, PRM-Rechte und Beschwerden (Art. 20–24, 28, 33 VO (EU) 2021/782)

Fassung: Amtsblatt der EU L 172 vom 17. 5. 2021, S. 1 (`32021R0782`, Neufassung).

Modelliert:
* Art. 20 Abs. 1, 2, 3 und 4: Unverzügliche Informationspflicht bei jeder Verspätung oder bei
  Zugausfall (Abs. 1); unentgeltliche Hilfeleistungen ab 60 Minuten Verspätung oder bei Zugausfall
  (Abs. 2), nämlich Mahlzeiten und Erfrischungen in angemessenem Verhältnis zur Wartezeit (Buchst. a),
  Hotel- oder anderweitige Unterkunftsgewährung samt Transfer bei notwendiger Übernachtung mit der
  **3-Nächte-Begrenzung** ausschließlich bei Umständen nach Art. 19 Abs. 10 (Buchst. b Satz 2) sowie
  Beförderung von einem auf der Strecke blockierten Zug (Buchst. c); alternativer Verkehrsdienst bei
  Unterbrechung (Abs. 3) und Information über die Verspätungsbestätigung (Abs. 4).
* Art. 21 Abs. 2, Art. 22 Abs. 2, Art. 23 Abs. 1 und Art. 24 Buchst. a, c und e:
  Beförderungsanspruch für Personen mit Behinderungen und Personen mit eingeschränkter Mobilität
  (PRM) ohne Aufpreis, eng begrenzter Ablehnungs- und Begleitvorbehalt samt 5-Werktags-Frist für
  die schriftliche Begründung (Art. 22 Abs. 2) und kostenloser Mitreise einer vorgeschriebenen
  Begleitperson (Art. 23 Abs. 1 Buchst. b); **24-Stunden-Voranmeldefrist** (Art. 24 Buchst. a) samt
  befristeter mitgliedstaatlicher Verlängerungsmöglichkeit auf bis zu 36 Stunden längstens bis zum
  30. Juni 2026 (Art. 24 Buchst. a UAbs. 4), Bemühenspflicht ohne Voranmeldung (Art. 24 Buchst. c)
  und Einfindungsfristen am Bahnhof (höchstens 60 Minuten bei Festlegung, sonst spätestens
  30 Minuten vor Abfahrt, Art. 24 Buchst. e).
* Art. 28 Abs. 1 und 2: Pflicht zur Einrichtung eines Beschwerdeverfahrens für jedes
  Eisenbahnunternehmen und für Bahnhofsbetreiber mit im Jahresdurchschnitt mehr als 10 000
  Fahrgästen pro Tag (ohne Kapitel III); **3-Monats-Einreichungsfrist** nach dem Vorfall sowie
  **1-Monats-Antwortfrist** bzw. höchstens **3 Monate** bei begründeter Zwischenmitteilung.
* Art. 33 Abs. 1 und 3: Nachgelagerte Beschwerde bei der nationalen Durchsetzungsstelle binnen
  3 Monaten nach Zurückweisung oder bei Ausbleiben einer Antwort binnen 3 Monaten;
  Eingangsbestätigung binnen 2 Wochen sowie Höchstverfahrensdauer von 3 Monaten bzw. 6 Monaten in
  komplizierten Fällen (außer bei Gerichtsverfahren).

Nicht modelliert:
* Abstimmung von Notfallplänen bei größeren Störungen (Art. 20 Abs. 6) und Einzelheiten der
  Berücksichtigung von PRM-Bedürfnissen und Assistenzhunden (Art. 20 Abs. 2 Buchst. b Satz 3,
  Abs. 5).
* Inhaltliche Ausgestaltung der Zugangsregeln (Art. 21 Abs. 1), Barrierefreiheitsformate nach
  RL (EU) 2019/882 und VO (EU) Nr. 1300/2014 (Art. 22 Abs. 1 und 3), Einzelheiten der
  Bahnhofs- oder Zugbesetzung (Art. 23 Abs. 1 Buchst. d bis h), Stornierungs-Bemühenspflicht von
  12 Stunden bei Mehrfahrten- oder Zeitfahrkarten (Art. 24 Buchst. a UAbs. 3), zentrale Anlaufstellen
  (Art. 24 Buchst. f), Schadensersatz für Mobilitätshilfen und Assistenzhunde (Art. 25) sowie
  Personalschulungen (Art. 26).
* Veröffentlichungspflichten und Sprachvorgaben im Beschwerdeverfahren (Art. 28 Abs. 3 und 4),
  Dienstqualitätsnormen (Art. 29), Informationspflichten über Fahrgastrechte (Art. 30),
  Zuständigkeitsabgrenzung und grenzüberschreitende Zusammenarbeit nationaler Durchsetzungsstellen
  (Art. 31, 32, Art. 33 Abs. 4 bis 6, Art. 34), Vorrang der Fristen der ADR-Richtlinie 2013/11/EU
  bei gleichzeitiger Benennung als AS-Stelle (Art. 33 Abs. 3 Satz 6) sowie Sanktionen (Art. 35).
-/

namespace EuLawLean.Bahn

open EuLawLean

-- Wörtliche Zitate --

def art20_1 : Zitat := zitat "32021R0782" "Art. 20 Abs. 1"
  "Bei einer Verspätung bei der Abfahrt oder der Ankunft oder einem Zugausfall sind die Fahrgäste \
  durch das Eisenbahnunternehmen oder den Bahnhofsbetreiber über die Situation und die geschätzte \
  Abfahrts- und Ankunftszeit des Verkehrsdienstes oder Ersatzverkehrsdienstes zu unterrichten, \
  sobald diese Informationen zur Verfügung stehen."

def art20_2_a : Zitat := zitat "32021R0782" "Art. 20 Abs. 2"
  "Beläuft sich die Verspätung nach Absatz 1 auf 60 Minuten oder mehr oder im Falle eines \
  Zugausfalls bietet das Eisenbahnunternehmen, das den verspäteten oder ausgefallenen Dienst \
  durchführt, den Fahrgästen Folgendes kostenlos an: a) Mahlzeiten und Erfrischungen in \
  angemessenem Verhältnis zur Wartezeit, sofern sie im Zug oder im Bahnhof verfügbar oder unter \
  Berücksichtigung von Kriterien wie der Entfernung vom Lieferanten, der erforderlichen Lieferzeit \
  und der Kosten vernünftigerweise lieferbar sind;"

def art20_2_b : Zitat := zitat "32021R0782" "Art. 20 Abs. 2"
  "b) die Unterbringung in einem Hotel oder einer anderweitigen Unterkunft und die Beförderung \
  zwischen dem Bahnhof und der Unterkunft in Fällen, in denen ein Aufenthalt von einer oder \
  mehreren Nächten notwendig wird oder ein zusätzlicher Aufenthalt notwendig wird, sofern dies \
  praktisch durchführbar ist. In Fällen, in denen ein solcher Aufenthalt aufgrund der in Artikel 19 \
  Absatz 10 genannten Umstände erforderlich wird, kann das Eisenbahnunternehmen die Dauer der \
  Unterbringung auf höchstens drei Nächte begrenzen. Die Barrierefreiheitsanforderungen von \
  Personen mit Behinderungen und Personen mit eingeschränkter Mobilität sowie die Bedürfnisse von \
  Assistenzhunden sind nach Möglichkeit zu berücksichtigen;"

def art20_2_c : Zitat := zitat "32021R0782" "Art. 20 Abs. 2"
  "c) ist der Zug auf der Strecke blockiert, die Beförderung vom Zug zum Bahnhof, zu einem \
  alternativen Abfahrtsort oder zum Zielort des Verkehrsdienstes, sofern dies praktisch durchführbar \
  ist."

def art20_3 : Zitat := zitat "32021R0782" "Art. 20 Abs. 3"
  "Ist der Verkehrsdienst unterbrochen und besteht überhaupt oder innerhalb einer vertretbaren \
  Frist keine Möglichkeit zu seiner Fortsetzung, so bietet das Eisenbahnunternehmen so rasch wie \
  möglich einen alternativen Verkehrsdienst für die Fahrgäste an und trifft die dazu notwendigen \
  Vorkehrungen."

def art20_4 : Zitat := zitat "32021R0782" "Art. 20 Abs. 4"
  "Die Eisenbahnunternehmen informieren die betroffenen Fahrgäste darüber, wie sie eine Bestätigung \
  dafür beantragen, dass der Verkehrsdienst verspätet war, zum Verpassen eines Anschlusses geführt \
  hat oder ausgefallen ist."

def art21_2 : Zitat := zitat "32021R0782" "Art. 21 Abs. 2"
  "Buchungen und Fahrkarten werden für Personen mit Behinderungen und Personen mit eingeschränkter \
  Mobilität ohne Aufpreis angeboten. Ein Eisenbahnunternehmen, Fahrkartenverkäufer oder \
  Reiseveranstalter darf sich nicht weigern, eine Buchung einer Person mit Behinderung oder Person \
  mit eingeschränkter Mobilität zu akzeptieren oder ihr eine Fahrkarte auszustellen, oder verlangen, \
  dass sie von einer anderen Person begleitet wird, es sei denn, dies ist unbedingt erforderlich, um \
  den in Absatz 1 genannten Zugangsregeln nachzukommen."

def art22_2 : Zitat := zitat "32021R0782" "Art. 22 Abs. 2"
  "Macht ein Eisenbahnunternehmen, Fahrkartenverkäufer oder Reiseveranstalter von der \
  Ausnahmeregelung nach Artikel 21 Absatz 2 Gebrauch, so informiert es bzw. er die betroffene Person \
  mit Behinderung oder Person mit eingeschränkter Mobilität auf Anfrage innerhalb von fünf Werktagen \
  nach der Ablehnung einer Buchung oder der Ausstellung eines Fahrscheins oder der Auflage, von \
  einer anderen Person begleitet zu werden, schriftlich über die entsprechenden Gründe."

def art23_1_b : Zitat := zitat "32021R0782" "Art. 23 Abs. 1"
  "Schreibt ein Eisenbahnunternehmen gemäß Artikel 21 Absatz 2 vor, dass ein Fahrgast im Zug \
  begleitet werden muss, so hat die Begleitperson Anspruch auf kostenlose Mitreise und – nach \
  Möglichkeit – einen Sitzplatz neben der Person mit Behinderung oder Person mit eingeschränkter \
  Mobilität."

def art23_1_e : Zitat := zitat "32021R0782" "Art. 23 Abs. 1"
  "Wurde der Hilfebedarf gemäß Artikel 24 Buchstabe a im Voraus gemeldet, so stellt der \
  Bahnhofsbetreiber oder das Eisenbahnunternehmen sicher, dass die angeforderte Hilfeleistung \
  erbracht wird."

def art24_a : Zitat := zitat "32021R0782" "Art. 24"
  "Die Hilfeleistung wird unter der Voraussetzung erbracht, dass der Hilfebedarf des Fahrgasts dem \
  Eisenbahnunternehmen, dem Bahnhofsbetreiber, dem Fahrkartenverkäufer oder dem Reiseveranstalter, \
  bei dem die Fahrkarte erworben wurde, oder gegebenenfalls der zentralen Anlaufstelle gemäß \
  Buchstabe f spätestens 24 Stunden vor dem Zeitpunkt, zu dem die Hilfeleistung benötigt wird, \
  gemeldet wird."

def art24_a_uebergang : Zitat := zitat "32021R0782" "Art. 24"
  "Mitgliedstaaten können eine Verlängerung der in den Unterabsätzen 1, 2 und 3 genannten \
  24-Stunden-Frist für Meldungen auf bis zu 36 Stunden genehmigen, jedoch nicht über den 30. Juni \
  2026 hinaus."

def art24_c : Zitat := zitat "32021R0782" "Art. 24"
  "Ist keine Meldung nach Buchstabe a erfolgt, so bemühen sich das Eisenbahnunternehmen und der \
  Bahnhofsbetreiber nach besten Kräften, die Hilfeleistung so zu erbringen, dass die Person mit \
  Behinderung oder Person mit eingeschränkter Mobilität ihre Reise durchführen kann."

def art24_e : Zitat := zitat "32021R0782" "Art. 24"
  "Eine Hilfeleistung wird nur erbracht, wenn sich die Person mit Behinderung oder Person mit \
  eingeschränkter Mobilität zu dem Zeitpunkt, der von dem die Hilfeleistung erbringenden \
  Eisenbahnunternehmen oder Bahnhofsbetreiber festgelegt wurde, an dem festgelegten Ort einfindet. \
  Der festgelegte Zeitpunkt darf höchstens 60 Minuten vor der fahrplanmäßigen Abfahrtzeit oder vor \
  dem Zeitpunkt liegen, zu dem alle Fahrgäste ersucht werden, anwesend zu sein. Wenn kein Zeitpunkt \
  festgelegt wurde, zu dem sich die Person mit Behinderung oder Person mit eingeschränkter Mobilität \
  einfinden soll, hat sich diese Person spätestens 30 Minuten vor der fahrplanmäßigen Abfahrtzeit \
  oder vor dem Zeitpunkt, zu dem alle Fahrgäste ersucht werden, anwesend zu sein, an dem festgelegten \
  Ort einzufinden."

def art28_1 : Zitat := zitat "32021R0782" "Art. 28 Abs. 1"
  "Jedes Eisenbahnunternehmen und jeder Betreiber eines Bahnhofs mit im Jahresdurchschnitt mehr als \
  10 000 Fahrgästen pro Tag richtet ein Verfahren zur Beschwerdebearbeitung im Zusammenhang mit den \
  unter diese Verordnung fallenden Rechten und Pflichten in ihren jeweiligen Zuständigkeitsbereichen \
  ein."

def art28_1_kap3 : Zitat := zitat "32021R0782" "Art. 28 Abs. 1"
  "Dieses Verfahren gilt nicht für die Zwecke des Kapitels III."

def art28_2 : Zitat := zitat "32021R0782" "Art. 28 Abs. 2"
  "Eine solche Beschwerde muss innerhalb von drei Monaten nach dem Vorfall, auf den sich die \
  Beschwerde bezieht, eingereicht werden. Der Adressat gibt innerhalb eines Monats nach Eingang der \
  Beschwerde eine mit Gründen versehene Antwort oder teilt – in begründeten Fällen – dem Fahrgast \
  mit, dass innerhalb eines Zeitraums von höchstens drei Monaten ab dem Tag des Eingangs der \
  Beschwerde Antwort ergeht."

def art33_1 : Zitat := zitat "32021R0782" "Art. 33 Abs. 1"
  "kann der Fahrgast, nachdem er erfolglos Beschwerde nach Artikel 28 beim Eisenbahnunternehmen oder \
  Bahnhofsbetreiber eingereicht hat, binnen drei Monaten nach Erhalt der Information, dass die \
  ursprüngliche Beschwerde zurückgewiesen wird, Beschwerde bei der nationalen Durchsetzungsstelle \
  oder bei jeder anderen nach Absatz 2 des vorliegenden Artikels benannten Stelle einlegen. Wenn \
  binnen drei Monaten nach Einreichung der ursprünglichen Beschwerde keine Antwort ergeht, hat der \
  Fahrgast das Recht, bei der nationalen Durchsetzungsstelle oder bei jeder anderen nach Absatz 2 \
  benannten Stelle Beschwerde einzulegen."

def art33_3 : Zitat := zitat "32021R0782" "Art. 33 Abs. 3"
  "Die nationale Durchsetzungsstelle oder jede andere nach Absatz 2 benannte Stelle bestätigt den \
  Eingang der Beschwerde innerhalb von zwei Wochen nach deren Empfang. Das Beschwerdeverfahren darf \
  ab dem Zeitpunkt der Eröffnung der Beschwerdeakte höchstens drei Monate dauern. In komplizierten \
  Fällen kann die Stelle diese Dauer auf sechs Monate verlängern. In diesem Fall unterrichtet sie \
  die Fahrgäste über die Gründe der Verlängerung und die voraussichtlich benötigte Zeit bis zum \
  Abschluss des Verfahrens. Nur Verfahren, die ein Gerichtsverfahren umfassen, dürfen länger als \
  sechs Monate dauern."

-- Hilfeleistungen und Unterbringung (Art. 20) --

/-- Art. 20 Abs. 1: Besteht die Informationspflicht über Situation und geschätzte Abfahrts- und
    Ankunftszeiten? Gilt bei jeder Verspätung (`≥ 1` Minute) oder bei Zugausfall — also ohne
    60-Minuten-Schwelle. -/
def informationspflichtArt20Abs1 (verspaetungMin : Nat) (zugausfall : Bool) : Bool :=
  zugausfall || verspaetungMin ≥ 1

/-- Art. 20 Abs. 2 Einleitung: Ist der Schwellenwert für unentgeltliche Hilfeleistungen erreicht
    (Verspätung ≥ 60 Minuten oder Zugausfall)? -/
def hilfeleistungAusgeloestArt20Abs2 (verspaetungMin : Nat) (zugausfall : Bool) : Bool :=
  zugausfall || verspaetungMin ≥ 60

/-- Art. 20 Abs. 2 Buchst. a: Besteht ein Anspruch auf kostenlose Mahlzeiten und Erfrischungen in
    angemessenem Verhältnis zur Wartezeit?
    * Gilt ausdrücklich auch bei außergewöhnlichen Umständen nach Art. 19 Abs. 10 (Art. 20 Abs. 2
      kennt hierfür keinen Ausschluss).
    * Ob Mahlzeiten/Erfrischungen verfügbar oder vernünftigerweise lieferbar sind und welches Maß
      zur Wartezeit „angemessen“ ist, hängt an Tatsachen und Wertungen (`none` → `offen`). -/
def mahlzeitenAnspruchArt20Abs2a (verspaetungMin : Nat) (zugausfall : Bool)
    (verfuegbarOderVernuenftigerweiseLieferbar : Option Bool) : Ergebnis :=
  if !hilfeleistungAusgeloestArt20Abs2 verspaetungMin zugausfall then .nein
  else match verfuegbarOderVernuenftigerweiseLieferbar with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Art. 20 Abs. 2 Buchst. b: Besteht ein Anspruch auf kostenlose Unterbringung (Hotel oder
    anderweitige Unterkunft samt Transfer) für die `angefragteNacht` (1-basiert: 1., 2., 3., 4.
    Nacht)?
    * **Wichtige Abgrenzung zu Art. 19 Abs. 10:** Außerordentliche Umstände nach Art. 19 Abs. 10
      heben den Anspruch auf Unterbringung *nicht* auf, sondern erlauben dem Eisenbahnunternehmen
      lediglich, die Dauer der Unterbringung auf **höchstens drei Nächte** zu begrenzen (Art. 20
      Abs. 2 Buchst. b Satz 2).
    * Liegt kein Fall des Art. 19 Abs. 10 vor (z. B. betriebsinterne Störung oder Streik des eigenen
      Personals), greift die 3-Nächte-Begrenzung nicht — auch die 4. Nacht ist zu gewähren.
    * `praktischDurchfuehrbar` ist Tatsachen- und Wertungsfrage (`none` → `offen`). -/
def unterbringungAnspruchArt20Abs2b (verspaetungMin : Nat) (zugausfall : Bool)
    (uebernachtungNotwendig : Bool) (angefragteNacht : Nat)
    (praktischDurchfuehrbar : Option Bool)
    (ursache : VerspaetungsUrsache)
    (nachweisKausalitaet sorgfaltUndUnvermeidbarkeit : Option Bool)
    (unternehmenBegrenztAufDreiNaechte : Bool) : Ergebnis :=
  if !hilfeleistungAusgeloestArt20Abs2 verspaetungMin zugausfall
      || !uebernachtungNotwendig || angefragteNacht = 0 then .nein
  else match praktischDurchfuehrbar with
    | some false => .nein
    | none => .offen
    | some true =>
      if angefragteNacht ≤ 3 || !unternehmenBegrenztAufDreiNaechte then .ja
      else
        match unternehmenVonEntschaedigungBefreit ursache nachweisKausalitaet
            sorgfaltUndUnvermeidbarkeit with
        | .ja => .nein
        | .nein => .ja
        | .offen => .offen

/-- Art. 20 Abs. 2 Buchst. c: Anspruch auf kostenlose Beförderung von einem auf der Strecke
    blockierten Zug zum Bahnhof, alternativen Abfahrtsort oder Zielort. -/
def weiterbefoerderungBlockierterZugArt20Abs2c (verspaetungMin : Nat) (zugausfall : Bool)
    (zugAufStreckeBlockiert : Bool) (praktischDurchfuehrbar : Option Bool) : Ergebnis :=
  if !hilfeleistungAusgeloestArt20Abs2 verspaetungMin zugausfall || !zugAufStreckeBlockiert then
    .nein
  else match praktischDurchfuehrbar with
    | some true => .ja
    | some false => .nein
    | none => .offen

-- Rechte von Personen mit Behinderungen und eingeschränkter Mobilität (Art. 21 bis 24) --

/-- Art. 21 Abs. 2: Darf ein Eisenbahnunternehmen, Fahrkartenverkäufer oder Reiseveranstalter eine
    Buchung/Fahrkarte für eine PRM ablehnen oder eine Begleitperson vorschreiben?
    Grundsätzlich verboten (`.nein`), es sei denn, dies ist unbedingt erforderlich, um den
    nichtdiskriminierenden Zugangsregeln nach Art. 21 Abs. 1 nachzukommen (`none` → `offen`). -/
def prmAblehnungOderBegleitauflageZulaessig (unbedingtErforderlichNachZugangsregeln : Option Bool) :
    Ergebnis :=
  match unbedingtErforderlichNachZugangsregeln with
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Art. 22 Abs. 2: Wurde die auf Anfrage geschuldete schriftliche Begründung für eine Ablehnung
    oder Begleitauflage nach Art. 21 Abs. 2 fristgerecht binnen fünf Werktagen erteilt? -/
def prmBegruendungsfristEingehalten (werktageNachAnfrage : Nat) : Bool :=
  werktageNachAnfrage ≤ 5

/-- Art. 23 Abs. 1 Buchst. b: Hat eine Begleitperson Anspruch auf kostenlose Mitreise, wenn das
    Eisenbahnunternehmen die Begleitung gemäß Art. 21 Abs. 2 vorgeschrieben hat? -/
def begleitpersonKostenlosArt23Abs1b (begleitungNachArt21Vorgeschrieben : Bool) : Bool :=
  begleitungNachArt21Vorgeschrieben

/-- Art. 24 Buchst. a UAbs. 4: Ist eine mitgliedstaatliche Genehmigung zur Verlängerung der
    24-Stunden-Voranmeldefrist zulässig? Nur bis höchstens 36 Stunden und nicht über den
    30. Juni 2026 hinaus. -/
def prmVerlaengerungBis36hZulaessig (stichtag : DatumZahl) (fristStunden : Nat) : Bool :=
  stichtag ≥ 20230607 && stichtag ≤ 20260630 && fristStunden ≥ 24 && fristStunden ≤ 36

/-- Art. 24 Buchst. e: Genügt der vom Unternehmen/Bahnhofsbetreiber festgelegte Einfindungszeitpunkt
    (sofern festgelegt: höchstens 60 Minuten vor Abfahrt) und hat sich die PRM rechtzeitig eingefunden
    (bei Festlegung rechtzeitig zum festgelegten Zeitpunkt, ohne Festlegung spätestens 30 Minuten vor
    Abfahrt)? -/
def prmEinfindungszeitFestlegungZulaessig (festgelegtMinVorAbfahrt : Nat) : Bool :=
  festgelegtMinVorAbfahrt ≤ 60

def prmRechtzeitigEingefunden (festgelegtMinVorAbfahrt : Option Nat)
    (tatsaechlichMinVorAbfahrt : Nat) : Bool :=
  match festgelegtMinVorAbfahrt with
  | some soll =>
    let wirksam := min soll 60
    tatsaechlichMinVorAbfahrt ≥ wirksam
  | none => tatsaechlichMinVorAbfahrt ≥ 30

/-- Art. 23 Abs. 1 Buchst. e und Art. 24 Buchst. a, c, e: Besteht ein gesicherter Anspruch auf
    kostenlose Hilfeleistung am Bahnhof/Zug nach rechtzeitiger Voranmeldung?
    * Regelfrist nach Art. 24 Buchst. a: **spätestens 24 Stunden** vor Hilfebedarf.
    * Bis zum **30. Juni 2026** kann ein Mitgliedstaat die Frist auf bis zu **36 Stunden** verlängert
      haben (ab 1. Juli 2026 gilt unionsweit zwingend die 24-Stunden-Frist).
    * Wurde die Voranmeldefrist versäumt (oder gar nicht gemeldet), führt dies nach Art. 24 Buchst. c
      nicht zur schlichten Ablehnung, sondern zu einer Bemühenspflicht „nach besten Kräften“
      (`offen`). -/
def prmHilfeleistungGesichertArt24 (stichtag : DatumZahl)
    (msGenehmigteFristStunden : Option Nat) (vorlaufMeldungStunden : Nat)
    (festgelegtMinVorAbfahrt : Option Nat) (tatsaechlichMinVorAbfahrt : Nat) : Ergebnis :=
  if stichtag < 20230607 then .nein
  else if !prmRechtzeitigEingefunden festgelegtMinVorAbfahrt tatsaechlichMinVorAbfahrt then .nein
  else
    let massgeblicheFristStunden : Nat :=
      match msGenehmigteFristStunden with
      | some f =>
        if prmVerlaengerungBis36hZulaessig stichtag f then f else 24
      | none => 24
    if vorlaufMeldungStunden ≥ massgeblicheFristStunden then .ja
    else .offen -- Art. 24 Buchst. c: Bemühenspflicht nach besten Kräften

-- Beschwerden und nationale Durchsetzungsstellen (Art. 28 und Art. 33) --

/-- Adressat der Pflicht zur Einrichtung eines Beschwerdeverfahrens nach Art. 28 Abs. 1. -/
inductive BeschwerdeAdressat where
  | eisenbahnunternehmen
  | bahnhofsbetreiber (jahresdurchschnittFahrgaesteProTag : Nat)
deriving DecidableEq, Repr

/-- Art. 28 Abs. 1: Muss der Adressat ein Beschwerdebearbeitungsverfahren einrichten (für Rechte und
    Pflichten außerhalb des Kapitels III)?
    Jedes Eisenbahnunternehmen ist verpflichtet; Bahnhofsbetreiber sind es bei im Jahresdurchschnitt
    **mehr als 10 000 Fahrgästen pro Tag** (`> 10000`). -/
def beschwerdeverfahrenPflichtArt28Abs1 (adressat : BeschwerdeAdressat)
    (betrifftKapitelIII : Bool) : Bool :=
  if betrifftKapitelIII then false
  else match adressat with
    | .eisenbahnunternehmen => true
    | .bahnhofsbetreiber tagesschnitt => tagesschnitt > 10000

/-- Art. 28 Abs. 2 Satz 2: Wurde die Beschwerde beim Eisenbahnunternehmen oder Bahnhofsbetreiber
    fristgerecht innerhalb von drei Monaten nach dem Vorfall eingereicht? -/
def beschwerdeEinreichungFristgerechtArt28 (monateNachVorfall : Nat) : Bool :=
  monateNachVorfall ≤ 3

/-- Art. 28 Abs. 2 Satz 3: Wurde die Beschwerde fristgerecht beantwortet?
    * Regelfrist: innerhalb von **1 Monat** nach Eingang mit Gründen versehene Antwort (`.ja`).
    * Verlängerung auf höchstens **3 Monate**: nur in „begründeten Fällen“ und bei entsprechender
      Zwischenmitteilung an den Fahrgast (`begruendeterFall = none` → `offen`).
    * Über 3 Monate hinaus stets verspätet (`.nein`). -/
def beschwerdeAntwortFristgerechtArt28 (monateNachEingang : Nat)
    (zwischenmitteilungErfolgt : Bool) (begruendeterFall : Option Bool) : Ergebnis :=
  if monateNachEingang ≤ 1 then .ja
  else if monateNachEingang > 3 || !zwischenmitteilungErfolgt then .nein
  else match begruendeterFall with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Stand der ursprünglichen Beschwerde nach Art. 28 für die Zulässigkeit einer Beschwerde bei der
    nationalen Durchsetzungsstelle nach Art. 33 Abs. 1. -/
inductive ErstbeschwerdeStand where
  /-- Ursprüngliche Beschwerde wurde zurückgewiesen; `monateSeitErhaltZurueckweisung` vergangen. -/
  | zurueckgewiesen (monateSeitErhaltZurueckweisung : Nat)
  /-- Keine Antwort seit Einreichung der ursprünglichen Beschwerde; `monateSeitEinreichung` vergangen. -/
  | keineAntwort (monateSeitEinreichung : Nat)
deriving DecidableEq, Repr

/-- Art. 33 Abs. 1: Ist die Beschwerde bei der nationalen Durchsetzungsstelle (oder sonstigen nach
    Abs. 2 benannten Stelle) nach erfolgloser Erstbeschwerde gemäß Art. 28 zulässig?
    * Bei Zurückweisung: binnen **3 Monaten** nach Erhalt der Zurückweisung (`≤ 3`).
    * Bei Untätigkeit: wenn binnen **3 Monaten** nach Einreichung der Erstbeschwerde keine Antwort
      erging (`≥ 3`). -/
def durchsetzungsstelleBeschwerdeArt33Abs1 : ErstbeschwerdeStand → Bool
  | .zurueckgewiesen monate => monate ≤ 3
  | .keineAntwort monate => monate ≥ 3

/-- Art. 33 Abs. 3 Satz 1: Erfolgte die Eingangsbestätigung der nationalen Durchsetzungsstelle
    fristgerecht innerhalb von zwei Wochen nach Empfang? -/
def eingangsbestaetigungFristgerechtArt33 (wochenNachEmpfang : Nat) : Bool :=
  wochenNachEmpfang ≤ 2

/-- Art. 33 Abs. 3 Sätze 2 bis 5: Hält die nationale Durchsetzungsstelle die zulässige
    Verfahrensdauer ab Eröffnung der Beschwerdeakte ein?
    * Regeldauer: höchstens **3 Monate**.
    * Verlängerung auf höchstens **6 Monate**: nur in „komplizierten Fällen“ bei Unterrichtung des
      Fahrgasts über Gründe und voraussichtliche Dauer (`komplizierterFall = none` → `offen`).
    * Länger als 6 Monate ist nur zulässig, wenn das Verfahren ein Gerichtsverfahren umfasst.
    * Hinweis: Ist die Stelle zugleich eine alternative Streitbeilegungsstelle nach RL 2013/11/EU,
      gehen deren Fristen vor (Art. 33 Abs. 3 Satz 6, hier nicht modelliert). -/
def durchsetzungsstelleVerfahrensdauerArt33 (monateSeitAkteneroeffnung : Nat)
    (unterrichtungErfolgt : Bool) (komplizierterFall : Option Bool)
    (umfasstGerichtsverfahren : Bool) : Ergebnis :=
  if monateSeitAkteneroeffnung ≤ 3 then .ja
  else if monateSeitAkteneroeffnung ≤ 6 then
    if !unterrichtungErfolgt then .nein
    else match komplizierterFall with
      | some true => .ja
      | some false => .nein
      | none => .offen
  else if umfasstGerichtsverfahren then .ja
  else .nein

-- Schwellen-, Grenz- und Struktursätze --

theorem art20_hilfeleistungen_und_drei_naechte_grenze :
    -- Art. 20 Abs. 1: Informationspflicht schon ab 1 Min. Verspätung oder Zugausfall
    informationspflichtArt20Abs1 0 false = false ∧
    informationspflichtArt20Abs1 1 false = true ∧
    informationspflichtArt20Abs1 0 true = true ∧
    -- Art. 20 Abs. 2: 59/60-Minuten-Schwelle sowie Zugausfall ohne 60-Min.-Schwelle
    mahlzeitenAnspruchArt20Abs2a 59 false (some true) = .nein ∧
    mahlzeitenAnspruchArt20Abs2a 60 false (some true) = .ja ∧
    mahlzeitenAnspruchArt20Abs2a 0 true (some true) = .ja ∧
    mahlzeitenAnspruchArt20Abs2a 60 false none = .offen ∧
    -- Art. 20 Abs. 2 Buchst. b: 3-Nächte-Begrenzung NUR bei Art. 19 Abs. 10 (3 vs. 4 Nächte)
    unterbringungAnspruchArt20Abs2b 60 false true 3 (some true) .aussergewoehnlicheUmstaendeAbs10a
      (some true) (some true) true = .ja ∧
    unterbringungAnspruchArt20Abs2b 60 false true 4 (some true) .aussergewoehnlicheUmstaendeAbs10a
      (some true) (some true) true = .nein ∧
    -- Bei fehlender Ausübung der Begrenzung auch 4. Nacht .ja
    unterbringungAnspruchArt20Abs2b 60 false true 4 (some true) .aussergewoehnlicheUmstaendeAbs10a
      (some true) (some true) false = .ja ∧
    -- Bei Streik des eigenen Personals (KEIN Art. 19 Abs. 10!) gilt die 3-Nächte-Begrenzung NICHT
    unterbringungAnspruchArt20Abs2b 60 false true 4 (some true) .streikEigenesPersonal
      (some true) (some true) true = .ja ∧
    -- Ungeklärte praktische Durchführbarkeit oder ungeklärte Sorgfalt → offen
    unterbringungAnspruchArt20Abs2b 60 false true 1 none .betriebsintern none none false = .offen ∧
    unterbringungAnspruchArt20Abs2b 60 false true 4 (some true) .aussergewoehnlicheUmstaendeAbs10a
      (some true) none true = .offen ∧
    -- Art. 20 Abs. 2 Buchst. c: blockierter Zug auf Strecke
    weiterbefoerderungBlockierterZugArt20Abs2c 59 false true (some true) = .nein ∧
    weiterbefoerderungBlockierterZugArt20Abs2c 60 false true (some true) = .ja := by
  decide

theorem prm_24h_36h_und_einfindungsfristen :
    -- Art. 21 Abs. 2, Art. 22 Abs. 2 (5/6 Werktage), Art. 23 Abs. 1 Buchst. b
    prmAblehnungOderBegleitauflageZulaessig (some false) = .nein ∧
    prmAblehnungOderBegleitauflageZulaessig (some true) = .ja ∧
    prmAblehnungOderBegleitauflageZulaessig none = .offen ∧
    prmBegruendungsfristEingehalten 5 = true ∧
    prmBegruendungsfristEingehalten 6 = false ∧
    begleitpersonKostenlosArt23Abs1b true = true ∧
    -- Art. 24 Buchst. a: 24-Stunden-Regel (23 vs. 24 Stunden; 23h → Bemühenspflicht .offen)
    prmHilfeleistungGesichertArt24 20260701 none 23 none 30 = .offen ∧
    prmHilfeleistungGesichertArt24 20260701 none 24 none 30 = .ja ∧
    -- Art. 24 Buchst. a UAbs. 4: 36-Stunden-Übergangsfrist bis 30. Juni 2026 (20260630 vs. 20260701)
    prmVerlaengerungBis36hZulaessig 20260630 36 = true ∧
    prmVerlaengerungBis36hZulaessig 20260630 37 = false ∧
    prmVerlaengerungBis36hZulaessig 20260701 36 = false ∧
    prmHilfeleistungGesichertArt24 20260630 (some 36) 35 none 30 = .offen ∧
    prmHilfeleistungGesichertArt24 20260630 (some 36) 36 none 30 = .ja ∧
    -- Ab 1. Juli 2026 gilt 36h-Verlängerung nicht mehr → 24h reichen für .ja
    prmHilfeleistungGesichertArt24 20260701 (some 36) 24 none 30 = .ja ∧
    -- Art. 24 Buchst. e: Einfindungsfrist (60/61 bei Festlegung; 29/30 ohne Festlegung)
    prmEinfindungszeitFestlegungZulaessig 60 = true ∧
    prmEinfindungszeitFestlegungZulaessig 61 = false ∧
    prmHilfeleistungGesichertArt24 20260701 none 24 none 29 = .nein ∧
    prmHilfeleistungGesichertArt24 20260701 none 24 none 30 = .ja ∧
    prmHilfeleistungGesichertArt24 20260701 none 24 (some 60) 59 = .nein ∧
    prmHilfeleistungGesichertArt24 20260701 none 24 (some 60) 60 = .ja := by
  decide

theorem art28_und_art33_beschwerdefristen :
    -- Art. 28 Abs. 1: > 10 000 Fahrgäste pro Tag (10000 vs. 10001) und Ausschluss Kapitel III
    beschwerdeverfahrenPflichtArt28Abs1 .eisenbahnunternehmen false = true ∧
    beschwerdeverfahrenPflichtArt28Abs1 .eisenbahnunternehmen true = false ∧
    beschwerdeverfahrenPflichtArt28Abs1 (.bahnhofsbetreiber 10000) false = false ∧
    beschwerdeverfahrenPflichtArt28Abs1 (.bahnhofsbetreiber 10001) false = true ∧
    -- Art. 28 Abs. 2: 3-Monats-Einreichungsfrist (3 vs. 4)
    beschwerdeEinreichungFristgerechtArt28 3 = true ∧
    beschwerdeEinreichungFristgerechtArt28 4 = false ∧
    -- Art. 28 Abs. 2: 1-Monats-Regelantwortfrist und max. 3 Monate bei begründetem Fall (1/2, 3/4)
    beschwerdeAntwortFristgerechtArt28 1 false none = .ja ∧
    beschwerdeAntwortFristgerechtArt28 2 false (some true) = .nein ∧
    beschwerdeAntwortFristgerechtArt28 2 true (some true) = .ja ∧
    beschwerdeAntwortFristgerechtArt28 2 true none = .offen ∧
    beschwerdeAntwortFristgerechtArt28 3 true (some true) = .ja ∧
    beschwerdeAntwortFristgerechtArt28 4 true (some true) = .nein ∧
    -- Art. 33 Abs. 1: Durchsetzungsstelle binnen 3 Monaten nach Zurückweisung bzw. nach 3 Monaten Untätigkeit
    durchsetzungsstelleBeschwerdeArt33Abs1 (.zurueckgewiesen 3) = true ∧
    durchsetzungsstelleBeschwerdeArt33Abs1 (.zurueckgewiesen 4) = false ∧
    durchsetzungsstelleBeschwerdeArt33Abs1 (.keineAntwort 2) = false ∧
    durchsetzungsstelleBeschwerdeArt33Abs1 (.keineAntwort 3) = true ∧
    -- Art. 33 Abs. 3: Eingangsbestätigung 2 Wochen (2 vs. 3) und Verfahrensdauer 3/4 sowie 6/7 Monate
    eingangsbestaetigungFristgerechtArt33 2 = true ∧
    eingangsbestaetigungFristgerechtArt33 3 = false ∧
    durchsetzungsstelleVerfahrensdauerArt33 3 false none false = .ja ∧
    durchsetzungsstelleVerfahrensdauerArt33 4 false (some true) false = .nein ∧
    durchsetzungsstelleVerfahrensdauerArt33 4 true (some true) false = .ja ∧
    durchsetzungsstelleVerfahrensdauerArt33 4 true none false = .offen ∧
    durchsetzungsstelleVerfahrensdauerArt33 6 true (some true) false = .ja ∧
    durchsetzungsstelleVerfahrensdauerArt33 7 true (some true) false = .nein ∧
    durchsetzungsstelleVerfahrensdauerArt33 7 true (some true) true = .ja := by
  decide

/-- Art. 20 Abs. 2 Buchst. b i. V. m. Art. 19 Abs. 10 UAbs. 2: Bei einem Streik des eigenen
    Personals greift die 3-Nächte-Begrenzung für keine notwendige Übernachtung. -/
theorem unterbringung_ohne_drei_naechte_grenze_bei_eigenstreik (v n : Nat) (k s : Option Bool)
    (b : Bool) (hv : v ≥ 60) (hn : n ≥ 1) :
    unterbringungAnspruchArt20Abs2b v false true n (some true) .streikEigenesPersonal k s b = .ja := by
  unfold unterbringungAnspruchArt20Abs2b hilfeleistungAusgeloestArt20Abs2
    unternehmenVonEntschaedigungBefreit
  have h1 : ¬ n = 0 := by omega
  simp [h1, hv]

end EuLawLean.Bahn
