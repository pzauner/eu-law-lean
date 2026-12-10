import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Rom II: Anwendungsbereich, zeitliche Geltung, universelle Anwendung und allgemeine Deliktsregel (Art. 1–4, 23, 30–32 VO (EG) Nr. 864/2007)

Fassung: Erstfassung im Amtsblatt ABl. L 199 vom 31. 7. 2007, S. 40 (`32007R0864`) der
Verordnung (EG) Nr. 864/2007 des Europäischen Parlaments und des Rates vom 11. Juli 2007 über
das auf außervertragliche Schuldverhältnisse anzuwendende Recht („Rom II“).

Modelliert:
* Art. 1 Abs. 1–4 und Art. 2 Abs. 2–3: sachlicher Anwendungsbereich (außervertragliche
  Schuldverhältnisse einschließlich wahrscheinlicher Schäden in Zivil- und Handelssachen mit
  Auslandsbezug; Ausschluss von Steuer-, Zoll- und Verwaltungssachen sowie „acta iure imperii“),
  alle sieben Bereichsausnahmen nach Art. 1 Abs. 2 Buchst. a bis g — insbesondere der vollständige
  Ausschluss der Verletzung der Privatsphäre und der Persönlichkeitsrechte einschließlich der
  Verleumdung (Buchst. g) trotz des Prüfauftrags in Art. 30 Abs. 2 —, Ausschluss von Beweis und
  Verfahren (Abs. 3, unbeschadet Art. 21 und 22) sowie der Dänemark-Ausschluss (Abs. 4, ErwG 40).
* Art. 3: universelle Anwendung (*loi uniforme*) — das nach der Verordnung bezeichnete Recht ist
  auch dann anzuwenden, wenn es das Recht eines Drittstaats oder Dänemarks ist.
* Art. 31 und Art. 32 (i. V. m. Art. 30 Abs. 1 und Art. 254 Abs. 1 EGV): zeitlicher
  Anwendungsbereich mit expliziter Gegenüberstellung zweier Lesarten für das Übergangsfenster
  zwischen Inkrafttreten (20. August 2007, 20. Tag nach Veröffentlichung im ABl. L 199 vom
  31. 7. 2007) und Geltungsbeginn (11. Januar 2009; Art. 29 ab 11. Juli 2008).
* Art. 4 Abs. 1–3: allgemeine Kollisionsnorm für unerlaubte Handlungen — Erfolgsortprinzip
  (*lex loci damni*, Abs. 1, ausdrücklich unabhängig vom Handlungsort und indirekten
  Schadensfolgen), Vorrang des gemeinsamen gewöhnlichen Aufenthalts zum Zeitpunkt des
  Schadenseintritts (Abs. 2) sowie Ausweichklausel bei offensichtlich engerer Verbindung mit
  einem anderen Staat (Abs. 3, über `Option Bool` ehrlich `.offen` bei ungeklärter Wertung).
* Art. 23 Abs. 1–2: Bestimmung des gewöhnlichen Aufenthalts juristischer Personen
  (Hauptverwaltung vs. Betrieb einer Zweigniederlassung, Agentur oder sonstigen Niederlassung)
  sowie beruflich tätiger natürlicher Personen (Hauptniederlassung).

Lesarten:
* `LesartZeitlicheGeltung` zu Art. 31 vs. Art. 32:
  - `LesartZeitlicheGeltung.wortlautArt31NachInkrafttreten`: folgt dem isolierten Wortlaut des
    Art. 31 („schadensbegründende Ereignisse …, die nach ihrem Inkrafttreten eintreten“ — mangels
    ausdrücklicher Inkrafttretensklausel nach Art. 254 Abs. 1 EGV am 20. August 2007,
    `20070820`, vgl. auch die Vierjahresfrist „20. August 2011“ in Art. 30 Abs. 1) in Verbindung
    mit dem Anwendungsbeginn ab dem 11. Januar 2009 (`20090111`) in Art. 32.
  - `LesartZeitlicheGeltung.eughHomawoo`: folgt der gefestigten Auslegung des EuGH im Urteil
    *Homawoo* (Rs. C-412/10, 17. November 2011), wonach Art. 31 und Art. 32 gemeinsam dahin
    auszulegen sind, dass die Verordnung erst für schadensbegründende Ereignisse ab dem
    11. Januar 2009 (`20090111`) gilt.

Nicht modelliert:
* Autonome Abgrenzung zwischen vertraglichen (Rom I) und außervertraglichen Schuldverhältnissen
  sowie Qualifikation als Zivil- und Handelssache im Grenzbereich zu „acta iure imperii“
  (werden als Eingabeparameter übergeben).
* Gewöhnlicher Aufenthalt von Privatpersonen außerhalb beruflicher Tätigkeit (Art. 23 regelt
  nur juristische Personen und beruflich tätige natürliche Personen).
* Besondere Kollisionsnormen in anderen Unionsrechtsakten (Art. 27) und vorrangige bestehende
  internationale Übereinkommen (Art. 28, etwa Haager Straßenverkehrsübereinkommen 1971 und
  Haager Produkthaftungsübereinkommen 1973) sowie interlokale Kollisionen innerhalb eines
  Mitgliedstaats (Art. 25 Abs. 2).
