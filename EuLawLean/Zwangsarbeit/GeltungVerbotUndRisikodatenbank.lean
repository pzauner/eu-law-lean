import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# EU-Zwangsarbeitsverordnung: Geltungsbereich, Verbot, Risikodatenbank, Portal, KMU-Unterstützung und gestaffelte Stichtage (Art. 1–14, 38–39 VO (EU) 2024/3015)

Rechtsakt: Verordnung (EU) 2024/3015 des Europäischen Parlaments und des Rates vom 27. November 2024
über ein Verbot von in Zwangsarbeit hergestellten Produkten auf dem Unionsmarkt sowie zur Änderung
der Richtlinie (EU) 2019/1937 (ABl. L, 2024/3015, 12. 12. 2024, ELI:
`http://data.europa.eu/eli/reg/2024/3015/oj`), CELEX `32024R3015`.

CELLAR- und Fassungsprüfung (Stand 11. 12. 2026):
* Keine konsolidierte Fassung, kein Änderungsakt, keine Aufhebung und keine Amtsblatt-Berichtigung
  in DE, EN oder FR (`32024R3015R(01)` existiert nicht). Maßgeblich ist die Amtsblatt-Erstfassung
  `32024R3015`.
* Nachfolgende Sekundärrechtsakte auf Grundlage von `32024R3015` (Stand 11. 12. 2026):
  - Durchführungsverordnung (EU) 2026/903 der Kommission vom 24. April 2026 (CELEX `32026R0903`,
    Einzelheiten und Funktionen des Informations- und Kommunikationssystems ICSMS nach Art. 7);
  - Bekanntmachung der Kommission vom 3. September 2026 — Leitlinien für die Anwendung der
    Verordnung (EU) 2024/3015 (CELEX `52026XC04637`, nach Art. 11; veröffentlicht nach Ablauf des
    gesetzlichen Stichtags `14. 6. 2026`).
* Eigene Änderungswirkung: Art. 36 VO (EU) 2024/3015 fügt `32024R3015` als Ziff. iv in Anhang Teil
  I.C.1 der Hinweisgeber-RL (EU) 2019/1937 ein, gilt jedoch nach Art. 39 Abs. 2 erst ab dem
  **14. Dezember 2027**.

Sprach- und Systematikprüfung (DE vs. EN und FR auf CELLAR):
* **Art. 14 Abs. 2 Buchst. b:** DE nennt nur „die Menge der Produkte“, während EN („the quantity or
  volume of products“) und FR („la quantité ou le volume de produits“) Menge **oder Volumen** nennen.
* **Art. 11 Abs. 3 (unnummeriert) & Art. 37 Abs. 4:** Art. 11 besitzt keine nummerierten Absätze,
  dennoch verweist DE im letzten Unterabsatz auf „Die in Absatz 1 genannten Leitlinien“ (EN: „the
  first paragraph“, FR: „au premier alinéa“); Art. 37 Abs. 4 DE verweist auf „Artikel 11 Ziffer i“
  statt „Buchstabe i“ (EN: „Article 11, point (i)“, FR: „l’article 11, point i)“).
* **Art. 39 Abs. 3 (gestaffelte Vorab-Geltung):** Einheitlich in DE, EN und FR gelten ab dem
  **13. Dezember 2024** genau `Art. 5 Abs. 3, Art. 7, Art. 8, Art. 9 Abs. 2, Art. 11, Art. 33,
  Art. 35 und Art. 37 Abs. 3`. Nicht vorab anwendbar sind insbesondere `Art. 5 Abs. 1` (Benennung
  der Behörden), `Art. 6` (Unionsnetzwerk), `Art. 9 Abs. 1` (Einrichtung der zentralen Anlaufstelle),
  `Art. 12` (zentrales Portal), `Art. 27` (delegierte Zoll-Informationspflichten, obwohl Art. 33
  deren Befugnisübertragung ab 13. 12. 2024 aktiviert) und `Art. 36` (Anhangsänderung RL 2019/1937).

Modellierte Bestimmungen:
* **Art. 39, Art. 5 Abs. 3, Art. 8 Abs. 3, Art. 11, Art. 37 Abs. 3, Art. 38 Abs. 1:** Inkrafttreten
  (`13. 12. 2024`), gestaffelte Vorbereitungsfristen (`14. 12. 2025`, `14. 6. 2026`, `14. 12. 2026`),
  allgemeiner Geltungsbeginn (`14. 12. 2027`), erster Bewertungsstichtag (`14. 12. 2029`) sowie
  zeitliche Asymmetrie der Vorab-Geltungsliste des Art. 39 Abs. 3.
* **Art. 1–4 & ErwG 18–22:** Sachlicher, räumlicher und persönlicher Geltungsbereich (alle Produkte
  einschließlich Bestandteilen, heimisch/eingeführt/ausgeführt; Ausschluss von Transport- und
  derzeitigen Nebendienstleistungen), Definition von Zwangsarbeit (IAO Nr. 29 einschl. Zwangsarbeit
  von Kindern, Ausnahmen des Art. 2 Abs. 2 IAO Nr. 29) und staatlich auferlegter Zwangsarbeit
  (IAO Nr. 105), striktes produktbezogenes Verbot ohne KMU-Schwelle und ohne Sorgfaltspflicht-Einrede
  (Art. 1 Abs. 3, Art. 3), Fernabsatz-Ausrichtungsfiktion (Art. 4 i. V. m. ErwG 22) und
  Endnutzer-Rücknahmeausschluss (Art. 1 Abs. 2 i. V. m. Art. 2 Nr. 13).
* **Art. 5–14:** Zuständige Behörden und KMU-Kontaktstellen (Art. 5, 10), Unionsnetzwerk (Art. 6),
  ICSMS und Zollverknüpfung (Art. 7), Risikodatenbank mit Verbot direkter Namensnennung von
  Wirtschaftsakteuren (Art. 8), zentrale Anlaufstelle für Informationsübermittlungen und
  Zurückweisungsgründe (Art. 9), Leitlinien und zentrales Portal (Art. 11–12), risikobasierter
  Ansatz und Priorisierungskriterien (Art. 14).

Nicht modelliert:
* Einzelheiten der internen Geschäftsordnung des Unionsnetzwerks (Art. 6 Abs. 11), der
  Durchführungsverordnung (EU) 2026/903 zum ICSMS-Datenmodell und der nicht rechtsverbindlichen
  Kommissionsleitlinien `52026XC04637`.
* Völkerrechtliche und handelspolitische Dialogstrukturen mit Drittländern (Art. 13) im Detail.
* Konkrete Tatsachen- und Rechtswertungen (z. B. Vorliegen von Zwangsarbeit nach IAO-Indikatoren,
  Ausrichtung eines Online-Angebots auf einen Mitgliedstaat, Bösgläubigkeit einer Übermittlung):
  sie werden ohne versteckte Standardwerte als `Option Bool` geführt und liefern bei `none`
  ehrlich `Ergebnis.offen`.
-/

namespace EuLawLean.Zwangsarbeit

open EuLawLean

/-- Verordnung (EU) 2024/3015 über ein Verbot von in Zwangsarbeit hergestellten Produkten auf dem
    Unionsmarkt (Zwangsarbeits-VO). -/
def zwangsarbeitsVO : Rechtsakt where
  celex := "32024R3015"
  kurz := "Zwangsarbeits-VO"
  titel := "Verordnung (EU) 2024/3015 über ein Verbot von in Zwangsarbeit hergestellten Produkten \
    auf dem Unionsmarkt sowie zur Änderung der Richtlinie (EU) 2019/1937"
  fassung := "Amtsblatt-Erstfassung ABl. L, 2024/3015 vom 12. 12. 2024 (CELLAR-Stand 11. 12. 2026: \
    keine Konsolidierung, kein Änderungsakt, keine DE/EN/FR-Berichtigung; DVO (EU) 2026/903 vom \
    24. 4. 2026 und Leitlinien 52026XC04637 vom 3. 9. 2026)"

