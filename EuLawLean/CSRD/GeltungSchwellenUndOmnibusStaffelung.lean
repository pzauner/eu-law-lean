import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# CSRD / Bilanzrichtlinie-Nachhaltigkeitsberichterstattung: Anwendungsbereich, Größenklassen, Omnibus-I-Schwellen, Wertschöpfungsketten-Obergrenze und Art.-5-Staffelung (RL 2013/34/EU i. d. F. RL (EU) 2022/2464, RL (EU) 2025/794 und RL (EU) 2026/470)

Rechtsakte und Fassungen:
* **Konsolidierte geltende Bilanzrichtlinie:** Richtlinie 2013/34/EU des Europäischen Parlaments
  und des Rates vom 26. Juni 2013 in der konsolidierten (nicht amtlichen) Fassung vom **18. 3. 2026**
  (`02013L0034-20260318`), die u. a. die Delegierte Richtlinie (EU) 2023/2775 (Schwellenwertanpassung
  Art. 3), die CSRD `RL (EU) 2022/2464` und Omnibus I `RL (EU) 2026/470` einarbeitet.
* **Konsolidierte CSRD (Übergangs- und Überprüfungsrecht):** Richtlinie (EU) 2022/2464 in der
  konsolidierten (nicht amtlichen) Fassung vom **18. 3. 2026** (`02022L2464-20260318`), insbesondere
  Art. 5 (gestaffelte Anwendung & Welle-1-Opt-out) und Art. 6 (Überprüfungsberichte 2029/2031).
* **Ursprüngliche CSRD-Amtsblattfassung:** `32022L2464` (ABl. L 322 vom 16. 12. 2022, S. 15;
  Inkrafttreten am 5. 1. 2023 gemäß Art. 7) — Baseline vor Stop-the-Clock und Omnibus I.
* **Stop-the-Clock-Richtlinie:** `32025L0794` (RL (EU) 2025/794 vom 14. April 2025, ABl. L,
  2025/794 vom 16. 4. 2025; Inkrafttreten am 17. 4. 2025 gemäß Art. 4) — Zweijahresaufschub für
  Wellen 2 und 3 in Art. 5 Abs. 2 CSRD.
* **Omnibus-I-Richtlinie:** `32026L0470` (RL (EU) 2026/470 vom 24. Februar 2026, ABl. L, 2026/470
  vom 26. 2. 2026; Inkrafttreten am 18. 3. 2026 gemäß Art. 6; Umsetzung Art. 1–3 bis 19. 3. 2027).

