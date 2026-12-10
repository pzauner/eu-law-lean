import EuLawLean.RomI.GeltungUndRechtswahl
import EuLawLean.RomI.ObjektiveAnknuepfung

/-!
# Rom-I-Verordnung: Schutzverträge, Eingriffsnormen, Renvoi-Ausschluss und Ordre public (Art. 6, 7, 8, 9, 20, 21 VO (EG) Nr. 593/2008)

Fassung: Konsolidierte Fassung vom 24. 7. 2008 (`02008R0593-20080724`, inkl. Berichtigung
ABl. L 309 vom 24. 11. 2009, S. 87) der Verordnung (EG) Nr. 593/2008 des Europäischen Parlaments
und des Rates vom 17. Juni 2008 über das auf vertragliche Schuldverhältnisse anzuwendende Recht
(Rom I).

Modelliert:
* Art. 6 Abs. 1 bis 4: Verbraucherverträge — Vorbehalt „Unbeschadet der Artikel 5 und 7“
  (Abgrenzung zu Versicherungsverträgen über `VerbraucherVertragsartArt6.versicherungArt7`
  gekoppelt an `art7Anwendbar`), Ausüben oder Ausrichten gewerblicher/beruflicher Tätigkeit im bzw.
  auf den Aufenthaltsstaat des Verbrauchers (Abs. 1), Rechtswahl mit Günstigkeitsvergleich zugunsten
  zwingender Schutzvorschriften des Verbraucherstaates (Abs. 2, über `Option Bool` ehrlich `.offen`
  / `.nein` / `.ja`), Rückverweisung auf Art. 3 und 4 bei Nichterfüllung (Abs. 3) sowie sämtliche
  Ausnahmen des Abs. 4 (Buchst. a reine Auslandsdienstleistung — inkl. *Alpenhof*-Gegenbeispiel im
  Spannungsverhältnis zu Brüssel Ia Art. 17 Abs. 1 Buchst. c, Buchst. b Beförderungsverträge mit
  ausdrücklicher Gegenausnahme für Pauschalreiseverträge, Buchst. c unbewegliche Sachen mit
  Gegenausnahme für Teilzeitnutzungsrechte, Buchst. d Finanzinstrumente/Wertpapieremission ohne
  Finanzdienstleistungen, Buchst. e multilaterale Systeme nach Art. 4 Abs. 1 Buchst. h).
* Art. 7 Abs. 1 bis 4 und ErwG 32: Versicherungsverträge — sachlicher Anwendungsbereich (Abs. 1:
  Großrisiken weltweit, Massenrisiken nur bei Belegenheit des Risikos in einem Mitgliedstaat
  einschließlich Dänemarks nach Art. 1 Abs. 4 Satz 2, Ausschluss von Rückversicherungsverträgen),
  Großrisiken mit freier Rechtswahl, Versichereranknüpfung und Ausweichklausel (Abs. 2),
  Massenrisiken mit beschränktem Rechtswahlkatalog (Abs. 3 Buchst. a bis e), mitgliedstaatlicher
  Öffnungsklausel (UAbs. 2) und Risikobelegenheitsanknüpfung (UAbs. 3), Sonderregeln für
  Pflichtversicherungen nach Abs. 4 (Buchst. a: materiell-rechtliche Erfüllung der
  Versicherungspflicht nur bei Einhaltung der besonderen Bestimmungen des pflichtauferlegenden
  Mitgliedstaats mit Vorrang bei Widerspruch zum Risikobelegenheitsrecht; Buchst. b: zwingende
  Anwendung des Rechts des pflichtauferlegenden Mitgliedstaats „abweichend von den Absätzen 2
  und 3“, also sowohl für Großrisiken als auch für Massenrisiken!) sowie das Spannungsfeld zwischen
  Art. 7 Abs. 1, Art. 6 Abs. 1/4 und ErwG 32 bei Verbraucher-Massenrisiken in Drittstaaten.
* Art. 8 Abs. 1 bis 4 und ErwG 36: Individualarbeitsverträge — Rechtswahl mit
  Günstigkeitsvergleich (Abs. 1), gewöhnlicher Arbeitsort einschließlich Differenzierung über
  `istVoruebergehend : Option Bool` zwischen vorübergehender Entsendung (keine Änderung des
  gewöhnlichen Arbeitsorts), nicht vorübergehendem Wechsel (neuer Arbeitsstaat wird maßgeblich)
  und ungeklärter Vorübergehendheit (`.offen`) (Abs. 2), subsidiäre Anknüpfung an die einstellende
  Niederlassung (Abs. 3) und Ausweichklausel bei „engerer Verbindung“ (Abs. 4, bewusst ohne den
  Zusatz „offensichtlich“ der Art. 4 Abs. 3, Art. 5 Abs. 3 und Art. 7 Abs. 2).
* Art. 9 Abs. 1 bis 3 und ErwG 37: Eingriffsnormen — Abgrenzung zu einfach zwingenden Normen
  (Abs. 1), Anwendung der Eingriffsnormen des Forumstaats (Abs. 2) und eng begrenzte
  Berücksichtigung ausländischer Eingriffsnormen allein des Erfüllungsortstaates und nur bei
  Rechtswidrigkeit der Erfüllung im richterlichen Ermessen (Abs. 3; abschließend gemäß EuGH,
  Rs. C-135/15, *Nikiforidis* — dort griechische Lohnkürzungsgesetze als Eingriffsnormen eines
  sonstigen Mitgliedstaats, nicht nur von Drittstaaten).
* Art. 20: Ausschluss der Rück- und Weiterverweisung (Sachnormverweisung), soweit die Verordnung
  nichts anderes bestimmt.
* Art. 21: Ordre-public-Vorbehalt — Versagung nur bei offensichtlicher Unvereinbarkeit mit der
  öffentlichen Ordnung des Forumstaats.

Lesarten:
* `LesartDrittstaatsMassenrisikoVerbraucher` zum Verhältnis von Art. 7 Abs. 1, Art. 6 Abs. 1/4
  und ErwG 32 bei einem Verbraucher-Versicherungsvertrag über ein in einem Drittstaat belegenes
  Massenrisiko (z. B. Gebäudeversicherung für ein Ferienhaus außerhalb der EU):
  * **Standardlesart** `art6Systematisch`: Da Art. 7 Abs. 1 Massenrisiken außerhalb der
    Mitgliedstaaten nicht erfasst, Art. 6 Abs. 1 nur „unbeschadet der Artikel 5 und 7“ gilt und
    Art. 6 Abs. 4 Versicherungsverträge nicht ausschließt, greift bei erfüllten Voraussetzungen des
    Art. 6 Abs. 1 der Verbraucherschutz des Art. 6 (mit Günstigkeitsvergleich).
  * `erwg32Ausschluss`: Strenge Orientierung am zu weit formulierten ErwG 32 („Deshalb sollte
    Artikel 6 nicht im Zusammenhang mit diesen besonderen Verträgen gelten“), wodurch Art. 6
    ausgeschlossen bleibt und ein Rückfall auf die allgemeinen Art. 3 und 4 ohne besonderen
    Versicherungsnehmer- oder Verbraucherschutz eintritt.

Nicht modelliert:
* Einzelfallkriterien des „Ausrichtens“ einer Tätigkeit auf den Verbraucherstaat (Art. 6 Abs. 1
  Buchst. b i. V. m. ErwG 24, EuGH *Pammer/Alpenhof* C-585/08 und C-144/09) sowie die materielle
  Prüfung, ob das gewählte Recht im konkreten Streitpunkt günstiger für Verbraucher oder
  Arbeitnehmer ist: diese Wertungen werden als `Bool` bzw. `Option Bool` übergeben (`none` →
  `.offen`).
* Klauselkontrolle nach der Richtlinie 93/13/EWG über missbräuchliche Klauseln in
  Verbraucherverträgen gemäß EuGH, Rs. C-191/15 (*Verein für Konsumenteninformation / Amazon EU*):
  Eine vorformulierte AGB-Rechtswahlklausel in einem Verbrauchervertrag ist missbräuchlich, wenn
  sie den Verbraucher in die Irre führt, indem sie den Eindruck erweckt, auf den Vertrag sei nur
  das gewählte Recht anwendbar, ohne auf den fortbestehenden Schutz zwingender Bestimmungen nach
  Art. 6 Abs. 2 Rom-I-VO hinzuweisen.
* Aufspaltung von Mehrstaaten-Versicherungsverträgen in Teilverträge (Art. 7 Abs. 5) und die
  Bestimmung der Risikobelegenheit nach Art. 7 Abs. 6 (Verweise auf die aufgehobenen Richtlinien
  73/239/EWG, 88/357/EWG und 2002/83/EG, umgeleitet auf Solvency II RL 2009/138/EG nach deren
  Art. 310 UAbs. 2): der Belegenheitsstaat wird als Eingabe übergeben.
* Zwingende Entsendebedingungen nach der Entsenderichtlinie 96/71/EG (ErwG 34) sowie
  materiell-rechtliche Berücksichtigung ausländischer Verbote als bloße Tatsache innerhalb der
  *lex causae* außerhalb von Art. 9 Abs. 3 (EuGH *Nikiforidis*).
* Sonderregeln für Form von Verbraucher- und Grundstücksverträgen (Art. 11 Abs. 4 und 5).
-/

namespace EuLawLean.RomI

open EuLawLean

/-! ## Wörtliche Zitate (`02008R0593-20080724`) -/

def erwg32 : Zitat := zitat "02008R0593-20080724" "ErwG 32"
  "Wegen der Besonderheit von Beförderungsverträgen und Versicherungsverträgen sollten besondere \
  Vorschriften ein angemessenes Schutzniveau für zu befördernde Personen und Versicherungsnehmer \
  gewährleisten. Deshalb sollte Artikel 6 nicht im Zusammenhang mit diesen besonderen Verträgen \
  gelten."

def erwg36 : Zitat := zitat "02008R0593-20080724" "ErwG 36"
  "Bezogen auf Individualarbeitsverträge sollte die Erbringung der Arbeitsleistung in einem \
  anderen Staat als vorübergehend gelten, wenn von dem Arbeitnehmer erwartet wird, dass er nach \
  seinem Arbeitseinsatz im Ausland seine Arbeit im Herkunftsstaat wieder aufnimmt."

def erwg37 : Zitat := zitat "02008R0593-20080724" "ErwG 37"
  "Der Begriff „Eingriffsnormen“ sollte von dem Begriff „Bestimmungen, von denen nicht durch \
  Vereinbarung abgewichen werden kann“, unterschieden und enger ausgelegt werden."

