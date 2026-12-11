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
  - `31. 12. 2024` → `1. 1. 2025` → `17. 12. 2025` / `18. 12. 2025` / `19. 12. 2025`: Erlass der
    DVO (EU) 2025/2592 (`32025R2592`) **351 Tage** nach Frist (`17. 12. 2025`), Veröffentlichung
    **352 Tage** nach Frist (`18. 12. 2025`), **352 Tage** (`1. 1.`–`18. 12. 2025`) ohne anwendbare
    DVO bei fortbestehenden Preisobergrenzen des Art. 5a Abs. 1;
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
       dem Heimatmitgliedstaat nach Frankreich fallen nicht unter Roaming (`roamingReguliert = false`),
       sondern nur unter Art. 5a (Verbraucher-only, bis 2029 gedeckelt bei `19 Cent/Min`); Anrufe
       desselben (auch Geschäfts-!) Kunden aus einem besuchten EU-Mitgliedstaat nach Frankreich
       genießen hingegen RLAH (`0 EUR` Aufschlag via `Roaming.rlahEntgeltZulaessigArt4Abs1`)!
       `roamingReguliert` berücksichtigt dabei auch den zeitlichen Geltungsbereich der VO (EU) 2022/612
       (`Roaming.verordnungInKraft datum`, bis `30. 6. 2032`).
     - Live-Brücke zu **EuGH *Vodafone* (C-854/19 vom 2. 9. 2021, Rn. 32–34 zu Art. 3 Abs. 3 VO
       (EU) 2015/2120)**: Getrennte Prüfung von volumenbezogener Nulltarif-Anrechnung im Roaming und
       Geldaufschlag sowie Berücksichtigung des Anwendungsbeginns der VO (EU) 2022/612 (`1. 7. 2022`)
       gegenüber dem Urteilstag (`2. 9. 2021`, noch Vorgänger-VO (EU) Nr. 531/2012).
     - Asymmetrie der FUP-Aufschlagsdeckelung: `Roaming.sprachAufschlagZulaessigArt8Abs1a` deckelt
       abgehende Roaming-Sprachaufschläge ab 2025 über **Art. 8 Abs. 1 Buchst. a i. V. m. dem
       Rückverweis in Art. 9 Abs. 2 auf Art. 9 Abs. 1** (teleologische Lesart) streng auf
       `19 Milli-EUR/Min` (`0,019 EUR/Min`), während Art. 5a Abs. 8 + DVO (EU) 2025/2592 keine
       bezifferte Euro-Obergrenze enthalten (Ergebnis `.offen` statt `.nein`, aber auch kein blindes `.ja`).
  2. **`EuLawLean.Verbandsklagen` (RL (EU) 2020/1828):**
     - Direkte Listung der gesamten VO (EU) 2015/2120 (ohne Artikelbeschränkung, inkl. geänderten
       Titels zu Intra-EU-Entgelten) in **Anhang I Nr. `(52)`** (`02020L1828-20260802`), live gekoppelt
       mit `Verbandsklagen.bestimmeRegimeArt22` (am `klageDatum` ab `25. 6. 2023`),
       `Verbandsklagen.anwendungsbereichEroeffnetArt2` (Kollektivinteressen und beendete Verstöße am
       getrennten `verstossDatum`) und `Verbandsklagen.unterlassungsEntscheidungZulaessigArt8`.
  3. **`EuLawLean.ePrivacy` (RL 2002/58/EG) & `EuLawLean.DSGVO` (VO (EU) 2016/679):**
     - Unmittelbar verankert in **Art. 3 Abs. 4 VO (EU) 2015/2120** (gesetzliche Umleitung des
       RL-95/46/EG-Verweises auf die DSGVO ab `25. 5. 2018` über Art. 94 Abs. 2 DSGVO);
     - Übergibt den konkreten Verarbeitungsvorgang samt DSGVO-Anwendbarkeit (`24. 5.` vs. `25. 5. 2018`),
       datenschutzrechtlicher Rechtsgrundlage sowie getrennter ePrivacy-Art.-5/6-Prüfung (ohne
       fehlende Inhaltsüberwachung mit rein technischer Weiterleitungsspeicherung gleichzusetzen).
  4. **`EuLawLean.DSA` (VO (EU) 2022/2065):**
     - Live gekoppelt mit `DSA.haftungsausschlussArt4`, `DSA.anordnungZulaessig` und
       `DSA.art8Zulaessig`: Das Durchleitungsprivileg lässt Anordnungen nach Art. 4 Abs. 3 DSA
       grundsätzlich zu, erfordert aber eine gesonderte Prüfung ihrer konkreten Rechtmäßigkeit
       (Art. 8–9 DSA); allgemeine Überwachungsanordnungen (`.allgemein`) verletzen Art. 8 DSA und
       schließen Unionsrechtskonformität nach Art. 3 Abs. 3 Buchst. a VO (EU) 2015/2120 konsistent aus (`.nein`)!
  5. **`EuLawLean.EAA` (RL (EU) 2019/882):**
     - Parametrisiert mit dem konkreten Fall (Internetzugangsdienst vs. reine M2M-Übertragung,
       konkretes Verbraucherendgerät nach Art. 2 Abs. 1 EAA, Unternehmenskennzahlen nach Art. 4
       Abs. 5 EAA und tatsächliche Transparenzangaben nach Art. 4 Abs. 1 VO (EU) 2015/2120).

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

/-- Art. 10 Abs. 3 Satz 1 (Stichtag der Altmaßnahme vs. Inkrafttreten nach Art. 10 Abs. 1):
    Galt eine nationale Maßnahme bzw. ein Selbstregulierungssystem bereits **vor dem 29. November 2015**
    (dem Tag des Inkrafttretens der Verordnung)? -/
def istNationaleAltmassnahmeVorInkrafttretenArt10Abs3
    (geltungsbeginnMassnahmeDatum : DatumZahl) : Bool :=
  geltungsbeginnMassnahmeDatum < stichtagInkrafttreten

/-- Art. 10 Abs. 3 i. V. m. Art. 10 Abs. 2: Greift die Bestandsschutz-Ausnahme **von Art. 3 Abs. 2–3**
    am Kalenderdatum `datum` für eine vor dem `29. 11. 2015` geltende und bis `30. 4. 2016`
    mitgeteilte nationale Maßnahme?
    * Inkrafttreten und Altmaßnahmen-Stichtag (`29. 11. 2015` = `stichtagInkrafttreten`) sind streng
      vom **Anwendungsbeginn des Art. 3** (`30. 4. 2016` = `stichtagAllgemeineGeltung`, Art. 10 Abs. 2)
      zu trennen!
    * Vor dem `30. 4. 2016` (auch am `29. 11. 2015` und `29. 4. 2016`) ist Art. 3 noch gar nicht
      anwendbar (`netzneutralitaetInKraftArt10Abs2 datum = false`), sodass die Übergangsausnahme
      von Art. 3 noch nicht greift (`false`).
    * Die Bestandsschutz-Ausnahme von Art. 3 greift exakt im Zeitraum
      `20160430 ≤ datum ≤ 20161231` (`30. April 2016` bis `31. Dezember 2016`). -/
def nationaleUebergangsmassnahmeZulaessigArt10Abs3
    (datum : DatumZahl)
    (vor29Nov2015Geltend : Bool)
    (bis30April2016Mitgeteilt : Bool) : Bool :=
  vor29Nov2015Geltend &&
  bis30April2016Mitgeteilt &&
  netzneutralitaetInKraftArt10Abs2 datum &&
  datum ≤ stichtagNationaleAltregelnEnde

/-- Art. 5a Abs. 1 i. V. m. Art. 10 Abs. 5 (i. d. F. GIA Art. 17): Gilt Art. 5a am `datum`?
    (`20190515 ≤ datum ≤ 20320630`). -/
def art5aInKraft (datum : DatumZahl) : Bool :=
  stichtagArt5aBeginn ≤ datum && datum ≤ stichtagArt5aAuslaufen

/-! ## 2. Live-Brücke 1: Roaming-VO (VO (EU) 2022/612 — `EuLawLean.Roaming`) -/