* Einzelheiten des Geltungsbereichs des anwendbaren Rechts (Art. 15), gesetzlicher
  Forderungsübergang (Art. 19), mehrfache Haftung (Art. 20) sowie Form und Beweis (Art. 21–22).
-/

namespace EuLawLean.RomII

open EuLawLean

/-- Verordnung (EG) Nr. 864/2007 („Rom II“). -/
def romIIVO : Rechtsakt where
  celex := "32007R0864"
  kurz := "Rom-II-VO"
  titel := "Verordnung (EG) Nr. 864/2007 über das auf außervertragliche Schuldverhältnisse anzuwendende Recht („Rom II“)"
  fassung := "Erstfassung ABl. L 199 vom 31. 7. 2007, S. 40"

/-- Kalenderstichtag als JJJJMMTT-Zahl für Stichtagsvergleiche innerhalb des Rom-II-Pakets. -/
abbrev DatumZahl := Nat

/-! ## Wörtliche Zitate (`32007R0864`) -/

def erwg17 : Zitat := zitat "32007R0864" "ErwG 17"
  "Das anzuwendende Recht sollte das Recht des Staates sein, in dem der Schaden eintritt, und \
  zwar unabhängig von dem Staat oder den Staaten, in dem bzw. denen die indirekten Folgen \
  auftreten könnten. Daher sollte auch bei Personen- oder Sachschäden als Staat, in dem der \
  Schaden eintritt, der Staat gelten, in dem der Personen- oder Sachschaden tatsächlich \
  eingetreten ist."

def erwg40 : Zitat := zitat "32007R0864" "ErwG 40"
  "Gemäß den Artikeln 1 und 2 des dem Vertrag über die Europäische Union und dem Vertrag zur \
  Gründung der Europäischen Gemeinschaft beigefügten Protokolls über die Position Dänemarks \
  beteiligt sich Dänemark nicht an der Annahme dieser Verordnung, die für Dänemark nicht bindend \
  oder anwendbar ist"

def art1_1 : Zitat := zitat "32007R0864" "Art. 1 Abs. 1"
  "Diese Verordnung gilt für außervertragliche Schuldverhältnisse in Zivil- und Handelssachen, \
  die eine Verbindung zum Recht verschiedener Staaten aufweisen. Sie gilt insbesondere nicht für \
  Steuer- und Zollsachen, verwaltungsrechtliche Angelegenheiten oder die Haftung des Staates \
  für Handlungen oder Unterlassungen im Rahmen der Ausübung hoheitlicher Rechte („acta iure \
  imperii“)."

def art1_2_a : Zitat := zitat "32007R0864" "Art. 1 Abs. 2 Buchst. a"
  "außervertragliche Schuldverhältnisse aus einem Familienverhältnis oder aus Verhältnissen, die \
  nach dem auf diese Verhältnisse anzuwendenden Recht vergleichbare Wirkungen entfalten, \
  einschließlich der Unterhaltspflichten;"

def art1_2_b : Zitat := zitat "32007R0864" "Art. 1 Abs. 2 Buchst. b"
  "außervertragliche Schuldverhältnisse aus ehelichen Güterständen, aus Güterständen aufgrund \
  von Verhältnissen, die nach dem auf diese Verhältnisse anzuwendenden Recht mit der Ehe \
  vergleichbare Wirkungen entfalten, und aus Testamenten und Erbrecht;"

def art1_2_c : Zitat := zitat "32007R0864" "Art. 1 Abs. 2 Buchst. c"
  "außervertragliche Schuldverhältnisse aus Wechseln, Schecks, Eigenwechseln und anderen \
  handelbaren Wertpapieren, sofern die Verpflichtungen aus diesen anderen Wertpapieren aus \
  deren Handelbarkeit entstehen;"

def art1_2_d : Zitat := zitat "32007R0864" "Art. 1 Abs. 2 Buchst. d"
  "außervertragliche Schuldverhältnisse, die sich aus dem Gesellschaftsrecht, dem Vereinsrecht \
  und dem Recht der juristischen Personen ergeben, wie die Errichtung durch Eintragung oder auf \
  andere Weise, die Rechts- und Handlungsfähigkeit, die innere Verfassung und die Auflösung von \
  Gesellschaften, Vereinen und juristischen Personen, die persönliche Haftung der Gesellschafter \
  und der Organe für die Verbindlichkeiten einer Gesellschaft, eines Vereins oder einer \
  juristischen Person sowie die persönliche Haftung der Rechnungsprüfer gegenüber einer \
  Gesellschaft oder ihren Gesellschaftern bei der Pflichtprüfung der Rechnungslegungsunterlagen;"

def art1_2_e : Zitat := zitat "32007R0864" "Art. 1 Abs. 2 Buchst. e"
  "außervertragliche Schuldverhältnisse aus den Beziehungen zwischen den Verfügenden, den \
  Treuhändern und den Begünstigten eines durch Rechtsgeschäft errichteten „Trusts“;"

def art1_2_f : Zitat := zitat "32007R0864" "Art. 1 Abs. 2 Buchst. f"
  "außervertragliche Schuldverhältnisse, die sich aus Schäden durch Kernenergie ergeben;"

def art1_2_g : Zitat := zitat "32007R0864" "Art. 1 Abs. 2 Buchst. g"
  "außervertragliche Schuldverhältnisse aus der Verletzung der Privatsphäre oder der \
  Persönlichkeitsrechte, einschließlich der Verleumdung."

