import EuLawLean.RomII.GeltungUndDelikt

/-!
# Rom II: Besondere Deliktsstatute — Produkthaftung, Wettbewerb, Umwelt, geistiges Eigentum und Arbeitskampf (Art. 5–9 VO (EG) Nr. 864/2007)

Fassung: Erstfassung im Amtsblatt ABl. L 199 vom 31. 7. 2007, S. 40 (`32007R0864`) der
Verordnung (EG) Nr. 864/2007 des Europäischen Parlaments und des Rates vom 11. Juli 2007 über
das auf außervertragliche Schuldverhältnisse anzuwendende Recht („Rom II“).

Modelliert:
* Art. 5 (Produkthaftung): Vorrang des gemeinsamen gewöhnlichen Aufenthalts nach Art. 4 Abs. 2
  („Unbeschadet des Artikels 4 Absatz 2“), dreistufige Anknüpfungskaskade (Abs. 1 Buchst. a–c:
  gewöhnlicher Aufenthalt des Geschädigten → Erwerbsort → Schadensort, jeweils mit
  Inverkehrbringens-Bedingung), Vorhersehbarkeits-Vorbehalt (Abs. 1 UAbs. 2: mangelnde
  Vorhersehbarkeit des Inverkehrbringens führt zum gewöhnlichen Aufenthalt des Haftpflichtigen;
  ungeklärte Vorhersehbarkeit liefert ehrlich `.offen`), Ausweichklausel (Abs. 2 über
  `Option Bool`) sowie die gesetzlich ungeregelte Restkonstellation bei dreifach fehlendem
  Inverkehrbringen (ehrlich `.offen`, da die Literatur zwischen Rückgriff auf Art. 4 nach h. M.
  wegen „Soweit … nichts anderes vorgesehen“ und einer Analogie zu Art. 5 Abs. 1 UAbs. 2
  schwankt).
* Art. 6 (Unlauterer Wettbewerb und Wettbewerbsbeschränkungen): Marktortprinzip bei unlauterem
  Wettbewerb (Abs. 1), Verweis auf Art. 4 bei ausschließlich bilateraler Beeinträchtigung eines
  bestimmten Wettbewerbers (Abs. 2), kartellrechtliches Marktortprinzip (Abs. 3 Buchst. a),
  Klägereinheitswahlrecht zugunsten der *lex fori* bei Mehrmarktauswirkung einschließlich
  Wohnsitzgerichtsstand, Unmittelbarkeits- und Wesentlichkeitserfordernis und Mehrbeklagten-Schranke
  (Abs. 3 Buchst. b) sowie Rechtswahlsperre nach Art. 6 Abs. 4 (`art6Abs4Sperrt`, mit Lesarten
  zur Reichweite bei Art. 6 Abs. 2).
* Art. 7 (Umweltschädigung): Erfolgsort nach Art. 4 Abs. 1 (ohne Art. 4 Abs. 2 und ohne
  Art. 4 Abs. 3) mit einseitigem Wahlrecht des Geschädigten zugunsten des Handlungsorts
  (Günstigkeitsprinzip, ErwG 25).
* Art. 8 (Verletzung von Rechten des geistigen Eigentums): Schutzlandprinzip (*lex loci
  protectionis*, Abs. 1), bei gemeinschaftsweit einheitlichen Schutzrechten unmittelbare Geltung
  des Unionsrechtsakts (`.unionsrechtsaktUnmittelbar`) bzw. Verletzungsort für dort nicht
  geregelte Fragen (Abs. 2; vgl. EuGH *Nintendo/BigBen*, verb. Rs. C-24/16, C-25/16) sowie
  Rechtswahlsperre nach Art. 8 Abs. 3.
* Art. 9 (Arbeitskampfmaßnahmen): Vorrang des gemeinsamen gewöhnlichen Aufenthalts nach
  Art. 4 Abs. 2, im Übrigen Ort der bevorstehenden oder durchgeführten Arbeitskampfmaßnahme
  (ohne Ausweichklausel).

Lesarten:
* `LesartArt6Abs4BeiAbs2` zur Reichweite der Rechtswahlsperre in Art. 6 Abs. 4 im Verweisungsfall
  des Art. 6 Abs. 2 (ausschließlich bilaterale Wettbewerberbeeinträchtigung):
  - `LesartArt6Abs4BeiAbs2.wortlautGesamterArt6`: folgt dem Wortlaut des Art. 6 Abs. 4 („Von
    dem nach diesem Artikel anzuwendenden Recht kann nicht durch eine Vereinbarung gemäß
    Artikel 14 abgewichen werden“) und sperrt Art. 14 auch im Fall des Art. 6 Abs. 2.
  - `LesartArt6Abs4BeiAbs2.teleologischAusnahmeAbs2`: beschränkt die Rechtswahlsperre auf die
    markt- und allgemeinheitsschützenden Fälle (Abs. 1 und Abs. 3), sodass Art. 6 Abs. 4 im rein
    bilateralen Verweisungsfall des Art. 6 Abs. 2 (Verweis auf Art. 4) nicht sperrt (die
    Voraussetzungen des Art. 14 sind dann gesondert zu prüfen).

Nicht modelliert:
* Vorrang des Haager Produkthaftungsübereinkommens vom 2. Oktober 1973 nach Art. 28 Abs. 1 in
  den Vertragsstaaten (u. a. FR, NL, ES, LU, FI, SI, HR).
* Materielle Definitionen von „Produkt“, „Inverkehrbringen“, „Umweltschaden“ (ErwG 24),
  „unlauteres Wettbewerbsverhalten“, „unmittelbare und wesentliche Marktbeeinträchtigung“ sowie
  „Arbeitskampfmaßnahme“ (ErwG 27–28).
* Zeitpunkt der Ausübung des Wahlrechts nach Art. 7 (richtet sich nach der *lex fori*, ErwG 25)
  und Einzelheiten der Mosaikaufteilung bei Streudelikten oder mehrstaatlichen Kartellen ohne
  Wahlrecht nach Art. 6 Abs. 3 Buchst. b.
