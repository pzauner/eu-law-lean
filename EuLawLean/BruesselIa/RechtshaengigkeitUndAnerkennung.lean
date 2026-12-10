import EuLawLean.BruesselIa.SchutzUndAusschliesslich

/-!
# Brüssel-Ia-Verordnung: Rechtshängigkeit, Anti-Torpedo, Anerkennung, zeitliche Geltung und Dänemark (Art. 29–34, 36, 39, 45, 52, 66, 81 VO (EU) Nr. 1215/2012)

Fassung: Konsolidierte Fassung vom 26. 2. 2015 (`02012R1215-20150226`, inkl. VO (EU) Nr. 542/2014,
DelVO (EU) 2015/281 und Berichtigung ABl. L 264 vom 30. 9. 2016, S. 43) der Verordnung (EU)
Nr. 1215/2012; Erstfassung im Amtsblatt ABl. L 351 vom 20. 12. 2012, S. 1 (`32012R1215`)
ausschließlich für wörtliche Zitate aus den Erwägungsgründen (ErwG 8, 22, 41).

Modelliert:
* Art. 29, Art. 30 und Art. 31 Abs. 1 bis 4 i. V. m. ErwG 22 (Rechtshängigkeit, Konnexität und
  Anti-Torpedo-Regel):
  - Allgemeine Rechtshängigkeitsregel des Art. 29 (Priorität des zuerst angerufenen Gerichts bei
    identischem Anspruch und denselben Parteien: zwingende Aussetzung und anschließende
    Unzuständigkeitserklärung des später angerufenen Gerichts).
  - Im Zusammenhang stehende Verfahren nach Art. 30 (Ermessensaussetzung und Ermessensabgabe auf
    Parteiantrag bei erstinstanzlicher Anhängigkeit, Zuständigkeit und Verbindungszulässigkeit).
  - Konkurrierende ausschließliche Zuständigkeiten nach Art. 31 Abs. 1 (z. B. 6-Monats-Ausnahme
    des Art. 24 Nr. 1 UAbs. 2).
  - Anti-Torpedo-Ausnahme des Art. 31 Abs. 2 und 3 zugunsten eines nach Art. 25 ausschließlich
    vereinbarten Gerichts: Selbst das **zuerst** angerufene, nicht vereinbarte Gericht muss das
    Verfahren aussetzen, sobald das vereinbarte Gericht angerufen wird (vorbehaltlich rügeloser
    Einlassung nach Art. 26 und sofern keine widersprüchlichen ausschließlichen Vereinbarungen
    nach ErwG 22 Abs. 2 vorliegen), und sich nach positiver Zuständigkeitsfeststellung des
    vereinbarten Gerichts für unzuständig erklären.
  - Schutz-Gegenausnahme des Art. 31 Abs. 4: In Streitigkeiten der Abschnitte 3, 4 oder 5 greift
    die Anti-Torpedo-Sperre nicht, wenn der Kläger die geschützte schwächere Partei ist und die
    Gerichtsstandsvereinbarung nach dem Schutzabschnitt ungültig ist.
* Art. 33 und Art. 34 (Drittstaaten-Rechtshängigkeit und Ermessen):
  - Enge Eingangsschranke: nur anwendbar, wenn die mitgliedstaatliche Zuständigkeit auf Art. 4, 7,
    8 oder 9 beruht (nicht bei Abschnitten 3–5, Art. 24, 25 oder 26!) und das Drittstaatsverfahren
    bei Anrufung des mitgliedstaatlichen Gerichts bereits anhängig ist.
  - Ermessensaussetzung nach Art. 33 Abs. 1 bzw. Art. 34 Abs. 1 (Anerkennungsprognose und
    Interesse einer geordneten Rechtspflege), Fortsetzungsgründe nach Art. 33 Abs. 2 sowie der
    scharfe Rechtsfolgenunterschied nach Abschluss des Drittstaatsverfahrens: zwingende
    Einstellung bei Identität (Art. 33 Abs. 3: „stellt … ein“) vs. bloße Ermessenseinstellung
    bei bloßem Zusammenhang (Art. 34 Abs. 3: „kann … einstellen“).
* Art. 36, Art. 39, Art. 45 Abs. 1 Buchst. a bis e, Abs. 2 und 3 sowie Art. 52 (Anerkennung ohne
  besonderes Verfahren, Abschaffung des Exequatur und abschließende Versagungsgründe):
  - Ipso-iure-Anerkennung (Art. 36 Abs. 1) und Vollstreckung ohne Vollstreckbarerklärung (Art. 39).
  - Alle fünf Versagungsgründe des Art. 45 Abs. 1 Buchst. a bis e (Ordre public, fehlende
    Verteidigungsmöglichkeit bei Nichteinlassung samt Rechtsbehelfs-Gegenausnahme nach Buchst. b,
    Unvereinbarkeit mit Inlands- oder früherer Auslandsentscheidung nach Buchst. c und d,
    Verstoß gegen Kap. II Abschnitte 3–5 zulasten eines geschützten Beklagten oder gegen Abschnitt 6
    nach Buchst. e).
  - Striktes Verbot der Nachprüfung der Zuständigkeit (Art. 45 Abs. 3, inkl. Ausschluss aus dem
    Ordre public nach Satz 2) und Verbot der *révision au fond* (Art. 52): Selbst ein Verstoß des
    Ursprungsgerichts gegen eine ausschließliche Art.-25-Prorogation oder gegen die
    Anti-Torpedo-Aussetzungspflicht des Art. 31 Abs. 2 bis 3 trägt keine Anerkennungsversagung!
  - Explizite Lesart `LesartBelehrungsverstossArt45` für die Auswirkung einer unterlassenen
    gerichtlichen Belehrung nach Art. 26 Abs. 2 im Rahmen von Art. 45 Abs. 1 Buchst. e Ziff. i.
* Art. 66 und Art. 81 sowie Dänemark-Sonderstellung (ErwG 8, ErwG 41, Parallelabkommen 2005):
  - Zeitliche Anwendbarkeit ab dem 10. Januar 2015 (`20150110`) allein nach dem Datum der
    Verfahrenseinleitung (bzw. Urkundenerrichtung oder Vergleichsbilligung), nicht nach dem
    Urteils- oder Vertragsdatum; Fortgeltung der VO (EG) Nr. 44/2001 für Altverfahren vor dem
    10. Januar 2015 (Art. 66 Abs. 2); vorgezogener Geltungsbeginn der Art. 75–76 am 10. Januar 2014
    (`20140110`, Art. 81 Abs. 2).
  - Sonderstellung Dänemarks: Gegenüberstellung von `LesartDaenemark.parallelabkommenGeltend`
    (völkervertragliche Geltung über das Parallelabkommen EU–Dänemark 2005, Beschluss 2006/325/EG,
    und die dänische Notifikation vom 20. 12. 2012, ABl. L 79/4) und
    `LesartDaenemark.nurVerordnungOhneAbkommen` (isolierter ErwG 41 / Protokoll Nr. 22) im Kontrast
    zu Rom I und Rom II.

Lesarten:
* `LesartBelehrungsverstossArt45` zu Art. 45 Abs. 1 Buchst. e Ziff. i i. V. m. Art. 26 Abs. 2:
  - `schutzlesartVersagung`: Verletzung der zwingenden Belehrungspflicht des Art. 26 Abs. 2
    gegenüber einem geschützten Beklagten lässt die rügelose Einlassung scheitern, sodass die
    Entscheidung gegen Kap. II Abschnitte 3–5 verstößt und nach Art. 45 Abs. 1 Buchst. e Ziff. i
    zu versagen ist.
  - `strengerWortlautAbschnitt7`: Eng am Standort orientierte Wortlautlesart, wonach Art. 26 in
    Abschnitt 7 (und nicht in den Abschnitten 3–5) steht und Art. 45 Abs. 3 eine Nachprüfung von
    Abschnitt 7 sperrt.

Nicht modelliert:
* Autonome Bestimmung des Zeitpunkts der Gerichtsanrufung nach Art. 32 (Einreichung vs. vorherige
  Zustellung) — die zeitliche Reihenfolge der Anrufung wird als Eingabe übergeben.
* Vollstreckungsdetails (Bescheinigung nach Art. 53, Anpassung unbekannter Maßnahmen nach Art. 54,
  Übersetzungsrecht nach Art. 43 Abs. 2, Zwangsgeld nach Art. 55) sowie öffentliche Urkunden und
  gerichtliche Vergleiche im Einzelnen (Art. 58–60).
* Sonderregeln für das Einheitliche Patentgericht und den Benelux-Gerichtshof (Art. 71a–71d) sowie
  vorrangige Übereinkommen (Art. 67–73, insbesondere Lugano 2007 und New York 1958).
-/

namespace EuLawLean.BruesselIa

open EuLawLean

/-! ## Wörtliche Zitate (`02012R1215-20150226` für Artikel, `32012R1215` für Erwägungsgründe) -/

def erwg8 : Zitat := zitat "32012R1215" "ErwG 8"
  "Mit dem Beschluss 2006/325/EG des Rates (7) schloss die Gemeinschaft mit Dänemark ein Abkommen \
  über die Anwendung der Bestimmungen der Verordnung (EG) Nr. 44/2001 in Dänemark."

