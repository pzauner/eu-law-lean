import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.RomI.SchutzvertraegeUndEingriff
import EuLawLean.BruesselIa.SchutzUndAusschliesslich

/-!
# Geoblocking-Verordnung: Anwendungsbereich, Begriffe, Rom-I- und Brüssel-Ia-Brücke sowie Online-Zugang (Art. 1–3, Art. 11 Abs. 1 VO (EU) 2018/302)

Fassung: Erstfassung im Amtsblatt ABl. L 60 I vom 2. 3. 2018, S. 1 (`32018R0302`, nicht geändert)
der Verordnung (EU) 2018/302 des Europäischen Parlaments und des Rates vom 28. Februar 2018 über
Maßnahmen gegen ungerechtfertigtes Geoblocking und andere Formen der Diskriminierung aufgrund der
Staatsangehörigkeit, des Wohnsitzes oder des Ortes der Niederlassung des Kunden innerhalb des
Binnenmarkts und zur Änderung der Verordnungen (EG) Nr. 2006/2004 und (EU) 2017/2394 sowie der
Richtlinie 2009/22/EG.

Modelliert:
* Art. 1 Abs. 1 bis 7 und ErwG 6 bis 13, 17:
  - Sachlicher und räumlicher Anwendungsbereich (Verbot unmittelbarer und mittelbarer
    Diskriminierung im Binnenmarkt; Ausschluss rein inländischer Sachverhalte nach Abs. 2;
    Bereichsausnahmen über Art. 2 Abs. 2 RL 2006/123/EG nach Abs. 3 einschließlich der
    Schlüsselabgrenzung zwischen vollständig ausgeschlossenen audiovisuellen Diensten und
    grundsätzlich erfassten nicht-audiovisuellen elektronischen Urheberrechtsdiensten nach ErwG 8;
    Unberührtheit von Steuer- und Urheberrecht nach Abs. 4–5; Auffangfunktion des Art. 20 Abs. 2
    RL 2006/123/EG nach Abs. 7; Bündelangebote nach ErwG 10; Einbeziehung von
    Drittlandsanbietern nach ErwG 17).
  - **Art. 1 Abs. 6 (Safe Harbor für Rom I und Brüssel Ia):** Rechtsaktübergreifende Brücke zu
    `EuLawLean.RomI` und `EuLawLean.BruesselIa` — die bloße Einhaltung der Art. 3, 4 und 5 sowie
    nachvertragliche Informationen und Hilfestellung begründen für sich genommen kein „Ausrichten“
    im Sinne von Art. 6 Abs. 1 Buchst. b Rom-I-VO oder Art. 17 Abs. 1 Buchst. c Brüssel-Ia-VO,
    während eigenständiges Ausrichten die Schutzregime beider Verordnungen unberührt lässt.
* Art. 2 Nr. 12 bis 18 und ErwG 16:
  - Kundenbegriff (B2C-Verbraucher mit EU-Staatsangehörigkeit oder EU-Wohnsitz — einschließlich
    EU-Bürgern mit Drittstaatswohnsitz und Drittstaatsangehörigen mit EU-Wohnsitz! — sowie in der
    EU niedergelassene B2B-Unternehmen, jeweils bei Erwerb innerhalb der Union und ausschließlich
    zur Endnutzung), Warenbegriff (Ausschluss von Zwangsvollstreckungsverkäufen nach Nr. 15) sowie
    Online-Benutzeroberfläche (Nr. 16) und Anbieterbegriff (Nr. 18).
* Art. 3 Abs. 1 bis 3 und ErwG 18 bis 21:
  - Verbot der Sperrung oder Beschränkung des Zugangs zu Online-Benutzeroberflächen (Abs. 1),
  - Weiterleitungsverbot bei abweichendem Zuschnitt ohne ausdrückliche Zustimmung sowie Pflicht zur
    fortdauernden leichten Zugänglichkeit der ursprünglich aufgesuchten Version (Abs. 2),
  - Rechtfertigungsausnahme bei rechtlichen Anforderungen des Unionsrechts oder unionsrechtskonformen
    mitgliedstaatlichen Rechts samt zwingender klarer Erläuterungspflicht in der Sprache der
    anfänglich aufgesuchten Benutzeroberfläche (Abs. 3 — beachte: Art. 3 hat nur drei Absätze).
* Art. 11 Abs. 1 Satz 2: Allgemeiner Geltungsbeginn ab dem 3. Dezember 2018 (`20181203`).

Lesarten:
* `LesartB2BDualPurpose` zum Erfordernis „ausschließlich zur Endnutzung“ in Art. 2 Nr. 13 i. V. m.
  ErwG 16 bei B2B-Käufen mit gemischtem Zweck (überwiegend Eigenbedarf, geringfügiger
  Weiterverkauf/Untervergabe):
  - `wortlautAusschliesslich`: strenger Wortlaut („ausschließlich zur Endnutzung“) — jede
    nicht-endnutzende Mitverwendung schließt den Kundenstatus nach Art. 2 Nr. 13 aus (`.nein`).
  - `erwg16EigenbedarfPruefung`: funktionale Prüfung anhand der größenabhängigen Eigenbedarfsgrenze
    nach ErwG 16 Satz 5 („wobei der Größe dieser Unternehmen gebührend Rechnung zu tragen ist, um
    feststellen zu können, ob der Kauf nur für die Endnutzung bestimmt ist“) — bei gemischt
    überwiegend eigenbedarfsbezogenem Erwerb ist der Schutz nicht schematisch ausgeschlossen,
    sondern bedarf einer Einzelfallprüfung (`.offen`).

Nicht modelliert:
* Einzelfallkriterien der Unionsrechtskonformität nationaler Sperr- oder Verbotsnormen (Art. 3
  Abs. 3) sowie einzelne mittelbare Diskriminierungsindizien (ErwG 6: IP-Adresse, Lieferanschrift,
  Sprache): diese Wertungen werden explizit als Parameter (`Option Bool` bzw. `Bool`) übergeben.
* Einzelne Voraussetzungen der fortwirkenden Geltung einer einmal erteilten Weiterleitungszustimmung
  im Nutzerkonto und ihres jederzeitigen Widerrufs (ErwG 20).
* Einzelfallprüfung nach Art. 20 Abs. 2 RL 2006/123/EG außerhalb der spezielleren Verbote dieser
  Verordnung (Art. 1 Abs. 7).
-/

namespace EuLawLean.Geoblocking

open EuLawLean

/-- Verordnung (EU) 2018/302 (Geoblocking-Verordnung). -/
def geoblockingVO : Rechtsakt where
  celex := "32018R0302"
  kurz := "Geoblocking-VO"
  titel := "Verordnung (EU) 2018/302 über Maßnahmen gegen ungerechtfertigtes Geoblocking und andere Formen der Diskriminierung aufgrund der Staatsangehörigkeit, des Wohnsitzes oder des Ortes der Niederlassung des Kunden innerhalb des Binnenmarkts"
  fassung := "Amtsblatt ABl. L 60 I vom 2. 3. 2018, S. 1 (32018R0302)"

/-- Kalenderstichtag als JJJJMMTT-Zahl für Stichtagsvergleiche innerhalb des Geoblocking-Pakets
    (bewusst lokal belassen, ohne `Grundlagen/` zu ändern). -/
abbrev DatumZahl := Nat

/-- Allgemeiner Geltungsbeginn der Geoblocking-VO nach Art. 11 Abs. 1 Satz 2: 3. Dezember 2018. -/
def stichtagGeltungArt11Abs1 : DatumZahl := 20181203

/-- Ein Staat im Rahmen der Geoblocking-VO: entweder einer der 27 EU-Mitgliedstaaten oder ein
    Drittstaat (z. B. `"CH"`, `"US"`, `"UK"`). -/
inductive Staat where
  | mitgliedstaat (m : Mitgliedstaat)
  | drittstaat (code : String)
deriving DecidableEq, Repr

/-- Prüft, ob es sich um einen EU-Mitgliedstaat handelt. -/
def Staat.istEU : Staat → Bool
  | .mitgliedstaat _ => true
  | .drittstaat _ => false

/-- Übersetzt einen `Geoblocking.Staat` verlustfrei in `EuLawLean.RomI.Staat`. -/
def Staat.zuRomI : Staat → EuLawLean.RomI.Staat
  | .mitgliedstaat m => .mitgliedstaat m
  | .drittstaat c => .drittstaat c

/-- Übersetzt einen `Geoblocking.Staat` verlustfrei in `EuLawLean.BruesselIa.Staat`. -/
def Staat.zuBruesselIa : Staat → EuLawLean.BruesselIa.Staat
  | .mitgliedstaat m => .mitgliedstaat m
  | .drittstaat c => .drittstaat c

/-! ## Wörtliche Zitate (`32018R0302`) -/

