import EuLawLean.CBPR2.WaehrungsumrechnungUndTransparenz
import EuLawLean.SEPA.GeltungUndIbanDiskriminierung
import EuLawLean.SEPA.EchtzeitueberweisungenUndVoP
import EuLawLean.PSD2.GeltungUndZugang
import EuLawLean.PSD2.SicherheitUndDurchsetzung
import EuLawLean.Zahlungskonten.KontowechselUndBasiskonto
import EuLawLean.Zahlungskonten.DurchsetzungUndZahlungsverkehrBruecken
import EuLawLean.Geoblocking.ZahlungUndPassivverkauf
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen
import EuLawLean.Verbandsklagen.FinanzierungVerjaehrungVergleich

/-!
# CBPR2 (VO (EU) 2021/1230): Durchsetzung, ADR, Sanktionen und fünf Live-Zahlungsverkehrs-Brücken (Art. 8–12 × SEPA × PSD2 × PAD × Geoblocking × Verbandsklagen)

Rechtsakt: Verordnung (EU) 2021/1230 (CBPR2), konsolidierte Fassung vom 8. 4. 2024
(`02021R1230-20240408`); ergänzend Erstfassung ABl. L 274 vom 30. 7. 2021, S. 20 (`32021R1230`)
für Erwägungsgründe (ErwG 17–20) sowie Änderungsverordnung (EU) 2024/886 (`32024R0886`, ErwG 30).

Live-Cross-Act-Referenzen und -Importe:
* **SEPA-VO (`02012R0260-20240408`):** `EuLawLean.SEPA.GeltungUndIbanDiskriminierung` &
  `EchtzeitueberweisungenUndVoP` (Verhältnis von **Art. 3 Abs. 1 und Abs. 5 CBPR2** zu **Art. 5b
  Abs. 1–3 SEPA-VO** i. d. F. VO (EU) 2024/886: Nicht-Euro-MS-Staffelung zum **9. 1. 2027**,
  Auflösung der Normkollision durch Art. 3 Abs. 5 CBPR2 sowie Unentgeltlichkeit der
  Empfängerüberprüfung nach Art. 5b Abs. 2 SEPA-VO).
* **PSD2 (`02015L2366-20250117`):** `EuLawLean.PSD2.GeltungUndZugang` & `SicherheitUndDurchsetzung`
  (Verzahnung von Art. 4–5 CBPR2 mit Art. 45 Abs. 1, Art. 52 Nr. 3 und Art. 59 Abs. 2 PSD2 einschl.
  unabhängiger Geldautomaten nach Art. 3 Buchst. o PSD2; doppelte Corporate-Opt-out-Asymmetrie
  zwischen Art. 38 PSD2 und Art. 4 Abs. 6 UAbs. 3 CBPR2; Drittstaatswährungen nach Art. 2 Abs. 3
  PSD2 vs. Art. 1 Abs. 2 UAbs. 2 CBPR2; Umleitung des veralteten PSD1-Verweises in Art. 3 Abs. 3
  Satz 3 CBPR2 über Art. 114 PSD2; ADR-Brücke Art. 10 CBPR2 × Art. 102 PSD2).
* **Zahlungskonten-RL / PAD (`32014L0092`):** `EuLawLean.Zahlungskonten.KontowechselUndBasiskonto`
  & `DurchsetzungUndZahlungsverkehrBruecken` (Zweistufen-Schutzsystem: PAD Art. 15–16 & Art. 18
  sichern Zugang und unentgeltliche bzw. angemessene Inlandsentgelte im selben MS, CBPR2 Art. 3
  überträgt diese Entgelte zwingend auf grenzüberschreitende Euro-Zahlungen; umgekehrt greift
  CBPR2 Art. 3 auch für Unternehmenskonten außerhalb der PAD).
* **Geoblocking-VO (`32018R0302`):** `EuLawLean.Geoblocking.ZahlungUndPassivverkauf` (beidseitige
  Komplementarität zwischen Art. 1 Abs. 3 / Art. 5 Geoblocking-VO und Art. 3 / Art. 13 CBPR2).
* **Verbandsklagen-RL (`02020L1828-20260802`):** `EuLawLean.Verbandsklagen.GeltungUndEinrichtungen`
  & `FinanzierungVerjaehrungVergleich` (**Anhang I Nr. (30)** — nennt statisch noch die aufgehobene
  „Verordnung (EG) Nr. 924/2009“ ohne Artikelbeschränkung, umgeleitet auf die gesamte VO (EU)
  2021/1230 einschließlich Art. 3 sowie Art. 4–5 über **Art. 15 UAbs. 2 CBPR2** und Anhang II!
  Hinweis: Nr. (31) ist die Reifenkennzeichnungs-VO (EG) Nr. 1222/2009! Gekoppelt mit
  `Verbandsklagen.bestimmeRegimeArt22` am Stichtag **25. 6. 2023**).

Quellen- und Systembefunde in Kapitel Durchsetzung & Brücken:
* **Verbandsklagen-RL Anhang I Nr. (30) (nicht Nr. (31)!) & statischer Altverweis auf VO (EG)
  Nr. 924/2009:** Die konsolidierte Fassung `02020L1828-20260802` führt die Vorgängerverordnung
  (EG) Nr. 924/2009 unter **Nr. (30)** vollständig auf (ohne Beschränkung auf einzelne Artikel),
  während Nr. (31) die VO (EG) Nr. 1222/2009 (Reifenkennzeichnung) ist. Über **Art. 15 UAbs. 2
  VO (EU) 2021/1230** i. V. m. Anhang II wird der Verweis seit dem 19. 8. 2021 vollständig auf
  die VO (EU) 2021/1230 (einschl. Art. 3 und Art. 4–5, da Art. 3a–3b bereits durch VO (EU)
  2019/518 in die VO 924/2009 eingefügt waren) umgeleitet (rechtlich aufgefangen).
* **Persönliche Durchsetzungsasymmetrie zwischen Beschwerde (Art. 9), ADR (Art. 10 Abs. 3) und
  Verbandsklage (RL (EU) 2020/1828):**
  - Art. 9 Abs. 1 CBPR2: Beschwerderecht für alle ZDN und andere interessierte Parteien.
  - Art. 10 Abs. 1 & Abs. 3 CBPR2: ADR grundsätzlich für alle ZDN, jedoch mitgliedstaatliche
    Beschränkungsoption auf **Verbraucher oder Kleinstunternehmen**.
  - Verbandsklagen-RL Art. 3 Nr. 1: ausschließlich **Verbraucher** (weder Kleinstunternehmen noch
    sonstige Unternehmen genießen unionsrechtlichen Verbandsklageschutz).
* **Doppelte Corporate-Opt-out-Asymmetrie CBPR2 Art. 4 Abs. 6 UAbs. 3 vs. PSD2 Art. 38 Abs. 1–2:**
  - Gegenüber sonstigen Unternehmen erlaubt Art. 38 Abs. 1 PSD2 die Abbedingung des gesamten
    Titels III PSD2 (inkl. Art. 45, 52, 59), während Art. 4 Abs. 6 UAbs. 3 CBPR2 nur Abs. 5–6
    freigibt und Abs. 1–4, 7 (sowie Art. 5) zwingend belässt.
  - Gegenüber **Kleinstunternehmen** erlaubt Art. 38 Abs. 2 PSD2 den Mitgliedstaaten eine
    Verbrauchergleichstellung (Sperre des PSD2-Opt-out), während Art. 4 Abs. 6 UAbs. 3 CBPR2
    keine Gleichstellungsoption für Kleinstunternehmen vorsieht!

Modelliert:
* **Art. 8–12 CBPR2:** Behördenbenennung und Änderungsmitteilung (Art. 8), Beschwerderecht und
  ADR-Hinweis (Art. 9), ADR-Zugang mit nationaler Beschränkungsoption nach Abs. 3 (Art. 10),
  grenzüberschreitende Zusammenarbeit (Art. 11) und Sanktionsrahmen (Art. 12).
