import EuLawLean.CPC.KoordinationUndAlarme
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen
import EuLawLean.Verbandsklagen.FinanzierungVerjaehrungVergleich
import EuLawLean.GPSR.RueckrufUndRechtsbehelfe
import EuLawLean.ePrivacy.DirektwerbungUndDurchsetzung
import EuLawLean.Geoblocking.ZahlungUndPassivverkauf
import EuLawLean.UGP.RechtsbehelfeUndSanktionen
import EuLawLean.Verbraucherkredit.WiderrufUndRueckzahlung

/-!
# CPC-Verordnung: Zeitparametrisierter Anhang (Auswahl) und Cross-Act-Durchsetzungsbrücken (Anhang VO (EU) 2017/2394)

Fassung: Konsolidierte Fassung vom 12. 9. 2026 (`02017R2394-20260912`) des Anhangs der Verordnung
(EU) 2017/2394 (CPC-VO) mit allen Änderungsrechtsakten (M1 Geoblocking-VO (EU) 2018/302, M2 DIRL
(EU) 2019/770, M3 WKRL (EU) 2019/771, M4 Data Act VO (EU) 2023/2854, M5 Recht-auf-Reparatur-RL (EU)
2024/1799 samt Berichtigung C1 ABl. L 90848 vom 7. 10. 2026 und M6 ODR-Aufhebungs-VO (EU)
2024/3228 [`32024R3228`]); Erstfassung `32017R2394` für die gestrichene Nr. 22 (ODR-VO: nur Art. 14);
Cross-Act-Brücken gegen `Verbandsklagen` (`02020L1828-20260802`), `GPSR` (`02023R0988-20260529`),
`ePrivacy` (`02002L0058-20091219`), `Geoblocking` (`32018R0302`), `UGP` (`02005L0029-20260927`),
`Verbraucherkredit` (`02023L2225-20231030`), `DigitaleInhalte` (`02019L0770-20190522`) und
`Warenkauf` (`02019L0771-20260731`).

Quellen- und Geltungshinweise (streng anhand `02017R2394-20260912` und `32024R3228`):
* **Aufgehobene Vorgängerakte im Anhang mit gesetzlicher Umleitungsnorm:**
  - **Nr. 7 (RL 2002/65/EG, Finanzdienstleistungs-Fernabsatz):** aufgehoben zum **19. 6. 2026**
    (`20260619`) durch RL (EU) 2023/2673 mit Umleitung auf die VRRL 2011/83/EU;
  - **Nr. 13 (VO (EG) Nr. 1371/2007, Bahnfahrgastrechte):** aufgehoben zum **7. 6. 2023**
    (`20230607`) mit Umleitung auf VO (EU) 2021/782 nach Art. 40 UAbs. 2 VO (EU) 2021/782;
  - **Nr. 14 (RL 2008/48/EG, Verbraucherkredit):** aufgehoben zum **20. 11. 2026** (`20261120`) mit
    Umleitung auf CCD2 RL (EU) 2023/2225 nach Art. 47 UAbs. 4 RL (EU) 2023/2225.
* **Vorzeitige Streichung von Nr. 22 (ODR-VO (EU) Nr. 524/2013: nur Art. 14) vs. Verbandsklagen
  Anhang I Nr. `(44)`:** Art. 3 i. V. m. Art. 5 VO (EU) 2024/3228 (`32024R3228`) strich Nr. 22 im
  CPC-Anhang bereits zum Inkrafttreten am **19. 1. 2025** (`20250119`) — sechs Monate **vor** der
  materiellen Aufhebung der ODR-VO am **20. 7. 2025** (`20250720`, Art. 1 VO (EU) 2024/3228). In
  Anhang I Nr. `(44)` der Verbandsklagen-RL (EU) 2020/1828 bleibt die ODR-VO hingegen noch bis
  **19. 9. 2028** (`20280919`, Streichung erst ab `20280920` durch RL (EU) 2025/2647) gelistet!
* **Nummernkollision Nr. 29 (Data Act vs. Recht auf Reparatur) und Berichtigung C1 L 90848/2026:**
  Sowohl Art. 47 Data Act (`32023R2854`) als auch Art. 18 der Recht-auf-Reparatur-RL (`32024L1799`)
  fügten im CPC-Anhang jeweils eine **„Nr. 29.“** an. Die Berichtigung ABl. L 90848 vom 7. 10. 2026
  (`▼C1`) bereinigte die Kollision im konsolidierten Auszug `02017R2394-20260912` zu **Nr. 29**
  (Data Act) und **Nr. 30** (Recht auf Reparatur).
* **Systemvergleich der Durchsetzungsarchitekturen (CPC-Anhang vs. Verbandsklagen Anhang I) und
  ePrivacy-Teilbereichs-Divergenz:**
  Moderne Digital-, Produkt- und Zahlungsverkehrsakte — **DSA, DMA, AI Act, DSGVO, GPSR, PSD2,
  SEPA** (und ab `20271211` **CRA**) — unterliegen zwar kollektiven Verbandsklagen nach Anhang I
  RL (EU) 2020/1828, sind aber bewusst **nicht** im CPC-Anhang gelistet, da sie über eigene
  spezialgesetzliche Aufsichts- und Kooperationsregime verfügen (die Produkthaftungs-RL 2024/2853
  regelt reine Zivilhaftung); dies stellt einen neutralen Systemvergleich und keinen Befund dar.
  Demgegenüber begründet bei gemeinsam gelisteten Akten insbesondere die **ePrivacy-RL (RL
  2002/58/EG)** eine materielle Teilbereichs-Divergenz: CPC-Anhang Nr. 6 erfasst ausschließlich
  **Art. 13** (Direktwerbung), während Verbandsklagen Anhang I Nr. `(10)` **Art. 4–8 und Art. 13**
  erfasst — Endgerätezugriffe / Cookies nach Art. 5 Abs. 3 fallen damit aus der CPC-Zusammenarbeit
  heraus (vgl. außerdem **Geoblocking**: CPC Nr. 27 nur B2C-Verbraucher; **E-Commerce**: CPC Nr. 4
  voll, RAD Nr. `(6)` nur Art. 5–7, 10–11).

Modelliert:
* Zeitparametrisierte Zuordnung einer Auswahl der in `eu-law-lean` formalisierten EU-Rechtsakte
  sowie der im CPC-Anhang unmittelbar mit Umleitung oder Ausnahmen geführten Schlüsselakte
  (`CpcReferenzAkt`, `cpcAnhangStatus stichtag`).
* **Cross-Act-Brücke 1 (CPC-Anhang ↔ Verbandsklagen Anhang I):** Neutraler Systemvergleich
  (DSA/DMA/AI Act/DSGVO/PLD/GPSR/PSD2/SEPA/CRA), ODR-Stichtagslücke `20250119`–`20280919`,
  ePrivacy-Endgerätezugriffslücke (wiederverwendet aus `EuLawLean.ePrivacy`), Unterscheidung von
  Art. 2 Abs. 10 und Art. 19 Abs. 2 für Nr. 23 und Nr. 24 sowie Stichtagskanten (Bahn, Data Act,
  Finanzfernabsatz, R2R, CCD2, GPSR).
* **Cross-Act-Brücke 2 (CPC-Anhang Nr. 27 ↔ Geoblocking Art. 3–5 & 10 Abs. 2):** Formale
  B2C-vs.-B2B-Endnutzer-Asymmetrie über `EuLawLean.Geoblocking.durchsetzungVerfuegbar`.
* **Cross-Act-Brücke 3 (CPC Art. 9 Abs. 4 Buchst. h, Abs. 5 & Art. 21 ↔ UGP Art. 13 Abs. 3–4
  [Omnibus] ↔ CCD2 Art. 44 Abs. 2 ↔ DIRL Art. 21 / WKRL Art. 19):** Formale Vier-Kategorien-
  Systematik der Art.-21-CPC-Bußgeldrahmen einschl. fehlender unionsrechtlicher CPC-Sanktionsbefugnis
  bei DIRL und WKRL (`bruecke_sanktionsbefugnis_dirl_wkrl`) sowie Omnibus-Umsatzparadox.

Nicht modelliert:
* Einzelne sektorale Anhangeinträge außerhalb des Projektbestands (z. B. Preisangaben-RL Nr. 2,
  Humanarzneimittel Nr. 5, Timesharing Nr. 16, AVMD-RL Nr. 17, ADR-RL Nr. 21, Portabilitäts-VO
  Nr. 26) als eigene Konstruktoren, da diese Rechtsakte noch nicht als eigene Pakete auf `main`
  formalisiert sind.
