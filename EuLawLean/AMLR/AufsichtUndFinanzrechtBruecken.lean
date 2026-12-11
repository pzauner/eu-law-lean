import EuLawLean.AMLR.WirtschaftlicheEigentuemerBargeldUndMeldung
import EuLawLean.Geldtransfer.DatenschutzSanktionenUndBruecken
import EuLawLean.MiCA.GeltungUndTokenKategorien
import EuLawLean.MiCA.CaspMarktmissbrauchUndDora
import EuLawLean.Zahlungskonten.KontowechselUndBasiskonto
import EuLawLean.SEPA.EchtzeitueberweisungenUndVoP
import EuLawLean.PSD2.GeltungUndZugang
import EuLawLean.DSGVO.Betroffenenrechte
import EuLawLean.DSGVO.HaftungUndBussgeld

/-!
# EU-Geldwäscheverordnung (AMLR): Übergangsrecht (Art. 89–90, Anhang VI) und fünf Live-Finanzrechts- und Datenschutzbrücken (VO (EU) 2024/1624)

Rechtsakt: Verordnung (EU) 2024/1624 (AMLR), Amtsblattfassung ABl. L, 2024/1624, 19.6.2024
(`32024R1624`, DE/EN/FR ohne Berichtigung), mit fünf echten Live-Cross-Act-Brücken zu:
1. `EuLawLean.Geldtransfer` (TFR II, `02023R1113-20230609`),
2. `EuLawLean.MiCA` (`02023R1114-20240109`),
3. `EuLawLean.Zahlungskonten` (PAD, `32014L0092`),
4. `EuLawLean.SEPA` (`02012R0260-20240408`) & `EuLawLean.PSD2` (`02015L2366-20250117`),
5. `EuLawLean.DSGVO` (`02016R0679-20160504`).

Zentrale Übergangs- und Cross-Act-Befunde in diesem Modul:
* **Zeitlicher Systembruch Art. 80 Abs. 3 Satz 2 vs. Art. 90 UAbs. 2:**
  Art. 90 UAbs. 2 ordnet ohne Vorab-Geltungsklausel an, dass die gesamte Verordnung erst ab dem
  **`10. Juli 2027`** gilt (Fußballvermittler und Profifußballvereine ab **`10. Juli 2029`**).
  Dennoch erlegt Art. 80 Abs. 3 Satz 2 den Mitgliedstaaten bereits bis zum **`10. Oktober 2024`**
  (zwei Jahre und neun Monate vor dem Geltungsbeginn!) eine Mitteilungspflicht für bestehende
  niedrigere Bargeldobergrenzen auf; ebenso laufen zahlreiche AMLA-Mandate (Art. 19 Abs. 9,
  Art. 20 Abs. 3, Art. 28, Art. 69 Abs. 3) bereits am **`10. Juli 2026`** ab.
* **Brücke 1 — AMLR × TFR II (1-Cent-Schwellenbruch an exakt `1.000,00 EUR` & Anhang-VI-Lücke):**
  1. Am **`10. Juli 2027`** ersetzt die AMLR die CDD-, BO- und Bargeldregeln der AMLD4
     (RL (EU) 2015/849) über Art. 89 & Anhang VI AMLR; Anhang VI springt jedoch von
     `Artikel 19 → Artikel 36` direkt zu `Artikel 20` und lässt die durch Art. 38 TFR II
     eingefügten `Art. 18 Abs. 5–6, 19a und 19b AMLD4` ohne Tabellenzeile.
  2. Für gelegentliche Kryptowertetransfers mit einer selbst gehosteten Adresse entsteht ein
     dreistufiges Regime mit scharfem **Schwellenbruch bei exakt `1.000,00 EUR`**:
     - `< 1.000,00 EUR`: TFR II Travel Rule gilt ab `0 EUR`, AMLR Art. 19 Abs. 3 Buchst. b verlangt
       mind. Kunden-ID (Art. 20 Abs. 1 Buchst. a), AMLR Art. 40 verlangt Self-Hosted-Risikominderung,
       TFR II Art. 14 Abs. 5 / 16 Abs. 2 verlangt noch keine Eigentumsprüfung.
     - **Exakt `1.000,00 EUR`**: AMLR Art. 19 Abs. 3 Buchst. a (`≥ 1.000 EUR`) löst bereits die
       **volle CDD** aus, während TFR II Art. 14 Abs. 5 / 16 Abs. 2 (`> 1.000 EUR`) die
       Eigentums- und Kontrollprüfung der selbst gehosteten Adresse **noch nicht** auslöst!
     - `> 1.000,00 EUR`: Beide Pflichten greifen kumulativ.
