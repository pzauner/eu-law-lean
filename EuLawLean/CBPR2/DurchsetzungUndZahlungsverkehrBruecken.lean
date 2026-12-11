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
  PSD2 vs. Art. 1 Abs. 2 UAbs. 2 CBPR2; Status des veralteten PSD1-Verweises in Art. 3 Abs. 3
  Satz 3 CBPR2 ohne Anhang-II-Nachfolgenorm in der PSD2; materielle ADR-Brücke Art. 10 CBPR2 ×
  Art. 102 i. V. m. Art. 61 Abs. 2–3 und Art. 107 Abs. 1 PSD2).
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
  2021/1230 einschließlich Art. 3 sowie Art. 4–5 über **Art. 15 UAbs. 2 CBPR2** und Anhang II;
  Anhang I der Vorgänger-RL 2009/22/EG führte weder die VO (EG) Nr. 924/2009 noch die CBPR2 auf,
  sodass der unionsrechtliche Anhang-I-Anwendungsbereich ausschließlich für ab dem **25. 6. 2023**
  erhobene Klagen unter `Verbandsklagen.bestimmeRegimeArt22` eröffnet ist! Hinweis: Nr. (31) ist
  die Reifenkennzeichnungs-VO (EG) Nr. 1222/2009).

Quellen- und Systembefunde in Kapitel Durchsetzung & Brücken:
* **Verbandsklagen-RL Anhang I Nr. (30) (nicht Nr. (31)!) & statischer Altverweis auf VO (EG)
  Nr. 924/2009:** Die konsolidierte Fassung `02020L1828-20260802` führt die Vorgängerverordnung
  (EG) Nr. 924/2009 unter **Nr. (30)** vollständig auf (ohne Beschränkung auf einzelne Artikel),
  während Nr. (31) die VO (EG) Nr. 1222/2009 (Reifenkennzeichnung) ist. Über **Art. 15 UAbs. 2
  VO (EU) 2021/1230** i. V. m. Anhang II wird der Verweis auf die gesamte VO (EU) 2021/1230
  (einschl. Art. 3 und Art. 4–5, da Art. 3a–3b bereits durch VO (EU) 2019/518 in die VO 924/2009
  eingefügt waren) umgeleitet; wirksam für das Unions-Verbandsklagenregime ab **25. 6. 2023**
  (Art. 22 Abs. 1 RL (EU) 2020/1828), da Anhang I der RL 2009/22/EG weder VO 924/2009 noch CBPR2
  enthielt (weitergehendes nationales Recht bleibt gesondert zu beurteilen).
* **Persönliche und gegnerbezogene Durchsetzungsasymmetrie zwischen Beschwerde (Art. 9), ADR
  (Art. 10 Abs. 1 & 3) und Verbandsklage (RL (EU) 2020/1828):**
  - Art. 9 Abs. 1 CBPR2: Beschwerderecht für alle ZDN und andere interessierte Parteien wegen
    mutmaßlicher Verstöße von **Zahlungsdienstleistern**.
  - Art. 10 Abs. 1 & Abs. 3 CBPR2: ADR ausschließlich für Streitigkeiten zwischen ZDN und **ihren
    Zahlungsdienstleistern** (nicht gegen unabhängige Nicht-ZDL-DCC-Anbieter!), grundsätzlich für
    alle ZDN, mit mitgliedstaatlicher Beschränkungsoption auf **Verbraucher oder Kleinstunternehmen**.
  - Verbandsklagen-RL Art. 3 Nr. 1: ausschließlich **Verbraucher** (weder Kleinstunternehmen noch
    sonstige Unternehmen genießen unionsrechtlichen Verbandsklageschutz).
* **Doppelte Corporate-Opt-out-Asymmetrie CBPR2 Art. 4 Abs. 6 UAbs. 3 vs. PSD2 Art. 38 Abs. 1–2:**
  - Gegenüber sonstigen Unternehmen erlaubt Art. 38 Abs. 1 PSD2 die Abbedingung des gesamten
    Titels III PSD2 (inkl. Art. 45, 52, 59), während Art. 4 Abs. 6 UAbs. 3 CBPR2 nur Abs. 5–6
    freigibt und Abs. 1–4, 7 (sowie Art. 5) zwingend belässt.
  - Gegenüber **Kleinstunternehmen** erlaubt Art. 38 Abs. 2 PSD2 den Mitgliedstaaten eine
    Verbrauchergleichstellung (Sperre des PSD2-Opt-out), während Art. 4 Abs. 6 UAbs. 3 CBPR2
    keine Gleichstellungsoption für Kleinstunternehmen vorsieht!

Modelliert und bewiesen (genauer Nachweisumfang der Durchsetzungsfunktionen):
* **Wörtlich zitiert (Belegumfang Art. 8–12):** Art. 8 (Behördenbenennung, Änderungsmitteilung,
  Überwachungs- und Durchsetzungsauftrag), Art. 9 Abs. 1–2 (Beschwerderecht, Vorbehalt des
  gerichtlichen Rechtswegs, behördlicher ADR-Hinweis), Art. 10 Abs. 1–3 (ADR-Pflicht für
  ZDN–ZDL-Streitigkeiten, Notifizierung von Änderungen, Beschränkungsoption), Art. 11
  (grenzüberschreitende Zusammenarbeit) und Art. 12 (Sanktionsrahmen und Änderungsnotifizierung).
* **Als Entscheidungsfunktionen modelliert und in `art8_bis_art12_durchsetzung` formal bewiesen:**
  1. Beschwerdeberechtigung wegen mutmaßlicher ZDL-Verstöße (`beschwerdeBerechtigtArt9Abs1`,
     Art. 9 Abs. 1),
  2. persönlicher und streitgegnerbezogener ADR-Zugang (`adrZugangAnspruchArt10`, Art. 10 Abs. 1
     & 3 einschl. ZDL-Gegnervoraussetzung und Beschränkungsoption auf Verbraucher/Kleinstunternehmen),
  3. Pflicht zur grenzüberschreitenden Zusammenarbeit (`grenzueberschreitendeZusammenarbeitPflichtArt11`,
     Art. 11),
  4. dreiwertige Prüfung der drei Sanktionskriterien wirksam/verhältnismäßig/abschreckend
     (`sanktionsRegelungKonformArt12`, Art. 12 Satz 2).
* **Fünf Live-Cross-Act-Brücken** mit direkten Aufrufen gegen `EuLawLean.SEPA`, `EuLawLean.PSD2`,
  `EuLawLean.Zahlungskonten`, `EuLawLean.Geoblocking` und `EuLawLean.Verbandsklagen`.

