import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# CRMA / Verordnung über kritische Rohstoffe (VO (EU) 2024/1252): Geltungsbereich, Rohstofflisten, 2030-Richtwerte und Strategische Projekte (Art. 1–18, Anhänge I–III)

Rechtsakte und Fassungen (`sources/manifest.json`):
* **Konsolidierte geltende Fassung:** Verordnung (EU) 2024/1252 des Europäischen Parlaments und
  des Rates vom 11. April 2024 zur Schaffung eines Rahmens zur Gewährleistung einer sicheren und
  nachhaltigen Versorgung mit kritischen Rohstoffen und zur Änderung der Verordnungen (EU)
  Nr. 168/2013, (EU) 2018/858, (EU) 2018/1724 und (EU) 2019/1020 in der konsolidierten (nicht
  amtlichen) Fassung (`02024R1252-20240503`, Stand `000.002`), die die Berichtigungen
  `32024R1252R(01)` (ABl. L, 2024/90330 vom 3. 6. 2024 — 8 Stichtagskorrekturen in Art. 27, 28,
  31, 44, 47, 48 und 49) und `32024R1252R(02)` (ABl. L, 2024/90589 vom 1. 10. 2024 — Art. 30
  Abs. 4 sowie Wiedereinfügung der Batterien-VO (EU) 2023/1542 in Art. 43 Nr. 1 / Art. 4 Abs. 5
  VO (EU) 2019/1020) einarbeitet.
* **Ursprüngliche Amtsblattfassung:** `32024R1252` (ABl. L, 2024/1252 vom 3. 5. 2024;
  Inkrafttreten am 23. 5. 2024 gemäß Art. 49 Abs. 1) — für wörtliche Erwägungsgründe sowie den
  Vorher- und Nachher-Vergleich der Berichtigungen `R(01)` und `R(02)`.
* **Durchführungsverordnung (EU) 2025/2194** vom 28. Oktober 2025 (`32025R2194`, ABl. L,
  2025/2194 vom 29. 10. 2025; Geltung ab 18. 11. 2025): einheitliche Antragsvorlage für
  strategische Projekte gemäß Art. 7 Abs. 2 (erlassen 11 Monate nach Ablauf der Frist des
  24. 11. 2024).
* **Durchführungsverordnung (EU) 2026/1116** vom 26. Mai 2026 (`32026R1116`, ABl. L, 2026/1116
  vom 27. 5. 2026; Inkrafttreten am 16. 6. 2026): Liste der Produkte, Bestandteile und Abfallströme
  mit relevantem Potenzial für die Verwertung kritischer Rohstoffe gemäß Art. 26 Abs. 7 (erlassen
  1 Jahr nach Ablauf der Frist des 24. 5. 2025; löst die 2-Jahres-Frist des Art. 26 Abs. 1 bis
  **16. 6. 2028** aus).

CELLAR-SPARQL- und Mehrsprachenprüfung (DE/EN/FR, Stand 11. Dezember 2026):
* **Berichtigungen zu `32024R1252`:** `R(01)` (3. 6. 2024) und `R(02)` (1. 10. 2024) betreffen
  DE/EN/FR und sind in `02024R1252-20240503` eingearbeitet; `R(03)` (14. 2. 2025), `R(04)`
  (14. 11. 2025) und `R(05)` (11. 2. 2026) existieren nicht für DE; `R(06)` (6. 11. 2026, ABl. L,
  2026/90953) betrifft in DE ausschließlich eine sprachliche Korrektur in ErwG 2 letzter Satz.
  Beschlossene Änderungsrechtsakte zu `32024R1252` sind bis 11. 12. 2026 nicht ergangen
  (anhängige Kommissionsvorschläge `52025PC0946` und `52026PC0590` ändern das geltende Recht
  nicht; Anerkennungsbeschlüsse strategischer Projekte `32025D0840`, `32025D1174`, `32026D2349`
  ergingen gemäß Art. 7 Abs. 9).
* **Anhang III Nr. 1 Buchst. a & Nr. 2 Buchst. a (dreisprachiger Fehlverweis DE/EN/FR):** Alle
  drei Sprachfassungen verweisen auf „Artikel 5 Absatz 2 Buchstabe a“ bzw. „Buchstabe b“
  (EN: *„Article 5(2), point (a)“* / *„(b)“*; FR: *„article 5, paragraphe 2, point a)“* / *„b)“*).
  Art. 5 Abs. 2 hat jedoch **keine** Buchstaben a und b (er regelt die Verbrauchsmäßigung); die
  2030-Richtwerte stehen in **Art. 5 Abs. 1 Buchst. a und b** (`LesartAnhangIIIVerweisArt5`).
* **Art. 7 Abs. 8 UAbs. 2 Satz 2 (dreisprachige ÜLG-Genehmigungslücke DE/EN/FR):** Satz 1 erfasst
  ausdrücklich Projekte in Drittländern **oder in ÜLG** (EN: *„third countries or in OCTs“*;
  FR: *„pays tiers ou dans des PTOM“*), Satz 2 verlangt vor der Kommissionsgenehmigung aber
  wörtlich ausschließlich die ausdrückliche Genehmigung **des betreffenden Drittlands** (EN:
  *„explicit approval of a relevant third country“*; FR: *„approbation explicite du pays tiers
  concerné“*) — während das Einspruchsrecht des UAbs. 1 nur **Mitgliedstaaten** zusteht
  (`LesartArt7Abs8Uelg`; in ihrer Anerkennungspraxis dokumentiert die Kommission indes die
  ausdrückliche Zustimmung betroffener ÜLG, vgl. Beschluss (EU) 2025/1174, ErwG 9).
* **Art. 38 Abs. 2, 3 und 6 (dreisprachiger Phantomverweis DE/EN/FR):** Alle drei Fassungen
  zitieren „Artikel 34 Absatz 1“ (*„Article 34(1)“* / *„article 34, paragraphe 1“*), obwohl
  Art. 34 keine nummerierten Absätze besitzt (sein erster Unterabsatz enthält jedoch die
  Befugnisübertragung und verweist seinerseits auf Art. 38).

Modelliert:
* **Kleene-Logik und Informationsmonotonie (`ergebnisInfoLe`, `optionBoolInfoLe`, `optionNatInfoLe`)**:
  Einheitliche dreiwertige Operatoren und formale Monotoniesätze für sämtliche Prüfungen.
* **Anhang I (17 strategische Rohstoffe) & Anhang II (34 kritische Rohstoffe), Art. 2 Nr. 1,
  Art. 3–4**: Vollständige Aufzählung mit Kardinalitäts- und Duplikatfreiheitsbeweisen, exakte
  Zuordnung strategischer Rohstoffe in Anhang II samt dreistufiger Qualitäts-Abdeckung
  (`stetsStrategisch` = 11, `qualitaetsAbhaengigStrategisch` = 7 für `Bor`, `Lithium`, `Magnesium`,
  `Mangan`, `Grafit`, `Schwere seltene Erden`, `Leichte seltene Erden`, `nieStrategisch` = 16;
  `Nickel — Batteriequalität` ist in **beiden** Anhängen verengt) sowie Schwellenwertprüfung des
  Art. 4 Abs. 2 (`SR ≥ 1,0` und `EI ≥ 2,8` in Zehnteln: `10` / `28`) mit beidseitigen Grenzbeweisen.
* **Art. 5 (2030-Richtwerte):** Unionsweite Richtwerte (`≥ 10 %` Gewinnung unter quantitativem
  Unionsreserven-Vorbehalt `min 10 maxImRahmenDerUnionsreservenMoeglichProzent`, `≥ 40 %`
  Verarbeitung, `≥ 25 %` Recycling **und** erheblich steigende Recyclingmengen je strategischem
  Rohstoff, `≤ 65 %` maximale Abhängigkeit von einem einzelnen Drittland auf jeder relevanten
  Verarbeitungsstufe) samt beidseitigen Grenzbeweisen (`9`/`10`, `39`/`40`, `24`/`25`, `65`/`66`),
  Nennerabgrenzung nach Art. 2 Nr. 12 (Ausschluss in Zwischen- oder Endprodukten enthaltener
  Rohstoffe) und Rechtsfolgenklarstellung (keine unmittelbare Einzelunternehmenspflicht).
* **Art. 6–18 (Strategische Projekte, Anerkennung, Prioritätsstatus & Genehmigungsfristen):**
  - Art. 6 Abs. 1 Buchst. a–e nach Standort (`union`, `drittlandAufstrebendOderEntwicklung`,
    `drittlandSonstiges`, `uelg`) sowie Unberührtheitsklausel Art. 6 Abs. 3;
  - Art. 7 Antrags- und Anerkennungsverfahren (30-Tage-Vollständigkeitsprüfung, 90-Tage-Beschluss,
    +90-Tage-Ausnahmeverlängerung bei Mitteilung ≥ 20 Tage vor Ablauf, Mitgliedstaats-Veto nach
    Abs. 8 UAbs. 1, Drittlands-Genehmigung und ÜLG-Lücke nach Abs. 8 UAbs. 2, 3-Jahres-
    Bestandsschutz nach Abs. 13 bei Aktualisierung von Anhang I);
  - Art. 9 zentrale Anlaufstelle (`24. 2. 2025`), Art. 10 Prioritätsstatus und übergeordnetes
    öffentliches Interesse (Schnittstellen zu `RL 92/43/EWG` Art. 6 Abs. 4 & Art. 16 Abs. 1
    Buchst. c, `RL 2000/60/EG` Art. 4 Abs. 7, `RL 2009/147/EG` Art. 9 Abs. 1 Buchst. a und
    Wiederherstellungsrecht, begrenzt auf Projekte **in der Union**);
  - Art. 11–12 Genehmigungshöchstfristen (`27`/`15` Monate neu; `24`/`12` Monate bereits laufend
    oder Verlängerung; `+6`/`+3` Monate Ausnahmefall → max. `33`/`18` bzw. `30`/`15` Monate;
    45-Tage-Vollständigkeitsprüfung mit Nachforderungsbeschränkung im zweiten Durchgang;
    30-Tage-UVP-Vorprüfung; 30/45-Tage-Scoping; 30–85-Tage-Öffentlichkeitsbeteiligung mit
    +40-Tage-Ausnahme; 90-Tage-Schlussfolgerung mit +20-Tage-Ausnahme; Fristhemmungen nach
    Art. 11 Abs. 3, 8, 9) mit beidseitigen Grenzbeweisen.

Nicht modelliert:
* Quantitative Formeln des Anhangs I Abschnitt 2 und Anhangs II Abschnitt 2 (HHI, WGI, EoLRIR,
  Substitutionsindizes): die berechneten Kennzahlen (`SR`, `EI`) werden als Eingangsgrößen übergeben.
* Einzelne materiell-rechtliche Bewertungen der UNFC-Klassifikation (Art. 7 Abs. 1 Buchst. b) und
  der internationalen Nachhaltigkeitsinstrumente nach Anhang III Nr. 5 Buchst. a–h (als `Option Bool`
  übergeben; `none` liefert ehrlich `.offen`).
-/

namespace EuLawLean.CRMA

open EuLawLean

/-! ## Rechtsakte (`sources/manifest.json`) -/

/-- Verordnung (EU) 2024/1252 (CRMA) in der konsolidierten Fassung `02024R1252-20240503`
    (inkl. Berichtigungen `R(01)` vom 3. 6. 2024 und `R(02)` vom 1. 10. 2024). -/
def crmaKonsolidiert : Rechtsakt where
  celex := "02024R1252-20240503"
  kurz := "CRMA-VO (kons.)"
  titel := "Verordnung (EU) 2024/1252 zur Schaffung eines Rahmens zur Gewährleistung einer \
    sicheren und nachhaltigen Versorgung mit kritischen Rohstoffen"
  fassung := "konsolidierte (nicht amtliche) Fassung 02024R1252-20240503 (inkl. Berichtigungen \
    ABl. L, 2024/90330 vom 3. 6. 2024 und ABl. L, 2024/90589 vom 1. 10. 2024)"

/-- Verordnung (EU) 2024/1252 (CRMA) in der ursprünglichen Amtsblattfassung vom 3. 5. 2024
    (einschließlich Erwägungsgründe und vor den Berichtigungen `R(01)`/`R(02)`). -/
def crmaErstfassung : Rechtsakt where
  celex := "32024R1252"
  kurz := "CRMA-VO (Erstfassung)"
  titel := "Verordnung (EU) 2024/1252 zur Schaffung eines Rahmens zur Gewährleistung einer \
    sicheren und nachhaltigen Versorgung mit kritischen Rohstoffen"
  fassung := "Amtsblatt-Erstfassung ABl. L, 2024/1252 vom 3. 5. 2024 (inkl. Erwägungsgründe)"

/-- Durchführungsverordnung (EU) 2025/2194 (einheitliche Antragsvorlage nach Art. 7 Abs. 2 CRMA). -/
def vorlageStrategischeProjekteDVO : Rechtsakt where
  celex := "32025R2194"
  kurz := "DVO (EU) 2025/2194"
  titel := "Durchführungsverordnung (EU) 2025/2194 zur Festlegung einer einheitlichen Vorlage für \
    Anträge auf Anerkennung als strategisches Projekt gemäß der Verordnung (EU) 2024/1252"
  fassung := "Amtsblattfassung ABl. L, 2025/2194 vom 29. 10. 2025 (Geltung ab 18. 11. 2025)"

