import EuLawLean.AMLR.WirtschaftlicheEigentuemerBargeldUndMeldung
import EuLawLean.Geldtransfer.DatenschutzSanktionenUndBruecken
import EuLawLean.MiCA.GeltungUndTokenKategorien
import EuLawLean.MiCA.CaspMarktmissbrauchUndDora
import EuLawLean.Zahlungskonten.KontowechselUndBasiskonto
import EuLawLean.SEPA.EchtzeitueberweisungenUndVoP
import EuLawLean.PSD2.GeltungUndZugang
import EuLawLean.DSGVO.Betroffenenrechte
import EuLawLean.DSGVO.HaftungUndBussgeld
import EuLawLean.Hinweisgeber.MeldekanaeleUndFristen

/-!
# EU-Geldwäscheverordnung (AMLR): Übergangsrecht (Art. 89–90, Anhang VI) und sechs Live-Finanzrechts-, Datenschutz- und Hinweisgeberbrücken (VO (EU) 2024/1624)

Rechtsakt: Verordnung (EU) 2024/1624 (AMLR), Amtsblattfassung ABl. L, 2024/1624, 19.6.2024
(`32024R1624`, DE/EN/FR ohne Berichtigung), mit sechs echten Live-Cross-Act-Brücken zu:
1. `EuLawLean.Geldtransfer` (TFR II, `02023R1113-20230609`),
2. `EuLawLean.MiCA` (`02023R1114-20240109`),
3. `EuLawLean.Zahlungskonten` (PAD, `32014L0092`),
4. `EuLawLean.SEPA` (`02012R0260-20240408`) & `EuLawLean.PSD2` (`02015L2366-20250117`),
5. `EuLawLean.DSGVO` (`02016R0679-20160504`),
6. `EuLawLean.Hinweisgeber` (RL (EU) 2019/1937, `02019L1937-20241230`) i. V. m. Art. 14 AMLR und Art. 60 AMLD6.

Zentrale Übergangs- und Cross-Act-Befunde in diesem Modul:
* **Zeitlicher Systembruch Art. 80 Abs. 3 Satz 2 vs. Art. 90 UAbs. 2:**
  Art. 90 UAbs. 2 ordnet ohne Vorab-Geltungsklausel an, dass die gesamte Verordnung erst ab dem
  **`10. Juli 2027`** gilt (Fußballvermittler und Profifußballvereine ab **`10. Juli 2029`**).
  Dennoch erlegt Art. 80 Abs. 3 Satz 2 den Mitgliedstaaten bereits bis zum **`10. Oktober 2024`**
  (zwei Jahre und neun Monate vor dem Geltungsbeginn!) eine Mitteilungspflicht für bestehende
  niedrigere Bargeldobergrenzen auf; vorbereitende AMLA-RTS-Mandate (Art. 19 Abs. 9, Art. 20 Abs. 3,
  Art. 28, Art. 69 Abs. 3) knüpfen an das Inkrafttreten an und liefen zum **`10. Juli 2026`** ab.
* **Brücke 1 — AMLR × TFR II (Exakter 1-Cent-Schwellenbruch an `1.000,00 EUR` & Stichtagsgating):**
  1. Am **`10. Juli 2027`** ersetzt die AMLR die CDD-, BO- und Bargeldregeln der AMLD4
     (RL (EU) 2015/849) über Art. 89 & Anhang VI AMLR; Anhang VI springt jedoch von
     `Artikel 19 → Artikel 36` direkt zu `Artikel 20` und lässt die durch Art. 38 TFR II
     eingefügten `Art. 18 Abs. 5–6, 19a und 19b AMLD4` ohne Tabellenzeile (sachlich fortgeführt
     durch Art. 37 und Art. 40 AMLR).
  2. Zeitliche Stichtage werden strikt getrennt gegatet (`30. 12. 2024` TFR II vs. `10. 7. 2027` AMLR).
  3. Für gelegentliche Kryptowertetransfers mit einer selbst gehosteten Adresse ab `10. 7. 2027`
     entsteht ein dreistufiges Regime mit exaktem **Cent-Schwellenbruch bei `1.000,00 EUR`**:
     - `999,99 EUR` (`99_999` Cent): TFR II Travel Rule gilt ab `0 EUR`, AMLR Art. 19 Abs. 3 Buchst. b
       verlangt mind. Kunden-ID (Art. 20 Abs. 1 Buchst. a), AMLR Art. 40 verlangt Self-Hosted-Risikominderung,
       TFR II Art. 14 Abs. 5 / 16 Abs. 2 verlangt noch keine Eigentumsprüfung (`.nein`).
     - **Exakt `1.000,00 EUR` (`100_000` Cent)**: AMLR Art. 19 Abs. 3 Buchst. a (`≥ 1.000 EUR`) löst
       bereits **volle CDD** aus, während TFR II Art. 14 Abs. 5 / 16 Abs. 2 (`> 1.000 EUR`) die
       Eigentums- und Kontrollprüfung der selbst gehosteten Adresse **noch nicht** auslöst (`.nein`)!
     - `1.000,01 EUR` (`100_001` Cent): Beide Pflichten greifen kumulativ (`.ja`).
* **Brücke 2 — AMLR × MiCA (Reine Krypto-Beratung ausgenommen & Kontoführungsverbot Art. 79):**
  Von den zehn MiCA-Kryptowerte-Dienstleistungen (`EuLawLean.MiCA.KryptoDienstleistung`) lösen
  neun die AMLR-Verpflichtetenstellung als CASP aus; die reine **Kryptowerte-Beratung**
  (Art. 3 Abs. 1 Nr. 16 Buchst. h MiCA; MiCA-Klassenbetrag `50.000 EUR`, nach Art. 67 Abs. 1 MiCA
  gilt der höhere Wert aus Klassenbetrag und einem Viertel der Fixkosten) ist nach Art. 2 Abs. 1
  Nr. 8–9 AMLR aus der CASP-Verpflichtetenstellung ausgenommen (andere Verpflichtetenkategorien
  bleiben unberührt). Ab dem `10. 7. 2027` verbietet Art. 79 Abs. 1 AMLR zudem das **Führen**
  anonymer Kryptowertekonten und von Konten mit Anonymisierungs- oder Verschleierungsfunktion
  (auch durch Privacy Coins nach Art. 2 Abs. 1 Nr. 25 AMLR); für die **Handelszulassung** ist
  gesondert Art. 76 Abs. 3 MiCA samt seiner Identifizierbarkeitsausnahme einschlägig.
* **Brücke 3 — AMLR × Zahlungskonten-RL / PAD (Art. 16 Abs. 4 PAD vs. Art. 21 Abs. 1 & 4 AMLR):**
  Echte CDD-Unmöglichkeit nach Art. 21 Abs. 1 AMLR zwingt zur Ablehnung des Basiskontos auch
  unter Art. 16 Abs. 4 PAD, während eine bloße Drittstaats-Sanktionslistung ohne individuelle
  Risikobewertung (EuGH C-81/24 *Jenec*) den Basiskontoanspruch gerade nicht ausschließt und
  Art. 21 Abs. 4 AMLR gemeinsame AMLA- und EBA-Leitlinien gegen De-Risking bis zum `10. 7. 2027`
  anordnet.
* **Brücke 4 — AMLR × SEPA-VO & PSD2:**
  Das tägliche Art.-215-Bestandskunden-Screening und das Verbot transaktionsbasierter
  Art.-215-Prüfungen nach Art. 5d SEPA-VO sind mit der AMLR-CDD-Sanktionsprüfung (Art. 20 Abs. 1
  Buchst. d) rechtlich vereinbar, da Art. 5d Abs. 2 UAbs. 2 SEPA-VO das AML-Unionsrecht unberührt
  lässt. Gegenüber PSD2 schließt Art. 2 Abs. 1 Nr. 6 Buchst. a AMLR reine AISP (Anhang I Nr. 8
  PSD2) aus dem Finanzinstitutsbegriff aus, während PISP (Anhang I Nr. 7 PSD2) erfasst sind und
  nach Art. 19 Abs. 6 Buchst. d AMLR den **Händler** als Kunden behandeln.
* **Brücke 5 — AMLR × DSGVO (Art. 77 Abs. 3 `5 + 5` Jahre, Art. 77 Abs. 4 Altverfahren & Art. 17 Abs. 3 Buchst. b & e):**
  Anders als Art. 26 Abs. 2 TFR II (generelle mitgliedstaatliche Verlängerung) erlaubt Art. 77
  Abs. 3 UAbs. 2 AMLR eine Verlängerung über `5` Jahre hinaus (bis max. `10` Jahre nach Abs. 3;
  daneben gewährt **Art. 77 Abs. 4** eine gesonderte `5 + 5`-Frist ab dem `10. 7. 2027` für an
  diesem Stichtag anhängige Gerichtsverfahren!) nur **von Fall zu Fall** auf Verlangen zuständiger
  Behörden. Die Brücke integriert unmittelbar sowohl Art. 77 Abs. 4 AMLR als auch **Art. 17 Abs. 3
  Buchst. b und e DSGVO** (Erforderlichkeit für Rechtsansprüche; bei ungeklärter Rechtsanspruchslage
  ehrlich `.offen`, bei `some true` oder aktivem Art. 77 Abs. 4 zwingend `.nein`). Eine anderweitige
  DSGVO-Rechtsgrundlage sperrt Art. 17 Abs. 3 Buchst. b DSGVO nur bei tatsächlicher Rechtspflicht/
  öffentlicher Aufgabe UND Erforderlichkeit der Verarbeitung (nicht bei bloßer Einwilligung oder
  berechtigtem Interesse). Kommerzielle Weiterverarbeitung (Art. 76 Abs. 4 AMLR) verletzt Art. 5/6
  DSGVO und eröffnet Stufe 2 nach Art. 83 Abs. 5 Buchst. a DSGVO.
* **Brücke 6 — AMLR × Hinweisgeber-RL (`EuLawLean.Hinweisgeber`) & Art. 60 AMLD6:**
  Die AMLR steht in Anhang **Teil II** der RL (EU) 2019/1937 (`anhangStellung .amlr_2024_1624 = .teilII`).
  Nach dem bloßen Wortlaut des Art. 8 Abs. 4 RL (EU) 2019/1937 würde bereits bei `0` Arbeitnehmern
  eine interne Kanalpflicht greifen (`.ja`), doch **Art. 14 Abs. 3 AMLR** nimmt natürliche und
  juristische Personen, deren Tätigkeiten nur von einer natürlichen Person ausgeführt werden,
  ausdrücklich von der internen Kanalpflicht des Art. 14 Abs. 2 AMLR aus — was über Art. 3 Abs. 1
  RL (EU) 2019/1937 (Teil-II-Sektorvorrang) und die ErwG-50-Lesart wirksam wird. Ergänzend weist
  **Art. 60 Abs. 2 AMLD6** (RL (EU) 2024/1640, Inkrafttreten `9. 7. 2024` nach Art. 79,
  Umsetzungsfrist `10. 7. 2027` nach Art. 78 Abs. 1) den Aufsichtsbehörden ab dem `10. 7. 2027`
  die Zuständigkeit für den externen Meldekanal zu (vor dem Stichtag keine Unionspflicht).

Nicht modelliert:
* Institutionelle Aufsichtszuständigkeiten der AMLA nach VO (EU) 2024/1620 und nationale
  Aufsichtsstrukturen nach AMLD6 (RL (EU) 2024/1640) im Detail.
-/

namespace EuLawLean.AMLR

open EuLawLean

/-! ## Wörtliche Zitate (`32024R1624`) -/

def art14_hinweisgeber : Zitat := zitat "32024R1624" "Art. 14"
  "(1) Die Richtlinie (EU) 2019/1937 des Europäischen Parlaments und des Rates (41) gilt für die \
  Meldung von Verstößen gegen diese Verordnung, die Verordnung (EU) 2023/1113 und von Aufsehern \
  erlassene Verwaltungsakte sowie den Schutz von Personen, die solche Verstöße melden. (2) Die \
  Verpflichteten richten interne Meldekanäle ein, die die Anforderungen der Richtlinie (EU) \
  2019/1937 erfüllen. (3) Absatz 2 findet keine Anwendung, wenn es sich bei dem Verpflichteten um \
  eine natürliche oder juristische Person handelt, deren Tätigkeiten nur von einer natürlichen \
  Person ausgeführt werden."

def art19_6_d_pisp : Zitat := zitat "32024R1624" "Art. 19 Abs. 6"
  "d) in Bezug auf Zahlungsauslösedienste, die von Zahlungsauslösedienstleistern erbracht werden, \
  den Händler;"

def art89_amld4_beziehung : Zitat := zitat "32024R1624" "Art. 89"
  "Bezugnahmen auf die Richtlinie (EU) 2015/849 gelten als Bezugnahmen auf die vorliegende \
  Verordnung und auf die Richtlinie (EU) 2024/1640 und sind nach Maßgabe der \
  Entsprechungstabelle in Anhang VI der vorliegenden Verordnung zu lesen."

def anhangVI_sprung_art19_20 : Zitat := zitat "32024R1624" "Anhang VI"
  "Artikel 18a Absatz 5 — Artikel 29 Absatz 6 Artikel 19 — Artikel 36 Artikel 20 — Artikel 9 \
  Absatz 2, Artikel 20 Absatz 1 und Artikel 42 Absatz 1"

/-! ## 1. Übergangsrecht (Art. 89–90) & zeitlicher Systembruch (Art. 80 Abs. 3 vs. Art. 90) -/

/-- Mandatsstichtag für zentrale AMLA-RTS und -Leitlinien (Art. 19 Abs. 9, Art. 20 Abs. 3,
    Art. 69 Abs. 3): **10. Juli 2026** (ein Jahr vor allgemeinem Geltungsbeginn nach Art. 90). -/
def amlaErsteMandatsFristDatum : DatumZahl := 20260710

/-- Liegt ein in der AMLR vorgeschriebener Stichtag (z. B. `10. 10. 2024` in Art. 80 Abs. 3 Satz 2
    oder `10. 7. 2026` für AMLA-Mandate) bereits **vor** dem allgemeinen Geltungsbeginn der
    Verordnung nach Art. 90 UAbs. 2 (`10. 7. 2027`)? -/
