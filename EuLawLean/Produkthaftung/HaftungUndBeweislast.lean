import EuLawLean.Produkthaftung.GeltungUndFehler

/-!
# Produkthaftungsrichtlinie: Haftungskaskade, Offenlegung, Beweislast, Gesamtschuld und Mitverschulden (Art. 4 Nr. 10–18, Art. 8–10, 12–14 RL (EU) 2024/2853)

Fassung: Erstfassung im Amtsblatt ABl. L, 2024/2853 vom 18. 11. 2024 (`32024L2853`),
Richtlinie (EU) 2024/2853 des Europäischen Parlaments und des Rates vom 23. Oktober 2024
über die Haftung für fehlerhafte Produkte und zur Aufhebung der Richtlinie 85/374/EWG des Rates.

Modelliert:
* Art. 4 Nr. 10 bis 16 und 18 sowie Art. 8 Abs. 1 bis 5 i. V. m. ErwG 36 bis 41: gestufte
  Haftungskaskade der Wirtschaftsakteure (Hersteller inkl. Haftung für unter seiner Kontrolle
  integrierte oder verbundene Komponenten nach Abs. 1 UAbs. 2; Komponentenhersteller nach Abs. 1
  Buchst. b; wesentlich verändernder Akteur außerhalb der Herstellerkontrolle als Hersteller nach
  Abs. 2; bei Sitz des Herstellers außerhalb der Union Importeur, Bevollmächtigter und streng
  nachrangig Fulfilment-Dienstleister nach Abs. 1 Buchst. c unter Ausschluss von Post- und
  Paketzustelldiensten nach Art. 4 Nr. 13; Lieferanten-Subsidiärhaftung nach Abs. 3 bei
  Nichtbenennung binnen eines Monats; entsprechende Haftung von Online-Plattformen nach Abs. 4
  bei Erfüllung von Art. 6 Abs. 3 VO (EU) 2022/2065; fakultative nationale Entschädigungssysteme
  nach Abs. 5).
* Art. 9 Abs. 1 bis 7: gerichtliche Offenlegung relevanter Beweismittel auf Antrag des Klägers
  (Abs. 1) sowie spiegelbildlich auf Antrag des Beklagten (Abs. 2), Begrenzung auf das
  erforderliche und verhältnismäßige Maß (Abs. 3–4), Schutz von Geschäftsgeheimnissen (Abs. 5)
  und Anordnung einer leicht zugänglichen und verständlichen Vorlageform (Abs. 6).
* Art. 10 Abs. 1 bis 5: Klägerbeweislast für Fehlerhaftigkeit, Schaden und Kausalität (Abs. 1);
  Vermutung der Fehlerhaftigkeit bei unterlassener Offenlegung nach Art. 9 Abs. 1, bei Verstoß
  gegen verbindliche Produktsicherheitsanforderungen mit entsprechendem Schutzzweck oder bei
  offensichtlicher Funktionsstörung bei vernünftigerweise vorhersehbarem Gebrauch bzw. unter
  gewöhnlichen Umständen (Abs. 2); Vermutung des ursächlichen Zusammenhangs bei festgestellter
  Fehlerhaftigkeit und typischerweise verursachter Schadensart (Abs. 3); gerichtliche Annahme bei
  übermäßigen Beweisschwierigkeiten insbesondere wegen technischer oder wissenschaftlicher
  Komplexität und Wahrscheinlichkeitsnachweis (Abs. 4); Widerlegungsrecht des Beklagten für alle
  Vermutungen und Annahmen (Abs. 5).
* Art. 12 Abs. 1 und 2, Art. 13 Abs. 1 und 2 sowie Art. 14: gesamtschuldnerische Haftung ab zwei
  haftbaren Wirtschaftsakteuren (Art. 12 Abs. 1), zulässiger vertraglicher Rückgriffsverzicht
  zugunsten von Kleinst- und Kleinunternehmen als Softwarekomponenten-Herstellern (Art. 12 Abs. 2),
  allgemeines Rückgriffsrecht nach nationalem Recht (Art. 14), Unbeachtlichkeit bloßer
  Drittverursachung wie Cyberangriffen Dritter (Art. 13 Abs. 1 i. V. m. ErwG 55) und mögliche
  Haftungsminderung oder Entfall bei Mitverschulden der geschädigten Person (Art. 13 Abs. 2).

Lesarten:
* Keine gespaltenen Lesarten erforderlich; unbestimmte Bewertungsbegriffe (etwa wesentliche
  Änderung nach Art. 4 Nr. 18, Durchschnittsverbraucher-Anschein nach Art. 6 Abs. 3 DSA,
  Plausibilität, Erforderlichkeit und Verhältnismäßigkeit nach Art. 9, übermäßige Schwierigkeit
  wegen technischer oder wissenschaftlicher Komplexität und Wahrscheinlichkeit nach Art. 10 Abs. 4
  sowie Mitverschulden nach Art. 13 Abs. 2) werden ehrlich als `Option Bool` übergeben und liefern
  bei `none` `Ergebnis.offen`.

Nicht modelliert:
* Konkrete nationale Prozessrechtsregeln über vorprozessuale Offenlegung (Art. 9 Abs. 7),
  Zwangsmittel bei Nichtbefolgung jenseits der Vermutung des Art. 10 Abs. 2 Buchst. a (ErwG 43)
  und Einzelheiten nationaler Tatbeitrags- und Ausgleichsquoten im Gesamtschuldnerregress
  (Art. 12 Abs. 1, Art. 14).
* KMU-Schwellenwertberechnung nach Anhang der Empfehlung 2003/361/EG für Art. 12 Abs. 2: die
  Eigenschaft als Kleinst- oder Kleinunternehmen unter Einbeziehung von Partner- und verbundenen
  Unternehmen wird als `Option Bool` übergeben.
-/

namespace EuLawLean.Produkthaftung

open EuLawLean

/-! ## Wörtliche Zitate (`32024L2853`) -/

def art4_10 : Zitat := zitat "32024L2853" "Art. 4 Nr. 10"
  "„Hersteller“ bezeichnet jede natürliche oder juristische Person, die a) ein Produkt entwickelt, \
  herstellt oder produziert, b) ein Produkt entwerfen oder herstellen lässt oder durch Anbringen \
  ihres Namens, ihrer Marke oder eines anderen Erkennungszeichens auf diesem Produkt als Hersteller \
  auftritt oder c) ein Produkt für den Eigenbedarf entwickelt, herstellt oder produziert;"

def art4_11 : Zitat := zitat "32024L2853" "Art. 4 Nr. 11"
  "„Bevollmächtigter“ bezeichnet jede natürliche oder juristische Person mit Sitz in der Union, die \
  von einem Hersteller schriftlich beauftragt wurde, im Namen dieses Herstellers bestimmte Aufgaben \
  wahrzunehmen;"

def art4_12 : Zitat := zitat "32024L2853" "Art. 4 Nr. 12"
  "„Importeur“ bezeichnet jede natürliche oder juristische Person, die ein Produkt aus einem \
  Drittland auf dem Unionsmarkt in Verkehr bringt;"

def art4_13 : Zitat := zitat "32024L2853" "Art. 4 Nr. 13"
  "„Fulfilment-Dienstleister“ bezeichnet jede natürliche oder juristische Person, die im Rahmen \
  einer Geschäftstätigkeit mindestens zwei der folgenden Dienstleistungen anbietet: Lagerhaltung, \
  Verpackung, Adressierung und Versand eines Produkts, an dem sie kein Eigentumsrecht hat, \
  ausgenommen Postdienste im Sinne des Artikels 2 Nummer 1 der Richtlinie 97/67/EG des Europäischen \
  Parlaments und des Rates (19), Paketzustelldienste im Sinne des Artikels 2 Nummer 2 der \
  Verordnung (EU) 2018/644 des Europäischen Parlaments und des Rates (20) und alle sonstigen \
  Postdienste oder Frachtverkehrsdienstleistungen;"

