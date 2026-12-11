import EuLawLean.EUDR.GeltungVerbotUndSorgfaltspflicht

/-!
# EUDR / Entwaldungsverordnung: Länder-Benchmarking, Kontrollen, Zoll/CSW-CERTEX, Sanktionen, begründete Bedenken und Zugang zur Justiz (Art. 16–33 VO (EU) 2023/1115 & DVO (EU) 2025/1093)

Rechtsakte und Fassungen:
* **Verordnung (EU) 2023/1115 (EUDR)**, konsolidierte Fassung vom 18. 9. 2026
  (`02023R1115-20260918`); Amtsblatt-Erstfassung vom 9. 6. 2023 (`32023R1115`) für ursprüngliche
  Fristen (CSW-CERTEX `30. 6. 2028`) und Erwägungsgründe; Änderungsverordnungen `VO (EU) 2024/3234`
  (`32024R3234`) und `VO (EU) 2025/2650` (`32025R2650`).
* **Durchführungsverordnung (EU) 2025/1093 der Kommission** vom 22. Mai 2025 (ABl. L, 2025/1093,
  23. 5. 2025; `32025R1093`) mit der Liste der Länder mit geringem oder hohem Risiko gemäß Art. 29
  Abs. 2 EUDR (in Kraft seit `26. Mai 2025`).

Modelliert:
* **Art. 29 & `DVO (EU) 2025/1093` (Länder-Benchmarking):** Dreistufiges System (`.gering`,
  `.normal`, `.hoch`), Grundsatz-Zuordnung „normales Risiko“ am `29. Juni 2023` (Art. 29 Abs. 2
  Satz 1), Fristverschiebung für die Erstliste auf `30. Juni 2025` durch `VO (EU) 2024/3234`,
  Umsetzung durch `DVO (EU) 2025/1093` (4 Hochrisikoländer: Belarus, DVR Korea, Myanmar, Russische
  Föderation; Auffangregel Art. 1 Abs. 2 für alle nicht gelisteten Länder → `.normal`; Vermerk zum
  deutschen Übersetzungsartefakt „Arabische Republik“ als 141. Eintrag neben „Syrien“ im deutschen
  Anhang gegenüber 140 Einträgen in EN sowie explizite **Sprachlesart `LesartDvo2025_1093Zentralafrika`**
  zur Auslassung der Zentralafrikanischen Republik im französischen Amtsblatt mit nur 139 Einträgen!)
  sowie formale Benachrichtigungs- und Dialogpflichten vor Höherstufung (Art. 29 Abs. 5–7).
* **Art. 16–19 (Jährliche Kontrollquoten & Sofortmaßnahmen):** Exakte ganzzahlige Prüfung ohne
  Rundungsfehler (Kreuzmultiplikation `k * 100 ≥ n * q`!) für `1 %` (geringes Risiko, Abs. 10),
  `3 %` (normales Risiko, Abs. 8) und doppelte `9 %-Akteurs- + 9 %-Mengen-Quote` **je einzelnem
  relevanten Erzeugnis** (hohes Risiko, Abs. 9, über `ErzeugnisMengenPruefungArt16` ohne
  unzulässige Summenverrechnung!) sowie je relevantem Rohstoff einzeln (Abs. 11, mit ehrlicher
  Prüfung auf vollständige 7-Rohstoff-Abdeckung statt stiller Bejahung leerer Listen `[]`),
  Beschränkung des Quoten-Nenners auf Marktteilnehmer, nachgelagerte Nicht-KMU-Marktteilnehmer und
  Nicht-KMU-Händler, 10-Jahres-Aufbewahrungsfrist für Kontrollaufzeichnungen (Abs. 14),
  Umweltinformations-Fiktion nach RL 2003/4/EG (Abs. 15) sowie Sofort-Aussetzungsfristen nach
  Art. 17 Abs. 3 (`3 Arbeitstage` bzw. `72 Stunden` bei verderblichen Erzeugnissen).
* **Art. 23–24 (Einstweilige Maßnahmen & Korrekturmaßnahmen):** Anlässe nach Art. 23 Buchst. a–c,
  Mindestkatalog nach Art. 24 Abs. 2 Buchst. a–d, zwingende Behebung von Mängeln der
  Sorgfaltspflichtregelung (Abs. 3) und behördliche Durchsetzung nach Fristablauf (Abs. 4).
* **Art. 25 (Sanktionen & Geldbußenobergrenze):** Exakte ganzzahlige Prüfung der
  **4-%-Mindestobergrenze** am jährlichen unionsweiten Gesamtumsatz juristischer Personen
  (`hoechstbetrag * 100 ≥ unionsUmsatz * 4`) samt **Gewinnabschöpfungs-Übersteigungsgebot**
  (`hoechstbetrag > potenziellerGewinn`) ausschließlich für juristische Personen (Art. 25 Abs. 2
  Buchst. a Halbsatz 2) im Kontrast zu natürlichen Personen (Halbsatz 1: Wirksamkeit,
  Verhältnismäßigkeit, tatsächliche Gewinnabschöpfung/Einziehung → ehrlich `.offen` bei fehlender
  gesonderter Feststellung), höchstens `12 Monate` Vergabeausschluss (Abs. 2 Buchst. d),
  Verkehrs- und Art.-13-Verbot bei schwerwiegendem oder wiederholtem Verstoß (Buchst. e–f) sowie
  `30-Tage`-Mitteilungsfrist ab Rechtskraft (Abs. 3). Hinweis auf den fortbestehenden Verweis auf
  RL 2008/99/EG in Art. 25 Abs. 1 (trotz Neubekanntmachung durch `VO (EU) 2025/2650`), rechtlich
  aufgefangen durch die Umleitungsnorm Art. 26 RL (EU) 2024/1203 (für die an RL (EU) 2024/1203
  gebundenen Mitgliedstaaten; Umsetzungsfrist nach Art. 28: 21. Mai 2026).
* **Art. 26–28 (Zollkontrollen & EU CSW-CERTEX):** Ausdrücklicher Ausschluss von Kapitel VII
  VO (EU) 2019/1020 (Art. 26 Abs. 1 Satz 3), Pflicht zur Referenz- bzw. Identifikationsnummer-Angabe
  mit Ausnahme für Ausfuhren nachgelagerter Marktteilnehmer (Art. 26 Abs. 4 Satz 3),
  Übergangsregelung vor/ab Einrichtung von EU CSW-CERTEX (Art. 26 Abs. 5–9; Frist durch
  `VO (EU) 2025/2650` vom `30. 6. 2028` auf den **`1. Dezember 2029`** verschoben) mit ehrlicher
  Abbildung unbekannter Referenzvorlage und unbekannten Zollstatus (`.unbekannt` → `.offen`) sowie
  Ausschluss der Konformitätsfiktion bei Zollfreigabe (Art. 26 Abs. 10).
* **Art. 31–32 (Begründete Bedenken & Zugang zur Justiz):** Einreichungsrecht jeder natürlichen
  oder juristischen Person, `30-Tage`-Unterrichtungsfrist (mit mitgliedstaatlicher
  Öffnungsklausel → ehrlich `.offen`), Identitätsschutz (Art. 31 Abs. 4) sowie Zugang zu
  Verwaltungs- oder Gerichtsverfahren bei ausreichendem Interesse nach nationalem Recht (Art. 32).

Nicht modelliert:
* Nationale Ausgestaltung konkreter Bußgeld-Zumessungskriterien, Strafverfahren nach
  RL (EU) 2024/1203 und nationale Prozessvoraussetzungen des ausreichenden Interesses nach Art. 32.
* Vollständige Liste aller 140 Länder mit geringem Risiko in `DVO (EU) 2025/1093` (abgebildet
  werden alle 4 Hochrisikoländer, zentrale Referenzländer mit geringem/normalem Risiko sowie die
  gesetzliche Auffangregel des Art. 1 Abs. 2 DVO (EU) 2025/1093).
-/

namespace EuLawLean.EUDR

open EuLawLean

/-! ## Zentrale Stichtage & Kennzahlen (Kapitel 3–7) -/

/-- Art. 29 Abs. 2 (i. d. F. `VO (EU) 2024/3234`): Frist zum Erlass der Länder-Benchmarking-Liste:
    **30. Juni 2025** (erfüllt durch `DVO (EU) 2025/1093` vom 22. 5. 2025, in Kraft am 26. 5. 2025). -/
def stichtagBenchmarkingListeFrist : DatumZahl := 20250630

/-- `DVO (EU) 2025/1093` Art. 2: Inkrafttreten am 3. Tag nach Veröffentlichung am 23. Mai 2025:
    **26. Mai 2025**. -/
