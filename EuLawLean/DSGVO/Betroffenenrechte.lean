import EuLawLean.DSGVO.FristenUndAuskunft

/-!
# DSGVO: Betroffenenrechte (Art. 16 bis 22 VO (EU) 2016/679)

Fassung: konsolidierte Fassung vom 4. 5. 2016 einschließlich Berichtigungen ABl. L 314/72 (2016),
L 127/2 (2018), L 74/35 (2021) (`02016R0679-20160504`).

Modelliert:
* Art. 16: Recht auf unverzügliche Berichtigung unrichtiger personenbezogener Daten sowie auf
  Vervollständigung unvollständiger Daten unter Berücksichtigung der Verarbeitungszwecke.
* Art. 17 Abs. 1 und 3: Recht auf Löschung („Recht auf Vergessenwerden“) bei Vorliegen eines der
  sechs Löschungsgründe (Abs. 1 Buchst. a bis f) im Verhältnis zu den fünf gesetzlichen
  Ausnahmetatbeständen (Abs. 3 Buchst. a bis e).
* Art. 18 Abs. 1 und 2: Recht auf Einschränkung der Verarbeitung bei vier Tatbeständen (Abs. 1
  Buchst. a bis d) sowie die Sperrwirkung des Abs. 2 für eingeschränkte Daten (Speicherung
  ungesperrt; sonstige Verarbeitung nur mit Einwilligung, für Rechtsansprüche, zum Schutz der Rechte
  anderer oder aus Gründen eines wichtigen öffentlichen Interesses; allgemeine Rechtmäßigkeit nach
  Art. 6/9 bleibt vorausgesetzt).
* Art. 20 Abs. 1 bis 4: Recht auf Datenübertragbarkeit (kumulativ: von der betroffenen Person
  bereitgestellte Daten, Rechtsgrundlage Einwilligung nach Art. 6 Abs. 1 Buchst. a / Art. 9 Abs. 2
  Buchst. a oder Vertrag nach Art. 6 Abs. 1 Buchst. b sowie automatisierte Verarbeitung),
  Direktübermittlung soweit technisch machbar (Abs. 2), Ausschluss bei öffentlicher Aufgabe
  (Abs. 3 Satz 2) und Schranke der Rechte und Freiheiten anderer Personen (Abs. 4).
* Art. 21 Abs. 1 bis 3: Widerspruchsrecht — scharfe Trennung zwischen dem allgemeinen
  Widerspruch gegen Verarbeitungen nach Art. 6 Abs. 1 Buchst. e oder f mit Abwägung zwingender
  schutzwürdiger Gründe und Rechtsanspruchsvorbehalt (Abs. 1) einerseits und dem **absoluten**
  Widerspruchsrecht gegen Direktwerbung einschließlich damit verbundenem Profiling ohne
  Abwägungsmöglichkeit (Abs. 2 und 3) andererseits.
* Art. 22 Abs. 1 bis 4: Grundsätzliches Verbot ausschließlich automatisierter Entscheidungen im
  Einzelfall einschließlich Profiling mit rechtlicher Wirkung oder ähnlich erheblicher
  Beeinträchtigung (Abs. 1, einschließlich dreiwertiger Prüfung des Entscheidungsbegriffs nach
  EuGH Rs. C-634/21 *SCHUFA Holding* sowie der ausschließlichen Automatisierung), Ausnahmen
  (Abs. 2 Buchst. a bis c), zwingende Mindestgarantien bei Vertrag und ausdrücklicher Einwilligung
  (Abs. 3: Eingreifen einer Person, Darlegung des eigenen Standpunkts, Anfechtung der Entscheidung)
  sowie erhöhte Schranke für besondere Kategorien nach Art. 9 Abs. 1 (Abs. 4: nur bei Art. 9 Abs. 2
  Buchst. a oder g und angemessenen Schutzmaßnahmen).

Fassungshinweis und Rechtsprechung:
* Art. 20 Abs. 4: Das Redaktionsversehen der ursprünglichen Amtsblattfassung ABl. L 119/1 vom
  4. 5. 2016 („Das Recht gemäß Absatz 2“) wurde durch die Berichtigung ABl. L 127/2 vom 23. 5. 2018
  auf „Das Recht gemäß Absatz 1“ korrigiert und ist in der konsolidierten Fassung
  `02016R0679-20160504` bereits eingearbeitet.
* Art. 22 Abs. 1: Der EuGH hat in Rs. C-634/21 (*SCHUFA Holding*, Urteil vom 7. 12. 2023)
  klargestellt, dass Art. 22 Abs. 1 ein grundsätzliches Verbot normiert (kein bloßes
  Einwendungsrecht) und auch die automatisierte Erstellung eines Wahrscheinlichkeitswerts
  (Scoring) als „Entscheidung“ erfasst, sofern ein Dritter diesen maßgeblich für Begründung,
  Durchführung oder Beendigung eines Vertragsverhältnisses heranzieht. Das Modell folgt dieser
  Verbotslesart und bildet das Entscheidungsmerkmal (`entscheidungImSinneArt22`) ebenso wie
  `ausschliesslichAutomatisiert` dreiwertig ab.

Nicht modelliert:
* Art. 17 Abs. 2 (Unterrichtung anderer Verantwortlicher bei öffentlich gemachten Daten),
  Art. 18 Abs. 3 (Unterrichtung vor Aufhebung der Einschränkung), Art. 19 (Mitteilungspflicht an
  Empfänger), Art. 20 Abs. 3 Satz 1 (Unberührtheit des Löschungsrechts nach Art. 17 bei Ausübung
  der Datenübertragbarkeit), Art. 21 Abs. 4 bis 6 (Hinweispflicht, automatisierte Ausübung,
  Forschung/Statistik).
* Mitgliedstaatliche und unionsrechtliche Beschränkungen der Betroffenenrechte nach Art. 23 sowie
  Art. 85 und 89.
* Allgemeine Rechtmäßigkeitsprüfung der zugrunde liegenden Verarbeitung (Art. 5, 6, 7, 9); die
  Funktionen prüfen jeweils den konkreten Tatbestand der Art. 16 bis 22 bei anwendbarer DSGVO.
-/

namespace EuLawLean.DSGVO

open EuLawLean

/-! ## Zitate -/

def art16 : Zitat := zitat "02016R0679-20160504" "Art. 16"
  "Die betroffene Person hat das Recht, von dem Verantwortlichen unverzüglich die Berichtigung sie \
  betreffender unrichtiger personenbezogener Daten zu verlangen. Unter Berücksichtigung der Zwecke \
  der Verarbeitung hat die betroffene Person das Recht, die Vervollständigung unvollständiger \
  personenbezogener Daten — auch mittels einer ergänzenden Erklärung — zu verlangen."

def art17_1 : Zitat := zitat "02016R0679-20160504" "Art. 17 Abs. 1"
  "Die betroffene Person hat das Recht, von dem Verantwortlichen zu verlangen, dass sie betreffende \
  personenbezogene Daten unverzüglich gelöscht werden, und der Verantwortliche ist verpflichtet, \
  personenbezogene Daten unverzüglich zu löschen, sofern einer der folgenden Gründe zutrifft:"

def art17_1_a : Zitat := zitat "02016R0679-20160504" "Art. 17 Abs. 1 Buchst. a"
  "Die personenbezogenen Daten sind für die Zwecke, für die sie erhoben oder auf sonstige Weise \
  verarbeitet wurden, nicht mehr notwendig."