def art4_14 : Zitat := zitat "32024L2853" "Art. 4 Nr. 14"
  "„Lieferant“ bezeichnet jede natürliche oder juristische Person in der Lieferkette, die ein \
  Produkt auf dem Markt bereitstellt, mit Ausnahme des Herstellers und des Importeurs dieses \
  Produkts;"

def art4_15 : Zitat := zitat "32024L2853" "Art. 4 Nr. 15"
  "„Wirtschaftsakteur“ bezeichnet einen Hersteller eines Produkts oder einer Komponente, einen \
  Anbieter eines verbundenen Dienstes, einen Bevollmächtigten, einen Importeur, einen \
  Fulfilment-Dienstleister oder einen Lieferanten;"

def art4_16 : Zitat := zitat "32024L2853" "Art. 4 Nr. 16"
  "„Online-Plattform“ bezeichnet eine Online-Plattform im Sinne des Artikel 3 Buchstabe i der \
  Verordnung (EU) 2022/2065;"

def art4_18 : Zitat := zitat "32024L2853" "Art. 4 Nr. 18"
  "„wesentliche Änderung“ bezeichnet eine Änderung eines Produkts nach dessen Inverkehrbringen \
  oder Inbetriebnahme, auf die Folgendes zutrifft: a) Sie wird nach den einschlägigen Vorschriften \
  der Union oder der Mitgliedstaaten über die Produktsicherheit als wesentlich erachtet oder b) in \
  dem Fall, dass die einschlägigen Vorschriften der Union oder der Mitgliedstaaten über die \
  Produktsicherheit keinen Maßstab enthalten, welche Änderungen als wesentlich anzusehen sind, \
  fallen darunter i) Änderungen, die die ursprüngliche Leistung, den ursprünglichen Zweck oder die \
  ursprüngliche Art des Produkts verändern, ohne dass eine solche Änderung in der ursprünglichen \
  Risikobewertung des Herstellers vorgesehen war, und ii) Änderungen, aufgrund derer sich die Art \
  der Gefahr verändert, eine neue Gefahr entsteht oder sich das Risikoniveau erhöht."

def art8_1 : Zitat := zitat "32024L2853" "Art. 8 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass die folgenden Wirtschaftsakteure gemäß dieser \
  Richtlinie für Schäden haftbar sind: a) der Hersteller eines fehlerhaften Produkts, b) der \
  Hersteller einer fehlerhaften Komponente, wenn diese Komponente unter der Kontrolle des \
  Herstellers in ein Produkt integriert oder damit verbunden wurde und die Fehlerhaftigkeit dieses \
  Produkts verursacht hat, unbeschadet der Haftung des Herstellers gemäß Buchstabe a, und c) in dem \
  Fall, in dem ein Hersteller eines Produkts oder einer Komponente seinen Sitz außerhalb der Union \
  hat, unbeschadet der Haftung dieses Herstellers: i) der Importeur des fehlerhaften Produkts oder \
  der fehlerhaften Komponente, ii) der Bevollmächtigte des Herstellers und iii) wenn kein Importeur \
  seinen Sitz in der Union hat und es keinen Bevollmächtigten gibt, der Fulfilment-Dienstleister. \
  Die Haftung des Herstellers gemäß Unterabsatz 1 Buchstabe a erstreckt sich auch auf Schäden, die \
  durch eine fehlerhafte Komponente verursacht werden, wenn diese unter der Kontrolle des \
  Herstellers in ein Produkt integriert oder damit verbunden wurde."

def art8_2 : Zitat := zitat "32024L2853" "Art. 8 Abs. 2"
  "Jede natürliche oder juristische Person, die ein Produkt außerhalb der Kontrolle des Herstellers \
  wesentlich verändert und es anschließend auf dem Markt bereitstellt oder in Betrieb nimmt, gilt \
  für die Zwecke des Absatzes 1 als Hersteller dieses Produkts."

def art8_3 : Zitat := zitat "32024L2853" "Art. 8 Abs. 3"
  "Die Mitgliedstaaten stellen sicher, dass in Fällen, in denen kein in Absatz 1 genannter \
  Wirtschaftsakteur mit Sitz in der Union ermittelt werden kann, jeder Lieferant des fehlerhaften \
  Produkts haftbar ist, wenn a) die geschädigte Person den Lieferanten auffordert, einen in \
  Absatz 1 genannten Wirtschaftsakteur mit Sitz in der Union oder seinen eigenen Lieferanten zu \
  benennen, der ihm dieses Produkt geliefert hat, und b) dieser Lieferant nicht binnen eines Monats \
  nach Erhalt der Aufforderung gemäß Buchstabe a einen Wirtschaftsakteur oder seinen eigenen, in \
  Buchstabe a genannten Lieferanten benennt."

def art8_4 : Zitat := zitat "32024L2853" "Art. 8 Abs. 4"
  "Absatz 3 dieses Artikels gilt auch für jeden Anbieter einer Online-Plattform, die es \
  Verbrauchern ermöglicht, Fernabsatzverträge mit Unternehmern abzuschließen, bei dem es sich nicht \
  zugleich um einen Wirtschaftsakteur handelt, sofern die Bedingungen von Artikel 6 Absatz 3 der \
  Verordnung (EU) 2022/2065 erfüllt sind."

def art8_5 : Zitat := zitat "32024L2853" "Art. 8 Abs. 5"
  "Wenn Opfer keinen Schadensersatz erhalten, weil keine der in den Absätzen 1 bis 4 genannten \
  Personen gemäß dieser Richtlinie haftbar gemacht werden kann oder weil die haftbaren Personen \
  zahlungsunfähig sind oder nicht mehr existieren, können die Mitgliedstaaten bestehende nationale \
  sektorspezifische Entschädigungssysteme nutzen oder neue Regelungen nach nationalem Recht \
  einführen, die vorzugsweise nicht aus öffentlichen Mitteln finanziert werden, um Geschädigte, die \
  durch fehlerhafte Produkte einen Schaden erlitten haben, angemessen zu entschädigen."

def art9_1 : Zitat := zitat "32024L2853" "Art. 9 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass auf Antrag einer Person, die in einem Verfahren vor \
  einem nationalen Gericht Klage auf Ersatz des durch ein fehlerhaftes Produkt verursachten \
  Schadens erhoben (im Folgenden „Kläger“) und Tatsachen vorgetragen und Beweismittel vorgelegt \
  hat, welche die Plausibilität des Schadensersatzanspruchs ausreichend stützen, der Beklagte \
  verpflichtet ist, unter den in diesem Artikel festgelegten Bedingungen in der Verfügungsgewalt \
  des Beklagten befindliche relevante Beweismittel offenzulegen."

def art9_2 : Zitat := zitat "32024L2853" "Art. 9 Abs. 2"
  "Die Mitgliedstaaten stellen sicher, dass auf Antrag eines Beklagten, der Tatsachen vorgetragen \
  und Beweismittel vorgelegt hat, mit denen ausreichend nachgewiesen wird, dass der Beklagte \
  Beweismittel benötigt, um sich gegen eine Schadensersatzklage zu verteidigen, der Kläger \
  verpflichtet ist, im Einklang mit dem nationalen Recht in seiner Verfügungsgewalt befindliche \
  relevante Beweismittel offenzulegen."

def art9_3 : Zitat := zitat "32024L2853" "Art. 9 Abs. 3"
  "Die Mitgliedstaaten stellen sicher, dass sich die Offenlegung von Beweismitteln gemäß den \
  Absätzen 1 und 2 und im Einklang mit nationalem Recht auf das erforderliche und \
  verhältnismäßige Maß beschränkt."