Sprachfassungs- und Primärtextprüfung (`DE` / `EN` / `FR`, Stand Dezember 2026):
* **DE- vs. EN/FR-Bezugsjahr-Divergenz in Omnibus I (`32026L0470`):** In Art. 1 Abs. 3, Art. 19
  Abs. 1 UAbs. 4, Art. 19a Abs. 1 UAbs. 1 RL 2013/34/EU sowie Art. 5 Abs. 2 UAbs. 1 Buchst. b
  Ziff. i und Art. 6 Abs. 1 Buchst. c CSRD schreibt die deutsche Fassung „während des
  **vorangegangenen** Geschäftsjahres“, während sowohl **EN** („during **the** financial year“)
  als auch **FR** („au cours de **l'exercice**“) — und selbst DE in Art. 29a Abs. 1 UAbs. 1
  („während Geschäftsjahres“, ohne Artikel!), Art. 5 Abs. 2 UAbs. 1 Buchst. b Ziff. ii, Art. 5
  Abs. 2 UAbs. 3 Buchst. b Ziff. i–ii, Art. 5 Abs. 2 UAbs. 4 sowie ErwG 7, 11, 30, 32 — auf das
  **laufende** Geschäftsjahr abstellen. Beide Lesarten werden nebeneinander über
  `LesartBezugsjahrOmnibusI` modelliert.
* **Wegfall der Zwei-Jahres-Kontinuitätsregel für Art. 19a / 29a nach Omnibus I:** Art. 3 Abs. 10
  RL 2013/34/EU erfasst im Wortlaut aller Sprachfassungen ausschließlich die „in den Absätzen 1
  bis 7 genannten Größenmerkmale“ (Kleinst-, Klein-, Mittel- und Großkategorien). Omnibus I entkoppelte
  Art. 19a / 29a von „große Unternehmen“/„große Gruppen“, erweiterte zwar Art. 3 Abs. 13
  (Inflationsanpassung) um Art. 19a, 29a und 40a, nicht jedoch Art. 3 Abs. 10 — während Art. 40a
  Abs. 1 UAbs. 5 (Drittland) die Zwei-Jahres-Regel ausdrücklich behält.
* **Interne Wertschöpfungsketten-Bezugsjahr-Asymmetrie (`DE`/`EN`/`FR` einheitlich):** Art. 19a
  Abs. 3 UAbs. 2 Buchst. b Ziff. i, Art. 29a Abs. 3, Art. 29ca Abs. 1 und Art. 34 Abs. 2a knüpfen
  für die 1 000-Beschäftigten-Schutzgrenze einheitlich an das **vorangegangene** Geschäftsjahr an,
  während Art. 29b Abs. 4 UAbs. 1 in allen drei Sprachfassungen auf das **laufende** Geschäftsjahr
  abstellt.
* **De-Morgan-Verengung in Art. 6 Abs. 1 Buchst. c CSRD (`DE`/`EN`/`FR` einheitlich):** Die
  Überprüfungsklausel 2031 nennt „große Unternehmen, bei denen … die Grenze **weder** von
  450 000 000 EUR … **noch** von … 1 000 Beschäftigten überschritten wird“ (`U ≤ 450 Mio. ∧ B ≤ 1 000`),
  während das tatsächliche Komplement von Art. 19a Abs. 1 (`¬(U > 450 Mio. ∧ B > 1 000)`) auch die
  gemischten Quadranten (`U > 450 Mio. ∧ B ≤ 1 000` sowie `U ≤ 450 Mio. ∧ B > 1 000`) umfasst
  (durch „insbesondere“ allerdings nicht abschließend).

Modelliert:
* Größenkategorien nach Art. 3 Abs. 1–7 RL 2013/34/EU (nach RL (EU) 2023/2775) samt
  Zwei-Geschäftsjahres-Kontinuitätsregel (Art. 3 Abs. 10) und mitgliedstaatlicher Anhebungsoption
  für kleine Unternehmen (Art. 3 Abs. 2 UAbs. 2).
* Drei Rechtsfassungen (`FassungCSRD`: `.erstfassung2022`, `.stopTheClock2025`, `.omnibusI2026`).
* Einzel- und Konzern-Nachhaltigkeitsberichtspflicht (Art. 19a Abs. 1, Art. 29a Abs. 1) inkl.
  Rechtsform- und Sektorbereich (Art. 1 Abs. 1, 3, 4: EFSF, OGAW/AIF-Finanzprodukte, CRR/Solvency-II)
  sowie Beteiligungsgesellschafts-Wahlrecht nach Art. 29a Abs. 7a.
* Zeitliche Staffelung nach Art. 5 Abs. 2 CSRD (Wellen 1–4) einschließlich Stop-the-Clock-Aufschub,
  Omnibus-I-Streichung der Welle 3, Begrenzung der Welle 1 auf 2024–2026 und mitgliedstaatlichem
  Welle-1-Opt-out für 2025–2026 (Art. 5 Abs. 2 UAbs. 4).
* Drittlandsberichterstattung nach Art. 40a Abs. 1 (Erstfassung vs. Omnibus I: `> 150 Mio.` /
  `> 40 Mio.` vs. `> 450 Mio.` in 2 aufeinanderfolgenden Geschäftsjahren / `> 200 Mio.` Tochter oder
  Zweigniederlassung + Drittlands-Beteiligungsgesellschafts-Opt-out).
* Wertschöpfungsketten-Obergrenze und geschützte Unternehmen (`≤ 1 000` Beschäftigte) nach
  Art. 19a Abs. 3 / Art. 29a Abs. 3 (Selbsterklärung, Bösgläubigkeitsschranke, Verweigerungsrecht,
  Vertragsnichtigkeit, Hinweispflicht, Erfüllungsfiktion, Vorbehalt für Sorgfaltspflichten).

Nicht modelliert:
* Einzelne nationale Rechtsformlisten der Anhänge I und II RL 2013/34/EU sowie nationale
  Umrechnungskurse und ±5-%-Rundungsregeln für Nicht-Euro-Mitgliedstaaten (Art. 3 Abs. 9).
* Konzernrechnungslegungs-Konsolidierungskreis nach Art. 22–24 RL 2013/34/EU (einschl. +20-%-
  Brutto-Wahlrecht Art. 3 Abs. 8) und arbeitsrechtliche Detailberechnung der durchschnittlichen
  Beschäftigtenzahl: die berechneten Kennzahlen werden als `Option Nat` übergeben.
* Offene Tatsachen, nationale Wahlrechte und unbestimmte Wertungen werden ehrlich als
  `Option Bool` / `Option Nat` übergeben und liefern bei `none` stets `Ergebnis.offen`.
-/

namespace EuLawLean.CSRD

open EuLawLean

/-- Kalenderdatum im ISO-Format `JJJJMMTT` (z. B. `20270101` = 1. Januar 2027). -/
abbrev DatumZahl := Nat

/-! ## Rechtsakte (`sources/manifest.json`) -/

/-- Bilanzrichtlinie 2013/34/EU in der konsolidierten Fassung vom 18. 3. 2026 (nach Omnibus I). -/
def bilanzRLKonsolidiert : Rechtsakt where
  celex := "02013L0034-20260318"
  kurz := "RL 2013/34/EU (kons. 2026)"
  titel := "Richtlinie 2013/34/EU über den Jahresabschluss, den konsolidierten Abschluss und damit verbundene Berichte"
  fassung := "konsolidierte (nicht amtliche) Fassung vom 18. 3. 2026 (einschl. RL (EU) 2022/2464, RL (EU) 2023/2775 und RL (EU) 2026/470)"

/-- CSRD RL (EU) 2022/2464 in der konsolidierten Fassung vom 18. 3. 2026 (nach Stop-the-Clock & Omnibus I). -/
def csrdKonsolidiert : Rechtsakt where
  celex := "02022L2464-20260318"
  kurz := "CSRD (kons. 2026)"
  titel := "Richtlinie (EU) 2022/2464 hinsichtlich der Nachhaltigkeitsberichterstattung von Unternehmen"
  fassung := "konsolidierte (nicht amtliche) Fassung vom 18. 3. 2026 (nach RL (EU) 2025/794 und RL (EU) 2026/470)"

/-- CSRD RL (EU) 2022/2464 in der ursprünglichen Amtsblattfassung vom 16. 12. 2022. -/
def csrdErstfassung : Rechtsakt where
  celex := "32022L2464"
  kurz := "CSRD (2022)"
  titel := "Richtlinie (EU) 2022/2464 hinsichtlich der Nachhaltigkeitsberichterstattung von Unternehmen"
  fassung := "Amtsblatt-Erstfassung ABl. L 322 vom 16. 12. 2022, S. 15"

/-- Stop-the-Clock-Richtlinie (EU) 2025/794. -/
def stopTheClockRL : Rechtsakt where
  celex := "32025L0794"
  kurz := "Stop-the-Clock-RL"
  titel := "Richtlinie (EU) 2025/794 zur Änderung der Richtlinie (EU) 2022/2464 und (EU) 2024/1760 bezüglich der Daten"
  fassung := "Amtsblattfassung ABl. L, 2025/794 vom 16. 4. 2025"

/-- Omnibus-I-Richtlinie (EU) 2026/470. -/
def omnibusIRL : Rechtsakt where
  celex := "32026L0470"
  kurz := "Omnibus-I-RL"
  titel := "Richtlinie (EU) 2026/470 zur Änderung der Richtlinien 2006/43/EG, 2013/34/EU, (EU) 2022/2464 und (EU) 2024/1760"
  fassung := "Amtsblattfassung ABl. L, 2026/470 vom 26. 2. 2026"

/-! ## Dreiwertige Kleene-Logik und Informationsordnung -/

/-- Dreiwertige Konjunktion: `.nein` dominiert, `.ja` nur bei beidseitigem `.ja`, sonst `.offen`. -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion: `.ja` dominiert, `.nein` nur bei beidseitigem `.nein`, sonst `.offen`. -/
def ergebnisOder : Ergebnis → Ergebnis → Ergebnis
  | .ja, _ => .ja
  | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation: vertauscht `.ja` und `.nein`, erhält `.offen`. -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Umwandlung eines geklärten Wahrheitswerts in `Ergebnis`. -/
def vonBool (b : Bool) : Ergebnis :=
  if b then .ja else .nein

/-- Ehrliche Konvertierung `Option Bool → Ergebnis` (`none` → `.offen`). -/
def optionBoolZuErgebnis : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Negierte Konvertierung `Option Bool → Ergebnis` (`none` → `.offen`). -/
def optionBoolNichtZuErgebnis : Option Bool → Ergebnis
  | some true => .nein
  | some false => .ja
  | none => .offen

/-- Dreiwertige strenge Überschreitungsprüfung (`wert > schwelle`; `none` → `.offen`). -/
def optionGroesserAls (wert : Option Nat) (schwelle : Nat) : Ergebnis :=
  match wert with
  | none => .offen
  | some w => vonBool (w > schwelle)

/-- Dreiwertige Nicht-Überschreitungsprüfung (`wert ≤ schwelle`; `none` → `.offen`). -/
def optionKleinerGleich (wert : Option Nat) (schwelle : Nat) : Ergebnis :=
  match wert with
  | none => .offen
  | some w => vonBool (w ≤ schwelle)

/-- Dreiwertige Informationsordnung auf `Ergebnis`: `.offen` kann verfeinert werden,
    `.ja` und `.nein` bleiben stabil. -/
def verfeinert (alt neu : Ergebnis) : Prop :=
  alt = .offen ∨ alt = neu

/-- Informationsordnung auf optionalen Eingaben: `none` kann zu jedem `some x` verfeinert werden. -/
def optionVerfeinert {α : Type} (alt neu : Option α) : Prop :=
  alt = none ∨ alt = neu

theorem verfeinert_refl (x : Ergebnis) : verfeinert x x :=
  Or.inr rfl

theorem optionVerfeinert_refl {α : Type} (x : Option α) : optionVerfeinert x x :=
  Or.inr rfl

theorem verfeinert_trans {a b c : Ergebnis} (hab : verfeinert a b) (hbc : verfeinert b c) :
    verfeinert a c := by
  rcases hab with rfl | rfl
  · exact Or.inl rfl
  · exact hbc

theorem ergebnisUnd_eq_ja (a b : Ergebnis) :
    ergebnisUnd a b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> decide

theorem ergebnisOder_eq_ja (a b : Ergebnis) :
    ergebnisOder a b = .ja ↔ a = .ja ∨ b = .ja := by
  cases a <;> cases b <;> decide

theorem ergebnisUnd_monoton {a₁ a₂ b₁ b₂ : Ergebnis}
    (ha : verfeinert a₁ a₂) (hb : verfeinert b₁ b₂) :
    verfeinert (ergebnisUnd a₁ b₁) (ergebnisUnd a₂ b₂) := by
  cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;> simp_all [verfeinert, ergebnisUnd]

theorem ergebnisOder_monoton {a₁ a₂ b₁ b₂ : Ergebnis}
    (ha : verfeinert a₁ a₂) (hb : verfeinert b₁ b₂) :
    verfeinert (ergebnisOder a₁ b₁) (ergebnisOder a₂ b₂) := by
  cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;> simp_all [verfeinert, ergebnisOder]

theorem ergebnisNicht_monoton {a₁ a₂ : Ergebnis} (ha : verfeinert a₁ a₂) :
    verfeinert (ergebnisNicht a₁) (ergebnisNicht a₂) := by
  cases a₁ <;> cases a₂ <;> simp_all [verfeinert, ergebnisNicht]

theorem optionBoolZuErgebnis_monoton {a b : Option Bool} (h : optionVerfeinert a b) :
    verfeinert (optionBoolZuErgebnis a) (optionBoolZuErgebnis b) := by
  rcases h with rfl | rfl
  · exact Or.inl rfl
  · exact verfeinert_refl _

theorem optionBoolNichtZuErgebnis_monoton {a b : Option Bool} (h : optionVerfeinert a b) :
    verfeinert (optionBoolNichtZuErgebnis a) (optionBoolNichtZuErgebnis b) := by
  rcases h with rfl | rfl
  · exact Or.inl rfl
  · exact verfeinert_refl _

theorem optionGroesserAls_monoton {a b : Option Nat} (h : optionVerfeinert a b) (s : Nat) :
    verfeinert (optionGroesserAls a s) (optionGroesserAls b s) := by
  rcases h with rfl | rfl
  · exact Or.inl rfl
  · exact verfeinert_refl _

theorem optionKleinerGleich_monoton {a b : Option Nat} (h : optionVerfeinert a b) (s : Nat) :
    verfeinert (optionKleinerGleich a s) (optionKleinerGleich b s) := by
  rcases h with rfl | rfl
  · exact Or.inl rfl
  · exact verfeinert_refl _

/-- Dreiwertige „mindestens zwei von drei“-Prüfung (für Art. 3 Abs. 1–7 RL 2013/34/EU). -/
def mindestensZweiVonDrei (a b c : Ergebnis) : Ergebnis :=
  ergebnisOder (ergebnisUnd a b) (ergebnisOder (ergebnisUnd a c) (ergebnisUnd b c))

theorem mindestensZweiVonDrei_monoton {a₁ a₂ b₁ b₂ c₁ c₂ : Ergebnis}
    (ha : verfeinert a₁ a₂) (hb : verfeinert b₁ b₂) (hc : verfeinert c₁ c₂) :
    verfeinert (mindestensZweiVonDrei a₁ b₁ c₁) (mindestensZweiVonDrei a₂ b₂ c₂) :=
  ergebnisOder_monoton (ergebnisUnd_monoton ha hb)
    (ergebnisOder_monoton (ergebnisUnd_monoton ha hc) (ergebnisUnd_monoton hb hc))

/-! ## Wörtliche Zitate (`02013L0034-20260318`, `02022L2464-20260318`, `32022L2464`, `32025L0794`, `32026L0470`) -/

def zitat_art1_3_kons : Zitat := zitat "02013L0034-20260318" "Art. 1 Abs. 3"
  "Die in den Artikeln 19a, 29a, 29d, 30 und 33, Artikel 34 Absatz 1 Unterabsatz 2 Buchstabe aa, \
  Artikel 34 Absätze 2 und 3 sowie Artikel 51 der vorliegenden Richtlinie vorgeschriebenen \
  Koordinierungsmaßnahmen gelten unabhängig von der jeweiligen Rechtsform auch für die Rechts- \
  und Verwaltungsvorschriften der Mitgliedstaaten für folgende Unternehmen, sofern es sich um \
  Unternehmen handelt, bei denen am Bilanzstichtag die Grenze sowohl von 450 000 000 EUR \
  Nettoumsatzerlösen als auch von durchschnittlich 1 000 Beschäftigten während des vorangegangenen \
  Geschäftsjahres überschritten wird:"

def zitat_art1_4_kons : Zitat := zitat "02013L0034-20260318" "Art. 1 Abs. 4"
  "Die in den Artikeln 19a, 29a und 29d vorgeschriebenen Koordinierungsmaßnahmen gelten weder für \
  die durch den EFSF-Rahmenvertrag eingerichtete Europäische Finanzstabilisierungsfazilität (EFSF) \
  noch für die in Artikel 2 Nummer 12 Buchstaben b und f der Verordnung (EU) 2019/2088 des \
  Europäischen Parlaments und des Rates"

def zitat_art2_15_beteiligungsgesellschaft : Zitat := zitat "02013L0034-20260318" "Art. 2 Nr. 15"
  "„Beteiligungsgesellschaft“ Unternehmen, deren einziger Zweck darin besteht, Beteiligungen an \
  anderen Unternehmen zu erwerben sowie die Verwaltung und Verwertung dieser Beteiligungen \
  wahrzunehmen, ohne dass sie unmittelbar oder mittelbar in die Verwaltung dieser Unternehmen \
  eingreifen, unbeschadet der Rechte, die ihnen in ihrer Eigenschaft als Aktionäre oder \
  Gesellschafter zustehen."

def zitat_art3_1_bis_4_kons : Zitat := zitat "02013L0034-20260318" "Art. 3 Abs. 1–4"
  "Große Unternehmen sind Unternehmen, die am Bilanzstichtag mindestens zwei der drei folgenden \
  Größenmerkmale überschreiten: a) Bilanzsumme: 25 000 000 EUR; b) Nettoumsatzerlöse: \
  50 000 000 EUR; c) durchschnittliche Zahl der während des Geschäftsjahres Beschäftigten: 250."

def zitat_art3_10_kons : Zitat := zitat "02013L0034-20260318" "Art. 3 Abs. 10"
  "Überschreitet ein Unternehmen oder eine Gruppe zum Bilanzstichtag die Grenzen von zwei der drei \
  in den Absätzen 1 bis 7 genannten Größenmerkmale oder überschreitet es diese nicht mehr, so \
  wirken sich diese Umstände auf die Anwendung der in dieser Richtlinie vorgesehenen Ausnahmen nur \
  dann aus, wenn sie während zwei aufeinanderfolgenden Geschäftsjahren fortbestanden haben."

def zitat_art3_13_kons : Zitat := zitat "02013L0034-20260318" "Art. 3 Abs. 13"
  "Um eine inflationsbedingte Bereinigung vorzunehmen, überprüft die Kommission mindestens alle \
  fünf Jahre die in den folgenden Bestimmungen genannten Schwellenwerte unter Berücksichtigung der \
  im Amtsblatt der Europäischen Union veröffentlichten Inflationsmaßnahmen und ändert sie \
  gegebenenfalls mittels delegierter Rechtsakte im Einklang mit Artikel 49: a) Absätze 1 bis 7 \
  dieses Artikels, b) Artikel 19 Absatz 1 Unterabsatz 4, Artikel 19a Absatz 1 Unterabsatz 1 und \
  Artikel 29a Absatz 1 Unterabsatz 1; und c) Artikel 40a Absatz 1 Unterabsätze 2, 4 und 5."

def zitat_art19a_1_erstfassung : Zitat := zitat "32022L2464" "Art. 1 Nr. 4"
  "Große Unternehmen sowie kleine und mittlere Unternehmen – mit Ausnahme von Kleinstunternehmen –, \
  bei denen es sich um Unternehmen von öffentlichem Interesse im Sinne von Artikel 2 Nummer 1 \
  Buchstabe a handelt, nehmen in den Lagebericht Angaben auf, die für das Verständnis der \
  Auswirkungen der Tätigkeiten des Unternehmens auf Nachhaltigkeitsaspekte sowie das Verständnis \
  der Auswirkungen von Nachhaltigkeitsaspekten auf Geschäftsverlauf, Geschäftsergebnis und Lage \
  des Unternehmens erforderlich sind."

def zitat_art19a_1_omnibusI : Zitat := zitat "02013L0034-20260318" "RL 2013/34/EU Art. 19a Abs. 1"
  "Unternehmen, bei denen am Bilanzstichtag die Grenze sowohl von 450 000 000 EUR \
  Nettoumsatzerlösen als auch von durchschnittlich 1 000 Beschäftigten während des vorangegangenen \
  Geschäftsjahres überschritten wird, nehmen in ihren Lagebericht Angaben auf, die für das \
  Verständnis der Auswirkungen der Tätigkeiten des Unternehmens auf Nachhaltigkeitsaspekte sowie \
  das Verständnis der Auswirkungen von Nachhaltigkeitsaspekten auf Geschäftsverlauf, \
  Geschäftsergebnis und Lage des Unternehmens erforderlich sind."

def zitat_art19a_3_geschuetztes_unternehmen : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 19a Abs. 3"
  "Geschützte Unternehmen haben das Recht, die Bereitstellung von Informationen, die über die in \
  den freiwilligen Standards festgelegten Informationen hinausgehen, abzulehnen, wenn diese \
  Informationen für die Zwecke der Nachhaltigkeitsberichterstattung gemäß dieser Richtlinie \
  angefordert werden."

def zitat_art19a_3_vertragsnichtigkeit : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 19a Abs. 3"
  "Vertragsbestimmungen, die im Widerspruch zu Buchstabe a stehen, sind unwirksam, berühren jedoch \
  nicht die Verbindlichkeit der übrigen Vertragsbestimmungen."

def zitat_art19a_3_sorgfaltspflichten_vorbehalt : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 19a Abs. 3"
  "berührt weder Ersuchen um Informationen zu anderen Zwecken als denen der \
  Nachhaltigkeitsberichterstattung gemäß dieser Richtlinie, einschließlich Ersuchen zur Einhaltung \
  der Unionsvorschriften für Unternehmen zur Durchführung eines Verfahrens zur Erfüllung der \
  Sorgfaltspflichten,"

def zitat_art29a_1_omnibusI : Zitat := zitat "02013L0034-20260318" "RL 2013/34/EU Art. 29a Abs. 1"
  "Mutterunternehmen einer Gruppe, bei der am Bilanzstichtag auf konsolidierter Basis die Grenze \
  sowohl von 450 000 000 EUR Nettoumsatzerlösen als auch von durchschnittlich 1 000 Beschäftigten \
  während Geschäftsjahres überschritten wird, nehmen in ihren konsolidierten Lagebericht Angaben \
  auf, die für das Verständnis der Auswirkungen der Tätigkeiten der Gruppe auf \
  Nachhaltigkeitsaspekte sowie das Verständnis der Auswirkungen von Nachhaltigkeitsaspekten auf \
  Geschäftsverlauf, Geschäftsergebnis und Lage der Gruppe erforderlich sind."

def zitat_art29a_7a_holding : Zitat := zitat "02013L0034-20260318" "RL 2013/34/EU Art. 29a Abs. 7a"
  "Abweichend von Absatz 1 stellen die Mitgliedstaaten sicher, dass Mutterunternehmen, bei denen es \
  sich um Beteiligungsgesellschaften mit Tochterunternehmen handelt, deren Geschäftsmodelle und \
  Tätigkeiten voneinander unabhängig sind, beschließen können, die in Absatz 1 genannten \
  Informationen nicht in ihren konsolidierten Lagebericht aufzunehmen."

def zitat_art40a_1_omnibusI : Zitat := zitat "02013L0034-20260318" "RL 2013/34/EU Art. 40a Abs. 1"
  "Die Unterabsätze 1 und 3 gelten nur für die in diesen Unterabsätzen genannten Tochterunternehmen \
  oder Zweigniederlassungen, wenn das Drittlandsunternehmen auf Gruppenebene oder, falls dies nicht \
  zutrifft, auf Einzelebene in den beiden letzten aufeinanderfolgenden Geschäftsjahren in der Union \
  jeweils Nettoumsatzerlöse erzielt hat, die 450 000 000 EUR überschreiten."

def zitat_art40a_1_tochter_zweigstelle : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 40a Abs. 1"
  "Unterabsatz 1 gilt nur für Tochterunternehmen, bei denen am Bilanzstichtag die Grenze von \
  200 000 000 EUR Nettoumsatzerlösen während des vorangegangenen Geschäftsjahres überschritten wird."

def zitat_art40a_1_holding : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 40a Abs. 1"
  "Handelt es sich bei dem Drittlandsunternehmen um eine Beteiligungsgesellschaft mit \
  Tochterunternehmen, deren Geschäftsmodelle und Tätigkeiten voneinander unabhängig sind, so \
  stellen die Mitgliedstaaten abweichend von den Unterabsätzen 1 und 3 sicher, dass die \
  Tochterunternehmen und Zweigniederlassungen beschließen können, den in den Unterabsätzen 1 und 3 \
  genannten Nachhaltigkeitsbericht nicht zu veröffentlichen und zugänglich zu machen."

def zitat_csrd_art5_2_erstfassung : Zitat := zitat "32022L2464" "Art. 5 Abs. 2"
  "auf am oder nach dem 1. Januar 2025 beginnende Geschäftsjahre i) für große Unternehmen im Sinne \
  von Artikel 3 Absatz 4 der Richtlinie 2013/34/EU, die nicht unter Buchstabe a Ziffer i dieses \
  Unterabsatzes fallen;"

def zitat_stopTheClock_art1 : Zitat := zitat "32025L0794" "Art. 1"
  "Unter Buchstabe b erhält der einleitende Teil folgende Fassung: „auf am oder nach dem \
  1. Januar 2027 beginnende Geschäftsjahre“. ii) Unter Buchstabe c erhält der einleitende Teil \
  folgende Fassung: „auf am oder nach dem 1. Januar 2028 beginnende Geschäftsjahre“."

def zitat_csrd_art5_2_omnibusI_welle1_optout : Zitat := zitat "02022L2464-20260318" "Art. 5 Abs. 2"
  "Abweichend von Unterabsatz 1 Buchstabe a und Unterabsatz 3 Buchstabe a können die \
  Mitgliedstaaten Unternehmen oder Emittenten, bei denen am Bilanzstichtag - gegebenenfalls auf \
  konsolidierter Basis - die Grenze entweder von 450 000 000 EUR Nettoumsatzerlösen oder von \
  durchschnittlich 1 000 Beschäftigten während des Geschäftsjahres nicht überschritten wird, von \
  der Befolgung der Maßnahmen ausnehmen, die erforderlich sind, um Artikel 1 — mit Ausnahme von \
  Nummer 14 — sowie Artikel 2 für die zwischen dem 1. Januar 2025 und dem 31. Dezember 2026 \
  beginnenden Geschäftsjahre nachzukommen."

def zitat_csrd_art6_1_c_omnibusI : Zitat := zitat "02022L2464-20260318" "Art. 6 Abs. 1"
  "eine Bewertung, ob und wie der Anwendungsbereich der durch diese Änderungsrichtlinie geänderten \
  Vorschriften weiter ausgedehnt werden sollte, insbesondere in Bezug auf große Unternehmen, bei \
  denen am Bilanzstichtag die Grenze weder von 450 000 000 EUR Nettoumsatzerlösen noch von \
  durchschnittlich 1 000 Beschäftigten während des vorangegangenen Geschäftsjahres überschritten \
  wird, sowie auf Drittlandsunternehmen, die ohne ein Tochterunternehmen oder eine Zweigniederlassung \
  im Gebiet der Union unmittelbar im Binnenmarkt der Union tätig sind;"

/-! ## Historische Rechtsfassungen und Auslegungslesarten -/

/-- Die drei zeitlichen Rechtsfassungen der CSRD-Nachhaltigkeitsberichterstattung. -/
inductive FassungCSRD where
  /-- Ursprungsfassung `32022L2464` (ABl. L 322 vom 16. 12. 2022; Inkrafttreten 5. 1. 2023). -/
  | erstfassung2022
  /-- Nach Stop-the-Clock `32025L0794` (Inkrafttreten 17. 4. 2025; Aufschub Wellen 2 & 3 um 2 Jahre). -/
  | stopTheClock2025
  /-- Nach Omnibus I `32026L0470` (`02013L0034-20260318` / `02022L2464-20260318`; Inkrafttreten 18. 3. 2026). -/
  | omnibusI2026
deriving DecidableEq, Repr

/-- Auslegungslesart zur belegten **DE- vs. EN/FR-Bezugsjahr-Divergenz** in Omnibus I (`32026L0470`):
    * `laufendesGeschaeftsjahrEnFr`: EN („during the financial year“), FR („au cours de l'exercice“)
      sowie DE in Art. 29a Abs. 1, Art. 5 Abs. 2 UAbs. 1 Buchst. b Ziff. ii, Art. 5 Abs. 2 UAbs. 3–4
      und ErwG 7/11/30/32 → Kennzahlen des laufenden Geschäftsjahres `t`.
    * `vorangegangenesGeschaeftsjahrDe`: DE-Wortlaut in Art. 1 Abs. 3, Art. 19 Abs. 1 UAbs. 4,
      Art. 19a Abs. 1 UAbs. 1 RL 2013/34/EU sowie Art. 5 Abs. 2 UAbs. 1 Buchst. b Ziff. i CSRD →
      Beschäftigtenzahl (bzw. Schwellen) des vorangegangenen Geschäftsjahres `t-1`. -/
inductive LesartBezugsjahrOmnibusI where
  | laufendesGeschaeftsjahrEnFr
  | vorangegangenesGeschaeftsjahrDe
deriving DecidableEq, Repr

/-! ## Größenkategorien nach Art. 3 RL 2013/34/EU (i. d. F. RL (EU) 2023/2775 / `02013L0034-20260318`) -/

/-- Art. 3 Abs. 1: Kleinstunternehmen-Obergrenzen (Bilanzsumme, Nettoumsatzerlöse, Beschäftigte). -/
def schwelleKleinstBilanzEur : Nat := 450_000
def schwelleKleinstUmsatzEur : Nat := 900_000
def schwelleKleinstBeschaeftigte : Nat := 10

/-- Art. 3 Abs. 2 UAbs. 1: Standard-Obergrenzen für kleine Unternehmen. -/
def schwelleKleinBilanzEur : Nat := 5_000_000
def schwelleKleinUmsatzEur : Nat := 10_000_000
def schwelleKleinBeschaeftigte : Nat := 50

/-- Art. 3 Abs. 2 UAbs. 2: Höchstgrenzen der mitgliedstaatlichen Anhebungsoption für kleine Unternehmen. -/
def schwelleKleinMaxBilanzEur : Nat := 7_500_000
def schwelleKleinMaxUmsatzEur : Nat := 15_000_000

/-- Art. 3 Abs. 3–4 / Abs. 6–7: Grenze zwischen mittleren und großen Unternehmen bzw. Gruppen. -/
def schwelleGrossBilanzEur : Nat := 25_000_000
def schwelleGrossUmsatzEur : Nat := 50_000_000
def schwelleGrossBeschaeftigte : Nat := 250

/-- Art. 5 Abs. 2 UAbs. 1 Buchst. a CSRD: Welle-1-PIE-Beschäftigtenschwelle (`> 500`). -/
def schwelleWelle1Beschaeftigte : Nat := 500

/-- Omnibus-I-Schwellenwerte (Art. 1 Abs. 3, Art. 19a Abs. 1, Art. 29a Abs. 1 RL 2013/34/EU). -/
def schwelleOmnibusUmsatzEur : Nat := 450_000_000
def schwelleOmnibusBeschaeftigte : Nat := 1_000

/-- Wertschöpfungsketten-Schutzgrenze (`≤ 1 000` Beschäftigte: Art. 19a Abs. 3, Art. 29a Abs. 3, Art. 29ca). -/
def schwelleGeschuetztesUnternehmen : Nat := 1_000

/-- Drittlands-Schwellenwerte (Art. 40a Abs. 1): Erstfassung vs. Omnibus I. -/
def schwelleArt40aEuUmsatzAltEur : Nat := 150_000_000
def schwelleArt40aZweigstelleAltEur : Nat := 40_000_000
def schwelleArt40aEuUmsatzNeuEur : Nat := 450_000_000
def schwelleArt40aTochterOderZweigstelleNeuEur : Nat := 200_000_000

/-- Unternehmensgrößenkategorien nach Art. 3 Abs. 1–4 RL 2013/34/EU. -/
inductive UnternehmensgroesseArt3 where
  | kleinst
  | klein
  | mittel
  | gross
deriving DecidableEq, Repr

/-- Kennzahlen eines Unternehmens (oder einer Gruppe auf konsolidierter Basis) in einem Geschäftsjahr. -/
structure JahresKennzahlen where
  bilanzsummeEur : Option Nat := none
  nettoumsatzEur : Option Nat := none
  beschaeftigteDurchschnitt : Option Nat := none
deriving DecidableEq, Repr

/-- Informationsordnung auf `JahresKennzahlen`. -/
def jahresKennzahlenVerfeinert (a b : JahresKennzahlen) : Prop :=
  optionVerfeinert a.bilanzsummeEur b.bilanzsummeEur ∧
  optionVerfeinert a.nettoumsatzEur b.nettoumsatzEur ∧
  optionVerfeinert a.beschaeftigteDurchschnitt b.beschaeftigteDurchschnitt

/-- Art. 3 Abs. 1: Überschreitet das Unternehmen mindestens zwei der drei Kleinst-Grenzen *nicht*? -/
def istKleinstImEinzeljahr (k : JahresKennzahlen) : Ergebnis :=
  mindestensZweiVonDrei
    (optionKleinerGleich k.bilanzsummeEur schwelleKleinstBilanzEur)
    (optionKleinerGleich k.nettoumsatzEur schwelleKleinstUmsatzEur)
    (optionKleinerGleich k.beschaeftigteDurchschnitt schwelleKleinstBeschaeftigte)

/-- Art. 3 Abs. 2: Überschreitet das Unternehmen mindestens zwei der drei Klein-Grenzen *nicht*
    (mit optionaler nationaler Anhebung bis `7 500 000 EUR` / `15 000 000 EUR` nach UAbs. 2)?
    Unzulässige nationale Schwellen oberhalb der Richtlinien-Höchstgrenzen führen ehrlich zu `.offen`. -/
def istKleinOderKleinerImEinzeljahr (k : JahresKennzahlen)
    (bilanzGrenzeEur : Nat := schwelleKleinBilanzEur)
    (umsatzGrenzeEur : Nat := schwelleKleinUmsatzEur) : Ergebnis :=
  if bilanzGrenzeEur < schwelleKleinBilanzEur || bilanzGrenzeEur > schwelleKleinMaxBilanzEur ||
     umsatzGrenzeEur < schwelleKleinUmsatzEur || umsatzGrenzeEur > schwelleKleinMaxUmsatzEur then
    .offen
  else
    mindestensZweiVonDrei
      (optionKleinerGleich k.bilanzsummeEur bilanzGrenzeEur)
      (optionKleinerGleich k.nettoumsatzEur umsatzGrenzeEur)
      (optionKleinerGleich k.beschaeftigteDurchschnitt schwelleKleinBeschaeftigte)

/-- Art. 3 Abs. 4 / Abs. 7: Überschreitet das Unternehmen bzw. die Gruppe am Bilanzstichtag
    mindestens zwei der drei Groß-Größenmerkmale (`> 25 Mio.`, `> 50 Mio.`, `> 250`)? -/
def istGrossImEinzeljahr (k : JahresKennzahlen) : Ergebnis :=
  mindestensZweiVonDrei
    (optionGroesserAls k.bilanzsummeEur schwelleGrossBilanzEur)
    (optionGroesserAls k.nettoumsatzEur schwelleGrossUmsatzEur)
    (optionGroesserAls k.beschaeftigteDurchschnitt schwelleGrossBeschaeftigte)

/-- Art. 3 Abs. 10: **Zwei-Geschäftsjahres-Kontinuitätsregel** für die Größenkategorien der
    Absätze 1 bis 7. Ein Wechsel in oder aus dem Status „groß“ (bzw. einer Ausnahme) tritt erst ein,
    wenn die Über- oder Unterschreitung in **zwei aufeinanderfolgenden Geschäftsjahren** fortbestand.
    * `warBisherGross`: Status am Ende des vorletzten Bezugszeitraums (`Option Bool`).
    * `jahrVorher`, `jahrAktuell`: Kennzahlen der beiden aufeinanderfolgenden Geschäftsjahre. -/
def istGrossNachArt3Abs10 (warBisherGross : Option Bool)
    (jahrVorher jahrAktuell : JahresKennzahlen) : Ergebnis :=
  let g1 := istGrossImEinzeljahr jahrVorher
  let g2 := istGrossImEinzeljahr jahrAktuell
  let bisher := optionBoolZuErgebnis warBisherGross
  -- Eintritt: in beiden Jahren groß → `.ja`; Austritt: in beiden Jahren nicht groß → `.nein`;
  -- ansonsten verbleibt es beim bisherigen Status (Art. 3 Abs. 10).
  ergebnisOder
    (ergebnisUnd g1 g2)
    (ergebnisUnd bisher (ergebnisOder g1 g2))

theorem istKleinstImEinzeljahr_monoton {a b : JahresKennzahlen} (h : jahresKennzahlenVerfeinert a b) :
    verfeinert (istKleinstImEinzeljahr a) (istKleinstImEinzeljahr b) :=
  mindestensZweiVonDrei_monoton
    (optionKleinerGleich_monoton h.1 _)
    (optionKleinerGleich_monoton h.2.1 _)
    (optionKleinerGleich_monoton h.2.2 _)

theorem istGrossImEinzeljahr_monoton {a b : JahresKennzahlen} (h : jahresKennzahlenVerfeinert a b) :
    verfeinert (istGrossImEinzeljahr a) (istGrossImEinzeljahr b) :=
  mindestensZweiVonDrei_monoton
    (optionGroesserAls_monoton h.1 _)
    (optionGroesserAls_monoton h.2.1 _)
    (optionGroesserAls_monoton h.2.2 _)

theorem istGrossNachArt3Abs10_monoton {b₁ b₂ : Option Bool}
    {v₁ v₂ a₁ a₂ : JahresKennzahlen}
    (hb : optionVerfeinert b₁ b₂)
    (hv : jahresKennzahlenVerfeinert v₁ v₂)
    (ha : jahresKennzahlenVerfeinert a₁ a₂) :
    verfeinert (istGrossNachArt3Abs10 b₁ v₁ a₁) (istGrossNachArt3Abs10 b₂ v₂ a₂) := by
  have hg1 := istGrossImEinzeljahr_monoton hv
  have hg2 := istGrossImEinzeljahr_monoton ha
  exact ergebnisOder_monoton
    (ergebnisUnd_monoton hg1 hg2)
    (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hb) (ergebnisOder_monoton hg1 hg2))

/-- Beidseitige Grenzbeweise für die Größenmerkmale des Art. 3 Abs. 1, 2 und 4 RL 2013/34/EU. -/
theorem art3_groessen_grenzen :
    -- Kleinstunternehmen: exakt an der Grenze (≤) → `.ja`; bei 2 Merkmalen +1 → `.nein`
    istKleinstImEinzeljahr ⟨some 450_000, some 900_000, some 11⟩ = .ja ∧
    istKleinstImEinzeljahr ⟨some 450_001, some 900_001, some 10⟩ = .nein ∧
    -- Kleine Unternehmen (Standard): exakt an der Grenze → `.ja`; bei 2 Merkmalen +1 → `.nein`
    istKleinOderKleinerImEinzeljahr ⟨some 5_000_000, some 10_000_000, some 51⟩ = .ja ∧
    istKleinOderKleinerImEinzeljahr ⟨some 5_000_001, some 10_000_001, some 50⟩ = .nein ∧
    -- Große Unternehmen: exakt an der Grenze (≤) → `.nein`; ab +1 bei mindestens 2 Merkmalen → `.ja`
    istGrossImEinzeljahr ⟨some 25_000_000, some 50_000_000, some 251⟩ = .nein ∧
    istGrossImEinzeljahr ⟨some 25_000_001, some 50_000_001, some 250⟩ = .ja ∧
    istGrossImEinzeljahr ⟨some 25_000_000, some 50_000_001, some 251⟩ = .ja ∧
    -- Zwei-Jahres-Kontinuität Art. 3 Abs. 10: einmaliges Überschreiten reicht nicht für Eintritt,
    -- einmaliges Unterschreiten reicht nicht für Austritt
    istGrossNachArt3Abs10 (some false)
      ⟨some 25_000_000, some 50_000_000, some 250⟩
      ⟨some 25_000_001, some 50_000_001, some 251⟩ = .nein ∧
    istGrossNachArt3Abs10 (some false)
      ⟨some 25_000_001, some 50_000_001, some 251⟩
      ⟨some 25_000_001, some 50_000_001, some 251⟩ = .ja ∧
    istGrossNachArt3Abs10 (some true)
      ⟨some 25_000_001, some 50_000_001, some 251⟩
      ⟨some 25_000_000, some 50_000_000, some 250⟩ = .ja ∧
    istGrossNachArt3Abs10 (some true)
      ⟨some 25_000_000, some 50_000_000, some 250⟩
      ⟨some 25_000_000, some 50_000_000, some 250⟩ = .nein := by
  decide

/-! ## Rechtsformen, Bereichsausnahmen und Omnibus-I-Schwellen (Art. 1, 19a, 29a) -/

/-- Rechtsform- und Sektorkategorie nach Art. 1 Abs. 1, 3 und 4 RL 2013/34/EU. -/
inductive RechtsformCSRD where
  /-- Kapitalgesellschaft nach Anhang I oder haftungsbeschränkte Personenhandelsgesellschaft nach Anhang II (Art. 1 Abs. 1). -/
  | anhangIOderII
  /-- Versicherungsunternehmen i. S. d. Art. 2 Abs. 1 RL 91/674/EWG unabhängig von der Rechtsform (Art. 1 Abs. 3 Buchst. a). -/
  | versicherungsunternehmenArt1Abs3a
  /-- Kreditinstitut i. S. d. Art. 4 Abs. 1 Nr. 1 CRR unabhängig von der Rechtsform (Art. 1 Abs. 3 Buchst. b). -/
  | kreditinstitutArt1Abs3b
  /-- Europäische Finanzstabilisierungsfazilität (EFSF) — ab Omnibus I ausdrücklich ausgenommen (Art. 1 Abs. 4). -/
  | efsf
  /-- Finanzprodukt i. S. d. Art. 2 Nr. 12 Buchst. b (AIF) oder f (OGAW) SFDR — stets ausgenommen (Art. 1 Abs. 4). -/
  | finanzproduktArt1Abs4OgawAif
  /-- Sonstige Rechtsform außerhalb von Art. 1 Abs. 1 und Abs. 3. -/
  | sonstigeNichtErfasst
deriving DecidableEq, Repr

/-- Ist die Rechtsform grundsätzlich vom Anwendungsbereich der Art. 19a / 29a erfasst
    (einschließlich der EFSF-Ausnahme erst ab Omnibus I und der mitgliedstaatlichen Ausnahmebefugnis
    für CRR-Art.-2-Abs.-5-Institute nach Art. 1 Abs. 3 UAbs. 2)? -/
def rechtsformErfasstArt1 (f : FassungCSRD) (rf : Option RechtsformCSRD)
    (crrArt2Abs5NationalBefreit : Option Bool := none) : Ergebnis :=
  match rf with
  | none => .offen
  | some .anhangIOderII => .ja
  | some .versicherungsunternehmenArt1Abs3a => .ja
  | some .kreditinstitutArt1Abs3b => optionBoolNichtZuErgebnis crrArt2Abs5NationalBefreit
  | some .finanzproduktArt1Abs4OgawAif => .nein
  | some .efsf =>
    match f with
    | .omnibusI2026 => .nein
    | .erstfassung2022 | .stopTheClock2025 => .ja
  | some .sonstigeNichtErfasst => .nein

/-- Prüfung der Omnibus-I-Doppelschwelle (`> 450 000 000 EUR` Nettoumsatz **und** `> 1 000`
    durchschnittliche Beschäftigte) unter expliziter Unterscheidung der DE- vs. EN/FR-Bezugsjahr-Lesart. -/
def erfuelltOmnibusISchwelle (lesart : LesartBezugsjahrOmnibusI)
    (jahrAktuell jahrVorher : JahresKennzahlen) : Ergebnis :=
  let umsatzOk := optionGroesserAls jahrAktuell.nettoumsatzEur schwelleOmnibusUmsatzEur
  let beschaeftigte :=
    match lesart with
    | .laufendesGeschaeftsjahrEnFr => jahrAktuell.beschaeftigteDurchschnitt
    | .vorangegangenesGeschaeftsjahrDe => jahrVorher.beschaeftigteDurchschnitt
  ergebnisUnd umsatzOk (optionGroesserAls beschaeftigte schwelleOmnibusBeschaeftigte)

/-- Sachverhalt zur Prüfung der Einzel-Nachhaltigkeitsberichtspflicht dem Grunde nach (Art. 19a Abs. 1). -/
structure EinzelBerichtFallArt19a where
  rechtsform : Option RechtsformCSRD := none
  crrArt2Abs5NationalBefreit : Option Bool := none
  /-- Unternehmen von öffentlichem Interesse nach Art. 2 Nr. 1 Buchst. a (geregelter Markt in der EU). -/
  istBoersennotiertesPieArt2Nr1a : Option Bool := none
  /-- Bisheriger Art.-3-Abs.-4-Großstatus (nur für die Vor-Omnibus-Fassungen mit Art. 3 Abs. 10 relevant). -/
  warBisherGrossArt3 : Option Bool := none
  jahrVorher : JahresKennzahlen := {}
  jahrAktuell : JahresKennzahlen := {}
deriving DecidableEq, Repr

/-- Informationsordnung auf `EinzelBerichtFallArt19a`. -/
def einzelBerichtFallVerfeinert (a b : EinzelBerichtFallArt19a) : Prop :=
  optionVerfeinert a.rechtsform b.rechtsform ∧
  optionVerfeinert a.crrArt2Abs5NationalBefreit b.crrArt2Abs5NationalBefreit ∧
  optionVerfeinert a.istBoersennotiertesPieArt2Nr1a b.istBoersennotiertesPieArt2Nr1a ∧
  optionVerfeinert a.warBisherGrossArt3 b.warBisherGrossArt3 ∧
  jahresKennzahlenVerfeinert a.jahrVorher b.jahrVorher ∧
  jahresKennzahlenVerfeinert a.jahrAktuell b.jahrAktuell

/-- Art. 19a Abs. 1 RL 2013/34/EU: Einzel-Nachhaltigkeitsberichtspflicht dem Grunde nach
    (ohne Befreiungen nach Abs. 9–10 und ohne zeitliche Staffelung nach Art. 5 CSRD).
    * Vor Omnibus I (`erstfassung2022` / `stopTheClock2025`): großes Unternehmen (Art. 3 Abs. 4
      i. V. m. Zwei-Jahres-Regel Art. 3 Abs. 10) **oder** kapitalmarktorientiertes KMU ohne
      Kleinstunternehmen (Art. 2 Nr. 1 Buchst. a).
    * Nach Omnibus I (`omnibusI2026`): ausschließlich `> 450 000 000 EUR` Nettoumsatzerlöse **und**
      `> 1 000` Beschäftigte (mit expliziter Bezugsjahr-Lesart und **ohne** Art.-3-Abs.-10-Puffer!). -/
def art19aBerichtspflichtigDemGrundeNach (f : FassungCSRD)
    (lesart : LesartBezugsjahrOmnibusI) (fall : EinzelBerichtFallArt19a) : Ergebnis :=
  let rfOk := rechtsformErfasstArt1 f fall.rechtsform fall.crrArt2Abs5NationalBefreit
  let schwellenOk :=
    match f with
    | .erstfassung2022 | .stopTheClock2025 =>
      let gross := istGrossNachArt3Abs10 fall.warBisherGrossArt3 fall.jahrVorher fall.jahrAktuell
      let boersenKmu :=
        ergebnisUnd (optionBoolZuErgebnis fall.istBoersennotiertesPieArt2Nr1a)
          (ergebnisNicht (istKleinstImEinzeljahr fall.jahrAktuell))
      ergebnisOder gross boersenKmu
    | .omnibusI2026 =>
      erfuelltOmnibusISchwelle lesart fall.jahrAktuell fall.jahrVorher
  ergebnisUnd rfOk schwellenOk

/-- Sachverhalt zur Prüfung der konsolidierten Nachhaltigkeitsberichtspflicht dem Grunde nach
    (Art. 29a Abs. 1 und Abs. 7a). -/
structure KonzernBerichtFallArt29a where
  rechtsformMutter : Option RechtsformCSRD := none
  crrArt2Abs5NationalBefreit : Option Bool := none
  istMutterunternehmen : Option Bool := none
  /-- Bisheriger Art.-3-Abs.-7-Großgruppenstatus (nur Vor-Omnibus mit Art. 3 Abs. 10). -/
  warBisherGrosseGruppeArt3 : Option Bool := none
  gruppeVorher : JahresKennzahlen := {}
  gruppeAktuell : JahresKennzahlen := {}
  /-- Art. 29a Abs. 7a (Omnibus I): Ist das Mutterunternehmen eine Beteiligungsgesellschaft
      (Art. 2 Nr. 15)? -/
  istBeteiligungsgesellschaftArt2Nr15 : Option Bool := none
  /-- Art. 29a Abs. 7a (Omnibus I): Sind Geschäftsmodelle und Tätigkeiten der Tochterunternehmen
      voneinander unabhängig? -/
  tochterGeschaeftsmodelleUnabhaengig : Option Bool := none
  /-- Art. 29a Abs. 7a (Omnibus I): Beschließt die Beteiligungsgesellschaft, die Informationen
      nicht in den konsolidierten Lagebericht aufzunehmen? -/
  waehltHoldingBefreiungArt29aAbs7a : Option Bool := none
deriving DecidableEq, Repr

/-- Informationsordnung auf `KonzernBerichtFallArt29a`. -/
def konzernBerichtFallVerfeinert (a b : KonzernBerichtFallArt29a) : Prop :=
  optionVerfeinert a.rechtsformMutter b.rechtsformMutter ∧
  optionVerfeinert a.crrArt2Abs5NationalBefreit b.crrArt2Abs5NationalBefreit ∧
  optionVerfeinert a.istMutterunternehmen b.istMutterunternehmen ∧
  optionVerfeinert a.warBisherGrosseGruppeArt3 b.warBisherGrosseGruppeArt3 ∧
  jahresKennzahlenVerfeinert a.gruppeVorher b.gruppeVorher ∧
  jahresKennzahlenVerfeinert a.gruppeAktuell b.gruppeAktuell ∧
  optionVerfeinert a.istBeteiligungsgesellschaftArt2Nr15 b.istBeteiligungsgesellschaftArt2Nr15 ∧
  optionVerfeinert a.tochterGeschaeftsmodelleUnabhaengig b.tochterGeschaeftsmodelleUnabhaengig ∧
  optionVerfeinert a.waehltHoldingBefreiungArt29aAbs7a b.waehltHoldingBefreiungArt29aAbs7a

/-- Art. 29a Abs. 7a (Omnibus I): Greift die Beteiligungsgesellschafts-Befreiung? -/
def holdingBefreiungGreiftArt29aAbs7a (f : FassungCSRD) (fall : KonzernBerichtFallArt29a) : Ergebnis :=
  match f with
  | .erstfassung2022 | .stopTheClock2025 => .nein
  | .omnibusI2026 =>
    ergebnisUnd (optionBoolZuErgebnis fall.istBeteiligungsgesellschaftArt2Nr15)
      (ergebnisUnd (optionBoolZuErgebnis fall.tochterGeschaeftsmodelleUnabhaengig)
        (optionBoolZuErgebnis fall.waehltHoldingBefreiungArt29aAbs7a))

/-- Art. 29a Abs. 1 und Abs. 7a RL 2013/34/EU: Konsolidierte Nachhaltigkeitsberichtspflicht
    dem Grunde nach (ohne Befreiung für Zwischenmutterunternehmen nach Abs. 8–9). -/
def art29aBerichtspflichtigDemGrundeNach (f : FassungCSRD) (fall : KonzernBerichtFallArt29a) : Ergebnis :=
  let rfOk := rechtsformErfasstArt1 f fall.rechtsformMutter fall.crrArt2Abs5NationalBefreit
  let mutterOk := optionBoolZuErgebnis fall.istMutterunternehmen
  let schwellenOk :=
    match f with
    | .erstfassung2022 | .stopTheClock2025 =>
      istGrossNachArt3Abs10 fall.warBisherGrosseGruppeArt3 fall.gruppeVorher fall.gruppeAktuell
    | .omnibusI2026 =>
      -- In Art. 29a Abs. 1 stellen alle 3 Sprachfassungen (DE, EN, FR) auf das laufende Geschäftsjahr ab.
      erfuelltOmnibusISchwelle .laufendesGeschaeftsjahrEnFr fall.gruppeAktuell fall.gruppeVorher
  let nichtHoldingBefreit := ergebnisNicht (holdingBefreiungGreiftArt29aAbs7a f fall)
  ergebnisUnd rfOk (ergebnisUnd mutterOk (ergebnisUnd schwellenOk nichtHoldingBefreit))

theorem rechtsformErfasstArt1_monoton (f : FassungCSRD)
    {r₁ r₂ : Option RechtsformCSRD} {c₁ c₂ : Option Bool}
    (hr : optionVerfeinert r₁ r₂) (hc : optionVerfeinert c₁ c₂) :
    verfeinert (rechtsformErfasstArt1 f r₁ c₁) (rechtsformErfasstArt1 f r₂ c₂) := by
  rcases hr with rfl | rfl
  · exact Or.inl rfl
  · cases r₁ with
    | none => exact Or.inl rfl
    | some rf =>
      cases rf <;> simp only [rechtsformErfasstArt1]
      · exact verfeinert_refl _
      · exact verfeinert_refl _
      · exact optionBoolNichtZuErgebnis_monoton hc
      · exact verfeinert_refl _
      · exact verfeinert_refl _
      · exact verfeinert_refl _

theorem erfuelltOmnibusISchwelle_monoton (l : LesartBezugsjahrOmnibusI)
    {a₁ a₂ v₁ v₂ : JahresKennzahlen}
    (ha : jahresKennzahlenVerfeinert a₁ a₂) (hv : jahresKennzahlenVerfeinert v₁ v₂) :
    verfeinert (erfuelltOmnibusISchwelle l a₁ v₁) (erfuelltOmnibusISchwelle l a₂ v₂) := by
  cases l
  · exact ergebnisUnd_monoton (optionGroesserAls_monoton ha.2.1 _) (optionGroesserAls_monoton ha.2.2 _)
  · exact ergebnisUnd_monoton (optionGroesserAls_monoton ha.2.1 _) (optionGroesserAls_monoton hv.2.2 _)

theorem art19aBerichtspflichtig_monoton (f : FassungCSRD) (l : LesartBezugsjahrOmnibusI)
    {a b : EinzelBerichtFallArt19a} (h : einzelBerichtFallVerfeinert a b) :
    verfeinert (art19aBerichtspflichtigDemGrundeNach f l a)
      (art19aBerichtspflichtigDemGrundeNach f l b) := by
  rcases h with ⟨hrf, hcrr, hpie, hwar, hv, ha⟩
  unfold art19aBerichtspflichtigDemGrundeNach
  apply ergebnisUnd_monoton (rechtsformErfasstArt1_monoton f hrf hcrr)
  cases f
  · exact ergebnisOder_monoton (istGrossNachArt3Abs10_monoton hwar hv ha)
      (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hpie)
        (ergebnisNicht_monoton (istKleinstImEinzeljahr_monoton ha)))
  · exact ergebnisOder_monoton (istGrossNachArt3Abs10_monoton hwar hv ha)
      (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hpie)
        (ergebnisNicht_monoton (istKleinstImEinzeljahr_monoton ha)))
  · exact erfuelltOmnibusISchwelle_monoton l ha hv

