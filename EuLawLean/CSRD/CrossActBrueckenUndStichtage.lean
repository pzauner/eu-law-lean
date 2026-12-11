import EuLawLean.CSRD.GeltungSchwellenUndOmnibusStaffelung
import EuLawLean.CSRD.BerichtspflichtPruefungUndAusnahmen
import EuLawLean.CSDDD.GeltungSchwellenUndOmnibusUebergang
import EuLawLean.CSDDD.SorgfaltspflichtenHaftungUndAufsicht
import EuLawLean.CRMA.RisikoUeberwachungKreislaufUndMagnete
import EuLawLean.Batterien.SorgfaltspflichtenUndAltbatterien
import EuLawLean.EUDR.GeltungVerbotUndSorgfaltspflicht
import EuLawLean.Hinweisgeber.GeltungUndAnwendungsbereich
import EuLawLean.Hinweisgeber.MeldekanaeleUndFristen
import EuLawLean.Hinweisgeber.SchutzUndCrossActBruecken
import EuLawLean.DSGVO.Betroffenenrechte
import EuLawLean.Geschaeftsgeheimnisse.BegriffUndSchranken

/-!
# CSRD: Fünf Live-Cross-Act-Brücken und vollständige Stichtagssynopse (`RL 2013/34/EU` / `RL (EU) 2022/2464` × `CSDDD` × `CRMA`/`Batterien`/`EUDR` × `Hinweisgeber-RL` × `DSGVO` × `Geschäftsgeheimnis-RL`)

Rechtsakte und Fassungen:
* **Bilanzrichtlinie & CSRD (kons. 18. 3. 2026):** `02013L0034-20260318`, `02022L2464-20260318`,
  `32022L2464`, `32025L0794`, `32026L0470`.
* **Fünf Live-Cross-Act-Brücken mit echten Funktionsaufrufen in bestehende Pakete (streng
  dreiwertig monoton, ohne verdeckte `Bool`-Defaults):**
  1. **CSRD × CSDDD Omnibus I (`EuLawLean.CSDDD.*`, `02024L1760-20260318`):**
     Live-Vergleich der verabschiedeten Omnibus-I-Schwellen (`> 1 000` / `> 450 Mio. EUR` vs.
     `> 5 000` / `> 1,5 Mrd. EUR`), der **Übergangsplan-Asymmetrie** (Art. 19a Abs. 2 Buchst. a
     Ziff. iii CSRD besteht als Offenlegungspflicht fort, während Art. 22 CSDDD durch Omnibus I
     ersatzlos gestrichen wurde) sowie der **Beteiligungsgesellschafts-Asymmetrie** (Art. 29a
     Abs. 7a CSRD gewährt reine Abwahl ohne Haftung oder Tochterbenennung, während Art. 2 Abs. 3
     CSDDD Behördengenehmigung, EU-Tochterbenennung und zwingende gemeinsame Haftung verlangt!).
  2. **CSRD × Sektorale Lieferketten- und Sorgfaltspflichten-Akte (`EuLawLean.CRMA.*`,
     `EuLawLean.Batterien.*`, `EuLawLean.EUDR.*`):**
     Live-Aufruf von `CRMA.risikobewertungPflichtigArt24` (`> 500` / `> 150 Mio. EUR`),
     `Batterien.sorgfaltspflichtAktivArt48` (`≥ 40 Mio. EUR`, ohne Beschäftigtenschwelle) und
     `EUDR.inverkehrbringenZulaessigArt3` (`0-t`-Schwelle): Unternehmen, die durch Omnibus I aus der
     CSRD herausfallen, bleiben den sektoralen Sorgfaltspflichten unterworfen — und zugleich greift
     die CSRD-Wertschöpfungsketten-Obergrenze (`≤ 1 000` Beschäftigte) gemäß Art. 19a Abs. 3
     UAbs. 5 Buchst. a ausdrücklich **nicht** gegen unionsrechtliche Sorgfaltspflichten-Ersuchen!
  3. **CSRD × Hinweisgeber-RL (`EuLawLean.Hinweisgeber.*`, `02019L1937-20241230`):**
     Live-Prüfung mit strikter Dreiteilung (`SR-4`):
     (a) objektive sachliche Erfassung des **konkret gemeldeten Verstoßes** nach Art. 2 Abs. 1–2
         (z. B. Emittentenverstoß gegen Art. 4 Abs. 5 Transparenz-RL 2004/109/EG in Anhang Teil I.B
         Ziff. xii oder Abschlussprüfungsverstoß nach RL 2006/43/EG / VO 537/2014 vs. reiner
         Bilanz-RL-2013/34/EU-Verstoß — ohne pauschale Gleichsetzung mit bloßem PIE-Status!),
     (b) Pflicht des Rechtsträgers zur Einrichtung interner Meldekanäle nach Art. 8 Abs. 3–4
         (einschließlich 0-Arbeitnehmer-Schwelle für Anhang-Teil-I.B/II-Rechtsträger), und
     (c) eigenständiger **Ex-ante-Hinweisgeberschutz** nach Art. 4 i. V. m. Art. 6 Abs. 1 Buchst. a
         und ErwG 32 (begründeter Irrtum über den Anwendungsbereich bleibt geschützt — niemals mit
         der objektiven Ex-post-Verstoßerfassung über `∧` verknüpft!).
  4. **CSRD × DSGVO (`EuLawLean.DSGVO.*`, `02016R0679-20160504`):**
     Live-Aufruf von `DSGVO.art17LoeschungAnspruch` für die **CSRD-spezifische Ausnahme des
     Art. 17 Abs. 3 Buchst. b DSGVO** (gesetzliche CSRD-Offenlegungs- und Aufbewahrungspflicht
     nach Art. 6 Abs. 1 Buchst. c, Art. 17 Abs. 3 Buchst. b) im Zusammenspiel mit dem
     **eigenständigen** Zweckwegfall-Tatbestand nach Art. 17 Abs. 1 Buchst. a
     (`datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a : Option Bool := none`, niemals als
     Negation der CSRD-Pflicht abgeleitet!).
  5. **CSRD × Geschäftsgeheimnis-RL (`EuLawLean.Geschaeftsgeheimnisse.*`, `32016L0943`):**
     Live-Aufruf von `Geschaeftsgeheimnisse.istGeschaeftsgeheimnis`, `beruehrtBereichArt1Abs2`,
     `handlungRechtmaessigArt3Abs2` und `antragMussAbgelehntWerdenArt5` an der Schnittstelle
     zwischen dem neuen CSRD-Auslassungsrecht für Geschäftsgeheimnisse (Art. 19a Abs. 3 UAbs. 8
     Buchst. b / Art. 29a Abs. 3 UAbs. 8 Buchst. b), zwingender CSRD-Offenlegung (Art. 1 Abs. 2
     Buchst. b & Art. 3 Abs. 2 RL (EU) 2016/943) und Art. 5 Buchst. d RL (EU) 2016/943.
* **Vollständige Stichtagssynopse (`stichtagSynopseCSRD`):** Streng monotoner Nachweis von der
  CSRD-Veröffentlichung (`16. 12. 2022`) über Stop-the-Clock (`17. 4. 2025`), Omnibus I
  (`18. 3. 2026`), Welle 2 (`1. 1. 2027`), Welle 4 (`1. 1. 2028`), ESAP (`10. 1. 2028`), Art. 48i
  (`6. 1. 2030`) bis zum Überprüfungsbericht Art. 6 Abs. 1 Buchst. c (`30. 4. 2031`).

Nicht modelliert:
* Nationale Umsetzungs- und Erweiterungsgesetze (z. B. nationale Ausdehnung des Hinweisgeberschutzes
  nach Art. 2 Abs. 2 RL (EU) 2019/1937 auf RL 2013/34/EU, nationale Aufbewahrungsfristen) — sie
  bleiben bei `none` ehrlich `.offen`.
-/

namespace EuLawLean.CSRD

open EuLawLean

/-! ## Wörtliche Zitate für die fünf Cross-Act-Schnittstellen -/

def zitat_csrd_art29b_hinweisgeber : Zitat :=
  zitat "02013L0034-20260318" "RL 2013/34/EU Art. 29b Abs. 2"
  "Unternehmensethik und Unternehmenskultur, einschließlich der Bekämpfung von Korruption und \
  Bestechung, des Schutzes von Hinweisgebern und des Tierwohls;"

def zitat_hinweisgeber_anhang_transparenzRL : Zitat :=
  zitat "02019L1937-20241230" "Anhang Teil I.B Ziff. xii"
  "Richtlinie 2004/109/EG des Europäischen Parlaments und des Rates vom 15. Dezember 2004 zur \
  Harmonisierung der Transparenzanforderungen in Bezug auf Informationen über Emittenten, deren \
  Wertpapiere zum Handel auf einem geregelten Markt zugelassen sind"

def zitat_hinweisgeber_anhang_prueferRL : Zitat :=
  zitat "02019L1937-20241230" "Anhang Teil II.A.1 Ziff. iii"
  "Richtlinie 2006/43/EG des Europäischen Parlaments und des Rates vom 17. Mai 2006 über \
  Abschlussprüfungen von Jahresabschlüssen und konsolidierten Abschlüssen"

def zitat_omnibusI_erwg47_csddd_art22 : Zitat :=
  zitat "32026L0470" "ErwG 47"
  "Die Bestimmungen der Richtlinie (EU) 2024/1760 über den Plan zur Minderung der Folgen des \
  Klimawandels wurden als unverhältnismäßig erachtet, insbesondere wegen des Verwaltungsaufwands für \
  Unternehmen und zuständige Behörden, und könnten zu Rechtsunsicherheit führen. Diese Bestimmungen \
  müssen aufgehoben werden, um die Verpflichtungen zu straffen und eine gezieltere und effizientere \
  Umsetzung der genannten Richtlinie zu unterstützen."

def zitat_csddd_art16_2_erklaerungsausnahme : Zitat :=
  zitat "02024L1760-20260318" "CSDDD Art. 16 Abs. 2"
  "Absatz 1 des vorliegenden Artikels gilt nicht für Unternehmen, die den Anforderungen an die \
  Nachhaltigkeitsberichterstattung gemäß den Artikeln 19a, 29a oder 40a der Richtlinie 2013/34/EU \
  unterliegen, einschließlich Unternehmen, die gemäß Artikel 19a Absatz 9 oder Artikel 29a Absatz 8 \
  der genannten Richtlinie ausgenommen sind."

def zitat_rl2016_943_art1_2_b : Zitat :=
  zitat "32016L0943" "Art. 1 Abs. 2 Buchst. b"
  "die Anwendung von Vorschriften der Union oder der Mitgliedstaaten, nach denen die Inhaber von \
  Geschäftsgeheimnissen verpflichtet sind, aus Gründen des öffentlichen Interesses Informationen, \
  auch Geschäftsgeheimnisse, gegenüber der Öffentlichkeit oder den Verwaltungsbehörden oder den \
  Gerichten offenzulegen, damit diese ihre Aufgaben wahrnehmen können,"

def zitat_rl2016_943_art5_d : Zitat :=
  zitat "32016L0943" "Art. 5 Buchst. d"
  "zum Schutz eines durch das Unionsrecht oder das nationale Recht anerkannten legitimen Interesses."

def zitat_dsgvo_art17_3_b : Zitat :=
  zitat "02016R0679-20160504" "Art. 17 Abs. 3 Buchst. b"
  "zur Erfüllung einer rechtlichen Verpflichtung, die die Verarbeitung nach dem Recht der Union \
  oder der Mitgliedstaaten, dem der Verantwortliche unterliegt, erfordert"

/-! ## Brücke 1: CSRD × CSDDD Omnibus I (`EuLawLean.CSDDD.*`) -/

/-- Sachverhalt für den Live-Abgleich zwischen CSRD (`02013L0034-20260318`) und CSDDD
    (`02024L1760-20260318`) nach Omnibus I (`32026L0470`).
    * **Akteursbezogene Rechtsträgerzuordnung (`csrdDrittlandArt40aFall` &
      `istEuTochterEinesDrittlandsunternehmens`):**
      `csrdDrittlandArt40aFall` betrifft eindeutig **dasselbe nach Art. 16 CSDDD geprüfte
      Drittlandsunternehmen** (bei `gruendungsOrt = .drittland _`, geprüft über
      `(art40aVerpflichteter ...).berichtspflichtGesamt`) **bzw. das Drittlandsmutterunternehmen
      der nach Art. 16 CSDDD geprüften EU-Tochter** (bei `gruendungsOrt = .mitgliedstaat _`,
      geprüft ausschließlich über `(art40aVerpflichteter ...).tochterVerpflichtet` in Kleene-
      Konjunktion mit `istEuTochterEinesDrittlandsunternehmens`). Eine nicht qualifizierte
      EU-Tochter wird dadurch nicht wegen einer bloß daneben bestehenden qualifizierten
      EU-Zweigniederlassung desselben Drittlandsunternehmens nach Art. 40a befreit. -/
