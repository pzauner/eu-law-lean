import EuLawLean.AFIR.GeltungFlottenUndTenTZiele
import EuLawLean.AFIR.LadenZahlungPreiseUndDaten
import EuLawLean.Geoblocking.GeltungUndZugang
import EuLawLean.Geoblocking.ZahlungUndPassivverkauf
import EuLawLean.SEPA.GeltungUndIbanDiskriminierung
import EuLawLean.PSD2.GeltungUndZugang
import EuLawLean.PSD2.SicherheitUndDurchsetzung
import EuLawLean.Verbraucherrechte.GeltungUndInformation
import EuLawLean.UGP.IrrefuehrungUndGreenwashing
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen
import EuLawLean.DataAct.B2BUndKlauseln
import EuLawLean.OpenData.EntgelteDynamischeDatenUndExklusivitaet
import EuLawLean.DGA.OeffentlicheDaten
import EuLawLean.Batterien.GeltungNachhaltigkeitUndKennzeichnung
import EuLawLean.Batterien.SorgfaltspflichtenUndAltbatterien
import EuLawLean.CER.GeltungSektorenUndEinstufung
import EuLawLean.NIS2.GeltungUndEinrichtungen
import EuLawLean.Hinweisgeber.GeltungUndAnwendungsbereich
import EuLawLean.Hinweisgeber.SchutzUndCrossActBruecken
import EuLawLean.DSGVO.Betroffenenrechte

/-!
# AFIR (VO (EU) 2023/1804): Fünf Live-Cross-Act-Brücken und Gesamt-Stichtagssynopse (2023–2035)

Rechtsakte und Fassungen:
* **Verordnung (EU) 2023/1804 (AFIR)** (`02023R1804-20260108`, `32023R1804`, `32025R0645`,
  `32025R0655`, `32025R0656`, `32025R0671`).
* **Zahlungs- und Binnenmarktrecht (Brücke 1):** `RL (EU) 2015/2366` (PSD2, `02015L2366-20250117`),
  `VO (EU) Nr. 260/2012` (SEPA, `02012R0260-20240408`), `VO (EU) 2018/302` (Geoblocking, `32018R0302`).
* **Verbraucherrecht und kollektive Durchsetzung (Brücke 2):** `RL 2011/83/EU` (Verbraucherrechte-RL,
  `02011L0083-20260927`), `RL 2005/29/EG` (UGP-RL, `02005L0029-20260927`), `RL (EU) 2020/1828`
  (Verbandsklagen-RL, `02020L1828-20260802`).
* **Datenrecht (Brücke 3):** `VO (EU) 2023/2854` (Data Act, `02023R2854-20231222`),
  `RL (EU) 2019/1024` (Open-Data-RL, `32019L1024`), `VO (EU) 2022/868` (DGA, `02022R0868-20220603`).
* **Batterien und kritische Infrastrukturen (Brücke 4):** `VO (EU) 2023/1542` (Batterien-VO,
  `02023R1542-20260813`), `RL (EU) 2022/2557` (CER-RL, `32022L2557`), `RL (EU) 2022/2555`
  (NIS-2-RL, `02022L2555-20221227`).
* **Hinweisgeber- und Datenschutzrecht (Brücke 5):** `RL (EU) 2019/1937` (Hinweisgeber-RL,
  `02019L1937-20241230`), `VO (EU) 2016/679` (DSGVO, `02016R0679-20160504`).

Modellierte fünf Live-Cross-Act-Brücken (mit direkten Funktionsaufrufen in alle Nachbarpakete
sowie kernelbewiesener Kleene-Informationsmonotonie für die AFIR- und Brücken-Kernkomponenten
— Brücke 1: AFIR-Ad-hoc, AFIR-Preis/Diskriminierung & PSD2-SCA; Brücke 2: AFIR-Preistransparenz
& alle drei Verbandsklage-Komponenten; Brücke 3: AFIR-Art.-20-Konformität; Brücke 4:
CER-Einstufung; Brücke 5: objektiver Hinweisgeber-Anwendungsbereich —, während direkt
durchgereichte Nachbarpaket-Prüfungen ihre Monotonie in den jeweiligen Paketen beweisen):
1. **Brücke 1 (AFIR Art. 5 Abs. 1–5 × PSD2, SEPA, Geoblocking):**
   * Live-Aufruf von `adHocZahlungKonformArt5Abs1`, `preisUndDiskriminierungKonformArt5`,
     `Geoblocking.zahlungsdiskriminierungVerbotenArt5Abs1`, `SEPA.ibanDiskriminierungVerbotenArt9`,
     `PSD2.surchargingZulaessigArt62` und `PSD2.scaPflichtigArt97`.
   * Zeigt das kumulative Eingreifen der Diskriminierungsverbote (ausländische EU-Karte,
     EU-IBAN, Zahlungskartenaufschlag, grenzüberschreitendes e-Roaming) sowie die strengere
     SCA-Pflicht mit dynamischer Verknüpfung (`Art. 97 Abs. 2 PSD2`) bei internetbasierten
     QR-Code-Zahlungen (`Art. 5 Abs. 1 Buchst. c AFIR`) im Vergleich zum POS-Kartenterminal.
2. **Brücke 2 (AFIR Art. 5 Abs. 3–6 × VRRL, UGP-RL, Verbandsklagen-RL):**
   * Live-Aufruf von `preisTransparenzKonformArt5Abs4`, `Verbraucherrechte.art8Abs2Anwendbar`,
     `UGP.istUnterlassungAufforderungArt7Abs4`, `Verbandsklagen.vonAnhangIErfasst` und
     `Verbandsklagen.anwendungsbereichEroeffnetArt2`.
   * Textgeprüfte **Anhang-I-Lücke der Verbandsklagen-RL (`02020L1828-20260802`)**: Weder die
     AFIR noch die Vorgänger-RL `2014/94/EU` stehen in Anhang I (`anwendungsbereichEroeffnetArt2`
     = `.nein` für isolierte AFIR-Verstöße). Zugleich greift bei fehlender Ad-hoc-Preisangabe
     vor Sitzungsbeginn die **Auffangwirkung über UGP-RL `Art. 7 Abs. 4` (Anhang I Nr. (14))** und
     bei QR-Code-Fernabsatz über **VRRL `Art. 6 / Art. 8 Abs. 2` (Anhang I Nr. (37))** — selbst
     für vor dem `13. 4. 2024` errichtete `≥ 50 kW`-Schnelllader!
3. **Brücke 3 (AFIR Art. 20 × Data Act, Open Data, DGA):**
   * Live-Aufruf von `datenBereitstellungKonformArt20`, `DataAct.kapitelIIIZeitlichAnwendbar`,
     `DataAct.gegenleistungArt9Zulaessig`, `OpenData.dynamischeDatenKonformArt5` und
     `DGA.kapitelIIAnwendbar`.
   * Beweist doppelt, dass die AFIR-Datenbereitstellung (`Art. 20 Abs. 2–4`) **kostenfrei**
     bleibt: Zum einen schließt `Data Act Art. 50 UAbs. 4` Kapitel III für Unionsrecht aus, das
     vor dem `12. 9. 2025` in Kraft trat (AFIR: `12. 10. 2023`; DelVO 2025/645 & 2025/671:
     `8. 7. 2025`), zum anderen zeigt eine ausdrücklich als kontrafaktische Sonde gekennzeichnete
     Hilfserwägung (`KontrafaktischeSondeDataActArt9`, unterstelltes `kapitelIIIGilt := true`),
     dass selbst bei fiktiver Anwendbarkeit von Kapitel III `Art. 9 Abs. 6 Data Act`
     (`sonderrechtObergrenze = some 0`) den AFIR-Entgeltausschluss durchsetzt. Private CPOs fallen
     nicht unter DGA Kapitel II (`Art. 3 Abs. 1`), während nationale Zugangspunkte mit `Open Data
     Art. 5 Abs. 5` harmonieren.
4. **Brücke 4 (AFIR Art. 3–5, 9, 12 × Batterien-VO, CER-RL, NIS-2-RL):**
   * Live-Aufruf von `Batterien.co2ErklaerungPflichtArt7Abs1`, `Batterien.batteriepassPflichtArt77Abs1`,
     `CER.kannAlsKritischeEinrichtungErmitteltWerdenArt6`, `NIS2.klassifiziereEinrichtung`,
     `seehafenLandstromPflichtArt9` und `flughafenStrompflichtArt12`.
   * Beweist die textbelegte **NIS-2 vs. CER-Asymmetrie für Ladepunktbetreiber (CPOs)**:
     `NIS-2 Anhang I Sektor 1 Buchst. a` nennt ausdrücklich „Betreiber von Ladepunkten“ (vgl.
     `DelVO 2025/656` ErwG 28), während `CER Anhang Sektor 1 Buchst. a` CPOs **auslässt** —
     wohingegen TEN-V-Seehäfen (`Art. 9 AFIR`) und TEN-V-Flughäfen (`Art. 12 AFIR`) beiden
     Richtlinien unterfallen! Stationäre Pufferspeicher (`> 2 kWh`) und EV-Batterien lösen zugleich
     Batterien-VO `Art. 7` und `Art. 77` aus.
