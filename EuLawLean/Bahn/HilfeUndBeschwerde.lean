import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.Bahn.GeltungUndDurchgang
import EuLawLean.Bahn.VerspaetungUndEntschaedigung

/-!
# Bahnfahrgastrechte: Hilfeleistungen, PRM-Rechte und Beschwerden (Art. 20–24, 28, 33 VO (EU) 2021/782)

Fassung: Amtsblatt der EU L 172 vom 17. 5. 2021, S. 1 (`32021R0782`, Neufassung).

Modelliert:
* Art. 3 Nr. 17 sowie Art. 20 Abs. 1 und 2 (Abs. 3 und 4 nur wörtlich zitiert, ohne eigenes
  Entscheidungsmodell): Legaldefinition der Verspätung („tatsächlichen oder erwarteten Ankunft am
  Zielbahnhof“, Art. 3 Nr. 17); unverzügliche Informationspflicht bei jeder Verspätung oder bei
  Zugausfall (Abs. 1); unentgeltliche Hilfeleistungen ab 60 Minuten Verspätung oder bei Zugausfall
  (Abs. 2), nämlich Mahlzeiten und Erfrischungen in angemessenem Verhältnis zur Wartezeit
  (Buchst. a), Hotel- oder anderweitige Unterkunftsgewährung samt Transfer bei notwendiger
  Übernachtung mit der **3-Nächte-Begrenzung** ausschließlich bei Umständen nach Art. 19 Abs. 10
  (Buchst. b Satz 2) sowie Beförderung von einem auf der Strecke blockierten Zug (Buchst. c);
  ergänzend ausdrückliche Lesarten-Modellierung der **zeitlichen Auslösung** (Ist-Verspätung
  einschließlich laufender Fahrplanabweichung unterwegs vs. Prognose nach Art. 3 Nr. 17) in
  Art. 20 Abs. 1–2 für Buchst. a–c (`LesartHilfeleistungsZeitpunktArt20Abs2`,
  `HilfeleistungsZeitpunktFall`, `tatsaechlicheVerspaetungMin`,
  `hilfeleistungAusgeloestNachZeitpunktArt20Abs2`, `mahlzeitenAnspruchNachZeitpunktArt20Abs2a`,
  `unterbringungAnspruchNachZeitpunktArt20Abs2b`,
  `weiterbefoerderungBlockierterZugNachZeitpunktArt20Abs2c`).
* Art. 21 Abs. 2, Art. 22 Abs. 2, Art. 23 Abs. 1 und Art. 24 Buchst. a, c und e:
  Beförderungsanspruch für Personen mit Behinderungen und Personen mit eingeschränkter Mobilität
  (PRM) **ohne Aufpreis** (Art. 21 Abs. 2 Satz 1), eng begrenzter Ablehnungs- und Begleitvorbehalt
  (Art. 21 Abs. 2 Satz 2) samt 5-Werktags-Frist für die schriftliche Begründung ab Ablehnung oder
  Auflage (Art. 22 Abs. 2) und kostenloser Mitreise einer vorgeschriebenen Begleitperson (Art. 23
  Abs. 1 Buchst. b); **24-Stunden-Voranmeldefrist** (Art. 24 Buchst. a) samt befristeter
  mitgliedstaatlicher Verlängerungsmöglichkeit auf bis zu 36 Stunden längstens bis zum 30. Juni
  2026 (Art. 24 Buchst. a UAbs. 4), Bemühenspflicht ohne Voranmeldung (Art. 24 Buchst. c) und
  Einfindungsfristen am Bahnhof (höchstens 60 Minuten bei Festlegung, sonst spätestens 30 Minuten
  vor Abfahrt, Art. 24 Buchst. e).
* Art. 28 Abs. 1 und 2: Pflicht zur Einrichtung eines Beschwerdeverfahrens für jedes
  Eisenbahnunternehmen und für Bahnhofsbetreiber mit im Jahresdurchschnitt mehr als 10 000
  Fahrgästen pro Tag (ohne Kapitel III); exakte **3-Monats-Einreichungsfrist** nach dem Vorfall
  (`VerstricheneFrist`) sowie **1-Monats-Antwortfrist** bzw. höchstens **3 Monate** bei binnen
  eines Monats ergangener begründeter Zwischenmitteilung.
* Art. 33 Abs. 1 und 3: Fristwahrung für die nachgelagerte Beschwerde bei der nationalen
  Durchsetzungsstelle binnen 3 Monaten nach Zurückweisung oder nach Ablauf von 3 Monaten ohne
  Antwort (unbeschadet des allgemeinen Beschwerderechts nach Abs. 2 und alternativer
  Streitbeilegung nach RL 2013/11/EU); Eingangsbestätigung binnen 2 Wochen (14 Tagen) sowie
  Höchstverfahrensdauer von 3 Monaten bzw. 6 Monaten in komplizierten Fällen (außer bei
  Gerichtsverfahren).

Nicht modelliert:
* Eigene Entscheidungsfunktionen für alternative Verkehrsdienste bei Unterbrechung (Art. 20 Abs. 3,
  nur wörtlich zitiert) und die Information über Verspätungsbestätigungen (Art. 20 Abs. 4, nur
  wörtlich zitiert), Abstimmung von Notfallplänen bei größeren Störungen (Art. 20 Abs. 6) sowie
  Einzelheiten der Berücksichtigung von PRM-Bedürfnissen und Assistenzhunden (Art. 20 Abs. 2
  Buchst. b Satz 3, Abs. 5).
* Zeitliche Zustandsfortschreibung über mehrere Prüfungszeitpunkte bei Art. 20 Abs. 1–2:
  `HilfeleistungsZeitpunktFall` bildet jeweils nur eine **Momentaufnahme** (*point-in-time
  snapshot*) ab; ein unter einer Prognose-Lesart bereits ausgelöster Anspruch wird bei einer
  späteren Korrektur der Prognose nach unten nicht zustandsbehaftet über Folgezeitpunkte
  fortgeschrieben. Ebenso nicht modelliert sind Einzelfragen der Kostenerstattung bei
  Selbstbeschaffung von Verpflegung oder Unterkunft, der einzelfallbezogene Angemessenheitsmaßstab
  der Verpflegung zur Wartezeit (Art. 20 Abs. 2 Buchst. a) sowie die konkrete Zielwahl zwischen
  Bahnhof, alternativem Abfahrtsort und Zielort bei Streckenblockade (Art. 20 Abs. 2 Buchst. c).
* Inhaltliche Ausgestaltung der Zugangsregeln (Art. 21 Abs. 1), Barrierefreiheitsformate nach
  RL (EU) 2019/882 und VO (EU) Nr. 1300/2014 (Art. 22 Abs. 1 und 3), Einzelheiten der
  Bahnhofs- oder Zugbesetzung (Art. 23 Abs. 1 Buchst. d bis h), Stornierungs-Bemühenspflicht von
  12 Stunden bei Mehrfahrten- oder Zeitfahrkarten (Art. 24 Buchst. a UAbs. 3), zentrale Anlaufstellen
  (Art. 24 Buchst. f), Schadensersatz für Mobilitätshilfen und Assistenzhunde (Art. 25) sowie
  Personalschulungen (Art. 26).
* Veröffentlichungspflichten und Sprachvorgaben im Beschwerdeverfahren (Art. 28 Abs. 3 und 4),
  Dienstqualitätsnormen (Art. 29), Informationspflichten über Fahrgastrechte (Art. 30),
  Zuständigkeitsabgrenzung und grenzüberschreitende Zusammenarbeit nationaler Durchsetzungsstellen
  (Art. 31, 32, Art. 33 Abs. 2, 4 bis 6, Art. 34), Vorrang der Fristen der ADR-Richtlinie
  2013/11/EU bei gleichzeitiger Benennung als AS-Stelle (Art. 33 Abs. 3 Satz 6) sowie Sanktionen
  (Art. 35).
-/

namespace EuLawLean.Bahn

open EuLawLean

-- Wörtliche Zitate --

def art3_17 : Zitat := zitat "32021R0782" "Art. 3 Nr. 17"
  "„Verspätung“ die Zeitdifferenz zwischen der planmäßigen Ankunftszeit des Fahrgasts gemäß dem \
  veröffentlichten Fahrplan und dem Zeitpunkt seiner tatsächlichen oder erwarteten Ankunft am \
  Zielbahnhof;"

def art20_1 : Zitat := zitat "32021R0782" "Art. 20 Abs. 1"
  "Bei einer Verspätung bei der Abfahrt oder der Ankunft oder einem Zugausfall sind die Fahrgäste \
  durch das Eisenbahnunternehmen oder den Bahnhofsbetreiber über die Situation und die geschätzte \
  Abfahrts- und Ankunftszeit des Verkehrsdienstes oder Ersatzverkehrsdienstes zu unterrichten, \
  sobald diese Informationen zur Verfügung stehen."

def art20_2_a : Zitat := zitat "32021R0782" "Art. 20 Abs. 2 Buchst. a"
  "Beläuft sich die Verspätung nach Absatz 1 auf 60 Minuten oder mehr oder im Falle eines \
  Zugausfalls bietet das Eisenbahnunternehmen, das den verspäteten oder ausgefallenen Dienst \
  durchführt, den Fahrgästen Folgendes kostenlos an: a) Mahlzeiten und Erfrischungen in \
  angemessenem Verhältnis zur Wartezeit, sofern sie im Zug oder im Bahnhof verfügbar oder unter \
  Berücksichtigung von Kriterien wie der Entfernung vom Lieferanten, der erforderlichen Lieferzeit \
  und der Kosten vernünftigerweise lieferbar sind;"

def art20_2_b : Zitat := zitat "32021R0782" "Art. 20 Abs. 2 Buchst. b"
  "b) die Unterbringung in einem Hotel oder einer anderweitigen Unterkunft und die Beförderung \
  zwischen dem Bahnhof und der Unterkunft in Fällen, in denen ein Aufenthalt von einer oder \
  mehreren Nächten notwendig wird oder ein zusätzlicher Aufenthalt notwendig wird, sofern dies \
  praktisch durchführbar ist. In Fällen, in denen ein solcher Aufenthalt aufgrund der in Artikel 19 \
  Absatz 10 genannten Umstände erforderlich wird, kann das Eisenbahnunternehmen die Dauer der \
  Unterbringung auf höchstens drei Nächte begrenzen. Die Barrierefreiheitsanforderungen von \
  Personen mit Behinderungen und Personen mit eingeschränkter Mobilität sowie die Bedürfnisse von \
  Assistenzhunden sind nach Möglichkeit zu berücksichtigen;"

