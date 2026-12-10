import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Fahrgastrechte im Kraftomnibusverkehr (VO (EU) Nr. 181/2011)

Fassung: Amtsblatt der EU L 55 vom 28. 2. 2011, S. 1 (`32011R0181`).
Unmittelbare Geltung als Verordnung ab dem 1. März 2013 (Art. 34).

Modelliert:
* Art. 34: Anwendungsbeginn am 1. März 2013 (`20130301`) und unmittelbare Geltung.
* Art. 2 Abs. 1–3 und 8: Geltungsbereich für Linienverkehrsdienste mit Abfahrts- oder Ankunftsort
  in einem Mitgliedstaat samt der 250-km-Wegstreckenschwelle (voller Schutz ab 250 km vs.
  Kernrechte unter 250 km nach Abs. 2), Gelegenheitsverkehrsdienste (Abs. 3) sowie
  Pauschalreise-Ausschluss (Abs. 8).
* Art. 4 Abs. 2 und Art. 6 Abs. 1–2: Diskriminierungsverbot bei Beförderungsbedingungen und
  Tarifen (unbeschadet Sozialtarife) sowie Unabdingbarkeit zugunsten der Fahrgäste (günstigere
  Bedingungen zulässig).
* Art. 7 Abs. 2 und Art. 8: Unionsrechtliche Untergrenzen für nationale Unfall-Höchstgrenzen
  (220 000 EUR je Fahrgast, 1 200 EUR je Gepäckstück; voller Ersatz für Rollstühle und
  Mobilitätshilfen) sowie unmittelbare praktische Hilfe nach Unfällen (Unterbringungsdeckel
  80 EUR/Nacht, höchstens zwei Nächte).
* Art. 9 Abs. 1–2, Art. 10 Abs. 1, 4–5 und Art. 14 Abs. 1, 4: Beförderungsanspruch behinderter
  Menschen und Personen mit eingeschränkter Mobilität (PRM) ohne Aufpreis, eng begrenzte
  Ausnahmen (Sicherheit, Bauart/Infrastruktur), kostenlose Begleitperson, schriftliche Gründe
  binnen fünf Arbeitstagen sowie Voraussetzungen der Hilfeleistung (36-Stunden-Voranmeldung;
  Einfinden höchstens 60 Minuten bzw. mangels Vorgabe spätestens 30 Minuten vor Abfahrt;
  Zumutbarkeitsbemühungen ohne Meldung).
* Art. 19 Abs. 1, 2, 4, 5 und Art. 23 Abs. 1: Wahlrecht (Fortsetzung/Weiterreise oder
  Erstattung) bei Überbuchung, Annullierung oder Abfahrtsverspätung von mehr als 120 Minuten,
  50-%-Fahrpreisentschädigung bei unterlassenem Wahlrechtsangebot des Beförderers (Abs. 2; zwei
  Lesarten für Abfahrten von einer Bushaltestelle statt eines Busbahnhofs), einmonatige
  Zahlungsfrist für die Entschädigung, 14-tägige Erstattungsfrist (Abs. 5) sowie Ausnahme für
  Fahrscheine mit offenen Reisedaten (Art. 23 Abs. 1, ausgenommen Zeitfahrkarten).
* Art. 20 Abs. 1 und 4: 30-Minuten-Informationsfrist ab Busbahnhof (sowie elektronische
  Bereitstellung ab Bushaltestelle auf Verlangen, sofern machbar).
* Art. 21 und Art. 23 Abs. 1–2: Kostenlose Hilfeleistung (Verpflegung nach Buchst. a; Hotel bis
  80 EUR/Nacht und höchstens zwei Nächte nach Buchst. b) bei Fahrten über 3 Stunden (> 180 Min.)
  ab Busbahnhof bei Annullierung oder Verspätung von mehr als 90 Minuten; Befreiung allein von
  der Unterbringungspflicht (Buchst. b) bei nachgewiesenen widrigen Wetterbedingungen oder
  schweren Naturkatastrophen (Art. 23 Abs. 2).
* Art. 27: Beschwerdefristen (Einreichung binnen drei Monaten, Zwischenbescheid binnen eines
  Monats, endgültige Antwort binnen drei Monaten; nach Art. 2 Abs. 2 auch unter 250 km anwendbar).

Nicht modelliert:
* Befristete mitgliedstaatliche Ausnahmen nach Art. 2 Abs. 4–5 (höchstens vier Jahre ab 1. März
  2013 mit einmaliger Verlängerung, zeitlich ausgelaufen) sowie nationale Ausnahmen für
  Kapitel III bei mindestens gleichwertigem nationalem Schutzniveau nach Art. 18 und die
  befristete Fahrerschulungsausnahme nach Art. 16 Abs. 2.
* Zurechnung anderer ausführender Parteien (Art. 5), nationale Schadensberechnung bei Tod,
  Körperverletzung oder Gepäckverlust (Art. 7 Abs. 1), Betriebsunfähigkeit während der Fahrt
  (Art. 19 Abs. 3), Information über alternative Anschlüsse (Art. 20 Abs. 2), weitergehende
  Schadensersatzansprüche nach nationalem Recht (Art. 22).
* Zugangsbedingungen, Benennung von Busbahnhöfen, Mitteilungen an Dritte, Schulungen,
  Entschädigung für Mobilitätshilfen nach Art. 17 sowie die Leistungslisten in Anhang I und II.
* Allgemeine Reiseinformationen, Unterrichtung über Fahrgastrechte, nationale Durchsetzungsstellen,
  Berichterstattung, Zusammenarbeit und Sanktionen (Art. 24–26, 28–33).
-/

namespace EuLawLean.BusSchiff.Bus

open EuLawLean

/-- Datum als Ganzzahl im Format `YYYYMMDD` (z. B. `20130301` für den 1. März 2013). -/
abbrev DatumZahl := Nat

/-- Verordnung (EU) Nr. 181/2011 über die Fahrgastrechte im Kraftomnibusverkehr. -/
def busFahrgastrechteVO : Rechtsakt where
  celex := "32011R0181"
  kurz := "Bus-Fahrgastrechte-VO"
  titel := "Verordnung (EU) Nr. 181/2011 über die Fahrgastrechte im Kraftomnibusverkehr"
  fassung := "Amtsblatt L 55 vom 28. 2. 2011"

-- Amtliche Zitate aus sources/extracts/32011R0181.txt --

def art2_1 : Zitat := zitat "32011R0181" "Art. 2 Abs. 1"
  "Diese Verordnung gilt für Fahrgäste von Linienverkehrsdiensten für nicht näher bestimmte \
  Gruppen von Fahrgästen, bei denen der Abfahrts- oder der Ankunftsort des Fahrgastes im \
  Hoheitsgebiet eines Mitgliedstaats liegt und bei denen die planmäßige Wegstrecke 250 km oder \
  mehr beträgt."

def art2_2 : Zitat := zitat "32011R0181" "Art. 2 Abs. 2"
  "Bezüglich der Verkehrsdienste gemäß Absatz 1, bei denen die planmäßige Wegstrecke weniger als \
  250 km beträgt, gelten Artikel 4 Absatz 2, Artikel 9, Artikel 10 Absatz 1, Artikel 16 Absatz 1 \
  Buchstabe b und Artikel 16 Absatz 2, Artikel 17 Absätze 1 und 2 sowie die Artikel 24 bis 28."

