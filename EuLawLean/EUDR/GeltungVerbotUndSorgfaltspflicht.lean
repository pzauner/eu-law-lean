import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# EUDR / Entwaldungsverordnung: Geltung, Verbot, Akteure, Sorgfaltspflicht und Geltungsaufschübe (Art. 1–13, 37–38 & Anhänge I–III VO (EU) 2023/1115)

Rechtsakt und Fassungen:
* **Verordnung (EU) 2023/1115** des Europäischen Parlaments und des Rates vom 31. Mai 2023 über die
  Bereitstellung bestimmter Rohstoffe und Erzeugnisse, die mit Entwaldung und Waldschädigung in
  Verbindung stehen, auf dem Unionsmarkt und ihre Ausfuhr aus der Union sowie zur Aufhebung der
  Verordnung (EU) Nr. 995/2010 (EUDR / Entwaldungsverordnung).
* **Konsolidierte Fassung vom 18. 9. 2026 (`02023R1115-20260918`)** — per Live-CELLAR-SPARQL als
  aktuellste Konsolidierung verifiziert — nach drei Änderungsrechtsakten und zwei deutschen
  Berichtigungen:
  1. `VO (EU) 2024/3234` vom 19. 12. 2024 (ABl. L, 2024/3234, 23. 12. 2024; `32024R3234`): erster
     12-Monats-Aufschub des Geltungsbeginns (`30. 12. 2025` / `30. 6. 2026`) und 6-Monats-Aufschub
     der Benchmarking-Liste (`30. 6. 2025`);
  2. `VO (EU) 2025/2650` vom 19. 12. 2025 (ABl. L, 2025/2650, 23. 12. 2025; `32025R2650`): zweiter
     12-Monats-Aufschub (`30. 12. 2026` / `30. 6. 2027` mit neuem Niederlassungsstichtag
     `31. 12. 2024`), Einführung der Kategorien „Kleinst- oder Kleinprimärerzeuger“ (Art. 2 Nr. 15a,
     Art. 4a, Anhang III) und „nachgelagerter Marktteilnehmer“ (Art. 2 Nr. 15b, Art. 5), Streichung
     von `ex 49` (Bücher/Druckerzeugnisse) in Anhang I sowie Verschiebung von EU CSW-CERTEX auf den
     `1. 12. 2029`;
  3. `DelVO (EU) 2026/2102` der Kommission vom 13. 7. 2026 (ABl. L, 2026/2102, 17. 9. 2026, in Kraft
     seit `18. 9. 2026`; `32026R2102`): umfassende Anpassung von Anhang I (Anmerkungen 1–5 zu
     Artenabgrenzung und Muster- bzw. Prüfausnahmen, Streichung von Rinderhäuten und -leder `ex 4101/4104/4107`,
     Kautschuk-Förderbändern `ex 4010`/`ex 4016`, Saat-Soja `1201 10` und Kfz- bzw. Flugzeugsitzen
     `9401 10/20`, Präzisierung der Einweg- und Mehrweg-Verpackungsausnahmen in `ex 4401`, `ex 4405`,
     `ex 4415`, `ex 4416` und `ex 48`, sowie Aufnahme neuer Positionen wie gefrorene Rinderzungen
     `ex 0206 21 00`, löslicher Kaffee `2101 11 00` und 16 Ölpalme-Oleochemikalien mit gesondertem
     Geltungsbeginn ab **`30. Dezember 2027`**).
  4. Deutsche Berichtigungen `32023R1115R(02)` (ABl. L, 2025/90188, 28. 2. 2025: „Richtlinie
     2013/34/EU“ statt „Verordnung 2013/34/EU“ in Art. 38 Abs. 3) und `32025R2650R(01)` (ABl. L,
     2026/90111, 12. 2. 2026: Relativsatz in Art. 2 Nr. 15b). Die weiteren Berichtigungen
     `32023R1115R(01)` (PL/SV), `R(03)` (LT), `R(04)` (ES), `R(05)` (CS), `32025R2650R(02)` (CS)
     und `32026R2102R(01)` (CS) betreffen nicht die deutsche Fassung.
* **Amtsblatt-Erstfassung vom 9. 6. 2023 (`32023R1115`)** für Ursprungsstichtage und
  Erwägungsgründe.

Modelliert:
* **Art. 1, Art. 2 Nr. 1–2 & Anhang I (i. d. F. `DelVO (EU) 2026/2102`):** Alle sieben relevanten
  Rohstoffe (`Rinder`, `Kakao`, `Kaffee`, `Ölpalme`, `Kautschuk`, `Soja`, `Holz`), allgemeine
  Lebenszyklus-Abfallausnahme mit Gegenausnahme für Nicht-Abfall-Nebenprodukte, Arten- und
  Materialgrenzen (Anmerkungen 1–4: Gattung `Bos`, `Elaeis spp.`, `Hevea brasiliensis`, Ausschluss
  von Bambus/Rattan), Muster- bzw. Prüfausnahme (Anmerkung 5), Arzneimittel-Ausnahme bei Ölpalme-Derivaten,
  Altpapier- bzw. Wiedergewinnungs- und Second-hand-Ausnahmen, differenzierte Verpackungsausnahmen
  (eigenständige Ware vs. Einwegverpackung vs. wiederverwendbare Verpackung vor/ab Erstverwendung),
  gestrichene Positionen (`ex 49`, Leder `ex 4101–4107`) sowie neue Positionen mit Stichtag
  `30. 12. 2027`.
* **Art. 2 Nr. 13 & Art. 3:** Stichtag `31. Dezember 2020` (`20201231`) für Entwaldungsfreiheit
  (sowie Waldschädigungsfreiheit speziell für Holz), Inverkehrbringens-, Bereitstellungs- und
  Ausfuhrverbot (entwaldungsfrei ∧ rechtskonform im Erzeugerland ∧ Sorgfaltserklärung bzw.
  vereinfachte Erklärung) samt FLEGT-Legalitätsfiktion nach Art. 10 Abs. 3.
  * **Art. 2 Nr. 15, 15a, 15b, 17, 24, 30 & Art. 4–7 (nach Reform `VO (EU) 2025/2650`):**
    Marktteilnehmer, Kleinst- oder Kleinprimärerzeuger (inkl. Sparten-Nachweisausnahme nach
    RL 2013/34/EU, einmalige vereinfachte Erklärung, Datenbank-Befreiung nach Art. 4a Abs. 4,
    Postanschrift-Alternative nach Art. 4a Abs. 5 und Fortgeltung von Art. 11 Abs. 2 sowie
    Art. 12 Abs. 3 für Nicht-KMU-Gesamtunternehmen), nachgelagerte Marktteilnehmer (mit expliziter
    **DE vs. EN/FR-Sprachlesart** zu „all of which“ / „faisant tous l’objet“ in Art. 2 Nr. 15b und
    unbekannter Vorproduktabdeckung), Händler (Differenzierung KMU vs. Nicht-KMU in Art. 5 Abs. 2
    und Abs. 6 inkl. getrennter Vorab-Unterrichtungspflicht nach Art. 5 Abs. 6 Satz 1,
    Referenznummern-Erfassung nach Art. 5 Abs. 3 Buchst. a sowie Abgrenzung reiner Übergangsware
    mit Herkunftsnachweis gegenüber Mischchargen), Bevollmächtigte (Art. 6 Abs. 1–3 inkl.
    Voraussetzungen des Abs. 2–3), Drittlands-Zurechnung (Art. 7) sowie die Adressatenlücke bei
    nachträglicher Nichtkonformitätsmeldung für die Ausfuhr nach Art. 269 UZK zuvor zum freien
    Verkehr überlassener Drittlandsware (Art. 4 Abs. 5 Satz 2, Art. 5 Abs. 5 Satz 2 vs.
    Art. 5 Abs. 6 Satz 1; in Abgrenzung zur EUDR-freien zollrechtlichen Wiederausfuhr von
    Nicht-Unionsware nach Art. 270 UZK).
  * **Art. 8–13:** Dreistufige Sorgfaltspflicht (Informationen nach Art. 9 inkl. exakter
    ganzzahliger **4-ha-Polygonschwelle** `> 40 000 m²` mit 6 Dezimalstellen, Rinder-Ausnahme nach
    Art. 2 Nr. 28 und ehrlichen `Option`-Eingaben für unbekannte Standortbefunde; Risikobewertung
    Art. 10; Risikominderung Art. 11 inkl. getrennter Nicht-KMU-Kontrollen nach Art. 11 Abs. 2;
    Sorgfaltspflichtregelung und jährliche öffentliche Berichterstattung Art. 12 Abs. 3;
    5-Jahres-Aufbewahrungspflicht) sowie vereinfachte Sorgfaltspflicht nach Art. 13 (Befreiung nur
    von Art. 10 und 11, nicht von Art. 12 Abs. 3!) samt zwingender Rückfallklausel (Abs. 2).
  * **Art. 37–38:** Vollständige Chronologie aller vier Gesetzesfassungen (`32023R1115` →
    `32024R3234` → `32025R2650` → `32026R2102`), einschließlich fassungsscharfer Begrenzung der
    Sonderregel für natürliche Personen in Art. 38 Abs. 3 auf `VO (EU) 2025/2650`, der
    Geschäftsvorgangs-Differenzierung (`ErstmaligesInverkehrbringen` vs. `Bereitstellung` vs.
    `Ausfuhr`) samt Art.-3-Verknüpfung in Art. 37 Abs. 3, der ausdrücklichen **Doppellesart zur
    Stichtagsgrenze am `31. Dezember 2029`** (Wortlautlesart `.wortlautInklusiv` mit eintägiger
    Überlappung zwischen Art. 37 Abs. 2 „bis zum“ und Art. 37 Abs. 3 „ab dem“ gegenüber der
    Verwaltungspraxis der Kommissionsleitlinie `C/2026/3896` `.kommissionsleitlinieExklusiv` mit
    nahtlosem Übergang ohne Überlappung) sowie des Ausschlusses nachgelagerter KMU-Marktteilnehmer
    und KMU-Händler vom Aufschub bis `30. Juni 2027` in Art. 38 Abs. 3.

Nicht modelliert:
* Einzelne forstökologische Begriffsmerkmale wie die Baumhöhen- bzw. Überschirmungsmessung (Art. 2 Nr. 4
  und Nr. 12: > 0,5 ha, > 5 m, > 10 % Überschirmung) und konkrete nationale Rechtsvorschriften des
  Erzeugerlandes nach Art. 2 Nr. 40 Buchst. a–h (werden ehrlich als `Option Bool` übergeben).
* Technische Datenformate und Notfallregelungen des Informationssystems nach DVO (EU) 2024/3084
  i. d. F. DVO (EU) 2026/1565.
* Alle Einzel-KN-Codes in Anhang I jenseits der systematisch relevanten Kategorien und
  Ausnahmetatbestände.
-/

namespace EuLawLean.EUDR

open EuLawLean

/-! ## Rechtsakt-Definitionen und zentrale Stichtage -/

/-- Verordnung (EU) 2023/1115 (EUDR), konsolidierte Fassung vom 18. 9. 2026. -/
def eudrVO : Rechtsakt where
  celex := "02023R1115-20260918"
  kurz := "EUDR"
  titel := "Verordnung (EU) 2023/1115 über die Bereitstellung bestimmter Rohstoffe und Erzeugnisse, \
    die mit Entwaldung und Waldschädigung in Verbindung stehen, auf dem Unionsmarkt und ihre \
    Ausfuhr aus der Union sowie zur Aufhebung der Verordnung (EU) Nr. 995/2010"
  fassung := "Konsolidierte Fassung vom 18. 9. 2026 (nach VO (EU) 2024/3234, VO (EU) 2025/2650, \
    DelVO (EU) 2026/2102 sowie Berichtigungen ABl. L 90188/2025 und L 90111/2026)"

/-- Verordnung (EU) 2023/1115 (EUDR), Amtsblatt-Erstfassung vom 9. 6. 2023. -/
def eudrVO_erstfassung : Rechtsakt where
  celex := "32023R1115"
  kurz := "EUDR (Erstfassung)"
  titel := "Verordnung (EU) 2023/1115 (ABl. L 150 vom 9. 6. 2023, S. 206)"
  fassung := "Amtsblatt-Erstfassung vom 9. 6. 2023"

/-- Kalenderdatum im kompakten ISO-Format `YYYYMMDD` (z. B. `20201231` = 31. Dezember 2020),
    entsprechend der Repository-Konvention aus `EuLawLean.DSGVO.FristenUndAuskunft`. -/
abbrev DatumZahl := Nat

/-- Art. 2 Nr. 13: Entwaldungs- und Waldschädigungsstichtag: **31. Dezember 2020**. -/
def stichtagEntwaldung : DatumZahl := 20201231

/-- Art. 38 Abs. 1: Inkrafttreten am 20. Tag nach Veröffentlichung am 9. Juni 2023:
    **29. Juni 2023**. -/
def stichtagInkrafttreten : DatumZahl := 20230629

/-- Art. 38 Abs. 2 (Erstfassung `32023R1115`): ursprünglicher allgemeiner Geltungsbeginn
    **30. Dezember 2024**. -/
def stichtagGeltungAllgemein2023 : DatumZahl := 20241230

/-- Art. 38 Abs. 3 (Erstfassung `32023R1115`): ursprünglicher KMU-Geltungsbeginn
    **30. Juni 2025**. -/
def stichtagGeltungKlein2023 : DatumZahl := 20250630

/-- Art. 38 Abs. 2 (i. d. F. `VO (EU) 2024/3234`): erster aufgeschobener Geltungsbeginn
    **30. Dezember 2025**. -/
def stichtagGeltungAllgemein2024 : DatumZahl := 20251230

/-- Art. 38 Abs. 3 (i. d. F. `VO (EU) 2024/3234`): erster aufgeschobener KMU-Geltungsbeginn
    **30. Juni 2026**. -/
def stichtagGeltungKlein2024 : DatumZahl := 20260630

/-- Art. 38 Abs. 2 (i. d. F. `VO (EU) 2025/2650` / `02023R1115-20260918`): geltender allgemeiner
    Geltungsbeginn **30. Dezember 2026**. -/
def stichtagGeltungAllgemein : DatumZahl := 20261230

/-- Art. 38 Abs. 3 (i. d. F. `VO (EU) 2025/2650` / `02023R1115-20260918`): geltender
    Geltungsbeginn für Kleinst- und Kleinunternehmen (außer Anhang VO 995/2010):
    **30. Juni 2027**. -/
def stichtagGeltungKlein : DatumZahl := 20270630

/-- Art. 38 Abs. 3 (i. d. F. `VO (EU) 2025/2650`): Stichtag der Niederlassung als Kleinst- oder
    Kleinunternehmen: **31. Dezember 2024** (zuvor `31. Dezember 2020`). -/
def stichtagNiederlassungKleinAktuell : DatumZahl := 20241231

/-- Anhang I i. d. F. `DelVO (EU) 2026/2102` (in Kraft seit **18. September 2026**): gesonderter
    Geltungsbeginn für neu aufgenommene Erzeugniskategorien (u. a. gefrorene Rinderzungen
    `ex 0206 21 00`, löslicher Kaffee `2101 11 00` und 16 Ölpalme-Oleochemikalien):
    **30. Dezember 2027**. -/
def stichtagAnhangINeu2026 : DatumZahl := 20271230

/-- `DelVO (EU) 2026/2102` Art. 2: Inkrafttreten am Tag nach Veröffentlichung am 17. September 2026:
    **18. September 2026**. -/
def stichtagInkrafttreten2026_2102 : DatumZahl := 20260918

/-- Art. 37 Abs. 2–3 (i. d. F. `VO (EU) 2025/2650`): Übergangsstichtag für vor dem 29. Juni 2023
    erzeugtes Holz (VO (EU) Nr. 995/2010 vs. Art. 3 EUDR): **31. Dezember 2029**. -/
def stichtagUebergangAltholz : DatumZahl := 20291231

/-- Art. 2 Nr. 28: Polygonschwelle für Grundstücksflächen in Quadratmetern (`4 ha = 40 000 m²`).
    Strenge Überschreitung (`> 40 000 m²`) löst die Polygonpflicht aus. -/
def polygonSchwelleQm : Nat := 40000

/-- Art. 2 Nr. 28: Mindestanzahl an Dezimalstellen für Breiten- und Längengradkoordinaten (`6`). -/
def mindestDezimalstellenKoordinaten : Nat := 6

/-- Art. 4 Abs. 3, Art. 5 Abs. 4, Art. 9 Abs. 1, Art. 12 Abs. 2 und Abs. 5:
    Aufbewahrungsfrist für Sorgfaltserklärungen und Unterlagen in Jahren (`5`). -/
def aufbewahrungsfristJahre : Nat := 5

/-! ## Dreiwertige Kleene-Hilfsfunktionen für `Ergebnis` -/

/-- Dreiwertige Konjunktion: `.nein` dominiert, `.ja` nur wenn beide `.ja`, sonst `.offen`. -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion: `.ja` dominiert, `.nein` nur wenn beide `.nein`, sonst `.offen`. -/
def ergebnisOder : Ergebnis → Ergebnis → Ergebnis
  | .ja, _ => .ja
  | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation: vertauscht `.ja` und `.nein`, bewahrt `.offen`. -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Konvertiert `Bool` in ein bestimmtes `Ergebnis`. -/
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

/-- Informationsordnung auf `Ergebnis`: `.offen` ist informationsärmer als `.ja` und `.nein`. -/
def ergebnisInfoLe (a b : Ergebnis) : Prop :=
  a = .offen ∨ a = b

theorem ergebnisUnd_eq_ja (a b : Ergebnis) :
    ergebnisUnd a b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> simp [ergebnisUnd]

theorem ergebnisOder_eq_ja (a b : Ergebnis) :
    ergebnisOder a b = .ja ↔ a = .ja ∨ b = .ja := by
  cases a <;> cases b <;> simp [ergebnisOder]

theorem ergebnisUnd_monoton {a₁ a₂ b₁ b₂ : Ergebnis}
    (ha : ergebnisInfoLe a₁ a₂) (hb : ergebnisInfoLe b₁ b₂) :
    ergebnisInfoLe (ergebnisUnd a₁ b₁) (ergebnisUnd a₂ b₂) := by
  cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;> simp_all [ergebnisInfoLe, ergebnisUnd]

theorem ergebnisOder_monoton {a₁ a₂ b₁ b₂ : Ergebnis}
    (ha : ergebnisInfoLe a₁ a₂) (hb : ergebnisInfoLe b₁ b₂) :
    ergebnisInfoLe (ergebnisOder a₁ b₁) (ergebnisOder a₂ b₂) := by
  cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;> simp_all [ergebnisInfoLe, ergebnisOder]

/-! ## Wörtliche Zitate (`02023R1115-20260918`, `32023R1115`, `32024R3234`, `32025R2650`, `32026R2102`) -/

def art1_1 : Zitat := zitat "02023R1115-20260918" "Art. 1 Abs. 1"
  "Diese Verordnung enthält Vorschriften für das Inverkehrbringen und die Bereitstellung auf dem \
  Unionsmarkt sowie für die Ausfuhr aus der Union von relevanten Erzeugnissen gemäß Anhang I, die \
  relevante Rohstoffe, nämlich Rinder, Kakao, Kaffee, Ölpalme, Kautschuk, Soja und Holz enthalten, \
  mit diesen gefüttert wurden oder unter deren Verwendung hergestellt wurden,"