def stichtagDvo2025_1093Inkrafttreten : DatumZahl := 20250526

/-- Art. 28 Abs. 1 (Erstfassung `32023R1115`): ursprüngliche Frist für EU CSW-CERTEX:
    **30. Juni 2028**. -/
def stichtagCswCertexErstfassung : DatumZahl := 20280630

/-- Art. 28 Abs. 1 (i. d. F. `VO (EU) 2025/2650` / `02023R1115-20260918`): geltende Frist für
    die elektronische Zoll-Schnittstelle EU CSW-CERTEX: **1. Dezember 2029**. -/
def stichtagCswCertexAktuell : DatumZahl := 20291201

/-- Art. 16 Abs. 14: Mindestaufbewahrungsdauer behördlicher Kontrollaufzeichnungen in Jahren (`10`). -/
def aufbewahrungKontrollenJahre : Nat := 10

/-- Art. 17 Abs. 3: Regel-Aussetzungsfrist bei hohem Risiko in Arbeitstagen (`3`). -/
def aussetzungRegelArbeitstage : Nat := 3

/-- Art. 17 Abs. 3: Aussetzungsfrist bei verderblichen relevanten Erzeugnissen in Stunden (`72`). -/
def aussetzungVerderblichStunden : Nat := 72

/-- Art. 25 Abs. 2 Buchst. a: Mindestprozentsatz für die gesetzliche Geldbußen-Obergrenze
    juristischer Personen am jährlichen unionsweiten Gesamtumsatz (`4 %`). -/
def bussgeldMindestObergrenzeProzent : Nat := 4

/-- Art. 25 Abs. 2 Buchst. d: Höchstdauer des vorübergehenden Ausschlusses von öffentlichen
    Aufträgen und öffentlicher Finanzierung in Monaten (`12`). -/
def vergabeausschlussMaxMonate : Nat := 12

/-- Art. 25 Abs. 3 & Art. 31 Abs. 3: Frist in Tagen für Sanktionsmitteilung an die Kommission
    bzw. Regel-Unterrichtung bei begründeten Bedenken (`30`). -/
def dreissigTageFrist : Nat := 30

/-! ## Wörtliche Zitate (`02023R1115-20260918`, `32023R1115`, `32025R1093`) -/

def art16_8 : Zitat := zitat "02023R1115-20260918" "Art. 16 Abs. 8"
  "Jeder Mitgliedstaat stellt sicher, dass sich die jährlichen Kontrollen, die gemäß Absatz 1 von \
  seinen zuständigen Behörden durchgeführt werden, auf mindestens 3 % der Marktteilnehmer, \
  nachgelagerten nicht-KMU-Marktteilnehmer und nicht-KMU-Händler erstrecken,"

def art16_9 : Zitat := zitat "02023R1115-20260918" "Art. 16 Abs. 9"
  "auf mindestens 9 % der Marktteilnehmer, nachgelagerten nicht-KMU-Marktteilnehmer und \
  nicht-KMU-Händler, die relevante Erzeugnisse in Verkehr bringen oder auf dem Markt bereitstellen \
  oder ausführen, die relevante Rohstoffe enthalten oder unter deren Verwendung hergestellt \
  wurden, sowie auf 9 % der Menge jedes relevanten Erzeugnisses erstrecken,"

def art16_10 : Zitat := zitat "02023R1115-20260918" "Art. 16 Abs. 10"
  "auf mindestens 1 % der Marktteilnehmer, nachgelagerten nicht-KMU-Teilnehmer und \
  nicht-KMU-Händler erstrecken,"

def art16_11 : Zitat := zitat "02023R1115-20260918" "Art. 16 Abs. 11"
  "Die quantifizierten Ziele der Kontrollen, die von den zuständigen Behörden durchzuführen sind, \
  sind für jeden der relevanten Rohstoffe einzeln zu erfüllen."

def art16_14_15 : Zitat := zitat "02023R1115-20260918" "Art. 16 Abs. 14–15"
  "Die Aufzeichnungen über alle Kontrollen werden mindestens zehn Jahre lang aufbewahrt. (15) Die \
  Aufzeichnungen über die gemäß dieser Verordnung durchgeführten Kontrollen und die Berichte über \
  deren Ergebnisse gelten als Umweltinformationen für die Zwecke der Richtlinie 2003/4/EG"

def art17_3 : Zitat := zitat "02023R1115-20260918" "Art. 17 Abs. 3"
  "Eine Aussetzung nach Absatz 2 endet binnen drei Arbeitstagen oder, bei verderblichen relevanten \
  Erzeugnissen, binnen 72 Stunden, jeweils ab dem Moment, an dem das hohe Risiko eines Verstoßes \
  im Informationssystem gemäß Artikel 33 festgestellt wird."

def art23_einstweilig : Zitat := zitat "02023R1115-20260918" "Art. 23"
  "Die Mitgliedstaaten sehen die Möglichkeit vor, dass ihre zuständigen Behörden unverzüglich \
  einstweilige Maßnahmen, einschließlich der Beschlagnahme der relevanten Rohstoffe oder \
  relevanten Erzeugnisse, der Aussetzung des Inverkehrbringens oder der Bereitstellung auf dem \
  Markt oder der Aussetzung der Ausfuhr der relevanten Rohstoffe oder relevanten Erzeugnisse aus \
  dem Unionsmarkt einleiten können,"

def art24_1_3 : Zitat := zitat "02023R1115-20260918" "Art. 24 Abs. 1"
  "so fordern sie den betreffenden Marktteilnehmer, nachgelagerten Marktteilnehmer oder Händler \
  unverzüglich auf, geeignete und verhältnismäßige Korrekturmaßnahmen zu ergreifen, um den Verstoß \
  innerhalb einer festgelegten, angemessenen Frist zu beenden."

def art25_1 : Zitat := zitat "02023R1115-20260918" "Art. 25 Abs. 1"
  "Unbeschadet der Verpflichtungen, denen sie gemäß der Richtlinie 2008/99/EG des Europäischen \
  Parlaments und des Rates"

def art25_2_a_allgemein : Zitat := zitat "02023R1115-20260918" "Art. 25 Abs. 2 Buchst. a"
  "Geldstrafen oder Geldbußen, die im Verhältnis zu der Umweltschädigung und zum Wert der \
  relevanten Rohstoffe oder relevanten Erzeugnisse stehen, wobei die Höhe solcher Geldstrafen oder \
  Geldbußen so berechnet wird, dass bei den Verantwortlichen der wirtschaftliche Gewinn aus ihren \
  Verstößen tatsächlich abgeschöpft wird, und die Sanktionen bei wiederholten Verstößen \
  schrittweise angehoben werden;"

def art25_2_a : Zitat := zitat "02023R1115-20260918" "Art. 25 Abs. 2 Buchst. a"
  "wenn es sich um eine juristische Person handelt, wird der Höchstbetrag der Geldstrafe oder \
  Geldbuße auf mindestens 4 % des nach dem Verfahren zur Berechnung des Gesamtumsatzes gemäß \
  Artikel 5 Absatz 1 der Verordnung (EG) Nr. 139/2004 des Rates"

def art25_2_d_f : Zitat := zitat "02023R1115-20260918" "Art. 25 Abs. 2 Buchst. d–f"
  "den vorübergehenden, im Höchstfall 12 Monate dauernden Ausschluss von Verfahren zur Vergabe \
  öffentlicher Aufträge und vom Zugang zu öffentlicher Finanzierung, darunter auch \
  Ausschreibungsverfahren, Finanzhilfen und Konzessionen;"

def art25_3 : Zitat := zitat "02023R1115-20260918" "Art. 25 Abs. 3"
  "Die Mitgliedstaaten setzen die Kommission unter Berücksichtigung der einschlägigen \
  Datenschutzvorschriften innerhalb von 30 Tagen nach dem Datum, an dem die Urteile rechtskräftig \
  werden, von den endgültigen Entscheidungen, die aufgrund von Verstößen gegen diese Verordnung \
  gegen juristische Personen ergangen ist, und von den gegen diese Personen verhängten Sanktionen \
  in Kenntnis."

def art26_1_s3 : Zitat := zitat "02023R1115-20260918" "Art. 26 Abs. 1"
  "Kapitel VII der Verordnung (EU) 2019/1020 gilt jedoch nicht für Kontrollen relevanter \
  Erzeugnisse, die auf den Markt gelangen, soweit es die Anwendung und Durchsetzung dieser \
  Verordnung betrifft."

