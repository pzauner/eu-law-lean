import EuLawLean.Interbankenentgelte.GeschaeftsregelnUndTrennung
import EuLawLean.PSD2.GeltungUndZugang
import EuLawLean.PSD2.SicherheitUndDurchsetzung
import EuLawLean.Geoblocking.ZahlungUndPassivverkauf
import EuLawLean.SEPA.GeltungUndIbanDiskriminierung
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen

/-!
# Interbankenentgelte-Verordnung (IFReg): Behörden, Sanktionen, Streitbeilegung, Überprüfung, Stichtage und Cross-Act-Brücken (Art. 13–15, 17–18 VO (EU) 2015/751)

Rechtsakte:
* Verordnung (EU) 2015/751 vom 29. April 2015 (`32015R0751`, ABl. L 123 vom 19. 5. 2015, S. 1),
  Kapitel IV (Art. 13–15, Art. 17–18) sowie ErwG 41–42.
* Cross-Act-Brücken gegen die im Repository formalisierten Nachbarrechtsakte:
  - **PSD2** (`EuLawLean.PSD2.GeltungUndZugang`, `EuLawLean.PSD2.SicherheitUndDurchsetzung`,
    `02015L2366-20250117`: Art. 62 Abs. 3–5 Surcharging i. V. m. Art. 115 Abs. 2 Anwendungsbeginn
    `20180113`, Art. 35 Abs. 2 Gruppen-Zahlungssysteme i. V. m. EuGH Rs. C-643/16 Tenor Nr. 1–2 und
    Rn. 64–69, Art. 114 UAbs. 2 Umleitung der PSD1-Verweise — Live-Brücke),
  - **Geoblocking-VO** (`EuLawLean.Geoblocking.ZahlungUndPassivverkauf`, `32018R0302`: Art. 5 Abs. 1
    Zahlungsnichtdiskriminierung und Art. 5 Abs. 3 Surcharging — Live-Brücke),
  - **SEPA-VO** (`EuLawLean.SEPA.GeltungUndIbanDiskriminierung`, `02012R0260-20240408`: Art. 1 Abs. 2
    Buchst. c Karten-Rückausnahme für direkte IBAN- oder BBAN-Zahlungen — Live-Brücke),
  - **Verbandsklagen-RL** (`EuLawLean.Verbandsklagen.GeltungUndEinrichtungen`, `02020L1828-20260802`:
    textlich belegte Abwesenheit der VO (EU) 2015/751 in Anhang I im Kontrast zu SEPA Nr. `(41)`,
    PSD2 Nr. `(54)` und Geoblocking Nr. `(63)` — Fakten- und Belegtiefeneinordnung `B2`, kein
    nicht-triviales Cross-Act-Ergebnis).

Systematische Befunde:
* **Art. 15 Abs. 1 vs. ErwG 41 (ADR-Abgrenzung innerhalb der IFReg):** Während ErwG 41 allgemein
  außergerichtliche Beschwerde- und Rechtsbehelfsverfahren für Streitigkeiten zwischen
  „Zahlungsdienstnutzern und Zahlungsdienstleistern“ erwähnt, beschränkt der operative Art. 15
  Abs. 1 die IFReg-spezifische Pflicht der Mitgliedstaaten ausdrücklich auf Streitigkeiten zwischen
  „Zahlungsempfängern und ihren Zahlungsdienstleistern“ (Händler gegen Acquirer; modelliert über
  `LesartAdrArt15Abs1`). Dies begründet für sich genommen noch keine allgemeine Rechtsschutzlücke
  für Verbraucher, da für vertragliche Verbraucherstreitigkeiten die **ADR-RL 2013/11/EU**
  (VKL Anhang I Nr. `(43)` zu Art. 13 ADR-RL) sowie die behördliche Aufsicht nach Art. 13 IFReg
  greifen.
* **Fehlen der VO (EU) 2015/751 in Anhang I der Verbandsklagen-RL (`02020L1828-20260802`, `B2`):**
  Obwohl die am selben Tag im selben Amtsblatt verkündete ELTIF-VO (EU) 2015/760 (Nr. `(51)`) sowie
  SEPA-VO (Nr. `(41)`), PSD2 (Nr. `(54)`) und Geoblocking-VO Art. 3–5 (Nr. `(63)`) in Anhang I
  gelistet sind, fehlt die IFReg vollständig — es besteht keine unmittelbare unionsrechtliche
  Verbandsklagebefugnis nach RL (EU) 2020/1828 für IFReg-Normen. Mittelbare Auffanginstrumente
  bestehen allerdings über **UGP-RL Art. 7** (Anhang I Nr. `(14)`) bei irreführender Unterlassung
  von Akzeptanzhinweisen (Art. 10 Abs. 4 IFReg), **ADR-RL 2013/11/EU** (Anhang I Nr. `(43)`), die
  nationale Ausdehnungsbefugnis nach ErwG 18 VKL sowie die Aufsicht nach Art. 13 IFReg.
* **EuGH *American Express I* (`62016CJ0304`, C-304/16) vs. *American Express II* (`62016CJ0643`,
  C-643/16, Tenor Nr. 1–2 und Rn. 64–69) vom 7. 2. 2018:** Ein Drei-Parteien-Kartenzahlverfahren mit
  nicht-emittierendem Co-Branding-Partner gilt nach Art. 1 Abs. 5 IFReg als Vier-Parteien-System
  (und unterliegt damit Kapitel II IFReg, Art. 7 IFReg und ab `20180113` dem Surcharging-Verbot nach
  Art. 62 Abs. 4 PSD2). Im Rahmen des **Art. 35 Abs. 2 PSD2** entscheidet hingegen eigenständig, ob
  alle beteiligten Zahlungsdienstleister des Systems (einschließlich eines etwaigen konzerninternen
  Lizenznehmers) **ausschließlich derselben Gruppe** angehören **und** ein gruppenfremder
  Co-Branding-Partner oder Vertreter weder selbst **Zahlungsdienstleister nach Art. 4 Nr. 11 PSD2**
  ist (C-643/16 Rn. 64) noch **Zahlungsdienste im System erbringt** (C-643/16 Tenor Nr. 1 und
  Rn. 64–69; ausdrückliche Verwerfung der Gleichlauf-These zwischen Art. 1 Abs. 5 IFReg und Art. 35
  Abs. 2 PSD2 in Rn. 66–68)!
* **Gestuftes Inkrafttreten (Art. 18 Abs. 2) & verzögerte Behörden- und Sanktionsmeldung (Art. 13
  Abs. 4, Art. 14 Abs. 2):** Art. 5 (Umgehungsverbot) und Art. 11 (Lenkungsregeln) galten ab
  `20150608`, die Entgeltdeckel (Art. 3–4), Art. 6 und Art. 12 ab `20151209`, während die
  Mitteilungsfristen für zuständige Behörden und Sanktionen erst am `20160609` (zusammen mit
  Art. 7–10) und für ADR-Stellen am `20170609` abliefen (historisch erledigt).

Lesarten:
* `LesartAdrArt15Abs1`: Kontrastiert den operativen Wortlaut des Art. 15 Abs. 1
  (`wortlautArt15NurZahlungsempfaenger`) mit dem weiteren Wortlaut des ErwG 41
  (`erwg41AlleZahlungsdienstnutzer`).

Modelliert:
* **Art. 13–15, 17–18:** Gestuftes Inkrafttreten aller Vorschriften und Auslaufen sämtlicher
  Übergangsfristen (`20150608`, `20151209`, `20160609`, `20161209`, `20170609`, `20181209`,
  `20190609`, `20201209`), zuständige Behörden und Umgehungsüberwachung (Art. 13), Sanktionspflicht
  (Art. 14), außergerichtliche Streitbeilegung mit ErwG-41-Kontrast (Art. 15) sowie Überprüfungs-
  und Berichtstermin der Kommission (Art. 17).
* **Drei Live-Cross-Act-Brücken** gegen `EuLawLean.PSD2`, `EuLawLean.Geoblocking` und
  `EuLawLean.SEPA` (mit bewiesenen Kohärenz-, Asymmetrie- und Partitionssätzen) sowie eine
  **textlich belegte Anhang-I-Brücke (`B2`)** gegen `EuLawLean.Verbandsklagen` (`02020L1828-20260802`).

