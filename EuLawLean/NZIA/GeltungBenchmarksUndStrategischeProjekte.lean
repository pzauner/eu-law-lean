import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Netto-Null-Industrie-Verordnung — NZIA (VO (EU) 2024/1735): Anwendungsbereich, 19 Netto-Null-Technologien, Richtwerte, Genehmigungsfristen und strategische Projekte

Rechtsakt und Fassung:
* **Verordnung (EU) 2024/1735 des Europäischen Parlaments und des Rates vom 13. Juni 2024** zur
  Schaffung eines Rahmens für Maßnahmen zur Stärkung des europäischen Ökosystems der Fertigung von
  Netto-Null-Technologien und zur Änderung der Verordnung (EU) 2018/1724 (ABl. L, 2024/1735,
  28.6.2024), **konsolidierte Fassung vom 17. 8. 2025** (`02024R1735-20250817`, einschließlich
  Delegierter Verordnung (EU) 2025/1463 zur Änderung des Anhangs sowie der Berichtigungen ABl.
  L 90111 vom 5.2.2025 und ABl. L 90845 vom 27.10.2025).
* **Amtsblatt-Erstfassung vom 13. 6. 2024** (`32024R1735`) für Erwägungsgründe und
  Berichtigungsvergleich.

Modellierte Kernbestimmungen (Art. 1–18, 46, 49):
1. **Gegenstand, Anwendungsbereich und 19 Netto-Null-Technologien (Art. 1–4):**
   * Vollständiger Katalog der **19 Netto-Null-Technologien** (`Art. 4 Abs. 1 Buchst. a–s`) mit
     genauer Abgrenzung zu `Art. 25` (`a–k`: 11 Technologien) und `Art. 26` (`a–j` soweit
     Technologien für erneuerbare Energien — ohne `k` Wasserkraft und ohne `l` sonstige
     erneuerbare Energien!).
   * Ausschluss kritischer Rohstoffe unter der CRMA-Verordnung (`VO (EU) 2024/1252`, Art. 2 Abs. 1
     Satz 2 — redaktioneller DE-Übersetzungsfehler in `Art. 3 Nr. 11`: „Richtlinie (EU) 2024/1252“
     statt „Verordnung“ in EN/FR!), Endprodukt-Abgrenzung bei integrierten Herstellungsanlagen
     (`Art. 2 Abs. 2`), Einbeziehung von Projekten zur Dekarbonisierung energieintensiver Industrien
     *mit Ausnahme* der `Art. 5, 25, 26 und 28` (`Art. 2 Abs. 3`) sowie Sonderbereich innovativer
     Technologien für `Art. 33–34` (`Art. 2 Abs. 1 Satz 1`).
2. **Unions-Richtwerte 2030 und 2040 (Art. 5):**
   * `≥ 40 %` des jährlichen Unionsbedarfs bis 2030 (`Art. 5 Abs. 1 Buchst. a`) und `≥ 15 %` der
     Weltproduktion bis 2040 unter dem Überkapazitäts-Vorbehalt (`Art. 5 Abs. 1 Buchst. b`).
3. **Zentrale Kontaktstellen, Genehmigungsfristen, UVP-Fristen und Fristverlängerungen (Art. 6–12, 16):**
   * Höchstfristen für reguläre Fertigungsprojekte (`Art. 9 Abs. 1–2`: `12 Monate` bei `< 1 GW`,
     `18 Monate` bei `≥ 1 GW` oder nicht in GW gemessen) sowie für strategische Projekte
     (`Art. 16 Abs. 1–2`: `9 Monate` bei `< 1 GW`, `12 Monate` bei `≥ 1 GW` oder nicht in GW
     gemessen, `18 Monate` für CO2-Speicherstätten nach `RL 2009/31/EG`).
   * Vollständigkeitsprüfung (`Art. 9 Abs. 10`: `45 Tage`, zweite Anforderung `30 Tage` beschränkt
     auf bereits gerügte Lücken), Zeitplan binnen `2 Monaten` (`Art. 9 Abs. 11`), UVP-Stellungnahme
     `45 Tage` (`Art. 10 Abs. 1`), Öffentlichkeitsbeteiligung `30–85 Tage` (Ausnahme `≤ 90 Tage`,
     `Art. 10 Abs. 5`), begründete UVP-Schlussfolgerung `90 Tage` + max. `20 Tage` (`Art. 10 Abs. 3–4`).
   * **Fristverlängerungen (`Art. 9 Abs. 6 & 7`) und Begründungspflicht (`Art. 9 Abs. 8`)**:
     `Art. 9 Abs. 6` (`+3 Monate` in Ausnahmefällen) verweist ausdrücklich auch auf `Absatz 7`
     (`+6 Monate` bei außergewöhnlichen Gesundheits- und Sicherheitsrisiken) sowie auf `Art. 16
     Abs. 1–2` (Höchstgrenzen `21/27` Monate regulär, `18/21/27` Monate strategisch). Für die
     schriftliche Unterrichtung nach `Art. 9 Abs. 8` werden beide Auslegungslesarten explizit
     nebeneinander modelliert (`LesartArt9Abs8Begruendung`: Ordnungsvorschrift vs.
     Wirksamkeitsvoraussetzung, ohne stillen optimistischen Default).
   * **Asymmetrie der UVP-Fristhemmungen (`Art. 9 Abs. 4, 5, 9` vs. `Art. 16 Abs. 3`)**: Zwei
     Lesarten explizit nebeneinander modelliert (`LesartUvpStillstandStrategisch`).
   * **Keine Genehmigungsfiktion**: Die verabschiedete NZIA enthält weder in `Art. 9`, `Art. 10`
     noch `Art. 16` eine stillschweigende Genehmigung (`Art. 9 Abs. 12`: Unions- und
     Völkerrechtsverpflichtungen bleiben unberührt; `Art. 14 Abs. 4` gewährt bei Fristüberschreitung
     im Anerkennungsverfahren lediglich eine Nachfrist von bis zu `30 Tagen`).
4. **Strategische Projekte für Netto-Null-Technologien und Beschleunigungstäler (Art. 13–15, 17–18):**
   * Auswahlkriterien (`Art. 13 Abs. 1 Buchst. a–c`, einschließlich `> 50 %`-Drittlandsabhängigkeit
     in Buchst. a Ziff. i), CO2-Speicher-, Abscheidungs- und Transportprojekte (`Art. 13 Abs. 3`),
     vereinfachte Anerkennung ohne förmlichen Art.-14-Abs.-2-Antrag getrennt nach `Art. 13 Abs. 4`
     (Kohäsionspolitik/JTF ohne gesondertes Art.-1-Erfordernis) und `Art. 13 Abs. 5` (Unionsfonds
     unter dem Erfordernis eines Beitrags zu den Zielen des Art. 1 Abs. 1), mitgliedstaatliches
     Energiemix-Veto (`Art. 13 Abs. 6` i. V. m. `Art. 4 Abs. 2`), Anerkennungsverfahren (`Art. 14
     Abs. 3–6`: `1 Monat`, Nachfrist max. `30 Tage`, Kommissionsprüfung binnen `20 Arbeitstagen`
     unbeschadet der MS-Entscheidung).
   * Vorrangiger Status und **zulässige Einstufung** als Vorhaben von übergeordnetem öffentlichem
     Interesse (`Art. 15 Abs. 3`, `Art. 18 Abs. 4`: „**können** … angesehen werden“) unter dem
     strengen Vorbehalt der Erfüllung aller Bedingungen der Wasserrahmen-, Vogelschutz-, FFH- und
     Naturwiederherstellungs-Rechtsakte.

Nicht modelliert:
* Nationales Bau-, Immissionsschutz-, Berg- und Raumordnungsrecht sowie mitgliedstaatliche kürzere
  Genehmigungsfristen (`Art. 9 Abs. 13`) oder nationale Dringlichkeits- und Mediationsverfahren
  (`Art. 15 Abs. 4`), die jeweils als offene Parameter oder durch `.offen` abgebildet werden.
* Die fachliche Detailbewertung „erheblicher“ Kapazitäten und „neuartiger“ Anlagen nach dem
  Durchführungsbeschluss (EU) 2025/1100 (`Art. 13 Abs. 2`), die im Modell über explizite
  `Option Bool`-Eingaben offengehalten wird.
* Die zeitlichen Ausübungsvoraussetzungen der Fristverlängerungen nach `Art. 9 Abs. 7` („innerhalb
  von sechs Monaten nach Beginn des Genehmigungsverfahrens“) und `Art. 9 Abs. 6` („vor ihrem Ablauf“).
-/

namespace EuLawLean.NZIA

open EuLawLean

/-! ## Rechtsakt-Metadaten, Datumsarithmetik und dreiwertige Kleene-Logik -/

def nziaVO : Rechtsakt where
  celex := "02024R1735-20250817"
  kurz := "NZIA (VO (EU) 2024/1735)"
  titel := "Verordnung (EU) 2024/1735 zur Schaffung eines Rahmens für Maßnahmen zur Stärkung des europäischen Ökosystems der Fertigung von Netto-Null-Technologien"
  fassung := "konsolidierte Fassung vom 17. 8. 2025 (inkl. DelVO (EU) 2025/1463 und Berichtigungen)"

def nziaVO_erstfassung : Rechtsakt where
  celex := "32024R1735"
  kurz := "NZIA-Erstfassung (ABl. 2024)"
  titel := "Verordnung (EU) 2024/1735 (ABl. L, 2024/1735, 28.6.2024)"
  fassung := "Amtsblatt-Erstfassung vom 13. 6. 2024"

/-- Kalenderdatum im Format `YYYYMMDD` (z. B. `20240629` für den 29. Juni 2024). -/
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

/-- Informationsordnung auf `Option Bool`: `none` enthält weniger Information als `some b`. -/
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
    | some y =>
      cases h
      cases x <;> trivial

theorem optionBoolNichtZuErgebnis_monoton {a b : Option Bool} (h : optionBoolInfoLe a b) :
    ergebnisInfoLe (optionBoolNichtZuErgebnis a) (optionBoolNichtZuErgebnis b) := by
  cases a with
  | none => trivial
  | some x =>
    cases b with
    | none => exact False.elim h
    | some y =>
      cases h
      cases x <;> trivial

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

