import EuLawLean.Produkthaftung.HaftungUndBeweislast

/-!
# Produkthaftungsrichtlinie: Haftungsausschluss, Rückausnahme, Unabdingbarkeit und Fristen (Art. 11, 15–18 RL (EU) 2024/2853)

Fassung: Konsolidierte Fassung vom 18. 11. 2024 (`02024L2853-20241118`, inkl. Berichtigung
ABl. L, 2026/90364 vom 7. 5. 2026; Erwägungsgründe aus der Erstfassung ABl. L, 2024/2853 vom
18. 11. 2024, `32024L2853`), Richtlinie (EU) 2024/2853 des Europäischen Parlaments und des Rates
vom 23. Oktober 2024 über die Haftung für fehlerhafte Produkte und zur Aufhebung der Richtlinie
85/374/EWG des Rates.

Modelliert:
* Art. 11 Abs. 1 Buchst. a bis g: sämtliche sieben Haftungsbefreiungsgründe:
  - Buchst. a: kein Inverkehrbringen bzw. keine Inbetriebnahme durch Hersteller (einschließlich
    Komponentenhersteller nach Art. 4 Nr. 10 & 15 sowie wesentlich veränderndem Akteur, der nach
    Art. 8 Abs. 2 „als Hersteller gilt“) oder Importeur;
  - Buchst. b: kein Bereitstellen auf dem Markt durch Lieferanten (bei `.onlinePlattform` liefert
    Buchst. b ehrlich `.offen` wegen der Spannung zwischen analoger Anwendung nach ErwG 38 und
    engem Wortlaut des Art. 8 Abs. 4 / Art. 11 Abs. 1 Buchst. b);
  - Buchst. c: Entstehung des Fehlers erst nach dem maßgeblichen Zeitpunkt;
  - Buchst. d: zwingende rechtliche Anforderungen;
  - Buchst. e: Entwicklungsrisiko nach objektivem Stand von Wissenschaft und Technik zum Zeitpunkt
    des Inverkehrbringens, der Inbetriebnahme *oder in dem gesamten Zeitraum, in dem sich das
    Produkt unter der Kontrolle des Herstellers befand* (ErwG 52);
  - Buchst. f: Gestaltungs- und Anweisungsfehler beim Komponentenhersteller;
  - Buchst. g: fehlende Betroffenheit des geänderten Produktteils beim wesentlich verändernden
    Akteur.
* Art. 11 Abs. 2 Buchst. a bis d i. V. m. ErwG 50 bis 52: Rückausnahme von Art. 11 Abs. 1
  Buchst. c bei unter Kontrolle des Herstellers stehenden verbundenen Diensten, Software
  einschließlich Updates und Upgrades, fehlenden zur Sicherheitserhaltung erforderlichen
  Software-Updates oder -Upgrades sowie wesentlichen Änderungen. Dass Abs. 2 ausdrücklich nur
  Abs. 1 Buchst. c sperrt und nicht Abs. 1 Buchst. e, beruht darauf, dass Buchst. e selbst bereits
  den gesamten Zeitraum unter Herstellerkontrolle erfasst (ErwG 52); der Entwicklungsrisiko-Einwand
  bleibt daher für nicht erkennbare Software- und KI-Fehler während der gesamten Kontrollphase
  grundsätzlich eröffnet, soweit kein mitgliedstaatliches Opt-out nach Art. 18 eingreift.
* Art. 18 Abs. 1 bis 5 i. V. m. Art. 3 und ErwG 59: ausdrücklich unter dem Vorbehalt des Art. 3
  („Sofern diese Richtlinie nichts anderes bestimmt“) stehende mitgliedstaatliche Öffnungsklausel
  zur Abweichung vom Entwicklungsrisiko-Haftungsausschluss:
  - Abs. 1: Beibehaltung *bereits bestehender* nationaler Maßnahmen (prüft ausdrücklich sowohl das
    Vorbestehen als auch die Mitteilung an die Kommission bis spätestens 9. Dezember 2026 — diese
    Mitteilungsfrist ist mit dem 9. 12. 2026 abgelaufen);
  - Abs. 2–5: Einführung oder Änderung neuer Maßnahmen nur für bestimmte Produktkategorien, aus
    Gründen des öffentlichen Interesses, verhältnismäßig und mit 6-Monats-Stillhaltefrist ab
    Kommissionsmitteilung (`MonatsFrist`), sofern die Kommission keine frühere Stellungnahme
    abgibt.
  Im Ergebnis entsteht dadurch ein unionsinternes Haftungsgefälle beim Entwicklungsrisiko
  (insbesondere bei KI- und Softwareprodukten) zwischen Opt-out-Staaten und den übrigen
  Mitgliedstaaten.
* Art. 15 i. V. m. Art. 12 Abs. 2 und ErwG 56: absolutes Verbot vertraglicher und
  nationalrechtlicher Haftungsbeschränkungen oder Haftungshöchstgrenzen gegenüber der geschädigten
  Person bei gleichzeitiger Zulässigkeit des B2B-Rückgriffsverzichts zugunsten von Kleinst- und
  Kleinunternehmen im Softwarekomponenten-Innenverhältnis.
* Art. 16 Abs. 1 und 2: 3-Jahres-Verjährungsfrist ab kumulativer Kenntnis oder Kennenmüssen von
  Schaden, Fehlerhaftigkeit und Identität des nach Art. 8 haftbaren Wirtschaftsakteurs,
  unbeschadet nationalen Rechts über Hemmung und Unterbrechung (ehrlich über `Option Bool`).
* Art. 17 Abs. 1 und 2 i. V. m. ErwG 57 und 58: 10-Jahres-Ausschlussfrist ab Inverkehrbringen,
  Inbetriebnahme oder Bereitstellung nach wesentlicher Änderung sowie 25-Jahres-Verlängerung bei
  Latenzzeit einer Körperverletzung — mit explizitem Lesartenvergleich `LesartLatenz` (`streng` vs.
  `teleologischErwG57`) samt Restzeit-Parameter für Manifestationen kurz vor Ablauf von 10 Jahren.

