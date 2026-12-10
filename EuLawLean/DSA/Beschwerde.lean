import EuLawLean.DSA.Fristen

/-!
# Internes Beschwerdemanagement und Streitbeilegung (Art. 20, Art. 21 Abs. 2 DSA)

Rechtsakt: Verordnung (EU) 2022/2065 (DSA), Amtsblattfassung ABl. L 277 vom 27. 10. 2022
(CELEX `32022R2065`).

Modelliert:
* Art. 20 Abs. 1: Welche Entscheidungen beschwerdefähig sind (Buchst. a bis d bei Begründung mit
  Rechtswidrigkeit oder AGB-Verstoß; außerdem die Entscheidung nach Erhalt einer Meldung).
* Art. 20 Abs. 1 und 2: Mindestfrist von sechs Monaten ab dem Tag, an dem der Nutzer von der
  Entscheidung in Kenntnis gesetzt wird. Innerhalb der Frist muss die Plattform die Beschwerde
  zulassen (`ja`); danach entscheidet Art. 20 nicht (`offen`), weil der Anbieter eine längere Frist
  vorsehen darf („mindestens“).
* Art. 20 Abs. 6: Die Entscheidung über die Beschwerde darf nicht allein mit automatisierten
  Mitteln und nicht ohne Aufsicht qualifizierten Personals getroffen werden.
* Art. 21 Abs. 2 UAbs. 3: Die außergerichtliche Streitbeilegungsstelle entscheidet nicht bindend.

Lesarten zu Art. 20 Abs. 2 („gilt als Beginn des … Zeitraums“): `Lesart20.fristenVO` rechnet nach
der Verordnung (EWG, Euratom) Nr. 1182/71 (Tag der Kenntnis zählt nicht mit, Fristende am Tag mit
derselben Zahl sechs Monate später). `Lesart20.tagZaehltMit` liest Art. 20 Abs. 2 so, dass der Tag
der Kenntnis der erste Fristtag ist; die Frist endet dann einen Tag früher. Die Lesarten trennt nur
der letzte Tag.

Nicht modelliert: der persönliche Anwendungsbereich (Online-Plattformen, die nicht nach Art. 19
als Kleinst- oder Kleinunternehmen ausgenommen sind, wird vorausgesetzt; siehe
`EuLawLean.DSA.Pflichten`), die Bearbeitungspflichten nach Art. 20 Abs. 3 bis 5 (Wertungen wie „zeitnah“,
„ausreichende Gründe“), die Zertifizierung von Streitbeilegungsstellen (Art. 21 Abs. 3 bis 9),
Gebühren und gerichtlicher Rechtsschutz.
-/

namespace EuLawLean.DSA

open EuLawLean Datum

def art20_1_zeitraum : Zitat := zitat "32022R2065" "Art. 20 Abs. 1"
  "während eines Zeitraums von mindestens sechs Monaten nach einer Entscheidung gemäß diesem \
  Absatz Zugang zu einem wirksamen internen Beschwerdemanagementsystem, das eine elektronische und \
  kostenlose Einreichung von Beschwerden gegen die Entscheidung des Anbieters einer Online-Plattform \
  nach Erhalt der Meldung oder gegen folgende Entscheidungen des Anbieters einer Online-Plattform \
  ermöglicht, die damit begründet worden sind, dass die von den Nutzern bereitgestellten \
  Informationen rechtswidrige Inhalte darstellen oder mit den allgemeinen Geschäftsbedingungen der \
  Plattform unvereinbar sind:"

def art20_2 : Zitat := zitat "32022R2065" "Art. 20 Abs. 2"
  "Der Tag, an dem der Nutzer gemäß Artikel 16 Absatz 5 oder Artikel 17 von der Entscheidung in \
  Kenntnis gesetzt wird, gilt als Beginn des in Absatz 1 des vorliegenden Artikels genannten \
  Zeitraums von mindestens sechs Monaten."

