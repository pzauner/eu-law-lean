import EuLawLean.Zwangsarbeit.GeltungVerbotUndRisikodatenbank

/-!
# EU-Zwangsarbeitsverordnung: Untersuchungen, Entscheidungen, Aus-dem-Verkehr-Ziehen, Zollkontrollen und Sanktionen (Art. 15–35, 37 VO (EU) 2024/3015)

Rechtsakt: Verordnung (EU) 2024/3015 (ABl. L, 2024/3015, 12. 12. 2024), CELEX `32024R3015`.

Modellierte Bestimmungen:
* **Art. 15–16 (Zuständigkeitsaufteilung & Amtshilfe):**
  - Zuweisung der federführend zuständigen Behörde nach dem mutmaßlichen Tatort der Zwangsarbeit
    (außerhalb der Union → Kommission; in einem Mitgliedstaat → zuständige Behörde dieses
    Mitgliedstaats); ehrliche Abbildung der ungeregelten Konstellationen bei mutmaßlicher
    Zwangsarbeit in mehreren Mitgliedstaaten zugleich oder gemischt innerhalb der Union und in einem
    Drittland (keine gesetzliche Vorrang- oder Tie-Breaker-Regel in Art. 15).
  - Gegenseitige Amtshilfe (Art. 16 Abs. 5: **20 Arbeitstage**; Ablehnung nach Abs. 7 nur bei
    nachgewiesener erheblicher Beeinträchtigung eigener Tätigkeit).
* **Art. 17–19 (Voruntersuchung, Untersuchung & Vor-Ort-Überprüfungen):**
  - Voruntersuchung (Art. 17): Vorab-Auskunftsersuchen (Ausnahme: Gefährdung der Bewertung),
    Antwortfrist **30 Arbeitstage** (Abs. 2), Abschlussfrist **30 Arbeitstage** (Abs. 3),
    Absehen von Untersuchung bei fehlendem oder beseitigtem begründetem Verdacht (z. B. wirksame
    Sorgfaltspflichten nach Abs. 5) sowie Fakten-Ersatzweg nach Abs. 4 bei unterbliebenem Ersuchen
    oder Behinderung nach Art. 20 Abs. 2 Buchst. a–e.
  - Untersuchung (Art. 18): Mitteilung der Einleitung binnen **3 Arbeitstagen** (Abs. 1),
    Auskunftsfristkorridor **30 bis 60 Arbeitstage** (Abs. 4, Verlängerung unter KMU-Berücksichtigung).
  - Vor-Ort-Überprüfungen (Art. 19): In der Union nach nationalem Recht im Einklang mit Unionsrecht
    (Abs. 2); außerhalb der Union durch die Kommission nur kumulativ bei außergewöhnlicher
    Erforderlichkeit, **Zustimmung des Wirtschaftsakteurs** und **amtlicher Unterrichtung ohne
    Einwände der Drittlandsregierung** (Abs. 3).
* **Art. 20–25, 37 (Entscheidung, Überprüfung, Aus-dem-Verkehr-Ziehen & Sanktionen):**
  - Neun-Monats-Sollfrist (`bemüht sich`, Art. 20 Abs. 1), Feststellung auf anderer Faktengrundlage
    bei fehlender Kooperation oder staatlich auferlegter Zwangsarbeit (Art. 20 Abs. 2 Buchst. a–e),
    Verbot, Rücknahme oder Online-Entfernung (unter Wahrung der Endnutzer-Grenze des Art. 1 Abs. 2)
    und Aus-dem-Verkehr-Ziehen bzw. Austauschbarkeit einzelner Bestandteile (Art. 20 Abs. 4).
  - Strategische oder kritische Lieferketten (Art. 20 Abs. 5 i. V. m. ErwG 48): Zurückhaltung auf
    Kosten des Wirtschaftsakteurs statt Aus-dem-Verkehr-Ziehen; Freigabe nach Art. 21 nur bei
    Beseitigung der Zwangsarbeit **ohne das Produkt zu verändern** (Lieferantenwechsel genügt nach
    ErwG 48 nicht).
  - Überprüfungsantrag (Art. 21: **30 Arbeitstage**; Widerruf nur *ex nunc*; sofort geltende
    Kommissions-DVO in äußerster Dringlichkeit max. **12 Monate**).
  - Mindestbefolgungsfristen (Art. 22 Abs. 1 Buchst. b: **≥ 30 Arbeitstage** regulär,
    **≥ 10 Arbeitstage** bei verderblichen Produkten, Tieren und Pflanzen).
  - Art des Aus-dem-Verkehr-Ziehens (Art. 25): Recycling vor Unbrauchbarmachung bei nicht
    verderblichen Produkten; Spende vor Unbrauchbarmachung bei verderblichen Produkten (keine
    Spendenoption für nicht verderbliche Produkte im Wortlaut des Art. 25; keine gesonderte Regelung
    für lebende Tiere und Pflanzen in Art. 25 trotz ErwG 54).
  - Sanktionen (Art. 23 Abs. 2, Art. 37): Sanktionspflicht **erst bei Nichteinhaltung einer
    Entscheidung nach Art. 20**, nicht unmittelbar für den bloßen Ausgangsverstoß gegen Art. 3;
    keine unionsweit harmonisierte Mindest- oder Umsatzobergrenze.
* **Art. 26–31, 33–34 (Zollkontrollen & Überlassungsfiktion):**
  - Aussetzung nach Art. 28 setzt zwingend eine bereits nach Art. 26 Abs. 3 mitgeteilte
    **Art.-20-Entscheidung** voraus (keine eigenständige Aussetzung allein wegen Datenbank Art. 8
    oder laufender Untersuchung Art. 18).
  - **Überlassungsfiktion des Art. 29 Abs. 1 Buchst. a:** Bleibt ein Ersuchen der zuständigen
    Behörde um Aufrechterhaltung der Aussetzung binnen **4 Arbeitstagen** (bzw. **2 Arbeitstagen**
    bei verderblichen Produkten, Tieren und Pflanzen) aus, müssen die Zollbehörden das Produkt
    überlassen oder ausführen (ohne Konformitätsnachweis nach Art. 29 Abs. 2).
  - Ablehnung nach Art. 30: Hinweisvermerk auf Rechnung und im Zollsystem; unterschiedliche
    Entsorgungsbindung zwischen Art. 30 Abs. 3 (nationales Recht im Einklang mit Unionsrecht) und
    Art. 30 Abs. 4 (Beschlagnahme auf Behördenersuchen → zwingend Art. 25).
  - Delegierte Zoll-Datenpflichten (Art. 27, 33, 34): Zweimonatige Einwandsfrist (verlängerbar um
    2 Monate) und Dringlichkeitsverfahren nach Art. 34; DE-vs.-EN/FR-Verweisdivergenz in Art. 27
    Abs. 3 („gemäß Absatz 1“ vs. „pursuant to paragraph 2“ / „en vertu du paragraphe 2“).

Nicht modelliert:
* Nationale verwaltungs- und gerichtsverfahrensrechtliche Ausschöpfungserfordernisse (Art. 21
  Abs. 5–7) sowie nationale Sanktionshöhen und -berechnungsmethoden nach Art. 37.
* Einzelheiten des Unionszollkodex (VO (EU) Nr. 952/2013) und der künftigen delegierten
  Produktlisten nach Art. 27 Abs. 1.
* Wertungen wie „hinreichende Begründung“, „erhebliche Beeinträchtigung“, „strategische oder
  kritische Bedeutung“ oder „wesentliche neue Informationen“: ehrlich als `Option Bool` modelliert.
-/

namespace EuLawLean.Zwangsarbeit

open EuLawLean

/-! ## Gesetzliche Fristkonstanten (Arbeitstage nach VO (EWG, Euratom) Nr. 1182/71 & Monate) -/

/-- Art. 16 Abs. 5: Antwortfrist auf ein Amtshilfe-Auskunftsersuchen über das ICSMS (`20` Arbeitstage). -/
def fristAmtshilfeArbeitstage : Nat := 20

/-- Art. 17 Abs. 2: Antwortfrist der Wirtschaftsakteure in der Voruntersuchung (`30` Arbeitstage). -/
def fristVoruntersuchungAntwortArbeitstage : Nat := 30

/-- Art. 17 Abs. 3: Abschlussfrist der federführend zuständigen Behörde für die Voruntersuchung
    nach Eingang der Informationen (`30` Arbeitstage). -/
def fristVoruntersuchungAbschlussArbeitstage : Nat := 30

/-- Art. 18 Abs. 1: Mitteilungsfrist an betroffene Wirtschaftsakteure nach Entscheidung über die
    Einleitung einer Untersuchung (`3` Arbeitstage). -/
def fristEinleitungMitteilungArbeitstage : Nat := 3

/-- Art. 18 Abs. 4: Untergrenze des Auskunftsfristkorridors in der Untersuchung (`30` Arbeitstage). -/
def fristUntersuchungAntwortMinArbeitstage : Nat := 30

