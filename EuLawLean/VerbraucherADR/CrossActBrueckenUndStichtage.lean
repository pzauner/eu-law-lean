import EuLawLean.VerbraucherADR.GeltungVerfahrenUndQualitaet
import EuLawLean.VerbraucherADR.InformationspflichtenUndReform2025
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen
import EuLawLean.CPC.AnhangUndDurchsetzungsbruecken
import EuLawLean.Zahlungskonten.DurchsetzungUndZahlungsverkehrBruecken
import EuLawLean.PSD2.SicherheitUndDurchsetzung
import EuLawLean.RomI.SchutzvertraegeUndEingriff

/-!
# Verbraucher-ADR-Richtlinie: Vollständige Stichtagsarchitektur und fünf Live-Cross-Act-Brücken (RL 2013/11/EU × RL (EU) 2025/2647 × VO (EU) 2024/3228 × Verbandsklagen × CPC × PAD × PSD2 × Rom I)

Rechtsakte und Fassungen:
* **Verbraucher-ADR-RL 2013/11/EU:** Erstfassung `32013L0011` (ABl. L 165 vom 18. 6. 2013, S. 63;
  Umsetzung 9. 7. 2015) und konsolidierte Fassung vom 20. 9. 2028 (`02013L0011-20280920`).
* **ADR-Modernisierungs-RL (EU) 2025/2647:** `32025L2647` (ABl. L, 2025/2647, 30. 12. 2025;
  Inkrafttreten 19. 1. 2026, Kommissionsinstrument 20. 4. 2026, Umsetzung & Kontaktstellenmeldung
  20. 3. 2028, Anwendung 20. 9. 2028).
* **ODR-Aufhebungs-VO (EU) 2024/3228:** `32024R3228` (ABl. L, 2024/3228, 30. 12. 2024;
  Inkrafttreten & CPC-Streichung Nr. 22 am 19. 1. 2025, Beschwerdeschluss 20. 3. 2025, Aufhebung
  VO (EU) Nr. 524/2013 & Datenlöschung am 20. 7. 2025).
* **Fünf Live-Cross-Act-Brücken mit echten Funktionsaufrufen:**
  1. **Verbandsklagen-RL (`02020L1828-20260802`):** `EuLawLean.Verbandsklagen.*` — Anhang I
     **Nr. (43)** (`RL 2013/11/EU: Artikel 13`) und Anhang I **Nr. (44)** (`VO 524/2013: Artikel 14`,
     formelle Streichung erst zum `20. 9. 2028` durch Art. 4 RL (EU) 2025/2647).
  2. **CPC-VO (`02017R2394-20260912`):** `EuLawLean.CPC.*` — Anhang **Nr. 21** (`RL 2013/11/EU:
     Artikel 13`) und vorzeitige Streichung von Anhang **Nr. 22** (`VO 524/2013`) am `19. 1. 2025`.
  3. **Zahlungskonten-RL / PAD (`32014L0092`):** `EuLawLean.Zahlungskonten.*` — Art. 24 i. V. m.
     ErwG 52 (vorvertraglicher ADR-Zugang ohne Vertragsschluss, z. B. Basiskonto-Ablehnung, vs.
     Vertragsschlussbindung in Art. 2 Abs. 1 RL 2013/11/EU auch nach der Reform 2025!).
  4. **PSD2 (`02015L2366-20250117`):** `EuLawLean.PSD2.*` — Art. 102 Abs. 1 (zwingende
     ADR-Anwendbarkeit auf ZDL → Befreiung von Art. 5 Abs. 9 UAbs. 3 Buchst. a!) & zweistufige
     Fristenstaffelung `15`/`35` Arbeitstage (Art. 101 Abs. 2 PSD2) + `90` Kalendertage (Art. 8
     Buchst. e ADR-RL).
  5. **Rom-I-VO (`02008R0593-20080724`):** `EuLawLean.RomI.*` — Art. 6 Abs. 1–2 und Abs. 4
     (Schutzuntergrenze in Art. 11 Abs. 1 Buchst. b RL 2013/11/EU nur bei *auferlegten* Lösungen
     und Fortwirkung der Art.-6-Abs.-4-Ausnahmen wie Einzelflug / reine Auslandsdienstleistung
     vs. Pauschalreise-Gegenausnahme; zudem Ausrichtungsanknüpfung für Drittlandunternehmer nach
     Art. 4 Abs. 1 Buchst. fa und Art. 5 Abs. 1a UAbs. 3 n. F.).

Quellen- und Systembefunde aus den Cross-Act-Brücken:
* **Durchsetzungslücke bei der neuen 20-Arbeitstage-Antwortpflicht (Art. 5 Abs. 9 n. F.):**
  Sowohl **Verbandsklagen-RL Anhang I Nr. (43)** als auch **CPC-VO Anhang Nr. 21** erfassen
  ausdrücklich **ausschließlich Artikel 13** der RL 2013/11/EU! RL (EU) 2025/2647 streicht in
  Art. 4 lediglich Anhang I Nr. (44) (ODR-VO) und ergänzt weder Verbandsklagen Anhang I Nr. (43)
  noch CPC-Anhang Nr. 21 (und auch nicht Art. 21 RL 2013/11/EU) um die neu geschaffene
  Antwortpflicht des Art. 5 Abs. 9. Systematisches Ignorieren von AS-Einladungen bleibt daher
  sowohl von unionsrechtlichen Verbandsklagen als auch vom CPC-Durchsetzungsnetz ausgeschlossen.
