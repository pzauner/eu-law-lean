import EuLawLean.KlauselRL.MissbraeuchlichkeitUndAnhang

/-!
# Klauselrichtlinie 93/13/EWG: Unverbindlichkeit, Rechtswahl, Verbandsklagen, Mindestharmonisierung und Omnibus-Sanktionen (Art. 6–8b RL 93/13/EWG)

Fassung: Konsolidierte Fassung vom 28. 5. 2022 (`01993L0013-20220528`, einschließlich Art. 8a aus
RL 2011/83/EU und Art. 8b aus der Omnibus-Richtlinie (EU) 2019/2161) der Richtlinie 93/13/EWG des
Rates vom 5. April 1993 über mißbräuchliche Klauseln in Verbraucherverträgen (ABl. L 95 vom
21. 4. 1993, S. 29); ergänzend Erstfassung ABl. L 95 vom 21. 4. 1993 (`31993L0013`) ausschließlich
für Erwägungsgründe (ErwG 12, ErwG 21, ErwG 22, ErwG 23 und ErwG 24).

Modelliert:
* Art. 6 Abs. 1 i. V. m. ErwG 21: Unverbindlichkeit missbräuchlicher Klauseln für den Verbraucher
  und Fortbestand des Restvertrags auf derselben Grundlage, sofern er ohne die missbräuchlichen
  Klauseln bestehen kann; explizite Lesarten-Trennung zwischen reinem Normwortlaut
  (`wortlautNationalOffen`) und der einheitlichen, gefestigten EuGH-Rechtsprechung
  (`eughRechtsprechung`):
  - Verbot der geltungserhaltenden Reduktion (*Banco Español de Crédito*, Rs. C-618/10);
  - Ausnahmsweise Ersetzung durch nationales dispositives Recht **nur**, wenn kumulativ der
    Vertrag ohne die Klausel nicht fortbestehen kann, die Gesamtnichtigkeit für den Verbraucher
    besonders nachteilig wäre, eine einschlägige dispositive Vorschrift besteht und der belehrte
    Verbraucher der Ersetzung nicht widerspricht (*Kásler*, Rs. C-26/13; *Dziubak*, Rs. C-260/18);
  - Verbot einer zeitlichen Begrenzung der Rückgewährwirkungen der Unverbindlichkeit (*Gutiérrez
    Naranjo*, Rs. C-154/15 — vgl. Dokumentation zur Rückabwicklung);
  - Ausschluss zusätzlicher Nutzungsentschädigung zugunsten des Gewerbetreibenden (insbesondere
    einer Bank) über die Kapitalrückgewähr und Verzugszinsen hinaus nach Gesamtnichtigkeit bei
    gleichzeitiger Offenheit für weitergehende Verbraucheransprüche (*Bank M.*, Rs. C-520/21).
* Art. 6 Abs. 2 i. V. m. ErwG 22: Drittlandsrechtswahl-Schranke (Verbraucher darf den Schutz der
  Richtlinie nicht verlieren, wenn Drittlandsrecht gewählt wurde und der Vertrag einen engen
  Zusammenhang mit dem Gebiet der Mitgliedstaaten aufweist).
* Art. 7 Abs. 1 bis 3 i. V. m. ErwG 23 und 24: angemessene und wirksame Mittel im Interesse der
  Verbraucher und Wettbewerber, Verbandsklagebefugnis berechtigter Personen/Organisationen gegen
  allgemein verwendete Klauseln, getrennte oder gemeinsame Klagen gegen mehrere Gewerbetreibende
  desselben Wirtschaftssektors oder ihre Verbände (bei Verwendung oder Empfehlung) sowie
  saubere Trennung zwischen (a) gerichtlicher **Prüfungspflicht von Amts wegen**
  (`gerichtlicheAmtspruefungPflicht`, EuGH *Océano Grupo* C-240/98, *Pannon* C-243/08, *Aziz*
  C-415/11) und (b) gerichtlicher **Nichtanwendungsfolge** unter Vorbehalt eines ausdrücklichen
  Verbraucherwiderspruchs nach gerichtlicher Belehrung (`gerichtlicheNichtanwendungPflicht`, EuGH
  *Pannon* C-243/08).
* Art. 8 und Art. 8a i. V. m. ErwG 12: Mindestharmonisierung (Zulässigkeit strengerer, mit dem
  Vertrag vereinbarer nationaler Vorschriften für ein höheres Verbraucherschutzniveau) sowie
  Notifizierungspflicht gegenüber der Kommission (insbesondere bei Ausdehnung auf individuell
  ausgehandelte Klauseln, auf die Preisangemessenheit oder bei nationalen Klausellisten).
* Art. 8b Abs. 1 bis 6 (eingefügt durch RL (EU) 2019/2161): wirksame, verhältnismäßige und
  abschreckende Sanktionen (Abs. 1), mitgliedstaatliche Beschränkungsoption auf nationale schwarze
  Listen und Weiterverwendung nach rechtskräftiger Art.-7-Abs.-2-Entscheidung (Abs. 2 — mit
  ausdrücklichem Vorbehalt „Unbeschadet des Absatzes 2“ auch für Abs. 4!), nicht abschließende
  Zumessungskriterien (Abs. 3), **4-%-Jahresumsatz-Höchstbetrag** in den betreffenden
  Mitgliedstaaten bei koordinierten CPC-Verstößen nach Art. 21 VO (EU) 2017/2394 (Abs. 4,
  einschließlich Nullumsatz-Grenzfall) versus **2-Mio.-EUR-Auffanghöchstbetrag** allein bei
  Nichtverfügbarkeit von Umsatzinformationen (Abs. 5), Mitteilungsstichtag 28. November 2021
  (Abs. 6) sowie Anwendungsbeginn 28. Mai 2022 gemäß externem Art. 7 Abs. 1 UAbs. 2 RL (EU)
  2019/2161.

Lesarten:
* `LesartArt6Folge`: trennt transparent zwischen dem bloßen Richtlinienwortlaut
  (`wortlautNationalOffen`) und der einheitlichen EuGH-Rechtsprechung (`eughRechtsprechung`:
  Verbot geltungserhaltender Reduktion nach *Banco Español* C-618/10 kombiniert mit eng begrenzter
  dispositiver Lückenfüllung nach *Kásler* C-26/13 und *Dziubak* C-260/18).
* `LesartBankM`: trennt den Schweigen-Wortlaut des Art. 6 Abs. 1 (`wortlautArt6Abs1Offen`) von
  der asymmetrischen Rückabwicklungsregel nach EuGH *Bank M.* C-520/21 (`eughBankMC520_21`).
* `LesartAmtspruefung`: trennt den Normtext des Art. 7 (`wortlautOhneAmtspruefung`) von der
  gefestigten EuGH-Rechtsprechung zur Amtsprüfung und *Pannon*-Nichtanwendungspflicht
  (`eughAmtspruefungPflicht`).

Nicht modelliert:
* Einzelheiten des nationalen Bereicherungs-, Verjährungs- und Zivilprozessrechts (z. B.
  Verjährungsbeginn für Verbraucher- vs. Bankansprüche, Vollstreckungsgegenklagen,
  Streitwertregeln; vgl. zur zeitlichen Unbegrenztheit der Rückabwicklung EuGH *Gutiérrez Naranjo*
  C-154/15).
* Einzelheiten des CPC-Koordinierungsverfahrens nach Art. 21 VO (EU) 2017/2394 sowie der
  Verbandsklagerichtlinie (EU) 2020/1828 jenseits von Art. 7 und Art. 8b.
* Konkrete Strafzumessung im Einzelfall anhand der beispielhaften Kriterien des Art. 8b Abs. 3
  Buchst. a bis f; modelliert werden der gesetzliche Mindesthöchstbetrag und die
  Sanktionierbarkeit.
* Eurocent-Bruchteile bei den Geldbußen- und Umsatzbeträgen des Art. 8b Abs. 4–5: sämtliche
  Beträge (`jahresumsatzBetroffeneMS_EUR`, `nationalerHoechstbetragEUR`) werden exakt in **ganzen
  Euro (`Nat`, ohne Eurocents)** modelliert.
* Wertende Begriffe („kann ohne die mißbräuchlichen Klauseln bestehen“, „enger Zusammenhang mit
  dem Gebiet der Mitgliedstaaten“, „besonders nachteilig für den Verbraucher“, „mit dem Vertrag
  vereinbar“): diese werden ehrlich als `Option Bool` ohne Vorbelegung geführt.
-/

namespace EuLawLean.KlauselRL

open EuLawLean

