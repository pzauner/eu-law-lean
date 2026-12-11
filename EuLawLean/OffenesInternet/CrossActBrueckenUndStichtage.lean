import EuLawLean.OffenesInternet.GeltungUndNetzneutralitaet
import EuLawLean.OffenesInternet.TransparenzAufsichtUndIntraEu
import EuLawLean.Roaming.RlahUndDienstqualitaet
import EuLawLean.Roaming.VorleistungsobergrenzenUndSchwellen
import EuLawLean.Roaming.TransparenzNotrufUndBruecken
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen
import EuLawLean.Verbandsklagen.UnterlassungUndAbhilfe
import EuLawLean.ePrivacy.GeltungUndVertraulichkeit
import EuLawLean.ePrivacy.DatenUndSicherheit
import EuLawLean.DSGVO.FristenUndAuskunft
import EuLawLean.DSA.Haftung
import EuLawLean.EAA.GeltungUndAusnahmen

/-!
# Offenes Internet (VO (EU) 2015/2120): Stichtags-Zeitleiste (Art. 10 & GIA) und fünf Live-Cross-Act-Brücken (Roaming, Verbandsklagen, ePrivacy/DSGVO, DSA, EAA)

Rechtsakt: Verordnung (EU) 2015/2120 in der konsolidierten Fassung vom 15. 5. 2024
(`02015R2120-20240515`), geändert durch VO (EU) 2018/1971 und VO (EU) 2024/1309 (`32024R1309`)
sowie ergänzt durch Durchführungsverordnung (EU) 2025/2592 (`32025R2592`).

Modelliert:
* **Art. 10 (Vollständige Stichtags- und Übergangszeitleiste 2015–2032):**
  - `26. 11. 2015`: Veröffentlichung im Amtsblatt L 310, S. 1 (`32015R2120`);
  - `29. 11. 2015`: Inkrafttreten (Art. 10 Abs. 1) und vorgezogene Anwendung von Art. 5 Abs. 3 sowie
    Stichtagsgrenze für Altverträge in Art. 4 Abs. 4 UAbs. 2 (DE `>` vs. EN/FR `≥`);
  - `30. 4. 2016`: allgemeiner Geltungsbeginn der Netzneutralitäts- und Transparenzregeln (Art. 3–6,
    Art. 10 Abs. 2) sowie Mitteilungsfrist für nationale Übergangsmaßnahmen (Art. 10 Abs. 3 Satz 2);
  - `30. 8. 2016`: Frist für GEREK-Leitlinien (Art. 5 Abs. 3);
  - `31. 12. 2016`: Ende des Bestandsschutzes für vor dem `29. 11. 2015` geltende nationale
    Maßnahmen und Selbstregulierungssysteme (Art. 10 Abs. 3 Satz 1);
  - `15. 5. 2019`: Geltungsbeginn der Intra-EU-Preisobergrenzen (Art. 5a Abs. 1) und Sanktionsmeldung
    (Art. 6 UAbs. 2); `15. 7. 2019`: Ablauf der 2-Monats-Bestätigungsfrist (Art. 5a Abs. 3);
  - `21. 12. 2020`: EECC-Umleitung (Art. 125 RL (EU) 2018/1972) und Streichung von Art. 8;
  - `14. 5. 2024` → `15. 5. 2024`: nahtlose Verlängerung des Art. 5a durch Art. 17 i. V. m. Art. 19
    Abs. 3 Buchst. b VO (EU) 2024/1309 (GIA);
  - `31. 12. 2024` → `1. 1. 2025` → `19. 12. 2025`: 352-Tage-Fristüberschreitung beim Erlass der
    DVO (EU) 2025/2592 (`32025R2592`) nach Art. 5a Abs. 8;
  - `30. 6. 2027`: Überprüfung von Art. 5a (synchron zum Roaming-Zwischenbericht Art. 21 Abs. 2 VO
    (EU) 2022/612!);
  - `30. 6. 2028` / `31. 12. 2028` / `1. 1. 2029`: Frist für Art.-5a-Abs.-7-Schutzvorkehrungen-DVO,
    Auslaufen der DVO (EU) 2025/2592 und bedingter Beginn der Gleichpreispflicht;
  - `30. 6. 2032`: synchrones Auslaufen von **Art. 5a** (Art. 10 Abs. 5) und der **Roaming-VO**
    (Art. 24 UAbs. 3 VO (EU) 2022/612, ErwG 86 GIA), während **Art. 3–6 (Netzneutralität)** zeitlich
    unbefristet fortgelten!