def art6_1 : Zitat := zitat "02008R0593-20080724" "Art. 6 Abs. 1"
  "Unbeschadet der Artikel 5 und 7 unterliegt ein Vertrag, den eine natürliche Person zu einem \
  Zweck, der nicht ihrer beruflichen oder gewerblichen Tätigkeit zugerechnet werden kann \
  („Verbraucher“), mit einer anderen Person geschlossen hat, die in Ausübung ihrer beruflichen \
  oder gewerblichen Tätigkeit handelt („Unternehmer“), dem Recht des Staates, in dem der \
  Verbraucher seinen gewöhnlichen Aufenthalt hat, sofern der Unternehmer"

def art6_1_a : Zitat := zitat "02008R0593-20080724" "Art. 6 Abs. 1 Buchst. a"
  "seine berufliche oder gewerbliche Tätigkeit in dem Staat ausübt, in dem der Verbraucher seinen \
  gewöhnlichen Aufenthalt hat, oder"

def art6_1_b : Zitat := zitat "02008R0593-20080724" "Art. 6 Abs. 1 Buchst. b"
  "eine solche Tätigkeit auf irgend einer Weise auf diesen Staat oder auf mehrere Staaten, \
  einschließlich dieses Staates, ausrichtet und der Vertrag in den Bereich dieser Tätigkeit fällt."

def art6_2 : Zitat := zitat "02008R0593-20080724" "Art. 6 Abs. 2"
  "Ungeachtet des Absatzes 1 können die Parteien das auf einen Vertrag, der die Anforderungen des \
  Absatzes 1 erfüllt, anzuwendende Recht nach Artikel 3 wählen. Die Rechtswahl darf jedoch nicht \
  dazu führen, dass dem Verbraucher der Schutz entzogen wird, der ihm durch diejenigen \
  Bestimmungen gewährt wird, von denen nach dem Recht, das nach Absatz 1 mangels einer Rechtswahl \
  anzuwenden wäre, nicht durch Vereinbarung abgewichen werden darf."

def art6_3 : Zitat := zitat "02008R0593-20080724" "Art. 6 Abs. 3"
  "Sind die Anforderungen des Absatzes 1 Buchstabe a oder b nicht erfüllt, so gelten für die \
  Bestimmung des auf einen Vertrag zwischen einem Verbraucher und einem Unternehmer anzuwendenden \
  Rechts die Artikel 3 und 4."

def art6_4_a : Zitat := zitat "02008R0593-20080724" "Art. 6 Abs. 4 Buchst. a"
  "Verträge über die Erbringung von Dienstleistungen, wenn die dem Verbraucher geschuldeten \
  Dienstleistungen ausschließlich in einem anderen als dem Staat erbracht werden müssen, in dem \
  der Verbraucher seinen gewöhnlichen Aufenthalt hat;"

def art6_4_b : Zitat := zitat "02008R0593-20080724" "Art. 6 Abs. 4 Buchst. b"
  "Beförderungsverträge mit Ausnahme von Pauschalreiseverträgen im Sinne der Richtlinie \
  90/314/EWG des Rates vom 13. Juni 1990 über Pauschalreisen ( 15 );"

def art6_4_c : Zitat := zitat "02008R0593-20080724" "Art. 6 Abs. 4 Buchst. c"
  "Verträge, die ein dingliches Recht an unbeweglichen Sachen oder die Miete oder Pacht \
  unbeweglicher Sachen zum Gegenstand haben, mit Ausnahme der Verträge über Teilzeitnutzungsrechte \
  an Immobilien im Sinne der Richtlinie 94/47/EG;"

def art6_4_d : Zitat := zitat "02008R0593-20080724" "Art. 6 Abs. 4 Buchst. d"
  "Rechte und Pflichten im Zusammenhang mit einem Finanzinstrument sowie Rechte und Pflichten, \
  durch die die Bedingungen für die Ausgabe oder das öffentliche Angebot und öffentliche \
  Übernahmeangebote bezüglich übertragbarer Wertpapiere und die Zeichnung oder den Rückkauf von \
  Anteilen an Organismen für gemeinsame Anlagen in Wertpapieren festgelegt werden, sofern es sich \
  dabei nicht um die Erbringung von Finanzdienstleistungen handelt;"

def art6_4_e : Zitat := zitat "02008R0593-20080724" "Art. 6 Abs. 4 Buchst. e"
  "Verträge, die innerhalb der Art von Systemen geschlossen werden, auf die Artikel 4 Absatz 1 \
  Buchstabe h Anwendung findet."

def art7_1 : Zitat := zitat "02008R0593-20080724" "Art. 7 Abs. 1"
  "Dieser Artikel gilt für Verträge nach Absatz 2, unabhängig davon, ob das gedeckte Risiko in \
  einem Mitgliedstaat belegen ist, und für alle anderen Versicherungsverträge, durch die Risiken \
  gedeckt werden, die im Gebiet der Mitgliedstaaten belegen sind. Er gilt nicht für \
  Rückversicherungsverträge."

def art7_2 : Zitat := zitat "02008R0593-20080724" "Art. 7 Abs. 2"
  "Versicherungsverträge, die Großrisiken im Sinne von Artikel 5 Buchstabe d der Ersten \
  Richtlinie 73/239/EWG des Rates vom 24. Juli 1973 zur Koordinierung der Rechts- und \
  Verwaltungsvorschriften betreffend die Aufnahme und Ausübung der Tätigkeit der \
  Direktversicherung (mit Ausnahme der Lebensversicherung) ( 16 ) decken, unterliegen dem von den \
  Parteien nach Artikel 3 der vorliegenden Verordnung gewählten Recht. Soweit die Parteien keine \
  Rechtswahl getroffen haben, unterliegt der Versicherungsvertrag dem Recht des Staats, in dem \
  der Versicherer seinen gewöhnlichen Aufenthalt hat. Ergibt sich aus der Gesamtheit der \
  Umstände, dass der Vertrag eine offensichtlich engere Verbindung zu einem anderen Staat \
  aufweist, ist das Recht dieses anderen Staates anzuwenden."

def art7_3_einleitung : Zitat := zitat "02008R0593-20080724" "Art. 7 Abs. 3"
  "Für Versicherungsverträge, die nicht unter Absatz 2 fallen, dürfen die Parteien nur die \
  folgenden Rechte im Einklang mit Artikel 3 wählen:"

def art7_3_uabs2 : Zitat := zitat "02008R0593-20080724" "Art. 7 Abs. 3 UAbs. 2"
  "Räumen in den Fällen nach den Buchstaben a, b oder e die betreffenden Mitgliedstaaten eine \
  größere Wahlfreiheit bezüglich des auf den Versicherungsvertrag anwendbaren Rechts ein, so \
  können die Parteien hiervon Gebrauch machen."

def art7_3_uabs3 : Zitat := zitat "02008R0593-20080724" "Art. 7 Abs. 3 UAbs. 3"
  "Soweit die Parteien keine Rechtswahl gemäß diesem Absatz getroffen haben unterliegt der Vertrag \
  dem Recht des Mitgliedstaats, in dem zum Zeitpunkt des Vertragsschlusses das Risiko belegen ist."

def art7_4_a : Zitat := zitat "02008R0593-20080724" "Art. 7 Abs. 4 Buchst. a"
  "Der Versicherungsvertrag genügt der Versicherungspflicht nur, wenn er den von dem die \
  Versicherungspflicht auferlegenden Mitgliedstaat vorgeschriebenen besonderen Bestimmungen für \
  diese Versicherung entspricht. Widerspricht sich das Recht des Mitgliedstaats, in dem das Risiko \
  belegen ist, und dasjenige des Mitgliedstaats, der die Versicherungspflicht vorschreibt, so hat \
  das letztere Vorrang."

def art7_4_b : Zitat := zitat "02008R0593-20080724" "Art. 7 Abs. 4 Buchst. b"
  "Ein Mitgliedstaat kann abweichend von den Absätzen 2 und 3 vorschreiben, dass auf den \
  Versicherungsvertrag das Recht des Mitgliedstaats anzuwenden ist, der die Versicherungspflicht \
  vorschreibt."

def art8_1 : Zitat := zitat "02008R0593-20080724" "Art. 8 Abs. 1"
  "Individualarbeitsverträge unterliegen dem von den Parteien nach Artikel 3 gewählten Recht. Die \
  Rechtswahl der Parteien darf jedoch nicht dazu führen, dass dem Arbeitnehmer der Schutz \
  entzogen wird, der ihm durch Bestimmungen gewährt wird, von denen nach dem Recht, das nach den \
  Absätzen 2, 3 und 4 des vorliegenden Artikels mangels einer Rechtswahl anzuwenden wäre, nicht \
  durch Vereinbarung abgewichen werden darf."

def art8_2 : Zitat := zitat "02008R0593-20080724" "Art. 8 Abs. 2"
  "Soweit das auf den Arbeitsvertrag anzuwendende Recht nicht durch Rechtswahl bestimmt ist, \
  unterliegt der Arbeitsvertrag dem Recht des Staates, in dem oder andernfalls von dem aus der \
  Arbeitnehmer in Erfüllung des Vertrags gewöhnlich seine Arbeit verrichtet. Der Staat, in dem \
  die Arbeit gewöhnlich verrichtet wird, wechselt nicht, wenn der Arbeitnehmer seine Arbeit \
  vorübergehend in einem anderen Staat verrichtet."

def art8_3 : Zitat := zitat "02008R0593-20080724" "Art. 8 Abs. 3"
  "Kann das anzuwendende Recht nicht nach Absatz 2 bestimmt werden, so unterliegt der Vertrag dem \
  Recht des Staates, in dem sich die Niederlassung befindet, die den Arbeitnehmer eingestellt hat."

def art8_4 : Zitat := zitat "02008R0593-20080724" "Art. 8 Abs. 4"
  "Ergibt sich aus der Gesamtheit der Umstände, dass der Vertrag eine engere Verbindung zu einem \
  anderen als dem in Absatz 2 oder 3 bezeichneten Staat aufweist, ist das Recht dieses anderen \
  Staates anzuwenden."

def art9_1 : Zitat := zitat "02008R0593-20080724" "Art. 9 Abs. 1"
  "Eine Eingriffsnorm ist eine zwingende Vorschrift, deren Einhaltung von einem Staat als so \
  entscheidend für die Wahrung seines öffentlichen Interesses, insbesondere seiner politischen, \
  sozialen oder wirtschaftlichen Organisation, angesehen wird, dass sie ungeachtet des nach \
  Maßgabe dieser Verordnung auf den Vertrag anzuwendenden Rechts auf alle Sachverhalte anzuwenden \
  ist, die in ihren Anwendungsbereich fallen."

