import EuLawLean.DMA.Pflichten

/-!
# Geldbußen, Zwangsgelder und systematische Nichteinhaltung (Art. 30, 31, 18 Abs. 3 DMA)

Fassung: Amtsblattfassung, ABl. L 265 vom 12. 10. 2022 (`32022R1925`), bis 10. 12. 2026 nicht
geändert; Einzelheiten zu Berichtigungen in `EuLawLean.DMA.Grundbegriffe`.

Modelliert:
* Art. 30 Abs. 1: Geldbußen bis 10 % des im vorausgegangenen Geschäftsjahr weltweit erzielten
  Gesamtumsatzes für die Zuwiderhandlungen nach Buchst. a bis e.
* Art. 30 Abs. 2: bis 20 % im Wiederholungsfall (identische oder ähnliche Zuwiderhandlung gegen
  Art. 5, 6 oder 7, derselbe zentrale Plattformdienst, Nichteinhaltungsbeschluss in den
  vorangegangenen acht Jahren).
* Art. 30 Abs. 3: bis 1 % für die Verfahrensverstöße nach Buchst. a bis k.
* Art. 31 Abs. 1: tägliche Zwangsgelder bis 5 % des durchschnittlichen Tagesumsatzes.
* Art. 18 Abs. 3: Vermutung systematischer Nichteinhaltung bei mindestens drei
  Nichteinhaltungsbeschlüssen in acht Jahren (zwei Lesarten).

Rechnen mit Prozenten: Eine Obergrenze von `p` % des Umsatzes `u` ist im Allgemeinen kein ganzer
Cent-Betrag. Das Modell vergleicht deshalb exakt per Multiplikation: Ein Betrag `b` liegt im
Rahmen, wenn `100 * b ≤ p * u`. Der Höchstbetrag in vollen Cent ist `p * u / 100` (abgerundet);
`le_hoechstbetrag_iff` zeigt, dass beide Formulierungen übereinstimmen. Beim Zwangsgeld wird
ebenso ohne Division verglichen: `100 * tage * z ≤ 5 * u`.

Die Höhe im Einzelfall ist Ermessen der Kommission (Art. 30 Abs. 4: Schwere, Dauer,
Wiederholung, Verzögerung). Das Modell antwortet auf „Ist eine Geldbuße von `b` zulässig?“ daher
mit `nein` über der Obergrenze und sonst mit `offen`, nie mit `ja`.

Lesarten:
* Art. 31 Abs. 1 „durchschnittlicher Tagesumsatz“: Teiler 365 oder die tatsächliche Zahl der
  Tage des Geschäftsjahres (366 im Schaltjahr, abweichend bei Rumpfgeschäftsjahren). Die Zahl
  der Tage ist Parameter; der Unterschied ist an einem Beispiel gezeigt.
* Art. 18 Abs. 3 „bezüglich eines seiner zentralen Plattformdienste“: drei Beschlüsse zu
  beliebigen Diensten oder alle zu demselben Dienst. ErwG 75 stützt die erste Lesart
  („die verschiedene zentrale Plattformdienste und verschiedene in dieser Verordnung festgelegte
  Verpflichtungen betreffen können“).

Nicht modelliert: Vorsatz und Fahrlässigkeit (Feststellung der Kommission), Art. 30 Abs. 5
(Haftung der Mitglieder von Unternehmensvereinigungen, begrenzt auf 20 %), Art. 31 Abs. 2
(Herabsetzung), Art. 32 (Verjährung), Art. 18 Abs. 1 und 2 (Abhilfemaßnahmen; sie setzen
zusätzlich voraus, dass der Torwächter seine Position beibehalten, gestärkt oder ausgeweitet
hat). Der Umsatz wird nach Art. 2 Nr. 30 außerhalb des Modells bestimmt.
-/

namespace EuLawLean.DMA

open EuLawLean

