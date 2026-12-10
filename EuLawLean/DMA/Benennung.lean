import EuLawLean.DMA.Schwellenwerte

/-!
# Benennungsverfahren und Überprüfung (Art. 3 Abs. 3 bis 5, 8 und 10, Art. 4 DMA)

Fassung: Amtsblattfassung, ABl. L 265 vom 12. 10. 2022 (`32022R1925`), bis 10. 12. 2026 nicht
geändert; Einzelheiten zu Berichtigungen in `EuLawLean.DMA.Grundbegriffe`.

Modelliert:
* Art. 3 Abs. 3: Mitteilung „unverzüglich, in jedem Fall aber innerhalb von zwei Monaten“. Nach
  Ablauf der zwei Monate ist sie verspätet (`nein`); innerhalb hängt die Rechtzeitigkeit an der
  Wertung „unverzüglich“ (`offen`). Für einen weiteren Dienst eines bereits benannten
  Torwächters (Abs. 3 Unterabs. 1 Satz 3) gilt nur die Zwei-Monats-Frist.
* Art. 3 Abs. 4: Benennung „unverzüglich und spätestens innerhalb von 45 Arbeitstagen“, ebenso
  zweistufig.
* Art. 3 Abs. 4, 5 und 8: Ergebnis der Benennung. Sind alle Schwellen erreicht und keine
  Widerlegungsargumente vorgebracht, benennt die Kommission (`ja`). Mit Argumenten nach Abs. 5
  entscheidet die Kommission über deren Substanz (`offen`). Unterhalb der Schwellen entscheidet
  die Kommission nach Abs. 8 qualitativ (`offen`). Ohne zentralen Plattformdienst ist eine
  Benennung ausgeschlossen (`nein`).
* Art. 3 Abs. 8 Unterabs. 2: die sieben Aspekte der qualitativen Bewertung als Aufzählung.
* Art. 3 Abs. 10: Die Pflichten der Art. 5 bis 7 sind spätestens sechs Monate nach Aufführung
  des Dienstes im Benennungsbeschluss zu erfüllen.
* Art. 4 Abs. 1: Überprüfungsgründe; Art. 4 Abs. 2: Überprüfung mindestens alle drei Jahre,
  neue Unternehmen mindestens einmal jährlich.

Nicht modelliert: Art. 3 Abs. 3 Unterabs. 2 und 3 (Benennung trotz fehlender Mitteilung auf
Grundlage vorliegender Angaben), Art. 3 Abs. 6 und 7 (delegierte Rechtsakte), Art. 3 Abs. 8
Unterabs. 4 (Benennung bei fehlender Mitwirkung), Art. 3 Abs. 9 (Inhalt des
Benennungsbeschlusses), Art. 4 Abs. 3 (Veröffentlichung), das Verfahren nach Art. 17. Die Zahl
der Arbeitstage und die verstrichenen Monate werden außerhalb des Modells ermittelt.
-/

namespace EuLawLean.DMA

open EuLawLean

def art3_3 : Zitat := zitat "32022R1925" "Art. 3 Abs. 3"
  "Wenn ein Unternehmen, das zentrale Plattformdienste bereitstellt, alle in Absatz 2 genannten \
  Schwellenwerte erreicht, teilt es dies der Kommission unverzüglich, in jedem Fall aber innerhalb \
  von zwei Monaten nach Erreichen der Schwellenwerte mit"

def art3_3_weiterer : Zitat := zitat "32022R1925" "Art. 3 Abs. 3"
  "Erreicht ein weiterer zentraler Plattformdienst, der von dem zuvor als Torwächter benannten \
  Unternehmen erbracht wird, die in Absatz 2 Buchstaben b und c genannten Schwellenwerte, so teilt \
  das Unternehmen dies der Kommission innerhalb von zwei Monaten nach Erreichen dieser \
  Schwellenwerte mit."

def art3_4 : Zitat := zitat "32022R1925" "Art. 3 Abs. 4"
  "Die Kommission benennt ein Unternehmen, das zentrale Plattformdienste bereitstellt und alle in \
  Absatz 2 genannten Schwellenwerte erreicht, unverzüglich und spätestens innerhalb von 45 \
  Arbeitstagen nach Erhalt der vollständigen Angaben nach Absatz 3 als Torwächter."

