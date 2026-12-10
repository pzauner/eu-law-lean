import EuLawLean.DSA.Begriffe

/-!
# Sanktionsobergrenzen (Art. 52, Art. 74, Art. 76 DSA)

Rechtsakt: Verordnung (EU) 2022/2065 (DSA), Amtsblattfassung ABl. L 277 vom 27. 10. 2022
(CELEX `32022R2065`).

Modelliert:
* Art. 52 Abs. 3: Die Mitgliedstaaten sehen als Höchstbetrag für Geldbußen 6 % des weltweiten
  Jahresumsatzes im vorangegangenen Geschäftsjahr vor, für Informations- und Duldungsverstöße 1 %.
* Art. 52 Abs. 4: Zwangsgelder bis 5 % des durchschnittlichen weltweiten Tagesumsatzes je Tag.
* Art. 74 Abs. 1 und 2: Geldbußen der Kommission gegen Anbieter sehr großer Plattformen und
  Suchmaschinen bis 6 % (Pflichtverstöße) bzw. 1 % (Verfahrensverstöße), nur bei Vorsatz oder
  Fahrlässigkeit. Abs. 2 erfasst auch andere Personen nach Art. 67 Abs. 1.
* Art. 76 Abs. 1: Zwangsgelder der Kommission bis 5 % je Tag.

Ergebnisse: Überschreitet ein Betrag die Obergrenze, ist er unzulässig (`nein`). Innerhalb der
Obergrenze ist die Höhe im Einzelfall `offen`: Sie richtet sich nach Art. 52 Abs. 2 (wirksam,
verhältnismäßig, abschreckend), nach nationalem Recht oder nach Art. 74 Abs. 4 (Art, Schwere,
Dauer, Wiederholung). Das Modell bejaht nie die Zulässigkeit einer bestimmten Höhe.

Prozentrechnung ohne Division: `b ≤ p % von u` wird als `100 * b ≤ p * u` geprüft. Der
durchschnittliche Tagesumsatz ist Jahresumsatz geteilt durch die Zahl der Tage des Geschäftsjahrs;
diese Zahl ist Parameter, weil der DSA sie nicht festlegt.

Lesarten zu Art. 76 Abs. 1: Die deutsche Fassung nennt 5 % „der … durchschnittlichen
Tageseinnahmen oder des … weltweit erzielten durchschnittlichen Jahresumsatzes“ je Tag; auch die
englische Fassung („average daily income or worldwide annual turnover“) ist doppeldeutig.
`Lesart76.tagesumsatz` bezieht „durchschnittlich täglich“ auf beide Bezugsgrößen, wie Art. 52 Abs. 4
für die Mitgliedstaaten; `Lesart76.wortlaut` nimmt den Jahresumsatz als Bezugsgröße und ergibt eine
um den Faktor der Geschäftstage höhere Obergrenze.

Nicht modelliert: der Umsatzbegriff (Art. 3 Buchst. x verweist auf die Fusionskontrollverordnung),
Verjährung (Art. 77, 78), Verfahren und Anhörung (Art. 73, 79), nationale Bußgeldverfahren.
-/

namespace EuLawLean.DSA

open EuLawLean

def art52_2 : Zitat := zitat "32022R2065" "Art. 52 Abs. 2"
  "Sanktionen müssen wirksam, verhältnismäßig und abschreckend sein."

def art52_3_1 : Zitat := zitat "32022R2065" "Art. 52 Abs. 3 Satz 1"
  "Die Mitgliedstaaten stellen sicher, dass der Höchstbetrag der Geldbußen, die bei Nichteinhaltung \
  einer in dieser Verordnung festgelegten Verpflichtung verhängt werden können, 6 % des weltweiten \
  Jahresumsatzes des betreffenden Anbieters von Vermittlungsdiensten im vorangegangenen \
  Geschäftsjahr beträgt."