def art1_3 : Zitat := zitat "32007R0864" "Art. 1 Abs. 3"
  "Diese Verordnung gilt unbeschadet der Artikel 21 und 22 nicht für den Beweis und das \
  Verfahren."

def art1_4 : Zitat := zitat "32007R0864" "Art. 1 Abs. 4"
  "Im Sinne dieser Verordnung bezeichnet der Begriff „Mitgliedstaat“ jeden Mitgliedstaat mit \
  Ausnahme Dänemarks."

def art2_2 : Zitat := zitat "32007R0864" "Art. 2 Abs. 2"
  "Diese Verordnung gilt auch für außervertragliche Schuldverhältnisse, deren Entstehen \
  wahrscheinlich ist."

def art3 : Zitat := zitat "32007R0864" "Art. 3"
  "Das nach dieser Verordnung bezeichnete Recht ist auch dann anzuwenden, wenn es nicht das \
  Recht eines Mitgliedstaats ist."

def art4_1 : Zitat := zitat "32007R0864" "Art. 4 Abs. 1"
  "Soweit in dieser Verordnung nichts anderes vorgesehen ist, ist auf ein außervertragliches \
  Schuldverhältnis aus unerlaubter Handlung das Recht des Staates anzuwenden, in dem der \
  Schaden eintritt, unabhängig davon, in welchem Staat das schadensbegründende Ereignis oder \
  indirekte Schadensfolgen eingetreten sind."

def art4_2 : Zitat := zitat "32007R0864" "Art. 4 Abs. 2"
  "Haben jedoch die Person, deren Haftung geltend gemacht wird, und die Person, die geschädigt \
  wurde, zum Zeitpunkt des Schadenseintritts ihren gewöhnlichen Aufenthalt in demselben Staat, \
  so unterliegt die unerlaubte Handlung dem Recht dieses Staates."

def art4_3 : Zitat := zitat "32007R0864" "Art. 4 Abs. 3"
  "Ergibt sich aus der Gesamtheit der Umstände, dass die unerlaubte Handlung eine offensichtlich \
  engere Verbindung mit einem anderen als dem in den Absätzen 1 oder 2 bezeichneten Staat \
  aufweist, so ist das Recht dieses anderen Staates anzuwenden. Eine offensichtlich engere \
  Verbindung mit einem anderen Staat könnte sich insbesondere aus einem bereits bestehenden \
  Rechtsverhältnis zwischen den Parteien — wie einem Vertrag — ergeben, das mit der \
  betreffenden unerlaubten Handlung in enger Verbindung steht."

def art23_1 : Zitat := zitat "32007R0864" "Art. 23 Abs. 1"
  "Für die Zwecke dieser Verordnung ist der Ort des gewöhnlichen Aufenthalts von Gesellschaften, \
  Vereinen und juristischen Personen der Ort ihrer Hauptverwaltung. Wenn jedoch das \
  schadensbegründende Ereignis oder der Schaden aus dem Betrieb einer Zweigniederlassung, einer \
  Agentur oder einer sonstigen Niederlassung herrührt, steht dem Ort des gewöhnlichen \
  Aufenthalts der Ort gleich, an dem sich diese Zweigniederlassung, Agentur oder sonstige \
  Niederlassung befindet."

def art23_2 : Zitat := zitat "32007R0864" "Art. 23 Abs. 2"
  "Im Sinne dieser Verordnung ist der gewöhnliche Aufenthalt einer natürlichen Person, die im \
  Rahmen der Ausübung ihrer beruflichen Tätigkeit handelt, der Ort ihrer Hauptniederlassung."

def art30_1 : Zitat := zitat "32007R0864" "Art. 30 Abs. 1"
  "Die Kommission legt dem Europäischen Parlament, dem Rat und dem Europäischen Wirtschafts- \
  und Sozialausschuss bis spätestens 20. August 2011 einen Bericht über die Anwendung dieser \
  Verordnung vor."

def art30_2 : Zitat := zitat "32007R0864" "Art. 30 Abs. 2"
  "Die Kommission legt dem Europäischen Parlament, dem Rat und dem Europäischen Wirtschafts- \
  und Sozialausschuss bis spätestens 31. Dezember 2008 eine Untersuchung zum Bereich des auf \
  außervertragliche Schuldverhältnisse aus der Verletzung der Privatsphäre oder der \
  Persönlichkeitsrechte anzuwendenden Rechts vor, wobei die Regeln über die Pressefreiheit und \
  die Meinungsfreiheit in den Medien sowie die kollisionsrechtlichen Aspekte im Zusammenhang \
  mit der Richtlinie 95/46/EG des Europäischen Parlaments und des Rates vom 24. Oktober 1995 zum \
  Schutz natürlicher Personen bei der Verarbeitung personenbezogener Daten und zum freien \
  Datenverkehr (7) zu berücksichtigen sind."

def art31 : Zitat := zitat "32007R0864" "Art. 31"
  "Diese Verordnung wird auf schadensbegründende Ereignisse angewandt, die nach ihrem \
  Inkrafttreten eintreten."

def art32 : Zitat := zitat "32007R0864" "Art. 32"
  "Diese Verordnung gilt ab dem 11. Januar 2009, mit Ausnahme des Artikels 29, der ab dem \
  11. Juli 2008 gilt."