def art17_1_b : Zitat := zitat "02016R0679-20160504" "Art. 17 Abs. 1 Buchst. b"
  "Die betroffene Person widerruft ihre Einwilligung, auf die sich die Verarbeitung gemäß Artikel 6 \
  Absatz 1 Buchstabe a oder Artikel 9 Absatz 2 Buchstabe a stützte, und es fehlt an einer \
  anderweitigen Rechtsgrundlage für die Verarbeitung."

def art17_1_c : Zitat := zitat "02016R0679-20160504" "Art. 17 Abs. 1 Buchst. c"
  "Die betroffene Person legt gemäß Artikel 21 Absatz 1 Widerspruch gegen die Verarbeitung ein und \
  es liegen keine vorrangigen berechtigten Gründe für die Verarbeitung vor, oder die betroffene \
  Person legt gemäß Artikel 21 Absatz 2 Widerspruch gegen die Verarbeitung ein."

def art17_1_d : Zitat := zitat "02016R0679-20160504" "Art. 17 Abs. 1 Buchst. d"
  "Die personenbezogenen Daten wurden unrechtmäßig verarbeitet."

def art17_1_e : Zitat := zitat "02016R0679-20160504" "Art. 17 Abs. 1 Buchst. e"
  "Die Löschung der personenbezogenen Daten ist zur Erfüllung einer rechtlichen Verpflichtung nach \
  dem Unionsrecht oder dem Recht der Mitgliedstaaten erforderlich, dem der Verantwortliche \
  unterliegt."

def art17_1_f : Zitat := zitat "02016R0679-20160504" "Art. 17 Abs. 1 Buchst. f"
  "Die personenbezogenen Daten wurden in Bezug auf angebotene Dienste der Informationsgesellschaft \
  gemäß Artikel 8 Absatz 1 erhoben."

def art17_3 : Zitat := zitat "02016R0679-20160504" "Art. 17 Abs. 3"
  "Die Absätze 1 und 2 gelten nicht, soweit die Verarbeitung erforderlich ist"

def art17_3_a : Zitat := zitat "02016R0679-20160504" "Art. 17 Abs. 3 Buchst. a"
  "zur Ausübung des Rechts auf freie Meinungsäußerung und Information;"

def art17_3_b : Zitat := zitat "02016R0679-20160504" "Art. 17 Abs. 3 Buchst. b"
  "zur Erfüllung einer rechtlichen Verpflichtung, die die Verarbeitung nach dem Recht der Union \
  oder der Mitgliedstaaten, dem der Verantwortliche unterliegt, erfordert, oder zur Wahrnehmung \
  einer Aufgabe, die im öffentlichen Interesse liegt oder in Ausübung öffentlicher Gewalt erfolgt, \
  die dem Verantwortlichen übertragen wurde;"

def art17_3_c : Zitat := zitat "02016R0679-20160504" "Art. 17 Abs. 3 Buchst. c"
  "aus Gründen des öffentlichen Interesses im Bereich der öffentlichen Gesundheit gemäß Artikel 9 \
  Absatz 2 Buchstaben h und i sowie Artikel 9 Absatz 3;"

def art17_3_d : Zitat := zitat "02016R0679-20160504" "Art. 17 Abs. 3 Buchst. d"
  "für im öffentlichen Interesse liegende Archivzwecke, wissenschaftliche oder historische \
  Forschungszwecke oder für statistische Zwecke gemäß Artikel 89 Absatz 1, soweit das in Absatz 1 \
  genannte Recht voraussichtlich die Verwirklichung der Ziele dieser Verarbeitung unmöglich macht \
  oder ernsthaft beeinträchtigt, oder"

def art17_3_e : Zitat := zitat "02016R0679-20160504" "Art. 17 Abs. 3 Buchst. e"
  "zur Geltendmachung, Ausübung oder Verteidigung von Rechtsansprüchen."

def art18_1 : Zitat := zitat "02016R0679-20160504" "Art. 18 Abs. 1"
  "Die betroffene Person hat das Recht, von dem Verantwortlichen die Einschränkung der Verarbeitung \
  zu verlangen, wenn eine der folgenden Voraussetzungen gegeben ist:"

def art18_1_a : Zitat := zitat "02016R0679-20160504" "Art. 18 Abs. 1 Buchst. a"
  "die Richtigkeit der personenbezogenen Daten von der betroffenen Person bestritten wird, und zwar \
  für eine Dauer, die es dem Verantwortlichen ermöglicht, die Richtigkeit der personenbezogenen \
  Daten zu überprüfen,"

def art18_1_b : Zitat := zitat "02016R0679-20160504" "Art. 18 Abs. 1 Buchst. b"
  "die Verarbeitung unrechtmäßig ist und die betroffene Person die Löschung der personenbezogenen \
  Daten ablehnt und stattdessen die Einschränkung der Nutzung der personenbezogenen Daten verlangt;"

def art18_1_c : Zitat := zitat "02016R0679-20160504" "Art. 18 Abs. 1 Buchst. c"
  "der Verantwortliche die personenbezogenen Daten für die Zwecke der Verarbeitung nicht länger \
  benötigt, die betroffene Person sie jedoch zur Geltendmachung, Ausübung oder Verteidigung von \
  Rechtsansprüchen benötigt, oder"

def art18_1_d : Zitat := zitat "02016R0679-20160504" "Art. 18 Abs. 1 Buchst. d"
  "die betroffene Person Widerspruch gegen die Verarbeitung gemäß Artikel 21 Absatz 1 eingelegt \
  hat, solange noch nicht feststeht, ob die berechtigten Gründe des Verantwortlichen gegenüber \
  denen der betroffenen Person überwiegen."

def art18_2 : Zitat := zitat "02016R0679-20160504" "Art. 18 Abs. 2"
  "Wurde die Verarbeitung gemäß Absatz 1 eingeschränkt, so dürfen diese personenbezogenen Daten — \
  von ihrer Speicherung abgesehen — nur mit Einwilligung der betroffenen Person oder zur \
  Geltendmachung, Ausübung oder Verteidigung von Rechtsansprüchen oder zum Schutz der Rechte einer \
  anderen natürlichen oder juristischen Person oder aus Gründen eines wichtigen öffentlichen \
  Interesses der Union oder eines Mitgliedstaats verarbeitet werden."

def art20_1 : Zitat := zitat "02016R0679-20160504" "Art. 20 Abs. 1"
  "Die betroffene Person hat das Recht, die sie betreffenden personenbezogenen Daten, die sie einem \
  Verantwortlichen bereitgestellt hat, in einem strukturierten, gängigen und maschinenlesbaren \
  Format zu erhalten, und sie hat das Recht, diese Daten einem anderen Verantwortlichen ohne \
  Behinderung durch den Verantwortlichen, dem die personenbezogenen Daten bereitgestellt wurden, zu \
  übermitteln, sofern"

def art20_1_a : Zitat := zitat "02016R0679-20160504" "Art. 20 Abs. 1 Buchst. a"
  "die Verarbeitung auf einer Einwilligung gemäß Artikel 6 Absatz 1 Buchstabe a oder Artikel 9 \
  Absatz 2 Buchstabe a oder auf einem Vertrag gemäß Artikel 6 Absatz 1 Buchstabe b beruht und"

def art20_1_b : Zitat := zitat "02016R0679-20160504" "Art. 20 Abs. 1 Buchst. b"
  "die Verarbeitung mithilfe automatisierter Verfahren erfolgt."

def art20_2 : Zitat := zitat "02016R0679-20160504" "Art. 20 Abs. 2"
  "Bei der Ausübung ihres Rechts auf Datenübertragbarkeit gemäß Absatz 1 hat die betroffene Person \
  das Recht, zu erwirken, dass die personenbezogenen Daten direkt von einem Verantwortlichen einem \
  anderen Verantwortlichen übermittelt werden, soweit dies technisch machbar ist."