* **Dreifacher ODR-Zeitbruch (`20250119` → `20250320` → `20250720` → `20280920`):**
  1. CPC-Anhang Nr. 22 gestrichen am `19. 1. 2025` (6 Monate *vor* materieller ODR-Aufhebung);
  2. OS-Beschwerdeeinreichung endet am `20. 3. 2025` (4 Monate *vor* Aufhebung der ODR-Linkpflicht);
  3. ODR-VO aufgehoben am `20. 7. 2025`;
  4. Richtlinienverweise in Verbandsklagen Anhang I Nr. (44), Pauschalreise-RL Art. 7 Abs. 2
     Buchst. g (`32015L2302`) und ADR-RL Art. 5 Abs. 2 Buchst. e (`32013L0011`) werden erst **38
     Monate später** am `20. 9. 2028` bereinigt (Art. 1, 2 und 4 i. V. m. Art. 5 Abs. 1 UAbs. 2
     RL (EU) 2025/2647).
* **Vorvertragliche Schutzasymmetrie (PAD Art. 24 / ErwG 52 vs. ADR-RL Art. 2 Abs. 1 n. F.):**
  Während die Zahlungskonten-RL (Art. 24, ErwG 52) Verbrauchern auch bei Ablehnung eines
  Basiskontoantrags (also *ohne* Vertragsschluss) Zugang zu RL-2013/11-konformen AS-Stellen
  sichert, greift der horizontale Mindestgeltungsbereich der RL 2013/11/EU Art. 2 Abs. 1 selbst
  nach der Reform 2025 nur dann, wenn tatsächlich ein Vertrag geschlossen wurde.
* **Fortwirkung der Rom-I-Art.-6-Abs.-4-Ausnahmen in ADR Art. 11 Abs. 1 Buchst. b:**
  Weil Art. 11 Abs. 1 Buchst. b RL 2013/11/EU den zwingenden Verbraucherschutz bei auferlegten
  Lösungen im Kollisionsfall daran knüpft, dass das Vertragsrecht „gemäß Artikel 6 Absätze 1 und 2
  der Verordnung (EG) Nr. 593/2008 bestimmt wird“, fallen vom Ausnahmenkatalog des Art. 6 Abs. 4
  Rom-I-VO erfasste Verträge (z. B. grenzübergreifende Einzelflüge oder reine
  Auslands-Hotelleistungen) aus der Art.-11-Abs.-1-Buchst.-b-Garantie heraus — wohingegen
  Pauschalreisen über die Gegenausnahme in Art. 6 Abs. 4 Buchst. b Rom-I-VO geschützt bleiben.

Nicht modelliert:
* Art. 3 RL (EU) 2025/2647 (Änderung des Art. 5 Buchst. b der Omnibus-RL (EU) 2019/2161 — kein
  eigenes Paket auf `main`, aber zeitlich in der Stichtagsarchitektur verortet).
* Mitgliedstaatliche Freiwilligkeitserweiterungen über den unionsrechtlichen Mindeststandard
  hinaus (Art. 2 Abs. 3 RL 2013/11/EU, ErwG 18 Verbandsklagen-RL).
-/

namespace EuLawLean.VerbraucherADR

open EuLawLean

/-! ## Vollständige Stichtagskette (`20130708` bis `20280920`) -/

/-- Inkrafttreten der RL 2013/11/EU (20. Tag nach ABl. L 165 vom 18. 6. 2013, Art. 27):
    **8. Juli 2013**. -/
def stichtagInkrafttretenAdr2013 : DatumZahl := 20130708

/-- Umsetzungs- und Anwendungsstichtag der RL 2013/11/EU (Art. 25 Abs. 1, Art. 24 Abs. 1):
    **9. Juli 2015**. -/
def stichtagUmsetzungAdr2013 : DatumZahl := 20150709

/-- Erste Übermittlung der nationalen AS-Stellen-Listen an die Kommission (Art. 24 Abs. 2):
    **9. Januar 2016**. -/
def stichtagErsteListeAdr2016 : DatumZahl := 20160109

/-- Inkrafttreten der ADR-Modernisierungs-RL (EU) 2025/2647 (20. Tag nach ABl. L vom
    30. 12. 2025, Art. 6): **19. Januar 2026**. -/
def stichtagInkrafttretenReform2025 : DatumZahl := 20260119

/-- Vollständige zeitliche Phase der Verbraucher-ADR- und ODR-Architektur. -/
inductive AdrGesamtPhase where
  /-- Vor dem 9. 7. 2015: Umsetzungsfrist der RL 2013/11/EU noch nicht abgelaufen. -/
  | vorUmsetzung2015
  /-- 9. 7. 2015 bis 18. 1. 2025: Erstfassung RL 2013/11/EU + regulärer ODR-Betrieb + CPC Nr. 22. -/
  | erstfassungMitOdrVollbetrieb
  /-- 19. 1. 2025 bis 19. 3. 2025: CPC Nr. 22 bereits vorzeitig gestrichen, ODR-Plattform aber
      noch voll offen für neue Beschwerden! -/
  | cpcNr22GestrichenOdrNochOffen
  /-- 20. 3. 2025 bis 19. 7. 2025: ODR-Beschwerdeeinreichung geschlossen, VO 524/2013 und
      Art.-14-Linkpflicht aber noch in Kraft! -/
  | odrAbwicklungOhneNeueBeschwerden
  /-- 20. 7. 2025 bis 19. 4. 2026: ODR aufgehoben/gelöscht, aber weder Kommissionsinstrument noch
      RL-2025/2647-Anwendung in Kraft; Altverweise in Richtlinien bestehen fort. -/
  | postOdrVorKommissionsInstrument
  /-- 20. 4. 2026 bis 19. 9. 2028: Kommissionsinstrument nach Art. 20 Abs. 8 fällig, aber
      Mitgliedstaaten müssen RL (EU) 2025/2647 erst bis 20. 3. 2028 umsetzen und ab 20. 9. 2028
      anwenden; Verbandsklagen Anhang I Nr. (44) & Pauschalreise Art. 7(2)(g) noch unbereinigt. -/
  | zwischenKommissionsInstrumentUndReform2028
  /-- Ab 20. 9. 2028: Volle Anwendung der modernisierten RL 2013/11/EU (`02013L0011-20280920`)
      sowie Bereinigung von Verbandsklagen Anhang I Nr. (44), Pauschalreise Art. 7(2)(g) und
      RL-95/46-Verweisen. -/
  | modernisiertAb20280920
