import EuLawLean.CER.GeltungSektorenUndEinstufung
import EuLawLean.CER.ResilienzpflichtenVorfallUndAufsicht
import EuLawLean.NIS2.GeltungUndEinrichtungen
import EuLawLean.NIS2.RisikoUndMeldepflichten
import EuLawLean.DORA.GeltungUndVerhaeltnismaessigkeit
import EuLawLean.DORA.RisikoUndVorfallmeldung
import EuLawLean.OpenData.GeltungVerfahrenUndAusnahmen
import EuLawLean.AIAct.GeltungUndVerbote
import EuLawLean.AIAct.HochrisikoUndGPAI
import EuLawLean.DSGVO.Betroffenenrechte
import EuLawLean.Hinweisgeber.GeltungUndAnwendungsbereich
import EuLawLean.Hinweisgeber.SchutzUndCrossActBruecken

/-!
# CER-Richtlinie (RL (EU) 2022/2557): Fünf Live-Cross-Act-Brücken und Gesamt-Stichtagschronologie (2023–2029)

Rechtsakte und Fassungen:
* **Richtlinie (EU) 2022/2557 (CER-Richtlinie)**, Amtsblatt vom 27. 12. 2022 (`32022L2557`),
  und **Delegierte Verordnung (EU) 2023/2450**, Amtsblatt vom 30. 10. 2023 (`32023R2450`).
* **Richtlinie (EU) 2022/2555 (NIS-2-Richtlinie)**, konsolidierte Fassung vom 27. 12. 2022
  (`02022L2555-20221227`).
* **Verordnung (EU) 2022/2554 (DORA)**, konsolidierte Fassung vom 27. 12. 2022
  (`02022R2554-20221227`).
* **Richtlinie (EU) 2019/1024 (Open-Data-RL)**, Amtsblatt vom 26. 6. 2019 (`32019L1024`).
* **Verordnung (EU) 2024/1689 (KI-VO / AI Act)**, konsolidierte Fassung vom 27. 7. 2026
  (`02024R1689-20260727`).
* **Verordnung (EU) 2016/679 (DSGVO)**, konsolidierte Fassung vom 4. 5. 2016
  (`02016R0679-20160504`).
* **Richtlinie (EU) 2019/1937 (Hinweisgeber-RL)**, konsolidierte Fassung vom 30. 12. 2024
  (`02019L1937-20241230`, Erwägungsgründe aus Erstfassung `32019L1937`).

Modellierte fünf Live-Cross-Act-Brücken (mit direkten Funktionsaufrufen in die importierten Pakete
und strenger Kleene-Informationsmonotonie `ergebnisInfoLe` ohne pauschale Hüllen):
1. **Brücke 1 — CER × NIS-2 (`EuLawLean.NIS2.GeltungUndEinrichtungen`,
   `EuLawLean.NIS2.RisikoUndMeldepflichten`):**
   * Automatische Einstufung jeder CER-kritischen Einrichtung als `.wesentlich` unter NIS-2
     unabhängig von ihrer Größe (`Art. 2 Abs. 3 & Art. 3 Abs. 1 Buchst. f NIS-2`, synchronisiert
     über `NIS2.klassifiziereEinrichtung`) vs. `Art. 8 CER`-Freistellung der digitalen Infrastruktur
     (Kapitel II CER bleibt aktiv, Art. 11 und Kapitel III, IV, VI CER entfallen).
   * Fristenvergleich der Vorfallmeldung: `CER Art. 15` (`24 h` mit operativer Unmöglichkeit, keine
     `72 h`-Stufe, `1 Monat` ausführlicher Bericht) vs. `NIS-2 Art. 23 Abs. 4` (`24 h` ohne operative
     Ausnahme, `72 h` bzw. `24 h` für Vertrauensdiensteanbieter, `1 Monat` Abschlussbericht über
     `NIS2.meldestufeEingehaltenArt23`).
   * Zeitachsen-Asymmetrie zwischen NIS-2 (`18. 10. 2024`, Listenfrist `17. 4. 2025`, ohne
     10-Monats-Anlauf) und CER (`17. 7. 2026` Ermittlung, `9`-Monats-Erstbewertung Art. 12 Abs. 1,
     `10`-Monats-Anlauf Kapitel III nach Art. 6 Abs. 3 UAbs. 2).
2. **Brücke 2 — CER × DORA (`EuLawLean.DORA.GeltungUndVerhaeltnismaessigkeit`,
   `EuLawLean.DORA.RisikoUndVorfallmeldung`):**
   * Unbedingte sektorale Freistellung der Sektoren Nr. 3 (Bankwesen) und Nr. 4
     (Finanzmarktinfrastrukturen) von Art. 11 und Kap. III, IV, VI CER durch **Art. 8 CER** — im
     Unterschied zu **Art. 4 Abs. 1 Satz 2 NIS-2** ohne unionsrechtliche Auffangklausel bei
     DORA-Ausnahmen!
   * Direkter Live-Aufruf von `DORA.doraAnwendbar`, `DORA.ausnahmeArt2Abs3`, `DORA.ausnahmeArt2Abs4`,
     `DORA.verhaeltnisZuNis2` und `DORA.meldeFristEingehaltenArt19Abs4`:
     - Reguläre Banken, Handelsplätze und CCPs: DORA greift als *lex specialis*, CER-Kap. III–VI
       durch Art. 8 ausgeschlossen.
     - Postgiroämter (**Art. 2 Abs. 3 Buchst. f DORA**): weder DORA noch CER-Kap. III–VI, jedoch
       Fortgeltung von NIS-2 nach Art. 4 Abs. 1 Satz 2 NIS-2.
     - National nach **Art. 2 Abs. 4 DORA** ausgenommene CRD-Art.-2-Abs.-5-Nr.-4–23-Institute:
       **Dreifach-Freistellung** auf Unionsebene — weder DORA (`Art. 2 Abs. 4 DORA`) noch NIS-2
       (`Art. 2 Abs. 10 NIS-2`) noch CER-Kap. III, IV, VI (`Art. 8 CER`) greifen; allein
       fakultatives nationales Recht nach Art. 8 Satz 2 CER bleibt möglich.
3. **Brücke 3 — CER × Open Data (`EuLawLean.OpenData.GeltungVerfahrenUndAusnahmen`):**
   * Aufhebung der `RL 2008/114/EG` zum `18. 10. 2024` mit pauschaler Bezugnahme-Umleitung ohne
     Entsprechungstabelle (**Art. 27 CER**) vs. Bereichsausnahme des **Art. 1 Abs. 2 Buchst. e
     Open-Data-RL** („im Sinne des Artikels 2 Buchstabe d der Richtlinie 2008/114/EG“).
   * Da **Art. 2 RL (EU) 2022/2557** keinen Buchstaben d und keine Definition „vertraulicher
     Informationen über den Schutz kritischer Infrastrukturen“ enthält (und CER von 2 auf 11
     Sektoren erweitert), modelliert das Modul beide Lesarten (`LesartOpenDataArt1Abs2eUmleitung`)
     mit direkten Aufrufen von `OpenData.dokumentImAnwendungsbereichArt1` und
     `OpenData.imAnwendungsbereichArt1` einschließlich der teilweisen Auffangwirkung von Art. 1
     Abs. 2 Buchst. d Ziff. i und Buchst. f Open-Data-RL.
4. **Brücke 4 — CER × AI Act (`EuLawLean.AIAct.GeltungUndVerbote`,
   `EuLawLean.AIAct.HochrisikoUndGPAI`):**
   * **Art. 3 Nr. 62 KI-VO** übernimmt ausdrücklich die Begriffsbestimmung „kritische
     Infrastrukturen“ aus **Art. 2 Nr. 4 CER**, doch erfasst **Anhang III Nr. 2 KI-VO** als
     Sicherheitsbauteile ausschließlich **6 von 19** Sektor- und Teilsektor-Positionen des
     CER-Anhangs (digitale Infrastruktur, Straßenverkehr, Trinkwasser, Erdgas, Fernwärme und
     -kälte, Strom), während 13 CER-Positionen (u. a. Erdöl, Wasserstoff, Luft-, Schienen- und
     Schiffsverkehr, Gesundheit, Abwasser, Weltraum, Lebensmittel, öffentliche Verwaltung, Banken
     und FMI) außerhalb von Anhang III Nr. 2 liegen (teilweise über Anhang I erfasst).
   * Direkte Live-Aufrufe von `AIAct.hochrisikoAnhangIIISchiene`, `AIAct.bereichAnwendbar` und
     `AIAct.dokumentationsPflichtArt6Abs4` einschließlich der doppelten Inversion für digitale
     Infrastruktur (aus CER-Kap. III–VI über Art. 8 herausgenommen, aber in KI-VO Anhang III Nr. 2
     einbezogen) und der Übergangsfristen (`2. 12. 2027` Anhang III vs. `2. 8. 2028` Anhang I).
5. **Brücke 5 — CER × DSGVO & Hinweisgeber-RL (`EuLawLean.DSGVO.Betroffenenrechte`,
   `EuLawLean.Hinweisgeber.GeltungUndAnwendungsbereich`,
   `EuLawLean.Hinweisgeber.SchutzUndCrossActBruecken`):**
   * **Teil 5A (Art. 14 CER × DSGVO Art. 6, Art. 10, Art. 17):** Zuverlässigkeitsüberprüfungen mit
     Strafregisterabfrage erfordern nach Art. 10 DSGVO behördliche Aufsicht oder eine gesetzliche
     Ermächtigung mit geeigneten Garantien (Art. 14 Abs. 1 CER allein genügt als Richtliniennorm
     ohne nationale Ausgestaltung nicht); Löschungsanspruch live über `DSGVO.art17LoeschungAnspruch`.
   * **Teil 5B (CER × Hinweisgeber-RL):** Textgeprüfter Befund gegen `02019L1937-20241230`: Weder
     `RL (EU) 2022/2557` noch `RL 2008/114/EG` steht im Anhang der Hinweisgeber-RL. Strikte Trennung
     zwischen **objektivem sachlichem Anwendungsbereich** (`sachlichErfasstObjektivRL2019_1937` über
     `Hinweisgeber.sachlichErfasstArt2` und `Hinweisgeber.anwendbarNachArt3` bei sektorrechtlicher
     Überschneidung wie NIS-2 Teil I.J Ziff. iii, DSGVO Teil I.J Ziff. ii, Verkehr/Umwelt/Gesundheit/
     Lebensmittel oder nationaler Ausdehnung nach Art. 2 Abs. 2) und **ex-ante primärem
     Hinweisgeberschutz** (`vollerWhistleblowerSchutzRL2019_1937` über
     `Hinweisgeber.istPrimaererHinweisgeberArt4`, `Hinweisgeber.persoenlichErfasstArt4`,
     `Hinweisgeber.schutzAnspruchArt6Abs1` und `Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7`)
     einschließlich gutgläubigem Irrtum nach Art. 6 Abs. 1 Buchst. a & ErwG 32 sowie rollenbezogener
     Behandlung von Art. 4 Abs. 4 (`.mittler`, `.verbundenerDritter`, `.verbundeneJuristischePerson`
     erhalten für die geprüfte Meldung in dieser Art.-4-Abs.-4-Rolle `.nein` als primärer
     Hinweisgeber; eine natürliche Person in Doppelrolle fällt für ihre eigene qualifizierte Meldung
     unter ihre primäre Rolle nach Art. 4 Abs. 1–3).

Nicht modelliert:
* Abgeleiteter Kapitel-VI-Schutz nach Art. 4 Abs. 4 RL (EU) 2019/1937 für Mittler, verbundene
  Dritte und verbundene juristische Personen anlässlich der geschützten Meldung eines *anderen*
  primären Hinweisgebers (die Rolle in `MeldeSchutzSachverhaltCer` bezeichnet ausschließlich die
  Rolle der meldenden Person für die konkret geprüfte Meldung).
* Sekundärrechtliche DORA-RTS-Fristen (`DelVO (EU) 2025/301`: 4h/24h/72h/1m) werden ehrlich als
  `Option Nat`-Parameter übergeben, um Level-1-Recht und Sekundärrecht sauber zu trennen.
-/

namespace EuLawLean.CER

open EuLawLean

/-! ## Wörtliche Brücken-Zitate (`02024R1689-20260727`, `02016R0679-20160504`, `32019L1024`, `02019L1937-20241230`) -/

def kiVO_art3_nr62 : Zitat := zitat "02024R1689-20260727" "Art. 3 Nr. 62"
  "„kritische Infrastrukturen“ kritische Infrastrukturen im Sinne von Artikel 2 Nummer 4 der \
  Richtlinie (EU) 2022/2557;"

def kiVO_anhang3_nr2 : Zitat := zitat "02024R1689-20260727" "Anhang III Nr. 2"
  "Kritische Infrastruktur: KI-Systeme, die bestimmungsgemäß als Sicherheitsbauteile im Rahmen der \
  Verwaltung und des Betriebs kritischer digitaler Infrastruktur, des Straßenverkehrs oder der \
  Wasser-, Gas-, Wärme- oder Stromversorgung verwendet werden sollen"

def dsgvo_art10_strafregister : Zitat := zitat "02016R0679-20160504" "Art. 10"
  "Die Verarbeitung personenbezogener Daten über strafrechtliche Verurteilungen und Straftaten oder \
  damit zusammenhängende Sicherungsmaßregeln aufgrund von Artikel 6 Absatz 1 darf nur unter \
  behördlicher Aufsicht vorgenommen werden oder wenn dies nach dem Unionsrecht oder dem Recht der \
  Mitgliedstaaten, das geeignete Garantien für die Rechte und Freiheiten der betroffenen Personen \
  vorsieht, zulässig ist."

