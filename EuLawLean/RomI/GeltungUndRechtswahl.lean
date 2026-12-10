import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Rom-I-Verordnung: Anwendungsbereich, universelle Anwendung und freie Rechtswahl (Art. 1, 2, 3, 28, 29 VO (EG) Nr. 593/2008)

Fassung: Konsolidierte Fassung vom 24. 7. 2008 (`02008R0593-20080724`, inkl. Berichtigung
ABl. L 309 vom 24. 11. 2009, S. 87) der Verordnung (EG) Nr. 593/2008 des Europäischen Parlaments
und des Rates vom 17. Juni 2008 über das auf vertragliche Schuldverhältnisse anzuwendende Recht
(Rom I); Erstfassung im Amtsblatt ABl. L 177 vom 4. 7. 2008, S. 6 (`32008R0593`) ausschließlich
zur Dokumentation der historischen Abweichung in Art. 28.

Modelliert:
* Art. 28 und Art. 29 UAbs. 2: zeitlicher Anwendungsbereich mit dem Stichtag 17. Dezember 2009
  (`20091217`) sowie der Sonderfrist für Art. 26 ab dem 17. Juni 2009 (`20090617`).
  Geltendes Recht ist die berichtigte Fassung `02008R0593-20080724` („ab dem 17. Dezember 2009“,
  ABl. L 309 vom 24. 11. 2009, S. 87; EuGH legt die berichtigte Fassung zugrunde, Rs. C-135/15,
  *Nikiforidis*, Tenor 1), einschließlich der *Nikiforidis*-Regel für vor dem 17. Dezember 2009
  geschlossene Altverträge, die durch einvernehmliche Änderung an oder nach diesem Tag so weit
  geändert wurden, dass ein neuer Vertrag vorliegt (`neuabschlussDurchAenderungAbStichtag`).
  Die historische 1-Tages-Divergenz zwischen Art. 28 der Erstfassung `32008R0593` („nach dem
  17. Dezember 2009“) und Art. 29 UAbs. 2 („ab 17. Dezember 2009“) wird als separate
  Vergleichsdefinition (`art28Erstfassung`) dokumentiert.
* Art. 1 Abs. 1 bis 4 und ErwG 46: sachlicher Anwendungsbereich (vertragliche Schuldverhältnisse
  in Zivil- und Handelssachen mit Verbindung zum Recht verschiedener Staaten; Ausschluss von
  Steuer-, Zoll- und Verwaltungssachen), sämtliche Bereichsausnahmen nach Art. 1 Abs. 2 Buchst. a
  bis j sowie Beweis und Verfahren (Art. 1 Abs. 3) und der gespaltene Mitgliedstaatsbegriff des
  Art. 1 Abs. 4 (Dänemark nimmt nicht an der Rom-I-VO teil, gilt aber für Art. 3 Abs. 4 und Art. 7
  als Mitgliedstaat).
* Art. 2: universelle Anwendung (*loi uniforme*) — das bezeichnete Recht ist auch dann anzuwenden,
  wenn es das Recht eines Drittstaats (Nichtmitgliedstaats) ist (vorbehaltlich insbesondere der
  Art. 3 Abs. 3/4, Art. 6 Abs. 2, Art. 8 Abs. 1, Art. 9 und Art. 21).
* Art. 3 Abs. 1 bis 4: freie Rechtswahl (ausdrücklich oder eindeutig konkludent, für den ganzen
  Vertrag oder einen Teil — *dépeçage*), jederzeitige nachträgliche Rechtswahländerung unter
  Wahrung der Formgültigkeit nach Art. 11 und der Rechte Dritter (Abs. 2), zwingende Schranke
  beim reinen Binnenfall (Abs. 3: Unberührtheit nationaler zwingender Bestimmungen des einzigen
  betroffenen Staates) und beim reinen Unionsfall mit Wahl eines Drittstaatsrechts (Abs. 4:
  Unberührtheit zwingenden Unionsrechts, unter Einbeziehung Dänemarks nach Art. 1 Abs. 4 Satz 2).

Nicht modelliert:
* Das Zustandekommen und die materielle Wirksamkeit der Rechtswahleinigung (Art. 3 Abs. 5 i. V. m.
  Art. 10, 11 und 13) werden nicht im Detail formalisiert, sondern über `Option Bool`
  (`einigungWirksam`) übergeben; `none` liefert ehrlich `.offen`.
* Die Konkretisierung, ob sich eine konkludente Rechtswahl „eindeutig aus den Bestimmungen des
  Vertrags oder aus den Umständen des Falles“ ergibt (Art. 3 Abs. 1 Satz 2 i. V. m. ErwG 12), ist
  eine Einzelfallwertung und wird als `Option Bool` übergeben (`none` → `.offen`).