def art2_3 : Zitat := zitat "32011R0181" "Art. 2 Abs. 3"
  "Zudem gilt diese Verordnung mit Ausnahme der Artikel 9 bis 16, des Artikels 17 Absatz 3 und \
  der Kapitel IV, V und VI für Passagiere von Gelegenheitsverkehrsdiensten, wenn der ursprüngliche \
  Abfahrtsort oder der endgültige Ankunftsort des Fahrgastes im Hoheitsgebiet eines Mitgliedstaats \
  liegt."

def art2_8 : Zitat := zitat "32011R0181" "Art. 2 Abs. 8"
  "Diese Verordnung berührt nicht die Fahrgastrechte nach der Richtlinie 90/314/EWG und gilt \
  nicht für Fälle, in denen eine Pauschalreise gemäß der genannten Richtlinie aus anderen Gründen \
  als der Annullierung eines Linienverkehrsdienstes annulliert wird."

def art4_2 : Zitat := zitat "32011R0181" "Art. 4 Abs. 2"
  "Unbeschadet der Sozialtarife werden die von Beförderern angewandten Vertragsbedingungen und \
  Tarife der Allgemeinheit ohne jegliche unmittelbare oder mittelbare Diskriminierung aufgrund \
  der Staatsangehörigkeit des Endkunden oder des Ortes der Niederlassung des Beförderers oder \
  Fahrscheinverkäufers in der Union angeboten."

def art6_1 : Zitat := zitat "32011R0181" "Art. 6 Abs. 1"
  "Die Verpflichtungen gegenüber den Fahrgästen gemäß dieser Verordnung dürfen nicht eingeschränkt \
  oder aufgehoben werden, insbesondere nicht durch abweichende oder einschränkende Bestimmungen im \
  Beförderungsvertrag."

def art6_2 : Zitat := zitat "32011R0181" "Art. 6 Abs. 2"
  "Die Beförderer können Vertragsbedingungen anbieten, die für den Fahrgast günstiger sind als die \
  in dieser Verordnung festgelegten Bedingungen."

def art7_2 : Zitat := zitat "32011R0181" "Art. 7 Abs. 2"
  "Darin vorgesehene Höchstgrenzen für die Entschädigung bei Tod oder Körperverletzung sowie bei \
  Verlust oder Beschädigung von Gepäck dürfen pro Schadensfall nicht weniger betragen als a) \
  220 000 EUR je Fahrgast; b) 1 200 EUR je Gepäckstück. Die Entschädigung im Falle einer \
  Beschädigung von Rollstühlen und anderen Mobilitätshilfen oder Hilfsgeräten entspricht stets dem \
  Wiederbeschaffungswert oder den Reparaturkosten der verloren gegangenen oder beschädigten \
  Ausrüstung."

def art8_hotel : Zitat := zitat "32011R0181" "Art. 8"
  "Der Beförderer kann die Gesamtkosten der Unterbringung je Fahrgast auf 80 EUR pro Nacht und \
  auf höchstens zwei Nächte beschränken."

def art9_1 : Zitat := zitat "32011R0181" "Art. 9 Abs. 1"
  "Beförderer, Reisevermittler und Reiseveranstalter dürfen sich nicht allein aufgrund der \
  Behinderung oder der eingeschränkten Mobilität einer Person weigern, eine Reservierung \
  vorzunehmen, einen Fahrschein auszustellen oder auf sonstige Weise zur Verfügung zu stellen oder \
  die Person an Bord des Fahrzeugs zu nehmen."

def art9_2 : Zitat := zitat "32011R0181" "Art. 9 Abs. 2"
  "Reservierungen und Fahrscheine sind für behinderte Menschen und Personen mit eingeschränkter \
  Mobilität ohne Aufpreis anzubieten."

def art10_1 : Zitat := zitat "32011R0181" "Art. 10 Abs. 1"
  "Unbeschadet des Artikels 9 Absatz 1 können Beförderer, Reisevermittler und Reiseveranstalter \
  sich aufgrund der Behinderung oder eingeschränkten Mobilität einer Person weigern, eine \
  Reservierung vorzunehmen, einen Fahrschein auszustellen oder auf sonstige Weise zur Verfügung zu \
  stellen oder die Person an Bord des Fahrzeugs zu nehmen,"

def art10_4 : Zitat := zitat "32011R0181" "Art. 10 Abs. 4"
  "Eine solche Begleitperson wird kostenlos befördert; sofern machbar, wird ihr ein Sitzplatz \
  neben dem behinderten Menschen oder der Person mit eingeschränkter Mobilität zugewiesen."

def art10_5 : Zitat := zitat "32011R0181" "Art. 10 Abs. 5"
  "Machen Beförderer, Reisevermittler oder Reiseveranstalter von der Ausnahmeregelung nach \
  Absatz 1 Gebrauch, so unterrichten sie den behinderten Menschen oder die Person mit \
  eingeschränkter Mobilität unverzüglich — und auf Verlangen schriftlich innerhalb von fünf \
  Arbeitstagen nach dem Antrag — über die entsprechenden Gründe."

def art14_1_a : Zitat := zitat "32011R0181" "Art. 14 Abs. 1"
  "der Hilfsbedarf dem Beförderer, Busbahnhofbetreiber, Reisevermittler oder Reiseveranstalter \
  spätestens 36 Stunden vor dem Zeitpunkt, zu dem die Hilfeleistung benötigt wird, gemeldet wurde \
  und"

def art14_1_b : Zitat := zitat "32011R0181" "Art. 14 Abs. 1"
  "sich der Betreffende an der benannten Stelle einfindet, und zwar i) zu einem im Voraus vom \
  Beförderer festgelegten Zeitpunkt, der höchstens 60 Minuten vor der veröffentlichten \
  Abfahrtszeit liegt, es sei denn, eine kürzere Frist wird zwischen dem Beförderer und dem \
  Fahrgast vereinbart, oder ii) falls keine Zeit angegeben wurde, spätestens 30 Minuten vor der \
  veröffentlichten Abfahrtszeit."

def art14_4 : Zitat := zitat "32011R0181" "Art. 14 Abs. 4"
  "Ist keine Meldung gemäß Absatz 1 Buchstabe a oder Absatz 2 erfolgt, unternehmen die Beförderer, \
  Busbahnhofbetreiber, Reisevermittler und Reiseveranstalter alle zumutbaren Anstrengungen, um zu \
  gewährleisten, dass die Hilfeleistung derart erfolgt, dass behinderte Menschen oder Personen mit \
  eingeschränkter Mobilität in abfahrende Verkehrsdienste einsteigen, zu Anschlussverkehrsdiensten \
  umsteigen und aus ankommenden Verkehrsdiensten aussteigen können, für die sie einen Fahrschein \
  erworben haben."

def art19_1 : Zitat := zitat "32011R0181" "Art. 19 Abs. 1"
  "Muss ein Beförderer vernünftigerweise davon ausgehen, dass die Abfahrt eines \
  Linienverkehrsdienstes von einem Busbahnhof annulliert wird oder sich um mehr als 120 Minuten \
  verzögert, oder im Fall einer Überbuchung bietet er den Fahrgästen unverzüglich Folgendes zur \
  Auswahl an:"

