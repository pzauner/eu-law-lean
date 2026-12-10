import EuLawLean.Produkthaftung.HaftungUndBeweislast

/-!
# Produkthaftungsrichtlinie: Haftungsausschluss, Rückausnahme, Unabdingbarkeit und Fristen (Art. 11, 15–18 RL (EU) 2024/2853)

Fassung: Erstfassung im Amtsblatt ABl. L, 2024/2853 vom 18. 11. 2024 (`32024L2853`),
Richtlinie (EU) 2024/2853 des Europäischen Parlaments und des Rates vom 23. Oktober 2024
über die Haftung für fehlerhafte Produkte und zur Aufhebung der Richtlinie 85/374/EWG des Rates.

Modelliert:
* Art. 11 Abs. 1 Buchst. a bis g: sämtliche sieben Haftungsbefreiungsgründe (kein
  Inverkehrbringen bzw. keine Inbetriebnahme durch Hersteller oder Importeur; kein Bereitstellen
  auf dem Markt durch Lieferanten; Entstehung des Fehlers erst nach dem maßgeblichen Zeitpunkt;
  zwingende rechtliche Anforderungen; Entwicklungsrisiko nach objektivem Stand von Wissenschaft
  und Technik während Inverkehrbringen, Inbetriebnahme oder Herstellerkontrolle;
  Gestaltungs- und Anweisungsfehler beim Komponentenhersteller; fehlende Betroffenheit des
  geänderten Produktteils beim wesentlich verändernden Akteur).
* Art. 11 Abs. 2 Buchst. a bis d i. V. m. ErwG 50 und 51: entscheidende Rückausnahme von
  Art. 11 Abs. 1 Buchst. c bei unter Kontrolle des Herstellers stehenden verbundenen Diensten,
  Software einschließlich Updates und Upgrades, fehlenden zur Sicherheitserhaltung erforderlichen
  Software-Updates oder -Upgrades sowie wesentlichen Änderungen — unter formalem Nachweis, dass
  Abs. 2 ausdrücklich nur Abs. 1 Buchst. c, nicht aber Abs. 1 Buchst. e (Entwicklungsrisiko)
  sperrt.
* Art. 18 Abs. 1 bis 5 i. V. m. Art. 3 und ErwG 59: mitgliedstaatliche Öffnungsklausel zur
  Abweichung vom Entwicklungsrisiko-Haftungsausschluss (Beibehaltung bestehender Maßnahmen bei
  Mitteilung an die Kommission bis spätestens 9. Dezember 2026; Einführung oder Änderung neuer
  Maßnahmen nur für bestimmte Produktkategorien, aus Gründen des öffentlichen Interesses,
  verhältnismäßig und mit 6-Monats-Stillhaltefrist ab Kommissionsmitteilung, sofern die Kommission
  keine frühere Stellungnahme abgibt).
* Art. 15 i. V. m. Art. 12 Abs. 2 und ErwG 56: absolutes Verbot vertraglicher und
  nationalrechtlicher Haftungsbeschränkungen oder Haftungshöchstgrenzen gegenüber der geschädigten
  Person bei gleichzeitiger Zulässigkeit des B2B-Rückgriffsverzichts zugunsten von Kleinst- und
  Kleinunternehmen im Softwarekomponenten-Innenverhältnis.
* Art. 16 Abs. 1 und 2: 3-Jahres-Verjährungsfrist ab kumulativer Kenntnis oder Kennenmüssen von
  Schaden, Fehlerhaftigkeit und Identität des nach Art. 8 haftbaren Wirtschaftsakteurs,
  unbeschadet nationalen Rechts über Hemmung und Unterbrechung (ehrlich über `Option Bool`).
* Art. 17 Abs. 1 und 2 i. V. m. ErwG 57 und 58: 10-Jahres-Ausschlussfrist ab Inverkehrbringen,
  Inbetriebnahme oder Bereitstellung nach wesentlicher Änderung sowie 25-Jahres-Verlängerung bei
  Latenzzeit einer Körperverletzung (mit beidseitigen Grenzsätzen an `3`, `10` und `25` Jahren
  sowie dem 10-Jahres-Latenz-Cliff im Zusammenspiel mit Art. 16).

Lesarten:
* `LesartUpdateAusschlussfrist` zu nicht-wesentlichen Software-Updates nach Ablauf oder kurz vor
  Ablauf der 10-Jahres-Ausschlussfrist: `LesartUpdateAusschlussfrist.produktBezogenErwG58` hält
  entsprechend ErwG 58 Satz 2 an der ursprünglichen 10-Jahres-Frist des Originalprodukts fest;
  `LesartUpdateAusschlussfrist.updateAlsEigenstaendigesProdukt` behandelt das fehlerhafte
  Software-Update selbst als eigenes Produkt im Sinne von Art. 4 Nr. 1 mit eigener 10-Jahres-Frist
  ab dessen Inverkehrbringen.

Nicht modelliert:
* Nationale Vorschriften über Hemmung und Unterbrechung der 3-Jahres-Verjährung (Art. 16 Abs. 2)
  sowie prozessuale Einzelheiten der Verfahrenseinleitung nach Art. 17 Abs. 1 und 2: ihr
  Eingreifen wird als Parameter übergeben (`none` → `Ergebnis.offen`).
* Kalendertagsgenaue Schaltjahresarithmetik: Fristdauern werden exakt als Paar aus vollen Jahren
  und überschießenden Tagen (`JahresDauer`) bzw. vollen Monaten (`MonatsFrist`) modelliert.
* Beweiswürdigung für die Entlastungstatsachen des Art. 11 Abs. 1 und für die medizinische
  Latenzzeit im Sinne von Art. 17 Abs. 2.
-/

namespace EuLawLean.Produkthaftung

open EuLawLean

/-! ## Wörtliche Zitate (`32024L2853`) -/

def art11_1_einleitung : Zitat := zitat "32024L2853" "Art. 11 Abs. 1"
  "Ein Wirtschaftsakteur nach Artikel 8 haftet nicht für Schäden, die durch ein fehlerhaftes \
  Produkt verursacht wurden, wenn er einen der folgenden Umstände beweist:"

def art11_1_a : Zitat := zitat "32024L2853" "Art. 11 Abs. 1 Buchst. a"
  "als Hersteller oder Importeur, dass er das Produkt nicht in Verkehr gebracht oder in Betrieb \
  genommen hat;"

def art11_1_b : Zitat := zitat "32024L2853" "Art. 11 Abs. 1 Buchst. b"
  "als Lieferant, dass er das Produkt nicht auf dem Markt bereitgestellt hat;"

