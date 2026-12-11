import EuLawLean.ESPR.GeltungOekodesignUndProduktpass
import EuLawLean.ESPR.VernichtungsverbotUndWirtschaftsakteure
import EuLawLean.PPWR.RecyclingUndStoffe
import EuLawLean.PPWR.LeerraumUndFormate
import EuLawLean.RechtAufReparatur.Reparaturpflicht
import EuLawLean.DSA.Begriffe
import EuLawLean.DSA.Haftung
import EuLawLean.DSA.Pflichten
import EuLawLean.GPSR.AkteureUndMarktplaetze
import EuLawLean.Warenkauf.GeltungUndVertragsmaessigkeit
import EuLawLean.Warenkauf.AbhilfenUndGarantien
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen
import EuLawLean.Verbandsklagen.FinanzierungVerjaehrungVergleich
import EuLawLean.CPC.GeltungUndBefugnisse
import EuLawLean.CPC.AnhangUndDurchsetzungsbruecken

/-!
# Ökodesign-Verordnung (ESPR): Marktüberwachung, Schutzklausel, Sanktionen, Verbraucherrechtsschutz, Übergangsrecht & 5 Cross-Act-Brücken

Rechtsakte und Fassungen:
* Verordnung (EU) 2024/1781 (ESPR), konsolidierte Fassung vom 28. 6. 2024 inkl. C1–C3
  (`02024R1781-20240628`); Erwägungsgründe aus Amtsblatt-Erstfassung (`32024R1781`).
* Verordnung (EU) 2025/40 (Verpackungsverordnung / PPWR), Amtsblatt vom 22. 1. 2025 (`32025R0040`).
* Richtlinie (EU) 2024/1799 (Recht auf Reparatur / R2R-RL), Amtsblatt vom 10. 7. 2024 (`32024L1799`).
* Verordnung (EU) 2022/2065 (Digital Services Act / DSA), Amtsblatt vom 27. 10. 2022 (`32022R2065`).
* Verordnung (EU) 2023/988 (Produktsicherheits-VO / GPSR), konsolidierte Fassung vom 29. 5. 2026
  (`02023R0988-20260529`).
* Richtlinie (EU) 2019/771 (Warenkauf-RL), konsolidierte Fassung vom 31. 7. 2026
  (`02019L0771-20260731`).
* Richtlinie (EU) 2020/1828 (Verbandsklagen-RL), konsolidierte Fassung vom 2. 8. 2026
  (`02020L1828-20260802`) sowie Erstfassung (`32020L1828`).
* Verordnung (EU) 2017/2394 (CPC-VO), konsolidierte Fassung vom 12. 9. 2026 (`02017R2394-20260912`).

Modellierte Bestimmungen:
* **Art. 41–42, Art. 56, Art. 59, Art. 61, Art. 66–71:** Konformitätsvermutung, Gemeinsame
  Spezifikationen (Rückfall-Voraussetzungen und Aufhebungspflicht nach Art. 42 Abs. 6),
  Notifizierungs-Einwandsfristen (2 Wochen mit Akkreditierung vs. 2 Monate ohne Akkreditierung),
  Marktüberwachung und Kostenerstattung (Art. 66 Abs. 3 UAbs. 2), 4-Jahres-Benchmarking
  (Art. 67, erster Bericht bis `19. 7. 2028`), nationales und Unions-Schutzklauselverfahren
  (Art. 69–70, 3-Monats-Einwandsfrist, C2/C3-Berichtigung in Art. 69 Abs. 5) sowie formale
  Nichtkonformität (Art. 71 Abs. 1, ausdrücklich vom Risikobegriff des Art. 2 Nr. 57 ausgenommen).
* **Art. 74, Art. 76–80:** Sanktionen (Art. 74: Geldbußen + zeitlich befristeter Ausschluss von
  der Vergabe öffentlicher Aufträge als Mindestkatalog), direkter Verbraucherschadensersatz
  (Art. 76: nur für Nichtkonformität mit Art.-4-delegierten Rechtsakten; explizite Lesart zur
  Kaskaden-Spannung zwischen Art. 76 Buchst. c „oder“ vs. ErwG 117 „keiner dieser
  Wirtschaftsteilnehmer“ sowie Nachweis der Direktversand-Schutzlücke), Änderung von Anhang I Nr. 27
  RL (EU) 2020/1828 (Art. 77 inkl. deutschem C1-ELI-Fehlverweis `eli/agree/2024/1781/oj`),
  Aufhebung RL 2009/125/EG (`18. 7. 2024`) und Übergangsfristen (`31. 12. 2026` / `31. 12. 2030` /
  Art. 79 Abs. 2 Sofortgeltung von Art. 3, 40, 66–71 ESPR / Art. 79 Abs. 4 10-Tage-Vorlagefrist).
* **5 Live Cross-Act-Brücken:**
  1. **ESPR × PPWR (`EuLawLean.PPWR.*`):** Verpackungen fallen in Art. 1 Abs. 2 ESPR (kein
     Ausschluss), unterliegen ab `12. 8. 2026` der sektoralen lex specialis PPWR, wobei ESPR nach
     ErwG 25 ESPR & ErwG 9 PPWR produktspezifische Verpackungsanforderungen (Anhang I Buchst. j/r)
     und den gemeinsamen DPP beisteuert.
  2. **ESPR × Recht auf Reparatur (`EuLawLean.RechtAufReparatur.*`):** Anhang-II-Abdeckungslücke
     für neue ESPR-delegierte Rechtsakte sowie scharfe Kaskaden-Asymmetrie bei Drittlandsherstellern
     (R2R Art. 5 Abs. 3 endet beim Vertreiber; ESPR Art. 76 endet beim Fulfilment-Dienstleister).
  3. **ESPR × DSA (`EuLawLean.DSA.*`) & GPSR (`EuLawLean.GPSR.*`):** KMU-Online-Marktplatz-Spannung
     zu Art. 30 DSA über Art. 35 Abs. 1 ESPR, Fristenkontrast zu GPSR Art. 22 (2 bzw. 3 Arbeitstage),
     fehlende Art.-31/32-DSA-Verweise, Suchmaschinen-Überschrift ohne Pflicht sowie Anhang-III-k-Fehlverweis
     auf Art. 15 statt Art. 16 GPSR.
  4. **ESPR × Warenkauf-RL (`EuLawLean.Warenkauf.*`):** Privatrechtliche Abbedingung objektiver
     Merkmale (Haltbarkeit, Reparierbarkeit) nach Art. 7 Abs. 5 Warenkauf-RL lässt das
     öffentlich-rechtliche Inverkehrbringungsverbot (Art. 3 Abs. 1 ESPR) und den direkten
     Verbraucherschadensersatz gegen den Hersteller (Art. 76 ESPR) unberührt.
  5. **ESPR × Verbandsklagen-RL (`EuLawLean.Verbandsklagen.*`) & CPC-VO (`EuLawLean.CPC.*`):**
     Exakte Ausweitung von Anhang I Nr. 27 RL (EU) 2020/1828 am `18. 7. 2024` (von nur Art. 14
     und Anhang I RL 2009/125/EG auf die gesamte VO (EU) 2024/1781) gegenüber vollständigem Fehlen
     der ESPR im CPC-Anhang (stattdessen Marktüberwachung über VO (EU) 2019/1020, ADCO und
     EU CSW-CERTEX).

Nicht modelliert:
* Batterieverordnungs-Änderung im Detail (Art. 78 ESPR → Art. 77 Abs. 10 VO (EU) 2023/1542;
  Batterieverordnung ist nicht eigenständig im Repository formalisiert).
* Nationale Umsetzung der Sanktionshöhen nach Art. 74 sowie zivilrechtliche Schadensberechnung
  und Verjährung im Rahmen des Art. 76 ESPR.
-/

namespace EuLawLean.ESPR

open EuLawLean

/-! ## Stichtage und Fristkonstanten (Kapitel IX, XI, XII und XIV) -/

/-- Art. 67 Abs. 3: Frist für den ersten 4-Jahres-Marktüberwachungs- und Benchmarking-Bericht:
    **19. Juli 2028**. -/
def stichtagErsterMarktueberwachungsbericht : DatumZahl := 20280719

/-- Art. 79 Abs. 1 Buchst. a Ziff. i: Befristete Fortgeltung bestimmter Normen der RL 2009/125/EG
    für 19 Produktgruppen (u. a. Photovoltaikmodule, Heizgeräte, Staubsauger, Computer, Server)
    bis einschließlich **31. Dezember 2026**. -/
def stichtagUebergang2009_125_Produktgruppen : DatumZahl := 20261231

/-- Art. 79 Abs. 1 Buchst. a Ziff. ii: Befristete Fortgeltung für technische Änderungen bestehender
    Durchführungsmaßnahmen nach Art. 15 RL 2009/125/EG bis einschließlich **31. Dezember 2030**. -/
def stichtagUebergang2009_125_TechAenderungen : DatumZahl := 20301231

/-- Art. 56 Abs. 5: Einwandsfrist gegen Notifizierungen mit Akkreditierungsurkunde in Tagen
    (`2 Wochen = 14 Tage`). -/
def notifizierungEinwandMitAkkreditierungTage : Nat := 14

/-- Art. 56 Abs. 5: Einwandsfrist gegen Notifizierungen ohne Akkreditierung in Monaten (`2`). -/
def notifizierungEinwandOhneAkkreditierungMonate : Nat := 2

/-- Art. 69 Abs. 7: Regel-Einwandsfrist im Schutzklauselverfahren in Monaten (`3`). -/
def schutzklauselEinwandsfristMonateArt69 : Nat := 3

/-- Art. 79 Abs. 4: Vorlagefrist für Alt-Konformitätsunterlagen nach RL 2009/125/EG in Tagen
    (`10`) über `10 Jahre` ab Herstellung des letzten Exemplars. -/
