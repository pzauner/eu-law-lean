import EuLawLean.ESPR.GeltungOekodesignUndProduktpass

/-!
# Ökodesign-Verordnung (ESPR): Vernichtungsverbot unverkaufter Verbraucherprodukte, Wirtschaftsteilnehmer, Online-Marktplätze & Umweltorientierte Vergabe

Rechtsakte und Fassungen:
* Verordnung (EU) 2024/1781 (ESPR), konsolidierte Fassung vom 28. 6. 2024 einschließlich der
  Berichtigungen C1 (ABl. L 2024/90493), C2 (ABl. L 2025/90356) und C3 (ABl. L 2025/90963)
  (`02024R1781-20240628`).
* Delegierte Verordnung (EU) 2026/296 der Kommission vom 9. Februar 2026 zur Ergänzung der
  Verordnung (EU) 2024/1781 durch die Festlegung von Ausnahmen vom Verbot der Vernichtung
  unverkaufter Verbraucherprodukte (ABl. L, 2026/296, 22. 4. 2026, gilt ab 19. 7. 2026;
  `32026R0296`).

Modellierte Bestimmungen:
* **Art. 2 Nr. 34, 36, 37, 46, Art. 23–26, Anhang VII ESPR & Art. 1–6 DelVO (EU) 2026/296:**
  Allgemeiner Verhinderungsgrundsatz (Art. 23, ohne KMU-Ausnahme; DE-Abweichung
  „Wirtschaftsakteure“ vs. „Wirtschaftsteilnehmer“), jährliche Offenlegungspflicht (Art. 24;
  30-Tage-Nachweisfrist; DE vs. EN und FR Sprachdivergenz in Art. 24 Abs. 1 Buchst. d „geplant“
  vs. „ergriffen und geplant“), Vernichtungsverbot für Anhang-VII-Verbraucherprodukte (Kleidung,
  Bekleidungszubehör, Schuhe; Art. 25 Abs. 1), beidseitige Stichtags- und Unternehmensgrößen-Cliffs
  (Großunternehmen ab `19. 7. 2026`, mittlere Unternehmen ab `19. 7. 2030`, Kleinst- und
  Kleinunternehmen dauerhaft befreit), Umgehungsverbot (Art. 25 Abs. 2), Kommissions-Erstreckungsbefugnis
  sowie vollständiger Ausnahmekatalog **Art. 2 Buchst. a–j DelVO (EU) 2026/296** einschließlich
  der 8-Wochen-Website-Spendenausnahme (Art. 2 Buchst. h), der 5-Jahres- und 30-Tage-Dokumentationspflicht
  (Art. 3), der Abfallbehandlungseinrichtungs-Erklärung (Art. 4) und des Abfallhierarchie-Vorrangs
  für Recycling (ErwG 3).
* **Art. 27–34, Art. 36, Art. 40, Art. 43–46:** Pflichten von Hersteller (Konformitätsbewertung,
  technische Unterlagen, EU-Konformitätserklärung, CE-Kennzeichnung, 10-Jahres-Aufbewahrung,
  digitale Gebrauchsanleitung ≥ 10 Jahre online sowie Papierkopie binnen 1 Monat auf Verlangen
  bis 6 Monate nach Kauf, Beschwerdeverzeichnis ≤ 5 Jahre, 15-Tage-Vorlagefrist),
  Bevollmächtigtem (Art. 28), Importeur (Art. 29), Vertreiber (Art. 30), Händler (Art. 31, inkl.
  Verweisanomalie auf „Art. 32 Abs. 1 Buchst. b oder c“ statt „a oder b“), Etikettenpflichten
  (Art. 32, inkl. 5-Werktage- vs. 5-Arbeitstage-Lesart zu Art. 10 Abs. 3 Buchst. b),
  Fulfilment-Dienstleister (Art. 33), Herstellerfiktion (Art. 34), Fernabsatz- und
  Lieferketten-Rückverfolgbarkeit (Art. 36) sowie Umgehungs- und
  Software-Leistungsverschlechterungsverbot (Art. 40).
* **Art. 35:** Pflichten von Anbietern von Online-Marktplätzen (Art. 11 & 30 DSA, Kooperation,
  Art. 9 DSA-Entfernungsanordnungen, zentrale Kontaktstelle) sowie Abgrenzung zu
  Online-Suchmaschinen (Art. 11 DSA über Abs. 1 UAbs. 1 anwendbar, keine gesonderten
  ESPR-Marktplatzpflichten in Abs. 1 UAbs. 2 bis Abs. 3).
* **Art. 65 (i. d. F. C2):** Umweltorientierte Vergabe öffentlicher Aufträge (GPP) mit
  Mindestgewichtungskorridor `15 %–30 %` für Durchführungsrechtsakte (höhere Gewichtungen durch
  Vergabestellen zulässig) und Beschaffungs-Zielvorgabe `≥ 50 %`.

Nicht modelliert:
* Detailformat und Produktkategorien der Durchführungsverordnung (EU) 2026/2 nach Art. 24 Abs. 3
  (in Kraft 2. 3. 2026, gilt ab 2. 3. 2027).
* Überwachungs- und Berichterstattungspflichten zu Betriebsdaten (Art. 37) und vorgelagerte
  Lieferketten-Auskunftspflichten (Art. 38) sowie Einzelheiten der Konformitätsbewertungsmodule
  B bis H1 nach Anhang II Beschluss Nr. 768/2008/EG.
-/

namespace EuLawLean.ESPR

open EuLawLean

/-! ## Rechtsakt DelVO (EU) 2026/296 sowie Stichtage und Fristkonstanten (Kapitel VI, VII und X) -/

/-- Delegierte Verordnung (EU) 2026/296 der Kommission vom 9. Februar 2026 zu den Ausnahmen vom
    Vernichtungsverbot unverkaufter Verbraucherprodukte (ABl. L, 2026/296, 22. 4. 2026;
    gilt ab 19. 7. 2026). -/
def delVO2026_296 : Rechtsakt where
  celex := "32026R0296"
  kurz := "DelVO (EU) 2026/296"
  titel := "Delegierte Verordnung (EU) 2026/296 der Kommission vom 9. Februar 2026 zur Ergänzung \
    der Verordnung (EU) 2024/1781 durch die Festlegung von Ausnahmen vom Verbot der Vernichtung \
    unverkaufter Verbraucherprodukte"
  fassung := "Amtsblatt-Erstfassung ABl. L, 2026/296 vom 22. 4. 2026 (gilt ab 19. 7. 2026)"

/-- Art. 2 Buchst. h DelVO (EU) 2026/296: Mindestdauer des erfolglosen Spendenangebots in Wochen
    (`8`). -/
def spendenangebotMindestdauerWochenDelVO2026_296 : Nat := 8

/-- Art. 2 Buchst. h DelVO (EU) 2026/296: Mindestzahl direkt angesprochener geeigneter
    sozialwirtschaftlicher Einrichtungen in der Union (`3`), sofern nicht der Website-Kanal
    genutzt wird. -/
def spendenangebotMindestEinrichtungenDelVO2026_296 : Nat := 3

/-- Art. 3 DelVO (EU) 2026/296: Aufbewahrungsdauer der Ausnahme-Nachweisunterlagen in Jahren (`5`)
    und Vorlagefrist auf Behördenanfrage in Tagen (`30`). -/
def delVO2026_296AufbewahrungJahre : Nat := 5
def delVO2026_296VorlagefristTage : Nat := 30

/-- Art. 5 DelVO (EU) 2026/296: Spätester Termin für die Überprüfung der Ausnahmen durch die
    Kommission: **12. Mai 2031**. -/
def stichtagUeberpruefungDelVO2026_296 : DatumZahl := 20310512

/-- Art. 25 Abs. 1 UAbs. 1: Geltungsbeginn des Vernichtungsverbots für Anhang-VII-Produkte
    (Großunternehmen): **19. Juli 2026**. -/
def stichtagVernichtungsverbotGross : DatumZahl := 20260719

/-- Art. 24 Abs. 1 UAbs. 5 & Art. 25 Abs. 1 UAbs. 3: Geltungsbeginn von Offenlegungspflicht und
    Vernichtungsverbot für mittlere Unternehmen: **19. Juli 2030**. -/
def stichtagMittlereUnternehmen : DatumZahl := 20300719

/-- Art. 26: Frist zur Veröffentlichung der ersten konsolidierten Kommissionsinformationen über
    die Vernichtung unverkaufter Verbraucherprodukte: **19. Juli 2027**. -/
def stichtagKommissionsberichtArt26 : DatumZahl := 20270719

/-- Art. 24 Abs. 2: Übermittlungsfrist für Nachweisunterlagen zur Entsorgung/Ausnahme in Tagen
    (`30`). -/
def fristNachweisEntsorgungTageArt24Abs2 : Nat := 30

/-- Art. 27 Abs. 3, Art. 28 Abs. 2 Buchst. a, Art. 29 Abs. 7, Art. 36 Abs. 2: Regel-Aufbewahrungs-
    und Vorlagefähigkeitsdauer in Jahren (`10`). -/
def regelAufbewahrungJahre : Nat := 10

/-- Art. 27 Abs. 9: Höchstspeicherdauer für das Hersteller-Beschwerdeverzeichnis in Jahren (`5`). -/
def hoechstspeicherBeschwerdenJahreArt27Abs9 : Nat := 5

/-- Art. 27 Abs. 10, Art. 28 Abs. 2 Buchst. c, Art. 29 Abs. 8, Art. 30 Abs. 5, Art. 36 Abs. 2:
    Behörden-Vorlagefrist in Tagen (`15`). -/
