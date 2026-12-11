import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# CER-Richtlinie (RL (EU) 2022/2557) & DelVO (EU) 2023/2450: Geltungsbereich, 11 Sektoren, wesentliche Dienste, Stichtage, Art.-8-Ausnahme und Einstufung (Art. 1–10, 25–28, Anhang)

Rechtsakte und Fassungen:
* **Richtlinie (EU) 2022/2557 des Europäischen Parlaments und des Rates vom 14. Dezember 2022**
  über die Resilienz kritischer Einrichtungen und zur Aufhebung der Richtlinie 2008/114/EG des
  Rates (CER-Richtlinie), Amtsblatt der Europäischen Union Nr. L 333 vom 27. 12. 2022, S. 164–198
  (CELEX `32022L2557`; DE/EN/FR für alle zitierten Stellen unverändert; sprachlich begrenzte
  Berichtigungen: `32022L2557R(01)`, ABl. L 92 vom 30. 3. 2023, S. 27, ausschließlich FI/HR
  [finnischer Anhang Normverweis zu Luftfahrtunternehmen, kroatischer Anhang Erdölbezeichnung],
  sowie `32022L2557R(02)`, ABl. L, 2025/90821 vom 16. 10. 2025, ausschließlich HU [vier
  Erwägungsgründe sowie Art. 4 Abs. 2 Buchst. g und Art. 9 Abs. 6]; anhängige Kommissionsvorschläge
  `COM(2025) 502` / `COM(2025) 837` und unverbindliche Leitlinien `C/2025/4990` / `C/2026/3712`
  ändern den geltenden Normtext nicht).
* **Delegierte Verordnung (EU) 2023/2450 der Kommission vom 25. Juli 2023** zur Ergänzung der
  Richtlinie (EU) 2022/2557 des Europäischen Parlaments und des Rates durch eine Liste wesentlicher
  Dienste, Amtsblatt der Europäischen Union Serie L, 2023/2450 vom 30. 10. 2023
  (CELEX `32023R2450`).

CELLAR- und Mehrsprachenprüfung (DE/EN/FR, Stand Dezember 2026):
* **`32023R2450` Art. 2 Nr. 5 Ziff. v & Nr. 10 (DE vs. EN/FR):** In der deutschen Fassung nennt
  Nr. 5 Ziff. v („Einrichtungen, die Medizinprodukte herstellen …“) und Nr. 10 („Betreiber von
  Bodeninfrastrukturen …“) jeweils die *Einrichtungskategorie* statt des *wesentlichen Dienstes*,
  während EN (*„manufacturing of medical devices …“* / *„operation of ground-based
  infrastructure …“*) und FR (*„fabrication de dispositifs médicaux …“* / *„exploitation
  d’infrastructures au sol …“*) den Dienst bezeichnen. Art. 1 und die Einleitung des Art. 2 DelVO
  sichern die Dienstlesart.
* **`32023R2450` Art. 2 Nr. 9 (eigenständiger DE-Grammatikfehler):** DE weist das grammatische
  Versehen `Sektor „öffentlichen Verwaltung“` auf; der Dienst und sein Bezug auf Zentralregierungen
  bleiben erkennbar.
* **`32022L2557` Art. 9 Abs. 1 UAbs. 2 Satz 3 (DE vs. EN/FR):** DE verweist auf „in den Absätzen
  3, 4 und 8 der im Anhang … festgelegten Tabelle“, während EN (*„points 3, 4 and 8 of the table
  in the Annex“*) und FR (*„points 3, 4 et 8 du tableau de l’annexe“*) einheitlich auf die
  Tabellen-Nummern 3, 4 und 8 verweisen; Satz 1–2 und Art. 9 Abs. 7 sichern die Zuordnung. Im
  FR-Text fehlt zudem zwischen den beiden Zuständigkeitssätzen des Art. 9 Abs. 1 UAbs. 2 ein
  Satzpunkt. Materielle Fehlzuordnungen ergeben sich daraus nicht.

Modelliert:
* **Kleene-Logik und Informationsmonotonie (`ergebnisInfoLe`, `optionBoolInfoLe`)**: Einheitliche
  dreiwertige Operatoren und formale Monotoniesätze für alle exportierten Prüfungen.
* **Art. 4–6, 9, 19, 22, 23, 25–28 RL (EU) 2022/2557 & Art. 3 DelVO (EU) 2023/2450**: Sämtliche
  gesetzlichen Stichtage und Fristen (`16. 1. 2023` Inkrafttreten, `17. 11. 2023` DelVO-Frist,
  `19. 11. 2023` Inkrafttreten DelVO 2023/2450, `17. 10. 2024` Umsetzung & Sanktionsmitteilung,
  `18. 10. 2024` Anwendung & Aufhebung `RL 2008/114/EG`, `17. 1. 2026` nationale Resilienzstrategie
  & mitgliedstaatliche Risikobewertung, `17. 7. 2026` Ermittlung kritischer Einrichtungen,
  `17. 7. 2027` Kommissions-Umsetzungsbericht, `17. 7. 2028` Zweijahresbericht zentraler
  Anlaufstellen, `17. 6. 2029` Kommissions-Überprüfungsbericht) sowie der `≤ 4`-Jahres-
  Überprüfungszyklus und die 3-Monats-Mitteilungsfristen mit beidseitigen Grenzbeweisen.
* **Anhang RL (EU) 2022/2557 & Art. 1–2 DelVO (EU) 2023/2450**: Alle **11 Sektoren**, die
  **19 Sektor- und Teilsektor-Positionen** (5 Energie-, 5 Verkehrsteilsektoren sowie 9 weitere
  Sektoren) und der vollständige, nicht erschöpfende Katalog der **64 wesentlichen Dienste** aus
  Art. 2 DelVO (EU) 2023/2450 samt Vollständigkeits- und Surjektivitätsbeweis.
* **Art. 1 Abs. 2–9 & Art. 2 Nr. 10**: Verhältnis zur NIS-2-RL (Abs. 2), Vorrang anerkannter
  gleichwertiger sektorspezifischer Unionsrechtsakte inkl. Aufsicht/Durchsetzung (Abs. 3),
  Vertraulichkeit & Geschäftsgeheimnisse (Abs. 4), Unberührtheit nationaler Sicherheit/Verteidigung
  (Abs. 5, 8) und des Datenschutzrechts (Abs. 9), Vollausschluss von Einrichtungen der öffentlichen
  Verwaltung in den Bereichen nationale/öffentliche Sicherheit, Verteidigung und Strafverfolgung
  (Abs. 6, unter Berücksichtigung der Geringfügigkeits-Abgrenzung in ErwG 11) sowie von Justiz,
  Parlamenten und Zentralbanken (Art. 2 Nr. 10) und die fakultative mitgliedstaatliche Ausnahme
  für spezifische kritische Einrichtungen (Art. 1 Abs. 7).
* **Art. 8 & Art. 9 Abs. 1**: Exakte *Lex-specialis*-Freistellung der Sektoren Nr. 3 (Bankwesen),
  Nr. 4 (Finanzmarktinfrastrukturen) und Nr. 8 (Digitale Infrastruktur) von **Art. 11 sowie den
  Kapiteln III, IV und VI**, bei ausdrücklicher Fortgeltung von **Kapitel II** (Strategie,
  Risikobewertung, Ermittlung nach Art. 6, Unterstützung nach Art. 10), grundsätzlicher
  Behördenzuweisung (DORA Art. 46 für Nr. 3–4, NIS-2 für Nr. 8) und mitgliedstaatlicher
  Öffnungsklausel nach Art. 8 Satz 2.
* **Art. 6 Abs. 1–2 & Art. 7 Abs. 1–2**: Die drei kumulativen Ermittlungskriterien (Art. 6 Abs. 2
  Buchst. a–c) und alle **6 Kriterien zur Bestimmung einer erheblichen Störung** (Art. 7 Abs. 1
  Buchst. a–f) sowie sektorale Anhangs-Ausschlüsse (z. B. unionsbetriebene Weltrauminfrastruktur,
  kerntechnische Komponenten nach ErwG 5, Nicht-Großhandel/Nicht-Großproduktion im
  Lebensmittelsektor nach Anhang Nr. 11).

Nicht modelliert:
* Über die nicht erschöpfende Liste der DelVO (EU) 2023/2450 hinausgehende zusätzliche nationale
  wesentliche Dienste (Art. 7 Abs. 2 Buchst. a, ErwG 41) sowie höhere nationale Resilienzniveaus
  nach Art. 3 (Mindestharmonisierung) und Art. 8 Satz 2 (werden über explizite `Option Bool`-
  Parameter abgebildet).
* Konkrete nationale Schwellenwerte nach Art. 7 Abs. 2 Buchst. c und unverbindliche
  Kommissionsleitlinien nach Art. 6 Abs. 6 und Art. 7 Abs. 3.
* Die detaillierte Subsumtion unter die im Anhang in Bezug genommenen sektoralen Begriffs-
  bestimmungen (z. B. RL (EU) 2019/944, VO (EU) Nr. 575/2013, RL (EU) 2020/2184, VO (EG)
  Nr. 178/2002); sie wird als expliziter Sachverhaltsparameter übergeben.
-/

namespace EuLawLean.CER

open EuLawLean

/-- Richtlinie (EU) 2022/2557 über die Resilienz kritischer Einrichtungen (CER-Richtlinie). -/
def cerRL : Rechtsakt where
  celex := "32022L2557"
  kurz := "CER-RL"
  titel := "Richtlinie (EU) 2022/2557 über die Resilienz kritischer Einrichtungen und zur \
    Aufhebung der Richtlinie 2008/114/EG des Rates"
  fassung := "Amtsblatt-Erstfassung ABl. L 333 vom 27. 12. 2022, S. 164 (DE/EN/FR unverändert; \
    sprachlich begrenzte Berichtigungen 32022L2557R(01) vom 30. 3. 2023 [FI/HR] und \
    32022L2557R(02) vom 16. 10. 2025 [HU])"

/-- Delegierte Verordnung (EU) 2023/2450 mit der nicht erschöpfenden Liste wesentlicher Dienste. -/
def wesentlicheDiensteDelVO : Rechtsakt where
  celex := "32023R2450"
  kurz := "DelVO (EU) 2023/2450"
  titel := "Delegierte Verordnung (EU) 2023/2450 zur Ergänzung der Richtlinie (EU) 2022/2557 \
    durch eine Liste wesentlicher Dienste"
  fassung := "Amtsblatt-Erstfassung Serie L, 2023/2450 vom 30. 10. 2023"

/-- Kalenderstichtag als Ganzzahl im Format `YYYYMMDD` (z. B. `20260717` für den 17. Juli 2026). -/
abbrev DatumZahl := Nat

/-- Exakte Fristdauer in vollen Kalendermonaten und zusätzlichen Tagen (ohne 30-Tage-Näherung). -/
structure MonatsDauer where
  volleMonate : Nat
  ueberschussTage : Nat
deriving DecidableEq, Repr

/-- Prüft, ob eine `MonatsDauer` höchstens `maxMonate` Kalendermonate umfasst. -/
def innerhalbMonate (d : MonatsDauer) (maxMonate : Nat) : Bool :=
  d.volleMonate < maxMonate || (d.volleMonate == maxMonate && d.ueberschussTage == 0)

/-- Prüft, ob eine `MonatsDauer` mindestens `minMonate` volle Kalendermonate erreicht hat. -/
def mindestensMonate (d : MonatsDauer) (minMonate : Nat) : Bool :=
  d.volleMonate ≥ minMonate

/-! ## Dreiwertige Kleene-Logik und Informationsmonotonie (`ergebnisInfoLe`) -/

/-- Dreiwertige Kleene-Konjunktion: `.nein` dominiert, `.ja` nur bei beidseitigem `.ja`. -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Kleene-Disjunktion: `.ja` dominiert, `.nein` nur bei beidseitigem `.nein`. -/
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

/-- Konvertiert ein eindeutiges `Bool` in `Ergebnis`. -/
def boolZuErgebnis (b : Bool) : Ergebnis :=
  if b then .ja else .nein

/-- Ehrliche Konvertierung `Option Bool → Ergebnis` (`none` → `.offen`). -/
def optionBoolZuErgebnis : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Negierte ehrliche Konvertierung `Option Bool → Ergebnis` (`none` → `.offen`). -/
def optionBoolNichtZuErgebnis : Option Bool → Ergebnis
  | some true => .nein
  | some false => .ja
  | none => .offen

/-- Rückkonvertierung `Ergebnis → Option Bool` (`.offen` → `none`). -/
def ergebnisZuOptionBool : Ergebnis → Option Bool
  | .ja => some true
  | .nein => some false
  | .offen => none

/-- Informationsordnung auf `Ergebnis`: `.offen` ist informationsärmer als `.ja` und `.nein`. -/
def ergebnisInfoLe (a b : Ergebnis) : Prop :=
  a = .offen ∨ a = b

/-- Informationsordnung auf `Option Bool`: `none` ist informationsärmer als `some true`/`some false`. -/
def optionBoolInfoLe (a b : Option Bool) : Prop :=
  a = none ∨ a = b

theorem ergebnisInfoLe_refl (a : Ergebnis) : ergebnisInfoLe a a :=
  Or.inr rfl

theorem ergebnisInfoLe_offen (b : Ergebnis) : ergebnisInfoLe .offen b :=
  Or.inl rfl

theorem ergebnisInfoLe_trans {a b c : Ergebnis}
    (hab : ergebnisInfoLe a b) (hbc : ergebnisInfoLe b c) : ergebnisInfoLe a c := by
  rcases hab with rfl | rfl
  · exact Or.inl rfl
  · exact hbc

theorem optionBoolInfoLe_refl (a : Option Bool) : optionBoolInfoLe a a :=
  Or.inr rfl

theorem optionBoolZuErgebnis_monoton {a b : Option Bool} (h : optionBoolInfoLe a b) :
    ergebnisInfoLe (optionBoolZuErgebnis a) (optionBoolZuErgebnis b) := by
  cases a <;> cases b <;> simp_all [optionBoolInfoLe, optionBoolZuErgebnis, ergebnisInfoLe]

theorem optionBoolNichtZuErgebnis_monoton {a b : Option Bool} (h : optionBoolInfoLe a b) :
    ergebnisInfoLe (optionBoolNichtZuErgebnis a) (optionBoolNichtZuErgebnis b) := by
  cases a <;> cases b <;> simp_all [optionBoolInfoLe, optionBoolNichtZuErgebnis, ergebnisInfoLe]

theorem ergebnisUnd_monoton {a₁ a₂ b₁ b₂ : Ergebnis}
    (ha : ergebnisInfoLe a₁ a₂) (hb : ergebnisInfoLe b₁ b₂) :
    ergebnisInfoLe (ergebnisUnd a₁ b₁) (ergebnisUnd a₂ b₂) := by
  cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;> simp_all [ergebnisInfoLe, ergebnisUnd]

theorem ergebnisOder_monoton {a₁ a₂ b₁ b₂ : Ergebnis}
    (ha : ergebnisInfoLe a₁ a₂) (hb : ergebnisInfoLe b₁ b₂) :
    ergebnisInfoLe (ergebnisOder a₁ b₁) (ergebnisOder a₂ b₂) := by
  cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;> simp_all [ergebnisInfoLe, ergebnisOder]

theorem ergebnisNicht_monoton {a₁ a₂ : Ergebnis}
    (ha : ergebnisInfoLe a₁ a₂) :
    ergebnisInfoLe (ergebnisNicht a₁) (ergebnisNicht a₂) := by
  cases a₁ <;> cases a₂ <;> simp_all [ergebnisInfoLe, ergebnisNicht]

/-! ## Wörtliche Zitate (`32022L2557` und `32023R2450`) -/

def art1_2 : Zitat := zitat "32022L2557" "Art. 1 Abs. 2"
  "Unbeschadet des Artikels 8 der vorliegenden Richtlinie gilt diese Richtlinie nicht für \
  Angelegenheiten, die unter die Richtlinie (EU) 2022/2555 fallen. Angesichts der Beziehung \
  zwischen physischer Sicherheit und Cybersicherheit kritischer Einrichtungen gewährleisten die \
  Mitgliedstaaten eine koordinierte Umsetzung der vorliegenden Richtlinie und der Richtlinie \
  (EU) 2022/2555."