def fristAltUnterlagenTageArt79Abs4 : Nat := 10

/-! ## Wörtliche Zitate (`02024R1781-20240628`, `32024R1781` und Brückenakte) -/

def art2_57_risiko : Zitat := zitat "02024R1781-20240628" "Art. 2 Nr. 57"
  "„Produkt, mit dem ein Risiko verbunden ist“ ein Produkt, das durch Nichteinhaltung einer in \
  dieser Verordnung oder im Einklang mit ihr festgelegten Ökodesignanforderung, mit Ausnahme der \
  in Artikel 71 Absatz 1 aufgeführten Anforderungen, die Umwelt oder andere durch diese \
  Anforderung geschützte öffentliche Interessen beeinträchtigen könnte;"

def art42_6_aufhebung : Zitat := zitat "02024R1781-20240628" "Art. 42 Abs. 6"
  "Wird die Fundstelle einer harmonisierten Norm im Amtsblatt der Europäischen Union \
  veröffentlicht, so hebt die Kommission die in Absatz 1 genannten Durchführungsrechtsakte oder \
  Teile davon, die die gleichen Ökodesign-Anforderungen, grundlegenden Anforderungen für digitale \
  Produktpässe und Anforderungen für Prüf-, Mess- oder Berechnungsmethoden betreffen, auf."

def art56_5_einwand : Zitat := zitat "02024R1781-20240628" "Art. 56 Abs. 5"
  "Die betreffende Konformitätsbewertungsstelle darf die Tätigkeiten einer notifizierten Stelle \
  ausführen, wenn weder die Kommission noch die übrigen Mitgliedstaaten bei Vorliegen einer \
  Akkreditierungsurkunde innerhalb von zwei Wochen nach einer Notifizierung oder bei \
  Nichtvorliegen einer Akkreditierung innerhalb von zwei Monaten nach einer Notifizierung Einwände \
  erheben."

def art66_3_kosten : Zitat := zitat "02024R1781-20240628" "Art. 66 Abs. 3"
  "Im Fall der Nichtkonformität mit den gemäß Artikel 4 erlassenen delegierten Rechtsakten sind \
  die Marktüberwachungsbehörden berechtigt, sich die Kosten der Dokumentenüberprüfung und der \
  physischen Produktprüfungen von dem verantwortlichen Wirtschaftsteilnehmer erstatten zu lassen."

def art67_3_bericht : Zitat := zitat "02024R1781-20240628" "Art. 67 Abs. 3"
  "Der erste dieser Berichte ist bis zum 19. Juli 2028 zu veröffentlichen."

def art69_5_der_risikos : Zitat := zitat "02024R1781-20240628" "Art. 69 Abs. 5"
  "insbesondere die zur Identifizierung des nichtkonformen Produkts erforderlichen Daten, die \
  Herkunft des Produkts, die Art der behaupteten Nichtkonformität und der Risikos, die Art und \
  Dauer der ergriffenen nationalen Maßnahmen sowie die von dem betreffenden Wirtschaftsteilnehmer \
  vorgebrachten Argumente."

def art69_7_einwand : Zitat := zitat "02024R1781-20240628" "Art. 69 Abs. 7"
  "Erhebt weder ein Mitgliedstaat noch die Kommission innerhalb von drei Monaten nach Erhalt der \
  in Absatz 4 genannten Informationen Einwand gegen eine vorläufige Maßnahme eines Mitgliedstaats, \
  so gilt diese Maßnahme als gerechtfertigt."

def art69_7_s2_abweichende_frist : Zitat := zitat "02024R1781-20240628" "Art. 69 Abs. 7"
  "Diese vorläufige Maßnahme kann einen anderen Zeitraum als drei Monate vorsehen, um den \
  Besonderheiten der betreffenden Produkte oder Anforderungen Rechnung zu tragen."

def art71_1_formal : Zitat := zitat "02024R1781-20240628" "Art. 71 Abs. 1"
  "Ein Mitgliedstaat fordert den betreffenden Wirtschaftsteilnehmer dazu auf, die jeweilige \
  Nichtkonformität zu beenden, falls er einen der folgenden Fälle feststellt:"

def art74_3_sanktionen : Zitat := zitat "02024R1781-20240628" "Art. 74 Abs. 3"
  "Die Mitgliedstaaten müssen bei Verstößen gegen diese Verordnung mindestens die folgenden \
  Sanktionen verhängen können: a) Geldbußen, b) den zeitlich befristeten Ausschluss von der \
  Vergabe öffentlicher Aufträge."

def art76_rechtsschutz : Zitat := zitat "02024R1781-20240628" "Art. 76"
  "Im Fall der Nichtkonformität eines Produkts mit den Ökodesign-Anforderungen, die in den gemäß \
  Artikel 4 erlassenen delegierten Rechtsakten festgelegt wurden, haften folgende \
  Wirtschaftsteilnehmer für dem Verbraucher entstandene Schäden: a) der Hersteller oder b) sofern \
  der Hersteller nicht in der Union niedergelassen ist, der Importeur oder der Bevollmächtigte \
  des Herstellers, wobei die Haftung des Herstellers unberührt bleibt, oder c) sofern der \
  Importeur nicht in der Union niedergelassen ist oder der Hersteller keinen Bevollmächtigten \
  hat, der Fulfilment-Dienstleister."

def art76_uabs2_unberuehrt : Zitat := zitat "02024R1781-20240628" "Art. 76"
  "Die Haftung dieser Wirtschaftsteilnehmer für Schäden lässt die Anwendung sonstiger \
  Rechtsbehelfe, die Verbrauchern nach Unionsrecht oder nationalem Recht zur Verfügung stehen, \
  unberührt."

def art77_verbandsklagen_de : Zitat := zitat "02024R1781-20240628" "Art. 77"
  "Anhang I Nummer 27 der Richtlinie (EU) 2020/1828 erhält folgende Fassung: „27. Verordnung (EU) \
  2024/1781 des Europäischen Parlaments und des Rates vom 13. Juni 2024 zur Schaffung eines \
  Rahmens für die Festlegung von Ökodesign-Anforderungen für nachhaltige Produkte, zur Änderung \
  der Richtlinie (EU) 2020/1828 und der Verordnung (EU) 2023/1542 und zur Aufhebung der \
  Richtlinie 2009/125/EG (ABl. L, 2024/1781, 28.6.2024, ELI: \
  http://data.europa.eu/eli/agree/2024/1781/oj).“"

def art79_1_aufhebung : Zitat := zitat "02024R1781-20240628" "Art. 79 Abs. 1"
  "Die Richtlinie 2009/125/EG wird mit Wirkung vom 18. Juli 2024 aufgehoben, davon ausgenommen sind"

def art79_1_b_fortgeltung : Zitat := zitat "02024R1781-20240628" "Art. 79 Abs. 1 Buchst. b"
  "bis diese Maßnahmen aufgehoben oder für überholt erklärt werden."

def art79_2_sofortgeltung : Zitat := zitat "02024R1781-20240628" "Art. 79 Abs. 2"
  "Die Artikel 3 und 40 sowie die Artikel 66 bis 71 der vorliegenden Verordnung gelten für \
  Produkte, die durch gemäß Artikel 15 der Richtlinie 2009/125/EG erlassene \
  Durchführungsmaßnahmen reguliert werden."

def art79_4_altunterlagen : Zitat := zitat "02024R1781-20240628" "Art. 79 Abs. 4"
  "muss der Hersteller innerhalb von zehn Tagen nach Erhalt einer Aufforderung der \
  Marktüberwachungsbehörden oder der Kommission für einen Zeitraum von zehn Jahren ab dem Datum \
  der Herstellung des letzten Exemplars der Produkte eine elektronische Fassung der Unterlagen \
  über die Konformitätsbewertung sowie die Konformitätserklärung zur Einsichtnahme bereitstellen."

def art80_inkrafttreten : Zitat := zitat "02024R1781-20240628" "Art. 80"
  "Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft."

def erwg117_kaskade : Zitat := zitat "32024R1781" "ErwG 117"
  "sollten Verbraucher, die aufgrund der Nichtkonformität eines Produkts mit den \
  Ökodesign-Anforderungen einen Schaden erlitten haben, das Recht haben, vom Hersteller des \
  Produkts oder, falls der Hersteller nicht in der Union niedergelassen ist, vom Importeur oder \
  vom Bevollmächtigten des Herstellers oder, falls keiner dieser Wirtschaftsteilnehmer in der \
  Union niedergelassen ist, vom Fulfilment-Dienstleister einen entsprechenden Schadenersatz zu \
  verlangen."

def erwg9_ppwr_espr : Zitat := zitat "32025R0040" "ErwG 9"
  "Diese Verordnung ergänzt die Verordnung (EU) 2024/1781 des Europäischen Parlaments und des \
  Rates (7), in der Verpackungen nicht als spezifische Produktkategorie behandelt werden."

def gpsr_art16_1 : Zitat := zitat "02023R0988-20260529" "Art. 16 Abs. 1"
  "Ein unter diese Verordnung fallendes Produkt darf nicht in Verkehr gebracht werden, es sei \
  denn, es gibt einen in der Union niedergelassenen Wirtschaftsakteur, der in Bezug auf jenes \
  Produkt für die in Artikel 4 Absatz 3 der Verordnung (EU) 2019/1020 genannten Aufgaben \
  verantwortlich ist."

def rad_erstfassung_nr27 : Zitat := zitat "32020L1828" "Anhang I Nr. (27)"
  "Richtlinie 2009/125/EG des Europäischen Parlaments und des Rates vom 21. Oktober 2009 zur \
  Schaffung eines Rahmens für die Festlegung von Anforderungen an die umweltgerechte Gestaltung \
  energieverbrauchsrelevanter Produkte (ABl. L 285 vom 31.10.2009, S. 10): Artikel 14 und Anhang I."