/-- Art. 18 Abs. 4: Obergrenze des Auskunftsfristkorridors in der Untersuchung (`60` Arbeitstage). -/
def fristUntersuchungAntwortMaxArbeitstage : Nat := 60

/-- Art. 20 Abs. 1 Satz 2: Nicht zwingende Sollfrist (`bemüht sich`) für Entscheidung oder
    Einstellung der Untersuchung (`9` Monate). -/
def zielFristEntscheidungMonate : Nat := 9

/-- Art. 21 Abs. 2: Entscheidungsfrist über einen Überprüfungsantrag (`30` Arbeitstage). -/
def fristUeberpruefungAntragArbeitstage : Nat := 30

/-- Art. 21 Abs. 4 Satz 4: Höchstgeltungsdauer eines sofort geltenden Kommissions-Durchführungsakts
    zum Widerruf aus Gründen äußerster Dringlichkeit (`12` Monate). -/
def fristDringlichkeitsWiderrufMaxMonate : Nat := 12

/-- Art. 22 Abs. 1 Buchst. b: Mindestbefolgungsfrist für reguläre Produkte (`30` Arbeitstage). -/
def fristBefolgungMinRegelArbeitstage : Nat := 30

/-- Art. 22 Abs. 1 Buchst. b: Mindestbefolgungsfrist für verderbliche Produkte, Tiere und Pflanzen
    (`10` Arbeitstage). -/
def fristBefolgungMinVerderblichArbeitstage : Nat := 10

/-- Art. 29 Abs. 1 Buchst. a: Zoll-Aussetzungsfrist bis zur automatischen Überlassung für reguläre
    Produkte (`4` Arbeitstage). -/
def fristZollAussetzungRegelArbeitstage : Nat := 4

/-- Art. 29 Abs. 1 Buchst. a: Zoll-Aussetzungsfrist bis zur automatischen Überlassung für
    verderbliche Produkte, Tiere und Pflanzen (`2` Arbeitstage). -/
def fristZollAussetzungVerderblichArbeitstage : Nat := 2

/-- Art. 33 Abs. 6: Grundfrist für Einwände von Parlament oder Rat gegen delegierte Rechtsakte nach
    Art. 27 Abs. 1 (`2` Monate; auf Initiative verlängerbar um weitere `2` Monate). -/
def fristDelegiertEinwandBasisMonate : Nat := 2
def fristDelegiertEinwandVerlaengerungMonate : Nat := 2

/-! ## Wörtliche Zitate (`32024R3015`) -/

def art15_aufteilung : Zitat := zitat "32024R3015" "Art. 15"
  "(1) Findet die mutmaßliche Zwangsarbeit außerhalb des Hoheitsgebiets der Union statt, so fungiert \
  die Kommission als die federführend zuständige Behörde. \
  (2) Findet die mutmaßliche Zwangsarbeit im Hoheitsgebiet eines Mitgliedstaats statt, so fungiert \
  eine zuständige Behörde dieses Mitgliedstaats als die federführend zuständige Behörde."

def art16_abs5_7 : Zitat := zitat "32024R3015" "Art. 16 Abs. 5 und 7"
  "(5) Eine zuständige Behörde, die über das in Artikel 7 Absatz 1 genannte Informations- und \
  Kommunikationssystem ein Auskunftsersuchen einer anderen zuständigen Behörde erhalten hat, \
  antwortet innerhalb von 20 Arbeitstagen nach Eingang des Ersuchens."

def art16_abs7_ablehnung : Zitat := zitat "32024R3015" "Art. 16 Abs. 7"
  "(7) Die zuständige Behörde, die das Auskunftsersuchen erhalten hat, kann die Erledigung dieses \
  Ersuchens nur ablehnen, wenn sie nachweist, dass die Erledigung des Ersuchens die Ausübung ihrer \
  eigenen Tätigkeit erheblich beeinträchtigen würde."

def art17_abs2_3 : Zitat := zitat "32024R3015" "Art. 17 Abs. 2–3"
  "(2) Die Wirtschaftsakteure reagieren auf die in Absatz 1 des vorliegenden Artikels genannte \
  Aufforderung innerhalb von 30 Arbeitstagen ab dem Tag, an dem sie die Aufforderung erhalten haben."

def art17_abs3_abschluss : Zitat := zitat "32024R3015" "Art. 17 Abs. 3"
  "(3) Innerhalb von 30 Arbeitstagen nach Erhalt der von den Wirtschaftsakteuren gemäß Absatz 2 \
  des vorliegenden Artikels übermittelten Informationen schließt die federführend zuständige \
  Behörde ihre Voruntersuchung ab"

def art17_abs5_keineUntersuchung : Zitat := zitat "32024R3015" "Art. 17 Abs. 5"
  "(5) Die federführend zuständige Behörde leitet keine Untersuchung gemäß Artikel 18 ein und \
  unterrichtet die zu bewertenden Wirtschaftsakteure entsprechend, wenn sie auf der Grundlage der \
  in Artikel 14 Absatz 3 genannten Bewertung und gegebenenfalls der von den Wirtschaftsakteuren gemäß \
  Absatz 2 des vorliegenden Artikels vorgelegten Informationen zu der Auffassung gelangt, dass kein \
  begründeter Verdacht auf einen Verstoß gegen Artikel 3 besteht, oder dass die Gründe, die zu einem \
  begründeten Verdacht geführt haben, beseitigt wurden"

def art18_abs1_4 : Zitat := zitat "32024R3015" "Art. 18 Abs. 1 und 4"
  "leitet eine Untersuchung in Bezug auf die betreffenden Produkte und Wirtschaftsakteure ein und \
  unterrichtet die von der Untersuchung betroffenen Wirtschaftsakteure innerhalb von drei \
  Arbeitstagen nach dem Datum der Entscheidung über die Einleitung einer solchen Untersuchung"

def art18_abs4_frist : Zitat := zitat "32024R3015" "Art. 18 Abs. 4"
  "(4) Die federführend zuständige Behörde setzt den Wirtschaftsakteuren für die Übermittlung der in \
  Absatz 3 genannten Informationen eine Frist von mindestens 30 und höchstens 60 Arbeitstagen."

def art19_abs2_3 : Zitat := zitat "32024R3015" "Art. 19 Abs. 3"
  "(3) Besteht das Risiko von Zwangsarbeit außerhalb des Hoheitsgebiets der Union, so kann die \
  Kommission, die als federführend zuständige Behörde handelt, alle erforderlichen Kontrollen und \
  Überprüfungen durchführen, sofern die betreffenden Wirtschaftsakteure ihre Zustimmung erteilen und \
  die Regierung des Drittlandes, in dem die Überprüfungen durchgeführt werden sollen, offiziell \
  unterrichtet wurde und keine Einwände erhebt."

def art20_abs1_2 : Zitat := zitat "32024R3015" "Art. 20 Abs. 1–2"
  "Die federführend zuständige Behörde bemüht sich, ihre in Absatz 4 des vorliegenden Artikels \
  genannten Entscheidungen innerhalb von neun Monaten nach Einleitung der Untersuchung zu erlassen \
  oder die Untersuchung abzuschließen. \
  (2) Ungeachtet des Absatzes 1 des vorliegenden Artikels kann die federführend zuständige Behörde \
  einen Verstoß gegen Artikel 3 auch auf der Grundlage anderer verfügbarer Informationen feststellen, \
  wenn es nicht möglich war, Informationen und Nachweise nach Artikel 17 Absatz 1 und Artikel 18 \
  Absatz 3 einzuholen"

def art20_abs4_5 : Zitat := zitat "32024R3015" "Art. 20 Abs. 5"
  "(5) Abweichend von Absatz 4 Unterabsatz 1 Buchstabe c kann die federführend zuständige Behörde \
  zur Vermeidung von Störungen einer Lieferkette von strategischer oder kritischer Bedeutung für die \
  Union in der Entscheidung nach Absatz 4 von der Anordnung absehen, das betreffende Produkt aus dem \
  Verkehr zu ziehen. Die federführend zuständige Behörde kann stattdessen anordnen, dass das \
  betreffende Produkt für einen bestimmten Zeitraum, der nicht länger sein darf als der zur \
  Beendigung der Zwangsarbeit erforderliche Zeitraum, auf Kosten der Wirtschaftsakteure \
  zurückgehalten wird."

def erwg48_lieferantenwechsel : Zitat := zitat "32024R3015" "ErwG 48"
  "Eine Änderung einer Lieferkette im Sinne des Einsatzes verschiedener Lieferanten kann nicht als \
  Methode angesehen werden, Zwangsarbeit in Bezug auf das von dieser Entscheidung betreffende Produkt \
  zu beseitigen, da dies zu einem unterschiedlichen Produkt führen würde."

