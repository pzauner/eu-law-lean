import EuLawLean.CSRD.GeltungSchwellenUndOmnibusStaffelung
import EuLawLean.CSRD.BerichtspflichtPruefungUndAusnahmen
import EuLawLean.CSDDD.GeltungSchwellenUndOmnibusUebergang
import EuLawLean.CSDDD.SorgfaltspflichtenHaftungUndAufsicht
import EuLawLean.CRMA.RisikoUeberwachungKreislaufUndMagnete
import EuLawLean.Batterien.SorgfaltspflichtenUndAltbatterien
import EuLawLean.EUDR.GeltungVerbotUndSorgfaltspflicht
import EuLawLean.Hinweisgeber.GeltungUndAnwendungsbereich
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
     Live-Prüfung der strukturellen Schutzasymmetrie zwischen **kapitalmarktorientierten PIEs /
     Abschlussprüfern** (Transparenz-RL `2004/109/EG` in Anhang Teil I.B Ziff. xii, Abschlussprüfer-VO
     `537/2014` in Teil I.B Ziff. vii, Abschlussprüfer-RL `2006/43/EG` in Teil II.A.1 Ziff. iii →
     unmittelbare unionsrechtliche Erfassung samt 0-Beschäftigten-Schwelle nach Art. 8 Abs. 4) und
     **nicht-kapitalmarktorientierten großen CSRD-Unternehmen** (RL 2013/34/EU fehlt im Anhang der
     RL (EU) 2019/1937 → ohne nationale Ausdehnung nach Art. 2 Abs. 2 kein direkter Schutz über
     RL 2013/34/EU allein), unter strenger Wahrung des Ex-ante-Primärschutzes (Art. 6 Abs. 1
     Buchst. a + ErwG 32) und der Rollentrennung (Art. 4 Abs. 1–3 vs. Art. 4 Abs. 4).
  4. **CSRD × DSGVO (`EuLawLean.DSGVO.*`, `02016R0679-20160504`):**
     Live-Aufruf von `DSGVO.art17LoeschungAnspruch` im Spannungsfeld zwischen gesetzlicher
     CSRD-Offenlegungs- und Aufbewahrungspflicht (Art. 6 Abs. 1 Buchst. c, Art. 17 Abs. 3 Buchst. b)
     und dem **eigenständigen** Zweckwegfall-Tatbestand nach Art. 17 Abs. 1 Buchst. a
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
    (`02024L1760-20260318`) nach Omnibus I (`32026L0470`). -/
structure CsrdCsdddFall where
  csrdFassung : FassungCSRD := .omnibusI2026
  csdddFassung : CSDDD.CsdddFassung := .omnibusI2026
  csrdLesartBezugsjahr : LesartBezugsjahrOmnibusI := .laufendesGeschaeftsjahrEnFr
  csrdEinzelFall : EinzelBerichtFallArt19a
  csrdKonzernFall : KonzernBerichtFallArt29a
  csdddGeltungFall : CSDDD.GeltungsFallArt2
  csdddHoldingFall : CSDDD.HoldingBefreiungFallArt2Abs3
deriving DecidableEq, Repr

/-- Ergebnis des Live-Abgleichs zwischen CSRD und CSDDD (Schwellen, Klimaplan, Holding). -/
structure CsrdCsdddAbgleich where
  csrdEinzelPflicht : Ergebnis
  csrdKonzernPflicht : Ergebnis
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
  /-- Holding-Befreiung nach Art. 2 Abs. 3 CSDDD (live aus `CSDDD`: erfordert EU-Tochterbenennung +
      Behördengenehmigung!). -/
  csdddHoldingBefreiungArt2Abs3 : Ergebnis
  /-- Zwingend fortbestehende gemeinsame Haftung der befreiten Holding nach Art. 2 Abs. 3 UAbs. 3 CSDDD. -/
  csdddHoldingGemeinsameHaftung : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 1 (Live-Aufruf `EuLawLean.CSDDD.*`):**
    Vergleicht Geltungsbereich, Übergangsplan-Regime und Holding-Befreiung zwischen CSRD und CSDDD
    unter realen Funktionsaufrufen beider Pakete. -/