def art11_1_c : Zitat := zitat "32024L2853" "Art. 11 Abs. 1 Buchst. c"
  "dass es wahrscheinlich ist, dass die Fehlerhaftigkeit, die den Schaden verursacht hat, zum \
  Zeitpunkt des Inverkehrbringens, der Inbetriebnahme oder — bei einem Lieferanten — des \
  Bereitstellens auf dem Markt noch nicht bestanden hat oder dass diese Fehlerhaftigkeit erst nach \
  dem betreffenden Zeitpunkt entstanden ist;"

def art11_1_d : Zitat := zitat "32024L2853" "Art. 11 Abs. 1 Buchst. d"
  "dass die Fehlerhaftigkeit, die den Schaden verursacht hat, darauf zurückzuführen ist, dass das \
  Produkt rechtlichen Anforderungen entspricht;"

def art11_1_e : Zitat := zitat "32024L2853" "Art. 11 Abs. 1 Buchst. e"
  "dass die Fehlerhaftigkeit nach dem objektiven Stand der Wissenschaft und Technik zum Zeitpunkt \
  des Inverkehrbringens oder der Inbetriebnahme des Produkts oder in dem Zeitraum, in dem sich das \
  Produkt unter der Kontrolle des Herstellers befand, nicht erkannt werden konnte;"

def art11_1_f : Zitat := zitat "32024L2853" "Art. 11 Abs. 1 Buchst. f"
  "als Hersteller einer fehlerhaften Komponente nach Artikel 8 Absatz 1 Unterabsatz 1 Buchstabe b, \
  dass die Fehlerhaftigkeit des Produkts, in das diese Komponente integriert wurde, auf die \
  Gestaltung dieses Produkts oder auf die Anweisungen des Herstellers dieses Produkts an den \
  Hersteller dieser Komponente zurückgeht;"

def art11_1_g : Zitat := zitat "32024L2853" "Art. 11 Abs. 1 Buchst. g"
  "im Falle einer Person, die ein Produkt gemäß Artikel 8 Absatz 2 verändert, dass die \
  Fehlerhaftigkeit, die den Schaden verursacht hat, mit einem Teil des Produkts zusammenhängt, der \
  von der Änderung nicht betroffen ist."

def art11_2 : Zitat := zitat "32024L2853" "Art. 11 Abs. 2"
  "Abweichend von Absatz 1 Buchstabe c wird ein Wirtschaftsakteur nicht von der Haftung befreit, \
  wenn die Fehlerhaftigkeit eines Produkts auf eine der folgenden Ursachen zurückzuführen ist, \
  sofern sie der Kontrolle des Herstellers unterliegt: a) einen verbundenen Dienst, b) Software, \
  einschließlich Software-Updates oder -Upgrades, c) ein Fehlen von Software-Updates oder \
  -Upgrades, die zur Aufrechterhaltung der Sicherheit erforderlich sind, d) eine wesentliche \
  Änderung des Produkts."

def art15_unabdingbarkeit : Zitat := zitat "32024L2853" "Art. 15"
  "Die Mitgliedstaaten stellen sicher, dass die Haftung eines Wirtschaftsakteurs nach dieser \
  Richtlinie gegenüber der geschädigten Person nicht durch eine vertragliche Bestimmung oder durch \
  nationales Recht beschränkt oder ausgeschlossen wird."

def art16_1 : Zitat := zitat "32024L2853" "Art. 16 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass für die Einleitung von Verfahren zur Geltendmachung \
  von Schadensersatzansprüchen, die in den Anwendungsbereich dieser Richtlinie fallen, eine \
  Verjährungsfrist von drei Jahren gilt. Die Verjährungsfrist läuft ab dem Tag, an dem die \
  geschädigte Person Kenntnis von allem Folgendem erlangt hat oder vernünftigerweise hätte \
  erlangen müssen: a) dem Schaden, b) der Fehlerhaftigkeit, c) der Identität des betreffenden \
  Wirtschaftsakteurs, der gemäß Artikel 8 für diesen Schaden haftbar gemacht werden kann."

def art16_2 : Zitat := zitat "32024L2853" "Art. 16 Abs. 2"
  "Nationales Recht über die Hemmung oder Unterbrechung der in Absatz 1 genannten Verjährung wird \
  durch diese Richtlinie nicht berührt."

def art17_1 : Zitat := zitat "32024L2853" "Art. 17 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass eine geschädigte Person nach Ablauf von zehn Jahren \
  keinen Anspruch auf Schadensersatz gemäß dieser Richtlinie mehr hat, es sei denn, diese \
  geschädigte Person hat in der Zwischenzeit ein Verfahren gegen einen Wirtschaftsakteur \
  eingeleitet, der nach Artikel 8 haftbar gemacht werden kann. Diese Frist beginnt a) mit dem \
  Datum, an dem das fehlerhafte Produkt, das den Schaden verursacht hat, in Verkehr gebracht oder \
  in Betrieb genommen wurde, oder b) im Falle eines wesentlich veränderten Produkts mit dem Datum, \
  an dem dieses Produkt nach seiner wesentlichen Änderung auf dem Markt bereitgestellt oder in \
  Betrieb genommen wurde."

def art17_2 : Zitat := zitat "32024L2853" "Art. 17 Abs. 2"
  "Wenn eine geschädigte Person aufgrund der Latenzzeit einer Körperverletzung nicht in der Lage \
  war, innerhalb von zehn Jahren nach den Daten in Absatz 1 ein Verfahren einzuleiten, so hat die \
  geschädigte Person abweichend von Absatz 1 nach Ablauf von 25 Jahren keinen Anspruch mehr auf \
  Schadensersatz gemäß dieser Richtlinie, es sei denn, diese geschädigte Person hat in der \
  Zwischenzeit ein Verfahren gegen einen Wirtschaftsakteur eingeleitet, der nach Artikel 8 haftbar \
  gemacht werden kann."

def art18_1 : Zitat := zitat "32024L2853" "Art. 18 Abs. 1"
  "Abweichend von Artikel 11 Absatz 1 Buchstabe e können die Mitgliedstaaten in ihren \
  Rechtsordnungen bestehende Maßnahmen beibehalten, wonach ein Wirtschaftsakteur auch dann haftbar \
  ist, wenn er beweist, dass die Fehlerhaftigkeit nach dem objektiven Stand der Wissenschaft und \
  Technik zum Zeitpunkt des Inverkehrbringens oder der Inbetriebnahme des Produkts oder in dem \
  Zeitraum, in dem sich das Produkt unter der Kontrolle des Herstellers befand, nicht erkannt \
  werden konnte. Mitgliedstaaten, die gemäß diesem Absatz Maßnahmen beibehalten möchten, teilen \
  der Kommission den Wortlaut der Maßnahmen spätestens 9. Dezember 2026 mit. Die Kommission setzt \
  die anderen Mitgliedstaaten davon in Kenntnis."