def art20_3 : Zitat := zitat "02016R0679-20160504" "Art. 20 Abs. 3"
  "Dieses Recht gilt nicht für eine Verarbeitung, die für die Wahrnehmung einer Aufgabe \
  erforderlich ist, die im öffentlichen Interesse liegt oder in Ausübung öffentlicher Gewalt \
  erfolgt, die dem Verantwortlichen übertragen wurde."

def art20_4 : Zitat := zitat "02016R0679-20160504" "Art. 20 Abs. 4"
  "Das Recht gemäß Absatz 1 darf die Rechte und Freiheiten anderer Personen nicht beeinträchtigen."

def art21_1 : Zitat := zitat "02016R0679-20160504" "Art. 21 Abs. 1"
  "Die betroffene Person hat das Recht, aus Gründen, die sich aus ihrer besonderen Situation \
  ergeben, jederzeit gegen die Verarbeitung sie betreffender personenbezogener Daten, die aufgrund \
  von Artikel 6 Absatz 1 Buchstaben e oder f erfolgt, Widerspruch einzulegen; dies gilt auch für ein \
  auf diese Bestimmungen gestütztes Profiling. Der Verantwortliche verarbeitet die \
  personenbezogenen Daten nicht mehr, es sei denn, er kann zwingende schutzwürdige Gründe für die \
  Verarbeitung nachweisen, die die Interessen, Rechte und Freiheiten der betroffenen Person \
  überwiegen, oder die Verarbeitung dient der Geltendmachung, Ausübung oder Verteidigung von \
  Rechtsansprüchen."

def art21_2 : Zitat := zitat "02016R0679-20160504" "Art. 21 Abs. 2"
  "Werden personenbezogene Daten verarbeitet, um Direktwerbung zu betreiben, so hat die betroffene \
  Person das Recht, jederzeit Widerspruch gegen die Verarbeitung sie betreffender personenbezogener \
  Daten zum Zwecke derartiger Werbung einzulegen; dies gilt auch für das Profiling, soweit es mit \
  solcher Direktwerbung in Verbindung steht."

def art21_3 : Zitat := zitat "02016R0679-20160504" "Art. 21 Abs. 3"
  "Widerspricht die betroffene Person der Verarbeitung für Zwecke der Direktwerbung, so werden die \
  personenbezogenen Daten nicht mehr für diese Zwecke verarbeitet."

def art22_1 : Zitat := zitat "02016R0679-20160504" "Art. 22 Abs. 1"
  "Die betroffene Person hat das Recht, nicht einer ausschließlich auf einer automatisierten \
  Verarbeitung — einschließlich Profiling — beruhenden Entscheidung unterworfen zu werden, die ihr \
  gegenüber rechtliche Wirkung entfaltet oder sie in ähnlicher Weise erheblich beeinträchtigt."

def art22_2 : Zitat := zitat "02016R0679-20160504" "Art. 22 Abs. 2"
  "Absatz 1 gilt nicht, wenn die Entscheidung"

def art22_2_a : Zitat := zitat "02016R0679-20160504" "Art. 22 Abs. 2 Buchst. a"
  "für den Abschluss oder die Erfüllung eines Vertrags zwischen der betroffenen Person und dem \
  Verantwortlichen erforderlich ist,"

def art22_2_b : Zitat := zitat "02016R0679-20160504" "Art. 22 Abs. 2 Buchst. b"
  "aufgrund von Rechtsvorschriften der Union oder der Mitgliedstaaten, denen der Verantwortliche \
  unterliegt, zulässig ist und diese Rechtsvorschriften angemessene Maßnahmen zur Wahrung der \
  Rechte und Freiheiten sowie der berechtigten Interessen der betroffenen Person enthalten oder"

def art22_2_c : Zitat := zitat "02016R0679-20160504" "Art. 22 Abs. 2 Buchst. c"
  "mit ausdrücklicher Einwilligung der betroffenen Person erfolgt."

def art22_3 : Zitat := zitat "02016R0679-20160504" "Art. 22 Abs. 3"
  "In den in Absatz 2 Buchstaben a und c genannten Fällen trifft der Verantwortliche angemessene \
  Maßnahmen, um die Rechte und Freiheiten sowie die berechtigten Interessen der betroffenen Person \
  zu wahren, wozu mindestens das Recht auf Erwirkung des Eingreifens einer Person seitens des \
  Verantwortlichen, auf Darlegung des eigenen Standpunkts und auf Anfechtung der Entscheidung \
  gehört."

def art22_4 : Zitat := zitat "02016R0679-20160504" "Art. 22 Abs. 4"
  "Entscheidungen nach Absatz 2 dürfen nicht auf besonderen Kategorien personenbezogener Daten nach \
  Artikel 9 Absatz 1 beruhen, sofern nicht Artikel 9 Absatz 2 Buchstabe a oder g gilt und \
  angemessene Maßnahmen zum Schutz der Rechte und Freiheiten sowie der berechtigten Interessen der \
  betroffenen Person getroffen wurden."

/-! ## Rechtsgrundlagen -/

/-- Rechtsgrundlage der Verarbeitung nach Art. 6 Abs. 1 bzw. Art. 9 Abs. 2 Buchst. a. -/
inductive Rechtsgrundlage where
  /-- Art. 6 Abs. 1 Buchst. a: Einwilligung. -/
  | einwilligungArt6Abs1a
  /-- Art. 9 Abs. 2 Buchst. a: Ausdrückliche Einwilligung für besondere Kategorien. -/
  | einwilligungArt9Abs2a
  /-- Art. 6 Abs. 1 Buchst. b: Vertrag oder vorvertragliche Maßnahmen. -/
  | vertragArt6Abs1b
  /-- Art. 6 Abs. 1 Buchst. c: Rechtliche Verpflichtung. -/
  | rechtlicheVerpflichtungArt6Abs1c
  /-- Art. 6 Abs. 1 Buchst. d: Lebenswichtige Interessen. -/
  | lebenswichtigeInteressenArt6Abs1d
  /-- Art. 6 Abs. 1 Buchst. e: Aufgabe im öffentlichen Interesse / öffentliche Gewalt. -/
  | oeffentlicheAufgabeArt6Abs1e
  /-- Art. 6 Abs. 1 Buchst. f: Berechtigte Interessen. -/
  | berechtigtesInteresseArt6Abs1f
  /-- Sonstige Rechtsgrundlage. -/
  | sonstige
deriving DecidableEq, Repr

/-! ## Art. 16: Recht auf Berichtigung -/

/-- Art. 16 Satz 1: Anspruch auf Berichtigung unrichtiger personenbezogener Daten (dem Grunde nach;
    die Fristwertung „unverzüglich“ ist gesondert nach Art. 12 Abs. 3 zu prüfen). -/
def art16BerichtigungAnspruch (datenUnrichtig : Ergebnis) : Ergebnis :=
  datenUnrichtig

/-- Art. 16 Satz 2: Anspruch auf Vervollständigung unvollständiger personenbezogener Daten unter
    Berücksichtigung der Zwecke der Verarbeitung. -/
def art16VervollstaendigungAnspruch (datenUnvollstaendig fuerVerarbeitungszweckErforderlich : Ergebnis) :
    Ergebnis :=
  undErgebnis datenUnvollstaendig fuerVerarbeitungszweckErforderlich

/-! ## Art. 17: Recht auf Löschung („Recht auf Vergessenwerden“) -/

