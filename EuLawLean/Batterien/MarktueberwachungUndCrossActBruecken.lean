import EuLawLean.Batterien.GeltungNachhaltigkeitUndKennzeichnung
import EuLawLean.Batterien.SorgfaltspflichtenUndAltbatterien
import EuLawLean.DSA.Kleinunternehmen
import EuLawLean.RechtAufReparatur.Reparaturpflicht
import EuLawLean.GPSR.GeltungUndSicherheit
import EuLawLean.CRA.GeltungUndFOSS
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen

/-!
# Batterien-Verordnung (VO (EU) 2023/1542): Marktüberwachung, Grüne Beschaffung, Stichtags-Zeitleiste (Art. 79–96) und fünf Live-Cross-Act-Brücken (DSA, R2R, GPSR, CRA, Verbandsklagen)

Rechtsakt: Verordnung (EU) 2023/1542 in der konsolidierten Fassung vom 13. 8. 2026
(`02023R1542-20260813`), ergänzt durch VO (EU) 2025/1561 (`32025R1561`) und Delegierte VO (EU)
2026/1770 (`32026R1770`).

Modelliert:
* **Kapitel X (Art. 79–84 — Marktüberwachung & Schutzklauselverfahren):**
  - Art. 79–80 (Verfahren bei nichtkonformen Batterien mit Risiko, 3-Monats-Einspruchsfrist nach
    Art. 79 Abs. 7, Unions-Schutzklauselverfahren mit 1-Monats-Ziel nach Art. 80 Abs. 1) und
    Ausklammerung des **Art. 11** aus dem Katalog des Art. 79 Abs. 5 Buchst. a;
  - Art. 81 (Konforme Batterien mit Risiko und Sofortverfahren nach Art. 81 Abs. 5);
  - Art. 83 (Formale Nichtkonformität: abschließende Tatbestände Buchst. a–g, ebenfalls ohne Art. 11);
  - Art. 84 (Nichtkonformität mit Sorgfaltspflichten: Verweis nur auf Art. 48–50 mit
    `LesartArt84Art52`, Ultima-ratio-Vorbehalt sowie erhöhte Schwelle der „schweren
    Nichtkonformität“ für Rückruf und Rücknahme nach Art. 84 Abs. 2).
* **Kapitel XI & XIV (Art. 85, Art. 91–96 — Grüne Beschaffung, Sanktionen & Stichtags-Zeitleiste):**
  - Art. 85 (Umweltorientierte Vergabe öffentlicher Aufträge unter RL 2014/24/EU und RL 2014/25/EU
    mit einheitlicher `Option SekundaerrechtStand`-Modellierung für den Übergang zu Abs. 2);
  - Vollständige gestaffelte Stichtags-Zeitleiste von `18. 2. 2024` (`20240218`) bis `18. 8. 2036`
    (`20360818`), mit ausdrücklicher Trennung zwischen festen Stichtagen und dynamischen
    Sekundärrechts-Stichtagen (Art. 7 Abs. 1, Art. 13 Abs. 1–3 i. V. m. Abs. 10: CELLAR weist bis
    heute keinen Durchführungsrechtsakt nach Art. 13 Abs. 10 aus!), der 18-monatigen Friststaffelung
    zwischen Art. 96 Abs. 2 (`18. 2. 2024`) und Art. 93 (`18. 8. 2025`; unbeschadet der allgemeinen
    unionsrechtlichen Sanktionspflicht nach Art. 4 Abs. 3 EUV / EuGH Rs. `C-68/88`) sowie der
    eintägigen Übergangsüberlappung am `18. 2. 2027` zwischen Art. 95 Buchst. a („bis zum 18.
    Februar 2027“) und Art. 96 Abs. 2 Buchst. a („ab dem 18. Februar 2027“).
* **Fünf Live-Cross-Act-Brücken** (echte Funktionsaufrufe gegen bereits im Repo vorhandene Module):
  1. **`EuLawLean.DSA` (VO (EU) 2022/2065 — Art. 62 Abs. 6 Batterien-VO × Art. 29 Abs. 1 DSA):**
     Live-Aufruf von `DSA.abschnitt4Ausgenommen`: Online-Marktplätze, die Kleinst- oder
     Kleinunternehmen (bzw. in der 12-Monats-Übergangsfrist nach Statusverlust) und keine VLOP sind,
     sind vollständig von der EPR-Prüf- und Selbstzertifizierungspflicht des Art. 62 Abs. 6
     Batterien-VO befreit!
  2. **`EuLawLean.RechtAufReparatur` (RL (EU) 2024/1799 — Art. 11 Batterien-VO × Anhang II Nr. 10 & Art. 5 R2R):**
     Live-Aufruf von `RechtAufReparatur.reparaturAnspruchArt5` und
     `RechtAufReparatur.reparaturBehinderungZulaessig`:
     (a) **Kategorie-Asymmetrie** — Anhang II Nr. 10 R2R gewährt den direkten Reparaturanspruch
     gegen den Hersteller nur für **LV-Batterien** (sowie Nr. 8 für Smartphones/Tablets), nicht für
     sonstige Gerätebatterie-Produkte;
     (b) **202-Tage-Übergangsfenster (`31. 7. 2026` bis `17. 2. 2027`)** — modelliert mit zwei
     Lesarten (`LesartR2RAnhangIIUmfang`: `.engNachArt1Abs3R2R` leitet `imUmfangAnhangII` aus der
     zeitlichen Anwendbarkeit von Art. 11 ab → `.nein` vs. `.weitVorArt11Geltung` → `.ja`);
     (c) **Software-Behinderung** — wertet Art. 5 Abs. 6 R2R strikt nur für Waren **innerhalb**
     von Anhang II R2R aus (`none` für Waren außerhalb, z. B. Akkuschrauber!) und bildet
     **Art. 5 Abs. 6 Satz 3 R2R** („unbeschadet der besonderen Anforderungen der in Anhang II
     aufgeführten Rechtsakte“) ab, sodass sich Art. 11 Abs. 8 Batterien-VO als lex specialis
     konfliktfrei durchsetzt.
  3. **`EuLawLean.GPSR` (VO (EU) 2023/988 — Art. 5 Abs. 2, Art. 91 Batterien-VO × Art. 2 Abs. 1 GPSR):**
     Live-Aufruf von `GPSR.kapitelAnwendbarArt2`: Batterien unterliegen als harmonisierte Produkte
     (Art. 91 Batterien-VO → Anhang I Nr. 21 VO (EU) 2019/1020) der „soweit“-Auffangfunktion der
     GPSR (insbesondere Rückrufabhilfen nach Kapitel VI GPSR und Marktplatzpflichten nach Kapitel IV
     GPSR bei fehlender Batterie-Spezialnorm, während Kapitel IIa, III Abschn. 1, V, VII, IX, X
     ausgenommen sind).
  4. **`EuLawLean.CRA` (VO (EU) 2024/2847 — Art. 3 Nr. 25 BMS & Art. 14 Abs. 3 × Art. 2 Abs. 1–2 & Art. 71 CRA):**
     Live-Aufruf von `CRA.faelltInAnwendungsbereich` und `CRA.giltAmStichtag`: Vernetzte
     Batteriemanagementsysteme (BMS) von **Elektrofahrzeugen der Klassen M, N, O** fallen wegen
     VO (EU) 2019/2144 aus dem CRA heraus, während vernetzte BMS von **LV-Batterien** (E-Bikes,
     Klasse L), **stationären BESS** und smarten Gerätebatterien in den CRA fallen (inkl.
     Art.-14-Meldepflicht ab `11. 9. 2026` und Spannungsfeld zur obligatorischen
     BMS-Software-Reset-Funktion nach Art. 14 Abs. 3 Batterien-VO!).
  5. **`EuLawLean.Verbandsklagen` (RL (EU) 2020/1828 — Art. 95 Batterien-VO × Anhang I RL 2020/1828):**
     Live-Aufruf von `Verbandsklagen.anhangIStatusFormalisiert`: Belegt formal die Anhang-I-Listung
     der akzessorischen Nachbarakte (GPSR `Nr. 8`, DSA `Nr. 68`, R2R `Nr. 70`, CRA `Nr. 72` ab
     `11. 12. 2027`). Das Fehlen der Batterien-VO (EU) 2023/1542 selbst in Anhang I der
     Verbandsklagen-RL ist als Quellenbeleg (`B2`) über `sources/extracts/02020L1828-20260802.txt`
     (Anhang I — dort erscheint `2023/1542` lediglich im Titel der ESPR VO (EU) 2024/1781) belegt,
     nicht aus der Enum-Auslassung abgeleitet.

