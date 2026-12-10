import EuLawLean.RomII.Sonderdelikte

/-!
# Rom II: Sonstige außervertragliche Schuldverhältnisse, Rechtswahl und gemeinsame Vorschriften (Art. 10–14, 16–18, 24, 26 VO (EG) Nr. 864/2007)

Fassung: Erstfassung im Amtsblatt ABl. L 199 vom 31. 7. 2007, S. 40 (`32007R0864`) der
Verordnung (EG) Nr. 864/2007 des Europäischen Parlaments und des Rates vom 11. Juli 2007 über
das auf außervertragliche Schuldverhältnisse anzuwendende Recht („Rom II“).

Modelliert:
* Art. 10 (Ungerechtfertigte Bereicherung): akzessorische Anknüpfung an ein bestehendes eng
  verbundenes Rechtsverhältnis (Abs. 1), subsidiär gemeinsamer gewöhnlicher Aufenthalt (Abs. 2),
  subsidiär Eintrittsort der Bereicherung (Abs. 3) sowie Ausweichklausel (Abs. 4 über
  `Option Bool`).
* Art. 11 (Geschäftsführung ohne Auftrag / *negotiorum gestio*): entsprechende vierstufige
  Anknüpfung (akzessorisch → gemeinsamer Aufenthalt → Ort der Geschäftsführung → Ausweichklausel).
* Art. 12 (Verschulden bei Vertragsverhandlungen / *culpa in contrahendo*): primär
  (hypothetisches) Vertragsstatut unabhängig vom Zustandekommen des Vertrags (Abs. 1 — ohne
  Ausweichklausel), subsidiär (Abs. 2) Erfolgsort (Buchst. a), gemeinsamer gewöhnlicher
  Aufenthalt (Buchst. b) und Ausweichklausel (Buchst. c); nach ErwG 30 unterliegen
  Personenschäden während Vertragsverhandlungen jedoch Art. 4, nicht Art. 12.
* Art. 13: Vorrang des Art. 8 (Schutzlandprinzip und Unabdingbarkeit) auch für Kapitel III
  bei Verletzung von Rechten des geistigen Eigentums.
* Art. 14 (Freie Rechtswahl): Grundsatz der nachträglichen Rechtswahl (Abs. 1 Buchst. a),
  vorherige Rechtswahl ausschließlich unter kommerziell tätigen Parteien durch frei
  ausgehandelte Vereinbarung (Abs. 1 Buchst. b), Ausdrücklichkeit bzw. hinreichende Sicherheit
  und Unberührtheit von Rechten Dritter (Abs. 1 UAbs. 2), Binnenfall-Schranke (Abs. 2) und
  Unionsrechts-Schranke (Abs. 3) jeweils einheitlich aus `sachverhaltsStaaten : List Staat` mit
  Rückgabetyp `Ergebnis` (konsistent mit Rom I, ohne widersprüchliche Doppeleingabe; einschl.
  der Wechselwirkung mit dem Dänemark-Ausschluss aus Art. 1 Abs. 4) sowie Rechtswahlsperren nach
  Art. 6 Abs. 4 (Wettbewerb) und Art. 8 Abs. 3 (geistiges Eigentum).
* Art. 16 (Eingriffsnormen): ausschließlich Forum-Eingriffsnormen (*lex fori*) — im Gegensatz zu
  Art. 9 Abs. 3 Rom I (VO (EG) Nr. 593/2008) keine Öffnung für drittstaatliche Eingriffsnormen;
  enge Auslegung nach EuGH *Da Silva Martins* (Rs. C-149/18: Verjährungsfrist für den
  Direktanspruch nach Art. 18 ist keine Eingriffsnorm); vor einem dänischen Gericht (`.DK`)
  nach Art. 1 Abs. 4 stets `.nein`.
* Art. 17 (Sicherheits- und Verhaltensregeln): faktische Berücksichtigung am Ort und Zeitpunkt
  des haftungsbegründenden Ereignisses, soweit angemessen (`Option Bool` → `.offen`).
* Art. 18 (Direktklage gegen den Versicherer des Haftenden): alternative Anknüpfung an das
  Deliktsstatut oder das Versicherungsvertragsstatut (*in favorem laesi*).
* Art. 24 (Ausschluss der Rück- und Weiterverweisung / *Renvoi*): zwingende Sachnormverweisung.
* Art. 26 (Öffentliche Ordnung / *ordre public*): Versagung nur bei offensichtlicher
  Unvereinbarkeit mit dem *ordre public* des Forumstaats (`Option Bool` → `.offen`); vor einem
  dänischen Gericht (`.DK`) nach Art. 1 Abs. 4 stets `.nein`.

Lesarten:
* Für Art. 14 im Bereich des Art. 6 Abs. 2 (bilaterales unlauteres Wettbewerbsverhalten) wird
  `LesartArt6Abs4BeiAbs2` (über `art6Abs4Sperrt` aus `Sonderdelikte.lean`) fortgeführt.
* Für die Unionsrechts-Schranke des Art. 14 Abs. 3 bildet das Modell unmittelbar die
  Legaldefinition des Art. 1 Abs. 4 („Mitgliedstaat“ ohne Dänemark — anders als Art. 1 Abs. 4
  Satz 2 Rom I ohne Ausnahme für die Unionsrechts-Schranke) ab, wodurch die gegenläufigen
  Textspannungen bei Dänemark-Bezug sichtbar werden (`[DE, DK]` mit Wahl `CH` → `.nein`,
  `[DE, FR]` mit Wahl `DK` → `.ja`).

Nicht modelliert:
* Bestimmung des hypothetischen Vertragsstatuts nach Rom I (VO (EG) Nr. 593/2008) in Art. 12
  Abs. 1 sowie Bestimmung des Versicherungsvertragsstatuts in Art. 18 (als Parameter übergeben).
* Einzelheiten zu Geltungsbereich des anwendbaren Rechts (Art. 15), gesetzlichem
  Forderungsübergang (Art. 19), Ausgleich bei mehrfacher Haftung (Art. 20) sowie Form und
  Beweis (Art. 21–22).
* Materielle Wertungen wie „enge Verbindung“ (Art. 10–11 Abs. 1), „frei ausgehandelt“
  (Art. 14 Abs. 1 Buchst. b), „mit hinreichender Sicherheit“ (Art. 14 Abs. 1 UAbs. 2),
  „soweit angemessen“ (Art. 17) und „offensichtlich unvereinbar“ (Art. 26, vgl. ErwG 32)
  werden als `Option Bool` übergeben und liefern bei `none` ehrlich `.offen`.
-/

namespace EuLawLean.RomII

open EuLawLean

/-! ## Wörtliche Zitate (`32007R0864`) -/

def erwg30 : Zitat := zitat "32007R0864" "ErwG 30"
  "Artikel 12 gilt nur für außervertragliche Schuldverhältnisse, die in unmittelbarem \
  Zusammenhang mit den Verhandlungen vor Abschluss eines Vertrags stehen. So sollten in den \
  Fällen, in denen einer Person während der Vertragsverhandlungen ein Personenschaden zugefügt \
  wird, Artikel 4 oder andere einschlägige Bestimmungen dieser Verordnung zur Anwendung gelangen."

