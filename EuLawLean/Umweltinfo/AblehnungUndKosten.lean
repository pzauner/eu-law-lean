import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.Umweltinfo.BegriffeUndStellen
import EuLawLean.Umweltinfo.FristenUndZugang

/-!
# Umweltinformations-RL (RL 2003/4/EG): Ablehnungsgründe, Emissionsklausel, Gebühren und Rechtsschutz (Art. 4–6)

Fassung: Amtsblatt der Europäischen Union Nr. L 041 vom 14. 2. 2003, S. 26–32 (`32003L0004`).

Richtliniencharakter (Art. 4, 5 und 6 i. V. m. Art. 10 UAbs. 1, Art. 12 und Art. 13):
Art. 4 Abs. 1 und 2 eröffnen den Mitgliedstaaten fakultative Ausnahmetatbestände („Die
Mitgliedstaaten können vorsehen“), binden deren Anwendung aber zwingend an enge Auslegung,
Einzelfallabwägung, die Emissionsklausel (Art. 4 Abs. 2 UAbs. 2 Satz 3), Teilzugang (Abs. 4) und
Form- und Begründungspflichten (Abs. 5). Art. 5 begrenzt Gebühren, und Art. 6 verpflichtet die
Mitgliedstaaten zur Einrichtung eines zweistufigen Überprüfungsverfahrens (Inkrafttreten:
14. Februar 2003; Umsetzungsfrist: 14. Februar 2005; abgebildet über `msSiehtAusnahmeVor` sowie
`richtlinienRahmenAnwendbar` mit `umgesetzt : Option Bool`).

Modelliert:
* Art. 4 Abs. 1 Buchst. a bis e und UAbs. 2: formale bzw. betriebliche Ablehnungsgründe (nicht
  vorhanden/bereitgehalten inkl. Weiterleitungs- oder Hinweispflicht, offensichtlich missbräuchlich,
  zu allgemein formuliert i. V. m. Art. 3 Abs. 3, Material in Vervollständigung bzw. nicht
  abgeschlossene Schriftstücke/Daten inkl. Benennungspflicht nach UAbs. 2, interne Mitteilungen).
* Art. 4 Abs. 2 Buchst. a bis h und UAbs. 2 Satz 1 bis 3: sachliche Ablehnungsgründe (mit
  tatbestandsspezifischer Zusatzprüfung gezielt für Buchst. a, d, f und g), Gebot enger
  Auslegung, zwingende Einzelfallabwägung zwischen öffentlichem Bekanntgabeinteresse und
  Verweigerungsinteresse (`AbwaegungsErgebnis`, bei `none` stets `offen` oder `nein`) sowie
  zwingende **Emissionsklausel** (Buchst. a, d, f, g und h sind bei Informationen über Emissionen
  in die Umwelt gesperrt; Buchst. b, c und e bleiben unberührt).
* Art. 4 Abs. 4: Pflicht zum auszugsweisen Zugang bei Trennbarkeit (für Ausnahmen nach Abs. 1
  Buchst. d und e sowie Abs. 2; keine Teilzugangspflicht nach Art. 4 Abs. 4 bei Abs. 1 Buchst. a
  bis c).
* Art. 4 Abs. 5: Schriftform oder elektronische Form (bei schriftlichem Antrag oder Ersuchen),
  Fristbindung nach Art. 3 Abs. 2, Begründungspflicht und Rechtsbehelfsbelehrung nach Art. 6.
* Art. 5 Abs. 1 bis 3: Gebührenfreiheit für öffentliche Verzeichnisse/Listen und Einsichtnahme vor
  Ort; angemessene Gebühr nur für die Bereitstellung; Pflicht zur Veröffentlichung und
  Zugänglichmachung eines Gebührenverzeichnisses (mit zwei Lesarten zur Rechtsfolge eines
  fehlenden Verzeichnisses).
* Art. 6 Abs. 1 bis 3: Zweistufiger Rechtsschutz (zügige, kostenfreie oder kostengünstige
  Verwaltungsüberprüfung nach Abs. 1 neben gerichtlicher bzw. unabhängiger Überprüfung nach
  Abs. 2), fakultativer Drittrechtsbehelf (Abs. 2 Satz 2) sowie Verbindlichkeit und schriftliche
  Begründungspflicht bei Ablehnung (Abs. 3).

Nicht modelliert:
* Materielle Kriterien der Einzelfallabwägung (Art. 4 Abs. 2 UAbs. 2 Satz 2), der „offensichtlichen
  Missbräuchlichkeit“ (Art. 4 Abs. 1 Buchst. b), der „Emissionen in die Umwelt“ (EuGH, Rs. C-442/14,
  Bayer CropScience; Rs. C-673/13 P, Stichting Greenpeace) sowie der „angemessenen Gebührenhöhe“
  (Art. 5 Abs. 2, ErwG 18; EuGH, Rs. C-71/14, East Sussex); diese Wertungen werden als `Option`-
  Parameter geführt und liefern bei Ungeklärtheit `offen`.
* Spezifische datenschutzrechtliche Einzelprüfungen nach RL 95/46/EG bzw. DSGVO im Rahmen von
  Art. 4 Abs. 2 Buchst. f (UAbs. 3) sowie öffentlich zugängliche Kriterienkataloge nach Art. 4
  Abs. 3.
* Nationale Ausgestaltung von Vorauszahlungen (ErwG 18), Gebührenerlass und Prozessrecht im
  Rahmen von Art. 6.
* Aktive Verbreitung (Art. 7), Qualität von Umweltinformationen (Art. 8) und
  Überprüfungsverfahren/Berichtspflichten (Art. 9).
-/

namespace EuLawLean.Umweltinfo

open EuLawLean

def art4_1_eingang : Zitat := zitat "32003L0004" "Art. 4 Abs. 1"
  "(1) Die Mitgliedstaaten können vorsehen, dass ein Antrag auf Zugang zu Umweltinformationen in \
  folgenden Fällen abgelehnt wird:"

def art4_1_a : Zitat := zitat "32003L0004" "Art. 4 Abs. 1 Buchst. a"
  "a) Die gewünschte Information ist nicht bei der Behörde, an die der Antrag gerichtet ist, \
  vorhanden und wird auch nicht für diese bereitgehalten. In diesem Fall leitet die Behörde, falls \
  ihr bekannt ist, dass die betreffende Information bei einer anderen Behörde vorhanden ist oder \
  für diese bereitgehalten wird, den Antrag möglichst rasch an diese andere Behörde weiter und \
  setzt den Antragsteller hiervon in Kenntnis oder informiert ihn darüber, bei welcher Behörde er \
  diese Informationen ihres Erachtens beantragen kann."

