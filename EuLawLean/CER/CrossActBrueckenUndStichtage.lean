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
* **Richtlinie (EU) 2022/2557 (CER-Richtlinie)**, Amtsblatt vom 27. 12. 2022 (`32022L2557`;
  DE/EN/FR unverändert; sprachlich begrenzte Berichtigungen `32022L2557R(01)` vom 30. 3. 2023
  [FI/HR] und `32022L2557R(02)` vom 16. 10. 2025 [HU]), und **Delegierte Verordnung (EU) 2023/2450**,
  Amtsblatt vom 30. 10. 2023 (`32023R2450`).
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
   * Einstufung einer **tatsächlich nach Art. 6 CER ermittelten** kritischen Einrichtung als
     `.wesentlich` unter NIS-2 unabhängig von ihrer Größe (`Art. 2 Abs. 3 & Art. 3 Abs. 1 Buchst. f
     NIS-2`, vorbehaltlich vorrangiger NIS-2-Ausschlüsse wie Art. 2 Abs. 10 NIS-2; bloße
     Ermittelbarkeit ohne tatsächliche Einstufung stuft ausdrücklich **nicht** hoch!).
   * Saubere Trennung zwischen dem **dauerhaften Art.-8-Ausschluss** der digitalen Infrastruktur
     (Art. 11 sowie Kapitel III, IV und VI CER entfallen dauerhaft, Kapitel II und V bleiben) und
     einer echten **zeitlichen Nachlauf-Schere** (NIS-2 gilt bereits, während CER Kapitel III
     materiell anwendbar ist, aber noch in der 10-Monats-Anlauffrist nach Art. 6 Abs. 3 UAbs. 2
     steht).
   * Fristenvergleich der Vorfallmeldung: `CER Art. 15` (`24 h` mit operativer Unmöglichkeit,
     Erheblichkeits- und Erforderlichkeitsprüfung, keine `72 h`-Stufe, `1 Monat` ausführlicher
     Bericht) vs. `NIS-2 Art. 23 Abs. 4` (eigenständiger Frühwarnungs-Zeitpunkt `24 h` ohne
     operative Ausnahme; `24 h`-Sonderfrist für Vertrauensdiensteanbieter ausschließlich bei
     tatsächlicher Betroffenheit von **Vertrauensdiensten**, sonst `72 h`; `1 Monat`
     Abschlussbericht über `NIS2.meldestufeEingehaltenArt23`).
2. **Brücke 2 — CER × DORA (`EuLawLean.DORA.GeltungUndVerhaeltnismaessigkeit`,
   `EuLawLean.DORA.RisikoUndVorfallmeldung`):**
   * Sektorale Freistellung tatsächlich nach Art. 6 CER ermittelter Einrichtungen in den Sektoren
     Nr. 3 (Bankwesen) und Nr. 4 (Finanzmarktinfrastrukturen) von **Art. 11 sowie Kapiteln III,
     IV und VI CER** durch **Art. 8 CER** (bei Fortgeltung von Kapitel II und V sowie fakultativer
     nationaler Öffnungsklausel nach Art. 8 Satz 2 CER).
   * Vollständige Konsistenz zwischen `DORA.verhaeltnisZuNis2` und `CerDoraNis2FinanzRegime` über
     alle Varianten von `wesentlichOderWichtigNis2` (`none`, `some false`, `some true`):
     - Reguläre Banken, Handelsplätze und CCPs: DORA greift als *lex specialis*, Art. 11 sowie
       Kapitel III, IV und VI CER entfallen über Art. 8.
     - Gesetzliche DORA-Ausnahme nach **Art. 2 Abs. 3 DORA** (z. B. Postgiroamt nach Buchst. f):
       Art. 4 Abs. 1 Satz 2 NIS-2 erhält NIS-2 nur für bereits von NIS-2 erfasste Einrichtungen
       (`some true` → `.doraAusnahmeArt2Abs3UndCerArt8NurNis2GiltWeiter`; `some false` →
       `.doraAusnahmeArt2Abs3UndCerArt8KeinNis2`; `none` → `.offen`).
     - Präzise eingegrenzte **Dreifach-Freistellung** (**Art. 2 Abs. 4 DORA** + **Art. 2 Abs. 10
       NIS-2** + **Art. 8 CER**) für tatsächlich nach Art. 6 CER in Sektor Nr. 3/4 ermittelte
       Finanzunternehmen der einschlägigen CRD-Art.-2-Abs.-5-Nr.-4–23-Kategorie nach wirksamer
       nationaler Ausnahme (unbeschadet von Art. 8 Satz 2 CER und CER Kapitel II).
3. **Brücke 3 — CER × Open Data (`EuLawLean.OpenData.GeltungVerfahrenUndAusnahmen`):**
   * Exakte Abbildung des Tatbestands des **Art. 1 Abs. 2 Buchst. e Open-Data-RL**: Ausschluss
     greift ausschließlich, wenn das Dokument **wegen** seiner Eigenschaft als vertrauliche
     Infrastrukturschutzinformation **nicht oder nur eingeschränkt zugänglich** ist (ein frei
     zugängliches Dokument wird weder in der strengen noch in der teleologischen Lesart
     ausgeschlossen; Art. 1 Abs. 4 und Abs. 8 CER begründen keine eigenständige Zugangssperre!).
   * Saubere Trennung zwischen der Altqualifikation vor dem `18. 10. 2024` nach **Art. 2 Buchst. d
     i. V. m. Art. 2 Buchst. a RL 2008/114/EG** (allgemeine Infrastrukturdefinition, abgegrenzt von
     den zwei Altsektoren für *europäische* kritische Infrastrukturen nach Art. 3/Anhang I) und
     der ab dem `18. 10. 2024` geltenden Umleitung nach **Art. 27 Satz 2 CER** (Verweisungsbefund
     ohne eigenständigen neuen Weiterverwendungsanspruch gegen fortbestehende nationale
     Zugangsbeschränkungen nach Art. 1 Abs. 2 Buchst. d Ziff. i / Buchst. f Open-Data-RL).
4. **Brücke 4 — CER × AI Act (`EuLawLean.AIAct.GeltungUndVerbote`,
   `EuLawLean.AIAct.HochrisikoUndGPAI`):**
   * **Art. 3 Nr. 62 KI-VO** übernimmt die Begriffsbestimmung „kritische Infrastrukturen“ aus
     **Art. 2 Nr. 4 CER**. 7 von 19 CER-Sektorpositionen (6 direkte Sektorberührungspunkte sowie
     der straßengebundene Teil des öffentlichen Verkehrs) bilden sektorale **Berührungspunkte**
     mit **Anhang III Nr. 2 KI-VO** — keine pauschale sektorale Subsumtion!
   * Konkrete Tatbestandsmodellierung nach Anhang III Nr. 2 KI-VO (`KiVoAnhangIIINr2Gegenstand` +
     bestimmungsgemäßer Einsatz als Sicherheitsbauteil bei Verwaltung und Betrieb): reine Fernkälte
     ist keine Wärmeversorgung (`.nein`), straßengebundener öffentlicher Personenverkehr kann
     Straßenverkehr sein (`.ja`), digitale Infrastruktur erfordert ausdrücklich ihre **Kritikalität**
     (`istKritisch : Option Bool`); Übergangsfristen `2. 12. 2027` (Anhang III) und `2. 8. 2028`
     (Anhang I) nach geltendem Art. 113 KI-VO (`VO (EU) 2026/1744`).
5. **Brücke 5 — CER × DSGVO & Hinweisgeber-RL (`EuLawLean.DSGVO.Betroffenenrechte`,
   `EuLawLean.Hinweisgeber.GeltungUndAnwendungsbereich`,
   `EuLawLean.Hinweisgeber.SchutzUndCrossActBruecken`):**
   * **Teil 5A (Art. 14 CER × DSGVO Art. 6, Art. 10, Art. 17):** Da Art. 14 Abs. 2 CER die
     Datenschutzkonformität (einschl. DSGVO) selbst voraussetzt, fließt das geprüfte Art.-6- und Art.-10-
     Ergebnis konsistent in `cerArt14Zulaessig` ein (keine widersprüchliche Ausgabe `.ja` bei
     `dsgvoArt6Und10Zulaessig = .nein`); Löschungsanspruch live über `DSGVO.art17LoeschungAnspruch`.
   * **Teil 5B (CER × Hinweisgeber-RL):** Textgeprüfter Befund gegen `02019L1937-20241230`: Weder
     `RL (EU) 2022/2557` noch `RL 2008/114/EG` steht im Anhang der Hinweisgeber-RL. Strikte Trennung
     zwischen **objektivem sachlichem Anwendungsbereich** (einschließlich Art. 2 Abs. 1 Buchst. b
     und c, NIS-2/DSGVO/sektorale Anhang-I-Rechtsakte sowie nationaler Ausdehnung nach Art. 2
     Abs. 2), **ex-ante primärem Hinweisgeberschutz** (Art. 3, Art. 4 Abs. 1–4, Art. 5 Nr. 7,
     Art. 6 Abs. 1 & ErwG 32) sowie den getrennten Haftungsausschlüssen für die **Meldung**
     (**Art. 21 Abs. 2 & 7**) und die **Informationsbeschaffung** (**Art. 21 Abs. 3** mit
     explizitem Parameter `beschaffungEigenstaendigeStraftatArt21Abs3`).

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

/-! ## Wörtliche Brücken-Zitate (`32022L2557`, `02024R1689-20260727`, `02016R0679-20160504`, `32019L1024`, `02019L1937-20241230`) -/

def cer_art8_finanz_und_digital : Zitat := zitat "32022L2557" "Art. 8"
  "Die Mitgliedstaaten stellen sicher, dass Artikel 11 und die Kapitel III, IV und VI nicht für \
  die von ihnen ermittelten kritischen Einrichtungen in den Sektoren gelten, die unter den \
  Nummern 3, 4 und 8 in der Tabelle im Anhang aufgeführt sind."

def cer_art15_1_meldefrist : Zitat := zitat "32022L2557" "Art. 15 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass außer wenn dies in operativer Hinsicht nicht möglich \
  ist, kritische Einrichtungen eine erste Meldung bis spätestens 24 Stunden, nachdem sie sich \
  eines Sicherheitsvorfalls bewusst geworden sind, übermitteln, gegebenenfalls gefolgt von einem \
  ausführlichen Bericht spätestens einen Monat danach."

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

/-- Ergebnisprofil der Live-Brücke 1 zwischen **CER** (Art. 1 Abs. 2, Art. 6 Abs. 1–3, Art. 8) und
    **NIS-2** (Art. 2 Abs. 3, Art. 3 Abs. 1 Buchst. f, Art. 41 Abs. 1). -/
structure CerNis2StatusProfil where
  /-- CER Kapitel II: materielle **Ermittelbarkeit** nach Art. 6 Abs. 1–2 (begründet für sich
      allein noch keinen NIS-2-Status!). -/
  cerKapitelIIErmittelbar : Ergebnis
  /-- **Tatsächliche Ermittlung** als kritische Einrichtung nach Art. 6 CER (Art. 2 Nr. 1 CER:
      verbindlicher mitgliedstaatlicher Einstufungsakt). Allein dieser Status speist unmittelbar
      `istKritischeEinrichtungCER` in NIS-2 Art. 2 Abs. 3 & Art. 3 Abs. 1 Buchst. f — ohne erneute
      Sachprüfung der zugrunde liegenden Behördenbewertung (z. B. `erheblicheStoerungArt6Abs2c`)! -/
  cerTatsaechlichErmitteltArt6 : Ergebnis
  /-- CER Kapitel III kraft Unionsrechts (für Sektor 8 digitale Infrastruktur kraft **Art. 8**
      dauerhaft `.nein`!). -/
  cerKapitelIIIKraftUnionsrechts : Ergebnis
  /-- Beruht die Nichtanwendbarkeit von Art. 11 sowie Kapiteln III, IV und VI CER dauerhaft auf
      **Art. 8 CER** (Sektoren Nr. 3, 4 oder 8 — ausdrücklich keine bloße zeitliche Schere!)? -/
  dauerhafterArt8AusschlussVonCerKapitelIII : Bool
  /-- CER Kapitel III zeitlich bereits aktiv (tatsächliche Ermittlung + Mitteilung nach Art. 6
      Abs. 3 + materielle Geltung von Kapitel III + Ablauf von `≥ 10` Monaten seit Mitteilung)? -/
  cerKapitelIIIZeitlichAktiv : Ergebnis
  /-- Live-Ergebnis aus `EuLawLean.NIS2.klassifiziereEinrichtung` mit aus der **tatsächlichen**
      CER-Ermittlung synchronisiertem `istKritischeEinrichtungCER`-Status (Art. 2 Abs. 3 &
      Art. 3 Abs. 1 Buchst. f NIS-2; vorrangige NIS-2-Ausschlüsse wie Art. 2 Abs. 10 bleiben
      vollständig erhalten!). -/
  nis2EinrichtungsArt : EuLawLean.NIS2.EinrichtungsArt
  /-- Echte **zeitliche Nachlauf-Schere**: NIS-2 gilt bereits, CER-Kapitel III ist materiell
      anwendbar (also insbesondere *kein* dauerhafter Art.-8-Ausschluss!), aber CER-Kapitel III
      ist zeitlich noch nicht aktiv (z. B. Ermittlung/Mitteilung ausstehend oder noch innerhalb der
      10-Monats-Anlauffrist des Art. 6 Abs. 3 UAbs. 2). -/
  zeitlicheSchereNis2OhneCerKapitelIII : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke 1a: Kombiniert `kapitelGeltungsProfilCER` unmittelbar mit
    `EuLawLean.NIS2.klassifiziereEinrichtung`:
    * `nis2Sachv.istKritischeEinrichtungCER` wird ausschließlich aus der verbindlichen
      **tatsächlichen Ermittlung** (`alsKritischeEinrichtungErmitteltArt6`, Art. 2 Nr. 1 CER)
      gespeist — **niemals** aus bloßer Ermittelbarkeit, aber auch **ohne** eine bestätigte
      Einstufung durch erneute Prüfung unbekannter behördlicher Vorfragen
      (`erheblicheStoerungArt6Abs2c = none`) zu relativieren!
    * `cerKapitelIIErmittelbar` prüft unabhängig die gesetzlichen Art.-6-Abs.-2-Kriterien.
    * Dauerhafte **Art.-8-Ausschlüsse** (z. B. digitale Infrastruktur) werden sauber von einer
      echten zeitlichen Nachlauf-Schere getrennt (`zeitlicheSchereNis2OhneCerKapitelIII = .nein`
      bei `dauerhafterArt8AusschlussVonCerKapitelIII = true`). -/
def pruefeCerNis2StatusUndGeltung
    (cerSachv : EinstufungsSachverhaltArt6)
    (alsKritischeEinrichtungErmitteltArt6 : Option Bool)
    (einstufungMitgeteiltArt6Abs3 : Option Bool)
    (dauerSeitCerMitteilung : MonatsDauer)
    (nis2Sachv : EuLawLean.NIS2.GeltungsSachverhalt) : CerNis2StatusProfil :=
  let cerProfil := kapitelGeltungsProfilCER cerSachv
  let cerErmittelbar := cerProfil.kapitelIIUndErmittlungAnwendbar
  let cerTatsaechlich := optionBoolZuErgebnis alsKritischeEinrichtungErmitteltArt6
  let rahmenUndNichtVollAusgeschlossen :=
    ergebnisUnd (richtlinienRahmenAnwendbarCER cerSachv.stichtag cerSachv.umgesetzt)
      (ergebnisNicht (istVollAusgeschlossenCER cerSachv.sektor cerSachv.ausschlussLage))
  let kapIIIMateriell :=
    ergebnisUnd
      (ergebnisUnd rahmenUndNichtVollAusgeschlossen
        (ergebnisOder cerErmittelbar cerTatsaechlich))
      (ergebnisUnd (boolZuErgebnis (!istArt8Sektor cerSachv.sektor))
        (ergebnisUnd (ergebnisNicht (ganzesKapitelIIIDurchArt1Abs3Ersetzt cerSachv.ausschlussLage))
          (ergebnisNicht (istBlockBefreitNachArt1Abs7 .kapitelIIIResilienzpflichten cerSachv.ausschlussLage))))
  let nis2Sync : EuLawLean.NIS2.GeltungsSachverhalt :=
    { nis2Sachv with
      datum := cerSachv.stichtag
      istKritischeEinrichtungCER := ergebnisZuOptionBool cerTatsaechlich }
  let nis2Art := EuLawLean.NIS2.klassifiziereEinrichtung nis2Sync
  let kapIIIAktiv :=
    ergebnisUnd cerTatsaechlich
      (ergebnisUnd kapIIIMateriell
        (ergebnisUnd (optionBoolZuErgebnis einstufungMitgeteiltArt6Abs3)
          (boolZuErgebnis (kapitelIIIZeitlichAnwendbarNachMitteilung dauerSeitCerMitteilung))))
  let nis2Erfasst : Ergebnis :=
    match nis2Art with
    | .wesentlich | .wichtig => .ja
    | .nichtErfasst | .domaenennamenRegistrierungsdienstSonderregime => .nein
    | .offen => .offen
  -- Echte zeitliche Schere nur, wenn CER Kapitel III materiell gilt (kein dauerhafter Art.-8-Ausschluss!),
  -- aber zeitlich noch nicht aktiv ist:
  let schere :=
    ergebnisUnd nis2Erfasst
      (ergebnisUnd kapIIIMateriell (ergebnisNicht kapIIIAktiv))
  { cerKapitelIIErmittelbar := cerErmittelbar
    cerTatsaechlichErmitteltArt6 := cerTatsaechlich
    cerKapitelIIIKraftUnionsrechts := kapIIIMateriell
    dauerhafterArt8AusschlussVonCerKapitelIII := istArt8Sektor cerSachv.sektor
    cerKapitelIIIZeitlichAktiv := kapIIIAktiv
    nis2EinrichtungsArt := nis2Art
    zeitlicheSchereNis2OhneCerKapitelIII := schere }

