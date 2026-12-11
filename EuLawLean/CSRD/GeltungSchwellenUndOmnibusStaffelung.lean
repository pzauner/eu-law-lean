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
  Abs. 2 UAbs. 3 Buchst. b Ziff. i–ii, Art. 5 Abs. 2 UAbs. 5 (während UAbs. 4 den Anwendungsbeginn
  für Art. 3 regelt) sowie ErwG 7, 11, 30, 32 — auf das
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
* Einzel- und Konzern-Nachhaltigkeitsberichtspflicht (Art. 19a Abs. 1, Art. 29a Abs. 1) mit
  getrennter Prüfung von Anhang-I/II-Zugang (Art. 1 Abs. 1) und Finanzunternehmens-Sonderzugang
  (Art. 1 Abs. 3 einschl. eigener Einzel-Doppelschwelle unter Omnibus I sowie rechtsformunabhängiger
  nationaler Ausnahme nach Art. 1 Abs. 3 UAbs. 2 i. V. m. Art. 2 Abs. 5 Nrn. 2–23 RL 2013/36/EU (CRD),
  die auch für Institute in Anhang-I/II-Rechtsform greift), Bereichsausnahmen (Art. 1 Abs. 4: EFSF, OGAW/AIF)
  sowie Beteiligungsgesellschafts-Wahlrecht nach Art. 29a Abs. 7a.
* Zeitliche Staffelung nach Art. 5 Abs. 2 CSRD (reine Kalender-Zeitfenster der Wellen 1–4,
  Stop-the-Clock-Aufschub, Omnibus-I-Streichung der Welle 3, Begrenzung der Welle 1 auf 2024–2026,
  mitgliedstaatliches Welle-1-Opt-out für 2025–2026 ausschließlich auf Basis der **laufenden**
  Jahreskennzahlen gemäß Art. 5 Abs. 2 UAbs. 5) sowie einheitliche zeitlich-materielle
  Geschäftsjahresprüfung (`berichtspflichtImGeschaeftsjahrArt5`) getrennt nach Einzel-, Konzern-
  und Emittentenpfad einschl. historischem KMU-Opt-out vor dem 1. 1. 2028 (Art. 19a Abs. 7 a. F.).
* Drittlandsberichterstattung nach Art. 40a Abs. 1 (Erstfassung vs. Omnibus I: `> 150 Mio.` /
  `> 40 Mio.` vs. `> 450 Mio.` in 2 aufeinanderfolgenden Geschäftsjahren / `> 200 Mio.` Tochter oder
  Zweigniederlassung einschl. Konzernvoraussetzung des UAbs. 3, direkter Kleene-Oder-Aggregation
  für das Ob der Pflicht, Tochter-vor-Zweigniederlassung-Vorrang für die Bestimmung des primär
  Verpflichteten sowie Drittlands-Beteiligungsgesellschafts-Opt-out).
* Wertschöpfungsketten-Obergrenze und geschützte Unternehmen (`≤ 1 000` Beschäftigte im Vorjahr)
  nach Art. 19a Abs. 3 / Art. 29a Abs. 3: modelliert sind die Eigenschaft als geschütztes
  Unternehmen, das Vertrauen auf die Größen-Selbsterklärung (Bösgläubigkeitsschranke), das
  gesetzliche Verweigerungsrecht und der Sorgfaltspflichten-Vorbehalt (UAbs. 5 Buchst. a).

Nicht modelliert:
* Einzelne nationale Rechtsformlisten der Anhänge I und II RL 2013/34/EU sowie nationale
  Umrechnungskurse und ±5-%-Rundungsregeln für Nicht-Euro-Mitgliedstaaten (Art. 3 Abs. 9).
* Konzernrechnungslegungs-Konsolidierungskreis nach Art. 22–24 RL 2013/34/EU (einschl. +20-%-
  Brutto-Wahlrecht Art. 3 Abs. 8) und arbeitsrechtliche Detailberechnung der durchschnittlichen
  Beschäftigtenzahl: die berechneten Kennzahlen werden als `Option Nat` übergeben.
* Sonderstaffelung für kleine und nicht komplexe Institute (SNCI) sowie firmeneigene
  (Rück-)Versicherungsunternehmen nach Art. 5 Abs. 2 UAbs. 1 Buchst. c Ziff. ii–iii a. F.
  (historisch vor Omnibus I).
* Vertragsrechtliche Folgeregeln des Art. 19a Abs. 3 UAbs. 4 Buchst. a–d RL 2013/34/EU
  (vertragliches Anforderungsverbot, Teilnichtigkeit widersprechender Vertragsklauseln,
  Hinweispflicht auf das Verweigerungsrecht und Erfüllungsfiktion): diese sind textlich belegt
  (u. a. `zitat_art19a_3_vertragsnichtigkeit`), jedoch nicht als eigene Vertragsklausel-Prädikate
  ausmodelliert.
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

def zitat_art1_3_uabs2_crd : Zitat := zitat "02013L0034-20260318" "Art. 1 Abs. 3 UAbs. 2"
  "Die Mitgliedstaaten können beschließen, die in Unterabsatz 1 genannten Koordinierungsmaßnahmen \
  nicht auf die in Artikel 2 Absatz 5 Nummern 2 bis 23 der Richtlinie 2013/36/EU des Europäischen \
  Parlaments und des Rates"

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

def zitat_art3_4_kons : Zitat := zitat "02013L0034-20260318" "Art. 3 Abs. 4"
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

def zitat_art19a_7_erstfassung : Zitat := zitat "32022L2464" "Art. 1 Nr. 4 (Art. 19a Abs. 7 a. F.)"
  "Für Geschäftsjahre, die vor dem 1. Januar 2028 beginnen, können kleine und mittlere Unternehmen, \
  bei denen es sich um Unternehmen von öffentlichem Interesse im Sinne von Artikel 2 Nummer 1 \
  Buchstabe a handelt, abweichend von Absatz 1 des vorliegenden Artikels beschließen, die in \
  Absatz 1 genannten Informationen nicht in ihren Lagebericht aufzunehmen."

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
      sowie DE in Art. 29a Abs. 1, Art. 5 Abs. 2 UAbs. 1 Buchst. b Ziff. ii, Art. 5 Abs. 2 UAbs. 3
      sowie UAbs. 5 (während UAbs. 4 Art. 3 betrifft) und ErwG 7/11/30/32 → Kennzahlen des laufenden
      Geschäftsjahres `t`.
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

/-- Art. 3 Abs. 10: **Zwei-Geschäftsjahres-Kontinuitätsregel** für die Kleinstunternehmens-Kategorie
    (Art. 3 Abs. 1; vgl. Kommissionsmitteilung `C/2024/6792`, FAQ 1–2). Ein Eintritt in den oder
    Austritt aus dem Kleinststatus wirkt sich auf die Ausnahmen dieser Richtlinie (einschließlich
    der historischen KMU-Berichtspflicht nach Art. 19a Abs. 1 a. F.) erst aus, wenn die
    Unterschreitung bzw. Überschreitung während **zwei aufeinanderfolgenden Geschäftsjahren**
    fortbestand.
    * `warBisherKleinst`: Status am Ende des vorletzten Bezugszeitraums (`Option Bool`; `none` →
      ehrlich `.offen`, sofern Vorjahr und Berichtsjahr divergieren). -/
def istKleinstNachArt3Abs10 (warBisherKleinst : Option Bool)
    (jahrVorher jahrAktuell : JahresKennzahlen) : Ergebnis :=
  let k1 := istKleinstImEinzeljahr jahrVorher
  let k2 := istKleinstImEinzeljahr jahrAktuell
  let bisher := optionBoolZuErgebnis warBisherKleinst
  -- Eintritt in Kleinststatus: in beiden Jahren Kleinst → `.ja`;
  -- Austritt aus Kleinststatus: in beiden Jahren nicht Kleinst → `.nein`;
  -- ansonsten verbleibt es beim bisherigen Status (Art. 3 Abs. 10).
  ergebnisOder
    (ergebnisUnd k1 k2)
    (ergebnisUnd bisher (ergebnisOder k1 k2))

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

theorem istKleinstNachArt3Abs10_monoton {b₁ b₂ : Option Bool}
    {v₁ v₂ a₁ a₂ : JahresKennzahlen}
    (hb : optionVerfeinert b₁ b₂)
    (hv : jahresKennzahlenVerfeinert v₁ v₂)
    (ha : jahresKennzahlenVerfeinert a₁ a₂) :
    verfeinert (istKleinstNachArt3Abs10 b₁ v₁ a₁) (istKleinstNachArt3Abs10 b₂ v₂ a₂) := by
  have hk1 := istKleinstImEinzeljahr_monoton hv
  have hk2 := istKleinstImEinzeljahr_monoton ha
  exact ergebnisOder_monoton
    (ergebnisUnd_monoton hk1 hk2)
    (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hb) (ergebnisOder_monoton hk1 hk2))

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

/-- Beidseitige Grenzbeweise für die Größenmerkmale des Art. 3 Abs. 1, 2, 4 und 10 RL 2013/34/EU
    (einschließlich Eintritt, Austritt und unbekanntem Vorstatus bei der Kleinstgrenze). -/
theorem art3_groessen_grenzen :
    -- Kleinstunternehmen: exakt an der Grenze (≤) → `.ja`; bei 2 Merkmalen +1 → `.nein`
    istKleinstImEinzeljahr ⟨some 450_000, some 900_000, some 11⟩ = .ja ∧
    istKleinstImEinzeljahr ⟨some 450_001, some 900_001, some 10⟩ = .nein ∧
    -- Zwei-Jahres-Kontinuität Art. 3 Abs. 10 für Kleinstunternehmen (Eintritt, Austritt, unbekannter Vorstatus)
    istKleinstNachArt3Abs10 (some false)
      ⟨some 450_001, some 900_001, some 11⟩
      ⟨some 450_000, some 900_000, some 10⟩ = .nein ∧
    istKleinstNachArt3Abs10 (some false)
      ⟨some 450_000, some 900_000, some 10⟩
      ⟨some 450_000, some 900_000, some 10⟩ = .ja ∧
    istKleinstNachArt3Abs10 (some true)
      ⟨some 450_000, some 900_000, some 10⟩
      ⟨some 450_001, some 900_001, some 11⟩ = .ja ∧
    istKleinstNachArt3Abs10 (some true)
      ⟨some 450_001, some 900_001, some 11⟩
      ⟨some 450_001, some 900_001, some 11⟩ = .nein ∧
    istKleinstNachArt3Abs10 none
      ⟨some 450_001, some 900_001, some 11⟩
      ⟨some 450_000, some 900_000, some 10⟩ = .offen ∧
    -- Kleine Unternehmen (Standard): exakt an der Grenze → `.ja`; bei 2 Merkmalen +1 → `.nein`
    istKleinOderKleinerImEinzeljahr ⟨some 5_000_000, some 10_000_000, some 51⟩ = .ja ∧
    istKleinOderKleinerImEinzeljahr ⟨some 5_000_001, some 10_000_001, some 50⟩ = .nein ∧
    -- Große Unternehmen: exakt an der Grenze (≤) → `.nein`; ab +1 bei mindestens 2 Merkmalen → `.ja`
    istGrossImEinzeljahr ⟨some 25_000_000, some 50_000_000, some 251⟩ = .nein ∧
    istGrossImEinzeljahr ⟨some 25_000_001, some 50_000_001, some 250⟩ = .ja ∧
    istGrossImEinzeljahr ⟨some 25_000_000, some 50_000_001, some 251⟩ = .ja ∧
    -- Zwei-Jahres-Kontinuität Art. 3 Abs. 10 für große Unternehmen: einmaliges Überschreiten reicht nicht für Eintritt,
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

/-- Rechtsform- und Sektorkategorie nach Art. 1 Abs. 1, 3 und 4 RL 2013/34/EU.
    **Trennungsregel (SR-2):**
    * `anhangIOderII` steht für den unmittelbaren Rechtsformzugang nach **Art. 1 Abs. 1** (Anhang I
      oder II — einschließlich Banken/Versicherer, die bereits als Anhang-I/II-Gesellschaft
      organisiert sind).
    * `versicherungsunternehmenArt1Abs3a` und `kreditinstitutArt1Abs3b` stehen für
      Finanzunternehmen **außerhalb** von Anhang I/II, die allein über den rechtsformunabhängigen
      Sonderzugang des **Art. 1 Abs. 3** erfasst werden (unter Omnibus I mit eigener
      Einzel-Doppelschwelle `> 450 Mio. EUR` und `> 1 000` Beschäftigte!). -/