/-- Durchführungsverordnung (EU) 2026/1116 (Liste der Produkte, Bestandteile und Abfallströme
    mit relevantem Potenzial für die Verwertung kritischer Rohstoffe nach Art. 26 Abs. 7 CRMA). -/
def kreislaufListeDVO : Rechtsakt where
  celex := "32026R1116"
  kurz := "DVO (EU) 2026/1116"
  titel := "Durchführungsverordnung (EU) 2026/1116 zur Festlegung einer Liste von Produkten, \
    Bestandteilen und Abfallströmen mit relevantem Potenzial für die Verwertung kritischer Rohstoffe"
  fassung := "Amtsblattfassung ABl. L, 2026/1116 vom 27. 5. 2026 (Inkrafttreten am 16. 6. 2026)"

/-! ## Gemeinsame Hilfstypen, Kleene-Logik und Informationsmonotonie -/

/-- Kalenderstichtag als Ganzzahl im Format `YYYYMMDD` (z. B. `20240523` für den 23. Mai 2024). -/
abbrev DatumZahl := Nat

/-- Exakte Fristdauer in vollen Kalendermonaten und zusätzlichen Tagen (ohne 30-Tage-Näherung). -/
structure MonatsDauer where
  volleMonate : Nat
  ueberschussTage : Nat := 0
deriving DecidableEq, Repr

/-- Prüft, ob eine `MonatsDauer` höchstens `maxMonate` Kalendermonate umfasst. -/
def innerhalbMonate (d : MonatsDauer) (maxMonate : Nat) : Bool :=
  d.volleMonate < maxMonate || (d.volleMonate == maxMonate && d.ueberschussTage == 0)

/-- Prüft nach dem gregorianischen Kalender, ob ein Kalenderjahr `j` ein Schaltjahr ist. -/
def istSchaltjahr (j : Nat) : Bool :=
  (j % 4 == 0 && j % 100 != 0) || (j % 400 == 0)

/-- Addiert eine ganze Anzahl von Kalenderjahren auf ein `YYYYMMDD`-Datum gemäß Art. 3 Abs. 2
    Buchst. c VO (EWG, Euratom) Nr. 1182/71: Fällt der Ausgangstag auf den `29. Februar` und ist
    das Zieljahr kein Schaltjahr, wird auf den letzten Tag des Monats (`28. Februar`) gekappt. -/
def plusJahre (d : DatumZahl) (jahre : Nat) : DatumZahl :=
  (d / 10000 + jahre) * 10000 +
    if d % 10000 == 229 && !istSchaltjahr (d / 10000 + jahre) then 228 else d % 10000

theorem plusJahre_schranken (d jahre : Nat) :
    d + jahre * 10000 - 1 ≤ plusJahre d jahre ∧ plusJahre d jahre ≤ d + jahre * 10000 := by
  unfold plusJahre
  by_cases h : (d % 10000 == 229 && !istSchaltjahr (d / 10000 + jahre)) = true
  · have h229 : d % 10000 = 229 := beq_iff_eq.mp ((Bool.and_eq_true _ _).mp h).1
    simp only [h, ↓reduceIte]
    change d + jahre * 10000 - 1 ≤ (d / 10000 + jahre) * 10000 + 228 ∧
      (d / 10000 + jahre) * 10000 + 228 ≤ d + jahre * 10000
    rw [Nat.add_mul]
    constructor <;> omega
  · simp only [h, Bool.false_eq_true, ↓reduceIte]
    change d + jahre * 10000 - 1 ≤ (d / 10000 + jahre) * 10000 + d % 10000 ∧
      (d / 10000 + jahre) * 10000 + d % 10000 ≤ d + jahre * 10000
    rw [Nat.add_mul]
    constructor <;> omega

theorem plusJahre_schalttag_beispiele :
    plusJahre 20280229 2 = 20300228 ∧
    plusJahre 20280229 4 = 20320229 ∧
    plusJahre 20260616 2 = 20280616 := by
  decide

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

/-- Umwandlung `Bool → Ergebnis`. -/
def boolZuErgebnis (b : Bool) : Ergebnis :=
  if b then .ja else .nein

/-- Umwandlung `Option Bool → Ergebnis` (`none` → `.offen`). -/
def optionBoolZuErgebnis : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Negierte Umwandlung `Option Bool → Ergebnis` (`none` → `.offen`). -/
def optionBoolNichtZuErgebnis : Option Bool → Ergebnis
  | some true => .nein
  | some false => .ja
  | none => .offen

/-- Rückwandlung `Ergebnis → Option Bool`. -/
def ergebnisZuOptionBool : Ergebnis → Option Bool
  | .ja => some true
  | .nein => some false
  | .offen => none

/-- Informationsordnung auf `Ergebnis`: `.offen` liegt unter `.ja` und `.nein`. -/
def ergebnisInfoLe (a b : Ergebnis) : Prop :=
  a = .offen ∨ a = b

/-- Informationsordnung auf `Option α`: `none` liegt unter jedem `some x`. -/
def optionInfoLe {α : Type} (a b : Option α) : Prop :=
  a = none ∨ a = b

/-- Spezialisierung der Informationsordnung für `Option Bool`. -/
abbrev optionBoolInfoLe := @optionInfoLe Bool

/-- Spezialisierung der Informationsordnung für `Option Nat`. -/
abbrev optionNatInfoLe := @optionInfoLe Nat

theorem ergebnisInfoLe_refl (a : Ergebnis) : ergebnisInfoLe a a :=
  Or.inr rfl

theorem ergebnisInfoLe_trans {a b c : Ergebnis}
    (h1 : ergebnisInfoLe a b) (h2 : ergebnisInfoLe b c) : ergebnisInfoLe a c := by
  cases h1 with
  | inl ha => exact Or.inl ha
  | inr hab => subst hab; exact h2

theorem ergebnisUnd_monoton {a₁ a₂ b₁ b₂ : Ergebnis}
    (ha : ergebnisInfoLe a₁ a₂) (hb : ergebnisInfoLe b₁ b₂) :
    ergebnisInfoLe (ergebnisUnd a₁ b₁) (ergebnisUnd a₂ b₂) := by
  cases ha with
  | inl ha0 =>
    subst ha0
    cases hb with
    | inl hb0 => subst hb0; exact Or.inl rfl
    | inr hbe => subst hbe; cases b₁ <;> cases a₂ <;> simp [ergebnisUnd, ergebnisInfoLe]
  | inr hae =>
    subst hae
    cases hb with
    | inl hb0 => subst hb0; cases a₁ <;> cases b₂ <;> simp [ergebnisUnd, ergebnisInfoLe]
    | inr hbe => subst hbe; exact Or.inr rfl

theorem ergebnisOder_monoton {a₁ a₂ b₁ b₂ : Ergebnis}
    (ha : ergebnisInfoLe a₁ a₂) (hb : ergebnisInfoLe b₁ b₂) :
    ergebnisInfoLe (ergebnisOder a₁ b₁) (ergebnisOder a₂ b₂) := by
  cases ha with
  | inl ha0 =>
    subst ha0
    cases hb with
    | inl hb0 => subst hb0; exact Or.inl rfl
    | inr hbe => subst hbe; cases b₁ <;> cases a₂ <;> simp [ergebnisOder, ergebnisInfoLe]
  | inr hae =>
    subst hae
    cases hb with
    | inl hb0 => subst hb0; cases a₁ <;> cases b₂ <;> simp [ergebnisOder, ergebnisInfoLe]
    | inr hbe => subst hbe; exact Or.inr rfl

theorem ergebnisNicht_monoton {a₁ a₂ : Ergebnis} (ha : ergebnisInfoLe a₁ a₂) :
    ergebnisInfoLe (ergebnisNicht a₁) (ergebnisNicht a₂) := by
  cases ha with
  | inl ha0 => subst ha0; exact Or.inl rfl
  | inr hae => subst hae; exact Or.inr rfl

theorem optionBoolZuErgebnis_monoton {a b : Option Bool} (h : optionBoolInfoLe a b) :
    ergebnisInfoLe (optionBoolZuErgebnis a) (optionBoolZuErgebnis b) := by
  cases h with
  | inl h0 => subst h0; exact Or.inl rfl
  | inr he => subst he; exact Or.inr rfl

theorem optionBoolNichtZuErgebnis_monoton {a b : Option Bool} (h : optionBoolInfoLe a b) :
    ergebnisInfoLe (optionBoolNichtZuErgebnis a) (optionBoolNichtZuErgebnis b) := by
  cases h with
  | inl h0 => subst h0; exact Or.inl rfl
  | inr he => subst he; exact Or.inr rfl

/-- Vergleich eines `Option Nat` auf `≥ schwelle` in dreiwertiger Kleene-Logik. -/
def optionMindestens (wert : Option Nat) (schwelle : Nat) : Ergebnis :=
  match wert with
  | none => .offen
  | some n => boolZuErgebnis (n ≥ schwelle)

/-- Vergleich eines `Option Nat` auf `≤ obergrenze` in dreiwertiger Kleene-Logik. -/
def optionHoechstens (wert : Option Nat) (obergrenze : Nat) : Ergebnis :=
  match wert with
  | none => .offen
  | some n => boolZuErgebnis (n ≤ obergrenze)

/-- Vergleich eines `Option Nat` auf strikt `> schwelle` in dreiwertiger Kleene-Logik. -/
def optionGroesserAls (wert : Option Nat) (schwelle : Nat) : Ergebnis :=
  match wert with
  | none => .offen
  | some n => boolZuErgebnis (n > schwelle)

theorem optionMindestens_monoton {a b : Option Nat} (s : Nat) (h : optionNatInfoLe a b) :
    ergebnisInfoLe (optionMindestens a s) (optionMindestens b s) := by
  cases h with
  | inl h0 => subst h0; exact Or.inl rfl
  | inr he => subst he; exact Or.inr rfl

theorem optionHoechstens_monoton {a b : Option Nat} (s : Nat) (h : optionNatInfoLe a b) :
    ergebnisInfoLe (optionHoechstens a s) (optionHoechstens b s) := by
  cases h with
  | inl h0 => subst h0; exact Or.inl rfl
  | inr he => subst he; exact Or.inr rfl

theorem optionGroesserAls_monoton {a b : Option Nat} (s : Nat) (h : optionNatInfoLe a b) :
    ergebnisInfoLe (optionGroesserAls a s) (optionGroesserAls b s) := by
  cases h with
  | inl h0 => subst h0; exact Or.inl rfl
  | inr he => subst he; exact Or.inr rfl

/-! ## Wörtliche Zitate (`02024R1252-20240503`, `32024R1252`, `32025R2194`) -/

def art2_nr1_rohstoff : Zitat := zitat "02024R1252-20240503" "Art. 2 Nr. 1"
  "„Rohstoff“ bezeichnet einen verarbeiteten oder unverarbeiteten Stoff, der als Input für die \
  Herstellung von Zwischen- oder Endprodukten verwendet wird, mit Ausnahme von Stoffen, die \
  überwiegend als Lebensmittel, Futtermittel oder Brennstoff verwendet werden;"

def art2_nr12_verbrauch : Zitat := zitat "02024R1252-20240503" "Art. 2 Nr. 12"
  "„jährlicher Verbrauch an strategischen Rohstoffen“ bezeichnet die Gesamtmenge der \
  strategischen Rohstoffe, die von in der Union niedergelassenen Unternehmen in verarbeiteter \
  Form verbraucht werden, ausgenommen strategische Rohstoffe, die in Zwischen- oder \
  Enderzeugnissen enthalten sind, die auf dem Unionsmarkt in Verkehr gebracht werden;"

def art3_abs1_und_3 : Zitat := zitat "02024R1252-20240503" "Art. 3 Abs. 1, 3"
  "Die in Anhang I Abschnitt 1 aufgeführten Rohstoffe, auch in unverarbeiteter Form, auf jeder \
  Verarbeitungsstufe und bei Anfall als Nebenprodukt anderer Gewinnungs-, Verarbeitungs- oder \
  Recyclingverfahren, gelten als strategische Rohstoffe."

def art3_abs3_synthetischer_grafit : Zitat := zitat "02024R1252-20240503" "Art. 3 Abs. 3 UAbs. 3"
  "Im Rahmen der ersten Aktualisierung der Liste der strategischen Rohstoffe gemäß Unterabsatz 1 \
  prüft die Kommission insbesondere, ob synthetischer Grafit auf der Grundlage seiner Bewertung \
  gemäß Absatz 2 des vorliegenden Artikels und Anhang I Abschnitt 2 in der Liste der strategischen \
  Rohstoffe verbleiben sollte."

def art4_abs2_schwellen : Zitat := zitat "02024R1252-20240503" "Art. 4 Abs. 2 UAbs. 2"
  "Eine aktualisierte Liste kritischer Rohstoffe enthält die in Anhang I Abschnitt 1 aufgeführten \
  strategischen Rohstoffe sowie alle anderen Rohstoffe, die den Schwellenwert 1 für das \
  Versorgungsrisiko und 2,8 für die wirtschaftliche Bedeutung erreichen oder überschreiten."

