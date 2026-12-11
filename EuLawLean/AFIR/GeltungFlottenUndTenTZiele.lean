import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Verordnung über den Aufbau der Infrastruktur für alternative Kraftstoffe — AFIR (VO (EU) 2023/1804): Geltung, Begriffe, Flottenziele, TEN-V-Korridore, Wasserstoff, Häfen und Flughäfen

Rechtsakt und Fassung:
* **Verordnung (EU) 2023/1804 des Europäischen Parlaments und des Rates vom 13. September 2023**
  über den Aufbau der Infrastruktur für alternative Kraftstoffe und zur Aufhebung der Richtlinie
  2014/94/EU (ABl. L 234 vom 22.9.2023, S. 1), **konsolidierte Fassung vom 8. 1. 2026**
  (`02023R1804-20260108`, einschließlich Delegierter Verordnung (EU) 2025/656 mit Berichtigung
  ABl. L 90185 vom 10.3.2026 sowie Delegierter Verordnung (EU) 2025/671).
* **Amtsblatt-Erstfassung vom 13. 9. 2023** (`32023R1804`) für die Erwägungsgründe (ErwG 1–81).
* **Delegierte Verordnung (EU) 2025/656** vom 2. 4. 2025 (`32025R0656`) für Übergangsregeln und
  Normen-Updates in Anhang II.

Modellierte Kernbestimmungen (Art. 1–4, 6, 8–13, 24–26, Anhang III):
1. **Gegenstand, Inkrafttreten, Geltungsbeginn und Begriffsbestimmungen (Art. 1–2, 25–26, Anhang III):**
   * Geltungsbeginn `13. April 2024` (`Art. 26`) und Aufhebung der `RL 2014/94/EU` nebst
     Umleitungsklausel nach Anhang IV (`Art. 25`).
   * Zentrale Begriffe (`Art. 2`): BEV (`Nr. 10`), PHEV (`Nr. 43`), Elektrofahrzeug (`Nr. 22`),
     Ladepunkt inkl. `≤ 3,7 kW`-Ausnahme bei anderem Hauptzweck (`Nr. 48`), Normal- (`≤ 22 kW`,
     `Nr. 37`) vs. Schnellladepunkt (`> 22 kW`, `Nr. 31`) samt der **DE-Lücke bei exakt `22 kW`**
     in Anhang III Nr. 2 (`7,4 kW ≤ P < 22 kW` in DE vs. `7,4 kW ≤ P ≤ 22 kW` in EN/FR, über
     `LesartAnhangIII22kW` abgebildet!), öffentlich zugängliche Infrastruktur (`Nr. 45` i. V. m.
     ErwG 11), punktuelles Aufladen (`Nr. 47`), MSP (`Nr. 36`), CPO (`Nr. 39`), e-Roaming (`Nr. 25`),
     automatische Authentifizierung (`Nr. 8`), „entlang des TEN-V-Straßennetzes“ (`≤ 3 km` Strom,
     `≤ 10 km` Wasserstoff ab Ausfahrt, `Nr. 3`), TEN-V-Kernnetz (`Nr. 68`) vs. Gesamtnetz (`Nr. 67`).
2. **Flottenbasierte Ladeleistungsziele und 15 %-Abschwächung (Art. 3 Abs. 1–3):**
   * Exakte ganzzahlige Watt-Arithmetik ohne Rundungsverlust: `1 300 W` (`1,3 kW`) pro BEV und
     `800 W` (`0,80 kW`) pro PHEV am Ende jedes Jahres ab 2024.
   * Genehmigungsantrag auf Abschwächung oder Aussetzung ab exakt `15 %` BEV-Anteil an der
     M1/N1-Gesamtflotte (`100 * bev ≥ 15 * gesamtflotte`, Art. 3 Abs. 2) mit 6-Monats-Entscheidungsfrist
     der Kommission (`Art. 3 Abs. 3`).
3. **TEN-V-Ladekorridore für Pkw und leichte Nutzfahrzeuge (Art. 3 Abs. 4–11):**
   * Kernnetz (`≤ 60 km`): `400 kW` (mind. `1× 150 kW`) bis `31. 12. 2025`; `600 kW` (mind.
     `2× 150 kW`) bis `31. 12. 2027`.
   * Gesamtnetz (`≤ 60 km`): `≥ 50 %` Netzlänge (`300 kW`, `1× 150 kW`) bis `31. 12. 2027`;
     `100 %` (`300 kW`, `1× 150 kW`) bis `31. 12. 2030`; `600 kW` (`2× 150 kW`) bis `31. 12. 2035`.
   * Verkehrsarme Ausnahmen (`< 8 500` Kfz/Tag: ein Standort für beide Richtungen nach Abs. 7 oder
     bis zu `50 %` Leistungsreduktion nach Abs. 8; `< 3 000` Kfz/Tag: Abstand bis `100 km` nach
     Abs. 9) sowie explizite Modellierung des **Fehlverweises in `Art. 3 Abs. 10`** (`Absatz 7`
     statt `Absatz 9` in DE/EN/FR!) über `LesartArt3Abs10Fehlverweis`.
4. **TEN-V-Ladeinfrastruktur für schwere Nutzfahrzeuge (Art. 4 Abs. 1–9):**
   * Stufen: `15 %` TEN-V-Netzlänge (`1 400 kW`, `1× 350 kW`) bis `31. 12. 2025`; `50 %` bis
     `31. 12. 2027` (`2 800 kW` / `2× 350 kW` Kernnetz, `1 400 kW` / `1× 350 kW` Gesamtnetz);
     `100 %` bis `31. 12. 2030` (`≤ 60 km`, `3 600 kW`, `2× 350 kW` Kernnetz; `≤ 100 km`,
     `1 500 kW`, `1× 350 kW` Gesamtnetz), `120 km`-Zählerkappung in Abs. 2.
   * Sichere und gesicherte Parkplätze (`2× 100 kW` bis `31. 12. 2027`, `4× 100 kW` bis
     `31. 12. 2030`) und städtische Knoten (`900 kW` aus `≥ 150 kW`-Stationen bis `31. 12. 2025`,
     `1 800 kW` bis `31. 12. 2030`).
   * Verkehrsarme Ausnahmen (`< 2 000` sNfz/Tag Abs. 4–5; `< 800` sNfz/Tag `≤ 100 km` Abs. 6 mit
     korrekter Fiktion in Abs. 7!) sowie Zypern-Sonderausnahme (`Art. 4 Abs. 8`, max. 4 Jahre).
5. **Wasserstoff, Flüssigmethan, See- & Binnenhäfen und Flughäfen (Art. 6, 8–13):**
   * Wasserstoff (`Art. 6`): `≤ 200 km` im TEN-V-Kernnetz, `≥ 1 t/Tag` (`1 000 kg/Tag`), `≥ 700 bar`
     + mind. 1 Station pro städtischem Knoten bis `31. 12. 2030`; Ausnahmen `< 2 000` sNfz/Tag
     (bis zu `50 %` Kapazitätsreduktion auf `≥ 500 kg/Tag`, Abs. 4) sowie Gebiete in äußerster
     Randlage / kleine isolierte Inselnetze (Abs. 5).
   * Flüssigmethan (`Art. 8` Straße, `Art. 11` Seehäfen TEN-V-Kernnetz) bis `31. 12. 2024`.
   * Landstrom Seehäfen (`Art. 9`): Schiffe `> 5 000` BRZ, 3-Jahres-Durchschnitt `> 100` Container,
     `> 40` Ro-Ro-Fahrgast/HSC, `> 25` sonstige Fahrgastschiffe → `≥ 90 %` Anläufe bis `31. 12. 2029`
     (mit exakter 3-Jahres-Summenarithmetik, FuelEU-Maritime-Ausnahmen nach Abs. 2, Aufschub für
     Inseln, Gebiete in äußerster Randlage sowie Ceuta und Melilla nach Abs. 3 und expliziter
     `LesartArt9Abs1Seahaefen` wegen DE-Abweichung in UAbs. 1).
   * Binnenhäfen (`Art. 10`): mind. `1` Landstromanlage bis `31. 12. 2024` (Kernnetz) bzw.
     `31. 12. 2029` (Gesamtnetz).
   * Flughäfen (`Art. 12`): Stromversorgung stationärer Luftfahrzeuge bis `31. 12. 2024`
     (Fluggastbrücken) bzw. `31. 12. 2029` (Vorfeldpositionen; Befreiungsmöglichkeit bei
     `< 10 000` gewerblichen Flugbewegungen im 3-Jahres-Durchschnitt nach Abs. 2), Ausnahmen für
     Enteisung/Militär/allgemeine Luftfahrt `< 5,7 t` (`< 5 700 kg`, Abs. 3), ab `1. 1. 2030`
     Netzstrom oder nichtfossile Vor-Ort-Erzeugung (`Abs. 4`).

Nicht modelliert:
* Einzelfallbewertung sozioökonomischer Kosten-Nutzen-Analysen (`Art. 3 Abs. 7–8`, `Art. 4 Abs. 4–5`,
  `Art. 6 Abs. 4–5`, `Art. 8`), die über explizite `Option Bool`-Parameter offengehalten wird.
* Konkrete geografische Netzkarten der TEN-V-Anhänge (VO (EU) Nr. 1315/2013 bzw. Nachfolge-VO
  (EU) 2024/1679) und einzelne nationale Genehmigungs- oder Netzanschlussverfahren.
* Detailbewertung nicht elektrifizierbarer Eisenbahnstrecken außerhalb des TEN-V (`Art. 13`).
-/

namespace EuLawLean.AFIR

open EuLawLean

/-! ## Rechtsakt-Metadaten, Datumsarithmetik und dreiwertige Kleene-Logik -/

def afirVO : Rechtsakt where
  celex := "02023R1804-20260108"
  kurz := "AFIR (VO (EU) 2023/1804)"
  titel := "Verordnung (EU) 2023/1804 über den Aufbau der Infrastruktur für alternative Kraftstoffe"
  fassung := "konsolidierte Fassung vom 8. 1. 2026 (inkl. DelVO (EU) 2025/656 m. Ber. 10.3.2026 & DelVO (EU) 2025/671)"

def afirVO_erstfassung : Rechtsakt where
  celex := "32023R1804"
  kurz := "AFIR-Erstfassung (ABl. 2023)"
  titel := "Verordnung (EU) 2023/1804 (ABl. L 234 vom 22.9.2023, S. 1)"
  fassung := "Amtsblatt-Erstfassung vom 13. 9. 2023"

/-- Kalenderdatum im Format `YYYYMMDD` (z. B. `20240413` für den 13. April 2024). -/
abbrev DatumZahl := Nat

/-- Dreiwertige Kleene-Konjunktion. -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Kleene-Disjunktion. -/
def ergebnisOder : Ergebnis → Ergebnis → Ergebnis
  | .ja, _ => .ja
  | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Kleene-Negation. -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

def boolZuErgebnis (b : Bool) : Ergebnis :=
  if b then .ja else .nein

def optionBoolZuErgebnis : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

def optionBoolNichtZuErgebnis : Option Bool → Ergebnis
  | some true => .nein
  | some false => .ja
  | none => .offen

/-- Informationsordnung auf `Ergebnis`: `.offen` enthält weniger Information als `.ja`/`.nein`. -/
def ergebnisInfoLe : Ergebnis → Ergebnis → Prop
  | .offen, _ => True
  | .ja, .ja => True
  | .nein, .nein => True
  | _, _ => False

/-- Informationsordnung auf `Option α`: `none` enthält weniger Information als `some x`. -/
def optionInfoLe {α : Type} : Option α → Option α → Prop
  | none, _ => True
  | some x, some y => x = y
  | some _, none => False

/-- Informationsordnung auf `Option Bool`. -/
def optionBoolInfoLe : Option Bool → Option Bool → Prop
  | none, _ => True
  | some b₁, some b₂ => b₁ = b₂
  | some _, none => False

theorem ergebnisInfoLe_refl (e : Ergebnis) : ergebnisInfoLe e e := by
  cases e <;> trivial

theorem ergebnisInfoLe_offen (e : Ergebnis) : ergebnisInfoLe .offen e := by
  trivial

theorem optionInfoLe_refl {α : Type} (o : Option α) : optionInfoLe o o := by
  cases o <;> simp [optionInfoLe]

theorem optionBoolInfoLe_refl (o : Option Bool) : optionBoolInfoLe o o := by
  cases o <;> simp [optionBoolInfoLe]

theorem optionBoolZuErgebnis_monoton {a b : Option Bool} (h : optionBoolInfoLe a b) :
    ergebnisInfoLe (optionBoolZuErgebnis a) (optionBoolZuErgebnis b) := by
  cases a with
  | none => trivial
  | some x =>
    cases b with
    | none => exact False.elim h
    | some y => cases h; cases x <;> trivial

theorem optionBoolNichtZuErgebnis_monoton {a b : Option Bool} (h : optionBoolInfoLe a b) :
    ergebnisInfoLe (optionBoolNichtZuErgebnis a) (optionBoolNichtZuErgebnis b) := by
  cases a with
  | none => trivial
  | some x =>
    cases b with
    | none => exact False.elim h
    | some y => cases h; cases x <;> trivial