Nicht modelliert:
* Nationale Bußgeldhöhen und nationale Verwaltungsverfahren nach Art. 13–14 (nationales Recht).
* Einzelne wirtschaftliche Bewertungskriterien des Kommissionsberichts vom Juni 2020 nach Art. 17
  Buchst. a–k.
-/

namespace EuLawLean.Interbankenentgelte

open EuLawLean

/-! ## Gesetzliche Fristen und Stichtage (Art. 13–15, Art. 17–18) -/

/-- Mitteilungsfrist für zuständige Behörden (Art. 13 Abs. 4) und Sanktionsvorschriften
    (Art. 14 Abs. 2): **bis zum 9. Juni 2016**. -/
def fristMeldungBehoerdenUndSanktionen : DatumZahl := 20160609

/-- Mitteilungsfrist für außergerichtliche Streitbeilegungsstellen (Art. 15 Abs. 2):
    **bis zum 9. Juni 2017**. -/
def fristMeldungAdrStellen : DatumZahl := 20170609

/-- Vorlagefrist für den Überprüfungsbericht der Kommission (Art. 17): **bis zum 9. Juni 2019**. -/
def fristKommissionsberichtArt17 : DatumZahl := 20190609

/-! ## Wörtliche Zitate (`32015R0751` Art. 13–15, 17–18, ErwG 41 sowie Cross-Act-Referenzen) -/

def erwg41 : Zitat := zitat "32015R0751" "ErwG 41"
  "Um den Rechtsschutz bei fehlerhafter Anwendung dieser Verordnung oder bei Streitigkeiten \
  zwischen Zahlungsdienstnutzern und Zahlungsdienstleistern zu gewährleisten, sollten die \
  Mitgliedstaaten angemessene und wirksame außergerichtliche Beschwerde- und Rechtsbehelfsverfahren \
  schaffen oder gleichwertige Maßnahmen ergreifen. Die Mitgliedstaaten sollten festlegen, welche \
  Sanktionen bei einem Verstoß gegen diese Verordnung zu verhängen sind, und sicherstellen, dass \
  diese Sanktionen wirksam, verhältnismäßig und abschreckend sind und auch tatsächlich verhängt \
  werden."

def art13_1_6 : Zitat := zitat "32015R0751" "Art. 13 Abs. 1–6"
  "Die Mitgliedstaaten benennen die zuständigen Behörden, die befugt sind, die Durchsetzung dieser \
  Verordnung sicherzustellen, und mit den entsprechenden Untersuchungs- und Vollstreckungsbefugnissen \
  ausgestattet sind."

def art13_4_6 : Zitat := zitat "32015R0751" "Art. 13 Abs. 4–6"
  "Die Mitgliedstaaten teilen der Kommission bis zum 9. Juni 2016 mit, welche zuständigen Behörden \
  sie benannt haben. Sie teilen der Kommission umgehend jede nachfolgende, diese Behörden \
  betreffende Änderung mit. (5) Zur Wahrnehmung ihrer Aufgaben verfügen die nach Absatz 1 benannten \
  zuständigen Behörden über angemessene Ressourcen. (6) Die Mitgliedstaaten verlangen von den \
  zuständigen Behörden, dass sie die Einhaltung dieser Verordnung wirksam überwachen — auch um \
  jegliche Versuche der Zahlungsdienstleister, diese Verordnung zu umgehen, zu verhindern — und \
  alle notwendigen Maßnahmen treffen, um die Einhaltung sicherzustellen."

def art14_1_2 : Zitat := zitat "32015R0751" "Art. 14 Abs. 1–2"
  "Die Mitgliedstaaten legen Vorschriften über Sanktionen fest, die bei Verstößen gegen diese \
  Verordnung zu verhängen sind, und treffen alle erforderlichen Vorkehrungen für ihre Anwendung. \
  (2) Die Mitgliedstaaten teilen der Kommission diese Vorschriften bis zum 9. Juni 2016 mit und \
  melden ihr nachfolgende Änderungen unverzüglich."

def art15_1_2 : Zitat := zitat "32015R0751" "Art. 15 Abs. 1–2"
  "Die Mitgliedstaaten gewährleisten und fördern angemessene und wirksame außergerichtliche \
  Beschwerde- und Rechtsbehelfsverfahren oder treffen gleichwertige Vorkehrungen für die Beilegung \
  etwaiger aus dieser Verordnung erwachsender Streitigkeiten zwischen Zahlungsempfängern und ihren \
  Zahlungsdienstleistern. Für diese Zwecke werden von den Mitgliedstaaten bestehende Einrichtungen \
  benannt, soweit dies angebracht ist, oder neue Einrichtungen geschaffen. Diese Einrichtungen sind \
  von den Parteien unabhängig. (2) Die Mitgliedstaaten teilen der Kommission bis zum 9. Juni 2017 \
  mit, welche Einrichtungen sie benannt haben. Sie teilen der Kommission umgehend jede nachfolgende, \
  diese Einrichtungen betreffende Änderung mit."

def art17_einleitung : Zitat := zitat "32015R0751" "Art. 17"
  "Die Kommission legt dem Europäischen Parlament und dem Rat bis 9. Juni 2019 einen Bericht über \
  die Anwendung dieser Verordnung vor."

def art18_1_2 : Zitat := zitat "32015R0751" "Art. 18 Abs. 1–2"
  "Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft. (2) Sie gilt ab dem 8. Juni 2015 mit Ausnahme der Artikel 3, 4, 6 \
  und 12, die ab dem 9. Dezember 2015 gelten, und der Artikel 7, 8, 9 und 10, die ab dem 9. Juni \
  2016 gelten."

def psd2_art35_2_zitat : Zitat := zitat "02015L2366-20250117" "Art. 35 Abs. 2"
  "Absatz 1 gilt nicht für Zahlungssysteme, die ausschließlich aus Zahlungsdienstleistern einer \
  Gruppe bestehen."

def psd2_art114_umleitung : Zitat := zitat "02015L2366-20250117" "Art. 114"
  "Die Richtlinie 2007/64/EG wird mit Wirkung vom 13. Januar 2018 aufgehoben. Bezugnahmen auf die \
  aufgehobene Richtlinie gelten als Bezugnahmen auf die vorliegende Richtlinie und sind nach \
  Maßgabe der Entsprechungstabelle in Anhang II der vorliegenden Richtlinie zu lesen."

def vkl_anhangI_nr14_ugp : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (14)"
  "Richtlinie 2005/29/EG des Europäischen Parlaments und des Rates vom 11. Mai 2005 über unlautere \
  Geschäftspraktiken im binnenmarktinternen Geschäftsverkehr zwischen Unternehmen und Verbrauchern \
  und zur Änderung der Richtlinie 84/450/EWG des Rates, der Richtlinien 97/7/EG, 98/27/EG und \
  2002/65/EG des Europäischen Parlaments und des Rates sowie der Verordnung (EG) Nr. 2006/2004 des \
  Europäischen Parlaments und des Rates (Richtlinie über unlautere Geschäftspraktiken) (ABl. L 149 \
  vom 11.6.2005, S. 22)."

def vkl_anhangI_nr41_sepa : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (41)"
  "Verordnung (EU) Nr. 260/2012 des Europäischen Parlaments und des Rates vom 14. März 2012 zur \
  Festlegung der technischen Vorschriften und der Geschäftsanforderungen für Überweisungen und \
  Lastschriften in Euro und zur Änderung der Verordnung (EG) Nr. 924/2009 (ABl. L 94 vom \
  30.3.2012, S. 22)."

def vkl_anhangI_nr43_adr : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (43)"
  "Richtlinie 2013/11/EU des Europäischen Parlaments und des Rates vom 21. Mai 2013 über die \
  alternative Beilegung verbraucherrechtlicher Streitigkeiten und zur Änderung der Verordnung \
  (EG) Nr. 2006/2004 und der Richtlinie 2009/22/EG (Richtlinie über alternative Streitbeilegung in \
  Verbraucherangelegenheiten) (ABl. L 165 vom 18.6.2013, S. 63): Artikel 13."