/-- Kalenderdatum im ISO-Format `JJJJMMTT` (z. B. `20271214` = 14. Dezember 2027). -/
abbrev DatumZahl := Nat

/-! ## Dreiwertige Kleene-Logik und Informationsordnung -/

/-- Dreiwertige Konjunktion (Kleene-Logik): `.nein` dominiert, `.ja` nur bei beiderseitigem `.ja`. -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion (Kleene-Logik): `.ja` dominiert, `.nein` nur bei beiderseitigem `.nein`. -/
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

/-- Wandelt einen geklärten Wahrheitswert in `Ergebnis` um. -/
def vonBool (b : Bool) : Ergebnis :=
  if b then .ja else .nein

/-- Wandelt eine optionale Tatsachen- oder Wertungsangabe ehrlich in `Ergebnis` um (`none` → `.offen`). -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Kleene-Informationsordnung auf `Ergebnis`: `.offen` ist informationsärmer als `.ja` und `.nein`. -/
def ergebnisInfoLeq : Ergebnis → Ergebnis → Prop
  | .offen, _ => True
  | .ja, .ja => True
  | .nein, .nein => True
  | _, _ => False

/-- Informationsordnung auf `Option Bool`: `none` ist informationsärmer als `some b`. -/
def optInfoLeq : Option Bool → Option Bool → Prop
  | none, _ => True
  | some a, some b => a = b
  | some _, none => False

theorem ergebnisInfoLeq_refl (x : Ergebnis) : ergebnisInfoLeq x x := by
  cases x <;> trivial

theorem optInfoLeq_refl (x : Option Bool) : optInfoLeq x x := by
  cases x <;> simp [optInfoLeq]

theorem vonOption_mono {x y : Option Bool} (h : optInfoLeq x y) :
    ergebnisInfoLeq (vonOption x) (vonOption y) := by
  cases x with
  | none => trivial
  | some a =>
    cases y with
    | none => exact False.elim h
    | some b =>
      subst h
      cases a <;> trivial

theorem ergebnisUnd_mono {a₁ a₂ b₁ b₂ : Ergebnis}
    (ha : ergebnisInfoLeq a₁ a₂) (hb : ergebnisInfoLeq b₁ b₂) :
    ergebnisInfoLeq (ergebnisUnd a₁ b₁) (ergebnisUnd a₂ b₂) := by
  cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;> simp_all [ergebnisInfoLeq, ergebnisUnd]

theorem ergebnisOder_mono {a₁ a₂ b₁ b₂ : Ergebnis}
    (ha : ergebnisInfoLeq a₁ a₂) (hb : ergebnisInfoLeq b₁ b₂) :
    ergebnisInfoLeq (ergebnisOder a₁ b₁) (ergebnisOder a₂ b₂) := by
  cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;> simp_all [ergebnisInfoLeq, ergebnisOder]

theorem ergebnisNicht_mono {a₁ a₂ : Ergebnis} (ha : ergebnisInfoLeq a₁ a₂) :
    ergebnisInfoLeq (ergebnisNicht a₁) (ergebnisNicht a₂) := by
  cases a₁ <;> cases a₂ <;> simp_all [ergebnisInfoLeq, ergebnisNicht]

theorem ergebnisUnd_eq_ja (a b : Ergebnis) :
    ergebnisUnd a b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> simp [ergebnisUnd]

theorem ergebnisOder_eq_ja (a b : Ergebnis) :
    ergebnisOder a b = .ja ↔ a = .ja ∨ b = .ja := by
  cases a <;> cases b <;> simp [ergebnisOder]

/-! ## Gesetzliche Stichtage (Art. 5, 7, 8, 11, 33, 37, 38, 39) -/

/-- Art. 39 Abs. 1: Inkrafttreten am Tag nach der Veröffentlichung im Amtsblatt (`12. 12. 2024`):
    **13. Dezember 2024**. -/
def stichtagInkrafttreten : DatumZahl := 20241213

/-- Art. 5 Abs. 3: Spätester Termin für die Mitteilung der zuständigen Behörden über das ICSMS:
    **14. Dezember 2025**. -/
def stichtagBehoerdenMitteilung : DatumZahl := 20251214

/-- Art. 8 Abs. 3 & Art. 11: Spätester Termin für öffentliche Zugänglichkeit der Risikodatenbank
    und Bereitstellung der Kommissionsleitlinien: **14. Juni 2026**. -/
def stichtagDatenbankUndLeitlinien : DatumZahl := 20260614

/-- Art. 37 Abs. 3: Spätester Termin für die Mitteilung der nationalen Sanktionsvorschriften an die
    Kommission: **14. Dezember 2026**. -/
def stichtagSanktionsMitteilung : DatumZahl := 20261214

/-- Art. 39 Abs. 2: Allgemeiner Geltungsbeginn der Verordnung (36 Monate nach Inkrafttreten):
    **14. Dezember 2027**. -/
def stichtagAllgemeineGeltung : DatumZahl := 20271214

/-- Art. 38 Abs. 1: Erster Bewertungs- und Überarbeitungsstichtag der Kommission (danach alle
    5 Jahre): **14. Dezember 2029**. -/
def stichtagErsteBewertung : DatumZahl := 20291214

/-- Art. 7 Abs. 3: Höchstfrist in Jahren nach Erlass des DVO nach Art. 7 Abs. 7 Buchst. b für die
    Inbetriebnahme der ICSMS-Zollrisikomanagement-Verknüpfung (`2` Jahre). -/
def fristVerknuepfungZollRisikoJahre : Nat := 2

/-- Art. 7 Abs. 5: Höchstfrist in Jahren nach Erlass des DVO nach Art. 7 Abs. 7 Buchst. a für die
    Verknüpfung zwischen ICSMS und EU-Single-Window-Umgebung für den Zoll (`4` Jahre; nach Erlass
    der DVO (EU) 2026/903 am 24. 4. 2026 somit bis 24. 4. 2030). -/
def fristVerknuepfungSingleWindowJahre : Nat := 4

/-- Art. 38 Abs. 1: Regelintervall für wiederkehrende Kommissionsbewertungen in Jahren (`5`). -/
def bewertungsIntervallJahreArt38 : Nat := 5

/-! ## Wörtliche Zitate (`32024R3015`) -/

def erwg18_transport : Zitat := zitat "32024R3015" "ErwG 18"
  "Das Verbot von in Zwangsarbeit hergestellten Produkten sollte für alle Produkte jeglicher Art, \
  einschließlich ihrer Bestandteile, gelten, und zwar unabhängig von der Branche und vom Ursprung \
  sowie davon, ob es sich um heimische oder eingeführte Produkte handelt und ob sie auf dem \
  Unionsmarkt in Verkehr gebracht oder bereitgestellt oder aus dem Unionsmarkt ausgeführt werden. \
  Diese Verordnung gilt nicht für die Erbringung von Transportdienstleistungen."

def erwg19_iao29 : Zitat := zitat "32024R3015" "ErwG 19"
  "Die Begriffsbestimmung von „Zwangsarbeit“ sollte daher mit der im IAO-Übereinkommen Nr. 29 \
  festgelegten Definition im Einklang stehen, wonach als Zwangs- oder Pflichtarbeit jede Art von \
  Arbeit oder Dienstleistung gilt, die von einer Person unter Androhung irgendeiner Strafe verlangt \
  wird und für die sie sich nicht freiwillig zur Verfügung gestellt hat"

def erwg22_website : Zitat := zitat "32024R3015" "ErwG 22"
  "Die bloße Zugänglichkeit der Website der Wirtschaftsakteure oder der Website der Anbieter von \
  Online-Marktplätzen in dem Mitgliedstaat, in dem der Endnutzer niedergelassen oder ansässig ist, \
  reicht bei Online-Verkäufen als Kriterium nicht aus."