/-- Vergleichender Regulierungsstatus für grenzüberschreitende EU-Sprachanrufe (Heimat-MS vs.
    besuchtes EU-Netz) zwischen **Art. 5a VO (EU) 2015/2120** und **VO (EU) 2022/612**.
    Sowohl `art5aAnwendbar` als auch `roamingReguliert` berücksichtigen den zeitlichen
    Geltungsbereich des jeweiligen Rechtsakts (`art5aInKraft datum` bzw. `Roaming.verordnungInKraft datum`,
    beide bis `30. 6. 2032`). -/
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
      `AT → FR` ohne Aufschlag zum Inlandstarif läuft!
    * Nach dem `30. 6. 2032` (`20320701`) sind beide Regime abgelaufen: sowohl `art5aAnwendbar` als
      auch `roamingReguliert` sind `false`, und beide Entgeltprüfungen liefern `.offen`. -/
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
          altTarifVor15Mai2019 := false
          bestaetigungBis15Juli2019ErfolgtArt5aAbs3 := true
          nrbTragfaehigkeitsAusnahmeAktiv := false
          nrbGenehmigterHoechstpreisCent := 0
          anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := false
          fupLageDvo2025_2592 := musterFairUseKonformDvo2025_2592
          durchfuehrungsrechtsaktArt5aAbs7Erlassen := true
          schutzvorkehrungenArt5aAbs7Konform := none }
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
    roamingReguliert :=
      Roaming.verordnungInKraft datum && Roaming.istRegulierterEndkundenRoamingdienst roamingFall
    art5aPreisZulaessig := art5aErgebnis
    roamingRlahZulaessig := rlahErgebnis }

/-- Live-Brücke zu **EuGH *Vodafone* (Rs. C-854/19 vom 2. 9. 2021 — Roaming-Nulltarif, Rn. 32–34
    zu Art. 3 Abs. 3 VO (EU) 2015/2120)**:
    * Trennt die volumenbezogene **Nulltarif-Anrechnung auf das Datenvolumen** im Roaming strikt von
      einem monetären **Geldaufschlag** (`roamingAufschlagCentProGb`): Auch bei `0` Cent Geldaufschlag
      darf eine Nulltarif-Anrechnung im Roaming unter VO (EU) 2022/612 nicht durch `.ja` bestätigt
      werden (`roamingNulltarifAnrechnungArt4Abs1_2 = .nein`, `roamingGesamtArt4 = .nein`)!
    * Berücksichtigt den zeitlichen Anwendungsbeginn der **VO (EU) 2022/612** (`1. 7. 2022`): Am
      Urteilstag `2. 9. 2021` galt noch die Vorgänger-VO (EU) Nr. 531/2012, sodass die Prüfung nach
      VO (EU) 2022/612 ehrlich `.offen` liefert, während Art. 3 Abs. 3 VO (EU) 2015/2120 (der
      entscheidungstragende Maßstab aus C-854/19 Rn. 32–34) bereits `.nein` ergibt! -/
structure VodafoneC854_19BrueckenErgebnis where
  netzneutralitaetArt3Abs3 : Ergebnis
  vo2022_612AnwendbarAmDatum : Bool
  roamingGeldaufschlagArt4Abs1 : Ergebnis
  roamingNulltarifAnrechnungArt4Abs1_2 : Ergebnis
  roamingGesamtArt4 : Ergebnis
deriving DecidableEq, Repr

def vodafoneC854_19RoamingZeroRatingBruecke
    (datum : DatumZahl)
    (heimatMs besuchterMs : Mitgliedstaat)
    (nulltarifImRoamingAufDatenvolumenAngerechnet : Bool)
    (roamingAufschlagCentProGb : Nat) : VodafoneC854_19BrueckenErgebnis :=
  let netzneutral :=
    zeroRatingZulaessig .eugh2021StrengesPerSeVerbotArt3Abs3
      { musterReinesZeroRatingKleinerAnbieter with
        roamingAnrechnungOderSperre := nulltarifImRoamingAufDatenvolumenAngerechnet }
  let vo2022Aktiv := Roaming.verordnungInKraft datum
  let roamingFall : Roaming.EndkundenRoamingFall :=
    { heimatMitgliedstaat := heimatMs
      genutztesNetz := .terrestrischEU besuchterMs
      vertragErmoeglichtUnionsweitesRoaming := true
      dienst := .daten
      gegenstelleInDerUnion := true
      kunde := .verbraucher
      kontext := .voruebergehendeReise }
  let geldzulaessig :=
    Roaming.rlahEntgeltZulaessigArt4Abs1
      .teleologischUeberRueckverweisArt9Abs1
      .wortlautLueckeNachStreichung
      datum
      { roamingFall := roamingFall
        aufgeschlagenesEntgeltJeEinheit := roamingAufschlagCentProGb
        allgemeinesAuslandsEntgeltMilliEur := 0
        fairUseGrenzeUeberschritten := some false
        tragfaehigkeitsGenehmigungAktiv := false
        tragfaehigkeitsAufschlagErforderlichArt6Abs1 := none
        bewusstAlternativTarifGewaehltArt8Abs2 := false }
  let anrechnungZulaessig : Ergebnis :=
    if !vo2022Aktiv || !Roaming.istRegulierterEndkundenRoamingdienst roamingFall then
      -- Am Urteilstag (2. 9. 2021) galt noch Vorgänger-VO (EU) Nr. 531/2012 (nicht VO 2022/612);
      -- ohne Auslandsroaming greift Art. 4 VO 2022/612 ebenfalls nicht.
      .offen
    else if nulltarifImRoamingAufDatenvolumenAngerechnet then
      -- Anrechnung von Nulltarif-Verkehr auf das reguläre Datenvolumen im EU-Roaming stellt eine
      -- Schlechterstellung gegenüber den Inlandskonditionen dar (Art. 4 Abs. 1–2 VO 2022/612),
      -- auch bei `roamingAufschlagCentProGb = 0`!
      .nein
    else
      .ja
  { netzneutralitaetArt3Abs3 := netzneutral
    vo2022_612AnwendbarAmDatum := vo2022Aktiv
    roamingGeldaufschlagArt4Abs1 := geldzulaessig
    roamingNulltarifAnrechnungArt4Abs1_2 := anrechnungZulaessig
    roamingGesamtArt4 := ergebnisUnd geldzulaessig anrechnungZulaessig }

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

/-- Live-Brücke zu `Verbandsklagen.bestimmeRegimeArt22`,
    `Verbandsklagen.anwendungsbereichEroeffnetArt2` und
    `Verbandsklagen.unterlassungsEntscheidungZulaessigArt8`:
    * **`klageDatum`** bestimmt das Verfahrensregime nach Art. 22 RL (EU) 2020/1828 (ab `25. 6. 2023`).
    * **`verstossDatum`** bestimmt die materielle Geltung und Rechtmäßigkeit der VO (EU) 2015/2120
      im Zeitpunkt des Verstoßes (z. B. ein Art.-5a-Verstoß vom `30. 6. 2032` bleibt bei Klageerhebung
      am `1. 7. 2032` nach Art. 2 Abs. 1 Satz 3 als beendeter Verstoß erfasst!).
    * **`kollektivinteressenVerbraucherBetroffenOderBedroht`** prüft die Voraussetzung des Art. 2
      Abs. 1 RL (EU) 2020/1828 (Beeinträchtigung oder Gefährdung kollektiver Verbraucherinteressen).
    * **`lesartVakuum`** (`Option LesartArt5aAbs8Vakuum2025 := none`): Für den Auslegungsstreit
      im 2025er Vakuum ohne DVO (Art. 5a Abs. 8, `1. 1. 2025`–`18. 12. 2025`) wird bei `none`
      (Standard) keine Lesart stillschweigend erzwungen — fallen beide Lesarten auseinander (z. B.
      `25/25` Cent am `1. 8. 2025`), bleibt der materielle Verstoß und damit bei betroffenem
      Kollektivinteresse auch die Statthaftigkeit ehrlich `.offen`; bei expliziter Wahl
      (`some lesart`) wird die gewählte Lesart zugrunde gelegt! -/