def art26_4_s3 : Zitat := zitat "02023R1115-20260918" "Art. 26 Abs. 4"
  "Dieser Absatz gilt nicht für die Ausfuhr eines relevanten Erzeugnisses durch einen \
  nachgelagerten Marktteilnehmer."

def art26_10 : Zitat := zitat "02023R1115-20260918" "Art. 26 Abs. 10"
  "Die Überlassung zum zollrechtlich freien Verkehr oder zur Ausfuhr gilt nicht als Nachweis für \
  die Einhaltung des Unionsrechts und insbesondere dieser Verordnung."

def art28_1_aktuell : Zitat := zitat "02023R1115-20260918" "Art. 28 Abs. 1"
  "Diese elektronische Schnittstelle steht bis zum 1. Dezember 2029 zur Verfügung."

def art28_1_erstfassung : Zitat := zitat "32023R1115" "Art. 28 Abs. 1"
  "Diese elektronische Schnittstelle steht bis zum 30. Juni 2028 zur Verfügung."

def art29_2 : Zitat := zitat "02023R1115-20260918" "Art. 29 Abs. 2"
  "Am 29. Juni 2023 wird allen Ländern ein normales Risiko zugeordnet. Die Kommission stuft die \
  Länder oder Landesteile ein, die gemäß Absatz 1 dieses Artikels ein geringes oder ein hohes \
  Risiko aufweisen. Die Liste der Länder oder Landesteile, die ein geringes oder hohes Risiko \
  aufweisen, wird im Wege von Durchführungsrechtsakten veröffentlicht, die spätestens am \
  30. Juni 2025 gemäß dem in Artikel 36 Absatz 2 genannten Prüfverfahren erlassen werden."

def art31_1_3 : Zitat := zitat "02023R1115-20260918" "Art. 31 Abs. 3"
  "Sofern im nationalen Recht nichts anderes vorgesehen ist, unterrichtet die zuständige Behörde \
  innerhalb von 30 Tagen nach Eingang der begründeten Bedenken die in Absatz 1 genannten Personen, \
  die die begründeten Bedenken geltend gemacht haben, über die daraufhin getroffenen Maßnahmen und \
  begründet diese Entscheidung."

def art31_4 : Zitat := zitat "02023R1115-20260918" "Art. 31 Abs. 4"
  "Unbeschadet der Verpflichtungen gemäß der Richtlinie (EU) 2019/1937 des Europäischen \
  Parlaments und des Rates"

def art32_1_2 : Zitat := zitat "02023R1115-20260918" "Art. 32 Abs. 1–2"
  "(1) Jede natürliche oder juristische Person, die entsprechend den geltenden nationalen \
  Rechtsbehelfssystemen ein ausreichendes Interesse hat — auch wenn diese Personen etwaigen im \
  nationalen Recht festgelegten Kriterien entsprechen, einschließlich derjenigen, die begründete \
  Bedenken gemäß Artikel 31 geäußert haben — haben Zugang zu Verwaltungs- oder Gerichtsverfahren, \
  zur Überprüfung der Rechtmäßigkeit der Entscheidungen, Handlungen oder Unterlassungen der \
  zuständigen Behörden nach dieser Verordnung. (2) Diese Verordnung lässt einzelstaatliche \
  Rechtsvorschriften über den Zugang zu Gerichten und diejenigen Rechtsvorschriften unberührt, die \
  vor Einleitung eines Gerichtsverfahrens die Ausschöpfung der Verwaltungsverfahren vorschreiben."

def dvo2025_1093_art1 : Zitat := zitat "32025R1093" "Art. 1"
  "(1) Im Anhang sind die Länder aufgeführt, die ein geringes oder hohes Risiko aufweisen. \
  (2) Alle nicht im Anhang aufgeführten Länder gelten nach wie vor als Länder mit normalem Risiko."

def dvo2025_1093_hochrisiko : Zitat := zitat "32025R1093" "Anhang (Hochrisikoländer)"
  "Länder mit hohem Risiko Belarus, Demokratische Volksrepublik Korea, Myanmar, Russische Föderation."

def dvo2025_1093_de_artefakt : Zitat := zitat "32025R1093" "Anhang (DE-Eintrag)"
  "Antigua und Barbuda, Arabische Republik, Armenien,"

def dvo2025_1093_zentralafrika_de : Zitat := zitat "32025R1093" "Anhang (DE-Eintrag Zentralafrika)"
  "Vietnam, Zentralafrikanische Republik, Zypern."

/-! ## 1. Länder-Benchmarking (Art. 29 & `DVO (EU) 2025/1093`) -/

/-- Auslegungslesart zur **verifizierten Sprachdivergenz in Anhang `DVO (EU) 2025/1093`**:
    Der Anhang listet **141** Einträge in DE (inkl. Phantom-Eintrag „Arabische Republik“ neben
    „Syrien“), **140** Einträge in EN und nur **139** Einträge in FR — im französischen Amtsblatt
    fehlt die **Zentralafrikanische Republik** (*République centrafricaine*) vollständig! -/
inductive LesartDvo2025_1093Zentralafrika where
  /-- Mehrsprachige Auslegung (DE „Zentralafrikanische Republik“, EN „Central African Republic“
      und offizielle Länderliste der Kommission): Niedrigrisikoland (`.gering`). -/
  | deEnUndKommissionsliste
  /-- Isolierte Lesart des französischen Amtsblatts `32025R1093` (139 statt 140 Niedrigrisikoländer):
      Über die Auffangregel des Art. 1 Abs. 2 DVO `2025/1093` gilt die Zentralafrikanische Republik
      dort als Land mit normalem Risiko (`.normal`) — mit unmittelbaren Folgen für Art. 13 und die
      Kontrollquote (`3 %` statt `1 %`). -/
  | frAmtsblattIsoliert
deriving DecidableEq, Repr

/-- Repräsentative Referenzländer für die Live-Prüfung der `DVO (EU) 2025/1093` (alle vier
    Hochrisikoländer sowie zentrale Länder mit geringem bzw. normalem Risiko). -/
inductive ReferenzLand where
  -- Alle 4 Hochrisikoländer nach Anhang DVO (EU) 2025/1093:
  | belarus
  | nordkorea
  | myanmar
  | russland
  -- Beispiele aus den 140 Ländern mit geringem Risiko (alle 27 EU-MS + u. a. USA, Kanada, Vietnam, Ghana, Zentralafrikanische Republik):
  | euMitgliedstaat (ms : Mitgliedstaat)
  | vereinigteStaaten
  | kanada
  | vietnam
  | ghana
  | zentralafrikanischeRepublik
  -- Beispiele nicht im Anhang aufgeführter Länder (kraft Art. 1 Abs. 2 DVO 2025/1093: normales Risiko):
  | brasilien
  | indonesien
  | malaysia
  | coteDIvoire
  | kolumbien
deriving DecidableEq, Repr

/-- Zeit- und sprachlesartbezogene Risikoeinstufung eines Referenzlandes nach Art. 29 Abs. 2 EUDR
    und Art. 1 `DVO (EU) 2025/1093`. -/
def landRisikoStufeNachLesart (lesart : LesartDvo2025_1093Zentralafrika) (datum : DatumZahl)
    (land : ReferenzLand) : RisikoKategorieLand :=
  if datum < stichtagDvo2025_1093Inkrafttreten then .normal
  else
    match land with
    | .belarus | .nordkorea | .myanmar | .russland => .hoch
    | .euMitgliedstaat _ | .vereinigteStaaten | .kanada | .vietnam | .ghana => .gering
    | .zentralafrikanischeRepublik =>
      match lesart with
      | .deEnUndKommissionsliste => .gering
      | .frAmtsblattIsoliert => .normal
    | .brasilien | .indonesien | .malaysia | .coteDIvoire | .kolumbien => .normal

/-- Zeitbezogene Risikoeinstufung eines Referenzlandes nach der mehrsprachigen Auslegung
    (DE/EN und offizielle Kommissionsliste) gemäß Art. 29 Abs. 2 EUDR und Art. 1
    `DVO (EU) 2025/1093`. -/
def landRisikoStufeAmDatum (datum : DatumZahl) (land : ReferenzLand) : RisikoKategorieLand :=
  landRisikoStufeNachLesart .deEnUndKommissionsliste datum land

/-- Art. 29 Abs. 5–7: Hat die Kommission die zwingenden Verfahrensgarantien (formale Mitteilung
    mit Gründen, Antwortmöglichkeit, spezifischer Dialog bei Hochrisiko) vor einer
    Risiko-Neueinstufung gewahrt? -/