def art10_1 : Zitat := zitat "32007R0864" "Art. 10 Abs. 1"
  "Knüpft ein außervertragliches Schuldverhältnis aus ungerechtfertigter Bereicherung, \
  einschließlich von Zahlungen auf eine nicht bestehende Schuld, an ein zwischen den Parteien \
  bestehendes Rechtsverhältnis — wie einen Vertrag oder eine unerlaubte Handlung — an, das eine \
  enge Verbindung mit dieser ungerechtfertigten Bereicherung aufweist, so ist das Recht \
  anzuwenden, dem dieses Rechtsverhältnis unterliegt."

def art10_2 : Zitat := zitat "32007R0864" "Art. 10 Abs. 2"
  "Kann das anzuwendende Recht nicht nach Absatz 1 bestimmt werden und haben die Parteien zum \
  Zeitpunkt des Eintritts des Ereignisses, das die ungerechtfertigte Bereicherung zur Folge hat, \
  ihren gewöhnlichen Aufenthalt in demselben Staat, so ist das Recht dieses Staates anzuwenden."

def art10_3 : Zitat := zitat "32007R0864" "Art. 10 Abs. 3"
  "Kann das anzuwendende Recht nicht nach den Absätzen 1 oder 2 bestimmt werden, so ist das \
  Recht des Staates anzuwenden, in dem die ungerechtfertigte Bereicherung eingetreten ist."

def art10_4 : Zitat := zitat "32007R0864" "Art. 10 Abs. 4"
  "Ergibt sich aus der Gesamtheit der Umstände, dass das außervertragliche Schuldverhältnis aus \
  ungerechtfertigter Bereicherung eine offensichtlich engere Verbindung mit einem anderen als \
  dem in den Absätzen 1, 2 und 3 bezeichneten Staat aufweist, so ist das Recht dieses anderen \
  Staates anzuwenden."

def art11_1 : Zitat := zitat "32007R0864" "Art. 11 Abs. 1"
  "Knüpft ein außervertragliches Schuldverhältnis aus Geschäftsführung ohne Auftrag an ein \
  zwischen den Parteien bestehendes Rechtsverhältnis — wie einen Vertrag oder eine unerlaubte \
  Handlung — an, das eine enge Verbindung mit dieser Geschäftsführung ohne Auftrag aufweist, so \
  ist das Recht anzuwenden, dem dieses Rechtsverhältnis unterliegt."

def art11_2 : Zitat := zitat "32007R0864" "Art. 11 Abs. 2"
  "Kann das anzuwendende Recht nicht nach Absatz 1 bestimmt werden und haben die Parteien zum \
  Zeitpunkt des Eintritts des schadensbegründenden Ereignisses ihren gewöhnlichen Aufenthalt in \
  demselben Staat, so ist das Recht dieses Staates anzuwenden."

def art11_3 : Zitat := zitat "32007R0864" "Art. 11 Abs. 3"
  "Kann das anzuwendende Recht nicht nach den Absätzen 1 oder 2 bestimmt werden, so ist das \
  Recht des Staates anzuwenden, in dem die Geschäftsführung erfolgt ist."

def art11_4 : Zitat := zitat "32007R0864" "Art. 11 Abs. 4"
  "Ergibt sich aus der Gesamtheit der Umstände, dass das außervertragliche Schuldverhältnis aus \
  Geschäftsführung ohne Auftrag eine offensichtlich engere Verbindung mit einem anderen als dem \
  in den Absätzen 1, 2 und 3 bezeichneten Staat aufweist, so ist das Recht dieses anderen \
  Staates anzuwenden."

def art12_1 : Zitat := zitat "32007R0864" "Art. 12 Abs. 1"
  "Auf außervertragliche Schuldverhältnisse aus Verhandlungen vor Abschluss eines Vertrags, \
  unabhängig davon, ob der Vertrag tatsächlich geschlossen wurde oder nicht, ist das Recht \
  anzuwenden, das auf den Vertrag anzuwenden ist oder anzuwenden gewesen wäre, wenn er \
  geschlossen worden wäre."

def art12_2_a : Zitat := zitat "32007R0864" "Art. 12 Abs. 2 Buchst. a"
  "das Recht des Staates, in dem der Schaden eingetreten ist, unabhängig davon, in welchem Staat \
  das schadensbegründende Ereignis oder indirekte Schadensfolgen eingetreten sind, oder,"

def art12_2_b : Zitat := zitat "32007R0864" "Art. 12 Abs. 2 Buchst. b"
  "wenn die Parteien zum Zeitpunkt des Eintritts des schadensbegründenden Ereignisses ihren \
  gewöhnlichen Aufenthalt in demselben Staat haben, das Recht dieses Staates, oder,"

def art12_2_c : Zitat := zitat "32007R0864" "Art. 12 Abs. 2 Buchst. c"
  "wenn sich aus der Gesamtheit der Umstände ergibt, dass das außervertragliche \
  Schuldverhältnis aus Verhandlungen vor Abschluss eines Vertrags eine offensichtlich engere \
  Verbindung mit einem anderen als dem in den Buchstaben a oder b bezeichneten Staat aufweist, \
  das Recht dieses anderen Staates."

def art13 : Zitat := zitat "32007R0864" "Art. 13"
  "Auf außervertragliche Schuldverhältnisse aus einer Verletzung von Rechten des geistigen \
  Eigentums ist für die Zwecke dieses Kapitels Artikel 8 anzuwenden."

def art14_1_a : Zitat := zitat "32007R0864" "Art. 14 Abs. 1 Buchst. a"
  "durch eine Vereinbarung nach Eintritt des schadensbegründenden Ereignisses;"

def art14_1_b : Zitat := zitat "32007R0864" "Art. 14 Abs. 1 Buchst. b"
  "wenn alle Parteien einer kommerziellen Tätigkeit nachgehen, auch durch eine vor Eintritt des \
  schadensbegründenden Ereignisses frei ausgehandelte Vereinbarung."

def art14_1_uabs2 : Zitat := zitat "32007R0864" "Art. 14 Abs. 1 UAbs. 2"
  "Die Rechtswahl muss ausdrücklich erfolgen oder sich mit hinreichender Sicherheit aus den \
  Umständen des Falles ergeben und lässt Rechte Dritter unberührt."

def art14_2 : Zitat := zitat "32007R0864" "Art. 14 Abs. 2"
  "Sind alle Elemente des Sachverhalts zum Zeitpunkt des Eintritts des schadensbegründenden \
  Ereignisses in einem anderen als demjenigen Staat belegen, dessen Recht gewählt wurde, so \
  berührt die Rechtswahl der Parteien nicht die Anwendung derjenigen Bestimmungen des Rechts \
  dieses anderen Staates, von denen nicht durch Vereinbarung abgewichen werden kann."

def art14_3 : Zitat := zitat "32007R0864" "Art. 14 Abs. 3"
  "Sind alle Elemente des Sachverhalts zum Zeitpunkt des Eintritts des schadensbegründenden \
  Ereignisses in einem oder mehreren Mitgliedstaaten belegen, so berührt die Wahl des Rechts \
  eines Drittstaats durch die Parteien nicht die Anwendung — gegebenenfalls in der von dem \
  Mitgliedstaat des angerufenen Gerichts umgesetzten Form — der Bestimmungen des \
  Gemeinschaftsrechts, von denen nicht durch Vereinbarung abgewichen werden kann."