def art20_2_c : Zitat := zitat "32021R0782" "Art. 20 Abs. 2 Buchst. c"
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

def art23_1_b : Zitat := zitat "32021R0782" "Art. 23 Abs. 1 Buchst. b"
  "Schreibt ein Eisenbahnunternehmen gemäß Artikel 21 Absatz 2 vor, dass ein Fahrgast im Zug \
  begleitet werden muss, so hat die Begleitperson Anspruch auf kostenlose Mitreise und – nach \
  Möglichkeit – einen Sitzplatz neben der Person mit Behinderung oder Person mit eingeschränkter \
  Mobilität."

def art23_1_e : Zitat := zitat "32021R0782" "Art. 23 Abs. 1 Buchst. e Satz 2"
  "Wurde der Hilfebedarf gemäß Artikel 24 Buchstabe a im Voraus gemeldet, so stellt der \
  Bahnhofsbetreiber oder das Eisenbahnunternehmen sicher, dass die angeforderte Hilfeleistung \
  erbracht wird."

def art24_a : Zitat := zitat "32021R0782" "Art. 24 Buchst. a UAbs. 1"
  "Die Hilfeleistung wird unter der Voraussetzung erbracht, dass der Hilfebedarf des Fahrgasts dem \
  Eisenbahnunternehmen, dem Bahnhofsbetreiber, dem Fahrkartenverkäufer oder dem Reiseveranstalter, \
  bei dem die Fahrkarte erworben wurde, oder gegebenenfalls der zentralen Anlaufstelle gemäß \
  Buchstabe f spätestens 24 Stunden vor dem Zeitpunkt, zu dem die Hilfeleistung benötigt wird, \
  gemeldet wird."

def art24_a_uebergang : Zitat := zitat "32021R0782" "Art. 24 Buchst. a UAbs. 4"
  "Mitgliedstaaten können eine Verlängerung der in den Unterabsätzen 1, 2 und 3 genannten \
  24-Stunden-Frist für Meldungen auf bis zu 36 Stunden genehmigen, jedoch nicht über den 30. Juni \
  2026 hinaus."

def art24_c : Zitat := zitat "32021R0782" "Art. 24 Buchst. c"
  "Ist keine Meldung nach Buchstabe a erfolgt, so bemühen sich das Eisenbahnunternehmen und der \
  Bahnhofsbetreiber nach besten Kräften, die Hilfeleistung so zu erbringen, dass die Person mit \
  Behinderung oder Person mit eingeschränkter Mobilität ihre Reise durchführen kann."

def art24_e : Zitat := zitat "32021R0782" "Art. 24 Buchst. e"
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

def art28_1_kap3 : Zitat := zitat "32021R0782" "Art. 28 Abs. 1 Satz 3"
  "Dieses Verfahren gilt nicht für die Zwecke des Kapitels III."

def art28_2 : Zitat := zitat "32021R0782" "Art. 28 Abs. 2"
  "Eine solche Beschwerde muss innerhalb von drei Monaten nach dem Vorfall, auf den sich die \
  Beschwerde bezieht, eingereicht werden. Der Adressat gibt innerhalb eines Monats nach Eingang der \
  Beschwerde eine mit Gründen versehene Antwort oder teilt – in begründeten Fällen – dem Fahrgast \
  mit, dass innerhalb eines Zeitraums von höchstens drei Monaten ab dem Tag des Eingangs der \
  Beschwerde Antwort ergeht."

def art33_1 : Zitat := zitat "32021R0782" "Art. 33 Abs. 1"
  "(1) Unbeschadet der Rechte der Verbraucher, alternative Rechtsbehelfe gemäß der Richtlinie \
  2013/11/EU des Europäischen Parlaments und des Rates (15) in Anspruch zu nehmen, kann der \
  Fahrgast, nachdem er erfolglos Beschwerde nach Artikel 28 beim Eisenbahnunternehmen oder \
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

def erwg4_schwaechere_partei : Zitat := zitat "32021R0782" "ErwG 4"
  "Insbesondere da der Fahrgast im Eisenbahnverkehr die schwächere Partei eines \
  Beförderungsvertrags ist, sollten die Rechte der Fahrgäste im Eisenbahnverkehr geschützt werden."

def erwg35_staerkung_hilfeleistungen : Zitat := zitat "32021R0782" "ErwG 35"
  "Die Stärkung der Rechte auf Entschädigung und Hilfeleistungen bei Verspätungen, verpassten \
  Anschlüssen oder Zugausfällen sollte auf dem Markt für Schienenpersonenverkehrsdienste zu \
  größeren Anreizen zum Nutzen der Fahrgäste im Eisenbahnverkehr führen."

def erwg40_notfallplaene_betreuung : Zitat := zitat "32021R0782" "ErwG 40"
  "In Zusammenarbeit mit den Infrastrukturbetreibern und Bahnhofsbetreibern sollten \
  Eisenbahnunternehmen Notfallpläne aufstellen, um die Folgen größerer Störungen so gering wie \
  möglich zu halten, indem sie festsitzende Fahrgäste angemessen informieren und betreuen."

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

-- Zeitliche Auslösung der Hilfeleistungen: Prognose vs. tatsächliche Verspätung (Art. 3 Nr. 17, Art. 20 Abs. 1–2) --

/-- Auslegungslesarten zur zeitlichen Auslösung der Hilfeleistungspflicht nach Art. 20 Abs. 2
    i. V. m. Art. 20 Abs. 1 und Art. 3 Nr. 17 VO (EU) 2021/782 („Beläuft sich die Verspätung nach
    Absatz 1 auf 60 Minuten oder mehr oder im Falle eines Zugausfalls“).

    **Legaldefinition Art. 3 Nr. 17 und Spannungsverhältnis zu Art. 20 Abs. 1:**
    * Art. 3 Nr. 17 VO (EU) 2021/782 definiert „Verspätung“ für die gesamte Verordnung als die
      Zeitdifferenz zwischen der planmäßigen Ankunftszeit und „dem Zeitpunkt seiner **tatsächlichen
      oder erwarteten Ankunft am Zielbahnhof**“. Die Legaldefinition selbst enthält somit bereits
      eine vorausschauende (Prognose-)Komponente, bezieht sich dem Wortlaut nach aber allein auf
      die Ankunft am Zielbahnhof.
    * Demgegenüber erfasst Art. 20 Abs. 1 ausdrücklich eine „Verspätung **bei der Abfahrt oder der
      Ankunft**“. Eine bloße Abfahrtsverspätung fällt begrifflich aus dem rein ankunftsbezogenen
      Wortlaut des Art. 3 Nr. 17 heraus; zugleich nennt Art. 20 Abs. 1 die „geschätzte Abfahrts-
      und Ankunftszeit“ als Informationsgegenstand.

    **Wortlautkontrast im Unionsrecht (offizielle EU-Rechtstexte):**
    * Explizite Prognose- und Unverzüglichkeitstatbestände enthalten Art. 18 Abs. 1 VO (EU)
      2021/782 („Muss entweder bei der Abfahrt oder im Falle eines verpassten Anschlusses oder
      eines Zugausfalls *vernünftigerweise davon ausgegangen werden*, dass bei Ankunft am Zielort
      gemäß Beförderungsvertrag die Verspätung 60 Minuten oder mehr betragen wird, so bietet das
      Eisenbahnunternehmen … dem Fahrgast *unverzüglich* an“), Art. 6 Abs. 1 VO (EG) Nr. 261/2004
      („Ist für ein ausführendes Luftfahrtunternehmen *nach vernünftigem Ermessen absehbar*, dass
      sich der Abflug … verzögert“) sowie Art. 17 Abs. 1 VO (EU) Nr. 1177/2010 („Muss ein Beförderer
      *vernünftigerweise davon ausgehen*, dass die Abfahrt … annulliert wird oder sich um mehr als
      90 Minuten … verzögert“).
    * **Bus-Parallele VO (EU) Nr. 181/2011:**
      - **Art. 3 Buchst. q VO (EU) Nr. 181/2011** definiert „Verspätung“ allein über die
        „**tatsächliche Abfahrt**“ („Differenz zwischen der planmäßigen Abfahrtszeit des
        Linienverkehrsdienstes gemäß dem veröffentlichten Fahrplan und dem Zeitpunkt seiner
        tatsächlichen Abfahrt“) — ein markanter Kontrast zur Bahn-Legaldefinition des Art. 3 Nr. 17
        VO (EU) 2021/782 („tatsächlichen oder *erwarteten* Ankunft am Zielbahnhof“).
      - **Art. 19 Abs. 1 VO (EU) Nr. 181/2011** verwendet für Fortsetzung der Fahrt, Weiterreise
        mit geänderter Streckenführung und Fahrpreiserstattung gleichwohl einen ausdrücklichen
        Prognose- und Unverzüglichkeitsauslöser („Muss ein Beförderer *vernünftigerweise davon
        ausgehen*, dass die Abfahrt eines Linienverkehrsdienstes von einem Busbahnhof annulliert
        wird oder sich um mehr als 120 Minuten verzögert, … bietet er den Fahrgästen *unverzüglich*
        … zur Auswahl an“).
      - **Art. 21 VO (EU) Nr. 181/2011** gewährt unentgeltliche Hilfeleistungen (Imbisse,
        Mahlzeiten/Erfrischungen, Unterbringung) ohne ausdrückliche Prognoseformel „bei
        Annullierung einer Fahrt sowie bei einer Verzögerung der Abfahrt von einem Busbahnhof von
        mehr als 90 Minuten **bei Fahrten mit einer planmäßigen Dauer von über drei Stunden**“.
    * Demgegenüber verzichtet Art. 20 Abs. 2 VO (EU) 2021/782 im Text des Absatzes 2 auf eine
      ausdrückliche Prognose- oder Unverzüglichkeitsformel und knüpft an „die Verspätung nach
      Absatz 1“ an.

    **Auslegungsleitlinien und Rechtsprechungsstand:**
    * Die (rechtlich unverbindlichen) Auslegungsleitlinien der Europäischen Kommission von 2015 zur
      Vorgängerverordnung VO (EG) Nr. 1371/2007 (ABl. C 220 vom 4.7.2015, S. 1, Abschnitte 4.3 und
      4.4.1) vertraten insbesondere bei Zugausfällen bzw. einer absehbaren Wartezeit von mehr als
      60 Minuten bis zur nächsten Abfahrt einen vorausschauenden Ansatz.
    * Eine verbindliche Entscheidung des EuGH unmittelbar zum zeitlichen Auslösezeitpunkt des
      Art. 20 Abs. 2 VO (EU) 2021/782 (bzw. des Vorgängers Art. 18 Abs. 2 VO (EG) Nr. 1371/2007)
      liegt nicht vor (EuGH, Urt. v. 26.9.2013, C-509/11, *ÖBB-Personenverkehr*, betrifft die
      Fahrpreisentschädigung).

    **Erwägungsgründe sowie Abfahrts- und Ankunftsbezug:**
    * Die VO (EU) 2021/782 enthält keinen speziellen Erwägungsgrund zum Auslösezeitpunkt des
      Art. 20 Abs. 2; ErwG 4 (Schutz der schwächeren Vertragspartei), ErwG 35 (Stärkung der Rechte
      auf Entschädigung und Hilfeleistungen) und ErwG 40 (Notfallpläne zur angemessenen
      Information und Betreuung festsitzender Fahrgäste) formulieren allgemeine Schutz-, Anreiz-
      und Betreuungsziele.
    * Art. 20 Abs. 1 und 2 erfassen wörtlich „eine Verspätung bei der **Abfahrt** oder der
      **Ankunft**“. Eine Abfahrtsverspätung von ≥ 60 Minuten löst die Hilfeleistungspflicht daher
      unabhängig davon aus, ob die Ankunftsverspätung am Zielort später (z. B. durch Aufholen auf
      der Strecke) unter 60 Minuten bleibt — anders als die rein ankunftsbezogene Entschädigung
      nach Art. 19 Abs. 1 und das Zielverspätungs-Wahlrecht nach Art. 18 Abs. 1. -/