def benchmarkingVerfahrenKonformArt29 (zielStufe : RisikoKategorieLand)
    (formaleMitteilungMitGruenden : Bool) (ausreichendeAntwortzeit : Option Bool)
    (spezifischerDialogAufgenommen : Bool) : Ergebnis :=
  if !formaleMitteilungMitGruenden then .nein
  else if zielStufe == .hoch && !spezifischerDialogAufgenommen then .nein
  else optionBoolZuErgebnis ausreichendeAntwortzeit

/-! ## 2. Jährliche Kontrollquoten (Art. 16 Abs. 8–11) — exakte ganzzahlige Prüfung -/

/-- Gesetzliche Mindest-Kontrollquote für Akteure in ganzen Prozent nach Art. 16 Abs. 8–10:
    * `.gering`: `1 %` (Abs. 10)
    * `.normal`: `3 %` (Abs. 8)
    * `.hoch`: `9 %` (Abs. 9, zuzüglich `9 %` der Erzeugnismenge!) -/
def kontrollQuoteAkteureProzent : RisikoKategorieLand → Nat
  | .gering => 1
  | .normal => 3
  | .hoch => 9

/-- Art. 16 Abs. 8–10: Zählt ein Akteur zur Bemessungsgrundlage (Nenner) der jährlichen
    Kontrollquoten?
    Ausdrücklich nur Marktteilnehmer (einschl. Kleinst- bzw. Kleinprimärerzeuger), nachgelagerte
    *Nicht-KMU*-Marktteilnehmer und *Nicht-KMU*-Händler — **nicht** nachgelagerte KMU-Marktteilnehmer
    oder KMU-Händler! -/
def zaehltInKontrollQuoteArt16 (rolle : AkteursRolle) (groesse : Unternehmensgroesse) : Bool :=
  match rolle with
  | .marktteilnehmer | .kleinstOderKleinPrimaererzeuger => true
  | .nachgelagerterMarktteilnehmer | .haendler => !istKMUOderNatuerlichePerson groesse

/-- Exakte ganzzahlige Mindestquotenprüfung ohne Rundungsfehler (`kontrolliert * 100 ≥ gesamt * prozent`).
    Bei `gesamt = 0` ist die Quote trivial erfüllt (`0 ≥ 0`). -/
def quoteErfuelltExakt (kontrolliert gesamt prozent : Nat) : Bool :=
  kontrolliert * 100 ≥ gesamt * prozent

/-- Art. 16 Abs. 9: Mengenprüfung für *ein* einzelnes relevantes Erzeugnis eines Hochrisiko-
    Rohstoffs (z. B. bestimmte KN-Position). Art. 16 Abs. 9 verlangt 9 % der Menge **jedes**
    relevanten Erzeugnisses — eine Verrechnung von Übererfüllung bei Erzeugnis A (`180/1000`) mit
    Untererfüllung bei Erzeugnis B (`0/1000`) über eine Summenzeile (`180/2000`) ist unzulässig! -/
structure ErzeugnisMengenPruefungArt16 where
  /-- Bezeichnung oder KN-Code des relevanten Erzeugnisses. -/
  erzeugnisKennung : String
  /-- Gesamtmenge dieses einzelnen relevanten Erzeugnisses im Vorjahr (ganzzahlig in gleicher
      Einheit, z. B. kg). -/
  gesamtMengeVorjahr : Nat
  /-- Überprüfte Menge dieses einzelnen relevanten Erzeugnisses in derselben Einheit. -/
  kontrollierteMenge : Nat
deriving DecidableEq, Repr

/-- Exakte 9-%-Mengenquotenprüfung für ein einzelnes relevantes Erzeugnis nach Art. 16 Abs. 9. -/
def erzeugnisMengenQuoteErfuelltArt16Abs9 (m : ErzeugnisMengenPruefungArt16) : Bool :=
  quoteErfuelltExakt m.kontrollierteMenge m.gesamtMengeVorjahr 9

/-- Einzelprüfung aller übergebenen Erzeugnismengen (bewahrt die Einzelergebnisse wie
    `[true, false]` ohne unzulässige Aufsummierung!). -/
def erzeugnisMengenQuotenEinzelnArt16Abs9 (ms : List ErzeugnisMengenPruefungArt16) : List Bool :=
  ms.map erzeugnisMengenQuoteErfuelltArt16Abs9

/-- Sachverhalt zur Prüfung der jährlichen Kontrollquote eines Mitgliedstaats für *einen*
    relevanten Rohstoff und *eine* Länder-Risikostufe nach Art. 16 Abs. 8–11. -/
structure KontrollQuotenPruefung where
  rohstoff : RelevanterRohstoff
  risikoStufe : RisikoKategorieLand
  /-- Gesamtzahl der im Vorjahr tätigen quotierten Akteure (Marktteilnehmer, nachgelagerte
      Nicht-KMU-Marktteilnehmer, Nicht-KMU-Händler) für diesen Rohstoff und diese Risikostufe. -/
  gesamtAkteureVorjahr : Nat
  /-- Anzahl der nach Art. 16 Abs. 11 (Art. 18 Abs. 1 Buchst. a–b bzw. Art. 19 Abs. 1)
      vollständig überprüften Akteure. -/
  kontrollierteAkteure : Nat
  /-- Art. 16 Abs. 9 (maßgeblich für `.hoch`): Einzelne Mengenprüfungen für **jedes** relevante
      Erzeugnis dieses Rohstoffs. Bei `.hoch` und `gesamtAkteureVorjahr > 0` darf eine leere Liste
      `[]` *nicht* zu `.ja` führen! -/
  erzeugnisMengen : List ErzeugnisMengenPruefungArt16
  /-- Expliziter Vollständigkeitsvertrag für Art. 16 Abs. 9: Deckt `erzeugnisMengen` sämtliche
      relevanten Erzeugnisse dieses Rohstoffs aus Hochrisikoländern einzeln ab?
      Standardmäßig `none` (→ ehrlich `.offen` auf Hochrisiko-Zeilen), sodass `.ja` eine
      ausdrückliche Bestätigung `some true` verlangt (`some false` → `.nein`). -/
  alleRelevantenErzeugnisseAbgedeckt : Option Bool := none
deriving DecidableEq, Repr

/-- Art. 16 Abs. 8–11: Erfüllt der Mitgliedstaat die jährliche Kontrollquote für diesen Rohstoff
    und diese Risikostufe exakt (ohne Rundungsfehler)?
    * `.gering`: `kontrollierteAkteure * 100 ≥ gesamtAkteureVorjahr * 1`
    * `.normal`: `kontrollierteAkteure * 100 ≥ gesamtAkteureVorjahr * 3`
    * `.hoch`: `kontrollierteAkteure * 100 ≥ gesamtAkteureVorjahr * 9` **UND** für **jedes**
      einzelne relevante Erzeugnis `kontrollierteMenge * 100 ≥ gesamtMengeVorjahr * 9` samt
      nicht-leerer Einzelabdeckung bei `gesamtAkteureVorjahr > 0` und ausdrücklicher Bestätigung
      der Erzeugnisvollständigkeit (`alleRelevantenErzeugnisseAbgedeckt = some true`). -/
def kontrollQuoteErfuelltArt16 (p : KontrollQuotenPruefung) : Ergebnis :=
  let akteureOk :=
    quoteErfuelltExakt p.kontrollierteAkteure p.gesamtAkteureVorjahr
      (kontrollQuoteAkteureProzent p.risikoStufe)
  if !akteureOk then .nein
  else
    match p.risikoStufe with
    | .gering | .normal => .ja
    | .hoch =>
      if !(p.erzeugnisMengen.all erzeugnisMengenQuoteErfuelltArt16Abs9) then .nein
      else if p.erzeugnisMengen.isEmpty && p.gesamtAkteureVorjahr > 0 then
        -- Bei aktiven Hochrisiko-Akteuren ohne Erzeugnismengen-Zeilen darf Art. 16 Abs. 9
        -- niemals als erfüllt (`.ja`) bejaht werden!
        match p.alleRelevantenErzeugnisseAbgedeckt with
        | some false => .nein
        | _ => .offen
      else
        optionBoolZuErgebnis p.alleRelevantenErzeugnisseAbgedeckt

/-- Art. 16 Abs. 8–11: Die quantifizierten Kontrollziele müssen für **jeden** der sieben
    relevanten Rohstoffe und **alle drei** Länder-Risikostufen (`[.gering, .normal, .hoch]`)
    einzeln erfüllt werden (keine Verrechnung zwischen Rohstoffen oder Risikostufen).
    `.ja` erfordert die vollständige Abdeckung aller 7 × 3 = 21 Kombinationen ohne `.nein`/`.offen`;
    eine leere Liste oder bloße Niedrigrisiko-Zeilen liefern ehrlich `.offen`! -/