* Die tatrichterliche Bewertung, ob die einvernehmliche Änderung eines vor dem 17. Dezember 2009
  geschlossenen Altvertrags ihrem Umfang nach einem Neuabschluss gleichkommt (EuGH Rs. C-135/15,
  *Nikiforidis*, Tenor 1), wird als `Option Bool` übergeben (`none` → `.offen`).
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
  celex := "02008R0593-20080724"
  kurz := "Rom-I-VO"
  titel := "Verordnung (EG) Nr. 593/2008 über das auf vertragliche Schuldverhältnisse anzuwendende Recht (Rom I)"
  fassung := "Konsolidierte Fassung vom 24. 7. 2008 (02008R0593-20080724, inkl. Berichtigung ABl. L 309 vom 24. 11. 2009, S. 87; historische Erstfassung 32008R0593 für Art. 28)"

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

/-! ## Wörtliche Zitate (`02008R0593-20080724`, Erstfassung `32008R0593` nur für historischen Art. 28) -/

def erwg46 : Zitat := zitat "02008R0593-20080724" "ErwG 46"
  "Gemäß den Artikeln 1 und 2 des Protokolls über die Position Dänemarks im Anhang zum Vertrag \
  über die Europäische Union und dem Vertrag zur Gründung der Europäischen Gemeinschaft beteiligt \
  sich Dänemark nicht an der Annahme dieser Verordnung, die für Dänemark nicht bindend oder \
  anwendbar ist"

def art1_1 : Zitat := zitat "02008R0593-20080724" "Art. 1 Abs. 1"
  "Diese Verordnung gilt für vertragliche Schuldverhältnisse in Zivil- und Handelssachen, die \
  eine Verbindung zum Recht verschiedener Staaten aufweisen. Sie gilt insbesondere nicht für \
  Steuer- und Zollsachen sowie verwaltungsrechtliche Angelegenheiten."

def art1_2_a : Zitat := zitat "02008R0593-20080724" "Art. 1 Abs. 2 Buchst. a"
  "der Personenstand sowie die Rechts-, Geschäfts- und Handlungsfähigkeit von natürlichen \
  Personen, unbeschadet des Artikels 13;"

def art1_2_b : Zitat := zitat "02008R0593-20080724" "Art. 1 Abs. 2 Buchst. b"
  "Schuldverhältnisse aus einem Familienverhältnis oder aus Verhältnissen, die nach dem auf \
  diese Verhältnisse anzuwendenden Recht vergleichbare Wirkungen entfalten, einschließlich der \
  Unterhaltspflichten;"

def art1_2_c : Zitat := zitat "02008R0593-20080724" "Art. 1 Abs. 2 Buchst. c"
  "Schuldverhältnisse aus ehelichen Güterständen, aus Güterständen aufgrund von Verhältnissen, \
  die nach dem auf diese Verhältnisse anzuwendenden Recht mit der Ehe vergleichbare Wirkungen \
  entfalten, und aus Testamenten und Erbrecht;"

def art1_2_d : Zitat := zitat "02008R0593-20080724" "Art. 1 Abs. 2 Buchst. d"
  "Verpflichtungen aus Wechseln, Schecks, Eigenwechseln und anderen handelbaren Wertpapieren, \
  soweit die Verpflichtungen aus diesen anderen Wertpapieren aus deren Handelbarkeit entstehen;"

def art1_2_e : Zitat := zitat "02008R0593-20080724" "Art. 1 Abs. 2 Buchst. e"
  "Schieds- und Gerichtsstandsvereinbarungen;"

def art1_2_f : Zitat := zitat "02008R0593-20080724" "Art. 1 Abs. 2 Buchst. f"
  "Fragen betreffend das Gesellschaftsrecht, das Vereinsrecht und das Recht der juristischen \
  Personen, wie die Errichtung durch Eintragung oder auf andere Weise, die Rechts- und \
  Handlungsfähigkeit, die innere Verfassung und die Auflösung von Gesellschaften, Vereinen und \
  juristischen Personen sowie die persönliche Haftung der Gesellschafter und der Organe für die \
  Verbindlichkeiten einer Gesellschaft, eines Vereins oder einer juristischen Person;"

def art1_2_g : Zitat := zitat "02008R0593-20080724" "Art. 1 Abs. 2 Buchst. g"
  "die Frage, ob ein Vertreter die Person, für deren Rechnung er zu handeln vorgibt, Dritten \
  gegenüber verpflichten kann, oder ob ein Organ einer Gesellschaft, eines Vereins oder einer \
  anderen juristischen Person diese Gesellschaft, diesen Verein oder diese juristische Person \
  gegenüber Dritten verpflichten kann;"

def art1_2_h : Zitat := zitat "02008R0593-20080724" "Art. 1 Abs. 2 Buchst. h"
  "die Gründung von „Trusts“ sowie die dadurch geschaffenen Rechtsbeziehungen zwischen den \
  Verfügenden, den Treuhändern und den Begünstigten;"