/-- Mitteilungsstichtag des Art. 8b Abs. 6 (eingefügt durch Omnibus-RL (EU) 2019/2161):
    28. November 2021 (`20211128`). -/
def stichtagArt8bMitteilung : DatumZahl := 20211128

/-- Anwendungsbeginn der durch die Omnibus-Richtlinie (EU) 2019/2161 eingefügten Sanktionsregeln
    des Art. 8b: 28. Mai 2022 (`20220528`, externer Art. 7 Abs. 1 UAbs. 2 RL (EU) 2019/2161 —
    nicht im konsolidierten Normtext `01993L0013-20220528` selbst enthalten). -/
def stichtagArt8bAnwendung : DatumZahl := 20220528

/-- Fester Mindest-Höchstbetrag für Geldbußen nach Art. 8b Abs. 5 bei fehlenden Informationen über
    den Jahresumsatz (in ganzen Euro, ohne Eurocents): 2 000 000 EUR. -/
def mindestHoechstbetragFestEUR : Nat := 2000000

/-- Jahresumsatz in den betreffenden Mitgliedstaaten (in ganzen Euro, ohne Eurocents), bei dem
    4 % exakt 2 000 000 EUR entsprechen: 50 000 000 EUR (`4 % × 50 000 000 = 2 000 000`). -/
def umsatzAequivalenzGrenzeEUR : Nat := 50000000

/-! ## Wörtliche Zitate (`01993L0013-20220528`; Erwägungsgründe aus `31993L0013`) -/

def art6_1 : Zitat := zitat "01993L0013-20220528" "Art. 6 Abs. 1"
  "Die Mitgliedstaaten sehen vor, daß mißbräuchliche Klauseln in Verträgen, die ein \
  Gewerbetreibender mit einem Verbraucher geschlossen hat, für den Verbraucher unverbindlich sind, \
  und legen die Bedingungen hierfür in ihren innerstaatlichen Rechtsvorschriften fest; sie sehen \
  ferner vor, daß der Vertrag für beide Parteien auf derselben Grundlage bindend bleibt, wenn er \
  ohne die mißbräuchlichen Klauseln bestehen kann."

def art6_2 : Zitat := zitat "01993L0013-20220528" "Art. 6 Abs. 2"
  "Die Mitgliedstaaten treffen die erforderlichen Maßnahmen, damit der Verbraucher den durch diese \
  Richtlinie gewährten Schutz nicht verliert, wenn das Recht eines Drittlands als das auf den \
  Vertrag anzuwendende Recht gewählt wurde und der Vertrag einen engen Zusammenhang mit dem Gebiet \
  der Mitgliedstaaten aufweist."

def art7_1 : Zitat := zitat "01993L0013-20220528" "Art. 7 Abs. 1"
  "Die Mitgliedstaaten sorgen dafür, daß im Interesse der Verbraucher und der gewerbetreibenden \
  Wettbewerber angemessene und wirksame Mittel vorhanden sind, damit der Verwendung mißbräuchlicher \
  Klauseln durch einen Gewerbetreibenden in den Verträgen, die er mit Verbrauchern schließt, ein \
  Ende gesetzt wird."

def art7_2 : Zitat := zitat "01993L0013-20220528" "Art. 7 Abs. 2"
  "Die in Absatz 1 genannten Mittel müssen auch Rechtsvorschriften einschließen, wonach Personen \
  oder Organisationen, die nach dem innerstaatlichen Recht ein berechtigtes Interesse am Schutz der \
  Verbraucher haben, im Einklang mit den einzelstaatlichen Rechtsvorschriften die Gerichte oder die \
  zuständigen Verwaltungsbehörden anrufen können, damit diese darüber entscheiden, ob \
  Vertragsklauseln, die im Hinblick auf eine allgemeine Verwendung abgefaßt wurden, mißbräuchlich \
  sind, und angemessene und wirksame Mittel anwenden, um der Verwendung solcher Klauseln ein Ende \
  zu setzen."

def art7_3 : Zitat := zitat "01993L0013-20220528" "Art. 7 Abs. 3"
  "Die in Absatz 2 genannten Rechtsmittel können sich unter Beachtung der einzelstaatlichen \
  Rechtsvorschriften getrennt oder gemeinsam gegen mehrere Gewerbetreibende desselben \
  Wirtschaftssektors oder ihre Verbände richten, die gleiche allgemeine Vertragsklauseln oder \
  ähnliche Klauseln verwenden oder deren Verwendung empfehlen."

def art8 : Zitat := zitat "01993L0013-20220528" "Art. 8"
  "Die Mitgliedstaaten können auf dem durch diese Richtlinie geregelten Gebiet mit dem Vertrag \
  vereinbare strengere Bestimmungen erlassen, um ein höheres Schutzniveau für die Verbraucher zu \
  gewährleisten."

def art8a_1 : Zitat := zitat "01993L0013-20220528" "Art. 8a Abs. 1"
  "Erlässt ein Mitgliedstaat Vorschriften nach Artikel 8, so setzt er die Kommission hiervon sowie \
  von allen nachfolgenden Änderungen in Kenntnis, insbesondere wenn diese Vorschriften: — die \
  Missbräuchlichkeitsprüfung auf individuell ausgehandelte Vertragsklauseln oder auf die \
  Angemessenheit des Preises oder des Entgelts ausdehnen; — Listen mit Vertragsklauseln, die als \
  missbräuchlich gelten, enthalten."

def art8a_2 : Zitat := zitat "01993L0013-20220528" "Art. 8a Abs. 2"
  "Die Kommission stellt sicher, dass die in Absatz 1 genannten Informationen den Verbrauchern und \
  den Unternehmern leicht zugänglich sind, u. a. auf einer speziellen Webseite."

def art8b_1 : Zitat := zitat "01993L0013-20220528" "Art. 8b Abs. 1"
  "Die Mitgliedstaaten erlassen Vorschriften über Sanktionen, die bei Verstößen gegen die gemäß \
  dieser Richtlinie erlassenen nationalen Vorschriften zu verhängen sind, und treffen alle für die \
  Anwendung der Sanktionen erforderlichen Maßnahmen. Die vorgesehenen Sanktionen müssen wirksam, \
  verhältnismäßig und abschreckend sein."

def art8b_2 : Zitat := zitat "01993L0013-20220528" "Art. 8b Abs. 2"
  "Die Mitgliedstaaten können diese Sanktionen auf die Fälle beschränken, in denen die \
  Vertragsklauseln nach nationalem Recht ausdrücklich als in jedem Fall missbräuchlich anzusehen \
  sind oder in denen ein Gewerbetreibender Vertragsklauseln, die in einer rechtskräftigen \
  Entscheidung gemäß Artikel 7 Absatz 2 für missbräuchlich befunden wurden, weiter verwendet."

def art8b_3 : Zitat := zitat "01993L0013-20220528" "Art. 8b Abs. 3"
  "Die Mitgliedstaaten stellen sicher, dass bei der Verhängung der Sanktionen als nicht \
  abschließend zu verstehende und beispielhafte Kriterien, sofern zutreffend, berücksichtigt \
  werden:"

def art8b_4 : Zitat := zitat "01993L0013-20220528" "Art. 8b Abs. 4"
  "Unbeschadet des Absatzes 2 dieses Artikels stellen die Mitgliedstaaten sicher, dass im Rahmen der \
  Verhängung von Sanktionen nach Artikel 21 der Verordnung (EU) 2017/2394 entweder Geldbußen im \
  Verwaltungsverfahren verhängt werden können oder gerichtliche Verfahren zur Verhängung einer \
  Geldbuße eingeleitet werden können oder beides erfolgen kann, wobei sich der Höchstbetrag solcher \
  Geldbußen auf mindestens 4 % des Jahresumsatzes des Gewerbetreibenden in dem (den) betreffenden \
  Mitgliedstaat(en) beläuft."

def art8b_5 : Zitat := zitat "01993L0013-20220528" "Art. 8b Abs. 5"
  "Für den Fall, dass eine Geldbuße gemäß Absatz 4 zu verhängen ist, jedoch keine Informationen über \
  den Jahresumsatz des Gewerbetreibenden verfügbar sind, sehen die Mitgliedstaaten die Möglichkeit \
  der Verhängung von Geldbußen mit einem Höchstbetrag von mindestens 2 Mio. EUR vor."

def art8b_6 : Zitat := zitat "01993L0013-20220528" "Art. 8b Abs. 6"
  "Die Mitgliedstaaten teilen der Kommission ihre Vorschriften und Maßnahmen nach Absatz 1 bis zum \
  28. November 2021 mit und unterrichten sie unverzüglich über etwaige spätere Änderungen dieser \
  Vorschriften und Maßnahmen."

