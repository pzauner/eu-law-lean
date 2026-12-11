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
(Art. 8), deren Umsetzungsvorschriften von den damaligen Mitgliedstaaten spätestens am
31. Dezember 1994 zu erlassen waren und für alle **nach dem 31. Dezember 1994** geschlossenen
Verträge gelten (Art. 10 Abs. 1); für später beigetretene Mitgliedstaaten (z. B. Polen und Ungarn
ab `20040501`, Kroatien ab `20130701`) gilt das Unionsrecht erst ab dem jeweiligen Beitrittsdatum
(vgl. EuGH Rs. C-302/04 *Ynos*). Die nachfolgenden Funktionen bilden den unionsrechtlichen
Mindeststandard ab; mitgliedstaatliche Verschärfungen nach Art. 8 und Art. 8a werden ausdrücklich
als Parameter geführt.

Modelliert:
* Art. 1 Abs. 1 und 2 i. V. m. ErwG 10 und 13 sowie Art. 10 Abs. 1: persönlicher, sachlicher und
  zeitlicher Anwendungsbereich (klauselbezogene Prüfung für Verträge zwischen Gewerbetreibenden und
  Verbrauchern unter Berücksichtigung des Stichtags 31. Dezember 1994 sowie späterer
  Mitgliedstaats-Beitritte; Ausschluss von Arbeits-, Erb-, Familien- und
  Gesellschaftsrechtsverträgen gemäß ErwG 10; Bereichsausnahme nach Art. 1 Abs. 2 für
  Vertragsklauseln, die auf bindenden Rechtsvorschriften — einschließlich des für die betreffende
  Vertragskategorie geltenden dispositiven Rechts nach ErwG 13, **nicht** jedoch der Übernahme
  dispositiver Vorschriften für eine **andere** Vertragskategorie nach EuGH Rs. C-92/11 *RWE
  Vertrieb*, Tenor 1 — oder auf Bestimmungen/Grundsätzen internationaler Übereinkommen beruhen).
* Art. 2 Buchst. a bis c: Begriffe „mißbräuchliche Klauseln“ (Verweis auf Art. 3), „Verbraucher“
  (natürliche Person zu nicht gewerblichem/beruflichem Zweck — für RL 93/13/EWG verbindlich nach
  EuGH Rs. C-570/21 *YYY*, Rn. 51: auch bei gemischtem Zweck, sofern der gewerbliche Zweck im
  Gesamtzusammenhang nicht überwiegt, inhaltlich entsprechend `Verbraucherrechte` ErwG 17 /
  `.erwg17NichtUeberwiegend`; daneben separater externer Vergleichsmaßstab
  `istVerbraucherBruesselIaGruberVergleich` für Brüssel Ia / EuGH *Gruber* C-464/01, vgl.
  `EuLawLean.BruesselIa.art17_gruber_vs_erwg17_dual_use_divergenz` und
  `EuLawLean.Verbraucherrechte.art2_verbraucher_und_dual_use_lesarten`) und „Gewerbetreibender“ (natürliche oder juristische Person, ausdrücklich auch im
  öffentlich-rechtlichen Bereich).
* Art. 3 Abs. 1 und 2: Begriff der „nicht im einzelnen ausgehandelten“ Klausel (UAbs. 1 normiert
  mit „immer dann …, wenn“ eine **hinreichende**, nicht notwendige Bedingung; Einzelaushandlung
  einzelner Elemente oder einer einzelnen Klausel schließt nach UAbs. 2 die Anwendung auf den
  übrigen Vertrag bei Gesamtwertung als vorformulierter Standardvertrag nicht aus, ohne im
  Umkehrschluss übrige Klauseln bei Verneinung der Gesamtwertung pauschal auszuschließen;
  Beweislast beim Gewerbetreibenden nach UAbs. 3; mitgliedstaatliche Ausdehnung auf
  Individualklauseln nach Art. 8 / Art. 8a Abs. 1 Gedankenstrich 1).