Lesarten:
* `LesartArt84Art52` (Art. 84 Abs. 1 bei isoliertem Art.-52-Verstoß),
* `LesartR2RAnhangIIUmfang` (Art. 1 Abs. 3 & Art. 5 Abs. 1 R2R im 202-Tage-Fenster vor Art. 11).

Nicht modelliert:
* Stoffbeschränkungsverfahren bei der ECHA im Detail (Art. 86–88), Ausschussverfahren nach
  VO (EU) Nr. 182/2011 (Art. 90) sowie mitgliedstaatliche Bußgeldkataloge nach Art. 93 (inkl.
  allgemeiner Sanktionspflicht aus Art. 4 Abs. 3 EUV / EuGH Rs. `C-68/88`).
-/

namespace EuLawLean.Batterien

open EuLawLean

/-! ## Wörtliche Zitate (`02023R1542-20260813`) -/

def art79_5_a : Zitat := zitat "02023R1542-20260813" "Art. 79 Abs. 5"
  "die Batterie entspricht den Artikeln 6 bis 10 oder den Artikeln 12, 13 und 14 nicht;"

def art79_7 : Zitat := zitat "02023R1542-20260813" "Art. 79 Abs. 7"
  "Erhebt weder ein Mitgliedstaat noch die Kommission innerhalb von drei Monaten nach Erhalt der in \
  Absatz 4 Unterabsatz 2 genannten Informationen Einwände gegen eine vorläufige Maßnahme der \
  Marktüberwachungsbehörden, so gilt diese Maßnahme als gerechtfertigt."

def art80_1 : Zitat := zitat "02023R1542-20260813" "Art. 80 Abs. 1"
  "Die Kommission bemüht sich, die Bewertung innerhalb eines Monats abzuschließen."

def art81_1 : Zitat := zitat "02023R1542-20260813" "Art. 81 Abs. 1"
  "Stellt ein Mitgliedstaat nach einer Bewertung gemäß Artikel 79 Absatz 1 fest, dass mit einer \
  Batterie ein Risiko für die menschliche Gesundheit oder die Sicherheit von Personen oder für den \
  Schutz von Sachgütern oder der Umwelt verbunden ist (im Folgenden „konforme Batterie, mit der ein \
  Risiko verbunden ist“), obwohl sie die in den Artikeln 6 bis 10 und den Artikeln 12, 13 und 14 \
  festgelegten geltenden Anforderungen erfüllt"

def art83_1 : Zitat := zitat "02023R1542-20260813" "Art. 83 Abs. 1"
  "Gelangt ein Mitgliedstaat zu einer der folgenden Feststellungen, so fordert er unbeschadet des \
  Artikels 79 den betreffenden Wirtschaftsakteur auf, die entsprechende Nichtkonformität abzustellen:"

def art84_1_2 : Zitat := zitat "02023R1542-20260813" "Art. 84 Abs. 1–2"
  "Stellt ein Mitgliedstaat fest, dass ein Wirtschaftsakteur seine Sorgfaltspflichten gemäß den \
  Artikeln 48, 49 und 50 nicht eingehalten hat, so fordert er den betreffenden Wirtschaftsakteur \
  auf, die entsprechende Nichtkonformität abzustellen. (2) Besteht die Nichtkonformität gemäß \
  Absatz 1 fort und es gibt keine andere wirksame Möglichkeit zur Abstellung der Nichtkonformität, \
  so trifft der betreffende Mitgliedstaat alle geeigneten Maßnahmen, um die Bereitstellung der von \
  dem in Absatz 1 genannten Wirtschaftsakteur auf dem Markt bereitgestellten Batterien auf dem Markt \
  zu beschränken oder zu untersagen oder — wenn es sich um eine schwere Nichtkonformität handelt — \
  dafür zu sorgen, dass sie zurückgerufen oder vom Markt genommen werden."

def art85_1_2 : Zitat := zitat "02023R1542-20260813" "Art. 85 Abs. 1"
  "Öffentliche Auftraggeber gemäß Artikel 2 Absatz 1 Nummer 1 der Richtlinie 2014/24/EU oder gemäß \
  Artikel 3 Absatz 1 der Richtlinie 2014/25/EU und Auftraggeber gemäß Artikel 4 Absatz 1 der \
  Richtlinie 2014/25/EU berücksichtigen in Situationen, die in den Anwendungsbereich der genannten \
  Richtlinien fallen, bei der Beschaffung von Batterien oder Produkten, die Batterien enthalten, \
  die Umweltauswirkungen dieser Batterien über ihren gesamten Lebenszyklus, um sicherzustellen, dass \
  diese Auswirkungen auf ein Minimum begrenzt werden."

def art91_nr2 : Zitat := zitat "02023R1542-20260813" "Art. 91"
  "In Anhang I erhält Nummer 21 der Liste der Harmonisierungsrechtsvorschriften der Union folgende \
  Fassung: „21. Verordnung (EU) 2023/1542 des Europäischen Parlaments und des Rates vom 12. Juli \
  2023 über Batterien und Altbatterien"

def art93 : Zitat := zitat "02023R1542-20260813" "Art. 93"
  "Bis zum 18. August 2025 erlassen die Mitgliedstaaten Vorschriften über Sanktionen, die bei \
  Verstößen gegen diese Verordnung zu verhängen sind, und treffen alle für die Anwendung der \
  Sanktionen erforderlichen Maßnahmen."

def art95 : Zitat := zitat "02023R1542-20260813" "Art. 95"
  "Die Richtlinie 2006/66/EG wird mit Wirkung vom 18. August 2025 aufgehoben. Die folgenden \
  Bestimmungen gelten jedoch weiterhin wie im Folgenden festgelegt: a) Artikel 11 bis zum 18. \
  Februar 2027. b) Artikel 12 Absätze 4 und 5 bis zum 31. Dezember 2025, mit Ausnahme der \
  Vorschrift in Bezug auf die Übermittlung von Daten an die Kommission, die bis zum 30. Juni 2027 \
  weiter angewendet wird; c) Artikel 21 Absatz 2 bis zum 18. August 2026."