def erwg12_mindestharmonisierung : Zitat := zitat "31993L0013" "ErwG 12"
  "Beim derzeitigen Stand der einzelstaatlichen Rechtsvorschriften kommt allerdings nur eine \
  teilweise Harmonisierung in Betracht. So gilt diese Richtlinie insbesondere nur für \
  Vertragsklauseln, die nicht einzeln ausgehandelt wurden. Den Mitgliedstaaten muß es freigestellt \
  sein, dem Verbraucher unter Beachtung des Vertrags einen besseren Schutz durch strengere \
  einzelstaatliche Vorschriften als den in dieser Richtlinie enthaltenen Vorschriften zu gewähren."

def erwg21_unverbindlichkeit : Zitat := zitat "31993L0013" "ErwG 21"
  "Wenn darartige Klauseln trotzdem verwendet werden, müssen sie für den Verbraucher unverbindlich \
  sein; die verbleibenden Klauseln müssen jedoch weiterhin gelten und der Vertrag im übrigen auf \
  der Grundlage dieser Klauseln für beide Teile verbindlich sein, sofern ein solches Fortbestehen \
  ohne die mißbräuchlichen Klauseln möglich ist."

def erwg22_drittland : Zitat := zitat "31993L0013" "ErwG 22"
  "In bestimmten Fällen besteht die Gefahr, daß dem Verbraucher der in dieser Richtlinie \
  aufgestellte Schutz entzogen wird, indem das Recht eines Drittlands zum anwendbaren Recht erklärt \
  wird. Es sollten daher in dieser Richtlinie Bestimmungen vorgesehen werden, die dies \
  ausschließen."

def erwg23_verbandsklage : Zitat := zitat "31993L0013" "ErwG 23"
  "Diese Möglichkeit bedeutet jedoch keine Vorabkontrolle der in einem beliebigen Wirtschaftssektor \
  verwendeten allgemeinen Bedingungen."

def erwg24_mittel : Zitat := zitat "31993L0013" "ErwG 24"
  "Die Gerichte oder Verwaltungsbehörden der Mitgliedstaaten müssen über angemessene und wirksame \
  Mittel verfügen, damit der Verwendung mißbräuchlicher Klauseln in Verbraucherverträgen ein Ende \
  gesetzt wird"

/-! ## 1. Unverbindlichkeit, Restvertrag und EuGH-Rechtsfolgen (Art. 6 Abs. 1) -/

/-- Rechtsfolge für Vertragsklausel und Gesamtvertrag nach Art. 6 Abs. 1. -/
inductive VertragsfolgeArt6 where
  /-- Klausel ist nicht missbräuchlich und bleibt unverändert wirksam. -/
  | klauselWirksam
  /-- Klausel ist für den Verbraucher unverbindlich; der Restvertrag bleibt auf derselben Grundlage
      für beide Parteien bindend (Art. 6 Abs. 1 Halbsatz 2). -/
  | klauselUnverbindlichRestvertragBesteht
  /-- Inhaltliche Umgestaltung / geltungserhaltende Reduktion der missbräuchlichen Klausel durch
      das Gericht (nach EuGH *Banco Español* C-618/10 unzulässig!). -/
  | geltungserhaltendeReduktion
  /-- Ausnahmsweise Ersetzung der weggefallenen Klausel durch eine dispositive nationale
      Rechtsvorschrift zum Schutz des Verbrauchers vor besonders nachteiliger Gesamtnichtigkeit
      (EuGH *Kásler* C-26/13). -/
  | ersetzungDurchDispositivesRecht
  /-- Gesamtvertrag ist unwirksam, da er ohne die missbräuchliche Klausel nicht bestehen kann und
      keine zulässige Lückenfüllung greift. -/
  | gesamtvertragUnwirksam
  /-- Rechtsfolge nach dem Modell offen (z. B. wegen ungeklärter Fortbestandsfähigkeit oder
      offenem Normtext bei `wortlautNationalOffen`). -/
  | offen
deriving DecidableEq, Repr

/-- Auslegungslesarten zu Art. 6 Abs. 1 hinsichtlich Lückenfüllung und Restvertrag. -/
inductive LesartArt6Folge where
  /-- Bloßer Richtlinienwortlaut („legen die Bedingungen hierfür in ihren innerstaatlichen
      Rechtsvorschriften fest“): regelt den Fall der fehlenden Fortbestandsfähigkeit nicht
      ausdrücklich. -/
  | wortlautNationalOffen
  /-- Einheitliche gefestigte EuGH-Rechtsprechung zu Art. 6 Abs. 1:
      1. Striktes Verbot der geltungserhaltenden Reduktion (*Banco Español de Crédito*,
         Rs. C-618/10);
      2. Ausnahmsweise Ersetzung durch eine dispositive nationale Rechtsvorschrift **nur**, wenn
         kumulativ (a) der Vertrag ohne die Klausel nicht fortbestehen kann, (b) die
         Gesamtnichtigkeit den Verbraucher besonders nachteiligen Folgen aussetzen würde, (c) eine
         einschlägige dispositive nationale Vorschrift vorhanden ist und (d) der belehrte
         Verbraucher der Ersetzung nicht widerspricht (*Kásler*, Rs. C-26/13; *Dziubak*,
         Rs. C-260/18);
      3. Ergänzend gilt für die Rückabwicklungswirkung der Unverbindlichkeit das Verbot einer
         zeitlichen Begrenzung der Rückgewähr (*Gutiérrez Naranjo*, Rs. C-154/15). -/
  | eughRechtsprechung
deriving DecidableEq, Repr

/-- Sachverhalt zur Bestimmung der Rechtsfolge einer missbräuchlichen Klausel nach Art. 6 Abs. 1. -/
structure Art6Sachverhalt where
  /-- Ergebnis der Missbräuchlichkeitsprüfung (Art. 3–4). -/
  klauselMissbraeuchlich : Ergebnis
  /-- Kann der Vertrag ohne die missbräuchliche Klausel objektiv fortbestehen? -/
  restvertragKannOhneKlauselBestehen : Option Bool
  /-- Wäre die Gesamtnichtigkeit des Vertrags für den Verbraucher besonders nachteilig (*Kásler*
      C-26/13, *Dziubak* C-260/18)? -/
  gesamtNichtigkeitBesondersNachteilig : Option Bool
  /-- Steht eine einschlägige dispositive nationale Rechtsvorschrift zur Lückenfüllung bereit? -/
  dispositiveNationaleVorschriftVorhanden : Option Bool
  /-- Widerspricht der über die Folgen belehrte Verbraucher der Ersetzung (und optiert damit für
      die Gesamtnichtigkeit, *Dziubak* C-260/18)? -/
  verbraucherWidersprichtErsetzung : Option Bool
deriving DecidableEq, Repr

/-- Bestimmung der Vertragsfolge nach Art. 6 Abs. 1 unter der gewählten Lesart. -/
def rechtsfolgeArt6Abs1 (l : LesartArt6Folge) (s : Art6Sachverhalt) : VertragsfolgeArt6 :=
  match s.klauselMissbraeuchlich with
  | .nein => .klauselWirksam
  | .offen => .offen
  | .ja =>
    match s.restvertragKannOhneKlauselBestehen with
    | some true => .klauselUnverbindlichRestvertragBesteht
    | none => .offen
    | some false =>
      match l with
      | .wortlautNationalOffen => .offen
      | .eughRechtsprechung =>
        if s.verbraucherWidersprichtErsetzung == some true ||
           s.gesamtNichtigkeitBesondersNachteilig == some false ||
           s.dispositiveNationaleVorschriftVorhanden == some false then
          .gesamtvertragUnwirksam
        else if s.verbraucherWidersprichtErsetzung == some false &&
                s.gesamtNichtigkeitBesondersNachteilig == some true &&
                s.dispositiveNationaleVorschriftVorhanden == some true then
          .ersetzungDurchDispositivesRecht
        else
          .offen

/-- Anspruchsteller nach Gesamtnichtigkeit eines Verbrauchervertrags wegen einer missbräuchlichen
    Klausel (Kontext EuGH Rs. C-520/21 *Bank M.*). -/
inductive AnspruchstellerNachNichtigkeit where
  | gewerbetreibenderOderBank
  | verbraucher
deriving DecidableEq, Repr

