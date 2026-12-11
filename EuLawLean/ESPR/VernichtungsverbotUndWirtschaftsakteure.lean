import EuLawLean.ESPR.GeltungOekodesignUndProduktpass

/-!
# Ökodesign-Verordnung (ESPR): Vernichtungsverbot unverkaufter Verbraucherprodukte, Wirtschaftsteilnehmer, Online-Marktplätze & Umweltorientierte Vergabe

Rechtsakt und Fassung:
* Verordnung (EU) 2024/1781 (ESPR), konsolidierte Fassung vom 28. 6. 2024 einschließlich der
  Berichtigungen C1 (ABl. L 2024/90493), C2 (ABl. L 2025/90356) und C3 (ABl. L 2025/90963)
  (`02024R1781-20240628`).

Modellierte Bestimmungen:
* **Art. 2 Nr. 34, 36, 37, 46, Art. 23–26, Anhang VII:** Allgemeiner Verhinderungsgrundsatz
  (Art. 23, ohne KMU-Ausnahme; DE-Abweichung „Wirtschaftsakteure“ vs. „Wirtschaftsteilnehmer“),
  jährliche Offenlegungspflicht (Art. 24; 30-Tage-Nachweisfrist; DE vs. EN und FR Sprachdivergenz
  in Art. 24 Abs. 1 Buchst. d „geplant“ vs. „ergriffen und geplant“), Vernichtungsverbot für
  Anhang-VII-Verbraucherprodukte (Kleidung, Bekleidungszubehör, Schuhe; Art. 25 Abs. 1),
  beidseitige Stichtags- und Unternehmensgrößen-Cliffs (Großunternehmen ab `19. 7. 2026`, mittlere
  Unternehmen ab `19. 7. 2030`, Kleinst- und Kleinunternehmen dauerhaft befreit),
  Umgehungsverbot (Art. 25 Abs. 2) sowie Kommissions-Erstreckungsbefugnis und Ausnahmekatalog
  (Art. 25 Abs. 5 Buchst. a–g).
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
  Art. 9 DSA-Entfernungsanordnungen, zentrale Kontaktstelle) sowie formaler Nachweis der
  Überschrift-Normtext-Asymmetrie bei Online-Suchmaschinen.
* **Art. 65 (i. d. F. C2):** Umweltorientierte Vergabe öffentlicher Aufträge (GPP) mit
  Zuschlagskriterien-Korridor `15 %–30 %` und Beschaffungs-Zielvorgabe `≥ 50 %`.

Nicht modelliert:
* Detailformat und Produktkategorien der Durchführungsverordnung (EU) 2026/2 nach Art. 24 Abs. 3
  sowie Detailausnahmen der Delegierten Verordnung (EU) 2026/296 nach Art. 25 Abs. 5.
* Überwachungs- und Berichterstattungspflichten zu Betriebsdaten (Art. 37) und vorgelagerte
  Lieferketten-Auskunftspflichten (Art. 38) sowie Einzelheiten der Konformitätsbewertungsmodule
  B bis H1 nach Anhang II Beschluss Nr. 768/2008/EG.
-/

namespace EuLawLean.ESPR

open EuLawLean

/-! ## Stichtage und Fristkonstanten (Kapitel VI, VII und X) -/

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

/-- Art. 25 Abs. 5 Buchst. a–g: Gesetzliche Ausnahmefälle, für die die Kommission Ausnahmen vom
    Vernichtungsverbot per delegiertem Rechtsakt festlegen muss (sofern angemessen). -/
inductive VernichtungsAusnahmeArt25Abs5 where
  | keineAusnahme
  | gesundheitHygieneSicherheit              -- Buchst. a
  | nichtKosteneffizientReparierbareSchaeden -- Buchst. b
  | fehlendeEignungFuerZweck                 -- Buchst. c
  | ablehnungAlsSpende                       -- Buchst. d
  | fehlendeEignungWiederverwendung          -- Buchst. e
  | verletzungGeistigenEigentums             -- Buchst. f
  | geringsteNegativeUmweltauswirkungen      -- Buchst. g
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des Vernichtungsverbots nach Art. 25 Abs. 1, 2 und 5 ESPR. -/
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
      Kleinunternehmen? -/
  delegierteKmuErstreckungArt25Abs5 : Bool := false
  /-- Art. 25 Abs. 5 UAbs. 1: Greift eine konkret erlassene delegierte Ausnahme (Buchst. a–g)? -/
  ausnahmeGrund : VernichtungsAusnahmeArt25Abs5 := .keineAusnahme
  ausnahmeVoraussetzungenErfuellt : Option Bool := some false
deriving DecidableEq, Repr

/-- Art. 25 Abs. 1, 2 und 5: Ist die konkrete Behandlung eines Produkts nach Art. 25 ESPR
    **verboten** (`.ja` = verboten; `.nein` = nicht durch Art. 25 verboten; `.offen` = Ausnahme
    tatsächlich ungeklärt)? -/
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
      | _ =>
        match v.ausnahmeVoraussetzungenErfuellt with
        | some true => .nein
        | some false => .ja
        | none => .offen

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

