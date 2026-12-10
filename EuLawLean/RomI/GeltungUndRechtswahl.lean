import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Rom-I-Verordnung: Anwendungsbereich, universelle Anwendung und freie Rechtswahl (Art. 1, 2, 3, 28, 29 VO (EG) Nr. 593/2008)

Fassung: Erstfassung im Amtsblatt ABl. L 177 vom 4. 7. 2008, S. 6 (`32008R0593`) der
Verordnung (EG) Nr. 593/2008 des Europäischen Parlaments und des Rates vom 17. Juni 2008
über das auf vertragliche Schuldverhältnisse anzuwendende Recht (Rom I).

Modelliert:
* Art. 28 und Art. 29: zeitlicher Anwendungsbereich mit dem Stichtag 17. Dezember 2009
  (`20091217`) sowie der Sonderfrist für Art. 26 ab dem 17. Juni 2009 (`20090617`).
  Dokumentiert den Textunterschied zwischen Art. 28 der Erstfassung (`32008R0593`: „nach dem
  17. Dezember 2009“) und Art. 29 Abs. 2 („ab 17. Dezember 2009“) sowie die Berichtigung
  ABl. L 309 vom 24. 11. 2009, S. 87 („ab dem 17. Dezember 2009“), die die 1-Tages-Lücke am
  `20091217` noch vor Geltungsbeginn bereinigte (bestätigt durch EuGH, Rs. C-135/15, *Nikiforidis*).
* Art. 1 Abs. 1 bis 4 und ErwG 46: sachlicher Anwendungsbereich (vertragliche Schuldverhältnisse
  in Zivil- und Handelssachen mit Verbindung zum Recht verschiedener Staaten; Ausschluss von
  Steuer-, Zoll- und Verwaltungssachen), sämtliche Bereichsausnahmen nach Art. 1 Abs. 2 Buchst. a
  bis j sowie Beweis und Verfahren (Art. 1 Abs. 3) und der gespaltene Mitgliedstaatsbegriff des
  Art. 1 Abs. 4 (Dänemark nimmt nicht an der Rom-I-VO teil, gilt aber für Art. 3 Abs. 4 und Art. 7
  als Mitgliedstaat).
* Art. 2: universelle Anwendung (loi uniforme) — das bezeichnete Recht ist auch dann anzuwenden,
  wenn es das Recht eines Drittstaats (Nichtmitgliedstaats) ist.
* Art. 3 Abs. 1 bis 4: freie Rechtswahl (ausdrücklich oder eindeutig konkludent, für den ganzen
  Vertrag oder einen Teil — *dépeçage*), jederzeitige nachträgliche Rechtswahländerung unter
  Wahrung der Formgültigkeit nach Art. 11 und der Rechte Dritter (Abs. 2), zwingende Schranke
  beim reinen Binnenfall (Abs. 3: Unberührtheit nationaler zwingender Bestimmungen des einzigen
  betroffenen Staates) und beim reinen Unionsfall mit Wahl eines Drittstaatsrechts (Abs. 4:
  Unberührtheit zwingenden Unionsrechts, unter Einbeziehung Dänemarks nach Art. 1 Abs. 4 Satz 2).

Lesarten:
* `LesartArt28` zu Art. 28:
  * **Standardlesart** ist `LesartArt28.berichtigtAb` (`vertragsschluss ≥ 20091217`, ab dem
    17. Dezember 2009 gemäß Berichtigung ABl. L 309 vom 24. 11. 2009, S. 87 und EuGH C-135/15
    *Nikiforidis*).
  * `LesartArt28.erstfassungNach` bildet den wörtlichen Text der Erstfassung `32008R0593`
    („nach dem 17. Dezember 2009“, d. h. `> 20091217`) als dokumentierte historische Textabweichung
    zu Art. 29 Abs. 2 ab.

Nicht modelliert:
* Das Zustandekommen und die materielle Wirksamkeit der Rechtswahleinigung (Art. 3 Abs. 5 i. V. m.
  Art. 10, 11 und 13) werden nicht im Detail formalisiert, sondern über `Option Bool`
  (`einigungWirksam`) übergeben; `none` liefert ehrlich `.offen`.
* Die Konkretisierung, ob sich eine konkludente Rechtswahl „eindeutig aus den Bestimmungen des
  Vertrags oder aus den Umständen des Falles“ ergibt (Art. 3 Abs. 1 Satz 2 i. V. m. ErwG 12), ist
  eine Einzelfallwertung und wird als `Option Bool` übergeben (`none` → `.offen`).
* Besondere Kollisionsnormen in anderen Unionsrechtsakten (Art. 23), das Verhältnis zum
  Übereinkommen von Rom von 1980 (Art. 24), vorrangige internationale Übereinkommen (Art. 25),
  Mehrrechtsstaaten (Art. 22) sowie Sonderregeln der Art. 12 bis 19 (mit Ausnahme der
  Anknüpfungsregeln in den Schwestermodulen).
* Die Sonderstellung des Vereinigten Königreichs (ErwG 45, nachträgliches Opt-in 2009, Austritt
  aus der EU zum 31. 1. 2020) wird im Stand der 27 Mitgliedstaaten (2026) nicht gesondert als
  Mitgliedstaat geführt; das Vereinigte Königreich ist Drittstaat (`Staat.drittstaat "UK"`).
