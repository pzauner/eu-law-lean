import EuLawLean.Flug.Geltungsbereich

/-!
# Fluggastrechte: Ausgleichszahlung, Unterstützung, Betreuung, Herabstufung und Unabdingbarkeit (VO (EG) Nr. 261/2004)

Fassung: Amtsblatt der EU Nr. L 046 vom 17. 2. 2004, S. 1–8 (`32004R0261`).

Modelliert:
* Art. 7 Abs. 1, 2, 3 und 4: Pauschale Ausgleichsbeträge nach Großkreisentfernung (250 EUR bis
  1500 km; 400 EUR innergemeinschaftlich über 1500 km oder sonstig zwischen 1500 km und 3500 km;
  600 EUR für alle übrigen Flüge über 3500 km), 50-%-Kürzungsmöglichkeit bei anderweitiger
  Beförderung innerhalb von 2 h / 3 h / 4 h nach planmäßiger Ankunft sowie Zahlungsmodalitäten
  (Reisegutschein nur mit schriftlichem Einverständnis).
* Art. 8 Abs. 1–3: Wahlrecht zwischen Erstattung binnen 7 Tagen (ggf. mit Rückflug) und
  anderweitiger Beförderung, Vorbehalt zugunsten der Pauschalreiserichtlinie (Abs. 2) sowie
  Kostentragung für den Transfer bei Anflug eines Ausweichflughafens derselben Stadt oder Region
  (Abs. 3).
* Art. 9 Abs. 1 und 2: Unentgeltliche Betreuungsleistungen (Mahlzeiten und Erfrischungen,
  Hotelunterbringung nebst Flughafentransfer bei notwendiger Übernachtung oder zusätzlichem
  Aufenthalt sowie zwei unentgeltliche Telefongespräche, Telexe, Telefaxe oder E-Mails).
* Art. 10 Abs. 1 und 2: Aufschlagsverbot bei Höherstufung sowie 7-Tage-Teilerstattung bei
  Herabstufung (30 % bis 1500 km; 50 % innergemeinschaftlich über 1500 km außer Flügen zu
  französischen überseeischen Departements bzw. sonstig zwischen 1500 km und 3500 km; 75 % für
  alle übrigen Flüge einschließlich Flügen zwischen dem europäischen Hoheitsgebiet der
  Mitgliedstaaten und den französischen überseeischen Departements).
* Art. 12 Abs. 1 und 2: Verhältnis zu weiter gehendem Schadensersatz und Ausschluss des Abs. 1
  für Freiwillige.
* Art. 15 Abs. 1 und 2: Unabdingbarkeit der Fluggastrechte gegenüber einschränkenden oder
  ausschließenden Vertragsklauseln sowie Fortbestand des Nachforderungsrechts bei fehlender
  ordnungsgemäßer Unterrichtung oder Anwendung einer restriktiven Klausel.

Nicht modelliert:
* Die Angemessenheit des Verhältnisses von Mahlzeiten und Erfrischungen zur Wartezeit (Art. 9
  Abs. 1 Buchst. a) sowie die besondere Rücksichtnahme nach Art. 9 Abs. 3.
* Die konkrete Berechnung des Teilstreckenpreises bei mehrteiligen Flugscheinen im Rahmen des
  Art. 10 Abs. 2 (in `herabstufungErstattungCent` wird der maßgebliche Flugscheinpreis in Cent als
  Parameter übergeben; ganzzahlige Cent-Division ohne Rundungsregel für Bruchteile eines Cents).
* Nationales Schadensersatzrecht und das Übereinkommen von Montreal für weiter gehenden
  Schadensersatz (Art. 12) sowie Regressansprüche des Luftfahrtunternehmens gegen Dritte
  (Art. 13).
-/

namespace EuLawLean.Flug

open EuLawLean