def art9_2 : Zitat := zitat "02008R0593-20080724" "Art. 9 Abs. 2"
  "Diese Verordnung berührt nicht die Anwendung der Eingriffsnormen des Rechts des angerufenen \
  Gerichts."

def art9_3 : Zitat := zitat "02008R0593-20080724" "Art. 9 Abs. 3"
  "Den Eingriffsnormen des Staates, in dem die durch den Vertrag begründeten Verpflichtungen \
  erfüllt werden sollen oder erfüllt worden sind, kann Wirkung verliehen werden, soweit diese \
  Eingriffsnormen die Erfüllung des Vertrags unrechtmäßig werden lassen. Bei der Entscheidung, ob \
  diesen Eingriffsnormen Wirkung zu verleihen ist, werden Art und Zweck dieser Normen sowie die \
  Folgen berücksichtigt, die sich aus ihrer Anwendung oder Nichtanwendung ergeben würden."

def art20 : Zitat := zitat "02008R0593-20080724" "Art. 20"
  "Unter dem nach dieser Verordnung anzuwendenden Recht eines Staates sind die in diesem Staat \
  geltenden Rechtsnormen unter Ausschluss derjenigen des Internationalen Privatrechts zu \
  verstehen, soweit in dieser Verordnung nichts anderes bestimmt ist."

def art21 : Zitat := zitat "02008R0593-20080724" "Art. 21"
  "Die Anwendung einer Vorschrift des nach dieser Verordnung bezeichneten Rechts kann nur versagt \
  werden, wenn ihre Anwendung mit der öffentlichen Ordnung („ordre public“) des Staates des \
  angerufenen Gerichts offensichtlich unvereinbar ist."

/-! ## Vorab: Anwendungsbereich der Versicherungsverträge (Art. 7 Abs. 1) zur Abgrenzung in Art. 6 -/

/-- Kategorie eines Versicherungsvertrags nach Art. 7 Abs. 1 bis 3. -/
inductive VersicherungsArtArt7 where
  /-- Art. 7 Abs. 1 Satz 2: Rückversicherungsvertrag (von Art. 7 ausgeschlossen). -/
  | rueckversicherung
  /-- Art. 7 Abs. 2: Versicherungsvertrag über ein Großrisiko (gilt unabhängig davon, ob das
      Risiko in einem Mitgliedstaat oder einem Drittstaat belegen ist). -/
  | grossrisiko
  /-- Art. 7 Abs. 3: Sonstiger Versicherungsvertrag / Massenrisiko (fällt nur unter Art. 7, wenn
      das Risiko in einem Mitgliedstaat — einschließlich Dänemarks nach Art. 1 Abs. 4 Satz 2 —
      belegen ist). -/
  | massenrisiko
deriving DecidableEq, Repr

/-- Art. 7 Abs. 1 i. V. m. Art. 1 Abs. 4 Satz 2: Fällt der Versicherungsvertrag in den
    Anwendungsbereich des Art. 7?
    * Rückversicherung: stets `false`.
    * Großrisiko: stets `true` (auch bei Risikobelegenheit in einem Drittstaat).
    * Massenrisiko: `true` genau dann, wenn das Risiko in einem der 27 EU-Mitgliedstaaten
      (einschließlich Dänemarks nach Art. 1 Abs. 4 Satz 2) belegen ist. -/
def art7Anwendbar (art : VersicherungsArtArt7) (risikoStaat : Staat) : Bool :=
  match art with
  | .rueckversicherung => false
  | .grossrisiko => true
  | .massenrisiko => istMitgliedstaatAlle risikoStaat

/-! ## Verbraucherverträge (Art. 6) -/

/-- Vertragsart für die Vorrangabgrenzung des Art. 6 Abs. 1 („Unbeschadet der Artikel 5 und 7“)
    sowie die Ausnahmen und Gegenausnahmen des Art. 6 Abs. 4. -/
inductive VerbraucherVertragsartArt6 where
  /-- Standard-Verbrauchervertrag (z. B. Warenkauf, Finanzdienstleistung, gemischte
      Dienstleistung mit Teilleistung im Verbraucherstaat). -/
  | allgemein
  /-- Art. 6 Abs. 1 („Unbeschadet der Artikel 5 und 7“): Versicherungsvertrag der Kategorie `art`
      mit Risikobelegenheit in `risikoStaat`. Ist Art. 7 nach Art. 7 Abs. 1 anwendbar
      (`art7Anwendbar art risikoStaat = true`), verdrängt Art. 7 den Art. 6; bei einem von Art. 7
      nicht erfassten Risiko (insbesondere Drittstaats-Massenrisiko eines Verbrauchers) greift
      systematisch Art. 6 (zur ErwG-32-Lesartendivergenz vgl.
      `drittstaatsMassenrisikoVerbraucherUnterArt6`). -/
  | versicherungArt7 (art : VersicherungsArtArt7) (risikoStaat : Staat)
  /-- Art. 6 Abs. 4 Buchst. a: Dienstleistungsvertrag, bei dem die geschuldeten Dienstleistungen
      ausschließlich in einem anderen als dem Aufenthaltsstaat des Verbrauchers erbracht werden
      müssen (ausgenommen). -/
  | reineAuslandsdienstleistung
  /-- Art. 6 Abs. 4 Buchst. b: Isolierter Beförderungsvertrag ohne Pauschalreise (ausgenommen;
      es gilt Art. 5). -/
  | befoerderungEinzeln
  /-- Art. 6 Abs. 4 Buchst. b Gegenausnahme: Pauschalreisevertrag i. S. d. RL 90/314/EWG
      (umgeleitet auf RL (EU) 2015/2302 nach deren Art. 29) — unterliegt bei erfülltem Art. 6
      Abs. 1 dem Art. 6! -/
  | pauschalreise
  /-- Art. 6 Abs. 4 Buchst. c: Dingliches Recht oder Miete/Pacht an einer unbeweglichen Sache
      ohne Teilzeitnutzungsrecht (ausgenommen; es gilt Art. 4 Abs. 1 Buchst. c oder d). -/
  | immobilieOhneTimesharing
  /-- Art. 6 Abs. 4 Buchst. c Gegenausnahme: Vertrag über Teilzeitnutzungsrechte an Immobilien
      i. S. d. RL 94/47/EG (umgeleitet auf RL 2008/122/EG) — unterliegt bei erfülltem Art. 6
      Abs. 1 dem Art. 6! -/
  | teilzeitnutzungsrecht
  /-- Art. 6 Abs. 4 Buchst. d: Finanzinstrument-Bedingungen, Wertpapieremission, öffentliches
      Angebot oder OGAW-Zeichnung ohne Erbringung von Finanzdienstleistungen (ausgenommen). -/
  | finanzinstrumentEmissionOderAngebot
  /-- Art. 6 Abs. 4 Buchst. e: Vertrag innerhalb eines multilateralen Systems i. S. d. Art. 4
      Abs. 1 Buchst. h (ausgenommen). -/
  | multilateralesFinanzsystem
deriving DecidableEq, Repr

/-- Art. 6 Abs. 1 („Unbeschadet der Artikel 5 und 7“): Wird Art. 6 durch den Vorrang des Art. 7
    für Versicherungsverträge verdrängt? Genau dann `true`, wenn es sich um einen
    Versicherungsvertrag im Anwendungsbereich des Art. 7 Abs. 1 (`art7Anwendbar`) handelt. -/
def art6VerdraengtDurchArt7 : VerbraucherVertragsartArt6 → Bool
  | .versicherungArt7 art risikoStaat => art7Anwendbar art risikoStaat
  | _ => false

/-- Art. 6 Abs. 4: Ist die Vertragsart von Art. 6 Abs. 1 und 2 ausgenommen?
    Beachte die ausdrücklichen Gegenausnahmen für Pauschalreisen (Buchst. b) und
    Teilzeitnutzungsrechte (Buchst. c), die wieder unter Art. 6 fallen (`false`), sowie das
    Fehlen von Versicherungsverträgen im Katalog des Abs. 4 (deren Vorrang folgt allein aus
    Art. 6 Abs. 1 „Unbeschadet der Artikel 5 und 7“, siehe `art6VerdraengtDurchArt7`). -/
def art6Abs4Ausgenommen : VerbraucherVertragsartArt6 → Bool
  | .allgemein => false
  | .versicherungArt7 _ _ => false
  | .pauschalreise => false
  | .teilzeitnutzungsrecht => false
  | .reineAuslandsdienstleistung => true
  | .befoerderungEinzeln => true
  | .immobilieOhneTimesharing => true
  | .finanzinstrumentEmissionOderAngebot => true
  | .multilateralesFinanzsystem => true

/-- Eingaben für die Prüfung eines Verbrauchervertrags nach Art. 6 Abs. 1 bis 4. -/
structure VerbraucherVertragAnfrage where
  /-- Natürliche Person zu nicht beruflich-gewerblichem Zweck (Art. 6 Abs. 1). -/
  istVerbraucher : Bool
  /-- Vertragspartner handelt in Ausübung seiner beruflichen oder gewerblichen Tätigkeit. -/
  istUnternehmer : Bool
  /-- Staat des gewöhnlichen Aufenthalts des Verbrauchers. -/
  verbraucherAufenthalt : Staat
  /-- Art. 6 Abs. 1 Buchst. a: Unternehmer übt Tätigkeit im Verbraucherstaat aus. -/
  uebtTaetigkeitImVerbraucherstaatAus : Bool
  /-- Art. 6 Abs. 1 Buchst. b: Unternehmer richtet Tätigkeit auf Verbraucherstaat (oder mehrere
      Staaten inkl. Verbraucherstaat) aus. -/
  richtetTaetigkeitAufVerbraucherstaatAus : Bool
  /-- Vertrag fällt in den Bereich dieser Tätigkeit (Art. 6 Abs. 1 Schlussklausel). -/
  vertragInTaetigkeitsbereich : Bool
  /-- Vertragsart für den Vorbehalt des Art. 6 Abs. 1 („Unbeschadet der Artikel 5 und 7“) und
      den Ausnahmenkatalog nach Art. 6 Abs. 4. -/
  vertragsart : VerbraucherVertragsartArt6
  /-- Getroffene Rechtswahl nach Art. 6 Abs. 2 i. V. m. Art. 3 (falls vorhanden). -/
  gewaehltesRecht : Option Staat
  /-- Günstigkeitsvergleich nach Art. 6 Abs. 2 Satz 2: Gewährt das gewählte Recht im konkreten
      Streitpunkt mindestens denselben Schutz wie die zwingenden Vorschriften des
      Verbraucherstaates? `some false` = Schutz entzogen; `some true` = mindestens ebenso günstig;
      `none` = konkreter Vergleich offen (`.offen`). -/
  gewaehltesRechtMindestensEbensoGuenstig : Option Bool