* **Brücke 2 — AMLR × MiCA (Reine Krypto-Beratung ausgenommen & Art.-79-Verbot überlagert MiCA):**
  Von den zehn MiCA-Kryptowerte-Dienstleistungen (`EuLawLean.MiCA.KryptoDienstleistung`) lösen
  neun die AMLR-Verpflichtetenstellung als CASP aus; die reine **Kryptowerte-Beratung**
  (Art. 3 Abs. 1 Nr. 16 Buchst. h MiCA) ist nach Art. 2 Abs. 1 Nr. 8–9 AMLR ausdrücklich
  ausgenommen. Ab dem `10. 7. 2027` überlagert zudem das unbedingte Verbot anonymer
  Kryptowertekonten und anonymitätsverstärkender Kryptowährungen (Art. 79 Abs. 1 & Art. 2
  Abs. 1 Nr. 25 AMLR) jede MiCA-Verwahr- oder Handelsplattform-Zulassung.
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
* **Brücke 5 — AMLR × DSGVO (`5 + 5` Jahre mit behördlicher Einzelfall-Verlängerung vs. Art. 17 & 83):**
  Anders als Art. 26 Abs. 2 TFR II (generelle mitgliedstaatliche Verlängerung) erlaubt Art. 77
  Abs. 3 UAbs. 2 AMLR eine Verlängerung über `5` Jahre hinaus (bis max. `10` Jahre) nur **von Fall
  zu Fall** auf Verlangen zuständiger Behörden; während der gedeckten AMLR-Frist sperrt Art. 17
  Abs. 3 Buchst. b DSGVO die Löschung, nach Ablauf greift Art. 17 Abs. 1 (vorbehaltlich anderer
  Rechtsgrundlagen). Kommerzielle Weiterverarbeitung (Art. 76 Abs. 4 AMLR) verletzt Art. 5/6
  DSGVO und eröffnet Stufe 2 nach Art. 83 Abs. 5 Buchst. a DSGVO (`20 Mio. EUR` / `4 %`).

Nicht modelliert:
* Institutionelle Aufsichtszuständigkeiten der AMLA nach VO (EU) 2024/1620 und nationale
  Aufsichtsstrukturen nach AMLD6 (RL (EU) 2024/1640) im Detail.
-/

namespace EuLawLean.AMLR

open EuLawLean

/-! ## Wörtliche Zitate (`32024R1624`) -/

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
    Art. 89–90) und TFR II (`EuLawLean.Geldtransfer`: Art. 14/16 Travel Rule ab `0 EUR`,
    Self-Hosted-Eigentumsprüfung `> 1.000 EUR`, AMLD4-Verweisstatus). -/
structure VergleichAmlrVsTfrIIKrypto where
  amlrAktiv : Bool
  tfrIIAktiv : Bool
  tfrIIAmld4VerweisStatusArt19a : EuLawLean.Geldtransfer.Amld4VerweisStatus
  tfrIITravelRuleGilt : Bool
  amlrSorgfaltsUmfangArt19Abs3 : SorgfaltsUmfangArt19
  tfrIISelfHostedEigentumsPruefung : Ergebnis
  amlrSelfHostedRisikominderungArt40 : Ergebnis
  amlrDrittlandsKorrespondenzKonformArt37 : Bool
deriving DecidableEq, Repr

/-- Wertet AMLR und TFR II live parallel für einen gelegentlichen Kryptowertetransfer eines
    Unions-CASP mit einer selbst gehosteten Adresse (Betrag in ganzen Euro `betragEuro`,
    entsprechend `100 * betragEuro` Cent) aus. -/