def erwg22_abs1 : Zitat := zitat "32012R1215" "ErwG 22"
  "In einem solchen Fall muss das zuerst angerufene Gericht das Verfahren aussetzen, sobald das \
  vereinbarte Gericht angerufen wurde, und zwar so lange, bis das letztere Gericht erklärt, dass \
  es gemäß der ausschließlichen Gerichtsstandsvereinbarung nicht zuständig ist."

def erwg22_abs2 : Zitat := zitat "32012R1215" "ErwG 22"
  "Diese Ausnahmeregelung sollte nicht für Fälle gelten, in denen die Parteien widersprüchliche \
  ausschließliche Gerichtsstandsvereinbarungen geschlossen haben oder in denen ein in einer \
  ausschließlichen Gerichtsstandsvereinbarung vereinbartes Gericht zuerst angerufen wurde. In \
  solchen Fällen sollte die allgemeine Rechtshängigkeitsregel dieser Verordnung Anwendung finden."

def erwg41 : Zitat := zitat "32012R1215" "ErwG 41"
  "Gemäß den Artikeln 1 und 2 des dem EUV und dem AEUV beigefügten Protokolls Nr. 22 über die \
  Position Dänemarks beteiligt sich Dänemark nicht an der Annahme dieser Verordnung und ist weder \
  durch diese Verordnung gebunden noch zu ihrer Anwendung verpflichtet; dabei steht es Dänemark \
  jedoch gemäß Artikel 3 des Abkommens vom 19. Oktober 2005 zwischen der Europäischen Gemeinschaft \
  und dem Königreich Dänemark über die gerichtliche Zuständigkeit und die Anerkennung und \
  Vollstreckung von Entscheidungen in Zivil- und Handelssachen (13) frei, die Änderungen der \
  Verordnung (EG) Nr. 44/2001 anzuwenden —"

def art29_1 : Zitat := zitat "02012R1215-20150226" "Art. 29 Abs. 1"
  "Werden bei Gerichten verschiedener Mitgliedstaaten Klagen wegen desselben Anspruchs zwischen \
  denselben Parteien anhängig gemacht, so setzt das später angerufene Gericht unbeschadet des \
  Artikels 31 Absatz 2 das Verfahren von Amts wegen aus, bis die Zuständigkeit des zuerst \
  angerufenen Gerichts feststeht."

def art29_3 : Zitat := zitat "02012R1215-20150226" "Art. 29 Abs. 3"
  "Sobald die Zuständigkeit des zuerst angerufenen Gerichts feststeht, erklärt sich das später \
  angerufene Gericht zugunsten dieses Gerichts für unzuständig."

def art30_1 : Zitat := zitat "02012R1215-20150226" "Art. 30 Abs. 1"
  "Sind bei Gerichten verschiedener Mitgliedstaaten Verfahren, die im Zusammenhang stehen, \
  anhängig, so kann jedes später angerufene Gericht das Verfahren aussetzen."

def art30_2 : Zitat := zitat "02012R1215-20150226" "Art. 30 Abs. 2"
  "Ist das beim zuerst angerufenen Gericht anhängige Verfahren in erster Instanz anhängig, so kann \
  sich jedes später angerufene Gericht auf Antrag einer Partei auch für unzuständig erklären, wenn \
  das zuerst angerufene Gericht für die betreffenden Verfahren zuständig ist und die Verbindung der \
  Verfahren nach seinem Recht zulässig ist."

def art30_3 : Zitat := zitat "02012R1215-20150226" "Art. 30 Abs. 3"
  "Verfahren stehen im Sinne dieses Artikels im Zusammenhang, wenn zwischen ihnen eine so enge \
  Beziehung gegeben ist, dass eine gemeinsame Verhandlung und Entscheidung geboten erscheint, um \
  zu vermeiden, dass in getrennten Verfahren widersprechende Entscheidungen ergehen könnten."

def art31_1 : Zitat := zitat "02012R1215-20150226" "Art. 31 Abs. 1"
  "Ist für die Verfahren die ausschließliche Zuständigkeit mehrerer Gerichte gegeben, so hat sich \
  das zuletzt angerufene Gericht zugunsten des zuerst angerufenen Gerichts für unzuständig zu \
  erklären."

def art31_2 : Zitat := zitat "02012R1215-20150226" "Art. 31 Abs. 2"
  "Wird ein Gericht eines Mitgliedstaats angerufen, das gemäß einer Vereinbarung nach Artikel 25 \
  ausschließlich zuständig ist, so setzt das Gericht des anderen Mitgliedstaats unbeschadet des \
  Artikels 26 das Verfahren so lange aus, bis das auf der Grundlage der Vereinbarung angerufene \
  Gericht erklärt hat, dass es gemäß der Vereinbarung nicht zuständig ist."

def art31_3 : Zitat := zitat "02012R1215-20150226" "Art. 31 Abs. 3"
  "Sobald das in der Vereinbarung bezeichnete Gericht die Zuständigkeit gemäß der Vereinbarung \
  festgestellt hat, erklären sich die Gerichte des anderen Mitgliedstaats zugunsten dieses \
  Gerichts für unzuständig."

def art31_4 : Zitat := zitat "02012R1215-20150226" "Art. 31 Abs. 4"
  "Die Absätze 2 und 3 gelten nicht für Streitigkeiten, die in den Abschnitten 3, 4 oder 5 genannt \
  werden, wenn der Kläger Versicherungsnehmer, Versicherter, Begünstigter des \
  Versicherungsvertrags, Geschädigter, Verbraucher oder Arbeitnehmer ist und die Vereinbarung nach \
  einer in den genannten Abschnitten enthaltenen Bestimmung nicht gültig ist."

def art33_1 : Zitat := zitat "02012R1215-20150226" "Art. 33 Abs. 1"
  "Beruht die Zuständigkeit auf Artikel 4 oder auf den Artikeln 7, 8 oder 9 und ist bei Anrufung \
  eines Gerichts eines Mitgliedstaats wegen desselben Anspruchs zwischen denselben Parteien ein \
  Verfahren vor dem Gericht eines Drittstaats anhängig, so kann das Gericht des Mitgliedstaats das \
  Verfahren aussetzen, wenn a) zu erwarten ist, dass das Gericht des Drittstaats eine Entscheidung \
  erlassen wird, die in dem betreffenden Mitgliedstaat anerkannt und gegebenenfalls vollstreckt \
  werden kann, und b) das Gericht des Mitgliedstaats davon überzeugt ist, dass eine Aussetzung des \
  Verfahrens im Interesse einer geordneten Rechtspflege erforderlich ist."

def art33_3 : Zitat := zitat "02012R1215-20150226" "Art. 33 Abs. 3"
  "Das Gericht des Mitgliedstaats stellt das Verfahren ein, wenn das vor dem Gericht des \
  Drittstaats anhängige Verfahren abgeschlossen ist und eine Entscheidung ergangen ist, die in \
  diesem Mitgliedstaat anerkannt und gegebenenfalls vollstreckt werden kann."

def art34_1 : Zitat := zitat "02012R1215-20150226" "Art. 34 Abs. 1"
  "Beruht die Zuständigkeit auf Artikel 4 oder auf den Artikeln 7, 8 oder 9 und ist bei Anrufung \
  eines Gerichts eines Mitgliedstaats vor einem Gericht eines Drittstaats ein Verfahren anhängig, \
  das mit dem Verfahren vor dem Gericht des Mitgliedstaats in Zusammenhang steht, so kann das \
  Gericht des Mitgliedstaats das Verfahren aussetzen,"

def art34_3 : Zitat := zitat "02012R1215-20150226" "Art. 34 Abs. 3"
  "Das Gericht des Mitgliedstaats kann das Verfahren einstellen, wenn das vor dem Gericht des \
  Drittstaats anhängige Verfahren abgeschlossen ist und eine Entscheidung ergangen ist, die in \
  diesem Mitgliedstaat anerkannt und gegebenenfalls vollstreckt werden kann."

def art36_1 : Zitat := zitat "02012R1215-20150226" "Art. 36 Abs. 1"
  "Die in einem Mitgliedstaat ergangenen Entscheidungen werden in den anderen Mitgliedstaaten \
  anerkannt, ohne dass es hierfür eines besonderen Verfahrens bedarf."

def art39 : Zitat := zitat "02012R1215-20150226" "Art. 39"
  "Eine in einem Mitgliedstaat ergangene Entscheidung, die in diesem Mitgliedstaat vollstreckbar \
  ist, ist in den anderen Mitgliedstaaten vollstreckbar, ohne dass es einer Vollstreckbarerklärung \
  bedarf."

def art45_1_a : Zitat := zitat "02012R1215-20150226" "Art. 45 Abs. 1 Buchst. a"
  "die Anerkennung der öffentlichen Ordnung (ordre public) des ersuchten Mitgliedstaats \
  offensichtlich widersprechen würde;"