def art21_abs2_3 : Zitat := zitat "32024R3015" "Art. 21 Abs. 2–3"
  "(2) Die federführend zuständige Behörde trifft innerhalb von 30 Arbeitstagen nach Eingang des in \
  Absatz 1 genannten Überprüfungsantrags eine Entscheidung darüber. \
  (3) Haben die Wirtschaftsakteure nachgewiesen, dass sie der Entscheidung nach Artikel 20 \
  nachgekommen sind und Zwangsarbeit in Bezug auf die betreffenden Produkte in ihren \
  Geschäftstätigkeiten oder ihrer Lieferkette unterbunden haben, so widerruft die federführend \
  zuständige Behörde ihre Entscheidung mit Wirkung für die Zukunft, setzt die Wirtschaftsakteure \
  davon in Kenntnis und entfernt die Entscheidung aus dem zentralen Portal gegen Zwangsarbeit."

def art22_abs1_b : Zitat := zitat "32024R3015" "Art. 22 Abs. 1 Buchst. b"
  "angemessene, 30 Arbeitstage nicht unterschreitende Fristen, innerhalb derer die Wirtschaftsakteure \
  den Anordnungen nachkommen müssen; bei verderblichen Produkten, Tieren und Pflanzen darf die Frist \
  zehn Arbeitstage nicht unterschreiten;"

def art23_abs2_sanktion : Zitat := zitat "32024R3015" "Art. 23 Abs. 2"
  "(2) Kommt der Wirtschaftsakteur der in Artikel 20 genannten Entscheidung nicht nach, so verhängt \
  die zuständige Behörde entweder direkt, in Zusammenarbeit mit anderen Behörden oder durch Antrag \
  bei den zuständigen Justizbehörden Sanktionen gegen den betreffenden Wirtschaftsakteur gemäß \
  Artikel 37."

def art25_entsorgung : Zitat := zitat "32024R3015" "Art. 25"
  "Im Einklang mit der in der Richtlinie 2008/98/EG des Europäischen Parlaments und des Rates (27) \
  festgelegten Abfallhierarchie müssen die Wirtschaftsakteure und die für das Aus-dem-Verkehr-Ziehen \
  von Produkten zuständigen Behörden der Mitgliedstaaten die betreffenden Produkte gemäß Artikel 20 \
  Absatz 4 Buchstabe c bzw. Artikel 23 Absatz 1 Buchstabe c dieser Verordnung aus dem Verkehr ziehen, \
  indem sie diese Produkte recyceln oder, wenn dies nicht möglich ist, die Produkte unbrauchbar \
  machen. Verderbliche Produkte werden gemeinnützigen oder im öffentlichen Interesse liegenden \
  Initiativen gespendet oder, wenn dies nicht möglich ist, unbrauchbar gemacht."

def art27_abs3_de_verweis : Zitat := zitat "32024R3015" "Art. 27 Abs. 3"
  "(3) Die Kommission kann Durchführungsrechtsakte erlassen, in denen die Einzelheiten der \
  Durchführung der Absätze 1 und 2 sowie die Einzelheiten der den Zollbehörden gemäß Absatz 1 des \
  vorliegenden Artikels zu übermittelnden oder zur Verfügung zu stellenden Informationen festgelegt \
  werden."

def art28_aussetzung : Zitat := zitat "32024R3015" "Art. 28"
  "Stellen die Zollbehörden über ihr einschlägiges Risikomanagementsystem fest, dass ein Produkt, \
  das auf den Unionsmarkt gelangt oder ihn verlässt, gemäß einer nach Artikel 26 Absatz 3 \
  übermittelten Entscheidung gegen Artikel 3 verstoßen könnte, so setzen sie die Überlassung dieses \
  Produkts zum zollrechtlich freien Verkehr oder zur Ausfuhr aus."

def art29_ueberlassung : Zitat := zitat "32024R3015" "Art. 29"
  "Innerhalb von vier Arbeitstagen nach der Aussetzung wurden die Zollbehörden von den zuständigen \
  Behörden nicht um eine Aufrechterhaltung der Aussetzung gebeten; bei verderblichen Produkten, \
  Tieren und Pflanzen beträgt diese Frist zwei Arbeitstage."

def art29_abs2_keinNachweis : Zitat := zitat "32024R3015" "Art. 29 Abs. 2"
  "(2) Die Überlassung zum zollrechtlich freien Verkehr oder zur Ausfuhr gemäß Absatz 1 gilt nicht \
  als Nachweis für die Einhaltung des Unionsrechts und insbesondere dieser Verordnung."

def art30_abs3_4 : Zitat := zitat "32024R3015" "Art. 30 Abs. 3–4"
  "(3) Wurde die Überlassung zum zollrechtlich freien Verkehr oder zur Ausfuhr eines Produkts gemäß \
  Absatz 1 abgelehnt, so ziehen die Zollbehörden dieses Produkt nach Maßgabe des mit dem Unionsrecht \
  im Einklang stehenden nationalen Rechts aus dem Verkehr. \
  (4) Auf das Ersuchen einer zuständigen Behörde und im Namen und unter der Verantwortung dieser \
  zuständigen Behörde können die Zollbehörden alternativ das Produkt, dessen Überlassung zum \
  zollrechtlich freien Verkehr oder zur Ausfuhr abgelehnt wurde, beschlagnahmen und der zuständigen \
  Behörde zur Verfügung und unter deren Aufsicht stellen. In solchen Fällen ergreift die zuständige \
  Behörde die erforderlichen Maßnahmen, um sicherzustellen, dass das betreffende Produkt gemäß \
  Artikel 25 aus dem Verkehr gezogen wird."

def art37_abs1_4 : Zitat := zitat "32024R3015" "Art. 37 Abs. 1 und 4"
  "(1) Die Mitgliedstaaten erlassen Vorschriften über Sanktionen, die bei Nichteinhaltung einer \
  Entscheidung gemäß Artikel 20 gegen Wirtschaftsakteure zu verhängen sind, und treffen alle für die \
  Anwendung der Sanktionen erforderlichen Maßnahmen nach Maßgabe des nationalen Rechts."

def art37_abs4_de_ziffer : Zitat := zitat "32024R3015" "Art. 37 Abs. 4"
  "(4) Bei der Festlegung von Vorschriften über die anwendbaren Sanktionen gemäß den Absätzen 1 und 2 \
  dieses Artikels tragen die Mitgliedstaaten den in Artikel 11 Ziffer i genannten Leitlinien \
  weitestmöglich Rechnung."

/-! ## 1. Federführend zuständige Behörde (Art. 15) & Amtshilfe (Art. 16) -/

/-- Territoriale Verortung der mutmaßlichen Zwangsarbeit zur Bestimmung der federführend zuständigen
    Behörde nach Art. 15. -/
inductive TatortKonstellationArt15 where
  /-- Mutmaßliche Zwangsarbeit findet ausschließlich außerhalb des Unionsgebiets statt (Art. 15 Abs. 1). -/
  | ausserhalbUnion
  /-- Mutmaßliche Zwangsarbeit findet im Hoheitsgebiet eines einzigen Mitgliedstaats statt (Art. 15 Abs. 2). -/
  | einMitgliedstaat (ms : Mitgliedstaat)
  /-- Mutmaßliche Zwangsarbeit betrifft zeitgleich mindestens zwei Mitgliedstaaten (in Art. 15 nicht
      geregelt!). -/
  | mehrereMitgliedstaaten (ms1 ms2 : Mitgliedstaat)
  /-- Gemischte Lieferkette mit mutmaßlicher Zwangsarbeit sowohl in einem Mitgliedstaat als auch
      außerhalb der Union (in Art. 15 nicht geregelt!). -/
  | gemischtMitgliedstaatUndDrittland (ms : Mitgliedstaat)
  /-- Tatort noch unbekannt. -/
  | tatortUnbekannt
deriving DecidableEq, Repr

/-- Bestimmung der federführend zuständigen Behörde nach Art. 15. -/
inductive FederfuehrendeBehoerdeArt15 where
  | kommission
  | mitgliedstaat (ms : Mitgliedstaat)
  /-- Art. 15 enthält keine ausdrückliche Zuweisungs- oder Vorrangregel für diese Konstellation. -/
  | ungeregeltOffen
deriving DecidableEq, Repr

/-- **Art. 15 Abs. 1–2:** Bestimmt die federführend zuständige Behörde.
    Nur die beiden ausdrücklich normierten Grundfälle (`ausserhalbUnion`, `einMitgliedstaat`)
    ergeben eine eindeutige gesetzliche Zuweisung; Mehrstaaten- und gemischte EU/Drittland-Ketten
    sowie unbekannte Tatorte bleiben ehrlich `.ungeregeltOffen` (Koordinierung über Art. 6 / Art. 16
    Abs. 3 im Netzwerk bzw. ICSMS). -/
def bestimmeFederfuehrendeBehoerdeArt15 : TatortKonstellationArt15 → FederfuehrendeBehoerdeArt15
  | .ausserhalbUnion => .kommission
  | .einMitgliedstaat ms => .mitgliedstaat ms
  | .mehrereMitgliedstaaten _ _ => .ungeregeltOffen
  | .gemischtMitgliedstaatUndDrittland _ => .ungeregeltOffen
  | .tatortUnbekannt => .ungeregeltOffen