* **Fünf Live-Cross-Act-Brücken** (echte Funktionsaufrufe gegen auf `main` vorhandene Module):
  1. **`EuLawLean.Roaming` (VO (EU) 2022/612):**
     - Territoriale und persönliche Schutzasymmetrie (*Intra-EU- vs. Roaming-Paradoxon*): Anrufe aus
       dem Heimatmitgliedstaat nach Frankreich fallen nicht unter Roaming (`istRegulierterEndkundenRoamingdienst = false`),
       sondern nur unter Art. 5a (Verbraucher-only, bis 2029 gedeckelt bei `19 Cent/Min`); Anrufe
       desselben (auch Geschäfts-!) Kunden aus einem besuchten EU-Mitgliedstaat nach Frankreich
       genießen hingegen RLAH (`0 EUR` Aufschlag via `Roaming.rlahEntgeltZulaessigArt4Abs1`)!
     - Live-Brücke zu **EuGH *Vodafone* (C-5/20)**: Roaming-Zero-Rating-Ausschluss verstößt sowohl
       per se gegen Art. 3 Abs. 3 VO (EU) 2015/2120 als auch gegen das RLAH-Prinzip;
     - Asymmetrie der FUP-Aufschlagsdeckelung: `Roaming.sprachVorleistungsobergrenzeMilliEurArt9`
       deckelt Roaming-Aufschläge nach FUP ab 2025 streng auf `19 Milli-EUR/Min` (`0,019 EUR/Min`),
       während Art. 5a Abs. 8 + DVO (EU) 2025/2592 Aufschläge nach FUP überhaupt nicht deckeln!
  2. **`EuLawLean.Verbandsklagen` (RL (EU) 2020/1828):**
     - Direkte Listung der gesamten VO (EU) 2015/2120 (ohne Artikelbeschränkung, inkl. geänderten
       Titels zu Intra-EU-Entgelten) in **Anhang I Nr. `(52)`** (`02020L1828-20260802`), live gekoppelt
       mit `Verbandsklagen.bestimmeRegimeArt22` (ab `25. 6. 2023`) und
       `Verbandsklagen.unterlassungsEntscheidungZulaessigArt8`;
     - Zeigt den Fortbestand der Verbandsklagefähigkeit für Art. 3–6 über den `30. 6. 2032` hinaus,
       während Art. 5a am `30. 6. 2032` ausläuft, sowie die Verbrauchereinschränkung gegenüber
       Geschäftskunden-Endnutzern.
  3. **`EuLawLean.ePrivacy` (RL 2002/58/EG) & `EuLawLean.DSGVO` (VO (EU) 2016/679):**
     - Unmittelbar verankert in **Art. 3 Abs. 4 VO (EU) 2015/2120** (gesetzliche Umleitung des
       RL-95/46/EG-Verweises auf die DSGVO ab `25. 5. 2018` über Art. 94 Abs. 2 DSGVO);
     - Live gekoppelt mit `DSGVO.zeitlichAnwendbar`, `DSGVO.sachlichAnwendbar`,
       `ePrivacy.kommunikationsZugriffZulaessigArt5Abs1` und
       `ePrivacy.verkehrsdatenVerarbeitungZulaessigArt6`: Deep Packet Inspection (DPI) konkreter
       Inhalte verletzt kumulativ Art. 3 Abs. 3 UAbs. 2 VO (EU) 2015/2120 **und** Art. 5 Abs. 1
       ePrivacy-RL!
  4. **`EuLawLean.DSA` (VO (EU) 2022/2065):**
     - Live gekoppelt mit `DSA.haftungsausschlussArt4`, `DSA.anordnungZulaessig` und
       `DSA.art8Zulaessig`: Ein neutraler Zugangsanbieter genießt das Durchleitungsprivileg
       (Art. 4 Abs. 1 DSA), bleibt aber gerichtlichen/behördlichen Sperranordnungen ausgesetzt
       (Art. 4 Abs. 3 DSA → zulässige Ausnahme nach Art. 3 Abs. 3 UAbs. 3 Buchst. a VO 2015/2120),
       während allgemeine Inhaltsüberwachung sowohl durch **Art. 8 DSA** als auch durch **Art. 3
       Abs. 3 UAbs. 2 VO (EU) 2015/2120** doppelt verboten ist!
  5. **`EuLawLean.EAA` (RL (EU) 2019/882):**
     - Live gekoppelt mit `EAA.dienstleistungSachlichErfasstArt2Abs2`,
       `EAA.produktSachlichErfasstArt2Abs1` und `EAA.befreitAlsKleinstunternehmenArt4Abs5`:
       Öffentliche Internetzugangsdienste für Verbraucher (ohne reines M2M) und
       Verbraucherendgeräte (Art. 3 Abs. 1 Routerfreiheit) unterliegen ab `28. 6. 2025` den
       EAA-Barrierefreiheitspflichten, während die EAA-Kleinstunternehmen-Befreiung (Art. 4 Abs. 5
       EAA) Kleinst-ISPs **nicht** von Art. 3–4 VO (EU) 2015/2120 befreit!

Nicht modelliert:
* Nationale Umsetzungs- und Zuständigkeitsregeln einzelner Mitgliedstaaten für Sperranordnungen
  (Art. 3 Abs. 3 UAbs. 3 Buchst. a / Art. 9 DSA) sowie materielle Rechtmäßigkeitsprüfung gesperrter
  Inhalte (z. B. Urheberrecht nach Art. 8 Abs. 3 InfoSoc-RL).
-/

namespace EuLawLean.OffenesInternet

open EuLawLean

/-! ## Wörtliche Zitate (`02015R2120-20240515`, `32024R1309`, `02020L1828-20260802`) -/

def art10_1 : Zitat := zitat "02015R2120-20240515" "Art. 10 Abs. 1"
  "Diese Verordnung tritt am dritten Tag nach ihrer Veröffentlichung im Amtsblatt der Europäischen Union in Kraft."

def art10_2 : Zitat := zitat "02015R2120-20240515" "Art. 10 Abs. 2"
  "Sie gilt ab dem 30. April 2016, mit Ausnahme der folgenden Bestimmungen:"

def art10_3 : Zitat := zitat "02015R2120-20240515" "Art. 10 Abs. 3"
  "Die Mitgliedstaaten können vor dem 29. November 2015 geltende nationale Maßnahmen, einschließlich Selbstregulierungssystemen, die Artikel 3 Absatz 2 oder Absatz 3 nicht entsprechen, bis zum 31. Dezember 2016 aufrechterhalten. Die betreffenden Mitgliedstaaten teilen der Kommission diese Maßnahmen bis zum 30. April 2016 mit."

def art10_5 : Zitat := zitat "02015R2120-20240515" "Art. 10 Abs. 5"
  "Die Geltungsdauer von Artikel 5a endet am 30. Juni 2032"

def gia_art17_nr4 : Zitat := zitat "32024R1309" "Art. 17"
  "In Artikel 10 Absatz 5 wird das Datum „14. Mai 2024“ durch das Datum „30. Juni 2032“ ersetzt."

def gia_art19_3_b : Zitat := zitat "32024R1309" "Art. 19 Abs. 3 Buchst. b"
  "gilt Artikel 17 ab dem 15. Mai 2024;"