def art16 : Zitat := zitat "32007R0864" "Art. 16"
  "Diese Verordnung berührt nicht die Anwendung der nach dem Recht des Staates des angerufenen \
  Gerichts geltenden Vorschriften, die ohne Rücksicht auf das für das außervertragliche \
  Schuldverhältnis maßgebende Recht den Sachverhalt zwingend regeln."

def art17 : Zitat := zitat "32007R0864" "Art. 17"
  "Bei der Beurteilung des Verhaltens der Person, deren Haftung geltend gemacht wird, sind \
  faktisch und soweit angemessen die Sicherheits- und Verhaltensregeln zu berücksichtigen, die \
  an dem Ort und zu dem Zeitpunkt des haftungsbegründenden Ereignisses in Kraft sind."

def art18 : Zitat := zitat "32007R0864" "Art. 18"
  "Der Geschädigte kann seinen Anspruch direkt gegen den Versicherer des Haftenden geltend \
  machen, wenn dies nach dem auf das außervertragliche Schuldverhältnis oder nach dem auf den \
  Versicherungsvertrag anzuwendenden Recht vorgesehen ist."

def art24 : Zitat := zitat "32007R0864" "Art. 24"
  "Unter dem nach dieser Verordnung anzuwendenden Recht eines Staates sind die in diesem Staat \
  geltenden Rechtsnormen unter Ausschluss derjenigen des Internationalen Privatrechts zu \
  verstehen."

def art26 : Zitat := zitat "32007R0864" "Art. 26"
  "Die Anwendung einer Vorschrift des nach dieser Verordnung bezeichneten Rechts kann nur \
  versagt werden, wenn ihre Anwendung mit der öffentlichen Ordnung („ordre public“) des Staates \
  des angerufenen Gerichts offensichtlich unvereinbar ist."

/-! ## Ungerechtfertigte Bereicherung (Art. 10), GoA (Art. 11) und c.i.c. (Art. 12) samt Art. 13 -/

/-- Gemeinsame Sachverhaltsstruktur für die vierstufige Anknüpfung nach Art. 10
    (ungerechtfertigte Bereicherung) und Art. 11 (Geschäftsführung ohne Auftrag). -/
structure AkzessorikFall where
  /-- Betrifft das außervertragliche Schuldverhältnis eine Verletzung von Rechten des geistigen
      Eigentums? Falls `some ip`, verweist Art. 13 vorrangig auf Art. 8! -/
  ipVerletzung : Option GeistigesEigentumFall
  /-- Abs. 1: Knüpft der Anspruch an ein zwischen den Parteien bestehendes eng verbundenes
      Rechtsverhältnis (z. B. Vertrag oder unerlaubte Handlung) an? (`none` → `.offen`). -/
  bestehendesRechtsverhaeltnisEng : Option Bool
  /-- Recht, dem das bestehende Rechtsverhältnis nach Abs. 1 unterliegt. -/
  rechtsverhaeltnisStaat : Option Staat
  /-- Abs. 2: Gewöhnlicher Aufenthalt beider Parteien zum maßgeblichen Ereigniszeitpunkt. -/
  aufenthaltParteiA : Staat
  aufenthaltParteiB : Staat
  /-- Abs. 3: Staat des Eintritts der ungerechtfertigten Bereicherung (Art. 10 Abs. 3) bzw.
      Staat, in dem die Geschäftsführung erfolgt ist (Art. 11 Abs. 3). -/
  handlungOderEintrittsort : Staat
  /-- Abs. 4: Offensichtlich engere Verbindung mit einem anderen Staat? (`none` → `.offen`). -/
  offensichtlichEngereVerbindung : Option Bool
  /-- Der andere Staat im Sinne des Abs. 4, falls bekannt. -/
  engereVerbindungStaat : Option Staat
deriving DecidableEq, Repr

/-- Interne vierstufige Anknüpfungsfunktion für Art. 10 und Art. 11 (inkl. Art. 13). -/
def bestimmeKapitelIIIAkzessorisch (f : AkzessorikFall) : Rechtsbestimmung :=
  match f.ipVerletzung with
  | some ip => art8GeistigesEigentumRecht ip
  | none =>
    let basis : Option Staat :=
      match f.bestehendesRechtsverhaeltnisEng with
      | none => none
      | some true => f.rechtsverhaeltnisStaat
      | some false =>
        if f.aufenthaltParteiA == f.aufenthaltParteiB then
          some f.aufenthaltParteiA
        else
          some f.handlungOderEintrittsort
    match basis with
    | none => .offen
    | some basisStaat =>
      wendeAusweichklauselAn basisStaat f.offensichtlichEngereVerbindung f.engereVerbindungStaat

/-- Art. 10 i. V. m. Art. 13: Anzuwendendes Sachrecht bei ungerechtfertigter Bereicherung. -/
def art10BereicherungRecht (f : AkzessorikFall) : Rechtsbestimmung :=
  bestimmeKapitelIIIAkzessorisch f

/-- Art. 11 i. V. m. Art. 13: Anzuwendendes Sachrecht bei Geschäftsführung ohne Auftrag
    (*negotiorum gestio*). -/
def art11GeschaeftsfuehrungRecht (f : AkzessorikFall) : Rechtsbestimmung :=
  bestimmeKapitelIIIAkzessorisch f

/-- Sachverhalt zur Bestimmung des Statuts für Verschulden bei Vertragsverhandlungen
    (*culpa in contrahendo*, Art. 12 i. V. m. Art. 13).
    Beachte ErwG 30: Art. 12 gilt nur für außervertragliche Schuldverhältnisse in unmittelbarem
    Zusammenhang mit den Verhandlungen vor Vertragsschluss; Personenschäden, die während
    Vertragsverhandlungen zugefügt werden, unterliegen Art. 4 (oder anderen einschlägigen
    Bestimmungen), nicht Art. 12. -/
structure CicFall where
  /-- Betrifft der Anspruch eine Verletzung geistigen Eigentums (Art. 13 → Art. 8)? -/
  ipVerletzung : Option GeistigesEigentumFall
  /-- Wurde der Vertrag tatsächlich geschlossen? (Nach Art. 12 Abs. 1 für die Anknüpfung
      ausdrücklich *irrelevant*.) -/
  vertragGeschlossen : Bool
  /-- Art. 12 Abs. 1: Recht, das auf den Vertrag anzuwenden ist oder anzuwenden gewesen wäre,
      wenn er geschlossen worden wäre (`none` bedeutet: nach Abs. 1 nicht bestimmbar → Abs. 2). -/
  hypothetischesVertragsstatut : Option Staat
  /-- Art. 12 Abs. 2 Buchst. a: Staat des Schadenseintritts (Erfolgsort). -/
  erfolgsort : Staat
  /-- Art. 12 Abs. 2 Buchst. b: Gewöhnlicher Aufenthalt der Parteien zum Zeitpunkt des
      schadensbegründenden Ereignisses. -/
  aufenthaltParteiA : Staat
  aufenthaltParteiB : Staat
  /-- Art. 12 Abs. 2 Buchst. c: Offensichtlich engere Verbindung (nur im subsidiären Anwendungsfall
      des Abs. 2). -/
  offensichtlichEngereVerbindungAbs2 : Option Bool
  engereVerbindungStaatAbs2 : Option Staat
deriving DecidableEq, Repr

/-- Art. 12 i. V. m. Art. 13: Bestimmt das auf Verschulden bei Vertragsverhandlungen anzuwendende
    Sachrecht (nur für Ansprüche in unmittelbarem Zusammenhang mit Vertragsverhandlungen;
    Personenschäden während Vertragsverhandlungen fallen nach ErwG 30 unter Art. 4, nicht unter
    Art. 12). -/