theorem ergebnisUnd_monoton {a₁ a₂ b₁ b₂ : Ergebnis}
    (ha : ergebnisInfoLe a₁ a₂) (hb : ergebnisInfoLe b₁ b₂) :
    ergebnisInfoLe (ergebnisUnd a₁ b₁) (ergebnisUnd a₂ b₂) := by
  cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;> simp_all [ergebnisInfoLe, ergebnisUnd]

theorem ergebnisOder_monoton {a₁ a₂ b₁ b₂ : Ergebnis}
    (ha : ergebnisInfoLe a₁ a₂) (hb : ergebnisInfoLe b₁ b₂) :
    ergebnisInfoLe (ergebnisOder a₁ b₁) (ergebnisOder a₂ b₂) := by
  cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;> simp_all [ergebnisInfoLe, ergebnisOder]

theorem ergebnisNicht_monoton {a₁ a₂ : Ergebnis} (ha : ergebnisInfoLe a₁ a₂) :
    ergebnisInfoLe (ergebnisNicht a₁) (ergebnisNicht a₂) := by
  cases a₁ <;> cases a₂ <;> simp_all [ergebnisInfoLe, ergebnisNicht]

/-- Exakte Prüfung für optionale `Nat`-Schwellen (`≥`). -/
def optionNatGe (o : Option Nat) (schwelle : Nat) : Ergebnis :=
  match o with
  | some n => boolZuErgebnis (n ≥ schwelle)
  | none => .offen

/-- Exakte Prüfung für optionale `Nat`-Schwellen (`>`). -/
def optionNatGt (o : Option Nat) (schwelle : Nat) : Ergebnis :=
  match o with
  | some n => boolZuErgebnis (n > schwelle)
  | none => .offen

/-- Exakte Prüfung für optionale `Nat`-Schwellen (`≤`). -/
def optionNatLe (o : Option Nat) (schwelle : Nat) : Ergebnis :=
  match o with
  | some n => boolZuErgebnis (n ≤ schwelle)
  | none => .offen

/-- Exakte Prüfung für optionale `Nat`-Schwellen (`<`). -/
def optionNatLt (o : Option Nat) (schwelle : Nat) : Ergebnis :=
  match o with
  | some n => boolZuErgebnis (n < schwelle)
  | none => .offen

theorem optionNatGe_monoton {a b : Option Nat} {s : Nat} (h : optionInfoLe a b) :
    ergebnisInfoLe (optionNatGe a s) (optionNatGe b s) := by
  cases a with
  | none => trivial
  | some x =>
    cases b with
    | none => exact False.elim h
    | some y => cases h; exact ergebnisInfoLe_refl _

theorem optionNatGt_monoton {a b : Option Nat} {s : Nat} (h : optionInfoLe a b) :
    ergebnisInfoLe (optionNatGt a s) (optionNatGt b s) := by
  cases a with
  | none => trivial
  | some x =>
    cases b with
    | none => exact False.elim h
    | some y => cases h; exact ergebnisInfoLe_refl _

theorem optionNatLe_monoton {a b : Option Nat} {s : Nat} (h : optionInfoLe a b) :
    ergebnisInfoLe (optionNatLe a s) (optionNatLe b s) := by
  cases a with
  | none => trivial
  | some x =>
    cases b with
    | none => exact False.elim h
    | some y => cases h; exact ergebnisInfoLe_refl _

theorem optionNatLt_monoton {a b : Option Nat} {s : Nat} (h : optionInfoLe a b) :
    ergebnisInfoLe (optionNatLt a s) (optionNatLt b s) := by
  cases a with
  | none => trivial
  | some x =>
    cases b with
    | none => exact False.elim h
    | some y => cases h; exact ergebnisInfoLe_refl _

/-! ## Zentrale Stichtage der Infrastrukturziele (Art. 3, 4, 6, 8–12, 25–26) -/

/-- Art. 26 Satz 1: Inkrafttreten (20. Tag nach Veröffentlichung am 22. 9. 2023 = `12. Oktober 2023`). -/
def stichtagInkrafttreten : DatumZahl := 20231012

/-- Art. 26 Satz 2 & Art. 25 Abs. 1: Geltungsbeginn und Aufhebung der RL 2014/94/EU (`13. April 2024`). -/
def stichtagGeltungsbeginn : DatumZahl := 20240413

/-- Art. 8, Art. 10 Buchst. a, Art. 11 Abs. 1, Art. 12 Abs. 1 Buchst. a: Ziele bis `31. Dezember 2024`. -/
def stichtagEnde2024 : DatumZahl := 20241231

/-- Art. 3 Abs. 4 Buchst. a Ziff. i, Art. 4 Abs. 1 Buchst. a & g: Ziele bis `31. Dezember 2025`. -/
def stichtagEnde2025 : DatumZahl := 20251231

/-- Art. 3 Abs. 4 Buchst. a Ziff. ii & b Ziff. i, Art. 4 Abs. 1 Buchst. b & e: Ziele bis `31. Dezember 2027`. -/
def stichtagEnde2027 : DatumZahl := 20271231

/-- Art. 9 Abs. 1, Art. 10 Buchst. b, Art. 12 Abs. 1 Buchst. b: See- und Binnenhäfen sowie Flugplatz-Vorfeld (`31. Dezember 2029`). -/
def stichtagEnde2029 : DatumZahl := 20291231

/-- Art. 12 Abs. 4: Netzstrom oder nichtfossile Vor-Ort-Erzeugung an Flughäfen ab `1. Januar 2030`. -/
def stichtagFlughafenNichtfossil2030 : DatumZahl := 20300101

/-- Art. 3 Abs. 4 Buchst. b Ziff. ii, Art. 4 Abs. 1 Buchst. c, d, f, h, Art. 6 Abs. 1: Ziele bis `31. Dezember 2030`. -/
def stichtagEnde2030 : DatumZahl := 20301231

/-- Art. 3 Abs. 4 Buchst. b Ziff. iii: TEN-V-Gesamtnetz 600 kW / 2× 150 kW bis `31. Dezember 2035`. -/
def stichtagEnde2035 : DatumZahl := 20351231

/-! ## Wörtliche Primärtext-Zitate (`02023R1804-20260108` & `32023R1804`) -/

def zitat_art1_1 : Zitat := zitat "02023R1804-20260108" "Art. 1 Abs. 1"
  "In dieser Verordnung werden verbindliche nationale Ziele festgelegt, die zum Aufbau einer \
  ausreichenden Infrastruktur für alternative Kraftstoffe für Straßenfahrzeuge, Züge, Schiffe \
  und stationäre Luftfahrzeuge in der Union führen."

def zitat_art2_3 : Zitat := zitat "02023R1804-20260108" "Art. 2 Nr. 3"
  "bei elektrischen Ladestationen, dass sie sich im TEN-V-Straßennetz oder innerhalb einer \
  Fahrstrecke von 3 km von der nächstgelegenen Ausfahrt einer TEN-V-Straße befinden"

def zitat_art2_3_b : Zitat := zitat "02023R1804-20260108" "Art. 2 Nr. 3 Buchst. b"
  "bei Wasserstofftankstellen, dass sie sich im TEN-V-Straßennetz oder innerhalb einer \
  Fahrstrecke von 10 km von der nächstgelegenen Ausfahrt einer TEN-V-Straße befinden;"

def zitat_art2_8_10 : Zitat := zitat "02023R1804-20260108" "Art. 2 Nr. 8"
  "„automatische Authentifizierung“ bezeichnet die Authentifizierung eines Fahrzeugs an einem \
  Ladepunkt über den Ladestecker oder Telematik;"

def zitat_art2_10 : Zitat := zitat "02023R1804-20260108" "Art. 2 Nr. 10"
  "„batteriebetriebenes Elektrofahrzeug“ bezeichnet ein Elektrofahrzeug, das ohne eine sekundäre \
  Antriebsquelle ausschließlich mit dem Elektromotor betrieben wird;"

def zitat_art2_25 : Zitat := zitat "02023R1804-20260108" "Art. 2 Nr. 25"
  "„e-Roaming“ bezeichnet die Übertragung von Daten und Zahlungen zwischen dem Betreiber eines \
  Ladepunkts oder einer Zapfstelle und einem Mobilitätsdienstleister, bei dem ein Endnutzer \
  einen Auflade- oder Betankungsdienst erwirbt;"

def zitat_art2_31_37 : Zitat := zitat "02023R1804-20260108" "Art. 2 Nr. 31"
  "„Schnellladepunkt“ bezeichnet einen Ladepunkt mit einer Leistung von mehr als 22 kW für die \
  Übertragung von Strom an ein Elektrofahrzeug;"

def zitat_art2_36_37_39 : Zitat := zitat "02023R1804-20260108" "Art. 2 Nr. 37"
  "„Normalladepunkt“ bezeichnet einen Ladepunkt mit einer Leistung von höchstens 22 kW für die \
  Übertragung von Strom an ein Elektrofahrzeug;"

def zitat_art2_43 : Zitat := zitat "02023R1804-20260108" "Art. 2 Nr. 43"
  "„Plug-in-Hybridfahrzeug“ bezeichnet ein Elektrofahrzeug mit einem konventionellen \
  Verbrennungsmotor in Kombination mit einem elektrischen Antriebssystem, das aus einer externen \
  Stromquelle aufgeladen werden kann;"

def zitat_art2_45 : Zitat := zitat "02023R1804-20260108" "Art. 2 Nr. 45"
  "„öffentlich zugängliche Infrastruktur für alternative Kraftstoffe“ bezeichnet eine \
  Infrastruktur für alternative Kraftstoffe, die sich an einem Standort oder in Räumlichkeiten \
  befindet, die der Allgemeinheit zugänglich sind, unabhängig davon, ob sich die Infrastruktur \
  für alternative Kraftstoffe auf öffentlichem oder privatem Grund befindet"

def zitat_art2_47 : Zitat := zitat "02023R1804-20260108" "Art. 2 Nr. 47"
  "„punktuelles Aufladen“ bezeichnet einen Aufladedienst, der von einem Endnutzer erworben wird, \
  ohne dass dieser Endnutzer sich registrieren, eine schriftliche Vereinbarung schließen oder \
  eine Geschäftsbeziehung mit dem Betreiber des Ladepunkts eingehen muss, die über den bloßen \
  Erwerb des Aufladedienstes hinausgeht;"

def zitat_art2_48 : Zitat := zitat "02023R1804-20260108" "Art. 2 Nr. 48"
  "mit Ausnahme von Vorrichtungen mit einer Ladeleistung von höchstens 3,7 kW, deren Hauptzweck \
  nicht das Aufladen von Elektrofahrzeugen ist;"

def zitat_art3_1 : Zitat := zitat "02023R1804-20260108" "Art. 3 Abs. 1"
  "für jeden batteriebetriebenen Personenkraftwagen und jedes batteriebetriebene leichte \
  Nutzfahrzeug mit Elektroantrieb, der bzw. das in ihrem Hoheitsgebiet zugelassen ist, wird eine \
  Gesamtladeleistung von mindestens 1,3 kW über öffentlich zugängliche Ladestationen bereitgestellt"

def zitat_art3_1_b : Zitat := zitat "02023R1804-20260108" "Art. 3 Abs. 1 Buchst. b"
  "für jeden Plug-in-Hybrid-Personenkraftwagen und jedes leichte Plug-in-Hybrid-Nutzfahrzeug, der \
  bzw. das in ihrem Hoheitsgebiet zugelassen ist, wird eine Gesamtladeleistung von mindestens \
  0,80 kW über öffentlich zugängliche Ladestationen bereitgestellt."

def zitat_art3_2 : Zitat := zitat "02023R1804-20260108" "Art. 3 Abs. 2"
  "Erreicht der Anteil der batteriebetriebenen Personenkraftwagen und leichten Nutzfahrzeuge mit \
  Elektroantrieb an der gesamten Flotte der im Hoheitsgebiet eines Mitgliedstaats zugelassenen \
  Personenkraftwagen und leichten Nutzfahrzeuge mindestens 15 %"

def zitat_art3_4_a : Zitat := zitat "02023R1804-20260108" "Art. 3 Abs. 4 Buchst. a"
  "im TEN-V-Kernstraßennetz in jeder Fahrtrichtung öffentlich zugängliche Ladestandorte für \
  Personenkraftwagen und leichte Nutzfahrzeuge mit Elektroantrieb errichtet werden, die nicht \
  mehr als 60 km voneinander entfernt sind"

def zitat_art3_4_b : Zitat := zitat "02023R1804-20260108" "Art. 3 Abs. 4 Buchst. b"
  "bis zum 31. Dezember 2027 bietet jeder Ladestandort auf mindestens 50 % der Länge des \
  TEN-V-Gesamtstraßennetzes eine Ladeleistung von mindestens 300 kW und verfügt über mindestens \
  einen Ladepunkt mit einer individuellen Ladeleistung von mindestens 150 kW;"

def zitat_art3_7_9 : Zitat := zitat "02023R1804-20260108" "Art. 3 Abs. 9"
  "entlang der Straßen des TEN-V-Netzes mit einem durchschnittlichen Gesamttagesverkehr im Jahr \
  von weniger als 3 000 Personenkraftwagen und leichten Nutzfahrzeugen eine größere Entfernung \
  von bis zu 100 km zulassen"