Lesarten:
* `LesartUpdateAusschlussfrist` zu nicht-wesentlichen Software-Updates nach Ablauf oder kurz vor
  Ablauf der 10-Jahres-Ausschlussfrist: `LesartUpdateAusschlussfrist.produktBezogenErwG58` hält
  entsprechend ErwG 58 Satz 2 an der ursprünglichen 10-Jahres-Frist des Originalprodukts fest;
  `LesartUpdateAusschlussfrist.updateAlsEigenstaendigesProdukt` behandelt das fehlerhafte
  Software-Update selbst als eigenes Produkt im Sinne von Art. 4 Nr. 1 mit eigener 10-Jahres-Frist
  ab dessen Inverkehrbringen.
* `LesartLatenz` zur 25-Jahres-Verlängerung des Art. 17 Abs. 2 bei verzögerter Manifestation einer
  Körperverletzung kurz vor Ablauf der 10-Jahres-Frist: `LesartLatenz.streng` stellt wörtlich auf
  die Möglichkeit ab, innerhalb der verbliebenen Restzeit vor Ablauf von 10 Jahren noch ein
  Verfahren einzuleiten; `LesartLatenz.teleologischErwG57` erstreckt die 25-Jahres-Frist im Lichte
  von ErwG 57 und Art. 16 Abs. 1 bereits dann, wenn infolge der medizinischen Latenz weniger als
  die reguläre 3-Jahres-Verjährungsfrist des Art. 16 bis zum Ablauf der 10-Jahres-Frist verbleibt.

Nicht modelliert:
* Nationale Vorschriften über Hemmung und Unterbrechung der 3-Jahres-Verjährung (Art. 16 Abs. 2)
  sowie prozessuale Einzelheiten der Verfahrenseinleitung nach Art. 17 Abs. 1 und 2: ihr
  Eingreifen wird als Parameter übergeben (`none` → `Ergebnis.offen`).
* Kalendertagsgenaue Schaltjahresarithmetik: Fristdauern werden exakt als Paar aus vollen Jahren
  und überschießenden Tagen (`JahresDauer`, 365-Tage-Jahr in Beispielrechnungen) bzw. vollen
  Monaten und Tagen (`MonatsFrist`) modelliert.
* Beweiswürdigung für die Entlastungstatsachen des Art. 11 Abs. 1 und für den medizinischen
  Latenzbefund im Sinne von Art. 17 Abs. 2 / ErwG 57.
-/

namespace EuLawLean.Produkthaftung

open EuLawLean

/-! ## Wörtliche Zitate (`02024L2853-20241118`, ErwG aus `32024L2853`) -/

def art11_1_einleitung : Zitat := zitat "02024L2853-20241118" "Art. 11 Abs. 1"
  "Ein Wirtschaftsakteur nach Artikel 8 haftet nicht für Schäden, die durch ein fehlerhaftes \
  Produkt verursacht wurden, wenn er einen der folgenden Umstände beweist:"

def art11_1_a : Zitat := zitat "02024L2853-20241118" "Art. 11 Abs. 1 Buchst. a"
  "als Hersteller oder Importeur, dass er das Produkt nicht in Verkehr gebracht oder in Betrieb \
  genommen hat;"

def art11_1_b : Zitat := zitat "02024L2853-20241118" "Art. 11 Abs. 1 Buchst. b"
  "als Lieferant, dass er das Produkt nicht auf dem Markt bereitgestellt hat;"

def art11_1_c : Zitat := zitat "02024L2853-20241118" "Art. 11 Abs. 1 Buchst. c"
  "dass es wahrscheinlich ist, dass die Fehlerhaftigkeit, die den Schaden verursacht hat, zum \
  Zeitpunkt des Inverkehrbringens, der Inbetriebnahme oder — bei einem Lieferanten — des \
  Bereitstellens auf dem Markt noch nicht bestanden hat oder dass diese Fehlerhaftigkeit erst nach \
  dem betreffenden Zeitpunkt entstanden ist;"

def art11_1_d : Zitat := zitat "02024L2853-20241118" "Art. 11 Abs. 1 Buchst. d"
  "dass die Fehlerhaftigkeit, die den Schaden verursacht hat, darauf zurückzuführen ist, dass das \
  Produkt rechtlichen Anforderungen entspricht;"

def art11_1_e : Zitat := zitat "02024L2853-20241118" "Art. 11 Abs. 1 Buchst. e"
  "dass die Fehlerhaftigkeit nach dem objektiven Stand der Wissenschaft und Technik zum Zeitpunkt \
  des Inverkehrbringens oder der Inbetriebnahme des Produkts oder in dem Zeitraum, in dem sich das \
  Produkt unter der Kontrolle des Herstellers befand, nicht erkannt werden konnte;"

def art11_1_f : Zitat := zitat "02024L2853-20241118" "Art. 11 Abs. 1 Buchst. f"
  "als Hersteller einer fehlerhaften Komponente nach Artikel 8 Absatz 1 Unterabsatz 1 Buchstabe b, \
  dass die Fehlerhaftigkeit des Produkts, in das diese Komponente integriert wurde, auf die \
  Gestaltung dieses Produkts oder auf die Anweisungen des Herstellers dieses Produkts an den \
  Hersteller dieser Komponente zurückgeht;"

def art11_1_g : Zitat := zitat "02024L2853-20241118" "Art. 11 Abs. 1 Buchst. g"
  "im Falle einer Person, die ein Produkt gemäß Artikel 8 Absatz 2 verändert, dass die \
  Fehlerhaftigkeit, die den Schaden verursacht hat, mit einem Teil des Produkts zusammenhängt, der \
  von der Änderung nicht betroffen ist."

def art11_2 : Zitat := zitat "02024L2853-20241118" "Art. 11 Abs. 2"
  "Abweichend von Absatz 1 Buchstabe c wird ein Wirtschaftsakteur nicht von der Haftung befreit, \
  wenn die Fehlerhaftigkeit eines Produkts auf eine der folgenden Ursachen zurückzuführen ist, \
  sofern sie der Kontrolle des Herstellers unterliegt: a) einen verbundenen Dienst, b) Software, \
  einschließlich Software-Updates oder -Upgrades, c) ein Fehlen von Software-Updates oder \
  -Upgrades, die zur Aufrechterhaltung der Sicherheit erforderlich sind, d) eine wesentliche \
  Änderung des Produkts."