inductive LesartHilfeleistungsZeitpunktArt20Abs2 where
  /-- **Ist-Verspätungs-Lesart:** Verlangt eine bereits tatsächlich eingetretene Verspätung von
      mindestens 60 Minuten (`tatsaechlicheVerspaetungMin f ≥ 60`).
      * Hinweis: Diese Lesart ist **nicht** „die“ einzige Wortlautlesart, da die Legaldefinition
        des Art. 3 Nr. 17 unter „Verspätung“ auch die „erwartete Ankunft am Zielbahnhof“ fasst.
      * Sie stützt sich auf (1) den Indikativ Präsens in Art. 20 Abs. 2 („Beläuft sich die
        Verspätung nach Absatz 1 auf 60 Minuten oder mehr“), (2) das Spannungsverhältnis zu
        Art. 20 Abs. 1, der ausdrücklich auch eine „Verspätung bei der Abfahrt“ (außerhalb der
        rein ankunftsbezogenen Definition des Art. 3 Nr. 17) erfasst, sowie (3) den Umkehrschluss
        (*argumentum e contrario*) zum ausdrücklichen Prognose- und Unverzüglichkeitstatbestand in
        Art. 18 Abs. 1.
      * Vor planmäßiger Abfahrt (`tats = 0`) oder in den ersten 59 tatsächlichen
        Verspätungsminuten — ebenso bei einer frischen Streckenblockade unterwegs mit noch unter
        60 Minuten aufgelaufener Fahrplanabweichung — entsteht unter dieser Lesart trotz hoher
        Prognose (z. B. 180 Min.) noch kein Anspruch. -/
  | istVerspaetung60Min
  /-- **Vermittelnde Eintritt-mit-Prognose-Lesart (dogmatische Modellkonstruktion):** Verbindet
      eine wortlautnahe Anknüpfung an „bei einer Verspätung [bei der Abfahrt]“ in Art. 20 Abs. 1 —
      die verlangt, dass die planmäßige Zeit tatsächlich überschritten bzw. unterwegs bereits eine
      reale Fahrplanabweichung eingetreten ist (`tatsaechlicheVerspaetungMin f ≥ 1`) — mit der
      vorausschauenden Legaldefinition des Art. 3 Nr. 17 („erwarteten Ankunft“, `prog ≥ 60`).
      * Transparente Einordnung: Es handelt sich ausdrücklich um eine **vermittelnde dogmatische
        Modellkonstruktion**, die im Verordnungstext nicht ausdrücklich ausformuliert ist. -/
  | abEintrittBeiPrognose60Min
  /-- **Sofortige Prognose-Lesart (Art. 3 Nr. 17):** Stützt sich **primär** auf die gesetzliche
      Legaldefinition in **Art. 3 Nr. 17 VO (EU) 2021/782** („tatsächlichen oder **erwarteten**
      Ankunft am Zielbahnhof“), die für den Verspätungsbegriff der gesamten Verordnung gilt, sowie
      **sekundär** auf den systematischen Zusammenhang mit Art. 18 Abs. 1 VO (EU) 2021/782 und den
      verkehrsträgerübergreifenden Vergleich mit Art. 6 Abs. 1 VO (EG) Nr. 261/2004 (Flug) und
      Art. 17 Abs. 1 VO (EU) Nr. 1177/2010 (Schiff). Löst bereits bei objektiv erwarteter
      Verspätung von ≥ 60 Minuten (`prog ≥ 60`) sofort aus, auch noch vor planmäßiger Abfahrt oder
      unmittelbar bei einer Streckenblockade unterwegs (`tats = 0`). -/
  | prognoseSofortArt3Nr17
deriving DecidableEq, Repr

/-- Sachverhaltsstruktur (Momentaufnahme / *point-in-time snapshot*) zur Prüfung des
    Auslösezeitpunkts der Hilfeleistungen nach Art. 20 Abs. 1–2 i. V. m. Art. 3 Nr. 17 VO (EU)
    2021/782.
    * **Bedeutung der Prognosefelder:** Gemeint ist stets die **objektiv erwartete Verspätung** im
      Prüfungszeitpunkt (Art. 3 Nr. 17: „erwarteten Ankunft“; Art. 18 Abs. 1: „vernünftigerweise
      davon ausgegangen werden“) — nicht bloß eine einseitige oder verzögerte Unternehmensansage.
    * **Momentaufnahme:** Die Struktur prüft einen einzelnen Zeitpunkt; eine spätere Korrektur der
      Prognose nach unten wird nicht zustandsbehaftet aus früheren Zeitpunkten fortgeschrieben.
    * Alle vier Grundgrößen (Prognose und Ist jeweils für Abfahrt und Ankunft) sind explizit
      anzugeben; `laufendeVerspaetungUnterwegsMin` erfasst optional bereits unterwegs aufgelaufene
      Fahrplanabweichungen (Default `0`); `verfuegbarOderVernuenftigerweiseLieferbar` hat keinen
      versteckten Positiv-Default (`none` → `.offen`). -/
structure HilfeleistungsZeitpunktFall where
  /-- Objektiv erwartete Verspätung bei der Abfahrt in Minuten im Prüfungszeitpunkt
      (Art. 20 Abs. 1: „geschätzte Abfahrts- …zeit“; Maßstab objektiver Erwartbarkeit, keine
      bloße einseitige Unternehmensankündigung). -/
  abfahrtVerspaetungPrognoseMin : Nat
  /-- Tatsächlich bereits verstrichene Verspätung bei der Abfahrt in Minuten. -/
  abfahrtVerspaetungTatsaechlichMin : Nat
  /-- Objektiv erwartete Verspätung bei der Ankunft am Zielbahnhof in Minuten im Prüfungszeitpunkt
      (Art. 3 Nr. 17: „erwarteten Ankunft am Zielbahnhof“; Art. 20 Abs. 1: „geschätzte …
      Ankunftszeit“; Maßstab objektiver Erwartbarkeit). -/
  ankunftVerspaetungPrognoseMin : Nat
  /-- Tatsächlich bereits verstrichene bzw. eingetretene Verspätung bei der Ankunft in Minuten. -/
  ankunftVerspaetungTatsaechlichMin : Nat
  /-- Bereits tatsächlich aufgelaufene Fahrplanabweichung unterwegs in Minuten (insbesondere nach
      pünktlicher Abfahrt und vor planmäßiger Ankunft, z. B. bei einem auf der Strecke blockierten
      Zug nach Art. 20 Abs. 2 Buchst. c). Fließt in `tatsaechlicheVerspaetungMin` ein. -/
  laufendeVerspaetungUnterwegsMin : Nat := 0
  /-- Liegt ein Zugausfall vor (Art. 20 Abs. 2: „oder im Falle eines Zugausfalls“)? -/
  zugausfall : Bool := false
  /-- Sind Mahlzeiten und Erfrischungen im Zug oder im Bahnhof verfügbar oder unter Berücksichtigung
      von Entfernung, Lieferzeit und Kosten vernünftigerweise lieferbar (Art. 20 Abs. 2 Buchst. a)?
      Ohne versteckten Positiv-Default (`none` → `.offen`); für Buchst. b und c ohne Bedeutung. -/
  verfuegbarOderVernuenftigerweiseLieferbar : Option Bool := none
deriving DecidableEq, Repr

/-- Tatsächlich bereits eingetretene Verspätung in Minuten im Prüfungszeitpunkt: Maximum aus
    tatsächlicher Abfahrtsverspätung, tatsächlicher Ankunftsverspätung und einer bereits
    aufgelaufenen laufenden Fahrplanabweichung unterwegs (`laufendeVerspaetungUnterwegsMin`). -/
def tatsaechlicheVerspaetungMin (f : HilfeleistungsZeitpunktFall) : Nat :=
  max (max f.abfahrtVerspaetungTatsaechlichMin f.ankunftVerspaetungTatsaechlichMin)
    f.laufendeVerspaetungUnterwegsMin