Nicht als Entscheidungsfunktionen modelliert (nur wörtlich belegt bzw. offen gehalten):
* Mitgliedstaatliche Organisations-, Vollzugs- und Kommissions-Notifizierungspflichten aus Art. 8,
  Art. 10 Abs. 2, Art. 10 Abs. 3 Satz 2 und Art. 12 Satz 1 & 3 sowie der gerichtliche
  Rechtswegvorbehalt und behördliche ADR-Hinweis nach Art. 9 Abs. 2.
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

/-- Art. 10 Abs. 1 und Abs. 3 i. V. m. Art. 16 CBPR2: Hat der Zahlungsdienstnutzer Zugang zu dem
    außergerichtlichen Beschwerde- und Rechtsbehelfsverfahren (ADR) für CBPR2-Streitigkeiten?
    * **Zeitliche Geltung (Art. 16 CBPR2):** Art. 10 VO (EU) 2021/1230 gilt erst ab dem
      **19. August 2021** (`20210819`); vor dem 19. 8. 2021 galt die Vorgängernorm **Art. 11
      VO (EG) Nr. 924/2009** (vgl. Entsprechungstabelle in Anhang II CBPR2). Bei `datum < 20210819`
      ergibt Art. 10 CBPR2 daher `.nein`!
    * **Streitgegner-Voraussetzung (Art. 10 Abs. 1 Satz 1):** Erfasst sind ausschließlich
      Streitigkeiten zwischen Zahlungsdienstnutzern und **ihren Zahlungsdienstleistern**
      (`streitgegnerIstZdlDesNutzers = true`). Bei Streitigkeiten gegen unabhängige
      DCC-Drittanbieter ohne ZDL-Eigenschaft (Art. 59 Abs. 2 PSD2 / Art. 4 Abs. 1, 3, 4, 7 CBPR2)
      besteht kein unionsrechtlicher ADR-Anspruch nach Art. 10 Abs. 1 (→ `.nein`)!
    * Ohne nationale Beschränkung (`msBeschraenktAufVerbraucherUndKleinst = some false`): alle ZDN.
    * Mit nationaler Beschränkung nach Art. 10 Abs. 3 (`some true`): nur Verbraucher und
      Kleinstunternehmen (nicht sonstige Unternehmen!).
    * Bei ungeklärter nationaler Umsetzung (`none`): für Verbraucher und Kleinstunternehmen stets
      `.ja`, für sonstige Unternehmen ehrlich `.offen`. -/
def adrZugangAnspruchArt10 (nutzer : NutzerStatusArt2)
    (streitigkeitAusCbpr2 : Bool)
    (streitgegnerIstZdlDesNutzers : Bool)
    (msBeschraenktAufVerbraucherUndKleinst : Option Bool)
    (datum : DatumZahl := stichtagInkrafttretenCbpr2Art16) : Ergebnis :=
  if !cbpr2ZeitlichInKraftArt16 datum || !streitigkeitAusCbpr2 || !streitgegnerIstZdlDesNutzers then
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

/-- Ausdrücklich auf ganze **Eurocent** normierter Entgeltbetrag für Euro-Überweisungen (SEPA
    Art. 5b). Verhindert durch den eigenen Typ die Verwechslung von Eurocent mit
    Fremdwährungs-Untereinheiten (z. B. polnischen Grosz). -/
structure Eurocent where
  cent : Nat
deriving DecidableEq, Repr

/-- **Verlustfreier rationaler Eurocent-Betrag** (`zaehler / nenner` Eurocent, ohne
    Centbruchteil-Abschneidung!). Bewahrt bei der Umrechnung von Inlandsentgelten aus
    Nicht-Euro-Landeswährungen (z. B. `10,03 PLN` bei `4 PLN/EUR` = `1_003 / 4 = 250,75 EUR-Cent`)
    den exakten Wert für nachgelagerte Kreuzprodukt-Rechtsvergleiche. -/
structure EurocentExakt where
  zaehler : Nat
  nenner : Nat := 1
deriving DecidableEq, Repr

/-- Wandelt einen ganzzahligen `Eurocent`-Betrag verlustfrei in `EurocentExakt` (`cent / 1`) um. -/
def Eurocent.zuExakt (e : Eurocent) : EurocentExakt :=
  ⟨e.cent, 1⟩

/-- Exakter Kreuzprodukt-Vergleich ohne Rundung oder Centbruchteil-Abschneidung:
    Ist `a < b` (für `b.nenner > 0`)? Äquivalent zu `a.cent * b.nenner < b.zaehler`. -/
def eurocentKleinerAlsExakt (a : Eurocent) (b : EurocentExakt) : Bool :=
  b.nenner > 0 && a.cent * b.nenner < b.zaehler

/-- Exakter Kreuzprodukt-Vergleich ohne Rundung oder Centbruchteil-Abschneidung:
    Ist `a = b` (für `b.nenner > 0`)? Äquivalent zu `a.cent * b.nenner = b.zaehler`. -/
def eurocentGleichExakt (a : Eurocent) (b : EurocentExakt) : Bool :=
  b.nenner > 0 && a.cent * b.nenner == b.zaehler

/-- Rechnet ein Inlandsentgelt in der kleinsten Einheit einer Nicht-Euro-Landeswährung (z. B.
    `1_000` Grosz = `10,00 PLN` oder `1_003` Grosz = `10,03 PLN`) über einen ganzzahligen
    Vergleichskurs (`kursLandesProEur / kursSkala`, z. B. `4 / 1` für `4 PLN/EUR` oder
    `400 / 100`) **verlustfrei** als gekürzten rationalen Bruch **`EurocentExakt`** um — **ohne**
    Centbruchteile vor dem rechtlichen Vergleich abzuschneiden (`none` bei Kurs `0` oder
    `kursSkala = 0`).
    Beispiele:
    * `1_000` Grosz (`10,00 PLN`) bei `4 PLN/EUR` → `some ⟨250, 1⟩` (exakt `250 EUR-Cent`).
    * `1_003` Grosz (`10,03 PLN`) bei `4 PLN/EUR` → `some ⟨1_003, 4⟩` (exakt `250,75 EUR-Cent`). -/
