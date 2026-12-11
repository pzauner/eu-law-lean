import EuLawLean.EUDR.GeltungVerbotUndSorgfaltspflicht
import EuLawLean.EUDR.KontrollenBenchmarkingUndSanktionen
import EuLawLean.Hinweisgeber.GeltungUndAnwendungsbereich
import EuLawLean.ESPR.GeltungOekodesignUndProduktpass
import EuLawLean.PPWR.RecyclingUndStoffe
import EuLawLean.PPWR.WiederverwendungUndPfand
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen
import EuLawLean.Geschaeftsgeheimnisse.BegriffUndSchranken

/-!
# EUDR / Entwaldungsverordnung: Fünf Live-Cross-Act-Brücken und Gesamt-Stichtagschronologie (2020–2030)

Rechtsakte und Fassungen:
* **Verordnung (EU) 2023/1115 (EUDR)**, konsolidierte Fassung vom 18. 9. 2026
  (`02023R1115-20260918`), Erstfassung (`32023R1115`), `VO (EU) 2024/3234` (`32024R3234`),
  `VO (EU) 2025/2650` (`32025R2650`), `DelVO (EU) 2026/2102` (`32026R2102`) und
  `DVO (EU) 2025/1093` (`32025R1093`).
* **Richtlinie (EU) 2019/1937 (Hinweisgeber-RL)**, konsolidierte Fassung vom 30. 12. 2024
  (`02019L1937-20241230`) und Erstfassung (`32019L1937` für ErwG 19).
* **Verordnung (EU) 2024/1781 (ESPR / Ökodesign-VO)**, konsolidierte Fassung vom 28. 6. 2024
  (`02024R1781-20240628`).
* **Verordnung (EU) 2025/40 (PPWR / Verpackungsverordnung)**, Amtsblatt vom 22. 1. 2025
  (`32025R0040`).
* **Richtlinie (EU) 2020/1828 (Verbandsklagen-RL)**, konsolidierte Fassung vom 2. 8. 2026
  (`02020L1828-20260802`).
* **Richtlinie (EU) 2016/943 (Geschäftsgeheimnis-RL)**, Amtsblatt vom 15. 6. 2016
  (`32016L0943`).

Modellierte fünf Live-Cross-Act-Brücken (ohne Tautologien, mit strenger `.ja`/`.nein`/`.offen`-
Monotonie und direkten Funktionsaufrufen in die importierten Pakete):
1. **Brücke 1 — EUDR × Hinweisgeber-RL (`EuLawLean.Hinweisgeber.*`):**
   `Art. 31 Abs. 4 EUDR` vs. `RL (EU) 2019/1937` Anhang Teil I.E.6 Ziff. vi & ErwG 19.
   Die EUDR ist im Anhang der Hinweisgeber-RL (`02019L1937-20241230`) **nicht** direkt gelistet,
   wohl aber ihre durch Art. 37 Abs. 1 EUDR ab `30. 12. 2026` aufgehobene Vorgängerverordnung
   `VO (EU) Nr. 995/2010` (EU-Holzhandelsverordnung) in **Anhang Teil I.E.6 Ziff. vi** — wobei
   **Art. 37 EUDR keine gesetzliche Bezugnahme-Umleitungsnorm enthält**! Drei Lesarten zu ErwG 19
   RL (EU) 2019/1937 (vollständige Ersetzung / nur Holzsektor / strenger Wortlaut ohne
   Umleitungsnorm) im Kontrast zum weiteren persönlichen Anwendungsbereich des Art. 31 Abs. 4 EUDR
   (jeder Dritte ohne beruflichen Kontext, aber ohne den vollen Repressalienschutz des Kapitels VI
   RL 2019/1937).
2. **Brücke 2 — EUDR × ESPR (`EuLawLean.ESPR.*`):**
   Zoll-Schnittstelle **EU CSW-CERTEX** (`Art. 26, 28 EUDR` vs. `Art. 13, 15 ESPR`) und digitale
   Rückverfolgbarkeit für doppelt erfasste Holzerzeugnisse (z. B. Holzmöbel `ex 9403` unter einem
   ESPR-delegierten Rechtsakt). Exakte Gegenüberstellung der Fristen (`1. 12. 2029` EUDR vs.
   `19. 7. 2026` DPP-Register / `6. 8. 2030` ESPR CSW-CERTEX), der Ausfuhr- und
   `VO (EU) 2019/1020`-Asymmetrie (EUDR umfasst Einfuhr *und* Ausfuhr und schließt Kapitel VII
   VO 2019/1020 ausdrücklich aus; ESPR Art. 15 erfasst nur die Überlassung zum freien Verkehr und
   wahrt VO 2019/1020) sowie der kumulativen Zollfreigabe-Prüfung.
3. **Brücke 3 — EUDR × PPWR (`EuLawLean.PPWR.*`):**
   Holz- und Papierverpackungen (`ex 4401`, `ex 4405`, `ex 4415`, `ex 4416`, `ex 48` i. d. F.
   `DelVO (EU) 2026/2102`) im Zusammenspiel mit `VO (EU) 2025/40` (Schwermetalle Art. 5 Abs. 4,
   Recyclingfähigkeit Art. 6 inkl. Ausnahme leichtes Holz Art. 6 Abs. 11 Buchst. g, 40-%-Mehrwegquote
   Art. 29 Abs. 1 inkl. Ausnahme Pappkartons Art. 29 Abs. 4 Buchst. d). Exakter Nachweis der
   Regelungs-Schere zwischen eigenständigen leeren Verpackungen (Doppelpflicht EUDR + PPWR),
   Einwegverpackungen mit Produkt (EUDR-frei, PPWR-pflichtig), Mehrwegverpackungen vor vs. ab
   Erstverwendung (EUDR-Wechsel nach `DelVO (EU) 2026/2102` bei dauernder PPWR-Geltung) und
   Altpapierverpackungen.
