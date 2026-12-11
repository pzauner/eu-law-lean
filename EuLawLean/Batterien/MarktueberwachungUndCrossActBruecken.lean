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
    mit zweistufiger Aktivierung nach Erlass der delegierten Rechtsakte zu Art. 7–10);
  - Vollständige gestaffelte Stichtags-Zeitleiste von `18. 2. 2024` (`20240218`) bis `18. 8. 2036`
    (`20360818`), einschließlich der **18-Monats-Sanktionslücke** zwischen Art. 96 Abs. 2
    (`18. 2. 2024`) und Art. 93 (`18. 8. 2025`) sowie der eintägigen Übergangsüberlappung am
    `18. 2. 2027` zwischen Art. 95 Buchst. a („bis zum 18. Februar 2027“) und Art. 96 Abs. 2
    Buchst. a („ab dem 18. Februar 2027“).
* **Fünf Live-Cross-Act-Brücken** (echte Funktionsaufrufe gegen bereits im Repo vorhandene Module):
  1. **`EuLawLean.DSA` (VO (EU) 2022/2065 — Art. 62 Abs. 6 Batterien-VO × Art. 29 Abs. 1 DSA):**
     Live-Aufruf von `DSA.abschnitt4Ausgenommen`: Online-Marktplätze, die Kleinst- oder
     Kleinunternehmen (bzw. in der 12-Monats-Übergangsfrist nach Statusverlust) und keine VLOP sind,
     sind vollständig von der EPR-Prüf- und Selbstzertifizierungspflicht des Art. 62 Abs. 6
     Batterien-VO befreit!
  2. **`EuLawLean.RechtAufReparatur` (RL (EU) 2024/1799 — Art. 11 Batterien-VO × Anhang II Nr. 10 & Art. 5 R2R):**
     Live-Aufruf von `RechtAufReparatur.reparaturAnspruchArt5` und
     `RechtAufReparatur.reparaturBehinderungZulaessig`: Beweist drei strukturelle Asymmetrien:
     (a) **Kategorie-Asymmetrie** — Anhang II Nr. 10 R2R gewährt den direkten Reparaturanspruch
     gegen den Hersteller nur für **LV-Batterien**, nicht für sonstige Gerätebatterie-Produkte;
     (b) **202-Tage-Stichtagsbruch (`31. 7. 2026` bis `17. 2. 2027`)** — Art. 5 R2R gilt ab
     `31. 7. 2026`, während Art. 11 Batterien-VO (der die Reparierbarkeitsanforderungen erst schafft!)
     erst ab `18. 2. 2027` gilt;
     (c) **Software-Behinderung** — Art. 11 Abs. 8 Batterien-VO verbietet Software-Erschwernisse
     kategorisch (ohne Rechtfertigungsklausel), während Art. 5 Abs. 6 Satz 1 R2R legitime und
     objektive Faktoren zulässt.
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
     Live-Aufruf von `Verbandsklagen.anhangIStatusFormalisiert`: Während GPSR (`Nr. 8`), DSA
     (`Nr. 68`), R2R (`Nr. 70`), Warenkauf (`Nr. 66`) und CRA (`Nr. 72`) in Anhang I der
     Verbandsklagen-RL stehen, ist **VO (EU) 2023/1542** dort **nicht** gelistet — kollektiver
     Verbraucherrechtsschutz greift bei Batterieverstößen nur mittelbar über akzessorische
     Anhang-I-Rechtsakte!

Nicht modelliert:
* Stoffbeschränkungsverfahren bei der ECHA im Detail (Art. 86–88), Ausschussverfahren nach
  VO (EU) Nr. 182/2011 (Art. 90) sowie mitgliedstaatliche Bußgeldkataloge nach Art. 93.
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

/-- Prüfung der umweltorientierten Beschaffungspflicht nach Art. 85 Abs. 1–2. -/
def pruefeGrueneVergabeArt85
    (imAnwendungsbereichRL2014_24Oder25 : Bool)
    (produktInArt7Bis10 : Bool)
    (datum : DatumZahl)
    (ersterDelAktPlus12Monate : Option DatumZahl) : VergabePflichtArt85 :=
  if !imAnwendungsbereichRL2014_24Oder25 || datum < stichtagAllgemeineGeltung then
    .nichtErfasst
  else if !produktInArt7Bis10 then
    .allgemeineLebenszyklusBeruecksichtigungAbs1
  else
    match ersterDelAktPlus12Monate with
    | none => .allgemeineLebenszyklusBeruecksichtigungAbs1
    | some dZwingend =>
        if datum ≥ dZwingend then .zwingendeZuschlagskriterienDelegierterAktAbs2
        else .allgemeineLebenszyklusBeruecksichtigungAbs1