* Art. 4 Abs. 1 und 2 i. V. m. ErwG 19: Beurteilungsmaßstab (Art der Güter/Dienstleistungen, alle
  den Vertragsschluss begleitenden Umstände, alle anderen Klauseln desselben oder eines abhängigen
  Vertrags zum Zeitpunkt des Vertragsschlusses) sowie Kontrollausschluss für Hauptgegenstand und
  Preis-Leistungs-Angemessenheit **sofern klar und verständlich abgefasst** (materielle Transparenz
  nach EuGH Rs. C-26/13 *Kásler*: nicht nur formale/grammatikalische, sondern auch wirtschaftlich
  nachvollziehbare Verständlichkeit der Folgen für einen Durchschnittsverbraucher; Öffnung bei
  Intransparenz sowie mitgliedstaatlicher Erweiterungsmöglichkeit nach Art. 8 / Art. 8a Abs. 1
  Gedankenstrich 1 und EuGH Rs. C-484/08 *Caja de Ahorros*).

Lesarten:
* `LesartBindendeVorschriften` zu Art. 1 Abs. 2 („bindende Rechtsvorschriften“) im Verhältnis zu
  ErwG 13:
  * `LesartBindendeVorschriften.inklDispositivErwG13EuGH` (verbindliche Standardlesart gemäß
    ErwG 13 und ständiger EuGH-Rspr., z. B. Rs. C-92/11 *RWE Vertrieb* Rn. 26 und Tenor 1,
    Rs. C-34/13 *Kušionová*): der Begriff „bindende Rechtsvorschriften“ umfasst neben zwingendem
    Recht auch dispositives Gesetzesrecht, das mangels anderweitiger Vereinbarung für die
    **betreffende** Vertragskategorie gilt, **nicht** aber die Übernahme dispositiver Vorschriften
    für eine andere Vertragskategorie (*RWE Vertrieb* Tenor 1).
  * `LesartBindendeVorschriften.nurZwingendWortlaut`: **vom EuGH (*RWE Vertrieb* Rn. 26)
    verworfene enge Wortlautlesart** des deutschen Ausdrucks „bindend“ im Sinne ausschließlich
    zwingender (*ius cogens*) Vorschriften, zur Dokumentation der Spannung zwischen operativem
    Wortlaut und ErwG 13.

Hinweis zu Dual-Use (Art. 2 Buchst. b):
Anders als im Verhältnis zur Brüssel-Ia-VO (`istVerbraucherBruesselIaGruberVergleich`, EuGH
Rs. C-464/01 *Gruber*) existiert innerhalb der RL 93/13/EWG keine offene Lesartengleichrangigkeit
mehr: EuGH Rs. C-570/21 (*YYY*, Rn. 51) entscheidet verbindlich für Art. 2 Buchst. b RL 93/13/EWG,
dass ein nicht überwiegender gewerblicher Zweck die Verbrauchereigenschaft nicht ausschließt
(inhaltlich deckungsgleich mit ErwG 17 RL 2011/83/EU / `.erwg17NichtUeberwiegend`). *Gruber* wird
daher ausschließlich als externer Vergleichsmaßstab zu Brüssel Ia geführt, nicht als Lesart in
`istVerbraucher`.

Nicht modelliert:
* Materielle Missbräuchlichkeitsprüfung nach Treu und Glauben, Transparenzgebot des Art. 5 sowie
  die indikative Klauselliste des Anhangs (siehe `EuLawLean.KlauselRL.MissbraeuchlichkeitUndAnhang`).
* Rechtsfolgen der Unverbindlichkeit, Drittlandsrechtswahl, Verbandsklagen, Mindestharmonisierung
  und Omnibus-Sanktionen (siehe `EuLawLean.KlauselRL.UnverbindlichkeitUndSanktionen`).
* Detailabgrenzung bei Versicherungsverträgen (ErwG 19 Satz 3: Berücksichtigung von
  Risikobegrenzungen bei der Prämienberechnung), einzelstaatliche Übergangsregeln in
  Beitrittsverträgen jenseits des Beitrittsstichtags sowie Besonderheiten des Vertragsabschlusses
  und der Einbeziehungskontrolle.
* Wertende Begriffe („klar und verständlich“ im materiellen Sinne nach *Kásler*, „Gesamtwertung
  als vorformulierter Standardvertrag“, „Einflussnahme auf den Inhalt“, „im Rahmen der gewerblichen
  Tätigkeit“): diese werden ehrlich als `Option Bool` ohne versteckte Vorbelegungen geführt und
  liefern bei `none` `Ergebnis.offen`.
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