def alleRohstoffQuotenErfuelltArt16 (pruefungen : List KontrollQuotenPruefung) : Ergebnis :=
  if pruefungen.isEmpty then .offen
  else if pruefungen.any (fun p => kontrollQuoteErfuelltArt16 p == .nein) then .nein
  else if pruefungen.any (fun p => kontrollQuoteErfuelltArt16 p == .offen) then .offen
  else if RelevanterRohstoff.alle.all (fun r =>
    RisikoKategorieLand.alle.all (fun k =>
      pruefungen.any (fun p => p.rohstoff == r && p.risikoStufe == k))) then .ja
  else .offen

/-- Art. 16 Abs. 14: Ist die 10-Jahres-Aufbewahrungsfrist für Kontrollaufzeichnungen erfüllt? -/
def aufbewahrungKontrollAktenKonform (jahre : Nat) : Bool :=
  jahre ≥ aufbewahrungKontrollenJahre

/-- Art. 17 Abs. 3: Liegt eine Erst-Aussetzung (ohne förmliche Verlängerung) innerhalb der
    gesetzlichen Höchstfrist (`3 Arbeitstage` bzw. `72 Stunden` bei verderblichen Erzeugnissen)? -/
def erstAussetzungFristKonformArt17 (verderblich : Bool) (verstricheneArbeitstage : Nat)
    (verstricheneStunden : Nat) (verlaengerungBeschlossen : Bool) : Bool :=
  if verlaengerungBeschlossen then true
  else if verderblich then verstricheneStunden ≤ aussetzungVerderblichStunden
  else verstricheneArbeitstage ≤ aussetzungRegelArbeitstage

/-! ## 3. Einstweilige Maßnahmen, Korrekturmaßnahmen und Sanktionen (Art. 23–25) -/

/-- Anlass für einstweilige Maßnahmen nach Art. 23 Buchst. a–c. -/
inductive AnlassArt23 where
  | pruefungNachweiseOderBedenkenArt31
  | kontrolleArt18Oder19
  | risikoerkennungInformationssystemArt33
deriving DecidableEq, Repr

/-- Art. 23: Ist die zuständige Behörde befugt, unverzüglich einstweilige Maßnahmen (Beschlagnahme,
    Aussetzung des Inverkehrbringens, der Bereitstellung oder der Ausfuhr) einzuleiten? -/
def einstweiligeMassnahmeZulaessigArt23 (_anlass : AnlassArt23)
    (moeglicherVerstossFestgestellt : Option Bool) : Ergebnis :=
  optionBoolZuErgebnis moeglicherVerstossFestgestellt

/-- Korrekturmaßnahme aus dem Mindestkatalog des Art. 24 Abs. 2 Buchst. a–d. -/
inductive KorrekturMassnahmeArt24 where
  | behebungFormellerVerstoesse
  | verhinderungInverkehrbringenOderAusfuhr
  | sofortigeRuecknahmeOderRueckruf
  | spendeGemeinnuetzigOderAbfallEntsorgung
deriving DecidableEq, Repr

/-- Art. 24 Abs. 1–4: Genügt das Korrekturprogramm den Anforderungen des Art. 24?
    Erfordert mindestens eine geeignete und verhältnismäßige Maßnahme aus Abs. 2 **sowie**
    unabhängig davon die Behebung von Mängeln in der Sorgfaltspflichtregelung nach Abs. 3. -/
def korrekturMassnahmenKonformArt24 (massnahmen : List KorrekturMassnahmeArt24)
    (geeignetUndVerhaeltnismaessig : Option Bool) (maengelSorgfaltspflichtBehoben : Bool) :
    Ergebnis :=
  if massnahmen.isEmpty || !maengelSorgfaltspflichtBehoben then .nein
  else optionBoolZuErgebnis geeignetUndVerhaeltnismaessig

/-- Art. 25 Abs. 1 & Abs. 2 Buchst. a: Prüfung der gesetzlichen Geldbußen-Obergrenze.
    * **Juristische Personen** (`istJuristischePerson = true`, Art. 25 Abs. 2 Buchst. a Halbsatz 2):
      Exakte ganzzahlige Prüfung beider unionsrechtlicher Mindestgrenzen:
      1. mindestens `4 %` des jährlichen unionsweiten Gesamtumsatzes im Vorjahr
         (`hoechstbetrag * 100 ≥ unionsUmsatzVorjahr * 4`), **und**
      2. gegebenenfalls so erhöht, dass er **streng höher** ausfällt als der potenzielle
         wirtschaftliche Gewinn (`hoechstbetrag > potenziellerWirtschaftlicherGewinn`).
    * **Natürliche Personen** (`istJuristischePerson = false`, Art. 25 Abs. 1 & Abs. 2 Buchst. a
      Halbsatz 1 i. V. m. Buchst. b–c): Weder die `4-%`-Umsatzgrenze noch das strikte
      Übersteigungsgebot des Halbsatzes 2 gelten; maßgeblich sind Wirksamkeit, Verhältnismäßigkeit,
      Abschreckung, tatsächliche Gewinnabschöpfung (einschl. Einziehung nach Buchst. b–c) und
      stufenweise Erhöhung bei Wiederholung. Ohne gesonderte Feststellung dieser allgemeinen
      Anforderungen (`none`) bleibt das Ergebnis — auch bei `hoechstbetrag == potenziellerGewinn` —
      ehrlich `.offen`. -/
def bussgeldObergrenzeKonformArt25 (istJuristischePerson : Bool)
    (unionsUmsatzVorjahr hoechstbetrag potenziellerWirtschaftlicherGewinn : Nat)
    (allgemeineAnforderungenNatuerlichePersonErfuellt : Option Bool := none) : Ergebnis :=
  if !istJuristischePerson then
    optionBoolZuErgebnis allgemeineAnforderungenNatuerlichePersonErfuellt
  else if hoechstbetrag * 100 ≥ unionsUmsatzVorjahr * bussgeldMindestObergrenzeProzent &&
          hoechstbetrag > potenziellerWirtschaftlicherGewinn then
    .ja
  else
    .nein

/-- Art. 25 Abs. 2 Buchst. d: Wahrt ein vorübergehender Ausschluss von Verfahren zur Vergabe
    öffentlicher Aufträge und öffentlicher Finanzierung die gesetzliche Höchstdauer von `12` Monaten? -/
def vergabeausschlussDauerKonformArt25 (monate : Nat) : Bool :=
  monate ≤ vergabeausschlussMaxMonate

/-- Art. 25 Abs. 2 Buchst. e–f: Sind das vorübergehende Verkehrsverbot oder das Verbot der
    vereinfachten Sorgfaltspflicht nach Art. 13 zulässig (erfordern schwerwiegenden oder
    wiederholten Verstoß)? -/
def schweresVerbotZulaessigArt25 (schwerwiegenderVerstoss : Option Bool)
    (wiederholterVerstoss : Bool) : Ergebnis :=
  if wiederholterVerstoss then .ja
  else optionBoolZuErgebnis schwerwiegenderVerstoss

/-- Art. 25 Abs. 3: Wahrt die Mitteilung eines rechtskräftigen Urteils gegen eine juristische
    Person an die Kommission die `30-Tage`-Frist? -/
def urteilsMitteilungFristKonformArt25 (tageSeitRechtskraft : Nat) : Bool :=
  tageSeitRechtskraft ≤ dreissigTageFrist

/-! ## 4. Zollkontrollen & EU CSW-CERTEX (Art. 26–28) -/

/-- Art des Zollverfahrens nach Art. 26 Abs. 1. -/
inductive ZollVerfahrenEUDR where
  /-- Überlassung zum zollrechtlich freien Verkehr (Einfuhr, Art. 201 UZK). -/
  | ueberlassungFreierVerkehr
  /-- Ausfuhr (Art. 269 UZK). -/
  | ausfuhr
deriving DecidableEq, Repr

/-- Art. 26 Abs. 1 Satz 3: Gilt Kapitel VII der Marktüberwachungs-VO (EU) 2019/1020 für
    EUDR-Zollkontrollen? Ausdrücklich **nein** (`false`)! -/
def kapitelVII_VO2019_1020GiltFuerEUDR : Bool := false

/-- Art. 26 Abs. 10: Gilt die zollrechtliche Überlassung als Konformitätsnachweis für EUDR?
    Ausdrücklich **nein** (`false`)! -/