/-! ## Zentrale Stichtage Kapitel I–II und IX -/

/-- Art. 49 Abs. 1–2: Inkrafttreten und allgemeiner Geltungsbeginn (`29. Juni 2024`). -/
def stichtagInkrafttretenUndGeltung : DatumZahl := 20240629

/-- Art. 6 Abs. 1: Frist zur Einrichtung/Benennung der zentralen Kontaktstellen (`30. Dezember 2024`). -/
def stichtagZentraleKontaktstellen : DatumZahl := 20241230

/-- Art. 13 Abs. 2: Frist für Kommissions-Leitlinien zu Auswahlkriterien strategischer Projekte (`1. März 2025`). -/
def stichtagLeitlinienArt13 : DatumZahl := 20250301

/-- Art. 46 Abs. 7: Frist für den delegierten Rechtsakt zur Änderung des Anhangs (`30. März 2025`). -/
def stichtagAnhangDelegierterAkt : DatumZahl := 20250330

/-- Art. 42 Abs. 3: Erster mitgliedstaatlicher Überwachungsbericht (`15. März 2027`). -/
def stichtagUeberwachungsbericht : DatumZahl := 20270315

/-- Art. 46 Abs. 1: Erste Gesamtbewertung der Verordnung durch die Kommission (`30. Juni 2028`). -/
def stichtagGesamtbewertungArt46 : DatumZahl := 20280630

/-! ## Wörtliche Primärtext-Zitate (`02024R1735-20250817` & `32024R1735`) -/

def zitat_art1_1 : Zitat := zitat "02024R1735-20250817" "Art. 1 Abs. 1"
  "Das allgemeine Ziel dieser Verordnung besteht darin, das Funktionieren des Binnenmarkts zu \
  verbessern, indem ein Rahmen geschaffen wird mit dem Ziel, den Zugang der Union zu einer \
  sicheren und nachhaltigen Versorgung mit Netto-Null-Technologien sicherzustellen"

def zitat_art2_1 : Zitat := zitat "02024R1735-20250817" "Art. 2 Abs. 1"
  "Diese Verordnung gilt für Netto-Null-Technologien, mit Ausnahme der Artikel 33 und 34 dieser \
  Verordnung, die für innovative Netto-Null-Technologien und andere innovative Technologien \
  gelten. Kritische Rohstoffe, die in den Anwendungsbereich der Verordnung (EU) 2024/1252 fallen, \
  sind vom Anwendungsbereich dieser Verordnung ausgenommen."

def zitat_art2_2 : Zitat := zitat "02024R1735-20250817" "Art. 2 Abs. 2"
  "Bei integrierten Herstellungsanlagen, die die Herstellung von Materialien abdecken, die in den \
  Anwendungsbereich sowohl der Verordnung (EU) 2024/1252 als auch der vorliegenden Verordnung \
  fallen, ist das Endprodukt der Anlagen ausschlaggebend dafür, welche Verordnung anzuwenden ist."

def zitat_art2_3 : Zitat := zitat "02024R1735-20250817" "Art. 2 Abs. 3"
  "Mit Ausnahme der Artikel 5, 25, 26 und 28 gilt diese Verordnung für Projekte zur \
  Dekarbonisierung energieintensiver Industrien, die Teil der Lieferkette einer \
  Netto-Null-Technologie sind"

def zitat_art3_11_de_richtlinie : Zitat := zitat "02024R1735-20250817" "Art. 3 Nr. 11"
  "mit Ausnahme kritischer Rohstoffe im Sinne des Artikels 4 der Richtlinie (EU) 2024/1252;"

def zitat_art4_1_a_e : Zitat := zitat "02024R1735-20250817" "Art. 4 Abs. 1"
  "Bei den Netto-Null-Technologien, die in den Anwendungsbereich dieser Verordnung fallen, \
  handelt es sich um"

def zitat_art4_2 : Zitat := zitat "02024R1735-20250817" "Art. 4 Abs. 2"
  "Absatz 1 berührt nicht das Recht eines Mitgliedstaats, seine Wahl zwischen verschiedenen \
  Energiequellen und die allgemeine Struktur seiner Energieversorgung zu bestimmen."

def zitat_art5_1_a : Zitat := zitat "02024R1735-20250817" "Art. 5 Abs. 1 Buchst. a"
  "einem Richtwert von mindestens 40 % des jährlichen Bedarfs der Union in Bezug auf die \
  entsprechenden Technologien, die zur Verwirklichung der Klima- und Energieziele der Union für \
  2030 erforderlich sind;"

def zitat_art5_1_b : Zitat := zitat "02024R1735-20250817" "Art. 5 Abs. 1 Buchst. b"
  "einem höheren Unionsanteil für die entsprechenden Technologien, um auf der Grundlage einer \
  Überwachung gemäß Artikel 42 bis zum Jahr 2040 15 % der Weltproduktion zu erreichen, es sei \
  denn, die höhere Fertigungskapazität der Union würde den Bedarf der Union in Bezug auf die \
  entsprechenden Technologien, die zur Verwirklichung der Klima- und Energieziele der Union für \
  2040 erforderlich sind, deutlich übersteigen."

def zitat_art6_1 : Zitat := zitat "02024R1735-20250817" "Art. 6 Abs. 1"
  "Die Mitgliedstaaten nehmen bis zum 30. Dezember 2024 die Einrichtung oder Benennung einer oder \
  mehrerer Behörden als zentrale Kontaktstellen auf der einschlägigen Verwaltungsebene vor."

def zitat_art9_1_a : Zitat := zitat "02024R1735-20250817" "Art. 9 Abs. 1 Buchst. a"
  "zwölf Monate für den Bau oder die Ausweitung von Projekten zur Fertigung von \
  Netto-Null-Technologien mit einer jährlichen Fertigungskapazität von weniger als 1 GW;"

def zitat_art9_1_b : Zitat := zitat "02024R1735-20250817" "Art. 9 Abs. 1 Buchst. b"
  "achtzehn Monate für den Bau oder die Ausweitung von Projekten zur Fertigung von \
  Netto-Null-Technologien mit einer jährlichen Fertigungskapazität von 1 GW oder mehr."

def zitat_art9_2 : Zitat := zitat "02024R1735-20250817" "Art. 9 Abs. 2"
  "Das Genehmigungsverfahren für Projekte zur Fertigung von Netto-Null-Technologien, bei denen die \
  jährliche Fertigungskapazität nicht in GW gemessen wird, darf eine Frist von achtzehn Monaten \
  nicht überschreiten."

def zitat_art9_5 : Zitat := zitat "02024R1735-20250817" "Art. 9 Abs. 5"
  "Der Zeitraum zwischen der Fälligkeit der zusätzlichen Informationen und der Vorlage dieser \
  Informationen wird nicht auf die Dauer des Genehmigungsverfahrens gemäß den Absätzen 1 und 2 \
  dieses Artikels angerechnet."

def zitat_art9_6 : Zitat := zitat "02024R1735-20250817" "Art. 9 Abs. 6"
  "kann ein Mitgliedstaat die in den Absätzen 1, 2 und 7 des vorliegenden Artikels und in Artikel \
  16 Absätze 1 und 2 genannten Fristen im Einzelfall vor ihrem Ablauf einmalig um höchstens drei \
  Monate verlängern."

def zitat_art9_7 : Zitat := zitat "02024R1735-20250817" "Art. 9 Abs. 7"
  "so kann er die in den Absätzen 1 und 2 des vorliegenden Artikels und in Artikel 16 Absätze 1 und \
  2 genannten Fristen innerhalb von sechs Monaten nach Beginn des Genehmigungsverfahrens um sechs \
  Monate verlängern."

def zitat_art9_8 : Zitat := zitat "02024R1735-20250817" "Art. 9 Abs. 8"
  "Bei Anwendung der Absätze 6 und 7 unterrichtet die zentrale Kontaktstelle den Projektträger \
  schriftlich über die Gründe für die Verlängerung und das Datum, an dem die umfassende \
  Entscheidung zu erwarten ist."

def zitat_art9_9_de_richtlinie : Zitat := zitat "02024R1735-20250817" "Art. 9 Abs. 9"
  "Die in Artikel 6 Absatz 1 dieser Richtlinie genannte zentrale Kontaktstelle teilt dem \
  Projektträger das Datum mit, zu dem der Bericht über die Umweltverträglichkeitsprüfung gemäß \
  Artikel 5 Absatz 1 der Richtlinie 2011/92/EU fällig ist"

def zitat_art9_10 : Zitat := zitat "02024R1735-20250817" "Art. 9 Abs. 10"
  "Spätestens 45 Tage nach Eingang eines Genehmigungsantrags bestätigt die betreffende zentrale \
  Kontaktstelle, dass der Antrag vollständig ist"

def zitat_art9_12 : Zitat := zitat "02024R1735-20250817" "Art. 9 Abs. 12"
  "Die in dem vorliegenden Artikel und in Artikel 16 vorgesehenen Fristen berühren weder die aus \
  dem Unionsrecht und dem Völkerrecht resultierenden Verpflichtungen noch die \
  Rechtsbehelfsverfahren vor Verwaltungsbehörden und die für ein Verfahren vor einem Gericht \
  vorgesehenen Rechtsbehelfe."

def zitat_art10_3 : Zitat := zitat "02024R1735-20250817" "Art. 10 Abs. 3"
  "Die Mitgliedstaaten stellen sicher, dass die zuständigen Behörden innerhalb von 90 Tagen nach \
  Eingang aller gemäß den Artikeln 5, 6 und 7 der Richtlinie 2011/92/EU über die \
  Umweltverträglichkeitsprüfung erforderlichen Informationen"

def zitat_art10_4 : Zitat := zitat "02024R1735-20250817" "Art. 10 Abs. 4"
  "können die Mitgliedstaaten die in Absatz 3 genannte Frist im Einzelfall vor ihrem Ablauf um \
  höchstens 20 Tage verlängern."

