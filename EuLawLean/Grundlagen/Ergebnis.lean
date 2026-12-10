/-!
# Ehrliche Ergebnistypen

Ein Modell antwortet nur dann mit `ja` oder `nein`, wenn die modellierten Vorschriften das
Ergebnis bestimmen. Hängt es an einer nicht modellierten Wertung, an einer Tatsache außerhalb
des Modells oder an nationalem Recht, lautet es `offen`.
-/

namespace EuLawLean

/-- Ergebnis einer Prüfung im Modell. -/
inductive Ergebnis where
  /-- Die modellierten Vorschriften bejahen die Frage. -/
  | ja
  /-- Die modellierten Vorschriften verneinen die Frage. -/
  | nein
  /-- Die Antwort hängt an etwas, das das Modell nicht entscheidet. -/
  | offen
deriving DecidableEq, Repr

/-- Bestimmt heißt: `ja` oder `nein`. -/
def Ergebnis.bestimmt : Ergebnis → Bool
  | .offen => false
  | _ => true

/-- Die 27 Mitgliedstaaten der Europäischen Union (Stand 2026). -/
inductive Mitgliedstaat where
  | BE | BG | CZ | DK | DE | EE | IE | EL | ES | FR | HR | IT | CY | LV
  | LT | LU | HU | MT | NL | AT | PL | PT | RO | SI | SK | FI | SE
deriving DecidableEq, Repr

namespace Mitgliedstaat

/-- Alle Mitgliedstaaten in protokollarischer Reihenfolge. -/
def alle : List Mitgliedstaat :=
  [BE, BG, CZ, DK, DE, EE, IE, EL, ES, FR, HR, IT, CY, LV,
   LT, LU, HU, MT, NL, AT, PL, PT, RO, SI, SK, FI, SE]

theorem alle_laenge : alle.length = 27 := rfl

theorem alle_nodup : alle.Nodup := by decide

theorem mem_alle (m : Mitgliedstaat) : m ∈ alle := by
  cases m <;> decide

end Mitgliedstaat

end EuLawLean