def fristLiegtVorAllgemeinemGeltungsbeginnArt90 (fristDatum : DatumZahl) : Bool :=
  fristDatum < geltungsbeginnAllgemeinDatum

/-- **Theorem (Zeitlicher Systembruch Art. 80 Abs. 3 & AMLA-Mandate vs. Art. 90):**
    Obwohl Art. 90 UAbs. 2 keine Vorab-Geltungsklausel für einzelne Artikel enthält, liegen sowohl
    die mitgliedstaatliche Mitteilungspflicht für bestehende nationale Bargeldobergrenzen
    (`10. 10. 2024`, Art. 80 Abs. 3 Satz 2) als auch die ersten AMLA-RTS-Fristen (`10. 7. 2026`)
    nach dem Inkrafttreten (`9. 7. 2024`), aber strikt **vor** dem allgemeinen Geltungsbeginn
    (`10. 7. 2027`). -/
theorem art90_zeitlicher_systembruch_art80_abs3_vor_geltungsbeginn :
    inkrafttretenAmlrDatum < mitteilungsfristAltObergrenzenArt80Abs3Datum ∧
    fristLiegtVorAllgemeinemGeltungsbeginnArt90 mitteilungsfristAltObergrenzenArt80Abs3Datum = true ∧
    fristLiegtVorAllgemeinemGeltungsbeginnArt90 amlaErsteMandatsFristDatum = true ∧
    fristLiegtVorAllgemeinemGeltungsbeginnArt90 geltungsbeginnAllgemeinDatum = false := by
  decide

/-! ## 2. Live-Brücke 1: AMLR × TFR II (`EuLawLean.Geldtransfer.*`) -/

/-- Vergleichendes Ergebnis der Live-Brücke zwischen AMLR (Art. 19 Abs. 3, Art. 37, Art. 40,
    Art. 89–90; ab `10. 7. 2027`) und TFR II (`EuLawLean.Geldtransfer`: Art. 14/16 Travel Rule ab
    `0 EUR`, Self-Hosted-Eigentumsprüfung streng `> 1.000,00 EUR` ab `30. 12. 2024`).
    Alle Pflichtfelder sind strikt nach dem jeweiligen Geltungsbeginn (`20241230` vs. `20270710`)
    gegatet, sodass vor einem Stichtag keine inaktive Pflicht als anwendbar erscheint. -/
structure VergleichAmlrVsTfrIIKrypto where
  amlrAktiv : Bool
  tfrIIAktiv : Bool
  tfrIIAmld4VerweisStatusArt19a : EuLawLean.Geldtransfer.Amld4VerweisStatus
  /-- Gilt die TFR-II-Travel-Rule am Stichtag `datum` tatsächlich (`false` vor `30. 12. 2024`)? -/
  tfrIITravelRuleAnwendbar : Bool
  /-- Anwendbarer AMLR-Sorgfaltsumfang nach Art. 19 Abs. 3 am Stichtag `datum`
      (`none`, solange AMLR vor `10. 7. 2027` noch nicht gilt). -/
  amlrSorgfaltsUmfangArt19Abs3 : Option SorgfaltsUmfangArt19
  /-- Gilt die TFR-II-Self-Hosted-Eigentumsprüfung (`> 1.000,00 EUR`, exakte Cent-Kante) am
      Stichtag `datum` (`.nein` vor `30. 12. 2024`)? -/
  tfrIISelfHostedEigentumsPruefung : Ergebnis
  /-- Anwendbare AMLR-Self-Hosted-Risikominderung nach Art. 40 am Stichtag `datum` (`none` vor
      `10. 7. 2027`). -/
  amlrSelfHostedRisikominderungArt40 : Option Ergebnis
  /-- Anwendbare AMLR-Drittlands-Korrespondenzprüfung nach Art. 37 am Stichtag `datum` (`none`
      vor `10. 7. 2027`). -/
  amlrDrittlandsKorrespondenzKonformArt37 : Option Bool
deriving DecidableEq, Repr

/-- **Cent-exakte Äquivalenz für die TFR-II-Schwelle `> 1.000,00 EUR`:**
    Durch Aufrundung auf volle Euro (`(betragCent + 99) / 100`) stimmt die strikte Euro-Prüfung
    `> 1000` in `EuLawLean.Geldtransfer` für jeden exakten Centbetrag `c : Cent` exakt mit
    `c > 100_000` (`≥ 1.000,01 EUR`) überein! -/
theorem tfrII_self_hosted_cent_kante_exakt (c : Nat) :
    ((c + 99) / 100 > EuLawLean.Geldtransfer.schwelleSelbstGehosteteAdresseEuro) ↔
    (c > 100_000) := by
  have hs : EuLawLean.Geldtransfer.schwelleSelbstGehosteteAdresseEuro = 1000 := rfl
  rw [hs]
  omega

/-- Wertet AMLR und TFR II live parallel für einen gelegentlichen Kryptowertetransfer eines
    Unions-CASP mit einer selbst gehosteten Adresse in **exakten Cent** (`betragCent : Cent`)
    und mit striktem Stichtags-Gating (`20241230` TFR II vs. `20270710` AMLR) aus. -/
def pruefeAmlrUndTfrIIKryptoTransfer (datum : DatumZahl) (betragCent : Cent)
    (art40Pruefung : SelbstGehosteteAdressePruefungArt40)
    (art37Pruefung : CaspKorrespondenzPruefungArt37) : VergleichAmlrVsTfrIIKrypto :=
  let amlrAkt := amlrZeitlichAnwendbarFuerAkteur .caspMitAmlrDienst datum
  let tfrAkt := EuLawLean.Geldtransfer.tfrIIZeitlichAnwendbar datum
  let betragEuroAufgerundet : Nat := (betragCent + 99) / 100
  let tfrGeltung : EuLawLean.Geldtransfer.KryptoGeltungsFall :=
    { mindestensEinCaspMitSitzInUnion := true
    , konstellation := .caspAnSelbstGehosteteAdresse
    , assetKategorie := .regulaererKryptowert
    , kartenEGeldAusnahmeFuerEmt := none }
  let tfrSelfHosted : EuLawLean.Geldtransfer.SelbstGehosteteAdresseFall :=
    { einzelbetragEuro := betragEuroAufgerundet
    , gesamtbetragVerbundeneEuro := betragEuroAufgerundet
    , anhaltspunkteVerbindung := some false
    , angabenEingeholtUndAufbewahrt := true
    , transferIndividuellIdentifizierbar := true
    , risikoanalyseUndMinderungErfuellt :=
        selbstGehosteteAdresseKonformArt40 art40Pruefung betragCent
    , eigentumOderKontrolleGeprueft := .offen }
  { amlrAktiv := amlrAkt
  , tfrIIAktiv := tfrAkt
  , tfrIIAmld4VerweisStatusArt19a :=
      EuLawLean.Geldtransfer.bestimmeAmld4VerweisStatus datum
        .eingefuegtDurchArt38TfrIIOhneTabellenzeile
  , tfrIITravelRuleAnwendbar :=
      tfrAkt && EuLawLean.Geldtransfer.kryptoTravelRuleGiltFuerBetrag tfrGeltung betragEuroAufgerundet
  , amlrSorgfaltsUmfangArt19Abs3 :=
      if amlrAkt then
        some (bestimmeSorgfaltsUmfangArt19
          { transaktionsArt := .kryptoTransaktionCasp
          , einzelbetragCent := betragCent
          , verbundeneGesamtCent := betragCent
          , verbunden := some false })
      else none
  , tfrIISelfHostedEigentumsPruefung :=
      if tfrAkt then
        EuLawLean.Geldtransfer.eigentumsPruefungPflichtSelfHosted
          .wortlautOhneVerknuepfung tfrSelfHosted
      else .nein
  , amlrSelfHostedRisikominderungArt40 :=
      if amlrAkt then some (selbstGehosteteAdresseKonformArt40 art40Pruefung betragCent)
      else none
  , amlrDrittlandsKorrespondenzKonformArt37 :=
      if amlrAkt then some (caspKorrespondenzKonformArt37 art37Pruefung)
      else none }

/-- **Live-Cross-Act-Theorem 1a (Synchronität `10. 7. 2027` & Anhang-VI-Tabellenlücke):**
    Der allgemeine Geltungsbeginn der AMLR entspricht exakt dem in `EuLawLean.Geldtransfer`
    hinterlegten AMLD4-Aufhebungsstichtag (`20270710`). Am `9. 7. 2027` steht Art. 19a AMLD4 noch
    in Kraft; ab `10. 7. 2027` springt Anhang VI AMLR direkt von Art. 19 auf Art. 20 und erzeugt
    die formale Umleitungs-Lücke (`umleitungOhneTabellenzeileLuecke`). -/
theorem amlr_vs_tfrII_stichtag_20270710_und_anhangVI_luecke :
    geltungsbeginnAllgemeinDatum = EuLawLean.Geldtransfer.amld4AufhebungUndAmlrGeltungDatum ∧
    EuLawLean.Geldtransfer.bestimmeAmld4VerweisStatus 20270709
      .eingefuegtDurchArt38TfrIIOhneTabellenzeile = .amld4NochInKraft ∧
    EuLawLean.Geldtransfer.bestimmeAmld4VerweisStatus 20270710
      .eingefuegtDurchArt38TfrIIOhneTabellenzeile = .umleitungOhneTabellenzeileLuecke ∧
    EuLawLean.Geldtransfer.bestimmeAmld4VerweisStatus 20270710
      .mitEntsprechungstabellenZeile = .umgeleitetUeberEntsprechungstabelle := by
  decide

/-- **Live-Cross-Act-Theorem 1b (Exakter Cent-Schwellenbruch `999,99 / 1.000,00 / 1.000,01 EUR`
    & Stichtagsgating `20241229` / `20241230` / `20270709` / `20270710`):**
    1. Vor `30. 12. 2024` (`20241229`): weder TFR II noch AMLR anwendbar (`false` / `none` / `.nein`).
    2. Am `9. 7. 2027` (`20270709`): TFR II aktiv (`true`), AMLR noch nicht anwendbar (`false` / `none`).
    3. Am `10. 7. 2027` (`20270710`), exakte Cent-Kanten:
       - `999,99 EUR` (`99_999` Cent): AMLR Mindest-ID (`some .mindestensIdentifizierungArt20Abs1a`),
         TFR II Eigentumsprüfung `.nein`.
       - **Exakt `1.000,00 EUR` (`100_000` Cent — 1-Cent-Schwellenbruch!):** AMLR volle CDD
         (`some .volleSorgfaltArt20Abs1`), TFR II Eigentumsprüfung noch `.nein`!
       - `1.000,01 EUR` (`100_001` Cent): AMLR volle CDD UND TFR II Eigentumsprüfung `.ja`! -/
theorem amlr_vs_tfrII_1000_euro_krypto_schwellenbruch :
    let okArt40 : SelbstGehosteteAdressePruefungArt40 :=
      { risikoErmitteltUndBewertet := true
      , interneStrategienUndKontrollenVorhanden := true
      , mindestensEineMassnahmeArt40Abs1Ergriffen := true
      , massnahmeRisikoangemessen := .ja }
    let okArt37 : CaspKorrespondenzPruefungArt37 :=
      { respondenzInDrittland := true
      , zulassungOderEintragungFestgestellt := true
      , geschaeftsartRufAufsichtBewertet := true
      , amlKontrollenBewertet := true
      , einverstaendnisFuehrungsebeneVorab := true
      , verantwortlichkeitenDokumentiert := true
      , durchlaufkontenVorhanden := false
      , durchlaufkontenCddVergewissert := false }
    let vorTfr := pruefeAmlrUndTfrIIKryptoTransfer 20241229 100_001 okArt40 okArt37
    let abTfr := pruefeAmlrUndTfrIIKryptoTransfer 20241230 100_001 okArt40 okArt37
    let vorAmlr := pruefeAmlrUndTfrIIKryptoTransfer 20270709 100_000 okArt40 okArt37
    let c99999 := pruefeAmlrUndTfrIIKryptoTransfer 20270710 99_999 okArt40 okArt37
    let c100000 := pruefeAmlrUndTfrIIKryptoTransfer 20270710 100_000 okArt40 okArt37
    let c100001 := pruefeAmlrUndTfrIIKryptoTransfer 20270710 100_001 okArt40 okArt37
    vorTfr.tfrIIAktiv = false ∧
    vorTfr.tfrIITravelRuleAnwendbar = false ∧
    vorTfr.tfrIISelfHostedEigentumsPruefung = .nein ∧
    vorTfr.amlrSorgfaltsUmfangArt19Abs3 = none ∧
    abTfr.tfrIIAktiv = true ∧
    abTfr.tfrIITravelRuleAnwendbar = true ∧
    abTfr.tfrIISelfHostedEigentumsPruefung = .ja ∧
    abTfr.amlrSorgfaltsUmfangArt19Abs3 = none ∧
    vorAmlr.tfrIIAktiv = true ∧
    vorAmlr.amlrAktiv = false ∧
    vorAmlr.amlrSorgfaltsUmfangArt19Abs3 = none ∧
    vorAmlr.amlrSelfHostedRisikominderungArt40 = none ∧
    c99999.tfrIITravelRuleAnwendbar = true ∧
    c99999.amlrSorgfaltsUmfangArt19Abs3 = some .mindestensIdentifizierungArt20Abs1a ∧
    c99999.tfrIISelfHostedEigentumsPruefung = .nein ∧
    c99999.amlrSelfHostedRisikominderungArt40 = some .ja ∧
    c100000.tfrIITravelRuleAnwendbar = true ∧
    c100000.amlrSorgfaltsUmfangArt19Abs3 = some .volleSorgfaltArt20Abs1 ∧
    c100000.tfrIISelfHostedEigentumsPruefung = .nein ∧
    c100001.amlrSorgfaltsUmfangArt19Abs3 = some .volleSorgfaltArt20Abs1 ∧
    c100001.tfrIISelfHostedEigentumsPruefung = .ja ∧
    c100001.amlrDrittlandsKorrespondenzKonformArt37 = some true := by
  decide