def art9_4 : Zitat := zitat "32024L2853" "Art. 9 Abs. 4"
  "Die Mitgliedstaaten stellen sicher, dass bei der Feststellung, ob die von einer Partei \
  geforderte Offenlegung von Beweismitteln erforderlich und verhältnismäßig ist, die nationalen \
  Gerichte die berechtigten Interessen aller beteiligten Parteien, einschließlich Dritter, \
  berücksichtigen, insbesondere in Bezug auf den Schutz von vertraulichen Informationen und \
  Geschäftsgeheimnissen."

def art9_5 : Zitat := zitat "32024L2853" "Art. 9 Abs. 5"
  "Die Mitgliedstaaten stellen sicher, dass die nationalen Gerichte, wenn ein Beklagter \
  verpflichtet wird, Informationen offenzulegen, bei denen es sich um ein Geschäftsgeheimnis oder \
  ein mutmaßliches Geschäftsgeheimnis handelt, befugt sind, auf hinreichend begründeten Antrag \
  einer Partei oder von Amts wegen die spezifischen Maßnahmen zu ergreifen, die erforderlich sind, \
  um die Vertraulichkeit dieser Informationen zu wahren, wenn sie im Laufe des Gerichtsverfahrens \
  oder danach verwendet werden oder auf sie Bezug genommen wird."

def art9_6 : Zitat := zitat "32024L2853" "Art. 9 Abs. 6"
  "Die Mitgliedstaaten stellen sicher, dass die nationalen Gerichte in dem Fall, in dem eine Partei \
  verpflichtet wird, Beweismittel offenzulegen, ermächtigt sind, auf hinreichend begründeten Antrag \
  der gegnerischen Partei oder wenn das befasste nationale Gericht dies für sachdienlich erachtet, \
  im Einklang mit dem nationalen Recht vorzuschreiben, dass diese Beweismittel in leicht \
  zugänglicher und leicht verständlicher Form vorgelegt werden, wenn eine derartige Vorlage \
  hinsichtlich der Kosten und des Aufwands für die dazu verpflichtete Partei von dem nationalen \
  Gericht als verhältnismäßig erachtet wird."

def art10_1 : Zitat := zitat "32024L2853" "Art. 10 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass der Kläger die Fehlerhaftigkeit des Produkts, den \
  erlittenen Schaden und den ursächlichen Zusammenhang zwischen dieser Fehlerhaftigkeit und diesem \
  Schaden zu beweisen hat."

def art10_2 : Zitat := zitat "32024L2853" "Art. 10 Abs. 2"
  "Die Fehlerhaftigkeit des Produkts wird vermutet, wenn eine der folgenden Bedingungen erfüllt \
  ist: a) Der Beklagte unterlässt es, relevante Beweismittel nach Artikel 9 Absatz 1 offenzulegen, \
  b) der Kläger weist nach, dass das Produkt verbindlichen Anforderungen des Unionsrechts oder des \
  nationalen Rechts an die Produktsicherheit nicht entspricht, die vor dem Risiko der Schädigung \
  schützen sollen, die die geschädigte Person erlitten hat, oder c) der Kläger weist nach, dass der \
  Schaden durch eine offensichtliche Funktionsstörung des Produkts bei vernünftigerweise \
  vorhersehbarem Gebrauch oder unter gewöhnlichen Umständen verursacht wurde."

def art10_3 : Zitat := zitat "32024L2853" "Art. 10 Abs. 3"
  "Der ursächliche Zusammenhang zwischen der Fehlerhaftigkeit des Produkts und dem Schaden wird \
  vermutet, wenn festgestellt wurde, dass das Produkt fehlerhaft und der entstandene Schaden seiner \
  Art nach typischerweise auf den betreffenden Fehler zurückzuführen ist."

def art10_4 : Zitat := zitat "32024L2853" "Art. 10 Abs. 4"
  "Ein nationales Gericht geht von der Fehlerhaftigkeit des Produkts oder dem ursächlichen \
  Zusammenhang zwischen dessen Fehlerhaftigkeit und dem Schaden oder beidem aus, wenn trotz der \
  Offenlegung von Beweismitteln gemäß Artikel 9 und unter Berücksichtigung aller relevanten \
  Umstände des Falles a) es für den Kläger insbesondere aufgrund der technischen oder \
  wissenschaftlichen Komplexität übermäßig schwierig ist, die Fehlerhaftigkeit des Produkts oder \
  den ursächlichen Zusammenhang zwischen dessen Fehlerhaftigkeit und dem Schaden oder beides zu \
  beweisen, und b) der Kläger nachweist, dass es wahrscheinlich ist, dass das Produkt fehlerhaft \
  ist oder dass ein ursächlicher Zusammenhang zwischen der Fehlerhaftigkeit des Produkts und dem \
  Schaden besteht, oder beides."

def art10_5 : Zitat := zitat "32024L2853" "Art. 10 Abs. 5"
  "Der Beklagte hat das Recht, jede der in den Absätzen 2, 3 und 4 genannten Vermutungen und \
  Annahmen zu widerlegen."

def art12_1 : Zitat := zitat "32024L2853" "Art. 12 Abs. 1"
  "Unbeschadet des nationalen Rechts über Tatbeiträge und Rückgriffsrechte stellen die \
  Mitgliedstaaten sicher, dass in Fällen, in denen zwei oder mehr Wirtschaftsakteure für denselben \
  Schaden gemäß dieser Richtlinie haftbar sind, diese gesamtschuldnerisch haftbar gemacht werden \
  können."

def art12_2 : Zitat := zitat "32024L2853" "Art. 12 Abs. 2"
  "Ein Hersteller, der Software als Komponente in ein Produkt integriert, hat kein Rückgriffsrecht \
  gegen den Hersteller einer fehlerhaften Softwarekomponente, die einen Schaden verursacht, wenn \
  a) der Hersteller der fehlerhaften Softwarekomponente zum Zeitpunkt des Inverkehrbringens dieser \
  Softwarekomponente ein Kleinstunternehmen oder ein kleines Unternehmen war, d. h. ein \
  Unternehmen, das nach Beurteilung zusammen mit gegebenenfalls allen Partnerunternehmen im Sinne \
  von Artikel 3 Absatz 2 des Anhangs der Empfehlung 2003/361/EG der Kommission (21) und verbundenen \
  Unternehmen im Sinne von Artikel 3 Absatz 3 des genannten Anhangs ein Kleinstunternehmen im Sinne \
  von Artikel 2 Absatz 3 des genannten Anhangs oder ein kleines Unternehmen im Sinne von Artikel 2 \
  Absatz 2 des genannten Anhangs ist, und b) der Hersteller, der diese fehlerhafte \
  Softwarekomponente in das Produkt integriert hat, mit dem Hersteller der fehlerhaften \
  Softwarekomponente vertraglich vereinbart hat, auf dieses Recht zu verzichten."

def art13_1 : Zitat := zitat "32024L2853" "Art. 13 Abs. 1"
  "Unbeschadet des nationalen Rechts über Tatbeiträge und Rückgriffsrechte stellen die \
  Mitgliedstaaten sicher, dass die Haftung eines Wirtschaftsakteurs nicht gemindert wird oder \
  entfällt, wenn der Schaden durch die Fehlerhaftigkeit eines Produkts und zugleich durch eine \
  Handlung oder Unterlassung eines Dritten verursacht wird."