def pruefeAmlrUndTfrIIKryptoTransfer (datum : DatumZahl) (betragEuro : Nat)
    (art40Pruefung : SelbstGehosteteAdressePruefungArt40)
    (art37Pruefung : CaspKorrespondenzPruefungArt37) : VergleichAmlrVsTfrIIKrypto :=
  let betragCent : Cent := 100 * betragEuro
  let tfrGeltung : EuLawLean.Geldtransfer.KryptoGeltungsFall :=
    { mindestensEinCaspMitSitzInUnion := true
    , konstellation := .caspAnSelbstGehosteteAdresse
    , assetKategorie := .regulaererKryptowert
    , kartenEGeldAusnahmeFuerEmt := none }
  let tfrSelfHosted : EuLawLean.Geldtransfer.SelbstGehosteteAdresseFall :=
    { einzelbetragEuro := betragEuro
    , gesamtbetragVerbundeneEuro := betragEuro
    , anhaltspunkteVerbindung := some false
    , angabenEingeholtUndAufbewahrt := true
    , transferIndividuellIdentifizierbar := true
    , risikoanalyseUndMinderungErfuellt :=
        selbstGehosteteAdresseKonformArt40 art40Pruefung betragCent
    , eigentumOderKontrolleGeprueft := .offen }
  { amlrAktiv := amlrZeitlichAnwendbarFuerAkteur .caspMitAmlrDienst datum
  , tfrIIAktiv := EuLawLean.Geldtransfer.tfrIIZeitlichAnwendbar datum
  , tfrIIAmld4VerweisStatusArt19a :=
      EuLawLean.Geldtransfer.bestimmeAmld4VerweisStatus datum
        .eingefuegtDurchArt38TfrIIOhneTabellenzeile
  , tfrIITravelRuleGilt :=
      EuLawLean.Geldtransfer.kryptoTravelRuleGiltFuerBetrag tfrGeltung betragEuro
  , amlrSorgfaltsUmfangArt19Abs3 :=
      bestimmeSorgfaltsUmfangArt19
        { transaktionsArt := .kryptoTransaktionCasp
        , einzelbetragCent := betragCent
        , verbundeneGesamtCent := betragCent
        , verbunden := some false }
  , tfrIISelfHostedEigentumsPruefung :=
      EuLawLean.Geldtransfer.eigentumsPruefungPflichtSelfHosted
        .wortlautOhneVerknuepfung tfrSelfHosted
  , amlrSelfHostedRisikominderungArt40 :=
      selbstGehosteteAdresseKonformArt40 art40Pruefung betragCent
  , amlrDrittlandsKorrespondenzKonformArt37 :=
      caspKorrespondenzKonformArt37 art37Pruefung }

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

/-- **Live-Cross-Act-Theorem 1b (Dreistufige Krypto-Schwelle & Bruch an exakt `1.000 EUR`):**
    Für einen Self-Hosted-Kryptotransfer am `10. 7. 2027` zeigt der Live-Vergleich zwischen
    AMLR und TFR II drei klar getrennte Zonen:
    1. `500 EUR` (`< 1.000 EUR`): TFR II Travel Rule gilt (`true`), AMLR verlangt mindestens
       Kunden-ID (Art. 19 Abs. 3 Buchst. b) und Art.-40-Risikominderung (`.ja`), TFR II
       verlangt keine Self-Hosted-Eigentumsprüfung (`.nein`).
    2. **Exakt `1.000 EUR` (Cross-Act-Schwellenbruch!):** AMLR Art. 19 Abs. 3 Buchst. a (`≥ 1.000`)
       verlangt bereits **volle CDD** (`.volleSorgfaltArt20Abs1`), während TFR II Art. 14 Abs. 5 /
       16 Abs. 2 (`> 1.000`) die Self-Hosted-Eigentumsprüfung **noch verneint** (`.nein`)!
    3. `1.001 EUR` (`> 1.000 EUR`): AMLR volle CDD UND TFR II Self-Hosted-Eigentumsprüfung
       greifen kumulativ (`.ja`). -/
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
    let z500 := pruefeAmlrUndTfrIIKryptoTransfer 20270710 500 okArt40 okArt37
    let z1000 := pruefeAmlrUndTfrIIKryptoTransfer 20270710 1000 okArt40 okArt37
    let z1001 := pruefeAmlrUndTfrIIKryptoTransfer 20270710 1001 okArt40 okArt37
    z500.tfrIITravelRuleGilt = true ∧
    z500.amlrSorgfaltsUmfangArt19Abs3 = .mindestensIdentifizierungArt20Abs1a ∧
    z500.tfrIISelfHostedEigentumsPruefung = .nein ∧
    z500.amlrSelfHostedRisikominderungArt40 = .ja ∧
    z1000.tfrIITravelRuleGilt = true ∧
    z1000.amlrSorgfaltsUmfangArt19Abs3 = .volleSorgfaltArt20Abs1 ∧
    z1000.tfrIISelfHostedEigentumsPruefung = .nein ∧
    z1001.amlrSorgfaltsUmfangArt19Abs3 = .volleSorgfaltArt20Abs1 ∧
    z1001.tfrIISelfHostedEigentumsPruefung = .ja ∧
    z1001.amlrDrittlandsKorrespondenzKonformArt37 = true := by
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
    `30. 12. 2024` der MiCA-Zulassungspflicht mit `50.000 EUR` Mindestkapital, ist aber nach
    Art. 2 Abs. 1 Nr. 8–9 AMLR **kein** AMLR-Verpflichteter! -/