def rechneInlandsentgeltInEurocent (inlandsentgeltKleinsteEinheit : Nat)
    (kursLandesProEur kursSkala : Nat) : Option EurocentExakt :=
  if kursLandesProEur == 0 || kursSkala == 0 then
    none
  else
    let num := inlandsentgeltKleinsteEinheit * kursSkala
    let den := kursLandesProEur
    let g := Nat.gcd num den
    some ⟨num / g, den / g⟩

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
    Nicht-Euro-Mitgliedstaat (z. B. Polen → Deutschland) **ohne jede Centbruchteil-Abschneidung**
    über exakte ganzzahlige Kreuzprodukt- bzw. Hauptnenner-Arithmetik:
    * `entgeltVerlangt`: tatsächlich erhobenes Entgelt für die Euro-Echtzeitüberweisung (`Eurocent`).
    * `entgeltStandardEuro`: Entgelt für eine entsprechende Standard-Euro-Überweisung (`Eurocent`,
      Vergleichsmaßstab nach SEPA Art. 5b Abs. 1).
    * `entgeltInlandsEchtzeitUmgerechnet`: verlustfrei in **`Option EurocentExakt`** umgerechnetes
      Entgelt für eine entsprechende inländische Echtzeitüberweisung in Landeswährung (z. B. direkt
      aus `rechneInlandsentgeltInEurocent`; `10,03 PLN` bei `4 PLN/EUR` = `some ⟨1_003, 4⟩` =
      exakt `250,75 EUR-Cent`, `kurs = 0` → `none` → ehrlich `.offen` auf CBPR2-Seite!).
    * Art. 5b Abs. 1 verpflichtet den Nicht-Euro-MS-ZDL erst ab `SEPA.stichtagPflichtArt5b
      .nichtEuroMitgliedstaat` (`20270109`) zu einem niedrigeren Entgelt, sofern exakt
      `entgeltStandardEuro.cent * inland.nenner < inland.zaehler` (`eurocentKleinerAlsExakt`)!
    * Für die Live-Prüfung `entgeltGleichheitVerstossArt3` werden beide Beträge verlustfrei auf den
      gemeinsamen Nenner `inland.nenner > 0` skaliert (`entgeltVerlangt.cent * inland.nenner` vs.
      `inland.zaehler`), sodass selbst Bruchteil-Abweichungen (z. B. `250 EUR-Cent` vs.
      `250,75 EUR-Cent`) unter strenger Gleichheitslesart exakt erkannt werden! -/
def pruefeKollisionCbpr2VsSepaArt5b (datum : DatumZahl)
    (entgeltVerlangt entgeltStandardEuro : Eurocent)
    (entgeltInlandsEchtzeitUmgerechnet : Option EurocentExakt) :
    KollisionsProfilCbpr2VsSepaArt5b :=
  let sepaAnfrage : EuLawLean.SEPA.EntgeltAnfrageArt5b :=
    { gebiet := .nichtEuroMitgliedstaat
    , datum := datum
    , entgeltEchtzeitCent := entgeltVerlangt.cent
    , entgeltStandardCent := entgeltStandardEuro.cent
    , entsprechendeArt := some true }
  let sepaVerstoss := EuLawLean.SEPA.entgeltVerstossArt5bAbs1 sepaAnfrage
  let cbpr2Geltung : GeltungsAnfrageArt1 :=
    { datum := datum
    , zdlKategorie := .psd2Art1Abs1Kategorie
    , zdlZahlerStaat := .mitgliedstaat .PL
    , zdlEmpfaengerStaat := .mitgliedstaat .DE
    , verarbeitungsArt := .elektronischVerarbeitet
    , waehrung := .euro
    , rechnungsVerhaeltnis := .fuerZahlungsdienstnutzer
    , beinhaltetWaehrungsumrechnung := false }
  let cbpr2Anfrage : EntgeltGleichheitsAnfrageArt3 :=
    match entgeltInlandsEchtzeitUmgerechnet with
    | some inland =>
      if inland.nenner > 0 then
        -- Verlustfreier Kreuzprodukt-Vergleich: zwingt SEPA Art. 5b zu einem niedrigeren Entgelt?
        let sepaZwingtNiedriger : Bool :=
          datum ≥ EuLawLean.SEPA.stichtagPflichtArt5b .nichtEuroMitgliedstaat &&
          eurocentKleinerAlsExakt entgeltStandardEuro inland
        { geltung := cbpr2Geltung
        , entgeltArt := .direktesTransaktionsentgelt
        , entgeltGrenzueberschreitendCent := entgeltVerlangt.cent * inland.nenner
        , entgeltEntsprechendeInlandszahlungCent := inland.zaehler
        , entsprechendeInlandszahlungBestimmt := some true
        , zdlInNichtEuroMitgliedstaat := true
        , istGrenzueberschreitendeEuroEchtzeitueberweisung := true
        , art5bSepaZwingtZuNiedrigeremEntgelt := some sepaZwingtNiedriger }
      else
        { geltung := cbpr2Geltung
        , entgeltArt := .direktesTransaktionsentgelt
        , entgeltGrenzueberschreitendCent := entgeltVerlangt.cent
        , entgeltEntsprechendeInlandszahlungCent := 0
        , entsprechendeInlandszahlungBestimmt := none
        , zdlInNichtEuroMitgliedstaat := true
        , istGrenzueberschreitendeEuroEchtzeitueberweisung := true
        , art5bSepaZwingtZuNiedrigeremEntgelt :=
            if datum < EuLawLean.SEPA.stichtagPflichtArt5b .nichtEuroMitgliedstaat then
              some false
            else
              none }
    | none =>
      { geltung := cbpr2Geltung
      , entgeltArt := .direktesTransaktionsentgelt
      , entgeltGrenzueberschreitendCent := entgeltVerlangt.cent
      , entgeltEntsprechendeInlandszahlungCent := 0
      , entsprechendeInlandszahlungBestimmt := none
      , zdlInNichtEuroMitgliedstaat := true
      , istGrenzueberschreitendeEuroEchtzeitueberweisung := true
      , art5bSepaZwingtZuNiedrigeremEntgelt :=
          if datum < EuLawLean.SEPA.stichtagPflichtArt5b .nichtEuroMitgliedstaat then
            some false
          else
            none }
  { sepaArt5bVerstoss := sepaVerstoss
  , cbpr2Art3Abs5Aktiv := art3Abs5AusnahmeGreift cbpr2Anfrage
  , cbpr2Art3StrengVerstoss := entgeltGleichheitVerstossArt3 .wortlautStrikteGleichheit cbpr2Anfrage }

/-- Direkte verlustfreie Kollisionsprüfung **CBPR2 Art. 3 Abs. 1 & 5 × SEPA Art. 5b** ausgehend
    vom Inlandsentgelt in der kleinsten Einheit der Nicht-Euro-Landeswährung (z. B. Grosz) und dem
    Wechselkurs `kursLandesProEur / kursSkala` (`kurs = 0` → CBPR2 ehrlich `.offen`). -/
def pruefeKollisionCbpr2VsSepaArt5bMitKurs (datum : DatumZahl)
    (entgeltVerlangt entgeltStandardEuro : Eurocent)
    (inlandsentgeltKleinsteEinheit kursLandesProEur kursSkala : Nat) :
    KollisionsProfilCbpr2VsSepaArt5b :=
  pruefeKollisionCbpr2VsSepaArt5b datum entgeltVerlangt entgeltStandardEuro
    (rechneInlandsentgeltInEurocent inlandsentgeltKleinsteEinheit kursLandesProEur kursSkala)