/-- Art des nach Gesamtnichtigkeit geltend gemachten Ausgleichsanspruchs. -/
inductive ForderungsartNachNichtigkeit where
  /-- Rückgewähr der erbrachten Hauptleistung (z. B. Darlehenskapital) zuzüglich gesetzlicher
      Verzugszinsen ab Zahlungsaufforderung. -/
  | rueckzahlungHauptleistungUndVerzugszins
  /-- Zusätzliche Vergütung oder Nutzungsentschädigung über das zurückzuzahlende Kapital und
      Verzugszinsen hinaus (Streitgegenstand in EuGH *Bank M.* C-520/21). -/
  | zusaetzlicheNutzungsentschaedigungUeberKapital
deriving DecidableEq, Repr

/-- Lesart zur Rückabwicklung nach Gesamtnichtigkeit (Art. 6 Abs. 1 und Art. 7 Abs. 1 im Verhältnis
    zu EuGH Rs. C-520/21 *Bank M.*). -/
inductive LesartBankM where
  /-- Bloßer Richtlinienwortlaut: Art. 6 Abs. 1 überlässt die Rückabwicklungsfolgen ausdrücklich
      den innerstaatlichen Rechtsvorschriften. -/
  | wortlautArt6Abs1Offen
  /-- EuGH Rs. C-520/21 (*Bank M.*): Art. 6 Abs. 1 und Art. 7 Abs. 1 stehen zusätzlichen
      Nutzungsentschädigungsansprüchen der Bank / des Gewerbetreibenden über Kapitalrückzahlung
      und Verzugszinsen hinaus zwingend entgegen (`.nein`); weitergehende Ansprüche des
      Verbrauchers schließt die Richtlinie hingegen nicht aus (`.offen` — nationales Recht). -/
  | eughBankMC520_21
deriving DecidableEq, Repr

/-- Zulässigkeit eines Anspruchs nach Gesamtnichtigkeit wegen missbräuchlicher Klausel im Lichte
    von Art. 6 Abs. 1, Art. 7 Abs. 1 und EuGH Rs. C-520/21 (*Bank M.*).
    Ergänzend steht Art. 6 Abs. 1 nach EuGH Rs. C-154/15 (*Gutiérrez Naranjo*) einer nationalen
    Rechtsprechung entgegen, welche die Rückgewährwirkungen der Unverbindlichkeit zeitlich
    begrenzt. -/
def anspruchNachGesamtnichtigkeitZulaessig (l : LesartBankM)
    (partei : AnspruchstellerNachNichtigkeit) (art : ForderungsartNachNichtigkeit) : Ergebnis :=
  match l with
  | .wortlautArt6Abs1Offen => .offen
  | .eughBankMC520_21 =>
    match partei, art with
    | .gewerbetreibenderOderBank, .zusaetzlicheNutzungsentschaedigungUeberKapital => .nein
    | _, _ => .offen

/-! ## 2. Drittlandsrechtswahl-Schranke (Art. 6 Abs. 2) -/

/-- Gewähltes Vertragsstatut im Sinne des Art. 6 Abs. 2. -/
inductive RechtswahlArt where
  /-- Recht eines EU-Mitgliedstaats gewählt (Schutz über mitgliedstaatliche Umsetzung). -/
  | mitgliedstaatsrecht
  /-- Recht eines Drittlands gewählt (Auslöser des Art. 6 Abs. 2). -/
  | drittlandsrecht
deriving DecidableEq, Repr

/-- Art. 6 Abs. 2: Greift die unionsrechtliche Schutzschranke gegen den Verlust des
    Richtlinienschutzes bei Wahl eines Drittlandsrechts?
    Erfordert kumulativ die Wahl von Drittlandsrecht und einen „engen Zusammenhang mit dem Gebiet
    der Mitgliedstaaten“ (`Option Bool`, da unbestimmter Rechtsbegriff ohne gesetzlichen Katalog). -/
def schutzGegenDrittlandsrechtswahlArt6Abs2 (wahl : RechtswahlArt)
    (engerZusammenhangMitMitgliedstaaten : Option Bool) : Ergebnis :=
  match wahl with
  | .mitgliedstaatsrecht => .nein
  | .drittlandsrecht => optionBoolZuErgebnis engerZusammenhangMitMitgliedstaaten

/-! ## 3. Wirksame Mittel, Verbandsklagen und Amtsprüfung (Art. 7 Abs. 1–3) -/

/-- Klageberechtigung im Rahmen des Art. 7 Abs. 2. -/
inductive KlaegerArt7 where
  /-- Einzelner Verbraucher im Individualprozess (fällt nicht unter die Verbandsklage nach Abs. 2). -/
  | einzelverbraucher
  /-- Person oder Organisation mit nach innerstaatlichem Recht berechtigtem Interesse am Schutz der
      Verbraucher (Art. 7 Abs. 2). -/
  | berechtigtePersonOderOrganisation
  /-- Sonstiger Dritter ohne berechtigtes Verbraucherschutzinteresse nach innerstaatlichem Recht. -/
  | dritterOhneBerechtigtesInteresse
deriving DecidableEq, Repr

/-- Art der Klauselverwendung im Kontext von Art. 7 Abs. 2 und 3. -/
inductive VerwendungArt7 where
  /-- Klausel wurde im Hinblick auf eine allgemeine Verwendung abgefasst und wird verwendet. -/
  | verwendetAllgemeineKlausel
  /-- Verwendung gleicher oder ähnlicher allgemeiner Vertragsklauseln wird empfohlen (Art. 7 Abs. 3). -/
  | empfiehltAllgemeineKlausel
  /-- Rein für einen Einzelfall abgefasste Klausel (nicht im Hinblick auf allgemeine Verwendung). -/
  | reineEinzelfallklausel
deriving DecidableEq, Repr

/-- Anspruchsgegner einer Verbandsklage nach Art. 7 Abs. 2 und 3. -/
inductive BeklagterArt7Abs3 where
  /-- Einzelner Gewerbetreibender. -/
  | einzelnerGewerbetreibender
  /-- Mehrere Gewerbetreibende desselben Wirtschaftssektors (Art. 7 Abs. 3: getrennt oder
      gemeinsam). -/
  | mehrereGewerbetreibendeDesselbenSektors
  /-- Verband von Gewerbetreibenden (Art. 7 Abs. 3). -/
  | verbandVonGewerbetreibenden
  /-- Mehrere Gewerbetreibende aus verschiedenen Wirtschaftssektoren (von Art. 7 Abs. 3 nicht
      ausdrücklich vorgegeben; richtet sich nach nationalem Prozessrecht). -/
  | mehrereGewerbetreibendeVerschiedenerSektoren
deriving DecidableEq, Repr

/-- Art. 7 Abs. 2: Besteht ein unionsrechtlich zwingend vorzusehendes Verbandsklagerecht (Anrufung
    von Gerichten oder zuständigen Verwaltungsbehörden)? -/
def verbandsklageZulaessigArt7Abs2 (klaeger : KlaegerArt7) (verwendung : VerwendungArt7) :
    Ergebnis :=
  match klaeger, verwendung with
  | .berechtigtePersonOderOrganisation, .verwendetAllgemeineKlausel => .ja
  | .berechtigtePersonOderOrganisation, .empfiehltAllgemeineKlausel => .ja
  | _, _ => .nein

/-- Art. 7 Abs. 3: Muss das nationale Recht eine (getrennte oder gemeinsame) Klage gegen diesen
    Beklagten bei der betreffenden Klauselverwendung bzw. -empfehlung ermöglichen? -/
def beklagterErfasstArt7Abs3 (beklagter : BeklagterArt7Abs3) (verwendung : VerwendungArt7) :
    Ergebnis :=
  match verwendung with
  | .reineEinzelfallklausel => .nein
  | .verwendetAllgemeineKlausel | .empfiehltAllgemeineKlausel =>
    match beklagter with
    | .einzelnerGewerbetreibender => .ja
    | .mehrereGewerbetreibendeDesselbenSektors => .ja
    | .verbandVonGewerbetreibenden => .ja
    | .mehrereGewerbetreibendeVerschiedenerSektoren => .offen

/-- Lesart zur gerichtlichen Prüfungspflicht von Amts wegen (*ex officio*). -/
inductive LesartAmtspruefung where
  /-- Bloßer Richtlinienwortlaut des Art. 7: erwähnt keine Prüfungspflicht von Amts wegen. -/
  | wortlautOhneAmtspruefung
  /-- Gefestigte EuGH-Rechtsprechung (*Océano Grupo* C-240/98, *Pannon* C-243/08, *Aziz*
      C-415/11): nationales Gericht muss die Missbräuchlichkeit einer Klausel von Amts wegen
      prüfen, sobald es über die hierzu erforderlichen rechtlichen und tatsächlichen Grundlagen
      verfügt; die Nichtanwendung unterbleibt nur, wenn der belehrte Verbraucher dem ausdrücklich
      widerspricht. -/
  | eughAmtspruefungPflicht
