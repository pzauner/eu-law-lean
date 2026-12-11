import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# CSDDD / EU-Lieferkettenrichtlinie: Anwendungsbereich, Schwellenwerte, Omnibus-I-Reform und Stichtage (Art. 1–4, 36–38 RL (EU) 2024/1760 i. d. F. RL (EU) 2025/794 und RL (EU) 2026/470)

Rechtsakte und Fassungen:
* **Konsolidierte geltende Fassung:** Richtlinie (EU) 2024/1760 des Europäischen Parlaments und des
  Rates vom 13. Juni 2024 über die Sorgfaltspflichten von Unternehmen im Hinblick auf Nachhaltigkeit
  und zur Änderung der Richtlinie (EU) 2019/1937 und der Verordnung (EU) 2023/2859 in der
  konsolidierten (nicht amtlichen) Fassung vom **18. 3. 2026** (`02024L1760-20260318`), die
  `RL (EU) 2025/794` („Stop-the-Clock“), `RL (EU) 2026/470` („Omnibus I“) sowie die
  24-sprachige Berichtigung `32024L1760R(02)` (ABl. L, 2025/90894 vom 10. 11. 2025) einarbeitet.
* **Ursprüngliche Amtsblattfassung:** `32024L1760` (ABl. L, 2024/1760 vom 5. 7. 2024; Inkrafttreten
  am 25. 7. 2024 gemäß Art. 38) — für den exakten Vorher- und Nachher-Vergleich sowie wörtliche
  Erwägungsgründe (ErwG 26, 27, 51, 76, 84, 90, 96).
* **Stop-the-Clock-Richtlinie:** `32025L0794` (RL (EU) 2025/794 vom 14. April 2025, ABl. L,
  2025/794 vom 16. 4. 2025; Inkrafttreten am 17. 4. 2025 gemäß Art. 4).
* **Omnibus-I-Richtlinie:** `32026L0470` (RL (EU) 2026/470 vom 24. Februar 2026, ABl. L, 2026/470
  vom 26. 2. 2026; Inkrafttreten am 18. 3. 2026 gemäß Art. 6).

CELLAR-SPARQL- und Sprachfassungsprüfung (Stand Dezember 2026):
* **Konsolidierungsstand:** `02024L1760-20260318` (alle 24 EU-Amtssprachen einschl. DE/EN/FR) ist
  die aktuellste Konsolidierung; nach `RL (EU) 2026/470` sind keine weiteren beschlossenen
  Änderungsrechtsakte ergangen. *(Prüftermin: Kommissionsvorschlag `52026PC0590` vom 9. 9. 2026
  für eine Vergabe- und Konzessionsverordnung schlägt Änderungen u. a. mit Bezug auf Art. 31
  RL (EU) 2024/1760 vor.)*
* **Berichtigungen zu `32024L1760`:**
  - `32024L1760R(01)` (13. 9. 2024): nur `FRA` (Art. 11 Abs. 3 Buchst. c);
  - `32024L1760R(02)` (10. 11. 2025, ABl. L, 2025/90894): alle 24 Amtssprachen einschl. `DEU`/`ENG`/`FRA`,
    bereits in `02024L1760-20260318` eingearbeitet (u. a. DE-Behebung von „nicht weniger streng“ zu
    „nicht strenger“ in Art. 29 Abs. 3 Buchst. a UAbs. 1 sowie EN Art. 6 Abs. 1 „Articles 7 to 16“);
  - `32024L1760R(03)` (10. 3. 2026): nur `SPA`;
  - `32024L1760R(04)` (3. 7. 2026): nur `DAN`.
* **Berichtigungen zu `32026L0470`:** `32026L0470R(01)` (22. 4. 2026, nur `LIT`) und
  `32026L0470R(02)` (3. 12. 2026, nur `SPA`); die deutsche, englische und französische Fassung
  bleiben unberührt.
* **DE/EN/FR-Befunde im Anwendungsbereich:**
  - **Art. 2 Abs. 5 Satz 1 DE (`und` vs. `oder`):** DE formuliert „die in den Absätzen 1 **und** 2
    genannten Bedingungen“, während Satz 2 DE („Absatz 1 oder 2“), EN („paragraph 1 or 2“) und FR
    („au paragraphe 1 ou 2“) eindeutig alternativ anknüpfen (kumulative Erfüllung von EU- und
    Drittlandsgründung für dieselbe Gesellschaft ist ausgeschlossen).
  - **Art. 2 Abs. 2 Buchst. c (Vorher- und Nachher-Omnibus-I-Reparatur):** In `32024L1760` erfasste
    Art. 2 Abs. 2 Buchst. c im Wortlaut nur Drittlandsunternehmen, die „oberste Muttergesellschaft
    einer Gruppe“ waren (eigenständige Drittlands-Franchisegeber ohne Gruppe fehlten); Omnibus I
    (`32026L0470`) schloss diese Lücke durch Ergänzung um eigenständige Drittlandsunternehmen.

Modelliert:
* **Rechtsformen und Finanzunternehmen (Art. 2 Abs. 8, Art. 3 Abs. 1 Buchst. a und g, ErwG 26/51):**
  EU-Kapital- und Personenhandelsgesellschaften (Anhänge I und II RL 2013/34/EU), vergleichbare
  Drittlandsrechtsformen, beaufsichtigte Finanzunternehmen (unabhängig von der Rechtsform),
  vollständige Bereichsausnahme für AIF und OGAW (Art. 2 Abs. 8) sowie Ausschluss nachgelagerter
  Dienstleistungen (einschl. Finanzdienstleistungen) aus der „Aktivitätskette“ (Art. 3 Abs. 1
  Buchst. g Ziff. ii, ErwG 26, 51; Streichung des Prüfauftrags Art. 36 Abs. 1 durch Omnibus I).
* **Schwellenwerte in exakter Ganzzahlarithmetik (Art. 2 Abs. 1–2, 4):**
  - Geltende Fassung `02024L1760-20260318` (Omnibus I): EU `> 5 000` Beschäftigte (VZÄ) &
    `> 1 500 000 000 EUR` weltweiter Nettoumsatz; Drittland `> 1 500 000 000 EUR` EU-Nettoumsatz
    (ohne Beschäftigtenschwelle); Franchise/Lizenz `> 75 000 000 EUR` EU-Lizenzgebühren &
    `> 275 000 000 EUR` Nettoumsatz (weltweit bei EU, EU-weit bei Drittland; ohne Beschäftigtenschwelle).
  - Ursprungsfassung `32024L1760` / Stop-the-Clock `32025L0794`: `> 1 000` / `> 450 000 000 EUR`
    bzw. `> 22 500 000 EUR` / `> 80 000 000 EUR` (inkl. historischer Lücke bei eigenständigen
    Drittlands-Franchisegebern).
* **Zwei-Geschäftsjahres-Regel (Art. 2 Abs. 5):** Eintritt erst nach zwei aufeinanderfolgenden
  Geschäftsjahren über den Schwellenwerten; Austritt erst nach zwei aufeinanderfolgenden
  Geschäftsjahren unter den Schwellenwerten (samt Lesart zur DE-Konjunktion in Satz 1).
* **Konzernmutter- und Holdingausnahme (Art. 2 Abs. 3):** Befreiung reiner Finanz- und Beteiligungsholdings
  bei Benennung eines EU-Tochterunternehmens (Art. 6–16 n. F.; vormals Art. 6–16 und 22) und
  Behördengenehmigung — bei zwingend fortbestehender gemeinsamer Haftung der obersten
  Muttergesellschaft (Art. 2 Abs. 3 UAbs. 3).
* **Zuständiger Mitgliedstaat (Art. 2 Abs. 6–7) und Harmonisierungsgrad (Art. 1 Abs. 2 Satz 2,
  Art. 4 Abs. 1–2):** Vollharmonisierungserweiterung durch Omnibus I von 4 auf 11 Normblöcke
  (Art. 6, 8, 9, 10 Abs. 1–5, 11 Abs. 1–6, 14–16) sowie neue Angleichungsöffnung für bestehende
  nationale Lieferkettengesetze (Art. 1 Abs. 2 Satz 2).
* **Umsetzungs- und Anwendungsstichtage (Art. 37 Abs. 1):** Exakter Dreiphasen-Vergleich
  (`32024L1760` dreistufig inkl. Welle-3-Art.-16-Datumsbruch `1. 1. 2029` vor `26. 7. 2029` →
  `32025L0794` zweistufig → `02024L1760-20260318` einheitlich ab `26. 7. 2029`, Art. 16 ab
  Geschäftsjahren `≥ 1. 1. 2030`, Umsetzung bis `26. 7. 2028`).

Nicht modelliert:
* Bilanzrechtliche Konsolidierungsregeln nach Art. 22 Abs. 1–5 RL 2013/34/EU, einzelne
  Rechtsformlisten der Anhänge I und II RL 2013/34/EU sowie die Umrechnung von Teilzeit- und
  Leiharbeitskräften in Vollzeitäquivalente (Art. 2 Abs. 4: die berechnete durchschnittliche
  Beschäftigtenzahl wird als Parameter übergeben).
* Spezifische völkerrechtliche Menschenrechts- und Umweltkataloge des Anhangs Teil I–II im Detail.
* Offene Tatsachen und unbestimmte Wertungen werden ehrlich als `Option Bool` / `Option Nat`
  übergeben und liefern bei `none` stets `Ergebnis.offen`.
-/

namespace EuLawLean.CSDDD

open EuLawLean