def fristBehoerdenVorlageTage : Nat := 15

/-- Art. 32 Abs. 1 Buchst. b: Höchstfrist für die Bereitstellung von Etiketten an Händler
    (DE: `fünf Werktagen`; EN: `5 working days`; FR: `cinq jours ouvrables`). -/
def fristEtikettenBereitstellungTageArt32 : Nat := 5

/-! ## Wörtliche Zitate (`02024R1781-20240628`) -/

def art2_34_vernichtung : Zitat := zitat "02024R1781-20240628" "Art. 2 Nr. 34"
  "„Vernichtung“ die vorsätzliche Beschädigung oder Entsorgung eines Produkts als Abfall, mit \
  Ausnahme der Entsorgung zum alleinigen Zweck der Bereitstellung des entsorgten Produkts zur \
  Vorbereitung zur Wiederverwendung, einschließlich der Instandsetzung oder der Wiederaufarbeitung;"

def art2_36_37_unverkauft : Zitat := zitat "02024R1781-20240628" "Art. 2 Nr. 36–37"
  "36. „Verbraucherprodukt“ jedes Produkt mit Ausnahme von Bauteilen und Zwischenprodukten, das \
  in erster Linie für Verbraucher bestimmt ist; \
  37. „unverkauftes Verbraucherprodukt“ ein Verbraucherprodukt, das nicht verkauft wurde, darunter \
  Warenüberschuss, überhöhte Lagerbestände, und totes Inventar sowie Produkte, die von einem \
  Verbraucher auf der Grundlage seines Widerrufsrechts gemäß Artikel 9 der Richtlinie 2011/83/EU \
  oder gegebenenfalls während einer vom Unternehmer gewährten längeren Widerrufsfrist \
  zurückgegeben wurden;"

def art2_46_wirtschaftsteilnehmer : Zitat := zitat "02024R1781-20240628" "Art. 2 Nr. 46"
  "„Wirtschaftsteilnehmer“ den Hersteller, den Bevollmächtigten, den Importeur, den Vertreiber, \
  den Händler und den Fulfilment-Dienstleister;"

def art23_grundsatz : Zitat := zitat "02024R1781-20240628" "Art. 23"
  "Die Wirtschaftsakteure ergreifen die erforderlichen Maßnahmen, von denen nach vernünftigem \
  Ermessen angenommen werden kann, dass mit ihnen verhindert werden kann, dass unverkaufte \
  Verbraucherprodukte vernichtet werden müssen."

def art24_1_d_de : Zitat := zitat "02024R1781-20240628" "Art. 24 Abs. 1 Buchst. d"
  "die Maßnahmen, die zum Zwecke der Verhinderung der Vernichtung unverkaufter Verbraucherprodukte \
  geplant wurden."

def art24_1_kmu : Zitat := zitat "02024R1781-20240628" "Art. 24 Abs. 1"
  "Dieser Absatz findet auf Kleinst- und Kleinunternehmen keine Anwendung. Dieser Absatz findet \
  auf mittlere Unternehmen ab dem 19. Juli 2030 Anwendung."

def art24_2_30tage : Zitat := zitat "02024R1781-20240628" "Art. 24 Abs. 2"
  "Diese Informationen und Unterlagen werden innerhalb von 30 Tagen nach Eingang der Anfrage auf \
  Papier oder in elektronischer Form übermittelt."

def art25_1_2 : Zitat := zitat "02024R1781-20240628" "Art. 25 Abs. 1–2"
  "Ab dem 19. Juli 2026 ist die Vernichtung der in Anhang VII aufgeführten unverkauften \
  Verbraucherprodukte verboten. Dieser Absatz findet auf Kleinst- und Kleinunternehmen keine \
  Anwendung. Dieser Absatz findet auf mittlere Unternehmen ab dem 19. Juli 2030 Anwendung. (2) \
  Wirtschaftsteilnehmer, die dem in Absatz 1 genannten Verbot nicht unterliegen, dürfen \
  unverkaufte Verbraucherprodukte, die ihnen zum Zwecke der Umgehung dieses Verbots geliefert \
  werden, nicht vernichten."

def art25_5_umgehung : Zitat := zitat "02024R1781-20240628" "Art. 25 Abs. 5"
  "In diesen delegierten Rechtsakten kann auch festgelegt werden, dass das in Absatz 1 dieses \
  Artikels genannte Verbot der Vernichtung unverkaufter Verbraucherprodukte oder die in Artikel 24 \
  festgelegte Offenlegungspflicht auf Kleinst- und Kleinunternehmen Anwendung findet, wenn \
  genügend Anhaltspunkte dafür vorliegen, dass dieses Verbot bzw. diese Pflicht möglicherweise \
  über solche Unternehmen umgangen wird."

def art27_3_aufbewahrung : Zitat := zitat "02024R1781-20240628" "Art. 27 Abs. 3"
  "Die Hersteller bewahren die technischen Unterlagen und die EU-Konformitätserklärung über einen \
  Zeitraum von zehn Jahren ab dem Inverkehrbringen bzw. der Inbetriebnahme eines Produkts, das \
  unter einen gemäß Artikel 4 erlassenen delegierten Rechtsakt fällt, auf, es sei denn, in diesem \
  delegierten Rechtsakt wurde ein anderer Zeitraum festgelegt."

def art27_7_papier : Zitat := zitat "02024R1781-20240628" "Art. 27 Abs. 7"
  "Auf Verlangen des Verbrauchers beim Kauf oder bis zu sechs Monate nach dem Kauf muss der \
  Hersteller die digitale Gebrauchsanleitung innerhalb eines Monats nach Erhalt dieses Verlangens \
  unentgeltlich auf Papier bereitstellen."

def art27_9_beschwerden : Zitat := zitat "02024R1781-20240628" "Art. 27 Abs. 9"
  "Die Hersteller führen ein Verzeichnis der eingegangenen Beschwerden und Bedenken und stellen \
  es auf Verlangen einer Marktüberwachungsbehörde zur Verfügung, und zwar so lange, wie es für \
  die Zwecke dieser Verordnung erforderlich ist, jedoch nicht länger als fünf Jahre nach deren \
  Eingang."

def art27_10_15tage : Zitat := zitat "02024R1781-20240628" "Art. 27 Abs. 10"
  "Diese Informationen und Unterlagen sind so bald wie möglich und in jedem Fall innerhalb von \
  15 Tagen nach Eingang eines von dieser Behörde geäußerten Verlangens auf Papier oder in \
  elektronischer Form zu übermitteln."

def art28_1_grenzen : Zitat := zitat "02024R1781-20240628" "Art. 28 Abs. 1"
  "Die Pflichten gemäß Artikel 27 Absatz 1 und die Erstellung der technischen Unterlagen sind \
  nicht Teil des Auftrags des Bevollmächtigten."

def art31_3_a_fehlverweis : Zitat := zitat "02024R1781-20240628" "Art. 31 Abs. 3 Buchst. a"
  "müssen den Kunden und den potenziellen Kunden die Etiketten gemäß Artikel 32 Absatz 1 \
  Buchstabe b oder c auf gut sichtbare Weise darbieten,"

def art32_1_b_werktage : Zitat := zitat "02024R1781-20240628" "Art. 32 Abs. 1 Buchst. b"
  "sie stellen einem Händler unentgeltlich, umgehend und in jedem Fall innerhalb von fünf \
  Werktagen nach Aufforderung des Händlers gedruckte Etiketten oder digitale Kopien des Etiketts \
  zur Verfügung und"

def art33_fulfilment : Zitat := zitat "02024R1781-20240628" "Art. 33"
  "Die Fulfilment-Dienstleister stellen sicher, dass die Bedingungen während der Lagerhaltung, \
  Verpackung, Adressierung oder dem Versand von Produkten, die sie handhaben und die unter einen \
  gemäß Artikel 4 erlassenen delegierten Rechtsakt fallen, die Konformität der Produkte mit diesem \
  delegierten Rechtsakt nicht beeinträchtigen."

def art34_herstellerfiktion : Zitat := zitat "02024R1781-20240628" "Art. 34"
  "Importeure oder Vertreiber gelten für die Zwecke dieser Verordnung als Hersteller, wenn sie a) \
  ein Produkt, das unter einen gemäß Artikel 4 erlassenen delegierten Rechtsakt fällt, unter ihrem \
  Namen oder ihrer Handelsmarke in Verkehr bringen oder b) ein solches, bereits in Verkehr \
  gebrachtes Produkt so verändern, dass die Konformität mit den Anforderungen der gemäß Artikel 4 \
  erlassenen anwendbaren delegierten Rechtsakte, unter die das Produkt fällt, beeinträchtigt wird."

def art35_titel_und_abs1_3 : Zitat := zitat "02024R1781-20240628" "Art. 35 Abs. 1"
  "Pflichten von Anbietern von Online-Marktplätzen und Online-Suchmaschinen (1) Für die Zwecke der \
  vorliegenden Verordnung gelten die allgemeinen Verpflichtungen gemäß den Artikeln 11 und 30 der \
  Verordnung (EU) 2022/2065."

def art35_2_anordnung : Zitat := zitat "02024R1781-20240628" "Art. 35 Abs. 2"
  "Solche Inhalte gelten als rechtswidrige Inhalte im Sinne des Artikels 3 Buchstabe h der \
  Verordnung (EU) 2022/2065. Die Marktüberwachungsbehörden können solche Anordnungen gemäß \
  Artikel 9 der Verordnung (EU) 2022/2065 erlassen."