deriving DecidableEq, Repr

/-- (a) Gerichtliche **Prüfungspflicht von Amts wegen** (Art. 6 Abs. 1, Art. 7 Abs. 1):
    Nach EuGH *Océano Grupo* (C-240/98), *Pannon* (C-243/08) und *Aziz* (C-415/11) muss das
    nationale Gericht die Missbräuchlichkeit einer Klausel von Amts wegen prüfen, sobald es über
    die hierzu erforderlichen rechtlichen und tatsächlichen Grundlagen verfügt — unabhängig von
    einem späteren Widerspruch des Verbrauchers gegen die Nichtanwendung. -/
def gerichtlicheAmtspruefungPflicht (l : LesartAmtspruefung)
    (rechtlicheUndTatsaechlicheGrundlagenVorhanden : Option Bool) : Ergebnis :=
  match l with
  | .wortlautOhneAmtspruefung => .offen
  | .eughAmtspruefungPflicht =>
    optionBoolZuErgebnis rechtlicheUndTatsaechlicheGrundlagenVorhanden

/-- (b) Gerichtliche **Nichtanwendungspflicht** nach festgestellter Missbräuchlichkeit (EuGH
    Rs. C-243/08 *Pannon*, Tenor 2):
    Hat das Gericht die Missbräuchlichkeit festgestellt (`klauselMissbraeuchlich = .ja`), hat es
    die Klausel grundsätzlich unangewendet zu lassen (`.ja`), **es sei denn**, der über die
    Unverbindlichkeit belehrte Verbraucher widerspricht der Nichtanwendung ausdrücklich
    (`verbraucherWidersprichtNichtanwendung = some true` → `.nein`); ohne entsprechende Belehrung
    bzw. Äußerung des Verbrauchers (`none`) bleibt die Nichtanwendungsfolge `.offen`. -/
def gerichtlicheNichtanwendungPflicht (l : LesartAmtspruefung)
    (klauselMissbraeuchlich : Ergebnis)
    (verbraucherWidersprichtNichtanwendung : Option Bool) : Ergebnis :=
  match l with
  | .wortlautOhneAmtspruefung => .offen
  | .eughAmtspruefungPflicht =>
    match klauselMissbraeuchlich with
    | .nein => .nein
    | .offen => .offen
    | .ja =>
      match verbraucherWidersprichtNichtanwendung with
      | some true => .nein
      | some false => .ja
      | none => .offen

/-! ## 4. Mindestharmonisierung und Notifizierungspflicht (Art. 8 und Art. 8a) -/

/-- Typische mitgliedstaatliche Verschärfungen nach Art. 8, die Art. 8a Abs. 1 ausdrücklich als
    notifizierungspflichtige Beispielsfälle („insbesondere“) hervorhebt. -/
inductive NationaleVerschaerfungArt8 where
  /-- Ausdehnung der Missbräuchlichkeitsprüfung auf individuell ausgehandelte Vertragsklauseln
      (Art. 8a Abs. 1 Gedankenstrich 1). -/
  | ausdehnungAufIndividualklauseln
  /-- Ausdehnung auf die Angemessenheit des Preises oder des Entgelts (Art. 8a Abs. 1
      Gedankenstrich 1). -/
  | ausdehnungAufPreisAngemessenheit
  /-- Listen mit Vertragsklauseln, die als missbräuchlich gelten — schwarze/graue Listen (Art. 8a
      Abs. 1 Gedankenstrich 2). -/
  | nationaleKlauselListe
  /-- Sonstige strengere Verbraucherschutzvorschrift auf dem Gebiet der Richtlinie. -/
  | sonstigeStrengereVorschrift
deriving DecidableEq, Repr

/-- Art. 8: Darf ein Mitgliedstaat eine strengere nationale Bestimmung erlassen?
    Erfordert kumulativ (1) Vereinbarkeit mit dem Vertrag (AEUV) und (2) Gewährleistung eines
    höheren Verbraucherschutzniveaus. -/
def strengereBestimmungZulaessigArt8 (mitVertragVereinbar : Option Bool)
    (hoeheresSchutzniveau : Option Bool) : Ergebnis :=
  ergebnisUnd (optionBoolZuErgebnis mitVertragVereinbar) (optionBoolZuErgebnis hoeheresSchutzniveau)

/-- Art. 8a Abs. 1: Löst der Erlass oder die Änderung einer Vorschrift nach Art. 8 eine
    Notifizierungspflicht gegenüber der Kommission aus?
    Gilt für **alle** nach Art. 8 erlassenen Vorschriften (die Gedankenstriche in Abs. 1 sind durch
    „insbesondere“ bloß beispielhaft hervorgehoben). -/
def notifizierungspflichtArt8a (vorschriftNachArt8 : Bool) (_art : NationaleVerschaerfungArt8) :
    Bool :=
  vorschriftNachArt8

/-! ## 5. Omnibus-Sanktionen (Art. 8b Abs. 1–6, eingefügt durch RL (EU) 2019/2161) -/

/-- Fallgruppe eines Verstoßes gegen die gemäß RL 93/13/EWG erlassenen nationalen Vorschriften
    im Hinblick auf die Beschränkungsoption des Art. 8b Abs. 2. -/
inductive SanktionsTatbestandArt8b where
  /-- Klausel ist nach nationalem Recht ausdrücklich in jedem Fall als missbräuchlich anzusehen
      (nationale schwarze Liste — Art. 8b Abs. 2 Alt. 1). -/
  | ausdruecklichInJedemFallMissbraeuchlich
  /-- Gewerbetreibender verwendet eine Klausel weiter, die in einer rechtskräftigen Entscheidung
      gemäß Art. 7 Abs. 2 für missbräuchlich befunden wurde (Art. 8b Abs. 2 Alt. 2). -/
  | weiterverwendungNachRechtskraeftigerEntscheidungArt7Abs2
  /-- Erstmalige Verwendung einer Klausel, die lediglich nach der Generalklausel (Art. 3 Abs. 1)
      oder einer grauen Liste missbräuchlich ist (weder schwarze Liste noch rechtskräftige
      Untersagungsentscheidung). -/
  | erstmaligeVerwendungGeneralklauselOderGraueListe
deriving DecidableEq, Repr

/-- Ausübung der mitgliedstaatlichen Beschränkungsoption nach Art. 8b Abs. 2. -/
inductive NationaleSanktionsOptionArt8bAbs2 where
  /-- Mitgliedstaat sanktioniert sämtliche Verstöße gegen nationales Umsetzungsrecht. -/
  | umfassendeSanktionen
  /-- Mitgliedstaat macht von Art. 8b Abs. 2 Gebrauch und beschränkt Sanktionen auf nationale
      schwarze Listen sowie Weiterverwendung nach rechtskräftiger Art.-7-Abs.-2-Entscheidung. -/
  | beschraenktNachArt8bAbs2
deriving DecidableEq, Repr

/-- Art. 8b Abs. 1 und 2: Muss der Verstoß nach dem jeweiligen nationalen Sanktionsregime
    sanktioniert werden können? -/
def verstossSanktionierbarArt8b (opt : NationaleSanktionsOptionArt8bAbs2)
    (t : SanktionsTatbestandArt8b) : Bool :=
  match opt, t with
  | .umfassendeSanktionen, _ => true
  | .beschraenktNachArt8bAbs2, .ausdruecklichInJedemFallMissbraeuchlich => true
  | .beschraenktNachArt8bAbs2, .weiterverwendungNachRechtskraeftigerEntscheidungArt7Abs2 => true
  | .beschraenktNachArt8bAbs2, .erstmaligeVerwendungGeneralklauselOderGraueListe => false

/-- Sachverhalt zur Prüfung des unionsrechtlichen Mindest-Höchstbetrags für Geldbußen bei
    weitverbreiteten Verstößen nach Art. 21 VO (EU) 2017/2394 (Art. 8b Abs. 4 und 5). -/