def art1_2 : Zitat := zitat "02023R1115-20260918" "Art. 1 Abs. 2"
  "Abgesehen von der Regelung des Artikels 37 Absatz 3 gilt diese Verordnung nicht für die in \
  Anhang I aufgeführten relevanten Erzeugnisse, die vor dem in Artikel 38 Absatz 1 genannten Datum \
  erzeugt wurden."

def art2_13 : Zitat := zitat "02023R1115-20260918" "Art. 2 Nr. 13"
  "„entwaldungsfrei“ die Tatsache, a) dass die relevanten Erzeugnisse relevante Rohstoffe \
  enthalten, mit diesen gefüttert wurden oder unter deren Verwendung hergestellt wurden, die auf \
  Flächen erzeugt wurden, die nach dem 31. Dezember 2020 nicht entwaldet wurden, und b) im Fall \
  relevanter Erzeugnisse, die Holz enthalten oder unter Verwendung von Holz hergestellt wurden — \
  dass das Holz aus dem Wald geschlagen wurde, ohne dass es dort nach dem 31. Dezember 2020 zu \
  Waldschädigung gekommen ist;"

def art2_15 : Zitat := zitat "02023R1115-20260918" "Art. 2 Nr. 15"
  "„Marktteilnehmer“ jede natürliche oder juristische Person, die im Rahmen einer gewerblichen \
  Tätigkeit relevante Erzeugnisse in Verkehr bringt oder ausführt, ausgenommen nachgelagerte \
  Marktteilnehmer;"

def art2_15a : Zitat := zitat "02023R1115-20260918" "Art. 2 Nr. 15a"
  "„Kleinst- oder Kleinprimärerzeuger“ Marktteilnehmer jeglicher Rechtsform, bei denen es sich um \
  natürliche Personen oder Kleinstunternehmen oder kleine Unternehmen im Sinne von Artikel 3 \
  Absatz 1 bzw. Artikel 3 Absatz 2 Unterabsatz 1 der Richtlinie 2013/34/EU des Europäischen \
  Parlaments und des Rates"

def art2_15b : Zitat := zitat "02023R1115-20260918" "Art. 2 Nr. 15b"
  "„nachgelagerter Marktteilnehmer“ jede natürliche oder juristische Person, die im Rahmen einer \
  gewerblichen Tätigkeit relevante Erzeugnisse in Verkehr bringt oder ausführt, die unter \
  Verwendung relevanter Erzeugnisse hergestellt wurden, die Gegenstand einer Sorgfaltserklärung \
  oder einer vereinfachten Erklärung sind;"

def art2_17 : Zitat := zitat "02023R1115-20260918" "Art. 2 Nr. 17"
  "„Händler“ jede Person in der Lieferkette mit Ausnahme des Marktteilnehmers oder nachgelagerten \
  Marktteilnehmers, die im Rahmen einer gewerblichen Tätigkeit relevante Erzeugnisse auf dem Markt \
  bereitstellt;"

def art2_24_erzeugerland : Zitat := zitat "02023R1115-20260918" "Art. 2 Nr. 24"
  "„Erzeugerland“ das Land oder Gebiet, in dem die relevanten Rohstoffe oder die relevanten \
  Rohstoffe, die bei der Erzeugung eines Erzeugnisses verwendet wurden oder darin enthalten sind, \
  erzeugt wurden;"

def art2_28 : Zitat := zitat "02023R1115-20260918" "Art. 2 Nr. 28"
  "„Geolokalisierung“ die geografische Lage eines Grundstücks, angegeben durch Breiten- und \
  Längenkoordinaten in Form von mindestens einem Breitengrad- und einem Längengradwert und unter \
  Verwendung von mindestens sechs Dezimalstellen; bei Grundstücken mit einer Fläche von mehr als \
  vier Hektar, die für die Erzeugung der anderen relevanten Rohstoffen als Rinder genutzt werden, \
  wird dies in Gestalt von Polygonen, unter Verwendung von genügend Breitengrad- und \
  Längengradwerten angegeben, um den Umriss jedes Grundstücks zu beschreiben;"

def art3 : Zitat := zitat "02023R1115-20260918" "Art. 3"
  "Relevante Rohstoffe und relevante Erzeugnisse dürfen nur dann in Verkehr gebracht oder auf dem \
  Markt bereitgestellt oder ausgeführt werden, wenn alle folgenden Voraussetzungen erfüllt sind: \
  a) sie sind entwaldungsfrei, b) sie wurden gemäß den einschlägigen Rechtsvorschriften des \
  Erzeugerlandes erzeugt und c) für sie liegt eine Sorgfaltserklärung oder eine vereinfachte \
  Erklärung gemäß den einschlägigen Bestimmungen dieser Verordnung vor."

def art4_2 : Zitat := zitat "02023R1115-20260918" "Art. 4 Abs. 2"
  "Ohne vorherige Vorlage einer Sorgfaltserklärung dürfen Marktteilnehmer keine relevanten \
  Erzeugnisse in Verkehr bringen oder ausführen."

def art4_3 : Zitat := zitat "02023R1115-20260918" "Art. 4 Abs. 3"
  "Die Marktteilnehmer bewahren die Sorgfaltserklärungen für einen Zeitraum von fünf Jahren ab \
  dem Zeitpunkt der Übermittlung der Erklärung über das Informationssystem gemäß Artikel 33 auf."

def art4_5_ausfuhr : Zitat := zitat "02023R1115-20260918" "Art. 4 Abs. 5"
  "Bei Ausfuhren unterrichten die Marktteilnehmer die zuständige Behörde des Mitgliedstaats, der \
  das Erzeugerland ist."

def art4_7 : Zitat := zitat "02023R1115-20260918" "Art. 4 Abs. 7"
  "Die Marktteilnehmer teilen den nachgelagerten Marktteilnehmern und Händlern der nachgelagerten \
  Lieferkette für die in Verkehr gebrachten oder ausgeführten relevanten Erzeugnisse die \
  Referenznummern der Sorgfaltserklärungen oder gegebenenfalls die diesen Erzeugnissen \
  zugewiesenen Identifikationsnummern mit."

def art4a_1_2 : Zitat := zitat "02023R1115-20260918" "Art. 4a Abs. 1–2"
  "(1) Die Verpflichtungen gemäß Artikel 4 Absatz 2, Artikel 4 Absatz 3 Satz 2 und Artikel 4 \
  Absatz 4 Buchstabe c gelten nicht für Kleinst- oder Kleinprimärerzeuger. (2) Kleinst- oder \
  Kleinprimärerzeuger übermitteln eine einmalige vereinfachte Erklärung über das in Artikel 33 \
  genannte Informationssystem, bevor sie relevante Erzeugnisse in Verkehr bringen oder ausführen."

def art4a_4_5 : Zitat := zitat "02023R1115-20260918" "Art. 4a Abs. 4–5"
  "Der Kleinst- oder Kleinprimärerzeuger darf die relevanten Erzeugnisse erst auf dem Unionsmarkt \
  in Verkehr bringen oder aus diesem ausführen, nachdem ihm eine Identifikationsnummer zugewiesen \
  wurde. (5) Bei Kleinst- oder Kleinprimärerzeugern kann die Geolokalisierung gemäß Artikel 9 \
  Absatz 1 Buchstabe d durch die Postanschrift aller Grundstücke oder die Postanschrift des \
  Betriebs ersetzt werden,"

def art5_1_2 : Zitat := zitat "02023R1115-20260918" "Art. 5 Abs. 1–2"
  "(1) Nachgelagerte Marktteilnehmer und Händler dürfen relevante Erzeugnisse nur dann in Verkehr \
  bringen, auf dem Markt bereitstellen oder ausführen, wenn sie im Besitz der nach Absatz 3 \
  erforderlichen Informationen sind. (2) Nachgelagerte Marktteilnehmer, die keine KMU sind (im \
  Folgenden „nachgelagerte nicht-KMU-Marktteilnehmer“) und Händler, die keine KMU sind (im \
  Folgenden „nicht-KMU-Händler“), müssen sich in dem in Artikel 33 genannten Informationssystem \
  registrieren, bevor sie relevante Erzeugnisse in Verkehr bringen, auf dem Markt bereitstellen \
  oder ausführen."

def art5_3_a : Zitat := zitat "02023R1115-20260918" "Art. 5 Abs. 3 Buchst. a"
  "sowie die Referenznummern der Sorgfaltserklärungen oder die Identifikationsnummern, die diesen \
  Erzeugnissen zugewiesen wurden, und zwar nur, sofern ihr Lieferant ein Marktteilnehmer ist;"

def art5_5_ausfuhr : Zitat := zitat "02023R1115-20260918" "Art. 5 Abs. 5"
  "Bei Ausfuhren unterrichten die nachgelagerten Marktteilnehmer die zuständige Behörde des \
  Mitgliedstaats, der das Erzeugerland ist."

def art5_6_unterrichtung : Zitat := zitat "02023R1115-20260918" "Art. 5 Abs. 6"
  "Erhalten nachgelagerte nicht-KMU-Marktteilnehmer und nicht-KMU-Händler vor dem Inverkehrbringen \
  oder der Bereitstellung auf dem Markt oder der Ausfuhr einschlägige Informationen darüber oder \
  werden davon in Kenntnis gesetzt, dass ein relevantes Erzeugnis nicht den Anforderungen dieser \
  Verordnung entspricht, so unterrichten sie unverzüglich die zuständigen Behörden der \
  Mitgliedstaaten, auf deren Markt sie beabsichtigen, das relevante Erzeugnis in Verkehr zu bringen \
  oder bereitzustellen oder aus denen sie beabsichtigen, die relevanten Erzeugnisse auszuführen."

def art5_6 : Zitat := zitat "02023R1115-20260918" "Art. 5 Abs. 6"
  "Im Falle begründeter Bedenken überprüfen sie, ob die Sorgfaltspflicht erfüllt wurde und kein \
  oder nur ein vernachlässigbares Risiko festgestellt wurde. Sie dürfen keine relevanten \
  Erzeugnisse in Verkehr bringen, bereitstellen oder ausführen, es sei denn, die Überprüfung \
  ergibt, dass kein oder nur ein vernachlässigbares Risiko der Nichtkonformität besteht."

def art6_1 : Zitat := zitat "02023R1115-20260918" "Art. 6 Abs. 1"
  "Marktteilnehmer können einen Bevollmächtigten beauftragen, die Sorgfaltserklärung gemäß \
  Artikel 4 Absatz 2 oder eine vereinfachte Erklärung gemäß Artikel 4a Absatz 2 in ihrem Namen zu \
  übermitteln. In diesem Fall behält der Marktteilnehmer die Verantwortung dafür, dass die \
  relevanten Erzeugnisse Artikel 3 entsprechen."

def art6_3_bevollmaechtigter : Zitat := zitat "02023R1115-20260918" "Art. 6 Abs. 3"
  "Ein Markteilnehmer, bei dem es sich um eine natürliche Person oder ein Kleinstunternehmen \
  handelt, kann den nächsten nachgelagerten Marktteilnehmer oder Händler der nachgelagerten \
  Lieferkette, bei dem es sich nicht um eine natürliche Person oder ein Kleinstunternehmen \
  handelt, beauftragen, als Bevollmächtigter zu fungieren."

def art7 : Zitat := zitat "02023R1115-20260918" "Art. 7"
  "Wenn eine außerhalb der Union niedergelassene natürliche oder juristische Person relevante \
  Erzeugnisse in Verkehr bringt, gilt die erste in der Union niedergelassene natürliche oder \
  juristische Person, die diese relevanten Erzeugnisse auf dem Markt bereitstellt, als \
  Marktteilnehmer im Sinne dieser Verordnung."

def art8_2 : Zitat := zitat "02023R1115-20260918" "Art. 8 Abs. 2"
  "Die Sorgfaltspflicht umfasst Folgendes: a) die Sammlung von Informationen, Daten und \
  Unterlagen, die erforderlich sind, um die Anforderungen gemäß Artikel 9 zu erfüllen; b) \
  Maßnahmen zur Risikobewertung gemäß Artikel 10; c) Maßnahmen zur Risikominderung gemäß \
  Artikel 11."

def art10_1_3 : Zitat := zitat "02023R1115-20260918" "Art. 10 Abs. 1"
  "Marktteilnehmer dürfen die relevanten Erzeugnisse weder in Verkehr bringen noch ausführen, es \
  sei denn, die Risikobewertung ergibt, dass kein oder nur ein vernachlässigbares Risiko dahin \
  gehend besteht, dass die relevanten Erzeugnisse nichtkonform sind."

def art10_3_flegt : Zitat := zitat "02023R1115-20260918" "Art. 10 Abs. 3"
  "Holzerzeugnisse, die in den Anwendungsbereich der Verordnung (EG) Nr. 2173/2005 fallen und \
  über eine gültige FLEGT-Genehmigung im Rahmen eines bestehenden Genehmigungssystems verfügen, \
  gelten als Artikel 3 Buchstabe b der vorliegenden Verordnung entsprechend."

def art11_2 : Zitat := zitat "02023R1115-20260918" "Art. 11 Abs. 2"
  "für nicht-KMU-Marktteilnehmer einschließlich der Benennung eines Compliance-Beauftragten auf \
  der Führungsebene; b) eine unabhängige Prüfstelle zur Überprüfung der unter Buchstabe a \
  genannten internen Strategien, Kontrollen und Verfahren für alle nicht-KMU-Marktteilnehmer."

def art12_3 : Zitat := zitat "02023R1115-20260918" "Art. 12 Abs. 3"
  "Marktteilnehmer, die nicht in die Kategorien KMU, einschließlich Kleinstunternehmen oder \
  natürliche Person fallen, berichten jährlich öffentlich (auch im Internet) zugänglich und \
  möglichst umfassend über ihre Sorgfaltspflichtregelung,"

def art13_1 : Zitat := zitat "02023R1115-20260918" "Art. 13 Abs. 1"
  "Wenn Marktteilnehmer relevante Erzeugnisse in Verkehr bringen oder ausführen, müssen sie die \
  Verpflichtungen nach den Artikeln 10 und 11 nicht erfüllen, wenn sie sich nach Bewertung der \
  Komplexität der betreffenden Lieferkette und des Risikos einer Umgehung dieser Verordnung bzw. \
  des Risiko einer Vermischung mit Erzeugnissen unbekannten Ursprungs oder mit Ursprung in \
  Ländern oder Landesteilen mit einem hohen oder normalen Risiko vergewissert haben, dass alle \
  relevanten Rohstoffe und relevanten Erzeugnisse in Ländern oder Landesteilen erzeugt wurden, \
  für die gemäß Artikel 29 ein geringes Risiko festgestellt wurde."

def art13_2 : Zitat := zitat "02023R1115-20260918" "Art. 13 Abs. 2"
  "so muss der Marktteilnehmer ungeachtet des Absatzes 1 alle Verpflichtungen gemäß den Artikeln \
  10 und 11 erfüllen und die einschlägigen Informationen unverzüglich der zuständigen Behörde \
  übermitteln."

def art37_aktuell : Zitat := zitat "02023R1115-20260918" "Art. 37 Abs. 1–3"
  "(1) Die Verordnung (EU) Nr. 995/2010 wird mit Wirkung vom 30. Dezember 2026 aufgehoben. (2) Die \
  Verordnung (EU) Nr. 995/2010 gilt jedoch bis zum 31. Dezember 2029 weiterhin für Holz und \
  Holzerzeugnisse im Sinne von Artikel 2 Buchstabe a der Verordnung (EU) Nr. 995/2010, die vor \
  dem 29. Juni 2023 erzeugt und ab dem 30. Dezember 2026 in Verkehr gebracht wurden. (3) \
  Abweichend von Artikel 1 Absatz 2 der vorliegenden Verordnung müssen Holz und Holzerzeugnisse \
  im Sinne von Artikel 2 Buchstabe a der Verordnung (EU) Nr. 995/2010, die vor dem 29. Juni 2023 \
  erzeugt und ab dem 31. Dezember 2029 in Verkehr gebracht wurden, Artikel 3 der vorliegenden \
  Verordnung entsprechen."

def art38_aktuell : Zitat := zitat "02023R1115-20260918" "Art. 38 Abs. 1–3"
  "(1) Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft. (2) Vorbehaltlich Absatz 3 des vorliegenden Artikels finden jedoch \
  die Artikel 3 bis 13, 16 bis 24, 26, 31 und 32 ab dem 30. Dezember 2026 Anwendung. (3) Für \
  Marktteilnehmer, unabhängig davon, ob es sich bei ihnen um natürliche Personen oder \
  Kleinstunternehmen oder kleine Unternehmen im Sinne von Artikel 3 Absatz 1 bzw. 2 Unterabsatz 1 \
  der Richtlinie 2013/34/EU handelt, unabhängig von ihrer Rechtsform, die am 31. Dezember 2024 \
  als solche niedergelassen waren, gelten die in Absatz 2 des vorliegenden Artikels genannten \
  Artikel ab dem 30. Juni 2027, jedoch nicht bezüglich Erzeugnissen, die unter den Anhang der \
  Verordnung (EU) Nr. 995/2010 fallen."

def art38_erstfassung : Zitat := zitat "32023R1115" "Art. 38 Abs. 2"
  "Vorbehaltlich Absatz 3 des vorliegenden Artikels, beginnt die die Geltung der Artikel 3 bis 13, \
  der Artikel16 bis 24 und der Artikel 26, 31 und 32 ab dem 30. Dezember 2024."

def art38_3_erstfassung : Zitat := zitat "32023R1115" "Art. 38 Abs. 3"
  "Für Marktteilnehmer, die am 31. Dezember 2020 gemäß Artikel 3 Absatz 1 oder 2 der Verordnung \
  2013/34/EU als Kleinstunternehmen bzw. als kleines Unternehmen niedergelassen waren, gelten die \
  in Absatz 2 des vorliegenden Artikels genannten Artikel ab dem 30. Juni 2025, jedoch nicht \
  bezüglich Erzeugnissen, die unter den Anhang der Verordnung (EU) Nr. 995/2010 fallen."

def art38_nach_2024_3234 : Zitat := zitat "32024R3234" "Art. 1 Nr. 3"
  "Vorbehaltlich Absatz 3 des vorliegenden Artikels beginnt die Geltung der Artikel 3 bis 13, der \
  Artikel 16 bis 24 und der Artikel 26, 31 und 32 ab dem 30. Dezember 2025."

def art38_3_nach_2024_3234 : Zitat := zitat "32024R3234" "Art. 1 Nr. 3"
  "Für Marktteilnehmer, die am 31. Dezember 2020 gemäß Artikel 3 Absatz 1 oder 2 der Richtlinie \
  2013/34/EU als Kleinstunternehmen bzw. als kleines Unternehmen niedergelassen waren, gelten die \
  in Absatz 2 des vorliegenden Artikels genannten Artikel ab dem 30. Juni 2026, jedoch nicht \
  bezüglich Erzeugnissen, die unter den Anhang der Verordnung (EU) Nr. 995/2010 fallen."