def zitat_art10_5 : Zitat := zitat "02024R1735-20250817" "Art. 10 Abs. 5"
  "beträgt höchstens 85 Tage und im Einklang mit Artikel 6 Absatz 7 jener Richtlinie mindestens \
  30 Tage. In Fällen, für die Artikel 6 Absatz 4 Unterabsatz 2 jener Richtlinie gilt, kann dieser \
  Zeitraum im Einzelfall auf höchstens 90 Tage verlängert werden."

def zitat_art12_2_verweis : Zitat := zitat "02024R1735-20250817" "Art. 12 Abs. 2"
  "Alle gemäß diesem Abschnitt und den Artikeln 8, 15, 16 und 28 getroffen Entscheidungen werden \
  der Öffentlichkeit auf leicht verständliche Weise zugänglich gemacht"

def zitat_art13_1_a_i : Zitat := zitat "02024R1735-20250817" "Art. 13 Abs. 1 Buchst. a Ziff. i"
  "für eine Netto-Null-Technologie, bei der die Union zu mehr als 50 % von Einfuhren aus \
  Drittlandländern abhängig ist, zusätzliche Fertigungskapazitäten in der Union geschaffen werden"

def zitat_art13_3 : Zitat := zitat "02024R1735-20250817" "Art. 13 Abs. 3"
  "Als strategische Projekte für Netto-Null-Technologien erkennen die Mitgliedstaaten Projekte zur \
  CO2-Speicherung an, die alle folgenden Kriterien erfüllen:"

def zitat_art13_6 : Zitat := zitat "02024R1735-20250817" "Art. 13 Abs. 6"
  "Trägt ein strategisches Projekt für Netto-Null-Technologien zu einer Wertschöpfungskette für \
  eine Technologie bei, die ein Mitgliedstaat nicht als Teil der allgemeinen Struktur seiner \
  Energieversorgung akzeptiert, so kann dieser Mitgliedstaat die Anerkennung als strategisches \
  Projekt verweigern."

def zitat_art14_3_de_absaetze : Zitat := zitat "02024R1735-20250817" "Art. 14 Abs. 3"
  "Die sich aus diesem Verfahren ergebende Entscheidung ist zu begründen und dem Projektträger und \
  der in den Absätzen 38 und 39 genannten Plattform mitzuteilen."

def zitat_art14_4 : Zitat := zitat "02024R1735-20250817" "Art. 14 Abs. 4"
  "Ergeht innerhalb des in Absatz 3 genannten Zeitrahmens keine Entscheidung, kann der \
  Projektträger den Mitgliedstaat benachrichtigen und ihn unverzüglich auffordern, dem \
  Projektträger eine aktualisierte Frist von höchstens 30 Tagen nach Ablauf der ursprünglichen \
  Frist zu gewähren."

def zitat_art14_5_pruefung : Zitat := zitat "02024R1735-20250817" "Art. 14 Abs. 5"
  "Lehnt ein Mitgliedstaat den Antrag ab, so hat der Antragsteller das Recht, den Antrag der \
  Kommission vorzulegen, die den Antrag innerhalb von 20 Arbeitstagen prüft. Die Prüfung der \
  Kommission erfolgt unbeschadet der Entscheidung des Mitgliedstaats."

def zitat_art15_3 : Zitat := zitat "02024R1735-20250817" "Art. 15 Abs. 3"
  "werden strategische Projekte für Netto-Null-Technologien in der Union als Vorhaben von \
  öffentlichem Interesse betrachtet und können als Vorhaben mit übergeordnetem öffentlichen \
  Interesse und als der öffentlichen Gesundheit und Sicherheit dienend angesehen werden, sofern \
  alle in diesen Rechtsakten festgelegten Bedingungen erfüllt sind."

def zitat_art16_1_a : Zitat := zitat "02024R1735-20250817" "Art. 16 Abs. 1 Buchst. a"
  "neun Monate für den Bau oder die Ausweitung von strategischen Projekten für \
  Netto-Null-Technologien mit einer jährlichen Fertigungskapazität von weniger als 1 GW;"

def zitat_art16_1_c : Zitat := zitat "02024R1735-20250817" "Art. 16 Abs. 1 Buchst. c"
  "achtzehn Monate für alle erforderlichen Genehmigungen für den Betrieb einer Speicherstätte \
  gemäß der Richtlinie 2009/31/EG."

def zitat_art16_3 : Zitat := zitat "02024R1735-20250817" "Art. 16 Abs. 3"
  "Ist gemäß der Richtlinie 2011/92/EU eine Umweltverträglichkeitsprüfung erforderlich, so wird \
  der in Artikel 1 Absatz 2 Buchstabe g Ziffer i jener Richtlinie genannte Prüfungsschritt nicht \
  auf die Dauer des Genehmigungsverfahrens gemäß den Absätzen 1 und 2 dieses Artikels angerechnet."

def zitat_art18_4 : Zitat := zitat "02024R1735-20250817" "Art. 18 Abs. 4"
  "werden Projekte zur Fertigung von Netto-Null-Technologien in Tälern in der Union als Vorhaben \
  von öffentlichem Interesse betrachtet und können als Vorhaben mit übergeordnetem öffentlichen \
  Interesse und als der öffentlichen Gesundheit und Sicherheit dienend angesehen werden, sofern \
  alle in diesen Rechtsakten festgelegten Bedingungen erfüllt sind."

def zitat_art46_7_de_anhang_x : Zitat := zitat "02024R1735-20250817" "Art. 46 Abs. 7"
  "Dieser delegierte Rechtsakt — sowie jeder künftige delegierte Rechtsakt zur Änderung des \
  Anhangs X — stützt sich auf eine umfassende Bewertung"

def zitat_art49_2 : Zitat := zitat "02024R1735-20250817" "Art. 49 Abs. 2"
  "Sie gilt ab dem 29. Juni 2024."

/-! ## Art. 4: Katalog der 19 Netto-Null-Technologien -/

/-- Alle 19 Kategorien von Netto-Null-Technologien nach **Art. 4 Abs. 1 Buchst. a bis s**. -/
inductive NettoNullTechnologieArt4 where
  /-- a) Solartechnologien (photovoltaisch, thermoelektrisch, thermisch). -/
  | solar
  /-- b) Technologien für Onshore-Windkraft und erneuerbare Offshore-Energie. -/
  | windUndOffshoreEE
  /-- c) Batterie- und Energiespeichertechnologien. -/
  | batterienUndEnergiespeicher
  /-- d) Wärmepumpen und Technologien für geothermische Energie. -/
  | waermepumpenUndGeothermie
  /-- e) Wasserstofftechnologien (einschließlich Elektrolyseure und Brennstoffzellen). -/
  | wasserstoff
  /-- f) Technologien für nachhaltiges Biogas und Biomethan. -/
  | biogasUndBiomethan
  /-- g) Technologien zur Abscheidung und Speicherung von CO2 (CCS). -/
  | co2AbscheidungUndSpeicherung
  /-- h) Stromnetztechnologien (einschl. elektr. Ladetechnologien und Netzdigitalisierung). -/
  | stromnetze
  /-- i) Technologien für Kernspaltungsenergie (einschl. Kernbrennstoffkreislauf). -/
  | kernspaltung
  /-- j) Technologien für nachhaltige alternative Kraftstoffe. -/
  | nachhaltigeAlternativeKraftstoffe
  /-- k) Wasserkrafttechnologien. -/
  | wasserkraft
  /-- l) Technologien für erneuerbare Energie, die nicht unter a–k fallen. -/
  | sonstigeErneuerbareEnergie
  /-- m) Energiesystembezogene Energieeffizienztechnologien (einschl. Wärmenetze). -/
  | energieeffizienzSystem
  /-- n) Technologien für erneuerbare Kraftstoffe nicht biogenen Ursprungs (RFNBO). -/
  | erneuerbareKraftstoffeNichtBiogen
  /-- o) Biotechnologische Klimaschutz- und Energielösungen. -/
  | biotechnologieKlimaEnergie
  /-- p) Transformative industrielle Technologien für die Dekarbonisierung. -/
  | transformativeIndustrieDekarbonisierung
  /-- q) Technologien zum Transport und zur Nutzung von CO2 (CCU/Transport). -/
  | co2TransportUndNutzung
  /-- r) Windantriebs- und Elektroantriebstechnologien für den Verkehr. -/
  | windUndElektroantriebVerkehr
  /-- s) Nukleartechnologien, die nicht unter i fallen (z. B. Kernfusion). -/
  | sonstigeNukleartechnologie
deriving DecidableEq, Repr

namespace NettoNullTechnologieArt4

def alle : List NettoNullTechnologieArt4 :=
  [ solar, windUndOffshoreEE, batterienUndEnergiespeicher, waermepumpenUndGeothermie,
    wasserstoff, biogasUndBiomethan, co2AbscheidungUndSpeicherung, stromnetze,
    kernspaltung, nachhaltigeAlternativeKraftstoffe, wasserkraft,
    sonstigeErneuerbareEnergie, energieeffizienzSystem, erneuerbareKraftstoffeNichtBiogen,
    biotechnologieKlimaEnergie, transformativeIndustrieDekarbonisierung,
    co2TransportUndNutzung, windUndElektroantriebVerkehr, sonstigeNukleartechnologie ]

theorem alle_laenge : alle.length = 19 := rfl

theorem alle_nodup : alle.Nodup := by decide

theorem mem_alle (t : NettoNullTechnologieArt4) : t ∈ alle := by
  cases t <;> decide

/-- **Art. 25 Abs. 1 & 7:** Fällt die Technologie unter den Vergabekatalog `Art. 4 Abs. 1 Buchst. a bis k`
    (11 Technologien, einschließlich `k` Wasserkraft)? -/
def inArt25VergabeKatalog : NettoNullTechnologieArt4 → Bool
  | .solar | .windUndOffshoreEE | .batterienUndEnergiespeicher | .waermepumpenUndGeothermie
  | .wasserstoff | .biogasUndBiomethan | .co2AbscheidungUndSpeicherung | .stromnetze
  | .kernspaltung | .nachhaltigeAlternativeKraftstoffe | .wasserkraft => true
  | _ => false

