import EuLawLean.DSA.Fristen

/-!
# Nutzerzahlen, Schwellenwert und Benennung (Art. 24 Abs. 2, Art. 33, Art. 92 DSA)

Rechtsakt: Verordnung (EU) 2022/2065 (DSA), Amtsblattfassung ABl. L 277 vom 27. 10. 2022
(CELEX `32022R2065`). Die Berichtigung ABl. L 2025/90880 ändert bei Art. 92 nur die Überschrift;
der hier zitierte Text ist unverändert.

Modelliert:
* Art. 24 Abs. 2: Veröffentlichung der durchschnittlichen monatlichen aktiven Nutzer, bis zum
  17. 2. 2023 und danach mindestens alle sechs Monate; Durchschnitt der vergangenen sechs Monate.
  Der Durchschnitt wird ohne Division geprüft: Summe der sechs Werte gegen 6 × 45 Millionen.
* Art. 33 Abs. 1: Schwellenwert von mindestens 45 Millionen aktiven Nutzern.
* Art. 33 Abs. 4: Die Kommission benennt Dienste, die den Schwellenwert erreichen; fehlende
  Veröffentlichung nach Art. 24 Abs. 2 hindert die Benennung nicht.
* Art. 33 Abs. 5: Aufhebung nach einem ununterbrochenen Jahr unter dem Schwellenwert.
* Art. 33 Abs. 6 UAbs. 2 und Art. 92: Die Pflichten aus Abschnitt 5 gelten erst vier Monate nach
  der Mitteilung der Benennung und enden vier Monate nach Mitteilung der Aufhebung. Der Status
  „sehr groß“ entsteht damit erst durch Benennung und Fristablauf, nie durch die Nutzerzahl allein.

Lesarten:
* `Lesart33.benennung`: Abschnitt 5 gilt kraft Benennung, solange sie nicht aufgehoben ist
  (systematisch, gestützt auf Art. 33 Abs. 5 und 6). `Lesart33.kumulativ`: Art. 33 Abs. 1 nennt
  Schwellenwert *und* Benennung; nach dem Wortlaut müsste beides zugleich vorliegen. Die
  Rechtsprechung hat das nach dem Stand des Modells nicht geklärt.
* `Fristlesart.abDatum`: Pflichten gelten ab dem Tag, der vier Monate nach der Mitteilung liegt
  (Wortlaut Art. 92: „ab dem Datum vier Monaten nach der Mitteilung“). `Fristlesart.nachAblauf`:
  Pflichten gelten nach Ablauf der Viermonatsfrist, also ab dem Folgetag (Art. 33 Abs. 6: „Nach
  Ablauf von vier Monaten“, Fristberechnung nach VO (EWG, Euratom) Nr. 1182/71). Beide Lesarten
  unterscheiden sich nur an genau einem Tag.

Nicht modelliert: die Zählmethode für aktive Nutzer (Art. 3 Buchst. p und q, delegierte Rechtsakte
nach Art. 33 Abs. 3), die Anpassung des Schwellenwerts bei Bevölkerungsänderung (Art. 33 Abs. 2),
Art. 24 Abs. 3 und 4 (Übermittlung auf Verlangen, Mitteilung an die Kommission; Art. 24 Abs. 3
erscheint als Pflicht in `EuLawLean.DSA.Pflichten`), Anhörungsrechte nach Art. 33 Abs. 4 UAbs. 3
und die Veröffentlichung der Liste im Amtsblatt. Die Nutzerzahl ist Eingabe des Modells.
-/

namespace EuLawLean.DSA

open EuLawLean Datum

def art24_2 : Zitat := zitat "32022R2065" "Art. 24 Abs. 2"
  "Bis zum 17. Februar 2023 und danach mindestens alle sechs Monate veröffentlichen Anbieter für \
  jede Online-Plattform oder Online-Suchmaschine in einem öffentlich zugänglichen Bereich ihrer \
  Online-Schnittstelle Informationen über die durchschnittliche monatliche Zahl ihrer aktiven \
  Nutzer in der Union, berechnet als Durchschnitt der vergangenen sechs Monate"