def vo2025_2650_ex49 : Zitat := zitat "32025R2650" "VO (EU) 2025/2650 Art. 1 Nr. 26"
  "In Anhang I wird in der Tabelle die Zeile „ex 49 Bücher, Zeitungen, Bilddrucke und andere \
  Erzeugnisse des grafischen Gewerbes, hand- oder maschinengeschriebene Schriftstücke und Pläne“ \
  gestrichen."

def anhangI_abfall : Zitat := zitat "02023R1115-20260918" "Anhang I"
  "Die vorliegende Verordnung gilt nicht für Waren, die ausschließlich aus Material erzeugt sind, \
  dessen Lebenszyklus abgeschlossen ist, und das anderenfalls als Abfall im Sinne des Artikels 3 \
  Nummer 1 der Richtlinie 2008/98/EG entsorgt worden wäre; diese Ausnahmeregelung gilt nicht für \
  Nebenprodukte eines Verarbeitungsprozesses, bei dem Material verwendet wird, bei dem es sich \
  nicht um Abfall im Sinne des Artikels 3 Nummer 1 der genannten Richtlinie handelt."

def anhangI_verpackung_4415 : Zitat := zitat "02023R1115-20260918" "Anhang I"
  "(ausgenommen Einwegverpackungsmaterialien und -behältnisse, die ausschließlich zum Stützen, \
  zum Schutz oder zum Tragen eines anderen auf dem Markt bereitgestellten oder ausgeführten \
  Erzeugnisses verwendet und mit diesem Erzeugnis angeboten werden) (ausgenommen eindeutig für \
  eine wiederholte Verwendung geeignete Verpackungsmaterialien und -behältnisse, die \
  ausschließlich zum Stützen, zum Schutz oder zum Tragen eines anderen auf dem Markt \
  bereitgestellten oder ausgeführten Erzeugnisses verwendet und mit diesem Erzeugnis angeboten \
  werden, ab dem Zeitpunkt der Verwendung für diesen Zweck und danach)"

def anhangI_2026_2102_kaffee : Zitat := zitat "02023R1115-20260918" "Anhang I"
  "2101 11 00 Auszüge, Essenzen und Konzentrate aus Kaffee (Diese Bestimmung gilt ab dem \
  30. Dezember 2027.)"

def delvo2026_2102_erwg16 : Zitat := zitat "32026R2102" "ErwG 16"
  "Verpackungsmaterialien und -behältnisse, die als eigenständige Erzeugnisse auf dem \
  Unionsmarkt in Verkehr gebracht oder aus diesem ausgeführt werden, fallen in den \
  Anwendungsbereich der Verordnung (EU) 2023/1115."

/-! ## 1. Relevante Rohstoffe & Anhang-I-Anwendungsbereich (Art. 1, Art. 2 Nr. 1–2, Anhang I) -/

/-- Die sieben relevanten Rohstoffe nach Art. 1 Abs. 1 und Art. 2 Nr. 1 EUDR. -/
inductive RelevanterRohstoff where
  | rinder
  | kakao
  | kaffee
  | oelpalme
  | kautschuk
  | soja
  | holz
deriving DecidableEq, Repr

namespace RelevanterRohstoff

/-- Vollständige Liste der sieben relevanten Rohstoffe. -/
def alle : List RelevanterRohstoff :=
  [.rinder, .kakao, .kaffee, .oelpalme, .kautschuk, .soja, .holz]

theorem alle_laenge : alle.length = 7 := rfl

theorem alle_nodup : alle.Nodup := by decide

theorem mem_alle (r : RelevanterRohstoff) : r ∈ alle := by
  cases r <;> decide

end RelevanterRohstoff

/-- Systematische Einordnung eines Erzeugnisses gegenüber Anhang I i. d. F. `DelVO (EU) 2026/2102`. -/
inductive AnhangIStatus where
  /-- Reguläre Anhang-I-Position mit allgemeinem Geltungsbeginn (Art. 38 Abs. 2 bzw. Abs. 3). -/
  | regulaerImAnhangI
  /-- Durch `DelVO (EU) 2026/2102` neu in Anhang I aufgenommene Position mit gesondertem
      Geltungsbeginn ab **30. Dezember 2027** (z. B. `ex 0206 21 00` gefrorene Rinderzungen,
      `2101 11 00` löslicher Kaffee, 16 Ölpalme-Oleochemikalien). -/
  | neu2026_2102AbEnde2027
  /-- Durch `VO (EU) 2025/2650` gestrichenes Druckerzeugnis (`ex 49`) oder durch
      `DelVO (EU) 2026/2102` gestrichene Position (Rinderleder `ex 4101/4104/4107`,
      Kautschuk-Förderbänder `ex 4010`/`ex 4016`, Saat-Soja `1201 10`, Kfz- bzw. Flugzeugsitze). -/
  | ausAnhangIGestrichen
  /-- Nicht in Anhang I aufgeführt (z. B. Mais, Biokraftstoffe HS `382600`). -/
  | nichtInAnhangI
deriving DecidableEq, Repr

/-- Verpackungs-Verwendungsmodus für Holz- und Papierverpackungen (`ex 4401`, `ex 4405`,
    `ex 4415`, `ex 4416`, `ex 48`) nach Anhang I i. d. F. `DelVO (EU) 2026/2102`. -/
inductive VerpackungsVerwendung where
  /-- Keine Verpackung (sonstiges Erzeugnis). -/
  | keineVerpackung
  /-- Verpackungsmaterial oder -behältnis als eigenständiges Erzeugnis in Verkehr gebracht oder
      ausgeführt (auch leere Mehrwegverpackung *vor* erstmaliger Verwendung mit einem anderen
      Erzeugnis). -/
  | eigenstaendigesErzeugnis
  /-- Einwegverpackung, ausschließlich zum Stützen, zum Schutz oder zum Tragen eines anderen
      angebotenen/ausgeführten Erzeugnisses verwendet und mit diesem angeboten. -/
  | einwegMitAnderemErzeugnis
  /-- Eindeutig für wiederholte Verwendung geeignete Verpackung (`ex 4415`, `ex 4416`, `ex 48`),
      ab dem Zeitpunkt ihrer Verwendung zum Stützen/Schutz/Tragen eines anderen Erzeugnisses und
      danach (einschl. späterer Rückführung/Wiederausfuhr). -/
  | mehrwegAbErstverwendungMitProdukt
deriving DecidableEq, Repr

/-- Art des Geschäftsvorgangs nach Art. 1 Abs. 1, Art. 2 Nr. 16, 18, 37 und Art. 37 Abs. 2–3. -/
inductive GeschaeftsvorgangEUDR where
  /-- Erstmalige Bereitstellung eines relevanten Erzeugnisses auf dem Unionsmarkt (Art. 2 Nr. 16). -/
  | erstmaligesInverkehrbringen
  /-- Jede entgeltliche oder unentgeltliche Abgabe auf dem Unionsmarkt zum Vertrieb, Verbrauch oder
      zur Verwendung im Rahmen einer gewerblichen Tätigkeit (Art. 2 Nr. 18). -/
  | bereitstellungAufDemMarkt
  /-- Überführung in das Zollverfahren der Ausfuhr nach Art. 269 UZK (Art. 2 Nr. 37). -/
  | ausfuhr
deriving DecidableEq, Repr

/-- Sachlicher und erzeugungszeitlicher Anwendungsstatus eines Erzeugnisses nach Art. 1, Anhang I
    und Art. 37 Abs. 3. -/
inductive AnwendungsUmfangEUDR where
  /-- Nicht vom sachlichen oder zeitlichen Anwendungsbereich erfasst (Art. 1 Abs. 1–2, Anhang I). -/
  | nichtErfasst
  /-- Vollständig erfasst (ab 29. Juni 2023 erzeugt und im sachlichen Anwendungsbereich). -/
  | vollErfasst
  /-- Rückausnahme des Art. 37 Abs. 3 abweichend von Art. 1 Abs. 2: vor dem 29. Juni 2023 erzeugtes
      EUTR-Holz, das ab dem `31. Dezember 2029` *erstmals in Verkehr gebracht* wird — muss
      ausdrücklich **Art. 3** entsprechen. -/
  | nurArt3NachArt37Abs3Altholz
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung, ob ein konkretes Erzeugnis dem sachlichen und zeitlichen
    Anwendungsbereich der EUDR (Art. 1, Anhang I, Art. 37 Abs. 3) unterfällt. -/
structure ErzeugnisAnwendungsLage where
  rohstoff : RelevanterRohstoff
  anhangI : AnhangIStatus
  /-- Enthält das Erzeugnis den relevanten Rohstoff, wurde damit gefüttert oder unter dessen
      Verwendung hergestellt (Art. 1 Abs. 1, Art. 2 Nr. 2)? -/
  enthaeltOderVerwendetRohstoff : Bool
  /-- Fällt das Erzeugnis unter eine Arten- bzw. Materialausnahme der Anmerkungen 1–4
      (Büffel/Bison, Babassuöl, synthetischer Kautschuk, Bambus/Rattan)? -/
  artOderMaterialAusgenommenAnm1Bis4 : Bool
  /-- Fällt das Erzeugnis unter die Muster- bzw. Proben- oder Prüf- bzw. Analyse-Ausnahme (Anmerkung 5)? -/
  musterOderPruefungAnm5 : Bool
  /-- Ist die Ware ausschließlich aus Lebenszyklus-Abfall (Art. 3 Nr. 1 RL 2008/98/EG) bzw.
      Wiedergewinnungsprodukten (`ex 47`/`ex 48`) erzeugt (Anhang I Abs. 2)? -/
  ausschliesslichLebenszyklusAbfall : Bool
  /-- Handelt es sich um ein Nebenprodukt eines Verarbeitungsprozesses mit Nicht-Abfall-Material
      (Gegenausnahme in Anhang I Abs. 2 Satz 1 Halbsatz 2!)? -/
  nebenproduktAusNichtAbfall : Bool
  /-- Greift eine positionsspezifische Ausnahme (Human- bzw. Tierarzneimittel bei Ölpalme-Derivaten,
      gebrauchtes/Second-hand-Erzeugnis bei entsprechend markierten KN-Codes, Briefsendung oder
      beigefügtes/unentgeltliches Werbe- bzw. Informationsmaterial bei `ex 48`)? -/
  sonstigePositionsAusnahme : Bool
  /-- Verpackungs-Verwendungsmodus (für Holz- bzw. Papierverpackungen nach Anhang I). -/
  verpackung : VerpackungsVerwendung
  /-- Geschäftsvorgang: erstmaliges Inverkehrbringen, Bereitstellung auf dem Markt oder Ausfuhr.
      Für Art. 37 Abs. 3 (Altholz ab `31. Dezember 2029`) ist ausschließlich
      `.erstmaligesInverkehrbringen` maßgeblich! -/
  geschaeftsvorgang : GeschaeftsvorgangEUDR
  /-- Erzeugungs-, Ernte- bzw. Einschlagdatum des **zugrunde liegenden relevanten Rohstoffs**
      (Art. 1 Abs. 2 & Art. 37 Abs. 3). Nach Kommissionsleitlinie `C/2026/3896` (Abschnitt 3, S. 9)
      ist bei Folgeerzeugnissen (z. B. Schokolade aus Kakao) rechtlich ausschließlich das
      Erzeugungs-, Ernte- bzw. Einschlagdatum des zugrunde liegenden relevanten Rohstoffs maßgeblich
      — **nicht** das spätere Herstellungs- oder Verarbeitungsdatum des Folgeerzeugnisses. -/
  erzeugungsDatumRohstoff : DatumZahl
  /-- Optionales späteres Verarbeitungs- bzw. Herstellungsdatum eines Folgeerzeugnisses
      (z. B. Schokoladenherstellung `20240101` aus vor dem 29. Juni 2023 geerntetem Kakao):
      für die zeitliche Grenze des Art. 1 Abs. 2 gemäß Kommissionsleitlinie `C/2026/3896`
      Abschnitt 3 S. 9 rechtlich unerheblich; maßgeblich bleibt `erzeugungsDatumRohstoff`. -/
  verarbeitungsDatumFolgeerzeugnis : Option DatumZahl := none
  /-- Datum des Inverkehrbringens, der Bereitstellung oder der Ausfuhr. -/
  handelsDatum : DatumZahl
  /-- Fällt das Holzerzeugnis unter Art. 2 Buchst. a VO (EU) Nr. 995/2010 (relevant für die
      Rückausnahme des Art. 37 Abs. 3 ab `31. Dezember 2029`)? -/
  altHolzNachVO995_2010 : Bool
deriving DecidableEq, Repr

/-- Art. 1 Abs. 1–2, Anhang I (i. d. F. `DelVO (EU) 2026/2102`) & Art. 37 Abs. 3:
    Bestimmt den genauen sachlichen und zeitlichen Anwendungsstatus des Erzeugnisses und trennt
    bei vor dem 29. Juni 2023 erzeugtem EUTR-Holz ausdrücklich zwischen erstmaligem
    Inverkehrbringen ab `31. Dezember 2029` (`.nurArt3NachArt37Abs3Altholz`) und bloßer
    Bereitstellung oder Ausfuhr (`.nichtErfasst`). -/
def erzeugnisAnwendungsUmfang (e : ErzeugnisAnwendungsLage) : AnwendungsUmfangEUDR :=
  if !e.enthaeltOderVerwendetRohstoff then .nichtErfasst
  else if e.artOderMaterialAusgenommenAnm1Bis4 || e.musterOderPruefungAnm5 ||
          e.sonstigePositionsAusnahme then .nichtErfasst
  else if e.ausschliesslichLebenszyklusAbfall && !e.nebenproduktAusNichtAbfall then .nichtErfasst
  else
    let verpackungAusgenommen : Bool :=
      match e.verpackung with
      | .einwegMitAnderemErzeugnis | .mehrwegAbErstverwendungMitProdukt => true
      | .keineVerpackung | .eigenstaendigesErzeugnis => false
    if verpackungAusgenommen then .nichtErfasst
    else
      let altHolzArt37Abs3 : Bool :=
        e.rohstoff == .holz && e.altHolzNachVO995_2010 &&
        e.geschaeftsvorgang == .erstmaligesInverkehrbringen &&
        e.handelsDatum ≥ stichtagUebergangAltholz
      match e.anhangI with
      | .ausAnhangIGestrichen | .nichtInAnhangI => .nichtErfasst
      | .neu2026_2102AbEnde2027 =>
        if e.handelsDatum < stichtagAnhangINeu2026 then .nichtErfasst
        else if e.erzeugungsDatumRohstoff < stichtagInkrafttreten then
          if altHolzArt37Abs3 then .nurArt3NachArt37Abs3Altholz else .nichtErfasst
        else .vollErfasst
      | .regulaerImAnhangI =>
        if e.erzeugungsDatumRohstoff < stichtagInkrafttreten then
          if altHolzArt37Abs3 then .nurArt3NachArt37Abs3Altholz else .nichtErfasst
        else .vollErfasst

/-- Art. 1 Abs. 1–2, Anhang I (i. d. F. `DelVO (EU) 2026/2102`) & Art. 37 Abs. 3:
    Fällt das Erzeugnis sachlich und erzeugungszeitlich in den Anwendungsbereich der EUDR? -/
def erzeugnisImAnwendungsbereich (e : ErzeugnisAnwendungsLage) : Ergebnis :=
  match erzeugnisAnwendungsUmfang e with
  | .nichtErfasst => .nein
  | .vollErfasst | .nurArt3NachArt37Abs3Altholz => .ja

/-- Art. 1 Abs. 2, Art. 3 & Art. 37 Abs. 3: Verbindet die allgemeine Anwendungsprüfung ausdrücklich
    mit der Einhaltung von **Art. 3** (`art3VerbotErfuellt`).
    * Bei `.nichtErfasst` greift Art. 3 nicht (`.ja`).
    * Bei `.nurArt3NachArt37Abs3Altholz` (erstmaliges Inverkehrbringen von vor dem 29. Juni 2023
      erzeugtem EUTR-Holz ab `31. Dezember 2029`) ordnet Art. 37 Abs. 3 zwingend die Einhaltung von
      Art. 3 an (`art3VerbotErfuellt`).
    * Bei `.vollErfasst` ist Art. 3 ebenfalls zwingend einzuhalten (`art3VerbotErfuellt`). -/
def erzeugnisZulaessigNachAnwendungUndArt3 (e : ErzeugnisAnwendungsLage)
    (art3VerbotErfuellt : Ergebnis) : Ergebnis :=
  match erzeugnisAnwendungsUmfang e with
  | .nichtErfasst => .ja
  | .nurArt3NachArt37Abs3Altholz | .vollErfasst => art3VerbotErfuellt

/-! ## 2. Gestaffelte Geltungsaufschübe & Altholz-Übergangsrecht (Art. 37–38) -/

/-- Historische und aktuelle Gesetzesfassungen der EUDR für den Aufschubvergleich. -/
inductive EudrFassung where
  /-- Amtsblatt-Erstfassung `VO (EU) 2023/1115` (9. 6. 2023). -/
  | erstfassung2023
  /-- Nach 1. Aufschub durch `VO (EU) 2024/3234` (19. 12. 2024). -/
  | nach2024_3234
  /-- Nach 2. Aufschub & Reform durch `VO (EU) 2025/2650` (19. 12. 2025). -/
  | nach2025_2650
  /-- Aktuelle Konsolidierung nach `DelVO (EU) 2026/2102` (`02023R1115-20260918`). -/
  | nach2026_2102
deriving DecidableEq, Repr

/-- Allgemeiner Geltungsbeginn der Art. 3–13, 16–24, 26, 31 und 32 nach Art. 38 Abs. 2
    in der jeweiligen Gesetzesfassung. -/
def geltungsbeginnAllgemein : EudrFassung → DatumZahl
  | .erstfassung2023 => stichtagGeltungAllgemein2023
  | .nach2024_3234 => stichtagGeltungAllgemein2024
  | .nach2025_2650 => stichtagGeltungAllgemein
  | .nach2026_2102 => stichtagGeltungAllgemein

/-- Aufgeschobener Geltungsbeginn für Kleinst- und Kleinunternehmen (außer Anhang VO 995/2010)
    nach Art. 38 Abs. 3 in der jeweiligen Gesetzesfassung. -/
def geltungsbeginnKlein : EudrFassung → DatumZahl
  | .erstfassung2023 => stichtagGeltungKlein2023
  | .nach2024_3234 => stichtagGeltungKlein2024
  | .nach2025_2650 => stichtagGeltungKlein
  | .nach2026_2102 => stichtagGeltungKlein

/-- Maßgeblicher Niederlassungsstichtag für die Kleinst- bzw. Kleinunternehmens-Eigenschaft nach
    Art. 38 Abs. 3 (`31. 12. 2020` in Erstfassung und `2024/3234`, neu `31. 12. 2024` ab
    `2025/2650`). -/
def niederlassungsStichtagArt38Abs3 : EudrFassung → DatumZahl
  | .erstfassung2023 | .nach2024_3234 => 20201231
  | .nach2025_2650 | .nach2026_2102 => stichtagNiederlassungKleinAktuell