/-! ## Gemeinsame Typen für das Rom-II-Paket -/

/-- Ein Staat (oder eine Gebietseinheit eines Staates ohne einheitliche Rechtsordnung nach
    Art. 25 Abs. 1) im kollisionsrechtlichen Sinne der Rom-II-Verordnung.
    Beachte Art. 1 Abs. 4: Dänemark ist zwar EU-Mitgliedstaat (`Mitgliedstaat.DK`), gilt aber
    für die Zwecke dieser Verordnung nicht als „Mitgliedstaat“. -/
inductive Staat where
  | mitgliedstaat (ms : Mitgliedstaat)
  | drittstaat (code : String)
deriving DecidableEq, Repr

/-- Art. 1 Abs. 4: Gilt der Staat im Sinne der Rom-II-Verordnung als „Mitgliedstaat“
    (jeder EU-Mitgliedstaat mit Ausnahme Dänemarks)? -/
def istRomIIMitgliedstaat : Staat → Bool
  | .mitgliedstaat .DK => false
  | .mitgliedstaat _ => true
  | .drittstaat _ => false

/-- Ehrliches Ergebnis einer kollisionsrechtlichen Bestimmung des anwendbaren Sachrechts
    (unter Ausschluss des IPR nach Art. 24). -/
inductive Rechtsbestimmung where
  /-- Die modellierten Vorschriften bezeichnen eindeutig das Sachrecht dieses Staates. -/
  | recht (staat : Staat)
  /-- Die Rom-II-Verordnung (oder die geprüfte Norm) ist nicht anwendbar. -/
  | nichtAnwendbar
  /-- Das Ergebnis hängt an einer nicht entschiedenen Wertung (z. B. „offensichtlich engere
      Verbindung“ nach Art. 4 Abs. 3) oder an fehlenden Tatsachen. -/
  | offen
deriving DecidableEq, Repr

/-- Prüft ehrlich, ob eine `Rechtsbestimmung` das Sachrecht eines bestimmten Staates `s`
    bezeichnet. -/
def Rechtsbestimmung.istRechtVon (r : Rechtsbestimmung) (s : Staat) : Ergebnis :=
  match r with
  | .recht t => if t == s then .ja else .nein
  | .nichtAnwendbar => .nein
  | .offen => .offen

/-- Hilfsfunktion für die Ausweichklausel („offensichtlich engere Verbindung mit einem anderen
    als dem bezeichneten Staat“ nach Art. 4 Abs. 3, Art. 5 Abs. 2, Art. 10–12).
    Liefert bei ungeklärter Wertung (`none`) ehrlich `.offen`. -/
def wendeAusweichklauselAn (basisStaat : Staat)
    (offensichtlichEngereVerbindung : Option Bool)
    (andererStaat : Option Staat) : Rechtsbestimmung :=
  match offensichtlichEngereVerbindung with
  | none => .offen
  | some false => .recht basisStaat
  | some true =>
    match andererStaat with
    | some s => if s == basisStaat then .offen else .recht s
    | none => .offen

/-! ## Zeitliche Anwendbarkeit (Art. 31, Art. 32 i. V. m. Art. 30 Abs. 1) -/

/-- Inkrafttreten der Verordnung (EG) Nr. 864/2007 mangels eigener Inkrafttretensklausel am
    20. Tag nach Veröffentlichung im Amtsblatt L 199 vom 31. Juli 2007 (Art. 254 Abs. 1 EGV):
    20. August 2007 (`20070820`), bestätigt durch die Vierjahresfrist „20. August 2011“ in
    Art. 30 Abs. 1. -/
def inkrafttretenRomII : DatumZahl := 20070820

/-- Geltungsbeginn des Art. 29 (Übermittlung des Verzeichnisses bestehender Übereinkommen):
    11. Juli 2008 (`20080711`, Art. 32). -/
def geltungArt29 : DatumZahl := 20080711

/-- Allgemeiner Geltungsbeginn der Verordnung (EG) Nr. 864/2007: 11. Januar 2009 (`20090111`,
    Art. 32). -/
def geltungsbeginnRomII : DatumZahl := 20090111

/-- Lesarten zum bekannten Text- und Auslegungsbruch zwischen Art. 31 („nach ihrem Inkrafttreten“)
    und Art. 32 („gilt ab dem 11. Januar 2009“). -/
inductive LesartZeitlicheGeltung where
  /-- Wortlautlesart von Art. 31 i. V. m. Art. 32: erfasst schadensbegründende Ereignisse nach
      Inkrafttreten (`> 20070820`), sobald die Verordnung vor Gericht gilt (`≥ 20090111`). -/
  | wortlautArt31NachInkrafttreten
  /-- EuGH *Homawoo* (Rs. C-412/10, Urteil vom 17. 11. 2011): Art. 31 und Art. 32 sind zusammen
      dahin auszulegen, dass Rom II nur auf schadensbegründende Ereignisse ab dem 11. Januar 2009
      (`≥ 20090111`) anwendbar ist. -/
  | eughHomawoo
deriving DecidableEq, Repr

/-- Art. 31 und Art. 32: Ist die Rom-II-Verordnung zeitlich auf ein schadensbegründendes Ereignis
    am `ereignisDatum` bei gerichtlicher Entscheidung am `entscheidungsDatum` anwendbar? -/
