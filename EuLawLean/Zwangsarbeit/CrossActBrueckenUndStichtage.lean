import EuLawLean.Zwangsarbeit.UntersuchungEntscheidungUndZoll
import EuLawLean.ESPR.VernichtungsverbotUndWirtschaftsakteure
import EuLawLean.Hinweisgeber.GeltungUndAnwendungsbereich
import EuLawLean.Geschaeftsgeheimnisse.BegriffUndSchranken
import EuLawLean.GPSR.GeltungUndSicherheit
import EuLawLean.GPSR.RueckrufUndRechtsbehelfe
import EuLawLean.DSA.Begriffe
import EuLawLean.DSA.Pflichten
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen

/-!
# EU-Zwangsarbeitsverordnung: Fünf Live-Cross-Act-Brücken und Stichtags-Synchronisation (VO (EU) 2024/3015)

Rechtsakt: Verordnung (EU) 2024/3015 (ABl. L, 2024/3015, 12. 12. 2024), CELEX `32024R3015`, mit
fünf echten Live-Cross-Act-Brücken zu auf `main` formalisierten EU-Rechtsakten:

1. **Brücke 1 — Zwangsarbeits-VO × Ökodesign-VO (ESPR) & DelVO (EU) 2026/296**
   (`EuLawLean.ESPR.VernichtungsverbotUndWirtschaftsakteure`):
   - Art. 20 Abs. 4 Buchst. c i. V. m. Art. 25 VO (EU) 2024/3015 verpflichtet Wirtschaftsakteure und
     Behörden ab `14. 12. 2027`, nicht verderbliche Produkte aus Zwangsarbeit zu **recyceln** oder
     **unbrauchbar zu machen** (Spenden sind nach Art. 25 nur für verderbliche Produkte vorgesehen).
   - Zugleich verbietet Art. 25 Abs. 1 ESPR (ab `19. 7. 2026` für Großunternehmen, ab `19. 7. 2030`
     für mittlere Unternehmen) die „Vernichtung“ unverkaufter Anhang-VII-Verbraucherprodukte
     (Kleidung, Schuhe), wozu nach Art. 2 Nr. 34 ESPR auch **Recycling** und **Beseitigung** zählen!
   - **Versöhnung und Dokumentationsfalle über Art. 2 Buchst. b & Art. 3 DelVO (EU) 2026/296
     (ErwG 5 nennt ausdrücklich „Zwangsarbeit“):** Die Ausführung einer Art.-20-Anordnung ist unter
     Art. 25 ESPR nur zulässig (`.nein` beim ESPR-Verbot), wenn neben der materiellen
     Nichtkonformität (Art. 2 Buchst. b) auch die **5-Jahres-Dokumentation nach Art. 3 DelVO (EU)
     2026/296** vorlegbar ist. Fehlt die Art.-3-Dokumentation, bleibt dieselbe Entsorgung trotz
     Art.-20-Entscheidung nach Art. 25 ESPR verboten (`.ja`)!
2. **Brücke 2 — Zwangsarbeits-VO × Hinweisgeber-RL (RL (EU) 2019/1937)**
   (`EuLawLean.Hinweisgeber.GeltungUndAnwendungsbereich`):
   - **Zeitlicher Stichtagssprung (`14. 12. 2027`):** Art. 36 fügt VO (EU) 2024/3015 in Anhang
     Teil I.C.1 Ziff. iv der RL (EU) 2019/1937 ein und Art. 9 Abs. 7 erklärt die Richtlinie für
     anwendbar; da weder Art. 36 noch Art. 9 Abs. 7 im Vorab-Geltungskatalog des Art. 39 Abs. 3
     stehen, tritt die Anhangsaufnahme exakt am `14. 12. 2027` ein (synchron zu
     `Hinweisgeber.anhangStellungAmDatum .zwangsarbeit_2024_3015`).
   - **Persönliche Schutzlücke (Art. 9 Abs. 2 vs. Art. 9 Abs. 7, ErwG 39 & Art. 4 RL (EU) 2019/1937):**
     Über die zentrale Anlaufstelle darf *jede* natürliche oder juristische Person oder Vereinigung
     ohne Rechtspersönlichkeit (NGO, Journalisten, Wissenschaftler, Verbraucher) Hinweise einreichen;
     der Repressalienschutz der RL (EU) 2019/1937 greift nach ErwG 39 und Art. 4 jedoch **nur** im
     beruflichen Kontext (`persoenlichErfasstArt4 .unbeteiligterDritter _ = .nein`).
3. **Brücke 3 — Zwangsarbeits-VO × Geschäftsgeheimnis-RL (RL (EU) 2016/943)**
   (`EuLawLean.Geschaeftsgeheimnisse.BegriffUndSchranken`):
   - Behördliche Offenlegungspflichten nach Art. 17, 18 und 27 VO (EU) 2024/3015 sind nach Art. 3
     Abs. 2 RL (EU) 2016/943 rechtmäßig (`nutzungOderOffenlegungRechtswidrigArt4Abs3 = .nein`),
     flankiert von der Zweckbindung, Identitätsvertraulichkeit und Schutzgrenze für
     Kommissions-Zusammenfassungen nach Art. 32 VO (EU) 2024/3015.
   - Reicht hingegen ein Dritter außerhalb des persönlichen Anwendungsbereichs der RL (EU) 2019/1937
     über Art. 9 Abs. 2 Lieferkettendaten ein, die Geschäftsgeheimnisse enthalten, so greift nicht
     die motivunabhängige Auffangregel des Art. 21 Abs. 7 UAbs. 2 RL (EU) 2019/1937, sondern Art. 5
     Buchst. b RL (EU) 2016/943 — der kumulativ die **subjektive Absicht** zum Schutz des
     allgemeinen öffentlichen Interesses verlangt (`ausnahmeWhistleblowingArt5b`).