/-- **Art. 26 Abs. 1:** Fällt die Technologie in den Buchstabenbereich `Art. 4 Abs. 1 Buchst. a bis j`
    für Auktionen erneuerbarer Energien?
    Beachte die textliche Bereichsasymmetrie: `Art. 26 Abs. 1` schneidet bei **Buchst. j** ab und
    schließt damit sowohl **Buchst. k (Wasserkrafttechnologien)** als auch **Buchst. l (sonstige
    Technologien für erneuerbare Energie, z. B. Biomasse, Deponie- und Klärgas)** vom
    Auktionsregime aus (obwohl beide Technologien für erneuerbare Energien sind und Wasserkraft in
    Art. 25 Abs. 1 erfasst ist!). Zudem muss die Technologie nach Art. 26 Abs. 1 eine Technologie
    für erneuerbare Energien sein (z. B. kein CCS `g`, keine Kernspaltung `i`). -/
def inArt26AuktionsBereichBuchstABisJ : NettoNullTechnologieArt4 → Bool
  | .solar | .windUndOffshoreEE | .batterienUndEnergiespeicher | .waermepumpenUndGeothermie
  | .wasserstoff | .biogasUndBiomethan | .co2AbscheidungUndSpeicherung | .stromnetze
  | .kernspaltung | .nachhaltigeAlternativeKraftstoffe => true
  | _ => false

/-- Technologien innerhalb `Art. 4 Abs. 1 Buchst. a–j`, die nach `DVO (EU) 2025/1176` Fn. 2
    typischerweise als Technologien für erneuerbare Energien i. S. d. `Art. 26 Abs. 1` gelten
    (Wasserstoff/Brennstoffzellen nur, sofern zur Erzeugung erneuerbarer Energie genutzt;
    Batterien/Stromnetze/CCS/Kernspaltung sind keine Erzeugungstechnologien für EE). -/
def istErneuerbareEnergieTechnologieArt26 : NettoNullTechnologieArt4 → Option Bool
  | .solar | .windUndOffshoreEE | .waermepumpenUndGeothermie | .biogasUndBiomethan => some true
  | .wasserstoff | .nachhaltigeAlternativeKraftstoffe => none
  | _ => some false

theorem art25_katalog_anzahl : (alle.filter inArt25VergabeKatalog).length = 11 := by decide

theorem art26_bereich_anzahl : (alle.filter inArt26AuktionsBereichBuchstABisJ).length = 10 := by decide

theorem wasserkraft_in_art25_aber_nicht_in_art26 :
    inArt25VergabeKatalog .wasserkraft = true ∧
    inArt26AuktionsBereichBuchstABisJ .wasserkraft = false ∧
    inArt26AuktionsBereichBuchstABisJ .sonstigeErneuerbareEnergie = false := by
  decide

end NettoNullTechnologieArt4

/-! ## Art. 2: Sachlicher Anwendungsbereich und Abgrenzung zur CRMA (VO (EU) 2024/1252) -/

/-- Sachverhaltskonstellation nach **Art. 2 Abs. 1–3** und **Art. 3 Nr. 1, 10–13, 17**. -/
inductive GegenstandArt2 where
  /-- Art. 2 Abs. 1 Satz 1 i. V. m. Art. 3 Nr. 1 & Art. 4: Endprodukt, in erster Linie verwendetes
      spezifisches Bauteil oder spezielle Maschine einer Netto-Null-Technologie. -/
  | nettoNullTechnologie (tech : NettoNullTechnologieArt4)
  /-- Art. 2 Abs. 1 Satz 2: Kritischer Rohstoff im Anwendungsbereich der VO (EU) 2024/1252 (CRMA). -/
  | kritischerRohstoffCrma
  /-- Art. 2 Abs. 2: Integrierte Herstellungsanlage, die Materialien aus CRMA und NZIA abdeckt
      (`endproduktIstNettoNull = some true` → NZIA; `some false` → CRMA; `none` → `.offen`). -/
  | integrierteAnlageCrmaUndNzia (endproduktIstNettoNull : Option Bool)
  /-- Art. 2 Abs. 3: Projekt zur Dekarbonisierung energieintensiver Industrien (Stahl, Aluminium,
      Zement, Chemikalien, Düngemittel usw.) in der Lieferkette einer Netto-Null-Technologie. -/
  | dekarbonisierungEnergieintensiv
  /-- Art. 2 Abs. 1 Satz 1 Halbsatz 2: Andere innovative Technologie i. S. d. Art. 3 Nr. 13
      (fällt **nur** unter Art. 33 und 34, Reallabore!). -/
  | andereInnovativeTechnologieArt3Nr13
  /-- Sonstiges Produkt / Projekt außerhalb von Art. 2. -/
  | sonstiges
deriving DecidableEq, Repr

/-- Welcher Rechtsbereich der NZIA wird geprüft (wichtig für Art. 2 Abs. 1 & 3)? -/
inductive NziaRegelungsBereich where
  /-- Allgemeine Maßnahmen (Kap. II Abschn. II–III, Genehmigungen, strategische Projekte, Täler). -/
  | allgemeinGenehmigungUndStrategisch
  /-- Art. 5 (Richtwerte) oder Kapitel IV (Art. 25, 26, 28 — Vergabe, Auktionen, Kaufanreize). -/
  | richtwerteUndMarktzugangArt5_25_26_28
  /-- Art. 33 und 34 (Reallabore für Netto-Null-Technologien und KMU-Zugang). -/
  | reallaboreArt33_34
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des Anwendungsbereichs nach **Art. 2** und **Art. 49 Abs. 2**. -/
structure GeltungsLageArt2 where
  datum : DatumZahl
  gegenstand : GegenstandArt2
  bereich : NziaRegelungsBereich
  /-- Bei `dekarbonisierungEnergieintensiv`: Ist das Projekt Teil der Lieferkette einer
      Netto-Null-Technologie und senkt es CO2e-Emissionsraten erheblich und dauerhaft (Art. 2 Abs. 3)? -/
  inLieferketteMitErheblicherSenkung : Option Bool := none
deriving DecidableEq, Repr

def geltungsLageArt2InfoLe (a b : GeltungsLageArt2) : Prop :=
  a.datum = b.datum ∧
  a.bereich = b.bereich ∧
  optionBoolInfoLe a.inLieferketteMitErheblicherSenkung b.inLieferketteMitErheblicherSenkung ∧
  match a.gegenstand, b.gegenstand with
  | .integrierteAnlageCrmaUndNzia o₁, .integrierteAnlageCrmaUndNzia o₂ => optionBoolInfoLe o₁ o₂
  | g₁, g₂ => g₁ = g₂

/-- Prüft die sachliche und zeitliche Anwendbarkeit der NZIA nach **Art. 2 Abs. 1–3** und
    **Art. 49 Abs. 2**. -/
def nziaAnwendbarArt2 (g : GeltungsLageArt2) : Ergebnis :=
  if g.datum < stichtagInkrafttretenUndGeltung then
    .nein
  else
    match g.gegenstand with
    | .nettoNullTechnologie _ => .ja
    | .kritischerRohstoffCrma => .nein
    | .integrierteAnlageCrmaUndNzia endIstNzia => optionBoolZuErgebnis endIstNzia
    | .dekarbonisierungEnergieintensiv =>
      match g.bereich with
      | .richtwerteUndMarktzugangArt5_25_26_28 => .nein
      | .allgemeinGenehmigungUndStrategisch | .reallaboreArt33_34 =>
        optionBoolZuErgebnis g.inLieferketteMitErheblicherSenkung
    | .andereInnovativeTechnologieArt3Nr13 =>
      match g.bereich with
      | .reallaboreArt33_34 => .ja
      | .allgemeinGenehmigungUndStrategisch | .richtwerteUndMarktzugangArt5_25_26_28 => .nein
    | .sonstiges => .nein

theorem nziaAnwendbarArt2_monoton {a b : GeltungsLageArt2} (h : geltungsLageArt2InfoLe a b) :
    ergebnisInfoLe (nziaAnwendbarArt2 a) (nziaAnwendbarArt2 b) := by
  rcases h with ⟨hd, hb, hs, hg⟩
  unfold nziaAnwendbarArt2
  rw [hd, hb]
  split
  · exact ergebnisInfoLe_refl _
  · cases ha : a.gegenstand <;> cases hbg : b.gegenstand <;> simp_all
    · exact ergebnisInfoLe_refl _
    · exact ergebnisInfoLe_refl _
    · exact optionBoolZuErgebnis_monoton hg
    · cases b.bereich <;> simp [ergebnisInfoLe]
      · exact optionBoolZuErgebnis_monoton hs
      · exact optionBoolZuErgebnis_monoton hs
    · cases b.bereich <;> exact ergebnisInfoLe_refl _
    · exact ergebnisInfoLe_refl _

theorem geltung_stichtag_grenzen :
    nziaAnwendbarArt2
      { datum := 20240628, gegenstand := .nettoNullTechnologie .solar,
        bereich := .allgemeinGenehmigungUndStrategisch } = .nein ∧
    nziaAnwendbarArt2
      { datum := 20240629, gegenstand := .nettoNullTechnologie .solar,
        bereich := .allgemeinGenehmigungUndStrategisch } = .ja ∧
    nziaAnwendbarArt2
      { datum := 20240630, gegenstand := .nettoNullTechnologie .solar,
        bereich := .allgemeinGenehmigungUndStrategisch } = .ja := by
  decide