-/

namespace EuLawLean.RomI

open EuLawLean

/-- Verordnung (EG) Nr. 593/2008 (Rom-I-Verordnung). -/
def romIVO : Rechtsakt where
  celex := "32008R0593"
  kurz := "Rom-I-VO"
  titel := "Verordnung (EG) Nr. 593/2008 über das auf vertragliche Schuldverhältnisse anzuwendende Recht (Rom I)"
  fassung := "Erstfassung ABl. L 177 vom 4. 7. 2008, S. 6 (mit dokumentierter Berichtigung zu Art. 28 in ABl. L 309 vom 24. 11. 2009, S. 87)"

/-- Kalenderstichtag als JJJJMMTT-Zahl für Stichtagsvergleiche innerhalb des Rom-I-Pakets
    (bewusst lokal belassen, ohne `Grundlagen/` zu ändern). -/
abbrev DatumZahl := Nat

/-- Ein Staat bzw. eine Rechtsordnung im Sinne der universellen Anwendung nach Art. 2 Rom-I-VO:
    entweder ein EU-Mitgliedstaat oder ein Drittstaat (Nichtmitgliedstaat). -/
inductive Staat where
  /-- Einer der 27 Mitgliedstaaten der Europäischen Union. -/
  | mitgliedstaat (m : Mitgliedstaat)
  /-- Ein Drittstaat (Nichtmitgliedstaat), bezeichnet durch einen Code (z. B. `"CH"`, `"US"`). -/
  | drittstaat (code : String)
deriving DecidableEq, Repr

/-- Ergebnis einer kollisionsrechtlichen Rechtsbestimmung im Modell. -/
inductive Rechtsbestimmung where
  /-- Die modellierten Kollisionsnormen bestimmen das Recht dieses Staates. -/
  | bestimmt (staat : Staat)
  /-- Die geprüfte Kollisionsnorm oder die Verordnung findet keine Anwendung. -/
  | nichtAnwendbar
  /-- Das anzuwendende Recht hängt von einer nicht modellierten Wertung, einem unbestimmten
      Rechtsbegriff oder einer ungeklärten Ausweichklausel ab. -/
  | offen
deriving DecidableEq, Repr

/-! ## Wörtliche Zitate (`32008R0593`) -/

def erwg46 : Zitat := zitat "32008R0593" "ErwG 46"
  "Gemäß den Artikeln 1 und 2 des Protokolls über die Position Dänemarks im Anhang zum Vertrag \
  über die Europäische Union und dem Vertrag zur Gründung der Europäischen Gemeinschaft beteiligt \
  sich Dänemark nicht an der Annahme dieser Verordnung, die für Dänemark nicht bindend oder \
  anwendbar ist"

def art1_1 : Zitat := zitat "32008R0593" "Art. 1 Abs. 1"
  "Diese Verordnung gilt für vertragliche Schuldverhältnisse in Zivil- und Handelssachen, die \
  eine Verbindung zum Recht verschiedener Staaten aufweisen. Sie gilt insbesondere nicht für \
  Steuer- und Zollsachen sowie verwaltungsrechtliche Angelegenheiten."

def art1_2_a : Zitat := zitat "32008R0593" "Art. 1 Abs. 2 Buchst. a"
  "der Personenstand sowie die Rechts-, Geschäfts- und Handlungsfähigkeit von natürlichen \
  Personen, unbeschadet des Artikels 13;"

def art1_2_b : Zitat := zitat "32008R0593" "Art. 1 Abs. 2 Buchst. b"
  "Schuldverhältnisse aus einem Familienverhältnis oder aus Verhältnissen, die nach dem auf \
  diese Verhältnisse anzuwendenden Recht vergleichbare Wirkungen entfalten, einschließlich der \
  Unterhaltspflichten;"

def art1_2_c : Zitat := zitat "32008R0593" "Art. 1 Abs. 2 Buchst. c"
  "Schuldverhältnisse aus ehelichen Güterständen, aus Güterständen aufgrund von Verhältnissen, \
  die nach dem auf diese Verhältnisse anzuwendenden Recht mit der Ehe vergleichbare Wirkungen \
  entfalten, und aus Testamenten und Erbrecht;"

def art1_2_d : Zitat := zitat "32008R0593" "Art. 1 Abs. 2 Buchst. d"
  "Verpflichtungen aus Wechseln, Schecks, Eigenwechseln und anderen handelbaren Wertpapieren, \
  soweit die Verpflichtungen aus diesen anderen Wertpapieren aus deren Handelbarkeit entstehen;"

def art1_2_e : Zitat := zitat "32008R0593" "Art. 1 Abs. 2 Buchst. e"
  "Schieds- und Gerichtsstandsvereinbarungen;"

def art1_2_f : Zitat := zitat "32008R0593" "Art. 1 Abs. 2 Buchst. f"
  "Fragen betreffend das Gesellschaftsrecht, das Vereinsrecht und das Recht der juristischen \
  Personen, wie die Errichtung durch Eintragung oder auf andere Weise, die Rechts- und \
  Handlungsfähigkeit, die innere Verfassung und die Auflösung von Gesellschaften, Vereinen und \
  juristischen Personen sowie die persönliche Haftung der Gesellschafter und der Organe für die \
  Verbindlichkeiten einer Gesellschaft, eines Vereins oder einer juristischen Person;"