def offenesInternetVerbandsklageUnterlassungStatthaft
    (klageDatum : DatumZahl)
    (verstossDatum : DatumZahl)
    (gegenstand : OffenesInternetVerbandsklageGegenstand)
    (kollektivinteressenVerbraucherBetroffenOderBedroht : Option Bool)
    (zeitstatus : Verbandsklagen.VerstossZeitstatus)
    (unterlassungsArt : Verbandsklagen.UnterlassungsArtArt8)
    (nationaleKonsultationspflicht : Bool)
    (tageSeitKonsultation : Nat)
    (lesartVakuum : Option LesartArt5aAbs8Vakuum2025 := none) : Ergebnis :=
  match Verbandsklagen.bestimmeRegimeArt22 klageDatum with
  | .altesRegimeRL2009_22 => .nein
  | .neuesRegimeRL2020_1828 =>
    let materiellerVerstoss : Ergebnis :=
      match gegenstand with
      | .zeroRatingVerstossArt3 z =>
        if !netzneutralitaetInKraftArt10Abs2 verstossDatum then .nein
        else ergebnisNicht (zeroRatingZulaessig .eugh2021StrengesPerSeVerbotArt3Abs3 z)
      | .intraEuPreisVerstossArt5a l =>
        if !art5aInKraft verstossDatum then .nein
        else
          let lageAmVerstossDatum := { l with datum := verstossDatum }
          let preisZulaessig : Ergebnis :=
            match lesartVakuum with
            | some lesart => intraEuPreisZulaessigArt5a lesart lageAmVerstossDatum
            | none =>
              let rGesperrt :=
                intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo lageAmVerstossDatum
              let rFreiwillig :=
                intraEuPreisZulaessigArt5a .freiwilligeGleichpreisOptionTrotzFehlenderDvo lageAmVerstossDatum
              if rGesperrt == rFreiwillig then rGesperrt else .offen
          ergebnisNicht preisZulaessig
    let verstossOpt : Option Bool :=
      match materiellerVerstoss with
      | .ja => some true
      | .nein => some false
      | .offen => none
    let anwendungsbereichArt2 : Ergebnis :=
      Verbandsklagen.anwendungsbereichEroeffnetArt2
        { verstossDurchUnternehmer := verstossOpt
          normInAnhangI :=
            match offenesInternetAnhangIStatusVerbandsklagen with
            | .direktInAnhangI _ => true
            | _ => false
          kollektivinteressenVerbraucherBetroffenOderBedroht :=
            kollektivinteressenVerbraucherBetroffenOderBedroht
          zeitstatus := zeitstatus
          nationaleAusdehnungErwG18 := false }
    let beendet : Bool :=
      match zeitstatus with
      | .vorKlageerhebungEingestellt | .vorVerfahrensabschlussEingestellt => true
      | .fortdauernd | .bevorstehendDrohend => false
    Verbandsklagen.unterlassungsEntscheidungZulaessigArt8
      { unterlassungsArt := unterlassungsArt
        verstossArt2Abs1 := anwendungsbereichArt2
        einzelneVerbraucherWillensaeusserung := false
        tatsaechlicherVerlustOderSchadenNachgewiesen := false
        vorsatzOderFahrlaessigkeitNachgewiesen := false
        nationaleKonsultationspflichtArt8Abs4 := nationaleKonsultationspflicht
        konsultationsersuchenZugegangen := nationaleKonsultationspflicht
        verstossDurchUnternehmerBeendet := beendet
        tageSeitZugangKonsultationsersuchen := tageSeitKonsultation }

/-! ## 4. Live-Brücke 3: ePrivacy-RL (`EuLawLean.ePrivacy`) & DSGVO (`EuLawLean.DSGVO`) — Art. 3 Abs. 4 -/

/-- Anwendbares allgemeines Datenschutzregime nach Art. 3 Abs. 4 Satz 2 VO (EU) 2015/2120
    i. V. m. Art. 94 Abs. 2 und Art. 99 Abs. 2 DSGVO. -/
inductive DatenschutzRegimeArt3Abs4 where
  /-- Bis `24. Mai 2018`: Richtlinie 95/46/EG (im unberichtigten Wortlaut des Art. 3 Abs. 4 genannt). -/
  | richtlinie95_46EG
  /-- Ab `25. Mai 2018`: DSGVO (VO (EU) 2016/679) über die gesetzliche Umleitung in Art. 94 Abs. 2 DSGVO. -/
  | dsgvoUeberArt94Abs2
deriving DecidableEq, Repr

/-- Konkreter Verarbeitungsvorgang im Zuge einer Verkehrsmanagementmaßnahme nach Art. 3 Abs. 4
    VO (EU) 2015/2120. -/
structure VerkehrsmanagementVerarbeitungArt3Abs4 where
  /-- Sachlicher Anwendungsbereich nach Art. 2 DSGVO. -/
  dsgvoSachlich : DSGVO.SachlicherBereich
  /-- Räumlicher Anwendungsbereich nach Art. 3 DSGVO. -/
  dsgvoRaeumlich : DSGVO.RaeumlicherBereich
  /-- Art. 3 Abs. 4 Satz 1 VO (EU) 2015/2120: Ist die Verarbeitung personenbezogener Daten zur
      Erreichung der in Art. 3 Abs. 3 genannten Ziele erforderlich und verhältnismäßig? -/
  erforderlichUndVerhaeltnismaessigArt3Abs4 : Option Bool
  /-- Materielle datenschutzrechtliche Rechtsgrundlage nach Art. 6 DSGVO (ab `25. 5. 2018`) bzw.
      Art. 7 RL 95/46/EG (bis `24. 5. 2018`); bei `none` ehrlich `.offen`. -/
  datenschutzRechtsgrundlageErfuellt : Option Bool
  /-- Konkrete Vertraulichkeitslage nach Art. 5 Abs. 1–2 ePrivacy-RL (wird **nicht** pauschal aus
      `!v.ueberwachtKonkretenInhalt` abgeleitet!). -/
  ePrivacyArt5Lage : ePrivacy.VertraulichkeitLageArt5Abs1
  /-- Konkrete Verkehrsdatenverarbeitungslage nach Art. 6 ePrivacy-RL. -/
  ePrivacyArt6Lage : ePrivacy.VerkehrsdatenLageArt6
deriving DecidableEq, Repr

/-- Kombiniertes Ergebnis der Prüfung einer Verkehrsmanagementmaßnahme mit Datenverarbeitung nach
    **Art. 3 Abs. 3–4 VO (EU) 2015/2120**, **Art. 5 Abs. 1 / Art. 6 ePrivacy-RL** und **DSGVO**.
    Wichtig: `gepruefteVoraussetzungenArt3Abs4Konform` bezieht sich ehrlich **ausschließlich** auf
    die hier tatsächlich geprüften Voraussetzungen (Art. 3 Abs. 3–4 Satz 1 TSM, Art. 5–6 ePrivacy,
    DSGVO-Anwendbarkeit ab `25. 5. 2018` und angegebene Rechtsgrundlagenprüfung; vor dem `25. 5. 2018`
    ist die RL 95/46/EG nicht eigenständig modelliert → `.offen` sofern kein zwingender Verstoß
    vorliegt). -/
structure DatenschutzVerkehrsmanagementBruecke where
  anwendbaresDatenschutzRegime : DatenschutzRegimeArt3Abs4
  dsgvoAb2018UeberArt94Abs2Aktiv : Bool
  dsgvoAnwendbar : Ergebnis
  datenschutzRechtsgrundlageStatus : Ergebnis
  verkehrsmanagementArt3Abs3 : Ergebnis
  ePrivacyVertraulichkeitArt5Abs1 : Ergebnis
  ePrivacyVerkehrsdatenArt6 : Ergebnis
  gepruefteVoraussetzungenArt3Abs4Konform : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke zu `EuLawLean.DSGVO` und `EuLawLean.ePrivacy` (verankert in **Art. 3 Abs. 4
    VO (EU) 2015/2120**): Übergibt den konkreten Verarbeitungsvorgang `p` und prüft ehrlich
    DSGVO-Anwendbarkeit (`24. 5.` vs. `25. 5. 2018`), datenschutzrechtliche Rechtsgrundlage,
    Art. 3 Abs. 3–4 TSM sowie Art. 5–6 ePrivacy-RL (ohne fehlende Inhaltsüberwachung mit rein
    technischer Speicherung zur Weiterleitung gleichzusetzen). -/