def art45_1_b : Zitat := zitat "02012R1215-20150226" "Art. 45 Abs. 1 Buchst. b"
  "dem Beklagten, der sich auf das Verfahren nicht eingelassen hat, das verfahrenseinleitende \
  Schriftstück oder ein gleichwertiges Schriftstück nicht so rechtzeitig und in einer Weise \
  zugestellt worden ist, dass er sich verteidigen konnte, es sei denn, der Beklagte hat gegen die \
  Entscheidung keinen Rechtsbehelfeingelegt, obwohl er die Möglichkeit dazu hatte;"

def art45_1_c : Zitat := zitat "02012R1215-20150226" "Art. 45 Abs. 1 Buchst. c"
  "die Entscheidung mit einer Entscheidung unvereinbar ist, die zwischen denselben Parteien im \
  ersuchten Mitgliedstaat ergangen ist;"

def art45_1_d : Zitat := zitat "02012R1215-20150226" "Art. 45 Abs. 1 Buchst. d"
  "die Entscheidung mit einer früheren Entscheidung unvereinbar ist, die in einem anderen \
  Mitgliedstaat oder in einem Drittstaat in einem Rechtsstreit wegen desselben Anspruchs zwischen \
  denselben Parteien ergangen ist, sofern die frühere Entscheidung die notwendigen Voraussetzungen \
  für ihre Anerkennung im ersuchten Mitgliedstaat erfüllt, oder"

def art45_1_e : Zitat := zitat "02012R1215-20150226" "Art. 45 Abs. 1 Buchst. e"
  "die Entscheidung unvereinbar ist i) mit Kapitel II Abschnitte 3, 4 oder 5, sofern der Beklagte \
  Versicherungsnehmer, Versicherter, Begünstigter des Versicherungsvertrags, Geschädigter, \
  Verbraucher oder Arbeitnehmer ist, oder ii) mit Kapitel II Abschnitt 6."

def art45_2 : Zitat := zitat "02012R1215-20150226" "Art. 45 Abs. 2"
  "Das mit dem Antrag befasste Gericht ist bei der Prüfung, ob eine der in Absatz 1 Buchstabe e \
  angeführten Zuständigkeiten gegeben ist, an die tatsächlichen Feststellungen gebunden, aufgrund \
  deren das Ursprungsgericht seine Zuständigkeit angenommen hat."

def art45_3 : Zitat := zitat "02012R1215-20150226" "Art. 45 Abs. 3"
  "Die Zuständigkeit des Ursprungsgerichts darf, unbeschadet des Absatzes 1 Buchstabe e, nicht \
  nachgeprüft werden. Die Vorschriften über die Zuständigkeit gehören nicht zur öffentlichen Ordnung \
  (ordre public) im Sinne des Absatzes 1 Buchstabe a."

def art52 : Zitat := zitat "02012R1215-20150226" "Art. 52"
  "Eine in einem Mitgliedstaat ergangene Entscheidung darf im ersuchten Mitgliedstaat keinesfalls \
  in der Sache selbst nachgeprüft werden."

def art66_1 : Zitat := zitat "02012R1215-20150226" "Art. 66 Abs. 1"
  "Diese Verordnung ist nur auf Verfahren, öffentliche Urkunden oder gerichtliche Vergleiche \
  anzuwenden, die am 10. Januar 2015 oder danach eingeleitet, förmlich errichtet oder eingetragen \
  bzw. gebilligt oder geschlossen worden sind."

def art66_2 : Zitat := zitat "02012R1215-20150226" "Art. 66 Abs. 2"
  "Ungeachtet des Artikels 80 gilt die Verordnung (EG) Nr. 44/2001 weiterhin für Entscheidungen, \
  die in vor dem 10. Januar 2015 eingeleiteten gerichtlichen Verfahren ergangen sind, für vor \
  diesem Zeitpunkt förmlich errichtete oder eingetragene öffentliche Urkunden sowie für vor diesem \
  Zeitpunkt gebilligte oder geschlossene gerichtliche Vergleiche, sofern sie in den \
  Anwendungsbereich der genannten Verordnung fallen."

def art81 : Zitat := zitat "02012R1215-20150226" "Art. 81"
  "Sie gilt ab dem 10. Januar 2015, mit Ausnahme der Artikel 75 und 76, die ab dem 10. Januar 2014 \
  gelten."

/-! ## Rechtshängigkeit, Konnexität und Anti-Torpedo-Regel (Art. 29 bis 31) -/

/-- Verfahrensrechtliche Rechtsfolge bei parallelen Verfahren in verschiedenen Mitgliedstaaten
    (Art. 29 bis 31). -/
inductive RechtshaengigkeitFolge where
  /-- Das geprüfte Gericht darf das Verfahren fortführen (kein Vorrang des anderen Gerichts). -/
  | fortfuehren
  /-- Das geprüfte Gericht **muss** das Verfahren von Amts wegen aussetzen
      (Art. 29 Abs. 1 oder Anti-Torpedo-Sperre Art. 31 Abs. 2). -/
  | zwingendAussetzen
  /-- Das geprüfte Gericht **muss** sich zugunsten des anderen Gerichts für unzuständig erklären
      (Art. 29 Abs. 3, Art. 31 Abs. 1 oder Art. 31 Abs. 3). -/
  | zwingendFuerUnzustaendigErklaeren
  /-- Das geprüfte Gericht **kann** nach pflichtgemäßem Ermessen aussetzen oder (bei Art. 30 Abs. 2)
      sich auf Antrag für unzuständig erklären. -/
  | ermessenAussetzenOderAbgeben
  /-- Das Ergebnis hängt an einer noch offenen tatrichterlichen Wertung (z. B. ungeklärte
      Anspruchsidentität oder ungeklärter Zusammenhang). -/
  | offen
deriving DecidableEq, Repr

/-- Prüfstatus der Zuständigkeit des vorrangigen (zuerst angerufenen bzw. nach Art. 25 vereinbarten)
    Gerichts. -/
inductive ZustaendigkeitsStatus where
  /-- Zuständigkeit des vorrangigen Gerichts steht noch nicht fest (Prüfung läuft). -/
  | nochUngeklaert
  /-- Vorrangiges Gericht hat seine Zuständigkeit (bzw. Zuständigkeit gemäß Art. 25) festgestellt. -/
  | festgestellt
  /-- Vorrangiges Gericht hat sich (bzw. gemäß der Vereinbarung) für unzuständig erklärt. -/
  | abgelehnt
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Rechtshängigkeit zwischen zwei mitgliedstaatlichen Gerichten
    (Art. 29 und Art. 31 Abs. 1 bis 4 — geprüft aus Sicht des `geprueftesGericht`). -/
structure RechtshaengigkeitFallArt29Und31 where
  /-- Mitgliedstaat des geprüften Gerichts. -/
  geprueftesGericht : Staat
  /-- Mitgliedstaat des anderen angerufenen Gerichts (muss ein anderer MS sein). -/
  anderesGericht : Staat
  /-- Identischer Streitgegenstand (derselbe Anspruch zwischen denselben Parteien)? -/
  gleicherAnspruchUndParteien : Bool
  /-- Wurde das `geprueftesGericht` **zuerst** angerufen (`true`) oder **später** (`false`)? -/
  geprueftesZuerstAngerufen : Bool
  /-- Art. 31 Abs. 1: Sind beide Gerichte nach der Verordnung ausschließlich zuständig
      (z. B. doppelte ausschließliche Zuständigkeit nach Art. 24 Nr. 1 UAbs. 2)? -/
  beideAusschliesslichZustaendig : Bool := false
  /-- Art. 31 Abs. 2: Besteht eine (nicht widersprüchliche) ausschließliche
      Gerichtsstandsvereinbarung nach Art. 25 zugunsten des `anderesGericht`? -/
  anderesIstAusschliesslichVereinbartArt25 : Bool := false
  /-- Art. 31 Abs. 2 („Wird ein Gericht eines Mitgliedstaats angerufen …“): Wurde das nach Art. 25
      vereinbarte `anderesGericht` tatsächlich bereits angerufen? -/
  anderesGerichtBereitsAngerufen : Bool := true
  /-- ErwG 22 Abs. 2: Bestehen widersprüchliche ausschließliche Gerichtsstandsvereinbarungen
      zugunsten beider Gerichte? (Dann Rückfall auf die allgemeine Regel des Art. 29!) -/
  widerspruechlicheAusschliesslicheVereinbarungen : Bool := false
  /-- Art. 31 Abs. 2 („unbeschadet des Artikels 26“): Hat sich der Beklagte vor dem
      `geprueftesGericht` bereits rügelos eingelassen (wirksam nach Art. 26)? -/
  ruegeloseEinlassungImGeprueftenArt26 : Bool := false
  /-- Art. 31 Abs. 4: Streitigkeit nach Kap. II Abschnitte 3, 4 oder 5, in der der Kläger eine
      geschützte schwächere Partei (Versicherungsnehmer, Versicherter, Begünstigter, Geschädigter,
      Verbraucher oder Arbeitnehmer) ist UND die Prorogation nach dem Schutzabschnitt ungültig ist? -/
  art31Abs4SchutzAusnahme : Bool := false
  /-- Prüfstatus des jeweils vorrangigen Gerichts (bei Art. 29 das zuerst angerufene andere
      Gericht; bei Art. 31 Abs. 2–3 das nach Art. 25 vereinbarte andere Gericht). -/
  statusVorrangigesGericht : ZustaendigkeitsStatus := .nochUngeklaert