def art35_3_kontaktstelle : Zitat := zitat "02024R1781-20240628" "Art. 35 Abs. 3"
  "Anbieter von Online-Marktplätzen richten eine zentrale Kontaktstelle zur direkten Kommunikation \
  mit den Marktüberwachungsbehörden der Mitgliedstaaten in Bezug auf die Konformität mit dieser \
  Verordnung ein."

def art40_5_updates : Zitat := zitat "02024R1781-20240628" "Art. 40 Abs. 5"
  "Software- oder Firmware-Aktualisierungen dürfen unter keinen Umständen zu einer Verschlechterung \
  die in Unterabsatz 1 dieses Absatzes genannte Leistung in einem Maß führen, dass das Produkt den \
  Anforderungen der gemäß Artikel 4 erlassenen delegierten Rechtsakte nicht mehr entspricht, die \
  zum Zeitpunkt des Inverkehrbringens oder der Inbetriebnahme des Produkts galten."

def art65_3_gpp : Zitat := zitat "02024R1781-20240628" "Art. 65 Abs. 3"
  "Die Zuschlagskriterien umfassen je nach Sachlage eine Mindestgewichtung im Vergabeverfahren, \
  die zwischen 15 % und 30 % beträgt, sodass sie einen erheblichen Einfluss auf das Ergebnis des \
  Vergabeverfahrens haben und so die Auswahl der ökologisch nachhaltigsten Produkte begünstigt \
  werden kann. Die Zielvorgaben sehen vor, dass ein Anteil von mindestens 50 % der auf der Ebene \
  der öffentlichen Auftraggeber oder der Auftraggeber durchgeführten Beschaffungen oder der auf \
  nationaler Ebene aggregierten Beschaffungen auf Jahres- oder Mehrjahresbasis in Bezug auf die \
  ökologisch nachhaltigsten Produkte durchgeführt werden muss."

def anhangVII_liste : Zitat := zitat "02024R1781-20240628" "Anhang VII"
  "Verbraucherprodukte, deren Vernichtung durch Wirtschaftsteilnehmer verboten ist"

def delVO2026_296_art2_einleitung : Zitat := zitat "32026R0296" "Art. 2"
  "In Anhang VII der Verordnung (EU) 2024/1781 aufgeführte unverkaufte Verbraucherprodukte dürfen, \
  sofern die in Artikel 3 genannten Unterlagen vorgelegt werden können, unter folgenden Umständen \
  vernichtet werden:"

def delVO2026_296_art2_h : Zitat := zitat "32026R0296" "Art. 2 Buchst. h"
  "Nur wenn keiner der unter den Buchstaben a bis g genannten Umstände zutrifft: Das Produkt wurde \
  entweder mindestens drei geeigneten sozialwirtschaftlichen Einrichtungen mit Sitz in der Union \
  direkt oder über eine leicht zugängliche Seite auf der Website des Wirtschaftsteilnehmers über \
  einen Zeitraum von mindestens acht Wochen als Spende angeboten und dieses Angebot wurde nicht \
  angenommen."

def delVO2026_296_art3_einleitung : Zitat := zitat "32026R0296" "Art. 3"
  "Die Wirtschaftsteilnehmer heben folgende Unterlagen für einen Zeitraum von fünf Jahren nach der \
  Vernichtung eines unverkauften Verbraucherprodukts, für das eine Ausnahme gemäß Artikel 2 gilt, \
  auf und stellen sie den zuständigen Behörden auf Anfrage innerhalb von 30 Tagen nach Eingang der \
  Aufforderung in elektronischer Form zur Verfügung, es sei denn, die Informationen sind für die \
  zuständige nationale Behörde aufgrund eines anderen Rechtsakts bereits verfügbar:"

def delVO2026_296_art6_geltung : Zitat := zitat "32026R0296" "Art. 6"
  "Sie gilt ab dem 19. Juli 2026."

def delVO2026_296_erwg3_abfallhierarchie : Zitat := zitat "32026R0296" "ErwG 3"
  "Findet eine Ausnahmeregelung Anwendung, so ist die Vernichtung unverkaufter Verbraucherprodukte \
  im Einklang mit der Rangfolge der Abfallhierarchie gemäß Artikel 4 der Richtlinie 2008/98/EG des \
  Europäischen Parlaments und des Rates (2) durchzuführen, wobei dem Recycling Vorrang gegenüber \
  anderen Verwertungs- (einschließlich energetischer Verwertung) und Entsorgungsverfahren \
  einzuräumen ist."

/-! ## 1. Vernichtungsverbot & Offenlegungspflicht (Art. 23–26, Art. 2 Nr. 34, 36, 37, Anhang VII) -/

/-- Unternehmensgrößenklasse nach Empfehlung 2003/361/EG (verankert über Art. 2 UAbs. 2 ESPR). -/
inductive Unternehmensgroesse where
  | kleinst
  | klein
  | mittel
  | gross
deriving DecidableEq, Repr

/-- Art. 2 Nr. 34: Behandlungsweg eines unverkauften Verbraucherprodukts. -/
inductive Behandlungsweg where
  /-- Regulärer Verkauf, Rabattierung oder Spende (keine Entsorgung als Abfall). -/
  | verkaufOderSpende
  /-- Entsorgung zum alleinigen Zweck der Vorbereitung zur Wiederverwendung (Art. 2 Nr. 34
      Ausnahme). -/
  | vorbereitungZurWiederverwendung
  /-- Entsorgung zum alleinigen Zweck der Instandsetzung oder Wiederaufarbeitung (Art. 2 Nr. 34
      Ausnahme). -/
  | instandsetzungOderWiederaufarbeitung
  /-- Zuführung zum Recycling (zählt nach Art. 2 Nr. 34 als „Vernichtung“!). -/
  | recycling
  /-- Sonstige Verwertung einschließlich energetischer Verwertung (zählt als „Vernichtung“!). -/
  | sonstigeVerwertungInklEnergie
  /-- Beseitigung (zählt als „Vernichtung“). -/
  | beseitigung
  /-- Vorsätzliche Beschädigung (zählt als „Vernichtung“). -/
  | vorsaetzlicheBeschaedigung
deriving DecidableEq, Repr

/-- Art. 2 Nr. 34: Stellt der gewählte Behandlungsweg eine „Vernichtung“ dar?
    Entscheidende gesetzliche Feinheit: Nur die Entsorgung zum alleinigen Zweck der Vorbereitung
    zur Wiederverwendung (einschl. Instandsetzung oder Wiederaufarbeitung) sowie Nicht-Entsorgung
    (Verkauf/Spende) sind keine Vernichtung; **Recycling** und **energetische Verwertung** fallen
    hingegen unter den gesetzlichen Vernichtungsbegriff des Art. 2 Nr. 34! -/
def istVernichtungArt2Nr34 : Behandlungsweg → Bool
  | .verkaufOderSpende => false
  | .vorbereitungZurWiederverwendung => false
  | .instandsetzungOderWiederaufarbeitung => false
  | .recycling => true
  | .sonstigeVerwertungInklEnergie => true
  | .beseitigung => true
  | .vorsaetzlicheBeschaedigung => true

/-- Art. 2 Nr. 36–37: Handelt es sich um ein „unverkauftes Verbraucherprodukt“?
    Bauteile und Zwischenprodukte sind nach Nr. 36 ausgeschlossen; Retouren aufgrund eines
    gesetzlichen Widerrufsrechts (Art. 9 RL 2011/83/EU) oder einer längeren freiwilligen
    Händler-Widerrufsfrist sind nach Nr. 37 ausdrücklich eingeschlossen. -/
def istUnverkauftesVerbraucherprodukt (istBauteilOderZwischenprodukt : Bool)
    (inErsterLinieFuerVerbraucher : Bool)
    (nichtVerkauftOderWiderrufsRetoure : Bool) : Bool :=
  !istBauteilOderZwischenprodukt && inErsterLinieFuerVerbraucher && nichtVerkauftOderWiderrufsRetoure

/-- Anhang VII: Produktkategorien der Kombinierten Nomenklatur (Stand 28. 6. 2024), deren
    Vernichtung nach Art. 25 Abs. 1 verboten ist. -/
inductive AnhangVIIKategorie where
  /-- KN 4203: Kleidung und Bekleidungszubehör aus Leder oder rekonstituiertem Leder. -/
  | kleidungLeder4203
  /-- KN 61: Kleidung und Bekleidungszubehör aus Gewirken oder Gestricken. -/
  | kleidungGewirke61
  /-- KN 62: Kleidung und Bekleidungszubehör, ausgenommen aus Gewirken oder Gestricken. -/
  | kleidungSonstige62
  /-- KN 6504: Hüte und andere Kopfbedeckungen, geflochten. -/
  | hueteGeflochten6504
  /-- KN 6505: Hüte und andere Kopfbedeckungen, gewirkt/gestrickt/aus Spinnstoffen; Haarnetze. -/
  | hueteGewirkt6505
  /-- KN 6401–6405: Schuhe. -/
  | schuhe6401Bis6405
  /-- Nicht in Anhang VII (Erstfassung) aufgeführtes Verbraucherprodukt (z. B. Elektrogeräte vor
      künftiger Anhang-VII-Erweiterung nach Art. 25 Abs. 3). -/
  | nichtInAnhangVII
deriving DecidableEq, Repr

/-- Steht die Produktkategorie in Anhang VII (Fassung vom 28. 6. 2024)? -/
def inAnhangVII : AnhangVIIKategorie → Bool
  | .nichtInAnhangVII => false
  | _ => true