* **Fünf Live-Cross-Act-Brücken** mit direkten Aufrufen gegen `EuLawLean.SEPA`, `EuLawLean.PSD2`,
  `EuLawLean.Zahlungskonten`, `EuLawLean.Geoblocking` und `EuLawLean.Verbandsklagen`.

Nicht modelliert:
* Einzelne nationale Bußgeldhöhen, Zivilprozessregeln und Schlichtungsordnungen nach Art. 9 Abs. 2,
  Art. 10 Abs. 1 und Art. 12 CBPR2 (ehrlich über `Option Bool` offen gehalten).
-/

namespace EuLawLean.CBPR2

open EuLawLean

/-! ## Wörtliche Zitate (`02021R1230-20240408` Art. 8–12 sowie Cross-Act-Zitate) -/

def art8_behoerden : Zitat := zitat "02021R1230-20240408" "Art. 8"
  "Die Mitgliedstaaten benennen die zuständigen Behörden, die für die Sicherstellung der Einhaltung \
  dieser Verordnung verantwortlich sind. Die Mitgliedstaaten teilen der Kommission unverzüglich \
  jede Änderung mit, die die zuständigen Behörden betrifft, die ihr nach Artikel 9 Absatz 2 der \
  Verordnung (EG) Nr. 924/2009 notifiziert wurden. Die Mitgliedstaaten schreiben vor, dass die \
  zuständigen Behörden die Einhaltung dieser Verordnung wirksam zu überwachen und alle \
  erforderlichen Maßnahmen zu treffen haben, um diese Einhaltung sicherzustellen."

def art9_1_2_beschwerde : Zitat := zitat "02021R1230-20240408" "Art. 9 Abs. 1–2"
  "Die Mitgliedstaaten sehen Verfahren vor, die es den Zahlungsdienstnutzern und anderen \
  interessierten Parteien ermöglichen, bei den zuständigen Behörden wegen mutmaßlicher Verstöße der \
  Zahlungsdienstleister gegen diese Verordnung Beschwerde einzulegen. (2) Unbeschadet des Rechts, \
  nach dem innerstaatlichen Prozessrecht vor Gericht zu klagen, weist die zuständige Behörde die \
  Partei, die die Beschwerde eingereicht hat, gegebenenfalls auf die nach Artikel 10 vorgesehenen \
  außergerichtlichen Beschwerde- und Rechtsbehelfsverfahren hin."

def art10_1_2_3_adr : Zitat := zitat "02021R1230-20240408" "Art. 10 Abs. 1–3"
  "Die Mitgliedstaaten sehen angemessene und wirksame außergerichtliche Beschwerde- und \
  Rechtsbehelfsverfahren für die Beilegung von Streitigkeiten zwischen Zahlungsdienstnutzern und \
  ihren Zahlungsdienstleistern über aus dieser Verordnung erwachsende Rechte und Pflichten vor. Für \
  diese Zwecke werden von den Mitgliedstaaten die zuständigen Einrichtungen benannt. (2) Die \
  Mitgliedstaaten teilen der Kommission unverzüglich jede Änderung mit, die die Einrichtungen \
  betrifft, die ihr nach Artikel 11 Absatz 2 der Verordnung (EG) Nr. 924/2009 notifiziert wurden. \
  (3) Die Mitgliedstaaten können vorsehen, dass dieser Artikel nur für Zahlungsdienstnutzer gilt, \
  bei denen es sich um Verbraucher oder Kleinstunternehmen handelt. In diesem Fall unterrichten die \
  Mitgliedstaaten die Kommission entsprechend."

def art11_zusammenarbeit : Zitat := zitat "02021R1230-20240408" "Art. 11"
  "Die in den Artikeln 8 und 10 genannten zuständigen Behörden und außergerichtlichen \
  Schlichtungsstellen der Mitgliedstaaten arbeiten bei der Lösung grenzübergreifender \
  Streitigkeiten aktiv und zügig zusammen. Die Mitgliedstaaten stellen sicher, dass diese \
  Zusammenarbeit tatsächlich erfolgt."

def art12_sanktionen : Zitat := zitat "02021R1230-20240408" "Art. 12"
  "Die Mitgliedstaaten erlassen die Vorschriften über Sanktionen, die bei Verstößen gegen diese \
  Verordnung zu verhängen sind, und treffen alle für die Anwendung der Sanktionen erforderlichen \
  Maßnahmen. Die Sanktionen müssen wirksam, verhältnismäßig und abschreckend sein. Die \
  Mitgliedstaaten teilen der Kommission unverzüglich jede Änderung mit, die die Vorschriften und \
  Maßnahmen betrifft, die ihr nach Artikel 13 der Verordnung (EG) Nr. 924/2009 notifiziert wurden."

/-- Cross-Act-Zitat ErwG 30 der Sofortzahlungs-VO (EU) 2024/886 (`32024R0886`): Begründung für
    die Einfügung des Art. 3 Abs. 5 CBPR2 zur Auflösung der Normkollision mit Art. 5b SEPA-VO. -/
def vo2024_886_erwg30_kollision : Zitat := zitat "32024R0886" "ErwG 30"
  "Um in solchen Fällen kollidierende Anforderungen zu vermeiden und der wesentlichen Zielsetzung, \
  die Zahlungsdienstnutzer zu Euro-Echtzeitüberweisungen zu ermutigen, gerecht zu werden, sollte \
  festgelegt werden, dass Zahlern und Zahlungsempfängern bei grenzüberschreitenden \
  Echtzeitüberweisungen in Euro keine höheren Entgelte in Rechnung gestellt werden dürfen als bei \
  herkömmlichen grenzüberschreitenden Überweisungen in Euro."

/-- Cross-Act-Zitat PSD2 Art. 59 Abs. 2 (`02015L2366-20250117`): Basis-Transparenzpflicht für
    Währungsumrechnungen am Geldautomaten, an der Verkaufsstelle oder durch den Zahlungsempfänger,
    die durch Art. 4 CBPR2 um den EZB-Aufschlag konkretisiert wird. -/
def psd2_art59_2 : Zitat := zitat "02015L2366-20250117" "Art. 59 Abs. 2"
  "Wird vor Auslösung eines Zahlungsvorgangs eine Währungsumrechnung angeboten, und zwar an einem \
  Geldautomaten, an der Verkaufsstelle oder vom Zahlungsempfänger, so muss der Anbieter dieser \
  Währungsumrechnung dem Zahler alle damit verbundenen Entgelte sowie den der Währungsumrechnung \
  zugrunde gelegten Wechselkurs offen legen. Der Zahler muss der auf dieser Grundlage angebotenen \
  Währungsumrechnung zustimmen."

/-- Cross-Act-Zitat PSD2 Art. 45 Abs. 1 Buchst. c–d (`02015L2366-20250117`): Vorabinformation
    bei Einzelzahlungsverträgen (in Art. 4 Abs. 1 und Art. 5 Abs. 1 CBPR2 referenziert). -/
def psd2_art45_1_d : Zitat := zitat "02015L2366-20250117" "Art. 45 Abs. 1"
  "c) alle Entgelte, die der Zahlungsdienstnutzer an den Zahlungsdienstleister zu entrichten hat, \
  und gegebenenfalls eine Aufschlüsselung dieser Entgelte; d) gegebenenfalls der dem \
  Zahlungsvorgang zugrunde zu legende tatsächliche Wechselkurs oder Referenzwechselkurs."

/-- Cross-Act-Zitat PSD2 Art. 52 Nr. 3 (`02015L2366-20250117`): Rahmenvertragsinformation zu
    Entgelten und Wechselkursen (in Art. 4 Abs. 1 und Art. 5 Abs. 1 CBPR2 referenziert). -/
def psd2_art52_nr3_b : Zitat := zitat "02015L2366-20250117" "Art. 52 Nr. 3"
  "gegebenenfalls die zugrunde gelegten Zinssätze und Wechselkurse oder — bei Anwendung von \
  Referenzzinssätzen bzw. -wechselkursen — die Methode für die Berechnung der tatsächlichen Zinsen \
  sowie den maßgeblichen Stichtag und den maßgeblichen Index oder die maßgebliche Grundlage für die \
  Bestimmung des Referenzzinssatzes bzw. -wechselkurses;"