4. **Brücke 4 — EUDR × Verbandsklagen-RL (`EuLawLean.Verbandsklagen.*`):**
   Rechtsbehelfe nach `Art. 31–32 EUDR` (verwaltungs- bzw. behördenbezogen) vs. fehlende direkte
   Aufnahme der EUDR in Anhang I der `RL (EU) 2020/1828` (`02020L1828-20260802`), verbunden mit
   der mittelbaren Greenwashing-Brücke über `UGP-RL 2005/29/EG` (Anhang I Nr. `(14)`).
5. **Brücke 5 — EUDR × Geschäftsgeheimnis-RL (`EuLawLean.Geschaeftsgeheimnisse.*`):**
   Geolokalisierungs- und Lieferkettendaten (`Art. 4 Abs. 2 & 7, Art. 5 Abs. 3, Art. 9, Art. 12
   Abs. 3–4, Art. 31, Art. 33 Abs. 5 EUDR`) im Spiegel von `Art. 1 Abs. 2, Art. 2 Nr. 1, Art. 3
   Abs. 2, Art. 4 und Art. 5 Buchst. b RL (EU) 2016/943` — klare Trennung zwischen gesetzlich
   vorgeschriebener Behörden- bzw. Erststufen-Offenlegung (rechtmäßig nach Art. 3 Abs. 2),
   zweckwidriger kommerzieller Verwertung (rechtswidrig nach Art. 4 Abs. 3), geschütztem
   Offenlegungsprofil von Art. 12 Abs. 4 / Art. 33 Abs. 5 und Art.-31-Bedenken als
   Whistleblowing-Schranke nach Art. 5 Buchst. b RL (EU) 2016/943.

Nicht modelliert:
* Nationale Ausdehnungen nach Art. 2 Abs. 2 Hinweisgeber-RL oder ErwG 18 Verbandsklagen-RL
  (werden ehrlich als `Option Bool` / Parameter übergeben).
* Datenschutzrechtliche Detailprüfung (Art. 6 DSGVO) der Kleinbauern-Geolokalisierungsdaten
  gemäß ErwG 84 EUDR und DVO (EU) 2024/3084 i. d. F. DVO (EU) 2026/1565.
-/

namespace EuLawLean.EUDR

open EuLawLean

/-! ## Wörtliche Brücken-Zitate (`02023R1115-20260918`, `02019L1937-20241230`, `32019L1937`, `02024R1781-20240628`) -/

def hinweisgeber_anhang_e6_vi : Zitat := zitat "02019L1937-20241230" "Anhang Teil I.E.6 Ziff. vi"
  "Verordnung (EU) Nr. 995/2010 des Europäischen Parlaments und des Rates vom 20. Oktober 2010 über \
  die Verpflichtungen von Marktteilnehmern, die Holz und Holzerzeugnisse in Verkehr bringen \
  (ABl. L 295 vom 12.11.2010, S. 23);"

def hinweisgeber_erwg19_dynamisch : Zitat := zitat "32019L1937" "ErwG 19"
  "Darüber hinaus ist die Bezugnahme auf die Unionsrechtsakte im Anhang als dynamische Bezugnahme \
  im Sinne des üblichen Systems für Bezugnahmen in Unionsrechtsakten zu verstehen. Demzufolge \
  bezieht sich die Bezugnahme, wenn der Unionsrechtsakt im Anhang geändert wird, auf die geänderte \
  Fassung des Rechtsakts, und wenn der Unionsrechtsakt im Anhang ersetzt wird, bezieht sich die \
  Bezugnahme auf den neuen Rechtsakt."

def espr_art15_csw : Zitat := zitat "02024R1781-20240628" "Art. 15 Abs. 3"
  "Die Kommission verknüpft das Register mit dem Single-Window-System der EU für den Austausch von \
  Bescheinigungen im Zollbereich (EU CSW-CERTEX), wodurch der automatisierte Informationsaustausch \
  mit den nationalen Zollsystemen über die Single-Window-Umgebung der EU für den Zoll gemäß der \
  Verordnung (EU) 2022/2399 ermöglicht wird."

def espr_art15_5_vo2019_1020 : Zitat := zitat "02024R1781-20240628" "Art. 15 Abs. 5"
  "Dieser Artikel lässt die Verordnung (EU) Nr. 952/2013 und Kapitel VII der Verordnung (EU) \
  2019/1020 sowie anderes Unionsrecht unberührt."

def eudr_art12_4 : Zitat := zitat "02023R1115-20260918" "Art. 12 Abs. 4"
  "Unbeschadet der Datenschutzvorschriften der Union enthalten die Berichte nach Absatz 3 die \
  folgenden Informationen über die relevanten Rohstoffe und relevanten Erzeugnisse: a) eine \
  Übersicht der in Artikel 9 Absatz 1 Buchstaben a, b und c genannten Informationen;"

def eudr_art33_5 : Zitat := zitat "02023R1115-20260918" "Art. 33 Abs. 5"
  "Im Einklang mit der Politik des offenen Datenzugangs der Union gewährt die Kommission der \
  breiten Öffentlichkeit Zugang zu den vollständigen anonymisierten Datensätzen des \
  Informationssystems in einem offenen Format, das maschinenlesbar ist und Interoperabilität, \
  Weiterverwendung und Zugänglichkeit gewährleistet."

def eudr_art27_3 : Zitat := zitat "02023R1115-20260918" "Art. 27 Abs. 3"
  "Die Zollbehörden dürfen im Einklang mit Artikel 12 Absatz 1 der Verordnung (EU) Nr. 952/2013 \
  vertrauliche Informationen, die sie im Zuge der Wahrnehmung ihrer Aufgaben erheben oder die \
  ihnen auf vertraulicher Basis übermittelt werden, an die zuständige Behörde des Mitgliedstaats \
  übermitteln, in dem der Marktteilnehmer, nachgelagerte Marktteilnehmer, Händler oder \
  Bevollmächtigte niedergelassen ist."

/-! ## Brücke 1: EUDR Art. 31 Abs. 4 × Hinweisgeber-RL (RL (EU) 2019/1937) -/