theorem amlr_vs_mica_reine_beratung_ausgenommen :
    (EuLawLean.MiCA.KryptoDienstleistung.alle.filter istAmlrKryptoDienstleistungArt2Nr8).length = 9 ∧
    (pruefeAmlrUndMiCaCasp 20270710 [.beratung] .regulaeresIdentifiziertesKonto).micaTitelVAktiv = true ∧
    (pruefeAmlrUndMiCaCasp 20270710 [.beratung] .regulaeresIdentifiziertesKonto).micaMindestkapitalEuro = 50_000 ∧
    (pruefeAmlrUndMiCaCasp 20270710 [.beratung] .regulaeresIdentifiziertesKonto).istAmlrVerpflichteter = false ∧
    (pruefeAmlrUndMiCaCasp 20270710 [.verwahrungUndVerwaltung] .regulaeresIdentifiziertesKonto).istAmlrVerpflichteter = true := by
  decide

/-- **Live-Cross-Act-Theorem 2b (Art. 79 AMLR überlagert MiCA-CASP-Verwahrung & Handel ab `10. 7. 2027`):**
    Ein MiCA-zugelassener Verwahrer oder Handelsplattformbetreiber (`.verwahrungUndVerwaltung`,
    `.betriebHandelsplattform`) darf ab dem `10. 7. 2027` weder anonyme Kryptowertekonten noch
    Konten mit systematischen oder optionalen Privacy Coins führen — selbst wenn MiCA Titel V
    schon seit dem `30. 12. 2024` aktiv war. Selbst gehostete Geldbörsen ohne CASP-Kontrolle
    bleiben außerhalb des Art.-79-Verbots (ErwG 160). -/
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
  let amlrFolge := pruefeUnmoeglichkeitCddArt21 cddErfuellt false false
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

/-- Vergleichendes Ergebnis der Live-Brücke zwischen Art. 76–77 AMLR (`5 + 5` Jahre Aufbewahrung
    mit behördlicher Einzelfall-Verlängerung & kommerzielles Verarbeitungsverbot) und
    `EuLawLean.DSGVO` (Art. 17 Löschungsanspruch & Art. 83 Bußgeldstufe). -/
structure VergleichAmlrVsDsgvo where
  amlrAufbewahrungGestuetzt : Ergebnis
  amlrLoeschungspflichtArt77 : Ergebnis
  dsgvoArt17Loeschungsanspruch : Ergebnis
  amlrKommerzielleNutzungZulaessig : Ergebnis
  dsgvoBussgeldStufeBeiKommerzverstoss : EuLawLean.DSGVO.BussgeldStufe
deriving DecidableEq, Repr

/-- Wertet Art. 77 Abs. 3 AMLR, Art. 17 Abs. 1 & Abs. 3 Buchst. b DSGVO sowie Art. 76 Abs. 4 AMLR
    vs. Art. 83 Abs. 5 Buchst. a DSGVO live parallel aus. -/
def pruefeAmlrUndDsgvoAufbewahrung (f : AufbewahrungsFallArt77)
    (anderweitigeDsgvoKonformeRechtsgrundlage : Option Bool) : VergleichAmlrVsDsgvo :=
  let amlrTragt := aufbewahrungAufAmlrGestuetztArt77 f
  let amlrLoesch := loeschungspflichtArt77Abs3 f anderweitigeDsgvoKonformeRechtsgrundlage
  let rechtlichePflichtFortbestehend : Ergebnis :=
    ergebnisOder amlrTragt (vonOption anderweitigeDsgvoKonformeRechtsgrundlage)
  let dsgvoFall : EuLawLean.DSGVO.LoeschungsfallArt17 :=
    { grund := some .rechtlicheVerpflichtungZurLoeschung
    , grundErfuellt := amlrLoesch
    , ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe
    , ausnahmeErforderlich := rechtlichePflichtFortbestehend }
  { amlrAufbewahrungGestuetzt := amlrTragt
  , amlrLoeschungspflichtArt77 := amlrLoesch
  , dsgvoArt17Loeschungsanspruch := EuLawLean.DSGVO.art17LoeschungAnspruch dsgvoFall
  , amlrKommerzielleNutzungZulaessig := verarbeitungZulaessigArt76Abs4 .kommerziellerZweck
  , dsgvoBussgeldStufeBeiKommerzverstoss :=
      EuLawLean.DSGVO.VerstossKategorieArt83.grundsaetzeUndEinwilligung.stufe }