def vkl_anhangI_nr54_psd2 : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (54)"
  "Richtlinie (EU) 2015/2366 des Europäischen Parlaments und des Rates vom 25. November 2015 über \
  Zahlungsdienste im Binnenmarkt, zur Änderung der Richtlinien 2002/65/EG, 2009/110/EG, \
  2013/36/EU und der Verordnung (EU) Nr. 1093/2010 sowie zur Aufhebung der Richtlinie 2007/64/EG \
  (ABl. L 337 vom 23.12.2015, S. 35)."

/-! ## Gestuftes Inkrafttreten und zeitliche Geltung der einzelnen Artikel (Art. 18 Abs. 2) -/

/-- Regelungsgruppen für das gestufte Inkrafttreten nach Art. 18 Abs. 2. -/
inductive ArtikelGruppeArt18 where
  /-- Allgemeiner Geltungsbeginn **8. Juni 2015** (`20150608`): Art. 1, 2, 5, 11, 13, 14, 15, 16,
      17 und 18. -/
  | allgemeinArt1_2_5_11_13Bis18
  /-- Geltungsbeginn **9. Dezember 2015** (`20151209`): Art. 3 (Debit-Obergrenze), Art. 4
      (Kredit-Obergrenze), Art. 6 (Lizenzvergabe) und Art. 12 (Einzeltransaktionsinfo). -/
  | obergrenzenLizenzInfoArt3_4_6_12
  /-- Geltungsbeginn **9. Juni 2016** (`20160609`): Art. 7 (Trennung), Art. 8 (Co-Badging),
      Art. 9 (Unblending) und Art. 10 (HACR). -/
  | trennungUndMarktregelnArt7Bis10
deriving DecidableEq, Repr

/-- Geltungsbeginn der jeweiligen Artikelgruppe nach Art. 18 Abs. 2. -/
def geltungsbeginnArt18 : ArtikelGruppeArt18 → DatumZahl
  | .allgemeinArt1_2_5_11_13Bis18 => stichtagInkrafttreten
  | .obergrenzenLizenzInfoArt3_4_6_12 => stichtagKapitelIIUndArt6_12
  | .trennungUndMarktregelnArt7Bis10 => stichtagArt7Bis10

/-- Prüft nach Art. 18 Abs. 2, ob eine Artikelgruppe am `stichtag` bereits anwendbar ist. -/
def artikelGruppeGiltAm (g : ArtikelGruppeArt18) (stichtag : DatumZahl) : Bool :=
  stichtag ≥ geltungsbeginnArt18 g

/-! ## Zuständige Behörden (Art. 13), Sanktionen (Art. 14) und ADR-Asymmetrie (Art. 15 vs. ErwG 41) -/

/-- Konformitätsprüfung der nationalen Durchsetzungsarchitektur nach Art. 13–14 (einschl.
    ErwG 41: wirksame, verhältnismäßige und abschreckende Sanktionen). -/
structure NationaleDurchsetzungArt13_14 where
  /-- Art. 13 Abs. 1, 5, 6: Zuständige Behörde(n) mit Untersuchungs- und Vollstreckungsbefugnissen,
      angemessenen Ressourcen und wirksamer Umgehungsüberwachung benannt? -/
  behoerdenMitBefugnissenUndRessourcenBenannt : Option Bool
  /-- Art. 13 Abs. 4: Mitteilung an die Kommission erfolgt? (Datum `YYYYMMDD`, Frist `20160609`.) -/
  meldungBehoerdenDatum : Option DatumZahl
  /-- Art. 14 Abs. 1 & ErwG 41: Wirksame, verhältnismäßige und abschreckende Sanktionen
      festgelegt und angewendet? -/
  sanktionenWirksamVerhaeltnismaessigAbschreckend : Option Bool
  /-- Art. 14 Abs. 2: Mitteilung der Sanktionsvorschriften an die Kommission erfolgt? -/
  meldungSanktionenDatum : Option DatumZahl
deriving DecidableEq, Repr

/-- Art. 13 Abs. 1–6 und Art. 14 Abs. 1–2: Erfüllt der Mitgliedstaat seine Benennungs-,
    Sanktions- und fristgerechten Mitteilungspflichten? -/
def nationaleDurchsetzungKonformArt13_14 (d : NationaleDurchsetzungArt13_14) : Ergebnis :=
  let meldungOk : Bool :=
    match d.meldungBehoerdenDatum, d.meldungSanktionenDatum with
    | some d1, some d2 =>
      d1 ≤ fristMeldungBehoerdenUndSanktionen && d2 ≤ fristMeldungBehoerdenUndSanktionen
    | _, _ => false
  ergebnisUnd (vonBool meldungOk)
    (ergebnisUnd (vonOption d.behoerdenMitBefugnissenUndRessourcenBenannt)
      (vonOption d.sanktionenWirksamVerhaeltnismaessigAbschreckend))

/-- Beteiligte Parteien einer Streitigkeit aus der IFReg zur Prüfung des Zugangs zu
    außergerichtlichen Streitbeilegungsverfahren nach Art. 15 Abs. 1. -/
inductive StreitparteienArt15 where
  /-- Zahlungsempfänger (Händler) gegen seinen Zahlungsdienstleister (Acquirer) — ausdrücklich
      in Art. 15 Abs. 1 erfasst. -/
  | zahlungsempfaengerGegenZdl
  /-- Zahler bzw. Verbraucher gegen seinen Zahlungsdienstleister (Emittent, z. B. Verstoß gegen
      Art. 8 Abs. 2) — in ErwG 41 genannt („Zahlungsdienstnutzer“), im operativen Art. 15 Abs. 1
      hingegen NICHT genannt! -/
  | zahlerVerbraucherGegenZdl
  /-- Zahler bzw. Verbraucher gegen Zahlungsempfänger (Händler, z. B. Verstoß gegen Art. 8 Abs. 6
      Überschreibungsrecht oder Art. 10 Abs. 4 Hinweispflicht). -/
  | zahlerVerbraucherGegenZahlungsempfaenger
deriving DecidableEq, Repr

/-- Explizite Lesarten zum Spannungsverhältnis zwischen dem operativen Wortlaut des **Art. 15
    Abs. 1** („Streitigkeiten zwischen Zahlungsempfängern und ihren Zahlungsdienstleistern“) und
    **ErwG 41** („Streitigkeiten zwischen Zahlungsdienstnutzern und Zahlungsdienstleistern“). -/
inductive LesartAdrArt15Abs1 where
  /-- Wortlaut des operativen Art. 15 Abs. 1: Nur Streitigkeiten zwischen Zahlungsempfängern und
      ihren Zahlungsdienstleistern. -/
  | wortlautArt15NurZahlungsempfaenger
  /-- Erweiterte Lesart nach ErwG 41: Alle Streitigkeiten zwischen Zahlungsdienstnutzern (also
      auch Zahlern/Verbrauchern) und ihren Zahlungsdienstleistern. -/
  | erwg41AlleZahlungsdienstnutzer
deriving DecidableEq, Repr

/-- Art. 15 Abs. 1: Verpflichtet die IFReg die Mitgliedstaaten zur Bereitstellung eines
    außergerichtlichen Streitbeilegungsverfahrens (ADR) für diese Parteienkonstellation? -/
def adrPflichtArt15Abs1 (l : LesartAdrArt15Abs1) : StreitparteienArt15 → Bool
  | .zahlungsempfaengerGegenZdl => true
  | .zahlerVerbraucherGegenZdl =>
    match l with
    | .wortlautArt15NurZahlungsempfaenger => false
    | .erwg41AlleZahlungsdienstnutzer => true
  | .zahlerVerbraucherGegenZahlungsempfaenger => false

/-! ## Live-Cross-Act-Brücke 1: IFReg × PSD2 (`EuLawLean.PSD2`, Art. 62 Abs. 3–5 & Art. 35 Abs. 2) -/