def zitat_art3_10_fehlverweis : Zitat := zitat "02023R1804-20260108" "Art. 3 Abs. 10"
  "Hat ein Mitgliedstaat der Kommission einen Fall gemeldet, in dem er von einer \
  Ausnahmeregelung gemäß Absatz 7 Gebrauch gemacht hat, so gelten die Anforderungen gemäß \
  Absatz 4 Buchstaben a und b in Bezug auf die maximale Entfernung zwischen Ladestandorten als \
  erfüllt."

def zitat_art4_1_a_d : Zitat := zitat "02023R1804-20260108" "Art. 4 Abs. 1"
  "bis zum 31. Dezember 2030 entlang des TEN-V-Kernstraßennetzes öffentlich zugängliche \
  Ladestandorte für schwere Nutzfahrzeuge mit Elektroantrieb in jeder Fahrtrichtung in einer \
  Entfernung von höchstens 60 km voneinander errichtet werden und dass jeder Ladestandort eine \
  Ladeleistung von mindestens 3 600 kW bietet und über mindestens zwei Ladepunkte mit einer \
  individuellen Ladeleistung von mindestens 350 kW verfügt;"

def zitat_art4_1_e_h : Zitat := zitat "02023R1804-20260108" "Art. 4 Abs. 1 Buchst. e"
  "bis zum 31. Dezember 2027 auf jedem sicheren und gesicherten Parkplatz mindestens zwei \
  öffentlich zugängliche Ladestationen für schwere Nutzfahrzeuge mit Elektroantrieb mit einer \
  individuellen Ladeleistung von mindestens 100 kW eingesetzt werden;"

def zitat_art4_6_7 : Zitat := zitat "02023R1804-20260108" "Art. 4 Abs. 7"
  "Hat ein Mitgliedstaat der Kommission einen Fall gemeldet, in dem er von einer \
  Ausnahmeregelung gemäß Absatz 6 Gebrauch gemacht hat, so gelten die Anforderungen gemäß \
  Absatz 1 Buchstabe c in Bezug auf die maximale Entfernung zwischen Ladestandorten als erfüllt."

def zitat_art4_8_zypern : Zitat := zitat "02023R1804-20260108" "Art. 4 Abs. 8"
  "kann Zypern bei der Kommission unter Angabe von Gründen eine Genehmigung auf Anwendung \
  niedrigerer Anforderungen in Bezug auf die Gesamtladeleistung öffentlich zugänglicher \
  Ladestandorte für schwere Nutzfahrzeuge mit Elektroantrieb oder auf Anwendung einer längeren \
  Höchstentfernung von bis zu 100 km zwischen diesen Ladestandorten oder beides beantragen"

def zitat_art6_1 : Zitat := zitat "02023R1804-20260108" "Art. 6 Abs. 1"
  "bis zum 31. Dezember 2030 öffentlich zugängliche Wasserstofftankstellen, die für eine \
  kumulative Kapazität von mindestens 1 t/Tag ausgelegt sind und über mindestens eine \
  700-bar-Zapfsäule verfügen, errichtet werden, die im TEN-V-Kernnetz nicht mehr als 200 km \
  voneinander entfernt sind."

def zitat_art6_4 : Zitat := zitat "02023R1804-20260108" "Art. 6 Abs. 4"
  "mit einem durchschnittlichen Gesamttagesverkehr im Jahr von weniger als 2 000 schweren \
  Nutzfahrzeugen und in dem Fall, dass sich der Aufbau einer Infrastruktur unter \
  sozioökonomischen Kosten-Nutzen-Aspekten nicht rechtfertigen lässt, die Kapazität einer \
  öffentlich zugänglichen Wasserstofftankstelle, die gemäß Absatz 1 des vorliegenden Artikels \
  erforderlich ist, um bis zu 50 % verringern"

def zitat_art8 : Zitat := zitat "02023R1804-20260108" "Art. 8"
  "Die Mitgliedstaaten stellen bis zum 31. Dezember 2024 sicher, dass zumindest entlang des \
  TEN-V-Kernnetzes eine angemessene Anzahl von öffentlich zugänglichen Flüssigmethanzapfstellen \
  errichtet wird"

def zitat_art9_1_uabs1 : Zitat := zitat "02023R1804-20260108" "Art. 9 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass in Seehäfen des TEN-V-Kernnetzes eine landseitige \
  Mindeststromversorgung für im Seeverkehr eingesetzte Containerschiffe und im Seeverkehr \
  eingesetzte Fahrgastschiffe besteht."

def zitat_art9_1_a : Zitat := zitat "02023R1804-20260108" "Art. 9 Abs. 1 Buchst. a"
  "Seehäfen des TEN-V-Kernnetzes und Seehäfen des TEN-V-Gesamtnetzes, in denen die Anzahl der \
  Hafenanläufe von Containerseeschiffen mit einer Bruttoraumzahl über 5 000 , die am Kai \
  festgemacht werden, in den vorangegangenen drei Jahren im Jahresdurchschnitt mehr als 100 \
  beträgt, so ausgestattet sind, dass sie jedes Jahr für mindestens 90 % der Gesamtzahl der \
  Hafenanläufe"

def zitat_art10 : Zitat := zitat "02023R1804-20260108" "Art. 10"
  "bis zum 31. Dezember 2024 in allen Binnenhäfen des TEN-V-Kernnetzes mindestens eine Anlage \
  zur landseitigen Stromversorgung von Binnenschiffen errichtet wird;"

def zitat_art12_1_2 : Zitat := zitat "02023R1804-20260108" "Art. 12 Abs. 2"
  "Die Mitgliedstaaten können Flughäfen des TEN-V-Netzes, die in den letzten drei Jahren \
  durchschnittlich weniger als 10 000 gewerbliche Flugbewegungen pro Jahr aufwiesen, von der \
  Verpflichtung befreien, stationäre Luftfahrzeuge an allen Luftfahrzeugvorfeldpositionen mit \
  Strom zu versorgen."

def zitat_art12_3_4 : Zitat := zitat "02023R1804-20260108" "Art. 12 Abs. 4"
  "Die Mitgliedstaaten ergreifen die erforderlichen Maßnahmen, um sicherzustellen, dass \
  spätestens ab 1. Januar 2030 der gemäß Absatz 1 gelieferte Strom aus dem Stromnetz kommt oder \
  vor Ort ohne Nutzung fossiler Brennstoffe erzeugt wird."

def zitat_art25_2 : Zitat := zitat "02023R1804-20260108" "Art. 25 Abs. 2"
  "Bezugnahmen auf die Richtlinie 2014/94/EU gelten als Bezugnahmen auf die vorliegende \
  Verordnung und sind gemäß der Entsprechungstabelle in Anhang IV zu lesen."

def zitat_art26 : Zitat := zitat "02023R1804-20260108" "Art. 26"
  "Sie gilt ab dem 13. April 2024."

def zitat_anhangIII_de_22kw : Zitat := zitat "02023R1804-20260108" "Anhang III"
  "7,4 kW ≤ P < 22 kW"

def zitat_erwg11_oeffentlich : Zitat := zitat "32023R1804" "ErwG 11"
  "Ladepunkte oder Zapfstellen auf privatem Grund, zu denen nur ein begrenzter, bestimmter \
  Personenkreis Zugang hat, beispielsweise Parkplätze von Bürogebäuden, zu denen nur \
  Beschäftigte oder befugte Personen Zugang haben, sollten nicht als öffentlich zugängliche \
  Ladepunkte oder Zapfstellen betrachtet werden."

/-! ## Art. 1–2 & Anhang III: Zentrale Begriffsbestimmungen und Klassifikationen -/

/-- TEN-V-Netzkategorie (`Art. 2 Nr. 67–68`). -/
inductive TenVNetz where
  | kernnetz
  | gesamtnetz
  | ausserhalbTenV
deriving DecidableEq, Repr

/-- Fahrzeugantriebskategorie nach `Art. 2 Nr. 10, 22, 43` und Wasserstoff/Sonstige. -/
inductive FahrzeugAntrieb where
  | bev
  | phev
  | wasserstoff
  | fluessigmethan
  | konventionell
deriving DecidableEq, Repr

/-- Fahrzeugklasse nach `Art. 2 Nr. 30, 33` i. V. m. `VO (EU) 2018/858`. -/
inductive FahrzeugSegment where
  | pkwUndLeichtNfz -- M1, N1
  | schweresNfz     -- M2, M3, N2, N3
  | klasseL         -- L-Fahrzeuge
deriving DecidableEq, Repr

/-- Ladepunkt-Leistungsklasse nach `Art. 2 Nr. 31, 37, 48`. -/
inductive LadepunktKlasseArt2 where
  | ausgenommenArt2Nr48 -- ≤ 3,7 kW und Hauptzweck nicht Laden von EVs
  | normalladepunkt     -- ≤ 22 kW (und nicht ausgenommen)
  | schnellladepunkt    -- > 22 kW
deriving DecidableEq, Repr

/-- **Art. 2 Nr. 31, 37, 48:** Klassifikation eines Ladepunkts nach Leistung in Watt (`3,7 kW = 3 700 W`,
    `22 kW = 22 000 W`) und Hauptzweck. -/
def klassifiziereLadepunktArt2 (ladeleistungW : Nat) (hauptzweckIstEvLaden : Bool) :
    LadepunktKlasseArt2 :=
  if ladeleistungW ≤ 3700 ∧ !hauptzweckIstEvLaden then
    .ausgenommenArt2Nr48
  else if ladeleistungW ≤ 22000 then
    .normalladepunkt
  else
    .schnellladepunkt

/-- Lesarten zur **DE-Sprachdivergenz in Anhang III Nr. 2** bei exakt `22 kW` Dreiphasen-WS:
    DE schreibt `7,4 kW ≤ P < 22 kW` (Standardladepunkt) und `P > 22 kW` (Schnellladepunkt),
    während EN und FR `7,4 kW ≤ P ≤ 22 kW` im Einklang mit `Art. 2 Nr. 37` („höchstens 22 kW“)
    schreiben. -/
inductive LesartAnhangIII22kW where
  /-- Wörtliche DE-Fassung (`7,4 kW ≤ P < 22 kW` vs. `P > 22 kW`): `P = 22 000 W` fällt in Lücke. -/
  | wortlautDeLueckeBei22kW
  /-- EN/FR-Fassung & Art. 2 Nr. 37 (`7,4 kW ≤ P ≤ 22 kW`): `P = 22 000 W` ist Standard-WS-Normalladepunkt. -/
  | enFrUndArt2Nr37Inklusiv22kW
deriving DecidableEq, Repr

/-- Berichtskategorien für Wechselstrom-Ladepunkte (Klasse 1 WS) nach `Anhang III Nr. 2`. -/
inductive AnhangIIIKlasse1WS where
  | langsamEinphasig  -- P < 7,4 kW
  | standardDreiphasig -- 7,4 ≤ P < 22 kW (DE) bzw. 7,4 ≤ P ≤ 22 kW (EN/FR)
  | schnellDreiphasig  -- P > 22 kW
  | nichtEingeordnetDeLuecke22kW -- exakt P = 22 kW unter wörtlicher DE-Fassung
deriving DecidableEq, Repr

/-- **Anhang III Nr. 2 (Klasse 1 WS):** Einordnung nach Leistung in Watt unter expliziter Lesart. -/
def klassifiziereAnhangIIIWS (lesart : LesartAnhangIII22kW) (ladeleistungW : Nat) :
    AnhangIIIKlasse1WS :=
  if ladeleistungW < 7400 then
    .langsamEinphasig
  else if ladeleistungW < 22000 then
    .standardDreiphasig
  else if ladeleistungW = 22000 then
    match lesart with
    | .wortlautDeLueckeBei22kW => .nichtEingeordnetDeLuecke22kW
    | .enFrUndArt2Nr37Inklusiv22kW => .standardDreiphasig
  else
    .schnellDreiphasig

/-- **Art. 2 Nr. 3 Buchst. a & b:** Liegt eine Station „entlang des TEN-V-Straßennetzes“?
    Elektrische Ladestationen: `≤ 3 000 m` (`3 km`) von der nächstgelegenen Ausfahrt;
    Wasserstofftankstellen: `≤ 10 000 m` (`10 km`) von der nächstgelegenen Ausfahrt. -/
inductive StationsArtTenV where
  | stromLadestation
  | wasserstoffTankstelle
deriving DecidableEq, Repr

def entlangTenVStrassennetz (art : StationsArtTenV) (netz : TenVNetz)
    (fahrstreckeAbAusfahrtM : Nat) : Bool :=
  match netz with
  | .ausserhalbTenV => false
  | .kernnetz | .gesamtnetz =>
    match art with
    | .stromLadestation => fahrstreckeAbAusfahrtM ≤ 3000
    | .wasserstoffTankstelle => fahrstreckeAbAusfahrtM ≤ 10000

/-- **Art. 2 Nr. 45 i. V. m. ErwG 11:** Sachverhalt zur öffentlichen Zugänglichkeit einer Infrastruktur. -/
structure OeffentlicheZugaenglichkeitSachverhalt where
  aufOeffentlichemGrund : Bool
  allgemeinheitOderAllgemeineKundengruppeZugaenglich : Option Bool
  nurBegrenzterBestimmterPersonenkreis : Option Bool
  carSharingDritteAusdruecklichZugelassen : Option Bool := some true
  istCarSharingStandort : Bool := false