def art1_3 : Zitat := zitat "32022L2557" "Art. 1 Abs. 3"
  "Wenn kritische Einrichtungen gemäß den Bestimmungen sektorspezifischer Rechtsakte der Union \
  Maßnahmen zur Verbesserung ihrer Resilienz ergreifen müssen und diese Anforderungen von den \
  Mitgliedstaaten den entsprechenden Verpflichtungen aus dieser Richtlinie als zumindest \
  gleichwertig anerkannt sind, finden die entsprechenden Bestimmungen dieser Richtlinie, \
  einschließlich der in Kapitel VI festgelegten Bestimmungen über Aufsicht und Durchsetzung, \
  keine Anwendung."

def art1_4 : Zitat := zitat "32022L2557" "Art. 1 Abs. 4"
  "Unbeschadet des Artikels 346 AEUV werden Informationen, die gemäß den Vorschriften der Union \
  oder der Mitgliedstaaten, wie z. B. Vorschriften über das Geschäftsgeheimnis, vertraulich sind, \
  mit der Kommission und anderen entsprechenden Behörden in Übereinstimmung mit dieser Richtlinie \
  nur ausgetauscht, wenn dieser Austausch für die Anwendung dieser Richtlinie erforderlich ist."

def art1_5 : Zitat := zitat "32022L2557" "Art. 1 Abs. 5"
  "Diese Richtlinie lässt die Zuständigkeit der Mitgliedstaaten in Bezug auf die Aufrechterhaltung \
  der nationalen Sicherheit und Verteidigung und ihre Befugnis, andere wesentliche staatliche \
  Funktionen zu schützen, einschließlich der Wahrung der territorialen Unversehrtheit des Staates \
  und der Aufrechterhaltung der öffentlichen Ordnung, unberührt."

def art1_6 : Zitat := zitat "32022L2557" "Art. 1 Abs. 6"
  "Diese Richtlinie gilt nicht für Einrichtungen der öffentlichen Verwaltung, die ihre Tätigkeiten \
  in den Bereichen nationale Sicherheit, öffentliche Sicherheit, Verteidigung oder Strafverfolgung — \
  einschließlich der Ermittlung, Aufdeckung und Verfolgung von Straftaten — ausüben."

def art1_7 : Zitat := zitat "32022L2557" "Art. 1 Abs. 7"
  "Die Mitgliedstaaten können beschließen, dass Artikel 11 und die Kapitel III, IV und VI, ganz \
  oder teilweise, keine Anwendung finden für spezifische kritische Einrichtungen, die Tätigkeiten \
  in den Bereichen nationale Sicherheit, öffentliche Sicherheit, Verteidigung oder Strafverfolgung \
  — einschließlich der Ermittlung, Aufdeckung und Verfolgung von Straftaten — ausüben oder Dienste \
  ausschließlich für die in Absatz 6 des vorliegenden Artikels genannten Einrichtungen der \
  öffentlichen Verwaltung erbringen."

def art1_8 : Zitat := zitat "32022L2557" "Art. 1 Abs. 8"
  "Die in dieser Richtlinie festgelegten Verpflichtungen umfassen nicht die Bereitstellung von \
  Informationen, deren Offenlegung wesentlichen Interessen der Mitgliedstaaten im Bereich der \
  nationalen Sicherheit, der öffentlichen Sicherheit oder der Verteidigung zuwiderlaufen würde."

def art1_9 : Zitat := zitat "32022L2557" "Art. 1 Abs. 9"
  "Das Unionsrecht betreffend den Schutz personenbezogener Daten, insbesondere die Verordnung (EU) \
  2016/679 des Europäischen Parlaments und des Rates (28) und die Richtlinie 2002/58/EG des \
  Europäischen Parlaments und des Rates (29), bleibt von dieser Richtlinie unberührt."

def art2_nr1_bis_5 : Zitat := zitat "32022L2557" "Art. 2 Nr. 1–5"
  "„kritische Einrichtung“ eine öffentliche oder private Einrichtung, die ein Mitgliedstaat in \
  Anwendung des Artikels 6 als einer der Kategorien in der dritten Spalte der Tabelle im Anhang \
  angehörend eingestuft hat;"

def art2_nr4 : Zitat := zitat "32022L2557" "Art. 2 Nr. 4"
  "„kritische Infrastrukturen“ Objekte, Anlagen, Ausrüstung, Netze oder Systeme oder Teile eines \
  Objekts, einer Anlage, Ausrüstung, eines Netzes oder eines Systems, die für die Erbringung eines \
  wesentlichen Dienstes erforderlich sind;"

def art2_nr5 : Zitat := zitat "32022L2557" "Art. 2 Nr. 5"
  "„wesentlicher Dienst“ einen Dienst, der für die Aufrechterhaltung wichtiger gesellschaftlicher \
  Funktionen, wichtiger wirtschaftlicher Tätigkeiten, der öffentlichen Gesundheit und Sicherheit \
  oder der Erhaltung der Umwelt von entscheidender Bedeutung ist;"

def art2_nr10 : Zitat := zitat "32022L2557" "Art. 2 Nr. 10"
  "„Einrichtung der öffentlichen Verwaltung“ eine als solche in einem Mitgliedstaat nach \
  nationalem Recht anerkannte Einrichtung, mit Ausnahme der Justiz, der Parlamente und der \
  Zentralbanken, die die folgenden Kriterien erfüllt:"

def art3_mindestharmonisierung : Zitat := zitat "32022L2557" "Art. 3"
  "Diese Richtlinie hindert die Mitgliedstaaten nicht daran, Bestimmungen des nationalen Rechts \
  zur Erreichung eines höheren Resilienzniveaus für kritische Einrichtungen zu erlassen oder \
  beizubehalten, sofern diese Bestimmungen mit den Pflichten der Mitgliedstaaten nach dem \
  Unionsrecht im Einklang stehen."

def art4_1 : Zitat := zitat "32022L2557" "Art. 4 Abs. 1"
  "Nach einer Konsultation, die — soweit praktisch möglich — den entsprechenden \
  Interessenvertretern offensteht, verabschiedet jeder Mitgliedstaat spätestens am 17. Januar 2026 \
  eine Strategie zur Verbesserung der Resilienz kritischer Einrichtungen (im Folgenden „Strategie“)."

def art4_2_uabs2 : Zitat := zitat "32022L2557" "Art. 4 Abs. 2 UAbs. 2"
  "Nach einer Konsultation, die — soweit praktisch möglich — den entsprechenden \
  Interessenvertretern offensteht, aktualisieren die Mitgliedstaaten ihre Strategien mindestens \
  alle vier Jahre."

def art4_3 : Zitat := zitat "32022L2557" "Art. 4 Abs. 3"
  "Die Mitgliedstaaten teilen der Kommission ihre Strategien und deren wesentlichen \
  Aktualisierungen innerhalb von drei Monaten nach ihrer Verabschiedung mit."

def art5_1 : Zitat := zitat "32022L2557" "Art. 5 Abs. 1"
  "Der Kommission wird die Befugnis übertragen, bis zum 17. November 2023 delegierte Rechtsakte \
  nach Artikel 23 zu erlassen, um diese Richtlinie durch eine nicht erschöpfende Liste wesentlicher \
  Dienste in den im Anhang genannten Sektoren und Teilsektoren zu ergänzen. Die zuständigen \
  Behörden verwenden jene Liste wesentlicher Dienste für die Zwecke einer Risikobewertung (im \
  Folgenden „Risikobewertung durch Mitgliedstaaten“), die bis zum 17. Januar 2026 je nach Bedarf, \
  mindestens aber alle vier Jahre, durchgeführt wird."

def art6_1_2 : Zitat := zitat "32022L2557" "Art. 6 Abs. 1–2"
  "(1) Bis zum 17. Juli 2026 ermittelt jeder Mitgliedstaat die kritischen Einrichtungen für die im \
  Anhang festgelegten Sektoren und Teilsektoren. (2) Wenn ein Mitgliedstaat kritische \
  Einrichtungen gemäß Absatz 1 ermittelt, berücksichtigt er die Ergebnisse seiner Risikobewertung \
  durch Mitgliedstaaten und seine Strategie und wendet alle folgenden Kriterien an: a) Die \
  Einrichtung erbringt einen oder mehrere wesentliche Dienste, b) die Einrichtung ist im \
  Hoheitsgebiet dieses Mitgliedstaats tätig und ihre kritische Infrastruktur befinden sich dort, \
  und c) ein Sicherheitsvorfall würde eine erhebliche Störung im Sinne von Artikel 7 Absatz 1 bei \
  der Erbringung eines oder mehrerer wesentlichen Dienste durch die Einrichtung, oder bei der \
  Erbringung von anderen wesentlichen Diensten in den im Anhang genannten Sektoren, die von diesem \
  oder diesen wesentlichen Diensten abhängen, bewirken."

def art7_1 : Zitat := zitat "32022L2557" "Art. 7 Abs. 1"
  "Bei der Bestimmung des Ausmaßes einer Störung gemäß Artikel 6 Absatz 2 Buchstabe c \
  berücksichtigen die Mitgliedstaaten die folgenden Kriterien: a) die Zahl der Nutzer, die den von \
  der betreffenden Einrichtung erbrachten wesentlichen Dienst in Anspruch nehmen; b) das Ausmaß \
  der Abhängigkeit anderer im Anhang festgelegten Sektoren und Teilsektoren von dem betreffenden \
  wesentlichen Dienst; c) die möglichen Auswirkungen von Sicherheitsvorfällen — hinsichtlich Ausmaß \
  und Dauer — auf wirtschaftliche und gesellschaftliche Tätigkeiten, die Umwelt, die öffentliche \
  Ordnung und Sicherheit oder die Gesundheit der Bevölkerung; d) den Marktanteil der Einrichtung \
  auf dem Markt für wesentliche Dienste oder für die betreffenden wesentlichen Dienste; e) das \
  geografische Gebiet, das von einem Sicherheitsvorfall betroffen sein könnte, einschließlich \
  etwaiger grenzüberschreitender Auswirkungen, unter Berücksichtigung der Schwachstellen, die mit \
  dem Grad der Isolierung bestimmter Arten geografischer Gebiete — zum Beispiel Inselregionen, \
  abgelegene Regionen oder Berggebiete — verbunden sind; f) die Bedeutung der Einrichtung für die \
  Aufrechterhaltung des wesentlichen Dienstes in ausreichendem Umfang, unter Berücksichtigung der \
  Verfügbarkeit von alternativen Mitteln für die Erbringung des betreffenden wesentlichen Dienstes."

def art8_zitat : Zitat := zitat "32022L2557" "Art. 8"
  "Die Mitgliedstaaten stellen sicher, dass Artikel 11 und die Kapitel III, IV und VI nicht für \
  die von ihnen ermittelten kritischen Einrichtungen in den Sektoren gelten, die unter den Nummern \
  3, 4 und 8 in der Tabelle im Anhang aufgeführt sind. Die Mitgliedstaaten können nationale \
  Vorschriften erlassen oder beibehalten, um ein höheres Maß an Resilienz für diese kritischen \
  Einrichtungen zu erreichen, sofern diese Vorschriften mit dem geltenden Unionsrecht vereinbar sind."

def art9_1_uabs2 : Zitat := zitat "32022L2557" "Art. 9 Abs. 1 UAbs. 2"
  "In Bezug auf die kritischen Einrichtungen in den Sektoren, die unter den Nummern 3 und 4 in der \
  Tabelle im Anhang dieser Richtlinie festgelegt sind, sind die zuständigen Behörden grundsätzlich \
  die in Artikel 46 der Verordnung (EU) 2022/2554 genannten zuständigen Behörden. In Bezug auf die \
  kritischen Einrichtungen in den Sektoren, die unter der Nummer 8 in der Tabelle im Anhang dieser \
  Richtlinie festgelegt sind, sind die zuständigen Behörden grundsätzlich die zuständigen Behörden \
  gemäß der Richtlinie (EU) 2022/2555. Die Mitgliedstaaten können im Einklang mit den bestehenden \
  nationalen Rahmen eine andere zuständige Behörde für die in den Absätzen 3, 4 und 8 der im Anhang \
  der vorliegenden Richtlinie festgelegten Tabelle aufgeführten Sektoren benennen."

def art9_3 : Zitat := zitat "32022L2557" "Art. 9 Abs. 3"
  "Bis zum 17. Juli 2028 und danach alle zwei Jahre legen die zentralen Anlaufstellen der \
  Kommission und der gemäß Artikel 19 genannten Gruppe für die Resilienz kritischer Einrichtungen \
  einen zusammenfassenden Bericht über die bei ihnen eingegangenen Meldungen, einschließlich der \
  Zahl der Meldungen, der Art der gemeldeten Sicherheitsvorfälle und der gemäß Artikel 15 Absatz 3 \
  ergriffenen Maßnahmen, vor."

def art10_1 : Zitat := zitat "32022L2557" "Art. 10 Abs. 1"
  "Die Mitgliedstaaten unterstützen kritische Einrichtungen bei der Verbesserung ihrer Resilienz. \
  Diese Unterstützung kann die Entwicklung von Leitfäden und Methoden, die Unterstützung der \
  Organisation von Übungen zur Überprüfung ihrer Resilienz und die Bereitstellung von Beratung und \
  Schulungen für Personal kritischer Einrichtungen umfassen."

def art25_zitat : Zitat := zitat "32022L2557" "Art. 25"
  "Die Kommission übermittelt dem Europäischen Parlament und dem Rat bis zum 17. Juli 2027 einen \
  Bericht, in dem sie bewertet, inwieweit jeder Mitgliedstaat die erforderlichen Maßnahmen \
  getroffen hat, um dieser Richtlinie nachzukommen."

def art25_abs2 : Zitat := zitat "32022L2557" "Art. 25 Abs. 2"
  "Die Kommission legt den ersten dieser Berichte bis zum 17. Juni 2029 vor Für die Zwecke der \
  Berichterstattung gemäß dieses Artikels berücksichtigt die Kommission entsprechende Dokumente \
  der Gruppe für die Resilienz kritischer Einrichtungen."

def art26_1 : Zitat := zitat "32022L2557" "Art. 26 Abs. 1"
  "Bis zum 17. Oktober 2024 erlassen und veröffentlichen die Mitgliedstaaten die erforderlichen \
  Vorschriften, um dieser Richtlinie nachzukommen. Sie setzen die Kommission unverzüglich davon in \
  Kenntnis. Sie wenden diese Vorschriften ab dem 18. Oktober 2024 an."

def art27_zitat : Zitat := zitat "32022L2557" "Art. 27"
  "Die Richtlinie 2008/114/EG wird mit Wirkung vom 18. Oktober 2024 aufgehoben. Bezugnahmen auf \
  die aufgehobene Richtlinie gelten als Bezugnahmen auf die vorliegende Richtlinie."

def art28_zitat : Zitat := zitat "32022L2557" "Art. 28"
  "Diese Richtlinie tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft."

def erwg5_weltraum_lebensmittel : Zitat := zitat "32022L2557" "ErwG 5"
  "folglich fallen Infrastrukturen, die sich im Eigentum der Union befinden oder von der Union \
  oder in ihrem Namen im Rahmen ihres Weltraumprogramms verwaltet oder betrieben werden, nicht in \
  den Anwendungsbereich dieser Richtlinie."

def erwg11_geringfuegig : Zitat := zitat "32022L2557" "ErwG 11"
  "Der Ausschluss von Einrichtungen der öffentlichen Verwaltung vom Anwendungsbereich dieser \
  Richtlinie sollte für Einrichtungen gelten, deren Tätigkeiten überwiegend in den Bereichen \
  nationale Sicherheit, öffentliche Sicherheit, Verteidigung oder Strafverfolgung, einschließlich \
  der Ermittlung, Aufdeckung und Verfolgung von Straftaten, ausgeübt werden. Jedoch sollten \
  Einrichtungen der öffentlichen Verwaltung, deren Tätigkeiten nur geringfügig mit diesen \
  Bereichen zusammenhängen, in den Anwendungsbereich dieser Richtlinie fallen."

def erwg11_regulierungsbefugnisse : Zitat := zitat "32022L2557" "ErwG 11"
  "Für die Zwecke dieser Richtlinie gelten Einrichtungen mit Regulierungsbefugnissen nicht als \
  Einrichtungen, die Tätigkeiten im Bereich der Strafverfolgung ausüben, und sind demnach nicht \
  vom Anwendungsbereich dieser Richtlinie ausgenommen."