def art1_2_i : Zitat := zitat "02008R0593-20080724" "Art. 1 Abs. 2 Buchst. i"
  "Schuldverhältnisse aus Verhandlungen vor Abschluss eines Vertrags;"

def art1_2_j : Zitat := zitat "02008R0593-20080724" "Art. 1 Abs. 2 Buchst. j"
  "Versicherungsverträge aus von anderen Einrichtungen als den in Artikel 2 der Richtlinie \
  2002/83/EG des Europäischen Parlaments und des Rates vom 5. November 2002 über \
  Lebensversicherungen ( 14 ) genannten Unternehmen durchgeführten Geschäften, deren Zweck darin \
  besteht, den unselbstständig oder selbstständig tätigen Arbeitskräften eines Unternehmens oder \
  einer Unternehmensgruppe oder den Angehörigen eines Berufes oder einer Berufsgruppe im Todes- \
  oder Erlebensfall oder bei Arbeitseinstellung oder bei Minderung der Erwerbstätigkeit oder bei \
  arbeitsbedingter Krankheit oder Arbeitsunfällen Leistungen zu gewähren."

def art1_3 : Zitat := zitat "02008R0593-20080724" "Art. 1 Abs. 3"
  "Diese Verordnung gilt unbeschadet des Artikels 18 nicht für den Beweis und das Verfahren."

def art1_4 : Zitat := zitat "02008R0593-20080724" "Art. 1 Abs. 4"
  "Im Sinne dieser Verordnung bezeichnet der Begriff „Mitgliedstaat“ die Mitgliedstaaten, auf die \
  diese Verordnung anwendbar ist. In Artikel 3 Absatz 4 und Artikel 7 bezeichnet der Begriff \
  jedoch alle Mitgliedstaaten."

def art2 : Zitat := zitat "02008R0593-20080724" "Art. 2"
  "Das nach dieser Verordnung bezeichnete Recht ist auch dann anzuwenden, wenn es nicht das Recht \
  eines Mitgliedstaats ist."

def art3_1 : Zitat := zitat "02008R0593-20080724" "Art. 3 Abs. 1"
  "Der Vertrag unterliegt dem von den Parteien gewählten Recht. Die Rechtswahl muss ausdrücklich \
  erfolgen oder sich eindeutig aus den Bestimmungen des Vertrags oder aus den Umständen des \
  Falles ergeben. Die Parteien können die Rechtswahl für ihren ganzen Vertrag oder nur für einen \
  Teil desselben treffen."

def art3_2 : Zitat := zitat "02008R0593-20080724" "Art. 3 Abs. 2"
  "Die Parteien können jederzeit vereinbaren, dass der Vertrag nach einem anderen Recht zu \
  beurteilen ist als dem, das zuvor entweder aufgrund einer früheren Rechtswahl nach diesem \
  Artikel oder aufgrund anderer Vorschriften dieser Verordnung für ihn maßgebend war. Die \
  Formgültigkeit des Vertrags im Sinne des Artikels 11 und Rechte Dritter werden durch eine nach \
  Vertragsschluss erfolgende Änderung der Bestimmung des anzuwendenden Rechts nicht berührt."

def art3_3 : Zitat := zitat "02008R0593-20080724" "Art. 3 Abs. 3"
  "Sind alle anderen Elemente des Sachverhalts zum Zeitpunkt der Rechtswahl in einem anderen als \
  demjenigen Staat belegen, dessen Recht gewählt wurde, so berührt die Rechtswahl der Parteien \
  nicht die Anwendung derjenigen Bestimmungen des Rechts dieses anderen Staates, von denen nicht \
  durch Vereinbarung abgewichen werden kann."

def art3_4 : Zitat := zitat "02008R0593-20080724" "Art. 3 Abs. 4"
  "Sind alle anderen Elemente des Sachverhalts zum Zeitpunkt der Rechtswahl in einem oder \
  mehreren Mitgliedstaaten belegen, so berührt die Wahl des Rechts eines Drittstaats durch die \
  Parteien nicht die Anwendung der Bestimmungen des Gemeinschaftsrechts — gegebenenfalls in der \
  von dem Mitgliedstaat des angerufenen Gerichts umgesetzten Form —, von denen nicht durch \
  Vereinbarung abgewichen werden kann."

def art28 : Zitat := zitat "02008R0593-20080724" "Art. 28"
  "Diese Verordnung wird auf Verträge angewandt, die ab dem 17. Dezember 2009 geschlossen werden."

def art28_erstfassung : Zitat := zitat "32008R0593" "Art. 28"
  "Diese Verordnung wird auf Verträge angewandt, die nach dem 17. Dezember 2009 geschlossen werden."