def art13_2 : Zitat := zitat "32024L2853" "Art. 13 Abs. 2"
  "Die Haftung eines Wirtschaftsakteurs kann gemindert werden oder entfallen, wenn der Schaden \
  durch die Fehlerhaftigkeit des Produkts und zugleich durch ein Verschulden der geschädigten \
  Person oder einer Person, für die die geschädigte Person verantwortlich ist, verursacht wurde."

def art14_rueckgriff : Zitat := zitat "32024L2853" "Art. 14"
  "Wenn mehr als ein Wirtschaftsakteur für denselben Schaden haftbar ist, ist ein \
  Wirtschaftsakteur, der der geschädigten Person Schadensersatz geleistet hat, berechtigt, im \
  Einklang mit dem nationalen Recht Rückgriffsansprüche gegen andere gemäß Artikel 8 haftbare \
  Wirtschaftsakteure geltend zu machen."

def erwg55_drittverursachung : Zitat := zitat "32024L2853" "ErwG 55"
  "Im Interesse des Verbraucherschutzes sollte in Fällen, in denen ein Produkt fehlerhaft ist — \
  beispielsweise aufgrund einer Schwachstelle, die das Produkt weniger sicher macht als von der \
  breiten Öffentlichkeit berechtigterweise erwartet werden darf —, die Haftung des \
  Wirtschaftsakteurs nicht aufgrund solcher Handlungen oder Unterlassungen Dritter gemindert \
  werden oder entfallen."

/-! ## 1. Haftungskaskade der Wirtschaftsakteure (Art. 8, Art. 4 Nr. 10–18) -/

/-- Rollen im Rahmen der Haftungskaskade des Art. 8 sowie des Ausschlusses in Art. 4 Nr. 13. -/
inductive AkteursRolle where
  | hersteller
  | komponentenHersteller
  | wesentlichVeraendernder
  | importeur
  | bevollmaechtigter
  | fulfilmentDienstleister
  | postOderPaketdienst
  | lieferant
  | onlinePlattform
deriving DecidableEq, Repr

/-- Exakte Reaktionsfrist für die Benennung nach Art. 8 Abs. 3 Buchst. b („binnen eines Monats“). -/
structure MonatsFrist where
  volleMonate : Nat
  zusatzTage : Nat := 0
deriving DecidableEq, Repr

/-- Prüft, ob die 1-Monats-Frist des Art. 8 Abs. 3 Buchst. b eingehalten wurde (`≤ 1 Monat`,
    d. h. höchstens 1 voller Monat ohne zusätzliche Tage). -/
def MonatsFrist.eingehalten (f : MonatsFrist) : Bool :=
  f.volleMonate < 1 || (f.volleMonate == 1 && f.zusatzTage == 0)

/-- Status der Benennung durch Lieferant oder Online-Plattform nach Art. 8 Abs. 3–4. -/
inductive BenennungsAntwort where
  /-- Benennung eines in Art. 8 Abs. 1 genannten Wirtschaftsakteurs mit Sitz in der Union oder
      des eigenen Vorlieferanten innerhalb der angegebenen Frist. -/
  | benannt (frist : MonatsFrist)
  /-- Keine Benennung eines maßgeblichen Wirtschaftsakteurs oder Vorlieferanten. -/
  | keineBenennung
deriving DecidableEq, Repr

/-- Sachverhaltslage für die Haftungskaskade nach Art. 8 Abs. 1 bis 4. -/
structure HaftungskaskadeLage where
  /-- Hat der Hersteller (des Produkts oder der Komponente) seinen Sitz in der Union? -/
  herstellerSitzInEU : Bool
  /-- Art. 8 Abs. 1 Buchst. b: Komponente unter Kontrolle des Herstellers integriert oder verbunden
      und ursächlich für die Fehlerhaftigkeit des Produkts. -/
  komponenteUnterKontrolleUndUrsache : Bool
  /-- Art. 8 Abs. 2 i. V. m. Art. 4 Nr. 18: Liegt eine wesentliche Änderung vor? (`none` → offen). -/
  aenderungWesentlich : Option Bool
  /-- Art. 8 Abs. 2: Erfolgte die wesentliche Änderung außerhalb der Kontrolle des Herstellers? -/
  aenderungAusserhalbHerstellerkontrolle : Bool
  /-- Art. 8 Abs. 2: Wurde das veränderte Produkt anschließend auf dem Markt bereitgestellt oder
      in Betrieb genommen? -/
  nachAenderungBereitgestelltOderInBetrieb : Bool
  /-- Art. 8 Abs. 1 Buchst. c Ziff. i und iii: Gibt es einen Importeur mit Sitz in der Union? -/
  importeurInEUVorhanden : Bool
  /-- Art. 8 Abs. 1 Buchst. c Ziff. ii und iii: Gibt es einen Bevollmächtigten mit Sitz in der
      Union? -/
  bevollmaechtigterInEUVorhanden : Bool
  /-- Art. 8 Abs. 3: Kann ein in Abs. 1 genannter Wirtschaftsakteur mit Sitz in der Union
      ermittelt werden? -/
  abs1AkteurInEUErmittelbar : Bool
  /-- Art. 8 Abs. 3 Buchst. a: Hat die geschädigte Person zur Benennung aufgefordert? -/
  aufforderungDurchGeschaedigten : Bool
  /-- Art. 8 Abs. 3 Buchst. b: Antwort des Lieferanten bzw. der Online-Plattform. -/
  benennung : BenennungsAntwort
  /-- Art. 8 Abs. 4: Handelt die Online-Plattform nicht zugleich selbst als Wirtschaftsakteur? -/
  plattformIstSelbstWirtschaftsakteur : Bool
  /-- Art. 8 Abs. 4 i. V. m. Art. 6 Abs. 3 VO (EU) 2022/2065 (DSA): Präsentiert die Plattform das
      Produkt so, dass ein Durchschnittsverbraucher annehmen würde, es werde von ihr selbst oder
      unter ihrer Aufsicht/Kontrolle bereitgestellt? (`none` → offen). -/
  art6Abs3DSAErfuellt : Option Bool
deriving DecidableEq, Repr

/-- Prüft, ob eine Benennung nach Art. 8 Abs. 3 Buchst. b rechtzeitig erfolgt ist und den
    Lieferanten bzw. die Plattform enthäftet. -/
def benennungEnthaftet : BenennungsAntwort → Bool
  | .benannt frist => frist.eingehalten
  | .keineBenennung => false

/-- Bestimmt nach Art. 8 Abs. 1 bis 4 und Art. 4 Nr. 13, ob ein Akteur dem Grunde nach in den
    Kreis der haftpflichtigen Personen fällt (vorbehaltlich Fehlerhaftigkeit, Schaden, Kausalität
    und Ausschlussgründen nach Art. 11). -/
