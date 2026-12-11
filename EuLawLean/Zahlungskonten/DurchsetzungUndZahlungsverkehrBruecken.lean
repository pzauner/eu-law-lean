import EuLawLean.Zahlungskonten.KontowechselUndBasiskonto
import EuLawLean.PSD2.GeltungUndZugang
import EuLawLean.PSD2.SicherheitUndDurchsetzung
import EuLawLean.SEPA.GeltungUndIbanDiskriminierung
import EuLawLean.Geoblocking.GeltungUndZugang
import EuLawLean.Geoblocking.WarenUndDienste
import EuLawLean.Geoblocking.ZahlungUndPassivverkauf
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen

/-!
# Zahlungskonten-Richtlinie (PAD): Durchsetzung, Stichtage und Zahlungsverkehrs-Brücken (Art. 21–30 RL 2014/92/EU × PSD2 × SEPA × Geoblocking × Verbandsklagen)

Rechtsakt: Richtlinie 2014/92/EU (Zahlungskonten-Richtlinie / PAD), Amtsblatt ABl. L 257 vom
28. 8. 2014, S. 214 (`32014L0092`, einzige amtliche deutsche Fassung; Berichtigungen
`32014L0092R(01)`–`R(03)` — zuletzt `R(03)` vom 10. 12. 2026 — betreffen ausschließlich
nicht-deutsche Sprachfassungen).
Live-Cross-Act-Referenzen und -Importe:
* **PSD2 (`02015L2366-20250117`):** `EuLawLean.PSD2.GeltungUndZugang` & `SicherheitUndDurchsetzung`
  (Art. 114 PSD2 — Aufhebung der RL 2007/64/EG und Umleitung sämtlicher PSD1-Verweise ab
  `20180113` nach Anhang II PSD2; Interaktion Basiskonto/Online-Zugang Art. 17 Abs. 1 UAbs. 2
  und Abs. 7 PAD × Open Banking Art. 66–67 PSD2).
* **SEPA-VO (`02012R0260-20240408`):** `EuLawLean.SEPA.GeltungUndIbanDiskriminierung`
  (Komplementarität von Art. 15 PAD Wohnsitz-Nichtdiskriminierung bei der Kontoeröffnung und Art. 9
  SEPA-VO IBAN-Diskriminierungsverbot bei Euro-Zahlungsvorgängen; Lastschriftschutz-Hinweis beim
  Kontowechsel nach Art. 10 Abs. 5 Buchst. c PAD × Art. 5 Abs. 3 Buchst. d SEPA-VO).
* **Geoblocking-VO (`32018R0302`):** `EuLawLean.Geoblocking.GeltungUndZugang`, `WarenUndDienste` &
  `ZahlungUndPassivverkauf` (Bereichsausnahme Finanzdienstleistungen in Art. 1 Abs. 3 Geoblocking-VO
  für Art. 4 Abs. 1 und Art. 5 Abs. 1 vs. sektoralen Schutz durch PAD Art. 15–16 für
  Kreditinstitute — sowie verbleibende Schutzlücke bei E-Geld- und Zahlungsinstituten ohne
  nationale Ausweitung nach Art. 1 Abs. 4 UAbs. 2 PAD).
* **Verbandsklagen-RL (`02020L1828-20260802`):** `EuLawLean.Verbandsklagen.GeltungUndEinrichtungen`
  (**Anhang I Nr. (49)** — vollständige Erfassung der gesamten RL 2014/92/EU ohne
  Artikelbeschränkung; Nr. (50) ist die PRIIP-VO (EU) Nr. 1286/2014!).

Quellen- und Verweisbefunde (`32014L0092` × Cross-Act-Extrakte):
* **Veraltete Verweise auf RL 2007/64/EG (PSD1):** Sämtliche **11 Verweisstellen** (abgebildet in
  **10 Konstruktoren** von `PadPsd1Verweisstelle`: Art. 2 Nr. 4, 6, 7, 9; Art. 4 Abs. 1; Art. 5
  Abs. 1; Art. 10 Abs. 4 Buchst. e & Art. 11 Abs. 2; Art. 10 Abs. 6; Art. 12 Abs. 3; Art. 19
  Abs. 1) werden seit dem **13. 1. 2018** (`20180113`) über **Art. 114 RL (EU) 2015/2366** nach
  Maßgabe der Entsprechungstabelle in Anhang II PSD2 rechtlich aufgefangen (`V | W1 | B1`).
* **Veraltete Verweise auf RL 2005/60/EG (AMLD3):** Art. 1 Abs. 7, Art. 16 Abs. 4, 7 und 8
  verweisen auf die durch Art. 66 RL (EU) 2015/849 (AMLD4) aufgehobene und umgeleitete AMLD3
  (bestätigt durch EuGH, Urt. v. 11. 6. 2026, C-81/24, *Jenec*, ECLI:EU:C:2026:470; künftig
  abgelöst durch AMLD6 RL (EU) 2024/1640 und AMLR VO (EU) 2024/1624 ab 10. 7. 2027).
* **Verbandsklagen-RL Anhang I Nr. (49) (nicht Nr. (50)!):** Die konsolidierte Fassung
  `02020L1828-20260802` führt die RL 2014/92/EU unter **Nr. (49)** vollständig auf (während
  Nr. (50) die PRIIP-VO (EU) Nr. 1286/2014 ist). Sowohl die PAD (Art. 1 Abs. 6 UAbs. 2 erfasst nur
  Zahlungskonten i. S. d. Art. 2 Nr. 3, also Verbraucherkonten; ErwG 12 schließt Unternehmenskonten
  aus, sofern sie nicht ad personam geführt werden) als auch Art. 3 Nr. 1 RL (EU) 2020/1828 sind
  auf Verbraucher beschränkt, sodass reine Unternehmenskonten juristischer Personen keinen
  unionsrechtlichen Verbandsklageschutz genießen.
* **Wirkungsloser deutschsprachiger Amtsblatt-Tippfehler:** Art. 28 Abs. 1 Buchst. a enthält einen
  Kasusfehler („in Bezug auf dieser Richtlinie“).

Modelliert:
* **Art. 21–23:** Zuständige Behörden (Staatlichkeit/Anerkennung, Ausschluss von ZDL außer
  nationalen Zentralbanken, EBA-Anbindung nach Abs. 3), Zusammenarbeit und abschließende
  Amtshilfe-Ablehnungsgründe (Art. 22 Abs. 4), verbindliche EBA-Streitbeilegung nach Art. 19
  VO (EU) Nr. 1093/2010 auch für Nicht-EBA-Mitgliedsbehörden (Art. 23).
* **Art. 24–26:** Alternative Streitbeilegung (RL 2013/11/EU) ausdrücklich für sowohl vertragliche
  als auch **vorvertragliche** Streitigkeiten (ErwG 52, z. B. Basiskonto-Ablehnung), nationaler
  Mechanismus für unentgeltliche Basiskonten (Art. 25), Sanktionen und Bekanntmachungsschranken
  (Art. 26 Abs. 1–2 — Finanzmarktstabilität / unverhältnismäßiger Schaden ehrlich `.offen`).
* **Art. 27–30:** Umsetzungs- und Anwendungsstichtag **18. September 2016** (`20160917` vs.
  `20160918`, Art. 29 Abs. 1–2), vorgezogener Geltungsbeginn des Art. 3 am **17. September 2014**
  (`20140916` vs. `20140917`, Art. 29 Abs. 2 Buchst. a i. V. m. Art. 30) sowie 9- bzw. 18-Monats-
  Übergangsfristen nach Inkrafttreten des DelVO-RTS (Art. 29 Abs. 2 Buchst. b–d).
* **Vier Live-Cross-Act-Brücken** mit echten Funktionsaufrufen gegen `EuLawLean.PSD2`,
  `EuLawLean.SEPA`, `EuLawLean.Geoblocking` und `EuLawLean.Verbandsklagen`.

Nicht modelliert:
* Einzelne nationale Bußgeldrahmen und Verwaltungsverfahrensregeln nach Art. 26 Abs. 1.
* Die von den Mitgliedstaaten nach Art. 27 und von der Kommission nach Art. 28 zu erstellenden
  Evaluations- und Statistikberichte (wörtlich zitiert bzw. zeitlich referenziert).