theorem art15_gemischte_oder_mehrstaaten_kette_ungeregelt (ms1 ms2 : Mitgliedstaat) :
    bestimmeFederfuehrendeBehoerdeArt15 (.mehrereMitgliedstaaten ms1 ms2) = .ungeregeltOffen ∧
    bestimmeFederfuehrendeBehoerdeArt15 (.gemischtMitgliedstaatUndDrittland ms1) = .ungeregeltOffen := by
  simp [bestimmeFederfuehrendeBehoerdeArt15]

/-- **Art. 16 Abs. 5:** Ist die Antwort auf ein Amtshilfe-Auskunftsersuchen innerhalb der Frist von
    `20` Arbeitstagen fristgerecht? -/
def amtshilfeFristKonformArt16Abs5 (arbeitstage : Nat) : Bool :=
  arbeitstage ≤ fristAmtshilfeArbeitstage

/-- **Art. 16 Abs. 7:** Darf eine ersuchte Behörde die Erledigung eines Amtshilfeersuchens ablehnen?
    Nur bei Nachweis einer erheblichen Beeinträchtigung der Ausübung ihrer eigenen Tätigkeit. -/
def amtshilfeAblehnungZulaessigArt16Abs7 (nachweisErheblicheBeeintraechtigung : Option Bool) :
    Ergebnis :=
  vonOption nachweisErheblicheBeeintraechtigung

/-! ## 2. Voruntersuchung (Art. 17), Untersuchung (Art. 18) und Vor-Ort-Überprüfung (Art. 19) -/

/-- Behinderungstatbestände des Art. 20 Abs. 2 Buchst. a–e (auch maßgeblich für Art. 17 Abs. 4). -/
structure BehinderungLageArt20Abs2 where
  /-- Buchst. a: Verweigerung der Vorlage ohne hinreichende Begründung. -/
  verweigertOhneBegruendung : Option Bool
  /-- Buchst. b: Nichtvorlage innerhalb gesetzter Frist ohne hinreichende Begründung. -/
  nichtFristgerechtOhneBegruendung : Option Bool
  /-- Buchst. c: Unvollständige oder unrichtige Angaben mit Blockadeziel. -/
  unvollstaendigMitBlockadeziel : Option Bool
  /-- Buchst. d: Irreführende Angaben. -/
  irrefuehrendeAngaben : Option Bool
  /-- Buchst. e: Sonstige Behinderung, einschl. festgestelltem Risiko staatlich auferlegter
      Zwangsarbeit. -/
  sonstigeBehinderungOderStaatlicheZwangsarbeit : Option Bool
deriving DecidableEq, Repr

/-- Liegt mindestens ein Behinderungstatbestand nach Art. 20 Abs. 2 Buchst. a–e vor? -/
def behinderungVorliegendArt20Abs2 (b : BehinderungLageArt20Abs2) : Ergebnis :=
  ergebnisOder (vonOption b.verweigertOhneBegruendung)
    (ergebnisOder (vonOption b.nichtFristgerechtOhneBegruendung)
      (ergebnisOder (vonOption b.unvollstaendigMitBlockadeziel)
        (ergebnisOder (vonOption b.irrefuehrendeAngaben)
          (vonOption b.sonstigeBehinderungOderStaatlicheZwangsarbeit))))

/-- Sachverhalt zur Voruntersuchung (Art. 17) und Entscheidung über die Einleitung einer
    Untersuchung nach Art. 18 Abs. 1. -/
structure VoruntersuchungLageArt17 where
  /-- Wurde ein Vorab-Auskunftsersuchen nach Art. 17 Abs. 1 gestellt? -/
  auskunftsersuchenGestellt : Bool
  /-- Falls kein Auskunftsersuchen gestellt wurde: Hätte es das Ergebnis der Bewertung gefährdet
      (Art. 17 Abs. 1 Halbsatz 2)? -/
  absehenWegenGefaehrdungZulaessig : Option Bool
  /-- Besteht nach Gesamtbewertung aller verfügbaren Informationen (Art. 14 Abs. 3 & Art. 17 Abs. 2)
      oder anderer Fakten (Art. 17 Abs. 4) ein begründeter Verdacht auf Verstoß gegen Art. 3? -/
  begruendeterVerdacht : Option Bool
  /-- Wurden die Gründe für den begründeten Verdacht beseitigt (z. B. durch wirksame Anwendung von
      Sorgfaltspflichten nach Art. 17 Abs. 5)? -/
  verdachtsgruendeBeseitigtArt17Abs5 : Option Bool
deriving DecidableEq, Repr

/-- **Art. 17 Abs. 3–5 i. V. m. Art. 18 Abs. 1:** Ist eine förmliche Untersuchung nach Art. 18
    einzuleiten?
    * Wenn kein begründeter Verdacht besteht oder die Verdachtsgründe nach Art. 17 Abs. 5 beseitigt
      wurden → `.nein` (keine Untersuchung).
    * Wenn das Vorab-Auskunftsersuchen ohne Gefährdungsgrund unterblieb → `.nein` (Verfahrensmangel
      gegen Art. 17 Abs. 1, sofern keine Ausnahmelage vorliegt; bei ungeklärter Gefährdung `.offen`).
    * Bei geklärtem begründetem Verdacht ohne Beseitigung und ordnungsgemäßem Vorverfahren → `.ja`. -/
def untersuchungEinzuleitenArt18 (v : VoruntersuchungLageArt17) : Ergebnis :=
  let vorverfahrenOk : Ergebnis :=
    if v.auskunftsersuchenGestellt then .ja else vonOption v.absehenWegenGefaehrdungZulaessig
  let verdachtAktiv : Ergebnis :=
    ergebnisUnd (vonOption v.begruendeterVerdacht)
      (ergebnisNicht (vonOption v.verdachtsgruendeBeseitigtArt17Abs5))
  ergebnisUnd vorverfahrenOk verdachtAktiv

/-- **Theorem (Sorgfaltspflicht-Filter im Voruntersuchungsstadium Art. 17 Abs. 5):**
    Werden die Gründe für den begründeten Verdacht (z. B. durch wirksame Sorgfaltspflichten)
    beseitigt (`verdachtsgruendeBeseitigtArt17Abs5 = some true`), darf keine Untersuchung nach
    Art. 18 eingeleitet werden (`.nein`). -/
theorem art17Abs5_beseitigung_sperrt_untersuchung (v : VoruntersuchungLageArt17)
    (h : v.verdachtsgruendeBeseitigtArt17Abs5 = some true) :
    untersuchungEinzuleitenArt18 v = .nein := by
  unfold untersuchungEinzuleitenArt18
  rw [h]
  cases v.auskunftsersuchenGestellt <;>
    rcases v.absehenWegenGefaehrdungZulaessig with _ | (_ | _) <;>
    rcases v.begruendeterVerdacht with _ | (_ | _) <;>
    rfl

/-- **Theorem (Kleene-Monotonie von `untersuchungEinzuleitenArt18`):** -/
theorem untersuchungEinzuleitenArt18_mono (v₁ v₂ : VoruntersuchungLageArt17)
    (hAus : v₁.auskunftsersuchenGestellt = v₂.auskunftsersuchenGestellt)
    (hGef : optInfoLeq v₁.absehenWegenGefaehrdungZulaessig v₂.absehenWegenGefaehrdungZulaessig)
    (hVer : optInfoLeq v₁.begruendeterVerdacht v₂.begruendeterVerdacht)
    (hBes : optInfoLeq v₁.verdachtsgruendeBeseitigtArt17Abs5 v₂.verdachtsgruendeBeseitigtArt17Abs5) :
    ergebnisInfoLeq (untersuchungEinzuleitenArt18 v₁) (untersuchungEinzuleitenArt18 v₂) := by
  unfold untersuchungEinzuleitenArt18
  apply ergebnisUnd_mono
  · rw [← hAus]
    cases v₁.auskunftsersuchenGestellt
    · exact vonOption_mono hGef
    · trivial
  · exact ergebnisUnd_mono (vonOption_mono hVer) (ergebnisNicht_mono (vonOption_mono hBes))

/-- **Art. 17 Abs. 2 & Abs. 3:** Fristprüfung für Voruntersuchungsantwort (≤ 30 Arbeitstage) und
    Voruntersuchungsabschluss (≤ 30 Arbeitstage). -/
def voruntersuchungAntwortFristKonformArt17Abs2 (arbeitstage : Nat) : Bool :=
  arbeitstage ≤ fristVoruntersuchungAntwortArbeitstage

def voruntersuchungAbschlussFristKonformArt17Abs3 (arbeitstage : Nat) : Bool :=
  arbeitstage ≤ fristVoruntersuchungAbschlussArbeitstage

/-- **Art. 18 Abs. 1:** Ist die Unterrichtung des Wirtschaftsakteurs über die Einleitung der
    Untersuchung binnen `3` Arbeitstagen fristgerecht? -/