/-- Textgeprüfter Befund gegen `02019L1937-20241230`: Die EUDR (`VO (EU) 2023/1115`) ist im Anhang
    der Hinweisgeber-RL **nicht** ausdrücklich aufgeführt (`false`), wohl aber ihre Vorgängerin
    `VO (EU) Nr. 995/2010` in Anhang Teil I.E.6 Ziff. vi (`true`), ohne dass Art. 37 EUDR eine
    gesetzliche Bezugnahme-Umleitungsnorm enthält. -/
def eudrDirektInAnhangHinweisgeberRL : Bool := false
def eutr995InAnhangHinweisgeberRL : Bool := true
def art37EudrHatUmleitungsnorm : Bool := false

/-- Auslegungslesart zur Einbeziehung der EUDR in den sachlichen Anwendungsbereich der
    Hinweisgeber-RL (`RL (EU) 2019/1937` Art. 2 Abs. 1 Buchst. a Ziff. v, Anhang Teil I.E.6
    Ziff. vi `VO (EU) Nr. 995/2010` und ErwG 19) mangels Umleitungsnorm in Art. 37 EUDR. -/
inductive LesartHinweisgeberEudrNachfolge where
  /-- Weite dynamische Lesart (ErwG 19 RL 2019/1937): Da die EUDR die in Anhang Teil I.E.6
      Ziff. vi gelistete VO (EU) Nr. 995/2010 ersetzt, bezieht sich die dynamische Verweisung auf
      die gesamte EUDR (alle 7 Rohstoffe). -/
  | dynamischeErsetzungAlleRohstoffe
  /-- Sektorale dynamische Lesart: Da VO (EU) Nr. 995/2010 ausschließlich Holz und Holzerzeugnisse
      regelte und Art. 37 EUDR keine allgemeine Umleitungsnorm enthält, greift die dynamische
      Nachfolge nur für `.holz`, nicht aber für die 6 neuen Agrarrohstoffe. -/
  | dynamischeErsetzungNurHolzSektor
  /-- Strenge Wortlautlesart: Weder direkte Anhangs-Nennung noch gesetzliche Umleitungsnorm in
      Art. 37 EUDR; Art. 31 Abs. 4 EUDR („Unbeschadet“) enthält keinen eigenen Anwendungsbefehl
      (anders als z. B. Art. 87 KI-VO), sodass RL (EU) 2019/1937 unionsrechtlich nicht unmittelbar
      eröffnet ist (nationale Ausdehnung nach Art. 2 Abs. 2 bleibt möglich). -/
  | strengerWortlautOhneUmleitungsnorm
deriving DecidableEq, Repr

/-- Live-Brücke 1a: Bildet einen EUDR-Verstoß unter der jeweiligen Lesart direkt auf
    `Hinweisgeber.sachlichErfasstArt2` und `Hinweisgeber.anwendbarNachArt3` ab. -/
def hinweisgeberSachlichErfasstFuerEudr (lesart : LesartHinweisgeberEudrNachfolge)
    (rohstoff : RelevanterRohstoff) (nationaleAusdehnungArt2Abs2 : Option Bool)
    (vorrangLage : Hinweisgeber.VorrangUndAusschlussLageArt3 := Hinweisgeber.keineAusschluesseArt3) :
    Ergebnis :=
  let sachbereich : Hinweisgeber.SachbereichArt2 :=
    match lesart with
    | .dynamischeErsetzungAlleRohstoffe => .anhangRechtsakt .umweltschutz
    | .dynamischeErsetzungNurHolzSektor =>
      if rohstoff == .holz then .anhangRechtsakt .umweltschutz else .nichtInArt2Abs1
    | .strengerWortlautOhneUmleitungsnorm => .nichtInArt2Abs1
  ergebnisUnd
    (Hinweisgeber.sachlichErfasstArt2 sachbereich nationaleAusdehnungArt2Abs2)
    (Hinweisgeber.anwendbarNachArt3 vorrangLage)

/-- Live-Brücke 1b: Kombiniertes Schutzprofil bei Meldung eines EUDR-Verstoßes — Kontrast zwischen
    * Art. 31 Abs. 4 EUDR (Identitätsschutz für **jede** natürliche oder juristische Person, die
      begründete Bedenken vorlegt oder Untersuchungen durchführt — auch ohne beruflichen Kontext,
      aber ohne den vollen Katalog gegen Repressalien und Beweislastumkehr des Kapitels VI
      RL 2019/1937) und
    * RL (EU) 2019/1937 (voller Whistleblower-Schutz nur im beruflichen Kontext nach Art. 4 und
      im sachlichen Anwendungsbereich nach Art. 2). -/
structure MeldeSchutzProfilEudr where
  identitaetsschutzArt31Abs4Eudr : Ergebnis
  vollerWhistleblowerSchutzRL2019_1937 : Ergebnis
deriving DecidableEq, Repr

def pruefeMeldeSchutzEudr (lesart : LesartHinweisgeberEudrNachfolge)
    (rohstoff : RelevanterRohstoff) (begruendeteBedenkenOderUntersuchung : Bool)
    (beruflicherKontextArt4 : Option Bool) (hinreichenderGrundArt6 : Option Bool)
    (nationaleAusdehnungArt2Abs2 : Option Bool) : MeldeSchutzProfilEudr where
  identitaetsschutzArt31Abs4Eudr := boolZuErgebnis begruendeteBedenkenOderUntersuchung
  vollerWhistleblowerSchutzRL2019_1937 :=
    ergebnisUnd
      (hinweisgeberSachlichErfasstFuerEudr lesart rohstoff nationaleAusdehnungArt2Abs2)
      (ergebnisUnd (optionBoolZuErgebnis beruflicherKontextArt4)
        (optionBoolZuErgebnis hinreichenderGrundArt6))

/-! ## Brücke 2: EUDR Art. 26, 28 × ESPR Art. 13, 15 (Zoll-Schnittstelle EU CSW-CERTEX) -/

/-- Stichtag für ESPR EU CSW-CERTEX-Verknüpfung (Art. 15 Abs. 3 ESPR: 4 Jahre nach Inkrafttreten
    des DVO (EU) 2026/1778 nach Art. 13 Abs. 5 → `6. August 2030`, vgl. `EuLawLean.ESPR`). -/