def art3_5 : Zitat := zitat "32022R1925" "Art. 3 Abs. 5"
  "Das Unternehmen, das zentrale Plattformdienste bereitstellt, kann im Rahmen seiner Mitteilung \
  hinreichend substanziierte Argumente dafür vorbringen, dass es in Anbetracht der Umstände, unter \
  denen der betreffende zentrale Plattformdienst bereitgestellt wird, die in Absatz 1 aufgeführten \
  Anforderungen ausnahmsweise nicht erfüllt, obwohl es alle in Absatz 2 genannten Schwellenwerte \
  erreicht."

def art3_8 : Zitat := zitat "32022R1925" "Art. 3 Abs. 8"
  "Die Kommission benennt jedes Unternehmen, das zentrale Plattformdienste bereitstellt und \
  sämtliche in Absatz 1 des vorliegenden Artikels genannten Anforderungen erfüllt, aber nicht \
  jeden der in Absatz 2 des vorliegenden Artikels genannten Schwellenwerte erreicht, nach dem \
  Verfahren des Artikels 17 als Torwächter."

def art3_10 : Zitat := zitat "32022R1925" "Art. 3 Abs. 10"
  "Der Torwächter muss die in den Artikeln 5, 6 und 7 genannten Verpflichtungen spätestens sechs \
  Monate, nachdem einer seiner zentralen Plattformdienste im Benennungsbeschluss nach Absatz 9 des \
  vorliegenden Artikels aufgeführt wurde, erfüllen."

def art4_1 : Zitat := zitat "32022R1925" "Art. 4 Abs. 1"
  "Die Kommission kann auf Antrag oder von Amts wegen jederzeit einen nach Artikel 3 erlassenen \
  Benennungsbeschluss überprüfen, ändern oder aufheben,"

def art4_2 : Zitat := zitat "32022R1925" "Art. 4 Abs. 2"
  "Die Kommission überprüft regelmäßig, mindestens jedoch alle drei Jahre, ob die Torwächter die \
  in Artikel 3 Absatz 1 genannten Anforderungen nach wie vor erfüllen."

def art4_2_neu : Zitat := zitat "32022R1925" "Art. 4 Abs. 2"
  "Die Kommission überprüft außerdem mindestens einmal jährlich, ob neue Unternehmen, die zentrale \
  Plattformdienste bereitstellen, die genannten Anforderungen erfüllen."

/-! ## Fristen (Art. 3 Abs. 3 und 4) -/

/-- Art. 3 Abs. 3 Unterabs. 1 Satz 1: Ist die Mitteilung rechtzeitig? `v` ist die seit Erreichen
    der Schwellenwerte bis zur Mitteilung verstrichene Zeit. -/
def mitteilungRechtzeitig (v : Verstrichen) : Ergebnis :=
  if v.innerhalb 2 then .offen else .nein

/-- Art. 3 Abs. 3 Unterabs. 1 Satz 3: weiterer Dienst eines bereits benannten Torwächters; hier
    gilt nur die Zwei-Monats-Frist. -/
def mitteilungWeitererDienstRechtzeitig (v : Verstrichen) : Ergebnis :=
  if v.innerhalb 2 then .ja else .nein

/-- Art. 3 Abs. 4: Ist die Benennung rechtzeitig? `arbeitstage` sind die seit Erhalt der
    vollständigen Angaben verstrichenen Arbeitstage. -/
def benennungRechtzeitig (arbeitstage : Nat) : Ergebnis :=
  if arbeitstage ≤ 45 then .offen else .nein

theorem mitteilung_genau_zwei_monate : mitteilungRechtzeitig ⟨2, 0⟩ = .offen := rfl
theorem mitteilung_einen_tag_zu_spaet : mitteilungRechtzeitig ⟨2, 1⟩ = .nein := rfl
theorem mitteilung_nach_einer_woche : mitteilungRechtzeitig ⟨0, 7⟩ = .offen := rfl

/-- Art. 3 Abs. 3 bestätigt nie allein die Rechtzeitigkeit; dafür braucht es die Wertung
    „unverzüglich“. -/
theorem mitteilung_nie_ja (v : Verstrichen) : mitteilungRechtzeitig v ≠ .ja := by
  unfold mitteilungRechtzeitig; split <;> decide