theorem art2_abgrenzungen_beispiele :
    nziaAnwendbarArt2
      { datum := 20250101, gegenstand := .kritischerRohstoffCrma,
        bereich := .allgemeinGenehmigungUndStrategisch } = .nein ∧
    nziaAnwendbarArt2
      { datum := 20250101, gegenstand := .integrierteAnlageCrmaUndNzia none,
        bereich := .allgemeinGenehmigungUndStrategisch } = .offen ∧
    nziaAnwendbarArt2
      { datum := 20250101, gegenstand := .integrierteAnlageCrmaUndNzia (some true),
        bereich := .allgemeinGenehmigungUndStrategisch } = .ja ∧
    nziaAnwendbarArt2
      { datum := 20250101, gegenstand := .dekarbonisierungEnergieintensiv,
        bereich := .richtwerteUndMarktzugangArt5_25_26_28,
        inLieferketteMitErheblicherSenkung := some true } = .nein ∧
    nziaAnwendbarArt2
      { datum := 20250101, gegenstand := .dekarbonisierungEnergieintensiv,
        bereich := .allgemeinGenehmigungUndStrategisch,
        inLieferketteMitErheblicherSenkung := some true } = .ja ∧
    nziaAnwendbarArt2
      { datum := 20250101, gegenstand := .andereInnovativeTechnologieArt3Nr13,
        bereich := .reallaboreArt33_34 } = .ja ∧
    nziaAnwendbarArt2
      { datum := 20250101, gegenstand := .andereInnovativeTechnologieArt3Nr13,
        bereich := .allgemeinGenehmigungUndStrategisch } = .nein := by
  decide

/-! ## Art. 5: Richtwerte für die Fertigungskapazität der Union (2030 & 2040) -/

/-- Art. 5 Abs. 1 Buchst. a: Mindestens `40 %` des jährlichen Unionsbedarfs bis 2030. -/
def richtwert2030Prozent : Nat := 40

/-- Art. 5 Abs. 1 Buchst. b: Mindestens `15 %` der Weltproduktion bis 2040. -/
def richtwert2040WeltanteilProzent : Nat := 15

/-- Prüft den 2030-Richtwert nach **Art. 5 Abs. 1 Buchst. a** (`anteilAmUnionsbedarfProzent ≥ 40`). -/
def richtwert2030Erreicht (anteilAmUnionsbedarfProzent : Nat) : Bool :=
  anteilAmUnionsbedarfProzent ≥ richtwert2030Prozent

/-- Prüft den 2040-Richtwert nach **Art. 5 Abs. 1 Buchst. b** (`weltanteilProzent ≥ 15`),
    unter Berücksichtigung des ausdrücklichen Überkapazitäts-Vorbehalts („es sei denn, die höhere
    Fertigungskapazität der Union würde den Bedarf der Union … deutlich übersteigen“). -/
def richtwert2040Erfuellt
    (weltanteilProzent : Nat)
    (uebersteigtUnionsbedarf2040Deutlich : Option Bool := none) : Ergebnis :=
  if weltanteilProzent ≥ richtwert2040WeltanteilProzent then
    .ja
  else
    optionBoolZuErgebnis uebersteigtUnionsbedarf2040Deutlich

theorem richtwert2040Erfuellt_monoton (w : Nat) {a b : Option Bool} (h : optionBoolInfoLe a b) :
    ergebnisInfoLe (richtwert2040Erfuellt w a) (richtwert2040Erfuellt w b) := by
  unfold richtwert2040Erfuellt
  split
  · exact ergebnisInfoLe_refl _
  · exact optionBoolZuErgebnis_monoton h

theorem richtwerte_art5_beidseitige_grenzen :
    richtwert2030Erreicht 39 = false ∧
    richtwert2030Erreicht 40 = true ∧
    richtwert2030Erreicht 41 = true ∧
    richtwert2040Erfuellt 14 (some false) = .nein ∧
    richtwert2040Erfuellt 14 none = .offen ∧
    richtwert2040Erfuellt 14 (some true) = .ja ∧
    richtwert2040Erfuellt 15 (some false) = .ja ∧
    richtwert2040Erfuellt 16 (some false) = .ja := by
  decide

/-! ## Art. 6–12 & Art. 16: Genehmigungsverfahren, Fristen, Verlängerungen und UVP-Stillstand -/

/-- Kapazitätsschwelle für die Genehmigungsfristen in **Art. 9 Abs. 1** und **Art. 16 Abs. 1**:
    `1 GW = 1 000 MW` (exakt ganzzahlig in MW modelliert). -/
def kapazitaetsSchwelleMW : Nat := 1000

/-- Art. 9 Abs. 10: Erstfrist der zentralen Kontaktstelle für die Vollständigkeitsbestätigung (`45 Tage`). -/
def fristVollstaendigkeitErstTage : Nat := 45

/-- Art. 9 Abs. 10: Frist für die zweite (und letzte) Nachforderung fehlender Angaben (`30 Tage`). -/
def fristVollstaendigkeitZweitTage : Nat := 30

/-- Art. 9 Abs. 11: Frist zur Erstellung und Veröffentlichung des detaillierten Zeitplans (`2 Monate`). -/
def fristZeitplanMonate : Nat := 2

/-- Art. 10 Abs. 1: Frist für die UVP-Scoping-Stellungnahme (`45 Tage`). -/
def fristUvpScopingTage : Nat := 45

/-- Art. 10 Abs. 3: Frist für die begründete UVP-Schlussfolgerung (`90 Tage`). -/
def fristUvpSchlussfolgerungTage : Nat := 90

/-- Art. 10 Abs. 4: Maximale Ausnahmefristverlängerung der UVP-Schlussfolgerung (`20 Tage`). -/
def maxVerlaengerungUvpSchlussfolgerungTage : Nat := 20

/-- Art. 10 Abs. 5: Mindest- (`30 Tage`), Regelhöchst- (`85 Tage`) und Ausnahmehöchstdauer (`90 Tage`)
    der UVP-Öffentlichkeitskonsultation. -/
def minUvpKonsultationTage : Nat := 30
def maxUvpKonsultationRegelTage : Nat := 85
def maxUvpKonsultationAusnahmeTage : Nat := 90

/-- Art. 9 Abs. 6: Maximale einmalige Ausnahmefristverlängerung wegen Art/Komplexität/Standort/Umfang (`3 Monate`). -/
def maxVerlaengerungAusnahmeArt9Abs6Monate : Nat := 3

/-- Art. 9 Abs. 7: Fristverlängerung bei außergewöhnlichen Gesundheits- und Sicherheitsrisiken (`6 Monate`),
    auszuüben innerhalb der ersten `6 Monate` nach Verfahrensbeginn. -/
def verlaengerungRisikoArt9Abs7Monate : Nat := 6

/-- Projektkategorie für die Berechnung der Grund-Genehmigungsfrist nach **Art. 9 Abs. 1–2** und
    **Art. 16 Abs. 1–2**. -/
inductive GenehmigungsProjektArt where
  /-- Reguläres Fertigungsprojekt mit jährlicher Kapazität in MW (`< 1000 MW` → 12 Mon.; `≥ 1000 MW` → 18 Mon.). -/
  | fertigungRegulaerMW (kapazitaetMW : Nat)
  /-- Reguläres Fertigungsprojekt, dessen Kapazität nicht in GW gemessen wird (Art. 9 Abs. 2 → 18 Mon.). -/
  | fertigungRegulaerNichtInGW
  /-- Strategisches Fertigungsprojekt mit Kapazität in MW (`< 1000 MW` → 9 Mon.; `≥ 1000 MW` → 12 Mon.). -/
  | strategischFertigungMW (kapazitaetMW : Nat)
  /-- Strategisches Fertigungsprojekt nicht in GW gemessen (Art. 16 Abs. 2 → 12 Mon.). -/
  | strategischNichtInGW
  /-- Strategisches CO2-Speicherprojekt gemäß RL 2009/31/EG (Art. 16 Abs. 1 Buchst. c → 18 Mon.). -/
  | strategischCo2Speicherstaette
deriving DecidableEq, Repr

/-- Gesetzliche Grund-Höchstfrist des Genehmigungsverfahrens in Monaten nach **Art. 9 Abs. 1–2**
    und **Art. 16 Abs. 1–2** (vor Verlängerungen und UVP-Fristhemmungen). -/
def grundGenehmigungsfristMonate : GenehmigungsProjektArt → Nat
  | .fertigungRegulaerMW mw => if mw < kapazitaetsSchwelleMW then 12 else 18
  | .fertigungRegulaerNichtInGW => 18
  | .strategischFertigungMW mw => if mw < kapazitaetsSchwelleMW then 9 else 12
  | .strategischNichtInGW => 12
  | .strategischCo2Speicherstaette => 18

/-- Ist das Projekt ein strategisches Projekt i. S. d. **Art. 16**? -/
def GenehmigungsProjektArt.istStrategisch : GenehmigungsProjektArt → Bool
  | .fertigungRegulaerMW _ | .fertigungRegulaerNichtInGW => false
  | .strategischFertigungMW _ | .strategischNichtInGW | .strategischCo2Speicherstaette => true

/-- **Auslegungslesart zur UVP-Fristhemmung bei strategischen Projekten (`Art. 9 Abs. 5 & 9` vs. `Art. 16 Abs. 3`):**
    * `Art. 9 Abs. 4` (UVP-Berichtserstellung, Schritt i) wird in `Art. 16 Abs. 3` ausdrücklich für
      strategische Projekte wiederholt.
    * `Art. 9 Abs. 5` (Nachlieferung nach UVP-Konsultation) und `Art. 9 Abs. 9` (Zeitraum zwischen
      Fälligkeit und Vorlage des UVP-Berichts) nehmen nach ihrem Wortlaut jedoch ausschließlich auf
      `Absätze 1 und 2 dieses Artikels` Bezug — nicht auf `Art. 16 Abs. 1 und 2` (anders als
      `Art. 9 Abs. 6 und 7`, die `Art. 16 Abs. 1 und 2` ausdrücklich nennen!). -/
inductive LesartUvpStillstandStrategisch where
  /-- Wörtliche Lesart: Bei strategischen Projekten (Art. 16) hemmt nur Schritt i (`Art. 16 Abs. 3`),
      nicht aber `Art. 9 Abs. 5` und `Art. 9 Abs. 9`. -/
  | woertlichNurArt16Abs3
  /-- Systematisch-teleologische Lesart: Auch `Art. 9 Abs. 5` und `Art. 9 Abs. 9` gelten für
      strategische Projekte analog. -/
  | systematischAuchArt9Abs5Und9
deriving DecidableEq, Repr