def stichtagEsprCswCertex : DatumZahl := 20300806

/-- Live-Brücke 2a: Kumulative Zoll-Überlassungsprüfung für ein doppelt erfasstes Produkt
    (z. B. Holzmöbel `ex 9403`, das sowohl unter Anhang I EUDR als auch unter einen delegierten
    ESPR-Rechtsakt mit Digitalem Produktpass fällt).
    Ruft direkt `zollUeberlassungZulaessigArt26` (EUDR) **und** `ESPR.zollUeberlassungZulaessigArt15`
    auf! Beachte die strukturelle Ausfuhr-Asymmetrie: ESPR Art. 15 prüft nur die Überlassung zum
    zollrechtlich freien Verkehr (`.ueberlassungFreierVerkehr`), nicht die Ausfuhr (`.ausfuhr`)! -/
def doppelteZollFreigabeEudrEspr (verfahren : ZollVerfahrenEUDR) (rolle : AkteursRolle)
    (eudrCswAktiv : Bool) (eudrRefVorgelegt : Bool) (eudrUeberArt28Abs2 : Bool)
    (eudrStatus : ZollStatusArt26) (sonstigeZollFormalitaeten : Option Bool)
    (esprRegisterAktiv : Bool) (esprCswAktiv : Bool) (esprKennungUebermittelt : Bool)
    (esprKennungUndWarencodePassen : Option Bool) : Ergebnis :=
  let eudrErg :=
    zollUeberlassungZulaessigArt26 verfahren rolle eudrCswAktiv eudrRefVorgelegt
      eudrUeberArt28Abs2 eudrStatus sonstigeZollFormalitaeten
  match verfahren with
  | .ausfuhr =>
    -- ESPR Art. 15 regelt ausschließlich die Überlassung zum freien Verkehr, nicht die Ausfuhr.
    eudrErg
  | .ueberlassungFreierVerkehr =>
    let esprErg :=
      ESPR.zollUeberlassungZulaessigArt15 esprRegisterAktiv esprCswAktiv
        esprKennungUebermittelt esprKennungUndWarencodePassen
    ergebnisUnd eudrErg esprErg

/-- Live-Brücke 2b: Kumulative Rückverfolgbarkeits-Grundkonformität (EUDR Art. 9 Geolokalisierung
    UND ESPR Art. 9–11 Digitaler Produktpass) für ein doppelt reguliertes Holzprodukt. -/
def doppelteRueckverfolgbarkeitEudrEspr (geo : GeolokalisierungLage)
    (dpp : ESPR.DppKonformitaetsLage) : Ergebnis :=
  ergebnisUnd (geolokalisierungKonform geo) (ESPR.dppGrundkonform dpp)

/-! ## Brücke 3: EUDR Anhang I (i. d. F. `DelVO (EU) 2026/2102`) × PPWR (`VO (EU) 2025/40`) -/

/-- Konkrete Verpackungs-Fallkonstellation aus Holz oder Papier/Pappe (`ex 4415`, `ex 4416`,
    `ex 48`) an der Schnittstelle zwischen EUDR Anhang I und PPWR. -/
structure HolzPapierVerpackungLage where
  /-- Handelt es sich um eine reguläre Holz- bzw. Papierverpackung (`.regulaerImAnhangI`)? -/
  anhangI : AnhangIStatus
  /-- Besteht die Verpackung ausschließlich aus Wiedergewinnungsprodukten/Altpapier? -/
  altpapierOderLebenszyklusAbfall : Bool
  /-- Verwendungsmodus nach Anhang I i. d. F. `DelVO (EU) 2026/2102` (eigenständige leere
      Verpackung vs. Einweg mit Produkt vs. Mehrweg ab Erstverwendung mit Produkt). -/
  verpackung : VerpackungsVerwendung
  erzeugungsDatum : DatumZahl
  stichtag : DatumZahl
  /-- PPWR Art. 5 Abs. 4: Schwermetall-Gesamtkonzentration in mg/kg (`≤ 100`). -/
  schwermetallMgProKg : Nat
  /-- PPWR Art. 6 Abs. 3 & Abs. 11: DfR-Recyclinganteil in ganzen Prozent & etwaige Ausnahme
      (z. B. `.verkaufsverpackungBuchstG` für Verkaufsverpackungen aus leichtem Holz). -/
  dfrProzent : Nat
  ppwrArt6Ausnahme : PPWR.Art6Ausnahme
  /-- PPWR Art. 29 Abs. 1 & Abs. 4: Jahresmasse in kg, Kleinstunternehmen-Status & Ausnahme
      (z. B. `.kistePappeOderKarton` für Pappkartons). -/
  ppwrJahresMasseKg : Nat
  ppwrKleinstunternehmen : Bool
  ppwrArt29Ausnahme : PPWR.Art29Abs4Ausnahme
deriving DecidableEq, Repr

/-- Kombiniertes Ergebnis der EUDR- und PPWR-Prüfung für eine Holz- bzw. Papierverpackung. -/
structure VerpackungDoppelPruefung where
  eudrErfasst : Ergebnis
  ppwrSchwermetallKonform : Ergebnis
  ppwrRecyclingZulaessig : Ergebnis
  ppwrTransportMehrwegPflicht : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke 3: Prüft für eine Holz- bzw. Papierverpackung gleichzeitig die EUDR-Anwendbarkeit
    (`erzeugnisImAnwendungsbereich` nach `DelVO (EU) 2026/2102`) und die zentralen PPWR-Pflichten
    (`PPWR.schwermetallKonform`, `PPWR.recyclingfaehigZulaessig` und
    `PPWR.wiederverwendungsPflichtTransport`). -/