def art33_1 : Zitat := zitat "32022R2065" "Art. 33 Abs. 1"
  "Dieser Abschnitt gilt für Online-Plattformen und Online-Suchmaschinen, die eine durchschnittliche \
  monatliche Zahl von mindestens 45 Millionen aktiven Nutzern in der Union haben und die gemäß \
  Absatz 4 als sehr große Online-Plattformen oder sehr große Online-Suchmaschinen benannt sind."

def art33_4_1 : Zitat := zitat "32022R2065" "Art. 33 Abs. 4 UAbs. 1"
  "einen Beschluss, mit dem für die Zwecke dieser Verordnung die Online-Plattform oder die \
  Online-Suchmaschine als sehr große Online-Plattform oder sehr große Online-Suchmaschine benannt \
  wird, deren durchschnittliche monatliche Zahl aktiver Nutzer mindestens der in Absatz 1 des \
  vorliegenden Artikels genannten Zahl entspricht."

def art33_4_2 : Zitat := zitat "32022R2065" "Art. 33 Abs. 4 UAbs. 2"
  "Kommt der Anbieter der Online-Plattform oder der Online-Suchmaschine den Bestimmungen des \
  Artikels 24 Absatz 2 oder der Aufforderung des Koordinators für digitale Dienste am \
  Niederlassungsort oder der Aufforderung der Kommission gemäß Artikel 24 Absatz 3 nicht nach, so \
  hindert dies die Kommission nicht daran, diesen Anbieter gemäß diesem Absatz als Anbieter einer \
  sehr großen Online-Plattform oder einer sehr großen Online-Suchmaschine zu benennen."

def art33_5 : Zitat := zitat "32022R2065" "Art. 33 Abs. 5"
  "Die Kommission hebt die Benennung auf, wenn die Online-Plattform oder die Online-Suchmaschine \
  während eines ununterbrochenen Zeitraums von einem Jahr nicht über eine durchschnittliche \
  monatliche Zahl aktiver Nutzer verfügt, die der in Absatz 1 genannten Zahl entspricht oder \
  darüber liegt."

def art33_6_2 : Zitat := zitat "32022R2065" "Art. 33 Abs. 6 UAbs. 2"
  "Nach Ablauf von vier Monaten nach der in Unterabsatz 1 genannten Mitteilung an den Anbieter \
  finden die Pflichten dieses Abschnitts auf die betroffenen sehr großen Online-Plattformen und \
  sehr großen Online-Suchmaschinen Anwendung bzw. keine Anwendung mehr."

def art92 : Zitat := zitat "32022R2065" "Art. 92"
  "Diese Verordnung gilt für Anbieter sehr großer Online-Plattformen und sehr großer \
  Online-Suchmaschinen, die gemäß Artikel 33 Absatz 4 benannt wurden, ab dem Datum vier Monaten \
  nach der Mitteilung an den betreffenden Anbieter gemäß Artikel 33 Absatz 6, wenn dieses Datum vor \
  dem 17. Februar 2024 liegt."

/-! ## Schwellenwert (Art. 33 Abs. 1) -/

/-- 45 Millionen aktive Nutzer in der Union. -/
def schwelle : Nat := 45000000

/-- „mindestens 45 Millionen“: Gleichstand reicht. -/
def erreichtSchwelle (n : Nat) : Bool := decide (schwelle ≤ n)

theorem schwelle_genau : erreichtSchwelle 45000000 = true := by
  simp [erreichtSchwelle, schwelle]

theorem schwelle_knapp_darunter : erreichtSchwelle 44999999 = false := by
  simp [erreichtSchwelle, schwelle]

