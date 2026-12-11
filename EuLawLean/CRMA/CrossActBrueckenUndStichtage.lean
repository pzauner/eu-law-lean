import EuLawLean.CRMA.GeltungBenchmarksUndStrategischeProjekte
import EuLawLean.CRMA.RisikoUeberwachungKreislaufUndMagnete
import EuLawLean.Batterien.GeltungNachhaltigkeitUndKennzeichnung
import EuLawLean.Batterien.SorgfaltspflichtenUndAltbatterien
import EuLawLean.ESPR.GeltungOekodesignUndProduktpass
import EuLawLean.ESPR.MarktueberwachungUndCrossActBruecken
import EuLawLean.CSDDD.GeltungSchwellenUndOmnibusUebergang
import EuLawLean.CER.GeltungSektorenUndEinstufung
import EuLawLean.NIS2.GeltungUndEinrichtungen
import EuLawLean.Hinweisgeber.GeltungUndAnwendungsbereich
import EuLawLean.Hinweisgeber.SchutzUndCrossActBruecken
import EuLawLean.DSGVO.Betroffenenrechte

/-!
# CRMA / Verordnung über kritische Rohstoffe (VO (EU) 2024/1252): Fünf Live-Cross-Act-Brücken und Gesamt-Stichtagschronologie (2024–2031)

Rechtsakte und Fassungen (`sources/manifest.json`):
* **VO (EU) 2024/1252 (CRMA-VO):** Konsolidierte Fassung `02024R1252-20240503` (inkl. Berichtigungen
  `R(01)` vom 3. 6. 2024 und `R(02)` vom 1. 10. 2024), Erstfassung `32024R1252`, DVO (EU)
  2025/2194 (`32025R2194`) und DVO (EU) 2026/1116 (`32026R1116`).
* **VO (EU) 2023/1542 (Batterien-VO):** `02023R1542-20260813` (inkl. VO (EU) 2025/1561).
* **VO (EU) 2024/1781 (ESPR):** `02024R1781-20240628`.
* **RL (EU) 2024/1760 (CSDDD):** `02024L1760-20260318` (Omnibus I) und Erstfassung `32024L1760`.
* **RL (EU) 2022/2557 (CER-RL):** `32022L2557` & **RL (EU) 2022/2555 (NIS-2-RL):** `02022L2555-20221227`.
* **RL (EU) 2019/1937 (Hinweisgeber-RL):** `02019L1937-20241230` & **VO (EU) 2016/679 (DSGVO):** `02016R0679-20160504`.

Fünf echte Live-Cross-Act-Brücken (direkte Aufrufe der importierten Modelle ohne Verschmelzung
der Rechtsgrundlagen, mit formaler Monotonie und Gegenbeispielen):
1. **Brücke 1 — CRMA × Batterien-VO (`EuLawLean.Batterien.*`):**
   * Abgrenzung der 5 strategischen Batterierohstoffe in CRMA Anhang I (`Lithium`, `Kobalt`,
     `Nickel`, `Grafit` und `Mangan` in Batteriequalität) gegenüber Batterien-VO Art. 8
     (Rezyklatquoten nur Co, Pb, Li, Ni — ohne Grafit und Mangan) und Art. 48 / Anhang X
     (Sorgfaltspflichten nur Co, **natürlicher** Grafit, Li, Ni — ohne synthetischen Grafit und
     ohne Mangan; für `grafitBatteriequalitaet` dreiwertig nach `grafitIstNatuerlich`).
   * Strikte Trennung zwischen materiell-verfahrensrechtlicher Anerkennungsfähigkeit (Art. 6–7
     Abs. 8, mit expliziter ÜLG-Lesart inkl. Kommissionspraxis nach Beschluss (EU) 2025/1174,
     ErwG 9) und erteiltem Anerkennungsbeschluss der Kommission (**Art. 7 Abs. 9 CRMA**). Auch ein
     erteilter CRMA-Status lässt Batterien-VO Art. 7, 8 und 48 gemäß **Art. 6 Abs. 3 CRMA**
     vollständig unberührt; umgekehrt schließt **Art. 31 Abs. 6 UAbs. 2 CRMA** kritische Rohstoffe
     in fertigen Batterien von der CRMA-Fußabdruckerklärung aus, während **Art. 7 Batterien-VO**
     den CO₂-Fußabdruck der Batterie eigenständig regelt. Dokumentation der Berichtigung
     `32024R1252R(02)` (Wiedereinfügung von `VO (EU) 2023/1542` in Art. 4 Abs. 5 VO (EU) 2019/1020
     nach versehentlicher Streichung in Art. 43 Nr. 1 der Erstfassung `32024R1252`).
2. **Brücke 2 — CRMA × ESPR (`EuLawLean.ESPR.*`):**
   * Live-Verknüpfung mit `ESPR.esprAnwendbarArt1`, `ESPR.dppGrundkonform` und
     `ESPR.altProduktRegimeGiltArt79Abs1b`.
   * **Art. 28 Abs. 1 (Etikett) vs. Art. 28 Abs. 3 & 6 (Datenträger & ESPR-Produktpass):**
     Getrennte Ausweisung von Etikettierungs- und Datenträgerpflicht unter expliziter Übergabe
     aller drei Ausnahmen (ohne stille `some false`-Voreinstellung); Aufnahme der Daten des
     Art. 28 Abs. 4 CRMA in einen ESPR-DPP knüpft an die Datenträgerpflicht nach Abs. 3 an und
     wahrt die strengere CRMA-Mindestverfügbarkeit (`typische Lebensdauer + 10 Jahre`, Art. 28
     Abs. 7 CRMA vs. bloße voraussichtliche Lebensdauer in Art. 9 Abs. 2 Buchst. i / Art. 11
     Buchst. e ESPR).
   * **Art. 28 Abs. 8 & Art. 29 Abs. 4 CRMA (*Lex-specialis*-Grenze):** Verdrängung nur bei
     tatsächlicher ESPR-Regelung für Dauermagnete des konkreten Produkts; sonst kumulative Geltung.
   * **Art. 33 Abs. 2 CRMA × Art. 79 Abs. 1, Abs. 3 & Anhang VIII ESPR (Aufhebung der
     RL 2009/125/EG):** Art. 33 Abs. 2 CRMA verweist für das Art.-28-Konformitätsbewertungsverfahren
     auf **Anhang IV RL 2009/125/EG**, die am `18. 7. 2024` durch Art. 79 Abs. 1 ESPR aufgehoben
     wurde; vorbehaltlich der Übergangsfortgeltung nach Art. 79 Abs. 1 Buchst. a–b leitet Art. 79
     Abs. 3 i. V. m. Anhang VIII ESPR den Verweis auf **Anhang IV ESPR** um.
3. **Brücke 3 — CRMA × CSDDD (`EuLawLean.CSDDD.*`):**
   * Live-Vergleich zwischen `CRMA.risikobewertungPflichtigArt24` (`> 500` Beschäftigte &
     `> 150 Mio. EUR` weltweiter Nettoumsatz im **unmittelbar vorausgehenden Geschäftsjahr**,
     begrenzt auf 14 Sektoren, 3-Jahres-Turnus, Verwaltungsratsvorlage nur bei mitgliedstaatlichem
     Opt-in nach Art. 24 Abs. 6) und `CSDDD.faelltInGeltungsbereichArt2` (Omnibus-I-Grundtatbestand
     für EU-Unternehmen: `> 5 000` Beschäftigte & `> 1,5 Mrd. EUR`, allgemeine Geltung der
     Omnibus-I-Umsetzungsvorschriften ab `26. Juli 2029` gemäß Art. 4 RL (EU) 2026/470;
     Erstfassung 2024: `> 1 000` & `> 450 Mio. EUR`; jeweils Zwei-Geschäftsjahres-Regel nach
     Art. 2 Abs. 5 CSDDD; Konzern-, Franchise- und Drittlandstatbestände gesondert zu beurteilen).
   * **Kernbeweis (`bruecke3_mittelstand_600_200Mio_inCRMA_ausserhalbCSDDD`):** Ein EU-Industrie-
     unternehmen mit `600` Beschäftigten und `200 Mio. EUR` Umsatz (z. B. Batterie-, Wärmepumpen-
     oder Robotikhersteller) fällt **in CRMA Art. 24 (`.ja`)**, jedoch **weder** unter Omnibus-I-
     CSDDD (`.nein`) **noch** unter die CSDDD-Erstfassung 2024 (`.nein`)!
   * Umgekehrt fällt ein `6 000`-Beschäftigte- und `2 Mrd. EUR`-Unternehmen außerhalb der 14
     Art.-24-Sektoren **in Omnibus-I-CSDDD (`.ja`)**, aber **nicht** in CRMA Art. 24 (`.nein`).
4. **Brücke 4 — CRMA × CER & NIS-2 (`EuLawLean.CER.*`, `EuLawLean.NIS2.*`):**
   * Live-Aufrufe von `CER.kapitelGeltungsProfilCER` und `NIS2.klassifiziereEinrichtung`.
   * Strikte Trennung zwischen Anerkennungsfähigkeit (Art. 7 Abs. 1–8) und erteiltem
     Kommissionsbeschluss (Art. 7 Abs. 9), der Voraussetzung für den Prioritätsstatus nach
     Art. 10 Abs. 2 ist; zudem macht die Anerkennung als CRMA-strategisches Projekt den
     Projektträger **weder** automatisch zu einer kritischen Einrichtung nach CER Art. 6
     (Rohstoffgewinnung ist keiner der 11 CER-Sektoren!) **noch** automatisch zu einer wesentlichen
     oder wichtigen Einrichtung nach NIS-2; umgekehrt verleiht der CER- oder NIS-2-Status **keinen**
     CRMA-Prioritätsstatus nach Art. 10–11. Bei kumulativer Tätigkeit in einem CER- oder NIS-2-Sektor
     (z. B. Wasserstoff/Energie oder verarbeitendes Gewerbe nach NIS-2 Anhang II) laufen alle
     Pflichtenkreise eigenständig nebeneinander.
