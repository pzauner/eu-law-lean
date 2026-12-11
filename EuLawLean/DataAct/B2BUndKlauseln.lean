import EuLawLean.DataAct.DatenzugangUndKMU

/-!
# Data Act: B2B-FRAND, Gegenleistung und missbräuchliche Vertragsklauseln (Art. 8, 9, 12, 13, 50 VO (EU) 2023/2854)

Fassung: Konsolidierte Fassung vom 22. 12. 2023 (`02023R2854-20231222`, inkl. Berichtigung
ABl. L, 2025/90691 vom 9. 9. 2025) der Verordnung (EU) 2023/2854 vom 13. Dezember 2023
(Datenverordnung / Data Act); Erwägungsgründe aus der Erstfassung ABl. L, 2023/2854 vom
22. 12. 2023 (`32023R2854`).

Modelliert:
* Art. 50 UAbs. 2, 4, 5 und 6: zeitlicher Anwendungsbereich von Kapitel III und Kapitel IV.
  * Kapitel III gilt systematisch für Datenbereitstellungspflichten nach Art. 5 Data Act selbst
    ab dem allgemeinen Geltungsbeginn am 12. September 2025 (Art. 5 Abs. 1 Satz 2, Art. 8 Abs. 1
    i. V. m. Art. 12 Abs. 1 und Art. 50 UAbs. 2), obwohl der Data Act bereits am 11. Januar 2024
    in Kraft trat; Art. 50 UAbs. 4 beschränkt Kapitel III allein für *sonstiges* Unionsrecht oder
    im Einklang mit Unionsrecht erlassenes nationales Recht auf Rechtsvorschriften, die nach dem
    12. September 2025 (`> 20250912`) in Kraft treten (vgl. auch Art. 44 Abs. 1).
  * Kapitel IV gilt für Verträge, die nach dem 12. September 2025 (`> 20250912`) geschlossen
    wurden (Art. 50 UAbs. 5), sowie ab dem 12. September 2027 auch für Altverträge vom oder vor
    dem 12. September 2025, wenn sie unbefristet sind (UAbs. 6 Buchst. a) oder ihre Geltungsdauer
    frühestens zehn Jahre nach dem 11. Januar 2024, also ab dem 11. Januar 2034, endet
    (UAbs. 6 Buchst. b).
* Art. 8 Abs. 1 bis 4 und Art. 12 Abs. 1 bis 2: Verpflichtung zur B2B-Datenbereitstellung zu
  fairen, angemessenen, nichtdiskriminierenden (FRAND) und transparenten Bedingungen;
  Diskriminierungsverbot zwischen vergleichbaren Kategorien von Datenempfängern einschließlich
  Partnerunternehmen oder verbundenen Unternehmen des Dateninhabers; Ausschluss exklusiver
  Bereitstellung ohne Nutzerverlangen; Unabdingbarkeit von Kapitel III zum Nachteil einer Partei
  oder des Nutzers.
* Art. 9 Abs. 1, 2, 4 und 6: angemessene und diskriminierungsfreie Gegenleistung, die im Regelfall
  eine Marge enthalten darf (Abs. 1); strenge Kostenobergrenze ohne Marge (maximal die
  Bereitstellungskosten nach Abs. 2 Buchst. a) für KMU und gemeinnützige Forschungseinrichtungen
  ohne Nicht-KMU-Partner- oder Verbundunternehmen (Abs. 4); Vorrang strengeren Unions- oder
  nationalen Rechts mit Ausschluss oder geringerer Obergrenze (Abs. 6).
* Art. 13 Abs. 1 bis 9 (i. V. m. ErwG 62): Unverbindlichkeit missbräuchlicher, einseitig
  auferlegter B2B-Vertragsklauseln zu Datenzugang, Datennutzung, Haftung und Rechtsbehelfen;
  Bereichsausnahmen für unionsrechtskonforme Klauseln (Abs. 2), individuell ausgehandelte Klauseln
  (Abs. 6) sowie Hauptgegenstand und Preisangemessenheit (Abs. 8); Beweislast der einbringenden
  Partei und Verbot der Selbstberufung auf Art. 13 (Abs. 6 Satz 2 und 3); schwarze Liste stets
  missbräuchlicher Klauseln (Abs. 4 Buchst. a bis c); graue Liste vermuteter Missbräuchlichkeit
  (Abs. 5 Buchst. a bis g samt Unterabsatz-2-Rückausnahme für unbefristete Verträge);
  Generalklausel (Abs. 3); Abtrennbarkeit des Restvertrags (Abs. 7) und Unabdingbarkeit (Abs. 9).

Lesarten:
* `LesartGraueListe` zu Art. 13 Abs. 5: **Standardlesart** ist `LesartGraueListe.vermutungErwG62`
  (widerlegliche Vermutung der Missbräuchlichkeit im Einklang mit ErwG 62 und den übrigen
  Sprachfassungen, z. B. engl. „presumed to be unfair“, franz. „est présumée abusive“; nach
  ständiger EuGH-Rechtsprechung zur einheitlichen Auslegung bei Sprachdivergenzen, vgl. EuGH
  *Rockfon*, Rs. C-449/93, ist anhand von Systematik, Zielsetzung und ErwG 62 auszulegen).
  `LesartGraueListe.wortlautDeutsch` wird lediglich als dokumentierte redaktionelle Textabweichung
  der deutschen Sprachfassung („gilt als missbräuchlich“ ohne „vermutet“) mitgeführt und stellt
  keine gleichberechtigte Auslegungsoption dar.

Nicht modelliert:
* Berücksichtigung von Umfang, Format und Art der Daten (Art. 9 Abs. 3), Berechnung einer
  „angemessenen“ Marge nach den Kommissionsleitlinien (Art. 9 Abs. 5) und detaillierte
  Offenlegungspflichten zur Berechnungsgrundlage (Art. 9 Abs. 7).
* Streitbeilegungsstellen (Art. 10), technische Schutzmaßnahmen gegen unbefugte Nutzung (Art. 11)
  sowie unverbindliche Mustervertragsklauseln der Kommission (Art. 41).
* Inhaltliche Bewertung unbestimmter Rechtsbegriffe („fair“, „angemessen“, „transparent“, „grobe
  Abweichung von der guten Geschäftspraxis“, „stichhaltige Begründung“, „abtrennbar“): diese
  werden als `Option Bool` übergeben und führen bei `none` ehrlich zu `Ergebnis.offen`.
* Nationales Vertragsrecht über Vertragsschluss, Sittenwidrigkeit oder Rechtsfolgen der
  Unwirksamkeit jenseits von Art. 13 Abs. 1 und 7.
-/

namespace EuLawLean.DataAct

open EuLawLean

/-! ## Wörtliche Zitate (`02023R2854-20231222`; ErwG 62 aus `32023R2854`) -/

def art8_1 : Zitat := zitat "02023R2854-20231222" "Art. 8 Abs. 1"
  "Ist im Rahmen von Geschäftsbeziehungen zwischen Unternehmen ein Dateninhaber nach Artikel 5 \
  oder nach anderem anwendbaren Unionsrecht oder nach im Einklang mit dem Unionsrecht erlassenen \
  nationalen Recht verpflichtet, einem Datenempfänger Daten bereitzustellen, so vereinbart er mit \
  einem Datenempfänger die Ausgestaltung für die Bereitstellung der Daten und stellt diese zu \
  fairen, angemessenen und nichtdiskriminierenden Bedingungen und in transparenter Weise im \
  Einklang mit dem vorliegenden Kapitel und dem Kapitel IV bereit."