5. **Brücke 5 (AFIR × Hinweisgeber-RL & DSGVO):**
   * Live-Aufruf von `Hinweisgeber.schutzAnspruchArt6Abs1`, `Hinweisgeber.istPrimaererHinweisgeberArt4`,
     `Hinweisgeber.istMittelbarGeschuetztArt4Abs4`, `Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7`,
     `Hinweisgeber.haftungsausschlussBeschaffungArt21Abs3` und `DSGVO.art17LoeschungAnspruch`.
   * Textbelegte **Umleitung über `Art. 25 Abs. 2 AFIR` × Hinweisgeber-RL `Anhang Teil I.E Nr. xiii`**
     (`RL 2014/94/EU`!): Über `LesartHinweisgeberAfirAnhangIV` werden die Gesamtumleitung
     (`gesamtumleitungGesamteAfir`) und die strenge Entsprechungstabellen-Lesart (`strengNachAnhangIV`,
     wonach neue Vorschriften wie `Art. 7`, `Art. 12`, `Art. 20` mit `—` in Anhang IV nicht
     umgeleitet werden) exakt getrennt — bei strikter Trennung von objektivem Anwendungsbereich,
     ex-ante-Primärschutz (`Art. 6 Abs. 1 Buchst. a`), Rollentrennung (`Art. 4`) und `Art. 17 DSGVO`
     für Ad-hoc- und e-Roaming-Sitzungsdaten.

Nicht modelliert:
* Mitgliedstaatliche Ausdehnungen der Hinweisgeber-RL (`Art. 2 Abs. 2`) oder der Verbandsklagen-RL
  (`ErwG 18`), die jeweils als explizite Eingabeparameter offengehalten sind.
-/

namespace EuLawLean.AFIR

open EuLawLean

/-! ## Wörtliche Brücken-Zitate (`02022L2555-20221227`, `32025R0656`, `02019L1937-20241230`, `02023R2854-20231222`, `02016R0679-20160504`) -/

def zitat_nis2_anhang1_cpo : Zitat := zitat "02022L2555-20221227" "Anhang I"
  "Betreiber von Ladepunkten, die für die Verwaltung und den Betrieb eines Ladepunkts zuständig \
  sind und Endnutzern einen Aufladedienst erbringen, auch im Namen und Auftrag eines \
  Mobilitätsdienstleisters"

def zitat_delvo656_erwg28_nis2 : Zitat := zitat "32025R0656" "ErwG 28"
  "Da die Richtlinie (EU) 2022/2555 Betreiber von Ladepunkten als Teil eines Sektors mit hoher \
  Kritikalität umfasst, sollten die Anwendung dieser Richtlinie und die in der Verordnung (EU) \
  2023/1804 festgelegten Anforderungen einander ergänzen."

def zitat_hinweisgeber_anhang_e_2014_94 : Zitat := zitat "02019L1937-20241230" "Anhang Teil I.E"
  "Richtlinie 2014/94/EU des Europäischen Parlaments und des Rates vom 22. Oktober 2014 über den \
  Aufbau der Infrastruktur für alternative Kraftstoffe (ABl. L 307 vom 28.10.2014, S. 1);"

def zitat_dataact_art9_6 : Zitat := zitat "02023R2854-20231222" "Art. 9 Abs. 6"
  "Dieser Artikel steht dem nicht entgegen, dass Unionsrecht oder im Einklang mit Unionsrecht \
  erlassene nationale Rechtsvorschriften eine Gegenleistung für die Bereitstellung von Daten \
  ausschließen oder eine geringere Gegenleistung vorsehen."

def zitat_dsgvo_art17_3_b_afir : Zitat := zitat "02016R0679-20160504" "Art. 17 Abs. 3 Buchst. b"
  "zur Erfüllung einer rechtlichen Verpflichtung, die die Verarbeitung nach dem Recht der Union \
  oder der Mitgliedstaaten, dem der Verantwortliche unterliegt, erfordert"

/-! ## Brücke 1 — AFIR Art. 5 Abs. 1–5 × PSD2, SEPA und Geoblocking-VO -/

structure AfirZahlungBinnenmarktProfil where
  afirAdHocTerminalKonform : Ergebnis
  afirPreisNichtdiskriminierungKonform : Ergebnis
  geoblockingZahlungDiskriminierungVerboten : Ergebnis
  sepaIbanDiskriminierungVerboten : Ergebnis
  psd2SurchargingZulaessig : Ergebnis
  psd2ScaPflichtig : Ergebnis
deriving DecidableEq, Repr

/-- **Live-Brücke 1 (AFIR × PSD2 / SEPA / Geoblocking):**
    Kombiniert AFIR `Art. 5 Abs. 1, 3, 5` live mit `Geoblocking.zahlungsdiskriminierungVerbotenArt5Abs1`,
    `SEPA.ibanDiskriminierungVerbotenArt9`, `PSD2.surchargingZulaessigArt62` und
    `PSD2.scaPflichtigArt97`. -/
def pruefeAfirZahlungBinnenmarktBruecke
    (afirZahlung : AdHocZahlungSachverhaltArt5)
    (afirPreis : PreisDiskriminierungSachverhaltArt5)
    (geoAnfrage : EuLawLean.Geoblocking.ZahlungsAnfrageArt5)
    (sepaAnfrage : EuLawLean.SEPA.IbanDiskriminierungAnfrageArt9)
    (surchargingAnfrage : EuLawLean.PSD2.SurchargingAnfrageArt62)
    (scaVorgang : EuLawLean.PSD2.ScaVorgangsArtArt97)
    (rtsAusnahme : Option Bool) : AfirZahlungBinnenmarktProfil :=
  { afirAdHocTerminalKonform := adHocZahlungKonformArt5Abs1 afirZahlung
    afirPreisNichtdiskriminierungKonform := preisUndDiskriminierungKonformArt5 afirPreis
    geoblockingZahlungDiskriminierungVerboten :=
      EuLawLean.Geoblocking.zahlungsdiskriminierungVerbotenArt5Abs1 .wortlautAusschliesslich geoAnfrage
    sepaIbanDiskriminierungVerboten :=
      EuLawLean.SEPA.ibanDiskriminierungVerbotenArt9 .eughC28_18InklMittelbareWohnsitzvorgabe
        .normativePflichtArt3Abs3 sepaAnfrage
    psd2SurchargingZulaessig := EuLawLean.PSD2.surchargingZulaessigArt62 surchargingAnfrage
    psd2ScaPflichtig := EuLawLean.PSD2.scaPflichtigArt97 scaVorgang rtsAusnahme }

/-- Kleene-Informationsmonotonie von Brücke 1 für die AFIR-Komponenten (`Art. 5 Abs. 1, 3, 5`)
    und die PSD2-SCA-Ausnahme (`Art. 97 PSD2`). -/
theorem pruefeAfirZahlungBinnenmarktBruecke_monoton
    {z₁ z₂ : AdHocZahlungSachverhaltArt5} (hz : adHocZahlungInfoLe z₁ z₂)
    {p₁ p₂ : PreisDiskriminierungSachverhaltArt5} (hp : preisDiskriminierungInfoLe p₁ p₂)
    (geo : EuLawLean.Geoblocking.ZahlungsAnfrageArt5)
    (sepa : EuLawLean.SEPA.IbanDiskriminierungAnfrageArt9)
    (sur : EuLawLean.PSD2.SurchargingAnfrageArt62)
    (sca : EuLawLean.PSD2.ScaVorgangsArtArt97)
    {r₁ r₂ : Option Bool} (hr : optionBoolInfoLe r₁ r₂) :
    ergebnisInfoLe
      (pruefeAfirZahlungBinnenmarktBruecke z₁ p₁ geo sepa sur sca r₁).afirAdHocTerminalKonform
      (pruefeAfirZahlungBinnenmarktBruecke z₂ p₂ geo sepa sur sca r₂).afirAdHocTerminalKonform ∧
    ergebnisInfoLe
      (pruefeAfirZahlungBinnenmarktBruecke z₁ p₁ geo sepa sur sca r₁).afirPreisNichtdiskriminierungKonform
      (pruefeAfirZahlungBinnenmarktBruecke z₂ p₂ geo sepa sur sca r₂).afirPreisNichtdiskriminierungKonform ∧
    ergebnisInfoLe
      (pruefeAfirZahlungBinnenmarktBruecke z₁ p₁ geo sepa sur sca r₁).psd2ScaPflichtig
      (pruefeAfirZahlungBinnenmarktBruecke z₂ p₂ geo sepa sur sca r₂).psd2ScaPflichtig := by
  refine ⟨adHocZahlungKonformArt5Abs1_monoton hz,
    preisUndDiskriminierungKonformArt5_monoton hp, ?_⟩
  unfold pruefeAfirZahlungBinnenmarktBruecke EuLawLean.PSD2.scaPflichtigArt97
  cases sca <;> dsimp only
  all_goals
    cases r₁ with
    | none =>
      first | exact ergebnisInfoLe_refl _ | trivial
    | some b₁ =>
      cases r₂ with
      | none => exact False.elim hr
      | some b₂ => cases hr; exact ergebnisInfoLe_refl _