structure CsrdCsdddFall where
  csrdFassung : FassungCSRD := .omnibusI2026
  csdddFassung : CSDDD.CsdddFassung := .omnibusI2026
  csrdLesartBezugsjahr : LesartBezugsjahrOmnibusI := .laufendesGeschaeftsjahrEnFr
  csrdEinzelFall : EinzelBerichtFallArt19a
  csrdKonzernFall : KonzernBerichtFallArt29a
  /-- Ist das nach Art. 16 CSDDD geprüfte EU-Unternehmen (`gruendungsOrt = .mitgliedstaat _`)
      ein EU-Tochterunternehmen eines Drittlandsunternehmens i. S. d. Art. 40a Abs. 1 UAbs. 1
      RL 2013/34/EU (`some false` → eigene Art.-40a-Pflicht stets `.nein`; `some true` → Prüfung
      von `(art40aVerpflichteter ...).tochterVerpflichtet` anhand von `csrdDrittlandArt40aFall`;
      `none` → ehrlich `.offen`, bzw. `.nein`, falls `tochterVerpflichtet = .nein`)? -/
  istEuTochterEinesDrittlandsunternehmens : Option Bool := none
  /-- Optionaler Art.-40a-Drittlands-Sachverhalt **desselben nach Art. 16 CSDDD geprüften
      Drittlandsunternehmens** (bei `.drittland _`) **bzw. des Drittlandsmutterunternehmens der
      nach Art. 16 CSDDD geprüften EU-Tochter** (bei `.mitgliedstaat _`, bezogen auf deren eigene
      Pflicht nach Art. 40a Abs. 1 UAbs. 1; ab `stichtagWelle4Drittland` = `20280101` liefert `none`
      bei `.drittland _` bzw. bei `istEuTochterEinesDrittlandsunternehmens ≠ some false` ehrlich
      `.offen`; für Geschäftsjahre vor dem `1. Januar 2028` greift vorab bestimmt `.nein`). -/
  csrdDrittlandArt40aFall : Option DrittlandFallArt40a := none
  /-- Maßgeblicher Geschäftsjahresbeginn für die Art.-40a-Prüfung (Standard: `20300101`,
      nach Anwendungsbeginn Welle 4 ab `20280101` und im Geltungszeitraum der CSDDD Omnibus I;
      Werte `< 20280101` ergeben nach Art. 5 Abs. 2 UAbs. 2 CSRD bestimmt `.nein`, auch bei `none`). -/
  csrdArt40aStichtag : DatumZahl := 20300101
  csdddGeltungFall : CSDDD.GeltungsFallArt2
  csdddHoldingFall : CSDDD.HoldingBefreiungFallArt2Abs3
deriving DecidableEq, Repr

/-- Ergebnis des Live-Abgleichs zwischen CSRD und CSDDD (Schwellen, Klimaplan, Holding & Art. 16 Abs. 2). -/
structure CsrdCsdddAbgleich where
  csrdEinzelPflicht : Ergebnis
  csrdKonzernPflicht : Ergebnis
  /-- Akteursbezogene Drittlands-Nachhaltigkeitsberichtspflicht nach Art. 40a RL 2013/34/EU für
      dasselbe nach Art. 16 CSDDD geprüfte Unternehmen: für Geschäftsjahre vor dem `1. Januar 2028`
      (`csrdArt40aStichtag < stichtagWelle4Drittland`, Art. 5 Abs. 2 UAbs. 2 CSRD) stets `.nein`
      (unabhängig von ausgelassenen Falldaten); ab `20280101` bei `.drittland _` über
      `(art40aVerpflichteter ...).berichtspflichtGesamt` (bei `none` ehrlich `.offen`) und bei
      `.mitgliedstaat _` über `istEuTochterEinesDrittlandsunternehmens ∧ tochterVerpflichtet`
      (bei `some false` stets `.nein`, bei qualifizierter EU-Tochter `.ja`, bei nicht
      qualifizierter EU-Tochter auch neben qualifizierter EU-Zweigniederlassung `.nein`, bei
      offenem Status `.offen`). -/
  csrdDrittlandPflichtArt40a : Ergebnis
  csdddGeltung : Ergebnis
  /-- Offenlegungspflicht über den Klimaschutz- und 1,5-°C-Übergangsplan in Art. 19a Abs. 2 Buchst. a
      Ziff. iii CSRD (besteht für berichtspflichtige Unternehmen auch nach Omnibus I fort!). -/
  csrdUebergangsplanOffenlegungArt19a : Ergebnis
  /-- Umsetzungspflicht eines Klimaschutz-Übergangsplans nach Art. 22 CSDDD (live aus `CSDDD`:
      unter `.omnibusI2026` wegen Streichung durch `32026L0470` stets `.nein`!). -/
  csdddKlimaplanUmsetzungArt22 : Ergebnis
  /-- Befreiung einer Beteiligungsgesellschaft nach Art. 29a Abs. 7a CSRD (ohne EU-Tochterbenennung,
      ohne Behördengenehmigung und ohne gemeinsame Konzernhaftung!). -/
  csrdHoldingBefreiungArt29aAbs7a : Ergebnis
  /-- Holding-Befreiung nach Art. 2 Abs. 3 CSDDD (live aus `CSDDD`: setzt über `SR-8` zwingend
      eine oberste Muttergesellschaft **im CSDDD-Anwendungsbereich** sowie EU-Tochterbenennung +
      Behördengenehmigung voraus!). -/
  csdddHoldingBefreiungArt2Abs3 : Ergebnis
  /-- Zwingend fortbestehende gemeinsame Haftung der befreiten Holding nach Art. 2 Abs. 3 UAbs. 3 CSDDD
      (bei fehlender CSDDD-Geltung stets `.nein`!). -/
  csdddHoldingGemeinsameHaftung : Ergebnis
  /-- Schnittstelle **Art. 16 Abs. 2 CSDDD × Art. 19a / 29a / 40a / 29a Abs. 7a CSRD**: Greift im
      Wortlaut des Art. 16 Abs. 2 CSDDD die Ausnahme von der eigenen jährlichen CSDDD-Erklärung
      (Art. 16 Abs. 1)? Art. 16 Abs. 2 CSDDD nennt ausdrücklich Unternehmen, die Art. 19a, 29a
      **oder 40a** unterliegen oder nach Art. 19a Abs. 9 / Art. 29a Abs. 8 (Tochterbefreiung)
      ausgenommen sind — das neue Holding-Wahlrecht des **Art. 29a Abs. 7a** bleibt unerwähnt! -/
  csdddArt16Abs2AusnahmeWortlautGedeckt : Ergebnis
deriving DecidableEq, Repr

/-- **Schnittstelle Art. 16 Abs. 2 CSDDD × Art. 19a / 29a / 40a / 29a Abs. 7a CSRD:** Prüft den
    Wortlaut der Befreiung von der jährlichen CSDDD-Erklärung (Art. 16 Abs. 1 CSDDD). Erfasst im
    Wortlaut Unternehmen, die Art. 19a, 29a oder 40a RL 2013/34/EU unterliegen oder nach
    Art. 19a Abs. 9 bzw. Art. 29a Abs. 8 befreit sind — erwähnt aber das Holding-Wahlrecht des
    Art. 29a Abs. 7a nicht! -/
def csdddArt16Abs2WortlautAusnahme (unterliegtArt19aOder29aOder40a : Ergebnis)
    (befreitNachArt19aAbs9Oder29aAbs8 : Option Bool := some false) : Ergebnis :=
  ergebnisOder unterliegtArt19aOder29aOder40a
    (optionBoolZuErgebnis befreitNachArt19aAbs9Oder29aAbs8)

/-- **Brücke 1 (Live-Aufruf `EuLawLean.CSDDD.*`, `SR-8`):**
    Vergleicht Geltungsbereich, Übergangsplan-Regime, Holding-Befreiung und die
    Art.-16-Abs.-2-CSDDD-Schnittstelle zwischen CSRD (Art. 19a, Art. 29a **und Art. 40a**) und
    CSDDD unter realen Funktionsaufrufen beider Pakete.
    * Propagiert die berechnete CSDDD-Geltung (`csdddGelt`) sowie den Oberste-Mutter-Status
      zwingend in `CSDDD.holdingBefreiungWirksamArt2Abs3` und
      `CSDDD.holdingGemeinsameHaftungBestehtFortArt2Abs3` (bei `csdddGelt = .nein` stets `.nein`!).
    * Prüft vorab den Anwendungsbeginn von Art. 40a (`stichtagWelle4Drittland` = `1. Januar 2028`,
      Art. 5 Abs. 2 UAbs. 2 CSRD): für `csrdArt40aStichtag < 20280101` gilt stets `.nein`, auch bei
      `csrdDrittlandArt40aFall := none` oder `istEuTochterEinesDrittlandsunternehmens := none`.
    * Ordnet die Art.-40a-Pflicht ab `20280101` akteursbezogen über `fall.csdddGeltungFall.gruendungsOrt` zu:
      - bei `.drittland _` live über `(art40aVerpflichteter ...).berichtspflichtGesamt` (bei
        `none` ehrlich `.offen`),
      - bei `.mitgliedstaat _` über die Kleene-Konjunktion von
        `istEuTochterEinesDrittlandsunternehmens` mit der eigenen Tochterpflicht
        `(art40aVerpflichteter ...).tochterVerpflichtet` (bei `none` ehrlich `.offen`),
      und speist `csrdEinzel ∨ csrdKonzern ∨ csrdArt40a` in `csdddArt16Abs2WortlautAusnahme` ein. -/
def brueckeCsrdCsddd (fall : CsrdCsdddFall)
    (befreitNachArt19aAbs9Oder29aAbs8 : Option Bool := some false) : CsrdCsdddAbgleich :=
  let csrdEinzel := art19aBerichtspflichtigDemGrundeNach fall.csrdFassung fall.csrdLesartBezugsjahr fall.csrdEinzelFall
  let csrdKonzern := art29aBerichtspflichtigDemGrundeNach fall.csrdFassung fall.csrdKonzernFall fall.csrdLesartBezugsjahr
  let csrdArt40a :=
    if fall.csrdArt40aStichtag < stichtagWelle4Drittland then .nein
    else
      match fall.csdddGeltungFall.gruendungsOrt with
      | .mitgliedstaat _ =>
        let tochterPflicht :=
          match fall.csrdDrittlandArt40aFall with
          | some df => (art40aVerpflichteter fall.csrdFassung fall.csrdArt40aStichtag df).tochterVerpflichtet
          | none => .offen
        ergebnisUnd (optionBoolZuErgebnis fall.istEuTochterEinesDrittlandsunternehmens) tochterPflicht
      | .drittland _ =>
        match fall.csrdDrittlandArt40aFall with
        | some df => (art40aVerpflichteter fall.csrdFassung fall.csrdArt40aStichtag df).berichtspflichtGesamt
        | none => .offen
  let csdddGelt := CSDDD.faelltInGeltungsbereichArt2 fall.csdddFassung fall.csdddGeltungFall
  let csdddKlima := CSDDD.klimaplanPflichtArt22 fall.csdddFassung csdddGelt
  let csrdHold := holdingBefreiungGreiftArt29aAbs7a fall.csrdFassung fall.csrdKonzernFall
  let istObersteMutterImCsdddBereich :=
    ergebnisUnd csdddGelt
      (ergebnisUnd (vonBool fall.csdddGeltungFall.vorJahr.istObersteMuttergesellschaft)
        fall.csdddHoldingFall.istObersteMutterImAnwendungsbereich)
  let effektiverCsdddHoldingFall : CSDDD.HoldingBefreiungFallArt2Abs3 :=
    { fall.csdddHoldingFall with istObersteMutterImAnwendungsbereich := istObersteMutterImCsdddBereich }
  let csdddHold := CSDDD.holdingBefreiungWirksamArt2Abs3 effektiverCsdddHoldingFall
  let csdddHaft := CSDDD.holdingGemeinsameHaftungBestehtFortArt2Abs3 effektiverCsdddHoldingFall
  let csrdPflichtAktiv := ergebnisOder csrdEinzel csrdKonzern
  let csrdArt19aOder29aOder40a := ergebnisOder csrdEinzel (ergebnisOder csrdKonzern csrdArt40a)
  let art16Ausnahme := csdddArt16Abs2WortlautAusnahme csrdArt19aOder29aOder40a befreitNachArt19aAbs9Oder29aAbs8
  { csrdEinzelPflicht := csrdEinzel
    csrdKonzernPflicht := csrdKonzern
    csrdDrittlandPflichtArt40a := csrdArt40a
    csdddGeltung := csdddGelt
    csrdUebergangsplanOffenlegungArt19a := csrdPflichtAktiv
    csdddKlimaplanUmsetzungArt22 := csdddKlima
    csrdHoldingBefreiungArt29aAbs7a := csrdHold
    csdddHoldingBefreiungArt2Abs3 := csdddHold
    csdddHoldingGemeinsameHaftung := csdddHaft
    csdddArt16Abs2AusnahmeWortlautGedeckt := art16Ausnahme }