def art18_2_3 : Zitat := zitat "32024L2853" "Art. 18 Abs. 2"
  "Abweichend von Artikel 11 Absatz 1 Buchstabe e können die Mitgliedstaaten in ihren \
  Rechtsordnungen Maßnahmen erlassen oder ändern, wonach ein Wirtschaftsakteur auch dann haftbar \
  ist, wenn er beweist, dass die Fehlerhaftigkeit nach dem objektiven Stand der Wissenschaft und \
  Technik zum Zeitpunkt des Inverkehrbringens oder der Inbetriebnahme des Produkts oder in dem \
  Zeitraum, in dem sich das Produkt unter der Kontrolle des Herstellers befand, nicht erkannt \
  werden konnte."

def art18_3 : Zitat := zitat "32024L2853" "Art. 18 Abs. 3"
  "Die Maßnahmen nach Absatz 2 müssen a) auf bestimmte Kategorien von Produkten beschränkt, b) \
  durch Ziele im öffentlichen Interesse gerechtfertigt und c) insofern verhältnismäßig sein, als \
  sie geeignet sind, die Verwirklichung der angestrebten Ziele zu ermöglichen, und nicht über das \
  hinausgehen, was zur Erreichung dieser Ziele erforderlich ist."

def art18_5 : Zitat := zitat "32024L2853" "Art. 18 Abs. 5"
  "Die Kommission kann innerhalb von sechs Monaten nach Erhalt einer Mitteilung gemäß Absatz 4 \
  eine Stellungnahme zum Wortlaut der vorgeschlagenen Maßnahme und zur Begründung dieser Maßnahme \
  abgeben und trägt dabei allen von anderen Mitgliedstaaten eingegangenen Anmerkungen Rechnung. \
  Derjenige Mitgliedstaat, der diese Maßnahme erlassen oder ändern möchte, stellt sie für sechs \
  Monate nach ihrer Bekanntgabe an die Kommission zurück, es sei denn, die Kommission gibt ihre \
  Stellungnahme früher ab."

def erwg51_keine_updatepflicht : Zitat := zitat "32024L2853" "ErwG 51"
  "Eine solche Haftung sollte nicht gelten, wenn die Bereitstellung oder Installation einer \
  solchen Software außerhalb der Kontrolle des Herstellers liegt, z. B. wenn der Eigentümer des \
  Produkts zur Gewährleistung oder Beibehaltung des Sicherheitsniveaus des Produkts bereitgestellte \
  Updates oder Upgrades nicht installiert. Diese Richtlinie sieht keine Verpflichtung zur \
  Bereitstellung von Updates oder Upgrades für ein Produkt vor."

def erwg56_keine_obergrenzen : Zitat := zitat "32024L2853" "ErwG 56"
  "Aus demselben Grund sollte es nicht möglich sein, die Haftung durch Bestimmungen des nationalen \
  Rechts einzuschränken oder auszuschließen, z. B. durch die Festlegung finanzieller Obergrenzen \
  für die Haftung eines Wirtschaftsakteurs."

def erwg58_update_ausschlussfrist : Zitat := zitat "32024L2853" "ErwG 58"
  "Updates oder Upgrades, die keine wesentliche Änderung des Produkts darstellen, sollten sich \
  nicht auf die für das Originalprodukt geltende Ausschlussfrist auswirken."

/-! ## 1. Haftungsbefreiungsgründe (Art. 11) und Entwicklungsrisiko-Abweichung (Art. 18) -/

/-- Ursache der Fehlerhaftigkeit nach Inverkehrbringen für die Rückausnahme des Art. 11 Abs. 2. -/
inductive UrsacheArt11Abs2 where
  | keine
  | verbundenerDienst
  | softwareOderUpdate
  | fehlendesSicherheitsUpdate
  | wesentlicheAenderung
deriving DecidableEq, Repr

/-- Mitgliedstaatliche Abweichung vom Entwicklungsrisiko-Haftungsausschluss (Art. 18). -/
inductive EntwicklungsrisikoOptOut where
  /-- Kein mitgliedstaatlicher Ausschluss des Entwicklungsrisiko-Einwands. -/
  | keinOptOut
  /-- Art. 18 Abs. 1: Beibehaltung einer bestehenden nationalen Maßnahme mit Mitteilungsdatum an
      die Kommission (spätestens 9. Dezember 2026). -/
  | bestehendeMassnahmeBeibehalten (mitteilungsDatum : DatumZahl)
  /-- Art. 18 Abs. 2–5: Neue oder geänderte nationale Maßnahme für bestimmte Produktkategorien. -/
  | neueMassnahme
      (produktKategorieErfasst : Bool)
      (oeffentlichesInteresseUndVerhaeltnismaessig : Option Bool)
      (monateSeitMitteilung : Nat)
      (fruehereStellungnahmeKommission : Bool)
deriving DecidableEq, Repr

/-- Prüft, ob die 6-Monats-Stillhaltefrist des Art. 18 Abs. 5 abgelaufen oder durch eine frühere
    Stellungnahme der Kommission beendet ist. -/
def stillhaltefristArt18Abs5Erfuellt (monateSeitMitteilung : Nat)
    (fruehereStellungnahmeKommission : Bool) : Bool :=
  fruehereStellungnahmeKommission || monateSeitMitteilung ≥ 6

/-- Prüft, ob ein mitgliedstaatliches Opt-out nach Art. 18 den Entwicklungsrisiko-Einwand des
    Art. 11 Abs. 1 Buchst. e wirksam ausschließt (`.ja` = Opt-out greift, also KEINE Befreiung
    nach Buchst. e; `.nein` = Buchst. e bleibt anwendbar; `.offen` = Rechtsfolge ungeklärt). -/
def entwicklungsrisikoOptOutWirksam : EntwicklungsrisikoOptOut → Ergebnis
  | .keinOptOut => .nein
  | .bestehendeMassnahmeBeibehalten datum =>
    if datum ≤ stichtagProdukthaftung then
      .ja
    else
      -- Art. 18 Abs. 1 UAbs. 2 ordnet bei Fristversäumnis keine ausdrückliche Unwirksamkeit an
      .offen
  | .neueMassnahme kategorie ok monate fruehereStellungnahme =>
    if !kategorie then
      .nein
    else if !stillhaltefristArt18Abs5Erfuellt monate fruehereStellungnahme then
      .nein
    else
      match ok with
      | some true => .ja
      | some false => .nein
      | none => .offen