inductive RechtsformCSRD where
  /-- Kapitalgesellschaft nach Anhang I oder haftungsbeschränkte Personenhandelsgesellschaft nach Anhang II (Art. 1 Abs. 1). -/
  | anhangIOderII
  /-- Versicherungsunternehmen i. S. d. Art. 2 Abs. 1 RL 91/674/EWG außerhalb Anhang I/II (Sonderzugang Art. 1 Abs. 3 Buchst. a). -/
  | versicherungsunternehmenArt1Abs3a
  /-- Kreditinstitut i. S. d. Art. 4 Abs. 1 Nr. 1 VO (EU) Nr. 575/2013 (CRR) außerhalb Anhang I/II
      (Sonderzugang Art. 1 Abs. 3 Buchst. b; nationale Ausnahme nach Art. 2 Abs. 5 Nrn. 2–23 RL 2013/36/EU (CRD)). -/
  | kreditinstitutArt1Abs3b
  /-- Europäische Finanzstabilisierungsfazilität (EFSF) — ab Omnibus I ausdrücklich ausgenommen (Art. 1 Abs. 4). -/
  | efsf
  /-- Finanzprodukt i. S. d. Art. 2 Nr. 12 Buchst. b (AIF) oder f (OGAW) SFDR — stets ausgenommen (Art. 1 Abs. 4). -/
  | finanzproduktArt1Abs4OgawAif
  /-- Sonstige Rechtsform außerhalb von Art. 1 Abs. 1 und Abs. 3. -/
  | sonstigeNichtErfasst
deriving DecidableEq, Repr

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

/-- **Art. 1 Abs. 1 & Abs. 4 RL 2013/34/EU:** Unmittelbarer Zugang über Anhang I / II (einschließlich
    EFSF-Bereichsausnahme ab Omnibus I und stets geltender OGAW/AIF-Ausnahme). -/
def zugangUeberAnhangIOderII (f : FassungCSRD) (rf : Option RechtsformCSRD) : Ergebnis :=
  match rf with
  | none => .offen
  | some .anhangIOderII => .ja
  | some .efsf =>
    match f with
    | .omnibusI2026 => .nein
    | .erstfassung2022 | .stopTheClock2025 => .ja
  | some .versicherungsunternehmenArt1Abs3a
  | some .kreditinstitutArt1Abs3b
  | some .finanzproduktArt1Abs4OgawAif
  | some .sonstigeNichtErfasst => .nein

/-- **Art. 1 Abs. 3 RL 2013/34/EU:** Gesonderter rechtsformunabhängiger Zugang für
    Versicherungsunternehmen (Buchst. a, RL 91/674/EWG) und Kreditinstitute (Buchst. b, Definition
    nach Art. 4 Abs. 1 Nr. 1 VO (EU) Nr. 575/2013 (CRR); nationale Ausnahmebefugnis nach
    **Art. 1 Abs. 3 UAbs. 2 i. V. m. Art. 2 Abs. 5 Nrn. 2–23 RL 2013/36/EU (CRD)**).
    * Vor Omnibus I (`erstfassung2022` / `stopTheClock2025`): keine gesonderte Einzel-Doppelschwelle
      in Art. 1 Abs. 3.
    * Nach Omnibus I (`omnibusI2026`): Art. 1 Abs. 3 n. F. verlangt eine **eigene Doppelschwelle
      auf Ebene des einzelnen Unternehmens** (`> 450 Mio. EUR` und `> 1 000` Beschäftigte; in DE
      „während des vorangegangenen Geschäftsjahres“, in EN/FR laufendes Geschäftsjahr). Fehlen
      Einzelkennzahlen (`{}`), liefert der Sonderzugang ehrlich `.offen` — niemals `.ja` allein
      aufgrund von Konzernkennzahlen! -/
def sonderzugangFinanzunternehmenArt1Abs3 (f : FassungCSRD)
    (lesartArt1Abs3 : LesartBezugsjahrOmnibusI) (rf : Option RechtsformCSRD)
    (crdArt2Abs5NationalBefreit : Option Bool := none)
    (einzelAktuell einzelVorher : JahresKennzahlen := {}) : Ergebnis :=
  match rf with
  | none => .offen
  | some .versicherungsunternehmenArt1Abs3a =>
    match f with
    | .erstfassung2022 | .stopTheClock2025 => .ja
    | .omnibusI2026 => erfuelltOmnibusISchwelle lesartArt1Abs3 einzelAktuell einzelVorher
  | some .kreditinstitutArt1Abs3b =>
    let nichtBefreit := optionBoolNichtZuErgebnis crdArt2Abs5NationalBefreit
    match f with
    | .erstfassung2022 | .stopTheClock2025 => nichtBefreit
    | .omnibusI2026 =>
      ergebnisUnd nichtBefreit (erfuelltOmnibusISchwelle lesartArt1Abs3 einzelAktuell einzelVorher)
  | some .anhangIOderII
  | some .efsf
  | some .finanzproduktArt1Abs4OgawAif
  | some .sonstigeNichtErfasst => .nein

/-- Kombinierte Rechtsform- und Sektorzugangsprüfung nach Art. 1 Abs. 1, 3 und 4 RL 2013/34/EU:
    entweder unmittelbarer Anhang-I/II-Zugang oder Sonderzugang nach Art. 1 Abs. 3 (mit eigener
    Einzel-Doppelschwelle unter Omnibus I).
    **Abgrenzung der CRD-Ausnahme (Art. 1 Abs. 3 UAbs. 2 i. V. m. Art. 2 Abs. 5 Nrn. 2–23
    RL 2013/36/EU):** Die mitgliedstaatliche Ausnahmebefugnis gilt für die in Art. 2 Abs. 5
    Nrn. 2–23 CRD genannten Unternehmen (also `.kreditinstitutArt1Abs3b` sowie als
    `.anhangIOderII` organisierte Institute), **nicht** jedoch für reine Versicherungsunternehmen
    nach Art. 1 Abs. 3 Buchst. a (`.versicherungsunternehmenArt1Abs3a`) oder die `.efsf`. Daher
    wird `crdArt2Abs5NationalBefreit` ausschließlich in den Pfaden `.anhangIOderII` und
    `.kreditinstitutArt1Abs3b` ausgewertet. -/
def rechtsformErfasstArt1 (f : FassungCSRD) (lesartArt1Abs3 : LesartBezugsjahrOmnibusI)
    (rf : Option RechtsformCSRD)
    (crdArt2Abs5NationalBefreit : Option Bool := none)
    (einzelAktuell einzelVorher : JahresKennzahlen := {}) : Ergebnis :=
  match rf with
  | none => .offen
  | some .anhangIOderII => optionBoolNichtZuErgebnis crdArt2Abs5NationalBefreit
  | some .versicherungsunternehmenArt1Abs3a =>
    sonderzugangFinanzunternehmenArt1Abs3 f lesartArt1Abs3
      (some .versicherungsunternehmenArt1Abs3a) crdArt2Abs5NationalBefreit
      einzelAktuell einzelVorher
  | some .kreditinstitutArt1Abs3b =>
    sonderzugangFinanzunternehmenArt1Abs3 f lesartArt1Abs3
      (some .kreditinstitutArt1Abs3b) crdArt2Abs5NationalBefreit
      einzelAktuell einzelVorher
  | some .efsf => zugangUeberAnhangIOderII f (some .efsf)
  | some .finanzproduktArt1Abs4OgawAif | some .sonstigeNichtErfasst => .nein

/-- Sachverhalt zur Prüfung der Einzel-Nachhaltigkeitsberichtspflicht dem Grunde nach (Art. 19a Abs. 1). -/
structure EinzelBerichtFallArt19a where
  rechtsform : Option RechtsformCSRD := none
  /-- Mitgliedstaatliche Befreiung nach Art. 1 Abs. 3 UAbs. 2 i. V. m.
      **Art. 2 Abs. 5 Nrn. 2–23 RL 2013/36/EU (CRD)** (Kreditinstitutsbegriff nach Art. 4 Abs. 1 Nr. 1 CRR). -/
  crdArt2Abs5NationalBefreit : Option Bool := none
  /-- Unternehmen von öffentlichem Interesse nach Art. 2 Nr. 1 Buchst. a (geregelter Markt in der EU). -/
  istBoersennotiertesPieArt2Nr1a : Option Bool := none
  /-- Bisheriger Art.-3-Abs.-4-Großstatus (nur für die Vor-Omnibus-Fassungen mit Art. 3 Abs. 10 relevant). -/
  warBisherGrossArt3 : Option Bool := none
  /-- Bisheriger Art.-3-Abs.-1-Kleinststatus (für die historische KMU-Ausnahme mit Art. 3 Abs. 10 relevant!). -/
  warBisherKleinstArt3 : Option Bool := none
  jahrVorher : JahresKennzahlen := {}
  jahrAktuell : JahresKennzahlen := {}
deriving DecidableEq, Repr

/-- Informationsordnung auf `EinzelBerichtFallArt19a`. -/
def einzelBerichtFallVerfeinert (a b : EinzelBerichtFallArt19a) : Prop :=
  optionVerfeinert a.rechtsform b.rechtsform ∧
  optionVerfeinert a.crdArt2Abs5NationalBefreit b.crdArt2Abs5NationalBefreit ∧
  optionVerfeinert a.istBoersennotiertesPieArt2Nr1a b.istBoersennotiertesPieArt2Nr1a ∧
  optionVerfeinert a.warBisherGrossArt3 b.warBisherGrossArt3 ∧
  optionVerfeinert a.warBisherKleinstArt3 b.warBisherKleinstArt3 ∧
  jahresKennzahlenVerfeinert a.jahrVorher b.jahrVorher ∧
  jahresKennzahlenVerfeinert a.jahrAktuell b.jahrAktuell

/-- Art. 19a Abs. 1 RL 2013/34/EU: Einzel-Nachhaltigkeitsberichtspflicht **dem Grunde nach**
    (materieller Dauertatbestand ohne zeitliche Staffelung nach Art. 5 CSRD, ohne befristetes
    KMU-Opt-out nach Art. 19a Abs. 7 a. F. und ohne Konzernbefreiungen nach Abs. 9–10; für die
    vollständige geschäftsjahresbezogene Prüfung einschließlich Übergangsjahren `2024–2026` vgl.
    `berichtspflichtImGeschaeftsjahrArt5`).
    * Vor Omnibus I (`erstfassung2022` / `stopTheClock2025`): großes Unternehmen (Art. 3 Abs. 4
      i. V. m. Zwei-Jahres-Regel Art. 3 Abs. 10) **oder** kapitalmarktorientiertes KMU ohne
      Kleinstunternehmen (Art. 2 Nr. 1 Buchst. a i. V. m. Art. 3 Abs. 1 und **Art. 3 Abs. 10**!).
    * Nach Omnibus I (`omnibusI2026`): ausschließlich `> 450 000 000 EUR` Nettoumsatzerlöse **und**
      `> 1 000` Beschäftigte (mit expliziter Bezugsjahr-Lesart und **ohne** Art.-3-Abs.-10-Puffer!). -/
def art19aBerichtspflichtigDemGrundeNach (f : FassungCSRD)
    (lesart : LesartBezugsjahrOmnibusI) (fall : EinzelBerichtFallArt19a) : Ergebnis :=
  let rfOk :=
    rechtsformErfasstArt1 f lesart fall.rechtsform fall.crdArt2Abs5NationalBefreit
      fall.jahrAktuell fall.jahrVorher
  let schwellenOk :=
    match f with
    | .erstfassung2022 | .stopTheClock2025 =>
      let gross := istGrossNachArt3Abs10 fall.warBisherGrossArt3 fall.jahrVorher fall.jahrAktuell
      let kleinst := istKleinstNachArt3Abs10 fall.warBisherKleinstArt3 fall.jahrVorher fall.jahrAktuell
      let boersenKmu :=
        ergebnisUnd (optionBoolZuErgebnis fall.istBoersennotiertesPieArt2Nr1a)
          (ergebnisNicht kleinst)
      ergebnisOder gross boersenKmu
    | .omnibusI2026 =>
      erfuelltOmnibusISchwelle lesart fall.jahrAktuell fall.jahrVorher
  ergebnisUnd rfOk schwellenOk

/-- Sachverhalt zur Prüfung der konsolidierten Nachhaltigkeitsberichtspflicht dem Grunde nach
    (Art. 29a Abs. 1 und Abs. 7a). -/