def erwg6 : Zitat := zitat "32018R0302" "ErwG 6"
  "Mit dieser Verordnung wird somit ebenfalls angestrebt, sowohl unmittelbare wie auch mittelbare \
  Diskriminierung zu erfassen, also auch eine ungerechtfertigte Ungleichbehandlung auf der \
  Grundlage anderer Unterscheidungskriterien, die zum selben Ergebnis führen wie die Anwendung von \
  Kriterien, die direkt auf der Staatsangehörigkeit, dem Wohnsitz — unabhängig davon, ob sich der \
  betreffende Kunde dauerhaft oder vorübergehend in einem anderen Mitgliedstaat aufhält — oder dem \
  Ort der Niederlassung der Kunden beruhen."

def erwg8 : Zitat := zitat "32018R0302" "ErwG 8"
  "Diese Verordnung sollte daher unter anderem für elektronisch erbrachte nicht audiovisuelle \
  Dienstleistungen gelten, deren Hauptmerkmal die Bereitstellung des Zugangs zu urheberrechtlich \
  geschützten Werken oder sonstigen Schutzgegenständen und deren Nutzung ist, vorbehaltlich jedoch \
  der besonderen Ausnahme und der späteren Überprüfung dieser Ausnahme nach Maßgabe dieser \
  Verordnung. Audiovisuelle Dienstleistungen, einschließlich Dienstleistungen, deren Hauptzweck die \
  Bereitstellung des Zugangs zu Übertragungen von Sportveranstaltungen ist und die auf der \
  Grundlage von ausschließlichen Gebietslizenzen erbracht werden, fallen nicht in den \
  Anwendungsbereich dieser Verordnung."

def erwg10 : Zitat := zitat "32018R0302" "ErwG 10"
  "Wenn ein Anbieter ein Dienstleistungspaket oder ein Warenpaket, das mehrere Dienstleistungen \
  verbindet, oder ein Bündel von Waren in Verbindung mit Dienstleistungen anbietet, wobei eine oder \
  mehrere dieser Dienstleistungen, wenn sie einzeln angeboten würden, in den Anwendungsbereich \
  dieser Verordnung fielen, während das für eine andere Dienstleistung oder andere Dienstleistungen \
  nicht gälte, sollte der Anbieter entweder den Verboten dieser Verordnung für das gesamte Bündel \
  Folge leisten oder zumindest die Dienstleistungen einzeln anbieten, die in den Anwendungsbereich \
  dieser Verordnung fielen, wenn sie den Kunden von demselben Händler einzeln angeboten würden."

def erwg13 : Zitat := zitat "32018R0302" "ErwG 13"
  "Insbesondere sollte die bloße Tatsache, dass ein Anbieter die vorliegende Verordnung einhält, \
  nicht automatisch so ausgelegt werden, dass er Tätigkeiten auf den Mitgliedstaat des Verbrauchers \
  im Sinne von Artikel 6 Absatz 1 Buchstabe b der Verordnung (EG) Nr. 593/2008 und von Artikel 17 \
  Absatz 1 Buchstabe c der Verordnung (EU) Nr. 1215/2012 ausrichtet."

def erwg16 : Zitat := zitat "32018R0302" "ErwG 16"
  "Dieser Schutz sollte jedoch nicht für Kunden gelten, die Waren oder Dienstleistungen erwerben, \
  um sie anschließend weiterzuverkaufen, umzuwandeln, zu verarbeiten, zu vermieten oder an \
  Subunternehmer weiterzugeben, da sich das auf weit verbreitete Vertriebssysteme zwischen \
  Unternehmen im Business-to-Business-Bereich auswirken würde, die oft bilateral ausgehandelt \
  werden und direkt mit den Geschäftsstrategien sowohl auf der nachgelagerten als auch auf der \
  vorgelagerten Handelsstufe verknüpft sind."

def erwg16_eigenbedarf : Zitat := zitat "32018R0302" "ErwG 16"
  "Diese Verordnung sollte daher Praktiken von Anbietern unbeschadet lassen, die nicht \
  diskriminierend sind und durch die Geschäfte oder wiederholte Geschäfte eingeschränkt werden, um \
  zu verhindern, dass Unternehmen Mengen aufkaufen, die ihren Eigenbedarf übersteigen, wobei der \
  Größe dieser Unternehmen gebührend Rechnung zu tragen ist, um feststellen zu können, ob der Kauf \
  nur für die Endnutzung bestimmt ist."

def erwg17 : Zitat := zitat "32018R0302" "ErwG 17"
  "Die Art und Weise, wie sich Diskriminierungen bei Geschäften im Zusammenhang mit dem Verkauf von \
  Waren oder der Bereitstellung von Dienstleistungen innerhalb der Union auf die Verbraucher und \
  den Binnenmarkt auswirken, sind die gleichen, unabhängig davon, ob der Anbieter seinen Sitz in \
  einem Mitgliedstaat oder in einem Drittland hat. Aus diesem Grund und um sicherzustellen, dass \
  für konkurrierende Anbieter in dieser Hinsicht die gleichen Anforderungen gelten, sollte die \
  vorliegende Verordnung für alle Anbieter in der Union, einschließlich Online-Marktplätzen, \
  gleichermaßen gelten."

def erwg18 : Zitat := zitat "32018R0302" "ErwG 18"
  "Allerdings sollte das Verbot der Diskriminierung beim Zugang zu Online-Benutzeroberflächen nicht \
  so aufgefasst werden, als ergäbe sich daraus für die Anbieter eine Verpflichtung zur Tätigung \
  eines Geschäfts mit den Kunden."

def art1_1 : Zitat := zitat "32018R0302" "Art. 1 Abs. 1"
  "Zweck dieser Verordnung ist es, einen Beitrag zum reibungslosen Funktionieren des Binnenmarkts \
  zu leisten, indem ungerechtfertigtes Geoblocking und andere Formen der Diskriminierung, die \
  direkt oder indirekt auf der Staatsangehörigkeit, dem Wohnsitz oder dem Ort der Niederlassung der \
  Kunden beruhen, verhindert werden, unter anderem indem bestimmte Fälle präzisiert werden, in \
  denen eine unterschiedliche Behandlung nicht gemäß Artikel 20 Absatz 2 der Richtlinie 2006/123/EG \
  gerechtfertigt werden kann."

def art1_2 : Zitat := zitat "32018R0302" "Art. 1 Abs. 2"
  "Diese Verordnung gilt nicht für rein inländische Sachverhalte, bei denen sich alle wesentlichen \
  Bestandteile der Transaktion auf einen einzigen Mitgliedstaat beschränken."

def art1_3 : Zitat := zitat "32018R0302" "Art. 1 Abs. 3"
  "Diese Verordnung gilt nicht für die in Artikel 2 Absatz 2 der Richtlinie 2006/123/EG genannten \
  Tätigkeiten."

def art1_4 : Zitat := zitat "32018R0302" "Art. 1 Abs. 4"
  "Diese Verordnung gilt unbeschadet der Vorschriften im Bereich Steuern."

def art1_5 : Zitat := zitat "32018R0302" "Art. 1 Abs. 5"
  "Diese Verordnung lässt die auf dem Gebiet des Urheberrechts und der verwandten Schutzrechte \
  geltenden Vorschriften unberührt, insbesondere die Vorschriften der Richtlinie 2001/29/EG des \
  Europäischen Parlaments und des Rates (22)."

def art1_6 : Zitat := zitat "32018R0302" "Art. 1 Abs. 6"
  "Diese Verordnung gilt unbeschadet des Unionsrechts über die justizielle Zusammenarbeit in \
  Zivilsachen. Die Einhaltung dieser Verordnung ist nicht dahingehend auszulegen, dass der Anbieter \
  Tätigkeiten im Sinne des Artikels 6 Absatz 1 Buchstabe b der Verordnung (EG) Nr. 593/2008 und des \
  Artikels 17 Absatz 1 Buchstabe c der Verordnung (EU) Nr. 1215/2012 auf den Mitgliedstaat \
  ausrichtet, in dem der Verbraucher seinen gewöhnlichen Aufenthalt oder Wohnsitz hat."

def art1_6_details : Zitat := zitat "32018R0302" "Art. 1 Abs. 6"
  "Außerdem darf nicht ausschließlich anhand dieser Tatsachen die Schlussfolgerung gezogen werden, \
  dass der Anbieter seine Tätigkeiten auf den Mitgliedstaat des gewöhnlichen Aufenthalts oder \
  Wohnsitzes des Verbrauchers ausrichtet, wenn der Anbieter dem Verbraucher nach Vertragsabschluss \
  unter Einhaltung dieser Verordnung Informationen und Hilfestellung zur Verfügung stellt."

def art1_7 : Zitat := zitat "32018R0302" "Art. 1 Abs. 7"
  "Artikel 20 Absatz 2 der Richtlinie 2006/123/EG findet insoweit Anwendung, wie diese Verordnung \
  keine spezielleren Bestimmungen festlegt."

def art2_12 : Zitat := zitat "32018R0302" "Art. 2 Nr. 12"
  "„Verbraucher“ jede natürliche Person, die zu Zwecken handelt, die außerhalb ihrer gewerblichen, \
  geschäftlichen, handwerklichen oder beruflichen Tätigkeit liegen;"