def art12CicRecht (c : CicFall) : Rechtsbestimmung :=
  match c.ipVerletzung with
  | some ip => art8GeistigesEigentumRecht ip
  | none =>
    match c.hypothetischesVertragsstatut with
    | some vertragsStaat => .recht vertragsStaat
    | none =>
      let basisAbs2 : Staat :=
        if c.aufenthaltParteiA == c.aufenthaltParteiB then
          c.aufenthaltParteiA
        else
          c.erfolgsort
      wendeAusweichklauselAn basisAbs2
        c.offensichtlichEngereVerbindungAbs2 c.engereVerbindungStaatAbs2

/-! ## Freie Rechtswahl und ihre Schranken (Art. 14 i. V. m. Art. 6 Abs. 4, Art. 8 Abs. 3) -/

/-- Sachbereich des außervertraglichen Schuldverhältnisses für die Prüfung von
    Rechtswahlsperren (Art. 6 Abs. 4, Art. 8 Abs. 3, Art. 13). -/
inductive RechtswahlSachbereich where
  /-- Allgemeines Delikt (Art. 4), Produkthaftung (Art. 5), Umwelt (Art. 7), Arbeitskampf
      (Art. 9), Kapitel III ohne IP-Verletzung (Art. 10–12). -/
  | allgemeinZulaessig
  /-- Art. 6 Abs. 1 oder Abs. 3: marktbezogener unlauterer Wettbewerb oder Kartellrecht
      (stets unabdingbar nach Art. 6 Abs. 4). -/
  | wettbewerbArt6MarktOderKartell
  /-- Art. 6 Abs. 2: ausschließlich ein bestimmter Wettbewerber betroffen (Verweis auf Art. 4;
      Reichweite von Art. 6 Abs. 4 je nach `LesartArt6Abs4BeiAbs2`). -/
  | wettbewerbArt6Bilateral
  /-- Art. 8 (auch über Art. 13): Verletzung von Rechten des geistigen Eigentums
      (stets unabdingbar nach Art. 8 Abs. 3). -/
  | geistigesEigentumArt8
deriving DecidableEq, Repr

/-- Zeitpunkt der Rechtswahlvereinbarung (Art. 14 Abs. 1 Buchst. a vs. Buchst. b). -/
inductive RechtswahlZeitpunkt where
  /-- Art. 14 Abs. 1 Buchst. a: nach Eintritt des schadensbegründenden Ereignisses. -/
  | nachtraeglich
  /-- Art. 14 Abs. 1 Buchst. b: vor Eintritt des schadensbegründenden Ereignisses. -/
  | vorherig
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung einer Rechtswahlvereinbarung nach Art. 14. -/
structure RechtswahlFall where
  sachbereich : RechtswahlSachbereich
  zeitpunkt : RechtswahlZeitpunkt
  /-- Gewähltes Recht (kann nach Art. 3 auch ein Drittstaatsrecht sein). -/
  gewaehltesRecht : Staat
  /-- Gehen *alle* Parteien einer kommerziellen Tätigkeit nach (Art. 14 Abs. 1 Buchst. b)? -/
  alleKommerziellTaetig : Bool
  /-- Bei vorheriger Rechtswahl: Wurde die Vereinbarung *frei ausgehandelt* (keine bloß
      einseitig gestellten AGB, Art. 14 Abs. 1 Buchst. b)? (`none` → `.offen`). -/
  freiAusgehandelt : Option Bool
  /-- Erfolgte die Rechtswahl ausdrücklich oder ergibt sie sich mit hinreichender Sicherheit aus
      den Umständen des Falles (Art. 14 Abs. 1 UAbs. 2)? (`none` → `.offen`). -/
  ausdruecklichOderHinreichendSicher : Option Bool
  /-- Art. 14 Abs. 2 und Abs. 3: Liste der Staaten, in denen zum Zeitpunkt des Eintritts des
      schadensbegründenden Ereignisses Elemente des Sachverhalts belegen sind. Sowohl die
      Binnenfall-Voraussetzung des Art. 14 Abs. 2 (alle Elemente in einem einzigen Staat) als auch
      die Unionsrechts-Schranke des Art. 14 Abs. 3 (alle Elemente in einem oder mehreren
      Rom-II-Mitgliedstaaten i. S. d. Art. 1 Abs. 4) werden einheitlich hieraus abgeleitet. -/
  sachverhaltsStaaten : List Staat
deriving DecidableEq, Repr

/-- Art. 14 Abs. 1 i. V. m. Art. 6 Abs. 4 und Art. 8 Abs. 3: Ist die Rechtswahl als solche
    wirksam (vorbehaltlich der zwingenden Schranken aus Abs. 2 und Abs. 3 und der Unberührtheit
    von Rechten Dritter)? -/
def art14RechtswahlWirksam (l : LesartArt6Abs4BeiAbs2) (r : RechtswahlFall) : Ergebnis :=
  let gesperrt : Bool :=
    match r.sachbereich with
    | .allgemeinZulaessig => false
    | .wettbewerbArt6MarktOderKartell => art6Abs4Sperrt l .unlautererWettbewerbMarkt == .ja
    | .geistigesEigentumArt8 => true
    | .wettbewerbArt6Bilateral => art6Abs4Sperrt l .unlautererWettbewerbBilateral == .ja
  if gesperrt then .nein
  else
    match r.zeitpunkt with
    | .nachtraeglich =>
      match r.ausdruecklichOderHinreichendSicher with
      | some true => .ja
      | some false => .nein
      | none => .offen
    | .vorherig =>
      if !r.alleKommerziellTaetig then .nein
      else
        match r.freiAusgehandelt, r.ausdruecklichOderHinreichendSicher with
        | some false, _ | _, some false => .nein
        | some true, some true => .ja
        | _, _ => .offen

/-- Leitet aus der Liste `staaten` der Staaten, in denen zum Ereigniszeitpunkt Elemente des
    Sachverhalts belegen sind, ab, ob alle Elemente in genau einem einzigen Staat liegen. -/
def einzigerSachverhaltsStaat : List Staat → Option Staat
  | [] => none
  | s :: rest => if rest.all (· == s) then some s else none

/-- Art. 14 Abs. 2 (Binnenfall-Schranke, konsistent mit Rom I über `List Staat` → `Ergebnis`):
    Bleiben die intern zwingenden Bestimmungen des einzigen betroffenen Staates trotz Rechtswahl
    unberührt?
    * Bei leerer Staatenliste (`[]`): ehrlich `.offen` (Sachverhaltsbelegenheit fehlt).
    * Liegen alle Sachverhaltselemente in genau einem Staat `s ≠ r.gewaehltesRecht`: `.ja`.
    * Bei mehreren verschiedenen Staaten oder Wahl des Rechts desselben Staates `s`: `.nein`. -/
def art14_2_binnenfallSchranke (r : RechtswahlFall) : Ergebnis :=
  if r.sachverhaltsStaaten.isEmpty then .offen
  else
    match einzigerSachverhaltsStaat r.sachverhaltsStaaten with
    | some s => if s != r.gewaehltesRecht then .ja else .nein
    | none => .nein