-/

namespace EuLawLean.CPC

open EuLawLean

/-! ## Stichtage für Anhang-Änderungen, Streichungen und gesetzliche Umleitungen -/

/-- Umleitung Bahnfahrgastrechte (Anhang Nr. 13): VO (EG) Nr. 1371/2007 → VO (EU) 2021/782
    (Art. 40 UAbs. 2 VO (EU) 2021/782): **7. Juni 2023**. -/
def stichtagBahnUmleitungCpc : DatumZahl := 20230607

/-- Streichung von Nr. 22 (ODR-VO (EU) Nr. 524/2013) aus dem CPC-Anhang durch Art. 3 i. V. m.
    Art. 5 VO (EU) 2024/3228 (Inkrafttreten am 20. Tag nach ABl. 30. 12. 2024): **19. Januar 2025**. -/
def stichtagOdrStreichungCpc : DatumZahl := 20250119

/-- Materielle Aufhebung der ODR-VO (EU) Nr. 524/2013 nach Art. 1 VO (EU) 2024/3228:
    **20. Juli 2025** (sechs Monate nach der Streichung aus dem CPC-Anhang!). -/
def stichtagOdrMaterielleAufhebung : DatumZahl := 20250720

/-- Geltungsbeginn des Data Act (VO (EU) 2023/2854, Art. 50) als Anhang Nr. 29:
    **12. September 2025**. -/
def stichtagDataActAnhangCpc : DatumZahl := 20250912

/-- Aufhebung der Finanzdienstleistungs-Fernabsatz-RL 2002/65/EG (Anhang Nr. 7) durch RL (EU)
    2023/2673 mit Umleitung auf die VRRL 2011/83/EU: **19. Juni 2026**. -/
def stichtagFinanzFernabsatzUmleitungCpc : DatumZahl := 20260619

/-- Anwendung der Recht-auf-Reparatur-RL (EU) 2024/1799 (Anhang Nr. 30 nach Berichtigung C1
    ABl. L 90848/2026): **31. Juli 2026**. -/
def stichtagR2RAnhangCpc : DatumZahl := 20260731

/-- Aufhebung der RL 2008/48/EG (Anhang Nr. 14) und Umleitung auf CCD2 RL (EU) 2023/2225 nach
    Art. 47 UAbs. 4 RL (EU) 2023/2225: **20. November 2026**. -/
def stichtagCCD2UmleitungCpc : DatumZahl := 20261120

/-! ## Wörtliche Zitate zum Anhang (`02017R2394-20260912` sowie Erstfassungen für Nr.-29-Kollision) -/

def anhang_nr1 : Zitat := zitat "02017R2394-20260912" "Anhang Nr. 1"
  "1. Richtlinie 93/13/EWG des Rates vom 5. April 1993 über missbräuchliche Klauseln in \
  Verbraucherverträgen (ABl. L 95 vom 21.4.1993, S. 29)."

def anhang_nr3 : Zitat := zitat "02017R2394-20260912" "Anhang Nr. 3"
  "3. Richtlinie (EU) 2019/771 des Europäischen Parlaments und des Rates vom 20. Mai 2019 über \
  bestimmte vertragsrechtliche Aspekte des Warenkaufs, zur Änderung der Verordnung (EU) 2017/2394 \
  und der Richtlinie 2009/22/EG und zur Aufhebung der Richtlinie 1999/44/EG (ABl. L 136 vom \
  22.5.2019, S. 28)."

def anhang_nr4 : Zitat := zitat "02017R2394-20260912" "Anhang Nr. 4"
  "4. Richtlinie 2000/31/EG des Europäischen Parlaments und des Rates vom 8. Juni 2000 über \
  bestimmte rechtliche Aspekte der Dienste der Informationsgesellschaft, insbesondere des \
  elektronischen Geschäftsverkehrs, im Binnenmarkt (Richtlinie über den elektronischen \
  Geschäftsverkehr) (ABl. L 178 vom 17.7.2000, S. 1)."

def anhang_nr6 : Zitat := zitat "02017R2394-20260912" "Anhang Nr. 6"
  "6. Richtlinie 2002/58/EG des Europäischen Parlaments und des Rates vom 12. Juli 2002 über die \
  Verarbeitung personenbezogener Daten und den Schutz der Privatsphäre in der elektronischen \
  Kommunikation (Datenschutzrichtlinie für elektronische Kommunikation) (ABl. L 201 vom 31.7.2002, \
  S. 37): Artikel 13."

def anhang_nr7 : Zitat := zitat "02017R2394-20260912" "Anhang Nr. 7"
  "7. Richtlinie 2002/65/EG des Europäischen Parlaments und des Rates vom 23. September 2002 über \
  den Fernabsatz von Finanzdienstleistungen an Verbraucher"

def anhang_nr8 : Zitat := zitat "02017R2394-20260912" "Anhang Nr. 8"
  "8. Verordnung (EG) Nr. 261/2004 des Europäischen Parlaments und des Rates vom 11. Februar 2004 \
  über eine gemeinsame Regelung für Ausgleichs- und Unterstützungsleistungen für Fluggäste"

def anhang_nr9 : Zitat := zitat "02017R2394-20260912" "Anhang Nr. 9"
  "9. Richtlinie 2005/29/EG des Europäischen Parlaments und des Rates vom 11. Mai 2005 über \
  unlautere Geschäftspraktiken im binnenmarktinternen Geschäftsverkehr zwischen Unternehmen und \
  Verbrauchern"

def anhang_nr13 : Zitat := zitat "02017R2394-20260912" "Anhang Nr. 13"
  "13. Verordnung (EG) Nr. 1371/2007 des Europäischen Parlaments und des Rates vom 23. Oktober \
  2007 über die Rechte und Pflichten der Fahrgäste im Eisenbahnverkehr (ABl. L 315 vom 3.12.2007, \
  S. 14)."

def anhang_nr14 : Zitat := zitat "02017R2394-20260912" "Anhang Nr. 14"
  "14. Richtlinie 2008/48/EG des Europäischen Parlaments und des Rates vom 23. April 2008 über \
  Verbraucherkreditverträge und zur Aufhebung der Richtlinie 87/102/EWG des Rates (ABl. L 133 vom \
  22.5.2008, S. 66)."

def anhang_nr18 : Zitat := zitat "02017R2394-20260912" "Anhang Nr. 18"
  "18. Verordnung (EU) Nr. 1177/2010 des Europäischen Parlaments und des Rates vom 24. November \
  2010 über die Fahrgastrechte im See- und Binnenschiffsverkehr"

def anhang_nr19 : Zitat := zitat "02017R2394-20260912" "Anhang Nr. 19"
  "19. Verordnung (EU) Nr. 181/2011 des Europäischen Parlaments und des Rates vom 16. Februar 2011 \
  über die Fahrgastrechte im Kraftomnibusverkehr"

def anhang_nr20 : Zitat := zitat "02017R2394-20260912" "Anhang Nr. 20"
  "20. Richtlinie 2011/83/EU des Europäischen Parlaments und des Rates vom 25. Oktober 2011 über \
  die Rechte der Verbraucher"

def anhang_nr22_erstfassung : Zitat := zitat "32017R2394" "Anhang Nr. 22"
  "Verordnung (EU) Nr. 524/2013 des Europäischen Parlaments und des Rates vom 21. Mai 2013 über \
  die Online-Beilegung verbraucherrechtlicher Streitigkeiten und zur Änderung der Verordnung (EG) \
  Nr. 2006/2004 und der Richtlinie 2009/22/EG (Verordnung über Online-Streitbeilegung in \
  Verbraucherangelegenheiten) (ABl. L 165 vom 18.6.2013, S. 1): Artikel 14."

def anhang_nr23 : Zitat := zitat "02017R2394-20260912" "Anhang Nr. 23"
  "23. Richtlinie 2014/17/EU des Europäischen Parlaments und des Rates vom 4. Februar 2014 über \
  Wohnimmobilienkreditverträge für Verbraucher und zur Änderung der Richtlinien 2008/48/EG und \
  2013/36/EU und der Verordnung (EU) Nr. 1093/2010 (ABl. L 60 vom 28.2.2014, S. 34): Artikel 10, \
  11, 13, 14, 15, 16, 17, 18, 21, 22 und 23, Kapitel 10 sowie Anhänge I und II."