def erwg11_art1_abs7_geringfuegig : Zitat := zitat "32022L2557" "ErwG 11"
  "Kritische Einrichtungen, deren Dienste oder Tätigkeiten nur geringfügig mit diesen Bereichen in \
  Zusammenhang stehen, sollten in den Anwendungsbereich dieser Richtlinie fallen."

def erwg20_digitale_infrastruktur : Zitat := zitat "32022L2557" "ErwG 20"
  "Angesichts dessen, dass die von Einrichtungen im Bereich digitale Infrastruktur erbrachten \
  Dienste für kritische Einrichtungen aller anderen Wirtschaftssektoren sehr wichtig sind, sollten \
  die Mitgliedstaaten jedoch auf der Grundlage der in der vorliegenden Richtlinie vorgesehenen \
  Kriterien und Verfahren auch Einrichtungen im Bereich digitale Infrastruktur als kritische \
  Einrichtungen ermitteln. Folglich sollten die Strategien, die Risikobewertungen durch \
  Mitgliedstaaten und die Unterstützungsmaßnahmen gemäß Kapitel II dieser Richtlinie Anwendung \
  finden."

def erwg21_finanzsektor : Zitat := zitat "32022L2557" "ErwG 21"
  "Dieser Rechtsrahmen wird durch die Verordnung (EU) 2022/2554 des Europäischen Parlaments und \
  des Rates (13) ergänzt, in der Anforderungen an Finanzunternehmen in Bezug auf den Umgang mit \
  Risiken der Informations- und Kommunikationstechnologie (IKT) und einschließlich hinsichtlich \
  des Schutzes physischer IKT-Infrastrukturen festgelegt sind. Da die Resilienz dieser \
  Einrichtungen daher umfassend abgedeckt wird, sollten Artikel 11 und die Kapitel III, IV und VI \
  dieser Richtlinie nicht für diese Einrichtungen gelten, damit Doppelarbeit und unnötiger \
  Verwaltungsaufwand vermieden werden."

def anhang_nr11_lebensmittel : Zitat := zitat "32022L2557" "Anhang Nr. 11"
  "Lebensmittelunternehmen im Sinne des Artikels 3 Nummer 2 der Verordnung (EG) Nr. 178/2002 des \
  Europäischen Parlaments und des Rates (22), die ausschließlich Logistik und Großhandel sowie \
  industrielle Großproduktion und -verarbeitung betreiben"

def delvo2023_2450_art1 : Zitat := zitat "32023R2450" "Art. 1"
  "Mit dieser Verordnung wird gemäß Artikel 5 Absatz 1 der Richtlinie (EU) 2022/2557 eine nicht \
  erschöpfende Liste wesentlicher Dienste im Sinne von Artikel 2 Nummer 5 jener Richtlinie in den \
  im Anhang jener Richtlinie aufgeführten Sektoren und Teilsektoren festgelegt."

def delvo2023_2450_art2_nr5_v_de : Zitat := zitat "32023R2450" "Art. 2 Nr. 5 Ziff. v"
  "Einrichtungen, die Medizinprodukte herstellen, die während einer Notlage im Bereich der \
  öffentlichen Gesundheit als kritisch eingestuft werden (Einrichtungen, die Medizinprodukte \
  herstellen);"

def delvo2023_2450_art2_nr9_de : Zitat := zitat "32023R2450" "Art. 2 Nr. 9"
  "Sektor „öffentlichen Verwaltung“: Dienstleistungen, die von Einrichtungen der öffentlichen \
  Verwaltung im Sinne von Artikel 2 Nummer 10 der Richtlinie (EU) 2022/2557 von Zentralregierungen \
  entsprechend der jeweiligen Definition der Mitgliedstaaten gemäß nationalem Recht erbracht werden \
  (Einrichtungen der öffentlichen Verwaltung von Zentralregierungen);"

def delvo2023_2450_art2_nr10_de : Zitat := zitat "32023R2450" "Art. 2 Nr. 10"
  "Sektor „Weltraum“: Betreiber von Bodeninfrastrukturen, die sich im Eigentum von Mitgliedstaaten \
  oder privaten Parteien befinden und von diesen verwaltet und betrieben werden und die Erbringung \
  von weltraumgestützten Diensten unterstützen, ausgenommen Anbieter öffentlicher elektronischer \
  Kommunikationsnetze (Betreiber von Bodeninfrastrukturen);"

def delvo2023_2450_art3 : Zitat := zitat "32023R2450" "Art. 3"
  "Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft. Diese Verordnung ist in allen ihren Teilen verbindlich und gilt \
  unmittelbar in jedem Mitgliedstaat."

/-! ## Gesetzliche Stichtage, Fristen und Überprüfungszyklen (Art. 4–6, 9, 19, 25–28) -/

/-- Inkrafttreten der CER-Richtlinie: 20. Tag nach Veröffentlichung im ABl. L 333 vom 27. 12. 2022
    (Art. 28): **16. Januar 2023**. -/
def datumInkrafttretenCER : DatumZahl := 20230116

/-- Frist für den Erlass des delegierten Rechtsakts mit der Liste wesentlicher Dienste
    (Art. 5 Abs. 1): **17. November 2023**. -/
def datumDelVO2023_2450BefugnisFrist : DatumZahl := 20231117

/-- Inkrafttreten der DelVO (EU) 2023/2450: 20. Tag nach Veröffentlichung am 30. 10. 2023
    (Art. 3 DelVO): **19. November 2023**. -/
def datumInkrafttretenDelVO2023_2450 : DatumZahl := 20231119

/-- Umsetzungsfrist der Mitgliedstaaten und Frist zur Mitteilung der Sanktionsvorschriften
    (Art. 26 Abs. 1 UAbs. 1, Art. 22 Satz 3): **17. Oktober 2024**. -/
def datumUmsetzungsfristCER : DatumZahl := 20241017

/-- Anwendungsbeginn der nationalen Umsetzungsvorschriften sowie Aufhebung der RL 2008/114/EG
    (Art. 26 Abs. 1 UAbs. 2, Art. 27): **18. Oktober 2024**. -/
def datumAnwendungsbeginnCER : DatumZahl := 20241018

/-- Frist für das erste Arbeitsprogramm der Gruppe für die Resilienz kritischer Einrichtungen
    (Art. 19 Abs. 4): **17. Januar 2025**. -/
def datumArbeitsprogrammCerGruppeFrist : DatumZahl := 20250117

/-- Frist für die Verabschiedung der nationalen Resilienzstrategie (Art. 4 Abs. 1) sowie die erste
    mitgliedstaatliche Risikobewertung (Art. 5 Abs. 1): **17. Januar 2026**. -/
def datumStrategieUndMsRisikobewertungFrist : DatumZahl := 20260117

/-- Frist für die erstmalige Ermittlung kritischer Einrichtungen in allen 11 Sektoren
    (Art. 6 Abs. 1): **17. Juli 2026**. -/
def datumErmittlungKritischeEinrichtungenFrist : DatumZahl := 20260717

/-- Frist für den zusammenfassenden Bericht der Kommission an die CER-Gruppe (Art. 19 Abs. 7):
    **17. Januar 2027**. -/
def datumKommissionZusammenfassungCerGruppeFrist : DatumZahl := 20270117

/-- Frist für den Kommissionsbericht über die Maßnahmen der Mitgliedstaaten (Art. 25 Abs. 1):
    **17. Juli 2027**. -/
def datumKommissionUmsetzungsberichtFrist : DatumZahl := 20270717

/-- Frist für den ersten zweijährlichen zusammenfassenden Meldebericht der zentralen Anlaufstellen
    (Art. 9 Abs. 3): **17. Juli 2028**. -/
def datumZentraleAnlaufstelleBerichtFrist : DatumZahl := 20280717

/-- Frist für den ersten regelmäßigen Überprüfungsbericht der Kommission an EP und Rat
    (Art. 25 Abs. 2): **17. Juni 2029**. -/
def datumKommissionUeberpruefungFrist : DatumZahl := 20290617

/-- Höchstzyklus in Jahren für die Überprüfung bzw. Aktualisierung von Strategie (Art. 4 Abs. 2),
    MS-Risikobewertung (Art. 5 Abs. 1), Liste kritischer Einrichtungen (Art. 6 Abs. 5) und
    Kommissionsübermittlung nach Art. 7 Abs. 2 UAbs. 3: **4 Jahre**. -/
def ueberpruefungsZyklusJahreCER : Nat := 4

/-- Mitteilungsfrist an die Kommission für Strategie (Art. 4 Abs. 3), MS-Risikobewertung
    (Art. 5 Abs. 4) sowie Benennung der zuständigen Behörde / zentralen Anlaufstelle
    (Art. 9 Abs. 7): **3 Monate**. -/
def mitteilungsFristKommissionMonateCER : Nat := 3

/-- Prüft die Einhaltung der Umsetzungsfrist nach Art. 26 Abs. 1 UAbs. 1 (`≤ 17. 10. 2024`). -/
def umsetzungsfristEingehaltenCER (datum : DatumZahl) : Bool :=
  datum ≤ datumUmsetzungsfristCER

/-- Prüft den Anwendungsbeginn der CER-Vorschriften und die Aufhebung der RL 2008/114/EG ab dem
    `18. 10. 2024` (Art. 26 Abs. 1 UAbs. 2, Art. 27). -/
def cerAnzuwendenAm (datum : DatumZahl) : Bool :=
  datum ≥ datumAnwendungsbeginnCER

/-- Prüft, ob die Richtlinie 2008/114/EG am `datum` bereits aufgehoben ist (Art. 27: ab `18. 10. 2024`). -/
def rl2008_114AufgehobenAm (datum : DatumZahl) : Bool :=
  datum ≥ datumAnwendungsbeginnCER

/-- Prüft die Einhaltung der Frist für nationale Resilienzstrategie und MS-Risikobewertung
    (`≤ 17. 1. 2026`, Art. 4 Abs. 1, Art. 5 Abs. 1). -/
def strategieUndRisikobewertungFristEingehalten (datum : DatumZahl) : Bool :=
  datum ≤ datumStrategieUndMsRisikobewertungFrist

/-- Prüft die Einhaltung der Ermittlungsfrist kritischer Einrichtungen (`≤ 17. 7. 2026`, Art. 6 Abs. 1). -/
def ermittlungsfristArt6Abs1Eingehalten (datum : DatumZahl) : Bool :=
  datum ≤ datumErmittlungKritischeEinrichtungenFrist

/-- Prüft den vierjährigen Überprüfungszyklus (`≤ 4` Jahre; Art. 4 Abs. 2, Art. 5 Abs. 1,
    Art. 6 Abs. 5, Art. 7 Abs. 2 UAbs. 3). -/
def ueberpruefungszyklusEingehaltenCER (jahreSeitLetzterPruefung : Nat) : Bool :=
  jahreSeitLetzterPruefung ≤ ueberpruefungsZyklusJahreCER

/-- Prüft die 3-Monats-Mitteilungsfrist an die Kommission (Art. 4 Abs. 3, Art. 5 Abs. 4, Art. 9 Abs. 7). -/
def kommissionsMitteilungFristgerechtCER (d : MonatsDauer) : Bool :=
  innerhalbMonate d mitteilungsFristKommissionMonateCER

/-- Zeitlicher Richtlinienrahmen der CER-Richtlinie (Art. 26 Abs. 1, Art. 28):
    * Vor dem Inkrafttreten (`< 16. 1. 2023`): `.nein`.
    * Zwischen Inkrafttreten und Anwendungsbeginn (`16. 1. 2023 ≤ datum < 18. 10. 2024`): nur bei
      vorzeitiger nationaler Umsetzung und Anwendung (`.ja`), ohne Umsetzung `.nein`, bei `none`
      `.offen`.
    * Ab dem `18. 10. 2024` (`≥ 20241018`): bei nationaler Umsetzung `.ja`; bei fehlender oder
      unbekannter Umsetzung bleibt das Ergebnis ehrlich `.offen` (richtlinienrechtlicher
      Umsetzungsstand; gegen Private ohnehin keine horizontale Direktwirkung, gegenüber staatlichen
      Stellen hängt unmittelbare Wirkung von hinreichender Bestimmtheit ab). -/
def richtlinienRahmenAnwendbarCER (stichtag : DatumZahl) (umgesetzt : Option Bool) : Ergebnis :=
  if stichtag < datumInkrafttretenCER then
    .nein
  else if stichtag < datumAnwendungsbeginnCER then
    optionBoolZuErgebnis umgesetzt
  else
    match umgesetzt with
    | some true => .ja
    | some false | none => .offen

theorem richtlinienRahmenAnwendbarCER_monoton (stichtag : DatumZahl)
    {u₁ u₂ : Option Bool} (hu : optionBoolInfoLe u₁ u₂) :
    ergebnisInfoLe (richtlinienRahmenAnwendbarCER stichtag u₁)
      (richtlinienRahmenAnwendbarCER stichtag u₂) := by
  unfold richtlinienRahmenAnwendbarCER
  split
  · exact ergebnisInfoLe_refl _
  · split
    · exact optionBoolZuErgebnis_monoton hu
    · cases u₁ <;> cases u₂ <;> simp_all [optionBoolInfoLe, ergebnisInfoLe]

/-! ## Alle 11 Sektoren, 19 Teilsektor-Positionen (Anhang) und 64 wesentliche Dienste (DelVO (EU) 2023/2450) -/

/-- Die **11 Sektoren** der Tabelle im Anhang der RL (EU) 2022/2557. -/
inductive SektorCER where
  /-- Nr. 1: Energie (5 Teilsektoren: Strom, Fernwärme und -kälte, Erdöl, Erdgas, Wasserstoff). -/
  | energie
  /-- Nr. 2: Verkehr (5 Teilsektoren: Luftfahrt, Schiene, Schifffahrt, Straße, öffentlicher Verkehr). -/
  | verkehr
  /-- Nr. 3: Bankwesen (Art.-8-Sektor!). -/
  | bankwesen
  /-- Nr. 4: Finanzmarktinfrastrukturen (Art.-8-Sektor!). -/
  | finanzmarktinfrastrukturen
  /-- Nr. 5: Gesundheit. -/
  | gesundheit
  /-- Nr. 6: Trinkwasser. -/
  | trinkwasser
  /-- Nr. 7: Abwasser. -/
  | abwasser
  /-- Nr. 8: Digitale Infrastruktur (Art.-8-Sektor!). -/
  | digitaleInfrastruktur
  /-- Nr. 9: Öffentliche Verwaltung (Zentralregierungen). -/
  | oeffentlicheVerwaltung
  /-- Nr. 10: Weltraum (mitgliedstaatliche oder private Bodeninfrastrukturen). -/
  | weltraum
  /-- Nr. 11: Produktion, Verarbeitung und Vertrieb von Lebensmitteln. -/
  | lebensmittel
deriving DecidableEq, Repr

namespace SektorCER

/-- Vollständige Aufzählung aller 11 Sektoren des Anhangs der RL (EU) 2022/2557. -/
def alle : List SektorCER :=
  [ .energie, .verkehr, .bankwesen, .finanzmarktinfrastrukturen, .gesundheit,
    .trinkwasser, .abwasser, .digitaleInfrastruktur, .oeffentlicheVerwaltung,
    .weltraum, .lebensmittel ]

theorem alle_laenge : alle.length = 11 := rfl
theorem alle_nodup : alle.Nodup := by decide
theorem mem_alle (s : SektorCER) : s ∈ alle := by cases s <;> decide

/-- Ordnungsnummer `1..11` des Sektors in der Tabelle des Anhangs der RL (EU) 2022/2557. -/
def anhangNummer : SektorCER → Nat
  | .energie => 1
  | .verkehr => 2
  | .bankwesen => 3
  | .finanzmarktinfrastrukturen => 4
  | .gesundheit => 5
  | .trinkwasser => 6
  | .abwasser => 7
  | .digitaleInfrastruktur => 8
  | .oeffentlicheVerwaltung => 9
  | .weltraum => 10
  | .lebensmittel => 11

end SektorCER

/-- Die 5 Teilsektoren des Sektors 1 „Energie“ im Anhang der RL (EU) 2022/2557. -/
inductive TeilsektorEnergie where
  | strom
  | fernwaermeUndKaelte
  | erdoel
  | erdgas
  | wasserstoff