def verkehrsmanagementDatenschutzBruecke
    (datum : DatumZahl)
    (v : VerkehrsmanagementLageArt3Abs3)
    (p : VerkehrsmanagementVerarbeitungArt3Abs4) :
    DatenschutzVerkehrsmanagementBruecke :=
  let dsgvoAktiv := DSGVO.zeitlichAnwendbar datum
  let regime : DatenschutzRegimeArt3Abs4 :=
    if dsgvoAktiv then .dsgvoUeberArt94Abs2 else .richtlinie95_46EG
  let dsgvoAnw := DSGVO.dsgvoAnwendbar datum p.dsgvoSachlich p.dsgvoRaeumlich
  let vmArt3 := verkehrsmanagementZulaessigArt3Abs3 .deAlternativOder v
  -- Überwachung konkreter Inhalte (DPI) ist niemals rein technische Speicherung zur Weiterleitung;
  -- umgekehrt beweist fehlendes DPI NICHT, dass nur technische Speicherung vorliegt!
  let ePrivArt5Lage :=
    if v.ueberwachtKonkretenInhalt then
      { p.ePrivacyArt5Lage with nurTechnischeSpeicherungFuerWeiterleitung := false }
    else
      p.ePrivacyArt5Lage
  let ePrivArt5 := ePrivacy.kommunikationsZugriffZulaessigArt5Abs1 ePrivArt5Lage
  let ePrivArt6 := ePrivacy.verkehrsdatenVerarbeitungZulaessigArt6 p.ePrivacyArt6Lage
  let rechtsgrundlageStatus : Ergebnis :=
    if !dsgvoAktiv then
      -- Vor dem 25. 5. 2018 gilt RL 95/46/EG (nicht eigenständig modelliert):
      -- nur feststehend fehlende Rechtsgrundlage ergibt `.nein`, sonst ehrlich `.offen`.
      match p.datenschutzRechtsgrundlageErfuellt with
      | some false => .nein
      | _ => .offen
    else
      match dsgvoAnw with
      | .nein => .ja
      | .offen => ergebnisUnd .offen (vonOption p.datenschutzRechtsgrundlageErfuellt)
      | .ja => vonOption p.datenschutzRechtsgrundlageErfuellt
  let geprueftGesamt :=
    ergebnisUnd vmArt3
      (ergebnisUnd (vonOption p.erforderlichUndVerhaeltnismaessigArt3Abs4)
        (ergebnisUnd rechtsgrundlageStatus
          (ergebnisUnd ePrivArt5 ePrivArt6)))
  { anwendbaresDatenschutzRegime := regime
    dsgvoAb2018UeberArt94Abs2Aktiv := dsgvoAktiv
    dsgvoAnwendbar := dsgvoAnw
    datenschutzRechtsgrundlageStatus := rechtsgrundlageStatus
    verkehrsmanagementArt3Abs3 := vmArt3
    ePrivacyVertraulichkeitArt5Abs1 := ePrivArt5
    ePrivacyVerkehrsdatenArt6 := ePrivArt6
    gepruefteVoraussetzungenArt3Abs4Konform := geprueftGesamt }

/-! ## 5. Live-Brücke 4: DSA (VO (EU) 2022/2065 — `EuLawLean.DSA`) — Sperranordnungen & Überwachungsverbot -/

/-- Kombiniertes Ergebnis der Schnittstelle **Art. 3 Abs. 3 VO (EU) 2015/2120 × Art. 4, 8–9 DSA**. -/
structure DsaSperranordnungBrueckenErgebnis where
  dsaDurchleitungsPrivilegArt4 : Ergebnis
  /-- Art. 4 Abs. 3 DSA: Das Haftungsprivileg schließt behördliche/gerichtliche Anordnungen
      grundsätzlich nicht aus (`DSA.anordnungZulaessig` → `.offen` für die konkrete Rechtmäßigkeit). -/
  dsaAnordnungGrundsaetzlichMoeglichArt4Abs3 : Ergebnis
  /-- Art. 8 DSA: Verbot allgemeiner Überwachungspflichten (`.allgemein` → `.nein`,
      `.spezifisch` → `.offen`). -/
  dsaUeberwachungZulaessigArt8 : Ergebnis
  /-- Gesonderte Prüfung der konkreten Rechtmäßigkeit der Anordnung (Art. 8–9 DSA,
      Unionsrechtskonformität der Rechtsgrundlage und Befugnis der anordnenden Stelle). -/
  konkreteAnordnungRechtmaessigDsaArt8_9 : Ergebnis
  /-- Art. 3 Abs. 3 UAbs. 3 Buchst. a VO (EU) 2015/2120: Bei `.allgemein` schließt das Verbot aus
      Art. 8 DSA die Unionsrechtskonformität zwingend aus (konsistent `.nein`!). -/
  offenesInternetSperreArt3Abs3a : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke zu `EuLawLean.DSA`: Verknüpft das Durchleitungsprivileg (`DSA.haftungsausschlussArt4`),
    Art. 4 Abs. 3 DSA (`DSA.anordnungZulaessig`), das Verbot allgemeiner Überwachungspflichten
    (`DSA.art8Zulaessig`) und die gesonderte Prüfung der konkreten Rechtmäßigkeit (Art. 8–9 DSA)
    konsistent mit Art. 3 Abs. 3 UAbs. 2–3 Buchst. a VO (EU) 2015/2120. -/
def dsaSperranordnungBruecke
    (ueberwachung : DSA.Ueberwachungspflicht)
    (rechtsgrundlageUnionsrechtskonform : Option Bool)
    (verfuegungBefugt : Option Bool)
    (anordnungArt9DsaKonform : Option Bool)
    (soweitUndSolangeErforderlich : Option Bool) : DsaSperranordnungBrueckenErgebnis :=
  let priv := DSA.haftungsausschlussArt4 DSA.neutralerZugang
  let art8 := DSA.art8Zulaessig ueberwachung
  -- Für dieselbe Anordnung schließt das unionsrechtliche Verbot allgemeiner Überwachungspflichten
  -- nach Art. 8 DSA die Unionsrechtskonformität nach Art. 3 Abs. 3 Buchst. a TSM zwingend aus!
  let effektiveUnionsrechtskonformitaet : Option Bool :=
    match art8 with
    | .nein => some false
    | _ =>
      match rechtsgrundlageUnionsrechtskonform, anordnungArt9DsaKonform with
      | some false, _ | _, some false => some false
      | some true, some true => some true
      | _, _ => none
  let konkreteRechtmaessigkeit : Ergebnis :=
    ergebnisUnd (vonOption effektiveUnionsrechtskonformitaet) (vonOption verfuegungBefugt)
  let sperre :=
    verkehrsmanagementZulaessigArt3Abs3 .deAlternativOder
      { musterAngemessenesManagement with
        ueberwachtKonkretenInhalt := (ueberwachung == .allgemein)
        gehtUeberAngemessenesManagementHinaus := true
        ausnahmeGrund := .rechtsbefolgung_a effektiveUnionsrechtskonformitaet verfuegungBefugt
        soweitUndSolangeErforderlich := soweitUndSolangeErforderlich }
  { dsaDurchleitungsPrivilegArt4 := priv
    dsaAnordnungGrundsaetzlichMoeglichArt4Abs3 := DSA.anordnungZulaessig priv
    dsaUeberwachungZulaessigArt8 := art8
    konkreteAnordnungRechtmaessigDsaArt8_9 := konkreteRechtmaessigkeit
    offenesInternetSperreArt3Abs3a := sperre }

/-! ## 6. Live-Brücke 5: EAA (RL (EU) 2019/882 — `EuLawLean.EAA`) — Barrierefreiheit & Kleinst-ISPs -/

/-- Konkreter Fall zur Schnittstelle **VO (EU) 2015/2120 × EAA (RL (EU) 2019/882)** (Art. 2 und 4
    EAA; Art. 2 Nr. 2, Art. 3 Abs. 1 und Art. 4 Abs. 1 VO (EU) 2015/2120). -/
structure EaaInternetzugangFall where
  /-- Handelt es sich ausschließlich um einen Übertragungsdienst für Maschine-Maschine-Kommunikation
      (Art. 2 Abs. 2 Buchst. a EAA)? -/
  nurM2mUebertragung : Bool
  /-- Konkrete Dienstmerkmale zur Prüfung von Art. 2 Nr. 2 VO (EU) 2015/2120 (Internetzugangsdienst
      vs. reine M2M-Übertragung / geschlossenes Netz). -/
  dienstMerkmale : InternetzugangsdienstMerkmale
  /-- Konkretes Endgerät im Fall (`some .verbraucherendgeraetKommunikation` für Router/Smartphone,
      `none` oder `some .sonstigesProduktNichtErfasst` z. B. bei reinem M2M-Industriesensor). -/
  endgeraetKategorie : Option EAA.ProduktKategorieArt2Abs1
  /-- Unternehmenskennzahlen für die Kleinstunternehmen-Befreiung nach Art. 4 Abs. 5 EAA. -/
  unternehmensKennzahlen : EAA.UnternehmensKennzahlen
  /-- Konkrete Vertrags- und Veröffentlichungsangaben nach Art. 4 Abs. 1 VO (EU) 2015/2120. -/
  transparenzAngabenArt4Abs1 : VertragsTransparenzArt4Abs1
deriving DecidableEq, Repr