def art1_2_g : Zitat := zitat "32008R0593" "Art. 1 Abs. 2 Buchst. g"
  "die Frage, ob ein Vertreter die Person, für deren Rechnung er zu handeln vorgibt, Dritten \
  gegenüber verpflichten kann, oder ob ein Organ einer Gesellschaft, eines Vereins oder einer \
  anderen juristischen Person diese Gesellschaft, diesen Verein oder diese juristische Person \
  gegenüber Dritten verpflichten kann;"

def art1_2_h : Zitat := zitat "32008R0593" "Art. 1 Abs. 2 Buchst. h"
  "die Gründung von „Trusts“ sowie die dadurch geschaffenen Rechtsbeziehungen zwischen den \
  Verfügenden, den Treuhändern und den Begünstigten;"

def art1_2_i : Zitat := zitat "32008R0593" "Art. 1 Abs. 2 Buchst. i"
  "Schuldverhältnisse aus Verhandlungen vor Abschluss eines Vertrags;"

def art1_2_j : Zitat := zitat "32008R0593" "Art. 1 Abs. 2 Buchst. j"
  "Versicherungsverträge aus von anderen Einrichtungen als den in Artikel 2 der Richtlinie \
  2002/83/EG des Europäischen Parlaments und des Rates vom 5. November 2002 über \
  Lebensversicherungen (14) genannten Unternehmen durchgeführten Geschäften, deren Zweck darin \
  besteht, den unselbstständig oder selbstständig tätigen Arbeitskräften eines Unternehmens oder \
  einer Unternehmensgruppe oder den Angehörigen eines Berufes oder einer Berufsgruppe im Todes- \
  oder Erlebensfall oder bei Arbeitseinstellung oder bei Minderung der Erwerbstätigkeit oder bei \
  arbeitsbedingter Krankheit oder Arbeitsunfällen Leistungen zu gewähren."

def art1_3 : Zitat := zitat "32008R0593" "Art. 1 Abs. 3"
  "Diese Verordnung gilt unbeschadet des Artikels 18 nicht für den Beweis und das Verfahren."

def art1_4 : Zitat := zitat "32008R0593" "Art. 1 Abs. 4"
  "Im Sinne dieser Verordnung bezeichnet der Begriff „Mitgliedstaat“ die Mitgliedstaaten, auf die \
  diese Verordnung anwendbar ist. In Artikel 3 Absatz 4 und Artikel 7 bezeichnet der Begriff \
  jedoch alle Mitgliedstaaten."

def art2 : Zitat := zitat "32008R0593" "Art. 2"
  "Das nach dieser Verordnung bezeichnete Recht ist auch dann anzuwenden, wenn es nicht das Recht \
  eines Mitgliedstaats ist."

def art3_1 : Zitat := zitat "32008R0593" "Art. 3 Abs. 1"
  "Der Vertrag unterliegt dem von den Parteien gewählten Recht. Die Rechtswahl muss ausdrücklich \
  erfolgen oder sich eindeutig aus den Bestimmungen des Vertrags oder aus den Umständen des \
  Falles ergeben. Die Parteien können die Rechtswahl für ihren ganzen Vertrag oder nur für einen \
  Teil desselben treffen."

def art3_2 : Zitat := zitat "32008R0593" "Art. 3 Abs. 2"
  "Die Parteien können jederzeit vereinbaren, dass der Vertrag nach einem anderen Recht zu \
  beurteilen ist als dem, das zuvor entweder aufgrund einer früheren Rechtswahl nach diesem \
  Artikel oder aufgrund anderer Vorschriften dieser Verordnung für ihn maßgebend war. Die \
  Formgültigkeit des Vertrags im Sinne des Artikels 11 und Rechte Dritter werden durch eine nach \
  Vertragsschluss erfolgende Änderung der Bestimmung des anzuwendenden Rechts nicht berührt."

def art3_3 : Zitat := zitat "32008R0593" "Art. 3 Abs. 3"
  "Sind alle anderen Elemente des Sachverhalts zum Zeitpunkt der Rechtswahl in einem anderen als \
  demjenigen Staat belegen, dessen Recht gewählt wurde, so berührt die Rechtswahl der Parteien \
  nicht die Anwendung derjenigen Bestimmungen des Rechts dieses anderen Staates, von denen nicht \
  durch Vereinbarung abgewichen werden kann."

def art3_4 : Zitat := zitat "32008R0593" "Art. 3 Abs. 4"
  "Sind alle anderen Elemente des Sachverhalts zum Zeitpunkt der Rechtswahl in einem oder \
  mehreren Mitgliedstaaten belegen, so berührt die Wahl des Rechts eines Drittstaats durch die \
  Parteien nicht die Anwendung der Bestimmungen des Gemeinschaftsrechts — gegebenenfalls in der \
  von dem Mitgliedstaat des angerufenen Gerichts umgesetzten Form —, von denen nicht durch \
  Vereinbarung abgewichen werden kann."

def art28 : Zitat := zitat "32008R0593" "Art. 28"
  "Diese Verordnung wird auf Verträge angewandt, die nach dem 17. Dezember 2009 geschlossen werden."