def art29 : Zitat := zitat "02008R0593-20080724" "Art. 29 UAbs. 2"
  "Sie gilt ab 17. Dezember 2009, mit Ausnahme des Artikels 26, der ab dem 17. Juni 2009 gilt."

/-! ## Zeitlicher Anwendungsbereich (Art. 28 und Art. 29 UAbs. 2) -/

/-- Allgemeiner Geltungsbeginn der Rom-I-Verordnung nach Art. 29 UAbs. 2: 17. Dezember 2009. -/
def stichtagRomI : DatumZahl := 20091217

/-- Vorgezogener Geltungsbeginn des Art. 26 nach Art. 29 UAbs. 2: 17. Juni 2009. -/
def stichtagArt26 : DatumZahl := 20090617

/-- Art. 29 UAbs. 2: Gilt die Rom-I-Verordnung allgemein am `stichtag` (ab 17. Dezember 2009)? -/
def verordnungGeltendArt29 (stichtag : DatumZahl) : Bool :=
  decide (stichtag ≥ stichtagRomI)

/-- Art. 29 UAbs. 2 Halbsatz 2: Gilt Art. 26 (Mitteilung bestehender Übereinkommen) am `stichtag`
    (ab 17. Juni 2009)? -/
def art26GeltendArt29 (stichtag : DatumZahl) : Bool :=
  decide (stichtag ≥ stichtagArt26)

/-- Historische Vergleichsdefinition zu Art. 28 in der Erstfassung `32008R0593` (ABl. L 177 vom
    4. 7. 2008, S. 6: „nach dem 17. Dezember 2009“, d. h. `> 20091217`), die vor der Berichtigung
    ABl. L 309 vom 24. 11. 2009, S. 87 eine 1-Tages-Divergenz zu Art. 29 UAbs. 2 aufwies. -/
def art28Erstfassung (vertragsschluss : DatumZahl) : Bool :=
  decide (vertragsschluss > stichtagRomI)

/-- Art. 28 in der geltenden berichtigten Fassung (`02008R0593-20080724`, ABl. L 309 vom
    24. 11. 2009, S. 87; EuGH legt die berichtigte Fassung zugrunde, Rs. C-135/15, *Nikiforidis*,
    Tenor 1): Ist die Rom-I-Verordnung zeitlich anwendbar?
    * Vertragsschluss ab dem 17. Dezember 2009 (`≥ 20091217`): `.ja`.
    * Altvertrag vor dem 17. Dezember 2009 (`< 20091217`): nach EuGH *Nikiforidis* Tenor 1 nur
      erfasst (`.ja`), wenn der Vertrag durch einvernehmliche Änderung an oder nach diesem Tag so
      weit geändert wurde, dass ein neuer Vertrag vorliegt
      (`neuabschlussDurchAenderungAbStichtag = some true`); bei `some false` → `.nein`, bei
      ungeklärtem Umfang einer Änderung (`none`) → ehrlich `.offen`. -/
def zeitlichAnwendbarArt28 (vertragsschluss : DatumZahl)
    (neuabschlussDurchAenderungAbStichtag : Option Bool) : Ergebnis :=
  if vertragsschluss ≥ stichtagRomI then
    .ja
  else
    match neuabschlussDurchAenderungAbStichtag with
    | some true => .ja
    | some false => .nein
    | none => .offen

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
  /-- Datum des ursprünglichen Vertragsschlusses (Art. 28). -/
  vertragsschluss : DatumZahl
  /-- EuGH Rs. C-135/15 (*Nikiforidis*, Tenor 1): Wurde ein vor dem 17. Dezember 2009
      geschlossener Altvertrag einvernehmlich an oder nach diesem Tag so weit geändert, dass ein
      neuer Vertrag vorliegt? (Nur relevant bei `vertragsschluss < 20091217`; `none` → `.offen`.) -/
  neuabschlussDurchAenderungAbStichtag : Option Bool
  /-- Sachliche Einordnung nach Art. 1 Abs. 1 bis 3. -/
  sachbereich : SachbereichArt1
  /-- Besteht eine Verbindung zum Recht verschiedener Staaten i. S. d. Art. 1 Abs. 1 Satz 1
      (einschließlich einer Rechtswahl nach Art. 3 Abs. 3)? -/
  verbindungZuVerschiedenenStaaten : Bool
deriving DecidableEq, Repr

/-- Art. 1 Abs. 1 bis 4 und Art. 28 (geltende berichtigte Fassung `02008R0593-20080724` inkl.
    *Nikiforidis*-Regel für geänderte Altverträge): Ist die Rom-I-Verordnung vor dem angerufenen
    Gericht auf den Vertrag anwendbar? -/