def art8_2 : Zitat := zitat "02023R2854-20231222" "Art. 8 Abs. 2"
  "Eine Vertragsklausel in Bezug auf den Datenzugang und die Datennutzung oder die Haftung und \
  Rechtsbehelfe bei Verletzung oder Beendigung datenbezogener Pflichten ist nicht bindend, wenn \
  sie eine missbräuchliche Vertragsklausel im Sinne des Artikels 13 darstellt oder wenn sie zum \
  Nachteil des Nutzers die Ausübung der Rechte des Nutzers nach Kapitel II ausschließt, davon \
  abweicht oder deren Wirkung abändert."

def art8_3 : Zitat := zitat "02023R2854-20231222" "Art. 8 Abs. 3"
  "Ein Dateninhaber darf in Bezug auf die Modalitäten der Bereitstellung von Daten nicht zwischen \
  vergleichbaren Kategorien von Datenempfängern, einschließlich Partnerunternehmen oder \
  verbundenen Unternehmen des Dateninhabers, diskriminieren."

def art8_4 : Zitat := zitat "02023R2854-20231222" "Art. 8 Abs. 4"
  "Daten dürfen einem Datenempfänger vom Dateninhaber – auch exklusiv – nur dann bereitgestellt \
  werden, wenn der Nutzer dies gemäß Kapitel II verlangt hat."

def art9_1 : Zitat := zitat "02023R2854-20231222" "Art. 9 Abs. 1"
  "Jede Gegenleistung, die zwischen einem Dateninhaber und einem Datenempfänger für die \
  Bereitstellung von Daten im Rahmen von Geschäftsbeziehungen zwischen Unternehmen vereinbart \
  wird, muss diskriminierungsfrei und angemessen sein, und darf eine Marge enthalten."

def art9_2_a : Zitat := zitat "02023R2854-20231222" "Art. 9 Abs. 2 Buchst. a"
  "angefallene Kosten für die Bereitstellung der Daten, einschließlich insbesondere der \
  notwendigen Kosten für die Formatierung der Daten, die Verbreitung auf elektronischem Wege und \
  die Speicherung;"

def art9_2_b : Zitat := zitat "02023R2854-20231222" "Art. 9 Abs. 2 Buchst. b"
  "gegebenenfalls Investitionen in die Erhebung und Generierung von Daten, wobei berücksichtigt \
  wird, ob andere Parteien zur Beschaffung, Generierung oder Erhebung der betreffenden Daten \
  beigetragen haben."

def art9_4 : Zitat := zitat "02023R2854-20231222" "Art. 9 Abs. 4"
  "Ist der Datenempfänger ein KMU oder eine gemeinnützige Forschungseinrichtung und hat der \
  betreffende Datenempfänger keine Partnerunternehmen oder verbundenen Unternehmen, die nicht als \
  KMU gelten, so darf eine Gegenleistung die in Absatz 2 Buchstabe a aufgeführten Kosten nicht \
  übersteigen."

def art9_6 : Zitat := zitat "02023R2854-20231222" "Art. 9 Abs. 6"
  "Dieser Artikel steht dem nicht entgegen, dass Unionsrecht oder im Einklang mit Unionsrecht \
  erlassene nationale Rechtsvorschriften eine Gegenleistung für die Bereitstellung von Daten \
  ausschließen oder eine geringere Gegenleistung vorsehen."

def art12_1 : Zitat := zitat "02023R2854-20231222" "Art. 12 Abs. 1"
  "Dieses Kapitel gilt, wenn ein Dateninhaber im Rahmen von Geschäftsbeziehungen zwischen \
  Unternehmen nach Artikel 5 oder nach geltendem Unionsrecht oder nach im Einklang mit \
  Unionsrecht erlassenen nationalen Rechtsvorschriften verpflichtet ist, einem Datenempfänger \
  Daten bereitzustellen."

def art12_2 : Zitat := zitat "02023R2854-20231222" "Art. 12 Abs. 2"
  "Eine Vertragsklausel in einer Datenweitergabevereinbarung, die zum Nachteil einer Partei oder \
  gegebenenfalls zum Nachteil des Nutzers die Anwendung dieses Kapitels ausschließt, davon \
  abweicht oder seine Wirkung abändert, ist für diese Partei nicht bindend."

def art13_1 : Zitat := zitat "02023R2854-20231222" "Art. 13 Abs. 1"
  "Vertragsklauseln in Bezug auf den Datenzugang und die Datennutzung oder die Haftung und \
  Rechtsbehelfe bei Verletzung oder Beendigung datenbezogener Pflichten, die ein Unternehmen einem \
  anderen Unternehmen einseitig auferlegt, sind für letzteres Unternehmen nicht bindend, wenn sie \
  missbräuchlich sind."

def art13_2 : Zitat := zitat "02023R2854-20231222" "Art. 13 Abs. 2"
  "Wenn Vertragsklauseln zwingenden Bestimmungen des Unionsrechts oder bei Fehlen von \
  Vertragsklauseln zur Regelung der Angelegenheit geltenden Bestimmungen des Unionsrechts \
  entsprechen, gelten sie nicht als missbräuchlich."

def art13_3 : Zitat := zitat "02023R2854-20231222" "Art. 13 Abs. 3"
  "Vertragsklauseln sind missbräuchlich, wenn ihre Anwendung eine grobe Abweichung von der guten \
  Geschäftspraxis bei Datenzugang und Datennutzung darstellt oder gegen das Gebot von Treu und \
  Glauben verstößt."

def art13_4_einl : Zitat := zitat "02023R2854-20231222" "Art. 13 Abs. 4"
  "Eine Vertragsklausel gilt insbesondere dann als missbräuchlich im Sinne des Absatzes 3, wenn sie \
  Folgendes bezweckt oder bewirkt:"

def art13_4_a : Zitat := zitat "02023R2854-20231222" "Art. 13 Abs. 4 Buchst. a"
  "den Ausschluss oder die Beschränkung der Haftung der Partei, die die Klausel einseitig \
  auferlegt hat, für vorsätzliche oder grob fahrlässige Handlungen;"

def art13_4_b : Zitat := zitat "02023R2854-20231222" "Art. 13 Abs. 4 Buchst. b"
  "den Ausschluss der Rechtsbehelfe, die der Partei, der die Klausel einseitig auferlegt wurde, \
  bei Nichterfüllung von Vertragspflichten zur Verfügung stehen, oder den Ausschluss der Haftung \
  der Partei, die die Klausel einseitig auferlegt hat, bei einer Verletzung dieser Pflichten;"

def art13_4_c : Zitat := zitat "02023R2854-20231222" "Art. 13 Abs. 4 Buchst. c"
  "das ausschließliche Recht der Partei, die die Klausel einseitig auferlegt hat, zu bestimmen, \
  ob die gelieferten Daten vertragsgemäß sind, oder Vertragsklauseln auszulegen."

def art13_5_einl : Zitat := zitat "02023R2854-20231222" "Art. 13 Abs. 5"
  "Eine Vertragsklausel gilt als missbräuchlich im Sinne des Absatzes 3, wenn sie Folgendes \
  bezweckt oder bewirkt:"