deriving DecidableEq, Repr

/-- Art. 29 und Art. 31 Abs. 1 bis 4: Bestimmt die zwingende verfahrensrechtliche Folge für das
    `geprueftesGericht`.
    * **Anti-Torpedo-Vorrang (Art. 31 Abs. 2 und 3):** Ist das `anderesGericht` nach Art. 25
      ausschließlich vereinbart **und** bereits angerufen (ohne widersprüchliche Vereinbarungen,
      ohne rügelose Einlassung nach Art. 26 im geprüften Gericht und ohne Schutz-Gegenausnahme
      des Art. 31 Abs. 4), so muss selbst das **zuerst** angerufene `geprueftesGericht` zwingend
      aussetzen (`.zwingendAussetzen`) bzw. sich nach Zuständigkeitsfeststellung des vereinbarten
      Gerichts für unzuständig erklären (`.zwingendFuerUnzustaendigErklaeren`).
    * **Schutz-Gegenausnahme (Art. 31 Abs. 4):** Bei ungültiger Prorogation zulasten einer
      geschützten Klägerpartei entfällt die Anti-Torpedo-Sperre → Rückfall auf Art. 29!
    * **Allgemeine Priorität (Art. 29 & Art. 31 Abs. 1):** Das später angerufene Gericht setzt
      zwingend aus (bzw. erklärt sich bei feststehender Zuständigkeit oder doppelter
      Ausschließlichkeit nach Art. 31 Abs. 1 für unzuständig), das zuerst angerufene führt fort. -/
def pruefeRechtshaengigkeitArt29Und31 (f : RechtshaengigkeitFallArt29Und31)
    (dk : LesartDaenemark := .parallelabkommenGeltend) : RechtshaengigkeitFolge :=
  if !istMitgliedstaatBruesselIa dk f.geprueftesGericht ||
     !istMitgliedstaatBruesselIa dk f.anderesGericht ||
     f.geprueftesGericht == f.anderesGericht ||
     !f.gleicherAnspruchUndParteien ||
     !f.anderesGerichtBereitsAngerufen then
    .fortfuehren
  else
    let antiTorpedoGreift : Bool :=
      f.anderesIstAusschliesslichVereinbartArt25 &&
      !f.widerspruechlicheAusschliesslicheVereinbarungen &&
      !f.ruegeloseEinlassungImGeprueftenArt26 &&
      !f.art31Abs4SchutzAusnahme
    if antiTorpedoGreift then
      match f.statusVorrangigesGericht with
      | .nochUngeklaert => .zwingendAussetzen
      | .festgestellt => .zwingendFuerUnzustaendigErklaeren
      | .abgelehnt => .fortfuehren
    else if f.geprueftesZuerstAngerufen then
      .fortfuehren
    else if f.beideAusschliesslichZustaendig then
      .zwingendFuerUnzustaendigErklaeren
    else
      match f.statusVorrangigesGericht with
      | .nochUngeklaert => .zwingendAussetzen
      | .festgestellt => .zwingendFuerUnzustaendigErklaeren
      | .abgelehnt => .fortfuehren

/-- Sachverhalt zur Prüfung im Zusammenhang stehender Verfahren (Konnexität) nach Art. 30. -/
structure KonnexitaetFallArt30 where
  geprueftesGericht : Staat
  erstesGericht : Staat
  geprueftesSpaeterAngerufen : Bool
  /-- Art. 30 Abs. 3: Besteht eine so enge Beziehung, dass eine gemeinsame Verhandlung und
      Entscheidung geboten erscheint? (`none` → ehrlich `.offen`). -/
  zusammenhangNachAbs3 : Option Bool
  /-- Voraussetzungen für die zusätzliche Ermessens-Unzuständigkeitserklärung nach Art. 30 Abs. 2. -/
  parteiantragAufAbgabe : Bool := false
  erstesInErsterInstanz : Bool := false
  erstesZustaendigFuerBeide : Bool := false
  verbindungNachRechtDesErstenZulaessig : Bool := false
deriving DecidableEq, Repr

/-- Art. 30 Abs. 1 bis 3: Prüft, ob das später angerufene Gericht nach Ermessen aussetzen (Abs. 1)
    bzw. auf Antrag abgeben (Abs. 2) kann. -/
def pruefeKonnexitaetArt30 (f : KonnexitaetFallArt30)
    (dk : LesartDaenemark := .parallelabkommenGeltend) : RechtshaengigkeitFolge :=
  if !istMitgliedstaatBruesselIa dk f.geprueftesGericht ||
     !istMitgliedstaatBruesselIa dk f.erstesGericht ||
     f.geprueftesGericht == f.erstesGericht ||
     !f.geprueftesSpaeterAngerufen then
    .fortfuehren
  else
    match f.zusammenhangNachAbs3 with
    | some true => .ermessenAussetzenOderAbgeben
    | some false => .fortfuehren
    | none => .offen

/-- Art. 30 Abs. 2: Sind sämtliche Voraussetzungen für eine Ermessens-Unzuständigkeitserklärung
    zugunsten des zuerst angerufenen Gerichts erfüllt? -/
def abgabeMoeglichArt30Abs2 (f : KonnexitaetFallArt30)
    (dk : LesartDaenemark := .parallelabkommenGeltend) : Ergebnis :=
  if pruefeKonnexitaetArt30 f dk == .offen then .offen
  else if pruefeKonnexitaetArt30 f dk == .ermessenAussetzenOderAbgeben &&
          f.parteiantragAufAbgabe &&
          f.erstesInErsterInstanz &&
          f.erstesZustaendigFuerBeide &&
          f.verbindungNachRechtDesErstenZulaessig then
    .ja
  else
    .nein

/-! ## Drittstaaten-Rechtshängigkeit und Ermessen (Art. 33 und Art. 34) -/

/-- Zuständigkeitsgrundlage des mitgliedstaatlichen Gerichts für die Eingangsschranke der
    Art. 33 Abs. 1 und Art. 34 Abs. 1. -/
inductive ZustaendigkeitsgrundArt33Bis34 where
  | art4Wohnsitz
  | art7BesondererGerichtsstand
  | art8StreitgenossenschaftOderWiderklage
  | art9Seeschifffahrt
  /-- Zuständigkeit aus Schutzabschnitten 3–5, Art. 24, Art. 25 oder Art. 26: von Art. 33 und
      Art. 34 **ausdrücklich nicht erfasst**! -/
  | andererGrundSchutzOderArt24Bis26
deriving DecidableEq, Repr

/-- Art. 33 Abs. 1 und Art. 34 Abs. 1: Fällt die Zuständigkeitsgrundlage in den abschließenden
    Katalog „Artikel 4 oder … Artikel 7, 8 oder 9“? -/
def erfasstVonArt33Bis34 : ZustaendigkeitsgrundArt33Bis34 → Bool
  | .art4Wohnsitz
  | .art7BesondererGerichtsstand
  | .art8StreitgenossenschaftOderWiderklage
  | .art9Seeschifffahrt => true
  | .andererGrundSchutzOderArt24Bis26 => false

/-- Rechtsfolge nach Art. 33 oder Art. 34 bei parallelem Drittstaatsverfahren. -/
inductive DrittstaatsFolge where
  /-- Art. 33/34 greift nicht (oder Voraussetzungen nicht erfüllt): keine Aussetzung/Einstellung. -/
  | nichtAnwendbarOderFortfuehren
  /-- Art. 33 Abs. 1 / Art. 34 Abs. 1: Gericht **kann** nach Ermessen aussetzen. -/
  | ermessenAussetzung
  /-- Art. 33 Abs. 3 (identischer Anspruch): Gericht **stellt** das Verfahren zwingend ein! -/
  | einstellungZwingend
  /-- Art. 34 Abs. 3 (bloßer Zusammenhang): Gericht **kann** das Verfahren nach Ermessen einstellen. -/
  | einstellungErmessen
  /-- Prognose oder Wertung (Anerkennbarkeit, geordnete Rechtspflege, Zusammenhang) ungeklärt. -/
  | offen
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Drittstaaten-Rechtshängigkeit nach Art. 33 (Identität) oder
    Art. 34 (Zusammenhang). -/
structure DrittstaatsVerfahrenFall where
  forumMS : Staat
  drittstaat : Staat
  zustaendigkeitsgrund : ZustaendigkeitsgrundArt33Bis34
  /-- Ist das Drittstaatsverfahren bereits bei Anrufung des MS-Gerichts anhängig? -/
  drittstaatBereitsAnhaengig : Bool
  /-- `true` → Art. 33 (derselbe Anspruch, dieselben Parteien); `false` → Art. 34 (Zusammenhang). -/
  identischerAnspruchArt33 : Bool
  /-- Nur relevant bei Art. 34 (`identischerAnspruchArt33 = false`): Zusammenhang nach Abs. 1 Buchst. a. -/
  zusammenhangArt34 : Option Bool := some true
  /-- Ist das Drittstaatsverfahren bereits abgeschlossen und eine anerkennungsfähige Entscheidung
      ergangen (Art. 33 Abs. 3 bzw. Art. 34 Abs. 3)? -/
  drittstaatsEntscheidungAnerkennungsfaehigErgangen : Bool := false
  /-- Art. 33 Abs. 1 Buchst. a / Art. 34 Abs. 1 Buchst. b: Ist eine anerkennungs- und ggf.
      vollstreckbare Drittstaatsentscheidung zu erwarten? (`none` → ehrlich `.offen`). -/
  anerkennungErwartbar : Option Bool := some true
  /-- Art. 33 Abs. 1 Buchst. b / Art. 34 Abs. 1 Buchst. c: Ist die Aussetzung im Interesse einer
      geordneten Rechtspflege erforderlich? (`none` → ehrlich `.offen`). -/
  geordneteRechtspflegeErforderlich : Option Bool := some true