deriving DecidableEq, Repr

def oeffentlicheZugaenglichkeitInfoLe (a b : OeffentlicheZugaenglichkeitSachverhalt) : Prop :=
  a.aufOeffentlichemGrund = b.aufOeffentlichemGrund ∧
  optionBoolInfoLe a.allgemeinheitOderAllgemeineKundengruppeZugaenglich
    b.allgemeinheitOderAllgemeineKundengruppeZugaenglich ∧
  optionBoolInfoLe a.nurBegrenzterBestimmterPersonenkreis
    b.nurBegrenzterBestimmterPersonenkreis ∧
  optionBoolInfoLe a.carSharingDritteAusdruecklichZugelassen
    b.carSharingDritteAusdruecklichZugelassen ∧
  a.istCarSharingStandort = b.istCarSharingStandort

/-- **Art. 2 Nr. 45 i. V. m. ErwG 11:** Prüfung der öffentlichen Zugänglichkeit.
    Wichtig: Privateigentum/Privatgrund schließt Öffentlichkeit nicht aus (`Art. 2 Nr. 45`),
    wohl aber Beschränkung auf einen begrenzten, bestimmten Personenkreis (z. B. Betriebs-Parkplatz,
    ErwG 11) oder Car-Sharing ohne ausdrücklichen Drittzugang. -/
def istOeffentlichZugaenglichArt2Nr45 (s : OeffentlicheZugaenglichkeitSachverhalt) : Ergebnis :=
  let allg := optionBoolZuErgebnis s.allgemeinheitOderAllgemeineKundengruppeZugaenglich
  let nichtBegrenzt := optionBoolNichtZuErgebnis s.nurBegrenzterBestimmterPersonenkreis
  let carSharingOk :=
    if s.istCarSharingStandort then
      optionBoolZuErgebnis s.carSharingDritteAusdruecklichZugelassen
    else
      .ja
  ergebnisUnd allg (ergebnisUnd nichtBegrenzt carSharingOk)

theorem istOeffentlichZugaenglichArt2Nr45_monoton
    {a b : OeffentlicheZugaenglichkeitSachverhalt}
    (h : oeffentlicheZugaenglichkeitInfoLe a b) :
    ergebnisInfoLe (istOeffentlichZugaenglichArt2Nr45 a) (istOeffentlichZugaenglichArt2Nr45 b) := by
  rcases h with ⟨_, h1, h2, h3, h4⟩
  unfold istOeffentlichZugaenglichArt2Nr45
  apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h1)
  apply ergebnisUnd_monoton (optionBoolNichtZuErgebnis_monoton h2)
  rw [h4]
  cases b.istCarSharingStandort
  · exact ergebnisInfoLe_refl _
  · exact optionBoolZuErgebnis_monoton h3

/-! ## Art. 3 Abs. 1–3: Flottenbasierte Ladeleistungsziele und 15 %-Abschwächung -/

/-- **Art. 3 Abs. 1 UAbs. 2 Buchst. a–b:** Erforderliche Gesamtladeleistung in **Watt**
    (`1 300 W` pro zugelassenem BEV + `800 W` pro zugelassenem PHEV; exakte Ganzzahlarithmetik). -/
def erforderlicheFlottenLadeleistungW (anzahlBEV anzahlPHEV : Nat) : Nat :=
  1300 * anzahlBEV + 800 * anzahlPHEV

/-- **Art. 3 Abs. 1:** Ist das flottenbasierte Ladeleistungsziel erreicht (ab Ende 2024)? -/
def flottenZielArt3Abs1Erfuellt (jahr : Nat) (anzahlBEV anzahlPHEV vorhandeneLeistungW : Nat) :
    Ergebnis :=
  if jahr < 2024 then
    .nein
  else
    boolZuErgebnis (vorhandeneLeistungW ≥ erforderlicheFlottenLadeleistungW anzahlBEV anzahlPHEV)

/-- Sachverhalt für den Abschwächungs- oder Aussetzungsantrag nach `Art. 3 Abs. 2`. -/
structure FlottenAusnahmeAntragArt3Abs2 where
  anzahlBEV : Nat
  gesamtFlottePkwUndLNfz : Nat
  nachteiligeAuswirkungenNachgewiesen : Option Bool
  antragBegruendetBeiKommission : Option Bool
deriving DecidableEq, Repr

def flottenAusnahmeInfoLe (a b : FlottenAusnahmeAntragArt3Abs2) : Prop :=
  a.anzahlBEV = b.anzahlBEV ∧
  a.gesamtFlottePkwUndLNfz = b.gesamtFlottePkwUndLNfz ∧
  optionBoolInfoLe a.nachteiligeAuswirkungenNachgewiesen b.nachteiligeAuswirkungenNachgewiesen ∧
  optionBoolInfoLe a.antragBegruendetBeiKommission b.antragBegruendetBeiKommission

/-- **Art. 3 Abs. 2:** Exakte `15 %`-BEV-Anteilsprüfung ohne Rundungsverlust
    (`100 * anzahlBEV ≥ 15 * gesamtflotte` bei nicht-leerer Flotte). -/
def erreicht15ProzentBevAnteilArt3Abs2 (anzahlBEV gesamtFlotte : Nat) : Bool :=
  gesamtFlotte > 0 ∧ 100 * anzahlBEV ≥ 15 * gesamtFlotte

/-- **Art. 3 Abs. 2:** Darf der Mitgliedstaat bei der Kommission eine Genehmigung niedrigerer
    Anforderungen oder der Aussetzung beantragen? -/
def antragFlottenAbschwaechungZulaessigArt3Abs2 (s : FlottenAusnahmeAntragArt3Abs2) : Ergebnis :=
  let schwelleOk := boolZuErgebnis (erreicht15ProzentBevAnteilArt3Abs2 s.anzahlBEV s.gesamtFlottePkwUndLNfz)
  ergebnisUnd schwelleOk
    (ergebnisUnd (optionBoolZuErgebnis s.nachteiligeAuswirkungenNachgewiesen)
      (optionBoolZuErgebnis s.antragBegruendetBeiKommission))

theorem antragFlottenAbschwaechungZulaessigArt3Abs2_monoton
    {a b : FlottenAusnahmeAntragArt3Abs2} (h : flottenAusnahmeInfoLe a b) :
    ergebnisInfoLe (antragFlottenAbschwaechungZulaessigArt3Abs2 a)
      (antragFlottenAbschwaechungZulaessigArt3Abs2 b) := by
  rcases h with ⟨h1, h2, h3, h4⟩
  unfold antragFlottenAbschwaechungZulaessigArt3Abs2
  rw [h1, h2]
  apply ergebnisUnd_monoton (ergebnisInfoLe_refl _)
  exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h3) (optionBoolZuErgebnis_monoton h4)

/-- **Art. 3 Abs. 3:** Entscheidungsfrist der Kommission (`6 Monate`). -/
def kommissionsFristArt3Abs3Monate : Nat := 6

/-! ## Art. 3 Abs. 4–11: TEN-V-Ladekorridore für Pkw und leichte Nutzfahrzeuge -/

/-- Stufen der TEN-V-Ladekorridore für leichte Nutzfahrzeuge (`Art. 3 Abs. 4`). -/
inductive TenVLeichtStufe where
  | kern2025        -- 400 kW, ≥ 1× 150 kW, ≤ 60 km, bis 31.12.2025
  | kern2027        -- 600 kW, ≥ 2× 150 kW, ≤ 60 km, bis 31.12.2027
  | gesamt2027_50p  -- ≥ 50 % Netzlänge, 300 kW, ≥ 1× 150 kW, ≤ 60 km, bis 31.12.2027
  | gesamt2030      -- 100 %, 300 kW, ≥ 1× 150 kW, ≤ 60 km, bis 31.12.2030
  | gesamt2035      -- 100 %, 600 kW, ≥ 2× 150 kW, ≤ 60 km, bis 31.12.2035
deriving DecidableEq, Repr

/-- Mindest-Gesamtladeleistung eines Ladestandorts in kW nach `Art. 3 Abs. 4`. -/
def sollStandortLeistungLeichtKW : TenVLeichtStufe → Nat
  | .kern2025 => 400
  | .kern2027 => 600
  | .gesamt2027_50p => 300
  | .gesamt2030 => 300
  | .gesamt2035 => 600

/-- Mindestanzahl von `≥ 150 kW`-Einzelladepunkten nach `Art. 3 Abs. 4`. -/
def sollAnzahl150kWLeicht : TenVLeichtStufe → Nat
  | .kern2025 => 1
  | .kern2027 => 2
  | .gesamt2027_50p => 1
  | .gesamt2030 => 1
  | .gesamt2035 => 2

/-- Fristende der jeweiligen Stufe nach `Art. 3 Abs. 4`. -/
def fristTenVLeichtStufe : TenVLeichtStufe → DatumZahl
  | .kern2025 => stichtagEnde2025
  | .kern2027 => stichtagEnde2027
  | .gesamt2027_50p => stichtagEnde2027
  | .gesamt2030 => stichtagEnde2030
  | .gesamt2035 => stichtagEnde2035

/-- **Art. 3 Abs. 5:** Exakte `50 %`-Längenberechnung für das TEN-V-Gesamtstraßennetz bis 31. 12. 2027.
    Abschnitte mit Abstand `> 60 km` zählen nicht im Zähler (`Art. 3 Abs. 5 Buchst. b`). -/
def gesamtnetz50ProzentErfuelltArt3Abs5 (zaehlerAbgedeckteKmBis60Km nennerGesamtnetzKm : Nat) :
    Bool :=
  nennerGesamtnetzKm > 0 ∧ 2 * zaehlerAbgedeckteKmBis60Km ≥ nennerGesamtnetzKm

/-- **Art. 3 Abs. 7–9:** Sachverhalt für verkehrsarme Ausnahmen entlang des TEN-V-Netzes (Pkw/lNfz). -/
structure VerkehrsarmAusnahmeLeicht where
  durchschnittlicherTagesverkehrLNfz : Option Nat
  soziooekonomischNichtGerechtfertigt : Option Bool
  bedientNurEineFahrtrichtung : Bool
  leichtZugaenglichUndAusgeschildert : Option Bool
  abstandAusgeschildert : Option Bool
  derKommissionGemeldet : Option Bool
deriving DecidableEq, Repr

def verkehrsarmLeichtInfoLe (a b : VerkehrsarmAusnahmeLeicht) : Prop :=
  optionInfoLe a.durchschnittlicherTagesverkehrLNfz b.durchschnittlicherTagesverkehrLNfz ∧
  optionBoolInfoLe a.soziooekonomischNichtGerechtfertigt b.soziooekonomischNichtGerechtfertigt ∧
  a.bedientNurEineFahrtrichtung = b.bedientNurEineFahrtrichtung ∧
  optionBoolInfoLe a.leichtZugaenglichUndAusgeschildert b.leichtZugaenglichUndAusgeschildert ∧
  optionBoolInfoLe a.abstandAusgeschildert b.abstandAusgeschildert ∧
  optionBoolInfoLe a.derKommissionGemeldet b.derKommissionGemeldet

/-- **Art. 3 Abs. 7:** Ein einziger Standort darf beide Fahrtrichtungen (mit Einfach-Anforderungen)
    bedienen bei `< 8 500` Pkw/lNfz Tagesverkehr und fehlender sozioökonomischer Rechtfertigung. -/
def ausnahmeBeideRichtungenArt3Abs7 (s : VerkehrsarmAusnahmeLeicht) : Ergebnis :=
  ergebnisUnd (optionNatLt s.durchschnittlicherTagesverkehrLNfz 8500)
    (ergebnisUnd (optionBoolZuErgebnis s.soziooekonomischNichtGerechtfertigt)
      (optionBoolZuErgebnis s.leichtZugaenglichUndAusgeschildert))

/-- **Art. 3 Abs. 8:** Bis zu `50 %` Reduktion der Gesamtladeleistung bei `< 8 500` Pkw/lNfz
    Tagesverkehr, fehlender sozioökonomischer Rechtfertigung und Bedienung nur einer Fahrtrichtung. -/
def ausnahmeLeistungsreduktion50Art3Abs8 (s : VerkehrsarmAusnahmeLeicht) : Ergebnis :=
  ergebnisUnd (optionNatLt s.durchschnittlicherTagesverkehrLNfz 8500)
    (ergebnisUnd (optionBoolZuErgebnis s.soziooekonomischNichtGerechtfertigt)
      (boolZuErgebnis s.bedientNurEineFahrtrichtung))

/-- **Art. 3 Abs. 9:** Vergrößerung des Höchstabstands von `60 km` auf bis zu `100 km` bei
    `< 3 000` Pkw/lNfz Tagesverkehr und angemessener Ausschilderung. -/
def ausnahmeAbstand100KmArt3Abs9 (s : VerkehrsarmAusnahmeLeicht) : Ergebnis :=
  ergebnisUnd (optionNatLt s.durchschnittlicherTagesverkehrLNfz 3000)
    (optionBoolZuErgebnis s.abstandAusgeschildert)