def art13_5_a : Zitat := zitat "02023R2854-20231222" "Art. 13 Abs. 5 Buchst. a"
  "eine unangemessene Beschränkung der Rechtsmittel bei Nichterfüllung von Vertragspflichten oder \
  der Haftung bei einer Verletzung dieser Pflichten oder eine Erweiterung der Haftung des \
  Unternehmens, dem die Klausel einseitig auferlegt wurde;"

def art13_5_b : Zitat := zitat "02023R2854-20231222" "Art. 13 Abs. 5 Buchst. b"
  "das Recht der Partei, die die Klausel einseitig auferlegt hat, auf Zugang zu Daten der anderen \
  Vertragspartei und deren Nutzung in einer Weise, die den berechtigten Interessen der anderen \
  Vertragspartei erheblich schadet, insbesondere, wenn diese Daten sensible Geschäftsdaten \
  enthalten oder durch das Geschäftsgeheimnis oder durch Rechte des geistigen Eigentums geschützt \
  sind;"

def art13_5_c : Zitat := zitat "02023R2854-20231222" "Art. 13 Abs. 5 Buchst. c"
  "die Hinderung der Partei, der die Klausel einseitig auferlegt wurde, daran, die von ihr während \
  der Vertragslaufzeit bereitgestellten oder generierten Daten zu nutzen, oder eine Beschränkung \
  der Nutzung dieser Daten insofern, als diese Partei nicht berechtigt ist, diese Daten in \
  angemessener Weise zu nutzen, zu erfassen, darauf zuzugreifen oder sie zu kontrollieren oder zu \
  verwerten;"

def art13_5_d : Zitat := zitat "02023R2854-20231222" "Art. 13 Abs. 5 Buchst. d"
  "die Hinderung der Partei, der die Klausel einseitig auferlegt wurde, daran, die Vereinbarung \
  innerhalb einer angemessenen Frist zu kündigen;"

def art13_5_e : Zitat := zitat "02023R2854-20231222" "Art. 13 Abs. 5 Buchst. e"
  "die Hinderung der Partei, der die Klausel einseitig auferlegt wurde, daran, während der \
  Vertragslaufzeit oder innerhalb einer angemessenen Frist nach Kündigung des Vertrags eine Kopie \
  der von ihr bereitgestellten oder generierten Daten zu erhalten;"

def art13_5_f : Zitat := zitat "02023R2854-20231222" "Art. 13 Abs. 5 Buchst. f"
  "die Möglichkeit, dass die Partei, die die Klausel einseitig auferlegt hat, den Vertrag mit \
  unangemessen kurzer Frist kündigen darf, und zwar unter Berücksichtigung jeglicher realistischen \
  Möglichkeit für die andere Vertragspartei, zu einem anderen, vergleichbaren Dienst zu wechseln, \
  und des durch die Kündigung verursachten finanziellen Nachteils, außer bei Vorliegen \
  schwerwiegender Gründe;"

def art13_5_g : Zitat := zitat "02023R2854-20231222" "Art. 13 Abs. 5 Buchst. g"
  "die Möglichkeit, dass die Partei, die die Klausel einseitig auferlegt hat, den vertraglich \
  vereinbarten Preis oder eine andere wesentliche Bedingung in Bezug auf Art, Format, Qualität oder \
  Menge der weiterzugebenden Daten ohne eine im Vertrag spezifizierte stichhaltige Begründung \
  wesentlich abändert, ohne dass der anderen Partei das Recht eingeräumt wird, den Vertrag im \
  Falle einer solchen Abänderung zu kündigen."

def art13_5_uabs2 : Zitat := zitat "02023R2854-20231222" "Art. 13 Abs. 5 UAbs. 2"
  "Unterabsatz 1 Buchstabe g berührt nicht Klauseln, nach denen sich die Partei, die die Klausel \
  einseitig auferlegt hat, das Recht vorbehält, die Bedingungen eines unbefristeten Vertrags \
  einseitig zu ändern, sofern eine in diesem Vertrag spezifizierte stichhaltige Begründung \
  vorliegt, wonach die Partei, die die Klausel einseitig auferlegt hat, verpflichtet ist, die \
  andere Vertragspartei innerhalb einer angemessenen Frist von solch einer beabsichtigten Änderung \
  in Kenntnis zu setzen, und es der anderen Vertragspartei freisteht, den Vertrag im Falle einer \
  solchen Änderung unentgeltlich zu kündigen."

def art13_6 : Zitat := zitat "02023R2854-20231222" "Art. 13 Abs. 6"
  "Vertragsklauseln gelten im Sinne dieses Artikels als einseitig auferlegt, wenn sie von einer \
  Vertragspartei eingebracht werden und die andere Vertragspartei ihren Inhalt trotz des Versuchs, \
  hierüber zu verhandeln, nicht beeinflussen kann. Die Vertragspartei, die die Vertragsklausel \
  eingebracht hat, trägt die Beweislast dafür, dass diese Klausel nicht einseitig auferlegt wurde. \
  Die Vertragspartei, die die beanstandete Klausel eingebracht hat, kann sich nicht darauf berufen, \
  dass es sich um eine missbräuchliche Vertragsklausel handelt."

def art13_7 : Zitat := zitat "02023R2854-20231222" "Art. 13 Abs. 7"
  "Ist die missbräuchliche Vertragsklausel von den übrigen Bedingungen des Vertrags abtrennbar, so \
  bleiben die übrigen Vertragsklauseln bindend."

def art13_8 : Zitat := zitat "02023R2854-20231222" "Art. 13 Abs. 8"
  "Dieser Artikel gilt weder für Vertragsklauseln, in denen der Hauptgegenstand des Vertrags \
  festgelegt wird, noch für die Angemessenheit des Preises für die als Gegenleistung \
  weitergegebenen Daten."

def art13_9 : Zitat := zitat "02023R2854-20231222" "Art. 13 Abs. 9"
  "Die Parteien eines unter Absatz 1 fallenden Vertrags dürfen die Anwendung dieses Artikels nicht \
  ausschließen, nicht davon abweichen und dessen Wirkungen nicht abändern."

def erwg62_graueListe : Zitat := zitat "32023R2854" "ErwG 62"
  "Um für Rechtssicherheit zu sorgen, wird in dieser Verordnung eine Liste von Klauseln \
  festgelegt, die stets als missbräuchlich gelten und eine Liste von Klauseln, bei denen davon \
  ausgegangen wird, dass sie missbräuchlich sind. Im letzteren Fall sollte das Unternehmen, das \
  die Vertragsklausel vorschreibt, in der Lage sein, die Vermutung der Missbräuchlichkeit zu \
  widerlegen, indem es nachweist, dass eine in dieser Verordnung aufgeführte Vertragsklausel im \
  konkreten Fall nicht missbräuchlich ist."

def art50_kapitel3 : Zitat := zitat "02023R2854-20231222" "Art. 50 UAbs. 4"
  "Kapitel III gilt nur in Bezug auf Datenbereitstellungspflichten nach dem Unionsrecht oder nach \
  im Einklang mit Unionsrecht erlassenen nationalen Rechtsvorschriften, die nach dem 12. September \
  2025 in Kraft treten."