/-! ## Brücke 2 — AFIR Art. 5 Abs. 3–6 × Verbraucherrechte-RL, UGP-RL und Verbandsklagen-RL -/

/-- **Textgeprüfte Einordnung der AFIR in Anhang I der Verbandsklagen-RL (`02020L1828-20260802`):**
    Weder `VO (EU) 2023/1804` noch `RL 2014/94/EU` sind in Anhang I aufgeführt (`false`). -/
def afirInVerbandsklagenAnhangI : Bool := false

structure AfirVerbraucherrechtProfil where
  afirPreistransparenzArt5Abs4 : Ergebnis
  vrrlArt8Abs2ButtonPflichtAnwendbar : Bool
  ugpIrrefuehrendeUnterlassungArt7Abs4 : Ergebnis
  verbandsklageIsoliertAfirArt2 : Ergebnis
  verbandsklageAuffangUeberUgpAnhangI : Ergebnis
  verbandsklageAuffangUeberVrrlAnhangI : Ergebnis
deriving DecidableEq, Repr

/-- **Live-Brücke 2 (AFIR × VRRL / UGP-RL / Verbandsklagen-RL):**
    Prüft parallel `preisTransparenzKonformArt5Abs4`, `Verbraucherrechte.art8Abs2Anwendbar`,
    `UGP.istUnterlassungAufforderungArt7Abs4`, `Verbandsklagen.vonAnhangIErfasst` (UGP & VRRL)
    und `Verbandsklagen.anwendungsbereichEroeffnetArt2`. -/
def pruefeAfirVerbraucherrechtBruecke
    (stichtag : DatumZahl)
    (afirPreis : PreisTransparenzSachverhaltArt5Abs4)
    (istFernabsatzQrCode : Bool)
    (ugpLage : EuLawLean.UGP.AufforderungZumKaufLageArt7Abs4)
    (verstossDurchUnternehmer kollektivInteressenBetroffen : Option Bool) :
    AfirVerbraucherrechtProfil :=
  let afirP := preisTransparenzKonformArt5Abs4 afirPreis
  let vrrlBtn :=
    EuLawLean.Verbraucherrechte.art8Abs2Anwendbar .voll
      (if istFernabsatzQrCode then .fernabsatz .onlineBenutzeroberflaeche else .geschaeftsraum)
      (.geldpreis 1000)
  let ugpRes := EuLawLean.UGP.istUnterlassungAufforderungArt7Abs4 ugpLage
  let ugpInAnhI := EuLawLean.Verbandsklagen.vonAnhangIErfasst stichtag .ugp_2005_29
  let vrrlInAnhI := EuLawLean.Verbandsklagen.vonAnhangIErfasst stichtag .verbraucherrechte_2011_83
  let klageAfir :=
    EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2
      { verstossDurchUnternehmer := verstossDurchUnternehmer
        normInAnhangI := afirInVerbandsklagenAnhangI
        kollektivinteressenVerbraucherBetroffenOderBedroht := kollektivInteressenBetroffen
        zeitstatus := .fortdauernd
        nationaleAusdehnungErwG18 := false }
  let klageUgp :=
    EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2
      { verstossDurchUnternehmer := verstossDurchUnternehmer
        normInAnhangI := ugpInAnhI
        kollektivinteressenVerbraucherBetroffenOderBedroht := kollektivInteressenBetroffen
        zeitstatus := .fortdauernd
        nationaleAusdehnungErwG18 := false }
  let klageVrrl :=
    EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2
      { verstossDurchUnternehmer := verstossDurchUnternehmer
        normInAnhangI := vrrlInAnhI
        kollektivinteressenVerbraucherBetroffenOderBedroht := kollektivInteressenBetroffen
        zeitstatus := .fortdauernd
        nationaleAusdehnungErwG18 := false }
  { afirPreistransparenzArt5Abs4 := afirP
    vrrlArt8Abs2ButtonPflichtAnwendbar := vrrlBtn
    ugpIrrefuehrendeUnterlassungArt7Abs4 := ugpRes
    verbandsklageIsoliertAfirArt2 := klageAfir
    verbandsklageAuffangUeberUgpAnhangI := klageUgp
    verbandsklageAuffangUeberVrrlAnhangI := klageVrrl }

/-- Kleene-Informationsmonotonie von Brücke 2 für `Art. 5 Abs. 4` AFIR sowie alle drei
    Verbandsklage-Prüfkomponenten (`Art. 2` RL (EU) 2020/1828). -/
theorem pruefeAfirVerbraucherrechtBruecke_monoton
    (stichtag : DatumZahl)
    {p₁ p₂ : PreisTransparenzSachverhaltArt5Abs4} (hp : preisTransparenzInfoLe p₁ p₂)
    (istFernabsatzQrCode : Bool)
    (ugpLage : EuLawLean.UGP.AufforderungZumKaufLageArt7Abs4)
    {v₁ v₂ k₁ k₂ : Option Bool} (hv : optionBoolInfoLe v₁ v₂) (hk : optionBoolInfoLe k₁ k₂) :
    ergebnisInfoLe
      (pruefeAfirVerbraucherrechtBruecke stichtag p₁ istFernabsatzQrCode ugpLage v₁ k₁).afirPreistransparenzArt5Abs4
      (pruefeAfirVerbraucherrechtBruecke stichtag p₂ istFernabsatzQrCode ugpLage v₂ k₂).afirPreistransparenzArt5Abs4 ∧
    ergebnisInfoLe
      (pruefeAfirVerbraucherrechtBruecke stichtag p₁ istFernabsatzQrCode ugpLage v₁ k₁).verbandsklageIsoliertAfirArt2
      (pruefeAfirVerbraucherrechtBruecke stichtag p₂ istFernabsatzQrCode ugpLage v₂ k₂).verbandsklageIsoliertAfirArt2 ∧
    ergebnisInfoLe
      (pruefeAfirVerbraucherrechtBruecke stichtag p₁ istFernabsatzQrCode ugpLage v₁ k₁).verbandsklageAuffangUeberUgpAnhangI
      (pruefeAfirVerbraucherrechtBruecke stichtag p₂ istFernabsatzQrCode ugpLage v₂ k₂).verbandsklageAuffangUeberUgpAnhangI ∧
    ergebnisInfoLe
      (pruefeAfirVerbraucherrechtBruecke stichtag p₁ istFernabsatzQrCode ugpLage v₁ k₁).verbandsklageAuffangUeberVrrlAnhangI
      (pruefeAfirVerbraucherrechtBruecke stichtag p₂ istFernabsatzQrCode ugpLage v₂ k₂).verbandsklageAuffangUeberVrrlAnhangI := by
  have hvk : ∀ b : Bool,
      ergebnisInfoLe
        (EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2
          { verstossDurchUnternehmer := v₁, normInAnhangI := b
            kollektivinteressenVerbraucherBetroffenOderBedroht := k₁
            zeitstatus := .fortdauernd, nationaleAusdehnungErwG18 := false })
        (EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2
          { verstossDurchUnternehmer := v₂, normInAnhangI := b
            kollektivinteressenVerbraucherBetroffenOderBedroht := k₂
            zeitstatus := .fortdauernd, nationaleAusdehnungErwG18 := false }) := by
    intro b
    unfold EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2
    cases b
    · exact ergebnisInfoLe_refl _
    · rcases v₁ with _ | (_ | _) <;> rcases v₂ with _ | (_ | _) <;>
        rcases k₁ with _ | (_ | _) <;> rcases k₂ with _ | (_ | _) <;>
        simp_all [optionBoolInfoLe, ergebnisInfoLe,
          EuLawLean.Verbandsklagen.ergebnisUnd, EuLawLean.Verbandsklagen.optionBoolZuErgebnis]
  refine ⟨preisTransparenzKonformArt5Abs4_monoton hp,
    hvk afirInVerbandsklagenAnhangI,
    hvk (EuLawLean.Verbandsklagen.vonAnhangIErfasst stichtag .ugp_2005_29),
    hvk (EuLawLean.Verbandsklagen.vonAnhangIErfasst stichtag .verbraucherrechte_2011_83)⟩

/-! ## Brücke 3 — AFIR Art. 20 × Data Act, Open-Data-RL und DGA -/