def art52_3_2 : Zitat := zitat "32022R2065" "Art. 52 Abs. 3 Satz 2"
  "Die Mitgliedstaaten stellen sicher, dass der Höchstbetrag der Geldbußen, die bei Bereitstellung \
  unrichtiger, unvollständiger oder irreführender Informationen, beim Versäumnis einer Antwort oder \
  der Berichtigung unrichtiger, unvollständiger oder irreführender Informationen sowie bei der \
  Nichtduldung einer Nachprüfung verhängt werden können, 1 % des weltweiten Jahresumsatzes des \
  betreffenden Anbieters von Vermittlungsdiensten oder der betreffenden Person im vorangegangenen \
  Geschäftsjahr beträgt."

def art52_4 : Zitat := zitat "32022R2065" "Art. 52 Abs. 4"
  "Die Mitgliedstaaten stellen sicher, dass der Höchstbetrag eines Zwangsgelds 5 % des \
  durchschnittlichen weltweiten Tagesumsatzes oder der durchschnittlichen weltweiten \
  Tageseinnahmen des betreffenden Anbieters von Vermittlungsdiensten im vorangegangenen \
  Geschäftsjahr, berechnet ab dem in dem betreffenden Beschluss genannten Datum, beträgt."

def art74_1 : Zitat := zitat "32022R2065" "Art. 74 Abs. 1"
  "In ihrem in Artikel 73 genannten Beschluss kann die Kommission gegen den betreffenden Anbieter \
  einer sehr großen Online-Plattform oder einer sehr großen Online-Suchmaschine Geldbußen bis zu \
  einem Höchstbetrag von 6 % seines im vorangegangenen Geschäftsjahr weltweit erzielten \
  Gesamtjahresumsatzes verhängen, wenn sie feststellt, dass der Anbieter vorsätzlich oder \
  fahrlässig"

def art74_2 : Zitat := zitat "32022R2065" "Art. 74 Abs. 2"
  "Die Kommission kann gegen den betreffenden Anbieter einer sehr großen Online-Plattform oder einer \
  sehr großen Online-Suchmaschine oder eine andere natürliche oder juristische Person gemäß \
  Artikel 67 Absatz 1 im Wege eines Beschlusses Geldbußen bis zu einem Höchstbetrag von 1 % der \
  Gesamtjahreseinnahmen oder des weltweiten Gesamtjahresumsatzes im vorangegangenen Geschäftsjahr \
  verhängen, wenn dieser bzw. diese vorsätzlich oder fahrlässig"

def art74_4 : Zitat := zitat "32022R2065" "Art. 74 Abs. 4"
  "Bei der Festsetzung der Höhe der Geldbuße berücksichtigt die Kommission Art, Schwere, Dauer und \
  Wiederholung der Zuwiderhandlung sowie bei gemäß Absatz 2 verhängten Geldbußen die im Verfahren \
  verursachte Verzögerung."

def art76_1 : Zitat := zitat "32022R2065" "Art. 76 Abs. 1"
  "ein Zwangsgeld pro Tag bis zu einem Höchstbetrag von 5 % der im vorangegangenen Geschäftsjahr \
  erzielten durchschnittlichen Tageseinnahmen oder des im vorangegangenen Geschäftsjahr weltweit \
  erzielten durchschnittlichen Jahresumsatzes, berechnet ab dem im Beschluss genannten Tag, \
  verhängen"

/-! ## Prozentrechnung -/

/-- `betrag` beträgt höchstens `p` % von `basis`, geprüft als `100 * betrag ≤ p * basis`. -/
def hoechstensProzent (p betrag basis : Nat) : Bool := decide (100 * betrag ≤ p * basis)

theorem hoechstensProzent_basis_monoton (p b u u' : Nat) (hu : u ≤ u')
    (h : hoechstensProzent p b u = true) : hoechstensProzent p b u' = true := by
  simp only [hoechstensProzent, decide_eq_true_eq] at *
  exact Nat.le_trans h (Nat.mul_le_mul_left p hu)