deriving DecidableEq, Repr

/-- Die 5 Teilsektoren des Sektors 2 „Verkehr“ im Anhang der RL (EU) 2022/2557. -/
inductive TeilsektorVerkehr where
  | luftfahrt
  | schienenverkehr
  | schifffahrt
  | strassenverkehr
  | oeffentlicherVerkehr
deriving DecidableEq, Repr

/-- Alle **19 granularen Sektor- und Teilsektor-Positionen** der Tabelle im Anhang der RL (EU) 2022/2557
    und des Art. 2 DelVO (EU) 2023/2450. -/
inductive SektorUndTeilsektorCER where
  | energie (t : TeilsektorEnergie)
  | verkehr (t : TeilsektorVerkehr)
  | bankwesen
  | finanzmarktinfrastrukturen
  | gesundheit
  | trinkwasser
  | abwasser
  | digitaleInfrastruktur
  | oeffentlicheVerwaltung
  | weltraum
  | lebensmittel
deriving DecidableEq, Repr

namespace SektorUndTeilsektorCER

def alle : List SektorUndTeilsektorCER :=
  [ .energie .strom, .energie .fernwaermeUndKaelte, .energie .erdoel,
    .energie .erdgas, .energie .wasserstoff,
    .verkehr .luftfahrt, .verkehr .schienenverkehr, .verkehr .schifffahrt,
    .verkehr .strassenverkehr, .verkehr .oeffentlicherVerkehr,
    .bankwesen, .finanzmarktinfrastrukturen, .gesundheit, .trinkwasser,
    .abwasser, .digitaleInfrastruktur, .oeffentlicheVerwaltung,
    .weltraum, .lebensmittel ]

theorem alle_laenge : alle.length = 19 := rfl
theorem alle_nodup : alle.Nodup := by decide
theorem mem_alle (st : SektorUndTeilsektorCER) : st ∈ alle := by
  cases st with
  | energie t => cases t <;> decide
  | verkehr t => cases t <;> decide
  | _ => decide

/-- Projektion auf den übergeordneten Sektor (Nr. 1–11). -/
def zuSektor : SektorUndTeilsektorCER → SektorCER
  | .energie _ => .energie
  | .verkehr _ => .verkehr
  | .bankwesen => .bankwesen
  | .finanzmarktinfrastrukturen => .finanzmarktinfrastrukturen
  | .gesundheit => .gesundheit
  | .trinkwasser => .trinkwasser
  | .abwasser => .abwasser
  | .digitaleInfrastruktur => .digitaleInfrastruktur
  | .oeffentlicheVerwaltung => .oeffentlicheVerwaltung
  | .weltraum => .weltraum
  | .lebensmittel => .lebensmittel

end SektorUndTeilsektorCER

/-- Vollständiger Katalog aller **64 wesentlichen Dienste** der nicht erschöpfenden Liste nach
    **Art. 2 DelVO (EU) 2023/2450** (geordnet nach Nr. 1 bis Nr. 11).
    Sprachhinweis (verifiziert gegen DE/EN/FR CELLAR): Bei `gesundheitHerstellungKritischeMedizinprodukte`
    (Nr. 5 Ziff. v) und `weltraumBetriebBodeninfrastrukturen` (Nr. 10) bezeichnet die deutsche
    Fassung redaktionell ungenau die Einrichtung („Einrichtungen, die Medizinprodukte herstellen“ /
    „Betreiber von Bodeninfrastrukturen“) statt des Dienstes (EN: *„manufacturing of medical
    devices …“* / *„operation of ground-based infrastructure …“*; FR: *„fabrication …“* /
    *„exploitation …“*). -/
inductive WesentlicherDienstDelVO2023_2450 where
  -- 1.a Strom (i–viii)
  | stromElektrizitaetsversorgung
  | stromVerteilernetzBetrieb
  | stromUebertragungsnetzBetrieb
  | stromElektrizitaetserzeugung
  | stromNominierteStrommarktbetreiber
  | stromLaststeuerung
  | stromAggregierung
  | stromEnergiespeicherung
  -- 1.b Fernwärme und -kälte
  | fernwaermeUndKaelteBereitstellung
  -- 1.c Erdöl (i–v)
  | erdoelFernleitung
  | erdoelProduktion
  | erdoelRaffinationUndAufbereitung
  | erdoelLagerung
  | erdoelVerwaltungVorraete
  -- 1.d Erdgas (i–viii)
  | erdgasLieferung
  | erdgasVerteilung
  | erdgasFernleitung
  | erdgasSpeicherung
  | erdgasLngSystemBetrieb
  | erdgasGewinnung
  | erdgasAnkauf
  | erdgasRaffinationUndAufbereitung
  -- 1.e Wasserstoff (i–iii)
  | wasserstoffErzeugung
  | wasserstoffSpeicherung
  | wasserstoffFernleitung
  -- 2.a Luftfahrt (i–iii)
  | luftfahrtGewerblicheLuftverkehrsdienste
  | luftfahrtFlughaefenBetrieb
  | luftfahrtFlugverkehrskontrolldienste
  -- 2.b Schienenverkehr (i–iv)
  | schieneVerkehrsdienstleistungen
  | schieneEisenbahninfrastrukturBetrieb
  | schieneServiceeinrichtungenBetrieb
  | schieneVerkehrsmanagementUndZugsteuerung
  -- 2.c Schifffahrt (i–iii)
  | schifffahrtBinnenSeeKuestenDienste
  | schifffahrtHaefenUndHafenanlagenBetrieb
  | schifffahrtSchiffsverkehrsdienste
  -- 2.d Straßenverkehr (i–ii)
  | strasseVerkehrsmanagementkontrolle
  | strasseIntelligenteVerkehrsdienste
  -- 2.e Öffentlicher Verkehr
  | oeffentlicherPersonenverkehrSchieneStrasse
  -- 3. Bankwesen (i–ii)
  | bankwesenEntgegennahmeEinlagen
  | bankwesenKreditvergabe
  -- 4. Finanzmarktinfrastrukturen (i–ii)
  | fmiBetriebHandelsplatz
  | fmiBetriebClearingsysteme
  -- 5. Gesundheit (i–vi)
  | gesundheitErbringungGesundheitsdienstleistungen
  | gesundheitAnalysenEuReferenzlaboratorium
  | gesundheitForschungEntwicklungArzneimittel
  | gesundheitHerstellungPharmazeutischeGrundstoffe
  | gesundheitHerstellungKritischeMedizinprodukte
  | gesundheitVertriebArzneimittelGrosshandel
  -- 6. Trinkwasser
  | trinkwasserVersorgungUndLieferung
  -- 7. Abwasser
  | abwasserSammlungEntsorgungBehandlung
  -- 8. Digitale Infrastruktur (i–ix)
  | digitalInternetKnotenBetrieb
  | digitalDnsDienste
  | digitalTldNamenregister
  | digitalCloudComputingDienste
  | digitalRechenzentrumsdienste
  | digitalInhaltszustellnetze
  | digitalVertrauensdienste
  | digitalOeffentlicheElektronischeKommunikationsdienste
  | digitalOeffentlicheElektronischeKommunikationsnetze
  -- 9. Öffentliche Verwaltung
  | oeffentlicheVerwaltungZentralregierungenDienste
  -- 10. Weltraum
  | weltraumBetriebBodeninfrastrukturen
  -- 11. Produktion, Verarbeitung und Vertrieb von Lebensmitteln (i–iii)
  | lebensmittelIndustrielleGrossproduktionVerarbeitung
  | lebensmittelKettendiensteLagerungLogistik
  | lebensmittelGrosshandelsvertrieb
deriving DecidableEq, Repr

namespace WesentlicherDienstDelVO2023_2450

def alle : List WesentlicherDienstDelVO2023_2450 :=
  [ .stromElektrizitaetsversorgung, .stromVerteilernetzBetrieb, .stromUebertragungsnetzBetrieb,
    .stromElektrizitaetserzeugung, .stromNominierteStrommarktbetreiber, .stromLaststeuerung,
    .stromAggregierung, .stromEnergiespeicherung,
    .fernwaermeUndKaelteBereitstellung,
    .erdoelFernleitung, .erdoelProduktion, .erdoelRaffinationUndAufbereitung,
    .erdoelLagerung, .erdoelVerwaltungVorraete,
    .erdgasLieferung, .erdgasVerteilung, .erdgasFernleitung, .erdgasSpeicherung,
    .erdgasLngSystemBetrieb, .erdgasGewinnung, .erdgasAnkauf, .erdgasRaffinationUndAufbereitung,
    .wasserstoffErzeugung, .wasserstoffSpeicherung, .wasserstoffFernleitung,
    .luftfahrtGewerblicheLuftverkehrsdienste, .luftfahrtFlughaefenBetrieb,
    .luftfahrtFlugverkehrskontrolldienste,
    .schieneVerkehrsdienstleistungen, .schieneEisenbahninfrastrukturBetrieb,
    .schieneServiceeinrichtungenBetrieb, .schieneVerkehrsmanagementUndZugsteuerung,
    .schifffahrtBinnenSeeKuestenDienste, .schifffahrtHaefenUndHafenanlagenBetrieb,
    .schifffahrtSchiffsverkehrsdienste,
    .strasseVerkehrsmanagementkontrolle, .strasseIntelligenteVerkehrsdienste,
    .oeffentlicherPersonenverkehrSchieneStrasse,
    .bankwesenEntgegennahmeEinlagen, .bankwesenKreditvergabe,
    .fmiBetriebHandelsplatz, .fmiBetriebClearingsysteme,
    .gesundheitErbringungGesundheitsdienstleistungen, .gesundheitAnalysenEuReferenzlaboratorium,
    .gesundheitForschungEntwicklungArzneimittel, .gesundheitHerstellungPharmazeutischeGrundstoffe,
    .gesundheitHerstellungKritischeMedizinprodukte, .gesundheitVertriebArzneimittelGrosshandel,
    .trinkwasserVersorgungUndLieferung,
    .abwasserSammlungEntsorgungBehandlung,
    .digitalInternetKnotenBetrieb, .digitalDnsDienste, .digitalTldNamenregister,
    .digitalCloudComputingDienste, .digitalRechenzentrumsdienste, .digitalInhaltszustellnetze,
    .digitalVertrauensdienste, .digitalOeffentlicheElektronischeKommunikationsdienste,
    .digitalOeffentlicheElektronischeKommunikationsnetze,
    .oeffentlicheVerwaltungZentralregierungenDienste,
    .weltraumBetriebBodeninfrastrukturen,
    .lebensmittelIndustrielleGrossproduktionVerarbeitung, .lebensmittelKettendiensteLagerungLogistik,
    .lebensmittelGrosshandelsvertrieb ]

theorem alle_laenge : alle.length = 64 := rfl
theorem alle_nodup : alle.Nodup := by decide
theorem mem_alle (d : WesentlicherDienstDelVO2023_2450) : d ∈ alle := by cases d <;> decide

/-- Ordnet jeden wesentlichen Dienst der DelVO (EU) 2023/2450 exakt seiner Sektor- oder Teilsektor-
    Position im Anhang der RL (EU) 2022/2557 zu. -/
def sektorUndTeilsektor : WesentlicherDienstDelVO2023_2450 → SektorUndTeilsektorCER
  | .stromElektrizitaetsversorgung | .stromVerteilernetzBetrieb
  | .stromUebertragungsnetzBetrieb | .stromElektrizitaetserzeugung
  | .stromNominierteStrommarktbetreiber | .stromLaststeuerung
  | .stromAggregierung | .stromEnergiespeicherung => .energie .strom
  | .fernwaermeUndKaelteBereitstellung => .energie .fernwaermeUndKaelte
  | .erdoelFernleitung | .erdoelProduktion | .erdoelRaffinationUndAufbereitung
  | .erdoelLagerung | .erdoelVerwaltungVorraete => .energie .erdoel
  | .erdgasLieferung | .erdgasVerteilung | .erdgasFernleitung | .erdgasSpeicherung
  | .erdgasLngSystemBetrieb | .erdgasGewinnung | .erdgasAnkauf
  | .erdgasRaffinationUndAufbereitung => .energie .erdgas
  | .wasserstoffErzeugung | .wasserstoffSpeicherung
  | .wasserstoffFernleitung => .energie .wasserstoff
  | .luftfahrtGewerblicheLuftverkehrsdienste | .luftfahrtFlughaefenBetrieb
  | .luftfahrtFlugverkehrskontrolldienste => .verkehr .luftfahrt
  | .schieneVerkehrsdienstleistungen | .schieneEisenbahninfrastrukturBetrieb
  | .schieneServiceeinrichtungenBetrieb
  | .schieneVerkehrsmanagementUndZugsteuerung => .verkehr .schienenverkehr
  | .schifffahrtBinnenSeeKuestenDienste | .schifffahrtHaefenUndHafenanlagenBetrieb
  | .schifffahrtSchiffsverkehrsdienste => .verkehr .schifffahrt
  | .strasseVerkehrsmanagementkontrolle
  | .strasseIntelligenteVerkehrsdienste => .verkehr .strassenverkehr
  | .oeffentlicherPersonenverkehrSchieneStrasse => .verkehr .oeffentlicherVerkehr
  | .bankwesenEntgegennahmeEinlagen | .bankwesenKreditvergabe => .bankwesen
  | .fmiBetriebHandelsplatz | .fmiBetriebClearingsysteme => .finanzmarktinfrastrukturen
  | .gesundheitErbringungGesundheitsdienstleistungen
  | .gesundheitAnalysenEuReferenzlaboratorium
  | .gesundheitForschungEntwicklungArzneimittel
  | .gesundheitHerstellungPharmazeutischeGrundstoffe
  | .gesundheitHerstellungKritischeMedizinprodukte
  | .gesundheitVertriebArzneimittelGrosshandel => .gesundheit
  | .trinkwasserVersorgungUndLieferung => .trinkwasser
  | .abwasserSammlungEntsorgungBehandlung => .abwasser
  | .digitalInternetKnotenBetrieb | .digitalDnsDienste | .digitalTldNamenregister
  | .digitalCloudComputingDienste | .digitalRechenzentrumsdienste
  | .digitalInhaltszustellnetze | .digitalVertrauensdienste
  | .digitalOeffentlicheElektronischeKommunikationsdienste
  | .digitalOeffentlicheElektronischeKommunikationsnetze => .digitaleInfrastruktur
  | .oeffentlicheVerwaltungZentralregierungenDienste => .oeffentlicheVerwaltung
  | .weltraumBetriebBodeninfrastrukturen => .weltraum
  | .lebensmittelIndustrielleGrossproduktionVerarbeitung
  | .lebensmittelKettendiensteLagerungLogistik
  | .lebensmittelGrosshandelsvertrieb => .lebensmittel

/-- Alle 19 Sektor- und Teilsektor-Positionen des Anhangs der RL (EU) 2022/2557 sind durch mindestens
    einen wesentlichen Dienst in Art. 2 DelVO (EU) 2023/2450 abgedeckt. -/
theorem alle_19_positionen_abgedeckt (st : SektorUndTeilsektorCER) :
    ∃ d ∈ alle, sektorUndTeilsektor d = st := by
  have h : SektorUndTeilsektorCER.alle.all
      (fun p => alle.any (fun d => sektorUndTeilsektor d == p)) = true := by
    decide
  have hmem : st ∈ SektorUndTeilsektorCER.alle := SektorUndTeilsektorCER.mem_alle st
  have h1 := List.all_eq_true.mp h st hmem
  rcases List.any_eq_true.mp h1 with ⟨d, hd, heq⟩
  exact ⟨d, hd, beq_iff_eq.mp heq⟩

end WesentlicherDienstDelVO2023_2450

/-! ## Art. 8 Lex-specialis-Freistellung und Art. 9 Abs. 1 Behördenzuständigkeit -/

/-- Prüft, ob ein Sektor zu den drei **Art.-8-Sektoren** gehört (Nr. 3 Bankwesen,
    Nr. 4 Finanzmarktinfrastrukturen, Nr. 8 Digitale Infrastruktur). -/
def istArt8Sektor : SektorCER → Bool
  | .bankwesen | .finanzmarktinfrastrukturen | .digitaleInfrastruktur => true
  | _ => false