def akteurHaftbarArt8 (rolle : AkteursRolle) (lage : HaftungskaskadeLage) : Ergebnis :=
  match rolle with
  | .hersteller =>
    -- Art. 8 Abs. 1 Buchst. a (auch bei Sitz außerhalb der Union: „unbeschadet der Haftung“)
    .ja
  | .komponentenHersteller =>
    -- Art. 8 Abs. 1 Buchst. b
    if lage.komponenteUnterKontrolleUndUrsache then .ja else .nein
  | .wesentlichVeraendernder =>
    -- Art. 8 Abs. 2: nur bei wesentlicher Änderung außerhalb der Herstellerkontrolle mit
    -- anschließender Bereitstellung auf dem Markt oder Inbetriebnahme
    if !lage.aenderungAusserhalbHerstellerkontrolle || !lage.nachAenderungBereitgestelltOderInBetrieb then
      .nein
    else
      match lage.aenderungWesentlich with
      | some true => .ja
      | some false => .nein
      | none => .offen
  | .importeur =>
    -- Art. 8 Abs. 1 Buchst. c Ziff. i: nur bei Sitz des Herstellers außerhalb der Union
    if !lage.herstellerSitzInEU && lage.importeurInEUVorhanden then .ja else .nein
  | .bevollmaechtigter =>
    -- Art. 8 Abs. 1 Buchst. c Ziff. ii: nur bei Sitz des Herstellers außerhalb der Union
    if !lage.herstellerSitzInEU && lage.bevollmaechtigterInEUVorhanden then .ja else .nein
  | .fulfilmentDienstleister =>
    -- Art. 8 Abs. 1 Buchst. c Ziff. iii: streng nachrangig nur ohne EU-Importeur und ohne
    -- Bevollmächtigten
    if !lage.herstellerSitzInEU && !lage.importeurInEUVorhanden &&
       !lage.bevollmaechtigterInEUVorhanden then
      .ja
    else
      .nein
  | .postOderPaketdienst =>
    -- Art. 4 Nr. 13: Post-, Paketzustell- und Frachtverkehrsdienstleistungen sind ausdrücklich
    -- keine Fulfilment-Dienstleister
    .nein
  | .lieferant =>
    -- Art. 8 Abs. 3: nur wenn kein Abs.-1-Akteur in der EU ermittelbar, nach Aufforderung und
    -- fehlender fristgerechter Benennung binnen eines Monats
    if lage.abs1AkteurInEUErmittelbar || !lage.aufforderungDurchGeschaedigten ||
       benennungEnthaftet lage.benennung then
      .nein
    else
      .ja
  | .onlinePlattform =>
    -- Art. 8 Abs. 4: nur wenn kein eigener Wirtschaftsakteur, Abs. 3 erfüllt und Art. 6 Abs. 3
    -- DSA gegeben; handelt die Plattform selbst als Wirtschaftsakteur, richtet sich die Haftung
    -- nach jener Rolle (daher `.offen` für die bloße Plattform-Auffangrolle)
    if lage.plattformIstSelbstWirtschaftsakteur then
      .offen
    else if lage.abs1AkteurInEUErmittelbar || !lage.aufforderungDurchGeschaedigten ||
            benennungEnthaftet lage.benennung then
      .nein
    else
      match lage.art6Abs3DSAErfuellt with
      | some true => .ja
      | some false => .nein
      | none => .offen

/-- Art. 8 Abs. 1 UAbs. 2: Die Haftung des Endproduktherstellers nach Buchstabe a umfasst auch
    Schäden durch eine fehlerhafte Komponente, die unter seiner Kontrolle integriert oder verbunden
    wurde. -/
def endherstellerHaftetFuerKomponente (komponenteUnterHerstellerkontrolle : Bool) : Bool :=
  komponenteUnterHerstellerkontrolle

/-- Art. 8 Abs. 5: Nationale Entschädigungssysteme sind lediglich fakultativ („können“). -/
def nationalesEntschaedigungssystemVerpflichtend : Bool := false

/-! ## 2. Gerichtliche Offenlegung von Beweismitteln (Art. 9) -/

/-- Antrag auf gerichtliche Offenlegung von Beweismitteln durch den Beklagten (Art. 9 Abs. 1, 3, 4)
    oder spiegelbildlich durch den Kläger (Art. 9 Abs. 2, 3, 4). -/
structure OffenlegungsAntrag where
  /-- Kläger (Abs. 1): Plausibilität des Schadensersatzanspruchs ausreichend gestützt;
      Beklagter (Abs. 2): Bedarf zur Verteidigung ausreichend nachgewiesen. -/
  anspruchOderBedarfAusreichendGestuetzt : Option Bool
  /-- Relevante Beweismittel befinden sich in der Verfügungsgewalt der gegnerischen Partei. -/
  relevanteBeweismittelInVerfuegungsgewalt : Option Bool
  /-- Abs. 3 und 4: Offenlegung ist unter Berücksichtigung aller berechtigten Interessen (inkl.
      Geschäftsgeheimnisse und Dritter) erforderlich und verhältnismäßig. -/
  erforderlichUndVerhaeltnismaessig : Option Bool
deriving DecidableEq, Repr

/-- Prüft die gerichtliche Offenlegungspflicht nach Art. 9 Abs. 1 bis 4. -/
def offenlegungspflichtArt9 (a : OffenlegungsAntrag) : Ergebnis :=
  match a.anspruchOderBedarfAusreichendGestuetzt,
        a.relevanteBeweismittelInVerfuegungsgewalt,
        a.erforderlichUndVerhaeltnismaessig with
  | some false, _, _ => .nein
  | _, some false, _ => .nein
  | _, _, some false => .nein
  | some true, some true, some true => .ja
  | _, _, _ => .offen

/-- Art. 9 Abs. 5: Befugnis des Gerichts zu spezifischen Geheimnisschutzmaßnahmen bei
    Geschäftsgeheimnissen oder mutmaßlichen Geschäftsgeheimnissen. -/
def gerichtlicheGeheimnisschutzBefugnis (geschaeftsgeheimnisOderMutmasslich : Bool) : Bool :=
  geschaeftsgeheimnisOderMutmasslich

/-- Art. 9 Abs. 6: Ermächtigung zur Anordnung leicht zugänglicher und verständlicher Vorlageform,
    sofern hinsichtlich Kosten und Aufwand verhältnismäßig. -/
def leichtVerstaendlicheVorlageZulaessig (kostenUndAufwandVerhaeltnismaessig : Option Bool) :
    Ergebnis :=
  match kostenUndAufwandVerhaeltnismaessig with
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## 3. Beweislast und Beweisvermutungen (Art. 10) -/

/-- Hilfsfunktion: logische Disjunktion dreiwertiger Ergebnisse (`ja` dominiert, dann `offen`,
    sonst `nein`). -/
def ergebnisOder : Ergebnis → Ergebnis → Ergebnis
  | .ja, _ => .ja
  | _, .ja => .ja
  | .offen, _ => .offen
  | _, .offen => .offen
  | .nein, .nein => .nein

/-- Hilfsfunktion: logische Konjunktion dreiwertiger Ergebnisse (`nein` dominiert, dann `offen`,
    sonst `ja`). -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .offen, _ => .offen
  | _, .offen => .offen
  | .ja, .ja => .ja

/-- Überführt ein `Option Bool` ehrlich in `Ergebnis`. -/
def optionZuErgebnis : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Beweislage im Prozess nach Art. 10 Abs. 1 bis 5. -/
structure BeweislageArt10 where
  /-- Art. 10 Abs. 1: Direkter Beweis der Fehlerhaftigkeit gelungen. -/
  fehlerDirektBewiesen : Bool
  /-- Art. 10 Abs. 1: Direkter Beweis des Schadens gelungen. -/
  schadenBewiesen : Bool
  /-- Art. 10 Abs. 1: Direkter Beweis des ursächlichen Zusammenhangs gelungen. -/
  kausalitaetDirektBewiesen : Bool
  /-- Art. 10 Abs. 2 Buchst. a: Beklagter unterlässt Offenlegung relevanter Beweismittel nach
      Art. 9 Abs. 1. -/
  offenlegungNachArt9Abs1Unterlassen : Bool
  /-- Art. 10 Abs. 2 Buchst. b: Produkt verstößt gegen verbindliche Produktsicherheitsanforderungen
      mit Schutzzweck gegen das eingetretene Schadensrisiko. -/
  sicherheitsverstossMitSchutzzweck : Option Bool
  /-- Art. 10 Abs. 2 Buchst. c: Schaden durch offensichtliche Funktionsstörung bei
      vernünftigerweise vorhersehbarem Gebrauch oder unter gewöhnlichen Umständen verursacht. -/
  offensichtlicheFunktionsstoerung : Option Bool
  /-- Art. 10 Abs. 3: Entstandener Schaden ist seiner Art nach typischerweise auf den
      betreffenden Fehler zurückzuführen. -/
  schadenTypischerweiseDurchFehler : Option Bool
  /-- Art. 10 Abs. 4 Buchst. a: Trotz Offenlegung nach Art. 9 übermäßige Beweisschwierigkeit
      insbesondere wegen technischer oder wissenschaftlicher Komplexität. -/
  uebermaessigeSchwierigkeitKomplexitaet : Option Bool
  /-- Art. 10 Abs. 4 Buchst. b (Var. 1): Kläger weist Wahrscheinlichkeit der Fehlerhaftigkeit
      nach. -/
  fehlerWahrscheinlich : Option Bool
  /-- Art. 10 Abs. 4 Buchst. b (Var. 2): Kläger weist Wahrscheinlichkeit der Kausalität nach. -/
  kausalitaetWahrscheinlich : Option Bool
  /-- Art. 10 Abs. 5: Beklagter hat die Fehlervermutung bzw. -annahme widerlegt. -/
  fehlerVermutungWiderlegt : Bool
  /-- Art. 10 Abs. 5: Beklagter hat die Kausalitätsvermutung bzw. -annahme widerlegt. -/
  kausalitaetsVermutungWiderlegt : Bool