def anhang_nr24 : Zitat := zitat "02017R2394-20260912" "Anhang Nr. 24"
  "24. Richtlinie 2014/92/EU des Europäischen Parlaments und des Rates vom 23. Juli 2014 über die \
  Vergleichbarkeit von Zahlungskontoentgelten, den Wechsel von Zahlungskonten und den Zugang zu \
  Zahlungskonten mit grundlegenden Funktionen (ABl. L 257 vom 28.8.2014, S. 214): Artikel 3 bis 18 \
  und Artikel 20 Absatz 2."

def anhang_nr25 : Zitat := zitat "02017R2394-20260912" "Anhang Nr. 25"
  "25. Richtlinie (EU) 2015/2302 des Europäischen Parlaments und des Rates vom 25. November 2015 \
  über Pauschalreisen und verbundene Reiseleistungen"

def anhang_nr27 : Zitat := zitat "02017R2394-20260912" "Anhang Nr. 27"
  "27. Verordnung (EU) 2018/302 des Europäischen Parlaments und des Rates vom 28. Februar 2018 \
  über Maßnahmen gegen ungerechtfertigtes Geoblocking und andere Formen der Diskriminierung \
  aufgrund der Staatsangehörigkeit, des Wohnsitzes oder des Ortes der Niederlassung des Kunden \
  innerhalb des Binnenmarkts und zur Änderung der Verordnungen (EG) Nr. 2006/2004 und (EU) \
  2017/2394 sowie der Richtlinie 2009/22/EG (ABl. L 60 I vom 2.3.2018, S. 1.), nur wenn der Kunde \
  ein Verbraucher im Sinne des Artikels 2 Ziffer 12 der Verordnung Nr. (EU) 2018/302 ist."

def anhang_nr28 : Zitat := zitat "02017R2394-20260912" "Anhang Nr. 28"
  "28. Richtlinie (EU) 2019/770 des Europäischen Parlaments und des Rates vom 20. Mai 2019 über \
  bestimmte vertragsrechtliche Aspekte der Bereitstellung digitaler Inhalte und digitaler \
  Dienstleistungen (ABl. L 136 vom 22.5.2019, S. 1)."

def anhang_nr29 : Zitat := zitat "02017R2394-20260912" "Anhang Nr. 29"
  "29. Verordnung (EU) 2023/2854 des Rates und des Europäischen Parlaments vom 13. Dezember 2023 \
  über harmonisierte Vorschriften für einen fairen Datenzugang und eine faire Datennutzung sowie zur \
  Änderung der Verordnung (EU) 2017/2394 und der Richtlinie (EU) 2020/1828 (Datenverordnung)"

def anhang_nr30 : Zitat := zitat "02017R2394-20260912" "Anhang Nr. 30"
  "30. Richtlinie (EU) 2024/1799 des Europäischen Parlaments und des Rates vom 13. Juni 2024 über \
  gemeinsame Vorschriften zur Förderung der Reparatur von Waren und zur Änderung der Verordnung \
  (EU) 2017/2394 und der Richtlinien (EU) 2019/771 und (EU) 2020/1828"

def dataAct_art47_erstfassung : Zitat := zitat "32023R2854" "Art. 47"
  "Im Anhang der Verordnung (EU) 2017/2394 wird folgende Nummer angefügt: „29. Verordnung (EU) \
  2023/2854"

def r2r_art18_erstfassung_kollision : Zitat := zitat "32024L1799" "Art. 18"
  "Im Anhang der Verordnung (EU) 2017/2394 wird folgende Nummer angefügt: „29. Richtlinie (EU) \
  2024/1799"

def vo2024_3228_art1 : Zitat := zitat "32024R3228" "Art. 1"
  "Die Verordnung (EU) Nr. 524/2013 wird mit Wirkung vom 20. Juli 2025 aufgehoben."

def vo2024_3228_art2_2 : Zitat := zitat "32024R3228" "Art. 2 Abs. 2"
  "Die Einreichung von Beschwerden auf der OS-Plattform wird am 20. März 2025 eingestellt."

def vo2024_3228_art3 : Zitat := zitat "32024R3228" "Art. 3"
  "Im Anhang der Verordnung (EU) 2017/2394 wird Nummer 22 gestrichen."

def vo2024_3228_art5 : Zitat := zitat "32024R3228" "Art. 5"
  "Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft."

def dirl_art21_1 : Zitat := zitat "02019L0770-20190522" "Art. 21 Abs. 1"
  "Die Mitgliedstaaten sorgen dafür, dass angemessene und wirksame Mittel vorhanden sind, mit denen \
  die Einhaltung dieser Richtlinie sichergestellt wird."

def wkrl_art19_1 : Zitat := zitat "02019L0771-20260731" "Art. 19 Abs. 1"
  "Die Mitgliedstaaten sorgen dafür, dass angemessene und wirksame Mittel vorhanden sind, mit denen \
  die Einhaltung dieser Richtlinie sichergestellt wird."

/-! ## Zeitparametrisierte Abbildung des CPC-Anhangs (Auswahl) -/

/-- Sämtliche im Projekt `eu-law-lean` formalisierten Verbraucher-, Digital- und Marktrechtsakte
    sowie die im CPC-Anhang unmittelbar mit Umleitung oder Ausnahmen geführten Schlüsselakte. -/
inductive CpcReferenzAkt where
  -- Im CPC-Anhang direkt, teilweise, eingeschränkt oder über Umleitung erfasst
  | klauselRL_93_13
  | warenkauf_2019_771
  | ecommerce_2000_31
  | ePrivacy_2002_58
  | finanzFernabsatz_2002_65
  | fluggastrechte_261_2004
  | ugp_2005_29
  | bahn_2021_782
  | verbraucherkredit_2023_2225
  | schiff_1177_2010
  | bus_181_2011
  | verbraucherrechte_2011_83
  | odrVO_524_2013
  | wohnimmobilienkredit_2014_17
  | zahlungskonten_2014_92
  | pauschalreise_2015_2302
  | geoblocking_2018_302
  | digitaleInhalte_2019_770
  | dataAct_2023_2854
  | rechtAufReparatur_2024_1799
  -- Ausdrücklich unberührte EU-Verfahrens- und IPR-Akte (Art. 2 Abs. 2 und Abs. 5)
  | verbandsklagen_2020_1828
  | bruesselIa_1215_2012
  | romI_593_2008
  | romII_864_2007
  -- Nicht im CPC-Anhang (trotz Präsenz auf `main` bzw. in Verbandsklagen Anhang I)
  | gpsr_2023_988
  | dsa_2022_2065
  | dma_2022_1925
  | aiAct_2024_1689
  | dsgvo_2016_679
  | produkthaftung_2024_2853
  | psd2_2015_2366
  | sepa_260_2012
  | eaa_2019_882
  | cra_2024_2847
  | ppwr_2025_40
  | dga_2022_868
  | p2b_2019_1150
  | dora_2022_2554
  | nis2_2022_2555
  | eidas_910_2014
  | umweltinfo_2003_4
deriving DecidableEq, Repr