/-! ## 3. Live-Brücke 2: AMLR × MiCA (`EuLawLean.MiCA.*`) -/

/-- Bildet jede der 10 MiCA-Kryptowerte-Dienstleistungen (`EuLawLean.MiCA.KryptoDienstleistung`,
    Art. 3 Abs. 1 Nr. 16 Buchst. a–j MiCA) exakt auf Art. 2 Abs. 1 Nr. 8 AMLR ab:
    **Nur** die Beratung zu Kryptowerten (`.beratung`, Buchst. h) ist ausgenommen! -/
def istAmlrKryptoDienstleistungArt2Nr8 : EuLawLean.MiCA.KryptoDienstleistung → Bool
  | .beratung => false
  | _ => true

/-- Ordnet eine Liste von MiCA-Dienstleistungen der entsprechenden AMLR-Akteurskategorie zu
    (Art. 2 Abs. 1 Nr. 6 Buchst. i, Nr. 8–9, Art. 3 Nr. 2 AMLR). -/
def micaCaspZuAmlrAkteur (dienste : List EuLawLean.MiCA.KryptoDienstleistung) : AkteurKategorieArt3 :=
  if dienste.any istAmlrKryptoDienstleistungArt2Nr8 then .caspMitAmlrDienst
  else .caspNurBeratungArt2Nr8

/-- Vergleichendes Ergebnis der Live-Brücke zwischen AMLR (Art. 2 Nr. 8–9, Art. 3 Nr. 2, Art. 79,
    Art. 90) und MiCA (`EuLawLean.MiCA`: Titel V ab `30. 12. 2024`, Art. 59 & Art. 67 Mindestkapital). -/
structure VergleichAmlrVsMiCaCasp where
  micaTitelVAktiv : Bool
  micaMindestkapitalEuro : Nat
  amlrAktiv : Bool
  istAmlrVerpflichteter : Bool
  amlrArt79VerbotGreift : Bool
deriving DecidableEq, Repr

/-- Wertet MiCA und AMLR live parallel für einen MiCA-CASP mit gegebenen Dienstleistungen und
    Kontotyp (z. B. Verwahrung von Privacy Coins) aus. -/
def pruefeAmlrUndMiCaCasp (datum : DatumZahl)
    (dienste : List EuLawLean.MiCA.KryptoDienstleistung)
    (kontoTyp : KontoOderKryptoTypArt79) : VergleichAmlrVsMiCaCasp :=
  let akteur := micaCaspZuAmlrAkteur dienste
  let amlrAkt := amlrZeitlichAnwendbarFuerAkteur akteur datum
  let verpfl := istVerpflichteterArt3 akteur
  { micaTitelVAktiv := EuLawLean.MiCA.micaTitelZeitlichAnwendbar .titelV datum
  , micaMindestkapitalEuro := EuLawLean.MiCA.mindestkapitalFuerDienste dienste
  , amlrAktiv := amlrAkt
  , istAmlrVerpflichteter := verpfl
  , amlrArt79VerbotGreift :=
      amlrAkt && verpfl && kontoFuehrungVerbotenArt79Abs1 .enFrUndErwg160 true kontoTyp }

/-- **Live-Cross-Act-Theorem 2a (MiCA-Beratungs-Ausnahme in Art. 2 Abs. 1 Nr. 8–9 AMLR):**
    Von den `10` MiCA-Kryptowerte-Dienstleistungen fallen exakt `9` unter die AMLR. Ein reiner
    MiCA-Kryptoberater (`.beratung`, Art. 3 Abs. 1 Nr. 16 Buchst. h MiCA) unterliegt ab dem
    `30. 12. 2024` der MiCA-Zulassungspflicht (`50.000 EUR` fester MiCA-Klassenbetrag; nach Art. 67
    Abs. 1 MiCA gilt der höhere Betrag aus Klassenbetrag und einem Viertel der Fixkosten), ist
    aber nach Art. 2 Abs. 1 Nr. 8–9 AMLR als CASP **kein** AMLR-Verpflichteter (andere
    Verpflichtetenkategorien bleiben vorbehalten)! -/
theorem amlr_vs_mica_reine_beratung_ausgenommen :
    (EuLawLean.MiCA.KryptoDienstleistung.alle.filter istAmlrKryptoDienstleistungArt2Nr8).length = 9 ∧
    (pruefeAmlrUndMiCaCasp 20270710 [.beratung] .regulaeresIdentifiziertesKonto).micaTitelVAktiv = true ∧
    (pruefeAmlrUndMiCaCasp 20270710 [.beratung] .regulaeresIdentifiziertesKonto).micaMindestkapitalEuro = 50_000 ∧
    (pruefeAmlrUndMiCaCasp 20270710 [.beratung] .regulaeresIdentifiziertesKonto).istAmlrVerpflichteter = false ∧
    (pruefeAmlrUndMiCaCasp 20270710 [.verwahrungUndVerwaltung] .regulaeresIdentifiziertesKonto).istAmlrVerpflichteter = true := by
  decide

/-- **Live-Cross-Act-Theorem 2b (Art. 79 Abs. 1 AMLR Kontoführungsverbot ab `10. 7. 2027`):**
    Ein MiCA-zugelassener Verwahrer oder Handelsplattformbetreiber (`.verwahrungUndVerwaltung`,
    `.betriebHandelsplattform`) darf ab dem `10. 7. 2027` weder anonyme Kryptowertekonten noch
    Konten mit systematischen oder optionalen Privacy Coins **führen** — selbst wenn MiCA Titel V
    schon seit dem `30. 12. 2024` aktiv war (für die **Handelszulassung** auf einer Plattform ist
    gesondert Art. 76 Abs. 3 MiCA mit seiner Identifizierbarkeitsausnahme einschlägig). Selbst
    gehostete Geldbörsen ohne CASP-Kontrolle bleiben außerhalb des Art.-79-Verbots (ErwG 160). -/
theorem amlr_vs_mica_art79_privacy_coin_verbot_ab_20270710 :
    (pruefeAmlrUndMiCaCasp 20270709 [.verwahrungUndVerwaltung] (.kontoMitPrivacyCoin false)).amlrArt79VerbotGreift = false ∧
    (pruefeAmlrUndMiCaCasp 20270710 [.verwahrungUndVerwaltung] (.kontoMitPrivacyCoin false)).amlrArt79VerbotGreift = true ∧
    (pruefeAmlrUndMiCaCasp 20270710 [.betriebHandelsplattform] (.kontoMitPrivacyCoin true)).amlrArt79VerbotGreift = true ∧
    (pruefeAmlrUndMiCaCasp 20270710 [.betriebHandelsplattform] .anonymesKryptowertekonto).amlrArt79VerbotGreift = true ∧
    (pruefeAmlrUndMiCaCasp 20270710 [.verwahrungUndVerwaltung] .selbstGehosteteWalletOhneCaspKontrolle).amlrArt79VerbotGreift = false := by
  decide

/-! ## 4. Live-Brücke 3: AMLR × Zahlungskonten-RL / PAD (`EuLawLean.Zahlungskonten.*`) -/

/-- Vergleichendes Ergebnis der Live-Brücke zwischen Art. 21 Abs. 1 & Abs. 4 AMLR und
    Art. 16 Abs. 4 Zahlungskonten-RL (`EuLawLean.Zahlungskonten`). -/
structure VergleichAmlrVsPadBasiskonto where
  amlrRechtsfolgeArt21 : RechtsfolgeUnmoeglichkeitArt21
  padAblehnungZulaessigArt16 : Ergebnis
  padBasiskontoAnspruchArt16 : Ergebnis
deriving DecidableEq, Repr

/-- Wertet Art. 21 Abs. 1 AMLR und Art. 16 Abs. 4 PAD (`EuLawLean.Zahlungskonten.basiskontoAnspruchArt16`)
    live parallel für einen Verbraucher mit rechtmäßigem Unionsaufenthalt aus.
    * Ist die CDD nach Art. 20 Abs. 1 AMLR unmöglich (`cddErfuellt = false`), liegt ein
      AML-Verstoß i. S. d. Art. 16 Abs. 4 PAD vor → beide Normen gebieten zwingend Ablehnung.
    * Stützt sich die Bank demgegenüber ohne CDD-Unmöglichkeit **ausschließlich** auf eine
      Drittstaats-Sanktionsliste ohne Einzelbewertung (EuGH C-81/24 *Jenec*), besteht der
      Basiskontoanspruch nach Art. 16 PAD fort (`.ja`), flankiert durch die AMLA- und
      EBA-Leitlinien gegen De-Risking nach Art. 21 Abs. 4 AMLR (bis `10. 7. 2027`). -/
def pruefeAmlrArt21UndPadArt16 (cddErfuellt : Bool)
    (nurDrittstaatsSanktionslisteOhneEinzelbewertung : Bool) : VergleichAmlrVsPadBasiskonto :=
  let amlrFolge := pruefeUnmoeglichkeitCddArt21 cddErfuellt false false false (some false)
  let amlVerstoss : Option Bool :=
    match amlrFolge with
    | .absehenBeendenUndVerdachtsmeldungPruefen => some true
    | _ => some false
  let antrag : EuLawLean.Zahlungskonten.BasiskontoAntragArt16 :=
    { istVerbraucher := true
    , aufenthalt := .unionsbuergerMitAufenthaltsrecht
    , wohnsitzStaat := some .DE
    , kreditinstitutMS := .DE
    , msVerlangtEchtesInteresse := false
    , echtesInteresseNachgewiesen := some true
    , verstossGeldwaescheVorschriftenArt16Abs4 := amlVerstoss
    , nurDrittstaatsSanktionslisteOhneEinzelbewertung :=
        nurDrittstaatsSanktionslisteOhneEinzelbewertung
    , msErlaubtZweitkontoAblehnungArt16Abs5 := false
    , bereitsGleichwertigesKontoImSelbenMS := false
    , bestehendesKontoWirdGeschlossenErklaert := false
    , nationalerAblehnungsgrundArt16Abs6 := some false }
  { amlrRechtsfolgeArt21 := amlrFolge
  , padAblehnungZulaessigArt16 := EuLawLean.Zahlungskonten.basiskontoAblehnungZulaessigArt16 antrag
  , padBasiskontoAnspruchArt16 := EuLawLean.Zahlungskonten.basiskontoAnspruchArt16 antrag }

/-- **Live-Cross-Act-Theorem 3 (Art. 21 Abs. 1 & 4 AMLR vs. Art. 16 Abs. 4 PAD & EuGH *Jenec*):**
    1. Bei echter CDD-Unmöglichkeit (`cddErfuellt = false`) greifen Art. 21 Abs. 1 AMLR und
       Art. 16 Abs. 4 PAD gleichlaufend: zwingende Ablehnung, kein Basiskontoanspruch (`.nein`).
    2. Bei erfüllter CDD (`cddErfuellt = true`) besteht der Basiskontoanspruch auch dann fort
       (`.ja`), wenn der Verbraucher allein auf einer Drittstaats-Sanktionsliste ohne
       Einzelbewertung steht (*Jenec*). -/
theorem amlr_art21_vs_pad_art16_basiskonto_und_derisking :
    (pruefeAmlrArt21UndPadArt16 false false).amlrRechtsfolgeArt21 =
      .absehenBeendenUndVerdachtsmeldungPruefen ∧
    (pruefeAmlrArt21UndPadArt16 false false).padAblehnungZulaessigArt16 = .ja ∧
    (pruefeAmlrArt21UndPadArt16 false false).padBasiskontoAnspruchArt16 = .nein ∧
    (pruefeAmlrArt21UndPadArt16 true true).amlrRechtsfolgeArt21 = .cddErfuelltKeinAbbruch ∧
    (pruefeAmlrArt21UndPadArt16 true true).padAblehnungZulaessigArt16 = .nein ∧
    (pruefeAmlrArt21UndPadArt16 true true).padBasiskontoAnspruchArt16 = .ja := by
  decide

/-! ## 5. Live-Brücke 4: AMLR × SEPA-VO (`EuLawLean.SEPA.*`) & PSD2 (`EuLawLean.PSD2.*`) -/

/-- Vergleichendes Ergebnis der Live-Brücke zwischen Art. 5d SEPA-VO (tägliches
    Art.-215-Bestandskunden-Screening + Verbot transaktionsbasierter Art.-215-Prüfung) und
    AMLR (Art. 20 Abs. 1 Buchst. d gezielte finanzielle Sanktionen). -/
structure VergleichAmlrVsSepaArt5d where
  sepaBestandskundenScreeningKonform : Ergebnis
  sepaTransaktionsVerbotFuerArt215 : Bool
  sepaTransaktionsVerbotFuerAmlCft : Bool
  amlrAktiv : Bool
deriving DecidableEq, Repr

/-- Wertet Art. 5d SEPA-VO (`EuLawLean.SEPA`) und AMLR live parallel aus. -/
def pruefeAmlrUndSepaArt5d (datum : DatumZahl) (screeningsProTag : Nat)
    (unverzueglichNachListenAenderung : Option Bool) : VergleichAmlrVsSepaArt5d :=
  { sepaBestandskundenScreeningKonform :=
      EuLawLean.SEPA.bestandskundenScreeningKonformArt5dAbs1 true datum screeningsProTag
        unverzueglichNachListenAenderung
  , sepaTransaktionsVerbotFuerArt215 :=
      EuLawLean.SEPA.transaktionsScreeningVerbotenArt5dAbs2
        .verbotGemaessBerichtigung2025 datum .gezielteFinanzielleArt215AEUV
  , sepaTransaktionsVerbotFuerAmlCft :=
      EuLawLean.SEPA.transaktionsScreeningVerbotenArt5dAbs2
        .verbotGemaessBerichtigung2025 datum .amlCftUnionsrecht
  , amlrAktiv := amlrZeitlichAnwendbarFuerAkteur .kreditinstitut datum }