def art5_abs1_richtwerte : Zitat := zitat "02024R1252-20240503" "Art. 5 Abs. 1 Buchst. a"
  "die Gewinnungskapazität der Union ermöglicht es, Erze, Minerale oder Konzentrate zu gewinnen, \
  die für die Produktion von mindestens 10 % des jährlichen Verbrauchs der Union an strategischen \
  Rohstoffen benötigt werden, soweit dies im Rahmen der Reserven der Union möglich ist,"

def art5_abs1_verarbeitung : Zitat := zitat "02024R1252-20240503" "Art. 5 Abs. 1 Buchst. a Ziff. ii"
  "die Verarbeitungskapazität der Union ermöglicht es, auch für alle Zwischenverarbeitungsschritte, \
  mindestens 40 % des jährlichen Verbrauchs an strategischen Rohstoffen in der Union zu erzeugen,"

def art5_abs1_recycling : Zitat := zitat "02024R1252-20240503" "Art. 5 Abs. 1 Buchst. a Ziff. iii"
  "die Recyclingkapazität der Union ermöglicht es, auch für alle Zwischenschritte des Recyclings, \
  mindestens 25 % des jährlichen Verbrauchs der Union an strategischen Rohstoffen zu erzeugen und \
  erheblich steigende Mengen der einzelnen strategischen Rohstoffe in Abfällen zu recyclen;"

def art5_abs1_diversifizierung : Zitat := zitat "02024R1252-20240503" "Art. 5 Abs. 1 Buchst. b"
  "um die Einfuhren strategischer Rohstoffe in die Union zu diversifizieren, damit sich der \
  jährliche Verbrauch der Union an jedem strategischen Rohstoff auf jeder relevanten \
  Verarbeitungsstufe bis 2030 auf Einfuhren aus mehreren Drittländern oder aus überseeischen \
  Ländern und Gebieten (ÜLG) stützen kann, und damit auf kein Drittland über 65 % des \
  Jahresverbrauchs der Union dieser strategischen Rohstoffe entfällt."

def art6_abs3_unberuehrt : Zitat := zitat "02024R1252-20240503" "Art. 6 Abs. 3"
  "Die Anerkennung eines Projekts als strategisches Projekt gemäß dem vorliegenden Artikel lässt \
  die Anforderungen, die nach Unionsrecht, nationalem Recht oder internationalem Recht für das \
  betreffende Projekt oder den Projektträger gelten, unberührt."

def art7_abs8_veto_und_uelg : Zitat := zitat "02024R1252-20240503" "Art. 7 Abs. 8"
  "Auf der Grundlage eines Einspruchs des Mitgliedstaats, dessen Hoheitsgebiet von einem \
  vorgeschlagenen Projekt betroffen ist, wird das Projekt nicht für die Anerkennung als ein \
  strategisches Projekt in Betracht gezogen. Der betreffende Mitgliedstaat begründet seinen \
  Einspruch bei den Erörterungen gemäß Absatz 6. Bei strategischen Projekten in Drittländern oder \
  in ÜLG übermittelt die Kommission den eingegangenen Antrag dem Drittland oder dem ÜLG, dessen \
  Hoheitsgebiet von dem vorgeschlagenen Projekt betroffen ist. Die Kommission genehmigt den Antrag \
  nicht, bevor sie die ausdrückliche Genehmigung des betreffenden Drittlands erhalten hat."

def art7_abs9_und_10_fristen : Zitat := zitat "02024R1252-20240503" "Art. 7 Abs. 9"
  "Die Kommission erlässt unter Berücksichtigung der in Absatz 6 genannten Stellungnahme des \
  Ausschusses innerhalb von 90 Tagen nach Bestätigung der Vollständigkeit des Antrags gemäß \
  Absatz 4 einen Beschluss über die Anerkennung des Projekts als ein strategisches Projekt und \
  unterrichtet den Antragsteller darüber."

def art7_abs13_bestandsschutz : Zitat := zitat "02024R1252-20240503" "Art. 7 Abs. 13"
  "Strategische Projekte, die die in Artikel 6 Absatz 1 festgelegten Kriterien allein aufgrund \
  einer Aktualisierung des Anhangs I nicht mehr erfüllen, dürfen den Status als strategische \
  Projekte drei Jahre ab dem Tag dieser Aktualisierung beibehalten."

def art9_abs1_anlaufstelle : Zitat := zitat "02024R1252-20240503" "Art. 9 Abs. 1"
  "Bis zum 24. Februar 2025 richten die Mitgliedstaaten eine zentrale Anlaufstelle ein oder \
  benennen eine oder mehrere Behörden als zentrale Anlaufstellen."

def art10_abs2_uebergeordnetes_interesse : Zitat := zitat "02024R1252-20240503" "Art. 10 Abs. 2"
  "Mit Blick auf die Umweltauswirkungen oder die Pflichten, auf die in Artikel 6 Absatz 4 und \
  Artikel 16 Absatz 1 Buchstabe c der Richtlinie 92/43/EWG, Artikel 4 Absatz 7 der Richtlinie \
  2000/60/EG und Artikel 9 Absatz 1 Buchstabe a der Richtlinie 2009/147/EG oder in gesetzgeberischen \
  Bestimmungen der Union über die Wiederherstellung von Land- Küsten- und Süßwasserökosystemen \
  Bezug genommen wird, gelten strategische Projekte in der Union als Projekte von öffentlichem \
  Interesse bzw. als der öffentlichen Gesundheit und Sicherheit dienende Projekte und können als \
  Projekte von übergeordnetem öffentlichem Interesse betrachtet werden, sofern alle in diesen \
  Gesetzgebungsakten festgelegten Bedingungen erfüllt sind."

def art11_abs1_dauer : Zitat := zitat "02024R1252-20240503" "Art. 11 Abs. 1"
  "Bei strategischen Projekten in der Union darf das Genehmigungsverfahren nicht länger dauern als \
  a) 27 Monate für strategische Projekte im Bereich Gewinnung, b) 15 Monate für strategische \
  Projekte, die nur Verarbeitung oder Recycling betreffen."

def art11_abs4_verlaengerung : Zitat := zitat "02024R1252-20240503" "Art. 11 Abs. 4"
  "die in Absatz 1 Buchstabe a und Absatz 2 Buchstabe a genannten Fristen um höchstens sechs \
  Monate verlängern; b) die Fristen gemäß Absatz 1 Buchstabe b und Absatz 2 Buchstabe b um \
  höchstens drei Monate verlängern."

def art11_abs6_vollstaendigkeit : Zitat := zitat "02024R1252-20240503" "Art. 11 Abs. 6"
  "Die betreffende zentrale Anlaufstelle hat spätestens 45 Tage nach Eingang eines \
  Genehmigungsantrags für ein strategisches Projekt festzustellen, dass der Antrag vollständig \
  ist oder, wenn nicht alle für die Bearbeitung eines Antrags erforderlichen Informationen \
  übermittelt wurden, den Projektträger unter Angabe der fehlenden Informationen aufzufordern, \
  unverzüglich einen vollständigen Antrag einzureichen."

def anhangIII_nr1_a_fehlverweis : Zitat := zitat "02024R1252-20240503" "Anhang III Nr. 1 Buchst. a"
  "ob das Vorhaben zu den in Artikel 5 Absatz 2 Buchstabe a genannten Richtwerten beiträgt;"

def anhangIII_nr2_a_fehlverweis : Zitat := zitat "02024R1252-20240503" "Anhang III Nr. 2 Buchst. a"
  "ob das Projekt zu den in Artikel 5 Absatz 2 Buchstabe b genannten Richtwerten oder zur \
  Aufrechterhaltung der Widerstandsfähigkeit der Versorgung der Union mit strategischen \
  Rohstoffen beiträgt;"

def dvo2025_2194_art1_und_2 : Zitat := zitat "32025R2194" "Art. 2"
  "Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft. Sie gilt ab dem 18. November 2025."

/-! ## Anhang I (17 strategische Rohstoffe), Anhang II (34 kritische Rohstoffe) & Art. 2–4 -/

/-- Die 17 strategischen Rohstoffe nach Anhang I Abschnitt 1 Buchst. a–q VO (EU) 2024/1252. -/
inductive StrategischerRohstoff where
  /-- a) Bauxit/Aluminiumoxid/Aluminium -/
  | bauxitAluminiumoxidAluminium
  /-- b) Bismut -/
  | bismut
  /-- c) Bor — metallurgische Qualität -/
  | borMetallurgischeQualitaet
  /-- d) Kobalt -/
  | kobalt
  /-- e) Kupfer -/
  | kupfer
  /-- f) Gallium -/
  | gallium
  /-- g) Germanium -/
  | germanium
  /-- h) Lithium — Batteriequalität -/
  | lithiumBatteriequalitaet
  /-- i) Magnesiummetall -/
  | magnesiummetall
  /-- j) Mangan — Batteriequalität -/
  | manganBatteriequalitaet
  /-- k) Grafit — Batteriequalität -/
  | grafitBatteriequalitaet
  /-- l) Nickel — Batteriequalität -/
  | nickelBatteriequalitaet
  /-- m) Metalle der Platingruppe -/
  | metalleDerPlatingruppe
  /-- n) Seltenerdmetalle für Dauermagnete (Nd, Pr, Tb, Dy, Gd, Sm und Ce) -/
  | seltenerdmetalleDauermagnete
  /-- o) Siliciummetall -/
  | siliciummetall
  /-- p) Titanmetall -/
  | titanmetall
  /-- q) Wolfram -/
  | wolfram
deriving DecidableEq, Repr

namespace StrategischerRohstoff

/-- Vollständige Liste aller 17 strategischen Rohstoffe (Anhang I Abschnitt 1 Buchst. a–q). -/
def alle : List StrategischerRohstoff :=
  [ bauxitAluminiumoxidAluminium, bismut, borMetallurgischeQualitaet, kobalt, kupfer,
    gallium, germanium, lithiumBatteriequalitaet, magnesiummetall, manganBatteriequalitaet,
    grafitBatteriequalitaet, nickelBatteriequalitaet, metalleDerPlatingruppe,
    seltenerdmetalleDauermagnete, siliciummetall, titanmetall, wolfram ]

theorem alle_laenge : alle.length = 17 := rfl

theorem alle_nodup : alle.Nodup := by decide

theorem mem_alle (s : StrategischerRohstoff) : s ∈ alle := by
  cases s <;> decide

/-- Kennzeichnet die 7 strategischen Rohstoffe, deren Eintrag in Anhang I Abschnitt 1 enger
    qualifiziert ist als der zugrunde liegende allgemeine Stoff (`metallurgische Qualität`,
    `Batteriequalität`, `Magnesiummetall`, `Dauermagnete`). -/
def hatQualitaetsOderAnwendungsEinschraenkung : StrategischerRohstoff → Bool
  | .borMetallurgischeQualitaet
  | .lithiumBatteriequalitaet
  | .magnesiummetall
  | .manganBatteriequalitaet
  | .grafitBatteriequalitaet
  | .nickelBatteriequalitaet
  | .seltenerdmetalleDauermagnete => true
  | _ => false

end StrategischerRohstoff

/-- Die 34 kritischen Rohstoffe nach Anhang II Abschnitt 1 Buchst. a–ah VO (EU) 2024/1252. -/
inductive KritischerRohstoff where
  /-- a) Antimon -/
  | antimon
  /-- b) Arsen -/
  | arsen
  /-- c) Bauxit/Aluminiumoxid/Aluminium -/
  | bauxitAluminiumoxidAluminium
  /-- d) Baryt -/
  | baryt
  /-- e) Beryllium -/
  | beryllium
  /-- f) Bismut -/
  | bismut
  /-- g) Bor -/
  | bor
  /-- h) Kobalt -/
  | kobalt
  /-- i) Kokskohle -/
  | kokskohle
  /-- j) Kupfer -/
  | kupfer
  /-- k) Feldspat -/
  | feldspat
  /-- l) Flussspat -/
  | flussspat
  /-- m) Gallium -/
  | gallium
  /-- n) Germanium -/
  | germanium
  /-- o) Hafnium -/
  | hafnium
  /-- p) Helium -/
  | helium
  /-- q) Schwere seltene Erden -/
  | schwereSelteneErden
  /-- r) Leichte seltene Erden -/
  | leichteSelteneErden
  /-- s) Lithium -/
  | lithium
  /-- t) Magnesium -/
  | magnesium
  /-- u) Mangan -/
  | mangan
  /-- v) Grafit -/
  | grafit
  /-- w) Nickel — Batteriequalität (auch in Anhang II verengt!) -/
  | nickelBatteriequalitaet
  /-- x) Niob -/
  | niob
  /-- y) Phosphatgestein -/
  | phosphatgestein
  /-- z) Phosphor -/
  | phosphor
  /-- aa) Metalle der Platingruppe -/
  | metalleDerPlatingruppe
  /-- ab) Scandium -/
  | scandium
  /-- ac) Siliciummetall -/
  | siliciummetall
  /-- ad) Strontium -/
  | strontium
  /-- ae) Tantal -/
  | tantal
  /-- af) Titanmetall -/
  | titanmetall
  /-- ag) Wolfram -/
  | wolfram
  /-- ah) Vanadium -/
  | vanadium