-/

namespace EuLawLean.RomII

open EuLawLean

/-! ## Wörtliche Zitate (`32007R0864`) -/

def art5_1_einleitung : Zitat := zitat "32007R0864" "Art. 5 Abs. 1"
  "Unbeschadet des Artikels 4 Absatz 2 ist auf ein außervertragliches Schuldverhältnis im Falle \
  eines Schadens durch ein Produkt folgendes Recht anzuwenden:"

def art5_1_a : Zitat := zitat "32007R0864" "Art. 5 Abs. 1 Buchst. a"
  "das Recht des Staates, in dem die geschädigte Person beim Eintritt des Schadens ihren \
  gewöhnlichen Aufenthalt hatte, sofern das Produkt in diesem Staat in Verkehr gebracht wurde, \
  oder anderenfalls"

def art5_1_b : Zitat := zitat "32007R0864" "Art. 5 Abs. 1 Buchst. b"
  "das Recht des Staates, in dem das Produkt erworben wurde, falls das Produkt in diesem Staat \
  in Verkehr gebracht wurde, oder anderenfalls"

def art5_1_c : Zitat := zitat "32007R0864" "Art. 5 Abs. 1 Buchst. c"
  "das Recht des Staates, in dem der Schaden eingetreten ist, falls das Produkt in diesem Staat \
  in Verkehr gebracht wurde."

def art5_1_uabs2 : Zitat := zitat "32007R0864" "Art. 5 Abs. 1 UAbs. 2"
  "Jedoch ist das Recht des Staates anzuwenden, in dem die Person, deren Haftung geltend \
  gemacht wird, ihren gewöhnlichen Aufenthalt hat, wenn sie das Inverkehrbringen des Produkts \
  oder eines gleichartigen Produkts in dem Staat, dessen Recht nach den Buchstaben a, b oder c \
  anzuwenden ist, vernünftigerweise nicht voraussehen konnte."

def art5_2 : Zitat := zitat "32007R0864" "Art. 5 Abs. 2"
  "Ergibt sich aus der Gesamtheit der Umstände, dass die unerlaubte Handlung eine offensichtlich \
  engere Verbindung mit einem anderen als dem in Absatz 1 bezeichneten Staat aufweist, so ist das \
  Recht dieses anderen Staates anzuwenden. Eine offensichtlich engere Verbindung mit einem \
  anderen Staat könnte sich insbesondere aus einem bereits bestehenden Rechtsverhältnis zwischen \
  den Parteien — wie einem Vertrag — ergeben, das mit der betreffenden unerlaubten Handlung in \
  enger Verbindung steht."

def art6_1 : Zitat := zitat "32007R0864" "Art. 6 Abs. 1"
  "Auf außervertragliche Schuldverhältnisse aus unlauterem Wettbewerbsverhalten ist das Recht des \
  Staates anzuwenden, in dessen Gebiet die Wettbewerbsbeziehungen oder die kollektiven Interessen \
  der Verbraucher beeinträchtigt worden sind oder wahrscheinlich beeinträchtigt werden."

def art6_2 : Zitat := zitat "32007R0864" "Art. 6 Abs. 2"
  "Beeinträchtigt ein unlauteres Wettbewerbsverhalten ausschließlich die Interessen eines \
  bestimmten Wettbewerbers, ist Artikel 4 anwendbar."

def art6_3_a : Zitat := zitat "32007R0864" "Art. 6 Abs. 3 Buchst. a"
  "Auf außervertragliche Schuldverhältnisse aus einem den Wettbewerb einschränkenden Verhalten \
  ist das Recht des Staates anzuwenden, dessen Markt beeinträchtigt ist oder wahrscheinlich \
  beeinträchtigt wird."

def art6_3_b : Zitat := zitat "32007R0864" "Art. 6 Abs. 3 Buchst. b"
  "Wird der Markt in mehr als einem Staat beeinträchtigt oder wahrscheinlich beeinträchtigt, so \
  kann ein Geschädigter, der vor einem Gericht im Mitgliedstaat des Wohnsitzes des Beklagten \
  klagt, seinen Anspruch auf das Recht des Mitgliedstaats des angerufenen Gerichts stützen, \
  sofern der Markt in diesem Mitgliedstaat zu den Märkten gehört, die unmittelbar und wesentlich \
  durch das den Wettbewerb einschränkende Verhalten beeinträchtigt sind, das das \
  außervertragliche Schuldverhältnis begründet, auf welches sich der Anspruch stützt; klagt der \
  Kläger gemäß den geltenden Regeln über die gerichtliche Zuständigkeit vor diesem Gericht gegen \
  mehr als einen Beklagten, so kann er seinen Anspruch nur dann auf das Recht dieses Gerichts \
  stützen, wenn das den Wettbewerb einschränkende Verhalten, auf das sich der Anspruch gegen \
  jeden dieser Beklagten stützt, auch den Markt im Mitgliedstaat dieses Gerichts unmittelbar und \
  wesentlich beeinträchtigt."

def art6_4 : Zitat := zitat "32007R0864" "Art. 6 Abs. 4"
  "Von dem nach diesem Artikel anzuwendenden Recht kann nicht durch eine Vereinbarung gemäß \
  Artikel 14 abgewichen werden."

def art7 : Zitat := zitat "32007R0864" "Art. 7"
  "Auf außervertragliche Schuldverhältnisse aus einer Umweltschädigung oder einem aus einer \
  solchen Schädigung herrührenden Personen- oder Sachschaden ist das nach Artikel 4 Absatz 1 \
  geltende Recht anzuwenden, es sei denn, der Geschädigte hat sich dazu entschieden, seinen \
  Anspruch auf das Recht des Staates zu stützen, in dem das schadensbegründende Ereignis \
  eingetreten ist."

def art8_1 : Zitat := zitat "32007R0864" "Art. 8 Abs. 1"
  "Auf außervertragliche Schuldverhältnisse aus einer Verletzung von Rechten des geistigen \
  Eigentums ist das Recht des Staates anzuwenden, für den der Schutz beansprucht wird."