/-- Bildet eine PSD2-Zahlungsdienstleister-Kategorie (`EuLawLean.PSD2.ZahlungsdienstleisterKategorie`)
    auf die AMLR-Verpflichtetenstellung nach Art. 2 Abs. 1 Nr. 6 Buchst. a und Art. 3 Nr. 1–2 ab:
    Der reine Kontoinformationsdienstleister (`kontoinformationsdienstleisterArt33`, Anhang I
    Nr. 8 PSD2) ist PSD2-ZDL, aber ausdrücklich **kein** AMLR-Finanzinstitut! -/
def psd2ZdlIstAmlrVerpflichteter : EuLawLean.PSD2.ZahlungsdienstleisterKategorie → Bool
  | .kreditinstitut => true
  | .egeldInstitut => true
  | .postscheckamt => true
  | .zahlungsinstitut => true
  | .ausgenommenesZahlungsinstitutArt32 => true
  | .ausgenommenesEgeldInstitutEmd2Art9 => true
  | .kontoinformationsdienstleisterArt33 => false
  | .zentralbankNichtHoheitlich => false
  | .gebietskoerperschaftNichtHoheitlich => false
  | .keinZdl => false

/-- Bestimmt für Open-Banking-Dienste nach PSD2 (`EuLawLean.PSD2.OpenBankingDienstArt`) die
    AMLR-Verpflichtetenstellung sowie nach **Art. 19 Abs. 6 Buchst. d AMLR**, wer als CDD-Kunde
    gilt (`some "Händler"` bei PISP, `none` beim ausgenommenen AISP). -/
def openBankingAmlrKundeArt19Abs6d : EuLawLean.PSD2.OpenBankingDienstArt → Option String
  | .zahlungsausloesedienstPIS => some "Händler"
  | .kontoinformationsdienstAIS => none

/-- **Live-Cross-Act-Theorem 4a (AMLR × SEPA-VO Art. 5d Vereinbarkeit):**
    Für jeden Tag `d ≥ 20270710` (beide Verordnungen aktiv) gilt:
    * Art. 5d Abs. 1 SEPA-VO fordert mindestens `1` tägliches Bestandskunden-Screening (`0` → `.nein`,
      `1` + unverzüglich → `.ja`).
    * Art. 5d Abs. 2 UAbs. 1 SEPA-VO verbietet transaktionsbasierte Art.-215-AEUV-Prüfungen (`true`),
      lässt aber AMLR-Compliance (`.amlCftUnionsrecht`) nach Art. 5d Abs. 2 UAbs. 2 ausdrücklich
      **unberührt** (`false`) — keine Normkollision! -/
theorem amlr_vs_sepa_art5d_vereinbarkeit (d : DatumZahl) (hd : 20270710 ≤ d) :
    (pruefeAmlrUndSepaArt5d d 0 (some true)).sepaBestandskundenScreeningKonform = .nein ∧
    (pruefeAmlrUndSepaArt5d d 1 (some true)).sepaBestandskundenScreeningKonform = .ja ∧
    (pruefeAmlrUndSepaArt5d d 1 (some true)).sepaTransaktionsVerbotFuerArt215 = true ∧
    (pruefeAmlrUndSepaArt5d d 1 (some true)).sepaTransaktionsVerbotFuerAmlCft = false ∧
    (pruefeAmlrUndSepaArt5d d 1 (some true)).amlrAktiv = true := by
  have h1 : ¬ (d < EuLawLean.SEPA.stichtagArt5dEinheitlich) :=
    Nat.not_lt.mpr (Nat.le_trans (by decide) hd)
  have h2 : geltungsbeginnFuerAkteurArt90 .kreditinstitut ≤ d := by
    simpa [geltungsbeginnFuerAkteurArt90, geltungsbeginnAllgemeinDatum] using hd
  simp [pruefeAmlrUndSepaArt5d, EuLawLean.SEPA.bestandskundenScreeningKonformArt5dAbs1,
        EuLawLean.SEPA.transaktionsScreeningVerbotenArt5dAbs2,
        EuLawLean.SEPA.optionBoolZuErgebnis,
        amlrZeitlichAnwendbarFuerAkteur, h1, h2]

/-- **Live-Cross-Act-Theorem 4b (AMLR × PSD2: AISP-Ausschluss vs. PISP-Händler-CDD):**
    Ein AISP (Art. 33 / Anhang I Nr. 8 PSD2) ist zwar PSD2-Zahlungsdienstleister (`true`), aber
    nach Art. 2 Abs. 1 Nr. 6 Buchst. a AMLR **kein** AMLR-Verpflichteter (`false`). Ein PISP
    (Anhang I Nr. 7 PSD2) ist demgegenüber verpflichtet und identifiziert nach Art. 19 Abs. 6
    Buchst. d AMLR den Händler als Kunden. -/
theorem amlr_vs_psd2_aisp_ausschluss_und_pisp_haendler :
    EuLawLean.PSD2.istZahlungsdienstleister .kontoinformationsdienstleisterArt33 = true ∧
    psd2ZdlIstAmlrVerpflichteter .kontoinformationsdienstleisterArt33 = false ∧
    EuLawLean.PSD2.istZahlungsdienstleister .zahlungsinstitut = true ∧
    psd2ZdlIstAmlrVerpflichteter .zahlungsinstitut = true ∧
    openBankingAmlrKundeArt19Abs6d .zahlungsausloesedienstPIS = some "Händler" ∧
    openBankingAmlrKundeArt19Abs6d .kontoinformationsdienstAIS = none := by
  decide

/-! ## 6. Live-Brücke 5: AMLR × DSGVO (`EuLawLean.DSGVO.*`) -/

/-- Weitergehende Aufbewahrungs- und Ausnahmelage zur präzisen Verknüpfung von **Art. 77 Abs. 3 & 4
    AMLR** mit **Art. 17 Abs. 1 Buchst. a & e sowie Abs. 3 Buchst. b und e DSGVO**:
    * Eine beliebige sonstige DSGVO-Rechtsgrundlage (z. B. Einwilligung oder berechtigtes Interesse)
      begründet **keine** Ausnahme nach Art. 17 Abs. 3 Buchst. b DSGVO — diese verlangt eine
      rechtliche Verpflichtung oder Aufgabe im öffentlichen Interesse **und** die Erforderlichkeit
      der Verarbeitung!
    * Ein am `10. Juli 2027` anhängiges Gerichtsverfahren nach **Art. 77 Abs. 4 AMLR** trägt die
      Aufbewahrung eigenständig als Aufbewahrungs**erlaubnis** („darf … aufbewahren“, bis zu
      `5` Jahre ab `10. 7. 2027`, optional weitere `5` Jahre durch Mitgliedstaat) und schließt die
      Löschungspflicht nach Art. 77 Abs. 3 AMLR — und damit den daran anknüpfenden Anspruch aus
      **Art. 17 Abs. 1 Buchst. e DSGVO** (`dsgvoArt17Loeschungsanspruch`) — aus, begründet aber
      für sich genommen **keine** Rechtspflicht nach Art. 17 Abs. 3 Buchst. b DSGVO.
    * Der Löschungsanspruch wegen **Zweckwegfalls nach Art. 17 Abs. 1 Buchst. a DSGVO**
      (`dsgvoArt17LoeschungsanspruchBeiZweckwegfall`) hängt daher **nicht** von
      `ergebnisNicht amlrTragtGesamt`, sondern von der eigenständigen Sachverhaltsangabe
      `datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a` ab — vorbehaltlich der Ausnahmen
      nach **Art. 17 Abs. 3 Buchst. b** (einschließlich der gesetzlichen Pflichtfrist des Art. 77
      Abs. 3 AMLR) und **Art. 17 Abs. 3 Buchst. e DSGVO**.
    * **Art. 17 Abs. 3 Buchst. e DSGVO** (Erforderlichkeit zur Geltendmachung, Ausübung oder
      Verteidigung von Rechtsansprüchen) sperrt beide Löschungsansprüche (`some true` → `.nein`;
      ungeklärtes `none` → `.offen`, sobald der jeweilige Löschungsgrund nicht bereits `.nein` ist
      und Art. 17 Abs. 3 Buchst. b nicht sperrt). -/
structure WeitergehendeAufbewahrungsLageDsgvo where
  /-- Art. 77 Abs. 3 UAbs. 1 Satz 2 AMLR: Besteht eine Aufbewahrungsfrist für Daten, die für die
      Zwecke anderer Rechtsakte der Union oder nationaler Rechtsvorschriften im Einklang mit der
      DSGVO erhoben werden? -/
  andereUnionsOderNationaleAufbewahrungsfrist : Option Bool
  /-- Art. 17 Abs. 3 Buchst. b DSGVO: Besteht eine rechtliche Verpflichtung oder Wahrnehmung einer
      Aufgabe im öffentlichen Interesse außerhalb von Art. 77 AMLR? -/
  rechtspflichtOderOeffentlicheAufgabeArt17Abs3b : Option Bool
  /-- Art. 17 Abs. 3 Buchst. b DSGVO: Ist die weitere Verarbeitung für diese Rechtspflicht oder
      öffentliche Aufgabe tatsächlich **erforderlich**? -/
  verarbeitungFuerArt17Abs3bErforderlich : Option Bool
  /-- **Art. 77 Abs. 4 AMLR:** Sachverhalt zu einem am `10. Juli 2027` anhängigen Gerichtsverfahren
      (`none` = kein anhängiges Altverfahren nach Art. 77 Abs. 4; `some v` = Prüfung nach
      `aufbewahrungAufAmlrGestuetztArt77Abs4 v`). -/
  anhaengigesVerfahrenArt77Abs4 : Option AnhaengigesVerfahrenFallArt77Abs4 := none
  /-- **Art. 17 Abs. 3 Buchst. e DSGVO:** Ist die weitere Verarbeitung zur Geltendmachung, Ausübung
      oder Verteidigung von Rechtsansprüchen erforderlich (`none` → `.offen`; `some true` → sperrt
      Löschung als `.nein`; `some false` → keine Sperre nach Buchst. e)? -/
  erforderlichFuerRechtsanspruecheArt17Abs3e : Option Bool := none
  /-- **Art. 17 Abs. 1 Buchst. a DSGVO:** Sind die konkreten personenbezogenen Daten für die
      Zwecke, für die sie erhoben oder auf sonstige Weise verarbeitet wurden, nicht mehr
      notwendig (`some true` → Zweckwegfall gegeben; `some false` → Daten weiter zwecknotwendig;
      `none` → Zweckwegfall ungeklärt/offen)? Da **Art. 77 Abs. 4 AMLR** nur eine
      Aufbewahrungs**erlaubnis** („darf … aufbewahren“) und keine Rechtspflicht i. S. d. Art. 17
      Abs. 3 Buchst. b DSGVO begründet, entscheidet bei laufender Art.-77-Abs.-4-Erlaubnis (und
      fehlender Art.-77-Abs.-3-Pflicht bzw. Art.-17-Abs.-3-e-Sperre) diese eigenständige
      Sachverhaltsangabe über den Löschungsanspruch aus Art. 17 Abs. 1 Buchst. a DSGVO. -/
  datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a : Option Bool := none
deriving DecidableEq, Repr

/-- Vergleichendes Ergebnis der Live-Brücke zwischen Art. 76–77 AMLR (`5 + 5` Jahre Deckel nach
    **Art. 77 Abs. 3** sowie Übergangsregelung für am `10. 7. 2027` anhängige Gerichtsverfahren nach
    **Art. 77 Abs. 4**) und `EuLawLean.DSGVO` (Art. 17 Abs. 1 Buchst. a & e sowie Abs. 3 Buchst. b
    und e — vorbehaltlich sonstiger Ausnahmen nach Art. 17 Abs. 3 Buchst. a, c, d sowie Art. 23
    DSGVO — sowie Art. 83 Bußgeldstufe):
    * `dsgvoArt17Loeschungsanspruch` modelliert **Art. 17 Abs. 1 Buchst. e DSGVO**, ausgelöst durch
      `amlrLoeschungspflichtArt77Abs3` (eine tragende Art.-77-Abs.-4-Erlaubnis schließt die
      Art.-77-Abs.-3-Löschungspflicht aus → `.nein`).
    * `dsgvoArt17LoeschungsanspruchBeiZweckwegfall` modelliert **Art. 17 Abs. 1 Buchst. a DSGVO**,
      unmittelbar gesteuert durch `datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a` (nicht
      an `ergebnisNicht amlrTragtGesamt` gekoppelt!), vorbehaltlich der Ausnahmen nach Art. 17
      Abs. 3 Buchst. b (einschließlich der gesetzlichen Pflicht aus Art. 77 Abs. 3 AMLR) und Art. 17
      Abs. 3 Buchst. e DSGVO. -/
structure VergleichAmlrVsDsgvo where
  amlrAufbewahrungGestuetztArt77Abs3 : Ergebnis
  amlrAufbewahrungGestuetztArt77Abs4 : Ergebnis
  amlrAufbewahrungGestuetztArt77Gesamt : Ergebnis
  /-- Löschungspflicht nach Art. 77 Abs. 3 UAbs. 1 Satz 2 unter Berücksichtigung einer vorrangigen
      Übergangsaufbewahrung nach Art. 77 Abs. 4 (`.nein`, solange Abs. 3 oder Abs. 4 trägt). -/
  amlrLoeschungspflichtArt77Abs3 : Ergebnis
  dsgvoArt17Abs3bAusnahmeErfuellt : Ergebnis
  dsgvoArt17Abs3eAusnahmeErfuellt : Ergebnis
  /-- **Art. 17 Abs. 1 Buchst. e DSGVO** (ausgelöst durch `amlrLoeschungspflichtArt77Abs3`),
      vorbehaltlich Art. 17 Abs. 3 Buchst. b und e DSGVO. -/
  dsgvoArt17Loeschungsanspruch : Ergebnis
  /-- **Art. 17 Abs. 1 Buchst. a DSGVO** (eigenständig gesteuert durch
      `datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a`), vorbehaltlich Art. 17 Abs. 3
      Buchst. b (einschließlich Art. 77 Abs. 3 AMLR) und Art. 17 Abs. 3 Buchst. e DSGVO. -/
  dsgvoArt17LoeschungsanspruchBeiZweckwegfall : Ergebnis
  amlrKommerzielleNutzungZulaessig : Ergebnis
  dsgvoBussgeldStufeBeiKommerzverstoss : EuLawLean.DSGVO.BussgeldStufe