/-- Informationsordnung auf `EuLawLean.NIS2.EinrichtungsArt`: `.offen` ist informationsärmer als
    alle definitiven NIS-2-Einstufungen. -/
def nis2EinrichtungsArtInfoLe (a b : EuLawLean.NIS2.EinrichtungsArt) : Prop :=
  a = .offen ∨ a = b

theorem pruefeCerNis2StatusUndGeltung_cerMonoton
    {s₁ s₂ : EinstufungsSachverhaltArt6} (h : einstufungInfoLe s₁ s₂)
    {e₁ e₂ m₁ m₂ : Option Bool}
    (he : optionBoolInfoLe e₁ e₂) (hm : optionBoolInfoLe m₁ m₂)
    (dauer : MonatsDauer) (nis2Sachv : EuLawLean.NIS2.GeltungsSachverhalt) :
    ergebnisInfoLe (pruefeCerNis2StatusUndGeltung s₁ e₁ m₁ dauer nis2Sachv).cerKapitelIIErmittelbar
      (pruefeCerNis2StatusUndGeltung s₂ e₂ m₂ dauer nis2Sachv).cerKapitelIIErmittelbar ∧
    ergebnisInfoLe (pruefeCerNis2StatusUndGeltung s₁ e₁ m₁ dauer nis2Sachv).cerTatsaechlichErmitteltArt6
      (pruefeCerNis2StatusUndGeltung s₂ e₂ m₂ dauer nis2Sachv).cerTatsaechlichErmitteltArt6 ∧
    ergebnisInfoLe (pruefeCerNis2StatusUndGeltung s₁ e₁ m₁ dauer nis2Sachv).cerKapitelIIIKraftUnionsrechts
      (pruefeCerNis2StatusUndGeltung s₂ e₂ m₂ dauer nis2Sachv).cerKapitelIIIKraftUnionsrechts ∧
    ergebnisInfoLe (pruefeCerNis2StatusUndGeltung s₁ e₁ m₁ dauer nis2Sachv).cerKapitelIIIZeitlichAktiv
      (pruefeCerNis2StatusUndGeltung s₂ e₂ m₂ dauer nis2Sachv).cerKapitelIIIZeitlichAktiv ∧
    nis2EinrichtungsArtInfoLe (pruefeCerNis2StatusUndGeltung s₁ e₁ m₁ dauer nis2Sachv).nis2EinrichtungsArt
      (pruefeCerNis2StatusUndGeltung s₂ e₂ m₂ dauer nis2Sachv).nis2EinrichtungsArt ∧
    ergebnisInfoLe (pruefeCerNis2StatusUndGeltung s₁ e₁ m₁ dauer nis2Sachv).zeitlicheSchereNis2OhneCerKapitelIII
      (pruefeCerNis2StatusUndGeltung s₂ e₂ m₂ dauer nis2Sachv).zeitlicheSchereNis2OhneCerKapitelIII := by
  have hProf := kapitelGeltungsProfilCER_monoton h
  rcases h with ⟨hd, hs, hu, ha, hb, hc, hl⟩
  have hTat : ergebnisInfoLe (optionBoolZuErgebnis e₁) (optionBoolZuErgebnis e₂) :=
    optionBoolZuErgebnis_monoton he
  have hRahmen : ergebnisInfoLe
      (ergebnisUnd (richtlinienRahmenAnwendbarCER s₁.stichtag s₁.umgesetzt)
        (ergebnisNicht (istVollAusgeschlossenCER s₁.sektor s₁.ausschlussLage)))
      (ergebnisUnd (richtlinienRahmenAnwendbarCER s₂.stichtag s₂.umgesetzt)
        (ergebnisNicht (istVollAusgeschlossenCER s₂.sektor s₂.ausschlussLage))) := by
    rw [hd, hs]
    exact ergebnisUnd_monoton (richtlinienRahmenAnwendbarCER_monoton s₂.stichtag hu)
      (ergebnisNicht_monoton (istVollAusgeschlossenCER_monoton s₂.sektor hl))
  have hKapIII : ergebnisInfoLe
      (pruefeCerNis2StatusUndGeltung s₁ e₁ m₁ dauer nis2Sachv).cerKapitelIIIKraftUnionsrechts
      (pruefeCerNis2StatusUndGeltung s₂ e₂ m₂ dauer nis2Sachv).cerKapitelIIIKraftUnionsrechts := by
    unfold pruefeCerNis2StatusUndGeltung
    dsimp only
    apply ergebnisUnd_monoton (ergebnisUnd_monoton hRahmen (ergebnisOder_monoton hProf.1 hTat))
    rw [hs]
    exact ergebnisUnd_monoton (ergebnisInfoLe_refl _)
      (ergebnisUnd_monoton (ergebnisNicht_monoton (ganzesKapitelIIIDurchArt1Abs3Ersetzt_monoton hl))
        (ergebnisNicht_monoton (istBlockBefreitNachArt1Abs7_monoton .kapitelIIIResilienzpflichten hl)))
  have hAktiv : ergebnisInfoLe
      (pruefeCerNis2StatusUndGeltung s₁ e₁ m₁ dauer nis2Sachv).cerKapitelIIIZeitlichAktiv
      (pruefeCerNis2StatusUndGeltung s₂ e₂ m₂ dauer nis2Sachv).cerKapitelIIIZeitlichAktiv := by
    unfold pruefeCerNis2StatusUndGeltung
    dsimp only
    exact ergebnisUnd_monoton hTat
      (ergebnisUnd_monoton hKapIII
        (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hm) (ergebnisInfoLe_refl _)))
  have hNis2 : nis2EinrichtungsArtInfoLe
      (pruefeCerNis2StatusUndGeltung s₁ e₁ m₁ dauer nis2Sachv).nis2EinrichtungsArt
      (pruefeCerNis2StatusUndGeltung s₂ e₂ m₂ dauer nis2Sachv).nis2EinrichtungsArt := by
    unfold pruefeCerNis2StatusUndGeltung
    dsimp only
    rcases he with rfl | rfl
    · unfold EuLawLean.NIS2.klassifiziereEinrichtung
      dsimp only
      rw [hd]
      split
      · exact Or.inr rfl
      · cases hEu : nis2Sachv.erbringtDiensteOderTaetigkeitInUnion with
        | none => exact Or.inl rfl
        | some b =>
          cases b
          · exact Or.inr rfl
          · simp only [optionBoolZuErgebnis, ergebnisZuOptionBool]
            change nis2EinrichtungsArtInfoLe
              (match EuLawLean.NIS2.istAusgeschlossenArt2 nis2Sachv with
                | .ja => .nichtErfasst
                | .offen => .offen
                | .nein => .offen)
              (match EuLawLean.NIS2.istAusgeschlossenArt2 nis2Sachv with
                | .ja => .nichtErfasst
                | .offen => .offen
                | .nein => _)
            cases EuLawLean.NIS2.istAusgeschlossenArt2 nis2Sachv with
            | ja => exact Or.inr rfl
            | offen => exact Or.inl rfl
            | nein => exact Or.inl rfl
    · rw [hd]
      exact Or.inr rfl
  have hNis2Erf : ergebnisInfoLe
      (match (pruefeCerNis2StatusUndGeltung s₁ e₁ m₁ dauer nis2Sachv).nis2EinrichtungsArt with
        | .wesentlich | .wichtig => .ja
        | .nichtErfasst | .domaenennamenRegistrierungsdienstSonderregime => .nein
        | .offen => .offen)
      (match (pruefeCerNis2StatusUndGeltung s₂ e₂ m₂ dauer nis2Sachv).nis2EinrichtungsArt with
        | .wesentlich | .wichtig => .ja
        | .nichtErfasst | .domaenennamenRegistrierungsdienstSonderregime => .nein
        | .offen => .offen) := by
    rcases hNis2 with hOff | hEq
    · rw [hOff]
      exact ergebnisInfoLe_offen _
    · rw [hEq]
      exact ergebnisInfoLe_refl _
  refine ⟨hProf.1, hTat, hKapIII, hAktiv, hNis2, ?_⟩
  exact ergebnisUnd_monoton hNis2Erf (ergebnisUnd_monoton hKapIII (ergebnisNicht_monoton hAktiv))

/-- Ergebnisprofil des Live-Vergleichs zwischen **CER Art. 15** (`24 h` + operative Unmöglichkeit,
    Erheblichkeits- und Erforderlichkeitsprüfung, keine 72h-Stufe, `1 Monat` ausführlicher Bericht)
    und **NIS-2 Art. 23 Abs. 4** (eigenständiger Frühwarnungs-Zeitpunkt `24 h` ohne Ausnahme;
    `72 h` bzw. `24 h` für VDA *ausschließlich* bei betroffenen Vertrauensdiensten; `1 Monat`). -/
structure MeldefristenVergleichCerNis2 where
  cerErstmeldung24h : Ergebnis
  nis2Fruehwarnung24h : Ergebnis
  nis2Vorfallmeldung72hBzw24hVda : Ergebnis
  cerAusfuehrlicherBericht1Monat : Ergebnis
  nis2Abschlussbericht1Monat : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke 1b: Ruft unmittelbar `erstmeldungFristgerechtArt15`,
    `ausfuehrlicherBerichtFristgerechtArt15` sowie `EuLawLean.NIS2.meldestufeEingehaltenArt23`
    auf.
    * **Unabhängiger NIS-2-Frühwarnungszeitpunkt** (`stundenBisNis2Fruehwarnung`): Übernimmt
      ausdrücklich *nicht* den Zeitpunkt der CER-Erstmeldung.
    * **Vertrauensdiensteanbieter-Sonderfrist (Art. 23 Abs. 4 UAbs. 2 NIS-2)**: Die 24h-Frist für
      die NIS-2-Vorfallmeldung greift nur, wenn **Vertrauensdienste** betroffen sind
      (`vertrauensdienstBetroffen = some true`). Betrifft der Vorfall bei demselben Anbieter
      ausschließlich einen anderen Dienst (`some false`), gilt die allgemeine 72h-Frist; bei
      ungeklärter Betroffenheit (`none`) bleibt das Ergebnis im Fenster `(24 h, 72 h]` ehrlich `.offen`! -/
def vergleicheMeldefristenCerUndNis2
    (lesartCerMonat : LesartArt15MonatsfristAnker)
    (cerVorfall : VorfallMeldungSachverhaltArt15)
    (stundenBisNis2Fruehwarnung : Nat)
    (stundenBisNis2Vorfallmeldung : Nat)
    (istVertrauensdiensteanbieter : Bool)
    (vertrauensdienstBetroffen : Option Bool)
    (vorfallAndauerndZumMonatsende : Bool)
    (dauerNis2AbschlussAbMeldung : EuLawLean.NIS2.MonatsDauer)
    (nis2FortschrittsberichtGelegt : Option Bool)
    (dauerNis2AbBehandlung : Option EuLawLean.NIS2.MonatsDauer) :
    MeldefristenVergleichCerNis2 :=
  let nis2VorfallMeldung : Ergebnis :=
    if !istVertrauensdiensteanbieter then
      EuLawLean.NIS2.meldestufeEingehaltenArt23
        (.vorfallmeldung stundenBisNis2Vorfallmeldung false)
    else
      match vertrauensdienstBetroffen with
      | some true =>
        EuLawLean.NIS2.meldestufeEingehaltenArt23
          (.vorfallmeldung stundenBisNis2Vorfallmeldung true)
      | some false =>
        EuLawLean.NIS2.meldestufeEingehaltenArt23
          (.vorfallmeldung stundenBisNis2Vorfallmeldung false)
      | none =>
        let res24 :=
          EuLawLean.NIS2.meldestufeEingehaltenArt23
            (.vorfallmeldung stundenBisNis2Vorfallmeldung true)
        let res72 :=
          EuLawLean.NIS2.meldestufeEingehaltenArt23
            (.vorfallmeldung stundenBisNis2Vorfallmeldung false)
        if res24 == res72 then res24 else .offen
  { cerErstmeldung24h := erstmeldungFristgerechtArt15 cerVorfall
    nis2Fruehwarnung24h :=
      EuLawLean.NIS2.meldestufeEingehaltenArt23 (.fruehwarnung24h stundenBisNis2Fruehwarnung)
    nis2Vorfallmeldung72hBzw24hVda := nis2VorfallMeldung
    cerAusfuehrlicherBericht1Monat :=
      ausfuehrlicherBerichtFristgerechtArt15 lesartCerMonat cerVorfall
    nis2Abschlussbericht1Monat :=
      EuLawLean.NIS2.meldestufeEingehaltenArt23
        (.abschlussbericht1Monat vorfallAndauerndZumMonatsende dauerNis2AbschlussAbMeldung
          nis2FortschrittsberichtGelegt dauerNis2AbBehandlung) }

theorem vergleicheMeldefristenCerUndNis2_monoton
    (lesart : LesartArt15MonatsfristAnker)
    {v₁ v₂ : VorfallMeldungSachverhaltArt15}
    (he : optionBoolInfoLe v₁.erheblicheStoerungOderPotenzial v₂.erheblicheStoerungOderPotenzial)
    (hs : v₁.stundenBisErstmeldung = v₂.stundenBisErstmeldung)
    (hu : optionBoolInfoLe v₁.unverzueglichGemeldet v₂.unverzueglichGemeldet)
    (ho : optionBoolInfoLe v₁.operativUnmoeglich v₂.operativUnmoeglich)
    (hb : optionBoolInfoLe v₁.ausfuehrlicherBerichtErforderlich v₂.ausfuehrlicherBerichtErforderlich)
    (hd1 : v₁.dauerBerichtAbErstmeldung = v₂.dauerBerichtAbErstmeldung)
    (hd2 : v₁.dauerBerichtAbVorfall = v₂.dauerBerichtAbVorfall)
    (h24 h72 : Nat) (vda : Bool)
    {vt₁ vt₂ : Option Bool} (hvt : optionBoolInfoLe vt₁ vt₂)
    (andauernd : Bool)
    (dM : EuLawLean.NIS2.MonatsDauer)
    {f₁ f₂ : Option Bool} (hf : optionBoolInfoLe f₁ f₂)
    (dB : Option EuLawLean.NIS2.MonatsDauer) :
    ergebnisInfoLe
      (vergleicheMeldefristenCerUndNis2 lesart v₁ h24 h72 vda vt₁ andauernd dM f₁ dB).cerErstmeldung24h
      (vergleicheMeldefristenCerUndNis2 lesart v₂ h24 h72 vda vt₂ andauernd dM f₂ dB).cerErstmeldung24h ∧
    ergebnisInfoLe
      (vergleicheMeldefristenCerUndNis2 lesart v₁ h24 h72 vda vt₁ andauernd dM f₁ dB).nis2Vorfallmeldung72hBzw24hVda
      (vergleicheMeldefristenCerUndNis2 lesart v₂ h24 h72 vda vt₂ andauernd dM f₂ dB).nis2Vorfallmeldung72hBzw24hVda ∧
    ergebnisInfoLe
      (vergleicheMeldefristenCerUndNis2 lesart v₁ h24 h72 vda vt₁ andauernd dM f₁ dB).cerAusfuehrlicherBericht1Monat
      (vergleicheMeldefristenCerUndNis2 lesart v₂ h24 h72 vda vt₂ andauernd dM f₂ dB).cerAusfuehrlicherBericht1Monat ∧
    ergebnisInfoLe
      (vergleicheMeldefristenCerUndNis2 lesart v₁ h24 h72 vda vt₁ andauernd dM f₁ dB).nis2Abschlussbericht1Monat
      (vergleicheMeldefristenCerUndNis2 lesart v₂ h24 h72 vda vt₂ andauernd dM f₂ dB).nis2Abschlussbericht1Monat := by
  refine ⟨erstmeldungFristgerechtArt15_monoton he hs hu ho, ?_,
    ausfuehrlicherBerichtFristgerechtArt15_monoton lesart he hb hd1 hd2, ?_⟩
  · unfold vergleicheMeldefristenCerUndNis2
    dsimp only
    cases vda
    · exact ergebnisInfoLe_refl _
    · rcases hvt with rfl | rfl
      · cases vt₂ with
        | none => exact ergebnisInfoLe_refl _
        | some b =>
          cases b <;>
            simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte] <;>
            split <;> simp_all [ergebnisInfoLe]
      · exact ergebnisInfoLe_refl _
  · simp only [vergleicheMeldefristenCerUndNis2, EuLawLean.NIS2.meldestufeEingehaltenArt23]
    cases andauernd
    · exact ergebnisInfoLe_refl _
    · by_cases hM : (!EuLawLean.NIS2.innerhalbEinesMonats dM) = true
      · simp [hM, ergebnisInfoLe]
      · simp only [hM]
        cases f₁ <;> cases f₂ <;> simp_all [optionBoolInfoLe, ergebnisInfoLe]

/-! ## Brücke 2: CER × DORA (`EuLawLean.DORA.*`) — inkl. Art. 2 Abs. 3–4 DORA & Dreifach-Freistellung -/