deriving DecidableEq, Repr

/-- Art. 33 und Art. 34: Prüft Aussetzungsermessen sowie zwingende Einstellung (Art. 33 Abs. 3)
    vs. Ermessenseinstellung (Art. 34 Abs. 3) bei parallelem Drittstaatsverfahren. -/
def pruefeDrittstaatsRechtshaengigkeit (f : DrittstaatsVerfahrenFall)
    (dk : LesartDaenemark := .parallelabkommenGeltend) : DrittstaatsFolge :=
  if !istMitgliedstaatBruesselIa dk f.forumMS ||
     istMitgliedstaatBruesselIa dk f.drittstaat ||
     !erfasstVonArt33Bis34 f.zustaendigkeitsgrund ||
     !f.drittstaatBereitsAnhaengig then
    .nichtAnwendbarOderFortfuehren
  else if f.drittstaatsEntscheidungAnerkennungsfaehigErgangen then
    if f.identischerAnspruchArt33 then
      .einstellungZwingend
    else
      .einstellungErmessen
  else
    let pruefeAussetzung : DrittstaatsFolge :=
      match f.anerkennungErwartbar, f.geordneteRechtspflegeErforderlich with
      | some true, some true => .ermessenAussetzung
      | some false, _ | _, some false => .nichtAnwendbarOderFortfuehren
      | _, _ => .offen
    if f.identischerAnspruchArt33 then
      pruefeAussetzung
    else
      match f.zusammenhangArt34 with
      | some true => pruefeAussetzung
      | some false => .nichtAnwendbarOderFortfuehren
      | none => .offen

/-! ## Anerkennung ohne besonderes Verfahren und Versagungsgründe (Art. 36, 39, 45, 52) -/

/-- Art eines gerügten Zuständigkeitsverstoßes des Ursprungsgerichts zur präzisen Abgrenzung von
    Art. 45 Abs. 1 Buchst. e gegenüber dem Nachprüfungsverbot des Art. 45 Abs. 3. -/
inductive ZustaendigkeitsVerstossUrsprung where
  /-- Kein Zuständigkeitsverstoß des Ursprungsgerichts geltend gemacht. -/
  | keiner
  /-- Verstoß gegen Art. 4, 7 oder 8 (allgemeine oder besondere Gerichtsstände): unterliegt dem
      Nachprüfungsverbot des Art. 45 Abs. 3! -/
  | verstossAllgemeinOderBesondersArt4Bis8
  /-- Verstoß gegen eine ausschließliche Gerichtsstandsvereinbarung nach Art. 25 oder gegen die
      Anti-Torpedo-Aussetzungspflicht nach Art. 29/31 Abs. 2–3: unterliegt **ebenfalls** dem
      Nachprüfungsverbot des Art. 45 Abs. 3! -/
  | verstossProrogationArt25OderRechtshaengigkeitArt29Bis31
  /-- Verstoß gegen Kap. II Abschnitte 3, 4 oder 5 (Versicherung, Verbraucher, Arbeit), wobei
      `beklagterGeschuetztePerson` festhält, ob der **Beklagte** die geschützte Person war
      (Art. 45 Abs. 1 Buchst. e Ziff. i!). -/
  | verstossSchutzAbschnitte3Bis5 (beklagterGeschuetztePerson : Bool)
  /-- Verstoß gegen Kap. II Abschnitt 6 (ausschließliche Zuständigkeiten nach Art. 24;
      Art. 45 Abs. 1 Buchst. e Ziff. ii). -/
  | verstossAusschliesslichArt24
  /-- Unterlassene gerichtliche Belehrung eines geschützten Beklagten bei rügeloser Einlassung
      nach Art. 26 Abs. 2 (Abschnitt 7 — umstrittene Einordnung unter Art. 45 Abs. 1 Buchst. e
      Ziff. i vs. Art. 45 Abs. 3). -/
  | unterlasseneBelehrungArt26Abs2GeschuetzterBeklagter
deriving DecidableEq, Repr

/-- Explizite Lesart zur Frage, ob eine unterlassene gerichtliche Belehrung nach Art. 26 Abs. 2
    gegenüber einem geschützten Beklagten zur Versagung nach Art. 45 Abs. 1 Buchst. e Ziff. i
    führt. -/
inductive LesartBelehrungsverstossArt45 where
  /-- Teleologische Schutzlesart: Ohne die zwingende Belehrung nach Art. 26 Abs. 2 entsteht keine
      wirksame Einlassungszuständigkeit, sodass das Urteil gegen Kap. II Abschnitte 3–5 verstößt
      und nach Art. 45 Abs. 1 Buchst. e Ziff. i zu versagen ist. -/
  | schutzlesartVersagung
  /-- Strenge Wortlautlesart nach dem systematischen Standort: Art. 26 steht in Abschnitt 7,
      nicht in den Abschnitten 3–5; Art. 45 Abs. 3 sperrt die Nachprüfung von Abschnitt 7. -/
  | strengerWortlautAbschnitt7
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Anerkennung nach Art. 36 Abs. 1 und der Versagungsgründe nach
    Art. 45 Abs. 1 Buchst. a bis e und Abs. 3. -/
structure AnerkennungFallArt36Und45 where
  ursprungsMS : Staat
  ersuchterMS : Staat
  /-- Wurde ein Antrag auf Versagung der Anerkennung durch einen Berechtigten gestellt
      (Art. 45 Abs. 1 Einleitung)? Ohne Antrag gilt die Anerkennung ipso iure (Art. 36 Abs. 1). -/
  versagungsantragGestellt : Bool := true
  /-- Art. 45 Abs. 1 Buchst. a: Offensichtlicher Widerspruch zum *ordre public* des ersuchten MS
      (aus materiellen oder verfahrensrechtlichen Gründen **außerhalb** der Zuständigkeit —
      Zuständigkeitsvorschriften gehören nach Art. 45 Abs. 3 Satz 2 niemals zum *ordre public*!). -/
  ordrePublicVerstossOhneZustaendigkeit : Option Bool := some false
  /-- Art. 45 Abs. 1 Buchst. b: Hat sich der Beklagte auf das Ursprungsverfahren nicht eingelassen? -/
  beklagterNichtEingelassen : Bool := false
  /-- Art. 45 Abs. 1 Buchst. b: Wurde das verfahrenseinleitende Schriftstück so rechtzeitig und in
      einer Weise zugestellt, dass er sich verteidigen konnte? (Nur relevant bei Nichteinlassung;
      `none` → `.offen`). -/
  verteidigungsmoeglichkeitZustellung : Option Bool := some true
  /-- Art. 45 Abs. 1 Buchst. b Halbsatz 2 (Gegenausnahme!): Hat der Beklagte keinen Rechtsbehelf
      gegen die Entscheidung eingelegt, obwohl er die Möglichkeit dazu hatte? -/
  rechtsbehelfMoeglichAberUnterlassen : Option Bool := some false
  /-- Art. 45 Abs. 1 Buchst. c: Unvereinbar mit Entscheidung zwischen denselben Parteien im
      ersuchten MS? -/
  unvereinbarMitInlandsentscheidung : Bool := false
  /-- Art. 45 Abs. 1 Buchst. d: Unvereinbar mit früherer anerkennungsfähiger Entscheidung eines
      anderen MS oder Drittstaats wegen desselben Anspruchs zwischen denselben Parteien? -/
  unvereinbarMitFruehererAnerkennungsfaehigerEntscheidung : Bool := false
  /-- Art. 45 Abs. 1 Buchst. e vs. Abs. 3: Geltend gemachter Zuständigkeitsverstoß des
      Ursprungsgerichts. -/
  zustaendigkeitsVerstoss : ZustaendigkeitsVerstossUrsprung := .keiner
  /-- Art. 52 (Verbot der *révision au fond*): Macht der Antragsgegner geltend, das Ursprungsurteil
      sei in der Sache materiell unrichtig? (Nach Art. 52 stets unbeachtlich!) -/
  sachlicheUnrichtigkeitGeruegt : Bool := false
deriving DecidableEq, Repr

/-- Art. 45 Abs. 1 Buchst. b: Greift der Versagungsgrund der fehlenden Verteidigungsmöglichkeit
    bei Nichteinlassung (inkl. Rechtsbehelfs-Gegenausnahme)? -/