def openData_art1_2_e : Zitat := zitat "32019L1024" "Art. 1 Abs. 2 Buchst. e"
  "e) Dokumente, die aufgrund ihrer Eigenschaft als vertrauliche Informationen über den Schutz \
  kritischer Infrastrukturen im Sinne des Artikels 2 Buchstabe d der Richtlinie 2008/114/EG nicht \
  oder nur eingeschränkt zugänglich sind;"

def hinweisgeber_anhang_j_iii_nis1 : Zitat := zitat "02019L1937-20241230" "Anhang Teil I.J Ziff. iii"
  "Richtlinie (EU) 2016/1148 des Europäischen Parlaments und des Rates vom 6. Juli 2016 über \
  Maßnahmen zur Gewährleistung eines hohen gemeinsamen Sicherheitsniveaus von Netz- und \
  Informationssystemen in der Union (ABl. L 194 vom 19.7.2016, S. 1);"

/-! ## Brücke 1: CER × NIS-2 (`EuLawLean.NIS2.*`) -/

/-- Ergebnisprofil der Live-Brücke 1 zwischen **CER** (Art. 1 Abs. 2, Art. 6 Abs. 3, Art. 8) und
    **NIS-2** (Art. 2 Abs. 3, Art. 3 Abs. 1 Buchst. f, Art. 41 Abs. 1). -/
structure CerNis2StatusProfil where
  /-- CER Kapitel II (Ermittlung nach Art. 6, Strategie, Unterstützung). -/
  cerKapitelIIAnwendbar : Ergebnis
  /-- CER Art. 11 und Kapitel III, IV, VI kraft Unionsrechts (für Sektor 8 digitale Infrastruktur
      kraft Art. 8 stets `.nein`!). -/
  cerKapitelIII_IV_VI_KraftUnionsrechts : Ergebnis
  /-- CER Kapitel III zeitlich bereits aktiv (`≥ 10` Monate seit Mitteilung nach Art. 6 Abs. 3)? -/
  cerKapitelIIIZeitlichAktiv : Ergebnis
  /-- Live-Ergebnis aus `EuLawLean.NIS2.klassifiziereEinrichtung` mit aus CER synchronisiertem
      `istKritischeEinrichtungCER`-Status (Art. 2 Abs. 3 & Art. 3 Abs. 1 Buchst. f NIS-2). -/
  nis2EinrichtungsArt : EuLawLean.NIS2.EinrichtungsArt
  /-- Besteht die zeitliche Nachlauf-Schere: NIS-2 ist bereits seit `18. 10. 2024` (bzw.
      Listenfrist `17. 4. 2025`) anwendbar, während CER-Kapitel III noch in der 10-Monats-
      Anlauffrist (Art. 6 Abs. 3 UAbs. 2) steht? -/
  zeitlicheSchereNis2OhneCerKapitelIII : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke 1a: Kombiniert `kapitelGeltungsProfilCER` unmittelbar mit
    `EuLawLean.NIS2.klassifiziereEinrichtung`, indem `nis2Sachv.istKritischeEinrichtungCER` direkt
    aus der CER-Ermittlung nach Art. 6 (`kapitelIIUndErmittlungAnwendbar`) gespeist wird (ohne
    widersprüchliche Doppeleingabe). -/
def pruefeCerNis2StatusUndGeltung
    (cerSachv : EinstufungsSachverhaltArt6)
    (dauerSeitCerMitteilung : MonatsDauer)
    (nis2Sachv : EuLawLean.NIS2.GeltungsSachverhalt) : CerNis2StatusProfil :=
  let cerProfil := kapitelGeltungsProfilCER cerSachv
  let cerIdentifiziert := cerProfil.kapitelIIUndErmittlungAnwendbar
  let nis2Sync : EuLawLean.NIS2.GeltungsSachverhalt :=
    { nis2Sachv with
      datum := cerSachv.stichtag
      istKritischeEinrichtungCER := ergebnisZuOptionBool cerIdentifiziert }
  let nis2Art := EuLawLean.NIS2.klassifiziereEinrichtung nis2Sync
  let kapIIIAktiv :=
    ergebnisUnd cerProfil.art11UndKapitelIII_IV_VI_KraftUnionsrechts
      (boolZuErgebnis (kapitelIIIZeitlichAnwendbarNachMitteilung dauerSeitCerMitteilung))
  let nis2Erfasst : Ergebnis :=
    match nis2Art with
    | .wesentlich | .wichtig => .ja
    | .nichtErfasst | .domaenennamenRegistrierungsdienstSonderregime => .nein
    | .offen => .offen
  let schere := ergebnisUnd nis2Erfasst (ergebnisNicht kapIIIAktiv)
  { cerKapitelIIAnwendbar := cerIdentifiziert
    cerKapitelIII_IV_VI_KraftUnionsrechts := cerProfil.art11UndKapitelIII_IV_VI_KraftUnionsrechts
    cerKapitelIIIZeitlichAktiv := kapIIIAktiv
    nis2EinrichtungsArt := nis2Art
    zeitlicheSchereNis2OhneCerKapitelIII := schere }

theorem pruefeCerNis2StatusUndGeltung_cerMonoton
    {s₁ s₂ : EinstufungsSachverhaltArt6} (h : einstufungInfoLe s₁ s₂)
    (dauer : MonatsDauer) (nis2Sachv : EuLawLean.NIS2.GeltungsSachverhalt) :
    ergebnisInfoLe (pruefeCerNis2StatusUndGeltung s₁ dauer nis2Sachv).cerKapitelIIAnwendbar
      (pruefeCerNis2StatusUndGeltung s₂ dauer nis2Sachv).cerKapitelIIAnwendbar ∧
    ergebnisInfoLe
      (pruefeCerNis2StatusUndGeltung s₁ dauer nis2Sachv).cerKapitelIII_IV_VI_KraftUnionsrechts
      (pruefeCerNis2StatusUndGeltung s₂ dauer nis2Sachv).cerKapitelIII_IV_VI_KraftUnionsrechts ∧
    ergebnisInfoLe (pruefeCerNis2StatusUndGeltung s₁ dauer nis2Sachv).cerKapitelIIIZeitlichAktiv
      (pruefeCerNis2StatusUndGeltung s₂ dauer nis2Sachv).cerKapitelIIIZeitlichAktiv := by
  have hm := kapitelGeltungsProfilCER_monoton h
  refine ⟨hm.1, hm.2.1, ?_⟩
  unfold pruefeCerNis2StatusUndGeltung
  dsimp only
  exact ergebnisUnd_monoton hm.2.1 (ergebnisInfoLe_refl _)

/-- Ergebnisprofil des Live-Vergleichs zwischen **CER Art. 15** (`24h` + operative Unmöglichkeit /
    `1 Monat`, keine 72h-Stufe) und **NIS-2 Art. 23 Abs. 4** (`24h` ohne Ausnahme / `72h` bzw.
    `24h` für VDA / `1 Monat`). -/
structure MeldefristenVergleichCerNis2 where
  cerErstmeldung24h : Ergebnis
  nis2Fruehwarnung24h : Ergebnis
  nis2Vorfallmeldung72hBzw24hVda : Ergebnis
  cerAusfuehrlicherBericht1Monat : Bool
  nis2Abschlussbericht1Monat : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke 1b: Ruft unmittelbar `erstmeldungFristgerechtArt15`,
    `ausfuehrlicherBerichtFristgerechtArt15` sowie `EuLawLean.NIS2.meldestufeEingehaltenArt23`
    für denselben Sicherheitsvorfall auf. -/
def vergleicheMeldefristenCerUndNis2
    (lesartCerMonat : LesartArt15MonatsfristAnker)
    (cerVorfall : VorfallMeldungSachverhaltArt15)
    (stundenBisNis2Vorfallmeldung : Nat)
    (istVertrauensdiensteanbieter : Bool)
    (vorfallAndauerndZumMonatsende : Bool)
    (dauerNis2AbschlussAbMeldung : EuLawLean.NIS2.MonatsDauer)
    (nis2FortschrittsberichtGelegt : Option Bool)
    (dauerNis2AbBehandlung : Option EuLawLean.NIS2.MonatsDauer) :
    MeldefristenVergleichCerNis2 :=
  { cerErstmeldung24h := erstmeldungFristgerechtArt15 cerVorfall
    nis2Fruehwarnung24h :=
      EuLawLean.NIS2.meldestufeEingehaltenArt23 (.fruehwarnung24h cerVorfall.stundenBisErstmeldung)
    nis2Vorfallmeldung72hBzw24hVda :=
      EuLawLean.NIS2.meldestufeEingehaltenArt23
        (.vorfallmeldung stundenBisNis2Vorfallmeldung istVertrauensdiensteanbieter)
    cerAusfuehrlicherBericht1Monat :=
      ausfuehrlicherBerichtFristgerechtArt15 lesartCerMonat cerVorfall
    nis2Abschlussbericht1Monat :=
      EuLawLean.NIS2.meldestufeEingehaltenArt23
        (.abschlussbericht1Monat vorfallAndauerndZumMonatsende dauerNis2AbschlussAbMeldung
          nis2FortschrittsberichtGelegt dauerNis2AbBehandlung) }

theorem vergleicheMeldefristenCerUndNis2_monoton
    (lesart : LesartArt15MonatsfristAnker)
    {v₁ v₂ : VorfallMeldungSachverhaltArt15}
    (hs : v₁.stundenBisErstmeldung = v₂.stundenBisErstmeldung)
    (hu : optionBoolInfoLe v₁.unverzueglichGemeldet v₂.unverzueglichGemeldet)
    (ho : optionBoolInfoLe v₁.operativUnmoeglich v₂.operativUnmoeglich)
    (h72 : Nat) (vda andauernd : Bool)
    (dM : EuLawLean.NIS2.MonatsDauer)
    {f₁ f₂ : Option Bool} (hf : optionBoolInfoLe f₁ f₂)
    (dB : Option EuLawLean.NIS2.MonatsDauer) :
    ergebnisInfoLe
      (vergleicheMeldefristenCerUndNis2 lesart v₁ h72 vda andauernd dM f₁ dB).cerErstmeldung24h
      (vergleicheMeldefristenCerUndNis2 lesart v₂ h72 vda andauernd dM f₂ dB).cerErstmeldung24h ∧
    ergebnisInfoLe
      (vergleicheMeldefristenCerUndNis2 lesart v₁ h72 vda andauernd dM f₁ dB).nis2Abschlussbericht1Monat
      (vergleicheMeldefristenCerUndNis2 lesart v₂ h72 vda andauernd dM f₂ dB).nis2Abschlussbericht1Monat := by
  refine ⟨erstmeldungFristgerechtArt15_monoton hs hu ho, ?_⟩
  simp only [vergleicheMeldefristenCerUndNis2, EuLawLean.NIS2.meldestufeEingehaltenArt23]
  cases andauernd
  · exact ergebnisInfoLe_refl _
  · by_cases hM : (!EuLawLean.NIS2.innerhalbEinesMonats dM) = true
    · simp [hM, ergebnisInfoLe]
    · simp only [hM]
      cases f₁ <;> cases f₂ <;> simp_all [optionBoolInfoLe, ergebnisInfoLe]

/-! ## Brücke 2: CER × DORA (`EuLawLean.DORA.*`) — inkl. Art. 2 Abs. 3–4 DORA & Dreifach-Freistellung -/

/-- Ergebnis der Konkurrenzprüfung zwischen **CER Art. 8** (Sektoren Nr. 3 Bankwesen und Nr. 4
    Finanzmarktinfrastrukturen), **DORA** (Art. 2 Abs. 1–4, Art. 64) und **NIS-2** (Art. 2 Abs. 10,
    Art. 4 Abs. 1 Satz 2). -/
inductive CerDoraNis2FinanzRegime where
  /-- Regulärer Fall (ab `17. 1. 2025`): DORA gilt als *lex specialis*; CER-Kapitel III, IV und VI
      entfallen über Art. 8 CER (Kapitel II CER bleibt anwendbar). -/
  | doraGiltUndCerArt8Greift
  /-- **Art. 2 Abs. 3 DORA** (z. B. Postgiroamt nach Buchst. f): DORA gilt nicht, CER-Kapitel III,
      IV und VI entfallen trotzdem unbedingt über **Art. 8 CER** (anders als NIS-2 Art. 4 Abs. 1
      Satz 2 ohne Auffangklausel!), sodass auf Unionsebene allein **NIS-2** weiter gilt. -/
  | doraAusnahmeArt2Abs3UndCerArt8NurNis2GiltWeiter
  /-- **Dreifach-Freistellung** (**Art. 2 Abs. 4 DORA** + **Art. 2 Abs. 10 NIS-2** + **Art. 8 CER**):
      Bei national nach Art. 2 Abs. 4 DORA ausgenommenen CRD-Art.-2-Abs.-5-Nr.-4–23-Stellen greifen
      auf Unionsebene weder DORA noch NIS-2 noch CER-Kapitel III, IV und VI — allein fakultatives
      nationales Recht nach Art. 8 Satz 2 CER bleibt möglich! -/
  | dreifachFreistellungWederDoraNochNis2NochCerKapIII
  /-- Vor DORA-Geltungsbeginn (`< 17. 1. 2025`) oder außerhalb eines CER-Finanzsektors (Nr. 3/4). -/
  | keinArt8Finanzkonflikt
  /-- Mindestens eine Vorfrage bleibt offen. -/
  | offen