deriving DecidableEq, Repr

/-- Ordnet jedem Kalenderdatum (`YYYYMMDD`) seine exakte Phase im ADR- und ODR-Gesamtregime zu. -/
def adrGesamtPhaseAmDatum (datum : DatumZahl) : AdrGesamtPhase :=
  if datum < stichtagUmsetzungAdr2013 then .vorUmsetzung2015
  else if datum < stichtagOdrAufhebungsVOInkrafttreten then .erstfassungMitOdrVollbetrieb
  else if datum < stichtagOdrBeschwerdeSchluss then .cpcNr22GestrichenOdrNochOffen
  else if datum < stichtagOdrAufhebungUndLoeschung then .odrAbwicklungOhneNeueBeschwerden
  else if datum < stichtagKommissionsInstrumentArt20Abs8 then .postOdrVorKommissionsInstrument
  else if datum < stichtagAnwendungReform2025 then .zwischenKommissionsInstrumentUndReform2028
  else .modernisiertAb20280920

/-! ## Wörtliche Zitate für Stichtage und Cross-Act-Anker -/

def adr_art24_1_2_und_25_1 : Zitat := zitat "32013L0011" "Art. 25 Abs. 1"
  "Die Mitgliedstaaten setzen die erforderlichen Rechts- oder Verwaltungsvorschriften in Kraft, \
  um dieser Richtlinie spätestens am 9. Juli 2015 nachzukommen."

def adr_art24_2_liste : Zitat := zitat "32013L0011" "Art. 24 Abs. 2"
  "Bis zum 9. Januar 2016 übermitteln die Mitgliedstaaten der Kommission die erste Liste gemäß \
  Artikel 20 Absatz 2."

def reform2025_art2_pauschalreise : Zitat := zitat "32025L2647" "Art. 2"
  "Artikel 7 Absatz 2 Buchstabe g der Richtlinie (EU) 2015/2302 erhält folgende Fassung: „g) \
  Informationen zu bestehenden internen Beschwerdeverfahren und zu alternativen \
  Streitbeilegungsverfahren (AS) gemäß der Richtlinie 2013/11/EU des Europäischen Parlaments und \
  des Rates (*6) und gegebenenfalls zu der AS-Stelle, der der Unternehmer unterliegt;"

def reform2025_art4_verbandsklagen : Zitat := zitat "32025L2647" "Art. 4"
  "In Anhang I der Richtlinie (EU) 2020/1828 wird Nummer 44 gestrichen."

def reform2025_art5_1_umsetzung : Zitat := zitat "32025L2647" "Art. 5 Abs. 1"
  "(1) Die Mitgliedstaaten erlassen und veröffentlichen bis zum 20. März 2028 die Rechts- und \
  Verwaltungsvorschriften, die erforderlich sind, um den Artikeln 1 bis 4 dieser Richtlinie \
  nachzukommen. Sie setzen die Kommission unverzüglich davon in Kenntnis. Sie wenden diese \
  Vorschriften ab dem 20. September 2028 an."

def reform2025_art6_inkrafttreten : Zitat := zitat "32025L2647" "Art. 6"
  "Diese Richtlinie tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft."

/-- Cross-Act-Zitat **Verbandsklagen-RL (`02020L1828-20260802`) Anhang I Nr. (43)**:
    Erfasst ausdrücklich **nur Artikel 13** der RL 2013/11/EU (nicht Art. 5 Abs. 9 n. F.!). -/
def verbandsklagen_anhangI_nr43_adr : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (43)"
  "(43) Richtlinie 2013/11/EU des Europäischen Parlaments und des Rates vom 21. Mai 2013 über die \
  alternative Beilegung verbraucherrechtlicher Streitigkeiten und zur Änderung der Verordnung \
  (EG) Nr. 2006/2004 und der Richtlinie 2009/22/EG (Richtlinie über alternative Streitbeilegung \
  in Verbraucherangelegenheiten) (ABl. L 165 vom 18.6.2013, S. 63): Artikel 13."

/-- Cross-Act-Zitat **CPC-VO (`02017R2394-20260912`) Anhang Nr. 21**:
    Erfasst ebenfalls ausdrücklich **nur Artikel 13** der RL 2013/11/EU (nicht Art. 5 Abs. 9 n. F.!). -/
def cpc_anhang_nr21_adr : Zitat := zitat "02017R2394-20260912" "Anhang Nr. 21"
  "21. Richtlinie 2013/11/EU des Europäischen Parlaments und des Rates vom 21. Mai 2013 über die \
  alternative Beilegung verbraucherrechtlicher Streitigkeiten und zur Änderung der Verordnung \
  (EG) Nr. 2006/2004 und der Richtlinie 2009/22/EG (Richtlinie über alternative Streitbeilegung \
  in Verbraucherangelegenheiten) (ABl. L 165 vom 18.6.2013, S. 63): Artikel 13."

/-- Cross-Act-Zitat **Pauschalreise-RL (`32015L2302`) Art. 7 Abs. 2 Buchst. g** (Altverweis auf
    die zum 20. 7. 2025 aufgehobene VO (EU) Nr. 524/2013 bis zur Bereinigung am 20. 9. 2028). -/