/-- Kalenderdatum im ISO-Format `JJJJMMTT` (z. B. `20290726` = 26. Juli 2029). -/
abbrev DatumZahl := Nat

/-! ## Rechtsakte (`sources/manifest.json`) -/

/-- Richtlinie (EU) 2024/1760 (CSDDD) in der geltenden konsolidierten Fassung vom 18. 3. 2026. -/
def csdddKonsolidiert : Rechtsakt where
  celex := "02024L1760-20260318"
  kurz := "CSDDD (kons. 2026)"
  titel := "Richtlinie (EU) 2024/1760 über die Sorgfaltspflichten von Unternehmen im Hinblick auf Nachhaltigkeit"
  fassung := "konsolidierte (nicht amtliche) Fassung vom 18. 3. 2026 (nach RL (EU) 2025/794, RL (EU) 2026/470 und Berichtigung ABl. L, 2025/90894)"

/-- Richtlinie (EU) 2024/1760 in der ursprünglichen Amtsblattfassung vom 5. 7. 2024. -/
def csdddErstfassung : Rechtsakt where
  celex := "32024L1760"
  kurz := "CSDDD (2024)"
  titel := "Richtlinie (EU) 2024/1760 über die Sorgfaltspflichten von Unternehmen im Hinblick auf Nachhaltigkeit"
  fassung := "Amtsblatt-Erstfassung ABl. L, 2024/1760 vom 5. 7. 2024 (inkl. Erwägungsgründe)"

/-- Richtlinie (EU) 2025/794 („Stop-the-Clock“). -/
def stopTheClockRL : Rechtsakt where
  celex := "32025L0794"
  kurz := "Stop-the-Clock-RL"
  titel := "Richtlinie (EU) 2025/794 zur Änderung der Richtlinie (EU) 2022/2464 und (EU) 2024/1760 bezüglich der Daten"
  fassung := "Amtsblattfassung ABl. L, 2025/794 vom 16. 4. 2025"

/-- Richtlinie (EU) 2026/470 („Omnibus I“). -/
def omnibusIRL : Rechtsakt where
  celex := "32026L0470"
  kurz := "Omnibus-I-RL"
  titel := "Richtlinie (EU) 2026/470 zur Änderung der Richtlinien 2006/43/EG, 2013/34/EU, (EU) 2022/2464 und (EU) 2024/1760"
  fassung := "Amtsblattfassung ABl. L, 2026/470 vom 26. 2. 2026"

/-! ## Dreiwertige Kleene-Logik für `Ergebnis` -/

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

/-- Informationsordnung für dreiwertige Monotonie: `.offen` kann zu jedem Ergebnis verfeinert
    werden, ein bestimmtes Ergebnis (`.ja`/`.nein`) bleibt stabil. -/
def verfeinert (alt neu : Ergebnis) : Prop :=
  alt = .offen ∨ alt = neu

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

/-! ## Wörtliche Zitate (`02024L1760-20260318`, `32024L1760`, `32025L0794`, `32026L0470`) -/

def zitat_art1_1_kons : Zitat := zitat "02024L1760-20260318" "Art. 1 Abs. 1"
  "Diese Richtlinie enthält Vorschriften über a) die Verpflichtungen von Unternehmen in Bezug auf \
  tatsächliche und potenzielle negative Auswirkungen auf die Menschenrechte und die Umwelt im \
  Zusammenhang mit ihrer eigenen Geschäftstätigkeit, der Geschäftstätigkeit ihrer Tochterunternehmen \
  und der Geschäftstätigkeit, die von ihren Geschäftspartnern in den Aktivitätsketten dieser \
  Unternehmen ausgeführt wird, und b) die Haftung für Verstöße gegen die unter Buchstabe a \
  genannten Pflichten."

def zitat_art1_2_kons : Zitat := zitat "02024L1760-20260318" "Art. 1 Abs. 2"
  "Die vorliegende Richtlinie darf nicht als Rechtfertigung für eine Senkung des in den \
  Rechtsvorschriften der Mitgliedstaaten oder in zum Zeitpunkt der Annahme der vorliegenden \
  Richtlinie geltenden Tarifverträgen vorgesehenen Niveaus des Schutzes der Menschenrechte und der \
  Beschäftigungs- und sozialen Rechte oder des Umwelt- oder Klimaschutzes dienen. Satz 1 dieses \
  Absatzes hindert die Mitgliedstaaten jedoch nicht daran, zum Zeitpunkt der Annahme der \
  vorliegenden Richtlinie geltende nationale Rechtsvorschriften über die Sorgfaltspflichten von \
  Unternehmen im Hinblick auf Nachhaltigkeit, insbesondere ihren Anwendungsbereich, anzupassen, um \
  sie an die vorliegende Richtlinie anzugleichen."

def zitat_art1_4_kons : Zitat := zitat "02024L1760-20260318" "Art. 1 Abs. 4"
  "Diese Richtlinie berührt nicht das Unionsrecht oder das einzelstaatliche Recht in Bezug auf \
  andere als die in Absatz 1 genannten Angelegenheiten. Insbesondere berühren die in Absatz 1 \
  Buchstabe a genannten Vorschriften nicht das Unionsrecht oder das einzelstaatliche Recht in Bezug \
  auf die Menschenrechte sowie Beschäftigungs- oder soziale Rechte oder den Schutz der Umwelt und \
  den Klimawandel mit Ausnahme der allgemeinen Sorgfaltspflichten."

def zitat_art2_1_kons : Zitat := zitat "02024L1760-20260318" "Art. 2 Abs. 1"
  "Diese Richtlinie gilt für Unternehmen, die nach den Rechtsvorschriften eines Mitgliedstaats \
  gegründet wurden und eine der folgenden Bedingungen erfüllen: a) das Unternehmen hatte im letzten \
  Geschäftsjahr, für das ein Jahresabschluss angenommen wurde oder hätte angenommen werden müssen, \
  im Durchschnitt mehr als 5 000 Beschäftigte und erzielte einen weltweiten Nettoumsatz von mehr \
  als 1 500 000 000 EUR; b) das Unternehmen erreichte die unter Buchstabe a genannten Schwellenwerte \
  nicht, ist jedoch die oberste Muttergesellschaft einer Gruppe, die die Schwellenwerte im letzten \
  Geschäftsjahr, für das ein konsolidierter Jahresabschluss angenommen wurde oder hätte angenommen \
  werden müssen, erreicht hat;"

def zitat_art2_1_c_kons : Zitat := zitat "02024L1760-20260318" "Art. 2 Abs. 1 Buchst. c"
  "das Unternehmen hat in der Union Franchise- oder Lizenzvereinbarungen gegen Lizenzgebühren mit \
  unabhängigen Drittunternehmen geschlossen oder ist die oberste Muttergesellschaft einer Gruppe, \
  die solche Vereinbarungen geschlossen hat, sofern diese Vereinbarungen eine gemeinsame Identität, \
  ein gemeinsames Geschäftskonzept und die Anwendung einheitlicher Geschäftsmethoden gewährleisten \
  und sich diese Lizenzgebühren im letzten Geschäftsjahr, für das ein Jahresabschluss angenommen \
  wurde oder hätte angenommen werden müssen, auf mehr als 75 000 000 EUR beliefen, und sofern das \
  Unternehmen im letzten Geschäftsjahr, für das ein Jahresabschluss angenommen wurde oder hätte \
  angenommen werden müssen, einen weltweiten Nettoumsatz von mehr als 275 000 000 EUR erzielt hat \
  oder die oberste Muttergesellschaft einer Gruppe ist, die im letzten Geschäftsjahr, für das ein \
  Jahresabschluss angenommen wurde oder hätte angenommen werden müssen, einen weltweiten Nettoumsatz \
  von mehr als 275 000 000 EUR erzielt hat."

def zitat_art2_2_kons : Zitat := zitat "02024L1760-20260318" "Art. 2 Abs. 2"
  "Diese Richtlinie gilt zudem für Unternehmen, die nach den Rechtsvorschriften eines Drittlandes \
  gegründet wurden und eine der folgenden Bedingungen erfüllen: a) das Unternehmen erzielte im \
  Geschäftsjahr vor dem letzten abgeschlossenen Geschäftsjahr einen Nettoumsatz von mehr als \
  1 500 000 000 EUR in der Union; b) das Unternehmen erreichte den unter Buchstabe a genannten \
  Schwellenwert nicht, ist jedoch die oberste Muttergesellschaft einer Gruppe, die im Geschäftsjahr \
  vor dem letzten abgeschlossenen Geschäftsjahr diesen Schwellenwert auf konsolidierter Basis \
  erreicht hat;"

def zitat_art2_2_c_kons : Zitat := zitat "02024L1760-20260318" "Art. 2 Abs. 2 Buchst. c"
  "das Unternehmen hat in der Union Franchise- oder Lizenzvereinbarungen gegen Lizenzgebühren mit \
  unabhängigen Drittunternehmen geschlossen oder ist die oberste Muttergesellschaft einer Gruppe, \
  die in der Union Franchise- oder Lizenzvereinbarungen gegen Lizenzgebühren mit unabhängigen \
  Drittunternehmen geschlossen hat, sofern diese Vereinbarungen eine gemeinsame Identität, ein \
  gemeinsames Geschäftskonzept und die Anwendung einheitlicher Geschäftsmethoden gewährleisten und \
  sich diese Lizenzgebühren in der Union im Geschäftsjahr vor dem letzten Geschäftsjahr auf mehr als \
  75 000 000 EUR beliefen und sofern das Unternehmen im Geschäftsjahr vor dem letzten abgeschlossenen \
  Geschäftsjahr einen Nettoumsatz von mehr als 275 000 000 EUR in der Union erzielt hat oder die \
  oberste Muttergesellschaft einer Gruppe ist, die im Geschäftsjahr vor dem letzten abgeschlossenen \
  Geschäftsjahr einen Nettoumsatz von mehr als 275 000 000 EUR in der Union erzielt hat."