/-- Strukturierter Status eines Rechtsakts im Anhang der CPC-VO (`02017R2394-20260912`). -/
inductive CpcAnhangStatus where
  /-- Vollständig unter der angegebenen Nummer im CPC-Anhang erfasst. -/
  | direktVollInAnhang (nr : Nat)
  /-- Nur mit bestimmten Artikeln im CPC-Anhang erfasst (z. B. Nr. 6 ePrivacy: nur Art. 13;
      Nr. 22 ODR-VO vor Streichung: nur Art. 14). -/
  | direktTeilweiseInAnhang (nr : Nat)
  /-- Nur mit bestimmten Artikeln im CPC-Anhang erfasst **und** unter Ausschluss von Kapitel III
      (Amtshilfe) für „Verstöße innerhalb der Union“ nach Art. 2 Abs. 10 (Nr. 23 RL 2014/17/EU:
      Art. 10, 11, 13–18, 21–23, Kap. 10, Anhänge I–II; Nr. 24 RL 2014/92/EU: Art. 3–18, Art. 20
      Abs. 2; Kapitel IV mit EBA als Beobachter nach Art. 23 Abs. 3 sowie Amtshilfe in koordinierten
      Aktionen nach Art. 19 Abs. 2 bleiben anwendbar). -/
  | direktTeilweiseInAnhangMitArt2Abs10 (nr : Nat)
  /-- Im CPC-Anhang mit ausdrücklicher B2C-Verbraucherschranke (Nr. 27 Geoblocking: nur wenn der
      Kunde ein Verbraucher i. S. d. Art. 2 Nr. 12 VO (EU) 2018/302 ist). -/
  | direktNurB2CInAnhang (nr : Nat)
  /-- Vorgängerakt steht im Wortlaut des CPC-Anhangs; Nachfolgeakt wird ab dem gesetzlichen
      Umleitungsstichtag über die Umleitungsnorm erfasst (Nr. 7 → VRRL, Nr. 13 → Bahn 2021/782,
      Nr. 14 → CCD2). -/
  | ueberUmleitungsnormInAnhang (vorgaengerNr : Nat)
  /-- Ausdrücklich aus dem CPC-Anhang gestrichen (Nr. 22 ODR-VO ab `20250119` durch M6 VO (EU)
      2024/3228). -/
  | gestrichenAusAnhang (ehemaligeNr : Nat)
  /-- Kein Anhang-Rechtsakt, aber gemäß Art. 2 Abs. 2 (EU-IPR) oder Art. 2 Abs. 5 (RL 2009/22/EG →
      Verbandsklagen-RL (EU) 2020/1828) ausdrücklich unberührt. -/
  | unberuehrtArt2Abs2OderAbs5
  /-- Zum maßgeblichen Stichtag nicht vom CPC-Anhang erfasst. -/
  | nichtInAnhang
deriving DecidableEq, Repr

/-- Änderungsbefehlsnummer in der **Erstfassung** der späten Anhang-Nachträge (Dokumentation der
    Nr.-29-Kollision zwischen Data Act Art. 47 und Recht auf Reparatur Art. 18 vor Berichtigung C1
    ABl. L 90848/2026). -/
def cpcAnhangErstfassungsNummer : CpcReferenzAkt → Option Nat
  | .geoblocking_2018_302        => some 27
  | .digitaleInhalte_2019_770    => some 28
  | .dataAct_2023_2854           => some 29
  | .rechtAufReparatur_2024_1799 => some 29
  | _                            => none

/-- Zeitparametrisierter Status jedes Referenzakts im CPC-Anhang zum `stichtag : DatumZahl`. -/
def cpcAnhangStatus (stichtag : DatumZahl) : CpcReferenzAkt → CpcAnhangStatus
  | .klauselRL_93_13              => .direktVollInAnhang 1
  | .warenkauf_2019_771           => .direktVollInAnhang 3
  | .ecommerce_2000_31            => .direktVollInAnhang 4
  | .ePrivacy_2002_58             => .direktTeilweiseInAnhang 6
  | .finanzFernabsatz_2002_65     =>
      if stichtag < stichtagFinanzFernabsatzUmleitungCpc then .direktVollInAnhang 7
      else .ueberUmleitungsnormInAnhang 7
  | .fluggastrechte_261_2004      => .direktVollInAnhang 8
  | .ugp_2005_29                  => .direktVollInAnhang 9
  | .bahn_2021_782                =>
      if stichtag ≥ stichtagBahnUmleitungCpc then .ueberUmleitungsnormInAnhang 13
      else .nichtInAnhang
  | .verbraucherkredit_2023_2225  =>
      if stichtag ≥ stichtagCCD2UmleitungCpc then .ueberUmleitungsnormInAnhang 14
      else .nichtInAnhang
  | .schiff_1177_2010             => .direktVollInAnhang 18
  | .bus_181_2011                 => .direktVollInAnhang 19
  | .verbraucherrechte_2011_83    => .direktVollInAnhang 20
  | .odrVO_524_2013               =>
      if stichtag < stichtagOdrStreichungCpc then .direktTeilweiseInAnhang 22
      else .gestrichenAusAnhang 22
  | .wohnimmobilienkredit_2014_17 => .direktTeilweiseInAnhangMitArt2Abs10 23
  | .zahlungskonten_2014_92       => .direktTeilweiseInAnhangMitArt2Abs10 24
  | .pauschalreise_2015_2302      => .direktVollInAnhang 25
  | .geoblocking_2018_302         => .direktNurB2CInAnhang 27
  | .digitaleInhalte_2019_770     => .direktVollInAnhang 28
  | .dataAct_2023_2854            =>
      if stichtag ≥ stichtagDataActAnhangCpc then .direktVollInAnhang 29
      else .nichtInAnhang
  | .rechtAufReparatur_2024_1799  =>
      if stichtag ≥ stichtagR2RAnhangCpc then .direktVollInAnhang 30
      else .nichtInAnhang
  | .verbandsklagen_2020_1828     => .unberuehrtArt2Abs2OderAbs5
  | .bruesselIa_1215_2012         => .unberuehrtArt2Abs2OderAbs5
  | .romI_593_2008                => .unberuehrtArt2Abs2OderAbs5
  | .romII_864_2007               => .unberuehrtArt2Abs2OderAbs5
  | .gpsr_2023_988                => .nichtInAnhang
  | .dsa_2022_2065                => .nichtInAnhang
  | .dma_2022_1925                => .nichtInAnhang
  | .aiAct_2024_1689              => .nichtInAnhang
  | .dsgvo_2016_679               => .nichtInAnhang
  | .produkthaftung_2024_2853     => .nichtInAnhang
  | .psd2_2015_2366               => .nichtInAnhang
  | .sepa_260_2012                => .nichtInAnhang
  | .eaa_2019_882                 => .nichtInAnhang
  | .cra_2024_2847                => .nichtInAnhang
  | .ppwr_2025_40                 => .nichtInAnhang
  | .dga_2022_868                 => .nichtInAnhang
  | .p2b_2019_1150                => .nichtInAnhang
  | .dora_2022_2554               => .nichtInAnhang
  | .nis2_2022_2555               => .nichtInAnhang
  | .eidas_910_2014               => .nichtInAnhang
  | .umweltinfo_2003_4            => .nichtInAnhang

/-- Prüft, ob ein Rechtsakt zum `stichtag` (zumindest für bestimmte Artikel oder B2C-Verbraucher)
    vom CPC-Anhang erfasst ist. -/
def vonCpcAnhangErfasst (stichtag : DatumZahl) (a : CpcReferenzAkt) : Bool :=
  match cpcAnhangStatus stichtag a with
  | .direktVollInAnhang _
  | .direktTeilweiseInAnhang _
  | .direktTeilweiseInAnhangMitArt2Abs10 _
  | .direktNurB2CInAnhang _
  | .ueberUmleitungsnormInAnhang _ => true
  | .gestrichenAusAnhang _
  | .unberuehrtArt2Abs2OderAbs5
  | .nichtInAnhang => false

/-- **Art. 2 Abs. 10 vs. Art. 19 Abs. 2:** Prüft, ob für den Rechtsakt zum `stichtag` der
    Amtshilfemechanismus des Kapitels III genutzt werden darf:
    * Bei einem bloßen **Verstoß innerhalb der Union** (`imRahmenKoordinierterAktionArt19Abs2 = false`)
      sperrt Art. 2 Abs. 10 Kapitel III für Nr. 23 (RL 2014/17/EU) und Nr. 24 (RL 2014/92/EU).
    * Im Rahmen einer **koordinierten Aktion nach Kapitel IV**
      (`imRahmenKoordinierterAktionArt19Abs2 = true`) erlaubt Art. 19 Abs. 2 die Nutzung von
      Kapitel III auch für Nr. 23 und Nr. 24. -/
def cpcKapitelIIIErlaubtFuerAkt
    (stichtag : DatumZahl)
    (a : CpcReferenzAkt)
    (imRahmenKoordinierterAktionArt19Abs2 : Bool := false) : Bool :=
  match cpcAnhangStatus stichtag a with
  | .direktVollInAnhang _
  | .direktTeilweiseInAnhang _
  | .direktNurB2CInAnhang _
  | .ueberUmleitungsnormInAnhang _ => true
  | .direktTeilweiseInAnhangMitArt2Abs10 _ => imRahmenKoordinierterAktionArt19Abs2
  | .gestrichenAusAnhang _
  | .unberuehrtArt2Abs2OderAbs5
  | .nichtInAnhang => false