def pauschalreise_art7_2_g_odr_altverweis : Zitat := zitat "32015L2302" "Art. 7 Abs. 2 Buchst. g"
  "Informationen zu bestehenden internen Beschwerdeverfahren und zu alternativen \
  Streitbeilegungsverfahren (AS) gemäß der Richtlinie 2013/11/EU des Europäischen Parlaments und \
  des Rates (18), und gegebenenfalls zu der AS-Stelle, der der Unternehmer unterliegt, und zur \
  Online-Streitbeilegungsplattform gemäß der Verordnung (EU) Nr. 524/2013 des Europäischen \
  Parlaments und des Rates (19);"

/-- Cross-Act-Zitat **PSD2 (`02015L2366-20250117`) Art. 102 Abs. 1**: Zwingende Anwendbarkeit
    RL-2013/11-konformer AS-Verfahren auf Zahlungsdienstleister. -/
def psd2_art102_1_adr : Zitat := zitat "02015L2366-20250117" "Art. 102 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass gemäß der Richtlinie 2013/11/EU des Europäischen \
  Parlaments und des Rates ( 11 ) nach Maßgabe der einschlägigen Vorschriften des nationalen \
  Rechts und des Unionsrechts angemessene, unabhängige, unparteiische, transparente und wirksame \
  alternative Streitbeilegungsverfahren für die Beilegung von Streitigkeiten zwischen \
  Zahlungsdienstnutzern und Zahlungsdienstleistern über aus den Titeln III und IV dieser \
  Richtlinie erwachsende Rechte und Pflichten geschaffen werden, wobei gegebenenfalls auf \
  bestehende zuständige Einrichtungen zurückgegriffen wird. Die Mitgliedstaaten stellen sicher, \
  dass die alternativen Streitbeilegungsverfahren auf Zahlungsdienstleister anwendbar sind."

/-! ## Live-Cross-Act-Brücke 1 & 2: Verbandsklagen-RL (Anhang I Nr. (43)/(44)) × CPC-VO (Anhang Nr. 21/22) -/

/-- Normkategorie der Verbraucher-ADR-Richtlinie zur Prüfung gegen Verbandsklagen Anhang I Nr. `(43)`
    und CPC-VO Anhang Nr. `21`. -/
inductive AdrPflichtNormFuerDurchsetzung where
  /-- Art. 13 RL 2013/11/EU (Unternehmer-Informationspflichten): sowohl in Verbandsklagen Anhang I
      Nr. `(43)` als auch in CPC-Anhang Nr. `21` gelistet! -/
  | art13Informationspflicht
  /-- Art. 5 Abs. 9 RL 2013/11/EU n. F. (20-Arbeitstage-Antwortpflicht ab 20. 9. 2028): weder in
      Verbandsklagen Anhang I Nr. `(43)` noch in CPC-Anhang Nr. `21` aufgenommen! -/
  | art5Abs9Antwortpflicht20Tage
  /-- Sonstige Bestimmungen (z. B. Qualitätsanforderungen an AS-Stellen nach Kap. II). -/
  | sonstigeAdrBestimmung
deriving DecidableEq, Repr

/-- Ist die geprüfte ADR-Norm in **Verbandsklagen-RL Anhang I Nr. (43)** (`02020L1828-20260802`)
    erfasst? Ausschließlich `Art. 13`! -/
def inVerbandsklagenAnhangINr43 : AdrPflichtNormFuerDurchsetzung → Bool
  | .art13Informationspflicht => true
  | .art5Abs9Antwortpflicht20Tage | .sonstigeAdrBestimmung => false

/-- Ist die geprüfte ADR-Norm in **CPC-VO Anhang Nr. 21** (`02017R2394-20260912`) erfasst?
    Ebenfalls ausschließlich `Art. 13`! -/
def inCpcAnhangNr21 : AdrPflichtNormFuerDurchsetzung → Bool
  | .art13Informationspflicht => true
  | .art5Abs9Antwortpflicht20Tage | .sonstigeAdrBestimmung => false

/-- **Live-Cross-Act-Funktion (ADR × `EuLawLean.Verbandsklagen`):** Prüft über direkten Aufruf von
    `Verbandsklagen.anwendungsbereichEroeffnetArt2` und `Verbandsklagen.istVerbraucherArt3Nr1`, ob
    ein Verstoß gegen eine bestimmte ADR-Pflicht (Art. 13 vs. Art. 5 Abs. 9 n. F.) den
    unionsrechtlichen Verbandsklage-Anwendungsbereich eröffnet. -/
def adrVerbandsklageEroeffnet (norm : AdrPflichtNormFuerDurchsetzung)
    (unternehmerVerstoss : Option Bool)
    (betroffenePerson : EuLawLean.Verbandsklagen.VerbraucherLageArt3Nr1)
    (kollektivinteressenBetroffen : Option Bool)
    (zeitstatus : EuLawLean.Verbandsklagen.VerstossZeitstatus) : Ergebnis :=
  let verbraucherOk := EuLawLean.Verbandsklagen.istVerbraucherArt3Nr1 betroffenePerson
  let lage : EuLawLean.Verbandsklagen.AnwendungsbereichLageArt2 :=
    { verstossDurchUnternehmer := unternehmerVerstoss
    , normInAnhangI := inVerbandsklagenAnhangINr43 norm
    , kollektivinteressenVerbraucherBetroffenOderBedroht := kollektivinteressenBetroffen
    , zeitstatus := zeitstatus
    , nationaleAusdehnungErwG18 := false }
  ergebnisUnd verbraucherOk (EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2 lage)