def art15_unabdingbarkeit : Zitat := zitat "02024L2853-20241118" "Art. 15"
  "Die Mitgliedstaaten stellen sicher, dass die Haftung eines Wirtschaftsakteurs nach dieser \
  Richtlinie gegenüber der geschädigten Person nicht durch eine vertragliche Bestimmung oder durch \
  nationales Recht beschränkt oder ausgeschlossen wird."

def art16_1 : Zitat := zitat "02024L2853-20241118" "Art. 16 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass für die Einleitung von Verfahren zur Geltendmachung \
  von Schadensersatzansprüchen, die in den Anwendungsbereich dieser Richtlinie fallen, eine \
  Verjährungsfrist von drei Jahren gilt. Die Verjährungsfrist läuft ab dem Tag, an dem die \
  geschädigte Person Kenntnis von allem Folgendem erlangt hat oder vernünftigerweise hätte \
  erlangen müssen: a) dem Schaden, b) der Fehlerhaftigkeit, c) der Identität des betreffenden \
  Wirtschaftsakteurs, der gemäß Artikel 8 für diesen Schaden haftbar gemacht werden kann."

def art16_2 : Zitat := zitat "02024L2853-20241118" "Art. 16 Abs. 2"
  "Nationales Recht über die Hemmung oder Unterbrechung der in Absatz 1 genannten Verjährung wird \
  durch diese Richtlinie nicht berührt."

def art17_1 : Zitat := zitat "02024L2853-20241118" "Art. 17 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass eine geschädigte Person nach Ablauf von zehn Jahren \
  keinen Anspruch auf Schadensersatz gemäß dieser Richtlinie mehr hat, es sei denn, diese \
  geschädigte Person hat in der Zwischenzeit ein Verfahren gegen einen Wirtschaftsakteur \
  eingeleitet, der nach Artikel 8 haftbar gemacht werden kann. Diese Frist beginnt a) mit dem \
  Datum, an dem das fehlerhafte Produkt, das den Schaden verursacht hat, in Verkehr gebracht oder \
  in Betrieb genommen wurde, oder b) im Falle eines wesentlich veränderten Produkts mit dem Datum, \
  an dem dieses Produkt nach seiner wesentlichen Änderung auf dem Markt bereitgestellt oder in \
  Betrieb genommen wurde."

def art17_2 : Zitat := zitat "02024L2853-20241118" "Art. 17 Abs. 2"
  "Wenn eine geschädigte Person aufgrund der Latenzzeit einer Körperverletzung nicht in der Lage \
  war, innerhalb von zehn Jahren nach den Daten in Absatz 1 ein Verfahren einzuleiten, so hat die \
  geschädigte Person abweichend von Absatz 1 nach Ablauf von 25 Jahren keinen Anspruch mehr auf \
  Schadensersatz gemäß dieser Richtlinie, es sei denn, diese geschädigte Person hat in der \
  Zwischenzeit ein Verfahren gegen einen Wirtschaftsakteur eingeleitet, der nach Artikel 8 haftbar \
  gemacht werden kann."

def art18_1 : Zitat := zitat "02024L2853-20241118" "Art. 18 Abs. 1"
  "Abweichend von Artikel 11 Absatz 1 Buchstabe e können die Mitgliedstaaten in ihren \
  Rechtsordnungen bestehende Maßnahmen beibehalten, wonach ein Wirtschaftsakteur auch dann haftbar \
  ist, wenn er beweist, dass die Fehlerhaftigkeit nach dem objektiven Stand der Wissenschaft und \
  Technik zum Zeitpunkt des Inverkehrbringens oder der Inbetriebnahme des Produkts oder in dem \
  Zeitraum, in dem sich das Produkt unter der Kontrolle des Herstellers befand, nicht erkannt \
  werden konnte. Mitgliedstaaten, die gemäß diesem Absatz Maßnahmen beibehalten möchten, teilen \
  der Kommission den Wortlaut der Maßnahmen spätestens 9. Dezember 2026 mit. Die Kommission setzt \
  die anderen Mitgliedstaaten davon in Kenntnis."

def art18_2_3 : Zitat := zitat "02024L2853-20241118" "Art. 18 Abs. 2"
  "Abweichend von Artikel 11 Absatz 1 Buchstabe e können die Mitgliedstaaten in ihren \
  Rechtsordnungen Maßnahmen erlassen oder ändern, wonach ein Wirtschaftsakteur auch dann haftbar \
  ist, wenn er beweist, dass die Fehlerhaftigkeit nach dem objektiven Stand der Wissenschaft und \
  Technik zum Zeitpunkt des Inverkehrbringens oder der Inbetriebnahme des Produkts oder in dem \
  Zeitraum, in dem sich das Produkt unter der Kontrolle des Herstellers befand, nicht erkannt \
  werden konnte."

def art18_3 : Zitat := zitat "02024L2853-20241118" "Art. 18 Abs. 3"
  "Die Maßnahmen nach Absatz 2 müssen a) auf bestimmte Kategorien von Produkten beschränkt, b) \
  durch Ziele im öffentlichen Interesse gerechtfertigt und c) insofern verhältnismäßig sein, als \
  sie geeignet sind, die Verwirklichung der angestrebten Ziele zu ermöglichen, und nicht über das \
  hinausgehen, was zur Erreichung dieser Ziele erforderlich ist."

def art18_5 : Zitat := zitat "02024L2853-20241118" "Art. 18 Abs. 5"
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

def erwg52_entwicklungsrisiko : Zitat := zitat "32024L2853" "ErwG 52"
  "Im Interesse einer gerechten Risikoverteilung sollten Wirtschaftsakteure von der Haftung befreit \
  sein, wenn sie beweisen, dass die Fehlerhaftigkeit nach dem Stand der Wissenschaft und Technik — \
  bezogen auf den neuesten Stand zugänglichen objektiven Wissens und nicht auf die tatsächlichen \
  Kenntnisse des betreffenden Wirtschaftsakteurs — in dem Zeitraum, in dem sich das Produkt in der \
  Kontrolle des Herstellers befand, nicht erkannt werden konnte."