/-- Grundsätzliche behördliche Zuständigkeit nach **Art. 9 Abs. 1 UAbs. 1–2**
    (vorbehaltlich abweichender nationaler Benennung nach Art. 9 Abs. 1 UAbs. 2 Satz 3). -/
inductive ZustaendigeBehoerdeRegelArt9 where
  /-- Allgemeine nationale CER-Behörde (Art. 9 Abs. 1 UAbs. 1). -/
  | allgemeineCerBehoerde
  /-- Grundsätzlich die nach Art. 46 VO (EU) 2022/2554 (DORA) zuständigen Behörden
      (Sektoren Nr. 3 und 4, Art. 9 Abs. 1 UAbs. 2 Satz 1). -/
  | grundsaetzlichDoraArt46Behoerde
  /-- Grundsätzlich die nach RL (EU) 2022/2555 (NIS-2) zuständigen Behörden
      (Sektor Nr. 8, Art. 9 Abs. 1 UAbs. 2 Satz 2). -/
  | grundsaetzlichNis2Behoerde
deriving DecidableEq, Repr

/-- Ordnet jedem der 11 CER-Sektoren die gesetzliche Regelzuständigkeit nach Art. 9 Abs. 1 zu. -/
def zustaendigeBehoerdeRegelArt9 : SektorCER → ZustaendigeBehoerdeRegelArt9
  | .bankwesen | .finanzmarktinfrastrukturen => .grundsaetzlichDoraArt46Behoerde
  | .digitaleInfrastruktur => .grundsaetzlichNis2Behoerde
  | _ => .allgemeineCerBehoerde

/-! ## Ausschluss-, Vorrang- und Freistellungstatbestände (Art. 1 Abs. 2–8, Art. 2 Nr. 10, Art. 8, ErwG 10–11) -/

/-- Die vier in **Art. 1 Abs. 7** und **Art. 8** ausdrücklich genannten Regelungsblöcke, die
    (ganz oder — bei Art. 1 Abs. 7 — auch nur *teilweise*) ausgenommen werden können, während
    Kapitel II (Art. 4–10) und Kapitel V unberührt bleiben. -/
inductive CerRegelungsBlock where
  | artikel11Konsultationen
  | kapitelIIIResilienzpflichten
  | kapitelIVEuropaeischeBedeutung
  | kapitelVIAufsichtUndDurchsetzung
deriving DecidableEq, Repr

/-- Granularer Umfang einer mitgliedstaatlichen **Voll- oder Teilbefreiung nach Art. 1 Abs. 7**
    („dass Artikel 11 und die Kapitel III, IV und VI, **ganz oder teilweise**, keine Anwendung
    finden“). Jeder Block wird eigenständig als `Option Bool` geführt (`some true` = ausgenommen,
    `some false` = nicht ausgenommen, `none` = offen). -/
structure TeilAusnahmeArt1Abs7Umfang where
  artikel11Ausgenommen : Option Bool
  kapitelIIIAusgenommen : Option Bool
  kapitelIVAusgenommen : Option Bool
  kapitelVIAusgenommen : Option Bool
deriving DecidableEq, Repr

namespace TeilAusnahmeArt1Abs7Umfang

/-- Keine mitgliedstaatliche Ausnahme nach Art. 1 Abs. 7 für irgendeinen Block. -/
def keine : TeilAusnahmeArt1Abs7Umfang where
  artikel11Ausgenommen := some false
  kapitelIIIAusgenommen := some false
  kapitelIVAusgenommen := some false
  kapitelVIAusgenommen := some false

/-- Vollständige mitgliedstaatliche Ausnahme nach Art. 1 Abs. 7 für Art. 11 und Kap. III, IV, VI. -/
def vollstaendig : TeilAusnahmeArt1Abs7Umfang where
  artikel11Ausgenommen := some true
  kapitelIIIAusgenommen := some true
  kapitelIVAusgenommen := some true
  kapitelVIAusgenommen := some true

/-- Beispiel einer echten Teilbefreiung nach Art. 1 Abs. 7: nur Art. 11 (MS-Konsultationen)
    ausgenommen, während Kap. III, IV und VI fortgelten. -/
def nurArtikel11 : TeilAusnahmeArt1Abs7Umfang where
  artikel11Ausgenommen := some true
  kapitelIIIAusgenommen := some false
  kapitelIVAusgenommen := some false
  kapitelVIAusgenommen := some false

/-- Projektion auf einen einzelnen Regelungsblock. -/
def fuerBlock (u : TeilAusnahmeArt1Abs7Umfang) : CerRegelungsBlock → Option Bool
  | .artikel11Konsultationen => u.artikel11Ausgenommen
  | .kapitelIIIResilienzpflichten => u.kapitelIIIAusgenommen
  | .kapitelIVEuropaeischeBedeutung => u.kapitelIVAusgenommen
  | .kapitelVIAufsichtUndDurchsetzung => u.kapitelVIAusgenommen

end TeilAusnahmeArt1Abs7Umfang

/-- Informationsordnung auf `TeilAusnahmeArt1Abs7Umfang`. -/
def teilAusnahmeArt1Abs7InfoLe (u₁ u₂ : TeilAusnahmeArt1Abs7Umfang) : Prop :=
  optionBoolInfoLe u₁.artikel11Ausgenommen u₂.artikel11Ausgenommen ∧
  optionBoolInfoLe u₁.kapitelIIIAusgenommen u₂.kapitelIIIAusgenommen ∧
  optionBoolInfoLe u₁.kapitelIVAusgenommen u₂.kapitelIVAusgenommen ∧
  optionBoolInfoLe u₁.kapitelVIAusgenommen u₂.kapitelVIAusgenommen

theorem teilAusnahmeArt1Abs7InfoLe_fuerBlock {u₁ u₂ : TeilAusnahmeArt1Abs7Umfang}
    (h : teilAusnahmeArt1Abs7InfoLe u₁ u₂) (b : CerRegelungsBlock) :
    optionBoolInfoLe (u₁.fuerBlock b) (u₂.fuerBlock b) := by
  cases b
  · exact h.1
  · exact h.2.1
  · exact h.2.2.1
  · exact h.2.2.2

/-- Vollständige, norm- und blokkgranulare Ausschluss- und Vorranglage nach Art. 1 Abs. 2–8,
    Art. 2 Nr. 10, Art. 8 und Anhang (einschließlich der Eingrenzungen aus **ErwG 5, 10 und 11**;
    ohne versteckte Standardannahmen). -/
structure AusschlussUndVorrangLageArt1 where
  /-- **Art. 1 Abs. 2**: Betrifft die konkret geprüfte *Angelegenheit* (z. B. Cybersicherheit) den
      Anwendungsbereich der NIS-2-RL (EU) 2022/2555 (unbeschadet des Art. 8)?
      Wichtig: Schließt ausschließlich diese NIS-2-Angelegenheit aus — nicht die übrigen physischen
      Resilienzpflichten der Einrichtung nach Art. 11 und Kap. III, IV, VI! -/
  angelegenheitUnterNis2Art1Abs2 : Option Bool
  /-- **Art. 1 Abs. 3 & ErwG 10**: Verpflichtet ein sektorspezifischer Unionsrechtsakt zu
      Resilienzmaßnahmen UND hat der Mitgliedstaat diese Anforderungen den *entsprechenden*
      CER-Verpflichtungen als zumindest gleichwertig anerkannt?
      Sperrt ausschließlich die *entsprechenden* Bestimmungen einschließlich der zugehörigen
      Aufsicht/Durchsetzung nach Kapitel VI — niemals pauschal Art. 11 oder Kapitel IV! -/
  sektoraleGleichwertigkeitAnerkanntArt1Abs3 : Option Bool
  /-- **Art. 1 Abs. 3 & ErwG 10 (Reichweite)**: Erfasst die anerkannte sektorale Gleichwertigkeit
      das *gesamte* Kapitel III (einschl. der zugehörigen Kap.-VI-Aufsicht *über Kapitel III*,
      jedoch unbeschadet von Kapitel VI für fortgeltende Pflichten insb. aus Kapitel IV) oder nur
      einzelne entsprechende Verpflichtungen (`some false` = nur Einzelpflichten, übrige
      Kap.-III- und Kap.-VI-Pflichten bleiben anwendbar)? -/
  gleichwertigkeitErfasstGesamtesKapitelIIIArt1Abs3 : Option Bool
  /-- **Art. 2 Nr. 10** (nur für Sektor `oeffentlicheVerwaltung`): Gehört die Stelle zu Justiz,
      Parlamenten oder Zentralbanken (gesetzlich aus dem Begriff „Einrichtung der öffentlichen
      Verwaltung“ ausgenommen)? -/
  istJustizParlamentOderZentralbankArt2Nr10 : Option Bool
  /-- **Art. 1 Abs. 6 i. V. m. ErwG 11** (nur für Sektor `oeffentlicheVerwaltung`): Übt die
      Einrichtung der öffentlichen Verwaltung ihre Tätigkeiten *überwiegend* in den Bereichen
      nationale Sicherheit, öffentliche Sicherheit, Verteidigung oder Strafverfolgung — einschl.
      Ermittlung, Aufdeckung und Verfolgung von Straftaten — aus? -/
  oeffentlicheVerwaltungUeberwiegendSicherheitArt1Abs6 : Option Bool
  /-- **ErwG 11 (Geringfügigkeitsschranke für Art. 1 Abs. 6 und Abs. 7)**: Hängen die Tätigkeiten
      oder Dienste lediglich *geringfügig* mit den Bereichen nationale/öffentliche Sicherheit,
      Verteidigung oder Strafverfolgung zusammen? Falls `some true`, greift nach ErwG 11 **weder**
      der Vollausschluss nach Art. 1 Abs. 6 **noch** die Befreiung nach Art. 1 Abs. 7! -/
  nurGeringfuegigerSicherheitsBezugErwg11 : Option Bool
  /-- **ErwG 11 (Regulierungsbefugnisse ≠ Strafverfolgung)**: Beruht die angenommene
      Strafverfolgungs-Einordnung allein auf *Regulierungsbefugnissen*? Nach ErwG 11 gelten
      Einrichtungen mit Regulierungsbefugnissen ausdrücklich **nicht** als Einrichtungen der
      Strafverfolgung (`some true` sperrt daher Art. 1 Abs. 6 und Abs. 7!). -/
  nurRegulierungsbefugnisseKeineStrafverfolgungErwg11 : Option Bool
  /-- **Art. 1 Abs. 7 i. V. m. ErwG 11**: Übt die spezifische kritische Einrichtung überwiegend
      Tätigkeiten in den Bereichen nationale/öffentliche Sicherheit, Verteidigung oder
      Strafverfolgung aus ODER erbringt sie Dienste ausschließlich für Art.-1-Abs.-6-Stellen? -/
  taetigkeitOderAusschliesslicherDienstFuerArt1Abs6 : Option Bool
  /-- **Art. 1 Abs. 7 (Voll- oder Teilbefreiung)**: Blockgranularer Beschluss des Mitgliedstaats
      über die Nichtanwendung von Art. 11 und/oder Kap. III, IV, VI. -/
  teilAusnahmeUmfangArt1Abs7 : TeilAusnahmeArt1Abs7Umfang
  /-- Anhangs- und ErwG-5-Bereichsausnahme (z. B. unionsbetriebene Weltrauminfrastruktur,
      spezifisch kerntechnische Komponenten, Lebensmittelunternehmen außerhalb Logistik/Großhandel/
      industrieller Großproduktion, nicht wesentlicher Teil bei Straßenbehörden/Trinkwasser/Abwasser). -/
  sektoraleAnhangsAusnahmeGreift : Option Bool
  /-- **Art. 8 Satz 2**: Hat der Mitgliedstaat für eine Art.-8-Einrichtung (Sektoren Nr. 3, 4 oder 8)
      nationale Vorschriften zur Erreichung eines höheren Resilienzniveaus erlassen/beibehalten? -/
  nationaleVerschaerfungArt8Satz2 : Option Bool
deriving DecidableEq, Repr

/-- Informationsordnung auf `AusschlussUndVorrangLageArt1` (komponentenweise). -/
def ausschlussLageInfoLe (a b : AusschlussUndVorrangLageArt1) : Prop :=
  optionBoolInfoLe a.angelegenheitUnterNis2Art1Abs2 b.angelegenheitUnterNis2Art1Abs2 ∧
  optionBoolInfoLe a.sektoraleGleichwertigkeitAnerkanntArt1Abs3 b.sektoraleGleichwertigkeitAnerkanntArt1Abs3 ∧
  optionBoolInfoLe a.gleichwertigkeitErfasstGesamtesKapitelIIIArt1Abs3
    b.gleichwertigkeitErfasstGesamtesKapitelIIIArt1Abs3 ∧
  optionBoolInfoLe a.istJustizParlamentOderZentralbankArt2Nr10 b.istJustizParlamentOderZentralbankArt2Nr10 ∧
  optionBoolInfoLe a.oeffentlicheVerwaltungUeberwiegendSicherheitArt1Abs6 b.oeffentlicheVerwaltungUeberwiegendSicherheitArt1Abs6 ∧
  optionBoolInfoLe a.nurGeringfuegigerSicherheitsBezugErwg11 b.nurGeringfuegigerSicherheitsBezugErwg11 ∧
  optionBoolInfoLe a.nurRegulierungsbefugnisseKeineStrafverfolgungErwg11
    b.nurRegulierungsbefugnisseKeineStrafverfolgungErwg11 ∧
  optionBoolInfoLe a.taetigkeitOderAusschliesslicherDienstFuerArt1Abs6 b.taetigkeitOderAusschliesslicherDienstFuerArt1Abs6 ∧
  teilAusnahmeArt1Abs7InfoLe a.teilAusnahmeUmfangArt1Abs7 b.teilAusnahmeUmfangArt1Abs7 ∧
  optionBoolInfoLe a.sektoraleAnhangsAusnahmeGreift b.sektoraleAnhangsAusnahmeGreift ∧
  optionBoolInfoLe a.nationaleVerschaerfungArt8Satz2 b.nationaleVerschaerfungArt8Satz2

/-- Prüft den sicherheitsbezogenen Vollausschluss einer Einrichtung der öffentlichen Verwaltung nach
    **Art. 1 Abs. 6** unter ausdrücklicher Durchsetzung der beiden **ErwG-11-Schranken**:
    * Ein lediglich geringfügiger Zusammenhang (`nurGeringfuegigerSicherheitsBezugErwg11 = some true`)
      schließt den Vollausschluss zwingend aus (`.nein`).
    * Bloße Regulierungsbefugnisse (`nurRegulierungsbefugnisseKeineStrafverfolgungErwg11 = some true`)
      begründen keine Strafverfolgungstätigkeit und schließen den Vollausschluss ebenfalls aus (`.nein`). -/
def oeffentlicheVerwaltungAusgeschlossenArt1Abs6 (a : AusschlussUndVorrangLageArt1) : Ergebnis :=
  ergebnisUnd (optionBoolZuErgebnis a.oeffentlicheVerwaltungUeberwiegendSicherheitArt1Abs6)
    (ergebnisUnd (optionBoolNichtZuErgebnis a.nurGeringfuegigerSicherheitsBezugErwg11)
      (optionBoolNichtZuErgebnis a.nurRegulierungsbefugnisseKeineStrafverfolgungErwg11))

theorem oeffentlicheVerwaltungAusgeschlossenArt1Abs6_monoton
    {a₁ a₂ : AusschlussUndVorrangLageArt1} (ha : ausschlussLageInfoLe a₁ a₂) :
    ergebnisInfoLe (oeffentlicheVerwaltungAusgeschlossenArt1Abs6 a₁)
      (oeffentlicheVerwaltungAusgeschlossenArt1Abs6 a₂) :=
  ergebnisUnd_monoton (optionBoolZuErgebnis_monoton ha.2.2.2.2.1)
    (ergebnisUnd_monoton (optionBoolNichtZuErgebnis_monoton ha.2.2.2.2.2.1)
      (optionBoolNichtZuErgebnis_monoton ha.2.2.2.2.2.2.1))

