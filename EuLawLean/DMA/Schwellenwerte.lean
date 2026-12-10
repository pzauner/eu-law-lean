import EuLawLean.DMA.Grundbegriffe

/-!
# Torwächter-Kriterien und Vermutungsschwellen (Art. 3 Abs. 1 und 2 DMA)

Fassung: Amtsblattfassung, ABl. L 265 vom 12. 10. 2022 (`32022R1925`), bis 10. 12. 2026 nicht
geändert; Einzelheiten zu Berichtigungen in `EuLawLean.DMA.Grundbegriffe`.

Modelliert:
* Abs. 1: die drei qualitativen Anforderungen (Buchst. a bis c) als Aufzählung.
* Abs. 2 Buchst. a: Jahresumsatz in der Union von mindestens 7,5 Mrd. EUR in jedem der
  vergangenen drei Geschäftsjahre oder durchschnittliche Marktkapitalisierung bzw.
  entsprechender Marktwert von mindestens 75 Mrd. EUR im vergangenen Geschäftsjahr, jeweils mit
  Bereitstellung desselben zentralen Plattformdienstes in mindestens drei Mitgliedstaaten
  (zwei Lesarten, siehe unten).
* Abs. 2 Buchst. b: ein zentraler Plattformdienst mit mindestens 45 Millionen monatlich aktiven
  Endnutzern und mindestens 10 000 jährlich aktiven gewerblichen Nutzern im vergangenen
  Geschäftsjahr.
* Abs. 2 Buchst. c: die Schwellen nach Buchst. b in jedem der vergangenen drei Geschäftsjahre.

Sätze: Grenzfälle genau an der Schwelle und einen Cent bzw. einen Nutzer darunter; drei Jahre
statt zwei; Monotonie (mehr Umsatz, Marktwert, Nutzer oder Mitgliedstaaten beseitigt die
Vermutung nicht); Buchst. c schließt Buchst. b ein.

Lesarten zu Abs. 2 Buchst. a: Der Halbsatz „und es in mindestens drei Mitgliedstaaten denselben
zentralen Plattformdienst bereitstellt“ steht nach der Marktwert-Alternative. Lesart I bezieht
ihn auf beide Alternativen; dafür spricht ErwG 17 („wenn es in mindestens drei Mitgliedstaaten
einen zentralen Plattformdienst bereitstellt und entweder …“). Lesart II bezieht ihn nur auf die
Marktwert-Alternative. Beide Lesarten sind modelliert; Lesart I ist die engere.

Nicht modelliert: die Ermittlung der Nutzerzahlen nach dem Anhang (eindeutige Nutzer,
Durchschnitt über den überwiegenden Teil des Geschäftsjahres, Ausreißer) und nach delegierten
Rechtsakten (Art. 3 Abs. 6 und 7); die Zahlen werden als Ergebnis dieser Ermittlung übergeben.
Ebenso die Berechnung des Umsatzes nach Art. 5 Abs. 1 der Verordnung (EG) Nr. 139/2004
(Art. 2 Nr. 30) und die Bewertung des „entsprechenden Marktwerts“ nicht börsennotierter
Unternehmen. Ob die Anforderungen nach Abs. 1 *ohne* Vermutung erfüllt sind, ist eine Wertung
der Kommission (Abs. 8, siehe `EuLawLean.DMA.Benennung`).
-/

namespace EuLawLean.DMA

open EuLawLean

def art3_1 : Zitat := zitat "32022R1925" "Art. 3 Abs. 1"
  "Ein Unternehmen wird als Torwächter benannt, wenn es"

def art3_1_a : Zitat := zitat "32022R1925" "Art. 3 Abs. 1 Buchst. a"
  "erheblichen Einfluss auf den Binnenmarkt hat,"

def art3_1_b : Zitat := zitat "32022R1925" "Art. 3 Abs. 1 Buchst. b"
  "einen zentralen Plattformdienst bereitstellt, der gewerblichen Nutzern als wichtiges \
  Zugangstor zu Endnutzern dient, und"