/-- Art. 20 Abs. 1 und 2 Einleitung i. V. m. Art. 3 Nr. 17: Ist der Schwellenwert für
    unentgeltliche Hilfeleistungen unter der gewählten Auslegungslesart `lesart` erreicht?
    * Bei `f.zugausfall = true` stets `true` unter allen drei Lesarten („oder im Falle eines
      Zugausfalls“).
    * Andernfalls werden tatsächliche Verspätung `tats := tatsaechlicheVerspaetungMin f` und
      effektive objektiv erwartete Verspätung
      `prog := max (max f.abfahrtVerspaetungPrognoseMin f.ankunftVerspaetungPrognoseMin) tats`
      gemäß `lesart` geprüft. -/
def hilfeleistungAusgeloestNachZeitpunktArt20Abs2
    (lesart : LesartHilfeleistungsZeitpunktArt20Abs2) (f : HilfeleistungsZeitpunktFall) : Bool :=
  if f.zugausfall then true
  else
    let tats := tatsaechlicheVerspaetungMin f
    let prog := max (max f.abfahrtVerspaetungPrognoseMin f.ankunftVerspaetungPrognoseMin) tats
    match lesart with
    | .istVerspaetung60Min => tats ≥ 60
    | .abEintrittBeiPrognose60Min => tats ≥ 1 && prog ≥ 60
    | .prognoseSofortArt3Nr17 => prog ≥ 60

/-- Art. 20 Abs. 2 Buchst. a i. V. m. Abs. 1: Anspruch auf kostenlose Mahlzeiten und Erfrischungen
    unter expliziter Berücksichtigung der zeitlichen Auslöselesart `lesart`.
    * Ist die Hilfeleistungspflicht nach `hilfeleistungAusgeloestNachZeitpunktArt20Abs2` nicht
      ausgelöst, besteht kein Anspruch (`.nein`).
    * Andernfalls entscheidet die Verfügbarkeit bzw. vernünftige Lieferbarkeit (`none` → `.offen`).
    * Welcher konkrete Umfang und welche Art der Verpflegung „in angemessenem Verhältnis zur
      Wartezeit“ stehen, bleibt eine gesonderte einzelfallbezogene Wertungsfrage. -/
def mahlzeitenAnspruchNachZeitpunktArt20Abs2a
    (lesart : LesartHilfeleistungsZeitpunktArt20Abs2) (f : HilfeleistungsZeitpunktFall) : Ergebnis :=
  if !hilfeleistungAusgeloestNachZeitpunktArt20Abs2 lesart f then .nein
  else match f.verfuegbarOderVernuenftigerweiseLieferbar with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Art. 20 Abs. 2 Buchst. b i. V. m. Abs. 1: Anspruch auf kostenlose Unterbringung (Hotel oder
    anderweitige Unterkunft samt Transfer) für die `angefragteNacht` (1-basiert) unter expliziter
    Berücksichtigung der zeitlichen Auslöselesart `lesart`.
    * Ist die Hilfeleistungspflicht nach `hilfeleistungAusgeloestNachZeitpunktArt20Abs2` nicht
      ausgelöst, besteht kein Anspruch (`.nein`).
    * Andernfalls gelten exakt dieselben Voraussetzungen wie in `unterbringungAnspruchArt20Abs2b`
      (Notwendigkeit der Übernachtung, praktische Durchführbarkeit, 3-Nächte-Begrenzung nur bei
      Umständen nach Art. 19 Abs. 10). -/
def unterbringungAnspruchNachZeitpunktArt20Abs2b
    (lesart : LesartHilfeleistungsZeitpunktArt20Abs2) (f : HilfeleistungsZeitpunktFall)
    (uebernachtungNotwendig : Bool) (angefragteNacht : Nat)
    (praktischDurchfuehrbar : Option Bool)
    (ursache : VerspaetungsUrsache)
    (nachweisKausalitaet sorgfaltUndUnvermeidbarkeit : Option Bool)
    (unternehmenBegrenztAufDreiNaechte : Bool) : Ergebnis :=
  if !hilfeleistungAusgeloestNachZeitpunktArt20Abs2 lesart f then .nein
  else unterbringungAnspruchArt20Abs2b 60 false uebernachtungNotwendig angefragteNacht
    praktischDurchfuehrbar ursache nachweisKausalitaet sorgfaltUndUnvermeidbarkeit
    unternehmenBegrenztAufDreiNaechte

/-- Art. 20 Abs. 2 Buchst. c i. V. m. Abs. 1: Anspruch auf kostenlose Beförderung von einem auf
    der Strecke blockierten Zug zum Bahnhof, alternativen Abfahrtsort oder Zielort unter
    expliziter Berücksichtigung der zeitlichen Auslöselesart `lesart`.
    * Ist die Hilfeleistungspflicht nach `hilfeleistungAusgeloestNachZeitpunktArt20Abs2` nicht
      ausgelöst oder ist der Zug nicht auf der Strecke blockiert, besteht kein Anspruch (`.nein`).
    * Andernfalls entscheidet die praktische Durchführbarkeit (`none` → `.offen`).
    * Praxisrelevanz unterwegs: Fährt ein Zug pünktlich ab (`abfahrtTats = 0`) und wird vor der
      planmäßigen Ankunft (`ankunftTats = 0`) auf der Strecke blockiert, erfasst
      `laufendeVerspaetungUnterwegsMin` die bereits aufgelaufene Fahrplanabweichung; ohne
      eingetretene 60-Minuten-Abweichung löst `.istVerspaetung60Min` noch nicht aus. -/
def weiterbefoerderungBlockierterZugNachZeitpunktArt20Abs2c
    (lesart : LesartHilfeleistungsZeitpunktArt20Abs2) (f : HilfeleistungsZeitpunktFall)
    (zugAufStreckeBlockiert : Bool) (praktischDurchfuehrbar : Option Bool) : Ergebnis :=
  if !hilfeleistungAusgeloestNachZeitpunktArt20Abs2 lesart f then .nein
  else weiterbefoerderungBlockierterZugArt20Abs2c 60 false zugAufStreckeBlockiert
    praktischDurchfuehrbar

-- Rechte von Personen mit Behinderungen und eingeschränkter Mobilität (Art. 21 bis 24) --

/-- Art. 21 Abs. 2 Satz 2: Darf ein Eisenbahnunternehmen, Fahrkartenverkäufer oder Reiseveranstalter
    eine Buchung/Fahrkarte für eine PRM ablehnen oder eine Begleitperson vorschreiben?
    Grundsätzlich verboten (`.nein`), es sei denn, dies ist unbedingt erforderlich, um den
    nichtdiskriminierenden Zugangsregeln nach Art. 21 Abs. 1 nachzukommen (`none` → `offen`). -/
def prmAblehnungOderBegleitauflageZulaessig (unbedingtErforderlichNachZugangsregeln : Option Bool) :
    Ergebnis :=
  match unbedingtErforderlichNachZugangsregeln with
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Art. 21 Abs. 2 Sätze 1 und 2: Ist die Buchungs- und Fahrkartenpraxis gegenüber einer PRM mit
    Art. 21 Abs. 2 vereinbar?
    * Satz 1: Buchungen und Fahrkarten werden **ohne Aufpreis** angeboten — ein erhobener Aufpreis
      ist stets unzulässig (`.nein`).
    * Satz 2: Erfolgt eine Ablehnung oder Begleitauflage, ist diese nur zulässig, wenn sie zur
      Einhaltung der Zugangsregeln nach Art. 21 Abs. 1 unbedingt erforderlich ist. -/
def prmBuchungsPraxisKonformArt21Abs2 (aufpreisErhoben : Bool)
    (ablehnungOderBegleitauflage : Bool)
    (unbedingtErforderlichNachZugangsregeln : Option Bool) : Ergebnis :=
  if aufpreisErhoben then .nein
  else if !ablehnungOderBegleitauflage then .ja
  else prmAblehnungOderBegleitauflageZulaessig unbedingtErforderlichNachZugangsregeln

/-- Art. 22 Abs. 2 Satz 1: Wurde die auf Anfrage geschuldete schriftliche Begründung für eine
    Ablehnung einer Buchung/Fahrkartenausstellung oder eine Begleitauflage nach Art. 21 Abs. 2
    fristgerecht innerhalb von fünf Werktagen *nach der Ablehnung oder Auflage* erteilt? -/
def prmBegruendungsfristEingehalten (werktageNachAblehnungOderAuflage : Nat) : Bool :=
  werktageNachAblehnungOderAuflage ≤ 5

/-- Art. 23 Abs. 1 Buchst. b: Hat eine Begleitperson Anspruch auf kostenlose Mitreise, wenn das
    Eisenbahnunternehmen die Begleitung gemäß Art. 21 Abs. 2 vorgeschrieben hat? -/
def begleitpersonKostenlosArt23Abs1b (begleitungNachArt21Vorgeschrieben : Bool) : Bool :=
  begleitungNachArt21Vorgeschrieben

/-- Art. 24 Buchst. a UAbs. 4: Ist eine mitgliedstaatliche Genehmigung zur Verlängerung der
    24-Stunden-Voranmeldefrist zulässig? Nur zwischen 24 und höchstens 36 Stunden und nicht über
    den 30. Juni 2026 hinaus (ab Geltungsbeginn 7. Juni 2023). -/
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
    fristgerecht innerhalb von drei Monaten nach dem Vorfall eingereicht
    (`⟨3, 0⟩` = fristgerecht, `⟨3, 1⟩` = verspätet)? -/
def beschwerdeEinreichungFristgerechtArt28 (fristNachVorfall : VerstricheneFrist) : Bool :=
  innerhalbMonate fristNachVorfall 3

/-- Art. 28 Abs. 2 Satz 3: Wurde die Beschwerde fristgerecht beantwortet?
    * Regelfrist: innerhalb von **1 Monat** nach Eingang mit Gründen versehene Antwort (`.ja`).
    * Verlängerung auf höchstens **3 Monate**: nur wenn der Adressat *innerhalb eines Monats* nach
      Eingang der Beschwerde (`innerhalbMonate z 1`) eine Zwischenmitteilung erteilt und ein
      „begründeter Fall“ vorliegt (`begruendeterFall = none` → `offen`).
    * Über 3 Monate hinaus stets verspätet (`.nein`). -/