def art19_2 : Zitat := zitat "32011R0181" "Art. 19 Abs. 2"
  "Bietet der Beförderer dem Fahrgast nicht die in Absatz 1 genannte Auswahl an, so hat der \
  Fahrgast zusätzlich zu der Erstattung des Fahrpreises nach Absatz 1 Buchstabe b einen Anspruch \
  auf Entschädigung in Höhe von 50 % des Fahrpreises. Der Beförderer zahlt diesen Betrag \
  innerhalb eines Monats nach Einreichung des Antrags auf Entschädigung."

def art19_4 : Zitat := zitat "32011R0181" "Art. 19 Abs. 4"
  "Wird ein Linienverkehrsdienst annulliert oder verzögert sich seine Abfahrt von einer \
  Bushaltestelle um mehr als 120 Minuten, so haben die Fahrgäste Anspruch auf Fortsetzung der \
  Fahrt oder Weiterreise mit geänderter Streckenführung oder auf Erstattung des Fahrpreises durch \
  den Beförderer nach Absatz 1."

def art19_5 : Zitat := zitat "32011R0181" "Art. 19 Abs. 5"
  "Die in Absatz 1 Buchstabe b und Absatz 4 genannte Erstattung des Fahrpreises erfolgt binnen \
  14 Tagen, nachdem das Angebot gemacht worden oder der Erstattungsantrag eingegangen ist."

def art20_1 : Zitat := zitat "32011R0181" "Art. 20 Abs. 1"
  "Bei Annullierung oder Verspätung der Abfahrt eines Linienverkehrsdienstes informiert der \
  Beförderer oder gegebenenfalls der Busbahnhofbetreiber die Fahrgäste, die von einem Busbahnhof \
  abfahren, so rasch wie möglich, jedoch spätestens 30 Minuten nach der fahrplanmäßigen \
  Abfahrtszeit, über die Lage und, sobald diese Informationen vorliegen, über die voraussichtliche \
  Abfahrtszeit."

def art20_4 : Zitat := zitat "32011R0181" "Art. 20 Abs. 4"
  "Sofern machbar, werden die in den Absätzen 1 und 2 geforderten Informationen allen Fahrgästen, \
  auch denen, die von einer Bushaltestelle abreisen, innerhalb der in Absatz 1 genannten Frist \
  auf elektronischem Wege bereitgestellt, falls der Fahrgast dies verlangt und dem Beförderer die \
  erforderlichen Kontaktangaben zur Verfügung gestellt hat."

def art21_kopf : Zitat := zitat "32011R0181" "Art. 21"
  "Bei Annullierung einer Fahrt sowie bei einer Verzögerung der Abfahrt von einem Busbahnhof von \
  mehr als 90 Minuten bei Fahrten mit einer planmäßigen Dauer von über drei Stunden bietet der \
  Beförderer den Fahrgästen kostenlos Folgendes an:"

def art21_a : Zitat := zitat "32011R0181" "Art. 21"
  "Imbisse, Mahlzeiten oder Erfrischungen in angemessenem Verhältnis zur Wartezeit oder \
  Verspätung, sofern sie im Bus oder im Busbahnhof verfügbar oder in zumutbarer Weise zu \
  beschaffen sind;"

def art21_b : Zitat := zitat "32011R0181" "Art. 21"
  "ein Hotelzimmer oder eine andere Unterbringungsmöglichkeit sowie Beistand bei der Organisation \
  der Beförderung zwischen dem Busbahnhof und dem Ort der Unterbringung, sofern ein Aufenthalt \
  von einer Nacht oder mehr erforderlich ist. Der Beförderer kann die Gesamtkosten der \
  Unterbringung — ohne die Kosten der Beförderung zwischen dem Busbahnhof und der Unterkunft — je \
  Fahrgast auf 80 EUR pro Nacht und auf höchstens zwei Nächte beschränken."

def art23_1 : Zitat := zitat "32011R0181" "Art. 23 Abs. 1"
  "Die Artikel 19 und 21 gelten nicht für Fahrgäste mit Fahrscheinen mit offenen Reisedaten, \
  solange keine Abfahrtszeit festgelegt ist, mit Ausnahme von Fahrgästen, die eine Zeitfahrkarte \
  besitzen."

def art23_2 : Zitat := zitat "32011R0181" "Art. 23 Abs. 2"
  "Artikel 21 Buchstabe b kommt nicht zur Anwendung, wenn der Beförderer nachweist, dass die \
  Annullierung oder Verspätung durch widrige Wetterbedingungen oder schwere Naturkatastrophen, \
  die den sicheren Betrieb des Busverkehrsdienstes beeinträchtigen, verursacht wurde."

def art27 : Zitat := zitat "32011R0181" "Art. 27"
  "Unbeschadet von Schadenersatzforderungen gemäß Artikel 7 muss ein Fahrgast, wenn er im Rahmen \
  dieser Verordnung eine Beschwerde an den Beförderer richten will, diese innerhalb von drei \
  Monaten nach der tatsächlichen oder geplanten Durchführung des Linienverkehrsdienstes \
  einreichen. Der Beförderer muss dem Fahrgast innerhalb eines Monats nach Eingang der Beschwerde \
  mitteilen, ob seiner Beschwerde stattgegeben wurde, ob sie abgelehnt wurde oder ob sie noch \
  bearbeitet wird. Die Frist für die endgültige Beantwortung darf drei Monate ab Eingang der \
  Beschwerde nicht überschreiten."

def art34 : Zitat := zitat "32011R0181" "Art. 34"
  "Sie gilt ab dem 1. März 2013. Diese Verordnung ist in allen ihren Teilen verbindlich und gilt \
  unmittelbar in jedem Mitgliedstaat."

-- Konstanten und Typen --

/-- Anwendungsbeginn der VO (EU) Nr. 181/2011 nach Art. 34 (1. März 2013). -/
def anwendungsbeginn : DatumZahl := 20130301

/-- Wegstreckenschwelle nach Art. 2 Abs. 1–2 (250 km). -/
def schwelleWegstreckeKm : Nat := 250

/-- Art des Kraftomnibusverkehrsdienstes (Art. 2 Abs. 1–3, Art. 3 Buchst. a–b). -/
inductive DienstArt where
  /-- Linienverkehrsdienst mit planmäßiger Wegstrecke in Kilometern. -/
  | linienverkehr (wegstreckeKm : Nat)
  /-- Gelegenheitsverkehrsdienst (Art. 2 Abs. 3, Art. 3 Buchst. b). -/
  | gelegenheitsverkehr
deriving DecidableEq, Repr

/-- Schutzumfang der VO (EU) Nr. 181/2011 nach Art. 2 Abs. 1–3, 8 und Art. 34. -/
inductive Schutzumfang where
  /-- Verordnung gilt nicht (vor 1. März 2013, kein Mitgliedstaatsbezug oder Art. 2 Abs. 8). -/
  | nichtAnwendbar
  /-- Linienverkehr ab 250 km: voller Schutz einschließlich Kapitel III und IV (Art. 2 Abs. 1). -/
  | vollstaendig
  /-- Linienverkehr unter 250 km: nur Kernrechte (Art. 4 Abs. 2, 9, 10 Abs. 1, 16 Abs. 1 b/2,
      17 Abs. 1–2, 24–28; kein Kapitel IV, kein Art. 14). -/
  | kernrechteUnter250km
  /-- Gelegenheitsverkehr: ohne Art. 9–16, Art. 17 Abs. 3 und Kapitel IV–VI (Art. 2 Abs. 3). -/
  | gelegenheitsverkehr