def art3_1_c : Zitat := zitat "32022R1925" "Art. 3 Abs. 1 Buchst. c"
  "hinsichtlich seiner Tätigkeiten eine gefestigte und dauerhafte Position innehat oder \
  absehbar ist, dass es eine solche Position in naher Zukunft erlangen wird."

def art3_2 : Zitat := zitat "32022R1925" "Art. 3 Abs. 2"
  "Es wird davon ausgegangen, dass ein Unternehmen die jeweiligen Anforderungen des Absatzes 1 \
  erfüllt, wenn es"

def art3_2_a : Zitat := zitat "32022R1925" "Art. 3 Abs. 2 Buchst. a"
  "in Bezug auf Absatz 1 Buchstabe a in jedem der vergangenen drei Geschäftsjahre in der Union \
  einen Jahresumsatz von mindestens 7,5 Mrd. EUR erzielt hat oder wenn seine durchschnittliche \
  Marktkapitalisierung oder sein entsprechender Marktwert im vergangenen Geschäftsjahr mindestens \
  75 Mrd. EUR betrug und es in mindestens drei Mitgliedstaaten denselben zentralen \
  Plattformdienst bereitstellt;"

def art3_2_b : Zitat := zitat "32022R1925" "Art. 3 Abs. 2 Buchst. b"
  "in Bezug auf Absatz 1 Buchstabe b einen zentralen Plattformdienst bereitstellt, der im \
  vergangenen Geschäftsjahr mindestens 45 Millionen in der Union niedergelassene oder aufhältige \
  monatlich aktive Endnutzer und mindestens 10 000 in der Union niedergelassene jährlich aktive \
  gewerbliche Nutzer hatte, wobei die Ermittlung und Berechnung gemäß der Methode und den \
  Indikatoren im Anhang erfolgt;"

def art3_2_c : Zitat := zitat "32022R1925" "Art. 3 Abs. 2 Buchst. c"
  "in Bezug auf Absatz 1 Buchstabe c die unter Buchstabe b des vorliegenden Absatzes genannten \
  Schwellenwerte in jedem der vergangenen drei Geschäftsjahre erreicht hat."

def erwg17 : Zitat := zitat "32022R1925" "ErwG 17"
  "Deshalb sollte davon ausgegangen werden, dass ein Unternehmen, das einen zentralen \
  Plattformdienst bereitstellt, erheblichen Einfluss auf den Binnenmarkt hat, wenn es in \
  mindestens drei Mitgliedstaaten einen zentralen Plattformdienst bereitstellt und entweder der \
  Umsatz seiner Unternehmensgruppe in der Union mindestens einem bestimmten hohen Schwellenwert \
  entspricht oder die Marktkapitalisierung der Gruppe mindestens einem bestimmten hohen absoluten \
  Wert entspricht."

/-- Die qualitativen Anforderungen des Art. 3 Abs. 1. -/
inductive Anforderung where
  /-- Buchst. a: erheblicher Einfluss auf den Binnenmarkt -/
  | erheblicherEinfluss
  /-- Buchst. b: wichtiges Zugangstor -/
  | zugangstor
  /-- Buchst. c: gefestigte und dauerhafte Position -/
  | gefestigtePosition
deriving DecidableEq, Repr

/-! ## Daten -/

/-- Werte für die drei vergangenen Geschäftsjahre: `j1` ist das vergangene Geschäftsjahr,
    `j2` das davor, `j3` das drittletzte. -/
structure DreiJahre where
  j3 : Nat
  j2 : Nat
  j1 : Nat
deriving Repr

/-- Der Wert erreicht in jedem der drei Jahre mindestens `s`. -/
def DreiJahre.jedes (w : DreiJahre) (s : Nat) : Prop := s ≤ w.j3 ∧ s ≤ w.j2 ∧ s ≤ w.j1

instance (w : DreiJahre) (s : Nat) : Decidable (w.jedes s) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- Jahr für Jahr mindestens so große Werte. -/
def DreiJahre.le (a b : DreiJahre) : Prop := a.j3 ≤ b.j3 ∧ a.j2 ≤ b.j2 ∧ a.j1 ≤ b.j1