/-- Löschungsgründe nach Art. 17 Abs. 1 Buchst. a bis f. -/
inductive Loeschungsgrund where
  /-- Buchst. a: Für die Zwecke nicht mehr notwendig. -/
  | nichtMehrNotwendig
  /-- Buchst. b: Einwilligung widerrufen und keine anderweitige Rechtsgrundlage. -/
  | einwilligungWiderrufenOhneAndereGrundlage
  /-- Buchst. c Alt. 1: Widerspruch nach Art. 21 Abs. 1 ohne vorrangige berechtigte Gründe. -/
  | widerspruchArt21Abs1OhneVorrangigeGruende
  /-- Buchst. c Alt. 2: Widerspruch gegen Direktwerbung nach Art. 21 Abs. 2. -/
  | widerspruchArt21Abs2Direktwerbung
  /-- Buchst. d: Unrechtmäßige Verarbeitung. -/
  | unrechtmaessigVerarbeitet
  /-- Buchst. e: Rechtliche Verpflichtung zur Löschung nach Unions- oder Mitgliedstaatsrecht. -/
  | rechtlicheVerpflichtungZurLoeschung
  /-- Buchst. f: Erhebung in Bezug auf Dienste der Informationsgesellschaft gemäß Art. 8 Abs. 1. -/
  | kindDatenArt8Abs1
deriving DecidableEq, Repr

/-- Gesetzliche Ausnahmen vom Löschungsrecht nach Art. 17 Abs. 3 Buchst. a bis e. -/
inductive Loeschungsausnahme where
  /-- Buchst. a: Recht auf freie Meinungsäußerung und Information. -/
  | meinungsUndInformationsfreiheit
  /-- Buchst. b: Rechtliche Verpflichtung zur Verarbeitung oder Aufgabe im öffentlichen Interesse /
      Ausübung öffentlicher Gewalt. -/
  | rechtlicheVerpflichtungOderOeffentlicheAufgabe
  /-- Buchst. c: Öffentliches Interesse im Bereich der öffentlichen Gesundheit (Art. 9 Abs. 2
      Buchst. h, i, Abs. 3). -/
  | oeffentlicheGesundheitArt9
  /-- Buchst. d: Archiv-, Forschungs- oder Statistikzwecke nach Art. 89 Abs. 1 bei ernsthafter
      Beeinträchtigung oder Unmöglichkeit der Zielverwirklichung. -/
  | archivForschungStatistikArt89
  /-- Buchst. e: Geltendmachung, Ausübung oder Verteidigung von Rechtsansprüchen. -/
  | rechtsansprueche
deriving DecidableEq, Repr

/-- Sachverhalt einer Löschungsprüfung nach Art. 17 Abs. 1 und 3. -/
structure LoeschungsfallArt17 where
  /-- Geltend gemachter Löschungsgrund nach Art. 17 Abs. 1 (`none`, wenn kein Grund vorliegt). -/
  grund : Option Loeschungsgrund
  /-- Sind die tatbestandlichen Voraussetzungen des Grundes erfüllt? (Pflichtfeld ohne
      stillschweigenden Default; bei Wertungen wie „nicht mehr notwendig“ im Zweifel `.offen`.) -/
  grundErfuellt : Ergebnis
  /-- Einschlägige Ausnahme nach Art. 17 Abs. 3 (`none`, wenn keine Ausnahme in Betracht kommt). -/
  ausnahme : Option Loeschungsausnahme := none
  /-- Ist die Verarbeitung für den genannten Ausnahmezweck „erforderlich“ (Art. 17 Abs. 3)?
      (Im Zweifel `.offen`, wenn eine Ausnahme benannt ist.) -/
  ausnahmeErforderlich : Ergebnis := .offen
deriving DecidableEq, Repr

/-- Art. 17 Abs. 1 und 3: Besteht ein Löschungsanspruch nach Art. 17 (vorbehaltlich Art. 23)?
    * Greift eine Ausnahme nach Abs. 3 (`ausnahme = some _` und `ausnahmeErforderlich = .ja`),
      gilt Abs. 1 nicht (`.nein`).
    * Fehlt ein Löschungsgrund (`grund = none` oder `grundErfuellt = .nein`), besteht kein
      Löschungsanspruch (`.nein`).
    * Bei geklärtem Grund und fehlender Ausnahme besteht der Anspruch (`.ja`); ungeklärte
      Wertungen führen zu `.offen`. -/
def art17LoeschungAnspruch (f : LoeschungsfallArt17) : Ergebnis :=
  let grundStatus : Ergebnis :=
    match f.grund with
    | none => .nein
    | some _ => f.grundErfuellt
  let keineAusnahmeStatus : Ergebnis :=
    match f.ausnahme with
    | none => .ja
    | some _ => nichtErgebnis f.ausnahmeErforderlich
  undErgebnis grundStatus keineAusnahmeStatus

/-! ## Art. 18: Recht auf Einschränkung der Verarbeitung -/

/-- Voraussetzungen für das Recht auf Einschränkung nach Art. 18 Abs. 1 Buchst. a bis d. -/
inductive Einschraenkungsgrund where
  /-- Buchst. a: Richtigkeit von der betroffenen Person bestritten (für Dauer der Überprüfung). -/
  | richtigkeitBestritten
  /-- Buchst. b: Verarbeitung unrechtmäßig, betroffene Person lehnt Löschung ab und verlangt
      Einschränkung. -/
  | unrechtmaessigLoeschungAbgelehnt
  /-- Buchst. c: Verantwortlicher benötigt Daten nicht mehr, betroffene Person benötigt sie für
      Rechtsansprüche. -/
  | nichtMehrBenoetigtAberRechtsansprueche
  /-- Buchst. d: Widerspruch nach Art. 21 Abs. 1 eingelegt, solange Abwägung noch nicht geklärt. -/
  | widerspruchArt21Abs1WaehrendPruefung
deriving DecidableEq, Repr

/-- Art. 18 Abs. 1: Besteht ein Anspruch auf Einschränkung der Verarbeitung? -/
def art18EinschraenkungAnspruch (grund : Option Einschraenkungsgrund)
    (voraussetzungenErfuellt : Ergebnis) : Ergebnis :=
  match grund with
  | none => .nein
  | some _ => voraussetzungenErfuellt

/-- Art. 18 Abs. 2: Steht die Sperrwirkung des Art. 18 Abs. 2 einer Verarbeitung bereits nach
    Abs. 1 eingeschränkter Daten nicht entgegen?
    * Reine Speicherung wird durch Art. 18 Abs. 2 nicht gesperrt (`nurSpeicherung = true` → `.ja`).
    * Jede darüber hinausgehende Verarbeitung ist nach Art. 18 Abs. 2 nur mit Einwilligung, für
      Rechtsansprüche, zum Schutz der Rechte einer anderen Person oder aus Gründen eines wichtigen
      öffentlichen Interesses der Union oder eines Mitgliedstaats nicht gesperrt.
    * Hinweis: Geprüft wird ausschließlich die Sperrwirkung des Art. 18 Abs. 2; die allgemeinen
      Rechtmäßigkeitsvoraussetzungen nach Art. 6 bzw. Art. 9 bleiben unberührt und vorausgesetzt. -/
def art18Abs2NichtGesperrt (nurSpeicherung mitEinwilligung fuerRechtsansprueche
    schutzRechteAnderer : Bool) (wichtigesOeffentlichesInteresse : Ergebnis := .nein) : Ergebnis :=
  if nurSpeicherung || mitEinwilligung || fuerRechtsansprueche || schutzRechteAnderer then .ja
  else wichtigesOeffentlichesInteresse

/-! ## Art. 20: Recht auf Datenübertragbarkeit -/