deriving DecidableEq, Repr

/-- Art. 2 Abs. 1–3, 8 und Art. 34: Bestimmt den Schutzumfang der VO (EU) Nr. 181/2011.
    * `pauschalreiseAndererAnnullierungsgrund = true`: Art. 2 Abs. 8 schließt die Verordnung aus,
      wenn eine Pauschalreise aus anderen Gründen als der Annullierung eines Linienverkehrsdienstes
      annulliert wird.
    * Befristete nationale Ausnahmen nach Art. 2 Abs. 4–5 sind nicht modelliert. -/
def schutzumfang (stichtag : DatumZahl) (inMitgliedstaat : Bool)
    (pauschalreiseAndererAnnullierungsgrund : Bool) (dienst : DienstArt) : Schutzumfang :=
  if stichtag < anwendungsbeginn || !inMitgliedstaat || pauschalreiseAndererAnnullierungsgrund then
    .nichtAnwendbar
  else match dienst with
    | .linienverkehr km =>
      if km ≥ schwelleWegstreckeKm then .vollstaendig else .kernrechteUnter250km
    | .gelegenheitsverkehr => .gelegenheitsverkehr

/-- Gilt Kapitel IV (Art. 19–23: Wahlrecht, 50-%-Entschädigung, 30-Min.-Info, Hilfeleistung)
    für den gegebenen Schutzumfang? Nach Art. 2 Abs. 1–3 nur im Linienverkehr ab 250 km. -/
def kapitelIVAnwendbar : Schutzumfang → Bool
  | .vollstaendig => true
  | _ => false

/-- Gilt Art. 27 (Beschwerdefristen) für den gegebenen Schutzumfang?
    Nach Art. 2 Abs. 1 und 2 gilt Art. 27 für Linienverkehr sowohl ab 250 km als auch unter 250 km,
    nicht aber für den Gelegenheitsverkehr (Art. 2 Abs. 3 schließt Kapitel V aus). -/
def art27Anwendbar : Schutzumfang → Bool
  | .vollstaendig | .kernrechteUnter250km => true
  | _ => false

/-- Art. 6 Abs. 1–2: Ist eine vertragliche Abweichung von Verpflichtungen nach der Verordnung
    zulässig?
    * Einschränkung oder Aufhebung zum Nachteil des Fahrgasts: unzulässig (`nein`, Abs. 1).
    * Für den Fahrgast günstigere Bedingungen: zulässig (`ja`, Abs. 2; Wirksamkeit nach nationalem
      Vertragsrecht nicht modelliert). -/
def abweichendeVertragsklauselZulaessig (einschraenkendOderAufhebend guenstigerFuerFahrgast : Bool) :
    Ergebnis :=
  if einschraenkendOderAufhebend then .nein
  else if guenstigerFuerFahrgast then .ja
  else .offen

/-- Art. 4 Abs. 2: Ist eine unmittelbare oder mittelbare Diskriminierung bei Tarifen oder
    Vertragsbedingungen aufgrund der Staatsangehörigkeit des Endkunden oder des Ortes der
    Niederlassung des Beförderers/Fahrscheinverkäufers in der Union zulässig?
    * `sozialtarif = true`: Vorbehalt „Unbeschadet der Sozialtarife“ → Beurteilung richtet sich
      nach sonstigem Unions- und nationalem Recht (`offen`). -/
def tarifDiskriminierungZulaessig (sozialtarif diskriminierungNachHerkunftOderSitz : Bool) :
    Ergebnis :=
  if !diskriminierungNachHerkunftOderSitz then .ja
  else if sozialtarif then .offen
  else .nein

/-- Art. 7 Abs. 2: Genügen nationale Haftungshöchstgrenzen (in EUR) den unionsrechtlichen
    Untergrenzen von mindestens 220 000 EUR je Fahrgast und mindestens 1 200 EUR je Gepäckstück? -/
def nationaleUnfallGrenzenZulaessig (hoechstgrenzeFahrgastEur hoechstgrenzeGepaeckEur : Nat) :
    Bool :=
  hoechstgrenzeFahrgastEur ≥ 220000 && hoechstgrenzeGepaeckEur ≥ 1200

/-- Art. 9 Abs. 1 und Art. 10 Abs. 1: Darf ein Beförderer, Reisevermittler oder Reiseveranstalter
    eine Buchung, Fahrscheinausstellung oder Beförderung aufgrund einer Behinderung oder
    eingeschränkten Mobilität verweigern?
    * Nur zulässig, wenn geltende Sicherheits- oder Gesundheitsanforderungen (Abs. 1 Buchst. a) oder
      physische Unmöglichkeit wegen Fahrzeugbauart/Infrastruktur (Abs. 1 Buchst. b) nachgewiesen
      vorliegen (`some true` → `ja`, `some false` → `nein`, `none` → `offen`). -/
def prmBefoerderungsverweigerungZulaessig
    (sicherheitsOderInfrastrukturAusnahme : Option Bool) : Ergebnis :=
  match sicherheitsOderInfrastrukturAusnahme with
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Art. 10 Abs. 5: Ist die schriftliche Begründung einer Ablehnung nach Art. 10 Abs. 1
    fristgerecht innerhalb von 5 Arbeitstagen nach dem Antrag erfolgt? -/
def art10BegruendungFristgerecht (arbeitstageNachAntrag : Nat) : Bool :=
  arbeitstageNachAntrag ≤ 5

/-- Art. 14 Abs. 1 Buchst. a–b und Abs. 4: Besteht im Linienverkehr ab 250 km der volle Anspruch
    auf Hilfeleistung für behinderte Menschen und Personen mit eingeschränkter Mobilität (PRM)?
    * `voranmeldungStunden`: Stunden zwischen Meldung des Hilfsbedarfs und Bedarfszeitpunkt
      (Art. 14 Abs. 1 Buchst. a verlangt `≥ 36` Stunden).
    * `vorgegebeneEinfindezeitMin`: `some m`, falls der Beförderer im Voraus eine Einfindezeit
      vorgegeben hat (Art. 14 Abs. 1 Buchst. b Ziff. i: höchstens 60 Minuten vor veröffentlichter
      Abfahrt, sofern keine kürzere Frist vereinbart); `none`, falls keine Zeit angegeben wurde
      (Ziff. ii: spätestens 30 Minuten vor veröffentlichter Abfahrt).
    * `einfindenMinutenVorAbfahrt`: Tatsächliches Eintreffen an der benannten Stelle in Minuten vor
      der veröffentlichten Abfahrtszeit.
    * Ohne rechtzeitige Voranmeldung entsteht kein unbedingter Anspruch nach Abs. 1 (`nein`), doch
      greift nach Art. 14 Abs. 4 die Bemühenspflicht („alle zumutbaren Anstrengungen“). -/