4. **Brücke 4 — Zwangsarbeits-VO × Produktsicherheits-VO (GPSR, VO (EU) 2023/988)**
   (`EuLawLean.GPSR.GeltungUndSicherheit`, `EuLawLean.GPSR.RueckrufUndRechtsbehelfe`):
   - Spiegelbildlicher Fernabsatz-Auslösungstatbestand (Art. 4 VO (EU) 2024/3015 vs. Art. 4 GPSR),
     jedoch scharfer Bruch nach Übergabe an Endnutzer: **Art. 1 Abs. 2 VO (EU) 2024/3015** schließt
     die Rücknahme bereits an Verbraucher oder berufliche Endnutzer gelieferter Produkte aus und
     gewährt keinen individuellen Verbraucher-Abhilfeanspruch, während ein zugleich gefährliches
     Produkt unter **Art. 35–37 GPSR** (`abhilfeAngebotKonformArt37`) zwingend Rückruf und
     mindestens zwei der drei Abhilfen (Reparatur, Ersatz, Erstattung) auslöst. Zudem synchronisiert
     die Brücke die `4`-Arbeitstage-Fristen (Art. 29 Abs. 1 Buchst. a VO 2024/3015 vs. Art. 26
     GPSR Safety Gate).
5. **Brücke 5 — Zwangsarbeits-VO × DSA (VO (EU) 2022/2065) & Verbandsklagen-RL (RL (EU) 2020/1828)**
   (`EuLawLean.DSA.Begriffe`, `EuLawLean.DSA.Pflichten`, `EuLawLean.Verbandsklagen.GeltungUndEinrichtungen`):
   - **DSA-Brücke (ErwG 23, Art. 20 Abs. 4 Buchst. b, Art. 23 Abs. 1 Buchst. d):** Informationen zum
     Verkauf von Produkten unter Verstoß gegen Art. 3 gelten nach ErwG 23 als **rechtswidrige
     Inhalte** i. S. d. Art. 3 Buchst. h DSA und unterfallen den DSA-Pflichten von
     Online-Marktplätzen (u. a. Melde- und Abhilfeverfahren Art. 16, Nachverfolgbarkeit Art. 30,
     Verbraucherinformation Art. 32).
   - **Verbandsklagen-Brücke:** VO (EU) 2024/3015 steht **nicht** in Anhang I der RL (EU) 2020/1828
     (Stand `02020L1828-20260802`), sodass eine unmittelbare Verbandsklage allein wegen eines
     Art.-3-Verstoßes unionsrechtlich ausgeschlossen ist (`.nein`). Erst bei hinzutretender
     irreführender „zwangsarbeitsfrei“-Werbung gegenüber Verbrauchern eröffnet die **UGP-RL
     2005/29/EG** (`Verbandsklagen.vonAnhangIErfasst _ .ugp_2005_29 = true`) den mittelbaren
     Verbandsklageweg.

Hinweis zur CSDDD (RL (EU) 2024/1760 i. d. F. RL (EU) 2026/470): Da die CSDDD derzeit noch nicht
als eigenes Modul in `EuLawLean/` vorliegt, werden hier ausschließlich real existierende Module von
`main` importiert; der materielle Befund des Art. 1 Abs. 3 und Art. 3 VO (EU) 2024/3015 (strikte
Unternehmensgrößen-Unabhängigkeit ab `14. 12. 2027` ohne Sorgfaltspflicht-Einrede) ist bereits in
`GeltungVerbotUndRisikodatenbank.lean` bewiesen.

Nicht modelliert:
* Nationales Zivil-, Wettbewerbs- oder Deliktsrecht außerhalb der genannten fünf Unionsrechtsakte
  sowie die noch nicht formalisierte CSDDD (RL (EU) 2024/1760).
-/

namespace EuLawLean.Zwangsarbeit

open EuLawLean

/-! ## Wörtliche Zitate (`32024R3015` & `32026R0296`) -/

def erwg23_dsa : Zitat := zitat "32024R3015" "ErwG 23"
  "In diesem Zusammenhang sollten Informationen im Zusammenhang mit dem Verkauf von Produkten, mit \
  denen gegen das in dieser Verordnung festgelegte Verbot von in Zwangsarbeit hergestellten \
  Produkten verstoßen wird, als rechtswidrige Inhalte im Sinne des Artikels 3 Buchstabe h der \
  Verordnung (EU) 2022/2065 des Europäischen Parlaments und des Rates (12) gelten und den in der \
  genannten Verordnung festgelegten Verpflichtungen und Maßnahmen unterliegen."

def erwg39_hinweisgeber : Zitat := zitat "32024R3015" "ErwG 39"
  "sollte die vorliegende Verordnung vorsehen, dass die Richtlinie (EU) 2019/1937 des Europäischen \
  Parlaments und des Rates (15) für die Meldung von Verstößen gegen diese Verordnung und für den \
  Schutz von Personen gilt, die solche Verstöße melden, sofern diese in den persönlichen \
  Geltungsbereich der genannten Richtlinie fallen."

def erwg40_hinweisgeber_umsetzung : Zitat := zitat "32024R3015" "ErwG 40"
  "Der Anhang der Richtlinie (EU) 2019/1937 sollte daher entsprechend geändert werden. Es obliegt den \
  Mitgliedstaaten, dafür zu sorgen, dass nach dem Tag des Anwendungsbeginns dieser Verordnung diese \
  Änderung in den Umsetzungsmaßnahmen, die sie gemäß der genannten Richtlinie erlassen, \
  widergespiegelt wird."

def art9_abs7_hinweisgeber : Zitat := zitat "32024R3015" "Art. 9 Abs. 7"
  "(7) Für die Meldung von Verstößen gegen diese Verordnung und den Schutz von Personen, die solche \
  Verstöße melden, kommt die Richtlinie (EU) 2019/1937 zur Anwendung."