/-! ## Live-Cross-Act-Brücke 3: Zahlungskonten-RL / PAD (`EuLawLean.Zahlungskonten`) -/

/-- Vergleichendes ADR-Zugangsprofil bei einer **vorvertraglichen Streitigkeit ohne
    Vertragsschluss** (z. B. Ablehnung eines Basiskontoantrags durch ein Kreditinstitut):
    * **Zahlungskonten-RL Art. 24 i. V. m. ErwG 52** (`EuLawLean.Zahlungskonten.adrZugangAnspruchArt24`):
      gewährt ADR-Zugang ausdrücklich auch vorvertraglich ohne Vertragsschluss (`true`).
    * **Horizontale Verbraucher-ADR-RL Art. 2 Abs. 1** (`imGeltungsbereichArt2`): verlangt auch
      nach der Reform 2025 einen geschlossenen Vertrag (`.nein`). -/
structure VorvertraglichOhneAbschlussVergleich where
  padArt24Zugang : Bool
  adrRL2013Zugang : Ergebnis
  adrRL2025Zugang : Ergebnis
deriving DecidableEq, Repr

def vergleicheBasiskontoAblehnungPadVsAdr (istVerbraucher : Bool) :
    VorvertraglichOhneAbschlussVergleich :=
  let anfrage : GeltungsAnfrageArt2 :=
    { istVerbraucher := some istVerbraucher
    , istUnternehmer := true
    , streitigkeitsTyp := .inlaendisch
    , gegenleistung := .entgelt
    , phase := .vorvertraglichOhneVertragsschluss
    , ausschluss := .keiner
    , gelisteteAsStelle := true
    , gemeinsamesErsuchenDrittlandArt5Abs1a := false }
  { padArt24Zugang := EuLawLean.Zahlungskonten.adrZugangAnspruchArt24 istVerbraucher true
  , adrRL2013Zugang := imGeltungsbereichArt2 .erstfassung2013 anfrage
  , adrRL2025Zugang := imGeltungsbereichArt2 .modernisiert2025Ab20280920 anfrage }

/-! ## Live-Cross-Act-Brücke 4: PSD2 (`EuLawLean.PSD2`) -/

/-- **Live-Cross-Act-Funktion (PSD2 Art. 101 Abs. 2 & Art. 102 Abs. 1 × ADR-RL Art. 5 Abs. 9
    UAbs. 3 Buchst. a & Art. 8 Buchst. e):**
    Koppelt die zweistufige PSD2-Beschwerdebearbeitung (`EuLawLean.PSD2.beschwerdeAntwortFristgerechtArt101`,
    `15`/`35` Arbeitstage) mit der anschließenden ADR-Ergebnisfrist (`ergebnisFristgerechtArt8e`,
    `90` Kalendertage) und leitet aus der zwingenden ADR-Anwendbarkeit auf ZDL (Art. 102 Abs. 1
    UAbs. 2 PSD2) unmittelbar die Befreiung von der 20-Tage-Antwortpflicht nach Art. 5 Abs. 9
    UAbs. 3 Buchst. a ab. -/
structure Psd2ZuAdrVerfahrensKette where
  psd2VorbeschwerdeFristgerecht : Ergebnis
  adrAntwortPflichtArt5Abs9FuerZdl : Bool
  adrErgebnisFristgerechtArt8e : Ergebnis
deriving DecidableEq, Repr

def pruefePsd2ZuAdrKette (psd2Anfrage : EuLawLean.PSD2.BeschwerdeAntwortAnfrageArt101)
    (adrKalendertage : Nat) (adrHochKomplex : Option Bool) (adrUnterrichtet : Bool) :
    Psd2ZuAdrVerfahrensKette :=
  { psd2VorbeschwerdeFristgerecht := EuLawLean.PSD2.beschwerdeAntwortFristgerechtArt101 psd2Anfrage
  , adrAntwortPflichtArt5Abs9FuerZdl :=
      antwortPflichtBestehtArt5Abs9 .modernisiert2025Ab20280920 (.euMitgliedstaat .DE) true
        .gesetzlichZurTeilnahmeVerpflichtet
  , adrErgebnisFristgerechtArt8e :=
      ergebnisFristgerechtArt8e adrKalendertage adrHochKomplex adrUnterrichtet }

/-! ## Live-Cross-Act-Brücke 5: Rom-I-VO (`EuLawLean.RomI`) × ADR Art. 11 Abs. 1 Buchst. b -/

/-- **Live-Cross-Act-Funktion (ADR Art. 11 Abs. 1 Buchst. b × `EuLawLean.RomI.art6SchutzbereichErfuellt`
    & `verbraucherZwingenderSchutzVorrangArt6Abs2`):**
    Bestimmt für eine grenzübergreifende Verbraucherstreitigkeit über einen Live-Aufruf des
    Rom-I-Modells, ob eine von der AS-Stelle *auferlegte* Lösung am zwingenden Recht des
    Verbraucheraufenthaltsstaats gemessen werden muss (`Art. 11 Abs. 1 Buchst. b`):
    * Zunächst prüft `EuLawLean.RomI.art6SchutzbereichErfuellt v`, ob das Vertragsstatut überhaupt
      nach Art. 6 Abs. 1–2 Rom-I-VO bestimmt wird (Ausnahmen des Art. 6 Abs. 4 wie Einzelflug oder
      reine Auslandsdienstleistung liefern `false` → `.kollisionAusserhalbArt6RomI`!).
    * Nur bei `.auferlegteLoesung` UND erfülltem Art.-6-Schutzbereich greift Art. 11 Abs. 1
      Buchst. b (`true`); im Rechtswahlfall zeigt zusätzlich
      `EuLawLean.RomI.verbraucherZwingenderSchutzVorrangArt6Abs2 v`, ob konkret ein Schutzentzug
      vorliegt. -/