deriving DecidableEq, Repr

/-- Wertet Art. 77 Abs. 3 & 4 AMLR, Art. 17 Abs. 1 Buchst. a & e sowie Abs. 3 Buchst. b und e DSGVO
    und Art. 76 Abs. 4 AMLR vs. Art. 83 Abs. 5 Buchst. a DSGVO live parallel aus. -/
def pruefeAmlrUndDsgvoAufbewahrung (f : AufbewahrungsFallArt77)
    (lage : WeitergehendeAufbewahrungsLageDsgvo) : VergleichAmlrVsDsgvo :=
  let amlrTragtAbs3 := aufbewahrungAufAmlrGestuetztArt77Abs3 f
  let amlrTragtAbs4 : Ergebnis :=
    match lage.anhaengigesVerfahrenArt77Abs4 with
    | none => .nein
    | some v => aufbewahrungAufAmlrGestuetztArt77Abs4 v
  let amlrTragtGesamt : Ergebnis := ergebnisOder amlrTragtAbs3 amlrTragtAbs4
  let amlrLoesch : Ergebnis :=
    match amlrTragtGesamt with
    | .ja => .nein
    | .nein =>
        match lage.andereUnionsOderNationaleAufbewahrungsfrist with
        | some false => .ja
        | some true => .nein
        | none => .offen
    | .offen =>
        match lage.andereUnionsOderNationaleAufbewahrungsfrist with
        | some true => .nein
        | _ => .offen
  let andereArt17Abs3bPflicht : Ergebnis :=
    ergebnisUnd
      (vonOption lage.rechtspflichtOderOeffentlicheAufgabeArt17Abs3b)
      (vonOption lage.verarbeitungFuerArt17Abs3bErforderlich)
  let art17Abs3bAusnahme : Ergebnis :=
    ergebnisOder amlrTragtAbs3 andereArt17Abs3bPflicht
  let art17Abs3eAusnahme : Ergebnis :=
    vonOption lage.erforderlichFuerRechtsanspruecheArt17Abs3e
  let zweckwegfallArt17Abs1a : Ergebnis :=
    vonOption lage.datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a
  let dsgvoFallAmlrLoesch3b : EuLawLean.DSGVO.LoeschungsfallArt17 :=
    { grund := some .rechtlicheVerpflichtungZurLoeschung
    , grundErfuellt := amlrLoesch
    , ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe
    , ausnahmeErforderlich := art17Abs3bAusnahme }
  let dsgvoFallAmlrLoesch3e : EuLawLean.DSGVO.LoeschungsfallArt17 :=
    { grund := some .rechtlicheVerpflichtungZurLoeschung
    , grundErfuellt := amlrLoesch
    , ausnahme := some .rechtsansprueche
    , ausnahmeErforderlich := art17Abs3eAusnahme }
  let dsgvoFallZweckwegfall3b : EuLawLean.DSGVO.LoeschungsfallArt17 :=
    { grund := some .nichtMehrNotwendig
    , grundErfuellt := zweckwegfallArt17Abs1a
    , ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe
    , ausnahmeErforderlich := art17Abs3bAusnahme }
  let dsgvoFallZweckwegfall3e : EuLawLean.DSGVO.LoeschungsfallArt17 :=
    { grund := some .nichtMehrNotwendig
    , grundErfuellt := zweckwegfallArt17Abs1a
    , ausnahme := some .rechtsansprueche
    , ausnahmeErforderlich := art17Abs3eAusnahme }
  { amlrAufbewahrungGestuetztArt77Abs3 := amlrTragtAbs3
  , amlrAufbewahrungGestuetztArt77Abs4 := amlrTragtAbs4
  , amlrAufbewahrungGestuetztArt77Gesamt := amlrTragtGesamt
  , amlrLoeschungspflichtArt77Abs3 := amlrLoesch
  , dsgvoArt17Abs3bAusnahmeErfuellt := art17Abs3bAusnahme
  , dsgvoArt17Abs3eAusnahmeErfuellt := art17Abs3eAusnahme
  , dsgvoArt17Loeschungsanspruch :=
      ergebnisUnd
        (EuLawLean.DSGVO.art17LoeschungAnspruch dsgvoFallAmlrLoesch3b)
        (EuLawLean.DSGVO.art17LoeschungAnspruch dsgvoFallAmlrLoesch3e)
  , dsgvoArt17LoeschungsanspruchBeiZweckwegfall :=
      ergebnisUnd
        (EuLawLean.DSGVO.art17LoeschungAnspruch dsgvoFallZweckwegfall3b)
        (EuLawLean.DSGVO.art17LoeschungAnspruch dsgvoFallZweckwegfall3e)
  , amlrKommerzielleNutzungZulaessig := verarbeitungZulaessigArt76Abs4 .kommerziellerZweck
  , dsgvoBussgeldStufeBeiKommerzverstoss :=
      EuLawLean.DSGVO.VerstossKategorieArt83.grundsaetzeUndEinwilligung.stufe }

/-- **Live-Cross-Act-Theorem 5 (AMLR Art. 77 Abs. 3 `5 + 5`-Deckel, Art. 77 Abs. 4 Altverfahren &
    Art. 17 Abs. 1 Buchst. a & e / Abs. 3 Buchst. b & e / Art. 83 DSGVO):**
    1. Jahre `0..4` (z. B. `4`): Art. 77 Abs. 3 AMLR sperrt beide Art.-17-DSGVO-Ansprüche über
       Art. 17 Abs. 3 Buchst. b (selbst bei feststehendem Zweckwegfall `some true` und ungeklärtem
       Art. 17 Abs. 3 Buchst. e → `.nein`).
    2. Jahr `5` ohne Verlängerung, ohne sonstige Aufbewahrungspflicht und ohne Rechtsansprüche
       (`some false`): Löschungspflicht und Art.-17-Abs.-1-Buchst.-e-Anspruch greifen gleichlaufend
       (`.ja`).
    3. Jahr `9` mit behördlicher Einzelfall-Verlängerung (`5` Jahre, erforderlich `some true`):
       Art. 17 Abs. 3 Buchst. b sperrt die Löschung weiter (`.nein`).
    4. Jahr `10` (Deckel ausdrücklich für **Art. 77 Abs. 3**!):
       - Ohne sonstige Rechtspflicht und ohne Rechtsansprüche (`some false`): Art. 17 Abs. 3
         Buchst. b & e greifen **nicht** (`.nein`), Art. 17 Abs. 1 Buchst. e `.ja`; bei
         Standardwert `datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a = none` bleibt
         `dsgvoArt17LoeschungsanspruchBeiZweckwegfall` ehrlich `.offen` (bei `some true` → `.ja`).
       - Bei feststehendem Zweckwegfall (`some true`) und ungeklärter Rechtsanspruchslage
         (`erforderlichFuerRechtsanspruecheArt17Abs3e = none`): beide DSGVO-Löschungsansprüche
         bleiben ehrlich `.offen`!
       - Bei für Rechtsansprüche erforderlicher Verarbeitung (`some true`, Art. 17 Abs. 3 Buchst. e):
         beide DSGVO-Löschungsansprüche sind `.nein` (selbst bei Zweckwegfall `some true`)!
       - Selbst bei bestehender sonstiger Aufbewahrungsfrist ohne Erforderlichkeit nach Art. 17
         Abs. 3 Buchst. b (ohne Rechtsansprüche, bei Zweckwegfall `some true`) bleibt
         `dsgvoArt17Abs3bAusnahmeErfuellt = .nein` und
         `dsgvoArt17LoeschungsanspruchBeiZweckwegfall = .ja`.
       - Nur bei echter anderweitiger Rechtspflicht UND Erforderlichkeit greift Art. 17 Abs. 3
         Buchst. b (`.ja`) und sperrt beide Löschungsansprüche (`.nein`, selbst bei Zweckwegfall
         `some true`).
    5. **Art. 77 Abs. 4 live in der DSGVO-Brücke (Erlaubnis vs. Art. 17 Abs. 1 Buchst. a & Abs. 3
       Buchst. b):**
       Für am `10. 7. 2027` anhängige Gerichtsverfahren (z. B. nach `4` vollendeten Jahren ab dem
       Stichtag, `vollendeteJahreAb20270710 = 4`) trägt Art. 77 Abs. 4 UAbs. 1 die Aufbewahrung
       (`.ja`), auch wenn Abs. 3 (`vollendeteJahre = 10`) abgelaufen ist, und schließt
       `amlrLoeschungspflichtArt77Abs3` sowie `dsgvoArt17Loeschungsanspruch` (Art. 17 Abs. 1
       Buchst. e) aus (`.nein`) — **ohne** `dsgvoArt17Abs3bAusnahmeErfuellt` auf `.ja` zu setzen
       (`.nein`). Fehlt zudem eine Sperre nach Art. 17 Abs. 3 Buchst. e (`some false`), entscheidet
       die eigenständige Sachverhaltsangabe `datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a`
       über Art. 17 Abs. 1 Buchst. a: `some true` → `.ja`, `some false` → `.nein`, `none` → `.offen`!
       Nach Ablauf beider AMLR-Fristen entscheidet Art. 17 Abs. 3 Buchst. e DSGVO (`none` →
       `.offen`, `some true` → `.nein`).
    6. Kommerzielle Weiterverarbeitung (Art. 76 Abs. 4 AMLR) ist verboten (`.nein`) und eröffnet
       Stufe 2 nach Art. 83 Abs. 5 Buchst. a DSGVO (`20 Mio. EUR` / `4 %`). -/