def brueckeCsrdCsddd (fall : CsrdCsdddFall) : CsrdCsdddAbgleich :=
  let csrdEinzel := art19aBerichtspflichtigDemGrundeNach fall.csrdFassung fall.csrdLesartBezugsjahr fall.csrdEinzelFall
  let csrdKonzern := art29aBerichtspflichtigDemGrundeNach fall.csrdFassung fall.csrdKonzernFall
  let csdddGelt := CSDDD.faelltInGeltungsbereichArt2 fall.csdddFassung fall.csdddGeltungFall
  let csdddKlima := CSDDD.klimaplanPflichtArt22 fall.csdddFassung csdddGelt
  let csrdHold := holdingBefreiungGreiftArt29aAbs7a fall.csrdFassung fall.csrdKonzernFall
  let csdddHold := CSDDD.holdingBefreiungWirksamArt2Abs3 fall.csdddHoldingFall
  let csdddHaft := CSDDD.holdingGemeinsameHaftungBestehtFortArt2Abs3 fall.csdddHoldingFall
  { csrdEinzelPflicht := csrdEinzel
    csrdKonzernPflicht := csrdKonzern
    csdddGeltung := csdddGelt
    csrdUebergangsplanOffenlegungArt19a := ergebnisOder csrdEinzel csrdKonzern
    csdddKlimaplanUmsetzungArt22 := csdddKlima
    csrdHoldingBefreiungArt29aAbs7a := csrdHold
    csdddHoldingBefreiungArt2Abs3 := csdddHold
    csdddHoldingGemeinsameHaftung := csdddHaft }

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

/-- Ergebnis des sektoralen Cross-Act-Abgleichs. -/
structure SektorSorgfaltCsrdAbgleich where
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

/-- **Brücke 2 (Live-Aufrufe `EuLawLean.CRMA.*`, `EuLawLean.Batterien.*`, `EuLawLean.EUDR.*`):**
    Zeigt im Kernel, dass Omnibus-I-Entlastungen in der CSRD sektorale Lieferkettenpflichten
    (CRMA `> 500` / `> 150 Mio.`, Batterien `≥ 40 Mio.`, EUDR `0 t`) unberührt lassen und dass die
    CSRD-Wertschöpfungsketten-Obergrenze gemäß Art. 19a Abs. 3 UAbs. 5 Buchst. a nicht gegen
    unionsrechtliche Sorgfaltspflichten-Ersuchen sperrt. -/
def brueckeSektorSorgfaltCsrd (fall : SektorSorgfaltCsrdFall) : SektorSorgfaltCsrdAbgleich :=
  let csrd := art19aBerichtspflichtigDemGrundeNach .omnibusI2026 .laufendesGeschaeftsjahrEnFr fall.csrdEinzelFall
  let crma := CRMA.risikobewertungPflichtigArt24 fall.crmaFall
  let batt := Batterien.sorgfaltspflichtAktivArt48 fall.batterienFall
  let eudr := EUDR.inverkehrbringenZulaessigArt3 fall.eudrFall
  let schutzCsrd :=
    verweigerungsrechtWertschoepfungsketteArt19aAbs3 .omnibusI2026
      { fall.wertschoepfungsketteAlsZulieferer with zweck := .csrdBerichterstattung }
  let schutzSorgfalt :=
    verweigerungsrechtWertschoepfungsketteArt19aAbs3 .omnibusI2026
      { fall.wertschoepfungsketteAlsZulieferer with zweck := .unionsrechtlicheSorgfaltspflicht }
  { csrdOmnibusIPflicht := csrd
    crmaArt24Pflicht := crma
    batterienArt48Pflicht := batt
    eudrArt3Zulaessig := eudr
    csrdWertschoepfungskettenSchutz := schutzCsrd
    schutzGegenSorgfaltspflichtErsuchen := schutzSorgfalt }

/-! ## Brücke 3: CSRD × Hinweisgeber-RL (`EuLawLean.Hinweisgeber.*`) -/

/-- Sachliche Anknüpfung eines gemeldeten CSRD-Nachhaltigkeitsberichtsverstoßes im Rahmen der
    Hinweisgeber-RL (EU) 2019/1937 (Art. 2 Abs. 1–2 i. V. m. Anhang Teil I.B und Teil II.A.1). -/