/-- Art. 2 Buchst. b RL 93/13/EWG: Ist die Vertragspartei Verbraucher im Sinne der RL 93/13/EWG?
    Juristische Personen (privater oder öffentlicher Natur) sind niemals Verbraucher.
    Für Verträge mit doppeltem Zweck (Dual-Use) ist innerhalb der RL 93/13/EWG die Rechtsprechung
    des EuGH in Rs. C-570/21 (*YYY*, Rn. 51) **verbindlich**: eine natürliche Person ist auch dann
    Verbraucher, wenn der gewerbliche Zweck im Gesamtzusammenhang nicht überwiegt (inhaltlich
    entsprechend `Verbraucherrechte` `.erwg17NichtUeberwiegend` / `.eughYYYNichtUeberwiegend`). -/
def istVerbraucher (rf : Rechtsform) (zweck : Handlungszweck) : Ergebnis :=
  match rf with
  | .juristischePersonPrivat | .juristischePersonOeffentlich => .nein
  | .natuerlichePerson =>
    match zweck with
    | .reinPrivat => .ja
    | .gemischtGewerblichGeringfuegig => .ja
    | .gemischtGewerblichNichtUeberwiegend => .ja
    | .gemischtGewerblichUeberwiegend => .nein
    | .gemischtSchwerpunktUnklar => .offen
    | .reinGewerblich => .nein

/-- Externer Vergleichsmaßstab aus dem europäischen Zivilprozessrecht (Brüssel-Ia-VO Art. 17 Abs. 1
    / EuGVÜ, EuGH Rs. C-464/01 *Gruber*): anders als der für Art. 2 Buchst. b RL 93/13/EWG
    verbindliche *YYY*-Maßstab (`istVerbraucher`) schließt *Gruber* die Verbrauchereigenschaft bei
    gemischtem Zweck aus, sobald der gewerbliche Anteil nicht ganz untergeordnet/geringfügig ist.
    Dient ausschließlich dem rechtsaktübergreifenden Vergleich gegenüber der Brüssel-Ia-VO (vgl.
    `EuLawLean.BruesselIa.art17_gruber_vs_erwg17_dual_use_divergenz` und
    `EuLawLean.Verbraucherrechte.art2_verbraucher_und_dual_use_lesarten`), **nicht** als
    gleichrangige Auslegungslesart innerhalb der RL 93/13/EWG. -/
def istVerbraucherBruesselIaGruberVergleich (rf : Rechtsform) (zweck : Handlungszweck) :
    Ergebnis :=
  match rf with
  | .juristischePersonPrivat | .juristischePersonOeffentlich => .nein
  | .natuerlichePerson =>
    match zweck with
    | .reinPrivat => .ja
    | .gemischtGewerblichGeringfuegig => .ja
    | .gemischtGewerblichNichtUeberwiegend => .nein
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
  /-- Klausel gibt eine dispositive Rechtsvorschrift wieder, die nach dem Gesetz **für die
      betreffende Vertragskategorie** gilt, sofern die Parteien nichts anderes vereinbart haben
      (Trennfall zwischen Wortlaut „bindend“ in Art. 1 Abs. 2 und ErwG 13 / EuGH *RWE Vertrieb*
      C-92/11 Rn. 26). -/
  | dispositiveRechtsvorschrift
  /-- Klausel übernimmt eine dispositive nationale Rechtsvorschrift, die gesetzlich für eine
      **andere** Vertragskategorie vorgesehen ist (EuGH Rs. C-92/11 *RWE Vertrieb*, Tenor 1:
      eine solche Übernahme wird **nicht** durch Art. 1 Abs. 2 freigestellt!). -/
  | dispositiveRechtsvorschriftAndererVertragstyp
  /-- Klausel beruht auf Bestimmungen oder Grundsätzen eines internationalen Übereinkommens, bei
      dem die Mitgliedstaaten oder die Union Vertragsparteien sind (Art. 1 Abs. 2). -/
  | internationalesUebereinkommen
  /-- Es ist sachverhaltlich oder rechtlich ungeklärt, ob die Klausel auf einer solchen
      Vorschrift beruht. -/
  | unklar
deriving DecidableEq, Repr