/-- Auslegungslesart zur innerdeutschen Begriffsdivergenz in **Art. 23 ESPR**:
    * DE verwendet in Art. 23 (wie auch Art. 18 Abs. 3, Art. 20 Buchst. d) den nicht definierten
      Begriff „Wirtschaftsakteure“, während Art. 2 Nr. 46, Art. 24 und Art. 25 „Wirtschaftsteilnehmer“
      definieren und verwenden.
    * EN (`Economic operators`) und FR (`Les opérateurs économiques`) verwenden einheitlich
      denselben definierten Rechtsbegriff. -/
inductive AdressatArt23Lesart where
  /-- Unionsrechtlich einheitlich (EN und FR): Art. 23 bindet genau die Wirtschaftsteilnehmer i. S. d.
      Art. 2 Nr. 46 (alle Unternehmensgrößen, ohne KMU-Ausnahme). -/
  | einheitlichWirtschaftsteilnehmerEnFr
  /-- Isolierter DE-Wortlaut: könnte über Art. 2 Nr. 46 hinaus auch weitere Akteure der
      Wertschöpfungskette erfassen. -/
  | weiterDeWortlautWirtschaftsakteure
deriving DecidableEq, Repr

/-- Art. 23: Unterliegt ein Akteur ab Inkrafttreten (`18. 7. 2024`) dem allgemeinen Grundsatz zur
    Verhinderung der Vernichtung unverkaufter Verbraucherprodukte?
    Entscheidend: Art. 23 kennt **keine** Befreiung für Kleinst-, Klein- oder mittlere Unternehmen! -/
def unterliegtArt23Grundsatz (lesart : AdressatArt23Lesart) (stichtag : DatumZahl)
    (_groesse : Unternehmensgroesse) (istWirtschaftsteilnehmerArt2Nr46 : Bool)
    (sonstigerWertschopfungsAkteur : Bool) : Ergebnis :=
  if stichtag < stichtagInkrafttreten then .nein
  else if istWirtschaftsteilnehmerArt2Nr46 then .ja
  else
    match lesart with
    | .einheitlichWirtschaftsteilnehmerEnFr => .nein
    | .weiterDeWortlautWirtschaftsakteure =>
      if sonstigerWertschopfungsAkteur then .offen else .nein

/-- Auslegungslesart zur **echten DE vs. EN und FR Sprachdivergenz in Art. 24 Abs. 1 Unterabs. 1
    Buchst. d ESPR**:
    * **DE (`02024R1781-20240628`, auch nach C1–C3 unberichtigt):** „die Maßnahmen, die zum Zwecke
      der Verhinderung der Vernichtung unverkaufter Verbraucherprodukte **geplant wurden**.“
    * **EN (`02024R1781-20240628`):** „measures **taken** and measures **planned** for the purpose
      of preventing the destruction of unsold consumer products.“
    * **FR (`02024R1781-20240628`):** „les mesures **prises** et les mesures **prévues** visant à
      prévenir la destruction des produits de consommation invendus.“ -/
inductive OffenlegungMassnahmenLesart where
  /-- Isolierter deutscher Wortlaut: verlangt nur die Offenlegung *geplanter* Maßnahmen. -/
  | deWortlautNurGeplant
  /-- Unionsrechtlich maßgebliche EN- und FR-Fassung (auch in ErwG 1 DVO (EU) 2026/2): verlangt
      kumulativ *bereits ergriffene* UND *geplante* Maßnahmen. -/
  | enFrErgriffenUndGeplant
deriving DecidableEq, Repr

/-- Art. 24 Abs. 1 Buchst. d: Genügt eine Offenlegung den Anforderungen an die Darstellung der
    Verhinderungsmaßnahmen je nach Sprachlesart? -/
def offenlegungArt24BuchstDKonform (lesart : OffenlegungMassnahmenLesart)
    (ergriffeneMassnahmenOffengelegt : Bool) (geplanteMassnahmenOffengelegt : Bool) : Bool :=
  match lesart with
  | .deWortlautNurGeplant => geplanteMassnahmenOffengelegt
  | .enFrErgriffenUndGeplant => ergriffeneMassnahmenOffengelegt && geplanteMassnahmenOffengelegt

/-- Art. 24 Abs. 1 UAbs. 4–5 i. V. m. Art. 25 Abs. 5 UAbs. 2: Besteht zum `stichtag` die
    jährliche Offenlegungspflicht für entsorgte unverkaufte Verbraucherprodukte?
    * Großunternehmen: ab Inkrafttreten (erste Offenlegung für das erste vollständige
      Geschäftsjahr unter Geltung der Verordnung).
    * Mittlere Unternehmen: erst ab `19. 7. 2030` (`20300719`).
    * Kleinst- und Kleinunternehmen: dauerhaft befreit, außer wenn ein delegierter Rechtsakt nach
      Art. 25 Abs. 5 UAbs. 2 die Pflicht wegen Umgehungsanhaltspunkten erstreckt. -/
def offenlegungspflichtArt24Gilt (stichtag : DatumZahl) (groesse : Unternehmensgroesse)
    (entsorgtUnverkaufteVerbraucherprodukte : Bool)
    (delegierteKmuErstreckungArt25Abs5 : Bool) : Bool :=
  if stichtag < stichtagInkrafttreten || !entsorgtUnverkaufteVerbraucherprodukte then false
  else
    match groesse with
    | .gross => true
    | .mittel => stichtag ≥ stichtagMittlereUnternehmen
    | .kleinst | .klein => delegierteKmuErstreckungArt25Abs5

/-- Art. 24 Abs. 2: Einhaltung der 30-Tage-Frist zur Übermittlung von Nachweisunterlagen auf
    Anfrage der Kommission oder einer zuständigen nationalen Behörde. -/
def nachweisFristKonformArt24Abs2 (tage : Nat) : Bool :=
  tage ≤ fristNachweisEntsorgungTageArt24Abs2

/-- Art. 2 Buchst. h DelVO (EU) 2026/296: Gewählter Kanal für das achtwöchige Spendenangebot.
    Der Normtext stellt zwei gleichwertige Alternativen nebeneinander (`entweder ... oder` /
    `either ... or` / `soit ... soit`): direkte Ansprache von mindestens drei geeigneten
    sozialwirtschaftlichen Einrichtungen in der Union **oder** Veröffentlichung auf einer leicht
    zugänglichen Seite der eigenen Website (ohne Pflicht zur direkten Ansprache einer Einrichtung!). -/
inductive SpendenangebotKanalArt2h where
  /-- Direktangebot an mindestens `3` geeignete sozialwirtschaftliche Einrichtungen mit Sitz in der
      Union. -/
  | direktAnSozialwirtschaft (anzahlGeeigneteEuEinrichtungen : Nat)
  /-- Angebot über eine leicht zugängliche Seite auf der eigenen Website des Wirtschaftsteilnehmers
      (keine direkte Ansprache sozialwirtschaftlicher Einrichtungen erforderlich). -/
  | leichtZugaenglicheWebsiteSeite (leichtZugaenglich : Option Bool)
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Spendenangebot-Ausnahme nach **Art. 2 Buchst. h i. V. m. Art. 3
    Buchst. g DelVO (EU) 2026/296**. -/
structure SpendenangebotArt2hLage where
  /-- Art. 2 Buchst. h Eingangssatz: Nur anwendbar, wenn keiner der Umstände nach Buchst. a bis g
      zutrifft (d. h. typischerweise für vollständig mangelfreie, unbeschädigte, verkehrsfähige
      Anhang-VII-Produkte). -/
  keinerDerUmstaendeABisG : Bool
  /-- Gewählter Angebotskanal (Direktangebot an ≥ 3 Einrichtungen ODER eigene Website-Seite). -/
  kanal : SpendenangebotKanalArt2h
  /-- Angebotsdauer in vollen Wochen (gesetzliche Mindestdauer: `8` Wochen). -/
  dauerWochen : Nat
  /-- Wurde das Spendenangebot innerhalb des Zeitraums angenommen? (`false` = nicht angenommen). -/
  angebotAngenommen : Bool
  /-- Art. 2 Einleitung i. V. m. Art. 3 Buchst. g DelVO (EU) 2026/296: Kann der Nachweis für das
      Spendenangebot (5 Jahre Aufbewahrung, elektronische Übermittlung binnen 30 Tagen) vorgelegt
      werden? -/
  nachweisArt3gVorhanden : Option Bool := none
deriving DecidableEq, Repr

/-- Art. 2 Buchst. h i. V. m. Art. 3 Buchst. g DelVO (EU) 2026/296: Sind sämtliche Voraussetzungen
    der Spendenangebot-Ausnahme erfüllt? -/
def spendenAusnahmeArt2hErfuellt (s : SpendenangebotArt2hLage) : Ergebnis :=
  if !s.keinerDerUmstaendeABisG || s.dauerWochen < spendenangebotMindestdauerWochenDelVO2026_296 ||
     s.angebotAngenommen then
    .nein
  else
    let kanalOk : Ergebnis :=
      match s.kanal with
      | .direktAnSozialwirtschaft n =>
        boolZuErgebnis (n ≥ spendenangebotMindestEinrichtungenDelVO2026_296)
      | .leichtZugaenglicheWebsiteSeite zugaenglich =>
        optionBoolZuErgebnis zugaenglich
    ergebnisUnd kanalOk (optionBoolZuErgebnis s.nachweisArt3gVorhanden)