def einleitungMitteilungFristKonformArt18Abs1 (arbeitstage : Nat) : Bool :=
  arbeitstage ≤ fristEinleitungMitteilungArbeitstage

/-- **Art. 18 Abs. 4:** Liegt die von der Behörde gesetzte Auskunftsfrist im gesetzlichen Korridor
    von mindestens `30` und höchstens `60` Arbeitstagen? -/
def untersuchungsFristImKorridorArt18Abs4 (arbeitstage : Nat) : Bool :=
  fristUntersuchungAntwortMinArbeitstage ≤ arbeitstage &&
  arbeitstage ≤ fristUntersuchungAntwortMaxArbeitstage

theorem art18Abs4_korridor_grenzen :
    untersuchungsFristImKorridorArt18Abs4 29 = false ∧
    untersuchungsFristImKorridorArt18Abs4 30 = true ∧
    untersuchungsFristImKorridorArt18Abs4 60 = true ∧
    untersuchungsFristImKorridorArt18Abs4 61 = false := by
  decide

/-- Örtliche Lage für Vor-Ort-Überprüfungen nach Art. 19 Abs. 2 und Abs. 3. -/
inductive UeberpruefungOrtArt19 where
  /-- Risiko im Hoheitsgebiet des zuständigen Mitgliedstaats (Art. 19 Abs. 2). -/
  | imMitgliedstaat
  /-- Risiko außerhalb des Hoheitsgebiets der Union (Art. 19 Abs. 3 — Kommission). -/
  | ausserhalbUnion
deriving DecidableEq, Repr

/-- Sachverhalt zur Zulässigkeit einer Vor-Ort-Überprüfung nach Art. 19. -/
structure VorOrtUeberpruefungLageArt19 where
  ort : UeberpruefungOrtArt19
  /-- Ausnahmefall, in dem die Behörde die Vor-Ort-Überprüfung für erforderlich hält (Art. 19 Abs. 1). -/
  ausnahmefallErforderlich : Option Bool
  /-- Bei `.imMitgliedstaat` (Abs. 2): Ermächtigung im nationalen Recht im Einklang mit Unionsrecht. -/
  nationalesRechtUnionskonform : Option Bool
  /-- Bei `.ausserhalbUnion` (Abs. 3): Zustimmung der betreffenden Wirtschaftsakteure. -/
  zustimmungWirtschaftsakteure : Option Bool
  /-- Bei `.ausserhalbUnion` (Abs. 3): Drittlandsregierung offiziell unterrichtet? -/
  drittlandOffiziellUnterrichtet : Bool
  /-- Bei `.ausserhalbUnion` (Abs. 3): Erhebt die Drittlandsregierung Einwände? -/
  drittlandErhebtEinwaende : Option Bool
deriving DecidableEq, Repr

/-- **Art. 19 Abs. 1–3:** Ist eine Vor-Ort-Überprüfung rechtlich zulässig? -/
def vorOrtUeberpruefungZulaessigArt19 (u : VorOrtUeberpruefungLageArt19) : Ergebnis :=
  match u.ort with
  | .imMitgliedstaat =>
    ergebnisUnd (vonOption u.ausnahmefallErforderlich) (vonOption u.nationalesRechtUnionskonform)
  | .ausserhalbUnion =>
    if !u.drittlandOffiziellUnterrichtet then .nein
    else
      ergebnisUnd (vonOption u.ausnahmefallErforderlich)
        (ergebnisUnd (vonOption u.zustimmungWirtschaftsakteure)
          (ergebnisNicht (vonOption u.drittlandErhebtEinwaende)))

/-- **Theorem (Doppeltes Vetorecht gegen Drittlands-Inspektionen nach Art. 19 Abs. 3):**
    Sowohl die Verweigerung der Zustimmung durch den Wirtschaftsakteur als auch ein Einwand der
    Drittlandsregierung sperrt eine Vor-Ort-Überprüfung der Kommission im Drittland zwingend
    (`.nein`) — die Kommission bleibt dann auf den Fakten-Ersatzweg des Art. 20 Abs. 2 verwiesen. -/
theorem art19Abs3_veto_wirtschaftsakteur_oder_drittland (u : VorOrtUeberpruefungLageArt19)
    (hOrt : u.ort = .ausserhalbUnion)
    (hVeto : u.zustimmungWirtschaftsakteure = some false ∨ u.drittlandErhebtEinwaende = some true) :
    vorOrtUeberpruefungZulaessigArt19 u = .nein := by
  unfold vorOrtUeberpruefungZulaessigArt19
  rw [hOrt]
  cases u.drittlandOffiziellUnterrichtet
  · rfl
  · rcases hVeto with h1 | h2
    · rw [h1]
      rcases u.ausnahmefallErforderlich with _ | (_ | _) <;>
        rcases u.drittlandErhebtEinwaende with _ | (_ | _) <;> rfl
    · rw [h2]
      rcases u.ausnahmefallErforderlich with _ | (_ | _) <;>
        rcases u.zustimmungWirtschaftsakteure with _ | (_ | _) <;> rfl

/-! ## 3. Entscheidungen, strategische Zurückhaltung, Überprüfung, Entsorgung und Sanktionen (Art. 20–25, 37) -/

/-- Sachverhalt zur Feststellung eines Art.-3-Verstoßes in einer Entscheidung nach Art. 20 Abs. 1–3. -/
structure EntscheidungLageArt20 where
  /-- Konnte ein Verstoß gegen Art. 3 unmittelbar durch Kapitel-III-Beweise nachgewiesen werden
      (Art. 20 Abs. 1)? -/
  verstossDirektNachgewiesen : Option Bool
  /-- War die Einholung von Informationen/Nachweisen nach Art. 17 Abs. 1 und Art. 18 Abs. 3 nicht
      möglich (Art. 20 Abs. 2)? -/
  beweiserhebungUnmoeglich : Bool
  /-- Behinderungstatbestände nach Art. 20 Abs. 2 Buchst. a–e. -/
  behinderung : BehinderungLageArt20Abs2
  /-- Tragen andere verfügbare Fakten die Feststellung eines Art.-3-Verstoßes (Art. 20 Abs. 2)? -/
  andereFaktenTragenVerstoss : Option Bool
deriving DecidableEq, Repr

/-- **Art. 20 Abs. 1–3:** Darf die federführend zuständige Behörde eine Verbotsentscheidung nach
    Art. 20 Abs. 4 erlassen?
    * Direkter Beweis (`verstossDirektNachgewiesen = some true`) → `.ja`.
    * Fehlt direkter Beweis, greift der Ersatzweg des Art. 20 Abs. 2 bei Unmöglichkeit der
      Beweiserhebung (insb. bei Behinderung nach Buchst. a–e einschl. staatlich auferlegter
      Zwangsarbeit) und tragfähigen anderen Fakten.
    * Kann kein Verstoß festgestellt werden → `.nein` (Einstellung nach Art. 20 Abs. 3, die eine
      spätere Neuuntersuchung bei neuen Informationen nicht sperrt). -/
def verbotsentscheidungZulaessigArt20 (e : EntscheidungLageArt20) : Ergebnis :=
  let ersatzweg : Ergebnis :=
    if !e.beweiserhebungUnmoeglich then .nein
    else
      ergebnisUnd (behinderungVorliegendArt20Abs2 e.behinderung)
        (vonOption e.andereFaktenTragenVerstoss)
  ergebnisOder (vonOption e.verstossDirektNachgewiesen) ersatzweg

/-- **Theorem (Kleene-Monotonie von `verbotsentscheidungZulaessigArt20`):** -/
theorem verbotsentscheidungZulaessigArt20_mono (e₁ e₂ : EntscheidungLageArt20)
    (hUnm : e₁.beweiserhebungUnmoeglich = e₂.beweiserhebungUnmoeglich)
    (hDir : optInfoLeq e₁.verstossDirektNachgewiesen e₂.verstossDirektNachgewiesen)
    (hA : optInfoLeq e₁.behinderung.verweigertOhneBegruendung e₂.behinderung.verweigertOhneBegruendung)
    (hB : optInfoLeq e₁.behinderung.nichtFristgerechtOhneBegruendung
      e₂.behinderung.nichtFristgerechtOhneBegruendung)
    (hC : optInfoLeq e₁.behinderung.unvollstaendigMitBlockadeziel
      e₂.behinderung.unvollstaendigMitBlockadeziel)
    (hD : optInfoLeq e₁.behinderung.irrefuehrendeAngaben e₂.behinderung.irrefuehrendeAngaben)
    (hE : optInfoLeq e₁.behinderung.sonstigeBehinderungOderStaatlicheZwangsarbeit
      e₂.behinderung.sonstigeBehinderungOderStaatlicheZwangsarbeit)
    (hFak : optInfoLeq e₁.andereFaktenTragenVerstoss e₂.andereFaktenTragenVerstoss) :
    ergebnisInfoLeq (verbotsentscheidungZulaessigArt20 e₁)
      (verbotsentscheidungZulaessigArt20 e₂) := by
  unfold verbotsentscheidungZulaessigArt20
  apply ergebnisOder_mono (vonOption_mono hDir)
  rw [← hUnm]
  cases e₁.beweiserhebungUnmoeglich
  · trivial
  · apply ergebnisUnd_mono _ (vonOption_mono hFak)
    unfold behinderungVorliegendArt20Abs2
    exact ergebnisOder_mono (vonOption_mono hA)
      (ergebnisOder_mono (vonOption_mono hB)
        (ergebnisOder_mono (vonOption_mono hC)
          (ergebnisOder_mono (vonOption_mono hD) (vonOption_mono hE))))