def art7_1 : Zitat := zitat "32004R0261" "Art. 7 Abs. 1 Satz 1"
  "Wird auf diesen Artikel Bezug genommen, so erhalten die Fluggäste Ausgleichszahlungen in \
  folgender Höhe: a) 250 EUR bei allen Flügen über eine Entfernung von 1500 km oder weniger, \
  b) 400 EUR bei allen innergemeinschaftlichen Flügen über eine Entfernung von mehr als 1500 km \
  und bei allen anderen Flügen über eine Entfernung zwischen 1500 km und 3500 km, c) 600 EUR bei \
  allen nicht unter Buchstabe a) oder b) fallenden Flügen."

def art7_2 : Zitat := zitat "32004R0261" "Art. 7 Abs. 2"
  "Wird Fluggästen gemäß Artikel 8 eine anderweitige Beförderung zu ihrem Endziel mit einem \
  Alternativflug angeboten, dessen Ankunftszeit a) bei allen Flügen über eine Entfernung von \
  1500 km oder weniger nicht später als zwei Stunden oder b) bei allen innergemeinschaftlichen \
  Flügen über eine Entfernung von mehr als 1500 km und bei allen anderen Flügen über eine \
  Entfernung zwischen 1500 und 3500 km nicht später als drei Stunden oder c) bei allen nicht unter \
  Buchstabe a) oder b) fallenden Flügen nicht später als vier Stunden nach der planmäßigen \
  Ankunftszeit des ursprünglich gebuchten Fluges liegt, so kann das ausführende \
  Luftfahrtunternehmen die Ausgleichszahlungen nach Absatz 1 um 50 % kürzen."

def art7_3 : Zitat := zitat "32004R0261" "Art. 7 Abs. 3"
  "Die Ausgleichszahlungen nach Absatz 1 erfolgen durch Barzahlung, durch elektronische oder \
  gewöhnliche Überweisung, durch Scheck oder, mit schriftlichem Einverständnis des Fluggasts, in \
  Form von Reisegutscheinen und/oder anderen Dienstleistungen."

def art7_4 : Zitat := zitat "32004R0261" "Art. 7 Abs. 4"
  "Die in den Absätzen 1 und 2 genannten Entfernungen werden nach der Methode der \
  Großkreisentfernung ermittelt."

def art8_1 : Zitat := zitat "32004R0261" "Art. 8 Abs. 1"
  "Wird auf diesen Artikel Bezug genommen, so können Fluggäste wählen zwischen a) - der binnen \
  sieben Tagen zu leistenden vollständigen Erstattung der Flugscheinkosten nach den in Artikel 7 \
  Absatz 3 genannten Modalitäten zu dem Preis, zu dem der Flugschein erworben wurde, für nicht \
  zurückgelegte Reiseabschnitte sowie für bereits zurückgelegte Reiseabschnitte, wenn der Flug im \
  Hinblick auf den ursprünglichen Reiseplan des Fluggastes zwecklos geworden ist, gegebenenfalls \
  in Verbindung mit - einem Rückflug zum ersten Abflugort zum frühestmöglichen Zeitpunkt, \
  b) anderweitiger Beförderung zum Endziel unter vergleichbaren Reisebedingungen zum \
  frühestmöglichen Zeitpunkt oder c) anderweitiger Beförderung zum Endziel unter vergleichbaren \
  Reisebedingungen zu einem späteren Zeitpunkt nach Wunsch des Fluggastes, vorbehaltlich \
  verfügbarer Plätze."

def art8_2 : Zitat := zitat "32004R0261" "Art. 8 Abs. 2"
  "Absatz 1 Buchstabe a) gilt auch für Fluggäste, deren Flüge Bestandteil einer Pauschalreise \
  sind, mit Ausnahme des Anspruchs auf Erstattung, sofern dieser sich aus der Richtlinie \
  90/314/EWG ergibt."