/-- Alle drei Jahre mit demselben Wert. -/
def DreiJahre.konstant (n : Nat) : DreiJahre := ⟨n, n, n⟩

/-- Ein vom Unternehmen bereitgestellter zentraler Plattformdienst. -/
structure Dienst where
  art : Plattformdienst
  /-- Mitgliedstaaten, in denen der Dienst bereitgestellt wird. -/
  mitgliedstaaten : List Mitgliedstaat
  /-- In der Union niedergelassene oder aufhältige monatlich aktive Endnutzer (nach dem Anhang). -/
  endnutzer : DreiJahre
  /-- In der Union niedergelassene jährlich aktive gewerbliche Nutzer (nach dem Anhang). -/
  gewerblicheNutzer : DreiJahre
deriving Repr

/-- Kennzahlen eines Unternehmens (einschließlich verbundener Unternehmen, Art. 2 Nr. 27). -/
structure Unternehmen where
  /-- Jahresumsatz in der Union in Cent. -/
  unionsumsatz : DreiJahre
  /-- Durchschnittliche Marktkapitalisierung oder entsprechender Marktwert im vergangenen
      Geschäftsjahr in Cent. -/
  marktwert : Cent
  /-- Die zentralen Plattformdienste des Unternehmens. -/
  dienste : List Dienst
deriving Repr

/-! ## Schwellenwerte -/

/-- 7,5 Mrd. EUR in Cent. -/
def umsatzschwelle : Cent := euro 7_500_000_000
/-- 75 Mrd. EUR in Cent. -/
def marktwertschwelle : Cent := euro 75_000_000_000
def endnutzerschwelle : Nat := 45_000_000
def gewerblicheNutzerschwelle : Nat := 10_000
def mitgliedstaatenschwelle : Nat := 3

theorem umsatzschwelle_cent : umsatzschwelle = 750_000_000_000 := rfl
theorem marktwertschwelle_cent : marktwertschwelle = 7_500_000_000_000 := rfl
/-- Die Marktwertschwelle ist das Zehnfache der Umsatzschwelle. -/
theorem marktwert_zehnfach : marktwertschwelle = 10 * umsatzschwelle := rfl

/-! ## Vermutungen -/

/-- Lesarten zu Art. 3 Abs. 2 Buchst. a (siehe Dateikopf). -/
inductive LesartA where
  /-- Lesart I: drei Mitgliedstaaten für beide Alternativen (gestützt auf ErwG 17). -/
  | dreiStaatenFuerBeide
  /-- Lesart II: drei Mitgliedstaaten nur für die Marktwert-Alternative. -/
  | dreiStaatenNurMarktwert
deriving DecidableEq, Repr

def umsatzkriterium (u : Unternehmen) : Prop := u.unionsumsatz.jedes umsatzschwelle

def marktwertkriterium (u : Unternehmen) : Prop := marktwertschwelle ≤ u.marktwert

/-- Art. 2 Nr. 2: Der Dienst `d` des Unternehmens `u` ist ein zentraler Plattformdienst; ein
    Online-Werbedienst nur neben einem Dienst nach Buchst. a bis i. -/
def istZentral (u : Unternehmen) (d : Dienst) : Prop :=
  Plattformdienst.zentral (u.dienste.map Dienst.art) d.art = true

instance (u : Unternehmen) (d : Dienst) : Decidable (istZentral u d) :=
  inferInstanceAs (Decidable (_ = true))

/-- Ein und derselbe zentrale Plattformdienst wird in mindestens drei Mitgliedstaaten
    bereitgestellt. -/
def dreiStaaten (u : Unternehmen) : Prop :=
  ∃ d ∈ u.dienste, istZentral u d ∧
    mitgliedstaatenschwelle ≤ anzahlMitgliedstaaten d.mitgliedstaaten

/-- Art. 3 Abs. 2 Buchst. a: Vermutung für Abs. 1 Buchst. a. -/
def vermutungA : LesartA → Unternehmen → Prop
  | .dreiStaatenFuerBeide, u => (umsatzkriterium u ∨ marktwertkriterium u) ∧ dreiStaaten u
  | .dreiStaatenNurMarktwert, u => umsatzkriterium u ∨ (marktwertkriterium u ∧ dreiStaaten u)