deriving DecidableEq, Repr

/-- Art. 6 Abs. 1 und Abs. 4: Unterliegt der Verbrauchervertrag dem Schutzregime des Art. 6
    Abs. 1 und 2? -/
def art6SchutzbereichErfuellt (a : VerbraucherVertragAnfrage) : Bool :=
  a.istVerbraucher &&
  a.istUnternehmer &&
  (a.uebtTaetigkeitImVerbraucherstaatAus || a.richtetTaetigkeitAufVerbraucherstaatAus) &&
  a.vertragInTaetigkeitsbereich &&
  !art6VerdraengtDurchArt7 a.vertragsart &&
  !art6Abs4Ausgenommen a.vertragsart

/-- Art. 6 Abs. 1 und Abs. 3: Objektiv anzuwendendes Recht mangels Rechtswahl.
    Liegen die Voraussetzungen des Art. 6 Abs. 1 (ohne Verdrängung durch Art. 7 und ohne
    Ausschluss nach Abs. 4) vor, gilt das Recht des Verbraucheraufenthaltsstaates; sonst
    `.nichtAnwendbar` (Art. 6 Abs. 3 verweist auf Art. 3 und 4 bzw. Art. 5/7). -/
def verbraucherObjektivesRechtArt6 (a : VerbraucherVertragAnfrage) : Rechtsbestimmung :=
  if art6SchutzbereichErfuellt a then
    .bestimmt a.verbraucherAufenthalt
  else
    .nichtAnwendbar

/-- Art. 6 Abs. 2 Satz 2 (Günstigkeitsvergleich bei Rechtswahl): Setzen sich zwingende
    Schutzvorschriften des Verbraucherstaates gegen das gewählte Recht durch?
    * Außerhalb des Art.-6-Schutzbereichs, ohne Rechtswahl oder bei Wahl des Verbraucherstaats:
      `.nein`.
    * Bei Wahl eines abweichenden Rechts:
      * `some false` (gewähltes Recht entzieht zwingenden Verbraucherschutz) → `.ja` (zwingende
        Bestimmungen des Verbraucherstaats bleiben unberührt und verdrängen das gewählte Recht),
      * `some true` (gewähltes Recht mindestens ebenso günstig) → `.nein`,
      * `none` (konkrete Günstigkeit ungeklärt) → ehrlich `.offen`. -/
def verbraucherZwingenderSchutzVorrangArt6Abs2 (a : VerbraucherVertragAnfrage) : Ergebnis :=
  if !art6SchutzbereichErfuellt a then .nein
  else
    match a.gewaehltesRecht with
    | none => .nein
    | some g =>
      if g == a.verbraucherAufenthalt then .nein
      else
        match a.gewaehltesRechtMindestensEbensoGuenstig with
        | some false => .ja
        | some true => .nein
        | none => .offen

/-- Art. 6 Abs. 2: Darf das gewählte Recht ohne Verdrängung durch zwingendes Verbraucherrecht des
    Aufenthaltsstaats angewandt werden (vorbehaltlich sonstiger Schranken wie Art. 3 Abs. 3/4,
    Art. 9 und Art. 21)?
    * Außerhalb von Art. 6 (z. B. nach Abs. 3 oder Abs. 4 Buchst. a–e) greift Art. 6 Abs. 2
      nicht (`.ja`, sofern eine Wahl besteht).
    * Innerhalb von Art. 6 gilt bei abweichender Rechtswahl der Günstigkeitsvorbehalt: `.nein` bei
      Schutzentzug (`some false`), `.offen` bei ungeklärter Günstigkeit (`none`), `.ja` bei
      mindestens gleichem Schutzniveau (`some true`). -/
def verbraucherRechtswahlUneingeschraenktArt6Abs2 (a : VerbraucherVertragAnfrage) : Ergebnis :=
  match a.gewaehltesRecht with
  | none => .nein
  | some g =>
    if !art6SchutzbereichErfuellt a || g == a.verbraucherAufenthalt then .ja
    else
      match a.gewaehltesRechtMindestensEbensoGuenstig with
      | some true => .ja
      | some false => .nein
      | none => .offen

/-! ## Versicherungsverträge (Art. 7 Abs. 2 bis 4) -/

/-- Lesarten zum Verhältnis von Art. 7 Abs. 1, Art. 6 Abs. 1/4 und ErwG 32 bei einem
    Verbraucher-Versicherungsvertrag über ein in einem Drittstaat belegenes Massenrisiko. -/
inductive LesartDrittstaatsMassenrisikoVerbraucher where
  /-- Standardlesart (Systematik von Art. 6 Abs. 1 „Unbeschadet der Artikel 5 und 7“ und Fehlen
      von Versicherungsverträgen im Ausnahmenkatalog des Art. 6 Abs. 4): Da Art. 7 Abs. 1 für
      Drittstaats-Massenrisiken nicht gilt, greift bei erfüllten Art.-6-Abs.-1-Voraussetzungen der
      Verbraucherschutz des Art. 6. -/
  | art6Systematisch
  /-- Enge ErwG-32-Lesart („Deshalb sollte Artikel 6 nicht im Zusammenhang mit diesen besonderen
      Verträgen gelten“): Art. 6 wird pauschal ausgeschlossen, sodass ein Verbraucher-Massenrisiko
      in einem Drittstaat weder von Art. 7 noch von Art. 6 geschützt wird (Rückfall auf Art. 3/4). -/
  | erwg32Ausschluss
deriving DecidableEq, Repr

/-- Prüft für ein Verbraucher-Massenrisiko in einem Drittstaat (z. B. Gebäudeversicherung für ein
    Ferienhaus in der Schweiz), ob Verbraucherschutz nach Art. 6 greift. -/
def drittstaatsMassenrisikoVerbraucherUnterArt6 (l : LesartDrittstaatsMassenrisikoVerbraucher)
    (risikoStaat : Staat) (art6Abs1Erfuellt : Bool) : Ergebnis :=
  if istMitgliedstaatAlle risikoStaat then
    -- Risiko liegt in einem Mitgliedstaat → Art. 7 Abs. 3 ist einschlägig, nicht Art. 6
    .nein
  else if !art6Abs1Erfuellt then
    .nein
  else
    match l with
    | .art6Systematisch => .ja
    | .erwg32Ausschluss => .nein

/-- Art. 7 Abs. 4 Buchst. a (Pflichtversicherungen — materiell-rechtliche Erfüllung der
    Versicherungspflicht, unabhängig davon, ob ein Mitgliedstaat Buchst. b ausgeübt hat):
    Genügt der Versicherungsvertrag der von dem Mitgliedstaat `pflichtMS` (einschließlich
    Dänemarks nach Art. 1 Abs. 4 Satz 2) auferlegten Versicherungspflicht?
    Er genügt ihr nur, wenn er den besonderen Bestimmungen dieses Mitgliedstaats entspricht; bei
    einem Widerspruch zwischen Risikobelegenheitsrecht und Pflichtversicherungsrecht hat letzteres
    Vorrang (Art. 7 Abs. 4 Buchst. a Satz 2). -/
def pflichtversicherungGenuegtArt7Abs4a (pflichtMS : Staat)
    (entsprichtBesonderenBestimmungenPflichtMS : Option Bool) : Ergebnis :=
  if !istMitgliedstaatAlle pflichtMS then .offen
  else
    match entsprichtBesonderenBestimmungenPflichtMS with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Art. 7 Abs. 2 und Abs. 4 Buchst. b: Anzuwendendes Recht auf einen
    Großrisiko-Versicherungsvertrag.
    * Schreibt ein die Versicherungspflicht auferlegender Mitgliedstaat (einschließlich Dänemarks
      nach Art. 1 Abs. 4 Satz 2) gemäß Art. 7 Abs. 4 Buchst. b („abweichend von den Absätzen 2 und
      3“) zwingend sein eigenes Recht vor (`pflichtversicherungZwingenderMS = some pms` mit
      `istMitgliedstaatAlle pms`), geht dieses Recht auch bei Großrisiken sowohl einer freien
      Rechtswahl als auch der Versichereranknüpfung vor (`.bestimmt pms`).
    * Sonst: freie Rechtswahl nach Art. 3; mangels Wahl Recht des Versichereraufenthalts mit
      Ausweichklausel „offensichtlich engere Verbindung“.
    * Unabhängig von Buchst. b bleibt für die Erfüllung der Versicherungspflicht stets Art. 7
      Abs. 4 Buchst. a (`pflichtversicherungGenuegtArt7Abs4a`) zu beachten. -/
def grossrisikoRechtArt7Abs2 (versichererAufenthalt : Staat) (gewaehltesRecht : Option Staat)
    (offensichtlichEnger : Option Bool) (andererStaat : Option Staat)
    (pflichtversicherungZwingenderMS : Option Staat := none) : Rechtsbestimmung :=
  match pflichtversicherungZwingenderMS with
  | some pms =>
    if istMitgliedstaatAlle pms then
      .bestimmt pms
    else
      match gewaehltesRecht with
      | some g => .bestimmt g
      | none => wendeAusweichklauselAn versichererAufenthalt offensichtlichEnger andererStaat
  | none =>
    match gewaehltesRecht with
    | some g => .bestimmt g
    | none => wendeAusweichklauselAn versichererAufenthalt offensichtlichEnger andererStaat

/-- Angaben für einen unter Art. 7 Abs. 3 fallenden Massenrisiko-Versicherungsvertrag (Risiko in
    einem Mitgliedstaat belegen). -/
structure MassenrisikoAnfrageArt7 where
  /-- Mitgliedstaat, in dem zum Zeitpunkt des Vertragsschlusses das Risiko belegen ist (Buchst. a
      und UAbs. 3). -/
  risikoStaat : Staat
  /-- Staat des gewöhnlichen Aufenthalts des Versicherungsnehmers (Buchst. b). -/
  versicherungsnehmerAufenthalt : Staat
  /-- Bei Lebensversicherungen: Mitgliedstaat der Staatsangehörigkeit des Versicherungsnehmers
      (Buchst. c). -/
  lebensversicherungStaatsangehoerigkeitMS : Option Staat
  /-- Bei Verträgen mit auf Schadensfälle in einem anderen Mitgliedstaat begrenzten Risiken:
      dieser Schadensort-Mitgliedstaat (Buchst. d). -/
  schadensortBegrenztMS : Option Staat
  /-- Bei gewerblicher/industrieller/freiberuflicher Tätigkeit mit Risiken in mindestens zwei
      Mitgliedstaaten: ein weiterer betroffener Mitgliedstaat (Buchst. e). -/
  weitererBetroffenerMS : Option Staat
  /-- Art. 7 Abs. 3 UAbs. 2: Räumen die betroffenen Mitgliedstaaten (in den Fällen a, b oder e)
      eine größere Rechtswahlfreiheit ein, die das gewählte Recht abdeckt? -/
  mitgliedstaatErweitertWahlfreiheit : Bool
  /-- Art. 7 Abs. 4 Buchst. b: Schreibt ein pflichtauferlegender Mitgliedstaat (inkl. Dänemark
      nach Art. 1 Abs. 4 Satz 2) zwingend die Anwendung seines eigenen Rechts vor? -/
  pflichtversicherungZwingenderMS : Option Staat
  /-- Gewähltes Recht nach Art. 7 Abs. 3 (falls vorhanden). -/
  gewaehltesRecht : Option Staat