def art50_kapitel4_neu : Zitat := zitat "02023R2854-20231222" "Art. 50 UAbs. 5"
  "Kapitel IV gilt für Verträge, die nach dem 12. September 2025 geschlossen wurden."

def art50_kapitel4_alt : Zitat := zitat "02023R2854-20231222" "Art. 50 UAbs. 6"
  "Kapitel IV gilt ab dem 12. September 2027 für Verträge, die am oder vor dem 12. September 2025 \
  geschlossen wurden, sofern"

def art50_kapitel4_alt_a : Zitat := zitat "02023R2854-20231222" "Art. 50 UAbs. 6 Buchst. a"
  "sie unbefristet sind oder"

def art50_kapitel4_alt_b : Zitat := zitat "02023R2854-20231222" "Art. 50 UAbs. 6 Buchst. b"
  "ihre Geltungsdauer frühestens 10 Jahre nach dem 11. Januar 2024 endet."

/-! ## Zeitlicher Anwendungsbereich von Kapitel III und IV (Art. 50 UAbs. 4 bis 6) -/

/-- Stichtag für Altverträge nach Art. 50 UAbs. 6: 12. September 2027. -/
def stichtagKapitelIVAltvertraege : DatumZahl := 20270912

/-- Zehn Jahre nach dem Inkrafttreten (11. Januar 2024) gemäß Art. 50 UAbs. 6 Buchst. b:
    11. Januar 2034. -/
def stichtagAltvertragAblauf : DatumZahl := 20340111

/-- Rechtsgrundlage der B2B-Datenbereitstellungspflicht für Kapitel III (Art. 8 Abs. 1 i. V. m.
    Art. 12 Abs. 1 und Art. 50 UAbs. 2 und 4).
    Systematische Einordnung: Art. 5 Abs. 1 Satz 2, Art. 8 Abs. 1 und Art. 12 Abs. 1 verweisen
    ausdrücklich auf Art. 5 neben „anderem“ bzw. „geltendem“ Unionsrecht. Kapitel III erfasst
    Datenbereitstellungspflichten nach Art. 5 Data Act daher ab dem allgemeinen Geltungsbeginn
    (12. September 2025), während Art. 50 UAbs. 4 allein sonstige (nicht im Data Act selbst
    begründete) Unions- oder nationale Rechtsvorschriften auf nach dem 12. September 2025 in
    Kraft tretende Gesetze beschränkt (vgl. auch Art. 44 Abs. 1). -/
inductive BereitstellungspflichtQuelle where
  /-- Verpflichtung nach Art. 5 Data Act selbst (systematisch ab 12. September 2025 erfasst,
      Art. 5 Abs. 1 Satz 2, Art. 8 Abs. 1 i. V. m. Art. 12 Abs. 1 und Art. 50 UAbs. 2). -/
  | art5DataAct
  /-- Sonstiges Unionsrecht oder unionsrechtskonformes nationales Recht mit Inkrafttretensdatum
      (Art. 50 UAbs. 4: nur wenn es *nach* dem 12. September 2025 in Kraft tritt, `> 20250912`). -/
  | sonstigesRecht (inkrafttreten : DatumZahl)
deriving DecidableEq, Repr

/-- Art. 50 UAbs. 2 und 4 i. V. m. Art. 8 Abs. 1 und Art. 12 Abs. 1: Ist Kapitel III am `stichtag`
    für die gegebene gesetzliche Datenbereitstellungspflicht zeitlich anwendbar?
    Für Pflichten nach Art. 5 Data Act gilt Kapitel III ab dem 12. September 2025; für sonstige
    gesetzliche Bereitstellungspflichten gilt Art. 50 UAbs. 4 strikt (`inkraft > 20250912`) und
    erst ab dem tatsächlichen Inkrafttreten der jeweiligen Rechtsvorschrift (`stichtag ≥ inkraft`). -/
def kapitelIIIZeitlichAnwendbar (stichtag : DatumZahl)
    (quelle : BereitstellungspflichtQuelle) : Bool :=
  if !dataActAllgemeinGeltend stichtag then false
  else
    match quelle with
    | .art5DataAct => true
    | .sonstigesRecht inkraft => decide (inkraft > geltungAllgemein ∧ stichtag ≥ inkraft)

/-- Laufzeitmerkmal eines Vertrags für Art. 50 UAbs. 6. -/
inductive Vertragslaufzeit where
  | unbefristet
  | befristetBis (ablaufDatum : DatumZahl)
deriving DecidableEq, Repr

/-- Art. 50 UAbs. 5 und 6: Ist Kapitel IV (Art. 13) am `stichtag` auf einen Vertrag mit
    `abschlussDatum` und `laufzeit` zeitlich anwendbar?
    * Vor Vertragsschluss (`stichtag < abschlussDatum`) oder vor dem 12. September 2025: `false`.
    * Neuverträge nach dem 12. September 2025 (`abschlussDatum > 20250912`): unmittelbar ab
      Vertragsschluss (`stichtag ≥ abschlussDatum`).
    * Altverträge am oder vor dem 12. September 2025 (`abschlussDatum ≤ 20250912`): erst ab dem
      12. September 2027, und nur wenn sie unbefristet sind (Buchst. a) oder ihre Geltungsdauer
      frühestens am 11. Januar 2034 endet (Buchst. b). -/
def kapitelIVZeitlichAnwendbar (stichtag : DatumZahl)
    (abschlussDatum : DatumZahl) (laufzeit : Vertragslaufzeit) : Bool :=
  if !dataActAllgemeinGeltend stichtag || stichtag < abschlussDatum then false
  else if abschlussDatum > geltungAllgemein then true
  else if stichtag < stichtagKapitelIVAltvertraege then false
  else
    match laufzeit with
    | .unbefristet => true
    | .befristetBis ablauf => decide (ablauf ≥ stichtagAltvertragAblauf)

/-! ## B2B-FRAND und Gegenleistung (Art. 8, Art. 9, Art. 12) -/

/-- Art. 8 Abs. 1 und 3: Erfüllen die B2B-Bereitstellungsbedingungen die FRAND- und
    Transparenzanforderungen? Ungeklärte Wertungen (`none`) führen ehrlich zu `.offen`. -/
def frandBedingungenKonform (kapitelIIIGilt : Bool) (fair angemessen transparent : Option Bool)
    (diskriminierungVergleichbarerEmpfaenger : Option Bool) : Ergebnis :=
  if !kapitelIIIGilt then .offen
  else if diskriminierungVergleichbarerEmpfaenger == some true then .nein
  else if fair == some false || angemessen == some false || transparent == some false then .nein
  else if fair == some true && angemessen == some true && transparent == some true &&
      diskriminierungVergleichbarerEmpfaenger == some false then .ja
  else .offen

/-- Art. 8 Abs. 4: Darf ein Dateninhaber einem Datenempfänger Daten (auch exklusiv) bereitstellen?
    Nur zulässig, wenn der Nutzer dies gemäß Kapitel II verlangt hat. -/
def exklusiveBereitstellungZulaessig (stichtag : DatumZahl) (kapitelIIIGilt : Bool)
    (nutzerVerlangenNachKapitelII : Bool) : Ergebnis :=
  if !dataActAllgemeinGeltend stichtag || !kapitelIIIGilt then .offen
  else if nutzerVerlangenNachKapitelII then .ja
  else .nein