def beschwerdeAntwortFristgerechtArt28 (antwortFristNachEingang : VerstricheneFrist)
    (zwischenmitteilungFristNachEingang : Option VerstricheneFrist)
    (begruendeterFall : Option Bool) : Ergebnis :=
  if innerhalbMonate antwortFristNachEingang 1 then .ja
  else if !innerhalbMonate antwortFristNachEingang 3 then .nein
  else match zwischenmitteilungFristNachEingang with
    | none => .nein
    | some z =>
      if !innerhalbMonate z 1 then .nein
      else match begruendeterFall with
        | some true => .ja
        | some false => .nein
        | none => .offen

/-- Stand der ursprünglichen Beschwerde nach Art. 28 für die Fristprüfung der nachgelagerten
    Beschwerde nach Art. 33 Abs. 1. -/
inductive ErstbeschwerdeStand where
  /-- Ursprüngliche Beschwerde wurde zurückgewiesen; `fristSeitErhaltZurueckweisung` seit Erhalt
      der Zurückweisung verstrichen. -/
  | zurueckgewiesen (fristSeitErhaltZurueckweisung : VerstricheneFrist)
  /-- Keine Antwort seit Einreichung der ursprünglichen Beschwerde; `fristSeitEinreichung`
      verstrichen. -/
  | keineAntwort (fristSeitEinreichung : VerstricheneFrist)
deriving DecidableEq, Repr

/-- Art. 33 Abs. 1: Ist die Frist- bzw. Wartevoraussetzung für die nachgelagerte Beschwerde bei der
    nationalen Durchsetzungsstelle (oder einer anderen nach Abs. 2 benannten Stelle) nach
    erfolgloser Erstbeschwerde gemäß Art. 28 gewahrt?
    * Bei Zurückweisung: Einlegung binnen **3 Monaten** nach Erhalt der Zurückweisung
      (`innerhalbMonate frist 3`: `⟨3, 0⟩` → `true`, `⟨3, 1⟩` → `false`).
    * Bei Untätigkeit: wenn binnen **3 Monaten** nach Einreichung der Erstbeschwerde keine Antwort
      erging — umgekehrte Ungleichungsrichtung (`!innerhalbMonate frist 3`: `⟨3, 0⟩` noch innerhalb
      der Antwortfrist → `false`, `⟨3, 1⟩` Frist verstrichen → `true`).
    * **Unberührte Rechte:** Das allgemeine Recht jedes Fahrgasts, Beschwerde über einen
      mutmaßlichen Verstoß einzureichen (Art. 33 Abs. 2), sowie die Rechte der Verbraucher auf
      alternative Streitbeilegung (ADR) gemäß RL 2013/11/EU bleiben ausdrücklich unberührt. -/
def art33Abs1FristGewahrt : ErstbeschwerdeStand → Bool
  | .zurueckgewiesen frist => innerhalbMonate frist 3
  | .keineAntwort frist => !innerhalbMonate frist 3

/-- Art. 33 Abs. 3 Satz 1: Erfolgte die Eingangsbestätigung der nationalen Durchsetzungsstelle
    fristgerecht innerhalb von zwei Wochen (14 Tagen) nach Empfang? -/
def eingangsbestaetigungFristgerechtArt33 (tageNachEmpfang : Nat) : Bool :=
  tageNachEmpfang ≤ 14

/-- Art. 33 Abs. 3 Sätze 2 bis 5: Hält die nationale Durchsetzungsstelle die zulässige
    Verfahrensdauer ab Eröffnung der Beschwerdeakte ein?
    * Regeldauer: höchstens **3 Monate** (`innerhalbMonate frist 3`).
    * Verlängerung auf höchstens **6 Monate** (`innerhalbMonate frist 6`): nur in „komplizierten
      Fällen“ bei Unterrichtung des Fahrgasts über Gründe und voraussichtliche Dauer
      (`komplizierterFall = none` → `offen`).
    * Länger als 6 Monate ist nur zulässig, wenn das Verfahren ein Gerichtsverfahren umfasst.
    * Hinweis: Ist die Stelle zugleich eine alternative Streitbeilegungsstelle nach RL 2013/11/EU,
      gehen deren Fristen vor (Art. 33 Abs. 3 Satz 6, hier nicht modelliert). -/
def durchsetzungsstelleVerfahrensdauerArt33 (fristSeitAkteneroeffnung : VerstricheneFrist)
    (unterrichtungErfolgt : Bool) (komplizierterFall : Option Bool)
    (umfasstGerichtsverfahren : Bool) : Ergebnis :=
  if innerhalbMonate fristSeitAkteneroeffnung 3 then .ja
  else if innerhalbMonate fristSeitAkteneroeffnung 6 then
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
    -- Art. 21 Abs. 2 Satz 1 („ohne Aufpreis“) und Satz 2
    prmBuchungsPraxisKonformArt21Abs2 true false none = .nein ∧
    prmBuchungsPraxisKonformArt21Abs2 false false none = .ja ∧
    prmBuchungsPraxisKonformArt21Abs2 false true (some false) = .nein ∧
    prmBuchungsPraxisKonformArt21Abs2 false true (some true) = .ja ∧
    prmBuchungsPraxisKonformArt21Abs2 false true none = .offen ∧
    -- Art. 22 Abs. 2: 5 Werktage ab Ablehnung/Auflage (5 vs. 6)
    prmBegruendungsfristEingehalten 5 = true ∧
    prmBegruendungsfristEingehalten 6 = false ∧
    -- Art. 24 Buchst. a: 24-Stunden-Regel (23 vs. 24 Stunden; 23h → Bemühenspflicht .offen)
    prmHilfeleistungGesichertArt24 20260701 none 23 none 30 = .offen ∧
    prmHilfeleistungGesichertArt24 20260701 none 24 none 30 = .ja ∧
    -- Art. 24 Buchst. a UAbs. 4: beidseitige Grenzen (20230606/20230607, 23/24h, 36/37h, 20260630/20260701)
    prmVerlaengerungBis36hZulaessig 20230606 24 = false ∧
    prmVerlaengerungBis36hZulaessig 20230607 24 = true ∧
    prmVerlaengerungBis36hZulaessig 20260630 23 = false ∧
    prmVerlaengerungBis36hZulaessig 20260630 24 = true ∧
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
    -- Art. 28 Abs. 2: exakte 3-Monats-Einreichungsfrist (⟨3, 0⟩ vs. ⟨3, 1⟩)
    beschwerdeEinreichungFristgerechtArt28 ⟨3, 0⟩ = true ∧
    beschwerdeEinreichungFristgerechtArt28 ⟨3, 1⟩ = false ∧
    -- Art. 28 Abs. 2: 1-Monats-Antwortfrist, Zwischenmitteilung binnen 1 Monat (⟨1, 0⟩ vs. ⟨1, 1⟩), max. 3 Monate (⟨3, 0⟩ vs. ⟨3, 1⟩)
    beschwerdeAntwortFristgerechtArt28 ⟨1, 0⟩ none none = .ja ∧
    beschwerdeAntwortFristgerechtArt28 ⟨1, 1⟩ none (some true) = .nein ∧
    beschwerdeAntwortFristgerechtArt28 ⟨1, 1⟩ (some ⟨1, 0⟩) (some true) = .ja ∧
    beschwerdeAntwortFristgerechtArt28 ⟨1, 1⟩ (some ⟨1, 1⟩) (some true) = .nein ∧
    beschwerdeAntwortFristgerechtArt28 ⟨1, 1⟩ (some ⟨1, 0⟩) none = .offen ∧
    beschwerdeAntwortFristgerechtArt28 ⟨3, 0⟩ (some ⟨1, 0⟩) (some true) = .ja ∧
    beschwerdeAntwortFristgerechtArt28 ⟨3, 1⟩ (some ⟨1, 0⟩) (some true) = .nein ∧
    -- Art. 33 Abs. 1: Zurückweisung binnen 3 Monaten (⟨3, 0⟩ true / ⟨3, 1⟩ false) vs. keine Antwort (Gegenrichtung: ⟨3, 0⟩ false / ⟨3, 1⟩ true)
    art33Abs1FristGewahrt (.zurueckgewiesen ⟨3, 0⟩) = true ∧
    art33Abs1FristGewahrt (.zurueckgewiesen ⟨3, 1⟩) = false ∧
    art33Abs1FristGewahrt (.keineAntwort ⟨3, 0⟩) = false ∧
    art33Abs1FristGewahrt (.keineAntwort ⟨3, 1⟩) = true ∧
    -- Art. 33 Abs. 3: Eingangsbestätigung 2 Wochen = 14 Tage (14 vs. 15) und Verfahrensdauer ⟨3, 0⟩/⟨3, 1⟩ sowie ⟨6, 0⟩/⟨6, 1⟩
    eingangsbestaetigungFristgerechtArt33 14 = true ∧
    eingangsbestaetigungFristgerechtArt33 15 = false ∧
    durchsetzungsstelleVerfahrensdauerArt33 ⟨3, 0⟩ false none false = .ja ∧
    durchsetzungsstelleVerfahrensdauerArt33 ⟨3, 1⟩ false (some true) false = .nein ∧
    durchsetzungsstelleVerfahrensdauerArt33 ⟨3, 1⟩ true (some true) false = .ja ∧
    durchsetzungsstelleVerfahrensdauerArt33 ⟨3, 1⟩ true none false = .offen ∧
    durchsetzungsstelleVerfahrensdauerArt33 ⟨6, 0⟩ true (some true) false = .ja ∧
    durchsetzungsstelleVerfahrensdauerArt33 ⟨6, 1⟩ true (some true) false = .nein ∧
    durchsetzungsstelleVerfahrensdauerArt33 ⟨6, 1⟩ true (some true) true = .ja := by
  decide

-- Definitionssätze zu Art. 21 Abs. 2 und Art. 23 Abs. 1 Buchst. b --

theorem prm_ablehnung_und_begleitperson_definition :
    prmAblehnungOderBegleitauflageZulaessig (some false) = .nein ∧
    prmAblehnungOderBegleitauflageZulaessig (some true) = .ja ∧
    prmAblehnungOderBegleitauflageZulaessig none = .offen ∧
    begleitpersonKostenlosArt23Abs1b true = true ∧
    begleitpersonKostenlosArt23Abs1b false = false := by
  decide