theorem amlr_vs_dsgvo_5_plus_5_aufbewahrung_und_art83_bussgeld :
    let keineAnderePflichtKeineAnsprueche : WeitergehendeAufbewahrungsLageDsgvo :=
      { andereUnionsOderNationaleAufbewahrungsfrist := some false
      , rechtspflichtOderOeffentlicheAufgabeArt17Abs3b := some false
      , verarbeitungFuerArt17Abs3bErforderlich := some false
      , erforderlichFuerRechtsanspruecheArt17Abs3e := some false }
    let keineAnderePflichtZweckwegfall : WeitergehendeAufbewahrungsLageDsgvo :=
      { keineAnderePflichtKeineAnsprueche with
        datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a := some true }
    let rechtsanspruecheUngeklaert : WeitergehendeAufbewahrungsLageDsgvo :=
      { andereUnionsOderNationaleAufbewahrungsfrist := some false
      , rechtspflichtOderOeffentlicheAufgabeArt17Abs3b := some false
      , verarbeitungFuerArt17Abs3bErforderlich := some false
      , erforderlichFuerRechtsanspruecheArt17Abs3e := none
      , datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a := some true }
    let rechtsanspruecheErforderlich : WeitergehendeAufbewahrungsLageDsgvo :=
      { rechtsanspruecheUngeklaert with
        erforderlichFuerRechtsanspruecheArt17Abs3e := some true }
    let altverfahrenJahr4 : WeitergehendeAufbewahrungsLageDsgvo :=
      { andereUnionsOderNationaleAufbewahrungsfrist := some false
      , rechtspflichtOderOeffentlicheAufgabeArt17Abs3b := some false
      , verarbeitungFuerArt17Abs3bErforderlich := some false
      , anhaengigesVerfahrenArt77Abs4 := some
          { gerichtsverfahrenAm20270710Anhaengig := true
          , unterlagenMitVerfahrenZusammenhaengend := true
          , vollendeteJahreAb20270710 := 4 }
      , erforderlichFuerRechtsanspruecheArt17Abs3e := some false }
    let altverfahrenJahr4Zweckwegfall : WeitergehendeAufbewahrungsLageDsgvo :=
      { altverfahrenJahr4 with
        datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a := some true }
    let altverfahrenJahr4ZweckWeiter : WeitergehendeAufbewahrungsLageDsgvo :=
      { altverfahrenJahr4 with
        datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a := some false }
    let altverfahrenAbgelaufenUngeklaert : WeitergehendeAufbewahrungsLageDsgvo :=
      { andereUnionsOderNationaleAufbewahrungsfrist := some false
      , rechtspflichtOderOeffentlicheAufgabeArt17Abs3b := some false
      , verarbeitungFuerArt17Abs3bErforderlich := some false
      , anhaengigesVerfahrenArt77Abs4 := some
          { gerichtsverfahrenAm20270710Anhaengig := true
          , unterlagenMitVerfahrenZusammenhaengend := true
          , vollendeteJahreAb20270710 := 5
          , msVerlaengerungArt77Abs4GestattetOderVorgeschrieben := some false }
      , erforderlichFuerRechtsanspruecheArt17Abs3e := none
      , datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a := some true }
    let altverfahrenAbgelaufenRechtsansprueche : WeitergehendeAufbewahrungsLageDsgvo :=
      { altverfahrenAbgelaufenUngeklaert with
        erforderlichFuerRechtsanspruecheArt17Abs3e := some true }
    let nichtErforderlich : WeitergehendeAufbewahrungsLageDsgvo :=
      { andereUnionsOderNationaleAufbewahrungsfrist := some true
      , rechtspflichtOderOeffentlicheAufgabeArt17Abs3b := some true
      , verarbeitungFuerArt17Abs3bErforderlich := some false
      , erforderlichFuerRechtsanspruecheArt17Abs3e := some false
      , datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a := some true }
    let echteRechtspflichtErforderlich : WeitergehendeAufbewahrungsLageDsgvo :=
      { andereUnionsOderNationaleAufbewahrungsfrist := some true
      , rechtspflichtOderOeffentlicheAufgabeArt17Abs3b := some true
      , verarbeitungFuerArt17Abs3bErforderlich := some true
      , erforderlichFuerRechtsanspruecheArt17Abs3e := some false
      , datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a := some true }
    let j4 := pruefeAmlrUndDsgvoAufbewahrung
      { vollendeteJahre := 4, behoerdlicheEinzelfallVerlaengerungJahre := 0,
        verlaengerungErforderlich := some false } rechtsanspruecheUngeklaert
    let j5Ohne := pruefeAmlrUndDsgvoAufbewahrung
      { vollendeteJahre := 5, behoerdlicheEinzelfallVerlaengerungJahre := 0,
        verlaengerungErforderlich := some true } keineAnderePflichtKeineAnsprueche
    let j9Mit := pruefeAmlrUndDsgvoAufbewahrung
      { vollendeteJahre := 9, behoerdlicheEinzelfallVerlaengerungJahre := 5,
        verlaengerungErforderlich := some true } keineAnderePflichtKeineAnsprueche
    let j10Cap := pruefeAmlrUndDsgvoAufbewahrung
      { vollendeteJahre := 10, behoerdlicheEinzelfallVerlaengerungJahre := 8,
        verlaengerungErforderlich := some true } keineAnderePflichtKeineAnsprueche
    let j10CapZweckwegfall := pruefeAmlrUndDsgvoAufbewahrung
      { vollendeteJahre := 10, behoerdlicheEinzelfallVerlaengerungJahre := 8,
        verlaengerungErforderlich := some true } keineAnderePflichtZweckwegfall
    let j10Ungeklaert := pruefeAmlrUndDsgvoAufbewahrung
      { vollendeteJahre := 10, behoerdlicheEinzelfallVerlaengerungJahre := 0,
        verlaengerungErforderlich := some false } rechtsanspruecheUngeklaert
    let j10Rechtsansprueche := pruefeAmlrUndDsgvoAufbewahrung
      { vollendeteJahre := 10, behoerdlicheEinzelfallVerlaengerungJahre := 0,
        verlaengerungErforderlich := some false } rechtsanspruecheErforderlich
    let j10AltverfahrenZweckOffen := pruefeAmlrUndDsgvoAufbewahrung
      { vollendeteJahre := 10, behoerdlicheEinzelfallVerlaengerungJahre := 0,
        verlaengerungErforderlich := some false } altverfahrenJahr4
    let j10AltverfahrenZweckwegfall := pruefeAmlrUndDsgvoAufbewahrung
      { vollendeteJahre := 10, behoerdlicheEinzelfallVerlaengerungJahre := 0,
        verlaengerungErforderlich := some false } altverfahrenJahr4Zweckwegfall
    let j10AltverfahrenZweckWeiter := pruefeAmlrUndDsgvoAufbewahrung
      { vollendeteJahre := 10, behoerdlicheEinzelfallVerlaengerungJahre := 0,
        verlaengerungErforderlich := some false } altverfahrenJahr4ZweckWeiter
    let j10AltverfahrenAbgelaufenUngeklaert := pruefeAmlrUndDsgvoAufbewahrung
      { vollendeteJahre := 10, behoerdlicheEinzelfallVerlaengerungJahre := 0,
        verlaengerungErforderlich := some false } altverfahrenAbgelaufenUngeklaert
    let j10AltverfahrenAbgelaufenRechtsansprueche := pruefeAmlrUndDsgvoAufbewahrung
      { vollendeteJahre := 10, behoerdlicheEinzelfallVerlaengerungJahre := 0,
        verlaengerungErforderlich := some false } altverfahrenAbgelaufenRechtsansprueche
    let j10NichtErf := pruefeAmlrUndDsgvoAufbewahrung
      { vollendeteJahre := 10, behoerdlicheEinzelfallVerlaengerungJahre := 0,
        verlaengerungErforderlich := some false } nichtErforderlich
    let j10Pflicht := pruefeAmlrUndDsgvoAufbewahrung
      { vollendeteJahre := 10, behoerdlicheEinzelfallVerlaengerungJahre := 0,
        verlaengerungErforderlich := some false } echteRechtspflichtErforderlich
    j4.amlrAufbewahrungGestuetztArt77Abs3 = .ja ∧
    j4.dsgvoArt17Abs3bAusnahmeErfuellt = .ja ∧
    j4.dsgvoArt17Loeschungsanspruch = .nein ∧
    j4.dsgvoArt17LoeschungsanspruchBeiZweckwegfall = .nein ∧
    j5Ohne.amlrLoeschungspflichtArt77Abs3 = .ja ∧
    j5Ohne.dsgvoArt17Loeschungsanspruch = .ja ∧
    j9Mit.amlrAufbewahrungGestuetztArt77Abs3 = .ja ∧
    j9Mit.dsgvoArt17Loeschungsanspruch = .nein ∧
    j10Cap.amlrAufbewahrungGestuetztArt77Abs3 = .nein ∧
    j10Cap.dsgvoArt17Abs3bAusnahmeErfuellt = .nein ∧
    j10Cap.dsgvoArt17Loeschungsanspruch = .ja ∧
    j10Cap.dsgvoArt17LoeschungsanspruchBeiZweckwegfall = .offen ∧
    j10CapZweckwegfall.dsgvoArt17LoeschungsanspruchBeiZweckwegfall = .ja ∧
    j10Ungeklaert.dsgvoArt17Loeschungsanspruch = .offen ∧
    j10Ungeklaert.dsgvoArt17LoeschungsanspruchBeiZweckwegfall = .offen ∧
    j10Rechtsansprueche.dsgvoArt17Abs3eAusnahmeErfuellt = .ja ∧
    j10Rechtsansprueche.dsgvoArt17Loeschungsanspruch = .nein ∧
    j10Rechtsansprueche.dsgvoArt17LoeschungsanspruchBeiZweckwegfall = .nein ∧
    j10AltverfahrenZweckwegfall.amlrAufbewahrungGestuetztArt77Abs3 = .nein ∧
    j10AltverfahrenZweckwegfall.amlrAufbewahrungGestuetztArt77Abs4 = .ja ∧
    j10AltverfahrenZweckwegfall.amlrAufbewahrungGestuetztArt77Gesamt = .ja ∧
    j10AltverfahrenZweckwegfall.amlrLoeschungspflichtArt77Abs3 = .nein ∧
    j10AltverfahrenZweckwegfall.dsgvoArt17Abs3bAusnahmeErfuellt = .nein ∧
    j10AltverfahrenZweckwegfall.dsgvoArt17Abs3eAusnahmeErfuellt = .nein ∧
    j10AltverfahrenZweckwegfall.dsgvoArt17Loeschungsanspruch = .nein ∧
    j10AltverfahrenZweckwegfall.dsgvoArt17LoeschungsanspruchBeiZweckwegfall = .ja ∧
    j10AltverfahrenZweckWeiter.dsgvoArt17Loeschungsanspruch = .nein ∧
    j10AltverfahrenZweckWeiter.dsgvoArt17LoeschungsanspruchBeiZweckwegfall = .nein ∧
    j10AltverfahrenZweckOffen.dsgvoArt17Loeschungsanspruch = .nein ∧
    j10AltverfahrenZweckOffen.dsgvoArt17LoeschungsanspruchBeiZweckwegfall = .offen ∧
    j10AltverfahrenAbgelaufenUngeklaert.amlrAufbewahrungGestuetztArt77Gesamt = .nein ∧
    j10AltverfahrenAbgelaufenUngeklaert.dsgvoArt17Abs3bAusnahmeErfuellt = .nein ∧
    j10AltverfahrenAbgelaufenUngeklaert.dsgvoArt17Abs3eAusnahmeErfuellt = .offen ∧
    j10AltverfahrenAbgelaufenUngeklaert.dsgvoArt17Loeschungsanspruch = .offen ∧
    j10AltverfahrenAbgelaufenUngeklaert.dsgvoArt17LoeschungsanspruchBeiZweckwegfall = .offen ∧
    j10AltverfahrenAbgelaufenRechtsansprueche.amlrAufbewahrungGestuetztArt77Gesamt = .nein ∧
    j10AltverfahrenAbgelaufenRechtsansprueche.dsgvoArt17Abs3bAusnahmeErfuellt = .nein ∧
    j10AltverfahrenAbgelaufenRechtsansprueche.dsgvoArt17Abs3eAusnahmeErfuellt = .ja ∧
    j10AltverfahrenAbgelaufenRechtsansprueche.dsgvoArt17Loeschungsanspruch = .nein ∧
    j10AltverfahrenAbgelaufenRechtsansprueche.dsgvoArt17LoeschungsanspruchBeiZweckwegfall = .nein ∧
    j10NichtErf.dsgvoArt17Abs3bAusnahmeErfuellt = .nein ∧
    j10NichtErf.dsgvoArt17LoeschungsanspruchBeiZweckwegfall = .ja ∧
    j10Pflicht.dsgvoArt17Abs3bAusnahmeErfuellt = .ja ∧
    j10Pflicht.dsgvoArt17Loeschungsanspruch = .nein ∧
    j10Pflicht.dsgvoArt17LoeschungsanspruchBeiZweckwegfall = .nein ∧
    j10Cap.amlrKommerzielleNutzungZulaessig = .nein ∧
    j10Cap.dsgvoBussgeldStufeBeiKommerzverstoss = .stufe2 ∧
    EuLawLean.DSGVO.imBussgeldrahmenArt83 .stufe2 true 20_000_000 100_000_000 = true ∧
    EuLawLean.DSGVO.imBussgeldrahmenArt83 .stufe2 true 20_000_001 100_000_000 = false := by
  decide

/-- **Universalsatz (Art. 77 Abs. 3 & 4 AMLR vs. Art. 17 Abs. 1 Buchst. a & e und Abs. 3 Buchst. b
    & e DSGVO):**
    1. Trägt ein am `10. 7. 2027` anhängiges Altverfahren nach **Art. 77 Abs. 4 AMLR** die
       Aufbewahrung (`.ja`), so entfallen unabhängig vom Ablauf des Art. 77 Abs. 3 AMLR stets die
       AMLR-Löschungspflicht (`amlrLoeschungspflichtArt77Abs3 = .nein`) und der darauf gestützte
       Anspruch aus **Art. 17 Abs. 1 Buchst. e DSGVO** (`dsgvoArt17Loeschungsanspruch = .nein`).
    2. Trägt die gesetzliche Pflichtfrist des **Art. 77 Abs. 3 AMLR** die Aufbewahrung (`.ja`), so
       ist die Ausnahme nach **Art. 17 Abs. 3 Buchst. b DSGVO** stets erfüllt (`.ja`) und sperrt
       beide DSGVO-Löschungsansprüche (`.nein`) — unabhängig von
       `datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a`.
    3. Trägt hingegen allein die Aufbewahrungserlaubnis des **Art. 77 Abs. 4 AMLR** (`.ja`) bei
       abgelaufener Pflichtfrist nach Art. 77 Abs. 3 (`.nein`), ohne eigenständige
       Art.-17-Abs.-3-Buchst.-b-Ausnahme (`some false`), ohne Art.-17-Abs.-3-Buchst.-e-Sperre
       (`some false`) und bei feststehendem Zweckwegfall
       (`datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a = some true`), so bleibt
       Art. 17 Abs. 1 Buchst. e `.nein`, während **Art. 17 Abs. 1 Buchst. a DSGVO**
       (`dsgvoArt17LoeschungsanspruchBeiZweckwegfall`) stets **`.ja`** liefert!
    4. Ist die Verarbeitung nach **Art. 17 Abs. 3 Buchst. e DSGVO** für Rechtsansprüche erforderlich
       (`some true`), liefern beide Löschungsansprüche stets `.nein`.
    5. Ist die Pflichtfrist nach Art. 77 Abs. 3 AMLR abgelaufen (`.nein`) und fehlt es an einer
       eigenständigen Rechtspflicht/öffentlichen Aufgabe oder deren Erforderlichkeit nach Art. 17
       Abs. 3 Buchst. b DSGVO (`some false`), so bleibt `dsgvoArt17Abs3bAusnahmeErfuellt = .nein` —
       auch wenn Art. 77 Abs. 4 UAbs. 1 die Aufbewahrung erlaubt! -/