def pruefeHolzPapierVerpackungEudrPpwr (v : HolzPapierVerpackungLage) :
    VerpackungDoppelPruefung where
  eudrErfasst :=
    erzeugnisImAnwendungsbereich
      { rohstoff := .holz, anhangI := v.anhangI,
        enthaeltOderVerwendetRohstoff := true, artOderMaterialAusgenommenAnm1Bis4 := false,
        musterOderPruefungAnm5 := false,
        ausschliesslichLebenszyklusAbfall := v.altpapierOderLebenszyklusAbfall,
        nebenproduktAusNichtAbfall := false, sonstigePositionsAusnahme := false,
        verpackung := v.verpackung, erzeugungsDatum := v.erzeugungsDatum,
        handelsDatum := v.stichtag, altHolzNachVO995_2010 := false }
  ppwrSchwermetallKonform := PPWR.schwermetallKonform v.stichtag v.schwermetallMgProKg false
  ppwrRecyclingZulaessig :=
    PPWR.recyclingfaehigZulaessig v.stichtag v.dfrProzent v.ppwrArt6Ausnahme none
      (some 20300101) (some 20350101) (some true)
  ppwrTransportMehrwegPflicht :=
    PPWR.wiederverwendungsPflichtTransport v.stichtag v.ppwrJahresMasseKg
      v.ppwrKleinstunternehmen v.ppwrArt29Ausnahme

/-! ## Brücke 4: EUDR Art. 31–32 × Verbandsklagen-RL (RL (EU) 2020/1828) -/

/-- Textgeprüfter Befund gegen `02020L1828-20260802`: Die EUDR (`VO (EU) 2023/1115`) ist **nicht**
    in Anhang I der Verbandsklagen-RL aufgeführt (`false`). -/
def eudrInAnhangIVerbandsklagen : Bool := false

/-- Kombiniertes Rechtsschutz-Profil bei einem EUDR-Verstoß mit oder ohne begleitende irreführende
    „entwaldungsfrei“-Werbung (Greenwashing nach UGP-RL 2005/29/EG, Anhang I Nr. `(14)`). -/
structure RechtsschutzProfilEudrVerbandsklagen where
  /-- Behördenbezogener Zugang zu Verwaltungs- oder Gerichtsverfahren nach Art. 32 EUDR. -/
  eudrZugangZurJustizArt32 : Ergebnis
  /-- Unmittelbare unionsrechtliche Verbandsklage wegen EUDR-Verstoß nach Art. 2 Abs. 1 RL
      (EU) 2020/1828 (stets `.nein`, da EUDR nicht in Anhang I!). -/
  direkteVerbandsklageWegenEudr : Ergebnis
  /-- Mittelbare unionsrechtliche Verbandsklage über UGP-RL (Anhang I Nr. `(14)`), sofern zugleich
      eine irreführende „entwaldungsfrei“-Werbeaussage gegenüber Verbrauchern vorliegt. -/
  mittelbareVerbandsklageUeberUGP : Ergebnis
deriving DecidableEq, Repr

/-- Live-Brücke 4: Vergleicht den behördenbezogenen EUDR-Rechtsschutz (`zugangZurJustizArt32`)
    direkt mit `Verbandsklagen.anwendungsbereichEroeffnetArt2` und
    `Verbandsklagen.vonAnhangIErfasst` (für UGP Nr. `(14)`). -/
def pruefeRechtsschutzEudrVerbandsklagen (stichtag : DatumZahl)
    (ausreichendesInteresseArt32 : Option Bool) (vorverfahrenErforderlich : Option Bool)
    (vorverfahrenAusgeschoepft : Bool) (verstossDurchUnternehmer : Option Bool)
    (kollektivinteressenVerbraucher : Option Bool) (irrefuehrendeUmweltaussageUGP : Bool) :
    RechtsschutzProfilEudrVerbandsklagen where
  eudrZugangZurJustizArt32 :=
    zugangZurJustizArt32 ausreichendesInteresseArt32 vorverfahrenErforderlich
      vorverfahrenAusgeschoepft
  direkteVerbandsklageWegenEudr :=
    Verbandsklagen.anwendungsbereichEroeffnetArt2
      { verstossDurchUnternehmer := verstossDurchUnternehmer,
        normInAnhangI := eudrInAnhangIVerbandsklagen,
        kollektivinteressenVerbraucherBetroffenOderBedroht := kollektivinteressenVerbraucher,
        zeitstatus := .fortdauernd,
        nationaleAusdehnungErwG18 := false }
  mittelbareVerbandsklageUeberUGP :=
    if !irrefuehrendeUmweltaussageUGP then .nein
    else
      Verbandsklagen.anwendungsbereichEroeffnetArt2
        { verstossDurchUnternehmer := verstossDurchUnternehmer,
          normInAnhangI := Verbandsklagen.vonAnhangIErfasst stichtag .ugp_2005_29,
          kollektivinteressenVerbraucherBetroffenOderBedroht := kollektivinteressenVerbraucher,
          zeitstatus := .fortdauernd,
          nationaleAusdehnungErwG18 := false }

/-! ## Brücke 5: EUDR Geolokalisierung/Lieferkette × Geschäftsgeheimnis-RL (RL (EU) 2016/943) -/

/-- Konkreter Datenfluss von Geolokalisierungs- oder Lieferkettendaten im Rahmen der EUDR. -/
inductive EudrDatenflussArt where
  /-- Art. 4 Abs. 2, Art. 9 Abs. 1–2, Art. 27 Abs. 3, Art. 33: Gesetzlich vorgeschriebene
      Übermittlung an zuständige Behörden, Zollbehörden oder Informationssystem. -/
  | behoerdenVorlageArt4Und9
  /-- Art. 4 Abs. 7 & Art. 5 Abs. 3 Buchst. a (i. d. F. `VO (EU) 2025/2650`): Gesetzlich
      vorgeschriebene Mitteilung der Referenz- bzw. Identifikationsnummer vom Marktteilnehmer an den
      ersten nachgelagerten Akteur/Händler. -/
  | referenzWeitergabeErsteStufeArt4Abs7
  /-- Art. 5 Abs. 3 Buchst. a (nach `VO (EU) 2025/2650`): Weitergabe vertraulicher
      Vorlieferanten- bzw. Geolokalisierungsdaten über den gesetzlichen Mindestumfang hinaus (z. B.
      zweckwidrige kommerzielle Auswertung durch nachgelagerten Abnehmer entgegen NDA). -/
  | zweckwidrigeKommerzielleNutzungLieferkette
  /-- Art. 31 EUDR: Übermittlung vertraulicher Lieferkettendaten im Rahmen begründeter Bedenken
      an zuständige Behörden zur Aufdeckung eines EUDR-Verstoßes. -/
  | meldungBegruendeteBedenkenArt31