def zitat_art2_3_kons : Zitat := zitat "02024L1760-20260318" "Art. 2 Abs. 3"
  "Besteht die Haupttätigkeit der obersten Muttergesellschaft im Halten von Anteilen an operativen \
  Tochterunternehmen und beteiligt sie sich nicht an managementspezifischen, betrieblichen oder \
  finanziellen Entscheidungen mit Auswirkungen auf die Gruppe oder eines oder mehrere ihrer \
  Tochterunternehmen, so kann sie von der Erfüllung der Verpflichtungen gemäß dieser Richtlinie \
  befreit werden. Diese Ausnahme gilt unter der Bedingung, dass eines der in der Union \
  niedergelassenen Tochterunternehmen der obersten Muttergesellschaft dazu benannt wird, die in den \
  Artikeln 6 bis 16 genannten Verpflichtungen im Namen der obersten Muttergesellschaft zu erfüllen, \
  einschließlich der Verpflichtungen der obersten Muttergesellschaft in Bezug auf die Tätigkeiten \
  ihrer Tochterunternehmen."

def zitat_art2_3_uabs3_kons : Zitat := zitat "02024L1760-20260318" "Art. 2 Abs. 3 UAbs. 3"
  "Die oberste Muttergesellschaft haftet weiterhin gemeinsam mit dem benannten Tochterunternehmen \
  für die Nichterfüllung seiner Verpflichtungen gemäß Unterabsatz 1 dieses Absatzes."

def zitat_art2_5_kons : Zitat := zitat "02024L1760-20260318" "Art. 2 Abs. 5"
  "Die vorliegende Richtlinie gilt nur für Unternehmen, die die in den Absätzen 1 und 2 genannten \
  Bedingungen in zwei aufeinanderfolgenden Geschäftsjahren erfüllen. Die vorliegende Richtlinie gilt \
  nicht mehr für Unternehmen im Sinne von Absatz 1 oder 2, wenn die in Absatz 1 oder 2 festgelegten \
  Bedingungen nicht mehr in jedem der beiden letzten relevanten Geschäftsjahre erfüllt wurden."

def zitat_art2_6_bis_8_kons : Zitat := zitat "02024L1760-20260318" "Art. 2 Abs. 6–8"
  "In Bezug auf die in Absatz 1 genannten Unternehmen ist der Mitgliedstaat, in dem das Unternehmen \
  seinen Sitz hat, für die Regelung der unter diese Richtlinie fallenden Angelegenheiten zuständig. \
  (7) In Bezug auf ein Unternehmen gemäß Absatz 2 ist der Mitgliedstaat, in dem dieses Unternehmen \
  eine Zweigstelle hat, für die Regelung der unter diese Richtlinie fallenden Angelegenheiten \
  zuständig. Hat ein Unternehmen keine Zweigstelle in einem Mitgliedstaat oder hat es Zweigstellen \
  in verschiedenen Mitgliedstaaten, so ist für die Regelung der unter diese Richtlinie fallenden \
  Angelegenheiten der Mitgliedstaat zuständig, in dem dieses Unternehmen in dem Geschäftsjahr, das \
  dem letzten abgeschlossenen Geschäftsjahr vorausgeht, den höchsten Nettoumsatz in der Union \
  erzielt hat. (8) Diese Richtlinie gilt nicht für AIF im Sinne von Artikel 4 Nummer 1 Buchstabe a \
  der Richtlinie 2011/61/EU"

def zitat_art3_1_g_kons : Zitat := zitat "02024L1760-20260318" "Art. 3 Abs. 1 Buchst. g"
  "die Tätigkeiten der nachgelagerten Geschäftspartner eines Unternehmens im Zusammenhang mit dem \
  Vertrieb, der Beförderung und der Lagerung eines Produkts dieses Unternehmens, sofern die \
  Geschäftspartner diese Tätigkeiten für das Unternehmen oder im Namen des Unternehmens ausüben; \
  davon ausgenommen ist der Vertrieb, die Beförderung, die Lagerung des Produkts, das \
  Ausfuhrkontrollen gemäß der Verordnung (EU) 2021/821 oder Ausfuhrkontrollen in Bezug auf Waffen, \
  Munition oder Kriegsmaterial unterliegt, sobald die Ausfuhr des Produkts genehmigt wurde;"

def zitat_art4_kons : Zitat := zitat "02024L1760-20260318" "Art. 4 Abs. 1–2"
  "Unbeschadet des Artikels 1 Absätze 2 und 3 erlassen die Mitgliedstaaten in ihrem nationalen Recht \
  auf dem unter diese Richtlinie fallenden Gebiet keine von den Artikeln 6, 8 und 9, Artikel 10 \
  Absätze 1 bis 5, Artikel 11 Absätze 1 bis 6 und den Artikeln 14 bis 16 abweichenden Bestimmungen \
  zur Festlegung von Sorgfaltspflichten in den Bereichen Menschenrechte und Umweltschutz. (2) \
  Ungeachtet des Absatzes 1 werden die Mitgliedstaaten durch die vorliegende Richtlinie nicht daran \
  gehindert, in ihrem nationalen Recht strengere Bestimmungen einzuführen, die von den in anderen \
  Bestimmungen als den Artikeln 6, 8 und 9, Artikel 10 Absätze 1 bis 5, Artikel 11 Absätze 1 bis 6 \
  und den Artikeln 14 bis 16 festgelegten Bestimmungen abweichen, oder Bestimmungen einzuführen, die \
  hinsichtlich ihres Ziels oder des abgedeckten Bereichs spezifischer sind, auch indem sie \
  spezifische Produkte, Dienstleistungen oder Situationen regeln, um ein anderes Niveau des Schutzes \
  der Menschenrechte, Beschäftigungs- und sozialen Rechte, des Umwelt- oder des Klimaschutzes zu \
  erreichen."

def zitat_art37_1_kons : Zitat := zitat "02024L1760-20260318" "Art. 37 Abs. 1"
  "Die Mitgliedstaaten erlassen und veröffentlichen spätestens am 26. Juli 2028 die Rechts- und \
  Verwaltungsvorschriften, die erforderlich sind, um dieser Richtlinie nachzukommen. Sie teilen der \
  Kommission unverzüglich den Wortlaut dieser Vorschriften mit. Sie wenden diese Maßnahmen ab dem \
  26. Juli 2029 an, mit Ausnahme der Maßnahmen, die erforderlich sind, um Artikel 16 nachzukommen; \
  diese wenden die Mitgliedstaaten für am oder nach dem 1. Januar 2030 beginnende Geschäftsjahre an."

def zitat_art2_1_a_erstfassung : Zitat := zitat "32024L1760" "Art. 2 Abs. 1 Buchst. a"
  "Das Unternehmen hatte im letzten Geschäftsjahr, für das ein Jahresabschluss angenommen wurde oder \
  hätte angenommen werden müssen, im Durchschnitt mehr als 1 000 Beschäftigte und erzielte einen \
  weltweiten Nettoumsatz von mehr als 450 000 000 EUR;"

def zitat_art2_2_c_erstfassung : Zitat := zitat "32024L1760" "Art. 2 Abs. 2 Buchst. c"
  "das Unternehmen ist die oberste Muttergesellschaft einer Gruppe, die in der Union Franchise- oder \
  Lizenzvereinbarungen gegen Lizenzgebühren mit unabhängigen Drittunternehmen geschlossen hat, \
  sofern diese Vereinbarungen eine gemeinsame Identität, ein gemeinsames Geschäftskonzept und die \
  Anwendung einheitlicher Geschäftsmethoden gewährleisten und sich diese Lizenzgebühren in der Union \
  im Geschäftsjahr vor dem letzten Geschäftsjahr auf mehr als 22 500 000 EUR beliefen und sofern das \
  Unternehmen im Geschäftsjahr vor dem letzten abgeschlossenen Geschäftsjahr einen Nettoumsatz von \
  mehr als 80 000 000 EUR in der Union erzielt hat"

def zitat_art4_erstfassung : Zitat := zitat "32024L1760" "Art. 4 Abs. 1"
  "Unbeschadet des Artikels 1 Absätze 2 und 3 erlassen die Mitgliedstaaten in ihrem nationalen Recht \
  auf dem unter diese Richtlinie fallenden Gebiet keine von Artikel 8 Absätze 1 und 2, Artikel 10 \
  Absatz 1 und Artikel 11 Absatz 1 abweichenden Bestimmungen zur Festlegung von Sorgfaltspflichten \
  in den Bereichen Menschenrechte und Umweltschutz."

def zitat_art37_1_erstfassung : Zitat := zitat "32024L1760" "Art. 37 Abs. 1"
  "Die Mitgliedstaaten erlassen und veröffentlichen spätestens am 26. Juli 2026 die Rechts- und \
  Verwaltungsvorschriften, die erforderlich sind, um dieser Richtlinie nachzukommen."