/-- Art. 12 Abs. 2: Ist eine Klausel in einer Datenweitergabevereinbarung, die Kapitel III zum
    Nachteil einer Partei oder des Nutzers ausschließt oder abändert, bindend? -/
def kapitelIIIKlauselBindend (kapitelIIIGilt : Bool) (weichtZumNachteilAb : Bool) : Ergebnis :=
  if !kapitelIIIGilt then .offen
  else if weichtZumNachteilAb then .nein
  else .offen

/-- Empfängerkategorie für die Kostenobergrenze nach Art. 9 Abs. 4. -/
inductive EmpfaengerKategorieArt9 where
  /-- KMU ohne Partner- oder verbundene Unternehmen, die nicht als KMU gelten. -/
  | kmuOhneNichtKmuVerbund
  /-- Gemeinnützige Forschungseinrichtung ohne Partner- oder verbundene Unternehmen, die nicht
      als KMU gelten. -/
  | gemeinnuetzigeForschungOhneNichtKmuVerbund
  /-- Sonstiges Unternehmen (Großunternehmen oder KMU bzw. gemeinnützige Forschungseinrichtung
      mit einem Nicht-KMU-Partner- oder Verbundunternehmen). -/
  | sonstigesUnternehmen
deriving DecidableEq, Repr

/-- Greift die strikte Kostenobergrenze ohne Marge nach Art. 9 Abs. 4? -/
def hatKostenobergrenzeArt9_4 : EmpfaengerKategorieArt9 → Bool
  | .kmuOhneNichtKmuVerbund | .gemeinnuetzigeForschungOhneNichtKmuVerbund => true
  | .sonstigesUnternehmen => false

/-- Eingaben für die Prüfung einer B2B-Gegenleistung nach Art. 9 Abs. 1, 2, 4 und 6.
    Geldbeträge werden in ganzen Cent (oder einer einheitlichen ganzzahligen Währungseinheit)
    angegeben. -/
structure GegenleistungPruefung where
  kapitelIIIGilt : Bool
  empfaenger : EmpfaengerKategorieArt9
  /-- Vereinbarte Gegenleistung. -/
  gegenleistung : Nat
  /-- Angefallene Bereitstellungskosten nach Art. 9 Abs. 2 Buchst. a (Formatierung, elektronische
      Verbreitung, Speicherung). -/
  bereitstellungsKostenAbs2a : Nat
  /-- Art. 9 Abs. 6: Optionale strengere gesetzliche Obergrenze (`some 0` bei gesetzlichem
      Ausschluss jeder Gegenleistung). -/
  sonderrechtObergrenze : Option Nat
  /-- Art. 9 Abs. 1: Ist die Gegenleistung diskriminierungsfrei? -/
  diskriminierungsfrei : Option Bool
  /-- Art. 9 Abs. 1 und 2: Ist die Gegenleistung (bei Nicht-Privilegierten inkl. Marge und
      Erhebungsinvestitionen nach Abs. 2 Buchst. b) angemessen? -/
  angemessen : Option Bool
deriving DecidableEq, Repr

/-- Art. 9 Abs. 1, 2, 4 und 6: Ist die geforderte Gegenleistung für eine obligatorische
    B2B-Datenbereitstellung zulässig?
    * Übersteigt die Gegenleistung eine strengere gesetzliche Obergrenze nach Abs. 6: `.nein`.
    * Ist der Empfänger ein KMU oder eine gemeinnützige Forschungseinrichtung ohne Nicht-KMU-
      Partner- oder Verbundunternehmen (Abs. 4) und übersteigt die Gegenleistung die reinen
      Bereitstellungskosten nach Abs. 2 Buchst. a (also Marge oder Investitionsaufschlag): `.nein`.
    * Bei sonstigen Unternehmen ist eine angemessene Marge nach Abs. 1 zulässig; die Prüfung
      hängt dann an Diskriminierungsfreiheit und Angemessenheit (`.offen` bei `none`). -/
def gegenleistungArt9Zulaessig (g : GegenleistungPruefung) : Ergebnis :=
  if !g.kapitelIIIGilt then .offen
  else
    let sonderrechtUeberschritten :=
      match g.sonderrechtObergrenze with
      | some cap => decide (g.gegenleistung > cap)
      | none => false
    if sonderrechtUeberschritten then .nein
    else if hatKostenobergrenzeArt9_4 g.empfaenger &&
        g.gegenleistung > g.bereitstellungsKostenAbs2a then .nein
    else if g.diskriminierungsfrei == some false || g.angemessen == some false then .nein
    else if g.diskriminierungsfrei == some true && g.angemessen == some true then .ja
    else .offen

/-! ## Missbräuchliche einseitig auferlegte B2B-Vertragsklauseln (Art. 13) -/

/-- Wie die Klausel in den Vertrag gelangte (Art. 13 Abs. 6). -/
inductive EinseitigkeitArt13 where
  /-- Von einer Partei eingebracht und trotz Verhandlungsversuchs nicht beeinflussbar. -/
  | einseitigAuferlegt
  /-- Von einer Partei eingebracht, ohne dass diese den ihr nach Abs. 6 Satz 2 obliegenden
      Gegenbeweis fehlender Einseitigkeit geführt hat (gilt als einseitig auferlegt). -/
  | eingebrachtOhneGegenbeweis
  /-- Individuell ausgehandelt (oder erfolgreich beeinflusst): fällt nicht unter Art. 13. -/
  | ausgehandelt
deriving DecidableEq, Repr

/-- Schwarze Liste stets missbräuchlicher Klauseln nach Art. 13 Abs. 4 Buchst. a bis c. -/
inductive SchwarzeListeArt13_4 where
  /-- Buchst. a: Ausschluss oder Beschränkung der Haftung für Vorsatz oder grobe Fahrlässigkeit. -/
  | haftungVorsatzGrobeFahrlaessigkeit
  /-- Buchst. b: Ausschluss der Rechtsbehelfe bei Nichterfüllung oder der Haftung bei
      Pflichtverletzung. -/
  | ausschlussRechtsbehelfeOderHaftung
  /-- Buchst. c: Ausschließliches Recht der einbringenden Partei zur Konformitätsbestimmung oder
      Vertragsauslegung. -/
  | ausschliesslicheKonformitaetOderAuslegung
deriving DecidableEq, Repr

/-- Graue Liste vermuteter Missbräuchlichkeit nach Art. 13 Abs. 5 Buchst. a bis g. -/
inductive GraueListeArt13_5 where
  /-- Buchst. a: Unangemessene Beschränkung von Rechtsmitteln oder Haftung oder Haftungserweiterung
      der anderen Partei. -/
  | unangemesseneRechtsmittelOderHaftung
  /-- Buchst. b: Datenzugang oder Datennutzung der einbringenden Partei unter erheblicher
      Schädigung berechtigter Interessen der anderen Partei. -/
  | datenzugangErheblicherSchaden
  /-- Buchst. c: Hinderung oder unangemessene Beschränkung der Nutzung eigener Daten während der
      Vertragslaufzeit. -/
  | hinderungEigeneDatennutzung
  /-- Buchst. d: Hinderung an Kündigung innerhalb angemessener Frist. -/
  | hinderungAngemesseneKuendigung
  /-- Buchst. e: Hinderung am Erhalt einer Datenkopie während Laufzeit oder binnen angemessener
      Frist nach Kündigung. -/
  | hinderungDatenkopie
  /-- Buchst. f: Unangemessen kurze Kündigungsfrist der einbringenden Partei ohne schwerwiegenden
      Grund. -/
  | unangemessenKurzeKuendigungsfrist
  /-- Buchst. g: Einseitige wesentliche Änderung von Preis oder wesentlichen Datenbedingungen ohne
      spezifizierte stichhaltige Begründung und ohne Kündigungsrecht. -/
  | einseitigeWesentlicheAenderung