/-- Cross-Act-Zitat Verbandsklagen-RL (`02020L1828-20260802`) **Anhang I Nr. (30)** (nicht Nr. (31)!):
    Vollständige Erfassung der aufgehobenen VO (EG) Nr. 924/2009 ohne Artikelbeschränkung — über
    Art. 15 UAbs. 2 CBPR2 auf die gesamte VO (EU) 2021/1230 umgeleitet! -/
def verbandsklagen_anhangI_nr30_cbpr : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (30)"
  "(30) Verordnung (EG) Nr. 924/2009 des Europäischen Parlaments und des Rates vom 16. September \
  2009 über grenzüberschreitende Zahlungen in der Gemeinschaft und zur Aufhebung der Verordnung \
  (EG) Nr. 2560/2001 (ABl. L 266 vom 9.10.2009, S. 11)."

/-! ## Durchsetzung, Beschwerde, ADR, Zusammenarbeit und Sanktionen (Art. 8–12 CBPR2) -/

/-- Beschwerdeführer-Kategorie nach **Art. 9 Abs. 1** (ZDN und andere interessierte Parteien). -/
inductive BeschwerdefuehrerArt9 where
  /-- Zahlungsdienstnutzer (Verbraucher, Kleinstunternehmen oder sonstiges Unternehmen). -/
  | zahlungsdienstnutzer (status : NutzerStatusArt2)
  /-- Andere interessierte Partei (z. B. Verbraucherverband, Wettbewerber, Handelskammer). -/
  | andereInteressiertePartei
deriving DecidableEq, Repr

/-- Art. 9 Abs. 1: Ist der Beschwerdeführer berechtigt, wegen eines mutmaßlichen CBPR2-Verstoßes
    eines Zahlungsdienstleisters Beschwerde bei der zuständigen Behörde (Art. 8) einzulegen?
    Gilt umfassend für alle Zahlungsdienstnutzer und andere interessierte Parteien. -/
def beschwerdeBerechtigtArt9Abs1 (_b : BeschwerdefuehrerArt9)
    (mutmasslicherVerstossDurchZdl : Bool) : Bool :=
  mutmasslicherVerstossDurchZdl

/-- Art. 10 Abs. 1 und Abs. 3: Hat der Zahlungsdienstnutzer Zugang zu dem außergerichtlichen
    Beschwerde- und Rechtsbehelfsverfahren (ADR) für CBPR2-Streitigkeiten?
    * Ohne nationale Beschränkung (`msBeschraenktAufVerbraucherUndKleinst = some false`): alle ZDN.
    * Mit nationaler Beschränkung nach Art. 10 Abs. 3 (`some true`): nur Verbraucher und
      Kleinstunternehmen (nicht sonstige Unternehmen!).
    * Bei ungeklärter nationaler Umsetzung (`none`): für Verbraucher und Kleinstunternehmen stets
      `.ja`, für sonstige Unternehmen ehrlich `.offen`. -/
def adrZugangAnspruchArt10 (nutzer : NutzerStatusArt2)
    (streitigkeitAusCbpr2 : Bool)
    (msBeschraenktAufVerbraucherUndKleinst : Option Bool) : Ergebnis :=
  if !streitigkeitAusCbpr2 then
    .nein
  else
    match nutzer with
    | .verbraucher | .kleinstunternehmen => .ja
    | .sonstigerUnternehmer => ergebnisNicht (vonOption msBeschraenktAufVerbraucherUndKleinst)
    | .ungeklaert =>
      match msBeschraenktAufVerbraucherUndKleinst with
      | some false => .ja
      | _ => .offen

/-- Art. 11: Besteht eine Pflicht zur aktiven und zügigen grenzüberschreitenden Zusammenarbeit
    zwischen Behörden (Art. 8) und ADR-Stellen (Art. 10) verschiedener Mitgliedstaaten? -/
def grenzueberschreitendeZusammenarbeitPflichtArt11 (streitigkeitAusCbpr2 : Bool)
    (msBehoerdeOderAdr1 msBehoerdeOderAdr2 : Mitgliedstaat) : Bool :=
  streitigkeitAusCbpr2 && msBehoerdeOderAdr1 != msBehoerdeOderAdr2

/-- Art. 12: Genügt eine nationale Sanktionsregelung den unionsrechtlichen Kriterien (wirksam,
    verhältnismäßig, abschreckend)? Alle drei unbestimmten Rechtsbegriffe bleiben ehrlich
    `Option Bool`. -/
def sanktionsRegelungKonformArt12 (wirksam verhaeltnismaessig abschreckend : Option Bool) :
    Ergebnis :=
  ergebnisUnd (vonOption wirksam)
    (ergebnisUnd (vonOption verhaeltnismaessig) (vonOption abschreckend))

/-! ## Live-Cross-Act-Brücke 1: CBPR2 Art. 3 Abs. 1 & 5 × `EuLawLean.SEPA` Art. 5b (VO (EU) 2024/886) -/

/-- Vergleichendes Entgeltprüfungs-Ergebnis für eine grenzüberschreitende Euro-Echtzeitüberweisung
    eines in einem **Nicht-Euro-Mitgliedstaat** ansässigen ZDL unter gleichzeitigem Live-Aufruf
    von **SEPA-VO Art. 5b Abs. 1** (`EuLawLean.SEPA.entgeltVerstossArt5bAbs1`) und **CBPR2 Art. 3
    Abs. 1 & Abs. 5** (`entgeltGleichheitVerstossArt3`). -/
structure KollisionsProfilCbpr2VsSepaArt5b where
  /-- Verstößt das verlangte Entgelt gegen **SEPA Art. 5b Abs. 1** (Vergleich mit Standard-Euro-
      Überweisung)? -/
  sepaArt5bVerstoss : Ergebnis
  /-- Greift die Suspendierungsklausel des **Art. 3 Abs. 5 CBPR2** (ab `20240408` und nur, wenn
      Art. 5b Abs. 1 SEPA-VO am Prüfdatum tatsächlich zu einem niedrigeren Entgelt verpflichtet)? -/
  cbpr2Art3Abs5Aktiv : Ergebnis
  /-- Verstößt das verlangte Entgelt unter strenger Wortlautlesart gegen **CBPR2 Art. 3 Abs. 1**? -/
  cbpr2Art3StrengVerstoss : Ergebnis
deriving DecidableEq, Repr

/-- Berechnet das exakte Zusammenspiel zwischen **Art. 5b Abs. 1 & 3 SEPA-VO** und **Art. 3 Abs. 1
    & 5 CBPR2** für eine grenzüberschreitende Euro-Echtzeitüberweisung aus einem
    Nicht-Euro-Mitgliedstaat (z. B. Polen → Deutschland):
    * `entgeltVerlangtCent`: tatsächlich erhobenes Entgelt für die Euro-Echtzeitüberweisung.
    * `entgeltStandardEuroCent`: Entgelt für eine entsprechende Standard-Euro-Überweisung
      (= Vergleichsmaßstab nach SEPA Art. 5b Abs. 1).
    * `entgeltInlandsEchtzeitLandeswaehrungCent`: Entgelt für eine entsprechende inländische
      Echtzeitüberweisung in Landeswährung (= Vergleichsmaßstab nach CBPR2 Art. 3 Abs. 1).
    * Art. 5b Abs. 1 verpflichtet den Nicht-Euro-MS-ZDL erst ab `SEPA.stichtagPflichtArt5b
      .nichtEuroMitgliedstaat` (`20270109`) zu einem niedrigeren Entgelt, sofern
      `entgeltStandardEuroCent < entgeltInlandsEchtzeitLandeswaehrungCent`! -/
