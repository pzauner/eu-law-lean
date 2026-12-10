import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# PPWR: Stoffe, Recyclingfähigkeit und Mindestrezyklatanteil (Art. 5, 6, 7 VO (EU) 2025/40)

Fassung: Amtsblatt der EU L 2025/40 vom 22. 1. 2025 (`32025R0040`).

Modelliert:
* Art. 5 Abs. 4: Schwermetallgrenze (Summe Blei, Cadmium, Quecksilber, Chrom VI ≤ 100 mg/kg).
* Art. 5 Abs. 5: PFAS-Grenzwerte für Lebensmittelkontaktverpackungen ab 12. August 2026
  (25 ppb einzeln, 250 ppb Summe ohne polymere PFAS, 50 ppm gesamt inkl. polymere PFAS).
* Art. 6 Abs. 3, 10, 11 und Anhang II Tabelle 3: Leistungsstufen A (≥ 95 %), B (≥ 80 %), C (≥ 70 %)
  ab 2030, Wegfall von Stufe C ab 1. Januar 2038, Innovationsausnahme (bis 5 Jahre) und
  Ausnahmenkatalog nach Abs. 11 (Arznei-, Medizin-, Gefahrgut-, Holz-, Kork-, Textilverpackung).
* Art. 7 Abs. 1, 2, 4, 5: Mindestrezyklatanteil in Kunststoffverpackungen ab 2030 und ab 2040
  samt Bagatellausnahme für Kunststoffanteile unter 5 % des Gesamtgewichts.

Nicht modelliert:
* Delegierte Rechtsakte nach Art. 6 Abs. 4 („Design for Recycling“) und Durchführungsrechtsakte
  nach Art. 6 Abs. 5 („Recycled at Scale“, RaS-Stichtag ab 2035), da deren tatsächliches
  Inkrafttreten die Anwendung der Art.-6- und Art.-7-Fristen über „je nachdem, welcher Zeitpunkt
  der spätere ist“ nach hinten verschieben kann.
* Geschlossene Kreisläufe nach Entscheidungen 2001/171/EG und 2009/292/EG sowie
  Lebensmittelsicherheits-Ausnahmen nach Art. 7 Abs. 5 Buchstabe a und Marktausnahmen nach
  Art. 7 Abs. 13.
-/

namespace EuLawLean.PPWR

open EuLawLean

/-- Verordnung (EU) 2025/40 über Verpackungen und Verpackungsabfälle (PPWR). -/
def ppwrVO : Rechtsakt where
  celex := "32025R0040"
  kurz := "PPWR"
  titel := "Verordnung (EU) 2025/40 über Verpackungen und Verpackungsabfälle"
  fassung := "Amtsblatt vom 22. 1. 2025"

def art5_4 : Zitat := zitat "32025R0040" "Art. 5 Abs. 4"
  "darf die Summe der Konzentrationen von Blei, Cadmium, Quecksilber und sechswertigem Chrom aus \
  Stoffen in Verpackungen oder Verpackungsbestandteilen 100 mg/kg nicht überschreiten."

def art5_5 : Zitat := zitat "32025R0040" "Art. 5 Abs. 5"
  "Ab dem 12. August 2026 dürfen Verpackungen, die mit Lebensmitteln in Berührung kommen, nicht mehr \
  in Verkehr gebracht werden, wenn sie per- und polyfluorierte Alkylsubstanzen (PFAS) in einer \
  Konzentration von oder über folgenden Grenzwerten enthalten"

def art5_5_ppb : Zitat := zitat "32025R0040" "Art. 5 Abs. 5"
  "25 ppb für jedes im Rahmen einer gezielten Analyse der PFAS gemessene PFAS"

def art5_5_summe : Zitat := zitat "32025R0040" "Art. 5 Abs. 5"
  "250 ppb für die Summe der PFAS gemessen als die Summe aus der gezielten Analyse der PFAS"

def art5_5_ppm : Zitat := zitat "32025R0040" "Art. 5 Abs. 5"
  "50 ppm für PFAS (einschließlich polymere PFAS)"