def zitat_art37_1_e_erstfassung : Zitat := zitat "32024L1760" "Art. 37 Abs. 1 Buchst. e"
  "26. Juli 2029 auf alle anderen in Artikel 2 Absatz 1 Buchstaben a und b, und in Artikel 2 Absatz \
  2 Buchstaben a und b genannten Unternehmen sowie in Artikel 2 Absatz 1 Buchstabe c und in Artikel \
  2 Absatz 2 Buchstabe c genannten Unternehmen, mit Ausnahme der Maßnahmen, die erforderlich sind, \
  um Artikel 16 nachzukommen; diese wenden die Mitgliedstaaten auf die genannten Unternehmen für am \
  oder nach dem 1. Januar 2029 beginnende Geschäftsjahre an;"

def zitat_erwg26_finanz : Zitat := zitat "32024L1760" "ErwG 26"
  "Bei beaufsichtigten Finanzunternehmen sollte die Bestimmung des Begriffs „Aktivitätskette“ keine \
  nachgelagerten Geschäftspartner umfassen, die ihre Dienstleistungen und Produkte erhalten. Was \
  beaufsichtigte Finanzunternehmen betrifft, sollte daher nur der vorgelagerte Teil, nicht aber der \
  nachgelagerte Teil ihrer Aktivitätskette unter die vorliegende Richtlinie fallen."

def zitat_stopTheClock_art2 : Zitat := zitat "32025L0794" "Art. 2"
  "Die Mitgliedstaaten erlassen und veröffentlichen spätestens am 26. Juli 2027 die Rechts- und \
  Verwaltungsvorschriften, die erforderlich sind, um dieser Richtlinie nachzukommen."

def zitat_omnibusI_erwg37 : Zitat := zitat "32026L0470" "ErwG 37"
  "Der Schwellenwert für Umsatzerlöse von 450 000 000 EUR sollte auf 1 500 000 000 EUR und der \
  Schwellenwert von 1 000 Beschäftigten sollte auf 5 000 Beschäftigte angehoben werden. \
  Dementsprechend sollten die Schwellenwerte in Bezug auf Unternehmen, die Franchise- oder \
  Lizenzvereinbarungen geschlossen haben, auf 75 000 000 EUR hinsichtlich Lizenzgebühren und auf \
  275 000 000 EUR hinsichtlich Umsatzerlöse angehoben werden."

/-! ## Fassungsstufen und Rechtsform- und Finanzunternehmen-Prüfung -/

/-- Gesetzgebungsstand der CSDDD für exakte Vorher- und Nachher-Vergleiche. -/
inductive CsdddFassung where
  /-- Ursprüngliche Amtsblattfassung `RL (EU) 2024/1760` (`32024L1760`, in Kraft seit 25. 7. 2024). -/
  | erstfassung2024
  /-- Fassung nach „Stop-the-Clock“ `RL (EU) 2025/794` (`32025L0794`, in Kraft seit 17. 4. 2025). -/
  | stopTheClock2025
  /-- Geltende konsolidierte Fassung nach „Omnibus I“ `RL (EU) 2026/470` (`02024L1760-20260318`,
      in Kraft seit 18. 3. 2026). -/
  | omnibusI2026
deriving DecidableEq, Repr

/-- Rechtsformkategorie nach Art. 3 Abs. 1 Buchst. a und Art. 2 Abs. 8. -/
inductive RechtsformKategorie where
  /-- Art. 3 Abs. 1 Buchst. a Ziff. i: EU-Rechtsform nach Anhang I oder II RL 2013/34/EU. -/
  | euAnhangIoderII
  /-- Art. 3 Abs. 1 Buchst. a Ziff. ii: Vergleichbare Drittlandsrechtsform. -/
  | drittlandVergleichbar
  /-- Art. 3 Abs. 1 Buchst. a Ziff. iii: Beaufsichtigtes Finanzunternehmen unabhängig von seiner
      Rechtsform (z. B. Kreditinstitut, Wertpapierfirma, AIFM, OGAW-Verwaltungsgesellschaft,
      Versicherungs- und Rückversicherungsunternehmen, Zahlungs- und E-Geld-Institut, CASP nach MiCAR). -/
  | beaufsichtigtesFinanzunternehmen
  /-- Art. 2 Abs. 8: AIF (RL 2011/61/EU Art. 4 Nr. 1 Buchst. a) oder OGAW (RL 2009/65/EG Art. 1 Abs. 2)
      — ausdrücklich ausgenommen! -/
  | aifOderOgawAusgenommen
  /-- Andere nicht erfasste Rechtsform (z. B. Stiftung oder Verein außerhalb Anhang I/II und ohne
      Finanzunternehmen-Status). -/
  | sonstigeNichtErfasst
deriving DecidableEq, Repr

/-- Art. 2 Abs. 8 i. V. m. Art. 3 Abs. 1 Buchst. a: Ist die Einrichtung ein erfasstes „Unternehmen“
    im Sinne der CSDDD? -/
def istErfasstesUnternehmenArt3 : Option RechtsformKategorie → Ergebnis
  | none => .offen
  | some .euAnhangIoderII => .ja
  | some .drittlandVergleichbar => .ja
  | some .beaufsichtigtesFinanzunternehmen => .ja
  | some .aifOderOgawAusgenommen => .nein
  | some .sonstigeNichtErfasst => .nein

/-- Art der nachgelagerten Aktivität eines Geschäftspartners nach Art. 3 Abs. 1 Buchst. g Ziff. ii
    i. V. m. ErwG 26 und 51. -/
inductive NachgelagerteTaetigkeit where
  /-- Vertrieb, Beförderung oder Lagerung eines Produkts für das oder im Namen des Unternehmens
      (ohne genehmigte Ausfuhrkontrolle). -/
  | produktVertriebTransportLagerungFuerUnternehmen
  /-- Vertrieb, Beförderung oder Lagerung eines ausfuhrkontrollpflichtigen Produkts (Dual-Use
      VO (EU) 2021/821 oder Waffen/Munition/Kriegsmaterial) *nach* Ausfuhrgenehmigung. -/
  | produktNachAusfuhrgenehmigungDualUseOderWaffen
  /-- Nachgelagerte Nutzung/Entsorgung oder Vertrieb auf eigene Rechnung nicht für das Unternehmen. -/
  | produktSonstigeNachgelagert
  /-- Nachgelagerte Tätigkeiten im Zusammenhang mit Dienstleistungen (einschl. Kunden/Kreditnehmer/
      Anlageempfänger beaufsichtigter Finanzunternehmen, ErwG 26 & 51). -/
  | dienstleistungOderFinanzdienstleistung
deriving DecidableEq, Repr

/-- Art. 3 Abs. 1 Buchst. g Ziff. ii i. V. m. ErwG 26: Fällt eine nachgelagerte Tätigkeit in die
    „Aktivitätskette“?
    Beachte: Für beaufsichtigte Finanzunternehmen ist der gesamte nachgelagerte Teil ihrer
    Finanzdienstleistungen ausgeschlossen (`.nein`), und Omnibus I strich den vormaligen
    Prüfauftrag des Art. 36 Abs. 1 (Bericht bis 26. 7. 2026) ersatzlos. -/
def nachgelagerteAktivitaetsketteErfasst (form : Option RechtsformKategorie)
    (taetigkeit : Option NachgelagerteTaetigkeit) : Ergebnis :=
  match form, taetigkeit with
  | some .aifOderOgawAusgenommen, _ => .nein
  | some .sonstigeNichtErfasst, _ => .nein
  | some .beaufsichtigtesFinanzunternehmen, some .dienstleistungOderFinanzdienstleistung => .nein
  | _, some .dienstleistungOderFinanzdienstleistung => .nein
  | _, some .produktNachAusfuhrgenehmigungDualUseOderWaffen => .nein
  | _, some .produktSonstigeNachgelagert => .nein
  | some .beaufsichtigtesFinanzunternehmen, some .produktVertriebTransportLagerungFuerUnternehmen =>
    -- ErwG 26: Bei beaufsichtigten Finanzunternehmen nur der vorgelagerte Teil!
    .nein
  | some _, some .produktVertriebTransportLagerungFuerUnternehmen => .ja
  | none, _ => .offen
  | some _, none => .offen

/-! ## Schwellenwerte nach Art. 2 Abs. 1–2 (exakte Ganzzahlarithmetik in EUR) -/

/-- Schwellenwert-Parameter je CSDDD-Fassung (strikte Überschreitung `>` für alle Werte!). -/
structure SchwellenwerteArt2 where
  /-- Art. 2 Abs. 1 Buchst. a: Mindestzahl Beschäftigte (strikte Überschreitung `>`). -/
  euBeschaeftigteSchwelle : Nat
  /-- Art. 2 Abs. 1 Buchst. a / Art. 2 Abs. 2 Buchst. a: Nettoumsatzschwelle in EUR (`>`). -/
  allgemeinerNettoumsatzEur : Nat
  /-- Art. 2 Abs. 1 Buchst. c / Art. 2 Abs. 2 Buchst. c: Lizenzgebührenschwelle in EUR (`>`). -/
  lizenzgebuehrenEur : Nat
  /-- Art. 2 Abs. 1 Buchst. c / Art. 2 Abs. 2 Buchst. c: Nettoumsatzschwelle bei Franchise/Lizenz in EUR (`>`). -/
  franchiseNettoumsatzEur : Nat
  /-- Erfasst Art. 2 Abs. 2 Buchst. c auch eigenständige Drittlandsunternehmen (ohne Gruppe)?
      `false` in `32024L1760` / `32025L0794`, `true` in `02024L1760-20260318` (Omnibus I). -/
  drittlandFranchiseEinzelunternehmenErfasst : Bool
deriving DecidableEq, Repr