/-- Übersetzt eine IFReg-Geltungsanfrage samt Aufschlag (`entgeltCent`), direkten Händlerkosten
    (`direkteKostenCent`) und nationaler Option nach Art. 62 Abs. 5 PSD2 live in eine
    **`EuLawLean.PSD2.SurchargingAnfrageArt62`** zur direkten Prüfung über
    `EuLawLean.PSD2.surchargingZulaessigArt62`!
    * **Zeitliche Grenze nach Art. 115 Abs. 2 PSD2 (`EuLawLean.PSD2.stichtagAnwendungPsd2Art115`,
      `20180113`):** Vor dem `13. Januar 2018` war Art. 62 Abs. 3–5 PSD2 noch nicht anwendbar
      (maßgeblich war Art. 52 Abs. 3 PSD1 mit abweichendem Mitgliedstaaten-Wahlrecht) → `none`.
    * **Two-Leg EU + Kapitel II gilt (`.ja`, ab `20180113`):** → `.karteReguliertIfregKapII`
      (absolutes unionsweites Surcharging-Verbot nach Art. 62 Abs. 4 PSD2!).
    * **Two-Leg EU + Kapitel II gilt NICHT (`.nein` — z. B. Firmenkarte oder echtes
      Drei-Parteien-System, ab `20180113`):** → `.karteAusserhalbIfregKapII` (Art. 62 Abs. 4 greift
      nicht; Direktkostendeckel nach Art. 62 Abs. 3 Satz 2 und MS-Option nach Art. 62 Abs. 5
      greifen!).
    * **One-Leg (Drittlands-Emittent oder Drittlands-Acquirer, ab `20180113`):** →
      `.nurEinZdlInUnionOneLeg` + `.karteAusserhalbIfregKapII` (deklaratorischer Ausschluss von
      Art. 62 Abs. 4 nach Art. 2 Abs. 4 PSD2; Art. 62 Abs. 3 Satz 2 und Abs. 5 bleiben anwendbar!). -/
def zuPsd2SurchargingAnfrage (l : LesartDreiParteienGleichstellung)
    (a : GeltungsAnfrageIFReg) (waehrung : EuLawLean.PSD2.WaehrungsKategorie)
    (entgeltCent direkteKostenCent : Eurocent)
    (msVerbotArt62Abs5 : Option Bool) : Option EuLawLean.PSD2.SurchargingAnfrageArt62 :=
  if a.stichtag < EuLawLean.PSD2.stichtagAnwendungPsd2Art115 then
    none
  else
    let standort : EuLawLean.PSD2.ZdlStandortKonstellation :=
      match a.emittentStaat.istEU, a.acquirerStaat.istEU with
      | true, true => .beideZdlInUnion
      | true, false | false, true => .nurEinZdlInUnionOneLeg
      | false, false => .keinZdlInUnion
    match kapitelIIAnwendbar l a with
    | .ja =>
      some
        { standort := standort
          waehrung := waehrung
          instrument := .karteReguliertIfregKapII
          entgeltCent := entgeltCent
          direkteKostenCent := direkteKostenCent
          msVerbotArt62Abs5 := msVerbotArt62Abs5 }
    | .nein =>
      some
        { standort := standort
          waehrung := waehrung
          instrument := .karteAusserhalbIfregKapII
          entgeltCent := entgeltCent
          direkteKostenCent := direkteKostenCent
          msVerbotArt62Abs5 := msVerbotArt62Abs5 }
    | .offen => none

/-- Bewertet über die Live-Cross-Act-Brücke zu **`EuLawLean.PSD2.surchargingZulaessigArt62`**, ob
    der Zahlungsempfänger für eine bestimmte IFReg-Kartentransaktion einen Aufschlag (Surcharge)
    erheben darf.
    * Vor dem Anwendungsbeginn der PSD2 am **13. Januar 2018** (`Art. 115 Abs. 2 PSD2`,
      `EuLawLean.PSD2.stichtagAnwendungPsd2Art115`) leitet diese PSD2-Brücke aus Art. 62 Abs. 4 PSD2
      kein Surcharging-Verbot ab, sondern liefert ehrlich `.offen` (vor `20180113` galt Art. 52
      Abs. 3 PSD1).
    * Bleibt die IFReg-Kapitel-II-Einstufung `.offen`, wird ebenfalls ehrlich `.offen` geliefert. -/
def surchargingNachPsd2FuerIfregKarte (l : LesartDreiParteienGleichstellung)
    (a : GeltungsAnfrageIFReg) (waehrung : EuLawLean.PSD2.WaehrungsKategorie)
    (entgeltCent direkteKostenCent : Eurocent)
    (msVerbotArt62Abs5 : Option Bool) : Ergebnis :=
  if a.stichtag < EuLawLean.PSD2.stichtagAnwendungPsd2Art115 then
    .offen
  else
    match zuPsd2SurchargingAnfrage l a waehrung entgeltCent direkteKostenCent msVerbotArt62Abs5 with
    | some q => EuLawLean.PSD2.surchargingZulaessigArt62 q
    | none => .offen

/-- **Art. 35 Abs. 2 PSD2 (`02015L2366-20250117`) i. V. m. EuGH *American Express II*
    (Rs. C-643/16 vom 7. 2. 2018, `62016CJ0643`, Tenor Nr. 1–2 und Rn. 64–69):**
    Behält ein Kartenzahlverfahren die Gruppen-Ausnahme des Art. 35 Abs. 2 PSD2 von den
    Systemzugangspflichten des Art. 35 Abs. 1 PSD2?
    * **Tatsachenparameter:**
      1. `alleBeteiligtenZdlInSelberGruppe : Option Bool` — Gehören sämtliche im Verfahren
         beteiligten Zahlungsdienstleister (einschließlich einer etwaigen lizenzierten Emissions-
         oder Acquiring-Bank!) ausschließlich derselben Gruppe an (Art. 35 Abs. 2 PSD2)?
      2. `partnerIstZdlNachPsd2 : Option Bool` — Ist der gruppenfremde Co-Branding-Partner oder
         Vertreter/Agent selbst ein Zahlungsdienstleister i. S. d. Art. 4 Nr. 11 PSD2?
      3. `partnerErbringtZahlungsdiensteImSystem : Option Bool` — Erbringt der Co-Branding-Partner
         oder Vertreter/Agent im Rahmen des Verfahrens Zahlungsdienste (C-643/16 Tenor Nr. 1)?
    * **Vier-Parteien-System:** `.nein` (offenes Mehr-Banken-System außerhalb der Gruppenausnahme).
    * **Reines Drei-Parteien-System** und **Drei-Parteien-System mit Lizenznehmer:** Maßgeblich ist
      unmittelbar Art. 35 Abs. 2 PSD2 (`alleBeteiligtenZdlInSelberGruppe`). Auch ein lizenziertes
      Drei-Parteien-System behält die Ausnahme (`.ja`), wenn der Lizenznehmer eine rechtlich
      eigenständige Bank **derselben Gruppe** ist und alle beteiligten ZDL dieser Gruppe angehören;
      bei einem gruppenfremden Lizenznehmer (`some false`) entfällt sie (`.nein`), bei ungeklärter
      Gruppenzugehörigkeit (`none`) liefert das Modell ehrlich `.offen`.
    * **Drei-Parteien-System mit Co-Branding-Partner oder Vertreter/Agent** (C-643/16 Tenor Nr. 1
      und Rn. 64–69): Die Ausnahme bleibt **nur** erhalten (`.ja`), wenn (i) alle beteiligten ZDL
      des Systems derselben Gruppe angehören (`some true`), (ii) der gruppenfremde Partner oder
      Vertreter **kein** ZDL nach Art. 4 Nr. 11 PSD2 ist (`some false`; andernfalls `.nein` nach
      Rn. 64, selbst ohne eigene Zahlungsdiensteerbringung im System) **und** (iii) er im System
      **keine Zahlungsdienste erbringt** (`some false`; andernfalls `.nein` nach Tenor Nr. 1). Ist
      ein Ausschlussgrund erfüllt, dominiert `.nein`; fehlt bei offenem Ausschluss eine der
      entscheidenden Tatsachen (`none`), ergibt die dreiwertige Verknüpfung ehrlich `.offen`. -/