/-- Lesarten zum **Fehlverweis in `Art. 3 Abs. 10` (DE, EN und FR übereinstimmend!)**:
    Der Text verweist auf eine Meldung nach **Absatz 7** (Beidrichtungs-Standort `< 8 500` Kfz/Tag),
    ordnet aber als Rechtsfolge die Erfüllungsfiktion für die **maximale Entfernung** an — was
    systematisch nur zur `100 km`-Abstandsausnahme in **Absatz 9** (`< 3 000` Kfz/Tag, vgl. korrekt
    `Art. 4 Abs. 7 → Abs. 6`) passt. -/
inductive LesartArt3Abs10Fehlverweis where
  /-- Wörtliche Bindung an `Absatz 7` (DE/EN/FR). -/
  | wortlautAbsatz7
  /-- Teleologische Korrektur auf `Absatz 9` (analog `Art. 4 Abs. 7 → Abs. 6`). -/
  | teleologischAbsatz9
deriving DecidableEq, Repr

/-- **Art. 3 Abs. 10:** Greift die Erfüllungsfiktion für die maximale Entfernung nach Abs. 4? -/
def abstandsFiktionArt3Abs10 (lesart : LesartArt3Abs10Fehlverweis)
    (s : VerkehrsarmAusnahmeLeicht) : Ergebnis :=
  let tatbestand :=
    match lesart with
    | .wortlautAbsatz7 => ausnahmeBeideRichtungenArt3Abs7 s
    | .teleologischAbsatz9 => ausnahmeAbstand100KmArt3Abs9 s
  ergebnisUnd tatbestand (optionBoolZuErgebnis s.derKommissionGemeldet)

/-- Sachverhalt zur Prüfung eines einzelnen Pkw/lNfz-Ladestandorts entlang TEN-V (`Art. 3 Abs. 4`). -/
structure TenVLeichtStandortSachverhalt where
  stufe : TenVLeichtStufe
  abstandKm : Nat
  gesamtLeistungKW : Nat
  anzahlLadepunkteMind150KW : Nat
  ausnahme : VerkehrsarmAusnahmeLeicht
deriving DecidableEq, Repr

def tenVLeichtStandortInfoLe (a b : TenVLeichtStandortSachverhalt) : Prop :=
  a.stufe = b.stufe ∧ a.abstandKm = b.abstandKm ∧
  a.gesamtLeistungKW = b.gesamtLeistungKW ∧
  a.anzahlLadepunkteMind150KW = b.anzahlLadepunkteMind150KW ∧
  verkehrsarmLeichtInfoLe a.ausnahme b.ausnahme

/-- **Art. 3 Abs. 4, 8, 9:** Prüft, ob ein TEN-V-Ladestandort für leichte Nutzfahrzeuge die
    Abstands-, Leistungs- und Einzelladepunkt-Anforderungen (ggf. unter Ausnahme nach Abs. 8–9)
    erfüllt. Exakte ganzzahlige Prüfung der 50 %-Reduktion: `2 * gesamtLeistungKW ≥ soll`. -/
def standortErfuelltArt3Abs4 (s : TenVLeichtStandortSachverhalt) : Ergebnis :=
  let sollKW := sollStandortLeistungLeichtKW s.stufe
  let sollPunkte := sollAnzahl150kWLeicht s.stufe
  let punkteOk := boolZuErgebnis (s.anzahlLadepunkteMind150KW ≥ sollPunkte)
  let abstandOk :=
    if s.abstandKm ≤ 60 then .ja
    else if s.abstandKm ≤ 100 then ausnahmeAbstand100KmArt3Abs9 s.ausnahme
    else .nein
  let leistungOk :=
    if s.gesamtLeistungKW ≥ sollKW then .ja
    else if 2 * s.gesamtLeistungKW ≥ sollKW then ausnahmeLeistungsreduktion50Art3Abs8 s.ausnahme
    else .nein
  ergebnisUnd punkteOk (ergebnisUnd abstandOk leistungOk)

theorem ausnahmeBeideRichtungenArt3Abs7_monoton {a b : VerkehrsarmAusnahmeLeicht}
    (h : verkehrsarmLeichtInfoLe a b) :
    ergebnisInfoLe (ausnahmeBeideRichtungenArt3Abs7 a) (ausnahmeBeideRichtungenArt3Abs7 b) := by
  rcases h with ⟨h1, h2, _, h4, _, _⟩
  exact ergebnisUnd_monoton (optionNatLt_monoton h1)
    (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h2) (optionBoolZuErgebnis_monoton h4))

theorem ausnahmeLeistungsreduktion50Art3Abs8_monoton {a b : VerkehrsarmAusnahmeLeicht}
    (h : verkehrsarmLeichtInfoLe a b) :
    ergebnisInfoLe (ausnahmeLeistungsreduktion50Art3Abs8 a)
      (ausnahmeLeistungsreduktion50Art3Abs8 b) := by
  rcases h with ⟨h1, h2, h3, _, _, _⟩
  unfold ausnahmeLeistungsreduktion50Art3Abs8
  rw [h3]
  exact ergebnisUnd_monoton (optionNatLt_monoton h1)
    (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h2) (ergebnisInfoLe_refl _))

theorem ausnahmeAbstand100KmArt3Abs9_monoton {a b : VerkehrsarmAusnahmeLeicht}
    (h : verkehrsarmLeichtInfoLe a b) :
    ergebnisInfoLe (ausnahmeAbstand100KmArt3Abs9 a) (ausnahmeAbstand100KmArt3Abs9 b) := by
  rcases h with ⟨h1, _, _, _, h5, _⟩
  exact ergebnisUnd_monoton (optionNatLt_monoton h1) (optionBoolZuErgebnis_monoton h5)

theorem abstandsFiktionArt3Abs10_monoton (l : LesartArt3Abs10Fehlverweis)
    {a b : VerkehrsarmAusnahmeLeicht} (h : verkehrsarmLeichtInfoLe a b) :
    ergebnisInfoLe (abstandsFiktionArt3Abs10 l a) (abstandsFiktionArt3Abs10 l b) := by
  have h6 := h.2.2.2.2.2
  cases l
  · exact ergebnisUnd_monoton (ausnahmeBeideRichtungenArt3Abs7_monoton h)
      (optionBoolZuErgebnis_monoton h6)
  · exact ergebnisUnd_monoton (ausnahmeAbstand100KmArt3Abs9_monoton h)
      (optionBoolZuErgebnis_monoton h6)

theorem standortErfuelltArt3Abs4_monoton {a b : TenVLeichtStandortSachverhalt}
    (h : tenVLeichtStandortInfoLe a b) :
    ergebnisInfoLe (standortErfuelltArt3Abs4 a) (standortErfuelltArt3Abs4 b) := by
  rcases h with ⟨h1, h2, h3, h4, h5⟩
  unfold standortErfuelltArt3Abs4
  rw [h1, h2, h3, h4]
  apply ergebnisUnd_monoton (ergebnisInfoLe_refl _)
  apply ergebnisUnd_monoton
  · split
    · exact ergebnisInfoLe_refl _
    · split
      · exact ausnahmeAbstand100KmArt3Abs9_monoton h5
      · exact ergebnisInfoLe_refl _
  · split
    · exact ergebnisInfoLe_refl _
    · split
      · exact ausnahmeLeistungsreduktion50Art3Abs8_monoton h5
      · exact ergebnisInfoLe_refl _

/-! ## Art. 4: TEN-V-Ladeinfrastruktur für schwere Nutzfahrzeuge -/

/-- Stufen der TEN-V-Streckenziele für schwere Nutzfahrzeuge (`Art. 4 Abs. 1 Buchst. a–d`). -/
inductive TenVSchwerStufe where
  | netz2025_15p    -- 15 % TEN-V, 1 400 kW, ≥ 1× 350 kW, ≤ 120 km Zählerkappung
  | kern2027_50p    -- 50 % TEN-V (Kern), 2 800 kW, ≥ 2× 350 kW, ≤ 120 km Zählerkappung
  | gesamt2027_50p  -- 50 % TEN-V (Gesamt), 1 400 kW, ≥ 1× 350 kW, ≤ 120 km Zählerkappung
  | kern2030        -- 100 % Kernnetz, 3 600 kW, ≥ 2× 350 kW, ≤ 60 km
  | gesamt2030      -- 100 % Gesamtnetz, 1 500 kW, ≥ 1× 350 kW, ≤ 100 km
deriving DecidableEq, Repr

def sollStandortLeistungSchwerKW : TenVSchwerStufe → Nat
  | .netz2025_15p => 1400
  | .kern2027_50p => 2800
  | .gesamt2027_50p => 1400
  | .kern2030 => 3600
  | .gesamt2030 => 1500

def sollAnzahl350kWSchwer : TenVSchwerStufe → Nat
  | .netz2025_15p => 1
  | .kern2027_50p => 2
  | .gesamt2027_50p => 1
  | .kern2030 => 2
  | .gesamt2030 => 1

def maxAbstandSchwerKm : TenVSchwerStufe → Nat
  | .netz2025_15p => 120   -- Art. 4 Abs. 2 Buchst. b Zählerkappung
  | .kern2027_50p => 120
  | .gesamt2027_50p => 120
  | .kern2030 => 60        -- Art. 4 Abs. 1 Buchst. c
  | .gesamt2030 => 100     -- Art. 4 Abs. 1 Buchst. d

/-- **Art. 4 Abs. 1 Buchst. a–b i. V. m. Abs. 2:** Exakte Prüfung der `15 %`- (2025) bzw.
    `50 %`-Netzlängenabdeckung (2027) für schwere Nutzfahrzeuge. -/
def schwerNetzAnteilErfuelltArt4Abs2 (ist2027 : Bool)
    (zaehlerKmBis120Km nennerGesamtTenVKm : Nat) : Bool :=
  nennerGesamtTenVKm > 0 ∧
  if ist2027 then
    2 * zaehlerKmBis120Km ≥ nennerGesamtTenVKm
  else
    100 * zaehlerKmBis120Km ≥ 15 * nennerGesamtTenVKm

/-- **Art. 4 Abs. 1 Buchst. e–f:** Sichere und gesicherte Parkplätze (`2× 100 kW` bis 31. 12. 2027,
    `4× 100 kW` bis 31. 12. 2030). -/
def sichererParkplatzSchwerErfuellt (ist2030 : Bool)
    (anzahlStationenMind100KW : Nat) : Bool :=
  if ist2030 then anzahlStationenMind100KW ≥ 4 else anzahlStationenMind100KW ≥ 2

/-- **Art. 4 Abs. 1 Buchst. g–h:** Städtische Knoten (`900 kW` bis 31. 12. 2025, `1 800 kW` bis
    31. 12. 2030, jeweils abgegeben von Stationen mit individueller Ladeleistung `≥ 150 kW`). -/
def staedtischerKnotenSchwerErfuellt (ist2030 : Bool)
    (gesamtLeistungAusMind150KWStationenKW : Nat) : Bool :=
  if ist2030 then
    gesamtLeistungAusMind150KWStationenKW ≥ 1800
  else
    gesamtLeistungAusMind150KWStationenKW ≥ 900

/-- **Art. 4 Abs. 4–8:** Ausnahmesachverhalt für schwere Nutzfahrzeuge (verkehrsarme Straßen +
    Zypern-Sonderausnahme). -/
structure AusnahmeSchwerArt4 where
  durchschnittlicherTagesverkehrSNfz : Option Nat
  soziooekonomischNichtGerechtfertigt : Option Bool
  bedientNurEineFahrtrichtung : Bool
  leichtZugaenglichUndAusgeschildert : Option Bool
  abstandAusgeschildert : Option Bool
  derKommissionGemeldet : Option Bool
  mitgliedstaat : Mitgliedstaat
  kommissionsGenehmigungZypernAktiv : Option Bool := some false
deriving DecidableEq, Repr

def ausnahmeSchwerInfoLe (a b : AusnahmeSchwerArt4) : Prop :=
  optionInfoLe a.durchschnittlicherTagesverkehrSNfz b.durchschnittlicherTagesverkehrSNfz ∧
  optionBoolInfoLe a.soziooekonomischNichtGerechtfertigt b.soziooekonomischNichtGerechtfertigt ∧
  a.bedientNurEineFahrtrichtung = b.bedientNurEineFahrtrichtung ∧
  optionBoolInfoLe a.leichtZugaenglichUndAusgeschildert b.leichtZugaenglichUndAusgeschildert ∧
  optionBoolInfoLe a.abstandAusgeschildert b.abstandAusgeschildert ∧
  optionBoolInfoLe a.derKommissionGemeldet b.derKommissionGemeldet ∧
  a.mitgliedstaat = b.mitgliedstaat ∧
  optionBoolInfoLe a.kommissionsGenehmigungZypernAktiv b.kommissionsGenehmigungZypernAktiv

/-- **Art. 4 Abs. 5:** Bis zu `50 %` Leistungsreduktion bei `< 2 000` sNfz/Tag und Einrichtungsbetrieb. -/
def ausnahmeLeistungsreduktion50Art4Abs5 (s : AusnahmeSchwerArt4) : Ergebnis :=
  ergebnisUnd (optionNatLt s.durchschnittlicherTagesverkehrSNfz 2000)
    (ergebnisUnd (optionBoolZuErgebnis s.soziooekonomischNichtGerechtfertigt)
      (boolZuErgebnis s.bedientNurEineFahrtrichtung))

