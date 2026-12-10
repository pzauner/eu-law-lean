import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Umweltinformations-RL (RL 2003/4/EG): Begriffe, Behörden und Richtliniencharakter

Fassung: Amtsblatt der Europäischen Union Nr. L 041 vom 14. 2. 2003, S. 26–32 (`32003L0004`;
CELLAR-Abruf über `Accept: text/html`, siehe `sources/manifest.json`).

Richtliniencharakter (Art. 10 bis 13 und ErwG 24):
Die RL 2003/4/EG ist eine an alle Mitgliedstaaten gerichtete Richtlinie (Art. 13), die am
14. Februar 2003 in Kraft getreten ist (Art. 12) und bis zum 14. Februar 2005 umzusetzen war
(Art. 10 UAbs. 1); zum selben Stichtag wurde die Vorgängerrichtlinie 90/313/EWG aufgehoben
(Art. 11 UAbs. 1). Sie begründet unionsrechtlich einen Mindeststandard für das nationale Recht
(ErwG 24: weitergehender nationaler Zugang bleibt unberührt). Die Funktionen dieses Pakets geben
den verbindlichen Rahmen für das nationale Umsetzungsrecht wieder und bilden den Umsetzungsstand
über `umgesetzt : Option Bool` ab. Nach Ablauf der Umsetzungsfrist am 14. Februar 2005 bleibt
nach ständiger EuGH-Rechtsprechung (u. a. Rs. 148/78, Ratti; Rs. 8/81, Becker) gegenüber
staatlichen Stellen eine vertikale Direktwirkung hinreichend genauer und unbedingter
Richtlinienbestimmungen möglich; `umgesetzt = some false` liefert ab dem 14. Februar 2005 daher
`offen` und nicht `nein`.

Modelliert:
* Art. 2 Nr. 1 Buchst. a bis f: Begriff der „Umweltinformationen“ (materielle Form und sechs
  Sachkategorien, einschließlich des bedingten Umweltbezugs in Buchst. f).
* Art. 2 Nr. 2 Buchst. a bis c und UAbs. 2: weiter Behördenbegriff (klassische Stellen der
  öffentlichen Verwaltung, beliehene bzw. kraft innerstaatlichen Rechts mit
  Verwaltungsaufgaben betraute Private sowie unter deren Kontrolle stehende Private mit
  umweltbezogenen öffentlichen Zuständigkeiten, Aufgaben oder Dienstleistungen über
  `erfuelltBuchstCKriterien`) nebst fakultativer mitgliedstaatlicher Ausnahmen für
  gerichtliche/gesetzgebende Tätigkeit (UAbs. 2 Satz 1) und verfassungsrechtlicher Sonderregelung
  zum Annahmezeitpunkt ausschließlich für gerichtliche oder gesetzgebende Organe (Satz 2, mit
  expliziter `VerfassungsausnahmeSatz2Lesart` zur institutionellen vs. funktionalen Reichweite).
* Art. 2 Nr. 3 und 4: bei einer Behörde vorhandene sowie für sie bereitgehaltene Informationen.
* Art. 2 Nr. 5: Begriff „Antragsteller“ (im Zugangsanspruch in `FristenUndZugang` verwendet).
* Art. 10 UAbs. 1, Art. 11 UAbs. 1 und Art. 12: Inkrafttreten (14. Februar 2003), Umsetzungsfrist
  (14. Februar 2005) und Aufhebung der RL 90/313/EWG zum selben Datum.

Zitiert (Kontext):
* Art. 1 Buchst. a und b: Ziele der Richtlinie (Zugangsrecht auf Antrag sowie aktive Verbreitung).
* Art. 2 Nr. 6: Begriff „Öffentlichkeit“.
* Art. 13 und ErwG 24: Adressatenkreis (alle Mitgliedstaaten) und Mindeststandard-Charakter.

Nicht modelliert:
* Weitergehende nationale Zugangsrechte oberhalb des unionsrechtlichen Mindeststandards (ErwG 24)
  sowie das Verhältnis zur Vorgängerrichtlinie 90/313/EWG vor dem 14. Februar 2005.
* Einzelheiten der EuGH-Rechtsprechung zur Auslegung der Kontroll- und Sonderbefugniskriterien in
  Art. 2 Nr. 2 Buchst. b und c (z. B. Rs. C-279/12, Fish Legal), insbesondere die funktionale
  Beschränkung bei Stellen nach Buchst. c gemäß EuGH, Rs. C-279/12 (*Fish Legal*, Tenor 3), wonach
  diese nur hinsichtlich derjenigen Umweltinformationen als Behörde gelten, die im Zusammenhang mit
  den von ihnen erbrachten öffentlichen Dienstleistungen oder wahrgenommenen öffentlichen Aufgaben
  stehen, sowie die zeitliche und funktionale Abgrenzung von Art. 2 Nr. 2 UAbs. 2 (z. B.
  Rs. C-204/09, Flachglas Torgau); hierzu nimmt das Modell explizite Parameter auf oder gibt `offen`
  zurück.