def art8_3 : Zitat := zitat "32004R0261" "Art. 8 Abs. 3"
  "Befinden sich an einem Ort, in einer Stadt oder Region mehrere Flughäfen und bietet ein \
  ausführendes Luftfahrtunternehmen einem Fluggast einen Flug zu einem anderen als dem in der \
  ursprünglichen Buchung vorgesehenen Zielflughafen an, so trägt das ausführende \
  Luftfahrtunternehmen die Kosten für die Beförderung des Fluggastes von dem anderen Flughafen \
  entweder zu dem in der ursprünglichen Buchung vorgesehenen Zielflughafen oder zu einem sonstigen \
  nahe gelegenen, mit dem Fluggast vereinbarten Zielort."

def art9_1 : Zitat := zitat "32004R0261" "Art. 9 Abs. 1"
  "Wird auf diesen Artikel Bezug genommen, so sind Fluggästen folgende Leistungen unentgeltlich \
  anzubieten: a) Mahlzeiten und Erfrischungen in angemessenem Verhältnis zur Wartezeit, \
  b) Hotelunterbringung, falls - ein Aufenthalt von einer Nacht oder mehreren Nächten notwendig \
  ist oder - ein Aufenthalt zusätzlich zu dem vom Fluggast beabsichtigten Aufenthalt notwendig \
  ist, c) Beförderung zwischen dem Flughafen und dem Ort der Unterbringung (Hotel oder Sonstiges)."

def art9_2 : Zitat := zitat "32004R0261" "Art. 9 Abs. 2"
  "Außerdem wird den Fluggästen angeboten, unentgeltlich zwei Telefongespräche zu führen oder zwei \
  Telexe oder Telefaxe oder E-Mails zu versenden."

def art10_1 : Zitat := zitat "32004R0261" "Art. 10 Abs. 1"
  "Verlegt ein ausführendes Luftfahrtunternehmen einen Fluggast in eine höhere Klasse als die, \
  für die der Flugschein erworben wurde, so darf es dafür keinerlei Aufschlag oder Zuzahlung \
  erheben."

def art10_2 : Zitat := zitat "32004R0261" "Art. 10 Abs. 2"
  "Verlegt ein ausführendes Luftfahrtunternehmen einen Fluggast in eine niedrigere Klasse als die, \
  für die der Flugschein erworben wurde, so erstattet es binnen sieben Tagen nach den in Artikel 7 \
  Absatz 3 genannten Modalitäten a) bei allen Flügen über eine Entfernung von 1500 km oder weniger \
  30 % des Preises des Flugscheins oder b) bei allen innergemeinschaftlichen Flügen über eine \
  Entfernung von mehr als 1500 km, mit Ausnahme von Flügen zwischen dem europäischen Hoheitsgebiet \
  der Mitgliedstaaten und den französischen überseeischen Departements, und bei allen anderen \
  Flügen über eine Entfernung zwischen 1500 km und 3500 km 50 % des Preises des Flugscheins oder \
  c) bei allen nicht unter Buchstabe a) oder b) fallenden Flügen, einschließlich Flügen zwischen \
  dem europäischen Hoheitsgebiet der Mitgliedstaaten und den französischen überseeischen \
  Departements, 75 % des Preises des Flugscheins."

def art12_1 : Zitat := zitat "32004R0261" "Art. 12 Abs. 1"
  "Diese Verordnung gilt unbeschadet eines weiter gehenden Schadensersatzanspruchs des Fluggastes. \
  Die nach dieser Verordnung gewährte Ausgleichsleistung kann auf einen solchen \
  Schadensersatzanspruch angerechnet werden."

def art12_2 : Zitat := zitat "32004R0261" "Art. 12 Abs. 2"
  "Unbeschadet der einschlägigen Grundsätze und Vorschriften des einzelstaatlichen Rechts, \
  einschließlich der Rechtsprechung, gilt Absatz 1 nicht für Fluggäste, die nach Artikel 4 \
  Absatz 1 freiwillig auf eine Buchung verzichtet haben."

def art15_1 : Zitat := zitat "32004R0261" "Art. 15 Abs. 1"
  "Die Verpflichtungen gegenüber Fluggästen gemäß dieser Verordnung dürfen - insbesondere durch \
  abweichende oder restriktive Bestimmungen im Beförderungsvertrag - nicht eingeschränkt oder \
  ausgeschlossen werden."