def zollFreigabeIstKonformitaetsnachweisEUDR : Bool := false

/-- Art. 26 Abs. 4: Muss der Zollanmelder vor Überlassung zum freien Verkehr oder zur Ausfuhr
    die Referenznummer der Sorgfaltserklärung bzw. die Identifikationsnummer für Kleinst- oder
    Kleinprimärerzeuger mitteilen?
    **Wesentliche Ausnahme in Art. 26 Abs. 4 Satz 3 (neu durch `VO (EU) 2025/2650`):**
    Gilt **nicht** für die Ausfuhr eines relevanten Erzeugnisses durch einen *nachgelagerten
    Marktteilnehmer*! -/
def referenznummerAnZollErforderlichArt26 (verfahren : ZollVerfahrenEUDR) (rolle : AkteursRolle)
    (ueberSchnittstelleArt28Abs2Bereitgestellt : Bool) : Bool :=
  if ueberSchnittstelleArt28Abs2Bereitgestellt then false
  else
    match verfahren, rolle with
    | .ausfuhr, .nachgelagerterMarktteilnehmer => false
    | _, _ => true

/-- Status der Sorgfaltserklärung im Informationssystem (Art. 33) bei Abruf über EU CSW-CERTEX
    (Art. 26 Abs. 6–9), einschließlich `.unbekannt` für noch ungeklärte Zollstatuslagen. -/
inductive ZollStatusArt26 where
  /-- Kein Kontrollbedarf nach Art. 17 Abs. 2 festgestellt (Art. 26 Abs. 8 Buchst. a). -/
  | keinKontrollbedarf
  /-- Aussetzung nach Art. 17 Abs. 2/Art. 26 Abs. 7 aktiv, Frist läuft oder Verlängerung beantragt. -/
  | kontrolleAussetzungAktiv
  /-- Aussetzung abgelaufen ohne Verlängerungsantrag nach Art. 17 Abs. 3 (Art. 26 Abs. 8 Buchst. b)
      oder von zuständiger Behörde aufgehoben (Buchst. c). -/
  | aussetzungBeendetOderAufgehoben
  /-- Zuständige Behörde hat Nichtkonformität festgestellt und mitgeteilt (Art. 26 Abs. 9). -/
  | nichtKonformFestgestellt
  /-- Status im Informationssystem ist noch ungeklärt (`→ .offen`, sofern keine sonstige Sperre). -/
  | unbekannt
deriving DecidableEq, Repr

/-- Art. 26 Abs. 4–9 i. V. m. Art. 28 Abs. 1: Darf die Zollbehörde die Überlassung zum
    zollrechtlich freien Verkehr oder zur Ausfuhr nach EUDR gestatten?
    * Vor Einrichtung der elektronischen Schnittstelle EU CSW-CERTEX (Art. 28 Abs. 1, Frist
      `1. Dezember 2029`) gelten Art. 26 Abs. 6–9 noch nicht; fehlt eine nach Art. 26 Abs. 4
      erforderliche Referenz- bzw. Identifikationsnummer (`some false`), ist die Überlassung
      unzulässig (`.nein`), andernfalls richtet sich die Freigabe nach dem Behördenaustausch nach
      Art. 27 (`.offen`, bzw. `.nein` bei verneinten sonstigen Zollformalitäten).
    * Ab Einrichtung der Schnittstelle greift das automatisierte Prüfsystem der Art. 26 Abs. 6–9;
      unbekannte Referenzvorlage (`none`) oder unbekannter Zollstatus (`.unbekannt`) führen ehrlich
      zu `.offen` (Kleene-monoton!). -/
def zollUeberlassungZulaessigArt26 (verfahren : ZollVerfahrenEUDR) (rolle : AkteursRolle)
    (cswCertexEingerichtet : Bool) (referenzOderIdVorgelegt : Option Bool)
    (ueberSchnittstelleArt28Abs2 : Bool) (status : ZollStatusArt26)
    (sonstigeZollFormalitaetenErfuellt : Option Bool) : Ergebnis :=
  let refOk : Ergebnis :=
    if referenznummerAnZollErforderlichArt26 verfahren rolle ueberSchnittstelleArt28Abs2 then
      optionBoolZuErgebnis referenzOderIdVorgelegt
    else .ja
  let pruefOk : Ergebnis :=
    if !cswCertexEingerichtet then
      -- Art. 26 Abs. 5 Buchst. a: Abs. 6–9 gelten noch nicht; Austausch nach Art. 27 maßgeblich.
      ergebnisUnd .offen (optionBoolZuErgebnis sonstigeZollFormalitaetenErfuellt)
    else
      match status with
      | .nichtKonformFestgestellt | .kontrolleAussetzungAktiv => .nein
      | .unbekannt =>
        ergebnisUnd .offen (optionBoolZuErgebnis sonstigeZollFormalitaetenErfuellt)
      | .keinKontrollbedarf | .aussetzungBeendetOderAufgehoben =>
        optionBoolZuErgebnis sonstigeZollFormalitaetenErfuellt
  ergebnisUnd refOk pruefOk

/-! ## 5. Begründete Bedenken (Art. 31) und Zugang zur Justiz (Art. 32) -/

/-- Art. 31 Abs. 3: Wahrt die zuständige Behörde die Unterrichtungsfrist nach Eingang begründeter
    Bedenken?
    Enthält ausdrückliche nationale Öffnungsklausel („Sofern im nationalen Recht nichts anderes
    vorgesehen ist“): Ohne abweichende nationale Frist gelten `≤ 30 Tage` (mit Begründung); bei
    abweichendem nationalen Recht oder ungeklärter Rechtslage ehrlich `.offen`. -/
def bedenkenAntwortFristKonformArt31 (tageSeitEingang : Nat) (entscheidungBegruendet : Bool)
    (abweichendeNationaleFrist : Option Bool) : Ergebnis :=
  if !entscheidungBegruendet then .nein
  else
    match abweichendeNationaleFrist with
    | some false => boolZuErgebnis (tageSeitEingang ≤ dreissigTageFrist)
    | some true | none => .offen

/-- Art. 32 Abs. 1–2: Hat eine natürliche oder juristische Person Zugang zu Verwaltungs- oder
    Gerichtsverfahren zur Überprüfung von Entscheidungen, Handlungen oder Unterlassungen der
    zuständigen Behörden nach der EUDR?
    Hängt nach Art. 32 Abs. 1–2 ehrlich am nach nationalem Recht bestimmten „ausreichenden
    Interesse“ (wobei Einreicher begründeter Bedenken nach Art. 31 ausdrücklich einbezogen sein
    können) sowie an einer etwaigen nationalen Vorverfahrens-Erschöpfungspflicht. -/
def zugangZurJustizArt32 (ausreichendesInteresseNachNationalemRecht : Option Bool)
    (vorverfahrenErforderlich : Option Bool) (vorverfahrenAusgeschoepft : Bool) : Ergebnis :=
  let interessenOk := optionBoolZuErgebnis ausreichendesInteresseNachNationalemRecht
  let vorverfahrenOk : Ergebnis :=
    match vorverfahrenErforderlich with
    | some false => .ja
    | some true => boolZuErgebnis vorverfahrenAusgeschoepft
    | none => if vorverfahrenAusgeschoepft then .ja else .offen
  ergebnisUnd interessenOk vorverfahrenOk

/-! ## Beidseitige Grenzwert-, Quoten-, Bußgeld- und Benchmarking-Theoreme -/

/-- **Exakte Kontrollquoten-Kante Art. 16 Abs. 8 (`3 %`, ohne Rundungsfehler):**
    Bei `101` Akteuren im Vorjahr reichen `3` kontrollierte Akteure *nicht* (`300 < 303` → `.nein`),
    erst `4` kontrollierte Akteure erfüllen die 3-%-Quote (`400 ≥ 303` → `.ja`). -/
theorem kontrollquote_3prozent_exakt_101 :
    kontrollQuoteErfuelltArt16
      { rohstoff := .soja, risikoStufe := .normal, gesamtAkteureVorjahr := 101,
        kontrollierteAkteure := 3, erzeugnisMengen := [] } = .nein ∧
    kontrollQuoteErfuelltArt16
      { rohstoff := .soja, risikoStufe := .normal, gesamtAkteureVorjahr := 101,
        kontrollierteAkteure := 4, erzeugnisMengen := [] } = .ja :=
  ⟨rfl, rfl⟩