def art96_2 : Zitat := zitat "02023R1542-20260813" "Art. 96 Abs. 2"
  "Sie gilt ab dem 18. Februar 2024, mit den Ausnahmen nach Unterabsatz 2 und anderen Bestimmungen \
  dieser Verordnung. Folgende Bestimmungen gelten wie folgt: a) Artikel 11 gilt ab dem 18. Februar \
  2027. b) Artikel 17 und Kapitel VI gelten ab dem 18. August 2024, mit Ausnahme von Artikel 17 \
  Absatz 2, dessen Geltung 12 Monate nach der ersten Veröffentlichung der in Artikel 30 Absatz 2 \
  genannten List beginnt. c) Kapitel VIII gilt ab dem 18. August 2025."

/-! ## 1. Marktüberwachung, Schutzklauselverfahren und Art. 84 (Art. 79–84) -/

/-- Art. 79 Abs. 7: Gilt eine vorläufige nationale Marktüberwachungsmaßnahme als gerechtfertigt?
    (Voraussetzung: mindestens 3 Monate seit Unterrichtung ohne Einwand eines anderen Mitgliedstaats
    oder der Kommission). -/
def vorlaeufigeMassnahmeGerechtfertigtArt79Abs7
    (monateSeitUnterrichtung : Nat)
    (einwandErhoben : Bool) : Bool :=
  monateSeitUnterrichtung ≥ 3 && !einwandErhoben

/-- Art. 79 Abs. 5 Buchst. a & Art. 83 Abs. 1: Fällt ein Verstoß gegen eine Vorschrift der
    Kapitel II–III unmittelbar unter das Batterie-Marktüberwachungsverfahren nach Art. 79 Abs. 5
    Buchst. a? **Art. 11 ist auch hier ausgeklammert!** -/
def vonMarktueberwachungArt79Abs5aErfasst : VorschriftKapitelIIoderIII → Bool
  | .art11EntfernbarkeitUndSoftware => false
  | _ => true

/-- Lesart zu Art. 84 Abs. 1 hinsichtlich eines isolierten Verstoßes gegen die
    Offenlegungspflicht des Art. 52 (Art. 84 Abs. 1 nennt ausdrücklich nur „Artikel 48, 49 und 50“,
    während Art. 48 Abs. 1 seinerseits auf Art. 49, 50 und 52 verweist). -/
inductive LesartArt84Art52 where
  /-- Strenger Wortlaut des Art. 84 Abs. 1: nennt nur Art. 48, 49, 50 (nicht Art. 52 unmittelbar). -/
  | strengerWortlautOhneArt52Direkt
  /-- Systematisch über die Klammernorm Art. 48 Abs. 1 („in den Artikeln 49, 50 und 52“):
      erfasst auch Art. 52 mittelbar über Art. 48 Abs. 1. -/
  | ueberArt48Abs1MittelbarErfasst
deriving DecidableEq, Repr

/-- Art. 84 Abs. 1–2: Zulässige Eingriffsmaßnahmen bei fortdauernder Sorgfaltspflicht-Nichtkonformität. -/
inductive MassnahmeArt84 where
  | keineBefugnis
  | abstellungsAufforderungAbs1
  | beschraenkungOderUntersagungAbs2
  | rueckrufOderRuecknahmeAbs2
  | offen
deriving DecidableEq, Repr

/-- Prüfung der Eingriffsbefugnis nach Art. 84 Abs. 1–2 (inkl. Ultima-ratio-Vorbehalt und
    erhöhter Schwelle „schwere Nichtkonformität“ für Rückruf und Rücknahme). -/
def bewerteMassnahmeArt84
    (lesart : LesartArt84Art52)
    (verstossNurGegenArt52 : Bool)
    (nichtkonformitaetFortbestehend : Bool)
    (keineAndereWirksameMoeglichkeit : Option Bool)
    (schwereNichtkonformitaet : Option Bool) : MassnahmeArt84 :=
  if verstossNurGegenArt52 && lesart == .strengerWortlautOhneArt52Direkt then
    .keineBefugnis
  else if !nichtkonformitaetFortbestehend then
    .abstellungsAufforderungAbs1
  else
    match keineAndereWirksameMoeglichkeit with
    | some false => .abstellungsAufforderungAbs1
    | none => .offen
    | some true =>
        match schwereNichtkonformitaet with
        | some true => .rueckrufOderRuecknahmeAbs2
        | some false => .beschraenkungOderUntersagungAbs2
        | none => .offen

/-! ## 2. Umweltorientierte Vergabe öffentlicher Aufträge (Art. 85) -/

/-- Art. 85 Abs. 1–2: Geltungsstufe der umweltorientierten öffentlichen Beschaffung von Batterien
    oder batteriebetriebenen Produkten. -/
inductive VergabePflichtArt85 where
  | nichtErfasst
  | allgemeineLebenszyklusBeruecksichtigungAbs1
  | zwingendeZuschlagskriterienDelegierterAktAbs2
  | offen
deriving DecidableEq, Repr

/-- Prüfung der umweltorientierten Beschaffungspflicht nach Art. 85 Abs. 1–2
    (einheitliche `Option SekundaerrechtStand`-Semantik: `none` → `.offen`,
    `some .nochNichtErlassen` → `.allgemeineLebenszyklusBeruecksichtigungAbs1`). -/
def pruefeGrueneVergabeArt85
    (imAnwendungsbereichRL2014_24Oder25 : Bool)
    (produktInArt7Bis10 : Bool)
    (datum : DatumZahl)
    (ersterDelAktPlus12Monate : Option SekundaerrechtStand) : VergabePflichtArt85 :=
  if !imAnwendungsbereichRL2014_24Oder25 || datum < stichtagAllgemeineGeltung then
    .nichtErfasst
  else if !produktInArt7Bis10 then
    .allgemeineLebenszyklusBeruecksichtigungAbs1
  else
    match ersterDelAktPlus12Monate with
    | none => .offen
    | some .nochNichtErlassen => .allgemeineLebenszyklusBeruecksichtigungAbs1
    | some (.giltAb dZwingend) =>
        if datum ≥ dZwingend then .zwingendeZuschlagskriterienDelegierterAktAbs2
        else .allgemeineLebenszyklusBeruecksichtigungAbs1

/-! ## 3. Gestaffelte Stichtags-Zeitleiste (2024–2036), Art. 93 & RL 2006/66/EG (Art. 93–96) -/

/-- Regelungsbereiche der Batterien-VO für die gestaffelte Zeitleiste (`20240218`–`20360818`). -/
inductive RegelungsbereichBatterienVO where
  | allgemeineGeltungArt96Abs2
  | kapitelVIUndArt17UndArt14UndArt10Abs1
  /-- Dynamischer Stichtag nach Art. 7 Abs. 1 (`max 20250218 (DelAkt/DVO + 12/18 Monate)`). -/
  | evCo2ErklaerungArt7Abs1a
  | kapitelVIIIEprUndSanktionenArt93
  /-- Dynamischer Stichtag nach Art. 13 Abs. 1–3 (`max 20260818 (DVO Art. 13 Abs. 10 + 18 Monate)`). -/
  | kennzeichnungAllgemeinArt13Abs1Bis3
  | delVO2026_1770Art11Abs2Neufassung
  | art11EntfernbarkeitUndArt77BatteriepassUndQRCode
  | kapitelVIISorgfaltVerschobenVO2025_1561
  | rezyklatDokuArt8Abs1UndZinkLuftEnde
  | rezyklatMindestquotenStufe1Art8Abs2
  | rezyklatMindestquotenStufe2Art8Abs3