def art1_gesamt : Zitat := zitat "32024R3015" "Art. 1"
  "(1) Diese Verordnung enthält Vorschriften, die es Wirtschaftsakteuren verbieten, in Zwangsarbeit \
  hergestellte Produkte auf dem Unionsmarkt in Verkehr zu bringen und bereitzustellen oder aus dem \
  Unionsmarkt auszuführen, um das Funktionieren des Binnenmarktes zu verbessern, und trägt zum Kampf \
  gegen Zwangsarbeit bei. \
  (2) Diese Verordnung gilt nicht für die Rücknahme von Produkten, die bereits den Endnutzer auf \
  dem Unionsmarkt erreicht haben. \
  (3) Mit dieser Verordnung werden keine zusätzlichen Sorgfaltspflichten für die Wirtschaftsakteure \
  eingeführt als jene, die bereits im Unionsrecht oder im nationalen Recht vorgesehenen sind."

def art2_nr1_2 : Zitat := zitat "32024R3015" "Art. 2 Nr. 1–2"
  "1. „Zwangsarbeit“ Zwangs- oder Pflichtarbeit im Sinne des Artikels 2 des IAO-Übereinkommens \
  Nr. 29, einschließlich Zwangsarbeit von Kindern; \
  2. „von staatlichen Behörden auferlegte Zwangsarbeit“ den Einsatz von Zwangsarbeit im Sinne des \
  Artikels 1 des IAO-Übereinkommens Nr. 105;"

def art2_nr4_bis_9 : Zitat := zitat "32024R3015" "Art. 2 Nr. 4–9"
  "4. „Bereitstellung auf dem Markt“ bezeichnet jede entgeltliche oder unentgeltliche Überlassung \
  eines Produkts zum Vertrieb, Verbrauch oder zur Verwendung auf dem Unionsmarkt im Rahmen einer \
  Geschäftstätigkeit; \
  5. „Inverkehrbringen“ die erstmalige Bereitstellung eines Produkts auf dem Unionsmarkt; \
  6. „Produkt“ jedes Erzeugnis, das einen Geldwert hat und als solches Gegenstand von \
  Handelsgeschäften sein kann, unabhängig davon, ob es gewonnen, geerntet, erzeugt oder hergestellt \
  wird; \
  7. „in Zwangsarbeit hergestelltes Produkt“ ein Produkt, bei dem auf einer beliebigen Stufe seiner \
  Gewinnung, Ernte, Erzeugung oder Herstellung insgesamt oder teilweise Zwangsarbeit eingesetzt \
  wurde, einschließlich bei der ein Produkt betreffenden Be- oder Verarbeitung auf einer beliebigen \
  Stufe seiner Lieferkette; \
  8. „Lieferkette“ das System der Tätigkeiten, Prozesse und Akteure, die in allen vorgelagerten \
  Stufen der Bereitstellung eines Produkts auf dem Markt involviert sind, d. h. Gewinnung, Ernte, \
  Erzeugung und Herstellung eines Produkts im Ganzen oder von Teilen davon, einschließlich bei der \
  das Produkt betreffenden Be- oder Verarbeitung auf einer dieser Stufen; \
  9. „Wirtschaftsakteur“ jede natürliche oder juristische Person oder Personenvereinigung, die \
  Produkte auf dem Unionsmarkt in Verkehr bringt oder bereitstellt oder Produkte ausführt;"

def art2_nr13 : Zitat := zitat "32024R3015" "Art. 2 Nr. 13"
  "13. „Endnutzer“ jede natürliche oder juristische Person mit Wohnsitz oder Niederlassung in der \
  Union, die ein Produkt entweder als Verbraucher außerhalb ihrer gewerblichen, geschäftlichen, \
  handwerklichen oder beruflichen Tätigkeit oder als beruflicher Endnutzer im Rahmen seiner \
  gewerblichen oder beruflichen Tätigkeit bereitgestellt wird;"

def art2_nr16 : Zitat := zitat "32024R3015" "Art. 2 Nr. 16"
  "16. „begründeter Verdacht“ einen fundierten, auf objektiven, sachlichen und überprüfbaren \
  Informationen beruhenden Hinweis, der die Kommission oder die zuständigen Behörden zu dem \
  Verdacht veranlasst, dass ein Produkt wahrscheinlich in Zwangsarbeit hergestellt wurde;"

def art3_verbot : Zitat := zitat "32024R3015" "Art. 3"
  "Wirtschaftsakteure dürfen in Zwangsarbeit hergestellte Produkte weder auf dem Unionsmarkt in \
  Verkehr bringen oder bereitstellen, noch dürfen sie solche Produkte ausführen."

def art4_fernabsatz : Zitat := zitat "32024R3015" "Art. 4"
  "Produkte, die online oder über eine andere Form des Fernabsatzes zum Verkauf angeboten werden, \
  gelten als auf dem Markt bereitgestellt, wenn sich das Angebot an Endnutzer in der Union richtet. \
  Ein Verkaufsangebot gilt als an Endnutzer in der Union gerichtet, wenn der betreffende \
  Wirtschaftsakteur seine Tätigkeiten in irgendeiner Weise auf einen Mitgliedstaat ausrichtet."

def art5_abs3 : Zitat := zitat "32024R3015" "Art. 5 Abs. 3"
  "(3) Spätestens am 14. Dezember 2025 übermitteln die Mitgliedstaaten der Kommission und den \
  anderen Mitgliedstaaten über das in Artikel 7 Absatz 1 genannte Informations- und \
  Kommunikationssystem (ICSMS) folgende Informationen:"

def art6_abs1_2 : Zitat := zitat "32024R3015" "Art. 6 Abs. 1–2"
  "(1) Es wird hiermit ein Unionsnetzwerk gegen in Zwangsarbeit hergestellte Produkte (im Folgenden \
  „Netzwerk“) eingerichtet. \
  (2) Das Netzwerk soll als Plattform für eine strukturierte Koordinierung und Zusammenarbeit \
  zwischen den zuständigen Behörden der Mitgliedstaaten und der Kommission dienen und eine \
  Straffung der Durchsetzung dieser Verordnung in der Union ermöglichen, um so die Wirksamkeit und \
  Kohärenz der Durchsetzung zu verbessern."

def art7_abs3_und_5 : Zitat := zitat "32024R3015" "Art. 7 Abs. 3 und 5"
  "Diese Verknüpfung wird spätestens zwei Jahre nach dem Datum des Erlasses des in Absatz 7 \
  Buchstabe b des vorliegenden Artikels genannten Durchführungsrechtsakts in Betrieb genommen."

def art7_abs5_singleWindow : Zitat := zitat "32024R3015" "Art. 7 Abs. 5"
  "Diese Verknüpfung wird spätestens innerhalb von vier Jahren nach Erlass des in Absatz 7 Buchstabe \
  a genannten Durchführungsrechtsakts hergestellt."

def art8_datenbank : Zitat := zitat "32024R3015" "Art. 8"
  "Informationen, in denen Wirtschaftakteure direkt benannt werden, werden in der Datenbank nicht \
  veröffentlicht. \
  In der Datenbank werden bestimmte Wirtschaftszweige in bestimmten geografischen Gebieten \
  aufgeführt, für die es zuverlässige und überprüfbare Beweise dafür gibt, dass von staatlichen \
  Behörden auferlegte Zwangsarbeit vorliegt. \
  (3) Die Kommission stellt sicher, dass die Datenbank, auch für Menschen mit Behinderungen, leicht \
  zugänglich ist und bis zum 14. Juni 2026 in allen Amtssprachen der Organe der Union öffentlich \
  zugänglich gemacht wird."

def art9_abs2_3_7 : Zitat := zitat "32024R3015" "Art. 9 Abs. 2–3"
  "(2) Informationen über mutmaßliche Verstöße gegen Artikel 3 werden über die zentrale Anlaufstelle \
  für die Übermittlung von Informationen durch natürliche oder juristische Person oder Vereinigungen \
  ohne Rechtspersönlichkeit übermittelt."