def art2_13 : Zitat := zitat "32018R0302" "Art. 2 Nr. 13"
  "„Kunde“ einen Verbraucher, der die Staatsangehörigkeit eines Mitgliedstaats besitzt oder seinen \
  Wohnsitz in einem Mitgliedstaat hat, oder ein Unternehmen, das in einem Mitgliedstaat \
  niedergelassen ist, und der bzw. das innerhalb der Union und ausschließlich zur Endnutzung \
  Dienstleistungen in Anspruch nimmt oder Waren erwirbt oder dies anstrebt;"

def art2_14 : Zitat := zitat "32018R0302" "Art. 2 Nr. 14"
  "„allgemeine Geschäftsbedingungen für den Zugang“ alle Vertragsbedingungen und sonstigen \
  Informationen, einschließlich der Nettoverkaufspreise, die für den Zugang von Kunden zu Waren \
  oder Dienstleistungen gelten, die von einem Anbieter zum Kauf angeboten werden, die von oder im \
  Namen des Anbieters für die breite Öffentlichkeit festgelegt, angewendet und zugänglich gemacht \
  werden und die Anwendung finden, sofern im Einzelnen keine Vereinbarung zwischen dem Anbieter \
  und dem Kunden ausgehandelt wurde;"

def art2_15 : Zitat := zitat "32018R0302" "Art. 2 Nr. 15"
  "„Waren“ bewegliche körperliche Gegenstände mit Ausnahme von Gegenständen, die aufgrund von \
  Zwangsvollstreckungsmaßnahmen oder anderen gerichtlichen Maßnahmen verkauft werden;"

def art2_16 : Zitat := zitat "32018R0302" "Art. 2 Nr. 16"
  "„Online-Benutzeroberfläche“ eine Software, einschließlich Internetseiten oder Teile davon und \
  Anwendungen, einschließlich mobiler Anwendungen, die von einem Anbieter oder in dessen Namen \
  betrieben werden und dazu dienen, den Kunden Zugang zu den Waren oder Dienstleistungen des \
  Anbieters zu gewähren mit dem Ziel, ein Geschäft über diese Waren oder Dienstleistungen zu \
  tätigen;"

def art2_18 : Zitat := zitat "32018R0302" "Art. 2 Nr. 18"
  "„Anbieter“ jede natürliche oder juristische Person, unabhängig davon, ob die Letztgenannte \
  öffentlicher oder privater Natur ist, die für die Zwecke der gewerblichen, geschäftlichen, \
  handwerklichen oder beruflichen Tätigkeit des Anbieters selbst oder durch eine andere im Namen \
  oder im Auftrag des Anbieters handelnde Person tätig wird."

def art3_1 : Zitat := zitat "32018R0302" "Art. 3 Abs. 1"
  "Einem Anbieter ist es untersagt, den Zugang von Kunden zu der Online-Benutzeroberfläche des \
  Anbieters aus Gründen der Staatsangehörigkeit, des Wohnsitzes oder des Ortes der Niederlassung \
  des Kunden durch technische Mittel oder auf anderem Wege zu sperren oder zu beschränken."

def art3_2 : Zitat := zitat "32018R0302" "Art. 3 Abs. 2"
  "Einem Anbieter ist es untersagt, Kunden aus Gründen der Staatsangehörigkeit, des Wohnsitzes oder \
  des Ortes der Niederlassung des Kunden zu einer Version der Online-Benutzeroberfläche des \
  Anbieters weiterzuleiten, die sich von der Online-Benutzeroberfläche, auf die der Kunde \
  ursprünglich zugreifen wollte, bei Layout, Sprache oder anderen Merkmalen, durch die die \
  Benutzeroberfläche speziell auf Kunden mit einer bestimmten Staatsangehörigkeit oder einem \
  bestimmten Wohnsitz oder Ort der Niederlassung zugeschnitten ist, unterscheidet, es sei denn, der \
  Kunde hat einer solchen Weiterleitung ausdrücklich zugestimmt. Im Falle einer Weiterleitung mit \
  ausdrücklicher Zustimmung des Kunden muss die Version der Online-Benutzeroberfläche des \
  Anbieters, auf die der Kunde zuerst zugreifen wollte, für diesen Kunden weiterhin leicht \
  zugänglich bleiben."

def art3_3 : Zitat := zitat "32018R0302" "Art. 3 Abs. 3"
  "Die Verbote gemäß den Absätzen 1 und 2 gelten nicht, wenn die Sperrung, die Zugangsbeschränkung \
  oder die Weiterleitung erforderlich ist, um die Erfüllung rechtlicher Anforderungen im \
  Unionsrecht oder im mit dem Unionsrecht übereinstimmenden Recht eines Mitgliedstaats, dem die \
  Tätigkeit des Anbieters unterliegt, zu gewährleisten. In diesen Fällen muss der Anbieter den \
  Kunden klar und deutlich erläutern, aus welchen Gründen die Sperrung, Zugangsbeschränkung oder \
  Weiterleitung erforderlich ist, um diese Erfüllung sicherzustellen. Die Erläuterung ist in der \
  Sprache der Online-Benutzeroberfläche zu geben, auf die der Kunde anfänglich zugreifen wollte."

def art11_1 : Zitat := zitat "32018R0302" "Art. 11 Abs. 1"
  "Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft. Sie gilt ab dem 3. Dezember 2018."

/-! ## Sachlicher Anwendungsbereich und Bereichsausnahmen (Art. 1 Abs. 2–5, Art. 2 Nr. 15) -/

/-- Tätigkeitskategorie zur Prüfung der Bereichsausnahmen nach Art. 1 Abs. 3 i. V. m. Art. 2 Abs. 2
    RL 2006/123/EG sowie Art. 1 Abs. 4 und Art. 2 Nr. 15. -/
inductive Taetigkeitsart where
  /-- Regulärer Warenverkauf oder Dienstleistung innerhalb des Anwendungsbereichs der Verordnung. -/
  | allgemeineWareOderDienstleistung
  /-- Nicht-audiovisuelle elektronisch erbrachte Dienstleistung mit Hauptmerkmal Bereitstellung des
      Zugangs zu/Nutzung von urheberrechtlich geschützten Werken (z. B. E-Books, Musik-Streaming,
      Online-Spiele): nach ErwG 8 vom Anwendungsbereich der VO erfasst (Art. 3 und Art. 5 gelten!),
      aber besonders ausgenommen von Art. 4 Abs. 1 Buchst. b! -/
  | nichtAudiovisuellerElektronischerDienstUrheberrecht
  /-- Art. 1 Abs. 3 i. V. m. Art. 2 Abs. 2 Buchst. a RL 2006/123/EG: nicht-wirtschaftliche
      Dienstleistungen von allgemeinem Interesse. -/
  | nichtWirtschaftlicheAllgemeininteresse
  /-- Art. 1 Abs. 3 i. V. m. Art. 2 Abs. 2 Buchst. b RL 2006/123/EG: Finanzdienstleistungen
      einschließlich Bank-, Kredit-, Versicherungs- und Zahlungsdiensten (unbeschadet Art. 5 für
      Zahlungsvorgänge bei erfassten Geschäften, ErwG 8). -/
  | finanzdienstleistung
  /-- Art. 1 Abs. 3 i. V. m. Art. 2 Abs. 2 Buchst. c RL 2006/123/EG: Dienstleistungen und Netze der
      elektronischen Kommunikation. -/
  | elektronischeKommunikation
  /-- Art. 1 Abs. 3 i. V. m. Art. 2 Abs. 2 Buchst. d RL 2006/123/EG: Verkehrsdienstleistungen
      einschließlich Hafendiensten (ErwG 9: sektorale Diskriminierungsverbote in VO 1008/2008,
      1177/2010, 181/2011). -/
  | verkehrsdienstleistung
  /-- Art. 1 Abs. 3 i. V. m. Art. 2 Abs. 2 Buchst. e RL 2006/123/EG: Leiharbeitsagenturen. -/
  | leiharbeitsagentur
  /-- Art. 1 Abs. 3 i. V. m. Art. 2 Abs. 2 Buchst. f RL 2006/123/EG: Gesundheitsdienstleistungen. -/
  | gesundheitsdienstleistung
  /-- Art. 1 Abs. 3 i. V. m. Art. 2 Abs. 2 Buchst. g RL 2006/123/EG: audiovisuelle Dienste (inkl.
      Sportübertragungen auf Basis ausschließlicher Gebietslizenzen, ErwG 8) und Hörfunk —
      vollständig aus der Verordnung ausgenommen (anders als nicht-audiovisuelle
      Urheberrechtsdienste!). -/
  | audiovisuellerDienst
  /-- Art. 1 Abs. 3 i. V. m. Art. 2 Abs. 2 Buchst. h RL 2006/123/EG: Glücksspiele mit geldwertem
      Einsatz. -/
  | gluecksspiel
  /-- Art. 1 Abs. 3 i. V. m. Art. 2 Abs. 2 Buchst. i RL 2006/123/EG: Tätigkeiten in Verbindung mit
      der Ausübung öffentlicher Gewalt (Art. 51 AEUV). -/
  | oeffentlicheGewalt
  /-- Art. 1 Abs. 3 i. V. m. Art. 2 Abs. 2 Buchst. j RL 2006/123/EG: soziale Dienstleistungen
      (Sozialwohnungen, Kinderbetreuung, Familien- und Bedürftigenhilfe durch Staat/Beauftragte). -/
  | sozialdienstleistung
  /-- Art. 1 Abs. 3 i. V. m. Art. 2 Abs. 2 Buchst. k RL 2006/123/EG: private Sicherheitsdienste. -/
  | privaterSicherheitsdienst
  /-- Art. 1 Abs. 3 i. V. m. Art. 2 Abs. 2 Buchst. l RL 2006/123/EG: Tätigkeiten von Notaren und
      Gerichtsvollziehern. -/
  | notarOderGerichtsvollzieher
  /-- Art. 2 Nr. 15: Verkauf von Gegenständen aufgrund von Zwangsvollstreckungsmaßnahmen oder
      anderen gerichtlichen Maßnahmen (keine „Waren“ i. S. d. Verordnung). -/
  | zwangsvollstreckungsware