def behaeltPsd2Art35GruppenAusnahmeNachC643_16
    (verfahren : KartenzahlverfahrenTyp)
    (alleBeteiligtenZdlInSelberGruppe : Option Bool)
    (partnerIstZdlNachPsd2 : Option Bool)
    (partnerErbringtZahlungsdiensteImSystem : Option Bool) : Ergebnis :=
  let gruppeOk := vonOption alleBeteiligtenZdlInSelberGruppe
  match verfahren with
  | .vierParteien => .nein
  | .dreiParteienRein => gruppeOk
  | .dreiParteienMitLizenznehmer => gruppeOk
  | .dreiParteienMitCoBrandingPartner _ | .dreiParteienMitVertreter _ =>
    let partnerKeinZdl := ergebnisNicht (vonOption partnerIstZdlNachPsd2)
    let partnerKeineZdImSystem := ergebnisNicht (vonOption partnerErbringtZahlungsdiensteImSystem)
    ergebnisUnd gruppeOk (ergebnisUnd partnerKeinZdl partnerKeineZdImSystem)

/-! ## Live-Cross-Act-Brücke 2: IFReg × Geoblocking-VO (`EuLawLean.Geoblocking`, Art. 5 Abs. 1 & 3) -/

/-- Übersetzt einen `Interbankenentgelte.Staat` verlustfrei in `EuLawLean.Geoblocking.Staat`. -/
def Staat.zuGeoblocking : Staat → EuLawLean.Geoblocking.Staat
  | .mitgliedstaat m => .mitgliedstaat m
  | .drittstaat c => .drittstaat c

/-- Übersetzt einen `Interbankenentgelte.Staat` verlustfrei in `EuLawLean.SEPA.Staat`. -/
def Staat.zuSepa : Staat → EuLawLean.SEPA.Staat
  | .mitgliedstaat m => .mitgliedstaat m
  | .drittstaat c => .drittstaat c

/-- Prüft im Live-Zusammenspiel von **Art. 10 Abs. 1–3 IFReg** und **Art. 5 Abs. 1 Geoblocking-VO
    (`EuLawLean.Geoblocking.zahlungsdiskriminierungVerbotenArt5Abs1`)**, ob die Ablehnung einer
    EU-Karte durch einen Händler zulässig ist:
    * Liefert paarweise `(hacrPflichtIFReg, geoblockingVerbotArt5Abs1)`. -/
def pruefeKartenAblehnungIfregUndGeoblocking
    (hacr : HacrRegelAnfrageArt10)
    (kundenStaat anbieterStaat kartenAusstellungsStaat : Staat)
    (authentifizierungPsd2Erfuellt : Option Bool)
    (akzeptierteWaehrung : Bool) : Ergebnis × Ergebnis :=
  let gleicheMarkeUndKategorie :=
    hacr.akzeptierteMarke == hacr.weitereKarteMarke &&
      hacr.akzeptierteKartenArt == hacr.weitereKartenArt
  let geoGeltung : EuLawLean.Geoblocking.GeltungsAnfrage :=
    { taetigkeit := .allgemeineWareOderDienstleistung
      kundenKategorie := .verbraucher kundenStaat.zuGeoblocking kundenStaat.zuGeoblocking
      erwerbInnerhalbDerUnion := kundenStaat.istEU
      verwendungszweck := .ausschliesslichEndnutzung
      anbieterSitz := anbieterStaat.zuGeoblocking
      reinInlaendischerSachverhalt := false
      stichtag := hacr.stichtag }
  let geoAnfrage : EuLawLean.Geoblocking.ZahlungsAnfrageArt5 :=
    { geltung := geoGeltung
      zahlungsart := .kartengebunden
      akzeptierteMethodeMarkeUndKategorie := gleicheMarkeUndKategorie
      authentifizierungPsd2Erfuellt := authentifizierungPsd2Erfuellt
      akzeptierteWaehrung := akzeptierteWaehrung
      unterschiedlicheZahlungsbedingungen := true
      grund := .ausstellungsortZahlungsinstrument kartenAusstellungsStaat.zuGeoblocking }
  (hacrVerpflichtungZulaessigArt10 hacr,
    EuLawLean.Geoblocking.zahlungsdiskriminierungVerbotenArt5Abs1 .wortlautAusschliesslich
      geoAnfrage)

/-! ## Live-Cross-Act-Brücke 3: IFReg × SEPA-VO (`EuLawLean.SEPA`, Art. 2 Nr. 20 IFReg × Art. 1 Abs. 2 Buchst. c SEPA-VO) -/

/-- Prüft gleichzeitig **Art. 1 Abs. 1 i. V. m. Art. 2 Nr. 20 IFReg** und **Art. 1 Abs. 1–2
    Buchst. c SEPA-VO (`EuLawLean.SEPA.verordnungAnwendbar`)** für einen auf Euro lautenden
    Kartenzahlungsvorgang zwischen zwei EU-ZDL:
    * `nurDirekteBbanIbanLastschrift = false` (Standard-Kartenzahlung über Kartenzahlverfahren):
      IFReg = `.ja`, SEPA-VO = `.nein`.
    * `nurDirekteBbanIbanLastschrift = true` (z. B. ELV am POS — Karte erzeugt nur Daten für
      direkte IBAN- oder BBAN-Lastschrift): IFReg = `.nein`, SEPA-VO = `.ja`! -/
def abgrenzungIfregVsSepa (emittentStaat acquirerStaat : Staat)
    (nurDirekteBbanIbanLastschrift : Bool) (stichtag : DatumZahl) : Ergebnis × Ergebnis :=
  let ifregAnfrage : GeltungsAnfrageIFReg :=
    { emittentStaat := emittentStaat
      acquirerStaat := acquirerStaat
      verkaufsstelleStaat := acquirerStaat
      istKartengebundenerVorgangKeinSepa := !nurDirekteBbanIbanLastschrift
      begrenztesInstrument := .keines
      verfahren := .vierParteien
      transaktion := .verbraucherDebitkarte
      stichtag := stichtag }
  let sepaAnfrage : EuLawLean.SEPA.GeltungsAnfrageSEPA :=
    { waehrung := .euro
      zahlungsart := .lastschrift
      zdlSitz := .zweiZdl emittentStaat.zuSepa acquirerStaat.zuSepa
      ausnahme := .zahlungskarte (some nurDirekteBbanIbanLastschrift) }
  (verordnungAllgemeinAnwendbar ifregAnfrage, EuLawLean.SEPA.verordnungAnwendbar sepaAnfrage)

/-! ## Textlich belegte Brücke 4 (`B2`): IFReg × Verbandsklagen-RL (`EuLawLean.Verbandsklagen`, Anhang I `02020L1828-20260802`) -/

/-- Dokumentierter Anhang-I-Status der VO (EU) 2015/751 in der konsolidierten Verbandsklagen-RL
    (`02020L1828-20260802`, geprüft gegen den amtlichen Extrakt): VO (EU) 2015/751 ist **nicht** in
    Anhang I gelistet (`.nichtInAnhangI`), anders als SEPA-VO (Nr. `(41)`), PSD2 (Nr. `(54)`),
    Geoblocking-VO Art. 3–5 (Nr. `(63)`), UGP-RL (Nr. `(14)`) und ADR-RL Art. 13 (Nr. `(43)`).
    **Belegtiefeneinordnung (`B2`):** Diese Konstante bildet die textlich belegte Abwesenheit von
    `32015R0751` in Anhang I ab; der zugehörige Lean-Satz ist kein nicht-triviales
    Cross-Act-Beweisergebnis (`B1`), sondern eine dokumentierte `B2`-Referenz auf den Extrakt. -/
def ifregStatusInVerbandsklagenAnhangI : EuLawLean.Verbandsklagen.AnhangIStatus :=
  .nichtInAnhangI

/-! ## Beweise: Stichtagsstaffelung, ADR-Divergenz und Cross-Act-Brücken -/

/-- **Art. 18 Abs. 2 (Vollständige zweiseitige Stichtagskanten aller drei Geltungsstufen):**
    * Stufe 1 (`20150608`): Art. 1, 2, 5, 11, 13–18 (`20150607` → `false`, `20150608` → `true`).
    * Stufe 2 (`20151209`): Art. 3, 4, 6, 12 (`20151208` → `false`, `20151209` → `true`).
    * Stufe 3 (`20160609`): Art. 7, 8, 9, 10 (`20160608` → `false`, `20160609` → `true`). -/