deriving DecidableEq, Repr

/-- Gesetzlicher Mindeststichtag des jeweiligen Regelungsbereichs (JJJJMMTT).
    Achtung: Für `evCo2ErklaerungArt7Abs1a` (Art. 7 Abs. 1) und
    `kennzeichnungAllgemeinArt13Abs1Bis3` (Art. 13 Abs. 1–3) ist dies nur der **frühestmögliche**
    Stichtag; die tatsächliche Geltung hängt vom Erlass des erforderlichen Sekundärrechtsakts ab! -/
def mindestStichtagBereich : RegelungsbereichBatterienVO → DatumZahl
  | .allgemeineGeltungArt96Abs2 => stichtagAllgemeineGeltung
  | .kapitelVIUndArt17UndArt14UndArt10Abs1 => stichtagKapitelVIUndKonformitaet
  | .evCo2ErklaerungArt7Abs1a => stichtagEVCo2Erklaerung
  | .kapitelVIIIEprUndSanktionenArt93 => stichtagKapitelVIIIUndOriginalSorgfalt
  | .kennzeichnungAllgemeinArt13Abs1Bis3 => stichtagAllgemeineKennzeichnungMindest
  | .delVO2026_1770Art11Abs2Neufassung => stichtagDelVO2026_1770Inkrafttreten
  | .art11EntfernbarkeitUndArt77BatteriepassUndQRCode => stichtagArt11UndQRCode
  | .kapitelVIISorgfaltVerschobenVO2025_1561 => stichtagSorgfaltVerschoben
  | .rezyklatDokuArt8Abs1UndZinkLuftEnde => stichtagRezyklatDokuUndZinkLuftEnde
  | .rezyklatMindestquotenStufe1Art8Abs2 => stichtagRezyklatStufe1
  | .rezyklatMindestquotenStufe2Art8Abs3 => stichtagRezyklatStufe2

/-- Ist ein Regelungsbereich am Kalenderdatum `datum` aktiv?
    * Für Bereiche mit festem gesetzlichem Stichtag liefert die Funktion `.ja` ab `dMindest`,
      davor `.nein`.
    * Für Bereiche mit dynamischer „späterer Zeitpunkt“-Klausel (`evCo2ErklaerungArt7Abs1a` und
      `kennzeichnungAllgemeinArt13Abs1Bis3`) hängt die Geltung ab `dMindest` vom Stand des
      Sekundärrechtsakts ab: `some .nochNichtErlassen` → `.nein`, `none` → `.offen`,
      `some (.giltAb dSek)` → `vonBool (datum ≥ max dMindest dSek)`. -/
def bereichAktivAmDatum
    (b : RegelungsbereichBatterienVO)
    (datum : DatumZahl)
    (sekundaerrecht : Option SekundaerrechtStand := none) : Ergebnis :=
  let dMindest := mindestStichtagBereich b
  if datum < dMindest then
    .nein
  else
    match b with
    | .evCo2ErklaerungArt7Abs1a
    | .kennzeichnungAllgemeinArt13Abs1Bis3 =>
        match sekundaerrecht with
        | none => .offen
        | some .nochNichtErlassen => .nein
        | some (.giltAb dSek) => vonBool (datum ≥ max dMindest dSek)
    | _ => .ja

/-- Art. 95 Buchst. a: Gilt Art. 11 der aufgehobenen RL 2006/66/EG (Entfernbarkeit Altregelung)
    am Kalenderdatum `datum` noch fort („bis zum 18. Februar 2027“ → `datum ≤ 20270218`)? -/
def rl2006_66_art11NochInKraft (datum : DatumZahl) : Bool :=
  datum ≤ stichtagArt11UndQRCode

/-! ## 4. Fünf Live-Cross-Act-Brücken (DSA, R2R, GPSR, CRA, Verbandsklagen) -/

/-! ### Brücke 1: `EuLawLean.DSA` (Art. 62 Abs. 6 Batterien-VO × Art. 29 Abs. 1 DSA) -/

/-- **Live-Brücke #1 (Art. 62 Abs. 6 Batterien-VO × Art. 29 Abs. 1 & Art. 30 DSA):**
    Prüft unmittelbar über `EuLawLean.DSA.abschnitt4Ausgenommen`, ob eine Online-Plattform, die
    Verbrauchern Fernabsatzverträge mit Batterieherstellern ermöglicht, am `datum` die
    EPR-Registrierungsnummer (Art. 55) und EPR-Selbstzertifizierung nach Art. 62 Abs. 6 einholen
    muss.
    * KMU-Marktplätze (`kleinOderKleinst` oder `< 12` Monate Übergangszeit, nicht VLOP) sind über
      Art. 29 Abs. 1 DSA von Kapitel III Abschnitt 4 DSA — und damit unmittelbar auch von Art. 62
      Abs. 6 Batterien-VO — **vollständig befreit**! -/
def onlineMarktplatzEprPruefpflichtArt62Abs6MitDSA
    (datum : DatumZahl)
    (kmu : EuLawLean.DSA.KmuStatus)
    (stufe : EuLawLean.DSA.Stufe)
    (ermoeglichtFernabsatzMitHerstellern : Bool) : Bool :=
  datum ≥ stichtagKapitelVIIIUndOriginalSorgfalt &&
    ermoeglichtFernabsatzMitHerstellern &&
    (stufe == .plattform || stufe == .sehrGrossePlattform) &&
    !(EuLawLean.DSA.abschnitt4Ausgenommen kmu stufe)

/-! ### Brücke 2: `EuLawLean.RechtAufReparatur` (Art. 11 Batterien-VO × Anhang II Nr. 10 & Art. 5 R2R) -/

/-- Zuordnung einer batteriebetriebenen Ware zu `RechtAufReparatur.AnhangIIWare` (Stand Amtsblatt
    10. 7. 2024: nur LV-Batterie-Waren in Nr. 10 und Mobiltelefone/Tablets in Nr. 8; sonstige
    Gerätebatterie-Waren wie Werkzeuge, Lautsprecher oder Wearables sind *nicht* erfasst). -/
def zuR2RAnhangIIWare
    (kat : BatterieKategorie)
    (istMobiltelefonOderTablet : Bool) : EuLawLean.RechtAufReparatur.AnhangIIWare :=
  match kat with
  | .lvBatterie => .wareMitLeichtverkehrsmittelBatterie
  | .geraeteBatterie =>
      if istMobiltelefonOderTablet then .mobiltelefonSchnurlosesTelefonOderSlateTablet
      else .nichtInAnhangII
  | _ => .nichtInAnhangII

/-- Lesart zur Auslegung von Art. 1 Abs. 3 und Art. 5 Abs. 1 RL (EU) 2024/1799 („in dem in diesen
    Rechtsakten festgelegten Umfang“) im 202-Tage-Fenster vom `31. 7. 2026` bis `17. 2. 2027`, in
    dem die R2R-Richtlinie bereits gilt, Art. 11 Batterien-VO (Anhang II Nr. 10 R2R) aber noch
    nicht anwendbar ist:
    * `engNachArt1Abs3R2R`: Leitet `imUmfangAnhangII` bei LV-Batterien unmittelbar aus der
      zeitlichen Anwendbarkeit von Art. 11 Batterien-VO ab (`datum ≥ 20270218`); im 202-Tage-Fenster
      ist der Anspruch mangels geltender Reparierbarkeitsanforderungen auf Null begrenzt (`.nein`).
    * `weitVorArt11Geltung`: Nimmt an, dass allein die formelle Listung von VO (EU) 2023/1542 in
      Anhang II Nr. 10 R2R ab `31. 7. 2026` genügt (`.ja`), obwohl Art. 11 noch nicht gilt. -/