/-- Nutzerschwellen nach Buchst. b in einem Jahr. -/
def nutzerschwellen (endnutzer gewerbliche : Nat) : Prop :=
  endnutzerschwelle ≤ endnutzer ∧ gewerblicheNutzerschwelle ≤ gewerbliche

/-- Art. 3 Abs. 2 Buchst. b: der Dienst erreicht im vergangenen Geschäftsjahr beide
    Nutzerschwellen. -/
def vermutungB (d : Dienst) : Prop := nutzerschwellen d.endnutzer.j1 d.gewerblicheNutzer.j1

/-- Art. 3 Abs. 2 Buchst. c: der Dienst erreicht die Schwellen nach Buchst. b in jedem der
    vergangenen drei Geschäftsjahre. -/
def vermutungC (d : Dienst) : Prop :=
  nutzerschwellen d.endnutzer.j3 d.gewerblicheNutzer.j3 ∧
  nutzerschwellen d.endnutzer.j2 d.gewerblicheNutzer.j2 ∧
  nutzerschwellen d.endnutzer.j1 d.gewerblicheNutzer.j1

/-- Alle in Art. 3 Abs. 2 genannten Schwellenwerte sind erreicht (Voraussetzung für die
    Mitteilung nach Abs. 3 und die Benennung nach Abs. 4): Buchst. a für das Unternehmen und
    Buchst. b und c für einen seiner zentralen Plattformdienste. -/
def alleSchwellen (l : LesartA) (u : Unternehmen) : Prop :=
  vermutungA l u ∧ ∃ d ∈ u.dienste, istZentral u d ∧ vermutungB d ∧ vermutungC d

instance (u : Unternehmen) : Decidable (umsatzkriterium u) :=
  inferInstanceAs (Decidable (u.unionsumsatz.jedes _))
instance (u : Unternehmen) : Decidable (marktwertkriterium u) :=
  inferInstanceAs (Decidable (_ ≤ _))
instance (u : Unternehmen) : Decidable (dreiStaaten u) :=
  inferInstanceAs (Decidable (∃ d ∈ u.dienste, _))
instance (l : LesartA) (u : Unternehmen) : Decidable (vermutungA l u) := by
  cases l <;> unfold vermutungA <;> infer_instance
instance (e g : Nat) : Decidable (nutzerschwellen e g) := inferInstanceAs (Decidable (_ ∧ _))
instance (d : Dienst) : Decidable (vermutungB d) := inferInstanceAs (Decidable (nutzerschwellen _ _))
instance (d : Dienst) : Decidable (vermutungC d) := inferInstanceAs (Decidable (_ ∧ _ ∧ _))
instance (l : LesartA) (u : Unternehmen) : Decidable (alleSchwellen l u) :=
  inferInstanceAs (Decidable (_ ∧ ∃ d ∈ u.dienste, _))

/-! ## Allgemeine Sätze -/

/-- Lesart I ist enger als Lesart II. -/
theorem lesartI_impliziert_lesartII (u : Unternehmen) :
    vermutungA .dreiStaatenFuerBeide u → vermutungA .dreiStaatenNurMarktwert u := by
  simp only [vermutungA]
  intro ⟨h, h3⟩
  cases h with
  | inl hu => exact Or.inl hu
  | inr hm => exact Or.inr ⟨hm, h3⟩

/-- Buchst. c schließt Buchst. b ein: das vergangene Geschäftsjahr ist eines der drei. -/
theorem c_impliziert_b (d : Dienst) : vermutungC d → vermutungB d := fun h => h.2.2

/-- Zwei Jahre genügen nicht: Verfehlt der Dienst im drittletzten Geschäftsjahr die
    Endnutzerschwelle, scheidet Buchst. c aus, gleich wie groß die Zahlen danach sind. -/