def art29 : Zitat := zitat "32008R0593" "Art. 29"
  "Sie gilt ab 17. Dezember 2009, mit Ausnahme des Artikels 26, der ab dem 17. Juni 2009 gilt."

/-! ## Zeitlicher Anwendungsbereich (Art. 28 und Art. 29) -/

/-- Allgemeiner Geltungsbeginn der Rom-I-Verordnung nach Art. 29 Abs. 2: 17. Dezember 2009. -/
def stichtagRomI : DatumZahl := 20091217

/-- Vorgezogener Geltungsbeginn des Art. 26 nach Art. 29 Abs. 2: 17. Juni 2009. -/
def stichtagArt26 : DatumZahl := 20090617

/-- Lesarten zum zeitlichen Stichtag des Art. 28 („ab“ vs. „nach dem 17. Dezember 2009“). -/
inductive LesartArt28 where
  /-- Standardlesart nach der Berichtigung ABl. L 309 vom 24. 11. 2009, S. 87 (bestätigt durch
      EuGH, Rs. C-135/15, *Nikiforidis*): Verträge, die **ab dem** 17. Dezember 2009 geschlossen
      werden (`≥ 20091217`), im Gleichlauf mit Art. 29 Abs. 2. -/
  | berichtigtAb
  /-- Wörtliche Erstfassung in ABl. L 177 vom 4. 7. 2008 (`32008R0593`): Verträge, die **nach dem**
      17. Dezember 2009 geschlossen werden (`> 20091217`), mit 1-Tages-Divergenz zu Art. 29 Abs. 2. -/
  | erstfassungNach
deriving DecidableEq, Repr

/-- Art. 29 Abs. 2: Gilt die Rom-I-Verordnung allgemein am `stichtag` (ab 17. Dezember 2009)? -/
def verordnungGeltendArt29 (stichtag : DatumZahl) : Bool :=
  decide (stichtag ≥ stichtagRomI)

/-- Art. 29 Abs. 2 Halbsatz 2: Gilt Art. 26 (Mitteilung bestehender Übereinkommen) am `stichtag`
    (ab 17. Juni 2009)? -/
def art26GeltendArt29 (stichtag : DatumZahl) : Bool :=
  decide (stichtag ≥ stichtagArt26)

/-- Art. 28: Ist die Rom-I-Verordnung zeitlich auf einen am Datum `vertragsschluss` geschlossenen
    Vertrag anwendbar? -/
def zeitlichAnwendbarArt28 (l : LesartArt28) (vertragsschluss : DatumZahl) : Bool :=
  match l with
  | .berichtigtAb => decide (vertragsschluss ≥ stichtagRomI)
  | .erstfassungNach => decide (vertragsschluss > stichtagRomI)

/-! ## Räumlicher und sachlicher Anwendungsbereich (Art. 1 und Art. 2) -/

/-- Art. 1 Abs. 4 Satz 1 i. V. m. ErwG 46: Ist der Staat ein Mitgliedstaat, auf den die
    Rom-I-Verordnung anwendbar ist (alle EU-Mitgliedstaaten außer Dänemark)? -/
def istMitgliedstaatRomI : Staat → Bool
  | .mitgliedstaat .DK => false
  | .mitgliedstaat _ => true
  | .drittstaat _ => false

/-- Art. 1 Abs. 4 Satz 2: Ist der Staat ein Mitgliedstaat im erweiterten Sinne des Art. 3 Abs. 4
    und des Art. 7 (alle 27 EU-Mitgliedstaaten einschließlich Dänemark)? -/
def istMitgliedstaatAlle : Staat → Bool
  | .mitgliedstaat _ => true
  | .drittstaat _ => false

/-- Sachbereich eines Schuldverhältnisses zur Prüfung von Art. 1 Abs. 1 bis 3. -/
inductive SachbereichArt1 where
  /-- Vertragliches Schuldverhältnis in Zivil- und Handelssachen (Art. 1 Abs. 1 Satz 1). -/
  | zivilUndHandelsvertrag
  /-- Steuer-, Zoll- oder verwaltungsrechtliche Angelegenheit (Art. 1 Abs. 1 Satz 2). -/
  | steuerZollVerwaltung
  /-- Personenstand sowie Rechts-, Geschäfts- und Handlungsfähigkeit natürlicher Personen,
      unbeschadet Art. 13 (Art. 1 Abs. 2 Buchst. a). -/
  | ausnahmePersonenstand
  /-- Schuldverhältnisse aus Familienverhältnissen inkl. Unterhaltspflichten (Buchst. b). -/
  | ausnahmeFamilienverhaeltnis
  /-- Eheliche/vergleichbare Güterstände, Testamente und Erbrecht (Buchst. c). -/
  | ausnahmeGueterstandErbrecht
  /-- Verpflichtungen aus Wechseln, Schecks, Eigenwechseln und anderen handelbaren Wertpapieren
      aus deren Handelbarkeit (Buchst. d). -/
  | ausnahmeHandelbareWertpapiere
  /-- Schieds- und Gerichtsstandsvereinbarungen (Buchst. e). -/
  | ausnahmeSchiedsGerichtsstand
  /-- Gesellschaftsrecht, Vereinsrecht und Recht juristischer Personen (Buchst. f). -/
  | ausnahmeGesellschaftsrecht
  /-- Außenverhältnis der Stellvertretung und Organvertretung (Buchst. g). -/
  | ausnahmeStellvertretungAussenverhaeltnis
  /-- Gründung von „Trusts“ und Rechtsbeziehungen im Trust (Buchst. h). -/
  | ausnahmeTrusts
  /-- Schuldverhältnisse aus Verhandlungen vor Vertragsschluss / *culpa in contrahendo*
      (Buchst. i; vgl. Art. 12 Rom-II-VO). -/
  | ausnahmeVorvertraglicheVerhandlungen
  /-- Besondere betriebliche oder berufsständische Versorgungseinrichtungen außerhalb von
      Art. 2 RL 2002/83/EG (Buchst. j). -/
  | ausnahmeBesondereVersicherungseinrichtungen
  /-- Beweis und Verfahren, unbeschadet Art. 18 (Art. 1 Abs. 3). -/
  | ausnahmeBeweisUndVerfahren