def erwg56_keine_obergrenzen : Zitat := zitat "32024L2853" "ErwG 56"
  "Aus demselben Grund sollte es nicht möglich sein, die Haftung durch Bestimmungen des nationalen \
  Rechts einzuschränken oder auszuschließen, z. B. durch die Festlegung finanzieller Obergrenzen \
  für die Haftung eines Wirtschaftsakteurs."

def erwg57_latenz : Zitat := zitat "32024L2853" "ErwG 57"
  "Um zu vermeiden, dass die Möglichkeit des Ersatzes für einen durch ein fehlerhaftes Produkt \
  entstandenen Schaden ungerechtfertigterweise eingeschränkt wird, sollte die Ausschlussfrist auf \
  25 Jahre verlängert werden, wenn die Symptome einer Körperverletzung nach medizinischem Befund \
  erst mit Verzögerung zutage treten."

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

/-- Mitgliedstaatliche Abweichung vom Entwicklungsrisiko-Haftungsausschluss (Art. 18, ausdrücklich
    gedeckt durch den Vorbehalt „Sofern diese Richtlinie nichts anderes bestimmt“ in Art. 3). -/
inductive EntwicklungsrisikoOptOut where
  /-- Kein mitgliedstaatlicher Ausschluss des Entwicklungsrisiko-Einwands. -/
  | keinOptOut
  /-- Art. 18 Abs. 1: Beibehaltung einer in der nationalen Rechtsordnung *bereits bestehenden*
      Maßnahme (`massnahmeBestandBereits`) mit Mitteilungsdatum an die Kommission (spätestens
      9. Dezember 2026; Frist ist am 9. 12. 2026 abgelaufen). -/
  | bestehendeMassnahmeBeibehalten
      (massnahmeBestandBereits : Bool)
      (mitteilungsDatum : DatumZahl)
  /-- Art. 18 Abs. 2–5: Neue oder geänderte nationale Maßnahme für bestimmte Produktkategorien
      (mit 6-Monats-Stillhaltefrist als `MonatsFrist`). -/
  | neueMassnahme
      (produktKategorieErfasst : Bool)
      (oeffentlichesInteresseUndVerhaeltnismaessig : Option Bool)
      (seitMitteilung : MonatsFrist)
      (fruehereStellungnahmeKommission : Bool)
deriving DecidableEq, Repr

/-- Prüft, ob die 6-Monats-Stillhaltefrist des Art. 18 Abs. 5 abgelaufen (`≥ 6` volle Monate)
    oder durch eine frühere Stellungnahme der Kommission beendet ist. -/
def stillhaltefristArt18Abs5Erfuellt (seitMitteilung : MonatsFrist)
    (fruehereStellungnahmeKommission : Bool) : Bool :=
  fruehereStellungnahmeKommission || seitMitteilung.mindestensMonate 6

/-- Prüft, ob ein mitgliedstaatliches Opt-out nach Art. 18 den Entwicklungsrisiko-Einwand des
    Art. 11 Abs. 1 Buchst. e wirksam ausschließt (`.ja` = Opt-out greift, also KEINE Befreiung
    nach Buchst. e; `.nein` = Buchst. e bleibt anwendbar; `.offen` = Rechtsfolge ungeklärt). -/
def entwicklungsrisikoOptOutWirksam : EntwicklungsrisikoOptOut → Ergebnis
  | .keinOptOut => .nein
  | .bestehendeMassnahmeBeibehalten bestandBereits datum =>
    if !bestandBereits then
      -- Art. 18 Abs. 1 erfasst nur bereits bestehende nationale Maßnahmen; neue Maßnahmen müssen
      -- das strengere Verfahren nach Art. 18 Abs. 2–5 durchlaufen
      .nein
    else if datum ≤ stichtagProdukthaftung then
      .ja
    else
      -- Art. 18 Abs. 1 UAbs. 2 ordnet bei Fristversäumnis keine ausdrückliche Unwirksamkeit an
      .offen
  | .neueMassnahme kategorie ok seitMitteilung fruehereStellungnahme =>
    if !kategorie then
      .nein
    else if !stillhaltefristArt18Abs5Erfuellt seitMitteilung fruehereStellungnahme then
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
  /-- Art. 11 Abs. 1 Buchst. a (Hersteller, Komponentenhersteller nach Art. 4 Nr. 10 & 15,
      wesentlich verändernder Akteur nach Art. 8 Abs. 2 sowie Importeur): Produkt bzw. Komponente
      nicht in Verkehr gebracht oder nicht in Betrieb genommen. -/
  nichtInVerkehrGebrachtOderInBetrieb : Bool
  /-- Art. 11 Abs. 1 Buchst. b (Lieferant; für Online-Plattformen analoge Anwendung nach ErwG 38
      vs. Wortlaut Art. 8 Abs. 4 → `.offen`): Produkt nicht auf dem Markt bereitgestellt. -/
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
  /-- Art. 11 Abs. 1 Buchst. e i. V. m. ErwG 52: Fehlerhaftigkeit war nach objektivem Stand von
      Wissenschaft und Technik beim Inverkehrbringen/Inbetriebnahme *und während des gesamten
      Zeitraums unter Herstellerkontrolle* nicht erkennbar. -/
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
    * `.ja`: Wirtschaftsakteur ist nach mindestens einem wirksamen Befreiungsgrund entlastet
      (Buchst. a umfasst Hersteller, Komponentenhersteller nach Art. 4 Nr. 10 & 15, wesentlich
      verändernden Akteur nach Art. 8 Abs. 2 und Importeur).
    * `.nein`: kein Befreiungsgrund greift (einschließlich Sperre nach Art. 11 Abs. 2 oder
      wirksamem Art.-18-Opt-out).
    * `.offen`: einziger in Betracht kommender Grund ist entweder die analoge Anwendung von
      Buchst. b auf eine Online-Plattform (ErwG 38 vs. enger Wortlaut Art. 8 Abs. 4 / Art. 11
      Abs. 1 Buchst. b) oder Art. 11 Abs. 1 Buchst. e bei ungeklärter Wirksamkeit eines nationalen
      Opt-outs nach Art. 18. -/