deriving DecidableEq, Repr

/-- Vollständiges Live-Profil der Brücke 2 (CER × DORA). -/
structure CerDoraVerhaeltnisProfil where
  cerKapitelII : Ergebnis
  cerKapitelIII_IV_VI : Ergebnis
  doraAnwendbar : Ergebnis
  doraAusnahmeArt2Abs3 : Ergebnis
  doraAusnahmeArt2Abs4 : Ergebnis
  doraNis2Verhaeltnis : EuLawLean.DORA.Nis2VerhaeltnisErgebnis
  doraMeldefristLevel1 : Ergebnis
  finanzRegime : CerDoraNis2FinanzRegime
deriving DecidableEq, Repr

/-- Live-Brücke 2: Ruft unmittelbar `EuLawLean.DORA.doraAnwendbar`, `EuLawLean.DORA.ausnahmeArt2Abs3`,
    `EuLawLean.DORA.ausnahmeArt2Abs4`, `EuLawLean.DORA.verhaeltnisZuNis2` und
    `EuLawLean.DORA.meldeFristEingehaltenArt19Abs4` neben `kapitelGeltungsProfilCER` auf. -/
def pruefeCerDoraVerhaeltnis
    (lesart15 : EuLawLean.DORA.LesartEbavSchwelle15)
    (cerSachv : EinstufungsSachverhaltArt6)
    (doraSachv : EuLawLean.DORA.GeltungsSachverhalt)
    (istEingestufterCtpp : Option Bool)
    (wesentlichOderWichtigNis2 : Option Bool)
    (doraMeldeStufe : EuLawLean.DORA.MeldeStufenSachverhalt) :
    CerDoraVerhaeltnisProfil :=
  let cerProfil := kapitelGeltungsProfilCER cerSachv
  let doraSync : EuLawLean.DORA.GeltungsSachverhalt := { doraSachv with datum := cerSachv.stichtag }
  let doraGilt := EuLawLean.DORA.doraAnwendbar lesart15 doraSync
  let aus3 : Ergebnis :=
    match doraSync.kategorie with
    | .finanzunternehmen kat => EuLawLean.DORA.ausnahmeArt2Abs3 lesart15 kat doraSync
    | _ => .nein
  let aus4 := EuLawLean.DORA.ausnahmeArt2Abs4 doraSync
  let doraNis2 :=
    EuLawLean.DORA.verhaeltnisZuNis2 lesart15 doraSync istEingestufterCtpp wesentlichOderWichtigNis2
  let doraFrist := EuLawLean.DORA.meldeFristEingehaltenArt19Abs4 doraMeldeStufe
  let istFinanzArt8Sektor : Bool :=
    cerSachv.sektor == .bankwesen || cerSachv.sektor == .finanzmarktinfrastrukturen
  let regime : CerDoraNis2FinanzRegime :=
    if !istFinanzArt8Sektor || !EuLawLean.DORA.doraZeitlichAnwendbar cerSachv.stichtag then
      .keinArt8Finanzkonflikt
    else
      match cerProfil.kapitelIIUndErmittlungAnwendbar with
      | .nein => .keinArt8Finanzkonflikt
      | .offen => .offen
      | .ja =>
        match doraGilt with
        | .ja => .doraGiltUndCerArt8Greift
        | .offen => .offen
        | .nein =>
          match aus4 with
          | .ja => .dreifachFreistellungWederDoraNochNis2NochCerKapIII
          | .offen => .offen
          | .nein =>
            match aus3 with
            | .ja => .doraAusnahmeArt2Abs3UndCerArt8NurNis2GiltWeiter
            | .nein => .keinArt8Finanzkonflikt
            | .offen => .offen
  { cerKapitelII := cerProfil.kapitelIIUndErmittlungAnwendbar
    cerKapitelIII_IV_VI := cerProfil.art11UndKapitelIII_IV_VI_KraftUnionsrechts
    doraAnwendbar := doraGilt
    doraAusnahmeArt2Abs3 := aus3
    doraAusnahmeArt2Abs4 := aus4
    doraNis2Verhaeltnis := doraNis2
    doraMeldefristLevel1 := doraFrist
    finanzRegime := regime }

theorem pruefeCerDoraVerhaeltnis_cerMonoton
    (lesart15 : EuLawLean.DORA.LesartEbavSchwelle15)
    {s₁ s₂ : EinstufungsSachverhaltArt6} (h : einstufungInfoLe s₁ s₂)
    (doraSachv : EuLawLean.DORA.GeltungsSachverhalt)
    (ctpp nis2 : Option Bool) (m : EuLawLean.DORA.MeldeStufenSachverhalt) :
    ergebnisInfoLe (pruefeCerDoraVerhaeltnis lesart15 s₁ doraSachv ctpp nis2 m).cerKapitelII
      (pruefeCerDoraVerhaeltnis lesart15 s₂ doraSachv ctpp nis2 m).cerKapitelII ∧
    ergebnisInfoLe (pruefeCerDoraVerhaeltnis lesart15 s₁ doraSachv ctpp nis2 m).cerKapitelIII_IV_VI
      (pruefeCerDoraVerhaeltnis lesart15 s₂ doraSachv ctpp nis2 m).cerKapitelIII_IV_VI := by
  have hm := kapitelGeltungsProfilCER_monoton h
  exact ⟨hm.1, hm.2.1⟩

/-! ## Brücke 3: CER Art. 27 × Open-Data-RL Art. 1 Abs. 2 Buchst. e (`EuLawLean.OpenData.*`) -/

/-- Gehört der CER-Sektor bereits zu den zwei Alt-Sektoren der aufgehobenen **RL 2008/114/EG**
    (ausschließlich Energie und Verkehr, ErwG 2 CER)? Die übrigen 9 CER-Sektoren kamen erst durch
    `RL (EU) 2022/2557` hinzu. -/
def istAltSektorRL2008_114 : SektorCER → Bool
  | .energie | .verkehr => true
  | _ => false

/-- Auslegungslesart zur gestörten Bezugnahme-Umleitung zwischen **Art. 27 Satz 2 CER**
    (Aufhebung `RL 2008/114/EG` zum `18. 10. 2024` ohne Entsprechungstabelle) und
    **Art. 1 Abs. 2 Buchst. e Open-Data-RL (EU) 2019/1024** („vertrauliche Informationen über den
    Schutz kritischer Infrastrukturen im Sinne des Artikels 2 Buchstabe d der Richtlinie
    2008/114/EG“):
    * `.teleologischeUeberleitungAufCerArt1Abs4Und8`: Überträgt die Bereichsausnahme des Art. 1
      Abs. 2 Buchst. e Open-Data-RL teleologisch auf nach **Art. 1 Abs. 4 und Abs. 8 CER**
      vertrauliche Schutzinformationen kritischer Einrichtungen in allen 11 CER-Sektoren.
    * `.strengerWortlautOhneEntsprechungInCerArt2`: Da **Art. 2 RL (EU) 2022/2557** keinen
      Buchstaben d und keine Legaldefinition „vertraulicher Informationen über den Schutz
      kritischer Infrastrukturen“ enthält, läuft der Verweis des Art. 1 Abs. 2 Buchst. e
      Open-Data-RL ab dem `18. 10. 2024` leer (Auffangschutz besteht nur über **Art. 1 Abs. 2
      Buchst. d Ziff. i** oder **Buchst. f** Open-Data-RL bei bestehender nationaler
      Zugangsbeschränkung!). -/
inductive LesartOpenDataArt1Abs2eUmleitung where
  | teleologischeUeberleitungAufCerArt1Abs4Und8
  | strengerWortlautOhneEntsprechungInCerArt2
deriving DecidableEq, Repr

/-- Ergebnisprofil der Live-Brücke 3 (CER Art. 27 × Open-Data-RL Art. 1 Abs. 2 Buchst. e). -/
structure CerOpenDataProfil where
  rl2008_114Aufgehoben : Bool
  warAltSektor2008_114 : Bool
  /-- Live-Ergebnis aus `EuLawLean.OpenData.dokumentImAnwendungsbereichArt1`. -/
  openDataDokumentErfasst : Ergebnis
  /-- Live-Ergebnis aus `EuLawLean.OpenData.imAnwendungsbereichArt1`. -/
  openDataWeiterverwendungErfasst : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke 3: Ruft unmittelbar `EuLawLean.OpenData.dokumentImAnwendungsbereichArt1` und
    `EuLawLean.OpenData.imAnwendungsbereichArt1` auf und koppelt `kritischeInfrastrukturVertraulich`
    exakt an den Aufhebungsstichtag `18. 10. 2024` (Art. 27 CER) sowie die gewählte Umleitungslesart. -/
def pruefeCerOpenDataVertraulichkeit
    (lesartUmleitung : LesartOpenDataArt1Abs2eUmleitung)
    (lesartRundfunk : EuLawLean.OpenData.LesartRundfunkSendeauftrag)
    (sektor : SektorCER)
    (cerSchutzInformationVertraulichArt1Abs4Und8 : Option Bool)
    (openDataFall : EuLawLean.OpenData.AnwendungsbereichFall) :
    CerOpenDataProfil :=
  let aufgehoben := rl2008_114AufgehobenAm openDataFall.stichtag
  let kritInfoEffektiv : Option Bool :=
    if !aufgehoben then
      -- Vor dem 18. 10. 2024 galt RL 2008/114/EG unmittelbar nur für Energie und Verkehr.
      if istAltSektorRL2008_114 sektor then
        cerSchutzInformationVertraulichArt1Abs4Und8
      else
        some false
    else
      match lesartUmleitung with
      | .teleologischeUeberleitungAufCerArt1Abs4Und8 =>
        cerSchutzInformationVertraulichArt1Abs4Und8
      | .strengerWortlautOhneEntsprechungInCerArt2 =>
        some false
  let fallSync : EuLawLean.OpenData.AnwendungsbereichFall :=
    { openDataFall with kritischeInfrastrukturVertraulich := kritInfoEffektiv }
  { rl2008_114Aufgehoben := aufgehoben
    warAltSektor2008_114 := istAltSektorRL2008_114 sektor
    openDataDokumentErfasst :=
      EuLawLean.OpenData.dokumentImAnwendungsbereichArt1 lesartRundfunk fallSync
    openDataWeiterverwendungErfasst :=
      EuLawLean.OpenData.imAnwendungsbereichArt1 lesartRundfunk fallSync }

private theorem openData_undErgebnis_monoton {a₁ a₂ b₁ b₂ : Ergebnis}
    (ha : ergebnisInfoLe a₁ a₂) (hb : ergebnisInfoLe b₁ b₂) :
    ergebnisInfoLe (EuLawLean.OpenData.undErgebnis a₁ b₁)
      (EuLawLean.OpenData.undErgebnis a₂ b₂) := by
  cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;>
    simp_all [ergebnisInfoLe, EuLawLean.OpenData.undErgebnis]

private theorem openData_optionNicht_monoton {a b : Option Bool} (h : optionBoolInfoLe a b) :
    ergebnisInfoLe (EuLawLean.OpenData.optionNichtZuErgebnis a)
      (EuLawLean.OpenData.optionNichtZuErgebnis b) := by
  cases a <;> cases b <;> simp_all [optionBoolInfoLe, EuLawLean.OpenData.optionNichtZuErgebnis, ergebnisInfoLe]

theorem pruefeCerOpenDataVertraulichkeit_monoton
    (lesartUmleitung : LesartOpenDataArt1Abs2eUmleitung)
    (lesartRundfunk : EuLawLean.OpenData.LesartRundfunkSendeauftrag)
    (sektor : SektorCER)
    {c₁ c₂ : Option Bool} (hc : optionBoolInfoLe c₁ c₂)
    (f : EuLawLean.OpenData.AnwendungsbereichFall) :
    ergebnisInfoLe
      (pruefeCerOpenDataVertraulichkeit lesartUmleitung lesartRundfunk sektor c₁ f).openDataDokumentErfasst
      (pruefeCerOpenDataVertraulichkeit lesartUmleitung lesartRundfunk sektor c₂ f).openDataDokumentErfasst ∧
    ergebnisInfoLe
      (pruefeCerOpenDataVertraulichkeit lesartUmleitung lesartRundfunk sektor c₁ f).openDataWeiterverwendungErfasst
      (pruefeCerOpenDataVertraulichkeit lesartUmleitung lesartRundfunk sektor c₂ f).openDataWeiterverwendungErfasst := by
  have hKrit : ∀ k₁ k₂ : Option Bool, optionBoolInfoLe k₁ k₂ →
      ergebnisInfoLe
        (EuLawLean.OpenData.dokumentImAnwendungsbereichArt1 lesartRundfunk
          { f with kritischeInfrastrukturVertraulich := k₁ })
        (EuLawLean.OpenData.dokumentImAnwendungsbereichArt1 lesartRundfunk
          { f with kritischeInfrastrukturVertraulich := k₂ }) := by
    intro k₁ k₂ hk
    unfold EuLawLean.OpenData.dokumentImAnwendungsbereichArt1
      EuLawLean.OpenData.keineSachlicheAusnahmeArt1Abs2cBisH
    dsimp only
    split
    · exact ergebnisInfoLe_refl _
    · apply openData_undErgebnis_monoton (ergebnisInfoLe_refl _)
      split
      · exact ergebnisInfoLe_refl _
      · apply openData_undErgebnis_monoton (ergebnisInfoLe_refl _)
        apply openData_undErgebnis_monoton (ergebnisInfoLe_refl _)
        exact openData_undErgebnis_monoton (openData_optionNicht_monoton hk) (ergebnisInfoLe_refl _)
  have hEff : optionBoolInfoLe
      (if !rl2008_114AufgehobenAm f.stichtag then
        if istAltSektorRL2008_114 sektor then c₁ else some false
      else match lesartUmleitung with
        | .teleologischeUeberleitungAufCerArt1Abs4Und8 => c₁
        | .strengerWortlautOhneEntsprechungInCerArt2 => some false)
      (if !rl2008_114AufgehobenAm f.stichtag then
        if istAltSektorRL2008_114 sektor then c₂ else some false
      else match lesartUmleitung with
        | .teleologischeUeberleitungAufCerArt1Abs4Und8 => c₂
        | .strengerWortlautOhneEntsprechungInCerArt2 => some false) := by
    split
    · split
      · exact hc
      · exact optionBoolInfoLe_refl _
    · cases lesartUmleitung
      · exact hc
      · exact optionBoolInfoLe_refl _
  have hDok := hKrit _ _ hEff
  refine ⟨hDok, ?_⟩
  unfold pruefeCerOpenDataVertraulichkeit EuLawLean.OpenData.imAnwendungsbereichArt1
  dsimp only
  split
  · exact ergebnisInfoLe_refl _
  · exact openData_undErgebnis_monoton (ergebnisInfoLe_refl _) hDok