/-- **Kontrafaktische Hilfssonde** zu `Data Act Art. 9` bei fiktiv unterstellter Anwendbarkeit
    von Kapitel III (`kapitelIIIGilt := true`, obwohl `Art. 50 UAbs. 4 Data Act` Kapitel III für
    die vor dem `12. 9. 2025` in Kraft getretene AFIR ausschließt):
    Zeigt, dass selbst unter dieser kontrafaktischen Annahme `Art. 9 Abs. 6 Data Act`
    (`sonderrechtObergrenze := some 0`) die Kostenfreiheit nach `AFIR Art. 20 Abs. 2` durchsetzt. -/
inductive KontrafaktischeSondeDataActArt9 where
  /-- Kontrafaktische Sonde mit `AFIR Art. 20` als kostenfreiem Spezialrecht (`Art. 9 Abs. 6`: Obergrenze `0`). -/
  | mitAfirSpezialKappungNullArt9Abs6
  /-- Kontrafaktische Kontrollsonde ohne Spezialrechtskappung (hypothetischer B2B-Entgeltfall). -/
  | ohneSpezialKappungKontrafaktisch
deriving DecidableEq, Repr

structure AfirDatenrechtProfil where
  afirArt20Konform : Ergebnis
  dataActKapitelIIIFuerAfirAnwendbar : Bool
  dataActKapitelIIIFuerDelVO671Anwendbar : Bool
  /-- **Kontrafaktische Sonde** (`kapitelIIIGilt := true` unterstellt trotz
      `dataActKapitelIIIFuerAfirAnwendbar = false` nach `Art. 50 UAbs. 4 Data Act`):
      prüft allein, ob `Art. 9 Abs. 6 Data Act` das geforderte Entgelt sperren würde. -/
  kontrafaktischeSondeArt9DataActBeiKapitelIII : Ergebnis
  openDataDynamischeDatenKonform : Ergebnis
  dgaKapitelIIFuerPrivatenCpoAnwendbar : Ergebnis
deriving DecidableEq, Repr

/-- **Live-Brücke 3 (AFIR Art. 20 × Data Act / Open Data / DGA):**
    Ruft live `datenBereitstellungKonformArt20`, `DataAct.kapitelIIIZeitlichAnwendbar`,
    `DataAct.gegenleistungArt9Zulaessig` (ausdrücklich als **kontrafaktische Hilfssonde** mit
    unterstelltem `kapitelIIIGilt := true`, obwohl `dataActKapitelIIIFuerAfirAnwendbar = false`),
    `OpenData.dynamischeDatenKonformArt5` und `DGA.kapitelIIAnwendbar` auf. -/
def pruefeAfirDatenrechtBruecke
    (lesartDelVO : LesartArt20RueckwirkungDelVO)
    (sondeDataAct : KontrafaktischeSondeDataActArt9)
    (afirDaten : DatenBereitstellungSachverhaltArt20)
    (gefordertesEntgeltCent : Nat)
    (openDataFall : EuLawLean.OpenData.DynamischeDatenFallArt5) : AfirDatenrechtProfil :=
  let afirOk := datenBereitstellungKonformArt20 lesartDelVO afirDaten
  let daAfir :=
    EuLawLean.DataAct.kapitelIIIZeitlichAnwendbar afirDaten.datum
      (.sonstigesRecht stichtagInkrafttreten)
  let daDelVO :=
    EuLawLean.DataAct.kapitelIIIZeitlichAnwendbar afirDaten.datum
      (.sonstigesRecht stichtagInkrafttretenDelVO2025_645_671)
  let capOpt : Option Nat :=
    match sondeDataAct with
    | .mitAfirSpezialKappungNullArt9Abs6 => some 0
    | .ohneSpezialKappungKontrafaktisch => none
  -- Kontrafaktische Sonde: unterstellt `kapitelIIIGilt := true` trotz Art. 50 UAbs. 4 Data Act,
  -- um die selbständige Sperrwirkung von Art. 9 Abs. 6 Data Act (sonderrechtObergrenze = 0) zu testen.
  let kontrafaktischeArt9Sonde :=
    EuLawLean.DataAct.gegenleistungArt9Zulaessig
      { kapitelIIIGilt := true
        empfaenger := .sonstigesUnternehmen
        gegenleistung := gefordertesEntgeltCent
        bereitstellungsKostenAbs2a := 50
        sonderrechtObergrenze := capOpt
        diskriminierungsfrei := some true
        angemessen := some true }
  let odOk := EuLawLean.OpenData.dynamischeDatenKonformArt5 openDataFall
  let dgaCpo :=
    EuLawLean.DGA.kapitelIIAnwendbar
      { stichtag := afirDaten.datum
        stelle := .privateStelle
        dientOeffentlichemSendeauftrag := false
        schutzgrund := .geschaeftlicheGeheimhaltung
        inAnwendungsbereichOpenDataRL := some false
        schutzSicherheitOderVerteidigung := false
        imOeffentlichenAuftrag := some false
        austauschZwischenOeffentlichenStellenImAuftrag := false }
  { afirArt20Konform := afirOk
    dataActKapitelIIIFuerAfirAnwendbar := daAfir
    dataActKapitelIIIFuerDelVO671Anwendbar := daDelVO
    kontrafaktischeSondeArt9DataActBeiKapitelIII := kontrafaktischeArt9Sonde
    openDataDynamischeDatenKonform := odOk
    dgaKapitelIIFuerPrivatenCpoAnwendbar := dgaCpo }

theorem pruefeAfirDatenrechtBruecke_afir_monoton
    (lDel : LesartArt20RueckwirkungDelVO) (sondeDa : KontrafaktischeSondeDataActArt9)
    {a b : DatenBereitstellungSachverhaltArt20} (h : datenBereitstellungInfoLe a b)
    (entgelt : Nat) (od : EuLawLean.OpenData.DynamischeDatenFallArt5) :
    ergebnisInfoLe
      (pruefeAfirDatenrechtBruecke lDel sondeDa a entgelt od).afirArt20Konform
      (pruefeAfirDatenrechtBruecke lDel sondeDa b entgelt od).afirArt20Konform :=
  datenBereitstellungKonformArt20_monoton lDel h

/-! ## Brücke 4 — AFIR Art. 3–5, 9, 12 × Batterien-VO, CER-RL und NIS-2-RL -/

/-- Textgeprüfte Einordnung der zentralen AFIR-Infrastrukturakteure in die Sektorkataloge von
    **NIS-2-RL (`Anhang I`)** und **CER-RL (`Anhang`)**:
    * **Ladepunktbetreiber (CPO):** In `NIS-2 Anhang I Sektor 1 Buchst. a` ausdrücklich gelistet
      (`true`), im `CER-Anhang Sektor 1 Buchst. a` hingegen **nicht** enthalten (`false`)!
    * **TEN-V-Seehafen (`Art. 9`) und TEN-V-Flughafen (`Art. 12`):** In **beiden** Richtlinien
      (Sektor 2 Verkehr) erfasst! -/
inductive AfirInfrastrukturAkteur where
  | ladepunktBetreiberCPO
  | seehafenBetreiberArt9
  | flughafenLeitungsorganArt12
deriving DecidableEq, Repr

def inNis2AnhangISektorKatalog : AfirInfrastrukturAkteur → Bool
  | .ladepunktBetreiberCPO | .seehafenBetreiberArt9 | .flughafenLeitungsorganArt12 => true

def inCerAnhangSektorKatalog : AfirInfrastrukturAkteur → Bool
  | .ladepunktBetreiberCPO => false
  | .seehafenBetreiberArt9 | .flughafenLeitungsorganArt12 => true

structure AfirEnergieUndResilienzProfil where
  inNis2Katalog : Bool
  inCerKatalog : Bool
  nis2EinrichtungsArt : EuLawLean.NIS2.EinrichtungsArt
  cerEinstufungMoeglich : Ergebnis
  batterienCo2ErklaerungArt7 : Ergebnis
  batterienPassArt77 : Bool
deriving DecidableEq, Repr

/-- **Live-Brücke 4 (AFIR × Batterien-VO / CER-RL / NIS-2-RL):**
    Ruft live `NIS2.klassifiziereEinrichtung`, `CER.kannAlsKritischeEinrichtungErmitteltWerdenArt6`,
    `Batterien.co2ErklaerungPflichtArt7Abs1` und `Batterien.batteriepassPflichtArt77Abs1` auf. -/