def zeitlichAnwendbar (l : LesartZeitlicheGeltung)
    (ereignisDatum entscheidungsDatum : DatumZahl) : Ergebnis :=
  if entscheidungsDatum < geltungsbeginnRomII then .nein
  else
    match l with
    | .wortlautArt31NachInkrafttreten =>
      if ereignisDatum > inkrafttretenRomII then .ja else .nein
    | .eughHomawoo =>
      if ereignisDatum ≥ geltungsbeginnRomII then .ja else .nein

/-- Art. 32 Halbsatz 2: Gilt die Übermittlungspflicht des Art. 29 am `stichtag`? -/
def art29ZeitlichAnwendbar (stichtag : DatumZahl) : Bool :=
  decide (stichtag ≥ geltungArt29)

/-! ## Sachlicher und räumlicher Anwendungsbereich (Art. 1, Art. 2, Art. 3) -/

/-- Sachliche Bereichsausnahmen nach Art. 1 Abs. 2 Buchst. a bis g. -/
inductive BereichsausnahmeArt1Abs2 where
  /-- Keine Bereichsausnahme des Art. 1 Abs. 2 einschlägig. -/
  | keine
  /-- Art. 1 Abs. 2 Buchst. a: Familienverhältnis und vergleichbare Verhältnisse inkl. Unterhalt. -/
  | familienverhaeltnis
  /-- Art. 1 Abs. 2 Buchst. b: eheliche/vergleichbare Güterstände, Testamente und Erbrecht. -/
  | gueterstandOderErbrecht
  /-- Art. 1 Abs. 2 Buchst. c: Wechsel, Schecks, Eigenwechsel und Handelbarkeit anderer Wertpapiere. -/
  | wertpapiereHandelbarkeit
  /-- Art. 1 Abs. 2 Buchst. d: Gesellschafts-, Vereins- und juristische-Personen-Recht. -/
  | gesellschaftsUndVereinsrecht
  /-- Art. 1 Abs. 2 Buchst. e: rechtsgeschäftlich errichteter „Trust“. -/
  | trust
  /-- Art. 1 Abs. 2 Buchst. f: Schäden durch Kernenergie. -/
  | kernenergie
  /-- Art. 1 Abs. 2 Buchst. g: Verletzung der Privatsphäre oder der Persönlichkeitsrechte
      einschließlich der Verleumdung (vollständig ausgeklammert). -/
  | privatsphaereUndPersoenlichkeitsrechte
deriving DecidableEq, Repr

/-- Sachverhaltsangaben zur Prüfung des Anwendungsbereichs nach Art. 1, Art. 2 Abs. 2,
    Art. 31 und Art. 32. -/
structure AnwendungsbereichFall where
  /-- Mitgliedstaat des angerufenen Gerichts (Art. 1 Abs. 4: Dänemark ausgenommen). -/
  forum : Mitgliedstaat
  /-- Datum des schadensbegründenden Ereignisses (Art. 31 / Art. 32). -/
  ereignisDatum : DatumZahl
  /-- Datum der gerichtlichen Anwendung / Entscheidung (Art. 32). -/
  entscheidungsDatum : DatumZahl
  /-- Außervertragliches Schuldverhältnis (oder dessen wahrscheinliches Entstehen nach
      Art. 2 Abs. 2). -/
  ausservertraglich : Bool
  /-- Zivil- und Handelssache (nicht Steuer-, Zoll-, Verwaltungssache oder „acta iure imperii“,
      Art. 1 Abs. 1). -/
  zivilOderHandelssache : Bool
  /-- Verbindung zum Recht verschiedener Staaten (Auslandsbezug, Art. 1 Abs. 1). -/
  auslandsbezug : Bool
  /-- Einschlägige Bereichsausnahme nach Art. 1 Abs. 2 Buchst. a bis g. -/
  ausnahme : BereichsausnahmeArt1Abs2
  /-- Betrifft die Frage ausschließlich Beweis oder Verfahren außerhalb von Art. 21–22
      (Art. 1 Abs. 3)? -/
  nurBeweisOderVerfahren : Bool
deriving DecidableEq, Repr

/-- Art. 1, Art. 2 Abs. 2, Art. 31 und Art. 32: Ist die Rom-II-Verordnung auf den Fall vor dem
    angerufenen Gericht anwendbar? -/
def romIIAnwendbar (l : LesartZeitlicheGeltung) (f : AnwendungsbereichFall) : Ergebnis :=
  if !istRomIIMitgliedstaat (.mitgliedstaat f.forum) then .nein
  else if !f.ausservertraglich || !f.zivilOderHandelssache || !f.auslandsbezug then .nein
  else if f.ausnahme != .keine then .nein
  else if f.nurBeweisOderVerfahren then .nein
  else zeitlichAnwendbar l f.ereignisDatum f.entscheidungsDatum

/-! ## Gewöhnlicher Aufenthalt (Art. 23) -/