def romIAnwendbar (a : AnwendungsbereichAnfrage) : Ergebnis :=
  if !istMitgliedstaatRomI a.gerichtsstaat ||
     !sachlichErfasstArt1 a.sachbereich ||
     !a.verbindungZuVerschiedenenStaaten then
    .nein
  else
    zeitlichAnwendbarArt28 a.vertragsschluss a.neuabschlussDurchAenderungAbStichtag

/-- Art. 2 (Universelle Anwendung): Darf das nach der Rom-I-VO berufene Recht grundsätzlich
    angewandt werden, unabhängig davon, ob es das Recht eines Mitgliedstaats (mit/ohne Dänemark)
    oder eines Drittstaats ist? Stets `.ja` (*loi uniforme*, vorbehaltlich insbesondere Art. 9 und
    Art. 21). -/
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

/-- Art. 3 Abs. 2 Satz 1 und 2: Ist eine nach Vertragsschluss erfolgende Änderung der Rechtswahl
    gegenüber der Formgültigkeit nach Art. 11 und Rechten Dritter durchsetzbar?
    * Gilt die Rom-I-VO nicht (`romIGilt = false`): ehrlich `.offen`.
    * Würde die Änderung die Formgültigkeit des Vertrags nach Art. 11 oder bestehende Rechte Dritter
      beeinträchtigen (`beeintraechtigtFormOderDritte = some true`): `.nein` (Formgültigkeit und
      Rechte Dritter bleiben nach Art. 3 Abs. 2 Satz 2 zwingend unberührt).
    * Werden weder Formgültigkeit noch Rechte Dritter beeinträchtigt (`some false`): `.ja`
      (die jederzeitige nachträgliche Änderung nach Art. 3 Abs. 2 Satz 1 greift uneingeschränkt).
    * Ist die Beeinträchtigung ungeklärt (`none`): ehrlich `.offen`. -/
def nachtraeglicheAenderungGegenueberFormUndDrittenWirksam (romIGilt : Bool)
    (beeintraechtigtFormOderDritte : Option Bool) : Ergebnis :=
  if !romIGilt then .offen
  else
    match beeintraechtigtFormOderDritte with
    | some true => .nein
    | some false => .ja
    | none => .offen

/-- Einordnung der Belegenheit aller anderen Sachverhaltselemente zum Zeitpunkt der Rechtswahl
    für Art. 3 Abs. 3 (trennt sauber zwischen „ein Staat“, „mehrere Staaten“ und „ungeklärt“
    ohne Doppelbelegung von `none`). -/
inductive SachverhaltsBelegenheitArt3 where
  /-- Alle anderen Sachverhaltselemente sind ausschließlich in dem einen Staat `staat` belegen. -/
  | einStaat (staat : Staat)
  /-- Die anderen Sachverhaltselemente verteilen sich auf mindestens zwei verschiedene Staaten. -/
  | mehrereStaaten
  /-- Die Belegenheit der anderen Sachverhaltselemente ist ungeklärt (führt ehrlich zu `.offen`). -/
  | ungeklaert
deriving DecidableEq, Repr

/-- Leitet die Belegenheitseinordnung für Art. 3 Abs. 3 aus der Liste aller anderen betroffenen
    Sachverhaltsstaaten ab (`[]` = ungeklärt). -/
def belegenheitAusStaaten : List Staat → SachverhaltsBelegenheitArt3
  | [] => .ungeklaert
  | s :: rest =>
    if rest.all (· == s) then .einStaat s
    else .mehrereStaaten

/-- Art. 3 Abs. 3 (reiner Binnenfall) auf Basis expliziter Belegenheitseinordnung: Bleiben
    zwingende Bestimmungen des einzigen betroffenen Staates trotz Rechtswahl unberührt?
    * `.einStaat s`: `.ja` bei `s ≠ gewaehlt`, sonst `.nein`.
    * `.mehrereStaaten`: `.nein` (kein reiner Binnenfall).
    * `.ungeklaert`: ehrlich `.offen`. -/
def binnenfallSchrankeArt3Abs3Belegenheit (gewaehlt : Staat)
    (alleAnderenElementeIn : SachverhaltsBelegenheitArt3) : Ergebnis :=
  match alleAnderenElementeIn with
  | .einStaat s => if s != gewaehlt then .ja else .nein
  | .mehrereStaaten => .nein
  | .ungeklaert => .offen

/-- Art. 3 Abs. 3 (reiner Binnenfall) über `sachverhaltsStaaten : List Staat` (einheitliche
    Signatur `List Staat → Ergebnis` konsistent zu Art. 3 Abs. 4 und Rom II):
    * `[]` (ungeklärt): ehrlich `.offen`.
    * Alle Elemente in einem einzigen Staat `s ≠ gewaehlt`: `.ja`.
    * Wahl des eigenen Rechts oder mehrere verschiedene Sachverhaltsstaaten: `.nein`. -/