/-! ## Brücke 4: CER × AI Act / KI-VO (`EuLawLean.AIAct.*`) — Anhang III Nr. 2 & Art. 113 -/

/-- Prüft exakt, ob eine der **19 CER-Sektor- und Teilsektor-Positionen** von **Anhang III Nr. 2
    KI-VO (VO (EU) 2024/1689)** erfasst ist:
    „kritische digitale Infrastruktur, des Straßenverkehrs oder der Wasser-, Gas-, Wärme- oder
    Stromversorgung“ — exakt **6 von 19** Positionen!
    Die übrigen **13 CER-Positionen** (Erdöl, Wasserstoff, Luftfahrt, Schienenverkehr, Schifffahrt,
    öffentlicher Verkehr, Bankwesen, Finanzmarktinfrastrukturen, Gesundheit, Abwasser, öffentliche
    Verwaltung, Weltraum, Lebensmittel) fallen **nicht** unter Anhang III Nr. 2 KI-VO (einzelne
    Bereiche wie Luftfahrt, Schiene, Medizinprodukte unterliegen ggf. stattdessen Anhang I). -/
def sektorInKiVoAnhangIIINr2 : SektorUndTeilsektorCER → Bool
  | .energie .strom => true
  | .energie .fernwaermeUndKaelte => true
  | .energie .erdgas => true
  | .verkehr .strassenverkehr => true
  | .trinkwasser => true
  | .digitaleInfrastruktur => true
  | _ => false

/-- Ergebnisprofil der Live-Brücke 4 (CER × KI-VO Anhang III Nr. 2 & Art. 113). -/
structure CerKiVoAnhangIIINr2Profil where
  sektorInAnhangIIINr2 : Bool
  cerArt8Freigestellt : Bool
  kiVoAnhangIIIZeitlichAnwendbar : Bool
  kiVoAnhangIZeitlichAnwendbar : Bool
  /-- Live-Ergebnis aus `EuLawLean.AIAct.hochrisikoAnhangIIISchiene` (mit synchronisiertem
      `anwendungsfallErfuellt` aus `sektorInKiVoAnhangIIINr2` und Sicherheitsbauteil-Bestimmung). -/
  hochrisikoNachAnhangIIINr2 : Ergebnis
  /-- Live-Ergebnis aus `EuLawLean.AIAct.dokumentationsPflichtArt6Abs4`. -/
  dokumentationsPflichtArt6Abs4 : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke 4: Ruft unmittelbar `EuLawLean.AIAct.bereichAnwendbar`,
    `EuLawLean.AIAct.hochrisikoAnhangIIISchiene` und `EuLawLean.AIAct.dokumentationsPflichtArt6Abs4`
    auf und bildet die sektorale Schere sowie die Art.-113-Übergangsfristen ehrlich ab. -/
def pruefeCerKiVoAnhangIIINr2
    (lesartArt6Abs3 : EuLawLean.AIAct.LesartArt6Abs3)
    (stichtag : DatumZahl)
    (cerPosition : SektorUndTeilsektorCER)
    (alsSicherheitsbauteilBestimmt : Option Bool)
    (profilingNatuerlicherPersonen : Bool)
    (ausnahmeBedingung : EuLawLean.AIAct.Art6Abs3Bedingung)
    (keinErheblichesRisiko : Option Bool)
    (anbieterHaeltNichtHochriskant : Bool) : CerKiVoAnhangIIINr2Profil :=
  let inNr2 := sektorInKiVoAnhangIIINr2 cerPosition
  let zeitAnhangIII := EuLawLean.AIAct.bereichAnwendbar stichtag .hochrisikoAnhangIII
  let zeitAnhangI := EuLawLean.AIAct.bereichAnwendbar stichtag .hochrisikoAnhangI
  let macheFall (anw : Bool) : EuLawLean.AIAct.AnhangIIIHochrisikoFall :=
    { bereich := .kritischeInfrastruktur
      anwendungsfallErfuellt := anw
      einsatzZugelassen := .ja
      profilingNatuerlicherPersonen := profilingNatuerlicherPersonen
      ausnahmeBedingung := ausnahmeBedingung
      keinErheblichesRisiko := optionBoolZuErgebnis keinErheblichesRisiko }
  let hochrisiko : Ergebnis :=
    if !zeitAnhangIII || !inNr2 then
      .nein
    else
      match alsSicherheitsbauteilBestimmt with
      | some true =>
        EuLawLean.AIAct.hochrisikoAnhangIIISchiene lesartArt6Abs3 stichtag (macheFall true)
      | some false =>
        EuLawLean.AIAct.hochrisikoAnhangIIISchiene lesartArt6Abs3 stichtag (macheFall false)
      | none =>
        -- Ist das Ergebnis bei `true` bereits `.nein`, steht `.nein` fest; sonst ehrlich `.offen`.
        let resTrue :=
          EuLawLean.AIAct.hochrisikoAnhangIIISchiene lesartArt6Abs3 stichtag (macheFall true)
        if resTrue == .nein then .nein else .offen
  let dokuPflicht : Ergebnis :=
    if !zeitAnhangIII || !inNr2 || !anbieterHaeltNichtHochriskant then
      .nein
    else
      match alsSicherheitsbauteilBestimmt with
      | some true =>
        EuLawLean.AIAct.dokumentationsPflichtArt6Abs4 stichtag (macheFall true) true
      | some false =>
        EuLawLean.AIAct.dokumentationsPflichtArt6Abs4 stichtag (macheFall false) true
      | none => .offen
  { sektorInAnhangIIINr2 := inNr2
    cerArt8Freigestellt := istArt8Sektor cerPosition.zuSektor
    kiVoAnhangIIIZeitlichAnwendbar := zeitAnhangIII
    kiVoAnhangIZeitlichAnwendbar := zeitAnhangI
    hochrisikoNachAnhangIIINr2 := hochrisiko
    dokumentationsPflichtArt6Abs4 := dokuPflicht }

theorem pruefeCerKiVoAnhangIIINr2_monoton
    (lesart : EuLawLean.AIAct.LesartArt6Abs3)
    (stichtag : DatumZahl)
    (pos : SektorUndTeilsektorCER)
    {sb₁ sb₂ r₁ r₂ : Option Bool}
    (hsb : optionBoolInfoLe sb₁ sb₂)
    (hr : optionBoolInfoLe r₁ r₂)
    (prof : Bool) (ausn : EuLawLean.AIAct.Art6Abs3Bedingung) (haelt : Bool) :
    ergebnisInfoLe
      (pruefeCerKiVoAnhangIIINr2 lesart stichtag pos sb₁ prof ausn r₁ haelt).hochrisikoNachAnhangIIINr2
      (pruefeCerKiVoAnhangIIINr2 lesart stichtag pos sb₂ prof ausn r₂ haelt).hochrisikoNachAnhangIIINr2 ∧
    ergebnisInfoLe
      (pruefeCerKiVoAnhangIIINr2 lesart stichtag pos sb₁ prof ausn r₁ haelt).dokumentationsPflichtArt6Abs4
      (pruefeCerKiVoAnhangIIINr2 lesart stichtag pos sb₂ prof ausn r₂ haelt).dokumentationsPflichtArt6Abs4 := by
  have hRiskMono : ∀ a : Bool,
      ergebnisInfoLe
        (EuLawLean.AIAct.hochrisikoAnhangIIISchiene lesart stichtag
          { bereich := .kritischeInfrastruktur, anwendungsfallErfuellt := a,
            einsatzZugelassen := .ja, profilingNatuerlicherPersonen := prof,
            ausnahmeBedingung := ausn, keinErheblichesRisiko := optionBoolZuErgebnis r₁ })
        (EuLawLean.AIAct.hochrisikoAnhangIIISchiene lesart stichtag
          { bereich := .kritischeInfrastruktur, anwendungsfallErfuellt := a,
            einsatzZugelassen := .ja, profilingNatuerlicherPersonen := prof,
            ausnahmeBedingung := ausn, keinErheblichesRisiko := optionBoolZuErgebnis r₂ }) := by
    intro a
    unfold EuLawLean.AIAct.hochrisikoAnhangIIISchiene
    simp only [EuLawLean.AIAct.AnhangIIIBereich.hatZulaessigkeitsvorbehalt, Bool.false_eq_true, ↓reduceIte]
    by_cases h1 : (!EuLawLean.AIAct.bereichAnwendbar stichtag .hochrisikoAnhangIII) = true
    · simp [h1, ergebnisInfoLe]
    · simp only [h1]
      by_cases h2 : (EuLawLean.AIAct.AnhangIIIBereich.kritischeInfrastruktur == .keiner || !a) = true
      · simp [h2, ergebnisInfoLe]
      · simp only [h2]
        cases prof
        · simp only [Bool.false_eq_true, ↓reduceIte]
          by_cases h3 : (ausn == .keine) = true
          · simp [h3, ergebnisInfoLe]
          · simp only [h3]
            cases lesart
            · cases r₁ <;> cases r₂ <;> simp_all [optionBoolInfoLe, optionBoolZuErgebnis, ergebnisInfoLe]
            · exact ergebnisInfoLe_refl _
        · simp [ergebnisInfoLe]
  have hIfNeinMono : ∀ {x y : Ergebnis}, ergebnisInfoLe x y →
      ergebnisInfoLe (if x == .nein then .nein else .offen) (if y == .nein then .nein else .offen) := by
    intro x y hxy
    cases x <;> cases y <;> simp_all [ergebnisInfoLe]
  have hIfNeinLe : ∀ {x y : Ergebnis}, ergebnisInfoLe x y →
      ergebnisInfoLe (if x == .nein then .nein else .offen) y := by
    intro x y hxy
    cases x <;> cases y <;> simp_all [ergebnisInfoLe]
  have hFalseNein :
      EuLawLean.AIAct.hochrisikoAnhangIIISchiene lesart stichtag
        { bereich := .kritischeInfrastruktur, anwendungsfallErfuellt := false,
          einsatzZugelassen := .ja, profilingNatuerlicherPersonen := prof,
          ausnahmeBedingung := ausn, keinErheblichesRisiko := optionBoolZuErgebnis r₂ } = .nein := by
    unfold EuLawLean.AIAct.hochrisikoAnhangIIISchiene
    simp
  constructor
  · simp only [pruefeCerKiVoAnhangIIINr2]
    by_cases hG : (!EuLawLean.AIAct.bereichAnwendbar stichtag .hochrisikoAnhangIII ||
        !sektorInKiVoAnhangIIINr2 pos) = true
    · simp [hG, ergebnisInfoLe]
    · simp only [hG]
      rcases hsb with rfl | rfl
      · cases sb₂ with
        | none => exact hIfNeinMono (hRiskMono true)
        | some b =>
          cases b
          · rw [hFalseNein]
            by_cases hEq : (EuLawLean.AIAct.hochrisikoAnhangIIISchiene lesart stichtag
              { bereich := .kritischeInfrastruktur, anwendungsfallErfuellt := true,
                einsatzZugelassen := .ja, profilingNatuerlicherPersonen := prof,
                ausnahmeBedingung := ausn, keinErheblichesRisiko := optionBoolZuErgebnis r₁ } == .nein) = true
            · simp [hEq, ergebnisInfoLe]
            · simp [hEq, ergebnisInfoLe]
          · exact hIfNeinLe (hRiskMono true)
      · cases sb₁ with
        | none => exact hIfNeinMono (hRiskMono true)
        | some b =>
          cases b
          · exact hRiskMono false
          · exact hRiskMono true
  · simp only [pruefeCerKiVoAnhangIIINr2]
    by_cases hG : (!EuLawLean.AIAct.bereichAnwendbar stichtag .hochrisikoAnhangIII ||
        !sektorInKiVoAnhangIIINr2 pos || !haelt) = true
    · simp [hG, ergebnisInfoLe]
    · simp only [hG]
      rcases hsb with rfl | rfl
      · exact ergebnisInfoLe_offen _
      · cases sb₁ with
        | none => exact ergebnisInfoLe_offen _
        | some b =>
          cases b <;> unfold EuLawLean.AIAct.dokumentationsPflichtArt6Abs4 <;>
            simp [ergebnisInfoLe]

/-! ## Brücke 5: CER × DSGVO (Art. 14 × Art. 6, 10, 17) & Hinweisgeber-RL (`EuLawLean.DSGVO.*`, `EuLawLean.Hinweisgeber.*`) -/