/-! ## 1. Konformitätsvermutung, Notifizierung, Marktüberwachung & Schutzklausel (Art. 41–71) -/

/-- Art. 42 Abs. 1: Voraussetzungen für den Erlass gemeinsamer Spezifikationen als Rückfalllösung. -/
def gemeinsameSpezifikationenZulaessigArt42 (normungsauftragErteilt : Bool)
    (auftragAbgelehntFristVersaeumtOderMangelhaft : Bool)
    (keineFundstelleVeroeffentlichtUndNichtErwartbar : Option Bool) : Ergebnis :=
  if !normungsauftragErteilt || !auftragAbgelehntFristVersaeumtOderMangelhaft then .nein
  else optionBoolZuErgebnis keineFundstelleVeroeffentlichtUndNichtErwartbar

/-- Art. 56 Abs. 5–6: Darf eine notifizierte Konformitätsbewertungsstelle ihre Tätigkeit aufnehmen?
    Mit Akkreditierungsurkunde nach 14 Tagen (2 Wochen), ohne Akkreditierung nach 2 Monaten
    (hier konservativ als `≥ 2` volle Monate modelliert), jeweils ohne Einwände und nach
    Aufnahme in das Kommissionsverzeichnis (Abs. 6). -/
def notifizierteStelleTaetigkeitsbefugtArt56 (mitAkkreditierung : Bool)
    (verstricheneTage : Nat) (verstricheneMonate : Nat)
    (einwandErhoben : Bool) (inVerzeichnisAufgenommen : Bool) : Bool :=
  if einwandErhoben || !inVerzeichnisAufgenommen then false
  else if mitAkkreditierung then verstricheneTage ≥ notifizierungEinwandMitAkkreditierungTage
  else verstricheneMonate ≥ notifizierungEinwandOhneAkkreditierungMonate

/-- Art. 2 Nr. 57, Art. 3 Abs. 1, Art. 69 und Art. 71 Abs. 1: Einordnung einer Nichtkonformität
    im Marktüberwachungsregime.
    * Nach Art. 2 Nr. 57 sind Verstöße gegen Art. 71 Abs. 1 ausdrücklich **kein** „Produkt, mit dem
      ein Risiko verbunden ist“.
    * Eine materielle Ökodesign-Nichtkonformität (Verstoß gegen Art. 3 Abs. 1) bleibt auch dann ein
      Rechtsverstoß, wenn im konkreten Fall kein Risiko i. S. d. Art. 2 Nr. 57 / Art. 69 vorliegt
      (`.materielleNichtkonformitaetOhneArt69Risiko` — allgemeine Marktüberwachungsbefugnisse nach
      Art. 16 VO (EU) 2019/1020 und Sanktionen nach Art. 74 ESPR; niemals `.keinVerstoss`!). -/
inductive NichtkonformitaetsVerfahren where
  | keinVerstoss
  | formaleNichtkonformitaetArt71
  | materielleNichtkonformitaetOhneArt69Risiko
  | schutzklauselRisikoArt69
  | offen
deriving DecidableEq, Repr

/-- Art. 2 Nr. 57, Art. 3 Abs. 1, Art. 69 Abs. 1 und Art. 71 Abs. 1: Bestimmt das einschlägige
    Marktüberwachungsverfahren. -/
def bestimmeVerfahrenArt69Vs71 (formalerMangelArt71Abs1 : Bool)
    (materielleOekodesignNichtkonformitaet : Option Bool)
    (beeintraechtigungUmweltOderOeffentlichesInteresse : Option Bool) :
    NichtkonformitaetsVerfahren :=
  match materielleOekodesignNichtkonformitaet, beeintraechtigungUmweltOderOeffentlichesInteresse with
  | some true, some true => .schutzklauselRisikoArt69
  | some true, some false => .materielleNichtkonformitaetOhneArt69Risiko
  | some true, none => .offen
  | some false, _ =>
    if formalerMangelArt71Abs1 then .formaleNichtkonformitaetArt71 else .keinVerstoss
  | none, _ =>
    if formalerMangelArt71Abs1 then .formaleNichtkonformitaetArt71 else .offen

/-- Art. 69 Abs. 7 Satz 1–2 & Art. 70 Abs. 1: Gilt eine vorläufige nationale
    Marktüberwachungsmaßnahme als gerechtfertigt?
    * Kein Einwand innerhalb der maßgeblichen Einwandsfrist (Regelfrist `3` Monate nach Satz 1,
      oder `abweichendeFristMonate` sofern die vorläufige Maßnahme nach **Art. 69 Abs. 7 Satz 2**
      einen anderen Zeitraum vorsieht) → `.ja`.
    * Einwand erhoben → Übergang ins Unions-Schutzklauselverfahren nach Art. 70 (`.offen` bis zum
      Durchführungsrechtsakt der Kommission). -/
def nationaleMassnahmeGerechtfertigtArt69 (verstricheneMonate : Nat) (einwandErhoben : Bool)
    (kommissionsBeschlussGerechtfertigt : Option Bool := none)
    (abweichendeFristMonate : Option Nat := none) : Ergebnis :=
  if einwandErhoben then optionBoolZuErgebnis kommissionsBeschlussGerechtfertigt
  else
    let frist := abweichendeFristMonate.getD schutzklauselEinwandsfristMonateArt69
    if verstricheneMonate ≥ frist then .ja
    else .offen

/-! ## 2. Sanktionen (Art. 74), Verbraucherschadensersatz (Art. 76) & Übergangsrecht (Art. 79–80) -/

/-- Art. 74 Abs. 1 und Abs. 3: Erfüllt ein nationales Sanktionsregime die unionsrechtlichen
    Mindestvorgaben (Geldbußen UND zeitlich befristeter Ausschluss von der Vergabe öffentlicher
    Aufträge sowie Wirksamkeit, Verhältnismäßigkeit und Abschreckung)? -/
def sanktionsRegimeKonformArt74 (geldbussenVorgesehen : Bool)
    (befristeterVergabeausschlussVorgesehen : Bool)
    (wirksamVerhaeltnismaessigAbschreckend : Option Bool) : Ergebnis :=
  if !geldbussenVorgesehen || !befristeterVergabeausschlussVorgesehen then .nein
  else optionBoolZuErgebnis wirksamVerhaeltnismaessigAbschreckend

/-- Auslegungslesart zur **Kaskaden-Spannung in Art. 76 Buchst. c ESPR vs. ErwG 117 & Art. 2
    Nr. 44** (identisch in DE, EN und FR):
    * **Isolierter Wortlaut (`isolierterWortlautDisjunktiv`):** Art. 76 Buchst. c formuliert ohne
      ausdrückliche Bedingung `!herstellerInUnion`: „sofern der Importeur nicht in der Union
      niedergelassen ist **oder** der Hersteller keinen Bevollmächtigten hat, der
      Fulfilment-Dienstleister.“ Bei strikt isolierter Lesart haftet der Fulfilment-Dienstleister
      sogar bei einem in der Union niedergelassenen Hersteller ohne Bevollmächtigten!
    * **Gestufte disjunktive Kaskadenlesart (`kaskadeDisjunktivOhneEuHersteller`):** Liest Buchst. c
      im Stufenanschluss an Buchst. b (Drittlandshersteller `!herstellerInUnion`), behält aber das
      disjunktive „oder“ bei — sodass der Fulfilment-Dienstleister bereits dann haftet, wenn ein
      EU-Importeur vorhanden ist, der Drittlandshersteller aber keinen Bevollmächtigten hat.
    * **Teleologisch-systematische Lesart (`erwg117Subsidiaer`):** Liest Art. 76 Buchst. c im
      Lichte von ErwG 117 („falls **keiner dieser Wirtschaftsteilnehmer** in der Union
      niedergelassen ist“) und Art. 2 Nr. 44 (jeder Importeur ist definitionsgemäß in der Union
      ansässig). Hinweis zur Rechtsprechung: Nach **EuGH Rs. C-162/97 (*Nilsson*), Rn. 54** können
      Erwägungsgründe allein nicht herangezogen werden, um vom eindeutigen Wortlaut des
      Verfügungsteils abzuweichen; hier eröffnet jedoch gerade der interne Widerspruch zu Art. 2
      Nr. 44 (definitorisches Importeur-Paradoxon) die systematisch-teleologische Auslegung. -/
inductive HaftungsKaskadeArt76Lesart where
  | isolierterWortlautDisjunktiv
  | kaskadeDisjunktivOhneEuHersteller
  | erwg117Subsidiaer
deriving DecidableEq, Repr

/-- Haftungsadressat nach Art. 76 ESPR für Schäden eines Verbrauchers infolge Nichtkonformität
    mit einem delegierten Rechtsakt nach Art. 4 ESPR. -/
structure HaftungsLageArt76 where
  /-- Besteht eine Nichtkonformität mit Ökodesign-Anforderungen aus einem **delegierten Rechtsakt
      nach Art. 4** (nicht bloß Art. 25 Vernichtungsverbot oder Alt-RL-2009/125-Maßnahme)? -/
  nichtkonformMitArt4DelegiertemAkt : Bool
  verbraucherSchadenEntstanden : Option Bool
  herstellerInUnion : Bool
  euImporteurVorhanden : Bool
  euBevollmaechtigterVorhanden : Bool
  euFulfilmentDienstleisterVorhanden : Bool
deriving DecidableEq, Repr

/-- Art. 76 Buchst. c: Greift die Schadensersatzhaftung des **Fulfilment-Dienstleisters** je nach
    Auslegungslesart (`isolierterWortlautDisjunktiv`, `kaskadeDisjunktivOhneEuHersteller` vs.
    `erwg117Subsidiaer`)? -/