/-- Sachverhaltslage für die Haftungsbefreiung eines Wirtschaftsakteurs nach Art. 11 Abs. 1–2
    und Art. 18. -/
structure HaftungsbefreiungLage where
  rolle : AkteursRolle
  /-- Art. 11 Abs. 1 Buchst. a (Hersteller oder Importeur): Produkt nicht in Verkehr gebracht
      oder nicht in Betrieb genommen. -/
  nichtInVerkehrGebrachtOderInBetrieb : Bool
  /-- Art. 11 Abs. 1 Buchst. b (Lieferant): Produkt nicht auf dem Markt bereitgestellt. -/
  nichtAufMarktBereitgestellt : Bool
  /-- Art. 11 Abs. 1 Buchst. c: Fehler bestand wahrscheinlich noch nicht beim maßgeblichen
      Zeitpunkt bzw. entstand erst danach. -/
  fehlerErstNachZeitpunktEntstanden : Bool
  /-- Art. 11 Abs. 2: Liegt eine der vier Ursachen für den späteren Fehler vor? -/
  ursacheNachInverkehrbringen : UrsacheArt11Abs2
  /-- Art. 11 Abs. 2: Unterliegt die Ursache der Kontrolle des Herstellers (Art. 4 Nr. 5)? -/
  ursacheUnterHerstellerkontrolle : Bool
  /-- Art. 11 Abs. 1 Buchst. d: Fehlerhaftigkeit beruht darauf, dass das Produkt zwingenden
      rechtlichen Anforderungen entspricht. -/
  fehlerFolgeRechtlicherAnforderungen : Bool
  /-- Art. 11 Abs. 1 Buchst. e: Fehlerhaftigkeit war nach objektivem Stand von Wissenschaft und
      Technik beim Inverkehrbringen bzw. während der Herstellerkontrolle nicht erkennbar. -/
  entwicklungsrisikoNichtErkennbar : Bool
  /-- Art. 18: Etwaige nationale Abweichung vom Entwicklungsrisiko-Haftungsausschluss. -/
  mitgliedstaatOptOut : EntwicklungsrisikoOptOut
  /-- Art. 11 Abs. 1 Buchst. f (nur Komponentenhersteller nach Art. 8 Abs. 1 UAbs. 1 Buchst. b):
      Fehler geht auf Gestaltung des Endprodukts oder Anweisungen des Endproduktherstellers
      zurück. -/
  komponenteFolgeGestaltungOderAnweisung : Bool
  /-- Art. 11 Abs. 1 Buchst. g (nur wesentlich verändernder Akteur nach Art. 8 Abs. 2):
      Fehler hängt mit einem von der Änderung nicht betroffenen Produktteil zusammen. -/
  fehlerNichtVonAenderungBetroffen : Bool
deriving DecidableEq, Repr

/-- Prüft die Haftungsbefreiung nach Art. 11 Abs. 1 Buchst. c unter Berücksichtigung der
    zwingenden Rückausnahme des Art. 11 Abs. 2. -/
def befreiungNachArt11Abs1BuchstC (l : HaftungsbefreiungLage) : Bool :=
  let rueckausnahmeGreift : Bool :=
    l.ursacheNachInverkehrbringen != .keine && l.ursacheUnterHerstellerkontrolle
  l.fehlerErstNachZeitpunktEntstanden && !rueckausnahmeGreift

/-- Prüft die Haftungsbefreiung wegen Entwicklungsrisikos nach Art. 11 Abs. 1 Buchst. e unter
    Vorbehalt einer mitgliedstaatlichen Abweichung nach Art. 18. -/
def befreiungNachEntwicklungsrisiko (l : HaftungsbefreiungLage) : Ergebnis :=
  if !l.entwicklungsrisikoNichtErkennbar then
    .nein
  else
    match entwicklungsrisikoOptOutWirksam l.mitgliedstaatOptOut with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen

/-- Gesamtprüfung der Haftungsbefreiung nach Art. 11 Abs. 1–2 und Art. 18:
    * `.ja`: Wirtschaftsakteur ist nach mindestens einem wirksamen Befreiungsgrund entlastet.
    * `.nein`: kein Befreiungsgrund greift (einschließlich Sperre nach Art. 11 Abs. 2 oder
      wirksamem Art.-18-Opt-out).
    * `.offen`: einziger in Betracht kommender Grund ist Art. 11 Abs. 1 Buchst. e bei ungeklärter
      Wirksamkeit eines nationalen Opt-outs nach Art. 18. -/
def haftungsbefreiungArt11 (l : HaftungsbefreiungLage) : Ergebnis :=
  let grundA : Bool :=
    (l.rolle == .hersteller || l.rolle == .importeur) && l.nichtInVerkehrGebrachtOderInBetrieb
  let grundB : Bool :=
    l.rolle == .lieferant && l.nichtAufMarktBereitgestellt
  let grundC : Bool := befreiungNachArt11Abs1BuchstC l
  let grundD : Bool := l.fehlerFolgeRechtlicherAnforderungen
  let grundF : Bool :=
    l.rolle == .komponentenHersteller && l.komponenteFolgeGestaltungOderAnweisung
  let grundG : Bool :=
    l.rolle == .wesentlichVeraendernder && l.fehlerNichtVonAenderungBetroffen
  if grundA || grundB || grundC || grundD || grundF || grundG then
    .ja
  else
    befreiungNachEntwicklungsrisiko l

/-! ## 2. Verbot vertraglicher und nationalrechtlicher Haftungsbeschränkung (Art. 15) -/

/-- Kontext einer versuchten Haftungsbeschränkung oder -freizeichnung. -/
inductive BeschraenkungsArt where
  /-- Vertragliche Klausel zur Beschränkung oder zum Ausschluss gegenüber der geschädigten Person
      (Art. 15). -/
  | vertragGegenueberGeschaedigtem
  /-- Nationalrechtliche Beschränkung oder Haftungshöchstgrenze gegenüber der geschädigten Person
      (Art. 15 i. V. m. ErwG 56). -/
  | nationalesRechtOderObergrenzeGegenueberGeschaedigtem
  /-- Vertraglicher Rückgriffsverzicht im B2B-Innenverhältnis zugunsten eines Kleinst- oder
      Kleinunternehmens als Softwarekomponenten-Hersteller (Art. 12 Abs. 2, berührt Haftung
      gegenüber dem Geschädigten nicht). -/
  | b2bRueckgriffsverzichtKmuSoftware (kmuStatusInklVerbund : Option Bool)
deriving DecidableEq, Repr