/-! ### Teil 5A: Zuverlässigkeitsüberprüfungen (Art. 14 CER) × DSGVO (Art. 6, 10, 17) -/

/-- Sachverhalt zur datenschutzrechtlichen Prüfung einer CER-Zuverlässigkeitsüberprüfung
    (**Art. 14 CER × Art. 6 Abs. 1, Art. 10 und Art. 17 DSGVO**). -/
structure ZuverlaessigkeitDsgvoSachverhalt where
  cerArt14 : ZuverlaessigkeitsPruefungSachverhaltArt14
  /-- Art. 6 Abs. 1 DSGVO: Liegt eine wirksame allgemeine Rechtsgrundlage (insb. Buchst. c
      rechtliche Verpflichtung oder Buchst. e öffentliche Aufgabe) vor? -/
  rechtsgrundlageArt6Abs1 : Option Bool
  /-- Art. 10 DSGVO Var. 1: Erfolgt die Verarbeitung der Strafregisterdaten unter behördlicher
      Aufsicht? -/
  unterBehoerdlicherAufsichtArt10 : Option Bool
  /-- Art. 10 DSGVO Var. 2: Besteht eine ausdrückliche gesetzliche Ermächtigung im Unions- oder
      Mitgliedstaatsrecht (nationales Umsetzungsgesetz zu Art. 14 Abs. 1 CER) mit geeigneten
      Garantien für die Rechte und Freiheiten der betroffenen Personen? -/
  gesetzlicheErmaechtigungMitGarantienArt10 : Option Bool
  /-- Art. 17 Abs. 1 Buchst. a DSGVO: Sind die Überprüfungsdaten für den Zweck des Art. 14 Abs. 2
      Satz 3 nicht mehr notwendig (z. B. nach Abschluss der Eignungsfeststellung oder Ausscheiden)? -/
  datenNichtMehrNotwendigArt17Abs1a : Option Bool
  /-- Art. 17 Abs. 3 Buchst. b oder e DSGVO: Ist die weitere Speicherung zur Erfüllung einer
      gesetzlichen Aufbewahrungspflicht oder zur Rechtsverteidigung erforderlich? -/
  aufbewahrungOderRechtsanspruecheErforderlichArt17Abs3 : Option Bool
deriving DecidableEq, Repr

/-- Ergebnisprofil der Live-Brücke 5A (Art. 14 CER × Art. 6, 10, 17 DSGVO). -/
structure ZuverlaessigkeitDsgvoProfil where
  cerArt14Zulaessig : Ergebnis
  dsgvoArt6Und10Zulaessig : Ergebnis
  gesamtVerarbeitungRechtmaessig : Ergebnis
  /-- Live-Ergebnis aus `EuLawLean.DSGVO.art17LoeschungAnspruch`. -/
  loeschungsAnspruchArt17 : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke 5A: Verknüpft `zuverlaessigkeitsueberpruefungZulaessigArt14`, Art. 6 & Art. 10 DSGVO
    und ruft unmittelbar `EuLawLean.DSGVO.art17LoeschungAnspruch` für die Löschungsprüfung auf. -/
def pruefeZuverlaessigkeitCerDsgvo (s : ZuverlaessigkeitDsgvoSachverhalt) :
    ZuverlaessigkeitDsgvoProfil :=
  let art14Ok := zuverlaessigkeitsueberpruefungZulaessigArt14 s.cerArt14
  let art10Ok :=
    ergebnisOder (optionBoolZuErgebnis s.unterBehoerdlicherAufsichtArt10)
      (optionBoolZuErgebnis s.gesetzlicheErmaechtigungMitGarantienArt10)
  let art6Und10Ok := ergebnisUnd (optionBoolZuErgebnis s.rechtsgrundlageArt6Abs1) art10Ok
  let gesamtOk := ergebnisUnd art14Ok art6Und10Ok
  -- Art. 17 Abs. 1: Entweder unrechtmäßige Verarbeitung (Buchst. d) ODER nicht mehr notwendig (Buchst. a)
  let loeschGrundErfuellt :=
    ergebnisOder (ergebnisNicht gesamtOk) (optionBoolZuErgebnis s.datenNichtMehrNotwendigArt17Abs1a)
  let loeschFall : EuLawLean.DSGVO.LoeschungsfallArt17 :=
    { grund := some .unrechtmaessigVerarbeitet
      grundErfuellt := loeschGrundErfuellt
      ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe
      ausnahmeErforderlich :=
        optionBoolZuErgebnis s.aufbewahrungOderRechtsanspruecheErforderlichArt17Abs3 }
  let loeschAnspruch := EuLawLean.DSGVO.art17LoeschungAnspruch loeschFall
  { cerArt14Zulaessig := art14Ok
    dsgvoArt6Und10Zulaessig := art6Und10Ok
    gesamtVerarbeitungRechtmaessig := gesamtOk
    loeschungsAnspruchArt17 := loeschAnspruch }

theorem pruefeZuverlaessigkeitCerDsgvo_monoton
    {s₁ s₂ : ZuverlaessigkeitDsgvoSachverhalt}
    (hcer : s₁.cerArt14 = s₂.cerArt14)
    (h6 : optionBoolInfoLe s₁.rechtsgrundlageArt6Abs1 s₂.rechtsgrundlageArt6Abs1)
    (h10a : optionBoolInfoLe s₁.unterBehoerdlicherAufsichtArt10 s₂.unterBehoerdlicherAufsichtArt10)
    (h10b : optionBoolInfoLe s₁.gesetzlicheErmaechtigungMitGarantienArt10
      s₂.gesetzlicheErmaechtigungMitGarantienArt10)
    (h17a : optionBoolInfoLe s₁.datenNichtMehrNotwendigArt17Abs1a
      s₂.datenNichtMehrNotwendigArt17Abs1a)
    (h17b : optionBoolInfoLe s₁.aufbewahrungOderRechtsanspruecheErforderlichArt17Abs3
      s₂.aufbewahrungOderRechtsanspruecheErforderlichArt17Abs3) :
    ergebnisInfoLe (pruefeZuverlaessigkeitCerDsgvo s₁).dsgvoArt6Und10Zulaessig
      (pruefeZuverlaessigkeitCerDsgvo s₂).dsgvoArt6Und10Zulaessig ∧
    ergebnisInfoLe (pruefeZuverlaessigkeitCerDsgvo s₁).gesamtVerarbeitungRechtmaessig
      (pruefeZuverlaessigkeitCerDsgvo s₂).gesamtVerarbeitungRechtmaessig ∧
    ergebnisInfoLe (pruefeZuverlaessigkeitCerDsgvo s₁).loeschungsAnspruchArt17
      (pruefeZuverlaessigkeitCerDsgvo s₂).loeschungsAnspruchArt17 := by
  have hArt10 := ergebnisOder_monoton (optionBoolZuErgebnis_monoton h10a)
    (optionBoolZuErgebnis_monoton h10b)
  have hArt610 := ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h6) hArt10
  have hGes : ergebnisInfoLe (pruefeZuverlaessigkeitCerDsgvo s₁).gesamtVerarbeitungRechtmaessig
      (pruefeZuverlaessigkeitCerDsgvo s₂).gesamtVerarbeitungRechtmaessig := by
    unfold pruefeZuverlaessigkeitCerDsgvo
    dsimp only
    rw [hcer]
    exact ergebnisUnd_monoton (ergebnisInfoLe_refl _) hArt610
  refine ⟨hArt610, hGes, ?_⟩
  have hGrund := ergebnisOder_monoton (ergebnisNicht_monoton hGes)
    (optionBoolZuErgebnis_monoton h17a)
  have hAusn := optionBoolZuErgebnis_monoton h17b
  unfold pruefeZuverlaessigkeitCerDsgvo EuLawLean.DSGVO.art17LoeschungAnspruch
  dsimp only
  cases hG1 : (ergebnisOder
    (ergebnisNicht (ergebnisUnd (zuverlaessigkeitsueberpruefungZulaessigArt14 s₁.cerArt14)
      (ergebnisUnd (optionBoolZuErgebnis s₁.rechtsgrundlageArt6Abs1)
        (ergebnisOder (optionBoolZuErgebnis s₁.unterBehoerdlicherAufsichtArt10)
          (optionBoolZuErgebnis s₁.gesetzlicheErmaechtigungMitGarantienArt10)))))
    (optionBoolZuErgebnis s₁.datenNichtMehrNotwendigArt17Abs1a)) <;>
  cases hG2 : (ergebnisOder
    (ergebnisNicht (ergebnisUnd (zuverlaessigkeitsueberpruefungZulaessigArt14 s₂.cerArt14)
      (ergebnisUnd (optionBoolZuErgebnis s₂.rechtsgrundlageArt6Abs1)
        (ergebnisOder (optionBoolZuErgebnis s₂.unterBehoerdlicherAufsichtArt10)
          (optionBoolZuErgebnis s₂.gesetzlicheErmaechtigungMitGarantienArt10)))))
    (optionBoolZuErgebnis s₂.datenNichtMehrNotwendigArt17Abs1a)) <;>
  cases hA1 : optionBoolZuErgebnis s₁.aufbewahrungOderRechtsanspruecheErforderlichArt17Abs3 <;>
  cases hA2 : optionBoolZuErgebnis s₂.aufbewahrungOderRechtsanspruecheErforderlichArt17Abs3 <;>
  simp_all [pruefeZuverlaessigkeitCerDsgvo, ergebnisInfoLe,
    EuLawLean.DSGVO.undErgebnis, EuLawLean.DSGVO.nichtErgebnis]

/-! ### Teil 5B: CER × Hinweisgeber-RL (RL (EU) 2019/1937) -/

/-- Textgeprüfter Befund gegen `02019L1937-20241230`: Weder die CER-Richtlinie (`RL (EU) 2022/2557`)
    noch ihre aufgehobene Vorgängerin (`RL 2008/114/EG`) ist im Anhang der Hinweisgeber-RL
    aufgeführt (`false`), wohl aber **NIS-1** (`RL (EU) 2016/1148` in Anhang Teil I.J Ziff. iii,
    dynamisch ersetzt durch NIS-2) sowie die **DSGVO** (Anhang Teil I.J Ziff. ii) und sektorale
    Unionsrechtsakte (Teil I.B, I.D, I.E, I.F, I.G, I.H). -/
def cerDirektInAnhangHinweisgeberRL : Bool := false
def rl2008_114DirektInAnhangHinweisgeberRL : Bool := false

/-- Sachverhalt zur getrennten Prüfung des objektiven sachlichen Anwendungsbereichs und des
    ex-ante primären Hinweisgeberschutzes bei Meldung eines CER-bezogenen Verstoßes.
    Der Parameter `personenKategorieArt4` bezeichnet dabei ausschließlich die **Rolle der meldenden
    Person für die konkret geprüfte Meldung**: Die Ausgabe `.nein` für `.mittler`,
    `.verbundenerDritter` und `.verbundeneJuristischePerson` betrifft nur Personen, die
    ausschließlich in einer Art.-4-Abs.-4-Rolle für die geprüfte Meldung eingegeben werden; eine
    natürliche Person in einer Doppelrolle fällt für ihre eigene qualifizierte Meldung unter ihre
    primäre Rolle nach Art. 4 Abs. 1–3 (z. B. `.arbeitnehmerArt45AEUV`). -/
structure MeldeSchutzSachverhaltCer where
  /-- Betrifft der gemeldete CER-Verstoß zugleich Cybersicherheit / Netz- und Informationssysteme
      unter NIS-2 (dynamischer Zugang über Anhang Teil I.J Ziff. iii RL 2019/1937)? -/
  ueberschneidungNis2AnhangIJiii : Option Bool
  /-- Betrifft der gemeldete Verstoß zugleich Datenschutzrecht (z. B. rechtswidrige
      Zuverlässigkeitsüberprüfung nach Art. 14 CER / Art. 10 DSGVO → Anhang Teil I.J Ziff. ii)? -/
  ueberschneidungDsgvoAnhangIJii : Option Bool
  /-- Betrifft der gemeldete Verstoß zugleich einen weiteren im Anhang Teil I der RL (EU) 2019/1937
      gelisteten sektoralen Unionsrechtsakt (z. B. Verkehrssicherheit I.D, Umwelt I.E, Lebensmittel
      I.G, Gesundheit I.H, Finanzdienstleistungen I.B)? -/
  ueberschneidungSonstigerAnhangIRechtsakt : Option Bool
  /-- Nationale Ausdehnung des sachlichen Anwendungsbereichs auf CER-Verstöße nach Art. 2 Abs. 2
      RL (EU) 2019/1937. -/
  nationaleAusdehnungArt2Abs2 : Option Bool
  /-- Vorrang- und Ausschlusslage nach Art. 3 Abs. 1–3 RL (EU) 2019/1937 (insb. Verschlusssachen
      Art. 3 Abs. 3 Buchst. a und nationale Sicherheit Art. 3 Abs. 2 Satz 1!). -/
  vorrangLageArt3 : EuLawLean.Hinweisgeber.VorrangUndAusschlussLageArt3
  /-- Ist die meldende Person eine natürliche Person (Art. 5 Nr. 7 RL (EU) 2019/1937)? -/
  istNatuerlichePersonArt5Nr7 : Bool
  /-- Rolle der meldenden Person für die konkret geprüfte Meldung (Art. 4 Abs. 1–4). -/
  personenKategorieArt4 : EuLawLean.Hinweisgeber.PersonenKategorieArt4
  /-- Wurden die Informationen im beruflichen Kontext erlangt (Art. 4 Abs. 1, Art. 5 Nr. 9)? -/
  informationenImBeruflichenKontext : Option Bool
  /-- Ex-ante Schutzvoraussetzungen nach Art. 6 Abs. 1 Buchst. a–b (inkl. hinreichendem Grund zur
      Annahme des Anwendungsbereichs zum Meldezeitpunkt gemäß ErwG 32!). -/
  schutzLageArt6 : EuLawLean.Hinweisgeber.SchutzLageArt6
  /-- Art. 21 Abs. 2 & Abs. 7: Hinreichender Grund zur Annahme, dass die Meldung zur Aufdeckung
      notwendig war (für Haftungsausschluss bei Geschäftsgeheimnissen/Vertraulichkeit). -/
  hinreichenderGrundNotwendigkeitArt21 : Option Bool