def art30_1 : Zitat := zitat "32022R1925" "Art. 30 Abs. 1"
  "In ihrem Nichteinhaltungsbeschluss kann die Kommission gegen den betreffenden Torwächter \
  Geldbußen bis zu einem Höchstbetrag von 10 % seines im vorausgegangenen Geschäftsjahr weltweit \
  erzielten Gesamtumsatzes verhängen, wenn sie feststellt, dass der Torwächter vorsätzlich oder \
  fahrlässig"

def art30_1_a : Zitat := zitat "32022R1925" "Art. 30 Abs. 1 Buchst. a"
  "eine der in den Artikeln 5, 6 und 7 genannten Verpflichtungen nicht erfüllt,"

def art30_2 : Zitat := zitat "32022R1925" "Art. 30 Abs. 2"
  "Ungeachtet des Absatzes 1 dieses Artikels kann die Kommission im Nichteinhaltungsbeschluss \
  gegen einen Torwächter Geldbußen in Höhe von bis zu 20 % seines im vorausgegangenen \
  Geschäftsjahr weltweit erzielten Gesamtumsatzes verhängen, wenn sie feststellt, dass der \
  Torwächter eine identische oder ähnliche Zuwiderhandlung gegen eine in Artikel 5, 6 oder 7 \
  festgelegte Verpflichtung in Bezug auf denselben zentralen Plattformdienst begangen hat wie eine \
  bereits im Wege eines in den vorangegangenen acht Jahren erlassenen Nichteinhaltungsbeschlusses \
  festgestellte von ihm begangene Zuwiderhandlung."

def art30_3 : Zitat := zitat "32022R1925" "Art. 30 Abs. 3"
  "Die Kommission kann einen Beschluss erlassen, mit dem gegen Unternehmen, einschließlich \
  gegebenenfalls Torwächter, und Unternehmensvereinigungen Geldbußen bis zu einem Höchstbetrag von \
  1 % ihres im vorausgegangenen Geschäftsjahr weltweit erzielten Gesamtumsatzes verhängt werden"

def art30_4 : Zitat := zitat "32022R1925" "Art. 30 Abs. 4"
  "Bei der Festsetzung der Höhe einer Geldbuße berücksichtigt die Kommission die Schwere, die Dauer \
  und eine etwaige Wiederholung der Zuwiderhandlung sowie bei nach Absatz 3 verhängten Geldbußen \
  die im Verfahren verursachte Verzögerung."

def art31_1 : Zitat := zitat "32022R1925" "Art. 31 Abs. 1"
  "tägliche Zwangsgelder bis zu einem Höchstbetrag von 5 % des im vorausgegangenen Geschäftsjahr \
  weltweit erzielten durchschnittlichen Tagesumsatzes, berechnet ab dem im Beschluss genannten Tag"

def art18_3 : Zitat := zitat "32022R1925" "Art. 18 Abs. 3"
  "Es ist davon auszugehen, dass ein Torwächter Verpflichtungen des Artikels 5, 6 oder 7 \
  systematisch nicht einhält, wenn die Kommission in einem Zeitraum von acht Jahren vor Erlass des \
  Beschlusses zur Einleitung einer Marktuntersuchung im Hinblick auf den möglichen Erlass eines \
  Beschlusses nach diesem Artikel mindestens drei Nichteinhaltungsbeschlüsse nach Artikel 29 \
  gegen den Torwächter bezüglich eines seiner zentralen Plattformdienste erlassen hat."

def erwg75 : Zitat := zitat "32022R1925" "ErwG 75"
  "Dies ist der Fall, wenn die Kommission gegen einen Torwächter innerhalb eines Zeitraums von acht \
  Jahren mindestens drei Nichteinhaltungsbeschlüsse erlassen hat, die verschiedene zentrale \
  Plattformdienste und verschiedene in dieser Verordnung festgelegte Verpflichtungen betreffen \
  können"

/-! ## Prozentrechnung -/