def verbandsklagen_anhangI_nr52 : Zitat := zitat "02020L1828-20260802" "Anhang I"
  "Verordnung (EU) 2015/2120 des Europäischen Parlaments und des Rates vom 25. November 2015 über Maßnahmen zum Zugang zum offenen Internet und zu Endkundenentgelten für regulierte intra-EU-Kommunikation sowie zur Änderung der Richtlinie 2002/22/EG und der Verordnung (EU) Nr. 531/2012 (ABl. L 310 vom 26.11.2015, S. 1)."

/-! ## 1. Vollständige Stichtags-Zeitleiste (Art. 10 & GIA) -/

/-- Veröffentlichung im Amtsblatt L 310/1: `26. November 2015`. -/
def stichtagVeroeffentlichung : DatumZahl := 20151126

/-- Allgemeiner Geltungsbeginn von Art. 3–6 (Art. 10 Abs. 2): `30. April 2016`. -/
def stichtagAllgemeineGeltung : DatumZahl := 20160430

/-- Frist für GEREK-Leitlinien (Art. 5 Abs. 3): `30. August 2016`. -/
def stichtagGerekLeitlinien : DatumZahl := 20160830

/-- Ende des Bestandsschutzes nationaler Altmaßnahmen / Selbstregulierung (Art. 10 Abs. 3):
    `31. Dezember 2016`. -/
def stichtagNationaleAltregelnEnde : DatumZahl := 20161231

/-- Art. 10 Abs. 2: Gelten die unbefristeten Netzneutralitäts- und Transparenzregeln (Art. 3–6)
    am Kalenderdatum `datum`? (`datum ≥ 20160430` — kein Auslaufdatum!). -/
def netzneutralitaetInKraftArt10Abs2 (datum : DatumZahl) : Bool :=
  datum ≥ stichtagAllgemeineGeltung

/-- Art. 10 Abs. 3: Ist eine vor dem `29. 11. 2015` geltende nationale Maßnahme oder
    Selbstregulierung, die Art. 3 Abs. 2–3 nicht entspricht, am `datum` noch übergangsweise
    aufrechterhaltbar (`≤ 20161231`, bei fristgerechter Mitteilung bis `30. 4. 2016`)? -/
def nationaleUebergangsmassnahmeZulaessigArt10Abs3
    (datum : DatumZahl)
    (vor29Nov2015Geltend : Bool)
    (bis30April2016Mitgeteilt : Bool) : Bool :=
  vor29Nov2015Geltend &&
  bis30April2016Mitgeteilt &&
  datum ≤ stichtagNationaleAltregelnEnde

/-- Art. 5a Abs. 1 i. V. m. Art. 10 Abs. 5 (i. d. F. GIA Art. 17): Gilt Art. 5a am `datum`?
    (`20190515 ≤ datum ≤ 20320630`). -/
def art5aInKraft (datum : DatumZahl) : Bool :=
  stichtagArt5aBeginn ≤ datum && datum ≤ stichtagArt5aAuslaufen

/-! ## 2. Live-Brücke 1: Roaming-VO (VO (EU) 2022/612 — `EuLawLean.Roaming`) -/

/-- Vergleichender Regulierungsstatus für grenzüberschreitende EU-Sprachanrufe (Heimat-MS vs.
    besuchtes EU-Netz) zwischen **Art. 5a VO (EU) 2015/2120** und **VO (EU) 2022/612**. -/
structure IntraEuVsRoamingVergleich where
  art5aAnwendbar : Bool
  roamingReguliert : Bool
  art5aPreisZulaessig : Ergebnis
  roamingRlahZulaessig : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke zu `EuLawLean.Roaming`: Vergleicht die Behandlung eines Anrufs zu einer
    Mobilfunk- oder Festnetznummer in `zielMs` aus dem Heimatmitgliedstaat (`heimatMs`) einerseits und
    aus einem besuchten EU-Mitgliedstaat (`besuchterMs`) andererseits.
    * **Intra-EU- vs. Roaming-Paradoxon:** Ein Geschäftskunde aus `DE`, der aus `DE` nach `FR`
      anruft, ist durch Art. 5a **ungeschützt** (`art5aAnwendbar = false`); reist derselbe
      Geschäftskunde nach `AT` und ruft dort `FR` an, gilt **RLAH** (`roamingReguliert = true`,
      `0 EUR` Aufschlag nach `Roaming.rlahEntgeltZulaessigArt4Abs1`)!
    * Selbst ein Verbraucher zahlt bis `2029` (ohne freiwilliges Art.-5a-Abs.-8-Opt-in) bei einem
      Anruf `DE → FR` von zu Hause bis zu `19 Cent/Min`, während derselbe Anruf aus dem Roaming in
      `AT → FR` ohne Aufschlag zum Inlandstarif läuft! -/