-- Allquantifizierte Struktursätze --

/-- Art. 20 Abs. 2 Buchst. b i. V. m. Art. 19 Abs. 10 UAbs. 2: Bei einem Streik des eigenen
    Personals greift die 3-Nächte-Begrenzung für keine notwendige Übernachtung. -/
theorem unterbringung_ohne_drei_naechte_grenze_bei_eigenstreik (v n : Nat) (k s : Option Bool)
    (b : Bool) (hv : v ≥ 60) (hn : n ≥ 1) :
    unterbringungAnspruchArt20Abs2b v false true n (some true) .streikEigenesPersonal k s b = .ja := by
  unfold unterbringungAnspruchArt20Abs2b hilfeleistungAusgeloestArt20Abs2
    unternehmenVonEntschaedigungBefreit
  have h1 : ¬ n = 0 := by omega
  simp [h1, hv]

/-- Art. 21 Abs. 2 Satz 1: Ein Aufpreis für PRM-Buchungen oder -Fahrkarten ist stets unzulässig. -/
theorem prm_aufpreis_nie_zulaessig (ablehnung : Bool) (erforderlich : Option Bool) :
    prmBuchungsPraxisKonformArt21Abs2 true ablehnung erforderlich = .nein := rfl

/-- Art. 33 Abs. 1: Die Fristprüfung bei ausbleibender Antwort („binnen drei Monaten keine
    Antwort“) verläuft exakt gegenläufig zur 3-Monats-Einlegungsfrist nach Zurückweisung. -/
theorem art33_keine_antwort_gegenrichtung (f : VerstricheneFrist) :
    art33Abs1FristGewahrt (.keineAntwort f) = !art33Abs1FristGewahrt (.zurueckgewiesen f) := rfl

-- Sätze zur zeitlichen Auslösung und Prognose-Asymmetrie bei Art. 3 Nr. 17, Art. 20 Abs. 1–2 --

/-- Ist-Verspätungs-Lesart (Art. 20 Abs. 2): Solange weder die tatsächliche Abfahrts-, noch die
    tatsächliche Ankunftsverspätung noch eine laufende Fahrplanabweichung unterwegs 60 Minuten
    erreicht hat (ohne Zugausfall), entsteht trotz beliebig hoher Verspätungsprognose kein
    Mahlzeitenanspruch — also weder vor Abfahrt (`0`) noch während der ersten 59 tatsächlichen
    Verspätungsminuten. -/
theorem art20_2_ist_kein_anspruch_vor_60_min_tatsaechlich
    (abfahrtProg ankunftProg abfahrtTats ankunftTats laufende : Nat) (v : Option Bool)
    (hAbf : abfahrtTats < 60) (hAnk : ankunftTats < 60) (hLauf : laufende < 60) :
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .istVerspaetung60Min
      { abfahrtVerspaetungPrognoseMin := abfahrtProg
        abfahrtVerspaetungTatsaechlichMin := abfahrtTats
        ankunftVerspaetungPrognoseMin := ankunftProg
        ankunftVerspaetungTatsaechlichMin := ankunftTats
        laufendeVerspaetungUnterwegsMin := laufende
        zugausfall := false
        verfuegbarOderVernuenftigerweiseLieferbar := v } = .nein := by
  unfold mahlzeitenAnspruchNachZeitpunktArt20Abs2a hilfeleistungAusgeloestNachZeitpunktArt20Abs2
    tatsaechlicheVerspaetungMin
  simp
  omega

/-- Ist-Verspätungs-Lesart (Art. 20 Abs. 2): Sobald entweder die tatsächliche Abfahrts-, die
    tatsächliche Ankunftsverspätung oder die laufende Fahrplanabweichung unterwegs mindestens
    60 Minuten beträgt und Verpflegung verfügbar oder vernünftigerweise lieferbar ist, besteht
    der Anspruch (`.ja`). -/
theorem art20_2_ist_ab_60_min_tatsaechlich_ja
    (abfahrtProg ankunftProg abfahrtTats ankunftTats laufende : Nat) (zugausfall : Bool)
    (h : abfahrtTats ≥ 60 ∨ ankunftTats ≥ 60 ∨ laufende ≥ 60) :
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .istVerspaetung60Min
      { abfahrtVerspaetungPrognoseMin := abfahrtProg
        abfahrtVerspaetungTatsaechlichMin := abfahrtTats
        ankunftVerspaetungPrognoseMin := ankunftProg
        ankunftVerspaetungTatsaechlichMin := ankunftTats
        laufendeVerspaetungUnterwegsMin := laufende
        zugausfall := zugausfall
        verfuegbarOderVernuenftigerweiseLieferbar := some true } = .ja := by
  unfold mahlzeitenAnspruchNachZeitpunktArt20Abs2a hilfeleistungAusgeloestNachZeitpunktArt20Abs2
    tatsaechlicheVerspaetungMin
  cases zugausfall
  · simp
    omega
  · simp

/-- Vor Eintritt einer tatsächlichen Verspätung (`abfahrtTats = 0`, `ankunftTats = 0`,
    `laufende = 0`, kein Zugausfall) verneinen sowohl die Ist-Verspätungs-Lesart als auch die
    vermittelnde Eintritt-mit-Prognose-Lesart bei beliebig hoher Prognose den Anspruch (`.nein`),
    während die sofortige Prognose-Lesart nach Art. 3 Nr. 17 ab einer objektiv erwarteten
    Abfahrts- oder Ankunftsverspätung von ≥ 60 Minuten und Verfügbarkeit bereits `.ja` liefert. -/
theorem art20_2_vor_eintritt_kein_anspruch_ausser_prognose_sofort
    (abfahrtProg ankunftProg : Nat) (v : Option Bool) :
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .istVerspaetung60Min
      { abfahrtVerspaetungPrognoseMin := abfahrtProg
        abfahrtVerspaetungTatsaechlichMin := 0
        ankunftVerspaetungPrognoseMin := ankunftProg
        ankunftVerspaetungTatsaechlichMin := 0
        laufendeVerspaetungUnterwegsMin := 0
        zugausfall := false
        verfuegbarOderVernuenftigerweiseLieferbar := v } = .nein ∧
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .abEintrittBeiPrognose60Min
      { abfahrtVerspaetungPrognoseMin := abfahrtProg
        abfahrtVerspaetungTatsaechlichMin := 0
        ankunftVerspaetungPrognoseMin := ankunftProg
        ankunftVerspaetungTatsaechlichMin := 0
        laufendeVerspaetungUnterwegsMin := 0
        zugausfall := false
        verfuegbarOderVernuenftigerweiseLieferbar := v } = .nein ∧
    ((abfahrtProg ≥ 60 ∨ ankunftProg ≥ 60) →
      mahlzeitenAnspruchNachZeitpunktArt20Abs2a .prognoseSofortArt3Nr17
        { abfahrtVerspaetungPrognoseMin := abfahrtProg
          abfahrtVerspaetungTatsaechlichMin := 0
          ankunftVerspaetungPrognoseMin := ankunftProg
          ankunftVerspaetungTatsaechlichMin := 0
          laufendeVerspaetungUnterwegsMin := 0
          zugausfall := false
          verfuegbarOderVernuenftigerweiseLieferbar := some true } = .ja) := by
  refine ⟨?_, ?_, ?_⟩
  · unfold mahlzeitenAnspruchNachZeitpunktArt20Abs2a hilfeleistungAusgeloestNachZeitpunktArt20Abs2
      tatsaechlicheVerspaetungMin
    simp
  · unfold mahlzeitenAnspruchNachZeitpunktArt20Abs2a hilfeleistungAusgeloestNachZeitpunktArt20Abs2
      tatsaechlicheVerspaetungMin
    simp
  · intro hProg
    unfold mahlzeitenAnspruchNachZeitpunktArt20Abs2a hilfeleistungAusgeloestNachZeitpunktArt20Abs2
      tatsaechlicheVerspaetungMin
    simp
    omega

/-- 180-Minuten-(3-Stunden-)Prognoseszenario über den Zeitverlauf `t = 0` (vor Abfahrt), `t = 1`,
    `t = 59` und `t = 60` für alle drei Lesarten (Divergenz bis `t = 59`, Konvergenz ab `t = 60`),
    explicit `none => .offen`-Prüfung ohne versteckten Default sowie Vergleich mit
    `zugausfall = true` bei `t = 0` (stets `.ja` unter allen drei Lesarten). -/