inductive CsrdHinweisgeberAnknuepfung where
  /-- Kapitalmarktorientiertes PIE (Transparenz-RL 2004/109/EG in Anhang Teil I.B Ziff. xii;
      Abschlussprüfer-VO 537/2014 in Teil I.B Ziff. vii) oder Abschlussprüfer-RL 2006/43/EG
      (Anhang Teil II.A.1 Ziff. iii) → unmittelbar unionsrechtlich erfasst + 0-Schwelle (Art. 8 Abs. 4). -/
  | pieKapitalmarktOderAbschlusspruefungAnhangIBOderII
  /-- Nicht-PIE-CSRD-Unternehmen (rein unter RL 2013/34/EU Art. 19a/29a ohne gleichzeitigen
      Verstoß gegen einen sonstigen Anhang-I-Rechtsakt, z. B. Umweltrecht): RL 2013/34/EU steht
      **nicht** im Anhang der RL (EU) 2019/1937 → hängt von nationaler Ausdehnung nach Art. 2 Abs. 2 ab! -/
  | nichtPieReinBilanzRL2013_34
  /-- Zugleich Verstoß gegen einen materiellen Umweltrechtsakt in Anhang Teil I.E RL (EU) 2019/1937. -/
  | begleitenderUmweltrechtsVerstossAnhangIE
deriving DecidableEq, Repr