inductive LesartR2RAnhangIIUmfang where
  | engNachArt1Abs3R2R
  | weitVorArt11Geltung
deriving DecidableEq, Repr

/-- **Live-Brücke #2a (Art. 11 Batterien-VO × Art. 5 & Anhang II Nr. 10 RL (EU) 2024/1799):**
    Prüft kombiniert, ob für ein Verbraucherprodukt außerhalb der Verkäufergewährleistung
    (a) der direkte Hersteller-Reparaturanspruch nach Art. 5 R2R
    (`EuLawLean.RechtAufReparatur.reparaturAnspruchArt5`) und
    (b) die materielle Art.-11-Entfernbarkeits- und Ersatzteilpflicht der Batterien-VO
    am `datum` greifen.
    `imUmfangAnhangII` wird bei LV-Batterien gemäß `lesart` aus Art. 11 abgeleitet (nicht mehr
    pauschal auf `true` gesetzt!); `stromkontinuitaetDauerhaftErforderlich` hat Default `none`
    (→ `.offen` für Gerätebatterien, sofern nicht geklärt). -/
def batterieReparaturKombiMitR2R
    (lesart : LesartR2RAnhangIIUmfang)
    (datum : DatumZahl)
    (kat : BatterieKategorie)
    (istMobiltelefonOderTablet : Bool)
    (r2rUmgesetzt : Option Bool)
    (stromkontinuitaetDauerhaftErforderlich : Option Bool := none) :
    Ergebnis × EntfernbarkeitsPflichtArt11 :=
  let ware := zuR2RAnhangIIWare kat istMobiltelefonOderTablet
  let imUmfangAnhangII : Bool :=
    match ware, lesart with
    | .wareMitLeichtverkehrsmittelBatterie, .engNachArt1Abs3R2R =>
        datum ≥ stichtagArt11UndQRCode
    | .wareMitLeichtverkehrsmittelBatterie, .weitVorArt11Geltung => true
    | .mobiltelefonSchnurlosesTelefonOderSlateTablet, _ =>
        -- VO (EU) 2023/1670 (Anhang II Nr. 8 R2R) gilt seit 20. 6. 2025.
        datum ≥ 20250620
    | _, _ => false
  let r2rAnspruch :=
    EuLawLean.RechtAufReparatur.reparaturAnspruchArt5
      datum r2rUmgesetzt true (some true) ware imUmfangAnhangII false
  let batArt11 :=
    pruefeEntfernbarkeitArt11
      { datum := datum, kategorie := kat, inProduktEingebaut := true,
        stromkontinuitaetDauerhaftErforderlich := stromkontinuitaetDauerhaftErforderlich }
  (r2rAnspruch, batArt11)

/-- Ergebnis des Software-Behinderungsvergleichs zwischen Art. 11 Abs. 8 Batterien-VO und
    Art. 5 Abs. 6 RL (EU) 2024/1799 (inkl. Satz 3: Vorrang der besonderen Anforderungen der in
    Anhang II aufgeführten Rechtsakte). -/
structure SoftwareBehinderungVergleich where
  /-- Zulässigkeit nach Art. 11 Abs. 8 Batterien-VO (kategorisches Verbot ab `18. 2. 2027`). -/
  batterienArt11Abs8 : Ergebnis
  /-- Isolierte Bewertung nach Art. 5 Abs. 6 Satz 1 R2R (`none`, sobald die Ware **nicht** unter
      Anhang II R2R fällt oder R2R noch nicht anwendbar ist — z. B. Akkuschrauber!). -/
  r2rArt5Abs6Isoliert : Option Ergebnis
  /-- Gesamtergebnis unter Berücksichtigung von Art. 5 Abs. 6 Satz 3 R2R („unbeschadet der
      besonderen Anforderungen der in Anhang II aufgeführten Rechtsakte“): das strengere,
      kategorische Verbot des Art. 11 Abs. 8 Batterien-VO setzt sich stets als lex specialis
      durch! -/
  gesamtergebnisNachArt5Abs6Satz3 : Ergebnis
deriving DecidableEq, Repr

/-- **Live-Brücke #2b (Software-Behinderung: Art. 11 Abs. 8 Batterien-VO vs. Art. 5 Abs. 6 R2R):**
    * Wertet `RechtAufReparatur.reparaturBehinderungZulaessig` ausschließlich aus, wenn
      `zuR2RAnhangIIWare kat istMobiltelefonOderTablet ≠ .nichtInAnhangII` und R2R zeitlich
      einschlägig ist (ein Akkuschrauber erhält daher `r2rArt5Abs6Isoliert = none`, niemals `.ja`!).
    * Für Anhang-II-Waren (LV-Batterien nach Nr. 10, Smartphones/Tablets nach Nr. 8) löst
      **Art. 5 Abs. 6 Satz 3 R2R** („unbeschadet der besonderen Anforderungen der in Anhang II
      aufgeführten Rechtsakte“) die scheinbare Spannung zugunsten des kategorischen Verbots in
      Art. 11 Abs. 8 Batterien-VO auf (`gesamtergebnisNachArt5Abs6Satz3 = .nein`). -/
def softwareBehinderungVergleichBatterienVsR2R
    (datum : DatumZahl)
    (kat : BatterieKategorie)
    (istMobiltelefonOderTablet : Bool)
    (erschwertAustausch : Option Bool)
    (legitimerObjektiverFaktorR2R : Option Bool) : SoftwareBehinderungVergleich :=
  let bat := softwareAustauschErschwerungZulaessigArt11Abs8 datum kat erschwertAustausch
  let ware := zuR2RAnhangIIWare kat istMobiltelefonOderTablet
  let r2rAnwendbar : Bool :=
    ware != .nichtInAnhangII &&
    datum ≥ 20260731 &&
    (ware != .wareMitLeichtverkehrsmittelBatterie || datum ≥ stichtagArt11UndQRCode)
  let r2rIso : Option Ergebnis :=
    if r2rAnwendbar then
      some (EuLawLean.RechtAufReparatur.reparaturBehinderungZulaessig legitimerObjektiverFaktorR2R)
    else
      none
  let gesamt : Ergebnis :=
    match r2rIso with
    | none => bat
    | some r2r =>
        -- Art. 5 Abs. 6 Satz 3 R2R: besondere Anforderungen der Anhang-II-Rechtsakte (Art. 11
        -- Abs. 8 Batterien-VO) bleiben unberührt; ein Verbot nach Art. 11 Abs. 8 (`.nein`)
        -- dominiert über `ergebnisUnd` stets!
        ergebnisUnd bat r2r
  { batterienArt11Abs8 := bat,
    r2rArt5Abs6Isoliert := r2rIso,
    gesamtergebnisNachArt5Abs6Satz3 := gesamt }

/-! ### Brücke 3: `EuLawLean.GPSR` (Art. 5 Abs. 2 & Art. 91 Batterien-VO × Art. 2 Abs. 1 GPSR) -/