def art8_2 : Zitat := zitat "32007R0864" "Art. 8 Abs. 2"
  "Bei außervertraglichen Schuldverhältnissen aus einer Verletzung von gemeinschaftsweit \
  einheitlichen Rechten des geistigen Eigentums ist auf Fragen, die nicht unter den \
  einschlägigen Rechtsakt der Gemeinschaft fallen, das Recht des Staates anzuwenden, in dem die \
  Verletzung begangen wurde."

def art8_3 : Zitat := zitat "32007R0864" "Art. 8 Abs. 3"
  "Von dem nach diesem Artikel anzuwendenden Recht kann nicht durch eine Vereinbarung nach \
  Artikel 14 abgewichen werden."

def art9 : Zitat := zitat "32007R0864" "Art. 9"
  "Unbeschadet des Artikels 4 Absatz 2 ist auf außervertragliche Schuldverhältnisse in Bezug auf \
  die Haftung einer Person in ihrer Eigenschaft als Arbeitnehmer oder Arbeitgeber oder der \
  Organisationen, die deren berufliche Interessen vertreten, für Schäden, die aus bevorstehenden \
  oder durchgeführten Arbeitskampfmaßnahmen entstanden sind, das Recht des Staates anzuwenden, \
  in dem die Arbeitskampfmaßnahme erfolgen soll oder erfolgt ist."

/-! ## Produkthaftung (Art. 5) -/

/-- Sachverhalt zur Bestimmung des Produkthaftungsstatuts nach Art. 5. -/
structure ProdukthaftungFall where
  /-- Gewöhnlicher Aufenthalt der haftpflichtigen Person (Art. 4 Abs. 2, Art. 5 Abs. 1 UAbs. 2). -/
  aufenthaltHaftpflichtiger : Staat
  /-- Gewöhnlicher Aufenthalt der geschädigten Person beim Schadenseintritt
      (Art. 4 Abs. 2, Art. 5 Abs. 1 Buchst. a). -/
  aufenthaltGeschaedigter : Staat
  /-- Staat, in dem das Produkt erworben wurde (Art. 5 Abs. 1 Buchst. b). -/
  erwerbsort : Staat
  /-- Staat, in dem der Schaden eingetreten ist (Art. 5 Abs. 1 Buchst. c). -/
  erfolgsort : Staat
  /-- Wurde das Produkt im Aufenthaltsstaat des Geschädigten in Verkehr gebracht (Buchst. a)? -/
  inVerkehrBeiGeschaedigtem : Bool
  /-- Wurde das Produkt im Erwerbsstaat in Verkehr gebracht (Buchst. b)? -/
  inVerkehrAmErwerbsort : Bool
  /-- Wurde das Produkt im Schadensstaat in Verkehr gebracht (Buchst. c)? -/
  inVerkehrAmErfolgsort : Bool
  /-- Vorhersehbarkeits-Vorbehalt (Art. 5 Abs. 1 UAbs. 2): Konnte der Haftpflichtige das
      Inverkehrbringen des Produkts oder eines gleichartigen Produkts in dem nach Buchst. a, b
      oder c berufenen Staat vernünftigerweise voraussehen? (`none` → `.offen`). -/
  inverkehrbringenVorhersehbar : Option Bool
  /-- Ausweichklausel (Art. 5 Abs. 2): offensichtlich engere Verbindung mit einem anderen Staat?
      (`none` → `.offen`). -/
  offensichtlichEngereVerbindung : Option Bool
  /-- Der andere Staat im Sinne des Art. 5 Abs. 2, falls bekannt. -/
  engereVerbindungStaat : Option Staat
deriving DecidableEq, Repr

/-- Art. 5 Abs. 1 Buchst. a–c: Dreistufige Anknüpfungskaskade ohne Art. 4 Abs. 2 und ohne
    Vorhersehbarkeits-Vorbehalt. Liefert `none`, wenn das Produkt in keinem der drei Staaten
    in Verkehr gebracht wurde (gesetzlich ungeregelte Restkonstellation; die Literatur diskutiert
    einerseits nach h. M. einen Rückgriff auf Art. 4 wegen „Soweit in dieser Verordnung nichts
    anderes vorgesehen ist“ in Art. 4 Abs. 1, andererseits eine Analogie zu Art. 5 Abs. 1 UAbs. 2
    zugunsten des gewöhnlichen Aufenthalts des Haftpflichtigen). -/
def art5Kaskade (p : ProdukthaftungFall) : Option Staat :=
  if p.inVerkehrBeiGeschaedigtem then some p.aufenthaltGeschaedigter
  else if p.inVerkehrAmErwerbsort then some p.erwerbsort
  else if p.inVerkehrAmErfolgsort then some p.erfolgsort
  else none

/-- Art. 5 Abs. 1 (inkl. Vorrang Art. 4 Abs. 2 und Vorhersehbarkeits-Vorbehalt UAbs. 2):
    Bestimmt den Grundanknüpfungsstaat nach Absatz 1 (`none`, wenn offen wegen fehlender
    Vorhersehbarkeitswertung oder dreifach fehlendem Inverkehrbringen). -/
def art5Abs1Staat (p : ProdukthaftungFall) : Option Staat :=
  if p.aufenthaltHaftpflichtiger == p.aufenthaltGeschaedigter then
    some p.aufenthaltHaftpflichtiger
  else
    match art5Kaskade p with
    | none => none
    | some kaskadenStaat =>
      match p.inverkehrbringenVorhersehbar with
      | some true => some kaskadenStaat
      | some false => some p.aufenthaltHaftpflichtiger
      | none => none