def haftungsbefreiungArt11 (l : HaftungsbefreiungLage) : Ergebnis :=
  let grundA : Bool :=
    (l.rolle == .hersteller || l.rolle == .komponentenHersteller ||
     l.rolle == .wesentlichVeraendernder || l.rolle == .importeur) &&
    l.nichtInVerkehrGebrachtOderInBetrieb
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
    let grundBPlattform : Ergebnis :=
      if l.rolle == .onlinePlattform && l.nichtAufMarktBereitgestellt then .offen else .nein
    ergebnisOder grundBPlattform (befreiungNachEntwicklungsrisiko l)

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

/-- Prüft, ob keine Restzeit mehr verbleibt (`0` Jahre und `0` Tage). -/
def JahresDauer.istNull (d : JahresDauer) : Bool :=
  d.volleJahre == 0 && d.zusatzTage == 0

/-- Prüft, ob die Zeitspanne kürzer als `jahre` volle Jahre ist (z. B. kürzer als die
    3-Jahres-Verjährungsfrist des Art. 16 Abs. 1: `⟨2, 364⟩` → `true`, `⟨3, 0⟩` → `false`). -/
def JahresDauer.kuerzerAlsJahre (d : JahresDauer) (jahre : Nat) : Bool :=
  d.volleJahre < jahre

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

/-- Auslegungslesarten zu Art. 17 Abs. 2 bei verzögerter Manifestation einer Körperverletzung
    vor Ablauf der 10-Jahres-Frist:
    * `streng`: Stellt wörtlich auf Art. 17 Abs. 2 („nicht in der Lage war, innerhalb von zehn
      Jahren ... ein Verfahren einzuleiten“) ab — verbleibt vor Ablauf der 10 Jahre noch eine
      Restzeit (`> 0`) und war die Klageerhebung in dieser Restzeit möglich (`some true`), greift
      Art. 17 Abs. 2 nicht, sodass der Anspruch mit Ablauf von 10 Jahren erlischt.
    * `teleologischErwG57`: Liest Art. 17 Abs. 2 im Lichte von ErwG 57 („wenn die Symptome einer
      Körperverletzung nach medizinischem Befund erst mit Verzögerung zutage treten“) und der
      regulären 3-Jahres-Verjährungsfrist des Art. 16 Abs. 1 so, dass bereits eine auf weniger als
      3 volle Jahre verkürzte Restzeit vor dem 10-Jahres-Stichtag die 25-Jahres-Frist eröffnet. -/
inductive LesartLatenz where
  | streng
  | teleologischErwG57
deriving DecidableEq, Repr

/-- Medizinischer Latenzbefund einer Körperverletzung nach Art. 17 Abs. 2 i. V. m. ErwG 57. -/
inductive LatenzBefund where
  /-- Keine latente Körperverletzung (Sofortschaden). -/
  | keineLatenz
  /-- Symptome treten erst nach Ablauf der 10-Jahres-Frist zutage (Verfahrenseinleitung innerhalb
      von 10 Jahren objektiv unmöglich). -/
  | manifestationNach10Jahren
  /-- Verzögerte Manifestation *vor* Ablauf von 10 Jahren mit verbleibender Restzeit
      `restzeitVor10Jahren` bis zum Ablauf der 10-Jahres-Frist sowie Einzelfallwertung
      `klageInRestzeitMoeglich`, ob eine Verfahrenseinleitung in dieser Restzeit noch möglich war. -/
  | manifestationVor10Jahren (restzeitVor10Jahren : JahresDauer) (klageInRestzeitMoeglich : Option Bool)
  /-- Medizinischer Latenzbefund ungeklärt. -/
  | ungeklaert
deriving DecidableEq, Repr

/-- Bestimmt je nach `LesartLatenz`, ob der Latenzbefund die 25-Jahres-Ausschlussfrist des
    Art. 17 Abs. 2 eröffnet (`.ja` = 25 Jahre; `.nein` = es bleibt bei 10 Jahren; `.offen` =
    Einzelfallwertung ungeklärt). -/
def latenzVerlaengertAuf25Jahre (l : LesartLatenz) : LatenzBefund → Ergebnis
  | .keineLatenz => .nein
  | .manifestationNach10Jahren => .ja
  | .ungeklaert => .offen
  | .manifestationVor10Jahren restzeit moeglich =>
    if restzeit.istNull then
      .ja
    else
      match moeglich with
      | some false => .ja
      | some true =>
        match l with
        | .streng => .nein
        | .teleologischErwG57 =>
          if restzeit.kuerzerAlsJahre 3 then .ja else .nein
      | none =>
        match l with
        | .streng => .offen
        | .teleologischErwG57 =>
          if restzeit.kuerzerAlsJahre 3 then .ja else .offen

/-- Sachverhaltslage für die 10- bzw. 25-Jahres-Ausschlussfrist des Art. 17 Abs. 1 und 2. -/
structure AusschlussfristLageArt17 where
  /-- Dauer seit dem maßgeblichen Fristbeginn nach Art. 17 Abs. 1 Buchst. a oder b. -/
  dauerSeitFristbeginn : JahresDauer
  /-- Hat die geschädigte Person in der Zwischenzeit ein Verfahren gegen einen nach Art. 8
      haftbaren Wirtschaftsakteur eingeleitet? -/
  verfahrenInZwischenzeitEingeleitet : Bool
  /-- Handelt es sich um eine Körperverletzung (nur diese eröffnet Art. 17 Abs. 2)? -/
  istKoerperverletzung : Bool
  /-- Art. 17 Abs. 2 i. V. m. ErwG 57: Medizinischer Latenzbefund (einschl. Restzeit vor Ablauf
      von 10 Jahren bei verzögerter Manifestation). -/
  latenz : LatenzBefund