deriving DecidableEq, Repr

/-- Live-Brücke 5a: Prüft anhand von `Geschaeftsgeheimnisse.nutzungOderOffenlegungRechtswidrigArt4Abs3`
    und `Geschaeftsgeheimnisse.schutzanspruchDemGrundeNach`, ob ein Geschäftsgeheimnis-Inhaber
    gegen den jeweiligen EUDR-Datenfluss einen Abhilfeanspruch nach RL (EU) 2016/943 hat.
    * Bei `behoerdenVorlageArt4Und9` und `referenzWeitergabeErsteStufeArt4Abs7` ist die
      Offenlegung unmittelbar durch Unionsrecht vorgeschrieben (`gesetzlichErlaubtArt3Abs2 := some true`
      → Art. 3 Abs. 2 RL 2016/943 rechtmäßig → kein Abhilfeanspruch: `.nein`).
    * Bei `zweckwidrigeKommerzielleNutzungLieferkette` fehlt eine unionsrechtliche Erlaubnis
      (`gesetzlichErlaubtArt3Abs2 := some false`), sodass eine NDA-Verletzung einen
      Geschäftsgeheimnis-Schutzanspruch auslösen kann!
    * Bei `meldungBegruendeteBedenkenArt31` greift die zwingende Ausnahme des Art. 5 Buchst. b
      RL (EU) 2016/943 (Aufdeckung einer illegalen Tätigkeit in Schutzabsicht für das allgemeine
      öffentliche Interesse → Antragsablehnung, kein Anspruch: `.nein`, sofern beide Voraussetzungen
      geklärt sind). -/
def geschaeftsgeheimnisAnspruchGegenEudrDatenfluss
    (geheimnis : Geschaeftsgeheimnisse.GeschaeftsgeheimnisKriterien)
    (fluss : EudrDatenflussArt)
    (verstossGegenNdaOderNutzungsbeschraenkung : Option Bool)
    (rechtswidrigerEudrVerstoss : Option Bool)
    (absichtOeffentlichesInteresse : Option Bool) : Ergebnis :=
  match fluss with
  | .behoerdenVorlageArt4Und9 | .referenzWeitergabeErsteStufeArt4Abs7 =>
    let rechtswidrig :=
      Geschaeftsgeheimnisse.nutzungOderOffenlegungRechtswidrigArt4Abs3
        { zustimmungInhaber := false,
          gesetzlichErlaubtArt3Abs2 := some true,
          rechtswidrigErworben := .nein,
          verstossGeheimhaltungspflicht := verstossGegenNdaOderNutzungsbeschraenkung,
          verstossNutzungsbeschraenkung := verstossGegenNdaOderNutzungsbeschraenkung }
    Geschaeftsgeheimnisse.schutzanspruchDemGrundeNach geheimnis rechtswidrig
      { meinungsUndMedienfreiheit := some false,
        whistleblowingFehlverhaltenOderIllegal := some false,
        whistleblowingAbsichtOeffentlichesInteresse := some false,
        arbeitnehmerAnVertreterRechtmaessig := some false,
        arbeitnehmerOffenlegungErforderlich := some false,
        anerkanntesLegitimesInteresse := some false }
  | .zweckwidrigeKommerzielleNutzungLieferkette =>
    let rechtswidrig :=
      Geschaeftsgeheimnisse.nutzungOderOffenlegungRechtswidrigArt4Abs3
        { zustimmungInhaber := false,
          gesetzlichErlaubtArt3Abs2 := some false,
          rechtswidrigErworben := .nein,
          verstossGeheimhaltungspflicht := verstossGegenNdaOderNutzungsbeschraenkung,
          verstossNutzungsbeschraenkung := verstossGegenNdaOderNutzungsbeschraenkung }
    Geschaeftsgeheimnisse.schutzanspruchDemGrundeNach geheimnis rechtswidrig
      { meinungsUndMedienfreiheit := some false,
        whistleblowingFehlverhaltenOderIllegal := some false,
        whistleblowingAbsichtOeffentlichesInteresse := some false,
        arbeitnehmerAnVertreterRechtmaessig := some false,
        arbeitnehmerOffenlegungErforderlich := some false,
        anerkanntesLegitimesInteresse := some false }
  | .meldungBegruendeteBedenkenArt31 =>
    let rechtswidrig :=
      Geschaeftsgeheimnisse.nutzungOderOffenlegungRechtswidrigArt4Abs3
        { zustimmungInhaber := false,
          gesetzlichErlaubtArt3Abs2 := some false,
          rechtswidrigErworben := .nein,
          verstossGeheimhaltungspflicht := verstossGegenNdaOderNutzungsbeschraenkung,
          verstossNutzungsbeschraenkung := some false }
    Geschaeftsgeheimnisse.schutzanspruchDemGrundeNach geheimnis rechtswidrig
      { meinungsUndMedienfreiheit := some false,
        whistleblowingFehlverhaltenOderIllegal := rechtswidrigerEudrVerstoss,
        whistleblowingAbsichtOeffentlichesInteresse := absichtOeffentlichesInteresse,
        arbeitnehmerAnVertreterRechtmaessig := some false,
        arbeitnehmerOffenlegungErforderlich := some false,
        anerkanntesLegitimesInteresse := some false }