theorem amlr_vs_dsgvo_art77_abs4_und_art17_abs3e_sperren_loeschung
    (f : AufbewahrungsFallArt77) (lage : WeitergehendeAufbewahrungsLageDsgvo) :
    (∀ v, lage.anhaengigesVerfahrenArt77Abs4 = some v →
      aufbewahrungAufAmlrGestuetztArt77Abs4 v = .ja →
      (pruefeAmlrUndDsgvoAufbewahrung f lage).amlrLoeschungspflichtArt77Abs3 = .nein ∧
      (pruefeAmlrUndDsgvoAufbewahrung f lage).dsgvoArt17Loeschungsanspruch = .nein) ∧
    (aufbewahrungAufAmlrGestuetztArt77Abs3 f = .ja →
      (pruefeAmlrUndDsgvoAufbewahrung f lage).dsgvoArt17Abs3bAusnahmeErfuellt = .ja ∧
      (pruefeAmlrUndDsgvoAufbewahrung f lage).dsgvoArt17Loeschungsanspruch = .nein ∧
      (pruefeAmlrUndDsgvoAufbewahrung f lage).dsgvoArt17LoeschungsanspruchBeiZweckwegfall = .nein) ∧
    (∀ v, lage.anhaengigesVerfahrenArt77Abs4 = some v →
      aufbewahrungAufAmlrGestuetztArt77Abs4 v = .ja →
      aufbewahrungAufAmlrGestuetztArt77Abs3 f = .nein →
      (lage.rechtspflichtOderOeffentlicheAufgabeArt17Abs3b = some false ∨
        lage.verarbeitungFuerArt17Abs3bErforderlich = some false) →
      lage.erforderlichFuerRechtsanspruecheArt17Abs3e = some false →
      lage.datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a = some true →
      (pruefeAmlrUndDsgvoAufbewahrung f lage).dsgvoArt17Loeschungsanspruch = .nein ∧
      (pruefeAmlrUndDsgvoAufbewahrung f lage).dsgvoArt17LoeschungsanspruchBeiZweckwegfall = .ja) ∧
    (lage.erforderlichFuerRechtsanspruecheArt17Abs3e = some true →
      (pruefeAmlrUndDsgvoAufbewahrung f lage).dsgvoArt17Loeschungsanspruch = .nein ∧
      (pruefeAmlrUndDsgvoAufbewahrung f lage).dsgvoArt17LoeschungsanspruchBeiZweckwegfall = .nein) ∧
    (aufbewahrungAufAmlrGestuetztArt77Abs3 f = .nein →
      (lage.rechtspflichtOderOeffentlicheAufgabeArt17Abs3b = some false ∨
        lage.verarbeitungFuerArt17Abs3bErforderlich = some false) →
      (pruefeAmlrUndDsgvoAufbewahrung f lage).dsgvoArt17Abs3bAusnahmeErfuellt = .nein) := by
  have h_und_nein : ∀ x : Ergebnis, ergebnisUnd x .nein = .nein := by
    intro x; cases x <;> rfl
  have h_nein_und : ∀ x : Ergebnis, ergebnisUnd .nein x = .nein := by
    intro x; cases x <;> rfl
  have h_ja_oder : ∀ x : Ergebnis, ergebnisOder .ja x = .ja := by
    intro x; cases x <;> rfl
  have h_dsgvo_und_nein : ∀ x : Ergebnis, EuLawLean.DSGVO.undErgebnis x .nein = .nein := by
    intro x; cases x <;> rfl
  have h_dsgvo_nein_und : ∀ x : Ergebnis, EuLawLean.DSGVO.undErgebnis .nein x = .nein := by
    intro x; cases x <;> rfl
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro v hv hja
    have hges : ergebnisOder (aufbewahrungAufAmlrGestuetztArt77Abs3 f) .ja = .ja := by
      cases aufbewahrungAufAmlrGestuetztArt77Abs3 f <;> rfl
    simp [pruefeAmlrUndDsgvoAufbewahrung, hv, hja, hges,
          EuLawLean.DSGVO.art17LoeschungAnspruch,
          h_dsgvo_nein_und, h_nein_und]
  · intro habs3
    simp [pruefeAmlrUndDsgvoAufbewahrung, habs3, h_ja_oder,
          EuLawLean.DSGVO.art17LoeschungAnspruch,
          EuLawLean.DSGVO.nichtErgebnis, h_dsgvo_und_nein, h_nein_und]
  · intro v hv hja habs3 h3b he hzweck
    have h3b_nein :
        ergebnisUnd
          (vonOption lage.rechtspflichtOderOeffentlicheAufgabeArt17Abs3b)
          (vonOption lage.verarbeitungFuerArt17Abs3bErforderlich) = .nein := by
      rcases h3b with hpflicht | herf
      · simp [hpflicht, vonOption, h_nein_und]
      · simp [herf, vonOption, h_und_nein]
    simp only [pruefeAmlrUndDsgvoAufbewahrung, hv, hja, habs3, h3b_nein, he, hzweck]
    exact ⟨rfl, rfl⟩
  · intro he
    simp [pruefeAmlrUndDsgvoAufbewahrung, he, vonOption,
          EuLawLean.DSGVO.art17LoeschungAnspruch,
          EuLawLean.DSGVO.nichtErgebnis, h_dsgvo_und_nein, h_und_nein]
  · intro habs3 h3b
    rcases h3b with hpflicht | herf
    · simp [pruefeAmlrUndDsgvoAufbewahrung, habs3, hpflicht, vonOption,
            h_nein_und, ergebnisOder]
    · simp [pruefeAmlrUndDsgvoAufbewahrung, habs3, herf, vonOption,
            h_und_nein, ergebnisOder]

/-! ## 7. Live-Brücke 6: AMLR × Hinweisgeber-RL (`EuLawLean.Hinweisgeber.*`) & Art. 60 AMLD6 -/

/-- Inkrafttreten der RL (EU) 2024/1640 (AMLD6, Art. 79): 20. Tag nach Veröffentlichung im
    Amtsblatt am `19. 6. 2024` = **`9. Juli 2024`**. -/
def inkrafttretenAmld6Datum : DatumZahl := 20240709

/-- Allgemeine Umsetzungsfrist der RL (EU) 2024/1640 (AMLD6, Art. 78 Abs. 1) einschließlich
    der Zuständigkeit der Aufsichtsbehörden für den externen Meldekanal nach Art. 60 Abs. 2:
    **`10. Juli 2027`**. -/
def umsetzungsfristArt60Amld6Datum : DatumZahl := 20270710

/-- **Art. 14 Abs. 2–3 AMLR:** Ist der Verpflichtete zur Einrichtung eines internen
    Meldekanals verpflichtet? Ausgenommen sind nach Art. 14 Abs. 3 natürliche und juristische
    Personen, deren Tätigkeiten **nur von einer natürlichen Person** ausgeführt werden. -/
def internerMeldekanalPflichtArt14Amlr (istVerpflichteter : Bool)
    (taetigkeitenNurVonEinerNatuerlichenPerson : Bool) : Bool :=
  istVerpflichteter && !taetigkeitenNurVonEinerNatuerlichenPerson

/-- Vergleichendes Ergebnis der Live-Brücke zwischen **Art. 14 Abs. 1–3 AMLR**, **RL (EU) 2019/1937**
    (`EuLawLean.Hinweisgeber`: Anhang Teil II, Art. 3 Abs. 1 Sektorvorrang, Art. 8 Abs. 4 Nullschwelle
    nach Wortlaut vs. ErwG 50) und **Art. 60 Abs. 2 i. V. m. Art. 78 Abs. 1 & Art. 79 RL (EU)
    2024/1640 (AMLD6)** (externer Aufsichtskanal). -/
structure VergleichAmlrVsHinweisgeber where
  amlrAktiv : Bool
  hinweisgeberAnhangStellungAmlr : EuLawLean.Hinweisgeber.AnhangStellung
  hinweisgeberNullSchwelleArt8Abs4 : Bool
  /-- Sektorale Pflicht zur Einrichtung eines internen Meldekanals nach Art. 14 Abs. 2–3 AMLR
      (`none` vor dem Geltungsbeginn der AMLR nach Art. 90). -/
  amlrInternerKanalPflichtArt14 : Option Bool
  /-- Ergebnis nach dem bloßen Wortlaut des Art. 8 Abs. 4 RL (EU) 2019/1937 (Nullschwelle für
      alle Rechtsträger unter Anhang Teil II — selbst bei `0` Arbeitnehmern `.ja`!). -/
  hinweisgeberWortlautArt8Abs4 : Ergebnis
  /-- Ergebnis nach der ErwG-50-Lesart des Art. 8 Abs. 4 unter Berücksichtigung von Art. 14
      Abs. 2–3 AMLR (`sektoraktVerpflichtetZuInternemKanal`). -/
  hinweisgeberTeleologischErwg50 : Ergebnis
  /-- Anwendbarkeit der allgemeinen Richtlinienregel nach dem Sektorvorrang des Art. 3 Abs. 1
      RL (EU) 2019/1937 (`.nein`, sobald die AMLR als Teil-II-Sektorakt ab Geltungsbeginn für
      einen Verpflichteten abschließend in Art. 14 Abs. 2–3 regelt). -/
  hinweisgeberAllgemeineRegelNachArt3Abs1Vorrang : Ergebnis
  /-- Greift am Stichtag `datum` die unionsrechtliche Zuständigkeit und Einrichtungspflicht der
      Aufsichtsbehörden für den externen Meldekanal nach **Art. 60 Abs. 2 i. V. m. Art. 78 Abs. 1
      AMLD6** (`false` vor dem `10. Juli 2027` sowie vor AMLR-Geltungsbeginn für den jeweiligen
      Verpflichteten)? -/
  aufsichtsZustaendigkeitArt60Amld6 : Bool
  /-- Verfügbarkeit des externen Aufsichtskanals nach **Art. 60 Abs. 2 AMLD6** (ergänzend zu
      Art. 10 RL (EU) 2019/1937): `.nein` für Nicht-Verpflichtete sowie vor Inkrafttreten der
      AMLD6 (`9. 7. 2024`, Art. 79) und ohne ausdrückliche vorzeitige nationale Umsetzung vor
      Ablauf der Umsetzungsfrist (`10. 7. 2027`, Art. 78 Abs. 1); ab dem `10. 7. 2027` (und
      AMLR-Geltung) bei normgemäßer Umsetzung `.ja`, über `nationalerArt60KanalVerfuegbar` an die
      tatsächliche nationale Verfügbarkeit (`some true` / `some false`) anpassbar. -/
  externerAufsichtskanalArt60Amld6Verfuegbar : Ergebnis
deriving DecidableEq, Repr

/-- Wertet Art. 14 Abs. 1–3 AMLR, `EuLawLean.Hinweisgeber` (Art. 3 Abs. 1, Art. 8 Abs. 4, Anhang
    Teil II) und den externen Aufsichtskanal des Art. 60 Abs. 2 AMLD6 (zeitlich gebunden an
    Inkrafttreten `9. 7. 2024` nach Art. 79 und Umsetzungsfrist `10. 7. 2027` nach Art. 78 Abs. 1
    AMLD6) live parallel aus. -/
def pruefeAmlrUndHinweisgeberKanal (datum : DatumZahl) (akteur : AkteurKategorieArt3)
    (arbeitnehmer : Nat) (taetigkeitenNurVonEinerNatuerlichenPerson : Bool)
    (nationalerArt60KanalVerfuegbar : Option Bool := none) :
    VergleichAmlrVsHinweisgeber :=
  let amlrAkt := amlrZeitlichAnwendbarFuerAkteur akteur datum
  let verpfl := istVerpflichteterArt3 akteur
  let amlrPflicht := internerMeldekanalPflichtArt14Amlr verpfl taetigkeitenNurVonEinerNatuerlichenPerson
  let stellung := EuLawLean.Hinweisgeber.anhangStellung .amlr_2024_1624
  let nullSchwelle := EuLawLean.Hinweisgeber.unterliegtNullSchwelleArt8Abs4 .amlr_2024_1624
  let lageArt8 : EuLawLean.Hinweisgeber.InternerKanalLageArt8 :=
    { traeger := .privaterSektor
    , arbeitnehmer := arbeitnehmer
    , faelltUnterAnhangTeilIBOderTeilII := amlrAkt && verpfl && nullSchwelle
    , msRisikopflichtArt8Abs7 := some false }
  let vorrangLage : EuLawLean.Hinweisgeber.VorrangUndAusschlussLageArt3 :=
    { EuLawLean.Hinweisgeber.keineAusschluesseArt3 with
      sektoraktTeilII := (stellung == .teilII)
    , frageDurchSektoraktVerbindlichGeregelt := some (amlrAkt && verpfl) }
  let art60Zustaendig : Bool :=
    verpfl && amlrAkt && datum ≥ umsetzungsfristArt60Amld6Datum
  let art60KanalVerfuegbar : Ergebnis :=
    if !verpfl || datum < inkrafttretenAmld6Datum then .nein
    else if art60Zustaendig then
      match nationalerArt60KanalVerfuegbar with
      | some b => vonBool b
      | none => .ja
    else
      match nationalerArt60KanalVerfuegbar with
      | some b => vonBool b
      | none => .nein
  { amlrAktiv := amlrAkt
  , hinweisgeberAnhangStellungAmlr := stellung
  , hinweisgeberNullSchwelleArt8Abs4 := nullSchwelle
  , amlrInternerKanalPflichtArt14 := if amlrAkt then some amlrPflicht else none
  , hinweisgeberWortlautArt8Abs4 :=
      EuLawLean.Hinweisgeber.pflichtInternerKanalArt8NachLesart
        .wortlautArt8Abs4JedeErfassung lageArt8 (amlrAkt && amlrPflicht)
  , hinweisgeberTeleologischErwg50 :=
      EuLawLean.Hinweisgeber.pflichtInternerKanalArt8NachLesart
        .teleologischNachErwG50NurBeiSektorKanalpflicht lageArt8 (amlrAkt && amlrPflicht)
  , hinweisgeberAllgemeineRegelNachArt3Abs1Vorrang :=
      EuLawLean.Hinweisgeber.anwendbarNachArt3 vorrangLage
  , aufsichtsZustaendigkeitArt60Amld6 := art60Zustaendig
  , externerAufsichtskanalArt60Amld6Verfuegbar := art60KanalVerfuegbar }

/-- **Live-Cross-Act-Theorem 6 (AMLR Art. 14 Abs. 3 × Hinweisgeber-RL Teil II / Art. 8 Abs. 4
    & Art. 60 Abs. 2 / Art. 78–79 AMLD6):**
    1. Die AMLR ist im Hinweisgeber-Modell als Anhang **Teil II** (`unterliegtNullSchwelleArt8Abs4 = true`)
       eingestuft.
    2. **Ein-Personen-Verpflichteter** (z. B. Ein-Personen-GmbH als Steuerberater/CASP mit `0`
       Arbeitnehmern, deren Tätigkeiten nur von einer natürlichen Person ausgeführt werden) am
       `10. 7. 2027`:
       - **Art. 14 Abs. 3 AMLR** befreit von der internen Kanalpflicht (`some false`),
       - der strenge Wortlaut des **Art. 8 Abs. 4 Hinweisgeber-RL** liefert dennoch `.ja`
         (Kontrast!),
       - die ErwG-50-Lesart (`.nein`) und der Teil-II-Sektorvorrang nach **Art. 3 Abs. 1** (`.nein`)
         lösen den Widerspruch zugunsten von Art. 14 Abs. 3 AMLR auf,
       - Zuständigkeit und externer Aufsichtskanal nach **Art. 60 Abs. 2 AMLD6** greifen ab
         `10. 7. 2027` (`true` / `.ja`).
    3. **Kleiner Verpflichteter mit `5` Arbeitnehmern** (`< 50`, mehr als eine natürliche Person):
       Art. 14 Abs. 2 AMLR (`some true`) und Art. 8 Abs. 4 Hinweisgeber-RL (beide Lesarten `.ja`)
       greifen gleichlaufend; bei säumiger nationaler Umsetzung (`some false`) bleibt die
       Zuständigkeit `true`, die tatsächliche Kanalverfügbarkeit aber `.nein`.
    4. **Reiner Krypto-Berater (`.caspNurBeratungArt2Nr8`, `5` Arbeitnehmer):** kein AMLR-Verpflichteter
       → weder Art. 14 AMLR (`some false`) noch Nullschwelle über AMLR (`.nein`) noch Art. 60 AMLD6
       (`false` / `.nein`).
    5. **Vor Inkrafttreten (`8. 7. 2024`, Art. 79 AMLD6) und vor Umsetzungsfrist (`9. 7. 2027`,
       Art. 78 Abs. 1 AMLD6):** `amlrAktiv = false`, `amlrInternerKanalPflichtArt14 = none`,
       beide Art.-8-Abs.-4-Lesarten für `< 50` Arbeitnehmer `.nein`,
       `aufsichtsZustaendigkeitArt60Amld6 = false` und `externerAufsichtskanalArt60Amld6Verfuegbar = .nein`.
    6. **Fußballvermittler-GmbH (`.fussballvermittler`, Geltungsbeginn `10. 7. 2029` nach Art. 90
       UAbs. 2):** mit `2` Arbeitnehmern am `8. 7. 2024` und `9. 7. 2029` sind `amlrAktiv = false`,
       `amlrInternerKanalPflichtArt14 = none`, beide Art.-8-Abs.-4-Lesarten `.nein` und Art. 60
       AMLD6 `false`/`.nein`; erst ab `10. 7. 2029` greifen `true`/`some true`/`.ja`/`.ja`/`true`/`.ja`.
       Mit `≥ 50` Arbeitnehmern greift am `9. 7. 2029` dennoch die allgemeine Art.-8-Abs.-3-Schwelle (`.ja`). -/