def versagungArt45Abs1BuchstB (f : AnerkennungFallArt36Und45) : Ergebnis :=
  if !f.beklagterNichtEingelassen then
    .nein
  else
    match f.verteidigungsmoeglichkeitZustellung with
    | some true => .nein
    | none => .offen
    | some false =>
      match f.rechtsbehelfMoeglichAberUnterlassen with
      | some true => .nein   -- Gegenausnahme: Rechtsbehelf schuldhaft unterlassen!
      | some false => .ja    -- Versagung greift!
      | none => .offen

/-- Art. 45 Abs. 1 Buchst. e i. V. m. Abs. 3: Darf die Anerkennung wegen des geltend gemachten
    Zuständigkeitsverstoßes versagt werden? -/
def versagungWegenZustaendigkeitArt45 (l : LesartBelehrungsverstossArt45)
    : ZustaendigkeitsVerstossUrsprung → Ergebnis
  | .keiner => .nein
  | .verstossAllgemeinOderBesondersArt4Bis8 => .nein
  | .verstossProrogationArt25OderRechtshaengigkeitArt29Bis31 => .nein
  | .verstossSchutzAbschnitte3Bis5 beklGeschuetzt => if beklGeschuetzt then .ja else .nein
  | .verstossAusschliesslichArt24 => .ja
  | .unterlasseneBelehrungArt26Abs2GeschuetzterBeklagter =>
    match l with
    | .schutzlesartVersagung => .ja
    | .strengerWortlautAbschnitt7 => .nein

/-- Art. 36 Abs. 1 und Art. 45 Abs. 1 bis 3 sowie Art. 52: Wird die in `ursprungsMS` ergangene
    Entscheidung im `ersuchterMS` anerkannt?
    * `.ja`: Anerkennung (ohne besonderes Verfahren nach Art. 36 Abs. 1; ebenso bei Art. 39 für die
      Vollstreckung ohne Vollstreckbarerklärung).
    * `.nein`: Anerkennung auf Antrag wegen eines Versagungsgrundes nach Art. 45 Abs. 1 zu versagen
      (oder kein Brüssel-Ia-Mitgliedstaatsverhältnis).
    * `.offen`: Versagungsgrund hängt an einer ungeklärten Wertung (`ordrePublic` oder
      Zustellung/Rechtsbehelf nach Buchst. b). -/
def anerkennungErteiltArt36Und45
    (l : LesartBelehrungsverstossArt45 := .schutzlesartVersagung)
    (f : AnerkennungFallArt36Und45)
    (dk : LesartDaenemark := .parallelabkommenGeltend) : Ergebnis :=
  if !istMitgliedstaatBruesselIa dk f.ursprungsMS ||
     !istMitgliedstaatBruesselIa dk f.ersuchterMS ||
     f.ursprungsMS == f.ersuchterMS then
    .nein
  else if !f.versagungsantragGestellt then
    .ja
  else
    let grundA : Ergebnis :=
      match f.ordrePublicVerstossOhneZustaendigkeit with
      | some true => .ja
      | some false => .nein
      | none => .offen
    let grundB : Ergebnis := versagungArt45Abs1BuchstB f
    let grundCD : Bool :=
      f.unvereinbarMitInlandsentscheidung ||
      f.unvereinbarMitFruehererAnerkennungsfaehigerEntscheidung
    let grundE : Ergebnis := versagungWegenZustaendigkeitArt45 l f.zustaendigkeitsVerstoss
    -- Sobald mindestens ein Versagungsgrund sicher vorliegt → Anerkennung versagt (`.nein`)
    if grundA == .ja || grundB == .ja || grundCD || grundE == .ja then
      .nein
    -- Liegt kein sicherer Versagungsgrund vor, aber einer ist `.offen` → ehrlich `.offen`
    else if grundA == .offen || grundB == .offen || grundE == .offen then
      .offen
    else
      .ja

/-! ## Zeitliche Anwendbarkeit (Art. 66, Art. 81) und Dänemark-Sonderstellung (ErwG 8, 41) -/

/-- Allgemeiner Stichtag der Brüssel-Ia-Verordnung (Art. 66 Abs. 1 und Art. 81 Abs. 2):
    10. Januar 2015 (`20150110`). -/
def stichtagBruesselIa : DatumZahl := 20150110

/-- Vorgezogener Geltungsbeginn der Art. 75 und 76 (Mitteilungspflichten der Mitgliedstaaten)
    nach Art. 81 Abs. 2: 10. Januar 2014 (`20140110`). -/
def stichtagArt75Und76 : DatumZahl := 20140110

/-- Maßgebliches zeitliches Rechtsregime nach Art. 66 Abs. 1 und Abs. 2. -/
inductive ZeitlichesRegimeArt66 where
  /-- VO (EU) Nr. 1215/2012 (Brüssel Ia): Verfahren ab dem 10. 1. 2015 eingeleitet (bzw. Urkunde
      errichtet oder Vergleich gebilligt/geschlossen). -/
  | bruesselIaVO1215_2012
  /-- Fortgeltende VO (EG) Nr. 44/2001 (Brüssel I): Verfahren vor dem 10. 1. 2015 eingeleitet
      (Art. 66 Abs. 2 — selbst wenn das Urteil erst Jahre nach 2015 ergeht!). -/
  | altregimeVO44_2001
deriving DecidableEq, Repr

/-- Art. 66 Abs. 1 und Abs. 2: Bestimmt das zeitlich anwendbare Regime ausschließlich nach dem
    Einleitungsdatum des gerichtlichen Verfahrens (bzw. Errichtungs- oder Billigungsdatum bei
    Urkunden/Vergleichen). Weder das Datum des zugrunde liegenden Vertrags oder Delikts noch das
    Urteilsdatum sind maßgeblich! -/
def zeitlichesRegimeArt66 (verfahrenEingeleitetAm : DatumZahl)
    (_vertragOderDeliktDatum : DatumZahl)
    (_entscheidungsDatum : DatumZahl) : ZeitlichesRegimeArt66 :=
  if verfahrenEingeleitetAm ≥ stichtagBruesselIa then
    .bruesselIaVO1215_2012
  else
    .altregimeVO44_2001

/-- Art. 81 Abs. 2 Halbsatz 2: Gelten die Notifizierungspflichten der Art. 75 und 76 am
    `stichtag` (ab 10. Januar 2014)? -/
def art75Und76GeltendArt81 (stichtag : DatumZahl) : Bool :=
  decide (stichtag ≥ stichtagArt75Und76)

/-! ## Beweise, beidseitige Grenzen und Struktursätze -/

/-- Art. 29 bis 31 (Rechtshängigkeit und Anti-Torpedo-Regel):
    * **Torpedo-Abwehr (Art. 31 Abs. 2–3):** Wird zuerst ein nicht vereinbartes italienisches
      Gericht (Torpedo) und danach das nach Art. 25 ausschließlich vereinbarte deutsche Gericht
      angerufen, muss das **zuerst** angerufene italienische Gericht zwingend aussetzen und sich
      nach Zuständigkeitsfeststellung des deutschen Gerichts für unzuständig erklären!
    * **Grenzen der Anti-Torpedo-Sperre:**
      1. Solange das vereinbarte deutsche Gericht noch **nicht** angerufen ist, setzt IT nicht aus.
      2. Bei rügeloser Einlassung in IT (Art. 26) entfällt die Aussetzung („unbeschadet des
         Artikels 26“).
      3. Bei widersprüchlichen ausschließlichen Vereinbarungen (ErwG 22 Abs. 2) gilt wieder Art. 29.
      4. **Schutz-Gegenausnahme Art. 31 Abs. 4:** Klagt ein Verbraucher/Arbeitnehmer zuerst in IT
         und ist die Prorogation nach Art. 19/23 ungültig, darf IT fortführen (kein Vorrang für DE)!
    * **Art. 30 Konnexität:** Ermessen nur für das später angerufene Gericht; Abgabe nach Abs. 2
      erfordert kumulativ Parteiantrag, erste Instanz, Zuständigkeit und Verbindungszulässigkeit. -/