def art32_vertraulichkeit : Zitat := zitat "32024R3015" "Art. 32"
  "(1) Die aufgrund dieser Verordnung erlangten Informationen dürfen von den zuständigen Behörden \
  nur für die Zwecke dieser Verordnung verwendet werden, es sei denn, das Unionsrecht oder das mit \
  dem Unionsrecht im Einklang stehende nationale Recht sieht etwas anderes vor. \
  (2) Die Kommission, die Mitgliedstaaten und die zuständigen Behörden behandeln die Identität \
  derjenigen, die Informationen bereitstellen, oder die übermittelten Informationen nach Maßgabe \
  des Unionsrechts oder des mit dem Unionsrecht im Einklang stehenden nationalen Rechts als \
  vertraulich, sofern von den die Informationen bereitstellenden Personen nichts anderes angegeben \
  wird. \
  (3) Absatz 2 steht der Bekanntgabe allgemeiner Informationen in zusammengefasster Form durch die \
  Kommission nicht entgegen, sofern diese allgemeinen Informationen keine Angaben enthalten, die \
  Rückschlüsse auf die Identität des Bereitstellers der Informationen ermöglichen. Bei einer \
  solchen Bekanntgabe von allgemeinen Informationen in zusammengefasster Form ist dem berechtigten \
  Interesse der betroffenen Parteien an der Verhinderung einer Offenlegung ihrer vertraulichen \
  Informationen Rechnung zu tragen."

def art36_aenderung_hinweisgeber : Zitat := zitat "32024R3015" "Art. 36"
  "In Teil I.C.1 des Anhangs der Richtlinie (EU) 2019/1937 wird folgende Nummer angefügt: \
  „iv) Verordnung (EU) 2024/3015 des Europäischen Parlaments und des Rates vom 27. November 2024 \
  über ein Verbot von in Zwangsarbeit hergestellten Produkten auf dem Unionsmarkt und zur Änderung \
  der Richtlinie (EU) 2019/1937 (ABl. L, 2024/3015, 12.12.2024, ELI: \
  http://data.europa.eu/eli/reg/2024/3015/oj).“"

def delVO2026_296_erwg5_zwangsarbeit : Zitat := zitat "32026R0296" "ErwG 5"
  "Verbraucherprodukte können auch aus anderen Gründen als der Gesundheit oder Sicherheit der \
  Verbraucher nicht im Einklang mit dem Unionsrecht oder nationalen Recht stehen, beispielsweise \
  aus ethischen Gründen wie Zwangsarbeit. In solchen Fällen kann die Vernichtung gesetzlich \
  vorgeschrieben sein oder eine geeignete Risikominderungsmaßnahme darstellen; sie sollte daher \
  zulässig sein."

/-! ## Brücke 1: Zwangsarbeits-VO × Ökodesign-VO (ESPR) & DelVO (EU) 2026/296 -/

/-- Übersetzt den nach Art. 25 VO (EU) 2024/3015 gebotenen Entsorgungsweg für nicht verderbliche
    Produkte in den zugehörigen ESPR-Behandlungsweg nach Art. 2 Nr. 34 ESPR.
    Beachte: Sowohl `.recyceln` als auch `.unbrauchbarMachen` gelten im ESPR als „Vernichtung“! -/
def art25WegZuEsprBehandlungsweg : EntsorgungsWegArt25 → EuLawLean.ESPR.Behandlungsweg
  | .recyceln => .recycling
  | .unbrauchbarMachen => .beseitigung
  | .gemeinnuetzigSpenden => .verkaufOderSpende
  | .offen => .beseitigung

/-- **Theorem (ESPR Art. 2 Nr. 34 klassifiziert beide Art.-25-Wege für Nicht-Verderbliches als Vernichtung):**
    Sowohl Recycling als auch Unbrauchbarmachung gemäß Art. 25 VO (EU) 2024/3015 fallen unter den
    gesetzlichen Vernichtungsbegriff des Art. 2 Nr. 34 ESPR. -/
theorem art25_nichtVerderblich_zaehlt_im_espr_als_vernichtung :
    EuLawLean.ESPR.istVernichtungArt2Nr34 (art25WegZuEsprBehandlungsweg .recyceln) = true ∧
    EuLawLean.ESPR.istVernichtungArt2Nr34 (art25WegZuEsprBehandlungsweg .unbrauchbarMachen) = true := by
  decide

/-- Sachverhalt zur gleichzeitigen Prüfung von Art. 20 Abs. 4 Buchst. c / Art. 25 VO (EU) 2024/3015
    und dem ESPR-Vernichtungsverbot (Art. 25 ESPR i. V. m. Art. 2 Buchst. b & Art. 3 DelVO (EU)
    2026/296) für unverkaufte Anhang-VII-Verbraucherprodukte (z. B. Kleidung oder Schuhe). -/
structure EsprZwangsarbeitEntsorgungLage where
  stichtag : DatumZahl
  esprGroesse : EuLawLean.ESPR.Unternehmensgroesse
  esprKategorie : EuLawLean.ESPR.AnhangVIIKategorie
  istUnverkauftesVerbraucherprodukt : Bool
  /-- Liegt eine bestandskräftige bzw. vollziehbare Entscheidung nach Art. 20 Abs. 4 Buchst. c
      VO (EU) 2024/3015 vor, die das Aus-dem-Verkehr-Ziehen nach Art. 25 anordnet? -/
  art20EntsorgungsAnordnungLiegtVor : Bool
  /-- Ist Recycling nach Art. 25 VO (EU) 2024/3015 möglich? -/
  recyclingMoeglich : Option Bool
  /-- Sind die materiellen Voraussetzungen des Art. 2 Buchst. b DelVO (EU) 2026/296 erfüllt
      (Nichtkonformität mit Unionsrecht und gesetzlich vorgeschriebene bzw. verhältnismäßige
      Vernichtung; bei Vorliegen einer Art.-20-Anordnung ab 14. 12. 2027 regelmäßig `some true`)? -/
  delVOArt2bMateriellErfuellt : Option Bool
  /-- Kann der Wirtschaftsakteur die 5-Jahres-Nachweisunterlagen nach Art. 3 DelVO (EU) 2026/296
      vorlegen (zwingende Tatbestandsvoraussetzung des Art. 2 Einleitung DelVO (EU) 2026/296!)? -/
  delVOArt3DokumentationVorlegbar : Option Bool