theorem amlr_vs_hinweisgeber_art14_abs3_und_art8_abs4 :
    let einPersonenGmbH :=
      pruefeAmlrUndHinweisgeberKanal 20270710 (.rechtsSteuerOderTcspBeruf true) 0 true
    let kleinesHaus5Ma :=
      pruefeAmlrUndHinweisgeberKanal 20270710 .caspMitAmlrDienst 5 false
    let kleinesHausSaeumig :=
      pruefeAmlrUndHinweisgeberKanal 20270710 .caspMitAmlrDienst 5 false (some false)
    let nurBeratung5Ma :=
      pruefeAmlrUndHinweisgeberKanal 20270710 .caspNurBeratungArt2Nr8 5 false
    let vorUmsetzungsfrist :=
      pruefeAmlrUndHinweisgeberKanal 20270709 .caspMitAmlrDienst 5 false
    let vorUmsetzungsfristVorzeitig :=
      pruefeAmlrUndHinweisgeberKanal 20270709 .caspMitAmlrDienst 5 false (some true)
    let vorInkrafttretenAmld6 :=
      pruefeAmlrUndHinweisgeberKanal 20240708 .caspMitAmlrDienst 5 false
    let fussballVorInkrafttreten :=
      pruefeAmlrUndHinweisgeberKanal 20240708 .fussballvermittler 2 false
    let fussballVorGeltung :=
      pruefeAmlrUndHinweisgeberKanal 20290709 .fussballvermittler 2 false
    let fussballAbGeltung :=
      pruefeAmlrUndHinweisgeberKanal 20290710 .fussballvermittler 2 false
    let fussball50MaVorGeltung :=
      pruefeAmlrUndHinweisgeberKanal 20290709 .fussballvermittler 50 false
    einPersonenGmbH.hinweisgeberAnhangStellungAmlr = .teilII ∧
    einPersonenGmbH.hinweisgeberNullSchwelleArt8Abs4 = true ∧
    einPersonenGmbH.amlrInternerKanalPflichtArt14 = some false ∧
    einPersonenGmbH.hinweisgeberWortlautArt8Abs4 = .ja ∧
    einPersonenGmbH.hinweisgeberTeleologischErwg50 = .nein ∧
    einPersonenGmbH.hinweisgeberAllgemeineRegelNachArt3Abs1Vorrang = .nein ∧
    einPersonenGmbH.aufsichtsZustaendigkeitArt60Amld6 = true ∧
    einPersonenGmbH.externerAufsichtskanalArt60Amld6Verfuegbar = .ja ∧
    kleinesHaus5Ma.amlrInternerKanalPflichtArt14 = some true ∧
    kleinesHaus5Ma.hinweisgeberWortlautArt8Abs4 = .ja ∧
    kleinesHaus5Ma.hinweisgeberTeleologischErwg50 = .ja ∧
    kleinesHaus5Ma.aufsichtsZustaendigkeitArt60Amld6 = true ∧
    kleinesHaus5Ma.externerAufsichtskanalArt60Amld6Verfuegbar = .ja ∧
    kleinesHausSaeumig.aufsichtsZustaendigkeitArt60Amld6 = true ∧
    kleinesHausSaeumig.externerAufsichtskanalArt60Amld6Verfuegbar = .nein ∧
    nurBeratung5Ma.amlrInternerKanalPflichtArt14 = some false ∧
    nurBeratung5Ma.hinweisgeberWortlautArt8Abs4 = .nein ∧
    nurBeratung5Ma.aufsichtsZustaendigkeitArt60Amld6 = false ∧
    nurBeratung5Ma.externerAufsichtskanalArt60Amld6Verfuegbar = .nein ∧
    vorUmsetzungsfrist.amlrAktiv = false ∧
    vorUmsetzungsfrist.amlrInternerKanalPflichtArt14 = none ∧
    vorUmsetzungsfrist.hinweisgeberWortlautArt8Abs4 = .nein ∧
    vorUmsetzungsfrist.hinweisgeberTeleologischErwg50 = .nein ∧
    vorUmsetzungsfrist.aufsichtsZustaendigkeitArt60Amld6 = false ∧
    vorUmsetzungsfrist.externerAufsichtskanalArt60Amld6Verfuegbar = .nein ∧
    vorUmsetzungsfristVorzeitig.aufsichtsZustaendigkeitArt60Amld6 = false ∧
    vorUmsetzungsfristVorzeitig.externerAufsichtskanalArt60Amld6Verfuegbar = .ja ∧
    vorInkrafttretenAmld6.amlrAktiv = false ∧
    vorInkrafttretenAmld6.hinweisgeberWortlautArt8Abs4 = .nein ∧
    vorInkrafttretenAmld6.hinweisgeberTeleologischErwg50 = .nein ∧
    vorInkrafttretenAmld6.aufsichtsZustaendigkeitArt60Amld6 = false ∧
    vorInkrafttretenAmld6.externerAufsichtskanalArt60Amld6Verfuegbar = .nein ∧
    fussballVorInkrafttreten.amlrAktiv = false ∧
    fussballVorInkrafttreten.amlrInternerKanalPflichtArt14 = none ∧
    fussballVorInkrafttreten.hinweisgeberWortlautArt8Abs4 = .nein ∧
    fussballVorInkrafttreten.hinweisgeberTeleologischErwg50 = .nein ∧
    fussballVorInkrafttreten.aufsichtsZustaendigkeitArt60Amld6 = false ∧
    fussballVorInkrafttreten.externerAufsichtskanalArt60Amld6Verfuegbar = .nein ∧
    fussballVorGeltung.amlrAktiv = false ∧
    fussballVorGeltung.amlrInternerKanalPflichtArt14 = none ∧
    fussballVorGeltung.hinweisgeberWortlautArt8Abs4 = .nein ∧
    fussballVorGeltung.hinweisgeberTeleologischErwg50 = .nein ∧
    fussballVorGeltung.aufsichtsZustaendigkeitArt60Amld6 = false ∧
    fussballVorGeltung.externerAufsichtskanalArt60Amld6Verfuegbar = .nein ∧
    fussballAbGeltung.amlrAktiv = true ∧
    fussballAbGeltung.amlrInternerKanalPflichtArt14 = some true ∧
    fussballAbGeltung.hinweisgeberWortlautArt8Abs4 = .ja ∧
    fussballAbGeltung.hinweisgeberTeleologischErwg50 = .ja ∧
    fussballAbGeltung.aufsichtsZustaendigkeitArt60Amld6 = true ∧
    fussballAbGeltung.externerAufsichtskanalArt60Amld6Verfuegbar = .ja ∧
    fussball50MaVorGeltung.amlrAktiv = false ∧
    fussball50MaVorGeltung.amlrInternerKanalPflichtArt14 = none ∧
    fussball50MaVorGeltung.hinweisgeberWortlautArt8Abs4 = .ja ∧
    fussball50MaVorGeltung.hinweisgeberTeleologischErwg50 = .ja ∧
    fussball50MaVorGeltung.aufsichtsZustaendigkeitArt60Amld6 = false ∧
    fussball50MaVorGeltung.externerAufsichtskanalArt60Amld6Verfuegbar = .nein := by
  decide

/-- **Universalsatz (Art. 60 Abs. 2 i. V. m. Art. 78–79 AMLD6 zeitlich gegatet):**
    1. Vor Inkrafttreten der AMLD6 (`d < 20240709`) besteht für keinen Akteur eine
       Art.-60-Aufsichtszuständigkeit oder -Kanalverfügbarkeit (selbst bei gesetztem
       `nationalerArt60KanalVerfuegbar`).
    2. Vor Ablauf der Umsetzungsfrist (`d < 20270710`) besteht ohne ausdrückliche nationale
       Vorabverfügbarkeit (`none`) weder Art.-60-Zuständigkeit (`false`) noch -Verfügbarkeit
       (`.nein`). -/
theorem amld6_art60_vor_inkrafttreten_und_umsetzungsfrist (d : DatumZahl)
    (akteur : AkteurKategorieArt3) (ma : Nat) (einePerson : Bool) :
    (d < inkrafttretenAmld6Datum → ∀ nat : Option Bool,
      (pruefeAmlrUndHinweisgeberKanal d akteur ma einePerson nat).aufsichtsZustaendigkeitArt60Amld6 = false ∧
      (pruefeAmlrUndHinweisgeberKanal d akteur ma einePerson nat).externerAufsichtskanalArt60Amld6Verfuegbar = .nein) ∧
    (d < umsetzungsfristArt60Amld6Datum →
      (pruefeAmlrUndHinweisgeberKanal d akteur ma einePerson none).aufsichtsZustaendigkeitArt60Amld6 = false ∧
      (pruefeAmlrUndHinweisgeberKanal d akteur ma einePerson none).externerAufsichtskanalArt60Amld6Verfuegbar = .nein) := by
  constructor
  · intro hlt nat
    have hnotge : ¬ (umsetzungsfristArt60Amld6Datum ≤ d) :=
      Nat.not_le.mpr (Nat.lt_trans hlt (by decide))
    simp [pruefeAmlrUndHinweisgeberKanal, hlt, hnotge]
  · intro hlt
    have hnotge : ¬ (umsetzungsfristArt60Amld6Datum ≤ d) := Nat.not_le.mpr hlt
    simp [pruefeAmlrUndHinweisgeberKanal, hnotge]

/-- **Universalsatz (Art. 8 Abs. 4 Hinweisgeber-RL über AMLR zeitlich gegatet nach Art. 90):**
    Solange die AMLR für einen Akteur am Stichtag `d` noch nicht gilt
    (`amlrZeitlichAnwendbarFuerAkteur akteur d = false`):
    1. Bei `< 50` Arbeitnehmern liefern **beide** Art.-8-Abs.-4-Lesarten `.nein` (keine verfrühte
       Nullschwelle über die noch nicht geltende AMLR!), neben `amlrAktiv = false`,
       `amlrInternerKanalPflichtArt14 = none` und `aufsichtsZustaendigkeitArt60Amld6 = false`.
    2. Bei `≥ 50` Arbeitnehmern bleibt die allgemeine Einrichtungspflicht nach Art. 8 Abs. 3
       RL (EU) 2019/1937 in beiden Lesarten `.ja`. -/
theorem amlr_hinweisgeber_art8_abs4_zeitlich_gegatet (d : DatumZahl)
    (akteur : AkteurKategorieArt3) (ma : Nat) (einePerson : Bool) (nat : Option Bool)
    (hInaktiv : amlrZeitlichAnwendbarFuerAkteur akteur d = false) :
    (ma < EuLawLean.Hinweisgeber.schwellePrivatArbeitnehmer →
      (pruefeAmlrUndHinweisgeberKanal d akteur ma einePerson nat).amlrAktiv = false ∧
      (pruefeAmlrUndHinweisgeberKanal d akteur ma einePerson nat).amlrInternerKanalPflichtArt14 = none ∧
      (pruefeAmlrUndHinweisgeberKanal d akteur ma einePerson nat).hinweisgeberWortlautArt8Abs4 = .nein ∧
      (pruefeAmlrUndHinweisgeberKanal d akteur ma einePerson nat).hinweisgeberTeleologischErwg50 = .nein ∧
      (pruefeAmlrUndHinweisgeberKanal d akteur ma einePerson nat).aufsichtsZustaendigkeitArt60Amld6 = false) ∧
    (EuLawLean.Hinweisgeber.schwellePrivatArbeitnehmer ≤ ma →
      (pruefeAmlrUndHinweisgeberKanal d akteur ma einePerson nat).hinweisgeberWortlautArt8Abs4 = .ja ∧
      (pruefeAmlrUndHinweisgeberKanal d akteur ma einePerson nat).hinweisgeberTeleologischErwg50 = .ja) := by
  constructor
  · intro hlt
    have hnotge : ¬ (EuLawLean.Hinweisgeber.schwellePrivatArbeitnehmer ≤ ma) := Nat.not_le.mpr hlt
    simp [pruefeAmlrUndHinweisgeberKanal, hInaktiv,
          EuLawLean.Hinweisgeber.pflichtInternerKanalArt8NachLesart,
          EuLawLean.Hinweisgeber.vonOption, hnotge]
  · intro hge
    simp [pruefeAmlrUndHinweisgeberKanal, hInaktiv,
          EuLawLean.Hinweisgeber.pflichtInternerKanalArt8NachLesart, hge]

end EuLawLean.AMLR