def art20_6 : Zitat := zitat "32022R2065" "Art. 20 Abs. 6"
  "Die Anbieter von Online-Plattformen stellen sicher, dass die in Absatz 5 genannten Entscheidungen \
  unter der Aufsicht angemessen qualifizierten Personals und nicht allein mit automatisierten \
  Mitteln getroffen werden."

def art21_2_3 : Zitat := zitat "32022R2065" "Art. 21 Abs. 2 UAbs. 3"
  "Die zugelassene außergerichtliche Streitbeilegungsstelle ist nicht befugt, den Parteien eine \
  bindende Streitbeilegung aufzuerlegen."

/-- Gegenstand der Entscheidung der Plattform (Art. 20 Abs. 1). -/
inductive Entscheidungsgegenstand where
  /-- Buchst. a: Entfernung, Sperrung, Beschränkung der Anzeige. -/
  | inhalt
  /-- Buchst. b: Aussetzung oder Beendigung des Dienstes. -/
  | dienst
  /-- Buchst. c: Aussetzung oder Schließung des Kontos. -/
  | konto
  /-- Buchst. d: Geldzahlungen und Monetarisierung. -/
  | geldzahlungen
  /-- Entscheidung nach Erhalt einer Meldung (auch: nicht tätig zu werden). -/
  | nachMeldung
  /-- Andere Entscheidung. -/
  | sonstige
deriving DecidableEq, Repr

/-- Begründung der Entscheidung. -/
inductive Begruendungsart where
  | rechtswidrig
  | agbWidrig
  | sonstige
deriving DecidableEq, Repr

/-- Art. 20 Abs. 1: Ist die Entscheidung beschwerdefähig? -/
def beschwerdefaehig : Entscheidungsgegenstand → Begruendungsart → Bool
  | .nachMeldung, _ => true
  | .sonstige, _ => false
  | _, .sonstige => false
  | _, _ => true

/-- Lesarten zu Art. 20 Abs. 2 (siehe Dateikopf). -/
inductive Lesart20 where
  | fristenVO
  | tagZaehltMit
deriving DecidableEq, Repr

/-- Letzter Tag der Mindestfrist. -/
def letzterFristtag (l : Lesart20) (kenntnis : Datum) : Datum :=
  match l with
  | .fristenVO => kenntnis.plusMonate 6
  | .tagZaehltMit => (kenntnis.plusMonate 6).vortag

/-- Verlangt Art. 20, dass die Plattform die am Tag `einreichung` eingelegte Beschwerde zulässt? -/
def zugangGeschuldet (l : Lesart20) (g : Entscheidungsgegenstand) (b : Begruendungsart)
    (kenntnis einreichung : Datum) : Ergebnis :=
  if !beschwerdefaehig g b then .nein
  else if einreichung.amOderVor (letzterFristtag l kenntnis) then .ja
  else .offen

/-- Beispiel: Sperrung eines Beitrags wegen AGB-Verstoßes, mitgeteilt am 15. 1. 2025. -/
def mitteilung : Datum := ⟨2025, 1, 15⟩

theorem fuenf_monate_spaeter (l : Lesart20) :
    zugangGeschuldet l .inhalt .agbWidrig mitteilung ⟨2025, 6, 15⟩ = .ja := by cases l <;> rfl

theorem vorletzter_tag (l : Lesart20) :
    zugangGeschuldet l .inhalt .agbWidrig mitteilung ⟨2025, 7, 14⟩ = .ja := by cases l <;> rfl

/-- Grenzfall 15. 7. 2025: Die Lesarten gehen auseinander. -/
theorem grenztag_fristenVO :
    zugangGeschuldet .fristenVO .inhalt .agbWidrig mitteilung ⟨2025, 7, 15⟩ = .ja := rfl
theorem grenztag_tagZaehltMit :
    zugangGeschuldet .tagZaehltMit .inhalt .agbWidrig mitteilung ⟨2025, 7, 15⟩ = .offen := rfl

