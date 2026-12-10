import EuLawLean.DSA.Begriffe

/-!
# Ausnahmen für Kleinst- und Kleinunternehmen (Art. 15 Abs. 2, Art. 19, Art. 29 DSA)

Rechtsakt: Verordnung (EU) 2022/2065 (DSA), Amtsblattfassung ABl. L 277 vom 27. 10. 2022
(CELEX `32022R2065`).

Modelliert, jeweils nach dem Wortlaut:
* Art. 15 Abs. 2: Kleinst- und Kleinunternehmen sind von der Transparenzberichtspflicht nach
  Art. 15 Abs. 1 ausgenommen, wenn sie nicht als sehr große Online-Plattform gelten. Eine
  Übergangszeit nach Verlust des Status sieht Art. 15 Abs. 2 nicht vor.
* Art. 19: Abschnitt 3 (Art. 19 bis 28) gilt mit Ausnahme von Art. 24 Abs. 3 nicht für Anbieter
  von Online-Plattformen, die Kleinst- oder Kleinunternehmen sind; nach Verlust des Status bleibt
  die Ausnahme zwölf Monate erhalten, außer für sehr große Online-Plattformen; Abs. 2 nimmt sehr
  große Online-Plattformen ganz aus der Ausnahme heraus.
* Art. 29: dieselbe Struktur für Abschnitt 4 (Art. 29 bis 32, Plattformen für Fernabsatzverträge),
  ohne Rückausnahme für einzelne Absätze.

Lesarten zu Art. 15 Abs. 2: Der Wortlaut nimmt nur sehr große Online-*Plattformen* von der
Ausnahme aus, nicht sehr große Online-*Suchmaschinen*. `Lesart15.wortlaut` folgt dem;
`Lesart15.systematisch` behandelt sehr große Suchmaschinen wie sehr große Plattformen, weil Art. 42
Abs. 1 beiden die Veröffentlichung der „in Artikel 15 genannten Berichte“ auferlegt.

Nicht modelliert: wann ein Unternehmen Kleinst- oder Kleinunternehmen ist und wann es den Status
nach Art. 4 Abs. 2 der Empfehlung 2003/361/EG verliert (Mitarbeiterzahl, Umsatz, Bilanzsumme,
zwei aufeinanderfolgende Geschäftsjahre, verbundene Unternehmen). Der Status ist Eingabe. Monate
seit dem Verlust zählen als volle Monate; „in den 12 Monaten nach dem Verlust“ ist mit weniger als
zwölf vollen Monaten erfüllt.
-/

namespace EuLawLean.DSA

open EuLawLean

def art15_2 : Zitat := zitat "32022R2065" "Art. 15 Abs. 2"
  "Absatz 1 des vorliegenden Artikels gilt nicht für Anbieter von Vermittlungsdiensten, bei denen es \
  sich um Kleinst- oder Kleinunternehmen gemäß der Empfehlung 2003/361/EG handelt und die nicht als \
  sehr große Online-Plattform im Sinne von Artikel 33 dieser Verordnung gelten."

def art19_1_1 : Zitat := zitat "32022R2065" "Art. 19 Abs. 1 UAbs. 1"
  "Der vorliegende Abschnitt gilt mit Ausnahme von Artikel 24 Absatz 3 nicht für Anbieter von \
  Online-Plattformen, bei denen es sich um Kleinst- oder Kleinunternehmen gemäß der Empfehlung \
  2003/361/EG handelt."

def art19_1_2 : Zitat := zitat "32022R2065" "Art. 19 Abs. 1 UAbs. 2"
  "Wenn Unternehmen den Status eines Kleinst- oder Kleinunternehmens gemäß der Empfehlung \
  2003/361/EG verlieren, findet der vorliegende Abschnitt mit Ausnahme von Artikel 24 Absatz 3 auch \
  in den 12 Monaten nach dem Verlust dieses Status gemäß Artikel 4 Absatz 2 der Empfehlung keine \
  Anwendung auf Anbieter von Online-Plattformen, es sei denn, sie sind sehr große \
  Online-Plattformen im Sinne des Artikels 33."

def art19_2 : Zitat := zitat "32022R2065" "Art. 19 Abs. 2"
  "Abweichend von Absatz 1 findet der vorliegende Abschnitt Anwendung auf Anbieter von \
  Online-Plattformen, die im Sinne des Artikels 33 als sehr große Online-Plattformen eingestuft \
  wurden, unabhängig davon, ob sie als Kleinst- oder Kleinunternehmen gelten."