deriving DecidableEq, Repr

/-- Art. 1 Abs. 3 i. V. m. Art. 2 Abs. 2 RL 2006/123/EG sowie Art. 2 Nr. 15: Ist die Tätigkeit
    sachlich vom Anwendungsbereich der Geoblocking-VO ausgeschlossen? -/
def taetigkeitAusgeschlossen : Taetigkeitsart → Bool
  | .allgemeineWareOderDienstleistung => false
  | .nichtAudiovisuellerElektronischerDienstUrheberrecht => false
  | _ => true

/-! ## Persönlicher Anwendungsbereich: Kundenbegriff und B2B-Endnutzung (Art. 2 Nr. 12–13, ErwG 16) -/

/-- Kundenkategorie nach Art. 2 Nr. 12 und Nr. 13. -/
inductive KundenKategorie where
  /-- Verbraucher (Art. 2 Nr. 12): natürliche Person außerhalb gewerblicher/beruflicher Tätigkeit,
      mit Staatsangehörigkeit und Wohnsitz. -/
  | verbraucher (staatsangehoerigkeit : Staat) (wohnsitz : Staat)
  /-- Unternehmen (B2B-Kunde nach Art. 2 Nr. 13): maßgeblich ist die Niederlassung in einem
      Mitgliedstaat. -/
  | unternehmen (niederlassung : Staat)
deriving DecidableEq, Repr

/-- Verwendungszweck des Erwerbs zur Prüfung des Merkmals „ausschließlich zur Endnutzung“
    (Art. 2 Nr. 13 i. V. m. ErwG 16). -/
inductive VerwendungszweckKunde where
  /-- Ausschließliche Endnutzung (kein Weiterverkauf, keine Umwandlung/Verarbeitung/Vermietung/
      Subunternehmerweitergabe). -/
  | ausschliesslichEndnutzung
  /-- Gemischter B2B-Erwerb (Dual-Purpose) mit überwiegendem Eigenbedarf und geringfügiger
      Weiterverwendung/Untervergabe (Auslegungszone zwischen strengem Wortlaut Art. 2 Nr. 13 und
      Eigenbedarfsprüfung nach ErwG 16 Satz 5). -/
  | gemischtUeberwiegendEndnutzung
  /-- Gemischter B2B-Erwerb mit gleichwertigem oder überwiegendem Weitervertriebs- oder
      Verarbeitungszweck. -/
  | gemischtUeberwiegendWeitervertrieb
  /-- Weiterverkauf, Umwandlung, Verarbeitung, Vermietung oder Weitergabe an Subunternehmer
      (ausdrücklich ausgeschlossen nach ErwG 16). -/
  | weiterverkaufOderVerarbeitung
  /-- Verwendungszweck ist tatsächlich ungeklärt (`→ .offen`). -/
  | ungeklaert
deriving DecidableEq, Repr

/-- Explizite Lesarten zum Erfordernis „ausschließlich zur Endnutzung“ in Art. 2 Nr. 13 bei
    gemischtem B2B-Erwerb (Dual-Purpose). -/
inductive LesartB2BDualPurpose where
  /-- Strenge Wortlautlesart (Art. 2 Nr. 13 „ausschließlich zur Endnutzung“): jede nicht auf
      Endnutzung gerichtete Mitverwendung schließt die Kundeneigenschaft aus. -/
  | wortlautAusschliesslich
  /-- Funktionale Eigenbedarfslesart nach ErwG 16 Satz 5 (größenabhängige Bewertung des
      Eigenbedarfs): bei überwiegendem Eigenbedarf mit geringfügiger Nebenverwendung ist die
      Abgrenzung eine Einzelfallwertung (`.offen`) statt eines pauschalen Ausschlusses. -/
  | erwg16EigenbedarfPruefung
deriving DecidableEq, Repr

/-- Art. 2 Nr. 12: Handelt es sich um einen Verbraucher (relevant u. a. für Art. 1 Abs. 6,
    Art. 8 Unterstützungsstellen und Art. 10 CPC-Durchsetzung)? -/
def istVerbraucherArt2Nr12 : KundenKategorie → Bool
  | .verbraucher _ _ => true
  | .unternehmen _ => false

/-- Art. 2 Nr. 13: Erfüllt die Person die territorialen Anknüpfungsvoraussetzungen für einen
    geschützten Kunden?
    * Verbraucher: EU-Staatsangehörigkeit **oder** EU-Wohnsitz (also auch ein EU-Bürger mit
      Drittstaatswohnsitz sowie ein Drittstaatsangehöriger mit EU-Wohnsitz!).
    * Unternehmen: Niederlassung in einem EU-Mitgliedstaat (Drittstaatsunternehmen sind nicht
      geschützt). -/
def kundeTerritorialBerechtigt : KundenKategorie → Bool
  | .verbraucher staatsang wohnsitz => staatsang.istEU || wohnsitz.istEU
  | .unternehmen niederlassung => niederlassung.istEU

/-- Art. 2 Nr. 13 i. V. m. ErwG 16: Ist der Nachfrager ein geschützter „Kunde“? -/
def istKundeArt2Nr13 (l : LesartB2BDualPurpose) (kat : KundenKategorie)
    (erwerbInnerhalbDerUnion : Bool) (zweck : VerwendungszweckKunde) : Ergebnis :=
  if !kundeTerritorialBerechtigt kat || !erwerbInnerhalbDerUnion then
    .nein
  else
    match kat, zweck with
    | _, .ausschliesslichEndnutzung => .ja
    | _, .weiterverkaufOderVerarbeitung => .nein
    | _, .gemischtUeberwiegendWeitervertrieb => .nein
    | _, .ungeklaert => .offen
    | .verbraucher _ _, .gemischtUeberwiegendEndnutzung =>
      -- Bei natürlichen Personen mit nicht-endnutzender Mitverwendung greift dieselbe
      -- Endnutzungsgrenze des Art. 2 Nr. 13.
      match l with
      | .wortlautAusschliesslich => .nein
      | .erwg16EigenbedarfPruefung => .offen
    | .unternehmen _, .gemischtUeberwiegendEndnutzung =>
      match l with
      | .wortlautAusschliesslich => .nein
      | .erwg16EigenbedarfPruefung => .offen

/-- Vollständige Eingaben zur Prüfung des sachlichen, räumlichen, persönlichen und zeitlichen
    Anwendungsbereichs der Geoblocking-VO (Art. 1, Art. 2 Nr. 13, Art. 11 Abs. 1, ErwG 17). -/
structure GeltungsAnfrage where
  /-- Tätigkeitsart zur Prüfung der Bereichsausnahmen (Art. 1 Abs. 3, Art. 2 Nr. 15). -/
  taetigkeit : Taetigkeitsart
  /-- Kundenkategorie (Verbraucher oder Unternehmen) samt territorialer Anknüpfung. -/
  kundenKategorie : KundenKategorie
  /-- Erwirbt der Kunde Waren oder nimmt Dienstleistungen innerhalb der Union in Anspruch (oder
      strebt dies an)? (Art. 2 Nr. 13). -/
  erwerbInnerhalbDerUnion : Bool
  /-- Verwendungszweck (Endnutzung vs. Weitervertrieb/Dual-Purpose). -/
  verwendungszweck : VerwendungszweckKunde
  /-- Sitz des Anbieters (nach ErwG 17 gilt die Verordnung auch für Anbieter mit Sitz in einem
      Drittland, sofern sie im Binnenmarkt tätig werden). -/
  anbieterSitz : Staat
  /-- Art. 1 Abs. 2: Beschränken sich alle wesentlichen Bestandteile der Transaktion auf einen
      einzigen Mitgliedstaat (rein inländischer Sachverhalt)? -/
  reinInlaendischerSachverhalt : Bool
  /-- Prüfdatum als JJJJMMTT-Zahl (Art. 11 Abs. 1 Satz 2: Geltung ab `20181203`). -/
  stichtag : DatumZahl
deriving DecidableEq, Repr