/-- Personen- und Tätigkeitsprofil zur Bestimmung des gewöhnlichen Aufenthalts nach Art. 23. -/
inductive AufenthaltsProfilArt23 where
  /-- Art. 23 Abs. 1 Satz 1: juristische Person / Gesellschaft / Verein (Hauptverwaltung),
      sofern kein Zweigniederlassungsbezug nach Satz 2 besteht. -/
  | juristischePerson (hauptverwaltung : Staat)
  /-- Art. 23 Abs. 1 Satz 2: Ereignis oder Schaden rührt aus dem Betrieb einer Zweigniederlassung,
      Agentur oder sonstigen Niederlassung her. -/
  | zweigniederlassung (hauptverwaltung : Staat) (niederlassung : Staat)
  /-- Art. 23 Abs. 2: natürliche Person im Rahmen der Ausübung ihrer beruflichen Tätigkeit. -/
  | natuerlichePersonBeruflich (hauptniederlassung : Staat)
deriving DecidableEq, Repr

/-- Art. 23 Abs. 1 und 2: Bestimmt den gewöhnlichen Aufenthalt juristischer Personen und
    beruflich handelnder natürlicher Personen. -/
def gewoehnlicherAufenthaltArt23 : AufenthaltsProfilArt23 → Staat
  | .juristischePerson hv => hv
  | .zweigniederlassung _ nl => nl
  | .natuerlichePersonBeruflich hnl => hnl

/-! ## Allgemeine Kollisionsnorm für unerlaubte Handlungen (Art. 4) -/

/-- Sachverhalt zur Bestimmung des Deliktsstatuts nach Art. 4 (unter Voraussetzung der
    Anwendbarkeit von Rom II). -/
structure DeliktFall where
  /-- Staat des schadensbegründenden Ereignisses (Handlungsort — nach Art. 4 Abs. 1 für die
      Grundregel irrelevant). -/
  handlungsort : Staat
  /-- Staat, in dem der unmittelbare Schaden eintritt (Erfolgsort / *lex loci damni*,
      Art. 4 Abs. 1, ErwG 17). -/
  erfolgsort : Staat
  /-- Staat etwaiger indirekter Schadensfolgen (nach Art. 4 Abs. 1 irrelevant). -/
  indirekterFolgeort : Option Staat
  /-- Gewöhnlicher Aufenthalt der Person, deren Haftung geltend gemacht wird, zum Zeitpunkt
      des Schadenseintritts (Art. 4 Abs. 2). -/
  aufenthaltHaftpflichtiger : Staat
  /-- Gewöhnlicher Aufenthalt der geschädigten Person zum Zeitpunkt des Schadenseintritts
      (Art. 4 Abs. 2). -/
  aufenthaltGeschaedigter : Staat
  /-- Wertung nach Art. 4 Abs. 3: Besteht eine offensichtlich engere Verbindung mit einem
      anderen als dem nach Abs. 1 oder Abs. 2 bezeichneten Staat? (`none` → `.offen`). -/
  offensichtlichEngereVerbindung : Option Bool
  /-- Der andere Staat im Sinne des Art. 4 Abs. 3, falls bekannt. -/
  engereVerbindungStaat : Option Staat
deriving DecidableEq, Repr

/-- Art. 4 Abs. 1 und 2: Basisanknüpfung ohne Ausweichklausel — gemeinsamer gewöhnlicher
    Aufenthalt (Abs. 2) verdrängt den Erfolgsort (Abs. 1). -/
def art4BasisStaat (d : DeliktFall) : Staat :=
  if d.aufenthaltHaftpflichtiger == d.aufenthaltGeschaedigter then
    d.aufenthaltHaftpflichtiger
  else
    d.erfolgsort

/-- Art. 4 Abs. 1–3: Bestimmt das auf eine unerlaubte Handlung anzuwendende Sachrecht
    (universell nach Art. 3, d. h. auch bei Verweisung auf einen Drittstaat oder Dänemark). -/
def art4DeliktRecht (d : DeliktFall) : Rechtsbestimmung :=
  wendeAusweichklauselAn (art4BasisStaat d) d.offensichtlichEngereVerbindung d.engereVerbindungStaat

/-- Gesamtprüfung Art. 1–4 i. V. m. Art. 31–32: Prüft zuerst die Anwendbarkeit von Rom II
    und bestimmt anschließend das Deliktsstatut nach Art. 4. -/
def pruefeDeliktMitGeltung (l : LesartZeitlicheGeltung)
    (a : AnwendungsbereichFall) (d : DeliktFall) : Rechtsbestimmung :=
  match romIIAnwendbar l a with
  | .ja => art4DeliktRecht d
  | .nein => .nichtAnwendbar
  | .offen => .offen

/-! ## Sätze und Gegenbeispiele -/

/-- Art. 1 Abs. 4: Dänemark ist kein Mitgliedstaat im Sinne der Rom-II-Verordnung; ein dänisches
    Gericht wendet die Verordnung niemals an. -/
theorem art1_4_daenemark_forum_immer_ausgeschlossen (l : LesartZeitlicheGeltung)
    (f : AnwendungsbereichFall) (hdk : f.forum = .DK) :
    romIIAnwendbar l f = .nein := by
  simp [romIIAnwendbar, istRomIIMitgliedstaat, hdk]

/-- Art. 1 Abs. 2 Buchst. g: Außervertragliche Schuldverhältnisse aus der Verletzung der
    Privatsphäre oder der Persönlichkeitsrechte einschließlich Verleumdung sind unabhängig von
    Forum, Datum und Auslandsbezug vollständig vom Anwendungsbereich ausgeschlossen. -/