/-- **Live-Brücke #3 (Art. 91 Batterien-VO × Art. 2 Abs. 1 GPSR):**
    Konstruiert den exakten `GPSR.GeltungsSachverhaltGPSR` für eine Verbraucher-Batterie
    (harmonisiertes Produkt gemäß Art. 91 Batterien-VO → Anhang I Nr. 21 VO (EU) 2019/1020) und
    ruft live `EuLawLean.GPSR.kapitelAnwendbarArt2` auf!
    * Kapitel VI GPSR (Rückrufabhilfen Art. 37 — in der Batterien-VO nicht geregelt!) greift
      ergänzend (`.ja`), wenn `spezifischeBestimmungMitSelbemZiel = some false`;
    * Kapitel III Abschnitt 1, V, VII, IX, X GPSR sind wegen der Harmonisierung ausgeschlossen
      (`.nein`);
    * Kapitel II GPSR greift nur für nicht von der Batterien-VO abgedeckte Restrisiken. -/
def gpsrKapitelFuerVerbraucherBatterie
    (lesart : EuLawLean.GPSR.LesartArt2Soweit)
    (kap : EuLawLean.GPSR.GPSRKapitel)
    (risikoDurchBatterienVOAbgedeckt : Option Bool)
    (batterieSpezialnormMitSelbemZiel : Option Bool) : Ergebnis :=
  let s : EuLawLean.GPSR.GeltungsSachverhaltGPSR :=
    { istGegenstand := true,
      verbraucherbezug := .fuerVerbraucherBestimmt,
      aufUnionsmarktBereitgestelltOderAusgerichtet := some true,
      ausschlussAbs2 := .keiner,
      zustandAbs3 := .neu,
      unterliegtHarmonisierungArt3Nr27 := true,
      risikoDurchHarmonisierungAbgedeckt := risikoDurchBatterienVOAbgedeckt,
      spezifischeBestimmungMitSelbemZiel := batterieSpezialnormMitSelbemZiel }
  EuLawLean.GPSR.kapitelAnwendbarArt2 lesart kap s

/-! ### Brücke 4: `EuLawLean.CRA` (Art. 3 Nr. 25 BMS & Art. 14 Abs. 3 × Art. 2 & Art. 71 CRA) -/

/-- **Live-Brücke #4 (BMS nach Art. 3 Nr. 25 & Art. 14 Batterien-VO × Art. 2 & Art. 71 CRA):**
    Prüft über `EuLawLean.CRA.faelltInAnwendungsbereich` und `EuLawLean.CRA.giltAmStichtag`, ob ein
    Batteriemanagementsystem (BMS) mit Datenverbindung (Kommunikation mit Fahrzeug, LV, Gerät oder
    Ladeinfrastruktur) dem Cyber Resilience Act unterfällt:
    * **EV-Batterie in Kraftfahrzeug Klasse M, N oder O (VO (EU) 2019/2144):** über
      `CRA.SektorAusnahme.kraftfahrzeuge2019_2144` vom CRA ausgenommen (`.nein`, stattdessen UNECE
      R155);
    * **LV-Batterie (E-Bike / Klasse L), stationäres BESS oder vernetzte Gerätebatterie:**
      fällt in den CRA (`.ja`), mit Art.-14-CRA-Schwachstellenmeldepflicht ab `11. 9. 2026` und
      Vollanwendung ab `11. 12. 2027` — in direkter Spannung zur BMS-Software-Reset-Pflicht des
      Art. 14 Abs. 3 Batterien-VO! -/
def bmsImCraAnwendungsbereich
    (kat : BatterieKategorie)
    (inKfzKlasseMNO_VO2019_2144 : Bool)
    (hatDatenverbindung : Option Bool) : Ergebnis :=
  let ausnahme : EuLawLean.CRA.SektorAusnahme :=
    if kat == .elektrofahrzeugBatterie && inKfzKlasseMNO_VO2019_2144 then
      .kraftfahrzeuge2019_2144
    else
      .keine
  let s : EuLawLean.CRA.GeltungsSachverhalt :=
    { angebot := .hardwareOderSoftwareProdukt,
      hatDatenverbindung := hatDatenverbindung,
      aufUnionsmarktAbgegeben := true,
      vertriebsmodell := .keineFossGeschaeftlich,
      ausnahme := ausnahme }
  EuLawLean.CRA.faelltInAnwendungsbereich .erwg18Monetarisierung s

/-! ### Brücke 5: `EuLawLean.Verbandsklagen` (Art. 95 Batterien-VO × Anhang I RL (EU) 2020/1828) -/

/-- **Live-Brücke #5 (Verbandsklagen-RL (EU) 2020/1828 — akzessorische Anhang-I-Nachbarakte):**
    Über `EuLawLean.Verbandsklagen.anhangIStatusFormalisiert` wird live geprüft, ab wann ein
    **akzessorischer** Anhang-I-Rechtsakt (R2R für LV-Batterien ab `31. 7. 2026`, GPSR für
    Sicherheitsrisiken ab `13. 12. 2024`, DSA für Online-Marktplätze ab `17. 2. 2024`, CRA ab
    `11. 12. 2027`) die Verbandsklage eröffnet.
    Hinweis zum Beweisgrad (`B2`): Das Fehlen der Batterien-VO (EU) 2023/1542 selbst in Anhang I
    der RL (EU) 2020/1828 wird nicht über diese Funktion bewiesen (der Enum führt sie nicht),
    sondern unmittelbar am Gesetzestext in `sources/extracts/02020L1828-20260802.txt` (Anhang I:
    `2023/1542` erscheint dort lediglich im Langtitel der ESPR VO (EU) 2024/1781) verifiziert. -/
def verbandsklageAkzessorischUeberNachbarakt
    (stichtag : DatumZahl)
    (nachbarakt : EuLawLean.Verbandsklagen.FormalisierterRechtsakt) :
    EuLawLean.Verbandsklagen.AnhangIStatus :=
  EuLawLean.Verbandsklagen.anhangIStatusFormalisiert stichtag nachbarakt

/-! ## 5. Theoreme, Systembrüche und Live-Cross-Act-Beweise -/

/-- **18-Monats-Friststaffelung zwischen Geltungsbeginn und Sanktionsumsetzungsfrist
    (Art. 96 Abs. 2 vs. Art. 93):**
    Für jedes Datum `d` zwischen allgemeinem Geltungsbeginn (`18. 2. 2024`) und dem Tag vor Ablauf
    der Sanktions-Umsetzungsfrist (`17. 8. 2025`) gelten bereits die materiellen Pflichten der
    Batterien-VO (Art. 6 ff., ab `18. 8. 2024` auch Art. 10 Abs. 1, Art. 12, Art. 14, Art. 17 und
    Kapitel VI), während die ausdrückliche Sanktionsfrist des Art. 93 noch nicht abgelaufen ist.
    Hinweis (AK-4): Dies begründet keine vollständige Sanktionslosigkeit, weil die Mitgliedstaaten
    nach **Art. 4 Abs. 3 EUV** und der EuGH-Rechtsprechung (**Rs. C-68/88**, *Kommission/Griechenland*)
    Verstöße gegen unmittelbar geltende EU-Verordnungen auch ohne spezifische Sanktionsnorm wirksam,
    verhältnismäßig und abschreckend ahnden müssen. -/