def art4_1_b : Zitat := zitat "32003L0004" "Art. 4 Abs. 1 Buchst. b"
  "b) Der Antrag ist offensichtlich missbräuchlich."

def art4_1_c : Zitat := zitat "32003L0004" "Art. 4 Abs. 1 Buchst. c"
  "c) Der Antrag ist unter Berücksichtigung von Artikel 3 Absatz 3 zu allgemein formuliert."

def art4_1_d : Zitat := zitat "32003L0004" "Art. 4 Abs. 1 Buchst. d"
  "d) Der Antrag betrifft Material, das gerade vervollständigt wird, oder noch nicht \
  abgeschlossene Schriftstücke oder noch nicht aufbereitete Daten."

def art4_1_e : Zitat := zitat "32003L0004" "Art. 4 Abs. 1 Buchst. e"
  "e) Der Antrag betrifft interne Mitteilungen, wobei das öffentliche Interesse an einer \
  Bekanntgabe dieser Informationen zu berücksichtigen ist."

def art4_1_uabs2 : Zitat := zitat "32003L0004" "Art. 4 Abs. 1 UAbs. 2"
  "Wird die Ablehnung damit begründet, dass der Antrag Material betrifft, das gerade \
  vervollständigt wird, so benennt die Behörde die Stelle, die das Material vorbereitet, sowie den \
  voraussichtlichen Zeitpunkt der Fertigstellung."

def art4_2_eingang : Zitat := zitat "32003L0004" "Art. 4 Abs. 2"
  "(2) Die Mitgliedstaaten können vorsehen, dass ein Antrag auf Zugang zu Umweltinformationen \
  abgelehnt wird, wenn die Bekanntgabe negative Auswirkungen hätte auf:"

def art4_2_a : Zitat := zitat "32003L0004" "Art. 4 Abs. 2 Buchst. a"
  "a) die Vertraulichkeit der Beratungen von Behörden, sofern eine derartige Vertraulichkeit \
  gesetzlich vorgesehen ist;"

def art4_2_b : Zitat := zitat "32003L0004" "Art. 4 Abs. 2 Buchst. b"
  "b) internationale Beziehungen, die öffentliche Sicherheit oder die Landesverteidigung;"

def art4_2_c : Zitat := zitat "32003L0004" "Art. 4 Abs. 2 Buchst. c"
  "c) laufende Gerichtsverfahren, die Möglichkeiten einer Person, ein faires Verfahren zu \
  erhalten, oder die Möglichkeiten einer Behörde, Untersuchungen strafrechtlicher oder \
  disziplinarischer Art durchzuführen;"

def art4_2_d : Zitat := zitat "32003L0004" "Art. 4 Abs. 2 Buchst. d"
  "d) Geschäfts- oder Betriebsgeheimnisse, sofern diese durch einzelstaatliches oder \
  gemeinschaftliches Recht geschützt sind, um berechtigte wirtschaftliche Interessen, \
  einschließlich des öffentlichen Interesses an der Wahrung der Geheimhaltung von statistischen \
  Daten und des Steuergeheimnisses, zu schützen;"

def art4_2_e : Zitat := zitat "32003L0004" "Art. 4 Abs. 2 Buchst. e"
  "e) Rechte an geistigem Eigentum;"

def art4_2_f : Zitat := zitat "32003L0004" "Art. 4 Abs. 2 Buchst. f"
  "f) die Vertraulichkeit personenbezogener Daten und/oder Akten über eine natürliche Person, \
  sofern diese der Bekanntgabe dieser Informationen an die Öffentlichkeit nicht zugestimmt hat \
  und sofern eine derartige Vertraulichkeit nach innerstaatlichem oder gemeinschaftlichem Recht \
  vorgesehen ist;"

def art4_2_g : Zitat := zitat "32003L0004" "Art. 4 Abs. 2 Buchst. g"
  "g) die Interessen oder den Schutz einer Person, die die beantragte Information freiwillig zur \
  Verfügung gestellt hat, ohne dazu gesetzlich verpflichtet zu sein oder verpflichtet werden zu \
  können, es sei denn, dass diese Person der Herausgabe der betreffenden Information zugestimmt \
  hat;"

def art4_2_h : Zitat := zitat "32003L0004" "Art. 4 Abs. 2 Buchst. h"
  "h) den Schutz der Umweltbereiche, auf die sich die Informationen beziehen, wie z. B. die \
  Aufenthaltsorte seltener Tierarten."

def art4_2_uabs2 : Zitat := zitat "32003L0004" "Art. 4 Abs. 2 UAbs. 2"
  "Die in den Absätzen 1 und 2 genannten Ablehnungsgründe sind eng auszulegen, wobei im \
  Einzelfall das öffentliche Interesse an der Bekanntgabe zu berücksichtigen ist. In jedem \
  Einzelfall wird das öffentliche Interesse an der Bekanntgabe gegen das Interesse an der \
  Verweigerung der Bekanntgabe abgewogen. Die Mitgliedstaaten dürfen aufgrund des Absatzes 2 \
  Buchstaben a), d), f), g) und h) nicht vorsehen, dass ein Antrag abgelehnt werden kann, wenn er \
  sich auf Informationen über Emissionen in die Umwelt bezieht."

def art4_4 : Zitat := zitat "32003L0004" "Art. 4 Abs. 4"
  "(4) Bei den Behörden vorhandene oder für diese bereitgehaltene Umweltinformationen, zu denen \
  Zugang beantragt wurde, sind auszugsweise zugänglich zu machen, sofern es möglich ist, unter \
  die Ausnahmebestimmungen von Absatz 1 Buchstaben d) und e) oder Absatz 2 fallende Informationen \
  von den anderen beantragten Informationen zu trennen."

def art4_5 : Zitat := zitat "32003L0004" "Art. 4 Abs. 5"
  "(5) Die Weigerung, beantragte Informationen auszugsweise oder vollständig zugänglich zu machen, \
  ist dem Antragsteller in Schriftform oder auf elektronischem Wege, wenn der Antrag selbst \
  schriftlich gestellt wurde oder wenn der Antragsteller darum ersucht hat, innerhalb der in \
  Artikel 3 Absatz 2 Buchstabe a) oder gegebenenfalls Buchstabe b) genannten Frist mitzuteilen. \
  In der Mitteilung sind die Gründe für die Verweigerung der Information zu nennen, und der \
  Antragsteller ist über das Beschwerdeverfahren nach Artikel 6 zu unterrichten."