def rechtskollisionsLageAusRomI (v : EuLawLean.RomI.VerbraucherVertragAnfrage) :
    RechtskollisionsLageArt11 :=
  if EuLawLean.RomI.art6SchutzbereichErfuellt v then .romIArt6Abs1Und2
  else .kollisionAusserhalbArt6RomI

def adrArt11SchutzGekoppeltAnRomI (ziel : VerfahrensZielAdr)
    (v : EuLawLean.RomI.VerbraucherVertragAnfrage) : Bool :=
  zwingenderVerbraucherschutzGrenzeArt11 ziel (rechtskollisionsLageAusRomI v)

/-! ## Maschinell bewiesene Stichtags- und Cross-Act-Theoreme -/

/-- **Vollständige Stichtagsarchitektur (`2013`–`2028`) mit beidseitigen Tageskanten:**
    Beweist sämtliche Phasenübergänge von der Umsetzung der RL 2013/11/EU (`9. 7. 2015`) über die
    vorzeitige CPC-Nr.-22-Streichung (`19. 1. 2025`), den ODR-Beschwerdeschluss (`20. 3. 2025`),
    die ODR-Aufhebung (`20. 7. 2025`), die Fälligkeit des Kommissionsinstruments (`20. 4. 2026`)
    bis zum Anwendungsbeginn der ADR-Modernisierungs-RL (`20. 9. 2028`) sowie die exakte
    Übereinstimmung der Stichtagskonstanten mit `EuLawLean.CPC` und `EuLawLean.Verbandsklagen`. -/
theorem stichtage_gesamtarchitektur_beidseitige_kanten :
    -- Exakte Synchronität mit den bestehenden Modulen CPC und Verbandsklagen:
    stichtagOdrAufhebungsVOInkrafttreten = EuLawLean.CPC.stichtagOdrStreichungCpc ∧
    stichtagOdrAufhebungUndLoeschung = EuLawLean.CPC.stichtagOdrMaterielleAufhebung ∧
    stichtagAnwendungReform2025 = EuLawLean.Verbandsklagen.stichtagODRStreichungAnhangI ∧
    -- Monotone Ordnung aller Schlüsselstichtage:
    stichtagInkrafttretenAdr2013 < stichtagUmsetzungAdr2013 ∧
    stichtagUmsetzungAdr2013 < stichtagErsteListeAdr2016 ∧
    stichtagErsteListeAdr2016 < stichtagOdrAufhebungsVOInkrafttreten ∧
    stichtagOdrAufhebungsVOInkrafttreten < stichtagOdrBeschwerdeSchluss ∧
    stichtagOdrBeschwerdeSchluss < stichtagOdrAufhebungUndLoeschung ∧
    stichtagOdrAufhebungUndLoeschung < stichtagInkrafttretenReform2025 ∧
    stichtagInkrafttretenReform2025 < stichtagKommissionsInstrumentArt20Abs8 ∧
    stichtagKommissionsInstrumentArt20Abs8 < stichtagUmsetzungUndKontaktstellenMeldung2025 ∧
    stichtagUmsetzungUndKontaktstellenMeldung2025 < stichtagAnwendungReform2025 ∧
    -- Beidseitige Tageskanten jeder einzelnen Phase:
    adrGesamtPhaseAmDatum 20150708 = .vorUmsetzung2015 ∧
    adrGesamtPhaseAmDatum 20150709 = .erstfassungMitOdrVollbetrieb ∧
    adrGesamtPhaseAmDatum 20250118 = .erstfassungMitOdrVollbetrieb ∧
    adrGesamtPhaseAmDatum 20250119 = .cpcNr22GestrichenOdrNochOffen ∧
    adrGesamtPhaseAmDatum 20250319 = .cpcNr22GestrichenOdrNochOffen ∧
    adrGesamtPhaseAmDatum 20250320 = .odrAbwicklungOhneNeueBeschwerden ∧
    adrGesamtPhaseAmDatum 20250719 = .odrAbwicklungOhneNeueBeschwerden ∧
    adrGesamtPhaseAmDatum 20250720 = .postOdrVorKommissionsInstrument ∧
    adrGesamtPhaseAmDatum 20260419 = .postOdrVorKommissionsInstrument ∧
    adrGesamtPhaseAmDatum 20260420 = .zwischenKommissionsInstrumentUndReform2028 ∧
    adrGesamtPhaseAmDatum 20280919 = .zwischenKommissionsInstrumentUndReform2028 ∧
    adrGesamtPhaseAmDatum 20280920 = .modernisiertAb20280920 ∧
    rechtsstandAmDatum 20280919 = .erstfassung2013 ∧
    rechtsstandAmDatum 20280920 = .modernisiert2025Ab20280920 := by
  decide