def fulfilmentHaftetNachArt76 (lesart : HaftungsKaskadeArt76Lesart)
    (h : HaftungsLageArt76) : Ergebnis :=
  if !h.nichtkonformMitArt4DelegiertemAkt || !h.euFulfilmentDienstleisterVorhanden then .nein
  else
    let kaskadeAusgeloest : Bool :=
      match lesart with
      | .isolierterWortlautDisjunktiv =>
        !h.euImporteurVorhanden || !h.euBevollmaechtigterVorhanden
      | .kaskadeDisjunktivOhneEuHersteller =>
        !h.herstellerInUnion && (!h.euImporteurVorhanden || !h.euBevollmaechtigterVorhanden)
      | .erwg117Subsidiaer =>
        !h.herstellerInUnion && !h.euImporteurVorhanden && !h.euBevollmaechtigterVorhanden
    if !kaskadeAusgeloest then .nein
    else optionBoolZuErgebnis h.verbraucherSchadenEntstanden

/-- Art. 76: Besteht überhaupt mindestens ein **in der Union niedergelassener** Haftungsadressat
    nach Art. 76 ESPR?
    Hinweis: Nach Art. 76 Buchst. a bleibt der außerhalb der Union ansässige Hersteller materiell
    weiterhin haftbar (es handelt sich um eine *Durchsetzungslücke* ohne EU-Haftungsschuldner,
    nicht um einen Haftungsausschluss des Drittlandsherstellers). Öffentlich-rechtlich untersagen
    Art. 4 Abs. 1 und 5 VO (EU) 2019/1020 (i. V. m. Art. 79 Abs. 3 ESPR) sowie Art. 16 GPSR zudem
    das Inverkehrbringen ohne in der Union ansässige verantwortliche Person, sodass die
    Direktversand-Lücke rechtswidrigen Direktversand ohne EU-Anknüpfungspunkt betrifft. -/
def euHaftungsadressatVorhandenArt76 (h : HaftungsLageArt76) : Ergebnis :=
  if !h.nichtkonformMitArt4DelegiertemAkt then .nein
  else if h.herstellerInUnion || h.euImporteurVorhanden ||
          h.euBevollmaechtigterVorhanden || h.euFulfilmentDienstleisterVorhanden then
    optionBoolZuErgebnis h.verbraucherSchadenEntstanden
  else .nein

/-- Art. 79 Abs. 1 Buchst. a: Befristete Fortgeltung der **Kommissions-Erlassbefugnis** nach den
    Ermächtigungsnormen der RL 2009/125/EG (Art. 1, 2, 8 Abs. 2, 11, 14, 15, 18, 19, Anhänge I, II,
    IV, V, VII anstelle von Art. 1, 2, 4–13, 19, 20 ESPR).
    Strikte Trennung zu Buchst. b: Buchst. a regelt ausschließlich, bis wann die Kommission noch
    Maßnahmen unter RL 2009/125/EG erlassen oder ändern darf — **nicht** das für ein bereits
    reguliertes Produkt geltende Produktregime! -/
inductive AltErlassBefugnisKategorieArt79a where
  /-- Art. 79 Abs. 1 Buchst. a Ziff. i: Eine der 19 namentlich genannten Übergangs-Produktgruppen
      (u. a. PV-Module, Heizgeräte, Staubsauger, Computer, Server) — Erlassbefugnis bis
      einschließlich **31. Dezember 2026**. -/
  | neunzehnProduktgruppenBis2026
  /-- Art. 79 Abs. 1 Buchst. a Ziff. ii: Technische Änderungen bestehender Durchführungsmaßnahmen
      nach Art. 15 RL 2009/125/EG — Änderungsbefugnis bis einschließlich **31. Dezember 2030**. -/
  | technischeAenderungAltMassnahmeBis2030
  /-- Sonstige Produktgruppe ohne Übergangs-Erlassbefugnis nach Art. 79 Abs. 1 Buchst. a. -/
  | sonstigesProdukt
deriving DecidableEq, Repr

/-- Art. 79 Abs. 1 Buchst. a: Darf die Kommission zum `stichtag` noch Durchführungsmaßnahmen nach
    Art. 15 RL 2009/125/EG erlassen (Ziff. i) bzw. technisch ändern (Ziff. ii)? -/
def kommissionAltErlassBefugnisArt79Abs1a (stichtag : DatumZahl)
    (kat : AltErlassBefugnisKategorieArt79a) : Bool :=
  if stichtag < stichtagInkrafttreten then true
  else
    match kat with
    | .neunzehnProduktgruppenBis2026 => stichtag ≤ stichtagUebergang2009_125_Produktgruppen
    | .technischeAenderungAltMassnahmeBis2030 => stichtag ≤ stichtagUebergang2009_125_TechAenderungen
    | .sonstigesProdukt => false

/-- Art. 79 Abs. 1 Buchst. b & UAbs. 2: Gilt für ein Produkt, das von einer bestehenden (oder
    nach Buchst. a erlassenen) Durchführungsmaßnahme nach Art. 15 RL 2009/125/EG reguliert wird,
    das Produktregime der RL 2009/125/EG (Art. 1 Abs. 3, 2, 3 Abs. 1, 4, 5, 8, 9 Abs. 3, 10, 14,
    20, Anhänge IV–VI) fort?
    Unabhängig vom Ablauf der Erlassfristen des Buchst. a (`31. 12. 2026` / `31. 12. 2030`) gilt
    das Produktregime nach Buchst. b fort, **bis die jeweilige Durchführungsmaßnahme aufgehoben
    oder für überholt erklärt wird**! -/
def altProduktRegimeGiltArt79Abs1b (durchfuehrungsmassnahmeNachArt15Besteht : Bool)
    (aufgehobenOderFuerUeberholtErklaert : Bool) : Bool :=
  durchfuehrungsmassnahmeNachArt15Besteht && !aufgehobenOderFuerUeberholtErklaert

/-- Art. 79 Abs. 2: Gelten Art. 3 (freier Warenverkehr), Art. 40 (Umgehungsverbot) und
    Art. 66–71 (Marktüberwachung und Schutzklausel) der ESPR ab Inkrafttreten sofort auch für
    Produkte, die noch von Alt-Durchführungsmaßnahmen nach Art. 15 RL 2009/125/EG reguliert
    werden? -/
def esprArt3_40_66Bis71GeltenFuerAltMassnahme (stichtag : DatumZahl) : Bool :=
  stichtag ≥ stichtagInkrafttreten

/-- Art. 79 Abs. 4: Einhaltung der 10-Tage-Vorlagefrist für Alt-Konformitätsunterlagen. -/
def altUnterlagenVorlageKonformArt79Abs4 (tage : Nat) : Bool :=
  tage ≤ fristAltUnterlagenTageArt79Abs4

/-! ## 3. Fünf Live Cross-Act-Brücken (`PPWR`, `RechtAufReparatur`, `DSA` + `GPSR`, `Warenkauf`, `Verbandsklagen` + `CPC`) -/

/-! ### Brücke 1: ESPR × PPWR (`EuLawLean.PPWR.*`) -/

/-- Ergebnis der kombinierten ESPR- und PPWR-Prüfung für ein verpacktes Produkt. -/
structure EsprPpwrErgebnis where
  esprAnwendbar : Ergebnis
  ppwrRecyclingZulaessig : Ergebnis
  ppwrLeerraumZulaessig : Ergebnis
  gesamtInverkehrbringenZulaessig : Ergebnis
deriving DecidableEq, Repr

/-- **Brücke 1 (ESPR × PPWR):** Prüft ein verpacktes Produkt (physische Ware) gleichzeitig unter
    Art. 1 Abs. 2 ESPR (Verpackungen sind *nicht* aus dem ESPR-Anwendungsbereich ausgenommen;
    ErwG 25 ESPR & ErwG 9 PPWR) sowie unter der sektorspezifischen lex specialis PPWR
    (`PPWR.recyclingfaehigZulaessig` nach Art. 6 PPWR und `PPWR.leerraumZulaessig` nach Art. 24 PPWR).
    * **Wichtig (Art. 6 Abs. 3 & Art. 24 Abs. 1 PPWR):** Die PPWR-Geltungsstichtage hängen vom
      Inkrafttreten noch nicht erlassener delegierter bzw. Durchführungsrechtsakte ab (späterer
      Zeitpunkt von `1. 1. 2030` bzw. `1. 1. 2035` oder 24/36 Monate nach Inkrafttreten).
      Entsprechend werden `beginnStufen`, `beginnRaS` und `beginnArt24Abs1` ausdrücklich als
      `Option DatumZahl` (Standardwert `none` → `.offen`) übergeben und niemals hart verdrahtet! -/
def pruefeEsprPpwrBruecke (stichtag : DatumZahl) (dfrProzent : Nat)
    (packung : PPWR.VersandPackung) (esprKonform : Option Bool)
    (beginnStufen : Option DatumZahl := none)
    (beginnRaS : Option DatumZahl := none)
    (beginnArt24Abs1 : Option DatumZahl := none)
    (rasErfuelltAb2035 : Option Bool := none) : EsprPpwrErgebnis :=
  let esprGilt := esprAnwendbarArt1
    { stichtag := stichtag, kategorie := .physischeWare,
      inVerkehrGebrachtOderInBetriebGenommen := true }
  let recOk := PPWR.recyclingfaehigZulaessig stichtag dfrProzent .keine none
    beginnStufen beginnRaS rasErfuelltAb2035
  let leerOk := PPWR.leerraumZulaessig stichtag beginnArt24Abs1 packung
  let gesamt := ergebnisUnd (ergebnisUnd (optionBoolZuErgebnis esprKonform) recOk) leerOk
  { esprAnwendbar := esprGilt
    ppwrRecyclingZulaessig := recOk
    ppwrLeerraumZulaessig := leerOk
    gesamtInverkehrbringenZulaessig := gesamt }

