import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# Brüssel-Ia-Verordnung: Sachlicher Anwendungsbereich, allgemeine und besondere Gerichtsstände (Art. 1, 4–8, 63 VO (EU) Nr. 1215/2012)

Fassung: Konsolidierte Fassung vom 26. 2. 2015 (`02012R1215-20150226`, inkl. Änderungen durch
VO (EU) Nr. 542/2014 und DelVO (EU) 2015/281 sowie Berichtigung ABl. L 264 vom 30. 9. 2016, S. 43)
der Verordnung (EU) Nr. 1215/2012 des Europäischen Parlaments und des Rates vom 12. Dezember 2012
über die gerichtliche Zuständigkeit und die Anerkennung und Vollstreckung von Entscheidungen in
Zivil- und Handelssachen (Neufassung); Erstfassung im Amtsblatt ABl. L 351 vom 20. 12. 2012, S. 1
(`32012R1215`) ausschließlich für wörtliche Zitate aus den Erwägungsgründen (ErwG 12, 14, 16).

Modelliert:
* Art. 1 Abs. 1 und Abs. 2 Buchst. a bis f sowie ErwG 12: sachlicher Anwendungsbereich
  (Zivil- und Handelssachen unabhängig von der Art der Gerichtsbarkeit; Ausschluss von Steuer-,
  Zoll-, Verwaltungsrecht und „acta iure imperii“), alle sechs Bereichsausnahmen nach Abs. 2
  Buchst. a bis f — insbesondere die Schiedsgerichtsbarkeitsausnahme (Buchst. d) samt differenzierter
  Abgrenzung nach ErwG 12 (Schiedsverfahren/Nebenverfahren und Vorfragenentscheidungen über die
  Schiedsvereinbarung ausgeschlossen vs. anschließendes Hauptsache-Sachurteil anerkennungsfähig).
* Art. 4 bis 6 und Art. 63 Abs. 1 sowie ErwG 14: allgemeiner Gerichtsstand am Wohnsitz des
  Beklagten ohne Rücksicht auf die Staatsangehörigkeit (Art. 4), Ausschluss nicht in den
  Abschnitten 2 bis 7 genannter sowie exorbitanter nationaler Gerichtsstände gegenüber
  Mitgliedstaats-Beklagten (Art. 5), dreifacher alternativer Wohnsitz juristischer Personen
  (satzungsmäßiger Sitz, Hauptverwaltung oder Hauptniederlassung nach Art. 63 Abs. 1 — im
  Gegensatz zur alleinigen Hauptverwaltung in Art. 19 Abs. 1 Rom I / Art. 23 Abs. 1 Rom II)
  sowie Drittstaatsbeklagten-Regime (Art. 6 Abs. 1) mit den vier ausdrücklichen Vorbehalten
  Art. 18 Abs. 1, Art. 21 Abs. 2, Art. 24 und Art. 25 (einschließlich der Auslassung von
  Versicherungssachen, Art. 26 und Art. 71b Nr. 2 im Wortlaut des Art. 6 Abs. 1) sowie
  Gleichstellung im Wohnsitz-Mitgliedstaat bei exorbitanten Gerichtsständen (Art. 6 Abs. 2).
* Art. 7 Nr. 1 Buchst. a bis c: besonderer Gerichtsstand des Erfüllungsorts — autonome Bestimmung
  für den Verkauf beweglicher Sachen (Lieferort in einem Mitgliedstaat) und die Erbringung von
  Dienstleistungen (Erbringungsort in einem Mitgliedstaat) nach Buchst. b sowie Rückfall auf die
  streitige Einzelverpflichtung nach Buchst. a über Buchst. c bei sonstigen Verträgen,
  abweichender Vereinbarung oder Liefer- bzw. Erbringungsort in einem Drittstaat.
* Art. 7 Nr. 2 und ErwG 16: besonderer Gerichtsstand der unerlaubten Handlung (Handlungs- vs.
  Erfolgsort) mit explizitem Lesartenvergleich `LesartDeliktsort` (bloßer Wortlaut vs.
  *Bier*/*Shevill*/*Pinckney*/*Hejduk* Ubiquitäts- und Mosaikprinzip vs. *eDate*/*Bolagsupplysningen*
  Interessenschwerpunkt und Unteilbarkeit von Berichtigungs- und Löschungsanträgen spezifisch bei
  Online-Persönlichkeitsrechtsverletzungen, bei fortgeltender Mosaikbeschränkung für Print- und
  Immaterialgüterrechts-Streudelikte).
* Art. 7 Nr. 5: Gerichtsstand der Zweigniederlassung, Agentur oder sonstigen Niederlassung für
  Streitigkeiten aus deren Betrieb.
* Art. 8 Nr. 1: Gerichtsstand der Streitgenossenschaft (Ankerbeklagter am Forum-Wohnsitz und enge
  Beziehung zur Vermeidung widersprechender Entscheidungen).

Hinweis zur Sonderstellung Dänemarks: Nach geltendem Recht gelten die Bestimmungen der
VO (EU) Nr. 1215/2012 seit dem 10. 1. 2015 im Verhältnis zu Dänemark völkervertraglich über Art. 3
Abs. 2 des Parallelabkommens EU–Dänemark von 2005 (Beschluss 2006/325/EG) i. V. m. der dänischen
Notifikation vom 20. 12. 2012 (ABl. L 79 vom 21. 3. 2013, S. 4; vertieft in
`RechtshaengigkeitUndAnerkennung.lean`). `istMitgliedstaatBruesselIa` erfasst daher alle 27
EU-Mitgliedstaaten einschließlich `.DK`.

Lesarten:
* `LesartSchiedsHauptsache` zu Art. 1 Abs. 2 Buchst. d i. V. m. ErwG 12 Abs. 3:
  - `erwg12HauptsacheAnerkennungsfaehig` (**herrschende Auslegung** nach ErwG 12 Abs. 3): Hat ein
    Gericht eines Mitgliedstaats eine Schiedsvereinbarung als unwirksam angesehen und anschließend
    in der Hauptsache entschieden, unterliegt das Hauptsache-Sachurteil den Anerkennungsregeln
    der Verordnung (unbeschadet des New Yorker Übereinkommens von 1958, Art. 73 Abs. 2).
  - `strengerWortlautAusschluss`: streng isolierte Lesart des Art. 1 Abs. 2 Buchst. d, wonach
    jeder Streit mit Schiedsbezug aus der Verordnung ausscheidet.
* `LesartArt26Drittstaat` zu Art. 6 Abs. 1 i. V. m. Art. 26 (rügelose Einlassung eines
  Drittstaatsbeklagten — im Schrifttum **strittig**, da Art. 6 Abs. 1 nur Art. 18 Abs. 1, Art. 21
  Abs. 2, Art. 24 und Art. 25, nicht aber Art. 26 nennt):
  - `wortlautArt6Abs1`: strenger Wortlaut des Art. 6 Abs. 1 (Rückgriff auf nationales Recht).
  - `systematischWohnsitzunabhaengig`: systematisch-teleologische Erstreckung in Parallele zu
    Art. 25 (wohnsitzunabhängige Geltung des Art. 26).