/-- **Live-Cross-Act-Satz 1 & 2 (ADR × `Verbandsklagen` Anhang I Nr. (43)/(44) × `CPC` Anhang Nr. 21/22):**
    1. **Durchsetzungslücke bei der 20-Arbeitstage-Antwortpflicht (Art. 5 Abs. 9 n. F.):** Ein
       Verstoß gegen **Art. 13** RL 2013/11/EU eröffnet sowohl die kollektive Verbandsklage nach
       Anhang I Nr. `(43)` (`.ja`) als auch die CPC-Zusammenarbeit nach Anhang Nr. `21` (`true`);
       systematische Verstöße gegen die neue **20-Arbeitstage-Antwortpflicht des Art. 5 Abs. 9**
       fallen aus **beiden** unionsrechtlichen Durchsetzungsregimen heraus (`.nein` bzw. `false`)!
    2. **Dreifacher ODR-Zeitbruch über CPC und Verbandsklagen:**
       * Am `19. 1. 2025`: CPC-Anhang Nr. 22 bereits gestrichen (`false`), ODR-Beschwerdeeinreichung
         noch offen (`true`), Verbandsklagen Anhang I Nr. `(44)` aktiv (`true`).
       * Am `20. 7. 2025`: ODR-Plattform eingestellt & VO 524/2013 aufgehoben, Verbandsklagen
         Anhang I Nr. `(44)` bleibt dennoch noch über drei Jahre bis `19. 9. 2028` gelistet (`true`).
       * Erst am `20. 9. 2028` streicht Art. 4 RL (EU) 2025/2647 auch Nr. `(44)` (`false`). -/
theorem bruecke_adr_verbandsklagen_und_cpc :
    let verbraucher : EuLawLean.Verbandsklagen.VerbraucherLageArt3Nr1 :=
      ⟨true, some true⟩
    let unternehmer : EuLawLean.Verbandsklagen.VerbraucherLageArt3Nr1 :=
      ⟨false, some false⟩
    -- 1. Art. 13 vs. Art. 5 Abs. 9 n. F. in Verbandsklagen Anhang I Nr. (43) und CPC Anhang Nr. 21:
    adrVerbandsklageEroeffnet .art13Informationspflicht (some true) verbraucher (some true) .fortdauernd = .ja ∧
    adrVerbandsklageEroeffnet .art5Abs9Antwortpflicht20Tage (some true) verbraucher (some true) .fortdauernd = .nein ∧
    adrVerbandsklageEroeffnet .art13Informationspflicht (some true) unternehmer (some true) .fortdauernd = .nein ∧
    inCpcAnhangNr21 .art13Informationspflicht = true ∧
    inCpcAnhangNr21 .art5Abs9Antwortpflicht20Tage = false ∧
    -- 2. Live-Synchronprüfung ODR-Zeitbruch gegen `EuLawLean.CPC` & `EuLawLean.Verbandsklagen`:
    EuLawLean.CPC.vonCpcAnhangErfasst 20250118 .odrVO_524_2013 = true ∧
    EuLawLean.CPC.vonCpcAnhangErfasst 20250119 .odrVO_524_2013 = false ∧
    odrBeschwerdeEinreichungMoeglich 20250119 = true ∧
    EuLawLean.Verbandsklagen.vonAnhangIErfasst 20250720 .odrVO_524_2013 = true ∧
    odrPlattformPhase 20250720 = .eingestelltUndAufgehobenAb20250720 ∧
    EuLawLean.Verbandsklagen.vonAnhangIErfasst 20280919 .odrVO_524_2013 = true ∧
    EuLawLean.Verbandsklagen.vonAnhangIErfasst 20280920 .odrVO_524_2013 = false := by
  decide

/-- **Live-Cross-Act-Satz 3 (ADR Art. 2 Abs. 1 n. F. × `EuLawLean.Zahlungskonten` Art. 24 / ErwG 52):**
    Verweigert ein Kreditinstitut einem Verbraucher die Eröffnung eines Basiskontos (kein
    Vertragsschluss!), so gewährt die sektorale **Zahlungskonten-RL Art. 24** i. V. m. ErwG 52
    zwingend Zugang zu einer RL-2013/11-konformen AS-Stelle (`true`), während der horizontale
    Mindestgeltungsbereich der **RL 2013/11/EU Art. 2 Abs. 1** sowohl `2013` als auch nach der
    Modernisierung `2025` mangels Vertragsschlusses `.nein` liefert! -/
theorem bruecke_adr_vs_pad_vorvertragliche_asymmetrie :
    let ergVerbraucher := vergleicheBasiskontoAblehnungPadVsAdr true
    let ergNichtVerbraucher := vergleicheBasiskontoAblehnungPadVsAdr false
    ergVerbraucher.padArt24Zugang = true ∧
    ergVerbraucher.adrRL2013Zugang = .nein ∧
    ergVerbraucher.adrRL2025Zugang = .nein ∧
    ergNichtVerbraucher.padArt24Zugang = false := by
  decide

/-- **Live-Cross-Act-Satz 4 (ADR × `EuLawLean.PSD2` Art. 101 Abs. 2 & Art. 102 Abs. 1):**
    1. Durch Art. 102 Abs. 1 UAbs. 2 PSD2 (zwingende ADR-Anwendbarkeit auf Zahlungsdienstleister)
       greift die Ausnahme des **Art. 5 Abs. 9 UAbs. 3 Buchst. a RL 2013/11/EU n. F.** — es
       besteht keine 20-Tage-Antwortpflicht (`false`).
    2. Zweistufiger Fristenvergleich: Interne ZDL-Beschwerde (`15` vs. `16` Arbeitstage regulär,
       `35` vs. `36` Arbeitstage maximal nach `EuLawLean.PSD2.beschwerdeAntwortFristgerechtArt101`)
       + anschließende AS-Verfahrensfrist (`90` Kalendertage regulär nach Art. 8 Buchst. e ADR-RL). -/