/-! ## Brücke 2: CSRD × Sektorale Sorgfaltspflichten-Akte (`CRMA` × `Batterien` × `EUDR`) -/

/-- Sachverhalt für den Live-Abgleich eines durch Omnibus I aus der CSRD entlasteten Unternehmens
    gegenüber CRMA Art. 24, Batterien-VO Art. 48, EUDR Art. 3 sowie der CSRD-Wertschöpfungsketten-Obergrenze. -/
structure SektorSorgfaltCsrdFall where
  csrdEinzelFall : EinzelBerichtFallArt19a
  crmaFall : CRMA.RisikovorsorgeSachverhaltArt24
  batterienFall : Batterien.SorgfaltSachverhaltArt47
  eudrFall : EUDR.VerbotArt3Lage
  /-- Informationsersuchen eines CSRD-pflichtigen Kunden an dieses (Zulieferer-)Unternehmen. -/
  wertschoepfungsketteAlsZulieferer : WertschoepfungskettenFall
deriving DecidableEq, Repr

/-- Ergebnis des sektoralen Cross-Act-Abgleichs (`SR-12`: weist die verwendete Bezugsjahr-Lesart aus). -/
structure SektorSorgfaltCsrdAbgleich where
  verwendeteBezugsjahrLesart : LesartBezugsjahrOmnibusI
  csrdOmnibusIPflicht : Ergebnis
  crmaArt24Pflicht : Ergebnis
  batterienArt48Pflicht : Ergebnis
  eudrArt3Zulaessig : Ergebnis
  /-- Verweigerungsrecht des Zulieferers gegen CSRD-only-Abfragen über Art. 29ca hinaus. -/
  csrdWertschoepfungskettenSchutz : Ergebnis
  /-- Verweigerungsrecht desselben Zulieferers gegen unionsrechtliche Sorgfaltspflichten-Abfragen
      (Art. 19a Abs. 3 UAbs. 5 Buchst. a: stets `.nein`!). -/
  schutzGegenSorgfaltspflichtErsuchen : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 2 (Live-Aufrufe `EuLawLean.CRMA.*`, `EuLawLean.Batterien.*`, `EuLawLean.EUDR.*`, `SR-12`):**
    Zeigt im Kernel, dass Omnibus-I-Entlastungen in der CSRD sektorale Lieferkettenpflichten
    (CRMA `> 500` / `> 150 Mio.`, Batterien `≥ 40 Mio.`, EUDR `0 t` — vorbehaltlich Tätigkeit,
    Produkt und Zeitpunkt) unberührt lassen und dass die CSRD-Wertschöpfungsketten-Obergrenze gemäß
    Art. 19a Abs. 3 UAbs. 5 Buchst. a nicht gegen unionsrechtliche Sorgfaltspflichten-Ersuchen sperrt.
    **`lesart` ist expliziter Parameter** (keine fest verdrahtete EN/FR-Vorgabe!). -/
def brueckeSektorSorgfaltCsrd (lesart : LesartBezugsjahrOmnibusI)
    (fall : SektorSorgfaltCsrdFall) : SektorSorgfaltCsrdAbgleich :=
  let csrd := art19aBerichtspflichtigDemGrundeNach .omnibusI2026 lesart fall.csrdEinzelFall
  let crma := CRMA.risikobewertungPflichtigArt24 fall.crmaFall
  let batt := Batterien.sorgfaltspflichtAktivArt48 fall.batterienFall
  let eudr := EUDR.inverkehrbringenZulaessigArt3 fall.eudrFall
  let schutzCsrd :=
    verweigerungsrechtWertschoepfungsketteArt19aAbs3 .omnibusI2026
      { fall.wertschoepfungsketteAlsZulieferer with zweck := .csrdBerichterstattung }
  let schutzSorgfalt :=
    verweigerungsrechtWertschoepfungsketteArt19aAbs3 .omnibusI2026
      { fall.wertschoepfungsketteAlsZulieferer with zweck := .unionsrechtlicheSorgfaltspflicht }
  { verwendeteBezugsjahrLesart := lesart
    csrdOmnibusIPflicht := csrd
    crmaArt24Pflicht := crma
    batterienArt48Pflicht := batt
    eudrArt3Zulaessig := eudr
    csrdWertschoepfungskettenSchutz := schutzCsrd
    schutzGegenSorgfaltspflichtErsuchen := schutzSorgfalt }

/-! ## Brücke 3: CSRD × Hinweisgeber-RL (`EuLawLean.Hinweisgeber.*`) -/

/-- Konkreter Gegenstand des gemeldeten Verstoßes im CSRD-Kontext zur objektiven Prüfung des
    sachlichen Anwendungsbereichs nach Art. 2 Abs. 1–2 i. V. m. Anhang RL (EU) 2019/1937 (`SR-4`).
    **Wichtig:** Ein bloßer PIE-Status des Unternehmens begründet keine pauschale sachliche
    Erfassung; erforderlich ist ein konkreter Verstoß gegen einen im Anhang gelisteten Rechtsakt
    (z. B. Art. 4 Abs. 5 Transparenz-RL 2004/109/EG oder Abschlussprüfer-RL/VO). -/
inductive GemeldeterVerstossCSRD where
  /-- Konkreter Verstoß gegen Emittenten-Pflichten nach Art. 4 Abs. 5 Transparenz-RL 2004/109/EG
      (Anhang Teil I.B Ziff. xii RL (EU) 2019/1937). -/
  | emittentenVerstossTransparenzRLArt4Abs5
  /-- Konkreter Verstoß gegen Bestätigungs- oder Prüfungspflichten nach Abschlussprüfer-RL 2006/43/EG
      (Anhang Teil II.A.1 Ziff. iii) oder Abschlussprüfer-VO (EU) Nr. 537/2014 (Anhang Teil I.B Ziff. vii). -/
  | abschlusspruefungVerstossRL2006_43OderVO537_2014
  /-- Reiner Verstoß gegen Art. 19a / 29a RL 2013/34/EU (Bilanzrichtlinie) ohne gleichzeitigen
      Verstoß gegen einen Anhang-Rechtsakt: RL 2013/34/EU steht **nicht** im Anhang der
      RL (EU) 2019/1937 → objektiv nur bei nationaler Ausdehnung nach Art. 2 Abs. 2 erfasst! -/
  | reinerBilanzRL2013_34Verstoss
  /-- Zugleich konkreter Verstoß gegen einen materiellen Umweltrechtsakt in Anhang Teil I.E
      RL (EU) 2019/1937. -/
  | begleitenderUmweltrechtsVerstossAnhangIE
deriving DecidableEq, Repr

/-- Sachverhalt für die Live-Brücke CSRD × Hinweisgeber-RL (EU) 2019/1937 (`SR-4`) mit strikter
    Trennung von (a) konkretem gemeldetem Verstoß, (b) Kanalpflicht des Rechtsträgers nach Art. 8
    und (c) Ex-ante-Schutzlage des Hinweisgebers nach Art. 4 & Art. 6 Abs. 1. -/
structure HinweisgeberCsrdFall where
  /-- (a) Konkreter gemeldeter Verstoß (objektive Prüfung Art. 2 Abs. 1–2). -/
  gemeldeterVerstoss : GemeldeterVerstossCSRD
  /-- Hat der Mitgliedstaat die Hinweisgeber-RL nach Art. 2 Abs. 2 auf Verstöße gegen nationale
      Umsetzungsvorschriften zur RL 2013/34/EU ausgedehnt (`none` → ehrlich `.offen`)? -/
  nationaleAusdehnungArt2Abs2AufBilanzRL : Option Bool := none
  /-- (b) Eigenständige Sachverhaltslage des verpflichteten Rechtsträgers für die Pflicht zur
      Einrichtung interner Meldekanäle nach Art. 8 Abs. 3–4 RL (EU) 2019/1937 (einschließlich
      0-Arbeitnehmer-Schwelle für Anhang-Teil-I.B/II-Rechtsträger). -/
  kanalLageArt8 : Hinweisgeber.InternerKanalLageArt8
  /-- (c) Personenkategorie nach Art. 4 Abs. 1–4 (strikte Rollentrennung zwischen Primär-Hinweisgeber
      Art. 4 Abs. 1–3 und mittelbar geschütztem Mittler / Gewerkschaftsvertreter / verbundener
      juristischer Person nach Art. 4 Abs. 4!). -/
  personKat : Hinweisgeber.PersonenKategorieArt4
  /-- Erlangung der Informationen im beruflichen Kontext (Art. 4 Abs. 1)? -/
  imBeruflichenKontext : Option Bool := none
  /-- Ex-ante-Schutzvoraussetzungen nach Art. 6 Abs. 1 i. V. m. ErwG 32 (gutgläubiger Irrtum über
      Wahrheit oder Anwendungsbereich bleibt geschützt!). -/
  schutzLageArt6 : Hinweisgeber.SchutzLageArt6
  /-- Nationale Pflicht zur Bearbeitung anonymer Meldungen (Art. 6 Abs. 2). -/
  nationaleAnonymePflicht : Option Bool := none
deriving DecidableEq, Repr

/-- Ergebnis der Live-Brücke CSRD × Hinweisgeber-RL (`SR-4`) mit drei getrennten Prüfungssäulen:
    1. `objektiverVerstossErfasstArt2`: objektiver sachlicher Anwendungsbereich des konkreten Verstoßes.
    2. `nullSchwelleArt8Abs4FuerRechtstraeger` & `pflichtInternerKanalRechtstraegerArt8`:
       Einrichtungspflicht des Rechtsträgers nach Art. 8 Abs. 3–4.
    3. `persoenlichErfasstArt4`, `exAnteSchutzArt6Abs1` & `hinweisgeberSchutzExAnteArt4UndArt6`:
       individueller Schutzanspruch nach Art. 4 i. V. m. Art. 6 Abs. 1 Buchst. a (ErwG 32) —
       **nicht** durch Ex-post-Verknüpfung mit `objektiverVerstossErfasstArt2` ausgehebelt! -/
structure HinweisgeberCsrdAbgleich where
  /-- (a) Objektive Erfassung des konkret gemeldeten Verstoßes nach Art. 2 Abs. 1–2. -/
  objektiverVerstossErfasstArt2 : Ergebnis
  /-- (b) Unterliegt der Rechtsträger der 0-Arbeitnehmer-Schwelle des Art. 8 Abs. 4 (Anhang I.B / II)? -/
  nullSchwelleArt8Abs4FuerRechtstraeger : Bool
  /-- (b) Pflicht des Rechtsträgers zur Einrichtung eines internen Meldekanals nach Art. 8 (live!). -/
  pflichtInternerKanalRechtstraegerArt8 : Ergebnis
  /-- (c) Rollentrennung Art. 4 Abs. 1–3 vs. Art. 4 Abs. 4. -/
  istPrimaererHinweisgeberArt4Abs1Bis3 : Bool
  istMittelbarGeschuetztArt4Abs4 : Bool
  persoenlichErfasstArt4 : Ergebnis
  /-- (c) Ex-ante-Schutzvoraussetzungen nach Art. 6 Abs. 1 (live aus `Hinweisgeber`!). -/
  exAnteSchutzArt6Abs1 : Ergebnis
  /-- (c) Individueller Hinweisgeberschutz (persönlicher Bereich Art. 4 ∧ Ex-ante-Schutz Art. 6 Abs. 1):
      bleibt auch bei begründetem Irrtum über die objektive Erfassung eines reinen Bilanz-RL-Verstoßes
      gewahrt (Art. 6 Abs. 1 Buchst. a + ErwG 32)! -/
  hinweisgeberSchutzExAnteArt4UndArt6 : Ergebnis
  anonymeMeldungPflichtArt6Abs2 : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 3 (Live-Aufrufe `EuLawLean.Hinweisgeber.*`, `SR-4`):**
    Führt (a) die objektive sachliche Erfassung des konkreten gemeldeten Verstoßes (`Art. 2`),
    (b) die interne Kanalpflicht des Rechtsträgers (`Art. 8`) und (c) den persönlichen
    Ex-ante-Schutz des Hinweisgebers (`Art. 4` & `Art. 6 Abs. 1 Buchst. a` + ErwG 32) als
    **drei eigenständige Prüfungen**. -/