/-- **Exakte Kontrollquoten-Kante Art. 16 Abs. 10 (`1 %`):**
    Bei `101` Akteuren reicht `1` Kontrolle *nicht* (`100 < 101`), erst `2` Kontrollen genügen. -/
theorem kontrollquote_1prozent_exakt_101 :
    kontrollQuoteErfuelltArt16
      { rohstoff := .holz, risikoStufe := .gering, gesamtAkteureVorjahr := 101,
        kontrollierteAkteure := 1, erzeugnisMengen := [] } = .nein ∧
    kontrollQuoteErfuelltArt16
      { rohstoff := .holz, risikoStufe := .gering, gesamtAkteureVorjahr := 101,
        kontrollierteAkteure := 2, erzeugnisMengen := [] } = .ja :=
  ⟨rfl, rfl⟩

/-- **Doppelte Hochrisiko-Quote Art. 16 Abs. 9 (`9 %` Akteure UND `9 %` Menge je Erzeugnis):**
    1. Einzelnes Erzeugnis: `89/1000` (`8,9 %`) scheitert (`.nein`), `90/1000` (`9,0 %`) genügt (`.ja`).
    2. Keine Quersubventionierung zwischen Erzeugnissen: `10/101` Akteure mit zwei Erzeugnissen
       `180/1000` und `0/1000` (zusammen scheinbar `180/2000 = 9 %`) ergibt in der Einzelprüfung
       `[true, false]` → insgesamt `.nein`!
    3. Leere Erzeugnisliste `[]` bei aktiven Hochrisiko-Akteuren (`101 > 0`) ergibt niemals `.ja`,
       sondern ehrlich `.offen`; ebenso ergibt `alleRohstoffQuotenErfuelltArt16 [] = .offen`. -/
theorem kontrollquote_9prozent_doppelt_erzeugnis_einzeln :
    kontrollQuoteErfuelltArt16
      { rohstoff := .holz, risikoStufe := .hoch, gesamtAkteureVorjahr := 100,
        kontrollierteAkteure := 10,
        erzeugnisMengen := [{ erzeugnisKennung := "4407", gesamtMengeVorjahr := 1000,
                              kontrollierteMenge := 89 }] } = .nein ∧
    kontrollQuoteErfuelltArt16
      { rohstoff := .holz, risikoStufe := .hoch, gesamtAkteureVorjahr := 100,
        kontrollierteAkteure := 10,
        erzeugnisMengen := [{ erzeugnisKennung := "4407", gesamtMengeVorjahr := 1000,
                              kontrollierteMenge := 90 }],
        alleRelevantenErzeugnisseAbgedeckt := some true } = .ja ∧
    erzeugnisMengenQuotenEinzelnArt16Abs9
      [ { erzeugnisKennung := "4407", gesamtMengeVorjahr := 1000, kontrollierteMenge := 180 },
        { erzeugnisKennung := "4412", gesamtMengeVorjahr := 1000, kontrollierteMenge := 0 } ] =
      [true, false] ∧
    kontrollQuoteErfuelltArt16
      { rohstoff := .holz, risikoStufe := .hoch, gesamtAkteureVorjahr := 101,
        kontrollierteAkteure := 10,
        erzeugnisMengen :=
          [ { erzeugnisKennung := "4407", gesamtMengeVorjahr := 1000, kontrollierteMenge := 180 },
            { erzeugnisKennung := "4412", gesamtMengeVorjahr := 1000, kontrollierteMenge := 0 } ] } = .nein ∧
    kontrollQuoteErfuelltArt16
      { rohstoff := .holz, risikoStufe := .hoch, gesamtAkteureVorjahr := 101,
        kontrollierteAkteure := 10, erzeugnisMengen := [] } = .offen ∧
    alleRohstoffQuotenErfuelltArt16 [] = .offen :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Art. 16 Abs. 11 Rohstoff-Trennung & Vollständigkeit:**
    Übererfüllung bei Kaffee (`20 %`) heilt eine Untererfüllung bei Holz (`0 %`) nicht (`.nein`),
    und eine unvollständige Liste mit nur einem erfüllten Rohstoff bleibt ehrlich `.offen`. -/
theorem kontrollquote_keine_quersubventionierung_zwischen_rohstoffen :
    alleRohstoffQuotenErfuelltArt16
      [ { rohstoff := .kaffee, risikoStufe := .gering, gesamtAkteureVorjahr := 100,
          kontrollierteAkteure := 20, erzeugnisMengen := [] },
        { rohstoff := .holz, risikoStufe := .gering, gesamtAkteureVorjahr := 100,
          kontrollierteAkteure := 0, erzeugnisMengen := [] } ] = .nein ∧
    alleRohstoffQuotenErfuelltArt16
      [ { rohstoff := .kaffee, risikoStufe := .gering, gesamtAkteureVorjahr := 100,
          kontrollierteAkteure := 20, erzeugnisMengen := [] } ] = .offen :=
  ⟨rfl, rfl⟩

/-- **Art. 16 Abs. 8–11 Vollständigkeit bei Hochrisiko-Erzeugnissen & allen 3 Risikostufen:**
    1. Hochrisiko-Holz mit erfüllter Einzelzeile `4407` (`180/1000`), aber weggelassenem
       Vollständigkeitsnachweis (Default `alleRelevantenErzeugnisseAbgedeckt := none`, z. B.
       wenn `4412` fehlt) liefert ehrlich `.offen` (nicht `.ja`); erst `some true` ergibt `.ja`.
    2. Sieben bestandene Niedrigrisiko-Zeilen (alle 7 Rohstoffe, aber ohne `.normal`/`.hoch`)
       liefern in `alleRohstoffQuotenErfuelltArt16` ehrlich `.offen` (nicht `.ja`).
    3. Erst alle 21 bestandenen `(Rohstoff, Risikostufe)`-Zeilen (mit bestätigter
       Erzeugnisvollständigkeit auf `.hoch`) ergeben `.ja`; scheitert auch nur ein einzelnes
       Erzeugnis (`4412` mit `0/1000`), kippt die Gesamtprüfung sofort auf `.nein`. -/
theorem kontrollquote_vollstaendigkeit_erzeugnis_und_alle_risikostufen :
    let holzNur4407Default : KontrollQuotenPruefung :=
      { rohstoff := .holz, risikoStufe := .hoch, gesamtAkteureVorjahr := 101,
        kontrollierteAkteure := 10,
        erzeugnisMengen := [{ erzeugnisKennung := "4407", gesamtMengeVorjahr := 1000,
                              kontrollierteMenge := 180 }] }
    let nurGering : List KontrollQuotenPruefung :=
      RelevanterRohstoff.alle.map (fun r =>
        { rohstoff := r, risikoStufe := .gering, gesamtAkteureVorjahr := 100,
          kontrollierteAkteure := 1, erzeugnisMengen := [] })
    let alle21Bestanden : List KontrollQuotenPruefung :=
      RelevanterRohstoff.alle.flatMap (fun r =>
        RisikoKategorieLand.alle.map (fun k =>
          match k with
          | .gering =>
            { rohstoff := r, risikoStufe := .gering, gesamtAkteureVorjahr := 100,
              kontrollierteAkteure := 1, erzeugnisMengen := [] }
          | .normal =>
            { rohstoff := r, risikoStufe := .normal, gesamtAkteureVorjahr := 100,
              kontrollierteAkteure := 3, erzeugnisMengen := [] }
          | .hoch =>
            { rohstoff := r, risikoStufe := .hoch, gesamtAkteureVorjahr := 100,
              kontrollierteAkteure := 9,
              erzeugnisMengen := [{ erzeugnisKennung := "vollstaendig",
                                    gesamtMengeVorjahr := 1000, kontrollierteMenge := 90 }],
              alleRelevantenErzeugnisseAbgedeckt := some true }))
    let mit4412Fehlschlag : List KontrollQuotenPruefung :=
      { rohstoff := .holz, risikoStufe := .hoch, gesamtAkteureVorjahr := 101,
        kontrollierteAkteure := 10,
        erzeugnisMengen :=
          [ { erzeugnisKennung := "4407", gesamtMengeVorjahr := 1000, kontrollierteMenge := 180 },
            { erzeugnisKennung := "4412", gesamtMengeVorjahr := 1000, kontrollierteMenge := 0 } ],
        alleRelevantenErzeugnisseAbgedeckt := some true } :: alle21Bestanden
    kontrollQuoteErfuelltArt16 holzNur4407Default = .offen ∧
    kontrollQuoteErfuelltArt16 { holzNur4407Default with alleRelevantenErzeugnisseAbgedeckt := some true } = .ja ∧
    alleRohstoffQuotenErfuelltArt16 nurGering = .offen ∧
    alleRohstoffQuotenErfuelltArt16 alle21Bestanden = .ja ∧
    alleRohstoffQuotenErfuelltArt16 mit4412Fehlschlag = .nein := by
  decide