theorem sanktionsluecke_18_monate_art93_vs_art96
    (d : DatumZahl)
    (hLo : d ≥ stichtagAllgemeineGeltung)
    (hHi : d < stichtagKapitelVIIIUndOriginalSorgfalt) :
    bereichAktivAmDatum .allgemeineGeltungArt96Abs2 d = .ja ∧
    bereichAktivAmDatum .kapitelVIIIEprUndSanktionenArt93 d = .nein := by
  simp only [bereichAktivAmDatum, mindestStichtagBereich,
    stichtagAllgemeineGeltung, stichtagKapitelVIIIUndOriginalSorgfalt]
  have h1 : ¬(d < 20240218) := Nat.not_lt.mpr hLo
  have h2 : d < 20250818 := hHi
  simp [h1, h2]

/-- **Gleitender Kennzeichnungsstichtag in der Zeitleiste (Art. 13 Abs. 1–3 i. V. m. Abs. 10):**
    Selbst am und nach dem `18. 2. 2027` (`20270218`) gilt Art. 13 Abs. 1–3 nicht (`.nein`), solange
    der Durchführungsrechtsakt nach Art. 13 Abs. 10 nicht erlassen ist (`some .nochNichtErlassen`),
    während bei unbekanntem DVO-Stand (`none`) ehrlich `.offen` geliefert wird — zugleich ist
    Art. 13 Abs. 6 (QR-Code) bereits aktiv (`.ja`)! -/