structure KonzernBerichtFallArt29a where
  rechtsformMutter : Option RechtsformCSRD := none
  /-- Mitgliedstaatliche Befreiung nach Art. 1 Abs. 3 UAbs. 2 i. V. m.
      **Art. 2 Abs. 5 Nrn. 2–23 RL 2013/36/EU (CRD)**. -/
  crdArt2Abs5NationalBefreit : Option Bool := none
  istMutterunternehmen : Option Bool := none
  /-- Bisheriger Art.-3-Abs.-7-Großgruppenstatus (nur Vor-Omnibus mit Art. 3 Abs. 10). -/
  warBisherGrosseGruppeArt3 : Option Bool := none
  /-- Konsolidierte Kennzahlen der Gruppe (Art. 29a Abs. 1). -/
  gruppeVorher : JahresKennzahlen := {}
  gruppeAktuell : JahresKennzahlen := {}
  /-- **Einzelkennzahlen** des Mutterunternehmens (maßgeblich für den Sonderzugang nach
      Art. 1 Abs. 3 n. F., wenn das Mutterunternehmen außerhalb von Anhang I/II steht; bei
      Auslassung `{}` bleibt der Sonderzugang ehrlich `.offen`!). -/
  mutterEinzelVorher : JahresKennzahlen := {}
  mutterEinzelAktuell : JahresKennzahlen := {}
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
  optionVerfeinert a.crdArt2Abs5NationalBefreit b.crdArt2Abs5NationalBefreit ∧
  optionVerfeinert a.istMutterunternehmen b.istMutterunternehmen ∧
  optionVerfeinert a.warBisherGrosseGruppeArt3 b.warBisherGrosseGruppeArt3 ∧
  jahresKennzahlenVerfeinert a.gruppeVorher b.gruppeVorher ∧
  jahresKennzahlenVerfeinert a.gruppeAktuell b.gruppeAktuell ∧
  jahresKennzahlenVerfeinert a.mutterEinzelVorher b.mutterEinzelVorher ∧
  jahresKennzahlenVerfeinert a.mutterEinzelAktuell b.mutterEinzelAktuell ∧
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
    dem Grunde nach (ohne Befreiung für Zwischenmutterunternehmen nach Abs. 8–9).
    * **Getrennter Finanzunternehmens-Sonderzugang (`SR-2`):** Für Versicherungen und
      Kreditinstitute außerhalb von Anhang I/II prüft `rechtsformErfasstArt1` unter Omnibus I
      die **eigene Einzel-Doppelschwelle des Art. 1 Abs. 3 n. F.** anhand von `mutterEinzelAktuell`
      / `mutterEinzelVorher` und `lesartArt1Abs3` (in DE „während des vorangegangenen
      Geschäftsjahres“ — abweichend von Art. 29a Abs. 1, der in DE/EN/FR auf das laufende
      Geschäftsjahr abstellt!). Fehlen Einzeldaten des Mutterunternehmens, bleibt das Ergebnis
      ehrlich `.offen`. -/
def art29aBerichtspflichtigDemGrundeNach (f : FassungCSRD) (fall : KonzernBerichtFallArt29a)
    (lesartArt1Abs3 : LesartBezugsjahrOmnibusI := .laufendesGeschaeftsjahrEnFr) : Ergebnis :=
  let rfOk :=
    rechtsformErfasstArt1 f lesartArt1Abs3 fall.rechtsformMutter fall.crdArt2Abs5NationalBefreit
      fall.mutterEinzelAktuell fall.mutterEinzelVorher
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

theorem erfuelltOmnibusISchwelle_monoton (l : LesartBezugsjahrOmnibusI)
    {a₁ a₂ v₁ v₂ : JahresKennzahlen}
    (ha : jahresKennzahlenVerfeinert a₁ a₂) (hv : jahresKennzahlenVerfeinert v₁ v₂) :
    verfeinert (erfuelltOmnibusISchwelle l a₁ v₁) (erfuelltOmnibusISchwelle l a₂ v₂) := by
  cases l
  · exact ergebnisUnd_monoton (optionGroesserAls_monoton ha.2.1 _) (optionGroesserAls_monoton ha.2.2 _)
  · exact ergebnisUnd_monoton (optionGroesserAls_monoton ha.2.1 _) (optionGroesserAls_monoton hv.2.2 _)

theorem zugangUeberAnhangIOderII_monoton (f : FassungCSRD)
    {r₁ r₂ : Option RechtsformCSRD} (hr : optionVerfeinert r₁ r₂) :
    verfeinert (zugangUeberAnhangIOderII f r₁) (zugangUeberAnhangIOderII f r₂) := by
  rcases hr with rfl | rfl
  · exact Or.inl rfl
  · exact verfeinert_refl _

theorem sonderzugangFinanzunternehmenArt1Abs3_monoton (f : FassungCSRD)
    (l : LesartBezugsjahrOmnibusI)
    {r₁ r₂ : Option RechtsformCSRD} {c₁ c₂ : Option Bool}
    {a₁ a₂ v₁ v₂ : JahresKennzahlen}
    (hr : optionVerfeinert r₁ r₂) (hc : optionVerfeinert c₁ c₂)
    (ha : jahresKennzahlenVerfeinert a₁ a₂) (hv : jahresKennzahlenVerfeinert v₁ v₂) :
    verfeinert (sonderzugangFinanzunternehmenArt1Abs3 f l r₁ c₁ a₁ v₁)
      (sonderzugangFinanzunternehmenArt1Abs3 f l r₂ c₂ a₂ v₂) := by
  rcases hr with rfl | rfl
  · exact Or.inl rfl
  · cases r₁ with
    | none => exact Or.inl rfl
    | some rf =>
      cases rf <;> simp only [sonderzugangFinanzunternehmenArt1Abs3]
      · exact verfeinert_refl _
      · cases f
        · exact verfeinert_refl _
        · exact verfeinert_refl _
        · exact erfuelltOmnibusISchwelle_monoton l ha hv
      · cases f
        · exact optionBoolNichtZuErgebnis_monoton hc
        · exact optionBoolNichtZuErgebnis_monoton hc
        · exact ergebnisUnd_monoton (optionBoolNichtZuErgebnis_monoton hc)
            (erfuelltOmnibusISchwelle_monoton l ha hv)
      · exact verfeinert_refl _
      · exact verfeinert_refl _
      · exact verfeinert_refl _

theorem rechtsformErfasstArt1_monoton (f : FassungCSRD) (l : LesartBezugsjahrOmnibusI)
    {r₁ r₂ : Option RechtsformCSRD} {c₁ c₂ : Option Bool}
    {a₁ a₂ v₁ v₂ : JahresKennzahlen}
    (hr : optionVerfeinert r₁ r₂) (hc : optionVerfeinert c₁ c₂)
    (ha : jahresKennzahlenVerfeinert a₁ a₂) (hv : jahresKennzahlenVerfeinert v₁ v₂) :
    verfeinert (rechtsformErfasstArt1 f l r₁ c₁ a₁ v₁)
      (rechtsformErfasstArt1 f l r₂ c₂ a₂ v₂) := by
  rcases hr with rfl | rfl
  · exact Or.inl rfl
  · cases r₁ with
    | none => exact Or.inl rfl
    | some rf =>
      cases rf <;> simp only [rechtsformErfasstArt1]
      · exact optionBoolNichtZuErgebnis_monoton hc
      · exact sonderzugangFinanzunternehmenArt1Abs3_monoton f l (optionVerfeinert_refl _) hc ha hv
      · exact sonderzugangFinanzunternehmenArt1Abs3_monoton f l (optionVerfeinert_refl _) hc ha hv
      · exact verfeinert_refl _
      · exact verfeinert_refl _
      · exact verfeinert_refl _

theorem art19aBerichtspflichtig_monoton (f : FassungCSRD) (l : LesartBezugsjahrOmnibusI)
    {a b : EinzelBerichtFallArt19a} (h : einzelBerichtFallVerfeinert a b) :
    verfeinert (art19aBerichtspflichtigDemGrundeNach f l a)
      (art19aBerichtspflichtigDemGrundeNach f l b) := by
  rcases h with ⟨hrf, hcrd, hpie, hwar, hwkl, hv, ha⟩
  unfold art19aBerichtspflichtigDemGrundeNach
  apply ergebnisUnd_monoton (rechtsformErfasstArt1_monoton f l hrf hcrd ha hv)
  cases f
  · exact ergebnisOder_monoton (istGrossNachArt3Abs10_monoton hwar hv ha)
      (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hpie)
        (ergebnisNicht_monoton (istKleinstNachArt3Abs10_monoton hwkl hv ha)))
  · exact ergebnisOder_monoton (istGrossNachArt3Abs10_monoton hwar hv ha)
      (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hpie)
        (ergebnisNicht_monoton (istKleinstNachArt3Abs10_monoton hwkl hv ha)))
  · exact erfuelltOmnibusISchwelle_monoton l ha hv

theorem art29aBerichtspflichtig_monoton (f : FassungCSRD) (l : LesartBezugsjahrOmnibusI)
    {a b : KonzernBerichtFallArt29a} (h : konzernBerichtFallVerfeinert a b) :
    verfeinert (art29aBerichtspflichtigDemGrundeNach f a l)
      (art29aBerichtspflichtigDemGrundeNach f b l) := by
  rcases h with ⟨hrf, hcrd, hmut, hwar, hgv, hga, hmv, hma, hbet, hunab, hwaehl⟩
  unfold art29aBerichtspflichtigDemGrundeNach
  apply ergebnisUnd_monoton (rechtsformErfasstArt1_monoton f l hrf hcrd hma hmv)
  apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hmut)
  apply ergebnisUnd_monoton
  · cases f
    · exact istGrossNachArt3Abs10_monoton hwar hgv hga
    · exact istGrossNachArt3Abs10_monoton hwar hgv hga
    · exact erfuelltOmnibusISchwelle_monoton .laufendesGeschaeftsjahrEnFr hga hgv
  · apply ergebnisNicht_monoton
    cases f
    · exact verfeinert_refl .nein
    · exact verfeinert_refl .nein
    · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hbet)
        (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hunab)
          (optionBoolZuErgebnis_monoton hwaehl))

/-! ## Zeitliche Staffelung nach Art. 5 Abs. 2 CSRD (Wellen 1–4, Stop-the-Clock, Welle-1-Opt-out & einheitliche Geschäftsjahresprüfung) -/

/-- Stichtage des Art. 5 Abs. 2 CSRD und des Art. 19a Abs. 7 a. F. über alle drei Fassungen. -/
def stichtagWelle1Beginn : DatumZahl := 20240101
def stichtagWelle2Alt : DatumZahl := 20250101
def stichtagWelle1OptOutBeginn : DatumZahl := 20250101
def stichtagWelle3Alt : DatumZahl := 20260101
def stichtagWelle1EndeOmnibusI : DatumZahl := 20261231
def stichtagWelle2Neu : DatumZahl := 20270101
def stichtagWelle3StopTheClock : DatumZahl := 20280101
def stichtagWelle4Drittland : DatumZahl := 20280101
/-- Art. 19a Abs. 7 a. F. (`32022L2464`): KMU-Opt-out gilt nur für Geschäftsjahre vor dem `1. 1. 2028`. -/
def stichtagKmuOptOutEndeAlt : DatumZahl := 20280101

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

/-- **Reines Kalender-Zeitfenster** einer Anwendungswelle nach Art. 5 Abs. 2 CSRD (ohne materielle
    Schwellen- oder Opt-out-Prüfung!).
    * Unter Omnibus I gilt Welle 1 ausschließlich für Geschäftsjahre `20240101 .. 20261231`; ab
      `20270101` liefert `.welle1PieUeber500` zwingend `false` (ab 2027 greift allein Buchst. b!).
    * Welle 3 liefert unter Omnibus I stets `false` (gestrichen). -/
def zeitfensterWelleArt5 (f : FassungCSRD) (w : WelleCSRD) (geschaeftsjahrBeginn : DatumZahl) : Bool :=
  match f, w with
  | .omnibusI2026, .welle1PieUeber500 =>
    stichtagWelle1Beginn ≤ geschaeftsjahrBeginn && geschaeftsjahrBeginn ≤ stichtagWelle1EndeOmnibusI
  | _, _ =>
    match anwendungsbeginnWelleArt5 f w with
    | none => false
    | some start => geschaeftsjahrBeginn ≥ start