/-- **Exakte Geldbußen-Obergrenze Art. 25 Abs. 2 Buchst. a (`≥ 4 %` Umsatz UND `> Gewinn` bei
    juristischen Personen vs. `.offen` bei natürlichen Personen):**
    1. Juristische Person: Umsatz-Kante bei `101` (`4` → `.nein`, `5` → `.ja`) und striktes
       Gewinnübersteigungsgebot (`4000 == 4000` → `.nein`, `4001 > 4000` → `.ja`).
    2. Natürliche Person: Gleichheit `401 == 401` führt *nicht* automatisch zu `.nein`, sondern
       bleibt ohne Prüfung der allgemeinen Kriterien des Halbsatzes 1 (Wirksamkeit,
       Verhältnismäßigkeit, Abschöpfung/Einziehung) ehrlich `.offen`. -/
theorem bussgeld_obergrenze_4prozent_und_gewinn_exakt :
    bussgeldObergrenzeKonformArt25 true 101 4 0 = .nein ∧
    bussgeldObergrenzeKonformArt25 true 101 5 0 = .ja ∧
    bussgeldObergrenzeKonformArt25 true 100000 4000 4000 = .nein ∧
    bussgeldObergrenzeKonformArt25 true 100000 4001 4000 = .ja ∧
    bussgeldObergrenzeKonformArt25 false 10001 401 401 = .offen ∧
    bussgeldObergrenzeKonformArt25 false 10001 401 401 (some true) = .ja :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Art. 25 Abs. 2 Buchst. d Vergabeausschluss-Cliff:** `12` Monate zulässig, `13` Monate unzulässig. -/
theorem vergabeausschluss_12_monate_cliff :
    vergabeausschlussDauerKonformArt25 12 = true ∧
    vergabeausschlussDauerKonformArt25 13 = false := ⟨rfl, rfl⟩

/-- **Art. 29 Abs. 2 & `DVO (EU) 2025/1093` Benchmarking-Übergang:**
    Am `25. Mai 2025` hatten alle Länder noch normales Risiko (`.normal`); ab `26. Mai 2025` sind
    EU-Mitgliedstaaten (z. B. `DE`) `.gering`, die vier gelisteten Länder (z. B. `Belarus`) `.hoch`
    und nicht gelistete Länder (z. B. `Brasilien`) weiterhin `.normal`. -/
theorem benchmarking_stichtag_20250526 :
    landRisikoStufeAmDatum 20250525 (.euMitgliedstaat .DE) = .normal ∧
    landRisikoStufeAmDatum 20250526 (.euMitgliedstaat .DE) = .gering ∧
    landRisikoStufeAmDatum 20250526 .belarus = .hoch ∧
    landRisikoStufeAmDatum 20250526 .brasilien = .normal := ⟨rfl, rfl, rfl, rfl⟩

/-- **`DVO (EU) 2025/1093` Sprachdivergenz Zentralafrikanische Republik (DE/EN vs. FR):**
    Im deutschen und englischen Anhang sowie in der Kommissionsliste ist die Zentralafrikanische
    Republik als Niedrigrisikoland (`.gering`, `1 %`-Quote, Art.-13-fähig) gelistet; im
    französischen Amtsblatt (`139` statt `140` Einträge) fehlt sie, was isoliert über Art. 1 Abs. 2
    zu `.normal` (`3 %`-Quote, Art. 13 gesperrt → `.nein`) führt. -/
theorem dvo2025_1093_zentralafrika_sprachdivergenz_folgen :
    let stufeDeEn := landRisikoStufeNachLesart .deEnUndKommissionsliste 20250526 .zentralafrikanischeRepublik
    let stufeFr := landRisikoStufeNachLesart .frAmtsblattIsoliert 20250526 .zentralafrikanischeRepublik
    stufeDeEn = .gering ∧
    stufeFr = .normal ∧
    kontrollQuoteAkteureProzent stufeDeEn = 1 ∧
    kontrollQuoteAkteureProzent stufeFr = 3 ∧
    vereinfachteSorgfaltZulaessigArt13
      { alleRohstoffeAusGeringRisikoLand := (stufeDeEn == .gering),
        umgehungsUndVermischungsrisikoVernachlaessigbar := some true,
        gegeninformationenOderBedenkenArt31 := some false,
        anwendungArt13Untersagt := false } = .ja ∧
    vereinfachteSorgfaltZulaessigArt13
      { alleRohstoffeAusGeringRisikoLand := (stufeFr == .gering),
        umgehungsUndVermischungsrisikoVernachlaessigbar := some true,
        gegeninformationenOderBedenkenArt31 := some false,
        anwendungArt13Untersagt := false } = .nein :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Art. 26 Abs. 4 Satz 3 Ausfuhr-Ausnahme & unbekannter Zollstatus:**
    Ein Marktteilnehmer muss bei Ausfuhr eine Referenznummer an den Zoll übermitteln (`true`),
    ein nachgelagerter Marktteilnehmer bei Ausfuhr hingegen nicht (`false`); ein unbekannter
    Zollstatus (`.unbekannt`) oder eine ungeklärte Referenzvorlage (`none`) ergeben ehrlich `.offen`. -/
theorem art26_4_ausfuhr_ausnahme_und_unbekannter_status :
    referenznummerAnZollErforderlichArt26 .ausfuhr .marktteilnehmer false = true ∧
    referenznummerAnZollErforderlichArt26 .ausfuhr .nachgelagerterMarktteilnehmer false = false ∧
    zollUeberlassungZulaessigArt26 .ueberlassungFreierVerkehr .marktteilnehmer true (some true)
      false .unbekannt (some true) = .offen ∧
    zollUeberlassungZulaessigArt26 .ueberlassungFreierVerkehr .marktteilnehmer true none
      false .keinKontrollbedarf (some true) = .offen ∧
    zollUeberlassungZulaessigArt26 .ueberlassungFreierVerkehr .marktteilnehmer true none
      false .nichtKonformFestgestellt (some true) = .nein :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- **Kleene-Monotonie von `zollUeberlassungZulaessigArt26` (Referenzvorlage `none → some b`):** -/
theorem zollUeberlassungZulaessigArt26_monoton_referenz
    (v : ZollVerfahrenEUDR) (r : AkteursRolle) (csw art28 : Bool)
    (st : ZollStatusArt26) (sonst : Option Bool) (b : Bool) :
    ergebnisInfoLe
      (zollUeberlassungZulaessigArt26 v r csw none art28 st sonst)
      (zollUeberlassungZulaessigArt26 v r csw (some b) art28 st sonst) := by
  unfold zollUeberlassungZulaessigArt26
  by_cases h : referenznummerAnZollErforderlichArt26 v r art28 = true
  · simp only [h, ↓reduceIte, optionBoolZuErgebnis]
    exact ergebnisUnd_monoton (Or.inl rfl) (Or.inr rfl)
  · simp only [h, Bool.false_eq_true, ↓reduceIte]
    exact Or.inr rfl

/-- **Art. 31 Abs. 3 Frist & Öffnungsklausel:** Ohne abweichende nationale Frist sind `30` Tage
    zulässig (`.ja`), `31` Tage unzulässig (`.nein`); bei bestehender nationaler Abweichung bleibt
    das unionsrechtliche Ergebnis ehrlich `.offen`. -/
theorem art31_3_frist_und_oeffnungsklausel :
    bedenkenAntwortFristKonformArt31 30 true (some false) = .ja ∧
    bedenkenAntwortFristKonformArt31 31 true (some false) = .nein ∧
    bedenkenAntwortFristKonformArt31 45 true (some true) = .offen := ⟨rfl, rfl, rfl⟩

/-- **Art. 17 Abs. 3 Aussetzungsfrist-Kante:** `3` Arbeitstage / `72` Stunden konform,
    `4` Arbeitstage / `73` Stunden ohne Verlängerung nicht mehr konform. -/
theorem art17_3_aussetzungsfrist_cliff :
    erstAussetzungFristKonformArt17 false 3 0 false = true ∧
    erstAussetzungFristKonformArt17 false 4 0 false = false ∧
    erstAussetzungFristKonformArt17 true 0 72 false = true ∧
    erstAussetzungFristKonformArt17 true 0 73 false = false := ⟨rfl, rfl, rfl, rfl⟩

end EuLawLean.EUDR