deriving DecidableEq, Repr

/-- Ergebnis der Normkollisionsprüfung zwischen Zwangsarbeits-VO (Art. 20/25) und ESPR (Art. 25). -/
structure EsprZwangsarbeitErgebnis where
  zwangsarbeitEntsorgungsWeg : EntsorgungsWegArt25
  esprVernichtungVerboten : Ergebnis
  /-- Liegt eine akute Normkollision vor (Art.-20-Entsorgungspflicht greift ab 14. 12. 2027,
      zugleich stuft ESPR Art. 25 die Ausführung als verboten ein)? -/
  normkollisionAktiv : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 1 (Live-Aufruf `EuLawLean.ESPR.vernichtungVerbotenArt25`):**
    Prüft parallel die Entsorgungspflicht aus Art. 20/25 VO (EU) 2024/3015 und das
    Vernichtungsverbot aus Art. 25 ESPR i. V. m. DelVO (EU) 2026/296 Art. 2 Buchst. b & Art. 3. -/
def pruefeEsprZwangsarbeitBruecke (l : EsprZwangsarbeitEntsorgungLage) :
    EsprZwangsarbeitErgebnis :=
  let weg := bestimmeEntsorgungsWegArt25 .nichtVerderblich l.recyclingMoeglich (some false)
  let esprLage : EuLawLean.ESPR.VernichtungsLageArt25 := {
    stichtag := l.stichtag
    groesse := l.esprGroesse
    kategorie := l.esprKategorie
    behandlungsweg := art25WegZuEsprBehandlungsweg weg
    istUnverkauftesVerbraucherprodukt := l.istUnverkauftesVerbraucherprodukt
    ausnahmeGrund := .sonstigeRechtsNichtkonformitaet_b
    ausnahmeVoraussetzungenErfuellt := l.delVOArt2bMateriellErfuellt
    art3DokumentationVorlegbar := l.delVOArt3DokumentationVorlegbar
  }
  let esprVerbot := EuLawLean.ESPR.vernichtungVerbotenArt25 esprLage
  let flrPflicht : Ergebnis :=
    if giltAmStichtag .art3_verbotUndDurchsetzung l.stichtag && l.art20EntsorgungsAnordnungLiegtVor
    then .ja else .nein
  { zwangsarbeitEntsorgungsWeg := weg
    esprVernichtungVerboten := esprVerbot
    normkollisionAktiv := ergebnisUnd flrPflicht esprVerbot }

/-- **Theorem (ESPR-Dokumentationsfalle bei Ausführung einer Art.-20-Entsorgungsanordnung):**
    Für ein Großunternehmen mit unverkaufter Kleidung (KN 61, Anhang VII ESPR) ab dem `14. 12. 2027`:
    1. Mit vollständiger Art.-3-Dokumentation nach DelVO (EU) 2026/296 löst Art. 2 Buchst. b die
       Kollision auf (`esprVernichtungVerboten = .nein`, `normkollisionAktiv = .nein`).
    2. Fehlt die Art.-3-Dokumentation (`some false`), bleibt dieselbe nach Art. 25 VO (EU) 2024/3015
       zwingende Recycling- oder Unbrauchbarmachungsmaßnahme im ESPR **verboten** (`esprVernichtungVerboten = .ja`,
       `normkollisionAktiv = .ja`)!
    3. Bleibt die Dokumentationslage ungeklärt (`none`), ist die Kollision ehrlich `.offen`. -/
theorem espr_zwangsarbeit_dokumentationsfalle_und_versoehnung :
    let basis : EsprZwangsarbeitEntsorgungLage := {
      stichtag := 20271214
      esprGroesse := .gross
      esprKategorie := .kleidungGewirke61
      istUnverkauftesVerbraucherprodukt := true
      art20EntsorgungsAnordnungLiegtVor := true
      recyclingMoeglich := some true
      delVOArt2bMateriellErfuellt := some true
      delVOArt3DokumentationVorlegbar := some true
    }
    (pruefeEsprZwangsarbeitBruecke basis).esprVernichtungVerboten = .nein ∧
    (pruefeEsprZwangsarbeitBruecke basis).normkollisionAktiv = .nein ∧
    (pruefeEsprZwangsarbeitBruecke
      { basis with delVOArt3DokumentationVorlegbar := some false }).esprVernichtungVerboten = .ja ∧
    (pruefeEsprZwangsarbeitBruecke
      { basis with delVOArt3DokumentationVorlegbar := some false }).normkollisionAktiv = .ja ∧
    (pruefeEsprZwangsarbeitBruecke
      { basis with delVOArt3DokumentationVorlegbar := none }).normkollisionAktiv = .offen := by
  decide

/-! ## Brücke 2: Zwangsarbeits-VO × Hinweisgeber-RL (RL (EU) 2019/1937) -/

/-- Ergebnis der Hinweisgeber-Brücke zwischen Art. 9 Abs. 2 & 7, Art. 36, Art. 39 VO (EU) 2024/3015
    und Art. 2, Art. 4, Anhang Teil I.C.1 Ziff. iv RL (EU) 2019/1937. -/