def prmHilfeleistungAnspruchArt14 (umfang : Schutzumfang) (voranmeldungStunden : Nat)
    (vorgegebeneEinfindezeitMin : Option Nat) (einfindenMinutenVorAbfahrt : Nat) : Ergebnis :=
  if !kapitelIVAnwendbar umfang then .nein
  else if voranmeldungStunden < 36 then .nein
  else match vorgegebeneEinfindezeitMin with
    | some vorgabe =>
      -- Beförderer darf höchstens 60 Minuten vor Abfahrt verlangen; wirksam gefordert wird
      -- höchstens `min vorgabe 60`.
      let massgeblicheFrist := Nat.min vorgabe 60
      if einfindenMinutenVorAbfahrt ≥ massgeblicheFrist then .ja else .nein
    | none =>
      if einfindenMinutenVorAbfahrt ≥ 30 then .ja else .nein

/-- Art. 14 Abs. 1 Buchst. b Ziff. i: Ist eine vom Beförderer vorgegebene Einfindezeit (in
    Minuten vor veröffentlichter Abfahrt) nach dem gesetzlichen Höchstmaß von 60 Minuten zulässig? -/
def prmVorgegebeneEinfindezeitZulaessig (vorgabeMinuten : Nat) : Bool :=
  vorgabeMinuten ≤ 60

-- Kapitel IV: Annullierung, Verspätung, Überbuchung (Art. 19–23) --

/-- Abfahrtsort nach Art. 3 Buchst. m–n und Art. 19–21. -/
inductive AbfahrtsortArt where
  /-- Mit Personal besetzter Busbahnhof (Art. 3 Buchst. m). -/
  | busbahnhof
  /-- Bushaltestelle, die kein Busbahnhof ist (Art. 3 Buchst. n). -/
  | bushaltestelle
deriving DecidableEq, Repr

/-- Störungsereignis bei Abfahrt (Art. 19 Abs. 1, 4 und Art. 21). -/
inductive Stoerungsart where
  | annullierung
  | verspaetung (minuten : Nat)
  | ueberbuchung
deriving DecidableEq, Repr

/-- Fahrscheinart im Hinblick auf die Ausnahme nach Art. 23 Abs. 1. -/
inductive FahrscheinArt where
  /-- Fahrschein mit festgelegter Abfahrtszeit. -/
  | festeAbfahrtszeit
  /-- Fahrschein mit offenen Reisedaten ohne festgelegte Abfahrtszeit (Art. 23 Abs. 1). -/
  | offeneReisedatenOhneAbfahrtszeit
  /-- Zeitfahrkarte (ausdrücklich von der Ausnahme des Art. 23 Abs. 1 ausgenommen). -/
  | zeitfahrkarte
deriving DecidableEq, Repr

/-- Prüft, ob die Ausnahme nach Art. 23 Abs. 1 (Fahrschein mit offenen Reisedaten ohne festgelegte
    Abfahrtszeit, ausgenommen Zeitfahrkarten) eingreift. -/
def ausnahmeOffeneReisedaten : FahrscheinArt → Bool
  | .offeneReisedatenOhneAbfahrtszeit => true
  | .festeAbfahrtszeit | .zeitfahrkarte => false

/-- Auslegungslesarten zu Art. 19 Abs. 2 bei Abfahrt von einer Bushaltestelle (Art. 19 Abs. 4):
    Art. 19 Abs. 2 knüpft die 50-%-Entschädigung an das Nichtanbieten „der in Absatz 1 genannten
    Auswahl“ (der sich auf Abfahrten von einem Busbahnhof bezieht), während Abs. 4 für
    Bushaltestellen pauschal auf „nach Absatz 1“ verweist. -/
inductive LesartArt19Abs2 where
  /-- Enge Wortlautlesart: Die 50-%-Entschädigung nach Abs. 2 greift nur bei Abfahrt von einem
      Busbahnhof (Abs. 1), nicht bei einer bloßen Bushaltestelle (Abs. 4). -/
  | wortlautNurBusbahnhof
  /-- Erweiternde Verweisungslesart: Durch die Verweisung „nach Absatz 1“ in Abs. 4 löst ein
      unterlassenes Wahlrechtsangebot auch bei Abfahrt von einer Bushaltestelle die
      50-%-Entschädigung aus. -/
  | verweisungAuchBushaltestelle
deriving DecidableEq, Repr

/-- Art. 19 Abs. 1 und 4 i. V. m. Art. 23 Abs. 1: Besteht ein Wahlrecht zwischen
    Fortsetzung/Weiterreise mit geänderter Streckenführung und Fahrpreiserstattung?
    * Voraussetzung: Linienverkehr ≥ 250 km (`kapitelIVAnwendbar`) und kein offener Fahrschein ohne
      festgelegte Abfahrtszeit (Art. 23 Abs. 1).
    * Schwelle: Annullierung oder Abfahrtsverspätung von **mehr als 120 Minuten** (`> 120`).
    * Bei `.ueberbuchung` ab `.bushaltestelle` nennt Art. 19 Abs. 4 die Überbuchung nicht
      ausdrücklich (anders als Abs. 1 für Busbahnhöfe) → `offen`. -/
def wahlrechtArt19 (umfang : Schutzumfang) (fahrschein : FahrscheinArt)
    (ort : AbfahrtsortArt) (stoerung : Stoerungsart) : Ergebnis :=
  if !kapitelIVAnwendbar umfang || ausnahmeOffeneReisedaten fahrschein then .nein
  else match stoerung with
    | .annullierung => .ja
    | .verspaetung m => if m > 120 then .ja else .nein
    | .ueberbuchung =>
      match ort with
      | .busbahnhof => .ja
      | .bushaltestelle => .offen

/-- Art. 19 Abs. 2 i. V. m. Abs. 1, 4 und Art. 23 Abs. 1: Besteht (zusätzlich zur Erstattung
    nach Abs. 1 Buchst. b) ein Anspruch auf Entschädigung in Höhe von 50 % des Fahrpreises?
    * Besonderheit gegenüber Flug- und Bahnrecht: Die 50-%-Entschädigung entsteht **nicht** schon
      durch die bloße Verspätung oder Annullierung, sondern nur dann, wenn der Beförderer dem
      Fahrgast die Wahlmöglichkeit nach Art. 19 Abs. 1 **nicht anbietet** (`auswahlAngeboten = false`).
    * Für Abfahrten von einer Bushaltestelle hängen das Ergebnis bei unterlassenem Angebot von der
      gewählten `LesartArt19Abs2` ab. -/
def entschaedigung50ProzentArt19Abs2 (lesart : LesartArt19Abs2) (umfang : Schutzumfang)
    (fahrschein : FahrscheinArt) (ort : AbfahrtsortArt) (stoerung : Stoerungsart)
    (auswahlAngeboten : Bool) : Ergebnis :=
  if auswahlAngeboten then .nein
  else match wahlrechtArt19 umfang fahrschein ort stoerung with
    | .nein => .nein
    | .offen => .offen
    | .ja =>
      match ort with
      | .busbahnhof => .ja
      | .bushaltestelle =>
        match lesart with
        | .wortlautNurBusbahnhof => .nein
        | .verweisungAuchBushaltestelle => .ja