/-! ### Brücke 2: ESPR × Recht auf Reparatur (`EuLawLean.RechtAufReparatur.*`) -/

/-- **Brücke 2 (ESPR × Recht auf Reparatur):** Kombiniert einen neuen ESPR-delegierten Rechtsakt
    (Art. 4 ESPR + Art. 76 Verbraucherschadensersatz) mit dem Reparaturanspruch nach Art. 5 Abs. 1
    und der Erfüllungskaskade nach Art. 5 Abs. 3 der Recht-auf-Reparatur-RL (`EuLawLean.RechtAufReparatur`).
    Zeigt zwei strukturelle Systemkontraste:
    1. **Anhang-II-Deckungslücke:** Solange eine neue ESPR-Produktgruppe nicht in Anhang II R2R
       aufgenommen wurde (`.nichtInAnhangII`), besteht kein R2R-Reparaturanspruch, wohl aber
       ESPR-Schadensersatz nach Art. 76.
    2. **Kaskaden-Asymmetrie bei Drittlandsherstellern:** R2R Art. 5 Abs. 3 greift subsidiär auf
       den **Vertreiber** durch (ohne Fulfilment-Dienstleister); ESPR Art. 76 greift subsidiär auf
       den **Fulfilment-Dienstleister** durch (ohne Vertreiber)!
    * **Offengelegte R2R-Parameter:** Verbrauchereigenschaft (`istVerbraucher`, Standard `true`),
      Lage außerhalb der Verkäuferhaftung nach Art. 10 RL 2019/771 (`ausserhalbVerkaeuferhaftung`,
      Standard `some true`), sachlicher Umfang Anhang II (`imUmfangAnhangII`, Standard `true`),
      Unmöglichkeit (`reparaturUnmoeglich`, Standard `false`) sowie legitime Faktoren für
      Ersatzteil- oder Reparaturbehinderungen nach Art. 5 Abs. 6 R2R (`ersatzteilLegitimeFaktoren`,
      Standard `none` → `.offen`) sind sämtlich ausdrücklich parametrisiert. -/
structure EsprR2RBrueckeErgebnis where
  r2rReparaturAnspruch : Ergebnis
  r2rAkteur : RechtAufReparatur.VerpflichteterAkteur
  esprArt76EuHaftung : Ergebnis
  r2rErsatzteilBehinderungZulaessig : Ergebnis
deriving DecidableEq, Repr

def pruefeEsprR2RBruecke (stichtag : DatumZahl) (r2rUmgesetzt : Option Bool)
    (ware : RechtAufReparatur.AnhangIIWare) (herstellerInUnion : Bool)
    (hatBevollmaechtigten : Bool) (hatImporteur : Bool) (hatFulfilment : Bool)
    (esprArt4Nichtkonform : Bool) (verbraucherSchaden : Option Bool)
    (istVerbraucher : Bool := true)
    (ausserhalbVerkaeuferhaftung : Option Bool := some true)
    (imUmfangAnhangII : Bool := true)
    (reparaturUnmoeglich : Bool := false)
    (ersatzteilLegitimeFaktoren : Option Bool := none) : EsprR2RBrueckeErgebnis :=
  let r2rAnspruch := RechtAufReparatur.reparaturAnspruchArt5 stichtag r2rUmgesetzt istVerbraucher
    ausserhalbVerkaeuferhaftung ware imUmfangAnhangII reparaturUnmoeglich
  let r2rAkt := RechtAufReparatur.verpflichteterAkteur herstellerInUnion hatBevollmaechtigten
    hatImporteur
  let esprHaft := euHaftungsadressatVorhandenArt76
    { nichtkonformMitArt4DelegiertemAkt := esprArt4Nichtkonform
      verbraucherSchadenEntstanden := verbraucherSchaden
      herstellerInUnion := herstellerInUnion
      euImporteurVorhanden := hatImporteur
      euBevollmaechtigterVorhanden := hatBevollmaechtigten
      euFulfilmentDienstleisterVorhanden := hatFulfilment }
  let ersatzteilOk := RechtAufReparatur.ersatzteilBehinderungZulaessig ersatzteilLegitimeFaktoren
  { r2rReparaturAnspruch := r2rAnspruch
    r2rAkteur := r2rAkt
    esprArt76EuHaftung := esprHaft
    r2rErsatzteilBehinderungZulaessig := ersatzteilOk }

/-! ### Brücke 3: ESPR × DSA (`EuLawLean.DSA.*`) & GPSR (`EuLawLean.GPSR.*`) -/

/-- Auslegungslesart zur **KMU-Spannung in Art. 35 Abs. 1 ESPR × Art. 29/30 DSA**:
    Art. 35 Abs. 1 ESPR erklärt ohne KMU-Vorbehalt „die allgemeinen Verpflichtungen gemäß den
    Artikeln 11 und 30 der Verordnung (EU) 2022/2065“ für Zwecke der ESPR für anwendbar —
    obwohl **Art. 29 DSA** Kleinst- und Kleinunternehmen von Art. 30 DSA (KYBC) befreit! -/
inductive LesartArt35EsprKMU where
  /-- Art. 35 Abs. 1 ESPR aktiviert Art. 30 DSA eigenständig für alle ESPR-Online-Marktplätze,
      unabhängig von der DSA-KMU-Ausnahme in Art. 29 DSA. -/
  | eigenstaendigeEsprPflichtAuchFuerKMU
  /-- Art. 35 Abs. 1 ESPR verweist nur deklaratorisch auf Art. 30 DSA i. V. m. Art. 29 DSA,
      sodass Kleinst- und Kleinunternehmen von Art. 30 DSA befreit bleiben. -/
  | akzessorischZurDsaArt29Ausnahme
deriving DecidableEq, Repr

/-- **Brücke 3 (ESPR × DSA × GPSR):** Prüft für einen `DSA.Anbieter` und eine Pflichtenkategorie
    des Art. 35 ESPR die operative Geltung:
    * `.kontaktstelleArt11DSA`: gilt über Art. 35 Abs. 1 UAbs. 1 i. V. m. Art. 11 DSA für alle
      Vermittlungsdienste einschl. Online-Suchmaschinen (`DSA.erfasst .wortlaut a .kontaktstelleBehoerden`).
    * `.kybcArt30DSA`: gilt nur für B2C-Online-Marktplätze (`a.stufe.istPlattform && a.fernabsatz`);
      bei Kleinst- und Kleinunternehmen divergieren die beiden `LesartArt35EsprKMU`-Lesarten.
    * `.kooperationUndMarktueberwachungArt35Abs1Bis3`: gilt laut Normtext von Art. 35 Abs. 1
      UAbs. 2, Abs. 2 und Abs. 3 ausschließlich für B2C-Online-Marktplätze (nicht Suchmaschinen). -/
def esprArt35PflichtGilt (lesart : LesartArt35EsprKMU) (a : DSA.Anbieter) :
    Art35PflichtTyp → Bool
  | .kontaktstelleArt11DSA =>
    DSA.erfasst .wortlaut a .kontaktstelleBehoerden
  | .kybcArt30DSA =>
    if !(a.stufe.istPlattform && a.fernabsatz) then false
    else
      match lesart with
      | .eigenstaendigeEsprPflichtAuchFuerKMU => true
      | .akzessorischZurDsaArt29Ausnahme => DSA.erfasst .wortlaut a .nachverfolgbarkeit
  | .kooperationUndMarktueberwachungArt35Abs1Bis3 =>
    a.stufe.istPlattform && a.fernabsatz

/-- **Brücke 3 Kurzform:** Prüft speziell die KYBC-Pflicht (Art. 35 Abs. 1 ESPR × Art. 30 DSA). -/
def esprArt35KybcGilt (lesart : LesartArt35EsprKMU) (a : DSA.Anbieter) : Bool :=
  esprArt35PflichtGilt lesart a .kybcArt30DSA

/-- Kleiner B2C-Online-Marktplatz (Kleinst- oder Kleinunternehmen) als Referenztestfall für den
    Dreifach-Kontrast DSA Art. 29 vs. GPSR Art. 22 vs. ESPR Art. 35. -/
def kleinerOnlineMarktplatz : DSA.Anbieter :=
  { stufe := .plattform, fernabsatz := true, kmu := .kleinOderKleinst }

/-! ### Brücke 4: ESPR × Warenkauf-RL (`EuLawLean.Warenkauf.*`) -/

/-- **Brücke 4 (ESPR × Warenkauf-RL):** Verknüpft die objektive Vertragsmäßigkeit nach Art. 7
    Warenkauf-RL (einschließlich wirksamer merkmalsbezogener Abweichungsvereinbarung nach
    Art. 7 Abs. 5 für Haltbarkeit und Reparierbarkeit) mit dem öffentlich-rechtlichen
    Inverkehrbringungsverbot des Art. 3 Abs. 1 ESPR und dem direkten Verbraucherschadensersatz
    nach Art. 76 ESPR.
    Zeigt: Eine nach Art. 7 Abs. 5 Warenkauf-RL wirksame privatrechtliche Abbedingung macht das
    Produkt zwar *kaufrechtlich* vertragsgemäß, beseitigt aber weder das Verbot des Art. 3 Abs. 1
    ESPR noch die Herstellerhaftung nach Art. 76 ESPR! -/
structure EsprWarenkaufErgebnis where
  warenkaufObjektivKonform : Ergebnis
  esprInverkehrbringenZulaessig : Ergebnis
  esprArt76HerstellerHaftung : Ergebnis
deriving DecidableEq, Repr