deriving DecidableEq, Repr

/-- Ergebnisprofil der Live-Brücke 5B (CER × Hinweisgeber-RL) mit strikter Trennung zwischen
    objektivem Anwendungsbereich und ex-ante primärem Hinweisgeberschutz. -/
structure MeldeSchutzProfilCer where
  /-- Objektiver sachlicher Anwendungsbereich (Art. 2–3 RL (EU) 2019/1937): bei rein physischem
      CER-Verstoß ohne Sektorüberschneidung und ohne Art.-2-Abs.-2-Ausdehnung objektiv `.nein`! -/
  sachlichErfasstObjektivRL2019_1937 : Ergebnis
  /-- Ex-ante voller primärer Hinweisgeberschutz (Art. 3, Art. 4 Abs. 1–3, Art. 5 Nr. 7, Art. 6
      Abs. 1 & ErwG 32): kann bei gutgläubigem Irrtum über den Anwendungsbereich auch dann `.ja`
      sein, wenn der Verstoß objektiv außerhalb von Anhang Teil I liegt! -/
  vollerWhistleblowerSchutzRL2019_1937 : Ergebnis
  /-- Haftungsausschluss bei Offenlegung vertraulicher CER-Informationen oder Geschäftsgeheimnisse
      (Art. 21 Abs. 2 & Abs. 7 RL (EU) 2019/1937, live über
      `Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7`). -/
  haftungsausschlussGeheimnisArt21Abs7 : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke 5B: Ruft unmittelbar `Hinweisgeber.sachlichErfasstArt2`,
    `Hinweisgeber.anwendbarNachArt3`, `Hinweisgeber.istPrimaererHinweisgeberArt4`,
    `Hinweisgeber.persoenlichErfasstArt4`, `Hinweisgeber.schutzAnspruchArt6Abs1` und
    `Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7` auf. -/
def pruefeMeldeSchutzCerHinweisgeber (m : MeldeSchutzSachverhaltCer) : MeldeSchutzProfilCer :=
  let anwendbarArt3 := EuLawLean.Hinweisgeber.anwendbarNachArt3 m.vorrangLageArt3
  -- Objektive sachliche Erfassung (Art. 2 Abs. 1 & 2): Kleene-Disjunktion aller Anhang-I-Brücken
  -- und der nationalen Ausdehnung nach Art. 2 Abs. 2 (CER selbst steht nicht im Anhang!).
  let wegNis2 :=
    match m.ueberschneidungNis2AnhangIJiii with
    | some true => EuLawLean.Hinweisgeber.sachlichErfasstArt2 (.anhangRechtsakt .datenschutzUndNetzsicherheit) none
    | some false => .nein
    | none => .offen
  let wegDsgvo :=
    match m.ueberschneidungDsgvoAnhangIJii with
    | some true => EuLawLean.Hinweisgeber.sachlichErfasstArt2 (.anhangRechtsakt .datenschutzUndNetzsicherheit) none
    | some false => .nein
    | none => .offen
  let wegSektor :=
    match m.ueberschneidungSonstigerAnhangIRechtsakt with
    | some true => EuLawLean.Hinweisgeber.sachlichErfasstArt2 (.anhangRechtsakt .verkehrssicherheit) none
    | some false => .nein
    | none => .offen
  let wegNational :=
    EuLawLean.Hinweisgeber.sachlichErfasstArt2 .nichtInArt2Abs1 m.nationaleAusdehnungArt2Abs2
  let sachlichArt2 :=
    ergebnisOder (ergebnisOder wegNis2 wegDsgvo) (ergebnisOder wegSektor wegNational)
  let sachlichObjektiv := ergebnisUnd anwendbarArt3 sachlichArt2
  -- Ex-ante primärer Hinweisgeberschutz (Art. 3, Art. 4 Abs. 1–3, Art. 5 Nr. 7, Art. 6 Abs. 1 & ErwG 32)
  let primaererStatus : Ergebnis :=
    if !m.istNatuerlichePersonArt5Nr7 ||
       !EuLawLean.Hinweisgeber.istPrimaererHinweisgeberArt4 m.personenKategorieArt4 then
      .nein
    else
      EuLawLean.Hinweisgeber.persoenlichErfasstArt4 m.personenKategorieArt4
        m.informationenImBeruflichenKontext
  let schutzArt6 := EuLawLean.Hinweisgeber.schutzAnspruchArt6Abs1 m.schutzLageArt6
  let vollerSchutz := ergebnisUnd anwendbarArt3 (ergebnisUnd primaererStatus schutzArt6)
  let haftungsAusschluss :=
    EuLawLean.Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7
      { schutzVoraussetzungenErfuellt := vollerSchutz
        keineArt3Abs2Abs3Sperre := anwendbarArt3
        hinreichenderGrundNotwendigkeit := m.hinreichenderGrundNotwendigkeitArt21
        beschaffungEigenstaendigeStraftat := some false }
  { sachlichErfasstObjektivRL2019_1937 := sachlichObjektiv
    vollerWhistleblowerSchutzRL2019_1937 := vollerSchutz
    haftungsausschlussGeheimnisArt21Abs7 := haftungsAusschluss }

private theorem hinweisgeber_ergebnisUnd_monoton {a₁ a₂ b₁ b₂ : Ergebnis}
    (ha : ergebnisInfoLe a₁ a₂) (hb : ergebnisInfoLe b₁ b₂) :
    ergebnisInfoLe (EuLawLean.Hinweisgeber.ergebnisUnd a₁ b₁)
      (EuLawLean.Hinweisgeber.ergebnisUnd a₂ b₂) := by
  cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;>
    simp_all [ergebnisInfoLe, EuLawLean.Hinweisgeber.ergebnisUnd]

private theorem hinweisgeber_vonOption_monoton {a b : Option Bool} (h : optionBoolInfoLe a b) :
    ergebnisInfoLe (EuLawLean.Hinweisgeber.vonOption a) (EuLawLean.Hinweisgeber.vonOption b) := by
  cases a <;> cases b <;> simp_all [optionBoolInfoLe, EuLawLean.Hinweisgeber.vonOption, ergebnisInfoLe]

theorem pruefeMeldeSchutzCerHinweisgeber_monoton
    {m₁ m₂ : MeldeSchutzSachverhaltCer}
    (hArt3 : m₁.vorrangLageArt3 = m₂.vorrangLageArt3)
    (hNat : m₁.istNatuerlichePersonArt5Nr7 = m₂.istNatuerlichePersonArt5Nr7)
    (hKat : m₁.personenKategorieArt4 = m₂.personenKategorieArt4)
    (hWeg : m₁.schutzLageArt6.meldeweg = m₂.schutzLageArt6.meldeweg)
    (hWegOk : ergebnisInfoLe m₁.schutzLageArt6.wegVoraussetzungenErfuellt
      m₂.schutzLageArt6.wegVoraussetzungenErfuellt)
    (hNis2 : optionBoolInfoLe m₁.ueberschneidungNis2AnhangIJiii m₂.ueberschneidungNis2AnhangIJiii)
    (hDsgvo : optionBoolInfoLe m₁.ueberschneidungDsgvoAnhangIJii m₂.ueberschneidungDsgvoAnhangIJii)
    (hSek : optionBoolInfoLe m₁.ueberschneidungSonstigerAnhangIRechtsakt
      m₂.ueberschneidungSonstigerAnhangIRechtsakt)
    (hExt : optionBoolInfoLe m₁.nationaleAusdehnungArt2Abs2 m₂.nationaleAusdehnungArt2Abs2)
    (hKont : optionBoolInfoLe m₁.informationenImBeruflichenKontext
      m₂.informationenImBeruflichenKontext)
    (hWahr : optionBoolInfoLe m₁.schutzLageArt6.hinreichenderGrundWahrheit
      m₂.schutzLageArt6.hinreichenderGrundWahrheit)
    (hAnw : optionBoolInfoLe m₁.schutzLageArt6.hinreichenderGrundAnwendungsbereich
      m₂.schutzLageArt6.hinreichenderGrundAnwendungsbereich)
    (hNotw : optionBoolInfoLe m₁.hinreichenderGrundNotwendigkeitArt21
      m₂.hinreichenderGrundNotwendigkeitArt21) :
    ergebnisInfoLe (pruefeMeldeSchutzCerHinweisgeber m₁).sachlichErfasstObjektivRL2019_1937
      (pruefeMeldeSchutzCerHinweisgeber m₂).sachlichErfasstObjektivRL2019_1937 ∧
    ergebnisInfoLe (pruefeMeldeSchutzCerHinweisgeber m₁).vollerWhistleblowerSchutzRL2019_1937
      (pruefeMeldeSchutzCerHinweisgeber m₂).vollerWhistleblowerSchutzRL2019_1937 ∧
    ergebnisInfoLe (pruefeMeldeSchutzCerHinweisgeber m₁).haftungsausschlussGeheimnisArt21Abs7
      (pruefeMeldeSchutzCerHinweisgeber m₂).haftungsausschlussGeheimnisArt21Abs7 := by
  have hSachl : ergebnisInfoLe
      (pruefeMeldeSchutzCerHinweisgeber m₁).sachlichErfasstObjektivRL2019_1937
      (pruefeMeldeSchutzCerHinweisgeber m₂).sachlichErfasstObjektivRL2019_1937 := by
    unfold pruefeMeldeSchutzCerHinweisgeber
    dsimp only
    rw [hArt3]
    apply ergebnisUnd_monoton (ergebnisInfoLe_refl _)
    apply ergebnisOder_monoton
    · apply ergebnisOder_monoton
      · cases h1 : m₁.ueberschneidungNis2AnhangIJiii <;>
        cases h2 : m₂.ueberschneidungNis2AnhangIJiii <;>
        simp_all [optionBoolInfoLe, EuLawLean.Hinweisgeber.sachlichErfasstArt2, ergebnisInfoLe]
      · cases h1 : m₁.ueberschneidungDsgvoAnhangIJii <;>
        cases h2 : m₂.ueberschneidungDsgvoAnhangIJii <;>
        simp_all [optionBoolInfoLe, EuLawLean.Hinweisgeber.sachlichErfasstArt2, ergebnisInfoLe]
    · apply ergebnisOder_monoton
      · cases h1 : m₁.ueberschneidungSonstigerAnhangIRechtsakt <;>
        cases h2 : m₂.ueberschneidungSonstigerAnhangIRechtsakt <;>
        simp_all [optionBoolInfoLe, EuLawLean.Hinweisgeber.sachlichErfasstArt2, ergebnisInfoLe]
      · unfold EuLawLean.Hinweisgeber.sachlichErfasstArt2
        exact hinweisgeber_vonOption_monoton hExt
  have hSchutz : ergebnisInfoLe
      (pruefeMeldeSchutzCerHinweisgeber m₁).vollerWhistleblowerSchutzRL2019_1937
      (pruefeMeldeSchutzCerHinweisgeber m₂).vollerWhistleblowerSchutzRL2019_1937 := by
    unfold pruefeMeldeSchutzCerHinweisgeber
    dsimp only
    rw [hArt3, hNat, hKat]
    apply ergebnisUnd_monoton (ergebnisInfoLe_refl _)
    apply ergebnisUnd_monoton
    · by_cases hP : (!m₂.istNatuerlichePersonArt5Nr7 ||
          !EuLawLean.Hinweisgeber.istPrimaererHinweisgeberArt4 m₂.personenKategorieArt4) = true
      · simp [hP, ergebnisInfoLe]
      · simp only [hP]
        cases m₂.personenKategorieArt4 <;>
          simp [EuLawLean.Hinweisgeber.persoenlichErfasstArt4,
            EuLawLean.Hinweisgeber.istPrimaererHinweisgeberArt4,
            EuLawLean.Hinweisgeber.istMittelbarGeschuetztArt4Abs4] <;>
          first | exact ergebnisInfoLe_refl _ | exact hinweisgeber_vonOption_monoton hKont
    · unfold EuLawLean.Hinweisgeber.schutzAnspruchArt6Abs1
      rw [hWeg]
      apply hinweisgeber_ergebnisUnd_monoton
      · exact hinweisgeber_ergebnisUnd_monoton
          (hinweisgeber_vonOption_monoton hWahr) (hinweisgeber_vonOption_monoton hAnw)
      · cases m₂.schutzLageArt6.meldeweg <;> first | exact ergebnisInfoLe_refl _ | exact hWegOk
  refine ⟨hSachl, hSchutz, ?_⟩
  change ergebnisInfoLe
    (EuLawLean.Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7
      { schutzVoraussetzungenErfuellt :=
          (pruefeMeldeSchutzCerHinweisgeber m₁).vollerWhistleblowerSchutzRL2019_1937
        keineArt3Abs2Abs3Sperre := EuLawLean.Hinweisgeber.anwendbarNachArt3 m₁.vorrangLageArt3
        hinreichenderGrundNotwendigkeit := m₁.hinreichenderGrundNotwendigkeitArt21
        beschaffungEigenstaendigeStraftat := some false })
    (EuLawLean.Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7
      { schutzVoraussetzungenErfuellt :=
          (pruefeMeldeSchutzCerHinweisgeber m₂).vollerWhistleblowerSchutzRL2019_1937
        keineArt3Abs2Abs3Sperre := EuLawLean.Hinweisgeber.anwendbarNachArt3 m₂.vorrangLageArt3
        hinreichenderGrundNotwendigkeit := m₂.hinreichenderGrundNotwendigkeitArt21
        beschaffungEigenstaendigeStraftat := some false })
  unfold EuLawLean.Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7
  dsimp only
  apply hinweisgeber_ergebnisUnd_monoton
  · rw [hArt3]
    exact hinweisgeber_ergebnisUnd_monoton hSchutz (ergebnisInfoLe_refl _)
  · exact hinweisgeber_vonOption_monoton hNotw