/-- Kombiniertes Ergebnis der Schnittstelle **VO (EU) 2015/2120 × EAA (RL (EU) 2019/882)**:
    * Internetzugangsdienst, konkretes Verbraucherendgerät und Transparenzangaben stammen aus dem
      jeweiligen Fall (`EaaInternetzugangFall`).
    * Bei Nicht-Internetzugangsdiensten (z. B. reiner M2M-Übertragung) ist Art. 4 Abs. 1 VO (EU)
      2015/2120 nicht anwendbar (`.offen` statt pauschal `.nein`). -/
structure EaaInternetzugangBrueckenStatus where
  istInternetzugangsdienstArt2Nr2 : Bool
  eaaInternetzugangDienstErfasst : Bool
  eaaEndgeraetErfasst : Bool
  eaaKleinstIspBefreitArt4Abs5 : Bool
  offenesInternetTransparenzKonformArt4Abs1 : Ergebnis
deriving DecidableEq, Repr

/-- Entnimmt den für Art. 4 Abs. 1 Buchst. d VO (EU) 2015/2120 maßgeblichen Netztyp unmittelbar
    der regulierungsrechtlichen Einordnung im Dienstmerkmal (`dienstMerkmale.netztypArt4` gemäß
    GEREK BoR (22) 81, Rn. 141a–b). Dadurch unterliegt auch ein stationärer 5G-Festfunkanschluss
    (FWA mit `netztechnologieFestnetz = false` und `netztypArt4 = .festnetz`) den
    Festnetzanforderungen, und ein abweichendes Netztyp-Feld im Transparenzdatensatz kann
    unvollständige Festnetz-Geschwindigkeitsangaben nicht umgehen. -/
def netzTypAusDienstMerkmalen (m : InternetzugangsdienstMerkmale) : NetzTypArt4 :=
  m.netztypArt4

def eaaInternetzugangBruecke (f : EaaInternetzugangFall) : EaaInternetzugangBrueckenStatus :=
  let istIas := istInternetzugangsdienstArt2Nr2 f.dienstMerkmale
  let eaaDienst :=
    EAA.dienstleistungSachlichErfasstArt2Abs2
      .spezialitaetArt2Abs2c (.elektronischeKommunikation f.nurM2mUebertragung)
  let eaaEndgeraet :=
    match f.endgeraetKategorie with
    | none => false
    | some kat => EAA.produktSachlichErfasstArt2Abs1 kat
  let kleinstBefreit :=
    EAA.befreitAlsKleinstunternehmenArt4Abs5
      .wortlautArt3Nr23EigeneKennzahlen .dienstleistung f.unternehmensKennzahlen
  -- Maßgeblich für Art. 4 Abs. 1 Buchst. d ist stets der Netztyp des Dienstes!
  let transparenzMitDienstNetztyp : VertragsTransparenzArt4Abs1 :=
    { f.transparenzAngabenArt4Abs1 with netztyp := netzTypAusDienstMerkmalen f.dienstMerkmale }
  let art4Konform :=
    if !istIas then .offen
    else transparenzPflichtErfuelltArt4Abs1 transparenzMitDienstNetztyp
  { istInternetzugangsdienstArt2Nr2 := istIas
    eaaInternetzugangDienstErfasst := eaaDienst
    eaaEndgeraetErfasst := eaaEndgeraet
    eaaKleinstIspBefreitArt4Abs5 := kleinstBefreit
    offenesInternetTransparenzKonformArt4Abs1 := art4Konform }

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

/-- Art. 10 Abs. 3 i. V. m. Art. 10 Abs. 1–2: Trennung zwischen Inkrafttreten / Altmaßnahmen-Stichtag
    (`29. 11. 2015`) und Anwendungsbeginn des Art. 3 (`30. 4. 2016`).
    * Altmaßnahmen-Eigenschaft: `< 20151129` (`28. 11. 2015` → `true`, `29. 11. 2015` → `false`).
    * Bestandsschutz-Ausnahme **von Art. 3**: vor dem `30. 4. 2016` (`28. 11. 2015`, `29. 11. 2015`,
      `29. 4. 2016`) noch `false`, ab `30. 4. 2016` bis `31. 12. 2016` `true`, ab `1. 1. 2017` `false`. -/
theorem art10_3_uebergangsgrenze_20160430_bis_20161231 :
    istNationaleAltmassnahmeVorInkrafttretenArt10Abs3 20151128 = true ∧
    istNationaleAltmassnahmeVorInkrafttretenArt10Abs3 20151129 = false ∧
    nationaleUebergangsmassnahmeZulaessigArt10Abs3 20151128 true true = false ∧
    nationaleUebergangsmassnahmeZulaessigArt10Abs3 20151129 true true = false ∧
    nationaleUebergangsmassnahmeZulaessigArt10Abs3 20160429 true true = false ∧
    nationaleUebergangsmassnahmeZulaessigArt10Abs3 20160430 true true = true ∧
    nationaleUebergangsmassnahmeZulaessigArt10Abs3 20161231 true true = true ∧
    nationaleUebergangsmassnahmeZulaessigArt10Abs3 20170101 true true = false :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Live-Brücke 1a (Geschäftskunden-Paradoxon Intra-EU vs. Roaming & zeitliches Auslaufen):**
    Ruft ein deutscher Geschäftskunde von zu Hause (`DE → FR`) für `50 Cent/Min` an (Inland `0 Cent`),
    greift Art. 5a **nicht** (`art5aAnwendbar = false`, `.offen`) und Roaming **nicht** (`false`);
    ruft derselbe Geschäftskunde hingegen aus dem EU-Roaming (`AT → FR`) für `50 Cent/Min` an,
    greift die Roaming-VO und verbietet den Aufschlag streng (`roamingRlahZulaessig = .nein`)!
    Am `1. 7. 2032` sind beide Regime zeitlich abgelaufen (`roamingReguliert = false`, `.offen`). -/
theorem bruecke_roaming_geschaeftskunden_paradoxon :
    let zuHause := intraEuVsRoamingBruecke 20260601 .DE .DE .FR .geschaeftskunde 50 0
    let imRoaming := intraEuVsRoamingBruecke 20260601 .DE .AT .FR .geschaeftskunde 50 0
    let nachAuslaufen := intraEuVsRoamingBruecke 20320701 .DE .AT .FR .verbraucher 50 0
    zuHause.art5aAnwendbar = false ∧
    zuHause.roamingReguliert = false ∧
    zuHause.art5aPreisZulaessig = .offen ∧
    imRoaming.roamingReguliert = true ∧
    imRoaming.roamingRlahZulaessig = .nein ∧
    nachAuslaufen.art5aAnwendbar = false ∧
    nachAuslaufen.roamingReguliert = false ∧
    nachAuslaufen.roamingRlahZulaessig = .offen :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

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

/-- **Live-Brücke 1c (EuGH *Vodafone* Rs. C-854/19 — Roaming-Nulltarif, Rn. 32–34 zu Art. 3 Abs. 3):**
    * Am Urteilstag (`2. 9. 2021`) verletzt die Nulltarif-Anrechnung Art. 3 Abs. 3 VO (EU) 2015/2120
      (`.nein`), während VO (EU) 2022/612 noch nicht galt (`vo2022_612AnwendbarAmDatum = false`,
      Roaming-Prüfung nach VO 2022/612 ehrlich `.offen`, da noch Vorgänger-VO (EU) Nr. 531/2012 galt).
    * Im Jahr `2026` führt die Nulltarif-Anrechnung auf das Datenvolumen im Roaming **auch bei `0`
      Geldaufschlag** zu `.nein` (`roamingNulltarifAnrechnungArt4Abs1_2 = .nein`,
      `roamingGesamtArt4 = .nein`, nicht `.ja`!), ebenso bei zusätzlichem Geldaufschlag (`50`). -/