def art5_1 : Zitat := zitat "32003L0004" "Art. 5 Abs. 1"
  "(1) Der Zugang zu öffentlichen Verzeichnissen oder Listen, die gemäß Artikel 3 Absatz 5 \
  eingerichtet und geführt werden, und die Einsichtnahme in die beantragten Informationen an Ort \
  und Stelle sind gebührenfrei."

def art5_2 : Zitat := zitat "32003L0004" "Art. 5 Abs. 2"
  "(2) Die Behörden können für die Bereitstellung von Umweltinformationen eine Gebühr erheben, \
  die jedoch eine angemessene Höhe nicht überschreiten darf."

def art5_3 : Zitat := zitat "32003L0004" "Art. 5 Abs. 3"
  "(3) Sofern Gebühren erhoben werden, veröffentlichen die Behörden ein entsprechendes \
  Gebührenverzeichnis sowie Informationen über die Umstände, unter denen eine Gebühr erhoben oder \
  erlassen werden kann, und machen dies den Antragstellern zugänglich."

def art6_1 : Zitat := zitat "32003L0004" "Art. 6 Abs. 1"
  "(1) Die Mitgliedstaaten stellen sicher, dass ein Antragsteller, der der Ansicht ist, sein \
  Antrag auf Zugang zu Informationen sei von einer Behörde nicht beachtet, fälschlicherweise \
  (ganz oder teilweise) abgelehnt, unzulänglich beantwortet oder auf andere Weise nicht in \
  Übereinstimmung mit den Artikeln 3, 4 oder 5 bearbeitet worden, Zugang zu einem Verfahren hat, \
  in dessen Rahmen die Handlungen oder Unterlassungen der betreffenden Behörde von dieser oder \
  einer anderen Behörde geprüft oder von einer auf gesetzlicher Grundlage geschaffenen \
  unabhängigen und unparteiischen Stelle auf dem Verwaltungsweg überprüft werden können. Dieses \
  Verfahren muss zügig verlaufen und darf keine oder nur geringe Kosten verursachen."

def art6_2 : Zitat := zitat "32003L0004" "Art. 6 Abs. 2"
  "(2) Ferner stellen die Mitgliedstaaten sicher, dass der Antragsteller neben dem \
  Überprüfungsverfahren nach Absatz 1 auch Zugang zu einem Überprüfungsverfahren, in dessen \
  Rahmen die Handlungen oder Unterlassungen der Behörde überprüft werden können, und zwar vor \
  einem Gericht oder einer anderen auf gesetzlicher Grundlage geschaffenen unabhängigen und \
  unparteiischen Stelle hat, deren Entscheidungen endgültig sein können. Die Mitgliedstaaten \
  können des Weiteren vorsehen, dass Dritte, die durch die Offenlegung von Informationen belastet \
  werden, ebenfalls Rechtsbehelfe einlegen können."

def art6_3 : Zitat := zitat "32003L0004" "Art. 6 Abs. 3"
  "(3) Nach Absatz 2 getroffene endgültige Entscheidungen sind für die Behörde, die über die \
  Informationen verfügt, verbindlich. Die Entscheidung ist schriftlich zu begründen, zumindest \
  dann, wenn der Zugang zu Informationen nach diesem Artikel abgelehnt wird."

/-- Ergebnis der zwingenden Einzelfallabwägung nach Art. 4 Abs. 2 UAbs. 2 Satz 1 und 2
    (öffentliches Interesse an der Bekanntgabe gegen Interesse an der Verweigerung). -/
inductive AbwaegungsErgebnis where
  /-- Das öffentliche Interesse an der Bekanntgabe überwiegt (oder steht zumindest nicht hinter
      dem Verweigerungsinteresse zurück, sodass die eng auszulegende Ausnahme nicht trägt). -/
  | oeffentlichesInteresseUeberwiegt
  /-- Das Interesse an der Verweigerung der Bekanntgabe überwiegt im Einzelfall. -/
  | verweigerungsInteresseUeberwiegt
deriving DecidableEq, Repr

/-- Formale und betriebliche Ablehnungsgründe nach Art. 4 Abs. 1 Buchst. a bis e. -/
inductive AblehnungsgrundAbs1 where
  /-- Buchst. a: Information nicht vorhanden und nicht für die Behörde bereitgehalten. -/
  | nichtVorhandenOderBereitgehalten
  /-- Buchst. b: Antrag offensichtlich missbräuchlich. -/
  | offensichtlichMissbraeuchlich
  /-- Buchst. c: Antrag unter Berücksichtigung von Art. 3 Abs. 3 zu allgemein formuliert. -/
  | zuAllgemeinFormuliert
  /-- Buchst. d: Material, das gerade vervollständigt wird, oder noch nicht abgeschlossene
      Schriftstücke oder noch nicht aufbereitete Daten. -/
  | materialInVervollstaendigungOderUnabgeschlossen
  /-- Buchst. e: Interne Mitteilungen. -/
  | interneMitteilungen
deriving DecidableEq, Repr

/-- Prüfkontext für eine Ablehnung nach Art. 4 Abs. 1. -/
structure AblehnungAbs1Kontext where
  grund : AblehnungsgrundAbs1
  /-- Hat der Mitgliedstaat diesen fakultativen Ablehnungsgrund im nationalen Recht vorgesehen? -/
  msSiehtAusnahmeVor : Option Bool
  /-- Liegen die eng auszulegenden tatbestandlichen Voraussetzungen des Grundes vor? -/
  tatbestandErfuellt : Option Bool
  /-- Nur bei Buchst. c ausgewertet: Wurde dem Antragsteller zuvor gemäß Art. 3 Abs. 3 eine
      fristgerechte Präzisierungsaufforderung nebst Unterstützung zuteil (bei Buchst. a, b, d, e
      ignoriert)? -/
  praezisierungNachArt3Abs3Erfolgt : Option Bool
  /-- Ergebnis der Einzelfallabwägung nach Art. 4 Abs. 2 UAbs. 2 Satz 1–2 (relevant für Buchst. b
      bis e; bei Buchst. a entfällt eine Abwägung mangels vorhandener Information). -/
  abwaegung : Option AbwaegungsErgebnis
deriving DecidableEq, Repr

/-- Art. 4 Abs. 1 i. V. m. Abs. 2 UAbs. 2 Satz 1–2: Ist eine Ablehnung nach Art. 4 Abs. 1
    zulässig?
    Hinweis: Die Emissionsklausel (Art. 4 Abs. 2 UAbs. 2 Satz 3) erstreckt sich ihrem Wortlaut
    nach nur auf Absatz 2 Buchst. a, d, f, g und h, nicht auf Absatz 1. -/