def art9_abs3_zurueckweisung : Zitat := zitat "32024R3015" "Art. 9 Abs. 3"
  "(3) Die Kommission lässt offensichtlich unvollständige, unbegründete oder bösgläubige \
  Übermittlungen von Informationen bei der zentralen Anlaufstelle für die Übermittlung von \
  Informationen unberücksichtigt und verteilt die verbleibenden Übermittlungen von Informationen zur \
  Bewertung durch die federführend zuständige Behörde nach der in Artikel 15 festgelegten Methode \
  zur Aufteilung der Untersuchung."

def art10_kmu : Zitat := zitat "32024R3015" "Art. 10"
  "Die zuständigen Behörden benennen Kontaktstellen, die KMU Informationen zu Fragen im Zusammenhang \
  mit der Anwendung dieser Verordnung zur Verfügung stellen. Diese Kontaktstellen können KMU auch in \
  diesen Fragen Unterstützung bieten."

def art11_leitlinien_frist : Zitat := zitat "32024R3015" "Art. 11"
  "Die Kommission stellt in Absprache mit den einschlägigen Interessenträgern bis zum 14. Juni 2026 \
  Leitlinien zur Verfügung und aktualisiert diese Leitlinien regelmäßig, die Folgendes umfassen:"

def art11_de_absatz1 : Zitat := zitat "32024R3015" "Art. 11"
  "Die in Absatz 1 genannten Leitlinien müssen mit Leitlinien in Einklang stehen, die gemäß anderen \
  einschlägigen Rechtsvorschriften der Union bereitgestellt werden."

def art12_portal : Zitat := zitat "32024R3015" "Art. 12"
  "Die Kommission richtet eine einzige Website ein und aktualisiert diese regelmäßig (im Folgenden \
  „zentrales Portal gegen Zwangsarbeit“), auf der der Öffentlichkeit an gleicher Stelle und in allen \
  Amtssprachen der Organe der Union folgende Informationen zur Verfügung gestellt werden:"

def art14_abs2_4 : Zitat := zitat "32024R3015" "Art. 14 Abs. 2"
  "(2) Bei ihrer Bewertung, ob ein Verstoß gegen Artikel 3 vorliegt, ziehen die Kommission und die \
  zuständigen Behörden gegebenenfalls die folgenden Kriterien heran, um Produkte, bei denen der \
  Verdacht besteht, dass sie in Zwangsarbeit hergestellt wurden, vorrangig zu behandeln: \
  a) das Ausmaß und die Schwere der mutmaßlichen Zwangsarbeit, einschließlich der Frage, ob von \
  staatlichen Behörden auferlegte Zwangsarbeit ein Grund zur Sorge sein könnte; \
  b) die Menge der Produkte, die auf dem Unionsmarkt in Verkehr gebracht oder auf dem Unionsmarkt \
  bereitgestellt werden; \
  c) der Anteil des Teils des Produkts, bei dem der Verdacht besteht, dass er in Zwangsarbeit \
  hergestellt wurde, am Endprodukt."

def art14_abs4_hebel : Zitat := zitat "32024R3015" "Art. 14 Abs. 4"
  "(4) Bei der Einleitung einer Voruntersuchung gemäß Artikel 17 konzentriert sich die federführend \
  zuständige Behörde so weit wie möglich auf die Wirtschaftsakteure und gegebenenfalls die \
  Produktlieferanten an den Stellen der Lieferkette, die dem Bereich am nächsten liegen, in dem \
  Zwangsarbeit stattfinden könnte, und die die größte Hebelwirkung haben, um den Einsatz von \
  Zwangsarbeit zu verhindern, zu minimieren und zu beenden. Die federführend zuständige Behörde \
  berücksichtigt auch die Größe und die wirtschaftlichen Ressourcen der betreffenden \
  Wirtschaftsakteure, insbesondere ob es sich bei dem Wirtschaftsakteur um ein KMU handelt, und die \
  Komplexität der Lieferkette."

def art38_abs1_2 : Zitat := zitat "32024R3015" "Art. 38 Abs. 1–2"
  "(1) Bis zum 14. Dezember 2029 und danach alle fünf Jahre führt die Kommission eine Bewertung der \
  Durchsetzung und Durchführung dieser Verordnung durch."

def art38_abs2_nebendienstleistungen : Zitat := zitat "32024R3015" "Art. 38 Abs. 2"
  "(2) In dem Bericht wird auch bewertet, ob der Anwendungsbereich auf Nebendienstleistungen zur \
  Gewinnung, Ernte, Erzeugung oder Herstellung von Produkten ausgeweitet werden muss."

def art39_geltung : Zitat := zitat "32024R3015" "Art. 39"
  "Diese Verordnung tritt am Tag nach ihrer Veröffentlichung im Amtsblatt der Europäischen Union in \
  Kraft. \
  Sie gilt ab dem 14. Dezember 2027. \
  Artikel 5 Absatz 3, Artikel 7, Artikel 8, Artikel 9 Absatz 2, Artikel 11, Artikel 33, Artikel 35 \
  und Artikel 37 Absatz 3 sind jedoch ab dem 13. Dezember 2024 anwendbar."

/-! ## 1. Gestaffelte zeitliche Geltung und Vorab-Geltungskatalog (Art. 39) -/

/-- Normgruppen der VO (EU) 2024/3015 zur Prüfung des genauen Geltungsbeginns nach Art. 39 Abs. 2
    vs. Abs. 3. -/
inductive NormGruppeZeitlich where
  /-- Art. 5 Abs. 3: Mitteilung der zuständigen Behörden bis 14. 12. 2025 (vorab ab 13. 12. 2024). -/
  | art5Abs3_behoerdenMitteilung
  /-- Art. 5 Abs. 1: Benennung der zuständigen Behörden (nicht in Art. 39 Abs. 3 gelistet!). -/
  | art5Abs1_behoerdenBenennung
  /-- Art. 6: Unionsnetzwerk (nicht in Art. 39 Abs. 3 gelistet!). -/
  | art6_unionsnetzwerk
  /-- Art. 7: ICSMS und Verknüpfung zu Zollsystemen (vorab ab 13. 12. 2024). -/
  | art7_icsmsUndVerknuepfung
  /-- Art. 8: Risikodatenbank bis 14. 6. 2026 (vorab ab 13. 12. 2024). -/
  | art8_risikodatenbank
  /-- Art. 9 Abs. 1: Einrichtung der zentralen Anlaufstelle (nicht in Art. 39 Abs. 3 gelistet!). -/
  | art9Abs1_anlaufstelleEinrichtung
  /-- Art. 9 Abs. 2: Übermittlung und Durchführungsrechtsakte (vorab ab 13. 12. 2024). -/
  | art9Abs2_uebermittlungUndDvo
  /-- Art. 9 Abs. 7: Verweis auf Hinweisgeber-RL (EU) 2019/1937 (erst ab 14. 12. 2027). -/
  | art9Abs7_hinweisgeberVerweis
  /-- Art. 10: KMU-Kontaktstellen und flankierende Maßnahmen (erst ab 14. 12. 2027). -/
  | art10_kmuUnterstuetzung
  /-- Art. 11: Kommissionsleitlinien bis 14. 6. 2026 (vorab ab 13. 12. 2024). -/
  | art11_leitlinien
  /-- Art. 12: Zentrales Portal gegen Zwangsarbeit (nicht in Art. 39 Abs. 3 gelistet!). -/
  | art12_zentralesPortal
  /-- Art. 27: Delegierte Zoll-Informationspflichten (nicht in Art. 39 Abs. 3 gelistet!). -/
  | art27_zollDelegiert
  /-- Art. 33: Ausübung der Befugnisübertragung gemäß Art. 27 Abs. 1 (vorab ab 13. 12. 2024). -/
  | art33_befugnisuebertragung
  /-- Art. 35: Ausschussverfahren nach VO (EU) Nr. 182/2011 (vorab ab 13. 12. 2024). -/
  | art35_ausschuss
  /-- Art. 36: Änderung Anhang Teil I.C.1 RL (EU) 2019/1937 (erst ab 14. 12. 2027). -/
  | art36_aenderungHinweisgeberAnhang
  /-- Art. 37 Abs. 3: Mitteilung nationaler Sanktionsvorschriften bis 14. 12. 2026 (vorab ab 13. 12. 2024). -/
  | art37Abs3_sanktionsMitteilung
  /-- Art. 3, 4, 14–26, 28–32, 37 Abs. 1–2: Verbot, Untersuchungen, Entscheidungen, Zollkontrollen,
      Sanktionen (allgemeiner Geltungsbeginn 14. 12. 2027). -/
  | art3_verbotUndDurchsetzung