/-- Art. 5 Abs. 1 und 2: Bestimmt das auf einen Produkthaftungsfall anzuwendende Sachrecht.
    * Bei dreifachem Scheitern des Inverkehrbringens (Buchst. a–c alle `false` ohne gemeinsamen
      Aufenthalt nach Art. 4 Abs. 2) antwortet das Modell ehrlich mit `.offen`, da die Verordnung
      keine ausdrückliche Auffangnorm enthält und die Literatur zwischen Rückgriff auf Art. 4
      (h. M. wegen „Soweit … nichts anderes vorgesehen“ in Art. 4 Abs. 1) und Analogie zu
      Art. 5 Abs. 1 UAbs. 2 (gewöhnlicher Aufenthalt des Haftpflichtigen) geteilt ist.
    * **Hinweis zu Art. 28 Abs. 1**: In Mitgliedstaaten, die Vertragsstaaten des Haager
      Produkthaftungsübereinkommens vom 2. Oktober 1973 sind (u. a. FR, NL, ES, LU, FI, SI, HR),
      geht dieses Übereinkommen dem Art. 5 Rom II vor. -/
def art5ProdukthaftungRecht (p : ProdukthaftungFall) : Rechtsbestimmung :=
  match art5Abs1Staat p with
  | none => .offen
  | some basisStaat =>
    wendeAusweichklauselAn basisStaat p.offensichtlichEngereVerbindung p.engereVerbindungStaat

/-! ## Unlauterer Wettbewerb und Wettbewerbsbeschränkungen (Art. 6) -/

/-- Fallgruppen des Art. 6 für die Rechtswahlsperre nach Art. 6 Abs. 4. -/
inductive Art6Fallgruppe where
  /-- Art. 6 Abs. 1: marktbezogener unlauterer Wettbewerb. -/
  | unlautererWettbewerbMarkt
  /-- Art. 6 Abs. 2: unlauterer Wettbewerb, der ausschließlich einen bestimmten Wettbewerber
      beeinträchtigt (Verweis auf Art. 4). -/
  | unlautererWettbewerbBilateral
  /-- Art. 6 Abs. 3: den freien Wettbewerb einschränkendes Verhalten (Kartellrecht). -/
  | wettbewerbsbeschraenkung
deriving DecidableEq, Repr

/-- Lesarten zur Reichweite der Rechtswahlsperre des Art. 6 Abs. 4 im Fall des Art. 6 Abs. 2. -/
inductive LesartArt6Abs4BeiAbs2 where
  /-- Strenger Wortlaut („Von dem nach diesem Artikel anzuwendenden Recht“): sperrt Art. 14
      auch bei rein bilateralem unlauterem Wettbewerb nach Art. 6 Abs. 2. -/
  | wortlautGesamterArt6
  /-- Teleologische Auslegung: der Verweis auf Art. 4 in Art. 6 Abs. 2 dient allein
      Individualinteressen und erlaubt deshalb eine Rechtswahl nach Art. 14. -/
  | teleologischAusnahmeAbs2
deriving DecidableEq, Repr

/-- Art. 6 Abs. 4: Sperrt die Rechtswahlsperre des Art. 6 Abs. 4 eine Rechtswahl nach Art. 14
    für die gegebene Fallgruppe des Art. 6?
    * `.ja`: Art. 6 Abs. 4 sperrt jede Rechtswahl absolut (für Abs. 1 und Abs. 3 unter beiden
      Lesarten stets `.ja`, für Abs. 2 unter der Wortlautlesart ebenfalls `.ja`).
    * `.nein`: Art. 6 Abs. 4 sperrt im teleologischen Zweig bei Art. 6 Abs. 2 *nicht*; dies
      bedeutet nicht, dass die Rechtswahl bereits wirksam wäre — die Voraussetzungen des Art. 14
      (Zeitpunkt, Kommerzialität, freies Aushandeln, Ausdrücklichkeit) sind gesondert zu prüfen
      (vgl. `art14RechtswahlWirksam` in `SonstigeUndRechtswahl.lean`). -/
def art6Abs4Sperrt (l : LesartArt6Abs4BeiAbs2) : Art6Fallgruppe → Ergebnis
  | .unlautererWettbewerbMarkt => .ja
  | .wettbewerbsbeschraenkung => .ja
  | .unlautererWettbewerbBilateral =>
    match l with
    | .wortlautGesamterArt6 => .ja
    | .teleologischAusnahmeAbs2 => .nein

/-- Sachverhalt zur Prüfung des kartellrechtlichen Klägereinheitswahlrechts nach
    Art. 6 Abs. 3 Buchst. b. -/
structure KartellWahlrechtFall where
  /-- Mitgliedstaat des angerufenen Gerichts (muss nach Art. 1 Abs. 4 ein Rom-II-Mitgliedstaat
      sein, also nicht Dänemark). -/
  forum : Mitgliedstaat
  /-- Wird der Markt in mehr als einem Staat beeinträchtigt oder wahrscheinlich beeinträchtigt? -/
  mehrereMaerkteBeeintraechtigt : Bool
  /-- Klagt der Geschädigte vor einem Gericht im Mitgliedstaat des Wohnsitzes des Beklagten? -/
  klageAmWohnsitzBeklagter : Bool
  /-- Gehört der Markt im Forum-Mitgliedstaat zu den unmittelbar und wesentlich beeinträchtigten
      Märkten? (`none` → `.offen`). -/
  forumMarktUnmittelbarUndWesentlich : Option Bool
  /-- Klagt der Kläger vor diesem Gericht gegen mehr als einen Beklagten? -/
  mehrereBeklagte : Bool
  /-- Bei mehreren Beklagten: beeinträchtigt das den Anspruch gegen *jeden* Beklagten begründende
      Verhalten auch den Markt im Forum-Mitgliedstaat unmittelbar und wesentlich?
      (`none` → `.offen`). -/
  jederBeklagteBeeintraechtigtForumMarkt : Option Bool
deriving DecidableEq, Repr

/-- Art. 6 Abs. 3 Buchst. b: Darf der Geschädigte seinen Anspruch auf das Recht des Mitgliedstaats
    des angerufenen Gerichts (*lex fori*) stützen? -/