deriving DecidableEq, Repr

/-- Art. 1 Abs. 1 bis 3: Fällt der Sachbereich sachlich in den Anwendungsbereich der Rom-I-VO? -/
def sachlichErfasstArt1 : SachbereichArt1 → Bool
  | .zivilUndHandelsvertrag => true
  | _ => false

/-- Eingaben zur Prüfung des Anwendungsbereichs der Rom-I-Verordnung (Art. 1 und Art. 28). -/
structure AnwendungsbereichAnfrage where
  /-- Staat des angerufenen Gerichts (unmittelbare Geltung nur in Rom-I-Mitgliedstaaten,
      nicht in Dänemark und nicht in Drittstaaten). -/
  gerichtsstaat : Staat
  /-- Datum des Vertragsschlusses (Art. 28). -/
  vertragsschluss : DatumZahl
  /-- Sachliche Einordnung nach Art. 1 Abs. 1 bis 3. -/
  sachbereich : SachbereichArt1
  /-- Besteht eine Verbindung zum Recht verschiedener Staaten i. S. d. Art. 1 Abs. 1 Satz 1
      (einschließlich einer Rechtswahl nach Art. 3 Abs. 3)? -/
  verbindungZuVerschiedenenStaaten : Bool
deriving DecidableEq, Repr

/-- Art. 1 Abs. 1 bis 4 und Art. 28: Ist die Rom-I-Verordnung vor dem angerufenen Gericht auf den
    Vertrag anwendbar? -/
def romIAnwendbar (l : LesartArt28) (a : AnwendungsbereichAnfrage) : Ergebnis :=
  if istMitgliedstaatRomI a.gerichtsstaat &&
     zeitlichAnwendbarArt28 l a.vertragsschluss &&
     sachlichErfasstArt1 a.sachbereich &&
     a.verbindungZuVerschiedenenStaaten then
    .ja
  else
    .nein

/-- Art. 2 (Universelle Anwendung): Darf das nach der Rom-I-VO berufene Recht angewandt werden,
    unabhängig davon, ob es das Recht eines Mitgliedstaats (mit/ohne Dänemark) oder eines
    Drittstaats ist? Stets `.ja` (loi uniforme). -/
def berufenesRechtAnwendbarArt2 (_berufenerStaat : Staat) : Ergebnis :=
  .ja

/-! ## Freie Rechtswahl und zwingende Schranken (Art. 3) -/

/-- Art der Rechtswahl nach Art. 3 Abs. 1 Satz 2. -/
inductive RechtswahlForm where
  /-- Keine Rechtswahl getroffen. -/
  | keine
  /-- Ausdrückliche Rechtswahl zugunsten von `staat`. -/
  | ausdruecklich (staat : Staat)
  /-- Konkludente Rechtswahl zugunsten von `staat`; `eindeutig` hält die Einzelfallwertung fest,
      ob sich die Wahl eindeutig aus den Vertragsbestimmungen oder den Umständen des Falles ergibt. -/
  | konkludent (staat : Staat) (eindeutig : Option Bool)
deriving DecidableEq, Repr

/-- Eingaben zur Bestimmung des gewählten Rechts nach Art. 3 Abs. 1, 2 und 5. -/
structure RechtswahlAnfrage where
  /-- Ist die Rom-I-Verordnung auf den Vertrag anwendbar? -/
  romIGilt : Bool
  /-- Getroffene Rechtswahl (ausdrücklich, konkludent oder keine). -/
  wahl : RechtswahlForm
  /-- Art. 3 Abs. 1 Satz 3: Erfolgt die Rechtswahl nur für einen Teil des Vertrags (*dépeçage*)?
      Dies lässt die Wirksamkeit für den gewählten Vertragsteil unberührt. -/
  nurVertragsteil : Bool
  /-- Art. 3 Abs. 2 Satz 1: Handelt es sich um eine nachträgliche Änderung der Rechtswahl?
      Dies ist jederzeit zulässig. -/
  nachtraeglicheAenderung : Bool
  /-- Art. 3 Abs. 5 i. V. m. Art. 10, 11 und 13: Ist die Einigung über die Rechtswahl wirksam
      zustande gekommen? `none` führt ehrlich zu `.offen`. -/
  einigungWirksam : Option Bool