deriving DecidableEq, Repr

/-- Rechtsnatur der grauen Liste in Art. 13 Abs. 5 (siehe Dateikopf).
    Standardlesart ist `vermutungErwG62`; `wortlautDeutsch` dokumentiert allein die redaktionelle
    Abweichung im deutschen Normtext (vgl. EuGH *Rockfon*, Rs. C-449/93, und ErwG 62). -/
inductive LesartGraueListe where
  /-- Standardlesart: widerlegliche Vermutung gemäß ErwG 62 und den übrigen Sprachfassungen
      (z. B. engl. „presumed to be unfair“; einheitliche Auslegung nach EuGH *Rockfon*). -/
  | vermutungErwG62
  /-- Dokumentierte Textabweichung: redaktionell abweichender deutscher Wortlaut von Art. 13 Abs. 5
      („gilt als missbräuchlich“ ohne „vermutet“), keine gleichberechtigte Auslegungsoption. -/
  | wortlautDeutsch
deriving DecidableEq, Repr

/-- Stand der Widerlegung der Vermutung bei einer Klausel der grauen Liste (Art. 13 Abs. 5 i. V. m.
    ErwG 62). -/
inductive VermutungWiderlegung where
  /-- Einbringende Partei hat die Vermutung nicht widerlegt. -/
  | nichtWiderlegt
  /-- Einbringende Partei hat nachgewiesen, dass die Klausel im konkreten Fall nicht missbräuchlich
      ist. -/
  | widerlegt
  /-- Ob eine Widerlegung im konkreten Fall gelingt, ist offen. -/
  | offen
deriving DecidableEq, Repr

/-- Einordnung einer Vertragsklausel im Prüfschema des Art. 13. -/
inductive KlauselTypArt13 where
  /-- Art. 13 Abs. 2: entspricht zwingendem oder dispositivem Unionsrecht. -/
  | entsprichtUnionsrecht
  /-- Art. 13 Abs. 8: betrifft Hauptgegenstand des Vertrags oder Angemessenheit des Preises. -/
  | hauptgegenstandOderPreis
  /-- Art. 13 Abs. 4: fällt unter die schwarze Liste (stets missbräuchlich). -/
  | schwarzeListe (tatbestand : SchwarzeListeArt13_4)
  /-- Art. 13 Abs. 5: fällt unter die graue Liste; bei Buchst. g kann `uabs2AusnahmeUnbefristet`
      (unbefristeter Vertrag mit spezifizierter stichhaltiger Begründung, angemessener
      Vorankündigung und unentgeltlichem Kündigungsrecht) eingreifen. -/
  | graueListe (tatbestand : GraueListeArt13_5) (widerlegung : VermutungWiderlegung)
      (uabs2AusnahmeUnbefristet : Bool)
  /-- Art. 13 Abs. 3: sonstige Datenklausel, geprüft an der Generalklausel (grobe Abweichung von
      guter Geschäftspraxis oder Verstoß gegen Treu und Glauben). -/
  | sonstigeDatenklausel (grobeAbweichung : Option Bool)
deriving DecidableEq, Repr

/-- Art. 13 Abs. 1 bis 6 und 8: Ist eine B2B-Datenklausel nach Art. 13 missbräuchlich?
    * Standardlesart für Art. 13 Abs. 5 ist `LesartGraueListe.vermutungErwG62`.
    * Außerhalb des zeitlichen Anwendungsbereichs (Art. 50 UAbs. 5 und 6): `.offen` (andere
      Rechtsgrundlagen bleiben unberührt).
    * Individuell ausgehandelte Klauseln (Abs. 6), Klauseln nach zwingendem oder dispositivem
      Unionsrecht (Abs. 2) sowie Hauptgegenstand und Preisangemessenheit (Abs. 8): nicht
      missbräuchlich nach Art. 13 (`.nein`).
    * Schwarze Liste (Abs. 4): stets missbräuchlich (`.ja`).
    * Graue Liste (Abs. 5): bei Buchst. g mit erfüllter Unterabsatz-2-Ausnahme Übergang zur
      Generalklausel (`.offen`), sonst widerlegliche Vermutung nach Standardlesart `vermutungErwG62`
      (bzw. dokumentierte Textabweichung `wortlautDeutsch`).
    * Generalklausel (Abs. 3): `.ja` oder `.nein` nur bei geklärter Wertung, sonst `.offen`. -/
def klauselMissbraeuchlichArt13 (kapitelIVGilt : Bool)
    (datenklauselB2B : Bool) (einseitigkeit : EinseitigkeitArt13)
    (typ : KlauselTypArt13)
    (l : LesartGraueListe := .vermutungErwG62) : Ergebnis :=
  if !kapitelIVGilt || !datenklauselB2B then .offen
  else
    match einseitigkeit with
    | .ausgehandelt => .nein
    | .einseitigAuferlegt | .eingebrachtOhneGegenbeweis =>
      match typ with
      | .entsprichtUnionsrecht | .hauptgegenstandOderPreis => .nein
      | .schwarzeListe _ => .ja
      | .graueListe tatbestand widerlegung uabs2Ausnahme =>
        if tatbestand == .einseitigeWesentlicheAenderung && uabs2Ausnahme then .offen
        else
          match l with
          | .wortlautDeutsch => .ja
          | .vermutungErwG62 =>
            match widerlegung with
            | .nichtWiderlegt => .ja
            | .widerlegt => .nein
            | .offen => .offen
      | .sonstigeDatenklausel grobeAbweichung =>
        match grobeAbweichung with
        | some true => .ja
        | some false => .nein
        | none => .offen

/-- Art. 13 Abs. 6 Satz 3: Darf sich die betreffende Vertragspartei auf die Missbräuchlichkeit der
    Klausel nach Art. 13 berufen? Die einbringende Partei kann sich nicht auf Art. 13 berufen
    (`.nein`); sonstige Unwirksamkeitsgründe des nationalen Vertragsrechts bleiben unberührt. -/
def kannSichAufArt13Berufen (kapitelIVGilt : Bool) (datenklauselB2B : Bool)
    (berufungDurchEinbringendePartei : Bool) : Ergebnis :=
  if !kapitelIVGilt || !datenklauselB2B then .offen
  else if berufungDurchEinbringendePartei then .nein
  else .ja

/-- Art. 13 Abs. 1 und Abs. 6 Satz 3: Ist die Klausel für diejenige Partei bindend, die sich auf
    Art. 13 beruft?
    * Beruft sich die einbringende Partei selbst auf Missbräuchlichkeit (Abs. 6 Satz 3): sie kann
      sich nicht auf Art. 13 berufen (`kannSichAufArt13Berufen = .nein`); da Art. 13 nationales
      Vertragsrecht nicht verdrängt, bleibt die allgemeine Bindungswirkung `.offen`.
    * Für die andere Partei: bei Missbräuchlichkeit `.nein` (nicht bindend nach Art. 13 Abs. 1),
      bei verneinter oder ungeklärter Missbräuchlichkeit `.offen` (nationales Vertragsrecht bleibt
      unberührt). -/