/-! ## Live-Cross-Act-Brücke 2: CBPR2 Art. 3–5 & 10 × `EuLawLean.PSD2` (Art. 2, 3o, 38, 45/52/59, 61, 102, 107, 114–115) -/

/-- Rechtlicher Status des historischen PSD1-Verweises in **Art. 3 Abs. 3 Satz 3 CBPR2**
    („gemäß Artikel 85 Absatz 1 der Richtlinie 2007/64/EG eingesetzten Zahlungsverkehrsausschusses“). -/
inductive ZielnormArt3Abs3Psd1Verweis where
  /-- Vor dem PSD2-Aufhebungsstichtag (`< 20180113`): unmittelbare Geltung des Art. 85 Abs. 1
      RL 2007/64/EG (PSD1). -/
  | aktivArt85Abs1Psd1
  /-- Ab dem **13. Januar 2018** (`≥ 20180113`, Art. 114 PSD2): RL 2007/64/EG ist aufgehoben;
      **Anhang II PSD2 enthält für Art. 85 Abs. 1 PSD1 keinen Entsprechungseintrag** (Art. 109
      PSD2 regelt Übergangsbestimmungen für Zahlungsinstitute entsprechend Art. 88 PSD1 — keine
      Nachfolgenorm des Zahlungsverkehrsausschusses!). Die Kommission führt den Ausschuss
      faktisch auf seiner historischen Errichtungsgrundlage fort. -/
  | aufgehobenOhneAnhangIINachfolgenormInPsd2
deriving DecidableEq, Repr

/-- Stichtagsabhängiger Status des historischen PSD1-Verweises in **Art. 3 Abs. 3 Satz 3 CBPR2**
    gekoppelt mit dem Live-Anwendungsstichtag `EuLawLean.PSD2.psd2ZeitlichAnwendbarArt115`
    (`20180113`). -/
def zielnormArt3Abs3Psd1Verweis (datum : DatumZahl) : ZielnormArt3Abs3Psd1Verweis :=
  if EuLawLean.PSD2.psd2ZeitlichAnwendbarArt115 datum then
    .aufgehobenOhneAnhangIINachfolgenormInPsd2
  else
    .aktivArt85Abs1Psd1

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

/-- Materielle Prüfung des alternativen Streitbeilegungsanspruchs nach **Art. 102 Abs. 1 i. V. m.
    Art. 61 Abs. 2–3 und Art. 115 PSD2**:
    * Zeitlich ab `EuLawLean.PSD2.psd2ZeitlichAnwendbarArt115 datum` (`20180113`),
    * sachlich für Streitigkeiten aus Titel III oder IV PSD2 (`streitigkeitAusPsd2TitelIIIoderIV`)
      zwischen einem Zahlungsdienstnutzer und einem **Zahlungsdienstleister** (`streitgegnerIstZdl`;
      nicht gegen unabhängige Nicht-ZDL-DCC-Anbieter!),
    * persönlich stets für **Verbraucher** (`.ja`),
    * für **sonstige Unternehmer** abhängig von der mitgliedstaatlichen Ausschlussoption des
      **Art. 61 Abs. 2 PSD2** (`msSchliesstNichtVerbraucherAusArt61Abs2`),
    * für **Kleinstunternehmen** abhängig vom Zusammenspiel des Art. 61 Abs. 2 mit der
      Verbrauchergleichstellungsoption des **Art. 61 Abs. 3 PSD2** (`msGleichstellungKleinstArt61Abs3`). -/
def psd2Art102AdrZugang (datum : DatumZahl) (nutzer : NutzerStatusArt2)
    (streitigkeitAusPsd2TitelIIIoderIV : Bool)
    (streitgegnerIstZdl : Bool)
    (msSchliesstNichtVerbraucherAusArt61Abs2 : Option Bool)
    (msGleichstellungKleinstArt61Abs3 : Option Bool) : Ergebnis :=
  if !EuLawLean.PSD2.psd2ZeitlichAnwendbarArt115 datum ||
     !streitigkeitAusPsd2TitelIIIoderIV ||
     !streitgegnerIstZdl then
    .nein
  else
    match nutzer with
    | .verbraucher => .ja
    | .sonstigerUnternehmer => ergebnisNicht (vonOption msSchliesstNichtVerbraucherAusArt61Abs2)
    | .kleinstunternehmen =>
      ergebnisOder
        (ergebnisNicht (vonOption msSchliesstNichtVerbraucherAusArt61Abs2))
        (vonOption msGleichstellungKleinstArt61Abs3)
    | .ungeklaert =>
      match msSchliesstNichtVerbraucherAusArt61Abs2 with
      | some false => .ja
      | _ => .offen

/-- Vergleichendes ADR-Zugangsprofil zwischen **CBPR2 Art. 10 Abs. 1 & 3** und
    **PSD2 Art. 102 Abs. 1 i. V. m. Art. 61 Abs. 2–3 und Art. 107 Abs. 1**. -/
structure AdrVergleichCbpr2VsPsd2 where
  /-- CBPR2 Art. 10 Abs. 1 & 3: ADR-Zugang für CBPR2-Streitigkeit mit eigenem ZDL. -/
  cbpr2Art10AdrZugang : Ergebnis
  /-- PSD2 Art. 102 Abs. 1 i. V. m. Art. 61 Abs. 2–3: ADR-Zugang für Titel-III/IV-Streitigkeit
      mit einem ZDL. -/
  psd2Art102AdrZugang : Ergebnis
  /-- Live-Prüfung aus `EuLawLean.PSD2`: Beide nationalen Öffnungsklauseln (Art. 61 Abs. 2 und 3)
      stehen im Vollharmonisierungs-Ausnahmekatalog des Art. 107 Abs. 1 PSD2. -/
  psd2Art61OptionenInArt107Liste : Bool
deriving DecidableEq, Repr

/-- **Materielle ADR-Brücke Art. 10 CBPR2 × Art. 102 i. V. m. Art. 61 Abs. 2–3 PSD2:**
    Bewertet auf beiden Seiten die tatsächlichen materiellen Voraussetzungen (Streitgegenstand,
    ZDL-Gegnervoraussetzung, Nutzerstatus, nationale Beschränkungs- bzw. Gleichstellungsoptionen
    sowie beidseitige zeitliche Geltung) statt bloßer Zitat-Metadaten!
    * **Zeitliche Geltung beider Rechtsakte:**
      - **CBPR2 Art. 10:** gilt erst ab dem **19. August 2021** (`20210819`, Art. 16 CBPR2; vor dem
        19. 8. 2021 galt die Vorgängernorm **Art. 11 VO (EG) Nr. 924/2009**, vgl. Anhang II CBPR2).
        Am `20210818` liefert die Brücke für bejahte sachliche Voraussetzungen + Verbraucher +
        eigenen ZDL daher `(.nein, .ja)`, ab `20210819` `(.ja, .ja)`.
      - **PSD2 Art. 102:** gilt ab dem **13. Januar 2018** (`20180113`, Art. 115 PSD2).
    * Gegenüber einem unabhängigen Nicht-ZDL-DCC-Anbieter (`streitgegnerIstZdlDesNutzers = false`)
      greift weder Art. 10 CBPR2 noch Art. 102 PSD2 (`.nein` / `.nein`).
    * Bei einem **Kleinstunternehmen** im Streit mit seinem ZDL schützt Art. 10 Abs. 3 CBPR2
      zwingend (`.ja`), während Art. 61 Abs. 2 PSD2 ohne nationale Gleichstellung nach Art. 61
      Abs. 3 PSD2 den PSD2-ADR-Zugang ausschließen kann (`.nein`). -/