def brueckeHinweisgeberCsrd (fall : HinweisgeberCsrdFall) : HinweisgeberCsrdAbgleich :=
  let sachBereich :=
    match fall.gemeldeterVerstoss with
    | .emittentenVerstossTransparenzRLArt4Abs5 =>
      Hinweisgeber.SachbereichArt2.anhangRechtsakt .finanzdienstleistungenUndGeldwaesche
    | .abschlusspruefungVerstossRL2006_43OderVO537_2014 =>
      Hinweisgeber.SachbereichArt2.anhangRechtsakt .finanzdienstleistungenUndGeldwaesche
    | .begleitenderUmweltrechtsVerstossAnhangIE =>
      Hinweisgeber.SachbereichArt2.anhangRechtsakt .umweltschutz
    | .reinerBilanzRL2013_34Verstoss =>
      Hinweisgeber.SachbereichArt2.nichtInArt2Abs1
  let objektivSachlich :=
    Hinweisgeber.sachlichErfasstArt2 sachBereich fall.nationaleAusdehnungArt2Abs2AufBilanzRL
  let nullSchwelle := fall.kanalLageArt8.faelltUnterAnhangTeilIBOderTeilII
  let kanalPflicht := Hinweisgeber.pflichtInternerKanalArt8 fall.kanalLageArt8
  let primaer := Hinweisgeber.istPrimaererHinweisgeberArt4 fall.personKat
  let mittelbar := Hinweisgeber.istMittelbarGeschuetztArt4Abs4 fall.personKat
  let pers := Hinweisgeber.persoenlichErfasstArt4 fall.personKat fall.imBeruflichenKontext
  let schutz6 := Hinweisgeber.schutzAnspruchArt6Abs1 fall.schutzLageArt6
  let schutzExAnte := ergebnisUnd pers schutz6
  let anonym := Hinweisgeber.pflichtAnonymeMeldungBearbeitenArt6Abs2 false fall.nationaleAnonymePflicht
  { objektiverVerstossErfasstArt2 := objektivSachlich
    nullSchwelleArt8Abs4FuerRechtstraeger := nullSchwelle
    pflichtInternerKanalRechtstraegerArt8 := kanalPflicht
    istPrimaererHinweisgeberArt4Abs1Bis3 := primaer
    istMittelbarGeschuetztArt4Abs4 := mittelbar
    persoenlichErfasstArt4 := pers
    exAnteSchutzArt6Abs1 := schutz6
    hinweisgeberSchutzExAnteArt4UndArt6 := schutzExAnte
    anonymeMeldungPflichtArt6Abs2 := anonym }

/-! ## Brücke 4: CSRD × DSGVO (`EuLawLean.DSGVO.*`) -/

/-- Sachverhalt für die Live-Brücke CSRD × DSGVO (**CSRD-spezifische Ausnahme nach
    Art. 17 Abs. 3 Buchst. b DSGVO** i. V. m. Art. 6 Abs. 1 Buchst. c und Art. 17 Abs. 1 Buchst. a
    DSGVO, `SR-12`).
    * **Reichweite:** Modelliert wird ausschließlich die auf eine aktive CSRD-Pflicht gestützte
      Löschungsausnahme des Art. 17 Abs. 3 Buchst. b DSGVO (nicht weitere Ausnahmen des Art. 17
      Abs. 3 wie Rechtsansprüche nach Buchst. e oder allgemeine handels- oder steuerrechtliche
      Aufbewahrungspflichten außerhalb der CSRD).
    * **Eigenständigkeit:** `datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a` ist ein
      eigenständiger tatsächlicher Eingabeparameter (`Option Bool := none`) und wird niemals
      stillschweigend als Negation der CSRD-Pflicht abgeleitet! -/
structure DsgvoCsrdFall where
  /-- Besteht eine aktive CSRD-Offenlegungs-, Prüfungs- oder Aufbewahrungspflicht (Art. 19a, 29a,
      30, 33a, 34 RL 2013/34/EU)? -/
  csrdRechtlichePflichtAktiv : Ergebnis := .offen
  /-- Ist die Verarbeitung bzw. Speicherung gerade dieser personenbezogenen Daten zur Erfüllung der
      CSRD-Pflicht *erforderlich* (Art. 6 Abs. 1 Buchst. c / Art. 17 Abs. 3 Buchst. b DSGVO)? -/
  verarbeitungFuerCsrdPflichtErforderlich : Option Bool := none
  /-- Eigenständige Prüfung nach Art. 17 Abs. 1 Buchst. a DSGVO: Sind die personenbezogenen Daten
      für die Zwecke, für die sie erhoben oder auf sonstige Weise verarbeitet wurden, nicht mehr
      notwendig (`none` → ehrlich `.offen`)? -/
  datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a : Option Bool := none
  /-- Greift das neue CSRD-Auslassungsrecht zum Schutz der Privatsphäre einer natürlichen Person
      nach Art. 19a Abs. 3 UAbs. 8 Buchst. d (Omnibus I)? -/
  privatsphaereAuslassungArt19aAbs3dAktiv : Option Bool := none
deriving DecidableEq, Repr

/-- Ergebnis der Live-Brücke CSRD × DSGVO (für die CSRD-spezifische Art.-17-Abs.-3-Buchst.-b-Ausnahme). -/
structure DsgvoCsrdAbgleich where
  /-- Rechtsgrundlage Art. 6 Abs. 1 Buchst. c DSGVO durch CSRD-Pflicht gedeckt? -/
  rechtsgrundlageArt6Abs1cGedeckt : Ergebnis
  /-- Sperrt die **CSRD-spezifische** Ausnahme des Art. 17 Abs. 3 Buchst. b DSGVO den
      Löschungsanspruch (soweit CSRD-Pflicht Verarbeitung erfordert und keine Privatsphäre-
      Auslassung nach Art. 19a Abs. 3 Buchst. d greift)? -/
  loeschungsAusnahmeArt17Abs3bErforderlich : Ergebnis
  /-- Live-Ergebnis von `DSGVO.art17LoeschungAnspruch` für Art. 17 Abs. 1 Buchst. a i. V. m. der
      CSRD-spezifischen Ausnahme des Art. 17 Abs. 3 Buchst. b (vorbehaltlich sonstiger
      Ausnahmetatbestände außerhalb der CSRD). -/
  loeschungsAnspruchArt17DSGVO : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 4 (Live-Aufruf `EuLawLean.DSGVO.art17LoeschungAnspruch`, `SR-12`):**
    Koppelt die CSRD-Offenlegungspflicht über Art. 6 Abs. 1 Buchst. c und die **CSRD-spezifische
    Ausnahme des Art. 17 Abs. 3 Buchst. b DSGVO** mit der eigenständigen Art.-17-Abs.-1-Buchst.-a-
    Prüfung (andere Ausnahmetatbestände des Art. 17 Abs. 3 bleiben unberührt). -/
def brueckeDsgvoCsrd (fall : DsgvoCsrdFall) : DsgvoCsrdAbgleich :=
  let pflichtErf :=
    ergebnisUnd fall.csrdRechtlichePflichtAktiv
      (ergebnisUnd (optionBoolZuErgebnis fall.verarbeitungFuerCsrdPflichtErforderlich)
        (optionBoolNichtZuErgebnis fall.privatsphaereAuslassungArt19aAbs3dAktiv))
  let loeschFall : DSGVO.LoeschungsfallArt17 :=
    { grund := some .nichtMehrNotwendig
      grundErfuellt := optionBoolZuErgebnis fall.datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a
      ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe
      ausnahmeErforderlich := pflichtErf }
  let anspruch := DSGVO.art17LoeschungAnspruch loeschFall
  { rechtsgrundlageArt6Abs1cGedeckt := pflichtErf
    loeschungsAusnahmeArt17Abs3bErforderlich := pflichtErf
    loeschungsAnspruchArt17DSGVO := anspruch }

/-! ## Brücke 5: CSRD × Geschäftsgeheimnis-RL (`EuLawLean.Geschaeftsgeheimnisse.*`) -/

/-- Sachverhalt für die Live-Brücke zwischen CSRD Art. 19a Abs. 3 UAbs. 8 Buchst. b (Omnibus I)
    und RL (EU) 2016/943 (Art. 1 Abs. 2 Buchst. b, Art. 2 Nr. 1, Art. 3 Abs. 2, Art. 5 Buchst. d). -/
structure GeschaeftsgeheimnisCsrdFall where
  csrdFassung : FassungCSRD := .omnibusI2026
  /-- Kumulative Geschäftsgeheimnis-Kriterien nach Art. 2 Nr. 1 RL (EU) 2016/943 (live geprüft!). -/
  kriterienArt2Nr1 : Geschaeftsgeheimnisse.GeschaeftsgeheimnisKriterien
  /-- Offenlegung des Gebrauchs der Auslassungsbefreiung (Art. 19a Abs. 3 UAbs. 8 Buchst. b Ziff. i). -/
  gebrauchOffengelegt : Option Bool := none
  /-- Periodische Überprüfung zu jedem Berichtsstichtag (Ziff. ii). -/
  erneuteUeberpruefungJederStichtag : Option Bool := none
  /-- Besteht eine zwingende gesetzliche CSRD-Offenlegungspflicht (d. h. Auslassung greift nicht
      oder wird nicht genutzt)? -/
  zwingendeCsrdOffenlegungPflichtig : Option Bool := none
  /-- Ausnahmeprüfung nach Art. 5 RL (EU) 2016/943 (insb. Buchst. d: unionsrechtlich anerkanntes
      legitimes Interesse). -/
  ausnahmeArt5 : Geschaeftsgeheimnisse.AusnahmePruefungArt5
deriving DecidableEq, Repr

/-- Ergebnis der Live-Brücke CSRD × Geschäftsgeheimnis-RL. -/
structure GeschaeftsgeheimnisCsrdAbgleich where
  istGeschaeftsgeheimnisArt2Nr1 : Ergebnis
  csrdAuslassungZulaessigArt19aAbs3b : Ergebnis
  /-- Art. 1 Abs. 2 Buchst. b RL (EU) 2016/943: Berührt die Geschäftsgeheimnis-RL gesetzliche
      Offenlegungspflichten aus Gründen des öffentlichen Interesses? (Live: stets `false`!). -/
  rl2016_943BeruehrtGesetzlicheOffenlegung : Bool
  /-- Art. 3 Abs. 2 RL (EU) 2016/943: Ist eine durch Unionsrecht vorgeschriebene CSRD-Offenlegung
      rechtmäßig? (Live-Aufruf!). -/
  offenlegungRechtmaessigArt3Abs2 : Ergebnis
  /-- Art. 5 Buchst. a–d RL (EU) 2016/943: Muss ein Abhilfeantrag abgelehnt werden (z. B. Buchst. d)? -/
  antragAbzulehnenArt5 : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 5 (Live-Aufrufe `EuLawLean.Geschaeftsgeheimnisse.*`):**
    Verbindet die Art.-2-Nr.-1-Geschäftsgeheimnisprüfung mit dem neuen CSRD-Auslassungsrecht
    (Art. 19a Abs. 3 Buchst. b) sowie den Vorrangregeln der Art. 1 Abs. 2 Buchst. b, Art. 3 Abs. 2
    und Art. 5 Buchst. d RL (EU) 2016/943. -/
def brueckeGeschaeftsgeheimnisCsrd (fall : GeschaeftsgeheimnisCsrdFall) :
    GeschaeftsgeheimnisCsrdAbgleich :=
  let istGeh := Geschaeftsgeheimnisse.istGeschaeftsgeheimnis fall.kriterienArt2Nr1
  let prozedur :=
    ergebnisUnd (optionBoolZuErgebnis fall.gebrauchOffengelegt)
      (optionBoolZuErgebnis fall.erneuteUeberpruefungJederStichtag)
  let auslassung :=
    match fall.csrdFassung with
    | .erstfassung2022 | .stopTheClock2025 => .nein
    | .omnibusI2026 => ergebnisUnd istGeh prozedur
  let beruehrt :=
    Geschaeftsgeheimnisse.beruehrtBereichArt1Abs2
      .gesetzlicheOffenlegungspflichtOeffentlichesInteresse
  let rechtm :=
    Geschaeftsgeheimnisse.handlungRechtmaessigArt3Abs2 fall.zwingendeCsrdOffenlegungPflichtig
  let art5 := Geschaeftsgeheimnisse.antragMussAbgelehntWerdenArt5 fall.ausnahmeArt5
  { istGeschaeftsgeheimnisArt2Nr1 := istGeh
    csrdAuslassungZulaessigArt19aAbs3b := auslassung
    rl2016_943BeruehrtGesetzlicheOffenlegung := beruehrt
    offenlegungRechtmaessigArt3Abs2 := rechtm
    antragAbzulehnenArt5 := art5 }

/-! ## Vollständige Stichtagssynopse (`stichtagSynopseCSRD`, `20221216` bis `20310430`) -/

/-- Weitere zentrale CSRD-, Stop-the-Clock- und Omnibus-I-Stichtage. -/
def stichtagCsrdVeroeffentlichung : DatumZahl := 20221216
def stichtagCsrdInkrafttreten : DatumZahl := 20230105
def stichtagCsrdUmsetzung : DatumZahl := 20240706
def stichtagStopTheClockInkrafttreten : DatumZahl := 20250417
def stichtagStopTheClockUmsetzung : DatumZahl := 20251231
def stichtagOmnibusIInkrafttreten : DatumZahl := 20260318
def stichtagOmnibusICsrdUmsetzung : DatumZahl := 20270319
def stichtagArt29fTechBericht : DatumZahl := 20280319
def stichtagArt6Abs2PruefungsmarktBericht : DatumZahl := 20281231
def stichtagArt6Abs1AbdeBericht : DatumZahl := 20290430
def stichtagArt6Abs1CBericht : DatumZahl := 20310430