/-- Prüft nach Art. 15 und Art. 12 Abs. 2, ob die jeweilige Haftungsbeschränkung zulässig ist. -/
def haftungsbeschraenkungZulaessig : BeschraenkungsArt → Ergebnis
  | .vertragGegenueberGeschaedigtem => .nein
  | .nationalesRechtOderObergrenzeGegenueberGeschaedigtem => .nein
  | .b2bRueckgriffsverzichtKmuSoftware (some true) => .ja
  | .b2bRueckgriffsverzichtKmuSoftware (some false) => .nein
  | .b2bRueckgriffsverzichtKmuSoftware none => .offen

/-! ## 3. Verjährungsfrist (Art. 16) und Ausschlussfristen (Art. 17) -/

/-- Exakt verstrichene Zeitspanne in vollen Jahren plus zusätzlichen Tagen (`zusatzTage > 0`
    bedeutet Überschreitung der vollen Jahreszahl). Ermöglicht exakte beidseitige Grenzsätze an
    3, 10 und 25 Jahren (z. B. `⟨10, 0⟩` vs. `⟨10, 1⟩` sowie `⟨9, 0⟩` vs. `⟨11, 0⟩`). -/
structure JahresDauer where
  volleJahre : Nat
  zusatzTage : Nat := 0
deriving DecidableEq, Repr

/-- Prüft, ob eine gesetzliche Jahresfrist (`grenzeJahre`) vollständig abgelaufen ist
    („nach Ablauf von n Jahren“: ab `n` Jahren + 1 Tag oder `> n` vollen Jahren). -/
def JahresDauer.abgelaufen (d : JahresDauer) (grenzeJahre : Nat) : Bool :=
  d.volleJahre > grenzeJahre || (d.volleJahre == grenzeJahre && d.zusatzTage > 0)

/-- Sachverhaltslage für die 3-Jahres-Verjährungsfrist des Art. 16 Abs. 1 und 2. -/
structure VerjaehrungLageArt16 where
  /-- Art. 16 Abs. 1 Buchst. a: Kenntnis oder vernünftigerweise Kennenmüssen des Schadens. -/
  kenntnisSchaden : Option Bool
  /-- Art. 16 Abs. 1 Buchst. b: Kenntnis oder vernünftigerweise Kennenmüssen der Fehlerhaftigkeit. -/
  kenntnisFehlerhaftigkeit : Option Bool
  /-- Art. 16 Abs. 1 Buchst. c: Kenntnis oder vernünftigerweise Kennenmüssen der Identität des
      nach Art. 8 haftbaren Wirtschaftsakteurs. -/
  kenntnisIdentitaetWirtschaftsakteur : Option Bool
  /-- Verstrichene Dauer seit dem Tag, an dem alle drei Kenntniselemente vorlagen. -/
  dauerSeitVollstaendigerKenntnis : JahresDauer
  /-- Art. 16 Abs. 2: Greift nationales Recht über Hemmung oder Unterbrechung der Verjährung
      zugunsten der geschädigten Person ein? (`none` → `.offen`, wenn Frist sonst abgelaufen wäre). -/
  hemmungOderUnterbrechungNational : Option Bool
deriving DecidableEq, Repr

/-- Prüft nach Art. 16 Abs. 1 und 2, ob der Schadensersatzanspruch verjährt ist. -/
def anspruchNachArt16Verjaehrt (v : VerjaehrungLageArt16) : Ergebnis :=
  let kenntnisKomplett : Ergebnis :=
    ergebnisUnd (optionZuErgebnis v.kenntnisSchaden)
      (ergebnisUnd (optionZuErgebnis v.kenntnisFehlerhaftigkeit)
        (optionZuErgebnis v.kenntnisIdentitaetWirtschaftsakteur))
  match kenntnisKomplett with
  | .nein => .nein
  | .offen =>
    if !v.dauerSeitVollstaendigerKenntnis.abgelaufen 3 then .nein else .offen
  | .ja =>
    if !v.dauerSeitVollstaendigerKenntnis.abgelaufen 3 then
      .nein
    else
      match v.hemmungOderUnterbrechungNational with
      | some true => .nein
      | some false => .ja
      | none => .offen

/-- Anlass für den Beginn der Ausschlussfrist nach Art. 17 Abs. 1 und ErwG 58. -/
inductive FristbeginnAnlassArt17 where
  /-- Art. 17 Abs. 1 Buchst. a: erstmaliges Inverkehrbringen oder Inbetriebnahme des Produkts. -/
  | inverkehrbringenOderInbetriebnahme
  /-- Art. 17 Abs. 1 Buchst. b: Bereitstellung oder Inbetriebnahme nach wesentlicher Änderung
      (startet eine neue Ausschlussfrist). -/
  | nachWesentlicherAenderung
  /-- ErwG 58: nicht-wesentliches Software-Update oder -Upgrade. -/
  | nichtWesentlichesSoftwareUpdate
deriving DecidableEq, Repr

/-- Lesarten zur Wirkung eines nicht-wesentlichen Software-Updates auf die 10-Jahres-Ausschlussfrist:
    * `produktBezogenErwG58`: Ein nicht-wesentliches Update startet keine neue Ausschlussfrist für
      das Originalprodukt (ErwG 58 Satz 2).
    * `updateAlsEigenstaendigesProdukt`: Das fehlerhafte Software-Update gilt selbst als
      eigenständiges Produkt i. S. v. Art. 4 Nr. 1 mit eigener 10-Jahres-Frist ab seiner
      Bereitstellung. -/
inductive LesartUpdateAusschlussfrist where
  | produktBezogenErwG58
  | updateAlsEigenstaendigesProdukt
deriving DecidableEq, Repr

/-- Bestimmt, ob der jeweilige Anlass eine neue 10- bzw. 25-Jahres-Ausschlussfrist nach Art. 17
    Abs. 1 in Gang setzt. -/
def startetNeueAusschlussfrist (l : LesartUpdateAusschlussfrist) :
    FristbeginnAnlassArt17 → Bool
  | .inverkehrbringenOderInbetriebnahme => true
  | .nachWesentlicherAenderung => true
  | .nichtWesentlichesSoftwareUpdate =>
    match l with
    | .produktBezogenErwG58 => false
    | .updateAlsEigenstaendigesProdukt => true