def art6_3_stufen : Zitat := zitat "32025R0040" "Art. 6 Abs. 3"
  "Die Recyclingfähigkeit von Verpackungen ist in den Leistungsstufen für die Recyclingfähigkeit A, B \
  oder C gemäß Anhang II Tabelle 3 auszudrücken."

def art6_3_2038 : Zitat := zitat "32025R0040" "Art. 6 Abs. 3"
  "Unbeschadet des Absatzes 10 des vorliegenden Artikels dürfen Verpackungen ab dem 1. Januar 2038 nur \
  dann in Verkehr gebracht werden, wenn sie entsprechend der Leistungsstufen A oder B gemäß Anhang \
  II Tabelle 3 recyclingfähig sind."

def anhang2_tabelle3 : Zitat := zitat "32025R0040" "Anhang II"
  "Liegt die Leistungsstufe für die Recyclingfähigkeit einer Verpackungseinheit unter 70 %, so gilt \
  sie als die Leistungsstufen für die Recyclingfähigkeit nicht einhaltend und die Verpackung gilt daher \
  als technisch nicht recyclingfähig und ihr Inverkehrbringen wird beschränkt."

def art6_10_innovation : Zitat := zitat "32025R0040" "Art. 6 Abs. 10"
  "Abweichend von den Absätzen 2 und 3 dürfen innovative Verpackungen, die die Anforderungen gemäß \
  Absatz 2 nicht erfüllen, ab dem 1. Januar 2030 bis zu fünf Jahre ab dem Ablauf des \
  Kalenderjahres, in dem sie in Verkehr gebracht wurden, auf dem Markt bereitgestellt werden."

def art7_1_pet : Zitat := zitat "32025R0040" "Art. 7 Abs. 1"
  "30 % bei kontaktempfindlichen Verpackungen mit Polyethylenterephthalat (PET) als Hauptbestandteil, \
  ausgenommen Einweggetränkeflaschen aus Kunststoff;"

def art7_1_nichtPet : Zitat := zitat "32025R0040" "Art. 7 Abs. 1"
  "10 % bei kontaktempfindlichen Verpackungen aus anderen Kunststoffmaterialien als PET, \
  ausgenommen Einweggetränkeflaschen aus Kunststoff;"

def art7_1_flaschen : Zitat := zitat "32025R0040" "Art. 7 Abs. 1"
  "30 % bei Einweggetränkeflaschen aus Kunststoff;"

def art7_1_sonstige : Zitat := zitat "32025R0040" "Art. 7 Abs. 1"
  "35 % bei anderen als den unter den Buchstaben a, b und c des vorliegenden Absatzes genannten \
  Kunststoffverpackungen."

def art7_2_flaschen : Zitat := zitat "32025R0040" "Art. 7 Abs. 2"
  "65 % bei Einweggetränkeflaschen aus Kunststoff;"

def art7_5_bagatell : Zitat := zitat "32025R0040" "Art. 7 Abs. 5"
  "jedwede Kunststoffanteile, die weniger als 5 % des Gesamtgewichts der gesamten Verpackungseinheit \
  ausmachen."

/-- Vereinfachter Kalenderstichtag als JJJJMMTT-Zahl für Stichtagsvergleiche. -/
abbrev DatumZahl := Nat

/-- Art. 5 Abs. 4: Konformität mit dem Schwermetallgrenzwert (≤ 100 mg/kg). Bei geschlossenen
    Kreisläufen (Abs. 8, z. B. Glas oder Kunststoffkästen) entscheidet das Modell nicht (`offen`). -/
def schwermetallKonform (summeMgProKg : Nat) (geschlossenerKreislaufAusnahme : Bool) : Ergebnis :=
  if geschlossenerKreislaufAusnahme then .offen
  else if summeMgProKg ≤ 100 then .ja
  else .nein

/-- Art. 5 Abs. 5: Konformität mit den PFAS-Grenzwerten ab 12. August 2026 für
    Lebensmittelkontaktverpackungen (einzeln `< 25 ppb`, Summe `< 250 ppb`, gesamt `< 50 ppm`). -/