deriving DecidableEq, Repr

namespace KritischerRohstoff

/-- Vollständige Liste aller 34 kritischen Rohstoffe (Anhang II Abschnitt 1 Buchst. a–ah). -/
def alle : List KritischerRohstoff :=
  [ antimon, arsen, bauxitAluminiumoxidAluminium, baryt, beryllium, bismut, bor, kobalt,
    kokskohle, kupfer, feldspat, flussspat, gallium, germanium, hafnium, helium,
    schwereSelteneErden, leichteSelteneErden, lithium, magnesium, mangan, grafit,
    nickelBatteriequalitaet, niob, phosphatgestein, phosphor, metalleDerPlatingruppe,
    scandium, siliciummetall, strontium, tantal, titanmetall, wolfram, vanadium ]

theorem alle_laenge : alle.length = 34 := rfl

theorem alle_nodup : alle.Nodup := by decide

theorem mem_alle (k : KritischerRohstoff) : k ∈ alle := by
  cases k <;> decide

end KritischerRohstoff

/-- Zuordnung jedes strategischen Rohstoffs (Anhang I Abschnitt 1) zu dem oder den
    entsprechenden Einträgen in der Liste der kritischen Rohstoffe (Anhang II Abschnitt 1).
    Beachte: `seltenerdmetalleDauermagnete` (Nd, Pr, Tb, Dy, Gd, Sm, Ce) umfasst sowohl leichte
    (Nd, Pr, Sm, Ce) als auch schwere (Tb, Dy, Gd) seltene Erden. -/
def StrategischerRohstoff.zugehoerigeKritischeRohstoffe :
    StrategischerRohstoff → List KritischerRohstoff
  | .bauxitAluminiumoxidAluminium => [.bauxitAluminiumoxidAluminium]
  | .bismut => [.bismut]
  | .borMetallurgischeQualitaet => [.bor]
  | .kobalt => [.kobalt]
  | .kupfer => [.kupfer]
  | .gallium => [.gallium]
  | .germanium => [.germanium]
  | .lithiumBatteriequalitaet => [.lithium]
  | .magnesiummetall => [.magnesium]
  | .manganBatteriequalitaet => [.mangan]
  | .grafitBatteriequalitaet => [.grafit]
  | .nickelBatteriequalitaet => [.nickelBatteriequalitaet]
  | .metalleDerPlatingruppe => [.metalleDerPlatingruppe]
  | .seltenerdmetalleDauermagnete => [.schwereSelteneErden, .leichteSelteneErden]
  | .siliciummetall => [.siliciummetall]
  | .titanmetall => [.titanmetall]
  | .wolfram => [.wolfram]

/-- Jeder der 17 strategischen Rohstoffe ist über Anhang II Abschnitt 1 zugleich als kritischer
    Rohstoff abgedeckt (nichtleere Zuordnung in `KritischerRohstoff.alle`). -/
theorem jederStrategischeRohstoffIstKritisch (s : StrategischerRohstoff) :
    (s.zugehoerigeKritischeRohstoffe).length ≥ 1 ∧
    ∀ k ∈ s.zugehoerigeKritischeRohstoffe, k ∈ KritischerRohstoff.alle := by
  cases s <;> decide

/-- Dreistufige Abdeckung eines kritischen Rohstoffs (Anhang II Abschnitt 1) durch die Liste der
    strategischen Rohstoffe (Anhang I Abschnitt 1) unter Berücksichtigung von Qualitäts- und
    Gruppenverengungen. -/
inductive StrategischeAbdeckungKritisch where
  /-- Eintrag in Anhang II entspricht deckungsgleich einem strategischen Rohstoff in Anhang I
      (einschließlich `Nickel — Batteriequalität`, das bereits in Anhang II verengt ist). -/
  | stetsStrategisch
  /-- Anhang I erfasst nur eine engere Qualitätsstufe oder Teilgruppe des Anhang-II-Eintrags
      (`Bor` → metallurgische Qualität; `Lithium`, `Mangan`, `Grafit` → Batteriequalität;
      `Magnesium` → Magnesiummetall; `Schwere/Leichte seltene Erden` → nur Dauermagnet-REE). -/
  | qualitaetsAbhaengigStrategisch
  /-- Kritischer Rohstoff ohne Entsprechung in Anhang I Abschnitt 1 (rein kritisch). -/
  | nieStrategisch
deriving DecidableEq, Repr

/-- Ordnet jeden der 34 kritischen Rohstoffe (Anhang II Abschnitt 1) seiner exakten Abdeckung
    durch Anhang I Abschnitt 1 zu (`11` stets strategisch, `7` qualitätsabhängig, `16` nie
    strategisch). -/
def KritischerRohstoff.strategischeAbdeckung : KritischerRohstoff → StrategischeAbdeckungKritisch
  | .bauxitAluminiumoxidAluminium
  | .bismut
  | .kobalt
  | .kupfer
  | .gallium
  | .germanium
  | .nickelBatteriequalitaet
  | .metalleDerPlatingruppe
  | .siliciummetall
  | .titanmetall
  | .wolfram => .stetsStrategisch
  | .bor
  | .lithium
  | .magnesium
  | .mangan
  | .grafit
  | .schwereSelteneErden
  | .leichteSelteneErden => .qualitaetsAbhaengigStrategisch
  | .antimon
  | .arsen
  | .baryt
  | .beryllium
  | .kokskohle
  | .feldspat
  | .flussspat
  | .hafnium
  | .helium
  | .niob
  | .phosphatgestein
  | .phosphor
  | .scandium
  | .strontium
  | .tantal
  | .vanadium => .nieStrategisch

/-- Ist ein kritischer Rohstoff (oder eine definierte Qualitätsstufe davon) zugleich in Anhang I
    Abschnitt 1 als strategischer Rohstoff aufgeführt? -/
def KritischerRohstoff.hatStrategischeEntsprechung (k : KritischerRohstoff) : Bool :=
  StrategischerRohstoff.alle.any (fun s => s.zugehoerigeKritischeRohstoffe.contains k)

/-- Exakte Partition aller 34 kritischen Rohstoffe (`11` stets strategisch + `7` qualitätsabhängig
    strategisch + `16` rein kritisch = `34`) und Konsistenz mit `hatStrategischeEntsprechung`. -/
theorem strategischeAbdeckung_partition :
    (KritischerRohstoff.alle.filter (fun k => k.strategischeAbdeckung == .stetsStrategisch)).length = 11 ∧
    (KritischerRohstoff.alle.filter (fun k => k.strategischeAbdeckung == .qualitaetsAbhaengigStrategisch)).length = 7 ∧
    (KritischerRohstoff.alle.filter (fun k => k.strategischeAbdeckung == .nieStrategisch)).length = 16 ∧
    11 + 7 + 16 = KritischerRohstoff.alle.length := by
  decide

theorem strategischeAbdeckung_konsistent_mit_hatStrategischeEntsprechung (k : KritischerRohstoff) :
    k.hatStrategischeEntsprechung = (k.strategischeAbdeckung != .nieStrategisch) := by
  cases k <;> decide

/-- Genau 18 der 34 Einträge in Anhang II Abschnitt 1 entsprechen den 17 strategischen Rohstoffen
    (da `seltenerdmetalleDauermagnete` sowohl schwere als auch leichte seltene Erden abdeckt);
    die übrigen 16 kritischen Rohstoffe (z. B. Antimon, Kokskohle, Phosphor, Vanadium) sind
    kritisch, aber **nicht** strategisch. -/
theorem anzahlKritischerRohstoffeMitStrategischerEntsprechung :
    (KritischerRohstoff.alle.filter KritischerRohstoff.hatStrategischeEntsprechung).length = 18 := by
  decide

theorem anzahlReinKritischerNichtStrategischerRohstoffe :
    (KritischerRohstoff.alle.filter (fun k => !k.hatStrategischeEntsprechung)).length = 16 := by
  decide

/-- Art. 2 Nr. 1: Fällt ein Stoff unter den Rohstoffbegriff der CRMA-VO?
    Stoffe, die überwiegend als Lebensmittel, Futtermittel oder Brennstoff verwendet werden, sind
    ausdrücklich ausgenommen (`.nein`). -/
def istRohstoffArt2Nr1 (inputFuerZwischenOderEndprodukte : Option Bool)
    (ueberwiegendLebensFutterOderBrennstoff : Option Bool) : Ergebnis :=
  ergebnisUnd (optionBoolZuErgebnis inputFuerZwischenOderEndprodukte)
    (optionBoolNichtZuErgebnis ueberwiegendLebensFutterOderBrennstoff)

theorem istRohstoffArt2Nr1_monoton {i₁ i₂ a₁ a₂ : Option Bool}
    (hi : optionBoolInfoLe i₁ i₂) (ha : optionBoolInfoLe a₁ a₂) :
    ergebnisInfoLe (istRohstoffArt2Nr1 i₁ a₁) (istRohstoffArt2Nr1 i₂ a₂) :=
  ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hi) (optionBoolNichtZuErgebnis_monoton ha)

/-- Art. 4 Abs. 2 UAbs. 2: Voraussetzungen für die Aufnahme eines Rohstoffs in eine aktualisierte
    Liste kritischer Rohstoffe (Anhang II Abschnitt 1).
    * Jeder in Anhang I Abschnitt 1 aufgeführte strategische Rohstoff ist kraft Gesetzes enthalten.
    * Jeder andere Rohstoff muss den Schwellenwert `SR ≥ 1,0` (`versorgungsrisikoZehntel ≥ 10`)
      **und** `EI ≥ 2,8` (`wirtschaftlicheBedeutungZehntel ≥ 28`) erreichen oder überschreiten. -/
def aufnahmeInKritischeListeArt4Abs2 (istStrategischInAnhangI : Option Bool)
    (versorgungsrisikoZehntel : Option Nat) (wirtschaftlicheBedeutungZehntel : Option Nat) :
    Ergebnis :=
  let schwellenErfuellt :=
    ergebnisUnd (optionMindestens versorgungsrisikoZehntel 10)
      (optionMindestens wirtschaftlicheBedeutungZehntel 28)
  ergebnisOder (optionBoolZuErgebnis istStrategischInAnhangI) schwellenErfuellt

theorem aufnahmeInKritischeListeArt4Abs2_monoton
    {st₁ st₂ : Option Bool} {sr₁ sr₂ ei₁ ei₂ : Option Nat}
    (hst : optionBoolInfoLe st₁ st₂) (hsr : optionNatInfoLe sr₁ sr₂)
    (hei : optionNatInfoLe ei₁ ei₂) :
    ergebnisInfoLe (aufnahmeInKritischeListeArt4Abs2 st₁ sr₁ ei₁)
      (aufnahmeInKritischeListeArt4Abs2 st₂ sr₂ ei₂) :=
  ergebnisOder_monoton (optionBoolZuErgebnis_monoton hst)
    (ergebnisUnd_monoton (optionMindestens_monoton 10 hsr) (optionMindestens_monoton 28 hei))

theorem art4_abs2_grenze_sr_9_nein :
    aufnahmeInKritischeListeArt4Abs2 (some false) (some 9) (some 28) = .nein := rfl

theorem art4_abs2_grenze_sr_10_ja :
    aufnahmeInKritischeListeArt4Abs2 (some false) (some 10) (some 28) = .ja := rfl

theorem art4_abs2_grenze_ei_27_nein :
    aufnahmeInKritischeListeArt4Abs2 (some false) (some 10) (some 27) = .nein := rfl

theorem art4_abs2_grenze_ei_28_ja :
    aufnahmeInKritischeListeArt4Abs2 (some false) (some 10) (some 28) = .ja := rfl

theorem art4_abs2_strategisch_stets_kritisch (sr ei : Option Nat) :
    aufnahmeInKritischeListeArt4Abs2 (some true) sr ei = .ja := rfl

/-! ## Art. 5: 2030-Richtwerte (Benchmarks) und Anhang-III-Fehlverweis -/

/-- Gesetzliche 2030-Richtwerte nach Art. 5 Abs. 1 Buchst. a und b VO (EU) 2024/1252 (in %). -/
def richtwertGewinnungProzent : Nat := 10
def richtwertVerarbeitungProzent : Nat := 40
def richtwertRecyclingProzent : Nat := 25
def hoechstAnteilEinzelDrittlandProzent : Nat := 65

/-- Die vier quantitativen 2030-Richtwertstufen des Art. 5 Abs. 1. -/
inductive RichtwertStufeArt5 where
  /-- Art. 5 Abs. 1 Buchst. a Ziff. i: `≥ 10 %` Unionsgewinnung (unter Unionsreserven-Vorbehalt). -/
  | gewinnungMind10
  /-- Art. 5 Abs. 1 Buchst. a Ziff. ii: `≥ 40 %` Unionsverarbeitung. -/
  | verarbeitungMind40
  /-- Art. 5 Abs. 1 Buchst. a Ziff. iii: `≥ 25 %` Unionsrecycling. -/
  | recyclingMind25
  /-- Art. 5 Abs. 1 Buchst. b: `≤ 65 %` jährlicher Unionsverbrauch aus einem einzelnen Drittland
      auf jeder relevanten Verarbeitungsstufe. -/
  | einzelDrittlandMax65