/-- **Art. 5 Abs. 2 Unterabs. 5 CSRD (Omnibus I):** Mitgliedstaatliches Welle-1-Opt-out für
    Geschäftsjahre, die zwischen dem `1. 1. 2025` und dem `31. 12. 2026` beginnen
    (Abgrenzung: Art. 5 Abs. 2 Unterabs. 4 regelt den Anwendungsbeginn für Art. 3).
    **Bezugsjahr (DE / EN / FR einheitlich):** In allen drei Sprachfassungen stellt Unterabs. 5
    ausschließlich auf die Kennzahlen des **laufenden Geschäftsjahres** ab („während des
    Geschäftsjahres“ / „during the financial year“ / „au cours de l'exercice“). Daher nimmt diese
    Funktion bewusst **keinen** Vorjahres- oder Lesart-Parameter entgegen!
    * Überschreitet das Unternehmen (bzw. die Gruppe) im laufenden Geschäftsjahr beide Omnibus-I-
      Schwellen (`> 450 Mio. EUR` und `> 1 000`), kann es nicht befreit werden (`.nein`).
    * Bleibt mindestens eine Schwelle im laufenden Geschäftsjahr unüberschritten, greift das
      Opt-out genau bei Ausübung durch den Mitgliedstaat (`some true` → `.ja`, `some false` → `.nein`,
      `none` → `.offen`). -/
def welle1OptOutGreiftArt5Abs2Uabs5 (f : FassungCSRD) (geschaeftsjahrBeginn : DatumZahl)
    (kennzahlenLaufendesJahr : JahresKennzahlen)
    (msNutztWelle1OptOut2025_2026 : Option Bool := none) : Ergebnis :=
  match f with
  | .erstfassung2022 | .stopTheClock2025 => .nein
  | .omnibusI2026 =>
    if geschaeftsjahrBeginn < stichtagWelle1OptOutBeginn ||
       geschaeftsjahrBeginn > stichtagWelle1EndeOmnibusI then .nein
    else
      let unterOmnibusSchwelleLaufend :=
        ergebnisNicht (erfuelltOmnibusISchwelle .laufendesGeschaeftsjahrEnFr kennzahlenLaufendesJahr {})
      ergebnisUnd unterOmnibusSchwelleLaufend
        (optionBoolZuErgebnis msNutztWelle1OptOut2025_2026)

theorem welle1OptOutGreiftArt5Abs2Uabs5_monoton (f : FassungCSRD) (d : DatumZahl)
    {k₁ k₂ : JahresKennzahlen} {o₁ o₂ : Option Bool}
    (hk : jahresKennzahlenVerfeinert k₁ k₂) (ho : optionVerfeinert o₁ o₂) :
    verfeinert (welle1OptOutGreiftArt5Abs2Uabs5 f d k₁ o₁)
      (welle1OptOutGreiftArt5Abs2Uabs5 f d k₂ o₂) := by
  cases f <;> simp only [welle1OptOutGreiftArt5Abs2Uabs5]
  · exact verfeinert_refl .nein
  · exact verfeinert_refl .nein
  · split
    · exact verfeinert_refl .nein
    · exact ergebnisUnd_monoton
        (ergebnisNicht_monoton (erfuelltOmnibusISchwelle_monoton .laufendesGeschaeftsjahrEnFr hk
          ⟨optionVerfeinert_refl _, optionVerfeinert_refl _, optionVerfeinert_refl _⟩))
        (optionBoolZuErgebnis_monoton ho)

/-- Regelungspfad im gestaffelten Anwendungsbereich des Art. 5 Abs. 2 CSRD:
    * `einzelUnternehmenArt19a`: Art. 5 Abs. 2 UAbs. 1 Buchst. a/b Ziff. i (Art. 19a RL 2013/34/EU;
      DE-Bezugsjahr-Divergenz in Buchst. b Ziff. i ab 2027).
    * `konzernMutterArt29a`: Art. 5 Abs. 2 UAbs. 1 Buchst. a/b Ziff. ii (Art. 29a RL 2013/34/EU;
      Konzern-Bezugsjahr in DE/EN/FR einheitlich laufendes Jahr; Art. 1 Abs. 3 ggf. gesondert).
    * `emittentEinzelTransparenzRL`: Art. 5 Abs. 2 UAbs. 3 Buchst. a/b Ziff. i (Art. 2 CSRD /
      RL 2004/109/EG; DE/EN/FR einheitlich laufendes Jahr).
    * `emittentKonzernTransparenzRL`: Art. 5 Abs. 2 UAbs. 3 Buchst. a/b Ziff. ii (Art. 2 CSRD /
      RL 2004/109/EG; DE/EN/FR einheitlich laufendes Jahr). -/
inductive BerichtspfadArt5 where
  | einzelUnternehmenArt19a
  | konzernMutterArt29a
  | emittentEinzelTransparenzRL
  | emittentKonzernTransparenzRL
deriving DecidableEq, Repr

/-- Ausführbare Zuordnung zum **Welle-1-Tatbestand** nach Art. 5 Abs. 2 UAbs. 1 Buchst. a Ziff. i–ii
    bzw. UAbs. 3 Buchst. a Ziff. i–ii CSRD: großes Unternehmen / große Gruppe nach Art. 3 Abs. 4/7
    i. V. m. Art. 3 Abs. 10 **und** PIE nach Art. 2 Nr. 1 (bzw. Emittent nach RL 2004/109/EG) **und**
    `> 500` durchschnittlich während des Geschäftsjahres Beschäftigte (`schwelleWelle1Beschaeftigte`). -/
def erfuelltWelle1TatbestandArt5Abs2a (istPieOderEmittent : Option Bool)
    (warBisherGrossArt3 : Option Bool) (vorjahrKennzahlen aktuellKennzahlen : JahresKennzahlen) : Ergebnis :=
  let gross := istGrossNachArt3Abs10 warBisherGrossArt3 vorjahrKennzahlen aktuellKennzahlen
  let ueber500 := optionGroesserAls aktuellKennzahlen.beschaeftigteDurchschnitt schwelleWelle1Beschaeftigte
  ergebnisUnd (optionBoolZuErgebnis istPieOderEmittent) (ergebnisUnd gross ueber500)

theorem erfuelltWelle1TatbestandArt5Abs2a_monoton
    {p₁ p₂ g₁ g₂ : Option Bool} {v₁ v₂ a₁ a₂ : JahresKennzahlen}
    (hp : optionVerfeinert p₁ p₂) (hg : optionVerfeinert g₁ g₂)
    (hv : jahresKennzahlenVerfeinert v₁ v₂) (ha : jahresKennzahlenVerfeinert a₁ a₂) :
    verfeinert (erfuelltWelle1TatbestandArt5Abs2a p₁ g₁ v₁ a₁)
      (erfuelltWelle1TatbestandArt5Abs2a p₂ g₂ v₂ a₂) :=
  ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hp)
    (ergebnisUnd_monoton (istGrossNachArt3Abs10_monoton hg hv ha)
      (optionGroesserAls_monoton ha.2.2 _))

/-- Einheitlicher Sachverhalt zur konsistenten zeitlich-materiellen Prüfung der
    Nachhaltigkeitsberichtspflicht in einem konkreten Geschäftsjahr nach Art. 5 Abs. 2 CSRD
    i. V. m. Art. 19a / Art. 29a RL 2013/34/EU bzw. Art. 2 CSRD (Transparenz-RL 2004/109/EG).
    Trennt sauber zwischen Übergangszeitraum `2024–2026` (ursprünglicher Welle-1-Tatbestand `> 500`
    + laufendes Welle-1-Opt-out `2025–2026`) und Dauerregime `2027+` (getrennt nach Einzel-,
    Konzern- und Emittentenpfad) sowie dem historischen KMU-Opt-out nach Art. 19a Abs. 7 a. F.
    vor dem `1. 1. 2028`. -/
structure GeschaeftsjahrBerichtFall where
  pfad : BerichtspfadArt5
  geschaeftsjahrBeginn : DatumZahl
  rechtsform : Option RechtsformCSRD := none
  /-- Nationale Befreiung nach Art. 1 Abs. 3 UAbs. 2 i. V. m. Art. 2 Abs. 5 Nrn. 2–23 RL 2013/36/EU (CRD). -/
  crdArt2Abs5NationalBefreit : Option Bool := none
  /-- Unternehmen von öffentlichem Interesse nach Art. 2 Nr. 1 RL 2013/34/EU (alle Buchst. a–d; für Welle 1). -/
  istPieArt2Nr1 : Option Bool := none
  /-- Kapitalmarktorientiertes PIE nach Art. 2 Nr. 1 Buchst. a (für historische KMU-Pflicht & Art. 19a Abs. 7 a. F.). -/
  istBoersennotiertesPieArt2Nr1a : Option Bool := none
  /-- Emittent i. S. d. Art. 2 Abs. 1 Buchst. d RL 2004/109/EG (für Art. 5 Abs. 2 UAbs. 3). -/
  istEmittentTransparenzRL : Option Bool := none
  /-- Ist Mutterunternehmen einer Gruppe (für Konzernpfade). -/
  istMutterunternehmen : Option Bool := none
  /-- Bisheriger Großstatus (Art. 3 Abs. 4 bzw. Abs. 7 i. V. m. Art. 3 Abs. 10). -/
  warBisherGrossArt3 : Option Bool := none
  /-- Bisheriger Kleinststatus (Art. 3 Abs. 1 i. V. m. Art. 3 Abs. 10). -/
  warBisherKleinstArt3 : Option Bool := none
  /-- Kennzahlen des Unternehmens (Einzelpfade) bzw. der Gruppe (Konzernpfade). -/
  vorjahrKennzahlen : JahresKennzahlen := {}
  aktuellKennzahlen : JahresKennzahlen := {}
  /-- Bei Konzernpfaden ab 2027 unter Omnibus I: Einzelkennzahlen des Mutterunternehmens für
      den Finanzunternehmens-Sonderzugang nach Art. 1 Abs. 3 n. F. -/
  mutterEinzelVorjahr : JahresKennzahlen := {}
  mutterEinzelAktuell : JahresKennzahlen := {}
  /-- Art. 29a Abs. 7a (Omnibus I): Beteiligungsgesellschafts-Opt-out im Konzernpfad. -/
  istBeteiligungsgesellschaftArt2Nr15 : Option Bool := none
  tochterGeschaeftsmodelleUnabhaengig : Option Bool := none
  waehltHoldingBefreiungArt29aAbs7a : Option Bool := none
  /-- Art. 5 Abs. 2 UAbs. 5 (Omnibus I): Mitgliedstaatliches Welle-1-Opt-out für `2025–2026`. -/
  msNutztWelle1OptOut2025_2026 : Option Bool := none
  /-- Art. 19a Abs. 7 a. F. (`32022L2464`): KMU-Wahlrecht zur Nichtaufnahme für Geschäftsjahre
      vor dem `1. 1. 2028`. -/
  waehltKmuOptOutArt19aAbs7Alt : Option Bool := none
deriving DecidableEq, Repr

/-- Informationsordnung auf `GeschaeftsjahrBerichtFall` (bei gleichem Pfad und Geschäftsjahresbeginn). -/
def geschaeftsjahrBerichtFallVerfeinert (a b : GeschaeftsjahrBerichtFall) : Prop :=
  a.pfad = b.pfad ∧
  a.geschaeftsjahrBeginn = b.geschaeftsjahrBeginn ∧
  optionVerfeinert a.rechtsform b.rechtsform ∧
  optionVerfeinert a.crdArt2Abs5NationalBefreit b.crdArt2Abs5NationalBefreit ∧
  optionVerfeinert a.istPieArt2Nr1 b.istPieArt2Nr1 ∧
  optionVerfeinert a.istBoersennotiertesPieArt2Nr1a b.istBoersennotiertesPieArt2Nr1a ∧
  optionVerfeinert a.istEmittentTransparenzRL b.istEmittentTransparenzRL ∧
  optionVerfeinert a.istMutterunternehmen b.istMutterunternehmen ∧
  optionVerfeinert a.warBisherGrossArt3 b.warBisherGrossArt3 ∧
  optionVerfeinert a.warBisherKleinstArt3 b.warBisherKleinstArt3 ∧
  jahresKennzahlenVerfeinert a.vorjahrKennzahlen b.vorjahrKennzahlen ∧
  jahresKennzahlenVerfeinert a.aktuellKennzahlen b.aktuellKennzahlen ∧
  jahresKennzahlenVerfeinert a.mutterEinzelVorjahr b.mutterEinzelVorjahr ∧
  jahresKennzahlenVerfeinert a.mutterEinzelAktuell b.mutterEinzelAktuell ∧
  optionVerfeinert a.istBeteiligungsgesellschaftArt2Nr15 b.istBeteiligungsgesellschaftArt2Nr15 ∧
  optionVerfeinert a.tochterGeschaeftsmodelleUnabhaengig b.tochterGeschaeftsmodelleUnabhaengig ∧
  optionVerfeinert a.waehltHoldingBefreiungArt29aAbs7a b.waehltHoldingBefreiungArt29aAbs7a ∧
  optionVerfeinert a.msNutztWelle1OptOut2025_2026 b.msNutztWelle1OptOut2025_2026 ∧
  optionVerfeinert a.waehltKmuOptOutArt19aAbs7Alt b.waehltKmuOptOutArt19aAbs7Alt

