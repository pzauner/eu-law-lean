import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.RechtAufReparatur.Reparaturpflicht

/-!
# Recht auf Reparatur: Informationsformular, Art.-6-Information und Online-Plattform (Art. 4, 6, 7 RL (EU) 2024/1799)

Fassung: Amtsblatt der EU L, 2024/1799 vom 10. 7. 2024 (`32024L1799`).

Richtliniencharakter (Art. 22 und Art. 24):
Die RL (EU) 2024/1799 ist eine an die Mitgliedstaaten gerichtete Richtlinie (Art. 24), deren
nationale Umsetzungsvorschriften ab dem 31. Juli 2026 anzuwenden sind (Art. 22 Abs. 1); Art. 7
Abs. 2 verpflichtet zudem die Kommission zur Entwicklung der gemeinsamen Online-Schnittstelle. Die
Bestimmungen zu Art. 4, Art. 6 und Art. 7 Abs. 5 modellieren daher den Inhalt des umzusetzenden
nationalen Rechts (bei `informationspflichtArt6` zusätzlich mit Parameter `umgesetzt`).

Modelliert:
* Art. 4 Abs. 1 bis 3 und 5: Europäisches Formular für Reparaturinformationen — die Bereitstellung
  ist für Reparaturbetriebe freiwillig (Abs. 1); wird es bereitgestellt, dann kostenlos auf einem
  dauerhaften Datenträger (Abs. 1 und 2). Ausnahme nur für die erforderlichen Kosten einer
  erforderlichen Diagnosedienstleistung einschließlich Informationspflicht über diese Kosten
  (Abs. 3 UAbs. 1 und 2) sowie Bindungsfrist von mindestens 30 Kalendertagen ab Bereitstellung
  (längere Vereinbarung möglich) und Leistungspflicht nach rechtzeitiger Annahme (Abs. 5).
* Art. 6 i. V. m. Art. 1 Abs. 3: Kostenlose Information der Verbraucher über die
  Reparaturdienstleistungen durch Hersteller, Bevollmächtigte, Importeure oder Vertreiber für
  Anhang-II-Waren mindestens für die gesamte Dauer ihrer Reparaturverpflichtung nach Art. 5.
* Art. 7 Abs. 2, 3 und 5 sowie Art. 9 Abs. 3: Entwicklung der gemeinsamen Online-Schnittstelle
  durch die Kommission (Art. 7 Abs. 2) und Betriebsbereitschaft nationaler Online-Plattformen
  (Art. 7 Abs. 3) bis zum 31. Juli 2027 (für nationale Sektionen mit Zugangsbedingungen nach
  Art. 9 Abs. 2 binnen sechs Monaten ab Bereitstellung der Schnittstelle nach Art. 9 Abs. 3);
  kostenlose Nutzung für Verbraucher und freiwillige Registrierung für Reparaturbetriebe
  (Art. 7 Abs. 5).

Nicht modelliert:
* Einzelne Pflichtangaben nach Art. 4 Abs. 4 und Anhang I (Teil I und II) sowie ihre Anrechnung
  auf allgemeine vorvertragliche Informationspflichten (RL 2011/83/EU, RL 2006/123/EG,
  RL 2000/31/EG) nach Art. 4 Abs. 6.
* Angemessenheit der Bereitstellungsfrist (Art. 4 Abs. 1 Satz 2), konkrete Rechtsfolgen einer
  Verletzung der Kosteninformationspflicht nach Art. 4 Abs. 3 UAbs. 2 i. V. m. RL 2011/83/EU,
  nationale Fristberechnungsvorschriften und anderweitiger Vertragsschluss ohne Formular
  (ErwG 11).
* Konkrete Anforderungen an „leicht zugängliche, klare und verständliche“ Information sowie
  Barrierefreiheit nach RL (EU) 2019/882 (Art. 6, ErwG 25) und Anfangs- bzw. Endzeitpunkt der
  Informationsdauer außerhalb der Dauer der Reparaturverpflichtung nach Art. 5.
* Erweiterung des Plattformumfangs (Art. 7 Abs. 4), Funktions- und Barrierefreiheitsanforderungen
  (Art. 7 Abs. 6), Erhebung nicht personenbezogener Daten (Art. 7 Abs. 7), Informationsmaßnahmen
  (Art. 7 Abs. 8), Expertengruppe (Art. 8) sowie Mitteilungspflichten, nationale Zugangsbedingungen
  (z. B. vorherige Genehmigung oder Berufsqualifikation) und nationale Kontaktstellen nach Art. 9
  Abs. 1, 2 und 4.