/-! ## 3. Gestaffelte Stichtags-Zeitleiste (2024–2036), Sanktionslücke & RL 2006/66/EG (Art. 93–96) -/

/-- Regelungsbereiche der Batterien-VO für die gestaffelte Zeitleiste (`20240218`–`20360818`). -/
inductive RegelungsbereichBatterienVO where
  | allgemeineGeltungArt96Abs2
  | kapitelVIUndArt17UndArt14UndArt10Abs1
  | evCo2ErklaerungArt7Abs1a
  | kapitelVIIIEprUndSanktionenArt93
  | kennzeichnungAllgemeinArt13Abs1Bis3
  | delVO2026_1770Art11Abs2Neufassung
  | art11EntfernbarkeitUndArt77BatteriepassUndQRCode
  | kapitelVIISorgfaltVerschobenVO2025_1561
  | rezyklatDokuArt8Abs1UndZinkLuftEnde
  | rezyklatMindestquotenStufe1Art8Abs2
  | rezyklatMindestquotenStufe2Art8Abs3
deriving DecidableEq, Repr

/-- Gesetzlicher Geltungsbeginn des jeweiligen Regelungsbereichs (JJJJMMTT). -/
def geltungsbeginnBereich : RegelungsbereichBatterienVO → DatumZahl
  | .allgemeineGeltungArt96Abs2 => stichtagAllgemeineGeltung
  | .kapitelVIUndArt17UndArt14UndArt10Abs1 => stichtagKapitelVIUndKonformitaet
  | .evCo2ErklaerungArt7Abs1a => stichtagEVCo2Erklaerung
  | .kapitelVIIIEprUndSanktionenArt93 => stichtagKapitelVIIIUndOriginalSorgfalt
  | .kennzeichnungAllgemeinArt13Abs1Bis3 => stichtagAllgemeineKennzeichnung
  | .delVO2026_1770Art11Abs2Neufassung => stichtagDelVO2026_1770Inkrafttreten
  | .art11EntfernbarkeitUndArt77BatteriepassUndQRCode => stichtagArt11UndQRCode
  | .kapitelVIISorgfaltVerschobenVO2025_1561 => stichtagSorgfaltVerschoben
  | .rezyklatDokuArt8Abs1UndZinkLuftEnde => stichtagRezyklatDokuUndZinkLuftEnde
  | .rezyklatMindestquotenStufe1Art8Abs2 => stichtagRezyklatStufe1
  | .rezyklatMindestquotenStufe2Art8Abs3 => stichtagRezyklatStufe2

/-- Ist ein Regelungsbereich am Kalenderdatum `datum` (Mindeststichtag) aktiv? -/
def bereichAktivAmDatum (b : RegelungsbereichBatterienVO) (datum : DatumZahl) : Bool :=
  datum ≥ geltungsbeginnBereich b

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

/-- **Live-Brücke #2a (Art. 11 Batterien-VO × Art. 5 & Anhang II Nr. 10 RL (EU) 2024/1799):**
    Prüft kombiniert, ob für ein Verbraucherprodukt außerhalb der Verkäufergewährleistung
    (a) der direkte Hersteller-Reparaturanspruch nach Art. 5 R2R
    (`EuLawLean.RechtAufReparatur.reparaturAnspruchArt5`) und
    (b) die materielle Art.-11-Entfernbarkeits- und Ersatzteilpflicht der Batterien-VO
    am `datum` greifen. -/
def batterieReparaturKombiMitR2R
    (datum : DatumZahl)
    (kat : BatterieKategorie)
    (istMobiltelefonOderTablet : Bool)
    (r2rUmgesetzt : Option Bool)
    (imUmfangAnhangII : Bool := true) : Ergebnis × EntfernbarkeitsPflichtArt11 :=
  let r2rAnspruch :=
    EuLawLean.RechtAufReparatur.reparaturAnspruchArt5
      datum r2rUmgesetzt true (some true)
      (zuR2RAnhangIIWare kat istMobiltelefonOderTablet) imUmfangAnhangII false
  let batArt11 :=
    pruefeEntfernbarkeitArt11
      { datum := datum, kategorie := kat, inProduktEingebaut := true }
  (r2rAnspruch, batArt11)