/-- **Einheitliche zeitlich-materielle Berichtspflichtprüfung nach Art. 5 Abs. 2 CSRD (`SR-1`):**
    Führt Zeitfenster und materielle Pflicht widerspruchsfrei zusammen (ohne Konzernbefreiungen
    nach Art. 19a Abs. 9–10 / Art. 29a Abs. 8–9):
    * **Omnibus I (`2024–2026`):** Wendet den ursprünglichen **Welle-1-Tatbestand (`> 500`, großes
      PIE / großer Emittent)** an; für `2025–2026` prüft `welle1OptOutGreiftArt5Abs2Uabs5` das
      mitgliedstaatliche Entlastungswahlrecht (Art. 5 Abs. 2 Unterabs. 5) strikt anhand der
      **laufenden** Jahreskennzahlen. Bei Bilanz-RL-Pfaden in `2024–2026` gilt noch der vor-2027er
      Rechtsformzugang für Art. 1 Abs. 3 (bei geltender EFSF-, OGAW- und AIF-Bereichsausnahme des
      Art. 1 Abs. 4 sowie CRD-Art.-2-Abs.-5-Ausnahme nach Art. 1 Abs. 3 UAbs. 2 für
      `.kreditinstitutArt1Abs3b` und als `.anhangIOderII` organisierte Institute — nicht für reine
      Versicherungsunternehmen `.versicherungsunternehmenArt1Abs3a` oder `.efsf`).
    * **Omnibus I (`2027+`):** Trennt exakt zwischen
      - Einzelunternehmen (`Art. 19a` / `Art. 5 Abs. 2 UAbs. 1 Buchst. b Ziff. i`, mit `lesart`),
      - Konzernmutter (`Art. 29a` / `Art. 5 Abs. 2 UAbs. 1 Buchst. b Ziff. ii`, Konzern laufendes
        Jahr, Art. 1 Abs. 3 mit `mutterEinzel*` & `lesart`, plus Holding-Opt-out Art. 29a Abs. 7a),
      - Einzel-Emittent (`Art. 5 Abs. 2 UAbs. 3 Buchst. b Ziff. i`, DE/EN/FR laufendes Jahr),
      - Konzern-Emittent (`Art. 5 Abs. 2 UAbs. 3 Buchst. b Ziff. ii`, DE/EN/FR laufendes Jahr, plus
        Holding-Opt-out Art. 29a Abs. 7a).
    * **Erstfassung 2022 & Stop-the-Clock 2025:** Prüft Welle 1 (`2024+`), Welle 2 (`2025+` bzw.
      `2027+`) und Welle 3 (`2026+` bzw. `2028+`) einschließlich des befristeten KMU-Opt-outs nach
      **Art. 19a Abs. 7 a. F.** vor dem `1. 1. 2028`. -/
def berichtspflichtImGeschaeftsjahrArt5 (f : FassungCSRD)
    (lesart : LesartBezugsjahrOmnibusI) (fall : GeschaeftsjahrBerichtFall) : Ergebnis :=
  let d := fall.geschaeftsjahrBeginn
  if d < stichtagWelle1Beginn then .nein
  else
    let rfHistorischOderUebergang :=
      match fall.rechtsform with
      | none => .offen
      | some .anhangIOderII => optionBoolNichtZuErgebnis fall.crdArt2Abs5NationalBefreit
      | some .versicherungsunternehmenArt1Abs3a => .ja
      | some .kreditinstitutArt1Abs3b => optionBoolNichtZuErgebnis fall.crdArt2Abs5NationalBefreit
      | some .efsf =>
        match f with
        | .omnibusI2026 => .nein
        | .erstfassung2022 | .stopTheClock2025 => .ja
      | some .finanzproduktArt1Abs4OgawAif | some .sonstigeNichtErfasst => .nein
    let holdingOptOut :=
      match f with
      | .erstfassung2022 | .stopTheClock2025 => .nein
      | .omnibusI2026 =>
        ergebnisUnd (optionBoolZuErgebnis fall.istBeteiligungsgesellschaftArt2Nr15)
          (ergebnisUnd (optionBoolZuErgebnis fall.tochterGeschaeftsmodelleUnabhaengig)
            (optionBoolZuErgebnis fall.waehltHoldingBefreiungArt29aAbs7a))
    match f with
    | .omnibusI2026 =>
      if d ≤ stichtagWelle1EndeOmnibusI then
        -- 2024–2026: Ursprünglicher Welle-1-Tatbestand (> 500) + laufendes Opt-out 2025–2026 (UAbs. 5)
        let optOut :=
          welle1OptOutGreiftArt5Abs2Uabs5 .omnibusI2026 d fall.aktuellKennzahlen
            fall.msNutztWelle1OptOut2025_2026
        let welle1Basis :=
          match fall.pfad with
          | .einzelUnternehmenArt19a =>
            ergebnisUnd rfHistorischOderUebergang
              (erfuelltWelle1TatbestandArt5Abs2a fall.istPieArt2Nr1 fall.warBisherGrossArt3
                fall.vorjahrKennzahlen fall.aktuellKennzahlen)
          | .konzernMutterArt29a =>
            ergebnisUnd rfHistorischOderUebergang
              (ergebnisUnd (optionBoolZuErgebnis fall.istMutterunternehmen)
                (erfuelltWelle1TatbestandArt5Abs2a fall.istPieArt2Nr1 fall.warBisherGrossArt3
                  fall.vorjahrKennzahlen fall.aktuellKennzahlen))
          | .emittentEinzelTransparenzRL =>
            erfuelltWelle1TatbestandArt5Abs2a fall.istEmittentTransparenzRL fall.warBisherGrossArt3
              fall.vorjahrKennzahlen fall.aktuellKennzahlen
          | .emittentKonzernTransparenzRL =>
            ergebnisUnd (optionBoolZuErgebnis fall.istMutterunternehmen)
              (erfuelltWelle1TatbestandArt5Abs2a fall.istEmittentTransparenzRL fall.warBisherGrossArt3
                fall.vorjahrKennzahlen fall.aktuellKennzahlen)
        ergebnisUnd welle1Basis (ergebnisNicht optOut)
      else
        -- Ab 1. 1. 2027: Omnibus-I-Dauerregime getrennt nach Einzel-, Konzern- und Emittentenpfad
        match fall.pfad with
        | .einzelUnternehmenArt19a =>
          art19aBerichtspflichtigDemGrundeNach .omnibusI2026 lesart
            { rechtsform := fall.rechtsform
              crdArt2Abs5NationalBefreit := fall.crdArt2Abs5NationalBefreit
              jahrVorher := fall.vorjahrKennzahlen
              jahrAktuell := fall.aktuellKennzahlen }
        | .konzernMutterArt29a =>
          art29aBerichtspflichtigDemGrundeNach .omnibusI2026
            { rechtsformMutter := fall.rechtsform
              crdArt2Abs5NationalBefreit := fall.crdArt2Abs5NationalBefreit
              istMutterunternehmen := fall.istMutterunternehmen
              gruppeVorher := fall.vorjahrKennzahlen
              gruppeAktuell := fall.aktuellKennzahlen
              mutterEinzelVorher := fall.mutterEinzelVorjahr
              mutterEinzelAktuell := fall.mutterEinzelAktuell
              istBeteiligungsgesellschaftArt2Nr15 := fall.istBeteiligungsgesellschaftArt2Nr15
              tochterGeschaeftsmodelleUnabhaengig := fall.tochterGeschaeftsmodelleUnabhaengig
              waehltHoldingBefreiungArt29aAbs7a := fall.waehltHoldingBefreiungArt29aAbs7a }
            lesart
        | .emittentEinzelTransparenzRL =>
          -- Art. 5 Abs. 2 UAbs. 3 Buchst. b Ziff. i: DE, EN und FR einheitlich laufendes Geschäftsjahr!
          ergebnisUnd (optionBoolZuErgebnis fall.istEmittentTransparenzRL)
            (erfuelltOmnibusISchwelle .laufendesGeschaeftsjahrEnFr fall.aktuellKennzahlen fall.vorjahrKennzahlen)
        | .emittentKonzernTransparenzRL =>
          -- Art. 5 Abs. 2 UAbs. 3 Buchst. b Ziff. ii: DE, EN und FR einheitlich laufendes Geschäftsjahr!
          ergebnisUnd (optionBoolZuErgebnis fall.istEmittentTransparenzRL)
            (ergebnisUnd (optionBoolZuErgebnis fall.istMutterunternehmen)
              (ergebnisUnd
                (erfuelltOmnibusISchwelle .laufendesGeschaeftsjahrEnFr fall.aktuellKennzahlen fall.vorjahrKennzahlen)
                (ergebnisNicht holdingOptOut)))
    | .erstfassung2022 | .stopTheClock2025 =>
      let w2Aktiv := zeitfensterWelleArt5 f .welle2GrosseBzwOmnibus d
      let w3Aktiv := zeitfensterWelleArt5 f .welle3BoersenKmuUndSnci d
      let gross := istGrossNachArt3Abs10 fall.warBisherGrossArt3 fall.vorjahrKennzahlen fall.aktuellKennzahlen
      let kleinst := istKleinstNachArt3Abs10 fall.warBisherKleinstArt3 fall.vorjahrKennzahlen fall.aktuellKennzahlen
      let kmuOptOut :=
        if d < stichtagKmuOptOutEndeAlt then optionBoolZuErgebnis fall.waehltKmuOptOutArt19aAbs7Alt
        else .nein
      match fall.pfad with
      | .einzelUnternehmenArt19a =>
        let w1 := erfuelltWelle1TatbestandArt5Abs2a fall.istPieArt2Nr1 fall.warBisherGrossArt3
          fall.vorjahrKennzahlen fall.aktuellKennzahlen
        let w2 := if w2Aktiv then gross else .nein
        let w3 :=
          if w3Aktiv then
            ergebnisUnd (optionBoolZuErgebnis fall.istBoersennotiertesPieArt2Nr1a)
              (ergebnisUnd (ergebnisNicht kleinst) (ergebnisNicht kmuOptOut))
          else .nein
        ergebnisUnd rfHistorischOderUebergang (ergebnisOder w1 (ergebnisOder w2 w3))
      | .konzernMutterArt29a =>
        let w1 := erfuelltWelle1TatbestandArt5Abs2a fall.istPieArt2Nr1 fall.warBisherGrossArt3
          fall.vorjahrKennzahlen fall.aktuellKennzahlen
        let w2 := if w2Aktiv then gross else .nein
        ergebnisUnd rfHistorischOderUebergang
          (ergebnisUnd (optionBoolZuErgebnis fall.istMutterunternehmen) (ergebnisOder w1 w2))
      | .emittentEinzelTransparenzRL =>
        let emOk := optionBoolZuErgebnis fall.istEmittentTransparenzRL
        let w1 := erfuelltWelle1TatbestandArt5Abs2a fall.istEmittentTransparenzRL fall.warBisherGrossArt3
          fall.vorjahrKennzahlen fall.aktuellKennzahlen
        let w2 := if w2Aktiv then ergebnisUnd emOk gross else .nein
        let w3 :=
          if w3Aktiv then
            ergebnisUnd emOk (ergebnisUnd (ergebnisNicht kleinst) (ergebnisNicht kmuOptOut))
          else .nein
        ergebnisOder w1 (ergebnisOder w2 w3)
      | .emittentKonzernTransparenzRL =>
        let emOk := optionBoolZuErgebnis fall.istEmittentTransparenzRL
        let w1 := erfuelltWelle1TatbestandArt5Abs2a fall.istEmittentTransparenzRL fall.warBisherGrossArt3
          fall.vorjahrKennzahlen fall.aktuellKennzahlen
        let w2 := if w2Aktiv then ergebnisUnd emOk gross else .nein
        ergebnisUnd (optionBoolZuErgebnis fall.istMutterunternehmen) (ergebnisOder w1 w2)