/-- Prüft den **Vollausschluss** einer Einrichtung vom gesamten Anwendungsbereich der CER-Richtlinie
    (einschließlich Kapitel II) nach **Art. 1 Abs. 6** (mit ErwG-11-Schranken), **Art. 2 Nr. 10**
    (Justiz, Parlamente, Zentralbanken) und den sektoralen Bereichsausnahmen im **Anhang / ErwG 5**.
    Wichtig: **Art. 8** (Banken, FMI, digitale Infrastruktur) und **Art. 1 Abs. 7** (fakultative
    MS-Voll- oder Teilbefreiung für sicherheitsbezogene kritische Einrichtungen) sind ausdrücklich
    **keine** Vollausschlüsse — Kapitel II (inkl. Ermittlung nach Art. 6) bleibt dort anwendbar! -/
def istVollAusgeschlossenCER (sektor : SektorCER) (a : AusschlussUndVorrangLageArt1) : Ergebnis :=
  let ausAnhang := optionBoolZuErgebnis a.sektoraleAnhangsAusnahmeGreift
  let ausOeffVerw : Ergebnis :=
    match sektor with
    | .oeffentlicheVerwaltung =>
      ergebnisOder
        (optionBoolZuErgebnis a.istJustizParlamentOderZentralbankArt2Nr10)
        (oeffentlicheVerwaltungAusgeschlossenArt1Abs6 a)
    | _ => .nein
  ergebnisOder ausAnhang ausOeffVerw

theorem istVollAusgeschlossenCER_monoton (sektor : SektorCER)
    {a₁ a₂ : AusschlussUndVorrangLageArt1} (ha : ausschlussLageInfoLe a₁ a₂) :
    ergebnisInfoLe (istVollAusgeschlossenCER sektor a₁)
      (istVollAusgeschlossenCER sektor a₂) := by
  unfold istVollAusgeschlossenCER
  apply ergebnisOder_monoton
  · exact optionBoolZuErgebnis_monoton ha.2.2.2.2.2.2.2.2.2.1
  · cases sektor <;> try exact ergebnisInfoLe_refl _
    apply ergebnisOder_monoton
    · exact optionBoolZuErgebnis_monoton ha.2.2.2.1
    · exact oeffentlicheVerwaltungAusgeschlossenArt1Abs6_monoton ha

/-- Prüft die materielle Tatbestandsvoraussetzung des **Art. 1 Abs. 7** (einschließlich der
    ErwG-11-Schranken gegen geringfügigen Sicherheitsbezug und bloße Regulierungsbefugnisse). -/
def art1Abs7VoraussetzungErfuellt (a : AusschlussUndVorrangLageArt1) : Ergebnis :=
  ergebnisUnd (optionBoolZuErgebnis a.taetigkeitOderAusschliesslicherDienstFuerArt1Abs6)
    (ergebnisUnd (optionBoolNichtZuErgebnis a.nurGeringfuegigerSicherheitsBezugErwg11)
      (optionBoolNichtZuErgebnis a.nurRegulierungsbefugnisseKeineStrafverfolgungErwg11))

theorem art1Abs7VoraussetzungErfuellt_monoton
    {a₁ a₂ : AusschlussUndVorrangLageArt1} (ha : ausschlussLageInfoLe a₁ a₂) :
    ergebnisInfoLe (art1Abs7VoraussetzungErfuellt a₁) (art1Abs7VoraussetzungErfuellt a₂) :=
  ergebnisUnd_monoton (optionBoolZuErgebnis_monoton ha.2.2.2.2.2.2.2.1)
    (ergebnisUnd_monoton (optionBoolNichtZuErgebnis_monoton ha.2.2.2.2.2.1)
      (optionBoolNichtZuErgebnis_monoton ha.2.2.2.2.2.2.1))

/-- Prüft blockgranular, ob die fakultative mitgliedstaatliche Voll- oder Teilbefreiung nach
    **Art. 1 Abs. 7** für einen konkreten Regelungsblock (`Art. 11`, `Kap. III`, `Kap. IV` oder
    `Kap. VI`) greift. -/
def istBlockBefreitNachArt1Abs7 (block : CerRegelungsBlock)
    (a : AusschlussUndVorrangLageArt1) : Ergebnis :=
  ergebnisUnd (art1Abs7VoraussetzungErfuellt a)
    (optionBoolZuErgebnis (a.teilAusnahmeUmfangArt1Abs7.fuerBlock block))

theorem istBlockBefreitNachArt1Abs7_monoton (block : CerRegelungsBlock)
    {a₁ a₂ : AusschlussUndVorrangLageArt1} (ha : ausschlussLageInfoLe a₁ a₂) :
    ergebnisInfoLe (istBlockBefreitNachArt1Abs7 block a₁)
      (istBlockBefreitNachArt1Abs7 block a₂) :=
  ergebnisUnd_monoton
    (art1Abs7VoraussetzungErfuellt_monoton ha)
    (optionBoolZuErgebnis_monoton
      (teilAusnahmeArt1Abs7InfoLe_fuerBlock ha.2.2.2.2.2.2.2.2.1 block))

/-- Prüft, ob die anerkannte sektorale Gleichwertigkeit nach **Art. 1 Abs. 3** das *gesamte*
    Kapitel III (samt der zugehörigen Kap.-VI-Aufsicht *über Kapitel III*) ersetzt — im Unterschied
    zur bloßen Gleichwertigkeit einer einzelnen Verpflichtung, die nur diese entsprechende
    Einzelpflicht und ihre Aufsicht verdrängt. Kapitel IV (insb. Art. 17 Abs. 2) sowie Kapitel VI
    (einschl. Art. 22) für fortgeltende Pflichten bleiben unberührt. -/
def ganzesKapitelIIIDurchArt1Abs3Ersetzt (a : AusschlussUndVorrangLageArt1) : Ergebnis :=
  ergebnisUnd (optionBoolZuErgebnis a.sektoraleGleichwertigkeitAnerkanntArt1Abs3)
    (optionBoolZuErgebnis a.gleichwertigkeitErfasstGesamtesKapitelIIIArt1Abs3)

theorem ganzesKapitelIIIDurchArt1Abs3Ersetzt_monoton
    {a₁ a₂ : AusschlussUndVorrangLageArt1} (ha : ausschlussLageInfoLe a₁ a₂) :
    ergebnisInfoLe (ganzesKapitelIIIDurchArt1Abs3Ersetzt a₁)
      (ganzesKapitelIIIDurchArt1Abs3Ersetzt a₂) :=
  ergebnisUnd_monoton (optionBoolZuErgebnis_monoton ha.2.1)
    (optionBoolZuErgebnis_monoton ha.2.2.1)

/-! ## Ermittlungskriterien (Art. 6 Abs. 2) und Erhebliche Störung (Art. 7 Abs. 1) -/

/-- Alle **6 gesetzlichen Kriterien** zur Bestimmung des Ausmaßes einer Störung nach
    **Art. 7 Abs. 1 Buchst. a bis f**. -/
inductive StoerungsKriteriumArt7Abs1 where
  /-- Buchst. a: Zahl der Nutzer des wesentlichen Dienstes. -/
  | zahlDerNutzer
  /-- Buchst. b: Ausmaß der Abhängigkeit anderer Anhang-Sektoren und -Teilsektoren (inkl. Lieferketten, ErwG 18). -/
  | abhaengigkeitAndererSektoren
  /-- Buchst. c: Mögliche Auswirkungen nach Ausmaß und Dauer auf Wirtschaft, Gesellschaft, Umwelt,
      öffentliche Ordnung/Sicherheit oder Gesundheit der Bevölkerung. -/
  | auswirkungenAusmassUndDauer
  /-- Buchst. d: Marktanteil der Einrichtung auf dem Markt für den wesentlichen Dienst. -/
  | marktanteil
  /-- Buchst. e: Betroffenes geografisches Gebiet inkl. grenzüberschreitender Auswirkungen und
      Isolierung (Insel-, abgelegene oder Berggebiete). -/
  | geografischesGebietUndIsolierung
  /-- Buchst. f: Bedeutung für Aufrechterhaltung des Dienstes unter Berücksichtigung alternativer
      Mittel. -/
  | bedeutungUndAlternativeMittel
deriving DecidableEq, Repr

namespace StoerungsKriteriumArt7Abs1

def alle : List StoerungsKriteriumArt7Abs1 :=
  [ .zahlDerNutzer, .abhaengigkeitAndererSektoren, .auswirkungenAusmassUndDauer,
    .marktanteil, .geografischesGebietUndIsolierung, .bedeutungUndAlternativeMittel ]

theorem alle_laenge : alle.length = 6 := rfl
theorem alle_nodup : alle.Nodup := by decide
theorem mem_alle (k : StoerungsKriteriumArt7Abs1) : k ∈ alle := by cases k <;> decide

end StoerungsKriteriumArt7Abs1

/-- Vollständiger Sachverhalt zur Ermittlung einer kritischen Einrichtung nach **Art. 6 Abs. 1–2**
    i. V. m. **Art. 7 Abs. 1**, **Art. 1 Abs. 2–7**, **Art. 8** und **Art. 26 Abs. 1**. -/
structure EinstufungsSachverhaltArt6 where
  stichtag : DatumZahl
  umgesetzt : Option Bool
  sektor : SektorCER
  /-- Art. 6 Abs. 2 Buchst. a: Erbringt die Einrichtung einen oder mehrere wesentliche Dienste
      (insb. aus der nicht erschöpfenden Liste der DelVO (EU) 2023/2450 oder national ergänzt)? -/
  erbringtWesentlichenDienstArt6Abs2a : Option Bool
  /-- Art. 6 Abs. 2 Buchst. b: Ist die Einrichtung im Hoheitsgebiet des Mitgliedstaats tätig UND
      befinden sich ihre kritischen Infrastrukturen dort? -/
  imHoheitsgebietTaetigUndInfrastrukturDortArt6Abs2b : Option Bool
  /-- Art. 6 Abs. 2 Buchst. c i. V. m. Art. 7 Abs. 1 Buchst. a–f: Würde ein Sicherheitsvorfall eine
      erhebliche Störung bei diesem oder einem davon abhängigen wesentlichen Dienst bewirken?
      (Wertung auf Basis nationaler Schwellenwerte nach Art. 7 Abs. 2 Buchst. c → bei `none` ehrlich `.offen`.) -/
  erheblicheStoerungArt6Abs2c : Option Bool
  /-- Ausschluss-, Vorrang- und Art.-8-Lage. -/
  ausschlussLage : AusschlussUndVorrangLageArt1
deriving DecidableEq, Repr

/-- Informationsordnung auf `EinstufungsSachverhaltArt6` (bei fixem `stichtag` und `sektor`). -/
def einstufungInfoLe (s₁ s₂ : EinstufungsSachverhaltArt6) : Prop :=
  s₁.stichtag = s₂.stichtag ∧
  s₁.sektor = s₂.sektor ∧
  optionBoolInfoLe s₁.umgesetzt s₂.umgesetzt ∧
  optionBoolInfoLe s₁.erbringtWesentlichenDienstArt6Abs2a s₂.erbringtWesentlichenDienstArt6Abs2a ∧
  optionBoolInfoLe s₁.imHoheitsgebietTaetigUndInfrastrukturDortArt6Abs2b
    s₂.imHoheitsgebietTaetigUndInfrastrukturDortArt6Abs2b ∧
  optionBoolInfoLe s₁.erheblicheStoerungArt6Abs2c s₂.erheblicheStoerungArt6Abs2c ∧
  ausschlussLageInfoLe s₁.ausschlussLage s₂.ausschlussLage

/-- Prüft die drei kumulativen materiellen Ermittlungskriterien nach **Art. 6 Abs. 2 Buchst. a–c**
    (ohne Ausschlüsse und ohne zeitlichen Richtlinienrahmen). -/
def erfuelltErmittlungskriterienArt6Abs2 (s : EinstufungsSachverhaltArt6) : Ergebnis :=
  ergebnisUnd (optionBoolZuErgebnis s.erbringtWesentlichenDienstArt6Abs2a)
    (ergebnisUnd (optionBoolZuErgebnis s.imHoheitsgebietTaetigUndInfrastrukturDortArt6Abs2b)
      (optionBoolZuErgebnis s.erheblicheStoerungArt6Abs2c))

/-- Prüft, ob die Einrichtung nach **Art. 6 Abs. 1–2** i. V. m. **Art. 1 Abs. 6**, **Art. 2 Nr. 10**
    und **Art. 26 Abs. 1** als kritische Einrichtung ermittelt werden kann (**Ermittelbarkeit**,
    Anwendbarkeit von **Kapitel II**).
    Beachte:
    * Dies prüft allein die rechtliche *Ermittelbarkeit* nach Art. 6 — nicht den späteren
      mitgliedstaatlichen Ermittlungsakt selbst!
    * **Art. 8** (Banken, FMI, digitale Infrastruktur) schließt die Ermittlung nach Art. 6
      ausdrücklich **nicht** aus (ErwG 20–21, Art. 6 Abs. 3 Satz 3, Art. 8 Satz 1). -/
def kannAlsKritischeEinrichtungErmitteltWerdenArt6 (s : EinstufungsSachverhaltArt6) : Ergebnis :=
  ergebnisUnd (richtlinienRahmenAnwendbarCER s.stichtag s.umgesetzt)
    (ergebnisUnd (ergebnisNicht (istVollAusgeschlossenCER s.sektor s.ausschlussLage))
      (erfuelltErmittlungskriterienArt6Abs2 s))

theorem kannAlsKritischeEinrichtungErmitteltWerdenArt6_monoton
    {s₁ s₂ : EinstufungsSachverhaltArt6} (h : einstufungInfoLe s₁ s₂) :
    ergebnisInfoLe (kannAlsKritischeEinrichtungErmitteltWerdenArt6 s₁)
      (kannAlsKritischeEinrichtungErmitteltWerdenArt6 s₂) := by
  rcases h with ⟨hd, hs, hu, ha, hb, hc, hl⟩
  unfold kannAlsKritischeEinrichtungErmitteltWerdenArt6 erfuelltErmittlungskriterienArt6Abs2
  rw [hd, hs]
  apply ergebnisUnd_monoton
  · exact richtlinienRahmenAnwendbarCER_monoton s₂.stichtag hu
  · apply ergebnisUnd_monoton
    · exact ergebnisNicht_monoton (istVollAusgeschlossenCER_monoton s₂.sektor hl)
    · apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton ha)
      exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hb) (optionBoolZuErgebnis_monoton hc)

/-- Granulares Ergebnisprofil zur exakten Abgrenzung von **Kapitel II** gegenüber den vier
    einzelnen Blöcken **Art. 11**, **Kapitel III**, **Kapitel IV** und **Kapitel VI** sowie den
    angelegenheits- bzw. pflichtbezogenen Sperren aus **Art. 1 Abs. 2** (NIS-2-Angelegenheit) und
    **Art. 1 Abs. 3** (entsprechende sektorale Gleichwertigkeit). -/