def binnenfallSchrankeArt3Abs3 (gewaehlt : Staat)
    (sachverhaltsStaaten : List Staat) : Ergebnis :=
  binnenfallSchrankeArt3Abs3Belegenheit gewaehlt (belegenheitAusStaaten sachverhaltsStaaten)

/-- Art. 3 Abs. 4 i. V. m. Art. 1 Abs. 4 Satz 2 (reiner Unionsfall): Bleiben zwingende
    Bestimmungen des Unionsrechts (ggf. in der vom Mitgliedstaat des angerufenen Gerichts
    umgesetzten Form) trotz Wahl eines Drittstaatsrechts unberührt?
    * `sachverhaltsStaaten = []` (ungeklärt): ehrlich `.offen`.
    * Sonst `.ja` genau dann, wenn alle anderen Sachverhaltselemente in einem oder mehreren
      Mitgliedstaaten im erweiterten Sinne des Art. 1 Abs. 4 Satz 2 (`istMitgliedstaatAlle`,
      **einschließlich Dänemarks!**) belegen sind **und** das gewählte Recht das Recht eines
      Drittstaats (`!istMitgliedstaatAlle gewaehlt`) ist. -/
def unionsfallSchrankeArt3Abs4 (gewaehlt : Staat)
    (sachverhaltsStaaten : List Staat) : Ergebnis :=
  if sachverhaltsStaaten.isEmpty then
    .offen
  else if sachverhaltsStaaten.all istMitgliedstaatAlle && !istMitgliedstaatAlle gewaehlt then
    .ja
  else
    .nein

/-! ## Beweise, Grenzfälle und Struktursätze -/

/-- Art. 28 und Art. 29 UAbs. 2: Beidseitige Stichtagsgrenzen (`20091216`/`20091217`/`20091218`
    sowie `20090616`/`20090617` für Art. 26), *Nikiforidis*-Regel für geänderte Altverträge
    (EuGH Rs. C-135/15 Tenor 1) und Nachweis der historischen 1-Tages-Divergenz zwischen dem
    Wortlaut der Erstfassung `32008R0593` („nach dem 17. Dezember 2009“) und Art. 29 UAbs. 2 („ab
    17. Dezember 2009“), die durch die Berichtigung ABl. L 309 vom 24. 11. 2009, S. 87 behoben
    wurde. -/
theorem art28_art29_stichtagsgrenzen_und_berichtigung :
    -- Art. 29 UAbs. 2: allgemeiner Geltungsbeginn 17. 12. 2009 und Art. 26 ab 17. 6. 2009
    verordnungGeltendArt29 20091216 = false ∧
    verordnungGeltendArt29 20091217 = true ∧
    art26GeltendArt29 20090616 = false ∧
    art26GeltendArt29 20090617 = true ∧
    -- Art. 28 (geltende berichtigte Fassung 02008R0593-20080724): ab 17. 12. 2009
    zeitlichAnwendbarArt28 20091216 (some false) = .nein ∧
    zeitlichAnwendbarArt28 20091217 (some false) = .ja ∧
    -- EuGH Rs. C-135/15 (Nikiforidis, Tenor 1): Altvertrag mit Neuabschluss durch Änderung ab Stichtag
    zeitlichAnwendbarArt28 20091216 (some true) = .ja ∧
    zeitlichAnwendbarArt28 20091216 none = .offen ∧
    -- Art. 28 (historische Erstfassung 32008R0593): „nach dem 17. Dezember 2009“ → Lücke am 20091217
    art28Erstfassung 20091217 = false ∧
    art28Erstfassung 20091218 = true := by
  decide

/-- Art. 28 (historische Erstfassung `32008R0593`) vs. Art. 29 UAbs. 2 und berichtigte Fassung
    `02008R0593-20080724`: Genau am 17. Dezember 2009 (`20091217`) fielen die Erstfassung von
    Art. 28 und der Geltungsbeginn nach Art. 29 UAbs. 2 auseinander, während die berichtigte
    Fassung mit Art. 29 UAbs. 2 übereinstimmt. -/
theorem art28_erstfassung_vs_art29_eintagesluecke :
    verordnungGeltendArt29 stichtagRomI = true ∧
    art28Erstfassung stichtagRomI = false ∧
    zeitlichAnwendbarArt28 stichtagRomI (some false) = .ja := by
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

/-- Art. 1 Abs. 1 bis 4 und Art. 28: Positivbeispiel, *Nikiforidis*-Altvertragsänderung,
    Dänemark-Ausschluss, Stichtagsgrenze sowie Bereichsausnahmen (u. a. Personenstand,
    Gesellschaftsrecht, Schieds- und Gerichtsstandsvereinbarungen, Steuerrecht, fehlender
    Auslandsbezug). -/