theorem berichtspflichtImGeschaeftsjahrArt5_monoton (f : FassungCSRD)
    (l : LesartBezugsjahrOmnibusI) {a b : GeschaeftsjahrBerichtFall}
    (h : geschaeftsjahrBerichtFallVerfeinert a b) :
    verfeinert (berichtspflichtImGeschaeftsjahrArt5 f l a)
      (berichtspflichtImGeschaeftsjahrArt5 f l b) := by
  rcases h with ⟨hpf, hd, hrf, hcrd, hpie, hpie1a, hem, hmut, hwg, hwk, hv, ha, hmv, hma, hbet, hunab, hwaehl, hopt, hkmu⟩
  unfold berichtspflichtImGeschaeftsjahrArt5
  dsimp only
  rw [hd]
  split
  · exact verfeinert_refl .nein
  · have hrfHist :
        verfeinert
          (match a.rechtsform with
           | none => .offen
           | some .anhangIOderII => optionBoolNichtZuErgebnis a.crdArt2Abs5NationalBefreit
           | some .versicherungsunternehmenArt1Abs3a => .ja
           | some .kreditinstitutArt1Abs3b => optionBoolNichtZuErgebnis a.crdArt2Abs5NationalBefreit
           | some .efsf =>
             match f with
             | .omnibusI2026 => .nein
             | .erstfassung2022 | .stopTheClock2025 => .ja
           | some .finanzproduktArt1Abs4OgawAif | some .sonstigeNichtErfasst => .nein)
          (match b.rechtsform with
           | none => .offen
           | some .anhangIOderII => optionBoolNichtZuErgebnis b.crdArt2Abs5NationalBefreit
           | some .versicherungsunternehmenArt1Abs3a => .ja
           | some .kreditinstitutArt1Abs3b => optionBoolNichtZuErgebnis b.crdArt2Abs5NationalBefreit
           | some .efsf =>
             match f with
             | .omnibusI2026 => .nein
             | .erstfassung2022 | .stopTheClock2025 => .ja
           | some .finanzproduktArt1Abs4OgawAif | some .sonstigeNichtErfasst => .nein) := by
      rcases hrf with hnone | heq
      · rw [hnone]; exact Or.inl rfl
      · rw [heq]
        cases b.rechtsform with
        | none => exact Or.inl rfl
        | some rf =>
          cases rf
          · exact optionBoolNichtZuErgebnis_monoton hcrd
          · exact verfeinert_refl _
          · exact optionBoolNichtZuErgebnis_monoton hcrd
          · exact verfeinert_refl _
          · exact verfeinert_refl _
          · exact verfeinert_refl _
    have hHold :
        verfeinert
          (match f with
           | .erstfassung2022 | .stopTheClock2025 => .nein
           | .omnibusI2026 =>
             ergebnisUnd (optionBoolZuErgebnis a.istBeteiligungsgesellschaftArt2Nr15)
               (ergebnisUnd (optionBoolZuErgebnis a.tochterGeschaeftsmodelleUnabhaengig)
                 (optionBoolZuErgebnis a.waehltHoldingBefreiungArt29aAbs7a)))
          (match f with
           | .erstfassung2022 | .stopTheClock2025 => .nein
           | .omnibusI2026 =>
             ergebnisUnd (optionBoolZuErgebnis b.istBeteiligungsgesellschaftArt2Nr15)
               (ergebnisUnd (optionBoolZuErgebnis b.tochterGeschaeftsmodelleUnabhaengig)
                 (optionBoolZuErgebnis b.waehltHoldingBefreiungArt29aAbs7a))) := by
      cases f
      · exact verfeinert_refl .nein
      · exact verfeinert_refl .nein
      · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hbet)
          (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hunab)
            (optionBoolZuErgebnis_monoton hwaehl))
    have hGross := istGrossNachArt3Abs10_monoton hwg hv ha
    have hKleinst := istKleinstNachArt3Abs10_monoton hwk hv ha
    have hW1Pie := erfuelltWelle1TatbestandArt5Abs2a_monoton hpie hwg hv ha
    have hW1Em := erfuelltWelle1TatbestandArt5Abs2a_monoton hem hwg hv ha
    cases f
    · rw [hpf]
      cases b.pfad <;> dsimp only
      · apply ergebnisUnd_monoton hrfHist
        apply ergebnisOder_monoton hW1Pie
        apply ergebnisOder_monoton
        · split
          · exact hGross
          · exact verfeinert_refl .nein
        · split
          · apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hpie1a)
            apply ergebnisUnd_monoton (ergebnisNicht_monoton hKleinst)
            apply ergebnisNicht_monoton
            split
            · exact optionBoolZuErgebnis_monoton hkmu
            · exact verfeinert_refl .nein
          · exact verfeinert_refl .nein
      · apply ergebnisUnd_monoton hrfHist
        apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hmut)
        apply ergebnisOder_monoton hW1Pie
        split
        · exact hGross
        · exact verfeinert_refl .nein
      · apply ergebnisOder_monoton hW1Em
        apply ergebnisOder_monoton
        · split
          · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hem) hGross
          · exact verfeinert_refl .nein
        · split
          · apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hem)
            apply ergebnisUnd_monoton (ergebnisNicht_monoton hKleinst)
            apply ergebnisNicht_monoton
            split
            · exact optionBoolZuErgebnis_monoton hkmu
            · exact verfeinert_refl .nein
          · exact verfeinert_refl .nein
      · apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hmut)
        apply ergebnisOder_monoton hW1Em
        split
        · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hem) hGross
        · exact verfeinert_refl .nein
    · rw [hpf]
      cases b.pfad <;> dsimp only
      · apply ergebnisUnd_monoton hrfHist
        apply ergebnisOder_monoton hW1Pie
        apply ergebnisOder_monoton
        · split
          · exact hGross
          · exact verfeinert_refl .nein
        · split
          · apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hpie1a)
            apply ergebnisUnd_monoton (ergebnisNicht_monoton hKleinst)
            apply ergebnisNicht_monoton
            split
            · exact optionBoolZuErgebnis_monoton hkmu
            · exact verfeinert_refl .nein
          · exact verfeinert_refl .nein
      · apply ergebnisUnd_monoton hrfHist
        apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hmut)
        apply ergebnisOder_monoton hW1Pie
        split
        · exact hGross
        · exact verfeinert_refl .nein
      · apply ergebnisOder_monoton hW1Em
        apply ergebnisOder_monoton
        · split
          · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hem) hGross
          · exact verfeinert_refl .nein
        · split
          · apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hem)
            apply ergebnisUnd_monoton (ergebnisNicht_monoton hKleinst)
            apply ergebnisNicht_monoton
            split
            · exact optionBoolZuErgebnis_monoton hkmu
            · exact verfeinert_refl .nein
          · exact verfeinert_refl .nein
      · apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hmut)
        apply ergebnisOder_monoton hW1Em
        split
        · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hem) hGross
        · exact verfeinert_refl .nein
    · dsimp only
      split
      · apply ergebnisUnd_monoton
        · rw [hpf]
          cases b.pfad <;> dsimp only
          · exact ergebnisUnd_monoton hrfHist hW1Pie
          · exact ergebnisUnd_monoton hrfHist (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hmut) hW1Pie)
          · exact hW1Em
          · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hmut) hW1Em
        · exact ergebnisNicht_monoton (welle1OptOutGreiftArt5Abs2Uabs5_monoton .omnibusI2026 _ ha hopt)
      · rw [hpf]
        cases b.pfad <;> dsimp only
        · exact art19aBerichtspflichtig_monoton .omnibusI2026 l
            ⟨hrf, hcrd, optionVerfeinert_refl _, optionVerfeinert_refl _, optionVerfeinert_refl _, hv, ha⟩
        · exact art29aBerichtspflichtig_monoton .omnibusI2026 l
            ⟨hrf, hcrd, hmut, optionVerfeinert_refl _, hv, ha, hmv, hma, hbet, hunab, hwaehl⟩
        · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hem)
            (erfuelltOmnibusISchwelle_monoton .laufendesGeschaeftsjahrEnFr ha hv)
        · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hem)
            (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hmut)
              (ergebnisUnd_monoton
                (erfuelltOmnibusISchwelle_monoton .laufendesGeschaeftsjahrEnFr ha hv)
                (ergebnisNicht_monoton hHold)))

/-- Beidseitige Stichtags-Grenzbeweise für Art. 5 Abs. 2 CSRD (`zeitfensterWelleArt5`,
    `welle1OptOutGreiftArt5Abs2Uabs5` und einheitliche Geschäftsjahresprüfung
    `berichtspflichtImGeschaeftsjahrArt5` über `2024–2026`, `2027+` sowie Art. 19a Abs. 7 a. F.). -/
theorem art5_staffelung_grenzen :
    -- Reine Kalender-Zeitfenster über alle drei Fassungen und Wellen
    zeitfensterWelleArt5 .erstfassung2022 .welle1PieUeber500 20231231 = false ∧
    zeitfensterWelleArt5 .erstfassung2022 .welle1PieUeber500 20240101 = true ∧
    zeitfensterWelleArt5 .erstfassung2022 .welle2GrosseBzwOmnibus 20241231 = false ∧
    zeitfensterWelleArt5 .erstfassung2022 .welle2GrosseBzwOmnibus 20250101 = true ∧
    zeitfensterWelleArt5 .erstfassung2022 .welle3BoersenKmuUndSnci 20251231 = false ∧
    zeitfensterWelleArt5 .erstfassung2022 .welle3BoersenKmuUndSnci 20260101 = true ∧
    zeitfensterWelleArt5 .stopTheClock2025 .welle2GrosseBzwOmnibus 20261231 = false ∧
    zeitfensterWelleArt5 .stopTheClock2025 .welle2GrosseBzwOmnibus 20270101 = true ∧
    zeitfensterWelleArt5 .stopTheClock2025 .welle3BoersenKmuUndSnci 20271231 = false ∧
    zeitfensterWelleArt5 .stopTheClock2025 .welle3BoersenKmuUndSnci 20280101 = true ∧
    zeitfensterWelleArt5 .omnibusI2026 .welle3BoersenKmuUndSnci 20280101 = false ∧
    zeitfensterWelleArt5 .omnibusI2026 .welle1PieUeber500 20261231 = true ∧
    zeitfensterWelleArt5 .omnibusI2026 .welle1PieUeber500 20270101 = false ∧
    zeitfensterWelleArt5 .omnibusI2026 .welle2GrosseBzwOmnibus 20261231 = false ∧
    zeitfensterWelleArt5 .omnibusI2026 .welle2GrosseBzwOmnibus 20270101 = true ∧
    zeitfensterWelleArt5 .omnibusI2026 .welle4DrittlandArt40a 20271231 = false ∧
    zeitfensterWelleArt5 .omnibusI2026 .welle4DrittlandArt40a 20280101 = true ∧
    -- Welle-1-Opt-out Art. 5 Abs. 2 Unterabs. 5 (ausschließlich laufendes Geschäftsjahr)
    welle1OptOutGreiftArt5Abs2Uabs5 .omnibusI2026 20240101 ⟨none, some 200_000_000, some 600⟩ (some true) = .nein ∧
    welle1OptOutGreiftArt5Abs2Uabs5 .omnibusI2026 20250101 ⟨none, some 200_000_000, some 600⟩ (some true) = .ja ∧
    welle1OptOutGreiftArt5Abs2Uabs5 .omnibusI2026 20250101 ⟨none, some 200_000_000, some 600⟩ (some false) = .nein ∧
    welle1OptOutGreiftArt5Abs2Uabs5 .omnibusI2026 20250101 ⟨none, some 200_000_000, some 600⟩ none = .offen ∧
    welle1OptOutGreiftArt5Abs2Uabs5 .omnibusI2026 20250101 ⟨none, some 500_000_000, some 1_100⟩ (some true) = .nein ∧
    -- Einheitliche Geschäftsjahresprüfung (SR-1): Welle-1-PIE (600 Besch., 200 Mio. EUR)
    -- 2024 pflichtig, 2025 ohne Opt-out pflichtig, 2025 mit Opt-out befreit, ab 2027 entfallen!
    (let welle1Fall : GeschaeftsjahrBerichtFall :=
       { pfad := .einzelUnternehmenArt19a,
         geschaeftsjahrBeginn := 20250101,
         rechtsform := some .anhangIOderII,
         crdArt2Abs5NationalBefreit := some false,
         istPieArt2Nr1 := some true,
         warBisherGrossArt3 := some true,
         vorjahrKennzahlen := ⟨some 100_000_000, some 200_000_000, some 600⟩,
         aktuellKennzahlen := ⟨some 100_000_000, some 200_000_000, some 600⟩,
         msNutztWelle1OptOut2025_2026 := some false }
     berichtspflichtImGeschaeftsjahrArt5 .omnibusI2026 .laufendesGeschaeftsjahrEnFr
       { welle1Fall with geschaeftsjahrBeginn := 20240101, msNutztWelle1OptOut2025_2026 := some true } = .ja ∧
     berichtspflichtImGeschaeftsjahrArt5 .omnibusI2026 .laufendesGeschaeftsjahrEnFr
       welle1Fall = .ja ∧
     berichtspflichtImGeschaeftsjahrArt5 .omnibusI2026 .laufendesGeschaeftsjahrEnFr
       { welle1Fall with msNutztWelle1OptOut2025_2026 := some true } = .nein ∧
     berichtspflichtImGeschaeftsjahrArt5 .omnibusI2026 .laufendesGeschaeftsjahrEnFr
       { welle1Fall with geschaeftsjahrBeginn := 20270101 } = .nein) ∧
    -- Erstfassung 2022: Börsennotiertes KMU-Opt-out nach Art. 19a Abs. 7 a. F. vor 1. 1. 2028
    (let kmuFall : GeschaeftsjahrBerichtFall :=
       { pfad := .einzelUnternehmenArt19a,
         geschaeftsjahrBeginn := 20260101,
         rechtsform := some .anhangIOderII,
         crdArt2Abs5NationalBefreit := some false,
         istPieArt2Nr1 := some true,
         istBoersennotiertesPieArt2Nr1a := some true,
         warBisherGrossArt3 := some false,
         warBisherKleinstArt3 := some false,
         vorjahrKennzahlen := ⟨some 10_000_000, some 20_000_000, some 100⟩,
         aktuellKennzahlen := ⟨some 10_000_000, some 20_000_000, some 100⟩,
         waehltKmuOptOutArt19aAbs7Alt := some true }
     berichtspflichtImGeschaeftsjahrArt5 .erstfassung2022 .laufendesGeschaeftsjahrEnFr kmuFall = .nein ∧
     berichtspflichtImGeschaeftsjahrArt5 .erstfassung2022 .laufendesGeschaeftsjahrEnFr
       { kmuFall with waehltKmuOptOutArt19aAbs7Alt := some false } = .ja ∧
     berichtspflichtImGeschaeftsjahrArt5 .erstfassung2022 .laufendesGeschaeftsjahrEnFr
       { kmuFall with geschaeftsjahrBeginn := 20280101 } = .ja) := by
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
  /-- **Konzernvoraussetzung des Art. 40a Abs. 1 UAbs. 3** für die Zweigniederlassung: Ist das
      Drittlandsunternehmen entweder nicht Teil einer Gruppe oder auf oberster Ebene von einem
      nach dem Recht eines Drittlands geschaffenen Unternehmen gehalten (`none` → ehrlich `.offen`)? -/
  zweigstelleKonzernVoraussetzungArt40aUabs3Erfuellt : Option Bool := none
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
  optionVerfeinert a.zweigstelleKonzernVoraussetzungArt40aUabs3Erfuellt
    b.zweigstelleKonzernVoraussetzungArt40aUabs3Erfuellt ∧
  optionVerfeinert a.zweigstelleNettoumsatzVorjahrEur b.zweigstelleNettoumsatzVorjahrEur ∧
  optionVerfeinert a.istDrittlandBeteiligungsgesellschaft b.istDrittlandBeteiligungsgesellschaft ∧
  optionVerfeinert a.tochterGeschaeftsmodelleUnabhaengig b.tochterGeschaeftsmodelleUnabhaengig ∧
  optionVerfeinert a.waehltHoldingBefreiungArt40a b.waehltHoldingBefreiungArt40a