theorem bruecke_vodafone_c854_19_roaming_zero_rating :
    let urteilstag := vodafoneC854_19RoamingZeroRatingBruecke 20210902 .DE .AT true 0
    let jahr2026OhneGeld := vodafoneC854_19RoamingZeroRatingBruecke 20260601 .DE .AT true 0
    let jahr2026MitGeld := vodafoneC854_19RoamingZeroRatingBruecke 20260601 .DE .AT true 50
    urteilstag.netzneutralitaetArt3Abs3 = .nein ∧
    urteilstag.vo2022_612AnwendbarAmDatum = false ∧
    urteilstag.roamingGesamtArt4 = .offen ∧
    jahr2026OhneGeld.netzneutralitaetArt3Abs3 = .nein ∧
    jahr2026OhneGeld.roamingGeldaufschlagArt4Abs1 = .ja ∧
    jahr2026OhneGeld.roamingNulltarifAnrechnungArt4Abs1_2 = .nein ∧
    jahr2026OhneGeld.roamingGesamtArt4 = .nein ∧
    jahr2026MitGeld.netzneutralitaetArt3Abs3 = .nein ∧
    jahr2026MitGeld.roamingGeldaufschlagArt4Abs1 = .nein ∧
    jahr2026MitGeld.roamingGesamtArt4 = .nein :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Live-Brücke 1d (FUP-Aufschlags-Asymmetrie Roaming-VO vs. Art. 5a Abs. 8 + DVO 2025/2592):**
    * In der Roaming-VO folgt die Sprachaufschlagsobergrenze von `0,019 EUR/Min` (`19 Milli-EUR/Min`)
      ab 2025 aus **Art. 8 Abs. 1 Buchst. a über den Rückverweis in Art. 9 Abs. 2 auf Art. 9 Abs. 1**
      (`.teleologischUeberRueckverweisArt9Abs1`, während der strenge Wortlaut ohne Betrag in Art. 9
      Abs. 2 `.offen` liefert): `1,00 EUR/Min` (`1000 Milli-EUR/Min`) ist im Roaming strikt `.nein`.
    * Unter Art. 5a Abs. 8 + DVO (EU) 2025/2592 existiert hingegen keine bezifferte Euro-Obergrenze
      (bei erfüllten Art.-1–3-DVO-Voraussetzungen ehrlich `.offen` statt `.nein` — und zugleich kein
      blindes `.ja`). -/
theorem bruecke_fup_deckel_asymmetrie_roaming_vs_intraEu :
    Roaming.sprachVorleistungsobergrenzeMilliEurArt9 20260601 = some 19 ∧
    Roaming.sprachAufschlagZulaessigArt8Abs1a .teleologischUeberRueckverweisArt9Abs1 20260601 19 = .ja ∧
    Roaming.sprachAufschlagZulaessigArt8Abs1a .teleologischUeberRueckverweisArt9Abs1 20260601 1000 = .nein ∧
    Roaming.sprachAufschlagZulaessigArt8Abs1a .strengerWortlautOhneBetrag 20260601 1000 = .offen ∧
    intraEuPreisZulaessigArt5a .befreiungGesperrtOhneDvo
      { musterIntraEuPreisBasis with
        datum := 20260601
        berechneterPreisCentOhneMwst := 100
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true
        fupLageDvo2025_2592 :=
          { musterFairUseKonformDvo2025_2592 with volumenUeberschrittenAnrufe := true } } = .offen :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- **Live-Brücke 2 (Verbandsklagen-RL Anhang I Nr. `(52)` — `klageDatum` vs. `verstossDatum` &
    Kollektivinteressen nach Art. 2 Abs. 1):**
    * Vor dem `25. 6. 2023` (Altregime RL 2009/22/EG): nicht nach RL (EU) 2020/1828 statthaft (`.nein`).
    * Ab dem `25. 6. 2023`: Sowohl Zero-Rating-Verstöße (Art. 3) als auch überhöhte Intra-EU-Preise
      (Art. 5a: `20 Cent/Min`) sind bei betroffenen/bedrohten Kollektivinteressen statthaft (`.ja`).
    * **Getrenntes Verstoß- vs. Klagedatum (Art. 2 Abs. 1 Satz 3 & Art. 22):** Ein überhöhter Preis
      vom `30. 6. 2032` (vor Auslaufen des Art. 5a) bleibt bei Klageerhebung am `1. 7. 2032` als
      beendeter Verstoß statthaft (`.ja`), während ein erst am `1. 7. 2032` begangener Preis nach
      Auslaufen des Art. 5a keinen Art.-5a-Verstoß mehr darstellt (`.nein`); Art. 3 bleibt unbefristet!
    * Ohne Betroffenheit/Gefährdung kollektiver Verbraucherinteressen (Art. 2 Abs. 1): `.nein` bzw. `.offen`. -/
theorem bruecke_verbandsklagen_stichtage_und_fortbestand :
    offenesInternetAnhangIStatusVerbandsklagen = .direktInAnhangI 52 ∧
    offenesInternetVerbandsklageUnterlassungStatthaft 20230624 20230624
      (.zeroRatingVerstossArt3 musterReinesZeroRatingKleinerAnbieter) (some true) .fortdauernd
      .endgueltigeEntscheidung false 0 = .nein ∧
    offenesInternetVerbandsklageUnterlassungStatthaft 20230625 20230625
      (.zeroRatingVerstossArt3 musterReinesZeroRatingKleinerAnbieter) (some true) .fortdauernd
      .endgueltigeEntscheidung false 0 = .ja ∧
    offenesInternetVerbandsklageUnterlassungStatthaft 20320701 20320630
      (.intraEuPreisVerstossArt5a { musterIntraEuPreisBasis with berechneterPreisCentOhneMwst := 20 })
      (some true) .vorKlageerhebungEingestellt .endgueltigeEntscheidung false 0 = .ja ∧
    offenesInternetVerbandsklageUnterlassungStatthaft 20320701 20320701
      (.intraEuPreisVerstossArt5a { musterIntraEuPreisBasis with berechneterPreisCentOhneMwst := 20 })
      (some true) .fortdauernd .endgueltigeEntscheidung false 0 = .nein ∧
    offenesInternetVerbandsklageUnterlassungStatthaft 20320701 20320701
      (.zeroRatingVerstossArt3 musterReinesZeroRatingKleinerAnbieter) (some true) .fortdauernd
      .endgueltigeEntscheidung false 0 = .ja ∧
    offenesInternetVerbandsklageUnterlassungStatthaft 20260601 20260601
      (.zeroRatingVerstossArt3 musterReinesZeroRatingKleinerAnbieter) (some false) .fortdauernd
      .endgueltigeEntscheidung false 0 = .nein :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Live-Brücke 2b (Verbandsklagen-RL × Auslegungsstreit 2025 nach Art. 5a Abs. 8):**
    Bei `25/25` Cent am `1. August 2025` (freiwillige Gleichpreis-Option während des 2025er
    DVO-Vakuums) fallen die beiden Preislesarten auseinander (`.nein` vs. `.ja`).
    * Im Standard-Aufruf ohne feste Lesartwahl (`lesartVakuum := none`) entscheidet die Brücke den
      Auslegungsstreit **nicht** stillschweigend, sondern liefert bei betroffenem Kollektivinteresse
      ehrlich `.offen` (und bei fehlendem Kollektivinteresse `.nein`).
    * Bei expliziter Wahl der Lesart liefert `.befreiungGesperrtOhneDvo` → `.ja` und
      `.freiwilligeGleichpreisOptionTrotzFehlenderDvo` → `.nein`. -/
theorem bruecke_verbandsklagen_vakuum_2025_auslegungsstreit :
    let fall2025 : IntraEuPreisLageArt5a :=
      { musterIntraEuPreisBasis with
        datum := 20250801
        berechneterPreisCentOhneMwst := 25
        inlaendischerPreisCentOhneMwst := 25
        anbieterWaehltFreiwilligeGleichpreisOptionArt5aAbs8 := true }
    offenesInternetVerbandsklageUnterlassungStatthaft 20250801 20250801
      (.intraEuPreisVerstossArt5a fall2025) (some true) .fortdauernd
      .endgueltigeEntscheidung false 0 = .offen ∧
    offenesInternetVerbandsklageUnterlassungStatthaft 20250801 20250801
      (.intraEuPreisVerstossArt5a fall2025) (some false) .fortdauernd
      .endgueltigeEntscheidung false 0 = .nein ∧
    offenesInternetVerbandsklageUnterlassungStatthaft 20250801 20250801
      (.intraEuPreisVerstossArt5a fall2025) (some true) .fortdauernd
      .endgueltigeEntscheidung false 0 (some .befreiungGesperrtOhneDvo) = .ja ∧
    offenesInternetVerbandsklageUnterlassungStatthaft 20250801 20250801
      (.intraEuPreisVerstossArt5a fall2025) (some true) .fortdauernd
      .endgueltigeEntscheidung false 0 (some .freiwilligeGleichpreisOptionTrotzFehlenderDvo) = .nein :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Muster-Verarbeitungsvorgang für Art. 3 Abs. 4 (rein technische Übertragungsspeicherung mit
    geklärter datenschutzrechtlicher Rechtsgrundlage). -/