/-- Ergebnis der Konkurrenzprüfung zwischen **CER Art. 8** (tatsächlich ermittelte kritische
    Einrichtungen in den Sektoren Nr. 3 Bankwesen und Nr. 4 Finanzmarktinfrastrukturen), **DORA**
    (Art. 2 Abs. 1–4, Art. 64) und **NIS-2** (Art. 2 Abs. 10, Art. 4 Abs. 1 Satz 2). -/
inductive CerDoraNis2FinanzRegime where
  /-- Regulärer Fall (ab `17. 1. 2025`): DORA gilt als *lex specialis*; Art. 11 sowie Kapitel
      III, IV und VI CER entfallen über Art. 8 CER (Kapitel II und V CER bleiben anwendbar). -/
  | doraGiltUndCerArt8Greift
  /-- **Art. 2 Abs. 3 DORA** (z. B. Postgiroamt nach Buchst. f) bei **bestehender NIS-2-Erfassung**
      (`wesentlichOderWichtigNis2 = some true`): DORA gilt nicht, Art. 11 sowie Kapitel III, IV und
      VI CER entfallen über **Art. 8 CER**, und **NIS-2** gilt nach **Art. 4 Abs. 1 Satz 2 NIS-2**
      weiter (konsistent mit `doraNis2Verhaeltnis = .nis2GiltWeiterWegenDoraAusnahme`). -/
  | doraAusnahmeArt2Abs3UndCerArt8NurNis2GiltWeiter
  /-- **Art. 2 Abs. 3 DORA** ohne bestehende NIS-2-Erfassung (`wesentlichOderWichtigNis2 = some
      false`): Art. 4 Abs. 1 Satz 2 NIS-2 begründet keinen neuen NIS-2-Anwendungsbereich, sodass
      weder DORA noch NIS-2 noch Art. 11/Kap. III, IV, VI CER greifen (konsistent mit
      `doraNis2Verhaeltnis = .keinesVonBeiden`). -/
  | doraAusnahmeArt2Abs3UndCerArt8KeinNis2
  /-- **Dreifach-Freistellung** (**Art. 2 Abs. 4 DORA** + **Art. 2 Abs. 10 NIS-2** + **Art. 8 CER**):
      Ausschließlich für eine tatsächlich nach Art. 6 CER in Sektor Nr. 3 oder 4 ermittelte
      Einrichtung der einschlägigen Finanzkategorie (CRD Art. 2 Abs. 5 Nr. 4–23) nach wirksamer
      nationaler Ausnahme greifen auf Unionsebene weder DORA noch NIS-2 noch Art. 11 sowie Kapitel
      III, IV und VI CER (unbeschadet nationaler Verschärfungen nach Art. 8 Satz 2 CER und
      fortgeltender CER-Kapitel-II-Pflichten!). -/
  | dreifachFreistellungWederDoraNochNis2NochCerKapIII
  /-- Vor DORA-Geltungsbeginn (`< 17. 1. 2025`), außerhalb der CER-Finanzsektoren (Nr. 3/4),
      außerhalb einer Finanzunternehmens-Kategorie oder nicht als kritische Einrichtung ermittelt. -/
  | keinArt8Finanzkonflikt
  /-- Mindestens eine Vorfrage (einschl. NIS-2-Status bei Art. 2 Abs. 3 DORA) bleibt offen. -/
  | offen
deriving DecidableEq, Repr

/-- Vollständiges Live-Profil der Brücke 2 (CER × DORA). -/
structure CerDoraVerhaeltnisProfil where
  cerKapitelIIErmittelbar : Ergebnis
  cerTatsaechlichErmitteltArt6 : Ergebnis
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
    `EuLawLean.DORA.meldeFristEingehaltenArt19Abs4` neben `kapitelGeltungsProfilCER` auf und
    gewährleistet strenge Konsistenz zwischen `doraNis2Verhaeltnis` und `finanzRegime`:
    * `cerTatsaechlichErmitteltArt6` knüpft unmittelbar an die verbindliche mitgliedstaatliche
      Einstufung (`alsKritischeEinrichtungErmitteltArt6`, Art. 2 Nr. 1 CER) an — ohne eine
      bestätigte Einstufung durch fehlende Kenntnis der behördlichen Störungsbewertung
      (`erheblicheStoerungArt6Abs2c = none`) zu relativieren! -/
def pruefeCerDoraVerhaeltnis
    (lesart15 : EuLawLean.DORA.LesartEbavSchwelle15)
    (cerSachv : EinstufungsSachverhaltArt6)
    (alsKritischeEinrichtungErmitteltArt6 : Option Bool)
    (doraSachv : EuLawLean.DORA.GeltungsSachverhalt)
    (istEingestufterCtpp : Option Bool)
    (wesentlichOderWichtigNis2 : Option Bool)
    (doraMeldeStufe : EuLawLean.DORA.MeldeStufenSachverhalt) :
    CerDoraVerhaeltnisProfil :=
  let cerProfil := kapitelGeltungsProfilCER cerSachv
  let cerTatsaechlich := optionBoolZuErgebnis alsKritischeEinrichtungErmitteltArt6
  let rahmenUndNichtVollAusgeschlossen :=
    ergebnisUnd (richtlinienRahmenAnwendbarCER cerSachv.stichtag cerSachv.umgesetzt)
      (ergebnisNicht (istVollAusgeschlossenCER cerSachv.sektor cerSachv.ausschlussLage))
  let kapIIIMateriell :=
    ergebnisUnd
      (ergebnisUnd rahmenUndNichtVollAusgeschlossen
        (ergebnisOder cerProfil.kapitelIIUndErmittlungAnwendbar cerTatsaechlich))
      (ergebnisUnd (boolZuErgebnis (!istArt8Sektor cerSachv.sektor))
        (ergebnisUnd (ergebnisNicht (ganzesKapitelIIIDurchArt1Abs3Ersetzt cerSachv.ausschlussLage))
          (ergebnisNicht (istBlockBefreitNachArt1Abs7 .kapitelIIIResilienzpflichten cerSachv.ausschlussLage))))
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
  let istFinanzUnternehmensKat : Bool :=
    EuLawLean.DORA.istFinanzunternehmen doraSync.kategorie
  let regime : CerDoraNis2FinanzRegime :=
    if !istFinanzArt8Sektor || !istFinanzUnternehmensKat ||
       !EuLawLean.DORA.doraZeitlichAnwendbar cerSachv.stichtag then
      .keinArt8Finanzkonflikt
    else
      match cerTatsaechlich with
      | .nein => .keinArt8Finanzkonflikt
      | .offen => .offen
      | .ja =>
        match doraGilt with
        | .ja => .doraGiltUndCerArt8Greift
        | .offen => .offen
        | .nein =>
          match aus4 with
          | .ja =>
            match doraNis2 with
            | .doppelbefreiungDoraArt2Abs4UndNis2Art2Abs10 =>
              .dreifachFreistellungWederDoraNochNis2NochCerKapIII
            | _ => .offen
          | .offen => .offen
          | .nein =>
            match aus3 with
            | .ja =>
              match doraNis2 with
              | .nis2GiltWeiterWegenDoraAusnahme =>
                .doraAusnahmeArt2Abs3UndCerArt8NurNis2GiltWeiter
              | .keinesVonBeiden =>
                .doraAusnahmeArt2Abs3UndCerArt8KeinNis2
              | _ => .offen
            | .nein => .keinArt8Finanzkonflikt
            | .offen => .offen
  { cerKapitelIIErmittelbar := cerProfil.kapitelIIUndErmittlungAnwendbar
    cerTatsaechlichErmitteltArt6 := cerTatsaechlich
    cerKapitelIII_IV_VI := kapIIIMateriell
    doraAnwendbar := doraGilt
    doraAusnahmeArt2Abs3 := aus3
    doraAusnahmeArt2Abs4 := aus4
    doraNis2Verhaeltnis := doraNis2
    doraMeldefristLevel1 := doraFrist
    finanzRegime := regime }

/-- Informationsordnung auf `CerDoraNis2FinanzRegime`: `.offen` ist informationsärmer als alle
    definitiven Regimezuordnungen. -/
def finanzRegimeInfoLe (a b : CerDoraNis2FinanzRegime) : Prop :=
  a = .offen ∨ a = b

/-- **Konsistenzsatz der DORA-Brücke**: `finanzRegime` steht für alle Eingaben in strengem Einklang
    mit `doraNis2Verhaeltnis` (kein Widerspruch bei Art. 2 Abs. 3 DORA / Postgiroamt oder bei
    Art. 2 Abs. 4 DORA / Dreifach-Freistellung!). -/
theorem pruefeCerDoraVerhaeltnis_konsistent
    (lesart15 : EuLawLean.DORA.LesartEbavSchwelle15)
    (cerSachv : EinstufungsSachverhaltArt6)
    (ermittelt : Option Bool)
    (doraSachv : EuLawLean.DORA.GeltungsSachverhalt)
    (ctpp nis2 : Option Bool)
    (m : EuLawLean.DORA.MeldeStufenSachverhalt) :
    let p := pruefeCerDoraVerhaeltnis lesart15 cerSachv ermittelt doraSachv ctpp nis2 m
    (p.finanzRegime = .doraAusnahmeArt2Abs3UndCerArt8NurNis2GiltWeiter →
      p.doraNis2Verhaeltnis = .nis2GiltWeiterWegenDoraAusnahme) ∧
    (p.finanzRegime = .doraAusnahmeArt2Abs3UndCerArt8KeinNis2 →
      p.doraNis2Verhaeltnis = .keinesVonBeiden) ∧
    (p.finanzRegime = .dreifachFreistellungWederDoraNochNis2NochCerKapIII →
      p.doraNis2Verhaeltnis = .doppelbefreiungDoraArt2Abs4UndNis2Art2Abs10 ∧
      EuLawLean.DORA.istFinanzunternehmen doraSachv.kategorie = true ∧
      p.cerTatsaechlichErmitteltArt6 = .ja) := by
  dsimp only [pruefeCerDoraVerhaeltnis]
  split
  · simp
  · next hNot =>
    have hFin : EuLawLean.DORA.istFinanzunternehmen doraSachv.kategorie = true := by
      cases hK : EuLawLean.DORA.istFinanzunternehmen doraSachv.kategorie
      · simp [hK] at hNot
      · rfl
    cases hTat : optionBoolZuErgebnis ermittelt <;>
    cases hDora : EuLawLean.DORA.doraAnwendbar lesart15 { doraSachv with datum := cerSachv.stichtag } <;>
    cases hAus4 : EuLawLean.DORA.ausnahmeArt2Abs4 { doraSachv with datum := cerSachv.stichtag } <;>
    cases hAus3 : (match doraSachv.kategorie with
      | .finanzunternehmen kat =>
        EuLawLean.DORA.ausnahmeArt2Abs3 lesart15 kat { doraSachv with datum := cerSachv.stichtag }
      | _ => .nein) <;>
    cases hNis2 : EuLawLean.DORA.verhaeltnisZuNis2 lesart15
      { doraSachv with datum := cerSachv.stichtag } ctpp nis2 <;>
    simp [hFin]

theorem pruefeCerDoraVerhaeltnis_cerMonoton
    (lesart15 : EuLawLean.DORA.LesartEbavSchwelle15)
    {s₁ s₂ : EinstufungsSachverhaltArt6} (h : einstufungInfoLe s₁ s₂)
    {e₁ e₂ : Option Bool} (he : optionBoolInfoLe e₁ e₂)
    (doraSachv : EuLawLean.DORA.GeltungsSachverhalt)
    (ctpp nis2 : Option Bool) (m : EuLawLean.DORA.MeldeStufenSachverhalt) :
    ergebnisInfoLe (pruefeCerDoraVerhaeltnis lesart15 s₁ e₁ doraSachv ctpp nis2 m).cerKapitelIIErmittelbar
      (pruefeCerDoraVerhaeltnis lesart15 s₂ e₂ doraSachv ctpp nis2 m).cerKapitelIIErmittelbar ∧
    ergebnisInfoLe (pruefeCerDoraVerhaeltnis lesart15 s₁ e₁ doraSachv ctpp nis2 m).cerTatsaechlichErmitteltArt6
      (pruefeCerDoraVerhaeltnis lesart15 s₂ e₂ doraSachv ctpp nis2 m).cerTatsaechlichErmitteltArt6 ∧
    ergebnisInfoLe (pruefeCerDoraVerhaeltnis lesart15 s₁ e₁ doraSachv ctpp nis2 m).cerKapitelIII_IV_VI
      (pruefeCerDoraVerhaeltnis lesart15 s₂ e₂ doraSachv ctpp nis2 m).cerKapitelIII_IV_VI ∧
    finanzRegimeInfoLe (pruefeCerDoraVerhaeltnis lesart15 s₁ e₁ doraSachv ctpp nis2 m).finanzRegime
      (pruefeCerDoraVerhaeltnis lesart15 s₂ e₂ doraSachv ctpp nis2 m).finanzRegime := by
  have hm := kapitelGeltungsProfilCER_monoton h
  rcases h with ⟨hd, hs, hu, ha, hb, hc, hl⟩
  have hTat : ergebnisInfoLe (optionBoolZuErgebnis e₁) (optionBoolZuErgebnis e₂) :=
    optionBoolZuErgebnis_monoton he
  have hRahmen : ergebnisInfoLe
      (ergebnisUnd (richtlinienRahmenAnwendbarCER s₁.stichtag s₁.umgesetzt)
        (ergebnisNicht (istVollAusgeschlossenCER s₁.sektor s₁.ausschlussLage)))
      (ergebnisUnd (richtlinienRahmenAnwendbarCER s₂.stichtag s₂.umgesetzt)
        (ergebnisNicht (istVollAusgeschlossenCER s₂.sektor s₂.ausschlussLage))) := by
    rw [hd, hs]
    exact ergebnisUnd_monoton (richtlinienRahmenAnwendbarCER_monoton s₂.stichtag hu)
      (ergebnisNicht_monoton (istVollAusgeschlossenCER_monoton s₂.sektor hl))
  refine ⟨hm.1, hTat, ?_, ?_⟩
  · unfold pruefeCerDoraVerhaeltnis
    dsimp only
    apply ergebnisUnd_monoton (ergebnisUnd_monoton hRahmen (ergebnisOder_monoton hm.1 hTat))
    rw [hs]
    exact ergebnisUnd_monoton (ergebnisInfoLe_refl _)
      (ergebnisUnd_monoton (ergebnisNicht_monoton (ganzesKapitelIIIDurchArt1Abs3Ersetzt_monoton hl))
        (ergebnisNicht_monoton (istBlockBefreitNachArt1Abs7_monoton .kapitelIIIResilienzpflichten hl)))
  · unfold pruefeCerDoraVerhaeltnis
    dsimp only
    rw [hd, hs]
    rcases he with rfl | rfl
    · split
      · exact Or.inr rfl
      · exact Or.inl rfl
    · exact Or.inr rfl

/-! ## Brücke 3: CER Art. 27 × Open-Data-RL Art. 1 Abs. 2 Buchst. e (`EuLawLean.OpenData.*`) -/

/-- Gehört der CER-Sektor zu den zwei Alt-Sektoren für die Ausweisung **europäischer** kritischer
    Infrastrukturen (ECI) nach Anhang I der aufgehobenen **RL 2008/114/EG** (Energie und Verkehr,
    ErwG 2 CER)?
    Wichtige Abgrenzung: **Art. 2 Buchst. d RL 2008/114/EG** (auf den Art. 1 Abs. 2 Buchst. e
    Open-Data-RL verweist) knüpft an die *allgemeine* Infrastrukturdefinition des Art. 2 Buchst. a
    RL 2008/114/EG an — nicht allein an die ECI-Ausweisung in den zwei Sektoren! -/
def istEciAltSektorRL2008_114 : SektorCER → Bool
  | .energie | .verkehr => true
  | _ => false

/-- Auslegungslesart zur gestörten Bezugnahme-Umleitung zwischen **Art. 27 Satz 2 CER**
    (Aufhebung `RL 2008/114/EG` zum `18. 10. 2024` ohne Entsprechungstabelle) und
    **Art. 1 Abs. 2 Buchst. e Open-Data-RL (EU) 2019/1024** („Dokumente, die aufgrund ihrer
    Eigenschaft als vertrauliche Informationen über den Schutz kritischer Infrastrukturen im Sinne
    des Artikels 2 Buchstabe d der Richtlinie 2008/114/EG nicht oder nur eingeschränkt zugänglich
    sind“):
    * `.teleologischeUeberleitungAufCerArt1Abs4Und8`: Überträgt die sachliche Einordnung
      vertraulicher Infrastrukturschutzinformationen teleologisch auf die durch Art. 1 Abs. 4 und
      Abs. 8 CER geschützten Vertraulichkeitslagen — **stets** unter Wahrung der Tatbestands-
      voraussetzung des Art. 1 Abs. 2 Buchst. e (tatsächlich nicht oder nur eingeschränkt
      zugängliches Dokument; Art. 1 Abs. 4 und 8 CER regeln Informationsaustausch bzw.
      Informationsbereitstellung und schaffen keine eigenständige Zugangssperre!).
    * `.strengerWortlautOhneEntsprechungInCerArt2`: Da **Art. 2 RL (EU) 2022/2557** keinen
      Buchstaben d und keine Legaldefinition „vertraulicher Informationen über den Schutz
      kritischer Infrastrukturen“ enthält, läuft der Verweis des Art. 1 Abs. 2 Buchst. e
      Open-Data-RL ab dem `18. 10. 2024` leer (bestehende nationale Zugangsbeschränkungen nach
      **Art. 1 Abs. 2 Buchst. d Ziff. i** oder **Buchst. f** Open-Data-RL bleiben davon unberührt,
      sodass kein neuer Weiterverwendungsanspruch gegen fortbestehende Zugangssperren entsteht!). -/