def pruefeKollisionCbpr2VsSepaArt5b (datum : DatumZahl)
    (entgeltVerlangtCent entgeltStandardEuroCent entgeltInlandsEchtzeitLandeswaehrungCent : Cent) :
    KollisionsProfilCbpr2VsSepaArt5b :=
  let sepaAnfrage : EuLawLean.SEPA.EntgeltAnfrageArt5b :=
    { gebiet := .nichtEuroMitgliedstaat
    , datum := datum
    , entgeltEchtzeitCent := entgeltVerlangtCent
    , entgeltStandardCent := entgeltStandardEuroCent
    , entsprechendeArt := some true }
  let sepaVerstoss := EuLawLean.SEPA.entgeltVerstossArt5bAbs1 sepaAnfrage
  -- Zwingt Art. 5b Abs. 1 SEPA-VO am Prüfdatum tatsächlich zu einem niedrigeren Entgelt als Art. 3 Abs. 1 CBPR2?
  let sepaZwingtNiedriger : Bool :=
    datum ≥ EuLawLean.SEPA.stichtagPflichtArt5b .nichtEuroMitgliedstaat &&
    entgeltStandardEuroCent < entgeltInlandsEchtzeitLandeswaehrungCent
  let cbpr2Anfrage : EntgeltGleichheitsAnfrageArt3 :=
    { geltung :=
        { datum := datum
        , zdlKategorie := .psd2Art1Abs1Kategorie
        , zdlZahlerStaat := .mitgliedstaat .PL
        , zdlEmpfaengerStaat := .mitgliedstaat .DE
        , verarbeitungsArt := .elektronischVerarbeitet
        , waehrung := .euro
        , rechnungsVerhaeltnis := .fuerZahlungsdienstnutzer
        , beinhaltetWaehrungsumrechnung := false }
    , entgeltArt := .direktesTransaktionsentgelt
    , entgeltGrenzueberschreitendCent := entgeltVerlangtCent
    , entgeltEntsprechendeInlandszahlungCent := entgeltInlandsEchtzeitLandeswaehrungCent
    , entsprechendeInlandszahlungBestimmt := some true
    , zdlInNichtEuroMitgliedstaat := true
    , istGrenzueberschreitendeEuroEchtzeitueberweisung := true
    , art5bSepaZwingtZuNiedrigeremEntgelt := some sepaZwingtNiedriger }
  { sepaArt5bVerstoss := sepaVerstoss
  , cbpr2Art3Abs5Aktiv := art3Abs5AusnahmeGreift cbpr2Anfrage
  , cbpr2Art3StrengVerstoss := entgeltGleichheitVerstossArt3 .wortlautStrikteGleichheit cbpr2Anfrage }

/-! ## Live-Cross-Act-Brücke 2: CBPR2 Art. 3–5 & 10 × `EuLawLean.PSD2` (Art. 2, 3o, 38, 45/52/59, 102, 114–115) -/

/-- Stichtagsabhängige Zielnorm für den veralteten PSD1-Verweis in **Art. 3 Abs. 3 Satz 3 CBPR2**
    („gemäß Artikel 85 Absatz 1 der Richtlinie 2007/64/EG eingesetzten Zahlungsverkehrsausschusses“):
    Ab dem PSD2-Anwendungsstichtag `EuLawLean.PSD2.stichtagAnwendungPsd2Art115` (`20180113`) über
    **Art. 114 PSD2** i. V. m. Anhang II PSD2 rechtlich auf **Art. 109 PSD2** umgeleitet. -/
def zielnormArt3Abs3Psd1Verweis (datum : DatumZahl) : String :=
  if EuLawLean.PSD2.psd2ZeitlichAnwendbarArt115 datum then
    "Art. 109 RL (EU) 2015/2366 (PSD2, Zahlungsverkehrsausschuss via Art. 114 Umleitung)"
  else
    "Art. 85 Abs. 1 RL 2007/64/EG (PSD1)"

/-- Übersetzung des Nutzerstatus von CBPR2 (`NutzerStatusArt2`) auf PSD2 (`PSD2.NutzerStatus`). -/
def zuPsd2NutzerStatus : NutzerStatusArt2 → EuLawLean.PSD2.NutzerStatus
  | .verbraucher => .verbraucher
  | .kleinstunternehmen => .kleinstunternehmen
  | .sonstigerUnternehmer => .sonstigerUnternehmer
  | .ungeklaert => .ungeklaert

/-- Vergleichendes Corporate-Opt-out-Profil zwischen **PSD2 Art. 38 Abs. 1–2** (Titel III gesamt:
    Art. 45, 52, 59) und **CBPR2 Art. 4 Abs. 6 UAbs. 3** (nur Abs. 5–6, ohne Kleinstunternehmens-
    Gleichstellungsoption!). -/
structure CorporateOptOutVergleichCbpr2VsPsd2 where
  psd2TitelIIIAbdingbar : Ergebnis
  cbpr2Art4Abs1Bis4Abdingbar : Ergebnis
  cbpr2Art4Abs5Und6Abdingbar : Ergebnis
deriving DecidableEq, Repr

/-- Live-Vergleich der vertraglichen Abdingbarkeit nach PSD2 Art. 38 vs. CBPR2 Art. 4 Abs. 6 UAbs. 3. -/
def vergleicheCorporateOptOutCbpr2VsPsd2 (nutzer : NutzerStatusArt2)
    (msGleichstellungKleinstunternehmenArt38Abs2Psd2 : Option Bool) :
    CorporateOptOutVergleichCbpr2VsPsd2 :=
  { psd2TitelIIIAbdingbar :=
      EuLawLean.PSD2.corporateOptOutTitelIIIZulaessig (zuPsd2NutzerStatus nutzer)
        msGleichstellungKleinstunternehmenArt38Abs2Psd2
  , cbpr2Art4Abs1Bis4Abdingbar := abbedingungArt4Zulaessig .abs1_ezbAufschlagVorAusloesung nutzer
  , cbpr2Art4Abs5Und6Abdingbar := abbedingungArt4Zulaessig .abs5_elektronischeMitteilung nutzer }

/-- Live-Prüfung eines **unabhängigen Geldautomatenbetreibers (Art. 3 Buchst. o PSD2)** im
    Zusammenspiel mit **Art. 59 Abs. 2 PSD2** und **Art. 4 Abs. 1, 3, 4, 7 CBPR2**:
    Bleiben bei einem unabhängigen ATM (`erbringtWeitereAnhangIDienste = false`) die
    Transparenzpflichten der PSD2 (Art. 45, 48, 49, 59) aktiv UND greift bei einer EU-Währung mit
    DCC zugleich Art. 4 CBPR2? -/
def unabhaengigerAtmDoppelpflicht (waehrung : Waehrung)
    (erbringtWeiterePsd2Dienste : Bool) : Bool × Bool :=
  let psd2AtmTransparenz :=
    EuLawLean.PSD2.atmTransparenzpflichtArt3o (.o_unabhaengigerGeldautomat erbringtWeiterePsd2Dienste)
  let cbpr2Geltung : GeltungsAnfrageArt1 :=
    { datum := 20260101
    , zdlKategorie := .keinZdl
    , zdlZahlerStaat := .mitgliedstaat .DE
    , zdlEmpfaengerStaat := .mitgliedstaat .PL
    , verarbeitungsArt := .elektronischVerarbeitet
    , waehrung := waehrung
    , rechnungsVerhaeltnis := .fuerZahlungsdienstnutzer
    , beinhaltetWaehrungsumrechnung := true }
  (psd2AtmTransparenz, transparenzGeltungsbereichArt4Und5 cbpr2Geltung true)

/-- **ADR-Brücke Art. 10 CBPR2 × Art. 102 PSD2:**
    Art. 102 Abs. 1 PSD2 (`EuLawLean.PSD2.art102_1_satz1`) ordnet alternative
    Streitbeilegungsverfahren (RL 2013/11/EU) für Streitigkeiten aus Titel III–IV PSD2
    (inkl. Art. 45, 52, 59 PSD2) ohne nationale Kleinstunternehmens-Beschränkung in Art. 102 an,
    während **Art. 10 Abs. 3 CBPR2** den Mitgliedstaaten ausdrücklich erlaubt, CBPR2-ADR auf
    Verbraucher oder Kleinstunternehmen zu begrenzen (mit Notifizierungspflicht an die Kommission
    nach Art. 10 Abs. 2 und Abs. 3 Satz 2). -/