5. **Brücke 5 — CRMA × Hinweisgeber-RL & DSGVO (`EuLawLean.Hinweisgeber.*`, `EuLawLean.DSGVO.*`):**
   * **Teil 5A (CRMA × Hinweisgeber-RL):** Textgeprüfter Befund gegen `02019L1937-20241230`:
     `VO (EU) 2024/1252` fehlt namentlich im Anhang I der Hinweisgeber-RL. Differenzierte
     Abgrenzung:
     1. Hergestellte Dauermagnet-Produkte (**Art. 28, 29 CRMA**) sind über den dynamischen Verweis
        in **Anhang Teil I.C Nr. 1 Ziff. ii RL (EU) 2019/1937** → **Anhang I Nr. 71 VO (EU) 2019/1020**
        (eingefügt durch **Art. 43 Nr. 2 CRMA**) mittelbar erfasst.
     2. Kritische Rohstoffe unter **Art. 31 CRMA** stehen zwar ebenfalls in Anhang I Nr. 71 VO (EU)
        2019/1020, bedürfen aber angesichts des Wortlauts *„hergestellte Produkte“* und der
        Ausnahmen in Anhang Teil I.C Nr. 1 Ziff. ii RL (EU) 2019/1937 bei unverarbeiteten Rohstoffen
        einer gesonderten Prüfung (ohne Klärung `.offen`).
     3. Rein unternehmens-, projekt- und lieferkettenbezogene CRMA-Normen (Art. 6–8, 21–25, 27)
        sind **nicht** in Anhang I VO (EU) 2019/1020 enthalten und genießen EU-Hinweisgeberschutz
        nur über parallele Anhang-I-Akte (z. B. `RL 2008/98/EG`, `RL 2008/99/EG`, `CSDDD`),
        Art. 2 Abs. 1 Buchst. b (finanzielle Interessen der Union), Art. 2 Abs. 1 Buchst. c
        (Wettbewerbs- oder Beihilferecht z. B. bei Art. 25 Abs. 5) oder nationale Ausdehnung (Art. 2 Abs. 2).
     * Strikte Trennung zwischen objektivem Anwendungsbereich, Rollenabgrenzung nach **Art. 4
       Abs. 1–3 vs. Art. 4 Abs. 4** (primärer Hinweisgeber vs. abgeleiteter Kapitel-VI-Schutz für
       Mittler, verbundene Dritte und verbundene juristische Personen) und ex-ante-Schutz nach
       **Art. 6 Abs. 1 Buchst. a–b**.
   * **Teil 5B (CRMA Art. 8 Abs. 5, 24, 28 Abs. 7, 46 × DSGVO Art. 17):** Live-Aufruf von
     `DSGVO.art17LoeschungAnspruch` bei strikter Trennung zwischen Zweckwegfall (**Art. 17 Abs. 1
     Buchst. a**), gesetzlicher Aufbewahrungspflicht (**Art. 17 Abs. 3 Buchst. b**, z. B. laufende
     `Lebensdauer + 10 Jahre`-Verfügbarkeitspflicht nach Art. 28 Abs. 7 CRMA; Art. 46 CRMA ist
     demgegenüber eine Vertraulichkeits- und Zweckbindungsvorschrift und begründet für sich keine
     Aufbewahrungsfrist) und Rechtsansprüchen (**Art. 17 Abs. 3 Buchst. e**).
-/

namespace EuLawLean.CRMA

open EuLawLean

/-! ## Wörtliche Brücken-Zitate (`02024R1252-20240503`, `32024R1252`, `02019L1937-20241230`, `02024R1781-20240628`) -/

def art28_abs6_produktpass : Zitat := zitat "02024R1252-20240503" "Art. 28 Abs. 6"
  "Für die in Absatz 3 genannten Produkte, für die gemäß einem anderen Rechtsakt der Union ein \
  Produktpass erforderlich ist, werden die in Absatz 4 genannten Informationen in diesen \
  Produktpass aufgenommen."

def art28_abs8_lex_specialis : Zitat := zitat "02024R1252-20240503" "Art. 28 Abs. 8"
  "Werden in Harmonisierungsrechtsvorschriften der Union für eines der in Absatz 1 aufgeführten \
  Produkte Informationsanforderungen für das Recycling von Dauermagneten festgelegt, so gelten \
  für die betreffenden Produkte diese Anforderungen anstelle dieses Artikels."

def art43_nr1_erstfassung_ohne_batterien : Zitat := zitat "32024R1252" "Art. 43 Nr. 1"
  "Dieser Artikel gilt nur für Produkte, die Gegenstand der Verordnungen (EU) Nr. 305/2011 (*4), \
  (EU) 2016/425 (*5) und (EU) 2016/426 (*6) und Verordnung (EU) 2024/1252 (*7) und der Richtlinien"

def art43_nr2_anhang1_nr71_vo2019_1020 : Zitat := zitat "02024R1252-20240503" "Art. 43 Nr. 2"
  "71. Verordnung (EU) 2024/1252 des Europäischen Parlaments und des Rates vom 11. April 2024 zur \
  Schaffung eines Rahmens zur Gewährleistung einer sicheren und nachhaltigen Versorgung mit \
  kritischen Rohstoffen und zur Änderung der Verordnungen (EU) Nr. 168/2013, (EU) 2018/858, (EU) \
  2018/1724 und (EU) 2019/1020 (ABl. L, 2024/1252, 3.5.2024, ELI: \
  http://data.europa.eu/eli/reg/2024/1252/oj), soweit sie die in den Artikel 28, 29 oder 31 der \
  genannten Verordnung festgelegten Anforderungen betrifft."

def art46_abs1_und_2_vertraulichkeit : Zitat := zitat "02024R1252-20240503" "Art. 46 Abs. 1–2"
  "Die im Zuge der Durchführung dieser Verordnung erlangten Informationen dürfen nur für die \
  Zwecke dieser Verordnung verwendet werden und werden durch das einschlägige Unionsrecht und das \
  einschlägige nationale Recht geschützt."

def hinweisgeber_anhang_teilIC_vo2019_1020 : Zitat := zitat "02019L1937-20241230" "Anhang Teil I.C Nr. 1 Ziff. ii"
  "Harmonisierungsrechtsvorschriften der Union, einschließlich Kennzeichnungsvorschriften, für \
  hergestellte Produkte mit Ausnahme von Lebensmitteln, Futtermitteln, Human- und Tierarzneimitteln, \
  lebenden Pflanzen und Tieren, Erzeugnissen menschlichen Ursprungs und Erzeugnissen von Pflanzen \
  und Tieren, die unmittelbar mit ihrer künftigen Reproduktion zusammenhängen, gemäß der Anhänge I \
  und II der Verordnung (EU) 2019/1020 des Europäischen Parlaments und des Rates vom 20. Juni 2019 \
  über Marktüberwachung und Konformität von Produkten"

def espr_art79_1_aufhebung_2009_125 : Zitat := zitat "02024R1781-20240628" "Art. 79 Abs. 1"
  "Die Richtlinie 2009/125/EG wird mit Wirkung vom 18. Juli 2024 aufgehoben"

/-! ## Brücke 1: CRMA × Batterien-VO (`EuLawLean.Batterien.*`) -/

/-- Abdeckungsvergleich der 5 strategischen Batterierohstoffe aus CRMA Anhang I Abschnitt 1 mit
    den stoffbezogenen Pflichten der Batterien-VO (Art. 8 Rezyklatquoten & Art. 48/Anhang X
    Lieferkettensorgfaltspflichten). -/
structure BatterieRohstoffAbdeckung where
  inCrmaAnhangIStrategisch : Bool
  inBatterienArt8Rezyklat : Bool
  /-- Batterien-VO Art. 48 / Anhang X: `.ja` für Kobalt, Lithium, Nickel; bei
      `grafitBatteriequalitaet` abhängig von natürlicher vs. synthetischer Herkunft (`.ja` nur für
      natürlichen Grafit, `.nein` für synthetischen Grafit, `.offen` bei ungeklärter Herkunft);
      `.nein` für Mangan und sonstige Rohstoffe. -/
  inBatterienArt48AnhangXSorgfalt : Ergebnis
deriving DecidableEq, Repr

/-- Ordnet die strategischen Rohstoffe der CRMA-VO ihrer Abdeckung in Batterien-VO Art. 8 und
    Art. 48/Anhang X zu (beachte: Mangan-Batteriequalität ist strategisch in CRMA Anhang I Buchst. j,
    aber weder in Art. 8 noch in Art. 48/Anhang X Batterien-VO erfasst; Grafit-Batteriequalität
    umfasst in CRMA auch synthetischen Grafit, während Batterien-VO Anhang X nur **natürlichen**
    Grafit nennt und Art. 8 Grafit gar nicht regelt). -/
def batterieRohstoffAbdeckungCRMA (r : StrategischerRohstoff)
    (grafitIstNatuerlich : Option Bool := none) : BatterieRohstoffAbdeckung :=
  match r with
  | .lithiumBatteriequalitaet => ⟨true, true, .ja⟩
  | .kobalt => ⟨true, true, .ja⟩
  | .nickelBatteriequalitaet => ⟨true, true, .ja⟩
  | .grafitBatteriequalitaet => ⟨true, false, optionBoolZuErgebnis grafitIstNatuerlich⟩
  | .manganBatteriequalitaet => ⟨true, false, .nein⟩
  | _ => ⟨true, false, .nein⟩

theorem batterieRohstoffAbdeckungCRMA_monoton (r : StrategischerRohstoff) {g₁ g₂ : Option Bool}
    (hg : optionBoolInfoLe g₁ g₂) :
    ergebnisInfoLe (batterieRohstoffAbdeckungCRMA r g₁).inBatterienArt48AnhangXSorgfalt
      (batterieRohstoffAbdeckungCRMA r g₂).inBatterienArt48AnhangXSorgfalt := by
  cases r with
  | grafitBatteriequalitaet => exact optionBoolZuErgebnis_monoton hg
  | _ => exact ergebnisInfoLe_refl _

theorem bruecke1_grafit_natuerlich_vs_synthetisch :
    (batterieRohstoffAbdeckungCRMA .grafitBatteriequalitaet (some true)).inBatterienArt48AnhangXSorgfalt = .ja ∧
    (batterieRohstoffAbdeckungCRMA .grafitBatteriequalitaet (some false)).inBatterienArt48AnhangXSorgfalt = .nein ∧
    (batterieRohstoffAbdeckungCRMA .grafitBatteriequalitaet none).inBatterienArt48AnhangXSorgfalt = .offen ∧
    (batterieRohstoffAbdeckungCRMA .grafitBatteriequalitaet (some true)).inBatterienArt8Rezyklat = false ∧
    (batterieRohstoffAbdeckungCRMA .manganBatteriequalitaet none).inBatterienArt48AnhangXSorgfalt = .nein :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Ergebnisprofil der Live-Brücke 1 zwischen CRMA (Art. 6 Abs. 3, Art. 7 Abs. 8–9, Art. 31 Abs. 6
    UAbs. 2, Art. 43 Nr. 1 i. d. F. `R(02)`) und Batterien-VO (Art. 7 CO₂-Fußabdruck, Art. 8
    Rezyklatquoten, Art. 48 Lieferkettensorgfaltspflichten). -/