/-- Hilfsprädikat: Erfüllt das EU-Tochterunternehmen den Auslösetatbestand des Art. 40a Abs. 1 UAbs. 1–2? -/
def art40aTochterQualifiziert (f : FassungCSRD) (fall : DrittlandFallArt40a) : Ergebnis :=
  match f with
  | .erstfassung2022 | .stopTheClock2025 =>
    ergebnisUnd (optionBoolZuErgebnis fall.hatEuTochter)
      (optionBoolZuErgebnis fall.tochterGrossOderBoersenKmuAlt)
  | .omnibusI2026 =>
    ergebnisUnd (optionBoolZuErgebnis fall.hatEuTochter)
      (optionGroesserAls fall.tochterNettoumsatzVorjahrEur schwelleArt40aTochterOderZweigstelleNeuEur)

/-- Hilfsprädikat: Erfüllt die EU-Zweigniederlassung den eigenständigen Tatbestand des Art. 40a Abs. 1
    UAbs. 3–4 (einschließlich der Konzernvoraussetzung aus UAbs. 3, aber **ohne** Subsidiaritäts-
    Negation der Tochter)? -/
def art40aZweigstelleQualifiziert (f : FassungCSRD) (fall : DrittlandFallArt40a) : Ergebnis :=
  let zweigSchwelle :=
    match f with
    | .erstfassung2022 | .stopTheClock2025 => schwelleArt40aZweigstelleAltEur
    | .omnibusI2026 => schwelleArt40aTochterOderZweigstelleNeuEur
  ergebnisUnd (optionBoolZuErgebnis fall.hatEuZweigstelle)
    (ergebnisUnd (optionBoolZuErgebnis fall.zweigstelleKonzernVoraussetzungArt40aUabs3Erfuellt)
      (optionGroesserAls fall.zweigstelleNettoumsatzVorjahrEur zweigSchwelle))

/-- Ergebnis zur Bestimmung des primär Verpflichteten nach Art. 40a Abs. 1 UAbs. 1–4
    (Tochterunternehmen hat Vorrang vor Zweigniederlassung; bei unbekanntem Tochterstatus und
    qualifizierter Zweigniederlassung steht das Ob der Pflicht fest, während der Verpflichtete
    `.offen` bleibt!). -/
structure Art40aVerpflichtetenErgebnis where
  /-- Aggregierte Berichtspflicht dem Grunde nach (direktes Kleene-Oder `tochter ∨ zweigstelle`). -/
  berichtspflichtGesamt : Ergebnis
  /-- Ist konkret das EU-Tochterunternehmen primär verpflichtet (UAbs. 1–2)? -/
  tochterVerpflichtet : Ergebnis
  /-- Ist konkret die EU-Zweigniederlassung subsidiär verpflichtet (UAbs. 3–4, nur wenn keine
      qualifizierte EU-Tochter besteht)? -/
  zweigstelleVerpflichtet : Ergebnis
deriving DecidableEq, Repr

/-- Gemeinsame Basisvoraussetzungen des Art. 40a Abs. 1 (Zeitfenster ab `1. 1. 2028`,
    Rechtsform Art. 1 Abs. 5, Zwei-Jahres-EU-Umsatz UAbs. 5, keine Holdingbefreiung UAbs. 7). -/
private def art40aBasisVoraussetzungen (f : FassungCSRD) (geschaeftsjahrBeginn : DatumZahl)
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
    let holdingBefreit :=
      match f with
      | .erstfassung2022 | .stopTheClock2025 => .nein
      | .omnibusI2026 =>
        ergebnisUnd (optionBoolZuErgebnis fall.istDrittlandBeteiligungsgesellschaft)
          (ergebnisUnd (optionBoolZuErgebnis fall.tochterGeschaeftsmodelleUnabhaengig)
            (optionBoolZuErgebnis fall.waehltHoldingBefreiungArt40a))
    ergebnisUnd rfOk (ergebnisUnd euUmsatzZweiJahreOk (ergebnisNicht holdingBefreit))

/-- Art. 40a Abs. 1 RL 2013/34/EU (`SR-9`): Besteht eine Drittlands-Nachhaltigkeitsberichtspflicht
    dem Grunde nach (ab `1. 1. 2028`)?
    Verknüpft Tochter- und Zweigniederlassungsalternative über direktes **Kleene-Oder**
    (`art40aTochterQualifiziert ∨ art40aZweigstelleQualifiziert`), sodass eine sicher qualifizierte
    Zweigniederlassung selbst bei unbekanntem Tochterumsatz bestimmt `.ja` liefert; die
    Subsidiarität der Zweigniederlassung wird gesondert in `art40aVerpflichteter` bei der
    Bestimmung des konkreten Verpflichteten abgebildet. -/
def art40aBerichtspflichtig (f : FassungCSRD) (geschaeftsjahrBeginn : DatumZahl)
    (fall : DrittlandFallArt40a) : Ergebnis :=
  let basis := art40aBasisVoraussetzungen f geschaeftsjahrBeginn fall
  ergebnisUnd basis
    (ergebnisOder (art40aTochterQualifiziert f fall) (art40aZweigstelleQualifiziert f fall))

/-- Art. 40a Abs. 1 UAbs. 1–4 (`SR-9`): Trennt das aggregierte Ob der Berichtspflicht von der
    Vorrangregel (Tochter vor Zweigniederlassung) zur Bestimmung des konkreten Verpflichteten. -/
def art40aVerpflichteter (f : FassungCSRD) (geschaeftsjahrBeginn : DatumZahl)
    (fall : DrittlandFallArt40a) : Art40aVerpflichtetenErgebnis :=
  let basis := art40aBasisVoraussetzungen f geschaeftsjahrBeginn fall
  let tochter := art40aTochterQualifiziert f fall
  let zweig := art40aZweigstelleQualifiziert f fall
  { berichtspflichtGesamt := ergebnisUnd basis (ergebnisOder tochter zweig)
    tochterVerpflichtet := ergebnisUnd basis tochter
    zweigstelleVerpflichtet := ergebnisUnd basis (ergebnisUnd (ergebnisNicht tochter) zweig) }

private theorem art40aTochterQualifiziert_monoton (f : FassungCSRD)
    {a b : DrittlandFallArt40a} (h : drittlandFallVerfeinert a b) :
    verfeinert (art40aTochterQualifiziert f a) (art40aTochterQualifiziert f b) := by
  rcases h with ⟨_, _, _, hht, htu, htalt, _, _, _, _, _, _⟩
  cases f <;> simp only [art40aTochterQualifiziert]
  · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hht) (optionBoolZuErgebnis_monoton htalt)
  · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hht) (optionBoolZuErgebnis_monoton htalt)
  · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hht) (optionGroesserAls_monoton htu _)

private theorem art40aZweigstelleQualifiziert_monoton (f : FassungCSRD)
    {a b : DrittlandFallArt40a} (h : drittlandFallVerfeinert a b) :
    verfeinert (art40aZweigstelleQualifiziert f a) (art40aZweigstelleQualifiziert f b) := by
  rcases h with ⟨_, _, _, _, _, _, hhz, hkz, hzu, _, _, _⟩
  unfold art40aZweigstelleQualifiziert
  exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hhz)
    (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hkz) (optionGroesserAls_monoton hzu _))

private theorem art40aBasisVoraussetzungen_monoton (f : FassungCSRD) (d : DatumZahl)
    {a b : DrittlandFallArt40a} (h : drittlandFallVerfeinert a b) :
    verfeinert (art40aBasisVoraussetzungen f d a) (art40aBasisVoraussetzungen f d b) := by
  rcases h with ⟨hrf, hu1, hu2, _, _, _, _, _, _, hbet, hunab, hwaehl⟩
  unfold art40aBasisVoraussetzungen
  split
  · exact verfeinert_refl .nein
  · apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hrf)
    apply ergebnisUnd_monoton
      (ergebnisUnd_monoton (optionGroesserAls_monoton hu1 _) (optionGroesserAls_monoton hu2 _))
    apply ergebnisNicht_monoton
    cases f
    · exact verfeinert_refl .nein
    · exact verfeinert_refl .nein
    · exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hbet)
        (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hunab)
          (optionBoolZuErgebnis_monoton hwaehl))

theorem art40aBerichtspflichtig_monoton (f : FassungCSRD) (d : DatumZahl)
    {a b : DrittlandFallArt40a} (h : drittlandFallVerfeinert a b) :
    verfeinert (art40aBerichtspflichtig f d a) (art40aBerichtspflichtig f d b) :=
  ergebnisUnd_monoton (art40aBasisVoraussetzungen_monoton f d h)
    (ergebnisOder_monoton (art40aTochterQualifiziert_monoton f h)
      (art40aZweigstelleQualifiziert_monoton f h))

theorem art40aVerpflichteter_monoton (f : FassungCSRD) (d : DatumZahl)
    {a b : DrittlandFallArt40a} (h : drittlandFallVerfeinert a b) :
    verfeinert (art40aVerpflichteter f d a).tochterVerpflichtet
      (art40aVerpflichteter f d b).tochterVerpflichtet ∧
    verfeinert (art40aVerpflichteter f d a).zweigstelleVerpflichtet
      (art40aVerpflichteter f d b).zweigstelleVerpflichtet := by
  have hb := art40aBasisVoraussetzungen_monoton f d h
  have ht := art40aTochterQualifiziert_monoton f h
  have hz := art40aZweigstelleQualifiziert_monoton f h
  exact ⟨ergebnisUnd_monoton hb ht,
    ergebnisUnd_monoton hb (ergebnisUnd_monoton (ergebnisNicht_monoton ht) hz)⟩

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