def adrBrueckeCbpr2VsPsd2Art102 (nutzer : NutzerStatusArt2)
    (msBeschraenktCbpr2AdrArt10Abs3 : Option Bool) : Ergebnis × Bool :=
  (adrZugangAnspruchArt10 nutzer true msBeschraenktCbpr2AdrArt10Abs3,
   EuLawLean.PSD2.art102_1_satz1.celex == "02015L2366-20250117")

/-! ## Live-Cross-Act-Brücke 3: CBPR2 Art. 3 × `EuLawLean.Zahlungskonten` (PAD Art. 15–16 & Art. 18) -/

/-- Vergleichendes Schutzprofil zwischen **PAD Art. 15, 16 und 18** (`EuLawLean.Zahlungskonten`)
    und **CBPR2 Art. 3 Abs. 1** für Entgelte eines Basiskontos vs. Unternehmenskontos. -/
structure EntgeltBrueckeCbpr2VsPad where
  /-- PAD Art. 15: Wohnsitz-Nichtdiskriminierung beim Kontozugang. -/
  padArt15Verboten : Ergebnis
  /-- PAD Art. 18: Zulässigkeit des inländischen Basiskonto-Entgelts im selben Mitgliedstaat. -/
  padArt18InlandsEntgeltZulaessig : Ergebnis
  /-- CBPR2 Art. 3 Abs. 1: Verstößt ein höheres Entgelt für eine grenzüberschreitende Euro-
      Überweisung vom selben Konto gegen die Entgeltgleichheit? -/
  cbpr2Art3GrenzueberschreitendVerstoss : Ergebnis
deriving DecidableEq, Repr

/-! ## Live-Cross-Act-Brücke 4: CBPR2 Art. 3 & 13 × `EuLawLean.Geoblocking` (Art. 1 Abs. 3 & Art. 5) -/

/-- Vergleichendes Schutzprofil zwischen **Geoblocking-VO Art. 5 Abs. 1**
    (`EuLawLean.Geoblocking.zahlungsdiskriminierungVerbotenArt5Abs1`) und **CBPR2 Art. 3 Abs. 1–2
    i. V. m. Art. 13**. -/
structure SchutzVergleichCbpr2VsGeoblocking where
  geoblockingArt5Verboten : Ergebnis
  cbpr2Art3Anwendbar : Bool
  cbpr2Art3Verstoss : Ergebnis
deriving DecidableEq, Repr

/-! ## Live-Cross-Act-Brücke 5: CBPR2 × `EuLawLean.Verbandsklagen` (Anhang I Nr. (30) × Art. 15 UAbs. 2 CBPR2 × Art. 22) -/

/-- Nummer der Vorgängerverordnung (EG) Nr. 924/2009 in **Anhang I der Verbandsklagen-RL (EU)
    2020/1828** (`02020L1828-20260802`): **Nr. (30)** — vollständig ohne Artikelbeschränkung!
    (Nr. (31) ist die Reifenkennzeichnungs-VO (EG) Nr. 1222/2009!). -/
def cbpr2AnhangINummerVerbandsklagen : Nat := 30

/-- Live-Prüfung der Verbandsklage-Eröffnung für Verstöße gegen **VO (EU) 2021/1230** (sowohl
    Art. 3 Entgeltgleichheit als auch Art. 4–5 Währungsumrechnungstransparenz über die gesetzliche
    Verweisumleitung des **Art. 15 UAbs. 2 CBPR2** und Anhang II auf Anhang I **Nr. (30)** RL (EU)
    2020/1828!), kombiniert mit dem Live-Zeitregime nach `Verbandsklagen.bestimmeRegimeArt22`. -/
def cbpr2VerbandsklagePruefung (klageErhebungsDatum : DatumZahl)
    (unternehmerVerstoss : Option Bool)
    (betroffenePerson : EuLawLean.Verbandsklagen.VerbraucherLageArt3Nr1)
    (kollektivinteressenBetroffen : Option Bool)
    (zeitstatus : EuLawLean.Verbandsklagen.VerstossZeitstatus) :
    EuLawLean.Verbandsklagen.AnwendbaresVerbandsklagenRegime × Ergebnis :=
  let regime := EuLawLean.Verbandsklagen.bestimmeRegimeArt22 klageErhebungsDatum
  let verbraucherOk := EuLawLean.Verbandsklagen.istVerbraucherArt3Nr1 betroffenePerson
  let lage : EuLawLean.Verbandsklagen.AnwendungsbereichLageArt2 :=
    { verstossDurchUnternehmer := unternehmerVerstoss
    , normInAnhangI := true -- Anhang I Nr. (30) RL (EU) 2020/1828 via Art. 15 UAbs. 2 CBPR2
    , kollektivinteressenVerbraucherBetroffenOderBedroht := kollektivinteressenBetroffen
    , zeitstatus := zeitstatus
    , nationaleAusdehnungErwG18 := false }
  (regime, ergebnisUnd verbraucherOk (EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2 lage))

/-! ## Beweise: Art. 8–12 und fünf Live-Cross-Act-Theoreme -/

/-- Art. 8–12 CBPR2: Beschwerderecht (ZDN und Verbände), ADR-Beschränkungsoption (Art. 10 Abs. 3:
    Verbraucher & Kleinstunternehmen geschützt vs. sonstige Unternehmen), grenzüberschreitende
    Zusammenarbeit (Art. 11) und ehrlich `.offen` bei ungeklärter Sanktions-Verhältnismäßigkeit
    (Art. 12). -/
theorem art8_bis_art12_durchsetzung :
    beschwerdeBerechtigtArt9Abs1 (.zahlungsdienstnutzer .sonstigerUnternehmer) true = true ∧
    beschwerdeBerechtigtArt9Abs1 .andereInteressiertePartei true = true ∧
    beschwerdeBerechtigtArt9Abs1 .andereInteressiertePartei false = false ∧
    -- Art. 10 Abs. 3: Bei nationaler Beschränkung (`some true`) sind Verbraucher & Kleinstunternehmen
    -- erfasst, sonstige Unternehmen hingegen ausgeschlossen; bei `none` ehrlich `.offen`:
    adrZugangAnspruchArt10 .verbraucher true (some true) = .ja ∧
    adrZugangAnspruchArt10 .kleinstunternehmen true (some true) = .ja ∧
    adrZugangAnspruchArt10 .sonstigerUnternehmer true (some true) = .nein ∧
    adrZugangAnspruchArt10 .sonstigerUnternehmer true (some false) = .ja ∧
    adrZugangAnspruchArt10 .sonstigerUnternehmer true none = .offen ∧
    -- Art. 11: Grenzüberschreitende Zusammenarbeit nur bei verschiedenen Mitgliedstaaten:
    grenzueberschreitendeZusammenarbeitPflichtArt11 true .DE .PL = true ∧
    grenzueberschreitendeZusammenarbeitPflichtArt11 true .DE .DE = false ∧
    -- Art. 12: Sanktionskriterien ehrlich dreiwertig:
    sanktionsRegelungKonformArt12 (some true) (some true) (some true) = .ja ∧
    sanktionsRegelungKonformArt12 (some true) none (some true) = .offen ∧
    sanktionsRegelungKonformArt12 (some true) (some false) (some true) = .nein := by
  decide