def musterVerarbeitungTechnischKonform : VerkehrsmanagementVerarbeitungArt3Abs4 where
  dsgvoSachlich :=
    { personenbezogen := .ja
      verarbeitungsart := .automatisiert
      haushaltsausnahme := some false
      sonstigeAusnahmeArt2 := false }
  dsgvoRaeumlich :=
    { niederlassungInUnion := .ja
      betroffenePersonInUnion := true
      angebotInUnion := .ja
      verhaltensbeobachtungInUnion := .nein
      voelkerrechtMitgliedstaat := false }
  erforderlichUndVerhaeltnismaessigArt3Abs4 := some true
  datenschutzRechtsgrundlageErfuellt := some true
  ePrivacyArt5Lage :=
    { zugriffDurchAnderePersonAlsNutzer := true
      einwilligungBetroffenerNutzer := none
      gesetzlicheErmaechtigungArt15Abs1 := some false
      nurTechnischeSpeicherungFuerWeiterleitung := true
      geschaeftlicheNachweisaufzeichnungArt5Abs2 := some false }
  ePrivacyArt6Lage :=
    { zweck := .nachrichtenuebertragung
      anonymisiert := false
      uebertragungAbgeschlossen := false
      abrechnungsOderAnfechtungsfristAbgelaufen := true
      vorherigeMitteilungArt6Abs4 := true
      einwilligung := none
      aufErforderlichesMassUndZeitraumBeschraenkt := some true
      nurZustaendigeWeisungsgebundenePersonenArt6Abs5 := true
      zustaendigesGremiumUndRechtskonformArt6Abs6 := none
      nationaleErmaechtigungArt15Abs1 := some false }

/-- **Live-Brücke 3 (ePrivacy & DSGVO — Art. 3 Abs. 4 VO (EU) 2015/2120):**
    * Vor dem `25. 5. 2018` (`24. 5. 2018`) gilt noch RL 95/46/EG (nicht DSGVO): die Brücke
      bestätigt keine DSGVO-Konformität (`.offen` statt `.ja`!).
    * Ab dem `25. 5. 2018` greift die DSGVO über Art. 94 Abs. 2 DSGVO; ohne geklärte Rechtsgrundlage
      (`none`) bleibt das Ergebnis `.offen`, bei fehlender rein technischer Speicherung (trotz
      fehlendem DPI!) schlägt Art. 5 Abs. 1 ePrivacy-RL an (`.nein`).
    * Deep Packet Inspection (DPI) konkreter Inhalte verletzt kumulativ Art. 3 Abs. 3 UAbs. 2 TSM
      (`.nein`) **und** Art. 5 Abs. 1 ePrivacy-RL (`.nein`). -/
theorem bruecke_ePrivacy_dsgvo_art3_4_und_stichtag_2018 :
    let vorDsgvo := verkehrsmanagementDatenschutzBruecke 20180524
      musterAngemessenesManagement musterVerarbeitungTechnischKonform
    let abDsgvoOhneRechtsgrundlage := verkehrsmanagementDatenschutzBruecke 20180525
      musterAngemessenesManagement
      { musterVerarbeitungTechnischKonform with datenschutzRechtsgrundlageErfuellt := none }
    let keinDpiAberKeineTechnSpeicherung := verkehrsmanagementDatenschutzBruecke 20260601
      musterAngemessenesManagement
      { musterVerarbeitungTechnischKonform with
        ePrivacyArt5Lage :=
          { musterVerarbeitungTechnischKonform.ePrivacyArt5Lage with
            nurTechnischeSpeicherungFuerWeiterleitung := false } }
    let dpi := verkehrsmanagementDatenschutzBruecke 20260601
      { musterAngemessenesManagement with ueberwachtKonkretenInhalt := true }
      musterVerarbeitungTechnischKonform
    let sauber := verkehrsmanagementDatenschutzBruecke 20260601
      musterAngemessenesManagement musterVerarbeitungTechnischKonform
    vorDsgvo.anwendbaresDatenschutzRegime = .richtlinie95_46EG ∧
    vorDsgvo.dsgvoAnwendbar = .nein ∧
    vorDsgvo.gepruefteVoraussetzungenArt3Abs4Konform = .offen ∧
    abDsgvoOhneRechtsgrundlage.anwendbaresDatenschutzRegime = .dsgvoUeberArt94Abs2 ∧
    abDsgvoOhneRechtsgrundlage.dsgvoAnwendbar = .ja ∧
    abDsgvoOhneRechtsgrundlage.gepruefteVoraussetzungenArt3Abs4Konform = .offen ∧
    keinDpiAberKeineTechnSpeicherung.verkehrsmanagementArt3Abs3 = .ja ∧
    keinDpiAberKeineTechnSpeicherung.ePrivacyVertraulichkeitArt5Abs1 = .nein ∧
    keinDpiAberKeineTechnSpeicherung.gepruefteVoraussetzungenArt3Abs4Konform = .nein ∧
    dpi.verkehrsmanagementArt3Abs3 = .nein ∧
    dpi.ePrivacyVertraulichkeitArt5Abs1 = .nein ∧
    dpi.gepruefteVoraussetzungenArt3Abs4Konform = .nein ∧
    sauber.gepruefteVoraussetzungenArt3Abs4Konform = .ja :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Live-Brücke 4 (DSA × Art. 3 Abs. 3 Buchst. a VO (EU) 2015/2120):**
    * Eine spezifische, unionsrechtskonforme, Art.-9-DSA-konforme und erforderliche Sperranordnung
      ist nach Art. 3 Abs. 3 UAbs. 3 Buchst. a zulässig (`.ja`), während Art. 4 Abs. 3 DSA die
      konkrete Rechtmäßigkeit offenlässt (`.offen`); bei ungeklärter Art.-9-Konformität (`none`)
      bleibt auch die konkrete Rechtmäßigkeit ehrlich `.offen`.
    * Eine allgemeine Überwachungspflicht (`.allgemein`) verletzt Art. 8 DSA (`.nein`) und schließt
      **selbst bei sonst positiven Eingaben** die Unionsrechtskonformität nach Art. 3 Abs. 3
      Buchst. a TSM widerspruchsfrei aus (`.nein`)! -/
theorem bruecke_dsa_sperranordnung_vs_allgemeine_ueberwachung :
    let spezifisch := dsaSperranordnungBruecke .spezifisch (some true) (some true) (some true) (some true)
    let spezifischArt9Offen := dsaSperranordnungBruecke .spezifisch (some true) (some true) none (some true)
    let allgemeinTrotzPositiv := dsaSperranordnungBruecke .allgemein (some true) (some true) (some true) (some true)
    spezifisch.dsaDurchleitungsPrivilegArt4 = .ja ∧
    spezifisch.dsaAnordnungGrundsaetzlichMoeglichArt4Abs3 = .offen ∧
    spezifisch.konkreteAnordnungRechtmaessigDsaArt8_9 = .ja ∧
    spezifisch.offenesInternetSperreArt3Abs3a = .ja ∧
    spezifischArt9Offen.konkreteAnordnungRechtmaessigDsaArt8_9 = .offen ∧
    spezifischArt9Offen.offenesInternetSperreArt3Abs3a = .offen ∧
    allgemeinTrotzPositiv.dsaUeberwachungZulaessigArt8 = .nein ∧
    allgemeinTrotzPositiv.konkreteAnordnungRechtmaessigDsaArt8_9 = .nein ∧
    allgemeinTrotzPositiv.offenesInternetSperreArt3Abs3a = .nein :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Universeller Konsistenzsatz (DSA Art. 8 × Art. 3 Abs. 3 Buchst. a VO (EU) 2015/2120):
    Eine allgemeine Überwachungspflicht (`.allgemein`) liefert unabhängig von allen übrigen
    Eingaben widerspruchsfrei `.nein` unter Art. 8 DSA, für die konkrete Rechtmäßigkeit und unter
    Art. 3 Abs. 3 Buchst. a VO (EU) 2015/2120! -/
theorem bruecke_dsa_allgemeine_ueberwachung_immer_konsistent_nein
    (rk bef art9 erf : Option Bool) :
    let r := dsaSperranordnungBruecke .allgemein rk bef art9 erf
    r.dsaUeberwachungZulaessigArt8 = .nein ∧
    r.konkreteAnordnungRechtmaessigDsaArt8_9 = .nein ∧
    r.offenesInternetSperreArt3Abs3a = .nein := by
  simp [dsaSperranordnungBruecke, DSA.art8Zulaessig, verkehrsmanagementZulaessigArt3Abs3,
        ausnahmeArt3Abs3Uabs3Greift, musterAngemessenesManagement, musterInternetzugang,
        istInternetzugangsdienstArt2Nr2, ergebnisUnd, vonOption]