/-- Lesart zum Begriff „bindende Rechtsvorschriften“ in Art. 1 Abs. 2 im Verhältnis zu ErwG 13. -/
inductive LesartBindendeVorschriften where
  /-- Verbindliche Standardlesart nach ErwG 13 und ständiger EuGH-Rechtsprechung (u. a.
      Rs. C-92/11 *RWE Vertrieb* Rn. 26 und Tenor 1, Rs. C-34/13 *Kušionová*): umfasst neben
      zwingendem Recht auch das für die betreffende Vertragskategorie geltende dispositive
      Gesetzesrecht (nicht jedoch die Übernahme dispositiven Rechts einer anderen
      Vertragskategorie). -/
  | inklDispositivErwG13EuGH
  /-- Vom EuGH (*RWE Vertrieb* Rn. 26) verworfene enge Wortlautlesart des deutschen Ausdrucks
      „bindende Rechtsvorschriften“ (nur zwingendes Recht, *ius cogens*). -/
  | nurZwingendWortlaut
deriving DecidableEq, Repr

/-- Art. 1 Abs. 2: Unterliegt die Vertragsklausel der Bereichsausnahme (d. h. sie unterliegt
    **nicht** den Bestimmungen der Richtlinie)?
    Gibt die Klausel lediglich eine dispositive Vorschrift wieder, die gesetzlich für eine
    **andere** Vertragskategorie gilt, greift Art. 1 Abs. 2 nach EuGH Rs. C-92/11 (*RWE Vertrieb*,
    Tenor 1) unter keiner Lesart (`.nein`). -/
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
  | .dispositiveRechtsvorschriftAndererVertragstyp => .nein
  | .unklar => .offen

/-- Maßgeblicher zeitlicher Anknüpfungspunkt für Art. 10 Abs. 1 UAbs. 2 unter Berücksichtigung
    späterer EU-Beitritte (vgl. EuGH Rs. C-302/04 *Ynos*):
    * `altmitgliedstaat1994`: Mitgliedstaat mit Umsetzungsstichtag 31. Dezember 1994
      (`abschlussdatum > 19941231`).
    * `beitrittsmitgliedstaat beitrittsdatum`: später beigetretener Mitgliedstaat (z. B. Polen /
      Ungarn ab `20040501`, Kroatien ab `20130701`), für den die Richtlinie erst für ab dem
      Beitrittsdatum geschlossene Verträge gilt (`abschlussdatum ≥ beitrittsdatum` und
      `abschlussdatum > 19941231`).
    * `mitgliedstaatUnbekannt`: bei ungenanntem Mitgliedstaat sind Verträge bis zum
      31. Dezember 1994 stets ausgeschlossen (`.nein`), während für spätere Verträge ohne Kenntnis
      eines etwaigen späteren Beitrittsdatums keine universelle Bejahung möglich ist (`.offen`). -/
inductive ZeitlicherStichtagArt10 where
  | altmitgliedstaat1994
  | beitrittsmitgliedstaat (beitrittsdatum : DatumZahl)
  | mitgliedstaatUnbekannt
deriving DecidableEq, Repr

/-- Art. 10 Abs. 1 UAbs. 2 i. V. m. EU-Beitrittsstichtagen: Zeitliche Anwendbarkeit für Verträge,
    die **nach dem 31. Dezember 1994** (`abschlussdatum > 19941231`) und — bei später
    beigetretenen Mitgliedstaaten — ab dem jeweiligen Beitrittsdatum abgeschlossen wurden. -/
def zeitlichAnwendbarArt10 (stichtag : ZeitlicherStichtagArt10) (abschlussdatum : DatumZahl) :
    Ergebnis :=
  if abschlussdatum ≤ stichtagAltvertraege then
    .nein
  else
    match stichtag with
    | .altmitgliedstaat1994 => .ja
    | .beitrittsmitgliedstaat beitrittsdatum => vonBool (abschlussdatum ≥ beitrittsdatum)
    | .mitgliedstaatUnbekannt => .offen

/-- Sachverhalt zur **klauselbezogenen** Prüfung des Anwendungsbereichs der RL 93/13/EWG
    (Art. 1 Abs. 1–2, Art. 2 Buchst. b–c, Art. 10 Abs. 1). -/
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
  /-- Gesetzliche/völkerrechtliche Grundlage der **konkret geprüften Klausel** (Art. 1 Abs. 2). -/
  rechtsgrundlageKlausel : RechtsgrundlageKlausel
  /-- Maßgeblicher zeitlicher Stichtag des betreffenden Mitgliedstaats (Art. 10 Abs. 1 / Beitritt). -/
  zeitlicherStichtag : ZeitlicherStichtagArt10
  /-- Abschlussdatum des Vertrags (`JJJJMMTT`, Art. 10 Abs. 1 UAbs. 2). -/
  abschlussdatum : DatumZahl