deriving DecidableEq, Repr

/-- Art. 7 Abs. 3 Buchst. a bis e und UAbs. 2: Ist die Wahl von `gewaehlt` für den
    Massenrisiko-Versicherungsvertrag zulässig? -/
def massenrisikoRechtswahlZulaessigArt7Abs3 (a : MassenrisikoAnfrageArt7) (gewaehlt : Staat) :
    Bool :=
  a.mitgliedstaatErweitertWahlfreiheit ||
  gewaehlt == a.risikoStaat ||
  gewaehlt == a.versicherungsnehmerAufenthalt ||
  a.lebensversicherungStaatsangehoerigkeitMS == some gewaehlt ||
  a.schadensortBegrenztMS == some gewaehlt ||
  a.weitererBetroffenerMS == some gewaehlt

/-- Art. 7 Abs. 1, 3 und 4 Buchst. b: Anzuwendendes Recht auf einen Massenrisiko-Versicherungsvertrag.
    * Liegt das Risiko außerhalb der Mitgliedstaaten: `.nichtAnwendbar` (Art. 7 Abs. 1).
    * Greift eine zwingende Pflichtversicherungs-Rechtswahlvorschrift eines Mitgliedstaats nach
      Art. 7 Abs. 4 Buchst. b (`istMitgliedstaatAlle pms`): `.bestimmt pms`.
    * Sonst bei zulässiger Rechtswahl nach Abs. 3 Buchst. a–e bzw. UAbs. 2: `.bestimmt g`.
    * Sonst (keine oder unzulässige Wahl): Recht des Mitgliedstaats der Risikobelegenheit nach
      Abs. 3 UAbs. 3.
    * Unabhängig von Buchst. b bleibt für die Erfüllung der Versicherungspflicht stets Art. 7
      Abs. 4 Buchst. a (`pflichtversicherungGenuegtArt7Abs4a`) maßgebend. -/
def massenrisikoRechtArt7Abs3 (a : MassenrisikoAnfrageArt7) : Rechtsbestimmung :=
  if !istMitgliedstaatAlle a.risikoStaat then
    .nichtAnwendbar
  else
    match a.pflichtversicherungZwingenderMS with
    | some pms =>
      if istMitgliedstaatAlle pms then
        .bestimmt pms
      else
        match a.gewaehltesRecht with
        | some g =>
          if massenrisikoRechtswahlZulaessigArt7Abs3 a g then .bestimmt g
          else .bestimmt a.risikoStaat
        | none => .bestimmt a.risikoStaat
    | none =>
      match a.gewaehltesRecht with
      | some g =>
        if massenrisikoRechtswahlZulaessigArt7Abs3 a g then .bestimmt g
        else .bestimmt a.risikoStaat
      | none => .bestimmt a.risikoStaat

/-! ## Individualarbeitsverträge (Art. 8) -/

/-- Eingaben für die Prüfung eines Individualarbeitsvertrags nach Art. 8 Abs. 1 bis 4. -/
structure ArbeitsvertragAnfrage where
  /-- Art. 8 Abs. 2 Satz 1: Bisheriger Staat, in dem oder von dem aus der Arbeitnehmer gewöhnlich
      seine Arbeit verrichtet (`none`, wenn kein gewöhnlicher Arbeitsort bestimmbar ist → Rückfall
      auf Abs. 3). -/
  gewoehnlicherArbeitsort : Option Staat
  /-- Art. 8 Abs. 2 Satz 2 i. V. m. ErwG 36: Staat einer Entsendung / Tätigkeit in einem anderen
      Staat (falls vorhanden). Ob der gewöhnliche Arbeitsort wechselt, steuert `istVoruebergehend`. -/
  voruebergehendeEntsendungIn : Option Staat
  /-- Art. 8 Abs. 2 Satz 2 i. V. m. ErwG 36 (nur relevant bei `voruebergehendeEntsendungIn = some ziel`):
      Ist die Arbeitsverrichtung im anderen Staat vorübergehend (d. h. wird die Wiederaufnahme der
      Arbeit im Herkunftsstaat erwartet)?
      * `some true`: vorübergehend → bisheriger gewöhnlicher Arbeitsort bleibt maßgeblich.
      * `some false`: nicht vorübergehend (dauerhafter Wechsel) → `ziel` wird neuer gewöhnlicher
        Arbeitsort.
      * `none`: ungeklärt → ehrlich `.offen` (sofern `ziel` vom bisherigen Anknüpfungsort abweicht). -/
  istVoruebergehend : Option Bool
  /-- Art. 8 Abs. 3: Staat der Niederlassung, die den Arbeitnehmer eingestellt hat (subsidiär). -/
  einstellendeNiederlassung : Staat
  /-- Art. 8 Abs. 4: Ergibt sich aus der Gesamtheit der Umstände eine „engere Verbindung“ (ohne
      „offensichtlich“!) zu einem anderen Staat? `none` führt ehrlich zu `.offen`. -/
  engereVerbindungAndererStaat : Option Bool
  /-- Anderer Staat mit engerer Verbindung bei `engereVerbindungAndererStaat = some true`. -/
  andererStaatEnger : Option Staat
  /-- Art. 8 Abs. 1 Satz 1: Getroffene Rechtswahl nach Art. 3 (falls vorhanden). -/
  gewaehltesRecht : Option Staat
  /-- Art. 8 Abs. 1 Satz 2 (Günstigkeitsvergleich): Gewährt das gewählte Recht im konkreten
      Streitpunkt mindestens denselben Schutz wie die zwingenden Vorschriften des nach Abs. 2 bis 4
      objektiv anwendbaren Rechts? `some false` = Schutz entzogen; `some true` = mindestens ebenso
      günstig; `none` = konkreter Vergleich offen (`.offen`). -/
  gewaehltesRechtMindestensEbensoGuenstig : Option Bool
deriving DecidableEq, Repr

/-- Art. 8 Abs. 2 und Abs. 3: Objektives Basisrecht des Individualarbeitsvertrags (ohne
    Ausweichklausel Abs. 4).
    * Bei Auslandseinsatz (`voruebergehendeEntsendungIn = some ziel`):
      * `istVoruebergehend = some true` → bisheriger gewöhnlicher Arbeitsort (bzw. subsidiär die
        einstellende Niederlassung) bleibt maßgeblich;
      * `istVoruebergehend = some false` → Wechsel zum neuen Arbeitsstaat `ziel`;
      * `istVoruebergehend = none` → ehrlich `.offen` (außer wenn `ziel` ohnehin dem bisherigen
        Anknüpfungsort entspricht).
    * Ohne Auslandseinsatz (`none`): `gewoehnlicherArbeitsort` (Abs. 2 Satz 1), subsidiär
      `einstellendeNiederlassung` (Abs. 3). -/
def arbeitsvertragBasisArt8Abs2Abs3 (a : ArbeitsvertragAnfrage) : Rechtsbestimmung :=
  let bisher := match a.gewoehnlicherArbeitsort with
    | some ort => ort
    | none => a.einstellendeNiederlassung
  match a.voruebergehendeEntsendungIn with
  | none => .bestimmt bisher
  | some ziel =>
    match a.istVoruebergehend with
    | some true => .bestimmt bisher
    | some false => .bestimmt ziel
    | none => if ziel == bisher then .bestimmt bisher else .offen

/-- Art. 8 Abs. 2, 3 und 4: Objektiv anzuwendendes Arbeitsvertragsstatut (mangels Rechtswahl).
    Bei ungeklärter Vorübergehendheit einer Entsendung (`istVoruebergehend = none`) oder
    ungeklärter Ausweichklausel nach Abs. 4 (`engereVerbindungAndererStaat = none`) liefert die
    Bestimmung ehrlich `.offen`. -/
def arbeitsvertragObjektivesRechtArt8 (a : ArbeitsvertragAnfrage) : Rechtsbestimmung :=
  match arbeitsvertragBasisArt8Abs2Abs3 a with
  | .bestimmt basis =>
    wendeAusweichklauselAn basis a.engereVerbindungAndererStaat a.andererStaatEnger
  | .offen => .offen
  | .nichtAnwendbar => .nichtAnwendbar

/-- Art. 8 Abs. 1 Satz 2 (Günstigkeitsvergleich bei Rechtswahl): Setzen sich zwingende
    Arbeitnehmerschutzvorschriften des nach Abs. 2 bis 4 objektiv anwendbaren Rechts gegen das
    gewählte Recht durch?
    * Ohne Rechtswahl: `.nein`.
    * Ist das objektive Vergleichsrecht wegen Abs. 2 Satz 2 oder Abs. 4 ungeklärt (`.offen`):
      ehrlich `.offen`.
    * Bei Wahl eines vom objektiven Recht abweichenden Rechts: `.ja` bei Schutzentzug
      (`some false`), `.nein` bei mindestens gleichem Schutzniveau (`some true`), `.offen` bei
      ungeklärter Günstigkeit (`none`). -/
def arbeitnehmerZwingenderSchutzVorrangArt8Abs1 (a : ArbeitsvertragAnfrage) : Ergebnis :=
  match a.gewaehltesRecht with
  | none => .nein
  | some g =>
    match arbeitsvertragObjektivesRechtArt8 a with
    | .offen | .nichtAnwendbar => .offen
    | .bestimmt obj =>
      if g == obj then .nein
      else
        match a.gewaehltesRechtMindestensEbensoGuenstig with
        | some false => .ja
        | some true => .nein
        | none => .offen

/-! ## Zwingende Korrektive: Eingriffsnormen (Art. 9), Renvoi-Ausschluss (Art. 20), Ordre public (Art. 21) -/