/-- **Art. 20 Abs. 4 Buchst. c & UAbs. 2 (Teilaustauschbarkeit):**
    Beschränkt sich die Entsorgungsanordnung auf den betroffenen Bestandteil statt auf das
    Gesamtprodukt? Nur wenn der betroffene Bestandteil tatsächlich austauschbar ist. -/
def teilaustauschStattGesamtentsorgungArt20Abs4c (bestandteilAustauschbar : Option Bool) :
    Ergebnis :=
  vonOption bestandteilAustauschbar

/-- Sachverhalt zur strategischen/kritischen Zurückhaltung nach Art. 20 Abs. 5 i. V. m. ErwG 48. -/
structure StrategischeZurueckhaltungLageArt20Abs5 where
  /-- Betrifft das Produkt eine Lieferkette von strategischer oder kritischer Bedeutung für die
      Union (z. B. NZIA 2024/1735, CRMA 2024/1252, Empf. 2023/2113; ErwG 48)? -/
  lieferketteStrategischOderKritisch : Option Bool
  /-- Droht eine Störung dieser Lieferkette durch das Aus-dem-Verkehr-Ziehen? -/
  stoerungDerLieferketteVermeidbar : Option Bool
  /-- Trägt der Wirtschaftsakteur die Kosten der Zurückhaltung? -/
  kostenDurchWirtschaftsakteur : Bool
  /-- Befristeter Zeitraum nicht länger als zur Beendigung der Zwangsarbeit erforderlich? -/
  zeitraumBefristetUndErforderlich : Option Bool
deriving DecidableEq, Repr

/-- **Art. 20 Abs. 5 UAbs. 1:** Ist die Abweichung von der Entsorgungsanordnung durch befristete
    Zurückhaltung zulässig? -/
def strategischeZurueckhaltungZulaessigArt20Abs5 (s : StrategischeZurueckhaltungLageArt20Abs5) :
    Ergebnis :=
  if !s.kostenDurchWirtschaftsakteur then .nein
  else
    ergebnisUnd (vonOption s.lieferketteStrategischOderKritisch)
      (ergebnisUnd (vonOption s.stoerungDerLieferketteVermeidbar)
        (vonOption s.zeitraumBefristetUndErforderlich))

/-- **Art. 20 Abs. 5 UAbs. 2–3 i. V. m. ErwG 48 (Freigabe zurückgehaltener strategischer Bestände):**
    Führt der Nachweis des Wirtschaftsakteurs während der Zurückhaltungsfrist zur Überprüfung nach
    Art. 21 (`.ja`) oder greift zwingend die Entsorgung nach Art. 20 Abs. 4 Buchst. c (`.nein`)?
    * **ErwG 48 & Art. 20 Abs. 5 UAbs. 2:** Ein bloßer Lieferantenwechsel („ohne diese Produkte zu
      verändern“) genügt NICHT zur Freigabe der bereits hergestellten zurückgehaltenen Charge! -/
def freigabeStrategischerBestandArt20Abs5
    (zwangsarbeitInBisherigerKetteBeendet : Option Bool)
    (produktUnveraendertOhneLieferantenwechsel : Bool)
    (innerhalbZurueckhaltungsFrist : Bool) : Ergebnis :=
  if !innerhalbZurueckhaltungsFrist || !produktUnveraendertOhneLieferantenwechsel then .nein
  else vonOption zwangsarbeitInBisherigerKetteBeendet

theorem art20Abs5_lieferantenwechsel_sperrt_freigabe (b : Option Bool) (f : Bool) :
    freigabeStrategischerBestandArt20Abs5 b false f = .nein := by
  cases f <;> rfl

/-- Sachverhalt zur Überprüfung und zum Widerruf einer Entscheidung nach Art. 21 Abs. 1–3. -/
structure UeberpruefungLageArt21 where
  /-- Enthält der Antrag wesentliche neue Informationen, die während der Untersuchung noch nicht
      bekannt waren (Art. 21 Abs. 1 Satz 3)? -/
  wesentlicheNeueInformationen : Option Bool
  /-- Hat der Wirtschaftsakteur nachgewiesen, dass er der Entscheidung nach Art. 20 nachgekommen
      ist (Art. 21 Abs. 3)? -/
  entscheidungNachgekommen : Option Bool
  /-- Hat der Wirtschaftsakteur nachgewiesen, dass Zwangsarbeit in Bezug auf die betreffenden
      Produkte in Geschäftstätigkeiten oder Lieferkette unterbunden wurde (Art. 21 Abs. 3)? -/
  zwangsarbeitUnterbunden : Option Bool
deriving DecidableEq, Repr

/-- **Art. 21 Abs. 1 und 3:** Muss die federführend zuständige Behörde ihre Entscheidung mit
    Wirkung für die Zukunft (`ex nunc`) widerrufen und aus dem zentralen Portal entfernen? -/
def widerrufZwingendArt21 (u : UeberpruefungLageArt21) : Ergebnis :=
  ergebnisUnd (vonOption u.wesentlicheNeueInformationen)
    (ergebnisUnd (vonOption u.entscheidungNachgekommen) (vonOption u.zwangsarbeitUnterbunden))

/-- Güterkategorie für die verkürzten Fristen in Art. 22 Abs. 1 Buchst. b (`10` AT) und Art. 29
    Abs. 1 Buchst. a (`2` AT). -/
inductive GueterKategorieFrist where
  /-- Reguläre, nicht verderbliche Produkte (außer Tieren und Pflanzen). -/
  | standard
  /-- Verderbliche Produkte, Tiere und Pflanzen (ausdrückliche Trias in Art. 22 Abs. 1 Buchst. b
      und Art. 29 Abs. 1 Buchst. a). -/
  | verderblichTierePflanzen
deriving DecidableEq, Repr

/-- **Art. 22 Abs. 1 Buchst. b:** Wahrung der gesetzlichen Mindestbefolgungsfrist (`≥ 30` Arbeitstage
    regulär, `≥ 10` Arbeitstage für verderbliche Produkte, Tiere und Pflanzen). -/
def befolgungsFristZulaessigArt22Abs1b (kat : GueterKategorieFrist) (arbeitstage : Nat) : Bool :=
  match kat with
  | .standard => fristBefolgungMinRegelArbeitstage ≤ arbeitstage
  | .verderblichTierePflanzen => fristBefolgungMinVerderblichArbeitstage ≤ arbeitstage

theorem art22Abs1b_mindestfrist_grenzen :
    befolgungsFristZulaessigArt22Abs1b .standard 29 = false ∧
    befolgungsFristZulaessigArt22Abs1b .standard 30 = true ∧
    befolgungsFristZulaessigArt22Abs1b .verderblichTierePflanzen 9 = false ∧
    befolgungsFristZulaessigArt22Abs1b .verderblichTierePflanzen 10 = true := by
  decide

/-- Produktkategorie in Art. 25 (beachte die Abweichung zur Trias in Art. 22 Abs. 1 Buchst. b und
    Art. 29 Abs. 1 Buchst. a: Art. 25 nennt nur „verderbliche Produkte“ vs. sonstige Produkte,
    nicht ausdrücklich lebende Tiere und Pflanzen, vgl. ErwG 54!). -/
inductive ProduktArtEntsorgungArt25 where
  | nichtVerderblich
  | verderblich
  | lebendeTiereOderPflanzen
deriving DecidableEq, Repr

/-- Gesetzlicher Entsorgungsweg nach Art. 25 VO (EU) 2024/3015. -/
inductive EntsorgungsWegArt25 where
  /-- Recycling gemäß Abfallhierarchie RL 2008/98/EG (Vorrang bei nicht verderblichen Produkten). -/
  | recyceln
  /-- Spende an gemeinnützige oder im öffentlichen Interesse liegende Initiativen (in Art. 25
      nur für verderbliche Produkte vorgesehen!). -/
  | gemeinnuetzigSpenden
  /-- Unbrauchbarmachung (Subsidiärweg, wenn Recycling bzw. Spende nicht möglich). -/
  | unbrauchbarMachen
  /-- Rechtsfolge offen (Möglichkeit von Recycling/Spende ungeklärt oder Sonderlage Tierwohl nach
      ErwG 54 / VO (EG) Nr. 1/2005 und Nr. 1099/2009). -/
  | offen