def intraEuVsRoamingBruecke
    (datum : DatumZahl)
    (heimatMs standortMs zielMs : Mitgliedstaat)
    (endnutzer : EndnutzerKategorie)
    (berechneterPreisCentOhneMwst inlaendischerPreisCentOhneMwst : Nat) :
    IntraEuVsRoamingVergleich :=
  let intraEuVerb : KommunikationsVerbindungArt2 :=
    { endnutzer := endnutzer
      nummerngebunden := true
      ursprungImMitgliedstaatInlaendischerAnbieter := heimatMs
      zielMitgliedstaat := zielMs
      zielImNationalenNummerierungsplan := true
      ganzOderTeilweiseNutzungsbasiert := true }
  let imHeimatstaat := standortMs == heimatMs
  let art5aGilt := imHeimatstaat && art5aInKraft datum && istIntraEuKommunikationArt2Nr7 intraEuVerb
  let art5aErgebnis :=
    if !imHeimatstaat then .offen
    else
      intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
        { datum := datum
          verbindung := intraEuVerb
          dienstArt := .anrufProMinute
          berechneterPreisCentOhneMwst := berechneterPreisCentOhneMwst
          inlaendischerPreisCentOhneMwst := inlaendischerPreisCentOhneMwst
          ausdruecklicherAlternativTarifGewaehltArt5aAbs2 := false
          vorherUeberVerlustVorteileInformiert := false
          nrbTragfaehigkeitsAusnahmeAktiv := false
          nrbGenehmigterHoechstpreisCent := 0
          anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := false
          fupVolumenUeberschrittenDvo2025_2592 := false
          fupVertraglichUnd80ProzentWarnungErfuellt := true
          durchfuehrungsrechtsaktArt5aAbs7Erlassen := true }
  let roamingKunde : Roaming.KundenKategorie :=
    match endnutzer with
    | .verbraucher => .verbraucher
    | .geschaeftskunde => .geschaeftskunde
  let roamingFall : Roaming.EndkundenRoamingFall :=
    { heimatMitgliedstaat := heimatMs
      genutztesNetz := .terrestrischEU standortMs
      vertragErmoeglichtUnionsweitesRoaming := true
      dienst := .sprachAnrufAbgehend
      gegenstelleInDerUnion := true
      kunde := roamingKunde
      kontext := .voruebergehendeReise }
  let aufschlagMilliEur :=
    if berechneterPreisCentOhneMwst > inlaendischerPreisCentOhneMwst then
      (berechneterPreisCentOhneMwst - inlaendischerPreisCentOhneMwst) * 10
    else
      0
  let rlahErgebnis :=
    Roaming.rlahEntgeltZulaessigArt4Abs1
      .teleologischUeberRueckverweisArt9Abs1
      .wortlautLueckeNachStreichung
      datum
      { roamingFall := roamingFall
        aufgeschlagenesEntgeltJeEinheit := aufschlagMilliEur
        allgemeinesAuslandsEntgeltMilliEur := 0
        fairUseGrenzeUeberschritten := some false
        tragfaehigkeitsGenehmigungAktiv := false
        tragfaehigkeitsAufschlagErforderlichArt6Abs1 := none
        bewusstAlternativTarifGewaehltArt8Abs2 := false }
  { art5aAnwendbar := art5aGilt
    roamingReguliert := Roaming.istRegulierterEndkundenRoamingdienst roamingFall
    art5aPreisZulaessig := art5aErgebnis
    roamingRlahZulaessig := rlahErgebnis }

/-- Live-Brücke zu **EuGH *Vodafone* (C-5/20)**: Verknüpft die Zero-Rating-Prüfung nach Art. 3
    Abs. 3 VO (EU) 2015/2120 mit `Roaming.rlahEntgeltZulaessigArt4Abs1` (VO (EU) 2022/612) für eine
    Nulltarif-Option, deren Datenvolumen im EU-Roaming auf das reguläre Datenvolumen angerechnet
    oder mit einem Aufschlag belegt wird. -/
structure VodafoneC5_20BrueckenErgebnis where
  netzneutralitaetArt3Abs3 : Ergebnis
  roamingRlahArt4Abs1 : Ergebnis
deriving DecidableEq, Repr

def vodafoneC5_20RoamingZeroRatingBruecke
    (datum : DatumZahl)
    (heimatMs besuchterMs : Mitgliedstaat)
    (roamingAufschlagCentProGb : Nat) : VodafoneC5_20BrueckenErgebnis where
  netzneutralitaetArt3Abs3 :=
    zeroRatingZulaessig .eugh2021StrengesPerSeVerbotArt3Abs3
      { musterReinesZeroRatingKleinerAnbieter with roamingAnrechnungOderSperre := true }
  roamingRlahArt4Abs1 :=
    Roaming.rlahEntgeltZulaessigArt4Abs1
      .teleologischUeberRueckverweisArt9Abs1
      .wortlautLueckeNachStreichung
      datum
      { roamingFall :=
          { heimatMitgliedstaat := heimatMs
            genutztesNetz := .terrestrischEU besuchterMs
            vertragErmoeglichtUnionsweitesRoaming := true
            dienst := .daten
            gegenstelleInDerUnion := true
            kunde := .verbraucher
            kontext := .voruebergehendeReise }
        aufgeschlagenesEntgeltJeEinheit := roamingAufschlagCentProGb
        allgemeinesAuslandsEntgeltMilliEur := 0
        fairUseGrenzeUeberschritten := some false
        tragfaehigkeitsGenehmigungAktiv := false
        tragfaehigkeitsAufschlagErforderlichArt6Abs1 := none
        bewusstAlternativTarifGewaehltArt8Abs2 := false }

/-! ## 3. Live-Brücke 2: Verbandsklagen-RL (RL (EU) 2020/1828 — `EuLawLean.Verbandsklagen`) -/

/-- Live-Brücke zu `Verbandsklagen.AnhangIStatus`: VO (EU) 2015/2120 steht **unmittelbar** und ohne
    Artikelbeschränkung (einschließlich des geänderten Titels zu Intra-EU-Entgelten) in
    **Anhang I Nr. `(52)`** RL (EU) 2020/1828 (`02020L1828-20260802`). -/
def offenesInternetAnhangIStatusVerbandsklagen : Verbandsklagen.AnhangIStatus :=
  .direktInAnhangI 52

/-- Gegenstand einer kollektiven Verbraucher-Verbandsklage gegen einen Verstoß gegen VO (EU) 2015/2120. -/
inductive OffenesInternetVerbandsklageGegenstand where
  /-- Verstoß gegen Netzneutralität / Zero-Rating (Art. 3) — zeitlich unbefristet! -/
  | zeroRatingVerstossArt3 (z : ZeroRatingTarifKonfiguration)
  /-- Verstoß gegen Intra-EU-Preisregeln (Art. 5a) — befristet bis `30. 6. 2032`! -/
  | intraEuPreisVerstossArt5a (l : IntraEuPreisLageArt5a)
deriving DecidableEq, Repr

/-- Live-Brücke zu `Verbandsklagen.bestimmeRegimeArt22` und
    `Verbandsklagen.unterlassungsEntscheidungZulaessigArt8`: Ist eine
    Verbandsklage-Unterlassungsentscheidung wegen eines Verstoßes gegen VO (EU) 2015/2120
    (Anhang I Nr. `(52)`) zum `datum` statthaft?
    * Vor dem `25. Juni 2023` gilt noch das Altregime der RL 2009/22/EG → `.nein`.
    * Ab dem `25. Juni 2023` sind sowohl Art.-3-Verstöße (unbefristet, auch nach `30. 6. 2032`!) als
      auch Art.-5a-Verstöße (bis `30. 6. 2032`) über Anhang I Nr. `(52)` statthaft! -/