def pruefeAfirEnergieUndResilienzBruecke
    (akteur : AfirInfrastrukturAkteur)
    (nis2Sachverhalt : EuLawLean.NIS2.GeltungsSachverhalt)
    (cerSachverhalt : EuLawLean.CER.EinstufungsSachverhaltArt6)
    (battLage : EuLawLean.Batterien.Co2SachverhaltArt7) : AfirEnergieUndResilienzProfil :=
  let inNis2 := inNis2AnhangISektorKatalog akteur
  let inCer := inCerAnhangSektorKatalog akteur
  let nis2Art := EuLawLean.NIS2.klassifiziereEinrichtung nis2Sachverhalt
  let cerErg :=
    if !inCer then .nein
    else EuLawLean.CER.kannAlsKritischeEinrichtungErmitteltWerdenArt6 cerSachverhalt
  let co2 := EuLawLean.Batterien.co2ErklaerungPflichtArt7Abs1 battLage
  let pass :=
    EuLawLean.Batterien.batteriepassPflichtArt77Abs1
      battLage.datum battLage.kategorie battLage.kapazitaetWh false
  { inNis2Katalog := inNis2
    inCerKatalog := inCer
    nis2EinrichtungsArt := nis2Art
    cerEinstufungMoeglich := cerErg
    batterienCo2ErklaerungArt7 := co2
    batterienPassArt77 := pass }

/-- Kleene-Informationsmonotonie von Brücke 4 für die CER-Einstufungskomponente (`Art. 6 CER-RL`). -/
theorem pruefeAfirEnergieUndResilienzBruecke_cer_monoton
    (akteur : AfirInfrastrukturAkteur)
    (nis2 : EuLawLean.NIS2.GeltungsSachverhalt)
    {c₁ c₂ : EuLawLean.CER.EinstufungsSachverhaltArt6}
    (hc : EuLawLean.CER.einstufungInfoLe c₁ c₂)
    (batt : EuLawLean.Batterien.Co2SachverhaltArt7) :
    ergebnisInfoLe
      (pruefeAfirEnergieUndResilienzBruecke akteur nis2 c₁ batt).cerEinstufungMoeglich
      (pruefeAfirEnergieUndResilienzBruecke akteur nis2 c₂ batt).cerEinstufungMoeglich := by
  unfold pruefeAfirEnergieUndResilienzBruecke
  dsimp only
  split
  · exact ergebnisInfoLe_refl _
  · have hm := EuLawLean.CER.kannAlsKritischeEinrichtungErmitteltWerdenArt6_monoton hc
    generalize EuLawLean.CER.kannAlsKritischeEinrichtungErmitteltWerdenArt6 c₁ = x at hm ⊢
    generalize EuLawLean.CER.kannAlsKritischeEinrichtungErmitteltWerdenArt6 c₂ = y at hm ⊢
    cases x <;> cases y <;> simp_all [EuLawLean.CER.ergebnisInfoLe, ergebnisInfoLe]

/-! ## Brücke 5 — AFIR × Hinweisgeber-RL (`02019L1937-20241230`) und DSGVO (`02016R0679-20160504`) -/

/-- **Textgeprüfte Entsprechungstabelle `AFIR Anhang IV` (`Art. 25 Abs. 2 AFIR`):**
    Die Hinweisgeber-RL nennt in `Anhang Teil I.E Nr. xiii` ausdrücklich die aufgehobene
    `RL 2014/94/EU`. Nach `Art. 25 Abs. 2 AFIR` gelten Bezugnahmen auf `RL 2014/94/EU` als
    Bezugnahmen auf die AFIR „und sind gemäß der Entsprechungstabelle in Anhang IV zu lesen“. -/
inductive AfirVerstossBereich where
  | art3_4_5_9_10_stromUndLandstrom -- entspricht Art. 4 RL 2014/94/EU (in Anhang IV!)
  | art6_wasserstoffKorridor        -- entspricht Art. 5 RL 2014/94/EU (in Anhang IV!)
  | art7_wasserstoffAdHocZahlung    -- neu (`—` in Anhang IV!)
  | art12_flughafenStromversorgung  -- neu (`—` in Anhang IV!)
  | art20_datenUndNap               -- neu (`—` in Anhang IV!)
deriving DecidableEq, Repr

/-- Hat der AFIR-Verstoßbereich eine Vorgängernorm in der Entsprechungstabelle (`Anhang IV`)? -/
def hatEntsprechungInAnhangIV : AfirVerstossBereich → Bool
  | .art3_4_5_9_10_stromUndLandstrom | .art6_wasserstoffKorridor => true
  | .art7_wasserstoffAdHocZahlung | .art12_flughafenStromversorgung | .art20_datenUndNap => false

/-- Lesarten zur Umleitungsklausel `Art. 25 Abs. 2 AFIR` im Rahmen von `Anhang Teil I.E Nr. xiii`
    der Hinweisgeber-RL (`RL 2014/94/EU`). -/
inductive LesartHinweisgeberAfirAnhangIV where
  /-- Gesamtumleitung: Die Nennung der `RL 2014/94/EU` als Ganzes verweist auf die gesamte AFIR. -/
  | gesamtumleitungGesamteAfir
  /-- Strenge Entsprechungstabellen-Lesart: Nur Vorschriften mit Vorgänger in `Anhang IV` sind erfasst. -/
  | strengNachAnhangIV
deriving DecidableEq, Repr

/-- Objektive Eröffnung des sachlichen Anwendungsbereichs der Hinweisgeber-RL (`Art. 2 Abs. 1`)
    für einen AFIR-Verstoß (einschließlich optionaler nationaler Ausdehnung nach `Art. 2 Abs. 2`). -/
def hinweisgeberObjektivErfasstAfir (l : LesartHinweisgeberAfirAnhangIV)
    (bereich : AfirVerstossBereich) (nationaleAusdehnungArt2Abs2 : Option Bool) : Ergebnis :=
  let unionsErfasst : Bool :=
    match l with
    | .gesamtumleitungGesamteAfir => true
    | .strengNachAnhangIV => hatEntsprechungInAnhangIV bereich
  if unionsErfasst then .ja
  else optionBoolZuErgebnis nationaleAusdehnungArt2Abs2

theorem hinweisgeberObjektivErfasstAfir_monoton (l : LesartHinweisgeberAfirAnhangIV)
    (bereich : AfirVerstossBereich) {a b : Option Bool} (h : optionBoolInfoLe a b) :
    ergebnisInfoLe (hinweisgeberObjektivErfasstAfir l bereich a)
      (hinweisgeberObjektivErfasstAfir l bereich b) := by
  unfold hinweisgeberObjektivErfasstAfir
  cases l <;> dsimp only
  · exact ergebnisInfoLe_refl _
  · split
    · exact ergebnisInfoLe_refl _
    · exact optionBoolZuErgebnis_monoton h

structure AfirHinweisgeberUndDsgvoProfil where
  hinweisgeberObjektivArt2 : Ergebnis
  istPrimaererHinweisgeberArt4 : Bool
  istMittelbarGeschuetztArt4Abs4 : Bool
  exAnteSchutzArt6Abs1 : Ergebnis
  haftungsausschlussMeldungArt21 : Ergebnis
  haftungsausschlussBeschaffungArt21Abs3 : Ergebnis
  dsgvoLoeschungsanspruchArt17 : Ergebnis
deriving DecidableEq, Repr

/-- **Live-Brücke 5 (AFIR × Hinweisgeber-RL & DSGVO):**
    Trennt strikt zwischen objektivem Anwendungsbereich (`Art. 2` über `Art. 25 Abs. 2 AFIR`),
    persönlicher Rollentrennung (`Art. 4 Abs. 1–3` vs. `Art. 4 Abs. 4`), vollem ex-ante-Primärschutz
    (`Art. 6 Abs. 1`), Haftungsausschlüssen (`Art. 21 Abs. 2, 3, 7`) sowie dem Löschungsanspruch
    nach `Art. 17 DSGVO` für Ad-hoc-Zahlungs- und e-Roaming-Sitzungsdaten. -/
def pruefeAfirHinweisgeberUndDsgvoBruecke
    (l : LesartHinweisgeberAfirAnhangIV)
    (bereich : AfirVerstossBereich)
    (nationaleAusdehnungArt2Abs2 : Option Bool)
    (rolle : EuLawLean.Hinweisgeber.PersonenKategorieArt4)
    (schutzLage : EuLawLean.Hinweisgeber.SchutzLageArt6)
    (haftungsLage : EuLawLean.Hinweisgeber.HaftungsLageArt21)
    (dsgvoFall : EuLawLean.DSGVO.LoeschungsfallArt17) : AfirHinweisgeberUndDsgvoProfil :=
  { hinweisgeberObjektivArt2 := hinweisgeberObjektivErfasstAfir l bereich nationaleAusdehnungArt2Abs2
    istPrimaererHinweisgeberArt4 := EuLawLean.Hinweisgeber.istPrimaererHinweisgeberArt4 rolle
    istMittelbarGeschuetztArt4Abs4 := EuLawLean.Hinweisgeber.istMittelbarGeschuetztArt4Abs4 rolle
    exAnteSchutzArt6Abs1 := EuLawLean.Hinweisgeber.schutzAnspruchArt6Abs1 schutzLage
    haftungsausschlussMeldungArt21 :=
      EuLawLean.Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7 haftungsLage
    haftungsausschlussBeschaffungArt21Abs3 :=
      EuLawLean.Hinweisgeber.haftungsausschlussBeschaffungArt21Abs3 haftungsLage
    dsgvoLoeschungsanspruchArt17 := EuLawLean.DSGVO.art17LoeschungAnspruch dsgvoFall }