/-- Prüft, ob die Geoblocking-VO auf den Sachverhalt anwendbar ist (Art. 1 Abs. 2–3, Art. 2
    Nr. 13 & 15, Art. 11 Abs. 1 Satz 2, ErwG 17).
    Beachte: `g.anbieterSitz` schließt Drittlandsanbieter ausdrücklich nicht aus (ErwG 17). -/
def verordnungAnwendbar (l : LesartB2BDualPurpose) (g : GeltungsAnfrage) : Ergebnis :=
  if g.stichtag < stichtagGeltungArt11Abs1 then
    .nein
  else if g.reinInlaendischerSachverhalt then
    .nein
  else if taetigkeitAusgeschlossen g.taetigkeit then
    .nein
  else
    istKundeArt2Nr13 l g.kundenKategorie g.erwerbInnerhalbDerUnion g.verwendungszweck

/-- ErwG 10 (Bündelangebote aus erfassten und ausgeschlossenen Leistungen): Erfüllt ein Anbieter,
    der ein gemischtes Bündel (mindestens eine erfasste und mindestens eine nach Art. 1 Abs. 3
    ausgeschlossene Leistung) anbietet, die Vorgabe des ErwG 10?
    Erforderlich ist alternativ:
    * Anwendung der Verbote auf das gesamte Bündel ODER
    * separates diskriminierungsfreies Einzelangebot der erfassten Leistung(en). -/
def buendelKonformErwg10 (verboteFuerGesamtesBuendelEingehalten : Bool)
    (erfassteLeistungEinzelnDiskriminierungsfreiAngeboten : Bool) : Bool :=
  verboteFuerGesamtesBuendelEingehalten || erfassteLeistungEinzelnDiskriminierungsfreiAngeboten

/-! ## Zugang zu Online-Benutzeroberflächen (Art. 3 Abs. 1 bis 3) -/

/-- Art der Zugangsmaßnahme an einer Online-Benutzeroberfläche (Art. 3 Abs. 1 und 2). -/
inductive ZugangsMassnahmeArt3 where
  /-- Freier, unbeschränkter Zugang ohne Weiterleitung. -/
  | keinHindernis
  /-- Art. 3 Abs. 1: Sperrung oder Beschränkung des Zugangs (technisch oder auf anderem Wege). -/
  | sperrungOderBeschraenkung
  /-- Art. 3 Abs. 2: Weiterleitung zu einer anderen Version der Online-Benutzeroberfläche. -/
  | weiterleitung
deriving DecidableEq, Repr

/-- Vollständige Eingaben zur Prüfung einer Zugangsmaßnahme nach Art. 3 Abs. 1 bis 3. -/
structure OnlineZugangAnfrage where
  /-- Geltungsbereich der Verordnung. -/
  geltung : GeltungsAnfrage
  /-- Ergriffene Maßnahme (keine, Sperrung/Beschränkung oder Weiterleitung). -/
  massnahme : ZugangsMassnahmeArt3
  /-- Beruht die Maßnahme direkt oder indirekt (z. B. IP-Adresse, ErwG 6) auf Staatsangehörigkeit,
      Wohnsitz oder Ort der Niederlassung des Kunden? -/
  grundIstKundenherkunft : Bool
  /-- Nur relevant bei `.weiterleitung` (Art. 3 Abs. 2 UAbs. 1): Unterscheidet sich die Zielversion
      bei Layout, Sprache oder anderen kundenspezifischen Zuschnittsmerkmalen? -/
  abweichendeVersionLayoutSpracheOderZuschnitt : Bool
  /-- Nur relevant bei `.weiterleitung` (Art. 3 Abs. 2 UAbs. 1): Hat der Kunde der Weiterleitung
      ausdrücklich zugestimmt? -/
  ausdruecklicheZustimmungKunde : Bool
  /-- Nur relevant bei `.weiterleitung` mit Zustimmung (Art. 3 Abs. 2 UAbs. 2): Bleibt die Version,
      auf die der Kunde zuerst zugreifen wollte, weiterhin leicht zugänglich? -/
  urspruenglicheVersionWeiterhinLeichtZugaenglich : Bool
  /-- Art. 3 Abs. 3 UAbs. 1 Satz 1: Ist die Maßnahme erforderlich, um rechtliche Anforderungen im
      Unionsrecht oder im mit dem Unionsrecht übereinstimmenden Recht eines Mitgliedstaats zu
      erfüllen, dem die Tätigkeit des Anbieters unterliegt? `none` → ehrlich `.offen`. -/
  erforderlichZurErfuellungRechtlicherAnforderung : Option Bool
  /-- Art. 3 Abs. 3 UAbs. 1 Satz 2 und UAbs. 2: Hat der Anbieter den Kunden klar und deutlich in
      der Sprache der ursprünglich aufgesuchten Online-Benutzeroberfläche die Gründe erläutert? -/
  klareErlaeuterungInUrspruenglicherSprache : Bool
deriving DecidableEq, Repr

/-- Art. 3 Abs. 1 bis 3: Verstößt die Zugangsmaßnahme selbst (Sperrung, Beschränkung,
    Weiterleitung ohne Zustimmung oder Verlust der leichten Zugänglichkeit der Ausgangsversion)
    gegen Art. 3 Abs. 1 oder Abs. 2?
    * Außerhalb des Anwendungsbereichs der Verordnung: `.nein`.
    * Ist die Anwendbarkeit offen (z. B. Dual-Purpose ungeklärt): `.offen`.
    * Bei Art. 3 Abs. 3 (`erforderlichZurErfuellungRechtlicherAnforderung = some true`) gelten die
      Verbote der Abs. 1 und 2 nicht (`.nein` — eine etwaige Verletzung der Erläuterungspflicht
      prüft separat `erlaeuterungspflichtVerletztArt3Abs3`).
    * Ist die Erforderlichkeit nach Abs. 3 ungeklärt (`none`), liefert die Prüfung bei ansonsten
      verbotsauslösendem Tatbestand ehrlich `.offen`. -/
def zugangsmassnahmeVerbotenArt3 (l : LesartB2BDualPurpose) (a : OnlineZugangAnfrage) : Ergebnis :=
  match verordnungAnwendbar l a.geltung with
  | .nein => .nein
  | .offen =>
    if !a.grundIstKundenherkunft then .nein
    else
      match a.massnahme with
      | .keinHindernis => .nein
      | _ => .offen
  | .ja =>
    if !a.grundIstKundenherkunft then
      .nein
    else
      let tatbestandAbs1Oder2 : Bool :=
        match a.massnahme with
        | .keinHindernis => false
        | .sperrungOderBeschraenkung => true
        | .weiterleitung =>
          a.abweichendeVersionLayoutSpracheOderZuschnitt &&
          (!a.ausdruecklicheZustimmungKunde || !a.urspruenglicheVersionWeiterhinLeichtZugaenglich)
      if !tatbestandAbs1Oder2 then
        .nein
      else
        match a.erforderlichZurErfuellungRechtlicherAnforderung with
        | some true => .nein
        | some false => .ja
        | none => .offen

/-- Art. 3 Abs. 3 UAbs. 1 Satz 2 und UAbs. 2: Verstößt der Anbieter gegen seine zwingende
    Begründungs- und Sprachpflicht, wenn er sich auf die gesetzliche Ausnahme des Art. 3 Abs. 3
    beruft (Sperrung, Beschränkung oder zustimmungslose Weiterleitung)? -/
def erlaeuterungspflichtVerletztArt3Abs3 (l : LesartB2BDualPurpose) (a : OnlineZugangAnfrage) :
    Ergebnis :=
  match verordnungAnwendbar l a.geltung with
  | .nein => .nein
  | .offen => .offen
  | .ja =>
    let ausnahmefall : Bool :=
      a.grundIstKundenherkunft &&
      match a.massnahme with
      | .keinHindernis => false
      | .sperrungOderBeschraenkung => true
      | .weiterleitung =>
        a.abweichendeVersionLayoutSpracheOderZuschnitt && !a.ausdruecklicheZustimmungKunde
    if !ausnahmefall then
      .nein
    else
      match a.erforderlichZurErfuellungRechtlicherAnforderung with
      | some true =>
        if a.klareErlaeuterungInUrspruenglicherSprache then .nein else .ja
      | some false => .nein
      | none => .offen

/-! ## Rechtsaktübergreifende Brücke zu Rom I und Brüssel Ia (Art. 1 Abs. 6) -/

/-- Indizienbündel zur Prüfung des Art. 1 Abs. 6 (i. V. m. ErwG 13): Die vier gesetzlich
    privilegierten Einhaltungshandlungen der Geoblocking-VO einerseits und ein etwaiges
    eigenständiges Ausrichten nach *Pammer/Alpenhof* andererseits. -/