inductive LesartOpenDataArt1Abs2eUmleitung where
  | teleologischeUeberleitungAufCerArt1Abs4Und8
  | strengerWortlautOhneEntsprechungInCerArt2
deriving DecidableEq, Repr

/-- Ergebnisprofil der Live-Brücke 3 (CER Art. 27 × Open-Data-RL Art. 1 Abs. 2 Buchst. e). -/
structure CerOpenDataProfil where
  rl2008_114Aufgehoben : Bool
  warEciAltSektor2008_114 : Bool
  /-- Greift die isolierte Bereichsausnahme des **Art. 1 Abs. 2 Buchst. e Open-Data-RL**
      (kumulativ: Dokument nicht/nur eingeschränkt zugänglich UND kausal wegen seiner Eigenschaft
      als vertrauliche Infrastrukturschutzinformation unter der jeweiligen Rechtslage/Lesart)? -/
  art1Abs2eAusnahmeErfuellt : Ergebnis
  /-- Live-Ergebnis aus `EuLawLean.OpenData.dokumentImAnwendungsbereichArt1`. -/
  openDataDokumentErfasst : Ergebnis
  /-- Live-Ergebnis aus `EuLawLean.OpenData.imAnwendungsbereichArt1`. -/
  openDataWeiterverwendungErfasst : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke 3: Ruft unmittelbar `EuLawLean.OpenData.dokumentImAnwendungsbereichArt1` und
    `EuLawLean.OpenData.imAnwendungsbereichArt1` auf:
    * Vor dem `18. 10. 2024` wird ausschließlich die eigenständige Altqualifikation
      `altQualifikationRL2008_114Art2d` (Art. 2 Buchst. d i. V. m. Art. 2 Buchst. a RL 2008/114/EG)
      ausgewertet — **ohne** Ersetzung durch ein CER-Merkmal und **ohne** Gleichsetzung mit den
      zwei ECI-Altsektoren.
    * Ab dem `18. 10. 2024` entscheidet `lesartUmleitung` über die Einordnung nach Art. 27 CER.
    * In **beiden** Zeiträumen und Lesarten erfordert `art1Abs2eAusnahmeErfuellt` zwingend, dass
      das Dokument tatsächlich nicht oder nur eingeschränkt zugänglich ist
      (`openDataFall.zugangAusgeschlossenOderEingeschraenkt`) **wegen** seiner Eigenschaft als
      vertrauliche Infrastrukturschutzinformation (`zugangWegenInfrastrukturschutzKausal`)! -/
def pruefeCerOpenDataVertraulichkeit
    (lesartUmleitung : LesartOpenDataArt1Abs2eUmleitung)
    (lesartRundfunk : EuLawLean.OpenData.LesartRundfunkSendeauftrag)
    (sektor : SektorCER)
    (altQualifikationRL2008_114Art2d : Option Bool)
    (cerSchutzInformationVertraulichArt1Abs4Und8 : Option Bool)
    (zugangWegenInfrastrukturschutzKausal : Option Bool)
    (openDataFall : EuLawLean.OpenData.AnwendungsbereichFall) :
    CerOpenDataProfil :=
  let aufgehoben := rl2008_114AufgehobenAm openDataFall.stichtag
  let qualifikationEffektiv : Option Bool :=
    if !aufgehoben then
      altQualifikationRL2008_114Art2d
    else
      match lesartUmleitung with
      | .teleologischeUeberleitungAufCerArt1Abs4Und8 =>
        cerSchutzInformationVertraulichArt1Abs4Und8
      | .strengerWortlautOhneEntsprechungInCerArt2 =>
        some false
  let art1Abs2e : Ergebnis :=
    ergebnisUnd (optionBoolZuErgebnis openDataFall.zugangAusgeschlossenOderEingeschraenkt)
      (ergebnisUnd (optionBoolZuErgebnis zugangWegenInfrastrukturschutzKausal)
        (optionBoolZuErgebnis qualifikationEffektiv))
  let fallSync : EuLawLean.OpenData.AnwendungsbereichFall :=
    { openDataFall with kritischeInfrastrukturVertraulich := ergebnisZuOptionBool art1Abs2e }
  { rl2008_114Aufgehoben := aufgehoben
    warEciAltSektor2008_114 := istEciAltSektorRL2008_114 sektor
    art1Abs2eAusnahmeErfuellt := art1Abs2e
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

private theorem ergebnisZuOptionBool_monoton {a b : Ergebnis} (h : ergebnisInfoLe a b) :
    optionBoolInfoLe (ergebnisZuOptionBool a) (ergebnisZuOptionBool b) := by
  cases a <;> cases b <;> simp_all [ergebnisInfoLe, ergebnisZuOptionBool, optionBoolInfoLe]

theorem pruefeCerOpenDataVertraulichkeit_monoton
    (lesartUmleitung : LesartOpenDataArt1Abs2eUmleitung)
    (lesartRundfunk : EuLawLean.OpenData.LesartRundfunkSendeauftrag)
    (sektor : SektorCER)
    {a₁ a₂ c₁ c₂ k₁ k₂ z₁ z₂ : Option Bool}
    (ha : optionBoolInfoLe a₁ a₂)
    (hc : optionBoolInfoLe c₁ c₂)
    (hk : optionBoolInfoLe k₁ k₂)
    (hz : optionBoolInfoLe z₁ z₂)
    (f : EuLawLean.OpenData.AnwendungsbereichFall) :
    let f₁ := { f with zugangAusgeschlossenOderEingeschraenkt := z₁ }
    let f₂ := { f with zugangAusgeschlossenOderEingeschraenkt := z₂ }
    ergebnisInfoLe
      (pruefeCerOpenDataVertraulichkeit lesartUmleitung lesartRundfunk sektor a₁ c₁ k₁ f₁).art1Abs2eAusnahmeErfuellt
      (pruefeCerOpenDataVertraulichkeit lesartUmleitung lesartRundfunk sektor a₂ c₂ k₂ f₂).art1Abs2eAusnahmeErfuellt ∧
    ergebnisInfoLe
      (pruefeCerOpenDataVertraulichkeit lesartUmleitung lesartRundfunk sektor a₁ c₁ k₁ f₁).openDataDokumentErfasst
      (pruefeCerOpenDataVertraulichkeit lesartUmleitung lesartRundfunk sektor a₂ c₂ k₂ f₂).openDataDokumentErfasst ∧
    ergebnisInfoLe
      (pruefeCerOpenDataVertraulichkeit lesartUmleitung lesartRundfunk sektor a₁ c₁ k₁ f₁).openDataWeiterverwendungErfasst
      (pruefeCerOpenDataVertraulichkeit lesartUmleitung lesartRundfunk sektor a₂ c₂ k₂ f₂).openDataWeiterverwendungErfasst := by
  have hQual : optionBoolInfoLe
      (if !rl2008_114AufgehobenAm f.stichtag then a₁
       else match lesartUmleitung with
         | .teleologischeUeberleitungAufCerArt1Abs4Und8 => c₁
         | .strengerWortlautOhneEntsprechungInCerArt2 => some false)
      (if !rl2008_114AufgehobenAm f.stichtag then a₂
       else match lesartUmleitung with
         | .teleologischeUeberleitungAufCerArt1Abs4Und8 => c₂
         | .strengerWortlautOhneEntsprechungInCerArt2 => some false) := by
    split
    · exact ha
    · cases lesartUmleitung
      · exact hc
      · exact optionBoolInfoLe_refl _
  have hAbs2e : ergebnisInfoLe
      (pruefeCerOpenDataVertraulichkeit lesartUmleitung lesartRundfunk sektor a₁ c₁ k₁
        { f with zugangAusgeschlossenOderEingeschraenkt := z₁ }).art1Abs2eAusnahmeErfuellt
      (pruefeCerOpenDataVertraulichkeit lesartUmleitung lesartRundfunk sektor a₂ c₂ k₂
        { f with zugangAusgeschlossenOderEingeschraenkt := z₂ }).art1Abs2eAusnahmeErfuellt := by
    unfold pruefeCerOpenDataVertraulichkeit
    dsimp only
    exact ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hz)
      (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hk) (optionBoolZuErgebnis_monoton hQual))
  have hDok : ergebnisInfoLe
      (pruefeCerOpenDataVertraulichkeit lesartUmleitung lesartRundfunk sektor a₁ c₁ k₁
        { f with zugangAusgeschlossenOderEingeschraenkt := z₁ }).openDataDokumentErfasst
      (pruefeCerOpenDataVertraulichkeit lesartUmleitung lesartRundfunk sektor a₂ c₂ k₂
        { f with zugangAusgeschlossenOderEingeschraenkt := z₂ }).openDataDokumentErfasst := by
    unfold pruefeCerOpenDataVertraulichkeit EuLawLean.OpenData.dokumentImAnwendungsbereichArt1
      EuLawLean.OpenData.keineSachlicheAusnahmeArt1Abs2cBisH
    dsimp only
    split
    · exact ergebnisInfoLe_refl _
    · apply openData_undErgebnis_monoton (ergebnisInfoLe_refl _)
      split
      · exact ergebnisInfoLe_refl _
      · apply openData_undErgebnis_monoton (ergebnisInfoLe_refl _)
        apply openData_undErgebnis_monoton (openData_optionNicht_monoton hz)
        exact openData_undErgebnis_monoton
          (openData_optionNicht_monoton (ergebnisZuOptionBool_monoton hAbs2e))
          (ergebnisInfoLe_refl _)
  refine ⟨hAbs2e, hDok, ?_⟩
  unfold pruefeCerOpenDataVertraulichkeit EuLawLean.OpenData.imAnwendungsbereichArt1
  dsimp only
  split
  · exact ergebnisInfoLe_refl _
  · exact openData_undErgebnis_monoton (ergebnisInfoLe_refl _) hDok

/-! ## Brücke 4: CER × AI Act / KI-VO (`EuLawLean.AIAct.*`) — Anhang III Nr. 2 & Art. 113 -/

/-- Differenzierte Art des sektoralen Berührungspunkts einer CER-Position mit **Anhang III Nr. 2
    KI-VO (VO (EU) 2024/1689)** („kritische digitale Infrastruktur, des Straßenverkehrs oder der
    Wasser-, Gas-, Wärme- oder Stromversorgung“):
    * `.direkterSektorBeruehrungspunkt` (6 Positionen): Strom, Fernwärme/-kälte (soweit
      Wärmeversorgung, nicht reine Fernkälte), Erdgas, Straßenverkehr, Trinkwasser sowie Digitale
      Infrastruktur (soweit **kritisch**).
    * `.teilweiseStrassengebundenerOepnv` (1 Position): Öffentlicher Personenverkehr
      (`.verkehr .oeffentlicherVerkehr`), *soweit straßengebunden* (z. B. Bus- oder
      Straßenbahnbetrieb im Straßenverkehr — nicht dagegen reiner Schienen-/U-Bahn-Verkehr!).
    * `.keinBeruehrungspunkt` (12 Positionen): übrige CER-Sektoren und -Teilsektoren. -/
inductive KiVoAnhangIIINr2BeruehrungsArt where
  | direkterSektorBeruehrungspunkt
  | teilweiseStrassengebundenerOepnv
  | keinBeruehrungspunkt
deriving DecidableEq, Repr

/-- Ordnet jeder der 19 CER-Sektor- und Teilsektor-Positionen ihre Berührungspunkt-Kategorie zu
    **Anhang III Nr. 2 KI-VO** zu (6 direkte Sektorberührungspunkte + 1 straßengebundener ÖPNV
    = 7 von 19 Positionen). -/
def kiVoAnhangIIINr2BeruehrungsArt : SektorUndTeilsektorCER → KiVoAnhangIIINr2BeruehrungsArt
  | .energie .strom
  | .energie .fernwaermeUndKaelte
  | .energie .erdgas
  | .verkehr .strassenverkehr
  | .trinkwasser
  | .digitaleInfrastruktur => .direkterSektorBeruehrungspunkt
  | .verkehr .oeffentlicherVerkehr => .teilweiseStrassengebundenerOepnv
  | _ => .keinBeruehrungspunkt

/-- Übersicht über **sektorale Berührungspunkte** der 19 CER-Sektor- und Teilsektor-Positionen mit
    **Anhang III Nr. 2 KI-VO (VO (EU) 2024/1689)** (7 von 19 Positionen: 6 direkte
    Sektorberührungspunkte plus `.verkehr .oeffentlicherVerkehr` für den straßengebundenen Teil
    des ÖPNV).
    Wichtige Abgrenzung: Dies ist eine Übersicht über **Berührungspunkte**, **keine** pauschale
    Subsumtion unter Anhang III Nr. 2! Insbesondere:
    * `.energie .fernwaermeUndKaelte`: Anhang III Nr. 2 erfasst *Wärmeversorgung*, nicht reine
      Fernkälte allein.
    * `.verkehr .oeffentlicherVerkehr`: Erfasst ist allein der *straßengebundene* Teil (z. B. Bus
      im Straßenverkehr), nicht reiner Schienen- oder U-Bahn-Verkehr!
    * `.digitaleInfrastruktur`: Anhang III Nr. 2 verlangt ausdrücklich **kritische** digitale
      Infrastruktur.
    Die konkrete Hochrisiko-Prüfung in `pruefeCerKiVoAnhangIIINr2` wertet daher sowohl den
    sektoralen Berührungspunkt als auch den konkreten Infrastrukturgegenstand
    (`KiVoAnhangIIINr2Gegenstand`) und die Bestimmung als Sicherheitsbauteil bei Verwaltung und
    Betrieb konsistent aus! -/
def sektorHatBeruehrungspunktMitKiVoAnhangIIINr2 (p : SektorUndTeilsektorCER) : Bool :=
  kiVoAnhangIIINr2BeruehrungsArt p != .keinBeruehrungspunkt

/-- Konkreter Infrastruktur- bzw. Versorgungsgegenstand im Sinne von **Anhang III Nr. 2 KI-VO**
    („kritische digitale Infrastruktur, Straßenverkehr oder Wasser-, Gas-, Wärme- oder
    Stromversorgung“). Ermöglicht die exakte tatbestandliche Abgrenzung (z. B. reine Fernkälte
    ≠ Wärmeversorgung; straßengebundener ÖPNV = Straßenverkehr; Kritikalität bei digitaler
    Infrastruktur). -/
inductive KiVoAnhangIIINr2Gegenstand where
  /-- Digitale Infrastruktur — von Anhang III Nr. 2 nur erfasst, wenn sie **kritisch** ist
      (`istKritisch = some true`; bei `some false` → `.nein`, bei `none` → `.offen`). -/
  | digitaleInfrastruktur (istKritisch : Option Bool)
  /-- Straßenverkehr (kann auch straßengebundenen öffentlichen Personenverkehr umfassen!). -/
  | strassenverkehr
  /-- Wasserversorgung. -/
  | wasserversorgung
  /-- Gasversorgung. -/
  | gasversorgung
  /-- Wärmeversorgung (nicht reine Fernkälte ohne Wärmeversorgung!). -/
  | waermeversorgung
  /-- Stromversorgung. -/
  | stromversorgung
  /-- Sonstiger Gegenstand außerhalb von Anhang III Nr. 2 (z. B. reine Fernkälte, Erdöl,
      Wasserstoff, Luft-, Schienen- und Schiffsverkehr, Abwasser, Gesundheit, Banken, FMI, Weltraum,
      Lebensmittel, öffentliche Verwaltung). -/
  | sonstigerNichtInAnhangIIINr2
deriving DecidableEq, Repr

/-- Prüft, ob ein `Option KiVoAnhangIIINr2Gegenstand` die sachliche Infrastruktur- bzw.
    Versorgungsvoraussetzung von **Anhang III Nr. 2 KI-VO** erfüllt. -/
def kiVoAnhangIIINr2GegenstandErfuellt : Option KiVoAnhangIIINr2Gegenstand → Ergebnis
  | none => .offen
  | some (.digitaleInfrastruktur istKritisch) => optionBoolZuErgebnis istKritisch
  | some .sonstigerNichtInAnhangIIINr2 => .nein
  | some _ => .ja

/-- Informationsordnung auf `Option KiVoAnhangIIINr2Gegenstand`. -/
def kiVoGegenstandInfoLe (g₁ g₂ : Option KiVoAnhangIIINr2Gegenstand) : Prop :=
  g₁ = none ∨ g₁ = g₂ ∨
  ∃ k₁ k₂, g₁ = some (.digitaleInfrastruktur k₁) ∧ g₂ = some (.digitaleInfrastruktur k₂) ∧
    optionBoolInfoLe k₁ k₂

theorem kiVoAnhangIIINr2GegenstandErfuellt_monoton
    {g₁ g₂ : Option KiVoAnhangIIINr2Gegenstand} (h : kiVoGegenstandInfoLe g₁ g₂) :
    ergebnisInfoLe (kiVoAnhangIIINr2GegenstandErfuellt g₁)
      (kiVoAnhangIIINr2GegenstandErfuellt g₂) := by
  rcases h with rfl | rfl | ⟨k₁, k₂, rfl, rfl, hk⟩
  · exact ergebnisInfoLe_offen _
  · exact ergebnisInfoLe_refl _
  · exact optionBoolZuErgebnis_monoton hk