def pfasLebensmittelKonform (stichtag : DatumZahl) (lebensmittelkontakt : Bool)
    (einzelPpb summePpb gesamtPpm : Nat) : Ergebnis :=
  if stichtag < 20260812 || !lebensmittelkontakt then .ja
  else if einzelPpb ≥ 25 || summePpb ≥ 250 || gesamtPpm ≥ 50 then .nein
  else .ja

/-- Leistungsstufe für Recyclingfähigkeit nach Anhang II Tabelle 3. -/
inductive RecyclingStufe where
  | stufeA
  | stufeB
  | stufeC
  | nichtRecyclingfaehig
deriving DecidableEq, Repr

/-- Einstufung anhand des gewichteten Design-for-Recycling-Anteils in Prozent (Anhang II Tabelle 3). -/
def recyclingStufe (dfrProzent : Nat) : RecyclingStufe :=
  if dfrProzent ≥ 95 then .stufeA
  else if dfrProzent ≥ 80 then .stufeB
  else if dfrProzent ≥ 70 then .stufeC
  else .nichtRecyclingfaehig

/-- Ausnahmebereich des Art. 6 Abs. 11 Buchstabe a bis g. -/
inductive Art6Ausnahme where
  | keine
  | arzneimittelOderMedizin
  | saeuglingsnahrung
  | gefahrgut
  | leichtesHolzKorkTextilKeramik
deriving DecidableEq, Repr

/-- Art. 6 Abs. 3, 10 und 11: Zulässigkeit des Inverkehrbringens nach der Recyclingfähigkeit.
    Ab 2030 genügen die Stufen A, B oder C; ab 1. Januar 2038 nur noch A oder B. Ab 2035 verlangt
    Art. 6 Abs. 2 Buchstabe b zusätzlich das Recycling im großen Maßstab (`rasErfuelltAb2035`); fehlt
    dazu noch eine Angabe, bleibt das Ergebnis `offen`. -/
def recyclingfaehigZulaessig (stichtag : DatumZahl) (dfrProzent : Nat)
    (ausnahme : Art6Ausnahme) (innovativImFenster : Bool)
    (rasErfuelltAb2035 : Option Bool) : Ergebnis :=
  match ausnahme with
  | .arzneimittelOderMedizin | .saeuglingsnahrung | .gefahrgut | .leichtesHolzKorkTextilKeramik => .ja
  | .keine =>
    if stichtag < 20300101 then .ja
    else if innovativImFenster then .ja
    else
      let stufe := recyclingStufe dfrProzent
      let stufeOk :=
        if stichtag ≥ 20380101 then stufe == .stufeA || stufe == .stufeB
        else stufe != .nichtRecyclingfaehig
      if !stufeOk then .nein
      else if stichtag ≥ 20350101 then
        match rasErfuelltAb2035 with
        | some true => .ja
        | some false => .nein
        | none => .offen
      else .ja

/-- Kategorien für den Mindestrezyklatanteil in Kunststoffverpackungen nach Art. 7 Abs. 1 und 2. -/
inductive KunststoffKategorie where
  | petKontaktempfindlich
  | nichtPetKontaktempfindlich
  | einwegGetraenkeflasche
  | sonstigeKunststoffverpackung
deriving DecidableEq, Repr

/-- Gesetzlicher Mindestprozentsatz an Verbraucher-Kunststoffrezyklat nach Art. 7 Abs. 1 und 2
    (vorbehaltlich späterer Durchführungsrechtsakte). -/
def mindestRezyklatProzent (stichtag : DatumZahl) (kat : KunststoffKategorie) : Nat :=
  if stichtag ≥ 20400101 then
    match kat with
    | .petKontaktempfindlich => 50
    | .nichtPetKontaktempfindlich => 25
    | .einwegGetraenkeflasche => 65
    | .sonstigeKunststoffverpackung => 65
  else if stichtag ≥ 20300101 then
    match kat with
    | .petKontaktempfindlich => 30
    | .nichtPetKontaktempfindlich => 10
    | .einwegGetraenkeflasche => 30
    | .sonstigeKunststoffverpackung => 35
  else 0