/-- Gesetzliche Schwellenwerte nach jeweiliger Fassung (`32024L1760`, `32025L0794`, `02024L1760-20260318`). -/
def schwellenwerteNachFassung : CsdddFassung → SchwellenwerteArt2
  | .erstfassung2024 | .stopTheClock2025 => {
      euBeschaeftigteSchwelle := 1000
      allgemeinerNettoumsatzEur := 450_000_000
      lizenzgebuehrenEur := 22_500_000
      franchiseNettoumsatzEur := 80_000_000
      drittlandFranchiseEinzelunternehmenErfasst := false
    }
  | .omnibusI2026 => {
      euBeschaeftigteSchwelle := 5000
      allgemeinerNettoumsatzEur := 1_500_000_000
      lizenzgebuehrenEur := 75_000_000
      franchiseNettoumsatzEur := 275_000_000
      drittlandFranchiseEinzelunternehmenErfasst := true
    }

/-- Gründungsstaat des Unternehmens (Art. 2 Abs. 1 vs. Art. 2 Abs. 2). -/
inductive GruendungsOrt where
  | mitgliedstaat (ms : Mitgliedstaat)
  | drittland (code : String)
deriving DecidableEq, Repr

/-- Finanz- und Beschäftigtendaten eines einzelnen maßgeblichen Geschäftsjahres
    (bei EU-Unternehmen: letztes Geschäftsjahr mit angenommenem/anzunehmendem Jahresabschluss;
    bei Drittlandsunternehmen: Geschäftsjahr *vor* dem letzten abgeschlossenen Geschäftsjahr).

    **Eingabedomäne (`Nat`, Ganzzahlabstraktion):** Alle Geldbeträge werden in **vollen EUR**
    und Beschäftigtenzahlen in **vollen Vollzeitäquivalenten (VZÄ)** nach Art. 2 Abs. 4 übergeben.
    Nicht-ganzzahlige Zwischenwerte wie ein Durchschnitt von `5 000,5` VZÄ (der gesetzlich bereits
    über der Schwelle `> 5 000` liegt) oder Cent-Bruchteile (z. B. `1 500 000 000,01 EUR`) liegen
    außerhalb dieser Ganzzahldomäne und dürfen vor Übergabe nicht abgerundet werden.
    Ausgelassene optionale Angaben bleiben stets `none` und führen zu `Ergebnis.offen`. -/
structure GeschaeftsjahrKennzahlen where
  /-- Durchschnittliche Beschäftigtenzahl des Unternehmens in vollen VZÄ (Art. 2 Abs. 1 Buchst. a & Abs. 4). -/
  einzelBeschaeftigte : Option Nat := none
  /-- Nettoumsatz des Unternehmens in vollen EUR (weltweit bei EU, in der Union bei Drittland). -/
  einzelNettoumsatzEur : Option Nat := none
  /-- Ist das Unternehmen die oberste Muttergesellschaft einer Gruppe (Art. 3 Abs. 1 Buchst. r)? -/
  istObersteMuttergesellschaft : Bool
  /-- Konsolidierte durchschnittliche Beschäftigtenzahl der Gruppe in vollen VZÄ (nur für EU Art. 2 Abs. 1 Buchst. b). -/
  gruppeBeschaeftigte : Option Nat := none
  /-- Konsolidierter Nettoumsatz der Gruppe in vollen EUR (weltweit bei EU, in der Union bei Drittland). -/
  gruppeNettoumsatzEur : Option Nat := none
  /-- Bestehen in der Union Franchise- oder Lizenzvereinbarungen gegen Lizenzgebühren mit
      unabhängigen Drittunternehmen, die gemeinsame Identität, gemeinsames Geschäftskonzept und
      einheitliche Geschäftsmethoden gewährleisten (Art. 2 Abs. 1 Buchst. c / Abs. 2 Buchst. c)?
      Bleibt bei Auslassung ehrlich `none` (→ `.offen`, wenn der Franchise-Umsatz überschritten ist). -/
  franchiseBedingungenErfuellt : Option Bool := none
  /-- Einschlägige EU-Lizenzgebühren in vollen EUR (Einzel- bzw. Gruppenebene).
      Bleibt bei Auslassung ehrlich `none` (→ `.offen`). -/
  lizenzgebuehrenEuEur : Option Nat := none
deriving DecidableEq, Repr

/-- Hilfsfunktion für strikten Größenvergleich `wert > schwelle` auf `Option Nat`. -/
def optionGroesserAls (wert : Option Nat) (schwelle : Nat) : Ergebnis :=
  match wert with
  | none => .offen
  | some n => vonBool (n > schwelle)

/-- Prüft die Bedingungen des Art. 2 Abs. 1 (EU-Unternehmen) für ein einzelnes Geschäftsjahr. -/
def bedingungArt2Abs1ImJahr (f : CsdddFassung) (k : GeschaeftsjahrKennzahlen) : Ergebnis :=
  let s := schwellenwerteNachFassung f
  let buchstA :=
    ergebnisUnd
      (optionGroesserAls k.einzelBeschaeftigte s.euBeschaeftigteSchwelle)
      (optionGroesserAls k.einzelNettoumsatzEur s.allgemeinerNettoumsatzEur)
  let buchstB :=
    if !k.istObersteMuttergesellschaft then .nein
    else
      ergebnisUnd
        (optionGroesserAls k.gruppeBeschaeftigte s.euBeschaeftigteSchwelle)
        (optionGroesserAls k.gruppeNettoumsatzEur s.allgemeinerNettoumsatzEur)
  let franchiseUmsatz :=
    if k.istObersteMuttergesellschaft then
      ergebnisOder
        (optionGroesserAls k.einzelNettoumsatzEur s.franchiseNettoumsatzEur)
        (optionGroesserAls k.gruppeNettoumsatzEur s.franchiseNettoumsatzEur)
    else
      optionGroesserAls k.einzelNettoumsatzEur s.franchiseNettoumsatzEur
  let buchstC :=
    ergebnisUnd (optionBoolZuErgebnis k.franchiseBedingungenErfuellt)
      (ergebnisUnd
        (optionGroesserAls k.lizenzgebuehrenEuEur s.lizenzgebuehrenEur)
        franchiseUmsatz)
  ergebnisOder buchstA (ergebnisOder buchstB buchstC)

/-- Prüft die Bedingungen des Art. 2 Abs. 2 (Drittlandsunternehmen) für ein einzelnes Geschäftsjahr.
    Beachte: Keine Beschäftigtenschwelle! Und in `erstfassung2024` / `stopTheClock2025` erfasste
    Art. 2 Abs. 2 Buchst. c im Wortlaut nur oberste Muttergesellschaften einer Gruppe (von Omnibus I
    behoben). -/
def bedingungArt2Abs2ImJahr (f : CsdddFassung) (k : GeschaeftsjahrKennzahlen) : Ergebnis :=
  let s := schwellenwerteNachFassung f
  let buchstA := optionGroesserAls k.einzelNettoumsatzEur s.allgemeinerNettoumsatzEur
  let buchstB :=
    if !k.istObersteMuttergesellschaft then .nein
    else optionGroesserAls k.gruppeNettoumsatzEur s.allgemeinerNettoumsatzEur
  let buchstC :=
    if !s.drittlandFranchiseEinzelunternehmenErfasst && !k.istObersteMuttergesellschaft then .nein
    else
      let franchiseUmsatz :=
        if k.istObersteMuttergesellschaft then
          ergebnisOder
            (optionGroesserAls k.einzelNettoumsatzEur s.franchiseNettoumsatzEur)
            (optionGroesserAls k.gruppeNettoumsatzEur s.franchiseNettoumsatzEur)
        else
          optionGroesserAls k.einzelNettoumsatzEur s.franchiseNettoumsatzEur
      ergebnisUnd (optionBoolZuErgebnis k.franchiseBedingungenErfuellt)
        (ergebnisUnd
          (optionGroesserAls k.lizenzgebuehrenEuEur s.lizenzgebuehrenEur)
          franchiseUmsatz)
  ergebnisOder buchstA (ergebnisOder buchstB buchstC)

/-- Prüft die Schwellenwertbedingungen (Abs. 1 bei EU-Gründung, Abs. 2 bei Drittlandsgründung)
    für ein einzelnes Geschäftsjahr (ohne Rechtsform- und Zwei-Jahres-Prüfung). -/
def schwellenBedingungImJahr (f : CsdddFassung) (ort : GruendungsOrt)
    (k : GeschaeftsjahrKennzahlen) : Ergebnis :=
  match ort with
  | .mitgliedstaat _ => bedingungArt2Abs1ImJahr f k
  | .drittland _ => bedingungArt2Abs2ImJahr f k

/-! ## Zwei-Geschäftsjahres-Regel (Art. 2 Abs. 5) und DE/EN/FR-Lesart -/

/-- Lesart zu Art. 2 Abs. 5 Satz 1 („in den Absätzen 1 und 2“ in DE vs. „paragraph 1 or 2“ in EN /
    „au paragraphe 1 ou 2“ in FR sowie „Absatz 1 oder 2“ in Satz 2 DE). -/
inductive LesartArt2Abs5Satz1 where
  /-- **Geltende unionsrechtskonforme Auslegung (EN/FR & Satz 2 DE):** Alternativ `Absatz 1 oder 2`. -/
  | enFrAlternativOder
  /-- Isoliert wörtliche DE-Lesart von Satz 1 („Absätzen 1 und 2“ kumulativ) — praktisch leer,
      da ein Unternehmen nicht gleichzeitig nach MS-Recht und Drittlandsrecht gegründet ist. -/
  | deWortlautKumulativUnd