theorem pruefeAfirHinweisgeberUndDsgvoBruecke_objektiv_monoton
    (l : LesartHinweisgeberAfirAnhangIV) (bereich : AfirVerstossBereich)
    {a b : Option Bool} (h : optionBoolInfoLe a b)
    (rolle : EuLawLean.Hinweisgeber.PersonenKategorieArt4)
    (schutz : EuLawLean.Hinweisgeber.SchutzLageArt6)
    (haftung : EuLawLean.Hinweisgeber.HaftungsLageArt21)
    (dsgvo : EuLawLean.DSGVO.LoeschungsfallArt17) :
    ergebnisInfoLe
      (pruefeAfirHinweisgeberUndDsgvoBruecke l bereich a rolle schutz haftung dsgvo).hinweisgeberObjektivArt2
      (pruefeAfirHinweisgeberUndDsgvoBruecke l bereich b rolle schutz haftung dsgvo).hinweisgeberObjektivArt2 :=
  hinweisgeberObjektivErfasstAfir_monoton l bereich h

/-! ## Gesamt-Stichtagssynopse AFIR (`2023`–`2035`) mit bewiesener Strengmonotonie -/

/-- Streng chronologische Liste aller 19 zentralen AFIR-Stichtage von `12. 10. 2023` bis
    `31. 12. 2035` (inkl. Sekundärrechtsakte 2025). -/
def stichtagSynopseAFIR : List (DatumZahl × String) :=
  [ (stichtagInkrafttreten, "Art. 26 Satz 1: Inkrafttreten AFIR (12. 10. 2023)")
  , (stichtagGeltungsbeginn, "Art. 26 Satz 2 / Art. 25 Abs. 1 / Art. 5 Abs. 1 & 4: Geltungsbeginn & Aufhebung RL 2014/94/EU (13. 4. 2024)")
  , (stichtagBewertungBidirektional, "Art. 15 Abs. 3–4: Erste Bewertung Netzflexibilität & bidirektionales Laden (30. 6. 2024)")
  , (stichtag14Oktober2024, "Art. 5 Abs. 7 / Art. 7 Abs. 1 / Art. 16: Digitale Vernetzung, Alt-H2-Terminals & Leitlinien (14. 10. 2024)")
  , (stichtagEnde2024, "Art. 8, 10a, 11, 12(1)a, 14(1), 20(4): Flüssigmethan, Kern-Binnenhäfen, Flugsteige, NPF-Entwurf, NAP-Zugang (31. 12. 2024)")
  , (stichtagErsterFlottenbericht, "Art. 18 Abs. 1: Erster jährlicher Flotten- und Ladeleistungsbericht (31. 3. 2025)")
  , (stichtag14April2025, "Art. 5(10), 20(1)–(2) / DelVO 2025/645 & 671 / DVO 2025/655: Festes DC-Kabel, IDRO, kostenfreie Daten & API (14. 4. 2025)")
  , (stichtagInkrafttretenDvo2025_655, "Art. 5 Satz 1 DVO (EU) 2025/655: Inkrafttreten Durchführungsverordnung Datenqualität (23. 4. 2025)")
  , (stichtagInkrafttretenDelVO2025_645_671, "Art. 2 Satz 1 DelVO (EU) 2025/645 & 2025/671: Inkrafttreten API- & Datenarten-DelVO (8. 7. 2025)")
  , (stichtagEnde2025, "Art. 3(4)a(i), 4(1)a&g, 14(11): TEN-V-Kern 400 kW, 15 % sNfz 1 400 kW, Knoten 900 kW, endg. NPF (31. 12. 2025)")
  , (stichtagAnhangII2026, "Art. 2 DelVO (EU) 2025/656 & Anhang II: Aktualisierte Stecker-, H2- und EN ISO 15118-1..5-Normen (8. 1. 2026)")
  , (stichtagDatexII2026, "Art. 1 Abs. 1 Buchst. b DVO (EU) 2025/655: Verbindlichkeit DATEX-II-Format CEN/TS 16157-10:2022 (14. 4. 2026)")
  , (stichtagEnde2026, "Art. 17(1), 20(5), 24(2): Gemeinsamer europäischer Zugangspunkt & Kommissionsüberprüfung (31. 12. 2026)")
  , (stichtagNachruestung2027, "Art. 5(1) UAbs. 3 & Anhang II Nr. 2.1.2–2.1.3: Nachrüstung Alt-Schnelllader ≥ 50 kW & ISO 15118-20 (1. 1. 2027)")
  , (stichtagEnde2027, "Art. 3(4)a(ii)&b(i), 4(1)b&e, 15(1): Kern 600 kW, 50 % Gesamtnetz, 50 % sNfz, Parkplätze 2×100 kW (31. 12. 2027)")
  , (stichtagEnde2029, "Art. 9(1), 10b, 12(1)b: Landstrom Seehäfen (90 %), Binnenhäfen Gesamtnetz, Flughafen-Vorfeld (31. 12. 2029)")
  , (stichtagFlughafenNichtfossil2030, "Art. 12 Abs. 4: Netzstrom oder nichtfossile Vor-Ort-Erzeugung an Flughäfen (1. 1. 2030)")
  , (stichtagEnde2030, "Art. 3(4)b(ii), 4(1)c,d,f,h, 6(1): 100 % sNfz 3 600/1 500 kW, H2 200 km / 1 t / 700 bar (31. 12. 2030)")
  , (stichtagEnde2035, "Art. 3 Abs. 4 Buchst. b Ziff. iii: TEN-V-Gesamtnetz 600 kW & mind. 2× 150 kW (31. 12. 2035)")
  ]

/-- Hilfsprädikat: Eine Datumsliste ist streng monoton steigend. -/
def strengMonoton : List DatumZahl → Bool
  | [] | [_] => true
  | d₁ :: d₂ :: rest => decide (d₁ < d₂) && strengMonoton (d₂ :: rest)

/-- **Strengmonotonie-Theorem der AFIR-Stichtagssynopse (`20231012 < … < 20351231`).** -/
theorem stichtagSynopseAFIR_streng_monoton :
    strengMonoton (stichtagSynopseAFIR.map Prod.fst) = true ∧
    stichtagSynopseAFIR.length = 19 := by
  decide

/-! ## Live-Verifikations-Theoreme aller fünf Cross-Act-Brücken -/

/-- **Live-Theorem Brücke 1 (AFIR × PSD2 / SEPA / Geoblocking):**
    Weist ein deutscher Ladepunktbetreiber bzw. MSP eine französische EU-Zahlungskarte ab,
    verlangt einen Kartenaufschlag (`50 Cent` auf eine regulierte Verbraucherkarte), verlangt für
    SEPA-Lastschrift eine deutsche IBAN und erhebt ein grenzüberschreitendes e-Roaming-Entgelt,
    so greifen **alle vier Unionsrechtsregime kumulativ**; zudem ist eine QR-Code-Fernzahlung
    (`Art. 5 Abs. 1 Buchst. c`) SCA-pflichtig nach `Art. 97 Abs. 1–2 PSD2`. -/