deriving DecidableEq, Repr

/-- Prüft nach Art. 10 Abs. 1, 2, 4 und 5, ob die Fehlerhaftigkeit des Produkts bewiesen oder
    unwiderlegt vermutet bzw. angenommen wird. -/
def fehlerhaftigkeitBeweisArt10 (b : BeweislageArt10) : Ergebnis :=
  if b.fehlerDirektBewiesen then
    .ja
  else if b.fehlerVermutungWiderlegt then
    .nein
  else
    let v2a : Ergebnis := if b.offenlegungNachArt9Abs1Unterlassen then .ja else .nein
    let v2b : Ergebnis := optionZuErgebnis b.sicherheitsverstossMitSchutzzweck
    let v2c : Ergebnis := optionZuErgebnis b.offensichtlicheFunktionsstoerung
    let v4  : Ergebnis := ergebnisUnd
      (optionZuErgebnis b.uebermaessigeSchwierigkeitKomplexitaet)
      (optionZuErgebnis b.fehlerWahrscheinlich)
    ergebnisOder v2a (ergebnisOder v2b (ergebnisOder v2c v4))

/-- Prüft nach Art. 10 Abs. 1, 3, 4 und 5, ob der ursächliche Zusammenhang bewiesen oder
    unwiderlegt vermutet bzw. angenommen wird. Beachte, dass Art. 10 Abs. 3 die Feststellung der
    Fehlerhaftigkeit voraussetzt. -/
def kausalitaetBeweisArt10 (b : BeweislageArt10) : Ergebnis :=
  if b.kausalitaetDirektBewiesen then
    .ja
  else if b.kausalitaetsVermutungWiderlegt then
    .nein
  else
    let v3 : Ergebnis := ergebnisUnd
      (fehlerhaftigkeitBeweisArt10 b)
      (optionZuErgebnis b.schadenTypischerweiseDurchFehler)
    let v4 : Ergebnis := ergebnisUnd
      (optionZuErgebnis b.uebermaessigeSchwierigkeitKomplexitaet)
      (optionZuErgebnis b.kausalitaetWahrscheinlich)
    ergebnisOder v3 v4

/-- Gesamtprüfung der drei Beweistatbestände des Art. 10 Abs. 1 (Fehlerhaftigkeit, Schaden,
    Kausalität) einschließlich der Vermutungen und Annahmen nach Abs. 2 bis 5. -/
def beweislastErfuelltArt10 (b : BeweislageArt10) : Ergebnis :=
  if !b.schadenBewiesen then
    .nein
  else
    ergebnisUnd (fehlerhaftigkeitBeweisArt10 b) (kausalitaetBeweisArt10 b)

/-! ## 4. Gesamtschuldnerische Haftung, KMU-Rückgriffsverzicht und Mitverschulden (Art. 12–14) -/

/-- Art. 12 Abs. 1: Ab zwei für denselben Schaden haftbaren Wirtschaftsakteuren besteht
    gesamtschuldnerische Haftung. -/
def gesamtschuldnerischeHaftung (anzahlHaftbareAkteure : Nat) : Bool :=
  anzahlHaftbareAkteure ≥ 2

/-- Art. 12 Abs. 2 i. V. m. Art. 14: Prüft, ob dem Endprodukthersteller ein Rückgriffsrecht gegen
    den Hersteller einer fehlerhaften Softwarekomponente zusteht. Es entfällt nur bei kumulativem
    Vorliegen von (a) Kleinst- oder Kleinunternehmensstatus (inkl. Partner- und verbundener
    Unternehmen nach Empfehlung 2003/361/EG) beim Inverkehrbringen und (b) vertraglichem
    Rückgriffsverzicht. -/
def rueckgriffsrechtSoftwareKomponente
    (komponentenHerstellerKleinstOderKleinInklVerbund : Option Bool)
    (vertraglicherRueckgriffsverzicht : Bool) : Ergebnis :=
  if !vertraglicherRueckgriffsverzicht then
    .ja
  else
    match komponentenHerstellerKleinstOderKleinInklVerbund with
    | some true => .nein
    | some false => .ja
    | none => .offen

/-- Ergebnis der Haftungsminderungsprüfung nach Art. 13 Abs. 1 und 2. -/
inductive HaftungsminderungErgebnis where
  | keineMinderung
  | minderungOderEntfallMoeglich
  | offen
deriving DecidableEq, Repr

/-- Prüft nach Art. 13 Abs. 1 und 2, ob die Haftung eines Wirtschaftsakteurs gemindert werden oder
    entfallen kann:
    * Bloße Handlungen oder Unterlassungen Dritter (Abs. 1, z. B. Cyberangriff auf eine
      Sicherheitslücke nach ErwG 55) führen niemals zu einer Haftungsminderung.
    * Ein Verschulden der geschädigten Person oder einer ihr zurechenbaren Person (Abs. 2) kann
      eine Minderung oder den Entfall begründen; ist das Mitverschulden ungeklärt (`none`),
      bleibt das Ergebnis `.offen`. -/
def haftungsminderungArt13 (_drittverursachung : Bool)
    (mitverschuldenGeschaedigterOderZurechenbar : Option Bool) : HaftungsminderungErgebnis :=
  match mitverschuldenGeschaedigterOderZurechenbar with
  | some true => .minderungOderEntfallMoeglich
  | some false => .keineMinderung
  | none => .offen

/-! ## Beweise, Grenzfälle und Struktursätze -/

/-- Basis-Sachverhalt für Drittlands-Hersteller mit EU-Importeur. -/
private def beispielDrittlandMitImporteur : HaftungskaskadeLage where
  herstellerSitzInEU := false
  komponenteUnterKontrolleUndUrsache := true
  aenderungWesentlich := some true
  aenderungAusserhalbHerstellerkontrolle := true
  nachAenderungBereitgestelltOderInBetrieb := true
  importeurInEUVorhanden := true
  bevollmaechtigterInEUVorhanden := false
  abs1AkteurInEUErmittelbar := true
  aufforderungDurchGeschaedigten := true
  benennung := .keineBenennung
  plattformIstSelbstWirtschaftsakteur := false
  art6Abs3DSAErfuellt := some true

/-- Struktursatz zu Art. 8 Abs. 1 Buchst. c Ziff. iii: Sobald ein Importeur oder ein
    Bevollmächtigter seinen Sitz in der Union hat, ist der Fulfilment-Dienstleister niemals
    haftbar (strikte Nachrangigkeit). -/