/-- Zählt ein Samstag bei der 5-Tage-Etikettenfrist des Art. 32 Abs. 1 Buchst. b ESPR als Fristtag? -/
def samstagZaehltInArt32Abs1b : FristArt10VsArt32Lesart → Bool
  | .unionsrechtlichVO1182_71 => false
  | .deWortlautSamstagAlsWerktag => true

/-- Auslegungslesart zum **Redaktionsfehler in Art. 31 Abs. 3 Buchst. a und b ESPR** (identisch in
    DE, EN und FR): Händler müssen die „Etiketten gemäß Artikel 32 Absatz 1 Buchstabe b oder c“
    darbieten bzw. in Werbung referenzieren; Art. 32 Abs. 1 Buchst. c betrifft jedoch gar keine
    Etikettenbereitstellung, sondern die Richtigkeit und technische Dokumentation — bereitgestellt
    werden Etiketten nach **Buchstabe a** (gedruckt je Einheit) und **Buchstabe b** (auf
    Händleranforderung binnen 5 Tagen)! -/
inductive Art31Abs3VerweisLesart where
  | strengerWortlautBuchstBOderC
  | teleologischBuchstAOderB
deriving DecidableEq, Repr

/-- Erfasst der Verweis in Art. 31 Abs. 3 Buchst. a–b das jedem Produkt nach Art. 32 Abs. 1
    Buchst. a beigefügte gedruckte Etikett? -/
def art31Abs3ErfasstGedrucktesProduktEtikettArt32Abs1a : Art31Abs3VerweisLesart → Bool
  | .strengerWortlautBuchstBOderC => false
  | .teleologischBuchstAOderB => true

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

/-- Art. 35: Bestehen nach dem operativen Normtext des Art. 35 Abs. 1–3 ESPR eigenständige
    ESPR-Pflichten für Anbieter von **Online-Suchmaschinen**?
    Trotz der Überschrift „Pflichten von Anbietern von Online-Marktplätzen und
    Online-Suchmaschinen“ (in DE, EN und FR) statuieren Abs. 1–3 ausschließlich Pflichten für
    Anbieter von Online-Marktplätzen (sowie den allgemeinen Verweis auf Art. 11 und 30 DSA;
    Art. 30 DSA gilt seinerseits nur für Online-Marktplätze, nicht für Suchmaschinen). -/
def onlineSuchmaschinenEigenstaendigePflichtArt35 : Bool := false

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

/-- Art. 65 Abs. 3 UAbs. 4 (GPP): Liegt die Mindestgewichtung der umweltorientierten
    Zuschlagskriterien im gesetzlichen Korridor von `15 %` bis `30 %`? -/
def gppZuschlagskriterienGewichtungKonformArt65 (gewichtungProzent : Nat) : Bool :=
  gewichtungProzent ≥ 15 && gewichtungProzent ≤ 30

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

/-- Art. 31 Abs. 3 Buchst. a–b & Art. 32 Abs. 1 Buchst. b: Nachweis der Verweisdivergenz
    (Buchst. b/c vs. a/b) sowie der Werktag- vs. Arbeitstag-Divergenz. -/
theorem etiketten_verweis_und_frist_divergenzen :
    art31Abs3ErfasstGedrucktesProduktEtikettArt32Abs1a .strengerWortlautBuchstBOderC ≠
      art31Abs3ErfasstGedrucktesProduktEtikettArt32Abs1a .teleologischBuchstAOderB ∧
    samstagZaehltInArt32Abs1b .unionsrechtlichVO1182_71 ≠
      samstagZaehltInArt32Abs1b .deWortlautSamstagAlsWerktag := by
  decide

/-- Art. 40 Abs. 5 UAbs. 2: Auch eine ausdrückliche Kundenzustimmung rechtfertigt niemals ein
    Software-Update, das das Produkt unter die geltenden Ökodesign-Anforderungen absenkt. -/
theorem art40_5_kundenzustimmung_heilt_nicht_unterschreitung :
    softwareUpdateKonformArt40Abs5 true true true false = false ∧
    softwareUpdateKonformArt40Abs5 true true false false = true ∧
    softwareUpdateKonformArt40Abs5 true false false false = false := by
  decide

/-- Art. 65 Abs. 3 (GPP): Beidseitige Schwellen-Cliffs für den Gewichtungskorridor (`15 %–30 %`)
    und die Beschaffungs-Zielvorgabe (`≥ 50 %`). -/
theorem gpp_schwellen_cliffs :
    gppZuschlagskriterienGewichtungKonformArt65 14 = false ∧
    gppZuschlagskriterienGewichtungKonformArt65 15 = true ∧
    gppZuschlagskriterienGewichtungKonformArt65 30 = true ∧
    gppZuschlagskriterienGewichtungKonformArt65 31 = false ∧
    gppZielvorgabeAnteilKonformArt65 49 = false ∧
    gppZielvorgabeAnteilKonformArt65 50 = true := by
  decide

end EuLawLean.ESPR