/-- Nach Ablauf der Mindestfrist entscheidet Art. 20 nicht mehr: Die AGB können länger sein. -/
theorem nach_frist_offen (l : Lesart20) :
    zugangGeschuldet l .inhalt .agbWidrig mitteilung ⟨2025, 7, 16⟩ = .offen := by cases l <;> rfl

/-- Kontosperrung wegen Rechtswidrigkeit ist beschwerdefähig. -/
theorem konto_beschwerdefaehig (l : Lesart20) :
    zugangGeschuldet l .konto .rechtswidrig mitteilung ⟨2025, 2, 1⟩ = .ja := by cases l <;> rfl

/-- Meldende Personen können sich auch gegen Untätigkeit nach einer Meldung beschweren. -/
theorem untaetigkeit_nach_meldung (l : Lesart20) :
    zugangGeschuldet l .nachMeldung .sonstige mitteilung ⟨2025, 2, 1⟩ = .ja := by cases l <;> rfl

/-- Eine aus anderen Gründen getroffene Entscheidung fällt nicht unter Art. 20 Abs. 1. -/
theorem andere_begruendung (l : Lesart20) (k e : Datum) :
    zugangGeschuldet l .inhalt .sonstige k e = .nein := by cases l <;> rfl

theorem sonstige_entscheidung (l : Lesart20) (b : Begruendungsart) (k e : Datum) :
    zugangGeschuldet l .sonstige b k e = .nein := by cases l <;> cases b <;> rfl

/-- Art. 20 bejaht nie mehr als die Mindestfrist: Die Lesart `tagZaehltMit` ist strenger. -/
theorem tagZaehltMit_strenger (g : Entscheidungsgegenstand) (b : Begruendungsart) (k e : Datum)
    (hj : 1 ≤ k.jahr) (h : zugangGeschuldet .tagZaehltMit g b k e = .ja) :
    zugangGeschuldet .fristenVO g b k e = .ja := by
  have hv : ((k.plusMonate 6).vortag).amOderVor (k.plusMonate 6) = true :=
    vortag_amOderVor _ (Nat.le_trans hj (plusMonate_jahr k 6))
  unfold zugangGeschuldet letzterFristtag at *
  cases hb : beschwerdefaehig g b
  · simp [hb] at h
  · cases he : e.amOderVor (k.plusMonate 6).vortag
    · simp [hb, he] at h
    · simp [amOderVor_trans _ _ _ he hv]

/-! ## Art. 20 Abs. 6: menschliche Aufsicht -/

/-- Art der Entscheidungsfindung über die Beschwerde. -/
structure Beschwerdeentscheidung where
  alleinAutomatisiert : Bool
  aufsichtQualifiziertesPersonal : Bool
deriving Repr

/-- Art. 20 Abs. 6: Genügt das Verfahren? Allein automatisiert oder ohne Aufsicht: `nein`. Sonst
    hängt die Rechtmäßigkeit an Art. 20 Abs. 4 und 5 (`offen`). -/
def art20_6Erfuellt (e : Beschwerdeentscheidung) : Ergebnis :=
  if e.alleinAutomatisiert || !e.aufsichtQualifiziertesPersonal then .nein else .offen

theorem vollautomatisch_unzulaessig : art20_6Erfuellt ⟨true, true⟩ = .nein := rfl
theorem ohne_aufsicht_unzulaessig : art20_6Erfuellt ⟨false, false⟩ = .nein := rfl
theorem mit_aufsicht_offen : art20_6Erfuellt ⟨false, true⟩ = .offen := rfl

/-! ## Art. 21 Abs. 2 UAbs. 3: keine bindende Streitbeilegung -/

/-- Kann die Streitbeilegungsstelle den Parteien eine bindende Entscheidung auferlegen? -/
def streitbeilegungBindend : Ergebnis := .nein

theorem streitbeilegung_nicht_bindend : streitbeilegungBindend = .nein := rfl

end EuLawLean.DSA