theorem art1_2_g_persoenlichkeitsrechte_immer_ausgeschlossen (l : LesartZeitlicheGeltung)
    (f : AnwendungsbereichFall)
    (h : f.ausnahme = .privatsphaereUndPersoenlichkeitsrechte) :
    romIIAnwendbar l f = .nein := by
  unfold romIIAnwendbar
  simp [h]

/-- Art. 31 vs. Art. 32 (*Homawoo*-Bruch): Für jedes schadensbegründende Ereignis im
    Übergangsfenster nach Inkrafttreten (`20070820 < ereignisDatum < 20090111`, z. B. der
    tatsächliche *Homawoo*-Unfall am 29. August 2007) bei gerichtlicher Entscheidung ab dem
    11. Januar 2009 widersprechen sich die Wortlautlesart von Art. 31 (`.ja`) und die
    EuGH-Auslegung *Homawoo* (`.nein`). -/
theorem art31_32_homawoo_divergenz (ereignisDatum entscheidungsDatum : DatumZahl)
    (hNachInkraft : ereignisDatum > inkrafttretenRomII)
    (hVorGeltung : ereignisDatum < geltungsbeginnRomII)
    (hEntsch : entscheidungsDatum ≥ geltungsbeginnRomII) :
    zeitlichAnwendbar .wortlautArt31NachInkrafttreten ereignisDatum entscheidungsDatum = .ja ∧
    zeitlichAnwendbar .eughHomawoo ereignisDatum entscheidungsDatum = .nein := by
  have hNotLt : ¬ (entscheidungsDatum < geltungsbeginnRomII) := Nat.not_lt.mpr hEntsch
  have hNotGe : ¬ (ereignisDatum ≥ geltungsbeginnRomII) := Nat.not_le.mpr hVorGeltung
  simp [zeitlichAnwendbar, hNotLt, hNachInkraft, hNotGe]

/-- Beidseitige Stichtagsgrenzen für Art. 31 und Art. 32 (inkl. *Homawoo*-Datum `20070829` und
    Art. 29 ab `20080711`). -/
theorem art31_32_stichtagsgrenzen_beispiele :
    -- Am Tag des Inkrafttretens (20. 8. 2007) noch nicht „nach ihrem Inkrafttreten“
    zeitlichAnwendbar .wortlautArt31NachInkrafttreten 20070820 20090111 = .nein ∧
    -- Einen Tag danach (21. 8. 2007): Wortlaut `.ja`, Homawoo `.nein`
    zeitlichAnwendbar .wortlautArt31NachInkrafttreten 20070821 20090111 = .ja ∧
    zeitlichAnwendbar .eughHomawoo 20070821 20090111 = .nein ∧
    -- Konkreter Homawoo-Fall (Unfall 29. 8. 2007, Verfahren ab 2009)
    zeitlichAnwendbar .wortlautArt31NachInkrafttreten 20070829 20100115 = .ja ∧
    zeitlichAnwendbar .eughHomawoo 20070829 20100115 = .nein ∧
    -- Letzter Tag vor Geltungsbeginn (10. 1. 2009) vs. Geltungsbeginn (11. 1. 2009)
    zeitlichAnwendbar .eughHomawoo 20090110 20090111 = .nein ∧
    zeitlichAnwendbar .eughHomawoo 20090111 20090111 = .ja ∧
    -- Entscheidung vor dem 11. 1. 2009 unter beiden Lesarten `.nein`
    zeitlichAnwendbar .wortlautArt31NachInkrafttreten 20080601 20090110 = .nein ∧
    -- Art. 29 ab dem 11. 7. 2008
    art29ZeitlichAnwendbar 20080710 = false ∧
    art29ZeitlichAnwendbar 20080711 = true := by
  decide

/-- Art. 4 Abs. 1: Weder der abweichende Handlungsort noch der Ort indirekter Schadensfolgen
    verändern das nach Art. 4 bestimmte Deliktsstatut. -/
theorem art4_1_handlungsort_und_folgeschaden_irrelevant (d : DeliktFall)
    (hNeu : Staat) (fNeu : Option Staat) :
    art4DeliktRecht { d with handlungsort := hNeu, indirekterFolgeort := fNeu } =
    art4DeliktRecht d := by
  rfl

/-- Art. 4 Abs. 2: Der gemeinsame gewöhnliche Aufenthalt von Haftpflichtigem und Geschädigtem
    verdrängt den Erfolgsort nach Art. 4 Abs. 1 (sofern keine Ausweichklausel greift). -/
theorem art4_2_gemeinsamer_aufenthalt_vorrang_vor_abs1 (d : DeliktFall)
    (hGem : d.aufenthaltHaftpflichtiger = d.aufenthaltGeschaedigter)
    (hKeineAusweich : d.offensichtlichEngereVerbindung = some false) :
    art4DeliktRecht d = .recht d.aufenthaltHaftpflichtiger := by
  simp [art4DeliktRecht, wendeAusweichklauselAn, art4BasisStaat, hGem, hKeineAusweich]

/-- Art. 4 Abs. 3: Bleibt die Wertung der „offensichtlich engeren Verbindung“ ungeklärt (`none`),
    antwortet das Modell ehrlich mit `.offen`. -/