/-- `b` liegt im Rahmen von `p` % des Umsatzes `u` (exakt, ohne Rundung). -/
def imRahmen (p : Nat) (u b : Cent) : Prop := 100 * b ≤ p * u

instance (p : Nat) (u b : Cent) : Decidable (imRahmen p u b) := inferInstanceAs (Decidable (_ ≤ _))

/-- Höchstbetrag in vollen Cent, abgerundet. -/
def hoechstbetrag (p : Nat) (u : Cent) : Cent := p * u / 100

/-- Abgerundeter Höchstbetrag und exakter Vergleich stimmen überein: Ganze Cent-Beträge bis zum
    abgerundeten Höchstbetrag sind genau die im Rahmen liegenden. -/
theorem le_hoechstbetrag_iff (p : Nat) (u b : Cent) : b ≤ hoechstbetrag p u ↔ imRahmen p u b := by
  unfold hoechstbetrag imRahmen
  rw [Nat.le_div_iff_mul_le (by decide), Nat.mul_comm b]

/-- Die Obergrenze steigt mit dem Umsatz. -/
theorem hoechstbetrag_mono (p : Nat) {u u' : Cent} (h : u ≤ u') :
    hoechstbetrag p u ≤ hoechstbetrag p u' :=
  Nat.div_le_div_right (Nat.mul_le_mul_left p h)

theorem imRahmen_mono_umsatz {p : Nat} {u u' b : Cent} (h : u ≤ u') :
    imRahmen p u b → imRahmen p u' b :=
  fun hb => Nat.le_trans hb (Nat.mul_le_mul_left p h)

theorem imRahmen_mono_satz {p p' : Nat} {u b : Cent} (h : p ≤ p') :
    imRahmen p u b → imRahmen p' u b :=
  fun hb => Nat.le_trans hb (Nat.mul_le_mul_right u h)

/-! ## Art. 30: Geldbußen -/

/-- Zuwiderhandlungen nach Art. 30 Abs. 1 und 3 (Kurzbezeichnungen). -/
inductive Zuwiderhandlung where
  /-- Abs. 1 Buchst. a: Pflicht aus Art. 5, 6 oder 7 -/
  | pflichtArt5bis7 (p : Pflicht)
  /-- Abs. 1 Buchst. b: Maßnahmen nach Art. 8 Abs. 2 -/
  | massnahmenArt8
  /-- Abs. 1 Buchst. c: Abhilfemaßnahmen nach Art. 18 Abs. 1 -/
  | abhilfeArt18
  /-- Abs. 1 Buchst. d: einstweilige Maßnahmen nach Art. 24 -/
  | einstweiligArt24
  /-- Abs. 1 Buchst. e: Verpflichtungszusagen nach Art. 25 -/
  | zusagenArt25
  /-- Abs. 3 Buchst. a: Auskünfte zur Benennung -/
  | auskunftBenennung
  /-- Abs. 3 Buchst. b: Mitteilung nach Art. 3 Abs. 3 -/
  | mitteilungArt3
  /-- Abs. 3 Buchst. c: Unterrichtung über Zusammenschlüsse nach Art. 14 -/
  | auskunftArt14
  /-- Abs. 3 Buchst. d: Beschreibung nach Art. 15 -/
  | beschreibungArt15
  /-- Abs. 3 Buchst. e: Zugang nach Art. 21 Abs. 3 -/
  | zugangArt21
  /-- Abs. 3 Buchst. f: Angaben nach Art. 21 Abs. 3 und Art. 22 -/
  | angabenArt21
  /-- Abs. 3 Buchst. g: Berichtigung und Auskünfte bei Nachprüfungen -/
  | berichtigungArt23
  /-- Abs. 3 Buchst. h: Duldung von Nachprüfungen nach Art. 23 -/
  | nachpruefungArt23
  /-- Abs. 3 Buchst. i: Verpflichtungen nach Art. 26 -/
  | verpflichtungenArt26
  /-- Abs. 3 Buchst. j: Compliance-Funktion nach Art. 28 -/
  | complianceArt28
  /-- Abs. 3 Buchst. k: Bedingungen der Akteneinsicht nach Art. 34 Abs. 4 -/
  | akteneinsichtArt34