structure CpcSanktionsFall where
  /-- Handelt es sich um eine Sanktionierung im Rahmen des Art. 21 VO (EU) 2017/2394 (koordinierte
      CPC-Durchsetzungsmaßnahme bei weitverbreiteten Verstößen)? -/
  istVerstossNachArt21CPC : Bool
  /-- Hat der Mitgliedstaat die Beschränkungsoption nach Art. 8b Abs. 2 ausgeübt?
      Hinweis: Art. 8b Abs. 4 beginnt ausdrücklich mit „Unbeschadet des Absatzes 2 dieses Artikels“. -/
  nationaleOption : NationaleSanktionsOptionArt8bAbs2
  /-- Einschlägige Fallgruppe des Verstoßes. -/
  tatbestand : SanktionsTatbestandArt8b
  /-- Jahresumsatz des Gewerbetreibenden in dem (den) betreffenden Mitgliedstaat(en) in ganzen
      Euro (`Nat`, ohne Eurocents; `none`, wenn keine Informationen über den Jahresumsatz verfügbar
      sind → Art. 8b Abs. 5!). -/
  jahresumsatzBetroffeneMS_EUR : Option Nat
deriving DecidableEq, Repr

/-- Art. 8b Abs. 4 und 5: Greift die unionsrechtliche Pflicht zur Vorhaltung einer
    Geldbußen-Obergrenze von mindestens 4 % des Jahresumsatzes (Abs. 4) bzw. mindestens 2 Mio. EUR
    bei fehlenden Umsatzinformationen (Abs. 5)? -/
def pflichtZumCpcBussgeldrahmenArt8b (c : CpcSanktionsFall) : Bool :=
  c.istVerstossNachArt21CPC && verstossSanktionierbarArt8b c.nationaleOption c.tatbestand

/-- Exakte, divisionsfreie Prüfung in **ganzen Euro** (`Nat`, ohne Eurocent-Bruchteile), ob ein
    national vorgesehener Bußgeld-Höchstbetrag (`nationalerHoechstbetragEUR`) den unionsrechtlichen
    Mindest-Höchstbetrag nach Art. 8b Abs. 4 oder Abs. 5 erfüllt:
    * Greift die CPC-Pflicht nicht (kein Art.-21-CPC-Fall oder Ausschluss über Art. 8b Abs. 2),
      gibt die Richtlinie keinen ziffernmäßigen Höchstbetrag vor → `.offen` (allgemeines
      Wirksamkeits-, Verhältnismäßigkeits- und Abschreckungsgebot nach Art. 8b Abs. 1).
    * Bei verfügbarem Jahresumsatz `u` in dem (den) betreffenden Mitgliedstaat(en) (Abs. 4):
      `100 * nationalerHoechstbetragEUR ≥ 4 * u` (exakt `≥ 4 %` ohne Rundungsverlust; **ohne**
      parallele 2-Mio.-EUR-Untergrenze — einschließlich des Nullumsatz-Grenzfalls `u = 0`!).
    * Bei **nicht** verfügbaren Umsatzinformationen (`none`, Abs. 5):
      `nationalerHoechstbetragEUR ≥ 2 000 000` (mindestens 2 Mio. EUR). -/
def erfuelltMindestHoechstbetragArt8b (c : CpcSanktionsFall) (nationalerHoechstbetragEUR : Nat) :
    Ergebnis :=
  if !pflichtZumCpcBussgeldrahmenArt8b c then
    .offen
  else
    match c.jahresumsatzBetroffeneMS_EUR with
    | some umsatz => vonBool (100 * nationalerHoechstbetragEUR ≥ 4 * umsatz)
    | none => vonBool (nationalerHoechstbetragEUR ≥ mindestHoechstbetragFestEUR)

/-- Art. 8b Abs. 6: Ist die Mitteilung der mitgliedstaatlichen Sanktionsvorschriften an die
    Kommission fristgerecht bis zum 28. November 2021 (`≤ 20211128`) erfolgt? -/
def mitteilungArt8bFristgerecht (mitteilungsdatum : DatumZahl) : Bool :=
  mitteilungsdatum ≤ stichtagArt8bMitteilung

/-- Zeitliche Anwendbarkeit der Omnibus-Sanktionsvorschriften des Art. 8b ab dem 28. Mai 2022
    (`datum ≥ 20220528`, externer Art. 7 Abs. 1 UAbs. 2 RL (EU) 2019/2161). -/
def art8bZeitlichAnwendbar (datum : DatumZahl) : Bool :=
  datum ≥ stichtagArt8bAnwendung

/-! ## Beidseitige Grenzen, Lesartendivergenzen und universelle Sätze -/

/-- Art. 6 Abs. 1: Exakte Lesartendivergenz zwischen bloßem Normwortlaut (`wortlautNationalOffen`)
    und der einheitlichen EuGH-Rechtsprechung (`eughRechtsprechung`: *Banco Español* C-618/10 +
    *Kásler* C-26/13 & *Dziubak* C-260/18) bei fehlender Fortbestandsfähigkeit des Restvertrags —
    sowohl für den ausnahmsweisen Ersetzungsfall als auch für die Gesamtnichtigkeit, bei
    Übereinstimmung im Fall fortbestehenden Restvertrags. -/
theorem art6_1_wortlaut_vs_eugh_rechtsfolge :
    let fallErsetzung : Art6Sachverhalt := ⟨.ja, some false, some true, some true, some false⟩
    let fallNichtigkeit : Art6Sachverhalt := ⟨.ja, some false, some false, some true, some false⟩
    let fallRestvertrag : Art6Sachverhalt := ⟨.ja, some true, none, none, none⟩
    rechtsfolgeArt6Abs1 .wortlautNationalOffen fallErsetzung = .offen ∧
    rechtsfolgeArt6Abs1 .eughRechtsprechung fallErsetzung = .ersetzungDurchDispositivesRecht ∧
    rechtsfolgeArt6Abs1 .wortlautNationalOffen fallNichtigkeit = .offen ∧
    rechtsfolgeArt6Abs1 .eughRechtsprechung fallNichtigkeit = .gesamtvertragUnwirksam ∧
    rechtsfolgeArt6Abs1 .wortlautNationalOffen fallRestvertrag =
      .klauselUnverbindlichRestvertragBesteht ∧
    rechtsfolgeArt6Abs1 .eughRechtsprechung fallRestvertrag =
      .klauselUnverbindlichRestvertragBesteht := by
  decide

/-- Art. 6 Abs. 1 (*Kásler* C-26/13 & *Dziubak* C-260/18): Widerspricht der belehrte Verbraucher
    der Ersetzung durch dispositives Recht, tritt die Gesamtnichtigkeit ein; ebenso bei fehlender
    besonderer Nachteiligkeit oder fehlender dispositiver Vorschrift. -/
theorem art6_1_kasler_grenzen_und_verbraucherwiderspruch :
    let basis : Art6Sachverhalt := ⟨.ja, some false, some true, some true, some false⟩
    rechtsfolgeArt6Abs1 .eughRechtsprechung
      { basis with verbraucherWidersprichtErsetzung := some true } = .gesamtvertragUnwirksam ∧
    rechtsfolgeArt6Abs1 .eughRechtsprechung
      { basis with gesamtNichtigkeitBesondersNachteilig := some false } = .gesamtvertragUnwirksam ∧
    rechtsfolgeArt6Abs1 .eughRechtsprechung
      { basis with dispositiveNationaleVorschriftVorhanden := some false } = .gesamtvertragUnwirksam ∧
    rechtsfolgeArt6Abs1 .eughRechtsprechung
      { basis with verbraucherWidersprichtErsetzung := none } = .offen ∧
    rechtsfolgeArt6Abs1 .eughRechtsprechung
      { basis with restvertragKannOhneKlauselBestehen := some true } =
        .klauselUnverbindlichRestvertragBesteht := by
  decide

/-- Universeller Satz (EuGH *Banco Español* C-618/10, *Kásler* C-26/13 & *Dziubak* C-260/18): Die
    einheitliche EuGH-Lesart zu Art. 6 Abs. 1 erlaubt niemals eine gerichtliche geltungserhaltende
    Reduktion. -/
theorem art6_1_eugh_nie_geltungserhaltende_reduktion (s : Art6Sachverhalt) :
    rechtsfolgeArt6Abs1 .eughRechtsprechung s ≠ .geltungserhaltendeReduktion := by
  unfold rechtsfolgeArt6Abs1
  cases s.klauselMissbraeuchlich <;> try simp
  cases s.restvertragKannOhneKlauselBestehen with
  | none => simp
  | some b =>
    cases b
    · dsimp only
      split <;> try simp
      split <;> simp
    · simp

/-- EuGH *Bank M.* (C-520/21): Asymmetrie nach Gesamtnichtigkeit — eine zusätzliche
    Nutzungsentschädigung zugunsten der Bank bzw. des Gewerbetreibenden ist unionsrechtlich
    ausgeschlossen (`.nein`), während weitergehende Verbraucheransprüche sowie die bloße
    Kapitalrückgewähr nicht durch die Richtlinie ausgeschlossen werden (`.offen`). -/