deriving DecidableEq, Repr

/-- Sachverhalt zur Bewertung der unionsweiten 2030-Richtwerte nach Art. 5 Abs. 1 für einen
    strategischen Rohstoff (Anteile in vollen Prozentpunkten des jährlichen Unionsverbrauchs nach
    Art. 2 Nr. 12, d. h. ohne strategische Rohstoffe in Zwischen- oder Endprodukten). -/
structure RichtwertLageArt5 where
  /-- Unionsgewinnungskapazität als Anteil am jährlichen Unionsverbrauch (in %). -/
  gewinnungProzent : Option Nat := none
  /-- Höchstmöglicher Gewinnungsanteil (in % des jährlichen Unionsverbrauchs), der im Rahmen der
      geologischen Reserven der Union erreichbar ist (Art. 5 Abs. 1 Buchst. a Ziff. i: „soweit dies
      im Rahmen der Reserven der Union möglich ist“). Bei `none` ist die Reservenkapazität ungeklärt
      (dann liefert `gewinnungProzent < 10` ehrlich `.offen`; bei `some 0` ist im Rahmen der
      Unionsreserven keine Gewinnung möglich). -/
  maxImRahmenDerUnionsreservenMoeglichProzent : Option Nat := none
  /-- Unionsverarbeitungskapazität einschließlich Zwischenverarbeitungsschritten (in %). -/
  verarbeitungProzent : Option Nat := none
  /-- Unionsrecyclingkapazität einschließlich Zwischenschritten (in %). -/
  recyclingProzent : Option Nat := none
  /-- Zweites Kriterium des Art. 5 Abs. 1 Buchst. a Ziff. iii: Ermöglicht die Recyclingkapazität
      der Union zudem, „erheblich steigende Mengen der einzelnen strategischen Rohstoffe in Abfällen
      zu recyclen“? -/
  recyclingMengenJeRohstoffDeutlichSteigend : Option Bool := none
  /-- Höchster Anteil eines einzelnen Drittlands am jährlichen Unionsverbrauch auf irgendeiner
      relevanten Verarbeitungsstufe (in %; Art. 5 Abs. 1 Buchst. b: nicht über `65 %`). -/
  maxEinzelDrittlandAnteilProzent : Option Nat := none
deriving DecidableEq, Repr

/-- Informationsordnung auf `RichtwertLageArt5`. -/
def richtwertLageInfoLe (a b : RichtwertLageArt5) : Prop :=
  optionNatInfoLe a.gewinnungProzent b.gewinnungProzent ∧
  optionNatInfoLe a.maxImRahmenDerUnionsreservenMoeglichProzent
    b.maxImRahmenDerUnionsreservenMoeglichProzent ∧
  optionNatInfoLe a.verarbeitungProzent b.verarbeitungProzent ∧
  optionNatInfoLe a.recyclingProzent b.recyclingProzent ∧
  optionBoolInfoLe a.recyclingMengenJeRohstoffDeutlichSteigend
    b.recyclingMengenJeRohstoffDeutlichSteigend ∧
  optionNatInfoLe a.maxEinzelDrittlandAnteilProzent b.maxEinzelDrittlandAnteilProzent

/-- Einzelprüfung einer 2030-Richtwertstufe nach Art. 5 Abs. 1. -/
def richtwertStufeErfuelltArt5 (l : RichtwertLageArt5) : RichtwertStufeArt5 → Ergebnis
  | .gewinnungMind10 =>
    -- Art. 5 Abs. 1 Buchst. a Ziff. i: `≥ min 10 maxImRahmenDerUnionsreservenMoeglichProzent`
    match l.gewinnungProzent, l.maxImRahmenDerUnionsreservenMoeglichProzent with
    | some g, capOpt =>
      if g ≥ richtwertGewinnungProzent then
        .ja
      else
        match capOpt with
        | some cap => boolZuErgebnis (g ≥ min richtwertGewinnungProzent cap)
        | none => .offen
    | none, some 0 => .ja
    | none, _ => .offen
  | .verarbeitungMind40 =>
    optionMindestens l.verarbeitungProzent richtwertVerarbeitungProzent
  | .recyclingMind25 =>
    -- Art. 5 Abs. 1 Buchst. a Ziff. iii: kumulativ `≥ 25 %` UND erheblich steigende Mengen je Rohstoff
    ergebnisUnd (optionMindestens l.recyclingProzent richtwertRecyclingProzent)
      (optionBoolZuErgebnis l.recyclingMengenJeRohstoffDeutlichSteigend)
  | .einzelDrittlandMax65 =>
    optionHoechstens l.maxEinzelDrittlandAnteilProzent hoechstAnteilEinzelDrittlandProzent

/-- Gesamtprüfung aller vier 2030-Richtwerte des Art. 5 Abs. 1. -/
def alleRichtwerteErfuelltArt5 (l : RichtwertLageArt5) : Ergebnis :=
  ergebnisUnd (richtwertStufeErfuelltArt5 l .gewinnungMind10)
    (ergebnisUnd (richtwertStufeErfuelltArt5 l .verarbeitungMind40)
      (ergebnisUnd (richtwertStufeErfuelltArt5 l .recyclingMind25)
        (richtwertStufeErfuelltArt5 l .einzelDrittlandMax65)))

theorem richtwertStufeErfuelltArt5_monoton {a b : RichtwertLageArt5} (s : RichtwertStufeArt5)
    (h : richtwertLageInfoLe a b) :
    ergebnisInfoLe (richtwertStufeErfuelltArt5 a s) (richtwertStufeErfuelltArt5 b s) := by
  rcases h with ⟨hg, hr, hv, hrec, hst, hd⟩
  cases s with
  | gewinnungMind10 =>
    dsimp only [richtwertStufeErfuelltArt5]
    cases hg with
    | inl hg0 =>
      rw [hg0]
      cases hr with
      | inl hr0 => rw [hr0]; exact Or.inl rfl
      | inr hre =>
        rw [← hre]
        cases hcap : a.maxImRahmenDerUnionsreservenMoeglichProzent with
        | none => exact Or.inl rfl
        | some cap =>
          cases cap with
          | zero =>
            cases hb : b.gewinnungProzent with
            | none => exact Or.inr rfl
            | some g =>
              change ergebnisInfoLe .ja
                (if g ≥ richtwertGewinnungProzent then .ja
                 else boolZuErgebnis (g ≥ min richtwertGewinnungProzent 0))
              by_cases hge10 : g ≥ richtwertGewinnungProzent
              · simp [hge10, ergebnisInfoLe]
              · simp [richtwertGewinnungProzent, boolZuErgebnis, ergebnisInfoLe]
          | succ n => exact Or.inl rfl
    | inr hge =>
      rw [← hge]
      cases a.gewinnungProzent with
      | none =>
        cases hr with
        | inl hr0 => rw [hr0]; exact Or.inl rfl
        | inr hre => rw [hre]; exact Or.inr rfl
      | some g =>
        dsimp only
        split
        · exact Or.inr rfl
        · cases hr with
          | inl hr0 => rw [hr0]; exact Or.inl rfl
          | inr hre => rw [hre]; exact Or.inr rfl
  | verarbeitungMind40 => exact optionMindestens_monoton _ hv
  | recyclingMind25 =>
    exact ergebnisUnd_monoton (optionMindestens_monoton _ hrec) (optionBoolZuErgebnis_monoton hst)
  | einzelDrittlandMax65 => exact optionHoechstens_monoton _ hd

theorem alleRichtwerteErfuelltArt5_monoton {a b : RichtwertLageArt5}
    (h : richtwertLageInfoLe a b) :
    ergebnisInfoLe (alleRichtwerteErfuelltArt5 a) (alleRichtwerteErfuelltArt5 b) :=
  ergebnisUnd_monoton (richtwertStufeErfuelltArt5_monoton .gewinnungMind10 h)
    (ergebnisUnd_monoton (richtwertStufeErfuelltArt5_monoton .verarbeitungMind40 h)
      (ergebnisUnd_monoton (richtwertStufeErfuelltArt5_monoton .recyclingMind25 h)
        (richtwertStufeErfuelltArt5_monoton .einzelDrittlandMax65 h)))

-- Beidseitige Grenzbeweise für alle vier 2030-Richtwerte (`9`/`10`, `39`/`40`, `24`/`25`, `65`/`66`)
-- sowie Gegenproben zu Reservenvorbehalt und Recycling-Zweitkriterium:

theorem art5_grenze_gewinnung_9_nein :
    richtwertStufeErfuelltArt5
      { gewinnungProzent := some 9, maxImRahmenDerUnionsreservenMoeglichProzent := some 10 }
      .gewinnungMind10 = .nein := rfl

theorem art5_grenze_gewinnung_10_ja :
    richtwertStufeErfuelltArt5
      { gewinnungProzent := some 10, maxImRahmenDerUnionsreservenMoeglichProzent := none }
      .gewinnungMind10 = .ja := rfl

theorem art5_gewinnung_reservenvorbehalt_quantitativ :
    richtwertStufeErfuelltArt5
      { gewinnungProzent := some 0, maxImRahmenDerUnionsreservenMoeglichProzent := some 6 }
      .gewinnungMind10 = .nein ∧
    richtwertStufeErfuelltArt5
      { gewinnungProzent := some 6, maxImRahmenDerUnionsreservenMoeglichProzent := some 6 }
      .gewinnungMind10 = .ja ∧
    richtwertStufeErfuelltArt5
      { gewinnungProzent := some 0, maxImRahmenDerUnionsreservenMoeglichProzent := some 0 }
      .gewinnungMind10 = .ja ∧
    richtwertStufeErfuelltArt5
      { gewinnungProzent := some 9, maxImRahmenDerUnionsreservenMoeglichProzent := none }
      .gewinnungMind10 = .offen := ⟨rfl, rfl, rfl, rfl⟩

theorem art5_grenze_verarbeitung_39_nein :
    richtwertStufeErfuelltArt5 { verarbeitungProzent := some 39 } .verarbeitungMind40 = .nein := rfl

theorem art5_grenze_verarbeitung_40_ja :
    richtwertStufeErfuelltArt5 { verarbeitungProzent := some 40 } .verarbeitungMind40 = .ja := rfl

theorem art5_grenze_recycling_24_nein :
    richtwertStufeErfuelltArt5
      { recyclingProzent := some 24, recyclingMengenJeRohstoffDeutlichSteigend := some true }
      .recyclingMind25 = .nein := rfl

theorem art5_grenze_recycling_25_und_zweitkriterium :
    richtwertStufeErfuelltArt5
      { recyclingProzent := some 25, recyclingMengenJeRohstoffDeutlichSteigend := some true }
      .recyclingMind25 = .ja ∧
    richtwertStufeErfuelltArt5
      { recyclingProzent := some 25, recyclingMengenJeRohstoffDeutlichSteigend := some false }
      .recyclingMind25 = .nein ∧
    richtwertStufeErfuelltArt5
      { recyclingProzent := some 25, recyclingMengenJeRohstoffDeutlichSteigend := none }
      .recyclingMind25 = .offen := ⟨rfl, rfl, rfl⟩

theorem art5_grenze_drittland_65_ja :
    richtwertStufeErfuelltArt5 { maxEinzelDrittlandAnteilProzent := some 65 } .einzelDrittlandMax65 = .ja := rfl

theorem art5_grenze_drittland_66_nein :
    richtwertStufeErfuelltArt5 { maxEinzelDrittlandAnteilProzent := some 66 } .einzelDrittlandMax65 = .nein := rfl

theorem art5_gesamtpruefung_keine_umgehung_durch_reserven_oder_stagnation :
    alleRichtwerteErfuelltArt5
      { gewinnungProzent := some 0
        maxImRahmenDerUnionsreservenMoeglichProzent := some 6
        verarbeitungProzent := some 40
        recyclingProzent := some 25
        recyclingMengenJeRohstoffDeutlichSteigend := some true
        maxEinzelDrittlandAnteilProzent := some 65 } = .nein ∧
    alleRichtwerteErfuelltArt5
      { gewinnungProzent := some 10
        maxImRahmenDerUnionsreservenMoeglichProzent := some 10
        verarbeitungProzent := some 40
        recyclingProzent := some 25
        recyclingMengenJeRohstoffDeutlichSteigend := some false
        maxEinzelDrittlandAnteilProzent := some 65 } = .nein := ⟨rfl, rfl⟩

/-- Art. 2 Nr. 12: Fließt eine Rohstoffmenge in den Nenner „jährlicher Verbrauch an strategischen
    Rohstoffen“ der Art.-5-Richtwerte ein?
    Nur von in der Union niedergelassenen Unternehmen in verarbeiteter Form verbrauchte strategische
    Rohstoffe zählen mit; strategische Rohstoffe in in Verkehr gebrachten Zwischen- oder
    Enderzeugnissen sind ausdrücklich ausgenommen. -/
def zaehltZumJaehrlichenVerbrauchArt2Nr12 (verbrauchtDurchEuUnternehmenInVerarbeiteterForm : Option Bool)
    (inZwischenOderEndproduktEnthalten : Option Bool) : Ergebnis :=
  ergebnisUnd (optionBoolZuErgebnis verbrauchtDurchEuUnternehmenInVerarbeiteterForm)
    (optionBoolNichtZuErgebnis inZwischenOderEndproduktEnthalten)