/-- **Live-Cross-Act-Theorem 5 (AMLR `5 + 5` Jahre & Art. 76 Abs. 4 vs. Art. 17 & Art. 83 DSGVO):**
    1. Jahre `0..4` (z. B. `4`): AMLR-Pflichtaufbewahrung sperrt Art. 17 DSGVO über Art. 17
       Abs. 3 Buchst. b (`.nein`).
    2. Jahr `5` ohne behördliches Einzelfallverlangen (`0` Verlängerung) und ohne sonstige
       Rechtsgrundlage (`some false`): AMLR-Löschungspflicht und Art.-17-DSGVO-Anspruch greifen
       gleichlaufend (`.ja`)!
    3. Jahr `9` mit behördlicher Einzelfall-Verlängerung (`5` Jahre, erforderlich `some true`):
       Art. 17 Abs. 3 Buchst. b sperrt die Löschung weiter (`.nein`).
    4. Jahr `10` (selbst bei angeordneter `8`-jähriger Verlängerung, unionsrechtlich gedeckelt auf
       `5 + 5 = 10` Jahre!): AMLR-Grundlage erloschen → Art.-17-Löschungsanspruch greift (`.ja`)!
    5. Kommerzielle Weiterverarbeitung von AMLR-Daten ist nach Art. 76 Abs. 4 AMLR verboten (`.nein`)
       und eröffnet den Bußgeldrahmen der DSGVO-Stufe 2 (`20.000.000 EUR` oder `4 %` Umsatz). -/
theorem amlr_vs_dsgvo_5_plus_5_aufbewahrung_und_art83_bussgeld :
    let j4 := pruefeAmlrUndDsgvoAufbewahrung
      { vollendeteJahre := 4, behoerdlicheEinzelfallVerlaengerungJahre := 0,
        verlaengerungErforderlich := some false } (some false)
    let j5Ohne := pruefeAmlrUndDsgvoAufbewahrung
      { vollendeteJahre := 5, behoerdlicheEinzelfallVerlaengerungJahre := 0,
        verlaengerungErforderlich := some true } (some false)
    let j9Mit := pruefeAmlrUndDsgvoAufbewahrung
      { vollendeteJahre := 9, behoerdlicheEinzelfallVerlaengerungJahre := 5,
        verlaengerungErforderlich := some true } (some false)
    let j10Cap := pruefeAmlrUndDsgvoAufbewahrung
      { vollendeteJahre := 10, behoerdlicheEinzelfallVerlaengerungJahre := 8,
        verlaengerungErforderlich := some true } (some false)
    j4.amlrAufbewahrungGestuetzt = .ja ∧
    j4.dsgvoArt17Loeschungsanspruch = .nein ∧
    j5Ohne.amlrLoeschungspflichtArt77 = .ja ∧
    j5Ohne.dsgvoArt17Loeschungsanspruch = .ja ∧
    j9Mit.amlrAufbewahrungGestuetzt = .ja ∧
    j9Mit.dsgvoArt17Loeschungsanspruch = .nein ∧
    j10Cap.amlrAufbewahrungGestuetzt = .nein ∧
    j10Cap.dsgvoArt17Loeschungsanspruch = .ja ∧
    j10Cap.amlrKommerzielleNutzungZulaessig = .nein ∧
    j10Cap.dsgvoBussgeldStufeBeiKommerzverstoss = .stufe2 ∧
    EuLawLean.DSGVO.imBussgeldrahmenArt83 .stufe2 true 20_000_000 100_000_000 = true ∧
    EuLawLean.DSGVO.imBussgeldrahmenArt83 .stufe2 true 20_000_001 100_000_000 = false := by
  decide

end EuLawLean.AMLR