structure CrmaBatterienBrueckeProfil where
  /-- Materielle und verfahrensrechtliche Anerkennungsfähigkeit nach CRMA Art. 6–7 Abs. 8
      (noch **kein** erteilter Kommissionsbeschluss nach Art. 7 Abs. 9!). -/
  crmaAnerkennungZulaessigArt7 : Ergebnis
  /-- Erteilter Kommissionsbeschluss über die Anerkennung als strategisches Projekt nach
      **Art. 7 Abs. 9 CRMA** (entbindet gemäß Art. 6 Abs. 3 CRMA **niemals** von Pflichten
      der Batterien-VO!). -/
  crmaStrategischesProjektAnerkanntArt7Abs9 : Ergebnis
  /-- CRMA Art. 31 Fußabdruckerklärung: für fertige Batterien kraft Art. 31 Abs. 6 UAbs. 2
      ausdrücklich `.nein`, für vorab in Verkehr gebrachte Rohstoffe nach DelVO-Stand! -/
  crmaArt31FussabdruckFuerFertigeBatterie : Ergebnis
  /-- Live-Ergebnis `Batterien.co2ErklaerungPflichtArt7Abs1`. -/
  batterienArt7Co2Pflicht : Ergebnis
  /-- Live-Ergebnis `Batterien.rezyklatMindestquotenErfuelltArt8`. -/
  batterienArt8QuotenErfuellt : Bool
  /-- Live-Ergebnis `Batterien.sorgfaltspflichtAktivArt48` (inkl. VO (EU) 2025/1561-Verschiebung
      auf `18. 8. 2027`). -/
  batterienArt48SorgfaltAktiv : Ergebnis
  /-- Art. 43 Nr. 1 CRMA i. d. F. Berichtigung `R(02)` (1. 10. 2024): Ist `VO (EU) 2023/1542`
      in Art. 4 Abs. 5 VO (EU) 2019/1020 enthalten (`false` in Erstfassung `32024R1252`,
      `true` in konsolidierter Fassung `02024R1252-20240503`)? -/
  batterienInVo2019_1020Art4Abs5Erhalten : Bool
deriving DecidableEq, Repr

/-- Live-Brücke 1: Kombiniert CRMA-Anerkennungsfähigkeit (Art. 7 Abs. 1–8 mit expliziter
    ÜLG-Lesart; vgl. Kommissionspraxis zur ausdrücklichen ÜLG-Zustimmung in Beschluss (EU)
    2025/1174, ErwG 9), gesonderten Anerkennungsbeschluss nach Art. 7 Abs. 9, Art. 31 Abs. 6
    UAbs. 2 und Art. 43 Nr. 1 unmittelbar mit `Batterien.co2ErklaerungPflichtArt7Abs1`,
    `Batterien.rezyklatMindestquotenErfuelltArt8` und `Batterien.sorgfaltspflichtAktivArt48`,
    ohne Rechtsgrundlagen zu vermischen. -/
def pruefeCrmaBatterienBruecke
    (fassung : CrmaFassung)
    (lesartUelg : LesartArt7Abs8Uelg)
    (crmaProjekt : VerfahrensLageArt7)
    (kommissionsBeschlussArt7Abs9Erteilt : Option Bool)
    (delVoArt31FuerRohstoff : Option SekundaerrechtStand)
    (co2Sachv : EuLawLean.Batterien.Co2SachverhaltArt7)
    (rezSachv : EuLawLean.Batterien.RezyklatSachverhaltArt8)
    (sorgfSachv : EuLawLean.Batterien.SorgfaltSachverhaltArt47) : CrmaBatterienBrueckeProfil :=
  let zulaessig := anerkennungZulaessigArt7 lesartUelg crmaProjekt
  let anerkannt := optionBoolZuErgebnis kommissionsBeschlussArt7Abs9Erteilt
  -- Fertige Batterie = Endprodukt → Art. 31 Abs. 6 UAbs. 2 CRMA schließt CRMA-Erklärung aus!
  let crmaArt31Endprodukt :=
    oekologischerFussabdruckPflichtigArt31 co2Sachv.datum delVoArt31FuerRohstoff (some true)
  let batArt7 := EuLawLean.Batterien.co2ErklaerungPflichtArt7Abs1 co2Sachv
  let batArt8 := EuLawLean.Batterien.rezyklatMindestquotenErfuelltArt8 rezSachv
  let batArt48 := EuLawLean.Batterien.sorgfaltspflichtAktivArt48 sorgfSachv
  let r02Erhalten :=
    match fassung with
    | .konsolidiertNachR01 => true
    | .erstfassungVorR01 => false
  { crmaAnerkennungZulaessigArt7 := zulaessig
    crmaStrategischesProjektAnerkanntArt7Abs9 := anerkannt
    crmaArt31FussabdruckFuerFertigeBatterie := crmaArt31Endprodukt
    batterienArt7Co2Pflicht := batArt7
    batterienArt8QuotenErfuellt := batArt8
    batterienArt48SorgfaltAktiv := batArt48
    batterienInVo2019_1020Art4Abs5Erhalten := r02Erhalten }

/-- Beweis der strikten Nicht-Verschmelzung in Brücke 1 (einschließlich Trennung von
    Anerkennungsfähigkeit und erteiltem Art.-7-Abs.-9-Beschluss sowie ÜLG-Lesartenkontrast):
    * Eine fertige EV-Batterie eines anerkannten strategischen Projekts unterliegt eigenständig
      Batterien-VO Art. 7 (`.ja`) und Art. 48 (`.ja` ab `18. 8. 2027` bei `> 40 Mio. EUR` Umsatz),
      während CRMA Art. 31 für die fertige Batterie kraft Art. 31 Abs. 6 UAbs. 2 stets `.nein` bleibt.
    * Ein anerkennungsfähiger Antrag ohne Kommissionsbeschluss (`some false`) liefert für die
      Anerkennungsfähigkeit `.ja`, für den Projektstatus nach Art. 7 Abs. 9 jedoch `.nein`.
    * Zugleich dokumentiert der Fassungsvergleich die durch Berichtigung `R(02)` geheilte
      versehentliche Streichung von `VO (EU) 2023/1542` aus Art. 4 Abs. 5 VO (EU) 2019/1020. -/
theorem bruecke1_crma_batterien_keine_verschmelzung :
    let proj : VerfahrensLageArt7 :=
      { kriterien :=
          { standort := .union
            betrifftStrategischenRohstoffOderErsatz := some true
            bedeutenderBeitragVersorgungssicherheit := some true
            technischDurchfuehrbarUndVolumenSchaetzbar := some true
            nachhaltigDurchgefuehrt := some true
            grenzuebergreifendeVorteileEU := some true }
        antragVollstaendig := some true
        einspruchMitgliedstaat := some false }
    let uelgOhneZustimmung : VerfahrensLageArt7 :=
      { kriterien :=
          { standort := .uelg
            betrifftStrategischenRohstoffOderErsatz := some true
            bedeutenderBeitragVersorgungssicherheit := some true
            technischDurchfuehrbarUndVolumenSchaetzbar := some true
            nachhaltigDurchgefuehrt := some true }
        antragVollstaendig := some true
        ausdruecklicheGenehmigungGastgebiet := some false }
    let co2 : EuLawLean.Batterien.Co2SachverhaltArt7 :=
      { datum := 20270901
        kategorie := .elektrofahrzeugBatterie
        wiederaufladbar := true
        kapazitaetWh := 60000
        sekundaerrechtStand := some (.giltAb 20250218) }
    let rez : EuLawLean.Batterien.RezyklatSachverhaltArt8 :=
      { datum := 20310901
        kategorie := .elektrofahrzeugBatterie
        kapazitaetWh := 60000
        kobaltProzent := 16
        lithiumProzent := 6
        nickelProzent := 6
        enthaeltKobalt := true
        enthaeltLithium := true
        enthaeltNickel := true }
    let sorgf : EuLawLean.Batterien.SorgfaltSachverhaltArt47 :=
      { datum := 20270901
        bringtInVerkehrOderNimmtInBetrieb := true
        nettoumsatzVorletztesJahrEur := 80_000_000
        teilEinerUnternehmensgruppe := false
        konsolidierterGruppenUmsatzEur := none
        zweitnutzung := .neu
        vorherBereitsInVerkehrOderBetrieb := false }
    let pKons := pruefeCrmaBatterienBruecke .konsolidiertNachR01
      .analogAusdruecklicheUelgGenehmigung proj (some true)
      (some (.inKraftSeit 20270101)) co2 rez sorgf
    let pOhneBeschluss := pruefeCrmaBatterienBruecke .konsolidiertNachR01
      .analogAusdruecklicheUelgGenehmigung proj (some false)
      (some (.inKraftSeit 20270101)) co2 rez sorgf
    let pErst := pruefeCrmaBatterienBruecke .erstfassungVorR01
      .analogAusdruecklicheUelgGenehmigung proj (some true)
      (some (.inKraftSeit 20270101)) co2 rez sorgf
    let pUelgWortlaut := pruefeCrmaBatterienBruecke .konsolidiertNachR01
      .wortlautKeineUelgGenehmigungspflicht uelgOhneZustimmung none
      (some (.inKraftSeit 20270101)) co2 rez sorgf
    let pUelgAnalog := pruefeCrmaBatterienBruecke .konsolidiertNachR01
      .analogAusdruecklicheUelgGenehmigung uelgOhneZustimmung none
      (some (.inKraftSeit 20270101)) co2 rez sorgf
    pKons.crmaAnerkennungZulaessigArt7 = .ja ∧
    pKons.crmaStrategischesProjektAnerkanntArt7Abs9 = .ja ∧
    pOhneBeschluss.crmaAnerkennungZulaessigArt7 = .ja ∧
    pOhneBeschluss.crmaStrategischesProjektAnerkanntArt7Abs9 = .nein ∧
    pUelgWortlaut.crmaAnerkennungZulaessigArt7 = .ja ∧
    pUelgAnalog.crmaAnerkennungZulaessigArt7 = .nein ∧
    pKons.crmaArt31FussabdruckFuerFertigeBatterie = .nein ∧
    pKons.batterienArt7Co2Pflicht = .ja ∧
    pKons.batterienArt8QuotenErfuellt = true ∧
    pKons.batterienArt48SorgfaltAktiv = .ja ∧
    pKons.batterienInVo2019_1020Art4Abs5Erhalten = true ∧
    pErst.batterienInVo2019_1020Art4Abs5Erhalten = false ∧
    (batterieRohstoffAbdeckungCRMA .manganBatteriequalitaet none).inBatterienArt8Rezyklat = false ∧
    (batterieRohstoffAbdeckungCRMA .manganBatteriequalitaet none).inBatterienArt48AnhangXSorgfalt = .nein := by
  decide

/-! ## Brücke 2: CRMA × ESPR (`EuLawLean.ESPR.*`) -/

/-- Ergebnisprofil der Live-Brücke 2 zwischen CRMA (Art. 28 Abs. 1, 3–8, Art. 29 Abs. 4, Art. 33
    Abs. 2–3) und ESPR (`VO (EU) 2024/1781` Art. 1, Art. 9–11 DPP, Art. 79 Abs. 1, Abs. 3 &
    Anhang VIII Aufhebung/Verweisumleitung RL 2009/125/EG). -/