deriving DecidableEq, Repr

/-- Art. 2 Abs. 5: Prüft Eintritt und Fortgeltung anhand der beiden letzten relevanten Geschäftsjahre
    (`vorvorJahr`, `vorJahr`) sowie des bisherigen Status (`warBereitsErfasst`).
    * War das Unternehmen bislang *nicht* erfasst (`false`): Eintritt nur, wenn beide Jahre `.ja`.
    * War das Unternehmen bereits erfasst (`true`): Austritt (`.nein`) erst, wenn *beide* letzten
      Jahre `.nein` sind; ein einzelnes Jahr unter dem Schwellenwert beendet die Geltung noch nicht! -/
def giltNachZweiJahresRegelArt2Abs5
    (lesart : LesartArt2Abs5Satz1 := .enFrAlternativOder)
    (warBereitsErfasst : Bool) (vorvorJahr vorJahr : Ergebnis) : Ergebnis :=
  match lesart with
  | .deWortlautKumulativUnd =>
    if !warBereitsErfasst then .nein
    else ergebnisOder vorvorJahr vorJahr
  | .enFrAlternativOder =>
    if !warBereitsErfasst then
      ergebnisUnd vorvorJahr vorJahr
    else
      ergebnisOder vorvorJahr vorJahr

/-- Vollständige Geltungsprüfung nach Art. 2 Abs. 1–2, 5, 8 und Art. 3 Abs. 1 Buchst. a
    (vorbehaltlich der Holding-Ausnahme nach Art. 2 Abs. 3). -/
structure GeltungsFallArt2 where
  rechtsform : Option RechtsformKategorie
  gruendungsOrt : GruendungsOrt
  warBereitsErfasst : Bool
  vorvorJahr : GeschaeftsjahrKennzahlen
  vorJahr : GeschaeftsjahrKennzahlen
deriving DecidableEq, Repr

/-- Art. 2 Abs. 1–2, 5, 8 i. V. m. Art. 3 Abs. 1 Buchst. a: Fällt das Unternehmen unter die CSDDD? -/
def faelltInGeltungsbereichArt2 (f : CsdddFassung) (g : GeltungsFallArt2)
    (lesartAbs5 : LesartArt2Abs5Satz1 := .enFrAlternativOder) : Ergebnis :=
  let unternehmen := istErfasstesUnternehmenArt3 g.rechtsform
  let jahr1 := schwellenBedingungImJahr f g.gruendungsOrt g.vorvorJahr
  let jahr2 := schwellenBedingungImJahr f g.gruendungsOrt g.vorJahr
  let zweiJahre := giltNachZweiJahresRegelArt2Abs5 lesartAbs5 g.warBereitsErfasst jahr1 jahr2
  ergebnisUnd unternehmen zweiJahre

/-! ## Konzernmutter- und Holdingausnahme (Art. 2 Abs. 3) -/

/-- Sachverhalt zur Prüfung der Holding-Befreiung nach Art. 2 Abs. 3. -/
structure HoldingBefreiungFallArt2Abs3 where
  /-- Ist das Unternehmen eine oberste Muttergesellschaft im Anwendungsbereich der Richtlinie? -/
  istObersteMutterImAnwendungsbereich : Ergebnis
  /-- Besteht die Haupttätigkeit im Halten von Anteilen an operativen Tochterunternehmen? -/
  haupttaetigkeitAnteileHalten : Option Bool
  /-- Beteiligt sie sich *nicht* an managementspezifischen, betrieblichen oder finanziellen
      Entscheidungen mit Auswirkungen auf die Gruppe oder einzelne Tochterunternehmen? -/
  keineOperativeOderFinanzielleBeteiligung : Option Bool
  /-- Ist ein in der Union niedergelassenes Tochterunternehmen zur Erfüllung der Pflichten
      (Art. 6–16 n. F.; vormals Art. 6–16 und 22) im Namen der Mutter benannt? -/
  euTochterBenannt : Option Bool
  /-- Wurden dem benannten Tochterunternehmen alle erforderlichen Mittel und rechtlichen
      Befugnisse (einschl. Konzerninformationszugang) erteilt? -/
  mittelUndBefugnisseErteilt : Option Bool
  /-- Hat die zuständige Aufsichtsbehörde (Art. 24) die beantragte Ausnahme gewährt? -/
  aufsichtsbehoerdeHatBefreit : Option Bool
deriving DecidableEq, Repr

/-- Art. 2 Abs. 3 UAbs. 1–2: Ist die oberste Muttergesellschaft wirksam von der eigenen Erfüllung
    der Sorgfaltspflichten befreit? -/
def holdingBefreiungWirksamArt2Abs3 (h : HoldingBefreiungFallArt2Abs3) : Ergebnis :=
  ergebnisUnd h.istObersteMutterImAnwendungsbereich
    (ergebnisUnd (optionBoolZuErgebnis h.haupttaetigkeitAnteileHalten)
      (ergebnisUnd (optionBoolZuErgebnis h.keineOperativeOderFinanzielleBeteiligung)
        (ergebnisUnd (optionBoolZuErgebnis h.euTochterBenannt)
          (ergebnisUnd (optionBoolZuErgebnis h.mittelUndBefugnisseErteilt)
            (optionBoolZuErgebnis h.aufsichtsbehoerdeHatBefreit)))))

/-- Art. 2 Abs. 3 UAbs. 3: Haftet die befreite oberste Muttergesellschaft bei Nichterfüllung durch
    das benannte Tochterunternehmen weiterhin gemeinsam mit diesem?
    * Immer `.ja`, sobald die Holding-Befreiung greift (keine Enthaftung durch Auslagerung!). -/
def holdingGemeinsameHaftungBestehtFortArt2Abs3 (h : HoldingBefreiungFallArt2Abs3) : Ergebnis :=
  holdingBefreiungWirksamArt2Abs3 h

/-! ## Zuständiger Mitgliedstaat (Art. 2 Abs. 6–7 & Art. 24 Abs. 2–3) -/

/-- Zweigstellen- und Umsatzlage eines Drittlandsunternehmens in der Union (Art. 2 Abs. 7). -/
inductive DrittlandZweigstellenLage where
  /-- Genau eine Zweigstelle in einem einzigen Mitgliedstaat `ms`. -/
  | einzigeZweigstelle (ms : Mitgliedstaat)
  /-- Keine Zweigstelle in der Union oder Zweigstellen in mehreren Mitgliedstaaten:
      maßgeblich ist der MS mit dem höchsten EU-Nettoumsatz im Vorvorjahr (`none` → unbekannt). -/
  | keineOderMehrereZweigstellen (msHoechsterEuUmsatz : Option Mitgliedstaat)
deriving DecidableEq, Repr

/-- Art. 2 Abs. 6–7: Bestimmt den für Regelung und Aufsicht zuständigen Mitgliedstaat. -/
def zustaendigerMitgliedstaatArt2 (ort : GruendungsOrt)
    (drittlandLage : Option DrittlandZweigstellenLage := none) : Option Mitgliedstaat :=
  match ort with
  | .mitgliedstaat ms => some ms
  | .drittland _ =>
    match drittlandLage with
    | none => none
    | some (.einzigeZweigstelle ms) => some ms
    | some (.keineOderMehrereZweigstellen umsatzMs) => umsatzMs

/-! ## Harmonisierungsgrad (Art. 4 Abs. 1–2) & Rückschrittsausnahme (Art. 1 Abs. 2 Satz 2) -/

/-- Regelungsbereich der CSDDD zur Prüfung der Vollharmonisierungssperre nach Art. 4 Abs. 1–2. -/
inductive RegelungsBereichArt4 where
  | gruppeArt6
  | politikUndKodexArt7
  | ermittlungBewertungArt8Abs1Bis2
  | ermittlungInformationsgrenzeArt8Abs2aBis3
  | priorisierungArt9
  | praeventionGrundpflichtArt10Abs1
  | praeventionMassnahmenArt10Abs2Bis5
  | praeventionAussetzungArt10Abs6
  | behebungGrundpflichtArt11Abs1
  | behebungMassnahmenArt11Abs2Bis6
  | behebungAussetzungArt11Abs7
  | abhilfeArt12
  | interessentraegerArt13
  | beschwerdeUndMeldungArt14
  | ueberwachungArt15
  | kommunikationArt16
  | spezifischesProduktDienstleistungOderSituation
deriving DecidableEq, Repr

/-- Art. 4 Abs. 1: Unterliegt der Regelungsbereich in der jeweiligen Fassung der
    Vollharmonisierungssperre (keine strengeren oder abweichenden allgemeinen Sorgfaltspflichten)?
    * `erstfassung2024` / `stopTheClock2025`: nur Art. 8 Abs. 1–2, Art. 10 Abs. 1, Art. 11 Abs. 1.
    * `omnibusI2026`: massiv ausgeweitet auf Art. 6, Art. 8, Art. 9, Art. 10 Abs. 1–5, Art. 11 Abs. 1–6
      und Art. 14–16! Weiterhin offen bleiben Art. 7, Art. 10 Abs. 6, Art. 11 Abs. 7, Art. 12, Art. 13
      sowie spezifische produkt-, dienstleistungs- oder situationsbezogene Vorschriften (Art. 4 Abs. 2). -/