/-- Sachverhalt für die Live-Brücke CSRD × Hinweisgeber-RL (EU) 2019/1937. -/
structure HinweisgeberCsrdFall where
  anknuepfung : CsrdHinweisgeberAnknuepfung
  /-- Hat der Mitgliedstaat die Hinweisgeber-RL nach Art. 2 Abs. 2 auf Verstöße gegen nationale
      Umsetzungsvorschriften zur RL 2013/34/EU ausgedehnt (`none` → ehrlich `.offen`)? -/
  nationaleAusdehnungArt2Abs2AufBilanzRL : Option Bool := none
  /-- Personenkategorie nach Art. 4 Abs. 1–4 (strikte Rollentrennung zwischen Primär-Hinweisgeber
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

/-- Ergebnis der Live-Brücke CSRD × Hinweisgeber-RL. -/
structure HinweisgeberCsrdAbgleich where
  sachlichErfasstUnionsrechtlichOderNational : Ergebnis
  nullSchwelleArt8Abs4 : Bool
  istPrimaererHinweisgeberArt4Abs1Bis3 : Bool
  istMittelbarGeschuetztArt4Abs4 : Bool
  persoenlichErfasstArt4 : Ergebnis
  exAnteSchutzArt6Abs1 : Ergebnis
  gesamtschutzHinweisgeber : Ergebnis
  anonymeMeldungPflichtArt6Abs2 : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 3 (Live-Aufrufe `EuLawLean.Hinweisgeber.*`):**
    Trennt exakt zwischen kapitalmarktorientierten PIEs/Abschlussprüfern (Anhang Teil I.B / II) und
    reinen Nicht-PIE-CSRD-Unternehmen (Art. 2 Abs. 2), bewahrt den Ex-ante-Primärschutz nach
    Art. 6 Abs. 1 Buchst. a + ErwG 32 und trennt primäre Hinweisgeber (Art. 4 Abs. 1–3) von
    mittelbar geschützten Personen (Art. 4 Abs. 4). -/
def brueckeHinweisgeberCsrd (fall : HinweisgeberCsrdFall) : HinweisgeberCsrdAbgleich :=
  let (sachBereich, nullSchwelle) :=
    match fall.anknuepfung with
    | .pieKapitalmarktOderAbschlusspruefungAnhangIBOderII =>
      (Hinweisgeber.SachbereichArt2.anhangRechtsakt .finanzdienstleistungenUndGeldwaesche, true)
    | .begleitenderUmweltrechtsVerstossAnhangIE =>
      (Hinweisgeber.SachbereichArt2.anhangRechtsakt .umweltschutz, false)
    | .nichtPieReinBilanzRL2013_34 =>
      (Hinweisgeber.SachbereichArt2.nichtInArt2Abs1, false)
  let sachlich :=
    Hinweisgeber.sachlichErfasstArt2 sachBereich fall.nationaleAusdehnungArt2Abs2AufBilanzRL
  let primaer := Hinweisgeber.istPrimaererHinweisgeberArt4 fall.personKat
  let mittelbar := Hinweisgeber.istMittelbarGeschuetztArt4Abs4 fall.personKat
  let pers := Hinweisgeber.persoenlichErfasstArt4 fall.personKat fall.imBeruflichenKontext
  let schutz6 := Hinweisgeber.schutzAnspruchArt6Abs1 fall.schutzLageArt6
  let gesamt := ergebnisUnd sachlich (ergebnisUnd pers schutz6)
  let anonym := Hinweisgeber.pflichtAnonymeMeldungBearbeitenArt6Abs2 false fall.nationaleAnonymePflicht
  { sachlichErfasstUnionsrechtlichOderNational := sachlich
    nullSchwelleArt8Abs4 := nullSchwelle
    istPrimaererHinweisgeberArt4Abs1Bis3 := primaer
    istMittelbarGeschuetztArt4Abs4 := mittelbar
    persoenlichErfasstArt4 := pers
    exAnteSchutzArt6Abs1 := schutz6
    gesamtschutzHinweisgeber := gesamt
    anonymeMeldungPflichtArt6Abs2 := anonym }

/-! ## Brücke 4: CSRD × DSGVO (`EuLawLean.DSGVO.*`) -/

/-- Sachverhalt für die Live-Brücke CSRD × DSGVO (Art. 6 Abs. 1 Buchst. c, Art. 17 Abs. 1 Buchst. a
    und Art. 17 Abs. 3 Buchst. b DSGVO).
    **Wichtig:** `datenFuerVerarbeitungszweckNichtMehrNotwendigArt17Abs1a` ist ein eigenständiger
    tatsächlicher Eingabeparameter (`Option Bool := none`) und wird niemals stillschweigend als
    Negation der CSRD-Pflicht abgeleitet! -/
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

/-- Ergebnis der Live-Brücke CSRD × DSGVO. -/
structure DsgvoCsrdAbgleich where
  /-- Rechtsgrundlage Art. 6 Abs. 1 Buchst. c DSGVO durch CSRD-Pflicht gedeckt? -/
  rechtsgrundlageArt6Abs1cGedeckt : Ergebnis
  /-- Sperrt Art. 17 Abs. 3 Buchst. b DSGVO den Löschungsanspruch (soweit CSRD-Pflicht Verarbeitung
      erfordert und keine Privatsphäre-Auslassung nach Art. 19a Abs. 3 Buchst. d greift)? -/
  loeschungsAusnahmeArt17Abs3bErforderlich : Ergebnis
  /-- Live-Ergebnis von `DSGVO.art17LoeschungAnspruch` für Art. 17 Abs. 1 Buchst. a i. V. m. Abs. 3 Buchst. b. -/
  loeschungsAnspruchArt17DSGVO : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 4 (Live-Aufruf `EuLawLean.DSGVO.art17LoeschungAnspruch`):**
    Koppelt die CSRD-Offenlegungspflicht über Art. 6 Abs. 1 Buchst. c und Art. 17 Abs. 3 Buchst. b
    mit der eigenständigen Art.-17-Abs.-1-Buchst.-a-Prüfung. -/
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
    Stop-the-Clock `2025` und Omnibus I `2026` bis zur Überprüfungsklausel `2031`). -/