/-- **Live-Cross-Act-Satz 1 (CBPR2 Art. 3 Abs. 1 & 5 × `EuLawLean.SEPA` Art. 5b Abs. 1–3):**
    Szenario Nicht-Euro-Mitgliedstaat (Polen → Deutschland): Standard-Euro-Überweisung = `50` Cent,
    inländische Echtzeitüberweisung in PLN = `200` Cent.
    1. **Vor dem Nicht-Euro-Stichtag (`20270108`):** `SEPA.entgeltVerstossArt5bAbs1` ist noch
       nicht aktiv (`.nein` selbst bei `200` Cent); daher ist Art. 3 Abs. 5 CBPR2 noch **nicht**
       aktiv (`.nein`) — `200` Cent ist unter beiden Normen zulässig, `50` Cent verstößt unter
       strenger Wortlautlesart gegen Art. 3 Abs. 1 CBPR2 (`.ja`)!
    2. **Ab dem Nicht-Euro-Stichtag (`20270109`):** `SEPA.entgeltVerstossArt5bAbs1` verbietet
       `200` Cent (`.ja`) und erzwingt `≤ 50` Cent — genau dadurch aktiviert sich **Art. 3 Abs. 5
       CBPR2** (`.ja`), sodass `50` Cent kollisionsfrei sowohl SEPA Art. 5b Abs. 1 (`.nein`) als
       auch CBPR2 Art. 3 (`.nein`) einhält!
    3. **Art. 5b Abs. 2 SEPA-VO (VoP-Unentgeltlichkeit):** Beidseitige Kante `0` vs. `1` Cent ab
       `20270109` im Nicht-Euro-Mitgliedstaat (`20250109` im Euro-Mitgliedstaat). -/
theorem cross_act_cbpr2_vs_sepa_art5b :
    let vorStichtag200 := pruefeKollisionCbpr2VsSepaArt5b 20270108 200 50 200
    let vorStichtag50 := pruefeKollisionCbpr2VsSepaArt5b 20270108 50 50 200
    let abStichtag200 := pruefeKollisionCbpr2VsSepaArt5b 20270109 200 50 200
    let abStichtag50 := pruefeKollisionCbpr2VsSepaArt5b 20270109 50 50 200
    -- 1. Am 8. 1. 2027 (vor Nicht-Euro-Stichtag):
    vorStichtag200.sepaArt5bVerstoss = .nein ∧
    vorStichtag200.cbpr2Art3Abs5Aktiv = .nein ∧
    vorStichtag200.cbpr2Art3StrengVerstoss = .nein ∧
    vorStichtag50.cbpr2Art3StrengVerstoss = .ja ∧
    -- 2. Am 9. 1. 2027 (ab Nicht-Euro-Stichtag): Art. 3 Abs. 5 CBPR2 löst die Normkollision auf!
    abStichtag200.sepaArt5bVerstoss = .ja ∧
    abStichtag50.sepaArt5bVerstoss = .nein ∧
    abStichtag50.cbpr2Art3Abs5Aktiv = .ja ∧
    abStichtag50.cbpr2Art3StrengVerstoss = .nein ∧
    -- 3. Art. 5b Abs. 2 SEPA-VO (VoP-Unentgeltlichkeit im Euro- und Nicht-Euro-MS):
    EuLawLean.SEPA.vopEntgeltVerstossArt5bAbs2 .euroMitgliedstaat 20250109 0 = false ∧
    EuLawLean.SEPA.vopEntgeltVerstossArt5bAbs2 .euroMitgliedstaat 20250109 1 = true ∧
    EuLawLean.SEPA.vopEntgeltVerstossArt5bAbs2 .nichtEuroMitgliedstaat 20270108 1 = false ∧
    EuLawLean.SEPA.vopEntgeltVerstossArt5bAbs2 .nichtEuroMitgliedstaat 20270109 1 = true := by
  decide

/-- **Live-Cross-Act-Satz 2 (CBPR2 × `EuLawLean.PSD2`):**
    1. **Unabhängiger Geldautomat (Art. 3 Buchst. o PSD2 × Art. 59 Abs. 2 PSD2 × Art. 4 CBPR2):**
       Bei `PLN` greifen sowohl PSD2-ATM-Transparenz (`true`) als auch CBPR2 Art. 4 (`true`); bei
       Drittstaatswährung `USD` greift zwar PSD2 (`true`, Regime `drittwaehrungTwoLegArt2Abs3`),
       CBPR2 Art. 4 hingegen **nicht** (`false`)!
    2. **Doppelte Corporate-Opt-out-Asymmetrie (Art. 38 PSD2 vs. Art. 4 Abs. 6 UAbs. 3 CBPR2):**
       - Bei einem **sonstigen Unternehmer** lässt Art. 38 Abs. 1 PSD2 das Opt-out für den gesamten
         Titel III zu (`.ja`), während CBPR2 Art. 4 Abs. 1–4 zwingend bleiben (`.nein`) und nur
         Abs. 5–6 abdingbar sind (`.ja`).
       - Bei einem **Kleinstunternehmen** mit nationaler Gleichstellung nach Art. 38 Abs. 2 PSD2
         (`some true`) sperrt PSD2 das Opt-out (`.nein`), während CBPR2 Art. 4 Abs. 6 UAbs. 3
         Abs. 5–6 weiterhin abdingbar lässt (`.ja`)!
    3. **Veralteter PSD1-Verweis in Art. 3 Abs. 3 Satz 3 CBPR2:** Schaltet am PSD2-Stichtag
       `20180112` vs. `20180113` über Art. 114 PSD2 auf Art. 109 PSD2 um. -/
theorem cross_act_cbpr2_vs_psd2 :
    -- 1. Unabhängiger Geldautomat (Art. 3 Buchst. o PSD2) × CBPR2 Art. 4 (PLN vs. USD):
    unabhaengigerAtmDoppelpflicht (.sonstigeEuLandeswaehrung .PL "PLN") false = (true, true) ∧
    unabhaengigerAtmDoppelpflicht (.drittstaatsWaehrung "USD") false = (true, false) ∧
    EuLawLean.PSD2.bestimmeGeltungsRegimeArt2 .beideZdlInUnion .drittstaatWaehrung =
      .drittwaehrungTwoLegArt2Abs3 ∧
    -- 2. Doppelte Corporate-Opt-out-Asymmetrie Art. 38 PSD2 vs. Art. 4 Abs. 6 UAbs. 3 CBPR2:
    let b2bVergleich := vergleicheCorporateOptOutCbpr2VsPsd2 .sonstigerUnternehmer (some true)
    let kleinstVergleich := vergleicheCorporateOptOutCbpr2VsPsd2 .kleinstunternehmen (some true)
    let verbraucherVergleich := vergleicheCorporateOptOutCbpr2VsPsd2 .verbraucher (some true)
    b2bVergleich.psd2TitelIIIAbdingbar = .ja ∧
    b2bVergleich.cbpr2Art4Abs1Bis4Abdingbar = .nein ∧
    b2bVergleich.cbpr2Art4Abs5Und6Abdingbar = .ja ∧
    kleinstVergleich.psd2TitelIIIAbdingbar = .nein ∧
    kleinstVergleich.cbpr2Art4Abs5Und6Abdingbar = .ja ∧
    verbraucherVergleich.psd2TitelIIIAbdingbar = .nein ∧
    verbraucherVergleich.cbpr2Art4Abs5Und6Abdingbar = .nein ∧
    -- 3. Umleitung des veralteten PSD1-Verweises in Art. 3 Abs. 3 Satz 3 CBPR2:
    zielnormArt3Abs3Psd1Verweis 20180112 = "Art. 85 Abs. 1 RL 2007/64/EG (PSD1)" ∧
    zielnormArt3Abs3Psd1Verweis 20180113 =
      "Art. 109 RL (EU) 2015/2366 (PSD2, Zahlungsverkehrsausschuss via Art. 114 Umleitung)" ∧
    -- 4. ADR-Brücke Art. 10 CBPR2 × Art. 102 PSD2:
    adrBrueckeCbpr2VsPsd2Art102 .verbraucher (some true) = (.ja, true) ∧
    adrBrueckeCbpr2VsPsd2Art102 .kleinstunternehmen (some true) = (.ja, true) ∧
    adrBrueckeCbpr2VsPsd2Art102 .sonstigerUnternehmer (some true) = (.nein, true) := by
  decide