structure HinweisgeberBrueckeErgebnis where
  /-- Darf der Betroffene Informationen über die zentrale Anlaufstelle (Art. 9 Abs. 2) übermitteln? -/
  portalUebermittlungZulaessig : Bool
  /-- Gilt Art. 36 VO (EU) 2024/3015 (Anhangsaufnahme RL 2019/1937) am Stichtag? -/
  anhangTeilIC1Aktiv : Bool
  /-- Ist die Person persönlich vom Schutz der RL (EU) 2019/1937 (Art. 4, ErwG 39) erfasst? -/
  rl2019_1937PersoenlichGeschuetzt : Ergebnis
  /-- Greift insgesamt der unionsrechtliche Hinweisgeberschutz der RL (EU) 2019/1937? -/
  rl2019_1937Gesamtschutz : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 2 (Live-Aufruf `EuLawLean.Hinweisgeber.anhangStellungAmDatum` & `persoenlichErfasstArt4`):**
    Prüft die Synchronität des Stichtags `14. 12. 2027` sowie die persönliche Schutzlücke zwischen
    der Jedermann-Befugnis des Art. 9 Abs. 2 VO (EU) 2024/3015 und dem beruflichen Kontext des
    Art. 4 RL (EU) 2019/1937 (ErwG 39). -/
def pruefeHinweisgeberBruecke (stichtag : DatumZahl)
    (kat : EuLawLean.Hinweisgeber.PersonenKategorieArt4)
    (beruflicherKontext : Option Bool) : HinweisgeberBrueckeErgebnis :=
  let stellung :=
    EuLawLean.Hinweisgeber.anhangStellungAmDatum .zwangsarbeit_2024_3015 stichtag
  let imAnhang : Bool := stellung == .teilIAusserhalbIB
  let persSchutz := EuLawLean.Hinweisgeber.persoenlichErfasstArt4 kat beruflicherKontext
  let gesamt :=
    if !imAnhang then .nein else persSchutz
  { portalUebermittlungZulaessig := true
    anhangTeilIC1Aktiv := imAnhang
    rl2019_1937PersoenlichGeschuetzt := persSchutz
    rl2019_1937Gesamtschutz := gesamt }

/-- **Theorem (Stichtags-Synchronität zwischen VO (EU) 2024/3015 Art. 36/39 und Hinweisgeber-RL):**
    Für jedes Datum `d` stimmt die Geltung des Art. 36 VO (EU) 2024/3015 exakt mit der
    zeitabhängigen Anhangsstellung in `EuLawLean.Hinweisgeber` überein (`20271213` → aus,
    `20271214` → ein). -/
theorem hinweisgeber_stichtag_synchron (d : DatumZahl) :
    giltAmStichtag .art36_aenderungHinweisgeberAnhang d =
    (EuLawLean.Hinweisgeber.anhangStellungAmDatum .zwangsarbeit_2024_3015 d == .teilIAusserhalbIB) := by
  simp only [giltAmStichtag, geltungsbeginnNormGruppe, imVorabKatalogArt39Abs3,
    stichtagAllgemeineGeltung, EuLawLean.Hinweisgeber.anhangStellungAmDatum,
    EuLawLean.Hinweisgeber.stichtagZwangsarbeitsVO]
  by_cases h : 20271214 ≤ d
  · simp [h]
  · simp [h]

/-- **Theorem (Persönliche Schutzlücke Art. 9 Abs. 2 vs. RL (EU) 2019/1937 Art. 4 & ErwG 39):**
    Ab `14. 12. 2027` genießt ein Arbeitnehmer oder Lieferanten-Mitarbeiter mit beruflichem Kontext
    vollen RL-2019/1937-Schutz (`.ja`), während ein unbeteiligter Dritter (z. B. NGO, Journalist,
    Verbraucher) zwar nach Art. 9 Abs. 2 Hinweise übermitteln darf (`portalUebermittlungZulaessig = true`),
    aber vom persönlichen Schutzbereich der RL (EU) 2019/1937 ausgeschlossen bleibt (`.nein`)! -/
theorem hinweisgeber_persoenliche_schutzluecke_art9_vs_art4 :
    let arbeitnehmer :=
      pruefeHinweisgeberBruecke 20271214 .auftragnehmerOderLieferantPersonal (some true)
    let ngoDritter :=
      pruefeHinweisgeberBruecke 20271214 .unbeteiligterDritter (some false)
    let vorStichtag :=
      pruefeHinweisgeberBruecke 20271213 .auftragnehmerOderLieferantPersonal (some true)
    arbeitnehmer.rl2019_1937Gesamtschutz = .ja ∧
    ngoDritter.portalUebermittlungZulaessig = true ∧
    ngoDritter.rl2019_1937Gesamtschutz = .nein ∧
    vorStichtag.rl2019_1937Gesamtschutz = .nein := by
  decide

/-! ## Brücke 3: Zwangsarbeits-VO × Geschäftsgeheimnis-RL (RL (EU) 2016/943) -/

/-- Konstellation einer Offenlegung von Lieferketten-Geschäftsgeheimnissen im Kontext der
    VO (EU) 2024/3015. -/
inductive OffenlegungsKontextArt32 where
  /-- Gesetzliche Auskunftserteilung durch Wirtschaftsakteure an Behörden nach Art. 17, 18 oder 27
      VO (EU) 2024/3015 (gesetzlich vorgeschrieben → Art. 3 Abs. 2 RL (EU) 2016/943). -/
  | behoerdlicheAuskunftspflichtArt17_18_27
  /-- Freiwillige Hinweisübermittlung über Art. 9 Abs. 2 durch eine im persönlichen Geltungsbereich
      der RL (EU) 2019/1937 stehende Person (ab 14. 12. 2027: Art. 21 Abs. 7 UAbs. 2 RL 2019/1937
      leitet motivunabhängig in Art. 3 Abs. 2 RL 2016/943 über). -/
  | portalUebermittlungImSchutzbereichRL2019_1937
  /-- Freiwillige Hinweisübermittlung über Art. 9 Abs. 2 durch einen Dritten außerhalb des
      persönlichen Geltungsbereichs der RL (EU) 2019/1937 (z. B. Wettbewerber, NGO, Journalist):
      fällt zurück auf Art. 5 Buchst. b RL (EU) 2016/943 (subjektives Absichtserfordernis!). -/
  | portalUebermittlungAusserhalbRL2019_1937