theorem hoechstensProzent_betrag_antiton (p b b' u : Nat) (hb : b' ≤ b)
    (h : hoechstensProzent p b u = true) : hoechstensProzent p b' u = true := by
  simp only [hoechstensProzent, decide_eq_true_eq] at *
  exact Nat.le_trans (Nat.mul_le_mul_left 100 hb) h

theorem hoechstensProzent_satz_monoton (p p' b u : Nat) (hp : p ≤ p')
    (h : hoechstensProzent p b u = true) : hoechstensProzent p' b u = true := by
  simp only [hoechstensProzent, decide_eq_true_eq] at *
  exact Nat.le_trans h (Nat.mul_le_mul_right u hp)

/-- Die Division ist exakt durch Multiplikation ersetzt: Für teilbare Basis stimmt der Vergleich
    mit `p * basis / 100` überein. -/
theorem hoechstensProzent_division (p b u : Nat) (h : 100 ∣ p * u) :
    hoechstensProzent p b u = decide (b ≤ p * u / 100) := by
  obtain ⟨k, hk⟩ := h
  simp only [hoechstensProzent, hk]
  have : 100 * k / 100 = k := by omega
  rw [this]
  exact decide_eq_decide.mpr (by omega)

/-! ## Art. 52: Sanktionen der Mitgliedstaaten -/

/-- Art des Verstoßes nach Art. 52 Abs. 3. -/
inductive Verstoss where
  /-- Satz 1: Nichteinhaltung einer Verpflichtung aus der Verordnung. -/
  | pflicht
  /-- Satz 2: unrichtige, unvollständige oder irreführende Informationen, fehlende Antwort oder
      Berichtigung, Nichtduldung einer Nachprüfung. -/
  | information
deriving DecidableEq, Repr

/-- Höchstsatz in Prozent nach Art. 52 Abs. 3. -/
def Verstoss.hoechstsatz : Verstoss → Nat
  | .pflicht => 6
  | .information => 1

/-- Art. 52 Abs. 3: Ist eine nationale Geldbuße dieser Höhe mit dem DSA vereinbar? -/
def art52Geldbusse (v : Verstoss) (busse jahresumsatz : Nat) : Ergebnis :=
  if hoechstensProzent v.hoechstsatz busse jahresumsatz then .offen else .nein

/-- Art. 52 Abs. 4: Zwangsgeld je Tag gegen 5 % des durchschnittlichen Tagesumsatzes
    (`jahresumsatz / geschaeftstage`), geprüft als `100 * z * tage ≤ 5 * jahresumsatz`. -/
def art52Zwangsgeld (zwangsgeldProTag jahresumsatz geschaeftstage : Nat) : Ergebnis :=
  if geschaeftstage = 0 then .offen
  else if decide (100 * zwangsgeldProTag * geschaeftstage ≤ 5 * jahresumsatz) then .offen
  else .nein

/-- Beispiel: 1 Milliarde Euro Jahresumsatz. 6 % sind 60 Millionen. -/
theorem art52_grenze_genau : art52Geldbusse .pflicht 60000000 1000000000 = .offen := by
  simp [art52Geldbusse, hoechstensProzent, Verstoss.hoechstsatz]
theorem art52_ein_euro_zu_viel : art52Geldbusse .pflicht 60000001 1000000000 = .nein := by
  simp [art52Geldbusse, hoechstensProzent, Verstoss.hoechstsatz]
/-- Informationsverstoß: 1 % sind 10 Millionen. -/
theorem art52_information_genau : art52Geldbusse .information 10000000 1000000000 = .offen := by
  simp [art52Geldbusse, hoechstensProzent, Verstoss.hoechstsatz]
theorem art52_information_zu_viel : art52Geldbusse .information 10000001 1000000000 = .nein := by
  simp [art52Geldbusse, hoechstensProzent, Verstoss.hoechstsatz]
/-- Nicht teilbarer Umsatz: 6 % von 99 Euro sind 5,94 Euro; 5 Euro passen, 6 Euro nicht. -/
theorem art52_kleiner_umsatz : art52Geldbusse .pflicht 5 99 = .offen ∧
    art52Geldbusse .pflicht 6 99 = .nein := by
  simp [art52Geldbusse, hoechstensProzent, Verstoss.hoechstsatz]