deriving DecidableEq, Repr

/-- Steht die Normgruppe im abschließenden Vorab-Geltungskatalog des Art. 39 Abs. 3
    (anwendbar ab `13. Dezember 2024`)? -/
def imVorabKatalogArt39Abs3 : NormGruppeZeitlich → Bool
  | .art5Abs3_behoerdenMitteilung => true
  | .art7_icsmsUndVerknuepfung => true
  | .art8_risikodatenbank => true
  | .art9Abs2_uebermittlungUndDvo => true
  | .art11_leitlinien => true
  | .art33_befugnisuebertragung => true
  | .art35_ausschuss => true
  | .art37Abs3_sanktionsMitteilung => true
  | _ => false

/-- Geltungsbeginn einer Normgruppe nach dem Wortlaut des Art. 39 Abs. 2 und Abs. 3. -/
def geltungsbeginnNormGruppe (n : NormGruppeZeitlich) : DatumZahl :=
  if imVorabKatalogArt39Abs3 n then stichtagInkrafttreten else stichtagAllgemeineGeltung

/-- Ist eine Normgruppe am geprüften Kalenderdatum nach Art. 39 Abs. 2–3 anwendbar? -/
def giltAmStichtag (n : NormGruppeZeitlich) (datum : DatumZahl) : Bool :=
  geltungsbeginnNormGruppe n ≤ datum

/-- **Theorem (Exakter Stichtagssprung am 14. Dezember 2027):**
    Am `13. 12. 2027` gilt das Verbot des Art. 3 noch nicht (`false`), ab dem `14. 12. 2027`
    unmittelbar (`true`). -/
theorem stichtag_cliff_verbot_20271213_vs_20271214 :
    giltAmStichtag .art3_verbotUndDurchsetzung 20271213 = false ∧
    giltAmStichtag .art3_verbotUndDurchsetzung 20271214 = true := by
  decide

/-- **Theorem (Vorab-Geltungsasymmetrie des Art. 39 Abs. 3 im Übergangszeitraum 2024–2027):**
    Für jeden Tag `d` im Übergangszeitraum `13. 12. 2024 ≤ d < 14. 12. 2027` gelten zwar die
    Mitteilungs-, Datenbank-, Leitlinien- und Befugnisübertragungsnormen (`Art. 5 Abs. 3`, `Art. 8`,
    `Art. 9 Abs. 2`, `Art. 11`, `Art. 33`, `Art. 37 Abs. 3`), jedoch nach dem Wortlaut des Art. 39
    Abs. 3 **nicht** deren funktionale Bezugsnormen `Art. 5 Abs. 1` (Benennung der Behörden),
    `Art. 6` (Unionsnetzwerk), `Art. 9 Abs. 1` (Einrichtung der zentralen Anlaufstelle), `Art. 12`
    (zentrales Portal), `Art. 27` (delegierte Zoll-Informationspflichten) und `Art. 36`
    (Anhangsänderung der Hinweisgeber-RL). -/
theorem vorabGeltung_asymmetrie_art39 (d : DatumZahl)
    (h1 : stichtagInkrafttreten ≤ d) (h2 : d < stichtagAllgemeineGeltung) :
    giltAmStichtag .art5Abs3_behoerdenMitteilung d = true ∧
    giltAmStichtag .art5Abs1_behoerdenBenennung d = false ∧
    giltAmStichtag .art8_risikodatenbank d = true ∧
    giltAmStichtag .art12_zentralesPortal d = false ∧
    giltAmStichtag .art9Abs2_uebermittlungUndDvo d = true ∧
    giltAmStichtag .art9Abs1_anlaufstelleEinrichtung d = false ∧
    giltAmStichtag .art33_befugnisuebertragung d = true ∧
    giltAmStichtag .art27_zollDelegiert d = false ∧
    giltAmStichtag .art36_aenderungHinweisgeberAnhang d = false := by
  have hlt : ¬ (stichtagAllgemeineGeltung ≤ d) := Nat.not_le.mpr h2
  simp [giltAmStichtag, geltungsbeginnNormGruppe, imVorabKatalogArt39Abs3, h1, hlt]

/-- Liegt ein vorgegebener Umsetzungs- oder Vorbereitungsstichtag strikt vor dem allgemeinen
    Geltungsbeginn (`14. 12. 2027`)? -/
def fristLiegtVorAllgemeinerGeltung (frist : DatumZahl) : Bool :=
  frist < stichtagAllgemeineGeltung

theorem alleVorbereitungsfristen_vor_allgemeinerGeltung :
    fristLiegtVorAllgemeinerGeltung stichtagBehoerdenMitteilung = true ∧
    fristLiegtVorAllgemeinerGeltung stichtagDatenbankUndLeitlinien = true ∧
    fristLiegtVorAllgemeinerGeltung stichtagSanktionsMitteilung = true := by
  decide

/-! ## 2. Sachlicher Geltungsbereich, Begriffe, Verbot (Art. 1–4) und Endnutzer-Grenze -/

/-- Art des Gegenstands nach Art. 2 Nr. 6–7, ErwG 18 Satz 3 und Art. 38 Abs. 2. -/
inductive ProduktKategorie where
  /-- Gewonnenes Erzeugnis (z. B. Rohstoff, Erz). -/
  | gewonnen
  /-- Geerntetes landwirtschaftliches oder forstwirtschaftliches Erzeugnis. -/
  | geerntet
  /-- Erzeugtes oder hergestelltes End- oder Zwischenprodukt. -/
  | erzeugtOderHergestellt
  /-- Bestandteil / Komponente eines Produkts (Art. 2 Nr. 7–8, ErwG 18). -/
  | bestandteil
  /-- Reine Transportdienstleistung (ErwG 18 Satz 3: ausdrücklich ausgeschlossen). -/
  | transportdienstleistung
  /-- Sonstige Nebendienstleistung zur Gewinnung, Ernte, Erzeugung oder Herstellung
      (Art. 38 Abs. 2: derzeit nicht erfasst; Erweiterungsprüfung bis 14. 12. 2029). -/
  | nebendienstleistung
deriving DecidableEq, Repr

/-- Fällt die Produktkategorie sachlich unter den Produktbegriff (Art. 2 Nr. 6–7, ErwG 18, Art. 38 Abs. 2)? -/
def istErfasstesErzeugnis : ProduktKategorie → Bool
  | .gewonnen | .geerntet | .erzeugtOderHergestellt | .bestandteil => true
  | .transportdienstleistung | .nebendienstleistung => false

/-- Form der eingesetzten Arbeit nach Art. 2 Nr. 1–2 und ErwG 19 (IAO-Übereinkommen Nr. 29 und 105). -/
inductive ZwangsarbeitsForm where
  /-- Keine Zwangsarbeit. -/
  | keine
  /-- Privatwirtschaftliche Zwangsarbeit i. S. d. Art. 2 Abs. 1 IAO Nr. 29. -/
  | privatIao29
  /-- Zwangsarbeit von Kindern (ausdrücklich eingeschlossen in Art. 2 Nr. 1). -/
  | kinderzwangsarbeitIao29
  /-- Von staatlichen Behörden auferlegte Zwangsarbeit i. S. d. Art. 1 IAO Nr. 105 (Art. 2 Nr. 2). -/
  | staatlichAuferlegtIao105
  /-- Ausnahmetatbestand nach Art. 2 Abs. 2 IAO Nr. 29 (reine Militärdienstpflicht, übliche
      Bürgerpflichten, gerichtlich angeordnete Haftarbeit unter öffentlicher Aufsicht ohne
      Überlassung an Private, höhere Gewalt, kleinere Gemeindearbeiten; ErwG 19). -/
  | ausnahmeIao29Art2Abs2