/-- **Live-Brücke 5 (EAA × Art. 4 Abs. 1 VO (EU) 2015/2120):**
    * Musterfall Kleinst-ISP mit Festnetz-Internetzugang, Verbraucher-Router und fehlender
      Veröffentlichung: nach Art. 4 Abs. 5 EAA befreit (`true`), aber Art. 4 Abs. 1 TSM verletzt (`.nein`).
    * Konformer Kleinst-ISP mit vollständiger Veröffentlichung: Art. 4 Abs. 1 TSM erfüllt (`.ja`).
    * Reine M2M-Übertragung ohne Internetzugangsdienst und ohne Verbraucherendgerät: weder vom EAA
      noch von Art. 4 Abs. 1 VO (EU) 2015/2120 erfasst (`false` / `false` / `.offen`, nicht `.nein`!). -/
def musterEaaKleinstIspOhneVeroeffentlichung : EaaInternetzugangFall where
  nurM2mUebertragung := false
  dienstMerkmale :=
    { musterInternetzugang with netztechnologieFestnetz := true, netztypArt4 := .festnetz }
  endgeraetKategorie := some .verbraucherendgeraetKommunikation
  unternehmensKennzahlen :=
    { beschaeftigte := 5
      jahresumsatzEur := 500000
      jahresbilanzsummeEur := 500000 }
  transparenzAngabenArt4Abs1 :=
    { musterFestnetzTransparenz with informationenVeroeffentlichtUabs2 := false }

def musterEaaReineM2mUebertragung : EaaInternetzugangFall where
  nurM2mUebertragung := true
  dienstMerkmale := musterGeschlossenesNetz
  endgeraetKategorie := some .sonstigesProduktNichtErfasst
  unternehmensKennzahlen :=
    { beschaeftigte := 5
      jahresumsatzEur := 500000
      jahresbilanzsummeEur := 500000 }
  transparenzAngabenArt4Abs1 :=
    { musterFestnetzTransparenz with informationenVeroeffentlichtUabs2 := false }

theorem bruecke_eaa_kleinst_isp_und_m2m_parametrisiert :
    let kleinstOhneVeroeff := eaaInternetzugangBruecke musterEaaKleinstIspOhneVeroeffentlichung
    let kleinstKonform :=
      eaaInternetzugangBruecke
        { musterEaaKleinstIspOhneVeroeffentlichung with
          transparenzAngabenArt4Abs1 := musterFestnetzTransparenz }
    let m2m := eaaInternetzugangBruecke musterEaaReineM2mUebertragung
    kleinstOhneVeroeff.istInternetzugangsdienstArt2Nr2 = true ∧
    kleinstOhneVeroeff.eaaInternetzugangDienstErfasst = true ∧
    kleinstOhneVeroeff.eaaEndgeraetErfasst = true ∧
    kleinstOhneVeroeff.eaaKleinstIspBefreitArt4Abs5 = true ∧
    kleinstOhneVeroeff.offenesInternetTransparenzKonformArt4Abs1 = .nein ∧
    kleinstKonform.offenesInternetTransparenzKonformArt4Abs1 = .ja ∧
    m2m.istInternetzugangsdienstArt2Nr2 = false ∧
    m2m.eaaInternetzugangDienstErfasst = false ∧
    m2m.eaaEndgeraetErfasst = false ∧
    m2m.offenesInternetTransparenzKonformArt4Abs1 = .offen :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Konsistenter Netztyp in Live-Brücke 5 (Art. 4 Abs. 1 Buchst. d VO (EU) 2015/2120 i. V. m.
    GEREK BoR (22) 81, Rn. 141a–b):**
    * Bei einem drahtgebundenen Festnetz-Internetzugangsdienst (`netztechnologieFestnetz = true`,
      `netztypArt4 = .festnetz`) mit fehlender Mindest-, normalerweise verfügbarer und
      Höchstgeschwindigkeit führt ein bloßer Wechsel des Netztyp-Felds im Transparenzdatensatz auf
      `.mobilfunknetz` **niemals** zu `.ja`, sondern bleibt für jeden `NetzTypArt4` im
      Transparenzdatensatz strikt `.nein`.
    * Dasselbe gilt nach GEREK Rn. 141a für einen stationären 5G-Festfunkanschluss (FWA:
      `netztechnologieFestnetz = false`, `netztypArt4 = .festnetz`): Fehlen die Festnetzwerte,
      ergibt die Brücke für jeden `NetzTypArt4` im Transparenzdatensatz `.nein` und stimmt mit
      der direkten Prüfung `transparenzPflichtErfuelltArt4Abs1` unter `.festnetz` überein; mit
      vollständigen Festnetzwerten ergibt sie `.ja`.
    * Umgekehrt genügen für einen tatsächlich mobilen 5G-Dienst (`netztechnologieFestnetz = false`,
      `netztypArt4 = .mobilfunknetz`) geschätzte Maximal- und beworbene Geschwindigkeit (`.ja`). -/
theorem bruecke_eaa_festnetz_widerspruechlicher_netztyp_immer_nein (tNetztyp : NetzTypArt4) :
    (eaaInternetzugangBruecke
      { musterEaaKleinstIspOhneVeroeffentlichung with
        dienstMerkmale :=
          { musterInternetzugang with netztechnologieFestnetz := true, netztypArt4 := .festnetz }
        transparenzAngabenArt4Abs1 :=
          { musterFestnetzTransparenz with
            netztyp := tNetztyp
            angabeMinimalGeschwindigkeit := false
            angabeNormalerweiseVerfuegbarGeschwindigkeit := false
            angabeMaximalGeschwindigkeit := false
            angabeGeschaetztMaximalGeschwindigkeit := true } }).offenesInternetTransparenzKonformArt4Abs1 =
      .nein := by
  cases tNetztyp <;> rfl

theorem bruecke_eaa_stationaer_5g_fwa_ohne_festnetzwerte_immer_nein (tNetztyp : NetzTypArt4) :
    let angabenMitMobilfunkWerten : VertragsTransparenzArt4Abs1 :=
      { musterFestnetzTransparenz with
        netztyp := tNetztyp
        angabeMinimalGeschwindigkeit := false
        angabeNormalerweiseVerfuegbarGeschwindigkeit := false
        angabeMaximalGeschwindigkeit := false
        angabeGeschaetztMaximalGeschwindigkeit := true }
    let brueckenErgebnis :=
      (eaaInternetzugangBruecke
        { musterEaaKleinstIspOhneVeroeffentlichung with
          dienstMerkmale := musterStationaer5gFwa
          transparenzAngabenArt4Abs1 := angabenMitMobilfunkWerten }).offenesInternetTransparenzKonformArt4Abs1
    let direktErgebnis :=
      transparenzPflichtErfuelltArt4Abs1 { angabenMitMobilfunkWerten with netztyp := .festnetz }
    brueckenErgebnis = .nein ∧ brueckenErgebnis = direktErgebnis := by
  cases tNetztyp <;> exact ⟨rfl, rfl⟩

theorem bruecke_eaa_stationaer_5g_fwa_mit_festnetzwerten_ja :
    (eaaInternetzugangBruecke
      { musterEaaKleinstIspOhneVeroeffentlichung with
        dienstMerkmale := musterStationaer5gFwa
        transparenzAngabenArt4Abs1 := musterFestnetzTransparenz }).offenesInternetTransparenzKonformArt4Abs1 =
      .ja := rfl

theorem bruecke_eaa_mobilfunkdienst_ohne_festnetzwerte_zulaessig :
    (eaaInternetzugangBruecke
      { musterEaaKleinstIspOhneVeroeffentlichung with
        dienstMerkmale :=
          { musterInternetzugang with netztechnologieFestnetz := false, netztypArt4 := .mobilfunknetz }
        transparenzAngabenArt4Abs1 :=
          { musterFestnetzTransparenz with
            netztyp := .mobilfunknetz
            angabeMinimalGeschwindigkeit := false
            angabeNormalerweiseVerfuegbarGeschwindigkeit := false
            angabeMaximalGeschwindigkeit := false
            angabeGeschaetztMaximalGeschwindigkeit := true } }).offenesInternetTransparenzKonformArt4Abs1 =
      .ja := rfl

end EuLawLean.OffenesInternet