/-- Art. 14 Abs. 2 (staatsbezogene Binnenfall-Schranke): Bleiben gerade die intern zwingenden
    Bestimmungen des Staates `s` trotz Rechtswahl unberührt? Abgeleitet aus
    `r.sachverhaltsStaaten`. -/
def art14_2_binnenfallZwingendesRechtBleibtUnberuehrt (r : RechtswahlFall) (s : Staat) :
    Ergebnis :=
  if r.sachverhaltsStaaten.isEmpty then .offen
  else
    match einzigerSachverhaltsStaat r.sachverhaltsStaaten with
    | some t => if t == s && s != r.gewaehltesRecht then .ja else .nein
    | none => .nein

/-- Art. 14 Abs. 3 i. V. m. Art. 1 Abs. 4 (Unionsrechts-Schranke, `List Staat` → `Ergebnis`):
    Bleiben die zwingenden Bestimmungen des Unionsrechts trotz Wahl eines Nicht-Mitgliedstaatsrechts
    unberührt?
    * Bei leerer Staatenliste (`[]`): ehrlich `.offen` (Sachverhaltsbelegenheit fehlt).
    * Beachte Art. 1 Abs. 4: Anders als Art. 1 Abs. 4 Satz 2 Rom I enthält Rom II keine Ausnahme
      für die Unionsrechts-Schranke. Dänemark (`Mitgliedstaat.DK`) gilt im Sinne der Verordnung
      nicht als „Mitgliedstaat“ (`istRomIIMitgliedstaat (.mitgliedstaat .DK) = false`), sodass
      `[DE, DK]` mit gewähltem `CH` unter wörtlichem Art. 1 Abs. 4 `.nein` liefert, während
      `[DE, FR]` mit gewähltem `DK` `.ja` liefert. -/
def art14_3_unionsrechtZwingendBleibtUnberuehrt (r : RechtswahlFall) : Ergebnis :=
  if r.sachverhaltsStaaten.isEmpty then .offen
  else if r.sachverhaltsStaaten.all istRomIIMitgliedstaat &&
          !istRomIIMitgliedstaat r.gewaehltesRecht then
    .ja
  else
    .nein

/-- Art. 14 Abs. 1 UAbs. 2: Eine Rechtswahl berührt Rechte Dritter niemals (`.nein` auf die Frage,
    ob Rechte Dritter durch die Rechtswahl beeinträchtigt werden dürfen). -/
def art14RechtswahlBeeintraechtigtRechteDritter (_r : RechtswahlFall) : Ergebnis := .nein

/-! ## Gemeinsame und sonstige Vorschriften (Art. 16, 17, 18, 24, 26) -/

/-- Art. 16 (Eingriffsnormen): Kann eine zwingende Eingriffsnorm des Staates `normStaat` über
    Art. 16 vor einem Gericht im Mitgliedstaat `forum` angewandt werden?
    * Vor einem dänischen Gericht (`.DK`) stets `.nein`, da Rom II in Dänemark nach Art. 1 Abs. 4
      nicht anwendbar ist.
    * Art. 16 erfasst *ausschließlich* Eingriffsnormen des Forumstaats (*lex fori*); anders als
      Art. 9 Abs. 3 Rom I gibt es keinen Durchgriff für Eingriffsnormen eines Drittstaats oder
      eines anderen Mitgliedstaats.
    * Nach EuGH *Da Silva Martins* (Rs. C-149/18, Urteil vom 31. 1. 2019) ist Art. 16 als
      Ausnahmebestimmung eng auszulegen; eine nationale Verjährungsfrist für den Direktanspruch
      gegen den Versicherer nach Art. 18 stellt keine Eingriffsnorm i. S. d. Art. 16 dar (sie
      unterliegt grundsätzlich dem nach Art. 15 Buchst. h anwendbaren Recht). -/
def art16EingriffsnormAnwendbar (forum : Mitgliedstaat) (normStaat : Staat)
    (istZwingendeEingriffsnorm : Option Bool) : Ergebnis :=
  if !istRomIIMitgliedstaat (.mitgliedstaat forum) then .nein
  else if normStaat != .mitgliedstaat forum then .nein
  else
    match istZwingendeEingriffsnorm with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Art. 17 (Sicherheits- und Verhaltensregeln): Sind Sicherheits- und Verhaltensregeln am
    Prüfort `regelOrt` (geltend zum Zeitpunkt `regelInKraftZumEreignis`) bei einem Ereignis am
    `handlungsort` faktisch zu berücksichtigen? -/
def art17SicherheitsregelnBeruecksichtigen (handlungsort regelOrt : Staat)
    (regelInKraftZumEreignis : Bool) (beruecksichtigungAngemessen : Option Bool) : Ergebnis :=
  if regelOrt != handlungsort || !regelInKraftZumEreignis then .nein
  else
    match beruecksichtigungAngemessen with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Art. 18 (Direktklage gegen den Versicherer des Haftenden): Alternative Anknüpfung
    (*in favorem laesi*) an das Deliktsstatut oder das Versicherungsvertragsstatut. -/
def art18DirektklageZulaessig (deliktsstatutSiehtDirektklageVor : Option Bool)
    (versicherungsstatutSiehtDirektklageVor : Option Bool) : Ergebnis :=
  match deliktsstatutSiehtDirektklageVor, versicherungsstatutSiehtDirektklageVor with
  | some true, _ | _, some true => .ja
  | some false, some false => .nein
  | _, _ => .offen

/-- Art. 24 (Ausschluss der Rück- und Weiterverweisung / *Renvoi*): Jede Verweisung nach Rom II
    ist zwingend eine Sachnormverweisung; eine abweichende Rück- oder Weiterverweisung durch das
    IPR des berufenen Staates (`iprWeiterverweisung`) wird vollständig ignoriert. -/
def art24Sachnormverweisung (berufenesRecht : Rechtsbestimmung)
    (_iprWeiterverweisung : Option Staat) : Rechtsbestimmung :=
  berufenesRecht

/-- Art. 26 (Öffentliche Ordnung / *ordre public*): Darf die Anwendung einer Vorschrift des nach
    Rom II bezeichneten Rechts vor einem Gericht im Mitgliedstaat `forum` versagt werden?
    Vor einem dänischen Gericht (`.DK`) stets `.nein`, da Rom II in Dänemark nach Art. 1 Abs. 4
    nicht anwendbar ist. -/
def art26OrdrePublicVersagungZulaessig (forum : Mitgliedstaat)
    (offensichtlichUnvereinbarMitOrdrePublic : Option Bool) : Ergebnis :=
  if !istRomIIMitgliedstaat (.mitgliedstaat forum) then .nein
  else
    match offensichtlichUnvereinbarMitOrdrePublic with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-! ## Sätze und Gegenbeispiele -/

/-- Art. 10, Art. 11 und Art. 13: Akzessorische Anknüpfung, gemeinsamer gewöhnlicher Aufenthalt,
    Eintritts- oder Geschäftsführungsort, Ausweichklausel sowie zwingender Vorrang des Art. 8 bei
    Verletzung geistigen Eigentums. -/