def istVollharmonisiertArt4 (f : CsdddFassung) (b : RegelungsBereichArt4) : Bool :=
  match f with
  | .erstfassung2024 | .stopTheClock2025 =>
    match b with
    | .ermittlungBewertungArt8Abs1Bis2
    | .praeventionGrundpflichtArt10Abs1
    | .behebungGrundpflichtArt11Abs1 => true
    | _ => false
  | .omnibusI2026 =>
    match b with
    | .gruppeArt6
    | .ermittlungBewertungArt8Abs1Bis2
    | .ermittlungInformationsgrenzeArt8Abs2aBis3
    | .priorisierungArt9
    | .praeventionGrundpflichtArt10Abs1
    | .praeventionMassnahmenArt10Abs2Bis5
    | .behebungGrundpflichtArt11Abs1
    | .behebungMassnahmenArt11Abs2Bis6
    | .beschwerdeUndMeldungArt14
    | .ueberwachungArt15
    | .kommunikationArt16 => true
    | .politikUndKodexArt7
    | .praeventionAussetzungArt10Abs6
    | .behebungAussetzungArt11Abs7
    | .abhilfeArt12
    | .interessentraegerArt13
    | .spezifischesProduktDienstleistungOderSituation => false

/-- Art. 1 Abs. 2 Satz 2 (eingefügt durch Omnibus I): Darf ein Mitgliedstaat ein zum Zeitpunkt der
    Annahme der CSDDD bestehendes nationales Lieferkettengesetz (z. B. seinen Anwendungsbereich)
    absenkend an die CSDDD angleichen, obwohl Satz 1 grundsätzlich ein Rückschrittsverbot enthält? -/
def angleichungBestehendesNationalesLieferkettengesetzZulaessig (f : CsdddFassung)
    (nurZurAngleichungAnCsddd : Option Bool) : Ergebnis :=
  match f with
  | .erstfassung2024 | .stopTheClock2025 => .nein
  | .omnibusI2026 => optionBoolZuErgebnis nurZurAngleichungAnCsddd

/-! ## Umsetzungs- und Anwendungsstichtage (Art. 37 Abs. 1 & Art. 38) -/

/-- Inkrafttreten der ursprünglichen CSDDD (20. Tag nach ABl. L, 2024/1760 vom 5. 7. 2024): **25. 7. 2024**. -/
def stichtagInkrafttretenCsddd2024 : DatumZahl := 20240725

/-- Inkrafttreten von Stop-the-Clock `RL (EU) 2025/794` (Tag nach ABl. vom 16. 4. 2025): **17. 4. 2025**. -/
def stichtagInkrafttretenStopTheClock : DatumZahl := 20250417

/-- Inkrafttreten von Omnibus I `RL (EU) 2026/470` (20. Tag nach ABl. vom 26. 2. 2026): **18. 3. 2026**. -/
def stichtagInkrafttretenOmnibusI : DatumZahl := 20260318

/-- Umsetzungsfrist nach Art. 37 Abs. 1 UAbs. 1 je Fassung. -/
def umsetzungsfristArt37 : CsdddFassung → DatumZahl
  | .erstfassung2024 => 20260726
  | .stopTheClock2025 => 20270726
  | .omnibusI2026 => 20280726

/-- Unternehmens-Größenwelle für den historischen Staffelvergleich in Art. 37 Abs. 1 UAbs. 2. -/
inductive AnwendungswelleArt37 where
  /-- Größte Unternehmen: EU `> 5 000` & `> 1,5 Mrd. EUR` bzw. Drittland `> 1,5 Mrd. EUR`. -/
  | welle1Supergross
  /-- Mittlere Großunternehmen (vor Omnibus I): EU `> 3 000` & `> 900 Mio. EUR` bzw. Drittland `> 900 Mio. EUR`. -/
  | welle2Gross
  /-- Übrige Unternehmen (vor Omnibus I `> 1 000` / `> 450 Mio. EUR`) sowie alle Franchise- und Lizenz-Unternehmen. -/
  | welle3RestUndFranchise
deriving DecidableEq, Repr

/-- Allgemeiner Anwendungsbeginn (Art. 7–15) nach Art. 37 Abs. 1 UAbs. 2 je Fassung und Welle.
    Beachte: Nach Omnibus I (`02024L1760-20260318`) entfällt die Staffelung vollständig — alle
    verbleibenden Unternehmen (Welle 1 sowie Franchise/Lizenz ab 75/275 Mio. EUR) starten einheitlich
    am **26. Juli 2029**! (Unternehmen der ehemaligen Welle 2 unterhalb 5 000 / 1,5 Mrd. EUR fallen
    nach Omnibus I ganz aus dem Anwendungsbereich heraus.) -/
def anwendungsbeginnAllgemeinArt37 (f : CsdddFassung) (w : AnwendungswelleArt37) : DatumZahl :=
  match f, w with
  | .erstfassung2024, .welle1Supergross => 20270726
  | .erstfassung2024, .welle2Gross => 20280726
  | .erstfassung2024, .welle3RestUndFranchise => 20290726
  | .stopTheClock2025, .welle1Supergross => 20280726
  | .stopTheClock2025, .welle2Gross => 20280726
  | .stopTheClock2025, .welle3RestUndFranchise => 20290726
  | .omnibusI2026, _ => 20290726

/-- Frühester Geschäftsjahresbeginn für die jährliche Berichtspflicht nach Art. 16 gemäß Art. 37
    Abs. 1 UAbs. 2 je Fassung und Welle.
    * **Historischer Datumsbruch in `32024L1760`:** Für Welle 3 (Buchst. e) nannte die Erstfassung
      Geschäftsjahre ab dem **1. 1. 2029** — also knapp 7 Monate *vor* dem allgemeinen Geltungsbeginn
      am 26. 7. 2029! Erst `RL (EU) 2025/794` (ErwG 5) und `RL (EU) 2026/470` bereinigten dies auf
      den **1. 1. 2030**. -/
def anwendungsbeginnArt16Geschaeftsjahr (f : CsdddFassung) (w : AnwendungswelleArt37) : DatumZahl :=
  match f, w with
  | .erstfassung2024, .welle1Supergross => 20280101
  | .erstfassung2024, .welle2Gross => 20290101
  | .erstfassung2024, .welle3RestUndFranchise => 20290101
  | .stopTheClock2025, .welle1Supergross => 20290101
  | .stopTheClock2025, .welle2Gross => 20290101
  | .stopTheClock2025, .welle3RestUndFranchise => 20300101
  | .omnibusI2026, _ => 20300101

/-- Prüft zeitlich, ob die allgemeinen Sorgfaltspflichten am `stichtag` bereits anzuwenden sind. -/
def zeitlichAnwendbarArt37 (f : CsdddFassung) (w : AnwendungswelleArt37)
    (stichtag : DatumZahl) : Bool :=
  stichtag ≥ anwendungsbeginnAllgemeinArt37 f w

/-! ## Beweise, Grenzwerte und Omnibus-I-Vergleichssätze -/

/-- Exakte Schwellenwertkanten in `02024L1760-20260318` (strikte Ungleichheit `>`):
    * EU-Unternehmen: exakt `5 000` Beschäftigte oder exakt `1 500 000 000 EUR` Umsatz reichen
      nicht (`.nein`); erst `5 001` UND `1 500 000 001 EUR` lösen Art. 2 Abs. 1 Buchst. a aus (`.ja`).
    * Drittlandsunternehmen: exakt `1 500 000 000 EUR` EU-Umsatz → `.nein`; `1 500 000 001 EUR` →
      `.ja` selbst bei `0` Beschäftigten!
    * Franchise/Lizenz: exakt `75 000 000 EUR` Lizenzgebühren oder `275 000 000 EUR` Umsatz → `.nein`;
      `75 000 001 EUR` UND `275 000 001 EUR` → `.ja` (ohne Beschäftigtenschwelle). -/
theorem art2_schwellenwertkanten_omnibusI :
    let euGenauAufGrenze : GeschaeftsjahrKennzahlen := {
      einzelBeschaeftigte := some 5000
      einzelNettoumsatzEur := some 1_500_000_001
      istObersteMuttergesellschaft := false
      franchiseBedingungenErfuellt := some false
    }
    let euUmsatzGenauAufGrenze : GeschaeftsjahrKennzahlen := {
      einzelBeschaeftigte := some 5001
      einzelNettoumsatzEur := some 1_500_000_000
      istObersteMuttergesellschaft := false
      franchiseBedingungenErfuellt := some false
    }
    let euUeberGrenze : GeschaeftsjahrKennzahlen := {
      einzelBeschaeftigte := some 5001
      einzelNettoumsatzEur := some 1_500_000_001
      istObersteMuttergesellschaft := false
      franchiseBedingungenErfuellt := some false
    }
    let euFranchiseAusgelassen : GeschaeftsjahrKennzahlen := {
      einzelBeschaeftigte := some 5000
      einzelNettoumsatzEur := some 275_000_001
      istObersteMuttergesellschaft := false
    }
    let drittlandGenau : GeschaeftsjahrKennzahlen := {
      einzelBeschaeftigte := some 0
      einzelNettoumsatzEur := some 1_500_000_000
      istObersteMuttergesellschaft := false
      franchiseBedingungenErfuellt := some false
    }
    let drittlandUeber : GeschaeftsjahrKennzahlen := {
      einzelBeschaeftigte := some 0
      einzelNettoumsatzEur := some 1_500_000_001
      istObersteMuttergesellschaft := false
      franchiseBedingungenErfuellt := some false
    }
    let franchiseGenau : GeschaeftsjahrKennzahlen := {
      einzelBeschaeftigte := some 10
      einzelNettoumsatzEur := some 275_000_001
      istObersteMuttergesellschaft := false
      franchiseBedingungenErfuellt := some true
      lizenzgebuehrenEuEur := some 75_000_000
    }
    let franchiseUeber : GeschaeftsjahrKennzahlen := {
      einzelBeschaeftigte := some 10
      einzelNettoumsatzEur := some 275_000_001
      istObersteMuttergesellschaft := false
      franchiseBedingungenErfuellt := some true
      lizenzgebuehrenEuEur := some 75_000_001
    }
    schwellenBedingungImJahr .omnibusI2026 (.mitgliedstaat .DE) euGenauAufGrenze = .nein ∧
    schwellenBedingungImJahr .omnibusI2026 (.mitgliedstaat .DE) euUmsatzGenauAufGrenze = .nein ∧
    schwellenBedingungImJahr .omnibusI2026 (.mitgliedstaat .DE) euUeberGrenze = .ja ∧
    schwellenBedingungImJahr .omnibusI2026 (.mitgliedstaat .DE) euFranchiseAusgelassen = .offen ∧
    schwellenBedingungImJahr .omnibusI2026 (.drittland "US") drittlandGenau = .nein ∧
    schwellenBedingungImJahr .omnibusI2026 (.drittland "US") drittlandUeber = .ja ∧
    schwellenBedingungImJahr .omnibusI2026 (.mitgliedstaat .FR) franchiseGenau = .nein ∧
    schwellenBedingungImJahr .omnibusI2026 (.mitgliedstaat .FR) franchiseUeber = .ja := by
  decide