/-- **Live-Cross-Act-Satz 3 (CBPR2 Art. 3 × `EuLawLean.Zahlungskonten` PAD Art. 15–16 & Art. 18):**
    1. **Verbraucher mit unentgeltlichem Basiskonto (`0` Cent Inland):**
       PAD Art. 15 verbietet Wohnsitzdiskriminierung (`.ja`), PAD Art. 18 lässt `0` Cent zu (`.ja`),
       und **CBPR2 Art. 3 Abs. 1** überträgt diese Unentgeltlichkeit zwingend auf grenzüberschreitende
       Euro-Überweisungen (`0` Cent → `.nein` Verstoß, `1` Cent → `.ja` Verstoß!).
    2. **Verbraucher mit entgeltlichem Basiskonto (`200` Cent Inland):**
       PAD Art. 18 ist bei ungeklärter nationaler Angemessenheit ehrlich `.offen`; verlangt die
       Bank für die grenzüberschreitende Euro-Überweisung `350` Cent statt `200` Cent, liegt
       unabhängig von der PAD-Angemessenheitsprüfung ein klarer Verstoß gegen **CBPR2 Art. 3** (`.ja`) vor.
    3. **Unternehmenskonto (Nicht-Verbraucher):**
       PAD Art. 15 (`.nein`) und PAD Art. 16 (`basiskontoAnspruchArt16 = .nein`) greifen nicht,
       während **CBPR2 Art. 3 Abs. 1** auch juristische Personen uneingeschränkt schützt (`.ja`!). -/
theorem cross_act_cbpr2_vs_pad :
    let cbpr2BasisGeltung : GeltungsAnfrageArt1 :=
      { datum := 20260101
      , zdlKategorie := .psd2Art1Abs1Kategorie
      , zdlZahlerStaat := .mitgliedstaat .DE
      , zdlEmpfaengerStaat := .mitgliedstaat .AT
      , verarbeitungsArt := .elektronischVerarbeitet
      , waehrung := .euro
      , rechnungsVerhaeltnis := .fuerZahlungsdienstnutzer
      , beinhaltetWaehrungsumrechnung := false }
    let cbpr2Pruefung (entgeltGrenz entgeltInland : Cent) : Ergebnis :=
      entgeltGleichheitVerstossArt3 .teleologischHoechstgrenze
        { geltung := cbpr2BasisGeltung
        , entgeltArt := .direktesTransaktionsentgelt
        , entgeltGrenzueberschreitendCent := entgeltGrenz
        , entgeltEntsprechendeInlandszahlungCent := entgeltInland
        , entsprechendeInlandszahlungBestimmt := some true
        , zdlInNichtEuroMitgliedstaat := false
        , istGrenzueberschreitendeEuroEchtzeitueberweisung := false
        , art5bSepaZwingtZuNiedrigeremEntgelt := some false }
    let profilGratisBasiskonto : EntgeltBrueckeCbpr2VsPad :=
      { padArt15Verboten :=
          EuLawLean.Zahlungskonten.diskriminierungVerbotenArt15
            .systematischArt16Abs2Erweitert .kreditinstitut true
            .antragOderZugangSatz1 .unionsbuergerMitAufenthaltsrecht true .wohnsitz
      , padArt18InlandsEntgeltZulaessig :=
          EuLawLean.Zahlungskonten.basiskontoEntgeltZulaessigArt18 0 none
      , cbpr2Art3GrenzueberschreitendVerstoss := cbpr2Pruefung 1 0 }
    let profilEntgeltBasiskonto : EntgeltBrueckeCbpr2VsPad :=
      { profilGratisBasiskonto with
        padArt18InlandsEntgeltZulaessig :=
          EuLawLean.Zahlungskonten.basiskontoEntgeltZulaessigArt18 200 none
        cbpr2Art3GrenzueberschreitendVerstoss := cbpr2Pruefung 350 200 }
    let antragUnternehmen : EuLawLean.Zahlungskonten.BasiskontoAntragArt16 :=
      { istVerbraucher := false
      , aufenthalt := .unionsbuergerMitAufenthaltsrecht
      , wohnsitzStaat := some .AT
      , kreditinstitutMS := .DE
      , msVerlangtEchtesInteresse := false
      , echtesInteresseNachgewiesen := none
      , verstossGeldwaescheVorschriftenArt16Abs4 := some false
      , nurDrittstaatsSanktionslisteOhneEinzelbewertung := false
      , msErlaubtZweitkontoAblehnungArt16Abs5 := false
      , bereitsGleichwertigesKontoImSelbenMS := false
      , bestehendesKontoWirdGeschlossenErklaert := false
      , nationalerAblehnungsgrundArt16Abs6 := some false }
    -- 1. Unentgeltliches Basiskonto: PAD Art. 15 & 18 greifen, CBPR2 verbietet 1 Cent Aufpreis:
    profilGratisBasiskonto.padArt15Verboten = .ja ∧
    profilGratisBasiskonto.padArt18InlandsEntgeltZulaessig = .ja ∧
    cbpr2Pruefung 0 0 = .nein ∧
    profilGratisBasiskonto.cbpr2Art3GrenzueberschreitendVerstoss = .ja ∧
    -- 2. Entgeltliches Basiskonto: PAD Art. 18 `.offen`, CBPR2 Art. 3 Verstoß dennoch `.ja`:
    profilEntgeltBasiskonto.padArt18InlandsEntgeltZulaessig = .offen ∧
    profilEntgeltBasiskonto.cbpr2Art3GrenzueberschreitendVerstoss = .ja ∧
    -- 3. Unternehmenskonto: PAD Art. 15–16 greifen nicht, CBPR2 Art. 3 schützt voll:
    EuLawLean.Zahlungskonten.diskriminierungVerbotenArt15
      .systematischArt16Abs2Erweitert .kreditinstitut false
      .antragOderZugangSatz1 .unionsbuergerMitAufenthaltsrecht true .wohnsitz = .nein ∧
    EuLawLean.Zahlungskonten.basiskontoAnspruchArt16 antragUnternehmen = .nein ∧
    cbpr2Pruefung 350 50 = .ja := by
  decide

/-- **Live-Cross-Act-Satz 4 (CBPR2 Art. 3 & 13 × `EuLawLean.Geoblocking` Art. 5):**
    Beweist beide Trennrichtungen sowie die Wirkung des Art.-13-Opt-in (Schweden / SEK):
    1. **Bank / Zahlungsdienstleister (Finanzdienstleistung) bei grenzüberschreitender Euro- oder
       SEK-Zahlung (ab Tag 14 nach Amtsblatt-Veröffentlichung):** Geoblocking-VO Art. 5 Abs. 1 ist
       wegen der Bereichsausnahme des Art. 1 Abs. 3 (`finanzdienstleistung`) unanwendbar (`.nein`),
       während **CBPR2 Art. 3 Abs. 1 (Euro) und Abs. 2 i. V. m. Art. 13 (SEK)** vollen
       Entgeltschutz bieten (`.ja` Verstoß bei Aufpreis)!
    2. **Online-Händler akzeptiert Zahlungen in Nicht-Opt-in-Währung `PLN`:**
       Geoblocking-VO Art. 5 Abs. 1 verbietet diskriminierende Zahlungsbedingungen nach
       Kontostandort (`.ja`), während **CBPR2 Art. 3** mangels Euro- oder Opt-in-Währung
       **nicht** anwendbar ist (`cbpr2Art3Anwendbar = false`, Verstoß `.nein`)! -/