theorem art20_2_prognose_180min_zeitverlauf_und_lesarten_divergenz :
    -- t = 0 (vor planmäßiger Abfahrt, 180 Min. prognostiziert): nur Prognose-Lesart liefert .ja
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .istVerspaetung60Min
      { abfahrtVerspaetungPrognoseMin := 180, abfahrtVerspaetungTatsaechlichMin := 0
        ankunftVerspaetungPrognoseMin := 180, ankunftVerspaetungTatsaechlichMin := 0
        verfuegbarOderVernuenftigerweiseLieferbar := some true } = .nein ∧
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .abEintrittBeiPrognose60Min
      { abfahrtVerspaetungPrognoseMin := 180, abfahrtVerspaetungTatsaechlichMin := 0
        ankunftVerspaetungPrognoseMin := 180, ankunftVerspaetungTatsaechlichMin := 0
        verfuegbarOderVernuenftigerweiseLieferbar := some true } = .nein ∧
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .prognoseSofortArt3Nr17
      { abfahrtVerspaetungPrognoseMin := 180, abfahrtVerspaetungTatsaechlichMin := 0
        ankunftVerspaetungPrognoseMin := 180, ankunftVerspaetungTatsaechlichMin := 0
        verfuegbarOderVernuenftigerweiseLieferbar := some true } = .ja ∧
    -- t = 0 ohne Angabe der Verfügbarkeit (Default `none`): ausgelöste Lesart liefert .offen
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .prognoseSofortArt3Nr17
      { abfahrtVerspaetungPrognoseMin := 180, abfahrtVerspaetungTatsaechlichMin := 0
        ankunftVerspaetungPrognoseMin := 180, ankunftVerspaetungTatsaechlichMin := 0 } = .offen ∧
    -- t = 1 (erste tatsächliche Verspätungsminute): abEintrittBeiPrognose60Min springt auf .ja
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .istVerspaetung60Min
      { abfahrtVerspaetungPrognoseMin := 180, abfahrtVerspaetungTatsaechlichMin := 1
        ankunftVerspaetungPrognoseMin := 180, ankunftVerspaetungTatsaechlichMin := 0
        verfuegbarOderVernuenftigerweiseLieferbar := some true } = .nein ∧
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .abEintrittBeiPrognose60Min
      { abfahrtVerspaetungPrognoseMin := 180, abfahrtVerspaetungTatsaechlichMin := 1
        ankunftVerspaetungPrognoseMin := 180, ankunftVerspaetungTatsaechlichMin := 0
        verfuegbarOderVernuenftigerweiseLieferbar := some true } = .ja ∧
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .prognoseSofortArt3Nr17
      { abfahrtVerspaetungPrognoseMin := 180, abfahrtVerspaetungTatsaechlichMin := 1
        ankunftVerspaetungPrognoseMin := 180, ankunftVerspaetungTatsaechlichMin := 0
        verfuegbarOderVernuenftigerweiseLieferbar := some true } = .ja ∧
    -- t = 59 (59 tatsächliche Minuten): Ist-Verspätungs-Lesart weiterhin .nein
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .istVerspaetung60Min
      { abfahrtVerspaetungPrognoseMin := 180, abfahrtVerspaetungTatsaechlichMin := 59
        ankunftVerspaetungPrognoseMin := 180, ankunftVerspaetungTatsaechlichMin := 0
        verfuegbarOderVernuenftigerweiseLieferbar := some true } = .nein ∧
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .abEintrittBeiPrognose60Min
      { abfahrtVerspaetungPrognoseMin := 180, abfahrtVerspaetungTatsaechlichMin := 59
        ankunftVerspaetungPrognoseMin := 180, ankunftVerspaetungTatsaechlichMin := 0
        verfuegbarOderVernuenftigerweiseLieferbar := some true } = .ja ∧
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .prognoseSofortArt3Nr17
      { abfahrtVerspaetungPrognoseMin := 180, abfahrtVerspaetungTatsaechlichMin := 59
        ankunftVerspaetungPrognoseMin := 180, ankunftVerspaetungTatsaechlichMin := 0
        verfuegbarOderVernuenftigerweiseLieferbar := some true } = .ja ∧
    -- t = 60 (60 tatsächliche Minuten): vollständige Konvergenz aller drei Lesarten auf .ja
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .istVerspaetung60Min
      { abfahrtVerspaetungPrognoseMin := 180, abfahrtVerspaetungTatsaechlichMin := 60
        ankunftVerspaetungPrognoseMin := 180, ankunftVerspaetungTatsaechlichMin := 0
        verfuegbarOderVernuenftigerweiseLieferbar := some true } = .ja ∧
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .abEintrittBeiPrognose60Min
      { abfahrtVerspaetungPrognoseMin := 180, abfahrtVerspaetungTatsaechlichMin := 60
        ankunftVerspaetungPrognoseMin := 180, ankunftVerspaetungTatsaechlichMin := 0
        verfuegbarOderVernuenftigerweiseLieferbar := some true } = .ja ∧
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .prognoseSofortArt3Nr17
      { abfahrtVerspaetungPrognoseMin := 180, abfahrtVerspaetungTatsaechlichMin := 60
        ankunftVerspaetungPrognoseMin := 180, ankunftVerspaetungTatsaechlichMin := 0
        verfuegbarOderVernuenftigerweiseLieferbar := some true } = .ja ∧
    -- t = 60 mit ungeklärter Verfügbarkeit (`none`): .offen unter allen drei Lesarten
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .istVerspaetung60Min
      { abfahrtVerspaetungPrognoseMin := 180, abfahrtVerspaetungTatsaechlichMin := 60
        ankunftVerspaetungPrognoseMin := 180, ankunftVerspaetungTatsaechlichMin := 0
        verfuegbarOderVernuenftigerweiseLieferbar := none } = .offen ∧
    -- Vergleich: Zugausfall bei t = 0 löst unter allen drei Lesarten sofort .ja aus
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .istVerspaetung60Min
      { abfahrtVerspaetungPrognoseMin := 0, abfahrtVerspaetungTatsaechlichMin := 0
        ankunftVerspaetungPrognoseMin := 0, ankunftVerspaetungTatsaechlichMin := 0
        zugausfall := true
        verfuegbarOderVernuenftigerweiseLieferbar := some true } = .ja ∧
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .abEintrittBeiPrognose60Min
      { abfahrtVerspaetungPrognoseMin := 0, abfahrtVerspaetungTatsaechlichMin := 0
        ankunftVerspaetungPrognoseMin := 0, ankunftVerspaetungTatsaechlichMin := 0
        zugausfall := true
        verfuegbarOderVernuenftigerweiseLieferbar := some true } = .ja ∧
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .prognoseSofortArt3Nr17
      { abfahrtVerspaetungPrognoseMin := 0, abfahrtVerspaetungTatsaechlichMin := 0
        ankunftVerspaetungPrognoseMin := 0, ankunftVerspaetungTatsaechlichMin := 0
        zugausfall := true
        verfuegbarOderVernuenftigerweiseLieferbar := some true } = .ja := by
  decide

/-- Art. 20 Abs. 1–2 vs. Art. 19 Abs. 1: Bei 60 Minuten tatsächlicher Abfahrtsverspätung und nur
    45 Minuten Ankunftsverspätung (z. B. durch Aufholen auf der Strecke) liefern alle drei Lesarten
    des Art. 20 Abs. 2 `.ja`, während die rein ankunftsbezogene Entschädigung nach Art. 19 Abs. 1
    bei `0 %` bleibt. -/
theorem art20_2_abfahrt_60_genuegt_trotz_ankunft_unter_60 :
    let fall : HilfeleistungsZeitpunktFall :=
      { abfahrtVerspaetungPrognoseMin := 60, abfahrtVerspaetungTatsaechlichMin := 60
        ankunftVerspaetungPrognoseMin := 45, ankunftVerspaetungTatsaechlichMin := 45
        verfuegbarOderVernuenftigerweiseLieferbar := some true }
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .istVerspaetung60Min fall = .ja ∧
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .abEintrittBeiPrognose60Min fall = .ja ∧
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .prognoseSofortArt3Nr17 fall = .ja ∧
    entschaedigungsSatzProzent 45 = 0 := by
  decide

/-- Wortlaut-Asymmetrie zwischen Art. 18 Abs. 1 und Art. 20 Abs. 2: Bei einer 180-Minuten-Prognose
    vor planmäßiger Abfahrt (`t = 0`) ist das unverzügliche Wahlrecht nach Art. 18 Abs. 1 bereits
    ausgelöst (`.ja`), während Art. 20 Abs. 2 nach der Ist-Verspätungs-Lesart und der vermittelnden
    Eintritt-mit-Prognose-Lesart noch `.nein`, nach der sofortigen Prognose-Lesart gemäß Art. 3
    Nr. 17 hingegen bereits `.ja` ergibt. -/
theorem art20_2_vs_art18_1_prognose_asymmetrie :
    let fallVorAbfahrt : HilfeleistungsZeitpunktFall :=
      { abfahrtVerspaetungPrognoseMin := 180, abfahrtVerspaetungTatsaechlichMin := 0
        ankunftVerspaetungPrognoseMin := 180, ankunftVerspaetungTatsaechlichMin := 0
        verfuegbarOderVernuenftigerweiseLieferbar := some true }
    wahlrechtArt18Ausgeloest (some 180) = .ja ∧
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .istVerspaetung60Min fallVorAbfahrt = .nein ∧
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .abEintrittBeiPrognose60Min fallVorAbfahrt = .nein ∧
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .prognoseSofortArt3Nr17 fallVorAbfahrt = .ja := by
  decide

/-- Verspätung unterwegs bei pünktlicher Abfahrt (`abfahrtTats = 0`) und noch nicht erreichter
    planmäßiger Ankunft (`ankunftTats = 0`), z. B. bei einem auf der Strecke blockierten Zug
    (Art. 20 Abs. 2 Buchst. c) sowie notwendiger Übernachtung (Art. 20 Abs. 2 Buchst. b):
    * Unmittelbar bei Blockade (`laufende = 0`, 180 Min. erwartete Ankunftsverspätung): die reine
      Ist-Lesart und die Eintritt-Lesart liefern `.nein` (Grenze der reinen Ist-Lesart unterwegs),
      während `.prognoseSofortArt3Nr17` sofort `.ja` liefert.
    * Bei `laufende = 15` Min. Fahrplanabweichung unterwegs: `.istVerspaetung60Min` bleibt `.nein`,
      `.abEintrittBeiPrognose60Min` und `.prognoseSofortArt3Nr17` liefern `.ja`.
    * Ab `laufende = 60` Min. aufgelaufener Fahrplanabweichung unterwegs konvergieren alle drei
      Lesarten für Buchst. c und Buchst. b auf `.ja` (inkl. 3-Nächte-Begrenzung nach Art. 19 Abs. 10
      und `.offen` bei ungeklärter praktischer Durchführbarkeit). -/