theorem art29aBerichtspflichtig_monoton (f : FassungCSRD)
    {a b : KonzernBerichtFallArt29a} (h : konzernBerichtFallVerfeinert a b) :
    verfeinert (art29aBerichtspflichtigDemGrundeNach f a)
      (art29aBerichtspflichtigDemGrundeNach f b) := by
  rcases h with ⟨hrf, hcrr, hmut, hwar, hv, ha, hbet, hunab, hwaehl⟩
  unfold art29aBerichtspflichtigDemGrundeNach
  apply ergebnisUnd_monoton (rechtsformErfasstArt1_monoton f hrf hcrr)
  apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hmut)
  apply ergebnisUnd_monoton
  · cases f
    · exact istGrossNachArt3Abs10_monoton hwar hv ha
    · exact istGrossNachArt3Abs10_monoton hwar hv ha
    · exact erfuelltOmnibusISchwelle_monoton .laufendesGeschaeftsjahrEnFr ha hv
  · apply ergebnisNicht_monoton
    cases f
    · exact verfeinert_refl .nein
    · exact verfeinert_refl .nein
    · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hbet)
        (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hunab)
          (optionBoolZuErgebnis_monoton hwaehl))

/-! ## Zeitliche Staffelung nach Art. 5 Abs. 2 CSRD (Wellen 1–4, Stop-the-Clock & Welle-1-Opt-out) -/