theorem schwelle_monoton (m n : Nat) (h : m ≤ n) (hm : erreichtSchwelle m = true) :
    erreichtSchwelle n = true := by
  simp only [erreichtSchwelle, decide_eq_true_eq] at *
  omega

/-! ## Durchschnitt der vergangenen sechs Monate (Art. 24 Abs. 2) -/

/-- Erreicht der Durchschnitt der sechs Monatswerte den Schwellenwert? Ohne Division: Die Summe
    wird mit 6 × Schwelle verglichen. Andere Listenlängen sind nicht der Durchschnitt nach
    Art. 24 Abs. 2 (`offen`). -/
def durchschnittErreicht (werte : List Nat) : Ergebnis :=
  if werte.length = 6 then ausBool (decide (6 * schwelle ≤ werte.sum)) else .offen

/-- Der Vergleich per Multiplikation stimmt mit der abgerundeten Division überein. -/
theorem durchschnitt_wie_division (werte : List Nat) (h : werte.length = 6) :
    durchschnittErreicht werte = ausBool (erreichtSchwelle (werte.sum / 6)) := by
  have hiff : (6 * schwelle ≤ werte.sum) ↔ (schwelle ≤ werte.sum / 6) := by
    simp only [schwelle]; omega
  simp only [durchschnittErreicht, h, erreichtSchwelle]
  by_cases hs : schwelle ≤ werte.sum / 6
  · simp [hs, hiff.mpr hs]
  · simp [hs, mt hiff.mp hs]

/-- Grenzfall: sechsmal genau 45 Millionen erreicht den Schwellenwert. -/
theorem durchschnitt_genau :
    durchschnittErreicht [45000000, 45000000, 45000000, 45000000, 45000000, 45000000] = .ja := by
  simp [durchschnittErreicht, schwelle, ausBool]

/-- Grenzfall: ein Nutzer weniger in einem Monat verfehlt ihn. -/
theorem durchschnitt_knapp_verfehlt :
    durchschnittErreicht [45000000, 45000000, 45000000, 45000000, 45000000, 44999999] = .nein := by
  simp [durchschnittErreicht, schwelle, ausBool]

/-- Schwankende Werte zählen über den Durchschnitt: eine Spitze gleicht schwache Monate aus. -/
theorem durchschnitt_schwankend :
    durchschnittErreicht [90000000, 0, 0, 0, 0, 180000000] = .ja := by
  simp [durchschnittErreicht, schwelle, ausBool]

/-- Ein einzelner Spitzenmonat über dem Schwellenwert genügt nicht. -/
theorem einzelmonat_genuegt_nicht :
    durchschnittErreicht [100000000, 10000000, 10000000, 10000000, 10000000, 10000000] = .nein := by
  simp [durchschnittErreicht, schwelle, ausBool]

theorem fuenf_monate_offen :
    durchschnittErreicht [50000000, 50000000, 50000000, 50000000, 50000000] = .offen := by
  simp [durchschnittErreicht]

/-! ## Veröffentlichungsfrist (Art. 24 Abs. 2) -/

/-- Erste Frist: 17. Februar 2023. -/
def ersteVeroeffentlichungsfrist : Datum := ⟨2023, 2, 17⟩

/-- War die Veröffentlichung `neu` rechtzeitig? Mit vorheriger Veröffentlichung gilt die
    Sechsmonatsfrist. Ohne vorherige Veröffentlichung gilt die erste Frist für Dienste, die am
    17. 2. 2023 schon bestanden; für später gestartete Dienste nennt der Wortlaut keinen ersten
    Termin (`offen`). -/
def veroeffentlichungRechtzeitig (bestandAmStichtag : Bool) (vorige : Option Datum)
    (neu : Datum) : Ergebnis :=
  match vorige with
  | some v => ausBool (neu.amOderVor (v.plusMonate 6))
  | none =>
    if neu.amOderVor ersteVeroeffentlichungsfrist then .ja
    else if bestandAmStichtag then .nein else .offen