def art29_1_1 : Zitat := zitat "32022R2065" "Art. 29 Abs. 1 UAbs. 1"
  "Der vorliegende Abschnitt gilt nicht für Anbieter von Online-Plattformen, die Verbrauchern den \
  Abschluss von Fernabsatzverträgen mit Unternehmern ermöglichen, bei denen es sich um Kleinst- \
  oder Kleinunternehmen gemäß der Empfehlung 2003/361/EG handelt."

def art29_1_2 : Zitat := zitat "32022R2065" "Art. 29 Abs. 1 UAbs. 2"
  "Wenn Unternehmen den Status eines Kleinst- oder Kleinunternehmens gemäß der Empfehlung \
  2003/361/EG verlieren, findet der vorliegende Abschnitt auch in den 12 Monaten nach dem Verlust \
  dieses Status gemäß Artikel 4 Absatz 2 der Empfehlung keine Anwendung auf Anbieter von \
  Online-Plattformen, die Verbrauchern den Abschluss von Fernabsatzverträgen mit Unternehmern \
  ermöglichen, es sei denn, sie sind sehr große Online-Plattformen im Sinne des Artikels 33."

def art29_2 : Zitat := zitat "32022R2065" "Art. 29 Abs. 2"
  "Abweichend von Absatz 1 findet der vorliegende Abschnitt Anwendung auf Anbieter von \
  Online-Plattformen, die Verbrauchern den Abschluss von Fernabsatzverträgen mit Unternehmern \
  ermöglichen, die im Sinne des Artikels 33 als sehr große Online-Plattformen eingestuft wurden, \
  unabhängig davon, ob sie als Kleinst- oder Kleinunternehmen gelten."

/-- Status nach der Empfehlung 2003/361/EG. -/
inductive KmuStatus where
  /-- Kleinst- oder Kleinunternehmen. -/
  | kleinOderKleinst
  /-- Status vor `monate` vollen Monaten verloren (Art. 4 Abs. 2 der Empfehlung). -/
  | verloren (monate : Nat)
  /-- Weder Kleinst- noch Kleinunternehmen und keine laufende Übergangszeit. -/
  | kein
deriving DecidableEq, Repr

/-- Lesarten zu Art. 15 Abs. 2 (siehe Dateikopf). -/
inductive Lesart15 where
  | wortlaut
  | systematisch
deriving DecidableEq, Repr

/-- Art. 15 Abs. 2: Ist der Anbieter von Art. 15 Abs. 1 ausgenommen? -/
def art15Ausgenommen (l : Lesart15) (k : KmuStatus) (s : Stufe) : Bool :=
  k == .kleinOderKleinst &&
    match l with
    | .wortlaut => s != .sehrGrossePlattform
    | .systematisch => !s.sehrGross

/-- Die Übergangszeit von zwölf Monaten (Art. 19 Abs. 1 UAbs. 2, Art. 29 Abs. 1 UAbs. 2). -/
def inUebergangszeit : KmuStatus → Bool
  | .verloren m => decide (m < 12)
  | _ => false

/-- Art. 19 Abs. 1 und 2: Ist eine Online-Plattform von Abschnitt 3 (außer Art. 24 Abs. 3)
    ausgenommen? Nur für Online-Plattformen; sehr große Online-Plattformen nie. -/
def abschnitt3Ausgenommen (k : KmuStatus) (s : Stufe) : Bool :=
  s == .plattform && (k == .kleinOderKleinst || inUebergangszeit k)

/-- Art. 29 Abs. 1 und 2: Ist eine Plattform für Fernabsatzverträge von Abschnitt 4 ausgenommen?
    Gleiche Struktur wie Art. 19. -/
def abschnitt4Ausgenommen (k : KmuStatus) (s : Stufe) : Bool :=
  s == .plattform && (k == .kleinOderKleinst || inUebergangszeit k)

/-! ## Beispiele und Grenzfälle -/

theorem kmu_plattform_ausgenommen : abschnitt3Ausgenommen .kleinOderKleinst .plattform = true :=
  rfl

/-- Art. 19 Abs. 2: Eine sehr große Online-Plattform bleibt verpflichtet, auch als Kleinunternehmen. -/
theorem kmu_sehr_gross_verpflichtet :
    abschnitt3Ausgenommen .kleinOderKleinst .sehrGrossePlattform = false := rfl

theorem kein_kmu_verpflichtet : abschnitt3Ausgenommen .kein .plattform = false := rfl