theorem art8_1_c_iii_fulfilment_streng_nachrangig (lage : HaftungskaskadeLage)
    (h : lage.importeurInEUVorhanden = true ∨ lage.bevollmaechtigterInEUVorhanden = true) :
    akteurHaftbarArt8 .fulfilmentDienstleister lage = .nein := by
  unfold akteurHaftbarArt8
  rcases h with hi | hb
  · simp [hi]
  · simp [hb]

/-- B1-Befundkandidat (Drittlands-Direktversand ohne EU-Haftungsschuldner nach Art. 8 i. V. m.
    Art. 4 Nr. 13):
    Bestellt ein Verbraucher über eine transparente Online-Plattform (Drittanbieter klar
    gekennzeichnet, sodass Art. 6 Abs. 3 DSA nicht erfüllt ist) ein fehlerhaftes Produkt direkt
    bei einem Hersteller mit Sitz außerhalb der Union, wobei kein EU-Importeur, kein
    Bevollmächtigter, kein Fulfilment-Dienstleister (sondern bloß ein nach Art. 4 Nr. 13
    ausgeschlossener Paketzustelldienst) und kein EU-Lieferant eingeschaltet sind, haftet kein
    einziger sekundärer EU-Akteur (`.nein`). Der Geschädigte bleibt auf den Drittlands-Hersteller
    oder ein nach Art. 8 Abs. 5 nur fakultatives nationales Entschädigungssystem verwiesen. -/
theorem art8_direktversand_drittland_kein_eu_haftender :
    let direktversand : HaftungskaskadeLage := {
      herstellerSitzInEU := false
      komponenteUnterKontrolleUndUrsache := false
      aenderungWesentlich := some false
      aenderungAusserhalbHerstellerkontrolle := false
      nachAenderungBereitgestelltOderInBetrieb := false
      importeurInEUVorhanden := false
      bevollmaechtigterInEUVorhanden := false
      abs1AkteurInEUErmittelbar := false
      aufforderungDurchGeschaedigten := true
      benennung := .keineBenennung
      plattformIstSelbstWirtschaftsakteur := false
      art6Abs3DSAErfuellt := some false
    }
    -- Kein EU-Importeur, kein Bevollmächtigter, kein Paketzusteller, keine transparente Plattform
    akteurHaftbarArt8 .importeur direktversand = .nein ∧
    akteurHaftbarArt8 .bevollmaechtigter direktversand = .nein ∧
    akteurHaftbarArt8 .postOderPaketdienst direktversand = .nein ∧
    akteurHaftbarArt8 .onlinePlattform direktversand = .nein ∧
    -- Gegenprobe: ist Art. 6 Abs. 3 DSA erfüllt (Anschein eigener Bereitstellung), haftet die
    -- Online-Plattform; bei Unklarheit ehrlich `.offen`
    akteurHaftbarArt8 .onlinePlattform { direktversand with art6Abs3DSAErfuellt := some true } = .ja ∧
    akteurHaftbarArt8 .onlinePlattform { direktversand with art6Abs3DSAErfuellt := none } = .offen ∧
    -- Der Drittlands-Hersteller selbst bleibt zwar materiell haftbar, nationale Auffangsysteme
    -- sind nach Art. 8 Abs. 5 aber nicht verpflichtend
    akteurHaftbarArt8 .hersteller direktversand = .ja ∧
    nationalesEntschaedigungssystemVerpflichtend = false := by
  decide

/-- Art. 8 Abs. 1–4: Vollständige Kaskaden-, Frist- und Grenzfälle (einschließlich beidseitiger
    1-Monats-Grenze `⟨1, 0⟩` vs. `⟨1, 1⟩` beim Lieferanten, Vorlieferanten-Benennung und
    wesentlicher Änderung nach Art. 8 Abs. 2). -/
theorem art8_kaskade_und_monatsfrist_grenzen :
    let ohneEUAbs1 : HaftungskaskadeLage := {
      beispielDrittlandMitImporteur with
      importeurInEUVorhanden := false
      bevollmaechtigterInEUVorhanden := false
      abs1AkteurInEUErmittelbar := false
    }
    -- Primär- und Sekundärstufe mit EU-Importeur
    akteurHaftbarArt8 .hersteller beispielDrittlandMitImporteur = .ja ∧
    akteurHaftbarArt8 .komponentenHersteller beispielDrittlandMitImporteur = .ja ∧
    akteurHaftbarArt8 .importeur beispielDrittlandMitImporteur = .ja ∧
    akteurHaftbarArt8 .fulfilmentDienstleister beispielDrittlandMitImporteur = .nein ∧
    -- Ohne Importeur und Bevollmächtigten rückt Fulfilment-Dienstleister ein
    akteurHaftbarArt8 .fulfilmentDienstleister ohneEUAbs1 = .ja ∧
    -- Beidseitige 1-Monats-Grenze für den Lieferanten (Art. 8 Abs. 3 Buchst. b)
    akteurHaftbarArt8 .lieferant { ohneEUAbs1 with benennung := .benannt ⟨0, 29⟩ } = .nein ∧
    akteurHaftbarArt8 .lieferant { ohneEUAbs1 with benennung := .benannt ⟨1, 0⟩ } = .nein ∧
    akteurHaftbarArt8 .lieferant { ohneEUAbs1 with benennung := .benannt ⟨1, 1⟩ } = .ja ∧
    akteurHaftbarArt8 .lieferant { ohneEUAbs1 with benennung := .benannt ⟨2, 0⟩ } = .ja ∧
    akteurHaftbarArt8 .lieferant { ohneEUAbs1 with benennung := .keineBenennung } = .ja ∧
    -- Ohne Aufforderung oder bei ermittelbarem EU-Abs.-1-Akteur haftet der Lieferant nicht
    akteurHaftbarArt8 .lieferant { ohneEUAbs1 with aufforderungDurchGeschaedigten := false } = .nein ∧
    akteurHaftbarArt8 .lieferant beispielDrittlandMitImporteur = .nein ∧
    -- Wesentliche Änderung (Art. 8 Abs. 2): außerhalb Kontrolle → Hersteller; innerhalb → nein;
    -- unklare Wesentlichkeit → offen
    akteurHaftbarArt8 .wesentlichVeraendernder beispielDrittlandMitImporteur = .ja ∧
    akteurHaftbarArt8 .wesentlichVeraendernder
      { beispielDrittlandMitImporteur with aenderungAusserhalbHerstellerkontrolle := false } = .nein ∧
    akteurHaftbarArt8 .wesentlichVeraendernder
      { beispielDrittlandMitImporteur with aenderungWesentlich := none } = .offen ∧
    -- Art. 8 Abs. 1 UAbs. 2: Endhersteller haftet für kontrollierte Komponenten
    endherstellerHaftetFuerKomponente true = true ∧
    endherstellerHaftetFuerKomponente false = false := by
  decide

/-- Art. 9: Offenlegung auf Antrag (Kläger und Beklagter), Geschäftsgeheimnisschutz und leicht
    verständliche Vorlageform mit ehrlichem `.offen` bei ungeklärten Wertungen. -/
theorem art9_offenlegung_beispiele :
    offenlegungspflichtArt9 ⟨some true, some true, some true⟩ = .ja ∧
    offenlegungspflichtArt9 ⟨some false, some true, some true⟩ = .nein ∧
    offenlegungspflichtArt9 ⟨some true, some false, some true⟩ = .nein ∧
    offenlegungspflichtArt9 ⟨some true, some true, some false⟩ = .nein ∧
    offenlegungspflichtArt9 ⟨some true, some true, none⟩ = .offen ∧
    offenlegungspflichtArt9 ⟨none, some true, some true⟩ = .offen ∧
    gerichtlicheGeheimnisschutzBefugnis true = true ∧
    gerichtlicheGeheimnisschutzBefugnis false = false ∧
    leichtVerstaendlicheVorlageZulaessig (some true) = .ja ∧
    leichtVerstaendlicheVorlageZulaessig (some false) = .nein ∧
    leichtVerstaendlicheVorlageZulaessig none = .offen := by
  decide