def offenesInternetVerbandsklageUnterlassungStatthaft
    (datum : DatumZahl)
    (gegenstand : OffenesInternetVerbandsklageGegenstand)
    (unterlassungsArt : Verbandsklagen.UnterlassungsArtArt8)
    (nationaleKonsultationspflicht : Bool)
    (tageSeitKonsultation : Nat) : Ergebnis :=
  match Verbandsklagen.bestimmeRegimeArt22 datum with
  | .altesRegimeRL2009_22 => .nein
  | .neuesRegimeRL2020_1828 =>
    let verstossErgebnis : Ergebnis :=
      match gegenstand with
      | .zeroRatingVerstossArt3 z =>
        if !netzneutralitaetInKraftArt10Abs2 datum then .nein
        else ergebnisNicht (zeroRatingZulaessig .eugh2021StrengesPerSeVerbotArt3Abs3 z)
      | .intraEuPreisVerstossArt5a l =>
        if !art5aInKraft datum then .nein
        else ergebnisNicht (intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo { l with datum := datum })
    Verbandsklagen.unterlassungsEntscheidungZulaessigArt8
      { unterlassungsArt := unterlassungsArt
        verstossArt2Abs1 := verstossErgebnis
        einzelneVerbraucherWillensaeusserung := false
        tatsaechlicherVerlustOderSchadenNachgewiesen := false
        vorsatzOderFahrlaessigkeitNachgewiesen := false
        nationaleKonsultationspflichtArt8Abs4 := nationaleKonsultationspflicht
        konsultationsersuchenZugegangen := nationaleKonsultationspflicht
        verstossDurchUnternehmerBeendet := false
        tageSeitZugangKonsultationsersuchen := tageSeitKonsultation }

/-! ## 4. Live-Brücke 3: ePrivacy-RL (`EuLawLean.ePrivacy`) & DSGVO (`EuLawLean.DSGVO`) — Art. 3 Abs. 4 -/

/-- Kombiniertes Ergebnis der Prüfung einer Verkehrsmanagementmaßnahme mit Datenverarbeitung nach
    **Art. 3 Abs. 3–4 VO (EU) 2015/2120**, **Art. 5 Abs. 1 / Art. 6 ePrivacy-RL** und **DSGVO**. -/
structure DatenschutzVerkehrsmanagementBruecke where
  dsgvoAb2018UeberArt94Abs2Aktiv : Bool
  dsgvoSachlichAnwendbar : Ergebnis
  verkehrsmanagementArt3Abs3 : Ergebnis
  ePrivacyVertraulichkeitArt5Abs1 : Ergebnis
  ePrivacyVerkehrsdatenArt6 : Ergebnis
  art3Abs4Gesamtkonform : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke zu `EuLawLean.DSGVO` und `EuLawLean.ePrivacy` (verankert in **Art. 3 Abs. 4
    VO (EU) 2015/2120**): Prüft, ob eine Verkehrsmanagementmaßnahme mit Verarbeitung
    personenbezogener Daten (z. B. Deep Packet Inspection konkreter Inhalte vs. rein technische
    Übertragungsspeicherung) zugleich Art. 3 Abs. 3–4 VO (EU) 2015/2120, Art. 5 Abs. 1 / Art. 6
    ePrivacy-RL und der über Art. 94 Abs. 2 DSGVO anwendbaren DSGVO genügt. -/
def verkehrsmanagementDatenschutzBruecke
    (datum : DatumZahl)
    (v : VerkehrsmanagementLageArt3Abs3)
    (datenverarbeitungErforderlichUndVerhaeltnismaessigArt3Abs4 : Option Bool)
    (gesetzlicheErmaechtigungEPrivacyArt15 : Option Bool) :
    DatenschutzVerkehrsmanagementBruecke :=
  let dsgvoAktiv := DSGVO.zeitlichAnwendbar datum
  let dsgvoSachlich :=
    DSGVO.sachlichAnwendbar
      { personenbezogen := .ja
        verarbeitungsart := .automatisiert
        haushaltsausnahme := some false
        sonstigeAusnahmeArt2 := false }
  let vmArt3 := verkehrsmanagementZulaessigArt3Abs3 .deAlternativOder v
  let ePrivArt5 :=
    ePrivacy.kommunikationsZugriffZulaessigArt5Abs1
      { zugriffDurchAnderePersonAlsNutzer := true
        einwilligungBetroffenerNutzer := none
        gesetzlicheErmaechtigungArt15Abs1 := gesetzlicheErmaechtigungEPrivacyArt15
        nurTechnischeSpeicherungFuerWeiterleitung := !v.ueberwachtKonkretenInhalt
        geschaeftlicheNachweisaufzeichnungArt5Abs2 := some false }
  let ePrivArt6 :=
    ePrivacy.verkehrsdatenVerarbeitungZulaessigArt6
      { zweck := .nachrichtenuebertragung
        anonymisiert := false
        uebertragungAbgeschlossen := v.laengerAlsErforderlichAufrechterhalten
        abrechnungsOderAnfechtungsfristAbgelaufen := true
        vorherigeMitteilungArt6Abs4 := true
        einwilligung := none
        aufErforderlichesMassUndZeitraumBeschraenkt := datenverarbeitungErforderlichUndVerhaeltnismaessigArt3Abs4
        nurZustaendigeWeisungsgebundenePersonenArt6Abs5 := true
        zustaendigesGremiumUndRechtskonformArt6Abs6 := none
        nationaleErmaechtigungArt15Abs1 := gesetzlicheErmaechtigungEPrivacyArt15 }
  let gesamt :=
    ergebnisUnd vmArt3
      (ergebnisUnd (vonOption datenverarbeitungErforderlichUndVerhaeltnismaessigArt3Abs4)
        (ergebnisUnd ePrivArt5 ePrivArt6))
  { dsgvoAb2018UeberArt94Abs2Aktiv := dsgvoAktiv
    dsgvoSachlichAnwendbar := dsgvoSachlich
    verkehrsmanagementArt3Abs3 := vmArt3
    ePrivacyVertraulichkeitArt5Abs1 := ePrivArt5
    ePrivacyVerkehrsdatenArt6 := ePrivArt6
    art3Abs4Gesamtkonform := gesamt }