structure CrmaEsprBrueckeProfil where
  /-- Live-Ergebnis `ESPR.esprAnwendbarArt1`. -/
  esprAnwendbar : Ergebnis
  /-- Live-Ergebnis `ESPR.dppGrundkonform`. -/
  esprDppGrundkonform : Ergebnis
  /-- Greift die CRMA-Art.-28-Abs.-1-Etikettierungspflicht (gilt auch ohne enthaltenen
      Dauermagneten, unter Berücksichtigung aller drei Ausnahmen nach Abs. 8, 9 und 11)? -/
  crmaArt28EtikettAktiv : Ergebnis
  /-- Greift die CRMA-Art.-28-Abs.-3-Datenträgerpflicht (erfordert enthaltenen Dauermagneten der
      Typen i–iv sowie das Nichtgreifen aller drei Ausnahmen)? -/
  crmaArt28DatentraegerAktiv : Ergebnis
  /-- Müssen bei bestehendem ESPR-Produktpass die CRMA-Art.-28-Abs.-4-Informationen gemäß
      **Art. 28 Abs. 6 CRMA** (knüpft an Produkte nach Abs. 3 an!) in diesen ESPR-Produktpass
      integriert werden? -/
  integrationInEsprDppPflichtigArt28Abs6 : Ergebnis
  /-- Mindestverfügbarkeitsdauer in Jahren nach CRMA Art. 28 Abs. 7 (`typischeLebensdauer + 10`) —
      strenger als ESPR Art. 9 Abs. 2 Buchst. i (bloße voraussichtliche Lebensdauer)! -/
  crmaArt28Abs7MindestJahre : Nat
  /-- Aufhebung RL 2009/125/EG ab `18. 7. 2024` (Art. 79 Abs. 1 ESPR) und Fortgeltung einer
      Alt-Durchführungsmaßnahme (`ESPR.altProduktRegimeGiltArt79Abs1b`). -/
  rl2009_125DurchEsprAufgehoben : Bool
  esprAltMassnahmeGiltFort : Bool
  /-- Konkretes Konformitätsbewertungsregime nach Art. 33 Abs. 2–3 CRMA i. V. m. Art. 79 Abs. 1,
      Abs. 3 und Anhang VIII ESPR (unterscheidet Übergangsfortgeltung von Anhang IV RL 2009/125/EG
      gegenüber Verweisumleitung auf **Anhang IV ESPR**!). -/
  konformitaetsRegimeArt33 : KonformitaetsRegimeArt33
deriving DecidableEq, Repr

theorem stichtagEsprAufhebung_konsistent :
    stichtagEsprAufhebungRL2009_125 = EuLawLean.ESPR.stichtagInkrafttreten := rfl

/-- Live-Brücke 2: Verbindet CRMA Art. 28/29/33 direkt mit `ESPR.esprAnwendbarArt1`,
    `ESPR.dppGrundkonform` und `ESPR.altProduktRegimeGiltArt79Abs1b` unter expliziter Übergabe
    aller Dauermagnet-Ausnahmen (`ausnahmen`; kein stilles `some false`!) sowie der ESPR-Art.-79-
    Übergangslage. -/
def pruefeCrmaEsprBruecke
    (esprGeltung : EuLawLean.ESPR.GeltungsLageArt1)
    (dppLage : EuLawLean.ESPR.DppKonformitaetsLage)
    (produkt : DauermagnetProdukt)
    (dvoArt28Abs2 : Option SekundaerrechtStand)
    (enthaeltDauermagnet : Option Bool)
    (ausnahmen : DauermagnetAusnahmeLage)
    (esprDppFuerProduktVorgeschrieben : Option Bool)
    (typischeLebensdauerJahre : Nat)
    (typgenehmigung2018_858Oder168_2013 : Bool)
    (art29Gilt : Ergebnis)
    (hatAltMassnahme2009_125 : Bool)
    (altMassnahmeAufgehoben : Bool)
    (esprUebergangsFortgeltungArt79Abs1 : Option Bool := none) : CrmaEsprBrueckeProfil :=
  let esprAnw := EuLawLean.ESPR.esprAnwendbarArt1 esprGeltung
  let dppOk := EuLawLean.ESPR.dppGrundkonform dppLage
  let etikett := art28EtikettPflichtig esprGeltung.stichtag produkt dvoArt28Abs2 ausnahmen
  let datentraeger :=
    art28DatentraegerPflichtig esprGeltung.stichtag produkt dvoArt28Abs2 enthaeltDauermagnet ausnahmen
  -- Art. 28 Abs. 6 knüpft ausdrücklich an die in Abs. 3 genannten Produkte (Datenträgerpflicht) an!
  let integration :=
    ergebnisUnd datentraeger (ergebnisUnd esprAnw (optionBoolZuErgebnis esprDppFuerProduktVorgeschrieben))
  let altGiltFort :=
    EuLawLean.ESPR.altProduktRegimeGiltArt79Abs1b hatAltMassnahme2009_125 altMassnahmeAufgehoben
  let art28Gilt := ergebnisOder etikett datentraeger
  let regimeArt33 :=
    bestimmeKonformitaetsRegimeArt33 esprGeltung.stichtag typgenehmigung2018_858Oder168_2013
      art28Gilt art29Gilt esprUebergangsFortgeltungArt79Abs1
  { esprAnwendbar := esprAnw
    esprDppGrundkonform := dppOk
    crmaArt28EtikettAktiv := etikett
    crmaArt28DatentraegerAktiv := datentraeger
    integrationInEsprDppPflichtigArt28Abs6 := integration
    crmaArt28Abs7MindestJahre := art28MindestVerfuegbarkeitJahre typischeLebensdauerJahre
    rl2009_125DurchEsprAufgehoben := decide (esprGeltung.stichtag ≥ EuLawLean.ESPR.stichtagInkrafttreten)
    esprAltMassnahmeGiltFort := altGiltFort
    konformitaetsRegimeArt33 := regimeArt33 }

/-- Nachweis sämtlicher Schnittstellen in Brücke 2 (am Beispiel einer Wärmepumpe mit 15 Jahren
    typischer Lebensdauer):
    1. Ohne gesetzliche Ausnahmen (`keineDauermagnetAusnahmeVorliegend`) gelten Etikett und
       Datenträger kumulativ, und ein ESPR-DPP muss die Art.-28-Abs.-4-Daten aufnehmen (mit
       CRMA-Aufbewahrung `15 + 10 = 25 Jahre`!).
    2. Ohne enthaltenen Magnet (`some false`) gilt das Etikett nach Abs. 1 (`.ja`), aber weder
       Datenträger (`.nein`) noch DPP-Integration (`.nein`); über Art. 28 Abs. 1 greift Art. 33
       weiterhin (`anhangIV_ESPR_viaArt79Abs3UndAnhangVIII`).
    3. Bei ungeklärten Ausnahmen (`{}`) bleiben Etikett, Datenträger, DPP-Integration und das
       Art.-33-Konformitätsregime ehrlich offen (`.offen` bzw. `.offenAnwendbarkeitArt28_29`).
    4. Bei spezifischer ESPR-Dauermagnet-Regelung (`vorrangigeEuHarmonisierung = some true`)
       verdrängt Art. 28 Abs. 8 CRMA den CRMA-Art. 28 (`.nein`, Konformitätsregime `.nichtErfasst`).
    5. Art. 33 Abs. 2 CRMA × Art. 79 Abs. 1/3 & Anhang VIII ESPR unterscheidet präzise zwischen
       Übergangsfortgeltung (`anhangIV_RL2009_125_uebergangArt79Abs1Espr`), Umleitung auf
       **Anhang IV ESPR** (`anhangIV_ESPR_viaArt79Abs3UndAnhangVIII`) und ungeklärter Übergangslage
       (`offenUebergangArt79Espr`). -/
theorem bruecke2_crma_espr_dpp_und_lex_specialis :
    let esprG : EuLawLean.ESPR.GeltungsLageArt1 :=
      { stichtag := 20280901
        kategorie := .physischeWare
        inVerkehrGebrachtOderInBetriebGenommen := true }
    let dpp : EuLawLean.ESPR.DppKonformitaetsLage :=
      { datentraegerUndEindeutigeProduktkennung := true
        offeneInteroperableStandardsOhneAnbieterbindung := true
        enthaeltPersonenbezogeneKundendaten := false
        ausdruecklicheDsgvoEinwilligung := none
        datenRichtigVollstaendigAktuell := some true
        sicherungskopieBeiUnabhaengigemDrittdienstleister := true
        verfuegbarkeitMindestensLebensdauerInsolvenzfest := some true }
    let dvo := some (SekundaerrechtStand.inKraftSeit 20260101)
    let pKumulativEspr := pruefeCrmaEsprBruecke esprG dpp .waermepumpe dvo (some true)
      keineDauermagnetAusnahmeVorliegend (some true) 15 false .nein false false (some false)
    let pUebergang := pruefeCrmaEsprBruecke esprG dpp .waermepumpe dvo (some true)
      keineDauermagnetAusnahmeVorliegend (some true) 15 false .nein true false (some true)
    let pUebergangOffen := pruefeCrmaEsprBruecke esprG dpp .waermepumpe dvo (some true)
      keineDauermagnetAusnahmeVorliegend (some true) 15 false .nein true false none
    let pOhneMagnet := pruefeCrmaEsprBruecke esprG dpp .waermepumpe dvo (some false)
      keineDauermagnetAusnahmeVorliegend (some true) 15 false .nein false false (some false)
    let pAusnahmenUnbekannt := pruefeCrmaEsprBruecke esprG dpp .waermepumpe dvo (some true)
      {} (some true) 15 false .nein false false (some false)
    let pLexSpecialis := pruefeCrmaEsprBruecke esprG dpp .waermepumpe dvo (some true)
      { keineDauermagnetAusnahmeVorliegend with vorrangigeEuHarmonisierung := some true }
      (some true) 15 false .nein true false (some true)
    pKumulativEspr.esprAnwendbar = .ja ∧
    pKumulativEspr.esprDppGrundkonform = .ja ∧
    pKumulativEspr.crmaArt28EtikettAktiv = .ja ∧
    pKumulativEspr.crmaArt28DatentraegerAktiv = .ja ∧
    pKumulativEspr.integrationInEsprDppPflichtigArt28Abs6 = .ja ∧
    pKumulativEspr.crmaArt28Abs7MindestJahre = 25 ∧
    pKumulativEspr.rl2009_125DurchEsprAufgehoben = true ∧
    pKumulativEspr.konformitaetsRegimeArt33 = .anhangIV_ESPR_viaArt79Abs3UndAnhangVIII ∧
    pUebergang.esprAltMassnahmeGiltFort = true ∧
    pUebergang.konformitaetsRegimeArt33 = .anhangIV_RL2009_125_uebergangArt79Abs1Espr ∧
    pUebergangOffen.konformitaetsRegimeArt33 = .offenUebergangArt79Espr ∧
    pOhneMagnet.crmaArt28EtikettAktiv = .ja ∧
    pOhneMagnet.crmaArt28DatentraegerAktiv = .nein ∧
    pOhneMagnet.integrationInEsprDppPflichtigArt28Abs6 = .nein ∧
    pOhneMagnet.konformitaetsRegimeArt33 = .anhangIV_ESPR_viaArt79Abs3UndAnhangVIII ∧
    pAusnahmenUnbekannt.crmaArt28EtikettAktiv = .offen ∧
    pAusnahmenUnbekannt.crmaArt28DatentraegerAktiv = .offen ∧
    pAusnahmenUnbekannt.integrationInEsprDppPflichtigArt28Abs6 = .offen ∧
    pAusnahmenUnbekannt.konformitaetsRegimeArt33 = .offenAnwendbarkeitArt28_29 ∧
    pLexSpecialis.crmaArt28EtikettAktiv = .nein ∧
    pLexSpecialis.crmaArt28DatentraegerAktiv = .nein ∧
    pLexSpecialis.konformitaetsRegimeArt33 = .nichtErfasst := by
  decide