def art6_3_b_lexForiWahlZulaessig (k : KartellWahlrechtFall) : Ergebnis :=
  if !istRomIIMitgliedstaat (.mitgliedstaat k.forum) then .nein
  else if !k.mehrereMaerkteBeeintraechtigt || !k.klageAmWohnsitzBeklagter then .nein
  else if k.mehrereBeklagte && k.jederBeklagteBeeintraechtigtForumMarkt == some false then .nein
  else
    match k.forumMarktUnmittelbarUndWesentlich with
    | some false => .nein
    | none => .offen
    | some true =>
      if !k.mehrereBeklagte then .ja
      else
        match k.jederBeklagteBeeintraechtigtForumMarkt with
        | some true => .ja
        | some false => .nein
        | none => .offen

/-- Fallkonstellationen für das Wettbewerbsstatut nach Art. 6 Abs. 1–3. -/
inductive WettbewerbFall where
  /-- Art. 6 Abs. 1: marktbezogener unlauterer Wettbewerb mit betroffenen Marktstaat. -/
  | unlauterMarkt (marktort : Staat)
  /-- Art. 6 Abs. 2: ausschließlich ein bestimmter Wettbewerber betroffen (Verweis auf Art. 4). -/
  | unlauterBilateral (delikt : DeliktFall)
  /-- Art. 6 Abs. 3 Buchst. a: Kartellverstoß mit Wirkung auf einem bestimmten Markt. -/
  | kartellEinzelmarkt (marktort : Staat)
  /-- Art. 6 Abs. 3 Buchst. b: Kartellverstoß auf mehreren Märkten mit Entscheidung des Klägers
      über die Ausübung des Einheitswahlrechts zugunsten der *lex fori* (`klaegerWaehltLexFori`);
      für den einzelnen betroffenen Markt `teilMarktStaat` gilt ohne wirksame Wahl dessen Recht
      (Mosaikprinzip nach Buchst. a). -/
  | kartellMehrmarkt (wahlFall : KartellWahlrechtFall)
      (klaegerWaehltLexFori : Bool) (teilMarktStaat : Staat)
deriving DecidableEq, Repr

/-- Art. 6 Abs. 1–3: Bestimmt das anzuwendende Sachrecht bei unlauterem Wettbewerb und
    Wettbewerbsbeschränkungen. -/
def art6WettbewerbRecht : WettbewerbFall → Rechtsbestimmung
  | .unlauterMarkt marktort => .recht marktort
  | .unlauterBilateral delikt => art4DeliktRecht delikt
  | .kartellEinzelmarkt marktort => .recht marktort
  | .kartellMehrmarkt wahlFall klaegerWaehltLexFori teilMarktStaat =>
    if !klaegerWaehltLexFori then .recht teilMarktStaat
    else
      match art6_3_b_lexForiWahlZulaessig wahlFall with
      | .ja => .recht (.mitgliedstaat wahlFall.forum)
      | .nein => .recht teilMarktStaat
      | .offen => .offen

/-! ## Umweltschädigung (Art. 7) -/

/-- Sachverhalt zur Bestimmung des Umweltstatuts nach Art. 7. -/
structure UmweltFall where
  /-- Staat des schadensbegründenden Ereignisses (Handlungsort — vom Geschädigten einseitig
      wählbar). -/
  handlungsort : Staat
  /-- Staat des Schadenseintritts (Erfolgsort nach Art. 4 Abs. 1 — gesetzlicher Regelfall). -/
  erfolgsort : Staat
  /-- Gemeinsamer gewöhnlicher Aufenthalt (falls vorhanden) — nach Art. 7 ausdrücklich
      *unbeachtlich*, da Art. 7 nur auf Art. 4 Abs. 1 (nicht auf Abs. 2 oder 3) verweist. -/
  aufenthaltHaftpflichtiger : Staat
  aufenthaltGeschaedigter : Staat
  /-- Hat der Geschädigte sich entschieden, seinen Anspruch auf das Recht des Handlungsorts zu
      stützen? (`none` → Wahl noch nicht ausgeübt / ungeklärt → `.offen`). -/
  geschaedigterWaehltHandlungsort : Option Bool
deriving DecidableEq, Repr

/-- Art. 7: Bestimmt das auf eine Umweltschädigung (oder daraus herrührende Personen- oder
    Sachschäden) anzuwendende Sachrecht. -/
def art7UmweltRecht (u : UmweltFall) : Rechtsbestimmung :=
  match u.geschaedigterWaehltHandlungsort with
  | some true => .recht u.handlungsort
  | some false => .recht u.erfolgsort
  | none => .offen

/-! ## Verletzung von Rechten des geistigen Eigentums (Art. 8) -/

/-- Sachverhalt zur Bestimmung des Immaterialgüterstatuts nach Art. 8. -/
inductive GeistigesEigentumFall where
  /-- Art. 8 Abs. 1: nationales oder sonstiges nicht gemeinschaftsweit einheitliches Schutzrecht;
      maßgeblich ist das Schutzland (*lex loci protectionis*). -/
  | schutzland (schutzlandStaat : Staat)
  /-- Art. 8 Abs. 2: gemeinschaftsweit einheitliches Schutzrecht (z. B. Unionsmarke,
      Gemeinschaftsgeschmacksmuster);
      * `durchUnionsrechtsaktGeregelt = true`: die Frage ist im einschlägigen Unionsrechtsakt
        selbst geregelt, sodass dieser unmittelbar gilt (`.unionsrechtsaktUnmittelbar`, kein
        Rückgriff auf nationales Recht nach Art. 8 Abs. 2).
      * `durchUnionsrechtsaktGeregelt = false`: für dort nicht geregelte Fragen gilt das Recht
        des Staates, in dem die Verletzung begangen wurde (`verletzungsort`). Nach EuGH
        *Nintendo/BigBen* (verb. Rs. C-24/16 und C-25/16, Urteil vom 27. 9. 2017) ist
        `verletzungsort` der Ort der ursprünglichen Verletzungshandlung aufgrund einer
        Gesamtwürdigung des Verhaltens des jeweiligen Beklagten — es gilt ein einheitliches
        Recht je Beklagtem, keine Mosaikbetrachtung. -/
  | einheitlichesUnionsrecht (durchUnionsrechtsaktGeregelt : Bool) (verletzungsort : Staat)
deriving DecidableEq, Repr