* Einzelvoraussetzungen der unmittelbaren vertikalen Richtlinienwirkung gegen staatliche Stellen
  oder Einrichtungen nach Ablauf der Umsetzungsfrist sowie Staatshaftungsansprüche bei
  unterbliebener oder fehlerhafter Umsetzung.
* Aktive Verbreitung von Umweltinformationen (Art. 7), Qualität von Umweltinformationen (Art. 8)
  und Überprüfungsverfahren/Berichtspflichten (Art. 9).
-/

namespace EuLawLean.Umweltinfo

open EuLawLean

/-- Datum als Ganzzahl im Format `YYYYMMDD` (z. B. `20050214` für den 14. Februar 2005). -/
abbrev DatumZahl := Nat

/-- Stichtag für die Umsetzung der RL 2003/4/EG (Art. 10 UAbs. 1) und die Aufhebung der
    RL 90/313/EWG (Art. 11 UAbs. 1): 14. Februar 2005. -/
def umsetzungsfristDatum : DatumZahl := 20050214

/-- Tag des Inkrafttretens gemäß Art. 12 (Veröffentlichung im ABl. L 41 vom 14. 2. 2003). -/
def inkrafttretenDatum : DatumZahl := 20030214

/-- Richtlinie 2003/4/EG über den Zugang der Öffentlichkeit zu Umweltinformationen. -/
def umweltinfoRL : Rechtsakt where
  celex := "32003L0004"
  kurz := "Umweltinfo-RL"
  titel := "Richtlinie 2003/4/EG des Europäischen Parlaments und des Rates vom 28. Januar 2003 \
    über den Zugang der Öffentlichkeit zu Umweltinformationen und zur Aufhebung der Richtlinie \
    90/313/EWG des Rates"
  fassung := "Amtsblatt Nr. L 041 vom 14. 2. 2003, S. 26–32"

def art1_a : Zitat := zitat "32003L0004" "Art. 1 Buchst. a"
  "a) die Gewährleistung des Rechts auf Zugang zu Umweltinformationen, die bei Behörden vorhanden \
  sind oder für sie bereitgehalten werden, und die Festlegung der grundlegenden Voraussetzungen \
  und praktischer Vorkehrungen für die Ausübung dieses Rechts sowie"

def art1_b : Zitat := zitat "32003L0004" "Art. 1 Buchst. b"
  "b) die Sicherstellung, dass Umweltinformationen selbstverständlich zunehmend öffentlich \
  zugänglich gemacht und verbreitet werden, um eine möglichst umfassende und systematische \
  Verfügbarkeit und Verbreitung von Umweltinformationen in der Öffentlichkeit zu erreichen."

def art2_1_eingang : Zitat := zitat "32003L0004" "Art. 2 Nr. 1"
  "1. \"Umweltinformationen\" sämtliche Informationen in schriftlicher, visueller, akustischer, \
  elektronischer oder sonstiger materieller Form über"

def art2_1_a : Zitat := zitat "32003L0004" "Art. 2 Nr. 1 Buchst. a"
  "a) den Zustand von Umweltbestandteilen wie Luft und Atmosphäre, Wasser, Boden, Land, \
  Landschaft und natürliche Lebensräume einschließlich Feuchtgebiete, Küsten- und Meeresgebiete, \
  die Artenvielfalt und ihre Bestandteile, einschließlich genetisch veränderter Organismen, sowie \
  die Wechselwirkungen zwischen diesen Bestandteilen,"

def art2_1_b : Zitat := zitat "32003L0004" "Art. 2 Nr. 1 Buchst. b"
  "b) Faktoren wie Stoffe, Energie, Lärm und Strahlung oder Abfall einschließlich radioaktiven \
  Abfalls, Emissionen, Ableitungen oder sonstiges Freisetzen von Stoffen in die Umwelt, die sich \
  auf die unter Buchstabe a) genannten Umweltbestandteile auswirken oder wahrscheinlich auswirken,"

def art2_1_c : Zitat := zitat "32003L0004" "Art. 2 Nr. 1 Buchst. c"
  "c) Maßnahmen (einschließlich Verwaltungsmaßnahmen), wie z. B. Politiken, Gesetze, Pläne und \
  Programme, Umweltvereinbarungen und Tätigkeiten, die sich auf die unter den Buchstaben a) und \
  b) genannten Umweltbestandteile und -faktoren auswirken oder wahrscheinlich auswirken, sowie \
  Maßnahmen oder Tätigkeiten zum Schutz dieser Elemente,"

def art2_1_d : Zitat := zitat "32003L0004" "Art. 2 Nr. 1 Buchst. d"
  "d) Berichte über die Umsetzung des Umweltrechts,"

def art2_1_e : Zitat := zitat "32003L0004" "Art. 2 Nr. 1 Buchst. e"
  "e) Kosten/Nutzen-Analysen und sonstige wirtschaftliche Analysen und Annahmen, die im Rahmen der \
  unter Buchstabe c) genannten Maßnahmen und Tätigkeiten verwendet werden, und"