theorem drittletztes_jahr_entscheidet (d : Dienst) (h : d.endnutzer.j3 < endnutzerschwelle) :
    ¬ vermutungC d := by
  intro hc
  have := hc.1.1
  omega

/-- Ebenso für den Umsatz: ein Jahr unter 7,5 Mrd. EUR schließt die Umsatz-Alternative aus. -/
theorem umsatz_ein_jahr_darunter (u : Unternehmen) (h : u.unionsumsatz.j3 < umsatzschwelle) :
    ¬ umsatzkriterium u := by
  intro hu
  have := hu.1
  omega

/-! ## Monotonie -/

/-- `d'` ist ein Dienst derselben Art mit mindestens den Mitgliedstaaten und Nutzerzahlen von
    `d`. -/
def Dienst.le (d d' : Dienst) : Prop :=
  d.art = d'.art ∧ (∀ m, m ∈ d.mitgliedstaaten → m ∈ d'.mitgliedstaaten) ∧
  d.endnutzer.le d'.endnutzer ∧ d.gewerblicheNutzer.le d'.gewerblicheNutzer

/-- `u'` hat mindestens Umsatz und Marktwert von `u`, und zu jedem Dienst von `u` einen Dienst
    mit mindestens denselben Mitgliedstaaten und Nutzerzahlen. -/