/-- Vollständige chronologische Stichtagssynopse der CSRD (von der Erstveröffentlichung `2022` über
    historische Erstfassungs-Termine, Stop-the-Clock `2025` und Omnibus I `2026` bis zur
    Überprüfungsklausel `2031`, `SR-11`). -/
def stichtagSynopseCSRD : List (DatumZahl × String) :=
  [ (stichtagCsrdVeroeffentlichung, "Veröffentlichung CSRD RL (EU) 2022/2464 im ABl. L 322")
  , (stichtagCsrdInkrafttreten, "Inkrafttreten CSRD (Art. 7: 20. Tag nach Veröffentlichung)")
  , (stichtagEsrsErstpaket, "Frist ESRS-Erstpaket (Art. 29b Abs. 1 UAbs. 2 RL 2013/34/EU)")
  , (stichtagWelle1Beginn, "Welle 1: Geschäftsjahre ab 1. 1. 2024 (große PIE > 500, Art. 5 Abs. 2 Buchst. a)")
  , (stichtagDrittlandEsrsAlt, "Ursprüngliche Frist Drittlands-ESRS (Art. 40b a. F. RL (EU) 2022/2464; durch RL (EU) 2024/1306 auf 30. 6. 2026 verschoben)")
  , (stichtagCsrdUmsetzung, "Umsetzungsfrist CSRD (Art. 5 Abs. 1)")
  , (stichtagWelle2Alt, "Ursprünglicher Beginn Welle 2 (Art. 5 Abs. 2 Buchst. b a. F.) sowie Beginn Welle-1-Opt-out 2025–2026 (Art. 5 Abs. 2 UAbs. 5) & Drittlandsprüfer-Übergang (Art. 45 Abs. 5b)")
  , (stichtagStopTheClockInkrafttreten, "Inkrafttreten Stop-the-Clock-RL (EU) 2025/794 (Art. 4)")
  , (stichtagStopTheClockUmsetzung, "Umsetzungsfrist Stop-the-Clock-RL (Art. 3 Abs. 1)")
  , (stichtagWelle3Alt, "Ursprünglicher Beginn Welle 3: börsennotierte KMU / SNCI / firmeneigene Versicherer (Art. 5 Abs. 2 Buchst. c a. F.; Stop-the-Clock → 2028, Omnibus I gestrichen)")
  , (stichtagOmnibusIInkrafttreten, "Inkrafttreten Omnibus-I-RL (EU) 2026/470 (Art. 6) & unbefristete Befugnis Art. 49 Abs. 2a")
  , (stichtagDrittlandEsrs, "Verschobene Frist Drittlands-ESRS (Art. 40b RL 2013/34/EU i. d. F. RL (EU) 2024/1306)")
  , (stichtagFreiwilligeStandardsArt29ca, "Frist freiwillige VSME-Standards (Art. 29ca Abs. 1)")
  , (stichtagEsrsUeberarbeitungOmnibusErwG18, "6-Monats-Ziel ESRS-Vereinfachung (ErwG 18 Omnibus I)")
  , (stichtagWelle1EndeOmnibusI, "Ende Begrenzungs- und Opt-out-Zeitraum Welle 1 (Art. 5 Abs. 2 UAbs. 1 Buchst. a & UAbs. 5)")
  , (stichtagWelle2Neu, "Welle 2 Omnibus I (und Stop-the-Clock): Geschäftsjahre ab 1. 1. 2027 (> 450 Mio. EUR & > 1 000, Art. 5 Abs. 2 Buchst. b)")
  , (stichtagIaspGrenzueberschreitend, "Grenzüberschreitender IASP-Dienstleistungspass (Art. 34 Abs. 5)")
  , (stichtagOmnibusICsrdUmsetzung, "Umsetzungsfrist Omnibus I Art. 1–3 (Art. 5 Abs. 1 UAbs. 1 RL (EU) 2026/470)")
  , (stichtagPruefungsstandardsOmnibusIBegrenzt, "Frist EU-Standards für begrenzte Prüfungssicherheit (Art. 26a Abs. 3 RL 2006/43/EG n. F.)")
  , (stichtagWelle4Drittland, "Welle 4: Drittlandsunternehmen ab 1. 1. 2028 (Art. 40a, Art. 5 Abs. 2 UAbs. 2; historisch auch Stop-the-Clock Welle 3 & Ablauf Art. 19a Abs. 7 a. F.)")
  , (stichtagEsapSammelstelleRL2013_34, "Benennung ESAP-Sammelstelle (Art. 33a Abs. 4)")
  , (stichtagEsapUebermittlungRL2013_34, "Beginn ESAP-Übermittlungspflicht (Art. 33a Abs. 1)")
  , (stichtagArt29fTechBericht, "Kommissionsbericht technologische Lösungen (Art. 29f)")
  , (stichtagArt6Abs2PruefungsmarktBericht, "Kommissionsbericht Marktkonzentration Bestätigungsprüfung (Art. 6 Abs. 2 CSRD)")
  , (stichtagArt6Abs1AbdeBericht, "Erster Umsetzungsbericht Art. 6 Abs. 1 Buchst. a, b, d, e CSRD (alle 3 Jahre)")
  , (stichtagArt48iUebergangEnde, "Ablauf EU-Übergangskonsolidierung für Drittlandsgruppen (Art. 48i)")
  , (stichtagDrittlandPrueferUebergangEnde, "Ende vereinfachte Drittlandsprüfer-Registrierung (Art. 45 Abs. 5b RL 2006/43/EG)")
  , (stichtagArt6Abs1CBericht, "Erster Anwendungsbereich-Überprüfungsbericht Art. 6 Abs. 1 Buchst. c CSRD (alle 3 Jahre)")
  ]

/-- Prüft streng monotone Sortierung einer Stichtagsliste (`d₁ < d₂ < ...`). -/
def istStrengMonoton : List (DatumZahl × String) → Bool
  | [] => true
  | [_] => true
  | (d₁, _) :: (d₂, s₂) :: rest => (d₁ < d₂) && istStrengMonoton ((d₂, s₂) :: rest)

theorem stichtagSynopseCSRD_streng_monoton :
    istStrengMonoton stichtagSynopseCSRD = true ∧ stichtagSynopseCSRD.length = 28 := by
  decide

/-! ## Monotoniebeweise und Live-Cross-Act-Theoreme -/

/-- Informationsordnung auf `DsgvoCsrdFall`. -/
def dsgvoCsrdFallVerfeinert (a b : DsgvoCsrdFall) : Prop :=
  verfeinert a.csrdRechtlichePflichtAktiv b.csrdRechtlichePflichtAktiv ∧
  optionVerfeinert a.verarbeitungFuerCsrdPflichtErforderlich b.verarbeitungFuerCsrdPflichtErforderlich ∧
  optionVerfeinert a.datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a
    b.datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a ∧
  optionVerfeinert a.privatsphaereAuslassungArt19aAbs3dAktiv b.privatsphaereAuslassungArt19aAbs3dAktiv

theorem brueckeDsgvoCsrd_monoton {a b : DsgvoCsrdFall} (h : dsgvoCsrdFallVerfeinert a b) :
    verfeinert (brueckeDsgvoCsrd a).loeschungsAnspruchArt17DSGVO
      (brueckeDsgvoCsrd b).loeschungsAnspruchArt17DSGVO := by
  rcases h with ⟨hp, herf, hzweck, hpriv⟩
  have hPflicht :
      verfeinert
        (ergebnisUnd a.csrdRechtlichePflichtAktiv
          (ergebnisUnd (optionBoolZuErgebnis a.verarbeitungFuerCsrdPflichtErforderlich)
            (optionBoolNichtZuErgebnis a.privatsphaereAuslassungArt19aAbs3dAktiv)))
        (ergebnisUnd b.csrdRechtlichePflichtAktiv
          (ergebnisUnd (optionBoolZuErgebnis b.verarbeitungFuerCsrdPflichtErforderlich)
            (optionBoolNichtZuErgebnis b.privatsphaereAuslassungArt19aAbs3dAktiv))) :=
    ergebnisUnd_monoton hp
      (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton herf)
        (optionBoolNichtZuErgebnis_monoton hpriv))
  have hGrund := optionBoolZuErgebnis_monoton hzweck
  unfold brueckeDsgvoCsrd DSGVO.art17LoeschungAnspruch
  dsimp only
  generalize ha1 : optionBoolZuErgebnis a.datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a = g1 at hGrund ⊢
  generalize hb1 : optionBoolZuErgebnis b.datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a = g2 at hGrund ⊢
  generalize ha2 : ergebnisUnd a.csrdRechtlichePflichtAktiv
    (ergebnisUnd (optionBoolZuErgebnis a.verarbeitungFuerCsrdPflichtErforderlich)
      (optionBoolNichtZuErgebnis a.privatsphaereAuslassungArt19aAbs3dAktiv)) = p1 at hPflicht ⊢
  generalize hb2 : ergebnisUnd b.csrdRechtlichePflichtAktiv
    (ergebnisUnd (optionBoolZuErgebnis b.verarbeitungFuerCsrdPflichtErforderlich)
      (optionBoolNichtZuErgebnis b.privatsphaereAuslassungArt19aAbs3dAktiv)) = p2 at hPflicht ⊢
  cases g1 <;> cases g2 <;> cases p1 <;> cases p2 <;>
    simp_all [verfeinert, DSGVO.undErgebnis, DSGVO.nichtErgebnis]

/-- Informationsordnung auf `HinweisgeberCsrdFall` (bei gleichem gemeldetem Verstoß, gleicher
    Kanal-Grundlage, gleicher Personenkategorie und gleichem Meldeweg). -/
def hinweisgeberCsrdFallVerfeinert (a b : HinweisgeberCsrdFall) : Prop :=
  a.gemeldeterVerstoss = b.gemeldeterVerstoss ∧
  optionVerfeinert a.nationaleAusdehnungArt2Abs2AufBilanzRL b.nationaleAusdehnungArt2Abs2AufBilanzRL ∧
  a.kanalLageArt8 = b.kanalLageArt8 ∧
  a.personKat = b.personKat ∧
  optionVerfeinert a.imBeruflichenKontext b.imBeruflichenKontext ∧
  optionVerfeinert a.schutzLageArt6.hinreichenderGrundWahrheit b.schutzLageArt6.hinreichenderGrundWahrheit ∧
  optionVerfeinert a.schutzLageArt6.hinreichenderGrundAnwendungsbereich b.schutzLageArt6.hinreichenderGrundAnwendungsbereich ∧
  a.schutzLageArt6.meldeweg = b.schutzLageArt6.meldeweg ∧
  verfeinert a.schutzLageArt6.wegVoraussetzungenErfuellt b.schutzLageArt6.wegVoraussetzungenErfuellt

private theorem hinweisgeberUnd_monoton {a₁ a₂ b₁ b₂ : Ergebnis}
    (ha : verfeinert a₁ a₂) (hb : verfeinert b₁ b₂) :
    verfeinert (Hinweisgeber.ergebnisUnd a₁ b₁) (Hinweisgeber.ergebnisUnd a₂ b₂) := by
  cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;>
    simp_all [verfeinert, Hinweisgeber.ergebnisUnd]

private theorem hinweisgeberVonOption_monoton {a b : Option Bool} (h : optionVerfeinert a b) :
    verfeinert (Hinweisgeber.vonOption a) (Hinweisgeber.vonOption b) := by
  rcases h with rfl | rfl
  · exact Or.inl rfl
  · exact verfeinert_refl _

theorem brueckeHinweisgeberCsrd_monoton {a b : HinweisgeberCsrdFall}
    (h : hinweisgeberCsrdFallVerfeinert a b) :
    verfeinert (brueckeHinweisgeberCsrd a).objektiverVerstossErfasstArt2
      (brueckeHinweisgeberCsrd b).objektiverVerstossErfasstArt2 ∧
    verfeinert (brueckeHinweisgeberCsrd a).hinweisgeberSchutzExAnteArt4UndArt6
      (brueckeHinweisgeberCsrd b).hinweisgeberSchutzExAnteArt4UndArt6 := by
  rcases h with ⟨hver, hnat, _, hkat, hkont, hwahr, hanw, hweg, hwegok⟩
  unfold brueckeHinweisgeberCsrd
  dsimp only
  constructor
  · rw [hver]
    cases b.gemeldeterVerstoss <;> dsimp only [Hinweisgeber.sachlichErfasstArt2]
    · exact verfeinert_refl .ja
    · exact verfeinert_refl .ja
    · exact hinweisgeberVonOption_monoton hnat
    · exact verfeinert_refl .ja
  · apply ergebnisUnd_monoton
    · rw [hkat]
      unfold Hinweisgeber.persoenlichErfasstArt4
      cases b.personKat <;> dsimp only [Hinweisgeber.istPrimaererHinweisgeberArt4,
        Hinweisgeber.istMittelbarGeschuetztArt4Abs4]
      all_goals try exact hinweisgeberVonOption_monoton hkont
      all_goals exact verfeinert_refl .nein
    · unfold Hinweisgeber.schutzAnspruchArt6Abs1
      apply hinweisgeberUnd_monoton
      · exact hinweisgeberUnd_monoton
          (hinweisgeberVonOption_monoton hwahr)
          (hinweisgeberVonOption_monoton hanw)
      · rw [hweg]
        cases b.schutzLageArt6.meldeweg
        · exact hwegok
        · exact hwegok
        · exact hwegok
        · exact hwegok
        · exact verfeinert_refl .nein