deriving DecidableEq, Repr

/-- Klauselbezogene Gesamtprüfung: Unterliegt die **konkret geprüfte Vertragsklausel** dem
    Anwendungsbereich der RL 93/13/EWG (Art. 1 Abs. 1–2, Art. 2 Buchst. b–c, Art. 10 Abs. 1)?
    Die Prüfung erfolgt bewusst **klauselbezogen** (nicht pauschal für den gesamten Vertrag), da
    die Bereichsausnahme des Art. 1 Abs. 2 einzelne Vertragsklauseln erfasst, während andere
    Klauseln desselben Vertrags der Richtlinie unterliegen können. -/
def richtlinieAnwendbar (lBind : LesartBindendeVorschriften) (s : GeltungSachverhalt) : Ergebnis :=
  let zeitlich := zeitlichAnwendbarArt10 s.zeitlicherStichtag s.abschlussdatum
  if zeitlich == .nein then
    .nein
  else if !vertragsbereichErfasst s.vertragsbereich then
    .nein
  else
    let verbraucher := istVerbraucher s.rechtsformKunde s.zweckKunde
    let gewerbetreibender := istGewerbetreibender s.rechtsformAnbieter s.anbieterHandeltGewerblich
    let ausnahme := klauselAusgenommenArt1Abs2 lBind s.rechtsgrundlageKlausel
    if verbraucher == .nein || gewerbetreibender == .nein || ausnahme == .ja then
      .nein
    else if zeitlich == .ja && verbraucher == .ja && gewerbetreibender == .ja && ausnahme == .nein then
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
    * `.ja`, wenn sie im Voraus abgefasst wurde und der Verbraucher keinen Einfluss auf ihren Inhalt
      nehmen konnte (UAbs. 1) oder wenn der Gewerbetreibende bei einer behaupteten Einzelaushandlung
      einer Standardvertragsklausel beweisfällig bleibt (UAbs. 3).
    * `.nein`, wenn der Verbraucher tatsächlich Einfluss auf den Inhalt der Klausel nehmen konnte
      oder der Beweis der Einzelaushandlung erbracht wurde.
    * `.offen`, wenn die erforderlichen Tatsachen nicht festgestellt sind — insbesondere auch dann,
      wenn die Klausel zwar **nicht** im Voraus abgefasst wurde (`imVorausAbgefasst = some false`),
      der Verbraucher aber gleichwohl keinen Einfluss auf ihren Inhalt nehmen konnte (oder dies
      ungeklärt ist): denn Art. 3 Abs. 2 UAbs. 1 („immer dann …, wenn“) formuliert eine
      **hinreichende**, keine notwendige Bedingung für das Nicht-Aushandeln. -/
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
    | _, some true => .nein
    | _, _ => .offen

/-- Art. 3 Abs. 2 UAbs. 2 i. V. m. UAbs. 1 und 3: Unterliegt eine **übrige Klausel** trotz
    Einzelaushandlung bestimmter Elemente oder einer einzelnen anderen Klausel dem Art. 3?
    * Ist der Vertrag nach der Gesamtwertung dennoch ein vorformulierter Standardvertrag
      (`some true`), schließt die Einzelaushandlung einzelner Elemente die Anwendung des Art. 3 auf
      den übrigen Vertrag **nicht** aus (`.ja`, sofern nicht gerade auch diese konkrete übrige
      Klausel nachweislich einzeln ausgehandelt wurde bzw. der Verbraucher Einfluss auf sie nehmen
      konnte).
    * Ergibt die Gesamtwertung dagegen **keinen** vorformulierten Standardvertrag (`some false`)
      oder ist sie ungeklärt (`none`), folgt daraus **kein** pauschaler Ausschluss (`.nein`) der
      übrigen Klauseln (kein Umkehrschluss aus Art. 3 Abs. 2 UAbs. 2!): jede übrige Klausel ist
      vielmehr klauselbezogen nach Art. 3 Abs. 2 UAbs. 1 und 3 (`istNichtImEinzelnenAusgehandelt`)
      zu prüfen (und bleibt ohne Einzelangaben `.offen`). -/