theorem cross_act_cbpr2_vs_geoblocking :
    let geltungGeoBank : EuLawLean.Geoblocking.GeltungsAnfrage :=
      { taetigkeit := .finanzdienstleistung
      , kundenKategorie := .verbraucher (.mitgliedstaat .SE) (.mitgliedstaat .SE)
      , erwerbInnerhalbDerUnion := true
      , verwendungszweck := .ausschliesslichEndnutzung
      , anbieterSitz := .mitgliedstaat .DE
      , reinInlaendischerSachverhalt := false
      , stichtag := 20260101 }
    let anfrageGeoArt5Bank : EuLawLean.Geoblocking.ZahlungsAnfrageArt5 :=
      { geltung := geltungGeoBank
      , zahlungsart := .ueberweisung
      , akzeptierteMethodeMarkeUndKategorie := true
      , authentifizierungPsd2Erfuellt := some true
      , akzeptierteWaehrung := true
      , unterschiedlicheZahlungsbedingungen := true
      , grund := .standortZahlungskonto (.mitgliedstaat .SE) }
    let anfrageGeoArt5HaendlerPln : EuLawLean.Geoblocking.ZahlungsAnfrageArt5 :=
      { anfrageGeoArt5Bank with
        geltung := { geltungGeoBank with taetigkeit := .allgemeineWareOderDienstleistung }
        grund := .standortZahlungskonto (.mitgliedstaat .PL) }
    let cbpr2GeltungSek : GeltungsAnfrageArt1 :=
      { datum := 20260101
      , zdlKategorie := .psd2Art1Abs1Kategorie
      , zdlZahlerStaat := .mitgliedstaat .SE
      , zdlEmpfaengerStaat := .mitgliedstaat .DE
      , verarbeitungsArt := .elektronischVerarbeitet
      , waehrung := .optInEuLandeswaehrung .SE "SEK" true 14
      , rechnungsVerhaeltnis := .fuerZahlungsdienstnutzer
      , beinhaltetWaehrungsumrechnung := false }
    let cbpr2GeltungPln : GeltungsAnfrageArt1 :=
      { cbpr2GeltungSek with
        zdlZahlerStaat := .mitgliedstaat .PL
        waehrung := .sonstigeEuLandeswaehrung .PL "PLN" }
    let machCbpr2Entgelt (g : GeltungsAnfrageArt1) : Ergebnis :=
      entgeltGleichheitVerstossArt3 .teleologischHoechstgrenze
        { geltung := g
        , entgeltArt := .direktesTransaktionsentgelt
        , entgeltGrenzueberschreitendCent := 500
        , entgeltEntsprechendeInlandszahlungCent := 0
        , entsprechendeInlandszahlungBestimmt := some true
        , zdlInNichtEuroMitgliedstaat := true
        , istGrenzueberschreitendeEuroEchtzeitueberweisung := false
        , art5bSepaZwingtZuNiedrigeremEntgelt := some false }
    let vergleichBankSek : SchutzVergleichCbpr2VsGeoblocking :=
      { geoblockingArt5Verboten :=
          EuLawLean.Geoblocking.zahlungsdiskriminierungVerbotenArt5Abs1
            .wortlautAusschliesslich anfrageGeoArt5Bank
      , cbpr2Art3Anwendbar := allgemeinerGeltungsbereichArt1Abs2UAbs1 cbpr2GeltungSek
      , cbpr2Art3Verstoss := machCbpr2Entgelt cbpr2GeltungSek }
    let vergleichHaendlerPln : SchutzVergleichCbpr2VsGeoblocking :=
      { geoblockingArt5Verboten :=
          EuLawLean.Geoblocking.zahlungsdiskriminierungVerbotenArt5Abs1
            .wortlautAusschliesslich anfrageGeoArt5HaendlerPln
      , cbpr2Art3Anwendbar := allgemeinerGeltungsbereichArt1Abs2UAbs1 cbpr2GeltungPln
      , cbpr2Art3Verstoss := machCbpr2Entgelt cbpr2GeltungPln }
    -- Richtung 1: Bank / Opt-in SEK (ab Tag 14) -> Geoblocking `.nein`, CBPR2 `.ja`:
    vergleichBankSek.geoblockingArt5Verboten = .nein ∧
    vergleichBankSek.cbpr2Art3Anwendbar = true ∧
    vergleichBankSek.cbpr2Art3Verstoss = .ja ∧
    -- Richtung 2: Händler / Nicht-Opt-in PLN -> Geoblocking `.ja`, CBPR2 `.nein`:
    vergleichHaendlerPln.geoblockingArt5Verboten = .ja ∧
    vergleichHaendlerPln.cbpr2Art3Anwendbar = false ∧
    vergleichHaendlerPln.cbpr2Art3Verstoss = .nein := by
  decide

/-- **Live-Cross-Act-Satz 5 (CBPR2 × `EuLawLean.Verbandsklagen`, Anhang I Nr. (30) × Art. 15 UAbs. 2
    CBPR2 × `bestimmeRegimeArt22`):**
    1. **Gesetzliche Verweisumleitung (Art. 15 UAbs. 2 CBPR2 & Anhang II):** Anhang I **Nr. (30)**
       RL (EU) 2020/1828 nennt statisch die gesamte VO (EG) Nr. 924/2009 — seit dem `20210819`
       leitet Art. 15 UAbs. 2 CBPR2 sowohl Art. 3 (Entgeltgleichheit) als auch Art. 3a → **Art. 4**
       und Art. 3b → **Art. 5** (Währungsumrechnungstransparenz) vollständig auf die VO (EU)
       2021/1230 um!
    2. **Live-Stichtagskante `20230624` vs. `20230625`** über `Verbandsklagen.bestimmeRegimeArt22`.
    3. **Durchsetzungsasymmetrie Verbraucher vs. Kleinstunternehmen:** Für Verbraucher greifen
       sowohl ADR (Art. 10 CBPR2) als auch die unionsrechtliche Verbandsklage (`.ja`, selbst bei
       vor Klageerhebung eingestellten Verstößen); für **Kleinstunternehmen** (juristische Person)
       greift zwar ADR nach Art. 10 Abs. 3 CBPR2 (`.ja`), aber **keine** unionsrechtliche
       Verbandsklage nach Art. 3 Nr. 1 RL (EU) 2020/1828 (`.nein`)! -/
theorem cross_act_cbpr2_vs_verbandsklagen :
    let verbraucher : EuLawLean.Verbandsklagen.VerbraucherLageArt3Nr1 := ⟨true, some true⟩
    let kleinstGmbH : EuLawLean.Verbandsklagen.VerbraucherLageArt3Nr1 := ⟨false, some false⟩
    cbpr2AnhangINummerVerbandsklagen = 30 ∧
    -- 1. Vollständige Umleitung über Art. 15 UAbs. 2 CBPR2 (Art. 3 sowie Art. 4–5):
    zielnormVerweisAufVo924Art15 .art3_1 20210819 = some "Art. 3 Abs. 1 VO (EU) 2021/1230" ∧
    zielnormVerweisAufVo924Art15 .art3a 20210819 = some "Art. 4 VO (EU) 2021/1230" ∧
    zielnormVerweisAufVo924Art15 .art3b 20210819 = some "Art. 5 VO (EU) 2021/1230" ∧
    -- 2. Live-Stichtagskante Art. 22 Verbandsklagen-RL (`20230624` vs. `20230625`):
    cbpr2VerbandsklagePruefung 20230624 (some true) verbraucher (some true) .fortdauernd =
      (.altesRegimeRL2009_22, .ja) ∧
    cbpr2VerbandsklagePruefung 20230625 (some true) verbraucher (some true) .fortdauernd =
      (.neuesRegimeRL2020_1828, .ja) ∧
    cbpr2VerbandsklagePruefung 20260101 (some true) verbraucher (some true)
      .vorKlageerhebungEingestellt = (.neuesRegimeRL2020_1828, .ja) ∧
    -- 3. Durchsetzungsasymmetrie Kleinstunternehmen (ADR `.ja`, Verbandsklage `.nein`):
    adrZugangAnspruchArt10 .kleinstunternehmen true (some true) = .ja ∧
    cbpr2VerbandsklagePruefung 20260101 (some true) kleinstGmbH (some true) .fortdauernd =
      (.neuesRegimeRL2020_1828, .nein) ∧
    -- 4. Ungeklärte Kollektivinteressen bleiben ehrlich `.offen`:
    cbpr2VerbandsklagePruefung 20260101 (some true) verbraucher none .fortdauernd =
      (.neuesRegimeRL2020_1828, .offen) := by
  decide

end EuLawLean.CBPR2