def art15_2 : Zitat := zitat "32004R0261" "Art. 15 Abs. 2"
  "Wird dennoch eine abweichende oder restriktive Bestimmung bei einem Fluggast angewandt oder \
  wird der Fluggast nicht ordnungsgemäß über seine Rechte unterrichtet und hat er aus diesem Grund \
  einer Ausgleichsleistung zugestimmt, die unter der in dieser Verordnung vorgesehenen Leistung \
  liegt, so ist der Fluggast weiterhin berechtigt, die erforderlichen Schritte bei den zuständigen \
  Gerichten oder Stellen zu unternehmen, um eine zusätzliche Ausgleichsleistung zu erhalten."

-- Art. 7: Ausgleichszahlung, 50-%-Kürzung und Zahlungsmodalitäten --

/-- Art. 7 Abs. 1 Buchst. a–c: Pauschaler Ausgleichsbetrag in Euro je Entfernungskategorie. -/
def ausgleichBasisEuro : Entfernungskategorie → Nat
  | .bis1500 => 250
  | .mittelOderInnergemeinschaftlich => 400
  | .ueber3500Sonstig => 600

/-- Art. 7 Abs. 1 und 4: Pauschaler Ausgleichsbetrag in Euro aus Großkreisentfernung und
    Innergemeinschaftlichkeit. -/
def ausgleichBasisEuroVonStrecke (grosskreisKm : Nat) (innergemeinschaftlich : Bool) : Nat :=
  ausgleichBasisEuro (entfernungskategorie grosskreisKm innergemeinschaftlich)

/-- Art. 7 Abs. 2 Buchst. a–c: Höchstzulässige Ankunftsverzögerung des Alternativflugs in Minuten,
    bis zu der das Luftfahrtunternehmen den Ausgleich um 50 % kürzen darf (2 h / 3 h / 4 h). -/
def kuerzungsSchwelleMin : Entfernungskategorie → Nat
  | .bis1500 => 120
  | .mittelOderInnergemeinschaftlich => 180
  | .ueber3500Sonstig => 240

/-- Art. 7 Abs. 2: Darf das ausführende Luftfahrtunternehmen bei anderweitiger Beförderung nach
    Art. 8 die Ausgleichszahlung um 50 % kürzen? -/
def kuerzungArt7_2Zulaessig (k : Entfernungskategorie) (ankunftsVerzoegerungMin : Nat) : Bool :=
  ankunftsVerzoegerungMin ≤ kuerzungsSchwelleMin k

/-- Art. 7 Abs. 1 und 2: Ausgleichsbetrag in Euro unter Berücksichtigung einer etwaigen zulässigen
    50-%-Kürzung durch das ausführende Luftfahrtunternehmen (`kuerzungAusgeuebt`). -/
def ausgleichNachKuerzungEuro (k : Entfernungskategorie) (ankunftsVerzoegerungMin : Nat)
    (kuerzungAusgeuebt : Bool) : Nat :=
  let basis := ausgleichBasisEuro k
  if kuerzungAusgeuebt && kuerzungArt7_2Zulaessig k ankunftsVerzoegerungMin then basis / 2
  else basis

/-- Zahlungsmodalitäten nach Art. 7 Abs. 3 (auch maßgeblich für Art. 8 Abs. 1 Buchst. a und
    Art. 10 Abs. 2). -/
inductive Zahlungsart where
  | barzahlung
  | ueberweisung
  | scheck
  | reisegutscheinOderDienstleistung
deriving DecidableEq, Repr

/-- Art. 7 Abs. 3: Ist die gewählte Zahlungsart zulässig? Reisegutscheine und andere
    Dienstleistungen erfordern das schriftliche Einverständnis des Fluggastes. -/