/-- **Live-Brücke #2b (Software-Behinderung: Art. 11 Abs. 8 Batterien-VO vs. Art. 5 Abs. 6 R2R):**
    Vergleicht die Zulässigkeit einer durch „legitime und objektive Faktoren“ (z. B. IP-Schutz)
    gerechtfertigten Software-Erschwernis beim Batterieaustausch ab `18. 2. 2027`:
    * Nach `RechtAufReparatur.reparaturBehinderungZulaessig (some true)` ist sie unter R2R Art. 5
      Abs. 6 Satz 1 ausnahmsweise zulässig (`.ja`),
    * nach `softwareAustauschErschwerungZulaessigArt11Abs8` der Batterien-VO (lex specialis nach
      Art. 5 Abs. 6 Satz 3 R2R!) hingegen **kategorisch unzulässig (`.nein`)**! -/
def softwareBehinderungVergleichBatterienVsR2R
    (datum : DatumZahl)
    (kat : BatterieKategorie)
    (erschwertAustausch : Option Bool)
    (legitimerObjektiverFaktorR2R : Option Bool) : Ergebnis × Ergebnis :=
  (softwareAustauschErschwerungZulaessigArt11Abs8 datum kat erschwertAustausch,
   EuLawLean.RechtAufReparatur.reparaturBehinderungZulaessig legitimerObjektiverFaktorR2R)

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

/-- **Live-Brücke #5 (Verbandsklagen-RL (EU) 2020/1828 — fehlende Anhang-I-Listung der
    Batterien-VO vs. gelistete Nachbarrechtsakte):**
    Die Batterien-VO (EU) 2023/1542 ist weder unmittelbar noch über Art. 95 (RL 2006/66/EG stand
    ebenfalls nicht in Anhang I!) in Anhang I der RL (EU) 2020/1828 aufgeführt.
    Über `EuLawLean.Verbandsklagen.anhangIStatusFormalisiert` wird live geprüft, ob bei einem
    batteriebezogenen Verbraucherverstoß ein **akzessorischer** Anhang-I-Rechtsakt (R2R für
    LV-Batterien ab `31. 7. 2026`, GPSR für Sicherheitsrisiken ab `13. 12. 2024`, DSA für
    Online-Marktplätze ab `17. 2. 2024`, Warenkauf-RL oder CRA ab `11. 12. 2027`) die
    Verbandsklage eröffnet. -/
def verbandsklageAkzessorischUeberNachbarakt
    (stichtag : DatumZahl)
    (nachbarakt : EuLawLean.Verbandsklagen.FormalisierterRechtsakt) :
    EuLawLean.Verbandsklagen.AnhangIStatus :=
  EuLawLean.Verbandsklagen.anhangIStatusFormalisiert stichtag nachbarakt

/-! ## 5. Theoreme, Systembrüche und Live-Cross-Act-Beweise -/

/-- **18-Monats-Sanktionslücke (Art. 96 Abs. 2 vs. Art. 93):**
    Für jedes Datum `d` zwischen allgemeinem Geltungsbeginn (`18. 2. 2024`) und dem Tag vor Ablauf
    der Sanktions-Umsetzungsfrist (`17. 8. 2025`) gelten bereits die materiellen Pflichten der
    Batterien-VO (Art. 6 ff., ab `18. 8. 2024` auch Art. 10 Abs. 1, Art. 12, Art. 14, Art. 17 und
    Kapitel VI), ohne dass die Mitgliedstaaten unionsrechtlich bereits Sanktionen nach Art. 93
    erlassen haben mussten! -/
theorem sanktionsluecke_18_monate_art93_vs_art96
    (d : DatumZahl)
    (hLo : d ≥ stichtagAllgemeineGeltung)
    (hHi : d < stichtagKapitelVIIIUndOriginalSorgfalt) :
    bereichAktivAmDatum .allgemeineGeltungArt96Abs2 d = true ∧
    bereichAktivAmDatum .kapitelVIIIEprUndSanktionenArt93 d = false := by
  simp only [bereichAktivAmDatum, geltungsbeginnBereich,
    stichtagAllgemeineGeltung, stichtagKapitelVIIIUndOriginalSorgfalt]
  have hLo' : 20240218 ≤ d := hLo
  have hHi' : ¬(20250818 ≤ d) := Nat.not_le.mpr hHi
  simp [hLo', hHi']

/-- **Eintägige Übergangsüberlappung am `18. Februar 2027` (Art. 95 Buchst. a vs. Art. 96 Abs. 2
    Buchst. a):** Am Stichtag `20270218` gelten wörtlich sowohl Art. 11 der Alt-Richtlinie
    2006/66/EG („bis zum 18. Februar 2027“) als auch Art. 11 der Batterien-VO („ab dem 18. Februar
    2027“). -/
