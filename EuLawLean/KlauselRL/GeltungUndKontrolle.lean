import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Klauselrichtlinie 93/13/EWG: Geltungsbereich, Begriffe, Aushandlung und Kontrollschranken (Art. 1–4, Art. 10 Abs. 1 RL 93/13/EWG)

Fassung: Konsolidierte Fassung vom 28. 5. 2022 (`01993L0013-20220528`, einschließlich der
Änderungen durch die Richtlinie 2011/83/EU und die Omnibus-Richtlinie (EU) 2019/2161) der
Richtlinie 93/13/EWG des Rates vom 5. April 1993 über mißbräuchliche Klauseln in
Verbraucherverträgen (ABl. L 95 vom 21. 4. 1993, S. 29); ergänzend Erstfassung ABl. L 95 vom
21. 4. 1993 (`31993L0013`) ausschließlich für Erwägungsgründe (die konsolidierte Fassung enthält
keine Erwägungsgründe).

Richtliniencharakter (Art. 1 Abs. 1, Art. 10 Abs. 1 und Art. 11):
Die RL 93/13/EWG ist eine an die Mitgliedstaaten gerichtete Mindestharmonisierungsrichtlinie
(Art. 8), deren Umsetzungsvorschriften spätestens am 31. Dezember 1994 zu erlassen waren und für
alle **nach dem 31. Dezember 1994** geschlossenen Verträge gelten (Art. 10 Abs. 1). Die
nachfolgenden Funktionen bilden den unionsrechtlichen Mindeststandard ab; mitgliedstaatliche
Verschärfungen nach Art. 8 und Art. 8a werden ausdrücklich als Parameter geführt.

Modelliert:
* Art. 1 Abs. 1 und 2 i. V. m. ErwG 10 und 13 sowie Art. 10 Abs. 1: persönlicher, sachlicher und
  zeitlicher Anwendungsbereich (Verträge zwischen Gewerbetreibenden und Verbrauchern, die nach dem
  31. Dezember 1994 geschlossen wurden; Ausschluss von Arbeits-, Erb-, Familien- und
  Gesellschaftsrechtsverträgen gemäß ErwG 10; Bereichsausnahme nach Art. 1 Abs. 2 für
  Vertragsklauseln, die auf bindenden Rechtsvorschriften oder Bestimmungen/Grundsätzen
  internationaler Übereinkommen beruhen, mit expliziter Lesarten-Trennung zur Einbeziehung
  dispositiven Rechts nach ErwG 13).