/-! ## Cross-Act-Brücke 1: CPC-Anhang vs. Verbandsklagen-RL Anhang I -/

/-- Zuordnung zu `EuLawLean.Verbandsklagen.FormalisierterRechtsakt` für die direkte
    Cross-Act-Prüfung gegen `Verbandsklagen.vonAnhangIErfasst`. -/
def zuVerbandsklagenAkt : CpcReferenzAkt → Option Verbandsklagen.FormalisierterRechtsakt
  | .produkthaftung_2024_2853    => some .produkthaftung2024_2853
  | .klauselRL_93_13             => some .klauselRL_93_13
  | .fluggastrechte_261_2004     => some .fluggastrechte_261_2004
  | .ugp_2005_29                 => some .ugp_2005_29
  | .bahn_2021_782               => some .bahn_2021_782
  | .verbraucherkredit_2023_2225 => some .verbraucherkredit_2023_2225
  | .schiff_1177_2010            => some .schiff_1177_2010
  | .verbraucherrechte_2011_83   => some .verbraucherrechte_2011_83
  | .bus_181_2011                => some .bus_181_2011
  | .odrVO_524_2013              => some .odrVO_524_2013
  | .pauschalreise_2015_2302     => some .pauschalreise_2015_2302
  | .dsgvo_2016_679              => some .dsgvo_2016_679
  | .geoblocking_2018_302        => some .geoblocking_2018_302
  | .digitaleInhalte_2019_770    => some .digitaleInhalte_2019_770
  | .warenkauf_2019_771          => some .warenkauf_2019_771
  | .dma_2022_1925               => some .dma_2022_1925
  | .dsa_2022_2065               => some .dsa_2022_2065
  | .dataAct_2023_2854           => some .dataAct_2023_2854
  | .aiAct_2024_1689             => some .aiAct_2024_1689
  | .rechtAufReparatur_2024_1799 => some .rechtAufReparatur_2024_1799
  | .bruesselIa_1215_2012        => some .bruesselIa_1215_2012
  | .romI_593_2008               => some .romI_593_2008
  | .romII_864_2007              => some .romII_864_2007
  | .eidas_910_2014              => some .eidas_910_2014
  | .umweltinfo_2003_4           => some .umweltinfo_2003_4
  | .dora_2022_2554              => some .dora_2022_2554
  | .cra_2024_2847               => some .cra_2024_2847
  | .ppwr_2025_40                => some .ppwr_2025_40
  | .dga_2022_868                => some .dga_2022_868
  | .p2b_2019_1150               => some .p2b_2019_1150
  | _                            => none

/-- Stichtagsgenaue Prüfung des Anhang-I-Status der Verbandsklagen-RL (EU) 2020/1828
    (`02020L1828-20260802`), direkt delegierend an `Verbandsklagen.vonAnhangIErfasst` sowie an die
    Fachmodule (`GPSR.gpsrStatusInVerbandsklagenAnhangI`, ab `20241213`). Vor dem Anwendungsbeginn
    der Verbandsklagen-RL am `25. 6. 2023` (`Verbandsklagen.stichtagAnwendungArt22Und24`) ist kein
    Rechtsakt über Anhang I erfasst (`false`). -/
def vonVerbandsklagenAnhangIErfasst (stichtag : DatumZahl) (a : CpcReferenzAkt) : Bool :=
  if stichtag < Verbandsklagen.stichtagAnwendungArt22Und24 then false
  else
    match zuVerbandsklagenAkt a with
    | some r => Verbandsklagen.vonAnhangIErfasst stichtag r
    | none =>
      match a with
      | .gpsr_2023_988 => GPSR.gpsrStatusInVerbandsklagenAnhangI stichtag != .nichtInAnhangI
      | .ecommerce_2000_31
      | .ePrivacy_2002_58
      | .finanzFernabsatz_2002_65
      | .wohnimmobilienkredit_2014_17
      | .zahlungskonten_2014_92
      | .psd2_2015_2366
      | .sepa_260_2012 => true
      | _ => false

/-- **Anhang Nr. 6 CPC-VO (`02017R2394-20260912`):** Artikelgenaue Abdeckung der ePrivacy-RL
    (RL 2002/58/EG), direkt über `EuLawLean.ePrivacy.EPrivacyArtikelFuerRAD` definiert (ohne lokale
    Duplikation von `EuLawLean.ePrivacy.inVerbandsklagenAnhangINr10`):
    * **Art. 13 (unerbetene Direktwerbung):** in CPC-Anhang Nr. 6 erfasst (`true`).
    * **Art. 5 Abs. 3 (Cookies / Endeinrichtungen)** sowie Art. 4, 6–12: **nicht** in CPC-Anhang
      Nr. 6 erfasst (`false`), obwohl Art. 4–8 in Verbandsklagen Anhang I Nr. `(10)` stehen. -/
def ePrivacyVonCpcAnhangNr6Erfasst : ePrivacy.EPrivacyArtikelFuerRAD → Bool
  | .art13UnerbeteneNachrichtenDirektwerbung => true
  | _ => false

/-! ## Cross-Act-Brücke 2: Geoblocking (VO (EU) 2018/302) B2C vs. B2B-Endnutzer -/

/-- **Anhang Nr. 27 i. V. m. Art. 10 Abs. 2 VO (EU) 2018/302:** Prüft unmittelbar gegen
    `EuLawLean.Geoblocking.durchsetzungVerfuegbar`, ob ein materiell durch die Geoblocking-VO
    geschützter Kunde im grenzüberschreitenden Fall zusätzlich CPC-Behördenzusammenarbeit beanspruchen
    kann (nur bei B2C-Verbrauchern nach Art. 2 Nr. 12). -/
def cpcFuerGeoblockingKunde
    (l : Geoblocking.LesartB2BDualPurpose)
    (g : Geoblocking.GeltungsAnfrage) : Ergebnis :=
  Geoblocking.durchsetzungVerfuegbar l g .cpcZusammenarbeitArt10Abs2

/-! ## Cross-Act-Brücke 3: Art. 9 Abs. 5 & Art. 21 CPC-Sanktionen (Omnibus vs. CCD2 vs. DIRL/WKRL) -/

/-- Einordnung des unionsrechtlichen Bußgeldrahmens für koordinierte Durchsetzungsmaßnahmen nach
    **Art. 21 CPC-VO** je nach verletztem Anhang-Rechtsakt:
    1. **Omnibus-Mindeststandard (4 % Jahresumsatz / 2 Mio. EUR):** UGP Art. 13 Abs. 3–4,
       Klausel-RL Art. 8b Abs. 4–5, VRRL Art. 24 Abs. 3–4.
    2. **CCD2-Standard (Art. 44 Abs. 2 RL (EU) 2023/2225):** Geldbußen im Verwaltungs- oder
       Gerichtsverfahren zwingend, aber **ohne** 4-%- oder 2-Mio.-EUR-Mindesthöchstgrenze!
    3. **Allgemeine Sanktionsklausel ohne Art.-21-Höchstbetrag:** Art. 9 Abs. 4 Buchst. h, Abs. 5
       Satz 1 („wirksam, angemessen und abschreckend“), einschl. der Preisangaben-RL 98/6/EG
       (Art. 8 Abs. 1–2 i. d. F. Omnibus-RL (EU) 2019/2161 enthält keine 4-%- oder 2-Mio.-EUR-Grenze),
       Geoblocking-VO, Pauschalreise-RL, Data Act und Recht-auf-Reparatur-RL.
    4. **Keine unionsrechtliche Sanktionsklausel im Anhang-Akt:** DIRL (EU) 2019/770 (Anhang Nr. 28,
       Art. 21 Abs. 1 sieht nur „angemessene und wirksame Mittel“ vor) und WKRL (EU) 2019/771
       (Anhang Nr. 3, Art. 19 Abs. 1 ebenso) — Art. 9 Abs. 5 Satz 1 = `.nein`, Rückfall auf rein
       nationales Recht nach Art. 9 Abs. 5 Satz 2. -/
inductive Art21SanktionsRegime where
  | omnibusVierProzentZweiMio
  | ccd2OhneMindestHoechstbetrag
  | allgemeinOhneQuantifizierteGrenze
  | keineUnionsSanktionImAnhangAkt
deriving DecidableEq, Repr

