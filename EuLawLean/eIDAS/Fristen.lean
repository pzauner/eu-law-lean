import EuLawLean.Grundlagen.Ergebnis

/-!
# Fristen in der eIDAS-VO (Hilfsmodul)

Fassung: eIDAS-VO (EU) Nr. 910/2014, konsolidierte Fassung vom 18. 10. 2024
(`02014R0910-20241018`). Das Modul enthält keine eigene Vorschrift, sondern das gemeinsame
Muster für die Fristen der Verordnung (24 Monate, 36 Monate, drei Monate, 24 Stunden usw.).

Modelliert: Eine Frist von `frist` Einheiten gilt als abgelaufen, wenn mehr als `frist` volle
Einheiten verstrichen sind, und als laufend, wenn weniger verstrichen sind. Sind genau `frist`
volle Einheiten verstrichen, endet die Frist im laufenden Zeitabschnitt; ob ein Ereignis darin
noch rechtzeitig ist, hängt an der tagesgenauen Berechnung, also `offen`.

Nicht modelliert: Die tagesgenaue Berechnung nach der Verordnung (EWG, Euratom) Nr. 1182/71
(Fristbeginn, Feiertage, Arbeitstage) und Uhrzeiten. Der Zeitpunkt, ab dem eine Frist läuft
(etwa das Inkrafttreten von Durchführungsrechtsakten), wird als Eingabe übergeben.
-/

namespace EuLawLean.eIDAS

open EuLawLean

/-- Ist eine Frist von `frist` Einheiten abgelaufen, wenn `verstrichen` volle Einheiten
    verstrichen sind? An der Grenze `verstrichen = frist` lautet die Antwort `offen`. -/
def fristAbgelaufen (frist verstrichen : Nat) : Ergebnis :=
  if verstrichen < frist then .nein
  else if verstrichen = frist then .offen
  else .ja

theorem frist_laeuft {frist verstrichen : Nat} (h : verstrichen < frist) :
    fristAbgelaufen frist verstrichen = .nein := by
  simp [fristAbgelaufen, h]

theorem frist_grenze (frist : Nat) : fristAbgelaufen frist frist = .offen := by
  simp [fristAbgelaufen]

theorem frist_abgelaufen {frist verstrichen : Nat} (h : frist < verstrichen) :
    fristAbgelaufen frist verstrichen = .ja := by
  have h1 : ¬ verstrichen < frist := by omega
  have h2 : verstrichen ≠ frist := by omega
  simp [fristAbgelaufen, h1, h2]

/-- Das Fristmodell ist nur an der Grenze unbestimmt. -/
theorem frist_offen_genau_an_grenze (frist verstrichen : Nat) :
    fristAbgelaufen frist verstrichen = .offen ↔ verstrichen = frist := by
  unfold fristAbgelaufen
  by_cases h1 : verstrichen < frist
  · simp [h1]; omega
  · by_cases h2 : verstrichen = frist <;> simp [h1, h2]

end EuLawLean.eIDAS