def ablehnungAbs1Zulaessig (k : AblehnungAbs1Kontext) : Ergebnis :=
  if k.msSiehtAusnahmeVor == some false || k.tatbestandErfuellt == some false then .nein
  else match k.grund with
    | .nichtVorhandenOderBereitgehalten =>
      if k.msSiehtAusnahmeVor == some true && k.tatbestandErfuellt == some true then .ja
      else .offen
    | .zuAllgemeinFormuliert =>
      if k.praezisierungNachArt3Abs3Erfolgt == some false ||
          k.abwaegung == some .oeffentlichesInteresseUeberwiegt then .nein
      else if k.msSiehtAusnahmeVor == some true && k.tatbestandErfuellt == some true &&
          k.praezisierungNachArt3Abs3Erfolgt == some true &&
          k.abwaegung == some .verweigerungsInteresseUeberwiegt then .ja
      else .offen
    | .offensichtlichMissbraeuchlich
    | .materialInVervollstaendigungOderUnabgeschlossen
    | .interneMitteilungen =>
      if k.abwaegung == some .oeffentlichesInteresseUeberwiegt then .nein
      else if k.msSiehtAusnahmeVor == some true && k.tatbestandErfuellt == some true &&
          k.abwaegung == some .verweigerungsInteresseUeberwiegt then .ja
      else .offen

/-- Art. 4 Abs. 1 Buchst. a Satz 2: Erfüllt die unzuständige Behörde ihre Weiterleitungs- oder
    Hinweispflicht, wenn ihr bekannt ist, bei welcher anderen Behörde die Information vorhanden
    ist oder für welche sie bereitgehalten wird? -/
def weiterleitungsOderHinweisPflichtErfuellt
    (andereBehoerdeBekannt weitergeleitetUndBenachrichtigt
      ueberAndereBehoerdeInformiert : Bool) : Bool :=
  !andereBehoerdeBekannt || weitergeleitetUndBenachrichtigt || ueberAndereBehoerdeInformiert

/-- Art. 4 Abs. 1 UAbs. 2: Erfüllt die Behörde bei Ablehnung wegen gerade in Vervollständigung
    befindlichen Materials ihre Pflicht zur Benennung der vorbereitenden Stelle und des
    voraussichtlichen Fertigstellungszeitpunkts? -/
def benennungsPflichtAbs1UAbs2Erfuellt
    (materialGeradeInVervollstaendigung vorbereitendeStelleBenannt
      voraussichtlicheFertigstellungBenannt : Bool) : Bool :=
  !materialGeradeInVervollstaendigung ||
    (vorbereitendeStelleBenannt && voraussichtlicheFertigstellungBenannt)

/-- Öffentliche und private Schutzgründe nach Art. 4 Abs. 2 Buchst. a bis h. -/
inductive AblehnungsgrundAbs2 where
  /-- Buchst. a: Vertraulichkeit der Beratungen von Behörden (gesetzlich vorgesehen). -/
  | vertraulichkeitBeratungen
  /-- Buchst. b: Internationale Beziehungen, öffentliche Sicherheit oder Landesverteidigung. -/
  | internationaleBeziehungenSicherheitVerteidigung
  /-- Buchst. c: Laufende Gerichtsverfahren, faires Verfahren, strafrechtliche oder
      disziplinarische Untersuchungen. -/
  | gerichtsUndUntersuchungsverfahren
  /-- Buchst. d: Geschäfts- oder Betriebsgeheimnisse (rechtlich geschützt). -/
  | geschaeftsOderBetriebsgeheimnisse
  /-- Buchst. e: Rechte an geistigem Eigentum. -/
  | geistigesEigentum
  /-- Buchst. f: Vertraulichkeit personenbezogener Daten/Akten (ohne Zustimmung, rechtlich
      vorgesehen). -/
  | personenbezogeneDaten
  /-- Buchst. g: Interessen/Schutz einer Person bei freiwilliger Mitteilung ohne gesetzliche
      Pflicht und ohne Herausgabezustimmung. -/
  | freiwilligUebermittelteInformationen
  /-- Buchst. h: Schutz der betroffenen Umweltbereiche (z. B. Aufenthaltsorte seltener
      Tierarten). -/
  | schutzVonUmweltbereichen
deriving DecidableEq, Repr

/-- Art. 4 Abs. 2 UAbs. 2 Satz 3 (Emissionsklausel): Sperrt die Emissionsklausel diesen
    Ablehnungsgrund bei Informationen über Emissionen in die Umwelt?
    Gesperrt sind Buchst. a, d, f, g und h; unberührt bleiben Buchst. b, c und e. -/
def emissionsklauselSperrt : AblehnungsgrundAbs2 → Bool
  | .vertraulichkeitBeratungen => true
  | .internationaleBeziehungenSicherheitVerteidigung => false
  | .gerichtsUndUntersuchungsverfahren => false
  | .geschaeftsOderBetriebsgeheimnisse => true
  | .geistigesEigentum => false
  | .personenbezogeneDaten => true
  | .freiwilligUebermittelteInformationen => true
  | .schutzVonUmweltbereichen => true

/-- Prüfkontext für eine Ablehnung nach Art. 4 Abs. 2. -/
structure AblehnungAbs2Kontext where
  grund : AblehnungsgrundAbs2
  /-- Hat der Mitgliedstaat diesen fakultativen Ablehnungsgrund vorgesehen? -/
  msSiehtAusnahmeVor : Option Bool
  /-- Ausschließlich bei Buchst. a, d, f und g ausgewertet: Sind die tatbestandsspezifischen
      Zusatzvoraussetzungen erfüllt (gesetzliche Vertraulichkeit bei a/f, rechtlicher Schutz bei d,
      fehlende Zustimmung bei f/g sowie fehlende gesetzliche Pflicht bei g)? Bei Buchst. b, c, e
      und h wird dieser Parameter ignoriert. -/
  spezifischeVoraussetzungErfuellt : Option Bool
  /-- Hätte die Bekanntgabe bei enger Auslegung negative Auswirkungen auf das geschützte
      Rechtsgut? -/
  negativeAuswirkung : Option Bool
  /-- Bezieht sich der Antrag auf Informationen über Emissionen in die Umwelt? -/
  betrifftEmissionenInUmwelt : Option Bool
  /-- Ergebnis der zwingenden Einzelfallabwägung nach Art. 4 Abs. 2 UAbs. 2 Satz 1–2 (`none`
      lässt die Zulässigkeit der Ablehnung offen, solange kein zwingender Sperrgrund greift). -/
  abwaegung : Option AbwaegungsErgebnis