/-- Ergebnisprofil der Live-Brücke 4 (CER × KI-VO Anhang III Nr. 2 & Art. 113). -/
structure CerKiVoAnhangIIINr2Profil where
  /-- Besteht ein allgemeiner sektoraler Berührungspunkt der CER-Position mit Anhang III Nr. 2
      (Übersichtsmerkmal — ersetzt nicht die konkrete Tatbestandsprüfung!)? -/
  sektorHatBeruehrungspunktAnhangIIINr2 : Bool
  /-- Erfüllt der konkrete Infrastruktur- oder Versorgungsgegenstand (inkl. Kritikalität bei digitaler
      Infrastruktur, Wärme vs. reine Fernkälte, Straßenverkehr auch im ÖPNV) Anhang III Nr. 2? -/
  gegenstandInAnhangIIINr2 : Ergebnis
  /-- Ist der CER-Sektor nach **Art. 8 CER** von Art. 11 sowie den Kapiteln III, IV und VI CER
      freigestellt (Kapitel II und V bleiben unberührt)? -/
  cerArt8FreigestelltVonArt11UndKapIII_IV_VI : Bool
  /-- Zeitliche Anwendbarkeit von Anhang III KI-VO (Art. 113 Abs. 3 Buchst. c Ziff. i: ab `2. 12. 2027`). -/
  kiVoAnhangIIIZeitlichAnwendbar : Bool
  /-- Zeitliche Anwendbarkeit von Anhang I KI-VO (Art. 113 Abs. 3 Buchst. c Ziff. ii: ab `2. 8. 2028`). -/
  kiVoAnhangIZeitlichAnwendbar : Bool
  /-- Live-Ergebnis aus `EuLawLean.AIAct.hochrisikoAnhangIIISchiene` auf Grundlage des konkreten
      Anhang-III-Nr.-2-Gegenstands und der Bestimmung als Sicherheitsbauteil bei Verwaltung und
      Betrieb. -/
  hochrisikoNachAnhangIIINr2 : Ergebnis
  /-- Live-Ergebnis aus `EuLawLean.AIAct.dokumentationsPflichtArt6Abs4`. -/
  dokumentationsPflichtArt6Abs4 : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke 4: Ruft unmittelbar `EuLawLean.AIAct.bereichAnwendbar`,
    `EuLawLean.AIAct.hochrisikoAnhangIIISchiene` und `EuLawLean.AIAct.dokumentationsPflichtArt6Abs4`
    auf und prüft die konkreten Tatbestandsmerkmale des **Anhang III Nr. 2 KI-VO**
    (Gegenstand einschl. Kritikalität digitaler Infrastruktur, Wärme vs. Kälte, Straßenverkehr auch
    im ÖPNV, sowie bestimmungsgemäße Verwendung als Sicherheitsbauteil bei Verwaltung und Betrieb). -/
def pruefeCerKiVoAnhangIIINr2
    (lesartArt6Abs3 : EuLawLean.AIAct.LesartArt6Abs3)
    (stichtag : DatumZahl)
    (cerPosition : SektorUndTeilsektorCER)
    (gegenstand : Option KiVoAnhangIIINr2Gegenstand)
    (alsSicherheitsbauteilInVerwaltungUndBetriebBestimmt : Option Bool)
    (profilingNatuerlicherPersonen : Bool)
    (ausnahmeBedingung : EuLawLean.AIAct.Art6Abs3Bedingung)
    (keinErheblichesRisiko : Option Bool)
    (anbieterHaeltNichtHochriskant : Bool) : CerKiVoAnhangIIINr2Profil :=
  let beruehrung := sektorHatBeruehrungspunktMitKiVoAnhangIIINr2 cerPosition
  let gegenstandOk := kiVoAnhangIIINr2GegenstandErfuellt gegenstand
  let anwendungsfallOk :=
    ergebnisUnd (boolZuErgebnis beruehrung)
      (ergebnisUnd gegenstandOk
        (optionBoolZuErgebnis alsSicherheitsbauteilInVerwaltungUndBetriebBestimmt))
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
    if !zeitAnhangIII then
      .nein
    else
      match anwendungsfallOk with
      | .ja =>
        EuLawLean.AIAct.hochrisikoAnhangIIISchiene lesartArt6Abs3 stichtag (macheFall true)
      | .nein =>
        EuLawLean.AIAct.hochrisikoAnhangIIISchiene lesartArt6Abs3 stichtag (macheFall false)
      | .offen =>
        let resTrue :=
          EuLawLean.AIAct.hochrisikoAnhangIIISchiene lesartArt6Abs3 stichtag (macheFall true)
        if resTrue == .nein then .nein else .offen
  let dokuPflicht : Ergebnis :=
    if !zeitAnhangIII || !anbieterHaeltNichtHochriskant then
      .nein
    else
      match anwendungsfallOk with
      | .ja =>
        EuLawLean.AIAct.dokumentationsPflichtArt6Abs4 stichtag (macheFall true) true
      | .nein =>
        EuLawLean.AIAct.dokumentationsPflichtArt6Abs4 stichtag (macheFall false) true
      | .offen => .offen
  { sektorHatBeruehrungspunktAnhangIIINr2 := beruehrung
    gegenstandInAnhangIIINr2 := gegenstandOk
    cerArt8FreigestelltVonArt11UndKapIII_IV_VI := istArt8Sektor cerPosition.zuSektor
    kiVoAnhangIIIZeitlichAnwendbar := zeitAnhangIII
    kiVoAnhangIZeitlichAnwendbar := zeitAnhangI
    hochrisikoNachAnhangIIINr2 := hochrisiko
    dokumentationsPflichtArt6Abs4 := dokuPflicht }

/-- **Konsistenzinvariante der KI-VO-Brücke**: Über alle 19 CER-Sektor- und Teilsektor-Positionen
    hinweg impliziert ein positives Hochrisiko-Ergebnis nach Anhang III Nr. 2 zwingend einen
    sektoralen Berührungspunkt (`sektorHatBeruehrungspunktAnhangIIINr2 = true`). -/
theorem hochrisiko_impliziert_sektor_beruehrungspunkt
    (lesart : EuLawLean.AIAct.LesartArt6Abs3)
    (stichtag : DatumZahl)
    (pos : SektorUndTeilsektorCER)
    (g : Option KiVoAnhangIIINr2Gegenstand)
    (sb : Option Bool) (prof : Bool)
    (ausn : EuLawLean.AIAct.Art6Abs3Bedingung)
    (r : Option Bool) (haelt : Bool) :
    (pruefeCerKiVoAnhangIIINr2 lesart stichtag pos g sb prof ausn r haelt).hochrisikoNachAnhangIIINr2 = .ja →
    (pruefeCerKiVoAnhangIIINr2 lesart stichtag pos g sb prof ausn r haelt).sektorHatBeruehrungspunktAnhangIIINr2 = true := by
  unfold pruefeCerKiVoAnhangIIINr2
  dsimp only
  intro hJa
  cases hB : sektorHatBeruehrungspunktMitKiVoAnhangIIINr2 pos with
  | true => rfl
  | false =>
    simp only [hB, boolZuErgebnis, Bool.false_eq_true, ↓reduceIte, ergebnisUnd] at hJa
    by_cases hT : (!EuLawLean.AIAct.bereichAnwendbar stichtag .hochrisikoAnhangIII) = true
    · simp [hT] at hJa
    · simp [hT, EuLawLean.AIAct.hochrisikoAnhangIIISchiene] at hJa

theorem pruefeCerKiVoAnhangIIINr2_monoton
    (lesart : EuLawLean.AIAct.LesartArt6Abs3)
    (stichtag : DatumZahl)
    (pos : SektorUndTeilsektorCER)
    {g₁ g₂ : Option KiVoAnhangIIINr2Gegenstand} (hg : kiVoGegenstandInfoLe g₁ g₂)
    {sb₁ sb₂ r₁ r₂ : Option Bool}
    (hsb : optionBoolInfoLe sb₁ sb₂)
    (hr : optionBoolInfoLe r₁ r₂)
    (prof : Bool) (ausn : EuLawLean.AIAct.Art6Abs3Bedingung) (haelt : Bool) :
    ergebnisInfoLe
      (pruefeCerKiVoAnhangIIINr2 lesart stichtag pos g₁ sb₁ prof ausn r₁ haelt).gegenstandInAnhangIIINr2
      (pruefeCerKiVoAnhangIIINr2 lesart stichtag pos g₂ sb₂ prof ausn r₂ haelt).gegenstandInAnhangIIINr2 ∧
    ergebnisInfoLe
      (pruefeCerKiVoAnhangIIINr2 lesart stichtag pos g₁ sb₁ prof ausn r₁ haelt).hochrisikoNachAnhangIIINr2
      (pruefeCerKiVoAnhangIIINr2 lesart stichtag pos g₂ sb₂ prof ausn r₂ haelt).hochrisikoNachAnhangIIINr2 ∧
    ergebnisInfoLe
      (pruefeCerKiVoAnhangIIINr2 lesart stichtag pos g₁ sb₁ prof ausn r₁ haelt).dokumentationsPflichtArt6Abs4
      (pruefeCerKiVoAnhangIIINr2 lesart stichtag pos g₂ sb₂ prof ausn r₂ haelt).dokumentationsPflichtArt6Abs4 := by
  have hGeg := kiVoAnhangIIINr2GegenstandErfuellt_monoton hg
  have hAnw := ergebnisUnd_monoton (ergebnisInfoLe_refl (boolZuErgebnis (sektorHatBeruehrungspunktMitKiVoAnhangIIINr2 pos)))
    (ergebnisUnd_monoton hGeg (optionBoolZuErgebnis_monoton hsb))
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
  refine ⟨hGeg, ?_, ?_⟩
  · simp only [pruefeCerKiVoAnhangIIINr2]
    by_cases hT : (!EuLawLean.AIAct.bereichAnwendbar stichtag .hochrisikoAnhangIII) = true
    · simp [hT, ergebnisInfoLe]
    · simp only [hT]
      rcases hAnw with hOff | hEq
      · rw [hOff]
        cases hA2 : ergebnisUnd (boolZuErgebnis (sektorHatBeruehrungspunktMitKiVoAnhangIIINr2 pos))
            (ergebnisUnd (kiVoAnhangIIINr2GegenstandErfuellt g₂) (optionBoolZuErgebnis sb₂)) with
        | offen => exact hIfNeinMono (hRiskMono true)
        | nein =>
          rw [hFalseNein]
          by_cases hE : (EuLawLean.AIAct.hochrisikoAnhangIIISchiene lesart stichtag
            { bereich := .kritischeInfrastruktur, anwendungsfallErfuellt := true,
              einsatzZugelassen := .ja, profilingNatuerlicherPersonen := prof,
              ausnahmeBedingung := ausn, keinErheblichesRisiko := optionBoolZuErgebnis r₁ } == .nein) = true
          · simp [hE, ergebnisInfoLe]
          · simp [hE, ergebnisInfoLe]
        | ja => exact hIfNeinLe (hRiskMono true)
      · rw [hEq]
        cases ergebnisUnd (boolZuErgebnis (sektorHatBeruehrungspunktMitKiVoAnhangIIINr2 pos))
            (ergebnisUnd (kiVoAnhangIIINr2GegenstandErfuellt g₂) (optionBoolZuErgebnis sb₂)) with
        | ja => exact hRiskMono true
        | nein => exact hRiskMono false
        | offen => exact hIfNeinMono (hRiskMono true)
  · simp only [pruefeCerKiVoAnhangIIINr2]
    by_cases hT : (!EuLawLean.AIAct.bereichAnwendbar stichtag .hochrisikoAnhangIII || !haelt) = true
    · simp [hT, ergebnisInfoLe]
    · simp only [hT]
      rcases hAnw with hOff | hEq
      · rw [hOff]
        exact ergebnisInfoLe_offen _
      · rw [hEq]
        cases ergebnisUnd (boolZuErgebnis (sektorHatBeruehrungspunktMitKiVoAnhangIIINr2 pos))
            (ergebnisUnd (kiVoAnhangIIINr2GegenstandErfuellt g₂) (optionBoolZuErgebnis sb₂)) <;>
          exact ergebnisInfoLe_refl _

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
  /-- Zulässigkeit nach Art. 14 Abs. 1–3 CER **einschließlich** der in Art. 14 Abs. 2 CER
      ausdrücklich vorausgesetzten DSGVO-Konformität (kann niemals `.ja` sein, wenn
      `dsgvoArt6Und10Zulaessig = .nein` ist!). -/
  cerArt14Zulaessig : Ergebnis
  dsgvoArt6Und10Zulaessig : Ergebnis
  gesamtVerarbeitungRechtmaessig : Ergebnis
  /-- Live-Ergebnis aus `EuLawLean.DSGVO.art17LoeschungAnspruch`. -/
  loeschungsAnspruchArt17 : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke 5A: Verknüpft `zuverlaessigkeitsueberpruefungZulaessigArt14`, Art. 6 & Art. 10 DSGVO
    konsistent nach **Art. 14 Abs. 2 CER** (das geprüfte Art.-6- und Art.-10-Ergebnis wird direkt in
    `datenschutzUndNationalrechtGewahrt` einbezogen) und ruft unmittelbar
    `EuLawLean.DSGVO.art17LoeschungAnspruch` für die Löschungsprüfung auf. -/
def pruefeZuverlaessigkeitCerDsgvo (s : ZuverlaessigkeitDsgvoSachverhalt) :
    ZuverlaessigkeitDsgvoProfil :=
  let art10Ok :=
    ergebnisOder (optionBoolZuErgebnis s.unterBehoerdlicherAufsichtArt10)
      (optionBoolZuErgebnis s.gesetzlicheErmaechtigungMitGarantienArt10)
  let art6Und10Ok := ergebnisUnd (optionBoolZuErgebnis s.rechtsgrundlageArt6Abs1) art10Ok
  -- Art. 14 Abs. 2 CER verlangt selbst Einklang mit VO (EU) 2016/679 (DSGVO):
  let datenschutzEffektiv : Option Bool :=
    ergebnisZuOptionBool
      (ergebnisUnd (optionBoolZuErgebnis s.cerArt14.datenschutzUndNationalrechtGewahrt) art6Und10Ok)
  let art14Ok :=
    zuverlaessigkeitsueberpruefungZulaessigArt14
      { s.cerArt14 with datenschutzUndNationalrechtGewahrt := datenschutzEffektiv }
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

private theorem ergebnisUnd_nein_right (a : Ergebnis) : ergebnisUnd a .nein = .nein := by
  cases a <;> rfl

/-- **Konsistenzsatz zu Art. 14 Abs. 2 CER**: Ist die Strafregisterverarbeitung nach Art. 6 und 10
    DSGVO unzulässig (`.nein`), kann die Zuverlässigkeitsüberprüfung niemals nach Art. 14 CER
    zulässig sein (`cerArt14Zulaessig = .nein`). -/
theorem pruefeZuverlaessigkeitCerDsgvo_konsistent (s : ZuverlaessigkeitDsgvoSachverhalt) :
    (pruefeZuverlaessigkeitCerDsgvo s).dsgvoArt6Und10Zulaessig = .nein →
    (pruefeZuverlaessigkeitCerDsgvo s).cerArt14Zulaessig = .nein := by
  intro hNein
  unfold pruefeZuverlaessigkeitCerDsgvo at hNein ⊢
  dsimp only at hNein ⊢
  rw [hNein]
  unfold zuverlaessigkeitsueberpruefungZulaessigArt14
  dsimp only
  split
  · rfl
  · simp only [ergebnisUnd_nein_right, ergebnisZuOptionBool, optionBoolZuErgebnis]