def art21SanktionsRegimeFuerAkt : CpcReferenzAkt → Option Art21SanktionsRegime
  | .ugp_2005_29                 => some .omnibusVierProzentZweiMio
  | .klauselRL_93_13             => some .omnibusVierProzentZweiMio
  | .verbraucherrechte_2011_83   => some .omnibusVierProzentZweiMio
  | .verbraucherkredit_2023_2225 => some .ccd2OhneMindestHoechstbetrag
  | .geoblocking_2018_302        => some .allgemeinOhneQuantifizierteGrenze
  | .pauschalreise_2015_2302     => some .allgemeinOhneQuantifizierteGrenze
  | .dataAct_2023_2854           => some .allgemeinOhneQuantifizierteGrenze
  | .rechtAufReparatur_2024_1799 => some .allgemeinOhneQuantifizierteGrenze
  | .digitaleInhalte_2019_770    => some .keineUnionsSanktionImAnhangAkt
  | .warenkauf_2019_771          => some .keineUnionsSanktionImAnhangAkt
  | _                            => none

/-- Leitet für einen katalogisierten Anhang-Rechtsakt unmittelbar ab, ob der Unionsrechtsakt selbst
    Sanktionen i. S. d. **Art. 9 Abs. 5 Satz 1 CPC-VO** vorsieht (`some false` für DIRL/WKRL). -/
def anhangAktSiehtUnionsSanktionVor (a : CpcReferenzAkt) : Option Bool :=
  match art21SanktionsRegimeFuerAkt a with
  | some .omnibusVierProzentZweiMio
  | some .ccd2OhneMindestHoechstbetrag
  | some .allgemeinOhneQuantifizierteGrenze => some true
  | some .keineUnionsSanktionImAnhangAkt => some false
  | none => none

/-- **Art. 9 Abs. 4 Buchst. h i. V. m. Abs. 5 Satz 1 für einen konkreten Anhang-Rechtsakt:**
    Koppelt die Anhang-Zugehörigkeit (`vonCpcAnhangErfasst`) und die Sanktionsklassifikation
    (`anhangAktSiehtUnionsSanktionVor`) direkt an `unionsrechtlicheSanktionsbefugnisArt9Abs5Satz1`. -/
def unionsrechtlicheSanktionsbefugnisFuerAnhangAkt
    (stichtag : DatumZahl)
    (r : AusuebungsRahmenArt10)
    (a : CpcReferenzAkt)
    (sanktionWirksamAngemessenAbschreckend : Option Bool) : Ergebnis :=
  if !vonCpcAnhangErfasst stichtag a then .nein
  else match anhangAktSiehtUnionsSanktionVor a with
    | some hatSanktion =>
      unionsrechtlicheSanktionsbefugnisArt9Abs5Satz1
        ⟨r, hatSanktion, none, sanktionWirksamAngemessenAbschreckend⟩
    | none => .offen

/-! ## Maschinell bewiesene Cross-Act-Theoreme und zweiseitige Stichtagsgrenzen -/

/-- **Cross-Act-Brücke 1a (Systemvergleich der Durchsetzungsarchitekturen — CPC-Anhang vs.
    Verbandsklagen Anhang I):**
    Am Stichtag `11. 12. 2026` (`20261211`) unterliegen **DSA, DMA, AI Act, DSGVO, Produkthaftung
    (PLD), GPSR, PSD2 und SEPA** kollektiven Verbandsklagen nach Anhang I RL (EU) 2020/1828
    (`true`), während für sie bewusst nicht die CPC-VO (`false`), sondern eigene spezialgesetzliche
    Aufsichts- und Kooperationsregime (bzw. bei der PLD reine Zivilhaftung) greifen; dasselbe gilt
    ab `11. 12. 2027` (`20271211`) für den **Cyber Resilience Act (CRA)**. Zudem greift der
    GPSR-Stichtag (`13. 12. 2024`) in `vonVerbandsklagenAnhangIErfasst` tagesgenau (`20000101` und
    `20241212` → `false`, `20241213` → `true`). -/
theorem bruecke_cpc_vs_verbandsklagen_grosse_asymmetrie :
    let d := 20261211
    (vonVerbandsklagenAnhangIErfasst d .dsa_2022_2065 = true ∧ vonCpcAnhangErfasst d .dsa_2022_2065 = false) ∧
    (vonVerbandsklagenAnhangIErfasst d .dma_2022_1925 = true ∧ vonCpcAnhangErfasst d .dma_2022_1925 = false) ∧
    (vonVerbandsklagenAnhangIErfasst d .aiAct_2024_1689 = true ∧ vonCpcAnhangErfasst d .aiAct_2024_1689 = false) ∧
    (vonVerbandsklagenAnhangIErfasst d .dsgvo_2016_679 = true ∧ vonCpcAnhangErfasst d .dsgvo_2016_679 = false) ∧
    (vonVerbandsklagenAnhangIErfasst d .produkthaftung_2024_2853 = true ∧ vonCpcAnhangErfasst d .produkthaftung_2024_2853 = false) ∧
    (vonVerbandsklagenAnhangIErfasst d .gpsr_2023_988 = true ∧ vonCpcAnhangErfasst d .gpsr_2023_988 = false) ∧
    (vonVerbandsklagenAnhangIErfasst d .psd2_2015_2366 = true ∧ vonCpcAnhangErfasst d .psd2_2015_2366 = false) ∧
    (vonVerbandsklagenAnhangIErfasst d .sepa_260_2012 = true ∧ vonCpcAnhangErfasst d .sepa_260_2012 = false) ∧
    (vonVerbandsklagenAnhangIErfasst 20271211 .cra_2024_2847 = true ∧ vonCpcAnhangErfasst 20271211 .cra_2024_2847 = false) ∧
    (vonVerbandsklagenAnhangIErfasst 20000101 .gpsr_2023_988 = false ∧
      vonVerbandsklagenAnhangIErfasst 20241212 .gpsr_2023_988 = false ∧
      vonVerbandsklagenAnhangIErfasst 20241213 .gpsr_2023_988 = true) := by
  decide

/-- **Cross-Act-Brücke 1b (ODR-VO Zeitbruch — vorzeitige Streichung im CPC-Anhang vs. Fortgeltung
    in Verbandsklagen Anhang I):**
    * `18. 1. 2025` (`20250118`): ODR-VO (nur Art. 14) noch teilweise im CPC-Anhang
      (`.direktTeilweiseInAnhang 22`) und in Verbandsklagen Anhang I (`Nr. (44)`).
    * `19. 1. 2025` (`20250119`): Art. 3 i. V. m. Art. 5 VO (EU) 2024/3228 streicht Nr. 22 aus dem
      CPC-Anhang — sechs Monate **vor** der materiellen Aufhebung am `20. 7. 2025` (`20250720`,
      Art. 1 VO (EU) 2024/3228), während Verbandsklagen Anhang I Nr. `(44)` bis `19. 9. 2028`
      (`20280919`) fortbesteht!
    * `20. 9. 2028` (`20280920`): erst über drei Jahre später auch aus Verbandsklagen Anhang I
      gestrichen. -/
theorem bruecke_odr_zeitbruch_cpc_vs_verbandsklagen :
    (cpcAnhangStatus 20250118 .odrVO_524_2013 = .direktTeilweiseInAnhang 22 ∧
      Verbandsklagen.anhangIStatusFormalisiert 20250118 .odrVO_524_2013 = .direktInAnhangI 44) ∧
    (cpcAnhangStatus 20250119 .odrVO_524_2013 = .gestrichenAusAnhang 22 ∧
      vonCpcAnhangErfasst 20250119 .odrVO_524_2013 = false ∧
      20250119 < stichtagOdrMaterielleAufhebung ∧
      Verbandsklagen.vonAnhangIErfasst 20250119 .odrVO_524_2013 = true) ∧
    (vonCpcAnhangErfasst 20280919 .odrVO_524_2013 = false ∧
      Verbandsklagen.vonAnhangIErfasst 20280919 .odrVO_524_2013 = true) ∧
    (vonCpcAnhangErfasst 20280920 .odrVO_524_2013 = false ∧
      Verbandsklagen.vonAnhangIErfasst 20280920 .odrVO_524_2013 = false) := by
  decide

/-- **Cross-Act-Brücke 1c (Zweiseitige Stichtagsgrenzen im CPC-Anhang — Bahn, Data Act,
    Finanzdienstleistungs-Fernabsatz, Recht auf Reparatur, CCD2):**
    Alle fünf zeitgestaffelten Übergangs- und Umleitungsstichtage zeigen scharfe tagesgenaue
    Übergänge, und CCD2 (`20261119` vs. `20261120`) läuft exakt synchron zu Verbandsklagen Anhang I
    Nr. `(19)`. -/