/-- **Brücke 1 (Beweis, `SR-8` + `Art. 16 Abs. 2 CSDDD × Art. 29a Abs. 7a / Art. 40a CSRD`):**
    Fünf vollständig widerspruchsfreie Zeugenfälle unter Omnibus I:
    1. **Zwischenkorridor (`2 500` Besch. / `900 Mio. EUR`):** CSRD `.ja`, CSDDD `.nein` — und wegen
       Geltungspropagation bleiben sowohl `csdddHoldingBefreiungArt2Abs3` als auch
       `csdddHoldingGemeinsameHaftung` zwingend `.nein`!
    2. **Klimaschutz-Übergangsplan-Asymmetrie bei einem in BEIDEN Omnibus-I-Richtlinien erfassten
       Großunternehmen (`6 000` Besch. / `2 Mrd. EUR`):** CSRD `.ja` **und** CSDDD `.ja`, zugleich
       CSRD-Übergangsplan-Offenlegung `.ja` vs. CSDDD-Art.-22-Umsetzungspflicht `.nein`!
    3. **Beteiligungsgesellschafts-Asymmetrie & Art.-16-Abs.-2-Schnittstelle bei einer in BEIDEN
       Richtlinien erfassten obersten EU-Finanzholding (`6 000` Konzern-Besch. / `2 Mrd. EUR` Konzern-Umsatz):**
       (a) Bei erteilter CSDDD-Befreiung greifen beide Holdingbefreiungen, jedoch nur in der CSDDD
           mit zwingender gemeinsamer Haftung (`.ja`);
       (b) Übt dieselbe CSDDD-pflichtige EU-Holding ohne CSDDD-Art.-2-Abs.-3-Befreiung das
           CSRD-Holdingwahlrecht nach Art. 29a Abs. 7a aus (`csrdKonzernPflicht = .nein`,
           `csrdEinzelPflicht = .nein`, `csrdDrittlandPflichtArt40a = .nein`), greift die
           Wortlaut-Ausnahme des **Art. 16 Abs. 2 CSDDD** nicht (`.nein`), da Art. 16 Abs. 2 nur
           Art. 19a, 29a, 40a sowie Art. 19a Abs. 9 und Art. 29a Abs. 8 nennt!
    4. **CSDDD-pflichtiges Drittlandsunternehmen × Art. 40a CSRD (`gruendungsOrt = .drittland _`):**
       (a) Mit qualifizierter EU-Zweigniederlassung (`> 450 Mio. EUR` EU-Umsatz über 2 Jahre,
           Zweigniederlassung `> 200 Mio. EUR`, ohne Art.-40a-Holdingbefreiung) greift sowohl
           `csrdDrittlandPflichtArt40a = .ja` als auch `csdddArt16Abs2AusnahmeWortlautGedeckt = .ja`;
       (b) Fehlen die Art.-40a-Angaben (`csrdDrittlandArt40aFall := none`) ohne Einzel- oder
           Konzernpflicht und ohne Abs.-9/Abs.-8-Befreiung, bleiben beide ehrlich `.offen`!
    5. **Nach Art. 2 Abs. 1 Buchst. c CSDDD erfasste EU-Tochter eines Drittlandsunternehmens
       (`300 Mio. EUR` Umsatz, `80 Mio. EUR` Franchisegebühren, `gruendungsOrt = .mitgliedstaat .DE`):**
       (a) Qualifizierte EU-Tochter (`tochterNettoumsatzVorjahrEur = 300 Mio. EUR`, Drittlandsmutter
           `500 Mio. EUR` EU-Umsatz in zwei Jahren): eigene Art.-40a-Pflicht `.ja` und
           `csdddArt16Abs2AusnahmeWortlautGedeckt = .ja`;
       (b) Nicht qualifizierte EU-Tochter (`100 Mio. EUR`), selbst neben qualifizierter
           EU-Zweigniederlassung (`250 Mio. EUR`): eigene Art.-40a-Pflicht `.nein` und
           `csdddArt16Abs2AusnahmeWortlautGedeckt = .nein`;
       (c) Offener Drittlandstochter-Status (`none`, `csrdDrittlandArt40aFall = none`): beide
           ehrlich `.offen`. -/