/-! ## 5. Live-Brücke 4: DSA (VO (EU) 2022/2065 — `EuLawLean.DSA`) — Sperranordnungen & Überwachungsverbot -/

/-- Kombiniertes Ergebnis der Schnittstelle **Art. 3 Abs. 3 VO (EU) 2015/2120 × Art. 4, 8 DSA**. -/
structure DsaSperranordnungBrueckenErgebnis where
  dsaDurchleitungsPrivilegArt4 : Ergebnis
  dsaAnordnungTrotzPrivilegArt4Abs3 : Ergebnis
  dsaUeberwachungZulaessigArt8 : Ergebnis
  offenesInternetSperreArt3Abs3a : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke zu `EuLawLean.DSA`: Verknüpft das Durchleitungsprivileg (`DSA.haftungsausschlussArt4`),
    die Zulässigkeit behördlicher/gerichtlicher Sperranordnungen (`DSA.anordnungZulaessig`) und das
    Verbot allgemeiner Überwachungspflichten (`DSA.art8Zulaessig`) mit Art. 3 Abs. 3 UAbs. 2–3
    Buchst. a VO (EU) 2015/2120. -/
def dsaSperranordnungBruecke
    (ueberwachung : DSA.Ueberwachungspflicht)
    (rechtsgrundlageUnionsrechtskonform : Option Bool)
    (verfuegungBefugt : Option Bool)
    (soweitUndSolangeErforderlich : Option Bool) : DsaSperranordnungBrueckenErgebnis :=
  let priv := DSA.haftungsausschlussArt4 DSA.neutralerZugang
  let sperre :=
    verkehrsmanagementZulaessigArt3Abs3 .deAlternativOder
      { musterAngemessenesManagement with
        gehtUeberAngemessenesManagementHinaus := true
        ausnahmeGrund := .rechtsbefolgung_a rechtsgrundlageUnionsrechtskonform verfuegungBefugt
        soweitUndSolangeErforderlich := soweitUndSolangeErforderlich }
  { dsaDurchleitungsPrivilegArt4 := priv
    dsaAnordnungTrotzPrivilegArt4Abs3 := DSA.anordnungZulaessig priv
    dsaUeberwachungZulaessigArt8 := DSA.art8Zulaessig ueberwachung
    offenesInternetSperreArt3Abs3a := sperre }

/-! ## 6. Live-Brücke 5: EAA (RL (EU) 2019/882 — `EuLawLean.EAA`) — Barrierefreiheit & Kleinst-ISPs -/

/-- Kombiniertes Ergebnis der Schnittstelle **VO (EU) 2015/2120 × EAA (RL (EU) 2019/882)**:
    Öffentliche Internetzugangsdienste für Verbraucher (kein reines M2M) und Verbraucherendgeräte
    (Art. 3 Abs. 1 Routerfreiheit) unterliegen dem EAA; Kleinst-ISPs sind zwar nach Art. 4 Abs. 5
    EAA von den Dienstleistungs-Barrierefreiheitspflichten befreit, **nicht** jedoch von Art. 3–4
    VO (EU) 2015/2120! -/
structure EaaInternetzugangBrueckenStatus where
  eaaInternetzugangDienstErfasst : Bool
  eaaEndgeraetErfasst : Bool
  eaaKleinstIspBefreitArt4Abs5 : Bool
  offenesInternetTransparenzPflichtTrotzKleinstIsp : Ergebnis
deriving DecidableEq, Repr

def eaaInternetzugangBruecke
    (nurM2mUebertragung : Bool)
    (beschaeftigte umsatzEur bilanzEur : Nat) : EaaInternetzugangBrueckenStatus :=
  let kennzahlen : EAA.UnternehmensKennzahlen :=
    { beschaeftigte := beschaeftigte
      jahresumsatzEur := umsatzEur
      jahresbilanzsummeEur := bilanzEur }
  { eaaInternetzugangDienstErfasst :=
      EAA.dienstleistungSachlichErfasstArt2Abs2
        .spezialitaetArt2Abs2c (.elektronischeKommunikation nurM2mUebertragung)
    eaaEndgeraetErfasst :=
      EAA.produktSachlichErfasstArt2Abs1 .verbraucherendgeraetKommunikation
    eaaKleinstIspBefreitArt4Abs5 :=
      EAA.befreitAlsKleinstunternehmenArt4Abs5
        .wortlautArt3Nr23EigeneKennzahlen .dienstleistung kennzahlen
    offenesInternetTransparenzPflichtTrotzKleinstIsp :=
      transparenzPflichtErfuelltArt4Abs1
        { musterFestnetzTransparenz with informationenVeroeffentlichtUabs2 := false } }

/-! ## 7. Theoreme zu Stichtags-Synchronität und allen fünf Live-Cross-Act-Brücken -/

/-- **Synchronität mit der Roaming-VO (ErwG 86 GIA):** Art. 5a VO (EU) 2015/2120 (Art. 10 Abs. 5)
    und VO (EU) 2022/612 (Art. 24 UAbs. 3) laufen exakt am selben Tag (`30. Juni 2032`) aus — und
    auch die Kommissions-Überprüfungen fallen auf denselben Tag (`30. Juni 2027`)! -/
theorem art5a_und_roaming_gemeinsames_auslaufen :
    stichtagArt5aAuslaufen = Roaming.stichtagAuslaufen := rfl

theorem art5a_und_roaming_gemeinsame_ueberpruefung_2027 :
    stichtagArt5aUeberpruefung = Roaming.stichtagZwischenberichtArt21 := rfl