-/

namespace EuLawLean.Zahlungskonten

open EuLawLean

/-! ## Wörtliche Zitate (`32014L0092` Art. 21–30 sowie Cross-Act-Zitate PSD2, SEPA, Geoblocking, Verbandsklagen) -/

def erwg52_adr_vorvertraglich : Zitat := zitat "32014L0092" "ErwG 52"
  "In dieser Richtlinie ist deshalb vorgesehen, dass Verbraucher ohne Unterscheidung zwischen \
  Vertragsstreitigkeiten und Streitigkeiten in der vorvertraglichen Phase Zugang zu alternativen \
  Streitbeilegungsverfahren für die Beilegung von Streitigkeiten, die sich aus den in dieser \
  Richtlinie festgelegten Rechten und Pflichten ergeben, haben sollten. Solche alternativen \
  Streitbeilegungsverfahren und die Stellen, die sie anbieten, sollten den in der Richtlinie \
  2013/11/EU festgelegten Qualitätsanforderungen entsprechen."

def art21_1 : Zitat := zitat "32014L0092" "Art. 21 Abs. 1"
  "(1) Die Mitgliedstaaten benennen die nationalen zuständigen Behörden, die ermächtigt sind, die \
  Anwendung und Durchsetzung dieser Richtlinie sicherzustellen, und sie gewährleisten, dass die \
  betreffenden Behörden die Ermittlungs- und Durchsetzungsbefugnisse und die angemessene \
  Ausstattung erhalten, die für die effiziente und wirksame Wahrnehmung ihrer Aufgaben \
  erforderlich sind. Bei den zuständigen Behörden muss es sich entweder um staatliche Stellen oder \
  um Einrichtungen handeln, die nach nationalem Recht oder von nach nationalem Recht ausdrücklich \
  dazu befugten staatlichen Stellen anerkannt sind. Es darf sich dabei nicht um \
  Zahlungsdienstleister handeln — mit Ausnahme der nationalen Zentralbanken."

def art21_3_eba : Zitat := zitat "32014L0092" "Art. 21 Abs. 3"
  "(3) Die Mitgliedstaaten stellen sicher, dass es sich bei den für die Anwendung und Durchsetzung \
  dieser Richtlinie zuständigen Behörden um eine oder beide der folgenden Arten von Behörden \
  handelt: a) zuständige Behörden im Sinne des Artikels 4 Nummer 2 der Verordnung (EU) Nr. \
  1093/2010, b) Behörden, die nicht zu den unter Buchstabe a genannten zuständigen Behörden \
  gehören, sofern durch nationale Rechts- oder Verwaltungsvorschriften vorgeschrieben wird, dass \
  diese Behörden mit den unter Buchstabe a genannten zuständigen Behörden zusammenarbeiten, wann \
  immer dies erforderlich ist, um ihre Aufgaben gemäß dieser Richtlinie auszuüben, einschließlich \
  für die Zwecke der Zusammenarbeit mit der EBA gemäß dieser Richtlinie."

def art22_4_ablehnung : Zitat := zitat "32014L0092" "Art. 22 Abs. 4"
  "(4) Eine zuständige Behörde kann ein Ersuchen auf Zusammenarbeit bei der Durchführung einer \
  Ermittlung oder einer Überwachung oder auf Austausch von Informationen gemäß Absatz 3 nur \
  ablehnen, wenn a) die Ermittlung, die Überprüfung vor Ort, die Überwachung oder der Austausch \
  der Informationen die Souveränität, die Sicherheit oder die öffentliche Ordnung des ersuchten \
  Mitgliedstaats beeinträchtigen könnte; b) aufgrund derselben Handlungen und gegen dieselben \
  Personen bereits ein Verfahren vor einem Gericht des ersuchten Mitgliedstaats anhängig ist; c) \
  im ersuchten Mitgliedstaat gegen die betreffenden Personen aufgrund derselben Handlungen bereits \
  ein rechtskräftiges Urteil ergangen ist."

def art23_eba_streitbeilegung : Zitat := zitat "32014L0092" "Art. 23"
  "Wurde ein Ersuchen um Zusammenarbeit, insbesondere um den Austausch von Informationen, \
  abgelehnt oder ist innerhalb eines angemessenen Zeitraums keine Reaktion erfolgt, so können die \
  zuständigen Behörden gemäß Artikel 19 der Verordnung (EU) Nr. 1093/2010 die EBA mit der \
  Angelegenheit befassen und sie um Unterstützung bitten. In solchen Fällen kann die EBA im Rahmen \
  der ihr durch den genannten Artikel übertragenen Befugnisse tätig werden; jede verbindliche \
  Entscheidung der EBA im Einklang mit dem genannten Artikel ist für die zuständigen Behörden \
  bindend, unabhängig davon, ob sie Mitglieder der EBA sind oder nicht."

def art24_adr : Zitat := zitat "32014L0092" "Art. 24"
  "Die Mitgliedstaaten stellen sicher, dass die Verbraucher zur Beilegung von Streitigkeiten im \
  Zusammenhang mit den in dieser Richtlinie festgelegten Rechten und Pflichten Zugang zu wirksamen \
  und effizienten alternativen Streitbeilegungsverfahren haben. Solche alternativen \
  Streitbeilegungsverfahren und die Stellen, die sie anbieten, müssen den in der Richtlinie \
  2013/11/EU festgelegten Qualitätsanforderungen entsprechen."

def art25_mechanismus : Zitat := zitat "32014L0092" "Art. 25"
  "Unbeschadet des Artikels 16 können die Mitgliedstaaten einen spezifischen Mechanismus vorsehen, \
  mit dem sie sicherstellen, dass Verbraucher, die nicht über ein Zahlungskonto in ihrem \
  Hoheitsgebiet verfügen und denen der Zugang zu einem Zahlungskonto, für das Kreditinstitute ein \
  Entgelt erheben, verweigert wurde, effektiven Zugang zu einem unentgeltlichen Zahlungskonto mit \
  grundlegenden Funktionen erhalten."

def art26_1_2_sanktionen : Zitat := zitat "32014L0092" "Art. 26 Abs. 1–2"
  "(1) Die Mitgliedstaaten legen Sanktionen fest, die bei einem Verstoß gegen die zur Umsetzung \
  dieser Richtlinie erlassenen nationalen Rechtsvorschriften zu verhängen sind, und treffen alle \
  erforderlichen Maßnahmen, um deren Durchführung zu gewährleisten. Diese Sanktionen müssen \
  wirksam, verhältnismäßig und abschreckend sein. (2) Die Mitgliedstaaten sehen vor, dass die \
  zuständige Behörde jede im Verwaltungsverfahren zu erlassende Sanktion, die bei einem Verstoß \
  gegen die nach dieser Richtlinie erlassenen Vorschriften verhängt wird, bekannt machen kann, \
  sofern eine solche Bekanntgabe die Stabilität der Finanzmärkte nicht ernstlich gefährdet und den \
  Beteiligten keinen unverhältnismäßig hohen Schaden zufügt."

def art29_1_2_umsetzung : Zitat := zitat "32014L0092" "Art. 29 Abs. 1–2"
  "(1) Die Mitgliedstaaten erlassen und veröffentlichen bis zum 18. September 2016 die Rechts- und \
  Verwaltungsvorschriften, die erforderlich sind, um dieser Richtlinie nachzukommen. Sie teilen der \
  Kommission unverzüglich den Wortlaut dieser Rechtsvorschriften mit. (2) Sie wenden die in \
  Absatz 1 genannten Vorschriften ab dem 18. September 2016 an. Abweichend von Unterabsatz 1 a) \
  gilt Artikel 3 ab dem 17. September 2014; b) wenden die Mitgliedstaaten die Vorschriften, die \
  erforderlich sind, um Artikel 4 Absätze 1 bis 5, Artikel 5 Absätze 1 bis 3, Artikel 6 Absätze 1 \
  und 2 sowie Artikel 7 nachzukommen, neun Monate nach Inkrafttreten des delegierten Rechtsakts \
  nach Artikel 3 Absatz 4 an; c) können Mitgliedstaaten, in denen auf nationaler Ebene bereits ein \
  einer Entgeltinformation gleichwertiges Dokument besteht, beschließen, das gemeinsame Format und \
  das gemeinsame Symbol bis spätestens 18 Monate nach Inkrafttreten des delegierten Rechtsakts \
  nach Artikel 3 Absatz 4 darin aufzunehmen; d) können Mitgliedstaaten, in denen auf nationaler \
  Ebene bereits ein einer Entgeltaufstellung gleichwertiges Dokument besteht, beschließen, das \
  gemeinsame Format und das gemeinsame Symbol bis spätestens 18 Monate nach Inkrafttreten des \
  delegierten Rechtsakts nach Artikel 3 Absatz 4 darin aufzunehmen."