def Unternehmen.le (u u' : Unternehmen) : Prop :=
  u.unionsumsatz.le u'.unionsumsatz ∧ u.marktwert ≤ u'.marktwert ∧
  ∀ d ∈ u.dienste, ∃ d' ∈ u'.dienste, d.le d'

theorem nutzerschwellen_mono {e g e' g' : Nat} (he : e ≤ e') (hg : g ≤ g')
    (h : nutzerschwellen e g) : nutzerschwellen e' g' :=
  ⟨Nat.le_trans h.1 he, Nat.le_trans h.2 hg⟩

theorem vermutungB_mono {d d' : Dienst} (h : d.le d') : vermutungB d → vermutungB d' :=
  nutzerschwellen_mono h.2.2.1.2.2 h.2.2.2.2.2

theorem vermutungC_mono {d d' : Dienst} (h : d.le d') : vermutungC d → vermutungC d' :=
  fun ⟨h3, h2, h1⟩ =>
    ⟨nutzerschwellen_mono h.2.2.1.1 h.2.2.2.1 h3,
     nutzerschwellen_mono h.2.2.1.2.1 h.2.2.2.2.1 h2,
     nutzerschwellen_mono h.2.2.1.2.2 h.2.2.2.2.2 h1⟩

/-- Ein zentraler Plattformdienst bleibt zentral, wenn das Unternehmen zu jedem Dienst einen
    gleichartigen behält (auch die Bedingung für Online-Werbedienste bleibt erfüllt). -/
theorem istZentral_mono {u u' : Unternehmen} (h : u.le u') {d : Dienst} (hd : d ∈ u.dienste)
    (hz : istZentral u d) : ∃ d' ∈ u'.dienste, d.le d' ∧ istZentral u' d' := by
  obtain ⟨d', hd', hle⟩ := h.2.2 d hd
  refine ⟨d', hd', hle, ?_⟩
  unfold istZentral at *
  rw [Plattformdienst.zentral_iff] at *
  obtain ⟨_, hw⟩ := hz
  refine ⟨List.mem_map.mpr ⟨d', hd', rfl⟩, ?_⟩
  rw [← hle.1]
  rcases hw with hw | ⟨e, he, hne⟩
  · exact Or.inl hw
  · right
    obtain ⟨e0, he0, rfl⟩ := List.mem_map.mp he
    obtain ⟨e', he', hle'⟩ := h.2.2 e0 he0
    exact ⟨e'.art, List.mem_map.mpr ⟨e', he', rfl⟩, hle'.1 ▸ hne⟩

theorem umsatzkriterium_mono {u u' : Unternehmen} (h : u.le u') :
    umsatzkriterium u → umsatzkriterium u' := by
  intro ⟨h3, h2, h1⟩
  have ⟨k3, k2, k1⟩ := h.1
  exact ⟨Nat.le_trans h3 k3, Nat.le_trans h2 k2, Nat.le_trans h1 k1⟩

theorem marktwertkriterium_mono {u u' : Unternehmen} (h : u.le u') :
    marktwertkriterium u → marktwertkriterium u' :=
  fun hm => Nat.le_trans hm h.2.1

theorem dreiStaaten_mono {u u' : Unternehmen} (h : u.le u') : dreiStaaten u → dreiStaaten u' := by
  intro ⟨d, hd, hz, h3⟩
  have ⟨d', hd', hle, hz'⟩ := istZentral_mono h hd hz
  exact ⟨d', hd', hz', Nat.le_trans h3 (anzahl_mono hle.2.1)⟩

theorem vermutungA_mono (l : LesartA) {u u' : Unternehmen} (h : u.le u') :
    vermutungA l u → vermutungA l u' := by
  cases l with
  | dreiStaatenFuerBeide =>
    intro ⟨hum, h3⟩
    refine ⟨?_, dreiStaaten_mono h h3⟩
    cases hum with
    | inl hu => exact Or.inl (umsatzkriterium_mono h hu)
    | inr hm => exact Or.inr (marktwertkriterium_mono h hm)
  | dreiStaatenNurMarktwert =>
    intro hum
    cases hum with
    | inl hu => exact Or.inl (umsatzkriterium_mono h hu)
    | inr hm => exact Or.inr ⟨marktwertkriterium_mono h hm.1, dreiStaaten_mono h hm.2⟩

/-- Monotonie: Mehr Umsatz, Marktwert, Mitgliedstaaten oder Nutzer beseitigen die Vermutung
    nach Art. 3 Abs. 2 nicht. -/
theorem alleSchwellen_mono (l : LesartA) {u u' : Unternehmen} (h : u.le u') :
    alleSchwellen l u → alleSchwellen l u' := by
  intro ⟨ha, d, hd, hz, hb, hc⟩
  have ⟨d', hd', hle, hz'⟩ := istZentral_mono h hd hz
  exact ⟨vermutungA_mono l h ha, d', hd', hz', vermutungB_mono hle hb, vermutungC_mono hle hc⟩

/-! ## Beispiele und Grenzfälle

Die Beispielunternehmen sind erfunden. -/

namespace Beispiel

/-- Ein Dienst in Deutschland, Frankreich und Italien mit genau 45 Millionen Endnutzern und
    genau 10 000 gewerblichen Nutzern in jedem Jahr. -/
def dienstGenau : Dienst where
  art := .onlineVermittlungsdienst
  mitgliedstaaten := [.DE, .FR, .IT]
  endnutzer := .konstant 45_000_000
  gewerblicheNutzer := .konstant 10_000

/-- Genau an der Schwelle: 7,5 Mrd. EUR Unionsumsatz in jedem Jahr, kein Marktwert. -/
def genauAnDerSchwelle : Unternehmen where
  unionsumsatz := .konstant (euro 7_500_000_000)
  marktwert := 0
  dienste := [dienstGenau]

theorem dienstGenau_drei_staaten : anzahlMitgliedstaaten dienstGenau.mitgliedstaaten = 3 := by
  decide

theorem genau_an_der_schwelle (l : LesartA) : alleSchwellen l genauAnDerSchwelle := by
  have h3 := dienstGenau_drei_staaten
  have hu : umsatzkriterium genauAnDerSchwelle := by
    simp only [umsatzkriterium, DreiJahre.jedes, genauAnDerSchwelle, DreiJahre.konstant,
      umsatzschwelle]
    omega
  have hd : vermutungC dienstGenau := by
    simp only [vermutungC, nutzerschwellen, dienstGenau, DreiJahre.konstant, endnutzerschwelle,
      gewerblicheNutzerschwelle]
    omega
  have hz : istZentral genauAnDerSchwelle dienstGenau := rfl
  refine ⟨?_, dienstGenau, by simp [genauAnDerSchwelle], hz, c_impliziert_b _ hd, hd⟩
  have hs : dreiStaaten genauAnDerSchwelle :=
    ⟨dienstGenau, by simp [genauAnDerSchwelle], hz, by simp [mitgliedstaatenschwelle, h3]⟩
  cases l with
  | dreiStaatenFuerBeide => exact ⟨Or.inl hu, hs⟩
  | dreiStaatenNurMarktwert => exact Or.inl hu

/-- Einen Cent darunter im drittletzten Geschäftsjahr: Die Umsatz-Alternative entfällt; ohne
    Marktwert entfällt Buchst. a in beiden Lesarten. -/
def einCentDarunter : Unternehmen :=
  { genauAnDerSchwelle with
    unionsumsatz := ⟨euro 7_500_000_000 - 1, euro 7_500_000_000, euro 7_500_000_000⟩ }

theorem ein_cent_darunter (l : LesartA) : ¬ vermutungA l einCentDarunter := by
  have hu : ¬ umsatzkriterium einCentDarunter :=
    umsatz_ein_jahr_darunter _ (by simp [einCentDarunter, umsatzschwelle, euro])
  have hm : ¬ marktwertkriterium einCentDarunter := by
    simp [marktwertkriterium, einCentDarunter, genauAnDerSchwelle, marktwertschwelle, euro]
  cases l with
  | dreiStaatenFuerBeide => exact fun h => h.1.elim hu hm
  | dreiStaatenNurMarktwert => exact fun h => h.elim hu (fun h' => hm h'.1)

/-- Marktwert genau 75 Mrd. EUR, kein nennenswerter Umsatz: Buchst. a ist erfüllt. -/
def marktwertGenau : Unternehmen :=
  { genauAnDerSchwelle with unionsumsatz := .konstant 0, marktwert := euro 75_000_000_000 }

theorem marktwert_genau (l : LesartA) : vermutungA l marktwertGenau := by
  have hm : marktwertkriterium marktwertGenau := Nat.le_refl _
  have hs : dreiStaaten marktwertGenau :=
    ⟨dienstGenau, by simp [marktwertGenau, genauAnDerSchwelle], rfl,
     by simp [mitgliedstaatenschwelle, dienstGenau_drei_staaten]⟩
  cases l with
  | dreiStaatenFuerBeide => exact ⟨Or.inr hm, hs⟩
  | dreiStaatenNurMarktwert => exact Or.inr ⟨hm, hs⟩

/-- Marktwert einen Cent unter 75 Mrd. EUR: Buchst. a entfällt. -/
theorem marktwert_ein_cent_darunter (l : LesartA) :
    ¬ vermutungA l { marktwertGenau with marktwert := euro 75_000_000_000 - 1 } := by
  have hu : ¬ umsatzkriterium { marktwertGenau with marktwert := euro 75_000_000_000 - 1 } := by
    simp [umsatzkriterium, DreiJahre.jedes, marktwertGenau, DreiJahre.konstant, umsatzschwelle,
      euro]
  have hm : ¬ marktwertkriterium { marktwertGenau with marktwert := euro 75_000_000_000 - 1 } := by
    simp [marktwertkriterium, marktwertschwelle, euro]
  cases l with
  | dreiStaatenFuerBeide => exact fun h => h.1.elim hu hm
  | dreiStaatenNurMarktwert => exact fun h => h.elim hu (fun h' => hm h'.1)

/-- Genau 45 Millionen Endnutzer und 10 000 gewerbliche Nutzer erfüllen Buchst. b. -/
theorem nutzer_genau : vermutungB dienstGenau := by
  simp only [vermutungB, nutzerschwellen, dienstGenau, DreiJahre.konstant, endnutzerschwelle,
    gewerblicheNutzerschwelle]
  omega

/-- Ein Endnutzer weniger: Buchst. b entfällt. -/
theorem endnutzer_einer_weniger :
    ¬ vermutungB { dienstGenau with endnutzer := .konstant 44_999_999 } := by
  simp [vermutungB, nutzerschwellen, DreiJahre.konstant, endnutzerschwelle]

/-- Ein gewerblicher Nutzer weniger: Buchst. b entfällt. -/
theorem gewerbliche_einer_weniger :
    ¬ vermutungB { dienstGenau with gewerblicheNutzer := .konstant 9_999 } := by
  simp [vermutungB, nutzerschwellen, DreiJahre.konstant, gewerblicheNutzerschwelle]

/-- Drei Jahre statt zwei: Der Dienst wächst erst im vorletzten Jahr über die Schwelle.
    Buchst. b ist erfüllt, Buchst. c nicht. -/
def zweiJahre : Dienst :=
  { dienstGenau with endnutzer := ⟨30_000_000, 50_000_000, 60_000_000⟩ }

theorem zwei_jahre_b : vermutungB zweiJahre := by
  simp only [vermutungB, nutzerschwellen, zweiJahre, dienstGenau, DreiJahre.konstant,
    endnutzerschwelle, gewerblicheNutzerschwelle]
  omega

theorem zwei_jahre_nicht_c : ¬ vermutungC zweiJahre :=
  drittletztes_jahr_entscheidet _ (by simp [zweiJahre, endnutzerschwelle])

/-- Doppelnennungen zählen nicht: ein Dienst nur in Deutschland und Frankreich. -/
def zweiStaaten : Unternehmen :=
  { genauAnDerSchwelle with
    dienste := [{ dienstGenau with mitgliedstaaten := [.DE, .FR, .DE] }] }

theorem zwei_staaten_anzahl : anzahlMitgliedstaaten [.DE, .FR, .DE] = 2 := by decide

/-- Die Lesarten unterscheiden sich: Umsatzschwelle erreicht, aber nur zwei Mitgliedstaaten.
    Nach Lesart I ist Buchst. a nicht erfüllt, nach Lesart II schon. -/
theorem lesarten_unterscheiden_sich :
    ¬ vermutungA .dreiStaatenFuerBeide zweiStaaten ∧
    vermutungA .dreiStaatenNurMarktwert zweiStaaten := by
  have hu : umsatzkriterium zweiStaaten := by
    simp only [umsatzkriterium, DreiJahre.jedes, zweiStaaten, genauAnDerSchwelle,
      DreiJahre.konstant, umsatzschwelle]
    omega
  have hs : ¬ dreiStaaten zweiStaaten := by
    simp [dreiStaaten, zweiStaaten, mitgliedstaatenschwelle, zwei_staaten_anzahl]
  exact ⟨fun h => hs h.2, Or.inl hu⟩

/-- Monotonie am Beispiel: doppelter Umsatz und mehr Nutzer lassen die Vermutung bestehen. -/
theorem groesser_bleibt (l : LesartA) :
    alleSchwellen l
      { genauAnDerSchwelle with
        unionsumsatz := .konstant (euro 15_000_000_000)
        dienste := [{ dienstGenau with endnutzer := .konstant 90_000_000 }] } := by
  refine alleSchwellen_mono l ?_ (genau_an_der_schwelle l)
  refine ⟨?_, Nat.le_refl _, ?_⟩
  · simp only [DreiJahre.le, genauAnDerSchwelle, DreiJahre.konstant, euro]; omega
  · intro d hd
    simp only [genauAnDerSchwelle, List.mem_singleton] at hd
    subst hd
    refine ⟨_, List.mem_singleton.mpr rfl, rfl, fun m hm => hm, ?_, ?_⟩ <;>
      simp only [DreiJahre.le, dienstGenau, DreiJahre.konstant] <;> omega

/-- Art. 2 Nr. 2 Buchst. j: Ein Unternehmen, das nur einen Online-Werbedienst bereitstellt, hat
    keinen zentralen Plattformdienst und erreicht die Schwellen nicht, gleich wie groß es ist. -/
theorem nur_werbedienst (l : LesartA) :
    ¬ alleSchwellen l
      { genauAnDerSchwelle with dienste := [{ dienstGenau with art := .onlineWerbedienst }] } := by
  intro ⟨_, d, hd, hz, _⟩
  simp only [List.mem_singleton] at hd
  subst hd
  exact absurd hz (by decide)

end Beispiel

end EuLawLean.DMA