/-! ## Gesamt-Stichtagschronologie (2023–2029) über CER, DelVO 2023/2450, NIS-2, DORA, Open Data & KI-VO -/

/-- Chronologische Meilensteine des Zusammenspiels zwischen CER, DelVO 2023/2450, NIS-2, DORA,
    Open Data (Aufhebung RL 2008/114/EG) und KI-VO (Art. 113). -/
def gesamtChronologieCerBruecken : List (DatumZahl × String) :=
  [ (datumInkrafttretenCER, "CER, NIS-2 & DORA: Inkrafttreten (16. 1. 2023)"),
    (datumDelVO2023_2450BefugnisFrist, "CER Art. 5 Abs. 1: Frist DelVO wesentliche Dienste (17. 11. 2023)"),
    (datumInkrafttretenDelVO2023_2450, "DelVO (EU) 2023/2450: Inkrafttreten (19. 11. 2023)"),
    (datumUmsetzungsfristCER, "CER Art. 26 & NIS-2 Art. 41: Umsetzungsfrist (17. 10. 2024)"),
    (datumAnwendungsbeginnCER, "CER, NIS-2 & Aufhebung RL 2008/114/EG (Open-Data-Verweis) (18. 10. 2024)"),
    (EuLawLean.DORA.geltungsbeginnDatum, "DORA Art. 64 & NIS-2 ENISA-Register Art. 27 (17. 1. 2025)"),
    (EuLawLean.NIS2.datumEinrichtungslisteFrist, "NIS-2 Art. 3 Abs. 3: Nationale Einrichtungsliste (17. 4. 2025)"),
    (datumStrategieUndMsRisikobewertungFrist, "CER Art. 4–5: Resilienzstrategie & MS-Risikobewertung (17. 1. 2026)"),
    (datumErmittlungKritischeEinrichtungenFrist, "CER Art. 6 Abs. 1: Ermittlung kritischer Einrichtungen (17. 7. 2026)"),
    (EuLawLean.AIAct.geltungsbeginn .allgemeinUndArt50UndArt101, "KI-VO Art. 113: Allgemeiner Geltungsbeginn (2. 8. 2026)"),
    (datumKommissionUmsetzungsberichtFrist, "CER Art. 25 Abs. 1: Umsetzungsbericht Kommission (17. 7. 2027)"),
    (EuLawLean.AIAct.geltungsbeginn .hochrisikoAnhangIII, "KI-VO Art. 113 Abs. 3 Buchst. c Ziff. i: Anhang III Nr. 2 (2. 12. 2027)"),
    (datumZentraleAnlaufstelleBerichtFrist, "CER Art. 9 Abs. 3: Erster Zweijahresbericht Anlaufstellen (17. 7. 2028)"),
    (EuLawLean.AIAct.geltungsbeginn .hochrisikoAnhangI, "KI-VO Art. 113 Abs. 3 Buchst. c Ziff. ii: Anhang I (2. 8. 2028)"),
    (datumKommissionUeberpruefungFrist, "CER Art. 25 Abs. 2: Erster Überprüfungsbericht Kommission (17. 6. 2029)") ]

/-- Alle 15 Meilensteine der Gesamt-Stichtagschronologie sind streng chronologisch geordnet. -/
theorem gesamtChronologieCerBruecken_streng_geordnet :
    (gesamtChronologieCerBruecken.zip gesamtChronologieCerBruecken.tail).all
      (fun p => p.1.1 < p.2.1) = true := by
  decide

/-! ## Beweise für alle 5 Live-Cross-Act-Brücken -/

/-- **Brücke 1 (CER × NIS-2)**:
    1. Ein kleines Trinkwasserunternehmen (`20` Beschäftigte, unterhalb der NIS-2-KMU-Schwelle)
       wird allein durch seine Ermittlung nach CER Art. 6 automatisch zu einer `.wesentlich`-
       Einrichtung unter NIS-2 (**Art. 2 Abs. 3 & Art. 3 Abs. 1 Buchst. f NIS-2**), während
       CER-Kapitel III in den ersten 9 Monaten noch nicht gilt (zeitliche Schere!).
    2. Eine Einrichtung der digitalen Infrastruktur (Anhang Nr. 8) ist kraft **Art. 8 CER** von
       CER-Kapitel III, IV und VI freigestellt (`.nein`), bleibt aber unter CER-Kapitel II erfasst
       (`.ja`) und ist unter NIS-2 `.wesentlich`.
    3. Bei einer Erstmeldung nach `26 h` mit bestätigter operativer Unmöglichkeit bleibt CER
       Art. 15 Abs. 1 eingehalten (`.ja`), während NIS-2 Art. 23 Abs. 4 Buchst. a zwingend `.nein`
       liefert (keine operative Ausnahme in NIS-2!). -/
theorem bruecke1_cer_nis2_einstufung_art8_und_meldefristen :
    let kleinDaten : EuLawLean.NIS2.UnternehmensDaten :=
      { beschaeftigte := 20
        jahresumsatzEuro := 3_000_000
        jahresbilanzsummeEuro := 2_000_000
        oeffentlicheBeteiligungMind25Prozent := false
        aggregierteKlasseMitPartnern := some none
        mitgliedstaatWendetUnabhaengigkeitErwG16An := some false }
    let cerTrinkwasser : EinstufungsSachverhaltArt6 :=
      { stichtag := datumErmittlungKritischeEinrichtungenFrist
        umgesetzt := some true
        sektor := .trinkwasser
        erbringtWesentlichenDienstArt6Abs2a := some true
        imHoheitsgebietTaetigUndInfrastrukturDortArt6Abs2b := some true
        erheblicheStoerungArt6Abs2c := some true
        ausschlussLage := keineAusschluesseArt1 }
    let cerDigital : EinstufungsSachverhaltArt6 :=
      { cerTrinkwasser with sektor := .digitaleInfrastruktur }
    let nis2KleinTrinkwasser : EuLawLean.NIS2.GeltungsSachverhalt :=
      { datum := datumErmittlungKritischeEinrichtungenFrist
        rolle := .sonstigeAnhangI .trinkwasser
        groessenDaten := some kleinDaten
        erbringtDiensteOderTaetigkeitInUnion := some true
        istJustizParlamentOderZentralbank := some false
        oeffentlicheVerwaltungSicherheitVerteidigungStrafverfolgung := some false
        nationaleAusnahmeSicherheitArt2Abs8 := some .keine
        doraArt2Abs4NationalAusgenommen := some false
        istKritischeEinrichtungCER := some false
        einstufungArt2Abs2BbisE := some .nichtEingestuft
        altBetreiberWesentlicherDiensteArt3Abs1g := some false
        mitgliedstaatNutztOptInArt2Abs5 := some false }
    let nis2Digital : EuLawLean.NIS2.GeltungsSachverhalt :=
      { nis2KleinTrinkwasser with rolle := .sonstigeAnhangI .digitaleInfrastruktur }
    let pWasser := pruefeCerNis2StatusUndGeltung cerTrinkwasser ⟨5, 0⟩ nis2KleinTrinkwasser
    let pDigital := pruefeCerNis2StatusUndGeltung cerDigital ⟨12, 0⟩ nis2Digital
    let vorfall26h : VorfallMeldungSachverhaltArt15 :=
      { erheblicheStoerungOderPotenzial := some true
        stundenBisErstmeldung := 26
        unverzueglichGemeldet := some true
        operativUnmoeglich := some true
        dauerBerichtAbErstmeldung := ⟨1, 0⟩
        dauerBerichtAbVorfall := ⟨1, 0⟩
        betroffeneMitgliedstaaten := 2 }
    let mVergleich :=
      vergleicheMeldefristenCerUndNis2 .art15Abs1AbErstmeldung vorfall26h 30 true false ⟨1, 0⟩ none none
    -- Ohne CER wäre das Kleinunternehmen unter NIS-2 .nichtErfasst:
    EuLawLean.NIS2.klassifiziereEinrichtung nis2KleinTrinkwasser = .nichtErfasst ∧
    -- Mit CER-Ermittlung wird es automatisch .wesentlich unter NIS-2, obwohl CER Kap. III noch im Anlauf steht:
    pWasser.cerKapitelIIAnwendbar = .ja ∧
    pWasser.cerKapitelIII_IV_VI_KraftUnionsrechts = .ja ∧
    pWasser.cerKapitelIIIZeitlichAktiv = .nein ∧
    pWasser.nis2EinrichtungsArt = .wesentlich ∧
    pWasser.zeitlicheSchereNis2OhneCerKapitelIII = .ja ∧
    -- Digitale Infrastruktur: Art. 8 CER sperrt Kap. III–VI, aber NIS-2 bleibt .wesentlich:
    pDigital.cerKapitelIIAnwendbar = .ja ∧
    pDigital.cerKapitelIII_IV_VI_KraftUnionsrechts = .nein ∧
    pDigital.nis2EinrichtungsArt = .wesentlich ∧
    -- Meldefristen-Divergenz bei 26h mit operativer Unmöglichkeit und 30h bei Vertrauensdiensteanbieter:
    mVergleich.cerErstmeldung24h = .ja ∧
    mVergleich.nis2Fruehwarnung24h = .nein ∧
    mVergleich.nis2Vorfallmeldung72hBzw24hVda = .nein ∧
    mVergleich.cerAusfuehrlicherBericht1Monat = true ∧
    mVergleich.nis2Abschlussbericht1Monat = .ja := by
  decide

/-- **Brücke 2 (CER × DORA — inkl. Postgiroamt Art. 2 Abs. 3 Buchst. f & Dreifach-Freistellung
    Art. 2 Abs. 4 DORA + Art. 2 Abs. 10 NIS-2 + Art. 8 CER)**:
    Beweist im Lean-Kernel alle drei Finanzsektor-Konstellationen für eine nach CER Art. 6 im
    Sektor Nr. 3 (Bankwesen) ermittelte Einrichtung:
    1. Reguläres Kreditinstitut → `.doraGiltUndCerArt8Greift`;
    2. Postgiroamt (DORA Art. 2 Abs. 3 Buchst. f) → `.doraAusnahmeArt2Abs3UndCerArt8NurNis2GiltWeiter`
       (DORA = `.nein`, CER Kap. III–VI = `.nein`, NIS-2 gilt weiter);
    3. National nach Art. 2 Abs. 4 DORA ausgenommene CRD-Art.-2-Abs.-5-Nr.-4–23-Stelle →
       `.dreifachFreistellungWederDoraNochNis2NochCerKapIII` (weder DORA noch NIS-2 noch CER
       Kap. III, IV, VI gelten auf Unionsebene!). -/
theorem bruecke2_cer_dora_drei_finanzregimes_und_dreifachfreistellung :
    let cerBank : EinstufungsSachverhaltArt6 :=
      { stichtag := datumErmittlungKritischeEinrichtungenFrist
        umgesetzt := some true
        sektor := .bankwesen
        erbringtWesentlichenDienstArt6Abs2a := some true
        imHoheitsgebietTaetigUndInfrastrukturDortArt6Abs2b := some true
        erheblicheStoerungArt6Abs2c := some true
        ausschlussLage := keineAusschluesseArt1 }
    let doraBasis : EuLawLean.DORA.GeltungsSachverhalt :=
      { datum := datumErmittlungKritischeEinrichtungenFrist
        kategorie := .finanzunternehmen .kreditinstitut
        groesse := some ⟨500, 100_000_000, 500_000_000⟩
        kleinerAifVerwalterArt3Abs2Aifmd := some false
        kleinesVersicherungsunternehmenArt4SolvII := some false
        ebavVersorgungsanwaerter := none
        mifidAusnahmeArt2Oder3 := some false
        postgiroamtArt2Abs5Nr3Crd := some false
        crdArt2Abs5Nr4Bis23Stelle := some false
        mitgliedstaatNutztArt2Abs4Ausnahme := some false
        betrifftGrundlegendeStaatsfunktionArt1Abs3 := some false }
    let doraPostgiro : EuLawLean.DORA.GeltungsSachverhalt :=
      { doraBasis with postgiroamtArt2Abs5Nr3Crd := some true }
    let doraOptOutAbs4 : EuLawLean.DORA.GeltungsSachverhalt :=
      { doraBasis with
        crdArt2Abs5Nr4Bis23Stelle := some true
        mitgliedstaatNutztArt2Abs4Ausnahme := some true }
    let mLevel1 : EuLawLean.DORA.MeldeStufenSachverhalt :=
      { stufe := .erstmeldung
        rtsFristStunden := none
        verstricheneStunden := 12
        statusOderHandhabungErheblichGeaendert := none
        behordenAntragZwischenmeldung := none
        ursachenanalyseAbgeschlossen := none
        tatsaechlicheAuswirkungenBezifferbar := none
        minderungsmassnahmenGetroffen := false }
    let pReg := pruefeCerDoraVerhaeltnis .wortlautDeWenigerAls15 cerBank doraBasis (some false) (some true) mLevel1
    let pPost := pruefeCerDoraVerhaeltnis .wortlautDeWenigerAls15 cerBank doraPostgiro (some false) (some true) mLevel1
    let pOptOut := pruefeCerDoraVerhaeltnis .wortlautDeWenigerAls15 cerBank doraOptOutAbs4 (some false) (some true) mLevel1
    pReg.doraAnwendbar = .ja ∧
    pReg.cerKapitelIII_IV_VI = .nein ∧
    pReg.finanzRegime = .doraGiltUndCerArt8Greift ∧
    pReg.doraMeldefristLevel1 = .offen ∧
    pPost.doraAnwendbar = .nein ∧
    pPost.cerKapitelIII_IV_VI = .nein ∧
    pPost.doraNis2Verhaeltnis = .nis2GiltWeiterWegenDoraAusnahme ∧
    pPost.finanzRegime = .doraAusnahmeArt2Abs3UndCerArt8NurNis2GiltWeiter ∧
    pOptOut.doraAnwendbar = .nein ∧
    pOptOut.cerKapitelIII_IV_VI = .nein ∧
    pOptOut.doraNis2Verhaeltnis = .doppelbefreiungDoraArt2Abs4UndNis2Art2Abs10 ∧
    pOptOut.finanzRegime = .dreifachFreistellungWederDoraNochNis2NochCerKapIII := by
  decide