/-- Sachverhalt einer Prüfung nach Art. 20 Abs. 1 bis 4. -/
structure UebertragbarkeitFallArt20 where
  /-- Wurden die personenbezogenen Daten von der betroffenen Person bereitgestellt (Abs. 1)? -/
  vonBetroffenerBereitgestellt : Bool
  /-- Rechtsgrundlage der Verarbeitung (Abs. 1 Buchst. a verlangt Einwilligung oder Vertrag). -/
  rechtsgrundlage : Rechtsgrundlage
  /-- Erfolgt die Verarbeitung mithilfe automatisierter Verfahren (Abs. 1 Buchst. b)? -/
  automatisiert : Bool
  /-- Ist die Verarbeitung für eine Aufgabe im öffentlichen Interesse oder in Ausübung
      öffentlicher Gewalt erforderlich (Ausschluss nach Abs. 3 Satz 2)? -/
  erforderlichFuerOeffentlicheAufgabe : Bool := false
  /-- Beeinträchtigt die Ausübung die Rechte und Freiheiten anderer Personen (Abs. 4)? -/
  beeintraechtigtRechteAnderer : Ergebnis := .nein
deriving DecidableEq, Repr

/-- Art. 20 Abs. 1 Buchst. a: Ist die Rechtsgrundlage übertragbarkeitsfähig?
    Nur Einwilligung (Art. 6 Abs. 1 Buchst. a, Art. 9 Abs. 2 Buchst. a) oder Vertrag (Art. 6 Abs. 1
    Buchst. b). -/
def Rechtsgrundlage.uebertragbarkeitsfaehig : Rechtsgrundlage → Bool
  | .einwilligungArt6Abs1a | .einwilligungArt9Abs2a | .vertragArt6Abs1b => true
  | _ => false

/-- Art. 20 Abs. 1, 3 und 4: Anspruch auf Erhalt der Daten in strukturiertem, gängigem und
    maschinenlesbarem Format. -/
def art20ErhaltAnspruch (f : UebertragbarkeitFallArt20) : Ergebnis :=
  if !f.vonBetroffenerBereitgestellt || !f.rechtsgrundlage.uebertragbarkeitsfaehig ||
      !f.automatisiert || f.erforderlichFuerOeffentlicheAufgabe then
    .nein
  else
    nichtErgebnis f.beeintraechtigtRechteAnderer

/-- Art. 20 Abs. 2 i. V. m. Abs. 1, 3 und 4: Anspruch auf Direktübermittlung von einem
    Verantwortlichen an einen anderen Verantwortlichen (zusätzlich: technische Machbarkeit). -/
def art20DirektuebermittlungAnspruch (f : UebertragbarkeitFallArt20)
    (technischMachbar : Ergebnis) : Ergebnis :=
  undErgebnis (art20ErhaltAnspruch f) technischMachbar

/-! ## Art. 21: Widerspruchsrecht (Abs. 1 Abwägung vs. Abs. 2–3 absoluter Direktwerbewiderspruch) -/

/-- Art. 21 Abs. 1: Löst der Widerspruch ein Verarbeitungsverbot nach Art. 21 Abs. 1 aus?
    * Nur bei Verarbeitung aufgrund Art. 6 Abs. 1 Buchst. e oder f (einschließlich darauf
      gestütztem Profiling).
    * Erfordert Gründe aus der besonderen Situation der betroffenen Person (`besondereSituation`).
    * Weist der Verantwortliche zwingende schutzwürdige überwiegende Gründe nach oder dient die
      Verarbeitung Rechtsansprüchen, greift das Verarbeitungsverbot nicht (`.nein`).
    * Ist die Abwägung ungeklärt (`.offen`), bleibt das Verbot `.offen` (währenddessen greift
      ggf. das Recht auf Einschränkung nach Art. 18 Abs. 1 Buchst. d). -/
def art21Abs1Verarbeitungsverbot (rechtsgrundlage : Rechtsgrundlage)
    (widerspruchEingelegt : Bool)
    (besondereSituation zwingendeSchutzwuerdigeGruendeNachgewiesen dientRechtsanspruechen :
      Ergebnis) : Ergebnis :=
  if !widerspruchEingelegt then .nein
  else match rechtsgrundlage with
    | .oeffentlicheAufgabeArt6Abs1e | .berechtigtesInteresseArt6Abs1f =>
      undErgebnis besondereSituation
        (nichtErgebnis (oderErgebnis zwingendeSchutzwuerdigeGruendeNachgewiesen
          dientRechtsanspruechen))
    | _ => .nein

/-- Art. 21 Abs. 2 und 3: Löst der Widerspruch gegen Direktwerbung (einschließlich damit
    verbundenem Profiling) ein **absolutes** Verarbeitungsverbot für Zwecke der Direktwerbung aus?
    Keine besondere Situation erforderlich, keine Abwägung mit zwingenden schutzwürdigen Gründen
    und kein Rechtsanspruchsvorbehalt möglich. -/
def art21DirektwerbungVerarbeitungsverbot (zweckDirektwerbung widerspruchEingelegt : Bool) :
    Ergebnis :=
  if zweckDirektwerbung && widerspruchEingelegt then .ja else .nein

/-! ## Art. 22: Automatisierte Entscheidungen im Einzelfall einschließlich Profiling -/

/-- Ausnahmetatbestände nach Art. 22 Abs. 2 Buchst. a bis c. -/
inductive AusnahmeArt22Abs2 where
  /-- Keine der Ausnahmen des Art. 22 Abs. 2 greift. -/
  | keine
  /-- Buchst. a: Für Abschluss oder Erfüllung eines Vertrags zwischen betroffener Person und
      Verantwortlichem erforderlich (`erforderlichkeit` als Einzelfallwertung). -/
  | vertrag (erforderlichkeit : Ergebnis)
  /-- Buchst. b: Zulässig aufgrund von Rechtsvorschriften der Union oder der Mitgliedstaaten mit
      angemessenen Maßnahmen zur Wahrung der Rechte, Freiheiten und berechtigten Interessen. -/
  | rechtsvorschrift (angemesseneGesetzlicheGarantien : Ergebnis)
  /-- Buchst. c: Ausdrückliche Einwilligung der betroffenen Person. -/
  | ausdruecklicheEinwilligung
deriving DecidableEq, Repr

/-- Schutzmaßnahmen nach Art. 22 Abs. 3 für Fälle des Art. 22 Abs. 2 Buchst. a und c.
    Die drei genannten Mindestgarantien (Eingreifen einer Person, Darlegung des eigenen Standpunkts,
    Anfechtung der Entscheidung) sind zwingend; die Gesamtangemessenheit bleibt Einzelfallwertung. -/
structure GarantienArt22Abs3 where
  eingreifenEinerPerson : Bool
  darlegungEigenerStandpunkt : Bool
  anfechtungEntscheidung : Bool
  angemesseneMassnahmenGesamt : Ergebnis := .offen
deriving DecidableEq, Repr

/-- Prüft die Mindestgarantien und Gesamtangemessenheit nach Art. 22 Abs. 3. -/
def GarantienArt22Abs3.erfuellt (g : GarantienArt22Abs3) : Ergebnis :=
  if !g.eingreifenEinerPerson || !g.darlegungEigenerStandpunkt || !g.anfechtungEntscheidung then
    .nein
  else
    g.angemesseneMassnahmenGesamt

/-- Besondere Schranke des Art. 22 Abs. 4 für besondere Kategorien nach Art. 9 Abs. 1. -/
structure BesondereDatenArt22Abs4 where
  /-- Beruht die Entscheidung auf besonderen Kategorien nach Art. 9 Abs. 1? -/
  beruhtAufArt9Daten : Bool := false
  /-- Gilt Art. 9 Abs. 2 Buchst. a (ausdrückliche Einwilligung) oder Buchst. g (erhebliches
      öffentliches Interesse auf Grundlage von Unions- oder Mitgliedstaatsrecht)? -/
  art9Abs2BuchstAoderG : Bool := false
  /-- Wurden angemessene Schutzmaßnahmen getroffen (Einzelfallwertung)? -/
  angemesseneSchutzmassnahmen : Ergebnis := .offen