deriving DecidableEq, Repr

/-- Prüft nach Art. 17 Abs. 1 und 2 unter der gewählten `LesartLatenz`, ob der
    Schadensersatzanspruch durch Ablauf der 10- bzw. 25-Jahres-Ausschlussfrist erloschen ist. -/
def anspruchNachArt17Erloschen (l : LesartLatenz) (a : AusschlussfristLageArt17) : Ergebnis :=
  if a.verfahrenInZwischenzeitEingeleitet then
    .nein
  else if !a.dauerSeitFristbeginn.abgelaufen 10 then
    .nein
  else if !a.istKoerperverletzung then
    -- Sach- und Datenschäden unterliegen ausnahmslos der 10-Jahres-Frist
    .ja
  else
    match latenzVerlaengertAuf25Jahre l a.latenz with
    | .nein => .ja
    | .offen =>
      if a.dauerSeitFristbeginn.abgelaufen 25 then .ja else .offen
    | .ja =>
      if a.dauerSeitFristbeginn.abgelaufen 25 then .ja else .nein

/-- Kombinierte Fristprüfung nach Art. 16 und Art. 17: Der Anspruch ist noch fristgerecht
    durchsetzbar (`.ja`), wenn er weder nach Art. 16 verjährt noch nach Art. 17 erloschen ist. -/
def anspruchFristgerechtDurchsetzbar (l : LesartLatenz) (v : VerjaehrungLageArt16)
    (a : AusschlussfristLageArt17) : Ergebnis :=
  match anspruchNachArt16Verjaehrt v, anspruchNachArt17Erloschen l a with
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

/-- Unionsinternes Entwicklungsrisiko-Gefälle nach Art. 11 Abs. 1 Buchst. e, Art. 11 Abs. 2 und
    Art. 18 (unter dem ausdrücklichen Vorbehalt in Art. 3):
    * Art. 11 Abs. 2 sperrt Buchst. c, während Buchst. e selbst bereits den gesamten Zeitraum unter
      Herstellerkontrolle erfasst (ErwG 52): War ein Software- oder KI-Fehler nach dem objektiven Stand
      von Wissenschaft und Technik während des gesamten Kontrollzeitraums nicht erkennbar, greift
      Buchst. e ohne nationales Art.-18-Opt-out weiterhin (`.ja`).
    * Mit wirksamem mitgliedstaatlichem Opt-out nach Art. 18 Abs. 1 (nur für *bereits bestehende*
      nationale Maßnahmen mit Mitteilung bis spätestens `20261209`, Frist am 9. 12. 2026 abgelaufen)
      oder Art. 18 Abs. 2–5 (mit 6-Monats-Stillhaltefrist als `MonatsFrist`: `⟨5, 29⟩` vs. `⟨6, 0⟩`)
      entfällt derselbe Einwand (`.nein`).
    * Eine nicht vorbestehende Maßnahme (`bestandBereits = false`) kann selbst mit historischem
      Datum (`20200101`) nicht über Art. 18 Abs. 1 wirksam werden. -/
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
    -- Ohne Art.-18-Opt-out greift Buchst. e (Entwicklungsrisiko über gesamten Kontrollzeitraum)
    haftungsbefreiungArt11 kiSoftwareFall = .ja ∧
    -- Art. 18 Abs. 1: fehlendes Vorbestehen macht Opt-out unwirksam (auch bei 20200101!)
    haftungsbefreiungArt11
      { kiSoftwareFall with
        mitgliedstaatOptOut := .bestehendeMassnahmeBeibehalten false 20200101 } = .ja ∧
    -- Art. 18 Abs. 1: bestehende Maßnahme mit rechtzeitiger Mitteilung bis 20261209 → kein Buchst. e
    haftungsbefreiungArt11
      { kiSoftwareFall with
        mitgliedstaatOptOut := .bestehendeMassnahmeBeibehalten true 20261209 } = .nein ∧
    -- Bei verspäteter Mitteilung (20261210) einer bestehenden Maßnahme ist die Rechtsfolge offen
    haftungsbefreiungArt11
      { kiSoftwareFall with
        mitgliedstaatOptOut := .bestehendeMassnahmeBeibehalten true 20261210 } = .offen ∧
    -- Neues Opt-out nach Art. 18 Abs. 2–5: beidseitige 6-Monats-Stillhaltefrist (`⟨5, 29⟩` vs. `⟨6, 0⟩`)
    haftungsbefreiungArt11
      { kiSoftwareFall with
        mitgliedstaatOptOut := .neueMassnahme true (some true) ⟨5, 29⟩ false } = .ja ∧
    haftungsbefreiungArt11
      { kiSoftwareFall with
        mitgliedstaatOptOut := .neueMassnahme true (some true) ⟨6, 0⟩ false } = .nein ∧
    -- Frühere Stellungnahme der Kommission verkürzt die Stillhaltefrist (Art. 18 Abs. 5)
    haftungsbefreiungArt11
      { kiSoftwareFall with
        mitgliedstaatOptOut := .neueMassnahme true (some true) ⟨2, 0⟩ true } = .nein ∧
    -- Ungeklärte Verhältnismäßigkeit nach Art. 18 Abs. 3 Buchst. c → offen
    haftungsbefreiungArt11
      { kiSoftwareFall with
        mitgliedstaatOptOut := .neueMassnahme true none ⟨6, 0⟩ false } = .offen := by
  decide

/-- Art. 11 Abs. 1 und 2: Positiv- und Negativbeispiele für alle sieben Befreiungsgründe
    (einschließlich Komponentenhersteller und wesentlich veränderndem Akteur in Buchst. a,
    Online-Plattform in Buchst. b als ehrlich `.offen` sowie Gegenproben zu Bevollmächtigtem,
    Fulfilment-Dienstleister und fehlender Herstellerkontrolle nach ErwG 51). -/