/-- Art. 10 Abs. 2 vs. Abs. 5: Nach dem `30. Juni 2032` läuft Art. 5a aus, während die
    Netzneutralitätsregeln (Art. 3–6) unbefristet weiter gelten! -/
theorem nach_20320630_netzneutralitaet_weiter_art5a_ausgelaufen :
    art5aInKraft 20320630 = true ∧
    art5aInKraft 20320701 = false ∧
    netzneutralitaetInKraftArt10Abs2 20320701 = true :=
  ⟨rfl, rfl, rfl⟩

/-- Art. 17 i. V. m. Art. 19 Abs. 3 Buchst. b VO (EU) 2024/1309 (GIA): Nahtlose Verlängerung
    zwischen altem Auslaufdatum `14. 5. 2024` und GIA-Anwendungsbeginn `15. 5. 2024` ohne Lücke. -/
theorem art5a_verlaengerung_2024_nahtlos :
    stichtagArt5aAltAuslaufen + 1 = stichtagGiaArt17Beginn ∧
    art5aInKraft 20240514 = true ∧
    art5aInKraft 20240515 = true :=
  ⟨rfl, rfl, rfl⟩

/-- Art. 10 Abs. 3: Nationale Übergangsregeln enden exakt mit Ablauf des `31. 12. 2016`. -/
theorem art10_3_uebergangsgrenze_20161231 :
    nationaleUebergangsmassnahmeZulaessigArt10Abs3 20161231 true true = true ∧
    nationaleUebergangsmassnahmeZulaessigArt10Abs3 20170101 true true = false :=
  ⟨rfl, rfl⟩

/-- **Live-Brücke 1a (Geschäftskunden-Paradoxon Intra-EU vs. Roaming):**
    Ruft ein deutscher Geschäftskunde von zu Hause (`DE → FR`) für `50 Cent/Min` an (Inland `0 Cent`),
    greift Art. 5a **nicht** (`art5aAnwendbar = false`, `.offen`) und Roaming **nicht** (`false`);
    ruft derselbe Geschäftskunde hingegen aus dem EU-Roaming (`AT → FR`) für `50 Cent/Min` an,
    greift die Roaming-VO und verbietet den Aufschlag streng (`roamingRlahZulaessig = .nein`)! -/
theorem bruecke_roaming_geschaeftskunden_paradoxon :
    let zuHause := intraEuVsRoamingBruecke 20260601 .DE .DE .FR .geschaeftskunde 50 0
    let imRoaming := intraEuVsRoamingBruecke 20260601 .DE .AT .FR .geschaeftskunde 50 0
    zuHause.art5aAnwendbar = false ∧
    zuHause.roamingReguliert = false ∧
    zuHause.art5aPreisZulaessig = .offen ∧
    imRoaming.roamingReguliert = true ∧
    imRoaming.roamingRlahZulaessig = .nein :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- **Live-Brücke 1b (Verbraucher-Preisparadoxon vor 2029):**
    Bei einem inländischen Flatrate-Verbraucher (`inland = 0 Cent/Min`) sind `19 Cent/Min` von
    `DE → FR` (zu Hause) unter Art. 5a Abs. 1 zulässig (`.ja`), derselbe Anruf `AT → FR` im
    EU-Roaming hingegen wegen RLAH strikt unzulässig (`.nein`)! -/
theorem bruecke_roaming_verbraucher_preisparadoxon_vor_2029 :
    let zuHause := intraEuVsRoamingBruecke 20260601 .DE .DE .FR .verbraucher 19 0
    let imRoaming := intraEuVsRoamingBruecke 20260601 .DE .AT .FR .verbraucher 19 0
    zuHause.art5aAnwendbar = true ∧
    zuHause.art5aPreisZulaessig = .ja ∧
    imRoaming.roamingReguliert = true ∧
    imRoaming.roamingRlahZulaessig = .nein :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- **Live-Brücke 1c (EuGH *Vodafone* C-5/20 — Roaming-Zero-Rating):**
    Eine Zero-Rating-Option mit Roaming-Aufschlag verletzt **doppelt** sowohl Art. 3 Abs. 3
    VO (EU) 2015/2120 (`.nein`) als auch Art. 4 Abs. 1 Roaming-VO (`.nein`). -/
theorem bruecke_vodafone_c5_20_doppelverstoss :
    let r := vodafoneC5_20RoamingZeroRatingBruecke 20260601 .DE .AT 50
    r.netzneutralitaetArt3Abs3 = .nein ∧ r.roamingRlahArt4Abs1 = .nein :=
  ⟨rfl, rfl⟩

/-- **Live-Brücke 1d (FUP-Aufschlags-Asymmetrie Roaming-VO vs. Art. 5a Abs. 8 + DVO 2025/2592):**
    Im Roaming deckelt Art. 9 Abs. 1 VO (EU) 2022/612 ab 2025 abgehende Sprachaufschläge nach FUP
    streng auf `19 Milli-EUR/Min` (`0,019 EUR/Min`), während Art. 5a Abs. 8 + DVO (EU) 2025/2592
    einen Aufschlag von `100 Cent/Min` (`1,00 EUR/Min` = mehr als das 52-Fache!) ungedeckelt zulässt! -/
theorem bruecke_fup_deckel_asymmetrie_roaming_vs_intraEu :
    Roaming.sprachVorleistungsobergrenzeMilliEurArt9 20260601 = some 19 ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20260601
        berechneterPreisCentOhneMwst := 100
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true
        fupVolumenUeberschrittenDvo2025_2592 := true
        fupVertraglichUnd80ProzentWarnungErfuellt := true } = .ja :=
  ⟨rfl, rfl⟩