def art2_1_f : Zitat := zitat "32003L0004" "Art. 2 Nr. 1 Buchst. f"
  "f) den Zustand der menschlichen Gesundheit und Sicherheit gegebenenfalls einschließlich der \
  Kontamination der Lebensmittelkette, Bedingungen für menschliches Leben sowie Kulturstätten und \
  Bauwerke in dem Maße, in dem sie vom Zustand der unter Buchstabe a) genannten \
  Umweltbestandteile oder - durch diese Bestandteile - von den unter den Buchstaben b) und c) \
  aufgeführten Faktoren, Maßnahmen oder Tätigkeiten betroffen sind oder sein können;"

def art2_2_a : Zitat := zitat "32003L0004" "Art. 2 Nr. 2 Buchst. a"
  "a) die Regierung oder eine andere Stelle der öffentlichen Verwaltung, einschließlich \
  öffentlicher beratender Gremien, auf nationaler, regionaler oder lokaler Ebene,"

def art2_2_b : Zitat := zitat "32003L0004" "Art. 2 Nr. 2 Buchst. b"
  "b) natürliche oder juristische Personen, die aufgrund innerstaatlichen Rechts Aufgaben der \
  öffentlichen Verwaltung, einschließlich bestimmter Pflichten, Tätigkeiten oder Dienstleistungen \
  im Zusammenhang mit der Umwelt, wahrnehmen, und"

def art2_2_c : Zitat := zitat "32003L0004" "Art. 2 Nr. 2 Buchst. c"
  "c) natürliche oder juristische Personen, die unter der Kontrolle einer unter Buchstabe a) \
  genannten Stelle oder einer unter Buchstabe b) genannten Person im Zusammenhang mit der Umwelt \
  öffentliche Zuständigkeiten haben, öffentliche Aufgaben wahrnehmen oder öffentliche \
  Dienstleistungen erbringen."

def art2_2_uabs2 : Zitat := zitat "32003L0004" "Art. 2 Nr. 2 UAbs. 2"
  "Die Mitgliedstaaten können vorsehen, dass diese Begriffsbestimmung keine Gremien oder \
  Einrichtungen umfasst, soweit sie in gerichtlicher oder gesetzgebender Eigenschaft handeln. \
  Wenn ihre verfassungsmäßigen Bestimmungen zum Zeitpunkt der Annahme dieser Richtlinie kein \
  Überprüfungsverfahren im Sinne von Artikel 6 vorsehen, können die Mitgliedstaaten diese Gremien \
  oder Einrichtungen von dieser Begriffsbestimmung ausnehmen;"

def art2_3 : Zitat := zitat "32003L0004" "Art. 2 Nr. 3"
  "3. \"bei einer Behörde vorhandene Informationen\" Umweltinformationen, die sich in ihrem \
  Besitz befinden und die von dieser Behörde erstellt worden oder bei ihr eingegangen sind;"

def art2_4 : Zitat := zitat "32003L0004" "Art. 2 Nr. 4"
  "4. \"für eine Behörde bereitgehaltene Informationen\" Umweltinformationen, die materiell von \
  einer natürlichenoder juristischenPerson für eine Behörde bereitgehalten werden;"

def art2_5 : Zitat := zitat "32003L0004" "Art. 2 Nr. 5"
  "5. \"Antragsteller\" eine natürliche oder juristische Person, die Zugang zu \
  Umweltinformationen beantragt;"

def art2_6 : Zitat := zitat "32003L0004" "Art. 2 Nr. 6"
  "6. \"Öffentlichkeit\" eine oder mehrere natürliche oder juristische Personen und, in \
  Übereinstimmung mit den innerstaatlichen Rechtsvorschriften oder der innerstaatlichen Praxis, \
  deren Vereinigungen, Organisationen oder Gruppen."

def art10_umsetzung : Zitat := zitat "32003L0004" "Art. 10 UAbs. 1"
  "Die Mitgliedstaaten setzen die Rechts- und Verwaltungsvorschriften in Kraft, die erforderlich \
  sind, um dieser Richtlinie bis zum 14. Februar 2005 nachzukommen."

def art11_aufhebung : Zitat := zitat "32003L0004" "Art. 11 UAbs. 1"
  "Die Richtlinie 90/313/EWG wird zum 14. Februar 2005 aufgehoben."

def art12_inkrafttreten : Zitat := zitat "32003L0004" "Art. 12"
  "Diese Richtlinie tritt am Tag ihrer Veröffentlichung im Amtsblatt der Europäischen Union in \
  Kraft."

def art13_adressaten : Zitat := zitat "32003L0004" "Art. 13"
  "Diese Richtlinie ist an alle Mitgliedstaaten gerichtet."

def erwg24_mindeststandard : Zitat := zitat "32003L0004" "ErwG 24"
  "Die Bestimmungen dieser Richtlinie berühren nicht das Recht der Mitgliedstaaten, Vorschriften \
  beizubehalten oder einzuführen, die der Öffentlichkeit einen breiteren Zugang zu Informationen \
  gestatten, als in dieser Richtlinie vorgesehen"