/-- Stichtage des Art. 5 Abs. 2 CSRD über alle drei Fassungen. -/
def stichtagWelle1Beginn : DatumZahl := 20240101
def stichtagWelle2Alt : DatumZahl := 20250101
def stichtagWelle1OptOutBeginn : DatumZahl := 20250101
def stichtagWelle3Alt : DatumZahl := 20260101
def stichtagWelle1EndeOmnibusI : DatumZahl := 20261231
def stichtagWelle2Neu : DatumZahl := 20270101
def stichtagWelle3StopTheClock : DatumZahl := 20280101
def stichtagWelle4Drittland : DatumZahl := 20280101

/-- Die vier Anwendungswellen des Art. 5 Abs. 2 CSRD. -/
inductive WelleCSRD where
  /-- Welle 1 (Art. 5 Abs. 2 UAbs. 1 Buchst. a): Große PIEs / PIE-Mutterunternehmen `> 500` Beschäftigte. -/
  | welle1PieUeber500
  /-- Welle 2 (Art. 5 Abs. 2 UAbs. 1 Buchst. b): Sonstige große Unternehmen (bzw. ab Omnibus I: `> 450 Mio. & > 1 000`). -/
  | welle2GrosseBzwOmnibus
  /-- Welle 3 (Art. 5 Abs. 2 UAbs. 1 Buchst. c a. F.): Börsennotierte KMU, SNCI, firmeneigene Versicherer — durch Omnibus I gestrichen! -/
  | welle3BoersenKmuUndSnci
  /-- Welle 4 (Art. 5 Abs. 2 UAbs. 2): Drittlandsunternehmen nach Art. 40a (Art. 1 Nr. 14 CSRD). -/
  | welle4DrittlandArt40a