/-- Sachverhaltslage für die 10- bzw. 25-Jahres-Ausschlussfrist des Art. 17 Abs. 1 und 2. -/
structure AusschlussfristLageArt17 where
  /-- Dauer seit dem maßgeblichen Fristbeginn nach Art. 17 Abs. 1 Buchst. a oder b. -/
  dauerSeitFristbeginn : JahresDauer
  /-- Hat die geschädigte Person in der Zwischenzeit ein Verfahren gegen einen nach Art. 8
      haftbaren Wirtschaftsakteur eingeleitet? -/
  verfahrenInZwischenzeitEingeleitet : Bool
  /-- Handelt es sich um eine Körperverletzung (nur diese eröffnet Art. 17 Abs. 2)? -/
  istKoerperverletzung : Bool
  /-- Art. 17 Abs. 2: War die geschädigte Person aufgrund der Latenzzeit der Körperverletzung
      nicht in der Lage, innerhalb von zehn Jahren nach den Daten in Abs. 1 ein Verfahren
      einzuleiten? (`none` → `.offen` im Fenster zwischen 10 und 25 Jahren). -/
  wegenLatenzNichtInnerhalb10JahrenMoeglich : Option Bool
deriving DecidableEq, Repr

/-- Prüft nach Art. 17 Abs. 1 und 2, ob der Schadensersatzanspruch durch Ablauf der
    10- bzw. 25-Jahres-Ausschlussfrist erloschen ist. -/
def anspruchNachArt17Erloschen (a : AusschlussfristLageArt17) : Ergebnis :=
  if a.verfahrenInZwischenzeitEingeleitet then
    .nein
  else if !a.dauerSeitFristbeginn.abgelaufen 10 then
    .nein
  else if !a.istKoerperverletzung then
    -- Sach- und Datenschäden unterliegen ausnahmslos der 10-Jahres-Frist
    .ja
  else
    match a.wegenLatenzNichtInnerhalb10JahrenMoeglich with
    | some false => .ja
    | none =>
      if a.dauerSeitFristbeginn.abgelaufen 25 then .ja else .offen
    | some true =>
      if a.dauerSeitFristbeginn.abgelaufen 25 then .ja else .nein

/-- Kombinierte Fristprüfung nach Art. 16 und Art. 17: Der Anspruch ist noch fristgerecht
    durchsetzbar (`.ja`), wenn er weder nach Art. 16 verjährt noch nach Art. 17 erloschen ist. -/
def anspruchFristgerechtDurchsetzbar (v : VerjaehrungLageArt16) (a : AusschlussfristLageArt17) :
    Ergebnis :=
  match anspruchNachArt16Verjaehrt v, anspruchNachArt17Erloschen a with
  | .ja, _ => .nein
  | _, .ja => .nein
  | .nein, .nein => .ja
  | _, _ => .offen

/-! ## Beweise, Grenzfälle und Struktursätze -/

/-- Basis-Entlastungslage eines Herstellers ohne Befreiungsgrund. -/
private def basisBefreiungHersteller : HaftungsbefreiungLage where
  rolle := .hersteller
  nichtInVerkehrGebrachtOderInBetrieb := false
  nichtAufMarktBereitgestellt := false
  fehlerErstNachZeitpunktEntstanden := false
  ursacheNachInverkehrbringen := .keine
  ursacheUnterHerstellerkontrolle := false
  fehlerFolgeRechtlicherAnforderungen := false
  entwicklungsrisikoNichtErkennbar := false
  mitgliedstaatOptOut := .keinOptOut
  komponenteFolgeGestaltungOderAnweisung := false
  fehlerNichtVonAenderungBetroffen := false

/-- Struktursatz zur Rückausnahme des Art. 11 Abs. 2: Beruht die Fehlerhaftigkeit auf einem
    verbundenen Dienst, Software/Updates, fehlenden Sicherheits-Updates oder einer wesentlichen
    Änderung unter Kontrolle des Herstellers, ist die Haftungsbefreiung nach Art. 11 Abs. 1
    Buchst. c ausnahmslos gesperrt (`false`). -/
theorem art11_2_rueckausnahme_sperrt_buchst_c (l : HaftungsbefreiungLage)
    (hUrsache : l.ursacheNachInverkehrbringen ≠ .keine)
    (hKontrolle : l.ursacheUnterHerstellerkontrolle = true) :
    befreiungNachArt11Abs1BuchstC l = false := by
  unfold befreiungNachArt11Abs1BuchstC
  cases hu : l.ursacheNachInverkehrbringen with
  | keine => exact absurd hu hUrsache
  | verbundenerDienst => simp [hKontrolle]
  | softwareOderUpdate => simp [hKontrolle]
  | fehlendesSicherheitsUpdate => simp [hKontrolle]
  | wesentlicheAenderung => simp [hKontrolle]

/-- B1-Befundkandidat (Begrenzte Reichweite der Software-Rückausnahme in Art. 11 Abs. 2):
    Art. 11 Abs. 2 gilt ausdrücklich nur „Abweichend von Absatz 1 Buchstabe c“, nicht aber
    abweichend von Absatz 1 Buchstabe e (Entwicklungsrisiko). War eine Software- oder
    KI-Fehlerhaftigkeit nach dem objektiven Stand der Wissenschaft und Technik während des gesamten
    Kontrollzeitraums nicht erkennbar und besteht kein nationales Art.-18-Opt-out, greift die
    Haftungsbefreiung nach Buchst. e trotz Art. 11 Abs. 2 weiterhin (`.ja`). Zugleich schließt ein
    wirksames mitgliedstaatliches Opt-out nach Art. 18 Abs. 1 oder 2 denselben Einwand aus
    (`.nein`) — trotz Vollharmonisierung in Art. 3. -/
theorem art11_2_vs_buchst_e_und_art18_divergenz :
    let kiSoftwareFall : HaftungsbefreiungLage := {
      basisBefreiungHersteller with
      fehlerErstNachZeitpunktEntstanden := true
      ursacheNachInverkehrbringen := .softwareOderUpdate
      ursacheUnterHerstellerkontrolle := true
      entwicklungsrisikoNichtErkennbar := true
    }
    -- Buchst. c ist durch Art. 11 Abs. 2 gesperrt
    befreiungNachArt11Abs1BuchstC kiSoftwareFall = false ∧
    -- Ohne Art.-18-Opt-out greift jedoch Buchst. e (Entwicklungsrisiko) weiterhin
    haftungsbefreiungArt11 kiSoftwareFall = .ja ∧
    -- Mit rechtzeitig mitgeteiltem bestehendem Opt-out (Art. 18 Abs. 1) entfällt die Befreiung
    haftungsbefreiungArt11
      { kiSoftwareFall with mitgliedstaatOptOut := .bestehendeMassnahmeBeibehalten 20261209 } = .nein ∧
    -- Bei verspäteter Mitteilung (20261210) ist die Rechtsfolge offen
    haftungsbefreiungArt11
      { kiSoftwareFall with mitgliedstaatOptOut := .bestehendeMassnahmeBeibehalten 20261210 } = .offen ∧
    -- Neues Opt-out nach Art. 18 Abs. 2–5: beidseitige 6-Monats-Stillhaltefrist (5 vs. 6 Monate)
    haftungsbefreiungArt11
      { kiSoftwareFall with
        mitgliedstaatOptOut := .neueMassnahme true (some true) 5 false } = .ja ∧
    haftungsbefreiungArt11
      { kiSoftwareFall with
        mitgliedstaatOptOut := .neueMassnahme true (some true) 6 false } = .nein ∧
    -- Frühere Stellungnahme der Kommission verkürzt die Stillhaltefrist (Art. 18 Abs. 5)
    haftungsbefreiungArt11
      { kiSoftwareFall with
        mitgliedstaatOptOut := .neueMassnahme true (some true) 2 true } = .nein ∧
    -- Ungeklärte Verhältnismäßigkeit nach Art. 18 Abs. 3 Buchst. c → offen
    haftungsbefreiungArt11
      { kiSoftwareFall with
        mitgliedstaatOptOut := .neueMassnahme true none 6 false } = .offen := by
  decide