/-! ## Brücke 3: CRMA × CSDDD (`EuLawLean.CSDDD.*`) -/

/-- Ergebnisprofil der Live-Brücke 3: Gegenüberstellung von CRMA Art. 24 (`> 500` Beschäftigte &
    `> 150 Mio. EUR` im Vorjahr, 14 Sektoren, mindestens alle 3 Jahre; Verwaltungsratsvorlage nur
    bei mitgliedstaatlichem Opt-in nach Art. 24 Abs. 6) mit CSDDD Art. 2 im Grundtatbestand für
    EU-Unternehmen in der geltenden Omnibus-I-Fassung (`> 5 000` & `> 1,5 Mrd. EUR`, allgemeine
    Geltung der Omnibus-I-Umsetzungsvorschriften ab `26. Juli 2029` nach Art. 4 RL (EU) 2026/470)
    und der Erstfassung 2024 (`> 1 000` & `> 450 Mio. EUR`, jeweils Zwei-Geschäftsjahres-Regel;
    Konzern-, Franchise- und Drittlandstatbestände gesondert zu prüfen). -/
structure CrmaCsdddSchwellenProfil where
  crmaArt24Pflichtig : Ergebnis
  csdddOmnibusI2026Erfasst : Ergebnis
  csdddErstfassung2024Erfasst : Ergebnis
  /-- Fällt das Unternehmen in die CRMA-Art.-24-Risikobewertung, aber **nicht** unter Omnibus-I-CSDDD? -/
  inCrmaAberAusserhalbOmnibusCsddd : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke 3: Ruft `risikobewertungPflichtigArt24` und `EuLawLean.CSDDD.faelltInGeltungsbereichArt2`
    mit synchronisierten Unternehmenskennzahlen auf. -/
def pruefeCrmaCsdddSchwellenKontrast
    (crmaSachv : RisikovorsorgeSachverhaltArt24)
    (csdddFall : EuLawLean.CSDDD.GeltungsFallArt2) : CrmaCsdddSchwellenProfil :=
  let crma := risikobewertungPflichtigArt24 crmaSachv
  let csdddNeu := EuLawLean.CSDDD.faelltInGeltungsbereichArt2 .omnibusI2026 csdddFall
  let csdddAlt := EuLawLean.CSDDD.faelltInGeltungsbereichArt2 .erstfassung2024 csdddFall
  { crmaArt24Pflichtig := crma
    csdddOmnibusI2026Erfasst := csdddNeu
    csdddErstfassung2024Erfasst := csdddAlt
    inCrmaAberAusserhalbOmnibusCsddd := ergebnisUnd crma (ergebnisNicht csdddNeu) }

/-- **Leitbeweis Brücke 3 (Mittelstands-Industrieunternehmen: `600` Beschäftigte, `200 Mio. EUR` Umsatz):**
    Ein EU-Hersteller strategischer Technologien (z. B. Batterien, Wärmepumpen oder Robotik) mit
    `600` Beschäftigten und `200 Mio. EUR` weltweitem Nettoumsatz fällt **in CRMA Art. 24 (`.ja`)**,
    aber **außerhalb von Omnibus-I-CSDDD (`.nein`)** und sogar **außerhalb der CSDDD-Erstfassung
    2024 (`.nein`)**! -/
theorem bruecke3_mittelstand_600_200Mio_inCRMA_ausserhalbCSDDD :
    let crmaS : RisikovorsorgeSachverhaltArt24 :=
      { datum := 20260601
        taetigInMitgliedstaat := some true
        beschaeftigteVorjahr := some 600
        weltweiterNettoumsatzVorjahrEur := some 200_000_000
        verwendetStrategischeRohstoffe := some true
        inArt24Sektorenliste := some true
        vomMitgliedstaatErmittelt := some true }
    let kj : EuLawLean.CSDDD.GeschaeftsjahrKennzahlen :=
      { einzelBeschaeftigte := some 600
        einzelNettoumsatzEur := some 200_000_000
        istObersteMuttergesellschaft := false
        franchiseBedingungenErfuellt := some false }
    let csdddF : EuLawLean.CSDDD.GeltungsFallArt2 :=
      { rechtsform := some .euAnhangIoderII
        gruendungsOrt := .mitgliedstaat .DE
        warBereitsErfasst := false
        vorvorJahr := kj
        vorJahr := kj }
    let p := pruefeCrmaCsdddSchwellenKontrast crmaS csdddF
    p.crmaArt24Pflichtig = .ja ∧
    p.csdddOmnibusI2026Erfasst = .nein ∧
    p.csdddErstfassung2024Erfasst = .nein ∧
    p.inCrmaAberAusserhalbOmnibusCsddd = .ja := by
  decide

/-- **Zweiter Kontrast Brücke 3 (`1 500` Beschäftigte, `600 Mio. EUR` Umsatz):**
    Fällt unter CRMA Art. 24 (`.ja`) und die historische CSDDD 2024 (`.ja`), wurde durch Omnibus I
    (`RL (EU) 2026/470`) aber aus der CSDDD herausgehoben (`.nein`), während CRMA Art. 24 unverändert
    weiter gilt! -/
theorem bruecke3_omnibus_schere_1500_600Mio :
    let crmaS : RisikovorsorgeSachverhaltArt24 :=
      { datum := 20260601
        taetigInMitgliedstaat := some true
        beschaeftigteVorjahr := some 1500
        weltweiterNettoumsatzVorjahrEur := some 600_000_000
        verwendetStrategischeRohstoffe := some true
        inArt24Sektorenliste := some true
        vomMitgliedstaatErmittelt := some true }
    let kj : EuLawLean.CSDDD.GeschaeftsjahrKennzahlen :=
      { einzelBeschaeftigte := some 1500
        einzelNettoumsatzEur := some 600_000_000
        istObersteMuttergesellschaft := false
        franchiseBedingungenErfuellt := some false }
    let csdddF : EuLawLean.CSDDD.GeltungsFallArt2 :=
      { rechtsform := some .euAnhangIoderII
        gruendungsOrt := .mitgliedstaat .DE
        warBereitsErfasst := false
        vorvorJahr := kj
        vorJahr := kj }
    let p := pruefeCrmaCsdddSchwellenKontrast crmaS csdddF
    p.crmaArt24Pflichtig = .ja ∧
    p.csdddErstfassung2024Erfasst = .ja ∧
    p.csdddOmnibusI2026Erfasst = .nein ∧
    p.inCrmaAberAusserhalbOmnibusCsddd = .ja := by
  decide

/-- **Gegenläufige Sektor-Asymmetrie Brücke 3 (`6 000` Beschäftigte, `2 Mrd. EUR` Umsatz außerhalb
    der 14 Art.-24-Sektoren):** Fällt unter Omnibus-I-CSDDD (`.ja`), aber **nicht** unter CRMA
    Art. 24 (`.nein`)! -/
theorem bruecke3_gegenrichtung_6000_2Mrd_ausserhalbArt24Sektoren :
    let crmaS : RisikovorsorgeSachverhaltArt24 :=
      { datum := 20260601
        taetigInMitgliedstaat := some true
        beschaeftigteVorjahr := some 6000
        weltweiterNettoumsatzVorjahrEur := some 2_000_000_000
        verwendetStrategischeRohstoffe := some true
        inArt24Sektorenliste := some false
        vomMitgliedstaatErmittelt := some false }
    let kj : EuLawLean.CSDDD.GeschaeftsjahrKennzahlen :=
      { einzelBeschaeftigte := some 6000
        einzelNettoumsatzEur := some 2_000_000_000
        istObersteMuttergesellschaft := false
        franchiseBedingungenErfuellt := some false }
    let csdddF : EuLawLean.CSDDD.GeltungsFallArt2 :=
      { rechtsform := some .euAnhangIoderII
        gruendungsOrt := .mitgliedstaat .DE
        warBereitsErfasst := false
        vorvorJahr := kj
        vorJahr := kj }
    let p := pruefeCrmaCsdddSchwellenKontrast crmaS csdddF
    p.crmaArt24Pflichtig = .nein ∧
    p.csdddOmnibusI2026Erfasst = .ja := by
  decide

/-! ## Brücke 4: CRMA × CER & NIS-2 (`EuLawLean.CER.*`, `EuLawLean.NIS2.*`) -/

/-- Ergebnisprofil der Live-Brücke 4: Eigenständigkeit von CRMA-Anerkennungsfähigkeit (Art. 6–7
    Abs. 8), erteiltem CRMA-Anerkennungsbeschluss (Art. 7 Abs. 9), Art.-10-Prioritätsstatus,
    CER-Einstufung als kritische Einrichtung (Art. 6 CER; ohne Bergbau-Sektor!) und
    NIS-2-Klassifikation (Art. 2–3 NIS-2). -/
structure CrmaCerNis2Profil where
  /-- Materielle und verfahrensrechtliche Anerkennungsfähigkeit nach CRMA Art. 6–7 Abs. 8. -/
  crmaAnerkennungZulaessigArt7 : Ergebnis
  /-- Erteilter Kommissionsbeschluss über die Anerkennung als strategisches Projekt nach
      **Art. 7 Abs. 9 CRMA** (allein dieser Beschluss begründet den Status als strategisches
      Projekt und öffnet Art. 10 Abs. 2!). -/
  crmaStrategischesProjektAnerkanntArt7Abs9 : Ergebnis
  crmaPrioritaetsStatusArt10 : Ergebnis
  cerKapitelIIErmittelbar : Ergebnis
  nis2EinrichtungsArt : EuLawLean.NIS2.EinrichtungsArt
  /-- Verleiht der CRMA-Status als strategisches Projekt automatisch CER- oder NIS-2-Status?
      Rechtlich stets `false` (strenge Trennung der Rechtsgrundlagen!). -/
  crmaStatusBegruendetAutomatischCerOderNis2 : Bool