theorem zaehltZumJaehrlichenVerbrauchArt2Nr12_monoton {v₁ v₂ e₁ e₂ : Option Bool}
    (hv : optionBoolInfoLe v₁ v₂) (he : optionBoolInfoLe e₁ e₂) :
    ergebnisInfoLe (zaehltZumJaehrlichenVerbrauchArt2Nr12 v₁ e₁)
      (zaehltZumJaehrlichenVerbrauchArt2Nr12 v₂ e₂) :=
  ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hv) (optionBoolNichtZuErgebnis_monoton he)

/-- Art. 5 Abs. 1 richtet sich an Kommission und Mitgliedstaaten (unionsweite Richtwerte) und
    begründet für sich genommen **keine** unmittelbare Quotenpflicht einzelner Unternehmen. -/
def art5BegruendetDirekteUnternehmensQuotenpflicht : Bool := false

/-- Lesart zum dreisprachigen Redaktionsversehen in **Anhang III Nr. 1 Buchst. a & Nr. 2 Buchst. a**
    (DE/EN/FR nennen „Artikel 5 Absatz 2 Buchstabe a/b“, obwohl die Richtwerte in **Art. 5 Abs. 1
    Buchst. a/b** stehen und Art. 5 Abs. 2 keine Buchstaben a/b besitzt). -/
inductive LesartAnhangIIIVerweisArt5 where
  /-- Teleologische Korrekturlesart (geltende Verwaltungspraxis): Art. 5 Abs. 1 Buchst. a/b. -/
  | korrigiertArt5Abs1
  /-- Streng wörtliche Lesart: Art. 5 Abs. 2 Buchst. a/b (läuft normativ ins Leere). -/
  | wortlautArt5Abs2Leer
deriving DecidableEq, Repr

/-- Zielabsatz des Verweises in Anhang III Nr. 1 Buchst. a / Nr. 2 Buchst. a je Lesart. -/
def anhangIIIZielAbsatzArt5 : LesartAnhangIIIVerweisArt5 → Option Nat
  | .korrigiertArt5Abs1 => some 1
  | .wortlautArt5Abs2Leer => none

theorem anhangIII_verweis_divergenz :
    anhangIIIZielAbsatzArt5 .korrigiertArt5Abs1 = some 1 ∧
    anhangIIIZielAbsatzArt5 .wortlautArt5Abs2Leer = none := ⟨rfl, rfl⟩

/-! ## Art. 6–8: Strategische Projekte — Kriterien, Antrag, Veto, ÜLG-Lücke und Fristen -/

/-- Geografische Lage eines vorgeschlagenen Projekts im Bereich kritische Rohstoffe (Art. 6–7). -/
inductive ProjektStandort where
  /-- Projekt im Hoheitsgebiet eines Mitgliedstaats der Union (Art. 6 Abs. 1 Buchst. d). -/
  | union
  /-- Projekt in einem Drittland, das ein aufstrebender Markt oder Entwicklungsland ist
      (Art. 6 Abs. 1 Buchst. e gilt!). -/
  | drittlandAufstrebendOderEntwicklung
  /-- Projekt in einem sonstigen Drittland (Industrieland, z. B. Kanada/Norwegen/Australien:
      Art. 6 Abs. 1 Buchst. d und e greifen nach ihrem Wortlaut beide nicht!). -/
  | drittlandSonstiges
  /-- Projekt in einem überseeischen Land oder Gebiet (ÜLG / OCT nach Art. 355 Abs. 2 AEUV). -/
  | uelg
deriving DecidableEq, Repr

/-- Wertschöpfungsstufe eines Projekts im Bereich kritische Rohstoffe (Art. 2 Nr. 14, Art. 11). -/
inductive ProjektStufeArt11 where
  /-- Projekt (auch) im Bereich Gewinnung (einschließlich gemischter Gewinnung + Verarbeitung). -/
  | gewinnung
  /-- Projekt, das **ausschließlich** Verarbeitung oder Recycling betrifft (Art. 11 Abs. 1 Buchst. b). -/
  | nurVerarbeitungOderRecycling
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der materiellen Anerkennungskriterien eines strategischen Projekts
    nach Art. 6 Abs. 1 Buchst. a–e VO (EU) 2024/1252. -/
structure AnerkennungsSachverhaltArt6 where
  standort : ProjektStandort
  /-- Betrifft das Projekt die Gewinnung, Verarbeitung oder das Recycling mindestens eines
      **strategischen** Rohstoffs (Anhang I Abschnitt 1) oder innovativen Ersatzrohstoffs
      (Anhang III Nr. 1 Buchst. c)? -/
  betrifftStrategischenRohstoffOderErsatz : Option Bool
  /-- Art. 6 Abs. 1 Buchst. a: Bedeutender Beitrag zur Versorgungssicherheit der Union. -/
  bedeutenderBeitragVersorgungssicherheit : Option Bool
  /-- Art. 6 Abs. 1 Buchst. b: Technische Durchführbarkeit (oder innerhalb angemessenen Zeitraums)
      und hinreichend zuverlässige Schätzbarkeit des Produktionsvolumens. -/
  technischDurchfuehrbarUndVolumenSchaetzbar : Option Bool
  /-- Art. 6 Abs. 1 Buchst. c: Nachhaltige Durchführung (Umwelt, Soziales, Menschenrechte,
      indigene Völker, Transparenz/Antikorruption). -/
  nachhaltigDurchgefuehrt : Option Bool
  /-- Art. 6 Abs. 1 Buchst. d (nur bei `standort = .union`): Grenzübergreifende Vorteile über den
      betroffenen Mitgliedstaat hinaus, auch für nachgelagerte Wirtschaftszweige. -/
  grenzuebergreifendeVorteileEU : Option Bool := none
  /-- Art. 6 Abs. 1 Buchst. e (nur bei `standort = .drittlandAufstrebendOderEntwicklung`):
      Beiderseitiger Nutzen durch Schaffung eines Mehrwerts im betreffenden Drittland. -/
  beiderseitigerNutzenMehrwertDrittland : Option Bool := none
deriving DecidableEq, Repr

/-- Informationsordnung auf `AnerkennungsSachverhaltArt6` (bei gleichem `standort`). -/
def anerkennungsSachverhaltInfoLe (a b : AnerkennungsSachverhaltArt6) : Prop :=
  a.standort = b.standort ∧
  optionBoolInfoLe a.betrifftStrategischenRohstoffOderErsatz b.betrifftStrategischenRohstoffOderErsatz ∧
  optionBoolInfoLe a.bedeutenderBeitragVersorgungssicherheit b.bedeutenderBeitragVersorgungssicherheit ∧
  optionBoolInfoLe a.technischDurchfuehrbarUndVolumenSchaetzbar b.technischDurchfuehrbarUndVolumenSchaetzbar ∧
  optionBoolInfoLe a.nachhaltigDurchgefuehrt b.nachhaltigDurchgefuehrt ∧
  optionBoolInfoLe a.grenzuebergreifendeVorteileEU b.grenzuebergreifendeVorteileEU ∧
  optionBoolInfoLe a.beiderseitigerNutzenMehrwertDrittland b.beiderseitigerNutzenMehrwertDrittland

/-- Art. 6 Abs. 1: Erfüllt ein Projekt die materiellen Kriterien für die Anerkennung als
    strategisches Projekt? -/
def erfuelltAnerkennungskriterienArt6 (s : AnerkennungsSachverhaltArt6) : Ergebnis :=
  let kern :=
    ergebnisUnd (optionBoolZuErgebnis s.betrifftStrategischenRohstoffOderErsatz)
      (ergebnisUnd (optionBoolZuErgebnis s.bedeutenderBeitragVersorgungssicherheit)
        (ergebnisUnd (optionBoolZuErgebnis s.technischDurchfuehrbarUndVolumenSchaetzbar)
          (optionBoolZuErgebnis s.nachhaltigDurchgefuehrt)))
  let standortZusatz : Ergebnis :=
    match s.standort with
    | .union => optionBoolZuErgebnis s.grenzuebergreifendeVorteileEU
    | .drittlandAufstrebendOderEntwicklung =>
      optionBoolZuErgebnis s.beiderseitigerNutzenMehrwertDrittland
    | .drittlandSonstiges | .uelg => .ja
  ergebnisUnd kern standortZusatz

theorem erfuelltAnerkennungskriterienArt6_monoton {a b : AnerkennungsSachverhaltArt6}
    (h : anerkennungsSachverhaltInfoLe a b) :
    ergebnisInfoLe (erfuelltAnerkennungskriterienArt6 a) (erfuelltAnerkennungskriterienArt6 b) := by
  rcases h with ⟨hst, h1, h2, h3, h4, h5, h6⟩
  unfold erfuelltAnerkennungskriterienArt6
  apply ergebnisUnd_monoton
  · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h1)
      (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h2)
        (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h3)
          (optionBoolZuErgebnis_monoton h4)))
  · rw [← hst]
    cases a.standort with
    | union => exact optionBoolZuErgebnis_monoton h5
    | drittlandAufstrebendOderEntwicklung => exact optionBoolZuErgebnis_monoton h6
    | drittlandSonstiges => exact ergebnisInfoLe_refl .ja
    | uelg => exact ergebnisInfoLe_refl .ja

/-- Lesart zur dreisprachigen **ÜLG-Lücke in Art. 7 Abs. 8 UAbs. 2 Satz 2** (DE/EN/FR):
    Satz 1 verpflichtet zur Übermittlung an das Drittland **oder das ÜLG**, Satz 2 verlangt vor
    der Genehmigung aber wörtlich nur die ausdrückliche Genehmigung **des betreffenden Drittlands**. -/
inductive LesartArt7Abs8Uelg where
  /-- Wörtliche Lesart (DE/EN/FR): Für ÜLG besteht weder ein MS-Einspruchsrecht nach UAbs. 1 noch
      eine ausdrückliche Genehmigungspflicht nach UAbs. 2 Satz 2. -/
  | wortlautKeineUelgGenehmigungspflicht
  /-- Systematisch-analoge Lesart (ErwG 20 / Satz 1): Auch für ÜLG ist vor Genehmigung die
      ausdrückliche Zustimmung des betroffenen ÜLG einzuholen. -/
  | analogAusdruecklicheUelgGenehmigung
deriving DecidableEq, Repr

/-- Sachverhalt zur verfahrensrechtlichen Anerkennungsfähigkeit eines Projekts nach Art. 7 Abs. 1–9. -/
structure VerfahrensLageArt7 where
  kriterien : AnerkennungsSachverhaltArt6
  /-- Vollständiger Antrag gemäß Art. 7 Abs. 1 und 4 (ab 18. 11. 2025 gemäß DVO (EU) 2025/2194). -/
  antragVollstaendig : Option Bool
  /-- Art. 7 Abs. 8 UAbs. 1 (nur bei `standort = .union`): Hat der betroffene Mitgliedstaat
      Einspruch erhoben? Ein Einspruch sperrt die Anerkennung zwingend! -/
  einspruchMitgliedstaat : Option Bool := none
  /-- Art. 7 Abs. 8 UAbs. 2 Satz 2 (Drittland; bei `analogAusdruecklicheUelgGenehmigung` auch ÜLG):
      Liegt die ausdrückliche Genehmigung des betroffenen Drittlands (bzw. ÜLG) vor? -/
  ausdruecklicheGenehmigungGastgebiet : Option Bool := none
deriving DecidableEq, Repr

/-- Informationsordnung auf `VerfahrensLageArt7`. -/
def verfahrensLageArt7InfoLe (a b : VerfahrensLageArt7) : Prop :=
  anerkennungsSachverhaltInfoLe a.kriterien b.kriterien ∧
  optionBoolInfoLe a.antragVollstaendig b.antragVollstaendig ∧
  optionBoolInfoLe a.einspruchMitgliedstaat b.einspruchMitgliedstaat ∧
  optionBoolInfoLe a.ausdruecklicheGenehmigungGastgebiet b.ausdruecklicheGenehmigungGastgebiet

/-- Art. 6–7: Darf die Kommission das Projekt nach Art. 7 Abs. 8–9 als strategisches Projekt
    anerkennen? -/
def anerkennungZulaessigArt7 (lesartUelg : LesartArt7Abs8Uelg := .wortlautKeineUelgGenehmigungspflicht)
    (v : VerfahrensLageArt7) : Ergebnis :=
  let materiell := erfuelltAnerkennungskriterienArt6 v.kriterien
  let zustimmung : Ergebnis :=
    match v.kriterien.standort with
    | .union => optionBoolNichtZuErgebnis v.einspruchMitgliedstaat
    | .drittlandAufstrebendOderEntwicklung | .drittlandSonstiges =>
      optionBoolZuErgebnis v.ausdruecklicheGenehmigungGastgebiet
    | .uelg =>
      match lesartUelg with
      | .wortlautKeineUelgGenehmigungspflicht => .ja
      | .analogAusdruecklicheUelgGenehmigung =>
        optionBoolZuErgebnis v.ausdruecklicheGenehmigungGastgebiet
  ergebnisUnd (optionBoolZuErgebnis v.antragVollstaendig) (ergebnisUnd materiell zustimmung)