deriving DecidableEq, Repr

/-- Art. 2 und Art. 3 Abs. 1, 2 und 5: Welches Recht wird durch die freie Rechtswahl berufen?
    * Ohne Anwendbarkeit der VO oder ohne Rechtswahl (bzw. bei nicht eindeutiger konkludenter Wahl
      oder unwirksamer Einigung): `.nichtAnwendbar` (es greift die objektive Anknüpfung).
    * Bei ungeklärter Eindeutigkeit einer konkludenten Wahl oder ungeklärter Wirksamkeit der
      Einigung: ehrlich `.offen`.
    * Bei wirksamer Rechtswahl: `.bestimmt s` — gemäß Art. 2 auch für Drittstaaten. -/
def rechtswahlBestimmungArt3 (a : RechtswahlAnfrage) : Rechtsbestimmung :=
  if !a.romIGilt then .nichtAnwendbar
  else
    match a.wahl with
    | .keine => .nichtAnwendbar
    | .ausdruecklich s =>
      match a.einigungWirksam with
      | some true => .bestimmt s
      | some false => .nichtAnwendbar
      | none => .offen
    | .konkludent s eindeutig =>
      match eindeutig, a.einigungWirksam with
      | some true, some true => .bestimmt s
      | some false, _ | _, some false => .nichtAnwendbar
      | _, _ => .offen

/-- Art. 3 Abs. 2 Satz 2: Beeinträchtigt eine nach Vertragsschluss erfolgende Änderung der
    Rechtswahl die Formgültigkeit des Vertrags nach Art. 11 oder bestehende Rechte Dritter? -/
def nachtraeglicheAenderungBeeintraechtigtFormOderDritte (romIGilt : Bool)
    (nachtraeglicheAenderung : Bool) : Ergebnis :=
  if !romIGilt then .offen
  else if nachtraeglicheAenderung then .nein
  else .nein

/-- Art. 3 Abs. 3 (reiner Binnenfall): Bleiben zwingende Bestimmungen des einzigen betroffenen
    Staates trotz Rechtswahl unberührt?
    * `alleAnderenElementeIn = some s` bedeutet: alle anderen Elemente des Sachverhalts zum
      Zeitpunkt der Rechtswahl sind ausschließlich im Staat `s` belegen.
    * Nur wenn `s ≠ gewaehlt`, greift Art. 3 Abs. 3 (`.ja`); sobald mindestens ein weiteres
      objektives Element in einem zweiten Staat liegt (`none`) oder das Recht von `s` selbst
      gewählt wurde, greift Art. 3 Abs. 3 nicht (`.nein`). -/
def binnenfallSchrankeArt3Abs3 (gewaehlt : Staat)
    (alleAnderenElementeIn : Option Staat) : Ergebnis :=
  match alleAnderenElementeIn with
  | some s => if s != gewaehlt then .ja else .nein
  | none => .nein

/-- Art. 3 Abs. 4 i. V. m. Art. 1 Abs. 4 Satz 2 (reiner Unionsfall): Bleiben zwingende
    Bestimmungen des Unionsrechts (ggf. in der vom Mitgliedstaat des angerufenen Gerichts
    umgesetzten Form) trotz Wahl eines Drittstaatsrechts unberührt?
    * Greift genau dann (`.ja`), wenn alle anderen Elemente des Sachverhalts zum Zeitpunkt der
      Rechtswahl in einem oder mehreren Mitgliedstaaten (einschließlich Dänemarks nach Art. 1
      Abs. 4 Satz 2) belegen sind **und** das gewählte Recht das Recht eines Drittstaats ist. -/
def unionsfallSchrankeArt3Abs4 (gewaehlt : Staat)
    (alleAnderenElementeInMitgliedstaaten : Bool) : Ergebnis :=
  if alleAnderenElementeInMitgliedstaaten && !istMitgliedstaatAlle gewaehlt then
    .ja
  else
    .nein

/-! ## Beweise, Grenzfälle und Struktursätze -/

/-- Art. 28 und Art. 29: Beidseitige Stichtagsgrenzen (`20091216`/`20091217`/`20091218` sowie
    `20090616`/`20090617` für Art. 26) und Nachweis der 1-Tages-Divergenz zwischen dem Wortlaut
    der Erstfassung `32008R0593` („nach dem 17. Dezember 2009“) und Art. 29 Abs. 2 („ab
    17. Dezember 2009“), die durch die Berichtigung ABl. L 309 vom 24. 11. 2009, S. 87 behoben
    wurde. -/
theorem art28_art29_stichtagsgrenzen_und_berichtigung :
    -- Art. 29 Abs. 2: allgemeiner Geltungsbeginn 17. 12. 2009 und Art. 26 ab 17. 6. 2009
    verordnungGeltendArt29 20091216 = false ∧
    verordnungGeltendArt29 20091217 = true ∧
    art26GeltendArt29 20090616 = false ∧
    art26GeltendArt29 20090617 = true ∧
    -- Art. 28 (berichtigt, Standardlesart): ab 17. 12. 2009 (beidseitige Grenze 20091216/20091217)
    zeitlichAnwendbarArt28 .berichtigtAb 20091216 = false ∧
    zeitlichAnwendbarArt28 .berichtigtAb 20091217 = true ∧
    -- Art. 28 (Erstfassung 32008R0593): „nach dem 17. Dezember 2009“ → 1-Tages-Lücke am 20091217
    zeitlichAnwendbarArt28 .erstfassungNach 20091217 = false ∧
    zeitlichAnwendbarArt28 .erstfassungNach 20091218 = true := by
  decide