/-- **Art. 4 Abs. 6:** Abstand bis `100 km` im TEN-V-Kernnetz bei `< 800` sNfz/Tag und Ausschilderung. -/
def ausnahmeAbstand100KmArt4Abs6 (s : AusnahmeSchwerArt4) : Ergebnis :=
  ergebnisUnd (optionNatLt s.durchschnittlicherTagesverkehrSNfz 800)
    (optionBoolZuErgebnis s.abstandAusgeschildert)

/-- **Art. 4 Abs. 7:** Korrekte Erfüllungsfiktion bei Meldung der Abs.-6-Ausnahme! -/
def abstandsFiktionArt4Abs7 (s : AusnahmeSchwerArt4) : Ergebnis :=
  ergebnisUnd (ausnahmeAbstand100KmArt4Abs6 s) (optionBoolZuErgebnis s.derKommissionGemeldet)

/-- **Art. 4 Abs. 8:** Zypern-Sonderausnahme (nur `.CY` mit gültiger Kommissionsgenehmigung, max. 4 Jahre). -/
def zypernAusnahmeAktivArt4Abs8 (s : AusnahmeSchwerArt4) : Ergebnis :=
  if s.mitgliedstaat = .CY then
    optionBoolZuErgebnis s.kommissionsGenehmigungZypernAktiv
  else
    .nein

/-- **Art. 4 Abs. 1, 5, 6, 8:** Standortprüfung für schwere Nutzfahrzeuge. -/
def standortErfuelltArt4Abs1 (stufe : TenVSchwerStufe) (abstandKm gesamtLeistungKW anzahl350kW : Nat)
    (ausnahme : AusnahmeSchwerArt4) : Ergebnis :=
  let sollKW := sollStandortLeistungSchwerKW stufe
  let sollPunkte := sollAnzahl350kWSchwer stufe
  let maxKm := maxAbstandSchwerKm stufe
  let punkteOk := boolZuErgebnis (anzahl350kW ≥ sollPunkte)
  let abstandOk :=
    if abstandKm ≤ maxKm then .ja
    else if stufe = .kern2030 ∧ abstandKm ≤ 100 then
      ergebnisOder (ausnahmeAbstand100KmArt4Abs6 ausnahme) (zypernAusnahmeAktivArt4Abs8 ausnahme)
    else .nein
  let leistungOk :=
    if gesamtLeistungKW ≥ sollKW then .ja
    else
      let red50 :=
        if 2 * gesamtLeistungKW ≥ sollKW then ausnahmeLeistungsreduktion50Art4Abs5 ausnahme
        else .nein
      ergebnisOder red50 (zypernAusnahmeAktivArt4Abs8 ausnahme)
  ergebnisUnd punkteOk (ergebnisUnd abstandOk leistungOk)

theorem ausnahmeLeistungsreduktion50Art4Abs5_monoton {a b : AusnahmeSchwerArt4}
    (h : ausnahmeSchwerInfoLe a b) :
    ergebnisInfoLe (ausnahmeLeistungsreduktion50Art4Abs5 a)
      (ausnahmeLeistungsreduktion50Art4Abs5 b) := by
  rcases h with ⟨h1, h2, h3, _, _, _, _, _⟩
  unfold ausnahmeLeistungsreduktion50Art4Abs5
  rw [h3]
  exact ergebnisUnd_monoton (optionNatLt_monoton h1)
    (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h2) (ergebnisInfoLe_refl _))

theorem ausnahmeAbstand100KmArt4Abs6_monoton {a b : AusnahmeSchwerArt4}
    (h : ausnahmeSchwerInfoLe a b) :
    ergebnisInfoLe (ausnahmeAbstand100KmArt4Abs6 a) (ausnahmeAbstand100KmArt4Abs6 b) := by
  rcases h with ⟨h1, _, _, _, h5, _, _, _⟩
  exact ergebnisUnd_monoton (optionNatLt_monoton h1) (optionBoolZuErgebnis_monoton h5)

theorem abstandsFiktionArt4Abs7_monoton {a b : AusnahmeSchwerArt4}
    (h : ausnahmeSchwerInfoLe a b) :
    ergebnisInfoLe (abstandsFiktionArt4Abs7 a) (abstandsFiktionArt4Abs7 b) := by
  exact ergebnisUnd_monoton (ausnahmeAbstand100KmArt4Abs6_monoton h)
    (optionBoolZuErgebnis_monoton h.2.2.2.2.2.1)

theorem zypernAusnahmeAktivArt4Abs8_monoton {a b : AusnahmeSchwerArt4}
    (h : ausnahmeSchwerInfoLe a b) :
    ergebnisInfoLe (zypernAusnahmeAktivArt4Abs8 a) (zypernAusnahmeAktivArt4Abs8 b) := by
  rcases h with ⟨_, _, _, _, _, _, h7, h8⟩
  unfold zypernAusnahmeAktivArt4Abs8
  rw [h7]
  split
  · exact optionBoolZuErgebnis_monoton h8
  · exact ergebnisInfoLe_refl _

theorem standortErfuelltArt4Abs1_monoton (stufe : TenVSchwerStufe)
    (abstandKm gesamtLeistungKW anzahl350kW : Nat) {a b : AusnahmeSchwerArt4}
    (h : ausnahmeSchwerInfoLe a b) :
    ergebnisInfoLe (standortErfuelltArt4Abs1 stufe abstandKm gesamtLeistungKW anzahl350kW a)
      (standortErfuelltArt4Abs1 stufe abstandKm gesamtLeistungKW anzahl350kW b) := by
  unfold standortErfuelltArt4Abs1
  apply ergebnisUnd_monoton (ergebnisInfoLe_refl _)
  apply ergebnisUnd_monoton
  · split
    · exact ergebnisInfoLe_refl _
    · split
      · exact ergebnisOder_monoton (ausnahmeAbstand100KmArt4Abs6_monoton h)
          (zypernAusnahmeAktivArt4Abs8_monoton h)
      · exact ergebnisInfoLe_refl _
  · split
    · exact ergebnisInfoLe_refl _
    · apply ergebnisOder_monoton
      · split
        · exact ausnahmeLeistungsreduktion50Art4Abs5_monoton h
        · exact ergebnisInfoLe_refl _
      · exact zypernAusnahmeAktivArt4Abs8_monoton h

/-! ## Art. 6 & 8: Wasserstofftankstellen und Flüssigmethan-Übergang -/

/-- Sachverhalt einer öffentlich zugänglichen Wasserstofftankstelle im TEN-V-Kernnetz (`Art. 6`). -/
structure WasserstoffStationArt6 where
  abstandKernnetzKm : Nat
  kapazitaetKgProTag : Nat -- 1 t/Tag = 1 000 kg/Tag
  hat700BarZapfsaeule : Bool
  ausgelegtFuerLeichtUndSchwer : Bool -- Art. 6 Abs. 3
  durchschnittlicherTagesverkehrSNfz : Option Nat
  soziooekonomischNichtGerechtfertigt : Option Bool
  gebietAeussersteRandlageOderKleineInsel : Bool := false
  kostenUnverhaeltnismaessigArt6Abs5 : Option Bool := some false
deriving DecidableEq, Repr

def wasserstoffStationInfoLe (a b : WasserstoffStationArt6) : Prop :=
  a.abstandKernnetzKm = b.abstandKernnetzKm ∧
  a.kapazitaetKgProTag = b.kapazitaetKgProTag ∧
  a.hat700BarZapfsaeule = b.hat700BarZapfsaeule ∧
  a.ausgelegtFuerLeichtUndSchwer = b.ausgelegtFuerLeichtUndSchwer ∧
  optionInfoLe a.durchschnittlicherTagesverkehrSNfz b.durchschnittlicherTagesverkehrSNfz ∧
  optionBoolInfoLe a.soziooekonomischNichtGerechtfertigt b.soziooekonomischNichtGerechtfertigt ∧
  a.gebietAeussersteRandlageOderKleineInsel = b.gebietAeussersteRandlageOderKleineInsel ∧
  optionBoolInfoLe a.kostenUnverhaeltnismaessigArt6Abs5 b.kostenUnverhaeltnismaessigArt6Abs5

/-- **Art. 6 Abs. 5:** Befreiung für Gebiete in äußerster Randlage (`Art. 349 AEUV`) oder kleine
    Verbund- bzw. isolierte Inselnetze nach `RL (EU) 2019/944` bei unverhältnismäßigen Kosten. -/
def wasserstoffAusnahmeRandlageArt6Abs5 (s : WasserstoffStationArt6) : Ergebnis :=
  if s.gebietAeussersteRandlageOderKleineInsel then
    optionBoolZuErgebnis s.kostenUnverhaeltnismaessigArt6Abs5
  else
    .nein

/-- **Art. 6 Abs. 1, 3, 4, 5:** Prüft die Anforderungen an Wasserstofftankstellen bis `31. 12. 2030`:
    `≤ 200 km`, `≥ 1 000 kg/Tag` (bzw. `≥ 500 kg/Tag` unter Abs.-4-Ausnahme bei `< 2 000` sNfz/Tag),
    `≥ 700 bar`-Zapfsäule und Auslegung für leichte und schwere Nutzfahrzeuge (`Abs. 3`), sofern
    keine Abs.-5-Befreiung greift. -/
def wasserstoffStationErfuelltArt6 (s : WasserstoffStationArt6) : Ergebnis :=
  let befreitAbs5 := wasserstoffAusnahmeRandlageArt6Abs5 s
  let basisOk :=
    boolZuErgebnis (s.abstandKernnetzKm ≤ 200 ∧ s.hat700BarZapfsaeule ∧ s.ausgelegtFuerLeichtUndSchwer)
  let kapazitaetOk :=
    if s.kapazitaetKgProTag ≥ 1000 then .ja
    else if s.kapazitaetKgProTag ≥ 500 then
      ergebnisUnd (optionNatLt s.durchschnittlicherTagesverkehrSNfz 2000)
        (optionBoolZuErgebnis s.soziooekonomischNichtGerechtfertigt)
    else .nein
  ergebnisOder befreitAbs5 (ergebnisUnd basisOk kapazitaetOk)

theorem wasserstoffStationErfuelltArt6_monoton {a b : WasserstoffStationArt6}
    (h : wasserstoffStationInfoLe a b) :
    ergebnisInfoLe (wasserstoffStationErfuelltArt6 a) (wasserstoffStationErfuelltArt6 b) := by
  rcases h with ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩
  unfold wasserstoffStationErfuelltArt6 wasserstoffAusnahmeRandlageArt6Abs5
  rw [h1, h2, h3, h4, h7]
  apply ergebnisOder_monoton
  · split
    · exact optionBoolZuErgebnis_monoton h8
    · exact ergebnisInfoLe_refl _
  · apply ergebnisUnd_monoton (ergebnisInfoLe_refl _)
    split
    · exact ergebnisInfoLe_refl _
    · split
      · exact ergebnisUnd_monoton (optionNatLt_monoton h5) (optionBoolZuErgebnis_monoton h6)
      · exact ergebnisInfoLe_refl _

/-- **Art. 8:** Übergangsziel Flüssigmethan (LNG/Flüssigbiogas/synthetisches Flüssigmethan) entlang
    des TEN-V-Kernnetzes bis `31. 12. 2024` unter Nachfrage- und Verhältnismäßigkeitsvorbehalt. -/
structure FluessigmethanPflichtArt8 where
  entlangTenVKernnetz : Bool
  entsprechendeNachfrage : Option Bool
  kostenUnverhaeltnismaessig : Option Bool
deriving DecidableEq, Repr

def fluessigmethanInfoLe (a b : FluessigmethanPflichtArt8) : Prop :=
  a.entlangTenVKernnetz = b.entlangTenVKernnetz ∧
  optionBoolInfoLe a.entsprechendeNachfrage b.entsprechendeNachfrage ∧
  optionBoolInfoLe a.kostenUnverhaeltnismaessig b.kostenUnverhaeltnismaessig

def fluessigmethanPflichtBestehtArt8 (s : FluessigmethanPflichtArt8) : Ergebnis :=
  if !s.entlangTenVKernnetz then .nein
  else
    ergebnisUnd (optionBoolZuErgebnis s.entsprechendeNachfrage)
      (optionBoolNichtZuErgebnis s.kostenUnverhaeltnismaessig)

theorem fluessigmethanPflichtBestehtArt8_monoton {a b : FluessigmethanPflichtArt8}
    (h : fluessigmethanInfoLe a b) :
    ergebnisInfoLe (fluessigmethanPflichtBestehtArt8 a) (fluessigmethanPflichtBestehtArt8 b) := by
  rcases h with ⟨h1, h2, h3⟩
  unfold fluessigmethanPflichtBestehtArt8
  rw [h1]
  split
  · exact ergebnisInfoLe_refl _
  · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h2)
      (optionBoolNichtZuErgebnis_monoton h3)

/-! ## Art. 9–12: Landstrom in See- & Binnenhäfen und Stromversorgung an Flughäfen -/