theorem pruefeZuverlaessigkeitCerDsgvo_monoton
    {s₁ s₂ : ZuverlaessigkeitDsgvoSachverhalt}
    (hk : s₁.cerArt14.kategorie = s₂.cerArt14.kategorie)
    (hc1 : optionBoolInfoLe s₁.cerArt14.nationaleBedingungenUndBegruendeterFall
      s₂.cerArt14.nationaleBedingungenUndBegruendeterFall)
    (hc2 : optionBoolInfoLe s₁.cerArt14.verhaeltnismaessigUndStriktNotwendig
      s₂.cerArt14.verhaeltnismaessigUndStriktNotwendig)
    (hc3 : optionBoolInfoLe s₁.cerArt14.ausschliesslicherSicherheitszweck
      s₂.cerArt14.ausschliesslicherSicherheitszweck)
    (hc4 : optionBoolInfoLe s₁.cerArt14.identitaetGeprueft s₂.cerArt14.identitaetGeprueft)
    (hc5 : optionBoolInfoLe s₁.cerArt14.strafregisterPositionsrelevant
      s₂.cerArt14.strafregisterPositionsrelevant)
    (hc6 : optionBoolInfoLe s₁.cerArt14.datenschutzUndNationalrechtGewahrt
      s₂.cerArt14.datenschutzUndNationalrechtGewahrt)
    (h6 : optionBoolInfoLe s₁.rechtsgrundlageArt6Abs1 s₂.rechtsgrundlageArt6Abs1)
    (h10a : optionBoolInfoLe s₁.unterBehoerdlicherAufsichtArt10 s₂.unterBehoerdlicherAufsichtArt10)
    (h10b : optionBoolInfoLe s₁.gesetzlicheErmaechtigungMitGarantienArt10
      s₂.gesetzlicheErmaechtigungMitGarantienArt10)
    (h17a : optionBoolInfoLe s₁.datenNichtMehrNotwendigArt17Abs1a
      s₂.datenNichtMehrNotwendigArt17Abs1a)
    (h17b : optionBoolInfoLe s₁.aufbewahrungOderRechtsanspruecheErforderlichArt17Abs3
      s₂.aufbewahrungOderRechtsanspruecheErforderlichArt17Abs3) :
    ergebnisInfoLe (pruefeZuverlaessigkeitCerDsgvo s₁).cerArt14Zulaessig
      (pruefeZuverlaessigkeitCerDsgvo s₂).cerArt14Zulaessig ∧
    ergebnisInfoLe (pruefeZuverlaessigkeitCerDsgvo s₁).dsgvoArt6Und10Zulaessig
      (pruefeZuverlaessigkeitCerDsgvo s₂).dsgvoArt6Und10Zulaessig ∧
    ergebnisInfoLe (pruefeZuverlaessigkeitCerDsgvo s₁).gesamtVerarbeitungRechtmaessig
      (pruefeZuverlaessigkeitCerDsgvo s₂).gesamtVerarbeitungRechtmaessig ∧
    ergebnisInfoLe (pruefeZuverlaessigkeitCerDsgvo s₁).loeschungsAnspruchArt17
      (pruefeZuverlaessigkeitCerDsgvo s₂).loeschungsAnspruchArt17 := by
  have hArt10 := ergebnisOder_monoton (optionBoolZuErgebnis_monoton h10a)
    (optionBoolZuErgebnis_monoton h10b)
  have hArt610 := ergebnisUnd_monoton (optionBoolZuErgebnis_monoton h6) hArt10
  have hDsEff : optionBoolInfoLe
      (ergebnisZuOptionBool
        (ergebnisUnd (optionBoolZuErgebnis s₁.cerArt14.datenschutzUndNationalrechtGewahrt)
          (pruefeZuverlaessigkeitCerDsgvo s₁).dsgvoArt6Und10Zulaessig))
      (ergebnisZuOptionBool
        (ergebnisUnd (optionBoolZuErgebnis s₂.cerArt14.datenschutzUndNationalrechtGewahrt)
          (pruefeZuverlaessigkeitCerDsgvo s₂).dsgvoArt6Und10Zulaessig)) :=
    ergebnisZuOptionBool_monoton (ergebnisUnd_monoton (optionBoolZuErgebnis_monoton hc6) hArt610)
  have hArt14 : ergebnisInfoLe (pruefeZuverlaessigkeitCerDsgvo s₁).cerArt14Zulaessig
      (pruefeZuverlaessigkeitCerDsgvo s₂).cerArt14Zulaessig :=
    zuverlaessigkeitsueberpruefungZulaessigArt14_monoton hk hc1 hc2 hc3 hc4 hc5 hDsEff
  have hGes : ergebnisInfoLe (pruefeZuverlaessigkeitCerDsgvo s₁).gesamtVerarbeitungRechtmaessig
      (pruefeZuverlaessigkeitCerDsgvo s₂).gesamtVerarbeitungRechtmaessig :=
    ergebnisUnd_monoton hArt14 hArt610
  refine ⟨hArt14, hArt610, hGes, ?_⟩
  have hGrund := ergebnisOder_monoton (ergebnisNicht_monoton hGes)
    (optionBoolZuErgebnis_monoton h17a)
  have hAusn := optionBoolZuErgebnis_monoton h17b
  change ergebnisInfoLe
    (EuLawLean.DSGVO.art17LoeschungAnspruch
      { grund := some .unrechtmaessigVerarbeitet
        grundErfuellt := ergebnisOder
          (ergebnisNicht (pruefeZuverlaessigkeitCerDsgvo s₁).gesamtVerarbeitungRechtmaessig)
          (optionBoolZuErgebnis s₁.datenNichtMehrNotwendigArt17Abs1a)
        ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe
        ausnahmeErforderlich :=
          optionBoolZuErgebnis s₁.aufbewahrungOderRechtsanspruecheErforderlichArt17Abs3 })
    (EuLawLean.DSGVO.art17LoeschungAnspruch
      { grund := some .unrechtmaessigVerarbeitet
        grundErfuellt := ergebnisOder
          (ergebnisNicht (pruefeZuverlaessigkeitCerDsgvo s₂).gesamtVerarbeitungRechtmaessig)
          (optionBoolZuErgebnis s₂.datenNichtMehrNotwendigArt17Abs1a)
        ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe
        ausnahmeErforderlich :=
          optionBoolZuErgebnis s₂.aufbewahrungOderRechtsanspruecheErforderlichArt17Abs3 })
  unfold EuLawLean.DSGVO.art17LoeschungAnspruch
  dsimp only
  cases hG1 : ergebnisOder
      (ergebnisNicht (pruefeZuverlaessigkeitCerDsgvo s₁).gesamtVerarbeitungRechtmaessig)
      (optionBoolZuErgebnis s₁.datenNichtMehrNotwendigArt17Abs1a) <;>
  cases hG2 : ergebnisOder
      (ergebnisNicht (pruefeZuverlaessigkeitCerDsgvo s₂).gesamtVerarbeitungRechtmaessig)
      (optionBoolZuErgebnis s₂.datenNichtMehrNotwendigArt17Abs1a) <;>
  cases hA1 : optionBoolZuErgebnis s₁.aufbewahrungOderRechtsanspruecheErforderlichArt17Abs3 <;>
  cases hA2 : optionBoolZuErgebnis s₂.aufbewahrungOderRechtsanspruecheErforderlichArt17Abs3 <;>
  simp_all [ergebnisInfoLe, EuLawLean.DSGVO.undErgebnis, EuLawLean.DSGVO.nichtErgebnis]

/-! ### Teil 5B: CER × Hinweisgeber-RL (RL (EU) 2019/1937) -/

/-- Textgeprüfter Befund gegen `02019L1937-20241230`: Weder die CER-Richtlinie (`RL (EU) 2022/2557`)
    noch ihre aufgehobene Vorgängerin (`RL 2008/114/EG`) ist im Anhang der Hinweisgeber-RL
    aufgeführt (`false`), wohl aber **NIS-1** (`RL (EU) 2016/1148` in Anhang Teil I.J Ziff. iii,
    dynamisch ersetzt durch NIS-2), die **DSGVO** (Anhang Teil I.J Ziff. ii), sektorale
    Unionsrechtsakte (Teil I.B, I.D, I.E, I.F, I.G, I.H) sowie Art. 2 Abs. 1 Buchst. b und c. -/
def cerDirektInAnhangHinweisgeberRL : Bool := false
def rl2008_114DirektInAnhangHinweisgeberRL : Bool := false

/-- Sachverhalt zur getrennten Prüfung des objektiven sachlichen Anwendungsbereichs, des
    ex-ante primären Hinweisgeberschutzes und der Haftungsausschlüsse nach Art. 21 Abs. 2, 3 und 7
    bei Meldung eines CER-bezogenen Verstoßes.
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
  /-- Betrifft der gemeldete Verstoß zugleich **Art. 2 Abs. 1 Buchst. b oder c RL (EU) 2019/1937**
      (finanzielle Interessen der Union nach Art. 325 AEUV oder Binnenmarktvorschriften einschl.
      Wettbewerbs- und Beihilferecht)? -/
  ueberschneidungArt2Abs1bUndc : Option Bool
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
  /-- Art. 21 Abs. 3: Stellte die Beschaffung der oder der Zugriff auf die gemeldeten
      Informationen als solche eine eigenständige Straftat dar (z. B. Hacking oder
      Hausfriedensbruch; unerheblich für Abs. 2/7, aber entscheidend für Abs. 3!)? -/
  beschaffungEigenstaendigeStraftatArt21Abs3 : Option Bool
deriving DecidableEq, Repr

/-- Ergebnisprofil der Live-Brücke 5B (CER × Hinweisgeber-RL) mit strikter Trennung zwischen
    objektivem Anwendungsbereich, ex-ante primärem Hinweisgeberschutz, Meldungshaftungsausschluss
    (Art. 21 Abs. 2 & 7) und Beschaffungshaftungsausschluss (Art. 21 Abs. 3). -/
structure MeldeSchutzProfilCer where
  /-- Objektiver sachlicher Anwendungsbereich (Art. 2–3 RL (EU) 2019/1937): bei ausschließlich
      physischem CER-Verstoß ohne Anhang-I- oder Art.-2-Abs.-1-b/c-Überschneidung und ohne
      Art.-2-Abs.-2-Ausdehnung objektiv `.nein`! -/
  sachlichErfasstObjektivRL2019_1937 : Ergebnis
  /-- Ex-ante voller primärer Hinweisgeberschutz (Art. 3, Art. 4 Abs. 1–3, Art. 5 Nr. 7, Art. 6
      Abs. 1 & ErwG 32): kann bei gutgläubigem Irrtum über den Anwendungsbereich auch dann `.ja`
      sein, wenn der Verstoß objektiv außerhalb von Art. 2 Abs. 1 liegt! -/
  vollerWhistleblowerSchutzRL2019_1937 : Ergebnis
  /-- Haftungsausschluss für die **Meldung** vertraulicher CER-Informationen oder
      Geschäftsgeheimnisse (**Art. 21 Abs. 2 & Abs. 7 RL (EU) 2019/1937**, live über
      `Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7`). -/
  haftungsausschlussGeheimnisArt21Abs7 : Ergebnis
  /-- Haftungsausschluss für die **Beschaffung** bzw. den Zugriff (**Art. 21 Abs. 3 RL (EU)
      2019/1937**, live über `Hinweisgeber.haftungsausschlussBeschaffungArt21Abs3`; greift bei
      eigenständiger Straftat nicht → `.nein`, bei `none` ehrlich `.offen`!). -/
  haftungsausschlussBeschaffungArt21Abs3 : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke 5B: Ruft unmittelbar `Hinweisgeber.sachlichErfasstArt2`,
    `Hinweisgeber.anwendbarNachArt3`, `Hinweisgeber.istPrimaererHinweisgeberArt4`,
    `Hinweisgeber.persoenlichErfasstArt4`, `Hinweisgeber.schutzAnspruchArt6Abs1`,
    `Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7` und
    `Hinweisgeber.haftungsausschlussBeschaffungArt21Abs3` auf. -/
def pruefeMeldeSchutzCerHinweisgeber (m : MeldeSchutzSachverhaltCer) : MeldeSchutzProfilCer :=
  let anwendbarArt3 := EuLawLean.Hinweisgeber.anwendbarNachArt3 m.vorrangLageArt3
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
  let wegArt2bUndc :=
    match m.ueberschneidungArt2Abs1bUndc with
    | some true => EuLawLean.Hinweisgeber.sachlichErfasstArt2 .finanzielleInteressenArt325 none
    | some false => .nein
    | none => .offen
  let wegNational :=
    EuLawLean.Hinweisgeber.sachlichErfasstArt2 .nichtInArt2Abs1 m.nationaleAusdehnungArt2Abs2
  let sachlichArt2 :=
    ergebnisOder (ergebnisOder wegNis2 wegDsgvo)
      (ergebnisOder wegSektor (ergebnisOder wegArt2bUndc wegNational))
  let sachlichObjektiv := ergebnisUnd anwendbarArt3 sachlichArt2
  let primaererStatus : Ergebnis :=
    if !m.istNatuerlichePersonArt5Nr7 ||
       !EuLawLean.Hinweisgeber.istPrimaererHinweisgeberArt4 m.personenKategorieArt4 then
      .nein
    else
      EuLawLean.Hinweisgeber.persoenlichErfasstArt4 m.personenKategorieArt4
        m.informationenImBeruflichenKontext
  let schutzArt6 := EuLawLean.Hinweisgeber.schutzAnspruchArt6Abs1 m.schutzLageArt6
  let vollerSchutz := ergebnisUnd anwendbarArt3 (ergebnisUnd primaererStatus schutzArt6)
  let haftungsLage : EuLawLean.Hinweisgeber.HaftungsLageArt21 :=
    { schutzVoraussetzungenErfuellt := vollerSchutz
      keineArt3Abs2Abs3Sperre := anwendbarArt3
      hinreichenderGrundNotwendigkeit := m.hinreichenderGrundNotwendigkeitArt21
      beschaffungEigenstaendigeStraftat := m.beschaffungEigenstaendigeStraftatArt21Abs3 }
  let haftungsAusschlussMeldung :=
    EuLawLean.Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7 haftungsLage
  let haftungsAusschlussBeschaffung :=
    EuLawLean.Hinweisgeber.haftungsausschlussBeschaffungArt21Abs3 haftungsLage
  { sachlichErfasstObjektivRL2019_1937 := sachlichObjektiv
    vollerWhistleblowerSchutzRL2019_1937 := vollerSchutz
    haftungsausschlussGeheimnisArt21Abs7 := haftungsAusschlussMeldung
    haftungsausschlussBeschaffungArt21Abs3 := haftungsAusschlussBeschaffung }

private theorem hinweisgeber_ergebnisUnd_monoton {a₁ a₂ b₁ b₂ : Ergebnis}
    (ha : ergebnisInfoLe a₁ a₂) (hb : ergebnisInfoLe b₁ b₂) :
    ergebnisInfoLe (EuLawLean.Hinweisgeber.ergebnisUnd a₁ b₁)
      (EuLawLean.Hinweisgeber.ergebnisUnd a₂ b₂) := by
  cases a₁ <;> cases a₂ <;> cases b₁ <;> cases b₂ <;>
    simp_all [ergebnisInfoLe, EuLawLean.Hinweisgeber.ergebnisUnd]

private theorem hinweisgeber_ergebnisNicht_monoton {a₁ a₂ : Ergebnis}
    (ha : ergebnisInfoLe a₁ a₂) :
    ergebnisInfoLe (EuLawLean.Hinweisgeber.ergebnisNicht a₁)
      (EuLawLean.Hinweisgeber.ergebnisNicht a₂) := by
  cases a₁ <;> cases a₂ <;> simp_all [ergebnisInfoLe, EuLawLean.Hinweisgeber.ergebnisNicht]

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
    (h2bc : optionBoolInfoLe m₁.ueberschneidungArt2Abs1bUndc m₂.ueberschneidungArt2Abs1bUndc)
    (hExt : optionBoolInfoLe m₁.nationaleAusdehnungArt2Abs2 m₂.nationaleAusdehnungArt2Abs2)
    (hKont : optionBoolInfoLe m₁.informationenImBeruflichenKontext
      m₂.informationenImBeruflichenKontext)
    (hWahr : optionBoolInfoLe m₁.schutzLageArt6.hinreichenderGrundWahrheit
      m₂.schutzLageArt6.hinreichenderGrundWahrheit)
    (hAnw : optionBoolInfoLe m₁.schutzLageArt6.hinreichenderGrundAnwendungsbereich
      m₂.schutzLageArt6.hinreichenderGrundAnwendungsbereich)
    (hNotw : optionBoolInfoLe m₁.hinreichenderGrundNotwendigkeitArt21
      m₂.hinreichenderGrundNotwendigkeitArt21)
    (hStraf : optionBoolInfoLe m₁.beschaffungEigenstaendigeStraftatArt21Abs3
      m₂.beschaffungEigenstaendigeStraftatArt21Abs3) :
    ergebnisInfoLe (pruefeMeldeSchutzCerHinweisgeber m₁).sachlichErfasstObjektivRL2019_1937
      (pruefeMeldeSchutzCerHinweisgeber m₂).sachlichErfasstObjektivRL2019_1937 ∧
    ergebnisInfoLe (pruefeMeldeSchutzCerHinweisgeber m₁).vollerWhistleblowerSchutzRL2019_1937
      (pruefeMeldeSchutzCerHinweisgeber m₂).vollerWhistleblowerSchutzRL2019_1937 ∧
    ergebnisInfoLe (pruefeMeldeSchutzCerHinweisgeber m₁).haftungsausschlussGeheimnisArt21Abs7
      (pruefeMeldeSchutzCerHinweisgeber m₂).haftungsausschlussGeheimnisArt21Abs7 ∧
    ergebnisInfoLe (pruefeMeldeSchutzCerHinweisgeber m₁).haftungsausschlussBeschaffungArt21Abs3
      (pruefeMeldeSchutzCerHinweisgeber m₂).haftungsausschlussBeschaffungArt21Abs3 := by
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
      · apply ergebnisOder_monoton
        · cases h1 : m₁.ueberschneidungArt2Abs1bUndc <;>
          cases h2 : m₂.ueberschneidungArt2Abs1bUndc <;>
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
  refine ⟨hSachl, hSchutz, ?_, ?_⟩
  · change ergebnisInfoLe
      (EuLawLean.Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7
        { schutzVoraussetzungenErfuellt :=
            (pruefeMeldeSchutzCerHinweisgeber m₁).vollerWhistleblowerSchutzRL2019_1937
          keineArt3Abs2Abs3Sperre := EuLawLean.Hinweisgeber.anwendbarNachArt3 m₁.vorrangLageArt3
          hinreichenderGrundNotwendigkeit := m₁.hinreichenderGrundNotwendigkeitArt21
          beschaffungEigenstaendigeStraftat := m₁.beschaffungEigenstaendigeStraftatArt21Abs3 })
      (EuLawLean.Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7
        { schutzVoraussetzungenErfuellt :=
            (pruefeMeldeSchutzCerHinweisgeber m₂).vollerWhistleblowerSchutzRL2019_1937
          keineArt3Abs2Abs3Sperre := EuLawLean.Hinweisgeber.anwendbarNachArt3 m₂.vorrangLageArt3
          hinreichenderGrundNotwendigkeit := m₂.hinreichenderGrundNotwendigkeitArt21
          beschaffungEigenstaendigeStraftat := m₂.beschaffungEigenstaendigeStraftatArt21Abs3 })
    unfold EuLawLean.Hinweisgeber.haftungsausschlussMeldungArt21Abs2Und7
    dsimp only
    apply hinweisgeber_ergebnisUnd_monoton
    · rw [hArt3]
      exact hinweisgeber_ergebnisUnd_monoton hSchutz (ergebnisInfoLe_refl _)
    · exact hinweisgeber_vonOption_monoton hNotw
  · change ergebnisInfoLe
      (EuLawLean.Hinweisgeber.haftungsausschlussBeschaffungArt21Abs3
        { schutzVoraussetzungenErfuellt :=
            (pruefeMeldeSchutzCerHinweisgeber m₁).vollerWhistleblowerSchutzRL2019_1937
          keineArt3Abs2Abs3Sperre := EuLawLean.Hinweisgeber.anwendbarNachArt3 m₁.vorrangLageArt3
          hinreichenderGrundNotwendigkeit := m₁.hinreichenderGrundNotwendigkeitArt21
          beschaffungEigenstaendigeStraftat := m₁.beschaffungEigenstaendigeStraftatArt21Abs3 })
      (EuLawLean.Hinweisgeber.haftungsausschlussBeschaffungArt21Abs3
        { schutzVoraussetzungenErfuellt :=
            (pruefeMeldeSchutzCerHinweisgeber m₂).vollerWhistleblowerSchutzRL2019_1937
          keineArt3Abs2Abs3Sperre := EuLawLean.Hinweisgeber.anwendbarNachArt3 m₂.vorrangLageArt3
          hinreichenderGrundNotwendigkeit := m₂.hinreichenderGrundNotwendigkeitArt21
          beschaffungEigenstaendigeStraftat := m₂.beschaffungEigenstaendigeStraftatArt21Abs3 })
    unfold EuLawLean.Hinweisgeber.haftungsausschlussBeschaffungArt21Abs3
    dsimp only
    exact hinweisgeber_ergebnisUnd_monoton hSchutz
      (hinweisgeber_ergebnisNicht_monoton (hinweisgeber_vonOption_monoton hStraf))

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