/-- Art. 37 Abs. 1: Aufhebungsstichtag der Holz-VO (EU) Nr. 995/2010. -/
def aufhebungHolzVOStichtag : EudrFassung → DatumZahl
  | .erstfassung2023 => 20241230
  | .nach2024_3234 => 20251230
  | .nach2025_2650 | .nach2026_2102 => 20261230

/-- Art. 37 Abs. 2–3: Übergangsstichtag für vor dem 29. 6. 2023 erzeugtes Holz. -/
def altholzUebergangsStichtag : EudrFassung → DatumZahl
  | .erstfassung2023 => 20271231
  | .nach2024_3234 => 20281231
  | .nach2025_2650 | .nach2026_2102 => 20291231

/-- Auslegungslesart zur Übergangsgrenze des **Art. 37 Abs. 2** (`31. Dezember 2029`):
    * `wortlautInklusiv`: Strenger Wortlaut (`bis zum 31. Dezember 2029` / `until 31 December 2029`
      / `jusqu'au 31 décembre 2029`, `datum ≤ altholzUebergangsStichtag f`), wodurch am
      `31. Dezember 2029` eine eintägige Doppelgeltung mit Art. 37 Abs. 3 entsteht.
    * `kommissionsleitlinieExklusiv`: Verwaltungspraxis der Kommissionsleitlinie `C/2026/3896`
      (Abschnitt 3, Tabelle S. 10 DE/EN/FR; `datum < altholzUebergangsStichtag f`): EUTR
      gilt bis einschließlich `30. Dezember 2029`, Art. 3 EUDR ab einschließlich
      `31. Dezember 2029` (nahtloser Übergang ohne Überlappung). -/
inductive LesartArt37Abs2Stichtag where
  | wortlautInklusiv
  | kommissionsleitlinieExklusiv
deriving DecidableEq, Repr

/-- Art. 37 Abs. 2 (Wortlaut in DE „bis zum 31. Dezember 2029“, EN „until 31 December 2029“,
    FR „jusqu’au 31 décembre 2029“; Kommissionsleitlinie `C/2026/3896`, Abschnitt 3, Tabelle
    S. 10 DE/EN/FR: bis einschließlich `30. Dezember 2029`): Gilt die VO (EU) Nr. 995/2010 für vor
    dem 29. 6. 2023 erzeugtes Holz bei erstmaligem Inverkehrbringen am `datum` unter der gewählten
    `lesart` noch fort? -/
def vo995_2010GiltFortArt37Abs2 (f : EudrFassung) (vorgang : GeschaeftsvorgangEUDR)
    (erzeugungsDatumRohstoff datum : DatumZahl) (altHolzVO995 : Bool)
    (lesart : LesartArt37Abs2Stichtag := .wortlautInklusiv) : Bool :=
  let bisGrenze :=
    match lesart with
    | .wortlautInklusiv => datum ≤ altholzUebergangsStichtag f
    | .kommissionsleitlinieExklusiv => datum < altholzUebergangsStichtag f
  vorgang == .erstmaligesInverkehrbringen &&
  altHolzVO995 && erzeugungsDatumRohstoff < stichtagInkrafttreten &&
  datum ≥ aufhebungHolzVOStichtag f && bisGrenze

/-- Art. 37 Abs. 3 (Wortlaut in DE „ab dem 31. Dezember 2029“, EN „from 31 December 2029“,
    FR „à partir du 31 décembre 2029“): Muss vor dem 29. 6. 2023 erzeugtes Holz bei erstmaligem
    Inverkehrbringen am `datum` bereits Art. 3 EUDR entsprechen? -/
def eudrArt3GiltFuerAltholzArt37Abs3 (f : EudrFassung) (vorgang : GeschaeftsvorgangEUDR)
    (erzeugungsDatumRohstoff datum : DatumZahl) (altHolzVO995 : Bool) : Bool :=
  vorgang == .erstmaligesInverkehrbringen &&
  altHolzVO995 && erzeugungsDatumRohstoff < stichtagInkrafttreten &&
  datum ≥ altholzUebergangsStichtag f

/-! ## 3. Akteurskategorien, Sprachlesart Art. 2 Nr. 15b und Art. 3–7 -/

/-- Auslegungslesart zur **verifizierten DE vs. EN/FR-Sprachdivergenz in Art. 2 Nr. 15b**
    (`02023R1115-20260918` selbst nach deutscher Berichtigung `32025R2650R(01)` vom 12. 2. 2026):
    * **EN:** „made using relevant products, **all of which** are covered by a due diligence
      statement or by a simplified declaration“
    * **FR:** „fabriqués à partir de produits en cause faisant **tous** l’objet d’une déclaration
      de diligence raisonnée ou d’une déclaration simplifiée“
    * **DE:** „die unter Verwendung relevanter Erzeugnisse hergestellt wurden, die Gegenstand einer
      Sorgfaltserklärung oder einer vereinfachten Erklärung sind“ (das Quantifikationswort
      „allesamt“ / „sämtlich“ fehlt in DE auch nach `32025R2650R(01)`). -/
inductive LesartArt2Nr15bNachgelagert where
  /-- EN/FR-Fassung („all of which“ / „faisant tous l’objet“): Sämtliche verwendeten relevanten
      Vorprodukte müssen bereits durch eine Sorgfaltserklärung oder vereinfachte Erklärung abgedeckt
      sein; bei Mischherstellung mit auch nur einem nicht abgedeckten Vorprodukt bleibt der
      Hersteller vollpflichtiger „Marktteilnehmer“ nach Art. 2 Nr. 15. -/
  | enFrAlleVorprodukteAbgedeckt
  /-- Isolierter deutscher Wortlaut nach `32025R2650R(01)`: Bei teilweiser Abdeckung (einzelne
      relevante Vorprodukte mit Erklärung, andere ohne) bleibt die Einordnung aus dem deutschen
      Satzbau heraus unklar (`.offen`). -/
  | deWortlautUnklarBeiMischung
deriving DecidableEq, Repr

/-- Abdeckungsstatus der bei der Herstellung verwendeten relevanten Vorprodukte für Art. 2 Nr. 15b. -/
inductive VorproduktAbdeckung where
  /-- Alle verwendeten relevanten Vorprodukte sind bereits Gegenstand einer Sorgfaltserklärung
      oder vereinfachten Erklärung. -/
  | alleAbgedeckt
  /-- Mindestens ein relevantes Vorprodukt ist abgedeckt, aber mindestens ein weiteres relevantes
      Vorprodukt ist *nicht* abgedeckt (Mischkonstellation). -/
  | teilweiseAbgedeckt
  /-- Kein verwendetes relevantes Vorprodukt ist durch eine Erklärung abgedeckt (Primärverarbeitung
      oder Direkteinfuhr eigener Rohstoffe). -/
  | keinesAbgedeckt
  /-- Abdeckungsstatus der Vorprodukte ist nicht geklärt (`→ .offen`). -/
  | unbekannt
deriving DecidableEq, Repr

/-- Prüft nach Art. 2 Nr. 15b, ob ein im Rahmen einer gewerblichen Tätigkeit relevante Erzeugnisse
    in Verkehr bringender oder ausführender Hersteller als „nachgelagerter Marktteilnehmer“ gilt. -/
def istNachgelagerterMarktteilnehmerArt2Nr15b (lesart : LesartArt2Nr15bNachgelagert)
    (imRahmenGewerblicherTaetigkeit : Bool) (abdeckung : VorproduktAbdeckung) : Ergebnis :=
  if !imRahmenGewerblicherTaetigkeit then .nein
  else
    match abdeckung with
    | .alleAbgedeckt => .ja
    | .keinesAbgedeckt => .nein
    | .unbekannt => .offen
    | .teilweiseAbgedeckt =>
      match lesart with
      | .enFrAlleVorprodukteAbgedeckt => .nein
      | .deWortlautUnklarBeiMischung => .offen

/-- Akteursrollen nach Kapitel 2 i. d. F. `VO (EU) 2025/2650` (`02023R1115-20260918`). -/
inductive AkteursRolle where
  /-- Regulärer Marktteilnehmer nach Art. 2 Nr. 15 (kein Kleinst- bzw. Kleinprimärerzeuger). -/
  | marktteilnehmer
  /-- Kleinst- oder Kleinprimärerzeuger nach Art. 2 Nr. 15a (Unterkategorie von Marktteilnehmer). -/
  | kleinstOderKleinPrimaererzeuger
  /-- Nachgelagerter Marktteilnehmer nach Art. 2 Nr. 15b (ausdrücklich kein Marktteilnehmer i. S. d.
      Art. 2 Nr. 15!). -/
  | nachgelagerterMarktteilnehmer
  /-- Händler nach Art. 2 Nr. 17 (weder Marktteilnehmer noch nachgelagerter Marktteilnehmer). -/
  | haendler
deriving DecidableEq, Repr

/-- Unternehmensgrößenklasse nach Art. 2 Nr. 30 und Art. 3 RL 2013/34/EU (unabhängig von der
    Rechtsform seit `VO (EU) 2025/2650`). -/
inductive Unternehmensgroesse where
  | natuerlichePerson
  | kleinstunternehmen
  | kleinesUnternehmen
  | mittleresUnternehmen
  | nichtKMU
deriving DecidableEq, Repr

/-- Ist das Unternehmen ein KMU (einschließlich natürlicher Personen, Kleinst-, kleiner und
    mittlerer Unternehmen) im Sinne von Art. 2 Nr. 30 / Art. 5 Abs. 2 / Art. 12 Abs. 3? -/
def istKMUOderNatuerlichePerson : Unternehmensgroesse → Bool
  | .nichtKMU => false
  | _ => true

/-- Ist das Unternehmen eine natürliche Person, ein Kleinstunternehmen oder ein kleines
    Unternehmen (Maßstab für Art. 2 Nr. 15a und Art. 38 Abs. 3)? -/
def istKleinstOderKleinOderNatuerlich : Unternehmensgroesse → Bool
  | .natuerlichePerson | .kleinstunternehmen | .kleinesUnternehmen => true
  | .mittleresUnternehmen | .nichtKMU => false

/-- Sachverhalt zur Einordnung als „Kleinst- oder Kleinprimärerzeuger“ nach Art. 2 Nr. 15a
    (einschließlich der Sparten-Nachweisausnahme für größere Gesamtunternehmen). -/
structure PrimaererzeugerLageArt2Nr15a where
  groesseGesamtunternehmen : Unternehmensgroesse
  /-- Art. 2 Nr. 15a Halbsatz 2: Kann ein Unternehmen, das insgesamt die Kriterien überschreitet,
      nachweisen, dass die EUDR-bezogenen Teile (Bilanzsumme, Nettoumsatzerlöse, Beschäftigte)
      höchstens 1 von 3 Grenzen überschreiten (d. h. mindestens 2 von 3 Grenzen nicht überschreiten)? -/
  spartenNachweisKleinstOderKlein : Option Bool
  /-- Ist der Marktteilnehmer in einem nach Art. 29 als Land mit geringem Risiko eingestuften Land
      niedergelassen? -/
  niedergelassenInGeringRisikoLand : Bool
  /-- Hat der Marktteilnehmer die relevanten Rohstoffe/Erzeugnisse auf Grundstücken bzw. in
      Betrieben *in diesem Land* selbst angebaut, geerntet, gewonnen oder aufgezogen? -/
  selbstErzeugtInDiesemLand : Bool
deriving DecidableEq, Repr

/-- Art. 2 Nr. 15a: Erfüllt ein Marktteilnehmer die Voraussetzungen eines Kleinst- oder
    Kleinprimärerzeugers? -/
def istKleinstOderKleinPrimaererzeuger (p : PrimaererzeugerLageArt2Nr15a) : Ergebnis :=
  if !p.niedergelassenInGeringRisikoLand || !p.selbstErzeugtInDiesemLand then .nein
  else if istKleinstOderKleinOderNatuerlich p.groesseGesamtunternehmen then .ja
  else optionBoolZuErgebnis p.spartenNachweisKleinstOderKlein

/-- Art. 7: Zurechnung bei Inverkehrbringen durch außerhalb der Union niedergelassene Personen.
    Der erste in der Union niedergelassene Bereitsteller gilt kraft Gesetzes als Marktteilnehmer. -/
def effektiveRolleMitArt7 (urspruenglicheRolle : AkteursRolle)
    (vorlieferantAusserhalbUnionBrachteInVerkehr : Bool)
    (ersterBereitstellerInUnion : Bool) : AkteursRolle :=
  if vorlieferantAusserhalbUnionBrachteInVerkehr && ersterBereitstellerInUnion then
    .marktteilnehmer
  else
    urspruenglicheRolle

/-- Art. 38 Abs. 3 fassungsscharfe Größenberechtigung:
    * In der Erstfassung (`32023R1115`) und nach `VO (EU) 2024/3234` setzte der 6-Monats-Aufschub
      ausdrücklich die Niederlassung **als Kleinstunternehmen bzw. kleines Unternehmen**
      (Art. 3 Abs. 1/2 RL 2013/34/EU) am `31. Dezember 2020` voraus; natürliche Personen ohne
      Einordnung als Kleinst- bzw. Kleinunternehmen erhielten diesen Aufschub dort nicht.
    * Erst `VO (EU) 2025/2650` erstreckte Art. 38 Abs. 3 ausdrücklich auf natürliche Personen
      unabhängig von ihrer Rechtsform (Stichtag `31. Dezember 2024`). -/
def groesseBerechtigtFuerAufschubArt38Abs3 (f : EudrFassung) (g : Unternehmensgroesse) : Bool :=
  match f, g with
  | .erstfassung2023, .kleinstunternehmen | .erstfassung2023, .kleinesUnternehmen => true
  | .nach2024_3234, .kleinstunternehmen | .nach2024_3234, .kleinesUnternehmen => true
  | .nach2025_2650, .natuerlichePerson | .nach2025_2650, .kleinstunternehmen
  | .nach2025_2650, .kleinesUnternehmen => true
  | .nach2026_2102, .natuerlichePerson | .nach2026_2102, .kleinstunternehmen
  | .nach2026_2102, .kleinesUnternehmen => true
  | _, _ => false

/-- Art. 38 Abs. 2–3 (historische und aktuelle Fassungen): Ab welchem Datum finden Art. 3–13,
    16–24, 26, 31 und 32 auf diesen Akteur und dieses Erzeugnis Anwendung?
    **Wesentliche Rechtsfolgen des Wortlauts:**
    1. Art. 38 Abs. 3 gilt ausdrücklich nur für *Marktteilnehmer* (einschl. Kleinst- bzw.
       Kleinprimärerzeuger als Unterkategorie nach Art. 2 Nr. 15a), und *nicht* für Erzeugnisse im
       Anhang der VO (EU) Nr. 995/2010. Nachgelagerte KMU-Marktteilnehmer und KMU-Händler erhalten
       den Aufschub bis `30. Juni 2027` nicht, sondern unterliegen Art. 5 bereits ab `30. Dezember 2026`.
    2. Die Einbeziehung von `.natuerlichePerson` gilt fassungsscharf erst ab `VO (EU) 2025/2650`
       (`groesseBerechtigtFuerAufschubArt38Abs3`). -/
def massgeblicherGeltungsbeginnArt38 (f : EudrFassung) (rolle : AkteursRolle)
    (groesseAmStichtag : Unternehmensgroesse) (niedergelassenAmStichtag : Bool)
    (imAnhangVO995_2010 : Bool) (anhangI : AnhangIStatus) : DatumZahl :=
  match anhangI with
  | .neu2026_2102AbEnde2027 => stichtagAnhangINeu2026
  | _ =>
    let istMarktteilnehmerImSinneArt38Abs3 : Bool :=
      match rolle with
      | .marktteilnehmer | .kleinstOderKleinPrimaererzeuger => true
      | .nachgelagerterMarktteilnehmer | .haendler => false
    if istMarktteilnehmerImSinneArt38Abs3 &&
       groesseBerechtigtFuerAufschubArt38Abs3 f groesseAmStichtag &&
       niedergelassenAmStichtag &&
       !imAnhangVO995_2010 then
      geltungsbeginnKlein f
    else
      geltungsbeginnAllgemein f

/-- Zeitlicher Bezug der Kenntniserlangung über eine (drohende) Nichtkonformität bei Ausfuhr
    (Kontrast zwischen Art. 5 Abs. 6 Satz 1 und Art. 4 Abs. 5 Satz 2 / Art. 5 Abs. 5 Satz 2). -/
inductive KenntnisZeitpunktAusfuhr where
  /-- Vor der Ausfuhr (Art. 5 Abs. 6 Satz 1: ausdrücklich Behörde des Ausfuhrmitgliedstaats). -/
  | vorAusfuhr
  /-- Nach der Ausfuhr (Art. 4 Abs. 5 Satz 2 & Art. 5 Abs. 5 Satz 2: Wortlaut „Behörde des
      Mitgliedstaats, der das Erzeugerland ist“). -/
  | nachAusfuhr
deriving DecidableEq, Repr

/-- Auslegungslesart zur Adressatenlücke in Art. 4 Abs. 5 Satz 2 & Art. 5 Abs. 5 Satz 2 bei der
    **Ausfuhr nach Art. 269 UZK** von Drittlandsware, die zuvor **zum freien Verkehr überlassen**
    wurde (z. B. in die Union eingeführter und anschließend aus Deutschland ausgeführter
    brasilianischer Kaffee; Art. 2 Nr. 24 i. V. m. Art. 14 Abs. 1).
    Abzugrenzen ist die zollrechtliche **Wiederausfuhr von Nicht-Unionsware nach Art. 270 UZK**,
    die gemäß Kommissionsleitlinie `C/2026/3896` (Abschnitt 1 Buchst. c, S. 5) außerhalb des
    Anwendungsbereichs der EUDR liegt. -/
inductive LesartAusfuhrMeldungAdressat where
  /-- Strenger Normwortlaut: Art. 4 Abs. 5 S. 2 & Art. 5 Abs. 5 S. 2 benennen ausschließlich die
      zuständige Behörde des „Mitgliedstaats, der das Erzeugerland ist“ — bei Drittlandsrohstoffen
      existiert nach Art. 2 Nr. 24 und Art. 14 Abs. 1 kein solcher Adressat. -/
  | wortlautMitgliedstaatAlsErzeugerland
  /-- Auffanglösung der Kommissions-FAQ (§ 3.6.2, parallel zum ausdrücklichen Wortlaut des
      Art. 5 Abs. 6 Satz 1): zuständige Behörde des Ausfuhrmitgliedstaats.
      Hinweis: Kommissions-FAQ § 3.6.2 formuliert diese Auffanglösung ausdrücklich für
      *nachgelagerte Marktteilnehmer* (Art. 5 Abs. 5); ihre Übertragung auf Marktteilnehmer nach
      Art. 4 Abs. 5 erfolgt im Wege der Analogie. -/
  | faqAuffangloesungAusfuhrmitgliedstaat
deriving DecidableEq, Repr

/-- Behördlicher Adressat für Nichtkonformitäts-Unterrichtungen bei Ausfuhr. -/
inductive AusfuhrMeldungsAdressat where
  | behoerdeErzeugerMitgliedstaat (ms : Mitgliedstaat)
  | behoerdeAusfuhrMitgliedstaat (ms : Mitgliedstaat)
  | keinZustaendigerAdressatImWortlaut