def zahlungsartZulaessigArt7_3 (art : Zahlungsart) (schriftlichesEinverstaendnis : Bool) : Bool :=
  match art with
  | .reisegutscheinOderDienstleistung => schriftlichesEinverstaendnis
  | _ => true

-- Art. 8 und Art. 9: Unterstützung und Betreuung --

/-- Art. 8 Abs. 1 Buchst. a–c: Die drei Wahlmöglichkeiten des Fluggastes bei Bezugnahme auf Art. 8. -/
inductive UnterstuetzungsWahlArt8 where
  /-- Vollständige Erstattung binnen sieben Tagen (ggf. mit Rückflug zum ersten Abflugort,
      Buchst. a). -/
  | erstattungBinnen7Tagen
  /-- Anderweitige Beförderung zum Endziel zum frühestmöglichen Zeitpunkt (Buchst. b). -/
  | anderweitigFruehestmoeglich
  /-- Anderweitige Beförderung zu einem späteren Zeitpunkt nach Wunsch vorbehaltlich verfügbarer
      Plätze (Buchst. c). -/
  | anderweitigSpaeterNachWunsch
deriving DecidableEq, Repr

/-- Art. 8 Abs. 1 Buchst. a und Art. 10 Abs. 2: Gesetzliche Erstattungsfrist in Tagen. -/
def erstattungsFristTage : Nat := 7

/-- Art. 8 Abs. 1 Buchst. a und Art. 10 Abs. 2: Erfolgt eine Erstattung innerhalb der
    Sieben-Tage-Frist (`tage ≤ 7`)? -/
def erstattungFristgerecht (tage : Nat) : Bool :=
  tage ≤ erstattungsFristTage

/-- Art. 8 Abs. 2: Besteht der Erstattungsanspruch nach Art. 8 Abs. 1 Buchst. a bei einer
    Pauschalreise? Er entfällt, sofern sich ein Erstattungsanspruch aus der Pauschalreiserichtlinie
    ergibt (`some true` → `nein`, `some false` → `ja`, `none` → `offen`).
    Hinweis: Gemäß Art. 29 UAbs. 2 der Richtlinie (EU) 2015/2302 gelten Verweise auf die
    aufgehobene Richtlinie 90/314/EWG als Verweise auf die Richtlinie (EU) 2015/2302. -/
def erstattungPauschalreiseArt8_2 (erstattungAusPauschalreiseRL : Option Bool) : Ergebnis :=
  match erstattungAusPauschalreiseRL with
  | some true => .nein
  | some false => .ja
  | none => .offen

/-- Art. 8 Abs. 3: Trägt das ausführende Luftfahrtunternehmen die Transferkosten zum ursprünglich
    gebuchten Zielflughafen (oder einem vereinbarten nahe gelegenen Zielort)? -/
def transferKostenAusweichflughafenArt8_3 (mehrereFlughaefenInRegion abweichenderZielflughafen : Bool) :
    Bool :=
  mehrereFlughaefenInRegion && abweichenderZielflughafen

/-- Art. 9 Abs. 2: Anzahl der unentgeltlich anzubietenden Kommunikationen (Telefongespräche,
    Telexe, Telefaxe oder E-Mails). -/
def kostenfreieKommunikationenArt9_2 : Nat := 2

/-- Leistungsumfang der unentgeltlichen Betreuung nach Art. 9 Abs. 1 und 2. -/
structure BetreuungsUmfangArt9 where
  /-- Mahlzeiten und Erfrischungen in angemessenem Verhältnis zur Wartezeit (Abs. 1 Buchst. a). -/
  mahlzeitenUndErfrischungen : Bool
  /-- Hotelunterbringung (Abs. 1 Buchst. b) und Transfer Flughafen–Unterbringung (Abs. 1 Buchst. c). -/
  hotelUndTransfer : Bool
  /-- Anzahl unentgeltlicher Telefongespräche, Telexe, Telefaxe oder E-Mails (Abs. 2). -/
  kommunikationen : Nat
deriving DecidableEq, Repr