/-- Art. 28 (Erstfassung `32008R0593`) vs. Art. 29 Abs. 2: Genau am 17. Dezember 2009
    (`20091217`) fallen die Erstfassungslesart von Art. 28 und der Geltungsbeginn nach Art. 29
    Abs. 2 auseinander, während die berichtigte Lesart mit Art. 29 Abs. 2 übereinstimmt. -/
theorem art28_erstfassung_vs_art29_eintagesluecke :
    verordnungGeltendArt29 stichtagRomI = true ∧
    zeitlichAnwendbarArt28 .erstfassungNach stichtagRomI = false ∧
    zeitlichAnwendbarArt28 .berichtigtAb stichtagRomI = true := by
  decide

/-- Art. 1 Abs. 4 Satz 1 vs. Satz 2: Gespaltener Mitgliedstaatsbegriff für Dänemark (kein
    Rom-I-Mitgliedstaat nach Abs. 4 Satz 1 i. V. m. ErwG 46, wohl aber Mitgliedstaat im Sinne
    von Art. 3 Abs. 4 und Art. 7 nach Abs. 4 Satz 2). -/
theorem art1_4_daenemark_gespalten :
    istMitgliedstaatRomI (.mitgliedstaat .DK) = false ∧
    istMitgliedstaatAlle (.mitgliedstaat .DK) = true ∧
    istMitgliedstaatRomI (.mitgliedstaat .DE) = true ∧
    istMitgliedstaatAlle (.mitgliedstaat .DE) = true ∧
    istMitgliedstaatRomI (.drittstaat "CH") = false ∧
    istMitgliedstaatAlle (.drittstaat "CH") = false := by
  decide

/-- Art. 1 Abs. 1 bis 4 und Art. 28: Positivbeispiel, Dänemark-Ausschluss, Stichtagsgrenze sowie
    Bereichsausnahmen (u. a. Personenstand, Gesellschaftsrecht, Schieds- und
    Gerichtsstandsvereinbarungen, Steuerrecht, fehlender Auslandsbezug). -/
theorem art1_anwendungsbereich_beispiele :
    let basis : AnwendungsbereichAnfrage := {
      gerichtsstaat := .mitgliedstaat .DE
      vertragsschluss := 20091217
      sachbereich := .zivilUndHandelsvertrag
      verbindungZuVerschiedenenStaaten := true
    }
    -- Positivfall ab 17. 12. 2009 vor deutschem Gericht
    romIAnwendbar .berichtigtAb basis = .ja ∧
    -- Vor Stichtag (16. 12. 2009) nicht anwendbar
    romIAnwendbar .berichtigtAb { basis with vertragsschluss := 20091216 } = .nein ∧
    -- Vor dänischem Gericht oder Drittstaatsgericht nicht anwendbar (Art. 1 Abs. 4 Satz 1)
    romIAnwendbar .berichtigtAb { basis with gerichtsstaat := .mitgliedstaat .DK } = .nein ∧
    romIAnwendbar .berichtigtAb { basis with gerichtsstaat := .drittstaat "CH" } = .nein ∧
    -- Sachliche Ausschlüsse (Art. 1 Abs. 1 Satz 2, Abs. 2 Buchst. a, e, f, i, Abs. 3)
    romIAnwendbar .berichtigtAb { basis with sachbereich := .steuerZollVerwaltung } = .nein ∧
    romIAnwendbar .berichtigtAb { basis with sachbereich := .ausnahmePersonenstand } = .nein ∧
    romIAnwendbar .berichtigtAb { basis with sachbereich := .ausnahmeSchiedsGerichtsstand } = .nein ∧
    romIAnwendbar .berichtigtAb { basis with sachbereich := .ausnahmeGesellschaftsrecht } = .nein ∧
    romIAnwendbar .berichtigtAb { basis with sachbereich := .ausnahmeVorvertraglicheVerhandlungen } = .nein ∧
    romIAnwendbar .berichtigtAb { basis with sachbereich := .ausnahmeBeweisUndVerfahren } = .nein ∧
    -- Ohne Verbindung zum Recht verschiedener Staaten nicht anwendbar
    romIAnwendbar .berichtigtAb { basis with verbindungZuVerschiedenenStaaten := false } = .nein := by
  decide

/-- Art. 2 (Universelle Anwendung): Jede wirksame ausdrückliche Rechtswahl zugunsten eines
    Drittstaats beruft das Recht dieses Drittstaats uneingeschränkt. -/
theorem art2_drittstaatsrecht_berufen (code : String) (teil nachtraeglich : Bool) :
    rechtswahlBestimmungArt3 {
      romIGilt := true
      wahl := .ausdruecklich (.drittstaat code)
      nurVertragsteil := teil
      nachtraeglicheAenderung := nachtraeglich
      einigungWirksam := some true
    } = .bestimmt (.drittstaat code) ∧
    berufenesRechtAnwendbarArt2 (.drittstaat code) = .ja := by
  simp [rechtswahlBestimmungArt3, berufenesRechtAnwendbarArt2]