/-- Art. 7 Abs. 1, 2 und 5 Buchstabe b: Erfüllt der Kunststoffanteil die Rezyklatpflicht? Unter 5 %
    Kunststoffanteil am Gesamtgewicht der Verpackungseinheit entfällt die Pflicht (Abs. 5 b).
    Ausnahmen des Abs. 4 (Arznei, Medizin, kompostierbar usw.) und Lebensmittelsicherheit (Abs. 5 a)
    führen außerhalb des Regelfalls zu `ja` bzw. `offen`. -/
def rezyklatKonform (stichtag : DatumZahl) (kat : KunststoffKategorie)
    (kunststoffAnteilGewichtProzent rezyklatProzent : Nat)
    (abs4Ausnahme lebensmittelRisikoAbs5a : Bool) : Ergebnis :=
  if abs4Ausnahme || kunststoffAnteilGewichtProzent < 5 || stichtag < 20300101 then .ja
  else if lebensmittelRisikoAbs5a then .offen
  else if rezyklatProzent ≥ mindestRezyklatProzent stichtag kat then .ja
  else .nein

-- Schwellen- und Grenzsätze --

theorem schwermetall_grenze :
    schwermetallKonform 100 false = .ja ∧
    schwermetallKonform 101 false = .nein ∧
    schwermetallKonform 500 true = .offen := by
  decide

theorem pfas_stichtag_und_grenzen :
    pfasLebensmittelKonform 20260811 true 100 500 80 = .ja ∧
    pfasLebensmittelKonform 20260812 true 24 249 49 = .ja ∧
    pfasLebensmittelKonform 20260812 true 25 249 49 = .nein ∧
    pfasLebensmittelKonform 20260812 true 24 250 49 = .nein ∧
    pfasLebensmittelKonform 20260812 true 24 249 50 = .nein ∧
    pfasLebensmittelKonform 20260812 false 100 500 80 = .ja := by
  decide

theorem recycling_stufen_grenzen :
    recyclingStufe 69 = .nichtRecyclingfaehig ∧
    recyclingStufe 70 = .stufeC ∧
    recyclingStufe 79 = .stufeC ∧
    recyclingStufe 80 = .stufeB ∧
    recyclingStufe 94 = .stufeB ∧
    recyclingStufe 95 = .stufeA := by
  decide

theorem stufe_c_2030_vs_2038 :
    recyclingfaehigZulaessig 20300101 70 .keine false none = .ja ∧
    recyclingfaehigZulaessig 20371231 70 .keine false (some true) = .ja ∧
    recyclingfaehigZulaessig 20380101 70 .keine false (some true) = .nein ∧
    recyclingfaehigZulaessig 20380101 80 .keine false (some true) = .ja ∧
    recyclingfaehigZulaessig 20350101 95 .keine false none = .offen ∧
    recyclingfaehigZulaessig 20380101 40 .keine true none = .ja ∧
    recyclingfaehigZulaessig 20380101 40 .gefahrgut false none = .ja := by
  decide

theorem rezyklat_bagatell_und_schwellen :
    rezyklatKonform 20300101 .einwegGetraenkeflasche 4 0 false false = .ja ∧
    rezyklatKonform 20300101 .einwegGetraenkeflasche 5 29 false false = .nein ∧
    rezyklatKonform 20300101 .einwegGetraenkeflasche 5 30 false false = .ja ∧
    rezyklatKonform 20400101 .einwegGetraenkeflasche 5 64 false false = .nein ∧
    rezyklatKonform 20400101 .einwegGetraenkeflasche 5 65 false false = .ja ∧
    rezyklatKonform 20300101 .petKontaktempfindlich 50 0 false true = .offen ∧
    rezyklatKonform 20300101 .petKontaktempfindlich 50 0 true false = .ja := by
  decide

end EuLawLean.PPWR