deriving DecidableEq, Repr

/-- Anwendungsbeginn (erstes Geschäftsjahr) nach Art. 5 Abs. 2 CSRD (`none`, wenn die Welle
    in der jeweiligen Rechtsfassung gestrichen ist). -/
def anwendungsbeginnWelleArt5 (f : FassungCSRD) (w : WelleCSRD) : Option DatumZahl :=
  match f, w with
  | _, .welle1PieUeber500 => some stichtagWelle1Beginn
  | .erstfassung2022, .welle2GrosseBzwOmnibus => some stichtagWelle2Alt
  | .stopTheClock2025, .welle2GrosseBzwOmnibus => some stichtagWelle2Neu
  | .omnibusI2026, .welle2GrosseBzwOmnibus => some stichtagWelle2Neu
  | .erstfassung2022, .welle3BoersenKmuUndSnci => some stichtagWelle3Alt
  | .stopTheClock2025, .welle3BoersenKmuUndSnci => some stichtagWelle3StopTheClock
  | .omnibusI2026, .welle3BoersenKmuUndSnci => none
  | _, .welle4DrittlandArt40a => some stichtagWelle4Drittland

/-- Prüft die zeitliche Anwendbarkeit nach Art. 5 Abs. 2 CSRD für ein Geschäftsjahr, das am
    `geschaeftsjahrBeginn` beginnt — einschließlich der **Omnibus-I-Begrenzung der Welle 1**
    auf Geschäftsjahre `20240101 .. 20261231` und des **mitgliedstaatlichen Welle-1-Opt-outs**
    (Art. 5 Abs. 2 UAbs. 4) für `20250101 .. 20261231`, sofern das Unternehmen die neuen
    Omnibus-I-Schwellen (`> 450 Mio. EUR` & `> 1 000`) nicht überschreitet!
    * `erfuelltNeueOmnibusSchwelle`: Ergebnis von `erfuelltOmnibusISchwelle` (für Welle 1 unter Omnibus I).
    * `msNutztWelle1OptOut2025_2026`: Macht der Mitgliedstaat vom Wahlrecht des Art. 5 Abs. 2 UAbs. 4
      Gebrauch (`none` → ehrlich `.offen` für Welle-1-Entlastungskandidaten in 2025–2026)? -/