* Art. 2 Buchst. a bis c: Begriffe „mißbräuchliche Klauseln“ (Verweis auf Art. 3), „Verbraucher“
  (natürliche Person zu nicht gewerblichem/beruflichem Zweck — einschließlich expliziter
  Dual-Use-Lesarten zwischen Wortlaut/*Gruber* und EuGH *YYY* C-570/21) und „Gewerbetreibender“
  (natürliche oder juristische Person, ausdrücklich auch im öffentlich-rechtlichen Bereich).
* Art. 3 Abs. 1 und 2: Begriff der „nicht im einzelnen ausgehandelten“ Klausel (Vorformulierung
  ohne Einflussnahmemöglichkeit des Verbrauchers; Einzelaushandlung einzelner Elemente oder einer
  einzelnen Klausel schließt die Anwendung auf den übrigen Vertrag bei Gesamtwertung als
  vorformulierter Standardvertrag nicht aus; Beweislast beim Gewerbetreibenden für die Behauptung
  der Einzelaushandlung einer Standardvertragsklausel; mitgliedstaatliche Ausdehnung auf
  Individualklauseln nach Art. 8 / Art. 8a Abs. 1 Gedankenstrich 1).
* Art. 4 Abs. 1 und 2 i. V. m. ErwG 19: Beurteilungsmaßstab (Art der Güter/Dienstleistungen, alle
  den Vertragsschluss begleitenden Umstände, alle anderen Klauseln desselben oder eines abhängigen
  Vertrags zum Zeitpunkt des Vertragsschlusses) sowie Kontrollausschluss für Hauptgegenstand und
  Preis-Leistungs-Angemessenheit **sofern klar und verständlich abgefasst** (mit Öffnung bei
  Intransparenz sowie mitgliedstaatlicher Erweiterungsmöglichkeit nach Art. 8 / Art. 8a Abs. 1
  Gedankenstrich 1 und EuGH Rs. C-484/08 *Caja de Ahorros*).

Lesarten:
* `LesartDualUse` zu Verträgen mit doppeltem Zweck (Dual-Use — Art. 2 Buchst. b):
  * `LesartDualUse.gruberGeringfuegig`: strenge Linie entsprechend EuGH Rs. C-464/01 (*Gruber*, zum
    EuGVÜ / Brüssel-Ia-Kontext), wonach bei gemischtem Zweck die Verbrauchereigenschaft nur bei ganz
    untergeordnetem/geringfügigem gewerblichem Anteil erhalten bleibt.
  * `LesartDualUse.eughYYYNichtUeberwiegend`: ausdrücklich zu Art. 2 Buchst. b RL 93/13/EWG
    ergangene EuGH-Rechtsprechung Rs. C-570/21 (*YYY*), wonach die natürliche Person auch dann
    Verbraucher ist, wenn der gewerbliche Zweck im Gesamtzusammenhang nicht überwiegt (obwohl die
    RL 93/13/EWG anders als RL 2011/83/EU keinen entsprechenden Erwägungsgrund enthält).
* `LesartBindendeVorschriften` zu Art. 1 Abs. 2 („bindende Rechtsvorschriften“) im Verhältnis zu
  ErwG 13:
  * `LesartBindendeVorschriften.inklDispositivErwG13EuGH` (Standardlesart gemäß ErwG 13 und
    ständiger EuGH-Rspr., z. B. Rs. C-92/11 *RWE Vertrieb*, Rs. C-34/13 *Kušionová*): der Begriff
    „bindende Rechtsvorschriften“ umfasst ausdrücklich auch dispositives Gesetzesrecht, das mangels
    anderweitiger Vereinbarung zwischen den Parteien gilt.
  * `LesartBindendeVorschriften.nurZwingendWortlaut`: enge Wortlautlesart des deutschen Ausdrucks
    „bindend“ im Sinne ausschließlich zwingender (*ius cogens*) Vorschriften, zur Dokumentation der
    Spannung zwischen operativem Wortlaut und ErwG 13.

Nicht modelliert:
* Materielle Missbräuchlichkeitsprüfung nach Treu und Glauben, Transparenzgebot des Art. 5 sowie
  die indikative Klauselliste des Anhangs (siehe `EuLawLean.KlauselRL.MissbraeuchlichkeitUndAnhang`).
* Rechtsfolgen der Unverbindlichkeit, Drittlandsrechtswahl, Verbandsklagen, Mindestharmonisierung
  und Omnibus-Sanktionen (siehe `EuLawLean.KlauselRL.UnverbindlichkeitUndSanktionen`).
* Detailabgrenzung bei Versicherungsverträgen (ErwG 19 Satz 3: Berücksichtigung von
  Risikobegrenzungen bei der Prämienberechnung) sowie einzelstaatliche Besonderheiten des
  Vertragsabschlusses und der Einbeziehungskontrolle.
* Wertende Begriffe („klar und verständlich“, „Gesamtwertung als vorformulierter Standardvertrag“,
  „Einflussnahme auf den Inhalt“, „im Rahmen der gewerblichen Tätigkeit“): diese werden ehrlich als
  `Option Bool` ohne versteckte Vorbelegungen geführt und liefern bei `none` `Ergebnis.offen`.
-/

namespace EuLawLean.KlauselRL

open EuLawLean

/-- Richtlinie 93/13/EWG des Rates über mißbräuchliche Klauseln in Verbraucherverträgen in der
    konsolidierten Fassung vom 28. Mai 2022. -/
def klauselRL : Rechtsakt where
  celex := "01993L0013-20220528"
  kurz := "Klausel-RL (93/13/EWG)"
  titel := "Richtlinie 93/13/EWG des Rates vom 5. April 1993 über mißbräuchliche Klauseln in Verbraucherverträgen"
  fassung := "Konsolidierte Fassung vom 28. 5. 2022 (inkl. RL 2011/83/EU und RL (EU) 2019/2161); Erwägungsgründe aus Erstfassung 31993L0013"

/-- Kalenderdatum als Ganzzahl `JJJJMMTT` (z. B. `19941231` für den 31. Dezember 1994). -/
abbrev DatumZahl := Nat

/-- Stichtag des Art. 10 Abs. 1 UAbs. 2: Die Umsetzungsvorschriften gelten für alle Verträge, die
    **nach dem 31. Dezember 1994** (`> 19941231`, also ab dem 1. Januar 1995) abgeschlossen werden. -/
def stichtagAltvertraege : DatumZahl := 19941231

/-- Hilfsfunktion zur verlustfreien Umwandlung eines `Bool` in `Ergebnis`. -/
def vonBool : Bool → Ergebnis
  | true => .ja
  | false => .nein

/-- Hilfsfunktion zur ehrlichen Umwandlung eines `Option Bool` in `Ergebnis`. -/
def optionBoolZuErgebnis : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## Wörtliche Zitate (`01993L0013-20220528`; Erwägungsgründe aus `31993L0013`) -/

def art1_1 : Zitat := zitat "01993L0013-20220528" "Art. 1 Abs. 1"
  "Zweck dieser Richtlinie ist die Angleichung der Rechts- und Verwaltungsvorschriften der \
  Mitgliedstaaten über mißbräuchliche Klauseln in Verträgen zwischen Gewerbetreibenden und \
  Verbrauchern."

def art1_2 : Zitat := zitat "01993L0013-20220528" "Art. 1 Abs. 2"
  "Vertragsklauseln, die auf bindenden Rechtsvorschriften oder auf Bestimmungen oder Grundsätzen \
  internationaler Übereinkommen beruhen, bei denen die Mitgliedstaaten oder die Gemeinschaft — \
  insbesondere im Verkehrsbereich — Vertragsparteien sind, unterliegen nicht den Bestimmungen \
  dieser Richtlinie."

def art2_a : Zitat := zitat "01993L0013-20220528" "Art. 2 Buchst. a"
  "mißbräuchliche Klauseln : Vertragsklauseln, wie sie in Artikel 3 definiert sind;"

def art2_b : Zitat := zitat "01993L0013-20220528" "Art. 2 Buchst. b"
  "Verbraucher : eine natürliche Person, die bei Verträgen, die unter diese Richtlinie fallen, zu \
  einem Zweck handelt, der nicht ihrer gewerblichen oder beruflichen Tätigkeit zugerechnet werden \
  kann;"

def art2_c : Zitat := zitat "01993L0013-20220528" "Art. 2 Buchst. c"
  "Gewerbetreibender : eine natürliche oder juristische Person, die bei Verträgen, die unter diese \
  Richtlinie fallen, im Rahmen ihrer gewerblichen oder beruflichen Tätigkeit handelt, auch wenn \
  diese dem öffentlich-rechtlichen Bereich zuzurechnen ist."

def art3_1 : Zitat := zitat "01993L0013-20220528" "Art. 3 Abs. 1"
  "Eine Vertragsklausel, die nicht im einzelnen ausgehandelt wurde, ist als mißbräuchlich \
  anzusehen, wenn sie entgegen dem Gebot von Treu und Glauben zum Nachteil des Verbrauchers ein \
  erhebliches und ungerechtfertigtes Mißverhältnis der vertraglichen Rechte und Pflichten der \
  Vertragspartner verursacht."

def art3_2_uabs1 : Zitat := zitat "01993L0013-20220528" "Art. 3 Abs. 2 UAbs. 1"
  "Eine Vertragsklausel ist immer dann als nicht im einzelnen ausgehandelt zu betrachten, wenn sie \
  im voraus abgefaßt wurde und der Verbraucher deshalb, insbesondere im Rahmen eines \
  vorformulierten Standardvertrags, keinen Einfluß auf ihren Inhalt nehmen konnte."

def art3_2_uabs2 : Zitat := zitat "01993L0013-20220528" "Art. 3 Abs. 2 UAbs. 2"
  "Die Tatsache, daß bestimmte Elemente einer Vertragsklausel oder eine einzelne Klausel im \
  einzelnen ausgehandelt worden sind, schließt die Anwendung dieses Artikels auf den übrigen \
  Vertrag nicht aus, sofern es sich nach der Gesamtwertung dennoch um einen vorformulierten \
  Standardvertrag handelt."

def art3_2_uabs3 : Zitat := zitat "01993L0013-20220528" "Art. 3 Abs. 2 UAbs. 3"
  "Behauptet ein Gewerbetreibender, daß eine Standardvertragsklausel im einzelnen ausgehandelt \
  wurde, so obliegt ihm die Beweislast."

def art4_1 : Zitat := zitat "01993L0013-20220528" "Art. 4 Abs. 1"
  "Die Mißbräuchlichkeit einer Vertragsklausel wird unbeschadet des Artikels 7 unter \
  Berücksichtigung der Art der Güter oder Dienstleistungen, die Gegenstand des Vertrages sind, \
  aller den Vertragsabschluß begleitenden Umstände sowie aller anderen Klauseln desselben \
  Vertrages oder eines anderen Vertrages, von dem die Klausel abhängt, zum Zeitpunkt des \
  Vertragsabschlusses beurteilt."

def art4_2 : Zitat := zitat "01993L0013-20220528" "Art. 4 Abs. 2"
  "Die Beurteilung der Mißbräuchlichkeit der Klauseln betrifft weder den Hauptgegenstand des \
  Vertrages noch die Angemessenheit zwischen dem Preis bzw. dem Entgelt und den Dienstleistungen \
  bzw. den Gütern, die die Gegenleistung darstellen, sofern diese Klauseln klar und verständlich \
  abgefaßt sind."

def art10_1 : Zitat := zitat "01993L0013-20220528" "Art. 10 Abs. 1"
  "Die Mitgliedstaaten erlassen die erforderlichen Rechts- und Verwaltungsvorschriften, um dieser \
  Richt linie spätestens am 31. Dezember 1994 nachzukommen. Sie setzen die Kommission unverzüglich \
  davon in Kenntnis. Diese Vorschriften gelten für alle Verträge, die nach dem 31. Dezember 1994 \
  abgeschlossen werden."

def erwg10_ausnahmen : Zitat := zitat "31993L0013" "ErwG 10"
  "Diese Vorschriften sollten für alle Verträge zwischen Gewerbetreibenden und Verbrauchern \
  gelten. Von dieser Richtlinie ausgenommen sind daher insbesondere Arbeitsverträge sowie Verträge \
  auf dem Gebiet des Erb-, Familien- und Gesellschaftsrechts."

def erwg11_muendlichSchriftlich : Zitat := zitat "31993L0013" "ErwG 11"
  "Der Verbraucher muß bei mündlichen und bei schriftlichen Verträgen - bei letzteren unabhängig \
  davon, ob die Klauseln in einem oder in mehreren Dokumenten enthalten sind - den gleichen Schutz \
  genießen."

def erwg13_bindendeRechtsvorschriften : Zitat := zitat "31993L0013" "ErwG 13"
  "Daher sind Klauseln, die auf bindenden Rechtsvorschriften oder auf Grundsätzen oder \
  Bestimmungen internationaler Übereinkommen beruhen, bei denen die Mitgliedstaaten oder die \
  Gemeinschaft Vertragsparteien sind, nicht dieser Richtlinie zu unterwerfen; der Begriff \
  \"bindende Rechtsvorschriften\" in Artikel 1 Absatz 2 umfasst auch Regeln, die nach dem Gesetz \
  zwischen den Vertragsparteien gelten, wenn nichts anderes vereinbart wurde."

def erwg19_hauptgegenstand : Zitat := zitat "31993L0013" "ErwG 19"
  "Für die Zwecke dieser Richtlinie dürfen Klauseln, die den Hauptgegenstand eines Vertrages oder \
  das Preis-/Leistungsverhältnis der Lieferung bzw. der Dienstleistung beschreiben, nicht als \
  mißbräuchlich beurteilt werden. Jedoch können der Hauptgegenstand des Vertrages und das \
  Preis-/Leistungsverhältnis bei der Beurteilung der Mißbräuchlichkeit anderer Klauseln \
  berücksichtigt werden."

/-! ## 1. Persönlicher Anwendungsbereich: Verbraucher und Gewerbetreibender (Art. 2 Buchst. b–c) -/

/-- Rechtspersönlichkeit einer Vertragspartei (Art. 2 Buchst. b und c). -/
inductive Rechtsform where
  | natuerlichePerson
  | juristischePersonPrivat
  | juristischePersonOeffentlich
deriving DecidableEq, Repr

/-- Zweckrichtung des Handelns einer natürlichen Person bei Vertragsschluss (einschließlich
    Dual-Use-Abstufung zwischen EuGH Rs. C-464/01 *Gruber* und EuGH Rs. C-570/21 *YYY*). -/
inductive Handlungszweck where
  /-- Ausschließlich privater Zweck (Art. 2 Buchst. b). -/
  | reinPrivat
  /-- Gemischter Zweck mit ganz untergeordnetem bzw. geringfügigem gewerblichem Anteil
      (nach beiden EuGH-Linien *Gruber* und *YYY* noch Verbraucher). -/
  | gemischtGewerblichGeringfuegig
  /-- Gemischter Zweck mit nicht mehr geringfügigem, aber im Gesamtzusammenhang nicht
      überwiegendem gewerblichem Anteil (Trennfall zwischen *Gruber* und *YYY*). -/
  | gemischtGewerblichNichtUeberwiegend
  /-- Gemischter Zweck mit überwiegendem gewerblichem Anteil (kein Verbraucher). -/
  | gemischtGewerblichUeberwiegend
  /-- Gemischter Zweck mit sachverhaltlich ungeklärtem Schwerpunkt. -/
  | gemischtSchwerpunktUnklar
  /-- Ausschließlich gewerblicher oder beruflicher Zweck. -/
  | reinGewerblich
deriving DecidableEq, Repr

/-- Lesarten zur Einordnung von Verträgen mit doppeltem Zweck (Dual-Use) unter Art. 2 Buchst. b
    RL 93/13/EWG:
    * `gruberGeringfuegig`: strenge Linie (EuGH Rs. C-464/01 *Gruber*), wonach der gewerbliche
      Anteil völlig untergeordnet/geringfügig sein muss.
    * `eughYYYNichtUeberwiegend`: ausdrücklich zu Art. 2 Buchst. b RL 93/13/EWG ergangene
      EuGH-Rechtsprechung Rs. C-570/21 (*YYY*), wonach die Verbrauchereigenschaft bereits dann
      besteht, wenn der gewerbliche Zweck im Gesamtzusammenhang nicht überwiegt. -/
inductive LesartDualUse where
  | gruberGeringfuegig
  | eughYYYNichtUeberwiegend
deriving DecidableEq, Repr

/-- Art. 2 Buchst. b: Ist die Vertragspartei Verbraucher im Sinne der RL 93/13/EWG?
    Juristische Personen (privater oder öffentlicher Natur) sind niemals Verbraucher. -/
def istVerbraucher (l : LesartDualUse) (rf : Rechtsform) (zweck : Handlungszweck) : Ergebnis :=
  match rf with
  | .juristischePersonPrivat | .juristischePersonOeffentlich => .nein
  | .natuerlichePerson =>
    match zweck with
    | .reinPrivat => .ja
    | .gemischtGewerblichGeringfuegig => .ja
    | .gemischtGewerblichNichtUeberwiegend =>
      match l with
      | .gruberGeringfuegig => .nein
      | .eughYYYNichtUeberwiegend => .ja
    | .gemischtGewerblichUeberwiegend => .nein
    | .gemischtSchwerpunktUnklar => .offen
    | .reinGewerblich => .nein

/-- Art. 2 Buchst. c: Ist die Vertragspartei Gewerbetreibender?
    Gilt für natürliche und juristische Personen, ausdrücklich auch im öffentlich-rechtlichen
    Bereich („auch wenn diese dem öffentlich-rechtlichen Bereich zuzurechnen ist“). -/
def istGewerbetreibender (_rf : Rechtsform) (imRahmenGewerblicherTaetigkeit : Option Bool) :
    Ergebnis :=
  optionBoolZuErgebnis imRahmenGewerblicherTaetigkeit

/-! ## 2. Sachlicher und zeitlicher Anwendungsbereich sowie Art. 1 Abs. 2 (ErwG 10, ErwG 13, Art. 10 Abs. 1) -/

/-- Vertragsbereich zur Abgrenzung der nach ErwG 10 ausgenommenen Rechtsgebiete. -/
inductive Vertragsbereich where
  /-- Allgemeiner Verbrauchervertrag (Waren, Dienstleistungen, Finanzdienstleistungen usw.). -/
  | allgemeinerVerbrauchervertrag
  /-- Arbeitsvertrag (ausgenommen nach ErwG 10). -/
  | arbeitsvertrag
  /-- Vertrag auf dem Gebiet des Erbrechts (ausgenommen nach ErwG 10). -/
  | erbrecht
  /-- Vertrag auf dem Gebiet des Familienrechts (ausgenommen nach ErwG 10). -/
  | familienrecht
  /-- Vertrag auf dem Gebiet des Gesellschaftsrechts (ausgenommen nach ErwG 10). -/
  | gesellschaftsrecht
deriving DecidableEq, Repr

/-- Prüft, ob der Vertragsbereich in den sachlichen Anwendungsbereich (Art. 1 Abs. 1 i. V. m.
    ErwG 10) fällt. -/
def vertragsbereichErfasst : Vertragsbereich → Bool
  | .allgemeinerVerbrauchervertrag => true
  | .arbeitsvertrag | .erbrecht | .familienrecht | .gesellschaftsrecht => false

/-- Gesetzliche oder völkerrechtliche Grundlage einer Vertragsklausel für Art. 1 Abs. 2. -/
inductive RechtsgrundlageKlausel where
  /-- Klausel beruht nicht auf einer gesetzlichen Vorschrift oder einem internationalen
      Übereinkommen. -/
  | keineGesetzlicheGrundlage
  /-- Klausel gibt eine zwingende Rechtsvorschrift (*ius cogens*) wieder. -/
  | zwingendeRechtsvorschrift
  /-- Klausel gibt eine dispositive Rechtsvorschrift wieder, die nach dem Gesetz gilt, sofern
      die Parteien nichts anderes vereinbart haben (Trennfall zwischen Wortlaut „bindend“ in
      Art. 1 Abs. 2 und ErwG 13 / EuGH *RWE Vertrieb*). -/
  | dispositiveRechtsvorschrift
  /-- Klausel beruht auf Bestimmungen oder Grundsätzen eines internationalen Übereinkommens, bei
      dem die Mitgliedstaaten oder die Union Vertragsparteien sind (Art. 1 Abs. 2). -/
  | internationalesUebereinkommen
  /-- Es ist sachverhaltlich oder rechtlich ungeklärt, ob die Klausel auf einer solchen
      Vorschrift beruht. -/
  | unklar
deriving DecidableEq, Repr

/-- Lesart zum Begriff „bindende Rechtsvorschriften“ in Art. 1 Abs. 2 im Verhältnis zu ErwG 13. -/
inductive LesartBindendeVorschriften where
  /-- Standardlesart nach ErwG 13 und ständiger EuGH-Rechtsprechung (u. a. Rs. C-92/11 *RWE
      Vertrieb*, Rs. C-34/13 *Kušionová*): umfasst auch dispositives Gesetzesrecht. -/
  | inklDispositivErwG13EuGH
  /-- Enge Wortlautlesart des deutschen Ausdrucks „bindende Rechtsvorschriften“ (nur zwingendes
      Recht). -/
  | nurZwingendWortlaut
deriving DecidableEq, Repr

/-- Art. 1 Abs. 2: Unterliegt die Vertragsklausel der Bereichsausnahme (d. h. sie unterliegt
    **nicht** den Bestimmungen der Richtlinie)? -/
def klauselAusgenommenArt1Abs2 (l : LesartBindendeVorschriften) (g : RechtsgrundlageKlausel) :
    Ergebnis :=
  match g with
  | .keineGesetzlicheGrundlage => .nein
  | .zwingendeRechtsvorschrift => .ja
  | .internationalesUebereinkommen => .ja
  | .dispositiveRechtsvorschrift =>
    match l with
    | .inklDispositivErwG13EuGH => .ja
    | .nurZwingendWortlaut => .nein
  | .unklar => .offen

/-- Art. 10 Abs. 1 UAbs. 2: Zeitliche Anwendbarkeit für Verträge, die **nach dem 31. Dezember 1994**
    abgeschlossen wurden (`abschlussdatum > 19941231`). -/
def zeitlichAnwendbarArt10 (abschlussdatum : DatumZahl) : Bool :=
  abschlussdatum > stichtagAltvertraege

/-- Sachverhalt zur Prüfung des Anwendungsbereichs der RL 93/13/EWG (Art. 1, 2, 10 Abs. 1). -/
structure GeltungSachverhalt where
  /-- Rechtsform der Verbraucherseite. -/
  rechtsformKunde : Rechtsform
  /-- Handlungszweck der Verbraucherseite. -/
  zweckKunde : Handlungszweck
  /-- Rechtsform der Anbieterseite. -/
  rechtsformAnbieter : Rechtsform
  /-- Handelt der Anbieter im Rahmen seiner gewerblichen oder beruflichen Tätigkeit? -/
  anbieterHandeltGewerblich : Option Bool
  /-- Sachlicher Vertragsbereich (Art. 1 Abs. 1, ErwG 10). -/
  vertragsbereich : Vertragsbereich
  /-- Gesetzliche/völkerrechtliche Grundlage der konkret geprüften Klausel (Art. 1 Abs. 2). -/
  rechtsgrundlageKlausel : RechtsgrundlageKlausel
  /-- Abschlussdatum des Vertrags (`JJJJMMTT`, Art. 10 Abs. 1 UAbs. 2). -/
  abschlussdatum : DatumZahl
deriving DecidableEq, Repr

/-- Gesamtprüfung: Unterliegt die Vertragsklausel dem Anwendungsbereich der RL 93/13/EWG
    (Art. 1 Abs. 1–2, Art. 2 Buchst. b–c, Art. 10 Abs. 1)? -/
def richtlinieAnwendbar (lDual : LesartDualUse) (lBind : LesartBindendeVorschriften)
    (s : GeltungSachverhalt) : Ergebnis :=
  if !zeitlichAnwendbarArt10 s.abschlussdatum then
    .nein
  else if !vertragsbereichErfasst s.vertragsbereich then
    .nein
  else
    let verbraucher := istVerbraucher lDual s.rechtsformKunde s.zweckKunde
    let gewerbetreibender := istGewerbetreibender s.rechtsformAnbieter s.anbieterHandeltGewerblich
    let ausnahme := klauselAusgenommenArt1Abs2 lBind s.rechtsgrundlageKlausel
    if verbraucher == .nein || gewerbetreibender == .nein || ausnahme == .ja then
      .nein
    else if verbraucher == .ja && gewerbetreibender == .ja && ausnahme == .nein then
      .ja
    else
      .offen

/-! ## 3. Nicht im Einzelnen ausgehandelte Klausel und Beweislast (Art. 3 Abs. 1–2) -/

/-- Art. 3 Abs. 2 UAbs. 3: Obliegt dem Gewerbetreibenden die Beweislast dafür, dass eine
    Standardvertragsklausel im Einzelnen ausgehandelt wurde? -/
def beweislastBeimGewerbetreibenden (istStandardvertragsklausel : Option Bool)
    (gewerbetreibenderBehauptetEinzelaushandlung : Bool) : Ergebnis :=
  if !gewerbetreibenderBehauptetEinzelaushandlung then
    .nein
  else
    optionBoolZuErgebnis istStandardvertragsklausel

/-- Sachverhalt zur Prüfung, ob eine Vertragsklausel nach Art. 3 Abs. 2 nicht im Einzelnen
    ausgehandelt wurde (oder über Art. 8 / Art. 8a Abs. 1 Gedankenstrich 1 national gleichgestellt
    ist). -/
structure AushandlungsSachverhalt where
  /-- Wurde die Klausel im Voraus abgefasst (Art. 3 Abs. 2 UAbs. 1)? -/
  imVorausAbgefasst : Option Bool
  /-- Konnte der Verbraucher Einfluss auf den Inhalt der Klausel nehmen (Art. 3 Abs. 2 UAbs. 1)? -/
  verbraucherKonnteEinflussNehmen : Option Bool
  /-- Handelt es sich um eine Standardvertragsklausel, bei der der Gewerbetreibende behauptet, sie
      sei im Einzelnen ausgehandelt worden (Art. 3 Abs. 2 UAbs. 3)? -/
  gewerbetreibenderBehauptetEinzelaushandlung : Bool
  /-- Hat der Gewerbetreibende den ihm nach Art. 3 Abs. 2 UAbs. 3 obliegenden Beweis der
      Einzelaushandlung erbracht? -/
  beweisEinzelaushandlungErbracht : Option Bool
deriving DecidableEq, Repr

/-- Art. 3 Abs. 2 UAbs. 1 und 3: Gilt die konkrete Klausel als **nicht im Einzelnen ausgehandelt**?
    * `.ja`, wenn im Voraus abgefasst und kein Einfluss des Verbrauchers möglich war (UAbs. 1) oder
      der Gewerbetreibende bei einer behaupteten Einzelaushandlung einer Standardvertragsklausel
      beweisfällig bleibt (UAbs. 3).
    * `.nein`, wenn die Klausel nicht im Voraus abgefasst wurde, der Verbraucher Einfluss auf ihren
      Inhalt nehmen konnte oder der Beweis der Einzelaushandlung erbracht wurde.
    * `.offen`, wenn die erforderlichen Tatsachen nicht festgestellt sind. -/
def istNichtImEinzelnenAusgehandelt (s : AushandlungsSachverhalt) : Ergebnis :=
  if s.gewerbetreibenderBehauptetEinzelaushandlung then
    match s.beweisEinzelaushandlungErbracht with
    | some true => .nein
    | some false => .ja
    | none =>
      match s.imVorausAbgefasst, s.verbraucherKonnteEinflussNehmen with
      | some true, some false => .ja
      | _, _ => .offen
  else
    match s.imVorausAbgefasst, s.verbraucherKonnteEinflussNehmen with
    | some true, some false => .ja
    | some false, _ => .nein
    | _, some true => .nein
    | _, _ => .offen

/-- Art. 3 Abs. 2 UAbs. 2: Schließt die Tatsache, dass bestimmte Elemente einer Klausel oder eine
    einzelne Klausel im Einzelnen ausgehandelt wurden, die Anwendung des Art. 3 auf den **übrigen
    Vertrag** aus?
    Liefert `.ja`, wenn Art. 3 auf den übrigen Vertrag **anwendbar bleibt** (bei Gesamtwertung als
    vorformulierter Standardvertrag), `.nein`, wenn nach der Gesamtwertung kein vorformulierter
    Standardvertrag vorliegt, und `.offen` bei ungeklärter Gesamtwertung. -/
def restvertragUnterliegtArt3 (einzelneElementeAusgehandelt : Bool)
    (gesamtwertungVorformulierterStandardvertrag : Option Bool) : Ergebnis :=
  if !einzelneElementeAusgehandelt then
    optionBoolZuErgebnis gesamtwertungVorformulierterStandardvertrag
  else
    -- Art. 3 Abs. 2 UAbs. 2: Teil-Aushandlung schließt Anwendung auf den übrigen Vertrag NICHT aus,
    -- sofern es sich nach der Gesamtwertung dennoch um einen vorformulierten Standardvertrag handelt.
    optionBoolZuErgebnis gesamtwertungVorformulierterStandardvertrag

/-- Prüft, ob die Klausel im Hinblick auf das Aushandlungsmerkmal der Inhaltskontrolle nach
    Art. 3 Abs. 1 unterliegt — einschließlich einer mitgliedstaatlichen Ausdehnung auf individuell
    ausgehandelte Klauseln gemäß Art. 8 und Art. 8a Abs. 1 Gedankenstrich 1. -/
def aushandlungsmerkmalEroeffnetKontrolle (s : AushandlungsSachverhalt)
    (nationaleAusdehnungAufIndividualklauseln : Bool) : Ergebnis :=
  if nationaleAusdehnungAufIndividualklauseln then
    .ja
  else
    istNichtImEinzelnenAusgehandelt s

/-! ## 4. Beurteilungsmaßstab und Kontrollausschluss für Hauptgegenstand und Preis (Art. 4 Abs. 1–2) -/

/-- Zuordnung einer Vertragsklausel im Hinblick auf den Kontrollausschluss nach Art. 4 Abs. 2. -/
inductive Klauselgegenstand where
  /-- Nebenabrede (betrifft weder Hauptgegenstand noch Preis-Leistungs-Angemessenheit). -/
  | nebenabrede
  /-- Beschreibung des Hauptgegenstands des Vertrags (Art. 4 Abs. 2). -/
  | hauptgegenstand
  /-- Angemessenheit zwischen Preis/Entgelt und Gegenleistung (Art. 4 Abs. 2). -/
  | preisLeistungsAngemessenheit
deriving DecidableEq, Repr

/-- Pflichtelemente der konkreten Einzelfallbeurteilung nach Art. 4 Abs. 1 (unbeschadet des Art. 7). -/
structure BeurteilungskontextArt4Abs1 where
  /-- Art der Güter oder Dienstleistungen berücksichtigt? -/
  artDerGueterOderDienstleistungen : Bool
  /-- Alle den Vertragsabschluss begleitenden Umstände berücksichtigt? -/
  alleBegleitendenUmstaende : Bool
  /-- Alle anderen Klauseln desselben oder eines abhängigen Vertrags berücksichtigt? -/
  alleAnderenUndAbhaengigeKlauseln : Bool
  /-- Beurteilung auf den Zeitpunkt des Vertragsabschlusses bezogen? -/
  zeitpunktVertragsschluss : Bool
deriving DecidableEq, Repr

/-- Sind sämtliche in Art. 4 Abs. 1 vorgeschriebenen Beurteilungsfaktoren berücksichtigt worden? -/
def beurteilungVollstaendigArt4Abs1 (k : BeurteilungskontextArt4Abs1) : Bool :=
  k.artDerGueterOderDienstleistungen &&
  k.alleBegleitendenUmstaende &&
  k.alleAnderenUndAbhaengigeKlauseln &&
  k.zeitpunktVertragsschluss

/-- Mitgliedstaatliche Erweiterung der Inhaltskontrolle über Art. 4 Abs. 2 hinaus gemäß Art. 8
    und Art. 8a Abs. 1 Gedankenstrich 1 (vgl. EuGH Rs. C-484/08 *Caja de Ahorros*). -/
structure NationaleKontrollerweiterungArt4Abs2 where
  /-- Nationales Recht erstreckt die Missbräuchlichkeitsprüfung auf den Hauptgegenstand. -/
  erfasstHauptgegenstand : Bool
  /-- Nationales Recht erstreckt die Missbräuchlichkeitsprüfung auf die Angemessenheit von Preis
      oder Entgelt (ausdrücklich genannt in Art. 8a Abs. 1 Gedankenstrich 1). -/
  erfasstPreisAngemessenheit : Bool
deriving DecidableEq, Repr

/-- Standardkonfiguration ohne mitgliedstaatliche Verschärfung nach Art. 8 / Art. 8a. -/
def ohneNationaleErweiterungArt4 : NationaleKontrollerweiterungArt4Abs2 := ⟨false, false⟩

/-- Art. 4 Abs. 2: Unterliegt die Klausel der inhaltlichen Missbräuchlichkeitskontrolle?
    * Nebenabreden sind stets kontrollfähig (`.ja`).
    * Hauptgegenstand und Preis-Leistungs-Angemessenheit sind bei klarer und verständlicher
      Abfassung nach dem Richtlinien-Mindeststandard von der Kontrolle ausgenommen (`.nein`),
      **sofern** kein nationales Recht nach Art. 8 / Art. 8a die Kontrolle darauf ausdehnt; bei
      fehlender Klarheit/Verständlichkeit (`some false`) sind auch Hauptgegenstand und
      Preis-Leistungs-Verhältnis uneingeschränkt kontrollfähig (`.ja`).
    * Die Transparenzvoraussetzung des Art. 4 Abs. 2 gilt unabhängig davon, ob die Klausel
      schriftlich oder mündlich abgefasst ist (anders als der Wortlaut des Art. 5 Satz 1). -/
def kontrollfaehigNachArt4Abs2 (gegenstand : Klauselgegenstand)
    (klarUndVerstaendlich : Option Bool) (nat : NationaleKontrollerweiterungArt4Abs2) : Ergebnis :=
  match gegenstand with
  | .nebenabrede => .ja
  | .hauptgegenstand =>
    if nat.erfasstHauptgegenstand then
      .ja
    else
      match klarUndVerstaendlich with
      | some true => .nein
      | some false => .ja
      | none => .offen
  | .preisLeistungsAngemessenheit =>
    if nat.erfasstPreisAngemessenheit then
      .ja
    else
      match klarUndVerstaendlich with
      | some true => .nein
      | some false => .ja
      | none => .offen

/-! ## Beidseitige Grenzen, Lesartendivergenzen und universelle Sätze -/

/-- Art. 10 Abs. 1 UAbs. 2: Beidseitiger Stichtagsgrenzwert am 31. Dezember 1994 (`19941231` nicht
    erfasst; `19950101` erfasst). -/
theorem art10_1_stichtag_grenzwerte :
    zeitlichAnwendbarArt10 19941231 = false ∧
    zeitlichAnwendbarArt10 19950101 = true := by
  decide

/-- Art. 2 Buchst. b: Juristische Personen (privat oder öffentlich-rechtlich) sind unter keiner
    Lesart und keinem Handlungszweck Verbraucher. -/
theorem art2_b_juristische_person_nie_verbraucher (l : LesartDualUse) (z : Handlungszweck) :
    istVerbraucher l .juristischePersonPrivat z = .nein ∧
    istVerbraucher l .juristischePersonOeffentlich z = .nein := by
  cases l <;> cases z <;> decide

/-- Art. 2 Buchst. b: Dual-Use-Divergenz zwischen *Gruber* (`gruberGeringfuegig`) und EuGH *YYY*
    C-570/21 (`eughYYYNichtUeberwiegend`) exakt beim nicht überwiegenden gewerblichen Zweck,
    Übereinstimmung in den Randfällen und Ehrlichkeit (`.offen`) bei unklarem Schwerpunkt. -/
theorem art2_b_dualUse_divergenz_gruber_vs_YYY :
    istVerbraucher .gruberGeringfuegig .natuerlichePerson .gemischtGewerblichNichtUeberwiegend = .nein ∧
    istVerbraucher .eughYYYNichtUeberwiegend .natuerlichePerson .gemischtGewerblichNichtUeberwiegend = .ja ∧
    istVerbraucher .gruberGeringfuegig .natuerlichePerson .gemischtGewerblichGeringfuegig = .ja ∧
    istVerbraucher .eughYYYNichtUeberwiegend .natuerlichePerson .gemischtGewerblichGeringfuegig = .ja ∧
    istVerbraucher .gruberGeringfuegig .natuerlichePerson .gemischtGewerblichUeberwiegend = .nein ∧
    istVerbraucher .eughYYYNichtUeberwiegend .natuerlichePerson .gemischtGewerblichUeberwiegend = .nein ∧
    istVerbraucher .eughYYYNichtUeberwiegend .natuerlichePerson .gemischtSchwerpunktUnklar = .offen := by
  decide

/-- Art. 2 Buchst. c: Auch eine juristische Person des öffentlichen Rechts ist Gewerbetreibender,
    sofern sie im Rahmen einer gewerblichen oder beruflichen Tätigkeit handelt. -/
theorem art2_c_oeffentlich_rechtlicher_gewerbetreibender :
    istGewerbetreibender .juristischePersonOeffentlich (some true) = .ja ∧
    istGewerbetreibender .juristischePersonOeffentlich (some false) = .nein ∧
    istGewerbetreibender .juristischePersonOeffentlich none = .offen := by
  decide

/-- Art. 1 Abs. 2 vs. ErwG 13: Exakte Lesartendivergenz bei dispositivem Gesetzesrecht — unter der
    EuGH- und ErwG-13-Lesart ist eine Klausel, die dispositives Recht wiedergibt, vom Anwendungsbereich
    ausgenommen (`.ja`), unter bloßer Wortlautlesart von „bindend“ dagegen nicht (`.nein`). -/
theorem art1_2_dispositives_recht_lesarten_divergenz :
    klauselAusgenommenArt1Abs2 .inklDispositivErwG13EuGH .dispositiveRechtsvorschrift = .ja ∧
    klauselAusgenommenArt1Abs2 .nurZwingendWortlaut .dispositiveRechtsvorschrift = .nein ∧
    klauselAusgenommenArt1Abs2 .inklDispositivErwG13EuGH .zwingendeRechtsvorschrift = .ja ∧
    klauselAusgenommenArt1Abs2 .nurZwingendWortlaut .zwingendeRechtsvorschrift = .ja ∧
    klauselAusgenommenArt1Abs2 .inklDispositivErwG13EuGH .internationalesUebereinkommen = .ja ∧
    klauselAusgenommenArt1Abs2 .inklDispositivErwG13EuGH .keineGesetzlicheGrundlage = .nein ∧
    klauselAusgenommenArt1Abs2 .inklDispositivErwG13EuGH .unklar = .offen := by
  decide

/-- Nicht-Leerheit von `richtlinieAnwendbar`: Auslösefall, Altvertrags-Grenzfall, ErwG-10-Ausschluss,
    Art.-1-Abs.-2-Ausschluss und offener Fall. -/
theorem richtlinieAnwendbar_beispiele_und_grenzen :
    let basis : GeltungSachverhalt :=
      ⟨.natuerlichePerson, .reinPrivat, .juristischePersonPrivat, some true,
       .allgemeinerVerbrauchervertrag, .keineGesetzlicheGrundlage, 19950101⟩
    richtlinieAnwendbar .eughYYYNichtUeberwiegend .inklDispositivErwG13EuGH basis = .ja ∧
    richtlinieAnwendbar .eughYYYNichtUeberwiegend .inklDispositivErwG13EuGH
      { basis with abschlussdatum := 19941231 } = .nein ∧
    richtlinieAnwendbar .eughYYYNichtUeberwiegend .inklDispositivErwG13EuGH
      { basis with vertragsbereich := .arbeitsvertrag } = .nein ∧
    richtlinieAnwendbar .eughYYYNichtUeberwiegend .inklDispositivErwG13EuGH
      { basis with rechtsgrundlageKlausel := .dispositiveRechtsvorschrift } = .nein ∧
    richtlinieAnwendbar .eughYYYNichtUeberwiegend .nurZwingendWortlaut
      { basis with rechtsgrundlageKlausel := .dispositiveRechtsvorschrift } = .ja ∧
    richtlinieAnwendbar .eughYYYNichtUeberwiegend .inklDispositivErwG13EuGH
      { basis with anbieterHandeltGewerblich := none } = .offen := by
  decide

/-- Art. 3 Abs. 2: Vorformulierung ohne Einflussnahme, Beweislast des Gewerbetreibenden (UAbs. 3)
    und Fortgeltung für den Restvertrag trotz Einzelaushandlung einzelner Elemente (UAbs. 2). -/
theorem art3_2_aushandlung_beweislast_und_restvertrag :
    istNichtImEinzelnenAusgehandelt ⟨some true, some false, false, none⟩ = .ja ∧
    istNichtImEinzelnenAusgehandelt ⟨some true, some true, false, none⟩ = .nein ∧
    istNichtImEinzelnenAusgehandelt ⟨some true, none, true, some false⟩ = .ja ∧
    istNichtImEinzelnenAusgehandelt ⟨some true, none, true, some true⟩ = .nein ∧
    istNichtImEinzelnenAusgehandelt ⟨some true, none, true, none⟩ = .offen ∧
    beweislastBeimGewerbetreibenden (some true) true = .ja ∧
    beweislastBeimGewerbetreibenden (some true) false = .nein ∧
    restvertragUnterliegtArt3 true (some true) = .ja ∧
    restvertragUnterliegtArt3 true (some false) = .nein ∧
    restvertragUnterliegtArt3 true none = .offen := by
  decide

/-- Art. 3 Abs. 2 i. V. m. Art. 8 / Art. 8a Abs. 1 Gedankenstrich 1: Eine mitgliedstaatliche
    Ausdehnung auf individuell ausgehandelte Klauseln eröffnet die Kontrolle auch bei nachgewiesener
    Einzelaushandlung. -/
theorem art3_2_nationale_ausdehnung_individualklauseln :
    let ausgehandelt : AushandlungsSachverhalt := ⟨some false, some true, true, some true⟩
    aushandlungsmerkmalEroeffnetKontrolle ausgehandelt false = .nein ∧
    aushandlungsmerkmalEroeffnetKontrolle ausgehandelt true = .ja := by
  decide

/-- Art. 4 Abs. 2: Nebenabreden sind stets kontrollfähig — unabhängig von Transparenz und nationaler
    Erweiterung. -/
theorem art4_2_nebenabrede_stets_kontrollfaehig (klar : Option Bool)
    (nat : NationaleKontrollerweiterungArt4Abs2) :
    kontrollfaehigNachArt4Abs2 .nebenabrede klar nat = .ja := by
  rfl

/-- Art. 4 Abs. 2: Intransparenz öffnet sowohl beim Hauptgegenstand als auch beim
    Preis-Leistungs-Verhältnis die volle Missbräuchlichkeitskontrolle; klare und verständliche
    Abfassung sperrt sie unter dem Richtlinien-Mindeststandard, nicht jedoch bei mitgliedstaatlicher
    Erweiterung nach Art. 8 / Art. 8a Abs. 1 Gedankenstrich 1. -/
theorem art4_2_transparenz_oeffnet_kontrolle_und_art8a :
    kontrollfaehigNachArt4Abs2 .hauptgegenstand (some true) ohneNationaleErweiterungArt4 = .nein ∧
    kontrollfaehigNachArt4Abs2 .hauptgegenstand (some false) ohneNationaleErweiterungArt4 = .ja ∧
    kontrollfaehigNachArt4Abs2 .hauptgegenstand none ohneNationaleErweiterungArt4 = .offen ∧
    kontrollfaehigNachArt4Abs2 .preisLeistungsAngemessenheit (some true) ohneNationaleErweiterungArt4 = .nein ∧
    kontrollfaehigNachArt4Abs2 .preisLeistungsAngemessenheit (some false) ohneNationaleErweiterungArt4 = .ja ∧
    kontrollfaehigNachArt4Abs2 .preisLeistungsAngemessenheit none ohneNationaleErweiterungArt4 = .offen ∧
    kontrollfaehigNachArt4Abs2 .preisLeistungsAngemessenheit (some true) ⟨false, true⟩ = .ja ∧
    kontrollfaehigNachArt4Abs2 .hauptgegenstand (some true) ⟨true, false⟩ = .ja := by
  decide

/-- Nicht-Redundanz der vier Pflichtfaktoren des Art. 4 Abs. 1: Fehlt auch nur einer, ist die
    Beurteilung nicht vollständig. -/
theorem art4_1_faktoren_nicht_redundant :
    beurteilungVollstaendigArt4Abs1 ⟨true, true, true, true⟩ = true ∧
    beurteilungVollstaendigArt4Abs1 ⟨false, true, true, true⟩ = false ∧
    beurteilungVollstaendigArt4Abs1 ⟨true, false, true, true⟩ = false ∧
    beurteilungVollstaendigArt4Abs1 ⟨true, true, false, true⟩ = false ∧
    beurteilungVollstaendigArt4Abs1 ⟨true, true, true, false⟩ = false := by
  decide

end EuLawLean.KlauselRL