/-- Art. 8 Abs. 1 und 2: Bestimmt das auf die Verletzung von Rechten des geistigen Eigentums
    anzuwendende Recht. Für vom einheitlichen Unionsrechtsakt selbst geregelte Fragen liefert
    die Funktion `.unionsrechtsaktUnmittelbar` (unmittelbare Geltung des Unionsrechtsakts ohne
    Art.-8-Abs.-2-Rückgriff auf nationales Recht). -/
def art8GeistigesEigentumRecht : GeistigesEigentumFall → Rechtsbestimmung
  | .schutzland s => .recht s
  | .einheitlichesUnionsrecht true _ => .unionsrechtsaktUnmittelbar
  | .einheitlichesUnionsrecht false verletzungsort => .recht verletzungsort

/-- Art. 8 Abs. 3: Eine Abweichung vom nach Art. 8 anzuwendenden Recht durch eine Vereinbarung
    nach Art. 14 ist stets unzulässig. -/
def art8RechtswahlZulaessig : Ergebnis := .nein

/-! ## Arbeitskampfmaßnahmen (Art. 9) -/

/-- Sachverhalt zur Bestimmung des Arbeitskampfstatuts nach Art. 9. -/
structure ArbeitskampfFall where
  /-- Gewöhnlicher Aufenthalt der haftpflichtigen Person (Art. 4 Abs. 2). -/
  aufenthaltHaftpflichtiger : Staat
  /-- Gewöhnlicher Aufenthalt der geschädigten Person (Art. 4 Abs. 2). -/
  aufenthaltGeschaedigter : Staat
  /-- Staat, in dem die Arbeitskampfmaßnahme erfolgen soll oder erfolgt ist. -/
  arbeitskampfort : Staat
deriving DecidableEq, Repr

/-- Art. 9 i. V. m. Art. 4 Abs. 2: Bestimmt das auf Schäden aus bevorstehenden oder durchgeführten
    Arbeitskampfmaßnahmen anzuwendende Sachrecht (Vorrang Art. 4 Abs. 2, keine Ausweichklausel). -/
def art9ArbeitskampfRecht (a : ArbeitskampfFall) : Rechtsbestimmung :=
  if a.aufenthaltHaftpflichtiger == a.aufenthaltGeschaedigter then
    .recht a.aufenthaltHaftpflichtiger
  else
    .recht a.arbeitskampfort

/-! ## Sätze und Gegenbeispiele -/

/-- Art. 5 Abs. 1 („Unbeschadet des Artikels 4 Absatz 2“): Haben Haftpflichtiger und Geschädigter
    denselben gewöhnlichen Aufenthalt, verdrängt dieser die gesamte Produkthaftungskaskade
    einschließlich des Vorhersehbarkeits-Vorbehalts (sofern keine Ausweichklausel nach Abs. 2
    greift). -/
theorem art5_1_art4_abs2_vorrang (p : ProdukthaftungFall)
    (hGem : p.aufenthaltHaftpflichtiger = p.aufenthaltGeschaedigter)
    (hKeineAusweich : p.offensichtlichEngereVerbindung = some false) :
    art5ProdukthaftungRecht p = .recht p.aufenthaltHaftpflichtiger := by
  simp [art5ProdukthaftungRecht, art5Abs1Staat, wendeAusweichklauselAn, hGem, hKeineAusweich]

/-- Art. 5 Abs. 1 UAbs. 2 (Vorhersehbarkeits-Vorbehalt): Konnte der Haftpflichtige das
    Inverkehrbringen im nach Buchst. a, b oder c berufenen Staat vernünftigerweise nicht
    voraussehen, gilt sein gewöhnlicher Aufenthalt (sofern kein gemeinsamer Aufenthalt und
    keine Ausweichklausel eingreift). -/
theorem art5_1_unvorhersehbares_inverkehrbringen_aufenthalt_haftpflichtiger
    (p : ProdukthaftungFall) (k : Staat)
    (hNichtGem : p.aufenthaltHaftpflichtiger ≠ p.aufenthaltGeschaedigter)
    (hKask : art5Kaskade p = some k)
    (hUnvorhersehbar : p.inverkehrbringenVorhersehbar = some false)
    (hKeineAusweich : p.offensichtlichEngereVerbindung = some false) :
    art5ProdukthaftungRecht p = .recht p.aufenthaltHaftpflichtiger := by
  have hBeq : (p.aufenthaltHaftpflichtiger == p.aufenthaltGeschaedigter) = false :=
    beq_false_of_ne hNichtGem
  simp [art5ProdukthaftungRecht, art5Abs1Staat, wendeAusweichklauselAn,
        hBeq, hKask, hUnvorhersehbar, hKeineAusweich]

/-- Art. 5 Abs. 1 (Restlücke der Kaskade): Wurde das Produkt in keinem der drei in Buchst. a–c
    genannten Staaten in Verkehr gebracht und besteht kein gemeinsamer gewöhnlicher Aufenthalt,
    enthält Art. 5 Abs. 1 keine ausdrückliche Auffanganknüpfung (die Literatur vertritt teils den
    Rückgriff auf Art. 4 nach h. M. wegen „Soweit … nichts anderes vorgesehen“ in Art. 4 Abs. 1,
    teils eine Analogie zu Art. 5 Abs. 1 UAbs. 2); das Modell antwortet daher ehrlich mit `.offen`.
    Vorrangig bleibt nach Art. 28 Abs. 1 ggf. das Haager Produkthaftungsübereinkommen 1973 (u. a.
    in FR, NL, ES, LU, FI, SI, HR). -/
theorem art5_1_kaskade_dreifach_negativ_offen (p : ProdukthaftungFall)
    (hNichtGem : p.aufenthaltHaftpflichtiger ≠ p.aufenthaltGeschaedigter)
    (ha : p.inVerkehrBeiGeschaedigtem = false)
    (hb : p.inVerkehrAmErwerbsort = false)
    (hc : p.inVerkehrAmErfolgsort = false) :
    art5ProdukthaftungRecht p = .offen := by
  have hBeq : (p.aufenthaltHaftpflichtiger == p.aufenthaltGeschaedigter) = false :=
    beq_false_of_ne hNichtGem
  simp [art5ProdukthaftungRecht, art5Abs1Staat, art5Kaskade, hBeq, ha, hb, hc]