/-- **Auslegungslesart zur schriftlichen Unterrichtungspflicht nach `Art. 9 Abs. 8`:**
    Nach `Art. 9 Abs. 8` unterrichtet die zentrale Kontaktstelle den Projektträger bei Anwendung
    der Absätze 6 und 7 schriftlich über die Gründe für die Verlängerung und das erwartete Datum.
    Ob diese Unterrichtung bloße Ordnungsvorschrift oder Wirksamkeitsvoraussetzung der
    Fristverlängerung ist, steht nicht ausdrücklich im Wortlaut. -/
inductive LesartArt9Abs8Begruendung where
  /-- Ordnungsvorschrift / reine Unterrichtungspflicht: Eine fehlende oder offene schriftliche
      Unterrichtung lässt die Wirksamkeit einer nach Abs. 6 oder Abs. 7 erteilten Verlängerung
      unberührt. -/
  | ordnungsvorschrift
  /-- Wirksamkeitsvoraussetzung: Eine Verlängerung nach Abs. 6 oder Abs. 7 wirkt nur bei
      schriftlicher Unterrichtung des Projektträgers nach Art. 9 Abs. 8 (bei `none` → `.offen`). -/
  | wirksamkeitsvoraussetzung
deriving DecidableEq, Repr

/-- Sachverhalt zur Fristberechnung im Genehmigungsverfahren (**Art. 9**, **Art. 10**, **Art. 16**). -/
structure GenehmigungsFristLage where
  projektArt : GenehmigungsProjektArt
  /-- Effektive Verfahrensdauer ab Vollständigkeitsbestätigung (`Art. 9 Abs. 10`) in Monaten
      (inkl. etwaiger UVP-Stillstandszeiten, die im Folgenden abgezogen werden). -/
  verstricheneMonateGesamt : Nat
  /-- Nicht anrechenbare Monate für UVP-Schritt i (`Art. 9 Abs. 4` bzw. `Art. 16 Abs. 3`). -/
  uvpSchrittIMonate : Nat := 0
  /-- Nicht anrechenbare Monate wegen Nachlieferung/Verspätung nach `Art. 9 Abs. 5 & 9`. -/
  uvpNachlieferungArt9Abs5Und9Monate : Nat := 0
  /-- Art. 9 Abs. 7: Hat der Mitgliedstaat wegen außergewöhnlicher Gesundheits- und
      Sicherheitsrisiken um 6 Monate verlängert? (Zeitliche Ausübungsfrist „innerhalb von sechs
      Monaten nach Beginn“ unter „Nicht modelliert“.) -/
  verlaengerungArt9Abs7Erteilt : Bool := false
  /-- Art. 9 Abs. 6: Verlängerung im Ausnahmefall in Monaten (zulässig: `0..3`; „vor ihrem Ablauf“
      unter „Nicht modelliert“). Eine das gesetzliche Maximum (`3 Monate`) überschreitende
      Abs.-6-Verlängerung entfaltet keine Rechtswirkung (`0`), berührt aber eine eigenständig
      tragende Abs.-7-Verlängerung nicht. -/
  verlaengerungArt9Abs6Monate : Nat := 0
  /-- Art. 9 Abs. 8: Liegt die schriftliche Unterrichtung über Gründe und erwartetes
      Entscheidungsdatum vor? Bewusst **kein** optimistischer Default (`:= none`). -/
  schriftlicheBegruendungArt9Abs8 : Option Bool := none
deriving DecidableEq, Repr

/-- Wirksamer Zusatz nach **Art. 9 Abs. 6**: zulässig nur bis höchstens `3 Monate` (`> 3` → `0`,
    ohne eine daneben erteilte Abs.-7-Verlängerung zu entwerten). -/
def zulaessigeVerlaengerungArt9Abs6Monate (monate : Nat) : Nat :=
  if monate ≤ maxVerlaengerungAusnahmeArt9Abs6Monate then monate else 0

/-- Höchstzulässige Netto-Verfahrensdauer in Monaten nach **Art. 9 Abs. 1–2, 6–7** und
    **Art. 16 Abs. 1–2**, jeweils auf Grundlage der wirksamen Verlängerungstatbestände. -/
def hoechstDauerMitVerlaengerungMonate (l : GenehmigungsFristLage) : Nat :=
  let basis := grundGenehmigungsfristMonate l.projektArt
  let zusatzRisiko := if l.verlaengerungArt9Abs7Erteilt then verlaengerungRisikoArt9Abs7Monate else 0
  let zusatzAusnahme := zulaessigeVerlaengerungArt9Abs6Monate l.verlaengerungArt9Abs6Monate
  basis + zusatzRisiko + zusatzAusnahme

/-- Anrechenbare Verfahrensdauer in Monaten nach Abzug der einschlägigen UVP-Fristhemmungen. -/
def anrechenbareVerfahrensDauerMonate
    (lesart : LesartUvpStillstandStrategisch) (l : GenehmigungsFristLage) : Nat :=
  let abzugAbs5Und9 :=
    if !l.projektArt.istStrategisch || lesart == .systematischAuchArt9Abs5Und9 then
      l.uvpNachlieferungArt9Abs5Und9Monate
    else
      0
  l.verstricheneMonateGesamt - l.uvpSchrittIMonate - abzugAbs5Und9

/-- Prüft, ob die gesetzliche Genehmigungsfrist nach **Art. 9 / Art. 16** eingehalten ist, unter
    expliziter Wahl beider Auslegungslesarten (`LesartUvpStillstandStrategisch` und
    `LesartArt9Abs8Begruendung`). -/
def genehmigungsfristEingehalten
    (lesartUvp : LesartUvpStillstandStrategisch)
    (lesartBegruendung : LesartArt9Abs8Begruendung)
    (l : GenehmigungsFristLage) : Ergebnis :=
  let anrechenbar := anrechenbareVerfahrensDauerMonate lesartUvp l
  let basis := grundGenehmigungsfristMonate l.projektArt
  if anrechenbar ≤ basis then
    .ja
  else if anrechenbar ≤ hoechstDauerMitVerlaengerungMonate l then
    match lesartBegruendung with
    | .ordnungsvorschrift => .ja
    | .wirksamkeitsvoraussetzung => optionBoolZuErgebnis l.schriftlicheBegruendungArt9Abs8
  else
    .nein

theorem genehmigungsfristEingehalten_monoton
    (lesartUvp : LesartUvpStillstandStrategisch)
    (lesartBegruendung : LesartArt9Abs8Begruendung)
    (l₁ l₂ : GenehmigungsFristLage)
    (heq :
      l₁.projektArt = l₂.projektArt ∧
      l₁.verstricheneMonateGesamt = l₂.verstricheneMonateGesamt ∧
      l₁.uvpSchrittIMonate = l₂.uvpSchrittIMonate ∧
      l₁.uvpNachlieferungArt9Abs5Und9Monate = l₂.uvpNachlieferungArt9Abs5Und9Monate ∧
      l₁.verlaengerungArt9Abs7Erteilt = l₂.verlaengerungArt9Abs7Erteilt ∧
      l₁.verlaengerungArt9Abs6Monate = l₂.verlaengerungArt9Abs6Monate)
    (hb : optionBoolInfoLe l₁.schriftlicheBegruendungArt9Abs8 l₂.schriftlicheBegruendungArt9Abs8) :
    ergebnisInfoLe (genehmigungsfristEingehalten lesartUvp lesartBegruendung l₁)
      (genehmigungsfristEingehalten lesartUvp lesartBegruendung l₂) := by
  rcases heq with ⟨hp, hv, hu1, hu2, h7, h6⟩
  have ha : anrechenbareVerfahrensDauerMonate lesartUvp l₁ = anrechenbareVerfahrensDauerMonate lesartUvp l₂ := by
    unfold anrechenbareVerfahrensDauerMonate; rw [hp, hv, hu1, hu2]
  have hm : hoechstDauerMitVerlaengerungMonate l₁ = hoechstDauerMitVerlaengerungMonate l₂ := by
    unfold hoechstDauerMitVerlaengerungMonate; rw [hp, h7, h6]
  unfold genehmigungsfristEingehalten
  rw [ha, hm, hp]
  dsimp only
  split
  · exact ergebnisInfoLe_refl _
  · split
    · cases lesartBegruendung
      · exact ergebnisInfoLe_refl _
      · exact optionBoolZuErgebnis_monoton hb
    · exact ergebnisInfoLe_refl _

/-- **Art. 9 Abs. 12 & Art. 10 Abs. 3:** Die verabschiedete NZIA enthält **keine** stillschweigende
    Genehmigungsfiktion bei Fristüberschreitung — die materiellen Umwelt- und Unionspflichten
    bleiben ausdrücklich unberührt (`Art. 9 Abs. 12`). -/
def nziaHatGenehmigungsfiktionBeiFristablauf : Bool := false

/-- Prüft die UVP-Konsultationsfrist nach **Art. 10 Abs. 5** (`30 ≤ tage ≤ 85`, im Ausnahmefall
    des Art. 6 Abs. 4 UAbs. 2 RL 2011/92/EU `30 ≤ tage ≤ 90`). -/
def uvpKonsultationsfristZulaessigArt10Abs5 (tage : Nat) (ausnahmeArt6Abs4UAbs2 : Bool) : Bool :=
  minUvpKonsultationTage ≤ tage &&
  tage ≤ (if ausnahmeArt6Abs4UAbs2 then maxUvpKonsultationAusnahmeTage else maxUvpKonsultationRegelTage)

/-- Prüft die Frist für die begründete UVP-Schlussfolgerung nach **Art. 10 Abs. 3–4**
    (`≤ 90 Tage`, im schriftlich begründeten Ausnahmefall bis `+20 Tage` = `110 Tage`). -/
def uvpSchlussfolgerungFristEingehaltenArt10Abs3_4
    (tage : Nat) (ausnahmeVerlaengerungErteilt : Bool) : Bool :=
  tage ≤ (if ausnahmeVerlaengerungErteilt then
            fristUvpSchlussfolgerungTage + maxVerlaengerungUvpSchlussfolgerungTage
          else
            fristUvpSchlussfolgerungTage)