deriving DecidableEq, Repr

/-- Art. 4 Abs. 5 Satz 2, Art. 5 Abs. 5 Satz 2 & Art. 5 Abs. 6 Satz 1 i. V. m. Art. 2 Nr. 24 und
    Art. 14 Abs. 1: Bestimmt die zu unterrichtende zuständige Behörde bei der **Ausfuhr nach
    Art. 269 UZK**.
    Betroffen ist die Ausfuhr zuvor **zum freien Verkehr überlassener** Drittlandsware
    (`erzeugerMitgliedstaat = none`, z. B. in die Union eingeführter und anschließend aus
    Deutschland ausgeführter brasilianischer Kaffee) — in Abgrenzung zur zollrechtlichen
    Wiederausfuhr von Nicht-Unionsware nach **Art. 270 UZK**, die nach Kommissionsleitlinie
    `C/2026/3896` (Abschnitt 1 Buchst. c, S. 5) nicht unter die EUDR fällt.
    Für *vorab* bekannte Nichtkonformität benennt Art. 5 Abs. 6 S. 1 ausdrücklich die Behörde des
    Ausfuhrmitgliedstaats, während Art. 4 Abs. 5 S. 2 und Art. 5 Abs. 5 S. 2 für *nachträglich*
    bekannte Nichtkonformität nach dem Wortlaut ins Leere laufen und erst über die
    FAQ-Auffanglösung (§ 3.6.2 — ausdrücklich für *nachgelagerte Marktteilnehmer* formuliert,
    auf Art. 4 Abs. 5 nur analog anwendbar) auf den Ausfuhrmitgliedstaat verweisen. -/
def adressatAusfuhrNichtkonformitaetsMeldung (lesart : LesartAusfuhrMeldungAdressat)
    (zeitpunkt : KenntnisZeitpunktAusfuhr) (erzeugerMitgliedstaat : Option Mitgliedstaat)
    (ausfuhrMitgliedstaat : Mitgliedstaat) : AusfuhrMeldungsAdressat :=
  match zeitpunkt with
  | .vorAusfuhr =>
    .behoerdeAusfuhrMitgliedstaat ausfuhrMitgliedstaat
  | .nachAusfuhr =>
    match erzeugerMitgliedstaat with
    | some ms => .behoerdeErzeugerMitgliedstaat ms
    | none =>
      match lesart with
      | .wortlautMitgliedstaatAlsErzeugerland => .keinZustaendigerAdressatImWortlaut
      | .faqAuffangloesungAusfuhrmitgliedstaat =>
        .behoerdeAusfuhrMitgliedstaat ausfuhrMitgliedstaat

/-! ## 4. Entwaldungsfreiheit (Art. 2 Nr. 13) und Inverkehrbringensverbot (Art. 3) -/

/-- Sachverhalt zur Prüfung der Entwaldungsfreiheit nach Art. 2 Nr. 13 Buchst. a–b. -/
structure EntwaldungsfreiheitLage where
  rohstoff : RelevanterRohstoff
  /-- Wurde die Erzeugungsfläche nach dem `31. Dezember 2020` (`> 20201231`) entwaldet? -/
  flaecheEntwaldetNachStichtag : Option Bool
  /-- Kam es bei Holzerzeugnissen nach dem `31. Dezember 2020` zu Waldschädigung im Einschlags-
      wald (Art. 2 Nr. 13 Buchst. b; nur für `.holz` relevant)? -/
  waldschaedigungNachStichtag : Option Bool
deriving DecidableEq, Repr

/-- Art. 2 Nr. 13: Ist das relevante Erzeugnis „entwaldungsfrei“?
    Für Nicht-Holz-Rohstoffe gilt ausschließlich Buchst. a (keine Entwaldung nach 31. 12. 2020);
    für Holz gilt kumulativ Buchst. b (keine Waldschädigung nach 31. 12. 2020). -/
def istEntwaldungsfreiArt2Nr13 (e : EntwaldungsfreiheitLage) : Ergebnis :=
  let keineEntwaldung := optionBoolNichtZuErgebnis e.flaecheEntwaldetNachStichtag
  match e.rohstoff with
  | .holz => ergebnisUnd keineEntwaldung (optionBoolNichtZuErgebnis e.waldschaedigungNachStichtag)
  | _ => keineEntwaldung

/-- Sachverhalt zur Prüfung des Verbots nach Art. 3 Buchst. a–c (i. V. m. Art. 10 Abs. 3 FLEGT). -/
structure VerbotArt3Lage where
  entwaldungsfreiheit : EntwaldungsfreiheitLage
  /-- Erzeugung gemäß den einschlägigen Rechtsvorschriften des Erzeugerlandes (Art. 2 Nr. 40,
      Art. 3 Buchst. b). -/
  rechtskonformErzeugerland : Option Bool
  /-- Art. 10 Abs. 3: Liegt für ein von VO (EG) Nr. 2173/2005 erfasstes Holzerzeugnis eine
      gültige FLEGT-Genehmigung vor? Begründet gesetzliche Konformitätsfiktion für Art. 3 Buchst. b! -/
  gueltigeFlegtGenehmigung : Bool
  /-- Art. 3 Buchst. c: Liegt eine Sorgfaltserklärung (Art. 4 Abs. 2) oder eine vereinfachte
      Erklärung / zugewiesene Identifikationsnummer (Art. 4a) vor? (`none` → ehrlich `.offen`). -/
  erklaerungVorhanden : Option Bool
deriving DecidableEq, Repr

/-- Art. 3 Buchst. a–c i. V. m. Art. 10 Abs. 3: Darf das relevante Erzeugnis in Verkehr gebracht,
    auf dem Markt bereitgestellt oder ausgeführt werden? -/
def inverkehrbringenZulaessigArt3 (v : VerbotArt3Lage) : Ergebnis :=
  let a := istEntwaldungsfreiArt2Nr13 v.entwaldungsfreiheit
  let b :=
    if v.entwaldungsfreiheit.rohstoff == .holz && v.gueltigeFlegtGenehmigung then .ja
    else optionBoolZuErgebnis v.rechtskonformErzeugerland
  let c := optionBoolZuErgebnis v.erklaerungVorhanden
  ergebnisUnd a (ergebnisUnd b c)

/-! ## 5. Sorgfaltspflicht, 4-ha-Polygonschwelle und vereinfachte Sorgfaltspflicht (Art. 4a–13) -/

/-- Sachverhalt zur Geolokalisierungs-Prüfung nach Art. 2 Nr. 28, Art. 4a Abs. 5 und Art. 9 Abs. 1
    Buchst. d. Unbekannte Standortbefunde (`none`) führen ehrlich zu `.offen`. -/
structure GeolokalisierungLage where
  rohstoff : RelevanterRohstoff
  rolle : AkteursRolle
  /-- Fläche des betreffenden Grundstücks in Quadratmetern (`4 ha = 40 000 m²`; `none`, wenn
      Grundstücksfläche ungeklärt ist). -/
  grundstueckFlaecheQm : Option Nat
  /-- Anzahl der übermittelten Dezimalstellen der Breiten- und Längenkoordinaten (mind. `6`). -/
  dezimalstellen : Nat
  /-- Mindestens ein Breiten- und ein Längengradwert angegeben? (`none` → ungeklärter Befund). -/
  punktKoordinateAngegeben : Option Bool
  /-- Vollständiger Grundstücksumriss als Polygon angegeben? (`none` → ungeklärter Befund). -/
  polygonAngegeben : Option Bool
  /-- Postanschrift aller Grundstücke bzw. des Betriebs angegeben (Alternative nach Art. 4a Abs. 5
      für Kleinst- oder Kleinprimärerzeuger; `none` → ungeklärter Befund)? -/
  postanschriftAngegeben : Option Bool
deriving DecidableEq, Repr

/-- Art. 2 Nr. 28: Ist für dieses Grundstück zwingend ein Polygon (statt bloßer Punktkoordinate)
    erforderlich? Nur bei `grundstueckFlaecheQm > 40 000` (streng über 4 ha) UND Nicht-Rinder-
    Rohstoffen — und vorbehaltlich der Postanschrift-Ersetzung bei Kleinst- bzw. Kleinprimärerzeugern. -/
def polygonErforderlichArt2Nr28 (rohstoff : RelevanterRohstoff) (grundstueckFlaecheQm : Nat) :
    Bool :=
  rohstoff != .rinder && grundstueckFlaecheQm > polygonSchwelleQm

/-- Art. 2 Nr. 28, Art. 4a Abs. 5 & Art. 9 Abs. 1 Buchst. d: Genügt die Standortangabe den
    gesetzlichen Anforderungen? Vollständig Kleene-monoton gegenüber unbekannten (`none`)
    Standort- oder Flächenbefunden. -/
def geolokalisierungKonform (g : GeolokalisierungLage) : Ergebnis :=
  let postanschriftOk : Ergebnis :=
    if g.rolle == .kleinstOderKleinPrimaererzeuger then
      optionBoolZuErgebnis g.postanschriftAngegeben
    else .nein
  let punktOk : Ergebnis := optionBoolZuErgebnis g.punktKoordinateAngegeben
  let dezimalOk : Ergebnis := boolZuErgebnis (g.dezimalstellen ≥ mindestDezimalstellenKoordinaten)
  let polygonOk : Ergebnis :=
    if g.rohstoff == .rinder then .ja
    else
      match g.grundstueckFlaecheQm with
      | some flaeche =>
        if polygonErforderlichArt2Nr28 g.rohstoff flaeche then
          optionBoolZuErgebnis g.polygonAngegeben
        else .ja
      | none =>
        match g.polygonAngegeben with
        | some true => .ja
        | _ => .offen
  let koordOk := ergebnisUnd punktOk (ergebnisUnd dezimalOk polygonOk)
  ergebnisOder postanschriftOk koordOk

/-- Länder-Risikoeinstufung nach Art. 29 (hier bereits für Art. 13 & Art. 2 Nr. 15a definiert). -/
inductive RisikoKategorieLand where
  | gering
  | normal
  | hoch
deriving DecidableEq, Repr

/-- Alle drei Länder-Risikostufen nach Art. 29 Abs. 1–2 (für Vollständigkeitsprüfungen nach
    Art. 16 Abs. 8–11). -/
def RisikoKategorieLand.alle : List RisikoKategorieLand :=
  [.gering, .normal, .hoch]

/-- Sachverhalt zur Prüfung der vereinfachten Sorgfaltspflicht nach Art. 13 Abs. 1–2. -/
structure VereinfachteSorgfaltLageArt13 where
  /-- Wurden *alle* relevanten Rohstoffe und Erzeugnisse in Ländern oder Landesteilen mit
      geringem Risiko (Art. 29) erzeugt? -/
  alleRohstoffeAusGeringRisikoLand : Bool
  /-- Hat der Marktteilnehmer Lieferkettenkomplexität sowie Umgehungs- und Vermischungsrisiko
      bewertet und ein lediglich vernachlässigbares Risiko festgestellt? -/
  umgehungsUndVermischungsrisikoVernachlaessigbar : Option Bool
  /-- Art. 13 Abs. 2: Liegen einschlägige Informationen oder begründete Bedenken (Art. 31) über
      einen möglichen Verstoß oder eine Umgehung vor? (`some true` sperrt Art. 13 sofort!). -/
  gegeninformationenOderBedenkenArt31 : Option Bool
  /-- Art. 25 Abs. 2 Buchst. f: Wurde dem Marktteilnehmer die Anwendung des Art. 13 als Sanktion
      untersagt? -/
  anwendungArt13Untersagt : Bool
deriving DecidableEq, Repr

/-- Art. 13 Abs. 1–2 i. V. m. Art. 25 Abs. 2 Buchst. f: Darf der Marktteilnehmer von den Pflichten
    der Art. 10 und 11 (Risikobewertung und -minderung) absehen?
    Hinweis: Art. 9 (Informationssammlung einschl. Geolokalisierung) und Art. 12 Abs. 3
    (öffentliche Berichtspflicht für Nicht-KMU) bleiben auch bei Art. 13 vollständig anwendbar! -/
def vereinfachteSorgfaltZulaessigArt13 (v : VereinfachteSorgfaltLageArt13) : Ergebnis :=
  if v.anwendungArt13Untersagt || !v.alleRohstoffeAusGeringRisikoLand then .nein
  else
    ergebnisUnd
      (optionBoolNichtZuErgebnis v.gegeninformationenOderBedenkenArt31)
      (optionBoolZuErgebnis v.umgehungsUndVermischungsrisikoVernachlaessigbar)

/-- Übergangsware-Status bei direktem Bezug von einem Marktteilnehmer (Kommissionsleitlinien
    `52026XC03896` Abschnitt 3 / Kommissions-FAQ Abschnitt 9 zu Art. 38 Abs. 2–3 und Art. 5 Abs. 3
    Buchst. a):
    Trennt **reine Übergangsware** (vollständig vor dem maßgeblichen Geltungsbeginn des
    vorgelagerten Marktteilnehmers erstmals auf dem Unionsmarkt in Verkehr gebracht, mit
    überprüfbarem Nachweis des früheren Inverkehrbringens) scharf von regulärer Ware und
    **Mischchargen**! -/
inductive UebergangswareStatus where
  /-- Reguläre Ware (erstmals ab dem maßgeblichen Geltungsbeginn des vorgelagerten
      Marktteilnehmers in Verkehr gebracht): Referenz- bzw. Identifikationsnummer nach Art. 5
      Abs. 3 Buchst. a erforderlich. -/
  | keineUebergangsware
  /-- Ausschließlich Übergangsware: erstmals am `erstmaligesInverkehrbringenDatum` vor dem
      `geltungsbeginnVorgelagerterMarktteilnehmer` (z. B. `20270615 < 20270630` bei einem kleinen
      Kakaoerzeuger) auf dem Unionsmarkt in Verkehr gebracht; ein überprüfbarer Nachweis des
      früheren Inverkehrbringens genügt anstelle einer noch nicht existierenden Referenznummer. -/
  | reineUebergangsware (erstmaligesInverkehrbringenDatum : DatumZahl)
      (geltungsbeginnVorgelagerterMarktteilnehmer : DatumZahl)
      (nachweisFrueheresInverkehrbringenUeberpruefbar : Option Bool)
  /-- Mischcharge aus Übergangsware und regulärer Ware ohne vollständige Trennung: eine fehlende
      Referenznummer wird *nicht* durch den Übergangswaren-Nachweis geheilt. -/
  | mischChargeMitRegulaererWare
deriving DecidableEq, Repr

/-- Art. 5 Abs. 3 Buchst. a i. V. m. Kommissionsleitlinien `52026XC03896` Abschnitt 3 / FAQ
    Abschnitt 9: Prüft die Referenznummern-Pflicht bei direktem Bezug von einem Marktteilnehmer
    einschließlich der Ausnahme für nachgewiesene reine Übergangsware (Kleene-monoton!). -/
def referenzAnforderungErfuelltArt5Abs3 (lieferantIstMarktteilnehmer : Bool)
    (referenznummernErfasst : Option Bool) (uebergangsware : UebergangswareStatus) : Ergebnis :=
  if !lieferantIstMarktteilnehmer then .ja
  else
    let refOk := optionBoolZuErgebnis referenznummernErfasst
    let uebergangOk : Ergebnis :=
      match uebergangsware with
      | .reineUebergangsware erstDatum vorgelagerterBeginn nachweis =>
        if erstDatum < vorgelagerterBeginn then optionBoolZuErgebnis nachweis else .nein
      | .keineUebergangsware | .mischChargeMitRegulaererWare => .nein
    ergebnisOder refOk uebergangOk

/-- Sachverhalt zur Erfüllung der akteursspezifischen Pflichten nach Art. 4, 4a, 5, 6, 8–13. -/
structure AkteursPflichtenLage where
  rolle : AkteursRolle
  groesse : Unternehmensgroesse
  /-- Art. 4 Abs. 2 / Art. 4a Abs. 2 & 4: Sorgfaltserklärung übermittelt (Marktteilnehmer) bzw.
      Identifikationsnummer nach vereinfachter Erklärung oder Datenbank-Übernahme zugewiesen
      (Kleinst- bzw. Kleinprimärerzeuger; `none` → ungeklärt). -/
  erklaerungOderIdZugewiesen : Option Bool
  /-- Art. 9: Vollständige Informationssammlung (inkl. Geolokalisierung / Postanschrift) erfüllt. -/
  art9InformationenErfuellt : Ergebnis
  /-- Art. 13: Ergebnis der Prüfung vereinfachter Sorgfaltspflicht (befreit nur von Art. 10 und
      Art. 11, *nicht* von Art. 12 Abs. 3!). -/
  art13Befreiung : Ergebnis
  /-- Art. 10–11 Abs. 1: Risikobewertung (und ggf. Risikominderung) ergibt kein oder nur
      vernachlässigbares Risiko. -/
  risikoVernachlaessigbarNachArt10_11 : Option Bool
  /-- Art. 11 Abs. 2 Buchst. a–b (nur Nicht-KMU-Marktteilnehmer einschl. Nicht-KMU mit
      Spartennachweis nach Art. 2 Nr. 15a; entfällt bei wirksamer Art.-13-Befreiung!):
      Compliance-Beauftragter auf Führungsebene und unabhängige Prüfstelle vorhanden. -/
  art11Abs2NichtKmuKontrollenUndPruefstelle : Option Bool
  /-- Art. 12 Abs. 3 (nur Nicht-KMU-Marktteilnehmer einschl. Nicht-KMU mit Spartennachweis nach
      Art. 2 Nr. 15a; gilt auch bei Art.-4a- und Art.-13-Befreiung fort!): jährliche öffentliche
      Berichterstattung über die Sorgfaltspflichtregelung erfüllt. -/
  art12Abs3NichtKmuOeffentlicherBericht : Option Bool
  /-- Art. 5 Abs. 2 (nur nachgelagerte Nicht-KMU-Marktteilnehmer und Nicht-KMU-Händler):
      Registrierung im Informationssystem nach Art. 33 erfolgt. -/
  imInformationssystemRegistriert : Option Bool
  /-- Art. 5 Abs. 3 (nachgelagerte Marktteilnehmer & Händler): Lieferanten- bzw. Abnehmerdaten
      gesammelt. -/
  art5LieferkettenDatenGesammelt : Option Bool
  /-- Art. 5 Abs. 3 Buchst. a: Ist der direkte Lieferant ein Marktteilnehmer (Art. 2 Nr. 15)? -/
  lieferantIstMarktteilnehmer : Bool
  /-- Art. 5 Abs. 3 Buchst. a: Wurden die Referenznummern/IDs vom direkten Marktteilnehmer-
      Lieferanten erfasst? -/
  referenznummernErfasst : Option Bool
  /-- Übergangsware-Status bei fehlender Referenznummer im Direktbezug vom Marktteilnehmer
      (Kommissionsleitlinien Abschnitt 3 / FAQ Abschnitt 9). -/
  uebergangsware : UebergangswareStatus := .keineUebergangsware
  /-- Art. 5 Abs. 6 Satz 1 (nur Nicht-KMU nachgelagerte Marktteilnehmer/Händler): Vor dem
      Inverkehrbringen, der Bereitstellung oder Ausfuhr einschlägige Informationen über eine
      Nichtkonformität erhalten oder davon in Kenntnis gesetzt (unabhängig davon, ob bereits
      „begründete Bedenken“ vorliegen!)? -/
  einschlaegigeInfoUeberNichtkonformitaetVorHandel : Option Bool
  /-- Art. 5 Abs. 6 Satz 1: Unverzügliche Unterrichtung der zuständigen Behörden der Ziel- bzw.
      Ausfuhrmitgliedstaaten erfolgt? -/
  behoerdenUnterrichtungNachArt5Abs6Erfolgt : Option Bool
  /-- Art. 5 Abs. 6 Satz 2–3 (nur Nicht-KMU nachgelagerte Marktteilnehmer/Händler): Liegen vor
      Inverkehrbringen begründete Bedenken vor? -/
  begruendeteBedenkenVorHandel : Option Bool
  /-- Art. 5 Abs. 6 Satz 2–3: Ergibt die daraufhin durchgeführte Überprüfung kein/vernachlässigbares
      Risiko? -/
  ueberpruefungNachArt5Abs6Positiv : Option Bool