deriving DecidableEq, Repr

/-- Art. 4 Abs. 2 Buchst. a bis h und UAbs. 2 Satz 1 bis 3: Darf ein Antrag auf Zugang zu
    Umweltinformationen nach Art. 4 Abs. 2 abgelehnt werden?
    * `spezifischeVoraussetzungErfuellt` wird ausschließlich für Buchst. a, d, f und g geprüft
      und für Buchst. b, c, e und h ignoriert.
    * Zwingende Ablehnungssperren (`nein`): Ausnahme im Mitgliedstaat nicht vorgesehen,
      spezifische Voraussetzung (bei a/d/f/g) oder negative Auswirkung fehlt, **Emissionsklausel**
      greift (Buchst. a, d, f, g oder h bei Emissionsinformationen) oder das öffentliche
      Bekanntgabeinteresse überwiegt.
    * Zulässig (`ja`) nur, wenn alle positiven Voraussetzungen einschließlich der
      Einzelfallabwägung zugunsten des Verweigerungsinteresses geklärt sind und (bei Buchst. a, d,
      f, g, h) feststeht, dass keine Emissionsinformationen betroffen sind.
    * Andernfalls `offen`. -/
def ablehnungAbs2Zulaessig (k : AblehnungAbs2Kontext) : Ergebnis :=
  let spez : Option Bool :=
    match k.grund with
    | .vertraulichkeitBeratungen
    | .geschaeftsOderBetriebsgeheimnisse
    | .personenbezogeneDaten
    | .freiwilligUebermittelteInformationen => k.spezifischeVoraussetzungErfuellt
    | .internationaleBeziehungenSicherheitVerteidigung
    | .gerichtsUndUntersuchungsverfahren
    | .geistigesEigentum
    | .schutzVonUmweltbereichen => some true
  if k.msSiehtAusnahmeVor == some false ||
      spez == some false ||
      k.negativeAuswirkung == some false ||
      (emissionsklauselSperrt k.grund && k.betrifftEmissionenInUmwelt == some true) ||
      k.abwaegung == some .oeffentlichesInteresseUeberwiegt then .nein
  else if k.msSiehtAusnahmeVor == some true &&
      spez == some true &&
      k.negativeAuswirkung == some true &&
      (!emissionsklauselSperrt k.grund || k.betrifftEmissionenInUmwelt == some false) &&
      k.abwaegung == some .verweigerungsInteresseUeberwiegt then .ja
  else .offen

/-- Anwendungsbereich der Pflicht zum auszugsweisen Zugang nach Art. 4 Abs. 4. -/
inductive TrennungsAnwendungsfall where
  /-- Ausnahme nach Art. 4 Abs. 1 Buchst. a, b oder c (von Art. 4 Abs. 4 nicht erfasst). -/
  | abs1BuchstABC
  /-- Ausnahme nach Art. 4 Abs. 1 Buchst. d oder e. -/
  | abs1BuchstDOderE
  /-- Ausnahme nach Art. 4 Abs. 2 (Buchst. a bis h). -/
  | abs2
deriving DecidableEq, Repr

/-- Art. 4 Abs. 4: Besteht eine Pflicht, die nicht von der Ausnahme erfassten Teile der
    beantragten Umweltinformationen auszugsweise zugänglich zu machen?
    Nach dem Wortlaut gilt die Trennungs- und Teilzugangspflicht ausschließlich für Ausnahmen
    nach Abs. 1 Buchst. d und e sowie Abs. 2; für Abs. 1 Buchst. a, b oder c besteht keine
    Teilzugangspflicht nach Art. 4 Abs. 4 (`nein`). -/
def teilzugangPflicht (fall : TrennungsAnwendungsfall) (trennbar : Option Bool) : Ergebnis :=
  match fall with
  | .abs1BuchstABC => .nein
  | .abs1BuchstDOderE | .abs2 =>
    match trennbar with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Angaben zu einer Ablehnungsmitteilung nach Art. 4 Abs. 5. -/
structure AblehnungsMitteilung where
  mitteilungsZeitpunkt : VerstricheneFrist
  fristKontext : FristverlaengerungKontext
  fristLesart : FristverlaengerungLesart
  /-- Wurde der Antrag schriftlich gestellt oder hat der Antragsteller um schriftliche bzw.
      elektronische Mitteilung ersucht? -/
  antragSchriftlichOderErsucht : Bool
  /-- Erfolgte die Ablehnungsmitteilung in Schriftform oder auf elektronischem Wege? -/
  schriftlichOderElektronisch : Bool
  /-- Wurden die Gründe für die Verweigerung genannt? -/
  gruendeGenannt : Bool
  /-- Wurde der Antragsteller über das Beschwerdeverfahren nach Art. 6 unterrichtet? -/
  ueberBeschwerdeverfahrenArt6Unterrichtet : Bool
deriving DecidableEq, Repr

/-- Art. 4 Abs. 5: Entspricht die Mitteilung der (vollständigen oder teilweisen) Ablehnung den
    Form-, Frist-, Begründungs- und Belehrungsanforderungen? -/
def ablehnungsMitteilungKonform (m : AblehnungsMitteilung) : Bool :=
  antwortFristEingehalten m.mitteilungsZeitpunkt m.fristKontext m.fristLesart &&
  (!m.antragSchriftlichOderErsucht || m.schriftlichOderElektronisch) &&
  m.gruendeGenannt &&
  m.ueberBeschwerdeverfahrenArt6Unterrichtet

/-- Art der Informationsnutzung im Gebührenregime des Art. 5. -/
inductive ZugangsArtArt5 where
  /-- Art. 5 Abs. 1: Zugang zu öffentlichen Verzeichnissen oder Listen nach Art. 3 Abs. 5. -/
  | oeffentlichesVerzeichnisOderListe
  /-- Art. 5 Abs. 1: Einsichtnahme in die beantragten Informationen an Ort und Stelle. -/
  | einsichtnahmeVorOrt
  /-- Art. 5 Abs. 2: Bereitstellung von Umweltinformationen. -/
  | bereitstellung
deriving DecidableEq, Repr

/-- Lesart zur Rechtsfolge einer Gebührenerhebung ohne vorherige Veröffentlichung und
    Zugänglichmachung eines Gebührenverzeichnisses nach Art. 5 Abs. 3:
    * `strengeKoppelung`: Ohne veröffentlichtes und zugängliches Gebührenverzeichnis darf keine
      Gebühr erhoben werden (`nein`).
    * `verfahrensfehlerBeiFehlendemVerzeichnis`: Das Fehlen des Verzeichnisses verstößt gegen
      Art. 5 Abs. 3; ob dies die konkrete Gebührenforderung im nationalen Recht nichtig macht,
      bleibt `offen`. -/