deriving DecidableEq, Repr

/-- Prüft die Zulässigkeit der Einbeziehung besonderer Kategorien nach Art. 22 Abs. 4. -/
def BesondereDatenArt22Abs4.zulaessig (b : BesondereDatenArt22Abs4) : Ergebnis :=
  if !b.beruhtAufArt9Daten then .ja
  else if !b.art9Abs2BuchstAoderG then .nein
  else b.angemesseneSchutzmassnahmen

/-- Gesamtsachverhalt einer automatisierten Einzelentscheidung nach Art. 22 Abs. 1 bis 4. -/
structure FallArt22 where
  /-- Liegt eine „Entscheidung“ im Sinne des Art. 22 Abs. 1 vor (nach EuGH Rs. C-634/21
      *SCHUFA Holding* auch die automatisierte Erstellung eines Wahrscheinlichkeitswerts [Scoring],
      sofern ein Dritter diesen maßgeblich für Begründung, Durchführung oder Beendigung eines
      Vertragsverhältnisses heranzieht; bei Zweifel → `.offen`)? -/
  entscheidungImSinneArt22 : Ergebnis
  /-- Beruht die Entscheidung ausschließlich auf einer automatisierten Verarbeitung (einschl.
      Profiling; Abgrenzung zu substanzieller menschlicher Mitwirkung → bei Zweifel `.offen`)? -/
  ausschliesslichAutomatisiert : Ergebnis
  /-- Entfaltet die Entscheidung rechtliche Wirkung oder beeinträchtigt sie die betroffene Person
      in ähnlicher Weise erheblich? (Unbestimmter Rechtsbegriff → bei Zweifel `.offen`.) -/
  rechtlicheOderErheblicheWirkung : Ergebnis
  ausnahme : AusnahmeArt22Abs2
  garantienAbs3 : GarantienArt22Abs3 :=
    { eingreifenEinerPerson := false, darlegungEigenerStandpunkt := false,
      anfechtungEntscheidung := false }
  besondereDaten : BesondereDatenArt22Abs4 := {}
deriving DecidableEq, Repr

/-- Art. 22 Abs. 1 bis 4: Ist die Entscheidung im Hinblick auf Art. 22 zulässig?
    (Sonstige Rechtmäßigkeitsvoraussetzungen wie Art. 6 bleiben unberührt.) -/
def art22EntscheidungZulaessig (f : FallArt22) : Ergebnis :=
  let tatbestandAbs1 : Ergebnis :=
    undErgebnis f.entscheidungImSinneArt22
      (undErgebnis f.ausschliesslichAutomatisiert f.rechtlicheOderErheblicheWirkung)
  let ausnahmeUndGarantien : Ergebnis :=
    match f.ausnahme with
    | .keine => .nein
    | .vertrag erf => undErgebnis erf f.garantienAbs3.erfuellt
    | .rechtsvorschrift garantien => garantien
    | .ausdruecklicheEinwilligung => f.garantienAbs3.erfuellt
  let abs2bis4 : Ergebnis := undErgebnis ausnahmeUndGarantien f.besondereDaten.zulaessig
  oderErgebnis (nichtErgebnis tatbestandAbs1) abs2bis4

/-! ## Schwellen-, Grenz- und Struktursätze -/

-- Definitionssätze zu Art. 16 --

/-- Art. 16: Berichtigung unrichtiger Daten vs. zweckabhängige Vervollständigung. -/
theorem art16_beispiele_definition :
    art16BerichtigungAnspruch .ja = .ja ∧
    art16BerichtigungAnspruch .nein = .nein ∧
    art16BerichtigungAnspruch .offen = .offen ∧
    art16VervollstaendigungAnspruch .ja .ja = .ja ∧
    art16VervollstaendigungAnspruch .ja .offen = .offen ∧
    art16VervollstaendigungAnspruch .ja .nein = .nein := by
  decide

/-- Art. 17 Abs. 1 und 3: Löschungsgründe, Ausnahmen, Gegenproben (`.nein`/`.offen`) und
    konservativer Default für `ausnahmeErforderlich`. -/
theorem art17_loeschung_und_ausnahmen :
    -- Grund ohne Ausnahme → .ja
    art17LoeschungAnspruch
      { grund := some .nichtMehrNotwendig, grundErfuellt := .ja } = .ja ∧
    art17LoeschungAnspruch
      { grund := some .einwilligungWiderrufenOhneAndereGrundlage, grundErfuellt := .ja } = .ja ∧
    art17LoeschungAnspruch
      { grund := some .widerspruchArt21Abs2Direktwerbung, grundErfuellt := .ja } = .ja ∧
    art17LoeschungAnspruch
      { grund := some .unrechtmaessigVerarbeitet, grundErfuellt := .ja } = .ja ∧
    art17LoeschungAnspruch
      { grund := some .rechtlicheVerpflichtungZurLoeschung, grundErfuellt := .ja } = .ja ∧
    art17LoeschungAnspruch
      { grund := some .kindDatenArt8Abs1, grundErfuellt := .ja } = .ja ∧
    -- Gegenproben: kein Grund / Voraussetzungen nicht erfüllt / Voraussetzungen offen
    art17LoeschungAnspruch { grund := none, grundErfuellt := .ja } = .nein ∧
    art17LoeschungAnspruch
      { grund := some .nichtMehrNotwendig, grundErfuellt := .nein } = .nein ∧
    art17LoeschungAnspruch
      { grund := some .nichtMehrNotwendig, grundErfuellt := .offen } = .offen ∧
    -- Jede einschlägige und erforderliche Ausnahme nach Abs. 3 sperrt die Löschung → .nein
    art17LoeschungAnspruch
      { grund := some .nichtMehrNotwendig, grundErfuellt := .ja,
        ausnahme := some .meinungsUndInformationsfreiheit,
        ausnahmeErforderlich := .ja } = .nein ∧
    art17LoeschungAnspruch
      { grund := some .unrechtmaessigVerarbeitet, grundErfuellt := .ja,
        ausnahme := some .rechtsansprueche,
        ausnahmeErforderlich := .ja } = .nein ∧
    -- Ungeklärte Erforderlichkeit der Ausnahme (auch als konservativer Default) → .offen
    art17LoeschungAnspruch
      { grund := some .nichtMehrNotwendig, grundErfuellt := .ja,
        ausnahme := some .meinungsUndInformationsfreiheit } = .offen ∧
    -- Ausnahme greift, ist aber nicht erforderlich → Löschung .ja
    art17LoeschungAnspruch
      { grund := some .nichtMehrNotwendig, grundErfuellt := .ja,
        ausnahme := some .rechtsansprueche,
        ausnahmeErforderlich := .nein } = .ja := by
  decide

/-- Jede nach Art. 17 Abs. 3 erforderliche Ausnahme schließt den Löschungsanspruch nach Abs. 1
    ausnahmslos aus. -/
theorem art17_ausnahme_sperrt_loeschung (g : Option Loeschungsgrund) (ge : Ergebnis)
    (a : Loeschungsausnahme) :
    art17LoeschungAnspruch
      { grund := g, grundErfuellt := ge, ausnahme := some a, ausnahmeErforderlich := .ja } =
      .nein := by
  cases g <;> cases ge <;> rfl