/-- Beispiel Zwangsgeld: 365 Millionen Jahresumsatz, 365 Tage, Tagesumsatz 1 Million, 5 % sind
    50 000 je Tag. -/
theorem art52_zwangsgeld_genau : art52Zwangsgeld 50000 365000000 365 = .offen := by
  simp [art52Zwangsgeld]
theorem art52_zwangsgeld_zu_hoch : art52Zwangsgeld 50001 365000000 365 = .nein := by
  simp [art52Zwangsgeld]
/-- Grenzfall Schaltjahr: Mit 366 Geschäftstagen sinkt die Obergrenze unter 50 000. -/
theorem art52_zwangsgeld_schaltjahr : art52Zwangsgeld 50000 365000000 366 = .nein := by
  simp [art52Zwangsgeld]

/-- Die Höhe einer Geldbuße bestimmt Art. 52 nie abschließend. -/
theorem art52_nie_ja (v : Verstoss) (b u : Nat) : art52Geldbusse v b u ≠ .ja := by
  unfold art52Geldbusse; split <;> decide

/-- Monotonie: höherer Umsatz, höhere zulässige Buße. -/
theorem art52_monoton_umsatz (v : Verstoss) (b u u' : Nat) (hu : u ≤ u')
    (h : art52Geldbusse v b u = .offen) : art52Geldbusse v b u' = .offen := by
  unfold art52Geldbusse at *
  split at h
  · rename_i hp; simp [hoechstensProzent_basis_monoton _ _ _ _ hu hp]
  · cases h

/-- Monotonie: Eine niedrigere Buße bleibt unter der Obergrenze. -/
theorem art52_antiton_busse (v : Verstoss) (b b' u : Nat) (hb : b' ≤ b)
    (h : art52Geldbusse v b u = .offen) : art52Geldbusse v b' u = .offen := by
  unfold art52Geldbusse at *
  split at h
  · rename_i hp; simp [hoechstensProzent_betrag_antiton _ _ _ _ hb hp]
  · cases h

/-- Die Obergrenze für Informationsverstöße ist strenger als die für Pflichtverstöße. -/
theorem art52_information_strenger (b u : Nat) (h : art52Geldbusse .information b u = .offen) :
    art52Geldbusse .pflicht b u = .offen := by
  unfold art52Geldbusse at *
  split at h
  · rename_i hp
    simp [hoechstensProzent_satz_monoton 1 6 b u (by decide) hp, Verstoss.hoechstsatz]
  · cases h

/-! ## Art. 74: Geldbußen der Kommission -/

/-- Tatbestand nach Art. 74. -/
inductive Tatbestand74 where
  /-- Abs. 1 Buchst. a bis c: Verstoß gegen die Verordnung, einstweilige Maßnahmen,
      Verpflichtungszusagen. -/
  | abs1
  /-- Abs. 2 Buchst. a bis f: Auskünfte, Nachprüfung, Maßnahmen nach Art. 72, Akteneinsicht. -/
  | abs2
deriving DecidableEq, Repr

/-- Höchstsatz in Prozent. -/
def Tatbestand74.hoechstsatz : Tatbestand74 → Nat
  | .abs1 => 6
  | .abs2 => 1

/-- Sachverhalt einer Geldbuße der Kommission. -/
structure Fall74 where
  tatbestand : Tatbestand74
  /-- Adressat ist Anbieter einer sehr großen Online-Plattform oder Suchmaschine. -/
  sehrGrosserAnbieter : Bool
  /-- Abs. 2: andere Person nach Art. 67 Abs. 1. -/
  anderePersonArt67 : Bool := false
  /-- Vorsatz oder Fahrlässigkeit (Feststellung der Kommission, gerichtlich überprüfbar). -/
  verschulden : Ergebnis
  busse : Nat
  /-- Weltweiter Gesamtjahresumsatz (bei Abs. 2 auch Gesamtjahreseinnahmen). -/
  jahresumsatz : Nat