/-- Grenzfall Übergangszeit: elf volle Monate nach Verlust noch ausgenommen, zwölf nicht mehr. -/
theorem uebergang_elf_monate : abschnitt3Ausgenommen (.verloren 11) .plattform = true := rfl
theorem uebergang_zwoelf_monate : abschnitt3Ausgenommen (.verloren 12) .plattform = false := rfl

/-- Die Übergangszeit hilft sehr großen Online-Plattformen nicht. -/
theorem uebergang_nicht_fuer_sehr_grosse :
    abschnitt3Ausgenommen (.verloren 0) .sehrGrossePlattform = false := rfl

/-- Abschnitt 3 richtet sich an Plattformen; für Suchmaschinen gibt es keine Ausnahme nach Art. 19. -/
theorem suchmaschine_nicht_nach_art19 :
    abschnitt3Ausgenommen .kleinOderKleinst .suchmaschine = false := rfl

theorem kmu_marktplatz_ausgenommen : abschnitt4Ausgenommen .kleinOderKleinst .plattform = true :=
  rfl
theorem kmu_sehr_grosser_marktplatz_verpflichtet :
    abschnitt4Ausgenommen .kleinOderKleinst .sehrGrossePlattform = false := rfl
theorem marktplatz_uebergang : abschnitt4Ausgenommen (.verloren 5) .plattform = true := rfl

/-- Art. 15 Abs. 2 gilt für alle Stufen außer sehr großen Plattformen, auch für Hostingdienste. -/
theorem art15_kmu_hosting (l : Lesart15) : art15Ausgenommen l .kleinOderKleinst .hosting = true := by
  cases l <;> rfl

theorem art15_kmu_sehr_grosse_plattform (l : Lesart15) :
    art15Ausgenommen l .kleinOderKleinst .sehrGrossePlattform = false := by
  cases l <;> rfl

/-- Art. 15 Abs. 2 kennt keine Übergangszeit: Mit dem Verlust des Status endet die Ausnahme. -/
theorem art15_ohne_uebergang (l : Lesart15) (m : Nat) (s : Stufe) :
    art15Ausgenommen l (.verloren m) s = false := by
  cases l <;> rfl

/-- Lesarten: Für eine sehr große Suchmaschine, die Kleinunternehmen ist, gehen sie auseinander. -/
theorem art15_suchmaschine_wortlaut :
    art15Ausgenommen .wortlaut .kleinOderKleinst .sehrGrosseSuchmaschine = true := rfl
theorem art15_suchmaschine_systematisch :
    art15Ausgenommen .systematisch .kleinOderKleinst .sehrGrosseSuchmaschine = false := rfl

/-! ## Antitonie: höhere Stufe, weniger Ausnahme -/

theorem art15Ausgenommen_antiton (l : Lesart15) (k : KmuStatus) (a b : Stufe)
    (h : Stufe.unter a b = true) (hb : art15Ausgenommen l k b = true) :
    art15Ausgenommen l k a = true := by
  cases l <;> cases a <;> cases b <;> simp_all [art15Ausgenommen, Stufe.unter, Stufe.sehrGross]

theorem abschnitt3Ausgenommen_antiton (k : KmuStatus) (a b : Stufe)
    (h : Stufe.unter a b = true) (ha : a.istPlattform = true)
    (hb : abschnitt3Ausgenommen k b = true) : abschnitt3Ausgenommen k a = true := by
  cases a <;> cases b <;> simp_all [abschnitt3Ausgenommen, Stufe.unter, Stufe.istPlattform]

theorem abschnitt4Ausgenommen_antiton (k : KmuStatus) (a b : Stufe)
    (h : Stufe.unter a b = true) (ha : a.istPlattform = true)
    (hb : abschnitt4Ausgenommen k b = true) : abschnitt4Ausgenommen k a = true := by
  cases a <;> cases b <;> simp_all [abschnitt4Ausgenommen, Stufe.unter, Stufe.istPlattform]

/-- Ohne KMU-Status gibt es keine Ausnahme. -/
theorem kein_kmu_keine_ausnahme (l : Lesart15) (s : Stufe) :
    art15Ausgenommen l .kein s = false ∧ abschnitt3Ausgenommen .kein s = false ∧
      abschnitt4Ausgenommen .kein s = false := by
  cases l <;> simp [art15Ausgenommen, abschnitt3Ausgenommen, abschnitt4Ausgenommen,
    inUebergangszeit]

end EuLawLean.DSA
