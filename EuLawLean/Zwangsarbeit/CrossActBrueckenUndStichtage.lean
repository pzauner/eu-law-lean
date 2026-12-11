import EuLawLean.Zwangsarbeit.UntersuchungEntscheidungUndZoll
import EuLawLean.ESPR.VernichtungsverbotUndWirtschaftsakteure
import EuLawLean.Hinweisgeber.GeltungUndAnwendungsbereich
import EuLawLean.Hinweisgeber.SchutzUndCrossActBruecken
import EuLawLean.Geschaeftsgeheimnisse.BegriffUndSchranken
import EuLawLean.GPSR.GeltungUndSicherheit
import EuLawLean.GPSR.RueckrufUndRechtsbehelfe
import EuLawLean.DSA.Begriffe
import EuLawLean.DSA.Pflichten
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen
import EuLawLean.CSDDD.GeltungSchwellenUndOmnibusUebergang
import EuLawLean.CSDDD.SorgfaltspflichtenHaftungUndAufsicht

/-!
# EU-Zwangsarbeitsverordnung: Sechs Live-Cross-Act-Brücken und Stichtags-Synchronisation (VO (EU) 2024/3015)

Rechtsakt: Verordnung (EU) 2024/3015 (ABl. L, 2024/3015, 12. 12. 2024), CELEX `32024R3015`, mit
sechs echten Live-Cross-Act-Brücken zu auf `main` formalisierten EU-Rechtsakten (streng dreiwertig
Kleene-monoton, ohne fest verdrahtete `some true`/`some false`-Fallen):

1. **Brücke 1 — Zwangsarbeits-VO × Ökodesign-VO (ESPR) & DelVO (EU) 2026/296**
   (`EuLawLean.ESPR.VernichtungsverbotUndWirtschaftsakteure`):
   - Art. 20 Abs. 4 Buchst. c i. V. m. Art. 25 VO (EU) 2024/3015 verpflichtet Wirtschaftsakteure und
     Behörden ab `14. 12. 2027`, nicht verderbliche Produkte aus Zwangsarbeit zu **recyceln** oder
     **unbrauchbar zu machen** (Spenden sind nach Art. 25 nur für verderbliche Produkte vorgesehen).
   - Zugleich verbietet Art. 25 Abs. 1 ESPR (ab `19. 7. 2026` für Großunternehmen, ab `19. 7. 2030`
     für mittlere Unternehmen) die „Vernichtung“ unverkaufter Anhang-VII-Verbraucherprodukte
     (Kleidung, Schuhe), wozu nach Art. 2 Nr. 34 ESPR auch **Recycling** und **Beseitigung** zählen.
   - **Versöhnung über Art. 2 Buchst. b & Art. 3 DelVO (EU) 2026/296 (ErwG 5 nennt ausdrücklich
     „Zwangsarbeit“; Leitlinien `52026XC04637` Fn. 110):** Art. 3 Einleitung DelVO (EU) 2026/296
     nimmt Fälle aus, in denen die Informationen *„für die zuständige nationale Behörde aufgrund
     eines anderen Rechtsakts bereits verfügbar“* sind (was bei per ICSMS nach Art. 20 Abs. 7 und
     Art. 24 Abs. 1 VO (EU) 2024/3015 übermittelten Entscheidungen regelmäßig einschlägig ist);
     für Art. 2 Buchst. b genügt im Übrigen eine Selbstbewertung (Art. 3 Buchst. b). Bleibt der
     Entsorgungsweg (`.offen`) oder die behördliche Verfügbarkeit ungeklärt (`none`), wird dies
     ehrlich als `.offen` propagiert.
2. **Brücke 2 — Zwangsarbeits-VO × Hinweisgeber-RL (RL (EU) 2019/1937)**
   (`EuLawLean.Hinweisgeber.GeltungUndAnwendungsbereich`):
   - **Zeitlicher Stichtagssprung (`14. 12. 2027`):** Art. 36 fügt VO (EU) 2024/3015 in Anhang
     Teil I.C.1 Ziff. iv der RL (EU) 2019/1937 ein und Art. 9 Abs. 7 erklärt die Richtlinie für
     anwendbar; da weder Art. 36 noch Art. 9 Abs. 7 im Vorab-Geltungskatalog des Art. 39 Abs. 3
     stehen, tritt die Anhangsaufnahme exakt am `14. 12. 2027` ein (synchron zu
     `Hinweisgeber.anhangStellungAmDatum .zwangsarbeit_2024_3015`), während die Portal-Befugnis nach
     Art. 9 Abs. 2 ab `13. 12. 2024` gilt (Art. 39 Abs. 3).
   - **Vollständige Schutzprüfung über Art. 2, 3, 4 und 6 RL (EU) 2019/1937:** Live-Aufrufe von
     `anwendbarNachArt3`, `istPrimaererHinweisgeberArt4`, `persoenlichErfasstArt4` und
     `schutzAnspruchArt6Abs1` (inkl. `.euOrganArt6Abs4` für die Kommissions-Anlaufstelle,
     `hinreichenderGrundWahrheit`, `hinreichenderGrundAnwendungsbereich`, `.keineMeldung → .nein`,
     Trennung von objektiver Art.-2/3-Erfassung vs. ex-ante Art.-6-Abs.-1-Buchst.-a-Irrtumsschutz
     sowie Rollenqualifikation zwischen primären Hinweisgebern Art. 4 Abs. 1–3 und bloß abgeleitet
     geschützten Art.-4-Abs.-4-Rollen).
3. **Brücke 3 — Zwangsarbeits-VO × Geschäftsgeheimnis-RL (RL (EU) 2016/943)**
   (`EuLawLean.Geschaeftsgeheimnisse.BegriffUndSchranken`,
   `EuLawLean.Hinweisgeber.SchutzUndCrossActBruecken`):
   - Behördliche Offenlegungspflichten nach Art. 17, 18 und 27 VO (EU) 2024/3015 greifen ab
     `14. 12. 2027` als gesetzliche Erlaubnis i. S. d. Art. 3 Abs. 2 RL (EU) 2016/943; im
     Schutzbereich der Hinweisgeber-RL leitet **Art. 21 Abs. 7 UAbs. 2 RL (EU) 2019/1937**
     (`geschaeftsgeheimnisRechtmaessigViaArt3Abs2RL2016_943`) motivunabhängig in Art. 3 Abs. 2
     RL (EU) 2016/943 über.
   - Für externe Übermittler über Art. 9 Abs. 2 werden sowohl die Auslegungsfrage, ob Art. 9 Abs. 2
     selbst eine unionsrechtliche Erlaubnis nach Art. 3 Abs. 2 RL (EU) 2016/943 begründet
     (`LesartArt9Abs2Erlaubnis`), als auch **sämtliche vier Ausnahmen des Art. 5 RL (EU) 2016/943**
     über den direkten Aufruf von **`antragMussAbgelehntWerdenArt5`** (Buchst. a Meinungs- und
     Medienfreiheit für NGOs/Journalisten, Buchst. b Whistleblowing mit Gemeinwohlabsicht,
     Buchst. c Arbeitnehmervertreter, Buchst. d anerkanntes legitimes Interesse) ohne fest
     verdrahtete Tatsachenfallen geprüft.
4. **Brücke 4 — Zwangsarbeits-VO × Produktsicherheits-VO (GPSR, VO (EU) 2023/988)**
   (`EuLawLean.GPSR.GeltungUndSicherheit`, `EuLawLean.GPSR.RueckrufUndRechtsbehelfe`):
   - Spiegelbildlicher Fernabsatz-Auslösungstatbestand (Art. 4 VO (EU) 2024/3015 vs. Art. 4 GPSR),
     jedoch scharfer Bruch nach Übergabe an Endnutzer: **Art. 1 Abs. 2 VO (EU) 2024/3015** schließt
     die Rücknahme bereits an Verbraucher oder berufliche Endnutzer gelieferter Produkte aus,
     während ein zugleich unsicheres Produkt unter **Art. 35–37 GPSR** (`abhilfeAngebotKonformArt37`)
     Rückruf und mindestens zwei kostenfreie Verbraucherabhilfen auslöst; bei fehlendem
     GPSR-Rückruf ist Art. 37 GPSR `.nichtAnwendbar` (kein Verstoß). (Hinweis: Das systematische
     Vorbild der 4-Arbeitstage-Zollfrist des Art. 29 Abs. 1 Buchst. a VO 2024/3015 ist Art. 27
     Abs. 1 Buchst. a VO (EU) 2019/1020, nicht Art. 26 GPSR.)
5. **Brücke 5 — Zwangsarbeits-VO × DSA (VO (EU) 2022/2065) & Verbandsklagen-RL (RL (EU) 2020/1828)**
   (`EuLawLean.DSA.Begriffe`, `EuLawLean.DSA.Pflichten`, `EuLawLean.Verbandsklagen.GeltungUndEinrichtungen`):
   - **DSA-Brücke (ErwG 23, Art. 20 Abs. 4 Buchst. b, Art. 23 Abs. 1 Buchst. d):** Informationen zum
     Verkauf von Produkten unter Verstoß gegen Art. 3/4 gelten ab `14. 12. 2027` nach ErwG 23 als
     **rechtswidrige Inhalte** i. S. d. Art. 3 Buchst. h DSA; die Brücke koppelt Art. 16 und Art. 32
     DSA unmittelbar an die Zwangsarbeits-Rechtswidrigkeit (Art. 3/4 + Stichtag) sowie bei Art. 32
     an die Kenntnislage des Marktplatzes.
   - **Verbandsklagen-Brücke:** VO (EU) 2024/3015 steht **nicht** in Anhang I der RL (EU) 2020/1828
     (Stand `02020L1828-20260802`), sodass eine unmittelbare Verbandsklage ausgeschlossen ist
     (`.nein`). Flankierende Verbandsklagewege eröffnen jedoch sowohl **UGP-RL 2005/29/EG**
     (Anhang I Nr. 14, `.ugp_2005_29`) bei irreführender Werbung als auch **DSA** (Anhang I Nr. 68,
     `.dsa_2022_2065`) bei Verletzung von Marktplatzpflichten!
6. **Brücke 6 — Zwangsarbeits-VO × CSDDD (RL (EU) 2024/1760 i. d. F. Omnibus I RL (EU) 2026/470)**
   (`EuLawLean.CSDDD.GeltungSchwellenUndOmnibusUebergang`,
   `EuLawLean.CSDDD.SorgfaltspflichtenHaftungUndAufsicht`):
   - **Art. 1 Abs. 3 & Art. 3 VO (EU) 2024/3015 vs. Art. 2 & Art. 37 CSDDD:** Mittels direkter
     Live-Aufrufe von `CSDDD.faelltInGeltungsbereichArt2` und `CSDDD.zeitlichAnwendbarArt37` wird
     bewiesen, dass weder die massive Schwellenwertanhebung durch Omnibus I (`5 000` Beschäftigte /
     `1,5 Mrd. EUR` Umsatz) noch die CSDDD-Übergangsfrist bis zum `26. 7. 2029` vom ab dem
     `14. 12. 2027` geltenden Produktverbot des Art. 3 VO (EU) 2024/3015 entbindet.
   - **Art. 17 Abs. 1 Buchst. a & Abs. 5 VO (EU) 2024/3015:** Umgekehrt fließen wirksame
     CSDDD-Sorgfaltspflichtmaßnahmen gezielt in das Voruntersuchungsstadium ein und können dort
     den begründeten Verdacht beseitigen, sodass keine förmliche Untersuchung nach Art. 18
     eingeleitet wird.

Nicht modelliert:
* Territoriale Erstreckung auf den **EWR** sowie auf **Nordirland / Windsor-Rahmen** (Ratsbeschluss
  (EU) 2025/2047, `32025D2047`; Beschluss des Gemeinsamen Ausschusses bzw. EWR-Übernahme am
  11. 12. 2026 noch ausstehend, vgl. `52026XC04637`, „Wichtiger Hinweis“ vor 1. EINLEITUNG, Fn. 3 — als Prüftermin vorgemerkt).
* Nationales Zivil-, Wettbewerbs- oder Deliktsrecht außerhalb der genannten sechs Unionsrechtsakte
  (z. B. kaufrechtliche Gewährleistungsansprüche nach RL (EU) 2019/771 Art. 7).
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

def art17_abs1_a_sorgfalt : Zitat := zitat "32024R3015" "Art. 17 Abs. 1 Buchst. a"
  "des geltenden Unionsrechts oder nationalen Rechts, in dem Sorgfaltspflichten und \
  Transparenzanforderungen in Bezug auf Zwangsarbeit festgelegt sind;"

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

/-! ## Hilfsfunktion zur verlustfreien Konvertierung `Ergebnis → Option Bool` -/

/-- Konvertiert ein dreiwertiges `Ergebnis` verlustfrei in `Option Bool` (`.offen` → `none`). -/
def ergebnisZuOption : Ergebnis → Option Bool
  | .ja => some true
  | .nein => some false
  | .offen => none

theorem ergebnisZuOption_mono {a b : Ergebnis} (h : ergebnisInfoLeq a b) :
    optInfoLeq (ergebnisZuOption a) (ergebnisZuOption b) := by
  cases a <;> cases b <;> simp_all [ergebnisInfoLeq, ergebnisZuOption, optInfoLeq]

/-! ## Brücke 1: Zwangsarbeits-VO × Ökodesign-VO (ESPR) & DelVO (EU) 2026/296 -/