theorem art18_abs2_gestuftes_inkrafttreten_kanten :
    artikelGruppeGiltAm .allgemeinArt1_2_5_11_13Bis18 20150607 = false ∧
    artikelGruppeGiltAm .allgemeinArt1_2_5_11_13Bis18 20150608 = true ∧
    artikelGruppeGiltAm .obergrenzenLizenzInfoArt3_4_6_12 20151208 = false ∧
    artikelGruppeGiltAm .obergrenzenLizenzInfoArt3_4_6_12 20151209 = true ∧
    artikelGruppeGiltAm .trennungUndMarktregelnArt7Bis10 20160608 = false ∧
    artikelGruppeGiltAm .trennungUndMarktregelnArt7Bis10 20160609 = true := by
  decide

/-- Art. 13–14: Zweiseitige Mitteilungsfrist-Kante (`20160609` vs. `20160610`) sowie ehrliches
    `.offen` bei ungeklärter Wirksamkeit nationaler Sanktionen. -/
theorem art13_14_durchsetzung_und_meldefrist_kante :
    nationaleDurchsetzungKonformArt13_14 ⟨some true, some 20160609, some true, some 20160609⟩ = .ja ∧
    nationaleDurchsetzungKonformArt13_14 ⟨some true, some 20160610, some true, some 20160609⟩ = .nein ∧
    nationaleDurchsetzungKonformArt13_14 ⟨some true, some 20160609, none, some 20160609⟩ = .offen := by
  decide

/-- **Befundsatz zu Art. 15 Abs. 1 vs. ErwG 41 (ADR-Rechtsschutzlücke zulasten von Verbrauchern):**
    1. Für Streitigkeiten zwischen Zahlungsempfängern (Händlern) und ihren ZDL (Acquirern) greift
       Art. 15 Abs. 1 unter beiden Lesarten (`true`).
    2. Für Streitigkeiten zwischen **Zahlern/Verbrauchern und ihrem ZDL** besteht eine echte
       Normtext-vs.-Erwägungsgrund-Divergenz: der operative Art. 15 Abs. 1 schließt sie aus
       (`false`), während ErwG 41 sie einbezieht (`true`).
    3. Für Streitigkeiten zwischen **Verbrauchern und Händlern** (z. B. POS-Überschreibungsrecht
       nach Art. 8 Abs. 6 oder fehlender Akzeptanzhinweis nach Art. 10 Abs. 4) greift Art. 15
       Abs. 1 unter keiner Lesart (`false`)! -/
theorem art15_abs1_vs_erwg41_adr_asymmetrie :
    adrPflichtArt15Abs1 .wortlautArt15NurZahlungsempfaenger .zahlungsempfaengerGegenZdl = true ∧
    adrPflichtArt15Abs1 .erwg41AlleZahlungsdienstnutzer .zahlungsempfaengerGegenZdl = true ∧
    adrPflichtArt15Abs1 .wortlautArt15NurZahlungsempfaenger .zahlerVerbraucherGegenZdl = false ∧
    adrPflichtArt15Abs1 .erwg41AlleZahlungsdienstnutzer .zahlerVerbraucherGegenZdl = true ∧
    adrPflichtArt15Abs1 .wortlautArt15NurZahlungsempfaenger .zahlerVerbraucherGegenZahlungsempfaenger = false ∧
    adrPflichtArt15Abs1 .erwg41AlleZahlungsdienstnutzer .zahlerVerbraucherGegenZahlungsempfaenger = false := by
  decide

/-- **Live-Cross-Act-Brücke 1 (IFReg Art. 1–4 × PSD2 Art. 62 Abs. 3–5, Art. 2 Abs. 4 & Art. 115
    Abs. 2):**
    Beweist direkt gegen `EuLawLean.PSD2.surchargingZulaessigArt62` die gesamte
    Surcharging-Asymmetrie bei `entgelt = 100 Cent`, `direkteKosten = 100 Cent` (ohne nationales
    Art.-62(5)-Verbot, Stichtag `20260501 ≥ 20180113`):
    1. **EU-Verbraucher-Vierparteienkarte:** Kapitel II gilt → PSD2 Art. 62 Abs. 4 verbietet
       Surcharging strikt (`.nein`)!
    2. **EU-Firmenkarte (Art. 2 Nr. 6):** Kapitel II ausgenommen → Surcharging bis direkte Kosten
       (`100` Cent) zulässig (`.ja`), bereits `101` Cent unzulässig (`.nein`)!
    3. **Echtes Drei-Parteien-System:** Kapitel II ausgenommen → Surcharging bis `100` Cent
       zulässig (`.ja`)!
    4. **Drittlands-One-Leg-Verbraucherkarte:** IFReg unanwendbar (`.nein`) → Surcharging bis
       `100` Cent nach PSD2 zulässig (`.ja`), `101` Cent nach Art. 62 Abs. 3 Satz 2 verboten
       (`.nein`)!
    5. **Erweitertes Drei-Parteien-System mit nicht-emittierendem Co-Branding-Partner (EuGH
       C-304/16 vs. C-643/16 Tenor Nr. 1–2 und Rn. 64–69):** Ab `20181210` unterliegt es unabhängig
       vom ZDL-Status des Partners **Kapitel II IFReg (`.ja`)**, **Art. 7 IFReg (`true`)** und dem
       **Surcharging-Verbot des Art. 62 Abs. 4 PSD2 (`.nein`)**. Für die Gruppen-Ausnahme des
       **Art. 35 Abs. 2 PSD2** kommt es nach C-643/16 Tenor Nr. 1 und Rn. 64–69 (Verwerfung der
       Gleichlauf-These) dagegen eigenständig auf die Gruppenzugehörigkeit aller beteiligten ZDL,
       den ZDL-Status nach Art. 4 Nr. 11 PSD2 **und** die Zahlungsdiensteerbringung im System an! -/
theorem cross_act_ifreg_psd2_surcharging_und_amex_asymmetrie :
    let basis : Staat → KartenzahlverfahrenTyp → TransaktionsKategorie → GeltungsAnfrageIFReg :=
      fun emStaat verf tx =>
      { emittentStaat := emStaat
        acquirerStaat := .mitgliedstaat .DE
        verkaufsstelleStaat := .mitgliedstaat .DE
        istKartengebundenerVorgangKeinSepa := true
        begrenztesInstrument := .keines
        verfahren := verf
        transaktion := tx
        stichtag := 20260501 }
    let verbraucher4P := basis (.mitgliedstaat .DE) .vierParteien .verbraucherDebitkarte
    let firmenkarte := basis (.mitgliedstaat .DE) .vierParteien (.firmenkarteKandidat ⟨true, some true, some true⟩)
    let echt3P := basis (.mitgliedstaat .DE) .dreiParteienRein .verbraucherKreditkarte
    let drittland1Leg := basis (.drittstaat "US") .vierParteien .verbraucherKreditkarte
    let amexCoBrand := basis (.mitgliedstaat .DE) (.dreiParteienMitCoBrandingPartner false) .verbraucherKreditkarte
    -- 1. Verbraucher-Vierparteienkarte: gedeckelt & Surcharging strikt verboten:
    kapitelIIAnwendbar .eughC304_16Verbindlich verbraucher4P = .ja ∧
    surchargingNachPsd2FuerIfregKarte .eughC304_16Verbindlich verbraucher4P .euro 100 100 (some false) = .nein ∧
    -- 2. Firmenkarte: ungedeckelt & Surcharging-Kante 100 vs. 101 Cent:
    kapitelIIAnwendbar .eughC304_16Verbindlich firmenkarte = .nein ∧
    surchargingNachPsd2FuerIfregKarte .eughC304_16Verbindlich firmenkarte .euro 100 100 (some false) = .ja ∧
    surchargingNachPsd2FuerIfregKarte .eughC304_16Verbindlich firmenkarte .euro 101 100 (some false) = .nein ∧
    -- 3. Echtes Drei-Parteien-System: ungedeckelt & Surcharging bis direkte Kosten zulässig:
    surchargingNachPsd2FuerIfregKarte .eughC304_16Verbindlich echt3P .euro 100 100 (some false) = .ja ∧
    -- 4. Drittlands-One-Leg-Karte: außerhalb IFReg, Surcharging-Kante 100 vs. 101 Cent:
    surchargingNachPsd2FuerIfregKarte .eughC304_16Verbindlich drittland1Leg .euro 100 100 (some false) = .ja ∧
    surchargingNachPsd2FuerIfregKarte .eughC304_16Verbindlich drittland1Leg .euro 101 100 (some false) = .nein ∧
    -- 5. AmEx-Asymmetrie (EuGH C-304/16 vs. C-643/16 Tenor Nr. 1 & Rn. 64–69):
    kapitelIIAnwendbar .eughC304_16Verbindlich amexCoBrand = .ja ∧
    art7TrennungAnwendbar .eughC304_16Verbindlich 20260501 (.dreiParteienMitCoBrandingPartner false) = true ∧
    surchargingNachPsd2FuerIfregKarte .eughC304_16Verbindlich amexCoBrand .euro 100 100 (some false) = .nein ∧
    behaeltPsd2Art35GruppenAusnahmeNachC643_16
      (.dreiParteienMitCoBrandingPartner false) (some true) (some false) (some false) = .ja ∧
    behaeltPsd2Art35GruppenAusnahmeNachC643_16
      (.dreiParteienMitCoBrandingPartner false) (some true) (some true) (some false) = .nein := by
  decide