/-- Art. 18 Abs. 1 und 2: Einschränkungsgrund (inkl. Gegenproben `.nein`/`.offen`) und
    Sperrwirkung nach Abs. 2 (Speicherung stets ungesperrt, sonstige Verarbeitung nur bei
    gesetzlicher Ausnahme). -/
theorem art18_einschraenkung_beispiele :
    art18EinschraenkungAnspruch (some .richtigkeitBestritten) .ja = .ja ∧
    art18EinschraenkungAnspruch (some .widerspruchArt21Abs1WaehrendPruefung) .ja = .ja ∧
    art18EinschraenkungAnspruch (some .richtigkeitBestritten) .nein = .nein ∧
    art18EinschraenkungAnspruch (some .richtigkeitBestritten) .offen = .offen ∧
    art18EinschraenkungAnspruch none .ja = .nein ∧
    -- Reine Speicherung durch Art. 18 Abs. 2 nicht gesperrt
    art18Abs2NichtGesperrt true false false false .nein = .ja ∧
    -- Ohne Ausnahme gesperrt
    art18Abs2NichtGesperrt false false false false .nein = .nein ∧
    -- Mit Einwilligung / Rechtsansprüchen / Schutz Rechte anderer nicht gesperrt
    art18Abs2NichtGesperrt false true false false .nein = .ja ∧
    art18Abs2NichtGesperrt false false true false .nein = .ja ∧
    art18Abs2NichtGesperrt false false false true .nein = .ja ∧
    -- Wichtiges öffentliches Interesse ungeklärt → .offen
    art18Abs2NichtGesperrt false false false false .offen = .offen := by
  decide

/-- Art. 20 Abs. 1 bis 4: Kumulative Voraussetzungen (bereitgestellt + Einwilligung/Vertrag +
    automatisiert), Ausschluss nach Abs. 3 Satz 2 und Schranke der Rechte anderer nach Abs. 4. -/
theorem art20_datenuebertragbarkeit_beispiele :
    let basis : UebertragbarkeitFallArt20 :=
      { vonBetroffenerBereitgestellt := true,
        rechtsgrundlage := .vertragArt6Abs1b,
        automatisiert := true }
    -- Vertrag + automatisiert + bereitgestellt → .ja
    art20ErhaltAnspruch basis = .ja ∧
    -- Einwilligung (Art. 6(1)(a) und Art. 9(2)(a)) → .ja
    art20ErhaltAnspruch { basis with rechtsgrundlage := .einwilligungArt6Abs1a } = .ja ∧
    art20ErhaltAnspruch { basis with rechtsgrundlage := .einwilligungArt9Abs2a } = .ja ∧
    -- Nicht von der betroffenen Person bereitgestellt → .nein
    art20ErhaltAnspruch { basis with vonBetroffenerBereitgestellt := false } = .nein ∧
    -- Berechtigtes Interesse / rechtliche Verpflichtung / öffentliche Aufgabe → .nein
    art20ErhaltAnspruch { basis with rechtsgrundlage := .berechtigtesInteresseArt6Abs1f } = .nein ∧
    art20ErhaltAnspruch { basis with rechtsgrundlage := .rechtlicheVerpflichtungArt6Abs1c } = .nein ∧
    art20ErhaltAnspruch { basis with rechtsgrundlage := .oeffentlicheAufgabeArt6Abs1e } = .nein ∧
    -- Nicht automatisiert (Papierakte) → .nein
    art20ErhaltAnspruch { basis with automatisiert := false } = .nein ∧
    -- Ausschluss nach Art. 20 Abs. 3 Satz 2 → .nein
    art20ErhaltAnspruch { basis with erforderlichFuerOeffentlicheAufgabe := true } = .nein ∧
    -- Direktübermittlung (Abs. 2) hängt an technischer Machbarkeit
    art20DirektuebermittlungAnspruch basis .ja = .ja ∧
    art20DirektuebermittlungAnspruch basis .nein = .nein ∧
    art20DirektuebermittlungAnspruch basis .offen = .offen ∧
    -- Schranke der Rechte anderer (Art. 20 Abs. 4)
    art20ErhaltAnspruch { basis with beeintraechtigtRechteAnderer := .ja } = .nein ∧
    art20ErhaltAnspruch { basis with beeintraechtigtRechteAnderer := .offen } = .offen := by
  decide

/-- Ohne automatisierte Verarbeitung besteht nach Art. 20 Abs. 1 Buchst. b nie ein Anspruch auf
    Datenübertragbarkeit. -/
theorem art20_ohne_automatisierung_immer_nein (f : UebertragbarkeitFallArt20)
    (h : f.automatisiert = false) :
    art20ErhaltAnspruch f = .nein := by
  simp [art20ErhaltAnspruch, h]

/-- Art. 21 Abs. 1 vs. Abs. 2–3: Abwägung bei allgemeinem Widerspruch (inkl. Gegenproben
    `.nein`/`.offen`) vs. absolutes Verbot bei Widerspruch gegen Direktwerbung. -/
theorem art21_allgemein_vs_direktwerbung :
    -- Art. 21 Abs. 1 bei Art. 6(1)(f): ohne überwiegende Gründe → Verarbeitungsverbot (.ja)
    art21Abs1Verarbeitungsverbot .berechtigtesInteresseArt6Abs1f true .ja .nein .nein = .ja ∧
    -- Ohne eingelegten Widerspruch → .nein
    art21Abs1Verarbeitungsverbot .berechtigtesInteresseArt6Abs1f false .ja .nein .nein = .nein ∧
    -- Ohne Gründe aus besonderer Situation → .nein; bei ungeklärter besonderer Situation → .offen
    art21Abs1Verarbeitungsverbot .berechtigtesInteresseArt6Abs1f true .nein .nein .nein = .nein ∧
    art21Abs1Verarbeitungsverbot .berechtigtesInteresseArt6Abs1f true .offen .nein .nein = .offen ∧
    art21Abs1Verarbeitungsverbot .berechtigtesInteresseArt6Abs1f true .offen .ja .nein = .nein ∧
    -- Bei ungeklärten „zwingenden schutzwürdigen Gründen“ oder ungeklärten Rechtsansprüchen → .offen
    art21Abs1Verarbeitungsverbot .berechtigtesInteresseArt6Abs1f true .ja .offen .nein = .offen ∧
    art21Abs1Verarbeitungsverbot .berechtigtesInteresseArt6Abs1f true .ja .nein .offen = .offen ∧
    -- Bei nachgewiesenen überwiegenden Gründen oder Rechtsansprüchen → kein Verbot (.nein)
    art21Abs1Verarbeitungsverbot .berechtigtesInteresseArt6Abs1f true .ja .ja .nein = .nein ∧
    art21Abs1Verarbeitungsverbot .oeffentlicheAufgabeArt6Abs1e true .ja .nein .ja = .nein ∧
    -- Auf Vertrag (Art. 6(1)(b)) ist Art. 21 Abs. 1 nicht anwendbar → .nein
    art21Abs1Verarbeitungsverbot .vertragArt6Abs1b true .ja .nein .nein = .nein ∧
    -- Art. 21 Abs. 2 und 3: Widerspruch gegen Direktwerbung sperrt ausnahmslos → .ja
    art21DirektwerbungVerarbeitungsverbot true true = .ja ∧
    art21DirektwerbungVerarbeitungsverbot true false = .nein ∧
    art21DirektwerbungVerarbeitungsverbot false true = .nein := by
  decide

/-- Struktursatz: Der Widerspruch gegen Direktwerbung (Art. 21 Abs. 2–3) sperrt die Verarbeitung
    für Direktwerbung absolut, während ein allgemeiner Widerspruch (Art. 21 Abs. 1) durch
    nachgewiesene zwingende schutzwürdige Gründe oder Rechtsansprüche überwunden wird. -/