theorem art20_2_unterwegs_blockierter_zug_und_unterbringung :
    let blockiertT0 : HilfeleistungsZeitpunktFall :=
      { abfahrtVerspaetungPrognoseMin := 0, abfahrtVerspaetungTatsaechlichMin := 0
        ankunftVerspaetungPrognoseMin := 180, ankunftVerspaetungTatsaechlichMin := 0
        laufendeVerspaetungUnterwegsMin := 0 }
    let blockiertT15 : HilfeleistungsZeitpunktFall :=
      { abfahrtVerspaetungPrognoseMin := 0, abfahrtVerspaetungTatsaechlichMin := 0
        ankunftVerspaetungPrognoseMin := 180, ankunftVerspaetungTatsaechlichMin := 0
        laufendeVerspaetungUnterwegsMin := 15 }
    let blockiertT60 : HilfeleistungsZeitpunktFall :=
      { abfahrtVerspaetungPrognoseMin := 0, abfahrtVerspaetungTatsaechlichMin := 0
        ankunftVerspaetungPrognoseMin := 180, ankunftVerspaetungTatsaechlichMin := 0
        laufendeVerspaetungUnterwegsMin := 60 }
    -- Buchst. c bei laufende = 0 (frische Blockade): nur Prognose-Lesart löst sofort aus
    weiterbefoerderungBlockierterZugNachZeitpunktArt20Abs2c .istVerspaetung60Min blockiertT0 true (some true) = .nein ∧
    weiterbefoerderungBlockierterZugNachZeitpunktArt20Abs2c .abEintrittBeiPrognose60Min blockiertT0 true (some true) = .nein ∧
    weiterbefoerderungBlockierterZugNachZeitpunktArt20Abs2c .prognoseSofortArt3Nr17 blockiertT0 true (some true) = .ja ∧
    -- Buchst. c bei laufende = 15: abEintrittBeiPrognose60Min springt auf .ja
    weiterbefoerderungBlockierterZugNachZeitpunktArt20Abs2c .istVerspaetung60Min blockiertT15 true (some true) = .nein ∧
    weiterbefoerderungBlockierterZugNachZeitpunktArt20Abs2c .abEintrittBeiPrognose60Min blockiertT15 true (some true) = .ja ∧
    weiterbefoerderungBlockierterZugNachZeitpunktArt20Abs2c .prognoseSofortArt3Nr17 blockiertT15 true (some true) = .ja ∧
    -- Buchst. c bei laufende = 60: Konvergenz aller drei Lesarten auf .ja (und `none` → `.offen`)
    weiterbefoerderungBlockierterZugNachZeitpunktArt20Abs2c .istVerspaetung60Min blockiertT60 true (some true) = .ja ∧
    weiterbefoerderungBlockierterZugNachZeitpunktArt20Abs2c .abEintrittBeiPrognose60Min blockiertT60 true (some true) = .ja ∧
    weiterbefoerderungBlockierterZugNachZeitpunktArt20Abs2c .prognoseSofortArt3Nr17 blockiertT60 true (some true) = .ja ∧
    weiterbefoerderungBlockierterZugNachZeitpunktArt20Abs2c .istVerspaetung60Min blockiertT60 true none = .offen ∧
    -- Buchst. b bei laufende = 0 vs. laufende = 60 (inkl. 3-Nächte-Begrenzung nach Art. 19 Abs. 10)
    unterbringungAnspruchNachZeitpunktArt20Abs2b .istVerspaetung60Min blockiertT0 true 1 (some true)
      .aussergewoehnlicheUmstaendeAbs10a (some true) (some true) true = .nein ∧
    unterbringungAnspruchNachZeitpunktArt20Abs2b .prognoseSofortArt3Nr17 blockiertT0 true 1 (some true)
      .aussergewoehnlicheUmstaendeAbs10a (some true) (some true) true = .ja ∧
    unterbringungAnspruchNachZeitpunktArt20Abs2b .istVerspaetung60Min blockiertT60 true 3 (some true)
      .aussergewoehnlicheUmstaendeAbs10a (some true) (some true) true = .ja ∧
    unterbringungAnspruchNachZeitpunktArt20Abs2b .istVerspaetung60Min blockiertT60 true 4 (some true)
      .aussergewoehnlicheUmstaendeAbs10a (some true) (some true) true = .nein := by
  decide

/-- Monotonie-Kette der drei Auslegungslesarten zu Art. 20 Abs. 2: Jede Auslösung unter
    `.istVerspaetung60Min` impliziert eine Auslösung unter `.abEintrittBeiPrognose60Min`, und
    diese wiederum impliziert eine Auslösung unter `.prognoseSofortArt3Nr17`. -/
theorem art20_2_lesarten_monotonie (f : HilfeleistungsZeitpunktFall) :
    (hilfeleistungAusgeloestNachZeitpunktArt20Abs2 .istVerspaetung60Min f = true →
      hilfeleistungAusgeloestNachZeitpunktArt20Abs2 .abEintrittBeiPrognose60Min f = true) ∧
    (hilfeleistungAusgeloestNachZeitpunktArt20Abs2 .abEintrittBeiPrognose60Min f = true →
      hilfeleistungAusgeloestNachZeitpunktArt20Abs2 .prognoseSofortArt3Nr17 f = true) := by
  unfold hilfeleistungAusgeloestNachZeitpunktArt20Abs2
  cases f.zugausfall
  · constructor
    · intro h
      simp only [Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq, Bool.and_eq_true] at h ⊢
      exact ⟨by omega, by omega⟩
    · intro h
      simp only [Bool.false_eq_true, ↓reduceIte, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
      exact h.2
  · simp

/-- Brückensatz zur Bestandsfunktion `hilfeleistungAusgeloestArt20Abs2`: Unter der
    Ist-Verspätungs-Lesart (`.istVerspaetung60Min`) stimmt die zeitpunktdifferenzierte
    Auslöseprüfung exakt mit `hilfeleistungAusgeloestArt20Abs2` angewandt auf
    `tatsaechlicheVerspaetungMin f` überein. -/
theorem art20_2_ist_bruecke_ausloesung (f : HilfeleistungsZeitpunktFall) :
    hilfeleistungAusgeloestNachZeitpunktArt20Abs2 .istVerspaetung60Min f =
      hilfeleistungAusgeloestArt20Abs2 (tatsaechlicheVerspaetungMin f) f.zugausfall := by
  unfold hilfeleistungAusgeloestNachZeitpunktArt20Abs2 hilfeleistungAusgeloestArt20Abs2
  cases f.zugausfall <;> simp

/-- Brückensatz zur Bestandsfunktion `mahlzeitenAnspruchArt20Abs2a`: Unter der
    Ist-Verspätungs-Lesart (`.istVerspaetung60Min`) stimmt `mahlzeitenAnspruchNachZeitpunktArt20Abs2a`
    exakt mit `mahlzeitenAnspruchArt20Abs2a` angewandt auf `tatsaechlicheVerspaetungMin f` überein. -/
theorem art20_2_ist_bruecke_mahlzeiten (f : HilfeleistungsZeitpunktFall) :
    mahlzeitenAnspruchNachZeitpunktArt20Abs2a .istVerspaetung60Min f =
      mahlzeitenAnspruchArt20Abs2a (tatsaechlicheVerspaetungMin f) f.zugausfall
        f.verfuegbarOderVernuenftigerweiseLieferbar := by
  unfold mahlzeitenAnspruchNachZeitpunktArt20Abs2a mahlzeitenAnspruchArt20Abs2a
  rw [art20_2_ist_bruecke_ausloesung]

/-- Brückensatz zur Bestandsfunktion `unterbringungAnspruchArt20Abs2b`: Unter der
    Ist-Verspätungs-Lesart (`.istVerspaetung60Min`) stimmt
    `unterbringungAnspruchNachZeitpunktArt20Abs2b` exakt mit `unterbringungAnspruchArt20Abs2b`
    angewandt auf `tatsaechlicheVerspaetungMin f` überein. -/
theorem art20_2_ist_bruecke_unterbringung (f : HilfeleistungsZeitpunktFall)
    (uebernachtungNotwendig : Bool) (angefragteNacht : Nat)
    (praktischDurchfuehrbar : Option Bool) (ursache : VerspaetungsUrsache)
    (nachweisKausalitaet sorgfaltUndUnvermeidbarkeit : Option Bool)
    (unternehmenBegrenztAufDreiNaechte : Bool) :
    unterbringungAnspruchNachZeitpunktArt20Abs2b .istVerspaetung60Min f
      uebernachtungNotwendig angefragteNacht praktischDurchfuehrbar ursache
      nachweisKausalitaet sorgfaltUndUnvermeidbarkeit unternehmenBegrenztAufDreiNaechte =
    unterbringungAnspruchArt20Abs2b (tatsaechlicheVerspaetungMin f) f.zugausfall
      uebernachtungNotwendig angefragteNacht praktischDurchfuehrbar ursache
      nachweisKausalitaet sorgfaltUndUnvermeidbarkeit unternehmenBegrenztAufDreiNaechte := by
  unfold unterbringungAnspruchNachZeitpunktArt20Abs2b
  rw [art20_2_ist_bruecke_ausloesung]
  cases h : hilfeleistungAusgeloestArt20Abs2 (tatsaechlicheVerspaetungMin f) f.zugausfall
  · unfold unterbringungAnspruchArt20Abs2b
    simp [h]
  · unfold unterbringungAnspruchArt20Abs2b
    rw [h]
    simp [hilfeleistungAusgeloestArt20Abs2]

/-- Brückensatz zur Bestandsfunktion `weiterbefoerderungBlockierterZugArt20Abs2c`: Unter der
    Ist-Verspätungs-Lesart (`.istVerspaetung60Min`) stimmt
    `weiterbefoerderungBlockierterZugNachZeitpunktArt20Abs2c` exakt mit
    `weiterbefoerderungBlockierterZugArt20Abs2c` angewandt auf `tatsaechlicheVerspaetungMin f`
    überein. -/
theorem art20_2_ist_bruecke_weiterbefoerderung (f : HilfeleistungsZeitpunktFall)
    (zugAufStreckeBlockiert : Bool) (praktischDurchfuehrbar : Option Bool) :
    weiterbefoerderungBlockierterZugNachZeitpunktArt20Abs2c .istVerspaetung60Min f
      zugAufStreckeBlockiert praktischDurchfuehrbar =
    weiterbefoerderungBlockierterZugArt20Abs2c (tatsaechlicheVerspaetungMin f) f.zugausfall
      zugAufStreckeBlockiert praktischDurchfuehrbar := by
  unfold weiterbefoerderungBlockierterZugNachZeitpunktArt20Abs2c
  rw [art20_2_ist_bruecke_ausloesung]
  cases h : hilfeleistungAusgeloestArt20Abs2 (tatsaechlicheVerspaetungMin f) f.zugausfall
  · unfold weiterbefoerderungBlockierterZugArt20Abs2c
    simp [h]
  · unfold weiterbefoerderungBlockierterZugArt20Abs2c
    rw [h]
    simp [hilfeleistungAusgeloestArt20Abs2]

end EuLawLean.Bahn