/-- Übersetzt den nach Art. 25 VO (EU) 2024/3015 gebotenen Entsorgungsweg ehrlich in den
    zugehörigen ESPR-Behandlungsweg nach Art. 2 Nr. 34 ESPR.
    Ist der Art.-25-Entsorgungsweg `.offen`, wird dies ehrlich als `none` weitergegeben (keine
    versteckte Abbildung auf `.beseitigung`!).
    Beachte: Sowohl `.recyceln` als auch `.unbrauchbarMachen` gelten im ESPR als „Vernichtung“! -/
def art25WegZuEsprBehandlungsweg : EntsorgungsWegArt25 → Option EuLawLean.ESPR.Behandlungsweg
  | .recyceln => some .recycling
  | .unbrauchbarMachen => some .beseitigung
  | .gemeinnuetzigSpenden => some .verkaufOderSpende
  | .offen => none

/-- **Theorem (ESPR Art. 2 Nr. 34 klassifiziert beide Art.-25-Wege für Nicht-Verderbliches als
    Vernichtung; `.offen` bleibt ehrlich `none`):** -/
theorem art25_nichtVerderblich_zaehlt_im_espr_als_vernichtung :
    art25WegZuEsprBehandlungsweg .recyceln = some .recycling ∧
    art25WegZuEsprBehandlungsweg .unbrauchbarMachen = some .beseitigung ∧
    art25WegZuEsprBehandlungsweg .offen = none ∧
    EuLawLean.ESPR.istVernichtungArt2Nr34 .recycling = true ∧
    EuLawLean.ESPR.istVernichtungArt2Nr34 .beseitigung = true := by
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
  /-- Ist Recycling nach Art. 25 VO (EU) 2024/3015 möglich? (`none` → Weg `.offen`). -/
  recyclingMoeglich : Option Bool
  /-- Sind die materiellen Voraussetzungen des Art. 2 Buchst. b DelVO (EU) 2026/296 erfüllt
      (Nichtkonformität mit Unionsrecht und gesetzlich vorgeschriebene bzw. verhältnismäßige
      Vernichtung; vgl. ErwG 5 DelVO und Leitlinien `52026XC04637` Fn. 110)? -/
  delVOArt2bMateriellErfuellt : Option Bool
  /-- Kann der Wirtschaftsakteur die Unterlagen nach Art. 3 DelVO (EU) 2026/296 (bei Art. 2
      Buchst. b gemäß Art. 3 Buchst. b eine Selbstbewertung) vorlegen? -/
  delVOArt3DokumentationVorlegbar : Option Bool
  /-- **Art. 3 Eingangssatz DelVO (EU) 2026/296:** Sind die Informationen für die zuständige
      nationale Behörde bereits aufgrund eines anderen Rechtsakts verfügbar (insbesondere durch
      ICSMS-Übermittlung der Entscheidung nach Art. 20 Abs. 7 und Art. 24 Abs. 1 VO (EU) 2024/3015)?
      Wenn `some true`, entfällt die Vorlagepflicht nach Art. 3 DelVO (EU) 2026/296; bei `none`
      bleibt die Befreiung ehrlich `.offen`. -/
  informationenBeiBehoerdeBereitsVerfuegbarArt3 : Option Bool := none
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
    Vernichtungsverbot aus Art. 25 ESPR i. V. m. DelVO (EU) 2026/296 Art. 2 Buchst. b & Art. 3
    (einschließlich des Eingangssatzes von Art. 3 DelVO bei behördlicher ICSMS-Verfügbarkeit
    sowie ehrlicher `.offen`-Propagation bei ungeklärtem Entsorgungsweg). -/
def pruefeEsprZwangsarbeitBruecke (l : EsprZwangsarbeitEntsorgungLage) :
    EsprZwangsarbeitErgebnis :=
  let weg := bestimmeEntsorgungsWegArt25 .nichtVerderblich l.recyclingMoeglich (some false)
  let dokuAnforderungErfuellt : Ergebnis :=
    ergebnisOder (vonOption l.delVOArt3DokumentationVorlegbar)
      (vonOption l.informationenBeiBehoerdeBereitsVerfuegbarArt3)
  let esprVerbot : Ergebnis :=
    match art25WegZuEsprBehandlungsweg weg with
    | none => .offen
    | some behandlungsweg =>
      let esprLage : EuLawLean.ESPR.VernichtungsLageArt25 := {
        stichtag := l.stichtag
        groesse := l.esprGroesse
        kategorie := l.esprKategorie
        behandlungsweg := behandlungsweg
        istUnverkauftesVerbraucherprodukt := l.istUnverkauftesVerbraucherprodukt
        ausnahmeGrund := .sonstigeRechtsNichtkonformitaet_b
        ausnahmeVoraussetzungenErfuellt := l.delVOArt2bMateriellErfuellt
        art3DokumentationVorlegbar := ergebnisZuOption dokuAnforderungErfuellt
      }
      EuLawLean.ESPR.vernichtungVerbotenArt25 esprLage
  let flrPflicht : Ergebnis :=
    if giltAmStichtag .art3_verbotUndDurchsetzung l.stichtag && l.art20EntsorgungsAnordnungLiegtVor
    then .ja else .nein
  { zwangsarbeitEntsorgungsWeg := weg
    esprVernichtungVerboten := esprVerbot
    normkollisionAktiv := ergebnisUnd flrPflicht esprVerbot }

/-- **Theorem (ESPR × Zwangsarbeits-VO: Versöhnung über Art. 2 Buchst. b & Art. 3 Eingangssatz
    DelVO (EU) 2026/296 sowie ehrliche `.offen`-Propagation):**
    Für ein Großunternehmen mit unverkaufter Kleidung (KN 61, Anhang VII ESPR) ab dem `14. 12. 2027`:
    1. Mit Selbstbewertung (`delVOArt3DokumentationVorlegbar = some true`) ODER bei behördlicher
       ICSMS-Verfügbarkeit (`informationenBeiBehoerdeBereitsVerfuegbarArt3 = some true`, Art. 3
       Eingangssatz DelVO 2026/296 i. V. m. Art. 20 Abs. 7 / Art. 24 Abs. 1 VO 2024/3015) löst
       Art. 2 Buchst. b die Kollision vollständig auf (`esprVernichtungVerboten = .nein`,
       `normkollisionAktiv = .nein`).
    2. Fehlt eine eigene Dokumentation, ist aber die behördliche ICSMS-Verfügbarkeit ungeklärt
       (`none`), bleibt das Ergebnis ehrlich `.offen` (kein künstliches `.ja`!).
    3. Bleibt die Recyclingmöglichkeit nach Art. 25 ungeklärt (`recyclingMoeglich = none`),
       propagiert `.offen` ehrlich nach `esprVernichtungVerboten` und `normkollisionAktiv`.
    4. Nur wenn nachweislich *weder* eine Selbstbewertung vorliegt *noch* die Information der
       zuständigen Behörde anderweitig verfügbar ist (beide `some false`), greift ein Verbot (`.ja`). -/
theorem espr_zwangsarbeit_versoehnung_und_art3_ausnahme :
    let basis : EsprZwangsarbeitEntsorgungLage := {
      stichtag := 20271214
      esprGroesse := .gross
      esprKategorie := .kleidungGewirke61
      istUnverkauftesVerbraucherprodukt := true
      art20EntsorgungsAnordnungLiegtVor := true
      recyclingMoeglich := some true
      delVOArt2bMateriellErfuellt := some true
      delVOArt3DokumentationVorlegbar := some true
      informationenBeiBehoerdeBereitsVerfuegbarArt3 := some false
    }
    let icsmsVerfuegbar : EsprZwangsarbeitEntsorgungLage := {
      basis with
        delVOArt3DokumentationVorlegbar := some false
        informationenBeiBehoerdeBereitsVerfuegbarArt3 := some true
    }
    let verfuegbarkeitUngeklaert : EsprZwangsarbeitEntsorgungLage := {
      basis with
        delVOArt3DokumentationVorlegbar := some false
        informationenBeiBehoerdeBereitsVerfuegbarArt3 := none
    }
    let recyclingUngeklaert : EsprZwangsarbeitEntsorgungLage := {
      basis with recyclingMoeglich := none
    }
    let beidesFehlt : EsprZwangsarbeitEntsorgungLage := {
      basis with
        delVOArt3DokumentationVorlegbar := some false
        informationenBeiBehoerdeBereitsVerfuegbarArt3 := some false
    }
    (pruefeEsprZwangsarbeitBruecke basis).normkollisionAktiv = .nein ∧
    (pruefeEsprZwangsarbeitBruecke icsmsVerfuegbar).esprVernichtungVerboten = .nein ∧
    (pruefeEsprZwangsarbeitBruecke icsmsVerfuegbar).normkollisionAktiv = .nein ∧
    (pruefeEsprZwangsarbeitBruecke verfuegbarkeitUngeklaert).normkollisionAktiv = .offen ∧
    (pruefeEsprZwangsarbeitBruecke recyclingUngeklaert).zwangsarbeitEntsorgungsWeg = .offen ∧
    (pruefeEsprZwangsarbeitBruecke recyclingUngeklaert).esprVernichtungVerboten = .offen ∧
    (pruefeEsprZwangsarbeitBruecke recyclingUngeklaert).normkollisionAktiv = .offen ∧
    (pruefeEsprZwangsarbeitBruecke beidesFehlt).esprVernichtungVerboten = .ja ∧
    (pruefeEsprZwangsarbeitBruecke beidesFehlt).normkollisionAktiv = .ja := by
  decide

/-- **Theorem (Kleene-Monotonie von `pruefeEsprZwangsarbeitBruecke`):** -/
theorem pruefeEsprZwangsarbeitBruecke_mono (l₁ l₂ : EsprZwangsarbeitEntsorgungLage)
    (hSt : l₁.stichtag = l₂.stichtag)
    (hGr : l₁.esprGroesse = l₂.esprGroesse)
    (hKat : l₁.esprKategorie = l₂.esprKategorie)
    (hUnv : l₁.istUnverkauftesVerbraucherprodukt = l₂.istUnverkauftesVerbraucherprodukt)
    (hArt20 : l₁.art20EntsorgungsAnordnungLiegtVor = l₂.art20EntsorgungsAnordnungLiegtVor)
    (hRec : optInfoLeq l₁.recyclingMoeglich l₂.recyclingMoeglich)
    (hMat : optInfoLeq l₁.delVOArt2bMateriellErfuellt l₂.delVOArt2bMateriellErfuellt)
    (hDok : optInfoLeq l₁.delVOArt3DokumentationVorlegbar l₂.delVOArt3DokumentationVorlegbar)
    (hBeh : optInfoLeq l₁.informationenBeiBehoerdeBereitsVerfuegbarArt3
      l₂.informationenBeiBehoerdeBereitsVerfuegbarArt3) :
    ergebnisInfoLeq (pruefeEsprZwangsarbeitBruecke l₁).esprVernichtungVerboten
      (pruefeEsprZwangsarbeitBruecke l₂).esprVernichtungVerboten ∧
    ergebnisInfoLeq (pruefeEsprZwangsarbeitBruecke l₁).normkollisionAktiv
      (pruefeEsprZwangsarbeitBruecke l₂).normkollisionAktiv := by
  have hEsprCore : ∀ (m₁ m₂ d₁ d₂ : Option Bool),
      optInfoLeq m₁ m₂ → optInfoLeq d₁ d₂ →
      ergebnisInfoLeq
        (EuLawLean.ESPR.ergebnisNicht
          (EuLawLean.ESPR.ergebnisUnd (EuLawLean.ESPR.optionBoolZuErgebnis m₁)
            (EuLawLean.ESPR.optionBoolZuErgebnis d₁)))
        (EuLawLean.ESPR.ergebnisNicht
          (EuLawLean.ESPR.ergebnisUnd (EuLawLean.ESPR.optionBoolZuErgebnis m₂)
            (EuLawLean.ESPR.optionBoolZuErgebnis d₂))) := by
    intro m₁ m₂ d₁ d₂ hm hd
    rcases m₁ with _ | (_ | _) <;> rcases m₂ with _ | (_ | _) <;>
      rcases d₁ with _ | (_ | _) <;> rcases d₂ with _ | (_ | _) <;>
      simp_all [optInfoLeq, ergebnisInfoLeq, EuLawLean.ESPR.ergebnisNicht,
        EuLawLean.ESPR.ergebnisUnd, EuLawLean.ESPR.optionBoolZuErgebnis]
  have hVerbot :
      ergebnisInfoLeq (pruefeEsprZwangsarbeitBruecke l₁).esprVernichtungVerboten
        (pruefeEsprZwangsarbeitBruecke l₂).esprVernichtungVerboten := by
    rcases l₁ with ⟨st₁, gr₁, kat₁, unv₁, a20₁, rec₁, mat₁, dok₁, beh₁⟩
    rcases l₂ with ⟨st₂, gr₂, kat₂, unv₂, a20₂, rec₂, mat₂, dok₂, beh₂⟩
    dsimp only at *
    subst hSt hGr hKat hUnv hArt20
    unfold pruefeEsprZwangsarbeitBruecke
    dsimp only
    cases rec₁ with
    | none =>
      simp [bestimmeEntsorgungsWegArt25, art25WegZuEsprBehandlungsweg, ergebnisInfoLeq]
    | some r₁ =>
      cases rec₂ with
      | none => exact False.elim hRec
      | some r₂ =>
        subst hRec
        have hOpt : optInfoLeq
            (ergebnisZuOption (ergebnisOder (vonOption dok₁) (vonOption beh₁)))
            (ergebnisZuOption (ergebnisOder (vonOption dok₂) (vonOption beh₂))) :=
          ergebnisZuOption_mono (ergebnisOder_mono (vonOption_mono hDok) (vonOption_mono hBeh))
        have hEsprStep : ∀ (p : Bool),
            ergebnisInfoLeq
              (if (!p) = true then Ergebnis.nein else
                EuLawLean.ESPR.ergebnisNicht
                  (EuLawLean.ESPR.ergebnisUnd (EuLawLean.ESPR.optionBoolZuErgebnis mat₁)
                    (EuLawLean.ESPR.optionBoolZuErgebnis
                      (ergebnisZuOption (ergebnisOder (vonOption dok₁) (vonOption beh₁))))))
              (if (!p) = true then Ergebnis.nein else
                EuLawLean.ESPR.ergebnisNicht
                  (EuLawLean.ESPR.ergebnisUnd (EuLawLean.ESPR.optionBoolZuErgebnis mat₂)
                    (EuLawLean.ESPR.optionBoolZuErgebnis
                      (ergebnisZuOption (ergebnisOder (vonOption dok₂) (vonOption beh₂)))))) := by
          intro p
          cases p
          · trivial
          · exact hEsprCore _ _ _ _ hMat hOpt
        cases r₁
        · simp only [bestimmeEntsorgungsWegArt25, art25WegZuEsprBehandlungsweg,
            EuLawLean.ESPR.vernichtungVerbotenArt25]
          split
          · trivial
          · split
            · trivial
            · exact hEsprStep _
        · simp only [bestimmeEntsorgungsWegArt25, art25WegZuEsprBehandlungsweg,
            EuLawLean.ESPR.vernichtungVerbotenArt25]
          split
          · trivial
          · split
            · trivial
            · exact hEsprStep _
  refine ⟨hVerbot, ?_⟩
  have hFlr :
      (if (giltAmStichtag .art3_verbotUndDurchsetzung l₁.stichtag &&
          l₁.art20EntsorgungsAnordnungLiegtVor) = true then Ergebnis.ja else .nein) =
      (if (giltAmStichtag .art3_verbotUndDurchsetzung l₂.stichtag &&
          l₂.art20EntsorgungsAnordnungLiegtVor) = true then Ergebnis.ja else .nein) := by
    rw [hSt, hArt20]
  exact ergebnisUnd_mono (by rw [hFlr]; exact ergebnisInfoLeq_refl _) hVerbot