inductive GebuehrenverzeichnisLesart where
  | strengeKoppelung
  | verfahrensfehlerBeiFehlendemVerzeichnis
deriving DecidableEq, Repr

/-- Art. 5 Abs. 1 bis 3: Ist die Erhebung (bzw. Nichterhebung) einer Gebühr richtlinienkonform?
    * Keine Gebühr (`gebuehrErhoben = false`): stets zulässig (`ja`).
    * Öffentliche Verzeichnisse/Listen und Einsichtnahme vor Ort (Abs. 1): stets gebührenfrei
      (`gebuehrErhoben = true` → `nein`).
    * Bereitstellung (Abs. 2 und 3): unzulässig bei unangemessener Höhe (`hoeheAngemessen =
      some false` → `nein`); bei fehlendem Gebührenverzeichnis nach `GebuehrenverzeichnisLesart`;
      zulässig (`ja`), wenn angemessene Höhe und Verzeichnis feststehen; sonst `offen`. -/
def gebuehrZulaessig (art : ZugangsArtArt5) (gebuehrErhoben : Bool)
    (hoeheAngemessen : Option Bool)
    (verzeichnisVeroeffentlichtUndZugaenglich : Option Bool)
    (lesart : GebuehrenverzeichnisLesart) : Ergebnis :=
  if !gebuehrErhoben then .ja
  else match art with
    | .oeffentlichesVerzeichnisOderListe => .nein
    | .einsichtnahmeVorOrt => .nein
    | .bereitstellung =>
      if hoeheAngemessen == some false then .nein
      else match verzeichnisVeroeffentlichtUndZugaenglich with
        | some false =>
          match lesart with
          | .strengeKoppelung => .nein
          | .verfahrensfehlerBeiFehlendemVerzeichnis => .offen
        | some true =>
          match hoeheAngemessen with
          | some true => .ja
          | _ => .offen
        | none => .offen

/-- Kostenstufe des verwaltungsrechtlichen Überprüfungsverfahrens nach Art. 6 Abs. 1 Satz 2. -/
inductive KostenstufeArt6 where
  | keineKosten
  | geringeKosten
  | hoheKosten
deriving DecidableEq, Repr

/-- Art. 6 Abs. 1: Erfüllt die erste Stufe (Verwaltungsüberprüfung durch Behörde oder
    unabhängige/unparteiische Stelle) die zwingenden Anforderungen der Richtlinie (Zugang,
    Zügigkeit, keine oder nur geringe Kosten)? -/
def verwaltungsueberpruefungKonform (zugaenglich zuegig : Option Bool)
    (kosten : KostenstufeArt6) : Ergebnis :=
  if zugaenglich == some false || zuegig == some false || kosten == .hoheKosten then .nein
  else if zugaenglich == some true && zuegig == some true then .ja
  else .offen

/-- Art. 6 Abs. 1 und 2 i. V. m. Art. 10 UAbs. 1 und Art. 12: Steht dem Antragsteller der
    unionsrechtlich vorgeschriebene zweistufige Rechtsschutz (Verwaltungsüberprüfung nach Abs. 1
    NEBEN gerichtlicher bzw. unabhängiger Überprüfung nach Abs. 2) zur Verfügung? -/
def rechtsschutzZweistufigAnspruch (datum : DatumZahl) (umgesetzt : Option Bool)
    (stufe1Verwaltungsweg : Ergebnis)
    (stufe2GerichtOderUnabhaengigeStelle : Bool) : Ergebnis :=
  let rahmen := richtlinienRahmenAnwendbar datum umgesetzt
  let stufe2 : Ergebnis := if stufe2GerichtOderUnabhaengigeStelle then .ja else .nein
  ergebnisUnd rahmen (ergebnisUnd stufe1Verwaltungsweg stufe2)

/-- Art. 6 Abs. 2 Satz 2: Besteht ein Rechtsbehelf für durch die Offenlegung belastete Dritte?
    Die Richtlinie räumt den Mitgliedstaaten insoweit eine Option ein („können des Weiteren
    vorsehen“); maßgeblich ist daher das nationale Recht (`none` → `offen`). -/
def drittRechtsbehelfNachArt6Abs2 (msSiehtDrittRechtsbehelfVor : Option Bool) : Ergebnis :=
  match msSiehtDrittRechtsbehelfVor with
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Art. 6 Abs. 3: Entspricht eine endgültige Entscheidung nach Art. 6 Abs. 2 den Anforderungen an
    Verbindlichkeit für die Behörde und schriftliche Begründung (zumindest bei Ablehnung des
    Zugangs)? -/
def entscheidungArt6Abs3Konform
    (fuerBehoerdeVerbindlich zugangAbgelehnt schriftlichBegruendet : Bool) : Bool :=
  fuerBehoerdeVerbindlich && (!zugangAbgelehnt || schriftlichBegruendet)

-- Substantielle Sätze zu Emissionsklausel, Abwägung, Gebühren und Rechtsschutz --

/-- Art. 4 Abs. 2 UAbs. 2 Satz 3 (Emissionsklausel): Bei jedem gesperrten Ablehnungsgrund
    (Buchst. a, d, f, g, h) ist die Ablehnung von Informationen über Emissionen in die Umwelt
    unabhängig von nationaler Umsetzung, spezifischer Voraussetzung, negativen Auswirkungen und
    Abwägung stets unzulässig. -/
theorem emissionsklausel_sperrt_ablehnung_immer (g : AblehnungsgrundAbs2)
    (hg : emissionsklauselSperrt g = true)
    (ms spez neg : Option Bool) (abw : Option AbwaegungsErgebnis) :
    ablehnungAbs2Zulaessig ⟨g, ms, spez, neg, some true, abw⟩ = .nein := by
  simp [ablehnungAbs2Zulaessig, hg]

/-- Art. 4 Abs. 2 Buchst. b, c, e und h enthalten keine tatbestandsspezifische Zusatzvoraussetzung:
    `spezifischeVoraussetzungErfuellt` hat für diese Gründe keinen Einfluss auf die Zulässigkeit
    der Ablehnung. -/