/-- **Zeitliche Stichtagskante nach Art. 115 Abs. 2 PSD2 (`20180113`) für die Surcharging-Brücke:**
    Für eine unter Kapitel II IFReg fallende Verbraucher-Debitkarte (gedeckelt bereits seit
    `20151209`) liefert `surchargingNachPsd2FuerIfregKarte` vor dem PSD2-Anwendungsbeginn
    (`20160609` und `20180112`) ehrlich `.offen` (vor `20180113` galt Art. 52 Abs. 3 PSD1, nicht
    Art. 62 Abs. 4 PSD2!), und erst ab dem `13. Januar 2018` (`20180113`) das unionsweite
    Surcharging-Verbot (`.nein`). -/
theorem cross_act_psd2_art115_stichtagskante_surcharging :
    let karteAm : DatumZahl → TransaktionsKategorie → GeltungsAnfrageIFReg := fun d tx =>
      { emittentStaat := .mitgliedstaat .DE
        acquirerStaat := .mitgliedstaat .DE
        verkaufsstelleStaat := .mitgliedstaat .DE
        istKartengebundenerVorgangKeinSepa := true
        begrenztesInstrument := .keines
        verfahren := .vierParteien
        transaktion := tx
        stichtag := d }
    let debit20160609 := karteAm 20160609 .verbraucherDebitkarte
    let debit20180112 := karteAm 20180112 .verbraucherDebitkarte
    let debit20180113 := karteAm 20180113 .verbraucherDebitkarte
    let firmen20180112 := karteAm 20180112 (.firmenkarteKandidat ⟨true, some true, some true⟩)
    let firmen20180113 := karteAm 20180113 (.firmenkarteKandidat ⟨true, some true, some true⟩)
    -- Kapitel II IFReg gilt bereits seit 20151209, aber PSD2 Art. 62 Abs. 4 erst ab 20180113:
    kapitelIIAnwendbar .eughC304_16Verbindlich debit20160609 = .ja ∧
    surchargingNachPsd2FuerIfregKarte .eughC304_16Verbindlich debit20160609 .euro 100 100 (some false) = .offen ∧
    kapitelIIAnwendbar .eughC304_16Verbindlich debit20180112 = .ja ∧
    surchargingNachPsd2FuerIfregKarte .eughC304_16Verbindlich debit20180112 .euro 100 100 (some false) = .offen ∧
    kapitelIIAnwendbar .eughC304_16Verbindlich debit20180113 = .ja ∧
    surchargingNachPsd2FuerIfregKarte .eughC304_16Verbindlich debit20180113 .euro 100 100 (some false) = .nein ∧
    -- Auch bei ungedeckelter Firmenkarte greift PSD2 Art. 62 erst ab 20180113:
    surchargingNachPsd2FuerIfregKarte .eughC304_16Verbindlich firmen20180112 .euro 100 100 (some false) = .offen ∧
    surchargingNachPsd2FuerIfregKarte .eughC304_16Verbindlich firmen20180113 .euro 100 100 (some false) = .ja := by
  decide

/-- **Vollständige Fallgruppen der PSD2-Gruppenausnahme (Art. 35 Abs. 2 PSD2 i. V. m. EuGH
    *American Express II*, Rs. C-643/16 Tenor Nr. 1–2 und Rn. 64–69):**
    1. **Vier-Parteien-System:** stets `.nein`.
    2. **Reines Drei-Parteien-System & Drei-Parteien-System mit Lizenznehmer:**
       - konzerninterner Lizenznehmer (`alleBeteiligtenZdlInSelberGruppe = some true`) → `.ja`!
       - gruppenfremder Lizenznehmer (`some false`) → `.nein`!
       - ungeklärte Gruppenzugehörigkeit (`none`) → `.offen`!
    3. **Co-Branding-Partner (C-643/16 Tenor Nr. 1 & Rn. 64–69):**
       - konzerninternes System + Nicht-ZDL + keine Zahlungsdienste im System → `.ja`!
       - Nicht-ZDL, erbringt aber Zahlungsdienste im System → `.nein` (Tenor Nr. 1)!
       - ZDL nach Art. 4 Nr. 11 PSD2, auch ohne Zahlungsdienste im System → `.nein` (Rn. 64)!
       - gruppenfremde ZDL im System → `.nein`!
       - fehlende Tatsache ohne Ausschlussgrund → `.offen`; Ausschlussgrund dominiert `none` → `.nein`!
    4. **Vertreter/Agent (C-643/16 Tenor Nr. 1):**
       - Vertreter erbringt Zahlungsdienste im System oder ist selbst ZDL → `.nein`!
       - Nicht-ZDL-Vertreter ohne Zahlungsdiensteerbringung im konzerninternen System → `.ja`!
       - ungeklärte Zahlungsdiensteerbringung des Vertreters → `.offen`! -/
theorem cross_act_psd2_art35_c643_16_vollstaendige_fallgruppen :
    -- 1. Vier-Parteien-System:
    behaeltPsd2Art35GruppenAusnahmeNachC643_16 .vierParteien (some true) (some false) (some false) = .nein ∧
    -- 2. Reines Drei-Parteien-System & Lizenznehmer (konzernintern vs. extern vs. offen):
    behaeltPsd2Art35GruppenAusnahmeNachC643_16 .dreiParteienRein (some true) none none = .ja ∧
    behaeltPsd2Art35GruppenAusnahmeNachC643_16 .dreiParteienRein (some false) none none = .nein ∧
    behaeltPsd2Art35GruppenAusnahmeNachC643_16 .dreiParteienRein none none none = .offen ∧
    behaeltPsd2Art35GruppenAusnahmeNachC643_16 .dreiParteienMitLizenznehmer (some true) none none = .ja ∧
    behaeltPsd2Art35GruppenAusnahmeNachC643_16 .dreiParteienMitLizenznehmer (some false) none none = .nein ∧
    behaeltPsd2Art35GruppenAusnahmeNachC643_16 .dreiParteienMitLizenznehmer none none none = .offen ∧
    -- 3. Co-Branding-Partner (alle drei Fakten nach Art. 35(2) PSD2 & C-643/16 Tenor Nr. 1, Rn. 64):
    behaeltPsd2Art35GruppenAusnahmeNachC643_16
      (.dreiParteienMitCoBrandingPartner false) (some true) (some false) (some false) = .ja ∧
    behaeltPsd2Art35GruppenAusnahmeNachC643_16
      (.dreiParteienMitCoBrandingPartner false) (some true) (some false) (some true) = .nein ∧
    behaeltPsd2Art35GruppenAusnahmeNachC643_16
      (.dreiParteienMitCoBrandingPartner false) (some true) (some true) (some false) = .nein ∧
    behaeltPsd2Art35GruppenAusnahmeNachC643_16
      (.dreiParteienMitCoBrandingPartner false) (some false) (some false) (some false) = .nein ∧
    behaeltPsd2Art35GruppenAusnahmeNachC643_16
      (.dreiParteienMitCoBrandingPartner false) (some true) (some false) none = .offen ∧
    behaeltPsd2Art35GruppenAusnahmeNachC643_16
      (.dreiParteienMitCoBrandingPartner false) (some true) none (some false) = .offen ∧
    behaeltPsd2Art35GruppenAusnahmeNachC643_16
      (.dreiParteienMitCoBrandingPartner false) none (some false) (some false) = .offen ∧
    behaeltPsd2Art35GruppenAusnahmeNachC643_16
      (.dreiParteienMitCoBrandingPartner false) none (some true) none = .nein ∧
    behaeltPsd2Art35GruppenAusnahmeNachC643_16
      (.dreiParteienMitCoBrandingPartner false) none none (some true) = .nein ∧
    -- 4. Vertreter/Agent (C-643/16 Tenor Nr. 1):
    behaeltPsd2Art35GruppenAusnahmeNachC643_16
      (.dreiParteienMitVertreter false) (some true) (some false) (some true) = .nein ∧
    behaeltPsd2Art35GruppenAusnahmeNachC643_16
      (.dreiParteienMitVertreter false) (some true) (some true) (some false) = .nein ∧
    behaeltPsd2Art35GruppenAusnahmeNachC643_16
      (.dreiParteienMitVertreter false) (some true) (some false) (some false) = .ja ∧
    behaeltPsd2Art35GruppenAusnahmeNachC643_16
      (.dreiParteienMitVertreter false) (some true) (some false) none = .offen := by
  decide