/-- Herkunft einer zu prüfenden Eingriffsnorm im Rahmen des Art. 9 Abs. 2 und 3. -/
inductive EingriffsnormHerkunft where
  /-- Art. 9 Abs. 2: Eingriffsnorm des Staates des angerufenen Gerichts (*lex fori*). -/
  | lexFori
  /-- Art. 9 Abs. 3: Ausländische Eingriffsnorm des Staates, in dem die vertraglichen
      Verpflichtungen erfüllt werden sollen oder erfüllt worden sind (*lex loci solutionis*). -/
  | erfuellungsort
  /-- Eingriffsnorm eines sonstigen ausländischen Staates — gleich ob anderer EU-Mitgliedstaat
      (wie Griechenland in EuGH, Rs. C-135/15, *Nikiforidis*) oder Drittstaat —, der weder Forum-
      noch Erfüllungsortstaat ist. Nach Art. 9 Abs. 3 kollisionsrechtlich nicht
      berücksichtigungsfähig. -/
  | sonstigerStaat
deriving DecidableEq, Repr

/-- Eingaben zur Prüfung einer Eingriffsnorm nach Art. 9 Abs. 1 bis 3. -/
structure EingriffsnormAnfrage where
  /-- Art. 9 Abs. 1 i. V. m. ErwG 37: Handelt es sich um eine echte Eingriffsnorm (entscheidend für
      die Wahrung des öffentlichen Interesses, enger als bloß zwingendes Recht)? `none` → `.offen`. -/
  istEingriffsnormAbs1 : Option Bool
  /-- Herkunft der Norm (Forumstaat, Erfüllungsortstaat oder sonstiger Staat). -/
  herkunft : EingriffsnormHerkunft
  /-- Art. 9 Abs. 3 Satz 1 (nur für `herkunft = .erfuellungsort`): Lässt die Eingriffsnorm die
      Erfüllung des Vertrags **unrechtmäßig** werden (bloße zivilrechtliche Erschwernis ohne
      Erfüllungsverbot genügt nicht)? -/
  machtErfuellungUnrechtmaessig : Option Bool
deriving DecidableEq, Repr

/-- Art. 9 Abs. 1 bis 3: Ist der Eingriffsnorm kollisionsrechtlich Wirkung zu verleihen bzw. bleibt
    ihre Anwendung unberührt?
    * Keine Eingriffsnorm i. S. d. Abs. 1 (`some false`): `.nein`.
    * Ungeklärte Qualifikation nach Abs. 1 (`none`): `.offen`.
    * Eingriffsnorm der *lex fori* (Abs. 2): stets `.ja` (Anwendung bleibt unberührt).
    * Eingriffsnorm eines sonstigen Staates (Mitgliedstaat oder Drittstaat ohne Erfüllungsort):
      `.nein` (abschließende Regelung des Art. 9 Abs. 3, EuGH *Nikiforidis*).
    * Eingriffsnorm des Erfüllungsortstaates (Abs. 3):
      * bei `machtErfuellungUnrechtmaessig = some false` → `.nein` (Tatbestandsvoraussetzung
        nicht erfüllt),
      * bei `some true` oder `none` → ehrlich `.offen`, weil Art. 9 Abs. 3 Satz 1–2 lediglich ein
        richterliches Ermessen („kann Wirkung verliehen werden“ unter Berücksichtigung von Art,
        Zweck und Folgen) einräumt. -/
def eingriffsnormWirkungArt9 (a : EingriffsnormAnfrage) : Ergebnis :=
  match a.istEingriffsnormAbs1 with
  | some false => .nein
  | none => .offen
  | some true =>
    match a.herkunft with
    | .lexFori => .ja
    | .sonstigerStaat => .nein
    | .erfuellungsort =>
      match a.machtErfuellungUnrechtmaessig with
      | some false => .nein
      | some true | none => .offen

/-- Art. 20 (Ausschluss der Rück- und Weiterverweisung / *Renvoi*): Ist eine Rück- oder
    Weiterverweisung durch das IPR des berufenen Staates zu beachten?
    Im Grundsatz stets `.nein` (Sachnormverweisung), außer soweit die Verordnung ausdrücklich etwas
    anderes bestimmt (`verordnungBestimmtAnderes = true`, z. B. Öffnungsklausel nach Art. 7 Abs. 3
    UAbs. 2). -/
def renvoiBeachtlichArt20 (verordnungBestimmtAnderes : Bool) : Ergebnis :=
  if verordnungBestimmtAnderes then .ja else .nein

/-- Art. 21 (Ordre-public-Vorbehalt): Darf die Anwendung einer Vorschrift des nach der Rom-I-VO
    bezeichneten Rechts wegen Verstoßes gegen die öffentliche Ordnung des Forumstaats versagt
    werden?
    Nur bei *offensichtlicher* Unvereinbarkeit zulässig (`some true` → `.ja`, `some false` →
    `.nein`, ungeklärte Wertung `none` → ehrlich `.offen`). -/
def ordrePublicVersagungZulaessigArt21 (offensichtlichUnvereinbar : Option Bool) : Ergebnis :=
  match offensichtlichUnvereinbar with
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## Beweise, Grenzfälle und Struktursätze -/

/-- Art. 6 Abs. 1 bis 4: Verbrauchervertrag (Ausüben/Ausrichten, Günstigkeitsvergleich über
    `Option Bool`, Ausnahmen nach Abs. 4 Buchst. a–e samt Gegenausnahmen für Pauschalreisen und
    Teilzeitnutzungsrechte). -/
theorem art6_verbrauchervertrag_beispiele :
    let de := Staat.mitgliedstaat .DE
    let ch := Staat.drittstaat "CH"
    let basis : VerbraucherVertragAnfrage := {
      istVerbraucher := true
      istUnternehmer := true
      verbraucherAufenthalt := de
      uebtTaetigkeitImVerbraucherstaatAus := false
      richtetTaetigkeitAufVerbraucherstaatAus := true
      vertragInTaetigkeitsbereich := true
      vertragsart := .allgemein
      gewaehltesRecht := some ch
      gewaehltesRechtMindestensEbensoGuenstig := some false
    }
    -- Objektives Recht nach Abs. 1: Verbraucheraufenthaltsstaat DE
    verbraucherObjektivesRechtArt6 basis = .bestimmt de ∧
    -- Abs. 2 Günstigkeitsvergleich: ungünstigere Rechtswahl (CH) wird durch zwingendes DE-Recht
    -- verdrängt; günstigere Wahl bleibt bestehen; ungeklärte Günstigkeit ist ehrlich `.offen`
    verbraucherZwingenderSchutzVorrangArt6Abs2 basis = .ja ∧
    verbraucherRechtswahlUneingeschraenktArt6Abs2 basis = .nein ∧
    verbraucherZwingenderSchutzVorrangArt6Abs2
      { basis with gewaehltesRechtMindestensEbensoGuenstig := some true } = .nein ∧
    verbraucherRechtswahlUneingeschraenktArt6Abs2
      { basis with gewaehltesRechtMindestensEbensoGuenstig := some true } = .ja ∧
    verbraucherZwingenderSchutzVorrangArt6Abs2
      { basis with gewaehltesRechtMindestensEbensoGuenstig := none } = .offen ∧
    verbraucherRechtswahlUneingeschraenktArt6Abs2
      { basis with gewaehltesRechtMindestensEbensoGuenstig := none } = .offen ∧
    -- Abs. 3: Fehlt Ausüben UND Ausrichten → Art. 6 nicht anwendbar (Rückfall auf Art. 3/4)
    verbraucherObjektivesRechtArt6
      { basis with richtetTaetigkeitAufVerbraucherstaatAus := false } = .nichtAnwendbar ∧
    -- Abs. 4 Buchst. a: Reine Auslandsdienstleistung ist ausgenommen — selbst bei Ausrichten auf DE!
    verbraucherObjektivesRechtArt6 { basis with vertragsart := .reineAuslandsdienstleistung } =
      .nichtAnwendbar ∧
    verbraucherZwingenderSchutzVorrangArt6Abs2
      { basis with vertragsart := .reineAuslandsdienstleistung } = .nein ∧
    -- Abs. 4 Buchst. b: Einzelbeförderung ausgenommen, Pauschalreise dagegen Gegenausnahme!
    verbraucherObjektivesRechtArt6 { basis with vertragsart := .befoerderungEinzeln } =
      .nichtAnwendbar ∧
    verbraucherObjektivesRechtArt6 { basis with vertragsart := .pauschalreise } = .bestimmt de ∧
    verbraucherZwingenderSchutzVorrangArt6Abs2 { basis with vertragsart := .pauschalreise } = .ja ∧
    -- Abs. 4 Buchst. c: Grundstücksmiete ausgenommen, Teilzeitnutzungsrecht Gegenausnahme!
    verbraucherObjektivesRechtArt6 { basis with vertragsart := .immobilieOhneTimesharing } =
      .nichtAnwendbar ∧
    verbraucherObjektivesRechtArt6 { basis with vertragsart := .teilzeitnutzungsrecht } =
      .bestimmt de ∧
    -- Abs. 4 Buchst. d und e: Wertpapieremission und multilaterales System ausgenommen
    verbraucherObjektivesRechtArt6
      { basis with vertragsart := .finanzinstrumentEmissionOderAngebot } = .nichtAnwendbar ∧
    verbraucherObjektivesRechtArt6
      { basis with vertragsart := .multilateralesFinanzsystem } = .nichtAnwendbar := by
  decide

/-- Art. 6 Abs. 1 („Unbeschadet der Artikel 5 und 7“) — Abgrenzung zu Versicherungsverträgen
    (Grenztheorem): Fällt der Versicherungsvertrag unter Art. 7 (Massenrisiko in DE oder DK nach
    Art. 1 Abs. 4 Satz 2, oder Großrisiko selbst in CH), verdrängt Art. 7 den Art. 6; liegt ein
    Drittstaats-Massenrisiko (CH) vor, ist Art. 7 unanwendbar, sodass Art. 6 bei erfülltem
    Abs. 1 systematisch greift. -/