theorem art29_bis_31_anti_torpedo_und_gegenausnahmen :
    let de := Staat.mitgliedstaat .DE
    let it := Staat.mitgliedstaat .IT
    -- Torpedo-Fall: IT zuerst angerufen, aber DE ist ausschließlich nach Art. 25 vereinbart und angerufen
    let torpedoIT : RechtshaengigkeitFallArt29Und31 := {
      geprueftesGericht := it
      anderesGericht := de
      gleicherAnspruchUndParteien := true
      geprueftesZuerstAngerufen := true
      anderesIstAusschliesslichVereinbartArt25 := true
      anderesGerichtBereitsAngerufen := true
      statusVorrangigesGericht := .nochUngeklaert
    }
    -- IT muss trotz Erstanrufung zwingend aussetzen (Art. 31 Abs. 2)!
    pruefeRechtshaengigkeitArt29Und31 torpedoIT = .zwingendAussetzen ∧
    -- Sobald DE Zuständigkeit feststellt: IT erklärt sich zwingend für unzuständig (Art. 31 Abs. 3)
    pruefeRechtshaengigkeitArt29Und31 { torpedoIT with statusVorrangigesGericht := .festgestellt } =
      .zwingendFuerUnzustaendigErklaeren ∧
    -- Erklärt sich DE gemäß der Vereinbarung für unzuständig: IT darf fortführen
    pruefeRechtshaengigkeitArt29Und31 { torpedoIT with statusVorrangigesGericht := .abgelehnt } =
      .fortfuehren ∧
    -- Solange DE noch gar nicht angerufen wurde: IT setzt nach Art. 31 Abs. 2 nicht aus
    pruefeRechtshaengigkeitArt29Und31 { torpedoIT with anderesGerichtBereitsAngerufen := false } =
      .fortfuehren ∧
    -- Rügelose Einlassung in IT (Art. 26): IT führt fort („unbeschadet des Artikels 26“)
    pruefeRechtshaengigkeitArt29Und31 { torpedoIT with ruegeloseEinlassungImGeprueftenArt26 := true } =
      .fortfuehren ∧
    -- Widersprüchliche ausschließliche Vereinbarungen (ErwG 22 Abs. 2): Rückfall auf Art. 29 → IT (zuerst) führt fort
    pruefeRechtshaengigkeitArt29Und31
      { torpedoIT with widerspruechlicheAusschliesslicheVereinbarungen := true } = .fortfuehren ∧
    -- Schutz-Gegenausnahme Art. 31 Abs. 4 (Verbraucher/Arbeitnehmer klagt in IT, ungültige Prorogation DE):
    -- Anti-Torpedo gilt NICHT → IT (zuerst angerufen) führt fort!
    pruefeRechtshaengigkeitArt29Und31 { torpedoIT with art31Abs4SchutzAusnahme := true } =
      .fortfuehren ∧
    -- Ohne Prorogation (reiner Art. 29): das später angerufene DE setzt aus; IT (zuerst) führt fort
    pruefeRechtshaengigkeitArt29Und31
      { torpedoIT with anderesIstAusschliesslichVereinbartArt25 := false } = .fortfuehren ∧
    pruefeRechtshaengigkeitArt29Und31
      { torpedoIT with
        geprueftesGericht := de
        anderesGericht := it
        geprueftesZuerstAngerufen := false
        anderesIstAusschliesslichVereinbartArt25 := false } = .zwingendAussetzen ∧
    -- Art. 31 Abs. 1: doppelte ausschließliche Zuständigkeit → später angerufenes Gericht gibt ab
    pruefeRechtshaengigkeitArt29Und31
      { torpedoIT with
        geprueftesZuerstAngerufen := false
        anderesIstAusschliesslichVereinbartArt25 := false
        beideAusschliesslichZustaendig := true } = .zwingendFuerUnzustaendigErklaeren ∧
    -- Art. 30 Konnexität: Ermessen + Abgabevoraussetzungen nach Abs. 2
    pruefeKonnexitaetArt30
      { geprueftesGericht := de, erstesGericht := it, geprueftesSpaeterAngerufen := true,
        zusammenhangNachAbs3 := some true } = .ermessenAussetzenOderAbgeben ∧
    pruefeKonnexitaetArt30
      { geprueftesGericht := de, erstesGericht := it, geprueftesSpaeterAngerufen := true,
        zusammenhangNachAbs3 := none } = .offen ∧
    abgabeMoeglichArt30Abs2
      { geprueftesGericht := de, erstesGericht := it, geprueftesSpaeterAngerufen := true,
        zusammenhangNachAbs3 := some true, parteiantragAufAbgabe := true,
        erstesInErsterInstanz := true, erstesZustaendigFuerBeide := true,
        verbindungNachRechtDesErstenZulaessig := true } = .ja ∧
    abgabeMoeglichArt30Abs2
      { geprueftesGericht := de, erstesGericht := it, geprueftesSpaeterAngerufen := true,
        zusammenhangNachAbs3 := some true, parteiantragAufAbgabe := true,
        erstesInErsterInstanz := false, erstesZustaendigFuerBeide := true,
        verbindungNachRechtDesErstenZulaessig := true } = .nein := by
  decide

/-- Art. 33 und Art. 34 (Drittstaaten-Rechtshängigkeit):
    * Bei Zuständigkeit nach Art. 4, 7, 8 oder 9: Aussetzungsermessen bei erfüllten Prognosen,
      ehrlich `.offen` bei ungeklärter Anerkennungs- oder Rechtspflegeprognose.
    * **Scharfe Eingangsschranke:** Beruht die Zuständigkeit auf Abschnitten 3–5, Art. 24, 25
      oder 26, finden Art. 33 und Art. 34 keine Anwendung!
    * **Asymmetrie nach Abschluss im Drittstaat:** Art. 33 Abs. 3 gebietet zwingende Einstellung
      („stellt das Verfahren ein“), Art. 34 Abs. 3 räumt nur Ermessen ein („kann … einstellen“). -/
theorem art33_und_art34_drittstaaten_schranken_und_asymmetrie :
    let de := Staat.mitgliedstaat .DE
    let us := Staat.drittstaat "US"
    let basis33 : DrittstaatsVerfahrenFall := {
      forumMS := de
      drittstaat := us
      zustaendigkeitsgrund := .art4Wohnsitz
      drittstaatBereitsAnhaengig := true
      identischerAnspruchArt33 := true
    }
    -- Laufendes Drittstaatsverfahren bei Art. 4 → Aussetzungsermessen
    pruefeDrittstaatsRechtshaengigkeit basis33 = .ermessenAussetzung ∧
    -- Ungeklärte Anerkennungsprognose → ehrlich `.offen`
    pruefeDrittstaatsRechtshaengigkeit { basis33 with anerkennungErwartbar := none } = .offen ∧
    -- Nicht anwendbar, wenn Zuständigkeit auf Schutzabschnitt / Art. 24 / Art. 25 / Art. 26 beruht!
    pruefeDrittstaatsRechtshaengigkeit
      { basis33 with zustaendigkeitsgrund := .andererGrundSchutzOderArt24Bis26 } =
      .nichtAnwendbarOderFortfuehren ∧
    -- Nicht anwendbar, wenn Drittstaatsgericht erst später angerufen wurde
    pruefeDrittstaatsRechtshaengigkeit { basis33 with drittstaatBereitsAnhaengig := false } =
      .nichtAnwendbarOderFortfuehren ∧
    -- Nach Abschluss mit anerkennungsfähiger US-Entscheidung:
    -- Art. 33 Abs. 3 (Identität) zwingend, Art. 34 Abs. 3 (Zusammenhang) nur Ermessen!
    pruefeDrittstaatsRechtshaengigkeit
      { basis33 with drittstaatsEntscheidungAnerkennungsfaehigErgangen := true } =
      .einstellungZwingend ∧
    pruefeDrittstaatsRechtshaengigkeit
      { basis33 with
        identischerAnspruchArt33 := false
        drittstaatsEntscheidungAnerkennungsfaehigErgangen := true } =
      .einstellungErmessen := by
  decide

/-- Struktursatz zu Art. 33 Abs. 1 und Art. 34 Abs. 1: Beruht die mitgliedstaatliche Zuständigkeit
    nicht auf Art. 4, 7, 8 oder 9 (sondern etwa auf Abschnitten 3–5, Art. 24, Art. 25 oder Art. 26),
    greifen Art. 33 und Art. 34 niemals ein. -/
theorem art33_34_nicht_anwendbar_ausserhalb_art4_7_8_9 (f : DrittstaatsVerfahrenFall)
    (hGrund : f.zustaendigkeitsgrund = .andererGrundSchutzOderArt24Bis26)
    (dk : LesartDaenemark) :
    pruefeDrittstaatsRechtshaengigkeit f dk = .nichtAnwendbarOderFortfuehren := by
  simp [pruefeDrittstaatsRechtshaengigkeit, erfasstVonArt33Bis34, hGrund]

/-- Struktursatz zu Art. 45 Abs. 3 und Art. 52 (Verbot der Nachprüfung von Zuständigkeit und
    Sachentscheidung):
    Selbst wenn das Ursprungsgericht eine ausschließliche Gerichtsstandsvereinbarung nach Art. 25
    oder die Anti-Torpedo-Aussetzungspflicht nach Art. 29/31 Abs. 2 bis 3 missachtet **und** der
    Antragsgegner materielle Unrichtigkeit in der Sache rügt, darf die Anerkennung im ersuchten
    Mitgliedstaat deswegen nicht versagt werden (sofern kein anderweitiger Versagungsgrund nach
    Art. 45 Abs. 1 Buchst. a–d greift). -/
theorem art45_3_verstoss_gegen_art25_oder_art31_nie_versagungsgrund
    (uMS eMS : Mitgliedstaat) (hNe : uMS ≠ eMS)
    (sachlichUnrichtig : Bool) (l : LesartBelehrungsverstossArt45) :
    anerkennungErteiltArt36Und45 l {
      ursprungsMS := .mitgliedstaat uMS
      ersuchterMS := .mitgliedstaat eMS
      versagungsantragGestellt := true
      ordrePublicVerstossOhneZustaendigkeit := some false
      beklagterNichtEingelassen := false
      unvereinbarMitInlandsentscheidung := false
      unvereinbarMitFruehererAnerkennungsfaehigerEntscheidung := false
      zustaendigkeitsVerstoss := .verstossProrogationArt25OderRechtshaengigkeitArt29Bis31
      sachlicheUnrichtigkeitGeruegt := sachlichUnrichtig
    } = .ja := by
  have hBeq : (Staat.mitgliedstaat uMS == Staat.mitgliedstaat eMS) = false := by
    simp [hNe]
  simp [anerkennungErteiltArt36Und45, istMitgliedstaatBruesselIa, hBeq,
    versagungArt45Abs1BuchstB, versagungWegenZustaendigkeitArt45]