theorem genehmigungsfristen_beidseitige_grenzen :
    grundGenehmigungsfristMonate (.fertigungRegulaerMW 999) = 12 ∧
    grundGenehmigungsfristMonate (.fertigungRegulaerMW 1000) = 18 ∧
    grundGenehmigungsfristMonate (.fertigungRegulaerMW 1001) = 18 ∧
    grundGenehmigungsfristMonate .fertigungRegulaerNichtInGW = 18 ∧
    grundGenehmigungsfristMonate (.strategischFertigungMW 999) = 9 ∧
    grundGenehmigungsfristMonate (.strategischFertigungMW 1000) = 12 ∧
    grundGenehmigungsfristMonate (.strategischFertigungMW 1001) = 12 ∧
    grundGenehmigungsfristMonate .strategischNichtInGW = 12 ∧
    grundGenehmigungsfristMonate .strategischCo2Speicherstaette = 18 ∧
    nziaHatGenehmigungsfiktionBeiFristablauf = false := by
  decide

/-- **Beweis der Fristverlängerungsgrenzen (`Art. 9 Abs. 6–8`), der Unabhängigkeit von Abs. 7
    gegenüber einer unzulässigen Abs.-6-Verlängerung und der UVP-Stillstands-Asymmetrie
    (`Art. 9 Abs. 5 & 9` vs. `Art. 16 Abs. 3`):**
    * Ein strategisches Projekt `< 1 GW` (Grundfrist `9 Monate`) erreicht mit `Art. 9 Abs. 7` (`+6`)
      und `Art. 9 Abs. 6` (`+3`) höchstens `18 Monate` (`18 → .ja`, `19 → .nein`); ein Großprojekt
      `≥ 1 GW` bzw. CO2-Speicherprojekt (`18 Monate`) höchstens `27 Monate` (`27 → .ja`, `28 → .nein`).
    * **Beide Lesarten zu Art. 9 Abs. 8 (ohne stillen Default):** Ohne Angabe zur schriftlichen
      Unterrichtung (`none`) ergibt sich unter `.ordnungsvorschrift` `.ja`, unter
      `.wirksamkeitsvoraussetzung` ehrlich `.offen` (und erst mit `some true` `.ja`, mit `some false` `.nein`).
    * **Unabhängigkeit von Abs. 7 (`NZ-5`):** Eine überhöhte Abs.-6-Verlängerung (`4 > 3 Monate`)
      entwertet eine eigenständig tragende Abs.-7-Verlängerung (`9 + 6 = 15 Monate`) nicht:
      bei `14 Monaten` bleibt die Frist gewahrt (`.ja`), bei `16 Monaten` ist sie überschritten (`.nein`).
    * **UVP-Stillstand:** Bei einem strategischen Projekt (`< 1 GW`, `11 Monate` gesamt, davon
      `2 Monate` Nachlieferung nach `Art. 9 Abs. 5/9`) trennen sich die beiden Lesarten:
      wörtlich `.nein`, systematisch `.ja`! -/
theorem verlaengerung_kumulation_und_uvp_asymmetrie :
    let stratKleinOffen : GenehmigungsFristLage :=
      { projektArt := .strategischFertigungMW 500
        verstricheneMonateGesamt := 18
        verlaengerungArt9Abs7Erteilt := true
        verlaengerungArt9Abs6Monate := 3 }
    let stratKleinMax : GenehmigungsFristLage :=
      { stratKleinOffen with schriftlicheBegruendungArt9Abs8 := some true }
    let stratKleinOhneBegruendung : GenehmigungsFristLage :=
      { stratKleinOffen with schriftlicheBegruendungArt9Abs8 := some false }
    let stratKleinUeber : GenehmigungsFristLage :=
      { stratKleinMax with verstricheneMonateGesamt := 19 }
    let stratAbs7TragendMitUnzulaessigemAbs6 : GenehmigungsFristLage :=
      { projektArt := .strategischFertigungMW 500
        verstricheneMonateGesamt := 14
        verlaengerungArt9Abs7Erteilt := true
        verlaengerungArt9Abs6Monate := 4
        schriftlicheBegruendungArt9Abs8 := some true }
    let stratAbs7UeberMitUnzulaessigemAbs6 : GenehmigungsFristLage :=
      { stratAbs7TragendMitUnzulaessigemAbs6 with verstricheneMonateGesamt := 16 }
    let speicherMax : GenehmigungsFristLage :=
      { projektArt := .strategischCo2Speicherstaette
        verstricheneMonateGesamt := 27
        verlaengerungArt9Abs7Erteilt := true
        verlaengerungArt9Abs6Monate := 3
        schriftlicheBegruendungArt9Abs8 := some true }
    let speicherUeber : GenehmigungsFristLage :=
      { speicherMax with verstricheneMonateGesamt := 28 }
    let stratUvpNachlieferung : GenehmigungsFristLage :=
      { projektArt := .strategischFertigungMW 500
        verstricheneMonateGesamt := 11
        uvpNachlieferungArt9Abs5Und9Monate := 2 }
    genehmigungsfristEingehalten .woertlichNurArt16Abs3 .ordnungsvorschrift stratKleinOffen = .ja ∧
    genehmigungsfristEingehalten .woertlichNurArt16Abs3 .wirksamkeitsvoraussetzung stratKleinOffen = .offen ∧
    genehmigungsfristEingehalten .woertlichNurArt16Abs3 .wirksamkeitsvoraussetzung stratKleinMax = .ja ∧
    genehmigungsfristEingehalten .woertlichNurArt16Abs3 .wirksamkeitsvoraussetzung stratKleinOhneBegruendung = .nein ∧
    genehmigungsfristEingehalten .woertlichNurArt16Abs3 .wirksamkeitsvoraussetzung stratKleinUeber = .nein ∧
    genehmigungsfristEingehalten .woertlichNurArt16Abs3 .wirksamkeitsvoraussetzung stratAbs7TragendMitUnzulaessigemAbs6 = .ja ∧
    genehmigungsfristEingehalten .woertlichNurArt16Abs3 .ordnungsvorschrift stratAbs7TragendMitUnzulaessigemAbs6 = .ja ∧
    genehmigungsfristEingehalten .woertlichNurArt16Abs3 .ordnungsvorschrift stratAbs7UeberMitUnzulaessigemAbs6 = .nein ∧
    genehmigungsfristEingehalten .woertlichNurArt16Abs3 .wirksamkeitsvoraussetzung speicherMax = .ja ∧
    genehmigungsfristEingehalten .woertlichNurArt16Abs3 .wirksamkeitsvoraussetzung speicherUeber = .nein ∧
    genehmigungsfristEingehalten .woertlichNurArt16Abs3 .ordnungsvorschrift stratUvpNachlieferung = .nein ∧
    genehmigungsfristEingehalten .systematischAuchArt9Abs5Und9 .ordnungsvorschrift stratUvpNachlieferung = .ja := by
  decide

theorem art10_uvp_fristen_grenzen :
    uvpKonsultationsfristZulaessigArt10Abs5 29 false = false ∧
    uvpKonsultationsfristZulaessigArt10Abs5 30 false = true ∧
    uvpKonsultationsfristZulaessigArt10Abs5 85 false = true ∧
    uvpKonsultationsfristZulaessigArt10Abs5 86 false = false ∧
    uvpKonsultationsfristZulaessigArt10Abs5 90 true = true ∧
    uvpKonsultationsfristZulaessigArt10Abs5 91 true = false ∧
    uvpSchlussfolgerungFristEingehaltenArt10Abs3_4 90 false = true ∧
    uvpSchlussfolgerungFristEingehaltenArt10Abs3_4 91 false = false ∧
    uvpSchlussfolgerungFristEingehaltenArt10Abs3_4 110 true = true ∧
    uvpSchlussfolgerungFristEingehaltenArt10Abs3_4 111 true = false := by
  decide

/-! ## Art. 13–15 & Art. 18 Abs. 4: Strategische Projekte, Anerkennung, Veto und Vorrangstatus -/

/-- Schwelle der Einfuhrabhängigkeit der Union für das Resilienzkriterium in
    **Art. 13 Abs. 1 Buchst. a Ziff. i** („mehr als 50 %“). -/
def schwelleEinfuhrAbhaengigkeitArt13Prozent : Nat := 50

/-- Art. 14 Abs. 4: Maximale aktualisierte Nachfrist nach Ablauf des 1-Monats-Zeitrahmens (`30 Tage`). -/
def maxNachfristAnerkennungArt14Abs4Tage : Nat := 30

/-- Art. 14 Abs. 5: Prüffrist der Kommission bei Ablehnung durch den Mitgliedstaat (`20 Arbeitstage`). -/
def fristKommissionspruefungArt14Abs5Arbeitstage : Nat := 20

/-- Sachverhalt zur Anerkennung eines Fertigungsprojekts als strategisches Projekt nach
    **Art. 13 Abs. 1, 4, 5, 6**. -/