/-- **Live-Brücke 2 (Verbandsklagen-RL Anhang I Nr. `(52)`):**
    * Vor dem `25. 6. 2023` (Altregime RL 2009/22/EG): nicht nach RL (EU) 2020/1828 statthaft (`.nein`).
    * Ab dem `25. 6. 2023`: Sowohl Zero-Rating-Verstöße (Art. 3) als auch überhöhte Intra-EU-Preise
      (Art. 5a: `20 Cent/Min`) sind ohne Nachweis von Verschulden oder Schaden statthaft (`.ja`).
    * Nach dem `30. 6. 2032`: Zero-Rating bleibt nach Anhang I Nr. `(52)` unbefristet statthaft (`.ja`),
      während Art. 5a ausgelaufen ist (`.nein`)! -/
theorem bruecke_verbandsklagen_stichtage_und_fortbestand :
    offenesInternetAnhangIStatusVerbandsklagen = .direktInAnhangI 52 ∧
    offenesInternetVerbandsklageUnterlassungStatthaft 20230624
      (.zeroRatingVerstossArt3 musterReinesZeroRatingKleinerAnbieter) .endgueltigeEntscheidung false 0 = .nein ∧
    offenesInternetVerbandsklageUnterlassungStatthaft 20230625
      (.zeroRatingVerstossArt3 musterReinesZeroRatingKleinerAnbieter) .endgueltigeEntscheidung false 0 = .ja ∧
    offenesInternetVerbandsklageUnterlassungStatthaft 20260601
      (.intraEuPreisVerstossArt5a { musterIntraEuPreisBasis with berechneterPreisCentOhneMwst := 20 })
      .endgueltigeEntscheidung false 0 = .ja ∧
    offenesInternetVerbandsklageUnterlassungStatthaft 20320701
      (.zeroRatingVerstossArt3 musterReinesZeroRatingKleinerAnbieter) .endgueltigeEntscheidung false 0 = .ja ∧
    offenesInternetVerbandsklageUnterlassungStatthaft 20320701
      (.intraEuPreisVerstossArt5a { musterIntraEuPreisBasis with berechneterPreisCentOhneMwst := 20 })
      .endgueltigeEntscheidung false 0 = .nein :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Live-Brücke 3 (ePrivacy & DSGVO — Art. 3 Abs. 4 VO (EU) 2015/2120):**
    Deep Packet Inspection (DPI) konkreter Inhalte verletzt ab Geltung der DSGVO kumulativ Art. 3
    Abs. 3 UAbs. 2 VO (EU) 2015/2120 (`.nein`) **und** Art. 5 Abs. 1 ePrivacy-RL (`.nein`); ein
    angemessenes, nicht inhaltsüberwachendes Verkehrsmanagement genügt hingegen beiden Regimen (`.ja`). -/
theorem bruecke_ePrivacy_dsgvo_dpi_doppelverstoss :
    let dpi := verkehrsmanagementDatenschutzBruecke 20260601
      { musterAngemessenesManagement with ueberwachtKonkretenInhalt := true }
      (some true) (some false)
    let sauber := verkehrsmanagementDatenschutzBruecke 20260601
      musterAngemessenesManagement (some true) (some false)
    dpi.dsgvoAb2018UeberArt94Abs2Aktiv = true ∧
    dpi.dsgvoSachlichAnwendbar = .ja ∧
    dpi.verkehrsmanagementArt3Abs3 = .nein ∧
    dpi.ePrivacyVertraulichkeitArt5Abs1 = .nein ∧
    dpi.art3Abs4Gesamtkonform = .nein ∧
    sauber.verkehrsmanagementArt3Abs3 = .ja ∧
    sauber.ePrivacyVertraulichkeitArt5Abs1 = .ja ∧
    sauber.ePrivacyVerkehrsdatenArt6 = .ja ∧
    sauber.art3Abs4Gesamtkonform = .ja :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Live-Brücke 4 (DSA × Art. 3 Abs. 3 Buchst. a VO (EU) 2015/2120):**
    * Eine spezifische, unionsrechtskonforme und erforderliche behördliche/gerichtliche Sperranordnung
      ist nach Art. 3 Abs. 3 UAbs. 3 Buchst. a VO (EU) 2015/2120 zulässig (`.ja`), obwohl der
      Zugangsanbieter das DSA-Durchleitungsprivileg genießt (Art. 4 Abs. 1, 3 DSA).
    * Eine allgemeine Überwachungspflicht ist nach Art. 8 DSA strikt verboten (`.nein`). -/
theorem bruecke_dsa_sperranordnung_vs_allgemeine_ueberwachung :
    let spezifisch := dsaSperranordnungBruecke .spezifisch (some true) (some true) (some true)
    let allgemein := dsaSperranordnungBruecke .allgemein (some false) (some false) (some false)
    spezifisch.dsaDurchleitungsPrivilegArt4 = .ja ∧
    spezifisch.dsaAnordnungTrotzPrivilegArt4Abs3 = .offen ∧
    spezifisch.offenesInternetSperreArt3Abs3a = .ja ∧
    allgemein.dsaUeberwachungZulaessigArt8 = .nein ∧
    allgemein.offenesInternetSperreArt3Abs3a = .nein :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- **Live-Brücke 5 (EAA × Art. 4 Abs. 1 VO (EU) 2015/2120):**
    Ein Kleinst-ISP (`5` Beschäftigte, `500.000 EUR` Umsatz) ist zwar nach Art. 4 Abs. 5 EAA von den
    Dienstleistungs-Barrierefreiheitspflichten befreit (`true`), bleibt aber den Transparenz- und
    Veröffentlichungspflichten des Art. 4 Abs. 1 VO (EU) 2015/2120 uneingeschränkt unterworfen
    (`.nein` bei fehlender Veröffentlichung)! -/
theorem bruecke_eaa_kleinst_isp_keine_befreiung_von_art4 :
    let status := eaaInternetzugangBruecke false 5 500000 500000
    status.eaaInternetzugangDienstErfasst = true ∧
    status.eaaEndgeraetErfasst = true ∧
    status.eaaKleinstIspBefreitArt4Abs5 = true ∧
    status.offenesInternetTransparenzPflichtTrotzKleinstIsp = .nein :=
  ⟨rfl, rfl, rfl, rfl⟩

end EuLawLean.OffenesInternet