def art30_inkrafttreten : Zitat := zitat "32014L0092" "Art. 30"
  "Diese Richtlinie tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft."

/-- Cross-Act-Zitat PSD2 Art. 114 (`02015L2366-20250117`): Gesetzliche Aufhebungs- und
    Umleitungsnorm für sämtliche PSD1-Verweise (`RL 2007/64/EG`) in der PAD! -/
def psd2_art114_umleitung : Zitat := zitat "02015L2366-20250117" "Art. 114"
  "Die Richtlinie 2007/64/EG wird mit Wirkung vom 13. Januar 2018 aufgehoben. Bezugnahmen auf die \
  aufgehobene Richtlinie gelten als Bezugnahmen auf die vorliegende Richtlinie und sind nach \
  Maßgabe der Entsprechungstabelle in Anhang II der vorliegenden Richtlinie zu lesen."

/-- Cross-Act-Zitat Verbandsklagen-RL (`02020L1828-20260802`) **Anhang I Nr. (49)**:
    Vollständige Erfassung der gesamten Zahlungskonten-Richtlinie 2014/92/EU (ohne Beschränkung
    auf einzelne Artikel; Nr. (50) ist die PRIIP-VO (EU) Nr. 1286/2014!). -/
def verbandsklagen_anhangI_nr49_pad : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (49)"
  "(49) Richtlinie 2014/92/EU des Europäischen Parlaments und des Rates vom 23. Juli 2014 über die \
  Vergleichbarkeit von Zahlungskontoentgelten, den Wechsel von Zahlungskonten und den Zugang zu \
  Zahlungskonten mit grundlegenden Funktionen (ABl. L 257 vom 28.8.2014, S. 214)."

/-! ## Zuständige Behörden, Amtshilfe, ADR, Sanktionen und Stichtage (Art. 21–30) -/

/-- Rechtsstellung einer für die Durchsetzung der PAD benannten Stelle nach Art. 21 Abs. 1 und 3. -/
inductive BehoerdenStellungArt21 where
  /-- Staatliche Stelle oder nach nationalem Recht anerkannte Einrichtung, die kein ZDL ist. -/
  | staatlicheOderAnerkannteStelleKeinZdl
  /-- Nationale Zentralbank (nach Art. 21 Abs. 1 UAbs. 2 Satz 2 ausdrücklich vom ZDL-Verbot
      ausgenommen!). -/
  | nationaleZentralbank
  /-- Sonstiger Zahlungsdienstleister (z. B. Geschäftsbank — nach Art. 21 Abs. 1 UAbs. 2 Satz 2
      unzulässig!). -/
  | sonstigerZahlungsdienstleister
  /-- Nicht staatlich und nicht nach nationalem Recht anerkannt. -/
  | nichtAnerkanntePrivateStelle
deriving DecidableEq, Repr

/-- Art. 21 Abs. 1 und Abs. 3: Ist die Benennung der Stelle als zuständige Behörde zulässig? -/
def behoerdenBenennungZulaessigArt21 (stellung : BehoerdenStellungArt21)
    (istEbaBehoerdeArt4Nr2 : Bool)
    (zusammenarbeitspflichtMitEbaBehoerdeGesetzlichGeregelt : Bool)
    (ermittlungsUndDurchsetzungsbefugnisseVorhanden : Bool) : Bool :=
  let stellungOk :=
    match stellung with
    | .staatlicheOderAnerkannteStelleKeinZdl | .nationaleZentralbank => true
    | .sonstigerZahlungsdienstleister | .nichtAnerkanntePrivateStelle => false
  stellungOk &&
  ermittlungsUndDurchsetzungsbefugnisseVorhanden &&
  (istEbaBehoerdeArt4Nr2 || zusammenarbeitspflichtMitEbaBehoerdeGesetzlichGeregelt)

/-- Abschließender Katalog der Gründe zur Ablehnung eines Amtshilfeersuchens nach Art. 22 Abs. 4. -/
inductive AmtshilfeAblehnungsGrundArt22Abs4 where
  /-- Buchst. a: Beeinträchtigung von Souveränität, Sicherheit oder öffentlicher Ordnung. -/
  | souveranitaetSicherheitOrdnung (beeintraechtigungMoeglich : Option Bool)
  /-- Buchst. b: Bereits anhängiges Gerichtsverfahren wegen derselben Handlungen und Personen. -/
  | anhaengigesGerichtsverfahren
  /-- Buchst. c: Bereits rechtskräftiges Urteil wegen derselben Handlungen und Personen. -/
  | rechtskraeftigesUrteil
  /-- Sonstiger Grund (z. B. bloßer Verwaltungsaufwand — nach Art. 22 Abs. 4 unzulässig!). -/
  | keinZulaessigerGrund
deriving DecidableEq, Repr

/-- Art. 22 Abs. 4: Darf die ersuchte Behörde das Amtshilfeersuchen ablehnen? -/
def amtshilfeAblehnungZulaessigArt22Abs4 : AmtshilfeAblehnungsGrundArt22Abs4 → Ergebnis
  | .souveranitaetSicherheitOrdnung moeglich => vonOption moeglich
  | .anhaengigesGerichtsverfahren => .ja
  | .rechtskraeftigesUrteil => .ja
  | .keinZulaessigerGrund => .nein

/-- Art. 23: Darf die ersuchende Behörde die EBA nach Art. 19 VO (EU) Nr. 1093/2010 befassen?
    Bindungswirkung der EBA-Entscheidung gilt ausdrücklich *unabhängig* von der EBA-Mitgliedschaft
    der Behörde (`_istEbaMitglied`). -/
def ebaBefassungZulaessigArt23 (ersuchenAbgelehnt : Bool)
    (keineReaktionInAngemessenemZeitraum : Option Bool) : Ergebnis :=
  if ersuchenAbgelehnt then .ja
  else vonOption keineReaktionInAngemessenemZeitraum

/-- Art. 24 i. V. m. ErwG 52: Besteht ein Anspruch des Verbrauchers auf Zugang zu einem
    qualitätskonformen (RL 2013/11/EU) ADR-Verfahren?
    Strukturhinweis zu ErwG 52: Der ADR-Zugang gilt ohne Unterscheidung für sowohl vertragliche
    als auch vorvertragliche Streitigkeiten (z. B. Ablehnung eines Basiskontoantrags); die
    Streitphase wird daher bewusst nicht als einschränkendes Tatbestandsmerkmal geführt. -/
def adrZugangAnspruchArt24 (istVerbraucher : Bool)
    (streitBetrifftPadRechteUndPflichten : Bool) : Bool :=
  istVerbraucher && streitBetrifftPadRechteUndPflichten

/-- Art. 26 Abs. 2: Darf die zuständige Behörde eine verwaltungsrechtliche Sanktion bekannt machen?
    Zulässig nur, wenn weder die Finanzmarktstabilität ernstlich gefährdet noch Beteiligten ein
    unverhältnismäßig hoher Schaden zugefügt wird (beides unbestimmte Rechtsbegriffe → `Option Bool`
    → ehrlich `.offen`!). -/