/-- Art. 11 Abs. 1 und 2: Positiv- und Negativbeispiele für alle sieben Befreiungsgründe sowie
    Gegenprobe zur fehlenden Herstellerkontrolle (ErwG 51: Nutzer installiert bereitgestelltes
    Sicherheitsupdate nicht). -/
theorem art11_alle_befreiungsgruende_und_gegenproben :
    -- Buchst. a: Hersteller/Importeur vs. Lieferant
    haftungsbefreiungArt11
      { basisBefreiungHersteller with nichtInVerkehrGebrachtOderInBetrieb := true } = .ja ∧
    haftungsbefreiungArt11
      { basisBefreiungHersteller with
        rolle := .lieferant
        nichtInVerkehrGebrachtOderInBetrieb := true } = .nein ∧
    -- Buchst. b: Lieferant
    haftungsbefreiungArt11
      { basisBefreiungHersteller with
        rolle := .lieferant
        nichtAufMarktBereitgestellt := true } = .ja ∧
    -- Buchst. c ohne Rückausnahme → befreit
    haftungsbefreiungArt11
      { basisBefreiungHersteller with fehlerErstNachZeitpunktEntstanden := true } = .ja ∧
    -- Art. 11 Abs. 2 Buchst. c (fehlendes Sicherheitsupdate): unter Kontrolle → nicht befreit;
    -- außerhalb Kontrolle (ErwG 51) → befreit
    haftungsbefreiungArt11
      { basisBefreiungHersteller with
        fehlerErstNachZeitpunktEntstanden := true
        ursacheNachInverkehrbringen := .fehlendesSicherheitsUpdate
        ursacheUnterHerstellerkontrolle := true } = .nein ∧
    haftungsbefreiungArt11
      { basisBefreiungHersteller with
        fehlerErstNachZeitpunktEntstanden := true
        ursacheNachInverkehrbringen := .fehlendesSicherheitsUpdate
        ursacheUnterHerstellerkontrolle := false } = .ja ∧
    -- Buchst. d: zwingende rechtliche Anforderungen
    haftungsbefreiungArt11
      { basisBefreiungHersteller with fehlerFolgeRechtlicherAnforderungen := true } = .ja ∧
    -- Buchst. f: nur Komponentenhersteller
    haftungsbefreiungArt11
      { basisBefreiungHersteller with
        rolle := .komponentenHersteller
        komponenteFolgeGestaltungOderAnweisung := true } = .ja ∧
    haftungsbefreiungArt11
      { basisBefreiungHersteller with
        komponenteFolgeGestaltungOderAnweisung := true } = .nein ∧
    -- Buchst. g: nur wesentlich verändernder Akteur
    haftungsbefreiungArt11
      { basisBefreiungHersteller with
        rolle := .wesentlichVeraendernder
        fehlerNichtVonAenderungBetroffen := true } = .ja ∧
    haftungsbefreiungArt11
      { basisBefreiungHersteller with
        fehlerNichtVonAenderungBetroffen := true } = .nein := by
  decide

/-- Art. 15 vs. Art. 12 Abs. 2: Vertragliche und nationalrechtliche Haftungsbeschränkungen
    gegenüber der geschädigten Person sind stets unzulässig; der B2B-Rückgriffsverzicht zugunsten
    von Kleinst- und Kleinunternehmen im Softwarebereich ist zulässig. -/
theorem art15_unabdingbarkeit_und_b2b_grenze :
    haftungsbeschraenkungZulaessig .vertragGegenueberGeschaedigtem = .nein ∧
    haftungsbeschraenkungZulaessig .nationalesRechtOderObergrenzeGegenueberGeschaedigtem = .nein ∧
    haftungsbeschraenkungZulaessig (.b2bRueckgriffsverzichtKmuSoftware (some true)) = .ja ∧
    haftungsbeschraenkungZulaessig (.b2bRueckgriffsverzichtKmuSoftware (some false)) = .nein ∧
    haftungsbeschraenkungZulaessig (.b2bRueckgriffsverzichtKmuSoftware none) = .offen := by
  decide

/-- Art. 16: Beidseitige 3-Jahres-Verjährungsgrenzen (`⟨2, 0⟩`, `⟨3, 0⟩` vs. `⟨3, 1⟩`, `⟨4, 0⟩`),
    kumulatives Kenntniserfordernis aller drei Buchstaben (a–c) sowie Hemmung/Unterbrechung nach
    nationalem Recht (Abs. 2). -/
theorem art16_verjaehrung_dreijahres_grenzen :
    let vollKenntnis (d : JahresDauer) (hemmung : Option Bool) : VerjaehrungLageArt16 := {
      kenntnisSchaden := some true
      kenntnisFehlerhaftigkeit := some true
      kenntnisIdentitaetWirtschaftsakteur := some true
      dauerSeitVollstaendigerKenntnis := d
      hemmungOderUnterbrechungNational := hemmung
    }
    -- Beidseitige Jahres- und Tagesgrenzen bei 3 Jahren
    anspruchNachArt16Verjaehrt (vollKenntnis ⟨2, 0⟩ (some false)) = .nein ∧
    anspruchNachArt16Verjaehrt (vollKenntnis ⟨3, 0⟩ (some false)) = .nein ∧
    anspruchNachArt16Verjaehrt (vollKenntnis ⟨3, 1⟩ (some false)) = .ja ∧
    anspruchNachArt16Verjaehrt (vollKenntnis ⟨4, 0⟩ (some false)) = .ja ∧
    -- Fehlt auch nur eines der drei Kenntniselemente (z. B. Identität des Akteurs), läuft die
    -- Verjährung nicht ab
    anspruchNachArt16Verjaehrt
      { vollKenntnis ⟨5, 0⟩ (some false) with kenntnisIdentitaetWirtschaftsakteur := some false } = .nein ∧
    anspruchNachArt16Verjaehrt
      { vollKenntnis ⟨5, 0⟩ (some false) with kenntnisFehlerhaftigkeit := none } = .offen ∧
    -- Nationale Hemmung/Unterbrechung (Art. 16 Abs. 2)
    anspruchNachArt16Verjaehrt (vollKenntnis ⟨4, 0⟩ (some true)) = .nein ∧
    anspruchNachArt16Verjaehrt (vollKenntnis ⟨4, 0⟩ none) = .offen := by
  decide