* Nationale Umsetzungsdetails und unmittelbare horizontale Richtlinienwirkung ohne Umsetzung
  (Art. 22, Art. 24).
-/

namespace EuLawLean.RechtAufReparatur

open EuLawLean

def art4_1 : Zitat := zitat "32024L1799" "Art. 4 Abs. 1"
  "Reparaturbetriebe können dem Verbraucher das Europäische Formular für Reparaturinformationen \
  nach Anhang I zur Verfügung stellen. Das Europäische Formular für Reparaturinformationen ist auf \
  einem dauerhaften Datenträger und innerhalb einer angemessenen Frist nach der Anfrage und bevor \
  der Verbraucher durch einen Vertrag über die Erbringung von Reparaturdienstleistungen gebunden \
  ist zur Verfügung zu stellen."

def art4_2 : Zitat := zitat "32024L1799" "Art. 4 Abs. 2"
  "Das Europäische Formular für Reparaturinformationen ist kostenlos zur Verfügung zu stellen."

def art4_3 : Zitat := zitat "32024L1799" "Art. 4 Abs. 3"
  "Abweichend von Absatz 2 kann der Reparaturbetrieb, wenn eine Diagnosedienstleistung, \
  einschließlich einer Überprüfung vor Ort oder einer Fernüberprüfung, erforderlich ist, um die Art \
  des Mangels und die Art der Reparatur zu bestimmen und die Kosten für die Reparatur zu schätzen, \
  vom Verbraucher verlangen, dass dieser die erforderlichen Kosten für diese Dienstleistung trägt."

def art4_3_info : Zitat := zitat "32024L1799" "Art. 4 Abs. 3"
  "Unbeschadet der Richtlinie 2011/83/EU informiert der Reparaturbetrieb den Verbraucher über die \
  Kosten der Diagnosedienstleistung."

def art4_5 : Zitat := zitat "32024L1799" "Art. 4 Abs. 5"
  "Der Reparaturbetrieb darf die im Europäischen Formular für Reparaturinformationen angegebenen \
  Bedingungen für die Reparatur während eines Zeitraums von 30 Kalendertagen ab dem Tag, an dem \
  das Formular einem Verbraucher zur Verfügung gestellt wurde, nicht ändern."

def art4_5_verlaengerung : Zitat := zitat "32024L1799" "Art. 4 Abs. 5"
  "Der Reparaturbetrieb und der Verbraucher können eine längere Gültigkeitsdauer für das \
  Europäische Formular für Reparaturinformationen vereinbaren."

def art4_5_bindung : Zitat := zitat "32024L1799" "Art. 4 Abs. 5"
  "Wenn der Verbraucher innerhalb der Gültigkeitsdauer die Bedingungen, die in dem Europäischen \
  Formular für Reparaturinformationen festgelegt sind, akzeptiert, ist der Reparaturbetrieb \
  verpflichtet, die Reparaturdienstleistung zu diesen Bedingungen zu erbringen."

def art6_info : Zitat := zitat "32024L1799" "Art. 6"
  "Die Mitgliedstaaten stellen sicher, dass der Hersteller oder gegebenenfalls der Bevollmächtigte, \
  der Importeur oder der Vertreiber mindestens für die gesamte Dauer ihrer Reparaturverpflichtung \
  nach Artikel 5 Informationen über ihre Reparaturdienstleistungen in leicht zugänglicher, klarer \
  und verständlicher Weise kostenlos bereitstellen."

def art7_2 : Zitat := zitat "32024L1799" "Art. 7 Abs. 2"
  "Bis zum 31. Juli 2027 entwickelt die Kommission die gemeinsame Online-Schnittstelle für die \
  Europäische Online-Plattform."

def art7_3 : Zitat := zitat "32024L1799" "Art. 7 Abs. 3"
  "Die Mitgliedstaaten nutzen die gemeinsame Online-Schnittstelle nach Absatz 2 für ihre nationalen \
  Sektionen. Mitgliedstaaten, die über mindestens eine — öffentliche oder private — nationale \
  Online-Plattform verfügen, die ihr gesamtes Hoheitsgebiet abdeckt und den Bestimmungen nach \
  Absatz 6 entspricht, sind jedoch nicht verpflichtet, eine nationale Sektion auf der europäischen \
  Online-Plattform einzurichten. Stattdessen enthält die Europäische Online-Plattform Links zu \
  derartigen nationalen Online-Plattformen. Die Mitgliedstaaten stellen sicher, dass ihre \
  nationalen Online-Plattformen bis zum 31. Juli 2027 betriebsbereit sind."