deriving DecidableEq, Repr

/-- **Brücke 3 (Live-Aufruf `EuLawLean.Geschaeftsgeheimnisse.nutzungOderOffenlegungRechtswidrigArt4Abs3`
    und `ausnahmeWhistleblowingArt5b`):**
    Prüft, ob die Offenlegung eines Lieferketten-Geschäftsgeheimnisses im Rahmen der
    VO (EU) 2024/3015 nach RL (EU) 2016/943 rechtswidrig (`.ja`), geschützt bzw. rechtmäßig
    (`.nein`) oder ungeklärt (`.offen`) ist. -/
def offenlegungGeschaeftsgeheimnisRechtswidrig
    (stichtag : DatumZahl)
    (kontext : OffenlegungsKontextArt32)
    (verstossGeheimhaltungspflicht : Option Bool)
    (aufdeckungZwangsarbeit : Option Bool)
    (absichtOeffentlichesInteresse : Option Bool) : Ergebnis :=
  let gesetzlichErlaubt : Option Bool :=
    match kontext with
    | .behoerdlicheAuskunftspflichtArt17_18_27 =>
      if giltAmStichtag .art3_verbotUndDurchsetzung stichtag then some true else some false
    | .portalUebermittlungImSchutzbereichRL2019_1937 =>
      if giltAmStichtag .art36_aenderungHinweisgeberAnhang stichtag then some true else some false
    | .portalUebermittlungAusserhalbRL2019_1937 => some false
  let lage4Abs3 : EuLawLean.Geschaeftsgeheimnisse.NutzungOffenlegungArt4Abs3Lage := {
    zustimmungInhaber := false
    gesetzlichErlaubtArt3Abs2 := gesetzlichErlaubt
    rechtswidrigErworben := .nein
    verstossGeheimhaltungspflicht := verstossGeheimhaltungspflicht
    verstossNutzungsbeschraenkung := some false
  }
  let grundRechtswidrig :=
    EuLawLean.Geschaeftsgeheimnisse.nutzungOderOffenlegungRechtswidrigArt4Abs3 lage4Abs3
  match kontext with
  | .portalUebermittlungAusserhalbRL2019_1937 =>
    let ausnahme5b := EuLawLean.Geschaeftsgeheimnisse.ausnahmeWhistleblowingArt5b {
      meinungsUndMedienfreiheit := some false
      whistleblowingFehlverhaltenOderIllegal := aufdeckungZwangsarbeit
      whistleblowingAbsichtOeffentlichesInteresse := absichtOeffentlichesInteresse
      arbeitnehmerAnVertreterRechtmaessig := some false
      arbeitnehmerOffenlegungErforderlich := some false
      anerkanntesLegitimesInteresse := some false
    }
    ergebnisUnd grundRechtswidrig (ergebnisNicht ausnahme5b)
  | _ => grundRechtswidrig

/-- **Art. 32 Abs. 3 VO (EU) 2024/3015:** Ist eine zusammengefasste Bekanntgabe allgemeiner
    Informationen durch die Kommission zulässig? Nur wenn kein Rückschluss auf die Identität des
    Bereitstellers möglich ist und dem berechtigten Geheimhaltungsinteresse Rechnung getragen wird. -/
def kommissionZusammenfassungZulaessigArt32Abs3
    (rueckschlussAufBereitstellerMoeglich : Option Bool)
    (berechtigtesGeheimhaltungsinteresseGewahrt : Option Bool) : Ergebnis :=
  ergebnisUnd (ergebnisNicht (vonOption rueckschlussAufBereitstellerMoeglich))
    (vonOption berechtigtesGeheimhaltungsinteresseGewahrt)

/-- **Theorem (Asymmetrie des Geheimnisschutzes zwischen Behördenauskunft, RL-2019/1937-Hinweisgeber
    und externem Art.-9-Übermittler):**
    1. Ab `14. 12. 2027` ist sowohl die gesetzliche Behördenauskunft (Art. 17/18/27) als auch die
       Portal-Übermittlung eines RL-2019/1937-Hinweisgebers selbst ohne subjektive
       Gemeinwohlabsicht nicht rechtswidrig (`.nein`).
    2. Für einen externen Art.-9-Übermittler außerhalb der RL (EU) 2019/1937 (z. B. Wettbewerber
       mit Geheimhaltungsbindung) entfällt die Rechtswidrigkeit nach Art. 5 Buchst. b RL 2016/943
       nur **mit** Gemeinwohlabsicht (`.nein`), während fehlende Gemeinwohlabsicht (`.some false`)
       trotz objektiver Aufdeckung von Zwangsarbeit zur Rechtswidrigkeit (`.ja`) führt! -/
theorem geschaeftsgeheimnis_zwangsarbeit_motivschwelle :
    offenlegungGeschaeftsgeheimnisRechtswidrig 20271214
      .behoerdlicheAuskunftspflichtArt17_18_27 (some true) (some true) (some false) = .nein ∧
    offenlegungGeschaeftsgeheimnisRechtswidrig 20271214
      .portalUebermittlungImSchutzbereichRL2019_1937 (some true) (some true) (some false) = .nein ∧
    offenlegungGeschaeftsgeheimnisRechtswidrig 20271214
      .portalUebermittlungAusserhalbRL2019_1937 (some true) (some true) (some true) = .nein ∧
    offenlegungGeschaeftsgeheimnisRechtswidrig 20271214
      .portalUebermittlungAusserhalbRL2019_1937 (some true) (some true) (some false) = .ja ∧
    offenlegungGeschaeftsgeheimnisRechtswidrig 20271214
      .portalUebermittlungAusserhalbRL2019_1937 (some true) (some true) none = .offen := by
  decide