theorem erste_frist_eingehalten :
    veroeffentlichungRechtzeitig true none ⟨2023, 2, 17⟩ = .ja := rfl
theorem erste_frist_verpasst :
    veroeffentlichungRechtzeitig true none ⟨2023, 2, 18⟩ = .nein := rfl
theorem neuer_dienst_offen :
    veroeffentlichungRechtzeitig false none ⟨2025, 6, 1⟩ = .offen := rfl
/-- Grenzfall: genau sechs Monate nach der letzten Veröffentlichung ist noch rechtzeitig. -/
theorem sechs_monate_genau :
    veroeffentlichungRechtzeitig true (some ⟨2024, 8, 17⟩) ⟨2025, 2, 17⟩ = .ja := rfl
theorem sechs_monate_ueberschritten :
    veroeffentlichungRechtzeitig true (some ⟨2024, 8, 17⟩) ⟨2025, 2, 18⟩ = .nein := rfl

/-! ## Benennung (Art. 33 Abs. 4) und Aufhebung (Art. 33 Abs. 5) -/

/-- Sachlage vor einer Benennung. -/
structure Benennungslage where
  /-- Von der Kommission zugrunde gelegte durchschnittliche monatliche Zahl aktiver Nutzer. -/
  nutzer : Nat
  /-- Der Anbieter hat seine Zahlen nach Art. 24 Abs. 2 veröffentlicht. -/
  zahlenVeroeffentlicht : Bool
deriving Repr

/-- Art. 33 Abs. 4: Die Kommission benennt Dienste, die den Schwellenwert erreichen. -/
def benennungGeboten (b : Benennungslage) : Bool := erreichtSchwelle b.nutzer

theorem benennung_ab_schwelle : benennungGeboten ⟨45000000, true⟩ = true := by
  simp [benennungGeboten, erreichtSchwelle, schwelle]

theorem keine_benennung_unter_schwelle : benennungGeboten ⟨44999999, true⟩ = false := by
  simp [benennungGeboten, erreichtSchwelle, schwelle]

/-- Art. 33 Abs. 4 UAbs. 2: Wer nicht veröffentlicht, entgeht der Benennung nicht. -/
theorem nichtveroeffentlichung_hindert_nicht (b : Benennungslage) :
    benennungGeboten { b with zahlenVeroeffentlicht := false } = benennungGeboten b := rfl

/-- Art. 33 Abs. 5: Aufhebung, wenn die letzten zwölf Monatswerte (chronologische Liste, jüngster
    Wert zuletzt) ununterbrochen unter dem Schwellenwert liegen. -/
def aufhebungGeboten (monatswerte : List Nat) : Bool :=
  let letzte := monatswerte.reverse.take 12
  letzte.length == 12 && letzte.all (fun n => !erreichtSchwelle n)

/-- Zwölf Monate mit 40 Millionen. -/
def zwoelfMonateDarunter : List Nat := List.replicate 12 40000000

theorem aufhebung_nach_einem_jahr : aufhebungGeboten zwoelfMonateDarunter = true := by
  simp [aufhebungGeboten, zwoelfMonateDarunter, erreichtSchwelle, schwelle]

/-- Elf Monate genügen nicht. -/
theorem keine_aufhebung_nach_elf_monaten :
    aufhebungGeboten (List.replicate 11 40000000) = false := by
  simp [aufhebungGeboten]

/-- Grenzfall: Ein Monat mit genau 45 Millionen unterbricht den Zeitraum. -/
theorem unterbrechung_durch_schwellenmonat :
    aufhebungGeboten (List.replicate 11 40000000 ++ [45000000]) = false := by
  simp [aufhebungGeboten, erreichtSchwelle, schwelle]

/-! ## Anwendungsbeginn und Abschnitt 5 (Art. 33 Abs. 1 und 6, Art. 92) -/

/-- Lesarten für den Tag, ab dem eine Viermonatsfrist Rechtsfolgen auslöst (siehe Dateikopf). -/
inductive Fristlesart where
  | abDatum
  | nachAblauf