/-- Art. 19 Abs. 2: Höhe der 50-%-Entschädigung in Cent (ganzzahlige Hälfte des Fahrpreises). -/
def entschaedigung50ProzentCent (fahrpreisCent : Nat) : Nat :=
  fahrpreisCent / 2

/-- Art. 19 Abs. 2 Satz 2: Wurde die 50-%-Entschädigung fristgerecht innerhalb eines Monats nach
    Einreichung des Antrags gezahlt? -/
def entschaedigungZahlungFristgerecht (monateNachAntrag : Nat) : Bool :=
  monateNachAntrag ≤ 1

/-- Art. 19 Abs. 5: Wurde die Fahrpreiserstattung fristgerecht binnen 14 Tagen nach Angebot oder
    Eingang des Erstattungsantrags geleistet (und in Geld oder mit Einverständnis des Fahrgasts
    in anderer Form)? -/
def erstattungFristUndFormErfuellt (tageNachAngebotOderAntrag : Nat)
    (inGeld einverstaendnisAndereForm : Bool) : Bool :=
  tageNachAngebotOderAntrag ≤ 14 && (inGeld || einverstaendnisAndereForm)

/-- Art. 20 Abs. 1 und 4: Ist die Informationspflicht bei Annullierung oder Abfahrtsverspätung
    eines Linienverkehrsdienstes (≥ 250 km) spätestens 30 Minuten nach der fahrplanmäßigen
    Abfahrtszeit eingehalten?
    * Bei `.busbahnhof`: Pflicht besteht unbedingt (`minutenNachPlan ≤ 30`).
    * Bei `.bushaltestelle` (Abs. 4): elektronische Information innerhalb derselben 30-Minuten-Frist
      nur auf Verlangen mit Kontaktangaben und „sofern machbar“ (`machbar = none` → `offen`). -/
def informationspflichtArt20 (umfang : Schutzumfang) (ort : AbfahrtsortArt)
    (verlangenMitKontakt : Bool) (machbar : Option Bool) : Ergebnis :=
  if !kapitelIVAnwendbar umfang then .nein
  else match ort with
    | .busbahnhof => .ja
    | .bushaltestelle =>
      if !verlangenMitKontakt then .nein
      else match machbar with
        | some true => .ja
        | some false => .nein
        | none => .offen

/-- Art. 20 Abs. 1: Wahrung der 30-Minuten-Informationsfrist nach fahrplanmäßiger Abfahrtszeit. -/
def infoFrist30MinEingehalten (minutenNachPlanmaessigerAbfahrt : Nat) : Bool :=
  minutenNachPlanmaessigerAbfahrt ≤ 30

/-- Prüft die gemeinsamen Grundvoraussetzungen der Hilfeleistung nach Art. 21 i. V. m. Art. 23 Abs. 1:
    * Linienverkehr ≥ 250 km (`kapitelIVAnwendbar`),
    * kein offenes Ticket ohne festgelegte Abfahrtszeit (Art. 23 Abs. 1),
    * Abfahrt von einem Busbahnhof,
    * planmäßige Fahrtdauer **über drei Stunden** (`planDauerMin > 180`),
    * Annullierung oder Abfahrtsverzögerung von **mehr als 90 Minuten** (`verspaetungMin > 90`).
    (Lesart: Die Voraussetzung „bei Fahrten mit einer planmäßigen Dauer von über drei Stunden“
    und der Busbahnhof-Bezug gelten nach Wortlaut und englischer Fassung für beide Varianten,
    Annullierung und Verzögerung > 90 Minuten.) -/
def hilfeleistungGrundvoraussetzungArt21 (umfang : Schutzumfang) (fahrschein : FahrscheinArt)
    (ort : AbfahrtsortArt) (planDauerMin : Nat) (stoerung : Stoerungsart) : Bool :=
  kapitelIVAnwendbar umfang && !ausnahmeOffeneReisedaten fahrschein &&
    ort == .busbahnhof && planDauerMin > 180 &&
    match stoerung with
    | .annullierung => true
    | .verspaetung m => m > 90
    | .ueberbuchung => false

/-- Art. 21 Buchst. a: Anspruch auf kostenlose Imbisse, Mahlzeiten oder Erfrischungen.
    * Hängt von der Verfügbarkeit im Bus/Busbahnhof bzw. zumutbaren Beschaffbarkeit ab (`Option Bool`
      → `offen`, wenn ungeklärt).
    * Wichtig: Die Wetter- und Naturkatastrophen-Ausnahme nach Art. 23 Abs. 2 gilt **nicht** für
      Art. 21 Buchst. a! -/
def verpflegungsAnspruchArt21a (umfang : Schutzumfang) (fahrschein : FahrscheinArt)
    (ort : AbfahrtsortArt) (planDauerMin : Nat) (stoerung : Stoerungsart)
    (verfuegbarOderZumutbarBeschaffbar : Option Bool) : Ergebnis :=
  if !hilfeleistungGrundvoraussetzungArt21 umfang fahrschein ort planDauerMin stoerung then .nein
  else match verfuegbarOderZumutbarBeschaffbar with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Art. 21 Buchst. b i. V. m. Art. 23 Abs. 2: Anspruch auf kostenlose Hotelunterbringung (samt
    Beistand bei Organisation der Beförderung zwischen Busbahnhof und Unterkunft).
    * Voraussetzung: Grundvoraussetzungen des Art. 21 und Erforderlichkeit eines Aufenthalts von
      einer Nacht oder mehr (`uebernachtungErforderlich = true`).
    * Ausnahme (Art. 23 Abs. 2): Beförderer weist nach, dass die Annullierung oder Verspätung durch
      widrige Wetterbedingungen oder schwere Naturkatastrophen, die den sicheren Betrieb des
      Busverkehrsdienstes beeinträchtigen, verursacht wurde (`some true` → `nein`, `none` → `offen`,
      `some false` → `ja`). -/
def hotelAnspruchArt21b (umfang : Schutzumfang) (fahrschein : FahrscheinArt)
    (ort : AbfahrtsortArt) (planDauerMin : Nat) (stoerung : Stoerungsart)
    (uebernachtungErforderlich : Bool)
    (wetterOderNaturkatastropheNachgewiesen : Option Bool) : Ergebnis :=
  if !hilfeleistungGrundvoraussetzungArt21 umfang fahrschein ort planDauerMin stoerung then .nein
  else if !uebernachtungErforderlich then .nein
  else match wetterOderNaturkatastropheNachgewiesen with
    | some true => .nein
    | some false => .ja
    | none => .offen

/-- Höchstbetrag der Unterbringungskosten je Fahrgast und Nacht nach Art. 21 Buchst. b (und Art. 8)
    in Cent: 80 EUR = 8000 Cent. -/
def hotelDeckelProNachtCent : Nat := 8000

/-- Höchstzahl erstattungsfähiger Nächte nach Art. 21 Buchst. b (und Art. 8): 2 Nächte. -/
def hotelMaxNaechte : Nat := 2

/-- Art. 21 Buchst. b (und Art. 8): Maximal gedeckelte Gesamtkosten der Unterbringung je Fahrgast
    in Cent (ohne Beförderungskosten zwischen Busbahnhof und Unterkunft), wenn der Beförderer von
    der Beschränkungsmöglichkeit Gebrauch macht. -/