structure GeoblockingKonformitaetsIndizien where
  /-- Art. 1 Abs. 6 Satz 3 Alt. 1: Kein Sperren, Beschränken oder Weiterleiten nach Art. 3. -/
  keineSperrungOderWeiterleitungArt3 : Bool
  /-- Art. 1 Abs. 6 Satz 3 Alt. 2: Anwendung gleicher AGB für den Zugang nach Art. 4. -/
  keineDiskriminierendenAGBArt4 : Bool
  /-- Art. 1 Abs. 6 Satz 3 Alt. 3: Nichtdiskriminierende Annahme ausländischer Zahlungsinstrumente
      nach Art. 5. -/
  nichtdiskriminierendeZahlungsannahmeArt5 : Bool
  /-- Art. 1 Abs. 6 Satz 4: Nachvertragliche Informationen und Hilfestellung unter Einhaltung der
      Verordnung. -/
  nachvertragsInformationUndHilfestellung : Bool
  /-- Eigenständige, über die bloße Einhaltung der Geoblocking-VO hinausgehende Anhaltspunkte für
      ein „Ausrichten“ auf den Verbraucher-Mitgliedstaat (z. B. *Pammer/Alpenhof*-Indizien):
      `some false` = kein eigenständiges Ausrichten; `some true` = eigenständiges Ausrichten liegt
      vor; `none` = tatrichterliche Indizienlage ungeklärt. -/
  sonstigesAusrichtenAufVerbraucherstaat : Option Bool
deriving DecidableEq, Repr

/-- Art. 1 Abs. 6 Satz 2–4: Liegt unter Beachtung der Safe-Harbor-Regel des Art. 1 Abs. 6 ein
    „Ausrichten“ auf den Mitgliedstaat des Verbrauchers im Sinne von Art. 6 Abs. 1 Buchst. b
    Rom-I-VO und Art. 17 Abs. 1 Buchst. c Brüssel-Ia-VO vor?
    Die vier Geoblocking-Einhaltungshandlungen bleiben zwingend außer Betracht; entscheidend ist
    allein `sonstigesAusrichtenAufVerbraucherstaat`. -/
def ausrichtenNachArt1Abs6 (ind : GeoblockingKonformitaetsIndizien) : Option Bool :=
  ind.sonstigesAusrichtenAufVerbraucherstaat

/-- Brücke zu `EuLawLean.RomI.VerbraucherVertragAnfrage` (Art. 6 Rom-I-VO) unter Anwendung von
    Art. 1 Abs. 6 Geoblocking-VO.
    Für den Fall `ausrichtenNachArt1Abs6 ind = some b` wird `b` unmittelbar in
    `richtetTaetigkeitAufVerbraucherstaatAus` abgebildet; bei ungeklärter Indizienlage (`none`)
    liefert `romIVerbraucherschutzUnterArt1Abs6` ehrlich `.offen`. -/
def zuRomIVerbraucherAnfrage
    (verbraucherAufenthalt : Mitgliedstaat)
    (uebtTaetigkeitImVerbraucherstaatAus : Bool)
    (vertragInTaetigkeitsbereich : Bool)
    (vertragsart : EuLawLean.RomI.VerbraucherVertragsartArt6)
    (gewaehltesRecht : Option Staat)
    (gewaehltesRechtMindestensEbensoGuenstig : Option Bool)
    (ausrichten : Bool) : EuLawLean.RomI.VerbraucherVertragAnfrage where
  istVerbraucher := true
  istUnternehmer := true
  verbraucherAufenthalt := .mitgliedstaat verbraucherAufenthalt
  uebtTaetigkeitImVerbraucherstaatAus := uebtTaetigkeitImVerbraucherstaatAus
  richtetTaetigkeitAufVerbraucherstaatAus := ausrichten
  vertragInTaetigkeitsbereich := vertragInTaetigkeitsbereich
  vertragsart := vertragsart
  gewaehltesRecht := gewaehltesRecht.map Staat.zuRomI
  gewaehltesRechtMindestensEbensoGuenstig := gewaehltesRechtMindestensEbensoGuenstig

/-- Brücke zu Art. 6 Abs. 1 Rom-I-VO unter Beachtung des Safe Harbor in Art. 1 Abs. 6 Geoblocking-VO:
    Prüft, ob der Verbrauchervertrag in den kollisionsrechtlichen Schutzbereich des Art. 6 Rom-I-VO
    fällt. -/
def romISchutzbereichUnterArt1Abs6
    (verbraucherAufenthalt : Mitgliedstaat)
    (uebtTaetigkeitImVerbraucherstaatAus : Bool)
    (vertragInTaetigkeitsbereich : Bool)
    (vertragsart : EuLawLean.RomI.VerbraucherVertragsartArt6)
    (ind : GeoblockingKonformitaetsIndizien) : Ergebnis :=
  if uebtTaetigkeitImVerbraucherstaatAus then
    let anfrage := zuRomIVerbraucherAnfrage verbraucherAufenthalt true vertragInTaetigkeitsbereich
      vertragsart none none false
    if EuLawLean.RomI.art6SchutzbereichErfuellt anfrage then .ja else .nein
  else
    match ausrichtenNachArt1Abs6 ind with
    | some b =>
      let anfrage := zuRomIVerbraucherAnfrage verbraucherAufenthalt false vertragInTaetigkeitsbereich
        vertragsart none none b
      if EuLawLean.RomI.art6SchutzbereichErfuellt anfrage then .ja else .nein
    | none =>
      if !vertragInTaetigkeitsbereich ||
         EuLawLean.RomI.art6VerdraengtDurchArt7 vertragsart ||
         EuLawLean.RomI.art6Abs4Ausgenommen vertragsart then
        .nein
      else
        .offen

/-- Brücke zu `EuLawLean.BruesselIa.AusrichtenBewertung` (Art. 17 Abs. 1 Buchst. c Brüssel-Ia-VO)
    unter Anwendung von Art. 1 Abs. 6 Geoblocking-VO. -/
def zuBruesselIaAusrichtenBewertung
    (uebtTaetigkeitImVerbraucherstaatAus : Bool)
    (vertragInTaetigkeitsbereich : Bool)
    (ind : GeoblockingKonformitaetsIndizien) : EuLawLean.BruesselIa.AusrichtenBewertung :=
  if !vertragInTaetigkeitsbereich then
    .ausserhalbTaetigkeitsbereich
  else if uebtTaetigkeitImVerbraucherstaatAus then
    .ausuebungImVerbraucherstaat
  else
    match ausrichtenNachArt1Abs6 ind with
    | some true => .ausgerichtetAufVerbraucherstaat
    | some false => .nurWebsiteAbrufbar
    | none => .ungeklaert

/-- Brücke zu `EuLawLean.BruesselIa.VerbraucherFallArt17Bis18` (Art. 17–18 Brüssel-Ia-VO) unter
    Anwendung von Art. 1 Abs. 6 Geoblocking-VO. -/
def zuBruesselIaVerbraucherFall
    (forum : Mitgliedstaat)
    (verbraucherWohnsitz : Mitgliedstaat)
    (unternehmerWohnsitz : Staat)
    (uebtTaetigkeitImVerbraucherstaatAus : Bool)
    (vertragInTaetigkeitsbereich : Bool)
    (ind : GeoblockingKonformitaetsIndizien)
    (klagerichtung : EuLawLean.BruesselIa.VerbraucherKlagerichtung) :
    EuLawLean.BruesselIa.VerbraucherFallArt17Bis18 where
  forum := .mitgliedstaat forum
  natuerlichePerson := true
  nutzungszweck := .reinPrivat
  verbraucherWohnsitz := .mitgliedstaat verbraucherWohnsitz
  unternehmerWohnsitz := unternehmerWohnsitz.zuBruesselIa
  euNiederlassungFuerStreit := none
  vertragstyp := .sonstigerVertragMitAusrichten
    (zuBruesselIaAusrichtenBewertung uebtTaetigkeitImVerbraucherstaatAus vertragInTaetigkeitsbereich ind)
  klagerichtung := klagerichtung
  hauptklageNachAbschnitt4ImForum := false

/-! ## Sätze, Rechtsakt-Brückenbeweise, Lesartendivergenzen und Nicht-Leerheit -/

/-- Art. 1 Abs. 2: Rein inländische Sachverhalte sind stets ausgeschlossen — unabhängig von
    Lesart, Tätigkeit oder Kundenkategorie. -/
theorem rein_inlaendisch_ausgeschlossen (l : LesartB2BDualPurpose) (g : GeltungsAnfrage)
    (h : g.reinInlaendischerSachverhalt = true) :
    verordnungAnwendbar l g = .nein := by
  simp [verordnungAnwendbar, h]

/-- Art. 11 Abs. 1 Satz 2: Vor dem 3. Dezember 2018 gilt die Verordnung nicht. -/
theorem vor_stichtag_nicht_anwendbar (l : LesartB2BDualPurpose) (g : GeltungsAnfrage)
    (h : g.stichtag < stichtagGeltungArt11Abs1) :
    verordnungAnwendbar l g = .nein := by
  simp [verordnungAnwendbar, h]

/-- ErwG 17: Der Sitz des Anbieters (auch in einem Drittstaat) ändert die Anwendbarkeit der
    Geoblocking-VO nicht. -/
theorem drittstaatsanbieter_gleichgestellt (l : LesartB2BDualPurpose) (g : GeltungsAnfrage)
    (sitzNeu : Staat) :
    verordnungAnwendbar l { g with anbieterSitz := sitzNeu } = verordnungAnwendbar l g := by
  rfl