theorem art6_1_bankM_asymmetrie_bank_vs_verbraucher :
    anspruchNachGesamtnichtigkeitZulaessig .eughBankMC520_21
      .gewerbetreibenderOderBank .zusaetzlicheNutzungsentschaedigungUeberKapital = .nein ∧
    anspruchNachGesamtnichtigkeitZulaessig .eughBankMC520_21
      .verbraucher .zusaetzlicheNutzungsentschaedigungUeberKapital = .offen ∧
    anspruchNachGesamtnichtigkeitZulaessig .eughBankMC520_21
      .gewerbetreibenderOderBank .rueckzahlungHauptleistungUndVerzugszins = .offen ∧
    anspruchNachGesamtnichtigkeitZulaessig .wortlautArt6Abs1Offen
      .gewerbetreibenderOderBank .zusaetzlicheNutzungsentschaedigungUeberKapital = .offen := by
  decide

/-- Art. 6 Abs. 2: Drittlandsrechtswahl-Schranke greift nur bei Drittlandsrecht und engem
    Zusammenhang mit dem Gebiet der Mitgliedstaaten; bei ungeklärtem Zusammenhang bleibt das
    Ergebnis ehrlich `.offen`. -/
theorem art6_2_drittlandsrechtswahl_schranke :
    schutzGegenDrittlandsrechtswahlArt6Abs2 .drittlandsrecht (some true) = .ja ∧
    schutzGegenDrittlandsrechtswahlArt6Abs2 .drittlandsrecht (some false) = .nein ∧
    schutzGegenDrittlandsrechtswahlArt6Abs2 .drittlandsrecht none = .offen ∧
    schutzGegenDrittlandsrechtswahlArt6Abs2 .mitgliedstaatsrecht (some true) = .nein := by
  decide

/-- Art. 7 Abs. 2 und 3: Verbandsklagebefugnis erfasst sowohl Verwendung als auch Empfehlung
    allgemeiner Klauseln durch Verbände oder mehrere Gewerbetreibende desselben Sektors; reine
    Einzelfallklauseln sind ausgeschlossen, branchenübergreifende Sammelklagen richten sich nach
    nationalem Prozessrecht (`.offen`). -/
theorem art7_2_und_3_verbandsklage_empfehlung_und_sektor :
    verbandsklageZulaessigArt7Abs2 .berechtigtePersonOderOrganisation .verwendetAllgemeineKlausel = .ja ∧
    verbandsklageZulaessigArt7Abs2 .berechtigtePersonOderOrganisation .empfiehltAllgemeineKlausel = .ja ∧
    verbandsklageZulaessigArt7Abs2 .berechtigtePersonOderOrganisation .reineEinzelfallklausel = .nein ∧
    verbandsklageZulaessigArt7Abs2 .einzelverbraucher .verwendetAllgemeineKlausel = .nein ∧
    beklagterErfasstArt7Abs3 .verbandVonGewerbetreibenden .empfiehltAllgemeineKlausel = .ja ∧
    beklagterErfasstArt7Abs3 .mehrereGewerbetreibendeDesselbenSektors .verwendetAllgemeineKlausel = .ja ∧
    beklagterErfasstArt7Abs3 .mehrereGewerbetreibendeVerschiedenerSektoren .verwendetAllgemeineKlausel = .offen ∧
    beklagterErfasstArt7Abs3 .verbandVonGewerbetreibenden .reineEinzelfallklausel = .nein := by
  decide

/-- Gerichtliche Amtsprüfung und *Pannon*-Nichtanwendung (EuGH *Pannon* C-243/08):
    1. Trennung zwischen Normwortlaut (`.offen`) und EuGH-Prüfungspflicht von Amts wegen (`.ja`
       sobald rechtliche und tatsächliche Grundlagen vorliegen, `.nein` wenn nicht, `.offen` bei
       Unklarheit).
    2. Trennung zwischen Prüfungspflicht und **Nichtanwendungsfolge**: widerspricht der belehrte
       Verbraucher der Nichtanwendung ausdrücklich (`some true`), sieht das Gericht von der
       Nichtanwendung ab (`.nein`); ohne Widerspruch (`some false`) muss es die Klausel unangewendet
       lassen (`.ja`); ohne Belehrung/Äußerung (`none`) bleibt die Folge `.offen`. -/
theorem art7_amtspruefung_lesarten :
    gerichtlicheAmtspruefungPflicht .wortlautOhneAmtspruefung (some true) = .offen ∧
    gerichtlicheAmtspruefungPflicht .eughAmtspruefungPflicht (some true) = .ja ∧
    gerichtlicheAmtspruefungPflicht .eughAmtspruefungPflicht (some false) = .nein ∧
    gerichtlicheAmtspruefungPflicht .eughAmtspruefungPflicht none = .offen ∧
    gerichtlicheNichtanwendungPflicht .wortlautOhneAmtspruefung .ja (some false) = .offen ∧
    gerichtlicheNichtanwendungPflicht .eughAmtspruefungPflicht .ja (some false) = .ja ∧
    gerichtlicheNichtanwendungPflicht .eughAmtspruefungPflicht .ja (some true) = .nein ∧
    gerichtlicheNichtanwendungPflicht .eughAmtspruefungPflicht .ja none = .offen ∧
    gerichtlicheNichtanwendungPflicht .eughAmtspruefungPflicht .nein (some false) = .nein := by
  decide

/-- Art. 8 und Art. 8a: Zulässigkeit strengerer nationaler Bestimmungen (kumulative Bedingungen)
    und ausnahmslose Notifizierungspflicht aller nach Art. 8 erlassenen Vorschriften. -/
theorem art8_und_art8a_mindestharmonisierung_und_notifizierung (a : NationaleVerschaerfungArt8) :
    strengereBestimmungZulaessigArt8 (some true) (some true) = .ja ∧
    strengereBestimmungZulaessigArt8 (some false) (some true) = .nein ∧
    strengereBestimmungZulaessigArt8 (some true) (some false) = .nein ∧
    strengereBestimmungZulaessigArt8 none (some true) = .offen ∧
    notifizierungspflichtArt8a true a = true ∧
    notifizierungspflichtArt8a false a = false := by
  cases a <;> decide

/-- Art. 8b Abs. 2 i. V. m. Abs. 4 („Unbeschadet des Absatzes 2 dieses Artikels“): Macht ein
    Mitgliedstaat von Art. 8b Abs. 2 Gebrauch, entfällt die unionsrechtliche Pflicht zum
    4-%- bzw. 2-Mio.-EUR-Bußgeldrahmen selbst bei einem weitverbreiteten CPC-Verstoß nach Art. 21
    VO (EU) 2017/2394, sofern die Klausel weder auf einer nationalen schwarzen Liste steht noch
    nach einer rechtskräftigen Art.-7-Abs.-2-Entscheidung weiterverwendet wurde. -/
theorem art8b_2_beschraenkt_auch_cpc_art8b_4 :
    let cpcErstverstossBeschraenkt : CpcSanktionsFall :=
      ⟨true, .beschraenktNachArt8bAbs2, .erstmaligeVerwendungGeneralklauselOderGraueListe,
       some 100000000⟩
    let cpcWeiterverwendungBeschraenkt : CpcSanktionsFall :=
      ⟨true, .beschraenktNachArt8bAbs2, .weiterverwendungNachRechtskraeftigerEntscheidungArt7Abs2,
       some 100000000⟩
    let cpcErstverstossUmfassend : CpcSanktionsFall :=
      ⟨true, .umfassendeSanktionen, .erstmaligeVerwendungGeneralklauselOderGraueListe,
       some 100000000⟩
    pflichtZumCpcBussgeldrahmenArt8b cpcErstverstossBeschraenkt = false ∧
    erfuelltMindestHoechstbetragArt8b cpcErstverstossBeschraenkt 0 = .offen ∧
    pflichtZumCpcBussgeldrahmenArt8b cpcWeiterverwendungBeschraenkt = true ∧
    erfuelltMindestHoechstbetragArt8b cpcWeiterverwendungBeschraenkt 3999999 = .nein ∧
    erfuelltMindestHoechstbetragArt8b cpcWeiterverwendungBeschraenkt 4000000 = .ja ∧
    pflichtZumCpcBussgeldrahmenArt8b cpcErstverstossUmfassend = true := by
  decide