/-- Struktursatz zu Art. 10 Abs. 5: Gelingt dem Kläger kein direkter Beweis und widerlegt der
    Beklagte die Fehlerhaftigkeitsvermutung bzw. -annahme, scheitert der Fehlerhaftigkeitsnachweis
    ungeachtet aller Vermutungstatbestände der Absätze 2 und 4. -/
theorem art10_5_widerlegung_hebt_fehlervermutung_auf (b : BeweislageArt10)
    (hDirekt : b.fehlerDirektBewiesen = false) (hWider : b.fehlerVermutungWiderlegt = true) :
    fehlerhaftigkeitBeweisArt10 b = .nein := by
  simp [fehlerhaftigkeitBeweisArt10, hDirekt, hWider]

/-- Struktursatz zu Art. 10 Abs. 5: Gelingt dem Kläger kein direkter Kausalitätsbeweis und
    widerlegt der Beklagte die Kausalitätsvermutung bzw. -annahme, scheitert der
    Kausalitätsnachweis. -/
theorem art10_5_widerlegung_hebt_kausalitaetsvermutung_auf (b : BeweislageArt10)
    (hDirekt : b.kausalitaetDirektBewiesen = false)
    (hWider : b.kausalitaetsVermutungWiderlegt = true) :
    kausalitaetBeweisArt10 b = .nein := by
  simp [kausalitaetBeweisArt10, hDirekt, hWider]

/-- Art. 10 Abs. 1 bis 5: Alle drei Fehlervermutungen (Offenlegungsverweigerung, Sicherheitsverstoß,
    offensichtliche Funktionsstörung), verkettete Kausalitätsvermutung (Abs. 3),
    Komplexitätsannahme (Abs. 4) sowie Widerlegung (Abs. 5) und ehrliches `.offen`. -/
theorem art10_beweisvermutungen_und_komplexitaet :
    let leer : BeweislageArt10 := {
      fehlerDirektBewiesen := false
      schadenBewiesen := true
      kausalitaetDirektBewiesen := false
      offenlegungNachArt9Abs1Unterlassen := false
      sicherheitsverstossMitSchutzzweck := some false
      offensichtlicheFunktionsstoerung := some false
      schadenTypischerweiseDurchFehler := some false
      uebermaessigeSchwierigkeitKomplexitaet := some false
      fehlerWahrscheinlich := some false
      kausalitaetWahrscheinlich := some false
      fehlerVermutungWiderlegt := false
      kausalitaetsVermutungWiderlegt := false
    }
    -- Ohne Beweis und ohne Vermutungstatbestand → nein
    beweislastErfuelltArt10 leer = .nein ∧
    -- Abs. 2 Buchst. a (unterlassene Offenlegung) + Abs. 3 (typischer Schaden) → ja
    beweislastErfuelltArt10 { leer with
      offenlegungNachArt9Abs1Unterlassen := true
      schadenTypischerweiseDurchFehler := some true } = .ja ∧
    -- Abs. 2 Buchst. b (Sicherheitsverstoß mit Schutzzweck) + direkter Kausalitätsbeweis → ja
    beweislastErfuelltArt10 { leer with
      sicherheitsverstossMitSchutzzweck := some true
      kausalitaetDirektBewiesen := true } = .ja ∧
    -- Abs. 2 Buchst. c (offensichtliche Funktionsstörung) + Abs. 3 → ja
    beweislastErfuelltArt10 { leer with
      offensichtlicheFunktionsstoerung := some true
      schadenTypischerweiseDurchFehler := some true } = .ja ∧
    -- Abs. 3 allein ohne festgestellte Fehlerhaftigkeit reicht nicht
    kausalitaetBeweisArt10 { leer with schadenTypischerweiseDurchFehler := some true } = .nein ∧
    -- Abs. 4: technische/wissenschaftliche Komplexität + Wahrscheinlichkeit für Fehler und
    -- Kausalität → ja; ohne Wahrscheinlichkeit → nein; bei ungeklärter Komplexität → offen
    beweislastErfuelltArt10 { leer with
      uebermaessigeSchwierigkeitKomplexitaet := some true
      fehlerWahrscheinlich := some true
      kausalitaetWahrscheinlich := some true } = .ja ∧
    beweislastErfuelltArt10 { leer with
      uebermaessigeSchwierigkeitKomplexitaet := some true
      fehlerWahrscheinlich := some true
      kausalitaetWahrscheinlich := some false } = .nein ∧
    beweislastErfuelltArt10 { leer with
      uebermaessigeSchwierigkeitKomplexitaet := none
      fehlerWahrscheinlich := some true
      kausalitaetWahrscheinlich := some true } = .offen ∧
    -- Abs. 5: Widerlegung der Fehlervermutung trotz Offenlegungsverweigerung → nein
    beweislastErfuelltArt10 { leer with
      offenlegungNachArt9Abs1Unterlassen := true
      schadenTypischerweiseDurchFehler := some true
      fehlerVermutungWiderlegt := true } = .nein ∧
    -- Ohne Schadensbeweis (Abs. 1) nie erfüllt
    beweislastErfuelltArt10 { leer with
      schadenBewiesen := false
      fehlerDirektBewiesen := true
      kausalitaetDirektBewiesen := true } = .nein := by
  decide

/-- Struktursatz zu Art. 13 Abs. 1: Eine bloße Handlung oder Unterlassung eines Dritten (z. B.
    Ausnutzung einer Cybersicherheitslücke nach ErwG 55) mindert die Haftung des
    Wirtschaftsakteurs niemals, solange kein Mitverschulden der geschädigten Person vorliegt. -/
theorem art13_1_drittverursachung_mindert_nie (dritt : Bool) :
    haftungsminderungArt13 dritt (some false) = .keineMinderung := by
  rfl

/-- Art. 12, Art. 13 und Art. 14: Beidseitige Gesamtschuld-Grenze (`1` vs. `2` Akteure),
    KMU-Software-Rückgriffsverzicht nach Art. 12 Abs. 2 und Mitverschulden nach Art. 13 Abs. 2. -/
theorem art12_art13_gesamtschuld_und_mitverschulden :
    -- Gesamtschuld ab 2 Akteuren (Art. 12 Abs. 1)
    gesamtschuldnerischeHaftung 0 = false ∧
    gesamtschuldnerischeHaftung 1 = false ∧
    gesamtschuldnerischeHaftung 2 = true ∧
    gesamtschuldnerischeHaftung 3 = true ∧
    -- KMU-Softwarekomponenten-Rückgriffsverzicht (Art. 12 Abs. 2 vs. Art. 14)
    rueckgriffsrechtSoftwareKomponente (some true) true = .nein ∧
    rueckgriffsrechtSoftwareKomponente (some true) false = .ja ∧
    rueckgriffsrechtSoftwareKomponente (some false) true = .ja ∧
    rueckgriffsrechtSoftwareKomponente none true = .offen ∧
    -- Drittverursachung vs. Mitverschulden (Art. 13 Abs. 1–2)
    haftungsminderungArt13 true (some false) = .keineMinderung ∧
    haftungsminderungArt13 false (some true) = .minderungOderEntfallMoeglich ∧
    haftungsminderungArt13 true (some true) = .minderungOderEntfallMoeglich ∧
    haftungsminderungArt13 true none = .offen := by
  decide

end EuLawLean.Produkthaftung