theorem bruecke_adr_vs_psd2_fristen_und_teilnahmepflicht :
    let psd2Ok15 : EuLawLean.PSD2.BeschwerdeAntwortAnfrageArt101 :=
      ⟨15, true, some false, false, 0⟩
    let psd2Ausnahme35 : EuLawLean.PSD2.BeschwerdeAntwortAnfrageArt101 :=
      ⟨35, true, some true, true, 15⟩
    let psd2Ueber35 : EuLawLean.PSD2.BeschwerdeAntwortAnfrageArt101 :=
      ⟨36, true, some true, true, 15⟩
    let kette15 := pruefePsd2ZuAdrKette psd2Ok15 90 (some false) false
    let kette35 := pruefePsd2ZuAdrKette psd2Ausnahme35 90 (some false) false
    let kette36 := pruefePsd2ZuAdrKette psd2Ueber35 91 (some false) true
    EuLawLean.PSD2.beschwerdeFristRegelArbeitstageArt101 = 15 ∧
    EuLawLean.PSD2.beschwerdeFristAusnahmeMaxArbeitstageArt101 = 35 ∧
    antwortFristRegelArbeitstageArt5Abs9 = 20 ∧
    antwortFristMaxArbeitstageArt5Abs9 = 30 ∧
    ergebnisFristKalendertageArt8e = 90 ∧
    kette15.psd2VorbeschwerdeFristgerecht = .ja ∧
    kette15.adrAntwortPflichtArt5Abs9FuerZdl = false ∧
    kette15.adrErgebnisFristgerechtArt8e = .ja ∧
    kette35.psd2VorbeschwerdeFristgerecht = .ja ∧
    kette36.psd2VorbeschwerdeFristgerecht = .nein ∧
    kette36.adrErgebnisFristgerechtArt8e = .nein := by
  decide

/-- **Live-Cross-Act-Satz 5 (ADR Art. 11 Abs. 1 Buchst. b × `EuLawLean.RomI` Art. 6 Abs. 1–2 und Abs. 4):**
    1. **Standard-Verbrauchervertrag (z. B. grenzübergreifender Online-Warenkauf AT ↔ DE mit
       Rechtswahl zugunsten weniger günstigen Rechts):** `RomI.art6SchutzbereichErfuellt = true`
       und `RomI.verbraucherZwingenderSchutzVorrangArt6Abs2 = .ja` → bei einer **auferlegten**
       AS-Lösung greift die Rechtmäßigkeitsgarantie des Art. 11 Abs. 1 Buchst. b (`true`), bei
       einer bloß **vorgeschlagenen** Lösung hingegen nicht (`false`).
    2. **Fortwirkung der Rom-I-Art.-6-Abs.-4-Ausnahmen in ADR Art. 11 Abs. 1 Buchst. b:** Bei
       einem grenzübergreifenden **Einzelflug** (`.befoerderungEinzeln`) oder einer **reinen
       Auslands-Hotelleistung** (`.reineAuslandsdienstleistung`) schließt Art. 6 Abs. 4 Rom-I-VO
       den Art. 6 aus (`false`), sodass auch **Art. 11 Abs. 1 Buchst. b RL 2013/11/EU** selbst bei
       auferlegten Lösungen nicht greift (`false`)!
    3. **Gegenausnahme Pauschalreise (`.pauschalreise`):** Über Art. 6 Abs. 4 Buchst. b Rom-I-VO
       bleibt Art. 6 anwendbar (`true`), sodass Art. 11 Abs. 1 Buchst. b bei auferlegten
       AS-Lösungen voll schützt (`true`). -/
theorem bruecke_adr_art11_vs_romI_art6 :
    let warenkauf : EuLawLean.RomI.VerbraucherVertragAnfrage :=
      { istVerbraucher := true
      , istUnternehmer := true
      , verbraucherAufenthalt := .mitgliedstaat .AT
      , uebtTaetigkeitImVerbraucherstaatAus := false
      , richtetTaetigkeitAufVerbraucherstaatAus := true
      , vertragInTaetigkeitsbereich := true
      , vertragsart := .allgemein
      , gewaehltesRecht := some (.mitgliedstaat .DE)
      , gewaehltesRechtMindestensEbensoGuenstig := some false }
    let einzelflug : EuLawLean.RomI.VerbraucherVertragAnfrage :=
      { warenkauf with vertragsart := .befoerderungEinzeln }
    let auslandsHotel : EuLawLean.RomI.VerbraucherVertragAnfrage :=
      { warenkauf with vertragsart := .reineAuslandsdienstleistung }
    let pauschalreise : EuLawLean.RomI.VerbraucherVertragAnfrage :=
      { warenkauf with vertragsart := .pauschalreise }
    -- 1. Standard-Verbrauchervertrag: auferlegte Lösung geschützt, vorgeschlagene Lösung ungeschützt:
    EuLawLean.RomI.art6SchutzbereichErfuellt warenkauf = true ∧
    EuLawLean.RomI.verbraucherZwingenderSchutzVorrangArt6Abs2 warenkauf = .ja ∧
    adrArt11SchutzGekoppeltAnRomI .auferlegteLoesung warenkauf = true ∧
    adrArt11SchutzGekoppeltAnRomI .vorgeschlageneLoesung warenkauf = false ∧
    -- 2. Rom-I Art. 6 Abs. 4 Ausnahmen (Einzelflug & reines Auslandshotel) schalten Art. 11(1)(b) ab:
    EuLawLean.RomI.art6SchutzbereichErfuellt einzelflug = false ∧
    adrArt11SchutzGekoppeltAnRomI .auferlegteLoesung einzelflug = false ∧
    EuLawLean.RomI.art6SchutzbereichErfuellt auslandsHotel = false ∧
    adrArt11SchutzGekoppeltAnRomI .auferlegteLoesung auslandsHotel = false ∧
    -- 3. Pauschalreise-Gegenausnahme stellt Art. 11(1)(b)-Schutz wieder her:
    EuLawLean.RomI.art6SchutzbereichErfuellt pauschalreise = true ∧
    adrArt11SchutzGekoppeltAnRomI .auferlegteLoesung pauschalreise = true := by
  decide

end EuLawLean.VerbraucherADR