deriving DecidableEq, Repr

/-- Handelt es sich um Zwangsarbeit im Sinne des Art. 2 Nr. 1–2 VO (EU) 2024/3015? -/
def istZwangsarbeitArt2 : ZwangsarbeitsForm → Bool
  | .privatIao29 | .kinderzwangsarbeitIao29 | .staatlichAuferlegtIao105 => true
  | .keine | .ausnahmeIao29Art2Abs2 => false

/-- Handelt es sich um von staatlichen Behörden auferlegte Zwangsarbeit i. S. d. Art. 2 Nr. 2? -/
def istStaatlichAuferlegteZwangsarbeit : ZwangsarbeitsForm → Bool
  | .staatlichAuferlegtIao105 => true
  | _ => false

/-- Markthandlung in Bezug auf das Produkt nach Art. 2 Nr. 4–5, Art. 3 und Art. 4. -/
inductive MarkthandlungArt3 where
  /-- Erstmalige Bereitstellung auf dem Unionsmarkt (Art. 2 Nr. 5, Art. 3). -/
  | inverkehrbringen
  /-- Jede weitere entgeltliche oder unentgeltliche Bereitstellung im Rahmen einer Geschäftstätigkeit
      (Art. 2 Nr. 4, Art. 3). -/
  | bereitstellungAufMarkt
  /-- Überführung in das Zollverfahren „Ausfuhr“ aus dem Unionsmarkt (Art. 2 Nr. 20, 22, Art. 3). -/
  | ausfuhr
  /-- Online- oder sonstiges Fernabsatz-Verkaufsangebot (Art. 4 i. V. m. ErwG 22). -/
  | fernabsatzAngebot
  /-- Reine zollrechtliche Durchfuhr / Lagerung ohne Überlassung zum zollrechtlich freien Verkehr
      und ohne Ausfuhr aus dem Unionsmarkt (Art. 2 Nr. 19–22). -/
  | reineDurchfuhr
deriving DecidableEq, Repr

/-- Unternehmensgröße (nur für Priorisierung Art. 14 Abs. 4, Fristbemessung Art. 18 Abs. 4 /
    Art. 22 Abs. 1 Buchst. b und KMU-Unterstützung Art. 10 relevant — NICHT für das Verbot Art. 3!). -/
inductive Unternehmensgroesse where
  | kmu
  | grossunternehmen
deriving DecidableEq, Repr

/-- Endnutzerkategorie nach Art. 2 Nr. 13 (umfasst sowohl Verbraucher als auch berufliche Endnutzer). -/
inductive EndnutzerArt where
  | verbraucher
  | beruflicherEndnutzer
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des Verbots nach Art. 1–4 VO (EU) 2024/3015. -/
structure VerbotLageArt3 where
  /-- Prüfdatum im Format `JJJJMMTT`. -/
  stichtag : DatumZahl
  /-- Handelt der Betroffene als Wirtschaftsakteur i. S. d. Art. 2 Nr. 9 (im Rahmen einer
      Geschäftstätigkeit / Ausfuhr)? -/
  istWirtschaftsakteur : Bool
  /-- Unternehmensgröße (KMU vs. Großunternehmen — für Art. 3 bewusst unerheblich!). -/
  groesse : Unternehmensgroesse
  /-- Produktkategorie nach Art. 2 Nr. 6–7, ErwG 18, Art. 38 Abs. 2. -/
  kategorie : ProduktKategorie
  /-- Hat das Erzeugnis einen Geldwert und kann Gegenstand von Handelsgeschäften sein (Art. 2 Nr. 6)? -/
  hatGeldwertUndHandelsfaehig : Option Bool
  /-- Art der eingesetzten Arbeit. -/
  zwangsarbeitsForm : ZwangsarbeitsForm
  /-- Kam diese Arbeit auf irgendeiner Stufe der Gewinnung, Ernte, Erzeugung, Herstellung oder
      Be- oder Verarbeitung (ganz oder teilweise) zum Einsatz (Art. 2 Nr. 7)? -/
  aufBeliebigerStufeEingesetzt : Option Bool
  /-- Konkrete Markthandlung. -/
  handlung : MarkthandlungArt3
  /-- Bei `.fernabsatzAngebot` (Art. 4 i. V. m. ErwG 22): Richtet der Wirtschaftsakteur seine
      Tätigkeiten in irgendeiner Weise auf einen Mitgliedstaat aus? (Bloße Website-Zugänglichkeit
      genügt nicht; `none` → `.offen`). -/
  fernabsatzAufMitgliedstaatAusgerichtet : Option Bool
  /-- Hat der Wirtschaftsakteur freiwillige oder anderweitige Sorgfaltspflichten in Bezug auf
      Zwangsarbeit (Art. 2 Nr. 3, Art. 1 Abs. 3) erfüllt? (Beseitigt einen tatsächlichen Art.-3-Verstoß
      nicht!) -/
  sorgfaltspflichtenErfuellt : Bool
deriving DecidableEq, Repr

/-- Prüft, ob die Handlung eine vom Verbot des Art. 3 i. V. m. Art. 4 erfasste Markthandlung darstellt. -/
def markthandlungErfasstArt3Und4 (h : MarkthandlungArt3)
    (fernabsatzAusgerichtet : Option Bool) : Ergebnis :=
  match h with
  | .inverkehrbringen | .bereitstellungAufMarkt | .ausfuhr => .ja
  | .fernabsatzAngebot => vonOption fernabsatzAusgerichtet
  | .reineDurchfuhr => .nein

/-- **Art. 3 i. V. m. Art. 1, 2, 4 und 39:** Verstößt die Handlung des Wirtschaftsakteurs gegen das
    Verbot von in Zwangsarbeit hergestellten Produkten?
    * Vor dem `14. 12. 2027` gilt Art. 3 nicht (`.nein`).
    * Transport- und Nebendienstleistungen fallen nicht unter das Verbot (`.nein`).
    * Die Unternehmensgröße (`kmu` vs. `grossunternehmen`) und die Erfüllung von Sorgfaltspflichten
      (`sorgfaltspflichtenErfuellt`) schließen einen objektiven Verstoß gegen Art. 3 **nicht** aus. -/
def verbotArt3Verletzt (v : VerbotLageArt3) : Ergebnis :=
  if !giltAmStichtag .art3_verbotUndDurchsetzung v.stichtag then .nein
  else if !v.istWirtschaftsakteur then .nein
  else if !istErfasstesErzeugnis v.kategorie then .nein
  else if !istZwangsarbeitArt2 v.zwangsarbeitsForm then .nein
  else
    ergebnisUnd (vonOption v.hatGeldwertUndHandelsfaehig)
      (ergebnisUnd (vonOption v.aufBeliebigerStufeEingesetzt)
        (markthandlungErfasstArt3Und4 v.handlung v.fernabsatzAufMitgliedstaatAusgerichtet))

/-- **Theorem (Keine KMU-Ausnahme im Verbot des Art. 3):**
    Das Verbot des Art. 3 hängt nicht von der Unternehmensgröße ab — KMU und Großunternehmen
    unterliegen ab dem `14. 12. 2027` demselben strikten Produktverbot. -/
theorem verbotArt3_unabhaengig_von_unternehmensgroesse (v : VerbotLageArt3)
    (g : Unternehmensgroesse) :
    verbotArt3Verletzt { v with groesse := g } = verbotArt3Verletzt v := by
  rfl