deriving DecidableEq, Repr

/-- Live-Brücke 4: Prüft CRMA-Anerkennungsfähigkeit (Art. 7 Abs. 1–8 mit expliziter ÜLG-Lesart;
    vgl. Beschluss (EU) 2025/1174, ErwG 9), gesonderten Anerkennungsbeschluss (Art. 7 Abs. 9) und
    Art.-10-Prioritätsstatus (geknüpft an den erteilten Kommissionsbeschluss!) parallel zu
    `CER.kapitelGeltungsProfilCER` (sofern der Betreiber zusätzlich in einem der 11 CER-Sektoren
    tätig ist; bei reinem Bergbau ohne CER-Sektor ist `cerSachv = none` → `.nein`) sowie zu
    `NIS2.klassifiziereEinrichtung`. -/
def pruefeCrmaCerNis2Bruecke
    (lesartUelg : LesartArt7Abs8Uelg)
    (crmaProjekt : VerfahrensLageArt7)
    (kommissionsBeschlussArt7Abs9Erteilt : Option Bool)
    (umweltBedingungenArt10Erfuellt : Option Bool)
    (cerSachv : Option EuLawLean.CER.EinstufungsSachverhaltArt6)
    (nis2Sachv : EuLawLean.NIS2.GeltungsSachverhalt) : CrmaCerNis2Profil :=
  let zulaessig := anerkennungZulaessigArt7 lesartUelg crmaProjekt
  let anerkannt := optionBoolZuErgebnis kommissionsBeschlussArt7Abs9Erteilt
  -- Art. 10 Abs. 2 setzt den erteilten Kommissionsbeschluss nach Art. 7 Abs. 9 voraus,
  -- nicht bloß die materielle Anerkennungsfähigkeit des Antrags!
  let prio :=
    uebergeordnetesOeffentlichesInteresseArt10Abs2 kommissionsBeschlussArt7Abs9Erteilt
      crmaProjekt.kriterien.standort .ffhArt6Abs4 umweltBedingungenArt10Erfuellt
  let cerKapII :=
    match cerSachv with
    | none => .nein
    | some cs => (EuLawLean.CER.kapitelGeltungsProfilCER cs).kapitelIIUndErmittlungAnwendbar
  let nis2Art := EuLawLean.NIS2.klassifiziereEinrichtung nis2Sachv
  { crmaAnerkennungZulaessigArt7 := zulaessig
    crmaStrategischesProjektAnerkanntArt7Abs9 := anerkannt
    crmaPrioritaetsStatusArt10 := prio
    cerKapitelIIErmittelbar := cerKapII
    nis2EinrichtungsArt := nis2Art
    crmaStatusBegruendetAutomatischCerOderNis2 := false }

/-- Nachweis der strikten Trennung in Brücke 4:
    1. Ein durch Kommissionsbeschluss (Art. 7 Abs. 9) anerkanntes strategisches Lithium-
       Gewinnungsprojekt in der Union (reiner Bergbau) erhält CRMA-Projekt- und Art.-10-
       Prioritätsstatus (`.ja`), ist aber weder ein CER-Sektor (`.nein`) noch ein NIS-2-Sektor
       (`.nichtErfasst`).
    2. Betreibt ein größeres Industrieunternehmen hingegen zusätzlich Wasserstoff- oder
       Energieinfrastruktur (CER Sektor Energie) oder verarbeitendes Gewerbe nach NIS-2 Anhang II
       (`≥ 50` Beschäftigte), greifen CER bzw. NIS-2 eigenständig parallel, ohne dass der eine
       Status den anderen ersetzt!
    3. Gegenprobe: Ein vollständiger, materiell geeigneter EU-Antrag **ohne** Kommissionsbeschluss
       (`some false`) liefert `crmaAnerkennungZulaessigArt7 = .ja`, aber
       `crmaStrategischesProjektAnerkanntArt7Abs9 = .nein` und `crmaPrioritaetsStatusArt10 = .nein`
       (und bei `none` jeweils `.offen`); bei ÜLG-Projekten ohne ÜLG-Zustimmung divergieren die
       beiden `LesartArt7Abs8Uelg`-Lesarten. -/
theorem bruecke4_crma_cer_nis2_trennung_und_kumulation :
    let proj : VerfahrensLageArt7 :=
      { kriterien :=
          { standort := .union
            betrifftStrategischenRohstoffOderErsatz := some true
            bedeutenderBeitragVersorgungssicherheit := some true
            technischDurchfuehrbarUndVolumenSchaetzbar := some true
            nachhaltigDurchgefuehrt := some true
            grenzuebergreifendeVorteileEU := some true }
        antragVollstaendig := some true
        einspruchMitgliedstaat := some false }
    let projUelgOhneZustimmung : VerfahrensLageArt7 :=
      { kriterien :=
          { standort := .uelg
            betrifftStrategischenRohstoffOderErsatz := some true
            bedeutenderBeitragVersorgungssicherheit := some true
            technischDurchfuehrbarUndVolumenSchaetzbar := some true
            nachhaltigDurchgefuehrt := some true }
        antragVollstaendig := some true
        ausdruecklicheGenehmigungGastgebiet := some false }
    let uDaten : EuLawLean.NIS2.UnternehmensDaten :=
      { beschaeftigte := 300
        jahresumsatzEuro := 120_000_000
        jahresbilanzsummeEuro := 90_000_000
        oeffentlicheBeteiligungMind25Prozent := false
        aggregierteKlasseMitPartnern := some none
        mitgliedstaatWendetUnabhaengigkeitErwG16An := some false }
    let nis2Bergbau : EuLawLean.NIS2.GeltungsSachverhalt :=
      { datum := 20260601
        rolle := .keinNis2Sektor
        groessenDaten := some uDaten
        erbringtDiensteOderTaetigkeitInUnion := some true
        istJustizParlamentOderZentralbank := some false
        oeffentlicheVerwaltungSicherheitVerteidigungStrafverfolgung := some false
        nationaleAusnahmeSicherheitArt2Abs8 := some .keine
        doraArt2Abs4NationalAusgenommen := some false
        istKritischeEinrichtungCER := some false
        einstufungArt2Abs2BbisE := some .nichtEingestuft
        altBetreiberWesentlicherDiensteArt3Abs1g := some false
        mitgliedstaatNutztOptInArt2Abs5 := some false }
    let nis2Verarbeitung : EuLawLean.NIS2.GeltungsSachverhalt :=
      { nis2Bergbau with rolle := .sonstigeAnhangII .verarbeitendesGewerbe }
    let cerEnergie : EuLawLean.CER.EinstufungsSachverhaltArt6 :=
      { stichtag := 20260717
        umgesetzt := some true
        sektor := .energie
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
            teilAusnahmeUmfangArt1Abs7 :=
              { artikel11Ausgenommen := some false
                kapitelIIIAusgenommen := some false
                kapitelIVAusgenommen := some false
                kapitelVIAusgenommen := some false }
            sektoraleAnhangsAusnahmeGreift := some false
            nationaleVerschaerfungArt8Satz2 := some false } }
    let pBergbau := pruefeCrmaCerNis2Bruecke .analogAusdruecklicheUelgGenehmigung proj
      (some true) (some true) none nis2Bergbau
    let pOhneBeschluss := pruefeCrmaCerNis2Bruecke .analogAusdruecklicheUelgGenehmigung proj
      (some false) (some true) none nis2Bergbau
    let pBeschlussOffen := pruefeCrmaCerNis2Bruecke .analogAusdruecklicheUelgGenehmigung proj
      none (some true) none nis2Bergbau
    let pUelgWortlaut := pruefeCrmaCerNis2Bruecke .wortlautKeineUelgGenehmigungspflicht
      projUelgOhneZustimmung none (some true) none nis2Bergbau
    let pUelgAnalog := pruefeCrmaCerNis2Bruecke .analogAusdruecklicheUelgGenehmigung
      projUelgOhneZustimmung none (some true) none nis2Bergbau
    let pKombi := pruefeCrmaCerNis2Bruecke .analogAusdruecklicheUelgGenehmigung proj
      (some true) (some true) (some cerEnergie) nis2Verarbeitung
    pBergbau.crmaAnerkennungZulaessigArt7 = .ja ∧
    pBergbau.crmaStrategischesProjektAnerkanntArt7Abs9 = .ja ∧
    pBergbau.crmaPrioritaetsStatusArt10 = .ja ∧
    pBergbau.cerKapitelIIErmittelbar = .nein ∧
    pBergbau.nis2EinrichtungsArt = .nichtErfasst ∧
    pOhneBeschluss.crmaAnerkennungZulaessigArt7 = .ja ∧
    pOhneBeschluss.crmaStrategischesProjektAnerkanntArt7Abs9 = .nein ∧
    pOhneBeschluss.crmaPrioritaetsStatusArt10 = .nein ∧
    pBeschlussOffen.crmaAnerkennungZulaessigArt7 = .ja ∧
    pBeschlussOffen.crmaStrategischesProjektAnerkanntArt7Abs9 = .offen ∧
    pBeschlussOffen.crmaPrioritaetsStatusArt10 = .offen ∧
    pUelgWortlaut.crmaAnerkennungZulaessigArt7 = .ja ∧
    pUelgAnalog.crmaAnerkennungZulaessigArt7 = .nein ∧
    pKombi.cerKapitelIIErmittelbar = .ja ∧
    pKombi.nis2EinrichtungsArt = .wichtig := by
  decide

/-! ## Brücke 5: CRMA × Hinweisgeber-RL & DSGVO (`EuLawLean.Hinweisgeber.*`, `EuLawLean.DSGVO.*`) -/

/-- Textgeprüfter Befund gegen `02019L1937-20241230`: `VO (EU) 2024/1252` (CRMA-VO) ist **nicht**
    namentlich im Anhang I der Hinweisgeber-RL (EU) 2019/1937 aufgeführt. -/
def crmaDirektImHinweisgeberAnhangI : Bool := false

/-- Normbereich der gemeldeten CRMA-Verletzung für die sachliche Einordnung unter
    RL (EU) 2019/1937. -/