def adrBrueckeCbpr2VsPsd2Art102 (datum : DatumZahl) (nutzer : NutzerStatusArt2)
    (streitigkeitAusCbpr2 : Bool)
    (streitigkeitAusPsd2TitelIIIoderIV : Bool)
    (streitgegnerIstZdlDesNutzers : Bool)
    (msBeschraenktCbpr2AdrArt10Abs3 : Option Bool)
    (msSchliesstNichtVerbraucherAusPsd2Art61Abs2 : Option Bool)
    (msGleichstellungKleinstPsd2Art61Abs3 : Option Bool) : AdrVergleichCbpr2VsPsd2 :=
  { cbpr2Art10AdrZugang :=
      adrZugangAnspruchArt10 nutzer streitigkeitAusCbpr2 streitgegnerIstZdlDesNutzers
        msBeschraenktCbpr2AdrArt10Abs3 datum
  , psd2Art102AdrZugang :=
      psd2Art102AdrZugang datum nutzer streitigkeitAusPsd2TitelIIIoderIV
        streitgegnerIstZdlDesNutzers
        msSchliesstNichtVerbraucherAusPsd2Art61Abs2
        msGleichstellungKleinstPsd2Art61Abs3
  , psd2Art61OptionenInArt107Liste :=
      EuLawLean.PSD2.inArt107Abs1Vorbehaltsliste .art61Abs2_adrNichtVerbraucher &&
      EuLawLean.PSD2.inArt107Abs1Vorbehaltsliste .art61Abs3_kleinstunternehmenTitelIV }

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

/-- Live-Prüfung der unionsrechtlichen Verbandsklage-Eröffnung nach Anhang I für Verstöße gegen
    **VO (EU) 2021/1230** (sowohl Art. 3 Entgeltgleichheit als auch Art. 4–5
    Währungsumrechnungstransparenz über die gesetzliche Verweisumleitung des **Art. 15 UAbs. 2
    CBPR2** und Anhang II auf Anhang I **Nr. (30)** RL (EU) 2020/1828), kombiniert mit dem
    Live-Zeitregime nach `Verbandsklagen.bestimmeRegimeArt22`:
    * **Neues Regime ab 25. Juni 2023 (`20230625`, `.neuesRegimeRL2020_1828`):** Anhang I Nr. (30)
      RL (EU) 2020/1828 eröffnet den unionsrechtlichen Anwendungsbereich (`normInAnhangI := true`).
    * **Altes Regime bis 24. Juni 2023 (`≤ 20230624`, `.altesRegimeRL2009_22`):** Anhang I der
      RL 2009/22/EG führte **weder** die VO (EG) Nr. 924/2009 **noch** die VO (EU) 2021/1230 auf
      (`normInAnhangI := false` → unionsrechtlich `.nein`; weitergehendes nationales Recht bleibt
      gesondert zu beurteilen!). -/
def cbpr2VerbandsklagePruefung (klageErhebungsDatum : DatumZahl)
    (unternehmerVerstoss : Option Bool)
    (betroffenePerson : EuLawLean.Verbandsklagen.VerbraucherLageArt3Nr1)
    (kollektivinteressenBetroffen : Option Bool)
    (zeitstatus : EuLawLean.Verbandsklagen.VerstossZeitstatus) :
    EuLawLean.Verbandsklagen.AnwendbaresVerbandsklagenRegime × Ergebnis :=
  let regime := EuLawLean.Verbandsklagen.bestimmeRegimeArt22 klageErhebungsDatum
  let inAnhangIDesRegimes : Bool :=
    match regime with
    | .neuesRegimeRL2020_1828 => true  -- Anhang I Nr. (30) RL (EU) 2020/1828 via Art. 15 UAbs. 2 CBPR2
    | .altesRegimeRL2009_22 => false   -- Anhang I RL 2009/22/EG listete weder VO (EG) Nr. 924/2009 noch CBPR2
  let verbraucherOk := EuLawLean.Verbandsklagen.istVerbraucherArt3Nr1 betroffenePerson
  let lage : EuLawLean.Verbandsklagen.AnwendungsbereichLageArt2 :=
    { verstossDurchUnternehmer := unternehmerVerstoss
    , normInAnhangI := inAnhangIDesRegimes
    , kollektivinteressenVerbraucherBetroffenOderBedroht := kollektivinteressenBetroffen
    , zeitstatus := zeitstatus
    , nationaleAusdehnungErwG18 := false }
  (regime, ergebnisUnd verbraucherOk (EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2 lage))

/-! ## Beweise: Art. 8–12 und fünf Live-Cross-Act-Theoreme -/

/-- Art. 9 Abs. 1, Art. 10 Abs. 1 & 3 (i. V. m. Art. 16 Stichtag `20210819`), Art. 11 und Art. 12
    Satz 2 CBPR2:
    Beschwerderecht (ZDN und Verbände wegen mutmaßlicher ZDL-Verstöße), ADR-Zugang einschließlich
    Stichtag `20210818` vs. `20210819`, Streitgegner-Voraussetzung (`Art. 10 Abs. 1`: nur gegen
    eigene ZDL, **nicht** gegen unabhängige Nicht-ZDL-DCC-Anbieter!) und nationaler
    Beschränkungsoption (`Art. 10 Abs. 3`), grenzüberschreitende Zusammenarbeit (`Art. 11`) sowie
    dreiwertige Sanktionskriterien (`Art. 12`). -/