/-! ## Brücke 2: Zwangsarbeits-VO × Hinweisgeber-RL (RL (EU) 2019/1937) -/

/-- Sachverhalt für die vollständige Hinweisgeber-Brücke zwischen Art. 9 Abs. 2 & 7, Art. 36,
    Art. 39 VO (EU) 2024/3015 und Art. 2, 3, 4, 6 RL (EU) 2019/1937.
    * **Rollenqualifikation Art. 4 Abs. 1–3 vs. Abs. 4:** Primäre Hinweisgeber sind natürliche
      Personen nach Art. 5 Nr. 7 i. V. m. Art. 4 Abs. 1–3 (`istPrimaererHinweisgeberArt4 = true`).
      Reine Art.-4-Abs.-4-Rollen (`.mittler`, `.verbundenerDritter`, `.verbundeneJuristischePerson`)
      genießen abgeleiteten Schutz nach Kapitel VI, sofern ein geschützter primärer Hinweisgeber
      vorliegt (`mittelbarerBezugZuGeschuetztemPrimaerHinweisgeber`); handelt eine solche Person in
      einer Doppelrolle zugleich als primärer Hinweisgeber, ist sie in ihrer Art.-4-Abs.-1–3-Rolle
      zu prüfen. -/
structure HinweisgeberZwangsarbeitLage where
  /-- Prüfungsstichtag im Format `JJJJMMTT`. -/
  stichtag : DatumZahl
  /-- Personen- und Kontextkategorie nach Art. 4 Abs. 1–4 RL (EU) 2019/1937. -/
  personKat : EuLawLean.Hinweisgeber.PersonenKategorieArt4
  /-- Wurden die Informationen im beruflichen Kontext erlangt (Art. 4 Abs. 1, Art. 5 Nr. 9)? -/
  beruflicherKontext : Option Bool
  /-- Vorrang- und Ausschlusslage nach Art. 3 Abs. 1–3 RL (EU) 2019/1937
      (z. B. Verschlusssachen, anwaltliche Verschwiegenheit, nationale Sicherheit).
      Kein Standardwert (explizit zu befüllen, um versteckte `some false`-Vorgaben zu vermeiden). -/
  art3VorrangUndAusschluss : EuLawLean.Hinweisgeber.VorrangUndAusschlussLageArt3
  /-- Schutzvoraussetzungen nach Art. 6 Abs. 1 & Abs. 4 RL (EU) 2019/1937 (u. a.
      `meldeweg := .euOrganArt6Abs4` für die zentrale Kommissions-Anlaufstelle nach Art. 9 Abs. 2,
      `hinreichenderGrundWahrheit`, `hinreichenderGrundAnwendungsbereich` — bildet den ex-ante
      Irrtumsschutz nach Art. 6 Abs. 1 Buchst. a ab!). -/
  schutzLageArt6 : EuLawLean.Hinweisgeber.SchutzLageArt6
  /-- Nur für ausschließliche Art.-4-Abs.-4-Rollen (`.mittler`, `.verbundenerDritter`,
      `.verbundeneJuristischePerson`): Besteht der geschützte Bezug zu einem primären Hinweisgeber
      nach Art. 4 Abs. 1–3 i. V. m. Art. 6 Abs. 1? (`none` → `.offen`). -/
  mittelbarerBezugZuGeschuetztemPrimaerHinweisgeber : Option Bool := none
deriving DecidableEq, Repr

/-- Ergebnis der Hinweisgeber-Brücke zwischen VO (EU) 2024/3015 und RL (EU) 2019/1937.
    Trennt ausdrücklich zwischen der objektiven Art.-2/3-Erfassung und dem ex-ante
    Art.-6-Abs.-1-Buchst.-a-Schutzanspruch (inkl. gutgläubigem Irrtumsschutz). -/
structure HinweisgeberBrueckeErgebnis where
  /-- Darf der Betroffene am `stichtag` Informationen über die zentrale Anlaufstelle (Art. 9 Abs. 2)
      übermitteln? Gekoppelt an `giltAmStichtag .art9Abs2_uebermittlungUndDvo stichtag` (`≥ 20241213`)! -/
  portalUebermittlungZulaessig : Bool
  /-- Gilt Art. 36 VO (EU) 2024/3015 (Anhangsaufnahme Teil I.C.1 Ziff. iv) am `stichtag` (`≥ 20271214`)? -/
  anhangTeilIC1Aktiv : Bool
  /-- Ist die Meldung **objektiv** vom sachlichen Anwendungsbereich (Art. 2 + Anhang Teil I.C.1) und
      ohne Sperre nach Art. 3 Abs. 1–3 (`anwendbarNachArt3`) erfasst? -/
  objektivVonArt2Und3Erfasst : Ergebnis
  /-- Ist die Person ein primärer Hinweisgeber nach Art. 5 Nr. 7 i. V. m. Art. 4 Abs. 1–3
      (`istPrimaererHinweisgeberArt4`)? (Abgrenzung zu ausschließlichen Art.-4-Abs.-4-Rollen!) -/
  istPrimaererHinweisgeber : Bool
  /-- Ist die Person persönlich nach Art. 4 Abs. 1–4 (`persoenlichErfasstArt4`) erfasst? -/
  rl2019_1937PersoenlichGeschuetzt : Ergebnis
  /-- Sind die ex-ante Schutzvoraussetzungen nach Art. 6 Abs. 1 & Abs. 4 (`schutzAnspruchArt6Abs1`,
      einschl. gutgläubigem Irrtum über Wahrheit/Anwendungsbereich und `.euOrganArt6Abs4`) erfüllt? -/
  art6SchutzAnspruch : Ergebnis
  /-- Greift insgesamt der unionsrechtliche Hinweisgeberschutz der RL (EU) 2019/1937? -/
  rl2019_1937Gesamtschutz : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 2 (Live-Aufruf `anhangStellungAmDatum`, `sachlichErfasstArt2`, `anwendbarNachArt3`,
    `istPrimaererHinweisgeberArt4`, `persoenlichErfasstArt4`, `schutzAnspruchArt6Abs1`):**
    Prüft die Stichtags-Synchronität (`13. 12. 2024` für Art. 9 Abs. 2 vs. `14. 12. 2027` für
    Art. 36 / Art. 9 Abs. 7) sowie sämtliche Schutzvoraussetzungen der RL (EU) 2019/1937. -/