def sanktionBekanntmachungZulaessigArt26Abs2
    (gefaehrdetFinanzmarktstabilitaetErnstlich : Option Bool)
    (fuegtUnverhaeltnismaessigHohenSchadenZu : Option Bool) : Ergebnis :=
  ergebnisUnd (ergebnisNicht (vonOption gefaehrdetFinanzmarktstabilitaetErnstlich))
    (ergebnisNicht (vonOption fuegtUnverhaeltnismaessigHohenSchadenZu))

/-- Art. 30 i. V. m. Art. 29 Abs. 2 Buchst. a: Inkrafttreten (20. Tag nach Veröffentlichung im
    ABl. L 257 vom 28. 8. 2014) und Geltungsbeginn des Art. 3 — **17. September 2014**. -/
def stichtagInkrafttretenUndArt3 : DatumZahl := 20140917

/-- Art. 29 Abs. 1–2: Allgemeiner Umsetzungs- und Anwendungsstichtag der PAD —
    **18. September 2016**. -/
def stichtagUmsetzungPadArt29 : DatumZahl := 20160918

/-- Art. 29 Abs. 2 Buchst. b: Anwendung der Art. 4 Abs. 1–5, Art. 5 Abs. 1–3, Art. 6 Abs. 1–2 und
    Art. 7 — **9 Monate** nach Inkrafttreten des delegierten Rechtsakts nach Art. 3 Abs. 4
    (DelVO (EU) 2018/32 vom 28. 9. 2017, Inkrafttreten 31. 1. 2018 → 31. 10. 2018). -/
def uebergangEntgelttransparenzMonateArt29Abs2b : Nat := 9

/-- Art. 29 Abs. 2 Buchst. c–d: Fakultative Höchstfrist für die Übernahme von gemeinsamem Format
    und Symbol bei bereits bestehenden nationalen Äquivalent-Dokumenten — **18 Monate**. -/
def uebergangAltDokumenteMonateArt29Abs2cd : Nat := 18

/-- Art. 29 Abs. 2: Gilt die allgemeine PAD-Umsetzung (Kontowechsel, Nichtdiskriminierung,
    Basiskonto, Durchsetzung) am Kalenderdatum `datum` (`YYYYMMDD`)? -/
def padAllgemeinAnwendbarArt29 (datum : DatumZahl) : Bool :=
  datum ≥ stichtagUmsetzungPadArt29

/-- Art. 29 Abs. 2 Buchst. a: Gilt Art. 3 (Liste der repräsentativsten Dienste) am Datum `datum`? -/
def padArt3AnwendbarArt29Abs2a (datum : DatumZahl) : Bool :=
  datum ≥ stichtagInkrafttretenUndArt3

/-- Art. 29 Abs. 2 Buchst. b–d: Prüft die Anwendung der Entgelttransparenz-Vorschriften nach
    Inkrafttreten der DelVO nach Art. 3 Abs. 4 (`≥ 9` Monate für allgemeine Pflicht; `≤ 18` Monate
    Übergangsfrist für bereits bestehende gleichwertige nationale Dokumente). -/
def entgelttransparenzAnwendbarNachRtsArt29Abs2b (monateNachRts : Nat) : Bool :=
  monateNachRts ≥ uebergangEntgelttransparenzMonateArt29Abs2b

def altDokumentUebergangZulaessigArt29Abs2cd (monateNachRts : Nat) : Bool :=
  monateNachRts ≤ uebergangAltDokumenteMonateArt29Abs2cd

/-- Verweisstellen in der PAD auf die aufgehobene **RL 2005/60/EG (AMLD3)** (Art. 1 Abs. 7, Art. 16
    Abs. 4, 7 und 8): aufgehoben und umgeleitet durch Art. 66 RL (EU) 2015/849 (AMLD4) ab
    26. 6. 2017 (`20170626`), künftig abgelöst durch AMLD6 RL (EU) 2024/1640 und AMLR VO (EU)
    2024/1624 ab 10. 7. 2027 (`20270710`). -/
def stichtagAmld4Umleitung : DatumZahl := 20170626
def stichtagAmlrGeltung : DatumZahl := 20270710

def zielnormAmld3VerweisInPad (datum : DatumZahl) : String :=
  if datum ≥ stichtagAmlrGeltung then
    "VO (EU) 2024/1624 (AMLR) / RL (EU) 2024/1640 (AMLD6)"
  else if datum ≥ stichtagAmld4Umleitung then
    "RL (EU) 2015/849 (AMLD4, Art. 66 Umleitung)"
  else
    "RL 2005/60/EG (AMLD3)"

/-! ## Live-Cross-Act-Brücke 1: PAD × `EuLawLean.PSD2` (Art. 114 Umleitung & Art. 66–67 Open Banking) -/

/-- Sämtliche Verweisstellen in der PAD auf die aufgehobene **RL 2007/64/EG (PSD1)** sowie
    systematische Einordnung der Verweise auf die aufgehobene **RL 2005/60/EG (AMLD3)**. -/
inductive PadPsd1Verweisstelle where
  /-- Art. 2 Nr. 4 PAD: Art. 4 Nr. 3 RL 2007/64/EG → Art. 4 Nr. 3 PSD2 (Zahlungsdienst). -/
  | art2Nr4_zahlungsdienst
  /-- Art. 2 Nr. 6 PAD: Art. 3 Buchst. g RL 2007/64/EG → Art. 3 Buchst. g PSD2. -/
  | art2Nr6_kontoverbundeneDienste
  /-- Art. 2 Nr. 7 PAD: Art. 4 Nr. 9 RL 2007/64/EG → Art. 4 Nr. 11 PSD2 (Zahlungsdienstleister). -/
  | art2Nr7_zahlungsdienstleister
  /-- Art. 2 Nr. 9 PAD: Art. 4 Nr. 23 RL 2007/64/EG → Art. 4 Nr. 14 PSD2 (Zahlungsinstrument). -/
  | art2Nr9_zahlungsinstrument
  /-- Art. 4 Abs. 1 PAD: Art. 42 Abs. 3 RL 2007/64/EG → Art. 52 Nr. 3 PSD2 (vorvertragliche Entgelte). -/
  | art4Abs1_entgeltinfoVorbehalt
  /-- Art. 5 Abs. 1 PAD: Art. 47–48 RL 2007/64/EG → Art. 57–58 PSD2 (Transaktionsinformationen). -/
  | art5Abs1_entgeltaufstellungVorbehalt
  /-- Art. 10 Abs. 4 Buchst. e & Art. 11 Abs. 2 PAD: Art. 45 Abs. 1, 6 RL 2007/64/EG → Art. 55 Abs. 1, 6 PSD2. -/
  | art10Und11_rahmenvertragKuendigung
  /-- Art. 10 Abs. 6 PAD: Art. 55 Abs. 2 RL 2007/64/EG → Art. 68 Abs. 2 PSD2 (Instrumentensperrung). -/
  | art10Abs6_instrumentenSperrung
  /-- Art. 12 Abs. 3 PAD: Art. 45 Abs. 2, 4, 6 RL 2007/64/EG → Art. 55 Abs. 2, 4, 6 PSD2 (Kündigungsentgelt). -/
  | art12Abs3_aufloesungsentgelt
  /-- Art. 19 Abs. 1 PAD: Gesamte RL 2007/64/EG → RL (EU) 2015/2366 (Basiskonto-Rahmenverträge). -/
  | art19Abs1_basiskontoRahmenvertrag
deriving DecidableEq, Repr

/-- Zielnorm eines PAD-Verweises auf PSD1 am Kalenderdatum `datum` (`YYYYMMDD`), unter direktem
    Aufruf von `EuLawLean.PSD2.psd2ZeitlichAnwendbarArt115`:
    * Vor dem 13. 1. 2018 (`< 20180113`): ursprüngliche Norm der RL 2007/64/EG (PSD1).
    * Ab dem 13. 1. 2018 (`≥ 20180113`): über **Art. 114 RL (EU) 2015/2366** i. V. m. Anhang II
      PSD2 umgeleitete Nachfolgenorm der PSD2! -/
