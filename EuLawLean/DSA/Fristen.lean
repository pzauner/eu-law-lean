import EuLawLean.DSA.Begriffe

/-!
# Kalenderdaten und Monatsfristen für den DSA

Rechtsakt: Verordnung (EU) 2022/2065 (DSA), Amtsblattfassung ABl. L 277 vom 27. 10. 2022
(CELEX `32022R2065`). Diese Datei enthält kein Zitat aus dem DSA; sie stellt nur das Rechnen mit
Daten bereit, das Art. 20, Art. 24 Abs. 2 und Art. 33 Abs. 6 brauchen.

Modelliert: Gregorianische Daten mit Schaltjahren, Vergleich, Folgetag und Vortag sowie das
Addieren von Monaten. Fällt der Monatstag im Zielmonat aus (etwa 31. Oktober plus vier Monate),
endet die Frist am letzten Tag des Zielmonats. Das entspricht Art. 3 Abs. 2 Buchst. c der
Verordnung (EWG, Euratom) Nr. 1182/71 zur Festlegung der Regeln für die Fristen, Daten und
Termine; diese Verordnung liegt nicht unter `sources/` und ist deshalb nicht zitiert, sondern
als Annahme benannt.

Nicht modelliert: Feiertage und Arbeitstage (Art. 33 Abs. 4 UAbs. 3 nennt zehn Arbeitstage),
Uhrzeiten. Ob ein Datum gültig ist, prüft `Datum.gueltig`; die Rechenfunktionen setzen gültige
Daten voraus.
-/

namespace EuLawLean.DSA

/-- Ein Kalenderdatum. -/
structure Datum where
  jahr : Nat
  /-- 1 bis 12 -/
  monat : Nat
  /-- 1 bis 31 -/
  tag : Nat
deriving DecidableEq, Repr

namespace Datum

/-- Gregorianisches Schaltjahr. -/
def schaltjahr (j : Nat) : Bool := j % 4 == 0 && (j % 100 != 0 || j % 400 == 0)

/-- Zahl der Tage im Monat `m` des Jahres `j`. -/
def tageImMonat (j m : Nat) : Nat :=
  match m with
  | 2 => if schaltjahr j then 29 else 28
  | 4 | 6 | 9 | 11 => 30
  | _ => 31

/-- Gültiges Datum. -/
def gueltig (d : Datum) : Bool :=
  1 ≤ d.monat && d.monat ≤ 12 && 1 ≤ d.tag && d.tag ≤ tageImMonat d.jahr d.monat

/-- Ordnungsschlüssel: lexikografisch nach Jahr, Monat, Tag (für gültige Daten). -/
def schluessel (d : Datum) : Nat := (d.jahr * 12 + (d.monat - 1)) * 32 + d.tag

/-- `a` liegt am selben Tag wie `b` oder davor. -/
def amOderVor (a b : Datum) : Bool := a.schluessel ≤ b.schluessel

/-- `a` liegt vor `b`. -/
def vor (a b : Datum) : Bool := a.schluessel < b.schluessel

/-- Folgetag. -/
def folgetag (d : Datum) : Datum :=
  if d.tag < tageImMonat d.jahr d.monat then ⟨d.jahr, d.monat, d.tag + 1⟩
  else if d.monat < 12 then ⟨d.jahr, d.monat + 1, 1⟩
  else ⟨d.jahr + 1, 1, 1⟩

/-- Vortag. -/
def vortag (d : Datum) : Datum :=
  if 1 < d.tag then ⟨d.jahr, d.monat, d.tag - 1⟩
  else if 1 < d.monat then ⟨d.jahr, d.monat - 1, tageImMonat d.jahr (d.monat - 1)⟩
  else ⟨d.jahr - 1, 12, 31⟩

/-- `n` Monate später; ein im Zielmonat fehlender Tag wird auf den Monatsletzten gesetzt. -/
def plusMonate (d : Datum) (n : Nat) : Datum :=
  let idx := d.jahr * 12 + (d.monat - 1) + n
  let j := idx / 12
  let m := idx % 12 + 1
  ⟨j, m, min d.tag (tageImMonat j m)⟩

end Datum

open Datum

theorem schaltjahr_2024 : schaltjahr 2024 = true := rfl
theorem kein_schaltjahr_2100 : schaltjahr 2100 = false := rfl
theorem schaltjahr_2000 : schaltjahr 2000 = true := rfl

/-- Vier Monate nach dem 25. 4. 2023 ist der 25. 8. 2023. -/
theorem plus_vier_monate : (Datum.mk 2023 4 25).plusMonate 4 = ⟨2023, 8, 25⟩ := rfl

/-- Jahreswechsel: sechs Monate nach dem 17. 9. 2024 ist der 17. 3. 2025. -/
theorem plus_sechs_jahreswechsel : (Datum.mk 2024 9 17).plusMonate 6 = ⟨2025, 3, 17⟩ := rfl

/-- Grenzfall Monatsende: 31. 10. 2023 plus vier Monate endet am 29. 2. 2024 (Schaltjahr). -/
theorem monatsende_schaltjahr : (Datum.mk 2023 10 31).plusMonate 4 = ⟨2024, 2, 29⟩ := rfl

/-- Grenzfall Monatsende: 31. 10. 2024 plus vier Monate endet am 28. 2. 2025. -/
theorem monatsende_kein_schaltjahr : (Datum.mk 2024 10 31).plusMonate 4 = ⟨2025, 2, 28⟩ := rfl

theorem folgetag_monatsende : (Datum.mk 2023 8 31).folgetag = ⟨2023, 9, 1⟩ := rfl
theorem folgetag_silvester : (Datum.mk 2023 12 31).folgetag = ⟨2024, 1, 1⟩ := rfl
theorem vortag_maerz : (Datum.mk 2024 3 1).vortag = ⟨2024, 2, 29⟩ := rfl

theorem amOderVor_refl (d : Datum) : d.amOderVor d = true := by
  simp [amOderVor]

theorem amOderVor_trans (a b c : Datum) (h₁ : a.amOderVor b = true) (h₂ : b.amOderVor c = true) :
    a.amOderVor c = true := by
  simp only [amOderVor, decide_eq_true_eq] at *
  omega

theorem tageImMonat_le (j m : Nat) : tageImMonat j m ≤ 31 := by
  unfold tageImMonat
  split <;> (try split) <;> omega

/-- Der Vortag liegt vor dem Tag (ab dem Jahr 1). -/
theorem vortag_amOderVor (d : Datum) (hj : 1 ≤ d.jahr) : d.vortag.amOderVor d = true := by
  unfold Datum.vortag
  split
  · exact decide_eq_true (by simp only [schluessel]; omega)
  · split
    · have := tageImMonat_le d.jahr (d.monat - 1)
      exact decide_eq_true (by simp only [schluessel]; omega)
    · exact decide_eq_true (by simp only [schluessel]; omega)

theorem plusMonate_jahr (d : Datum) (n : Nat) : d.jahr ≤ (d.plusMonate n).jahr := by
  simp only [Datum.plusMonate]; omega

theorem vor_iff_nicht_amOderVor (a b : Datum) : a.vor b = true ↔ b.amOderVor a = false := by
  simp only [vor, amOderVor, decide_eq_true_eq, decide_eq_false_iff_not]
  omega

end EuLawLean.DSA