def art7_5 : Zitat := zitat "32024L1799" "Art. 7 Abs. 5"
  "Die Nutzung der nationalen Sektionen und der nationalen Online-Plattformen im Rahmen der \
  Europäischen Online-Plattform ist für die Verbraucher kostenlos. Die Registrierung erfolgt für \
  Reparaturbetriebe und gegebenenfalls für Verkäufer von überholten Waren, Käufer fehlerhafter \
  Waren zur Überholung oder von der lokalen Gemeinschaft getragene Reparaturinitiativen \
  freiwillig."

def art9_3 : Zitat := zitat "32024L1799" "Art. 9 Abs. 3"
  "Die Mitgliedstaaten, die die nationalen Sektionen der Europäischen Online-Plattform nutzen und \
  die Bedingungen nach Absatz 2 dieses Artikels anwenden, sorgen dafür, dass ihre nationalen \
  Sektionen binnen sechs Monaten ab dem Tag, an dem die Kommission die gemeinsame \
  Online-Schnittstelle nach Artikel 7 Absatz 2 bereitstellt, betriebsbereit sind."

/-- Art. 4 Abs. 1 bis 3: Darf der Reparaturbetrieb nach dem umzusetzenden Recht vor Vertragsschluss
    eine Gebühr im Zusammenhang mit dem Europäischen Formular für Reparaturinformationen verlangen?
    * Vor dem Anwendungsstichtag (31. Juli 2026) regelt Art. 4 dies nicht (`offen`).
    * Die Bereitstellung des Formulars ist freiwillig (Abs. 1). Wird kein Formular ausgestellt
      (`formularAusgestellt = false`), greifen Abs. 2 und Abs. 3 („Abweichend von Absatz 2“) nicht;
      eine etwaige Diagnose- oder Kostenvoranschlagsgebühr richtet sich nach sonstigem Unions- und
      nationalem Recht (`offen`).
    * Wird das Formular bereitgestellt, ist es kostenlos (Abs. 2); ohne erforderliche
      Diagnosedienstleistung ist eine Gebühr unzulässig (`nein`).
    * Bei erforderlicher Diagnosedienstleistung dürfen nur die erforderlichen Kosten verlangt
      werden (`kostenUeberErforderlichem = true` → `nein`, Abs. 3 UAbs. 1).
    * Nach Abs. 3 UAbs. 2 informiert der Reparaturbetrieb den Verbraucher unbeschadet der
      RL 2011/83/EU über die Diagnosekosten; fehlt diese Information
      (`ueberDiagnosekostenInformiert = false`), hängen die Folgen für die Kostentragung vom
      nationalen Recht bzw. der RL 2011/83/EU ab (`offen`). -/
def gebuehrVorReparaturZulaessig (stichtag : DatumZahl)
    (formularAusgestellt diagnoseErforderlich kostenUeberErforderlichem
      ueberDiagnosekostenInformiert : Bool) : Ergebnis :=
  if stichtag < 20260731 then .offen
  else if !formularAusgestellt then .offen
  else if !diagnoseErforderlich then .nein
  else if kostenUeberErforderlichem then .nein
  else if !ueberDiagnosekostenInformiert then .offen
  else .ja

/-- Art. 4 Abs. 5 Satz 1 und 2: Ist der Reparaturbetrieb an die Bedingungen im bereitgestellten
    Europäischen Formular für Reparaturinformationen gebunden
    (`Bindungsdauer = max 30 vereinbarteGueltigkeitsTage`)?
    Zählweise (Lesart): `tageSeitBereitstellung = 0` bezeichnet den Tag der Bereitstellung des
    Formulars, `1` den folgenden Kalendertag und `30` den 30. Kalendertag danach (im Einklang mit
    der allgemeinen Fristberechnung nach Art. 3 Abs. 1 UAbs. 2 VO (EWG, Euratom) Nr. 1182/71;
    abweichende nationale Fristberechnungsregeln nicht modelliert). Eine kürzere Vereinbarung
    unterschreitet die Mindestfrist von 30 Kalendertagen nicht. -/
def formularBedingungBindend (tageSeitBereitstellung vereinbarteGueltigkeitsTage : Nat) : Bool :=
  let gueltig := Nat.max 30 vereinbarteGueltigkeitsTage
  tageSeitBereitstellung ≤ gueltig