def zielnormPsd1VerweisInPad (v : PadPsd1Verweisstelle) (datum : DatumZahl) : String :=
  if EuLawLean.PSD2.psd2ZeitlichAnwendbarArt115 datum then
    match v with
    | .art2Nr4_zahlungsdienst => "Art. 4 Nr. 3 RL (EU) 2015/2366 (PSD2)"
    | .art2Nr6_kontoverbundeneDienste => "Art. 3 Buchst. g RL (EU) 2015/2366 (PSD2)"
    | .art2Nr7_zahlungsdienstleister => "Art. 4 Nr. 11 RL (EU) 2015/2366 (PSD2)"
    | .art2Nr9_zahlungsinstrument => "Art. 4 Nr. 14 RL (EU) 2015/2366 (PSD2)"
    | .art4Abs1_entgeltinfoVorbehalt => "Art. 52 Nr. 3 RL (EU) 2015/2366 (PSD2)"
    | .art5Abs1_entgeltaufstellungVorbehalt => "Art. 57–58 RL (EU) 2015/2366 (PSD2)"
    | .art10Und11_rahmenvertragKuendigung => "Art. 55 Abs. 1 und 6 RL (EU) 2015/2366 (PSD2)"
    | .art10Abs6_instrumentenSperrung => "Art. 68 Abs. 2 RL (EU) 2015/2366 (PSD2)"
    | .art12Abs3_aufloesungsentgelt => "Art. 55 Abs. 2, 4 und 6 RL (EU) 2015/2366 (PSD2)"
    | .art19Abs1_basiskontoRahmenvertrag => "RL (EU) 2015/2366 (PSD2)"
  else
    match v with
    | .art2Nr4_zahlungsdienst => "Art. 4 Nr. 3 RL 2007/64/EG (PSD1)"
    | .art2Nr6_kontoverbundeneDienste => "Art. 3 Buchst. g RL 2007/64/EG (PSD1)"
    | .art2Nr7_zahlungsdienstleister => "Art. 4 Nr. 9 RL 2007/64/EG (PSD1)"
    | .art2Nr9_zahlungsinstrument => "Art. 4 Nr. 23 RL 2007/64/EG (PSD1)"
    | .art4Abs1_entgeltinfoVorbehalt => "Art. 42 Abs. 3 RL 2007/64/EG (PSD1)"
    | .art5Abs1_entgeltaufstellungVorbehalt => "Art. 47–48 RL 2007/64/EG (PSD1)"
    | .art10Und11_rahmenvertragKuendigung => "Art. 45 Abs. 1 und 6 RL 2007/64/EG (PSD1)"
    | .art10Abs6_instrumentenSperrung => "Art. 55 Abs. 2 RL 2007/64/EG (PSD1)"
    | .art12Abs3_aufloesungsentgelt => "Art. 45 Abs. 2, 4 und 6 RL 2007/64/EG (PSD1)"
    | .art19Abs1_basiskontoRahmenvertrag => "RL 2007/64/EG (PSD1)"

/-- **Live-Cross-Act-Projektion (PAD Art. 17 Abs. 1 UAbs. 2 & Abs. 7 × PSD2 Art. 66–67):**
    Prüft für ein konkretes PAD-Basiskonto (`m : BasiskontoMerkmaleArt17`), ob einem
    Drittdienstleister (PISP/AISP) das gesetzliche Open-Banking-Zugangsrecht über den Live-Aufruf
    von `EuLawLean.PSD2.openBankingZugangsrechtArt66_67` zusteht.
    Entscheidend ist die Gleichbehandlungspflicht des **Art. 17 Abs. 1 UAbs. 2 PAD**:
    * Bietet das Kreditinstitut anderen Verbraucherkonten Online-Banking an
      (`onlineFuerAndereVerbraucherkonten = true`), so *muss* auch das Basiskonto online zugänglich
      sein (`basiskontoOnlineZugaenglich = true`; anderenfalls verstößt es bereits gegen Art. 17
      Abs. 1 UAbs. 2 PAD), womit dem Verbraucher auch Open Banking nach Art. 66–67 PSD2 ohne
      Vertragszwang zwischen Drittdienstleister und Bank offensteht (`.ja`).
    * Nur bei einer reinen Filialbank ohne Online-System für sämtliche Verbraucherkonten
      (`onlineFuerAndereVerbraucherkonten = false`, `basiskontoOnlineZugaenglich = false`) ist ein
      reines Filial-Basiskonto nach Art. 17 PAD konform (`true`); in diesem Fall greift PSD2
      Art. 66–67 konsequenterweise für keines der Konten dieses Instituts (`.nein`). -/
def basiskontoOpenBankingZugangPsd2 (m : BasiskontoMerkmaleArt17)
    (dienst : EuLawLean.PSD2.OpenBankingDienstArt)
    (ausdruecklicheZustimmung : Bool) (vertragMitAspsp : Bool)
    (sichereIdentArt98 : Option Bool) (tppPflichten : Option Bool) : Ergebnis :=
  EuLawLean.PSD2.openBankingZugangsrechtArt66_67
    { dienst := dienst
    , zahlungskontoOnlineZugaenglich := m.basiskontoOnlineZugaenglich
    , ausdruecklicheZustimmungNutzer := ausdruecklicheZustimmung
    , vertragMitAspspBesteht := vertragMitAspsp
    , sichereIdentifizierungNachArt98 := sichereIdentArt98
    , tppPflichtenEingehalten := tppPflichten }

/-! ## Live-Cross-Act-Brücke 2: PAD × `EuLawLean.SEPA` (Art. 15 PAD vs. Art. 9 SEPA & Art. 10 Abs. 5 Buchst. c) -/

/-- Vergleichendes Schutzprofil zwischen **Art. 15 PAD** (Wohnsitz- oder Staatsangehörigkeits-
    Nichtdiskriminierung bei der Kontoeröffnung durch Kreditinstitute) und **Art. 9 SEPA-VO**
    (IBAN-Diskriminierungsverbot bei Euro-Überweisungen und Euro-Lastschriften, über Live-Aufruf
    von `EuLawLean.SEPA.ibanDiskriminierungVerbotenArt9`). -/
structure SchutzVergleichPadVsSepa where
  padArt15Verboten : Ergebnis
  sepaArt9Verboten : Ergebnis
deriving DecidableEq, Repr

/-- Live-Cross-Act-Funktion PAD Art. 10 Abs. 5 Buchst. c × SEPA-VO Art. 5 Abs. 3 Buchst. d:
    Beim innerstaatlichen Kontowechsel eines Verbrauchers informiert der empfangende ZDL den
    Verbraucher über seine Lastschrift-Schutzrechte (Betrags- und Periodizitätsgrenzen, Positiv- und
    Sperrlisten), deren Geltung direkt über `EuLawLean.SEPA.lastschriftSchutzrechtePflichtArt5Abs3d`
    festgestellt wird. -/
def kontowechselLastschriftHinweisPflichtArt10Abs5c (istVerbraucher : Bool)
    (lastschriftenUmfasst : Bool) (empfaengerStatus : EuLawLean.SEPA.NutzerStatus) : Bool :=
  let zahlerStatus : EuLawLean.SEPA.NutzerStatus :=
    if istVerbraucher then .verbraucher else .sonstigesUnternehmenOderBehoerde
  lastschriftenUmfasst &&
    EuLawLean.SEPA.lastschriftSchutzrechtePflichtArt5Abs3d zahlerStatus empfaengerStatus

/-! ## Live-Cross-Act-Brücke 3: PAD × `EuLawLean.Geoblocking` (Art. 1 Abs. 3 / Art. 4–5 vs. PAD Art. 15–16) -/

/-- Vergleichendes Schutzprofil zwischen **Geoblocking-VO (EU) 2018/302** (Art. 4 Abs. 1 und
    Art. 5 Abs. 1 mit der Bereichsausnahme für Finanzdienstleistungen nach Art. 1 Abs. 3 i. V. m.
    Art. 2 Abs. 2 Buchst. b RL 2006/123/EG) und **PAD Art. 15–16**. -/
structure SchutzVergleichPadVsGeoblocking where
  geoblockingAnwendbar : Ergebnis
  geoblockingArt4Verboten : Ergebnis
  geoblockingArt5Verboten : Ergebnis
  padArt15Verboten : Ergebnis