theorem art21_direktwerbung_absolut_gegenueber_abs1 (r : Rechtsgrundlage) (bs : Ergebnis) :
    art21DirektwerbungVerarbeitungsverbot true true = .ja ∧
    art21Abs1Verarbeitungsverbot r true bs .ja .nein = .nein ∧
    art21Abs1Verarbeitungsverbot r true bs .nein .ja = .nein := by
  cases r <;> cases bs <;> decide

/-- Art. 22 Abs. 1 bis 4: Verbot, SCHUFA-Entscheidungsbegriff, dreiwertige Automatisierung,
    Ausnahmen, Mindestgarantien nach Abs. 3 und Art.-9-Sperre nach Abs. 4. -/
theorem art22_automatisierte_entscheidungen_beispiele :
    let volleGarantien : GarantienArt22Abs3 :=
      { eingreifenEinerPerson := true, darlegungEigenerStandpunkt := true,
        anfechtungEntscheidung := true, angemesseneMassnahmenGesamt := .ja }
    let grundfall : FallArt22 :=
      { entscheidungImSinneArt22 := .ja,
        ausschliesslichAutomatisiert := .ja,
        rechtlicheOderErheblicheWirkung := .ja,
        ausnahme := .keine }
    -- Ohne Ausnahme: verboten (.nein)
    art22EntscheidungZulaessig grundfall = .nein ∧
    -- Keine Entscheidung i. S. d. Art. 22 (z. B. Scoring ohne maßgebliche Heranziehung) → .ja
    art22EntscheidungZulaessig { grundfall with entscheidungImSinneArt22 := .nein } = .ja ∧
    -- Unklar, ob SCHUFA-Kriterium (maßgebliche Heranziehung) erfüllt: ohne Ausnahme .offen, mit gültiger Ausnahme .ja
    art22EntscheidungZulaessig { grundfall with entscheidungImSinneArt22 := .offen } = .offen ∧
    art22EntscheidungZulaessig
      { grundfall with
        entscheidungImSinneArt22 := .offen,
        ausnahme := .ausdruecklicheEinwilligung,
        garantienAbs3 := volleGarantien } = .ja ∧
    -- Nicht ausschließlich automatisiert (echte menschliche Letztentscheidung): Art. 22 greift nicht
    art22EntscheidungZulaessig { grundfall with ausschliesslichAutomatisiert := .nein } = .ja ∧
    -- Grenzfall menschlicher Mitwirkung (nur formales Abnicken?): ohne Ausnahme .offen
    art22EntscheidungZulaessig { grundfall with ausschliesslichAutomatisiert := .offen } = .offen ∧
    -- Keine rechtliche oder ähnlich erhebliche Wirkung → .ja
    art22EntscheidungZulaessig { grundfall with rechtlicheOderErheblicheWirkung := .nein } = .ja ∧
    -- Unklare erhebliche Beeinträchtigung ohne Ausnahme → .offen
    art22EntscheidungZulaessig { grundfall with rechtlicheOderErheblicheWirkung := .offen } = .offen ∧
    -- Vertrag + volle Garantien → .ja; Erforderlichkeit .nein/.offen; fehlendes menschliches Eingreifen → .nein
    art22EntscheidungZulaessig
      { grundfall with ausnahme := .vertrag .ja, garantienAbs3 := volleGarantien } = .ja ∧
    art22EntscheidungZulaessig
      { grundfall with ausnahme := .vertrag .nein, garantienAbs3 := volleGarantien } = .nein ∧
    art22EntscheidungZulaessig
      { grundfall with ausnahme := .vertrag .offen, garantienAbs3 := volleGarantien } = .offen ∧
    art22EntscheidungZulaessig
      { grundfall with
        ausnahme := .vertrag .ja,
        garantienAbs3 := { volleGarantien with eingreifenEinerPerson := false } } = .nein ∧
    -- Gesamtangemessenheit offen → .offen
    art22EntscheidungZulaessig
      { grundfall with
        ausnahme := .ausdruecklicheEinwilligung,
        garantienAbs3 := { volleGarantien with angemesseneMassnahmenGesamt := .offen } } = .offen ∧
    -- Gesetzliche Rechtsgrundlage (Abs. 2 Buchst. b): .ja / .nein / .offen
    art22EntscheidungZulaessig
      { grundfall with ausnahme := .rechtsvorschrift .ja } = .ja ∧
    art22EntscheidungZulaessig
      { grundfall with ausnahme := .rechtsvorschrift .nein } = .nein ∧
    art22EntscheidungZulaessig
      { grundfall with ausnahme := .rechtsvorschrift .offen } = .offen ∧
    -- Art. 22 Abs. 4: Besondere Daten ohne Art. 9 Abs. 2 Buchst. a oder g → .nein
    art22EntscheidungZulaessig
      { grundfall with
        ausnahme := .vertrag .ja,
        garantienAbs3 := volleGarantien,
        besondereDaten := { beruhtAufArt9Daten := true, art9Abs2BuchstAoderG := false } } = .nein ∧
    -- Art. 22 Abs. 4: Besondere Daten mit Art. 9 Abs. 2 Buchst. a/g und Schutzmaßnahmen .ja / .nein / .offen
    art22EntscheidungZulaessig
      { grundfall with
        ausnahme := .ausdruecklicheEinwilligung,
        garantienAbs3 := volleGarantien,
        besondereDaten :=
          { beruhtAufArt9Daten := true, art9Abs2BuchstAoderG := true,
            angemesseneSchutzmassnahmen := .ja } } = .ja ∧
    art22EntscheidungZulaessig
      { grundfall with
        ausnahme := .ausdruecklicheEinwilligung,
        garantienAbs3 := volleGarantien,
        besondereDaten :=
          { beruhtAufArt9Daten := true, art9Abs2BuchstAoderG := true,
            angemesseneSchutzmassnahmen := .nein } } = .nein ∧
    art22EntscheidungZulaessig
      { grundfall with
        ausnahme := .ausdruecklicheEinwilligung,
        garantienAbs3 := volleGarantien,
        besondereDaten :=
          { beruhtAufArt9Daten := true, art9Abs2BuchstAoderG := true,
            angemesseneSchutzmassnahmen := .offen } } = .offen := by
  decide

/-- Fehlt das Recht auf Eingreifen einer Person nach Art. 22 Abs. 3, ist eine ausschließlich
    automatisierte Entscheidung mit rechtlicher/erheblicher Wirkung auf Vertrags- oder
    Einwilligungsbasis stets unzulässig. -/
theorem art22_3_ohne_menschliches_eingreifen_unzul (f : FallArt22)
    (hEnt : f.entscheidungImSinneArt22 = .ja)
    (hAuto : f.ausschliesslichAutomatisiert = .ja)
    (hWirk : f.rechtlicheOderErheblicheWirkung = .ja)
    (hEin : f.garantienAbs3.eingreifenEinerPerson = false)
    (hAusn : f.ausnahme = .ausdruecklicheEinwilligung ∨ ∃ e, f.ausnahme = .vertrag e) :
    art22EntscheidungZulaessig f = .nein := by
  rcases hAusn with h | ⟨e, h⟩
  · simp [art22EntscheidungZulaessig, hEnt, hAuto, hWirk, h, GarantienArt22Abs3.erfuellt, hEin,
      undErgebnis, oderErgebnis, nichtErgebnis]
  · cases e <;>
      simp [art22EntscheidungZulaessig, hEnt, hAuto, hWirk, h, GarantienArt22Abs3.erfuellt, hEin,
        undErgebnis, oderErgebnis, nichtErgebnis]

end EuLawLean.DSGVO