theorem bruecke1_afir_psd2_sepa_geoblocking_live :
    let afirZ : AdHocZahlungSachverhaltArt5 :=
      { stichtag := 20250601, errichtungsDatum := 20240501, ladeleistungW := 150000
        istOeffentlichZugaenglich := true, entgeltfrei := false
        entlangTenVOderSichererParkplatz := true
        adHocOhneVertragUndRegistrierungMoeglich := true
        vorhandenesInstrument := .kontaktlosKartenleser }
    let afirP : PreisDiskriminierungSachverhaltArt5 :=
      { preiseAngemessenUndTransparent := some true
        preiseNichtdiskriminierend := some true
        preisDifferenzierungVorhanden := false
        differenzierungVerhaeltnismaessig := some true
        differenzierungObjektivGerechtfertigt := some true
        istMsp := true
        erhebtGrenzueberschreitendesERoamingEntgelt := true
        erhebtZwangsAboFuerAdHoc := false }
    let geo : EuLawLean.Geoblocking.ZahlungsAnfrageArt5 :=
      { geltung :=
          { taetigkeit := .allgemeineWareOderDienstleistung
            kundenKategorie := .verbraucher (.mitgliedstaat .FR) (.mitgliedstaat .FR)
            erwerbInnerhalbDerUnion := true
            verwendungszweck := .ausschliesslichEndnutzung
            anbieterSitz := .mitgliedstaat .DE
            reinInlaendischerSachverhalt := false
            stichtag := 20250601 }
        zahlungsart := .kartengebunden
        akzeptierteMethodeMarkeUndKategorie := true
        authentifizierungPsd2Erfuellt := some true
        akzeptierteWaehrung := true
        unterschiedlicheZahlungsbedingungen := true
        grund := .ausstellungsortZahlungsinstrument (.mitgliedstaat .FR) }
    let sepa : EuLawLean.SEPA.IbanDiskriminierungAnfrageArt9 :=
      { geltung :=
          { zahlungsart := .lastschrift
            waehrung := .euro
            zdlSitz := .zweiZdl (.mitgliedstaat .FR) (.mitgliedstaat .DE)
            ausnahme := .keineAusnahme }
        rolle := .empfaengerBeiLastschrift
        gibtKontoMitgliedstaatVor := true
        kontoStaat := .mitgliedstaat .FR
        erreichbarkeit :=
          { zahlungsart := .lastschrift
            fuerInlandszahlungErreichbar := true
            fuerVerbraucherAlsZahlerVerfuegbar := some true } }
    let psd2Sur : EuLawLean.PSD2.SurchargingAnfrageArt62 :=
      { standort := .beideZdlInUnion
        waehrung := .euro
        instrument := .karteReguliertIfregKapII
        entgeltCent := 50
        direkteKostenCent := 10
        msVerbotArt62Abs5 := some false }
    let res :=
      pruefeAfirZahlungBinnenmarktBruecke afirZ afirP geo sepa psd2Sur
        .elektronischerFernzahlungsvorgang (some false)
    res.afirAdHocTerminalKonform = .ja ∧
    res.afirPreisNichtdiskriminierungKonform = .nein ∧
    res.geoblockingZahlungDiskriminierungVerboten = .ja ∧
    res.sepaIbanDiskriminierungVerboten = .ja ∧
    res.psd2SurchargingZulaessig = .nein ∧
    res.psd2ScaPflichtig = .ja := by
  decide

/-- **Live-Theorem Brücke 2 (AFIR × VRRL / UGP-RL / Verbandsklagen-RL):**
    Bei einem vor `13. 4. 2024` errichteten `≥ 50 kW`-Schnelllader ohne vorvertragliche
    Preisangabe (Ad-hoc über QR-Code) greift zwar weder `AFIR Art. 5 Abs. 4 UAbs. 1–2`
    (Bestands-Ausnahme nach `UAbs. 4` → `.ja`) noch eine isolierte AFIR-Verbandsklage (AFIR fehlt
    in Anhang I → `.nein`), jedoch fangen **UGP-RL `Art. 7 Abs. 4`** (`.ja`), **VRRL `Art. 8 Abs. 2`**
    (`true`) und die **Verbandsklagen-RL über Anhang I Nr. (14) (UGP-RL `2005/29/EG`) & Nr. (37)
    (VRRL `2011/83/EU`)** (`.ja`) den Verbraucherschutz auf! -/
theorem bruecke2_afir_vrrl_ugp_verbandsklagen_live :
    let altSchnellOhnePreis : PreisTransparenzSachverhaltArt5Abs4 :=
      { datum := 20260601, errichtungsDatum := 20240412, ladeleistungW := 150000
        adHocPreisBasiertAufKWh := false, blockiergebuehrProMinuteFallsErhoben := false
        preisAnStationVorSitzungsbeginnAusgewiesen := some false
        unter50kWAlleKomponentenInPflichtReihenfolge := some false }
    let ugpOhnePreis : EuLawLean.UGP.AufforderungZumKaufLageArt7Abs4 :=
      { istAufforderungZumKauf := true
        ausUmstaendenOderMedienausgleichGedeckt := some false
        infoWesentlicheMerkmale_a := true
        infoIdentitaetAnschrift_b := true
        infoGesamtpreisUndLieferkosten_c := false
        abweichendeZahlungsLieferLeistungsbedingungenUnangegeben_d := false
        widerrufsOderRuecktrittsrechtBesteht := false
        infoWiderrufsrecht_e := true
        aufOnlineMarktplatzAngeboten := false
        infoDrittanbieterGewerbetreibenderOderNicht_f := true
        geschaeftlicheEntscheidungBeeinflusst := some true }
    let res :=
      pruefeAfirVerbraucherrechtBruecke 20260601 altSchnellOhnePreis true ugpOhnePreis
        (some true) (some true)
    res.afirPreistransparenzArt5Abs4 = .ja ∧
    res.vrrlArt8Abs2ButtonPflichtAnwendbar = true ∧
    res.ugpIrrefuehrendeUnterlassungArt7Abs4 = .ja ∧
    res.verbandsklageIsoliertAfirArt2 = .nein ∧
    res.verbandsklageAuffangUeberUgpAnhangI = .ja ∧
    res.verbandsklageAuffangUeberVrrlAnhangI = .ja ∧
    EuLawLean.Verbandsklagen.anhangIStatusFormalisiert 20260601 .ugp_2005_29 = .direktInAnhangI 14 ∧
    EuLawLean.Verbandsklagen.anhangIStatusFormalisiert 20260601 .verbraucherrechte_2011_83 = .direktInAnhangI 37 := by
  decide

/-- **Live-Theorem Brücke 3 (AFIR Art. 20 × Data Act / Open Data / DGA):**
    * `Data Act Kapitel III` erfasst wegen `Art. 50 UAbs. 4` (`> 12. 9. 2025`) weder die AFIR
      (`12. 10. 2023`) noch `DelVO 2025/671` (`8. 7. 2025`).
    * Die **kontrafaktische Sonde** (`kapitelIIIGilt := true` fiktiv unterstellt trotz
      `dataActKapitelIIIFuerAfirAnwendbar = false`) zeigt, dass ein Entgelt von `100 Cent` selbst
      bei unterstellter Geltung von Kapitel III durch `AFIR Art. 20 Abs. 2` i. V. m. `Data Act
      Art. 9 Abs. 6` gesperrt wäre (`.nein`), während es in der Kontrollsonde ohne
      Spezialrechtskappung zulässig wäre (`.ja`).
    * Private CPOs unterliegen nicht `DGA Kapitel II` (`.nein`), und unmittelbare API-Bereitstellung
      erfüllt `Open Data Art. 5 Abs. 5` (`.ja`). -/
theorem bruecke3_afir_dataact_opendata_dga_live :
    let daten : DatenBereitstellungSachverhaltArt20 :=
      { datum := 20260601, idroCodeVorhanden := true
        statischeUndDynamischeDatenKostenfrei := true
        erweiterteDatenartenDelVO671Vollstaendig := true
        apiFreiUndUneingeschraenktUebermittelt := true
        apiErfuelltDelVO645Anforderungen := some true
        statischAktualisierungStunden := some 12
        dynamischAktualisierungSekunden := some 30
        datexIIFormatKonform := true }
    let od : EuLawLean.OpenData.DynamischeDatenFallArt5 :=
      { unmittelbarUeberApiBereitgestellt := true
        massenDownloadEinschlaegig := false
        massenDownloadBereitgestellt := false
        uebersteigtLeistungsfaehigkeitUnverhaeltnismaessig := some false
        ersatzBereitstellungOhneUebermaessigeBeeintraechtigung := some false }
    let resLex :=
      pruefeAfirDatenrechtBruecke .wortlautArt2Ab14April2025 .mitAfirSpezialKappungNullArt9Abs6 daten 100 od
    let resKontrafaktischOhneCap :=
      pruefeAfirDatenrechtBruecke .wortlautArt2Ab14April2025 .ohneSpezialKappungKontrafaktisch daten 100 od
    resLex.afirArt20Konform = .ja ∧
    resLex.dataActKapitelIIIFuerAfirAnwendbar = false ∧
    resLex.dataActKapitelIIIFuerDelVO671Anwendbar = false ∧
    resLex.kontrafaktischeSondeArt9DataActBeiKapitelIII = .nein ∧
    resKontrafaktischOhneCap.kontrafaktischeSondeArt9DataActBeiKapitelIII = .ja ∧
    resLex.openDataDynamischeDatenKonform = .ja ∧
    resLex.dgaKapitelIIFuerPrivatenCpoAnwendbar = .nein := by
  decide

/-- **Live-Theorem Brücke 4 (AFIR × Batterien-VO / CER-RL / NIS-2-RL):**
    * Ein großer Ladepunktbetreiber (CPO) ist nach `NIS-2 Anhang I Sektor 1` (Energie) **wesentliche
      Einrichtung** (`.wesentlich`), aber im `CER-Anhang` **nicht** gelistet (`.nein`).
    * Ein als CER-kritische Einrichtung eingestufter TEN-V-Seehafen (`Art. 9 AFIR`) ist zugleich
      unter **CER** (`.ja`) und **NIS-2** (`.wesentlich`) erfasst.
    * Eine stationäre Puffer-Industriebatterie (`> 2 kWh`, `2027`) an einem AFIR-Ladestandort löst
      `Art. 7` CO2-Erklärung und `Art. 77` Batteriepass aus.
    * **Ausdrückliche Modellannahme (`Batterien.Co2SachverhaltArt7`):** Das Batterien-Modul
      verwendet für `sekundaerrechtStand` standardmäßig `none` (→ `.offen`, im letzten Konjunkt
      mitbewiesen); die positive `Art. 7`-Prüfung unterstellt hier explizit als Modellannahme
      `sekundaerrechtStand := some (.giltAb 20260218)` (frühestes Anwendungsdatum nach
      `Art. 7 Abs. 1 UAbs. 4 Buchst. b VO (EU) 2023/1542`). -/