theorem bruecke1_csrd_vs_csddd_omnibusI_asymmetrien :
    -- Fall 1: Zwischenkorridor (CSRD ja, CSDDD nein → Holdingbefreiung & gemeinsame Haftung zwingend nein!)
    (let zwischenKorridor : CsrdCsdddFall :=
       { csrdEinzelFall :=
           { rechtsform := some .anhangIOderII,
             crdArt2Abs5NationalBefreit := some false,
             jahrVorher := ⟨some 500_000_000, some 900_000_000, some 2_500⟩,
             jahrAktuell := ⟨some 500_000_000, some 900_000_000, some 2_500⟩ },
         csrdKonzernFall :=
           { rechtsformMutter := some .anhangIOderII,
             crdArt2Abs5NationalBefreit := some false,
             istMutterunternehmen := some false },
         istEuTochterEinesDrittlandsunternehmens := some false,
         csdddGeltungFall :=
           { rechtsform := some .euAnhangIoderII,
             gruendungsOrt := .mitgliedstaat .DE,
             warBereitsErfasst := false,
             vorvorJahr :=
               { einzelBeschaeftigte := some 2_500,
                 einzelNettoumsatzEur := some 900_000_000,
                 istObersteMuttergesellschaft := false,
                 franchiseBedingungenErfuellt := some false },
             vorJahr :=
               { einzelBeschaeftigte := some 2_500,
                 einzelNettoumsatzEur := some 900_000_000,
                 istObersteMuttergesellschaft := false,
                 franchiseBedingungenErfuellt := some false } },
         csdddHoldingFall :=
           { istObersteMutterImAnwendungsbereich := .ja,
             haupttaetigkeitAnteileHalten := some true,
             keineOperativeOderFinanzielleBeteiligung := some true,
             euTochterBenannt := some true,
             mittelUndBefugnisseErteilt := some true,
             aufsichtsbehoerdeHatBefreit := some true } }
     let r1 := brueckeCsrdCsddd zwischenKorridor
     r1.csrdEinzelPflicht = .ja ∧
     r1.csdddGeltung = .nein ∧
     r1.csdddHoldingBefreiungArt2Abs3 = .nein ∧
     r1.csdddHoldingGemeinsameHaftung = .nein) ∧
    -- Fall 2: Doppelt erfasstes Großunternehmen (6 000 Besch. / 2 Mrd. EUR) — Klimaplan-Asymmetrie
    (let doppeltErfasst : CsrdCsdddFall :=
       { csrdEinzelFall :=
           { rechtsform := some .anhangIOderII,
             crdArt2Abs5NationalBefreit := some false,
             jahrVorher := ⟨some 1_000_000_000, some 2_000_000_000, some 6_000⟩,
             jahrAktuell := ⟨some 1_000_000_000, some 2_000_000_000, some 6_000⟩ },
         csrdKonzernFall :=
           { rechtsformMutter := some .anhangIOderII,
             crdArt2Abs5NationalBefreit := some false,
             istMutterunternehmen := some false },
         istEuTochterEinesDrittlandsunternehmens := some false,
         csdddGeltungFall :=
           { rechtsform := some .euAnhangIoderII,
             gruendungsOrt := .mitgliedstaat .DE,
             warBereitsErfasst := false,
             vorvorJahr :=
               { einzelBeschaeftigte := some 6_000,
                 einzelNettoumsatzEur := some 2_000_000_000,
                 istObersteMuttergesellschaft := false,
                 franchiseBedingungenErfuellt := some false },
             vorJahr :=
               { einzelBeschaeftigte := some 6_000,
                 einzelNettoumsatzEur := some 2_000_000_000,
                 istObersteMuttergesellschaft := false,
                 franchiseBedingungenErfuellt := some false } },
         csdddHoldingFall :=
           { istObersteMutterImAnwendungsbereich := .nein,
             haupttaetigkeitAnteileHalten := some false,
             keineOperativeOderFinanzielleBeteiligung := some false,
             euTochterBenannt := some false,
             mittelUndBefugnisseErteilt := some false,
             aufsichtsbehoerdeHatBefreit := some false } }
     let r2 := brueckeCsrdCsddd doppeltErfasst
     r2.csrdEinzelPflicht = .ja ∧
     r2.csdddGeltung = .ja ∧
     r2.csrdUebergangsplanOffenlegungArt19a = .ja ∧
     r2.csdddKlimaplanUmsetzungArt22 = .nein) ∧
    -- Fall 3: Doppelt erfasste oberste Finanzholding (6 000 Konzern-Besch. / 2 Mrd. EUR Konzern-Umsatz,
    -- eigene Holding-Einzelkennzahlen 20 Besch. / 5 Mio. EUR) — Holding-Asymmetrie & Art. 16 Abs. 2 CSDDD
    (let obersteHolding : CsrdCsdddFall :=
       { csrdEinzelFall :=
           { rechtsform := some .anhangIOderII,
             crdArt2Abs5NationalBefreit := some false,
             jahrVorher := ⟨some 500_000_000, some 5_000_000, some 20⟩,
             jahrAktuell := ⟨some 500_000_000, some 5_000_000, some 20⟩ },
         csrdKonzernFall :=
           { rechtsformMutter := some .anhangIOderII,
             crdArt2Abs5NationalBefreit := some false,
             istMutterunternehmen := some true,
             gruppeVorher := ⟨some 1_000_000_000, some 2_000_000_000, some 6_000⟩,
             gruppeAktuell := ⟨some 1_000_000_000, some 2_000_000_000, some 6_000⟩,
             istBeteiligungsgesellschaftArt2Nr15 := some true,
             tochterGeschaeftsmodelleUnabhaengig := some true,
             waehltHoldingBefreiungArt29aAbs7a := some true },
         istEuTochterEinesDrittlandsunternehmens := some false,
         csdddGeltungFall :=
           { rechtsform := some .euAnhangIoderII,
             gruendungsOrt := .mitgliedstaat .DE,
             warBereitsErfasst := false,
             vorvorJahr :=
               { einzelBeschaeftigte := some 20,
                 einzelNettoumsatzEur := some 5_000_000,
                 istObersteMuttergesellschaft := true,
                 gruppeBeschaeftigte := some 6_000,
                 gruppeNettoumsatzEur := some 2_000_000_000,
                 franchiseBedingungenErfuellt := some false },
             vorJahr :=
               { einzelBeschaeftigte := some 20,
                 einzelNettoumsatzEur := some 5_000_000,
                 istObersteMuttergesellschaft := true,
                 gruppeBeschaeftigte := some 6_000,
                 gruppeNettoumsatzEur := some 2_000_000_000,
                 franchiseBedingungenErfuellt := some false } },
         csdddHoldingFall :=
           { istObersteMutterImAnwendungsbereich := .ja,
             haupttaetigkeitAnteileHalten := some true,
             keineOperativeOderFinanzielleBeteiligung := some true,
             euTochterBenannt := some true,
             mittelUndBefugnisseErteilt := some true,
             aufsichtsbehoerdeHatBefreit := some true } }
     let r3MitCsdddBefreiung := brueckeCsrdCsddd obersteHolding
     let r3OhneCsdddBefreiung :=
       brueckeCsrdCsddd
         { obersteHolding with
           csdddHoldingFall :=
             { obersteHolding.csdddHoldingFall with aufsichtsbehoerdeHatBefreit := some false } }
     -- (a) Gemeinsamer Holdingvergleich im CSDDD-Anwendungsbereich
     r3MitCsdddBefreiung.csrdEinzelPflicht = .nein ∧
     r3MitCsdddBefreiung.csrdKonzernPflicht = .nein ∧
     r3MitCsdddBefreiung.csrdDrittlandPflichtArt40a = .nein ∧
     r3MitCsdddBefreiung.csdddGeltung = .ja ∧
     r3MitCsdddBefreiung.csrdHoldingBefreiungArt29aAbs7a = .ja ∧
     r3MitCsdddBefreiung.csdddHoldingBefreiungArt2Abs3 = .ja ∧
     r3MitCsdddBefreiung.csdddHoldingGemeinsameHaftung = .ja ∧
     -- (b) Schnittstelle Art. 16 Abs. 2 CSDDD × Art. 29a Abs. 7a CSRD: ohne CSDDD-Art.-2-Abs.-3-Befreiung
     -- greift die Wortlaut-Ausnahme des Art. 16 Abs. 2 CSDDD bei Art.-29a-Abs.-7a-Opt-out nicht!
     r3OhneCsdddBefreiung.csdddGeltung = .ja ∧
     r3OhneCsdddBefreiung.csdddHoldingBefreiungArt2Abs3 = .nein ∧
     r3OhneCsdddBefreiung.csrdHoldingBefreiungArt29aAbs7a = .ja ∧
     r3OhneCsdddBefreiung.csrdDrittlandPflichtArt40a = .nein ∧
     r3OhneCsdddBefreiung.csdddArt16Abs2AusnahmeWortlautGedeckt = .nein) ∧
    -- Fall 4: CSDDD-pflichtiges Drittlandsunternehmen × Art. 40a CSRD (EU-Zweigniederlassung > 200 Mio. EUR)
    (let drittlandBasis : CsrdCsdddFall :=
       { csrdEinzelFall :=
           { rechtsform := some .sonstigeNichtErfasst,
             crdArt2Abs5NationalBefreit := some false },
         csrdKonzernFall :=
           { rechtsformMutter := some .sonstigeNichtErfasst,
             crdArt2Abs5NationalBefreit := some false,
             istMutterunternehmen := some false },
         csrdDrittlandArt40aFall :=
           some
             { rechtsformVergleichbarAnhangI := some true,
               euNettoumsatzVorvorjahrEur := some 2_000_000_000,
               euNettoumsatzVorjahrEur := some 2_000_000_000,
               hatEuTochter := some false,
               hatEuZweigstelle := some true,
               zweigstelleKonzernVoraussetzungArt40aUabs3Erfuellt := some true,
               zweigstelleNettoumsatzVorjahrEur := some 250_000_000,
               istDrittlandBeteiligungsgesellschaft := some false },
         csrdArt40aStichtag := 20300101,
         csdddGeltungFall :=
           { rechtsform := some .drittlandVergleichbar,
             gruendungsOrt := .drittland "US",
             warBereitsErfasst := false,
             vorvorJahr :=
               { einzelNettoumsatzEur := some 2_000_000_000,
                 istObersteMuttergesellschaft := false,
                 franchiseBedingungenErfuellt := some false },
             vorJahr :=
               { einzelNettoumsatzEur := some 2_000_000_000,
                 istObersteMuttergesellschaft := false,
                 franchiseBedingungenErfuellt := some false } },
         csdddHoldingFall :=
           { istObersteMutterImAnwendungsbereich := .nein,
             haupttaetigkeitAnteileHalten := some false,
             keineOperativeOderFinanzielleBeteiligung := some false,
             euTochterBenannt := some false,
             mittelUndBefugnisseErteilt := some false,
             aufsichtsbehoerdeHatBefreit := some false } }
     let r4MitArt40a := brueckeCsrdCsddd drittlandBasis
     let r4OhneArt40aDaten :=
       brueckeCsrdCsddd { drittlandBasis with csrdDrittlandArt40aFall := none }
     let r4Vor2028OhneDaten :=
       brueckeCsrdCsddd { drittlandBasis with csrdArt40aStichtag := 20270101, csrdDrittlandArt40aFall := none }
     -- (a) Qualifizierte EU-Zweigniederlassung nach Art. 40a deckt Art. 16 Abs. 2 CSDDD ab
     r4MitArt40a.csdddGeltung = .ja ∧
     r4MitArt40a.csrdEinzelPflicht = .nein ∧
     r4MitArt40a.csrdKonzernPflicht = .nein ∧
     r4MitArt40a.csrdDrittlandPflichtArt40a = .ja ∧
     r4MitArt40a.csdddArt16Abs2AusnahmeWortlautGedeckt = .ja ∧
     -- (b) Ohne Art.-40a-Sachverhaltsdaten bleibt Art. 16 Abs. 2 CSDDD für Drittland ab 2028 ehrlich `.offen`
     r4OhneArt40aDaten.csdddGeltung = .ja ∧
     r4OhneArt40aDaten.csrdEinzelPflicht = .nein ∧
     r4OhneArt40aDaten.csrdKonzernPflicht = .nein ∧
     r4OhneArt40aDaten.csrdDrittlandPflichtArt40a = .offen ∧
     r4OhneArt40aDaten.csdddArt16Abs2AusnahmeWortlautGedeckt = .offen ∧
     -- (c) Vor Anwendungsbeginn Art. 40a (1. 1. 2028) greift bestimmt `.nein`, auch bei `none`
     r4Vor2028OhneDaten.csrdDrittlandPflichtArt40a = .nein ∧
     r4Vor2028OhneDaten.csdddArt16Abs2AusnahmeWortlautGedeckt = .nein) ∧
    -- Fall 5: Nach Art. 2 Abs. 1 Buchst. c CSDDD erfasste EU-Tochter (300 Mio. EUR Umsatz, 80 Mio. EUR
    -- Franchisegebühren) eines Drittlandsunternehmens (> 450 Mio. EUR EU-Umsatz in zwei Jahren)
    (let euTochterBasis : CsrdCsdddFall :=
       { csrdEinzelFall :=
           { rechtsform := some .anhangIOderII,
             crdArt2Abs5NationalBefreit := some false,
             jahrVorher := ⟨some 200_000_000, some 300_000_000, some 500⟩,
             jahrAktuell := ⟨some 200_000_000, some 300_000_000, some 500⟩ },
         csrdKonzernFall :=
           { rechtsformMutter := some .anhangIOderII,
             crdArt2Abs5NationalBefreit := some false,
             istMutterunternehmen := some false },
         istEuTochterEinesDrittlandsunternehmens := some true,
         csrdDrittlandArt40aFall :=
           some
             { rechtsformVergleichbarAnhangI := some true,
               euNettoumsatzVorvorjahrEur := some 500_000_000,
               euNettoumsatzVorjahrEur := some 500_000_000,
               hatEuTochter := some true,
               tochterNettoumsatzVorjahrEur := some 300_000_000,
               hatEuZweigstelle := some false,
               istDrittlandBeteiligungsgesellschaft := some false },
         csrdArt40aStichtag := 20300101,
         csdddGeltungFall :=
           { rechtsform := some .euAnhangIoderII,
             gruendungsOrt := .mitgliedstaat .DE,
             warBereitsErfasst := false,
             vorvorJahr :=
               { einzelBeschaeftigte := some 500,
                 einzelNettoumsatzEur := some 300_000_000,
                 istObersteMuttergesellschaft := false,
                 franchiseBedingungenErfuellt := some true,
                 lizenzgebuehrenEuEur := some 80_000_000 },
             vorJahr :=
               { einzelBeschaeftigte := some 500,
                 einzelNettoumsatzEur := some 300_000_000,
                 istObersteMuttergesellschaft := false,
                 franchiseBedingungenErfuellt := some true,
                 lizenzgebuehrenEuEur := some 80_000_000 } },
         csdddHoldingFall :=
           { istObersteMutterImAnwendungsbereich := .nein,
             haupttaetigkeitAnteileHalten := some false,
             keineOperativeOderFinanzielleBeteiligung := some false,
             euTochterBenannt := some false,
             mittelUndBefugnisseErteilt := some false,
             aufsichtsbehoerdeHatBefreit := some false } }
     let r5Qualifiziert := brueckeCsrdCsddd euTochterBasis
     let r5NichtQualifiziertMitZweigstelle :=
       brueckeCsrdCsddd
         { euTochterBasis with
           csrdDrittlandArt40aFall :=
             some
               { rechtsformVergleichbarAnhangI := some true,
                 euNettoumsatzVorvorjahrEur := some 500_000_000,
                 euNettoumsatzVorjahrEur := some 500_000_000,
                 hatEuTochter := some true,
                 tochterNettoumsatzVorjahrEur := some 100_000_000,
                 hatEuZweigstelle := some true,
                 zweigstelleKonzernVoraussetzungArt40aUabs3Erfuellt := some true,
                 zweigstelleNettoumsatzVorjahrEur := some 250_000_000,
                 istDrittlandBeteiligungsgesellschaft := some false } }
     let r5OffenerStatus :=
       brueckeCsrdCsddd
         { euTochterBasis with
           istEuTochterEinesDrittlandsunternehmens := none,
           csrdDrittlandArt40aFall := none }
     let r5Vor2028OhneDaten :=
       brueckeCsrdCsddd
         { euTochterBasis with
           csrdArt40aStichtag := 20270101,
           istEuTochterEinesDrittlandsunternehmens := none,
           csrdDrittlandArt40aFall := none }
     -- (a) Qualifizierte EU-Tochter (300 Mio. EUR > 200 Mio. EUR): Art. 40a & Art. 16 Abs. 2 `.ja`
     r5Qualifiziert.csdddGeltung = .ja ∧
     r5Qualifiziert.csrdEinzelPflicht = .nein ∧
     r5Qualifiziert.csrdKonzernPflicht = .nein ∧
     r5Qualifiziert.csrdDrittlandPflichtArt40a = .ja ∧
     r5Qualifiziert.csdddArt16Abs2AusnahmeWortlautGedeckt = .ja ∧
     -- (b) Nicht qualifizierte EU-Tochter (100 Mio. EUR), auch bei qualifizierter EU-Zweigniederlassung (250 Mio. EUR)
     r5NichtQualifiziertMitZweigstelle.csdddGeltung = .ja ∧
     r5NichtQualifiziertMitZweigstelle.csrdDrittlandPflichtArt40a = .nein ∧
     r5NichtQualifiziertMitZweigstelle.csdddArt16Abs2AusnahmeWortlautGedeckt = .nein ∧
     -- (c) Offener Drittlandstochter-Status ab 2028 bleibt ehrlich `.offen`
     r5OffenerStatus.csdddGeltung = .ja ∧
     r5OffenerStatus.csrdDrittlandPflichtArt40a = .offen ∧
     r5OffenerStatus.csdddArt16Abs2AusnahmeWortlautGedeckt = .offen ∧
     -- (d) Vor Anwendungsbeginn Art. 40a (1. 1. 2028) greift bestimmt `.nein`, auch bei `none`
     r5Vor2028OhneDaten.csrdDrittlandPflichtArt40a = .nein ∧
     r5Vor2028OhneDaten.csdddArt16Abs2AusnahmeWortlautGedeckt = .nein) := by
  decide

/-- **Brücke 2 (Beweis, `SR-12`):** Ein Unternehmen mit `600` Beschäftigten und `200 Mio. EUR`
    Nettoumsatz ist durch Omnibus I aus der CSRD entlastet (`.nein` in beiden Bezugsjahr-Lesarten),
    bleibt aber — bei vorliegender sektoraler Tätigkeit/Produkt/Zeitpunkt — der
    CRMA-Risikobewertung (`Art. 24`, `.ja`), den Batterie-Sorgfaltspflichten (`Art. 48`, `.ja`)
    und dem EUDR-Marktverbot (`Art. 3`, ohne Erklärung `.nein`) unterworfen; zudem zeigt der
    streitige `950 → 1 100`-Fall die offengelegte Abhängigkeit von `LesartBezugsjahrOmnibusI`. -/
theorem bruecke2_entlastet_von_csrd_aber_sektorpflichtig :
    let fall : SektorSorgfaltCsrdFall :=
      { csrdEinzelFall :=
          { rechtsform := some .anhangIOderII,
            crdArt2Abs5NationalBefreit := some false,
            jahrVorher := ⟨some 120_000_000, some 200_000_000, some 600⟩,
            jahrAktuell := ⟨some 120_000_000, some 200_000_000, some 600⟩ },
        crmaFall :=
          { datum := 20270901,
            taetigInMitgliedstaat := some true,
            beschaeftigteVorjahr := some 600,
            weltweiterNettoumsatzVorjahrEur := some 200_000_000,
            verwendetStrategischeRohstoffe := some true,
            inArt24Sektorenliste := some true,
            vomMitgliedstaatErmittelt := some true },
        batterienFall :=
          { datum := 20270901,
            bringtInVerkehrOderNimmtInBetrieb := true,
            nettoumsatzVorletztesJahrEur := 200_000_000,
            teilEinerUnternehmensgruppe := false },
        eudrFall :=
          { entwaldungsfreiheit :=
              { rohstoff := .kautschuk,
                flaecheEntwaldetNachStichtag := some false,
                waldschaedigungNachStichtag := none },
            rechtskonformErzeugerland := some true,
            gueltigeFlegtGenehmigung := false,
            erklaerungVorhanden := some false },
        wertschoepfungsketteAlsZulieferer :=
          { inWertschoepfungskette := some true,
            beschaeftigteVorjahr := some 600,
            ueberFreiwilligeStandardsArt29caHinaus := some true } }
    let resEnFr := brueckeSektorSorgfaltCsrd .laufendesGeschaeftsjahrEnFr fall
    let resDe := brueckeSektorSorgfaltCsrd .vorangegangenesGeschaeftsjahrDe fall
    let grenzfallWachstum : SektorSorgfaltCsrdFall :=
      { fall with
        csrdEinzelFall :=
          { rechtsform := some .anhangIOderII,
            crdArt2Abs5NationalBefreit := some false,
            jahrVorher := ⟨some 300_000_000, some 500_000_000, some 950⟩,
            jahrAktuell := ⟨some 300_000_000, some 500_000_000, some 1_100⟩ } }
    resEnFr.csrdOmnibusIPflicht = .nein ∧
    resDe.csrdOmnibusIPflicht = .nein ∧
    resEnFr.crmaArt24Pflicht = .ja ∧
    resEnFr.batterienArt48Pflicht = .ja ∧
    resEnFr.eudrArt3Zulaessig = .nein ∧
    resEnFr.csrdWertschoepfungskettenSchutz = .ja ∧
    resEnFr.schutzGegenSorgfaltspflichtErsuchen = .nein ∧
    -- SR-12: Streitiger Art.-19a-Fall `950 → 1 100` hängt explizit von der gewählten Lesart ab!
    (brueckeSektorSorgfaltCsrd .laufendesGeschaeftsjahrEnFr grenzfallWachstum).csrdOmnibusIPflicht = .ja ∧
    (brueckeSektorSorgfaltCsrd .vorangegangenesGeschaeftsjahrDe grenzfallWachstum).csrdOmnibusIPflicht = .nein := by
  decide