theorem cpc_anhang_zweiseitige_stichtagskanten :
    (cpcAnhangStatus 20230606 .bahn_2021_782 = .nichtInAnhang ∧
      cpcAnhangStatus 20230607 .bahn_2021_782 = .ueberUmleitungsnormInAnhang 13) ∧
    (cpcAnhangStatus 20250911 .dataAct_2023_2854 = .nichtInAnhang ∧
      cpcAnhangStatus 20250912 .dataAct_2023_2854 = .direktVollInAnhang 29) ∧
    (cpcAnhangStatus 20260618 .finanzFernabsatz_2002_65 = .direktVollInAnhang 7 ∧
      cpcAnhangStatus 20260619 .finanzFernabsatz_2002_65 = .ueberUmleitungsnormInAnhang 7) ∧
    (cpcAnhangStatus 20260730 .rechtAufReparatur_2024_1799 = .nichtInAnhang ∧
      cpcAnhangStatus 20260731 .rechtAufReparatur_2024_1799 = .direktVollInAnhang 30) ∧
    (cpcAnhangStatus 20261119 .verbraucherkredit_2023_2225 = .nichtInAnhang ∧
      Verbandsklagen.anhangIStatusFormalisiert 20261119 .verbraucherkredit_2023_2225 = .nichtInAnhangI ∧
      cpcAnhangStatus 20261120 .verbraucherkredit_2023_2225 = .ueberUmleitungsnormInAnhang 14 ∧
      Verbandsklagen.anhangIStatusFormalisiert 20261120 .verbraucherkredit_2023_2225 = .ueberUmleitungsnormInAnhangI 19) := by
  decide

/-- **Nummernkollision Nr. 29 (Data Act vs. Recht auf Reparatur) und Bereinigung durch C1:**
    In den Erstfassungen beanspruchten sowohl Data Act Art. 47 als auch R2R Art. 18 die Nummer `29`;
    in der konsolidierten Fassung `02017R2394-20260912` (nach Berichtigung C1 ABl. L 90848/2026)
    sind beide disjunkt als Nr. `29` und Nr. `30` getrennt. -/
theorem cpc_nr29_kollision_und_berichtigung_c1 :
    cpcAnhangErstfassungsNummer .dataAct_2023_2854 = some 29 ∧
    cpcAnhangErstfassungsNummer .rechtAufReparatur_2024_1799 = some 29 ∧
    cpcAnhangStatus 20260912 .dataAct_2023_2854 = .direktVollInAnhang 29 ∧
    cpcAnhangStatus 20260912 .rechtAufReparatur_2024_1799 = .direktVollInAnhang 30 := by
  decide

/-- **Teilbereichs-Divergenz ePrivacy (Endgerätezugriff / Cookies) sowie Art. 2 Abs. 10 vs.
    Art. 19 Abs. 2 (RL 2014/17 & 2014/92):**
    * Direkt gegen `EuLawLean.ePrivacy.inVerbandsklagenAnhangINr10`: Cookie- und
      Endeinrichtungsverstöße (Art. 5 Abs. 3 ePrivacy) sind über Verbandsklagen Anhang I Nr. `(10)`
      erfasst (`true`), aber **nicht** über CPC-Anhang Nr. 6 (nur Art. 13: `false`)!
    * Wohnimmobilienkredit-RL (Nr. 23) und Zahlungskonten-RL (Nr. 24) stehen teilweise im CPC-Anhang
      (`.direktTeilweiseInAnhangMitArt2Abs10`), sind nach Art. 2 Abs. 10 für bloße Verstöße
      innerhalb der Union von Kapitel III ausgeschlossen (`false`), dürfen jedoch im Rahmen einer
      koordinierten Aktion nach Art. 19 Abs. 2 auf Kapitel III zugreifen (`true`). -/
theorem bruecke_eprivacy_cookies_und_art2_abs10 :
    ePrivacy.inVerbandsklagenAnhangINr10 .art5VertraulichkeitUndCookies = true ∧
    ePrivacyVonCpcAnhangNr6Erfasst .art5VertraulichkeitUndCookies = false ∧
    ePrivacy.inVerbandsklagenAnhangINr10 .art13UnerbeteneNachrichtenDirektwerbung = true ∧
    ePrivacyVonCpcAnhangNr6Erfasst .art13UnerbeteneNachrichtenDirektwerbung = true ∧
    cpcAnhangStatus 20260912 .wohnimmobilienkredit_2014_17 = .direktTeilweiseInAnhangMitArt2Abs10 23 ∧
    vonCpcAnhangErfasst 20260912 .wohnimmobilienkredit_2014_17 = true ∧
    cpcKapitelIIIErlaubtFuerAkt 20260912 .wohnimmobilienkredit_2014_17 false = false ∧
    cpcKapitelIIIErlaubtFuerAkt 20260912 .wohnimmobilienkredit_2014_17 true = true ∧
    cpcAnhangStatus 20260912 .zahlungskonten_2014_92 = .direktTeilweiseInAnhangMitArt2Abs10 24 ∧
    vonCpcAnhangErfasst 20260912 .zahlungskonten_2014_92 = true ∧
    cpcKapitelIIIErlaubtFuerAkt 20260912 .zahlungskonten_2014_92 false = false ∧
    cpcKapitelIIIErlaubtFuerAkt 20260912 .zahlungskonten_2014_92 true = true := by
  decide

/-- **Cross-Act-Brücke 2 (Geoblocking Art. 3–5 & 10 Abs. 2 — B2C vs. B2B-Endnutzer):**
    Für denselben materiell nach Art. 3–5 VO (EU) 2018/302 geschützten Erwerb zur ausschließlichen
    Endnutzung gilt:
    * Ein **Verbraucher** (B2C) erhält nationale Durchsetzung nach Art. 7 (`.ja`), grenzüberschreitende
      CPC-Behördenzusammenarbeit nach Anhang Nr. 27 / Art. 10 Abs. 2 (`.ja`) und kollektiven
      Rechtsschutz nach Verbandsklagen Anhang I Nr. `(63)` (`.ja`).
    * Ein **Unternehmer-Endnutzer** (B2B) erhält zwar nationale Durchsetzung nach Art. 7 (`.ja`),
      ist jedoch sowohl von der CPC-Zusammenarbeit (`.nein`) als auch vom kollektiven
      Verbandsklagerecht (`.nein`) ausgeschlossen! -/
theorem bruecke_geoblocking_b2c_vs_b2b_endnutzer
    (l : Geoblocking.LesartB2BDualPurpose) :
    let b2c : Geoblocking.GeltungsAnfrage :=
      { taetigkeit := .allgemeineWareOderDienstleistung
        kundenKategorie := .verbraucher (.mitgliedstaat .AT) (.mitgliedstaat .AT)
        erwerbInnerhalbDerUnion := true
        verwendungszweck := .ausschliesslichEndnutzung
        anbieterSitz := .mitgliedstaat .DE
        reinInlaendischerSachverhalt := false
        stichtag := 20260912 }
    let b2b : Geoblocking.GeltungsAnfrage :=
      { b2c with kundenKategorie := .unternehmen (.mitgliedstaat .AT) }
    (Geoblocking.durchsetzungVerfuegbar l b2c .nationaleDurchsetzungArt7 = .ja ∧
      cpcFuerGeoblockingKunde l b2c = .ja ∧
      Geoblocking.durchsetzungVerfuegbar l b2c .kollektiverVerbraucherschutzArt10Abs3 = .ja) ∧
    (Geoblocking.durchsetzungVerfuegbar l b2b .nationaleDurchsetzungArt7 = .ja ∧
      cpcFuerGeoblockingKunde l b2b = .nein ∧
      Geoblocking.durchsetzungVerfuegbar l b2b .kollektiverVerbraucherschutzArt10Abs3 = .nein) := by
  simp [cpcFuerGeoblockingKunde, Geoblocking.durchsetzungVerfuegbar, Geoblocking.ergebnisUnd,
    Geoblocking.verordnungAnwendbar, Geoblocking.stichtagGeltungArt11Abs1,
    Geoblocking.taetigkeitAusgeschlossen, Geoblocking.istKundeArt2Nr13,
    Geoblocking.kundeTerritorialBerechtigt, Geoblocking.Staat.istEU,
    Geoblocking.istVerbraucherArt2Nr12]