theorem spezifische_voraussetzung_fuer_b_c_e_h_unerheblich (g : AblehnungsgrundAbs2)
    (hg : g = .internationaleBeziehungenSicherheitVerteidigung ∨
      g = .gerichtsUndUntersuchungsverfahren ∨
      g = .geistigesEigentum ∨
      g = .schutzVonUmweltbereichen)
    (ms spez1 spez2 neg em : Option Bool) (abw : Option AbwaegungsErgebnis) :
    ablehnungAbs2Zulaessig ⟨g, ms, spez1, neg, em, abw⟩ =
    ablehnungAbs2Zulaessig ⟨g, ms, spez2, neg, em, abw⟩ := by
  rcases hg with rfl | rfl | rfl | rfl <;> rfl

/-- Art. 4 Abs. 2 UAbs. 2 Satz 1–2: Ohne geklärte Einzelfallabwägung (`abwaegung = none`) darf
    eine Ablehnung nach Art. 4 Abs. 2 niemals mit `ja` bejaht werden. -/
theorem offene_abwaegung_nie_ja (g : AblehnungsgrundAbs2)
    (ms spez neg em : Option Bool) :
    ablehnungAbs2Zulaessig ⟨g, ms, spez, neg, em, none⟩ ≠ .ja := by
  cases g <;> simp only [ablehnungAbs2Zulaessig] <;> split <;> simp

/-- Art. 4 Abs. 2 UAbs. 2 Satz 2: Überwiegt im Einzelfall das öffentliche Interesse an der
    Bekanntgabe, ist die Ablehnung nach Art. 4 Abs. 2 stets unzulässig (`nein`). -/
theorem oeffentliches_interesse_sperrt_ablehnung (g : AblehnungsgrundAbs2)
    (ms spez neg em : Option Bool) :
    ablehnungAbs2Zulaessig ⟨g, ms, spez, neg, em, some .oeffentlichesInteresseUeberwiegt⟩ = .nein := by
  simp [ablehnungAbs2Zulaessig]

/-- Art. 5 Abs. 1: Für öffentliche Verzeichnisse/Listen und die Einsichtnahme vor Ort ist eine
    Gebührenerhebung unabhängig von Höhe, Gebührenverzeichnis und Lesart stets unzulässig. -/
theorem art5_abs1_immer_gebuehrenfrei (art : ZugangsArtArt5)
    (hart : art = .oeffentlichesVerzeichnisOderListe ∨ art = .einsichtnahmeVorOrt)
    (angem verz : Option Bool) (l : GebuehrenverzeichnisLesart) :
    gebuehrZulaessig art true angem verz l = .nein := by
  rcases hart with rfl | rfl <;> rfl

/-- Art. 6 Abs. 1 und 2: Fehlt die zweite (gerichtliche bzw. unabhängige) Überprüfungsstufe, ist
    der zweistufige Rechtsschutz nach Art. 6 unabhängig von der Verwaltungsstufe nicht gewahrt. -/
theorem rechtsschutz_ohne_stufe2_nie_erfuellt (datum : DatumZahl) (umgesetzt : Option Bool)
    (stufe1 : Ergebnis) :
    rechtsschutzZweistufigAnspruch datum umgesetzt stufe1 false = .nein := by
  unfold rechtsschutzZweistufigAnspruch
  cases richtlinienRahmenAnwendbar datum umgesetzt <;> cases stufe1 <;> rfl

-- Zweiseitige Schwellen- und Grenzsätze zu Emissionsklausel, Art. 4, 5 und 6 --

/-- Vollständige Abgrenzung aller acht Ablehnungsgründe nach Art. 4 Abs. 2 Buchst. a bis h unter
    der Emissionsklausel (a, d, f, g, h gesperrt vs. b, c, e weiterhin zulässig bei geklärter
    Abwägung) sowie Abgrenzung der spezifischen Zusatzvoraussetzungen (nur bei a, d, f, g geprüft;
    bei b, c, e, h ignoriert). -/
theorem emissionsklausel_alle_acht_gruende :
    let pruefe (g : AblehnungsgrundAbs2) (spez em : Option Bool) :=
      ablehnungAbs2Zulaessig ⟨g, some true, spez, some true, em,
        some .verweigerungsInteresseUeberwiegt⟩
    -- Buchst. a, d, f, g, h: bei Emissionsinformationen gesperrt (.nein), ohne Emissionen (.ja),
    -- bei ungeklärter Emissionseigenschaft (.offen)
    pruefe .vertraulichkeitBeratungen (some true) (some true) = .nein ∧
    pruefe .geschaeftsOderBetriebsgeheimnisse (some true) (some true) = .nein ∧
    pruefe .personenbezogeneDaten (some true) (some true) = .nein ∧
    pruefe .freiwilligUebermittelteInformationen (some true) (some true) = .nein ∧
    pruefe .schutzVonUmweltbereichen none (some true) = .nein ∧
    pruefe .geschaeftsOderBetriebsgeheimnisse (some true) (some false) = .ja ∧
    pruefe .geschaeftsOderBetriebsgeheimnisse (some true) none = .offen ∧
    -- Spezifische Zusatzvoraussetzungen greifen bei a/d/f/g (some false → .nein, none → .offen)
    pruefe .vertraulichkeitBeratungen (some false) (some false) = .nein ∧
    pruefe .vertraulichkeitBeratungen none (some false) = .offen ∧
    pruefe .geschaeftsOderBetriebsgeheimnisse (some false) (some false) = .nein ∧
    pruefe .personenbezogeneDaten none (some false) = .offen ∧
    pruefe .freiwilligUebermittelteInformationen (some false) (some false) = .nein ∧
    -- Buchst. b, c, e, h: spezifische Voraussetzung wird ignoriert (auch none / some false → .ja)
    pruefe .internationaleBeziehungenSicherheitVerteidigung none (some true) = .ja ∧
    pruefe .gerichtsUndUntersuchungsverfahren (some false) (some true) = .ja ∧
    pruefe .geistigesEigentum none (some true) = .ja ∧
    pruefe .schutzVonUmweltbereichen (some false) (some false) = .ja ∧
    -- Ohne geklärte Abwägung bleibt auch Buchst. b offen
    ablehnungAbs2Zulaessig ⟨.internationaleBeziehungenSicherheitVerteidigung, some true, none,
      some true, some true, none⟩ = .offen := by
  decide