/-- Beispiele zur Produkthaftung nach Art. 5: alle drei Kaskadenstufen (a, b, c),
    Vorhersehbarkeits-Vorbehalt, Vorrang Art. 4 Abs. 2, Ausweichklausel Abs. 2 und offene
    Restkonstellation. -/
theorem art5_produkthaftung_beispiele :
    let basis : ProdukthaftungFall := {
      aufenthaltHaftpflichtiger := .drittstaat "US"
      aufenthaltGeschaedigter := .mitgliedstaat .DE
      erwerbsort := .mitgliedstaat .FR
      erfolgsort := .mitgliedstaat .IT
      inVerkehrBeiGeschaedigtem := true
      inVerkehrAmErwerbsort := true
      inVerkehrAmErfolgsort := true
      inverkehrbringenVorhersehbar := some true
      offensichtlichEngereVerbindung := some false
      engereVerbindungStaat := none
    }
    -- Stufe a: Aufenthalt des Geschädigten (DE)
    art5ProdukthaftungRecht basis = .recht (.mitgliedstaat .DE) ∧
    -- Stufe b: Erwerbsort (FR), wenn nicht in DE in Verkehr gebracht
    art5ProdukthaftungRecht { basis with inVerkehrBeiGeschaedigtem := false } =
      .recht (.mitgliedstaat .FR) ∧
    -- Stufe c: Erfolgsort (IT), wenn weder in DE noch in FR in Verkehr gebracht
    art5ProdukthaftungRecht { basis with
      inVerkehrBeiGeschaedigtem := false, inVerkehrAmErwerbsort := false } =
      .recht (.mitgliedstaat .IT) ∧
    -- Vorhersehbarkeits-Vorbehalt -> Aufenthalt des Haftpflichtigen (US)
    art5ProdukthaftungRecht { basis with inverkehrbringenVorhersehbar := some false } =
      .recht (.drittstaat "US") ∧
    -- Ungeklärte Vorhersehbarkeit -> .offen
    art5ProdukthaftungRecht { basis with inverkehrbringenVorhersehbar := none } = .offen ∧
    -- Alle drei Kaskadenstufen negativ -> .offen
    art5ProdukthaftungRecht { basis with
      inVerkehrBeiGeschaedigtem := false
      inVerkehrAmErwerbsort := false
      inVerkehrAmErfolgsort := false } = .offen ∧
    -- Vorrang Art. 4 Abs. 2 -> gemeinsamer Aufenthalt (DE)
    art5ProdukthaftungRecht { basis with aufenthaltHaftpflichtiger := .mitgliedstaat .DE } =
      .recht (.mitgliedstaat .DE) ∧
    -- Ausweichklausel Art. 5 Abs. 2 (z. B. Vertrag nach AT) verdrängt Abs. 1
    art5ProdukthaftungRecht { basis with
      offensichtlichEngereVerbindung := some true
      engereVerbindungStaat := some (.mitgliedstaat .AT) } =
      .recht (.mitgliedstaat .AT) := by
  decide

/-- Art. 6 Abs. 4: Für marktbezogenen unlauteren Wettbewerb (Abs. 1) und Wettbewerbsbeschränkungen
    (Abs. 3) sperrt Art. 6 Abs. 4 jede Rechtswahl nach Art. 14 unter beiden Lesarten (`.ja`);
    im bilateralen Verweisungsfall des Art. 6 Abs. 2 divergieren Wortlautlesart (`.ja`) und
    teleologische Lesart (`.nein`, sodass Art. 14 gesondert zu prüfen ist). -/
theorem art6_4_rechtswahlsperre_und_abs2_divergenz (l : LesartArt6Abs4BeiAbs2) :
    art6Abs4Sperrt l .unlautererWettbewerbMarkt = .ja ∧
    art6Abs4Sperrt l .wettbewerbsbeschraenkung = .ja ∧
    art6Abs4Sperrt .wortlautGesamterArt6 .unlautererWettbewerbBilateral = .ja ∧
    art6Abs4Sperrt .teleologischAusnahmeAbs2 .unlautererWettbewerbBilateral = .nein := by
  cases l <;> decide

/-- Art. 6 Abs. 3 Buchst. b (Mehrbeklagten-Schranke): Klagt der Geschädigte gegen mehrere
    Beklagte und beeinträchtigt auch nur ein Beklagter den Forum-Markt nicht unmittelbar und
    wesentlich, ist das Einheitswahlrecht zugunsten der *lex fori* ausgeschlossen. -/
theorem art6_3_b_mehrbeklagten_schranke (k : KartellWahlrechtFall)
    (hMehr : k.mehrereBeklagte = true)
    (hNichtJeder : k.jederBeklagteBeeintraechtigtForumMarkt = some false) :
    art6_3_b_lexForiWahlZulaessig k = .nein := by
  unfold art6_3_b_lexForiWahlZulaessig
  by_cases h1 : (!istRomIIMitgliedstaat (.mitgliedstaat k.forum)) = true
  · simp [h1]
  · by_cases h2 : (!k.mehrereMaerkteBeeintraechtigt || !k.klageAmWohnsitzBeklagter) = true
    · simp [h1, h2]
    · simp [h1, h2, hMehr, hNichtJeder]

/-- Beispiele zu Art. 6: Marktort (Abs. 1), Bilateralausschluss mit Verweis auf Art. 4 (Abs. 2),
    Kartellrecht Einzel- und Mehrmarkt inkl. Klägereinheitswahlrecht und Dänemark-Schranke. -/