deriving DecidableEq, Repr

/-- **Art. 25 i. V. m. ErwG 54:** Bestimmt den gebotenen Weg des Aus-dem-Verkehr-Ziehens.
    * Nicht verderbliche Produkte: zwingend Recycling; nur wenn unmöglich → Unbrauchbarmachung
      (eine Spende ist in Art. 25 Satz 1 **nicht** als zulässige Option genannt!).
    * Verderbliche Produkte: zwingend gemeinnützige Spende; nur wenn unmöglich → Unbrauchbarmachung.
    * Lebende Tiere und Pflanzen: Art. 25 erwähnt sie nicht gesondert (anders als Art. 22 Abs. 1
      Buchst. b und Art. 29 Abs. 1 Buchst. a); wegen des Tierschutzvorbehalts in ErwG 54 ehrlich
      `.offen`. -/
def bestimmeEntsorgungsWegArt25 (kat : ProduktArtEntsorgungArt25)
    (recyclingMoeglich : Option Bool) (spendeMoeglich : Option Bool) : EntsorgungsWegArt25 :=
  match kat with
  | .nichtVerderblich =>
    match recyclingMoeglich with
    | some true => .recyceln
    | some false => .unbrauchbarMachen
    | none => .offen
  | .verderblich =>
    match spendeMoeglich with
    | some true => .gemeinnuetzigSpenden
    | some false => .unbrauchbarMachen
    | none => .offen
  | .lebendeTiereOderPflanzen => .offen

/-- **Theorem (Keine Spendenoption nach Art. 25 für nicht verderbliche Produkte):**
    Für nicht verderbliche Produkte liefert Art. 25 niemals `.gemeinnuetzigSpenden` (im Gegensatz
    zu verderblichen Produkten und im Spannungsverhältnis zur weiter gefassten Formulierung in
    ErwG 58 für beschlagnahmte Zollwaren). -/
theorem art25_keine_spende_fuer_nichtVerderbliche
    (rec sp : Option Bool) :
    bestimmeEntsorgungsWegArt25 .nichtVerderblich rec sp ≠ .gemeinnuetzigSpenden := by
  cases rec with
  | none => simp [bestimmeEntsorgungsWegArt25]
  | some b => cases b <;> simp [bestimmeEntsorgungsWegArt25]

/-- Sachverhalt zur Auslösung von Sanktionen nach Art. 23 Abs. 2 und Art. 37 Abs. 1. -/
structure SanktionLageArt37 where
  /-- Liegt ein materieller Verstoß gegen Art. 3 vor? -/
  verstossGegenArt3 : Bool
  /-- Wurde eine förmliche Entscheidung nach Art. 20 erlassen und zugestellt? -/
  art20EntscheidungErlassen : Bool
  /-- Ist die in Art. 22 Abs. 1 Buchst. b gesetzte Befolgungsfrist abgelaufen? -/
  befolgungsFristAbgelaufen : Bool
  /-- Ist der Wirtschaftsakteur der Art.-20-Entscheidung innerhalb der Frist nachgekommen? -/
  entscheidungBefolgt : Option Bool
deriving DecidableEq, Repr

/-- **Art. 23 Abs. 2 i. V. m. Art. 37 Abs. 1:** Sind Sanktionen nach Art. 37 zu verhängen?
    Sanktionen greifen nach dem klaren Wortlaut der Art. 23 Abs. 2 und Art. 37 Abs. 1
    **ausschließlich bei Nichteinhaltung einer Entscheidung gemäß Art. 20** nach Ablauf der
    Befolgungsfrist — nicht unmittelbar für den erstmaligen Verstoß gegen Art. 3! -/
def sanktionVerhaengungspflichtArt37 (s : SanktionLageArt37) : Ergebnis :=
  if !s.art20EntscheidungErlassen || !s.befolgungsFristAbgelaufen then .nein
  else ergebnisNicht (vonOption s.entscheidungBefolgt)

/-- **Theorem (Zweistufiges Sanktionsmodell — keine Direktsanktion für bloßen Art.-3-Verstoß):**
    Solange keine Entscheidung nach Art. 20 erlassen wurde (oder solange der Wirtschaftsakteur
    einer erlassenen Art.-20-Entscheidung fristgerecht nachkommt), löst selbst ein feststehender
    Verstoß gegen Art. 3 keine Sanktionspflicht nach Art. 37 Abs. 1 aus (`.nein`). -/
theorem keine_direktsanktion_ohne_art20_nichtbefolgung (s : SanktionLageArt37)
    (h : s.art20EntscheidungErlassen = false ∨ s.entscheidungBefolgt = some true) :
    sanktionVerhaengungspflichtArt37 s = .nein := by
  unfold sanktionVerhaengungspflichtArt37
  rcases h with h1 | h2
  · simp [h1]
  · cases s.art20EntscheidungErlassen <;> cases s.befolgungsFristAbgelaufen <;>
      simp [h2, vonOption, ergebnisNicht]

/-! ## 4. Zollkontrollen, Aussetzung, 4/2-Arbeitstage-Überlassungsfiktion und Ablehnung (Art. 26–31) -/

/-- Sachverhalt zur zollbehördlichen Aussetzung nach Art. 26 Abs. 3–4 und Art. 28. -/
structure ZollAussetzungLageArt28 where
  /-- Gelangt das Produkt auf den Unionsmarkt (Überlassung zum zollrechtlich freien Verkehr) oder
      verlässt es ihn (Ausfuhr) im Sinne von Art. 2 Nr. 19–22? -/
  einfuhrOderAusfuhrVerfahren : Bool
  /-- Wurde den Zollbehörden bereits eine Verbotsentscheidung nach Art. 20 gemäß Art. 26 Abs. 3
      mitgeteilt? (Zwingende Voraussetzung des Art. 28!) -/
  art20EntscheidungMitgeteilt : Bool
  /-- Liegt (unabhängig von Art. 20) ein Risikodatenbank-Eintrag nach Art. 8 oder eine laufende
      Untersuchung nach Art. 18 vor? -/
  nurDatenbankOderLaufendeUntersuchung : Bool
  /-- Identifizieren die Zollbehörden über ihr Risikomanagementsystem eine mögliche Betroffenheit
      durch die nach Art. 26 Abs. 3 mitgeteilte Entscheidung? -/
  risikomanagementTreffer : Option Bool
deriving DecidableEq, Repr

/-- **Art. 26 Abs. 3–4 i. V. m. Art. 28:** Müssen die Zollbehörden die Überlassung zum
    zollrechtlich freien Verkehr oder die Ausfuhr aussetzen? -/
def zollAussetzungGebotenArt28 (z : ZollAussetzungLageArt28) : Ergebnis :=
  if !z.einfuhrOderAusfuhrVerfahren || !z.art20EntscheidungMitgeteilt then .nein
  else vonOption z.risikomanagementTreffer

/-- **Theorem (Kein zollbehördlicher Erstzugriff ohne Art.-20-Entscheidung):**
    Selbst bei einem Eintrag in der Risikodatenbank (Art. 8) und einer laufenden Untersuchung
    (Art. 18) ermächtigt Art. 28 die Zollbehörden nicht zur Aussetzung, solange keine Entscheidung
    nach Art. 20 gemäß Art. 26 Abs. 3 mitgeteilt wurde. -/
theorem keine_zollaussetzung_ohne_art20_entscheidung (z : ZollAussetzungLageArt28)
    (hNoArt20 : z.art20EntscheidungMitgeteilt = false) :
    zollAussetzungGebotenArt28 z = .nein := by
  simp [zollAussetzungGebotenArt28, hNoArt20]

/-- Sachverhalt nach erfolgter Aussetzung zur Prüfung der Überlassung (Art. 29) oder Ablehnung
    (Art. 30). -/
structure ZollNachAussetzungLageArt29 where
  gueterKategorie : GueterKategorieFrist
  /-- Sind alle übrigen zollrechtlichen Anforderungen und Förmlichkeiten erfüllt (Art. 29 Abs. 1)? -/
  uebrigeZollfoermlichkeitenErfuellt : Bool
  /-- Seit der Aussetzung vergangene Arbeitstage. -/
  verstricheneArbeitstage : Nat
  /-- Haben die zuständigen Behörden innerhalb der Frist um Aufrechterhaltung der Aussetzung
      gebeten (Art. 29 Abs. 1 Buchst. a)? -/
  aufrechterhaltungBeantragt : Bool
  /-- Haben die zuständigen Behörden ihrer Zustimmung zur Überlassung/Ausfuhr zugestimmt
      (Art. 29 Abs. 1 Buchst. b)? -/
  zustimmungBehoerdeErteilt : Bool
  /-- Haben die zuständigen Behörden eine Ablehnungsanweisung nach Art. 30 Abs. 1 erteilt? -/
  ablehnungsAnweisungArt30Erteilt : Bool
deriving DecidableEq, Repr