/-! ## Brücke 4: Zwangsarbeits-VO × Produktsicherheits-VO (GPSR, VO (EU) 2023/988) -/

/-- Ergebnis des Vergleichs nach Übergabe an einen EU-Verbraucher (Art. 1 Abs. 2 VO (EU) 2024/3015
    vs. Art. 35–37 GPSR). -/
structure GpsrEndnutzerBrueckeErgebnis where
  /-- Darf das Produkt noch nach Art. 20 Abs. 4 Buchst. b VO (EU) 2024/3015 zurückgenommen werden?
      (Bei bereits erfolgter Übergabe an den Endnutzer stets `.nein` nach Art. 1 Abs. 2!) -/
  zwangsarbeitRuecknahmeZulaessig : Ergebnis
  /-- Gewährt VO (EU) 2024/3015 dem Verbraucher ein eigenes Abhilferecht (Reparatur/Ersatz/Erstattung)?
      (In VO (EU) 2024/3015 nicht vorgesehen → `false`). -/
  zwangsarbeitVerbraucherAbhilferecht : Bool
  /-- Ist im parallelen GPSR-Rückruffall das Verbraucher-Abhilfeangebot nach Art. 37 GPSR konform? -/
  gpsrAbhilfeKonform : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 4 (Live-Aufruf `EuLawLean.GPSR.abhilfeAngebotKonformArt37`):**
    Vergleicht die Rechtslage nach Lieferung eines Produkts an einen EU-Verbraucher:
    * Rein zwangsarbeitsbelastetes, aber sicheres Produkt: Art. 1 Abs. 2 sperrt die Rücknahme
      (`.nein`), und VO (EU) 2024/3015 begründet keine Verbraucher-Abhilferechte.
    * Zugleich unsicheres Produkt: Art. 37 GPSR greift voll ein und erzwingt mindestens zwei
      kostenfreie Verbraucherabhilfen. -/
def pruefeGpsrEndnutzerBruecke (bereitsBeimVerbraucher : Option Bool)
    (gpsrSicherheitsRueckrufErforderlich : Bool)
    (gpsrAngebot : EuLawLean.GPSR.RueckrufAbhilfeAngebotArt37) : GpsrEndnutzerBrueckeErgebnis :=
  { zwangsarbeitRuecknahmeZulaessig := ruecknahmeZulaessigArt1Abs2 .verbraucher bereitsBeimVerbraucher
    zwangsarbeitVerbraucherAbhilferecht := false
    gpsrAbhilfeKonform :=
      if gpsrSicherheitsRueckrufErforderlich then
        EuLawLean.GPSR.abhilfeAngebotKonformArt37 gpsrAngebot
      else .nein }

/-- **Theorem (Bruch zwischen Art. 1 Abs. 2 VO (EU) 2024/3015 und Art. 37 GPSR beim Endnutzer
    sowie Fristgleichlauf `4` Arbeitstage):**
    1. Hat ein Produkt den Verbraucher bereits erreicht, sperrt Art. 1 Abs. 2 VO (EU) 2024/3015
       die Rücknahme (`.nein`), während ein paralleler GPSR-Sicherheitsrückruf das 2-aus-3-Abhilfeangebot
       nach Art. 37 GPSR wirksam durchsetzt (`.ja`).
    2. Die reguläre Zoll-Aussetzungsfrist des Art. 29 Abs. 1 Buchst. a VO (EU) 2024/3015 entspricht
       mit `4` Arbeitstagen exakt der Safety-Gate-Behördenfrist des Art. 26 GPSR (`4` Arbeitstage),
       halbiert sich jedoch bei verderblichen Produkten, Tieren und Pflanzen auf `2` Arbeitstage. -/
theorem gpsr_zwangsarbeit_endnutzerbruch_und_4tage_gleichlauf :
    let angebot2von3 : EuLawLean.GPSR.RueckrufAbhilfeAngebotArt37 := {
      reparaturAngeboten := false
      reparaturDurchVerbraucher := false
      selbstreparaturBedingungenErfuellt := none
      ersatzGleichwertigAngeboten := true
      erstattungAngeboten := true
      gezahlterPreis := 5000
      angebotenerErstattungsbetrag := 5000
      andereZweiUnmoeglichOderUnverhaeltnismaessig := none
      kostenfreiUndTransportKonform := true
      zeitnahUndOhneErheblicheUnannehmlichkeiten := some true
    }
    let res := pruefeGpsrEndnutzerBruecke (some true) true angebot2von3
    res.zwangsarbeitRuecknahmeZulaessig = .nein ∧
    res.zwangsarbeitVerbraucherAbhilferecht = false ∧
    res.gpsrAbhilfeKonform = .ja ∧
    fristZollAussetzungRegelArbeitstage = EuLawLean.GPSR.fristSafetyGateArbeitstage ∧
    fristZollAussetzungVerderblichArbeitstage < EuLawLean.GPSR.fristSafetyGateArbeitstage := by
  decide

/-! ## Brücke 5: Zwangsarbeits-VO × DSA (VO (EU) 2022/2065) & Verbandsklagen-RL (RL (EU) 2020/1828) -/

/-- **Brücke 5a (Live-Aufruf `EuLawLean.DSA.gilt` & `EuLawLean.DSA.marktplatz`):**
    Prüft gemäß ErwG 23, Art. 20 Abs. 4 Buchst. b und Art. 23 Abs. 1 Buchst. d VO (EU) 2024/3015
    die Anwendbarkeit der drei zentralen DSA-Marktplatzpflichten (Art. 16 Melde- und Abhilfeverfahren,
    Art. 30 Nachverfolgbarkeit von Unternehmern, Art. 32 Verbraucherinformation über rechtswidrige
    Produkte) auf einen Online-Marktplatz, über den unter Verstoß gegen Art. 3 Produkte gelistet
    werden. -/