/-- Verknüpfung mehrerer `Ergebnis`-Prüfungen durch logisches UND:
    Sobald eine Voraussetzung `nein` ist, lautet das Gesamtergebnis `nein`; nur wenn alle
    Voraussetzungen `ja` sind, lautet es `ja`; ansonsten `offen`. -/
def ergebnisUnd (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Art. 10 UAbs. 1: Ist die Umsetzungsfrist (14. Februar 2005) abgelaufen bzw. erreicht? -/
def umsetzungsfristErreicht (datum : DatumZahl) : Bool :=
  datum ≥ umsetzungsfristDatum

/-- Art. 11 UAbs. 1: Ist die Vorgängerrichtlinie 90/313/EWG am betrachteten Datum aufgehoben? -/
def rl90_313Aufgehoben (datum : DatumZahl) : Bool :=
  datum ≥ umsetzungsfristDatum

/-- Art. 10 UAbs. 1 und Art. 12: Greift der durch die RL 2003/4/EG vorgegebene Rechtsrahmen am
    betrachteten Datum bei gegebenem Umsetzungsstand?
    * `datum < 20030214`: Vor Inkrafttreten der Richtlinie am 14. Februar 2003 (Art. 12) → `nein`.
    * `umgesetzt = some true` (ab dem 14. Februar 2003): Nationales Umsetzungsrecht ist in Kraft
      (auch bei vorzeitiger Umsetzung vor dem 14. Februar 2005) → `ja`.
    * `umgesetzt = some false` und `datum < 20050214`: Weder umgesetzt noch Frist abgelaufen →
      `nein` (etwaiges Recht nach RL 90/313/EWG oder eigenständiges nationales Recht nicht
      modelliert).
    * `umgesetzt = some false` und `datum ≥ 20050214`: Nach Ablauf der Umsetzungsfrist ist nach
      ständiger EuGH-Rechtsprechung (u. a. Rs. 148/78, Ratti; Rs. 8/81, Becker) gegenüber
      staatlichen Stellen eine vertikale Direktwirkung hinreichend genauer und unbedingter
      Richtlinienbestimmungen möglich → `offen`.
    * `umgesetzt = none` (ab dem 14. Februar 2003): Umsetzungsstand nicht bekannt → `offen`. -/
def richtlinienRahmenAnwendbar (datum : DatumZahl) (umgesetzt : Option Bool) : Ergebnis :=
  if datum < inkrafttretenDatum then .nein
  else match umgesetzt with
    | some true => .ja
    | none => .offen
    | some false =>
      if datum < umsetzungsfristDatum then .nein
      else .offen

/-- Form, in der eine Information vorliegt (Art. 2 Nr. 1). -/
inductive Informationsform where
  | schriftlich
  | visuell
  | akustisch
  | elektronisch
  | sonstigeMaterielleForm
  | nichtMateriell
deriving DecidableEq, Repr

/-- Sachliche Kategorien von Umweltinformationen nach Art. 2 Nr. 1 Buchst. a bis f. -/
inductive UmweltinfoKategorie where
  /-- Buchst. a: Zustand von Umweltbestandteilen und deren Wechselwirkungen. -/
  | umweltbestandteile
  /-- Buchst. b: Faktoren (Stoffe, Energie, Lärm, Strahlung, Abfall, Emissionen usw.) mit
      (wahrscheinlicher) Auswirkung auf Umweltbestandteile nach Buchst. a. -/
  | faktoren
  /-- Buchst. c: Maßnahmen und Tätigkeiten mit (wahrscheinlicher) Auswirkung auf a/b oder zum
      Schutz dieser Elemente. -/
  | massnahmenUndTaetigkeiten
  /-- Buchst. d: Berichte über die Umsetzung des Umweltrechts. -/
  | umsetzungsberichte
  /-- Buchst. e: Kosten/Nutzen-Analysen und sonstige wirtschaftliche Analysen/Annahmen im Rahmen
      von Maßnahmen/Tätigkeiten nach Buchst. c. -/
  | wirtschaftlicheAnalysen
  /-- Buchst. f: Zustand menschlicher Gesundheit und Sicherheit, Lebensbedingungen, Kulturstätten
      und Bauwerke (nur soweit von a oder über a von b/c betroffen oder möglicherweise betroffen). -/
  | gesundheitLebensbedingungenKultur
  /-- Information außerhalb der Buchst. a bis f. -/
  | sonstigeInformation
deriving DecidableEq, Repr

/-- Art. 2 Nr. 1: Handelt es sich um eine „Umweltinformation“ im Sinne der Richtlinie?
    * Voraussetzung aller Kategorien ist eine materielle Form (schriftlich, visuell, akustisch,
      elektronisch oder sonstige materielle Form).
    * Bei Buchst. f (`gesundheitLebensbedingungenKultur`) hängt die Einordnung ausdrücklich davon
      ab, ob und inwieweit ein Bezug zum Zustand der Umweltbestandteile nach Buchst. a (oder über
      diese zu b/c) besteht (`umweltbezugNachBuchstF`: `none` → `offen`).
    * Bei Buchst. a bis e wird `umweltbezugNachBuchstF` ignoriert; bei Buchst. b, c und e ist der
      tatbestandliche Bezug zu a bzw. c bereits Teil der Kategoriezuordnung. -/
def istUmweltinformation (kategorie : UmweltinfoKategorie) (form : Informationsform)
    (umweltbezugNachBuchstF : Option Bool) : Ergebnis :=
  match form with
  | .nichtMateriell => .nein
  | _ =>
    match kategorie with
    | .sonstigeInformation => .nein
    | .gesundheitLebensbedingungenKultur =>
      match umweltbezugNachBuchstF with
      | some true => .ja
      | some false => .nein
      | none => .offen
    | _ => .ja

/-- Art. 2 Nr. 2 Buchst. c: Erfüllt eine natürliche oder juristische Person die kumulativen
    Voraussetzungen einer kontrollierten privaten Stelle (Kontrolle durch Stelle nach Buchst. a
    oder b UND umweltbezogene öffentliche Zuständigkeit, Aufgabe oder Dienstleistung)?
    Offene Tatsachen- oder Auslegungsfragen (z. B. fehlende echte Autonomie nach EuGH, Rs. C-279/12,
    Fish Legal) führen bei `none` zu `offen`. -/
def erfuelltBuchstCKriterien (unterKontrolleVonAOderB umweltbezogeneOeffentlicheAufgabe :
    Option Bool) : Ergebnis :=
  match unterKontrolleVonAOderB, umweltbezogeneOeffentlicheAufgabe with
  | some false, _ => .nein
  | _, some false => .nein
  | some true, some true => .ja
  | _, _ => .offen

/-- Einordnung einer Stelle im Rahmen des Behördenbegriffs nach Art. 2 Nr. 2 Buchst. a bis c. -/
inductive Stellenart where
  /-- Buchst. a: Regierung oder andere Stelle der öffentlichen Verwaltung (einschl. öffentlicher
      beratender Gremien) auf nationaler, regionaler oder lokaler Ebene. -/
  | verwaltungOderRegierung
  /-- Buchst. b: Natürliche oder juristische Person, die aufgrund innerstaatlichen Rechts Aufgaben
      der öffentlichen Verwaltung im Zusammenhang mit der Umwelt wahrnimmt. -/
  | privateMitVerwaltungsaufgaben
  /-- Buchst. c: Natürliche oder juristische Person mit kumulativer Prüfung über
      `erfuelltBuchstCKriterien` (Kontrolle durch Stelle nach a oder b UND umweltbezogene
      öffentliche Zuständigkeit, Aufgabe oder Dienstleistung). -/
  | kontrolliertePrivateStelle (unterKontrolleVonAOderB : Option Bool)
      (umweltbezogeneOeffentlicheAufgabe : Option Bool)
  /-- Private oder sonstige Stelle ohne Einordnung unter Buchst. a, b oder c. -/
  | sonstigePrivatperson
deriving DecidableEq, Repr

/-- Lesart zur Reichweite der verfassungsrechtlichen Ausnahmebefugnis nach Art. 2 Nr. 2 UAbs. 2
    Satz 2 („können die Mitgliedstaaten diese Gremien oder Einrichtungen von dieser
    Begriffsbestimmung ausnehmen“):
    * `institutionellVollstaendig`: Die Ausnahme nach Satz 2 kann ein gerichtliches oder
      gesetzgebendes Organ institutionell insgesamt erfassen, also auch außerhalb konkreten
      gerichtlichen oder gesetzgebenden Handelns.
    * `nurFunktional`: Auch Satz 2 greift nur funktional, also nur soweit das gerichtliche oder
      gesetzgebende Organ im konkreten Fall in gerichtlicher oder gesetzgebender Eigenschaft
      handelt. -/
inductive VerfassungsausnahmeSatz2Lesart where
  | institutionellVollstaendig
  | nurFunktional
deriving DecidableEq, Repr

/-- Kontext für die Prüfung des Behördenbegriffs nach Art. 2 Nr. 2 einschl. der
    mitgliedstaatlichen Ausnahmeoptionen in UAbs. 2 Satz 1 und Satz 2. -/
structure BehoerdenKontext where
  /-- Grundlegende Einordnung nach Art. 2 Nr. 2 Buchst. a bis c. -/
  stelle : Stellenart
  /-- Handelt es sich bei der Stelle um ein Gremium oder eine Einrichtung mit gerichtlicher oder
      gesetzgebender Funktion (Bezugspunkt von Art. 2 Nr. 2 UAbs. 2 Satz 2 „diese Gremien oder
      Einrichtungen“)? Für gewöhnliche Verwaltungsstellen, nicht-gesetzgebende Ministerien oder
      Beliehene ist dies `false`, sodass Satz 2 nicht greift. -/
  istGerichtlichesOderGesetzgebendesOrgan : Bool
  /-- Handelt die Stelle im konkreten Fall in gerichtlicher oder gesetzgebender Eigenschaft
      (Art. 2 Nr. 2 UAbs. 2 Satz 1)? -/
  handeltGerichtlichOderGesetzgebend : Bool
  /-- Hat der Mitgliedstaat von der Option in Art. 2 Nr. 2 UAbs. 2 Satz 1 Gebrauch gemacht,
      Stellen insoweit auszunehmen, als sie gerichtlich oder gesetzgebend handeln? -/
  msSchliesstGerichtlichGesetzgebendAus : Option Bool
  /-- Greift die verfassungsrechtliche Ausnahmemöglichkeit nach Art. 2 Nr. 2 UAbs. 2 Satz 2
      (am 28. Januar 2003 kein Überprüfungsverfahren i. S. v. Art. 6 verfassungsrechtlich
      vorgesehen UND vom Mitgliedstaat entsprechend ausgenommen)? Wird ausschließlich geprüft,
      wenn `istGerichtlichesOderGesetzgebendesOrgan = true` (und nach `VerfassungsausnahmeSatz2Lesart`
      anwendbar) ist. -/
  verfassungsausnahmeNachSatz2 : Option Bool
deriving DecidableEq, Repr

/-- Art. 2 Nr. 2 Buchst. a bis c und UAbs. 2: Ist die Stelle eine „Behörde“ im Sinne der
    Richtlinie?
    * `sonstigePrivatperson`: nie Behörde (`nein`).
    * `kontrolliertePrivateStelle`: prüft zunächst die kumulativen Kriterien aus Buchst. c über
      `erfuelltBuchstCKriterien`.
    * Bei Handeln in gerichtlicher oder gesetzgebender Eigenschaft greift die fakultative
      mitgliedstaatliche Ausnahme nach UAbs. 2 Satz 1 (`some true` → `nein`, `none` → `offen`).
    * Die verfassungsrechtliche Ausnahme nach UAbs. 2 Satz 2 („diese Gremien oder Einrichtungen“)
      wird ausschließlich für gerichtliche oder gesetzgebende Organe
      (`istGerichtlichesOderGesetzgebendesOrgan = true`) und nach Maßgabe der gewählten
      `VerfassungsausnahmeSatz2Lesart` (institutionell vollständig vs. nur funktional) geprüft;
      für nicht-gesetzgebende Ministerien, gewöhnliche Verwaltungsstellen oder Beliehene nach
      Buchst. b/c bleibt Satz 2 wirkungslos. -/
def istBehoerde (k : BehoerdenKontext) (satz2Lesart : VerfassungsausnahmeSatz2Lesart) : Ergebnis :=
  let basisStelle : Ergebnis :=
    match k.stelle with
    | .sonstigePrivatperson => .nein
    | .verwaltungOderRegierung => .ja
    | .privateMitVerwaltungsaufgaben => .ja
    | .kontrolliertePrivateStelle kontrolle aufgabe =>
      erfuelltBuchstCKriterien kontrolle aufgabe
  let nachSatz1 : Ergebnis :=
    if k.handeltGerichtlichOderGesetzgebend then
      match k.msSchliesstGerichtlichGesetzgebendAus with
      | some true => .nein
      | some false => .ja
      | none => .offen
    else .ja
  let satz2Anwendbar : Bool :=
    k.istGerichtlichesOderGesetzgebendesOrgan &&
    match satz2Lesart with
    | .institutionellVollstaendig => true
    | .nurFunktional => k.handeltGerichtlichOderGesetzgebend
  let nachSatz2 : Ergebnis :=
    if satz2Anwendbar then
      match k.verfassungsausnahmeNachSatz2 with
      | some true => .nein
      | some false => .ja
      | none => .offen
    else .ja
  ergebnisUnd basisStelle (ergebnisUnd nachSatz1 nachSatz2)

/-- Art. 2 Nr. 3 und 4: Verfügbarkeit der Umweltinformationen für die Behörde. -/
inductive Verfuegungsart where
  /-- Art. 2 Nr. 3: im Besitz der Behörde (von ihr erstellt oder bei ihr eingegangen). -/
  | beiBehoerdeVorhanden
  /-- Art. 2 Nr. 4: materiell von einer natürlichen oder juristischen Person für die Behörde
      bereitgehalten. -/
  | fuerBehoerdeBereitgehalten
  /-- Weder bei der Behörde vorhanden noch für sie bereitgehalten. -/
  | nichtVerfuegbar
deriving DecidableEq, Repr

/-- Art. 2 Nr. 3 und 4: Fällt die Information nach ihrem Besitz- oder Bereithaltungsstatus in den
    Zugangsbereich der Behörde? -/
def informationVerfuegbar : Verfuegungsart → Bool
  | .beiBehoerdeVorhanden => true
  | .fuerBehoerdeBereitgehalten => true
  | .nichtVerfuegbar => false

-- Schwellen- und Grenzsätze zu Inkrafttreten, Umsetzungsfrist und Richtliniencharakter --

/-- Art. 12: Vor dem Inkrafttreten der RL 2003/4/EG am 14. Februar 2003 ist der
    Richtlinienrahmen unabhängig vom Umsetzungsstatus nicht anwendbar. -/
theorem vor_inkrafttreten_nie_anwendbar (datum : DatumZahl) (h : datum < inkrafttretenDatum)
    (umgesetzt : Option Bool) :
    richtlinienRahmenAnwendbar datum umgesetzt = .nein := by
  simp [richtlinienRahmenAnwendbar, h]

theorem umsetzungsfrist_und_aufhebung_grenzen :
    umsetzungsfristErreicht 20050213 = false ∧
    umsetzungsfristErreicht 20050214 = true ∧
    umsetzungsfristErreicht 20050215 = true ∧
    rl90_313Aufgehoben 20050213 = false ∧
    rl90_313Aufgehoben 20050214 = true ∧
    rl90_313Aufgehoben 20050215 = true := by
  decide

/-- Zweiseitige Grenzen am Tag des Inkrafttretens (14. Februar 2003, Art. 12) und am Ablauf der
    Umsetzungsfrist (14. Februar 2005, Art. 10 UAbs. 1) unter Berücksichtigung der vertikalen
    Direktwirkung nach Fristablauf (EuGH, Rs. 148/78, Ratti; Rs. 8/81, Becker). -/
theorem richtlinienrahmen_grenzen :
    -- Inkrafttretensgrenze (Art. 12): 13. 2. 2003 vs. 14. 2. 2003
    richtlinienRahmenAnwendbar 20030213 (some true) = .nein ∧
    richtlinienRahmenAnwendbar 20030213 (some false) = .nein ∧
    richtlinienRahmenAnwendbar 20030213 none = .nein ∧
    richtlinienRahmenAnwendbar 20030214 (some true) = .ja ∧
    richtlinienRahmenAnwendbar 20030214 (some false) = .nein ∧
    richtlinienRahmenAnwendbar 20030214 none = .offen ∧
    -- Umsetzungsfristgrenze (Art. 10 UAbs. 1): 13. 2. 2005 vs. 14. 2. 2005 vs. 15. 2. 2005
    richtlinienRahmenAnwendbar 20050213 (some true) = .ja ∧
    richtlinienRahmenAnwendbar 20050213 (some false) = .nein ∧
    richtlinienRahmenAnwendbar 20050214 (some false) = .offen ∧
    richtlinienRahmenAnwendbar 20050215 (some false) = .offen ∧
    richtlinienRahmenAnwendbar 20050215 (some true) = .ja ∧
    richtlinienRahmenAnwendbar 20050214 none = .offen := by
  decide

-- Substantielle Sätze zu Umweltinformationen und Behördenbegriff --

/-- Jede materielle Form einer Kategorie nach Art. 2 Nr. 1 Buchst. a bis e ist stets eine
    Umweltinformation. -/
theorem umweltinfo_buchst_a_bis_e_materiell (k : UmweltinfoKategorie) (f : Informationsform)
    (hk : k ≠ .sonstigeInformation ∧ k ≠ .gesundheitLebensbedingungenKultur)
    (hf : f ≠ .nichtMateriell) (b : Option Bool) :
    istUmweltinformation k f b = .ja := by
  cases f with
  | nichtMateriell => exact absurd rfl hf
  | _ =>
    cases k with
    | sonstigeInformation => exact absurd rfl hk.1
    | gesundheitLebensbedingungenKultur => exact absurd rfl hk.2
    | _ => rfl

/-- Nicht-materielle Informationen sind nie Umweltinformationen i. S. v. Art. 2 Nr. 1. -/
theorem nicht_materiell_keine_umweltinfo (k : UmweltinfoKategorie) (b : Option Bool) :
    istUmweltinformation k .nichtMateriell b = .nein := by
  rfl

/-- Eine sonstige Privatperson ohne Einordnung unter Art. 2 Nr. 2 Buchst. a bis c ist unabhängig
    von den Ausnahmen in UAbs. 2 und der gewählten Lesart niemals eine Behörde. -/
theorem sonstige_privatperson_nie_behoerde (organ g : Bool) (m v : Option Bool)
    (l : VerfassungsausnahmeSatz2Lesart) :
    istBehoerde ⟨.sonstigePrivatperson, organ, g, m, v⟩ l = .nein := by
  rfl

/-- Art. 2 Nr. 2 UAbs. 2 Satz 2 gilt nur für gerichtliche oder gesetzgebende Organe: Stellen nach
    Buchst. a, b oder (mit erfüllten Kriterien) c, die weder ein solches Organ sind noch gerichtlich
    oder gesetzgebend handeln, sind unabhängig von `verfassungsausnahmeNachSatz2` stets Behörden. -/
theorem nicht_judikative_stelle_unberuehrt_von_satz2 (s : Stellenart)
    (hs : s = .verwaltungOderRegierung ∨ s = .privateMitVerwaltungsaufgaben ∨
      s = .kontrolliertePrivateStelle (some true) (some true))
    (m v : Option Bool) (l : VerfassungsausnahmeSatz2Lesart) :
    istBehoerde ⟨s, false, false, m, v⟩ l = .ja := by
  rcases hs with rfl | rfl | rfl <;> rfl

/-- Private Personen nach Art. 2 Nr. 2 Buchst. b und c fallen wie klassische Verwaltungsstellen
    (Buchst. a) unter den Behördenbegriff; bei Buchst. c entscheiden die kumulativen Kriterien
    aus `erfuelltBuchstCKriterien`. -/
theorem private_stellen_buchst_b_und_c_behoerde :
    istBehoerde ⟨.verwaltungOderRegierung, false, false, some true, some true⟩
      .institutionellVollstaendig = .ja ∧
    istBehoerde ⟨.privateMitVerwaltungsaufgaben, false, false, some true, none⟩
      .institutionellVollstaendig = .ja ∧
    istBehoerde ⟨.kontrolliertePrivateStelle (some true) (some true), false, false, some true,
      some true⟩ .institutionellVollstaendig = .ja ∧
    istBehoerde ⟨.kontrolliertePrivateStelle (some true) (some false), false, false, some false,
      some false⟩ .institutionellVollstaendig = .nein ∧
    istBehoerde ⟨.kontrolliertePrivateStelle (some true) none, false, false, some false,
      some false⟩ .institutionellVollstaendig = .offen := by
  decide

/-- Abgrenzung der Ausnahmen in Art. 2 Nr. 2 UAbs. 2 Satz 1 (funktionales gerichtliches oder
    gesetzgebendes Handeln) und Satz 2 (verfassungsrechtliche Ausnahme ausschließlich für
    gerichtliche oder gesetzgebende Organe, unter beiden Lesarten `institutionellVollstaendig`
    und `nurFunktional`). -/
theorem judikative_legislative_option_grenzen :
    -- Satz 1: gerichtliches/gesetzgebendes Handeln (auch z. B. Ministerium im Gesetzgebungsverfahren)
    istBehoerde ⟨.verwaltungOderRegierung, false, true, some true, some false⟩
      .institutionellVollstaendig = .nein ∧
    istBehoerde ⟨.verwaltungOderRegierung, false, true, some false, some false⟩
      .institutionellVollstaendig = .ja ∧
    istBehoerde ⟨.verwaltungOderRegierung, false, true, none, some false⟩
      .institutionellVollstaendig = .offen ∧
    -- Satz 2 gilt NICHT für nicht-gerichtliche/nicht-gesetzgebende Stellen (Ministerien, Beliehene)
    istBehoerde ⟨.verwaltungOderRegierung, false, false, some true, some true⟩
      .institutionellVollstaendig = .ja ∧
    istBehoerde ⟨.privateMitVerwaltungsaufgaben, false, false, some true, none⟩
      .institutionellVollstaendig = .ja ∧
    -- Satz 2 bei gerichtlichem/gesetzgebendem Organ außerhalb judikativer/legislativer Tätigkeit:
    -- institutionelle Lesart vs. funktionale Lesart
    istBehoerde ⟨.verwaltungOderRegierung, true, false, some true, some true⟩
      .institutionellVollstaendig = .nein ∧
    istBehoerde ⟨.verwaltungOderRegierung, true, false, some true, none⟩
      .institutionellVollstaendig = .offen ∧
    istBehoerde ⟨.verwaltungOderRegierung, true, false, some true, some false⟩
      .institutionellVollstaendig = .ja ∧
    istBehoerde ⟨.verwaltungOderRegierung, true, false, some true, some true⟩
      .nurFunktional = .ja ∧
    istBehoerde ⟨.verwaltungOderRegierung, true, false, some true, none⟩
      .nurFunktional = .ja ∧
    -- Satz 2 bei gerichtlichem/gesetzgebendem Organ im judikativen/legislativen Handeln (wenn Satz 1
    -- nicht ausgeübt): unter beiden Lesarten wirksam
    istBehoerde ⟨.verwaltungOderRegierung, true, true, some false, some true⟩
      .nurFunktional = .nein ∧
    istBehoerde ⟨.verwaltungOderRegierung, true, true, some false, none⟩
      .nurFunktional = .offen := by
  decide

-- Definitionssätze zu Buchst. f, Buchst. c-Kriterien und Verfügungsarten --

theorem umweltinfo_buchst_f_und_kriterien_definition :
    istUmweltinformation .gesundheitLebensbedingungenKultur .schriftlich (some true) = .ja ∧
    istUmweltinformation .gesundheitLebensbedingungenKultur .elektronisch (some false) = .nein ∧
    istUmweltinformation .gesundheitLebensbedingungenKultur .visuell none = .offen ∧
    istUmweltinformation .sonstigeInformation .schriftlich (some true) = .nein ∧
    erfuelltBuchstCKriterien (some true) (some true) = .ja ∧
    erfuelltBuchstCKriterien (some true) (some false) = .nein ∧
    erfuelltBuchstCKriterien (some false) (some true) = .nein ∧
    erfuelltBuchstCKriterien (some true) none = .offen ∧
    erfuelltBuchstCKriterien none (some true) = .offen ∧
    informationVerfuegbar .beiBehoerdeVorhanden = true ∧
    informationVerfuegbar .fuerBehoerdeBereitgehalten = true ∧
    informationVerfuegbar .nichtVerfuegbar = false := by
  decide

end EuLawLean.Umweltinfo