structure KapitelGeltungsProfilCER where
  /-- Kapitel II (Strategie, MS-Risikobewertung, Ermittlung nach Art. 6, Unterstützung Art. 10). -/
  kapitelIIUndErmittlungAnwendbar : Ergebnis
  /-- **Art. 11** (MS-Konsultationen) kraft Unionsrechts: gesperrt durch Art. 8 oder eine
      mitgliedstaatliche Ausnahme nach Art. 1 Abs. 7 für Art. 11; unberührt von Art. 1 Abs. 2
      (konkrete NIS-2-Angelegenheit) und Art. 1 Abs. 3 (sektorale Resilienz-Gleichwertigkeit)! -/
  art11KraftUnionsrechts : Ergebnis
  /-- **Kapitel III** (Resilienzpflichten allgemein) kraft Unionsrechts: gesperrt durch Art. 8,
      eine Art.-1-Abs.-7-Ausnahme für Kap. III oder eine das *gesamte* Kapitel III umfassende
      Gleichwertigkeit nach Art. 1 Abs. 3 (eine bloße Einzelmaßnahmen-Gleichwertigkeit oder eine
      einzelne NIS-2-Angelegenheit schaltet das übrige Kapitel III nicht ab!). -/
  kapitelIIIKraftUnionsrechts : Ergebnis
  /-- **Kapitel IV** (besondere Bedeutung für Europa) kraft Unionsrechts: gesperrt durch Art. 8
      oder eine Art.-1-Abs.-7-Ausnahme für Kap. IV; unberührt von Art. 1 Abs. 2 und Art. 1 Abs. 3! -/
  kapitelIVKraftUnionsrechts : Ergebnis
  /-- **Kapitel VI** (Aufsicht/Durchsetzung & Art.-22-Sanktionen) kraft Unionsrechts für
      fortgeltende Verpflichtungen außerhalb ersetzter Einzel- oder Kapitel-III-Pflichten
      (insb. Kapitel IV / Art. 17 Abs. 2 sowie nicht ersetzte Kapitel-III-Pflichten): gesperrt
      nur durch Art. 8, eine Art.-1-Abs.-7-Ausnahme für Kap. VI oder wenn weder Kapitel III noch
      Kapitel IV fortgelten; eine Gleichwertigkeit nach Art. 1 Abs. 3 für Kapitel III schaltet
      Kapitel VI für fortgeltendes Kapitel IV ausdrücklich **nicht** ab! -/
  kapitelVIKraftUnionsrechts : Ergebnis
  /-- **Kapitel VI bezogen auf Kapitel III** (Aufsicht/Durchsetzung über Kapitel-III-Pflichten):
      entfällt nach Art. 1 Abs. 3 Satz 1 (`.nein`), wenn das gesamte Kapitel III durch anerkannte
      sektorale Gleichwertigkeit ersetzt ist, während `kapitelVIKraftUnionsrechts` für
      fortgeltendes Kapitel IV aktiv (`.ja`) bleibt. -/
  kapitelVIFuerKapitelIIIKraftUnionsrechts : Ergebnis
  /-- **Art. 1 Abs. 2**: Ist die konkret geprüfte *Angelegenheit* nicht bereits durch NIS-2
      verdrängt (`.ja` = CER-Angelegenheit, `.nein` = NIS-2-Angelegenheit, `.offen` = offen)? -/
  konkreteAngelegenheitUnterCerArt1Abs2 : Ergebnis
  /-- **Art. 1 Abs. 3**: Werden die *entsprechende* Einzelpflicht und ihre zugehörige Aufsicht
      nach Kapitel VI durch anerkannte sektorale Gleichwertigkeit verdrängt (`.ja` = ersetzt)? -/
  entsprechendeEinzelpflichtUndAufsichtDurchArt1Abs3Ersetzt : Ergebnis
  /-- **Art. 8 Satz 2**: Bei einem Art.-8-Sektor kann nationales Recht dennoch strengere
      Resilienzregeln vorsehen (`.ja`/`.nein`/`.offen`; außerhalb von Art. 8 stets `.nein`). -/
  nationaleVerschaerfungArt8Satz2 : Ergebnis
  /-- Gesetzliche Regelzuständigkeit nach Art. 9 Abs. 1. -/
  behoerdenRegelArt9 : ZustaendigeBehoerdeRegelArt9
deriving DecidableEq, Repr

/-- Berechnet das block- und pflichtgranulare Geltungsprofil nach **Art. 1 Abs. 2–3, 6–7**,
    **Art. 6**, **Art. 8**, **Art. 9 Abs. 1** und **ErwG 10–11**:
    * **Art. 8** sperrt für die Sektoren Nr. 3 (Bankwesen), Nr. 4 (Finanzmarktinfrastrukturen) und
      Nr. 8 (Digitale Infrastruktur) zwingend alle vier Blöcke (`Art. 11`, `Kap. III`, `Kap. IV`,
      `Kap. VI`), belässt aber Kapitel II (Ermittlung, Strategie, Unterstützung) und Kapitel V
      unberührt.
    * **Art. 1 Abs. 7** erlaubt ausdrücklich **Teilbefreiungen** je Block (z. B. nur Art. 11
      ausgenommen, während Kap. III, IV und VI fortgelten), unter Beachtung der ErwG-11-Schranken.
    * **Art. 1 Abs. 3** ersetzt ausschließlich die *entsprechenden* Resilienzbestimmungen samt
      zugehöriger Kap.-VI-Aufsicht (`kapitelVIFuerKapitelIIIKraftUnionsrechts`) — niemals pauschal
      Art. 11, Kapitel IV oder Kapitel VI (einschl. Art. 22) für fortgeltende Pflichten (etwa
      Art. 17 Abs. 2).
    * **Art. 1 Abs. 2** schließt allein die konkret unter NIS-2 fallende *Angelegenheit* aus, nicht
      die physische Resilienz der Einrichtung unter Art. 11 und Kap. III, IV, VI insgesamt. -/
def kapitelGeltungsProfilCER (s : EinstufungsSachverhaltArt6) : KapitelGeltungsProfilCER :=
  let kapII := kannAlsKritischeEinrichtungErmitteltWerdenArt6 s
  let keineArt8Sperre := boolZuErgebnis (!istArt8Sektor s.sektor)
  let basisOhneArt8 := ergebnisUnd kapII keineArt8Sperre
  let keinGanzesKapIIIErsetzt :=
    ergebnisNicht (ganzesKapitelIIIDurchArt1Abs3Ersetzt s.ausschlussLage)
  let art11 :=
    ergebnisUnd basisOhneArt8
      (ergebnisNicht (istBlockBefreitNachArt1Abs7 .artikel11Konsultationen s.ausschlussLage))
  let kapIII :=
    ergebnisUnd basisOhneArt8
      (ergebnisUnd keinGanzesKapIIIErsetzt
        (ergebnisNicht (istBlockBefreitNachArt1Abs7 .kapitelIIIResilienzpflichten s.ausschlussLage)))
  let kapIV :=
    ergebnisUnd basisOhneArt8
      (ergebnisNicht (istBlockBefreitNachArt1Abs7 .kapitelIVEuropaeischeBedeutung s.ausschlussLage))
  let kapVI :=
    ergebnisUnd basisOhneArt8
      (ergebnisUnd
        (ergebnisNicht (istBlockBefreitNachArt1Abs7 .kapitelVIAufsichtUndDurchsetzung s.ausschlussLage))
        (ergebnisOder kapIII kapIV))
  let kapVIFuerKapIII := ergebnisUnd kapVI kapIII
  let angelegenheitCer :=
    ergebnisUnd kapII (optionBoolNichtZuErgebnis s.ausschlussLage.angelegenheitUnterNis2Art1Abs2)
  let einzelPflichtErsetzt :=
    ergebnisUnd kapII
      (optionBoolZuErgebnis s.ausschlussLage.sektoraleGleichwertigkeitAnerkanntArt1Abs3)
  let natArt8 :=
    if istArt8Sektor s.sektor then
      ergebnisUnd kapII (optionBoolZuErgebnis s.ausschlussLage.nationaleVerschaerfungArt8Satz2)
    else
      .nein
  { kapitelIIUndErmittlungAnwendbar := kapII
    art11KraftUnionsrechts := art11
    kapitelIIIKraftUnionsrechts := kapIII
    kapitelIVKraftUnionsrechts := kapIV
    kapitelVIKraftUnionsrechts := kapVI
    kapitelVIFuerKapitelIIIKraftUnionsrechts := kapVIFuerKapIII
    konkreteAngelegenheitUnterCerArt1Abs2 := angelegenheitCer
    entsprechendeEinzelpflichtUndAufsichtDurchArt1Abs3Ersetzt := einzelPflichtErsetzt
    nationaleVerschaerfungArt8Satz2 := natArt8
    behoerdenRegelArt9 := zustaendigeBehoerdeRegelArt9 s.sektor }

theorem kapitelGeltungsProfilCER_monoton
    {s₁ s₂ : EinstufungsSachverhaltArt6} (h : einstufungInfoLe s₁ s₂) :
    ergebnisInfoLe (kapitelGeltungsProfilCER s₁).kapitelIIUndErmittlungAnwendbar
      (kapitelGeltungsProfilCER s₂).kapitelIIUndErmittlungAnwendbar ∧
    ergebnisInfoLe (kapitelGeltungsProfilCER s₁).art11KraftUnionsrechts
      (kapitelGeltungsProfilCER s₂).art11KraftUnionsrechts ∧
    ergebnisInfoLe (kapitelGeltungsProfilCER s₁).kapitelIIIKraftUnionsrechts
      (kapitelGeltungsProfilCER s₂).kapitelIIIKraftUnionsrechts ∧
    ergebnisInfoLe (kapitelGeltungsProfilCER s₁).kapitelIVKraftUnionsrechts
      (kapitelGeltungsProfilCER s₂).kapitelIVKraftUnionsrechts ∧
    ergebnisInfoLe (kapitelGeltungsProfilCER s₁).kapitelVIKraftUnionsrechts
      (kapitelGeltungsProfilCER s₂).kapitelVIKraftUnionsrechts ∧
    ergebnisInfoLe (kapitelGeltungsProfilCER s₁).kapitelVIFuerKapitelIIIKraftUnionsrechts
      (kapitelGeltungsProfilCER s₂).kapitelVIFuerKapitelIIIKraftUnionsrechts ∧
    ergebnisInfoLe (kapitelGeltungsProfilCER s₁).konkreteAngelegenheitUnterCerArt1Abs2
      (kapitelGeltungsProfilCER s₂).konkreteAngelegenheitUnterCerArt1Abs2 ∧
    ergebnisInfoLe (kapitelGeltungsProfilCER s₁).entsprechendeEinzelpflichtUndAufsichtDurchArt1Abs3Ersetzt
      (kapitelGeltungsProfilCER s₂).entsprechendeEinzelpflichtUndAufsichtDurchArt1Abs3Ersetzt ∧
    ergebnisInfoLe (kapitelGeltungsProfilCER s₁).nationaleVerschaerfungArt8Satz2
      (kapitelGeltungsProfilCER s₂).nationaleVerschaerfungArt8Satz2 := by
  have hKapII := kannAlsKritischeEinrichtungErmitteltWerdenArt6_monoton h
  rcases h with ⟨hd, hs, hu, ha, hb, hc, hl⟩
  have hBasis : ergebnisInfoLe
      (ergebnisUnd (kannAlsKritischeEinrichtungErmitteltWerdenArt6 s₁)
        (boolZuErgebnis (!istArt8Sektor s₁.sektor)))
      (ergebnisUnd (kannAlsKritischeEinrichtungErmitteltWerdenArt6 s₂)
        (boolZuErgebnis (!istArt8Sektor s₂.sektor))) := by
    rw [hs]
    exact ergebnisUnd_monoton hKapII (ergebnisInfoLe_refl _)
  have hKeinGanz := ergebnisNicht_monoton (ganzesKapitelIIIDurchArt1Abs3Ersetzt_monoton hl)
  have hKapIII : ergebnisInfoLe (kapitelGeltungsProfilCER s₁).kapitelIIIKraftUnionsrechts
      (kapitelGeltungsProfilCER s₂).kapitelIIIKraftUnionsrechts :=
    ergebnisUnd_monoton hBasis
      (ergebnisUnd_monoton hKeinGanz
        (ergebnisNicht_monoton (istBlockBefreitNachArt1Abs7_monoton .kapitelIIIResilienzpflichten hl)))
  have hKapIV : ergebnisInfoLe (kapitelGeltungsProfilCER s₁).kapitelIVKraftUnionsrechts
      (kapitelGeltungsProfilCER s₂).kapitelIVKraftUnionsrechts :=
    ergebnisUnd_monoton hBasis
      (ergebnisNicht_monoton (istBlockBefreitNachArt1Abs7_monoton .kapitelIVEuropaeischeBedeutung hl))
  have hKapVI : ergebnisInfoLe (kapitelGeltungsProfilCER s₁).kapitelVIKraftUnionsrechts
      (kapitelGeltungsProfilCER s₂).kapitelVIKraftUnionsrechts :=
    ergebnisUnd_monoton hBasis
      (ergebnisUnd_monoton
        (ergebnisNicht_monoton (istBlockBefreitNachArt1Abs7_monoton .kapitelVIAufsichtUndDurchsetzung hl))
        (ergebnisOder_monoton hKapIII hKapIV))
  refine ⟨hKapII, ?_, hKapIII, hKapIV, hKapVI, ergebnisUnd_monoton hKapVI hKapIII, ?_, ?_, ?_⟩
  · exact ergebnisUnd_monoton hBasis
      (ergebnisNicht_monoton (istBlockBefreitNachArt1Abs7_monoton .artikel11Konsultationen hl))
  · exact ergebnisUnd_monoton hKapII (optionBoolNichtZuErgebnis_monoton hl.1)
  · exact ergebnisUnd_monoton hKapII (optionBoolZuErgebnis_monoton hl.2.1)
  · unfold kapitelGeltungsProfilCER
    dsimp only
    rw [hs]
    split
    · exact ergebnisUnd_monoton hKapII
        (optionBoolZuErgebnis_monoton hl.2.2.2.2.2.2.2.2.2.2)
    · exact ergebnisInfoLe_refl _

/-! ## Beidseitige Stichtags-, Schwellen- und Strukturbeweise -/

/-- Beidseitige Grenzen für alle zentralen Stichtage und den `≤ 4`-Jahres- sowie 3-Monats-Zyklus
    der CER-Richtlinie (Art. 4, 5, 6, 7, 9, 26, 27). -/
theorem cer_stichtage_und_zyklen_beidseitige_grenzen :
    umsetzungsfristEingehaltenCER 20241017 = true ∧
    umsetzungsfristEingehaltenCER 20241018 = false ∧
    cerAnzuwendenAm 20241017 = false ∧
    cerAnzuwendenAm 20241018 = true ∧
    rl2008_114AufgehobenAm 20241017 = false ∧
    rl2008_114AufgehobenAm 20241018 = true ∧
    strategieUndRisikobewertungFristEingehalten 20260117 = true ∧
    strategieUndRisikobewertungFristEingehalten 20260118 = false ∧
    ermittlungsfristArt6Abs1Eingehalten 20260717 = true ∧
    ermittlungsfristArt6Abs1Eingehalten 20260718 = false ∧
    ueberpruefungszyklusEingehaltenCER 4 = true ∧
    ueberpruefungszyklusEingehaltenCER 5 = false ∧
    kommissionsMitteilungFristgerechtCER ⟨3, 0⟩ = true ∧
    kommissionsMitteilungFristgerechtCER ⟨3, 1⟩ = false := by
  decide

/-- Hilfskonstruktor für eine saubere Ausschlusslage ohne Ausschlüsse oder Vorrangtatbestände. -/
def keineAusschluesseArt1 : AusschlussUndVorrangLageArt1 where
  angelegenheitUnterNis2Art1Abs2 := some false
  sektoraleGleichwertigkeitAnerkanntArt1Abs3 := some false
  gleichwertigkeitErfasstGesamtesKapitelIIIArt1Abs3 := some false
  istJustizParlamentOderZentralbankArt2Nr10 := some false
  oeffentlicheVerwaltungUeberwiegendSicherheitArt1Abs6 := some false
  nurGeringfuegigerSicherheitsBezugErwg11 := some false
  nurRegulierungsbefugnisseKeineStrafverfolgungErwg11 := some false
  taetigkeitOderAusschliesslicherDienstFuerArt1Abs6 := some false
  teilAusnahmeUmfangArt1Abs7 := TeilAusnahmeArt1Abs7Umfang.keine
  sektoraleAnhangsAusnahmeGreift := some false
  nationaleVerschaerfungArt8Satz2 := some false

/-- **Art. 8 Lex-specialis-Strukturbeweis**: Für die drei Sektoren Nr. 3 (Bankwesen),
    Nr. 4 (Finanzmarktinfrastrukturen) und Nr. 8 (Digitale Infrastruktur) bleibt Kapitel II
    (Ermittlung, Strategie, Unterstützung) voll anwendbar (`.ja`), während Art. 11 sowie die
    Kapitel III, IV und VI kraft Unionsrechts zwingend ausgeschlossen sind (`.nein`) — im direkten
    Kontrast zu den übrigen 8 Sektoren (z. B. Trinkwasser), die voll unter Art. 11 sowie Kapitel
    III, IV und VI fallen. -/