deriving DecidableEq, Repr

/-- Art. 4, 4a, 5, 8–13: Erfüllt der Akteur seine spezifischen Vorab-Pflichten vor dem
    Inverkehrbringen, der Bereitstellung auf dem Markt oder der Ausfuhr?
    * Für `.marktteilnehmer` und `.kleinstOderKleinPrimaererzeuger` (einschl. Nicht-KMU mit
      Spartennachweis nach Art. 2 Nr. 15a): Art. 4a befreit nicht von Art. 11 Abs. 2 und
      Art. 12 Abs. 3; Art. 13 befreit von **Art. 10 und Art. 11** (einschl. Art. 11 Abs. 2),
      lässt aber **Art. 12 Abs. 3** für Nicht-KMU unberührt!
    * Für `.nachgelagerterMarktteilnehmer` und `.haendler`: prüft regulär Lieferkettendaten
      (Art. 5 Abs. 3), Referenznummern sowie für Nicht-KMU Registrierung (Abs. 2),
      Vorab-Behördenunterrichtung (Abs. 6 Satz 1) und Bedenken-Überprüfung (Abs. 6 Satz 2–3).
      Nach Abschnitt 3 der Kommissionsleitlinie (`52026XC03896`) ist nachgewiesene **reine
      Übergangsware** (`erstDatum < vorgelagerterBeginn`, keine Mischcharge) auf Akteursebene
      vollständig von diesen Art.-5-Pflichten (einschl. Nicht-KMU-Registrierung) ausgenommen;
      bei offenem Nachweis (`none`) ergibt sich `.offen` (Kleene-monoton). -/
def akteursPflichtenErfuellt (a : AkteursPflichtenLage) : Ergebnis :=
  match a.rolle with
  | .marktteilnehmer | .kleinstOderKleinPrimaererzeuger =>
    let erklOk := optionBoolZuErgebnis a.erklaerungOderIdZugewiesen
    let art10_11Risiko := optionBoolZuErgebnis a.risikoVernachlaessigbarNachArt10_11
    let art11Abs2Ok : Ergebnis :=
      if istKMUOderNatuerlichePerson a.groesse then .ja
      else optionBoolZuErgebnis a.art11Abs2NichtKmuKontrollenUndPruefstelle
    let volleArt10_11Ok := ergebnisUnd art10_11Risiko art11Abs2Ok
    -- Art. 13 Abs. 1 befreit von Art. 10 UND Art. 11 (einschl. Art. 11 Abs. 2):
    let art10_11MitArt13Ok := ergebnisOder a.art13Befreiung volleArt10_11Ok
    -- Art. 12 Abs. 3 gilt für Nicht-KMU unabhängig von Art. 4a und Art. 13 fort:
    let art12Abs3Ok : Ergebnis :=
      if istKMUOderNatuerlichePerson a.groesse then .ja
      else optionBoolZuErgebnis a.art12Abs3NichtKmuOeffentlicherBericht
    ergebnisUnd erklOk
      (ergebnisUnd a.art9InformationenErfuellt (ergebnisUnd art10_11MitArt13Ok art12Abs3Ok))
  | .nachgelagerterMarktteilnehmer | .haendler =>
    let datenOk := optionBoolZuErgebnis a.art5LieferkettenDatenGesammelt
    let refOk :=
      referenzAnforderungErfuelltArt5Abs3 a.lieferantIstMarktteilnehmer
        a.referenznummernErfasst a.uebergangsware
    let nichtKmuArt5Ok : Ergebnis :=
      if istKMUOderNatuerlichePerson a.groesse then .ja
      else
        let regOk := optionBoolZuErgebnis a.imInformationssystemRegistriert
        -- Art. 5 Abs. 6 Satz 1: unverzügliche Behördenunterrichtung bei einschlägigen
        -- Nichtkonformitäts-Informationen vor Handel (auch ohne begründete Bedenken!):
        let art5Abs6Satz1Ok :=
          ergebnisOder
            (optionBoolNichtZuErgebnis a.einschlaegigeInfoUeberNichtkonformitaetVorHandel)
            (optionBoolZuErgebnis a.behoerdenUnterrichtungNachArt5Abs6Erfolgt)
        -- Art. 5 Abs. 6 Satz 2–3: Überprüfung bei begründeten Bedenken:
        let art5Abs6Satz2_3Ok :=
          ergebnisOder
            (optionBoolNichtZuErgebnis a.begruendeteBedenkenVorHandel)
            (optionBoolZuErgebnis a.ueberpruefungNachArt5Abs6Positiv)
        ergebnisUnd regOk (ergebnisUnd art5Abs6Satz1Ok art5Abs6Satz2_3Ok)
    let regulaerOk := ergebnisUnd datenOk (ergebnisUnd refOk nichtKmuArt5Ok)
    let uebergangBefreit : Ergebnis :=
      match a.uebergangsware with
      | .reineUebergangsware erstDatum vorgelagerterBeginn nachweis =>
        if erstDatum < vorgelagerterBeginn then optionBoolZuErgebnis nachweis else .nein
      | _ => .nein
    ergebnisOder uebergangBefreit regulaerOk

/-- Sachverhalt zur Bevollmächtigung nach Art. 6 Abs. 1–3. -/
structure BevollmaechtigungLageArt6 where
  /-- Rolle des Auftraggebers (Art. 6 gilt nur für Marktteilnehmer bzw. Primärerzeuger). -/
  auftraggeberRolle : AkteursRolle
  /-- Unternehmensgröße des Auftraggebers (für die Sonderregel Art. 6 Abs. 3). -/
  auftraggeberGroesse : Unternehmensgroesse
  /-- Liegt eine wirksame Beauftragung (Vollmacht) zur Übermittlung der Sorgfalts- bzw.
      vereinfachten Erklärung vor (Art. 6 Abs. 1)? -/
  vollmachtErteilt : Option Bool
  /-- Hat eine zuständige Behörde die Vollmachtskopie angefordert (Art. 6 Abs. 2)? -/
  vollmachtKopieAngefordert : Bool
  /-- Wurde die Vollmachtskopie in einer Amtssprache der Union sowie der Sprache des
      Bearbeitungs-Mitgliedstaats (oder ersatzweise Englisch) vorgelegt (Art. 6 Abs. 2)? -/
  vollmachtKopieSprachkonformVorgelegt : Option Bool
  /-- Nutzt der Auftraggeber die Sonderbevollmächtigung des nächsten nachgelagerten Akteurs nach
      Art. 6 Abs. 3? -/
  beauftragungNaechsterNachgelagerterArt6Abs3 : Bool
  /-- Unternehmensgröße des nach Art. 6 Abs. 3 beauftragten nächsten nachgelagerten Marktteilnehmers
      oder Händlers (darf ausdrücklich *keine* natürliche Person und *kein* Kleinstunternehmen sein;
      `none` → ehrlich `.offen` unter Art. 6 Abs. 3). -/
  naechsterNachgelagerterGroesse : Option Unternehmensgroesse := none
  /-- Hat der nach Art. 6 Abs. 3 beauftragte nächste nachgelagerte Akteur die Erklärung vor seinem
      Handel im Namen des Marktteilnehmers übermittelt (Art. 6 Abs. 3 Satz 2;
      `none` → ehrlich `.offen` unter Art. 6 Abs. 3)? -/
  erklaerungDurchNaechstenNachgelagertenUebermittelt : Option Bool := none
deriving DecidableEq, Repr

/-- Ergebnis der Bevollmächtigungsprüfung nach Art. 6 Abs. 1–3.
    Hinweis zum Vertrag: `verantwortungArt3BleibtBeiMarktteilnehmer` ist kraft gesetzlicher
    Nicht-Delegierbarkeit (Art. 6 Abs. 1 Satz 2, Abs. 3 Satz 3) stets `true`; die materiellen
    Voraussetzungen einer wirksamen Bevollmächtigung prüft `bevollmaechtigungKonform`. -/
structure BevollmaechtigungErgebnisArt6 where
  bevollmaechtigungKonform : Ergebnis
  verantwortungArt3BleibtBeiMarktteilnehmer : Bool := true
deriving DecidableEq, Repr

/-- Art. 6 Abs. 1–3: Prüft die tatbestandlichen Voraussetzungen einer Bevollmächtigung zur
    Erklärungsübermittlung (Rolle, Vollmacht, Sprachkopie nach Abs. 2 sowie Größen- und
    Vorab-Übermittlungsregeln des Abs. 3) bei gesetzlich fortbestehender Art.-3-Verantwortung
    des Marktteilnehmers. -/
def pruefeBevollmaechtigungArt6 (b : BevollmaechtigungLageArt6) : BevollmaechtigungErgebnisArt6 :=
  let istMarktteilnehmer : Bool :=
    match b.auftraggeberRolle with
    | .marktteilnehmer | .kleinstOderKleinPrimaererzeuger => true
    | .nachgelagerterMarktteilnehmer | .haendler => false
  let istNatuerlichOderKleinst : Unternehmensgroesse → Bool
    | .natuerlichePerson | .kleinstunternehmen => true
    | .kleinesUnternehmen | .mittleresUnternehmen | .nichtKMU => false
  let konform : Ergebnis :=
    if !istMarktteilnehmer then .nein
    else
      let vollmachtOk := optionBoolZuErgebnis b.vollmachtErteilt
      let kopieOk : Ergebnis :=
        if !b.vollmachtKopieAngefordert then .ja
        else optionBoolZuErgebnis b.vollmachtKopieSprachkonformVorgelegt
      let abs3Ok : Ergebnis :=
        if !b.beauftragungNaechsterNachgelagerterArt6Abs3 then .ja
        else if !istNatuerlichOderKleinst b.auftraggeberGroesse then .nein
        else
          let groesseOk : Ergebnis :=
            match b.naechsterNachgelagerterGroesse with
            | none => .offen
            | some g => if istNatuerlichOderKleinst g then .nein else .ja
          let uebermitteltOk :=
            optionBoolZuErgebnis b.erklaerungDurchNaechstenNachgelagertenUebermittelt
          ergebnisUnd groesseOk uebermitteltOk
      ergebnisUnd vollmachtOk (ergebnisUnd kopieOk abs3Ok)
  { bevollmaechtigungKonform := konform, verantwortungArt3BleibtBeiMarktteilnehmer := true }

/-- Art. 4 Abs. 3, Art. 5 Abs. 4, Art. 9 Abs. 1, Art. 12 Abs. 5: Ist die 5-Jahres-
    Aufbewahrungspflicht eingehalten? -/
def aufbewahrungFuenfJahreKonform (aufbewahrungsJahre : Nat) : Bool :=
  aufbewahrungsJahre ≥ aufbewahrungsfristJahre

/-! ## Beidseitige Grenzwert-, Stichtags-, Sprach- und Monotonietheoreme -/

/-- Art. 2 Nr. 28 Polygonschwelle: Genau `4 ha` (`40 000 m²`) erfordert *noch kein* Polygon. -/
theorem polygon_grenze_exakt_4ha :
    polygonErforderlichArt2Nr28 .kaffee 40000 = false := rfl

/-- Art. 2 Nr. 28 Polygonschwelle: `40 001 m²` (> 4 ha) erfordert bei Nicht-Rindern ein Polygon. -/
theorem polygon_grenze_ueber_4ha :
    polygonErforderlichArt2Nr28 .kaffee 40001 = true := rfl

/-- Art. 2 Nr. 28 Rinderausnahme: Auch weit über `4 ha` (`500 000 m²`) erfordert Rinderhaltung
    kein Polygon, sondern nur Betriebskoordinaten. -/
theorem polygon_rinder_ausnahme :
    polygonErforderlichArt2Nr28 .rinder 500000 = false := rfl

/-- Art. 2 Nr. 28 Dezimalstellen-Cliff: `5` Dezimalstellen genügen nicht (`.nein`),
    `6` Dezimalstellen genügen (`.ja`); unbekannter Standortbefund ergibt ehrlich `.offen`. -/
theorem geolokalisierung_dezimalstellen_cliff :
    geolokalisierungKonform
      { rohstoff := .soja, rolle := .marktteilnehmer, grundstueckFlaecheQm := some 40000,
        dezimalstellen := 5, punktKoordinateAngegeben := some true, polygonAngegeben := some false,
        postanschriftAngegeben := some false } = .nein ∧
    geolokalisierungKonform
      { rohstoff := .soja, rolle := .marktteilnehmer, grundstueckFlaecheQm := some 40000,
        dezimalstellen := 6, punktKoordinateAngegeben := some true, polygonAngegeben := some false,
        postanschriftAngegeben := some false } = .ja ∧
    geolokalisierungKonform
      { rohstoff := .soja, rolle := .marktteilnehmer, grundstueckFlaecheQm := none,
        dezimalstellen := 6, punktKoordinateAngegeben := some true, polygonAngegeben := some false,
        postanschriftAngegeben := some false } = .offen := ⟨rfl, rfl, rfl⟩

/-- Art. 4a Abs. 5: Kleinst- oder Kleinprimärerzeuger dürfen selbst bei > 4 ha die Geolokalisierung
    durch die Postanschrift ersetzen. -/
theorem primaererzeuger_postanschrift_ersetzt_polygon :
    geolokalisierungKonform
      { rohstoff := .holz, rolle := .kleinstOderKleinPrimaererzeuger,
        grundstueckFlaecheQm := some 80000, dezimalstellen := 0,
        punktKoordinateAngegeben := some false, polygonAngegeben := some false,
        postanschriftAngegeben := some true } = .ja := rfl

/-- Art. 2 Nr. 13 Holz-Asymmetrie: Waldschädigung ohne Entwaldung sperrt Holz (`.nein`),
    aber nicht Kaffee (`.ja`). -/
theorem entwaldungsfrei_waldschaedigung_nur_holz :
    istEntwaldungsfreiArt2Nr13
      { rohstoff := .holz, flaecheEntwaldetNachStichtag := some false,
        waldschaedigungNachStichtag := some true } = .nein ∧
    istEntwaldungsfreiArt2Nr13
      { rohstoff := .kaffee, flaecheEntwaldetNachStichtag := some false,
        waldschaedigungNachStichtag := some true } = .ja := ⟨rfl, rfl⟩

/-- Art. 10 Abs. 3: Eine gültige FLEGT-Genehmigung heilt eine offene Legalitätsprüfung nach
    Art. 3 Buchst. b bei Holzerzeugnissen (`.ja`), aber nicht bei Rindern (`.offen`);
    eine ungeklärte Erklärungslage nach Art. 3 Buchst. c ergibt ehrlich `.offen`. -/
theorem flegt_fiktion_nur_holz :
    inverkehrbringenZulaessigArt3
      { entwaldungsfreiheit :=
          { rohstoff := .holz, flaecheEntwaldetNachStichtag := some false,
            waldschaedigungNachStichtag := some false },
        rechtskonformErzeugerland := none, gueltigeFlegtGenehmigung := true,
        erklaerungVorhanden := some true } = .ja ∧
    inverkehrbringenZulaessigArt3
      { entwaldungsfreiheit :=
          { rohstoff := .rinder, flaecheEntwaldetNachStichtag := some false,
            waldschaedigungNachStichtag := none },
        rechtskonformErzeugerland := none, gueltigeFlegtGenehmigung := true,
        erklaerungVorhanden := some true } = .offen ∧
    inverkehrbringenZulaessigArt3
      { entwaldungsfreiheit :=
          { rohstoff := .holz, flaecheEntwaldetNachStichtag := some false,
            waldschaedigungNachStichtag := some false },
        rechtskonformErzeugerland := some true, gueltigeFlegtGenehmigung := false,
        erklaerungVorhanden := none } = .offen := ⟨rfl, rfl, rfl⟩

/-- **Stichtags-Doppelgeltung in Art. 37 Abs. 2 & Abs. 3 in der Wortlautlesart (`.wortlautInklusiv`,
    DE/EN/FR identisch):**
    Am exakt einen Tag `31. Dezember 2029` (`20291231`, bzw. dem jeweiligen Fassungsstichtag) ordnet
    Art. 37 Abs. 2 beim strengen Wortlaut („bis zum 31. Dezember 2029“ / „until 31 December 2029“ /
    „jusqu’au 31 décembre 2029“) für vor dem `29. Juni 2023` erzeugtes Holz bei erstmaligem
    Inverkehrbringen die Fortgeltung der `VO (EU) Nr. 995/2010` an, während Art. 37 Abs. 3 für
    dasselbe Holz bereits die Einhaltung von `Art. 3 EUDR` („ab dem 31. Dezember 2029“) vorschreibt.
    Zur abweichenden Verwaltungspraxis ohne Überlappung nach Kommissionsleitlinie `C/2026/3896`
    (Abschnitt 3, Tabelle S. 10 DE/EN/FR, `.kommissionsleitlinieExklusiv`) siehe
    `art37_lesartenvergleich_wortlaut_vs_kommissionsleitlinie`. -/
theorem art37_doppelgeltung_stichtag_20291231 (f : EudrFassung) :
    vo995_2010GiltFortArt37Abs2 f .erstmaligesInverkehrbringen 20230628
      (altholzUebergangsStichtag f) true .wortlautInklusiv = true ∧
    eudrArt3GiltFuerAltholzArt37Abs3 f .erstmaligesInverkehrbringen 20230628
      (altholzUebergangsStichtag f) true = true := by
  cases f <;> decide

/-- **Lesartenvergleich zu Art. 37 Abs. 2–3 am Übergang `20291230` / `20291231` / `20300101`:**
    * **Wortlautlesart (`.wortlautInklusiv`):** `[(true, false), (true, true), (false, true)]` —
      eintägige Doppelgeltung am `31. Dezember 2029` (sowohl unter `.nach2025_2650` als auch unter
      `.nach2026_2102`).
    * **Kommissionsleitlinie `C/2026/3896` (`.kommissionsleitlinieExklusiv`, Abschnitt 3, Tabelle
      S. 10 DE/EN/FR):** `[(true, false), (false, true), (false, true)]` — strikte gegenseitige
      Ausschließlichkeit an jedem Stichtag. -/