def stichtagSynopseCSRD : List (DatumZahl × String) :=
  [ (stichtagCsrdVeroeffentlichung, "Veröffentlichung CSRD RL (EU) 2022/2464 im ABl. L 322")
  , (stichtagCsrdInkrafttreten, "Inkrafttreten CSRD (Art. 7: 20. Tag nach Veröffentlichung)")
  , (stichtagEsrsErstpaket, "Frist ESRS-Erstpaket (Art. 29b Abs. 1 UAbs. 2 RL 2013/34/EU)")
  , (stichtagWelle1Beginn, "Welle 1: Geschäftsjahre ab 1. 1. 2024 (große PIE > 500, Art. 5 Abs. 2 Buchst. a)")
  , (stichtagCsrdUmsetzung, "Umsetzungsfrist CSRD (Art. 5 Abs. 1)")
  , (stichtagWelle1OptOutBeginn, "Beginn Welle-1-Opt-out-Zeitraum 2025–2026 (Art. 5 Abs. 2 UAbs. 4) & Drittlandsprüfer-Übergang (Art. 45 Abs. 5b)")
  , (stichtagStopTheClockInkrafttreten, "Inkrafttreten Stop-the-Clock-RL (EU) 2025/794 (Art. 4)")
  , (stichtagStopTheClockUmsetzung, "Umsetzungsfrist Stop-the-Clock-RL (Art. 3 Abs. 1)")
  , (stichtagOmnibusIInkrafttreten, "Inkrafttreten Omnibus-I-RL (EU) 2026/470 (Art. 6) & unbefristete Befugnis Art. 49 Abs. 2a")
  , (stichtagDrittlandEsrs, "Frist Drittlands-ESRS (Art. 40b RL 2013/34/EU)")
  , (stichtagFreiwilligeStandardsArt29ca, "Frist freiwillige VSME-Standards (Art. 29ca Abs. 1)")
  , (stichtagEsrsUeberarbeitungOmnibusErwG18, "6-Monats-Ziel ESRS-Vereinfachung (ErwG 18 Omnibus I)")
  , (stichtagWelle1EndeOmnibusI, "Ende Begrenzungs- und Opt-out-Zeitraum Welle 1 (Art. 5 Abs. 2 UAbs. 1 Buchst. a & UAbs. 4)")
  , (stichtagWelle2Neu, "Welle 2 Omnibus I: Geschäftsjahre ab 1. 1. 2027 (> 450 Mio. EUR & > 1 000, Art. 5 Abs. 2 Buchst. b)")
  , (stichtagIaspGrenzueberschreitend, "Grenzüberschreitender IASP-Dienstleistungspass (Art. 34 Abs. 5)")
  , (stichtagOmnibusICsrdUmsetzung, "Umsetzungsfrist Omnibus I Art. 1–3 (Art. 5 Abs. 1 UAbs. 1 RL (EU) 2026/470)")
  , (stichtagPruefungsstandardsOmnibusIBegrenzt, "Frist EU-Standards für begrenzte Prüfungssicherheit (Art. 26a Abs. 3 RL 2006/43/EG n. F.)")
  , (stichtagWelle4Drittland, "Welle 4: Drittlandsunternehmen ab 1. 1. 2028 (Art. 40a, Art. 5 Abs. 2 UAbs. 2)")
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
    istStrengMonoton stichtagSynopseCSRD = true ∧ stichtagSynopseCSRD.length = 26 := by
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

/-- Informationsordnung auf `HinweisgeberCsrdFall` (bei gleicher Anknüpfung, Personenkategorie und
    gleichem Meldeweg). -/
def hinweisgeberCsrdFallVerfeinert (a b : HinweisgeberCsrdFall) : Prop :=
  a.anknuepfung = b.anknuepfung ∧
  optionVerfeinert a.nationaleAusdehnungArt2Abs2AufBilanzRL b.nationaleAusdehnungArt2Abs2AufBilanzRL ∧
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
    verfeinert (brueckeHinweisgeberCsrd a).gesamtschutzHinweisgeber
      (brueckeHinweisgeberCsrd b).gesamtschutzHinweisgeber := by
  rcases h with ⟨hank, hnat, hkat, hkont, hwahr, hanw, hweg, hwegok⟩
  unfold brueckeHinweisgeberCsrd
  dsimp only
  apply ergebnisUnd_monoton
  · rw [hank]
    cases b.anknuepfung <;> dsimp only [Hinweisgeber.sachlichErfasstArt2]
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

/-- **Brücke 1 (Beweis):** Ein EU-Unternehmen mit `2 500` Beschäftigten und `900 Mio. EUR` Umsatz
    liegt im Omnibus-I-Zwischenkorridor (CSRD `.ja`, CSDDD `.nein`), sodass die CSRD-Übergangsplan-
    Offenlegung (`Art. 19a Abs. 2 Buchst. a Ziff. iii`) fortbesteht, während Art. 22 CSDDD gestrichen
    ist — und eine Beteiligungsgesellschaft mit unabhängigen Töchtern wird in der CSRD haftungsfrei
    befreit, während Art. 2 Abs. 3 CSDDD zwingend gemeinsame Haftung anordnet! -/
theorem bruecke1_csrd_vs_csddd_omnibusI_asymmetrien :
    let zwischenKorridor : CsrdCsdddFall :=
      { csrdEinzelFall :=
          { rechtsform := some .anhangIOderII,
            jahrVorher := ⟨some 500_000_000, some 900_000_000, some 2_500⟩,
            jahrAktuell := ⟨some 500_000_000, some 900_000_000, some 2_500⟩ },
        csrdKonzernFall :=
          { rechtsformMutter := some .anhangIOderII,
            istMutterunternehmen := some true,
            gruppeAktuell := ⟨some 500_000_000, some 900_000_000, some 2_500⟩,
            istBeteiligungsgesellschaftArt2Nr15 := some true,
            tochterGeschaeftsmodelleUnabhaengig := some true,
            waehltHoldingBefreiungArt29aAbs7a := some true },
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
    let res := brueckeCsrdCsddd zwischenKorridor
    res.csrdEinzelPflicht = .ja ∧
    res.csrdKonzernPflicht = .nein ∧
    res.csdddGeltung = .nein ∧
    res.csrdUebergangsplanOffenlegungArt19a = .ja ∧
    res.csdddKlimaplanUmsetzungArt22 = .nein ∧
    res.csrdHoldingBefreiungArt29aAbs7a = .ja ∧
    res.csdddHoldingBefreiungArt2Abs3 = .ja ∧
    res.csdddHoldingGemeinsameHaftung = .ja := by
  decide

/-- **Brücke 2 (Beweis):** Ein Unternehmen mit `600` Beschäftigten und `200 Mio. EUR` Nettoumsatz
    ist durch Omnibus I aus der CSRD entlastet (`.nein`), bleibt aber gleichzeitig der
    CRMA-Risikobewertung (`Art. 24`, `.ja`), den Batterie-Sorgfaltspflichten (`Art. 48`, `.ja`)
    und dem EUDR-Marktverbot (`Art. 3`, ohne Erklärung `.nein`) unterworfen — und sein
    CSRD-Wertschöpfungsketten-Schutz (`≤ 1 000`) greift gegen CSRD-only-Abfragen (`.ja`),
    sperrt aber **nicht** gegen unionsrechtliche Sorgfaltspflichten-Ersuchen (`.nein`)! -/
theorem bruecke2_entlastet_von_csrd_aber_sektorpflichtig :
    let fall : SektorSorgfaltCsrdFall :=
      { csrdEinzelFall :=
          { rechtsform := some .anhangIOderII,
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
    let res := brueckeSektorSorgfaltCsrd fall
    res.csrdOmnibusIPflicht = .nein ∧
    res.crmaArt24Pflicht = .ja ∧
    res.batterienArt48Pflicht = .ja ∧
    res.eudrArt3Zulaessig = .nein ∧
    res.csrdWertschoepfungskettenSchutz = .ja ∧
    res.schutzGegenSorgfaltspflichtErsuchen = .nein := by
  decide

/-- **Brücke 3 (Beweis):** Kapitalmarktorientierte PIEs genießen unmittelbaren Hinweisgeberschutz
    mit 0-Beschäftigten-Schwelle (Anhang Teil I.B / II), während reine Nicht-PIE-CSRD-Unternehmen
    ohne nationale Ausdehnung nach Art. 2 Abs. 2 `.offen` bzw. `.nein` bleiben; zugleich bleibt die
    Rollentrennung zwischen Arbeitnehmer (Art. 4 Abs. 1–3) und Mittler (Art. 4 Abs. 4) gewahrt. -/
theorem bruecke3_hinweisgeber_pie_vs_nicht_pie_und_rollen :
    let schutzGutglaeubig : Hinweisgeber.SchutzLageArt6 :=
      { hinreichenderGrundWahrheit := some true,
        hinreichenderGrundAnwendungsbereich := some true,
        meldeweg := .internArt7,
        wegVoraussetzungenErfuellt := .ja }
    let pieArbeitnehmer := brueckeHinweisgeberCsrd
      { anknuepfung := .pieKapitalmarktOderAbschlusspruefungAnhangIBOderII,
        personKat := .arbeitnehmerArt45AEUV,
        imBeruflichenKontext := some true,
        schutzLageArt6 := schutzGutglaeubig }
    let nichtPieOhneAusdehnung := brueckeHinweisgeberCsrd
      { anknuepfung := .nichtPieReinBilanzRL2013_34,
        nationaleAusdehnungArt2Abs2AufBilanzRL := none,
        personKat := .arbeitnehmerArt45AEUV,
        imBeruflichenKontext := some true,
        schutzLageArt6 := schutzGutglaeubig }
    let pieMittler := brueckeHinweisgeberCsrd
      { anknuepfung := .pieKapitalmarktOderAbschlusspruefungAnhangIBOderII,
        personKat := .mittler,
        imBeruflichenKontext := some true,
        schutzLageArt6 := schutzGutglaeubig }
    pieArbeitnehmer.gesamtschutzHinweisgeber = .ja ∧
    pieArbeitnehmer.nullSchwelleArt8Abs4 = true ∧
    pieArbeitnehmer.istPrimaererHinweisgeberArt4Abs1Bis3 = true ∧
    pieArbeitnehmer.istMittelbarGeschuetztArt4Abs4 = false ∧
    nichtPieOhneAusdehnung.gesamtschutzHinweisgeber = .offen ∧
    nichtPieOhneAusdehnung.nullSchwelleArt8Abs4 = false ∧
    pieMittler.gesamtschutzHinweisgeber = .ja ∧
    pieMittler.istPrimaererHinweisgeberArt4Abs1Bis3 = false ∧
    pieMittler.istMittelbarGeschuetztArt4Abs4 = true := by
  decide

/-- **Brücke 4 (Beweis):** Solange die CSRD-Offenlegungspflicht die Datenverarbeitung erfordert,
    sperrt Art. 17 Abs. 3 Buchst. b den Löschungsanspruch (`.nein`); greift die CSRD-Pflicht
    hingegen nicht (z. B. Privatsphäre-Auslassung Art. 19a Abs. 3 Buchst. d), entsteht **kein**
    automatischer Löschungsanspruch, solange der eigenständige Zweckwegfall (`Art. 17 Abs. 1a`)
    offen (`none` → `.offen`) oder verneint (`some false` → `.nein`) ist! -/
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

/-- **Brücke 5 (Beweis):** Bei einem echten Geschäftsgeheimnis (Art. 2 Nr. 1 RL (EU) 2016/943)
    eröffnet Omnibus I das CSRD-Auslassungsrecht (Art. 19a Abs. 3 Buchst. b → `.ja`), während
    gesetzlich zwingende CSRD-Offenlegungen von RL (EU) 2016/943 unberührt bleiben (`Art. 1 Abs. 2
    Buchst. b` = `false`, `Art. 3 Abs. 2` = `.ja`) und Art. 5 Buchst. d legitime Unionsinteressen
    schützt. -/
theorem bruecke5_geschaeftsgeheimnis_csrd_auslassung_und_vorrang :
    let fall : GeschaeftsgeheimnisCsrdFall :=
      { csrdFassung := .omnibusI2026,
        kriterienArt2Nr1 :=
          { geheim := some true,
            kommerziellerWertWeilGeheim := some true,
            angemesseneGeheimhaltungsmassnahmen := some true,
            rechtmaessigeKontrolle := some true,
            nurBelanglosOderNormaleBerufserfahrung := some false },
        gebrauchOffengelegt := some true,
        erneuteUeberpruefungJederStichtag := some true,
        zwingendeCsrdOffenlegungPflichtig := some true,
        ausnahmeArt5 :=
          { meinungsUndMedienfreiheit := some false,
            whistleblowingFehlverhaltenOderIllegal := some false,
            whistleblowingAbsichtOeffentlichesInteresse := some false,
            arbeitnehmerAnVertreterRechtmaessig := some false,
            arbeitnehmerOffenlegungErforderlich := some false,
            anerkanntesLegitimesInteresse := some true } }
    let res := brueckeGeschaeftsgeheimnisCsrd fall
    res.istGeschaeftsgeheimnisArt2Nr1 = .ja ∧
    res.csrdAuslassungZulaessigArt19aAbs3b = .ja ∧
    res.rl2016_943BeruehrtGesetzlicheOffenlegung = false ∧
    res.offenlegungRechtmaessigArt3Abs2 = .ja ∧
    res.antragAbzulehnenArt5 = .ja := by
  decide

end EuLawLean.CSRD