def restvertragUnterliegtArt3
    (gesamtwertungVorformulierterStandardvertrag : Option Bool)
    (uebrigeKlausel : Option AushandlungsSachverhalt) : Ergebnis :=
  match gesamtwertungVorformulierterStandardvertrag with
  | some true =>
    match uebrigeKlausel with
    | none => .ja
    | some k =>
      if k.gewerbetreibenderBehauptetEinzelaushandlung then
        match k.beweisEinzelaushandlungErbracht with
        | some true => .nein
        | some false => .ja
        | none => .offen
      else
        match k.verbraucherKonnteEinflussNehmen with
        | some true => .nein
        | _ => .ja
  | some false | none =>
    match uebrigeKlausel with
    | some k => istNichtImEinzelnenAusgehandelt k
    | none => .offen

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
    * Nach gefestigter EuGH-Rechtsprechung (insbesondere Rs. C-26/13 *Kásler*) erfordert das
      Transparenzgebot des Art. 4 Abs. 2 **materielle Transparenz**: es genügt nicht die bloß
      formale und grammatikalische Verständlichkeit; ein normal informierter, angemessen
      aufmerksamer und verständiger Durchschnittsverbraucher muss die wirtschaftlichen Folgen der
      Klausel für sich abschätzen können.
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

/-- Art. 10 Abs. 1 UAbs. 2 i. V. m. EU-Beitrittsstichtagen:
    * Für Altmitgliedstaaten beidseitiger Stichtagsgrenzwert am 31. Dezember 1994 (`19941231` →
      `.nein`, `19950101` → `.ja`).
    * Für später beigetretene Mitgliedstaaten (z. B. Polen / Ungarn ab `20040501`, EuGH *Ynos*
      C-302/04) sind Verträge vor dem Beitrittsdatum (`20000101`, `20040430`) nicht erfasst
      (`.nein`), Verträge ab dem Beitrittsdatum (`20040501`) hingegen erfasst (`.ja`).
    * Bei unbekanntem Mitgliedstaat sind Verträge bis `19941231` stets ausgeschlossen (`.nein`),
      während Verträge danach (z. B. `20000101`) ehrlich `.offen` bleiben. -/
theorem art10_1_stichtag_grenzwerte :
    zeitlichAnwendbarArt10 .altmitgliedstaat1994 19941231 = .nein ∧
    zeitlichAnwendbarArt10 .altmitgliedstaat1994 19950101 = .ja ∧
    zeitlichAnwendbarArt10 (.beitrittsmitgliedstaat 20040501) 20000101 = .nein ∧
    zeitlichAnwendbarArt10 (.beitrittsmitgliedstaat 20040501) 20040430 = .nein ∧
    zeitlichAnwendbarArt10 (.beitrittsmitgliedstaat 20040501) 20040501 = .ja ∧
    zeitlichAnwendbarArt10 .mitgliedstaatUnbekannt 19941231 = .nein ∧
    zeitlichAnwendbarArt10 .mitgliedstaatUnbekannt 20000101 = .offen := by
  decide

/-- Art. 2 Buchst. b: Juristische Personen (privat oder öffentlich-rechtlich) sind unter keinem
    Handlungszweck Verbraucher (weder nach Art. 2 Buchst. b RL 93/13/EWG noch im Brüssel-Ia-
    Vergleichsmaßstab). -/
theorem art2_b_juristische_person_nie_verbraucher (z : Handlungszweck) :
    istVerbraucher .juristischePersonPrivat z = .nein ∧
    istVerbraucher .juristischePersonOeffentlich z = .nein ∧
    istVerbraucherBruesselIaGruberVergleich .juristischePersonPrivat z = .nein ∧
    istVerbraucherBruesselIaGruberVergleich .juristischePersonOeffentlich z = .nein := by
  cases z <;> decide

/-- Art. 2 Buchst. b RL 93/13/EWG (EuGH *YYY* C-570/21 Rn. 51) im Vergleich zum externen
    Brüssel-Ia-Maßstab (EuGH *Gruber* C-464/01, vgl.
    `EuLawLean.BruesselIa.art17_gruber_vs_erwg17_dual_use_divergenz` und
    `EuLawLean.Verbraucherrechte.art2_verbraucher_und_dual_use_lesarten`):
    Bei einem nicht überwiegenden gewerblichen Zweck bejaht der für RL 93/13/EWG verbindliche
    *YYY*-Maßstab (`istVerbraucher`) die Verbrauchereigenschaft (`.ja`), während der externe
    Brüssel-Ia-Vergleichsmaßstab (`istVerbraucherBruesselIaGruberVergleich`) sie verneint
    (`.nein`); Übereinstimmung in den Randfällen und Ehrlichkeit (`.offen`) bei unklarem
    Schwerpunkt. -/
