import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.RechtAufReparatur.Reparaturpflicht

/-!
# Recht auf Reparatur: Informationsformular und Online-Plattform (Art. 4, 6, 7 RL (EU) 2024/1799)

Fassung: Amtsblatt der EU L, 2024/1799 vom 10. 7. 2024 (`32024L1799`).

Modelliert:
* Art. 4 Abs. 1 bis 3 und 5: Europäisches Formular für Reparaturinformationen — kostenlos auf einem
  dauerhaften Datenträger (Abs. 1 und 2), kostenpflichtige Ausnahme nur für eine erforderliche
  Diagnosedienstleistung vor Kostenschätzung (Abs. 3) sowie Bindungsfrist von mindestens 30
  Kalendertagen ab Bereitstellung (Abs. 5).
* Art. 6: Kostenlose Information der Verbraucher über die Reparaturverpflichtung durch Hersteller,
  Bevollmächtigte, Importeure oder Vertreiber während der gesamten Dauer nach Artikel 5.
* Art. 7 Abs. 2, 3 und 5: Europäische Online-Plattform für Reparaturen (Start bis 31. Juli 2027),
  kostenlose Nutzung für Verbraucher und freiwillige Registrierung für Reparaturbetriebe.

Nicht modelliert:
* Einzelne Pflichtangaben des Anhangs I (Teil I und II) und ihre Verrechnung mit allgemeinen
  Verbraucherrechte-Informationspflichten nach Art. 4 Abs. 6.
* Nationale Zugangsbedingungen (z. B. vorherige Genehmigung oder Berufsqualifikation) nach Art. 9
  Abs. 2 sowie Fristen nach Art. 9 Abs. 3.
-/

namespace EuLawLean.RechtAufReparatur

open EuLawLean

def art4_2 : Zitat := zitat "32024L1799" "Art. 4 Abs. 2"
  "Das Europäische Formular für Reparaturinformationen ist kostenlos zur Verfügung zu stellen."

def art4_3 : Zitat := zitat "32024L1799" "Art. 4 Abs. 3"
  "Abweichend von Absatz 2 kann der Reparaturbetrieb, wenn eine Diagnosedienstleistung, \
  einschließlich einer Überprüfung vor Ort oder einer Fernüberprüfung, erforderlich ist, um die Art \
  des Mangels und die Art der Reparatur zu bestimmen und die Kosten für die Reparatur zu schätzen, \
  vom Verbraucher verlangen, dass dieser die erforderlichen Kosten für diese Dienstleistung trägt."

def art4_5 : Zitat := zitat "32024L1799" "Art. 4 Abs. 5"
  "Der Reparaturbetrieb darf die im Europäischen Formular für Reparaturinformationen angegebenen \
  Bedingungen für die Reparatur während eines Zeitraums von 30 Kalendertagen ab dem Tag, an dem \
  das Formular einem Verbraucher zur Verfügung gestellt wurde, nicht ändern."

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

def art7_5 : Zitat := zitat "32024L1799" "Art. 7 Abs. 5"
  "Die Nutzung der nationalen Sektionen und der nationalen Online-Plattformen im Rahmen der \
  Europäischen Online-Plattform ist für die Verbraucher kostenlos. Die Registrierung erfolgt für \
  Reparaturbetriebe und gegebenenfalls für Verkäufer von überholten Waren, Käufer fehlerhafter \
  Waren zur Überholung oder von der lokalen Gemeinschaft getragene Reparaturinitiativen \
  freiwillig."

/-- Art. 4 Abs. 2 und 3: Darf der Reparaturbetrieb vor Vertragsschluss eine Gebühr verlangen?
    Das Informationsformular selbst muss kostenlos sein; nur für eine zur Schadens- und
    Kostenermittlung erforderliche Diagnosedienstleistung dürfen die erforderlichen Kosten verlangt
    werden. -/
def gebuehrVorReparaturZulaessig (stichtag : Nat) (formularAusgestellt diagnoseErforderlich : Bool)
    (kostenUeberErfordermass : Bool) : Ergebnis :=
  if stichtag < 20260731 then .offen
  else if !diagnoseErforderlich then
    if formularAusgestellt then .nein else .offen
  else if kostenUeberErfordermass then .nein
  else .ja

/-- Art. 4 Abs. 5: Ist der Reparaturbetrieb an die Bedingungen im Europäischen Formular für
    Reparaturinformationen gebunden (`Bindungsdauer = max 30 vereinbarteTage`)? -/
def formularBedingungBindend (tageSeitBereitstellung vereinbarteGueltigkeitsTage : Nat) : Bool :=
  let gueltig := Nat.max 30 vereinbarteGueltigkeitsTage
  tageSeitBereitstellung ≤ gueltig

/-- Art. 4 Abs. 5 Satz 3: Muss der Betrieb nach Annahme innerhalb der Gültigkeitsdauer zu den
    angegebenen Bedingungen reparieren? -/
def leistungspflichtNachAnnahme (stichtag : Nat)
    (tageSeitBereitstellung vereinbarteGueltigkeitsTage : Nat) (akzeptiert : Bool) : Ergebnis :=
  if stichtag < 20260731 then .offen
  else if akzeptiert && formularBedingungBindend tageSeitBereitstellung vereinbarteGueltigkeitsTage
    then .ja
  else .nein

/-- Art. 7 Abs. 2, 3 und 5: Darf für Verbraucher eine Nutzungsgebühr auf der Plattform erhoben
    werden, oder muss sich ein Reparaturbetrieb zwingend registrieren? Beides ist unzulässig (`nein`). -/
def plattformGebuehrOderRegistrierungszwang (stichtag : Nat) : Ergebnis :=
  if stichtag ≥ 20270731 then .nein else .offen

-- Schwellen- und Grenzsätze --

theorem formular_30_tage_grenze :
    formularBedingungBindend 30 0 = true ∧
    formularBedingungBindend 31 0 = false ∧
    formularBedingungBindend 45 45 = true ∧
    leistungspflichtNachAnnahme 20260731 30 0 true = .ja ∧
    leistungspflichtNachAnnahme 20260731 31 0 true = .nein := by
  decide

theorem diagnose_und_plattform_regeln :
    gebuehrVorReparaturZulaessig 20260731 true false false = .nein ∧
    gebuehrVorReparaturZulaessig 20260731 true true false = .ja ∧
    gebuehrVorReparaturZulaessig 20260731 true true true = .nein ∧
    plattformGebuehrOderRegistrierungszwang 20270731 = .nein ∧
    plattformGebuehrOderRegistrierungszwang 20270730 = .offen := by
  decide

end EuLawLean.RechtAufReparatur