/-- Art. 4 Abs. 5 Satz 3: Besteht nach dem umzusetzenden Recht aufgrund der Bindungswirkung des
    Europäischen Formulars für Reparaturinformationen eine Pflicht des Reparaturbetriebs, die
    Reparatur zu den im Formular angegebenen Bedingungen zu erbringen?
    Ein anderweitiger Vertragsschluss nach allgemeinem Vertragsrecht (ErwG 11) ist nicht
    modelliert. -/
def leistungspflichtNachAnnahme (stichtag : DatumZahl)
    (tageSeitBereitstellung vereinbarteGueltigkeitsTage : Nat) (akzeptiert : Bool) : Ergebnis :=
  if stichtag < 20260731 then .offen
  else if akzeptiert && formularBedingungBindend tageSeitBereitstellung vereinbarteGueltigkeitsTage
    then .ja
  else .nein

/-- Art. 1 Abs. 3, Art. 6, Art. 22 Abs. 1 und Art. 24: Besteht nach dem umgesetzten nationalen
    Recht eine Pflicht des Herstellers (oder ggf. des Bevollmächtigten, Importeurs oder
    Vertreibers), kostenlos Informationen über seine Reparaturdienstleistungen bereitzustellen?
    * Gilt ab dem 31. Juli 2026 ausschließlich für Waren nach Anhang II (Art. 1 Abs. 3) und
      mindestens für die gesamte Dauer der Reparaturverpflichtung nach Art. 5.
    * Außerhalb dieser Dauer (`inDauerDerReparaturpflicht = false`) legt Art. 6 nur eine
      Mindestdauer („mindestens“) fest; zudem ist die genaue zeitliche Abgrenzung (ErwG 25)
      auslegungsbedürftig → `offen`.
    * `umgesetzt` bildet den Richtliniencharakter ab (`some true` → `ja`, `some false` → `nein`,
      `none` → `offen`). -/
def informationspflichtArt6 (stichtag : DatumZahl) (umgesetzt : Option Bool)
    (ware : AnhangIIWare) (inDauerDerReparaturpflicht : Bool) : Ergebnis :=
  if stichtag < 20260731 then .nein
  else match ware with
    | .nichtInAnhangII => .nein
    | _ =>
      if !inDauerDerReparaturpflicht then .offen
      else match umgesetzt with
        | some true => .ja
        | some false => .nein
        | none => .offen

/-- Art. 7 Abs. 2 und Abs. 3 Satz 4: Ist die Frist bis zum 31. Juli 2027 für die Entwicklung der
    gemeinsamen Online-Schnittstelle durch die Kommission (Abs. 2) bzw. die Betriebsbereitschaft
    einer nationalen Online-Plattform (Abs. 3 Satz 4) eingehalten?
    Hinweis: Für nationale Sektionen von Mitgliedstaaten, die Zugangsbedingungen nach Art. 9
    Abs. 2 festlegen, gilt nach Art. 9 Abs. 3 stattdessen eine Frist von sechs Monaten ab dem Tag,
    an dem die Kommission die gemeinsame Online-Schnittstelle bereitstellt. -/
def art7BereitstellungsfristEingehalten (bereitstellungsdatum : DatumZahl) : Bool :=
  bereitstellungsdatum ≤ 20270731

/-- Art. 7 Abs. 5 Satz 1 i. V. m. Art. 22 Abs. 1: Darf für Verbraucher eine Nutzungsgebühr für die
    Nutzung einer nationalen Sektion oder einer nationalen Online-Plattform im Rahmen der
    Europäischen Online-Plattform erhoben werden?
    * Vor dem Umsetzungs- und Anwendungsstichtag (31. Juli 2026, Art. 22 Abs. 1) regelt die
      Richtlinie dies noch nicht (`offen`).
    * Ab dem 31. Juli 2026 ist eine Nutzungsgebühr für Verbraucher unzulässig (`nein`), sobald eine
      nationale Sektion oder eine bestehende bzw. neue nationale Online-Plattform im Rahmen des
      Art. 7 in Betrieb ist (`plattformImRahmenArt7InBetrieb = true`).
    * Ist eine solche Plattform oder Sektion noch nicht in Betrieb (Fristen: 31. Juli 2027 nach
      Art. 7 Abs. 2 und 3; bei Zugangsbedingungen nach Art. 9 Abs. 2–3 binnen sechs Monaten ab
      Bereitstellung der Schnittstelle) oder handelt es sich um eine nicht unter Art. 7 fallende
      Plattform, entscheidet Art. 7 Abs. 5 nicht (`offen`). -/