/-- Schiffskategorien mit Landstrompflicht nach `Art. 9 Abs. 1 Buchst. a–c`. -/
inductive SeeschiffKategorieArt9 where
  | container          -- > 100 Anläufe/Jahr (3-Jahres-Summe > 300)
  | roroOderHsc        -- > 40 Anläufe/Jahr (3-Jahres-Summe > 120)
  | sonstigesFahrgast  -- > 25 Anläufe/Jahr (3-Jahres-Summe > 75)
deriving DecidableEq, Repr

/-- **Art. 9 Abs. 1:** Exakte 3-Jahres-Summenschwelle (ohne Divisionsrundung: `> 3 * Jahresgrenze`). -/
def dreijahresSummenSchwelleArt9 : SeeschiffKategorieArt9 → Nat
  | .container => 300        -- > 100 im 3-Jahres-Durchschnitt
  | .roroOderHsc => 120      -- > 40 im 3-Jahres-Durchschnitt
  | .sonstigesFahrgast => 75 -- > 25 im 3-Jahres-Durchschnitt

/-- Lesarten zur **DE-Sprachdivergenz in `Art. 9 Abs. 1 UAbs. 1`**:
    DE nennt in UAbs. 1 nur „Seehäfen des TEN-V-Kernnetzes“, während EN („TEN-T maritime ports“),
    FR („ports maritimes du RTE-T“) und die verbindlichen Zielvorgaben in UAbs. 2 Buchst. a–c
    ausdrücklich **Kern- und Gesamtnetz** erfassen. -/
inductive LesartArt9Abs1Seahaefen where
  | wortlautDeUAbs1NurKernnetz
  | systematischEnFrKernUndGesamtnetz
deriving DecidableEq, Repr

/-- Sachverhalt eines Seehafens für die Landstrompflicht ab `31. 12. 2029` (`Art. 9`). -/
structure SeehafenLandstromSachverhaltArt9 where
  netz : TenVNetz
  kategorie : SeeschiffKategorieArt9
  /-- Bruttoraumzahl der betroffenen Schiffe (Pflicht ab streng `> 5 000` BRZ). -/
  schiffBrz : Nat
  /-- Gesamtzahl anrechenbarer Hafenanläufe (ohne `Art. 6 Abs. 5 Buchst. a,b,c,e,g` FuelEU Maritime
      nach `Art. 9 Abs. 2`) in den vorangegangenen 3 Jahren. -/
  anrechenbareAnlaeufe3Jahre : Nat
  /-- Insel / Gebiet in äußerster Randlage (`Art. 349 AEUV`) / Ceuta & Melilla (`Art. 9 Abs. 3`). -/
  inselOderRandlageOderCeutaMelilla : Bool := false
  direktAnFestlandOderNachbarnetz : Option Bool := some true
  ausreichendNichtfossileVorOrtKapazitaet : Option Bool := some false
deriving DecidableEq, Repr

def seehafenInfoLe (a b : SeehafenLandstromSachverhaltArt9) : Prop :=
  a.netz = b.netz ∧ a.kategorie = b.kategorie ∧ a.schiffBrz = b.schiffBrz ∧
  a.anrechenbareAnlaeufe3Jahre = b.anrechenbareAnlaeufe3Jahre ∧
  a.inselOderRandlageOderCeutaMelilla = b.inselOderRandlageOderCeutaMelilla ∧
  optionBoolInfoLe a.direktAnFestlandOderNachbarnetz b.direktAnFestlandOderNachbarnetz ∧
  optionBoolInfoLe a.ausreichendNichtfossileVorOrtKapazitaet
    b.ausreichendNichtfossileVorOrtKapazitaet

/-- **Art. 9 Abs. 1–3:** Besteht die `≥ 90 %`-Landstrom-Ausstattungspflicht bis `31. 12. 2029`? -/
def seehafenLandstromPflichtArt9 (lesart : LesartArt9Abs1Seahaefen)
    (s : SeehafenLandstromSachverhaltArt9) : Ergebnis :=
  let netzErfasst :=
    match s.netz with
    | .kernnetz => true
    | .gesamtnetz =>
      match lesart with
      | .wortlautDeUAbs1NurKernnetz => false
      | .systematischEnFrKernUndGesamtnetz => true
    | .ausserhalbTenV => false
  if !netzErfasst then .nein
  else if s.schiffBrz ≤ 5000 then .nein
  else if s.anrechenbareAnlaeufe3Jahre ≤ dreijahresSummenSchwelleArt9 s.kategorie then .nein
  else if !s.inselOderRandlageOderCeutaMelilla then .ja
  else
    ergebnisOder (optionBoolZuErgebnis s.direktAnFestlandOderNachbarnetz)
      (optionBoolZuErgebnis s.ausreichendNichtfossileVorOrtKapazitaet)

theorem seehafenLandstromPflichtArt9_monoton (l : LesartArt9Abs1Seahaefen)
    {a b : SeehafenLandstromSachverhaltArt9} (h : seehafenInfoLe a b) :
    ergebnisInfoLe (seehafenLandstromPflichtArt9 l a) (seehafenLandstromPflichtArt9 l b) := by
  rcases h with ⟨h1, h2, h3, h4, h5, h6, h7⟩
  unfold seehafenLandstromPflichtArt9
  rw [h1, h2, h3, h4, h5]
  dsimp only
  cases b.netz <;> cases l <;> simp [ergebnisInfoLe_refl] <;>
  · repeat (split <;> try exact ergebnisInfoLe_refl _)
    exact ergebnisOder_monoton (optionBoolZuErgebnis_monoton h6)
      (optionBoolZuErgebnis_monoton h7)

/-- **Art. 9 Abs. 1 Buchst. a–c:** Exakte `≥ 90 %`-Quotenprüfung für die jährliche Landstromabdeckung. -/
def seehafen90ProzentQuoteErfuellt (landstromVersorgteAnlaeufe gesamtAnlaeufe : Nat) : Bool :=
  gesamtAnlaeufe > 0 ∧ 10 * landstromVersorgteAnlaeufe ≥ 9 * gesamtAnlaeufe

/-- **Art. 10:** Landstrompflicht in Binnenhäfen (mind. `1` Anlage bis `31. 12. 2024` im Kernnetz
    bzw. bis `31. 12. 2029` im Gesamtnetz). -/
def binnenhafenLandstromFristArt10 : TenVNetz → Option DatumZahl
  | .kernnetz => some stichtagEnde2024
  | .gesamtnetz => some stichtagEnde2029
  | .ausserhalbTenV => none

def binnenhafenLandstromErfuelltArt10 (netz : TenVNetz) (datum : DatumZahl)
    (anzahlLandstromAnlagen : Nat) : Ergebnis :=
  match binnenhafenLandstromFristArt10 netz with
  | none => .nein
  | some frist =>
    if datum < frist then .nein
    else boolZuErgebnis (anzahlLandstromAnlagen ≥ 1)

/-- Positionstyp auf einem Flughafen nach `Art. 2 Nr. 5–6` und `Art. 12`. -/
inductive FlughafenPositionArt12 where
  | flugsteigMitFluggastbruecke -- Frist 31. 12. 2024 (Art. 12 Abs. 1 Buchst. a)
  | vorfeldOhneFluggastbruecke  -- Frist 31. 12. 2029 (Art. 12 Abs. 1 Buchst. b)
  | enteisungsStand             -- Ausgenommen (Art. 12 Abs. 3)
  | militaerischerBereich       -- Ausgenommen (Art. 12 Abs. 3)
  | allgemeineLuftfahrtStand (maxStartgewichtKg : Nat) -- Ausgenommen bei < 5 700 kg (Art. 12 Abs. 3)
deriving DecidableEq, Repr

/-- Sachverhalt zur Stromversorgung stationärer Luftfahrzeuge (`Art. 12`). -/
structure FlughafenStromSachverhaltArt12 where
  netz : TenVNetz
  position : FlughafenPositionArt12
  gewerblicherLuftverkehr : Bool
  /-- Gesamtzahl gewerblicher Flugbewegungen in den letzten 3 Jahren (`< 30 000` entspricht
      `< 10 000` im 3-Jahres-Durchschnitt nach `Art. 12 Abs. 2`). -/
  gewerblicheFlugbewegungen3Jahre : Nat
  mitgliedstaatBefreitVorfeldArt12Abs2 : Option Bool := some false
deriving DecidableEq, Repr

def flughafenInfoLe (a b : FlughafenStromSachverhaltArt12) : Prop :=
  a.netz = b.netz ∧ a.position = b.position ∧
  a.gewerblicherLuftverkehr = b.gewerblicherLuftverkehr ∧
  a.gewerblicheFlugbewegungen3Jahre = b.gewerblicheFlugbewegungen3Jahre ∧
  optionBoolInfoLe a.mitgliedstaatBefreitVorfeldArt12Abs2 b.mitgliedstaatBefreitVorfeldArt12Abs2

/-- **Art. 12 Abs. 1–3:** Besteht eine Pflicht zur Stromversorgung stationärer Luftfahrzeuge?
    Wichtig: Die `< 10 000`-Befreiung (`Abs. 2`) ist eine mitgliedstaatliche Kann-Befreiung und
    gilt ausschließlich für **Vorfeldpositionen**, niemals für Fluggastbrücken (`Abs. 1 Buchst. a`)! -/
def flughafenStrompflichtArt12 (s : FlughafenStromSachverhaltArt12) : Ergebnis :=
  match s.netz with
  | .ausserhalbTenV => .nein
  | .kernnetz | .gesamtnetz =>
    if !s.gewerblicherLuftverkehr then .nein
    else
      match s.position with
      | .enteisungsStand | .militaerischerBereich => .nein
      | .allgemeineLuftfahrtStand kg => boolZuErgebnis (kg ≥ 5700)
      | .flugsteigMitFluggastbruecke => .ja
      | .vorfeldOhneFluggastbruecke =>
        if s.gewerblicheFlugbewegungen3Jahre < 30000 then
          optionBoolNichtZuErgebnis s.mitgliedstaatBefreitVorfeldArt12Abs2
        else
          .ja

theorem flughafenStrompflichtArt12_monoton {a b : FlughafenStromSachverhaltArt12}
    (h : flughafenInfoLe a b) :
    ergebnisInfoLe (flughafenStrompflichtArt12 a) (flughafenStrompflichtArt12 b) := by
  rcases h with ⟨h1, h2, h3, h4, h5⟩
  unfold flughafenStrompflichtArt12
  rw [h1, h2, h3, h4]
  cases b.netz <;> cases b.gewerblicherLuftverkehr <;> simp [ergebnisInfoLe_refl]
  · cases b.position <;> simp [ergebnisInfoLe_refl]
    split
    · exact optionBoolNichtZuErgebnis_monoton h5
    · exact ergebnisInfoLe_refl _
  · cases b.position <;> simp [ergebnisInfoLe_refl]
    split
    · exact optionBoolNichtZuErgebnis_monoton h5
    · exact ergebnisInfoLe_refl _

/-- **Art. 12 Abs. 4:** Ab `1. Januar 2030` muss der gelieferte Strom aus dem Stromnetz stammen
    oder vor Ort ohne Nutzung fossiler Brennstoffe erzeugt werden. -/
def flughafenStromHerkunftKonformArt12Abs4 (datum : DatumZahl)
    (ausStromnetz vorOrtNichtfossil : Bool) : Bool :=
  if datum < stichtagFlughafenNichtfossil2030 then true
  else ausStromnetz ∨ vorOrtNichtfossil

/-! ## Beidseitige Schwellen-, Grenz- und Divergenz-Theoreme (Modul 1) -/

/-- **Beidseitige Grenze `Art. 2 Nr. 48` (`3,7 kW = 3 700 W`):** Bei `3 700 W` ohne EV-Hauptzweck
    ausgenommen; ab `3 701 W` stets Normalladepunkt. -/
theorem art2_nr48_grenze_3700W :
    klassifiziereLadepunktArt2 3700 false = .ausgenommenArt2Nr48 ∧
    klassifiziereLadepunktArt2 3701 false = .normalladepunkt ∧
    klassifiziereLadepunktArt2 3700 true = .normalladepunkt := by
  decide

/-- **Beidseitige Grenze `Art. 2 Nr. 31 / Nr. 37` (`22 kW = 22 000 W`):** Exakt `22 kW` ist
    Normalladepunkt, `22 001 W` ist Schnellladepunkt. -/
theorem art2_nr31_nr37_grenze_22000W :
    klassifiziereLadepunktArt2 22000 true = .normalladepunkt ∧
    klassifiziereLadepunktArt2 22001 true = .schnellladepunkt := by
  decide

/-- **Sprachdivergenz-Theorem `Anhang III Nr. 2` (`22 kW` DE-Lücke vs. EN/FR):**
    Exakt `22 kW` (Standard-Dreiphasen-AC-Ladepunkt) fällt in der DE-Fassung (`7,4 ≤ P < 22` vs.
    `P > 22`) in eine Klassifikationslücke, während EN/FR (`7,4 ≤ P ≤ 22`) mit `Art. 2 Nr. 37`
    übereinstimmen. -/