theorem weiterer_dienst_bestimmt (v : Verstrichen) :
    (mitteilungWeitererDienstRechtzeitig v).bestimmt = true := by
  unfold mitteilungWeitererDienstRechtzeitig; split <;> rfl

theorem weiterer_dienst_grenze : mitteilungWeitererDienstRechtzeitig ⟨2, 0⟩ = .ja := rfl
theorem weiterer_dienst_zu_spaet : mitteilungWeitererDienstRechtzeitig ⟨2, 1⟩ = .nein := rfl

theorem benennung_45_arbeitstage : benennungRechtzeitig 45 = .offen := rfl
theorem benennung_46_arbeitstage : benennungRechtzeitig 46 = .nein := rfl

/-! ## Benennung (Art. 3 Abs. 4, 5 und 8) -/

/-- Sachlage für die Benennung. -/
structure Sachlage where
  unternehmen : Unternehmen
  /-- Das Unternehmen hat mit seiner Mitteilung Argumente nach Art. 3 Abs. 5 vorgebracht. -/
  widerlegungVorgebracht : Bool
deriving Repr

/-- Das Unternehmen stellt mindestens einen zentralen Plattformdienst bereit (Art. 2 Nr. 2,
    bei Online-Werbediensten mit Buchst. j). -/
def hatZentralenDienst (u : Unternehmen) : Prop := ∃ d ∈ u.dienste, istZentral u d

instance (u : Unternehmen) : Decidable (hatZentralenDienst u) :=
  inferInstanceAs (Decidable (∃ d ∈ u.dienste, _))

theorem alleSchwellen_hatZentralenDienst {l : LesartA} {u : Unternehmen}
    (h : alleSchwellen l u) : hatZentralenDienst u :=
  have ⟨_, d, hd, hz, _⟩ := h
  ⟨d, hd, hz⟩

/-- Ist das Unternehmen als Torwächter zu benennen? -/
def benennung (l : LesartA) (s : Sachlage) : Ergebnis :=
  if ¬ hatZentralenDienst s.unternehmen then .nein
  else if alleSchwellen l s.unternehmen then
    (if s.widerlegungVorgebracht then .offen else .ja)
  else .offen

/-- `ja` genau dann, wenn alle Schwellen erreicht sind und keine Widerlegung vorgebracht ist. -/
theorem benennung_ja_iff (l : LesartA) (s : Sachlage) :
    benennung l s = .ja ↔ alleSchwellen l s.unternehmen ∧ s.widerlegungVorgebracht = false := by
  unfold benennung
  by_cases h0 : hatZentralenDienst s.unternehmen
  · by_cases ha : alleSchwellen l s.unternehmen
    · cases s.widerlegungVorgebracht <;> simp [h0, ha]
    · simp [h0, ha]
  · have ha : ¬ alleSchwellen l s.unternehmen := fun h => h0 (alleSchwellen_hatZentralenDienst h)
    simp [h0, ha]

/-- `nein` genau dann, wenn das Unternehmen keinen zentralen Plattformdienst bereitstellt
    (Art. 3 Abs. 1 Buchst. b, Art. 2 Nr. 1). -/
theorem benennung_nein_iff (l : LesartA) (s : Sachlage) :
    benennung l s = .nein ↔ ¬ hatZentralenDienst s.unternehmen := by
  unfold benennung
  by_cases h0 : hatZentralenDienst s.unternehmen
  · by_cases ha : alleSchwellen l s.unternehmen
    · cases s.widerlegungVorgebracht <;> simp [h0, ha]
    · simp [h0, ha]
  · simp [h0]

/-- Art. 3 Abs. 8: Wer einen zentralen Plattformdienst bereitstellt, die Schwellen aber nicht
    erreicht, wird nicht schon deshalb verneint; die Kommission bewertet qualitativ. -/
theorem unter_schwellen_offen (l : LesartA) (s : Sachlage) (h0 : hatZentralenDienst s.unternehmen)
    (ha : ¬ alleSchwellen l s.unternehmen) : benennung l s = .offen := by
  simp [benennung, h0, ha]