/-- **Theorem (Keine Sorgfaltspflicht-Einrede bei tatsächlichem Art.-3-Verstoß):**
    Die Durchführung von Sorgfaltspflichten (Art. 2 Nr. 3) schließt einen Verstoß gegen Art. 3
    nicht aus, wenn das Produkt tatsächlich ganz oder teilweise in Zwangsarbeit hergestellt wurde
    (Sorgfaltspflichten wirken im Vorprüfungsstadium nach Art. 17 Abs. 5, nicht als materieller
    Rechtfertigungsgrund gegen Art. 3). -/
theorem verbotArt3_unabhaengig_von_sorgfaltspflichten (v : VerbotLageArt3) (s : Bool) :
    verbotArt3Verletzt { v with sorgfaltspflichtenErfuellt := s } = verbotArt3Verletzt v := by
  rfl

/-- **Theorem (Kleene-Monotonie von `verbotArt3Verletzt`):**
    Werden ungeklärte `Option Bool`-Parameter (`none`) durch konkrete Sachverhaltsfeststellungen
    (`some b`) präzisiert, schlägt ein bereits bestimmtes Ergebnis (`.ja`/`.nein`) niemals um. -/
theorem verbotArt3Verletzt_mono (v₁ v₂ : VerbotLageArt3)
    (hSt : v₁.stichtag = v₂.stichtag)
    (hW : v₁.istWirtschaftsakteur = v₂.istWirtschaftsakteur)
    (hK : v₁.kategorie = v₂.kategorie)
    (hZ : v₁.zwangsarbeitsForm = v₂.zwangsarbeitsForm)
    (hH : v₁.handlung = v₂.handlung)
    (hG : optInfoLeq v₁.hatGeldwertUndHandelsfaehig v₂.hatGeldwertUndHandelsfaehig)
    (hS : optInfoLeq v₁.aufBeliebigerStufeEingesetzt v₂.aufBeliebigerStufeEingesetzt)
    (hF : optInfoLeq v₁.fernabsatzAufMitgliedstaatAusgerichtet
      v₂.fernabsatzAufMitgliedstaatAusgerichtet) :
    ergebnisInfoLeq (verbotArt3Verletzt v₁) (verbotArt3Verletzt v₂) := by
  unfold verbotArt3Verletzt
  rw [← hSt, ← hW, ← hK, ← hZ, ← hH]
  split
  · trivial
  · split
    · trivial
    · split
      · trivial
      · split
        · trivial
        · apply ergebnisUnd_mono (vonOption_mono hG)
          apply ergebnisUnd_mono (vonOption_mono hS)
          cases v₁.handlung <;> simp [markthandlungErfasstArt3Und4]
          · trivial
          · trivial
          · trivial
          · exact vonOption_mono hF
          · trivial

/-- **Art. 1 Abs. 2 i. V. m. Art. 2 Nr. 13 (Endnutzer-Rücknahmegrenze):**
    Darf ein Produkt nach dieser Verordnung vom Unionsmarkt zurückgenommen werden (`Art. 20 Abs. 4
    Buchst. b`), wenn es bereits einen Endnutzer (Verbraucher oder beruflichen Endnutzer) auf dem
    Unionsmarkt erreicht hat?
    * `bereitsBeimEndnutzer = some true` → zwingend `.nein` (Endnutzer-Ausschluss des Art. 1 Abs. 2).
    * `bereitsBeimEndnutzer = some false` → `.ja` (Rücknahme durch Art. 1 Abs. 2 nicht gesperrt).
    * `none` → `.offen`. -/
def ruecknahmeZulaessigArt1Abs2 (_endnutzerTyp : EndnutzerArt)
    (bereitsBeimEndnutzer : Option Bool) : Ergebnis :=
  ergebnisNicht (vonOption bereitsBeimEndnutzer)

theorem ruecknahme_ausgeschlossen_fuer_beide_endnutzertypen (e : EndnutzerArt) :
    ruecknahmeZulaessigArt1Abs2 e (some true) = .nein := by
  rfl

/-- **Art. 1 Abs. 3:** Begründet die Verordnung selbst neue, über bestehendes Unions- oder
    nationales Recht hinausgehende Sorgfaltspflichten? Stets `false`. -/
def begruendetZusaetzlicheSorgfaltspflichtArt1Abs3 : Bool := false

/-! ## 3. Risikodatenbank (Art. 8), Zentrale Anlaufstelle (Art. 9), KMU (Art. 10) und Priorisierung (Art. 14) -/

/-- Sachverhalt zur Zulässigkeit der Veröffentlichung eines Eintrags in der Risikodatenbank nach
    Art. 8 Abs. 1–2. -/
structure DatenbankEintragLageArt8 where
  /-- Stützt sich der Eintrag auf unabhängige und überprüfbare Informationen internationaler
      Organisationen (insb. IAO, VN) oder institutioneller/wissenschaftlicher Einrichtungen? -/
  unabhaengigeUeberpruefbareQuelle : Option Bool
  /-- Werden in dem Eintrag Wirtschaftsakteure direkt namentlich genannt? (Art. 8 Abs. 2 UAbs. 2:
      striktes Veröffentlichungsverbot!). -/
  nenntWirtschaftsakteurDirekt : Bool
  /-- Betrifft der Eintrag einen konkreten Wirtschaftszweig in einem geografischen Gebiet mit
      zuverlässigen, überprüfbaren Beweisen für staatlich auferlegte Zwangsarbeit? -/
  staatlicheZwangsarbeitBelegt : Option Bool
deriving DecidableEq, Repr

/-- **Art. 8 Abs. 2:** Darf der Eintrag in der öffentlichen Risikodatenbank veröffentlicht werden?
    Die direkte Nennung eines Wirtschaftsakteurs sperrt die Veröffentlichung zwingend (`.nein`). -/
def datenbankEintragZulaessigArt8 (d : DatenbankEintragLageArt8) : Ergebnis :=
  if d.nenntWirtschaftsakteurDirekt then .nein
  else vonOption d.unabhaengigeUeberpruefbareQuelle

theorem datenbank_sperrt_direkte_namensnennung (d : DatenbankEintragLageArt8)
    (h : d.nenntWirtschaftsakteurDirekt = true) :
    datenbankEintragZulaessigArt8 d = .nein := by
  simp [datenbankEintragZulaessigArt8, h]

/-- Personentyp des Hinweisübermittlers nach Art. 9 Abs. 2. -/
inductive UebermittlerTypArt9 where
  | natuerlichePerson
  | juristischePerson
  | vereinigungOhneRechtspersoenlichkeit
deriving DecidableEq, Repr

/-- Sachverhalt zur Vorprüfung einer Informationsübermittlung über die zentrale Anlaufstelle
    (Art. 9 Abs. 2–3). -/
structure UebermittlungLageArt9 where
  uebermittler : UebermittlerTypArt9
  /-- Enthält die Übermittlung Angaben zu betroffenen Wirtschaftsakteuren oder Produkten sowie
      Gründe und Nachweise (Art. 9 Abs. 2)? -/
  enthaeltAngabenGruendeNachweise : Option Bool
  /-- Offensichtlich unvollständig (Art. 9 Abs. 3)? -/
  offensichtlichUnvollstaendig : Option Bool
  /-- Offensichtlich unbegründet (Art. 9 Abs. 3)? -/
  offensichtlichUnbegruendet : Option Bool
  /-- Bösgläubig erfolgt (Art. 9 Abs. 3)? -/
  boesglaeubig : Option Bool
deriving DecidableEq, Repr

/-- Ergebnis der Kommissions-Vorprüfung nach Art. 9 Abs. 3. -/
inductive UebermittlungPruefungArt9 where
  /-- Weiterleitung an die nach Art. 15 federführend zuständige Behörde. -/
  | weiterleitenAnFederfuehrendeBehoerde
  /-- Unberücksichtigt lassen wegen offensichtlicher Unvollständigkeit, Unbegründetheit oder
      Bösgläubigkeit. -/
  | unberuecksichtigtLassen
  /-- Bewertung offen (ungeklärte Tatbestandsmerkmale). -/
  | offen