theorem anhangIII_de_luecke_bei_22kW :
    klassifiziereAnhangIIIWS .wortlautDeLueckeBei22kW 21999 = .standardDreiphasig ∧
    klassifiziereAnhangIIIWS .wortlautDeLueckeBei22kW 22000 = .nichtEingeordnetDeLuecke22kW ∧
    klassifiziereAnhangIIIWS .enFrUndArt2Nr37Inklusiv22kW 22000 = .standardDreiphasig ∧
    klassifiziereAnhangIIIWS .wortlautDeLueckeBei22kW 22001 = .schnellDreiphasig := by
  decide

/-- **Beidseitige Entfernungs-Grenze `Art. 2 Nr. 3` (`3 km` Strom vs. `10 km` Wasserstoff).** -/
theorem art2_nr3_entlang_tenv_grenzen :
    entlangTenVStrassennetz .stromLadestation .kernnetz 3000 = true ∧
    entlangTenVStrassennetz .stromLadestation .kernnetz 3001 = false ∧
    entlangTenVStrassennetz .wasserstoffTankstelle .kernnetz 10000 = true ∧
    entlangTenVStrassennetz .wasserstoffTankstelle .kernnetz 10001 = false := by
  decide

/-- **Flotten-Arithmetik `Art. 3 Abs. 1` (exakt `1 300 W/BEV + 800 W/PHEV`):**
    100 BEV + 50 PHEV benötigen exakt `170 000 W` (`170 kW`); `169 999 W` verfehlt das Ziel. -/
theorem art3_abs1_flotten_grenze :
    flottenZielArt3Abs1Erfuellt 2024 100 50 170000 = .ja ∧
    flottenZielArt3Abs1Erfuellt 2024 100 50 169999 = .nein ∧
    flottenZielArt3Abs1Erfuellt 2023 100 50 170000 = .nein := by
  decide

/-- **Beidseitige `15 %`-Anteilsschwelle `Art. 3 Abs. 2`:** Bei `1 000` Fahrzeugen reichen exakt
    `150` BEV (`15,0 %`), `149` BEV (`14,9 %`) genügen nicht. -/
theorem art3_abs2_15prozent_grenze :
    erreicht15ProzentBevAnteilArt3Abs2 150 1000 = true ∧
    erreicht15ProzentBevAnteilArt3Abs2 149 1000 = false ∧
    erreicht15ProzentBevAnteilArt3Abs2 0 0 = false := by
  decide

/-- **Divergenz-Theorem zum Fehlverweis in `Art. 3 Abs. 10` (Absatz 7 statt Absatz 9):**
    Auf einem TEN-V-Abschnitt mit `5 000` Pkw/lNfz Tagesverkehr (`3 000 ≤ 5 000 < 8 500`) löst die
    wörtliche Lesart (Absatz 7) die Abstandsfiktion aus (`.ja`), obwohl die `100 km`-Abstandsausnahme
    des Absatzes 9 (`< 3 000`) gar nicht erfüllt ist (`.nein` unter teleologischer Lesart)! -/
theorem art3_abs10_fehlverweis_divergenz_5000_kfz :
    let fall : VerkehrsarmAusnahmeLeicht :=
      { durchschnittlicherTagesverkehrLNfz := some 5000
        soziooekonomischNichtGerechtfertigt := some true
        bedientNurEineFahrtrichtung := false
        leichtZugaenglichUndAusgeschildert := some true
        abstandAusgeschildert := some true
        derKommissionGemeldet := some true }
    abstandsFiktionArt3Abs10 .wortlautAbsatz7 fall = .ja ∧
    abstandsFiktionArt3Abs10 .teleologischAbsatz9 fall = .nein := by
  decide

/-- **Beidseitige Grenzen `Art. 3 Abs. 8–9` (`< 8 500` vs. `< 3 000` Kfz/Tag, `50 %`-Reduktion).** -/
theorem art3_abs8_9_schwellen_grenzen :
    let f8499 : VerkehrsarmAusnahmeLeicht :=
      { durchschnittlicherTagesverkehrLNfz := some 8499
        soziooekonomischNichtGerechtfertigt := some true
        bedientNurEineFahrtrichtung := true
        leichtZugaenglichUndAusgeschildert := some true
        abstandAusgeschildert := some true
        derKommissionGemeldet := some true }
    let f8500 : VerkehrsarmAusnahmeLeicht := { f8499 with durchschnittlicherTagesverkehrLNfz := some 8500 }
    let f2999 : VerkehrsarmAusnahmeLeicht := { f8499 with durchschnittlicherTagesverkehrLNfz := some 2999 }
    let f3000 : VerkehrsarmAusnahmeLeicht := { f8499 with durchschnittlicherTagesverkehrLNfz := some 3000 }
    ausnahmeLeistungsreduktion50Art3Abs8 f8499 = .ja ∧
    ausnahmeLeistungsreduktion50Art3Abs8 f8500 = .nein ∧
    ausnahmeAbstand100KmArt3Abs9 f2999 = .ja ∧
    ausnahmeAbstand100KmArt3Abs9 f3000 = .nein := by
  decide

/-- **Beidseitige Grenzen `Art. 4 Abs. 1, 2, 5, 6, 8` (schwere Nutzfahrzeuge & Zypern):**
    `3 600 kW` Kernnetz 2030, `1 800 kW` (50 %) bei `< 2 000` sNfz/Tag, `100 km` bei `< 800` sNfz/Tag,
    und Zypern-Sonderausnahme nur für `.CY`. -/
theorem art4_schwer_schwellen_und_zypern :
    let normal : AusnahmeSchwerArt4 :=
      { durchschnittlicherTagesverkehrSNfz := some 2500
        soziooekonomischNichtGerechtfertigt := some false
        bedientNurEineFahrtrichtung := true
        leichtZugaenglichUndAusgeschildert := some true
        abstandAusgeschildert := some true
        derKommissionGemeldet := some false
        mitgliedstaat := .DE
        kommissionsGenehmigungZypernAktiv := some true }
    let verkehrsarm : AusnahmeSchwerArt4 :=
      { normal with
        durchschnittlicherTagesverkehrSNfz := some 799
        soziooekonomischNichtGerechtfertigt := some true }
    let zypern : AusnahmeSchwerArt4 :=
      { normal with mitgliedstaat := .CY, kommissionsGenehmigungZypernAktiv := some true }
    standortErfuelltArt4Abs1 .kern2030 60 3600 2 normal = .ja ∧
    standortErfuelltArt4Abs1 .kern2030 61 3600 2 normal = .nein ∧
    standortErfuelltArt4Abs1 .kern2030 60 3599 2 normal = .nein ∧
    standortErfuelltArt4Abs1 .kern2030 100 1800 2 verkehrsarm = .ja ∧
    standortErfuelltArt4Abs1 .kern2030 100 1799 2 verkehrsarm = .nein ∧
    zypernAusnahmeAktivArt4Abs8 zypern = .ja ∧
    zypernAusnahmeAktivArt4Abs8 normal = .nein ∧
    schwerNetzAnteilErfuelltArt4Abs2 false 150 1000 = true ∧
    schwerNetzAnteilErfuelltArt4Abs2 false 149 1000 = false := by
  decide

/-- **Beidseitige Grenzen `Art. 4 Abs. 1 Buchst. e–h` (Parkplätze & städtische Knoten).** -/
theorem art4_parkplatz_und_knoten_grenzen :
    sichererParkplatzSchwerErfuellt false 2 = true ∧
    sichererParkplatzSchwerErfuellt false 1 = false ∧
    sichererParkplatzSchwerErfuellt true 4 = true ∧
    sichererParkplatzSchwerErfuellt true 3 = false ∧
    staedtischerKnotenSchwerErfuellt false 900 = true ∧
    staedtischerKnotenSchwerErfuellt false 899 = false ∧
    staedtischerKnotenSchwerErfuellt true 1800 = true ∧
    staedtischerKnotenSchwerErfuellt true 1799 = false := by
  decide

/-- **Beidseitige Grenzen `Art. 6` (Wasserstoff: `200 km`, `1 000 kg/Tag`, `500 kg/Tag` bei `< 2 000`).** -/
theorem art6_wasserstoff_grenzen :
    let h2Std : WasserstoffStationArt6 :=
      { abstandKernnetzKm := 200
        kapazitaetKgProTag := 1000
        hat700BarZapfsaeule := true
        ausgelegtFuerLeichtUndSchwer := true
        durchschnittlicherTagesverkehrSNfz := some 2000
        soziooekonomischNichtGerechtfertigt := some true }
    let h2Red : WasserstoffStationArt6 :=
      { h2Std with kapazitaetKgProTag := 500, durchschnittlicherTagesverkehrSNfz := some 1999 }
    wasserstoffStationErfuelltArt6 h2Std = .ja ∧
    wasserstoffStationErfuelltArt6 { h2Std with abstandKernnetzKm := 201 } = .nein ∧
    wasserstoffStationErfuelltArt6 { h2Std with kapazitaetKgProTag := 999 } = .nein ∧
    wasserstoffStationErfuelltArt6 h2Red = .ja ∧
    wasserstoffStationErfuelltArt6 { h2Red with kapazitaetKgProTag := 499 } = .nein := by
  decide

/-- **Beidseitige Grenzen & DE-Sprachdivergenz `Art. 9` (Seehäfen: `> 5 000` BRZ, `> 100 / > 40 / > 25`
    Anläufe im 3-Jahres-Durchschnitt, `≥ 90 %`, Kern- vs. Gesamtnetz).** -/
theorem art9_seehaefen_grenzen_und_de_divergenz :
    let gesamtContainer : SeehafenLandstromSachverhaltArt9 :=
      { netz := .gesamtnetz
        kategorie := .container
        schiffBrz := 5001
        anrechenbareAnlaeufe3Jahre := 301 }
    seehafenLandstromPflichtArt9 .systematischEnFrKernUndGesamtnetz gesamtContainer = .ja ∧
    seehafenLandstromPflichtArt9 .wortlautDeUAbs1NurKernnetz gesamtContainer = .nein ∧
    seehafenLandstromPflichtArt9 .systematischEnFrKernUndGesamtnetz
      { gesamtContainer with schiffBrz := 5000 } = .nein ∧
    seehafenLandstromPflichtArt9 .systematischEnFrKernUndGesamtnetz
      { gesamtContainer with anrechenbareAnlaeufe3Jahre := 300 } = .nein ∧
    seehafenLandstromPflichtArt9 .systematischEnFrKernUndGesamtnetz
      { gesamtContainer with kategorie := .roroOderHsc, anrechenbareAnlaeufe3Jahre := 121 } = .ja ∧
    seehafenLandstromPflichtArt9 .systematischEnFrKernUndGesamtnetz
      { gesamtContainer with kategorie := .roroOderHsc, anrechenbareAnlaeufe3Jahre := 120 } = .nein ∧
    seehafenLandstromPflichtArt9 .systematischEnFrKernUndGesamtnetz
      { gesamtContainer with kategorie := .sonstigesFahrgast, anrechenbareAnlaeufe3Jahre := 76 } = .ja ∧
    seehafenLandstromPflichtArt9 .systematischEnFrKernUndGesamtnetz
      { gesamtContainer with kategorie := .sonstigesFahrgast, anrechenbareAnlaeufe3Jahre := 75 } = .nein ∧
    seehafen90ProzentQuoteErfuellt 90 100 = true ∧
    seehafen90ProzentQuoteErfuellt 89 100 = false := by
  decide

/-- **Beidseitige Grenzen `Art. 10 & Art. 12` (Binnenhäfen & Flughäfen: `< 10 000` Bewegungen nur für
    Vorfeld, `< 5,7 t` allgemeine Luftfahrt, `1. 1. 2030` nichtfossile Herkunft).** -/
theorem art10_und_art12_grenzen :
    let kleinFlughafenVorfeld : FlughafenStromSachverhaltArt12 :=
      { netz := .gesamtnetz
        position := .vorfeldOhneFluggastbruecke
        gewerblicherLuftverkehr := true
        gewerblicheFlugbewegungen3Jahre := 29999
        mitgliedstaatBefreitVorfeldArt12Abs2 := some true }
    let kleinFlughafenBruecke : FlughafenStromSachverhaltArt12 :=
      { kleinFlughafenVorfeld with position := .flugsteigMitFluggastbruecke }
    binnenhafenLandstromErfuelltArt10 .kernnetz 20241231 1 = .ja ∧
    binnenhafenLandstromErfuelltArt10 .kernnetz 20241231 0 = .nein ∧
    flughafenStrompflichtArt12 kleinFlughafenVorfeld = .nein ∧
    flughafenStrompflichtArt12 { kleinFlughafenVorfeld with gewerblicheFlugbewegungen3Jahre := 30000 } = .ja ∧
    flughafenStrompflichtArt12 kleinFlughafenBruecke = .ja ∧
    flughafenStrompflichtArt12
      { kleinFlughafenVorfeld with position := .allgemeineLuftfahrtStand 5699 } = .nein ∧
    flughafenStrompflichtArt12
      { kleinFlughafenVorfeld with position := .allgemeineLuftfahrtStand 5700 } = .ja ∧
    flughafenStromHerkunftKonformArt12Abs4 20291231 false false = true ∧
    flughafenStromHerkunftKonformArt12Abs4 20300101 false false = false ∧
    flughafenStromHerkunftKonformArt12Abs4 20300101 false true = true := by
  decide

end EuLawLean.AFIR