theorem art11_alle_befreiungsgruende_und_gegenproben :
    -- Buchst. a: Hersteller, Importeur, Komponentenhersteller (Art. 4 Nr. 10 & 15) und wesentlich
    -- verändernder Akteur (Art. 8 Abs. 2) → ja; Lieferant, Bevollmächtigter, Fulfilment, Plattform → nein
    haftungsbefreiungArt11
      { basisBefreiungHersteller with nichtInVerkehrGebrachtOderInBetrieb := true } = .ja ∧
    haftungsbefreiungArt11
      { basisBefreiungHersteller with
        rolle := .importeur
        nichtInVerkehrGebrachtOderInBetrieb := true } = .ja ∧
    haftungsbefreiungArt11
      { basisBefreiungHersteller with
        rolle := .komponentenHersteller
        nichtInVerkehrGebrachtOderInBetrieb := true } = .ja ∧
    haftungsbefreiungArt11
      { basisBefreiungHersteller with
        rolle := .wesentlichVeraendernder
        nichtInVerkehrGebrachtOderInBetrieb := true } = .ja ∧
    haftungsbefreiungArt11
      { basisBefreiungHersteller with
        rolle := .lieferant
        nichtInVerkehrGebrachtOderInBetrieb := true } = .nein ∧
    haftungsbefreiungArt11
      { basisBefreiungHersteller with
        rolle := .bevollmaechtigter
        nichtInVerkehrGebrachtOderInBetrieb := true } = .nein ∧
    haftungsbefreiungArt11
      { basisBefreiungHersteller with
        rolle := .fulfilmentDienstleister
        nichtInVerkehrGebrachtOderInBetrieb := true } = .nein ∧
    haftungsbefreiungArt11
      { basisBefreiungHersteller with
        rolle := .onlinePlattform
        nichtInVerkehrGebrachtOderInBetrieb := true } = .nein ∧
    -- Buchst. b: Lieferant → ja; Online-Plattform (ErwG 38 analog vs. enger Wortlaut) → offen;
    -- Hersteller → nein
    haftungsbefreiungArt11
      { basisBefreiungHersteller with
        rolle := .lieferant
        nichtAufMarktBereitgestellt := true } = .ja ∧
    haftungsbefreiungArt11
      { basisBefreiungHersteller with
        rolle := .onlinePlattform
        nichtAufMarktBereitgestellt := true } = .offen ∧
    haftungsbefreiungArt11
      { basisBefreiungHersteller with
        nichtAufMarktBereitgestellt := true } = .nein ∧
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
    -- Buchst. d: zwingende rechtliche Anforderungen (auch bei Online-Plattform → ja)
    haftungsbefreiungArt11
      { basisBefreiungHersteller with fehlerFolgeRechtlicherAnforderungen := true } = .ja ∧
    haftungsbefreiungArt11
      { basisBefreiungHersteller with
        rolle := .onlinePlattform
        fehlerFolgeRechtlicherAnforderungen := true } = .ja ∧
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
    anspruchNachArt17Erloschen .streng ⟨⟨9, 0⟩, false, false, .manifestationNach10Jahren⟩ = .nein ∧
    anspruchNachArt17Erloschen .streng ⟨⟨10, 0⟩, false, false, .manifestationNach10Jahren⟩ = .nein ∧
    anspruchNachArt17Erloschen .streng ⟨⟨10, 1⟩, false, false, .manifestationNach10Jahren⟩ = .ja ∧
    anspruchNachArt17Erloschen .streng ⟨⟨11, 0⟩, false, false, .manifestationNach10Jahren⟩ = .ja ∧
    -- 25-Jahres-Verlängerung bei latenter Körperverletzung mit Manifestation nach 10 Jahren
    anspruchNachArt17Erloschen .streng ⟨⟨10, 1⟩, false, true, .manifestationNach10Jahren⟩ = .nein ∧
    anspruchNachArt17Erloschen .streng ⟨⟨24, 0⟩, false, true, .manifestationNach10Jahren⟩ = .nein ∧
    anspruchNachArt17Erloschen .streng ⟨⟨25, 0⟩, false, true, .manifestationNach10Jahren⟩ = .nein ∧
    anspruchNachArt17Erloschen .streng ⟨⟨25, 1⟩, false, true, .manifestationNach10Jahren⟩ = .ja ∧
    anspruchNachArt17Erloschen .streng ⟨⟨26, 0⟩, false, true, .manifestationNach10Jahren⟩ = .ja ∧
    -- Ungeklärter Latenzbefund zwischen Jahr 10 und 25 → offen; ab Jahr 25+1 stets erloschen
    anspruchNachArt17Erloschen .streng ⟨⟨15, 0⟩, false, true, .ungeklaert⟩ = .offen ∧
    anspruchNachArt17Erloschen .streng ⟨⟨25, 1⟩, false, true, .ungeklaert⟩ = .ja ∧
    -- Rechtzeitige Verfahrenseinleitung wahrt den Anspruch auch über 10 und 25 Jahre hinaus
    anspruchNachArt17Erloschen .streng ⟨⟨12, 0⟩, true, false, .keineLatenz⟩ = .nein ∧
    anspruchNachArt17Erloschen .streng ⟨⟨30, 0⟩, true, true, .manifestationNach10Jahren⟩ = .nein ∧
    -- Wesentliche Änderung startet stets eine neue Frist; nicht-wesentliches Update je nach Lesart
    startetNeueAusschlussfrist .produktBezogenErwG58 .nachWesentlicherAenderung = true ∧
    startetNeueAusschlussfrist .produktBezogenErwG58 .nichtWesentlichesSoftwareUpdate = false ∧
    startetNeueAusschlussfrist .updateAlsEigenstaendigesProdukt .nichtWesentlichesSoftwareUpdate = true := by
  decide