deriving DecidableEq, Repr

/-- Ein früherer Nichteinhaltungsbeschluss, soweit er für Art. 30 Abs. 2 erheblich ist. -/
structure Vorbeschluss where
  /-- identische oder ähnliche Zuwiderhandlung (Wertung, übergeben) -/
  gleichartig : Bool
  /-- betrifft denselben zentralen Plattformdienst -/
  derselbeDienst : Bool
  /-- Zeit vom Erlass des früheren bis zum jetzigen Nichteinhaltungsbeschluss -/
  alter : Verstrichen
deriving Repr

/-- Art. 30 Abs. 2: Liegt ein Wiederholungsfall vor? Acht Jahre = 96 Monate. -/
def wiederholungsfall (vs : List Vorbeschluss) : Bool :=
  vs.any fun v => v.gleichartig && v.derselbeDienst && v.alter.innerhalb 96

/-- Höchstsatz in Prozent des weltweiten Gesamtumsatzes. Der Wiederholungsfall erhöht nur bei
    Pflichtverletzungen nach Art. 5 bis 7 auf 20 %. -/
def hoechstsatz (z : Zuwiderhandlung) (vs : List Vorbeschluss) : Nat :=
  match z with
  | .pflichtArt5bis7 _ => if wiederholungsfall vs then 20 else 10
  | .massnahmenArt8 | .abhilfeArt18 | .einstweiligArt24 | .zusagenArt25 => 10
  | _ => 1

/-- Ist eine Geldbuße von `b` Cent bei weltweitem Vorjahresumsatz `u` zulässig? Über der
    Obergrenze `nein`, sonst `offen` (Ermessen nach Art. 30 Abs. 4). -/
def geldbusseZulaessig (z : Zuwiderhandlung) (vs : List Vorbeschluss) (u b : Cent) : Ergebnis :=
  if imRahmen (hoechstsatz z vs) u b then .offen else .nein

theorem geldbusse_nie_ja (z : Zuwiderhandlung) (vs : List Vorbeschluss) (u b : Cent) :
    geldbusseZulaessig z vs u b ≠ .ja := by
  unfold geldbusseZulaessig; split <;> decide

/-- Der Höchstsatz ist 1, 10 oder 20 %. -/
theorem hoechstsatz_werte (z : Zuwiderhandlung) (vs : List Vorbeschluss) :
    hoechstsatz z vs = 1 ∨ hoechstsatz z vs = 10 ∨ hoechstsatz z vs = 20 := by
  unfold hoechstsatz
  split <;> (try split) <;> simp

/-- Wiederholungsfall: Die Obergrenze ist exakt das Doppelte (als Bruch `p * u / 100`). -/
theorem wiederholung_doppelt (p : Pflicht) (vs : List Vorbeschluss) (u : Cent)
    (hw : wiederholungsfall vs = true) :
    hoechstsatz (.pflichtArt5bis7 p) vs * u = 2 * (hoechstsatz (.pflichtArt5bis7 p) [] * u) := by
  have h0 : wiederholungsfall [] = false := rfl
  simp only [hoechstsatz, hw, h0, ↓reduceIte, Bool.false_eq_true]
  omega

/-- In vollen Cent abgerundet ist die Obergrenze im Wiederholungsfall das Doppelte oder das
    Doppelte plus einen Cent (Rundungsrest). -/
theorem wiederholung_abgerundet (u : Nat) :
    2 * hoechstbetrag 10 u ≤ hoechstbetrag 20 u ∧ hoechstbetrag 20 u ≤ 2 * hoechstbetrag 10 u + 1 := by
  show 2 * (10 * u / 100) ≤ 20 * u / 100 ∧ 20 * u / 100 ≤ 2 * (10 * u / 100) + 1
  omega