theorem art1_anwendungsbereich_beispiele :
    let basis : AnwendungsbereichAnfrage := {
      gerichtsstaat := .mitgliedstaat .DE
      vertragsschluss := 20091217
      neuabschlussDurchAenderungAbStichtag := some false
      sachbereich := .zivilUndHandelsvertrag
      verbindungZuVerschiedenenStaaten := true
    }
    -- Positivfall ab 17. 12. 2009 vor deutschem Gericht
    romIAnwendbar basis = .ja ∧
    -- Vor Stichtag (16. 12. 2009) ohne Neuabschluss-Änderung nicht anwendbar
    romIAnwendbar { basis with vertragsschluss := 20091216 } = .nein ∧
    -- Vor Stichtag (16. 12. 2009) mit Neuabschluss durch Änderung ab Stichtag (Nikiforidis Tenor 1) → .ja
    romIAnwendbar { basis with vertragsschluss := 20091216, neuabschlussDurchAenderungAbStichtag := some true } = .ja ∧
    -- Vor Stichtag (16. 12. 2009) bei ungeklärtem Änderungsumfang → ehrlich .offen
    romIAnwendbar { basis with vertragsschluss := 20091216, neuabschlussDurchAenderungAbStichtag := none } = .offen ∧
    -- Vor dänischem Gericht oder Drittstaatsgericht nicht anwendbar (Art. 1 Abs. 4 Satz 1)
    romIAnwendbar { basis with gerichtsstaat := .mitgliedstaat .DK } = .nein ∧
    romIAnwendbar { basis with gerichtsstaat := .drittstaat "CH" } = .nein ∧
    -- Sachliche Ausschlüsse (Art. 1 Abs. 1 Satz 2, Abs. 2 Buchst. a, e, f, i, Abs. 3)
    romIAnwendbar { basis with sachbereich := .steuerZollVerwaltung } = .nein ∧
    romIAnwendbar { basis with sachbereich := .ausnahmePersonenstand } = .nein ∧
    romIAnwendbar { basis with sachbereich := .ausnahmeSchiedsGerichtsstand } = .nein ∧
    romIAnwendbar { basis with sachbereich := .ausnahmeGesellschaftsrecht } = .nein ∧
    romIAnwendbar { basis with sachbereich := .ausnahmeVorvertraglicheVerhandlungen } = .nein ∧
    romIAnwendbar { basis with sachbereich := .ausnahmeBeweisUndVerfahren } = .nein ∧
    -- Ohne Verbindung zum Recht verschiedener Staaten nicht anwendbar
    romIAnwendbar { basis with verbindungZuVerschiedenenStaaten := false } = .nein := by
  decide

/-- Art. 2 (Universelle Anwendung / *loi uniforme*): Jede wirksame ausdrückliche Rechtswahl
    zugunsten eines Drittstaats beruft das Recht dieses Drittstaats, auch wenn es nicht das Recht
    eines Mitgliedstaats ist (vorbehaltlich insbesondere der Schranken der Art. 3 Abs. 3/4,
    Art. 6 Abs. 2, Art. 8 Abs. 1 sowie der Eingriffsnormen nach Art. 9 und des Ordre-public-Vorbehalts
    nach Art. 21). -/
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
    vs. nicht eindeutig), Teilrechtswahl (*dépeçage*), nachträgliche Änderung (Durchsetzbarkeit
    bei fehlender Beeinträchtigung vs. Schutz von Formgültigkeit nach Art. 11 und Rechten Dritter). -/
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
    -- Art. 3 Abs. 2 Satz 2: Beeinträchtigung von Form/Rechten Dritter unwirksam (.nein), sonst .ja, ungeklärt .offen
    nachtraeglicheAenderungGegenueberFormUndDrittenWirksam true (some true) = .nein ∧
    nachtraeglicheAenderungGegenueberFormUndDrittenWirksam true (some false) = .ja ∧
    nachtraeglicheAenderungGegenueberFormUndDrittenWirksam true none = .offen ∧
    nachtraeglicheAenderungGegenueberFormUndDrittenWirksam false (some false) = .offen := by
  decide

/-- Art. 3 Abs. 4 i. V. m. Art. 1 Abs. 4 Satz 2 (Sonderrolle Dänemarks im Vergleich zu Rom II):
    Obwohl Dänemark nach Art. 1 Abs. 4 Satz 1 i. V. m. ErwG 46 nicht an der Rom-I-VO teilnimmt,
    zählt Dänemark nach Art. 1 Abs. 4 Satz 2 ausdrücklich für Art. 3 Abs. 4 als Mitgliedstaat.
    Bei einem deutsch-dänischen Sachverhalt (`[.mitgliedstaat .DE, .mitgliedstaat .DK]`) mit
    gewähltem Schweizer Recht (`CH`) greift daher die zwingende Unionsrechtsschranke des Art. 3
    Abs. 4 (`.ja`); umgekehrt löst die Wahl dänischen Rechts bei einem DE–FR-Sachverhalt Art. 3
    Abs. 4 nicht aus (`.nein`). -/