/-- Art. 36 und Art. 45 Abs. 1 Buchst. a bis e sowie Abs. 3:
    * Grundsatz der Anerkennung ohne besonderes Verfahren (Art. 36 Abs. 1).
    * Art. 45 Abs. 1 Buchst. b (Versäumnisurteil): Versagung bei mangelhafter Zustellung, aber
      Ausschluss der Versagung bei unterlassenem möglichem Rechtsbehelf (Gegenausnahme!).
    * Art. 45 Abs. 1 Buchst. e vs. Abs. 3: Versagung bei Verstoß gegen Art. 24 oder gegen
      Abschnitte 3–5 **nur** bei geschützter **Beklagtenrolle** (nicht bei geschützter Klägerrolle!),
      hingegen **keine** Versagung bei Verstoß gegen Art. 25 / Art. 31!
    * Lesartendivergenz bei unterlassener Belehrung nach Art. 26 Abs. 2. -/
theorem art36_und_art45_anerkennung_und_versagungsgruende :
    let de := Staat.mitgliedstaat .DE
    let fr := Staat.mitgliedstaat .FR
    let basis : AnerkennungFallArt36Und45 := {
      ursprungsMS := fr
      ersuchterMS := de
    }
    -- Grundsatz: Anerkennung ohne Versagungsgrund
    anerkennungErteiltArt36Und45 .schutzlesartVersagung basis = .ja ∧
    -- Buchst. a: Ordre public (offensichtlich → Versagung, ungeklärt → `.offen`)
    anerkennungErteiltArt36Und45 .schutzlesartVersagung
      { basis with ordrePublicVerstossOhneZustaendigkeit := some true } = .nein ∧
    anerkennungErteiltArt36Und45 .schutzlesartVersagung
      { basis with ordrePublicVerstossOhneZustaendigkeit := none } = .offen ∧
    -- Buchst. b: Nichteinlassung + mangelhafte Zustellung → Versagung, ABER Rechtsbehelf unterlassen → Anerkennung!
    anerkennungErteiltArt36Und45 .schutzlesartVersagung
      { basis with
        beklagterNichtEingelassen := true
        verteidigungsmoeglichkeitZustellung := some false
        rechtsbehelfMoeglichAberUnterlassen := some false } = .nein ∧
    anerkennungErteiltArt36Und45 .schutzlesartVersagung
      { basis with
        beklagterNichtEingelassen := true
        verteidigungsmoeglichkeitZustellung := some false
        rechtsbehelfMoeglichAberUnterlassen := some true } = .ja ∧
    anerkennungErteiltArt36Und45 .schutzlesartVersagung
      { basis with
        beklagterNichtEingelassen := true
        verteidigungsmoeglichkeitZustellung := some false
        rechtsbehelfMoeglichAberUnterlassen := none } = .offen ∧
    -- Buchst. c und d: unvereinbare Inlands- oder frühere Auslandsentscheidung → Versagung
    anerkennungErteiltArt36Und45 .schutzlesartVersagung
      { basis with unvereinbarMitInlandsentscheidung := true } = .nein ∧
    anerkennungErteiltArt36Und45 .schutzlesartVersagung
      { basis with unvereinbarMitFruehererAnerkennungsfaehigerEntscheidung := true } = .nein ∧
    -- Buchst. e Ziff. i: Verstoß gegen Abschnitte 3–5 nur bei geschütztem Beklagten versagt!
    anerkennungErteiltArt36Und45 .schutzlesartVersagung
      { basis with zustaendigkeitsVerstoss := .verstossSchutzAbschnitte3Bis5 true } = .nein ∧
    anerkennungErteiltArt36Und45 .schutzlesartVersagung
      { basis with zustaendigkeitsVerstoss := .verstossSchutzAbschnitte3Bis5 false } = .ja ∧
    -- Buchst. e Ziff. ii: Verstoß gegen Art. 24 → Versagung
    anerkennungErteiltArt36Und45 .schutzlesartVersagung
      { basis with zustaendigkeitsVerstoss := .verstossAusschliesslichArt24 } = .nein ∧
    -- Abs. 3: Verstoß gegen Art. 25 oder Art. 31 → KEINE Versagung!
    anerkennungErteiltArt36Und45 .schutzlesartVersagung
      { basis with zustaendigkeitsVerstoss := .verstossProrogationArt25OderRechtshaengigkeitArt29Bis31 } = .ja ∧
    -- Lesartendivergenz bei unterlassener Belehrung nach Art. 26 Abs. 2
    anerkennungErteiltArt36Und45 .schutzlesartVersagung
      { basis with zustaendigkeitsVerstoss := .unterlasseneBelehrungArt26Abs2GeschuetzterBeklagter } = .nein ∧
    anerkennungErteiltArt36Und45 .strengerWortlautAbschnitt7
      { basis with zustaendigkeitsVerstoss := .unterlasseneBelehrungArt26Abs2GeschuetzterBeklagter } = .ja := by
  decide

/-- Art. 66 und Art. 81: Beidseitige Stichtagsgrenzen (`20150109` vs. `20150110` für Brüssel Ia
    sowie `20140109` vs. `20140110` für Art. 75–76) und Unabhängigkeit vom Vertrags-, Delikts-
    oder Urteilsdatum. -/
theorem art66_und_art81_stichtagsgrenzen :
    -- Verfahrenseinleitung am 9. 1. 2015 → noch Altregime VO (EG) Nr. 44/2001 (selbst bei Urteil 2025!)
    zeitlichesRegimeArt66 20150109 20140601 20250301 = .altregimeVO44_2001 ∧
    -- Verfahrenseinleitung am 10. 1. 2015 → Brüssel Ia (selbst für Altvertrag aus 2005!)
    zeitlichesRegimeArt66 20150110 20050315 20160601 = .bruesselIaVO1215_2012 ∧
    -- Art. 81 Abs. 2: Art. 75–76 ab 10. 1. 2014
    art75Und76GeltendArt81 20140109 = false ∧
    art75Und76GeltendArt81 20140110 = true := by
  decide

/-- Struktursatz zu Art. 66 Abs. 1 und Abs. 2: Weder das Datum des zugrunde liegenden Vertrags
    oder schadensbegründenden Ereignisses (anders als Rom I Art. 28 / Rom II Art. 31–32!) noch das
    Datum der späteren Entscheidung verändern das maßgebliche Regime nach Art. 66. -/
theorem art66_vertrag_und_urteilsdatum_irrelevant (einleitung v1 v2 u1 u2 : DatumZahl) :
    zeitlichesRegimeArt66 einleitung v1 u1 = zeitlichesRegimeArt66 einleitung v2 u2 := by
  rfl

/-- Sonderstellung Dänemarks (ErwG 8, ErwG 41 und Parallelabkommen 2005 i. V. m. dänischer
    Notifikation vom 20. 12. 2012, ABl. L 79/4):
    * Unter der geltenden Parallelabkommens-Lesart (`.parallelabkommenGeltend`) gelten die
      Zuständigkeits-, Rechtshängigkeits- und Anerkennungsregeln der Brüssel-Ia-VO im Verhältnis
      zu Dänemark (im Unterschied zu Rom II und den Hauptteilen von Rom I!).
    * Unter isolierter Betrachtung allein von Protokoll Nr. 22 / ErwG 41
      (`.nurVerordnungOhneAbkommen`) ist Dänemark kein durch die Verordnung gebundener
      Mitgliedstaat, sodass eine dänische Entscheidung nach der Verordnung allein nicht anerkannt
      würde. -/
theorem daenemark_sonderstellung_parallelabkommen_vs_protokoll22 :
    let de := Staat.mitgliedstaat .DE
    let dk := Staat.mitgliedstaat .DK
    let entscheidungDK : AnerkennungFallArt36Und45 := {
      ursprungsMS := dk
      ersuchterMS := de
    }
    istMitgliedstaatBruesselIa .parallelabkommenGeltend dk = true ∧
    istMitgliedstaatBruesselIa .nurVerordnungOhneAbkommen dk = false ∧
    -- Anerkennung eines dänischen Urteils in DE: mit Parallelabkommen `.ja`, ohne Abkommen `.nein`
    anerkennungErteiltArt36Und45 .schutzlesartVersagung entscheidungDK .parallelabkommenGeltend = .ja ∧
    anerkennungErteiltArt36Und45 .schutzlesartVersagung entscheidungDK .nurVerordnungOhneAbkommen = .nein ∧
    -- Allgemeiner Wohnsitzgerichtsstand in DK: mit Parallelabkommen `.ja`, ohne Abkommen `.nein`
    allgemeinerGerichtsstandArt4 dk dk dk .parallelabkommenGeltend = .ja ∧
    allgemeinerGerichtsstandArt4 dk dk dk .nurVerordnungOhneAbkommen = .nein := by
  decide

end EuLawLean.BruesselIa