/-- Ist der Umsatz durch 10 teilbar, ist die abgerundete Obergrenze genau das Doppelte. -/
theorem wiederholung_genau_doppelt (u : Nat) (h : u % 10 = 0) :
    hoechstbetrag 20 u = 2 * hoechstbetrag 10 u := by
  show 20 * u / 100 = 2 * (10 * u / 100)
  omega

/-- Rundung offengelegt: Bei 5 Cent Umsatz ist 10 % (0,5 Cent) abgerundet 0 Cent, 20 % genau
    1 Cent. -/
theorem rundung_beispiel : hoechstbetrag 10 5 = 0 ∧ hoechstbetrag 20 5 = 1 := ⟨rfl, rfl⟩

/-- Ein Verfahrensverstoß nach Abs. 3 (1 %) wird durch Vorbeschlüsse nicht erhöht. -/
theorem verfahrensverstoss_ein_prozent (vs : List Vorbeschluss) :
    hoechstsatz .mitteilungArt3 vs = 1 := rfl

/-! ### Beispiele (erfundene Umsätze) -/

/-- Weltweiter Vorjahresumsatz 100 Mrd. EUR. -/
def umsatzBeispiel : Cent := euro 100_000_000_000

/-- 10 % von 100 Mrd. EUR = 10 Mrd. EUR: genau die Obergrenze ist im Rahmen. -/
theorem zehn_prozent_genau :
    geldbusseZulaessig (.pflichtArt5bis7 .keineSelbstbevorzugung) [] umsatzBeispiel
      (euro 10_000_000_000) = .offen := by
  simp [geldbusseZulaessig, hoechstsatz, wiederholungsfall, imRahmen, umsatzBeispiel, euro]

/-- Einen Cent mehr ist unzulässig. -/
theorem zehn_prozent_ein_cent_mehr :
    geldbusseZulaessig (.pflichtArt5bis7 .keineSelbstbevorzugung) [] umsatzBeispiel
      (euro 10_000_000_000 + 1) = .nein := by
  simp [geldbusseZulaessig, hoechstsatz, wiederholungsfall, imRahmen, umsatzBeispiel, euro]

/-- Ein gleichartiger Vorbeschluss zum selben Dienst vor sieben Jahren. -/
def vorbeschlussSiebenJahre : Vorbeschluss := ⟨true, true, ⟨84, 0⟩⟩

/-- Im Wiederholungsfall sind 15 Mrd. EUR im Rahmen. -/
theorem wiederholung_fuenfzehn_mrd :
    geldbusseZulaessig (.pflichtArt5bis7 .keineSelbstbevorzugung) [vorbeschlussSiebenJahre]
      umsatzBeispiel (euro 15_000_000_000) = .offen := by
  simp [geldbusseZulaessig, hoechstsatz, wiederholungsfall, vorbeschlussSiebenJahre,
    Verstrichen.innerhalb, imRahmen, umsatzBeispiel, euro]

/-- Ohne Wiederholungsfall sind 15 Mrd. EUR zu viel. -/
theorem ohne_wiederholung_fuenfzehn_mrd :
    geldbusseZulaessig (.pflichtArt5bis7 .keineSelbstbevorzugung) []
      umsatzBeispiel (euro 15_000_000_000) = .nein := by
  simp [geldbusseZulaessig, hoechstsatz, wiederholungsfall, imRahmen, umsatzBeispiel, euro]

/-- Ein Vorbeschluss vor acht Jahren und einem Tag zählt nicht mehr. -/
theorem vorbeschluss_zu_alt : wiederholungsfall [⟨true, true, ⟨96, 1⟩⟩] = false := rfl

/-- Genau acht Jahre zählen noch. -/
theorem vorbeschluss_genau_acht_jahre : wiederholungsfall [⟨true, true, ⟨96, 0⟩⟩] = true := rfl