/-- Art. 3 Abs. 5: Mit Widerlegungsargumenten bleibt die Benennung offen. -/
theorem widerlegung_offen (l : LesartA) (s : Sachlage) (ha : alleSchwellen l s.unternehmen)
    (hw : s.widerlegungVorgebracht = true) : benennung l s = .offen := by
  simp [benennung, alleSchwellen_hatZentralenDienst ha, ha, hw]

/-- Monotonie: Ist die Benennung geboten, bleibt sie es bei mehr Umsatz, Marktwert oder
    Nutzern. -/
theorem benennung_mono (l : LesartA) {s s' : Sachlage} (h : s.unternehmen.le s'.unternehmen)
    (hw : s'.widerlegungVorgebracht = s.widerlegungVorgebracht) :
    benennung l s = .ja → benennung l s' = .ja := by
  rw [benennung_ja_iff, benennung_ja_iff, hw]
  exact fun ⟨ha, hw'⟩ => ⟨alleSchwellen_mono l h ha, hw'⟩

/-- Beispiel: Das Unternehmen genau an den Schwellen ohne Widerlegung ist zu benennen. -/
theorem beispiel_benennung (l : LesartA) :
    benennung l ⟨Beispiel.genauAnDerSchwelle, false⟩ = .ja :=
  (benennung_ja_iff l _).mpr ⟨Beispiel.genau_an_der_schwelle l, rfl⟩

/-- Beispiel: dasselbe mit Widerlegungsargumenten bleibt offen. -/
theorem beispiel_widerlegung (l : LesartA) :
    benennung l ⟨Beispiel.genauAnDerSchwelle, true⟩ = .offen :=
  widerlegung_offen l _ (Beispiel.genau_an_der_schwelle l) rfl

/-- Beispiel: einen Cent unter der Umsatzschwelle bleibt die Benennung offen (Abs. 8). -/
theorem beispiel_ein_cent_darunter (l : LesartA) :
    benennung l ⟨Beispiel.einCentDarunter, false⟩ = .offen :=
  unter_schwellen_offen l _ ⟨Beispiel.dienstGenau, by simp [Beispiel.einCentDarunter,
      Beispiel.genauAnDerSchwelle], rfl⟩
    (fun h => Beispiel.ein_cent_darunter l h.1)

/-- Beispiel: Ein Unternehmen ohne zentralen Plattformdienst ist nicht zu benennen, gleich wie
    hoch sein Umsatz ist. -/
theorem beispiel_ohne_dienst (l : LesartA) (umsatz : DreiJahre) (wert : Cent) (w : Bool) :
    benennung l ⟨⟨umsatz, wert, []⟩, w⟩ = .nein := by
  simp [benennung, hatZentralenDienst]

/-- Beispiel: Ein reiner Online-Werbedienst ist kein zentraler Plattformdienst (Art. 2 Nr. 2
    Buchst. j); auch mit sehr hohem Umsatz keine Benennung. -/
theorem beispiel_nur_werbedienst (l : LesartA) (w : Bool) :
    benennung l ⟨{ Beispiel.genauAnDerSchwelle with
      dienste := [{ Beispiel.dienstGenau with art := .onlineWerbedienst }] }, w⟩ = .nein := by
  rw [benennung_nein_iff]
  intro ⟨d, hd, hz⟩
  simp only [List.mem_singleton] at hd
  subst hd
  simp [istZentral, Plattformdienst.zentral] at hz

/-! ## Qualitative Benennung (Art. 3 Abs. 8 Unterabs. 2) -/

/-- Die Aspekte, die die Kommission nach Art. 3 Abs. 8 Unterabs. 2 berücksichtigt („einige oder
    alle“). Ihre Gewichtung ist Wertung der Kommission. -/
inductive Abs8Aspekt where
  /-- Buchst. a: Größe, Umsatz, Marktkapitalisierung, Tätigkeiten, Position -/
  | groesse
  /-- Buchst. b: Zahl der gewerblichen Nutzer und Endnutzer -/
  | nutzerzahl
  /-- Buchst. c: Netzwerkeffekte und Datenvorteile -/
  | netzwerkeffekte
  /-- Buchst. d: Skalen- und Verbundeffekte -/
  | skaleneffekte
  /-- Buchst. e: Bindung von Nutzern, Wechselkosten -/
  | bindung
  /-- Buchst. f: konglomeratsartige Struktur oder vertikale Integration -/
  | konglomerat
  /-- Buchst. g: sonstige strukturelle Merkmale -/
  | sonstige
deriving DecidableEq, Repr

def Abs8Aspekt.alle : List Abs8Aspekt :=
  [.groesse, .nutzerzahl, .netzwerkeffekte, .skaleneffekte, .bindung, .konglomerat, .sonstige]

theorem Abs8Aspekt.alle_laenge : Abs8Aspekt.alle.length = 7 := rfl

def art3_8_g : Zitat := zitat "32022R1925" "Art. 3 Abs. 8 Buchst. g"
  "sonstige strukturelle Geschäfts- oder Dienstmerkmale."

/-! ## Erfüllungsfrist (Art. 3 Abs. 10) -/

/-- Art. 3 Abs. 10: Ist die Frist zur Erfüllung der Pflichten aus Art. 5 bis 7 abgelaufen? `v`
    ist die seit Aufführung des Dienstes im Benennungsbeschluss verstrichene Zeit. -/
def erfuellungsfristAbgelaufen (v : Verstrichen) : Bool := !(v.innerhalb 6)

theorem frist_sechs_monate_genau : erfuellungsfristAbgelaufen ⟨6, 0⟩ = false := rfl
theorem frist_sechs_monate_ein_tag : erfuellungsfristAbgelaufen ⟨6, 1⟩ = true := rfl
theorem frist_fuenf_monate : erfuellungsfristAbgelaufen ⟨5, 30⟩ = false := rfl

/-! ## Überprüfung (Art. 4) -/

/-- Art. 4 Abs. 1: Darf die Kommission einen Benennungsbeschluss nach Abs. 1 überprüfen, ändern
    oder aufheben? Ob sich der Sachverhalt „in einem wesentlichen Punkt“ geändert hat (Buchst. a)
    oder die Angaben unvollständig, unrichtig oder irreführend waren (Buchst. b), wird als
    Parameter übergeben. Ob sie es tut, ist Ermessen („kann“) und nicht modelliert. -/
def aenderungNachArt4Abs1 (wesentlicheAenderung fehlerhafteAngaben : Bool) : Ergebnis :=
  if wesentlicheAenderung || fehlerhafteAngaben then .ja else .nein

theorem art4_1_ohne_grund : aenderungNachArt4Abs1 false false = .nein := rfl
theorem art4_1_buchst_a : aenderungNachArt4Abs1 true false = .ja := rfl
theorem art4_1_buchst_b : aenderungNachArt4Abs1 false true = .ja := rfl

/-- Art. 4 Abs. 2 Unterabs. 1: Ist die regelmäßige Überprüfung eines Torwächters noch innerhalb
    der Drei-Jahres-Frist? `v` ist die seit der letzten Überprüfung oder der Benennung
    verstrichene Zeit (welcher Zeitpunkt maßgeblich ist, lässt der Wortlaut offen). -/
def ueberpruefungInFrist (v : Verstrichen) : Bool := v.innerhalb 36

/-- Art. 4 Abs. 2 Unterabs. 2: Überprüfung neuer Unternehmen mindestens einmal jährlich. -/
def jaehrlicheUeberpruefungInFrist (v : Verstrichen) : Bool := v.innerhalb 12

theorem ueberpruefung_drei_jahre_genau : ueberpruefungInFrist ⟨36, 0⟩ = true := rfl
theorem ueberpruefung_drei_jahre_ein_tag : ueberpruefungInFrist ⟨36, 1⟩ = false := rfl
theorem jaehrlich_genau_zwoelf_monate : jaehrlicheUeberpruefungInFrist ⟨12, 0⟩ = true := rfl
theorem jaehrlich_zwoelf_monate_ein_tag : jaehrlicheUeberpruefungInFrist ⟨12, 1⟩ = false := rfl
theorem jaehrlich_dreizehn_monate : jaehrlicheUeberpruefungInFrist ⟨13, 0⟩ = false := rfl

/-- Die jährliche Frist ist strenger als die dreijährige. -/
theorem jaehrlich_strenger (v : Verstrichen) (h : jaehrlicheUeberpruefungInFrist v = true) :
    ueberpruefungInFrist v = true :=
  Verstrichen.innerhalb_mono (by decide) h

end EuLawLean.DMA