theorem art8_sektoren_kapitelII_ja_aber_art11_und_kapitelIII_IV_VI_nein :
    let basis (sek : SektorCER) : EinstufungsSachverhaltArt6 :=
      { stichtag := datumErmittlungKritischeEinrichtungenFrist
        umgesetzt := some true
        sektor := sek
        erbringtWesentlichenDienstArt6Abs2a := some true
        imHoheitsgebietTaetigUndInfrastrukturDortArt6Abs2b := some true
        erheblicheStoerungArt6Abs2c := some true
        ausschlussLage := keineAusschluesseArt1 }
    let pBank := kapitelGeltungsProfilCER (basis .bankwesen)
    let pFmi := kapitelGeltungsProfilCER (basis .finanzmarktinfrastrukturen)
    let pDig := kapitelGeltungsProfilCER (basis .digitaleInfrastruktur)
    let pWasser := kapitelGeltungsProfilCER (basis .trinkwasser)
    pBank.kapitelIIUndErmittlungAnwendbar = .ja ∧
    pBank.art11KraftUnionsrechts = .nein ∧
    pBank.kapitelIIIKraftUnionsrechts = .nein ∧
    pBank.kapitelIVKraftUnionsrechts = .nein ∧
    pBank.kapitelVIKraftUnionsrechts = .nein ∧
    pFmi.kapitelIIUndErmittlungAnwendbar = .ja ∧
    pFmi.kapitelIIIKraftUnionsrechts = .nein ∧
    pDig.kapitelIIUndErmittlungAnwendbar = .ja ∧
    pDig.art11KraftUnionsrechts = .nein ∧
    pDig.kapitelIIIKraftUnionsrechts = .nein ∧
    pDig.kapitelIVKraftUnionsrechts = .nein ∧
    pDig.kapitelVIKraftUnionsrechts = .nein ∧
    pWasser.kapitelIIUndErmittlungAnwendbar = .ja ∧
    pWasser.art11KraftUnionsrechts = .ja ∧
    pWasser.kapitelIIIKraftUnionsrechts = .ja ∧
    pWasser.kapitelIVKraftUnionsrechts = .ja ∧
    pWasser.kapitelVIKraftUnionsrechts = .ja ∧
    pBank.behoerdenRegelArt9 = .grundsaetzlichDoraArt46Behoerde ∧
    pDig.behoerdenRegelArt9 = .grundsaetzlichNis2Behoerde ∧
    pWasser.behoerdenRegelArt9 = .allgemeineCerBehoerde := by
  decide

/-- **Granulare Ausnahmen (Art. 1 Abs. 2, 3, 6, 7 & ErwG 10–11)**:
    1. **Art. 2 Nr. 10 & Art. 1 Abs. 6**: Justiz/Parlamente/Zentralbanken und überwiegend im
       Sicherheitsbereich tätige Verwaltungsstellen sind vollständig ausgeschlossen (`.nein`),
       jedoch sperren **ErwG-11-Schranken** (bloß geringfügiger Bezug oder bloße
       Regulierungsbefugnisse statt Strafverfolgung) den Ausschluss zuverlässig (`.ja`).
    2. **Art. 1 Abs. 7 (Voll- vs. Teilbefreiung)**: Eine nationale Teilbefreiung allein für
       Art. 11 belässt Kapitel III, IV und VI aktiv (`.ja`), während eine Vollbefreiung alle vier
       Blöcke sperrt (Kapitel II bleibt `.ja`).
    3. **Art. 1 Abs. 3 (Einzelmaßnahmen- vs. Voll-Gleichwertigkeit)**: Die Anerkennung einer
       gleichwertigen Einzelmaßnahme ersetzt ausschließlich die *entsprechende* Einzelpflicht
       (und ihre Aufsicht), schaltet aber **weder** Art. 11 noch Kapitel IV noch die übrigen
       Kapitel-III- und Kapitel-VI-Pflichten ab; selbst eine das gesamte Kapitel III erfassende
       Gleichwertigkeit schaltet nur Kapitel III samt der zugehörigen Kapitel-VI-Aufsicht ab
       (`kapitelVIFuerKapitelIIIKraftUnionsrechts = .nein`), belässt aber Art. 11, Kapitel IV und
       Kapitel VI (einschl. Art. 22) für fortgeltende Pflichten aktiv (`.ja`)!
    4. **Art. 1 Abs. 2 (NIS-2-Angelegenheit)**: Betrifft nur die konkrete NIS-2-Angelegenheit
       (`.nein`), schaltet aber die physischen Resilienzpflichten nach Art. 11 und Kap. III, IV, VI
       nicht pauschal ab (`.ja`). -/
theorem art1_granulare_ausnahmen_und_erwg11_schranken :
    let basisVerw : EinstufungsSachverhaltArt6 :=
      { stichtag := datumErmittlungKritischeEinrichtungenFrist
        umgesetzt := some true
        sektor := .oeffentlicheVerwaltung
        erbringtWesentlichenDienstArt6Abs2a := some true
        imHoheitsgebietTaetigUndInfrastrukturDortArt6Abs2b := some true
        erheblicheStoerungArt6Abs2c := some true
        ausschlussLage := keineAusschluesseArt1 }
    let basisWasser : EinstufungsSachverhaltArt6 :=
      { basisVerw with sektor := .trinkwasser }
    let zentralbank :=
      { basisVerw with ausschlussLage := { keineAusschluesseArt1 with
          istJustizParlamentOderZentralbankArt2Nr10 := some true } }
    let polizeiBehoerde :=
      { basisVerw with ausschlussLage := { keineAusschluesseArt1 with
          oeffentlicheVerwaltungUeberwiegendSicherheitArt1Abs6 := some true } }
    let verwaltungNurGeringfuegig :=
      { polizeiBehoerde with ausschlussLage := { polizeiBehoerde.ausschlussLage with
          nurGeringfuegigerSicherheitsBezugErwg11 := some true } }
    let regulierungsBehoerde :=
      { polizeiBehoerde with ausschlussLage := { polizeiBehoerde.ausschlussLage with
          nurRegulierungsbefugnisseKeineStrafverfolgungErwg11 := some true } }
    let teilBefreiungNurArt11 :=
      { basisWasser with ausschlussLage := { keineAusschluesseArt1 with
          taetigkeitOderAusschliesslicherDienstFuerArt1Abs6 := some true
          teilAusnahmeUmfangArt1Abs7 := TeilAusnahmeArt1Abs7Umfang.nurArtikel11 } }
    let vollBefreiungArt1Abs7 :=
      { basisWasser with ausschlussLage := { keineAusschluesseArt1 with
          taetigkeitOderAusschliesslicherDienstFuerArt1Abs6 := some true
          teilAusnahmeUmfangArt1Abs7 := TeilAusnahmeArt1Abs7Umfang.vollstaendig } }
    let einzelGleichwertigkeit :=
      { basisWasser with ausschlussLage := { keineAusschluesseArt1 with
          sektoraleGleichwertigkeitAnerkanntArt1Abs3 := some true } }
    let vollKapIIIGleichwertigkeit :=
      { basisWasser with ausschlussLage := { keineAusschluesseArt1 with
          sektoraleGleichwertigkeitAnerkanntArt1Abs3 := some true
          gleichwertigkeitErfasstGesamtesKapitelIIIArt1Abs3 := some true } }
    let nis2Angelegenheit :=
      { basisWasser with ausschlussLage := { keineAusschluesseArt1 with
          angelegenheitUnterNis2Art1Abs2 := some true } }
    -- 1. Art. 2 Nr. 10, Art. 1 Abs. 6 & ErwG 11:
    (kapitelGeltungsProfilCER zentralbank).kapitelIIUndErmittlungAnwendbar = .nein ∧
    (kapitelGeltungsProfilCER polizeiBehoerde).kapitelIIUndErmittlungAnwendbar = .nein ∧
    (kapitelGeltungsProfilCER verwaltungNurGeringfuegig).kapitelIIUndErmittlungAnwendbar = .ja ∧
    (kapitelGeltungsProfilCER regulierungsBehoerde).kapitelIIUndErmittlungAnwendbar = .ja ∧
    -- 2. Art. 1 Abs. 7 Teilbefreiung (nur Art. 11) vs. Vollbefreiung:
    (kapitelGeltungsProfilCER teilBefreiungNurArt11).art11KraftUnionsrechts = .nein ∧
    (kapitelGeltungsProfilCER teilBefreiungNurArt11).kapitelIIIKraftUnionsrechts = .ja ∧
    (kapitelGeltungsProfilCER teilBefreiungNurArt11).kapitelIVKraftUnionsrechts = .ja ∧
    (kapitelGeltungsProfilCER teilBefreiungNurArt11).kapitelVIKraftUnionsrechts = .ja ∧
    (kapitelGeltungsProfilCER vollBefreiungArt1Abs7).kapitelIIUndErmittlungAnwendbar = .ja ∧
    (kapitelGeltungsProfilCER vollBefreiungArt1Abs7).art11KraftUnionsrechts = .nein ∧
    (kapitelGeltungsProfilCER vollBefreiungArt1Abs7).kapitelIIIKraftUnionsrechts = .nein ∧
    (kapitelGeltungsProfilCER vollBefreiungArt1Abs7).kapitelVIKraftUnionsrechts = .nein ∧
    -- 3. Art. 1 Abs. 3 Einzelmaßnahme vs. Gesamt-Kap.-III:
    (kapitelGeltungsProfilCER einzelGleichwertigkeit).entsprechendeEinzelpflichtUndAufsichtDurchArt1Abs3Ersetzt = .ja ∧
    (kapitelGeltungsProfilCER einzelGleichwertigkeit).art11KraftUnionsrechts = .ja ∧
    (kapitelGeltungsProfilCER einzelGleichwertigkeit).kapitelIIIKraftUnionsrechts = .ja ∧
    (kapitelGeltungsProfilCER einzelGleichwertigkeit).kapitelIVKraftUnionsrechts = .ja ∧
    (kapitelGeltungsProfilCER einzelGleichwertigkeit).kapitelVIKraftUnionsrechts = .ja ∧
    (kapitelGeltungsProfilCER einzelGleichwertigkeit).kapitelVIFuerKapitelIIIKraftUnionsrechts = .ja ∧
    (kapitelGeltungsProfilCER vollKapIIIGleichwertigkeit).art11KraftUnionsrechts = .ja ∧
    (kapitelGeltungsProfilCER vollKapIIIGleichwertigkeit).kapitelIVKraftUnionsrechts = .ja ∧
    (kapitelGeltungsProfilCER vollKapIIIGleichwertigkeit).kapitelIIIKraftUnionsrechts = .nein ∧
    (kapitelGeltungsProfilCER vollKapIIIGleichwertigkeit).kapitelVIKraftUnionsrechts = .ja ∧
    (kapitelGeltungsProfilCER vollKapIIIGleichwertigkeit).kapitelVIFuerKapitelIIIKraftUnionsrechts = .nein ∧
    -- 4. Art. 1 Abs. 2 NIS-2-Angelegenheit:
    (kapitelGeltungsProfilCER nis2Angelegenheit).konkreteAngelegenheitUnterCerArt1Abs2 = .nein ∧
    (kapitelGeltungsProfilCER nis2Angelegenheit).art11KraftUnionsrechts = .ja ∧
    (kapitelGeltungsProfilCER nis2Angelegenheit).kapitelIIIKraftUnionsrechts = .ja ∧
    (kapitelGeltungsProfilCER nis2Angelegenheit).kapitelIVKraftUnionsrechts = .ja ∧
    (kapitelGeltungsProfilCER nis2Angelegenheit).kapitelVIKraftUnionsrechts = .ja := by
  decide

/-- **Regression zu Art. 1 Abs. 3 i. V. m. Kap. IV (Art. 17 Abs. 2) & Kap. VI (Art. 21–22)**:
    * Ersetzt eine anerkannte sektorale Gleichwertigkeit nach Art. 1 Abs. 3 das gesamte Kapitel III,
      entfällt allein Kapitel III samt der zugehörigen Kapitel-VI-Aufsicht über Kapitel III
      (`kapitelIIIKraftUnionsrechts = .nein`, `kapitelVIFuerKapitelIIIKraftUnionsrechts = .nein`).
    * Kapitel IV (einschl. der Mitteilungspflicht nach Art. 17 Abs. 2 bei Diensten in `≥ 6`
      Mitgliedstaaten), Art. 11 und der allgemeine Kapitel-VI-Rahmen (einschl. Art. 22) für
      fortgeltende Pflichten bleiben aktiv (`.ja`)!
    * Erst wenn zusätzlich auch Kapitel IV (etwa über Art. 1 Abs. 7) oder Kapitel VI selbst
      befreit wird, entfällt `kapitelVIKraftUnionsrechts` (`.nein`); bleibt die Voll-Reichweite
      der Art.-1-Abs.-3-Gleichwertigkeit offen (`none`), bleibt `kapitelVIKraftUnionsrechts` wegen
      fortgeltendem Kapitel IV dennoch `.ja` und nur `kapitelVIFuerKapitelIIIKraftUnionsrechts`
      `.offen`. -/
theorem sektorale_gleichwertigkeit_kapitel_iii_laesst_kapitel_iv_und_vi_aktiv :
    let basisEnergie : EinstufungsSachverhaltArt6 :=
      { stichtag := datumErmittlungKritischeEinrichtungenFrist
        umgesetzt := some true
        sektor := .energie
        erbringtWesentlichenDienstArt6Abs2a := some true
        imHoheitsgebietTaetigUndInfrastrukturDortArt6Abs2b := some true
        erheblicheStoerungArt6Abs2c := some true
        ausschlussLage := keineAusschluesseArt1 }
    let vollKapIII :=
      { basisEnergie with ausschlussLage := { keineAusschluesseArt1 with
          sektoraleGleichwertigkeitAnerkanntArt1Abs3 := some true
          gleichwertigkeitErfasstGesamtesKapitelIIIArt1Abs3 := some true } }
    let vollKapIIIOhneKapIV :=
      { vollKapIII with ausschlussLage := { vollKapIII.ausschlussLage with
          taetigkeitOderAusschliesslicherDienstFuerArt1Abs6 := some true
          teilAusnahmeUmfangArt1Abs7 :=
            { TeilAusnahmeArt1Abs7Umfang.keine with kapitelIVAusgenommen := some true } } }
    let vollKapIIIOhneKapVI :=
      { vollKapIII with ausschlussLage := { vollKapIII.ausschlussLage with
          taetigkeitOderAusschliesslicherDienstFuerArt1Abs6 := some true
          teilAusnahmeUmfangArt1Abs7 :=
            { TeilAusnahmeArt1Abs7Umfang.keine with kapitelVIAusgenommen := some true } } }
    let reichweiteOffen :=
      { basisEnergie with ausschlussLage := { keineAusschluesseArt1 with
          sektoraleGleichwertigkeitAnerkanntArt1Abs3 := some true
          gleichwertigkeitErfasstGesamtesKapitelIIIArt1Abs3 := none } }
    let pVoll := kapitelGeltungsProfilCER vollKapIII
    let pOhneKapIV := kapitelGeltungsProfilCER vollKapIIIOhneKapIV
    let pOhneKapVI := kapitelGeltungsProfilCER vollKapIIIOhneKapVI
    let pOffen := kapitelGeltungsProfilCER reichweiteOffen
    pVoll.kapitelIIUndErmittlungAnwendbar = .ja ∧
    pVoll.art11KraftUnionsrechts = .ja ∧
    pVoll.kapitelIIIKraftUnionsrechts = .nein ∧
    pVoll.kapitelIVKraftUnionsrechts = .ja ∧
    pVoll.kapitelVIKraftUnionsrechts = .ja ∧
    pVoll.kapitelVIFuerKapitelIIIKraftUnionsrechts = .nein ∧
    pVoll.entsprechendeEinzelpflichtUndAufsichtDurchArt1Abs3Ersetzt = .ja ∧
    pOhneKapIV.kapitelIIIKraftUnionsrechts = .nein ∧
    pOhneKapIV.kapitelIVKraftUnionsrechts = .nein ∧
    pOhneKapIV.kapitelVIKraftUnionsrechts = .nein ∧
    pOhneKapIV.kapitelVIFuerKapitelIIIKraftUnionsrechts = .nein ∧
    pOhneKapVI.kapitelIVKraftUnionsrechts = .ja ∧
    pOhneKapVI.kapitelVIKraftUnionsrechts = .nein ∧
    pOffen.kapitelIIIKraftUnionsrechts = .offen ∧
    pOffen.kapitelIVKraftUnionsrechts = .ja ∧
    pOffen.kapitelVIKraftUnionsrechts = .ja ∧
    pOffen.kapitelVIFuerKapitelIIIKraftUnionsrechts = .offen := by
  decide

end EuLawLean.CER