def gedeckelteHotelKostenBusCent (kostenProNachtCent benoetigteNaechte : Nat) : Nat :=
  Nat.min kostenProNachtCent hotelDeckelProNachtCent * Nat.min benoetigteNaechte hotelMaxNaechte

/-- Art. 21 Buchst. b: Ist eine vom Beförderer gesetzte Unterbringungsobergrenze (Cent pro Nacht
    und maximale Nächtezahl) mit den unionsrechtlichen Mindestvorgaben (mindestens 80 EUR/Nacht und
    mindestens 2 Nächte) vereinbar? -/
def hotelObergrenzeBefoerdererZulaessig (grenzeProNachtCent grenzeNaechte : Nat) : Bool :=
  grenzeProNachtCent ≥ hotelDeckelProNachtCent && grenzeNaechte ≥ hotelMaxNaechte

-- Beschwerdefristen (Art. 27) --

/-- Art. 27 Satz 1: Fristgerechte Einreichung der Beschwerde durch den Fahrgast innerhalb von
    3 Monaten nach tatsächlicher oder geplanter Durchführung des Linienverkehrsdienstes. -/
def beschwerdeEinreichungFristgerecht (umfang : Schutzumfang) (monateNachDurchfuehrung : Nat) :
    Ergebnis :=
  if !art27Anwendbar umfang then .nein
  else if monateNachDurchfuehrung ≤ 3 then .ja else .nein

/-- Art. 27 Sätze 2–3: Fristgerechte Bearbeitung durch den Beförderer:
    * Zwischenbescheid (stattgegeben / abgelehnt / noch in Bearbeitung) innerhalb 1 Monats,
    * endgültige Beantwortung innerhalb 3 Monaten ab Eingang. -/
def beschwerdeAntwortFristgerecht (monateBisZwischenbescheid monateBisEndantwort : Nat) : Bool :=
  monateBisZwischenbescheid ≤ 1 && monateBisEndantwort ≤ 3

-- Schwellen-, Grenz- und Struktursätze --

/-- Zweiseitige Grenzen für Anwendungsbeginn (1. März 2013), 250-km-Wegstreckenschwelle,
    Gelegenheitsverkehr und Pauschalreise-Ausschluss (Art. 2 Abs. 1–3, 8, Art. 34). -/
theorem schutzumfang_grenzen :
    schutzumfang 20130228 true false (.linienverkehr 250) = .nichtAnwendbar ∧
    schutzumfang 20130301 true false (.linienverkehr 250) = .vollstaendig ∧
    schutzumfang 20130301 true false (.linienverkehr 249) = .kernrechteUnter250km ∧
    schutzumfang 20130301 false false (.linienverkehr 300) = .nichtAnwendbar ∧
    schutzumfang 20130301 true true (.linienverkehr 300) = .nichtAnwendbar ∧
    schutzumfang 20130301 true false .gelegenheitsverkehr = .gelegenheitsverkehr ∧
    kapitelIVAnwendbar .vollstaendig = true ∧
    kapitelIVAnwendbar .kernrechteUnter250km = false ∧
    kapitelIVAnwendbar .gelegenheitsverkehr = false ∧
    art27Anwendbar .vollstaendig = true ∧
    art27Anwendbar .kernrechteUnter250km = true ∧
    art27Anwendbar .gelegenheitsverkehr = false := by
  decide

/-- Art. 4 Abs. 2, Art. 6, Art. 7 Abs. 2, Art. 10 Abs. 5: Unabdingbarkeit, Diskriminierungsverbot,
    nationale Unfall-Mindestgrenzen und 5-Arbeitstage-Frist. -/
theorem grundregeln_und_unfallgrenzen :
    abweichendeVertragsklauselZulaessig true false = .nein ∧
    abweichendeVertragsklauselZulaessig false true = .ja ∧
    abweichendeVertragsklauselZulaessig false false = .offen ∧
    tarifDiskriminierungZulaessig false true = .nein ∧
    tarifDiskriminierungZulaessig true true = .offen ∧
    tarifDiskriminierungZulaessig false false = .ja ∧
    nationaleUnfallGrenzenZulaessig 219999 1200 = false ∧
    nationaleUnfallGrenzenZulaessig 220000 1199 = false ∧
    nationaleUnfallGrenzenZulaessig 220000 1200 = true ∧
    art10BegruendungFristgerecht 5 = true ∧
    art10BegruendungFristgerecht 6 = false := by
  decide

/-- Art. 14 Abs. 1: Zweiseitige Grenzen für 36-Stunden-Voranmeldung sowie 60-Minuten- und
    30-Minuten-Einfindefrist (nur im Linienverkehr ab 250 km). -/
theorem prm_voranmeldung_grenzen :
    prmHilfeleistungAnspruchArt14 .vollstaendig 35 none 30 = .nein ∧
    prmHilfeleistungAnspruchArt14 .vollstaendig 36 none 30 = .ja ∧
    prmHilfeleistungAnspruchArt14 .vollstaendig 36 none 29 = .nein ∧
    prmHilfeleistungAnspruchArt14 .vollstaendig 36 (some 60) 60 = .ja ∧
    prmHilfeleistungAnspruchArt14 .vollstaendig 36 (some 60) 59 = .nein ∧
    prmHilfeleistungAnspruchArt14 .vollstaendig 36 (some 45) 45 = .ja ∧
    prmHilfeleistungAnspruchArt14 .vollstaendig 36 (some 45) 44 = .nein ∧
    prmHilfeleistungAnspruchArt14 .kernrechteUnter250km 48 none 30 = .nein ∧
    prmVorgegebeneEinfindezeitZulaessig 60 = true ∧
    prmVorgegebeneEinfindezeitZulaessig 61 = false := by
  decide

/-- Art. 19 Abs. 1–2, 4–5 und Art. 23 Abs. 1: Zweiseitige 120/121-Minuten-Schwelle, 50-%-Auslöser
    nur bei unterlassenem Wahlrechtsangebot, beide Lesarten für Bushaltestellen, 14-Tage-Frist
    und 1-Monats-Zahlungsfrist. -/