/-- **Cross-Act-Brücke 3a (Systematik der Art.-21-CPC-Bußgeldrahmen — Omnibus UGP/VRRL vs.
    CCD2 Art. 44 Abs. 2 vs. CPC Art. 9 Abs. 5):**
    1. **UGP Art. 13 Abs. 3–4 (Omnibus):** Ein nationaler Höchstbetrag von `100 000 EUR` bei
       `10 000 000 EUR` Jahresumsatz (4 % = `400 000 EUR`) ist richtlinienwidrig (`.nein`).
    2. **VRRL Art. 24 Abs. 3–4 vs. CCD2 Art. 44 Abs. 1–2 (`ccd2Lage` ohne 4-%- oder 2-Mio.-EUR-Grenze):**
       Ein nationaler Sanktionsrahmen mit Verwaltungs-Geldbußen ohne 4-%- oder 2-Mio.-EUR-Mindesthöchstbetrag
       verfehlt VRRL Art. 24 Abs. 3–4 (`.nein`), genügt aber CCD2 Art. 44 Abs. 1–2 (`.ja`).
    3. **Anhang-Akt ohne eigene Sanktionsnorm (CPC Art. 9 Abs. 5 Satz 1, etwa DIRL/WKRL):**
       keine unionsrechtliche Sanktionsbefugnis (`.nein`). -/
theorem bruecke_art21_sanktions_dreiteilung_omnibus_vs_ccd2 :
    let ugpLage : UGP.CPCSanktionsLageArt13 :=
      { optionLage := ⟨true, .art6Bis9OderAnhangI, false, some false⟩
        jahresumsatzBetroffeneMSEur := some 10000000
        nationalerHoechstbetragEur := 100000
        konkreteGeldbusseEur := 50000 }
    let ccd2Lage : Verbraucherkredit.SanktionenFallArt44 :=
      { wirksamVerhaeltnismaessigAbschreckend := some true
        cpcGeldbusseVerwaltungsverfahren := true
        cpcGeldbusseGerichtsverfahren := false
        mindesthoechstbetragVierProzentOderZweiMioEur := false }
    let cpcOhneSanktion : SanktionsbefugnisLageArt9Abs5 :=
      { rahmen := ⟨.ja, .unmittelbarEigeneVerantwortung_a, some true, some true⟩
        anhangRechtsaktSiehtSanktionenVor := false
        nationalesRechtSiehtSanktionenVor := none
        sanktionWirksamAngemessenAbschreckend := some true }
    UGP.cpcHoechstbetragRichtlinienkonformArt13
      ⟨.cpcBussgeldbefugnisseBleibenUnberuehrt, .nurCpcGeldbussen⟩ ugpLage = .nein ∧
    Verbraucherkredit.sanktionsrahmenKonformVrrlArt24Abs3_4 ccd2Lage = .nein ∧
    Verbraucherkredit.sanktionsrahmenKonformArt44 ccd2Lage = .ja ∧
    unionsrechtlicheSanktionsbefugnisArt9Abs5Satz1 cpcOhneSanktion = .nein ∧
    art21SanktionsRegimeFuerAkt .ugp_2005_29 = some .omnibusVierProzentZweiMio ∧
    art21SanktionsRegimeFuerAkt .verbraucherkredit_2023_2225 = some .ccd2OhneMindestHoechstbetrag := by
  decide

/-- **Cross-Act-Brücke 3c (Fehlende unionsrechtliche CPC-Sanktionsbefugnis bei DIRL und WKRL —
    Art. 9 Abs. 4 Buchst. h, Abs. 5 CPC-VO i. V. m. Anhang Nr. 3 & Nr. 28, DIRL Art. 21 Abs. 1,
    WKRL Art. 19 Abs. 1):**
    Obwohl sowohl die Digitale-Inhalte-RL (EU) 2019/770 (Anhang Nr. 28) als auch die Warenkauf-RL
    (EU) 2019/771 (Anhang Nr. 3) vollständig im CPC-Anhang gelistet sind, enthalten beide Richtlinien
    keine unionsrechtliche Sanktionsnorm (`.keineUnionsSanktionImAnhangAkt`). Nach Art. 9 Abs. 5
    Satz 1 CPC-VO besteht daher für beide Richtlinien **keine** unionsrechtliche CPC-Sanktionsbefugnis
    (`.nein`), im Kontrast zu UGP-RL (Nr. 9) und VRRL (Nr. 20) (`.ja`); nach Art. 9 Abs. 5 Satz 2
    verbleibt lediglich ein etwaiges nationales Sanktionsregime (`.ja` / `.nein` / `.offen`). -/
theorem bruecke_sanktionsbefugnis_dirl_wkrl :
    let rOk : AusuebungsRahmenArt10 :=
      ⟨.ja, .unmittelbarEigeneVerantwortung_a, some true, some true⟩
    cpcAnhangStatus 20260912 .warenkauf_2019_771 = .direktVollInAnhang 3 ∧
    cpcAnhangStatus 20260912 .digitaleInhalte_2019_770 = .direktVollInAnhang 28 ∧
    art21SanktionsRegimeFuerAkt .warenkauf_2019_771 = some .keineUnionsSanktionImAnhangAkt ∧
    art21SanktionsRegimeFuerAkt .digitaleInhalte_2019_770 = some .keineUnionsSanktionImAnhangAkt ∧
    unionsrechtlicheSanktionsbefugnisFuerAnhangAkt 20260912 rOk .warenkauf_2019_771 (some true) = .nein ∧
    unionsrechtlicheSanktionsbefugnisFuerAnhangAkt 20260912 rOk .digitaleInhalte_2019_770 (some true) = .nein ∧
    unionsrechtlicheSanktionsbefugnisFuerAnhangAkt 20260912 rOk .ugp_2005_29 (some true) = .ja ∧
    unionsrechtlicheSanktionsbefugnisFuerAnhangAkt 20260912 rOk .verbraucherrechte_2011_83 (some true) = .ja ∧
    sanktionsbefugnisGesamtArt9Abs5 ⟨rOk, false, some true, some true⟩ = .ja ∧
    sanktionsbefugnisGesamtArt9Abs5 ⟨rOk, false, some false, some true⟩ = .nein ∧
    sanktionsbefugnisGesamtArt9Abs5 ⟨rOk, false, none, some true⟩ = .offen := by
  decide

/-- **Cross-Act-Brücke 3b (Omnibus-Umsatzinformations-Paradox bei Art. 21 CPC-VO):**
    Bei koordinierten Art.-21-CPC-Bußgeldern nach UGP Art. 13 Abs. 3–4 (analog Klausel-RL Art. 8b
    Abs. 4–5 und VRRL Art. 24 Abs. 3–4) liegt die exakte Äquivalenzgrenze bei **50 000 000 EUR**
    Jahresumsatz:
    * Bei bekanntem Jahresumsatz von `1 000 000 EUR` genügt bereits ein nationaler Höchstbetrag von
      `40 000 EUR` (`true`), während bei fehlender Umsatzinformation `2 000 000 EUR` verlangt werden
      (`40 000 EUR` → `false`; `1 999 999 EUR` → `false`; `2 000 000 EUR` → `true`) — ein Faktor 50!
    * Zweiseitige Kante bei `50 000 000 EUR`: `1 999 999 EUR` scheitert (`false`), `2 000 000 EUR`
      genügt (`true`). -/
theorem bruecke_omnibus_umsatz_paradox_art21_cpc :
    UGP.mindestHoechstbetragKonformArt13Abs3Und4 (some 1000000) 40000 = true ∧
    UGP.mindestHoechstbetragKonformArt13Abs3Und4 (some 1000000) 39999 = false ∧
    UGP.mindestHoechstbetragKonformArt13Abs3Und4 none 40000 = false ∧
    UGP.mindestHoechstbetragKonformArt13Abs3Und4 none 1999999 = false ∧
    UGP.mindestHoechstbetragKonformArt13Abs3Und4 none 2000000 = true ∧
    UGP.mindestHoechstbetragKonformArt13Abs3Und4 (some 50000000) 1999999 = false ∧
    UGP.mindestHoechstbetragKonformArt13Abs3Und4 (some 50000000) 2000000 = true := by
  decide

end EuLawLean.CPC