theorem art8_bis_art12_durchsetzung :
    beschwerdeBerechtigtArt9Abs1 (.zahlungsdienstnutzer .sonstigerUnternehmer) true = true ∧
    beschwerdeBerechtigtArt9Abs1 .andereInteressiertePartei true = true ∧
    beschwerdeBerechtigtArt9Abs1 .andereInteressiertePartei false = false ∧
    -- Art. 10 Abs. 1 & 3 i. V. m. Art. 16: Stichtagskante 18. 8. 2021 (Vorgängernorm Art. 11 VO 924/2009)
    -- vs. 19. 8. 2021 (CBPR2 in Kraft), ZDL-Gegner und nationale Beschränkung:
    adrZugangAnspruchArt10 .verbraucher true true (some false) 20210818 = .nein ∧
    adrZugangAnspruchArt10 .verbraucher true true (some false) 20210819 = .ja ∧
    adrZugangAnspruchArt10 .verbraucher true true (some true) = .ja ∧
    adrZugangAnspruchArt10 .kleinstunternehmen true true (some true) = .ja ∧
    adrZugangAnspruchArt10 .sonstigerUnternehmer true true (some true) = .nein ∧
    adrZugangAnspruchArt10 .sonstigerUnternehmer true true (some false) = .ja ∧
    adrZugangAnspruchArt10 .sonstigerUnternehmer true true none = .offen ∧
    adrZugangAnspruchArt10 .verbraucher true false (some false) = .nein ∧
    adrZugangAnspruchArt10 .kleinstunternehmen true false (some false) = .nein ∧
    -- Art. 11: Grenzüberschreitende Zusammenarbeit nur bei verschiedenen Mitgliedstaaten:
    grenzueberschreitendeZusammenarbeitPflichtArt11 true .DE .PL = true ∧
    grenzueberschreitendeZusammenarbeitPflichtArt11 true .DE .DE = false ∧
    -- Art. 12: Sanktionskriterien ehrlich dreiwertig:
    sanktionsRegelungKonformArt12 (some true) (some true) (some true) = .ja ∧
    sanktionsRegelungKonformArt12 (some true) none (some true) = .offen ∧
    sanktionsRegelungKonformArt12 (some true) (some false) (some true) = .nein := by
  decide

/-- **Live-Cross-Act-Satz 1 (CBPR2 Art. 3 Abs. 1 & 5 × `EuLawLean.SEPA` Art. 5b Abs. 1–3):**
    Alle Entgelte werden verlustfrei über exakte Kreuzprodukt-Arithmetik in **`Eurocent` /
    `EurocentExakt`** verglichen (keine Abschneidung von Centbruchteilen!):
    1. **Normkollision (Standard-Euro `⟨50⟩`, umgerechnete Inlands-Echtzeitüberweisung `⟨200, 1⟩`):**
       - Am `20270108` (vor Nicht-Euro-Stichtag): `SEPA.entgeltVerstossArt5bAbs1` noch nicht aktiv
         (`.nein` selbst bei `⟨200⟩`); daher Art. 3 Abs. 5 CBPR2 noch `.nein` — `⟨200⟩` zulässig,
         `⟨50⟩` verstößt unter strenger Wortlautlesart gegen Art. 3 Abs. 1 CBPR2 (`.ja`).
       - Am `20270109` (ab Nicht-Euro-Stichtag): SEPA Art. 5b verbietet `⟨200⟩` (`.ja`) und
         erzwingt `≤ ⟨50⟩` — dadurch aktiviert sich **Art. 3 Abs. 5 CBPR2** (`.ja`), sodass `⟨50⟩`
         sowohl SEPA Art. 5b (`.nein`) als auch CBPR2 Art. 3 (`.nein`) einhält.
    2. **Verlustfreie Währungsumrechnung ohne Centbruchteil-Abschneidung:**
       - `10 PLN` (`1_000` Grosz bei `4 PLN/EUR` = `some ⟨250, 1⟩` = exakt `250 EUR-Cent`) vs.
         `300 / 300 EUR-Cent`: `(.nein, .nein, .ja)`; vs. `250 / 300`: `(.nein, .nein, .nein)`;
         vs. `249 / 249`: `(.nein, .ja, .nein)`.
       - **`10,03 PLN` (`1_003` Grosz bei `4 PLN/EUR` = `some ⟨1_003, 4⟩` = exakt `250,75 EUR-Cent`):**
         - Bei `250 EUR-Cent` Standard- und `250 EUR-Cent` Echtzeitüberweisung am `20270109` greift
           **Art. 3 Abs. 5 CBPR2** (`cbpr2Art3Abs5Aktiv = .ja`, weil `250 < 250,75`!).
         - Bei `251 EUR-Cent` Standard- und `250 EUR-Cent` verlangter Echtzeitüberweisung greift
           Art. 3 Abs. 5 **nicht** (`251 > 250,75`), und unter strenger Gleichheitslesart wird die
           Bruchteil-Abweichung `250 ≠ 250,75` ehrlich als Verstoß (`.ja`) erkannt!
       - Ungültiger Kurs `0`: `rechneInlandsentgeltInEurocent` liefert `none`, die Kollisionsprüfung
         liefert für CBPR2 ehrlich `.offen` (`⟨.nein, .offen, .offen⟩`).
    3. **Art. 5b Abs. 2 SEPA-VO (VoP-Unentgeltlichkeit):** Beidseitige Kante `0` vs. `1` Cent ab
       `20270109` im Nicht-Euro-Mitgliedstaat (`20250109` im Euro-Mitgliedstaat). -/
theorem cross_act_cbpr2_vs_sepa_art5b :
    let vorStichtag200 := pruefeKollisionCbpr2VsSepaArt5b 20270108 ⟨200⟩ ⟨50⟩ (some ⟨200, 1⟩)
    let vorStichtag50 := pruefeKollisionCbpr2VsSepaArt5b 20270108 ⟨50⟩ ⟨50⟩ (some ⟨200, 1⟩)
    let abStichtag200 := pruefeKollisionCbpr2VsSepaArt5b 20270109 ⟨200⟩ ⟨50⟩ (some ⟨200, 1⟩)
    let abStichtag50 := pruefeKollisionCbpr2VsSepaArt5b 20270109 ⟨50⟩ ⟨50⟩ (some ⟨200, 1⟩)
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
    -- 2b. Exakte Umrechnung 10 PLN (= 1_000 Grosz) bei 4 PLN/EUR = 250 EUR-Cent:
    rechneInlandsentgeltInEurocent 1_000 4 1 = some ⟨250, 1⟩ ∧
    pruefeKollisionCbpr2VsSepaArt5bMitKurs 20270109 ⟨300⟩ ⟨300⟩ 1_000 4 1 = ⟨.nein, .nein, .ja⟩ ∧
    pruefeKollisionCbpr2VsSepaArt5bMitKurs 20270109 ⟨250⟩ ⟨300⟩ 1_000 4 1 = ⟨.nein, .nein, .nein⟩ ∧
    pruefeKollisionCbpr2VsSepaArt5bMitKurs 20270109 ⟨249⟩ ⟨249⟩ 1_000 4 1 = ⟨.nein, .ja, .nein⟩ ∧
    -- 2c. Keine Centbruchteil-Abschneidung: 10,03 PLN (= 1_003 Grosz) bei 4 PLN/EUR = 250,75 EUR-Cent!
    rechneInlandsentgeltInEurocent 1_003 4 1 = some ⟨1_003, 4⟩ ∧
    pruefeKollisionCbpr2VsSepaArt5bMitKurs 20270109 ⟨250⟩ ⟨250⟩ 1_003 4 1 = ⟨.nein, .ja, .nein⟩ ∧
    pruefeKollisionCbpr2VsSepaArt5bMitKurs 20270109 ⟨250⟩ ⟨251⟩ 1_003 4 1 = ⟨.nein, .nein, .ja⟩ ∧
    -- 2d. Kurs 0 bleibt ehrlich `none` / `.offen`:
    rechneInlandsentgeltInEurocent 1_000 0 1 = none ∧
    pruefeKollisionCbpr2VsSepaArt5bMitKurs 20270109 ⟨250⟩ ⟨250⟩ 1_000 0 1 = ⟨.nein, .offen, .offen⟩ ∧
    -- 3. Art. 5b Abs. 2 SEPA-VO (VoP-Unentgeltlichkeit im Euro- und Nicht-Euro-MS):
    EuLawLean.SEPA.vopEntgeltVerstossArt5bAbs2 .euroMitgliedstaat 20250109 0 = false ∧
    EuLawLean.SEPA.vopEntgeltVerstossArt5bAbs2 .euroMitgliedstaat 20250109 1 = true ∧
    EuLawLean.SEPA.vopEntgeltVerstossArt5bAbs2 .nichtEuroMitgliedstaat 20270108 1 = false ∧
    EuLawLean.SEPA.vopEntgeltVerstossArt5bAbs2 .nichtEuroMitgliedstaat 20270109 1 = true := by
  decide