theorem zeitleiste_art13_gleitender_stichtag
    (d : DatumZahl) (hd : d ≥ stichtagArt11UndQRCode) :
    bereichAktivAmDatum .kennzeichnungAllgemeinArt13Abs1Bis3 d (some .nochNichtErlassen) = .nein ∧
    bereichAktivAmDatum .kennzeichnungAllgemeinArt13Abs1Bis3 d none = .offen ∧
    bereichAktivAmDatum .art11EntfernbarkeitUndArt77BatteriepassUndQRCode d = .ja := by
  simp only [bereichAktivAmDatum, mindestStichtagBereich,
    stichtagAllgemeineKennzeichnungMindest, stichtagArt11UndQRCode]
  have hd' : 20270218 ≤ d := hd
  have h1 : ¬(d < 20260818) := Nat.not_lt.mpr (Nat.le_trans (by decide) hd')
  have h2 : ¬(d < 20270218) := Nat.not_lt.mpr hd'
  simp [h1, h2]

/-- **Eintägige Übergangsüberlappung am `18. Februar 2027` (Art. 95 Buchst. a vs. Art. 96 Abs. 2
    Buchst. a):** Am Stichtag `20270218` gelten wörtlich sowohl Art. 11 der Alt-Richtlinie
    2006/66/EG („bis zum 18. Februar 2027“) als auch Art. 11 der Batterien-VO („ab dem 18. Februar
    2027“). -/
theorem uebergangsueberlappung_20270218_art11 :
    rl2006_66_art11NochInKraft 20270218 = true ∧
    bereichAktivAmDatum .art11EntfernbarkeitUndArt77BatteriepassUndQRCode 20270218 = .ja ∧
    rl2006_66_art11NochInKraft 20270219 = false := by
  decide

/-- **Live-Beweis Brücke #1 (DSA-KMU-Ausnahme in Art. 62 Abs. 6 Batterien-VO):**
    Ab dem `18. 8. 2025` ist ein Kleinst- oder Kleinunternehmen-Online-Marktplatz (und ebenso ein
    Marktplatz in den ersten 11 Monaten nach Verlust des KMU-Status), sofern keine VLOP, vollständig
    von der EPR-Prüf- und Selbstzertifizierungspflicht des Art. 62 Abs. 6 Batterien-VO befreit —
    während ein mittleres/großes Unternehmen oder eine VLOP (auch als KMU!) zwingend prüfen muss! -/
theorem bruecke1_dsa_kmu_marktplatz_befreit_von_art62_abs6
    (d : DatumZahl) (hd : d ≥ stichtagKapitelVIIIUndOriginalSorgfalt) :
    onlineMarktplatzEprPruefpflichtArt62Abs6MitDSA d .kleinOderKleinst .plattform true = false ∧
    onlineMarktplatzEprPruefpflichtArt62Abs6MitDSA d (.verloren 11) .plattform true = false ∧
    onlineMarktplatzEprPruefpflichtArt62Abs6MitDSA d .kleinOderKleinst .sehrGrossePlattform true = true ∧
    onlineMarktplatzEprPruefpflichtArt62Abs6MitDSA d .kein .plattform true = true := by
  simp only [onlineMarktplatzEprPruefpflichtArt62Abs6MitDSA,
    stichtagKapitelVIIIUndOriginalSorgfalt,
    EuLawLean.DSA.abschnitt4Ausgenommen, EuLawLean.DSA.inUebergangszeit]
  have hd' : 20250818 ≤ d := hd
  simp [hd']

/-- **Live-Beweis Brücke #2a (R2R × Batterien-VO — 202-Tage-Übergangsfenster für LV-Batterien):**
    Für jedes Datum `d` zwischen `31. 7. 2026` (Geltungsbeginn RL (EU) 2024/1799) und `17. 2. 2027`
    (Tag vor Geltungsbeginn Art. 11 Batterien-VO) divergieren die beiden Lesarten zu Art. 1 Abs. 3
    R2R („in dem in diesen Rechtsakten festgelegten Umfang“):
    * `.engNachArt1Abs3R2R`: Da Art. 11 Batterien-VO noch nicht gilt, ist der Umfang Null →
      `(.nein, .nichtAnwendbar)`;
    * `.weitVorArt11Geltung`: Allein die Listung in Anhang II Nr. 10 R2R trägt einen Anspruch →
      `(.ja, .nichtAnwendbar)`.
    Ab dem `18. 2. 2027` konvergieren beide Lesarten übereinstimmend auf
    `(.ja, .nurDurchUnabhaengigeFachleute)`. -/
theorem bruecke2_r2r_lv_stichtagsbruch_20260731_bis_20270217
    (d : DatumZahl) (hLo : d ≥ 20260731) (hHi : d < stichtagArt11UndQRCode) :
    batterieReparaturKombiMitR2R .engNachArt1Abs3R2R d .lvBatterie false (some true) =
      (.nein, .nichtAnwendbar) ∧
    batterieReparaturKombiMitR2R .weitVorArt11Geltung d .lvBatterie false (some true) =
      (.ja, .nichtAnwendbar) ∧
    batterieReparaturKombiMitR2R .engNachArt1Abs3R2R stichtagArt11UndQRCode .lvBatterie false
      (some true) = (.ja, .nurDurchUnabhaengigeFachleute) := by
  simp only [batterieReparaturKombiMitR2R, zuR2RAnhangIIWare,
    EuLawLean.RechtAufReparatur.reparaturAnspruchArt5,
    pruefeEntfernbarkeitArt11, stichtagArt11UndQRCode]
  have h1 : ¬(d < 20260731) := Nat.not_lt.mpr hLo
  have h2 : d < 20270218 := hHi
  have h3 : ¬(20270218 ≤ d) := Nat.not_le.mpr hHi
  simp [h1, h2, h3]

/-- **Live-Beweis Brücke #2b (R2R × Batterien-VO — Kategorie-Asymmetrie bei Gerätebatterien &
    Art. 5 Abs. 6 Satz 3 R2R bei Software-Behinderungen):**
    Ab dem `18. 2. 2027`:
    * Für ein akkubetriebenes Alltagsgerät außerhalb Anhang II (z. B. Akkuschrauber, kein
      Smartphone/Tablet) gilt bei ausgeschlossener Stromkontinuität (`some false`)
      Endnutzer-Entfernbarkeit ohne R2R-Reparaturanspruch (`(.nein, .durchEndnutzer)`); bei
      Software-Erschwernis wird R2R **nicht** ausgewertet (`r2rArt5Abs6Isoliert = none`, kein
      fälschliches `.ja`!), und Art. 11 Abs. 8 verbietet sie (`.nein`).
    * Für eine LV-Batterie (in Anhang II Nr. 10 R2R) gestattet Art. 5 Abs. 6 Satz 1 R2R isoliert
      zwar eine Rechtfertigung (`some .ja`), doch **Art. 5 Abs. 6 Satz 3 R2R** lässt das
      kategorische Verbot des Art. 11 Abs. 8 Batterien-VO unberührt → Gesamtergebnis `.nein`! -/
theorem bruecke2_r2r_geraetebatterie_asymmetrie_und_softwareverbot
    (d : DatumZahl) (hd : d ≥ stichtagArt11UndQRCode) :
    batterieReparaturKombiMitR2R .engNachArt1Abs3R2R d .geraeteBatterie false (some true)
      (some false) = (.nein, .durchEndnutzer) ∧
    softwareBehinderungVergleichBatterienVsR2R d .geraeteBatterie false (some true) (some true) =
      { batterienArt11Abs8 := .nein,
        r2rArt5Abs6Isoliert := none,
        gesamtergebnisNachArt5Abs6Satz3 := .nein } ∧
    softwareBehinderungVergleichBatterienVsR2R d .lvBatterie false (some true) (some true) =
      { batterienArt11Abs8 := .nein,
        r2rArt5Abs6Isoliert := some .ja,
        gesamtergebnisNachArt5Abs6Satz3 := .nein } := by
  simp only [batterieReparaturKombiMitR2R, zuR2RAnhangIIWare,
    EuLawLean.RechtAufReparatur.reparaturAnspruchArt5,
    pruefeEntfernbarkeitArt11,
    softwareBehinderungVergleichBatterienVsR2R,
    softwareAustauschErschwerungZulaessigArt11Abs8,
    EuLawLean.RechtAufReparatur.reparaturBehinderungZulaessig,
    stichtagArt11UndQRCode,
    ergebnisUnd, ergebnisNicht, vonOption]
  have hd' : 20270218 ≤ d := hd
  have h1 : ¬(d < 20260731) := Nat.not_lt.mpr (Nat.le_trans (by decide) hd')
  have h2 : ¬(d < 20270218) := Nat.not_lt.mpr hd'
  have h3 : 20260731 ≤ d := Nat.le_trans (by decide) hd'
  simp [hd', h1, h2, h3]

/-- **Live-Beweis Brücke #3 (GPSR-Auffangfunktion für harmonisierte Verbraucher-Batterien):**
    Da VO (EU) 2023/1542 über Art. 91 in Anhang I Nr. 21 VO (EU) 2019/1020 aufgenommen ist,
    verdrängt sie Kapitel III Abschnitt 1 GPSR (`.nein`), lässt jedoch Kapitel VI GPSR
    (Verbraucher-Rückrufabhilfen Art. 37 GPSR, da in der Batterien-VO nicht spezifisch geregelt)
    als Sicherheitsnetz eingreifen (`.ja`)! -/
theorem bruecke3_gpsr_auffangfunktion_rueckrufabhilfen :
    gpsrKapitelFuerVerbraucherBatterie .teleologischKapitelXIAnwendbar .kapitelIIIAbschnitt1
      (some true) (some false) = .nein ∧
    gpsrKapitelFuerVerbraucherBatterie .teleologischKapitelXIAnwendbar .kapitelVI
      (some true) (some false) = .ja ∧
    gpsrKapitelFuerVerbraucherBatterie .strengerWortlaut .kapitelXI
      (some true) (some false) = .nein ∧
    gpsrKapitelFuerVerbraucherBatterie .teleologischKapitelXIAnwendbar .kapitelXI
      (some true) (some false) = .ja := by
  decide

/-- **Live-Beweis Brücke #4 (CRA × Batterien-VO BMS-Spaltung):**
    Ein vernetztes BMS in einem Pkw der Klasse M1 (VO (EU) 2019/2144) ist vom CRA ausgenommen
    (`.nein`), während das vernetzte BMS einer E-Bike-LV-Batterie oder eines stationären BESS in
    den CRA fällt (`.ja`) — und ab `11. 9. 2026` bereits der CRA-Meldepflicht nach Art. 14 CRA
    unterliegt! -/
theorem bruecke4_cra_bms_ev_ausgenommen_lv_und_bess_erfasst :
    bmsImCraAnwendungsbereich .elektrofahrzeugBatterie true (some true) = .nein ∧
    bmsImCraAnwendungsbereich .lvBatterie false (some true) = .ja ∧
    bmsImCraAnwendungsbereich .industrieBatterie false (some true) = .ja ∧
    EuLawLean.CRA.giltAmStichtag .strengerWortlautArt71 .meldepflichtArt14 20260911 = true := by
  decide

/-- **Live-Beweis Brücke #5 (Verbandsklagen-RL — Anhang-I-Status der akzessorischen Nachbarakte):**
    Beweist formal die zeitliche Anhang-I-Listung von GPSR (`Nr. 8`), DSA (`Nr. 68`), R2R
    (`Nr. 70`) am `18. 2. 2027` sowie CRA (`Nr. 72`) ab `11. 12. 2027`. Das Fehlen der
    Batterien-VO (EU) 2023/1542 selbst in Anhang I der RL (EU) 2020/1828 ist nicht Gegenstand
    dieses Theorems, sondern als Textbeleg (`B2`) über `sources/extracts/02020L1828-20260802.txt`
    verifiziert. -/
theorem bruecke5_verbandsklagen_nachbarakte_stichtag_20270218 :
    verbandsklageAkzessorischUeberNachbarakt 20270218 .gpsr_2023_988 = .direktInAnhangI 8 ∧
    verbandsklageAkzessorischUeberNachbarakt 20270218 .dsa_2022_2065 = .direktInAnhangI 68 ∧
    verbandsklageAkzessorischUeberNachbarakt 20270218 .rechtAufReparatur_2024_1799 =
      .direktInAnhangI 70 ∧
    verbandsklageAkzessorischUeberNachbarakt 20270218 .cra_2024_2847 = .nichtInAnhangI ∧
    verbandsklageAkzessorischUeberNachbarakt 20271211 .cra_2024_2847 = .direktInAnhangI 72 := by
  decide

/-- **Art. 84 Abs. 1–2 (Divergenz bei isoliertem Art.-52-Verstoß & Ultima-ratio-Abstufung):** -/
theorem art84_art52_lesarten_und_schwere_nichtkonformitaet :
    bewerteMassnahmeArt84 .strengerWortlautOhneArt52Direkt true true (some true) (some true) =
      .keineBefugnis ∧
    bewerteMassnahmeArt84 .ueberArt48Abs1MittelbarErfasst true true (some true) (some false) =
      .beschraenkungOderUntersagungAbs2 ∧
    bewerteMassnahmeArt84 .ueberArt48Abs1MittelbarErfasst true true (some true) (some true) =
      .rueckrufOderRuecknahmeAbs2 := by
  decide

end EuLawLean.Batterien