theorem art6_1_abgrenzung_versicherung_art7 :
    let de := Staat.mitgliedstaat .DE
    let dk := Staat.mitgliedstaat .DK
    let ch := Staat.drittstaat "CH"
    let basis : VerbraucherVertragAnfrage := {
      istVerbraucher := true
      istUnternehmer := true
      verbraucherAufenthalt := de
      uebtTaetigkeitImVerbraucherstaatAus := false
      richtetTaetigkeitAufVerbraucherstaatAus := true
      vertragInTaetigkeitsbereich := true
      vertragsart := .versicherungArt7 .massenrisiko de
      gewaehltesRecht := some ch
      gewaehltesRechtMindestensEbensoGuenstig := some false
    }
    -- Massenrisiko in DE oder DK (Art. 1 Abs. 4 Satz 2!) → Art. 7 anwendbar → Art. 6 verdrängt
    verbraucherObjektivesRechtArt6 basis = .nichtAnwendbar ∧
    verbraucherZwingenderSchutzVorrangArt6Abs2 basis = .nein ∧
    verbraucherObjektivesRechtArt6
      { basis with vertragsart := .versicherungArt7 .massenrisiko dk } = .nichtAnwendbar ∧
    -- Großrisiko (auch in Drittstaat CH) → Art. 7 Abs. 1 anwendbar → Art. 6 verdrängt
    verbraucherObjektivesRechtArt6
      { basis with vertragsart := .versicherungArt7 .grossrisiko ch } = .nichtAnwendbar ∧
    -- Drittstaats-Massenrisiko (CH) → Art. 7 Abs. 1 unanwendbar → Art. 6 systematisch anwendbar
    verbraucherObjektivesRechtArt6
      { basis with vertragsart := .versicherungArt7 .massenrisiko ch } = .bestimmt de ∧
    verbraucherZwingenderSchutzVorrangArt6Abs2
      { basis with vertragsart := .versicherungArt7 .massenrisiko ch } = .ja := by
  decide

/-- Systemvergleich Art. 5 Abs. 2 vs. Art. 6 Abs. 4 Buchst. b (Schutzgefälle Einzelbeförderung vs.
    Pauschalreise): Bei derselben Beförderung eines deutschen Verbrauchers durch einen Schweizer
    Beförderer mit gewähltem Schweizer Recht setzt sich bei einer **Pauschalreise** der zwingende
    deutsche Verbraucherschutz nach Art. 6 Abs. 2 durch, während bei einer **Einzelbeförderung**
    Art. 6 Abs. 4 Buchst. b ausgeschlossen ist und Art. 5 Abs. 2 UAbs. 2 Buchst. b/c die Wahl des
    Schweizer Befördererrechts ohne Günstigkeitsvergleich erlaubt. -/
theorem art5_2_vs_art6_4_b_pauschalreise_schutzgefaelle :
    let de := Staat.mitgliedstaat .DE
    let ch := Staat.drittstaat "CH"
    let fr := Staat.mitgliedstaat .FR
    let pauschalreiseFall : VerbraucherVertragAnfrage :=
      ⟨true, true, de, false, true, true, .pauschalreise, some ch, some false⟩
    let einzelbefoerderungVerbraucher : VerbraucherVertragAnfrage :=
      { pauschalreiseFall with vertragsart := .befoerderungEinzeln }
    let einzelbefoerderungArt5 : PersonenbefoerderungAnfrage :=
      ⟨de, ch, ch, de, fr, false, some ch, some false, none⟩
    -- Pauschalreise: Art. 6 Abs. 2 schützt Verbraucher (zwingendes DE-Recht verdrängt CH-Wahl)
    verbraucherZwingenderSchutzVorrangArt6Abs2 pauschalreiseFall = .ja ∧
    verbraucherRechtswahlUneingeschraenktArt6Abs2 pauschalreiseFall = .nein ∧
    -- Einzelbeförderung: Art. 6 greift nicht, und Art. 5 Abs. 2 erlaubt CH-Befördererrecht direkt
    verbraucherZwingenderSchutzVorrangArt6Abs2 einzelbefoerderungVerbraucher = .nein ∧
    personenbefoerderungRechtArt5 einzelbefoerderungArt5 = .bestimmt ch := by
  decide

/-- Art. 6 Abs. 4 Buchst. a (Struktursatz): Selbst bei aktivem Ausrichten auf den Verbraucherstaat
    (und für jedes gewählte Recht) greift bei einer ausschließlich im Ausland zu erbringenden
    Dienstleistung der Günstigkeitsvorrang des Art. 6 Abs. 2 niemals. -/
theorem art6_4_a_reine_auslandsdienstleistung_kein_schutz (a : VerbraucherVertragAnfrage)
    (hAusland : a.vertragsart = .reineAuslandsdienstleistung) :
    verbraucherObjektivesRechtArt6 a = .nichtAnwendbar ∧
    verbraucherZwingenderSchutzVorrangArt6Abs2 a = .nein := by
  simp [verbraucherObjektivesRechtArt6, verbraucherZwingenderSchutzVorrangArt6Abs2,
    art6SchutzbereichErfuellt, art6Abs4Ausgenommen, hAusland]

/-- Art. 6 Abs. 4 Buchst. a vs. Brüssel Ia Art. 17 Abs. 1 Buchst. c (*Alpenhof*-Fallkonstellation,
    EuGH verb. Rs. C-585/08 und C-144/09 *Pammer/Alpenhof*): Richtet ein österreichisches Hotel
    seine Website auf deutsche Verbraucher aus, begründet dies zwar den Verbrauchergerichtsstand
    am Wohnsitz des Verbrauchers in Deutschland nach Brüssel Ia, doch schließt Art. 6 Abs. 4
    Buchst. a Rom I den kollisionsrechtlichen Verbraucherschutz aus, weil die Hoteldienstleistung
    ausschließlich in Österreich erbracht werden muss. Es greift der Rückfall auf Art. 3 (freie
    Rechtswahl ohne Günstigkeitsvergleich) und Art. 4 Abs. 1 Buchst. b (österreichisches
    Dienstleisterrecht). -/
theorem art6_4_a_alpenhof_auslandsdienstleistung_beispiel :
    let de := Staat.mitgliedstaat .DE
    let at_ := Staat.mitgliedstaat .AT
    let hotelAlpenhof : VerbraucherVertragAnfrage := {
      istVerbraucher := true
      istUnternehmer := true
      verbraucherAufenthalt := de
      uebtTaetigkeitImVerbraucherstaatAus := false
      richtetTaetigkeitAufVerbraucherstaatAus := true
      vertragInTaetigkeitsbereich := true
      vertragsart := .reineAuslandsdienstleistung
      gewaehltesRecht := some at_
      gewaehltesRechtMindestensEbensoGuenstig := some false
    }
    -- Trotz Ausrichtens auf DE: Art. 6 Abs. 1 und 2 sind nach Art. 6 Abs. 4 Buchst. a ausgeschlossen
    verbraucherObjektivesRechtArt6 hotelAlpenhof = .nichtAnwendbar ∧
    verbraucherZwingenderSchutzVorrangArt6Abs2 hotelAlpenhof = .nein ∧
    verbraucherRechtswahlUneingeschraenktArt6Abs2 hotelAlpenhof = .ja ∧
    -- Rückfall mangels Rechtswahl auf Art. 4 Abs. 1 Buchst. b: österreichisches Dienstleisterrecht
    objektiveAnknuepfungArt4 ⟨.dienstleistung at_, .nichtBestimmbar, some false, none, none⟩ =
      .bestimmt at_ := by
  decide

/-- Art. 7 Abs. 1 bis 4 und ErwG 32: Großrisiken weltweit, Massenrisiken nur in Mitgliedstaaten
    (inkl. Dänemark nach Art. 1 Abs. 4 Satz 2!), Ausschluss von Rückversicherung, beschränkter
    Rechtswahlkatalog mit Pflichtversicherungsvorrang sowie Lesartendivergenz bei
    Drittstaats-Massenrisiken eines Verbrauchers. -/
theorem art7_versicherungsvertraege_beispiele :
    let de := Staat.mitgliedstaat .DE
    let dk := Staat.mitgliedstaat .DK
    let fr := Staat.mitgliedstaat .FR
    let ch := Staat.drittstaat "CH"
    let us := Staat.drittstaat "US"
    -- Abs. 1: Großrisiko weltweit, Rückversicherung nie, Massenrisiko nur in EU-MS (inkl. DK!)
    art7Anwendbar .grossrisiko us = true ∧
    art7Anwendbar .rueckversicherung de = false ∧
    art7Anwendbar .massenrisiko de = true ∧
    art7Anwendbar .massenrisiko dk = true ∧
    art7Anwendbar .massenrisiko ch = false ∧
    -- Abs. 2: Großrisiko — freie Wahl, mangels Wahl Versicherer, Ausweichklausel offen
    grossrisikoRechtArt7Abs2 de (some us) (some false) none = .bestimmt us ∧
    grossrisikoRechtArt7Abs2 de none (some false) none = .bestimmt de ∧
    grossrisikoRechtArt7Abs2 de none none none = .offen ∧
    -- Abs. 3: Massenrisiko in DK (Art. 1 Abs. 4 Satz 2!), Versicherungsnehmer in DE
    let masse : MassenrisikoAnfrageArt7 := {
      risikoStaat := dk
      versicherungsnehmerAufenthalt := de
      lebensversicherungStaatsangehoerigkeitMS := none
      schadensortBegrenztMS := none
      weitererBetroffenerMS := none
      mitgliedstaatErweitertWahlfreiheit := false
      pflichtversicherungZwingenderMS := none
      gewaehltesRecht := none
    }
    -- Mangels Wahl → Risikobelegenheit (DK); zulässige Wahl DE → DE; unzulässige Wahl US → Rückfall DK
    massenrisikoRechtArt7Abs3 masse = .bestimmt dk ∧
    massenrisikoRechtArt7Abs3 { masse with gewaehltesRecht := some de } = .bestimmt de ∧
    massenrisikoRechtArt7Abs3 { masse with gewaehltesRecht := some us } = .bestimmt dk ∧
    -- UAbs. 2: Mitgliedstaatliche Wahlfreiheitserweiterung erlaubt US
    massenrisikoRechtArt7Abs3
      { masse with mitgliedstaatErweitertWahlfreiheit := true, gewaehltesRecht := some us } =
      .bestimmt us ∧
    -- Abs. 4 Buchst. b: Pflichtversicherungs-MS (FR) geht vor
    massenrisikoRechtArt7Abs3
      { masse with pflichtversicherungZwingenderMS := some fr, gewaehltesRecht := some de } =
      .bestimmt fr ∧
    -- Drittstaats-Massenrisiko (CH): Art. 7 nicht anwendbar; Lesartendivergenz zu Art. 6 vs. ErwG 32
    massenrisikoRechtArt7Abs3 { masse with risikoStaat := ch } = .nichtAnwendbar ∧
    drittstaatsMassenrisikoVerbraucherUnterArt6 .art6Systematisch ch true = .ja ∧
    drittstaatsMassenrisikoVerbraucherUnterArt6 .erwg32Ausschluss ch true = .nein := by
  decide