deriving DecidableEq, Repr

/-- Erster Tag, an dem die Rechtsfolge eintritt. -/
def anwendungsbeginn (l : Fristlesart) (mitteilung : Datum) : Datum :=
  match l with
  | .abDatum => mitteilung.plusMonate 4
  | .nachAblauf => (mitteilung.plusMonate 4).folgetag

/-- Lesarten zum Verhältnis von Schwellenwert und Benennung in Art. 33 Abs. 1. -/
inductive Lesart33 where
  /-- Die Benennung trägt, bis sie aufgehoben ist. -/
  | benennung
  /-- Schwellenwert und Benennung müssen jeweils vorliegen. -/
  | kumulativ
deriving DecidableEq, Repr

/-- Benennungsbeschluss mit Mitteilungsdatum und gegebenenfalls mitgeteilter Aufhebung. -/
structure Benennung where
  mitteilung : Datum
  aufhebung : Option Datum := none
deriving Repr

/-- Gilt Abschnitt 5 (Art. 33 bis 43) am Tag `t`? Ohne Benennung nie. -/
def abschnitt5Anwendbar (l33 : Lesart33) (lf : Fristlesart) (b : Option Benennung)
    (nutzer : Nat) (t : Datum) : Bool :=
  match b with
  | none => false
  | some b =>
    (anwendungsbeginn lf b.mitteilung).amOderVor t &&
    (match b.aufhebung with
     | none => true
     | some a => t.vor (anwendungsbeginn lf a)) &&
    (match l33 with
     | .benennung => true
     | .kumulativ => erreichtSchwelle nutzer)

/-- Stufe am Tag `t`: Eine Online-Plattform oder Suchmaschine wird erst mit Anwendbarkeit von
    Abschnitt 5 zur sehr großen Stufe; andere Stufen bleiben unverändert. -/
def stufeAm (l33 : Lesart33) (lf : Fristlesart) (basis : Stufe) (b : Option Benennung)
    (nutzer : Nat) (t : Datum) : Stufe :=
  match basis with
  | .plattform => if abschnitt5Anwendbar l33 lf b nutzer t then .sehrGrossePlattform else .plattform
  | .suchmaschine =>
    if abschnitt5Anwendbar l33 lf b nutzer t then .sehrGrosseSuchmaschine else .suchmaschine
  | s => s

/-- Ohne Benennung gilt Abschnitt 5 nie, gleich wie viele Nutzer der Dienst hat. -/
theorem ohne_benennung_nie (l33 : Lesart33) (lf : Fristlesart) (n : Nat) (t : Datum) :
    abschnitt5Anwendbar l33 lf none n t = false := rfl

/-- Eine Plattform mit 100 Millionen Nutzern bleibt ohne Benennung eine gewöhnliche Plattform. -/
theorem grosse_plattform_ohne_benennung (l33 : Lesart33) (lf : Fristlesart) (t : Datum) :
    stufeAm l33 lf .plattform none 100000000 t = .plattform := rfl

/-- Die kumulative Lesart ist strenger als die Benennungslesart. -/
theorem kumulativ_impliziert_benennung (lf : Fristlesart) (b : Option Benennung) (n : Nat)
    (t : Datum) (h : abschnitt5Anwendbar .kumulativ lf b n t = true) :
    abschnitt5Anwendbar .benennung lf b n t = true := by
  cases b with
  | none => simp [abschnitt5Anwendbar] at h
  | some b => simp_all [abschnitt5Anwendbar]

/-- Beispiel: Mitteilung der Benennung am 25. 4. 2023. -/
def benennungApril2023 : Benennung := ⟨⟨2023, 4, 25⟩, none⟩

theorem vor_ablauf_nicht (l33 : Lesart33) (lf : Fristlesart) :
    abschnitt5Anwendbar l33 lf (some benennungApril2023) 50000000 ⟨2023, 8, 24⟩ = false := by
  cases l33 <;> cases lf <;> rfl