def pruefeEsprWarenkaufBruecke (o : Warenkauf.ObjektiveLageArt7)
    (esprArt4Konform : Bool) (verbraucherSchaden : Option Bool) : EsprWarenkaufErgebnis :=
  let wkOk := Warenkauf.objektivVertragsgemaessArt7 o
  let esprMarkt := marktHandlungZulaessigArt3 (some esprArt4Konform) false
    .inverkehrbringenOderInbetriebnahme
  let esprHaft := euHaftungsadressatVorhandenArt76
    { nichtkonformMitArt4DelegiertemAkt := !esprArt4Konform
      verbraucherSchadenEntstanden := verbraucherSchaden
      herstellerInUnion := true
      euImporteurVorhanden := false
      euBevollmaechtigterVorhanden := false
      euFulfilmentDienstleisterVorhanden := false }
  { warenkaufObjektivKonform := wkOk
    esprInverkehrbringenZulaessig := esprMarkt
    esprArt76HerstellerHaftung := esprHaft }

/-! ### Brücke 5: ESPR × Verbandsklagen-RL (`EuLawLean.Verbandsklagen.*`) & CPC-VO (`EuLawLean.CPC.*`) -/

/-- Status der Ökodesign-Vorschriften in **Anhang I Nr. 27 der Verbandsklagen-RL (EU) 2020/1828**
    im Zeitverlauf (vor vs. ab Inkrafttreten von Art. 77 ESPR am `18. 7. 2024`). -/
inductive EsprVerbandsklagenAnhangIStatus where
  /-- Vor dem `18. 7. 2024`: Anhang I Nr. 27 erfasste ausschließlich **Artikel 14 und Anhang I**
      der aufgehobenen RL 2009/125/EG (Verbraucherinformation und Ökodesign-Parameter). -/
  | altNurArt14UndAnhangIRL2009_125
  /-- Ab dem `18. 7. 2024` (Art. 77 i. V. m. Art. 80 ESPR): Anhang I Nr. 27 erfasst die **gesamte**
      VO (EU) 2024/1781 ohne Artikelbeschränkung (inkl. Art. 76, Art. 25, Art. 7/9). -/
  | gesamtVO2024_1781_Nr27
deriving DecidableEq, Repr

/-- Zeitparametrisierter Status der ESPR in Anhang I Nr. 27 RL (EU) 2020/1828. -/
def esprVerbandsklagenAnhangIStatus (stichtag : DatumZahl) : EsprVerbandsklagenAnhangIStatus :=
  if stichtag < stichtagInkrafttreten then .altNurArt14UndAnhangIRL2009_125
  else .gesamtVO2024_1781_Nr27

/-- Ist ein konkreter Ökodesign-Verstoß (etwa gegen Verbraucherschadensersatz Art. 76 oder
    Verbraucherinformationspflichten, außerhalb von Art. 14 / Anhang I RL 2009/125/EG) zum
    `stichtag` über Anhang I Nr. 27 RL (EU) 2020/1828 erfasst?
    Beachtet den allgemeinen Anwendungsstichtag der Verbandsklagen-RL (**25. Juni 2023**,
    `Verbandsklagen.stichtagAnwendungArt22Und24 = 20230625`, Art. 24 Abs. 1 UAbs. 2): Vor dem
    25. 6. 2023 war die Verbandsklagen-RL noch gar nicht anwendbar (`false`). -/
def esprVerstossInVerbandsklagenAnhangI (stichtag : DatumZahl)
    (nurAltArt14OderAnhangI : Bool) : Bool :=
  if stichtag < Verbandsklagen.stichtagAnwendungArt22Und24 then false
  else
    match esprVerbandsklagenAnhangIStatus stichtag with
    | .altNurArt14UndAnhangIRL2009_125 => nurAltArt14OderAnhangI
    | .gesamtVO2024_1781_Nr27 => true

/-- **Brücke 5 (ESPR × Verbandsklagen-RL × CPC-VO):** Prüft denselben grenzüberschreitenden
    ESPR-Verstoß parallel unter `Verbandsklagen.anwendungsbereichEroeffnetArt2` (unter Beachtung
    des Stichtags `25. 6. 2023` aus Art. 24 Abs. 1 UAbs. 2 RL (EU) 2020/1828 sowie der
    Beeinträchtigung von Kollektivinteressen der Verbraucher nach Art. 2 Abs. 1) und
    `CPC.cpcAnwendbarArt2` (gegenüber `02017R2394-20260912`, wo weder VO (EU) 2024/1781 noch
    RL 2009/125/EG im Anhang stehen; `esprImCpcAnhang = false`).
    * Wichtig: `kollektivinteressenVerbraucherBetroffenOderBedroht` ist ausdrücklich als
      `Option Bool` parametrisiert (bei rein umweltbezogenen Verstößen wie Art. 25 ist eine
      Beeinträchtigung von Verbraucher-Kollektivinteressen nach Art. 2 Abs. 1 RL (EU) 2020/1828
      offen bzw. fraglich → `none` liefert ehrlich `.offen`!). -/
def pruefeEsprDurchsetzungsBruecke (stichtag : DatumZahl)
    (nurAltArt14Verbraucherinfo : Bool)
    (kollektivinteressenVerbraucherBetroffenOderBedroht : Option Bool)
    (andereBetroffeneMS : Nat) :
    Ergebnis × Ergebnis :=
  let radErgebnis :=
    if stichtag < Verbandsklagen.stichtagAnwendungArt22Und24 then .nein
    else
      Verbandsklagen.anwendungsbereichEroeffnetArt2
        { verstossDurchUnternehmer := some true
          normInAnhangI := esprVerstossInVerbandsklagenAnhangI stichtag nurAltArt14Verbraucherinfo
          kollektivinteressenVerbraucherBetroffenOderBedroht :=
            kollektivinteressenVerbraucherBetroffenOderBedroht
          zeitstatus := .fortdauernd
          nationaleAusdehnungErwG18 := false }
  let cpcErgebnis := CPC.cpcAnwendbarArt2
    { stichtag := stichtag
      normImAnhangErfasst := false
      verbraucherB2C := true
      kollektivinteressenGeschaedigtOderDrohend :=
        kollektivinteressenVerbraucherBetroffenOderBedroht
      zeitstatus := .fortdauernd
      andereBetroffeneMSZuAnknuepfung := andereBetroffeneMS
      anknuepfungsMSVerbraucherBetroffen := true
      gleichzeitigeBetroffeneMS := andereBetroffeneMS + 1
      gemeinsameMerkmaleArt3Nr3b := some true
      betroffeneUnionsbevoelkerung := 100
      gesamtUnionsbevoelkerung := 450 }
  (radErgebnis, cpcErgebnis)

/-! ## Bewiesene Kern-, Cliff- und Cross-Act-Brückentheoreme -/

/-- Art. 56 Abs. 5: Beidseitige Einwandsfrist-Cliffs für notifizierte Stellen (13 vs. 14 Tage mit
    Akkreditierung; 1 vs. 2 Monate ohne Akkreditierung). -/
theorem notifizierung_einwandsfristen_cliffs :
    notifizierteStelleTaetigkeitsbefugtArt56 true 13 0 false true = false ∧
    notifizierteStelleTaetigkeitsbefugtArt56 true 14 0 false true = true ∧
    notifizierteStelleTaetigkeitsbefugtArt56 false 45 1 false true = false ∧
    notifizierteStelleTaetigkeitsbefugtArt56 false 60 2 false true = true := by
  decide

/-- Art. 2 Nr. 57, Art. 3 Abs. 1, Art. 69 und Art. 71 Abs. 1:
    1. Bloße formale Nichtkonformität löst das Verfahren nach Art. 71 aus.
    2. Materielle Nichtkonformität mit Risiko löst Art. 69 aus.
    3. Materielle Nichtkonformität *ohne* festgestelltes Art.-69-Risiko bleibt ein Verstoß
       (`.materielleNichtkonformitaetOhneArt69Risiko`), niemals `.keinVerstoss`! -/
theorem formale_nichtkonformitaet_kein_risikoverfahren :
    bestimmeVerfahrenArt69Vs71 true (some false) (some false) = .formaleNichtkonformitaetArt71 ∧
    bestimmeVerfahrenArt69Vs71 false (some true) (some true) = .schutzklauselRisikoArt69 ∧
    bestimmeVerfahrenArt69Vs71 false (some true) (some false) =
      .materielleNichtkonformitaetOhneArt69Risiko := by
  decide

/-- Universeller Sicherheitsnachweis zu Art. 3 Abs. 1 vs. Art. 69/71: Besteht eine materielle
    Ökodesign-Nichtkonformität (`some true`), liefert das Modell niemals `.keinVerstoss`. -/
theorem materielle_nichtkonformitaet_nie_keinVerstoss (formal : Bool) (risiko : Option Bool) :
    bestimmeVerfahrenArt69Vs71 formal (some true) risiko ≠ .keinVerstoss := by
  cases formal <;> cases risiko with
  | none => decide
  | some b => cases b <;> decide

/-- Art. 69 Abs. 7 Satz 1–2: Beidseitiger 3-Monats-Cliff bei Regelfrist (`none`) sowie
    Berücksichtigung abweichender Fristen in der vorläufigen Maßnahme nach Satz 2 (`some 6`,
    `some 2`). -/
theorem schutzklausel_3_monate_cliff :
    nationaleMassnahmeGerechtfertigtArt69 2 false = .offen ∧
    nationaleMassnahmeGerechtfertigtArt69 3 false = .ja ∧
    nationaleMassnahmeGerechtfertigtArt69 3 true none = .offen ∧
    nationaleMassnahmeGerechtfertigtArt69 3 false none (some 6) = .offen ∧
    nationaleMassnahmeGerechtfertigtArt69 6 false none (some 6) = .ja ∧
    nationaleMassnahmeGerechtfertigtArt69 2 false none (some 2) = .ja := by
  decide

/-- Art. 74 Abs. 3: Fehlen entweder Geldbußen oder der befristete Ausschluss von der Vergabe
    öffentlicher Aufträge, ist das nationale Sanktionsregime unionsrechtswidrig. -/