/-- Omnibus-I-Anwendungsbereichsverengung: Ein EU-Unternehmen mit `3 500` Beschäftigten und
    `1 000 000 000 EUR` weltweitem Nettoumsatz (ohne Konzern- oder Franchise-Tatbestand) in zwei
    aufeinanderfolgenden Geschäftsjahren war unter `RL (EU) 2024/1760` und `RL (EU) 2025/794`
    erfasst (`.ja`), fällt aber unter `02024L1760-20260318` (Omnibus I) vollständig heraus (`.nein`). -/
theorem omnibusI_verengung_mittelgrosser_konzern :
    let kz : GeschaeftsjahrKennzahlen := {
      einzelBeschaeftigte := some 3500
      einzelNettoumsatzEur := some 1_000_000_000
      istObersteMuttergesellschaft := false
      franchiseBedingungenErfuellt := some false
    }
    let fall : GeltungsFallArt2 := {
      rechtsform := some .euAnhangIoderII
      gruendungsOrt := .mitgliedstaat .DE
      warBereitsErfasst := false
      vorvorJahr := kz
      vorJahr := kz
    }
    faelltInGeltungsbereichArt2 .erstfassung2024 fall = .ja ∧
    faelltInGeltungsbereichArt2 .stopTheClock2025 fall = .ja ∧
    faelltInGeltungsbereichArt2 .omnibusI2026 fall = .nein := by
  decide

/-- Reparatur der Drittlands-Franchise-Lücke durch Omnibus I (Art. 2 Abs. 2 Buchst. c):
    Ein eigenständiges Drittlandsunternehmen (keine oberste Muttergesellschaft einer Gruppe) mit
    `80 000 000 EUR` EU-Lizenzgebühren und `300 000 000 EUR` EU-Nettoumsatz war in `32024L1760`
    trotz Überschreitung der damals niedrigeren Schwellen wegen der Gruppenklausel *nicht* erfasst
    (`.nein`), fällt aber unter `02024L1760-20260318` hinein (`.ja`). -/
theorem omnibusI_schliesst_drittland_franchise_einzelunternehmen_luecke :
    let kz : GeschaeftsjahrKennzahlen := {
      einzelBeschaeftigte := some 50
      einzelNettoumsatzEur := some 300_000_000
      istObersteMuttergesellschaft := false
      franchiseBedingungenErfuellt := some true
      lizenzgebuehrenEuEur := some 80_000_000
    }
    let fall : GeltungsFallArt2 := {
      rechtsform := some .drittlandVergleichbar
      gruendungsOrt := .drittland "US"
      warBereitsErfasst := false
      vorvorJahr := kz
      vorJahr := kz
    }
    faelltInGeltungsbereichArt2 .erstfassung2024 fall = .nein ∧
    faelltInGeltungsbereichArt2 .omnibusI2026 fall = .ja := by
  decide

/-- Art. 2 Abs. 8: AIF und OGAW sind unabhängig von Umsatz, Beschäftigten und Fassung stets
    vom Anwendungsbereich ausgeschlossen. -/
theorem art2_8_aif_ogaw_immer_ausgeschlossen (f : CsdddFassung) (g : GeltungsFallArt2)
    (h : g.rechtsform = some .aifOderOgawAusgenommen) :
    faelltInGeltungsbereichArt2 f g = .nein := by
  simp [faelltInGeltungsbereichArt2, istErfasstesUnternehmenArt3, h, ergebnisUnd]

/-- Art. 2 Abs. 5: Asymmetrische Zwei-Jahres-Eintritts- und Austrittsregel (Hysterese):
    Ein einmaliges Überschreiten löst noch keinen Eintritt aus (`.nein`); ein einmaliges
    Unterschreiten beendet bei bereits erfassten Unternehmen die Geltung noch nicht (`.ja`),
    erst zwei Jahre unter der Schwelle führen zum Austritt (`.nein`). Offene Vorjahresdaten
    liefern ehrlich `.offen`. -/
theorem art2_5_zwei_jahres_hysterese_und_offenheit :
    giltNachZweiJahresRegelArt2Abs5 .enFrAlternativOder false .nein .ja = .nein ∧
    giltNachZweiJahresRegelArt2Abs5 .enFrAlternativOder false .ja .ja = .ja ∧
    giltNachZweiJahresRegelArt2Abs5 .enFrAlternativOder false .offen .ja = .offen ∧
    giltNachZweiJahresRegelArt2Abs5 .enFrAlternativOder true .ja .nein = .ja ∧
    giltNachZweiJahresRegelArt2Abs5 .enFrAlternativOder true .nein .nein = .nein ∧
    giltNachZweiJahresRegelArt2Abs5 .enFrAlternativOder true .offen .nein = .offen := by
  decide

/-- Art. 2 Abs. 3 UAbs. 3: Sobald eine Holding-Befreiung wirksam ist (`.ja`), besteht die
    gemeinsame Haftung der obersten Muttergesellschaft zwingend fort (`.ja`). -/
theorem art2_3_holding_befreiung_keine_enthaftung (h : HoldingBefreiungFallArt2Abs3) :
    holdingBefreiungWirksamArt2Abs3 h = .ja →
    holdingGemeinsameHaftungBestehtFortArt2Abs3 h = .ja := by
  intro hw
  exact hw

/-- Art. 4 Abs. 1–2: Omnibus I weitet die Vollharmonisierungssperre auf Art. 6, 9, 10 Abs. 2–5,
    11 Abs. 2–6 und 14–16 aus, während Art. 7, 10 Abs. 6, 11 Abs. 7, 12 und 13 offen bleiben. -/
theorem art4_vollharmonisierung_ausweitung_omnibusI :
    istVollharmonisiertArt4 .erstfassung2024 .priorisierungArt9 = false ∧
    istVollharmonisiertArt4 .omnibusI2026 .priorisierungArt9 = true ∧
    istVollharmonisiertArt4 .erstfassung2024 .beschwerdeUndMeldungArt14 = false ∧
    istVollharmonisiertArt4 .omnibusI2026 .beschwerdeUndMeldungArt14 = true ∧
    istVollharmonisiertArt4 .omnibusI2026 .abhilfeArt12 = false ∧
    istVollharmonisiertArt4 .omnibusI2026 .interessentraegerArt13 = false ∧
    istVollharmonisiertArt4 .omnibusI2026 .praeventionAussetzungArt10Abs6 = false := by
  decide

/-- Art. 37 Abs. 1: Historischer Datumsbruch in `32024L1760` Buchst. e (Art.-16-Berichtspflicht ab
    `1. 1. 2029` lag *vor* dem allgemeinen Geltungsbeginn `26. 7. 2029`), bereinigt durch
    `RL (EU) 2025/794` und `RL (EU) 2026/470` (`1. 1. 2030` nach `26. 7. 2029`) bei gleichzeitiger
    Aufhebung jeder Wellenstaffelung in `02024L1760-20260318`. -/
theorem art37_stichtagsverlauf_und_welle3_bruch :
    anwendungsbeginnArt16Geschaeftsjahr .erstfassung2024 .welle3RestUndFranchise <
      anwendungsbeginnAllgemeinArt37 .erstfassung2024 .welle3RestUndFranchise ∧
    anwendungsbeginnArt16Geschaeftsjahr .stopTheClock2025 .welle3RestUndFranchise >
      anwendungsbeginnAllgemeinArt37 .stopTheClock2025 .welle3RestUndFranchise ∧
    anwendungsbeginnAllgemeinArt37 .omnibusI2026 .welle1Supergross = 20290726 ∧
    anwendungsbeginnAllgemeinArt37 .omnibusI2026 .welle3RestUndFranchise = 20290726 ∧
    anwendungsbeginnArt16Geschaeftsjahr .omnibusI2026 .welle1Supergross = 20300101 ∧
    umsetzungsfristArt37 .erstfassung2024 = 20260726 ∧
    umsetzungsfristArt37 .stopTheClock2025 = 20270726 ∧
    umsetzungsfristArt37 .omnibusI2026 = 20280726 := by
  decide

end EuLawLean.CSDDD