deriving DecidableEq, Repr

/-- **Art. 9 Abs. 2–3:** Bewertet die Kommission eine über die zentrale Anlaufstelle eingereichte
    Übermittlung als weiterleitungsfähig oder lässt sie diese unberücksichtigt? -/
def bewerteUebermittlungArt9 (u : UebermittlungLageArt9) : UebermittlungPruefungArt9 :=
  let ausschluss :=
    ergebnisOder (vonOption u.offensichtlichUnvollstaendig)
      (ergebnisOder (vonOption u.offensichtlichUnbegruendet) (vonOption u.boesglaeubig))
  match ausschluss with
  | .ja => .unberuecksichtigtLassen
  | .offen => .offen
  | .nein =>
    match vonOption u.enthaeltAngabenGruendeNachweise with
    | .ja => .weiterleitenAnFederfuehrendeBehoerde
    | .nein => .unberuecksichtigtLassen
    | .offen => .offen

theorem uebermittlung_boesglaeubig_immer_abgewiesen (u : UebermittlungLageArt9)
    (h : u.boesglaeubig = some true) :
    bewerteUebermittlungArt9 u = .unberuecksichtigtLassen := by
  unfold bewerteUebermittlungArt9
  rw [h]
  rcases u.offensichtlichUnvollstaendig with _ | (_ | _) <;>
    rcases u.offensichtlichUnbegruendet with _ | (_ | _) <;>
    rfl

/-- Sprachfassungslesart zu Art. 14 Abs. 2 Buchst. b:
    DE nennt „die Menge der Produkte“, EN/FR nennen „quantity or volume“ / „la quantité ou le volume“. -/
inductive LesartArt14Abs2b where
  /-- Wortlaut DE: nur Stückzahl / Menge. -/
  | deNurMenge
  /-- Wortlaut EN/FR: Menge oder Volumen. -/
  | enFrMengeOderVolumen
deriving DecidableEq, Repr

/-- Kriterien für die risikobasierte Priorisierung nach Art. 14 Abs. 2 und Abs. 4. -/
structure PriorisierungsLageArt14 where
  /-- Hohes Ausmaß und Schwere der mutmaßlichen Zwangsarbeit (Art. 14 Abs. 2 Buchst. a). -/
  hohesAusmassUndSchwere : Bool
  /-- Verdacht auf von staatlichen Behörden auferlegte Zwangsarbeit (Art. 14 Abs. 2 Buchst. a). -/
  staatlicheZwangsarbeitVerdacht : Bool
  /-- Erhebliche Produktmenge (Stückzahl) auf dem Unionsmarkt (Art. 14 Abs. 2 Buchst. b). -/
  erheblicheMenge : Bool
  /-- Erhebliches Handelsvolumen (Wert/Volumen trotz kleiner Stückzahl, z. B. Großanlagen —
      EN/FR Art. 14 Abs. 2 Buchst. b). -/
  erheblichesVolumen : Bool
  /-- Erheblicher Anteil des verdächtigen Teils am Endprodukt (Art. 14 Abs. 2 Buchst. c). -/
  erheblicherProduktanteil : Bool
  /-- Nähe des Wirtschaftsakteurs zum Risikoort und hohe Hebelwirkung (Art. 14 Abs. 4). -/
  naheAmRisikoUndHoheHebelwirkung : Bool
  /-- Handelt es sich um ein KMU (Art. 14 Abs. 4 Satz 2)? -/
  istKMU : Bool
deriving DecidableEq, Repr

/-- Zählt die erfüllten gesetzlichen Priorisierungskriterien des Art. 14 Abs. 2 (0 bis 4 Punkte,
    wobei staatlich auferlegte Zwangsarbeit als hervorgehobener Unterindikator zu Buchst. a zählt). -/
def priorisierungsPunkteArt14Abs2 (lesart : LesartArt14Abs2b) (p : PriorisierungsLageArt14) : Nat :=
  let bKriterium : Bool :=
    match lesart with
    | .deNurMenge => p.erheblicheMenge
    | .enFrMengeOderVolumen => p.erheblicheMenge || p.erheblichesVolumen
  (if p.hohesAusmassUndSchwere then 1 else 0) +
  (if p.staatlicheZwangsarbeitVerdacht then 1 else 0) +
  (if bKriterium then 1 else 0) +
  (if p.erheblicherProduktanteil then 1 else 0)

/-- **Theorem (DE-vs.-EN/FR-Divergenz in Art. 14 Abs. 2 Buchst. b):**
    Bei kleiner Stückzahl (`erheblicheMenge = false`), aber großem Volumen/Wert
    (`erheblichesVolumen = true`) erhöht die EN/FR-Fassung die Priorisierungspunktzahl um `1`
    gegenüber der engeren DE-Fassung. -/
theorem art14Abs2b_enFr_vs_de_volumen_divergenz (p : PriorisierungsLageArt14)
    (hm : p.erheblicheMenge = false) (hv : p.erheblichesVolumen = true) :
    priorisierungsPunkteArt14Abs2 .enFrMengeOderVolumen p =
      priorisierungsPunkteArt14Abs2 .deNurMenge p + 1 := by
  simp [priorisierungsPunkteArt14Abs2, hm, hv]
  omega

/-! ## 4. Nicht-Leerheits- und Grenzbeispiele -/

/-- Beispiel 1: Eingeführtes Textilprodukt aus staatlich auferlegter Zwangsarbeit am 14. 12. 2027
    trotz KMU-Status und erfüllter Sorgfaltspflichten → Verstoß nach Art. 3 (`.ja`). -/
def beispielVerstossKmuMitSorgfalt : VerbotLageArt3 where
  stichtag := 20271214
  istWirtschaftsakteur := true
  groesse := .kmu
  kategorie := .erzeugtOderHergestellt
  hatGeldwertUndHandelsfaehig := some true
  zwangsarbeitsForm := .staatlichAuferlegtIao105
  aufBeliebigerStufeEingesetzt := some true
  handlung := .inverkehrbringen
  fernabsatzAufMitgliedstaatAusgerichtet := none
  sorgfaltspflichtenErfuellt := true

/-- Beispiel 2: Identisches Produkt einen Tag vor Geltungsbeginn (`13. 12. 2027`) → `.nein`. -/
def beispielVorGeltungsbeginn : VerbotLageArt3 :=
  { beispielVerstossKmuMitSorgfalt with stichtag := 20271213 }

/-- Beispiel 3: Transportdienstleistung (ErwG 18 Satz 3) → nicht erfasst (`.nein`). -/
def beispielTransportdienstleistung : VerbotLageArt3 :=
  { beispielVerstossKmuMitSorgfalt with kategorie := .transportdienstleistung }

/-- Beispiel 4: Online-Angebot mit bloßer Website-Zugänglichkeit ohne Ausrichtung auf einen
    Mitgliedstaat (Art. 4 i. V. m. ErwG 22) → `.nein`; bei ungeklärter Ausrichtung → `.offen`. -/
def beispielFernabsatzOhneAusrichtung : VerbotLageArt3 :=
  { beispielVerstossKmuMitSorgfalt with
      handlung := .fernabsatzAngebot
      fernabsatzAufMitgliedstaatAusgerichtet := some false }

def beispielFernabsatzOffen : VerbotLageArt3 :=
  { beispielVerstossKmuMitSorgfalt with
      handlung := .fernabsatzAngebot
      fernabsatzAufMitgliedstaatAusgerichtet := none }

theorem beispiele_art3_auswertung :
    verbotArt3Verletzt beispielVerstossKmuMitSorgfalt = .ja ∧
    verbotArt3Verletzt beispielVorGeltungsbeginn = .nein ∧
    verbotArt3Verletzt beispielTransportdienstleistung = .nein ∧
    verbotArt3Verletzt beispielFernabsatzOhneAusrichtung = .nein ∧
    verbotArt3Verletzt beispielFernabsatzOffen = .offen := by
  decide

end EuLawLean.Zwangsarbeit