/-- Universeller Verlustfreiheitssatz für die Währungsumrechnung (`rechneInlandsentgeltInEurocent`):
    Bei positivem Wechselkurs (`kursLandesProEur > 0`, `kursSkala > 0`) stimmen die exakten
    Kreuzprodukt-Vergleiche (`eurocentKleinerAlsExakt`, `eurocentGleichExakt`) nach Kürzung exakt
    mit den ungekürzten Kreuzprodukten (`a.cent * kursLandesProEur < inlandsentgelt * kursSkala`
    bzw. `=`) überein — es findet keinerlei Centbruchteil-Abschneidung statt! -/
theorem cross_act_cbpr2_sepa_kreuzprodukt_verlustfrei
    (a : Eurocent) (inlandsentgelt kursLandesProEur kursSkala : Nat)
    (hkurs : kursLandesProEur > 0) (hskala : kursSkala > 0) :
    ∃ e : EurocentExakt,
      rechneInlandsentgeltInEurocent inlandsentgelt kursLandesProEur kursSkala = some e ∧
      (eurocentKleinerAlsExakt a e = true ↔
        a.cent * kursLandesProEur < inlandsentgelt * kursSkala) ∧
      (eurocentGleichExakt a e = true ↔
        a.cent * kursLandesProEur = inlandsentgelt * kursSkala) := by
  have hK : kursLandesProEur ≠ 0 := by omega
  have hS : kursSkala ≠ 0 := by omega
  let num := inlandsentgelt * kursSkala
  let g := Nat.gcd num kursLandesProEur
  have hgPos : 0 < g := Nat.gcd_pos_of_pos_right num hkurs
  have hDvdNum : g ∣ num := Nat.gcd_dvd_left num kursLandesProEur
  have hDvdDen : g ∣ kursLandesProEur := Nat.gcd_dvd_right num kursLandesProEur
  have hNumEq : num / g * g = num := Nat.div_mul_cancel hDvdNum
  have hDenEq : kursLandesProEur / g * g = kursLandesProEur := Nat.div_mul_cancel hDvdDen
  have hDenDivPos : 0 < kursLandesProEur / g := by
    apply Nat.pos_of_ne_zero
    intro hZero
    rw [hZero, Nat.zero_mul] at hDenEq
    omega
  refine ⟨⟨num / g, kursLandesProEur / g⟩, ?_, ?_, ?_⟩
  · simp [rechneInlandsentgeltInEurocent, hK, hS, num, g]
  · simp only [eurocentKleinerAlsExakt, Bool.and_eq_true, decide_eq_true_eq, hDenDivPos, true_and]
    constructor
    · intro hlt
      have hmul : a.cent * (kursLandesProEur / g) * g < (num / g) * g :=
        Nat.mul_lt_mul_of_pos_right hlt hgPos
      rwa [Nat.mul_assoc, hDenEq, hNumEq] at hmul
    · intro hlt
      have hmul : a.cent * (kursLandesProEur / g) * g < (num / g) * g := by
        rwa [Nat.mul_assoc, hDenEq, hNumEq]
      exact Nat.lt_of_mul_lt_mul_right hmul
  · simp only [eurocentGleichExakt, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, hDenDivPos, true_and]
    constructor
    · intro heq
      have hmul : a.cent * (kursLandesProEur / g) * g = (num / g) * g :=
        congrArg (· * g) heq
      rwa [Nat.mul_assoc, hDenEq, hNumEq] at hmul
    · intro heq
      have hmul : a.cent * (kursLandesProEur / g) * g = (num / g) * g := by
        rwa [Nat.mul_assoc, hDenEq, hNumEq]
      exact Nat.eq_of_mul_eq_mul_right hgPos hmul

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
    3. **Historischer PSD1-Verweis in Art. 3 Abs. 3 Satz 3 CBPR2 (ohne Anhang-II-Nachfolgenorm):**
       Schaltet am PSD2-Aufhebungsstichtag `20180112` vs. `20180113` von `.aktivArt85Abs1Psd1` auf
       `.aufgehobenOhneAnhangIINachfolgenormInPsd2` um (Art. 109 PSD2 entspricht Art. 88 PSD1!).
    4. **Materielle ADR-Brücke Art. 10 CBPR2 × Art. 102 i. V. m. Art. 61 Abs. 2–3 PSD2:**
       - **Beidseitige Stichtagsprüfung:** Vor dem `19. 8. 2021` (`20210818`, als noch die
         Vorgängernorm Art. 11 VO (EG) Nr. 924/2009 galt) liefert die Brücke für Verbraucher +
         eigenen ZDL `(.nein, .ja)`, ab `20210819` `(.ja, .ja)`! (Und PSD2 schaltet am
         `20180112` vs. `20180113` von `.nein` auf `.ja`.)
       - Verbraucher vs. eigener ZDL (ab `20210819`): beidseitig `.ja`.
       - Kleinstunternehmen vs. eigener ZDL bei Nicht-Verbraucher-Ausschluss ohne Art.-61-Abs.-3-
         Gleichstellung: CBPR2 `.ja`, PSD2 `.nein` (mit Gleichstellung beidseitig `.ja`).
       - Unabhängiger Nicht-ZDL-DCC-Anbieter als Streitgegner: beidseitig `.nein`! -/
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
    -- 3. Historischer PSD1-Verweis in Art. 3 Abs. 3 Satz 3 CBPR2 (ohne Anhang-II-Nachfolgenorm):
    zielnormArt3Abs3Psd1Verweis 20180112 = .aktivArt85Abs1Psd1 ∧
    zielnormArt3Abs3Psd1Verweis 20180113 = .aufgehobenOhneAnhangIINachfolgenormInPsd2 ∧
    -- 4. Materielle ADR-Brücke Art. 10 CBPR2 × Art. 102 i. V. m. Art. 61 Abs. 2–3 PSD2:
    let adrVorCbpr2Stichtag :=
      adrBrueckeCbpr2VsPsd2Art102 20210818 .verbraucher true true true
        (some true) (some true) (some false)
    let adrAbCbpr2Stichtag :=
      adrBrueckeCbpr2VsPsd2Art102 20210819 .verbraucher true true true
        (some true) (some true) (some false)
    let adrVerbraucherZdl :=
      adrBrueckeCbpr2VsPsd2Art102 20260101 .verbraucher true true true
        (some true) (some true) (some false)
    let adrKleinstOhnePsd2Gleichstellung :=
      adrBrueckeCbpr2VsPsd2Art102 20260101 .kleinstunternehmen true true true
        (some true) (some true) (some false)
    let adrKleinstMitPsd2Gleichstellung :=
      adrBrueckeCbpr2VsPsd2Art102 20260101 .kleinstunternehmen true true true
        (some true) (some true) (some true)
    let adrUnternehmerBeschraenkt :=
      adrBrueckeCbpr2VsPsd2Art102 20260101 .sonstigerUnternehmer true true true
        (some true) (some true) (some false)
    let adrGegenUnabhaengigenDcc :=
      adrBrueckeCbpr2VsPsd2Art102 20260101 .verbraucher true true false
        (some false) (some false) (some true)
    adrVorCbpr2Stichtag = ⟨.nein, .ja, true⟩ ∧
    adrAbCbpr2Stichtag = ⟨.ja, .ja, true⟩ ∧
    adrVerbraucherZdl = ⟨.ja, .ja, true⟩ ∧
    adrKleinstOhnePsd2Gleichstellung = ⟨.ja, .nein, true⟩ ∧
    adrKleinstMitPsd2Gleichstellung = ⟨.ja, .ja, true⟩ ∧
    adrUnternehmerBeschraenkt = ⟨.nein, .nein, true⟩ ∧
    adrGegenUnabhaengigenDcc = ⟨.nein, .nein, true⟩ ∧
    psd2Art102AdrZugang 20180112 .verbraucher true true (some false) (some false) = .nein ∧
    psd2Art102AdrZugang 20180113 .verbraucher true true (some false) (some false) = .ja := by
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
    2. **Live-Stichtagskante `20230624` vs. `20230625`** über `Verbandsklagen.bestimmeRegimeArt22`:
       Anhang I der Vorgänger-RL 2009/22/EG listete weder VO (EG) Nr. 924/2009 noch CBPR2, sodass
       am `20230624` im Altregime unionsrechtlich **`.nein`** gilt; erst ab dem **`25. Juni 2023`**
       (`20230625`) eröffnet Anhang I Nr. (30) RL (EU) 2020/1828 das Unions-Verbandsklagenregime
       (`.ja`, auch für vor Klageerhebung eingestellte Verstöße)!
    3. **Durchsetzungsasymmetrie Verbraucher vs. Kleinstunternehmen (und Nicht-ZDL-DCC):**
       - Für **Kleinstunternehmen** im Streit mit ihrem **ZDL** greift ADR nach Art. 10 Abs. 3
         CBPR2 (`.ja`), aber keine unionsrechtliche Verbandsklage nach Art. 3 Nr. 1 RL (EU)
         2020/1828 (`.nein`).
       - Im Streit mit einem unabhängigen **Nicht-ZDL-DCC-Anbieter** greift für ein
         Kleinstunternehmen weder Art. 10 CBPR2 (`.nein`) noch die Unions-Verbandsklage (`.nein`)! -/