* `LesartDeliktsort` zu Art. 7 Nr. 2 (Wortlaut vs. EuGH-Rechtsprechung):
  - `nurWortlaut`: prüft nur, ob das schädigende Ereignis eindeutig an einem einzigen Ort
    lokalisiert ist; fallen Handlungs-, Erfolgs- und Interessenschwerpunkt auseinander, bleibt die
    Auswahl im unkodifizierten Wortlaut ehrlich `.offen`.
  - `bierUbiquitaetMosaik`: EuGH *Bier* (Rs. 21/76), *Shevill* (Rs. C-68/93) sowie *Pinckney*
    (Rs. C-170/12) / *Hejduk* (Rs. C-441/13) — Handlungsort für den Gesamtschaden; unmittelbarer
    Erfolgsort bei klassischen Distanzdelikten für den vollen Schaden, bei Streudelikten (Print-
    Ehrverletzungen, Immaterialgüterrecht sowie Online-Persönlichkeitsrechte) jedoch nur für den
    lokalen Teilschaden (Mosaikprinzip), ohne eigenständigen Interessenschwerpunkt.
  - `eDateBolagsupplysningen` (**geltende EuGH-Rechtsprechung**): Belässt es für klassische
    Distanzdelikte bei *Bier* und für Print-Ehrverletzungen (*Shevill*) sowie Streudelikte im
    Immaterialgüterrecht (*Pinckney*/*Hejduk*) bei der Mosaikbeschränkung am Erfolgsort ohne
    Interessenschwerpunkt; erweitert jedoch spezifisch für **Online-Persönlichkeitsrechtsverletzungen**
    (verb. Rs. C-509/09 u. C-161/10 *eDate/Martinez* sowie Rs. C-194/16 *Bolagsupplysningen*) die
    volle Zuständigkeit auf den Mittelpunkt der Interessen (natürlicher wie juristischer Personen)
    für Gesamtschaden sowie unteilbare Löschungs- und Berichtigungsanträge, während ein bloßer
    Abrufort weiterhin nur den lokalen Teilschaden (Mosaik) trägt.

Nicht modelliert:
* Bestimmung des Wohnsitzes natürlicher Personen nach dem jeweiligen nationalen Recht (Art. 62)
  und Sitz von Trusts nach dem IPR des Forums (Art. 63 Abs. 3) — der Wohnsitzstaat wird als
  Eingabe übergeben.
* Weitere besondere Gerichtsstände in Art. 7 Nr. 3 (Adhäsionsverfahren), Nr. 4 (Kulturgüter mit
  Verweis auf die aufgehobene RL 93/7/EWG), Nr. 6 (Trust), Nr. 7 (Berge- und Hilfslohn), Art. 8
  Nr. 2–4 (Gewährleistung/Intervention, Widerklage, Vertrags- und Immobilienverbindung) und Art. 9
  (Seeschifffahrts-Haftungsbeschränkung).
* Versicherungssachen (Kap. II Abschnitt 3, Art. 10–16) im Detail (werden in
  `SchutzUndAusschliesslich.lean` und `RechtshaengigkeitUndAnerkennung.lean` bei Art. 25 Abs. 4,
  Art. 26 Abs. 2, Art. 31 Abs. 4 und Art. 45 Abs. 1 Buchst. e berücksichtigt).
* Einstweilige Maßnahmen (Art. 35) sowie Sonderregeln für gemeinsame Gerichte (EPG,
  Benelux-Gerichtshof, Art. 71a–71d) und vorrangige Übereinkommen (Art. 67–73, insb. Lugano 2007).
* Das Vereinigte Königreich ist im Stand der 27 EU-Mitgliedstaaten (2026) nach dem Brexit Drittstaat
  (`.drittstaat "UK"`), auch wenn Art. 51 Abs. 2 und Art. 63 Abs. 2 es im Konsolidierungsstand
  2015 noch erwähnen.
-/

namespace EuLawLean.BruesselIa

open EuLawLean

/-- Verordnung (EU) Nr. 1215/2012 (Brüssel-Ia-Verordnung). -/
def bruesselIaVO : Rechtsakt where
  celex := "02012R1215-20150226"
  kurz := "Brüssel-Ia-VO"
  titel := "Verordnung (EU) Nr. 1215/2012 über die gerichtliche Zuständigkeit und die Anerkennung und Vollstreckung von Entscheidungen in Zivil- und Handelssachen (Neufassung)"
  fassung := "Konsolidierte Fassung vom 26. 2. 2015 (02012R1215-20150226, inkl. VO (EU) Nr. 542/2014, DelVO (EU) 2015/281 und Berichtigung ABl. L 264/43); Erwägungsgründe aus Erstfassung 32012R1215"

/-- Kalenderstichtag als JJJJMMTT-Zahl für Stichtagsvergleiche innerhalb des Brüssel-Ia-Pakets
    (bewusst lokal belassen, ohne `Grundlagen/` zu ändern). -/
abbrev DatumZahl := Nat

/-- Ein Staat im internationalen Zivilverfahrensrecht: entweder einer der 27 EU-Mitgliedstaaten
    oder ein Drittstaat (z. B. `"CH"`, `"US"`, `"UK"`). -/
inductive Staat where
  | mitgliedstaat (m : Mitgliedstaat)
  | drittstaat (code : String)
deriving DecidableEq, Repr

/-- Prüft, ob ein Staat als Mitgliedstaat im Sinne des geltenden Brüssel-Ia-Regimes gilt.
    Nach geltendem Recht umfasst dies alle 27 EU-Mitgliedstaaten einschließlich Dänemarks
    (völkervertragliche Geltung seit 10. 1. 2015 kraft Art. 3 Abs. 2 des Parallelabkommens
    EU–Dänemark von 2005, Beschluss 2006/325/EG, i. V. m. der dänischen Notifikation vom
    20. 12. 2012, ABl. L 79 vom 21. 3. 2013, S. 4). -/
def istMitgliedstaatBruesselIa : Staat → Bool
  | .mitgliedstaat _ => true
  | .drittstaat _ => false

/-! ## Wörtliche Zitate (`02012R1215-20150226` für Artikel, `32012R1215` für Erwägungsgründe) -/

def erwg12_abs1 : Zitat := zitat "32012R1215" "ErwG 12"
  "Diese Verordnung sollte nicht für die Schiedsgerichtsbarkeit gelten. Sie sollte die Gerichte \
  eines Mitgliedstaats nicht daran hindern, die Parteien gemäß dem einzelstaatlichen Recht an die \
  Schiedsgerichtsbarkeit zu verweisen, das Verfahren auszusetzen oder einzustellen oder zu prüfen, \
  ob die Schiedsvereinbarung hinfällig, unwirksam oder nicht erfüllbar ist, wenn sie wegen eines \
  Streitgegenstands angerufen werden, hinsichtlich dessen die Parteien eine Schiedsvereinbarung \
  getroffen haben."

def erwg12_abs2 : Zitat := zitat "32012R1215" "ErwG 12"
  "Entscheidet ein Gericht eines Mitgliedstaats, ob eine Schiedsvereinbarung hinfällig, unwirksam \
  oder nicht erfüllbar ist, so sollte diese Entscheidung ungeachtet dessen, ob das Gericht darüber \
  in der Hauptsache oder als Vorfrage entschieden hat, nicht den Vorschriften dieser Verordnung \
  über die Anerkennung und Vollstreckung unterliegen."

def erwg12_abs3 : Zitat := zitat "32012R1215" "ErwG 12"
  "Hat hingegen ein nach dieser Verordnung oder nach einzelstaatlichem Recht zuständiges Gericht \
  eines Mitgliedstaats festgestellt, dass eine Schiedsvereinbarung hinfällig, unwirksam oder nicht \
  erfüllbar ist, so sollte die Entscheidung des Gerichts in der Hauptsache dennoch gemäß dieser \
  Verordnung anerkannt oder vollstreckt werden können."

def erwg12_abs4 : Zitat := zitat "32012R1215" "ErwG 12"
  "Diese Verordnung sollte nicht für Klagen oder Nebenverfahren insbesondere im Zusammenhang mit \
  der Bildung eines Schiedsgerichts, den Befugnissen von Schiedsrichtern, der Durchführung eines \
  Schiedsverfahrens oder sonstigen Aspekten eines solchen Verfahrens oder für eine Klage oder eine \
  Entscheidung in Bezug auf die Aufhebung, die Überprüfung, die Anfechtung, die Anerkennung oder \
  die Vollstreckung eines Schiedsspruchs gelten."

def erwg14 : Zitat := zitat "32012R1215" "ErwG 14"
  "Beklagte ohne Wohnsitz in einem Mitgliedstaat sollten im Allgemeinen den einzelstaatlichen \
  Zuständigkeitsvorschriften unterliegen, die im Hoheitsgebiet des Mitgliedstaats gelten, in dem \
  sich das angerufene Gericht befindet. Allerdings sollten einige Zuständigkeitsvorschriften in \
  dieser Verordnung unabhängig vom Wohnsitz des Beklagten gelten, um den Schutz der Verbraucher \
  und der Arbeitnehmer zu gewährleisten, um die Zuständigkeit der Gerichte der Mitgliedstaaten in \
  Fällen zu schützen, in denen sie ausschließlich zuständig sind, und um die Parteiautonomie zu \
  achten."

def erwg16 : Zitat := zitat "32012R1215" "ErwG 16"
  "Das Erfordernis der engen Verbindung soll Rechtssicherheit schaffen und verhindern, dass die \
  Gegenpartei vor einem Gericht eines Mitgliedstaats verklagt werden kann, mit dem sie \
  vernünftigerweise nicht rechnen konnte. Dies ist besonders wichtig bei Rechtsstreitigkeiten, die \
  außervertragliche Schuldverhältnisse infolge der Verletzung der Privatsphäre oder der \
  Persönlichkeitsrechte einschließlich Verleumdung betreffen."

def art1_1 : Zitat := zitat "02012R1215-20150226" "Art. 1 Abs. 1"
  "Diese Verordnung ist in Zivil- und Handelssachen anzuwenden, ohne dass es auf die Art der \
  Gerichtsbarkeit ankommt. Sie gilt insbesondere nicht für Steuer- und Zollsachen sowie \
  verwaltungsrechtliche Angelegenheiten oder die Haftung des Staates für Handlungen oder \
  Unterlassungen im Rahmen der Ausübung hoheitlicher Rechte (acta iure imperii)."

def art1_2_a : Zitat := zitat "02012R1215-20150226" "Art. 1 Abs. 2 Buchst. a"
  "den Personenstand, die Rechts- und Handlungsfähigkeit sowie die gesetzliche Vertretung von \
  natürlichen Personen, die ehelichen Güterstände oder Güterstände aufgrund von Verhältnissen, \
  die nach dem auf diese Verhältnisse anzuwendenden Recht mit der Ehe vergleichbare Wirkungen \
  entfalten,"

def art1_2_b : Zitat := zitat "02012R1215-20150226" "Art. 1 Abs. 2 Buchst. b"
  "Konkurse, Vergleiche und ähnliche Verfahren,"

def art1_2_c : Zitat := zitat "02012R1215-20150226" "Art. 1 Abs. 2 Buchst. c"
  "die soziale Sicherheit,"

def art1_2_d : Zitat := zitat "02012R1215-20150226" "Art. 1 Abs. 2 Buchst. d"
  "die Schiedsgerichtsbarkeit,"

def art1_2_e : Zitat := zitat "02012R1215-20150226" "Art. 1 Abs. 2 Buchst. e"
  "Unterhaltspflichten, die auf einem Familien-, Verwandtschafts- oder eherechtlichen Verhältnis \
  oder auf Schwägerschaft beruhen,"

def art1_2_f : Zitat := zitat "02012R1215-20150226" "Art. 1 Abs. 2 Buchst. f"
  "das Gebiet des Testaments- und Erbrechts, einschließlich Unterhaltspflichten, die mit dem Tod \
  entstehen."

def art4_1 : Zitat := zitat "02012R1215-20150226" "Art. 4 Abs. 1"
  "Vorbehaltlich der Vorschriften dieser Verordnung sind Personen, die ihren Wohnsitz im \
  Hoheitsgebiet eines Mitgliedstaats haben, ohne Rücksicht auf ihre Staatsangehörigkeit vor den \
  Gerichten dieses Mitgliedstaats zu verklagen."

def art4_2 : Zitat := zitat "02012R1215-20150226" "Art. 4 Abs. 2"
  "Auf Personen, die nicht dem Mitgliedstaat, in dem sie ihren Wohnsitz haben, angehören, sind \
  die für Staatsangehörige dieses Mitgliedstaats maßgebenden Zuständigkeitsvorschriften \
  anzuwenden."

def art5_1 : Zitat := zitat "02012R1215-20150226" "Art. 5 Abs. 1"
  "Personen, die ihren Wohnsitz im Hoheitsgebiet eines Mitgliedstaats haben, können vor den \
  Gerichten eines anderen Mitgliedstaats nur gemäß den Vorschriften der Abschnitte 2 bis 7 dieses \
  Kapitels verklagt werden."

def art5_2 : Zitat := zitat "02012R1215-20150226" "Art. 5 Abs. 2"
  "Gegen die in Absatz 1 genannten Personen können insbesondere nicht die innerstaatlichen \
  Zuständigkeitsvorschriften, welche die Mitgliedstaaten der Kommission gemäß Artikel 76 Absatz 1 \
  Buchstabe a notifizieren, geltend gemacht werden."

def art6_1 : Zitat := zitat "02012R1215-20150226" "Art. 6 Abs. 1"
  "Hat der Beklagte keinen Wohnsitz im Hoheitsgebiet eines Mitgliedstaats, so bestimmt sich \
  vorbehaltlich des Artikels 18 Absatz 1, des Artikels 21 Absatz 2 und der Artikel 24 und 25 die \
  Zuständigkeit der Gerichte eines jeden Mitgliedstaats nach dessen eigenem Recht."

def art6_2 : Zitat := zitat "02012R1215-20150226" "Art. 6 Abs. 2"
  "Gegenüber einem Beklagten, der keinen Wohnsitz im Hoheitsgebiet eines Mitgliedstaats hat, \
  kann sich unabhängig von ihrer Staatsangehörigkeit jede Person, die ihren Wohnsitz im \
  Hoheitsgebiet eines Mitgliedstaats hat, in diesem Mitgliedstaat auf die dort geltenden \
  Zuständigkeitsvorschriften, insbesondere auf diejenigen, welche die Mitgliedstaaten der \
  Kommission gemäß Artikel 76 Absatz 1 Buchstabe a notifizieren, wie ein Staatsangehöriger dieses \
  Mitgliedstaats berufen."

def art7_einleitung : Zitat := zitat "02012R1215-20150226" "Art. 7"
  "Eine Person, die ihren Wohnsitz im Hoheitsgebiet eines Mitgliedstaats hat, kann in einem \
  anderen Mitgliedstaat verklagt werden:"

def art7_1_a : Zitat := zitat "02012R1215-20150226" "Art. 7 Nr. 1 Buchst. a"
  "wenn ein Vertrag oder Ansprüche aus einem Vertrag den Gegenstand des Verfahrens bilden, vor \
  dem Gericht des Ortes, an dem die Verpflichtung erfüllt worden ist oder zu erfüllen wäre;"

def art7_1_b : Zitat := zitat "02012R1215-20150226" "Art. 7 Nr. 1 Buchst. b"
  "im Sinne dieser Vorschrift — und sofern nichts anderes vereinbart worden ist — ist der \
  Erfüllungsort der Verpflichtung — für den Verkauf beweglicher Sachen der Ort in einem \
  Mitgliedstaat, an dem sie nach dem Vertrag geliefert worden sind oder hätten geliefert werden \
  müssen; — für die Erbringung von Dienstleistungen der Ort in einem Mitgliedstaat, an dem sie \
  nach dem Vertrag erbracht worden sind oder hätten erbracht werden müssen;"

def art7_1_c : Zitat := zitat "02012R1215-20150226" "Art. 7 Nr. 1 Buchst. c"
  "ist Buchstabe b nicht anwendbar, so gilt Buchstabe a;"

def art7_2 : Zitat := zitat "02012R1215-20150226" "Art. 7 Nr. 2"
  "wenn eine unerlaubte Handlung oder eine Handlung, die einer unerlaubten Handlung \
  gleichgestellt ist, oder wenn Ansprüche aus einer solchen Handlung den Gegenstand des \
  Verfahrens bilden, vor dem Gericht des Ortes, an dem das schädigende Ereignis eingetreten ist \
  oder einzutreten droht;"

def art7_5 : Zitat := zitat "02012R1215-20150226" "Art. 7 Nr. 5"
  "wenn es sich um Streitigkeiten aus dem Betrieb einer Zweigniederlassung, einer Agentur oder \
  einer sonstigen Niederlassung handelt, vor dem Gericht des Ortes, an dem sich diese befindet;"

def art8_1 : Zitat := zitat "02012R1215-20150226" "Art. 8 Nr. 1"
  "wenn mehrere Personen zusammen verklagt werden, vor dem Gericht des Ortes, an dem einer der \
  Beklagten seinen Wohnsitz hat, sofern zwischen den Klagen eine so enge Beziehung gegeben ist, \
  dass eine gemeinsame Verhandlung und Entscheidung geboten erscheint, um zu vermeiden, dass in \
  getrennten Verfahren widersprechende Entscheidungen ergehen könnten;"

def art63_1 : Zitat := zitat "02012R1215-20150226" "Art. 63 Abs. 1"
  "Gesellschaften und juristische Personen haben für die Anwendung dieser Verordnung ihren \
  Wohnsitz an dem Ort, an dem sich a) ihr satzungsmäßiger Sitz, b) ihre Hauptverwaltung oder \
  c) ihre Hauptniederlassung befindet."

/-! ## Sachlicher Anwendungsbereich (Art. 1 und ErwG 12) -/

/-- Art des Schiedsbezugs für die Abgrenzung von Art. 1 Abs. 2 Buchst. d i. V. m. ErwG 12. -/
inductive SchiedsBezug where
  /-- Kein Bezug zu einer Schiedsvereinbarung oder einem Schiedsverfahren. -/
  | keiner
  /-- Klage, Nebenverfahren (Bildung/Durchführung/Aufhebung) oder Anerkennung/Vollstreckung eines
      Schiedsspruchs (ErwG 12 Abs. 4). -/
  | schiedsOderNebenverfahren
  /-- Gerichtliche Entscheidung über die Wirksamkeit/Erfüllbarkeit einer Schiedsvereinbarung
      (in der Hauptsache oder als Vorfrage, ErwG 12 Abs. 2). -/
  | entscheidungUeberSchiedsvereinbarung
  /-- Entscheidung eines mitgliedstaatlichen Gerichts in der materiellen Hauptsache, nachdem es
      eine Schiedsvereinbarung als hinfällig, unwirksam oder nicht erfüllbar angesehen hat
      (ErwG 12 Abs. 3). -/
  | hauptsacheNachUnwirksamerSchiedsvereinbarung
deriving DecidableEq, Repr

/-- Auslegungslesart zur Anerkennungsfähigkeit eines Hauptsache-Sachurteils nach Verwerfung einer
    Schiedsvereinbarung (Art. 1 Abs. 2 Buchst. d vs. ErwG 12 Abs. 3). -/
inductive LesartSchiedsHauptsache where
  /-- **Herrschende Auslegung** nach ErwG 12 Abs. 3: Das anschließende Hauptsache-Sachurteil ist
      nach der Verordnung anerkennungs- und vollstreckungsfähig (unbeschadet des New Yorker
      Übereinkommens von 1958, Art. 73 Abs. 2). -/
  | erwg12HauptsacheAnerkennungsfaehig
  /-- Streng isolierter Wortlaut des Art. 1 Abs. 2 Buchst. d ohne Berücksichtigung von ErwG 12
      Abs. 3: Jeder Vorgang mit Schiedsvereinbarungsbezug bleibt ausgenommen. -/
  | strengerWortlautAusschluss
deriving DecidableEq, Repr

/-- Sachliche Einordnung einer Rechtsstreitigkeit nach Art. 1 Abs. 1 und Abs. 2 Buchst. a bis f. -/
inductive SachbereichArt1 where
  /-- Zivil- und Handelssache (Art. 1 Abs. 1 Satz 1 — unabhängig von der Art der Gerichtsbarkeit,
      also auch bei zivilrechtlicher Adhäsionsentscheidung eines Straf- oder Verwaltungsgerichts). -/
  | zivilUndHandelssache (schiedsBezug : SchiedsBezug := .keiner)
  /-- Steuer-, Zoll-, verwaltungsrechtliche Angelegenheit oder „acta iure imperii“
      (Art. 1 Abs. 1 Satz 2). -/
  | steuerZollVerwaltungHoheitlich
  /-- Personenstand, Rechts- und Handlungsfähigkeit, gesetzliche Vertretung natürlicher Personen
      sowie eheliche oder vergleichbare Güterstände (Art. 1 Abs. 2 Buchst. a). -/
  | ausnahmePersonenstandGueterstand
  /-- Konkurse, Vergleiche und ähnliche Insolvenzverfahren (Art. 1 Abs. 2 Buchst. b). -/
  | ausnahmeInsolvenz
  /-- Soziale Sicherheit (Art. 1 Abs. 2 Buchst. c). -/
  | ausnahmeSozialeSicherheit
  /-- Unterhaltspflichten aus Familien-, Verwandtschafts-, Ehe- oder Schwägerschaftsverhältnis
      (Art. 1 Abs. 2 Buchst. e; vgl. EuUntVO (EG) Nr. 4/2009). -/
  | ausnahmeUnterhalt
  /-- Testaments- und Erbrecht einschließlich mit dem Tod entstehender Unterhaltspflichten
      (Art. 1 Abs. 2 Buchst. f; vgl. EuErbVO (EU) Nr. 650/2012). -/
  | ausnahmeErbrecht
deriving DecidableEq, Repr

/-- Art. 1 Abs. 1 und Abs. 2 Buchst. a bis f i. V. m. ErwG 12: Fällt der Sachbereich sachlich in
    den Anwendungsbereich der Brüssel-Ia-Verordnung?
    (Unabhängig von der Art der Gerichtsbarkeit — `gerichtsbarkeit` ist nach Abs. 1 Satz 1
    unerheblich.) -/
def sachlichAnwendbarArt1 (l : LesartSchiedsHauptsache := .erwg12HauptsacheAnerkennungsfaehig)
    : SachbereichArt1 → Ergebnis
  | .zivilUndHandelssache .keiner => .ja
  | .zivilUndHandelssache .schiedsOderNebenverfahren => .nein
  | .zivilUndHandelssache .entscheidungUeberSchiedsvereinbarung => .nein
  | .zivilUndHandelssache .hauptsacheNachUnwirksamerSchiedsvereinbarung =>
    match l with
    | .erwg12HauptsacheAnerkennungsfaehig => .ja
    | .strengerWortlautAusschluss => .nein
  | _ => .nein

/-! ## Wohnsitz juristischer Personen (Art. 63 Abs. 1) und allgemeines Regime (Art. 4–6) -/

/-- Drei alternative Anknüpfungen für den Wohnsitz einer Gesellschaft oder juristischen Person
    nach Art. 63 Abs. 1 Buchst. a bis c (abweichend von der alleinigen Hauptverwaltung in
    Art. 19 Abs. 1 Rom I und Art. 23 Abs. 1 Rom II). -/
structure JuristischePersonSitzeArt63 where
  satzungsmaessigerSitz : Staat
  hauptverwaltung : Staat
  hauptniederlassung : Staat
deriving DecidableEq, Repr

/-- Art. 63 Abs. 1: Hat die Gesellschaft/juristische Person im Sinne der Brüssel-Ia-VO einen
    Wohnsitz im `staat`? (Jeder der drei Orte begründet einen gleichrangigen Wohnsitz.) -/
def hatWohnsitzJuristischePersonArt63 (jp : JuristischePersonSitzeArt63) (staat : Staat) : Bool :=
  jp.satzungsmaessigerSitz == staat ||
  jp.hauptverwaltung == staat ||
  jp.hauptniederlassung == staat

/-- Art. 63 Abs. 1: Hat die Gesellschaft/juristische Person zumindest an einem der drei Orte ihren
    Wohnsitz in einem Brüssel-Ia-Mitgliedstaat? -/
def hatWohnsitzInMSJuristischePersonArt63 (jp : JuristischePersonSitzeArt63) : Bool :=
  istMitgliedstaatBruesselIa jp.satzungsmaessigerSitz ||
  istMitgliedstaatBruesselIa jp.hauptverwaltung ||
  istMitgliedstaatBruesselIa jp.hauptniederlassung

/-- Ausdrücklich in Art. 6 Abs. 1 vorbehaltene Zuständigkeitsgründe, die unabhängig vom Wohnsitz
    des Beklagten in einem Mitgliedstaat nach der Brüssel-Ia-Verordnung gelten, sowie
    Grenzkonstellationen (Versicherungssache ohne EU-Niederlassung, rügelose Einlassung Art. 26,
    gemeinsames Gericht Art. 71b Nr. 2). -/
inductive DrittstaatsVorbehaltArt6 where
  /-- Kein Vorbehalt des Art. 6 Abs. 1 einschlägig. -/
  | keiner
  /-- Art. 18 Abs. 1: Verbraucherklage gegen Drittstaats-Unternehmer am Verbraucherwohnsitz. -/
  | verbraucherKlageArt18Abs1
  /-- Art. 21 Abs. 2: Arbeitnehmerklage gegen Drittstaats-Arbeitgeber nach Art. 21 Abs. 1 Buchst. b. -/
  | arbeitnehmerKlageArt21Abs2
  /-- Art. 24: Ausschließliche Zuständigkeit eines Mitgliedstaats. -/
  | ausschliesslichArt24
  /-- Art. 25: Gerichtsstandsvereinbarung zugunsten eines mitgliedstaatlichen Gerichts. -/
  | gerichtsstandsvereinbarungArt25
  /-- Versicherungsklage gegen Drittstaats-Versicherer ohne EU-Zweigniederlassung (Art. 11 Abs. 1
      Buchst. b ist in Art. 6 Abs. 1 **nicht** vorbehalten — anders als Art. 18 Abs. 1 und
      Art. 21 Abs. 2!). -/
  | versicherungOhneEUNiederlassung
  /-- Rügelose Einlassung eines Drittstaatsbeklagten nach Art. 26 (im Wortlaut des Art. 6 Abs. 1
      nicht aufgeführt; die wohnsitzunabhängige Anwendbarkeit von Art. 26 auf Drittstaatsbeklagte
      ist im Schrifttum **strittig**). -/
  | ruegeloseEinlassungArt26
deriving DecidableEq, Repr

/-- Lesart zur **strittigen** Anwendung von Art. 26 (rügelose Einlassung) auf Beklagte ohne
    Wohnsitz in einem Mitgliedstaat (Auslassung in Art. 6 Abs. 1 vs. systematisch-teleologische
    Erstreckung). -/
inductive LesartArt26Drittstaat where
  /-- Strenger Wortlaut des Art. 6 Abs. 1 (nennt nur Art. 18 Abs. 1, Art. 21 Abs. 2, Art. 24,
      Art. 25 — nicht Art. 26): Rückgriff auf nationales Recht. -/
  | wortlautArt6Abs1
  /-- Strittige systematische Lesart (in Parallele zur Wohnsitzunabhängigkeit des Art. 25):
      Art. 26 gilt unabhängig vom Wohnsitz des Beklagten. -/
  | systematischWohnsitzunabhaengig
deriving DecidableEq, Repr

/-- Maßgebliches Zuständigkeitsregime nach Art. 4 bis 6. -/
inductive ZustaendigkeitsRegime where
  /-- Zuständigkeit richtet sich nach der Brüssel-Ia-Verordnung (Art. 4, 5 oder Vorbehalt nach
      Art. 6 Abs. 1). Exorbitante nationale Gerichtsstände (Art. 5 Abs. 2) sind ausgeschlossen. -/
  | bruesselIa
  /-- Zuständigkeit richtet sich nach dem autonomen nationalen Recht des Forum-Mitgliedstaats
      (Art. 6 Abs. 1), inkl. exorbitanter Gerichtsstände für Kläger mit MS-Wohnsitz (Art. 6 Abs. 2). -/
  | nationalesRechtForum
  /-- Sachlicher oder räumlicher Anwendungsbereich der Verordnung (Forum ist kein
      Brüssel-Ia-Mitgliedstaat) nicht eröffnet. -/
  | nichtAnwendbar
deriving DecidableEq, Repr

/-- Art. 4 bis 6: Bestimmt, ob sich die internationale Zuständigkeit vor dem `forum`-Gericht nach
    der Brüssel-Ia-Verordnung oder nach dem nationalen Recht des Forums (Art. 6 Abs. 1) richtet.
    Die Staatsangehörigkeit des Beklagten ist nach Art. 4 Abs. 1 ausdrücklich unerheblich. -/
def zustaendigkeitsRegimeArt4Bis6
    (forum : Staat)
    (beklagterWohnsitz : Staat)
    (vorbehalt : DrittstaatsVorbehaltArt6 := .keiner)
    (lArt26 : LesartArt26Drittstaat := .wortlautArt6Abs1) : ZustaendigkeitsRegime :=
  if !istMitgliedstaatBruesselIa forum then
    .nichtAnwendbar
  else if istMitgliedstaatBruesselIa beklagterWohnsitz then
    .bruesselIa
  else
    match vorbehalt with
    | .verbraucherKlageArt18Abs1
    | .arbeitnehmerKlageArt21Abs2
    | .ausschliesslichArt24
    | .gerichtsstandsvereinbarungArt25 => .bruesselIa
    | .ruegeloseEinlassungArt26 =>
      match lArt26 with
      | .systematischWohnsitzunabhaengig => .bruesselIa
      | .wortlautArt6Abs1 => .nationalesRechtForum
    | .keiner | .versicherungOhneEUNiederlassung => .nationalesRechtForum

/-- Art. 4 Abs. 1: Ist das Gericht im `forum` über den allgemeinen Gerichtsstand des Wohnsitzes
    zuständig? (Unabhängig von der Staatsangehörigkeit des Beklagten.) -/
def allgemeinerGerichtsstandArt4 (forum beklagterWohnsitz : Staat)
    (_beklagterStaatsangehoerigkeit : Staat) : Ergebnis :=
  if !istMitgliedstaatBruesselIa forum then .nein
  else if beklagterWohnsitz == forum then .ja
  else .nein

/-- Art. 5 Abs. 2 vs. Art. 6 Abs. 2: Dürfen exorbitante nationale Zuständigkeitsvorschriften
    (notifiziert nach Art. 76 Abs. 1 Buchst. a) vor dem `forum` geltend gemacht werden?
    * Gegen Beklagte mit Wohnsitz in einem Mitgliedstaat: stets `.nein` (Art. 5 Abs. 2).
    * Gegen Beklagte ohne Wohnsitz in einem Mitgliedstaat (sofern kein Art.-6-Abs.-1-Vorbehalt
      greift): `.ja`, sofern der Kläger seinen Wohnsitz im Forum-Mitgliedstaat hat (Art. 6 Abs. 2,
      unabhängig von seiner Staatsangehörigkeit); hat der Kläger keinen Wohnsitz im Forum, richtet
      sich die Berufbarkeit nach nationalem Recht (ehrlich `.offen`). -/
def exorbitanterGerichtsstandZulaessig (forum beklagterWohnsitz klaegerWohnsitz : Staat)
    (vorbehalt : DrittstaatsVorbehaltArt6 := .keiner) : Ergebnis :=
  match zustaendigkeitsRegimeArt4Bis6 forum beklagterWohnsitz vorbehalt .wortlautArt6Abs1 with
  | .bruesselIa => .nein
  | .nichtAnwendbar => .offen
  | .nationalesRechtForum =>
    if klaegerWohnsitz == forum then .ja else .offen

/-! ## Besondere Gerichtsstände (Art. 7 Nr. 1, Nr. 2, Nr. 5 und Art. 8 Nr. 1) -/

/-- Vertragskategorie für Art. 7 Nr. 1 Buchst. a bis c. -/
inductive VertragstypArt7Nr1 where
  /-- Verkauf beweglicher Sachen (Art. 7 Nr. 1 Buchst. b erster Gedankenstrich): autonomer
      Erfüllungsort ist der vertragliche Lieferort, sofern er in einem Mitgliedstaat liegt. -/
  | kaufBeweglicherSachen (lieferort : Staat)
  /-- Erbringung von Dienstleistungen (Art. 7 Nr. 1 Buchst. b zweiter Gedankenstrich): autonomer
      Erfüllungsort ist der vertragliche Erbringungsort, sofern er in einem Mitgliedstaat liegt. -/
  | dienstleistung (erbringungsort : Staat)
  /-- Sonstiger Vertrag (z. B. Lizenz, Darlehen, Gesellschaftsvertrag): Art. 7 Nr. 1 Buchst. b
      gilt nicht; nach Buchst. c greift Buchst. a (Erfüllungsort der konkret streitigen
      Verpflichtung nach der *lex causae*). -/
  | sonstigerVertrag
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des Vertragsgerichtsstands nach Art. 7 Nr. 1. -/
structure VertragFallArt7Nr1 where
  /-- Staat des angerufenen Gerichts. -/
  forum : Staat
  /-- Wohnsitzstaat des Beklagten (Art. 7 Einleitung: Wohnsitz in einem Mitgliedstaat;
      besonderer Gerichtsstand gilt in einem *anderen* Mitgliedstaat). -/
  beklagterWohnsitz : Staat
  /-- Vertragstyp nach Art. 7 Nr. 1 Buchst. b vs. a/c. -/
  vertragstyp : VertragstypArt7Nr1
  /-- Haben die Parteien nach Art. 7 Nr. 1 Buchst. b („sofern nichts anderes vereinbart worden
      ist“) eine abweichende Erfüllungsortvereinbarung getroffen? -/
  abweichenderErfuellungsortVereinbart : Option Staat := none
  /-- Erfüllungsort der konkret streitigen Einzelverpflichtung nach Art. 7 Nr. 1 Buchst. a
      (bestimmt nach der *lex causae* gemäß EuGH *Tessili*; bei `none` ehrlich `.offen`, sofern
      Buchst. a zur Anwendung kommt). -/
  erfuellungsortStreitigePflichtLexCausae : Option Staat := none
deriving DecidableEq, Repr

/-- Art. 7 Nr. 1 Buchst. a bis c: Begründet der besondere Gerichtsstand des Erfüllungsorts die
    Zuständigkeit des `forum` in einem anderen Mitgliedstaat?
    * Voraussetzung (Art. 7 Einleitung): Beklagter hat Wohnsitz in einem MS, `forum` ist ein
      *anderer* MS.
    * Bei Kauf beweglicher Sachen oder Dienstleistungen (Buchst. b):
      - Bei abweichender Erfüllungsortvereinbarung gilt der vereinbarte Ort (falls im `forum`).
      - Liegt der Liefer- oder Erbringungsort in einem MS, ist Buchst. b anwendbar und bezeichnet
        genau diesen MS (für sämtliche Ansprüche aus dem Vertrag, inkl. Kaufpreis- und Vergütungsklage).
      - Liegt der Liefer- oder Erbringungsort in einem **Drittstaat**, ist Buchst. b nicht anwendbar
        („Ort in einem Mitgliedstaat“); über Buchst. c erfolgt der Rückfall auf Buchst. a!
    * Bei sonstigen Verträgen oder Rückfall über Buchst. c: maßgeblich ist der Erfüllungsort der
      streitigen Verpflichtung nach der *lex causae* (`none` → `.offen`). -/
def gerichtsstandVertragArt7Nr1 (f : VertragFallArt7Nr1) : Ergebnis :=
  if !istMitgliedstaatBruesselIa f.forum ||
     !istMitgliedstaatBruesselIa f.beklagterWohnsitz ||
     f.forum == f.beklagterWohnsitz then
    .nein
  else
    let pruefeBuchstA : Ergebnis :=
      match f.erfuellungsortStreitigePflichtLexCausae with
      | some ort => if ort == f.forum then .ja else .nein
      | none => .offen
    match f.vertragstyp with
    | .kaufBeweglicherSachen ort | .dienstleistung ort =>
      match f.abweichenderErfuellungsortVereinbart with
      | some vereinbart =>
        if istMitgliedstaatBruesselIa vereinbart then
          if vereinbart == f.forum then .ja else .nein
        else
          pruefeBuchstA
      | none =>
        if istMitgliedstaatBruesselIa ort then
          if ort == f.forum then .ja else .nein
        else
          -- Liefer-/Erbringungsort liegt in einem Drittstaat → Buchst. b unanwendbar → Buchst. c → a
          pruefeBuchstA
    | .sonstigerVertrag => pruefeBuchstA

/-- Fallgruppe der unerlaubten Handlung für die Abgrenzung von *Bier* (Rs. 21/76), *Shevill*
    (Rs. C-68/93), *Pinckney*/*Hejduk* (Rs. C-170/12, C-441/13) und *eDate*/*Bolagsupplysningen*
    (verb. Rs. C-509/09 u. C-161/10, Rs. C-194/16) im Rahmen von Art. 7 Nr. 2. -/
inductive DeliktsKategorieArt7Nr2 where
  /-- Klassisches Distanz- oder Platzdelikt ohne grenzüberschreitende Schadensstreuung (z. B.
      *Bier*, Rs. 21/76): Handlungsort und unmittelbarer Erfolgsort eröffnen jeweils volle
      Zuständigkeit. -/
  | klassischesDistanzdelikt
  /-- Grenzüberschreitendes Print- oder sonstiges Nicht-Online-Streudelikt, insbesondere
      Print-Ehrverletzung (*Shevill*, Rs. C-68/93) sowie Streudelikte im Urheber- und
      Immaterialgüterrecht (*Pinckney*, Rs. C-170/12; *Hejduk*, Rs. C-441/13):
      Am Erfolgsort (Verbreitungs- oder Schutzlandstaat) gilt das **Mosaikprinzip** (nur lokaler
      Teilschaden, weder Gesamtschaden noch unteilbare Beseitigung/Löschung); ein
      Interessenschwerpunkt-Gerichtsstand besteht außerhalb von Online-Persönlichkeitsrechten nicht! -/
  | streudeliktPrintOderIP
  /-- Online-Persönlichkeitsrechtsverletzung (ErwG 16; *eDate Advertising/Martinez*, verb.
      Rs. C-509/09 u. C-161/10; *Bolagsupplysningen*, Rs. C-194/16):
      Zusätzlich zum Handlungsort eröffnet der **Mittelpunkt der Interessen** (natürlicher wie
      juristischer Personen) die volle Zuständigkeit für Gesamtschaden sowie unteilbare
      Löschungs- und Berichtigungsanträge; am bloßen Abrufort gilt weiterhin das Mosaikprinzip. -/
  | onlinePersoenlichkeitsrecht
deriving DecidableEq, Repr

/-- Art des Klagebegehrens bei unerlaubten Handlungen (insbesondere Print-, IP- und
    Online-Streudelikten) für die Differenzierung zwischen *Bier*, *Shevill*/*Pinckney*/*Hejduk*,
    *eDate* und *Bolagsupplysningen*. -/
inductive KlagebegehrenDelikt where
  /-- Ersatz des weltweiten bzw. unionsweiten Gesamtschadens. -/
  | gesamtschaden
  /-- Ersatz nur des im Forum-Mitgliedstaat eingetretenen lokalen Teilschadens (Mosaikprinzip). -/
  | teilschadenImForum
  /-- Unteilbarer Antrag auf Berichtigung unrichtiger Angaben oder Löschung von Online-Inhalten
      (EuGH *Bolagsupplysningen*, Rs. C-194/16). -/
  | unteilbareLoeschungBerichtigung
deriving DecidableEq, Repr

/-- Explizite Lesarten zu Art. 7 Nr. 2 (unkodifizierte EuGH-Rechtsprechungslinien vs. bloßer
    Gesetzeswortlaut „Ort, an dem das schädigende Ereignis eingetreten ist oder einzutreten
    droht“). -/
inductive LesartDeliktsort where
  /-- Bloßer Gesetzeswortlaut des Art. 7 Nr. 2 ohne unkodifizierte Rechtsprechungsregeln:
      Stimmen Handlungs- und unmittelbarer Erfolgsort überein (kein Distanz- oder Streudelikt),
      ist das Ergebnis bestimmt; fallen Handlungs-, Erfolgs- und Interessenschwerpunkt auseinander,
      entscheidet der bloße Wortlaut dies nicht (`.offen`). -/
  | nurWortlaut
  /-- Klassisches Ubiquitäts- und Mosaikprinzip nach EuGH *Bier* (Rs. 21/76), *Shevill*
      (Rs. C-68/93) und *Pinckney*/*Hejduk* (Rs. C-170/12, C-441/13): Handlungsort für
      Gesamtschaden; unmittelbarer Erfolgsort bei klassischen Distanzdelikten für den vollen
      Schaden, bei sämtlichen Streudelikten (Print-Ehrverletzung, Immaterialgüterrecht **und**
      Online-Persönlichkeitsrecht) hingegen nur für den lokalen Teilschaden (Mosaik), ohne
      eigenständigen Interessenschwerpunkt. -/
  | bierUbiquitaetMosaik
  /-- **Geltende EuGH-Rechtsprechung** (*Bier* + *Shevill*/*Pinckney*/*Hejduk* + *eDate* /
      *Bolagsupplysningen*):
      * Klassisches Distanzdelikt: Handlungsort und unmittelbarer Erfolgsort für vollen Schaden.
      * Print-Ehrverletzung und IP-Streudelikt (`.streudeliktPrintOderIP`): Handlungsort für
        Gesamtschaden, Erfolgsort ausschließlich für lokalen Teilschaden (Mosaikprinzip — kein
        Interessenschwerpunkt!).
      * Online-Persönlichkeitsrechtsverletzung (`.onlinePersoenlichkeitsrecht`): Handlungsort und
        Mittelpunkt der Interessen (natürlicher wie juristischer Personen) für Gesamtschaden,
        Teilschaden und unteilbare Löschung/Berichtigung; bloßer Abrufort (Erfolgsort ohne
        Interessenschwerpunkt) nur für lokalen Teilschaden (Mosaik), **nicht** für Gesamtschaden
        oder unteilbare Löschung/Berichtigung. -/
  | eDateBolagsupplysningen
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des Deliktsgerichtsstands nach Art. 7 Nr. 2. -/
structure DeliktFallArt7Nr2 where
  /-- Staat des angerufenen Gerichts. -/
  forum : Staat
  /-- Wohnsitzstaat des Beklagten (Art. 7 Einleitung: anderer MS). -/
  beklagterWohnsitz : Staat
  /-- Staat des ursächlichen Geschehens (Handlungsort; bei Publikationen regelmäßig Niederlassung
      des Urhebers/Verlags). -/
  handlungsort : Staat
  /-- Liegt im Forum ein unmittelbarer Schadenseintritt (Erfolgsort; bei Streudelikten
      Verbreitungs-, Schutzland- oder Abrufort)? Bloße mittelbare Vermögensfolgeschäden genügen nicht. -/
  erfolgsortImForum : Bool
  /-- Fallgruppe der unerlaubten Handlung (klassisches Distanzdelikt vs. Print- oder IP-Streudelikt
      vs. Online-Persönlichkeitsrechtsverletzung). -/
  kategorie : DeliktsKategorieArt7Nr2
  /-- Mittelpunkt der Interessen des Geschädigten (nur bei `.onlinePersoenlichkeitsrecht` nach
      *eDate*/*Bolagsupplysningen* relevant; `none` → bei Maßgeblichkeit `.offen`). -/
  interessenschwerpunkt : Option Staat
  /-- Art des geltend gemachten Klagebegehrens. -/
  begehren : KlagebegehrenDelikt
deriving DecidableEq, Repr

/-- Art. 7 Nr. 2: Begründet der besondere Gerichtsstand der unerlaubten Handlung die Zuständigkeit
    des `forum` (in einem anderen Mitgliedstaat als dem Wohnsitzstaat des Beklagten)? -/
def gerichtsstandDeliktArt7Nr2 (l : LesartDeliktsort) (f : DeliktFallArt7Nr2) : Ergebnis :=
  if !istMitgliedstaatBruesselIa f.forum ||
     !istMitgliedstaatBruesselIa f.beklagterWohnsitz ||
     f.forum == f.beklagterWohnsitz then
    .nein
  else
    let istHandlungsort := f.handlungsort == f.forum
    let mosaikAmErfolgsort : Ergebnis :=
      if f.erfolgsortImForum then
        match f.begehren with
        | .teilschadenImForum => .ja
        | .gesamtschaden | .unteilbareLoeschungBerichtigung => .nein
      else
        .nein
    match l with
    | .nurWortlaut =>
      -- Einziger unstreitiger Fall im bloßen Wortlaut: Forum ist zugleich Handlungs- und Erfolgsort,
      -- oder keiner der denkbaren Anknüpfungsorte (Handlungsort, Erfolgsort, sowie bei
      -- Online-Persönlichkeitsrechten Interessenschwerpunkt).
      if istHandlungsort && f.erfolgsortImForum then
        .ja
      else if !istHandlungsort && !f.erfolgsortImForum &&
              (f.kategorie != .onlinePersoenlichkeitsrecht ||
               f.interessenschwerpunkt != some f.forum) then
        .nein
      else
        .offen
    | .bierUbiquitaetMosaik =>
      if istHandlungsort then
        .ja
      else
        match f.kategorie with
        | .klassischesDistanzdelikt => if f.erfolgsortImForum then .ja else .nein
        | .streudeliktPrintOderIP | .onlinePersoenlichkeitsrecht => mosaikAmErfolgsort
    | .eDateBolagsupplysningen =>
      if istHandlungsort then
        .ja
      else
        match f.kategorie with
        | .klassischesDistanzdelikt => if f.erfolgsortImForum then .ja else .nein
        | .streudeliktPrintOderIP =>
          -- Mosaikprinzip gilt auch unter geltender EuGH-Rechtsprechung für Print-Ehrverletzungen
          -- (*Shevill*) und IP-Streudelikte (*Pinckney*/*Hejduk*) — kein Interessenschwerpunkt!
          mosaikAmErfolgsort
        | .onlinePersoenlichkeitsrecht =>
          match f.interessenschwerpunkt with
          | some isp =>
            if isp == f.forum then .ja else mosaikAmErfolgsort
          | none =>
            -- Interessenschwerpunkt ungeklärt: für lokalen Teilschaden am Erfolgsort reicht Mosaik;
            -- für Gesamtschaden oder unteilbare Löschung/Berichtigung bleibt es ehrlich `.offen`.
            if f.erfolgsortImForum && f.begehren == .teilschadenImForum then .ja
            else .offen

/-- Sachverhalt zur Prüfung des Niederlassungsgerichtsstands nach Art. 7 Nr. 5. -/
structure NiederlassungFallArt7Nr5 where
  forum : Staat
  beklagterWohnsitz : Staat
  niederlassungStaat : Staat
  /-- Rührt die Streitigkeit aus dem Betrieb der Zweigniederlassung, Agentur oder sonstigen
      Niederlassung her? (`none` → ehrlich `.offen`). -/
  ausBetriebDerNiederlassung : Option Bool
deriving DecidableEq, Repr

/-- Art. 7 Nr. 5: Gerichtsstand am Ort der Zweigniederlassung, Agentur oder sonstigen
    Niederlassung für Streitigkeiten aus ihrem Betrieb. -/
def gerichtsstandNiederlassungArt7Nr5 (f : NiederlassungFallArt7Nr5) : Ergebnis :=
  if !istMitgliedstaatBruesselIa f.forum ||
     !istMitgliedstaatBruesselIa f.beklagterWohnsitz ||
     f.forum == f.beklagterWohnsitz ||
     f.niederlassungStaat != f.forum then
    .nein
  else
    match f.ausBetriebDerNiederlassung with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-- Sachverhalt zur Prüfung des Gerichtsstands der Streitgenossenschaft nach Art. 8 Nr. 1. -/
structure StreitgenossenFallArt8Nr1 where
  forum : Staat
  /-- Wohnsitzstaat des Ankerbeklagten (muss im Forum-Mitgliedstaat liegen). -/
  ankerbeklagterWohnsitz : Staat
  /-- Wohnsitzstaat des mitverklagten Streitgenossen (Art. 8 Einleitung: Wohnsitz in einem MS). -/
  mitbeklagterWohnsitz : Staat
  /-- Werden Ankerbeklagter und Mitbeklagter tatsächlich zusammen verklagt? -/
  zusammenVerklagt : Bool
  /-- Besteht zwischen den Klagen eine so enge Beziehung, dass eine gemeinsame Verhandlung und
      Entscheidung geboten erscheint, um widersprechende Entscheidungen zu vermeiden?
      (`none` → ehrlich `.offen`). -/
  engeBeziehungKonnexitaet : Option Bool
deriving DecidableEq, Repr

/-- Art. 8 Nr. 1: Besonderer Gerichtsstand der Streitgenossenschaft am Wohnsitz des
    Ankerbeklagten. -/
def gerichtsstandStreitgenossenArt8Nr1 (f : StreitgenossenFallArt8Nr1) : Ergebnis :=
  if !istMitgliedstaatBruesselIa f.forum ||
     !istMitgliedstaatBruesselIa f.mitbeklagterWohnsitz ||
     !f.zusammenVerklagt ||
     f.ankerbeklagterWohnsitz != f.forum then
    .nein
  else
    match f.engeBeziehungKonnexitaet with
    | some true => .ja
    | some false => .nein
    | none => .offen

/-! ## Beweise, beidseitige Grenzen und Struktursätze -/

/-- Art. 1 Abs. 1 und Abs. 2 Buchst. a bis f i. V. m. ErwG 12: Zivil- und Handelssachen fallen
    hinein; sämtliche sechs Bereichsausnahmen (a–f) sowie Steuer-, Zoll- und Verwaltungssachen
    scheiden aus; bei einem Hauptsache-Sachurteil nach Verwerfung einer Schiedsvereinbarung
    divergieren
    ErwG 12 Abs. 3 (`.ja`) und der isolierte Wortlaut des Art. 1 Abs. 2 Buchst. d (`.nein`),
    während die Vorfragenentscheidung über die Schiedsvereinbarung selbst stets ausgeschlossen
    bleibt (ErwG 12 Abs. 2). -/
theorem art1_sachlicher_anwendungsbereich_und_schiedsgerichtsbarkeit :
    sachlichAnwendbarArt1 .erwg12HauptsacheAnerkennungsfaehig (.zivilUndHandelssache .keiner) = .ja ∧
    sachlichAnwendbarArt1 .erwg12HauptsacheAnerkennungsfaehig .steuerZollVerwaltungHoheitlich = .nein ∧
    sachlichAnwendbarArt1 .erwg12HauptsacheAnerkennungsfaehig .ausnahmePersonenstandGueterstand = .nein ∧
    sachlichAnwendbarArt1 .erwg12HauptsacheAnerkennungsfaehig .ausnahmeInsolvenz = .nein ∧
    sachlichAnwendbarArt1 .erwg12HauptsacheAnerkennungsfaehig .ausnahmeSozialeSicherheit = .nein ∧
    sachlichAnwendbarArt1 .erwg12HauptsacheAnerkennungsfaehig .ausnahmeUnterhalt = .nein ∧
    sachlichAnwendbarArt1 .erwg12HauptsacheAnerkennungsfaehig .ausnahmeErbrecht = .nein ∧
    -- Schiedsgerichtsbarkeit (Art. 1 Abs. 2 Buchst. d + ErwG 12 Abs. 2 bis 4)
    sachlichAnwendbarArt1 .erwg12HauptsacheAnerkennungsfaehig
      (.zivilUndHandelssache .schiedsOderNebenverfahren) = .nein ∧
    sachlichAnwendbarArt1 .erwg12HauptsacheAnerkennungsfaehig
      (.zivilUndHandelssache .entscheidungUeberSchiedsvereinbarung) = .nein ∧
    sachlichAnwendbarArt1 .erwg12HauptsacheAnerkennungsfaehig
      (.zivilUndHandelssache .hauptsacheNachUnwirksamerSchiedsvereinbarung) = .ja ∧
    sachlichAnwendbarArt1 .strengerWortlautAusschluss
      (.zivilUndHandelssache .hauptsacheNachUnwirksamerSchiedsvereinbarung) = .nein := by
  decide

/-- Struktursatz zu Art. 4 Abs. 1: Die Staatsangehörigkeit des Beklagten hat für den allgemeinen
    Gerichtsstand des Wohnsitzes niemals Einfluss auf das Ergebnis. -/
theorem art4_1_staatsangehoerigkeit_irrelevant (forum wohnsitz staatsang1 staatsang2 : Staat) :
    allgemeinerGerichtsstandArt4 forum wohnsitz staatsang1 =
    allgemeinerGerichtsstandArt4 forum wohnsitz staatsang2 := by
  rfl

/-- Struktursatz zu Art. 63 Abs. 1: Jede der drei alternativen Anknüpfungen (satzungsmäßiger Sitz,
    Hauptverwaltung, Hauptniederlassung) begründet eigenständig einen Wohnsitz der juristischen
    Person (so können bis zu drei Mitgliedstaaten gleichzeitig allgemeine Gerichtsstände nach
    Art. 4 Abs. 1 sein). -/
theorem art63_1_dreifacher_wohnsitz_juristische_person (s hv hnl : Staat) :
    let jp : JuristischePersonSitzeArt63 := ⟨s, hv, hnl⟩
    hatWohnsitzJuristischePersonArt63 jp s = true ∧
    hatWohnsitzJuristischePersonArt63 jp hv = true ∧
    hatWohnsitzJuristischePersonArt63 jp hnl = true := by
  simp [hatWohnsitzJuristischePersonArt63]

/-- Art. 4 bis 6 (Drittstaatsbeklagter und die vier Vorbehalte des Art. 6 Abs. 1):
    * Gegenüber einem Drittstaatsbeklagten (z. B. `"US"`) gilt grundsätzlich nationales Recht
      (inkl. exorbitanter Gerichtsstände für Kläger mit Forum-Wohnsitz nach Art. 6 Abs. 2).
    * In den vier ausdrücklichen Vorbehaltsfällen des Art. 6 Abs. 1 (Art. 18 Abs. 1, Art. 21 Abs. 2,
      Art. 24, Art. 25) gilt zwingend die Brüssel-Ia-VO, sodass exorbitante Gerichtsstände entfallen.
    * Versicherungssachen ohne EU-Niederlassung sind in Art. 6 Abs. 1 nicht vorbehalten
      (`.nationalesRechtForum`); bei Art. 26 divergieren Wortlaut und systematische Lesart. -/
theorem art4_bis_6_drittstaatsbeklagter_vorbehalte_und_asymmetrie :
    let de := Staat.mitgliedstaat .DE
    let fr := Staat.mitgliedstaat .FR
    let us := Staat.drittstaat "US"
    -- Allgemeiner Wohnsitzgerichtsstand DE auch für US-Staatsbürger mit Wohnsitz in DE
    allgemeinerGerichtsstandArt4 de de us = .ja ∧
    allgemeinerGerichtsstandArt4 fr de us = .nein ∧
    -- Exorbitante Gerichtsstände: gegen EU-Beklagten (FR) verboten (Art. 5 Abs. 2),
    -- gegen US-Beklagten für Kläger mit Wohnsitz in DE zulässig (Art. 6 Abs. 2)
    exorbitanterGerichtsstandZulaessig de fr de = .nein ∧
    exorbitanterGerichtsstandZulaessig de us de = .ja ∧
    exorbitanterGerichtsstandZulaessig de us fr = .offen ∧
    -- Vier ausdrückliche Vorbehalte des Art. 6 Abs. 1 führen stets ins Brüssel-Ia-Regime
    zustaendigkeitsRegimeArt4Bis6 de us .verbraucherKlageArt18Abs1 = .bruesselIa ∧
    zustaendigkeitsRegimeArt4Bis6 de us .arbeitnehmerKlageArt21Abs2 = .bruesselIa ∧
    zustaendigkeitsRegimeArt4Bis6 de us .ausschliesslichArt24 = .bruesselIa ∧
    zustaendigkeitsRegimeArt4Bis6 de us .gerichtsstandsvereinbarungArt25 = .bruesselIa ∧
    -- Asymmetrie: Versicherung ohne EU-Niederlassung nicht in Art. 6 Abs. 1 vorbehalten
    zustaendigkeitsRegimeArt4Bis6 de us .versicherungOhneEUNiederlassung = .nationalesRechtForum ∧
    -- Art. 26 bei Drittstaatsbeklagtem: Wortlaut vs. systematische Lesart
    zustaendigkeitsRegimeArt4Bis6 de us .ruegeloseEinlassungArt26 .wortlautArt6Abs1 = .nationalesRechtForum ∧
    zustaendigkeitsRegimeArt4Bis6 de us .ruegeloseEinlassungArt26 .systematischWohnsitzunabhaengig = .bruesselIa := by
  decide

/-- Struktursatz zu Art. 6 Abs. 1: Gegenüber einem Drittstaatsbeklagten begründen die vier
    Vorbehalte des Art. 6 Abs. 1 vor jedem Brüssel-Ia-Mitgliedstaat zwingend die Anwendbarkeit der
    Verordnung. -/
theorem art6_1_vorbehalte_universell (ms : Mitgliedstaat) (dritt : String)
    (v : DrittstaatsVorbehaltArt6)
    (hv : v = .verbraucherKlageArt18Abs1 ∨ v = .arbeitnehmerKlageArt21Abs2 ∨
          v = .ausschliesslichArt24 ∨ v = .gerichtsstandsvereinbarungArt25) :
    zustaendigkeitsRegimeArt4Bis6 (.mitgliedstaat ms) (.drittstaat dritt) v = .bruesselIa := by
  rcases hv with rfl | rfl | rfl | rfl <;>
    simp [zustaendigkeitsRegimeArt4Bis6, istMitgliedstaatBruesselIa]

/-- Art. 7 Nr. 1 Buchst. a bis c: Kauf beweglicher Sachen und Dienstleistung mit Liefer- oder
    Erbringungsort in einem anderen MS (Buchst. b), Ausschluss im Wohnsitz-MS selbst (Art. 7
    Einleitung), Rückfall über Buchst. c auf Buchst. a bei Drittstaats-Lieferort (`"CH"`) oder
    sonstigem Vertrag, sowie ehrliches `.offen` bei ungeklärtem Erfüllungsort nach der *lex causae*. -/
theorem art7_1_erfuellungsort_grenzen_und_rueckfall :
    let de := Staat.mitgliedstaat .DE
    let fr := Staat.mitgliedstaat .FR
    let atSt := Staat.mitgliedstaat .AT
    let ch := Staat.drittstaat "CH"
    -- Warenkauf: Beklagter DE, Lieferung FR → FR zuständig (Buchst. b), AT nicht, DE nicht über Art. 7
    gerichtsstandVertragArt7Nr1
      { forum := fr, beklagterWohnsitz := de, vertragstyp := .kaufBeweglicherSachen fr } = .ja ∧
    gerichtsstandVertragArt7Nr1
      { forum := atSt, beklagterWohnsitz := de, vertragstyp := .kaufBeweglicherSachen fr } = .nein ∧
    gerichtsstandVertragArt7Nr1
      { forum := de, beklagterWohnsitz := de, vertragstyp := .kaufBeweglicherSachen de } = .nein ∧
    -- Dienstleistung mit Erbringungsort AT → AT zuständig (Buchst. b)
    gerichtsstandVertragArt7Nr1
      { forum := atSt, beklagterWohnsitz := de, vertragstyp := .dienstleistung atSt } = .ja ∧
    -- Warenkauf mit Lieferort in Drittstaat CH → Buchst. b unanwendbar → Buchst. c → Buchst. a!
    -- Zahlungsort (lex causae) in FR begründet dann Zuständigkeit in FR; ungeklärt → .offen
    gerichtsstandVertragArt7Nr1
      { forum := fr, beklagterWohnsitz := de, vertragstyp := .kaufBeweglicherSachen ch,
        erfuellungsortStreitigePflichtLexCausae := some fr } = .ja ∧
    gerichtsstandVertragArt7Nr1
      { forum := fr, beklagterWohnsitz := de, vertragstyp := .kaufBeweglicherSachen ch,
        erfuellungsortStreitigePflichtLexCausae := none } = .offen ∧
    -- Sonstiger Vertrag (z. B. Lizenz): direkt über Buchst. c → Buchst. a
    gerichtsstandVertragArt7Nr1
      { forum := fr, beklagterWohnsitz := de, vertragstyp := .sonstigerVertrag,
        erfuellungsortStreitigePflichtLexCausae := some fr } = .ja ∧
    gerichtsstandVertragArt7Nr1
      { forum := fr, beklagterWohnsitz := de, vertragstyp := .sonstigerVertrag,
        erfuellungsortStreitigePflichtLexCausae := some atSt } = .nein := by
  decide

/-- Art. 7 Nr. 2 (Handlungsort vs. Erfolgsort vs. Interessenschwerpunkt — *Bier* / *Shevill* /
    *Pinckney*/*Hejduk* / *eDate* / *Bolagsupplysningen*):
    * Im Handlungsort besteht nach beiden EuGH-Lesarten volle Zuständigkeit (im Gegensatz zu
      Art. 4 Abs. 1 Rom-II-VO, der den Handlungsort ausdrücklich für unerheblich erklärt).
    * Bei **Print-Ehrverletzungen (*Shevill*) und Immaterialgüterrechts-Streudelikten
      (*Pinckney*/*Hejduk*)** gilt am Erfolgsort (≠ Handlungsort) unter **beiden**
      EuGH-Lesarten die Mosaikbeschränkung (lokaler Teilschaden `.ja`, Gesamtschaden `.nein` —
      selbst wenn der Interessenschwerpunkt im Forum läge, da *eDate*/*Bolagsupplysningen*
      spezifisch für Online-Persönlichkeitsrechtsverletzungen gelten!).
    * Bei **Online-Persönlichkeitsrechtsverletzungen** eröffnen *eDate*/*Bolagsupplysningen* am
      Mittelpunkt der Interessen (≠ Handlungsort) die volle Zuständigkeit für Gesamtschaden und
      unteilbare Löschung/Berichtigung, während *Bier*/*Shevill* dort nur Mosaik-Teilschaden
      gewähren und der bloße Wortlaut ehrlich `.offen` bleibt; am bloßen Abrufort gilt weiterhin
      strikt das Mosaikprinzip. -/
theorem art7_2_delikt_lesarten_bier_edate_bolagsupplysningen :
    let de := Staat.mitgliedstaat .DE
    let fr := Staat.mitgliedstaat .FR
    let atSt := Staat.mitgliedstaat .AT
    let ee := Staat.mitgliedstaat .EE
    -- Fall 1: Klassisches Distanzdelikt (*Bier*: Handlungsort AT, Erfolgsort FR, Beklagter DE)
    let klassischAt : DeliktFallArt7Nr2 := {
      forum := atSt, beklagterWohnsitz := de, handlungsort := atSt,
      erfolgsortImForum := false, kategorie := .klassischesDistanzdelikt,
      interessenschwerpunkt := none, begehren := .gesamtschaden
    }
    -- Fall 2: Print-Ehrverletzung (*Shevill*) / IP-Streudelikt (*Pinckney*/*Hejduk*):
    -- Verlag/Handlungsort FR, Verbreitung/Erfolgsort AT, selbst bei Lebensmittelpunkt in AT!
    let printIpErfolgsortAt : DeliktFallArt7Nr2 := {
      forum := atSt, beklagterWohnsitz := de, handlungsort := fr,
      erfolgsortImForum := true, kategorie := .streudeliktPrintOderIP,
      interessenschwerpunkt := some atSt, begehren := .teilschadenImForum
    }
    -- Fall 3: Online-Persönlichkeitsrechtsverletzung (*eDate*/*Bolagsupplysningen*):
    -- Verlag/Handlungsort FR, Beklagter DE, Interessenschwerpunkt EE, auch abrufbar in AT
    let onlineIsp : DeliktFallArt7Nr2 := {
      forum := ee, beklagterWohnsitz := de, handlungsort := fr,
      erfolgsortImForum := true, kategorie := .onlinePersoenlichkeitsrecht,
      interessenschwerpunkt := some ee, begehren := .unteilbareLoeschungBerichtigung
    }
    let onlineMosaikAt : DeliktFallArt7Nr2 := {
      forum := atSt, beklagterWohnsitz := de, handlungsort := fr,
      erfolgsortImForum := true, kategorie := .onlinePersoenlichkeitsrecht,
      interessenschwerpunkt := some ee, begehren := .teilschadenImForum
    }
    -- Klassisches Distanzdelikt (*Bier*): Handlungsort AT und Erfolgsort FR jeweils `.ja`; Wortlaut `.offen`
    gerichtsstandDeliktArt7Nr2 .bierUbiquitaetMosaik klassischAt = .ja ∧
    gerichtsstandDeliktArt7Nr2 .eDateBolagsupplysningen klassischAt = .ja ∧
    gerichtsstandDeliktArt7Nr2 .nurWortlaut klassischAt = .offen ∧
    gerichtsstandDeliktArt7Nr2 .eDateBolagsupplysningen
      { klassischAt with forum := fr, erfolgsortImForum := true } = .ja ∧
    -- Print-Ehrverletzung (*Shevill*) / IP-Streudelikt (*Pinckney*/*Hejduk*) am Erfolgsort AT:
    -- Mosaik-Teilschaden `.ja`, aber Gesamtschaden `.nein` unter BEIDEN EuGH-Lesarten (kein eDate-ISP!),
    -- während Handlungsort FR den Gesamtschaden trägt!
    gerichtsstandDeliktArt7Nr2 .bierUbiquitaetMosaik printIpErfolgsortAt = .ja ∧
    gerichtsstandDeliktArt7Nr2 .eDateBolagsupplysningen printIpErfolgsortAt = .ja ∧
    gerichtsstandDeliktArt7Nr2 .bierUbiquitaetMosaik
      { printIpErfolgsortAt with begehren := .gesamtschaden } = .nein ∧
    gerichtsstandDeliktArt7Nr2 .eDateBolagsupplysningen
      { printIpErfolgsortAt with begehren := .gesamtschaden } = .nein ∧
    gerichtsstandDeliktArt7Nr2 .eDateBolagsupplysningen
      { printIpErfolgsortAt with forum := fr, begehren := .gesamtschaden } = .ja ∧
    -- Online-Löschung/Berichtigung am Interessenschwerpunkt EE: eDate/Bolagsupplysningen `.ja`,
    -- Bier/Shevill `.nein`, bloßer Wortlaut `.offen`
    gerichtsstandDeliktArt7Nr2 .eDateBolagsupplysningen onlineIsp = .ja ∧
    gerichtsstandDeliktArt7Nr2 .bierUbiquitaetMosaik onlineIsp = .nein ∧
    gerichtsstandDeliktArt7Nr2 .nurWortlaut onlineIsp = .offen ∧
    -- Bloßer Online-Abrufort AT (≠ Handlungsort, ≠ Interessenschwerpunkt):
    -- Mosaik-Teilschaden `.ja`, aber Gesamtschaden und unteilbare Löschung `.nein`!
    gerichtsstandDeliktArt7Nr2 .eDateBolagsupplysningen onlineMosaikAt = .ja ∧
    gerichtsstandDeliktArt7Nr2 .eDateBolagsupplysningen
      { onlineMosaikAt with begehren := .gesamtschaden } = .nein ∧
    gerichtsstandDeliktArt7Nr2 .eDateBolagsupplysningen
      { onlineMosaikAt with begehren := .unteilbareLoeschungBerichtigung } = .nein ∧
    -- Ungeklärter Interessenschwerpunkt bei Online-Gesamtschaden → ehrlich `.offen`
    gerichtsstandDeliktArt7Nr2 .eDateBolagsupplysningen
      { onlineIsp with interessenschwerpunkt := none, begehren := .gesamtschaden } = .offen := by
  decide

/-- Struktursatz zu Art. 7 Nr. 2 (*Shevill*, Rs. C-68/93; *Pinckney*, Rs. C-170/12; *Hejduk*,
    Rs. C-441/13): Bei Print-Ehrverletzungen und Immaterialgüterrechts-Streudelikten
    (`.streudeliktPrintOderIP`) begründet ein vom Handlungsort verschiedener Erfolgsort weder unter
    `.bierUbiquitaetMosaik` noch unter `.eDateBolagsupplysningen` die Zuständigkeit für den
    Gesamtschaden — selbst wenn ein `interessenschwerpunkt` im Forum übergeben wird. -/
theorem art7_2_shevill_pinckney_mosaik_kein_gesamtschaden_am_erfolgsort
    (forum bekl hOrt : Mitgliedstaat) (isp : Option Staat)
    (hNeBekl : forum ≠ bekl)
    (hNeHandlung : hOrt ≠ forum) :
    let fall : DeliktFallArt7Nr2 := {
      forum := .mitgliedstaat forum
      beklagterWohnsitz := .mitgliedstaat bekl
      handlungsort := .mitgliedstaat hOrt
      erfolgsortImForum := true
      kategorie := .streudeliktPrintOderIP
      interessenschwerpunkt := isp
      begehren := .gesamtschaden
    }
    gerichtsstandDeliktArt7Nr2 .bierUbiquitaetMosaik fall = .nein ∧
    gerichtsstandDeliktArt7Nr2 .eDateBolagsupplysningen fall = .nein := by
  have h1 : (Staat.mitgliedstaat forum == Staat.mitgliedstaat bekl) = false := by
    simp [hNeBekl]
  have h2 : (Staat.mitgliedstaat hOrt == Staat.mitgliedstaat forum) = false := by
    simp [hNeHandlung]
  constructor <;>
    simp [gerichtsstandDeliktArt7Nr2, istMitgliedstaatBruesselIa, h1, h2]

/-- Struktursatz zu Art. 7 Nr. 2 (*Bolagsupplysningen*, Rs. C-194/16): Für unteilbare
    Löschungs- oder Berichtigungsanträge im Internet begründet ein bloßer Abrufort (der weder
    Handlungsort noch Mittelpunkt der Interessen ist) niemals die Zuständigkeit nach Art. 7 Nr. 2. -/
theorem art7_2_bolagsupplysningen_keine_loeschung_am_blossen_abrufort
    (forum bekl hOrt isp : Mitgliedstaat)
    (hNeBekl : forum ≠ bekl)
    (hNeHandlung : hOrt ≠ forum)
    (hNeIsp : isp ≠ forum) :
    gerichtsstandDeliktArt7Nr2 .eDateBolagsupplysningen {
      forum := .mitgliedstaat forum
      beklagterWohnsitz := .mitgliedstaat bekl
      handlungsort := .mitgliedstaat hOrt
      erfolgsortImForum := true
      kategorie := .onlinePersoenlichkeitsrecht
      interessenschwerpunkt := some (.mitgliedstaat isp)
      begehren := .unteilbareLoeschungBerichtigung
    } = .nein := by
  have h1 : (Staat.mitgliedstaat forum == Staat.mitgliedstaat bekl) = false := by
    simp [hNeBekl]
  have h2 : (Staat.mitgliedstaat hOrt == Staat.mitgliedstaat forum) = false := by
    simp [hNeHandlung]
  have h3 : (Staat.mitgliedstaat isp == Staat.mitgliedstaat forum) = false := by
    simp [hNeIsp]
  simp [gerichtsstandDeliktArt7Nr2, istMitgliedstaatBruesselIa, h1, h2, h3]

/-- Art. 7 Nr. 5 (Niederlassung) und Art. 8 Nr. 1 (Streitgenossenschaft): beidseitige Grenzen,
    Drittstaats-Mitbeklagter ausgeschlossen, ungeklärter Betriebsbezug bzw. Konnexität ehrlich
    `.offen`. -/
theorem art7_5_und_art8_1_grenzen :
    let de := Staat.mitgliedstaat .DE
    let fr := Staat.mitgliedstaat .FR
    let nl := Staat.mitgliedstaat .NL
    let us := Staat.drittstaat "US"
    -- Art. 7 Nr. 5: Niederlassung in FR, Beklagter in DE
    gerichtsstandNiederlassungArt7Nr5
      { forum := fr, beklagterWohnsitz := de, niederlassungStaat := fr,
        ausBetriebDerNiederlassung := some true } = .ja ∧
    gerichtsstandNiederlassungArt7Nr5
      { forum := fr, beklagterWohnsitz := de, niederlassungStaat := fr,
        ausBetriebDerNiederlassung := some false } = .nein ∧
    gerichtsstandNiederlassungArt7Nr5
      { forum := fr, beklagterWohnsitz := de, niederlassungStaat := fr,
        ausBetriebDerNiederlassung := none } = .offen ∧
    gerichtsstandNiederlassungArt7Nr5
      { forum := nl, beklagterWohnsitz := de, niederlassungStaat := fr,
        ausBetriebDerNiederlassung := some true } = .nein ∧
    -- Art. 8 Nr. 1: Streitgenossenschaft am Wohnsitz des Ankerbeklagten (DE) gegen Mitbeklagten (FR)
    gerichtsstandStreitgenossenArt8Nr1
      { forum := de, ankerbeklagterWohnsitz := de, mitbeklagterWohnsitz := fr,
        zusammenVerklagt := true, engeBeziehungKonnexitaet := some true } = .ja ∧
    gerichtsstandStreitgenossenArt8Nr1
      { forum := de, ankerbeklagterWohnsitz := de, mitbeklagterWohnsitz := fr,
        zusammenVerklagt := true, engeBeziehungKonnexitaet := some false } = .nein ∧
    gerichtsstandStreitgenossenArt8Nr1
      { forum := de, ankerbeklagterWohnsitz := de, mitbeklagterWohnsitz := fr,
        zusammenVerklagt := true, engeBeziehungKonnexitaet := none } = .offen ∧
    -- Mitbeklagter ohne MS-Wohnsitz (US) nicht über Art. 8 Nr. 1 erfasst (Art. 8 Einleitung)
    gerichtsstandStreitgenossenArt8Nr1
      { forum := de, ankerbeklagterWohnsitz := de, mitbeklagterWohnsitz := us,
        zusammenVerklagt := true, engeBeziehungKonnexitaet := some true } = .nein := by
  decide

end EuLawLean.BruesselIa