theorem anerkennungZulaessigArt7_monoton (l : LesartArt7Abs8Uelg) {a b : VerfahrensLageArt7}
    (h : verfahrensLageArt7InfoLe a b) :
    ergebnisInfoLe (anerkennungZulaessigArt7 l a) (anerkennungZulaessigArt7 l b) := by
  rcases h with ⟨hk, hv, he, hg⟩
  unfold anerkennungZulaessigArt7
  apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hv)
  apply ergebnisUnd_monoton (erfuelltAnerkennungskriterienArt6_monoton hk)
  rw [← hk.1]
  cases a.kriterien.standort with
  | union => exact optionBoolNichtZuErgebnis_monoton he
  | drittlandAufstrebendOderEntwicklung => exact optionBoolZuErgebnis_monoton hg
  | drittlandSonstiges => exact optionBoolZuErgebnis_monoton hg
  | uelg =>
    cases l with
    | wortlautKeineUelgGenehmigungspflicht => exact ergebnisInfoLe_refl .ja
    | analogAusdruecklicheUelgGenehmigung => exact optionBoolZuErgebnis_monoton hg

/-- Mitgliedstaats-Veto nach Art. 7 Abs. 8 UAbs. 1 sperrt die Anerkennung zwingend, selbst wenn
    sämtliche materiellen Kriterien des Art. 6 Abs. 1 erfüllt sind. -/
theorem art7_abs8_ms_veto_sperrt_zwingend (k : AnerkennungsSachverhaltArt6)
    (hEu : k.standort = .union) (v : Option Bool) (g : Option Bool) (l : LesartArt7Abs8Uelg) :
    anerkennungZulaessigArt7 l
      { kriterien := k, antragVollstaendig := v, einspruchMitgliedstaat := some true,
        ausdruecklicheGenehmigungGastgebiet := g } = .nein := by
  unfold anerkennungZulaessigArt7
  rw [hEu]
  simp only [optionBoolNichtZuErgebnis]
  cases erfuelltAnerkennungskriterienArt6 k <;> cases optionBoolZuErgebnis v <;> rfl

/-- Nachweis der ÜLG-Genehmigungslücke in Art. 7 Abs. 8 UAbs. 2 Satz 2: Ein vollständiges,
    materiell konformes ÜLG-Projekt ohne ausdrückliche Genehmigung des ÜLG (`some false`) ist nach
    dem dreisprachigen Wortlaut genehmigungsfähig (`.ja`), nach analoger Lesart gesperrt (`.nein`). -/
theorem art7_abs8_uelg_luecke_divergenz :
    let lage : VerfahrensLageArt7 :=
      { kriterien :=
          { standort := .uelg
            betrifftStrategischenRohstoffOderErsatz := some true
            bedeutenderBeitragVersorgungssicherheit := some true
            technischDurchfuehrbarUndVolumenSchaetzbar := some true
            nachhaltigDurchgefuehrt := some true }
        antragVollstaendig := some true
        ausdruecklicheGenehmigungGastgebiet := some false }
    anerkennungZulaessigArt7 .wortlautKeineUelgGenehmigungspflicht lage = .ja ∧
    anerkennungZulaessigArt7 .analogAusdruecklicheUelgGenehmigung lage = .nein := ⟨rfl, rfl⟩

/-- Art. 7 Abs. 4: Vollständigkeitsprüfung der Kommission binnen `30` Tagen nach Stichtag. -/
def kommissionVollstaendigkeitFristKonformArt7Abs4 (tageNachStichtag : Nat) : Bool :=
  tageNachStichtag ≤ 30

/-- Art. 7 Abs. 9–10: Entscheidungsfrist der Kommission (`90` Tage ab Vollständigkeitsbestätigung;
    ausnahmsweise verlängerbar um höchstens `90` Tage → max. `180` Tage, wenn spätestens `20` Tage
    vor Ablauf der 90-Tage-Frist schriftlich mitgeteilt). -/
def kommissionBeschlussFristKonformArt7 (tageAbVollstaendigkeit : Nat)
    (ausnahmeVerlaengerung : Bool) (tageVorFristablaufMitgeteilt : Nat) : Bool :=
  if !ausnahmeVerlaengerung then
    tageAbVollstaendigkeit ≤ 90
  else
    tageVorFristablaufMitgeteilt ≥ 20 && tageAbVollstaendigkeit ≤ 180

theorem art7_abs4_grenzen :
    kommissionVollstaendigkeitFristKonformArt7Abs4 30 = true ∧
    kommissionVollstaendigkeitFristKonformArt7Abs4 31 = false := ⟨rfl, rfl⟩

theorem art7_abs9_10_grenzen :
    kommissionBeschlussFristKonformArt7 90 false 0 = true ∧
    kommissionBeschlussFristKonformArt7 91 false 0 = false ∧
    kommissionBeschlussFristKonformArt7 180 true 20 = true ∧
    kommissionBeschlussFristKonformArt7 181 true 20 = false ∧
    kommissionBeschlussFristKonformArt7 120 true 19 = false := ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Art. 7 Abs. 13: Dreijähriger Bestandsschutz bei Wegfall eines Rohstoffs infolge einer
    Aktualisierung von Anhang I (`jahreSeitAktualisierung ≤ 3`). -/
def bestandsschutzNachAnhangIAktualisierungArt7Abs13 (alleinWegenAnhangIAktualisierung : Bool)
    (jahreSeitAktualisierung : Nat) : Bool :=
  alleinWegenAnhangIAktualisierung && jahreSeitAktualisierung ≤ 3

theorem art7_abs13_grenzen :
    bestandsschutzNachAnhangIAktualisierungArt7Abs13 true 3 = true ∧
    bestandsschutzNachAnhangIAktualisierungArt7Abs13 true 4 = false := ⟨rfl, rfl⟩

/-- Art. 8 Abs. 1: Zweijährliche Berichtspflicht des Projektträgers gegenüber der Kommission. -/
def projekttraegerBerichtsZyklusJahreArt8 : Nat := 2

/-! ## Art. 9–12: Zentrale Anlaufstelle, Prioritätsstatus & Genehmigungshöchstfristen -/

/-- Stichtag für Einrichtung oder Benennung der zentralen Anlaufstelle(n) (Art. 9 Abs. 1). -/
def stichtagZentraleAnlaufstelleArt9 : DatumZahl := 20250224

/-- Einschlägiger EU-Umweltrechtsakt mit Ausnahmetatbestand des übergeordneten öffentlichen
    Interesses nach Art. 10 Abs. 2 CRMA. -/
inductive UmweltAusnahmeSchnittstelleArt10 where
  /-- FFH-Richtlinie `RL 92/43/EWG` Art. 6 Abs. 4 (Natura-2000-Abweichung). -/
  | ffhArt6Abs4
  /-- FFH-Richtlinie `RL 92/43/EWG` Art. 16 Abs. 1 Buchst. c (Artenschutz-Abweichung). -/
  | ffhArt16Abs1c
  /-- Wasserrahmenrichtlinie `RL 2000/60/EG` Art. 4 Abs. 7. -/
  | wrrlArt4Abs7
  /-- Vogelschutzrichtlinie `RL 2009/147/EG` Art. 9 Abs. 1 Buchst. a. -/
  | vogelschutzArt9Abs1a
  /-- Gesetzgebungsakte der Union über die Wiederherstellung von Land-, Küsten- und
      Süßwasserökosystemen (Nature Restoration Law). -/
  | oekosystemWiederherstellung
deriving DecidableEq, Repr

/-- Art. 10 Abs. 2: Kann ein anerkanntes strategisches Projekt im Rahmen der genannten
    Umweltrechtsakte als Projekt von übergeordnetem öffentlichem Interesse betrachtet werden?
    * Gilt ausdrücklich **nur** für strategische Projekte **in der Union** (`standort = .union`).
    * Steht zwingend unter dem Vorbehalt, dass **alle** in dem jeweiligen Umweltgesetzgebungsakt
      festgelegten Bedingungen (z. B. Alternativenprüfung, Ausgleichsmaßnahmen) erfüllt sind! -/
def uebergeordnetesOeffentlichesInteresseArt10Abs2
    (alsStrategischesProjektAnerkannt : Option Bool) (standort : ProjektStandort)
    (_schnittstelle : UmweltAusnahmeSchnittstelleArt10)
    (alleBedingungenUmweltaktErfuellt : Option Bool) : Ergebnis :=
  match standort with
  | .union =>
    ergebnisUnd (optionBoolZuErgebnis alsStrategischesProjektAnerkannt)
      (optionBoolZuErgebnis alleBedingungenUmweltaktErfuellt)
  | .drittlandAufstrebendOderEntwicklung | .drittlandSonstiges | .uelg => .nein

theorem uebergeordnetesOeffentlichesInteresseArt10Abs2_monoton
    {a₁ a₂ b₁ b₂ : Option Bool} (st : ProjektStandort) (u : UmweltAusnahmeSchnittstelleArt10)
    (ha : optionBoolInfoLe a₁ a₂) (hb : optionBoolInfoLe b₁ b₂) :
    ergebnisInfoLe (uebergeordnetesOeffentlichesInteresseArt10Abs2 a₁ st u b₁)
      (uebergeordnetesOeffentlichesInteresseArt10Abs2 a₂ st u b₂) := by
  cases st with
  | union =>
    exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton ha) (optionBoolZuErgebnis_monoton hb)
  | drittlandAufstrebendOderEntwicklung | drittlandSonstiges | uelg =>
    exact ergebnisInfoLe_refl .nein

/-- Auch für anerkannte strategische Projekte in der Union entfällt die Prüfung der materiellen
    Voraussetzungen des Umweltrechtsakts nicht (Art. 6 Abs. 3 & Art. 10 Abs. 2 a. E.). -/
theorem art10_abs2_kein_blankoscheck (u : UmweltAusnahmeSchnittstelleArt10) :
    uebergeordnetesOeffentlichesInteresseArt10Abs2 (some true) .union u (some false) = .nein ∧
    uebergeordnetesOeffentlichesInteresseArt10Abs2 (some true) .union u none = .offen ∧
    uebergeordnetesOeffentlichesInteresseArt10Abs2 (some true) .union u (some true) = .ja :=
  ⟨rfl, rfl, rfl⟩

/-- Verfahrenskategorie nach Art. 11 Abs. 1 (Neuverfahren) vs. Art. 11 Abs. 2 (vor Anerkennung
    bereits eingeleitetes Verfahren oder Verlängerung einer bestehenden Genehmigung). -/
inductive GenehmigungsKategorieArt11 where
  /-- Art. 11 Abs. 1: Reguläres Genehmigungsverfahren (`27` Monate Gewinnung / `15` Monate
      Verarbeitung oder Recycling). -/
  | neuverfahrenArt11Abs1
  /-- Art. 11 Abs. 2: Bereits vor Anerkennung laufendes Verfahren oder Verlängerung bestehender
      Genehmigung (`24` Monate Gewinnung / `12` Monate Verarbeitung oder Recycling). -/
  | laufendOderVerlaengerungArt11Abs2
deriving DecidableEq, Repr

/-- Grund-Höchstfrist des Genehmigungsverfahrens in Monaten (Art. 11 Abs. 1–2). -/
def genehmigungsGrundfristMonateArt11 : GenehmigungsKategorieArt11 → ProjektStufeArt11 → Nat
  | .neuverfahrenArt11Abs1, .gewinnung => 27
  | .neuverfahrenArt11Abs1, .nurVerarbeitungOderRecycling => 15
  | .laufendOderVerlaengerungArt11Abs2, .gewinnung => 24
  | .laufendOderVerlaengerungArt11Abs2, .nurVerarbeitungOderRecycling => 12

/-- Maximale Ausnahmeverlängerung in Monaten nach Art. 11 Abs. 4 (`6` Monate Gewinnung,
    `3` Monate nur Verarbeitung/Recycling). -/
def genehmigungsMaxVerlaengerungMonateArt11 : ProjektStufeArt11 → Nat
  | .gewinnung => 6
  | .nurVerarbeitungOderRecycling => 3

/-- Sachverhalt zur Prüfung der Höchstdauer des Genehmigungsverfahrens nach Art. 11 Abs. 1–4, 8–9. -/
structure GenehmigungsFristLageArt11 where
  standort : ProjektStandort
  alsStrategischesProjektAnerkannt : Option Bool
  kategorie : GenehmigungsKategorieArt11
  stufe : ProjektStufeArt11
  /-- Anrechenbare Dauer des Genehmigungsverfahrens (nach Abzug gehemmter UVP-Vorlagezeiträume
      gemäß Art. 11 Abs. 3, 8 und 9). -/
  anrechenbareDauer : MonatsDauer
  /-- Wurde eine Ausnahmeverlängerung nach Art. 11 Abs. 4 vor Fristablauf im Einzelfall
      schriftlich begründet mitgeteilt? (`none` bei unbekanntem Stand). -/
  ausnahmeVerlaengerungWirksam : Option Bool := none
  /-- Im Einzelfall tatsächlich gewährte Verlängerungsdauer in vollen Monaten (höchstens `6` Monate
      bei Gewinnung bzw. `3` Monate bei reiner Verarbeitung oder Recycling gemäß Art. 11 Abs. 4;
      `none` bei unbekannter Dauer). -/
  gewaehrteVerlaengerungMonate : Option Nat := none