def zeitlichAnwendbarArt5 (f : FassungCSRD) (w : WelleCSRD) (geschaeftsjahrBeginn : DatumZahl)
    (erfuelltNeueOmnibusSchwelle : Ergebnis := .offen)
    (msNutztWelle1OptOut2025_2026 : Option Bool := none) : Ergebnis :=
  match f, w with
  | .omnibusI2026, .welle1PieUeber500 =>
    if geschaeftsjahrBeginn < stichtagWelle1Beginn then .nein
    else if geschaeftsjahrBeginn < stichtagWelle1OptOutBeginn then .ja
    else if geschaeftsjahrBeginn ≤ stichtagWelle1EndeOmnibusI then
      -- 2025–2026: Unternehmen oberhalb der neuen Omnibus-Schwelle bleiben zwingend pflichtig (`.ja`);
      -- Unternehmen unterhalb der neuen Schwelle können vom MS befreit werden (`.nein` bei Opt-out, `.ja` ohne Opt-out, `.offen` bei `none`).
      ergebnisOder erfuelltNeueOmnibusSchwelle
        (optionBoolNichtZuErgebnis msNutztWelle1OptOut2025_2026)
    else
      -- Ab 1. 1. 2027 greift ausschließlich Buchst. b (neue Omnibus-I-Schwelle)!
      erfuelltNeueOmnibusSchwelle
  | _, _ =>
    match anwendungsbeginnWelleArt5 f w with
    | none => .nein
    | some start => vonBool (geschaeftsjahrBeginn ≥ start)

theorem zeitlichAnwendbarArt5_monoton (f : FassungCSRD) (w : WelleCSRD) (d : DatumZahl)
    {s₁ s₂ : Ergebnis} {o₁ o₂ : Option Bool}
    (hs : verfeinert s₁ s₂) (ho : optionVerfeinert o₁ o₂) :
    verfeinert (zeitlichAnwendbarArt5 f w d s₁ o₁) (zeitlichAnwendbarArt5 f w d s₂ o₂) := by
  cases f <;> cases w <;> simp only [zeitlichAnwendbarArt5]
  all_goals try exact verfeinert_refl _
  split
  · exact verfeinert_refl .nein
  · split
    · exact verfeinert_refl .ja
    · split
      · exact ergebnisOder_monoton hs (optionBoolNichtZuErgebnis_monoton ho)
      · exact hs

/-- Beidseitige Stichtags-Grenzbeweise für Art. 5 Abs. 2 CSRD über alle drei Fassungen und Wellen. -/
theorem art5_staffelung_grenzen :
    -- Erstfassung 2022: Welle 1 ab 2024, Welle 2 ab 2025, Welle 3 ab 2026, Welle 4 ab 2028
    zeitlichAnwendbarArt5 .erstfassung2022 .welle1PieUeber500 20231231 = .nein ∧
    zeitlichAnwendbarArt5 .erstfassung2022 .welle1PieUeber500 20240101 = .ja ∧
    zeitlichAnwendbarArt5 .erstfassung2022 .welle2GrosseBzwOmnibus 20241231 = .nein ∧
    zeitlichAnwendbarArt5 .erstfassung2022 .welle2GrosseBzwOmnibus 20250101 = .ja ∧
    zeitlichAnwendbarArt5 .erstfassung2022 .welle3BoersenKmuUndSnci 20251231 = .nein ∧
    zeitlichAnwendbarArt5 .erstfassung2022 .welle3BoersenKmuUndSnci 20260101 = .ja ∧
    -- Stop-the-Clock 2025: Welle 2 → 2027, Welle 3 → 2028
    zeitlichAnwendbarArt5 .stopTheClock2025 .welle2GrosseBzwOmnibus 20261231 = .nein ∧
    zeitlichAnwendbarArt5 .stopTheClock2025 .welle2GrosseBzwOmnibus 20270101 = .ja ∧
    zeitlichAnwendbarArt5 .stopTheClock2025 .welle3BoersenKmuUndSnci 20271231 = .nein ∧
    zeitlichAnwendbarArt5 .stopTheClock2025 .welle3BoersenKmuUndSnci 20280101 = .ja ∧
    -- Omnibus I 2026: Welle 3 gestrichen; Welle 1 (unter neuer Schwelle) 2024 pflichtig,
    -- 2025–2026 vom MS-Opt-out abhängig, ab 2027 herausgefallen
    zeitlichAnwendbarArt5 .omnibusI2026 .welle3BoersenKmuUndSnci 20280101 = .nein ∧
    zeitlichAnwendbarArt5 .omnibusI2026 .welle1PieUeber500 20240101 .nein (some true) = .ja ∧
    zeitlichAnwendbarArt5 .omnibusI2026 .welle1PieUeber500 20250101 .nein (some true) = .nein ∧
    zeitlichAnwendbarArt5 .omnibusI2026 .welle1PieUeber500 20250101 .nein (some false) = .ja ∧
    zeitlichAnwendbarArt5 .omnibusI2026 .welle1PieUeber500 20250101 .nein none = .offen ∧
    zeitlichAnwendbarArt5 .omnibusI2026 .welle1PieUeber500 20250101 .ja (some true) = .ja ∧
    zeitlichAnwendbarArt5 .omnibusI2026 .welle1PieUeber500 20261231 .nein (some false) = .ja ∧
    zeitlichAnwendbarArt5 .omnibusI2026 .welle1PieUeber500 20270101 .nein (some false) = .nein ∧
    zeitlichAnwendbarArt5 .omnibusI2026 .welle1PieUeber500 20270101 .ja (some true) = .ja ∧
    -- Welle 4 (Drittland Art. 40a): stets ab 1. 1. 2028
    zeitlichAnwendbarArt5 .omnibusI2026 .welle4DrittlandArt40a 20271231 = .nein ∧
    zeitlichAnwendbarArt5 .omnibusI2026 .welle4DrittlandArt40a 20280101 = .ja := by
  decide

/-! ## Drittlandsberichterstattung nach Art. 40a RL 2013/34/EU (Erstfassung vs. Omnibus I) -/

/-- Sachverhalt zur Prüfung der Drittlands-Nachhaltigkeitsberichtspflicht nach Art. 40a Abs. 1. -/
structure DrittlandFallArt40a where
  /-- Rechtsform des Drittlandsunternehmens vergleichbar mit Anhang I (Art. 1 Abs. 5)? -/
  rechtsformVergleichbarAnhangI : Option Bool := none
  /-- EU-Nettoumsatzerlöse des Drittlandsunternehmens im vorletzten Geschäftsjahr (`t-2`). -/
  euNettoumsatzVorvorjahrEur : Option Nat := none
  /-- EU-Nettoumsatzerlöse des Drittlandsunternehmens im letzten Geschäftsjahr (`t-1`). -/
  euNettoumsatzVorjahrEur : Option Nat := none
  /-- Besteht ein erfasstes EU-Tochterunternehmen (Art. 40a Abs. 1 UAbs. 1–2)? -/
  hatEuTochter : Option Bool := none
  /-- Nettoumsatz des EU-Tochterunternehmens im vorangegangenen Geschäftsjahr (Omnibus I: `> 200 Mio. EUR`). -/
  tochterNettoumsatzVorjahrEur : Option Nat := none
  /-- Vor Omnibus I: War das EU-Tochterunternehmen groß oder ein börsennotiertes KMU (nicht Kleinst)? -/
  tochterGrossOderBoersenKmuAlt : Option Bool := none
  /-- Besteht eine EU-Zweigniederlassung (subsidiär nach UAbs. 3–4, wenn kein erfasstes Tochterunternehmen)? -/
  hatEuZweigstelle : Option Bool := none
  /-- Nettoumsatz der EU-Zweigniederlassung im vorangegangenen Geschäftsjahr (`> 40 Mio.` alt vs. `> 200 Mio.` neu). -/
  zweigstelleNettoumsatzVorjahrEur : Option Nat := none
  /-- Art. 40a Abs. 1 UAbs. 7 (Omnibus I): Drittlands-Beteiligungsgesellschaft mit unabhängigen Töchtern? -/
  istDrittlandBeteiligungsgesellschaft : Option Bool := none
  tochterGeschaeftsmodelleUnabhaengig : Option Bool := none
  waehltHoldingBefreiungArt40a : Option Bool := none
deriving DecidableEq, Repr

/-- Informationsordnung auf `DrittlandFallArt40a`. -/
def drittlandFallVerfeinert (a b : DrittlandFallArt40a) : Prop :=
  optionVerfeinert a.rechtsformVergleichbarAnhangI b.rechtsformVergleichbarAnhangI ∧
  optionVerfeinert a.euNettoumsatzVorvorjahrEur b.euNettoumsatzVorvorjahrEur ∧
  optionVerfeinert a.euNettoumsatzVorjahrEur b.euNettoumsatzVorjahrEur ∧
  optionVerfeinert a.hatEuTochter b.hatEuTochter ∧
  optionVerfeinert a.tochterNettoumsatzVorjahrEur b.tochterNettoumsatzVorjahrEur ∧
  optionVerfeinert a.tochterGrossOderBoersenKmuAlt b.tochterGrossOderBoersenKmuAlt ∧
  optionVerfeinert a.hatEuZweigstelle b.hatEuZweigstelle ∧
  optionVerfeinert a.zweigstelleNettoumsatzVorjahrEur b.zweigstelleNettoumsatzVorjahrEur ∧
  optionVerfeinert a.istDrittlandBeteiligungsgesellschaft b.istDrittlandBeteiligungsgesellschaft ∧
  optionVerfeinert a.tochterGeschaeftsmodelleUnabhaengig b.tochterGeschaeftsmodelleUnabhaengig ∧
  optionVerfeinert a.waehltHoldingBefreiungArt40a b.waehltHoldingBefreiungArt40a