/-- Vollständiger Ausnahmekatalog nach **Art. 2 Buchst. a–j DelVO (EU) 2026/296** (erlassen auf
    Grundlage von Art. 25 Abs. 5 ESPR, anwendbar seit **19. 7. 2026** gemäß Art. 6 DelVO 2026/296).
    Hinweis zu ErwG 3 DelVO (EU) 2026/296: Auch beim Eingreifen einer Ausnahme ist die Vernichtung
    nach der Abfallhierarchie des Art. 4 RL 2008/98/EG durchzuführen (Vorrang des Recyclings vor
    sonstiger Verwertung einschl. energetischer Verwertung und Beseitigung). -/
inductive VernichtungsAusnahmeDelVO2026_296 where
  | keineAusnahme
  /-- Art. 2 Buchst. a: Gefährliches Produkt i. S. d. VO (EU) 2023/988 (GPSR). -/
  | gefaehrlichesProduktGPSR_a
  /-- Art. 2 Buchst. b: Nicht zwecktauglich wegen sonstiger Nichtkonformität mit Unions- oder
      nationalem Recht (z. B. Zwangsarbeit, ErwG 5); Vernichtung gesetzlich vorgeschrieben oder
      geeignete/verhältnismäßige Korrekturmaßnahme. -/
  | sonstigeRechtsNichtkonformitaet_b
  /-- Art. 2 Buchst. c: Festgestellte Verletzung von Rechten des geistigen Eigentums. -/
  | verletzungGeistigenEigentums_c
  /-- Art. 2 Buchst. d: Abgelaufene gültige und durchsetzbare IP-Lizenz oder vertragliche
      Vertriebsbeschränkung (mit Verhältnismäßigkeitsnachweis). -/
  | abgelaufeneIpLizenz_d
  /-- Art. 2 Buchst. e: Ungeeignet zur Vorbereitung zur Wiederverwendung/Wiederaufarbeitung, weil
      Entfernung/dauerhafte Unzugänglichmachung von Etiketten, Logos oder Produktgestaltungsmerkmalen
      (i) IP-geschützt oder (ii) unangemessen technisch nicht machbar ist. -/
  | nichtEntfernbareMerkmale_e
  /-- Art. 2 Buchst. f: Physische Beschädigung, Verschlechterung oder Kontaminierung einschl.
      Hygienemängel; Reparatur/Aufarbeitung technisch nicht machbar oder nicht kosteneffizient
      (Art. 1 Nr. 2). -/
  | beschaedigungOderHygiene_f
  /-- Art. 2 Buchst. g: Gestaltungs- oder Herstellungsfehler, bei denen Reparatur technisch nicht
      machbar ist. -/
  | gestaltungsOderHerstellungsfehler_g
  /-- Art. 2 Buchst. h: Erfolgloses 8-Wochen-Spendenangebot (direkt an ≥ 3 sozialwirtschaftliche
      Einrichtungen in der Union ODER über leicht zugängliche Seite der eigenen Website), subsidiär
      zu Buchst. a–g. -/
  | spendenangebotGescheitert_h (lage : SpendenangebotArt2hLage)
  /-- Art. 2 Buchst. i: Spende von einer sozialwirtschaftlichen Einrichtung in der Union angenommen,
      aber kein Abnehmer gefunden. -/
  | sozialwirtschaftKeinAbnehmer_i
  /-- Art. 2 Buchst. j: Produkt nach Vorbereitung zur Wiederverwendung durch Abfallbehandlungseinrichtung
      auf dem Markt bereitgestellt, aber kein Abnehmer gefunden. -/
  | wiederverwendungKeinAbnehmer_j
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des Vernichtungsverbots nach Art. 25 Abs. 1, 2 und 5 ESPR i. V. m.
    **DelVO (EU) 2026/296** (Art. 2 Buchst. a–j, Art. 3, Art. 6). -/
structure VernichtungsLageArt25 where
  stichtag : DatumZahl
  groesse : Unternehmensgroesse
  kategorie : AnhangVIIKategorie
  behandlungsweg : Behandlungsweg
  istUnverkauftesVerbraucherprodukt : Bool
  /-- Art. 25 Abs. 2: Wurden die Produkte einem an sich nicht dem Verbot unterliegenden
      Wirtschaftsteilnehmer zum Zwecke der Umgehung des Verbots geliefert? -/
  zumZweckeDerUmgehungGeliefert : Bool := false
  /-- Art. 25 Abs. 5 UAbs. 2: Erstreckt ein delegierter Rechtsakt das Verbot auf Kleinst- und
      Kleinunternehmen? (Stand 11. 12. 2026: bislang nicht erlassen.) -/
  delegierteKmuErstreckungArt25Abs5 : Bool := false
  /-- Art. 25 Abs. 5 UAbs. 1 i. V. m. Art. 2 Buchst. a–j DelVO (EU) 2026/296: Einschlägiger
      Ausnahmetatbestand (anwendbar seit 19. 7. 2026). -/
  ausnahmeGrund : VernichtungsAusnahmeDelVO2026_296 := .keineAusnahme
  /-- Für Buchst. a–g, i, j: Sind die materiellen Voraussetzungen des jeweiligen Ausnahmegrundes
      erfüllt? Bewusst als ehrlicher Default `none` (→ `.offen`), kein harter `some false`-Default!
      (Bei `.spendenangebotGescheitert_h` erfolgt die detaillierte Prüfung über `spendenAusnahmeArt2hErfuellt`.) -/
  ausnahmeVoraussetzungenErfuellt : Option Bool := none
  /-- Art. 2 Einleitung i. V. m. Art. 3 DelVO (EU) 2026/296: Können die erforderlichen Unterlagen
      (5 Jahre Aufbewahrung, elektronische Vorlage binnen 30 Tagen) vorgelegt werden?
      (Bei `.spendenangebotGescheitert_h` über `SpendenangebotArt2hLage.nachweisArt3gVorhanden`.) -/
  art3DokumentationVorlegbar : Option Bool := none
deriving DecidableEq, Repr

/-- Art. 25 Abs. 1, 2 und 5 ESPR i. V. m. Art. 2, 3 und 6 DelVO (EU) 2026/296: Ist die konkrete
    Behandlung eines Produkts nach Art. 25 ESPR **verboten** (`.ja` = verboten; `.nein` = nicht
    durch Art. 25 verboten; `.offen` = Ausnahme- oder Dokumentationslage ungeklärt)? -/
def vernichtungVerbotenArt25 (v : VernichtungsLageArt25) : Ergebnis :=
  if !v.istUnverkauftesVerbraucherprodukt || !inAnhangVII v.kategorie ||
     !istVernichtungArt2Nr34 v.behandlungsweg then
    .nein
  else if v.stichtag < stichtagVernichtungsverbotGross then
    .nein
  else
    let persoenlichErfasst : Bool :=
      match v.groesse with
      | .gross => true
      | .mittel => v.stichtag ≥ stichtagMittlereUnternehmen || v.zumZweckeDerUmgehungGeliefert
      | .kleinst | .klein => v.delegierteKmuErstreckungArt25Abs5 || v.zumZweckeDerUmgehungGeliefert
    if !persoenlichErfasst then .nein
    else
      match v.ausnahmeGrund with
      | .keineAusnahme => .ja
      | .spendenangebotGescheitert_h lage =>
        ergebnisNicht (spendenAusnahmeArt2hErfuellt lage)
      | _ =>
        ergebnisNicht
          (ergebnisUnd (optionBoolZuErgebnis v.ausnahmeVoraussetzungenErfuellt)
            (optionBoolZuErgebnis v.art3DokumentationVorlegbar))

/-! ## 2. Pflichten der Wirtschaftsteilnehmer (Art. 27–34, Art. 36, Art. 40, Art. 43–46) -/

/-- Die sechs gesetzlichen Rollen der Wirtschaftsteilnehmer nach Art. 2 Nr. 46 ESPR. -/
inductive WirtschaftsteilnehmerRolle where
  | hersteller
  | bevollmaechtigter
  | importeur
  | vertreiber
  | haendler
  | fulfilmentDienstleister
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Hersteller-Vorabpflichten vor Inverkehrbringen oder Inbetriebnahme
    (Art. 27 Abs. 1–2, 5–7, Art. 43–46). -/
structure HerstellerVorabLageArt27 where
  leistungsanforderungenErfuellt : Option Bool
  informationsanforderungenArt7Erfuellt : Bool
  dppErforderlich : Bool
  dppUndSicherungskopieDrittdienstleisterVorhanden : Bool
  konformitaetsbewertungUndTechDokuErstellt : Bool
  euKonformitaetserklaerungAusgestellt : Bool
  ceOderAlternativeKennzeichnungAngebracht : Bool
  identifikationUndKontaktdatenAngebracht : Bool
  digitaleGebrauchsanleitungUndPapierSicherheitshinweise : Bool
deriving DecidableEq, Repr

/-- Art. 27 Abs. 1–2, 5–7: Darf der Hersteller das Produkt in Verkehr bringen oder in Betrieb
    nehmen? -/
def herstellerDarfInVerkehrBringenArt27 (h : HerstellerVorabLageArt27) : Ergebnis :=
  let dppOk := !h.dppErforderlich || h.dppUndSicherungskopieDrittdienstleisterVorhanden
  if !h.informationsanforderungenArt7Erfuellt || !dppOk ||
     !h.konformitaetsbewertungUndTechDokuErstellt ||
     !h.euKonformitaetserklaerungAusgestellt ||
     !h.ceOderAlternativeKennzeichnungAngebracht ||
     !h.identifikationUndKontaktdatenAngebracht ||
     !h.digitaleGebrauchsanleitungUndPapierSicherheitshinweise then
    .nein
  else
    optionBoolZuErgebnis h.leistungsanforderungenErfuellt