theorem art10_11_13_beispiele :
    let basis : AkzessorikFall := {
      ipVerletzung := none
      bestehendesRechtsverhaeltnisEng := some true
      rechtsverhaeltnisStaat := some (.mitgliedstaat .FR)
      aufenthaltParteiA := .mitgliedstaat .DE
      aufenthaltParteiB := .mitgliedstaat .DE
      handlungOderEintrittsort := .mitgliedstaat .IT
      offensichtlichEngereVerbindung := some false
      engereVerbindungStaat := none
    }
    -- Abs. 1: akzessorische Anknüpfung (FR) schlägt gemeinsamen Aufenthalt (DE)
    art10BereicherungRecht basis = .recht (.mitgliedstaat .FR) ∧
    art11GeschaeftsfuehrungRecht basis = .recht (.mitgliedstaat .FR) ∧
    -- Abs. 2: ohne bestehendes Rechtsverhältnis greift gemeinsamer Aufenthalt (DE)
    art10BereicherungRecht { basis with bestehendesRechtsverhaeltnisEng := some false } =
      .recht (.mitgliedstaat .DE) ∧
    -- Abs. 3: bei verschiedenen Aufenthalten greift Bereicherungs-/Geschäftsführungsort (IT)
    art11GeschaeftsfuehrungRecht { basis with
      bestehendesRechtsverhaeltnisEng := some false
      aufenthaltParteiB := .mitgliedstaat .AT } = .recht (.mitgliedstaat .IT) ∧
    -- Abs. 4: ungeklärte Ausweichklausel -> .offen
    art10BereicherungRecht { basis with offensichtlichEngereVerbindung := none } = .offen ∧
    -- Art. 13: bei IP-Verletzung greift vorrangig Art. 8 (Schutzland ES)
    art10BereicherungRecht { basis with
      ipVerletzung := some (.schutzland (.mitgliedstaat .ES)) } = .recht (.mitgliedstaat .ES) := by
  decide

/-- Art. 12 Abs. 1 (c.i.c.): Steht das (hypothetische) Vertragsstatut fest und liegt keine
    IP-Verletzung vor, gilt es unabhängig davon, ob der Vertrag tatsächlich geschlossen wurde
    und ohne Ausweichklausel nach Abs. 2 Buchst. c. -/
theorem art12_1_vertragsstatut_unabhaengig_von_vertragsschluss_und_ausweichklausel
    (c : CicFall) (s : Staat)
    (hKeinIP : c.ipVerletzung = none)
    (hStatut : c.hypothetischesVertragsstatut = some s)
    (geschlossenNeu : Bool) (ausweichNeu : Option Bool) :
    art12CicRecht { c with
      vertragGeschlossen := geschlossenNeu
      offensichtlichEngereVerbindungAbs2 := ausweichNeu } = .recht s := by
  simp [art12CicRecht, hKeinIP, hStatut]

/-- Art. 12 Abs. 2: Subsidiäre Anknüpfung (Erfolgsort, gemeinsamer Aufenthalt, Ausweichklausel)
    und Art. 13 (Vorrang Art. 8 bei IP-Verletzung in Vertragsverhandlungen). -/
theorem art12_2_beispiele :
    let basisAbs2 : CicFall := {
      ipVerletzung := none
      vertragGeschlossen := false
      hypothetischesVertragsstatut := none
      erfolgsort := .mitgliedstaat .IT
      aufenthaltParteiA := .mitgliedstaat .DE
      aufenthaltParteiB := .mitgliedstaat .AT
      offensichtlichEngereVerbindungAbs2 := some false
      engereVerbindungStaatAbs2 := none
    }
    -- Buchst. a: Erfolgsort (IT)
    art12CicRecht basisAbs2 = .recht (.mitgliedstaat .IT) ∧
    -- Buchst. b: gemeinsamer Aufenthalt (DE) schlägt Erfolgsort (IT)
    art12CicRecht { basisAbs2 with aufenthaltParteiB := .mitgliedstaat .DE } =
      .recht (.mitgliedstaat .DE) ∧
    -- Buchst. c: offensichtlich engere Verbindung (FR) überschreibt Buchst. a/b
    art12CicRecht { basisAbs2 with
      offensichtlichEngereVerbindungAbs2 := some true
      engereVerbindungStaatAbs2 := some (.mitgliedstaat .FR) } = .recht (.mitgliedstaat .FR) ∧
    -- Buchst. c: ungeklärt -> .offen
    art12CicRecht { basisAbs2 with offensichtlichEngereVerbindungAbs2 := none } = .offen ∧
    -- Art. 13: IP-Verletzung -> Art. 8
    art12CicRecht { basisAbs2 with
      ipVerletzung := some (.schutzland (.drittstaat "CH")) } = .recht (.drittstaat "CH") := by
  decide

/-- Art. 6 Abs. 4 und Art. 8 Abs. 3 vs. Art. 14: Im marktbezogenen Wettbewerbs- und Kartellrecht
    sowie im Immaterialgüterrecht ist jede Rechtswahl nach Art. 14 — selbst nachträglich und
    ausdrücklich zwischen Kaufleuten — absolut unzulässig. -/
theorem art14_rechtswahlsperren_wettbewerb_und_ip (l : LesartArt6Abs4BeiAbs2)
    (r : RechtswahlFall) :
    art14RechtswahlWirksam l { r with sachbereich := .wettbewerbArt6MarktOderKartell } = .nein ∧
    art14RechtswahlWirksam l { r with sachbereich := .geistigesEigentumArt8 } = .nein := by
  simp [art14RechtswahlWirksam, art6Abs4Sperrt]

/-- Art. 14 Abs. 1 Buchst. b: Eine vorherige Rechtswahl ist ausgeschlossen, sobald mindestens
    eine Partei nicht kommerziell tätig ist (Verbraucherschutz) oder die Vereinbarung nicht frei
    ausgehandelt wurde (z. B. einseitige AGB). -/
theorem art14_1_b_vorherige_rechtswahl_unwirksam_ohne_kommerz_oder_aushandeln
    (l : LesartArt6Abs4BeiAbs2) (r : RechtswahlFall) :
    art14RechtswahlWirksam l
      { r with zeitpunkt := .vorherig, alleKommerziellTaetig := false } = .nein ∧
    art14RechtswahlWirksam l
      { r with zeitpunkt := .vorherig, freiAusgehandelt := some false } = .nein := by
  constructor
  · unfold art14RechtswahlWirksam
    cases r.sachbereich <;> cases l <;> simp [art6Abs4Sperrt]
  · unfold art14RechtswahlWirksam
    cases r.sachbereich <;> cases l <;> cases r.alleKommerziellTaetig <;> simp [art6Abs4Sperrt]

/-- Art. 14 Abs. 2 (Binnenfall-Schranke aus `sachverhaltsStaaten`): Liegen alle Elemente in einem
    einzigen Staat `s`, greift Abs. 2 genau dann (`.ja`), wenn ein anderes Recht als `s` gewählt
    wurde; bei zwei verschiedenen Staaten (`s₁ ≠ s₂`) greift Abs. 2 nicht (`.nein`); bei leerer
    Liste (`[]`) antwortet das Modell ehrlich `.offen`. -/