/-- **Live-Cross-Act-Brücke 2 (IFReg Art. 10 × Geoblocking-VO Art. 5 Abs. 1):**
    1. **Kategoriewechsel (Debit → Kredit oder Verbraucherkarte → Firmenkarte derselben Marke):**
       Art. 10 Abs. 1–2 IFReg verbietet die HACR (`.nein`, Händler darf ablehnen) **und** Art. 5
       Abs. 1 Buchst. a Geoblocking-VO verbietet die Ablehnung ebenfalls **nicht** (`.nein`, da
       nicht „dieselbe Zahlungskategorie“)!
    2. **Auslands-Diskriminierung innerhalb derselben akzeptierten Verbraucherkartenart (z. B.
       deutscher Händler akzeptiert deutsche Visa-Debitkarte, lehnt französische Visa-Debitkarte
       ab):** Sowohl Art. 10 Abs. 2–3 IFReg (HACR & *Honour All Issuers* = `.ja`) als auch Art. 5
       Abs. 1 Geoblocking-VO (Zahlungsdiskriminierungsverbot = `.ja`) greifen übereinstimmend! -/
theorem cross_act_ifreg_art10_geoblocking_art5 :
    let kreditStattDebit : HacrRegelAnfrageArt10 :=
      ⟨20260501, "Visa", .verbraucherDebitkarte, "Visa", .verbraucherKreditkarte, some true, false⟩
    let firmenStattVerbraucher : HacrRegelAnfrageArt10 :=
      ⟨20260501, "Visa", .verbraucherKreditkarte, "Visa", .firmenkarte, some false, false⟩
    let frVisaDebitBeiDeHaendler : HacrRegelAnfrageArt10 :=
      ⟨20260501, "Visa", .verbraucherDebitkarte, "Visa", .verbraucherDebitkarte, some true, false⟩
    pruefeKartenAblehnungIfregUndGeoblocking kreditStattDebit
      (.mitgliedstaat .FR) (.mitgliedstaat .DE) (.mitgliedstaat .FR) (some true) true = (.nein, .nein) ∧
    pruefeKartenAblehnungIfregUndGeoblocking firmenStattVerbraucher
      (.mitgliedstaat .FR) (.mitgliedstaat .DE) (.mitgliedstaat .FR) (some true) true = (.nein, .nein) ∧
    pruefeKartenAblehnungIfregUndGeoblocking frVisaDebitBeiDeHaendler
      (.mitgliedstaat .FR) (.mitgliedstaat .DE) (.mitgliedstaat .FR) (some true) true = (.ja, .ja) := by
  decide

/-- **Live-Cross-Act-Brücke 3 (Komplementäre Partition IFReg Art. 2 Nr. 20 × SEPA-VO Art. 1 Abs. 2
    Buchst. c):**
    Für beliebige EU-Mitgliedstaaten `m1`, `m2` trennen IFReg und SEPA-VO kartengestützte
    Euro-Zahlungen überschneidungsfrei:
    * Klassische Kartenzahlung über Kartenzahlverfahren → IFReg `.ja`, SEPA-VO `.nein`.
    * Karte nur zur Erzeugung einer direkten IBAN- oder BBAN-Lastschrift (ELV) → IFReg `.nein`,
      SEPA-VO `.ja`! -/
theorem cross_act_ifreg_sepa_komplementaere_partition (m1 m2 : Mitgliedstaat) :
    abgrenzungIfregVsSepa (.mitgliedstaat m1) (.mitgliedstaat m2) false 20260501 = (.ja, .nein) ∧
    abgrenzungIfregVsSepa (.mitgliedstaat m1) (.mitgliedstaat m2) true 20260501 = (.nein, .ja) := by
  simp [abgrenzungIfregVsSepa, verordnungAllgemeinAnwendbar, Staat.istEU, stichtagInkrafttreten,
    EuLawLean.SEPA.verordnungAnwendbar, EuLawLean.SEPA.zdlInUnionArt1Abs1,
    Staat.zuSepa, EuLawLean.SEPA.Staat.istEU, EuLawLean.SEPA.optionBoolZuErgebnis]

/-- **Textlich belegte Anhang-I-Brücke (`B2`, IFReg × Verbandsklagen-RL `02020L1828-20260802`):**
    Dokumentiert die textlich gegen den Extrakt belegte Abwesenheit der VO (EU) 2015/751 in Anhang I
    (`.nichtInAnhangI`; Konstante → `B2`-Einordnung, kein nicht-triviales `B1`-Beweisergebnis) im
    Kontrast zu den unmittelbar gelisteten Nachbarrechtsakten (Geoblocking Art. 3–5: Nr. `(63)`,
    Verbraucherrechte-RL: Nr. `(37)`, UGP-RL einschl. Art. 7: Nr. `(14)`, SEPA: Nr. `(41)`,
    ADR-RL 2013/11/EU Art. 13: Nr. `(43)`, PSD2: Nr. `(54)`).
    *Einordnung:* Trotz Fehlens der IFReg in Anhang I und der Beschränkung des Art. 15 Abs. 1 IFReg
    auf Zahlungsempfänger besteht keine schutzlose Gesamtlücke — bei vertraglichen
    Verbraucherstreitigkeiten greift die **ADR-RL 2013/11/EU** (VKL Anhang I Nr. `(43)`), bei
    irreführender Unterlassung von Akzeptanzhinweisen (Art. 10 Abs. 4 IFReg) **UGP-RL Art. 7**
    (VKL Anhang I Nr. `(14)`), flankiert durch nationale Ausdehnung (ErwG 18 VKL) und behördliche
    Aufsicht nach Art. 13 IFReg. -/
theorem cross_act_ifreg_verbandsklagen_anhangI_abwesenheit :
    ifregStatusInVerbandsklagenAnhangI = .nichtInAnhangI ∧
    EuLawLean.Verbandsklagen.anhangIStatusFormalisiert 20260802 .geoblocking_2018_302 =
      .direktInAnhangI 63 ∧
    EuLawLean.Verbandsklagen.anhangIStatusFormalisiert 20260802 .verbraucherrechte_2011_83 =
      .direktInAnhangI 37 ∧
    EuLawLean.Verbandsklagen.anhangIStatusFormalisiert 20260802 .ugp_2005_29 =
      .direktInAnhangI 14 ∧
    adrPflichtArt15Abs1 .wortlautArt15NurZahlungsempfaenger .zahlerVerbraucherGegenZdl = false ∧
    adrPflichtArt15Abs1 .wortlautArt15NurZahlungsempfaenger .zahlerVerbraucherGegenZahlungsempfaenger = false := by
  decide

end EuLawLean.Interbankenentgelte