/-- Art. 40a Abs. 1 RL 2013/34/EU: Besteht eine Drittlands-Nachhaltigkeitsberichtspflicht
    über ein EU-Tochterunternehmen oder subsidiär über eine EU-Zweigniederlassung (ab 1. 1. 2028)? -/
def art40aBerichtspflichtig (f : FassungCSRD) (geschaeftsjahrBeginn : DatumZahl)
    (fall : DrittlandFallArt40a) : Ergebnis :=
  if geschaeftsjahrBeginn < stichtagWelle4Drittland then .nein
  else
    let rfOk := optionBoolZuErgebnis fall.rechtsformVergleichbarAnhangI
    let euSchwelle :=
      match f with
      | .erstfassung2022 | .stopTheClock2025 => schwelleArt40aEuUmsatzAltEur
      | .omnibusI2026 => schwelleArt40aEuUmsatzNeuEur
    -- Zwei-Jahres-Kontinuität in Art. 40a Abs. 1 UAbs. 5 (in allen Fassungen!)
    let euUmsatzZweiJahreOk :=
      ergebnisUnd
        (optionGroesserAls fall.euNettoumsatzVorvorjahrEur euSchwelle)
        (optionGroesserAls fall.euNettoumsatzVorjahrEur euSchwelle)
    let tochterTrigger :=
      match f with
      | .erstfassung2022 | .stopTheClock2025 =>
        ergebnisUnd (optionBoolZuErgebnis fall.hatEuTochter)
          (optionBoolZuErgebnis fall.tochterGrossOderBoersenKmuAlt)
      | .omnibusI2026 =>
        ergebnisUnd (optionBoolZuErgebnis fall.hatEuTochter)
          (optionGroesserAls fall.tochterNettoumsatzVorjahrEur schwelleArt40aTochterOderZweigstelleNeuEur)
    let zweigSchwelle :=
      match f with
      | .erstfassung2022 | .stopTheClock2025 => schwelleArt40aZweigstelleAltEur
      | .omnibusI2026 => schwelleArt40aTochterOderZweigstelleNeuEur
    let zweigTrigger :=
      ergebnisUnd (ergebnisNicht tochterTrigger)
        (ergebnisUnd (optionBoolZuErgebnis fall.hatEuZweigstelle)
          (optionGroesserAls fall.zweigstelleNettoumsatzVorjahrEur zweigSchwelle))
    let holdingBefreit :=
      match f with
      | .erstfassung2022 | .stopTheClock2025 => .nein
      | .omnibusI2026 =>
        ergebnisUnd (optionBoolZuErgebnis fall.istDrittlandBeteiligungsgesellschaft)
          (ergebnisUnd (optionBoolZuErgebnis fall.tochterGeschaeftsmodelleUnabhaengig)
            (optionBoolZuErgebnis fall.waehltHoldingBefreiungArt40a))
    ergebnisUnd rfOk
      (ergebnisUnd euUmsatzZweiJahreOk
        (ergebnisUnd (ergebnisOder tochterTrigger zweigTrigger)
          (ergebnisNicht holdingBefreit)))

theorem art40aBerichtspflichtig_monoton (f : FassungCSRD) (d : DatumZahl)
    {a b : DrittlandFallArt40a} (h : drittlandFallVerfeinert a b) :
    verfeinert (art40aBerichtspflichtig f d a) (art40aBerichtspflichtig f d b) := by
  rcases h with ⟨hrf, hu1, hu2, hht, htu, htalt, hhz, hzu, hbet, hunab, hwaehl⟩
  unfold art40aBerichtspflichtig
  split
  · exact verfeinert_refl .nein
  · apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hrf)
    apply ergebnisUnd_monoton
      (ergebnisUnd_monoton (optionGroesserAls_monoton hu1 _) (optionGroesserAls_monoton hu2 _))
    have hTochter :
        verfeinert
          (match f with
           | .erstfassung2022 | .stopTheClock2025 =>
             ergebnisUnd (optionBoolZuErgebnis a.hatEuTochter) (optionBoolZuErgebnis a.tochterGrossOderBoersenKmuAlt)
           | .omnibusI2026 =>
             ergebnisUnd (optionBoolZuErgebnis a.hatEuTochter) (optionGroesserAls a.tochterNettoumsatzVorjahrEur schwelleArt40aTochterOderZweigstelleNeuEur))
          (match f with
           | .erstfassung2022 | .stopTheClock2025 =>
             ergebnisUnd (optionBoolZuErgebnis b.hatEuTochter) (optionBoolZuErgebnis b.tochterGrossOderBoersenKmuAlt)
           | .omnibusI2026 =>
             ergebnisUnd (optionBoolZuErgebnis b.hatEuTochter) (optionGroesserAls b.tochterNettoumsatzVorjahrEur schwelleArt40aTochterOderZweigstelleNeuEur)) := by
      cases f
      · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hht) (optionBoolZuErgebnis_monoton htalt)
      · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hht) (optionBoolZuErgebnis_monoton htalt)
      · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hht) (optionGroesserAls_monoton htu _)
    apply ergebnisUnd_monoton
    · exact ergebnisOder_monoton hTochter
        (ergebnisUnd_monoton (ergebnisNicht_monoton hTochter)
          (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hhz) (optionGroesserAls_monoton hzu _)))
    · apply ergebnisNicht_monoton
      cases f
      · exact verfeinert_refl .nein
      · exact verfeinert_refl .nein
      · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hbet)
          (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hunab)
            (optionBoolZuErgebnis_monoton hwaehl))

/-! ## Wertschöpfungsketten-Obergrenze und geschützte Unternehmen (Art. 19a Abs. 3 / Art. 29a Abs. 3) -/

/-- Zweck eines Informationsersuchens an ein Unternehmen in der Wertschöpfungskette
    (Art. 19a Abs. 3 UAbs. 4–5 RL 2013/34/EU). -/
inductive InformationsersuchenZweck where
  /-- Ausschließlich zum Zweck der CSRD-Nachhaltigkeitsberichterstattung gemäß RL 2013/34/EU. -/
  | csrdBerichterstattung
  /-- Einhaltung unionsrechtlicher Sorgfaltspflichten (z. B. CSDDD, EUDR, Batterien-VO, CRMA) —
      ausdrücklich von der Obergrenze ausgenommen (Art. 19a Abs. 3 UAbs. 5 Buchst. a)! -/
  | unionsrechtlicheSorgfaltspflicht
  /-- Sonstiger Zweck außerhalb der CSRD (z. B. allgemeines Risikomanagement, ErwG 12). -/
  | sonstigerZweck
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des Wertschöpfungsketten-Schutzschilds (Art. 19a Abs. 3 UAbs. 2–5). -/
structure WertschoepfungskettenFall where
  /-- Befindet sich das ersuchte Unternehmen in der Wertschöpfungskette eines berichtspflichtigen Unternehmens? -/
  inWertschoepfungskette : Option Bool := none
  /-- Durchschnittliche Beschäftigtenzahl des Zulieferers im vorangegangenen Geschäftsjahr
      (Art. 19a Abs. 3 UAbs. 2 Buchst. b Ziff. i: `≤ 1 000` → geschütztes Unternehmen). -/
  beschaeftigteVorjahr : Option Nat := none
  /-- Hat der Zulieferer eine Selbsterklärung über `≤ 1 000` Beschäftigte abgegeben (UAbs. 3)? -/
  selbsterklaerungGeschuetzt : Option Bool := none
  /-- Kannte oder musste das berichtspflichtige Unternehmen die Unrichtigkeit der Selbsterklärung kennen? -/
  unrichtigkeitBekanntOderKennenMuessen : Option Bool := none
  /-- Zweck des Informationsersuchens. -/
  zweck : InformationsersuchenZweck := .csrdBerichterstattung
  /-- Gehen die angeforderten Angaben über die freiwilligen Standards nach Art. 29ca (VSME) hinaus? -/
  ueberFreiwilligeStandardsArt29caHinaus : Option Bool := none
deriving DecidableEq, Repr

/-- Informationsordnung auf `WertschoepfungskettenFall`. -/
def wertschoepfungskettenFallVerfeinert (a b : WertschoepfungskettenFall) : Prop :=
  optionVerfeinert a.inWertschoepfungskette b.inWertschoepfungskette ∧
  optionVerfeinert a.beschaeftigteVorjahr b.beschaeftigteVorjahr ∧
  optionVerfeinert a.selbsterklaerungGeschuetzt b.selbsterklaerungGeschuetzt ∧
  optionVerfeinert a.unrichtigkeitBekanntOderKennenMuessen b.unrichtigkeitBekanntOderKennenMuessen ∧
  a.zweck = b.zweck ∧
  optionVerfeinert a.ueberFreiwilligeStandardsArt29caHinaus b.ueberFreiwilligeStandardsArt29caHinaus

/-- Art. 19a Abs. 3 UAbs. 2 Buchst. b: Ist das Unternehmen ein **geschütztes Unternehmen**
    (`≤ 1 000` Beschäftigte im vorangegangenen Geschäftsjahr in der Wertschöpfungskette)? -/
def istGeschuetztesUnternehmenArt19aAbs3 (f : FassungCSRD) (w : WertschoepfungskettenFall) : Ergebnis :=
  match f with
  | .erstfassung2022 | .stopTheClock2025 => .nein
  | .omnibusI2026 =>
    ergebnisUnd (optionBoolZuErgebnis w.inWertschoepfungskette)
      (optionKleinerGleich w.beschaeftigteVorjahr schwelleGeschuetztesUnternehmen)

/-- Art. 19a Abs. 3 UAbs. 3: Darf sich das berichtspflichtige Unternehmen auf die
    Größen-Selbsterklärung des Wertschöpfungsketten-Unternehmens stützen? -/
def darfAufSelbsterklaerungVertrauenArt19aAbs3 (w : WertschoepfungskettenFall) : Ergebnis :=
  ergebnisUnd (optionBoolZuErgebnis w.selbsterklaerungGeschuetzt)
    (optionBoolNichtZuErgebnis w.unrichtigkeitBekanntOderKennenMuessen)

/-- Art. 19a Abs. 3 UAbs. 4–5: Greift das gesetzliche **Verweigerungsrecht** des geschützten
    Unternehmens (sowie das vertragliche Anforderungsverbot / die Vertragsnichtigkeit nach Buchst. a–b
    und die Hinweispflicht nach Buchst. c)?
    * Greift nur unter Omnibus I, nur für geschützte Unternehmen (`≤ 1 000`), nur bei Angaben über
      Art. 29ca hinaus und **ausschließlich** für Zwecke der CSRD-Nachhaltigkeitsberichterstattung
      (nicht für unionsrechtliche Sorgfaltspflichten nach UAbs. 5 Buchst. a!). -/
def verweigerungsrechtWertschoepfungsketteArt19aAbs3 (f : FassungCSRD)
    (w : WertschoepfungskettenFall) : Ergebnis :=
  match w.zweck with
  | .unionsrechtlicheSorgfaltspflicht | .sonstigerZweck => .nein
  | .csrdBerichterstattung =>
    ergebnisUnd (istGeschuetztesUnternehmenArt19aAbs3 f w)
      (optionBoolZuErgebnis w.ueberFreiwilligeStandardsArt29caHinaus)

theorem verweigerungsrechtWertschoepfungskette_monoton (f : FassungCSRD)
    {a b : WertschoepfungskettenFall} (h : wertschoepfungskettenFallVerfeinert a b) :
    verfeinert (verweigerungsrechtWertschoepfungsketteArt19aAbs3 f a)
      (verweigerungsrechtWertschoepfungsketteArt19aAbs3 f b) := by
  rcases h with ⟨hk, hb, _, _, hz, hu⟩
  unfold verweigerungsrechtWertschoepfungsketteArt19aAbs3
  rw [hz]
  cases b.zweck
  · apply ergebnisUnd_monoton
    · cases f
      · exact verfeinert_refl .nein
      · exact verfeinert_refl .nein
      · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hk) (optionKleinerGleich_monoton hb _)
    · exact optionBoolZuErgebnis_monoton hu
  · exact verfeinert_refl .nein
  · exact verfeinert_refl .nein

/-! ## Beidseitige Schwellenwertbeweise und verifizierte Normbefunde -/