/-- Art. 3 Abs. 1 bis 2: Ausdrückliche Wahl, konkludente Wahl (eindeutig vs. ungeklärt → `.offen`
    vs. nicht eindeutig), Teilrechtswahl (*dépeçage*), nachträgliche Änderung (Form und Rechte
    Dritter bleiben unberührt). -/
theorem art3_1_2_rechtswahl_beispiele :
    let basis : RechtswahlAnfrage := {
      romIGilt := true
      wahl := .ausdruecklich (.mitgliedstaat .AT)
      nurVertragsteil := false
      nachtraeglicheAenderung := false
      einigungWirksam := some true
    }
    -- Ausdrückliche Wahl und Teilrechtswahl / nachträgliche Änderung
    rechtswahlBestimmungArt3 basis = .bestimmt (.mitgliedstaat .AT) ∧
    rechtswahlBestimmungArt3 { basis with nurVertragsteil := true, nachtraeglicheAenderung := true } =
      .bestimmt (.mitgliedstaat .AT) ∧
    -- Konkludente Rechtswahl: eindeutig → bestimmt, ungeklärt → offen, nicht eindeutig → nichtAnwendbar
    rechtswahlBestimmungArt3 { basis with wahl := .konkludent (.drittstaat "US") (some true) } =
      .bestimmt (.drittstaat "US") ∧
    rechtswahlBestimmungArt3 { basis with wahl := .konkludent (.drittstaat "US") none } = .offen ∧
    rechtswahlBestimmungArt3 { basis with wahl := .konkludent (.drittstaat "US") (some false) } =
      .nichtAnwendbar ∧
    -- Ungeklärte Wirksamkeit der Einigung → offen
    rechtswahlBestimmungArt3 { basis with einigungWirksam := none } = .offen ∧
    -- Formgültigkeit nach Art. 11 und Rechte Dritter bleiben bei nachträglicher Änderung unberührt
    nachtraeglicheAenderungBeeintraechtigtFormOderDritte true true = .nein := by
  decide

/-- Art. 3 Abs. 3 und Abs. 4: Reiner Binnenfall, reiner Unionsfall (inkl. Sonderrolle Dänemarks
    nach Art. 1 Abs. 4 Satz 2) und Wegfall beider Schranken bei auch nur einem objektiven
    Drittstaatselement. -/
theorem art3_3_4_schranken_und_drittstaatselement :
    -- Art. 3 Abs. 3: Reiner Binnenfall DE mit Wahl von FR- oder CH-Recht → DE zwingendes Recht bleibt
    binnenfallSchrankeArt3Abs3 (.mitgliedstaat .FR) (some (.mitgliedstaat .DE)) = .ja ∧
    binnenfallSchrankeArt3Abs3 (.drittstaat "CH") (some (.mitgliedstaat .DE)) = .ja ∧
    -- Wahl des eigenen Rechts (DE) oder Mehrstaatensachverhalt → Art. 3 Abs. 3 greift nicht
    binnenfallSchrankeArt3Abs3 (.mitgliedstaat .DE) (some (.mitgliedstaat .DE)) = .nein ∧
    binnenfallSchrankeArt3Abs3 (.mitgliedstaat .FR) none = .nein ∧
    -- Art. 3 Abs. 4: Reiner Unionsfall (z. B. DE–DK oder DE–FR) + Wahl eines Drittstaatsrechts
    unionsfallSchrankeArt3Abs4 (.drittstaat "CH") true = .ja ∧
    -- Wahl von dänischem Recht fällt NICHT unter Art. 3 Abs. 4, weil DK nach Art. 1 Abs. 4 Satz 2
    -- für Art. 3 Abs. 4 als Mitgliedstaat (kein Drittstaat) gilt
    unionsfallSchrankeArt3Abs4 (.mitgliedstaat .DK) true = .nein ∧
    unionsfallSchrankeArt3Abs4 (.mitgliedstaat .FR) true = .nein ∧
    -- Sobald ein objektives Element in einem Drittstaat liegt, greifen weder Abs. 3 noch Abs. 4
    binnenfallSchrankeArt3Abs3 (.drittstaat "CH") none = .nein ∧
    unionsfallSchrankeArt3Abs4 (.drittstaat "CH") false = .nein := by
  decide

/-- Struktursatz zu Art. 3 Abs. 3 und Abs. 4: Liegen nicht alle anderen Sachverhaltselemente in
    einem einzigen Staat (`alleIn = none`) und nicht alle in Mitgliedstaaten (`alleInMS = false`),
    so greift für kein gewähltes Recht eine der beiden zwingenden Schranken des Art. 3 Abs. 3/4. -/
theorem art3_3_4_kein_schutz_bei_drittstaatselement (gewaehlt : Staat) :
    binnenfallSchrankeArt3Abs3 gewaehlt none = .nein ∧
    unionsfallSchrankeArt3Abs4 gewaehlt false = .nein := by
  simp [binnenfallSchrankeArt3Abs3, unionsfallSchrankeArt3Abs4]

end EuLawLean.RomI