/-- **Brücke 1 (CER × NIS-2 — tatsächliche Ermittlung, Art.-8-Dauerausschluss, VDA-Sonderfrist)**:
    1. Ein kleiner Trinkwasserversorger (`11` Beschäftigte), der zwar die Art.-6-Kriterien erfüllt,
       dessen Einstufung aber noch aussteht (`alsKritischeEinrichtungErmitteltArt6 = some false`),
       bleibt unter NIS-2 `.nichtErfasst`! Erst nach **tatsächlicher Ermittlung** (`some true`)
       stuft Art. 2 Abs. 3 & Art. 3 Abs. 1 Buchst. f NIS-2 ihn auf `.wesentlich` hoch, während
       CER-Kapitel III in den ersten 9 Monaten nach Mitteilung noch in der Anlauffrist steht
       (echte zeitliche Schere `.ja`).
    2. Digitale Infrastruktur (Anhang Nr. 8) nach 14 Monaten: kraft **Art. 8 CER** dauerhaft von
       Art. 11 sowie Kapiteln III, IV und VI CER ausgeschlossen (`dauerhafterArt8Ausschluss = true`),
       **keine** zeitliche Schere (`zeitlicheSchereNis2OhneCerKapitelIII = .nein`), unter NIS-2
       `.wesentlich`.
    3. Meldefristen: Bei einem Vertrauensdiensteanbieter gilt nach `25 h` die 24h-Sonderfrist des
       Art. 23 Abs. 4 UAbs. 2 NIS-2 **nur**, wenn Vertrauensdienste betroffen sind (`some true` →
       `.nein`); ist ausschließlich ein anderer Dienst betroffen (`some false`), gilt die allgemeine
       72h-Frist (`.offen`), bei `none` ebenfalls ehrlich `.offen`! Zudem können CER-Erstmeldung
       (`26 h` mit operativer Unmöglichkeit → `.ja`) und NIS-2-Frühwarnung (`20 h` → `.offen` vs.
       `26 h` → `.nein`) zu unterschiedlichen Zeitpunkten erfolgen. -/