deriving DecidableEq, Repr

/-! ## Live-Cross-Act-Brücke 4: PAD × `EuLawLean.Verbandsklagen` (Anhang I Nr. (49) RL (EU) 2020/1828) -/

/-- Nummer der Zahlungskonten-Richtlinie 2014/92/EU in **Anhang I der Verbandsklagen-RL (EU)
    2020/1828** (`02020L1828-20260802`): **Nr. (49)** (vollständig ohne Artikelbeschränkung;
    Nr. (50) ist VO (EU) Nr. 1286/2014 PRIIP!). -/
def padAnhangINummerVerbandsklagen : Nat := 49

/-- Live-Prüfung der Eröffnung des Verbandsklage-Anwendungsbereichs für Verstöße gegen die PAD
    über direkten Aufruf von `EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2` und
    `EuLawLean.Verbandsklagen.istVerbraucherArt3Nr1`. -/
def padVerbandsklageEroeffnet (unternehmerVerstoss : Option Bool)
    (betroffenePerson : EuLawLean.Verbandsklagen.VerbraucherLageArt3Nr1)
    (kollektivinteressenBetroffen : Option Bool)
    (zeitstatus : EuLawLean.Verbandsklagen.VerstossZeitstatus) : Ergebnis :=
  let verbraucherOk := EuLawLean.Verbandsklagen.istVerbraucherArt3Nr1 betroffenePerson
  let lage : EuLawLean.Verbandsklagen.AnwendungsbereichLageArt2 :=
    { verstossDurchUnternehmer := unternehmerVerstoss
    , normInAnhangI := true -- Anhang I Nr. (49) RL (EU) 2020/1828
    , kollektivinteressenVerbraucherBetroffenOderBedroht := kollektivinteressenBetroffen
    , zeitstatus := zeitstatus
    , nationaleAusdehnungErwG18 := false }
  ergebnisUnd verbraucherOk (EuLawLean.Verbandsklagen.anwendungsbereichEroeffnetArt2 lage)

/-! ## Beweise, beidseitige Stichtagsgrenzen und vier Live-Cross-Act-Theoreme -/

/-- Art. 21–26: Behördenqualifikation (Zentralbank-Ausnahme vs. sonstige ZDL), abschließende
    Amtshilfe-Ablehnungsgründe, vorvertraglicher ADR-Zugang (ErwG 52) sowie ehrlich `.offen` bei
    unbestimmten Schranken der Sanktionsbekanntmachung (Art. 26 Abs. 2). -/
theorem art21_bis_art26_durchsetzung :
    -- Art. 21 Abs. 1: Nationale Zentralbank zulässig, Geschäftsbank (sonstiger ZDL) unzulässig:
    behoerdenBenennungZulaessigArt21 .nationaleZentralbank true false true = true ∧
    behoerdenBenennungZulaessigArt21 .sonstigerZahlungsdienstleister true false true = false ∧
    behoerdenBenennungZulaessigArt21 .staatlicheOderAnerkannteStelleKeinZdl false true true = true ∧
    behoerdenBenennungZulaessigArt21 .staatlicheOderAnerkannteStelleKeinZdl false false true = false ∧
    -- Art. 22 Abs. 4: Nur die drei abschließenden Ablehnungsgründe zulässig:
    amtshilfeAblehnungZulaessigArt22Abs4 .keinZulaessigerGrund = .nein ∧
    amtshilfeAblehnungZulaessigArt22Abs4 .anhaengigesGerichtsverfahren = .ja ∧
    amtshilfeAblehnungZulaessigArt22Abs4 (.souveranitaetSicherheitOrdnung none) = .offen ∧
    -- Art. 23: EBA-Befassung bei Ablehnung sofort `.ja`, bei ungeklärter Frist `.offen`:
    ebaBefassungZulaessigArt23 true none = .ja ∧
    ebaBefassungZulaessigArt23 false none = .offen ∧
    -- Art. 24 i. V. m. ErwG 52: ADR für Verbraucher bei PAD-Streitigkeiten (phasenunabhängig), nicht für Nicht-Verbraucher:
    adrZugangAnspruchArt24 true true = true ∧
    adrZugangAnspruchArt24 false true = false ∧
    -- Art. 26 Abs. 2: Sanktionsbekanntmachung ehrlich `.offen` bei ungeklärter Marktstabilität:
    sanktionBekanntmachungZulaessigArt26Abs2 (some false) (some false) = .ja ∧
    sanktionBekanntmachungZulaessigArt26Abs2 (some true) (some false) = .nein ∧
    sanktionBekanntmachungZulaessigArt26Abs2 none (some false) = .offen := by
  decide

/-- Art. 29–30: Beidseitige Stichtags- und Übergangsfristgrenzen für den allgemeinen
    Anwendungsbeginn (**18. 9. 2016**: `20160917` vs. `20160918`), Inkrafttreten/Art. 3
    (**17. 9. 2014**: `20140916` vs. `20140917`), Entgelttransparenz nach RTS (`8` vs. `9` Monate),
    Altdokumente-Übergang (`18` vs. `19` Monate) sowie AMLD3→AMLD4→AMLR-Umleitung. -/
theorem art29_stichtage_beidseitige_grenzen :
    padAllgemeinAnwendbarArt29 20160917 = false ∧
    padAllgemeinAnwendbarArt29 20160918 = true ∧
    padArt3AnwendbarArt29Abs2a 20140916 = false ∧
    padArt3AnwendbarArt29Abs2a 20140917 = true ∧
    entgelttransparenzAnwendbarNachRtsArt29Abs2b 8 = false ∧
    entgelttransparenzAnwendbarNachRtsArt29Abs2b 9 = true ∧
    altDokumentUebergangZulaessigArt29Abs2cd 18 = true ∧
    altDokumentUebergangZulaessigArt29Abs2cd 19 = false ∧
    zielnormAmld3VerweisInPad 20170625 = "RL 2005/60/EG (AMLD3)" ∧
    zielnormAmld3VerweisInPad 20170626 = "RL (EU) 2015/849 (AMLD4, Art. 66 Umleitung)" ∧
    zielnormAmld3VerweisInPad 20270710 = "VO (EU) 2024/1624 (AMLR) / RL (EU) 2024/1640 (AMLD6)" := by
  decide

/-- Universeller Cross-Act-Satz (Art. 114 PSD2 × sämtliche **10 Konstruktoren / 11
    PSD1-Verweisstellen** in der PAD):
    Für jede einzelne Verweisstelle `v` auf die aufgehobene RL 2007/64/EG schaltet die
    stichtagsabhängige Projektion am PSD2-Anwendungsstichtag `20180112` vs. `20180113`
    (`EuLawLean.PSD2.stichtagAnwendungPsd2Art115`) von der PSD1- auf die zugehörige
    PSD2-Nachfolgenorm um (konkrete Zielnormen nach Anhang II PSD2 sind in `cross_act_pad_vs_psd2`
    verifiziert). -/
theorem psd1_alle_verweise_umgeleitet_am_stichtag (v : PadPsd1Verweisstelle) :
    zielnormPsd1VerweisInPad v 20180112 ≠ zielnormPsd1VerweisInPad v 20180113 := by
  cases v <;> decide