theorem art2_b_dualUse_yyy_vs_bruesselIa_gruber :
    istVerbraucher .natuerlichePerson .gemischtGewerblichNichtUeberwiegend = .ja ∧
    istVerbraucherBruesselIaGruberVergleich .natuerlichePerson .gemischtGewerblichNichtUeberwiegend = .nein ∧
    istVerbraucher .natuerlichePerson .gemischtGewerblichGeringfuegig = .ja ∧
    istVerbraucherBruesselIaGruberVergleich .natuerlichePerson .gemischtGewerblichGeringfuegig = .ja ∧
    istVerbraucher .natuerlichePerson .gemischtGewerblichUeberwiegend = .nein ∧
    istVerbraucherBruesselIaGruberVergleich .natuerlichePerson .gemischtGewerblichUeberwiegend = .nein ∧
    istVerbraucher .natuerlichePerson .gemischtSchwerpunktUnklar = .offen ∧
    istVerbraucherBruesselIaGruberVergleich .natuerlichePerson .gemischtSchwerpunktUnklar = .offen := by
  decide

/-- Art. 2 Buchst. c: Auch eine juristische Person des öffentlichen Rechts ist Gewerbetreibender,
    sofern sie im Rahmen einer gewerblichen oder beruflichen Tätigkeit handelt. -/
theorem art2_c_oeffentlich_rechtlicher_gewerbetreibender :
    istGewerbetreibender .juristischePersonOeffentlich (some true) = .ja ∧
    istGewerbetreibender .juristischePersonOeffentlich (some false) = .nein ∧
    istGewerbetreibender .juristischePersonOeffentlich none = .offen := by
  decide

/-- Art. 1 Abs. 2 vs. ErwG 13 und EuGH *RWE Vertrieb* (C-92/11 Rn. 26 und Tenor 1):
    * Exakte Lesartendivergenz bei dispositivem Gesetzesrecht der **betreffenden**
      Vertragskategorie — unter der verbindlichen EuGH- und ErwG-13-Lesart ausgenommen (`.ja`), unter
      der vom EuGH verworfenen engen Wortlautlesart von „bindend“ dagegen nicht (`.nein`).
    * Übernimmt eine Klausel dagegen eine dispositive Vorschrift, die gesetzlich für eine
      **andere** Vertragskategorie gilt (*RWE Vertrieb* Tenor 1), greift die Bereichsausnahme unter
      **keiner** Lesart (`.nein`). -/
theorem art1_2_dispositives_recht_lesarten_divergenz :
    klauselAusgenommenArt1Abs2 .inklDispositivErwG13EuGH .dispositiveRechtsvorschrift = .ja ∧
    klauselAusgenommenArt1Abs2 .nurZwingendWortlaut .dispositiveRechtsvorschrift = .nein ∧
    klauselAusgenommenArt1Abs2 .inklDispositivErwG13EuGH .dispositiveRechtsvorschriftAndererVertragstyp = .nein ∧
    klauselAusgenommenArt1Abs2 .nurZwingendWortlaut .dispositiveRechtsvorschriftAndererVertragstyp = .nein ∧
    klauselAusgenommenArt1Abs2 .inklDispositivErwG13EuGH .zwingendeRechtsvorschrift = .ja ∧
    klauselAusgenommenArt1Abs2 .nurZwingendWortlaut .zwingendeRechtsvorschrift = .ja ∧
    klauselAusgenommenArt1Abs2 .inklDispositivErwG13EuGH .internationalesUebereinkommen = .ja ∧
    klauselAusgenommenArt1Abs2 .inklDispositivErwG13EuGH .keineGesetzlicheGrundlage = .nein ∧
    klauselAusgenommenArt1Abs2 .inklDispositivErwG13EuGH .unklar = .offen := by
  decide

/-- Nicht-Leerheit von `richtlinieAnwendbar`: Auslösefall, Altvertrags- und Beitritts-Grenzfall,
    ErwG-10-Ausschluss, Art.-1-Abs.-2-Ausschluss einschließlich *RWE Vertrieb* Tenor 1 (dispositives
    Recht einer anderen Vertragskategorie bleibt voll kontrollfähig!) und offene Fälle. -/