/-- Grenzfall 25. 8. 2023: Nach der Lesart „ab dem Datum“ gilt Abschnitt 5 schon, nach der Lesart
    „nach Ablauf“ noch nicht. -/
theorem grenztag_abDatum :
    abschnitt5Anwendbar .benennung .abDatum (some benennungApril2023) 50000000 ⟨2023, 8, 25⟩ =
      true := rfl
theorem grenztag_nachAblauf :
    abschnitt5Anwendbar .benennung .nachAblauf (some benennungApril2023) 50000000 ⟨2023, 8, 25⟩ =
      false := rfl

theorem tag_danach_beide (lf : Fristlesart) :
    abschnitt5Anwendbar .benennung lf (some benennungApril2023) 50000000 ⟨2023, 8, 26⟩ = true := by
  cases lf <;> rfl

/-- Lesarten zu Art. 33 Abs. 1: Fällt die Nutzerzahl nach der Benennung unter den Schwellenwert,
    gilt Abschnitt 5 nur nach der Benennungslesart weiter. -/
theorem nach_benennung_unter_schwelle_benennung :
    abschnitt5Anwendbar .benennung .abDatum (some benennungApril2023) 44999999 ⟨2024, 1, 1⟩ =
      true := rfl
theorem nach_benennung_unter_schwelle_kumulativ :
    abschnitt5Anwendbar .kumulativ .abDatum (some benennungApril2023) 44999999 ⟨2024, 1, 1⟩ =
      false := rfl

/-- Aufhebung, mitgeteilt am 1. 3. 2025: Abschnitt 5 gilt bis zum 30. 6. 2025 weiter. -/
def benennungAufgehoben : Benennung := ⟨⟨2023, 4, 25⟩, some ⟨2025, 3, 1⟩⟩

theorem nach_aufhebung_noch_vier_monate :
    abschnitt5Anwendbar .benennung .abDatum (some benennungAufgehoben) 30000000 ⟨2025, 6, 30⟩ =
      true := rfl
theorem nach_aufhebung_ende :
    abschnitt5Anwendbar .benennung .abDatum (some benennungAufgehoben) 30000000 ⟨2025, 7, 1⟩ =
      false := rfl
/-- Grenzfall: nach der Lesart „nach Ablauf“ gilt der 1. 7. 2025 noch als Anwendungstag. -/
theorem nach_aufhebung_grenztag_nachAblauf :
    abschnitt5Anwendbar .benennung .nachAblauf (some benennungAufgehoben) 30000000 ⟨2025, 7, 1⟩ =
      true := rfl

theorem stufe_nach_benennung :
    stufeAm .benennung .abDatum .plattform (some benennungApril2023) 50000000 ⟨2023, 9, 1⟩ =
      .sehrGrossePlattform := rfl

theorem suchmaschine_nach_benennung :
    stufeAm .benennung .abDatum .suchmaschine (some benennungApril2023) 50000000 ⟨2023, 9, 1⟩ =
      .sehrGrosseSuchmaschine := rfl

/-- Ein Hostingdienst ohne Plattformfunktion wird durch Benennung nicht sehr groß. -/
theorem hosting_bleibt_hosting (l33 : Lesart33) (lf : Fristlesart) (b : Option Benennung)
    (n : Nat) (t : Datum) : stufeAm l33 lf .hosting b n t = .hosting := rfl

/-- `stufeAm` hebt höchstens an: Das Ergebnis liegt in der Halbordnung über der Basisstufe. -/
theorem stufeAm_ueber_basis (l33 : Lesart33) (lf : Fristlesart) (s : Stufe)
    (b : Option Benennung) (n : Nat) (t : Datum) : Stufe.unter s (stufeAm l33 lf s b n t) = true := by
  cases s <;> simp only [stufeAm] <;> (try split) <;> rfl

end EuLawLean.DSA