/-- Beidseitige Grenzbeweise für die Omnibus-I-Schwellen (`> 450 Mio. EUR` & `> 1 000`),
    Art. 40a (`> 450 Mio.` / `> 200 Mio.`) und die Wertschöpfungsketten-Schutzgrenze (`≤ 1 000`). -/
theorem omnibusI_schwellen_und_art40a_grenzen :
    -- Art. 19a / 29a Omnibus I: exakt 450 Mio. oder exakt 1 000 → `.nein`; 450 000 001 & 1 001 → `.ja`
    erfuelltOmnibusISchwelle .laufendesGeschaeftsjahrEnFr
      ⟨none, some 450_000_000, some 1_001⟩ {} = .nein ∧
    erfuelltOmnibusISchwelle .laufendesGeschaeftsjahrEnFr
      ⟨none, some 450_000_001, some 1_000⟩ {} = .nein ∧
    erfuelltOmnibusISchwelle .laufendesGeschaeftsjahrEnFr
      ⟨none, some 450_000_001, some 1_001⟩ {} = .ja ∧
    -- Wertschöpfungskette geschütztes Unternehmen: 1 000 → `.ja` (geschützt!), 1 001 → `.nein`
    istGeschuetztesUnternehmenArt19aAbs3 .omnibusI2026
      { inWertschoepfungskette := some true, beschaeftigteVorjahr := some 1_000 } = .ja ∧
    istGeschuetztesUnternehmenArt19aAbs3 .omnibusI2026
      { inWertschoepfungskette := some true, beschaeftigteVorjahr := some 1_001 } = .nein ∧
    -- Sorgfaltspflichten-Vorbehalt Art. 19a Abs. 3 UAbs. 5 Buchst. a: kein CSRD-Verweigerungsrecht
    verweigerungsrechtWertschoepfungsketteArt19aAbs3 .omnibusI2026
      { inWertschoepfungskette := some true, beschaeftigteVorjahr := some 250,
        zweck := .csrdBerichterstattung, ueberFreiwilligeStandardsArt29caHinaus := some true } = .ja ∧
    verweigerungsrechtWertschoepfungsketteArt19aAbs3 .omnibusI2026
      { inWertschoepfungskette := some true, beschaeftigteVorjahr := some 250,
        zweck := .unionsrechtlicheSorgfaltspflicht, ueberFreiwilligeStandardsArt29caHinaus := some true } = .nein ∧
    -- Art. 40a Omnibus I: EU-Umsatz exakt 450 Mio. → `.nein`, 450 000 001 in beiden Jahren + Tochter 200 000 001 → `.ja`
    art40aBerichtspflichtig .omnibusI2026 20280101
      { rechtsformVergleichbarAnhangI := some true,
        euNettoumsatzVorvorjahrEur := some 450_000_000,
        euNettoumsatzVorjahrEur := some 450_000_001,
        hatEuTochter := some true,
        tochterNettoumsatzVorjahrEur := some 200_000_001,
        istDrittlandBeteiligungsgesellschaft := some false } = .nein ∧
    art40aBerichtspflichtig .omnibusI2026 20280101
      { rechtsformVergleichbarAnhangI := some true,
        euNettoumsatzVorvorjahrEur := some 450_000_001,
        euNettoumsatzVorjahrEur := some 450_000_001,
        hatEuTochter := some true,
        tochterNettoumsatzVorjahrEur := some 200_000_000,
        hatEuZweigstelle := some false,
        istDrittlandBeteiligungsgesellschaft := some false } = .nein ∧
    art40aBerichtspflichtig .omnibusI2026 20280101
      { rechtsformVergleichbarAnhangI := some true,
        euNettoumsatzVorvorjahrEur := some 450_000_001,
        euNettoumsatzVorjahrEur := some 450_000_001,
        hatEuTochter := some true,
        tochterNettoumsatzVorjahrEur := some 200_000_001,
        istDrittlandBeteiligungsgesellschaft := some false } = .ja := by
  decide

/-- **Verifizierter Sprachfassungsbefund (DE vs. EN/FR in Art. 19a Abs. 1 RL 2013/34/EU n. F.):**
    Ein Unternehmen mit `500 Mio. EUR` Umsatz, `950` Beschäftigten im Vorjahr (`t-1`) und `1 100`
    Beschäftigten im laufenden Geschäftsjahr (`t`) ist nach **EN/FR** („during the financial year“ /
    „au cours de l'exercice“) bereits im Jahr `t` berichtspflichtig (`.ja`), nach dem **DE-Wortlaut**
    („während des vorangegangenen Geschäftsjahres“) jedoch noch nicht (`.nein`) — und umgekehrt bei
    Rückgang von `1 100` auf `950`! -/
theorem de_en_fr_bezugsjahr_divergenz_art19a :
    let wachstum : EinzelBerichtFallArt19a :=
      { rechtsform := some .anhangIOderII,
        jahrVorher := ⟨some 300_000_000, some 500_000_000, some 950⟩,
        jahrAktuell := ⟨some 300_000_000, some 500_000_000, some 1_100⟩ }
    let schrumpfung : EinzelBerichtFallArt19a :=
      { rechtsform := some .anhangIOderII,
        jahrVorher := ⟨some 300_000_000, some 500_000_000, some 1_100⟩,
        jahrAktuell := ⟨some 300_000_000, some 500_000_000, some 950⟩ }
    art19aBerichtspflichtigDemGrundeNach .omnibusI2026 .laufendesGeschaeftsjahrEnFr wachstum = .ja ∧
    art19aBerichtspflichtigDemGrundeNach .omnibusI2026 .vorangegangenesGeschaeftsjahrDe wachstum = .nein ∧
    art19aBerichtspflichtigDemGrundeNach .omnibusI2026 .laufendesGeschaeftsjahrEnFr schrumpfung = .nein ∧
    art19aBerichtspflichtigDemGrundeNach .omnibusI2026 .vorangegangenesGeschaeftsjahrDe schrumpfung = .ja := by
  decide

/-- **Verifizierter Systembefund (Wegfall der Zwei-Jahres-Kontinuitätsregel Art. 3 Abs. 10 für EU-Unternehmen vs. Fortgeltung in Art. 40a Abs. 1 UAbs. 5):**
    Ein EU-Unternehmen, das erst in einem einzigen Geschäftsjahr `450 000 001 EUR` Umsatz und `1 001`
    Beschäftigte überschreitet (Vorjahr darunter), wird nach Omnibus I sofort nach Art. 19a
    berichtspflichtig (`.ja`), während ein Drittlandsunternehmen mit einmaligem Überschreiten der
    `450 000 000 EUR` EU-Umsatzschwelle wegen Art. 40a Abs. 1 UAbs. 5 („in den beiden letzten
    aufeinanderfolgenden Geschäftsjahren“) geschützt bleibt (`.nein`)! -/
theorem omnibusI_verlust_zwei_jahres_puffer_vs_art40a :
    let euEinmaligUeber : EinzelBerichtFallArt19a :=
      { rechtsform := some .anhangIOderII,
        warBisherGrossArt3 := some false,
        jahrVorher := ⟨some 20_000_000, some 40_000_000, some 200⟩,
        jahrAktuell := ⟨some 300_000_000, some 450_000_001, some 1_001⟩ }
    let drittlandEinmaligUeber : DrittlandFallArt40a :=
      { rechtsformVergleichbarAnhangI := some true,
        euNettoumsatzVorvorjahrEur := some 400_000_000,
        euNettoumsatzVorjahrEur := some 450_000_001,
        hatEuTochter := some true,
        tochterNettoumsatzVorjahrEur := some 250_000_000,
        istDrittlandBeteiligungsgesellschaft := some false }
    -- Vor Omnibus I schützte Art. 3 Abs. 10 (nicht 2 Jahre groß → `.nein`, ohne Börsennotierung)
    art19aBerichtspflichtigDemGrundeNach .erstfassung2022 .laufendesGeschaeftsjahrEnFr
      { euEinmaligUeber with istBoersennotiertesPieArt2Nr1a := some false } = .nein ∧
    -- Nach Omnibus I greift Art. 19a sofort nach 1 Jahr (`.ja`)
    art19aBerichtspflichtigDemGrundeNach .omnibusI2026 .laufendesGeschaeftsjahrEnFr
      euEinmaligUeber = .ja ∧
    -- Art. 40a (Drittland) bewahrt die Zwei-Jahres-Pufferregel (`.nein`)
    art40aBerichtspflichtig .omnibusI2026 20280101 drittlandEinmaligUeber = .nein := by
  decide

/-- **EFSF- und Beteiligungsgesellschafts-Befreiungen durch Omnibus I (`Art. 1 Abs. 4`, `Art. 29a Abs. 7a`, `Art. 40a Abs. 1 UAbs. 7`):**
    Die EFSF fällt erst ab Omnibus I aus Art. 19a heraus; reine Beteiligungsgesellschaften mit
    unabhängigen Tochter-Geschäftsmodellen können die konsolidierte Berichterstattung (EU & Drittland) abwählen. -/
theorem omnibusI_efsf_und_holding_befreiungen :
    let efsfFall : EinzelBerichtFallArt19a :=
      { rechtsform := some .efsf,
        warBisherGrossArt3 := some true,
        jahrVorher := ⟨some 100_000_000_000, some 1_000_000_000, some 1_500⟩,
        jahrAktuell := ⟨some 100_000_000_000, some 1_000_000_000, some 1_500⟩ }
    let holdingFall : KonzernBerichtFallArt29a :=
      { rechtsformMutter := some .anhangIOderII,
        istMutterunternehmen := some true,
        warBisherGrosseGruppeArt3 := some true,
        gruppeVorher := ⟨some 1_000_000_000, some 900_000_000, some 2_000⟩,
        gruppeAktuell := ⟨some 1_000_000_000, some 900_000_000, some 2_000⟩,
        istBeteiligungsgesellschaftArt2Nr15 := some true,
        tochterGeschaeftsmodelleUnabhaengig := some true,
        waehltHoldingBefreiungArt29aAbs7a := some true }
    art19aBerichtspflichtigDemGrundeNach .erstfassung2022 .laufendesGeschaeftsjahrEnFr efsfFall = .ja ∧
    art19aBerichtspflichtigDemGrundeNach .omnibusI2026 .laufendesGeschaeftsjahrEnFr efsfFall = .nein ∧
    art29aBerichtspflichtigDemGrundeNach .erstfassung2022 holdingFall = .ja ∧
    art29aBerichtspflichtigDemGrundeNach .omnibusI2026 holdingFall = .nein ∧
    -- Bei verbundenen (nicht unabhängigen) Geschäftsmodellen greift Art. 29a Abs. 7a nicht!
    art29aBerichtspflichtigDemGrundeNach .omnibusI2026
      { holdingFall with tochterGeschaeftsmodelleUnabhaengig := some false } = .ja := by
  decide

/-- **Formale De-Morgan-Lücke in der Überprüfungsklausel Art. 6 Abs. 1 Buchst. c CSRD (`02022L2464-20260318`):**
    Das Komplement der Omnibus-I-Pflicht (`¬(U > 450 Mio. ∧ B > 1 000)`) enthält große Unternehmen
    in den gemischten Quadranten (`U > 450 Mio. ∧ B ≤ 1 000` oder `U ≤ 450 Mio. ∧ B > 1 000`),
    die der wörtlichen „weder … noch“-Formel (`U ≤ 450 Mio. ∧ B ≤ 1 000`) des Art. 6 Abs. 1 Buchst. c
    in DE, EN und FR entgehen (durch „insbesondere“ allerdings nicht abschließend). -/
theorem art6_abs1_c_demorgan_luecke :
    ∃ u b : Nat,
      -- Großes Unternehmen (z. B. > 50 Mio. Umsatz und > 250 Beschäftigte),
      u > schwelleGrossUmsatzEur ∧ b > schwelleGrossBeschaeftigte ∧
      -- außerhalb der Omnibus-I-Pflicht (`¬(u > 450 Mio. ∧ b > 1 000)`),
      ¬(u > schwelleOmnibusUmsatzEur ∧ b > schwelleOmnibusBeschaeftigte) ∧
      -- und zugleich außerhalb der wörtlichen „weder … noch“-Formel (`u ≤ 450 Mio. ∧ b ≤ 1 000`)!
      ¬(u ≤ schwelleOmnibusUmsatzEur ∧ b ≤ schwelleOmnibusBeschaeftigte) := by
  refine ⟨600_000_000, 800, ?_, ?_, ?_, ?_⟩ <;> decide

end EuLawLean.CSRD