structure StrategischesProjektFertigungLage where
  inUnionAngesiedelt : Bool
  traegtZuArt1ZielenBei : Option Bool := none
  /-- Art. 13 Abs. 1 Buchst. a Ziff. i: Einfuhrabhängigkeit der Union aus Drittländern (in %)
      bei Schaffung zusätzlicher Fertigungskapazitäten (`> 50 %` erfüllt Buchst. a Ziff. i). -/
  euEinfuhrAbhaengigkeitProzent : Option Nat := none
  schafftZusaetzlicheKapazitaet : Option Bool := none
  /-- Art. 13 Abs. 1 Buchst. a Ziff. ii oder iii erfüllt? -/
  erfuelltArt13Abs1a_ii_oder_iii : Option Bool := none
  /-- Art. 13 Abs. 1 Buchst. b (beste verfügbare / neuartige Anlage + Arbeitskräfte oder KMU) erfüllt? -/
  erfuelltArt13Abs1b : Option Bool := none
  /-- Art. 13 Abs. 1 Buchst. c (verbesserte ökologische Nachhaltigkeit / Kreislauffähigkeit) erfüllt? -/
  erfuelltArt13Abs1c : Option Bool := none
  /-- Art. 13 Abs. 4: Privilegiertes Projekt in „weniger entwickelten Regionen und
      Übergangsregionen“ oder JTF-Gebieten mit Förderfähigkeit nach Kohäsionspolitik nach
      Abschluss des Auswahlverfahrens (verlangt nach dem Wortlaut des Abs. 4 *keinen* gesonderten
      Nachweis eines Art.-1-Beitrags!). -/
  privilegiertKohaesionJtfArt13Abs4 : Bool := false
  /-- Art. 13 Abs. 5: Privilegiertes Projekt über EHS-Innovationsfonds, IPCEI, europäische
      Wasserstofftäler oder Wasserstoffbank mit Investitionsförderung in Fertigungskapazitäten
      (verlangt nach dem Wortlaut des Abs. 5 einen Beitrag zu den Zielen des Art. 1 Abs. 1!). -/
  privilegiertUnionsfondsArt13Abs5 : Bool := false
  /-- Art. 13 Abs. 6: Verweigert der Mitgliedstaat die Anerkennung, weil die Technologie nicht
      Teil der allgemeinen Struktur seiner Energieversorgung ist (Energiemix-Veto)? -/
  mitgliedstaatEnergiemixVetoArt13Abs6 : Bool := false
deriving DecidableEq, Repr

def art13Abs1a_i_erfuellt (l : StrategischesProjektFertigungLage) : Ergebnis :=
  match l.euEinfuhrAbhaengigkeitProzent with
  | none => .offen
  | some p =>
    if p > schwelleEinfuhrAbhaengigkeitArt13Prozent then
      optionBoolZuErgebnis l.schafftZusaetzlicheKapazitaet
    else
      .nein

/-- Prüft die materielle Anerkennungsfähigkeit eines Fertigungsprojekts als strategisches Projekt
    nach **Art. 13 Abs. 1, 4–6**.
    Beachte die textliche Trennung zwischen `Art. 13 Abs. 4` (Kohäsion/JTF ohne gesondertes
    Art.-1-Erfordernis) und `Art. 13 Abs. 5` (Unionsfonds mit Art.-1-Abs.-1-Beitrag). -/
def anerkennungsfaehigStrategischesProjektArt13 (l : StrategischesProjektFertigungLage) : Ergebnis :=
  if !l.inUnionAngesiedelt || l.mitgliedstaatEnergiemixVetoArt13Abs6 then
    .nein
  else if l.privilegiertKohaesionJtfArt13Abs4 then
    .ja
  else if l.privilegiertUnionsfondsArt13Abs5 then
    optionBoolZuErgebnis l.traegtZuArt1ZielenBei
  else
    let kritA := ergebnisOder (art13Abs1a_i_erfuellt l) (optionBoolZuErgebnis l.erfuelltArt13Abs1a_ii_oder_iii)
    let kritEins := ergebnisOder kritA
      (ergebnisOder (optionBoolZuErgebnis l.erfuelltArt13Abs1b)
                    (optionBoolZuErgebnis l.erfuelltArt13Abs1c))
    ergebnisUnd (optionBoolZuErgebnis l.traegtZuArt1ZielenBei) kritEins

theorem anerkennungsfaehigStrategischesProjektArt13_monoton
    (l₁ l₂ : StrategischesProjektFertigungLage)
    (heq :
      l₁.inUnionAngesiedelt = l₂.inUnionAngesiedelt ∧
      l₁.privilegiertKohaesionJtfArt13Abs4 = l₂.privilegiertKohaesionJtfArt13Abs4 ∧
      l₁.privilegiertUnionsfondsArt13Abs5 = l₂.privilegiertUnionsfondsArt13Abs5 ∧
      l₁.mitgliedstaatEnergiemixVetoArt13Abs6 = l₂.mitgliedstaatEnergiemixVetoArt13Abs6)
    (hp : optionInfoLe l₁.euEinfuhrAbhaengigkeitProzent l₂.euEinfuhrAbhaengigkeitProzent)
    (h1 : optionBoolInfoLe l₁.traegtZuArt1ZielenBei l₂.traegtZuArt1ZielenBei)
    (h2 : optionBoolInfoLe l₁.schafftZusaetzlicheKapazitaet l₂.schafftZusaetzlicheKapazitaet)
    (h3 : optionBoolInfoLe l₁.erfuelltArt13Abs1a_ii_oder_iii l₂.erfuelltArt13Abs1a_ii_oder_iii)
    (h4 : optionBoolInfoLe l₁.erfuelltArt13Abs1b l₂.erfuelltArt13Abs1b)
    (h5 : optionBoolInfoLe l₁.erfuelltArt13Abs1c l₂.erfuelltArt13Abs1c) :
    ergebnisInfoLe (anerkennungsfaehigStrategischesProjektArt13 l₁)
      (anerkennungsfaehigStrategischesProjektArt13 l₂) := by
  rcases heq with ⟨hu, hpriv4, hpriv5, hveto⟩
  unfold anerkennungsfaehigStrategischesProjektArt13 art13Abs1a_i_erfuellt
  rw [hu, hpriv4, hpriv5, hveto]
  split
  · exact ergebnisInfoLe_refl _
  · split
    · exact ergebnisInfoLe_refl _
    · split
      · exact optionBoolZuErgebnis_monoton h1
      · apply ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h1)
        apply ergebnisOder_monoton
        · apply ergebnisOder_monoton _ (optionBoolZuErgebnis_monoton h3)
          cases hopt1 : l₁.euEinfuhrAbhaengigkeitProzent with
          | none => exact ergebnisInfoLe_offen _
          | some p₁ =>
            cases hopt2 : l₂.euEinfuhrAbhaengigkeitProzent with
            | none => rw [hopt1, hopt2] at hp; exact False.elim hp
            | some p₂ =>
              rw [hopt1, hopt2] at hp
              subst hp
              dsimp
              split
              · exact optionBoolZuErgebnis_monoton h2
              · exact ergebnisInfoLe_refl _
        · exact ergebnisOder_monoton (optionBoolZuErgebnis_monoton h4) (optionBoolZuErgebnis_monoton h5)

/-- **Art. 15 Abs. 3 & Art. 18 Abs. 4:** Zulässigkeit einer Einstufung als Vorhaben mit
    **übergeordnetem öffentlichem Interesse** für Zwecke von `RL 2000/60/EG` Art. 4 Abs. 7,
    `RL 2009/147/EG` Art. 9 Abs. 1 Buchst. a, `RL 92/43/EWG` Art. 6 Abs. 4 & Art. 16 Abs. 1 sowie
    der EU-Verordnung über die Wiederherstellung der Natur.
    Beachte den Befugnischarakter im Wortlaut („**können** … angesehen werden“): Die Norm
    ermöglicht die Einstufung (keine automatische Fiktion) und greift **nur**, sofern *alle* in
    diesen Umweltrechtsakten festgelegten Bedingungen erfüllt sind! -/
def einstufungUebergeordnetesOeffentlichesInteresseZulaessigArt15Und18
    (istStrategischesProjektOderImTal : Bool)
    (alleUmweltrechtsaktBedingungenErfuellt : Option Bool := none) : Ergebnis :=
  if !istStrategischesProjektOderImTal then
    .nein
  else
    optionBoolZuErgebnis alleUmweltrechtsaktBedingungenErfuellt

theorem einstufungUebergeordnetesOeffentlichesInteresseZulaessig_monoton
    (st : Bool) {a b : Option Bool} (h : optionBoolInfoLe a b) :
    ergebnisInfoLe (einstufungUebergeordnetesOeffentlichesInteresseZulaessigArt15Und18 st a)
      (einstufungUebergeordnetesOeffentlichesInteresseZulaessigArt15Und18 st b) := by
  unfold einstufungUebergeordnetesOeffentlichesInteresseZulaessigArt15Und18
  split
  · exact ergebnisInfoLe_refl _
  · exact optionBoolZuErgebnis_monoton h

theorem art13_und_art15_grenzfaelle :
    let basis50 : StrategischesProjektFertigungLage :=
      { inUnionAngesiedelt := true
        traegtZuArt1ZielenBei := some true
        euEinfuhrAbhaengigkeitProzent := some 50
        schafftZusaetzlicheKapazitaet := some true
        erfuelltArt13Abs1a_ii_oder_iii := some false
        erfuelltArt13Abs1b := some false
        erfuelltArt13Abs1c := some false }
    let basis51 : StrategischesProjektFertigungLage :=
      { basis50 with euEinfuhrAbhaengigkeitProzent := some 51 }
    let basisVeto : StrategischesProjektFertigungLage :=
      { basis51 with mitgliedstaatEnergiemixVetoArt13Abs6 := true }
    let kohaesionAbs4 : StrategischesProjektFertigungLage :=
      { inUnionAngesiedelt := true
        traegtZuArt1ZielenBei := none
        privilegiertKohaesionJtfArt13Abs4 := true }
    let unionsfondsAbs5Offen : StrategischesProjektFertigungLage :=
      { inUnionAngesiedelt := true
        traegtZuArt1ZielenBei := none
        privilegiertUnionsfondsArt13Abs5 := true }
    anerkennungsfaehigStrategischesProjektArt13 basis50 = .nein ∧
    anerkennungsfaehigStrategischesProjektArt13 basis51 = .ja ∧
    anerkennungsfaehigStrategischesProjektArt13 basisVeto = .nein ∧
    anerkennungsfaehigStrategischesProjektArt13 kohaesionAbs4 = .ja ∧
    anerkennungsfaehigStrategischesProjektArt13 unionsfondsAbs5Offen = .offen ∧
    einstufungUebergeordnetesOeffentlichesInteresseZulaessigArt15Und18 true none = .offen ∧
    einstufungUebergeordnetesOeffentlichesInteresseZulaessigArt15Und18 true (some true) = .ja ∧
    einstufungUebergeordnetesOeffentlichesInteresseZulaessigArt15Und18 true (some false) = .nein ∧
    einstufungUebergeordnetesOeffentlichesInteresseZulaessigArt15Und18 false (some true) = .nein := by
  decide

end EuLawLean.NZIA