theorem art37_lesartenvergleich_wortlaut_vs_kommissionsleitlinie :
    let tage : List DatumZahl := [20291230, 20291231, 20300101]
    let paar (f : EudrFassung) (l : LesartArt37Abs2Stichtag) (d : DatumZahl) : Bool × Bool :=
      (vo995_2010GiltFortArt37Abs2 f .erstmaligesInverkehrbringen 20230628 d true l,
       eudrArt3GiltFuerAltholzArt37Abs3 f .erstmaligesInverkehrbringen 20230628 d true)
    tage.map (paar .nach2025_2650 .wortlautInklusiv) =
      [(true, false), (true, true), (false, true)] ∧
    tage.map (paar .nach2026_2102 .wortlautInklusiv) =
      [(true, false), (true, true), (false, true)] ∧
    tage.map (paar .nach2025_2650 .kommissionsleitlinieExklusiv) =
      [(true, false), (false, true), (false, true)] ∧
    tage.map (paar .nach2026_2102 .kommissionsleitlinieExklusiv) =
      [(true, false), (false, true), (false, true)] := by
  decide

/-- **Strikte Exklusivität unter der Kommissionsleitlinie `C/2026/3896`:**
    Für jedes Datum `datum`, jede Fassung `f`, jeden Geschäftsvorgang `vorgang` und jedes
    Rohstoff-Erzeugungsdatum schließen sich die EUTR-Fortgeltung nach Art. 37 Abs. 2
    (`.kommissionsleitlinieExklusiv`) und Art. 3 EUDR nach Art. 37 Abs. 3 gegenseitig aus. -/
theorem art37_kommissionsleitlinie_keine_doppelgeltung
    (f : EudrFassung) (vorgang : GeschaeftsvorgangEUDR)
    (erzeugungsDatumRohstoff datum : DatumZahl) (altHolzVO995 : Bool) :
    ¬ (vo995_2010GiltFortArt37Abs2 f vorgang erzeugungsDatumRohstoff datum altHolzVO995
          .kommissionsleitlinieExklusiv = true ∧
       eudrArt3GiltFuerAltholzArt37Abs3 f vorgang erzeugungsDatumRohstoff datum altHolzVO995 = true) := by
  intro ⟨h1, h2⟩
  simp only [vo995_2010GiltFortArt37Abs2, eudrArt3GiltFuerAltholzArt37Abs3,
    Bool.and_eq_true, decide_eq_true_eq] at h1 h2
  exact Nat.not_lt_of_ge h2.2 h1.2

/-- **Art. 37 Abs. 3 Geschäftsvorgangs-Differenzierung & Art.-3-Verknüpfung:**
    Für vor dem `29. Juni 2023` erzeugtes EUTR-Holz ab `31. Dezember 2029` greift die Ausnahme von
    Art. 1 Abs. 2 ausschließlich beim **erstmaligen Inverkehrbringen** (`.nurArt3NachArt37Abs3Altholz`,
    abhängig von Art. 3), **nicht** bei bloßer Bereitstellung oder Ausfuhr (`.nichtErfasst`). -/
theorem art37_abs3_altholz_nur_inverkehrbringen_und_art3 :
    let basis (v : GeschaeftsvorgangEUDR) : ErzeugnisAnwendungsLage :=
      { rohstoff := .holz, anhangI := .regulaerImAnhangI,
        enthaeltOderVerwendetRohstoff := true, artOderMaterialAusgenommenAnm1Bis4 := false,
        musterOderPruefungAnm5 := false, ausschliesslichLebenszyklusAbfall := false,
        nebenproduktAusNichtAbfall := false, sonstigePositionsAusnahme := false,
        verpackung := .keineVerpackung, geschaeftsvorgang := v,
        erzeugungsDatumRohstoff := 20230628, handelsDatum := 20300101,
        altHolzNachVO995_2010 := true }
    erzeugnisAnwendungsUmfang (basis .erstmaligesInverkehrbringen) = .nurArt3NachArt37Abs3Altholz ∧
    erzeugnisAnwendungsUmfang (basis .bereitstellungAufDemMarkt) = .nichtErfasst ∧
    erzeugnisAnwendungsUmfang (basis .ausfuhr) = .nichtErfasst ∧
    erzeugnisZulaessigNachAnwendungUndArt3 (basis .erstmaligesInverkehrbringen) .nein = .nein ∧
    erzeugnisZulaessigNachAnwendungUndArt3 (basis .erstmaligesInverkehrbringen) .ja = .ja :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- **Invarianz gegenüber späteren Verarbeitungsdaten (Art. 1 Abs. 2, Kommissionsleitlinie
    `C/2026/3896` Abschnitt 3 S. 9):**
    Das optionale spätere Herstellungs- oder Verarbeitungsdatum eines Folgeerzeugnisses ändert
    `erzeugnisAnwendungsUmfang` niemals — damit bleibt auch die Kleene-Monotonie über
    `verarbeitungsDatumFolgeerzeugnis` gewahrt und vor dem `29. Juni 2023` erzeugte Rohstoffe
    werden durch spätere Verarbeitung nicht in den EUDR-Anwendungsbereich hineingezogen. -/
theorem erzeugnisAnwendungsUmfang_invarianz_verarbeitungsdatum
    (e : ErzeugnisAnwendungsLage) (v : Option DatumZahl) :
    erzeugnisAnwendungsUmfang { e with verarbeitungsDatumFolgeerzeugnis := v } =
      erzeugnisAnwendungsUmfang e := rfl

/-- **Art. 1 Abs. 2 & Kommissionsleitlinie `C/2026/3896` Abschnitt 3 S. 9 (Folgeerzeugnis-Stichtag):**
    1. Schokolade (`rohstoff := .kakao`), hergestellt am `1. Januar 2024`
       (`verarbeitungsDatumFolgeerzeugnis := some 20240101`) ausschließlich aus am `28. Juni 2023`
       geerntetem Kakao (`erzeugungsDatumRohstoff := 20230628`) und am `15. Januar 2027` in Verkehr
       gebracht (`handelsDatum := 20270115`), fällt **nicht** in den Anwendungsbereich
       (`.nichtErfasst`), sodass `erzeugnisZulaessigNachAnwendungUndArt3 e .nein = .ja`.
    2. Dieselbe Schokolade aus am `29. Juni 2023` geerntetem Kakao (`erzeugungsDatumRohstoff :=
       20230629`) ist **voll erfasst** (`.vollErfasst`) und bei verletztem Art. 3 unzulässig
       (`erzeugnisZulaessigNachAnwendungUndArt3 e .nein = .nein`).
    3. Universell ist `erzeugnisAnwendungsUmfang` invariant gegenüber
       `verarbeitungsDatumFolgeerzeugnis`. -/
theorem art1_abs2_folgeerzeugnis_massgeblich_rohstoffdatum :
    let schokolade (kakaoErnte : DatumZahl) : ErzeugnisAnwendungsLage :=
      { rohstoff := .kakao, anhangI := .regulaerImAnhangI,
        enthaeltOderVerwendetRohstoff := true, artOderMaterialAusgenommenAnm1Bis4 := false,
        musterOderPruefungAnm5 := false, ausschliesslichLebenszyklusAbfall := false,
        nebenproduktAusNichtAbfall := false, sonstigePositionsAusnahme := false,
        verpackung := .keineVerpackung, geschaeftsvorgang := .erstmaligesInverkehrbringen,
        erzeugungsDatumRohstoff := kakaoErnte,
        verarbeitungsDatumFolgeerzeugnis := some 20240101,
        handelsDatum := 20270115, altHolzNachVO995_2010 := false }
    erzeugnisAnwendungsUmfang (schokolade 20230628) = .nichtErfasst ∧
    erzeugnisZulaessigNachAnwendungUndArt3 (schokolade 20230628) .nein = .ja ∧
    erzeugnisAnwendungsUmfang (schokolade 20230629) = .vollErfasst ∧
    erzeugnisZulaessigNachAnwendungUndArt3 (schokolade 20230629) .nein = .nein ∧
    (∀ (e : ErzeugnisAnwendungsLage) (v : Option DatumZahl),
      erzeugnisAnwendungsUmfang { e with verarbeitungsDatumFolgeerzeugnis := v } =
        erzeugnisAnwendungsUmfang e) :=
  ⟨rfl, rfl, rfl, rfl, fun _ _ => rfl⟩

/-- **DE vs. EN/FR-Sprachdivergenz in Art. 2 Nr. 15b (auch nach Berichtigung `32025R2650R(01)`):**
    Bei teilweiser Abdeckung der relevanten Vorprodukte verneinen EN/FR („all of which“ / „faisant
    tous l’objet“) den Status als nachgelagerter Marktteilnehmer eindeutig (`.nein`), während der
    deutsche Wortlaut ohne „allesamt“ unklar bleibt (`.offen`); unbekannte Abdeckung ergibt stets
    `.offen`. -/
theorem art2_15b_sprachdivergenz_mischung :
    istNachgelagerterMarktteilnehmerArt2Nr15b .enFrAlleVorprodukteAbgedeckt true
      .teilweiseAbgedeckt = .nein ∧
    istNachgelagerterMarktteilnehmerArt2Nr15b .deWortlautUnklarBeiMischung true
      .teilweiseAbgedeckt = .offen ∧
    istNachgelagerterMarktteilnehmerArt2Nr15b .enFrAlleVorprodukteAbgedeckt true
      .unbekannt = .offen := ⟨rfl, rfl, rfl⟩

/-- **Aufschub-Asymmetrie in Art. 38 Abs. 3 (i. d. F. `VO (EU) 2025/2650`):**
    Ein kleines Unternehmen (am `31. 12. 2024` niedergelassen, Nicht-EUTR-Erzeugnis) erhält als
    *Marktteilnehmer* den Aufschub bis `30. Juni 2027` (`20270630`), als *nachgelagerter
    Marktteilnehmer* oder *Händler* hingegen nicht (`30. Dezember 2026`, `20261230`). -/
theorem art38_abs3_aufschub_asymmetrie_klein :
    massgeblicherGeltungsbeginnArt38 .nach2026_2102 .marktteilnehmer .kleinesUnternehmen true
      false .regulaerImAnhangI = 20270630 ∧
    massgeblicherGeltungsbeginnArt38 .nach2026_2102 .nachgelagerterMarktteilnehmer
      .kleinesUnternehmen true false .regulaerImAnhangI = 20261230 ∧
    massgeblicherGeltungsbeginnArt38 .nach2026_2102 .haendler .kleinesUnternehmen true
      false .regulaerImAnhangI = 20261230 := ⟨rfl, rfl, rfl⟩

/-- **Art. 38 Abs. 3 Fassungsgrenze für natürliche Personen:**
    In der Erstfassung (`32023R1115`) und nach `VO (EU) 2024/3234` galt der 6-Monats-Aufschub
    ausschließlich für niedergelassene Kleinst- oder Kleinunternehmen — eine `.natuerlichePerson`
    ohne diese Einordnung unterfiel dem allgemeinen Stichtag (`20241230` bzw. `20251230`); erst
    `VO (EU) 2025/2650` bezog natürliche Personen unabhängig von der Rechtsform ein (`20270630`). -/
theorem art38_abs3_natuerliche_person_erst_ab_2025_2650 :
    massgeblicherGeltungsbeginnArt38 .erstfassung2023 .marktteilnehmer .natuerlichePerson true
      false .regulaerImAnhangI = 20241230 ∧
    massgeblicherGeltungsbeginnArt38 .nach2024_3234 .marktteilnehmer .natuerlichePerson true
      false .regulaerImAnhangI = 20251230 ∧
    massgeblicherGeltungsbeginnArt38 .nach2025_2650 .marktteilnehmer .natuerlichePerson true
      false .regulaerImAnhangI = 20270630 := ⟨rfl, rfl, rfl⟩

/-- Gestaffelte Geltungsaufschübe über alle vier Gesetzesfassungen (`2024` → `2025` → `2026` sowie
    `DelVO (EU) 2026/2102`-Neuzugänge `2027`). -/
theorem aufschub_chronologie_streng_steigend :
    geltungsbeginnAllgemein .erstfassung2023 < geltungsbeginnAllgemein .nach2024_3234 ∧
    geltungsbeginnAllgemein .nach2024_3234 < geltungsbeginnAllgemein .nach2025_2650 ∧
    geltungsbeginnAllgemein .nach2026_2102 < stichtagAnhangINeu2026 := by
  decide

/-- Anhang I `DelVO (EU) 2026/2102`: Neue Position (z. B. löslicher Kaffee `2101 11 00`) gilt am
    `29. 12. 2027` noch nicht (`.nein`), aber ab dem `30. 12. 2027` (`.ja`). -/
theorem anhangI_2026_2102_stichtag_cliff :
    erzeugnisImAnwendungsbereich
      { rohstoff := .kaffee, anhangI := .neu2026_2102AbEnde2027,
        enthaeltOderVerwendetRohstoff := true, artOderMaterialAusgenommenAnm1Bis4 := false,
        musterOderPruefungAnm5 := false, ausschliesslichLebenszyklusAbfall := false,
        nebenproduktAusNichtAbfall := false, sonstigePositionsAusnahme := false,
        verpackung := .keineVerpackung, geschaeftsvorgang := .erstmaligesInverkehrbringen,
        erzeugungsDatumRohstoff := 20270101, handelsDatum := 20271229, altHolzNachVO995_2010 := false } = .nein ∧
    erzeugnisImAnwendungsbereich
      { rohstoff := .kaffee, anhangI := .neu2026_2102AbEnde2027,
        enthaeltOderVerwendetRohstoff := true, artOderMaterialAusgenommenAnm1Bis4 := false,
        musterOderPruefungAnm5 := false, ausschliesslichLebenszyklusAbfall := false,
        nebenproduktAusNichtAbfall := false, sonstigePositionsAusnahme := false,
        verpackung := .keineVerpackung, geschaeftsvorgang := .erstmaligesInverkehrbringen,
        erzeugungsDatumRohstoff := 20270101, handelsDatum := 20271230, altHolzNachVO995_2010 := false } = .ja :=
  ⟨rfl, rfl⟩

/-- Anhang I Abs. 2 Abfall-Gegenausnahme: Reines Altpapier (Lebenszyklus-Abfall) ist ausgenommen
    (`.nein`), Sägespäne als Nebenprodukt aus Frischholz (Nicht-Abfall-Prozess) hingegen erfasst
    (`.ja`). -/
theorem anhangI_abfall_vs_nebenprodukt :
    erzeugnisImAnwendungsbereich
      { rohstoff := .holz, anhangI := .regulaerImAnhangI,
        enthaeltOderVerwendetRohstoff := true, artOderMaterialAusgenommenAnm1Bis4 := false,
        musterOderPruefungAnm5 := false, ausschliesslichLebenszyklusAbfall := true,
        nebenproduktAusNichtAbfall := false, sonstigePositionsAusnahme := false,
        verpackung := .keineVerpackung, geschaeftsvorgang := .erstmaligesInverkehrbringen,
        erzeugungsDatumRohstoff := 20260101, handelsDatum := 20270101, altHolzNachVO995_2010 := false } = .nein ∧
    erzeugnisImAnwendungsbereich
      { rohstoff := .holz, anhangI := .regulaerImAnhangI,
        enthaeltOderVerwendetRohstoff := true, artOderMaterialAusgenommenAnm1Bis4 := false,
        musterOderPruefungAnm5 := false, ausschliesslichLebenszyklusAbfall := true,
        nebenproduktAusNichtAbfall := true, sonstigePositionsAusnahme := false,
        verpackung := .keineVerpackung, geschaeftsvorgang := .erstmaligesInverkehrbringen,
        erzeugungsDatumRohstoff := 20260101, handelsDatum := 20270101, altHolzNachVO995_2010 := false } = .ja :=
  ⟨rfl, rfl⟩

/-- Art. 13 Abs. 2 Rückfallklausel: Begründete Bedenken nach Art. 31 sperren die vereinfachte
    Sorgfaltspflicht sofort (`.nein`), selbst bei Erzeugung in einem Land mit geringem Risiko. -/
theorem art13_rueckfall_bei_bedenken :
    vereinfachteSorgfaltZulaessigArt13
      { alleRohstoffeAusGeringRisikoLand := true,
        umgehungsUndVermischungsrisikoVernachlaessigbar := some true,
        gegeninformationenOderBedenkenArt31 := some true,
        anwendungArt13Untersagt := false } = .nein ∧
    vereinfachteSorgfaltZulaessigArt13
      { alleRohstoffeAusGeringRisikoLand := true,
        umgehungsUndVermischungsrisikoVernachlaessigbar := some true,
        gegeninformationenOderBedenkenArt31 := some false,
        anwendungArt13Untersagt := false } = .ja := ⟨rfl, rfl⟩

/-- **Art. 5 Abs. 3 Buchst. a (nach `VO (EU) 2025/2650`) & Übergangsware vs. Mischcharge:**
    1. Bei regulärer Ware muss nur der erste nachgelagerte Akteur (Lieferant = Marktteilnehmer)
       Referenznummern erfassen (`.nein` vs. `.ja`).
    2. Bei **reiner Übergangsware** eines kleinen Kakaoerzeugers (`20270615 < 20270630`) genügt im
       Direktbezug ein überprüfbarer Nachweis des früheren Inverkehrbringens (`.ja`); ohne Nachweis
       (`.nein`), bei offenem Nachweis (`.offen`) oder bei einer **Mischcharge** (`.nein`) fehlt
       die Erfüllung. -/
theorem art5_referenznummern_und_uebergangsware_vs_mischcharge :
    let basis (liefMt : Bool) (ueb : UebergangswareStatus) : AkteursPflichtenLage :=
      { rolle := .haendler, groesse := .kleinesUnternehmen,
        erklaerungOderIdZugewiesen := none, art9InformationenErfuellt := .offen,
        art13Befreiung := .offen, risikoVernachlaessigbarNachArt10_11 := none,
        art11Abs2NichtKmuKontrollenUndPruefstelle := none,
        art12Abs3NichtKmuOeffentlicherBericht := none,
        imInformationssystemRegistriert := none,
        art5LieferkettenDatenGesammelt := some true, lieferantIstMarktteilnehmer := liefMt,
        referenznummernErfasst := some false, uebergangsware := ueb,
        einschlaegigeInfoUeberNichtkonformitaetVorHandel := some false,
        behoerdenUnterrichtungNachArt5Abs6Erfolgt := none,
        begruendeteBedenkenVorHandel := some false,
        ueberpruefungNachArt5Abs6Positiv := none }
    akteursPflichtenErfuellt (basis true .keineUebergangsware) = .nein ∧
    akteursPflichtenErfuellt (basis false .keineUebergangsware) = .ja ∧
    akteursPflichtenErfuellt (basis true (.reineUebergangsware 20270615 20270630 (some true))) = .ja ∧
    akteursPflichtenErfuellt (basis true (.reineUebergangsware 20270615 20270630 (some false))) = .nein ∧
    akteursPflichtenErfuellt (basis true (.reineUebergangsware 20270615 20270630 none)) = .offen ∧
    akteursPflichtenErfuellt (basis true .mischChargeMitRegulaererWare) = .nein :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Kommissionsleitlinie (`52026XC03896`) Abschnitt 3 — Vollständige Ausnahme für reine
    Übergangsware auf Akteursebene:** Ein nachgelagerter Nicht-KMU-Händler, der ausschließlich
    nachweislich vor dem Geltungsbeginn des Kleinbetriebs in Verkehr gebrachten Kakao
    (`20270615 < 20270630`) weiterverkauft, erfüllt `akteursPflichtenErfuellt` (`.ja`), selbst
    ohne Registrierung im Informationssystem (`some false` oder `none`) und ohne erfasste
    Referenznummern (`some false`). Bei ungeklärtem Nachweis (`none`) ergibt sich `.offen`
    (bzw. `.ja`, wenn reguläre Pflichten erfüllt sind), bei fehlendem Nachweis (`some false`),
    Mischcharge oder Stichtag-Gleichheit (`20270630 ≥ 20270630`) dagegen `.nein`. -/