/-- Art. 27 Abs. 3, Art. 28 Abs. 2 Buchst. a, Art. 29 Abs. 7, Art. 36 Abs. 2: Einhaltung der
    Aufbewahrungsfrist für technische Unterlagen, EU-Konformitätserklärung und
    Lieferketten-Rückverfolgbarkeit (Regel: `10 Jahre`, sofern der delegierte Rechtsakt keinen
    anderen Zeitraum festlegt). -/
def aufbewahrungsFristKonform (bereitgehaltenJahre : Nat)
    (abweichendeFristImDelegiertenAkt : Option Nat := none) : Bool :=
  let soll := abweichendeFristImDelegiertenAkt.getD regelAufbewahrungJahre
  bereitgehaltenJahre ≥ soll

/-- Art. 27 Abs. 7 UAbs. 5: Anspruch des Verbrauchers auf unentgeltliche Papierfassung der
    digitalen Gebrauchsanleitung (Verlangen beim Kauf oder bis `6 Monate` nach Kauf; Lieferung
    binnen `1 Monat` unentgeltlich). -/
def papierGebrauchsanleitungAnspruchArt27Abs7 (istVerbraucher : Bool)
    (monateSeitKauf : Nat) : Bool :=
  istVerbraucher && monateSeitKauf ≤ 6

/-- Art. 27 Abs. 9: Zulässigkeit der Speicherdauer im Hersteller-Beschwerdeverzeichnis
    (Höchstgrenze `5 Jahre`; innerhalb ≤ 5 Jahre nur solange erforderlich). -/
def beschwerdeSpeicherungKonformArt27Abs9 (jahreSeitEingang : Nat)
    (fuerZweckeVerordnungErforderlich : Option Bool) : Ergebnis :=
  if jahreSeitEingang > hoechstspeicherBeschwerdenJahreArt27Abs9 then .nein
  else optionBoolZuErgebnis fuerZweckeVerordnungErforderlich

/-- Art. 27 Abs. 10, Art. 28 Abs. 2 Buchst. c, Art. 29 Abs. 8, Art. 30 Abs. 5, Art. 36 Abs. 2:
    Einhaltung der 15-Tage-Frist zur Übermittlung von Unterlagen an nationale Behörden. -/
def behoerdenVorlageFristKonform (tage : Nat) : Bool :=
  tage ≤ fristBehoerdenVorlageTage

/-- Art. 28 Abs. 1–2: Ist die Beauftragung eines Bevollmächtigten zulässig und vollständig?
    Pflichten nach Art. 27 Abs. 1 und Erstellung der technischen Unterlagen dürfen **nicht**
    übertragen werden; Mindestaufgaben Buchst. a–d (Aufbewahrung, Kooperation, 15-Tage-Vorlage,
    Mandatsbeendigung bei Herstellerverstoß) müssen enthalten sein. -/
def bevollmaechtigterAuftragKonformArt28 (schriftlicherAuftrag : Bool)
    (inUnionAnsaessig : Bool) (uebertraegtArt27Abs1OderTechDokuErstellung : Bool)
    (mindestaufgabenADEnthalten : Bool) : Bool :=
  schriftlicherAuftrag && inUnionAnsaessig &&
    !uebertraegtArt27Abs1OderTechDokuErstellung && mindestaufgabenADEnthalten

/-- Art. 29 Abs. 1–3: Darf ein Importeur das Produkt in Verkehr bringen? -/
def importeurDarfInVerkehrBringenArt29 (herstellerKonformitaetUndDppGeprueft : Bool)
    (ceUndHerstellerAngabenVorhanden : Bool) (eigeneKontaktdatenImDppUndAufProdukt : Bool)
    (digitaleAnleitungInMitgliedstaatSprache : Bool) (grundZurAnnahmeNichtkonform : Bool) : Bool :=
  herstellerKonformitaetUndDppGeprueft && ceUndHerstellerAngabenVorhanden &&
    eigeneKontaktdatenImDppUndAufProdukt && digitaleAnleitungInMitgliedstaatSprache &&
    !grundZurAnnahmeNichtkonform

/-- Art. 30 Abs. 2–3: Darf ein Vertreiber das Produkt auf dem Markt bereitstellen? -/
def vertreiberDarfBereitstellenArt30 (ceEtikettOderDppGeprueft : Bool)
    (unterlagenUndAnleitungGeprueft : Bool) (herstellerUndImporteurAngabenGeprueft : Bool)
    (grundZurAnnahmeNichtkonform : Bool) : Bool :=
  ceEtikettOderDppGeprueft && unterlagenUndAnleitungGeprueft &&
    herstellerUndImporteurAngabenGeprueft && !grundZurAnnahmeNichtkonform

/-- Auslegungslesart zur **DE-Fristdivergenz zwischen Art. 10 Abs. 3 Buchst. b („fünf Arbeitstagen“)
    und Art. 32 Abs. 1 Buchst. b („fünf Werktagen“)** (während EN in beiden Normen `working days`
    und FR in beiden Normen `jours ouvrables` verwenden):
    * `unionsrechtlichVO1182_71`: Einheitlich Arbeitstage i. S. d. Art. 2 Abs. 2 VO (EWG, Euratom)
      Nr. 1182/71 (ohne Samstage, Sonntage und Feiertage).
    * `deWortlautSamstagAlsWerktag`: Im isolierten deutschen Wortlaut würde „Werktag“ in Art. 32
      Abs. 1 Buchst. b traditionell den Samstag mitzählen und die Frist faktisch verkürzen. -/
inductive FristArt10VsArt32Lesart where
  | unionsrechtlichVO1182_71
  | deWortlautSamstagAlsWerktag
deriving DecidableEq, Repr

/-- Prüft die Einhaltung der 5-Tage-Frist zur Etikettenbereitstellung nach Art. 32 Abs. 1 Buchst. b
    ESPR unter Berücksichtigung eines in den Zeitraum fallenden Samstags:
    * Unter `unionsrechtlichVO1182_71` (wie EN `working days`, FR `jours ouvrables` und Art. 10
      Abs. 3 Buchst. b „Arbeitstage“) zählen Samstage nicht mit (`arbeitstageOhneSamstag ≤ 5`).
    * Unter isoliertem deutschem Wortlaut „Werktagen“ zählen Samstage mit
      (`arbeitstageOhneSamstag + enthalteneSamstage ≤ 5`). -/
def etikettenFristKonformArt32Abs1b (lesart : FristArt10VsArt32Lesart)
    (arbeitstageOhneSamstag : Nat) (enthalteneSamstage : Nat) : Bool :=
  match lesart with
  | .unionsrechtlichVO1182_71 => arbeitstageOhneSamstag ≤ fristEtikettenBereitstellungTageArt32
  | .deWortlautSamstagAlsWerktag =>
    arbeitstageOhneSamstag + enthalteneSamstage ≤ fristEtikettenBereitstellungTageArt32

/-- Auslegungslesart zum **Redaktionsfehler in Art. 31 Abs. 3 Buchst. a und b ESPR** (identisch in
    DE, EN und FR): Händler müssen die „Etiketten gemäß Artikel 32 Absatz 1 Buchstabe b oder c“
    darbieten bzw. in Werbung referenzieren; Art. 32 Abs. 1 Buchst. c betrifft jedoch gar keine
    Etikettenbereitstellung, sondern die Richtigkeit und technische Dokumentation — bereitgestellt
    werden Etiketten nach **Buchstabe a** (gedruckt je Einheit) und **Buchstabe b** (auf
    Händleranforderung binnen 5 Tagen)!
    Hinweis: Art. 32 Abs. 1 Buchst. b gewährt dem Händler stets einen Anspruch auf Nachlieferung
    von Etiketten, was die materielle Auswirkung des Fehlverweises abfedert (`W1`). -/
inductive Art31Abs3VerweisLesart where
  | strengerWortlautBuchstBOderC
  | teleologischBuchstAOderB
deriving DecidableEq, Repr

/-- Herkunft des Etiketts nach Art. 32 Abs. 1 Buchst. a–c ESPR. -/
inductive EtikettenHerkunftArt32Abs1 where
  /-- Buchst. a: Gedrucktes Etikett je Produkteinheit mitgeliefert. -/
  | mitgeliefertBuchstA
  /-- Buchst. b: Gedrucktes oder digitales Etikett auf Händleraufforderung binnen 5 Tagen. -/
  | aufAufforderungBuchstB
  /-- Buchst. c: Bloße Richtigkeits- und Dokumentationspflicht (kein Etikettenbereitstellungsweg). -/
  | richtigkeitUndDokuBuchstC
deriving DecidableEq, Repr

/-- Erfasst die Darbietungspflicht des Händlers nach Art. 31 Abs. 3 Buchst. a–b ein Etikett der
    jeweiligen Herkunft (mit optionaler Berücksichtigung der Auffangwirkung des Art. 32 Abs. 1
    Buchst. b)? -/
def art31Abs3DarbietungPflicht (lesart : Art31Abs3VerweisLesart)
    (herkunft : EtikettenHerkunftArt32Abs1) : Bool :=
  match lesart, herkunft with
  | .strengerWortlautBuchstBOderC, .mitgeliefertBuchstA => false
  | .strengerWortlautBuchstBOderC, .aufAufforderungBuchstB => true
  | .strengerWortlautBuchstBOderC, .richtigkeitUndDokuBuchstC => true
  | .teleologischBuchstAOderB, .mitgeliefertBuchstA => true
  | .teleologischBuchstAOderB, .aufAufforderungBuchstB => true
  | .teleologischBuchstAOderB, .richtigkeitUndDokuBuchstC => false