theorem art6_wettbewerb_beispiele :
    let kartellBasis : KartellWahlrechtFall := {
      forum := .DE
      mehrereMaerkteBeeintraechtigt := true
      klageAmWohnsitzBeklagter := true
      forumMarktUnmittelbarUndWesentlich := some true
      mehrereBeklagte := false
      jederBeklagteBeeintraechtigtForumMarkt := none
    }
    let bilateralDelikt : DeliktFall := {
      handlungsort := .mitgliedstaat .FR
      erfolgsort := .mitgliedstaat .IT
      indirekterFolgeort := none
      aufenthaltHaftpflichtiger := .mitgliedstaat .DE
      aufenthaltGeschaedigter := .mitgliedstaat .DE
      offensichtlichEngereVerbindung := some false
      engereVerbindungStaat := none
    }
    -- Abs. 1: Marktortprinzip
    art6WettbewerbRecht (.unlauterMarkt (.mitgliedstaat .AT)) = .recht (.mitgliedstaat .AT) ∧
    -- Abs. 2: Verweis auf Art. 4 -> gemeinsamer Aufenthalt DE schlägt Erfolgsort IT
    art6WettbewerbRecht (.unlauterBilateral bilateralDelikt) = .recht (.mitgliedstaat .DE) ∧
    -- Abs. 3 Buchst. a: Kartell Einzelmarkt
    art6WettbewerbRecht (.kartellEinzelmarkt (.mitgliedstaat .NL)) = .recht (.mitgliedstaat .NL) ∧
    -- Abs. 3 Buchst. b: wirksame Wahl der lex fori (DE) statt Teilmarkt (FR)
    art6WettbewerbRecht (.kartellMehrmarkt kartellBasis true (.mitgliedstaat .FR)) =
      .recht (.mitgliedstaat .DE) ∧
    -- Abs. 3 Buchst. b: ohne Wahl bleibt Teilmarkt (FR)
    art6WettbewerbRecht (.kartellMehrmarkt kartellBasis false (.mitgliedstaat .FR)) =
      .recht (.mitgliedstaat .FR) ∧
    -- Abs. 3 Buchst. b: Forum DK ist kein Rom-II-Mitgliedstaat -> Wahl unzulässig
    art6_3_b_lexForiWahlZulaessig { kartellBasis with forum := .DK } = .nein ∧
    -- Abs. 3 Buchst. b: ungeklärte Wesentlichkeit -> .offen
    art6_3_b_lexForiWahlZulaessig
      { kartellBasis with forumMarktUnmittelbarUndWesentlich := none } = .offen ∧
    -- Abs. 3 Buchst. b: mehrere Beklagte, alle beeinträchtigen DE -> .ja; einer nicht -> .nein
    art6_3_b_lexForiWahlZulaessig { kartellBasis with
      mehrereBeklagte := true
      jederBeklagteBeeintraechtigtForumMarkt := some true } = .ja ∧
    art6_3_b_lexForiWahlZulaessig { kartellBasis with
      mehrereBeklagte := true
      jederBeklagteBeeintraechtigtForumMarkt := some false } = .nein := by
  decide

/-- Art. 7: Der Geschädigte hat bei Umweltschädigung ein einseitiges Wahlrecht zwischen
    Erfolgsort (Art. 4 Abs. 1) und Handlungsort; ein gemeinsamer gewöhnlicher Aufenthalt der
    Parteien (Art. 4 Abs. 2) verdrängt Art. 7 nicht. -/
theorem art7_einseitiges_wahlrecht_und_kein_art4_abs2 (u : UmweltFall) (c : Staat) :
    art7UmweltRecht { u with
      aufenthaltHaftpflichtiger := c
      aufenthaltGeschaedigter := c
      geschaedigterWaehltHandlungsort := some false } = .recht u.erfolgsort ∧
    art7UmweltRecht { u with
      aufenthaltHaftpflichtiger := c
      aufenthaltGeschaedigter := c
      geschaedigterWaehltHandlungsort := some true } = .recht u.handlungsort ∧
    art7UmweltRecht { u with geschaedigterWaehltHandlungsort := none } = .offen := by
  simp [art7UmweltRecht]

/-- Art. 8 Abs. 1–3: Schutzlandprinzip, Verletzungsort bei nicht geregelten Fragen einheitlicher
    Unionsschutzrechte (*Nintendo/BigBen*, C-24/16, C-25/16), unmittelbare Geltung des
    Unionsrechtsakts bei dort geregelten Fragen (`.unionsrechtsaktUnmittelbar`) sowie absolute
    Unabdingbarkeit nach Abs. 3. -/
theorem art8_geistiges_eigentum_beispiele :
    art8GeistigesEigentumRecht (.schutzland (.mitgliedstaat .DE)) = .recht (.mitgliedstaat .DE) ∧
    art8GeistigesEigentumRecht (.schutzland (.drittstaat "JP")) = .recht (.drittstaat "JP") ∧
    art8GeistigesEigentumRecht
      (.einheitlichesUnionsrecht false (.mitgliedstaat .ES)) = .recht (.mitgliedstaat .ES) ∧
    art8GeistigesEigentumRecht
      (.einheitlichesUnionsrecht true (.mitgliedstaat .ES)) = .unionsrechtsaktUnmittelbar ∧
    art8RechtswahlZulaessig = .nein := by
  decide

/-- Art. 9: Vorrang des gemeinsamen gewöhnlichen Aufenthalts (Art. 4 Abs. 2) vor dem
    Arbeitskampfort; ohne gemeinsamen Aufenthalt gilt das Recht des Arbeitskampforts. -/
theorem art9_arbeitskampf_vorrang_und_beispiel (a : ArbeitskampfFall) :
    (a.aufenthaltHaftpflichtiger = a.aufenthaltGeschaedigter →
      art9ArbeitskampfRecht a = .recht a.aufenthaltHaftpflichtiger) ∧
    (a.aufenthaltHaftpflichtiger ≠ a.aufenthaltGeschaedigter →
      art9ArbeitskampfRecht a = .recht a.arbeitskampfort) := by
  constructor
  · intro h
    simp [art9ArbeitskampfRecht, h]
  · intro h
    have hBeq : (a.aufenthaltHaftpflichtiger == a.aufenthaltGeschaedigter) = false :=
      beq_false_of_ne h
    simp [art9ArbeitskampfRecht, hBeq]

end EuLawLean.RomII