theorem art5_reine_uebergangsware_befreit_nichtkmu_haendler :
    let fall (reg : Option Bool) (ref : Option Bool) (ueb : UebergangswareStatus) :
        AkteursPflichtenLage :=
      { rolle := .haendler, groesse := .nichtKMU,
        erklaerungOderIdZugewiesen := none, art9InformationenErfuellt := .offen,
        art13Befreiung := .offen, risikoVernachlaessigbarNachArt10_11 := none,
        art11Abs2NichtKmuKontrollenUndPruefstelle := none,
        art12Abs3NichtKmuOeffentlicherBericht := none,
        imInformationssystemRegistriert := reg,
        art5LieferkettenDatenGesammelt := some true, lieferantIstMarktteilnehmer := true,
        referenznummernErfasst := ref, uebergangsware := ueb,
        einschlaegigeInfoUeberNichtkonformitaetVorHandel := some false,
        behoerdenUnterrichtungNachArt5Abs6Erfolgt := none,
        begruendeteBedenkenVorHandel := some false,
        ueberpruefungNachArt5Abs6Positiv := none }
    akteursPflichtenErfuellt (fall (some false) (some false) (.reineUebergangsware 20270615 20270630 (some true))) = .ja ∧
    akteursPflichtenErfuellt (fall none (some false) (.reineUebergangsware 20270615 20270630 (some true))) = .ja ∧
    akteursPflichtenErfuellt (fall (some false) (some false) (.reineUebergangsware 20270615 20270630 none)) = .offen ∧
    akteursPflichtenErfuellt (fall (some true) (some true) (.reineUebergangsware 20270615 20270630 none)) = .ja ∧
    akteursPflichtenErfuellt (fall (some false) (some false) (.reineUebergangsware 20270615 20270630 (some false))) = .nein ∧
    akteursPflichtenErfuellt (fall (some false) (some false) .mischChargeMitRegulaererWare) = .nein ∧
    akteursPflichtenErfuellt (fall (some false) (some false) (.reineUebergangsware 20270630 20270630 (some true))) = .nein :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Art. 4a & Art. 13 Trennung von Art. 10/11 und Art. 12 Abs. 3:**
    1. Ein Nicht-KMU mit Spartennachweis (`.kleinstOderKleinPrimaererzeuger`, `groesse := .nichtKMU`)
       bleibt ohne Art.-13-Befreiung an Art. 11 Abs. 2 (`.nein` bei fehlenden Kontrollen) und stets
       an Art. 12 Abs. 3 gebunden (`.nein` bei fehlendem öffentlichem Bericht).
    2. Umgekehrt befreit `art13Befreiung := .ja` ein Nicht-KMU wirksam von Art. 10 und Art. 11
       (einschl. Art. 11 Abs. 2 → `.ja` trotz fehlender Art.-11-Kontrollen, wenn Art. 12 Abs. 3
       erfüllt ist!), nicht aber von Art. 12 Abs. 3 (`.nein` bei fehlendem Bericht). -/
theorem art4a_und_art13_trennung_art11_vs_art12 :
    let fall (r : AkteursRolle) (art13 : Ergebnis) (a11 a12 : Option Bool) : AkteursPflichtenLage :=
      { rolle := r, groesse := .nichtKMU,
        erklaerungOderIdZugewiesen := some true, art9InformationenErfuellt := .ja,
        art13Befreiung := art13, risikoVernachlaessigbarNachArt10_11 := some true,
        art11Abs2NichtKmuKontrollenUndPruefstelle := a11,
        art12Abs3NichtKmuOeffentlicherBericht := a12,
        imInformationssystemRegistriert := none, art5LieferkettenDatenGesammelt := none,
        lieferantIstMarktteilnehmer := false, referenznummernErfasst := none,
        einschlaegigeInfoUeberNichtkonformitaetVorHandel := none,
        behoerdenUnterrichtungNachArt5Abs6Erfolgt := none,
        begruendeteBedenkenVorHandel := none, ueberpruefungNachArt5Abs6Positiv := none }
    akteursPflichtenErfuellt (fall .kleinstOderKleinPrimaererzeuger .nein (some false) (some true)) = .nein ∧
    akteursPflichtenErfuellt (fall .kleinstOderKleinPrimaererzeuger .ja (some false) (some false)) = .nein ∧
    akteursPflichtenErfuellt (fall .marktteilnehmer .ja (some false) (some true)) = .ja ∧
    akteursPflichtenErfuellt (fall .marktteilnehmer .ja (some false) (some false)) = .nein :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- **Art. 5 Abs. 6 Satz 1 eigenständige Vorab-Unterrichtungspflicht:**
    Auch wenn noch keine „begründeten Bedenken“ vorliegen (`begruendeteBedenkenVorHandel := some false`),
    sperrt das Unterlassen der unverzüglichen Behördenunterrichtung bei einschlägigen
    Nichtkonformitäts-Informationen vor dem Handel die Pflichterfüllung (`.nein`, bei ungeklärter
    Meldung `.offen`, erst nach erfolgter Unterrichtung `.ja`). -/
theorem art5_abs6_vorab_behoerdenunterrichtung_unabhaengig_von_bedenken :
    let fall (unterr : Option Bool) : AkteursPflichtenLage :=
      { rolle := .nachgelagerterMarktteilnehmer, groesse := .nichtKMU,
        erklaerungOderIdZugewiesen := none, art9InformationenErfuellt := .offen,
        art13Befreiung := .offen, risikoVernachlaessigbarNachArt10_11 := none,
        art11Abs2NichtKmuKontrollenUndPruefstelle := none,
        art12Abs3NichtKmuOeffentlicherBericht := none,
        imInformationssystemRegistriert := some true,
        art5LieferkettenDatenGesammelt := some true, lieferantIstMarktteilnehmer := false,
        referenznummernErfasst := none,
        einschlaegigeInfoUeberNichtkonformitaetVorHandel := some true,
        behoerdenUnterrichtungNachArt5Abs6Erfolgt := unterr,
        begruendeteBedenkenVorHandel := some false,
        ueberpruefungNachArt5Abs6Positiv := none }
    akteursPflichtenErfuellt (fall (some false)) = .nein ∧
    akteursPflichtenErfuellt (fall none) = .offen ∧
    akteursPflichtenErfuellt (fall (some true)) = .ja := ⟨rfl, rfl, rfl⟩

/-- **Art. 6 Abs. 1–3 Bevollmächtigung:** Ein Kleinstunternehmen kann ein kleines (nicht-Kleinst-)
    nachgelagertes Unternehmen bei nachgewiesener Vorab-Übermittlung beauftragen (`.ja`), nicht
    aber ein weiteres Kleinstunternehmen (`.nein`); ein Nicht-KMU kann Art. 6 Abs. 3 nicht nutzen
    (`.nein`); fehlen Größe und Übermittlungsnachweis (Defaults `none`), bleibt die Prüfung ehrlich
    `.offen`, während jede widerlegte Teilvoraussetzung auch bei offenem Partnerfeld `.nein` liefert. -/
theorem art6_bevollmaechtigung_voraussetzungen :
    (pruefeBevollmaechtigungArt6
      { auftraggeberRolle := .marktteilnehmer, auftraggeberGroesse := .kleinstunternehmen,
        vollmachtErteilt := some true, vollmachtKopieAngefordert := true,
        vollmachtKopieSprachkonformVorgelegt := some true,
        beauftragungNaechsterNachgelagerterArt6Abs3 := true,
        naechsterNachgelagerterGroesse := some .kleinesUnternehmen,
        erklaerungDurchNaechstenNachgelagertenUebermittelt := some true }).bevollmaechtigungKonform = .ja ∧
    (pruefeBevollmaechtigungArt6
      { auftraggeberRolle := .marktteilnehmer, auftraggeberGroesse := .kleinstunternehmen,
        vollmachtErteilt := some true, vollmachtKopieAngefordert := false,
        vollmachtKopieSprachkonformVorgelegt := none,
        beauftragungNaechsterNachgelagerterArt6Abs3 := true }).bevollmaechtigungKonform = .offen ∧
    (pruefeBevollmaechtigungArt6
      { auftraggeberRolle := .marktteilnehmer, auftraggeberGroesse := .kleinstunternehmen,
        vollmachtErteilt := some true, vollmachtKopieAngefordert := false,
        vollmachtKopieSprachkonformVorgelegt := none,
        beauftragungNaechsterNachgelagerterArt6Abs3 := true,
        naechsterNachgelagerterGroesse := none,
        erklaerungDurchNaechstenNachgelagertenUebermittelt := some false }).bevollmaechtigungKonform = .nein ∧
    (pruefeBevollmaechtigungArt6
      { auftraggeberRolle := .marktteilnehmer, auftraggeberGroesse := .kleinstunternehmen,
        vollmachtErteilt := some true, vollmachtKopieAngefordert := false,
        vollmachtKopieSprachkonformVorgelegt := none,
        beauftragungNaechsterNachgelagerterArt6Abs3 := true,
        naechsterNachgelagerterGroesse := some .kleinstunternehmen,
        erklaerungDurchNaechstenNachgelagertenUebermittelt := none }).bevollmaechtigungKonform = .nein ∧
    (pruefeBevollmaechtigungArt6
      { auftraggeberRolle := .marktteilnehmer, auftraggeberGroesse := .kleinstunternehmen,
        vollmachtErteilt := some true, vollmachtKopieAngefordert := false,
        vollmachtKopieSprachkonformVorgelegt := none,
        beauftragungNaechsterNachgelagerterArt6Abs3 := true,
        naechsterNachgelagerterGroesse := some .kleinstunternehmen,
        erklaerungDurchNaechstenNachgelagertenUebermittelt := some true }).bevollmaechtigungKonform = .nein ∧
    (pruefeBevollmaechtigungArt6
      { auftraggeberRolle := .marktteilnehmer, auftraggeberGroesse := .nichtKMU,
        vollmachtErteilt := some true, vollmachtKopieAngefordert := false,
        vollmachtKopieSprachkonformVorgelegt := none,
        beauftragungNaechsterNachgelagerterArt6Abs3 := true,
        naechsterNachgelagerterGroesse := some .nichtKMU,
        erklaerungDurchNaechstenNachgelagertenUebermittelt := some true }).bevollmaechtigungKonform = .nein :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Adressatenlücke bei Ausfuhr nach Art. 269 UZK zuvor zum freien Verkehr überlassener
    Drittlandsware (Art. 4 Abs. 5 S. 2 & Art. 5 Abs. 5 S. 2 vs. Art. 5 Abs. 6 S. 1):**
    Betroffen ist die Ausfuhr nach **Art. 269 UZK** von Drittlandsware, die zuvor in die Union
    eingeführt und zum freien Verkehr überlassen wurde (hier brasilianischer Kaffee,
    `erzeugerMitgliedstaat = none`, anschließend aus Deutschland `.DE` ausgeführt) — ausdrücklich
    abzugrenzen von der zollrechtlichen Wiederausfuhr von Nicht-Unionsware nach **Art. 270 UZK**
    (außerhalb der EUDR gemäß Kommissionsleitlinie `C/2026/3896`, Abschnitt 1 Buchst. c, S. 5).
    Für *vorab* bekannte Nichtkonformität benennt Art. 5 Abs. 6 S. 1 ausdrücklich `.DE`, während
    der Wortlaut der Art. 4 Abs. 5 S. 2 und Art. 5 Abs. 5 S. 2 für *nachträglich* bekannte
    Nichtkonformität keinen zuständigen Mitgliedstaat bestimmt und erst die Kommissions-FAQ
    (§ 3.6.2 — ausdrücklich für *nachgelagerte Marktteilnehmer* formuliert, auf Art. 4 Abs. 5
    nur im Wege der Analogie übertragbar) auf den Ausfuhrmitgliedstaat `.DE` ausweicht. -/
theorem art4_5_und_art5_5_ausfuhr_art269_drittland_adressatenluecke :
    adressatAusfuhrNichtkonformitaetsMeldung .wortlautMitgliedstaatAlsErzeugerland
      .vorAusfuhr none .DE = .behoerdeAusfuhrMitgliedstaat .DE ∧
    adressatAusfuhrNichtkonformitaetsMeldung .wortlautMitgliedstaatAlsErzeugerland
      .nachAusfuhr none .DE = .keinZustaendigerAdressatImWortlaut ∧
    adressatAusfuhrNichtkonformitaetsMeldung .faqAuffangloesungAusfuhrmitgliedstaat
      .nachAusfuhr none .DE = .behoerdeAusfuhrMitgliedstaat .DE ∧
    adressatAusfuhrNichtkonformitaetsMeldung .wortlautMitgliedstaatAlsErzeugerland
      .nachAusfuhr (some .DE) .DE = .behoerdeErzeugerMitgliedstaat .DE :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- **Kleene-Monotonie von `inverkehrbringenZulaessigArt3` (Erklärungsstatus Art. 3 Buchst. c):**
    Wird eine unbekannte Erklärungslage (`none`) geklärt (`some b`), bleibt das Ergebnis
    informationsmonoton (`ergebnisInfoLe`). -/
theorem inverkehrbringenZulaessigArt3_monoton_erklaerung
    (e : EntwaldungsfreiheitLage) (r : Option Bool) (flegt : Bool) (b : Bool) :
    ergebnisInfoLe
      (inverkehrbringenZulaessigArt3
        { entwaldungsfreiheit := e, rechtskonformErzeugerland := r,
          gueltigeFlegtGenehmigung := flegt, erklaerungVorhanden := none })
      (inverkehrbringenZulaessigArt3
        { entwaldungsfreiheit := e, rechtskonformErzeugerland := r,
          gueltigeFlegtGenehmigung := flegt, erklaerungVorhanden := some b }) := by
  simp only [inverkehrbringenZulaessigArt3, optionBoolZuErgebnis]
  apply ergebnisUnd_monoton (Or.inr rfl)
  apply ergebnisUnd_monoton (Or.inr rfl)
  exact Or.inl rfl

/-- **Kleene-Monotonie von `vereinfachteSorgfaltZulaessigArt13`:**
    Präzisierung offener Risiko- oder Bedenkenangaben (`none → some b`) verletzt niemals eine
    bereits entschiedene `.ja`/`.nein`-Antwort. -/
theorem vereinfachteSorgfaltArt13_monoton
    (gering untersagt : Bool) (r1 r2 g1 g2 : Option Bool)
    (hr : ergebnisInfoLe (optionBoolZuErgebnis r1) (optionBoolZuErgebnis r2))
    (hg : ergebnisInfoLe (optionBoolNichtZuErgebnis g1) (optionBoolNichtZuErgebnis g2)) :
    ergebnisInfoLe
      (vereinfachteSorgfaltZulaessigArt13
        { alleRohstoffeAusGeringRisikoLand := gering,
          umgehungsUndVermischungsrisikoVernachlaessigbar := r1,
          gegeninformationenOderBedenkenArt31 := g1,
          anwendungArt13Untersagt := untersagt })
      (vereinfachteSorgfaltZulaessigArt13
        { alleRohstoffeAusGeringRisikoLand := gering,
          umgehungsUndVermischungsrisikoVernachlaessigbar := r2,
          gegeninformationenOderBedenkenArt31 := g2,
          anwendungArt13Untersagt := untersagt }) := by
  unfold vereinfachteSorgfaltZulaessigArt13
  by_cases h : (untersagt || !gering) = true
  · simp [h, ergebnisInfoLe]
  · simp only [h, Bool.false_eq_true, ↓reduceIte]
    exact ergebnisUnd_monoton hg hr

/-- **Kleene-Monotonie von `pruefeBevollmaechtigungArt6` (Art. 6 Abs. 3):**
    Wird die unbekannte Größe des nächsten nachgelagerten Akteurs (`none → some g`) oder der
    offene Übermittlungsstatus (`none → some u`) präzisiert, bleibt das Ergebnis stets
    informationsmonoton (`ergebnisInfoLe`). -/
theorem pruefeBevollmaechtigungArt6_monoton_abs3
    (rolle : AkteursRolle) (agGroesse : Unternehmensgroesse)
    (vollmacht : Option Bool) (kopieAnf : Bool) (kopieVorl : Option Bool) (nutztAbs3 : Bool)
    (g1 g2 : Option Unternehmensgroesse) (u1 u2 : Option Bool)
    (hg : g1 = none ∨ g1 = g2) (hu : u1 = none ∨ u1 = u2) :
    ergebnisInfoLe
      (pruefeBevollmaechtigungArt6
        { auftraggeberRolle := rolle, auftraggeberGroesse := agGroesse,
          vollmachtErteilt := vollmacht, vollmachtKopieAngefordert := kopieAnf,
          vollmachtKopieSprachkonformVorgelegt := kopieVorl,
          beauftragungNaechsterNachgelagerterArt6Abs3 := nutztAbs3,
          naechsterNachgelagerterGroesse := g1,
          erklaerungDurchNaechstenNachgelagertenUebermittelt := u1 }).bevollmaechtigungKonform
      (pruefeBevollmaechtigungArt6
        { auftraggeberRolle := rolle, auftraggeberGroesse := agGroesse,
          vollmachtErteilt := vollmacht, vollmachtKopieAngefordert := kopieAnf,
          vollmachtKopieSprachkonformVorgelegt := kopieVorl,
          beauftragungNaechsterNachgelagerterArt6Abs3 := nutztAbs3,
          naechsterNachgelagerterGroesse := g2,
          erklaerungDurchNaechstenNachgelagertenUebermittelt := u2 }).bevollmaechtigungKonform := by
  unfold pruefeBevollmaechtigungArt6
  dsimp only
  cases rolle <;> cases nutztAbs3 <;> cases agGroesse <;>
    simp only [Bool.not_true, Bool.not_false, Bool.false_eq_true, ↓reduceIte] <;>
    first
    | exact Or.inr rfl
    | (apply ergebnisUnd_monoton (Or.inr rfl)
       apply ergebnisUnd_monoton (Or.inr rfl)
       apply ergebnisUnd_monoton
       · cases hg with
         | inl h => subst h; exact Or.inl rfl
         | inr h => subst h; exact Or.inr rfl
       · cases hu with
         | inl h => subst h; exact Or.inl rfl
         | inr h => subst h; exact Or.inr rfl)

end EuLawLean.EUDR