/-- Live-Brücke 5b: Verlangt die öffentliche Berichtspflicht nach Art. 12 Abs. 4 EUDR oder der
    Open-Data-Zugang nach Art. 33 Abs. 5 EUDR die Veröffentlichung von Grundstücks-Geolokalisierungen
    (Art. 9 Abs. 1 Buchst. d) oder Lieferantennamen (Art. 9 Abs. 1 Buchst. e–f)?
    Nein (`false`): Art. 12 Abs. 4 Buchst. a beschränkt sich auf eine Übersicht der Buchst. a–c,
    und Art. 33 Abs. 5 gewährt ausschließlich Zugang zu *anonymisierten* Datensätzen. -/
def oeffentlicheEudrBerichteLegenGeolokalisierungOderLieferantenOffen : Bool := false

/-! ## Beweise über alle fünf Live-Cross-Act-Brücken und die Gesamt-Stichtagschronologie -/

/-- **Brücke 1 (EUDR × Hinweisgeber-RL):** Für einen Kaffee-Verstoß divergieren alle drei
    Lesarten scharf (`.ja` unter weitem ErwG 19 vs. `.offen` unter sektoraler Holz-Lesart und
    strengem Wortlaut ohne nationale Ausdehnung), während ein NGO-Dritter ohne beruflichen Kontext
    über Art. 31 Abs. 4 EUDR Identitätsschutz erhält (`.ja`), nicht aber vollen RL-2019/1937-Schutz
    (`.nein`). -/
theorem bruecke1_hinweisgeber_lesarten_und_ngo_kontrast :
    hinweisgeberSachlichErfasstFuerEudr .dynamischeErsetzungAlleRohstoffe .kaffee none = .ja ∧
    hinweisgeberSachlichErfasstFuerEudr .dynamischeErsetzungNurHolzSektor .holz none = .ja ∧
    hinweisgeberSachlichErfasstFuerEudr .dynamischeErsetzungNurHolzSektor .kaffee none = .offen ∧
    hinweisgeberSachlichErfasstFuerEudr .strengerWortlautOhneUmleitungsnorm .holz none = .offen ∧
    (pruefeMeldeSchutzEudr .dynamischeErsetzungAlleRohstoffe .holz true (some false) (some true)
      none) =
      { identitaetsschutzArt31Abs4Eudr := .ja, vollerWhistleblowerSchutzRL2019_1937 := .nein } :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- **Brücke 2 (EUDR × ESPR CSW-CERTEX):**
    1. Bei Einfuhr eines doppelt regulierten Holzmöbels (`ex 9403`) mit aktiven Schnittstellen
       sperrt eine fehlende ESPR-Registrierungskennung die Freigabe selbst bei einwandfreier
       EUDR-Sorgfaltserklärung (`.nein`); erst wenn beide stimmen, gilt `.ja`.
    2. Bei **Ausfuhr** gilt ESPR Art. 15 nicht, sodass ein nachgelagerter Marktteilnehmer nach
       EUDR Art. 26 Abs. 4 Satz 3 ohne Referenznummer ausführen darf (`.ja`), selbst wenn keine
       ESPR-Kennung übermittelt wurde.
    3. Beide Rechtsakte schließen die Konformitätsfiktion der Zollfreigabe übereinstimmend aus. -/
theorem bruecke2_espr_csw_certex_doppelpruefung_und_asymmetrie :
    doppelteZollFreigabeEudrEspr .ueberlassungFreierVerkehr .marktteilnehmer true true false
      .keinKontrollbedarf (some true) true true false (some true) = .nein ∧
    doppelteZollFreigabeEudrEspr .ueberlassungFreierVerkehr .marktteilnehmer true true false
      .keinKontrollbedarf (some true) true true true (some true) = .ja ∧
    doppelteZollFreigabeEudrEspr .ausfuhr .nachgelagerterMarktteilnehmer true false false
      .keinKontrollbedarf (some true) true true false none = .ja ∧
    zollFreigabeIstKonformitaetsnachweisEUDR = ESPR.registerOderZollFreigabeIstKonformitaetsnachweis :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- **Brücke 3 (EUDR × PPWR nach `DelVO (EU) 2026/2102`):**
    1. Eine neue leere Holzpalette (`ex 4415`) als eigenständiges Erzeugnis am `1. 1. 2030` fällt
       in **EUDR** (`.ja`) **und** unter die 40-%-Transport-Mehrwegpflicht der **PPWR** (`.ja`).
    2. Dieselbe wiederverwendbare Holzpalette *ab* erstmaliger Verwendung zum Tragen eines anderen
       Produkts (Rücklauf/Wiederausfuhr) ist von der **EUDR** befreit (`.nein`), bleibt aber der
       **PPWR** (Schwermetalle, Recyclingfähigkeit, Mehrwegpflicht) unterworfen.
    3. Ein Einweg-Pappkarton mit Produkt aus Altpapier ist sowohl von der **EUDR** (`.nein`) als
       auch von der PPWR-Transport-Mehrwegquote nach Art. 29 Abs. 4 Buchst. d (`.nein`) ausgenommen,
       unterliegt aber dem PPWR-Schwermetallgrenzwert Art. 5 Abs. 4 (`.ja` bei ≤ 100 mg/kg). -/