theorem art19_wahlrecht_und_50prozent_grenzen :
    wahlrechtArt19 .vollstaendig .festeAbfahrtszeit .busbahnhof (.verspaetung 120) = .nein ∧
    wahlrechtArt19 .vollstaendig .festeAbfahrtszeit .busbahnhof (.verspaetung 121) = .ja ∧
    wahlrechtArt19 .vollstaendig .festeAbfahrtszeit .busbahnhof .annullierung = .ja ∧
    wahlrechtArt19 .vollstaendig .festeAbfahrtszeit .busbahnhof .ueberbuchung = .ja ∧
    wahlrechtArt19 .vollstaendig .festeAbfahrtszeit .bushaltestelle (.verspaetung 121) = .ja ∧
    wahlrechtArt19 .vollstaendig .festeAbfahrtszeit .bushaltestelle .ueberbuchung = .offen ∧
    wahlrechtArt19 .vollstaendig .offeneReisedatenOhneAbfahrtszeit .busbahnhof .annullierung = .nein ∧
    wahlrechtArt19 .vollstaendig .zeitfahrkarte .busbahnhof .annullierung = .ja ∧
    wahlrechtArt19 .kernrechteUnter250km .festeAbfahrtszeit .busbahnhof .annullierung = .nein ∧
    -- 50-%-Entschädigung: Angeboten → nein; nicht angeboten → ja (Busbahnhof)
    entschaedigung50ProzentArt19Abs2 .wortlautNurBusbahnhof .vollstaendig .festeAbfahrtszeit
      .busbahnhof (.verspaetung 121) true = .nein ∧
    entschaedigung50ProzentArt19Abs2 .wortlautNurBusbahnhof .vollstaendig .festeAbfahrtszeit
      .busbahnhof (.verspaetung 121) false = .ja ∧
    entschaedigung50ProzentArt19Abs2 .wortlautNurBusbahnhof .vollstaendig .festeAbfahrtszeit
      .busbahnhof (.verspaetung 120) false = .nein ∧
    -- Lesarten-Unterschied an der Bushaltestelle
    entschaedigung50ProzentArt19Abs2 .wortlautNurBusbahnhof .vollstaendig .festeAbfahrtszeit
      .bushaltestelle .annullierung false = .nein ∧
    entschaedigung50ProzentArt19Abs2 .verweisungAuchBushaltestelle .vollstaendig .festeAbfahrtszeit
      .bushaltestelle .annullierung false = .ja ∧
    -- Betrag und Fristen
    entschaedigung50ProzentCent 4000 = 2000 ∧
    entschaedigungZahlungFristgerecht 1 = true ∧
    entschaedigungZahlungFristgerecht 2 = false ∧
    erstattungFristUndFormErfuellt 14 true false = true ∧
    erstattungFristUndFormErfuellt 15 true false = false ∧
    erstattungFristUndFormErfuellt 14 false false = false ∧
    erstattungFristUndFormErfuellt 14 false true = true := by
  decide

/-- Strukturelle Eigenschaft von Art. 19 Abs. 2: Bietet der Beförderer das Wahlrecht nach Abs. 1
    an, entsteht niemals ein Anspruch auf die 50-%-Entschädigung. -/
theorem kein_50prozent_anspruch_bei_angebot (l : LesartArt19Abs2) (u : Schutzumfang)
    (f : FahrscheinArt) (o : AbfahrtsortArt) (s : Stoerungsart) :
    entschaedigung50ProzentArt19Abs2 l u f o s true = .nein := by
  rfl

/-- Art. 20 Abs. 1, 4 und Art. 21, 23 Abs. 2: Zweiseitige Grenzen für 30-Min.-Info, > 3 Stunden
    (180/181 Min.), > 90 Minuten (90/91 Min.), 80 EUR / 2 Nächte und Wetter- bzw. Katastrophenausnahme
    (nur für Hotel, nicht für Verpflegung!). -/
theorem art20_21_23_hilfeleistung_grenzen :
    infoFrist30MinEingehalten 30 = true ∧
    infoFrist30MinEingehalten 31 = false ∧
    informationspflichtArt20 .vollstaendig .busbahnhof false none = .ja ∧
    informationspflichtArt20 .vollstaendig .bushaltestelle true none = .offen ∧
    informationspflichtArt20 .vollstaendig .bushaltestelle true (some true) = .ja ∧
    informationspflichtArt20 .vollstaendig .bushaltestelle false (some true) = .nein ∧
    -- Fahrtdauer 180 vs 181 Min. und Verspätung 90 vs 91 Min.
    verpflegungsAnspruchArt21a .vollstaendig .festeAbfahrtszeit .busbahnhof 180
      (.verspaetung 91) (some true) = .nein ∧
    verpflegungsAnspruchArt21a .vollstaendig .festeAbfahrtszeit .busbahnhof 181
      (.verspaetung 90) (some true) = .nein ∧
    verpflegungsAnspruchArt21a .vollstaendig .festeAbfahrtszeit .busbahnhof 181
      (.verspaetung 91) (some true) = .ja ∧
    verpflegungsAnspruchArt21a .vollstaendig .festeAbfahrtszeit .busbahnhof 181
      (.verspaetung 91) none = .offen ∧
    verpflegungsAnspruchArt21a .vollstaendig .festeAbfahrtszeit .bushaltestelle 181
      .annullierung (some true) = .nein ∧
    -- Hotel: Wetter- und Naturkatastrophen-Ausnahme nach Art. 23 Abs. 2
    hotelAnspruchArt21b .vollstaendig .festeAbfahrtszeit .busbahnhof 181
      (.verspaetung 91) true (some false) = .ja ∧
    hotelAnspruchArt21b .vollstaendig .festeAbfahrtszeit .busbahnhof 181
      (.verspaetung 91) true (some true) = .nein ∧
    hotelAnspruchArt21b .vollstaendig .festeAbfahrtszeit .busbahnhof 181
      (.verspaetung 91) true none = .offen ∧
    hotelAnspruchArt21b .vollstaendig .festeAbfahrtszeit .busbahnhof 181
      (.verspaetung 91) false (some false) = .nein ∧
    -- Deckelung 80 EUR/Nacht und max. 2 Nächte
    gedeckelteHotelKostenBusCent 8000 2 = 16000 ∧
    gedeckelteHotelKostenBusCent 12000 3 = 16000 ∧
    gedeckelteHotelKostenBusCent 6500 1 = 6500 ∧
    hotelObergrenzeBefoerdererZulaessig 8000 2 = true ∧
    hotelObergrenzeBefoerdererZulaessig 7999 2 = false ∧
    hotelObergrenzeBefoerdererZulaessig 8000 1 = false := by
  decide

/-- Struktureller Satz zu Art. 21 Buchst. b: Die gedeckelten Unterbringungskosten im Busverkehr
    überschreiten niemals 160 EUR (16 000 Cent = 2 Nächte × 80 EUR). -/
theorem hotelkosten_bus_hoehe_beschraenkt (kostenProNacht benoetigteNaechte : Nat) :
    gedeckelteHotelKostenBusCent kostenProNacht benoetigteNaechte ≤ 16000 := by
  unfold gedeckelteHotelKostenBusCent hotelDeckelProNachtCent hotelMaxNaechte
  have h1 : Nat.min kostenProNacht 8000 ≤ 8000 := Nat.min_le_right _ _
  have h2 : Nat.min benoetigteNaechte 2 ≤ 2 := Nat.min_le_right _ _
  exact Nat.mul_le_mul h1 h2

/-- Art. 27: Zweiseitige Grenzen für Beschwerdefristen (3 Monate Einreichung, 1 Monat
    Zwischenbescheid, 3 Monate Endantwort — auch bei Linienverkehr unter 250 km). -/
theorem beschwerdefristen_bus_grenzen :
    beschwerdeEinreichungFristgerecht .vollstaendig 3 = .ja ∧
    beschwerdeEinreichungFristgerecht .vollstaendig 4 = .nein ∧
    beschwerdeEinreichungFristgerecht .kernrechteUnter250km 3 = .ja ∧
    beschwerdeEinreichungFristgerecht .gelegenheitsverkehr 1 = .nein ∧
    beschwerdeAntwortFristgerecht 1 3 = true ∧
    beschwerdeAntwortFristgerecht 2 3 = false ∧
    beschwerdeAntwortFristgerecht 1 4 = false := by
  decide

end EuLawLean.BusSchiff.Bus