/-- **Brücke 3 (CER Art. 27 × Open-Data-RL Art. 1 Abs. 2 Buchst. e)**:
    Für ein ansonsten zugängliches Dokument im neuen CER-Sektor `.trinkwasser` (der nicht unter die
    alte RL 2008/114/EG fiel) divergieren ab dem `18. 10. 2024` die beiden Lesarten zur gebrochenen
    Art.-27-Umleitung (teleologisch `.nein` = geschützt vs. strenger Wortlaut `.ja` = im Open-Data-
    Anwendungsbereich); besteht hingegen eine nationale Zugangsbeschränkung nach Buchst. d Ziff. i /
    Buchst. f, fängt diese die Lücke unter beiden Lesarten auf (`.nein`). -/
theorem bruecke3_cer_art27_open_data_umleitung_und_auffang :
    let fallOffen : EuLawLean.OpenData.AnwendungsbereichFall :=
      { stichtag := datumAnwendungsbeginnCER
        umgesetzt := some true
        inhaber := .oeffentlicheStelle
        vorhandenesDokument := true
        istWeiterverwendungNichtBlossZugang := true
        behoerdenAustauschImAuftrag := false
        forschungsdatenNachArt10Abs2 := some false
        imOeffentlichenAuftrag := some true
        imRahmenDienstleistungAllgemeinesInteresse := none
        unmittelbarWettbewerbArt34 := none
        geistigesEigentumDritter := some false
        zugangAusgeschlossenOderEingeschraenkt := some false
        kritischeInfrastrukturVertraulich := none
        istLogoWappenInsignie := false
        datenschutzSperreArt1Abs2h := some false
        dientOeffentlichemSendeauftrag := none }
    let fallMitZugangssperre : EuLawLean.OpenData.AnwendungsbereichFall :=
      { fallOffen with zugangAusgeschlossenOderEingeschraenkt := some true }
    let pTel := pruefeCerOpenDataVertraulichkeit
      .teleologischeUeberleitungAufCerArt1Abs4Und8 .funktionsgebundenFuerAlle
      .trinkwasser (some true) fallOffen
    let pStreng := pruefeCerOpenDataVertraulichkeit
      .strengerWortlautOhneEntsprechungInCerArt2 .funktionsgebundenFuerAlle
      .trinkwasser (some true) fallOffen
    let pAufgefangen := pruefeCerOpenDataVertraulichkeit
      .strengerWortlautOhneEntsprechungInCerArt2 .funktionsgebundenFuerAlle
      .trinkwasser (some true) fallMitZugangssperre
    let pVorAufhebung := pruefeCerOpenDataVertraulichkeit
      .teleologischeUeberleitungAufCerArt1Abs4Und8 .funktionsgebundenFuerAlle
      .trinkwasser (some true) { fallOffen with stichtag := 20241017 }
    pTel.rl2008_114Aufgehoben = true ∧
    pTel.warAltSektor2008_114 = false ∧
    pTel.openDataWeiterverwendungErfasst = .nein ∧
    pStreng.openDataWeiterverwendungErfasst = .ja ∧
    pAufgefangen.openDataWeiterverwendungErfasst = .nein ∧
    pVorAufhebung.rl2008_114Aufgehoben = false ∧
    pVorAufhebung.openDataWeiterverwendungErfasst = .ja := by
  decide

/-- **Brücke 4 (CER × KI-VO Anhang III Nr. 2 & Art. 113)**:
    1. Exakte sektorale Asymmetrie: Trotz Übernahme von Art. 2 Nr. 4 CER in Art. 3 Nr. 62 KI-VO
       deckt Anhang III Nr. 2 KI-VO genau **6 von 19** CER-Positionen (13 bleiben ungedeckt!).
    2. Doppelte Inversion bei digitaler Infrastruktur: von CER-Kapitel III–VI durch Art. 8
       freigestellt (`true`), aber unter KI-VO Anhang III Nr. 2 ab `2. 12. 2027` hochriskant (`.ja`).
    3. Stichtags-Kante am `1. 12. 2027` (`.nein`) vs. `2. 12. 2027` (`.ja`), während ein
       Sicherheitsbauteil im CER-Sektor `.energie .wasserstoff` selbst ab `2. 12. 2027` nicht unter
       Anhang III Nr. 2 fällt (`.nein`). -/
theorem bruecke4_cer_kivo_asymmetrie_6_von_19_und_stichtage :
    (SektorUndTeilsektorCER.alle.filter sektorInKiVoAnhangIIINr2).length = 6 ∧
    (SektorUndTeilsektorCER.alle.filter (fun p => !sektorInKiVoAnhangIIINr2 p)).length = 13 ∧
    let pVor := pruefeCerKiVoAnhangIIINr2 .kumulativ 20271201 .digitaleInfrastruktur
      (some true) false .keine none false
    let pAb := pruefeCerKiVoAnhangIIINr2 .kumulativ 20271202 .digitaleInfrastruktur
      (some true) false .keine none false
    let pWasserstoff := pruefeCerKiVoAnhangIIINr2 .kumulativ 20271202 (.energie .wasserstoff)
      (some true) false .keine none false
    pVor.kiVoAnhangIIIZeitlichAnwendbar = false ∧
    pVor.hochrisikoNachAnhangIIINr2 = .nein ∧
    pAb.sektorInAnhangIIINr2 = true ∧
    pAb.cerArt8Freigestellt = true ∧
    pAb.kiVoAnhangIIIZeitlichAnwendbar = true ∧
    pAb.hochrisikoNachAnhangIIINr2 = .ja ∧
    pWasserstoff.sektorInAnhangIIINr2 = false ∧
    pWasserstoff.hochrisikoNachAnhangIIINr2 = .nein := by
  decide

/-- **Brücke 5A (Art. 14 CER × Art. 6, 10, 17 DSGVO)**:
    Ohne behördliche Aufsicht und ohne nationale gesetzliche Ermächtigung mit Garantien (Art. 10
    DSGVO) ist eine Strafregisterabfrage durch eine private kritische Einrichtung unrechtmäßig
    (`.nein`) und löst unmittelbar den Löschungsanspruch nach **Art. 17 Abs. 1 Buchst. d DSGVO**
    (`.ja`) aus, sofern keine Ausnahme nach Art. 17 Abs. 3 eingreift; mit gesetzlicher
    Ermächtigung und fortdauernder Notwendigkeit bleibt die Verarbeitung rechtmäßig (`.ja`, kein
    Löschungsanspruch `.nein`). -/
theorem bruecke5a_cer_art14_dsgvo_art10_und_art17 :
    let zCer : ZuverlaessigkeitsPruefungSachverhaltArt14 :=
      { kategorie := .sensibleFunktion
        nationaleBedingungenUndBegruendeterFall := some true
        verhaeltnismaessigUndStriktNotwendig := some true
        ausschliesslicherSicherheitszweck := some true
        identitaetGeprueft := some true
        strafregisterPositionsrelevant := some true
        datenschutzUndNationalrechtGewahrt := some true }
    let ohneArt10 : ZuverlaessigkeitDsgvoSachverhalt :=
      { cerArt14 := zCer
        rechtsgrundlageArt6Abs1 := some true
        unterBehoerdlicherAufsichtArt10 := some false
        gesetzlicheErmaechtigungMitGarantienArt10 := some false
        datenNichtMehrNotwendigArt17Abs1a := some false
        aufbewahrungOderRechtsanspruecheErforderlichArt17Abs3 := some false }
    let mitArt10 : ZuverlaessigkeitDsgvoSachverhalt :=
      { ohneArt10 with gesetzlicheErmaechtigungMitGarantienArt10 := some true }
    (pruefeZuverlaessigkeitCerDsgvo ohneArt10).dsgvoArt6Und10Zulaessig = .nein ∧
    (pruefeZuverlaessigkeitCerDsgvo ohneArt10).gesamtVerarbeitungRechtmaessig = .nein ∧
    (pruefeZuverlaessigkeitCerDsgvo ohneArt10).loeschungsAnspruchArt17 = .ja ∧
    (pruefeZuverlaessigkeitCerDsgvo mitArt10).gesamtVerarbeitungRechtmaessig = .ja ∧
    (pruefeZuverlaessigkeitCerDsgvo mitArt10).loeschungsAnspruchArt17 = .nein := by
  decide

/-- **Brücke 5B (CER × Hinweisgeber-RL — strikte Trennung objektiv vs. ex-ante & Art. 4 Abs. 4)**:
    1. Bei einem rein physischen CER-Verstoß ohne NIS-2-, DSGVO- oder Sektor-Überschneidung und ohne
       nationale Ausdehnung nach Art. 2 Abs. 2 ist `sachlichErfasstObjektivRL2019_1937 = .nein`,
       dennoch genießt eine gutgläubige Arbeitnehmerin (natürliche Person, Art. 4 Abs. 1, Art. 5
       Nr. 7, Art. 6 Abs. 1 Buchst. a & ErwG 32) ex-ante **vollen Schutz** (`.ja`) sowie
       Geheimnis-Haftungsausschluss (`.ja`).
    2. Eine Person in bloßer **Art.-4-Abs.-4-Rolle** (`.mittler`, `.verbundeneJuristischePerson`),
       eine juristische Person (`istNatuerlichePersonArt5Nr7 = false`) oder `.keineMeldung` erhält
       hingegen zwingend `.nein`.
    3. Bei NIS-2-Überschneidung (Anhang Teil I.J Ziff. iii) ist auch der objektive Anwendungsbereich
       eröffnet (`.ja`). -/
theorem bruecke5b_cer_hinweisgeber_objektiv_vs_ex_ante_und_art4_abs4 :
    let basis : MeldeSchutzSachverhaltCer :=
      { ueberschneidungNis2AnhangIJiii := some false
        ueberschneidungDsgvoAnhangIJii := some false
        ueberschneidungSonstigerAnhangIRechtsakt := some false
        nationaleAusdehnungArt2Abs2 := some false
        vorrangLageArt3 := EuLawLean.Hinweisgeber.keineAusschluesseArt3
        istNatuerlichePersonArt5Nr7 := true
        personenKategorieArt4 := .arbeitnehmerArt45AEUV
        informationenImBeruflichenKontext := some true
        schutzLageArt6 :=
          { hinreichenderGrundWahrheit := some true
            hinreichenderGrundAnwendungsbereich := some true
            meldeweg := .externArt10
            wegVoraussetzungenErfuellt := .ja }
        hinreichenderGrundNotwendigkeitArt21 := some true }
    let mitNis2 := { basis with ueberschneidungNis2AnhangIJiii := some true }
    let alsMittler := { basis with personenKategorieArt4 := .mittler }
    let alsJurPerson := { basis with istNatuerlichePersonArt5Nr7 := false }
    let ohneMeldung :=
      { basis with schutzLageArt6 := { basis.schutzLageArt6 with meldeweg := .keineMeldung } }
    (pruefeMeldeSchutzCerHinweisgeber basis).sachlichErfasstObjektivRL2019_1937 = .nein ∧
    (pruefeMeldeSchutzCerHinweisgeber basis).vollerWhistleblowerSchutzRL2019_1937 = .ja ∧
    (pruefeMeldeSchutzCerHinweisgeber basis).haftungsausschlussGeheimnisArt21Abs7 = .ja ∧
    (pruefeMeldeSchutzCerHinweisgeber mitNis2).sachlichErfasstObjektivRL2019_1937 = .ja ∧
    (pruefeMeldeSchutzCerHinweisgeber alsMittler).vollerWhistleblowerSchutzRL2019_1937 = .nein ∧
    (pruefeMeldeSchutzCerHinweisgeber alsJurPerson).vollerWhistleblowerSchutzRL2019_1937 = .nein ∧
    (pruefeMeldeSchutzCerHinweisgeber ohneMeldung).vollerWhistleblowerSchutzRL2019_1937 = .nein := by
  decide

end EuLawLean.CER