/-- Art. 34: Wann gelten Importeure oder Vertreiber kraft gesetzlicher Fiktion als Hersteller? -/
def herstellerfiktionArt34 (unterEigenemNamenOderMarkeInVerkehr : Bool)
    (konformitaetsBeeintraechtigendeVeraenderung : Bool) : Bool :=
  unterEigenemNamenOderMarkeInVerkehr || konformitaetsBeeintraechtigendeVeraenderung

/-- Art. 40 Abs. 2–5: Zulässigkeit im Hinblick auf Umgehung, Prüfzykluserkennung und
    Software- oder Firmware-Aktualisierungen.
    Wichtig: Eine Verschlechterung der Produktleistung **unter** die zum Zeitpunkt des
    Inverkehrbringens geltenden Ökodesign-Anforderungen ist nach Art. 40 Abs. 5 UAbs. 2 **auch mit
    ausdrücklicher Kundenzustimmung** absolut unzulässig! -/
def softwareUpdateKonformArt40Abs5 (verschlechtertUeberAkzeptablesMass : Bool)
    (ausdruecklicheKundenzustimmungVorher : Bool)
    (unterschreitetGeltendeOekodesignAnforderungen : Bool)
    (ablehnungFuehrtZuAenderung : Bool) : Bool :=
  if unterschreitetGeltendeOekodesignAnforderungen || ablehnungFuehrtZuAenderung then false
  else if verschlechtertUeberAkzeptablesMass then ausdruecklicheKundenzustimmungVorher
  else true

/-! ## 3. Online-Marktplätze, Online-Suchmaschinen (Art. 35) & Umweltorientierte Vergabe (Art. 65) -/

/-- Pflichtentyp im Rahmen des Art. 35 ESPR (Überschrift: „Pflichten von Anbietern von
    Online-Marktplätzen und Online-Suchmaschinen“).
    * Abs. 1 UAbs. 1 erklärt Art. 11 DSA (gilt auch für Online-Suchmaschinen!) und Art. 30 DSA
      (gilt nur für Online-Marktplätze) für Zwecke der ESPR für anwendbar.
    * Abs. 1 UAbs. 2 (Kooperation), Abs. 2 (Entfernungsanordnungen nach Art. 9 DSA) und Abs. 3
      (zentrale Kontaktstelle für Marktüberwachungsbehörden) adressieren im operativen Text
      ausschließlich Anbieter von Online-Marktplätzen. -/
inductive Art35PflichtTyp where
  | kontaktstelleArt11DSA
  | kybcArt30DSA
  | kooperationUndMarktueberwachungArt35Abs1Bis3
deriving DecidableEq, Repr

/-- Art. 35 Abs. 1–3: Grundpflichten eines Anbieters eines Online-Marktplatzes im Rahmen der
    ESPR (Art. 11 & 30 DSA, Kooperation auf Behördenaufforderung, Befolgung von
    Entfernungsanordnungen nach Art. 9 DSA und Einrichtung einer zentralen Kontaktstelle). -/
structure OnlineMarktplatzLageArt35 where
  kontaktstelleFuerMarktueberwachungEingerichtet : Bool
  kooperiertAufAufforderungImKonkretenFall : Option Bool
  befolgtAnordnungNachArt9Dsa : Option Bool
deriving DecidableEq, Repr

/-- Art. 35 Abs. 1–3: Erfüllt der Anbieter eines Online-Marktplatzes die eigenständigen
    ESPR-Marktplatzpflichten? -/
def onlineMarktplatzKonformArt35 (m : OnlineMarktplatzLageArt35) : Ergebnis :=
  if !m.kontaktstelleFuerMarktueberwachungEingerichtet then .nein
  else ergebnisUnd (optionBoolZuErgebnis m.kooperiertAufAufforderungImKonkretenFall)
    (optionBoolZuErgebnis m.befolgtAnordnungNachArt9Dsa)

/-- Art. 65 Abs. 3 UAbs. 4 (GPP): Liegt die in einem **Durchführungsrechtsakt der Kommission**
    festzulegende *Mindestgewichtung* umweltorientierter Zuschlagskriterien im gesetzlichen
    Korridor von `15 %` bis `30 %`?
    (Hinweis: Dieser Korridor begrenzt die im Durchführungsrechtsakt vorzuschreibende
    Mindestgewichtung, nicht die Befugnis einer Vergabestelle, eine höhere Gewichtung — z. B.
    `40 %` — anzuwenden!) -/
def gppMindestgewichtungImDurchfuehrungsaktKonformArt65 (mindestGewichtungProzent : Nat) : Bool :=
  mindestGewichtungProzent ≥ 15 && mindestGewichtungProzent ≤ 30

/-- Art. 65 Abs. 3 UAbs. 4 (GPP): Erfüllt die von einer **Vergabestelle** gewählte konkrete
    Gewichtung die im Durchführungsrechtsakt festgelegte Mindestgewichtung (z. B. `40 % ≥ 30 %`)? -/
def gppVergabestelleGewichtungKonformArt65 (festgelegteMindestgewichtungProzent : Nat)
    (vergabeGewichtungProzent : Nat) : Bool :=
  vergabeGewichtungProzent ≥ festgelegteMindestgewichtungProzent

/-- Art. 65 Abs. 3 UAbs. 5 (GPP, i. d. F. C2 `32024R1781R(02)`): Erfüllt eine
    Beschaffungs-Zielvorgabe den gesetzlichen Mindestanteil von `50 %`? -/
def gppZielvorgabeAnteilKonformArt65 (anteilProzent : Nat) : Bool :=
  anteilProzent ≥ 50

/-! ## Beidseitige Stichtags-, Größen- und Schwellentheoreme -/

/-- Art. 2 Nr. 34: Recycling und energetische Verwertung gelten als „Vernichtung“, Vorbereitung zur
    Wiederverwendung und Instandsetzung bzw. Wiederaufarbeitung hingegen nicht. -/
theorem vernichtungsbegriff_art2_nr34_abgrenzung :
    istVernichtungArt2Nr34 .vorbereitungZurWiederverwendung = false ∧
    istVernichtungArt2Nr34 .instandsetzungOderWiederaufarbeitung = false ∧
    istVernichtungArt2Nr34 .recycling = true ∧
    istVernichtungArt2Nr34 .sonstigeVerwertungInklEnergie = true ∧
    istVernichtungArt2Nr34 .beseitigung = true := by
  decide

/-- Art. 25 Abs. 1: Beidseitiger Stichtags-Cliff für Großunternehmen bei Anhang-VII-Bekleidung
    (`18. 7. 2026` noch nicht verboten vs. `19. 7. 2026` verboten). -/
theorem vernichtungsverbot_gross_stichtag_cliff :
    vernichtungVerbotenArt25
      { stichtag := 20260718, groesse := .gross, kategorie := .kleidungGewirke61,
        behandlungsweg := .beseitigung, istUnverkauftesVerbraucherprodukt := true } = .nein ∧
    vernichtungVerbotenArt25
      { stichtag := 20260719, groesse := .gross, kategorie := .kleidungGewirke61,
        behandlungsweg := .beseitigung, istUnverkauftesVerbraucherprodukt := true } = .ja := by
  decide

/-- Art. 25 Abs. 1 UAbs. 3: Beidseitiger Stichtags-Cliff für mittlere Unternehmen
    (`18. 7. 2030` noch befreit vs. `19. 7. 2030` verboten). -/
theorem vernichtungsverbot_mittel_stichtag_cliff :
    vernichtungVerbotenArt25
      { stichtag := 20300718, groesse := .mittel, kategorie := .schuhe6401Bis6405,
        behandlungsweg := .recycling, istUnverkauftesVerbraucherprodukt := true } = .nein ∧
    vernichtungVerbotenArt25
      { stichtag := 20300719, groesse := .mittel, kategorie := .schuhe6401Bis6405,
        behandlungsweg := .recycling, istUnverkauftesVerbraucherprodukt := true } = .ja := by
  decide

/-- Art. 25 Abs. 1 UAbs. 2 vs. Abs. 2: Kleinst- und Kleinunternehmen sind dauerhaft vom Verbot
    ausgenommen — außer bei Umgehungslieferung nach Art. 25 Abs. 2! -/
theorem vernichtungsverbot_kleinunternehmen_und_umgehung :
    vernichtungVerbotenArt25
      { stichtag := 20350101, groesse := .klein, kategorie := .kleidungSonstige62,
        behandlungsweg := .beseitigung, istUnverkauftesVerbraucherprodukt := true,
        zumZweckeDerUmgehungGeliefert := false } = .nein ∧
    vernichtungVerbotenArt25
      { stichtag := 20260719, groesse := .klein, kategorie := .kleidungSonstige62,
        behandlungsweg := .beseitigung, istUnverkauftesVerbraucherprodukt := true,
        zumZweckeDerUmgehungGeliefert := true } = .ja := by
  decide

/-- Art. 24 Abs. 1 UAbs. 4–5: Beidseitiger Stichtags-Cliff der Offenlegungspflicht für mittlere
    Unternehmen (`18. 7. 2030` vs. `19. 7. 2030`) bei dauerhafter Befreiung von Kleinst- und
    Kleinunternehmen. -/