/-- Gesetzliche Aussetzungsfrist nach Art. 29 Abs. 1 Buchst. a in Arbeitstagen (`4` bzw. `2`). -/
def fristZollAussetzungArt29 (kat : GueterKategorieFrist) : Nat :=
  match kat with
  | .standard => fristZollAussetzungRegelArbeitstage
  | .verderblichTierePflanzen => fristZollAussetzungVerderblichArbeitstage

/-- Rechtsfolge nach zollbehördlicher Aussetzung gemäß Art. 29 und Art. 30. -/
inductive ZollEntscheidungArt29_30 where
  /-- Zwingende Überlassung zum zollrechtlich freien Verkehr oder Ausfuhr (Art. 29 Abs. 1). -/
  | ueberlassenOderAusfuehren
  /-- Überlassung/Ausfuhr abgelehnt, Hinweisvermerk und Aus-dem-Verkehr-Ziehen (Art. 30). -/
  | ablehnenUndAusDemVerkehrZiehen
  /-- Aussetzung dauert rechtmäßig an (Frist läuft noch oder Aufrechterhaltung beantragt). -/
  | aussetzungAufrechterhalten
  /-- Überlassung scheitert an anderen zollrechtlichen Anforderungen/Förmlichkeiten. -/
  | gesperrtWegenSonstigerZollfoermlichkeiten
deriving DecidableEq, Repr

/-- **Art. 29 Abs. 1 und Art. 30 Abs. 1:** Bestimmt die zollbehördliche Rechtsfolge nach einer
    Aussetzung gemäß Art. 28.
    * Bei Ablehnungsanweisung nach Art. 30 Abs. 1 → `.ablehnenUndAusDemVerkehrZiehen`.
    * Fehlen sonstige Zollförmlichkeiten → `.gesperrtWegenSonstigerZollfoermlichkeiten`.
    * Bei behördlicher Zustimmung (Art. 29 Abs. 1 Buchst. b) ODER Fristablauf (`verstricheneArbeitstage
      ≥ 4` bzw. `≥ 2` ohne Aufrechterhaltungsersuchen, Art. 29 Abs. 1 Buchst. a) →
      `.ueberlassenOderAusfuehren`! -/
def zollRechtsfolgeNachAussetzung (z : ZollNachAussetzungLageArt29) : ZollEntscheidungArt29_30 :=
  if z.ablehnungsAnweisungArt30Erteilt then .ablehnenUndAusDemVerkehrZiehen
  else if !z.uebrigeZollfoermlichkeitenErfuellt then .gesperrtWegenSonstigerZollfoermlichkeiten
  else if z.zustimmungBehoerdeErteilt then .ueberlassenOderAusfuehren
  else if !z.aufrechterhaltungBeantragt &&
          z.verstricheneArbeitstage ≥ fristZollAussetzungArt29 z.gueterKategorie then
    .ueberlassenOderAusfuehren
  else .aussetzungAufrechterhalten

/-- **Theorem (4-Arbeitstage- / 2-Arbeitstage-Überlassungsfiktion nach Art. 29 Abs. 1 Buchst. a):**
    Ohne Ablehnungsanweisung und ohne rechtzeitiges Aufrechterhaltungsersuchen der zuständigen
    Behörde kippt die Aussetzung exakt nach `4` Arbeitstagen (Standard) bzw. `2` Arbeitstagen
    (verderbliche Produkte, Tiere und Pflanzen) in die zwingende Überlassung. -/
theorem art29Abs1a_stille_ueberlassung_cliff :
    let basis : ZollNachAussetzungLageArt29 := {
      gueterKategorie := .standard
      uebrigeZollfoermlichkeitenErfuellt := true
      verstricheneArbeitstage := 3
      aufrechterhaltungBeantragt := false
      zustimmungBehoerdeErteilt := false
      ablehnungsAnweisungArt30Erteilt := false
    }
    zollRechtsfolgeNachAussetzung basis = .aussetzungAufrechterhalten ∧
    zollRechtsfolgeNachAussetzung { basis with verstricheneArbeitstage := 4 } =
      .ueberlassenOderAusfuehren ∧
    zollRechtsfolgeNachAussetzung
      { basis with gueterKategorie := .verderblichTierePflanzen, verstricheneArbeitstage := 1 } =
      .aussetzungAufrechterhalten ∧
    zollRechtsfolgeNachAussetzung
      { basis with gueterKategorie := .verderblichTierePflanzen, verstricheneArbeitstage := 2 } =
      .ueberlassenOderAusfuehren := by
  decide

/-- **Art. 29 Abs. 2:** Beweist die Überlassung nach Art. 29 Abs. 1 die Konformität mit Art. 3?
    Stets `false`. -/
def ueberlassungBeweistKonformitaetArt29Abs2 : Bool := false

/-- **Art. 30 Abs. 3 vs. Abs. 4 (Asymmetrie der Art.-25-Bindung im Zollverfahren):**
    Unterliegt das Aus-dem-Verkehr-Ziehen nach zollbehördlicher Ablehnung ausdrücklich der
    strikten Recycling- und Spendenkaskade des Art. 25?
    * Nur bei alternativer Beschlagnahme auf Ersuchen und Übergabe an die zuständige Behörde
      (Art. 30 Abs. 4 → `true`), nicht im Grundfall des Art. 30 Abs. 3 (Zollbehörde handelt nach
      unionsrechtskonformem nationalem Recht → `false` für ausdrückliche Art.-25-Verweisung). -/
def zollEntsorgungAusdruecklichAnArt25Gebunden (beschlagnahmeAufBehoerdenErsuchenArt30Abs4 : Bool) :
    Bool :=
  beschlagnahmeAufBehoerdenErsuchenArt30Abs4

/-! ## 5. DE-vs.-EN/FR-Verweisdivergenz in Art. 27 Abs. 3 -/

/-- Sprachfassungslesart zu Art. 27 Abs. 3:
    DE verweist auf „die den Zollbehörden gemäß Absatz 1 des vorliegenden Artikels zu übermittelnden
    oder zur Verfügung zu stellenden Informationen“, während EN („pursuant to paragraph 2“) und FR
    („en vertu du paragraphe 2“) korrekt auf Absatz 2 verweisen (Absatz 1 regelt nur delegierte
    Produktlisten, erst Absatz 2 regelt die Übermittlungspflicht der Informationen!). -/
inductive LesartArt27Abs3Verweis where
  /-- Wortlaut DE: Verweis auf Absatz 1 (dort ist keine Informationsübermittlungspflicht geregelt). -/
  | deAbsatz1
  /-- Wortlaut EN/FR: Verweis auf Absatz 2 (Produkt-, Hersteller-, Erzeuger- und Lieferantendaten). -/
  | enFrAbsatz2
deriving DecidableEq, Repr

/-- Bezeichnet der in Art. 27 Abs. 3 genannte Absatz tatsächlich die zollrechtliche
    Informationsübermittlungspflicht der Anmelder? -/
def art27Abs3VerweisTrifftInformationspflicht : LesartArt27Abs3Verweis → Bool
  | .deAbsatz1 => false
  | .enFrAbsatz2 => true

theorem art27Abs3_de_vs_enFr_verweisdivergenz :
    art27Abs3VerweisTrifftInformationspflicht .deAbsatz1 = false ∧
    art27Abs3VerweisTrifftInformationspflicht .enFrAbsatz2 = true := by
  decide

/-! ## 6. Nicht-Leerheits- und Grenzbeispiele -/

def beispielBehinderungStaatlicheZwangsarbeit : BehinderungLageArt20Abs2 where
  verweigertOhneBegruendung := some false
  nichtFristgerechtOhneBegruendung := some false
  unvollstaendigMitBlockadeziel := some false
  irrefuehrendeAngaben := some false
  sonstigeBehinderungOderStaatlicheZwangsarbeit := some true

def beispielEntscheidungAufAnderenFakten : EntscheidungLageArt20 where
  verstossDirektNachgewiesen := some false
  beweiserhebungUnmoeglich := true
  behinderung := beispielBehinderungStaatlicheZwangsarbeit
  andereFaktenTragenVerstoss := some true

def beispielZollNurRisikodatenbank : ZollAussetzungLageArt28 where
  einfuhrOderAusfuhrVerfahren := true
  art20EntscheidungMitgeteilt := false
  nurDatenbankOderLaufendeUntersuchung := true
  risikomanagementTreffer := some true

def beispielZollMitArt20Entscheidung : ZollAussetzungLageArt28 :=
  { beispielZollNurRisikodatenbank with art20EntscheidungMitgeteilt := true }

theorem beispiele_untersuchung_und_zoll :
    verbotsentscheidungZulaessigArt20 beispielEntscheidungAufAnderenFakten = .ja ∧
    zollAussetzungGebotenArt28 beispielZollNurRisikodatenbank = .nein ∧
    zollAussetzungGebotenArt28 beispielZollMitArt20Entscheidung = .ja := by
  decide

end EuLawLean.Zwangsarbeit