def plattformNutzungsgebuehrVerbraucherZulaessig (stichtag : DatumZahl)
    (plattformImRahmenArt7InBetrieb : Bool) : Ergebnis :=
  if stichtag < 20260731 then .offen
  else if plattformImRahmenArt7InBetrieb then .nein
  else .offen

/-- Art. 7 Abs. 5 Satz 2 i. V. m. Art. 22 Abs. 1: Darf für Reparaturbetriebe (oder die weiteren in
    Art. 7 Abs. 5 Satz 2 genannten Akteure) eine zwingende Registrierung auf einer nationalen
    Sektion oder nationalen Online-Plattform im Rahmen der Europäischen Online-Plattform
    vorgeschrieben werden?
    * Ab dem 31. Juli 2026 ist ein Registrierungszwang unzulässig (`nein`), sobald die Plattform
      oder Sektion im Rahmen des Art. 7 in Betrieb ist (`plattformImRahmenArt7InBetrieb = true`);
      davor oder außerhalb des Anwendungsbereichs von Art. 7 lautet das Ergebnis `offen` (zur
      Abgrenzung der Fristen nach Art. 7 Abs. 2, Art. 7 Abs. 3 und Art. 9 Abs. 3 siehe oben). -/
def plattformRegistrierungszwangBetriebZulaessig (stichtag : DatumZahl)
    (plattformImRahmenArt7InBetrieb : Bool) : Ergebnis :=
  if stichtag < 20260731 then .offen
  else if plattformImRahmenArt7InBetrieb then .nein
  else .offen

-- Schwellen- und Grenzsätze --

theorem formular_30_tage_grenze :
    formularBedingungBindend 30 0 = true ∧
    formularBedingungBindend 31 0 = false ∧
    formularBedingungBindend 30 10 = true ∧
    formularBedingungBindend 45 45 = true ∧
    formularBedingungBindend 46 45 = false ∧
    leistungspflichtNachAnnahme 20260730 30 0 true = .offen ∧
    leistungspflichtNachAnnahme 20260731 30 0 true = .ja ∧
    leistungspflichtNachAnnahme 20260731 31 0 true = .nein ∧
    leistungspflichtNachAnnahme 20260731 30 0 false = .nein := by
  decide

theorem diagnose_gebuehr_grenzen :
    gebuehrVorReparaturZulaessig 20260730 true false false true = .offen ∧
    gebuehrVorReparaturZulaessig 20260731 false false false true = .offen ∧
    gebuehrVorReparaturZulaessig 20260731 false true false true = .offen ∧
    gebuehrVorReparaturZulaessig 20260731 false true true true = .offen ∧
    gebuehrVorReparaturZulaessig 20260731 true false false true = .nein ∧
    gebuehrVorReparaturZulaessig 20260731 true true true true = .nein ∧
    gebuehrVorReparaturZulaessig 20260731 true true false false = .offen ∧
    gebuehrVorReparaturZulaessig 20260731 true true false true = .ja := by
  decide

theorem art6_informationspflicht_grenzen :
    informationspflichtArt6 20260730 (some true) .haushaltsgeschirrspueler true = .nein ∧
    informationspflichtArt6 20260731 (some true) .haushaltsgeschirrspueler true = .ja ∧
    informationspflichtArt6 20260731 (some false) .haushaltsgeschirrspueler true = .nein ∧
    informationspflichtArt6 20260731 none .haushaltsgeschirrspueler true = .offen ∧
    informationspflichtArt6 20260731 (some true) .haushaltsgeschirrspueler false = .offen ∧
    informationspflichtArt6 20260731 (some true) .nichtInAnhangII true = .nein := by
  decide

theorem plattform_frist_grenze :
    art7BereitstellungsfristEingehalten 20270731 = true ∧
    art7BereitstellungsfristEingehalten 20270801 = false := by
  decide

-- Definitionssätze zu Art. 7 Abs. 5 --

theorem plattform_art7_abs5_definition :
    plattformNutzungsgebuehrVerbraucherZulaessig 20260730 true = .offen ∧
    plattformNutzungsgebuehrVerbraucherZulaessig 20260731 true = .nein ∧
    plattformNutzungsgebuehrVerbraucherZulaessig 20260731 false = .offen ∧
    plattformRegistrierungszwangBetriebZulaessig 20260730 true = .offen ∧
    plattformRegistrierungszwangBetriebZulaessig 20260731 true = .nein ∧
    plattformRegistrierungszwangBetriebZulaessig 20260731 false = .offen := by
  decide

end EuLawLean.RechtAufReparatur