theorem bruecke3_ppwr_verpackungs_schere :
    (pruefeHolzPapierVerpackungEudrPpwr
      { anhangI := .regulaerImAnhangI, altpapierOderLebenszyklusAbfall := false,
        verpackung := .eigenstaendigesErzeugnis, erzeugungsDatum := 20290601,
        stichtag := 20300101, schwermetallMgProKg := 80, dfrProzent := 85,
        ppwrArt6Ausnahme := .keine, ppwrJahresMasseKg := 5000, ppwrKleinstunternehmen := false,
        ppwrArt29Ausnahme := .keine }) =
      { eudrErfasst := .ja, ppwrSchwermetallKonform := .ja,
        ppwrRecyclingZulaessig := .ja, ppwrTransportMehrwegPflicht := .ja } ∧
    (pruefeHolzPapierVerpackungEudrPpwr
      { anhangI := .regulaerImAnhangI, altpapierOderLebenszyklusAbfall := false,
        verpackung := .mehrwegAbErstverwendungMitProdukt, erzeugungsDatum := 20290601,
        stichtag := 20300101, schwermetallMgProKg := 80, dfrProzent := 85,
        ppwrArt6Ausnahme := .keine, ppwrJahresMasseKg := 5000, ppwrKleinstunternehmen := false,
        ppwrArt29Ausnahme := .keine }) =
      { eudrErfasst := .nein, ppwrSchwermetallKonform := .ja,
        ppwrRecyclingZulaessig := .ja, ppwrTransportMehrwegPflicht := .ja } ∧
    (pruefeHolzPapierVerpackungEudrPpwr
      { anhangI := .regulaerImAnhangI, altpapierOderLebenszyklusAbfall := true,
        verpackung := .einwegMitAnderemErzeugnis, erzeugungsDatum := 20290601,
        stichtag := 20300101, schwermetallMgProKg := 80, dfrProzent := 85,
        ppwrArt6Ausnahme := .keine, ppwrJahresMasseKg := 5000, ppwrKleinstunternehmen := false,
        ppwrArt29Ausnahme := .kistePappeOderKarton }) =
      { eudrErfasst := .nein, ppwrSchwermetallKonform := .ja,
        ppwrRecyclingZulaessig := .ja, ppwrTransportMehrwegPflicht := .nein } :=
  ⟨rfl, rfl, rfl⟩

/-- **Brücke 4 (EUDR × Verbandsklagen-RL):** Unmittelbare Verbandsklagen wegen EUDR-Verstößen
    sind unionsrechtlich ausgeschlossen (`.nein`), während Art. 32 EUDR bei ausreichendem nationalen
    Interesse behördenbezogenen Rechtsschutz eröffnet (`.ja`) und bei zusätzlicher irreführender
    „entwaldungsfrei“-Werbung die mittelbare Verbandsklage über UGP-RL Nr. `(14)` greift (`.ja`). -/
theorem bruecke4_verbandsklagen_ausschluss_und_ugp_umweg :
    pruefeRechtsschutzEudrVerbandsklagen 20270101 (some true) (some false) false
      (some true) (some true) false =
      { eudrZugangZurJustizArt32 := .ja,
        direkteVerbandsklageWegenEudr := .nein,
        mittelbareVerbandsklageUeberUGP := .nein } ∧
    pruefeRechtsschutzEudrVerbandsklagen 20270101 (some true) (some false) false
      (some true) (some true) true =
      { eudrZugangZurJustizArt32 := .ja,
        direkteVerbandsklageWegenEudr := .nein,
        mittelbareVerbandsklageUeberUGP := .ja } :=
  ⟨rfl, rfl⟩

/-- **Brücke 5 (EUDR × Geschäftsgeheimnis-RL):**
    Bei erfüllten Geschäftsgeheimnis-Kriterien (Art. 2 Nr. 1 RL 2016/943):
    1. Behördenvorlage (Art. 4/9) und Erststufen-Referenzweitergabe (Art. 4 Abs. 7) sind nach
       Art. 3 Abs. 2 RL 2016/943 rechtmäßig → kein Abhilfeanspruch (`.nein`).
    2. Zweckwidrige kommerzielle Auswertung entgegen NDA löst den Schutzanspruch aus (`.ja`).
    3. Begründete Bedenken nach Art. 31 EUDR zur Aufdeckung eines EUDR-Verstoßes im öffentlichen
       Interesse werden durch Art. 5 Buchst. b RL 2016/943 gesperrt → kein Anspruch (`.nein`),
       bleiben bei ungeklärter Schutzabsicht (`none`) jedoch ehrlich `.offen`. -/
theorem bruecke5_geschaeftsgeheimnisse_vier_faelle :
    let g : Geschaeftsgeheimnisse.GeschaeftsgeheimnisKriterien :=
      { geheim := some true, kommerziellerWertWeilGeheim := some true,
        angemesseneGeheimhaltungsmassnahmen := some true, rechtmaessigeKontrolle := some true,
        nurBelanglosOderNormaleBerufserfahrung := some false }
    geschaeftsgeheimnisAnspruchGegenEudrDatenfluss g .behoerdenVorlageArt4Und9 (some true) none none = .nein ∧
    geschaeftsgeheimnisAnspruchGegenEudrDatenfluss g .referenzWeitergabeErsteStufeArt4Abs7 (some true) none none = .nein ∧
    geschaeftsgeheimnisAnspruchGegenEudrDatenfluss g .zweckwidrigeKommerzielleNutzungLieferkette (some true) none none = .ja ∧
    geschaeftsgeheimnisAnspruchGegenEudrDatenfluss g .meldungBegruendeteBedenkenArt31 (some true) (some true) (some true) = .nein ∧
    geschaeftsgeheimnisAnspruchGegenEudrDatenfluss g .meldungBegruendeteBedenkenArt31 (some true) (some true) none = .offen :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- **Gesamt-Stichtagschronologie (2020–2030)** über EUDR, DVO (EU) 2025/1093, DelVO (EU) 2026/2102,
    PPWR und ESPR in streng aufsteigender Folge. -/
theorem gesamt_stichtagschronologie_2020_bis_2030 :
    stichtagEntwaldung < stichtagInkrafttreten ∧
    stichtagInkrafttreten < stichtagDvo2025_1093Inkrafttreten ∧
    stichtagDvo2025_1093Inkrafttreten < stichtagBenchmarkingListeFrist ∧
    stichtagBenchmarkingListeFrist < ESPR.stichtagDppRegister ∧
    ESPR.stichtagDppRegister < stichtagInkrafttreten2026_2102 ∧
    stichtagInkrafttreten2026_2102 < stichtagGeltungAllgemein ∧
    stichtagGeltungAllgemein < stichtagGeltungKlein ∧
    stichtagGeltungKlein < stichtagAnhangINeu2026 ∧
    stichtagAnhangINeu2026 < stichtagCswCertexAktuell ∧
    stichtagCswCertexAktuell < stichtagUebergangAltholz ∧
    stichtagUebergangAltholz < stichtagEsprCswCertex := by
  decide

end EuLawLean.EUDR