theorem uebergangsueberlappung_20270218_art11 :
    rl2006_66_art11NochInKraft 20270218 = true ∧
    bereichAktivAmDatum .art11EntfernbarkeitUndArt77BatteriepassUndQRCode 20270218 = true ∧
    rl2006_66_art11NochInKraft 20270219 = false := by
  decide

/-- **Live-Beweis Brücke #1 (DSA-KMU-Loophole in Art. 62 Abs. 6 Batterien-VO):**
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

/-- **Live-Beweis Brücke #2a (R2R × Batterien-VO — 202-Tage-Stichtagsbruch für LV-Batterien):**
    Für jedes Datum `d` zwischen `31. 7. 2026` (Geltungsbeginn RL (EU) 2024/1799) und `17. 2. 2027`
    bejaht `RechtAufReparatur.reparaturAnspruchArt5` bei umgesetzter Richtlinie bereits den
    Reparaturanspruch für LV-Batterie-Waren (Anhang II Nr. 10 → VO (EU) 2023/1542), obwohl Art. 11
    der Batterien-VO erst am `18. 2. 2027` in Anwendung tritt! -/
theorem bruecke2_r2r_lv_stichtagsbruch_20260731_bis_20270217
    (d : DatumZahl) (hLo : d ≥ 20260731) (hHi : d < stichtagArt11UndQRCode) :
    batterieReparaturKombiMitR2R d .lvBatterie false (some true) = (.ja, .nichtAnwendbar) := by
  simp only [batterieReparaturKombiMitR2R, zuR2RAnhangIIWare,
    EuLawLean.RechtAufReparatur.reparaturAnspruchArt5,
    pruefeEntfernbarkeitArt11, stichtagArt11UndQRCode]
  have h1 : ¬(d < 20260731) := Nat.not_lt.mpr hLo
  have h2 : d < 20270218 := hHi
  simp [h1, h2]

/-- **Live-Beweis Brücke #2b (R2R × Batterien-VO — Kategorie-Asymmetrie bei Gerätebatterien &
    strengeres Software-Verbot in Art. 11 Abs. 8):**
    Ab dem `18. 2. 2027` verpflichtet Art. 11 Abs. 1 Batterien-VO bei einem akkubetriebenen
    Alltagsgerät (kein Smartphone/Tablet, z. B. Akkuschrauber) zur Endnutzer-Entfernbarkeit,
    während R2R Anhang II keinen Hersteller-Reparaturanspruch gewährt (`.nein`); zugleich verbietet
    Art. 11 Abs. 8 Batterien-VO eine Software-Erschwernis kategorisch (`.nein`), selbst wenn ein
    nach Art. 5 Abs. 6 Satz 1 R2R zulässiger „legitimer und objektiver Faktor“ (`.ja`) vorläge! -/
theorem bruecke2_r2r_geraetebatterie_asymmetrie_und_softwareverbot
    (d : DatumZahl) (hd : d ≥ stichtagArt11UndQRCode) :
    batterieReparaturKombiMitR2R d .geraeteBatterie false (some true) = (.nein, .durchEndnutzer) ∧
    softwareBehinderungVergleichBatterienVsR2R d .geraeteBatterie (some true) (some true) =
      (.nein, .ja) := by
  simp only [batterieReparaturKombiMitR2R, zuR2RAnhangIIWare,
    EuLawLean.RechtAufReparatur.reparaturAnspruchArt5,
    pruefeEntfernbarkeitArt11, softwareBehinderungVergleichBatterienVsR2R,
    softwareAustauschErschwerungZulaessigArt11Abs8,
    EuLawLean.RechtAufReparatur.reparaturBehinderungZulaessig,
    stichtagArt11UndQRCode, ergebnisNicht, vonOption]
  have hd' : 20270218 ≤ d := hd
  have h1 : ¬(d < 20260731) := Nat.not_lt.mpr (Nat.le_trans (by decide) hd')
  have h2 : ¬(d < 20270218) := Nat.not_lt.mpr hd'
  simp [h1, h2]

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

/-- **Live-Beweis Brücke #5 (Verbandsklagen-RL — kollektive Durchsetzung nur mittelbar über
    Anhang-I-Nachbarakte):** Am `18. 2. 2027` (Geltungsbeginn Art. 11 Batterien-VO) sind GPSR
    (`Nr. 8`), DSA (`Nr. 68`) und R2R (`Nr. 70` — für LV-Batterien!) unmittelbar in Anhang I der
    RL (EU) 2020/1828 gelistet, während der CRA erst ab `11. 12. 2027` (`Nr. 72`) eintritt und die
    Batterien-VO selbst fehlt. -/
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