theorem art74_mindestsanktionen_zwingend :
    sanktionsRegimeKonformArt74 true false (some true) = .nein ∧
    sanktionsRegimeKonformArt74 false true (some true) = .nein ∧
    sanktionsRegimeKonformArt74 true true (some true) = .ja := by
  decide

/-- **Art. 76 Buchst. c vs. ErwG 117 (bewiesene dreifache Lesartendivergenz):**
    1. Drittlandshersteller + EU-Importeur + kein Bevollmächtigter + EU-Fulfilment-Dienstleister:
       Nach beiden disjunktiven Wortlautlesarten haftet der Fulfilment-Dienstleister (`.ja`),
       nach ErwG 117 dagegen nicht (`.nein`).
    2. EU-Hersteller ohne Importeur und ohne Bevollmächtigten + EU-Fulfilment-Dienstleister:
       Nach dem isolierten strengen Wortlaut von Buchst. c (`isolierterWortlautDisjunktiv`, ohne
       ungeschriebene Vorbedingung `!herstellerInUnion`) haftet der Fulfilment-Dienstleister
       (`.ja`), nach der gestuften Kaskaden- und ErwG-117-Lesart dagegen nicht (`.nein`). -/
theorem art76_c_vs_erwg117_kaskadendivergenz :
    let drittlandMitImporteur : HaftungsLageArt76 :=
      { nichtkonformMitArt4DelegiertemAkt := true
        verbraucherSchadenEntstanden := some true
        herstellerInUnion := false
        euImporteurVorhanden := true
        euBevollmaechtigterVorhanden := false
        euFulfilmentDienstleisterVorhanden := true }
    let euHerstellerOhneBevollmaechtigten : HaftungsLageArt76 :=
      { nichtkonformMitArt4DelegiertemAkt := true
        verbraucherSchadenEntstanden := some true
        herstellerInUnion := true
        euImporteurVorhanden := false
        euBevollmaechtigterVorhanden := false
        euFulfilmentDienstleisterVorhanden := true }
    fulfilmentHaftetNachArt76 .isolierterWortlautDisjunktiv drittlandMitImporteur = .ja ∧
    fulfilmentHaftetNachArt76 .kaskadeDisjunktivOhneEuHersteller drittlandMitImporteur = .ja ∧
    fulfilmentHaftetNachArt76 .erwg117Subsidiaer drittlandMitImporteur = .nein ∧
    fulfilmentHaftetNachArt76 .isolierterWortlautDisjunktiv euHerstellerOhneBevollmaechtigten = .ja ∧
    fulfilmentHaftetNachArt76 .kaskadeDisjunktivOhneEuHersteller euHerstellerOhneBevollmaechtigten = .nein ∧
    fulfilmentHaftetNachArt76 .erwg117Subsidiaer euHerstellerOhneBevollmaechtigten = .nein := by
  decide

/-- **Art. 76 ESPR (bewiesene Direktversand- und Anwendungsbereichslücke):**
    1. Bei Drittlands-Direktversand ohne EU-Importeur, ohne Bevollmächtigten und ohne
       EU-Fulfilment-Dienstleister existiert kein EU-Haftungsadressat nach Art. 76 (`.nein`,
       unbeschadet der fortdauernden Haftung des Drittlandsherstellers selbst nach Buchst. a).
    2. Bei Verstößen außerhalb eines Art.-4-delegierten Rechtsakts (z. B. Alt-RL-2009/125-Maßnahme
       oder Art. 25 Vernichtungsverbot) greift Art. 76 ebenfalls nicht (`.nein`). -/
theorem art76_direktversand_und_nicht_art4_luecke :
    euHaftungsadressatVorhandenArt76
      { nichtkonformMitArt4DelegiertemAkt := true
        verbraucherSchadenEntstanden := some true
        herstellerInUnion := false
        euImporteurVorhanden := false
        euBevollmaechtigterVorhanden := false
        euFulfilmentDienstleisterVorhanden := false } = .nein ∧
    euHaftungsadressatVorhandenArt76
      { nichtkonformMitArt4DelegiertemAkt := false
        verbraucherSchadenEntstanden := some true
        herstellerInUnion := true
        euImporteurVorhanden := false
        euBevollmaechtigterVorhanden := false
        euFulfilmentDienstleisterVorhanden := false } = .nein := by
  decide

/-- Art. 79 Abs. 1 Buchst. a vs. Buchst. b, Abs. 2 und Abs. 4:
    1. **Buchst. a (Kommissions-Erlassbefugnis):** Beidseitige Stichtagscliffs am `31. 12. 2026`
       vs. `1. 1. 2027` (19 Produktgruppen) und `31. 12. 2030` vs. `1. 1. 2031` (technische
       Änderungen).
    2. **Buchst. b (Produktregime):** Bestehende Art.-15-Durchführungsmaßnahmen (z. B. für
       Staubsauger) gelten unabhängig vom Ablauf des `31. 12. 2026` für Produkte fort (`true`),
       bis sie aufgehoben oder für überholt erklärt werden (`false`).
    3. **Abs. 2 & Abs. 4:** Sofortgeltung von Art. 3, 40 und 66–71 ab `18. 7. 2024`; 10-Tage-Frist
       für Alt-Konformitätsunterlagen. -/
theorem art79_uebergangs_cliffs :
    kommissionAltErlassBefugnisArt79Abs1a 20261231 .neunzehnProduktgruppenBis2026 = true ∧
    kommissionAltErlassBefugnisArt79Abs1a 20270101 .neunzehnProduktgruppenBis2026 = false ∧
    kommissionAltErlassBefugnisArt79Abs1a 20301231 .technischeAenderungAltMassnahmeBis2030 = true ∧
    kommissionAltErlassBefugnisArt79Abs1a 20310101 .technischeAenderungAltMassnahmeBis2030 = false ∧
    altProduktRegimeGiltArt79Abs1b true false = true ∧
    altProduktRegimeGiltArt79Abs1b true true = false ∧
    esprArt3_40_66Bis71GeltenFuerAltMassnahme 20240717 = false ∧
    esprArt3_40_66Bis71GeltenFuerAltMassnahme 20240718 = true ∧
    altUnterlagenVorlageKonformArt79Abs4 10 = true ∧
    altUnterlagenVorlageKonformArt79Abs4 11 = false := by
  decide

/-- **Brücke 1 Theorem A (ESPR × PPWR — aktuelle Rechtslage ohne delegierten Rechtsakt nach
    Art. 6 Abs. 4 / Art. 24 Abs. 2 PPWR):** Solange `beginnStufen = none` und
    `beginnArt24Abs1 = none` sind, liefert die PPWR-Prüfung für `69 %` DfR bzw. `60 %` Leerraum am
    `1. 1. 2030` ehrlich `.offen` (kein unbewiesenes `.nein`!). -/
theorem bruecke1_espr_ppwr_offen_ohne_delegierten_akt :
    let packungOk : PPWR.VersandPackung :=
      { art := .ecommerceVerpackung, gesamtVolumen := 100, verkaufsverpackungsVolumen := 60,
        fuellmaterialVolumen := 10, art10Eingehalten := some true }
    let packungZuVielLeerraum : PPWR.VersandPackung :=
      { art := .ecommerceVerpackung, gesamtVolumen := 100, verkaufsverpackungsVolumen := 40,
        fuellmaterialVolumen := 10, art10Eingehalten := some true }
    (pruefeEsprPpwrBruecke 20300101 69 packungOk (some true)).esprAnwendbar = .ja ∧
    (pruefeEsprPpwrBruecke 20300101 69 packungOk (some true)).ppwrRecyclingZulaessig = .offen ∧
    (pruefeEsprPpwrBruecke 20300101 69 packungOk (some true)).gesamtInverkehrbringenZulaessig = .offen ∧
    (pruefeEsprPpwrBruecke 20300101 70 packungZuVielLeerraum (some true)).ppwrLeerraumZulaessig = .offen := by
  decide

/-- **Brücke 1 Theorem B (ESPR × PPWR — bedingter lex-specialis-Cliff unter expliziten
    Stichtagshypothesen):** *Nur unter der ausdrücklichen Bedingung*, dass die delegierten bzw.
    Durchführungsrechtsakte nach Art. 6 Abs. 4 und Art. 24 Abs. 2 PPWR rechtzeitig in Kraft treten,
    sodass `beginnStufen = some 20300101` und `beginnArt24Abs1 = some 20300101` gelten, scheitert
    eine Verpackung mit `69 %` DfR am `1. 1. 2030` an PPWR Art. 6 (`.nein`), während `70 %` DfR
    mit konformem Leerraum (`≤ 50 %`) zulässig ist (`.ja`). Verzögert sich hingegen der delegierte
    Rechtsakt (z. B. `beginnStufen = some 20310601`), bleibt `69 %` DfR am `1. 1. 2030` noch
    zulässig (`.ja`) und scheitert erst ab dem verzögerten Stichtag `20310601` (`.nein`). -/