/-- **Live-Cross-Act-Satz 1 (PAD × `EuLawLean.PSD2`):**
    1. **Umleitung nach Art. 114 PSD2 am Stichtag `20180112` vs. `20180113`:** Sämtliche
       PSD1-Verweise in der PAD (z. B. Art. 10 Abs. 6 PAD → Art. 55 Abs. 2 PSD1; Art. 12 Abs. 3
       PAD → Art. 45 Abs. 2, 4, 6 PSD1) schalten am PSD2-Anwendungsstichtag (`stichtagAnwendungPsd2Art115`)
       automatisch auf die PSD2-Nachfolgenormen (Art. 68 Abs. 2 PSD2 bzw. Art. 55 Abs. 2, 4, 6
       PSD2) um (`V | W1 | B1`).
    2. **Open-Banking-Brücke (Art. 17 Abs. 1 UAbs. 2 & Abs. 7 PAD × Art. 66–67 PSD2):**
       * Bei einer reinen Filialbank ohne Online-System für sämtliche Verbraucherkonten
         (`onlineFuerAndereVerbraucherkonten = false`) ist ein Offline-Basiskonto nach Art. 17 PAD
         konform (`true`) und unterfällt PSD2 Art. 66–67 nicht (`.nein`).
       * Bietet die Bank dagegen Online-Banking für andere Verbraucherkonten an, verstößt ein
         rein offline geführtes Basiskonto bereits gegen **Art. 17 Abs. 1 UAbs. 2 PAD** (`false`).
       * Gewährt sie — wie geboten — Online-Zugang auch für das Basiskonto
         (`basiskontoOnlineZugaenglich = true`), erfüllt sie Art. 17 (`true`) und eröffnet zugleich
         Open Banking nach Art. 66–67 PSD2 (`.ja`) ohne Vertragspflicht zwischen TPP und Bank. -/
theorem cross_act_pad_vs_psd2 :
    -- 1. Stichtagsumleitung Art. 114 PSD2 (`20180112` vs. `20180113`):
    zielnormPsd1VerweisInPad .art10Abs6_instrumentenSperrung 20180112 =
      "Art. 55 Abs. 2 RL 2007/64/EG (PSD1)" ∧
    zielnormPsd1VerweisInPad .art10Abs6_instrumentenSperrung 20180113 =
      "Art. 68 Abs. 2 RL (EU) 2015/2366 (PSD2)" ∧
    zielnormPsd1VerweisInPad .art12Abs3_aufloesungsentgelt 20180113 =
      "Art. 55 Abs. 2, 4 und 6 RL (EU) 2015/2366 (PSD2)" ∧
    -- 2. Basiskonto (Filialbank vs. rechtswidrig offline vs. online) in Live-Interaktion mit PSD2 Art. 66–67:
    let basiskontoReineFilialbank : BasiskontoMerkmaleArt17 :=
      ⟨true, true, true, true, true, true, true, true, true, false, false⟩
    let basiskontoRechtswidrigOffline : BasiskontoMerkmaleArt17 :=
      { basiskontoReineFilialbank with onlineFuerAndereVerbraucherkonten := true }
    let basiskontoOnline : BasiskontoMerkmaleArt17 :=
      { basiskontoRechtswidrigOffline with basiskontoOnlineZugaenglich := true }
    basiskontoMindestfunktionenErfuelltArt17 basiskontoReineFilialbank = true ∧
    basiskontoOpenBankingZugangPsd2 basiskontoReineFilialbank .zahlungsausloesedienstPIS
      true false (some true) (some true) = .nein ∧
    basiskontoMindestfunktionenErfuelltArt17 basiskontoRechtswidrigOffline = false ∧
    basiskontoMindestfunktionenErfuelltArt17 basiskontoOnline = true ∧
    basiskontoOpenBankingZugangPsd2 basiskontoOnline .zahlungsausloesedienstPIS
      true false (some true) (some true) = .ja ∧
    basiskontoOpenBankingZugangPsd2 basiskontoOnline .kontoinformationsdienstAIS
      true false (some true) (some true) = .ja := by
  decide

/-- **Live-Cross-Act-Satz 2 (PAD × `EuLawLean.SEPA`):**
    Beweist die wechselseitige Komplementarität beider Rechtsakte im Binnenmarkt für
    Zahlungskonten und Zahlungen in allen drei Richtungen:
    1. **Kontoeröffnung eines in Österreich wohnhaften Verbrauchers bei einer polnischen Bank
       (Nicht-Euro-Währung `PLN`) oder deutschen Bank:** Verweigert das Kreditinstitut den Zugang
       wegen des ausländischen Wohnsitzes, greift **PAD Art. 15** (`.ja`), während **SEPA Art. 9**
       mangels Euro-Zahlungsvorgangs / mangels Währung Euro nicht greift (`.nein`).
    2. **IBAN-Diskriminierung durch einen Energieversorger bei Euro-SEPA-Lastschrift** (Live-Zeuge
       `EuLawLean.SEPA.beispielIbanDiskriminierungLastschrift` und EuGH Rs. C-28/18
       `beispielOnlineTicketshopWohnsitzklausel`): **SEPA Art. 9 Abs. 2** greift (`.ja`), während
       **PAD Art. 15** nicht greift (`.nein`), weil der Energieversorger kein Kreditinstitut ist.
    3. **Kontowechsel-Hinweis auf SEPA-Lastschriftschutzrechte (Art. 10 Abs. 5 Buchst. c PAD ×
       `EuLawLean.SEPA.lastschriftSchutzrechtePflichtArt5Abs3d`):** Bei Verbrauchern greift die
       Hinweispflicht zwingend (`true`), bei reinen B2B-Konten hingegen nicht (`false`). -/
theorem cross_act_pad_vs_sepa :
    let sepaNichtEuro : EuLawLean.SEPA.IbanDiskriminierungAnfrageArt9 :=
      { geltung :=
          { waehrung := .sonstigeWaehrung "PLN"
          , zahlungsart := .ueberweisung
          , zdlSitz := .zweiZdl (.mitgliedstaat .AT) (.mitgliedstaat .PL)
          , ausnahme := .keineAusnahme }
      , rolle := .empfaengerBeiUeberweisung
      , gibtKontoMitgliedstaatVor := true
      , mittelbareVorgabeWohnsitz := false
      , kontoStaat := .mitgliedstaat .AT
      , erreichbarkeit :=
          { zahlungsart := .ueberweisung
          , fuerInlandszahlungErreichbar := true
          , fuerVerbraucherAlsZahlerVerfuegbar := none } }
    let fallKontoeroeffnung : SchutzVergleichPadVsSepa :=
      { padArt15Verboten :=
          diskriminierungVerbotenArt15 .systematischArt16Abs2Erweitert .kreditinstitut true
            .antragOderZugangSatz1 .unionsbuergerMitAufenthaltsrecht true .wohnsitz
      , sepaArt9Verboten :=
          EuLawLean.SEPA.ibanDiskriminierungVerbotenArt9
            .eughC28_18InklMittelbareWohnsitzvorgabe .normativePflichtArt3Abs3 sepaNichtEuro }
    let fallEnergieversorger : SchutzVergleichPadVsSepa :=
      { padArt15Verboten :=
          diskriminierungVerbotenArt15 .systematischArt16Abs2Erweitert .keinZdl true
            .antragOderZugangSatz1 .unionsbuergerMitAufenthaltsrecht true .wohnsitz
      , sepaArt9Verboten :=
          EuLawLean.SEPA.ibanDiskriminierungVerbotenArt9
            .eughC28_18InklMittelbareWohnsitzvorgabe .normativePflichtArt3Abs3
            EuLawLean.SEPA.beispielIbanDiskriminierungLastschrift }
    -- Richtung 1: PAD Art. 15 greift, SEPA Art. 9 greift nicht:
    fallKontoeroeffnung.padArt15Verboten = .ja ∧
    fallKontoeroeffnung.sepaArt9Verboten = .nein ∧
    -- Richtung 2: SEPA Art. 9 greift, PAD Art. 15 greift nicht:
    fallEnergieversorger.sepaArt9Verboten = .ja ∧
    fallEnergieversorger.padArt15Verboten = .nein ∧
    -- Richtung 3: Live-Verzahnung Art. 10 Abs. 5 Buchst. c PAD × Art. 5 Abs. 3 Buchst. d SEPA-VO:
    kontowechselLastschriftHinweisPflichtArt10Abs5c true true .sonstigesUnternehmenOderBehoerde = true ∧
    kontowechselLastschriftHinweisPflichtArt10Abs5c false true .sonstigesUnternehmenOderBehoerde = false := by
  decide