/-- Ein Vorbeschluss zu einem anderen Dienst begründet keinen Wiederholungsfall. -/
theorem anderer_dienst : wiederholungsfall [⟨true, false, ⟨12, 0⟩⟩] = false := rfl

/-- Ein Vorbeschluss zu einer andersartigen Zuwiderhandlung ebenfalls nicht. -/
theorem andersartig : wiederholungsfall [⟨false, true, ⟨12, 0⟩⟩] = false := rfl

/-! ## Art. 31: Zwangsgelder -/

/-- Liegt ein tägliches Zwangsgeld `z` im Rahmen von 5 % des durchschnittlichen Tagesumsatzes
    `u / tage`? Exakt: `100 * tage * z ≤ 5 * u`. -/
def zwangsgeldImRahmen (u : Cent) (tage : Nat) (z : Cent) : Prop := 100 * tage * z ≤ 5 * u

instance (u : Cent) (tage : Nat) (z : Cent) : Decidable (zwangsgeldImRahmen u tage z) :=
  inferInstanceAs (Decidable (_ ≤ _))

/-- Ist ein tägliches Zwangsgeld von `z` zulässig? Über der Obergrenze `nein`, sonst `offen`. -/
def zwangsgeldZulaessig (u : Cent) (tage : Nat) (z : Cent) : Ergebnis :=
  if zwangsgeldImRahmen u tage z then .offen else .nein

theorem zwangsgeld_mono_umsatz {u u' : Cent} {t : Nat} {z : Cent} (h : u ≤ u') :
    zwangsgeldImRahmen u t z → zwangsgeldImRahmen u' t z :=
  fun hz => Nat.le_trans hz (Nat.mul_le_mul_left 5 h)

/-- Mehr Tage im Geschäftsjahr senken den Durchschnitt und damit die Obergrenze. -/
theorem zwangsgeld_antiton_tage {u : Cent} {t t' : Nat} {z : Cent} (h : t ≤ t') :
    zwangsgeldImRahmen u t' z → zwangsgeldImRahmen u t z :=
  fun hz => Nat.le_trans (Nat.mul_le_mul_right z (Nat.mul_le_mul_left 100 h)) hz

/-- Ein volles Geschäftsjahr Zwangsgeld an der Obergrenze ergibt höchstens 5 % des
    Jahresumsatzes. -/
theorem zwangsgeld_ein_jahr {u : Cent} {t : Nat} {z : Cent} (h : zwangsgeldImRahmen u t z) :
    imRahmen 5 u (t * z) := by
  unfold imRahmen; unfold zwangsgeldImRahmen at h
  rw [← Nat.mul_assoc]; exact h

/-- Weltweiter Vorjahresumsatz 3,65 Mrd. EUR: durchschnittlicher Tagesumsatz bei 365 Tagen
    10 Mio. EUR, 5 % davon 500 000 EUR. -/
def umsatzZwangsgeld : Cent := euro 3_650_000_000

theorem zwangsgeld_genau :
    zwangsgeldZulaessig umsatzZwangsgeld 365 (euro 500_000) = .offen := by
  simp [zwangsgeldZulaessig, zwangsgeldImRahmen, umsatzZwangsgeld, euro]

theorem zwangsgeld_ein_cent_mehr :
    zwangsgeldZulaessig umsatzZwangsgeld 365 (euro 500_000 + 1) = .nein := by
  simp [zwangsgeldZulaessig, zwangsgeldImRahmen, umsatzZwangsgeld, euro]

/-- Lesart Schaltjahr: Mit 366 Tagen liegt derselbe Betrag über der Obergrenze. -/
theorem zwangsgeld_schaltjahr :
    zwangsgeldZulaessig umsatzZwangsgeld 366 (euro 500_000) = .nein := by
  simp [zwangsgeldZulaessig, zwangsgeldImRahmen, umsatzZwangsgeld, euro]

