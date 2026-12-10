import Lean
import EuLawLean

/-!
Prüft für alle Deklarationen im Namensraum `EuLawLean`, dass sie nur die Standardaxiome
`propext`, `Classical.choice` und `Quot.sound` verwenden (kein `sorryAx`, kein
`Lean.ofReduceBool` aus `native_decide`, keine eigenen Axiome).
Aufruf: `lake env lean verify/Axioms.lean`
-/

open Lean Elab Command

def erlaubteAxiome : List Name := [``propext, ``Classical.choice, ``Quot.sound]

run_cmd do
  let env ← getEnv
  let mut n : Nat := 0
  let mut fehler : Array String := #[]
  for (name, _) in env.constants.toList do
    if (`EuLawLean).isPrefixOf name && !name.isInternal then
      n := n + 1
      let axs ← liftCoreM <| Lean.collectAxioms name
      for a in axs do
        unless erlaubteAxiome.contains a do
          fehler := fehler.push s!"{name}: {a}"
  if n == 0 then
    throwError "keine Deklarationen im Namensraum EuLawLean gefunden"
  unless fehler.isEmpty do
    throwError m!"Unzulässige Axiome:\n{String.intercalate "\n" fehler.toList}"
  logInfo m!"Axiome geprüft: {n} Deklarationen, nur Standardaxiome"