theorem art3_4_daenemark_unionsfall_schweizer_recht :
    istMitgliedstaatRomI (.mitgliedstaat .DK) = false ∧
    istMitgliedstaatAlle (.mitgliedstaat .DK) = true ∧
    unionsfallSchrankeArt3Abs4 (.drittstaat "CH") [.mitgliedstaat .DE, .mitgliedstaat .DK] = .ja ∧
    unionsfallSchrankeArt3Abs4 (.mitgliedstaat .DK) [.mitgliedstaat .DE, .mitgliedstaat .FR] = .nein ∧
    binnenfallSchrankeArt3Abs3 (.drittstaat "CH") [.mitgliedstaat .DE, .mitgliedstaat .DK] = .nein := by
  decide

/-- Art. 3 Abs. 3 und Abs. 4: Reiner Binnenfall, reiner Unionsfall (inkl. Sonderrolle Dänemarks
    nach Art. 1 Abs. 4 Satz 2), ehrliches `.offen` bei ungeklärter Belegenheit (`[]` bzw.
    `.ungeklaert`) und Wegfall beider Schranken bei auch nur einem objektiven Drittstaatselement. -/
theorem art3_3_4_schranken_und_drittstaatselement :
    let de := Staat.mitgliedstaat .DE
    let dk := Staat.mitgliedstaat .DK
    let fr := Staat.mitgliedstaat .FR
    let ch := Staat.drittstaat "CH"
    let us := Staat.drittstaat "US"
    -- Art. 3 Abs. 3: Reiner Binnenfall DE mit Wahl von FR- oder CH-Recht → DE zwingendes Recht bleibt
    binnenfallSchrankeArt3Abs3 fr [de] = .ja ∧
    binnenfallSchrankeArt3Abs3 ch [de] = .ja ∧
    binnenfallSchrankeArt3Abs3Belegenheit fr (.einStaat de) = .ja ∧
    -- Wahl des eigenen Rechts (DE) oder Mehrstaatensachverhalt → Art. 3 Abs. 3 greift nicht
    binnenfallSchrankeArt3Abs3 de [de] = .nein ∧
    binnenfallSchrankeArt3Abs3 fr [de, fr] = .nein ∧
    binnenfallSchrankeArt3Abs3Belegenheit fr .mehrereStaaten = .nein ∧
    -- Ungeklärte Belegenheit → ehrlich `.offen` (keine Doppelbelegung von `none`)
    binnenfallSchrankeArt3Abs3 fr [] = .offen ∧
    binnenfallSchrankeArt3Abs3Belegenheit fr .ungeklaert = .offen ∧
    unionsfallSchrankeArt3Abs4 ch [] = .offen ∧
    -- Art. 3 Abs. 4: Reiner Unionsfall (DE–FR und DE–DK!) + Wahl eines Drittstaatsrechts (CH)
    unionsfallSchrankeArt3Abs4 ch [de, fr] = .ja ∧
    unionsfallSchrankeArt3Abs4 ch [de, dk] = .ja ∧
    -- Wahl von dänischem oder französischem Recht fällt NICHT unter Art. 3 Abs. 4
    unionsfallSchrankeArt3Abs4 dk [de, fr] = .nein ∧
    unionsfallSchrankeArt3Abs4 fr [de, dk] = .nein ∧
    -- Sobald ein objektives Element in einem Drittstaat liegt (DE–US), greifen weder Abs. 3 noch Abs. 4
    binnenfallSchrankeArt3Abs3 ch [de, us] = .nein ∧
    unionsfallSchrankeArt3Abs4 ch [de, us] = .nein := by
  decide

/-- Struktursatz zu Art. 3 Abs. 3 und Abs. 4: Umfasst der Sachverhalt neben einem Mitgliedstaat
    auch nur ein objektives Drittstaatselement (`[.mitgliedstaat ms, .drittstaat drittCode]`),
    so greift für kein gewähltes Recht eine der beiden zwingenden Schranken des Art. 3 Abs. 3/4. -/
theorem art3_3_4_kein_schutz_bei_drittstaatselement (gewaehlt : Staat)
    (ms : Mitgliedstaat) (drittCode : String) :
    binnenfallSchrankeArt3Abs3 gewaehlt [.mitgliedstaat ms, .drittstaat drittCode] = .nein ∧
    unionsfallSchrankeArt3Abs4 gewaehlt [.mitgliedstaat ms, .drittstaat drittCode] = .nein := by
  simp [binnenfallSchrankeArt3Abs3, binnenfallSchrankeArt3Abs3Belegenheit, belegenheitAusStaaten,
    unionsfallSchrankeArt3Abs4, istMitgliedstaatAlle]

end EuLawLean.RomI