theorem bruecke1_espr_ppwr_lex_specialis_cliff
    (beginnStufen beginnArt24Abs1 : Option DatumZahl)
    (hBeginnStufen : beginnStufen = some 20300101)
    (hBeginnArt24 : beginnArt24Abs1 = some 20300101) :
    let packungOk : PPWR.VersandPackung :=
      { art := .ecommerceVerpackung, gesamtVolumen := 100, verkaufsverpackungsVolumen := 60,
        fuellmaterialVolumen := 10, art10Eingehalten := some true }
    (pruefeEsprPpwrBruecke 20300101 69 packungOk (some true)
      beginnStufen none beginnArt24Abs1 none).esprAnwendbar = .ja ∧
    (pruefeEsprPpwrBruecke 20300101 69 packungOk (some true)
      beginnStufen none beginnArt24Abs1 none).ppwrRecyclingZulaessig = .nein ∧
    (pruefeEsprPpwrBruecke 20300101 69 packungOk (some true)
      beginnStufen none beginnArt24Abs1 none).gesamtInverkehrbringenZulaessig = .nein ∧
    (pruefeEsprPpwrBruecke 20300101 70 packungOk (some true)
      beginnStufen none beginnArt24Abs1 none).gesamtInverkehrbringenZulaessig = .ja ∧
    (pruefeEsprPpwrBruecke 20300101 69 packungOk (some true)
      (some 20310601) none (some 20310601) none).ppwrRecyclingZulaessig = .ja ∧
    (pruefeEsprPpwrBruecke 20310601 69 packungOk (some true)
      (some 20310601) none (some 20310601) none).ppwrRecyclingZulaessig = .nein := by
  subst hBeginnStufen
  subst hBeginnArt24
  decide

/-- **Brücke 2 Theorem (ESPR × Recht auf Reparatur):**
    Unter den explizit übergebenen R2R-Rahmenbedingungen (Verbraucher, außerhalb der
    Verkäuferhaftung nach RL 2019/771, sachlicher Umfang Anhang II, Reparatur möglich):
    1. **Anhang-II-Deckungslücke:** Für ein neues ESPR-Produkt außerhalb des Anhangs II R2R
       besteht kein R2R-Reparaturanspruch (`.nein`), aber bei Art.-4-Nichtkonformität direkter
       ESPR-Schadensersatz (`.ja`).
    2. **Kaskaden-Asymmetrie bei Drittlandsherstellern** (ohne Bevollmächtigten, ohne Importeur,
       ohne Fulfilment-Dienstleister): R2R Art. 5 Abs. 3 verpflichtet den **Vertreiber**
       (`.vertreiber`), während ESPR Art. 76 **keinen** EU-Haftungsadressaten kennt (`.nein`)! -/
theorem bruecke2_espr_r2r_luecke_und_kaskadenasymmetrie :
    let r1 := pruefeEsprR2RBruecke 20260801 (some true) .nichtInAnhangII true false false false
      true (some true)
    let r2 := pruefeEsprR2RBruecke 20260801 (some true) .haushaltswaschmaschineOderWaschtrockner
      false false false false true (some true)
    r1.r2rReparaturAnspruch = .nein ∧
    r1.esprArt76EuHaftung = .ja ∧
    r2.r2rAkteur = .vertreiber ∧
    r2.r2rReparaturAnspruch = .ja ∧
    r2.esprArt76EuHaftung = .nein ∧
    r2.r2rErsatzteilBehinderungZulaessig = .offen := by
  decide

/-- **Brücke 3 Theorem (ESPR × DSA × GPSR):**
    1. KMU-Online-Marktplatz (`kleinerOnlineMarktplatz`): Nach DSA Art. 29 von Art. 30 DSA befreit
       (`false`), sodass die beiden ESPR-Art.-35-Lesarten divergieren (`true` vs. `false`),
       parallel zur GPSR-Art.-22-Spannung.
    2. Fristenkontrast: `3` Arbeitstage verletzen die harte 2-Arbeitstage-Frist des Art. 22 Abs. 4
       GPSR (`.nein`), während Art. 35 Abs. 2 ESPR keine starre 2-Tage-Frist kennt.
    3. Suchmaschinen-Abgrenzung (`DSA.suche`): Art. 11 DSA gilt über Art. 35 Abs. 1 UAbs. 1 auch
       für Suchmaschinen (`true`), nicht hingegen Art. 30 DSA (`false`) oder die marktplatzspezifischen
       Pflichten in Art. 35 Abs. 1 UAbs. 2 bis Abs. 3 (`false`). -/
theorem bruecke3_espr_dsa_gpsr_dreifachkontrast :
    DSA.erfasst .wortlaut kleinerOnlineMarktplatz .nachverfolgbarkeit = false ∧
    esprArt35KybcGilt .eigenstaendigeEsprPflichtAuchFuerKMU kleinerOnlineMarktplatz = true ∧
    esprArt35KybcGilt .akzessorischZurDsaArt29Ausnahme kleinerOnlineMarktplatz = false ∧
    GPSR.marktplatzPflichtArt22Gilt .eigenstaendigeGpsrPflichtAuchFuerKMU kleinerOnlineMarktplatz
      .schnittstelleArt31Abs1_2DSAAbs9 = true ∧
    GPSR.anordnungFristKonformArt22Abs4 3 (some true) = .nein ∧
    esprArt35PflichtGilt .eigenstaendigeEsprPflichtAuchFuerKMU DSA.suche .kontaktstelleArt11DSA = true ∧
    esprArt35PflichtGilt .eigenstaendigeEsprPflichtAuchFuerKMU DSA.suche .kybcArt30DSA = false ∧
    esprArt35PflichtGilt .eigenstaendigeEsprPflichtAuchFuerKMU DSA.suche
      .kooperationUndMarktueberwachungArt35Abs1Bis3 = false := by
  decide

/-- **Brücke 4 Theorem (ESPR × Warenkauf-RL):** Selbst wenn Verkäufer und Verbraucher eine
    geringere Haltbarkeit und Reparierbarkeit nach Art. 7 Abs. 5 Warenkauf-RL wirksam gesondert
    abbedingen (→ `warenkaufObjektivKonform = .ja`), bleibt das Inverkehrbringen einer
    ESPR-Art.-4-nichtkonformen Ware unzulässig (`.nein`) und die direkte Herstellerhaftung nach
    Art. 76 ESPR unberührt (`.ja`). -/
theorem bruecke4_espr_warenkauf_art7_5_unabdingbarkeit :
    let abbedingung : List Warenkauf.AbweichungsVereinbarungArt7Abs5 :=
      [ { merkmal := .ueblicheQualitaetUndHaltbarkeit
          eigensInKenntnisGesetztBeiVertragsschluss := true
          ausdruecklichZugestimmt := true
          gesondertZugestimmt := true }
      , { merkmal := .ueblicheReparierbarkeit
          eigensInKenntnisGesetztBeiVertragsschluss := true
          ausdruecklichZugestimmt := true
          gesondertZugestimmt := true } ]
    let lage : Warenkauf.ObjektiveLageArt7 :=
      { vertragsschluss := 20260801
        lesartR2R := .art21Operativ
        gewoehnlicheEignung := some true
        probeOderMusterErfuellt := some true
        erwartbaresZubehoerGeliefert := some true
        ueblicheQualitaetUndHaltbarkeit := some false
        ueblicheReparierbarkeit := some false
        oeffentlicheErklaerung :=
          { abweichungVonErklaerung := false
            nichtGekanntUndNichtKennenKoennen := none
            rechtzeitigBerichtigt := none
            kaufentscheidungNichtBeeinflusst := none }
        digitaleBereitstellung := .keineDigitalenElemente
        aktualisierungErbracht := none
        updateUnterlassung := none
        abweichungsVereinbarungen := abbedingung }
    let erg := pruefeEsprWarenkaufBruecke lage false (some true)
    erg.warenkaufObjektivKonform = .ja ∧
    erg.esprInverkehrbringenZulaessig = .nein ∧
    erg.esprArt76HerstellerHaftung = .ja := by
  decide

/-- **Brücke 5 Theorem (ESPR × Verbandsklagen-RL × CPC-VO):**
    1. **Anwendungsstichtag der Verbandsklagen-RL (`25. 6. 2023`, Art. 24 Abs. 1 UAbs. 2):** Vor
       dem `25. 6. 2023` (`20230101`, `20230624`) ist die Verbandsklagen-RL noch gar nicht
       anwendbar (`.nein`).
    2. **Beidseitiger Stichtags-Cliff an Anhang I Nr. 27 RL (EU) 2020/1828:** Vom `25. 6. 2023` bis
       `17. 7. 2024` waren nur Art. 14 und Anhang I RL 2009/125/EG erfasst (`.ja` vs. `.nein`);
       ab `18. 7. 2024` (Art. 77 ESPR) ist die gesamte ESPR gelistet.
    3. **Verbraucher-Kollektivinteressen (Art. 2 Abs. 1 RL (EU) 2020/1828):** Bei einem
       Verbraucher-Schadensersatz- oder Informationsverstoß (`some true`) greift die Verbandsklage
       (`.ja`), während die CPC-VO mangels Aufnahme der ESPR in den CPC-Anhang ausfällt (`.nein`,
       im Gegensatz etwa zur R2R-RL ab `31. 7. 2026`). Bei rein umweltbezogenen Pflichten wie dem
       Vernichtungsverbot (Art. 25), bei denen eine Beeinträchtigung von Verbraucher-Kollektivinteressen
       offen ist (`none`), liefert die Verbandsklage ehrlich `.offen`! -/
theorem bruecke5_espr_verbandsklagen_vs_cpc_asymmetrie :
    pruefeEsprDurchsetzungsBruecke 20230101 true (some true) 3 = (.nein, .nein) ∧
    pruefeEsprDurchsetzungsBruecke 20230624 true (some true) 3 = (.nein, .nein) ∧
    pruefeEsprDurchsetzungsBruecke 20230625 true (some true) 3 = (.ja, .nein) ∧
    pruefeEsprDurchsetzungsBruecke 20240717 false (some true) 3 = (.nein, .nein) ∧
    pruefeEsprDurchsetzungsBruecke 20240717 true (some true) 3 = (.ja, .nein) ∧
    pruefeEsprDurchsetzungsBruecke 20240718 false (some true) 3 = (.ja, .nein) ∧
    pruefeEsprDurchsetzungsBruecke 20240718 false none 3 = (.offen, .nein) ∧
    CPC.vonCpcAnhangErfasst 20260731 .rechtAufReparatur_2024_1799 = true := by
  decide

end EuLawLean.ESPR