theorem zwangsgeld_nie_ja (u : Cent) (t : Nat) (z : Cent) : zwangsgeldZulaessig u t z ≠ .ja := by
  unfold zwangsgeldZulaessig; split <;> decide

/-! ## Art. 18 Abs. 3: Vermutung systematischer Nichteinhaltung -/

/-- Ein Nichteinhaltungsbeschluss nach Art. 29. -/
structure Nichteinhaltungsbeschluss where
  /-- Kennung des betroffenen zentralen Plattformdienstes -/
  dienst : Nat
  /-- Zeit vom Erlass bis zum Beschluss zur Einleitung der Marktuntersuchung -/
  alter : Verstrichen
deriving Repr

/-- Lesarten zu „bezüglich eines seiner zentralen Plattformdienste“. -/
inductive Lesart18 where
  /-- Beschlüsse zu beliebigen Diensten zählen zusammen (gestützt auf ErwG 75). -/
  | beliebigeDienste
  /-- Alle drei Beschlüsse müssen denselben Dienst betreffen. -/
  | derselbeDienst
deriving DecidableEq, Repr

/-- Beschlüsse innerhalb von acht Jahren (96 Monaten) vor der Einleitung. -/
def imZeitraum (b : Nichteinhaltungsbeschluss) : Bool := b.alter.innerhalb 96

/-- Art. 18 Abs. 3: Wird systematische Nichteinhaltung vermutet? -/
def systematischVermutet : Lesart18 → List Nichteinhaltungsbeschluss → Bool
  | .beliebigeDienste, bs => 3 ≤ (bs.filter imZeitraum).length
  | .derselbeDienst, bs =>
      bs.any fun b => 3 ≤ (bs.filter fun c => c.dienst == b.dienst && imZeitraum c).length

/-- Die engere Lesart impliziert die weitere. -/
theorem derselbe_impliziert_beliebige (bs : List Nichteinhaltungsbeschluss)
    (h : systematischVermutet .derselbeDienst bs = true) :
    systematischVermutet .beliebigeDienste bs = true := by
  simp only [systematischVermutet, List.any_eq_true, decide_eq_true_eq] at *
  obtain ⟨b, _, hb⟩ := h
  exact Nat.le_trans hb (laenge_filter_mono _ _ _ (fun c hc => by simp_all))

/-- Drei Beschlüsse zu drei verschiedenen Diensten innerhalb von acht Jahren. -/
def dreiVerschiedene : List Nichteinhaltungsbeschluss :=
  [⟨1, ⟨12, 0⟩⟩, ⟨2, ⟨40, 0⟩⟩, ⟨3, ⟨90, 0⟩⟩]

theorem lesarten18_unterscheiden_sich :
    systematischVermutet .beliebigeDienste dreiVerschiedene = true ∧
    systematischVermutet .derselbeDienst dreiVerschiedene = false := ⟨rfl, rfl⟩

/-- Drei Beschlüsse zum selben Dienst: beide Lesarten. -/
theorem dreimal_derselbe (l : Lesart18) :
    systematischVermutet l [⟨1, ⟨12, 0⟩⟩, ⟨1, ⟨40, 0⟩⟩, ⟨1, ⟨96, 0⟩⟩] = true := by
  cases l <;> rfl

/-- Zwei Beschlüsse genügen nicht. -/
theorem zwei_genuegen_nicht (l : Lesart18) :
    systematischVermutet l [⟨1, ⟨12, 0⟩⟩, ⟨1, ⟨40, 0⟩⟩] = false := by
  cases l <;> rfl

/-- Ein Beschluss vor acht Jahren und einem Tag zählt nicht mit. -/
theorem zu_alter_beschluss (l : Lesart18) :
    systematischVermutet l [⟨1, ⟨12, 0⟩⟩, ⟨1, ⟨40, 0⟩⟩, ⟨1, ⟨96, 1⟩⟩] = false := by
  cases l <;> rfl

end EuLawLean.DMA