inductive CrmaMeldeGegenstand where
  /-- **Art. 28 oder 29 CRMA** (hergestellte Dauermagnet-Produkte): durch **Art. 43 Nr. 2 CRMA**
      in **Anhang I Nr. 71 VO (EU) 2019/1020** eingefügt und damit über den dynamischen Verweis in
      **Anhang Teil I.C Nr. 1 Ziff. ii RL (EU) 2019/1937** (*„hergestellte Produkte“*) unionsrechtlich
      erfasst! -/
  | produktAnforderungArt28_29ViaVo2019_1020
  /-- **Art. 31 CRMA** (Erklärung zum ökologischen Fußabdruck kritischer Rohstoffe): steht zwar
      ebenfalls in **Anhang I Nr. 71 VO (EU) 2019/1020**, doch erfasst **Anhang Teil I.C Nr. 1
      Ziff. ii RL (EU) 2019/1937** dem Wortlaut nach *„hergestellte Produkte“* mit eigenen Ausnahmen.
      Bei unverarbeiteten kritischen Rohstoffen ist daher gesondert zu prüfen, ob der Gegenstand
      unter Anhang Teil I.C Nr. 1 Ziff. ii fällt (`alsHergestelltesProduktOhneAusnahme = none`
      liefert ohne nationale Ausdehnung ehrlich `.offen`). -/
  | rohstoffFussabdruckArt31ViaVo2019_1020 (alsHergestelltesProduktOhneAusnahme : Option Bool := none)
  /-- Paralleler Umwelt- oder Abfallrechtsverstoß (z. B. `RL 2008/98/EG` nach Anhang Teil I.E.3.i oder
      `RL 2008/99/EG` nach Teil I.E.1 oder `CSDDD` nach Teil I.E.2.vii). -/
  | parallelerUmweltOderAbfallAnhangAkt
  /-- **Art. 2 Abs. 1 Buchst. b RL 2019/1937** (finanzielle Interessen der Union nach Art. 325 AEUV,
      z. B. Betrug bei EU-, EIB- oder Global-Gateway-Förderung eines strategischen Projekts). -/
  | euFinanzielleInteressenArt2Abs1b
  /-- **Art. 2 Abs. 1 Buchst. c RL 2019/1937** (Binnenmarkt / Wettbewerb / Beihilfen, z. B.
      Kartellverstoß im Rahmen der gemeinsamen Beschaffung nach Art. 25 Abs. 5 CRMA). -/
  | binnenmarktWettbewerbBeihilfenArt2Abs1c
  /-- Rein CRMA-spezifischer Verstoß ohne Anhang-I-Brücke (z. B. Art. 24 Unternehmensrisiko-
      bewertung, Art. 8 Projektberichterstattung, Art. 27 mineralische Abfälle ohne RL 2008/98). -/
  | reinCrmaSpezifischOhneAnhangBruecke
deriving DecidableEq, Repr

/-- Abbildung eines geklärten CRMA-Meldegegenstands auf `Hinweisgeber.SachbereichArt2`. -/
def crmaMeldeGegenstandZuHinweisgeberBereich :
    CrmaMeldeGegenstand → Option EuLawLean.Hinweisgeber.SachbereichArt2
  | .produktAnforderungArt28_29ViaVo2019_1020 =>
    some (.anhangRechtsakt .produktsicherheitUndKonformitaet)
  | .rohstoffFussabdruckArt31ViaVo2019_1020 (some true) =>
    some (.anhangRechtsakt .produktsicherheitUndKonformitaet)
  | .rohstoffFussabdruckArt31ViaVo2019_1020 (some false) =>
    some .nichtInArt2Abs1
  | .rohstoffFussabdruckArt31ViaVo2019_1020 none =>
    none
  | .parallelerUmweltOderAbfallAnhangAkt =>
    some (.anhangRechtsakt .umweltschutz)
  | .euFinanzielleInteressenArt2Abs1b =>
    some .finanzielleInteressenArt325
  | .binnenmarktWettbewerbBeihilfenArt2Abs1c =>
    some .binnenmarktWettbewerbBeihilfenKSt
  | .reinCrmaSpezifischOhneAnhangBruecke =>
    some .nichtInArt2Abs1

/-- Ergebnisprofil der Live-Brücke 5A (CRMA × Hinweisgeber-RL): trennt objektiv-sachlichen
    Anwendungsbereich (Art. 2), primäre vs. mittelbare Rolle (Art. 4 Abs. 1–3 vs. abgeleiteter
    Kapitel-VI-Schutz nach Art. 4 Abs. 4 für Mittler, verbundene Dritte und verbundene juristische
    Personen) und ex-ante-Schutzvoraussetzungen (Art. 6 Abs. 1 Buchst. a–b). -/
structure CrmaHinweisgeberProfil where
  /-- Objektiver sachlicher Anwendungsbereich nach `Hinweisgeber.sachlichErfasstArt2`. -/
  objektivSachlichErfasstArt2 : Ergebnis
  /-- Ist die meldende Person eine primäre Hinweisgeberkategorie nach Art. 4 Abs. 1–3? -/
  istPrimaererHinweisgeberArt4 : Bool
  /-- Kommt die Person gemäß **Art. 4 Abs. 4** für abgeleiteten Kapitel-VI-Schutz in Betracht
      (Mittler, verbundener Dritter oder `verbundeneJuristischePerson` — kein eigenständiger
      Primärschutz nach Art. 6 Abs. 1 ohne primären Hinweisgeber!)? -/
  istNurMittelbarGeschuetztArt4Abs4 : Bool
  /-- Ex-ante-Primärschutz nach Art. 4 Abs. 1–3 i. V. m. `Hinweisgeber.anwendbarNachArt3` und
      `Hinweisgeber.schutzAnspruchArt6Abs1` (streng getrennt vom objektiven Anwendungsbereich!). -/
  exAntePrimaerSchutzArt6Abs1 : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke 5A: Prüft Hinweisgeberschutz bei CRMA-Meldungen über `Hinweisgeber.sachlichErfasstArt2`,
    `Hinweisgeber.anwendbarNachArt3`, `Hinweisgeber.istPrimaererHinweisgeberArt4`,
    `Hinweisgeber.istMittelbarGeschuetztArt4Abs4` und `Hinweisgeber.schutzAnspruchArt6Abs1`. -/
def pruefeCrmaHinweisgeberSchutz
    (gegenstand : CrmaMeldeGegenstand)
    (nationaleAusdehnungArt2Abs2 : Option Bool)
    (art3Lage : EuLawLean.Hinweisgeber.VorrangUndAusschlussLageArt3)
    (person : EuLawLean.Hinweisgeber.PersonenKategorieArt4)
    (beruflicherKontext : Option Bool)
    (schutzLage : EuLawLean.Hinweisgeber.SchutzLageArt6) : CrmaHinweisgeberProfil :=
  let sachlich :=
    match crmaMeldeGegenstandZuHinweisgeberBereich gegenstand with
    | some bereich =>
      EuLawLean.Hinweisgeber.sachlichErfasstArt2 bereich nationaleAusdehnungArt2Abs2
    | none =>
      -- Ungeklärter Art.-31-Rohstofffall (Anhang Teil I.C Nr. 1 Ziff. ii „hergestellte Produkte“):
      -- unionsrechtlich `.offen`, bei nationaler Ausdehnung (`some true`) gleichwohl `.ja`.
      ergebnisOder .offen (optionBoolZuErgebnis nationaleAusdehnungArt2Abs2)
  let art3Ok := EuLawLean.Hinweisgeber.anwendbarNachArt3 art3Lage
  let primaer := EuLawLean.Hinweisgeber.istPrimaererHinweisgeberArt4 person
  let mittelbar := EuLawLean.Hinweisgeber.istMittelbarGeschuetztArt4Abs4 person
  let art6 := EuLawLean.Hinweisgeber.schutzAnspruchArt6Abs1 schutzLage
  -- Ex-ante-Primärschutz verlangt primäre Hinweisgeberrolle (Art. 4 Abs. 1–3), beruflichen
  -- Kontext, keinen Art.-3-Ausschluss und Art. 6 Abs. 1 Buchst. a–b (hinreichender Grund ex ante!):
  let primaerSchutz :=
    ergebnisUnd (boolZuErgebnis primaer)
      (ergebnisUnd (optionBoolZuErgebnis beruflicherKontext)
        (ergebnisUnd art3Ok art6))
  { objektivSachlichErfasstArt2 := sachlich
    istPrimaererHinweisgeberArt4 := primaer
    istNurMittelbarGeschuetztArt4Abs4 := mittelbar
    exAntePrimaerSchutzArt6Abs1 := primaerSchutz }

/-- Nachweis der differenzierten Abgrenzung sowie der Rollen- und Ex-ante-Trennung in Brücke 5A:
    1. Eine Meldung über Verstöße gegen **Art. 28/29 CRMA** (hergestellte Dauermagnet-Produkte)
       fällt mittelbar über **Anhang Teil I.C Nr. 1 Ziff. ii RL 2019/1937 → Anhang I Nr. 71
       VO (EU) 2019/1020** (Art. 43 Nr. 2 CRMA) unionsrechtlich in den sachlichen Anwendungsbereich (`.ja`).
    2. Für **Art. 31 CRMA** (unverarbeitete kritische Rohstoffe) bleibt der Verweisweg über
       *„hergestellte Produkte“* ohne gesonderte Klärung offen (`.offen`), verneint bei `some false`
       (`.nein`) und bejaht bei `some true` (`.ja`).
    3. Eine rein CRMA-spezifische Art.-24-Meldung liegt ohne nationale Ausdehnung (`.nein`)
       objektiv außerhalb von Art. 2 Abs. 1, bleibt aber bei gutgläubiger ex-ante-Annahme
       (`hinreichenderGrundAnwendungsbereich = some true`) für einen primären Hinweisgeber
       nach Art. 6 Abs. 1 geschützt (`.ja`), während ein Mittler oder eine
       `verbundeneJuristischePerson` (`Art. 4 Abs. 4`) keinen eigenständigen Primärschutz (`.nein`),
       sondern nur abgeleiteten Kapitel-VI-Schutz (`istNurMittelbarGeschuetztArt4Abs4 = true`) genießt! -/