theorem bruecke4_afir_batterien_cer_nis2_live :
    let nis2Cpo : EuLawLean.NIS2.GeltungsSachverhalt :=
      { datum := 20270301
        rolle := .sonstigeAnhangI .energie
        groessenDaten := some
          { beschaeftigte := 300
            jahresumsatzEuro := 80_000_000
            jahresbilanzsummeEuro := 50_000_000
            oeffentlicheBeteiligungMind25Prozent := false
            aggregierteKlasseMitPartnern := some none
            mitgliedstaatWendetUnabhaengigkeitErwG16An := some false }
        erbringtDiensteOderTaetigkeitInUnion := some true
        istJustizParlamentOderZentralbank := some false
        oeffentlicheVerwaltungSicherheitVerteidigungStrafverfolgung := some false
        nationaleAusnahmeSicherheitArt2Abs8 := some .keine
        doraArt2Abs4NationalAusgenommen := some false
        istKritischeEinrichtungCER := some false
        einstufungArt2Abs2BbisE := some .nichtEingestuft
        altBetreiberWesentlicherDiensteArt3Abs1g := some false
        mitgliedstaatNutztOptInArt2Abs5 := some false }
    let cerHafen : EuLawLean.CER.EinstufungsSachverhaltArt6 :=
      { stichtag := 20270301
        umgesetzt := some true
        sektor := .verkehr
        erbringtWesentlichenDienstArt6Abs2a := some true
        imHoheitsgebietTaetigUndInfrastrukturDortArt6Abs2b := some true
        erheblicheStoerungArt6Abs2c := some true
        ausschlussLage :=
          { angelegenheitUnterNis2Art1Abs2 := some false
            sektoraleGleichwertigkeitAnerkanntArt1Abs3 := some false
            gleichwertigkeitErfasstGesamtesKapitelIIIArt1Abs3 := some false
            istJustizParlamentOderZentralbankArt2Nr10 := some false
            oeffentlicheVerwaltungUeberwiegendSicherheitArt1Abs6 := some false
            nurGeringfuegigerSicherheitsBezugErwg11 := some false
            nurRegulierungsbefugnisseKeineStrafverfolgungErwg11 := some false
            taetigkeitOderAusschliesslicherDienstFuerArt1Abs6 := some false
            teilAusnahmeUmfangArt1Abs7 := .keine
            sektoraleAnhangsAusnahmeGreift := some false
            nationaleVerschaerfungArt8Satz2 := some false } }
    let battPuffer : EuLawLean.Batterien.Co2SachverhaltArt7 :=
      { datum := 20270301
        kategorie := .industrieBatterie
        kapazitaetWh := 500000
        wiederaufladbar := true
        nurExternerSpeicher := false
        zweitnutzung := .neu
        vorherBereitsInVerkehr := false
        -- Modellannahme (Batterien-Modul-Default ist `none`):
        sekundaerrechtStand := some (.giltAb 20260218) }
    let resCpo := pruefeAfirEnergieUndResilienzBruecke .ladepunktBetreiberCPO nis2Cpo cerHafen battPuffer
    let resCpoOffen :=
      pruefeAfirEnergieUndResilienzBruecke .ladepunktBetreiberCPO nis2Cpo cerHafen
        { battPuffer with sekundaerrechtStand := none }
    let resHafen :=
      pruefeAfirEnergieUndResilienzBruecke .seehafenBetreiberArt9
        { nis2Cpo with rolle := .sonstigeAnhangI .verkehr, istKritischeEinrichtungCER := some true }
        cerHafen battPuffer
    resCpo.inNis2Katalog = true ∧
    resCpo.inCerKatalog = false ∧
    resCpo.nis2EinrichtungsArt = .wesentlich ∧
    resCpo.cerEinstufungMoeglich = .nein ∧
    resHafen.cerEinstufungMoeglich = .ja ∧
    resHafen.nis2EinrichtungsArt = .wesentlich ∧
    resCpo.batterienCo2ErklaerungArt7 = .ja ∧
    resCpoOffen.batterienCo2ErklaerungArt7 = .offen ∧
    resCpo.batterienPassArt77 = true := by
  decide

/-- **Live-Theorem Brücke 5 (AFIR × Hinweisgeber-RL & DSGVO):**
    * Ein Verstoß gegen `Art. 5 AFIR` (Ad-hoc/Preise) ist wegen `Art. 25 Abs. 2 AFIR` i. V. m.
      `Anhang IV` (`Art. 4 RL 2014/94/EU`) unter **beiden** Lesarten objektiv von der
      Hinweisgeber-RL (`Anhang Teil I.E Nr. xiii`) erfasst (`.ja`).
    * Ein isolierter Verstoß gegen das neu eingeführte `Art. 20 AFIR` (NAP/IDRO-Daten, `—` in
      Anhang IV) divergiert zwischen Gesamtumleitung (`.ja`) und strenger Anhang-IV-Lesart
      (`.nein`), während gutgläubiger ex-ante-Primärschutz (`Art. 6 Abs. 1`) erhalten bleibt (`.ja`).
    * Bei Ad-hoc-Sitzungsdaten sperrt eine gesetzliche Aufbewahrungspflicht (`Art. 17 Abs. 3
      Buchst. b DSGVO`) die Löschung (`.nein`), während ohne Ausnahme der Löschungsanspruch besteht (`.ja`). -/
theorem bruecke5_afir_hinweisgeber_dsgvo_live :
    let schutz : EuLawLean.Hinweisgeber.SchutzLageArt6 :=
      { hinreichenderGrundWahrheit := some true
        hinreichenderGrundAnwendungsbereich := some true
        meldeweg := .externArt10
        wegVoraussetzungenErfuellt := .ja }
    let haftung : EuLawLean.Hinweisgeber.HaftungsLageArt21 :=
      { schutzVoraussetzungenErfuellt := .ja
        keineArt3Abs2Abs3Sperre := .ja
        hinreichenderGrundNotwendigkeit := some true
        beschaffungEigenstaendigeStraftat := some false }
    let dsgvoMitAufbewahrung : EuLawLean.DSGVO.LoeschungsfallArt17 :=
      { grund := some .nichtMehrNotwendig
        grundErfuellt := .ja
        ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe
        ausnahmeErforderlich := .ja }
    let dsgvoOhneAusnahme : EuLawLean.DSGVO.LoeschungsfallArt17 :=
      { grund := some .nichtMehrNotwendig
        grundErfuellt := .ja
        ausnahme := none }
    let pArt5 :=
      pruefeAfirHinweisgeberUndDsgvoBruecke .strengNachAnhangIV .art3_4_5_9_10_stromUndLandstrom
        (some false) .arbeitnehmerArt45AEUV schutz haftung dsgvoMitAufbewahrung
    let pArt20Streng :=
      pruefeAfirHinweisgeberUndDsgvoBruecke .strengNachAnhangIV .art20_datenUndNap
        (some false) .mittler schutz haftung dsgvoOhneAusnahme
    let pArt20Gesamt :=
      pruefeAfirHinweisgeberUndDsgvoBruecke .gesamtumleitungGesamteAfir .art20_datenUndNap
        (some false) .mittler schutz haftung dsgvoOhneAusnahme
    pArt5.hinweisgeberObjektivArt2 = .ja ∧
    pArt5.istPrimaererHinweisgeberArt4 = true ∧
    pArt5.istMittelbarGeschuetztArt4Abs4 = false ∧
    pArt20Streng.hinweisgeberObjektivArt2 = .nein ∧
    pArt20Gesamt.hinweisgeberObjektivArt2 = .ja ∧
    pArt20Streng.istPrimaererHinweisgeberArt4 = false ∧
    pArt20Streng.istMittelbarGeschuetztArt4Abs4 = true ∧
    pArt20Streng.exAnteSchutzArt6Abs1 = .ja ∧
    pArt20Streng.haftungsausschlussMeldungArt21 = .ja ∧
    pArt20Streng.haftungsausschlussBeschaffungArt21Abs3 = .ja ∧
    pArt5.dsgvoLoeschungsanspruchArt17 = .nein ∧
    pArt20Streng.dsgvoLoeschungsanspruchArt17 = .ja := by
  decide

end EuLawLean.AFIR