def pruefeHinweisgeberBruecke (l : HinweisgeberZwangsarbeitLage) : HinweisgeberBrueckeErgebnis :=
  let portalAktiv : Bool := giltAmStichtag .art9Abs2_uebermittlungUndDvo l.stichtag
  let stellung :=
    EuLawLean.Hinweisgeber.anhangStellungAmDatum .zwangsarbeit_2024_3015 l.stichtag
  let imAnhang : Bool := stellung == .teilIAusserhalbIB
  let sachlichArt2 : Ergebnis :=
    if imAnhang then
      EuLawLean.Hinweisgeber.sachlichErfasstArt2 (.anhangRechtsakt .produktsicherheitUndKonformitaet)
    else .nein
  let art3Ok := EuLawLean.Hinweisgeber.anwendbarNachArt3 l.art3VorrangUndAusschluss
  let objektivArt2Und3 := ergebnisUnd sachlichArt2 art3Ok
  let istPrimaer := EuLawLean.Hinweisgeber.istPrimaererHinweisgeberArt4 l.personKat
  let persSchutz := EuLawLean.Hinweisgeber.persoenlichErfasstArt4 l.personKat l.beruflicherKontext
  let schutzArt6 := EuLawLean.Hinweisgeber.schutzAnspruchArt6Abs1 l.schutzLageArt6
  let gesamt : Ergebnis :=
    if istPrimaer then
      ergebnisUnd objektivArt2Und3 (ergebnisUnd persSchutz schutzArt6)
    else if EuLawLean.Hinweisgeber.istMittelbarGeschuetztArt4Abs4 l.personKat then
      ergebnisUnd objektivArt2Und3
        (ergebnisUnd persSchutz (vonOption l.mittelbarerBezugZuGeschuetztemPrimaerHinweisgeber))
    else
      ergebnisUnd objektivArt2Und3 (ergebnisUnd persSchutz schutzArt6)
  { portalUebermittlungZulaessig := portalAktiv
    anhangTeilIC1Aktiv := imAnhang
    objektivVonArt2Und3Erfasst := objektivArt2Und3
    istPrimaererHinweisgeber := istPrimaer
    rl2019_1937PersoenlichGeschuetzt := persSchutz
    art6SchutzAnspruch := schutzArt6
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

/-- **Theorem (Hinweisgeber-Brücke: Stichtagskoppelung des Portals, Art. 6 Abs. 1 & 4,
    persönliche Schutzlücke und Rollenabgrenzung Art. 4 Abs. 4):**
    1. Am `20200101` und `20241212` ist das Art.-9-Abs.-2-Portal noch nicht anwendbar (`false`),
       erst ab `20241213` (`true`).
    2. Ab `14. 12. 2027` genießt ein primärer Hinweisgeber mit Meldung an das EU-Organ
       (`.euOrganArt6Abs4`) und erfülltem Art. 6 Abs. 1 vollen Schutz (`.ja`); ohne Meldung
       (`.keineMeldung`) oder bei fehlendem Wahrheitsgrund (`some false`) hingegen `.nein`, bei
       ungeklärtem Anwendungsbereichsgrund (`none`) ehrlich `.offen`.
    3. Ein unbeteiligter Dritter (NGO, Journalist, Verbraucher) darf ab `13. 12. 2024` über Art. 9
       Abs. 2 melden, bleibt aber auch ab `14. 12. 2027` vom RL-2019/1937-Schutz ausgeschlossen
       (`.nein`).
    4. Reine Art.-4-Abs.-4-Rollen (`.mittler`) sind kein primärer Hinweisgeber (`false`) und hängen
       vom geschützten Bezug zum primären Hinweisgeber ab (`.offen` bei `none`, `.ja` bei `some true`).
    5. Trennung von objektiver Art.-2/3-Erfassung vs. ex-ante Art.-6-Irrtumsschutz: Am `13. 12. 2027`
       ist `objektivVonArt2Und3Erfasst = .nein`, selbst wenn ex ante `art6SchutzAnspruch = .ja`. -/
theorem hinweisgeber_schutzluecke_art6_und_datum :
    let art6EuOrgan : EuLawLean.Hinweisgeber.SchutzLageArt6 := {
      hinreichenderGrundWahrheit := some true
      hinreichenderGrundAnwendungsbereich := some true
      meldeweg := .euOrganArt6Abs4
      wegVoraussetzungenErfuellt := .ja
    }
    let basis : HinweisgeberZwangsarbeitLage := {
      stichtag := 20271214
      personKat := .auftragnehmerOderLieferantPersonal
      beruflicherKontext := some true
      art3VorrangUndAusschluss := EuLawLean.Hinweisgeber.keineAusschluesseArt3
      schutzLageArt6 := art6EuOrgan
    }
    let vorInkrafttreten := pruefeHinweisgeberBruecke { basis with stichtag := 20200101 }
    let tagVorInkrafttreten := pruefeHinweisgeberBruecke { basis with stichtag := 20241212 }
    let abInkrafttreten := pruefeHinweisgeberBruecke { basis with stichtag := 20241213 }
    let tagVorArt36 := pruefeHinweisgeberBruecke { basis with stichtag := 20271213 }
    let arbeitnehmer := pruefeHinweisgeberBruecke basis
    let keineMeldung := pruefeHinweisgeberBruecke
      { basis with schutzLageArt6 := { art6EuOrgan with meldeweg := .keineMeldung } }
    let falschmeldung := pruefeHinweisgeberBruecke
      { basis with schutzLageArt6 := { art6EuOrgan with hinreichenderGrundWahrheit := some false } }
    let anwendungsbereichOffen := pruefeHinweisgeberBruecke
      { basis with schutzLageArt6 := { art6EuOrgan with hinreichenderGrundAnwendungsbereich := none } }
    let ngoDritter := pruefeHinweisgeberBruecke
      { basis with personKat := .unbeteiligterDritter, beruflicherKontext := some false }
    let mittlerOffen := pruefeHinweisgeberBruecke { basis with personKat := .mittler }
    let mittlerGeschuetzt := pruefeHinweisgeberBruecke
      { basis with
          personKat := .mittler
          mittelbarerBezugZuGeschuetztemPrimaerHinweisgeber := some true }
    vorInkrafttreten.portalUebermittlungZulaessig = false ∧
    tagVorInkrafttreten.portalUebermittlungZulaessig = false ∧
    abInkrafttreten.portalUebermittlungZulaessig = true ∧
    abInkrafttreten.rl2019_1937Gesamtschutz = .nein ∧
    tagVorArt36.objektivVonArt2Und3Erfasst = .nein ∧
    tagVorArt36.art6SchutzAnspruch = .ja ∧
    tagVorArt36.rl2019_1937Gesamtschutz = .nein ∧
    arbeitnehmer.istPrimaererHinweisgeber = true ∧
    arbeitnehmer.rl2019_1937Gesamtschutz = .ja ∧
    keineMeldung.rl2019_1937Gesamtschutz = .nein ∧
    falschmeldung.rl2019_1937Gesamtschutz = .nein ∧
    anwendungsbereichOffen.rl2019_1937Gesamtschutz = .offen ∧
    ngoDritter.portalUebermittlungZulaessig = true ∧
    ngoDritter.rl2019_1937Gesamtschutz = .nein ∧
    mittlerOffen.istPrimaererHinweisgeber = false ∧
    mittlerOffen.rl2019_1937Gesamtschutz = .offen ∧
    mittlerGeschuetzt.rl2019_1937Gesamtschutz = .ja := by
  decide

/-- **Theorem (Kleene-Monotonie von `pruefeHinweisgeberBruecke`):** -/
theorem pruefeHinweisgeberBruecke_mono (l₁ l₂ : HinweisgeberZwangsarbeitLage)
    (hSt : l₁.stichtag = l₂.stichtag)
    (hKat : l₁.personKat = l₂.personKat)
    (hArt3 : l₁.art3VorrangUndAusschluss = l₂.art3VorrangUndAusschluss)
    (hKont : optInfoLeq l₁.beruflicherKontext l₂.beruflicherKontext)
    (hWahr : optInfoLeq l₁.schutzLageArt6.hinreichenderGrundWahrheit
      l₂.schutzLageArt6.hinreichenderGrundWahrheit)
    (hAnw : optInfoLeq l₁.schutzLageArt6.hinreichenderGrundAnwendungsbereich
      l₂.schutzLageArt6.hinreichenderGrundAnwendungsbereich)
    (hWeg : l₁.schutzLageArt6.meldeweg = l₂.schutzLageArt6.meldeweg)
    (hWegOk : ergebnisInfoLeq l₁.schutzLageArt6.wegVoraussetzungenErfuellt
      l₂.schutzLageArt6.wegVoraussetzungenErfuellt)
    (hMit : optInfoLeq l₁.mittelbarerBezugZuGeschuetztemPrimaerHinweisgeber
      l₂.mittelbarerBezugZuGeschuetztemPrimaerHinweisgeber) :
    ergebnisInfoLeq (pruefeHinweisgeberBruecke l₁).rl2019_1937Gesamtschutz
      (pruefeHinweisgeberBruecke l₂).rl2019_1937Gesamtschutz := by
  have hPers : ergebnisInfoLeq
      (EuLawLean.Hinweisgeber.persoenlichErfasstArt4 l₁.personKat l₁.beruflicherKontext)
      (EuLawLean.Hinweisgeber.persoenlichErfasstArt4 l₁.personKat l₂.beruflicherKontext) := by
    unfold EuLawLean.Hinweisgeber.persoenlichErfasstArt4
    cases l₁.personKat <;> simp only [EuLawLean.Hinweisgeber.istPrimaererHinweisgeberArt4,
      EuLawLean.Hinweisgeber.istMittelbarGeschuetztArt4Abs4, Bool.or_true, Bool.true_or, ↓reduceIte]
    all_goals try exact ergebnisInfoLeq_refl _
    all_goals exact vonOption_mono hKont
  have hArt6 : ergebnisInfoLeq
      (EuLawLean.Hinweisgeber.schutzAnspruchArt6Abs1 l₁.schutzLageArt6)
      (EuLawLean.Hinweisgeber.schutzAnspruchArt6Abs1 l₂.schutzLageArt6) := by
    rcases l₁ with ⟨_, _, _, _, ⟨w₁, a₁, m₁, o₁⟩, _⟩
    rcases l₂ with ⟨_, _, _, _, ⟨w₂, a₂, m₂, o₂⟩, _⟩
    dsimp only at hWahr hAnw hWeg hWegOk
    subst hWeg
    unfold EuLawLean.Hinweisgeber.schutzAnspruchArt6Abs1
    dsimp only
    cases m₁ <;>
      rcases w₁ with _ | (_ | _) <;> rcases w₂ with _ | (_ | _) <;>
      rcases a₁ with _ | (_ | _) <;> rcases a₂ with _ | (_ | _) <;>
      cases o₁ <;> cases o₂ <;>
      simp_all [optInfoLeq, ergebnisInfoLeq, EuLawLean.Hinweisgeber.ergebnisUnd,
        EuLawLean.Hinweisgeber.vonOption]
  unfold pruefeHinweisgeberBruecke
  dsimp only
  rw [← hSt, ← hKat, ← hArt3]
  split
  · exact ergebnisUnd_mono (ergebnisInfoLeq_refl _) (ergebnisUnd_mono hPers hArt6)
  · split
    · exact ergebnisUnd_mono (ergebnisInfoLeq_refl _) (ergebnisUnd_mono hPers (vonOption_mono hMit))
    · exact ergebnisUnd_mono (ergebnisInfoLeq_refl _) (ergebnisUnd_mono hPers hArt6)

/-! ## Brücke 3: Zwangsarbeits-VO × Geschäftsgeheimnis-RL (RL (EU) 2016/943) -/

/-- Konstellation einer Offenlegung von Lieferketten-Geschäftsgeheimnissen im Kontext der
    VO (EU) 2024/3015. -/
inductive OffenlegungsKontextArt32 where
  /-- Gesetzliche Auskunftserteilung durch Wirtschaftsakteure an Behörden nach Art. 17, 18 oder 27
      VO (EU) 2024/3015 (ab 14. 12. 2027 gesetzlich vorgeschrieben → Art. 3 Abs. 2 RL (EU) 2016/943). -/
  | behoerdlicheAuskunftspflichtArt17_18_27
  /-- Freiwillige Hinweisübermittlung über Art. 9 Abs. 2 durch eine im Schutzbereich der
      RL (EU) 2019/1937 stehende Person (ab 14. 12. 2027 leitet Art. 21 Abs. 7 UAbs. 2
      RL (EU) 2019/1937 motivunabhängig in Art. 3 Abs. 2 RL (EU) 2016/943 über). -/
  | portalUebermittlungImSchutzbereichRL2019_1937
  /-- Freiwillige Hinweisübermittlung über Art. 9 Abs. 2 durch einen Dritten außerhalb des
      persönlichen Geltungsbereichs der RL (EU) 2019/1937 (z. B. Wettbewerber, NGO, Journalist):
      hängt von der Auslegung des Art. 9 Abs. 2 als mögliche Art.-3-Abs.-2-Erlaubnis sowie von
      sämtlichen Ausnahmen des Art. 5 Buchst. a–d RL (EU) 2016/943 ab. -/
  | portalUebermittlungAusserhalbRL2019_1937
deriving DecidableEq, Repr

/-- Auslegungslesart zur Frage, ob die Jedermann-Übermittlungsbefugnis des Art. 9 Abs. 2
    VO (EU) 2024/3015 bereits für sich genommen eine unionsrechtliche Erlaubnis i. S. d.
    Art. 3 Abs. 2 RL (EU) 2016/943 darstellt („durch das Unionsrecht … erlaubt“):
    * `.keineEigenstaendigeArt3Abs2Erlaubnis`: Enge Lesart — Art. 9 Abs. 2 eröffnet den
      Verfahrenskanal, suspendiert aber Geheimhaltungspflichten nicht eigenständig; außerhalb
      von Art. 21 Abs. 7 UAbs. 2 RL (EU) 2019/1937 greifen allein die Ausnahmen des Art. 5
      Buchst. a–d RL (EU) 2016/943.
    * `.art9Abs2AlsUnionsrechtlicheErlaubnis`: Weite Lesart — Art. 9 Abs. 2 i. V. m. Art. 32
      Abs. 2 erlaubt die vertrauliche Übermittlung an die Kommission unionsrechtlich i. S. d.
      Art. 3 Abs. 2 RL (EU) 2016/943 (ab 13. 12. 2024).
    * `.ungeklaertOffen`: Ehrliche Abbildung der ungeklärten Auslegungsfrage (`none` → `.offen`). -/
inductive LesartArt9Abs2Erlaubnis where
  | keineEigenstaendigeArt3Abs2Erlaubnis
  | art9Abs2AlsUnionsrechtlicheErlaubnis
  | ungeklaertOffen
deriving DecidableEq, Repr

/-- Vollständiger Sachverhalt für die Geschäftsgeheimnis-Brücke ohne fest verdrahtete
    Tatsachen- oder Rechtsfallen (`rechtswidrigErworben`, `verstossNutzungsbeschraenkung`,
    `zustimmungInhaber` und sämtliche Art.-5-Ausnahmen Buchst. a–d sind frei belegbar). -/
structure GeschaeftsgeheimnisZwangsarbeitLage where
  stichtag : DatumZahl
  kontext : OffenlegungsKontextArt32
  /-- Lesart zur Frage, ob Art. 9 Abs. 2 selbst eine Art.-3-Abs.-2-Erlaubnis darstellt
      (relevant für `.portalUebermittlungAusserhalbRL2019_1937`). -/
  lesartArt9Abs2 : LesartArt9Abs2Erlaubnis := .ungeklaertOffen
  /-- Zustimmung des Geschäftsgeheimnisinhabers (Art. 4 Abs. 3 RL (EU) 2016/943). -/
  zustimmungInhaber : Bool := false
  /-- Art. 4 Abs. 3 Buchst. a: Wurde das Geschäftsgeheimnis auf rechtswidrige Weise erworben? -/
  rechtswidrigErworben : Ergebnis := .offen
  /-- Art. 4 Abs. 3 Buchst. b: Verstoß gegen Vertraulichkeitsvereinbarung/Geheimhaltungspflicht? -/
  verstossGeheimhaltungspflicht : Option Bool := none
  /-- Art. 4 Abs. 3 Buchst. c: Verstoß gegen vertragliche oder sonstige Nutzungsbeschränkung? -/
  verstossNutzungsbeschraenkung : Option Bool := none
  /-- Für `.portalUebermittlungImSchutzbereichRL2019_1937`: Haftungslage nach Art. 21 Abs. 2 & 7
      RL (EU) 2019/1937 (Live-Übergang in Art. 3 Abs. 2 RL (EU) 2016/943). -/
  haftungsLageArt21RL2019 : Option EuLawLean.Hinweisgeber.HaftungsLageArt21 := none
  /-- Vollständige Prüfung aller vier Ausnahmetatbestände des Art. 5 Buchst. a–d RL (EU) 2016/943
      (a: Meinungs- und Medienfreiheit, b: Whistleblowing, c: Arbeitnehmervertreter, d: legitimes Interesse). -/
  ausnahmeArt5 : EuLawLean.Geschaeftsgeheimnisse.AusnahmePruefungArt5
deriving DecidableEq, Repr

/-- **Brücke 3 (Live-Aufruf `nutzungOderOffenlegungRechtswidrigArt4Abs3`,
    `antragMussAbgelehntWerdenArt5` und `geschaeftsgeheimnisRechtmaessigViaArt3Abs2RL2016_943`):**
    Prüft, ob die Offenlegung eines Lieferketten-Geschäftsgeheimnisses im Rahmen der
    VO (EU) 2024/3015 nach Art. 3 Abs. 2, Art. 4 Abs. 3 und Art. 5 Buchst. a–d RL (EU) 2016/943
    rechtswidrig und durchsetzbar (`.ja`), rechtmäßig bzw. durch Art. 5 geschützt (`.nein`) oder
    ungeklärt (`.offen`) ist. -/
def offenlegungGeschaeftsgeheimnisRechtswidrig (l : GeschaeftsgeheimnisZwangsarbeitLage) :
    Ergebnis :=
  let gesetzlichErlaubt : Option Bool :=
    match l.kontext with
    | .behoerdlicheAuskunftspflichtArt17_18_27 =>
      if giltAmStichtag .art3_verbotUndDurchsetzung l.stichtag then some true else some false
    | .portalUebermittlungImSchutzbereichRL2019_1937 =>
      let imBereichArt2 : Bool :=
        EuLawLean.Hinweisgeber.anhangStellungAmDatum .zwangsarbeit_2024_3015 l.stichtag ==
          .teilIAusserhalbIB
      match l.haftungsLageArt21RL2019 with
      | none => if imBereichArt2 then none else some false
      | some h21 =>
        ergebnisZuOption
          (EuLawLean.Hinweisgeber.geschaeftsgeheimnisRechtmaessigViaArt3Abs2RL2016_943
            imBereichArt2 h21)
    | .portalUebermittlungAusserhalbRL2019_1937 =>
      match l.lesartArt9Abs2 with
      | .keineEigenstaendigeArt3Abs2Erlaubnis => some false
      | .art9Abs2AlsUnionsrechtlicheErlaubnis =>
        if giltAmStichtag .art9Abs2_uebermittlungUndDvo l.stichtag then some true else some false
      | .ungeklaertOffen =>
        if giltAmStichtag .art9Abs2_uebermittlungUndDvo l.stichtag then none else some false
  let lage4Abs3 : EuLawLean.Geschaeftsgeheimnisse.NutzungOffenlegungArt4Abs3Lage := {
    zustimmungInhaber := l.zustimmungInhaber
    gesetzlichErlaubtArt3Abs2 := gesetzlichErlaubt
    rechtswidrigErworben := l.rechtswidrigErworben
    verstossGeheimhaltungspflicht := l.verstossGeheimhaltungspflicht
    verstossNutzungsbeschraenkung := l.verstossNutzungsbeschraenkung
  }
  let grundRechtswidrig :=
    EuLawLean.Geschaeftsgeheimnisse.nutzungOderOffenlegungRechtswidrigArt4Abs3 lage4Abs3
  let ausnahmeArt5 :=
    EuLawLean.Geschaeftsgeheimnisse.antragMussAbgelehntWerdenArt5 l.ausnahmeArt5
  ergebnisUnd grundRechtswidrig (ergebnisNicht ausnahmeArt5)

/-- **Art. 32 Abs. 3 VO (EU) 2024/3015:** Ist eine zusammengefasste Bekanntgabe allgemeiner
    Informationen durch die Kommission zulässig? Nur wenn kein Rückschluss auf die Identität des
    Bereitstellers möglich ist und dem berechtigten Geheimhaltungsinteresse Rechnung getragen wird. -/
def kommissionZusammenfassungZulaessigArt32Abs3
    (rueckschlussAufBereitstellerMoeglich : Option Bool)
    (berechtigtesGeheimhaltungsinteresseGewahrt : Option Bool) : Ergebnis :=
  ergebnisUnd (ergebnisNicht (vonOption rueckschlussAufBereitstellerMoeglich))
    (vonOption berechtigtesGeheimhaltungsinteresseGewahrt)

/-- **Theorem (Geschäftsgeheimnisse × Zwangsarbeits-VO: vollständige Wirkung von Art. 5 Buchst. a–d,
    Art. 21 Abs. 7 UAbs. 2 RL (EU) 2019/1937, Art. 9 Abs. 2-Lesart und rechtswidrigem Erwerb):**
    1. Ab `14. 12. 2027` schützt sowohl die gesetzliche Auskunftspflicht (Art. 17/18/27) als auch
       Art. 21 Abs. 7 UAbs. 2 RL (EU) 2019/1937 motivunabhängig (`.nein`).
    2. Außerhalb der RL (EU) 2019/1937 greifen neben Art. 5 Buchst. b (Whistleblowing mit
       Gemeinwohlabsicht) vollwertig **Art. 5 Buchst. a** (Meinungs- und Medienfreiheit, z. B.
       Journalisten/NGOs → `.nein`) und **Art. 5 Buchst. d** (anerkanntes legitimes Interesse →
       `.nein`).
    3. Greift keine Art.-5-Ausnahme (z. B. Wettbewerber ohne Gemeinwohlabsicht), hängt das Ergebnis
       offen von der Lesart zu Art. 9 Abs. 2 ab: `.art9Abs2AlsUnionsrechtlicheErlaubnis` → `.nein`,
       `.ungeklaertOffen` → `.offen`, `.keineEigenstaendigeArt3Abs2Erlaubnis` → `.ja`.
    4. Auch rechtswidriger Erwerb (`rechtswidrigErworben = .ja`) ohne Geheimhaltungspflichtverstoß
       wird vollständig abgebildet (keine fest verdrahtete `.nein`-Falle). -/
theorem geschaeftsgeheimnis_zwangsarbeit_art5_und_art9_lesarten :
    let keineAusnahme : EuLawLean.Geschaeftsgeheimnisse.AusnahmePruefungArt5 := {
      meinungsUndMedienfreiheit := some false
      whistleblowingFehlverhaltenOderIllegal := some true
      whistleblowingAbsichtOeffentlichesInteresse := some false
      arbeitnehmerAnVertreterRechtmaessig := some false
      arbeitnehmerOffenlegungErforderlich := some false
      anerkanntesLegitimesInteresse := some false
    }
    let h21Erfuellt : EuLawLean.Hinweisgeber.HaftungsLageArt21 := {
      schutzVoraussetzungenErfuellt := .ja
      keineArt3Abs2Abs3Sperre := .ja
      hinreichenderGrundNotwendigkeit := some true
      beschaffungEigenstaendigeStraftat := some false
    }
    let basisExtern : GeschaeftsgeheimnisZwangsarbeitLage := {
      stichtag := 20271214
      kontext := .portalUebermittlungAusserhalbRL2019_1937
      lesartArt9Abs2 := .keineEigenstaendigeArt3Abs2Erlaubnis
      zustimmungInhaber := false
      rechtswidrigErworben := .nein
      verstossGeheimhaltungspflicht := some true
      verstossNutzungsbeschraenkung := some false
      ausnahmeArt5 := keineAusnahme
    }
    -- 1. Behördenauskunft Art. 17/18/27 & Hinweisgeber Art. 21 Abs. 7 UAbs. 2 (motivunabhängig):
    offenlegungGeschaeftsgeheimnisRechtswidrig
      { basisExtern with kontext := .behoerdlicheAuskunftspflichtArt17_18_27 } = .nein ∧
    offenlegungGeschaeftsgeheimnisRechtswidrig
      { basisExtern with
          kontext := .portalUebermittlungImSchutzbereichRL2019_1937
          haftungsLageArt21RL2019 := some h21Erfuellt } = .nein ∧
    -- 2. Art. 5 Buchst. a (Journalist/NGO), Buchst. b (mit Absicht), Buchst. d (legitimes Interesse):
    offenlegungGeschaeftsgeheimnisRechtswidrig
      { basisExtern with ausnahmeArt5 := { keineAusnahme with meinungsUndMedienfreiheit := some true } } = .nein ∧
    offenlegungGeschaeftsgeheimnisRechtswidrig
      { basisExtern with ausnahmeArt5 := { keineAusnahme with whistleblowingAbsichtOeffentlichesInteresse := some true } } = .nein ∧
    offenlegungGeschaeftsgeheimnisRechtswidrig
      { basisExtern with ausnahmeArt5 := { keineAusnahme with anerkanntesLegitimesInteresse := some true } } = .nein ∧
    -- 3. Art. 9 Abs. 2-Lesart bei Wettbewerber ohne Art.-5-Ausnahme:
    offenlegungGeschaeftsgeheimnisRechtswidrig
      { basisExtern with lesartArt9Abs2 := .art9Abs2AlsUnionsrechtlicheErlaubnis } = .nein ∧
    offenlegungGeschaeftsgeheimnisRechtswidrig
      { basisExtern with lesartArt9Abs2 := .ungeklaertOffen } = .offen ∧
    offenlegungGeschaeftsgeheimnisRechtswidrig basisExtern = .ja ∧
    -- 4. Rechtswidriger Erwerb (Art. 4 Abs. 3 Buchst. a) ohne Geheimhaltungspflichtverstoß:
    offenlegungGeschaeftsgeheimnisRechtswidrig
      { basisExtern with
          rechtswidrigErworben := .ja
          verstossGeheimhaltungspflicht := some false } = .ja := by
  decide

/-- **Theorem (Kleene-Monotonie von `offenlegungGeschaeftsgeheimnisRechtswidrig`):** -/
theorem offenlegungGeschaeftsgeheimnisRechtswidrig_mono
    (l₁ l₂ : GeschaeftsgeheimnisZwangsarbeitLage)
    (hSt : l₁.stichtag = l₂.stichtag)
    (hKon : l₁.kontext = l₂.kontext)
    (hLes : l₁.lesartArt9Abs2 = l₂.lesartArt9Abs2)
    (hZust : l₁.zustimmungInhaber = l₂.zustimmungInhaber)
    (hH21 : l₁.haftungsLageArt21RL2019 = l₂.haftungsLageArt21RL2019)
    (hErw : ergebnisInfoLeq l₁.rechtswidrigErworben l₂.rechtswidrigErworben)
    (hGeh : optInfoLeq l₁.verstossGeheimhaltungspflicht l₂.verstossGeheimhaltungspflicht)
    (hNut : optInfoLeq l₁.verstossNutzungsbeschraenkung l₂.verstossNutzungsbeschraenkung)
    (h5a : optInfoLeq l₁.ausnahmeArt5.meinungsUndMedienfreiheit l₂.ausnahmeArt5.meinungsUndMedienfreiheit)
    (h5b1 : optInfoLeq l₁.ausnahmeArt5.whistleblowingFehlverhaltenOderIllegal
      l₂.ausnahmeArt5.whistleblowingFehlverhaltenOderIllegal)
    (h5b2 : optInfoLeq l₁.ausnahmeArt5.whistleblowingAbsichtOeffentlichesInteresse
      l₂.ausnahmeArt5.whistleblowingAbsichtOeffentlichesInteresse)
    (h5c1 : optInfoLeq l₁.ausnahmeArt5.arbeitnehmerAnVertreterRechtmaessig
      l₂.ausnahmeArt5.arbeitnehmerAnVertreterRechtmaessig)
    (h5c2 : optInfoLeq l₁.ausnahmeArt5.arbeitnehmerOffenlegungErforderlich
      l₂.ausnahmeArt5.arbeitnehmerOffenlegungErforderlich)
    (h5d : optInfoLeq l₁.ausnahmeArt5.anerkanntesLegitimesInteresse
      l₂.ausnahmeArt5.anerkanntesLegitimesInteresse) :
    ergebnisInfoLeq (offenlegungGeschaeftsgeheimnisRechtswidrig l₁)
      (offenlegungGeschaeftsgeheimnisRechtswidrig l₂) := by
  have hUndMono : ∀ {a₁ a₂ b₁ b₂ : Ergebnis}, ergebnisInfoLeq a₁ a₂ → ergebnisInfoLeq b₁ b₂ →
      ergebnisInfoLeq (EuLawLean.Geschaeftsgeheimnisse.undErgebnis a₁ b₁)
        (EuLawLean.Geschaeftsgeheimnisse.undErgebnis a₂ b₂) := by
    intro a₁ a₂ b₁ b₂ ha hb
    cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;>
      simp_all [ergebnisInfoLeq, EuLawLean.Geschaeftsgeheimnisse.undErgebnis]
  have hOderMono : ∀ {a₁ a₂ b₁ b₂ : Ergebnis}, ergebnisInfoLeq a₁ a₂ → ergebnisInfoLeq b₁ b₂ →
      ergebnisInfoLeq (EuLawLean.Geschaeftsgeheimnisse.oderErgebnis a₁ b₁)
        (EuLawLean.Geschaeftsgeheimnisse.oderErgebnis a₂ b₂) := by
    intro a₁ a₂ b₁ b₂ ha hb
    cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;>
      simp_all [ergebnisInfoLeq, EuLawLean.Geschaeftsgeheimnisse.oderErgebnis]
  have hOptMono : ∀ {x y : Option Bool}, optInfoLeq x y →
      ergebnisInfoLeq (EuLawLean.Geschaeftsgeheimnisse.optionZuErgebnis x)
        (EuLawLean.Geschaeftsgeheimnisse.optionZuErgebnis y) := by
    intro x y hxy
    rcases x with _ | (_ | _) <;> rcases y with _ | (_ | _) <;>
      simp_all [optInfoLeq, ergebnisInfoLeq, EuLawLean.Geschaeftsgeheimnisse.optionZuErgebnis]
  have hAus5 : ergebnisInfoLeq
      (EuLawLean.Geschaeftsgeheimnisse.antragMussAbgelehntWerdenArt5 l₁.ausnahmeArt5)
      (EuLawLean.Geschaeftsgeheimnisse.antragMussAbgelehntWerdenArt5 l₂.ausnahmeArt5) := by
    unfold EuLawLean.Geschaeftsgeheimnisse.antragMussAbgelehntWerdenArt5
      EuLawLean.Geschaeftsgeheimnisse.ausnahmeWhistleblowingArt5b
      EuLawLean.Geschaeftsgeheimnisse.ausnahmeArbeitnehmerVertreterArt5c
    exact hOderMono (hOptMono h5a)
      (hOderMono (hUndMono (hOptMono h5b1) (hOptMono h5b2))
        (hOderMono (hUndMono (hOptMono h5c1) (hOptMono h5c2)) (hOptMono h5d)))
  have hTat : ergebnisInfoLeq
      (EuLawLean.Geschaeftsgeheimnisse.oderErgebnis l₁.rechtswidrigErworben
        (EuLawLean.Geschaeftsgeheimnisse.oderErgebnis
          (EuLawLean.Geschaeftsgeheimnisse.optionZuErgebnis l₁.verstossGeheimhaltungspflicht)
          (EuLawLean.Geschaeftsgeheimnisse.optionZuErgebnis l₁.verstossNutzungsbeschraenkung)))
      (EuLawLean.Geschaeftsgeheimnisse.oderErgebnis l₂.rechtswidrigErworben
        (EuLawLean.Geschaeftsgeheimnisse.oderErgebnis
          (EuLawLean.Geschaeftsgeheimnisse.optionZuErgebnis l₂.verstossGeheimhaltungspflicht)
          (EuLawLean.Geschaeftsgeheimnisse.optionZuErgebnis l₂.verstossNutzungsbeschraenkung))) :=
    hOderMono hErw (hOderMono (hOptMono hGeh) (hOptMono hNut))
  have hArt4Abs3Mono : ∀ (zust : Bool) (ges : Option Bool) (t₁ t₂ : Ergebnis),
      ergebnisInfoLeq t₁ t₂ →
      ergebnisInfoLeq
        (if zust then .nein else match ges with
          | some true => .nein
          | some false => t₁
          | none => match t₁ with | .nein => .nein | _ => .offen)
        (if zust then .nein else match ges with
          | some true => .nein
          | some false => t₂
          | none => match t₂ with | .nein => .nein | _ => .offen) := by
    intro zust ges t₁ t₂ ht
    cases zust
    · simp only [Bool.false_eq_true, ↓reduceIte]
      rcases ges with _ | (_ | _)
      · cases t₁ <;> cases t₂ <;> simp_all [ergebnisInfoLeq]
      · exact ht
      · trivial
    · trivial
  unfold offenlegungGeschaeftsgeheimnisRechtswidrig
  apply ergebnisUnd_mono _ (ergebnisNicht_mono hAus5)
  unfold EuLawLean.Geschaeftsgeheimnisse.nutzungOderOffenlegungRechtswidrigArt4Abs3
  dsimp only
  rw [← hSt, ← hKon, ← hLes, ← hZust, ← hH21]
  exact hArt4Abs3Mono _ _ _ _ hTat

/-! ## Brücke 4: Zwangsarbeits-VO × Produktsicherheits-VO (GPSR, VO (EU) 2023/988) -/

/-- Ergebnis der GPSR-Art.-37-Prüfung mit sauberer Trennung zwischen Nichtanwendbarkeit
    (kein GPSR-Sicherheitsrückruf einschlägig) und inhaltlicher Konformitätsprüfung (`.ja`/`.nein`/`.offen`). -/
inductive GpsrAbhilfePruefung where
  /-- Kein GPSR-Sicherheitsrückruf einschlägig (z. B. sicheres, aber in Zwangsarbeit hergestelltes
      Produkt) — Art. 37 GPSR ist nicht anwendbar (kein Verstoß!). -/
  | nichtAnwendbar
  /-- Einschlägiger GPSR-Rückruf: Ergebnis von `EuLawLean.GPSR.abhilfeAngebotKonformArt37`. -/
  | ergebnis (e : Ergebnis)
deriving DecidableEq, Repr

/-- Ergebnis des Vergleichs nach Übergabe an einen EU-Verbraucher (Art. 1 Abs. 2 VO (EU) 2024/3015
    vs. Art. 35–37 GPSR).
    Hinweis: VO (EU) 2024/3015 enthält kein eigenes Verbraucher-Abhilferecht (eventuelle
    Gewährleistungsrechte richten sich nach RL (EU) 2019/771 Art. 7 und nationalem Kaufrecht);
    systematisches Vorbild der 4-Arbeitstage-Zollfrist in Art. 29 Abs. 1 Buchst. a VO 2024/3015 ist
    Art. 27 Abs. 1 Buchst. a VO (EU) 2019/1020 (nicht Art. 26 GPSR). -/
structure GpsrEndnutzerBrueckeErgebnis where
  /-- Darf das Produkt noch nach Art. 20 Abs. 4 Buchst. b VO (EU) 2024/3015 zurückgenommen werden?
      (Bei bereits erfolgter Übergabe an den Endnutzer stets `.nein` nach Art. 1 Abs. 2!) -/
  zwangsarbeitRuecknahmeZulaessig : Ergebnis
  /-- Bewertung eines Verbraucher-Abhilfeangebots nach Art. 37 GPSR (`.nichtAnwendbar`, wenn kein
      GPSR-Sicherheitsrückruf erforderlich ist, sonst `.ergebnis`). -/
  gpsrAbhilfePruefung : GpsrAbhilfePruefung
deriving DecidableEq, Repr

/-- **Brücke 4 (Live-Aufruf `EuLawLean.GPSR.abhilfeAngebotKonformArt37`):**
    Vergleicht die Rechtslage nach Lieferung eines Produkts an einen EU-Verbraucher:
    * Rein zwangsarbeitsbelastetes, aber sicheres Produkt (`gpsrSicherheitsRueckrufErforderlich = false`):
      Art. 1 Abs. 2 sperrt die Rücknahme (`.nein`), Art. 37 GPSR ist `.nichtAnwendbar`.
    * Zugleich unsicheres Produkt (`gpsrSicherheitsRueckrufErforderlich = true`): Art. 37 GPSR
      greift ein und erzwingt mindestens zwei kostenfreie Verbraucherabhilfen. -/
def pruefeGpsrEndnutzerBruecke (bereitsBeimVerbraucher : Option Bool)
    (gpsrSicherheitsRueckrufErforderlich : Bool)
    (gpsrAngebot : EuLawLean.GPSR.RueckrufAbhilfeAngebotArt37) : GpsrEndnutzerBrueckeErgebnis :=
  { zwangsarbeitRuecknahmeZulaessig := ruecknahmeZulaessigArt1Abs2 .verbraucher bereitsBeimVerbraucher
    gpsrAbhilfePruefung :=
      if gpsrSicherheitsRueckrufErforderlich then
        .ergebnis (EuLawLean.GPSR.abhilfeAngebotKonformArt37 gpsrAngebot)
      else .nichtAnwendbar }

/-- **Theorem (Bruch zwischen Art. 1 Abs. 2 VO (EU) 2024/3015 und Art. 37 GPSR beim Endnutzer):**
    1. Hat ein Produkt den Verbraucher bereits erreicht (`some true`), sperrt Art. 1 Abs. 2
       VO (EU) 2024/3015 die Rücknahme (`.nein`).
    2. Ist dasselbe Produkt zugleich unsicher, setzt Art. 37 GPSR das 2-aus-3-Abhilfeangebot
       durch (`.ergebnis .ja`); ist es sicher, greift Art. 37 GPSR nicht (`.nichtAnwendbar`).
    3. Hat das Produkt den Verbraucher noch nicht erreicht (`some false`), ist die Rücknahme nach
       Art. 1 Abs. 2 zulässig (`.ja`). -/
theorem gpsr_zwangsarbeit_endnutzerbruch :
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
    let unsicher := pruefeGpsrEndnutzerBruecke (some true) true angebot2von3
    let sicher := pruefeGpsrEndnutzerBruecke (some true) false angebot2von3
    let vorUebergabe := pruefeGpsrEndnutzerBruecke (some false) false angebot2von3
    unsicher.zwangsarbeitRuecknahmeZulaessig = .nein ∧
    unsicher.gpsrAbhilfePruefung = .ergebnis .ja ∧
    sicher.zwangsarbeitRuecknahmeZulaessig = .nein ∧
    sicher.gpsrAbhilfePruefung = .nichtAnwendbar ∧
    vorUebergabe.zwangsarbeitRuecknahmeZulaessig = .ja := by
  decide

/-! ## Brücke 5: Zwangsarbeits-VO × DSA (VO (EU) 2022/2065) & Verbandsklagen-RL (RL (EU) 2020/1828) -/

/-- Sachverhalt zur Kopplung von Zwangsarbeits-VO (Art. 3, Art. 4, ErwG 23, Stichtag `14. 12. 2027`)
    und DSA-Marktplatzpflichten (Art. 16, Art. 30, Art. 32 DSA). -/
structure DsaZwangsarbeitLage where
  lesart15 : EuLawLean.DSA.Lesart15
  anbieter : EuLawLean.DSA.Anbieter
  /-- Sachverhalt des mutmaßlichen Verstoßes gegen Art. 3 i. V. m. Art. 4 VO (EU) 2024/3015
      (einschl. Stichtag und Fernabsatz-Ausrichtung auf einen Mitgliedstaat). -/
  verbotLage : VerbotLageArt3
  /-- Art. 32 Abs. 1 DSA: Hat der Online-Marktplatz Kenntnis erlangt, dass ein illegales Produkt
      (hier: unter Verstoß gegen Art. 3 VO 2024/3015) über seine Dienste angeboten wurde? -/
  marktplatzHatKenntnisArt32 : Option Bool := none
deriving Repr

/-- Ergebnis der DSA-Marktplatzprüfung im Zusammenhang mit Produkten aus Zwangsarbeit. -/
structure DsaZwangsarbeitPflichtenErgebnis where
  /-- Qualifiziert das Angebot nach Art. 3/4 VO 2024/3015 i. V. m. ErwG 23 am Stichtag als
      rechtswidriger Inhalt i. S. d. Art. 3 Buchst. h DSA? -/
  rechtswidrigerInhaltErwg23 : Ergebnis
  /-- Art. 16 DSA: Melde- und Abhilfepflicht konkret für diese Zwangsarbeits-Listung aktiv
      (erfordert DSA-Geltung UND Rechtswidrigkeit nach Art. 3/4 VO 2024/3015)? -/
  meldeverfahrenArt16Aktiv : Ergebnis
  /-- Art. 30 DSA: Allgemeine Marktplatz-Nachverfolgbarkeitspflicht für Unternehmer (flankierend). -/
  nachverfolgbarkeitArt30Gilt : Ergebnis
  /-- Art. 32 DSA: Konkrete Verbraucherinformationspflicht ausgelöst (erfordert DSA-Geltung für
      Art. 32 UND rechtswidriges Produkt nach Art. 3/4 UND Kenntnis des Marktplatzes)? -/
  verbraucherinformationArt32Ausgeloest : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 5a (Live-Aufruf `EuLawLean.DSA.gilt` & `verbotArt3Verletzt`):**
    Bindet gemäß ErwG 23, Art. 20 Abs. 4 Buchst. b und Art. 23 Abs. 1 Buchst. d VO (EU) 2024/3015
    die DSA-Pflichten des Online-Marktplatzes an die materielle Rechtswidrigkeit des Produkts nach
    Art. 3/4 (einschl. Stichtag `14. 12. 2027` und Fernabsatz-Ausrichtung) sowie bei Art. 32 DSA
    zusätzlich an den gesetzlichen Kenntnis-Auslöser des Marktplatzes. -/
def dsaMarktplatzPflichtenBeiZwangsarbeit (l : DsaZwangsarbeitLage) :
    DsaZwangsarbeitPflichtenErgebnis :=
  let rechtswidrig := verbotArt3Verletzt l.verbotLage
  let gilt16 := EuLawLean.DSA.gilt l.lesart15 l.anbieter .meldeverfahren
  let gilt30 := EuLawLean.DSA.gilt l.lesart15 l.anbieter .nachverfolgbarkeit
  let gilt32 := EuLawLean.DSA.gilt l.lesart15 l.anbieter .verbraucherinformation
  { rechtswidrigerInhaltErwg23 := rechtswidrig
    meldeverfahrenArt16Aktiv := ergebnisUnd gilt16 rechtswidrig
    nachverfolgbarkeitArt30Gilt := gilt30
    verbraucherinformationArt32Ausgeloest :=
      ergebnisUnd gilt32 (ergebnisUnd rechtswidrig (vonOption l.marktplatzHatKenntnisArt32)) }

/-- **Theorem (DSA × Zwangsarbeits-VO: Stichtagsbindung `14. 12. 2027`, Fernabsatz-Ausrichtung
    und Kenntnisauslöser nach Art. 32 DSA):**
    1. Vor dem `14. 12. 2027` (`20271213`) liegt noch kein Art.-3-Verstoß vor → Art. 16 und Art. 32
       DSA werden nicht für Zwangsarbeit ausgelöst (`.nein`).
    2. Ab dem `14. 12. 2027` löst eine auf EU-Endnutzer ausgerichtete Zwangsarbeits-Listung auf
       einem nicht-kleinen Marktplatz das Meldeverfahren (Art. 16 → `.ja`) aus; Art. 32 DSA greift
       aber erst bei Kenntnis (`some true` → `.ja`, `some false` → `.nein`, `none` → `.offen`).
    3. Fehlt die EU-Ausrichtung nach Art. 4 VO 2024/3015 (`some false`), werden Art. 16 und Art. 32
       nicht ausgelöst (`.nein`). -/
theorem dsa_marktplatz_zwangsarbeit_stichtag_und_kenntnis :
    let fernabsatzAktiv : VerbotLageArt3 := {
      beispielVerstossKmuMitSorgfalt with
        handlung := .fernabsatzAngebot
        fernabsatzAufMitgliedstaatAusgerichtet := some true
    }
    let basis : DsaZwangsarbeitLage := {
      lesart15 := .wortlaut
      anbieter := EuLawLean.DSA.marktplatz
      verbotLage := fernabsatzAktiv
      marktplatzHatKenntnisArt32 := some true
    }
    let vorStichtag := dsaMarktplatzPflichtenBeiZwangsarbeit
      { basis with verbotLage := { fernabsatzAktiv with stichtag := 20271213 } }
    let mitKenntnis := dsaMarktplatzPflichtenBeiZwangsarbeit basis
    let ohneKenntnis := dsaMarktplatzPflichtenBeiZwangsarbeit
      { basis with marktplatzHatKenntnisArt32 := some false }
    let kenntnisOffen := dsaMarktplatzPflichtenBeiZwangsarbeit
      { basis with marktplatzHatKenntnisArt32 := none }
    let nichtAufEuAusgerichtet := dsaMarktplatzPflichtenBeiZwangsarbeit
      { basis with verbotLage := { fernabsatzAktiv with fernabsatzAufMitgliedstaatAusgerichtet := some false } }
    vorStichtag.meldeverfahrenArt16Aktiv = .nein ∧
    vorStichtag.verbraucherinformationArt32Ausgeloest = .nein ∧
    mitKenntnis.meldeverfahrenArt16Aktiv = .ja ∧
    mitKenntnis.nachverfolgbarkeitArt30Gilt = .ja ∧
    mitKenntnis.verbraucherinformationArt32Ausgeloest = .ja ∧
    ohneKenntnis.meldeverfahrenArt16Aktiv = .ja ∧
    ohneKenntnis.verbraucherinformationArt32Ausgeloest = .nein ∧
    kenntnisOffen.verbraucherinformationArt32Ausgeloest = .offen ∧
    nichtAufEuAusgerichtet.meldeverfahrenArt16Aktiv = .nein ∧
    nichtAufEuAusgerichtet.verbraucherinformationArt32Ausgeloest = .nein := by
  decide

/-- Anspruchsgrundlage für eine Verbandsklage nach RL (EU) 2020/1828 im Zusammenhang mit Produkten
    aus Zwangsarbeit. -/
inductive VerbandsklageRouteZwangsarbeit where
  /-- Unmittelbare Berufung auf einen Verstoß gegen Art. 3 VO (EU) 2024/3015 (steht NICHT in
      Anhang I der RL (EU) 2020/1828!). -/
  | direktArt3ZwangsarbeitsVO
  /-- Mittelbare Berufung auf eine irreführende Geschäftspraktik nach UGP-RL 2005/29/EG (z. B.
      falsche Werbung „garantiert frei von Zwangsarbeit“; steht in Anhang I Nr. 14!). -/
  | mittelbarUgpIrrefuehrung
  /-- Flankierende Berufung auf Verstöße eines Online-Marktplatzes gegen DSA-Pflichten (Art. 16,
      30, 32 DSA i. V. m. ErwG 23 VO 2024/3015; DSA steht in Anhang I Nr. 68!). -/
  | mittelbarDsaMarktplatzPflichtverstoss
deriving DecidableEq, Repr

/-- **Brücke 5b (Live-Aufruf `EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2` &
    `vonAnhangIErfasst`):**
    Prüft, ob eine qualifizierte Einrichtung eine unionsrechtliche Verbandsklage nach RL (EU)
    2020/1828 erheben kann:
    * Direkt auf Art. 3 VO (EU) 2024/3015 gestützt → `.nein` (nicht in Anhang I RL (EU) 2020/1828!).
    * Mittelbar über UGP-RL 2005/29/EG (Anhang I Nr. 14) bei Verbrauchertäuschung → eröffnet.
    * Flankierend über **DSA** (Anhang I Nr. 68, `.dsa_2022_2065`) bei Marktplatzpflichtverstößen
      im Zusammenhang mit illegalen Zwangsarbeits-Listungen → ebenfalls eröffnet! -/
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
    | .mittelbarDsaMarktplatzPflichtverstoss =>
      EuLawLean.Verbandsklagen.vonAnhangIErfasst stichtag .dsa_2022_2065
  EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2 {
    verstossDurchUnternehmer := verstossDurchUnternehmer
    normInAnhangI := inAnhangI
    kollektivinteressenVerbraucherBetroffenOderBedroht := kollektivinteressenVerbraucherBetroffen
    zeitstatus := .fortdauernd
    nationaleAusdehnungErwG18 := false
  }

/-- **Theorem (Anhang-I-Ausschluss der Zwangsarbeits-VO vs. flankierende UGP- und DSA-Wege):**
    1. Eine direkt auf Art. 3 VO (EU) 2024/3015 gestützte Verbandsklage fällt unionsrechtlich
       stets aus dem Anwendungsbereich der RL (EU) 2020/1828 heraus (`.nein`).
    2. Sowohl irreführende „zwangsarbeitsfrei“-Werbung über **UGP-RL (Anhang I Nr. 14)** als auch
       DSA-Marktplatzpflichtverstöße über **DSA (Anhang I Nr. 68)** eröffnen den Verbandsklageweg
       (`.ja`); bleiben Unternehmer- oder Kollektivinteressen-Merkmale ungeklärt, lautet das
       Ergebnis ehrlich `.offen`. -/
theorem verbandsklage_direkt_gesperrt_ugp_und_dsa_eroeffnet :
    verbandsklageZulaessigBeiZwangsarbeit 20271214 .direktArt3ZwangsarbeitsVO
      (some true) (some true) = .nein ∧
    verbandsklageZulaessigBeiZwangsarbeit 20271214 .mittelbarUgpIrrefuehrung
      (some true) (some true) = .ja ∧
    verbandsklageZulaessigBeiZwangsarbeit 20271214 .mittelbarDsaMarktplatzPflichtverstoss
      (some true) (some true) = .ja ∧
    verbandsklageZulaessigBeiZwangsarbeit 20271214 .mittelbarDsaMarktplatzPflichtverstoss
      (some true) none = .offen := by
  decide

/-- **Theorem (Kleene-Monotonie von `verbandsklageZulaessigBeiZwangsarbeit`):** -/
theorem verbandsklageZulaessigBeiZwangsarbeit_mono
    (stichtag : DatumZahl) (route : VerbandsklageRouteZwangsarbeit)
    {u₁ u₂ k₁ k₂ : Option Bool} (hu : optInfoLeq u₁ u₂) (hk : optInfoLeq k₁ k₂) :
    ergebnisInfoLeq (verbandsklageZulaessigBeiZwangsarbeit stichtag route u₁ k₁)
      (verbandsklageZulaessigBeiZwangsarbeit stichtag route u₂ k₂) := by
  unfold verbandsklageZulaessigBeiZwangsarbeit
    EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2
  dsimp only
  generalize hAnh : (match route with
    | .direktArt3ZwangsarbeitsVO => false
    | .mittelbarUgpIrrefuehrung => EuLawLean.Verbandsklagen.vonAnhangIErfasst stichtag .ugp_2005_29
    | .mittelbarDsaMarktplatzPflichtverstoss =>
        EuLawLean.Verbandsklagen.vonAnhangIErfasst stichtag .dsa_2022_2065) = anh
  cases anh
  · rcases u₁ with _ | (_ | _) <;> rcases u₂ with _ | (_ | _) <;>
      rcases k₁ with _ | (_ | _) <;> rcases k₂ with _ | (_ | _) <;>
      simp_all [optInfoLeq, ergebnisInfoLeq]
  · rcases u₁ with _ | (_ | _) <;> rcases u₂ with _ | (_ | _) <;>
      rcases k₁ with _ | (_ | _) <;> rcases k₂ with _ | (_ | _) <;>
      simp_all [optInfoLeq, ergebnisInfoLeq, EuLawLean.Verbandsklagen.ergebnisUnd,
        EuLawLean.Verbandsklagen.optionBoolZuErgebnis]

/-! ## Brücke 6: Zwangsarbeits-VO × CSDDD (RL (EU) 2024/1760 i. d. F. Omnibus I RL (EU) 2026/470) -/

/-- Sachverhalt zur Live-Prüfung zwischen VO (EU) 2024/3015 (Art. 1 Abs. 3, Art. 3, Art. 17 Abs. 1
    Buchst. a & Abs. 5) und CSDDD (`EuLawLean.CSDDD.*` in geltender Omnibus-I-Fassung
    `02024L1760-20260318`). -/
structure CsdddZwangsarbeitLage where
  /-- Gemeinsamer Prüfungsstichtag im Format `JJJJMMTT`. -/
  stichtag : DatumZahl
  /-- CSDDD-Fassung (Standard: geltende konsolidierte Omnibus-I-Fassung `.omnibusI2026`). -/
  csdddFassung : EuLawLean.CSDDD.CsdddFassung := .omnibusI2026
  /-- CSDDD-Anwendungswelle nach Art. 37 Abs. 1 CSDDD. -/
  csdddWelle : EuLawLean.CSDDD.AnwendungswelleArt37 := .welle1Supergross
  /-- Unternehmensdaten für die Live-Geltungsprüfung nach Art. 2 CSDDD
      (`EuLawLean.CSDDD.faelltInGeltungsbereichArt2`). -/
  csdddGeltungsFall : EuLawLean.CSDDD.GeltungsFallArt2
  /-- Sachverhalt zur Verbotsprüfung nach Art. 3 VO (EU) 2024/3015 (`stichtag` wird aus dem
      gemeinsamen Prüfungsstichtag übernommen). -/
  verbotLage : VerbotLageArt3
  /-- Sachverhalt zur Voruntersuchung nach Art. 17 VO (EU) 2024/3015. -/
  voruntersuchungLage : VoruntersuchungLageArt17
  /-- Haben rechtlich anwendbare CSDDD-Sorgfaltspflichtmaßnahmen i. S. d. Art. 17 Abs. 1 Buchst. a
      VO (EU) 2024/3015 („geltendes“ Unionsrecht) die Gründe für den begründeten Verdacht i. S. d.
      Art. 17 Abs. 5 beseitigt? (`none` → `.offen`). Freiwillige oder nicht auf der CSDDD beruhende
      Sorgfaltspflichtmaßnahmen (Art. 17 Abs. 1 Buchst. c–d) gehören demgegenüber in
      `voruntersuchungLage.verdachtsgruendeBeseitigtArt17Abs5`. -/
  csdddSorgfaltBeseitigtVerdachtArt17Abs5 : Option Bool := none
deriving DecidableEq, Repr

/-- Ergebnis der Live-Brücke 6 zwischen VO (EU) 2024/3015 und CSDDD (`RL (EU) 2024/1760` i. d. F.
    `RL (EU) 2026/470`). -/
structure CsdddZwangsarbeitErgebnis where
  /-- Fällt das Unternehmen nach `EuLawLean.CSDDD.faelltInGeltungsbereichArt2` personell/größenmäßig
      in den Anwendungsbereich der CSDDD? -/
  csdddPersonellErfasst : Ergebnis
  /-- Ist die CSDDD am `stichtag` zeitlich bereits anwendbar (`zeitlichAnwendbarArt37`, nach
      Omnibus I erst ab `26. 7. 2029`)? -/
  csdddZeitlichAnwendbar : Bool
  /-- Unterliegt das Unternehmen am `stichtag` insgesamt der CSDDD-Sorgfaltspflicht? -/
  csdddPflichtAktiv : Ergebnis
  /-- Verstößt das Produkt am `stichtag` gegen das Verbot des Art. 3 VO (EU) 2024/3015
      (völlig unabhängig von CSDDD-Schwellenwertbefreiung oder Übergangsfrist!)? -/
  zwangsarbeitArt3Verletzt : Ergebnis
  /-- Ist nach der Voruntersuchung (Art. 17 Abs. 1 Buchst. a & Abs. 5) eine förmliche Untersuchung
      gemäß Art. 18 einzuleiten? (Bei aktiver CSDDD und nachgewiesener Verdachtsbeseitigung über
      Art. 17 Abs. 1 Buchst. a → `.nein`!) -/
  untersuchungNachArt18Einzuleiten : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 6 (Live-Aufruf `EuLawLean.CSDDD.faelltInGeltungsbereichArt2`,
    `EuLawLean.CSDDD.zeitlichAnwendbarArt37`, `verbotArt3Verletzt`, `untersuchungEinzuleitenArt18`):**
    Zeigt die Doppelstruktur aus Art. 1 Abs. 3, Art. 3 und Art. 17 Abs. 1 Buchst. a / Abs. 5:
    * **Striktes Produktverbot (Art. 3):** Eine Schwellenwertbefreiung (z. B. durch Omnibus I
      `5 000` Beschäftigte / `1,5 Mrd. EUR`) oder die CSDDD-Übergangsfrist bis `26. 7. 2029`
      entbindet **niemals** vom ab `14. 12. 2027` geltenden Art.-3-Verbot.
    * **Voruntersuchungs-Filter (Art. 17 Abs. 1 Buchst. a & Abs. 5):** Besteht eine aktive
      CSDDD-Sorgfaltspflicht und belegt der Wirtschaftsakteur damit die Beseitigung der
      Verdachtsgründe nach Art. 17 Abs. 5, sperrt dies die Einleitung einer förmlichen
      Untersuchung nach Art. 18 (`.nein`). -/
def pruefeCsdddZwangsarbeitBruecke (l : CsdddZwangsarbeitLage) : CsdddZwangsarbeitErgebnis :=
  let csdddPers :=
    EuLawLean.CSDDD.faelltInGeltungsbereichArt2 l.csdddFassung l.csdddGeltungsFall
  let csdddZeit :=
    EuLawLean.CSDDD.zeitlichAnwendbarArt37 l.csdddFassung l.csdddWelle l.stichtag
  let csdddAktiv := ergebnisUnd (vonBool csdddZeit) csdddPers
  let art3Verbot := verbotArt3Verletzt { l.verbotLage with stichtag := l.stichtag }
  let beseitigtGesamt : Ergebnis :=
    ergebnisOder (vonOption l.voruntersuchungLage.verdachtsgruendeBeseitigtArt17Abs5)
      (ergebnisUnd csdddAktiv (vonOption l.csdddSorgfaltBeseitigtVerdachtArt17Abs5))
  let untersuchung :=
    untersuchungEinzuleitenArt18
      { l.voruntersuchungLage with
          verdachtsgruendeBeseitigtArt17Abs5 := ergebnisZuOption beseitigtGesamt }
  { csdddPersonellErfasst := csdddPers
    csdddZeitlichAnwendbar := csdddZeit
    csdddPflichtAktiv := csdddAktiv
    zwangsarbeitArt3Verletzt := art3Verbot
    untersuchungNachArt18Einzuleiten := untersuchung }

/-- **Theorem (Art. 3 VO 2024/3015 ist invariant gegenüber CSDDD-Fassung, Welle und Schwellenwerten):**
    Änderungen der CSDDD-Fassung (z. B. Erstfassung vs. Omnibus I), der Anwendungswelle oder der
    CSDDD-Unternehmenskennzahlen ändern das Ergebnis von `verbotArt3Verletzt` niemals. -/
theorem art3_unabhaengig_von_csddd_erfassung (l : CsdddZwangsarbeitLage)
    (f : EuLawLean.CSDDD.CsdddFassung)
    (w : EuLawLean.CSDDD.AnwendungswelleArt37)
    (g : EuLawLean.CSDDD.GeltungsFallArt2) :
    (pruefeCsdddZwangsarbeitBruecke
      { l with csdddFassung := f, csdddWelle := w, csdddGeltungsFall := g }).zwangsarbeitArt3Verletzt =
    (pruefeCsdddZwangsarbeitBruecke l).zwangsarbeitArt3Verletzt := by
  rfl

/-- **Theorem (CSDDD Omnibus-I-Befreiung und 19-Monats-Übergangslücke entbinden nicht von Art. 3;
    CSDDD-Sorgfaltspflicht wirkt im Art.-17-Abs.-5-Vorprüfungsfilter):**
    1. Ein mittelgroßer EU-Konzern (`3 500` Beschäftigte, `1 Mrd. EUR` Umsatz) fällt unter
       CSDDD Omnibus I (`5 000` / `1,5 Mrd. EUR`) aus dem CSDDD-Anwendungsbereich heraus
       (`csdddPersonellErfasst = .nein`), unterliegt aber am `14. 12. 2027` voll dem Art.-3-Verbot
       (`zwangsarbeitArt3Verletzt = .ja`).
    2. Ein supergroßer EU-Konzern (`6 000` Beschäftigte, `2 Mrd. EUR` Umsatz) fällt personell unter
       die CSDDD (`.ja`), ist aber am `14. 12. 2027` wegen des Omnibus-I-Starts am `26. 7. 2029`
       zeitlich noch nicht CSDDD-pflichtig (`csdddZeitlichAnwendbar = false`, `csdddPflichtAktiv = .nein`),
       jedoch bereits voll an Art. 3 VO (EU) 2024/3015 gebunden (`.ja`).
    3. Ab dem `26. 7. 2029` ist für denselben Konzern die CSDDD aktiv (`csdddPflichtAktiv = .ja`):
       Belegen seine CSDDD-Sorgfaltspflichtmaßnahmen nach Art. 17 Abs. 1 Buchst. a die Beseitigung
       der Verdachtsgründe (`some true`), wird keine Art.-18-Untersuchung eingeleitet (`.nein`);
       bleibt dies ungeklärt (`none`), ist die Einleitung ehrlich `.offen`. -/
theorem csddd_befreiung_und_uebergangsfrist_entbinden_nicht_von_art3 :
    let kzMittelgross : EuLawLean.CSDDD.GeschaeftsjahrKennzahlen := {
      einzelBeschaeftigte := some 3500
      einzelNettoumsatzEur := some 1_000_000_000
      istObersteMuttergesellschaft := false
      franchiseBedingungenErfuellt := some false
    }
    let kzSupergross : EuLawLean.CSDDD.GeschaeftsjahrKennzahlen := {
      einzelBeschaeftigte := some 6000
      einzelNettoumsatzEur := some 2_000_000_000
      istObersteMuttergesellschaft := false
      franchiseBedingungenErfuellt := some false
    }
    let fallMittelgross : EuLawLean.CSDDD.GeltungsFallArt2 := {
      rechtsform := some .euAnhangIoderII
      gruendungsOrt := .mitgliedstaat .DE
      warBereitsErfasst := false
      vorvorJahr := kzMittelgross
      vorJahr := kzMittelgross
    }
    let fallSupergross : EuLawLean.CSDDD.GeltungsFallArt2 := {
      rechtsform := some .euAnhangIoderII
      gruendungsOrt := .mitgliedstaat .DE
      warBereitsErfasst := false
      vorvorJahr := kzSupergross
      vorJahr := kzSupergross
    }
    let voruntBasis : VoruntersuchungLageArt17 := {
      auskunftsersuchenGestellt := true
      absehenWegenGefaehrdungZulaessig := none
      begruendeterVerdacht := some true
      verdachtsgruendeBeseitigtArt17Abs5 := some false
    }
    let resMittel2027 := pruefeCsdddZwangsarbeitBruecke {
      stichtag := 20271214
      csdddFassung := .omnibusI2026
      csdddWelle := .welle1Supergross
      csdddGeltungsFall := fallMittelgross
      verbotLage := beispielVerstossKmuMitSorgfalt
      voruntersuchungLage := voruntBasis
      csdddSorgfaltBeseitigtVerdachtArt17Abs5 := some true
    }
    let resSuper2027 := pruefeCsdddZwangsarbeitBruecke {
      stichtag := 20271214
      csdddFassung := .omnibusI2026
      csdddWelle := .welle1Supergross
      csdddGeltungsFall := fallSupergross
      verbotLage := beispielVerstossKmuMitSorgfalt
      voruntersuchungLage := voruntBasis
      csdddSorgfaltBeseitigtVerdachtArt17Abs5 := some true
    }
    let resSuper2029Beseitigt := pruefeCsdddZwangsarbeitBruecke {
      stichtag := 20290726
      csdddFassung := .omnibusI2026
      csdddWelle := .welle1Supergross
      csdddGeltungsFall := fallSupergross
      verbotLage := beispielVerstossKmuMitSorgfalt
      voruntersuchungLage := voruntBasis
      csdddSorgfaltBeseitigtVerdachtArt17Abs5 := some true
    }
    let resSuper2029Offen := pruefeCsdddZwangsarbeitBruecke {
      stichtag := 20290726
      csdddFassung := .omnibusI2026
      csdddWelle := .welle1Supergross
      csdddGeltungsFall := fallSupergross
      verbotLage := beispielVerstossKmuMitSorgfalt
      voruntersuchungLage := voruntBasis
      csdddSorgfaltBeseitigtVerdachtArt17Abs5 := none
    }
    resMittel2027.csdddPersonellErfasst = .nein ∧
    resMittel2027.csdddPflichtAktiv = .nein ∧
    resMittel2027.zwangsarbeitArt3Verletzt = .ja ∧
    resSuper2027.csdddPersonellErfasst = .ja ∧
    resSuper2027.csdddZeitlichAnwendbar = false ∧
    resSuper2027.csdddPflichtAktiv = .nein ∧
    resSuper2027.zwangsarbeitArt3Verletzt = .ja ∧
    resSuper2029Beseitigt.csdddPflichtAktiv = .ja ∧
    resSuper2029Beseitigt.zwangsarbeitArt3Verletzt = .ja ∧
    resSuper2029Beseitigt.untersuchungNachArt18Einzuleiten = .nein ∧
    resSuper2029Offen.untersuchungNachArt18Einzuleiten = .offen := by
  decide

/-- **Theorem (Kleene-Monotonie von `pruefeCsdddZwangsarbeitBruecke`):** -/
theorem pruefeCsdddZwangsarbeitBruecke_mono (l₁ l₂ : CsdddZwangsarbeitLage)
    (hSt : l₁.stichtag = l₂.stichtag)
    (hFass : l₁.csdddFassung = l₂.csdddFassung)
    (hWel : l₁.csdddWelle = l₂.csdddWelle)
    (hGelt : l₁.csdddGeltungsFall = l₂.csdddGeltungsFall)
    (hVW : l₁.verbotLage.istWirtschaftsakteur = l₂.verbotLage.istWirtschaftsakteur)
    (hVK : l₁.verbotLage.kategorie = l₂.verbotLage.kategorie)
    (hVZ : l₁.verbotLage.zwangsarbeitsForm = l₂.verbotLage.zwangsarbeitsForm)
    (hVH : l₁.verbotLage.handlung = l₂.verbotLage.handlung)
    (hVG : optInfoLeq l₁.verbotLage.hatGeldwertUndHandelsfaehig
      l₂.verbotLage.hatGeldwertUndHandelsfaehig)
    (hVS : optInfoLeq l₁.verbotLage.aufBeliebigerStufeEingesetzt
      l₂.verbotLage.aufBeliebigerStufeEingesetzt)
    (hVF : optInfoLeq l₁.verbotLage.fernabsatzAufMitgliedstaatAusgerichtet
      l₂.verbotLage.fernabsatzAufMitgliedstaatAusgerichtet)
    (hAus : l₁.voruntersuchungLage.auskunftsersuchenGestellt =
      l₂.voruntersuchungLage.auskunftsersuchenGestellt)
    (hGef : optInfoLeq l₁.voruntersuchungLage.absehenWegenGefaehrdungZulaessig
      l₂.voruntersuchungLage.absehenWegenGefaehrdungZulaessig)
    (hVer : optInfoLeq l₁.voruntersuchungLage.begruendeterVerdacht
      l₂.voruntersuchungLage.begruendeterVerdacht)
    (hBes : optInfoLeq l₁.voruntersuchungLage.verdachtsgruendeBeseitigtArt17Abs5
      l₂.voruntersuchungLage.verdachtsgruendeBeseitigtArt17Abs5)
    (hCsBes : optInfoLeq l₁.csdddSorgfaltBeseitigtVerdachtArt17Abs5
      l₂.csdddSorgfaltBeseitigtVerdachtArt17Abs5) :
    ergebnisInfoLeq (pruefeCsdddZwangsarbeitBruecke l₁).zwangsarbeitArt3Verletzt
      (pruefeCsdddZwangsarbeitBruecke l₂).zwangsarbeitArt3Verletzt ∧
    ergebnisInfoLeq (pruefeCsdddZwangsarbeitBruecke l₁).untersuchungNachArt18Einzuleiten
      (pruefeCsdddZwangsarbeitBruecke l₂).untersuchungNachArt18Einzuleiten := by
  constructor
  · exact verbotArt3Verletzt_mono { l₁.verbotLage with stichtag := l₁.stichtag }
      { l₂.verbotLage with stichtag := l₂.stichtag }
      hSt hVW hVK hVZ hVH hVG hVS hVF
  · unfold pruefeCsdddZwangsarbeitBruecke
    dsimp only
    exact untersuchungEinzuleitenArt18_mono
      { l₁.voruntersuchungLage with
          verdachtsgruendeBeseitigtArt17Abs5 :=
            ergebnisZuOption
              (ergebnisOder (vonOption l₁.voruntersuchungLage.verdachtsgruendeBeseitigtArt17Abs5)
                (ergebnisUnd
                  (ergebnisUnd (vonBool (EuLawLean.CSDDD.zeitlichAnwendbarArt37 l₁.csdddFassung l₁.csdddWelle l₁.stichtag))
                    (EuLawLean.CSDDD.faelltInGeltungsbereichArt2 l₁.csdddFassung l₁.csdddGeltungsFall))
                  (vonOption l₁.csdddSorgfaltBeseitigtVerdachtArt17Abs5))) }
      { l₂.voruntersuchungLage with
          verdachtsgruendeBeseitigtArt17Abs5 :=
            ergebnisZuOption
              (ergebnisOder (vonOption l₂.voruntersuchungLage.verdachtsgruendeBeseitigtArt17Abs5)
                (ergebnisUnd
                  (ergebnisUnd (vonBool (EuLawLean.CSDDD.zeitlichAnwendbarArt37 l₂.csdddFassung l₂.csdddWelle l₂.stichtag))
                    (EuLawLean.CSDDD.faelltInGeltungsbereichArt2 l₂.csdddFassung l₂.csdddGeltungsFall))
                  (vonOption l₂.csdddSorgfaltBeseitigtVerdachtArt17Abs5))) }
      hAus hGef hVer
      (ergebnisZuOption_mono (by
        rw [← hSt, ← hFass, ← hWel, ← hGelt]
        exact ergebnisOder_mono (vonOption_mono hBes)
          (ergebnisUnd_mono (ergebnisInfoLeq_refl _) (vonOption_mono hCsBes))))

/-! ## Kleene-Monotonie für `kommissionZusammenfassungZulaessigArt32Abs3` -/

theorem kommissionZusammenfassungZulaessigArt32Abs3_mono
    {r₁ r₂ g₁ g₂ : Option Bool} (hr : optInfoLeq r₁ r₂) (hg : optInfoLeq g₁ g₂) :
    ergebnisInfoLeq (kommissionZusammenfassungZulaessigArt32Abs3 r₁ g₁)
      (kommissionZusammenfassungZulaessigArt32Abs3 r₂ g₂) := by
  unfold kommissionZusammenfassungZulaessigArt32Abs3
  exact ergebnisUnd_mono (ergebnisNicht_mono (vonOption_mono hr)) (vonOption_mono hg)

end EuLawLean.Zwangsarbeit