/-- Art. 7 Abs. 4 Buchst. a und b bei Großrisiken (Beispiel + Gegenbeispiel):
    Da Art. 7 Abs. 4 Buchst. b ausdrücklich „abweichend von den Absätzen 2 und 3“ gilt, verdrängt
    eine zwingende Pflichtversicherungs-Vorgabe eines Mitgliedstaats (DE oder DK nach Art. 1 Abs. 4
    Satz 2) auch bei Großrisiken die freie Rechtswahl (US) und die Versichereranknüpfung (CH).
    Ohne eine solche mitgliedstaatliche Vorgabe (oder bei bloßer Drittstaatsvorgabe) greift
    dagegen Abs. 2; Art. 7 Abs. 4 Buchst. a verlangt materiell-rechtlich die Einhaltung der
    besonderen Bestimmungen des pflichtauferlegenden Mitgliedstaats. -/
theorem art7_4_pflichtversicherung_grossrisiko_und_buchst_a :
    let de := Staat.mitgliedstaat .DE
    let dk := Staat.mitgliedstaat .DK
    let ch := Staat.drittstaat "CH"
    let us := Staat.drittstaat "US"
    -- Beispiel (Art. 7 Abs. 4 Buchst. b bei Großrisiko): zwingender Pflicht-MS DE oder DK verdrängt US-Wahl und CH-Versicherer
    grossrisikoRechtArt7Abs2 ch (some us) (some false) none (some de) = .bestimmt de ∧
    grossrisikoRechtArt7Abs2 ch none (some false) none (some dk) = .bestimmt dk ∧
    -- Gegenbeispiel: ohne Pflicht-MS (none) oder bei Drittstaat (us) setzt sich Abs. 2 durch
    grossrisikoRechtArt7Abs2 ch (some us) (some false) none none = .bestimmt us ∧
    grossrisikoRechtArt7Abs2 ch none (some false) none none = .bestimmt ch ∧
    grossrisikoRechtArt7Abs2 ch (some us) (some false) none (some ch) = .bestimmt us ∧
    -- Art. 7 Abs. 4 Buchst. a: Erfüllung der Versicherungspflicht nach besonderen Bestimmungen des Pflicht-MS
    pflichtversicherungGenuegtArt7Abs4a de (some true) = .ja ∧
    pflichtversicherungGenuegtArt7Abs4a de (some false) = .nein ∧
    pflichtversicherungGenuegtArt7Abs4a de none = .offen ∧
    pflichtversicherungGenuegtArt7Abs4a dk (some true) = .ja ∧
    pflichtversicherungGenuegtArt7Abs4a ch (some true) = .offen := by
  decide

/-- Art. 8 Abs. 1 bis 4: Individualarbeitsvertrag — Günstigkeitsvergleich (Abs. 1), gewöhnlicher
    Arbeitsort mit Differenzierung über `istVoruebergehend` zwischen vorübergehender Entsendung,
    dauerhaftem Wechsel und ungeklärter Vorübergehendheit (Abs. 2), einstellende Niederlassung
    (Abs. 3) und Ausweichklausel „engere Verbindung“ ohne „offensichtlich“ (Abs. 4). -/
theorem art8_arbeitsvertrag_beispiele :
    let de := Staat.mitgliedstaat .DE
    let fr := Staat.mitgliedstaat .FR
    let nl := Staat.mitgliedstaat .NL
    let ch := Staat.drittstaat "CH"
    let basis : ArbeitsvertragAnfrage := {
      gewoehnlicherArbeitsort := some de
      voruebergehendeEntsendungIn := some fr
      istVoruebergehend := some true
      einstellendeNiederlassung := nl
      engereVerbindungAndererStaat := some false
      andererStaatEnger := none
      gewaehltesRecht := some ch
      gewaehltesRechtMindestensEbensoGuenstig := some false
    }
    -- Abs. 2 Satz 2: Vorübergehende Entsendung nach FR (some true) wechselt gewöhnlichen Arbeitsort DE nicht
    arbeitsvertragObjektivesRechtArt8 basis = .bestimmt de ∧
    -- Abs. 2 Satz 2 Gegenprobe: Nicht vorübergehende Entsendung (some false) → Wechsel zu FR!
    arbeitsvertragObjektivesRechtArt8 { basis with istVoruebergehend := some false } = .bestimmt fr ∧
    -- Abs. 2 Satz 2 ungeklärt (none) → ehrlich `.offen` (sowohl objektiv als auch beim Günstigkeitsvergleich)
    arbeitsvertragObjektivesRechtArt8 { basis with istVoruebergehend := none } = .offen ∧
    arbeitnehmerZwingenderSchutzVorrangArt8Abs1 { basis with istVoruebergehend := none } = .offen ∧
    -- Abs. 1 Günstigkeitsvergleich gegenüber objektivem Arbeitsrecht DE
    arbeitnehmerZwingenderSchutzVorrangArt8Abs1 basis = .ja ∧
    arbeitnehmerZwingenderSchutzVorrangArt8Abs1
      { basis with gewaehltesRechtMindestensEbensoGuenstig := some true } = .nein ∧
    arbeitnehmerZwingenderSchutzVorrangArt8Abs1
      { basis with gewaehltesRechtMindestensEbensoGuenstig := none } = .offen ∧
    -- Abs. 3: Ohne gewöhnlichen Arbeitsort und ohne Wechsel greift die einstellende Niederlassung (NL)
    arbeitsvertragObjektivesRechtArt8
      { basis with gewoehnlicherArbeitsort := none, voruebergehendeEntsendungIn := none } =
      .bestimmt nl ∧
    -- Abs. 4: Engere Verbindung ungeklärt → objektiv und Günstigkeitsvergleich ehrlich `.offen`
    arbeitsvertragObjektivesRechtArt8 { basis with engereVerbindungAndererStaat := none } = .offen ∧
    arbeitnehmerZwingenderSchutzVorrangArt8Abs1
      { basis with engereVerbindungAndererStaat := none } = .offen ∧
    -- Abs. 4 bejaht zugunsten von FR → objektives Arbeitsstatut wechselt zu FR
    arbeitsvertragObjektivesRechtArt8
      { basis with engereVerbindungAndererStaat := some true, andererStaatEnger := some fr } =
      .bestimmt fr := by
  decide

/-- Struktursatz zu Art. 8 Abs. 2 Satz 2: Solange eine Entsendung in einen anderen Staat
    vorübergehend ist (`istVoruebergehend = some true`), verändert der Entsendestaat das objektiv
    nach Art. 8 Abs. 2 bis 4 anzuknüpfende Arbeitsvertragsstatut nicht (während `some false` einen
    Wechsel bewirkt und `none` ehrlich `.offen` liefert). -/
theorem art8_2_voruebergehende_entsendung_invarianz (a : ArbeitsvertragAnfrage)
    (hVoruebergehend : a.istVoruebergehend = some true)
    (entsendestaat : Option Staat) :
    arbeitsvertragObjektivesRechtArt8 { a with voruebergehendeEntsendungIn := entsendestaat } =
      arbeitsvertragObjektivesRechtArt8 { a with voruebergehendeEntsendungIn := none } := by
  cases entsendestaat <;>
    simp [arbeitsvertragObjektivesRechtArt8, arbeitsvertragBasisArt8Abs2Abs3, hVoruebergehend]

/-- Art. 9 Abs. 1 bis 3, Art. 20 und Art. 21: Eingriffsnormen (Forumstaat `.ja`, sonstiger
    Staat — Mitgliedstaat oder Drittstaat ohne Erfüllungsort — `.nein`, Erfüllungsort ohne
    Unrechtmäßigkeit `.nein`, Erfüllungsort mit Unrechtmäßigkeit wegen Ermessens ehrlich `.offen`),
    Renvoi-Ausschluss (Art. 20) und Ordre-public-Vorbehalt (Art. 21). -/
theorem art9_art20_art21_korrektive_beispiele :
    -- Art. 9 Abs. 2: Eingriffsnorm des Forumstaats bleibt stets unberührt
    eingriffsnormWirkungArt9 ⟨some true, .lexFori, none⟩ = .ja ∧
    -- Art. 9 Abs. 3: Sonstiger Staat (kein Forum- und kein Erfüllungsortstaat, z. B. GR in Nikiforidis)
    eingriffsnormWirkungArt9 ⟨some true, .sonstigerStaat, some true⟩ = .nein ∧
    -- Art. 9 Abs. 3: Erfüllungsort ohne Unrechtmäßigkeit der Erfüllung ausgeschlossen
    eingriffsnormWirkungArt9 ⟨some true, .erfuellungsort, some false⟩ = .nein ∧
    -- Art. 9 Abs. 3: Erfüllungsort mit Unrechtmäßigkeit → richterliches Ermessen („kann“) → offen
    eingriffsnormWirkungArt9 ⟨some true, .erfuellungsort, some true⟩ = .offen ∧
    -- Art. 9 Abs. 1: Keine Eingriffsnorm / ungeklärt
    eingriffsnormWirkungArt9 ⟨some false, .lexFori, none⟩ = .nein ∧
    eingriffsnormWirkungArt9 ⟨none, .lexFori, none⟩ = .offen ∧
    -- Art. 20: Grundsätzlich Ausschluss von Rück- und Weiterverweisung (Sachnormverweisung)
    renvoiBeachtlichArt20 false = .nein ∧
    renvoiBeachtlichArt20 true = .ja ∧
    -- Art. 21: Ordre-public-Versagung nur bei offensichtlicher Unvereinbarkeit
    ordrePublicVersagungZulaessigArt21 (some true) = .ja ∧
    ordrePublicVersagungZulaessigArt21 (some false) = .nein ∧
    ordrePublicVersagungZulaessigArt21 none = .offen := by
  decide

/-- Struktursatz zu Art. 9 Abs. 3 (EuGH *Nikiforidis*): Einer ausländischen Eingriffsnorm eines
    sonstigen Staates (Mitgliedstaat oder Drittstaat), der weder Forum- noch Erfüllungsortstaat
    ist, kann nach Art. 9 Abs. 3 kollisionsrechtlich niemals Wirkung verliehen werden — selbst
    wenn sie die Erfüllung für unrechtmäßig erklärt. -/
theorem art9_3_sonstiger_staat_nie_wirkung (unrechtmaessig : Option Bool) :
    eingriffsnormWirkungArt9 ⟨some true, .sonstigerStaat, unrechtmaessig⟩ = .nein := by
  rfl

/-- Struktursatz zu Art. 9 Abs. 3: Selbst eine Eingriffsnorm des Erfüllungsortstaates greift
    niemals (`.nein`), wenn sie die Erfüllung des Vertrags nicht unrechtmäßig werden lässt. -/
theorem art9_3_erfuellungsort_ohne_unrechtmaessigkeit_nie_wirkung :
    eingriffsnormWirkungArt9 ⟨some true, .erfuellungsort, some false⟩ = .nein := by
  rfl

end EuLawLean.RomI