deriving Repr

/-- Abs. 1 nur gegen Anbieter sehr großer Plattformen und Suchmaschinen, Abs. 2 auch gegen andere
    Personen nach Art. 67 Abs. 1. -/
def Fall74.adressatOk (f : Fall74) : Bool :=
  match f.tatbestand with
  | .abs1 => f.sehrGrosserAnbieter
  | .abs2 => f.sehrGrosserAnbieter || f.anderePersonArt67

/-- Art. 74: Ist die Geldbuße dieser Höhe zulässig? -/
def art74Geldbusse (f : Fall74) : Ergebnis :=
  if f.adressatOk && hoechstensProzent f.tatbestand.hoechstsatz f.busse f.jahresumsatz &&
      f.verschulden != .nein then .offen
  else .nein

/-- Sehr große Plattform, 10 Milliarden Umsatz, fahrlässiger Verstoß. -/
def fallPlattform : Fall74 :=
  { tatbestand := .abs1, sehrGrosserAnbieter := true, verschulden := .ja,
    busse := 600000000, jahresumsatz := 10000000000 }

theorem art74_grenze_genau : art74Geldbusse fallPlattform = .offen := by
  simp [art74Geldbusse, fallPlattform, hoechstensProzent, Tatbestand74.hoechstsatz,
    Fall74.adressatOk]
theorem art74_zu_hoch : art74Geldbusse { fallPlattform with busse := 600000001 } = .nein := by
  simp [art74Geldbusse, fallPlattform, hoechstensProzent, Tatbestand74.hoechstsatz,
    Fall74.adressatOk]
/-- Ohne Vorsatz oder Fahrlässigkeit keine Geldbuße. -/
theorem art74_ohne_verschulden :
    art74Geldbusse { fallPlattform with verschulden := .nein } = .nein := by
  simp [art74Geldbusse, fallPlattform, hoechstensProzent, Tatbestand74.hoechstsatz,
    Fall74.adressatOk]
/-- Verschulden noch nicht festgestellt: offen. -/
theorem art74_verschulden_offen :
    art74Geldbusse { fallPlattform with verschulden := .offen } = .offen := by
  simp [art74Geldbusse, fallPlattform, hoechstensProzent, Tatbestand74.hoechstsatz,
    Fall74.adressatOk]
/-- Abs. 1 richtet sich nur an Anbieter sehr großer Plattformen und Suchmaschinen. -/
theorem art74_kein_sehr_grosser_anbieter :
    art74Geldbusse { fallPlattform with sehrGrosserAnbieter := false } = .nein := by
  simp [art74Geldbusse, fallPlattform, Fall74.adressatOk]
/-- Abs. 2 erfasst auch andere Personen nach Art. 67 Abs. 1, mit 1 % Obergrenze. -/
theorem art74_abs2_andere_person :
    art74Geldbusse
      { fallPlattform with
        tatbestand := .abs2, sehrGrosserAnbieter := false, anderePersonArt67 := true,
        busse := 100000000 } = .offen := by
  simp [art74Geldbusse, fallPlattform, hoechstensProzent, Tatbestand74.hoechstsatz,
    Fall74.adressatOk]
theorem art74_abs2_zu_hoch :
    art74Geldbusse { fallPlattform with tatbestand := .abs2, busse := 100000001 } = .nein := by
  simp [art74Geldbusse, fallPlattform, hoechstensProzent, Tatbestand74.hoechstsatz,
    Fall74.adressatOk]

/-- Die Höhe im Einzelfall bleibt offen (Art. 74 Abs. 4). -/
theorem art74_nie_ja (f : Fall74) : art74Geldbusse f ≠ .ja := by
  unfold art74Geldbusse
  split <;> decide