/-- Art. 8b Abs. 4 und 5: Exakte beidseitige Grenzwerte rund um die Äquivalenzschwelle von
    50 000 000 EUR Jahresumsatz (4 % = 2 000 000 EUR):
    * Bei bekanntem Jahresumsatz `49 999 975 EUR` genügt ein Höchstbetrag von `1 999 999 EUR`
      (`< 2 Mio. EUR`!), während bei fehlenden Umsatzinformationen `1 999 999 EUR` zu niedrig ist.
    * Bei bekanntem Jahresumsatz `50 000 025 EUR` ist ein Höchstbetrag von `2 000 000 EUR` zu
      niedrig (erforderlich: `2 000 001 EUR`), während bei fehlenden Umsatzinformationen
      `2 000 000 EUR` ausreicht.
    * Exakt bei `50 000 000 EUR` stimmen beide Grenzen bei `2 000 000 EUR` überein. -/
theorem art8b_4_und_5_grenzwerte_50mio_beidseitig :
    let bekanntUnter : CpcSanktionsFall :=
      ⟨true, .umfassendeSanktionen, .ausdruecklichInJedemFallMissbraeuchlich, some 49999975⟩
    let bekanntExakt : CpcSanktionsFall :=
      ⟨true, .umfassendeSanktionen, .ausdruecklichInJedemFallMissbraeuchlich, some 50000000⟩
    let bekanntUeber : CpcSanktionsFall :=
      ⟨true, .umfassendeSanktionen, .ausdruecklichInJedemFallMissbraeuchlich, some 50000025⟩
    let unbekannt : CpcSanktionsFall :=
      ⟨true, .umfassendeSanktionen, .ausdruecklichInJedemFallMissbraeuchlich, none⟩
    erfuelltMindestHoechstbetragArt8b bekanntUnter 1999999 = .ja ∧
    erfuelltMindestHoechstbetragArt8b bekanntUnter 1999998 = .nein ∧
    erfuelltMindestHoechstbetragArt8b unbekannt 1999999 = .nein ∧
    erfuelltMindestHoechstbetragArt8b unbekannt 2000000 = .ja ∧
    erfuelltMindestHoechstbetragArt8b bekanntExakt 1999999 = .nein ∧
    erfuelltMindestHoechstbetragArt8b bekanntExakt 2000000 = .ja ∧
    erfuelltMindestHoechstbetragArt8b bekanntUeber 2000000 = .nein ∧
    erfuelltMindestHoechstbetragArt8b bekanntUeber 2000001 = .ja := by
  decide

/-- Universeller Satz zur Umsatz-Informations-Asymmetrie zwischen Art. 8b Abs. 4 und Abs. 5:
    Anders als die `max(Festbetrag, x %)`-Regeln etwa im CRA oder der DSGVO sieht Art. 8b keine
    kombinierte Untergrenze vor, sondern eine reine Fallunterscheidung nach Verfügbarkeit von
    Umsatzinformationen:
    1. Für **jeden** Jahresumsatz `u > 50 000 000 EUR` in den betreffenden Mitgliedstaaten genügt
       ein Höchstbetrag von `2 000 000 EUR` bei fehlenden Umsatzinformationen (Abs. 5 → `.ja`),
       unterschreitet aber den Pflichtrahmen bei bekanntem Umsatz `u` (Abs. 4 → `.nein`).
    2. Für **jeden** Jahresumsatz `u ≤ 49 999 975 EUR` genügt bei bekanntem Umsatz `u` bereits ein
       Höchstbetrag von `1 999 999 EUR` (Abs. 4 → `.ja`), obwohl bei unbekanntem Umsatz mindestens
       `2 000 000 EUR` verlangt werden (Abs. 5 → `.nein`). -/
theorem art8b_4_und_5_umsatz_informations_asymmetrie_universal :
    (∀ u : Nat, u > umsatzAequivalenzGrenzeEUR →
      let mitUmsatz : CpcSanktionsFall :=
        ⟨true, .umfassendeSanktionen, .ausdruecklichInJedemFallMissbraeuchlich, some u⟩
      let ohneUmsatz : CpcSanktionsFall :=
        ⟨true, .umfassendeSanktionen, .ausdruecklichInJedemFallMissbraeuchlich, none⟩
      erfuelltMindestHoechstbetragArt8b ohneUmsatz mindestHoechstbetragFestEUR = .ja ∧
      erfuelltMindestHoechstbetragArt8b mitUmsatz mindestHoechstbetragFestEUR = .nein) ∧
    (∀ u : Nat, u ≤ 49999975 →
      let mitUmsatz : CpcSanktionsFall :=
        ⟨true, .umfassendeSanktionen, .ausdruecklichInJedemFallMissbraeuchlich, some u⟩
      let ohneUmsatz : CpcSanktionsFall :=
        ⟨true, .umfassendeSanktionen, .ausdruecklichInJedemFallMissbraeuchlich, none⟩
      erfuelltMindestHoechstbetragArt8b mitUmsatz 1999999 = .ja ∧
      erfuelltMindestHoechstbetragArt8b ohneUmsatz 1999999 = .nein) := by
  constructor
  · intro u hu
    constructor
    · decide
    · have hlt : ¬ (100 * mindestHoechstbetragFestEUR ≥ 4 * u) := by
        simp only [mindestHoechstbetragFestEUR, umsatzAequivalenzGrenzeEUR] at hu ⊢
        omega
      simp [erfuelltMindestHoechstbetragArt8b, pflichtZumCpcBussgeldrahmenArt8b,
        verstossSanktionierbarArt8b, vonBool, hlt]
  · intro u hu
    constructor
    · have hge : 100 * 1999999 ≥ 4 * u := by omega
      simp [erfuelltMindestHoechstbetragArt8b, pflichtZumCpcBussgeldrahmenArt8b,
        verstossSanktionierbarArt8b, vonBool, hge]
    · decide

/-- Art. 8b Abs. 4 vs. Abs. 5 (Nullumsatz-Grenzfall, vgl. analog AI Act Art. 99 Abs. 6/6a in
    `EuLawLean.AIAct.art99_stufen_und_kmu_midcap_umkehr` sowie UGP-RL Art. 13 Abs. 3–4 in
    `EuLawLean.UGP.art13_null_umsatz_grenzfall`):
    Ist ein Jahresumsatz von `0 EUR` in dem bzw. den betreffenden Mitgliedstaat(en) bekannt
    (`some 0`, z. B. neu gegründeter Gewerbetreibender ohne Vorjahresumsatz im Zielstaat), greift
    nach dem Wortlaut des Art. 8b Abs. 4 ausschließlich die 4-%-Grenze (`4 % × 0 = 0`) ohne
    parallele 2-Mio.-EUR-Untergrenze: bereits ein nationaler Höchstbetrag von `0 EUR` erfüllt
    formal die Zifferngrenze des Abs. 4 (`.ja`, unbeschadet des allgemeinen Abschreckungsgebots
    des Art. 8b Abs. 1!), während bei **nicht verfügbaren** Umsatzinformationen (`none`, Abs. 5)
    mindestens `2 000 000 EUR` erforderlich sind. -/
theorem art8b_null_umsatz_grenzfall :
    let nullUmsatzBekannt : CpcSanktionsFall :=
      ⟨true, .umfassendeSanktionen, .ausdruecklichInJedemFallMissbraeuchlich, some 0⟩
    let umsatzUnbekannt : CpcSanktionsFall :=
      ⟨true, .umfassendeSanktionen, .ausdruecklichInJedemFallMissbraeuchlich, none⟩
    erfuelltMindestHoechstbetragArt8b nullUmsatzBekannt 0 = .ja ∧
    erfuelltMindestHoechstbetragArt8b umsatzUnbekannt 0 = .nein ∧
    erfuelltMindestHoechstbetragArt8b umsatzUnbekannt 1999999 = .nein ∧
    erfuelltMindestHoechstbetragArt8b umsatzUnbekannt 2000000 = .ja := by
  decide

/-- Art. 8b Abs. 6: Beidseitiger Grenzwert der Mitteilungsfrist am 28. November 2021 (`20211128`
    fristgerecht, `20211129` verspätet). -/
theorem art8b_6_mitteilungsstichtag_grenzwerte :
    mitteilungArt8bFristgerecht 20211128 = true ∧
    mitteilungArt8bFristgerecht 20211129 = false := by
  decide

/-- Art. 8b i. V. m. externem Art. 7 Abs. 1 UAbs. 2 RL (EU) 2019/2161: Beidseitiger Grenzwert des
    Anwendungsbeginns am 28. Mai 2022 (`20220527` noch nicht anwendbar, `20220528` anwendbar). -/
theorem art8b_anwendungsstichtag_grenzwerte :
    art8bZeitlichAnwendbar 20220527 = false ∧
    art8bZeitlichAnwendbar 20220528 = true := by
  decide

end EuLawLean.KlauselRL