/-- Zweiseitige Frist-, Form- und Pflichtgrenzen für Art. 4 Abs. 1, Abs. 4 und Abs. 5. -/
theorem ablehnung_art4_abs1_abs4_abs5_grenzen :
    let normal : FristverlaengerungKontext := ⟨false, false, false, false, none⟩
    let komplexGueltig : FristverlaengerungKontext := ⟨true, true, true, true, some ⟨1, 0⟩⟩
    -- Art. 4 Abs. 1 Buchst. c verlangt vorherige Präzisierung nach Art. 3 Abs. 3 (none → .offen)
    ablehnungAbs1Zulaessig ⟨.zuAllgemeinFormuliert, some true, some true, some false,
      some .verweigerungsInteresseUeberwiegt⟩ = .nein ∧
    ablehnungAbs1Zulaessig ⟨.zuAllgemeinFormuliert, some true, some true, none,
      some .verweigerungsInteresseUeberwiegt⟩ = .offen ∧
    ablehnungAbs1Zulaessig ⟨.zuAllgemeinFormuliert, some true, some true, some true,
      some .verweigerungsInteresseUeberwiegt⟩ = .ja ∧
    -- Bei anderen Gründen (z. B. Buchst. e und a) ist praezisierungNachArt3Abs3Erfolgt unerheblich
    ablehnungAbs1Zulaessig ⟨.interneMitteilungen, some true, some true, none, none⟩ = .offen ∧
    ablehnungAbs1Zulaessig ⟨.interneMitteilungen, some true, some true, none,
      some .oeffentlichesInteresseUeberwiegt⟩ = .nein ∧
    ablehnungAbs1Zulaessig ⟨.nichtVorhandenOderBereitgehalten, some true, some true, none,
      none⟩ = .ja ∧
    -- Art. 4 Abs. 1 Buchst. a Satz 2 & UAbs. 2
    weiterleitungsOderHinweisPflichtErfuellt true false false = false ∧
    weiterleitungsOderHinweisPflichtErfuellt true true false = true ∧
    weiterleitungsOderHinweisPflichtErfuellt true false true = true ∧
    benennungsPflichtAbs1UAbs2Erfuellt true true false = false ∧
    benennungsPflichtAbs1UAbs2Erfuellt true true true = true ∧
    -- Art. 4 Abs. 4: Teilzugang (nur für Abs. 1 Buchst. d/e und Abs. 2; nicht für Abs. 1 Buchst. a–c)
    teilzugangPflicht .abs2 (some true) = .ja ∧
    teilzugangPflicht .abs1BuchstDOderE (some false) = .nein ∧
    teilzugangPflicht .abs2 none = .offen ∧
    teilzugangPflicht .abs1BuchstABC (some true) = .nein ∧
    teilzugangPflicht .abs1BuchstABC none = .nein ∧
    -- Art. 4 Abs. 5: zweiseitige Fristgrenzen (1 Monat und 2 Monate) sowie Form & Belehrung
    ablehnungsMitteilungKonform ⟨⟨0, 29⟩, normal, .strengeFristbindung, true, true, true, true⟩ = true ∧
    ablehnungsMitteilungKonform ⟨⟨1, 0⟩, normal, .strengeFristbindung, true, true, true, true⟩ = true ∧
    ablehnungsMitteilungKonform ⟨⟨1, 1⟩, normal, .strengeFristbindung, true, true, true, true⟩ = false ∧
    ablehnungsMitteilungKonform ⟨⟨1, 29⟩, komplexGueltig, .strengeFristbindung, true, true, true, true⟩ = true ∧
    ablehnungsMitteilungKonform ⟨⟨2, 0⟩, komplexGueltig, .strengeFristbindung, true, true, true, true⟩ = true ∧
    ablehnungsMitteilungKonform ⟨⟨2, 1⟩, komplexGueltig, .strengeFristbindung, true, true, true, true⟩ = false ∧
    ablehnungsMitteilungKonform ⟨⟨1, 0⟩, normal, .strengeFristbindung, true, false, true, true⟩ = false ∧
    ablehnungsMitteilungKonform ⟨⟨1, 0⟩, normal, .strengeFristbindung, false, false, true, true⟩ = true ∧
    ablehnungsMitteilungKonform ⟨⟨1, 0⟩, normal, .strengeFristbindung, true, true, false, true⟩ = false ∧
    ablehnungsMitteilungKonform ⟨⟨1, 0⟩, normal, .strengeFristbindung, true, true, true, false⟩ = false := by
  decide

-- Definitionssätze zu Art. 5 (Gebühren) und Art. 6 (Rechtsschutz) --

theorem gebuehren_art5_definition :
    gebuehrZulaessig .einsichtnahmeVorOrt false none none .strengeKoppelung = .ja ∧
    gebuehrZulaessig .einsichtnahmeVorOrt true (some true) (some true) .strengeKoppelung = .nein ∧
    gebuehrZulaessig .oeffentlichesVerzeichnisOderListe true (some true) (some true)
      .strengeKoppelung = .nein ∧
    gebuehrZulaessig .bereitstellung true (some true) (some true) .strengeKoppelung = .ja ∧
    gebuehrZulaessig .bereitstellung true (some false) (some true) .strengeKoppelung = .nein ∧
    gebuehrZulaessig .bereitstellung true none (some true) .strengeKoppelung = .offen ∧
    gebuehrZulaessig .bereitstellung true (some true) (some false) .strengeKoppelung = .nein ∧
    gebuehrZulaessig .bereitstellung true (some true) (some false)
      .verfahrensfehlerBeiFehlendemVerzeichnis = .offen ∧
    gebuehrZulaessig .bereitstellung true (some true) none .strengeKoppelung = .offen := by
  decide

theorem rechtsschutz_art6_definition :
    verwaltungsueberpruefungKonform (some true) (some true) .keineKosten = .ja ∧
    verwaltungsueberpruefungKonform (some true) (some true) .geringeKosten = .ja ∧
    verwaltungsueberpruefungKonform (some true) (some true) .hoheKosten = .nein ∧
    verwaltungsueberpruefungKonform (some true) none .keineKosten = .offen ∧
    verwaltungsueberpruefungKonform (some false) (some true) .keineKosten = .nein ∧
    rechtsschutzZweistufigAnspruch 20030213 (some true) .ja true = .nein ∧
    rechtsschutzZweistufigAnspruch 20050214 (some true) .ja true = .ja ∧
    rechtsschutzZweistufigAnspruch 20050213 (some false) .ja true = .nein ∧
    rechtsschutzZweistufigAnspruch 20050214 (some false) .ja true = .offen ∧
    drittRechtsbehelfNachArt6Abs2 (some true) = .ja ∧
    drittRechtsbehelfNachArt6Abs2 (some false) = .nein ∧
    drittRechtsbehelfNachArt6Abs2 none = .offen ∧
    entscheidungArt6Abs3Konform true true true = true ∧
    entscheidungArt6Abs3Konform true true false = false ∧
    entscheidungArt6Abs3Konform true false false = true ∧
    entscheidungArt6Abs3Konform false false true = false := by
  decide

end EuLawLean.Umweltinfo