theorem art4_3_ungeklaerte_ausweichklausel_offen (d : DeliktFall)
    (hOffen : d.offensichtlichEngereVerbindung = none) :
    art4DeliktRecht d = .offen := by
  simp [art4DeliktRecht, wendeAusweichklauselAn, hOffen]

/-- Art. 4 Abs. 3: Greift die Ausweichklausel zugunsten eines anderen Staates `s`, verdrängt sie
    sowohl Art. 4 Abs. 1 als auch Art. 4 Abs. 2. -/
theorem art4_3_ausweichklausel_ueberschreibt_basis (d : DeliktFall) (s : Staat)
    (hGreift : d.offensichtlichEngereVerbindung = some true)
    (hStaat : d.engereVerbindungStaat = some s)
    (hAnders : s ≠ art4BasisStaat d) :
    art4DeliktRecht d = .recht s := by
  have hBeq : (s == art4BasisStaat d) = false := beq_false_of_ne hAnders
  simp [art4DeliktRecht, wendeAusweichklauselAn, hGreift, hStaat, hBeq]

/-- Art. 3 (Universelle Anwendung): Ein deutsches Gericht wendet nach Rom II auch das Recht
    eines Drittstaats (z. B. Schweiz) oder Dänemarks an, obwohl Dänemark nach Art. 1 Abs. 4
    kein Mitgliedstaat im Sinne der Verordnung ist. -/
theorem art3_universelle_anwendung_beispiele :
    let geltungDE : AnwendungsbereichFall := {
      forum := .DE
      ereignisDatum := 20240501
      entscheidungsDatum := 20250201
      ausservertraglich := true
      zivilOderHandelssache := true
      auslandsbezug := true
      ausnahme := .keine
      nurBeweisOderVerfahren := false
    }
    let fallCH : DeliktFall := {
      handlungsort := .mitgliedstaat .DE
      erfolgsort := .drittstaat "CH"
      indirekterFolgeort := some (.mitgliedstaat .AT)
      aufenthaltHaftpflichtiger := .mitgliedstaat .DE
      aufenthaltGeschaedigter := .mitgliedstaat .AT
      offensichtlichEngereVerbindung := some false
      engereVerbindungStaat := none
    }
    let fallDK : DeliktFall := { fallCH with erfolgsort := .mitgliedstaat .DK }
    -- Drittstaatsrecht (CH) wird angewandt
    pruefeDeliktMitGeltung .eughHomawoo geltungDE fallCH = .recht (.drittstaat "CH") ∧
    istRomIIMitgliedstaat (.drittstaat "CH") = false ∧
    -- Dänisches Recht wird vor deutschem Gericht angewandt, obwohl DK kein Rom-II-MS ist
    pruefeDeliktMitGeltung .eughHomawoo geltungDE fallDK = .recht (.mitgliedstaat .DK) ∧
    istRomIIMitgliedstaat (.mitgliedstaat .DK) = false ∧
    -- Vor dänischem Gericht gilt Rom II dagegen nicht
    pruefeDeliktMitGeltung .eughHomawoo { geltungDE with forum := .DK } fallCH = .nichtAnwendbar ∧
    -- Bei Persönlichkeitsrechtsverletzung (Art. 1 Abs. 2 Buchst. g) nicht anwendbar
    pruefeDeliktMitGeltung .eughHomawoo
      { geltungDE with ausnahme := .privatsphaereUndPersoenlichkeitsrechte } fallCH = .nichtAnwendbar ∧
    -- Art. 4 Abs. 2 schlägt Art. 4 Abs. 1 (gemeinsamer Aufenthalt DE trotz Unfall in CH)
    pruefeDeliktMitGeltung .eughHomawoo geltungDE
      { fallCH with aufenthaltGeschaedigter := .mitgliedstaat .DE } = .recht (.mitgliedstaat .DE) ∧
    -- Art. 4 Abs. 3 Ausweichklausel (Vertrag nach FR) überschreibt Abs. 1 und Abs. 2
    pruefeDeliktMitGeltung .eughHomawoo geltungDE
      { fallCH with
        aufenthaltGeschaedigter := .mitgliedstaat .DE
        offensichtlichEngereVerbindung := some true
        engereVerbindungStaat := some (.mitgliedstaat .FR) } = .recht (.mitgliedstaat .FR) ∧
    -- Art. 4 Abs. 3 bei ungeklärter Wertung -> .offen
    pruefeDeliktMitGeltung .eughHomawoo geltungDE
      { fallCH with offensichtlichEngereVerbindung := none } = .offen := by
  decide

/-- Art. 23 Abs. 1 und 2: Zweigniederlassung verdrängt Hauptverwaltung bei betriebsbezogenem
    Schaden; natürliche Person im Beruf wird am Ort der Hauptniederlassung angeknüpft. -/
theorem art23_gewoehnlicher_aufenthalt_beispiele :
    gewoehnlicherAufenthaltArt23 (.juristischePerson (.mitgliedstaat .DE)) = .mitgliedstaat .DE ∧
    gewoehnlicherAufenthaltArt23
      (.zweigniederlassung (.mitgliedstaat .DE) (.mitgliedstaat .FR)) = .mitgliedstaat .FR ∧
    gewoehnlicherAufenthaltArt23
      (.natuerlichePersonBeruflich (.drittstaat "CH")) = .drittstaat "CH" := by
  decide

end EuLawLean.RomII