/-- Art. 19a Abs. 3 UAbs. 2, 4 und 5 (`SR-10`): Greift das gesetzliche **Verweigerungsrecht** des
    geschützten Unternehmens gegenüber einem Informationsersuchen?
    * Greift nur unter Omnibus I, nur für geschützte Unternehmen (`≤ 1 000` Beschäftigte im
      Vorjahr), nur bei Angaben über Art. 29ca hinaus und **ausschließlich** für Zwecke der
      CSRD-Nachhaltigkeitsberichterstattung (nicht für unionsrechtliche Sorgfaltspflichten nach
      UAbs. 5 Buchst. a!).
    * **Abgrenzung:** Die flankierenden Regeln in UAbs. 4 Buchst. a–d (vertragliches
      Anforderungsverbot, Teilnichtigkeit entgegenstehender Vertragsklauseln, Hinweispflicht auf
      das Verweigerungsrecht und Erfüllungsfiktion) sind im Dateikopf und über
      `zitat_art19a_3_vertragsnichtigkeit` textlich belegt, aber nicht Gegenstand dieses Prädikats. -/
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
        istDrittlandBeteiligungsgesellschaft := some false } = .ja ∧
    -- Art. 40a Omnibus I (SR-9): Bei qualifizierter Zweigniederlassung und unbekanntem Tochterumsatz
    -- ist das aggregierte Ob `.ja`, während die Bestimmung des Verpflichteten ehrlich `.offen` bleibt!
    (let branchBekanntTochterOffen : DrittlandFallArt40a :=
       { rechtsformVergleichbarAnhangI := some true,
         euNettoumsatzVorvorjahrEur := some 450_000_001,
         euNettoumsatzVorjahrEur := some 450_000_001,
         hatEuTochter := some true,
         tochterNettoumsatzVorjahrEur := none,
         hatEuZweigstelle := some true,
         zweigstelleKonzernVoraussetzungArt40aUabs3Erfuellt := some true,
         zweigstelleNettoumsatzVorjahrEur := some 200_000_001,
         istDrittlandBeteiligungsgesellschaft := some false }
     art40aBerichtspflichtig .omnibusI2026 20280101 branchBekanntTochterOffen = .ja ∧
     (art40aVerpflichteter .omnibusI2026 20280101 branchBekanntTochterOffen).tochterVerpflichtet = .offen ∧
     (art40aVerpflichteter .omnibusI2026 20280101 branchBekanntTochterOffen).zweigstelleVerpflichtet = .offen) ∧
    -- Art. 1 Abs. 3 n. F. Finanzunternehmens-Sonderzugang (SR-2): Versicherung außerhalb Anhang I/II
    -- mit fehlenden Einzeldaten bleibt im Konzernbericht `.offen` (niemals `.ja` allein aus Konzerndaten!)
    (let versicherungsKonzernOhneEinzel : KonzernBerichtFallArt29a :=
       { rechtsformMutter := some .versicherungsunternehmenArt1Abs3a,
         crdArt2Abs5NationalBefreit := some false,
         istMutterunternehmen := some true,
         gruppeAktuell := ⟨none, some 500_000_000, some 1_100⟩,
         istBeteiligungsgesellschaftArt2Nr15 := some false }
     art29aBerichtspflichtigDemGrundeNach .omnibusI2026 versicherungsKonzernOhneEinzel = .offen ∧
     art29aBerichtspflichtigDemGrundeNach .omnibusI2026
       { versicherungsKonzernOhneEinzel with
         mutterEinzelAktuell := ⟨none, some 100_000_000, some 200⟩ } = .nein ∧
     art29aBerichtspflichtigDemGrundeNach .omnibusI2026
       { versicherungsKonzernOhneEinzel with
         mutterEinzelAktuell := ⟨none, some 500_000_000, some 1_100⟩ } = .ja) ∧
    -- Art. 1 Abs. 3 UAbs. 2 i. V. m. Art. 2 Abs. 5 Nrn. 2–23 CRD (SR-2): Die nationale Befreiung
    -- greift für `.kreditinstitutArt1Abs3b` und als `.anhangIOderII` organisierte Institute in
    -- Einzel-, Konzern- und Welle-1-Pfad (`some true` → `.nein`, `none` → `.offen`, `some false` → `.ja`),
    -- NICHT jedoch für reine Versicherer (`.versicherungsunternehmenArt1Abs3a`, `crdArt2Abs5NationalBefreit := none`
    -- liefert über alle drei Fassungen bestimmt `.ja`) oder `.efsf`; `.sonstigeNichtErfasst` bleibt `.nein`!
    (let institutEinzel : EinzelBerichtFallArt19a :=
       { rechtsform := some .anhangIOderII,
         jahrAktuell := ⟨some 500_000_000, some 600_000_000, some 1_200⟩ }
     let institutKonzern : KonzernBerichtFallArt29a :=
       { rechtsformMutter := some .anhangIOderII,
         istMutterunternehmen := some true,
         gruppeAktuell := ⟨some 500_000_000, some 600_000_000, some 1_200⟩,
         istBeteiligungsgesellschaftArt2Nr15 := some false }
     let institutWelle1 : GeschaeftsjahrBerichtFall :=
       { pfad := .einzelUnternehmenArt19a,
         geschaeftsjahrBeginn := 20250101,
         rechtsform := some .anhangIOderII,
         istPieArt2Nr1 := some true,
         warBisherGrossArt3 := some true,
         vorjahrKennzahlen := ⟨some 500_000_000, some 600_000_000, some 1_200⟩,
         aktuellKennzahlen := ⟨some 500_000_000, some 600_000_000, some 1_200⟩,
         msNutztWelle1OptOut2025_2026 := some false }
     -- Einzelpfad (Art. 19a)
     art19aBerichtspflichtigDemGrundeNach .omnibusI2026 .laufendesGeschaeftsjahrEnFr
       { institutEinzel with crdArt2Abs5NationalBefreit := some true } = .nein ∧
     art19aBerichtspflichtigDemGrundeNach .omnibusI2026 .laufendesGeschaeftsjahrEnFr
       { institutEinzel with crdArt2Abs5NationalBefreit := none } = .offen ∧
     art19aBerichtspflichtigDemGrundeNach .omnibusI2026 .laufendesGeschaeftsjahrEnFr
       { institutEinzel with crdArt2Abs5NationalBefreit := some false } = .ja ∧
     -- Konzernpfad (Art. 29a)
     art29aBerichtspflichtigDemGrundeNach .omnibusI2026
       { institutKonzern with crdArt2Abs5NationalBefreit := some true } = .nein ∧
     art29aBerichtspflichtigDemGrundeNach .omnibusI2026
       { institutKonzern with crdArt2Abs5NationalBefreit := none } = .offen ∧
     art29aBerichtspflichtigDemGrundeNach .omnibusI2026
       { institutKonzern with crdArt2Abs5NationalBefreit := some false } = .ja ∧
     -- Welle-1-Pfad (Art. 5 Abs. 2)
     berichtspflichtImGeschaeftsjahrArt5 .omnibusI2026 .laufendesGeschaeftsjahrEnFr
       { institutWelle1 with crdArt2Abs5NationalBefreit := some true } = .nein ∧
     berichtspflichtImGeschaeftsjahrArt5 .omnibusI2026 .laufendesGeschaeftsjahrEnFr
       { institutWelle1 with crdArt2Abs5NationalBefreit := none } = .offen ∧
     berichtspflichtImGeschaeftsjahrArt5 .omnibusI2026 .laufendesGeschaeftsjahrEnFr
       { institutWelle1 with crdArt2Abs5NationalBefreit := some false } = .ja ∧
     -- Nicht erfasste Rechtsform bleibt auch bei unbekannter CRD-Befreiung (`none`) bestimmt `.nein`
     rechtsformErfasstArt1 .omnibusI2026 .laufendesGeschaeftsjahrEnFr
       (some .sonstigeNichtErfasst) none = .nein) ∧
    -- Reines Versicherungsunternehmen (Art. 1 Abs. 3 Buchst. a; 780 Mio. EUR Umsatz, 1 700 Besch.):
    -- bei ausgelassenem `crdArt2Abs5NationalBefreit := none` in allen 3 Fassungen und 4 Funktionen bestimmt `.ja`!
    (let versKennzahlen : JahresKennzahlen := ⟨some 500_000_000, some 780_000_000, some 1_700⟩
     let versEinzel : EinzelBerichtFallArt19a :=
       { rechtsform := some .versicherungsunternehmenArt1Abs3a,
         crdArt2Abs5NationalBefreit := none,
         istBoersennotiertesPieArt2Nr1a := some false,
         warBisherGrossArt3 := some true,
         warBisherKleinstArt3 := some false,
         jahrVorher := versKennzahlen,
         jahrAktuell := versKennzahlen }
     let versKonzern : KonzernBerichtFallArt29a :=
       { rechtsformMutter := some .versicherungsunternehmenArt1Abs3a,
         crdArt2Abs5NationalBefreit := none,
         istMutterunternehmen := some true,
         warBisherGrosseGruppeArt3 := some true,
         gruppeVorher := versKennzahlen,
         gruppeAktuell := versKennzahlen,
         mutterEinzelVorher := versKennzahlen,
         mutterEinzelAktuell := versKennzahlen,
         istBeteiligungsgesellschaftArt2Nr15 := some false }
     let versWelle1 : GeschaeftsjahrBerichtFall :=
       { pfad := .einzelUnternehmenArt19a,
         geschaeftsjahrBeginn := 20250101,
         rechtsform := some .versicherungsunternehmenArt1Abs3a,
         crdArt2Abs5NationalBefreit := none,
         istPieArt2Nr1 := some true,
         warBisherGrossArt3 := some true,
         vorjahrKennzahlen := versKennzahlen,
         aktuellKennzahlen := versKennzahlen,
         msNutztWelle1OptOut2025_2026 := some false }
     -- Erstfassung 2022
     rechtsformErfasstArt1 .erstfassung2022 .laufendesGeschaeftsjahrEnFr
       (some .versicherungsunternehmenArt1Abs3a) none versKennzahlen versKennzahlen = .ja ∧
     art19aBerichtspflichtigDemGrundeNach .erstfassung2022 .laufendesGeschaeftsjahrEnFr versEinzel = .ja ∧
     art29aBerichtspflichtigDemGrundeNach .erstfassung2022 versKonzern = .ja ∧
     berichtspflichtImGeschaeftsjahrArt5 .erstfassung2022 .laufendesGeschaeftsjahrEnFr versWelle1 = .ja ∧
     -- Stop-the-Clock 2025
     rechtsformErfasstArt1 .stopTheClock2025 .laufendesGeschaeftsjahrEnFr
       (some .versicherungsunternehmenArt1Abs3a) none versKennzahlen versKennzahlen = .ja ∧
     art19aBerichtspflichtigDemGrundeNach .stopTheClock2025 .laufendesGeschaeftsjahrEnFr versEinzel = .ja ∧
     art29aBerichtspflichtigDemGrundeNach .stopTheClock2025 versKonzern = .ja ∧
     berichtspflichtImGeschaeftsjahrArt5 .stopTheClock2025 .laufendesGeschaeftsjahrEnFr versWelle1 = .ja ∧
     -- Omnibus I 2026
     rechtsformErfasstArt1 .omnibusI2026 .laufendesGeschaeftsjahrEnFr
       (some .versicherungsunternehmenArt1Abs3a) none versKennzahlen versKennzahlen = .ja ∧
     art19aBerichtspflichtigDemGrundeNach .omnibusI2026 .laufendesGeschaeftsjahrEnFr versEinzel = .ja ∧
     art29aBerichtspflichtigDemGrundeNach .omnibusI2026 versKonzern = .ja ∧
     berichtspflichtImGeschaeftsjahrArt5 .omnibusI2026 .laufendesGeschaeftsjahrEnFr versWelle1 = .ja) := by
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
        crdArt2Abs5NationalBefreit := some false,
        jahrVorher := ⟨some 300_000_000, some 500_000_000, some 950⟩,
        jahrAktuell := ⟨some 300_000_000, some 500_000_000, some 1_100⟩ }
    let schrumpfung : EinzelBerichtFallArt19a :=
      { rechtsform := some .anhangIOderII,
        crdArt2Abs5NationalBefreit := some false,
        jahrVorher := ⟨some 300_000_000, some 500_000_000, some 1_100⟩,
        jahrAktuell := ⟨some 300_000_000, some 500_000_000, some 950⟩ }
    art19aBerichtspflichtigDemGrundeNach .omnibusI2026 .laufendesGeschaeftsjahrEnFr wachstum = .ja ∧
    art19aBerichtspflichtigDemGrundeNach .omnibusI2026 .vorangegangenesGeschaeftsjahrDe wachstum = .nein ∧
    art19aBerichtspflichtigDemGrundeNach .omnibusI2026 .laufendesGeschaeftsjahrEnFr schrumpfung = .nein ∧
    art19aBerichtspflichtigDemGrundeNach .omnibusI2026 .vorangegangenesGeschaeftsjahrDe schrumpfung = .ja := by
  decide

/-- **Verifizierter Systembefund (Wegfall der Zwei-Jahres-Kontinuitätsregel Art. 3 Abs. 10 für
    EU-Unternehmen unter Art. 19a in der Lesart des laufenden Jahres vs. Fortgeltung in Art. 40a Abs. 1 UAbs. 5):**
    Geprüft wird Art. 19a Abs. 1 n. F. in der **EN/FR-Lesart des laufenden Geschäftsjahres**
    (`.laufendesGeschaeftsjahrEnFr`) im Vergleich zu Art. 40a Abs. 1 UAbs. 5: Ein EU-Unternehmen, das
    erst in einem einzigen Geschäftsjahr `450 000 001 EUR` Umsatz und `1 001` Beschäftigte
    überschreitet (Vorjahr darunter), wird nach Omnibus I sofort nach Art. 19a berichtspflichtig
    (`.ja`), während ein Drittlandsunternehmen mit einmaligem Überschreiten der `450 000 000 EUR`
    EU-Umsatzschwelle wegen Art. 40a Abs. 1 UAbs. 5 („in den beiden letzten aufeinanderfolgenden
    Geschäftsjahren“) geschützt bleibt (`.nein`). (In der abweichenden deutschen Vorjahreslesart
    verschiebt sich die Beschäftigtenschwelle um ein Jahr, ohne eine Zwei-Jahres-Kontinuitätsregel
    wie Art. 3 Abs. 10 oder Art. 40a Abs. 1 UAbs. 5 zu begründen.) -/
theorem omnibusI_verlust_zwei_jahres_puffer_vs_art40a :
    let euEinmaligUeber : EinzelBerichtFallArt19a :=
      { rechtsform := some .anhangIOderII,
        crdArt2Abs5NationalBefreit := some false,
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
        crdArt2Abs5NationalBefreit := some false,
        warBisherGrossArt3 := some true,
        jahrVorher := ⟨some 100_000_000_000, some 1_000_000_000, some 1_500⟩,
        jahrAktuell := ⟨some 100_000_000_000, some 1_000_000_000, some 1_500⟩ }
    let holdingFall : KonzernBerichtFallArt29a :=
      { rechtsformMutter := some .anhangIOderII,
        crdArt2Abs5NationalBefreit := some false,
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