/-- Art. 9 Abs. 1 und 2: Bestimmung des unentgeltlich anzubietenden Betreuungsumfangs. -/
def betreuungsUmfangArt9 (uebernachtungNoetig zusatzaufenthaltNoetig : Bool) :
    BetreuungsUmfangArt9 where
  mahlzeitenUndErfrischungen := true
  hotelUndTransfer := uebernachtungNoetig || zusatzaufenthaltNoetig
  kommunikationen := kostenfreieKommunikationenArt9_2

-- Art. 10: Höherstufung und Herabstufung --

/-- Art. 10 Abs. 1: Darf das ausführende Luftfahrtunternehmen bei einer Höherstufung einen
    Aufschlag oder eine Zuzahlung erheben? Stets `nein`. -/
def hoeherstufungAufschlagZulaessigArt10_1 : Ergebnis := .nein

/-- Art. 10 Abs. 2 Buchst. a–c: Prozentsatz der binnen sieben Tagen zu erstattenden
    Flugscheinkosten bei Herabstufung in eine niedrigere Klasse.
    * Buchst. a: 30 % bei Flügen ≤ 1500 km.
    * Buchst. b: 50 % bei innergemeinschaftlichen Flügen > 1500 km (ausgenommen Flüge zwischen dem
      europäischen Hoheitsgebiet der Mitgliedstaaten und den französischen überseeischen
      Departements) sowie bei anderen Flügen zwischen 1500 km und 3500 km.
    * Buchst. c: 75 % bei allen übrigen Flügen, einschließlich Flügen zwischen dem europäischen
      Hoheitsgebiet der Mitgliedstaaten und den französischen überseeischen Departements. -/
def herabstufungProzentArt10_2 (grosskreisKm : Nat)
    (innergemeinschaftlich flugEuZuFranzUebersee : Bool) : Nat :=
  if grosskreisKm ≤ 1500 then 30
  else if flugEuZuFranzUebersee then 75
  else if innergemeinschaftlich || grosskreisKm ≤ 3500 then 50
  else 75

/-- Art. 10 Abs. 2: Erstattungsbetrag in Cent bei Herabstufung (ganzzahlige Division bei
    Cent-Bruchteilen). -/
def herabstufungErstattungCent (flugscheinpreisCent grosskreisKm : Nat)
    (innergemeinschaftlich flugEuZuFranzUebersee : Bool) : Nat :=
  flugscheinpreisCent * herabstufungProzentArt10_2 grosskreisKm innergemeinschaftlich
    flugEuZuFranzUebersee / 100

-- Art. 12 und Art. 15: Weiter gehender Schadensersatz und Unabdingbarkeit --

/-- Art. 12 Abs. 1 Satz 1 und Abs. 2: Schließt die Verordnung einen weiter gehenden
    Schadensersatzanspruch aus?
    * Ohne freiwilligen Verzicht (`false`, Art. 12 Abs. 1 Satz 1): Nein (`nein`) — die Verordnung
      gilt unbeschadet eines weiter gehenden Schadensersatzanspruchs (ob ein solcher nach
      sonstigem Recht besteht, regelt die Verordnung nicht).
    * Bei freiwilligem Verzicht nach Art. 4 Abs. 1 (`true`, Art. 12 Abs. 2): Abs. 1 gilt nicht,
      unbeschadet des einzelstaatlichen Rechts (`offen`). -/
def weitergehenderSchadensersatzArt12 (freiwilligerVerzicht : Bool) : Ergebnis :=
  if freiwilligerVerzicht then .offen else .nein

/-- Art. 12 Abs. 1 Satz 2 i. V. m. Abs. 2: Darf die nach der Verordnung gewährte
    Ausgleichsleistung auf einen weiter gehenden Schadensersatzanspruch angerechnet werden?
    * Ohne freiwilligen Verzicht (`false`, Art. 12 Abs. 1 Satz 2): Ja (`ja`).
    * Bei freiwilligem Verzicht nach Art. 4 Abs. 1 (`true`, Art. 12 Abs. 2): Abs. 1 gilt nicht;
      die Anrechenbarkeit richtet sich nach dem einzelstaatlichen Recht (`offen`). -/