theorem bruecke1_cer_nis2_einstufung_art8_und_meldefristen :
    let kleinDaten : EuLawLean.NIS2.UnternehmensDaten :=
      { beschaeftigte := 11
        jahresumsatzEuro := 2_000_000
        jahresbilanzsummeEuro := 1_500_000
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
    let pAusstehend := pruefeCerNis2StatusUndGeltung cerTrinkwasser (some false) (some false) ⟨0, 0⟩ nis2KleinTrinkwasser
    let pWasser := pruefeCerNis2StatusUndGeltung cerTrinkwasser (some true) (some true) ⟨5, 0⟩ nis2KleinTrinkwasser
    let pDigital14 := pruefeCerNis2StatusUndGeltung cerDigital (some true) (some true) ⟨14, 0⟩ nis2Digital
    let vorfall26h : VorfallMeldungSachverhaltArt15 :=
      { erheblicheStoerungOderPotenzial := some true
        stundenBisErstmeldung := 26
        unverzueglichGemeldet := some true
        operativUnmoeglich := some true
        ausfuehrlicherBerichtErforderlich := some true
        dauerBerichtAbErstmeldung := ⟨1, 0⟩
        dauerBerichtAbVorfall := ⟨1, 0⟩
        betroffeneMitgliedstaaten := 2 }
    let mVdaBetroffen :=
      vergleicheMeldefristenCerUndNis2 .art15Abs1AbErstmeldung vorfall26h 26 25 true (some true) false ⟨1, 0⟩ none none
    let mVdaAndererDienst :=
      vergleicheMeldefristenCerUndNis2 .art15Abs1AbErstmeldung vorfall26h 20 25 true (some false) false ⟨1, 0⟩ none none
    let mVdaOffen :=
      vergleicheMeldefristenCerUndNis2 .art15Abs1AbErstmeldung vorfall26h 20 25 true none false ⟨1, 0⟩ none none
    -- 1. Bloße Ermittelbarkeit ohne tatsächliche Einstufung stuft NICHT hoch:
    EuLawLean.NIS2.klassifiziereEinrichtung nis2KleinTrinkwasser = .nichtErfasst ∧
    pAusstehend.cerKapitelIIErmittelbar = .ja ∧
    pAusstehend.cerTatsaechlichErmitteltArt6 = .nein ∧
    pAusstehend.nis2EinrichtungsArt = .nichtErfasst ∧
    -- 2. Nach tatsächlicher Ermittlung → NIS-2 .wesentlich + echte zeitliche Schere bei 5 Monaten:
    pWasser.cerTatsaechlichErmitteltArt6 = .ja ∧
    pWasser.cerKapitelIIIKraftUnionsrechts = .ja ∧
    pWasser.cerKapitelIIIZeitlichAktiv = .nein ∧
    pWasser.nis2EinrichtungsArt = .wesentlich ∧
    pWasser.zeitlicheSchereNis2OhneCerKapitelIII = .ja ∧
    -- 3. Digitale Infrastruktur nach 14 Monaten: dauerhafter Art.-8-Ausschluss, KEINE zeitliche Schere:
    pDigital14.cerTatsaechlichErmitteltArt6 = .ja ∧
    pDigital14.cerKapitelIIIKraftUnionsrechts = .nein ∧
    pDigital14.dauerhafterArt8AusschlussVonCerKapitelIII = true ∧
    pDigital14.cerKapitelIIIZeitlichAktiv = .nein ∧
    pDigital14.nis2EinrichtungsArt = .wesentlich ∧
    pDigital14.zeitlicheSchereNis2OhneCerKapitelIII = .nein ∧
    -- 4. VDA-24h-Sonderfrist nur bei Betroffenheit der Vertrauensdienste + getrennte Frühwarnungszeit:
    mVdaBetroffen.cerErstmeldung24h = .ja ∧
    mVdaBetroffen.nis2Fruehwarnung24h = .nein ∧
    mVdaBetroffen.nis2Vorfallmeldung72hBzw24hVda = .nein ∧
    mVdaAndererDienst.nis2Fruehwarnung24h = .offen ∧
    mVdaAndererDienst.nis2Vorfallmeldung72hBzw24hVda = .offen ∧
    mVdaOffen.nis2Vorfallmeldung72hBzw24hVda = .offen ∧
    mVdaBetroffen.cerAusfuehrlicherBericht1Monat = .ja ∧
    mVdaBetroffen.nis2Abschlussbericht1Monat = .ja := by
  decide

/-- **Brücke 2 (CER × DORA — Konsistenz bei Art. 2 Abs. 3 & präzise Dreifach-Freistellung)**:
    Beweist für ein tatsächlich nach Art. 6 CER im Sektor Nr. 3 (Bankwesen) ermitteltes
    Kreditinstitut:
    1. Reguläres Kreditinstitut → `.doraGiltUndCerArt8Greift`.
    2. Postgiroamt (Art. 2 Abs. 3 Buchst. f DORA) über alle drei NIS-2-Varianten:
       - `wesentlichOderWichtigNis2 = some true` → `(.nis2GiltWeiterWegenDoraAusnahme, .doraAusnahmeArt2Abs3UndCerArt8NurNis2GiltWeiter)`;
       - `wesentlichOderWichtigNis2 = some false` → `(.keinesVonBeiden, .doraAusnahmeArt2Abs3UndCerArt8KeinNis2)`;
       - `wesentlichOderWichtigNis2 = none` → `(.offen, .offen)` (keine widersprüchliche Ausgabe!).
    3. Präzise Dreifach-Freistellung für ein tatsächlich ermitteltes CRD-Art.-2-Abs.-5-Nr.-4–23-
       Kreditinstitut nach wirksamer nationaler Ausnahme gem. Art. 2 Abs. 4 DORA: in allen drei
       NIS-2-Varianten greift `.dreifachFreistellungWederDoraNochNis2NochCerKapIII` (unbeschadet
       von Art. 8 Satz 2 CER und fortgeltendem CER Kapitel II!). -/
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
    let pReg := pruefeCerDoraVerhaeltnis .wortlautDeWenigerAls15 cerBank (some true) doraBasis (some false) (some true) mLevel1
    let pPostTrue := pruefeCerDoraVerhaeltnis .wortlautDeWenigerAls15 cerBank (some true) doraPostgiro (some false) (some true) mLevel1
    let pPostFalse := pruefeCerDoraVerhaeltnis .wortlautDeWenigerAls15 cerBank (some true) doraPostgiro (some false) (some false) mLevel1
    let pPostNone := pruefeCerDoraVerhaeltnis .wortlautDeWenigerAls15 cerBank (some true) doraPostgiro (some false) none mLevel1
    let pOptOutTrue := pruefeCerDoraVerhaeltnis .wortlautDeWenigerAls15 cerBank (some true) doraOptOutAbs4 (some false) (some true) mLevel1
    let pOptOutFalse := pruefeCerDoraVerhaeltnis .wortlautDeWenigerAls15 cerBank (some true) doraOptOutAbs4 (some false) (some false) mLevel1
    let pOptOutNone := pruefeCerDoraVerhaeltnis .wortlautDeWenigerAls15 cerBank (some true) doraOptOutAbs4 (some false) none mLevel1
    pReg.doraAnwendbar = .ja ∧
    pReg.cerKapitelIII_IV_VI = .nein ∧
    pReg.finanzRegime = .doraGiltUndCerArt8Greift ∧
    pReg.doraMeldefristLevel1 = .offen ∧
    pPostTrue.doraNis2Verhaeltnis = .nis2GiltWeiterWegenDoraAusnahme ∧
    pPostTrue.finanzRegime = .doraAusnahmeArt2Abs3UndCerArt8NurNis2GiltWeiter ∧
    pPostFalse.doraNis2Verhaeltnis = .keinesVonBeiden ∧
    pPostFalse.finanzRegime = .doraAusnahmeArt2Abs3UndCerArt8KeinNis2 ∧
    pPostNone.doraNis2Verhaeltnis = .offen ∧
    pPostNone.finanzRegime = .offen ∧
    pOptOutTrue.doraNis2Verhaeltnis = .doppelbefreiungDoraArt2Abs4UndNis2Art2Abs10 ∧
    pOptOutTrue.finanzRegime = .dreifachFreistellungWederDoraNochNis2NochCerKapIII ∧
    pOptOutFalse.finanzRegime = .dreifachFreistellungWederDoraNochNis2NochCerKapIII ∧
    pOptOutNone.finanzRegime = .dreifachFreistellungWederDoraNochNis2NochCerKapIII := by
  decide

/-- **Regression zu Brücke 1 & 2 (Verbindliche Art.-6-Einstufung ohne zweite Sachprüfung)**:
    1. Trinkwasserversorger mit 11 Beschäftigten, bestätigter Einstufung
       (`alsKritischeEinrichtungErmitteltArt6 = some true`) und Mitteilung nach 5 Monaten, jedoch
       unbekannter behördlicher Störungsbewertung (`erheblicheStoerungArt6Abs2c = none`):
       `cerKapitelIIErmittelbar` bleibt ehrlich `.offen`, aber `cerTatsaechlichErmitteltArt6 = .ja`,
       `nis2EinrichtungsArt = .wesentlich`, `cerKapitelIIIKraftUnionsrechts = .ja`,
       `cerKapitelIIIZeitlichAktiv = .nein` und `zeitlicheSchereNis2OhneCerKapitelIII = .ja`
       (sowie bei `[some false, none, some true]` exakt `[.nichtErfasst, .offen, .wesentlich]`).
    2. Entsprechend eingestuftes Kreditinstitut (`erheblicheStoerungArt6Abs2c = none`,
       `alsKritischeEinrichtungErmitteltArt6 = some true`): `cerKapitelIIErmittelbar = .offen`,
       `cerTatsaechlichErmitteltArt6 = .ja`, bei wirksamem DORA-Art.-2-Abs.-4-Opt-out
       `.dreifachFreistellungWederDoraNochNis2NochCerKapIII`, bei Art.-2-Abs.-3-Postgiroamt mit
       NIS-2 `.doraAusnahmeArt2Abs3UndCerArt8NurNis2GiltWeiter` und im Regelfall
       `.doraGiltUndCerArt8Greift`. -/
theorem bruecke1_und_2_bestaetigte_art6_einstufung_ohne_stoerungsbewertung :
    let kleinDaten : EuLawLean.NIS2.UnternehmensDaten :=
      { beschaeftigte := 11
        jahresumsatzEuro := 2_000_000
        jahresbilanzsummeEuro := 1_500_000
        oeffentlicheBeteiligungMind25Prozent := false
        aggregierteKlasseMitPartnern := some none
        mitgliedstaatWendetUnabhaengigkeitErwG16An := some false }
    let cerWasserOhneStoerung : EinstufungsSachverhaltArt6 :=
      { stichtag := datumErmittlungKritischeEinrichtungenFrist
        umgesetzt := some true
        sektor := .trinkwasser
        erbringtWesentlichenDienstArt6Abs2a := some true
        imHoheitsgebietTaetigUndInfrastrukturDortArt6Abs2b := some true
        erheblicheStoerungArt6Abs2c := none
        ausschlussLage := keineAusschluesseArt1 }
    let cerBankOhneStoerung : EinstufungsSachverhaltArt6 :=
      { cerWasserOhneStoerung with sektor := .bankwesen }
    let nis2KleinWasser : EuLawLean.NIS2.GeltungsSachverhalt :=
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
    let doraOptOut : EuLawLean.DORA.GeltungsSachverhalt :=
      { doraBasis with
        crdArt2Abs5Nr4Bis23Stelle := some true
        mitgliedstaatNutztArt2Abs4Ausnahme := some true }
    let doraPostgiro : EuLawLean.DORA.GeltungsSachverhalt :=
      { doraBasis with postgiroamtArt2Abs5Nr3Crd := some true }
    let mLevel1 : EuLawLean.DORA.MeldeStufenSachverhalt :=
      { stufe := .erstmeldung
        rtsFristStunden := none
        verstricheneStunden := 12
        statusOderHandhabungErheblichGeaendert := none
        behordenAntragZwischenmeldung := none
        ursachenanalyseAbgeschlossen := none
        tatsaechlicheAuswirkungenBezifferbar := none
        minderungsmassnahmenGetroffen := false }
    let pWasserJa := pruefeCerNis2StatusUndGeltung cerWasserOhneStoerung (some true) (some true) ⟨5, 0⟩ nis2KleinWasser
    let pWasserOffen := pruefeCerNis2StatusUndGeltung cerWasserOhneStoerung none (some true) ⟨5, 0⟩ nis2KleinWasser
    let pWasserNein := pruefeCerNis2StatusUndGeltung cerWasserOhneStoerung (some false) (some false) ⟨5, 0⟩ nis2KleinWasser
    let pBankOptOut := pruefeCerDoraVerhaeltnis .wortlautDeWenigerAls15 cerBankOhneStoerung (some true) doraOptOut (some false) (some true) mLevel1
    let pBankPostgiro := pruefeCerDoraVerhaeltnis .wortlautDeWenigerAls15 cerBankOhneStoerung (some true) doraPostgiro (some false) (some true) mLevel1
    let pBankReg := pruefeCerDoraVerhaeltnis .wortlautDeWenigerAls15 cerBankOhneStoerung (some true) doraBasis (some false) (some true) mLevel1
    pWasserJa.cerKapitelIIErmittelbar = .offen ∧
    pWasserJa.cerTatsaechlichErmitteltArt6 = .ja ∧
    pWasserJa.nis2EinrichtungsArt = .wesentlich ∧
    pWasserJa.cerKapitelIIIKraftUnionsrechts = .ja ∧
    pWasserJa.cerKapitelIIIZeitlichAktiv = .nein ∧
    pWasserJa.zeitlicheSchereNis2OhneCerKapitelIII = .ja ∧
    pWasserOffen.nis2EinrichtungsArt = .offen ∧
    pWasserNein.nis2EinrichtungsArt = .nichtErfasst ∧
    pBankOptOut.cerKapitelIIErmittelbar = .offen ∧
    pBankOptOut.cerTatsaechlichErmitteltArt6 = .ja ∧
    pBankOptOut.finanzRegime = .dreifachFreistellungWederDoraNochNis2NochCerKapIII ∧
    pBankPostgiro.cerKapitelIIErmittelbar = .offen ∧
    pBankPostgiro.cerTatsaechlichErmitteltArt6 = .ja ∧
    pBankPostgiro.finanzRegime = .doraAusnahmeArt2Abs3UndCerArt8NurNis2GiltWeiter ∧
    pBankReg.finanzRegime = .doraGiltUndCerArt8Greift := by
  decide

/-- **Brücke 3 (CER Art. 27 × Open-Data-RL Art. 1 Abs. 2 Buchst. e — Tatbestandstreue)**:
    1. Ohne Zugangsbeschränkung (`zugangAusgeschlossenOderEingeschraenkt = some false`) greift
       Art. 1 Abs. 2 Buchst. e in **keiner** Lesart (`art1Abs2eAusnahmeErfuellt = .nein`,
       `openDataWeiterverwendungErfasst = .ja`), da Art. 1 Abs. 4 und 8 CER keine eigenständige
       Zugangssperre schaffen.
    2. Bei bestehender kausaler Zugangsbeschränkung (`some true`) zeigt `art1Abs2eAusnahmeErfuellt`
       ab dem `18. 10. 2024` exakt den Verweisungsbruch nach Art. 27 CER (teleologisch `.ja` vs.
       strenger Wortlaut `.nein`), während `openDataWeiterverwendungErfasst` wegen der
       fortbestehenden nationalen Zugangsbeschränkung (Buchst. d Ziff. i / Buchst. f) in **beiden**
       Lesarten `.nein` bleibt.
    3. Vor dem `18. 10. 2024` entscheidet allein die eigenständige Altqualifikation nach Art. 2
       Buchst. d RL 2008/114/EG — unabhängig von CER und auch außerhalb der zwei ECI-Altsektoren. -/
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
    let pOffenTel := pruefeCerOpenDataVertraulichkeit
      .teleologischeUeberleitungAufCerArt1Abs4Und8 .funktionsgebundenFuerAlle
      .energie (some false) (some true) (some true) fallOffen
    let pOffenStreng := pruefeCerOpenDataVertraulichkeit
      .strengerWortlautOhneEntsprechungInCerArt2 .funktionsgebundenFuerAlle
      .energie (some false) (some true) (some true) fallOffen
    let pSperreTel := pruefeCerOpenDataVertraulichkeit
      .teleologischeUeberleitungAufCerArt1Abs4Und8 .funktionsgebundenFuerAlle
      .energie (some false) (some true) (some true) fallMitZugangssperre
    let pSperreStreng := pruefeCerOpenDataVertraulichkeit
      .strengerWortlautOhneEntsprechungInCerArt2 .funktionsgebundenFuerAlle
      .energie (some false) (some true) (some true) fallMitZugangssperre
    let pVorAufhebungAlt := pruefeCerOpenDataVertraulichkeit
      .strengerWortlautOhneEntsprechungInCerArt2 .funktionsgebundenFuerAlle
      .trinkwasser (some true) (some false) (some true)
      { fallMitZugangssperre with stichtag := 20241017 }
    -- 1. Frei zugängliches Dokument: keine Auslösung von Art. 1 Abs. 2 Buchst. e in beiden Lesarten!
    pOffenTel.art1Abs2eAusnahmeErfuellt = .nein ∧
    pOffenTel.openDataWeiterverwendungErfasst = .ja ∧
    pOffenStreng.art1Abs2eAusnahmeErfuellt = .nein ∧
    pOffenStreng.openDataWeiterverwendungErfasst = .ja ∧
    -- 2. Zugangsbeschränktes Dokument ab 18. 10. 2024: Verweisungsbruch in Buchst. e, aber Schutz über Buchst. d/f bleibt!
    pSperreTel.rl2008_114Aufgehoben = true ∧
    pSperreTel.art1Abs2eAusnahmeErfuellt = .ja ∧
    pSperreStreng.art1Abs2eAusnahmeErfuellt = .nein ∧
    pSperreTel.openDataWeiterverwendungErfasst = .nein ∧
    pSperreStreng.openDataWeiterverwendungErfasst = .nein ∧
    -- 3. Vor dem 18. 10. 2024: Altqualifikation nach RL 2008/114/EG Art. 2 Buchst. d unabhängig von CER/ECI-Sektoren:
    pVorAufhebungAlt.rl2008_114Aufgehoben = false ∧
    pVorAufhebungAlt.warEciAltSektor2008_114 = false ∧
    pVorAufhebungAlt.art1Abs2eAusnahmeErfuellt = .ja ∧
    pVorAufhebungAlt.openDataWeiterverwendungErfasst = .nein := by
  decide

/-- **Brücke 4 (CER × KI-VO Anhang III Nr. 2 & Art. 113 — Berührungspunkte & konkrete Kriterien)**:
    1. Sektorale Berührungspunkte: **7 von 19** CER-Positionen berühren Anhang III Nr. 2 KI-VO
       (6 direkte Sektorberührungspunkte plus 1 straßengebundener Teil des ÖPNV; 12 Positionen
       ohne Berührungspunkt).
    2. Konkrete Tatbestandsprüfung nach Anhang III Nr. 2 KI-VO:
       - Reine Fernkälte (`.energie .fernwaermeUndKaelte`, Gegenstand `.sonstigerNichtInAnhangIIINr2`)
         ist **keine** Wärmeversorgung → `.nein`.
       - Straßengebundener öffentlicher Personenverkehr (`.verkehr .oeffentlicherVerkehr`,
         Gegenstand `.strassenverkehr` als Sicherheitsbauteil) → `sektorHatBeruehrungspunktAnhangIIINr2 = true`
         und ab `2. 12. 2027` `.ja`; rein schienengebundener ÖPNV (`.sonstigerNichtInAnhangIIINr2`) → `.nein`!
       - Digitale Infrastruktur (nach Art. 8 CER von **Art. 11 sowie Kapiteln III, IV und VI**
         freigestellt, bei Fortgeltung von Kapitel II und V): nur bei **Kritikalität** (`some true`)
         ab `2. 12. 2027` `.ja` (am `1. 12. 2027` `.nein`), ohne Kritikalität (`some false`) `.nein`,
         bei unbekannter Kritikalität (`none`) ehrlich `.offen`!
       - Wasserstoff (`.energie .wasserstoff`) außerhalb Anhang III Nr. 2 → `.nein`. -/
theorem bruecke4_cer_kivo_beruehrungspunkte_und_tatbestandsmerkmale :
    (SektorUndTeilsektorCER.alle.filter (fun p => kiVoAnhangIIINr2BeruehrungsArt p == .direkterSektorBeruehrungspunkt)).length = 6 ∧
    (SektorUndTeilsektorCER.alle.filter (fun p => kiVoAnhangIIINr2BeruehrungsArt p == .teilweiseStrassengebundenerOepnv)).length = 1 ∧
    (SektorUndTeilsektorCER.alle.filter sektorHatBeruehrungspunktMitKiVoAnhangIIINr2).length = 7 ∧
    (SektorUndTeilsektorCER.alle.filter (fun p => !sektorHatBeruehrungspunktMitKiVoAnhangIIINr2 p)).length = 12 ∧
    let pVor := pruefeCerKiVoAnhangIIINr2 .kumulativ 20271201 .digitaleInfrastruktur
      (some (.digitaleInfrastruktur (some true))) (some true) false .keine none false
    let pAbKrit := pruefeCerKiVoAnhangIIINr2 .kumulativ 20271202 .digitaleInfrastruktur
      (some (.digitaleInfrastruktur (some true))) (some true) false .keine none false
    let pAbNichtKrit := pruefeCerKiVoAnhangIIINr2 .kumulativ 20271202 .digitaleInfrastruktur
      (some (.digitaleInfrastruktur (some false))) (some true) false .keine none false
    let pAbKritOffen := pruefeCerKiVoAnhangIIINr2 .kumulativ 20271202 .digitaleInfrastruktur
      (some (.digitaleInfrastruktur none)) (some true) false .keine none false
    let pReineFernkaelte := pruefeCerKiVoAnhangIIINr2 .kumulativ 20280802 (.energie .fernwaermeUndKaelte)
      (some .sonstigerNichtInAnhangIIINr2) (some true) false .keine none false
    let pOepnvStrasse := pruefeCerKiVoAnhangIIINr2 .kumulativ 20280802 (.verkehr .oeffentlicherVerkehr)
      (some .strassenverkehr) (some true) false .keine none false
    let pOepnvSchiene := pruefeCerKiVoAnhangIIINr2 .kumulativ 20280802 (.verkehr .oeffentlicherVerkehr)
      (some .sonstigerNichtInAnhangIIINr2) (some true) false .keine none false
    let pWasserstoff := pruefeCerKiVoAnhangIIINr2 .kumulativ 20271202 (.energie .wasserstoff)
      (some .sonstigerNichtInAnhangIIINr2) (some true) false .keine none false
    pVor.kiVoAnhangIIIZeitlichAnwendbar = false ∧
    pVor.hochrisikoNachAnhangIIINr2 = .nein ∧
    pAbKrit.sektorHatBeruehrungspunktAnhangIIINr2 = true ∧
    pAbKrit.cerArt8FreigestelltVonArt11UndKapIII_IV_VI = true ∧
    pAbKrit.kiVoAnhangIIIZeitlichAnwendbar = true ∧
    pAbKrit.hochrisikoNachAnhangIIINr2 = .ja ∧
    pAbNichtKrit.hochrisikoNachAnhangIIINr2 = .nein ∧
    pAbKritOffen.hochrisikoNachAnhangIIINr2 = .offen ∧
    pReineFernkaelte.sektorHatBeruehrungspunktAnhangIIINr2 = true ∧
    pReineFernkaelte.hochrisikoNachAnhangIIINr2 = .nein ∧
    pOepnvStrasse.sektorHatBeruehrungspunktAnhangIIINr2 = true ∧
    pOepnvStrasse.hochrisikoNachAnhangIIINr2 = .ja ∧
    pOepnvSchiene.sektorHatBeruehrungspunktAnhangIIINr2 = true ∧
    pOepnvSchiene.hochrisikoNachAnhangIIINr2 = .nein ∧
    pWasserstoff.sektorHatBeruehrungspunktAnhangIIINr2 = false ∧
    pWasserstoff.hochrisikoNachAnhangIIINr2 = .nein := by
  decide

/-- **Brücke 5A (Art. 14 CER × Art. 6, 10, 17 DSGVO — konsistente Art.-14-Abs.-2-Bindung)**:
    Ohne behördliche Aufsicht und ohne nationale gesetzliche Ermächtigung mit Garantien (Art. 10
    DSGVO) ist die Strafregisterabfrage sowohl nach DSGVO (`.nein`) als auch nach **Art. 14 Abs. 2
    CER** (`cerArt14Zulaessig = .nein`!) unzulässig und löst unmittelbar den Löschungsanspruch nach
    **Art. 17 Abs. 1 Buchst. d DSGVO** (`.ja`) aus; bei unbekannter Art.-10-Ermächtigung bleiben
    alle vier Felder ehrlich `.offen`; mit gesetzlicher Ermächtigung ist die Verarbeitung rechtmäßig
    (`.ja`, kein Löschungsanspruch `.nein`). -/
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
    let offenArt10 : ZuverlaessigkeitDsgvoSachverhalt :=
      { ohneArt10 with gesetzlicheErmaechtigungMitGarantienArt10 := none }
    let mitArt10 : ZuverlaessigkeitDsgvoSachverhalt :=
      { ohneArt10 with gesetzlicheErmaechtigungMitGarantienArt10 := some true }
    (pruefeZuverlaessigkeitCerDsgvo ohneArt10).cerArt14Zulaessig = .nein ∧
    (pruefeZuverlaessigkeitCerDsgvo ohneArt10).dsgvoArt6Und10Zulaessig = .nein ∧
    (pruefeZuverlaessigkeitCerDsgvo ohneArt10).gesamtVerarbeitungRechtmaessig = .nein ∧
    (pruefeZuverlaessigkeitCerDsgvo ohneArt10).loeschungsAnspruchArt17 = .ja ∧
    (pruefeZuverlaessigkeitCerDsgvo offenArt10).cerArt14Zulaessig = .offen ∧
    (pruefeZuverlaessigkeitCerDsgvo offenArt10).gesamtVerarbeitungRechtmaessig = .offen ∧
    (pruefeZuverlaessigkeitCerDsgvo offenArt10).loeschungsAnspruchArt17 = .offen ∧
    (pruefeZuverlaessigkeitCerDsgvo mitArt10).cerArt14Zulaessig = .ja ∧
    (pruefeZuverlaessigkeitCerDsgvo mitArt10).gesamtVerarbeitungRechtmaessig = .ja ∧
    (pruefeZuverlaessigkeitCerDsgvo mitArt10).loeschungsAnspruchArt17 = .nein := by
  decide

/-- **Brücke 5B (CER × Hinweisgeber-RL — objektiv vs. ex-ante, Art. 4 Abs. 4 & Art. 21 Abs. 3)**:
    1. Bei einem ausschließlich physischen CER-Verstoß ohne NIS-2-, DSGVO-, Anhang-I-,
       Art.-2-Abs.-1-b/c-Überschneidung und ohne nationale Ausdehnung nach Art. 2 Abs. 2 ist
       `sachlichErfasstObjektivRL2019_1937 = .nein`, dennoch genießt eine gutgläubige Arbeitnehmerin
       ex-ante **vollen Schutz** (`.ja`) sowie Geheimnis-Haftungsausschluss (`.ja`).
    2. Für die Beschaffungshaftung nach **Art. 21 Abs. 3** entscheidet
       `beschaffungEigenstaendigeStraftatArt21Abs3` (`some false` → `.ja`, `none` → `.offen`,
       `some true` → `.nein`), ohne den Meldungshaftungsausschluss nach Art. 21 Abs. 2/7 zu ändern.
    3. Personen in bloßer **Art.-4-Abs.-4-Rolle** (`.mittler`), juristische Personen und
       `.keineMeldung` erhalten `.nein`; bei NIS-2- oder Art.-2-Abs.-1-b/c-Überschneidung ist der
       objektive Anwendungsbereich eröffnet (`.ja`). -/
theorem bruecke5b_cer_hinweisgeber_objektiv_vs_ex_ante_und_art4_abs4 :
    let basis : MeldeSchutzSachverhaltCer :=
      { ueberschneidungNis2AnhangIJiii := some false
        ueberschneidungDsgvoAnhangIJii := some false
        ueberschneidungSonstigerAnhangIRechtsakt := some false
        ueberschneidungArt2Abs1bUndc := some false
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
        hinreichenderGrundNotwendigkeitArt21 := some true
        beschaffungEigenstaendigeStraftatArt21Abs3 := some false }
    let mitNis2 := { basis with ueberschneidungNis2AnhangIJiii := some true }
    let mitArt2bc := { basis with ueberschneidungArt2Abs1bUndc := some true }
    let beschaffungStraftat := { basis with beschaffungEigenstaendigeStraftatArt21Abs3 := some true }
    let beschaffungOffen := { basis with beschaffungEigenstaendigeStraftatArt21Abs3 := none }
    let alsMittler := { basis with personenKategorieArt4 := .mittler }
    let alsJurPerson := { basis with istNatuerlichePersonArt5Nr7 := false }
    let ohneMeldung :=
      { basis with schutzLageArt6 := { basis.schutzLageArt6 with meldeweg := .keineMeldung } }
    (pruefeMeldeSchutzCerHinweisgeber basis).sachlichErfasstObjektivRL2019_1937 = .nein ∧
    (pruefeMeldeSchutzCerHinweisgeber basis).vollerWhistleblowerSchutzRL2019_1937 = .ja ∧
    (pruefeMeldeSchutzCerHinweisgeber basis).haftungsausschlussGeheimnisArt21Abs7 = .ja ∧
    (pruefeMeldeSchutzCerHinweisgeber basis).haftungsausschlussBeschaffungArt21Abs3 = .ja ∧
    (pruefeMeldeSchutzCerHinweisgeber beschaffungStraftat).haftungsausschlussGeheimnisArt21Abs7 = .ja ∧
    (pruefeMeldeSchutzCerHinweisgeber beschaffungStraftat).haftungsausschlussBeschaffungArt21Abs3 = .nein ∧
    (pruefeMeldeSchutzCerHinweisgeber beschaffungOffen).haftungsausschlussBeschaffungArt21Abs3 = .offen ∧
    (pruefeMeldeSchutzCerHinweisgeber mitNis2).sachlichErfasstObjektivRL2019_1937 = .ja ∧
    (pruefeMeldeSchutzCerHinweisgeber mitArt2bc).sachlichErfasstObjektivRL2019_1937 = .ja ∧
    (pruefeMeldeSchutzCerHinweisgeber alsMittler).vollerWhistleblowerSchutzRL2019_1937 = .nein ∧
    (pruefeMeldeSchutzCerHinweisgeber alsJurPerson).vollerWhistleblowerSchutzRL2019_1937 = .nein ∧
    (pruefeMeldeSchutzCerHinweisgeber ohneMeldung).vollerWhistleblowerSchutzRL2019_1937 = .nein := by
  decide

end EuLawLean.CER