/-- Art. 2 Nr. 13: Ein EU-Staatsangehöriger mit Wohnsitz in einem Drittstaat (z. B. Deutscher mit
    Wohnsitz in der Schweiz) ist gleichwohl territorial geschützter Kunde beim Erwerb innerhalb
    der Union! -/
theorem eu_buerger_in_drittstaat_geschuetzt (m : Mitgliedstaat) (code : String)
    (l : LesartB2BDualPurpose) :
    istKundeArt2Nr13 l (.verbraucher (.mitgliedstaat m) (.drittstaat code)) true
      .ausschliesslichEndnutzung = .ja := by
  simp [istKundeArt2Nr13, kundeTerritorialBerechtigt, Staat.istEU]

/-- Art. 2 Nr. 13: Ein Drittstaatsangehöriger mit Wohnsitz in einem Mitgliedstaat ist ebenfalls
    geschützter Kunde; ein Drittstaatsunternehmen hingegen niemals. -/
theorem drittstaatsangehoeriger_mit_eu_wohnsitz_vs_drittstaatsunternehmen
    (m : Mitgliedstaat) (code : String) (l : LesartB2BDualPurpose) :
    istKundeArt2Nr13 l (.verbraucher (.drittstaat code) (.mitgliedstaat m)) true
      .ausschliesslichEndnutzung = .ja ∧
    istKundeArt2Nr13 l (.unternehmen (.drittstaat code)) true
      .ausschliesslichEndnutzung = .nein := by
  simp [istKundeArt2Nr13, kundeTerritorialBerechtigt, Staat.istEU]

/-- Art. 2 Nr. 13 i. V. m. ErwG 16 (Lesartendivergenz B2B Dual-Purpose): Bei gemischtem
    B2B-Erwerb mit überwiegendem Eigenbedarf und geringfügiger Nebenverwendung divergieren strenge
    Wortlautlesart (`.nein`) und funktionale Eigenbedarfsprüfung (`.offen`). -/
theorem divergenz_b2b_dual_purpose (m : Mitgliedstaat) :
    istKundeArt2Nr13 .wortlautAusschliesslich (.unternehmen (.mitgliedstaat m)) true
      .gemischtUeberwiegendEndnutzung = .nein ∧
    istKundeArt2Nr13 .erwg16EigenbedarfPruefung (.unternehmen (.mitgliedstaat m)) true
      .gemischtUeberwiegendEndnutzung = .offen := by
  simp [istKundeArt2Nr13, kundeTerritorialBerechtigt, Staat.istEU]

/-- Art. 1 Abs. 3 i. V. m. ErwG 8 und Art. 3 Abs. 1 (Systemasymmetrie Urheberrecht vs.
    Audiovisuell): Das Sperren der Online-Benutzeroberfläche ist für nicht-audiovisuelle
    Urheberrechtsdienste (z. B. E-Book-Shop) nach Art. 3 Abs. 1 verboten (`.ja`), für
    audiovisuelle Streaming-Dienste hingegen nach Art. 1 Abs. 3 nicht erfasst (`.nein`)! -/
theorem art3_sperrung_nicht_audiovisuell_urheberrecht_vs_audiovisuell
    (l : LesartB2BDualPurpose) (mKunde : Mitgliedstaat) (sitzAnbieter : Staat) :
    let basisGeltung : Taetigkeitsart → GeltungsAnfrage := fun t =>
      { taetigkeit := t
        kundenKategorie := .verbraucher (.mitgliedstaat mKunde) (.mitgliedstaat mKunde)
        erwerbInnerhalbDerUnion := true
        verwendungszweck := .ausschliesslichEndnutzung
        anbieterSitz := sitzAnbieter
        reinInlaendischerSachverhalt := false
        stichtag := 20260101 }
    let anfrage : Taetigkeitsart → OnlineZugangAnfrage := fun t =>
      { geltung := basisGeltung t
        massnahme := .sperrungOderBeschraenkung
        grundIstKundenherkunft := true
        abweichendeVersionLayoutSpracheOderZuschnitt := false
        ausdruecklicheZustimmungKunde := false
        urspruenglicheVersionWeiterhinLeichtZugaenglich := false
        erforderlichZurErfuellungRechtlicherAnforderung := some false
        klareErlaeuterungInUrspruenglicherSprache := false }
    zugangsmassnahmeVerbotenArt3 l (anfrage .nichtAudiovisuellerElektronischerDienstUrheberrecht) = .ja ∧
    zugangsmassnahmeVerbotenArt3 l (anfrage .audiovisuellerDienst) = .nein := by
  simp [zugangsmassnahmeVerbotenArt3, verordnungAnwendbar, stichtagGeltungArt11Abs1,
    taetigkeitAusgeschlossen, istKundeArt2Nr13, kundeTerritorialBerechtigt, Staat.istEU]

/-- Art. 3 Abs. 2 UAbs. 2: Selbst bei ausdrücklicher Zustimmung zur Weiterleitung bleibt die
    Weiterleitung verboten, wenn die ursprünglich aufgesuchte Version der Online-Benutzeroberfläche
    nicht weiterhin leicht zugänglich bleibt. -/
theorem art3_abs2_zustimmung_erfordert_leichte_zugaenglichkeit
    (l : LesartB2BDualPurpose) (g : GeltungsAnfrage)
    (hGelt : verordnungAnwendbar l g = .ja) :
    let aMit : OnlineZugangAnfrage :=
      { geltung := g
        massnahme := .weiterleitung
        grundIstKundenherkunft := true
        abweichendeVersionLayoutSpracheOderZuschnitt := true
        ausdruecklicheZustimmungKunde := true
        urspruenglicheVersionWeiterhinLeichtZugaenglich := true
        erforderlichZurErfuellungRechtlicherAnforderung := some false
        klareErlaeuterungInUrspruenglicherSprache := false }
    let aOhne : OnlineZugangAnfrage :=
      { aMit with urspruenglicheVersionWeiterhinLeichtZugaenglich := false }
    zugangsmassnahmeVerbotenArt3 l aMit = .nein ∧
    zugangsmassnahmeVerbotenArt3 l aOhne = .ja := by
  simp [zugangsmassnahmeVerbotenArt3, hGelt]

/-- Art. 3 Abs. 3: Rechtfertigt eine unionsrechtskonforme gesetzliche Anforderung die Sperrung,
    ist die Sperrung selbst zulässig (`.nein`), aber das Fehlen einer klaren Erläuterung in der
    Sprache der Ausgangs-Benutzeroberfläche verletzt gleichwohl Art. 3 Abs. 3 Satz 2 und UAbs. 2
    (`.ja`). -/
theorem art3_abs3_sperrung_zulaessig_aber_erlaeuterungspflicht_verletzt
    (l : LesartB2BDualPurpose) (g : GeltungsAnfrage)
    (hGelt : verordnungAnwendbar l g = .ja) :
    let aOhneErlaeuterung : OnlineZugangAnfrage :=
      { geltung := g
        massnahme := .sperrungOderBeschraenkung
        grundIstKundenherkunft := true
        abweichendeVersionLayoutSpracheOderZuschnitt := false
        ausdruecklicheZustimmungKunde := false
        urspruenglicheVersionWeiterhinLeichtZugaenglich := false
        erforderlichZurErfuellungRechtlicherAnforderung := some true
        klareErlaeuterungInUrspruenglicherSprache := false }
    let aMitErlaeuterung : OnlineZugangAnfrage :=
      { aOhneErlaeuterung with klareErlaeuterungInUrspruenglicherSprache := true }
    zugangsmassnahmeVerbotenArt3 l aOhneErlaeuterung = .nein ∧
    erlaeuterungspflichtVerletztArt3Abs3 l aOhneErlaeuterung = .ja ∧
    erlaeuterungspflichtVerletztArt3Abs3 l aMitErlaeuterung = .nein := by
  simp [zugangsmassnahmeVerbotenArt3, erlaeuterungspflichtVerletztArt3Abs3, hGelt]

/-- **Rechtsakt-Brücke Art. 1 Abs. 6 → Rom-I-VO (Art. 6 Abs. 1 Buchst. b):**
    Für beliebige Kombinationen der vier Geoblocking-Einhaltungshandlungen (`b1 b2 b3 b4`) gilt:
    Übt der Anbieter keine Tätigkeit im Verbraucherstaat aus und liegt kein eigenständiges
    sonstiges Ausrichten vor (`sonstigesAusrichtenAufVerbraucherstaat = some false`), begründet die
    Einhaltung der Geoblocking-VO allein keinen Schutzbereich nach Art. 6 Rom-I-VO — sowohl
    `romISchutzbereichUnterArt1Abs6` liefert `.nein` als auch
    `EuLawLean.RomI.verbraucherObjektivesRechtArt6` liefert `.nichtAnwendbar`. -/