def anrechnungAufSchadensersatzZulaessigArt12_1 (freiwilligerVerzicht : Bool) : Ergebnis :=
  if freiwilligerVerzicht then .offen else .ja

/-- Art. 15 Abs. 1: Ist eine Bestimmung im Beförderungsvertrag zulässig, die Verpflichtungen
    gegenüber Fluggästen nach der Verordnung einschränkt oder ausschließt?
    * `schraenktEinOderSchliesstAus = true`: nach Art. 15 Abs. 1 unzulässig (`nein`).
    * `schraenktEinOderSchliesstAus = false`: keine Beschränkung im Sinne des Art. 15 Abs. 1; die
      Wirksamkeit richtet sich nach dem sonstigen Vertragsrecht (`offen`). -/
def vertragsklauselZulaessigArt15_1 (schraenktEinOderSchliesstAus : Bool) : Ergebnis :=
  if schraenktEinOderSchliesstAus then .nein else .offen

/-- Art. 15 Abs. 2: Bleibt der Fluggast berechtigt, eine zusätzliche Ausgleichsleistung gerichtlich
    oder bei zuständigen Stellen geltend zu machen, wenn eine abweichende/restriktive Bestimmung
    angewandt oder er nicht ordnungsgemäß unterrichtet wurde, er einer geringeren Ausgleichsleistung
    zugestimmt hat und dies aus diesem Grund (`kausal`) geschah?
    * Alle drei Voraussetzungen einschließlich Kausalität (`some true`) erfüllt → `ja`.
    * Fehlt eine Voraussetzung oder ist die Kausalität („aus diesem Grund“) verneint bzw. ungeklärt
      (`some false` / `none`), greift Art. 15 Abs. 2 nicht unmittelbar (`offen`). -/
def nachforderungZulaessigArt15_2 (restriktiveKlauselOderFehlendeUnterrichtung
    geringererLeistungZugestimmt : Bool) (kausal : Option Bool) : Ergebnis :=
  if restriktiveKlauselOderFehlendeUnterrichtung && geringererLeistungZugestimmt then
    match kausal with
    | some true => .ja
    | some false => .offen
    | none => .offen
  else .offen

-- Schwellen-, Grenz- und Struktursätze --

theorem art7_ausgleich_grenzen :
    ausgleichBasisEuroVonStrecke 1499 false = 250 ∧
    ausgleichBasisEuroVonStrecke 1500 false = 250 ∧
    ausgleichBasisEuroVonStrecke 1501 false = 400 ∧
    ausgleichBasisEuroVonStrecke 3500 false = 400 ∧
    ausgleichBasisEuroVonStrecke 3501 false = 600 ∧
    ausgleichBasisEuroVonStrecke 1500 true = 250 ∧
    ausgleichBasisEuroVonStrecke 1501 true = 400 ∧
    ausgleichBasisEuroVonStrecke 3501 true = 400 := by
  decide

theorem art7_2_kuerzung_grenzen :
    ausgleichNachKuerzungEuro .bis1500 120 true = 125 ∧
    ausgleichNachKuerzungEuro .bis1500 121 true = 250 ∧
    ausgleichNachKuerzungEuro .mittelOderInnergemeinschaftlich 180 true = 200 ∧
    ausgleichNachKuerzungEuro .mittelOderInnergemeinschaftlich 181 true = 400 ∧
    ausgleichNachKuerzungEuro .ueber3500Sonstig 240 true = 300 ∧
    ausgleichNachKuerzungEuro .ueber3500Sonstig 241 true = 600 ∧
    ausgleichNachKuerzungEuro .ueber3500Sonstig 240 false = 600 := by
  decide