def klauselBindendArt13 (kapitelIVGilt : Bool)
    (datenklauselB2B : Bool) (einseitigkeit : EinseitigkeitArt13)
    (typ : KlauselTypArt13) (berufungDurchEinbringendePartei : Bool)
    (l : LesartGraueListe := .vermutungErwG62) : Ergebnis :=
  if !kapitelIVGilt || !datenklauselB2B then .offen
  else if berufungDurchEinbringendePartei then .offen
  else
    match klauselMissbraeuchlichArt13 kapitelIVGilt datenklauselB2B einseitigkeit typ l with
    | .ja => .nein
    | .nein | .offen => .offen

/-- Art. 13 Abs. 7: Bleiben die übrigen Vertragsklauseln bindend, wenn eine Klausel missbräuchlich
    ist? Ja, sofern sie abtrennbar ist (`some true` → `.ja`, `some false` → `.nein`,
    `none` → `.offen`). -/
def restvertragBindendArt13_7 (abtrennbar : Option Bool) : Ergebnis :=
  match abtrennbar with
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## Beweise, Grenzfälle und Struktursätze -/

/-- Beidseitige Stichtagsgrenzen für Kapitel III und IV nach Art. 50 UAbs. 2 und 4 bis 6:
    * `20250911` / `20250912` / `20250913` (Geltungsbeginn, sonstiges Recht und Neuverträge,
      striktes „nach dem 12. September 2025“)
    * `20270911` / `20270912` (Altverträge ab 12. September 2027)
    * `20340110` / `20340111` (Ablauf frühestens 10 Jahre nach dem 11. Januar 2024) -/
theorem art50_kapitel3_und_4_grenzen :
    -- Kapitel III: Art.-5-Pflicht ab 20250912, sonstiges Gesetz strikt nach 20250912 und erst ab Inkrafttreten
    kapitelIIIZeitlichAnwendbar 20250911 .art5DataAct = false ∧
    kapitelIIIZeitlichAnwendbar 20250912 .art5DataAct = true ∧
    kapitelIIIZeitlichAnwendbar 20250912 (.sonstigesRecht 20250912) = false ∧
    kapitelIIIZeitlichAnwendbar 20250912 (.sonstigesRecht 20250913) = false ∧
    kapitelIIIZeitlichAnwendbar 20250913 (.sonstigesRecht 20250913) = true ∧
    -- Kapitel IV: Neuverträge (strikt nach 20250912 und erst ab Vertragsschluss)
    kapitelIVZeitlichAnwendbar 20250912 20250912 .unbefristet = false ∧
    kapitelIVZeitlichAnwendbar 20250912 20250913 .unbefristet = false ∧
    kapitelIVZeitlichAnwendbar 20250913 20250913 .unbefristet = true ∧
    -- Kapitel IV: Altverträge ab 12. September 2027 (beidseitig 20270911 / 20270912)
    kapitelIVZeitlichAnwendbar 20270911 20240601 .unbefristet = false ∧
    kapitelIVZeitlichAnwendbar 20270912 20240601 .unbefristet = true ∧
    -- Kapitel IV: Befristete Altverträge (Ablauf beidseitig 20340110 / 20340111)
    kapitelIVZeitlichAnwendbar 20270912 20240601 (.befristetBis 20340110) = false ∧
    kapitelIVZeitlichAnwendbar 20270912 20240601 (.befristetBis 20340111) = true := by
  decide

/-- Art. 9 Abs. 4: Strikte Kostenobergrenze ohne Marge für KMU und gemeinnützige
    Forschungseinrichtungen ohne Nicht-KMU-Verbund — jede Überschreitung der Bereitstellungs-
    kosten nach Abs. 2 Buchst. a ist unzulässig. -/
theorem art9_4_kostenobergrenze_strikt (g : GegenleistungPruefung)
    (hGilt : g.kapitelIIIGilt = true)
    (hPriv : hatKostenobergrenzeArt9_4 g.empfaenger = true)
    (hUeber : g.gegenleistung > g.bereitstellungsKostenAbs2a) :
    gegenleistungArt9Zulaessig g = .nein := by
  unfold gegenleistungArt9Zulaessig
  simp only [hGilt, Bool.not_true, Bool.false_eq_true, ↓reduceIte, hPriv, Bool.true_and,
    decide_eq_true_eq]
  cases g.sonderrechtObergrenze with
  | none => simp [hUeber]
  | some cap =>
    by_cases hc : g.gegenleistung > cap <;> simp [hc, hUeber]

/-- Art. 9 Abs. 1, 2, 4 und 6: Beidseitige Kostengrenze (`100` vs. `101`) für KMU und
    gemeinnützige Forschung im Vergleich zu sonstigen Unternehmen (inkl. Marge), Gegenprobe
    `diskriminierungsfrei := some false` und Sonderrecht. -/
theorem art9_gegenleistung_grenzen :
    -- KMU ohne Nicht-KMU-Verbund: exakt Bereitstellungskosten (100) zulässig, 101 unzulässig
    gegenleistungArt9Zulaessig ⟨true, .kmuOhneNichtKmuVerbund, 100, 100, none, some true, some true⟩ = .ja ∧
    gegenleistungArt9Zulaessig ⟨true, .kmuOhneNichtKmuVerbund, 101, 100, none, some true, some true⟩ = .nein ∧
    -- Gegenprobe Diskriminierung (Art. 9 Abs. 1): auch bei Kostendeckung unzulässig
    gegenleistungArt9Zulaessig ⟨true, .kmuOhneNichtKmuVerbund, 100, 100, none, some false, some true⟩ = .nein ∧
    gegenleistungArt9Zulaessig ⟨true, .sonstigesUnternehmen, 100, 100, none, some false, some true⟩ = .nein ∧
    -- Gemeinnützige Forschungseinrichtung ohne Nicht-KMU-Verbund: ebenfalls 100 zulässig, 101 unzulässig
    gegenleistungArt9Zulaessig ⟨true, .gemeinnuetzigeForschungOhneNichtKmuVerbund, 100, 100, none, some true, some true⟩ = .ja ∧
    gegenleistungArt9Zulaessig ⟨true, .gemeinnuetzigeForschungOhneNichtKmuVerbund, 101, 100, none, some true, some true⟩ = .nein ∧
    -- Sonstiges Unternehmen (Großunternehmen oder KMU mit Nicht-KMU-Verbund): Marge über 100 zulässig, wenn angemessen
    gegenleistungArt9Zulaessig ⟨true, .sonstigesUnternehmen, 150, 100, none, some true, some true⟩ = .ja ∧
    gegenleistungArt9Zulaessig ⟨true, .sonstigesUnternehmen, 150, 100, none, some true, none⟩ = .offen ∧
    -- Art. 9 Abs. 6: strengeres Sonderrecht schließt Gegenleistung aus (Obergrenze 0)
    gegenleistungArt9Zulaessig ⟨true, .sonstigesUnternehmen, 0, 100, some 0, some true, some true⟩ = .ja ∧
    gegenleistungArt9Zulaessig ⟨true, .sonstigesUnternehmen, 1, 100, some 0, some true, some true⟩ = .nein := by
  decide