theorem bruecke5a_crma_hinweisgeber_zweistufigkeit_und_rollen :
    let art3 := EuLawLean.Hinweisgeber.keineAusschluesseArt3
    let gutglaeubig : EuLawLean.Hinweisgeber.SchutzLageArt6 :=
      { hinreichenderGrundWahrheit := some true
        hinreichenderGrundAnwendungsbereich := some true
        meldeweg := .externArt10
        wegVoraussetzungenErfuellt := .ja }
    let pProdukt := pruefeCrmaHinweisgeberSchutz .produktAnforderungArt28_29ViaVo2019_1020
      (some false) art3 .arbeitnehmerArt45AEUV (some true) gutglaeubig
    let pArt31Offen := pruefeCrmaHinweisgeberSchutz (.rohstoffFussabdruckArt31ViaVo2019_1020 none)
      (some false) art3 .arbeitnehmerArt45AEUV (some true) gutglaeubig
    let pArt31UnverarbeitetNein := pruefeCrmaHinweisgeberSchutz
      (.rohstoffFussabdruckArt31ViaVo2019_1020 (some false))
      (some false) art3 .arbeitnehmerArt45AEUV (some true) gutglaeubig
    let pArt24Primaer := pruefeCrmaHinweisgeberSchutz .reinCrmaSpezifischOhneAnhangBruecke
      (some false) art3 .arbeitnehmerArt45AEUV (some true) gutglaeubig
    let pArt24Mittler := pruefeCrmaHinweisgeberSchutz .reinCrmaSpezifischOhneAnhangBruecke
      (some true) art3 .mittler (some true) gutglaeubig
    let pVerbJurPerson := pruefeCrmaHinweisgeberSchutz .produktAnforderungArt28_29ViaVo2019_1020
      (some false) art3 .verbundeneJuristischePerson (some true) gutglaeubig
    crmaDirektImHinweisgeberAnhangI = false ∧
    pProdukt.objektivSachlichErfasstArt2 = .ja ∧
    pArt31Offen.objektivSachlichErfasstArt2 = .offen ∧
    pArt31UnverarbeitetNein.objektivSachlichErfasstArt2 = .nein ∧
    pArt24Primaer.objektivSachlichErfasstArt2 = .nein ∧
    pArt24Primaer.exAntePrimaerSchutzArt6Abs1 = .ja ∧
    pArt24Mittler.istNurMittelbarGeschuetztArt4Abs4 = true ∧
    pArt24Mittler.exAntePrimaerSchutzArt6Abs1 = .nein ∧
    pVerbJurPerson.istNurMittelbarGeschuetztArt4Abs4 = true ∧
    pVerbJurPerson.exAntePrimaerSchutzArt6Abs1 = .nein := by
  decide

/-- Live-Brücke 5B (CRMA Art. 8 Abs. 5, 24, 28 Abs. 7, 46 × DSGVO Art. 17):
    Prüft den Löschungsanspruch nach `DSGVO.art17LoeschungAnspruch` für personenbezogene Daten
    (z. B. verantwortliche Kontaktpersonen nach Art. 28 Abs. 4 Buchst. a / Abs. 7 oder
    Ansprechpartner in Unterlagen nach Art. 24, 45 und 46) unter strikter Trennung von:
    * **Art. 17 Abs. 1 Buchst. a** (`zweckEntfallenArt17Abs1a`),
    * **Art. 17 Abs. 3 Buchst. b** (`crmaGesetzlicheAufbewahrungAktivArt17Abs3b`, z. B. laufende
      `Lebensdauer + 10 Jahre`-Verfügbarkeitspflicht nach Art. 28 Abs. 7 CRMA; Art. 46 CRMA ist
      dagegen eine Vertraulichkeits- und Zweckbindungsvorschrift und begründet für sich keine
      gesetzliche Aufbewahrungsfrist),
    * **Art. 17 Abs. 3 Buchst. e** (`rechtsanspruecheErforderlichArt17Abs3e`). -/
def pruefeCrmaDsgvoLoeschungArt17
    (zweckEntfallenArt17Abs1a : Ergebnis)
    (crmaGesetzlicheAufbewahrungAktivArt17Abs3b : Ergebnis)
    (rechtsanspruecheErforderlichArt17Abs3e : Ergebnis) : Ergebnis :=
  let gesperrtDurchAbs3b :=
    EuLawLean.DSGVO.art17LoeschungAnspruch
      { grund := some .nichtMehrNotwendig
        grundErfuellt := zweckEntfallenArt17Abs1a
        ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe
        ausnahmeErforderlich := crmaGesetzlicheAufbewahrungAktivArt17Abs3b }
  let gesperrtDurchAbs3e :=
    EuLawLean.DSGVO.art17LoeschungAnspruch
      { grund := some .nichtMehrNotwendig
        grundErfuellt := zweckEntfallenArt17Abs1a
        ausnahme := some .rechtsansprueche
        ausnahmeErforderlich := rechtsanspruecheErforderlichArt17Abs3e }
  ergebnisUnd gesperrtDurchAbs3b gesperrtDurchAbs3e

/-- Nachweis der strikten Trennung von Art. 17 Abs. 1 Buchst. a, Abs. 3 Buchst. b und Abs. 3
    Buchst. e DSGVO im CRMA-Kontext:
    1. Bei laufender CRMA-Aufbewahrungspflicht (`Art. 17 Abs. 3 Buchst. b = .ja`, z. B. während
       der `Lebensdauer + 10 Jahre`-Frist nach Art. 28 Abs. 7 CRMA) ist die Löschung gesperrt (`.nein`),
       selbst wenn der Primärzweck entfallen ist.
    2. Nach Ablauf der CRMA-Pflicht (`Abs. 3 Buchst. b = .nein`) und Wegfall des Zwecks
       (`Abs. 1 Buchst. a = .ja`) ohne Rechtsansprüche (`Abs. 3 Buchst. e = .nein`) besteht der
       Löschungsanspruch (`.ja`).
    3. Bleiben Rechtsansprüche (`Abs. 3 Buchst. e`) ungeklärt (`.offen`), bleibt das Ergebnis
       ehrlich `.offen` — Zweckwegfall überspielt Art. 17 Abs. 3 nicht! -/
theorem bruecke5b_crma_dsgvo_art17_trennung :
    pruefeCrmaDsgvoLoeschungArt17 .ja .ja .nein = .nein ∧
    pruefeCrmaDsgvoLoeschungArt17 .ja .nein .nein = .ja ∧
    pruefeCrmaDsgvoLoeschungArt17 .ja .nein .offen = .offen ∧
    pruefeCrmaDsgvoLoeschungArt17 .nein .nein .nein = .nein := by
  decide

/-- Monotonie von `pruefeCrmaDsgvoLoeschungArt17` in allen drei Kleene-Argumenten. -/
theorem pruefeCrmaDsgvoLoeschungArt17_monoton
    {z₁ z₂ b₁ b₂ e₁ e₂ : Ergebnis}
    (hz : ergebnisInfoLe z₁ z₂) (hb : ergebnisInfoLe b₁ b₂) (he : ergebnisInfoLe e₁ e₂) :
    ergebnisInfoLe (pruefeCrmaDsgvoLoeschungArt17 z₁ b₁ e₁)
      (pruefeCrmaDsgvoLoeschungArt17 z₂ b₂ e₂) := by
  have h1 : ∀ a b, EuLawLean.DSGVO.undErgebnis a b = ergebnisUnd a b := by
    intro a b; cases a <;> cases b <;> rfl
  have h2 : ∀ a, EuLawLean.DSGVO.nichtErgebnis a = ergebnisNicht a := by
    intro a; cases a <;> rfl
  unfold pruefeCrmaDsgvoLoeschungArt17 EuLawLean.DSGVO.art17LoeschungAnspruch
  dsimp only
  rw [h1, h1, h2, h2]
  exact ergebnisUnd_monoton
    (ergebnisUnd_monoton hz (ergebnisNicht_monoton hb))
    (ergebnisUnd_monoton hz (ergebnisNicht_monoton he))

/-! ## Gesamt-Stichtagschronologie der CRMA-VO (2024–2031, geltende konsolidierte Fassung) -/

/-- Vollständige, chronologisch sortierte Meilensteinliste der CRMA-VO (VO (EU) 2024/1252 in
    konsolidierter Fassung inkl. Berichtigung `R(01)` und DVO (EU) 2025/2194 & 2026/1116). -/
def gesamtStichtagsChronologieCRMA : List (DatumZahl × String) :=
  [ (stichtagInkrafttreten, "Art. 49 Abs. 1: Inkrafttreten VO (EU) 2024/1252 (23. 5. 2024)"),
    (stichtagBefugnisuebertragung, "Art. 38 Abs. 2: Beginn 8-Jahres-Befugnisübertragung (24. 6. 2024)"),
    (stichtagErsterProjektStichtag, "Art. 7 Abs. 3: Spätester erster Stichtag strategische Projekte (24. 8. 2024)"),
    (stichtagAntragsvorlageDvoGesetz, "Art. 7 Abs. 2: Gesetzliche Frist Antragsvorlage-DVO (24. 11. 2024)"),
    (stichtagZentraleAnlaufstelleArt9, "Art. 9 Abs. 1: Einrichtung zentrale Anlaufstellen (24. 2. 2025)"),
    (stichtagExplorationUndArt24Ermittlung, "Art. 19 Abs. 1, 24 Abs. 1, 26 Abs. 7, 44 Abs. 4 (24. 5. 2025)"),
    (stichtagAntragsvorlageDvoGeltung, "DVO (EU) 2025/2194 Art. 2: Geltung Antragsvorlage (18. 11. 2025)"),
    (stichtagSechsFristenR01 .konsolidiertNachR01, "Berichtigung R(01): 6 Fristen Art. 27(6)/(7a), 28(2), 31(2), 44(1), 47 (24. 11. 2025)"),
    (stichtagVorraeteUndRezyklatDelVOUndProben, "Art. 16(2), 23(1), 27(7b), 29(2), 45(1) (24. 5. 2026)"),
    (stichtagKreislaufListeDvoInkrafttreten, "DVO (EU) 2026/1116 Art. 2: Inkrafttreten Kreislaufliste (16. 6. 2026)"),
    (stichtagMineralischeAbfaelleBetreiber, "Art. 27 Abs. 3: Wirtschaftliche Bewertung aktiver Betreiber (24. 11. 2026)"),
    (stichtagRecyclingRichtwerteDelVO, "Art. 5 Abs. 3: DelVO Abfallstrom-Recyclingrichtwerte (1. 1. 2027)"),
    (stichtagMineralischeAbfaelleDetailProben, "Art. 27 Abs. 7 Buchst. c: Kernprotokollierung stillgelegter Anlagen (24. 3. 2027)"),
    (stichtagListenPruefungUndRezyklatFruehestens, "Art. 3(3), 4(3), 27(6), 29(1) früh., 30(1), 44(2) (24. 5. 2027)"),
    (stichtagMineralischeAbfaelleMassnahmen, "Art. 27 Abs. 5: Nationale Verwertungsmaßnahmen mineralische Abfälle (24. 11. 2027)"),
    (stichtagNationaleKreislaufProgramme, "Art. 26 Abs. 1 i. V. m. DVO (EU) 2026/1116: Nationale Kreislaufprogramme (16. 6. 2028)"),
    (stichtagDauermagneteSondergruppen, "Art. 28(10), 48(1), 49(2) n. F.: Sondergruppen, Bewertung, Art. 40/41 (24. 5. 2029)"),
    (stichtagRichtwerte2030, "Art. 5 Abs. 1: 2030-Richtwerte (31. 12. 2030)"),
    (stichtagMindestRezyklatDelVO, "Art. 29 Abs. 3: Spätester Erlass Mindest-Rezyklatanteile Dauermagnete (31. 12. 2031)") ]

theorem gesamtStichtagsChronologieCRMA_laenge :
    gesamtStichtagsChronologieCRMA.length = 19 := rfl

theorem gesamtStichtagsChronologieCRMA_streng_aufsteigend :
    (gesamtStichtagsChronologieCRMA.map Prod.fst).Pairwise (· < ·) := by
  decide

end EuLawLean.CRMA