/-- Jede zulässige Kürzung nach Art. 7 Abs. 2 halbiert den pauschalen Ausgleichsbetrag exakt. -/
theorem kuerzung_ist_exakte_haelfte (k : Entfernungskategorie) (m : Nat)
    (h : m ≤ kuerzungsSchwelleMin k) :
    ausgleichNachKuerzungEuro k m true * 2 = ausgleichBasisEuro k := by
  cases k <;> simp [ausgleichNachKuerzungEuro, kuerzungArt7_2Zulaessig,
    kuerzungsSchwelleMin, ausgleichBasisEuro] at h ⊢ <;> simp [h]

theorem art8_und_art10_erstattungsfrist_grenzen :
    erstattungFristgerecht 7 = true ∧
    erstattungFristgerecht 8 = false := by
  decide

theorem art10_herabstufung_grenzen :
    hoeherstufungAufschlagZulaessigArt10_1 = .nein ∧
    herabstufungProzentArt10_2 1499 false false = 30 ∧
    herabstufungProzentArt10_2 1500 false false = 30 ∧
    herabstufungProzentArt10_2 1501 false false = 50 ∧
    herabstufungProzentArt10_2 3500 false false = 50 ∧
    herabstufungProzentArt10_2 3501 false false = 75 ∧
    herabstufungProzentArt10_2 1501 true false = 50 ∧
    herabstufungProzentArt10_2 3501 true false = 50 ∧
    herabstufungProzentArt10_2 7000 true true = 75 ∧
    herabstufungErstattungCent 100000 1500 false false = 30000 ∧
    herabstufungErstattungCent 100000 2000 true false = 50000 ∧
    herabstufungErstattungCent 100000 7000 true true = 75000 := by
  decide

-- Definitionssätze zu Art. 7 Abs. 3, Art. 8 Abs. 2–3, Art. 9, Art. 12 und Art. 15 --

theorem art7_3_zahlungsarten_definition :
    zahlungsartZulaessigArt7_3 .barzahlung false = true ∧
    zahlungsartZulaessigArt7_3 .ueberweisung false = true ∧
    zahlungsartZulaessigArt7_3 .scheck false = true ∧
    zahlungsartZulaessigArt7_3 .reisegutscheinOderDienstleistung false = false ∧
    zahlungsartZulaessigArt7_3 .reisegutscheinOderDienstleistung true = true := by
  decide

theorem art8_und_art9_folgen_definition :
    erstattungPauschalreiseArt8_2 (some true) = .nein ∧
    erstattungPauschalreiseArt8_2 (some false) = .ja ∧
    erstattungPauschalreiseArt8_2 none = .offen ∧
    transferKostenAusweichflughafenArt8_3 true true = true ∧
    transferKostenAusweichflughafenArt8_3 true false = false ∧
    (betreuungsUmfangArt9 false false) =
      { mahlzeitenUndErfrischungen := true, hotelUndTransfer := false, kommunikationen := 2 } ∧
    (betreuungsUmfangArt9 true false).hotelUndTransfer = true ∧
    (betreuungsUmfangArt9 false true).hotelUndTransfer = true := by
  decide

theorem art12_und_art15_unabdingbarkeit_definition :
    weitergehenderSchadensersatzArt12 false = .nein ∧
    weitergehenderSchadensersatzArt12 true = .offen ∧
    anrechnungAufSchadensersatzZulaessigArt12_1 false = .ja ∧
    anrechnungAufSchadensersatzZulaessigArt12_1 true = .offen ∧
    vertragsklauselZulaessigArt15_1 true = .nein ∧
    vertragsklauselZulaessigArt15_1 false = .offen ∧
    nachforderungZulaessigArt15_2 true true (some true) = .ja ∧
    nachforderungZulaessigArt15_2 true true (some false) = .offen ∧
    nachforderungZulaessigArt15_2 true true none = .offen ∧
    nachforderungZulaessigArt15_2 false true (some true) = .offen ∧
    nachforderungZulaessigArt15_2 true false (some true) = .offen := by
  decide

end EuLawLean.Flug