deriving DecidableEq, Repr

/-- Informationsordnung auf `GenehmigungsFristLageArt11` (bei fixem Standort, Kategorie, Stufe
    und anrechenbarer Dauer) über Anerkennungsstatus, Verlängerungswirksamkeit und gewährte Monate. -/
def genehmigungsFristLageInfoLe (a b : GenehmigungsFristLageArt11) : Prop :=
  a.standort = b.standort ∧
  a.kategorie = b.kategorie ∧
  a.stufe = b.stufe ∧
  a.anrechenbareDauer = b.anrechenbareDauer ∧
  optionBoolInfoLe a.alsStrategischesProjektAnerkannt b.alsStrategischesProjektAnerkannt ∧
  optionBoolInfoLe a.ausnahmeVerlaengerungWirksam b.ausnahmeVerlaengerungWirksam ∧
  optionNatInfoLe a.gewaehrteVerlaengerungMonate b.gewaehrteVerlaengerungMonate

/-- Art. 11 Abs. 1–4: Ist Art. 11 anwendbar (**strategisches Projekt in der Union**) und die
    konkret geltende Höchstdauer des Genehmigungsverfahrens (inkl. etwaiger wirksam gewährter
    Einzelfallverlängerung bis zur gesetzlichen Obergrenze nach Abs. 4) eingehalten? -/
def genehmigungsFristEingehaltenArt11 (g : GenehmigungsFristLageArt11) : Ergebnis :=
  let anwendbar :=
    ergebnisUnd (boolZuErgebnis (g.standort == .union))
      (optionBoolZuErgebnis g.alsStrategischesProjektAnerkannt)
  let grund := genehmigungsGrundfristMonateArt11 g.kategorie g.stufe
  let maxVerl := genehmigungsMaxVerlaengerungMonateArt11 g.stufe
  let fristPruefung : Ergebnis :=
    if innerhalbMonate g.anrechenbareDauer grund then
      .ja
    else if !innerhalbMonate g.anrechenbareDauer (grund + maxVerl) then
      .nein
    else
      match g.ausnahmeVerlaengerungWirksam, g.gewaehrteVerlaengerungMonate with
      | some false, _ => .nein
      | some true, none => .offen
      | some true, some m =>
        boolZuErgebnis (innerhalbMonate g.anrechenbareDauer (grund + min m maxVerl))
      | none, some m =>
        if !innerhalbMonate g.anrechenbareDauer (grund + min m maxVerl) then .nein else .offen
      | none, none => .offen
  ergebnisUnd anwendbar fristPruefung

theorem genehmigungsFristEingehaltenArt11_monoton {a b : GenehmigungsFristLageArt11}
    (h : genehmigungsFristLageInfoLe a b) :
    ergebnisInfoLe (genehmigungsFristEingehaltenArt11 a) (genehmigungsFristEingehaltenArt11 b) := by
  rcases h with ⟨hst, hkat, hstf, hd, han, hv, hm⟩
  unfold genehmigungsFristEingehaltenArt11
  rw [hst, hkat, hstf, hd]
  apply ergebnisUnd_monoton
  · exact ergebnisUnd_monoton (ergebnisInfoLe_refl _) (optionBoolZuErgebnis_monoton han)
  · split
    · exact ergebnisInfoLe_refl .ja
    · split
      · exact ergebnisInfoLe_refl .nein
      · cases hv with
        | inl hv0 =>
          rw [hv0]
          cases hm with
          | inl hm0 => rw [hm0]; exact Or.inl rfl
          | inr hme =>
            rw [← hme]
            cases a.gewaehrteVerlaengerungMonate with
            | none => exact Or.inl rfl
            | some m =>
              dsimp only
              split
              · rename_i hnot
                cases b.ausnahmeVerlaengerungWirksam with
                | none => simp [hnot, ergebnisInfoLe]
                | some v =>
                  cases v with
                  | false => exact Or.inr rfl
                  | true =>
                    have hf : innerhalbMonate b.anrechenbareDauer
                        (genehmigungsGrundfristMonateArt11 b.kategorie b.stufe +
                          min m (genehmigungsMaxVerlaengerungMonateArt11 b.stufe)) = false := by
                      simpa using hnot
                    simp [hf, boolZuErgebnis, ergebnisInfoLe]
              · exact Or.inl rfl
        | inr hve =>
          rw [← hve]
          cases a.ausnahmeVerlaengerungWirksam with
          | none =>
            cases hm with
            | inl hm0 => rw [hm0]; exact Or.inl rfl
            | inr hme => rw [hme]; exact Or.inr rfl
          | some v =>
            cases v with
            | false => exact Or.inr rfl
            | true =>
              cases hm with
              | inl hm0 => rw [hm0]; exact Or.inl rfl
              | inr hme => rw [hme]; exact Or.inr rfl

-- Beidseitige Grenzbeweise für Art. 11 Abs. 1, 2 und 4 (`27`/`28`, `15`/`16`, `24`/`25`, `12`/`13`, `33`/`34`, `18`/`19`):

theorem art11_abs1_gewinnung_grenze_27_vs_28 :
    genehmigungsFristEingehaltenArt11
      ⟨.union, some true, .neuverfahrenArt11Abs1, .gewinnung, ⟨27, 0⟩, some false, some 0⟩ = .ja ∧
    genehmigungsFristEingehaltenArt11
      ⟨.union, some true, .neuverfahrenArt11Abs1, .gewinnung, ⟨27, 1⟩, some false, some 0⟩ = .nein ∧
    genehmigungsFristEingehaltenArt11
      ⟨.union, some true, .neuverfahrenArt11Abs1, .gewinnung, ⟨28, 0⟩, some false, some 0⟩ = .nein :=
  ⟨rfl, rfl, rfl⟩

theorem art11_abs1_verarbeitung_grenze_15_vs_16 :
    genehmigungsFristEingehaltenArt11
      ⟨.union, some true, .neuverfahrenArt11Abs1, .nurVerarbeitungOderRecycling, ⟨15, 0⟩, some false, some 0⟩ = .ja ∧
    genehmigungsFristEingehaltenArt11
      ⟨.union, some true, .neuverfahrenArt11Abs1, .nurVerarbeitungOderRecycling, ⟨16, 0⟩, some false, some 0⟩ = .nein :=
  ⟨rfl, rfl⟩

theorem art11_abs2_bestand_grenzen :
    genehmigungsFristEingehaltenArt11
      ⟨.union, some true, .laufendOderVerlaengerungArt11Abs2, .gewinnung, ⟨24, 0⟩, some false, some 0⟩ = .ja ∧
    genehmigungsFristEingehaltenArt11
      ⟨.union, some true, .laufendOderVerlaengerungArt11Abs2, .gewinnung, ⟨25, 0⟩, some false, some 0⟩ = .nein ∧
    genehmigungsFristEingehaltenArt11
      ⟨.union, some true, .laufendOderVerlaengerungArt11Abs2, .nurVerarbeitungOderRecycling, ⟨12, 0⟩, some false, some 0⟩ = .ja ∧
    genehmigungsFristEingehaltenArt11
      ⟨.union, some true, .laufendOderVerlaengerungArt11Abs2, .nurVerarbeitungOderRecycling, ⟨13, 0⟩, some false, some 0⟩ = .nein :=
  ⟨rfl, rfl, rfl, rfl⟩

theorem art11_abs4_verlaengerung_grenzen :
    genehmigungsFristEingehaltenArt11
      ⟨.union, some true, .neuverfahrenArt11Abs1, .gewinnung, ⟨33, 0⟩, some true, some 6⟩ = .ja ∧
    genehmigungsFristEingehaltenArt11
      ⟨.union, some true, .neuverfahrenArt11Abs1, .gewinnung, ⟨34, 0⟩, some true, some 6⟩ = .nein ∧
    genehmigungsFristEingehaltenArt11
      ⟨.union, some true, .neuverfahrenArt11Abs1, .nurVerarbeitungOderRecycling, ⟨18, 0⟩, some true, some 3⟩ = .ja ∧
    genehmigungsFristEingehaltenArt11
      ⟨.union, some true, .neuverfahrenArt11Abs1, .nurVerarbeitungOderRecycling, ⟨19, 0⟩, some true, some 3⟩ = .nein :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Gegenproben zu Art. 11 Abs. 1–4: Drittlandsprojekte und nicht anerkannte Vorhaben werden nicht
    von Art. 11 erfasst (`.nein`), offener Anerkennungsstatus ergibt `.offen`, und eine im Einzelfall
    nur teilweise gewährte Verlängerung (`1` Monat) schaltet nicht die volle Höchstverlängerung frei. -/
theorem art11_standort_anerkennung_und_teilverlaengerung :
    genehmigungsFristEingehaltenArt11
      ⟨.drittlandSonstiges, some true, .neuverfahrenArt11Abs1, .gewinnung, ⟨27, 0⟩, some false, some 0⟩ = .nein ∧
    genehmigungsFristEingehaltenArt11
      ⟨.drittlandAufstrebendOderEntwicklung, some true, .neuverfahrenArt11Abs1, .gewinnung, ⟨27, 0⟩, some false, some 0⟩ = .nein ∧
    genehmigungsFristEingehaltenArt11
      ⟨.union, some false, .neuverfahrenArt11Abs1, .gewinnung, ⟨27, 0⟩, some false, some 0⟩ = .nein ∧
    genehmigungsFristEingehaltenArt11
      ⟨.union, none, .neuverfahrenArt11Abs1, .gewinnung, ⟨27, 0⟩, some false, some 0⟩ = .offen ∧
    genehmigungsFristEingehaltenArt11
      ⟨.union, some true, .neuverfahrenArt11Abs1, .gewinnung, ⟨28, 0⟩, some true, some 1⟩ = .ja ∧
    genehmigungsFristEingehaltenArt11
      ⟨.union, some true, .neuverfahrenArt11Abs1, .gewinnung, ⟨29, 0⟩, some true, some 1⟩ = .nein ∧
    genehmigungsFristEingehaltenArt11
      ⟨.union, some true, .neuverfahrenArt11Abs1, .gewinnung, ⟨29, 0⟩, some true, none⟩ = .offen :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Art. 11 Abs. 6: Vollständigkeitsprüfung binnen `45` Tagen ab Antragseingang. -/
def vollstaendigkeitsPruefungKonformArt11Abs6 (tageBisBescheid : Nat) : Bool :=
  tageBisBescheid ≤ 45

/-- Art. 11 Abs. 5: UVP-Vorprüfung (Screening) binnen `30` Tagen. -/
def uvpScreeningFristKonformArt11Abs5 (tage : Nat) : Bool :=
  tage ≤ 30

/-- Art. 12 Abs. 1: UVP-Scoping-Stellungnahme der zentralen Anlaufstelle binnen `45` Tagen. -/
def uvpScopingStellungnahmeKonformArt12Abs1 (tage : Nat) : Bool :=
  tage ≤ 45

/-- Art. 12 Abs. 3–4: Begründete UVP-Schlussfolgerung binnen `90` Tagen (Ausnahme `+ 20` Tage →
    max. `110` Tage). -/
def uvpSchlussfolgerungFristKonformArt12 (tage : Nat) (ausnahmeVerlaengerung : Bool) : Bool :=
  if ausnahmeVerlaengerung then tage ≤ 110 else tage ≤ 90

/-- Art. 12 Abs. 5: Konsultation der Öffentlichkeit/Behörden mindestens `30` Tage und höchstens
    `85` Tage (im Ausnahmefall verlängerbar um `40` Tage → höchstens `125` Tage). -/
def oeffentlichkeitsKonsultationKonformArt12Abs5 (tage : Nat) (ausnahmeVerlaengerung : Bool) : Bool :=
  tage ≥ 30 && (if ausnahmeVerlaengerung then tage ≤ 125 else tage ≤ 85)

theorem art11_12_verfahrensfristen_grenzen :
    vollstaendigkeitsPruefungKonformArt11Abs6 45 = true ∧
    vollstaendigkeitsPruefungKonformArt11Abs6 46 = false ∧
    uvpScreeningFristKonformArt11Abs5 30 = true ∧
    uvpScreeningFristKonformArt11Abs5 31 = false ∧
    uvpSchlussfolgerungFristKonformArt12 90 false = true ∧
    uvpSchlussfolgerungFristKonformArt12 91 false = false ∧
    uvpSchlussfolgerungFristKonformArt12 110 true = true ∧
    uvpSchlussfolgerungFristKonformArt12 111 true = false ∧
    oeffentlichkeitsKonsultationKonformArt12Abs5 29 false = false ∧
    oeffentlichkeitsKonsultationKonformArt12Abs5 30 false = true ∧
    oeffentlichkeitsKonsultationKonformArt12Abs5 85 false = true ∧
    oeffentlichkeitsKonsultationKonformArt12Abs5 86 false = false ∧
    oeffentlichkeitsKonsultationKonformArt12Abs5 125 true = true ∧
    oeffentlichkeitsKonsultationKonformArt12Abs5 126 true = false := by
  decide

end EuLawLean.CRMA