/-- **Brücke 3 (Beweis, `SR-4`):** Stellt einen konkreten Emittenten- bzw. Prüfungsverstoß
    (Transparenz-RL Art. 4 Abs. 5 / Abschlussprüfer-RL 2006/43/EG) einem reinen Bilanz-RL-Verstoß
    gegenüber, trennt die interne Kanalpflicht des Rechtsträgers (Art. 8 Abs. 4: 0-Schwelle) vom
    konkreten Verstoß und wahrt den **Ex-ante-Schutz nach Art. 6 Abs. 1 Buchst. a** selbst bei
    ausgeschlossener nationaler Ausdehnung und begründetem Irrtum! -/
theorem bruecke3_hinweisgeber_pie_vs_nicht_pie_und_rollen :
    let schutzGutglaeubig : Hinweisgeber.SchutzLageArt6 :=
      { hinreichenderGrundWahrheit := some true,
        hinreichenderGrundAnwendungsbereich := some true,
        meldeweg := .internArt7,
        wegVoraussetzungenErfuellt := .ja }
    let kanalAnhangIBKlein : Hinweisgeber.InternerKanalLageArt8 :=
      { traeger := .privaterSektor,
        arbeitnehmer := 20,
        faelltUnterAnhangTeilIBOderTeilII := true,
        msRisikopflichtArt8Abs7 := some false }
    let kanalNichtAnhangKlein : Hinweisgeber.InternerKanalLageArt8 :=
      { traeger := .privaterSektor,
        arbeitnehmer := 20,
        faelltUnterAnhangTeilIBOderTeilII := false,
        msRisikopflichtArt8Abs7 := some false }
    let emittentenVerstoss := brueckeHinweisgeberCsrd
      { gemeldeterVerstoss := .emittentenVerstossTransparenzRLArt4Abs5,
        kanalLageArt8 := kanalAnhangIBKlein,
        personKat := .arbeitnehmerArt45AEUV,
        imBeruflichenKontext := some true,
        schutzLageArt6 := schutzGutglaeubig }
    let reinerBilanzRLVerstossIrrtum := brueckeHinweisgeberCsrd
      { gemeldeterVerstoss := .reinerBilanzRL2013_34Verstoss,
        nationaleAusdehnungArt2Abs2AufBilanzRL := some false,
        kanalLageArt8 := kanalNichtAnhangKlein,
        personKat := .arbeitnehmerArt45AEUV,
        imBeruflichenKontext := some true,
        schutzLageArt6 := schutzGutglaeubig }
    let reinerBilanzRLOffen := brueckeHinweisgeberCsrd
      { gemeldeterVerstoss := .reinerBilanzRL2013_34Verstoss,
        nationaleAusdehnungArt2Abs2AufBilanzRL := none,
        kanalLageArt8 := kanalNichtAnhangKlein,
        personKat := .arbeitnehmerArt45AEUV,
        imBeruflichenKontext := some true,
        schutzLageArt6 := schutzGutglaeubig }
    let prueferVerstossMittler := brueckeHinweisgeberCsrd
      { gemeldeterVerstoss := .abschlusspruefungVerstossRL2006_43OderVO537_2014,
        kanalLageArt8 := kanalAnhangIBKlein,
        personKat := .mittler,
        imBeruflichenKontext := some true,
        schutzLageArt6 := schutzGutglaeubig }
    -- (a) Konkreter Emittentenverstoß nach Art. 4 Abs. 5 Transparenz-RL: objektiv `.ja`, Kanalpflicht `.ja` (0-Schwelle), Ex-ante-Schutz `.ja`
    emittentenVerstoss.objektiverVerstossErfasstArt2 = .ja ∧
    emittentenVerstoss.nullSchwelleArt8Abs4FuerRechtstraeger = true ∧
    emittentenVerstoss.pflichtInternerKanalRechtstraegerArt8 = .ja ∧
    emittentenVerstoss.hinweisgeberSchutzExAnteArt4UndArt6 = .ja ∧
    emittentenVerstoss.istPrimaererHinweisgeberArt4Abs1Bis3 = true ∧
    emittentenVerstoss.istMittelbarGeschuetztArt4Abs4 = false ∧
    -- (b) Reiner Bilanz-RL-Verstoß ohne nationale Ausdehnung: objektiv `.nein`, Kanalpflicht (20 AN) `.nein`,
    -- ABER begründeter Ex-ante-Irrtum nach Art. 6 Abs. 1 Buchst. a bleibt geschützt (`.ja`)!
    reinerBilanzRLVerstossIrrtum.objektiverVerstossErfasstArt2 = .nein ∧
    reinerBilanzRLVerstossIrrtum.nullSchwelleArt8Abs4FuerRechtstraeger = false ∧
    reinerBilanzRLVerstossIrrtum.pflichtInternerKanalRechtstraegerArt8 = .nein ∧
    reinerBilanzRLVerstossIrrtum.exAnteSchutzArt6Abs1 = .ja ∧
    reinerBilanzRLVerstossIrrtum.hinweisgeberSchutzExAnteArt4UndArt6 = .ja ∧
    -- (c) Reiner Bilanz-RL-Verstoß bei unbekannter nationaler Ausdehnung: objektiv `.offen`
    reinerBilanzRLOffen.objektiverVerstossErfasstArt2 = .offen ∧
    -- (d) Abschlussprüfungsverstoß + Rollentrennung Mittler (Art. 4 Abs. 4)
    prueferVerstossMittler.objektiverVerstossErfasstArt2 = .ja ∧
    prueferVerstossMittler.hinweisgeberSchutzExAnteArt4UndArt6 = .ja ∧
    prueferVerstossMittler.istPrimaererHinweisgeberArt4Abs1Bis3 = false ∧
    prueferVerstossMittler.istMittelbarGeschuetztArt4Abs4 = true := by
  decide

/-- **Brücke 4 (Beweis, `SR-12`):** Für die modellierte **CSRD-spezifische Ausnahme nach
    Art. 17 Abs. 3 Buchst. b DSGVO** gilt: Solange die CSRD-Offenlegungspflicht die
    Datenverarbeitung erfordert, sperrt Art. 17 Abs. 3 Buchst. b den Löschungsanspruch (`.nein`);
    greift die CSRD-Pflicht hingegen nicht (z. B. Privatsphäre-Auslassung Art. 19a Abs. 3 Buchst. d),
    entsteht **kein** automatischer Löschungsanspruch, solange der eigenständige Zweckwegfall
    (`Art. 17 Abs. 1a`) offen (`none` → `.offen`) oder verneint (`some false` → `.nein`) ist! -/
theorem bruecke4_dsgvo_art17_eigenstaendigkeit :
    (brueckeDsgvoCsrd
      { csrdRechtlichePflichtAktiv := .ja,
        verarbeitungFuerCsrdPflichtErforderlich := some true,
        datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a := some true,
        privatsphaereAuslassungArt19aAbs3dAktiv := some false }).loeschungsAnspruchArt17DSGVO = .nein ∧
    (brueckeDsgvoCsrd
      { csrdRechtlichePflichtAktiv := .ja,
        verarbeitungFuerCsrdPflichtErforderlich := some true,
        datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a := none,
        privatsphaereAuslassungArt19aAbs3dAktiv := some true }).loeschungsAnspruchArt17DSGVO = .offen ∧
    (brueckeDsgvoCsrd
      { csrdRechtlichePflichtAktiv := .ja,
        verarbeitungFuerCsrdPflichtErforderlich := some true,
        datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a := some false,
        privatsphaereAuslassungArt19aAbs3dAktiv := some true }).loeschungsAnspruchArt17DSGVO = .nein ∧
    (brueckeDsgvoCsrd
      { csrdRechtlichePflichtAktiv := .ja,
        verarbeitungFuerCsrdPflichtErforderlich := some true,
        datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a := some true,
        privatsphaereAuslassungArt19aAbs3dAktiv := some true }).loeschungsAnspruchArt17DSGVO = .ja := by
  decide

/-- **Brücke 5 (Beweis, `SR-12`):** Zwei sauber getrennte Varianten bei einem echten
    Geschäftsgeheimnis (Art. 2 Nr. 1 RL (EU) 2016/943):
    * **Variante A (Omnibus I, Auslassungsrecht genutzt):** Das Unternehmen darf das Geheimnis nach
      Art. 19a Abs. 3 Buchst. b auslassen (`.ja`) und nutzt diese Befugnis (keine zwingende
      Offenlegung: `zwingendeCsrdOffenlegungPflichtig = some false`).
    * **Variante B (Zwingende CSRD-Offenlegung — etwa unter Erstfassung 2022 ohne Buchst.-b-Recht
      oder bei Nichtinanspruchnahme der Auslassung):** Gesetzlich zwingende CSRD-Offenlegungen
      bleiben von RL (EU) 2016/943 unberührt (`Art. 1 Abs. 2 Buchst. b` = `false`, `Art. 3 Abs. 2` = `.ja`)
      und Art. 5 Buchst. d schützt unionsrechtlich anerkannte legitime Interessen (`.ja`). -/
theorem bruecke5_geschaeftsgeheimnis_csrd_auslassung_und_vorrang :
    let geheimnisKriterien : Geschaeftsgeheimnisse.GeschaeftsgeheimnisKriterien :=
      { geheim := some true,
        kommerziellerWertWeilGeheim := some true,
        angemesseneGeheimhaltungsmassnahmen := some true,
        rechtmaessigeKontrolle := some true,
        nurBelanglosOderNormaleBerufserfahrung := some false }
    let art5LegitimesInteresse : Geschaeftsgeheimnisse.AusnahmePruefungArt5 :=
      { meinungsUndMedienfreiheit := some false,
        whistleblowingFehlverhaltenOderIllegal := some false,
        whistleblowingAbsichtOeffentlichesInteresse := some false,
        arbeitnehmerAnVertreterRechtmaessig := some false,
        arbeitnehmerOffenlegungErforderlich := some false,
        anerkanntesLegitimesInteresse := some true }
    -- Variante A: Omnibus I, Auslassungsrecht zulässig und in Anspruch genommen (keine zwingende Offenlegung)
    let resAuslassungGewaehlt := brueckeGeschaeftsgeheimnisCsrd
      { csrdFassung := .omnibusI2026,
        kriterienArt2Nr1 := geheimnisKriterien,
        gebrauchOffengelegt := some true,
        erneuteUeberpruefungJederStichtag := some true,
        zwingendeCsrdOffenlegungPflichtig := some false,
        ausnahmeArt5 := art5LegitimesInteresse }
    -- Variante B: Zwingende gesetzliche CSRD-Offenlegung (z. B. Erstfassung 2022 ohne Buchst.-b-Auslassung)
    let resZwingendeOffenlegung := brueckeGeschaeftsgeheimnisCsrd
      { csrdFassung := .erstfassung2022,
        kriterienArt2Nr1 := geheimnisKriterien,
        gebrauchOffengelegt := some false,
        erneuteUeberpruefungJederStichtag := some false,
        zwingendeCsrdOffenlegungPflichtig := some true,
        ausnahmeArt5 := art5LegitimesInteresse }
    resAuslassungGewaehlt.istGeschaeftsgeheimnisArt2Nr1 = .ja ∧
    resAuslassungGewaehlt.csrdAuslassungZulaessigArt19aAbs3b = .ja ∧
    resAuslassungGewaehlt.offenlegungRechtmaessigArt3Abs2 = .nein ∧
    resZwingendeOffenlegung.istGeschaeftsgeheimnisArt2Nr1 = .ja ∧
    resZwingendeOffenlegung.csrdAuslassungZulaessigArt19aAbs3b = .nein ∧
    resZwingendeOffenlegung.rl2016_943BeruehrtGesetzlicheOffenlegung = false ∧
    resZwingendeOffenlegung.offenlegungRechtmaessigArt3Abs2 = .ja ∧
    resZwingendeOffenlegung.antragAbzulehnenArt5 = .ja := by
  decide

end EuLawLean.CSRD