theorem richtlinieAnwendbar_beispiele_und_grenzen :
    let basis : GeltungSachverhalt :=
      ⟨.natuerlichePerson, .reinPrivat, .juristischePersonPrivat, some true,
       .allgemeinerVerbrauchervertrag, .keineGesetzlicheGrundlage,
       .altmitgliedstaat1994, 19950101⟩
    richtlinieAnwendbar .inklDispositivErwG13EuGH basis = .ja ∧
    richtlinieAnwendbar .inklDispositivErwG13EuGH
      { basis with abschlussdatum := 19941231 } = .nein ∧
    richtlinieAnwendbar .inklDispositivErwG13EuGH
      { basis with zeitlicherStichtag := .beitrittsmitgliedstaat 20040501,
                   abschlussdatum := 20000101 } = .nein ∧
    richtlinieAnwendbar .inklDispositivErwG13EuGH
      { basis with zeitlicherStichtag := .mitgliedstaatUnbekannt,
                   abschlussdatum := 20000101 } = .offen ∧
    richtlinieAnwendbar .inklDispositivErwG13EuGH
      { basis with vertragsbereich := .arbeitsvertrag } = .nein ∧
    richtlinieAnwendbar .inklDispositivErwG13EuGH
      { basis with rechtsgrundlageKlausel := .dispositiveRechtsvorschrift } = .nein ∧
    richtlinieAnwendbar .nurZwingendWortlaut
      { basis with rechtsgrundlageKlausel := .dispositiveRechtsvorschrift } = .ja ∧
    richtlinieAnwendbar .inklDispositivErwG13EuGH
      { basis with rechtsgrundlageKlausel := .dispositiveRechtsvorschriftAndererVertragstyp } = .ja ∧
    richtlinieAnwendbar .inklDispositivErwG13EuGH
      { basis with anbieterHandeltGewerblich := none } = .offen := by
  decide

/-- Art. 3 Abs. 2:
    * UAbs. 1: Vorformulierung ohne Einflussnahme genügt (`.ja`), Einflussnahme schließt aus
      (`.nein`), fehlende Vorformulierung ohne Einflussnahme ist hingegen nicht per se ausgehandelt
      (`.offen`, da UAbs. 1 nur eine hinreichende Bedingung formuliert).
    * UAbs. 3: Beweislast des Gewerbetreibenden bei behaupteter Einzelaushandlung.
    * UAbs. 2: Fortgeltung für den Restvertrag bei Gesamtwertung als Standardvertrag (`.ja`); bei
      Verneinung der Gesamtwertung (`some false`) folgt **kein** pauschaler Ausschluss (`.offen`
      ohne Einzelangaben bzw. klauselbezogene Prüfung nach UAbs. 1!). -/
theorem art3_2_aushandlung_beweislast_und_restvertrag :
    istNichtImEinzelnenAusgehandelt ⟨some true, some false, false, none⟩ = .ja ∧
    istNichtImEinzelnenAusgehandelt ⟨some true, some true, false, none⟩ = .nein ∧
    istNichtImEinzelnenAusgehandelt ⟨some false, some false, false, none⟩ = .offen ∧
    istNichtImEinzelnenAusgehandelt ⟨some true, none, true, some false⟩ = .ja ∧
    istNichtImEinzelnenAusgehandelt ⟨some true, none, true, some true⟩ = .nein ∧
    istNichtImEinzelnenAusgehandelt ⟨some true, none, true, none⟩ = .offen ∧
    beweislastBeimGewerbetreibenden (some true) true = .ja ∧
    beweislastBeimGewerbetreibenden (some true) false = .nein ∧
    restvertragUnterliegtArt3 (some true) none = .ja ∧
    restvertragUnterliegtArt3 (some false) none = .offen ∧
    restvertragUnterliegtArt3 (some false) (some ⟨some true, some false, false, none⟩) = .ja ∧
    restvertragUnterliegtArt3 (some false) (some ⟨some false, some true, false, none⟩) = .nein ∧
    restvertragUnterliegtArt3 (some true) (some ⟨some true, none, true, some true⟩) = .nein ∧
    restvertragUnterliegtArt3 none none = .offen := by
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