theorem offenlegung_mittel_und_klein_cliff :
    offenlegungspflichtArt24Gilt 20300718 .mittel true false = false ∧
    offenlegungspflichtArt24Gilt 20300719 .mittel true false = true ∧
    offenlegungspflichtArt24Gilt 20350101 .kleinst true false = false := by
  decide

/-- Art. 24 Abs. 1 Buchst. d: Bewiesene DE vs. EN und FR Sprachdivergenz — legt ein Unternehmen
    nur *geplante*, nicht aber bereits *ergriffene* Verhinderungsmaßnahmen offen, genügt dies
    dem deutschen Wortlaut (`true`), verstößt aber gegen die EN- und FR-Fassung (`false`). -/
theorem art24_1_d_sprachdivergenz_de_vs_en_fr :
    offenlegungArt24BuchstDKonform .deWortlautNurGeplant false true = true ∧
    offenlegungArt24BuchstDKonform .enFrErgriffenUndGeplant false true = false := by
  decide

/-- Art. 23 vs. Art. 24–25: Der allgemeine Verhinderungsgrundsatz des Art. 23 gilt ab Inkrafttreten
    auch für Kleinstunternehmen — ohne jede KMU-Ausnahme. -/
theorem art23_gilt_auch_fuer_kleinstunternehmen :
    unterliegtArt23Grundsatz .einheitlichWirtschaftsteilnehmerEnFr 20240718 .kleinst true false = .ja := rfl

/-- Art. 24 Abs. 2: Beidseitiger 30-Tage-Cliff für Behördennachweise. -/
theorem nachweisfrist_30_tage_cliff :
    nachweisFristKonformArt24Abs2 30 = true ∧
    nachweisFristKonformArt24Abs2 31 = false := by
  decide

/-- Art. 27 Abs. 3, 7, 9, 10: Beidseitige Frist-Cliffs für Hersteller (10 Jahre Aufbewahrung,
    6 Monate Papierkopie-Verlangen, 5 Jahre Höchstspeicherung Beschwerden, 15 Tage Vorlage). -/
theorem hersteller_fristen_cliffs :
    aufbewahrungsFristKonform 9 = false ∧
    aufbewahrungsFristKonform 10 = true ∧
    papierGebrauchsanleitungAnspruchArt27Abs7 true 6 = true ∧
    papierGebrauchsanleitungAnspruchArt27Abs7 true 7 = false ∧
    beschwerdeSpeicherungKonformArt27Abs9 5 (some true) = .ja ∧
    beschwerdeSpeicherungKonformArt27Abs9 6 (some true) = .nein ∧
    behoerdenVorlageFristKonform 15 = true ∧
    behoerdenVorlageFristKonform 16 = false := by
  decide

/-- Art. 25 Abs. 5 ESPR i. V. m. Art. 2 Buchst. a–j & Art. 3 DelVO (EU) 2026/296:
    1. Ohne Angabe der Ausnahmevoraussetzungen bzw. Art.-3-Dokumentation bleibt die Rechtslage
       ehrlich `.offen` (kein harter Default `some false`).
    2. **Gegenbeispiel zu Art. 2 Buchst. h DelVO (EU) 2026/296 (8-Wochen-Website-Spendenangebot):**
       Selbst für vollständig unbeschädigte, mangelfreie Anhang-VII-Bekleidung eines
       Großunternehmens (`keinerDerUmstaendeABisG = true`) hebt ein achtwöchiges Angebot auf einer
       leicht zugänglichen Seite der **eigenen Website** — **ohne direkte Ansprache auch nur einer
       einzigen sozialwirtschaftlichen Einrichtung** — bei Nichtannahme und vorhandenem
       Art.-3-Buchst.-g-Nachweis das Vernichtungsverbot des Art. 25 Abs. 1 vollständig auf
       (`.nein`).
    3. Beidseitige Schwellen-Cliffs: `7` Wochen (verboten `.ja`) vs. `8` Wochen (erlaubt `.nein`);
       Direktangebot an `2` vs. `3` sozialwirtschaftliche Einrichtungen; Annahme des Angebots
       sperrt die Vernichtung (`.ja`); fehlender Art.-3-g-Nachweis ergibt `.offen` bzw. `.ja`. -/
theorem delVO2026_296_art2_h_website_umgehungs_gegenbeispiel :
    let basis : VernichtungsLageArt25 :=
      { stichtag := 20260719
        groesse := .gross
        kategorie := .kleidungGewirke61
        behandlungsweg := .beseitigung
        istUnverkauftesVerbraucherprodukt := true }
    let website8Wochen : SpendenangebotArt2hLage :=
      { keinerDerUmstaendeABisG := true
        kanal := .leichtZugaenglicheWebsiteSeite (some true)
        dauerWochen := 8
        angebotAngenommen := false
        nachweisArt3gVorhanden := some true }
    let website7Wochen : SpendenangebotArt2hLage :=
      { website8Wochen with dauerWochen := 7 }
    let websiteAngenommen : SpendenangebotArt2hLage :=
      { website8Wochen with angebotAngenommen := true }
    let direkt2Einrichtungen : SpendenangebotArt2hLage :=
      { website8Wochen with kanal := .direktAnSozialwirtschaft 2 }
    let direkt3Einrichtungen : SpendenangebotArt2hLage :=
      { website8Wochen with kanal := .direktAnSozialwirtschaft 3 }
    vernichtungVerbotenArt25 { basis with ausnahmeGrund := .beschaedigungOderHygiene_f } = .offen ∧
    vernichtungVerbotenArt25 { basis with ausnahmeGrund := .spendenangebotGescheitert_h website8Wochen } = .nein ∧
    vernichtungVerbotenArt25 { basis with ausnahmeGrund := .spendenangebotGescheitert_h website7Wochen } = .ja ∧
    vernichtungVerbotenArt25 { basis with ausnahmeGrund := .spendenangebotGescheitert_h websiteAngenommen } = .ja ∧
    vernichtungVerbotenArt25 { basis with ausnahmeGrund := .spendenangebotGescheitert_h direkt2Einrichtungen } = .ja ∧
    vernichtungVerbotenArt25 { basis with ausnahmeGrund := .spendenangebotGescheitert_h direkt3Einrichtungen } = .nein ∧
    vernichtungVerbotenArt25
      { basis with ausnahmeGrund := .spendenangebotGescheitert_h { website8Wochen with nachweisArt3gVorhanden := none } } = .offen := by
  decide

/-- Art. 31 Abs. 3 Buchst. a–b & Art. 32 Abs. 1 Buchst. b:
    1. Ein nach Art. 32 Abs. 1 Buchst. a mitgeliefertes gedrucktes Produktetikett fällt nach dem
       strengen Wortlaut von Art. 31 Abs. 3 („Buchstabe b oder c“) heraus (`false`), während
       die teleologische Lesart es erfasst (`true`) und umgekehrt Buchst. c (technische Doku)
       ausscheidet.
    2. Bei `5` Arbeitstagen plus `1` enthaltenem Samstag genügt die Bereitstellung der
       unionsrechtlichen Frist nach VO 1182/71 (`true`), überschreitet aber den isolierten
       deutschen Wortlaut „fünf Werktagen“ (`false`). -/
theorem etiketten_verweis_und_frist_divergenzen :
    art31Abs3DarbietungPflicht .strengerWortlautBuchstBOderC .mitgeliefertBuchstA = false ∧
    art31Abs3DarbietungPflicht .teleologischBuchstAOderB .mitgeliefertBuchstA = true ∧
    art31Abs3DarbietungPflicht .strengerWortlautBuchstBOderC .richtigkeitUndDokuBuchstC = true ∧
    art31Abs3DarbietungPflicht .teleologischBuchstAOderB .richtigkeitUndDokuBuchstC = false ∧
    etikettenFristKonformArt32Abs1b .unionsrechtlichVO1182_71 5 1 = true ∧
    etikettenFristKonformArt32Abs1b .deWortlautSamstagAlsWerktag 5 1 = false := by
  decide

/-- Art. 40 Abs. 5 UAbs. 2: Auch eine ausdrückliche Kundenzustimmung rechtfertigt niemals ein
    Software-Update, das das Produkt unter die geltenden Ökodesign-Anforderungen absenkt. -/
theorem art40_5_kundenzustimmung_heilt_nicht_unterschreitung :
    softwareUpdateKonformArt40Abs5 true true true false = false ∧
    softwareUpdateKonformArt40Abs5 true true false false = true ∧
    softwareUpdateKonformArt40Abs5 true false false false = false := by
  decide

/-- Art. 65 Abs. 3 (GPP): Beidseitige Schwellen-Cliffs für den Mindestgewichtungskorridor im
    Kommissions-Durchführungsrechtsakt (`15 %–30 %`), zulässige höhere Gewichtung durch die
    Vergabestelle (`40 % ≥ 30 %`) und die Beschaffungs-Zielvorgabe (`≥ 50 %`). -/
theorem gpp_schwellen_cliffs :
    gppMindestgewichtungImDurchfuehrungsaktKonformArt65 14 = false ∧
    gppMindestgewichtungImDurchfuehrungsaktKonformArt65 15 = true ∧
    gppMindestgewichtungImDurchfuehrungsaktKonformArt65 30 = true ∧
    gppMindestgewichtungImDurchfuehrungsaktKonformArt65 31 = false ∧
    gppVergabestelleGewichtungKonformArt65 30 40 = true ∧
    gppVergabestelleGewichtungKonformArt65 30 29 = false ∧
    gppZielvorgabeAnteilKonformArt65 49 = false ∧
    gppZielvorgabeAnteilKonformArt65 50 = true := by
  decide

end EuLawLean.ESPR