/-- Beidseitiger Lesarten-Grenzsatz zur Latenzzeit in Art. 17 Abs. 2 i. V. m. Art. 16 Abs. 1 und
    ErwG 57:
    * Beispielrechnung (exakt 365-Tage-Jahr): Manifestieren sich Symptome einer latenten
      Körperverletzung nach 9 Jahren und 335 Tagen (verbleibende Restzeit bis Jahr 10: `⟨0, 30⟩`,
      also 30 Tage) und erhebt die geschädigte Person 60 Tage nach Kenntniserlangung Klage
      (`dauerSeitVollstaendigerKenntnis = ⟨0, 60⟩`, reguläre 3-Jahres-Verjährung nach Art. 16 noch
      offen), sind insgesamt genau 10 Jahre und 30 Tage (`⟨10, 30⟩`) verstrichen.
    * Unter `LesartLatenz.streng` (wörtliches Art.-17-Abs.-2-Kriterium) erlischt der Anspruch bei
      `⟨10, 30⟩` (`.nein`), sofern Klageerhebung in den verbliebenen 30 Tagen grundsätzlich möglich
      war (`some true`), während schon bei `restzeit = ⟨0, 0⟩` oder Manifestation nach 10 Jahren
      die 25-Jahres-Frist greift (`.ja` bis `⟨25, 0⟩`, `.nein` ab `⟨25, 1⟩`).
    * Unter `LesartLatenz.teleologischErwG57` greift die 25-Jahres-Frist hingegen bereits dann,
      wenn die Restzeit vor Ablauf von 10 Jahren kürzer als die 3-Jahres-Verjährungsfrist des
      Art. 16 Abs. 1 ist: beidseitige Lesartengrenze bei `⟨2, 364⟩` (verlängert → `.ja`) vs.
      `⟨3, 0⟩` (volle 3 Jahre verblieben → unter beiden Lesarten bei `⟨10, 30⟩` erloschen `.nein`). -/
theorem art17_2_latenz_lesarten_und_grenzen :
    let verjaehrung60Tage : VerjaehrungLageArt16 := {
      kenntnisSchaden := some true
      kenntnisFehlerhaftigkeit := some true
      kenntnisIdentitaetWirtschaftsakteur := some true
      dauerSeitVollstaendigerKenntnis := ⟨0, 60⟩
      hemmungOderUnterbrechungNational := some false
    }
    let fall30TageRestzeit : AusschlussfristLageArt17 := {
      dauerSeitFristbeginn := ⟨10, 30⟩
      verfahrenInZwischenzeitEingeleitet := false
      istKoerperverletzung := true
      latenz := .manifestationVor10Jahren ⟨0, 30⟩ (some true)
    }
    -- Verjährung nach Art. 16 Abs. 1 ist nach 60 Tagen nicht abgelaufen
    anspruchNachArt16Verjaehrt verjaehrung60Tage = .nein ∧
    -- Lesartendivergenz bei 30 Tagen Restzeit (Manifestation nach 9 J. 335 T., Klage bei 10 J. 30 T.):
    -- streng → erloschen (`.nein`), teleologischErwG57 → durchsetzbar (`.ja`)
    anspruchFristgerechtDurchsetzbar .streng verjaehrung60Tage fall30TageRestzeit = .nein ∧
    anspruchFristgerechtDurchsetzbar .teleologischErwG57 verjaehrung60Tage fall30TageRestzeit = .ja ∧
    -- Beidseitige Grenze unter `streng` bei 0 vs. 1 Tag Restzeit:
    anspruchFristgerechtDurchsetzbar .streng verjaehrung60Tage
      { fall30TageRestzeit with latenz := .manifestationVor10Jahren ⟨0, 0⟩ (some true) } = .ja ∧
    anspruchFristgerechtDurchsetzbar .streng verjaehrung60Tage
      { fall30TageRestzeit with latenz := .manifestationVor10Jahren ⟨0, 1⟩ (some true) } = .nein ∧
    -- Beidseitige Grenze unter `teleologischErwG57` bei `⟨2, 364⟩` vs. `⟨3, 0⟩` Restzeit:
    anspruchFristgerechtDurchsetzbar .teleologischErwG57 verjaehrung60Tage
      { fall30TageRestzeit with latenz := .manifestationVor10Jahren ⟨2, 364⟩ (some true) } = .ja ∧
    anspruchFristgerechtDurchsetzbar .streng verjaehrung60Tage
      { fall30TageRestzeit with latenz := .manifestationVor10Jahren ⟨2, 364⟩ (some true) } = .nein ∧
    anspruchFristgerechtDurchsetzbar .teleologischErwG57 verjaehrung60Tage
      { fall30TageRestzeit with latenz := .manifestationVor10Jahren ⟨3, 0⟩ (some true) } = .nein ∧
    anspruchFristgerechtDurchsetzbar .streng verjaehrung60Tage
      { fall30TageRestzeit with latenz := .manifestationVor10Jahren ⟨3, 0⟩ (some true) } = .nein ∧
    -- Bei Unmöglichkeit in der Restzeit (`some false`) oder Manifestation nach 10 Jahren greift
    -- unter beiden Lesarten die 25-Jahres-Frist (Grenze `⟨25, 0⟩` vs. `⟨25, 1⟩`)
    anspruchFristgerechtDurchsetzbar .streng verjaehrung60Tage
      { fall30TageRestzeit with latenz := .manifestationVor10Jahren ⟨0, 30⟩ (some false) } = .ja ∧
    anspruchFristgerechtDurchsetzbar .streng verjaehrung60Tage
      ⟨⟨25, 0⟩, false, true, .manifestationNach10Jahren⟩ = .ja ∧
    anspruchFristgerechtDurchsetzbar .streng verjaehrung60Tage
      ⟨⟨25, 1⟩, false, true, .manifestationNach10Jahren⟩ = .nein ∧
    anspruchFristgerechtDurchsetzbar .teleologischErwG57 verjaehrung60Tage
      { fall30TageRestzeit with dauerSeitFristbeginn := ⟨25, 0⟩ } = .ja ∧
    anspruchFristgerechtDurchsetzbar .teleologischErwG57 verjaehrung60Tage
      { fall30TageRestzeit with dauerSeitFristbeginn := ⟨25, 1⟩ } = .nein ∧
    -- Ungeklärte Zumutbarkeit in der Restzeit unter `streng` → ehrlich `.offen`
    anspruchFristgerechtDurchsetzbar .streng verjaehrung60Tage
      { fall30TageRestzeit with latenz := .manifestationVor10Jahren ⟨0, 30⟩ none } = .offen := by
  decide

end EuLawLean.Produkthaftung