/-- Art. 17 Abs. 1 und 2: Beidseitige Grenzsätze an 10 Jahren (`⟨9, 0⟩`, `⟨10, 0⟩` vs. `⟨10, 1⟩`,
    `⟨11, 0⟩`) und 25 Jahren (`⟨24, 0⟩`, `⟨25, 0⟩` vs. `⟨25, 1⟩`, `⟨26, 0⟩`), Verfahrenseinleitung,
    Ausschluss von Sach- und Datenschäden von der 25-Jahres-Verlängerung sowie Lesartenvergleich
    zu nicht-wesentlichen Software-Updates (ErwG 58 vs. Art. 4 Nr. 1). -/
theorem art17_ausschlussfrist_10_und_25_jahres_grenzen :
    -- 10-Jahres-Regelgrenze für Sachschäden (nie 25 Jahre)
    anspruchNachArt17Erloschen ⟨⟨9, 0⟩, false, false, some true⟩ = .nein ∧
    anspruchNachArt17Erloschen ⟨⟨10, 0⟩, false, false, some true⟩ = .nein ∧
    anspruchNachArt17Erloschen ⟨⟨10, 1⟩, false, false, some true⟩ = .ja ∧
    anspruchNachArt17Erloschen ⟨⟨11, 0⟩, false, false, some true⟩ = .ja ∧
    -- 25-Jahres-Verlängerung bei latenter Körperverletzung
    anspruchNachArt17Erloschen ⟨⟨10, 1⟩, false, true, some true⟩ = .nein ∧
    anspruchNachArt17Erloschen ⟨⟨24, 0⟩, false, true, some true⟩ = .nein ∧
    anspruchNachArt17Erloschen ⟨⟨25, 0⟩, false, true, some true⟩ = .nein ∧
    anspruchNachArt17Erloschen ⟨⟨25, 1⟩, false, true, some true⟩ = .ja ∧
    anspruchNachArt17Erloschen ⟨⟨26, 0⟩, false, true, some true⟩ = .ja ∧
    -- Ungeklärte Latenz-Unmöglichkeit zwischen Jahr 10 und 25 → offen; ab Jahr 25+1 stets erloschen
    anspruchNachArt17Erloschen ⟨⟨15, 0⟩, false, true, none⟩ = .offen ∧
    anspruchNachArt17Erloschen ⟨⟨25, 1⟩, false, true, none⟩ = .ja ∧
    -- Rechtzeitige Verfahrenseinleitung wahrt den Anspruch auch über 10 und 25 Jahre hinaus
    anspruchNachArt17Erloschen ⟨⟨12, 0⟩, true, false, some false⟩ = .nein ∧
    anspruchNachArt17Erloschen ⟨⟨30, 0⟩, true, true, some true⟩ = .nein ∧
    -- Wesentliche Änderung startet stets eine neue Frist; nicht-wesentliches Update je nach Lesart
    startetNeueAusschlussfrist .produktBezogenErwG58 .nachWesentlicherAenderung = true ∧
    startetNeueAusschlussfrist .produktBezogenErwG58 .nichtWesentlichesSoftwareUpdate = false ∧
    startetNeueAusschlussfrist .updateAlsEigenstaendigesProdukt .nichtWesentlichesSoftwareUpdate = true := by
  decide

/-- B1-Befundkandidat (10-Jahres-Latenz-Cliff in Art. 17 Abs. 2 i. V. m. Art. 16 Abs. 1):
    Manifestiert sich eine langsame Körperverletzung kurz vor Ablauf von 10 Jahren (z. B. nach
    9 Jahren und 11 Monaten), war die geschädigte Person grundsätzlich noch innerhalb der
    10-Jahres-Frist zur Verfahrenseinleitung in der Lage (`some false`), sodass Art. 17 Abs. 2
    nicht eingreift: Erhebt sie innerhalb der regulären 3-Jahres-Verjährungsfrist des Art. 16
    (z. B. 2 Monate nach Kenntniserlangung, bei insgesamt `⟨10, 1⟩`) Klage, ist der Anspruch
    erloschen (`.nein`). Manifestieren sich dieselben Symptome dagegen erst nach Ablauf von
    10 Jahren (`some true`), verlängert Art. 17 Abs. 2 die Ausschlussfrist sprunghaft auf 25 Jahre,
    sodass derselbe Anspruch bei `⟨10, 1⟩` voll durchsetzbar bleibt (`.ja`). -/
theorem art17_2_latenz_cliff_vor_vs_nach_10_jahren :
    let verjaehrungOffen2Monate : VerjaehrungLageArt16 := {
      kenntnisSchaden := some true
      kenntnisFehlerhaftigkeit := some true
      kenntnisIdentitaetWirtschaftsakteur := some true
      dauerSeitVollstaendigerKenntnis := ⟨0, 60⟩
      hemmungOderUnterbrechungNational := some false
    }
    -- Fall A: Symptome kurz vor Jahr 10 → Klage innerhalb 10 Jahre möglich → bei ⟨10, 1⟩ erloschen!
    anspruchNachArt16Verjaehrt verjaehrungOffen2Monate = .nein ∧
    anspruchFristgerechtDurchsetzbar verjaehrungOffen2Monate
      ⟨⟨10, 1⟩, false, true, some false⟩ = .nein ∧
    -- Fall B: Symptome erst nach Jahr 10 → Klage innerhalb 10 Jahre unmöglich → bei ⟨10, 1⟩ (und
    -- bis ⟨25, 0⟩) voll durchsetzbar!
    anspruchFristgerechtDurchsetzbar verjaehrungOffen2Monate
      ⟨⟨10, 1⟩, false, true, some true⟩ = .ja ∧
    anspruchFristgerechtDurchsetzbar verjaehrungOffen2Monate
      ⟨⟨25, 0⟩, false, true, some true⟩ = .ja ∧
    anspruchFristgerechtDurchsetzbar verjaehrungOffen2Monate
      ⟨⟨25, 1⟩, false, true, some true⟩ = .nein := by
  decide

end EuLawLean.Produkthaftung