theorem art14_2_binnenfall_aus_sachverhaltsstaaten (r : RechtswahlFall) (s s₁ s₂ : Staat) :
    (s ≠ r.gewaehltesRecht →
      art14_2_binnenfallSchranke { r with sachverhaltsStaaten := [s] } = .ja ∧
      art14_2_binnenfallZwingendesRechtBleibtUnberuehrt { r with sachverhaltsStaaten := [s] } s = .ja) ∧
    art14_2_binnenfallSchranke { r with gewaehltesRecht := s, sachverhaltsStaaten := [s] } = .nein ∧
    (s₁ ≠ s₂ →
      art14_2_binnenfallSchranke { r with sachverhaltsStaaten := [s₁, s₂] } = .nein) ∧
    art14_2_binnenfallSchranke { r with sachverhaltsStaaten := [] } = .offen := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro hNe
    have hBne : (s != r.gewaehltesRecht) = true := bne_iff_ne.mpr hNe
    simp [art14_2_binnenfallSchranke, art14_2_binnenfallZwingendesRechtBleibtUnberuehrt,
          einzigerSachverhaltsStaat, hBne]
  · simp [art14_2_binnenfallSchranke, einzigerSachverhaltsStaat]
  · intro hNe
    have hBeq : (s₂ == s₁) = false := beq_false_of_ne hNe.symm
    simp [art14_2_binnenfallSchranke, einzigerSachverhaltsStaat, hBeq]
  · simp [art14_2_binnenfallSchranke]

/-- Art. 14 Abs. 2 und Abs. 3 i. V. m. Art. 1 Abs. 4 (Dänemark-Proben):
    * `[DE, DK]` mit gewähltem `CH`: Binnenfall `.nein`, Unionsrechts-Schranke unter wörtlichem
      Art. 1 Abs. 4 `.nein` (da Dänemark nicht als „Mitgliedstaat“ i. S. d. VO gilt).
    * `[DE, FR]` mit gewähltem `CH`: Binnenfall `.nein`, Unionsrechts-Schranke `.ja`.
    * `[DE, FR]` mit gewähltem `DK`: Binnenfall `.nein`, Unionsrechts-Schranke unter wörtlichem
      Art. 1 Abs. 4 `.ja` (da Dänemark als Nicht-Mitgliedstaat wie ein Drittstaat behandelt wird!).
    * `[DE, FR]` mit gewähltem `AT`: Unionsrechts-Schranke `.nein`. -/
theorem art14_daenemark_art1_abs4_proben :
    let basis : RechtswahlFall := {
      sachbereich := .allgemeinZulaessig
      zeitpunkt := .nachtraeglich
      gewaehltesRecht := .drittstaat "CH"
      alleKommerziellTaetig := true
      freiAusgehandelt := some true
      ausdruecklichOderHinreichendSicher := some true
      sachverhaltsStaaten := [.mitgliedstaat .DE, .mitgliedstaat .DK]
    }
    let fallDeFrCh : RechtswahlFall := {
      basis with sachverhaltsStaaten := [.mitgliedstaat .DE, .mitgliedstaat .FR]
    }
    let fallDeFrDk : RechtswahlFall := {
      fallDeFrCh with gewaehltesRecht := .mitgliedstaat .DK
    }
    let fallDeFrAt : RechtswahlFall := {
      fallDeFrCh with gewaehltesRecht := .mitgliedstaat .AT
    }
    let fallDeAlleinCh : RechtswahlFall := {
      basis with sachverhaltsStaaten := [.mitgliedstaat .DE]
    }
    let fallLeer : RechtswahlFall := {
      basis with sachverhaltsStaaten := []
    }
    -- [DE, DK] mit gewähltem CH: kein Binnenfall; Art. 14 Abs. 3 unter Art. 1 Abs. 4 -> .nein
    art14_2_binnenfallSchranke basis = .nein ∧
    art14_3_unionsrechtZwingendBleibtUnberuehrt basis = .nein ∧
    -- [DE, FR] mit gewähltem CH: kein Binnenfall; Art. 14 Abs. 3 -> .ja
    art14_2_binnenfallSchranke fallDeFrCh = .nein ∧
    art14_3_unionsrechtZwingendBleibtUnberuehrt fallDeFrCh = .ja ∧
    -- [DE, FR] mit gewähltem DK: kein Binnenfall; Art. 14 Abs. 3 unter Art. 1 Abs. 4 -> .ja
    art14_2_binnenfallSchranke fallDeFrDk = .nein ∧
    art14_3_unionsrechtZwingendBleibtUnberuehrt fallDeFrDk = .ja ∧
    -- [DE, FR] mit gewähltem AT (Rom-II-MS): Art. 14 Abs. 3 -> .nein
    art14_3_unionsrechtZwingendBleibtUnberuehrt fallDeFrAt = .nein ∧
    -- Reiner Binnenfall [DE] mit gewähltem CH: sowohl Abs. 2 als auch Abs. 3 -> .ja
    art14_2_binnenfallSchranke fallDeAlleinCh = .ja ∧
    art14_2_binnenfallZwingendesRechtBleibtUnberuehrt fallDeAlleinCh (.mitgliedstaat .DE) = .ja ∧
    art14_2_binnenfallZwingendesRechtBleibtUnberuehrt fallDeAlleinCh (.mitgliedstaat .FR) = .nein ∧
    art14_3_unionsrechtZwingendBleibtUnberuehrt fallDeAlleinCh = .ja ∧
    -- Fehlende Staatenliste -> ehrlich .offen
    art14_2_binnenfallSchranke fallLeer = .offen ∧
    art14_3_unionsrechtZwingendBleibtUnberuehrt fallLeer = .offen := by
  decide

/-- Art. 14 Abs. 1–3: Beispiele zur nachträglichen und vorherigen Rechtswahl (inkl. Art. 6 Abs. 2
    unter teleologischer Lesart mit eigenständiger Art.-14-Prüfung) sowie Binnenfall- und
    Unionsrechts-Schranken. -/
theorem art14_rechtswahl_und_schranken_beispiele :
    let verbraucherNachtraeglichBinnenfallDE : RechtswahlFall := {
      sachbereich := .allgemeinZulaessig
      zeitpunkt := .nachtraeglich
      gewaehltesRecht := .drittstaat "CH"
      alleKommerziellTaetig := false
      freiAusgehandelt := some false
      ausdruecklichOderHinreichendSicher := some true
      sachverhaltsStaaten := [.mitgliedstaat .DE]
    }
    let b2bVorherigDeAt : RechtswahlFall := {
      verbraucherNachtraeglichBinnenfallDE with
      zeitpunkt := .vorherig
      alleKommerziellTaetig := true
      freiAusgehandelt := some true
      sachverhaltsStaaten := [.mitgliedstaat .DE, .mitgliedstaat .AT]
    }
    -- Nachträgliche Rechtswahl auch für Verbraucher wirksam (Abs. 1 Buchst. a)
    art14RechtswahlWirksam .wortlautGesamterArt6 verbraucherNachtraeglichBinnenfallDE = .ja ∧
    -- Vorherige Rechtswahl für Verbraucher unwirksam (Abs. 1 Buchst. b)
    art14RechtswahlWirksam .wortlautGesamterArt6
      { verbraucherNachtraeglichBinnenfallDE with zeitpunkt := .vorherig } = .nein ∧
    -- Vorherige frei ausgehandelte B2B-Rechtswahl wirksam
    art14RechtswahlWirksam .wortlautGesamterArt6 b2bVorherigDeAt = .ja ∧
    -- Ungeklärt, ob frei ausgehandelt -> .offen
    art14RechtswahlWirksam .wortlautGesamterArt6
      { b2bVorherigDeAt with freiAusgehandelt := none } = .offen ∧
    -- Art. 6 Abs. 2 teleologisch: Art. 6 Abs. 4 sperrt nicht, aber Verbraucher ex ante scheitert an Art. 14!
    art14RechtswahlWirksam .teleologischAusnahmeAbs2
      { verbraucherNachtraeglichBinnenfallDE with
        sachbereich := .wettbewerbArt6Bilateral
        zeitpunkt := .vorherig } = .nein ∧
    art14RechtswahlWirksam .teleologischAusnahmeAbs2
      { b2bVorherigDeAt with sachbereich := .wettbewerbArt6Bilateral } = .ja ∧
    art14RechtswahlWirksam .wortlautGesamterArt6
      { b2bVorherigDeAt with sachbereich := .wettbewerbArt6Bilateral } = .nein ∧
    -- Art. 14 Abs. 2: zwingendes DE-Recht bleibt bei reinem DE-Binnenfall trotz CH-Wahl unberührt
    art14_2_binnenfallSchranke verbraucherNachtraeglichBinnenfallDE = .ja ∧
    art14_2_binnenfallZwingendesRechtBleibtUnberuehrt
      verbraucherNachtraeglichBinnenfallDE (.mitgliedstaat .DE) = .ja ∧
    -- Art. 14 Abs. 2/3 bei [DE, AT] mit Wahl CH: kein Binnenfall (.nein), Unionsrecht unberührt (.ja)
    art14_2_binnenfallSchranke b2bVorherigDeAt = .nein ∧
    art14_3_unionsrechtZwingendBleibtUnberuehrt b2bVorherigDeAt = .ja ∧
    -- Rechte Dritter bleiben stets unberührt
    art14RechtswahlBeeintraechtigtRechteDritter b2bVorherigDeAt = .nein := by
  decide