/-- Art. 8 Abs. 1 bis 4: FRAND-Konformität, Diskriminierung und Exklusivität (inkl.
    Stichtagsgegenprobe `20250911`). -/
theorem art8_beispiele :
    frandBedingungenKonform true (some true) (some true) (some true) (some false) = .ja ∧
    frandBedingungenKonform true (some true) none (some true) (some false) = .offen ∧
    frandBedingungenKonform true (some true) (some true) (some true) (some true) = .nein ∧
    exklusiveBereitstellungZulaessig 20250911 true true = .offen ∧
    exklusiveBereitstellungZulaessig 20250911 true false = .offen ∧
    exklusiveBereitstellungZulaessig 20250912 true true = .ja ∧
    exklusiveBereitstellungZulaessig 20250912 true false = .nein := by
  decide

/-- Art. 13 Abs. 4: Sämtliche Klauseln der schwarzen Liste sind bei einseitiger Auferlegung im
    Anwendungsbereich von Kapitel IV stets missbräuchlich und für die Gegenseite unverbindlich. -/
theorem art13_4_schwarze_liste_stets_unverbindlich (l : LesartGraueListe)
    (k : SchwarzeListeArt13_4) :
    klauselMissbraeuchlichArt13 true true .einseitigAuferlegt (.schwarzeListe k) l = .ja ∧
    klauselBindendArt13 true true .einseitigAuferlegt (.schwarzeListe k) false l = .nein := by
  cases l <;> cases k <;> decide

/-- Art. 13 Abs. 6: Individuell ausgehandelte Klauseln fallen nicht unter Art. 13 — selbst wenn
    sie inhaltlich der schwarzen Liste entsprächen. -/
theorem art13_6_ausgehandelt_nicht_missbraeuchlich (l : LesartGraueListe) (t : KlauselTypArt13) :
    klauselMissbraeuchlichArt13 true true .ausgehandelt t l = .nein := by
  cases l <;> cases t <;> rfl

/-- Art. 13 Abs. 5, Abs. 6 und Abs. 8: Graue Liste (Standardlesart `vermutungErwG62` sowie
    dokumentierte Textabweichung `wortlautDeutsch` inkl. `.offen`-Gegenprobe), Beweislast,
    Selbstberufungsverbot nach Abs. 6 Satz 3, Gegenprobe `klauselBindendArt13` bei verneinter
    Missbräuchlichkeit (`.nein → .offen`) sowie Ausnahmen nach Abs. 2 und 8. -/
theorem art13_graue_liste_und_ausnahmen :
    -- Graue Liste (Standardlesart vermutungErwG62): unwiderlegt missbräuchlich, widerlegt nicht missbräuchlich, offen → offen
    klauselMissbraeuchlichArt13 true true .einseitigAuferlegt
      (.graueListe .hinderungDatenkopie .nichtWiderlegt false) = .ja ∧
    klauselMissbraeuchlichArt13 true true .einseitigAuferlegt
      (.graueListe .hinderungDatenkopie .widerlegt false) = .nein ∧
    klauselMissbraeuchlichArt13 true true .einseitigAuferlegt
      (.graueListe .hinderungDatenkopie .offen false) = .offen ∧
    -- Dokumentierte Textabweichung wortlautDeutsch: trotz Widerlegung `.ja`, bei UAbs.-2-Ausnahme `.offen`
    klauselMissbraeuchlichArt13 true true .einseitigAuferlegt
      (.graueListe .hinderungDatenkopie .widerlegt false) .wortlautDeutsch = .ja ∧
    klauselMissbraeuchlichArt13 true true .einseitigAuferlegt
      (.graueListe .einseitigeWesentlicheAenderung .nichtWiderlegt true) .wortlautDeutsch = .offen ∧
    -- Buchst. g Unterabs. 2 (Standardlesart): Rückausnahme bei unbefristetem Vertrag → Übergang zur Generalklausel (.offen)
    klauselMissbraeuchlichArt13 true true .einseitigAuferlegt
      (.graueListe .einseitigeWesentlicheAenderung .nichtWiderlegt true) = .offen ∧
    -- Beweislast nach Abs. 6 Satz 2: fehlender Gegenbeweis behandelt Klausel als einseitig auferlegt
    klauselBindendArt13 true true .eingebrachtOhneGegenbeweis
      (.schwarzeListe .haftungVorsatzGrobeFahrlaessigkeit) false = .nein ∧
    -- Selbstberufungsverbot nach Abs. 6 Satz 3: Berufung auf Art. 13 ausgeschlossen (`.nein`),
    -- allgemeine Bindungswirkung bleibt `.offen` (nationales Vertragsrecht unberührt)
    kannSichAufArt13Berufen true true true = .nein ∧
    kannSichAufArt13Berufen true true false = .ja ∧
    klauselBindendArt13 true true .einseitigAuferlegt
      (.schwarzeListe .haftungVorsatzGrobeFahrlaessigkeit) true = .offen ∧
    -- Gegenprobe: ist eine Klausel nicht missbräuchlich nach Art. 13 (`.nein`), bleibt Bindung `.offen`
    klauselBindendArt13 true true .ausgehandelt
      (.schwarzeListe .haftungVorsatzGrobeFahrlaessigkeit) false = .offen ∧
    klauselBindendArt13 true true .einseitigAuferlegt .entsprichtUnionsrecht false = .offen ∧
    -- Ausnahmen Abs. 2 (Unionsrecht) und Abs. 8 (Hauptgegenstand/Preis)
    klauselMissbraeuchlichArt13 true true .einseitigAuferlegt .entsprichtUnionsrecht = .nein ∧
    klauselMissbraeuchlichArt13 true true .einseitigAuferlegt .hauptgegenstandOderPreis = .nein ∧
    -- Generalklausel Abs. 3: ungeklärt → .offen
    klauselMissbraeuchlichArt13 true true .einseitigAuferlegt
      (.sonstigeDatenklausel none) = .offen := by
  decide

-- Definitionssätze zu Art. 12 Abs. 2 und Art. 13 Abs. 7 --

/-- Art. 12 Abs. 2: Vertragsklauseln, die Kapitel III zum Nachteil einer Partei oder des Nutzers
    ausschließen oder abändern, sind nicht bindend (`.nein`); ohne nachteilige Abweichung oder
    außerhalb von Kapitel III bleibt die Bindungswirkung `.offen`. -/
theorem art12_2_kapitelIII_klausel_bindend_definition :
    kapitelIIIKlauselBindend false true = .offen ∧
    kapitelIIIKlauselBindend true true = .nein ∧
    kapitelIIIKlauselBindend true false = .offen := by
  decide

/-- Art. 13 Abs. 7: Die Abtrennbarkeit der missbräuchlichen Klausel bestimmt unmittelbar über die
    Bindungswirkung der übrigen Vertragsklauseln. -/
theorem art13_7_restvertrag_bindend_definition :
    restvertragBindendArt13_7 (some true) = .ja ∧
    restvertragBindendArt13_7 (some false) = .nein ∧
    restvertragBindendArt13_7 none = .offen := by
  decide

end EuLawLean.DataAct