theorem cross_act_cbpr2_vs_verbandsklagen :
    let verbraucher : EuLawLean.Verbandsklagen.VerbraucherLageArt3Nr1 := ⟨true, some true⟩
    let kleinstGmbH : EuLawLean.Verbandsklagen.VerbraucherLageArt3Nr1 := ⟨false, some false⟩
    cbpr2AnhangINummerVerbandsklagen = 30 ∧
    -- 1. Vollständige Umleitung über Art. 15 UAbs. 2 CBPR2 (Art. 3 sowie Art. 4–5):
    zielnormVerweisAufVo924Art15 .art3_1 20210819 = some "Art. 3 Abs. 1 VO (EU) 2021/1230" ∧
    zielnormVerweisAufVo924Art15 .art3a 20210819 = some "Art. 4 VO (EU) 2021/1230" ∧
    zielnormVerweisAufVo924Art15 .art3b 20210819 = some "Art. 5 VO (EU) 2021/1230" ∧
    -- 2. Live-Stichtagskante Art. 22 Verbandsklagen-RL (`20230624` `.nein` vs. `20230625` `.ja`):
    cbpr2VerbandsklagePruefung 20230624 (some true) verbraucher (some true) .fortdauernd =
      (.altesRegimeRL2009_22, .nein) ∧
    cbpr2VerbandsklagePruefung 20230625 (some true) verbraucher (some true) .fortdauernd =
      (.neuesRegimeRL2020_1828, .ja) ∧
    cbpr2VerbandsklagePruefung 20260101 (some true) verbraucher (some true)
      .vorKlageerhebungEingestellt = (.neuesRegimeRL2020_1828, .ja) ∧
    -- 3. Durchsetzungsasymmetrie Kleinstunternehmen (gegen ZDL: ADR `.ja`, Verbandsklage `.nein`;
    --    gegen unabhängigen Nicht-ZDL-DCC-Anbieter: beides `.nein`!):
    adrZugangAnspruchArt10 .kleinstunternehmen true true (some true) = .ja ∧
    adrZugangAnspruchArt10 .kleinstunternehmen true false (some true) = .nein ∧
    cbpr2VerbandsklagePruefung 20260101 (some true) kleinstGmbH (some true) .fortdauernd =
      (.neuesRegimeRL2020_1828, .nein) ∧
    -- 4. Ungeklärte Kollektivinteressen bleiben ehrlich `.offen`:
    cbpr2VerbandsklagePruefung 20260101 (some true) verbraucher none .fortdauernd =
      (.neuesRegimeRL2020_1828, .offen) := by
  decide

end EuLawLean.CBPR2