/-- **Live-Cross-Act-Satz 3 (PAD × `EuLawLean.Geoblocking`):**
    Beweist das exakte Zusammenspiel von Bereichsausnahme in **Art. 1 Abs. 3 Geoblocking-VO**
    (Finanzdienstleistungen inkl. Bank- und Zahlungsdiensten nach Art. 2 Abs. 2 Buchst. b
    RL 2006/123/EG) und sektoraler Nichtdiskriminierung nach **Art. 15–16 PAD**:
    1. **Wohnsitzdiskriminierung durch ein Kreditinstitut bei der Online-Kontoeröffnung:** Sowohl
       `Geoblocking.verordnungAnwendbar` als auch `Geoblocking.ungleichbehandlungVerbotenArt4`
       und `Geoblocking.zahlungsdiskriminierungVerbotenArt5Abs1` liefern wegen
       `Taetigkeitsart.finanzdienstleistung` zwingend `.nein` — für **Kreditinstitute** (Art. 1
       Abs. 4 Satz 1 PAD) schließt **PAD Art. 15** diese Lücke (`.ja`).
    2. **Verbleibende Schutzlücke bei E-Geld- und Zahlungsinstituten (ohne mitgliedstaatliche
       Ausweitung nach Art. 1 Abs. 4 UAbs. 2 PAD):** Bei einem `.sonstigerZahlungsdienstleister`
       liefern **sowohl** die Geoblocking-VO (Finanzdienstleistungsausnahme) **als auch** PAD
       Art. 15 (Kapitel IV nur für Kreditinstitute, `nationaleAusweitungKapIV = some false`)
       zwingend `.nein`!
    3. **Umgekehrt beim regulären Online-Warenkauf mit ausländischer EU-Überweisung:**
       `Geoblocking.zahlungsdiskriminierungVerbotenArt5Abs1` greift (`.ja`), während **PAD
       Art. 15** gegenüber dem Online-Händler (`.keinZdl`) nicht greift (`.nein`). -/
theorem cross_act_pad_vs_geoblocking :
    let geltungBank : EuLawLean.Geoblocking.GeltungsAnfrage :=
      { taetigkeit := .finanzdienstleistung
      , kundenKategorie := .verbraucher (.mitgliedstaat .AT) (.mitgliedstaat .AT)
      , erwerbInnerhalbDerUnion := true
      , verwendungszweck := .ausschliesslichEndnutzung
      , anbieterSitz := .mitgliedstaat .DE
      , reinInlaendischerSachverhalt := false
      , stichtag := 20260101 }
    let anfrageArt4Bank : EuLawLean.Geoblocking.WarenUndDiensteAnfrage :=
      { geltung := geltungBank
      , fallgruppe := .elektronischeDienstleistung .keineUrheberrechtsinhalte false
      , allgemeineGeschaeftsbedingungen := true
      , unterschiedlicheBedingungenAngewendet := true
      , grundIstKundenherkunft := true
      , gesetzlichesVerkaufsverbot := some false
      , verpflichtendeBuchpreisbindung := some false }
    let anfrageArt5Bank : EuLawLean.Geoblocking.ZahlungsAnfrageArt5 :=
      { geltung := geltungBank
      , zahlungsart := .ueberweisung
      , akzeptierteMethodeMarkeUndKategorie := true
      , authentifizierungPsd2Erfuellt := some true
      , akzeptierteWaehrung := true
      , unterschiedlicheZahlungsbedingungen := true
      , grund := .kundenHerkunft }
    let vergleichBank : SchutzVergleichPadVsGeoblocking :=
      { geoblockingAnwendbar :=
          EuLawLean.Geoblocking.verordnungAnwendbar .wortlautAusschliesslich geltungBank
      , geoblockingArt4Verboten :=
          EuLawLean.Geoblocking.ungleichbehandlungVerbotenArt4
            .wortlautAusschliesslich .strengSchwerpunktUrheberrecht anfrageArt4Bank
      , geoblockingArt5Verboten :=
          EuLawLean.Geoblocking.zahlungsdiskriminierungVerbotenArt5Abs1
            .wortlautAusschliesslich anfrageArt5Bank
      , padArt15Verboten :=
          diskriminierungVerbotenArt15 .systematischArt16Abs2Erweitert .kreditinstitut true
            .antragOderZugangSatz1 .unionsbuergerMitAufenthaltsrecht true .wohnsitz }
    let vergleichEgeldInstitut : SchutzVergleichPadVsGeoblocking :=
      { vergleichBank with
        padArt15Verboten :=
          diskriminierungVerbotenArt15 .systematischArt16Abs2Erweitert
            .sonstigerZahlungsdienstleister true .antragOderZugangSatz1
            .unionsbuergerMitAufenthaltsrecht true .wohnsitz none (some false) }
    let anfrageArt5Haendler : EuLawLean.Geoblocking.ZahlungsAnfrageArt5 :=
      { anfrageArt5Bank with
        geltung := { geltungBank with taetigkeit := .allgemeineWareOderDienstleistung }
        grund := .standortZahlungskonto (.mitgliedstaat .AT) }
    -- Richtung 1: Kreditinstitut — Geoblocking ausgeschlossen, PAD Art. 15 schützt:
    vergleichBank.geoblockingAnwendbar = .nein ∧
    vergleichBank.geoblockingArt4Verboten = .nein ∧
    vergleichBank.geoblockingArt5Verboten = .nein ∧
    vergleichBank.padArt15Verboten = .ja ∧
    -- Richtung 2: E-Geld-/Zahlungsinstitut ohne nationale Ausweitung — WEDER Geoblocking NOCH PAD Art. 15 schützt:
    vergleichEgeldInstitut.geoblockingAnwendbar = .nein ∧
    vergleichEgeldInstitut.padArt15Verboten = .nein ∧
    -- Richtung 3: Allgemeiner E-Commerce-Händler — Geoblocking Art. 5 schützt, PAD Art. 15 nicht:
    EuLawLean.Geoblocking.zahlungsdiskriminierungVerbotenArt5Abs1
      .wortlautAusschliesslich anfrageArt5Haendler = .ja ∧
    diskriminierungVerbotenArt15 .systematischArt16Abs2Erweitert .keinZdl true
      .antragOderZugangSatz1 .unionsbuergerMitAufenthaltsrecht true .wohnsitz = .nein := by
  decide

/-- **Live-Cross-Act-Satz 4 (PAD × `EuLawLean.Verbandsklagen`, Anhang I Nr. (49)):**
    1. Verstöße von Kreditinstituten oder Zahlungsdienstleistern gegen die gesamte PAD
       (Anhang I **Nr. (49)** RL (EU) 2020/1828 — z. B. systematische Basiskonto-Verweigerung oder
       fehlende Entgeltinformation) eröffnen zugunsten von Verbrauchern zwingend den
       Verbandsklage-Anwendungsbereich (`.ja`), und zwar gemäß Art. 2 Abs. 1 Satz 3 RL (EU)
       2020/1828 **auch nach Einstellung des Verstoßes vor Klageerhebung**!
    2. Für Nicht-Verbraucher (z. B. juristische Personen / Unternehmen) ist die unionsrechtliche
       Verbandsklage wegen Art. 3 Nr. 1 RL (EU) 2020/1828 ausgeschlossen (`.nein`); auch die PAD
       selbst erfasst nur Verbraucherkonten (Art. 1 Abs. 6 i. V. m. Art. 2 Nr. 3 und ErwG 12). -/
theorem cross_act_pad_vs_verbandsklagen :
    let verbraucher : EuLawLean.Verbandsklagen.VerbraucherLageArt3Nr1 :=
      ⟨true, some true⟩
    let unternehmen : EuLawLean.Verbandsklagen.VerbraucherLageArt3Nr1 :=
      ⟨false, some false⟩
    padAnhangINummerVerbandsklagen = 49 ∧
    padVerbandsklageEroeffnet (some true) verbraucher (some true) .fortdauernd = .ja ∧
    padVerbandsklageEroeffnet (some true) verbraucher (some true) .vorKlageerhebungEingestellt = .ja ∧
    padVerbandsklageEroeffnet (some true) unternehmen (some true) .fortdauernd = .nein ∧
    padVerbandsklageEroeffnet (some true) verbraucher none .fortdauernd = .offen := by
  decide

end EuLawLean.Zahlungskonten