theorem art1_abs6_geoblocking_einhaltung_begruendet_kein_ausrichten_romI
    (verbraucherAufenthalt : Mitgliedstaat)
    (vertragInTaetigkeitsbereich : Bool)
    (vertragsart : EuLawLean.RomI.VerbraucherVertragsartArt6)
    (b1 b2 b3 b4 : Bool) :
    let ind : GeoblockingKonformitaetsIndizien :=
      { keineSperrungOderWeiterleitungArt3 := b1
        keineDiskriminierendenAGBArt4 := b2
        nichtdiskriminierendeZahlungsannahmeArt5 := b3
        nachvertragsInformationUndHilfestellung := b4
        sonstigesAusrichtenAufVerbraucherstaat := some false }
    romISchutzbereichUnterArt1Abs6 verbraucherAufenthalt false vertragInTaetigkeitsbereich
      vertragsart ind = .nein ∧
    EuLawLean.RomI.verbraucherObjektivesRechtArt6
      (zuRomIVerbraucherAnfrage verbraucherAufenthalt false vertragInTaetigkeitsbereich
        vertragsart none none false) = .nichtAnwendbar := by
  simp [romISchutzbereichUnterArt1Abs6, ausrichtenNachArt1Abs6, zuRomIVerbraucherAnfrage,
    EuLawLean.RomI.verbraucherObjektivesRechtArt6, EuLawLean.RomI.art6SchutzbereichErfuellt]

/-- **Rechtsakt-Brücke Art. 1 Abs. 6 → Brüssel-Ia-VO (Art. 17 Abs. 1 Buchst. c & Art. 18):**
    Für beliebige Kombinationen der vier Geoblocking-Einhaltungshandlungen (`b1 b2 b3 b4`) gilt:
    Ohne Ausübung im Verbraucherstaat und ohne eigenständiges Ausrichten (`some false`) wird durch
    die bloße Einhaltung der Geoblocking-VO weder eine Verbrauchersache nach Art. 17 Brüssel-Ia-VO
    noch ein Verbrauchergerichtsstand nach Art. 18 Brüssel-Ia-VO begründet. -/
theorem art1_abs6_geoblocking_einhaltung_begruendet_kein_ausrichten_bruesselIa
    (forum verbraucherWohnsitz : Mitgliedstaat)
    (unternehmerWohnsitz : Staat)
    (vertragInTaetigkeitsbereich : Bool)
    (klagerichtung : EuLawLean.BruesselIa.VerbraucherKlagerichtung)
    (b1 b2 b3 b4 : Bool) :
    let ind : GeoblockingKonformitaetsIndizien :=
      { keineSperrungOderWeiterleitungArt3 := b1
        keineDiskriminierendenAGBArt4 := b2
        nichtdiskriminierendeZahlungsannahmeArt5 := b3
        nachvertragsInformationUndHilfestellung := b4
        sonstigesAusrichtenAufVerbraucherstaat := some false }
    let fall := zuBruesselIaVerbraucherFall forum verbraucherWohnsitz unternehmerWohnsitz
      false vertragInTaetigkeitsbereich ind klagerichtung
    EuLawLean.BruesselIa.verbrauchersacheErfasstArt17 fall = .nein ∧
    EuLawLean.BruesselIa.gerichtsstandVerbraucherArt18 fall = .nein := by
  cases vertragInTaetigkeitsbereich <;>
  simp [zuBruesselIaVerbraucherFall, zuBruesselIaAusrichtenBewertung, ausrichtenNachArt1Abs6,
    EuLawLean.BruesselIa.gerichtsstandVerbraucherArt18,
    EuLawLean.BruesselIa.verbrauchersacheErfasstArt17,
    EuLawLean.BruesselIa.istVerbraucherArt17, EuLawLean.BruesselIa.istVerbraucherNachMassstab,
    EuLawLean.BruesselIa.istMitgliedstaatBruesselIa]

/-- **Rechtsakt-Brücke Art. 1 Abs. 6 Satz 1 (Unberührtheit bei eigenständigem Ausrichten):**
    Richtet ein Anbieter seine Tätigkeit eigenständig auf den Verbraucher-Mitgliedstaat aus
    (`sonstigesAusrichtenAufVerbraucherstaat = some true`), greifen sowohl Art. 6 Rom-I-VO (für
    einen allgemeinen Warenkauf) als auch der Verbrauchergerichtsstand am Verbraucherwohnsitz nach
    Art. 17 Abs. 1 Buchst. c i. V. m. Art. 18 Abs. 1 Brüssel-Ia-VO uneingeschränkt! -/
theorem art1_abs6_eigenstaendiges_ausrichten_laesst_romI_und_bruesselIa_unberuehrt
    (verbraucherMS : Mitgliedstaat) (anbieterStaat : Staat) :
    let ind : GeoblockingKonformitaetsIndizien :=
      { keineSperrungOderWeiterleitungArt3 := true
        keineDiskriminierendenAGBArt4 := true
        nichtdiskriminierendeZahlungsannahmeArt5 := true
        nachvertragsInformationUndHilfestellung := true
        sonstigesAusrichtenAufVerbraucherstaat := some true }
    let bFall := zuBruesselIaVerbraucherFall verbraucherMS verbraucherMS anbieterStaat
      false true ind .verbraucherGegenUnternehmer
    romISchutzbereichUnterArt1Abs6 verbraucherMS false true .allgemein ind = .ja ∧
    EuLawLean.BruesselIa.gerichtsstandVerbraucherArt18 bFall = .ja := by
  simp [romISchutzbereichUnterArt1Abs6, ausrichtenNachArt1Abs6, zuRomIVerbraucherAnfrage,
    EuLawLean.RomI.art6SchutzbereichErfuellt, EuLawLean.RomI.art6VerdraengtDurchArt7,
    EuLawLean.RomI.art6Abs4Ausgenommen,
    zuBruesselIaVerbraucherFall, zuBruesselIaAusrichtenBewertung,
    EuLawLean.BruesselIa.gerichtsstandVerbraucherArt18,
    EuLawLean.BruesselIa.verbrauchersacheErfasstArt17,
    EuLawLean.BruesselIa.istVerbraucherArt17, EuLawLean.BruesselIa.istVerbraucherNachMassstab,
    EuLawLean.BruesselIa.istMitgliedstaatBruesselIa]

/-- **Rechtsakt-Spaltung bei physischen Auslandsdienstleistungen (Art. 4 Abs. 1 Buchst. c
    Geoblocking-VO × Art. 6 Abs. 4 Buchst. a Rom-I-VO × Art. 17 Abs. 1 Buchst. c Brüssel-Ia-VO):**
    Richtet ein österreichisches Hotel (physische Auslandsdienstleistung nach Art. 4 Abs. 1
    Buchst. c) seine Website eigenständig auf deutsche Verbraucher aus, gewährt Brüssel Ia den
    Verbrauchergerichtsstand in Deutschland (`.ja`), während Rom I den kollisionsrechtlichen
    Verbraucherschutz nach Art. 6 Abs. 4 Buchst. a ausschließt (`.nein`)! -/
theorem spaltung_physische_auslandsdienstleistung_romI_vs_bruesselIa :
    let ind : GeoblockingKonformitaetsIndizien :=
      { keineSperrungOderWeiterleitungArt3 := true
        keineDiskriminierendenAGBArt4 := true
        nichtdiskriminierendeZahlungsannahmeArt5 := true
        nachvertragsInformationUndHilfestellung := true
        sonstigesAusrichtenAufVerbraucherstaat := some true }
    let bFall := zuBruesselIaVerbraucherFall .DE .DE (.mitgliedstaat .AT)
      false true ind .verbraucherGegenUnternehmer
    romISchutzbereichUnterArt1Abs6 .DE false true .reineAuslandsdienstleistung ind = .nein ∧
    EuLawLean.BruesselIa.gerichtsstandVerbraucherArt18 bFall = .ja := by
  decide

/-- Nicht-Leerheit: Konkreter Fall einer unzulässigen IP-Sperrung gegen einen österreichischen
    Verbraucher auf einer deutschen Shop-Website (`.ja`) sowie zulässige Bündel-Auftrennung nach
    ErwG 10. -/
theorem beispiel_ip_sperrung_und_buendel :
    let g : GeltungsAnfrage :=
      { taetigkeit := .allgemeineWareOderDienstleistung
        kundenKategorie := .verbraucher (.mitgliedstaat .AT) (.mitgliedstaat .AT)
        erwerbInnerhalbDerUnion := true
        verwendungszweck := .ausschliesslichEndnutzung
        anbieterSitz := .mitgliedstaat .DE
        reinInlaendischerSachverhalt := false
        stichtag := 20260501 }
    let a : OnlineZugangAnfrage :=
      { geltung := g
        massnahme := .sperrungOderBeschraenkung
        grundIstKundenherkunft := true
        abweichendeVersionLayoutSpracheOderZuschnitt := false
        ausdruecklicheZustimmungKunde := false
        urspruenglicheVersionWeiterhinLeichtZugaenglich := false
        erforderlichZurErfuellungRechtlicherAnforderung := some false
        klareErlaeuterungInUrspruenglicherSprache := false }
    zugangsmassnahmeVerbotenArt3 .wortlautAusschliesslich a = .ja ∧
    buendelKonformErwg10 false true = true ∧
    buendelKonformErwg10 false false = false := by
  decide

end EuLawLean.Geoblocking