theorem art74_monoton_umsatz (f : Fall74) (u : Nat) (hu : f.jahresumsatz ≤ u)
    (h : art74Geldbusse f = .offen) : art74Geldbusse { f with jahresumsatz := u } = .offen := by
  unfold art74Geldbusse at *
  split at h
  · rename_i hc
    simp only [Bool.and_eq_true] at hc
    obtain ⟨⟨ha, hp⟩, hv⟩ := hc
    have hp' := hoechstensProzent_basis_monoton _ _ _ _ hu hp
    simp only [Bool.and_eq_true]
    exact ite_eq_left ⟨⟨ha, hp'⟩, hv⟩
  · cases h

/-! ## Art. 76: Zwangsgelder der Kommission -/

/-- Lesarten zu Art. 76 Abs. 1 (siehe Dateikopf). -/
inductive Lesart76 where
  | tagesumsatz
  | wortlaut
deriving DecidableEq, Repr

/-- Liegt das Zwangsgeld je Tag unter der Obergrenze von Art. 76 Abs. 1? -/
def art76Obergrenze (l : Lesart76) (zwangsgeldProTag jahresumsatz geschaeftstage : Nat) : Bool :=
  match l with
  | .tagesumsatz =>
    geschaeftstage != 0 && decide (100 * zwangsgeldProTag * geschaeftstage ≤ 5 * jahresumsatz)
  | .wortlaut => hoechstensProzent 5 zwangsgeldProTag jahresumsatz

/-- Art. 76 Abs. 1: Ist das Zwangsgeld dieser Höhe zulässig? -/
def art76Zwangsgeld (l : Lesart76) (z u tage : Nat) : Ergebnis :=
  if art76Obergrenze l z u tage then .offen else .nein

/-- Die Tagesumsatzlesart ist nie großzügiger als die Wortlautlesart. -/
theorem art76_tagesumsatz_strenger (z u tage : Nat)
    (h : art76Obergrenze .tagesumsatz z u tage = true) : art76Obergrenze .wortlaut z u tage = true := by
  simp only [art76Obergrenze, hoechstensProzent, Bool.and_eq_true, bne_iff_ne, ne_eq,
    decide_eq_true_eq] at *
  obtain ⟨ht, hz⟩ := h
  exact Nat.le_trans (Nat.le_mul_of_pos_right _ (Nat.pos_of_ne_zero ht)) hz

/-- Beispiel: 365 Millionen Jahresumsatz, 365 Tage. Nach der Tagesumsatzlesart sind 50 000 je Tag
    die Grenze, nach der Wortlautlesart 18,25 Millionen. -/
theorem art76_lesarten_gleich_bei_kleinem_betrag (l : Lesart76) :
    art76Zwangsgeld l 50000 365000000 365 = .offen := by
  cases l <;> simp [art76Zwangsgeld, art76Obergrenze, hoechstensProzent]
theorem art76_lesarten_auseinander :
    art76Zwangsgeld .tagesumsatz 1000000 365000000 365 = .nein ∧
      art76Zwangsgeld .wortlaut 1000000 365000000 365 = .offen := by
  simp [art76Zwangsgeld, art76Obergrenze, hoechstensProzent]
theorem art76_wortlaut_grenze :
    art76Zwangsgeld .wortlaut 18250000 365000000 365 = .offen ∧
      art76Zwangsgeld .wortlaut 18250001 365000000 365 = .nein := by
  simp [art76Zwangsgeld, art76Obergrenze, hoechstensProzent]

theorem art76_nie_ja (l : Lesart76) (z u t : Nat) : art76Zwangsgeld l z u t ≠ .ja := by
  unfold art76Zwangsgeld; split <;> decide

/-- Gleichlauf: Art. 52 Abs. 4 und Art. 76 Abs. 1 in der Tagesumsatzlesart haben dieselbe Grenze. -/
theorem art52_4_gleich_art76_tagesumsatz (z u t : Nat) (ht : t ≠ 0) :
    art52Zwangsgeld z u t = art76Zwangsgeld .tagesumsatz z u t := by
  by_cases hz : 100 * z * t ≤ 5 * u <;>
    simp [art52Zwangsgeld, art76Zwangsgeld, art76Obergrenze, ht, hz]

end EuLawLean.DSA