def dsaMarktplatzPflichtenBeiZwangsarbeit
    (l : EuLawLean.DSA.Lesart15)
    (anbieter : EuLawLean.DSA.Anbieter) : Ergebnis × Ergebnis × Ergebnis :=
  ( EuLawLean.DSA.gilt l anbieter .meldeverfahren
  , EuLawLean.DSA.gilt l anbieter .nachverfolgbarkeit
  , EuLawLean.DSA.gilt l anbieter .verbraucherinformation )

/-- **Theorem (Online-Marktplatz unterliegt bei Zwangsarbeits-Listungen den DSA-Kernpflichten):**
    Für einen nicht-kleinen Online-Marktplatz (`EuLawLean.DSA.marktplatz`) greifen Melde- und
    Abhilfeverfahren (Art. 16), Unternehmer-Nachverfolgbarkeit (Art. 30) und Verbraucherinformation
    über rechtswidrige Produkte (Art. 32) unter beiden Auslegungslesarten kumulativ (`.ja`). -/
theorem dsa_marktplatz_kernpflichten_aktiv (l : EuLawLean.DSA.Lesart15) :
    dsaMarktplatzPflichtenBeiZwangsarbeit l EuLawLean.DSA.marktplatz = (.ja, .ja, .ja) := by
  cases l <;> decide

/-- Anspruchsgrundlage für eine Verbandsklage im Zusammenhang mit Produkten aus Zwangsarbeit. -/
inductive VerbandsklageRouteZwangsarbeit where
  /-- Unmittelbare Berufung auf einen Verstoß gegen Art. 3 VO (EU) 2024/3015 (steht NICHT in
      Anhang I der RL (EU) 2020/1828!). -/
  | direktArt3ZwangsarbeitsVO
  /-- Mittelbare Berufung auf eine irreführende Geschäftspraktik nach UGP-RL 2005/29/EG (z. B.
      falsche Werbung „garantiert frei von Zwangsarbeit“; steht in Anhang I Nr. 20!). -/
  | mittelbarUgpIrrefuehrung
deriving DecidableEq, Repr

/-- **Brücke 5b (Live-Aufruf `EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2` &
    `vonAnhangIErfasst`):**
    Prüft, ob eine qualifizierte Einrichtung eine unionsrechtliche Verbandsklage nach RL (EU)
    2020/1828 erheben kann:
    * Direkt auf Art. 3 VO (EU) 2024/3015 gestützt → `.nein` (nicht in Anhang I RL (EU) 2020/1828!).
    * Mittelbar über UGP-RL 2005/29/EG bei Verbrauchertäuschung → eröffnet über Anhang I Nr. 20. -/
def verbandsklageZulaessigBeiZwangsarbeit
    (stichtag : DatumZahl)
    (route : VerbandsklageRouteZwangsarbeit)
    (verstossDurchUnternehmer : Option Bool)
    (kollektivinteressenVerbraucherBetroffen : Option Bool) : Ergebnis :=
  let inAnhangI : Bool :=
    match route with
    | .direktArt3ZwangsarbeitsVO => false
    | .mittelbarUgpIrrefuehrung =>
      EuLawLean.Verbandsklagen.vonAnhangIErfasst stichtag .ugp_2005_29
  EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2 {
    verstossDurchUnternehmer := verstossDurchUnternehmer
    normInAnhangI := inAnhangI
    kollektivinteressenVerbraucherBetroffenOderBedroht := kollektivinteressenVerbraucherBetroffen
    zeitstatus := .fortdauernd
    nationaleAusdehnungErwG18 := false
  }

/-- **Theorem (Anhang-I-Ausschluss der Zwangsarbeits-VO vs. mittelbarer UGP-Umweg):**
    1. Eine direkt auf Art. 3 VO (EU) 2024/3015 gestützte Verbandsklage fällt unionsrechtlich
       stets aus dem Anwendungsbereich der RL (EU) 2020/1828 heraus (`.nein`).
    2. Wirbt derselbe Unternehmer jedoch irreführend mit „zwangsarbeitsfrei“ gegenüber Verbrauchern,
       eröffnet die UGP-RL (Anhang I Nr. 20) den Verbandsklageweg (`.ja`); bleiben Unternehmer-
       oder Kollektivinteressen-Merkmale ungeklärt, lautet das Ergebnis ehrlich `.offen`. -/
theorem verbandsklage_direkt_gesperrt_ugp_eroeffnet :
    verbandsklageZulaessigBeiZwangsarbeit 20271214 .direktArt3ZwangsarbeitsVO
      (some true) (some true) = .nein ∧
    verbandsklageZulaessigBeiZwangsarbeit 20271214 .mittelbarUgpIrrefuehrung
      (some true) (some true) = .ja ∧
    verbandsklageZulaessigBeiZwangsarbeit 20271214 .mittelbarUgpIrrefuehrung
      (some true) none = .offen := by
  decide

/-! ## Kleene-Monotonie für Brücke 3 (`kommissionZusammenfassungZulaessigArt32Abs3`) -/

theorem kommissionZusammenfassungZulaessigArt32Abs3_mono
    {r₁ r₂ g₁ g₂ : Option Bool} (hr : optInfoLeq r₁ r₂) (hg : optInfoLeq g₁ g₂) :
    ergebnisInfoLeq (kommissionZusammenfassungZulaessigArt32Abs3 r₁ g₁)
      (kommissionZusammenfassungZulaessigArt32Abs3 r₂ g₂) := by
  unfold kommissionZusammenfassungZulaessigArt32Abs3
  exact ergebnisUnd_mono (ergebnisNicht_mono (vonOption_mono hr)) (vonOption_mono hg)

end EuLawLean.Zwangsarbeit