/-- Art. 16 (Eingriffsnormen — kein Drittstaats-Durchgriff): Im Gegensatz zu Art. 9 Abs. 3
    Rom I erlaubt Art. 16 Rom II ausschließlich Eingriffsnormen des Forumstaats; für jeden vom
    Forum abweichenden Staat (Drittstaat oder anderer Mitgliedstaat) ist Art. 16 stets `.nein`. -/
theorem art16_keine_drittstaats_eingriffsnormen (forum : Mitgliedstaat) (normStaat : Staat)
    (z : Option Bool) (hAnders : normStaat ≠ .mitgliedstaat forum) :
    art16EingriffsnormAnwendbar forum normStaat z = .nein := by
  have hNe : (normStaat != .mitgliedstaat forum) = true := bne_iff_ne.mpr hAnders
  unfold art16EingriffsnormAnwendbar
  by_cases hdk : (!istRomIIMitgliedstaat (.mitgliedstaat forum)) = true
  · simp [hdk]
  · simp [hdk, hNe]

/-- Art. 16 i. V. m. Art. 1 Abs. 4: Vor einem dänischen Gericht (`.DK`) ist Rom II nicht
    anwendbar, sodass `art16EingriffsnormAnwendbar` unabhängig von Normstaat und Wertung stets
    `.nein` liefert. -/
theorem art16_daenemark_forum_immer_nein (normStaat : Staat) (z : Option Bool) :
    art16EingriffsnormAnwendbar .DK normStaat z = .nein := by
  simp [art16EingriffsnormAnwendbar, istRomIIMitgliedstaat]

/-- Art. 16: Positiv- und Gegenbeispiele für Forum-Eingriffsnormen vs. ausländische
    Eingriffsnormen und Dänemark-Forum. -/
theorem art16_eingriffsnormen_beispiele :
    art16EingriffsnormAnwendbar .DE (.mitgliedstaat .DE) (some true) = .ja ∧
    art16EingriffsnormAnwendbar .DE (.mitgliedstaat .DE) (some false) = .nein ∧
    art16EingriffsnormAnwendbar .DE (.mitgliedstaat .DE) none = .offen ∧
    art16EingriffsnormAnwendbar .DE (.mitgliedstaat .FR) (some true) = .nein ∧
    art16EingriffsnormAnwendbar .DE (.drittstaat "US") (some true) = .nein ∧
    art16EingriffsnormAnwendbar .DK (.mitgliedstaat .DK) (some true) = .nein := by
  decide

/-- Art. 17: Sicherheits- und Verhaltensregeln werden nur am Ort und Zeitpunkt des
    haftungsbegründenden Ereignisses faktisch berücksichtigt; bei ungeklärter Angemessenheit
    antwortet das Modell ehrlich mit `.offen`. -/
theorem art17_sicherheitsregeln_beispiele :
    art17SicherheitsregelnBeruecksichtigen
      (.mitgliedstaat .FR) (.mitgliedstaat .FR) true (some true) = .ja ∧
    art17SicherheitsregelnBeruecksichtigen
      (.mitgliedstaat .FR) (.mitgliedstaat .FR) true none = .offen ∧
    art17SicherheitsregelnBeruecksichtigen
      (.mitgliedstaat .FR) (.mitgliedstaat .DE) true (some true) = .nein ∧
    art17SicherheitsregelnBeruecksichtigen
      (.mitgliedstaat .FR) (.mitgliedstaat .FR) false (some true) = .nein := by
  decide

/-- Art. 18 (Direktklage gegen Versicherer): Alternative Anknüpfung — sieht entweder das
    Deliktsstatut oder das Versicherungsvertragsstatut die Direktklage vor, ist sie zulässig. -/
theorem art18_direktklage_alternativ_beispiele :
    art18DirektklageZulaessig (some true) (some false) = .ja ∧
    art18DirektklageZulaessig (some false) (some true) = .ja ∧
    art18DirektklageZulaessig (some true) none = .ja ∧
    art18DirektklageZulaessig none (some true) = .ja ∧
    art18DirektklageZulaessig (some false) (some false) = .nein ∧
    art18DirektklageZulaessig (some false) none = .offen ∧
    art18DirektklageZulaessig none none = .offen := by
  decide

/-- Art. 24 (Ausschluss von Rück- und Weiterverweisung / *Renvoi*): Eine im IPR des berufenen
    Staates vorgesehene Rückverweisung ans Forum oder Weiterverweisung an einen Drittstaat ändert
    das nach Rom II bezeichnete Sachrecht niemals. -/
theorem art24_renvoi_ausgeschlossen (r : Rechtsbestimmung) (weiter : Option Staat) :
    art24Sachnormverweisung r weiter = r := by
  rfl

/-- Art. 26 i. V. m. Art. 1 Abs. 4: Vor einem dänischen Gericht (`.DK`) ist Rom II nicht
    anwendbar, sodass `art26OrdrePublicVersagungZulaessig` stets `.nein` liefert. -/
theorem art26_daenemark_forum_immer_nein (u : Option Bool) :
    art26OrdrePublicVersagungZulaessig .DK u = .nein := by
  simp [art26OrdrePublicVersagungZulaessig, istRomIIMitgliedstaat]

/-- Art. 26 (Öffentliche Ordnung / *ordre public*): Die Anwendung ausländischen Rechts darf nur
    bei offensichtlicher Unvereinbarkeit mit dem *ordre public* des Forumstaats versagt werden. -/
theorem art26_ordre_public_beispiele :
    art26OrdrePublicVersagungZulaessig .DE (some true) = .ja ∧
    art26OrdrePublicVersagungZulaessig .DE (some false) = .nein ∧
    art26OrdrePublicVersagungZulaessig .DE none = .offen ∧
    art26OrdrePublicVersagungZulaessig .DK (some true) = .nein := by
  decide

end EuLawLean.RomII
