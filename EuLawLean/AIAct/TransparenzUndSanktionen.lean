import EuLawLean.AIAct.GeltungUndVerbote

/-!
# AI Act: Transparenzpflichten und Sanktionen (Art. 50, Art. 99, Art. 101, Art. 111 Abs. 4 VO (EU) 2024/1689)

Rechtsakt: Verordnung (EU) 2024/1689 über künstliche Intelligenz (KI-VO / AI Act),
konsolidierte Fassung vom 27. 7. 2026 (geändert durch Verordnung (EU) 2026/1744, ABl. L 1744
vom 24. 7. 2026; CELEX `02024R1689-20260727`).

Modelliert:
* **Art. 50 Abs. 1 bis 4 i. V. m. Art. 111 Abs. 4** (ab 2. 8. 2026 nach Art. 113 Abs. 2):
  * Abs. 1 (Anbieter): Informationspflicht bei direkter Interaktion mit natürlichen Personen,
    Ausnahme bei Offensichtlichkeit (unbestimmter Rechtsbegriff → `.offen`) und bei gesetzlich
    zugelassener Strafverfolgung mit Schutzvorkehrungen — mit Rückausnahme, wenn das System der
    Öffentlichkeit zur Anzeige einer Straftat zur Verfügung steht.
  * Abs. 2 i. V. m. Art. 111 Abs. 4 (Anbieter): Maschinenlesbare Kennzeichnung synthetischer
    Audio-, Bild-, Video- oder Textinhalte (mit Übergangsfrist bis zum 2. 12. 2026 für vor dem
    2. 8. 2026 in Verkehr gebrachte Systeme nach Art. 111 Abs. 4 idF VO (EU) 2026/1744), mit
    Ausnahmen für unterstützende Standardbearbeitung, fehlende wesentliche Veränderung von
    Eingabe oder Semantik (unbestimmter Rechtsbegriff → `.offen`) sowie gesetzlich zugelassene
    Strafverfolgung.
  * Abs. 3 (Betreiber): Hinweis auf Emotionserkennung oder biometrische Kategorisierung mit
    Ausnahme für gesetzlich zur Aufdeckung, Verhütung oder Ermittlung (nicht: Verfolgung) von
    Straftaten im Einklang mit dem Unionsrecht zugelassene Systeme bei Schutzvorkehrungen.
  * Abs. 4 UAbs. 1 (Betreiber): Deepfake-Offenlegung (Bild, Ton, Video), Strafverfolgungsausnahme
    sowie Beschränkung auf nicht beeinträchtigende Offenlegung bei offensichtlich künstlerischen,
    kreativen, satirischen, fiktionalen oder analogen Werken.
  * Abs. 4 UAbs. 2 (Betreiber): Offenlegung von KI-erzeugten oder manipulierten Texten zu
    Angelegenheiten von öffentlichem Interesse, mit Ausnahmen für Strafverfolgung sowie
    kumulativ menschliche Überprüfung oder redaktionelle Kontrolle UND redaktionelle Verantwortung.
* **Art. 99 Abs. 1, 3, 4, 5, 6, 6a, 7 und 8** (Kapitel XII ab 2. 8. 2025 nach Art. 113 Abs. 3
  Buchst. b; jeder Tatbestand zudem erst ab Geltungsbeginn der zugrunde liegenden Pflicht nach
  Art. 113; Art. 99 Abs. 6a ab Inkrafttreten der VO (EU) 2026/1744 am 27. 7. 2026):
  * Geldbußenobergrenzen der Mitgliedstaaten: 35 Mio. EUR / 7 % (Abs. 3, Art.-5-Verstöße),
    15 Mio. EUR / 3 % (Abs. 4 Buchst. a bis g einschl. Buchst. da zu Art. 25 Abs. 2 und 4,
    Buchst. f zu notifizierten Stellen sowie Buchst. g zu Art. 50), 7,5 Mio. EUR / 1 % (Abs. 5,
    falsche, unvollständige oder irreführende Informationen) — regulär jeweils der **höhere** Betrag.
  * **KMU- und Start-up-Umkehr (Art. 99 Abs. 6)**: Für KMU einschl. Start-up-Unternehmen gilt
    in allen drei Stufen (Abs. 3, 4 und 5) der jeweils **niedrigere** Betrag.
  * **Kleine Midcap-Unternehmen (Art. 99 Abs. 6a, eingefügt durch VO (EU) 2026/1744, ABl. L 1744
    vom 24. 7. 2026, in Kraft am dritten Tag nach Veröffentlichung = 27. 7. 2026)**: Ab dem
    27. 7. 2026 gilt in den Stufen Abs. 4 und 5 der jeweils **niedrigere** Betrag, bei
    Art.-5-Verstößen (Abs. 3) hingegen weiterhin der **höhere** Betrag.
  * Behörden und öffentliche Stellen (Art. 99 Abs. 8): nationales Recht bestimmt den Umfang
    → `.offen`.
* **Art. 101 Abs. 1 und 3** (ab 2. 8. 2026 nach Art. 113 Abs. 3 Buchst. b „mit Ausnahme des
  Artikels 101“): Geldbußen der Kommission gegen Anbieter von GPAI-Modellen bei Vorsatz oder
  Fahrlässigkeit bis zu 3 % des weltweiten Vorjahresumsatzes oder 15 Mio. EUR, je nachdem,
  welcher Betrag höher ist.

Bedeutung von `stichtag` bei Sanktionen (Art. 99, Art. 101):
`stichtag` bezeichnet den **Tatzeitpunkt** (Zeitpunkt des Verstoßes). Tritt zwischen Tatzeitpunkt
und Sanktionsentscheidung eine mildere Sanktionsfassung in Kraft (insbesondere die
Midcap-Privilegierung nach Art. 99 Abs. 6a ab 27. 7. 2026), ist im Anwendungsbereich des
Unionsrechts zusätzlich Art. 49 Abs. 1 Satz 3 GRCh (Grundsatz der rückwirkenden Anwendung des
milderen Gesetzes, *lex mitior*) zu berücksichtigen.

Prozentrechnung ohne Division: `b ≤ p % von u` wird exakt als `100 * b ≤ p * u` geprüft.
Innerhalb der gesetzlichen Obergrenze bleibt die Zulässigkeit einer konkreten Bußgeldhöhe stets
`.offen` (Art. 99 Abs. 1 und 7; Art. 101 Abs. 1 UAbs. 2 und Abs. 3); nur eine Überschreitung der
Obergrenze, fehlende zeitliche Anwendbarkeit oder fehlendes Verschulden (Art. 101) führt zu `.nein`.

Lesarten / Modellannahmen:
* `LesartArt99Nullumsatz` (**Modellannahme** zu Art. 99 Abs. 6 und 6a bei einem Vorjahresumsatz
  von 0 EUR, etwa einem neu gegründeten Start-up ohne Vorjahresumsatz): Der Verordnungswortlaut
  regelt diesen Grenzfall nicht ausdrücklich; daher werden zwei Modellannahmen nebeneinander
  abgebildet: `wortlaut` wendet `min(Festbetrag, p % von 0) = 0` strikt an;
  `ohneVorjahresumsatzOffen` lässt die Obergrenze bei fehlendem Vorjahresumsatz `.offen`,
  solange der Festbetrag nicht überschritten wird.

Nicht modelliert:
* Art. 50 Abs. 5 (Zeitpunkt der Bereitstellung spätestens bei erster Interaktion oder Aussetzung
  sowie Barrierefreiheitsanforderungen — hier nur wörtlich zitiert, nicht als Regel modelliert),
  Art. 50 Abs. 6 und Praxisleitfäden nach Art. 50 Abs. 7.
* Geldbußen des Europäischen Datenschutzbeauftragten gegen Unionsorgane nach Art. 100
  (1,5 Mio. EUR / 750 000 EUR).
* Konkrete Bemessungskriterien des Einzelfalls (Art. 99 Abs. 7 Buchst. a bis j), Verwarnungen und
  nichtmonetäre Durchsetzungsmaßnahmen, nationale Bußgeld- und Gerichtsverfahren (Art. 99 Abs. 9
  bis 11) sowie Verfahrensgarantien und EuGH-Überprüfung nach Art. 101 Abs. 2 bis 6.
* Übergangsbestimmungen des Art. 111 Abs. 1 und 2 (Art. 111 Abs. 3 ist in `HochrisikoUndGPAI`
  modelliert; die Übergangsfrist des Art. 111 Abs. 4 zu Art. 50 Abs. 2 wird bei der
  Transparenzpflicht selbst geprüft, nicht innerhalb des pauschalen Tatbestands `transparenzArt50Abs4g`).
-/

namespace EuLawLean.AIAct

open EuLawLean

/-! ## Wörtliche Zitate (Art. 50, Art. 99, Art. 101, Art. 111 Abs. 4) -/

def art50_1 : Zitat := zitat "02024R1689-20260727" "Art. 50 Abs. 1"
  "Die Anbieter stellen sicher, dass KI-Systeme, die für die direkte Interaktion mit natürlichen \
  Personen bestimmt sind, so konzipiert und entwickelt werden, dass die betreffenden natürlichen \
  Personen informiert werden, dass sie mit einem KI-System interagieren, es sei denn, dies ist aus \
  Sicht einer angemessen informierten, aufmerksamen und verständigen natürlichen Person aufgrund \
  der Umstände und des Kontexts der Nutzung offensichtlich. Diese Pflicht gilt nicht für gesetzlich \
  zur Aufdeckung, Verhütung, Ermittlung oder Verfolgung von Straftaten zugelassene KI-Systeme, wenn \
  geeignete Schutzvorkehrungen für die Rechte und Freiheiten Dritter bestehen, es sei denn, diese \
  Systeme stehen der Öffentlichkeit zur Anzeige einer Straftat zur Verfügung."

def art50_2_satz1 : Zitat := zitat "02024R1689-20260727" "Art. 50 Abs. 2 Satz 1"
  "Anbieter von KI-Systemen, einschließlich KI-Systemen mit allgemeinem Verwendungszweck, die \
  synthetische Audio-, Bild-, Video- oder Textinhalte erzeugen, stellen sicher, dass die Ausgaben \
  des KI-Systems in einem maschinenlesbaren Format gekennzeichnet und als künstlich erzeugt oder \
  manipuliert erkennbar sind."

def art50_2_satz3 : Zitat := zitat "02024R1689-20260727" "Art. 50 Abs. 2 Satz 3"
  "Diese Pflicht gilt nicht, soweit die KI-Systeme eine unterstützende Funktion für die \
  Standardbearbeitung ausführen oder die vom Betreiber bereitgestellten Eingabedaten oder deren \
  Semantik nicht wesentlich verändern oder wenn sie zur Aufdeckung, Verhütung, Ermittlung oder \
  Verfolgung von Straftaten gesetzlich zugelassen sind."

def art50_3 : Zitat := zitat "02024R1689-20260727" "Art. 50 Abs. 3"
  "Die Betreiber eines Emotionserkennungssystems oder eines Systems zur biometrischen \
  Kategorisierung informieren die davon betroffenen natürlichen Personen über den Betrieb des \
  Systems und verarbeiten personenbezogene Daten gemäß den Verordnungen (EU) 2016/679 und (EU) \
  2018/1725 und der Richtlinie (EU) 2016/680. Diese Pflicht gilt nicht für gesetzlich zur \
  Aufdeckung, Verhütung oder Ermittlung von Straftaten zugelassene KI-Systeme, die zur \
  biometrischen Kategorisierung und Emotionserkennung im Einklang mit dem Unionsrecht verwendet \
  werden, sofern geeignete Schutzvorkehrungen für die Rechte und Freiheiten Dritter bestehen."

def art50_4_uabs1 : Zitat := zitat "02024R1689-20260727" "Art. 50 Abs. 4 UAbs. 1"
  "Betreiber eines KI-Systems, das Bild-, Ton- oder Videoinhalte erzeugt oder manipuliert, die ein \
  Deepfake sind, müssen offenlegen, dass die Inhalte künstlich erzeugt oder manipuliert wurden. \
  Diese Pflicht gilt nicht, wenn die Verwendung zur Aufdeckung, Verhütung, Ermittlung oder \
  Verfolgung von Straftaten gesetzlich zugelassen ist. Ist der Inhalt Teil eines offensichtlich \
  künstlerischen, kreativen, satirischen, fiktionalen oder analogen Werks oder Programms, so \
  beschränken sich die in diesem Absatz festgelegten Transparenzpflichten darauf, das \
  Vorhandensein solcher erzeugten oder manipulierten Inhalte in geeigneter Weise offenzulegen, die \
  die Darstellung oder den Genuss des Werks nicht beeinträchtigt."

def art50_4_uabs2 : Zitat := zitat "02024R1689-20260727" "Art. 50 Abs. 4 UAbs. 2"
  "Betreiber eines KI-Systems, das Text erzeugt oder manipuliert, der veröffentlicht wird, um die \
  Öffentlichkeit über Angelegenheiten von öffentlichem Interesse zu informieren, müssen \
  offenlegen, dass der Text künstlich erzeugt oder manipuliert wurde. Diese Pflicht gilt nicht, \
  wenn die Verwendung zur Aufdeckung, Verhütung, Ermittlung oder Verfolgung von Straftaten \
  gesetzlich zugelassen ist oder wenn die durch KI erzeugten Inhalte einem Verfahren der \
  menschlichen Überprüfung oder redaktionellen Kontrolle unterzogen wurden und wenn eine natürliche \
  oder juristische Person die redaktionelle Verantwortung für die Veröffentlichung der Inhalte \
  trägt."

def art50_5 : Zitat := zitat "02024R1689-20260727" "Art. 50 Abs. 5"
  "Die in den Absätzen 1 bis 4 genannten Informationen werden den betreffenden natürlichen Personen \
  spätestens zum Zeitpunkt der ersten Interaktion oder Aussetzung in klarer und eindeutiger Weise \
  bereitgestellt. Die Informationen müssen den geltenden Barrierefreiheitsanforderungen entsprechen."

def art111_4 : Zitat := zitat "02024R1689-20260727" "Art. 111 Abs. 4"
  "Anbieter von KI-Systemen, einschließlich KI-Systemen mit allgemeinem Verwendungszweck, die \
  synthetische Audio-, Bild-, Video- oder Textinhalte erzeugen, die vor dem 2. August 2026 in \
  Verkehr gebracht wurden, treffen die erforderlichen Maßnahmen, um Artikel 50 Absatz 2 bis zum \
  2. Dezember 2026 nachzukommen."

def art99_1 : Zitat := zitat "02024R1689-20260727" "Art. 99 Abs. 1 Satz 2–3"
  "Die vorgesehenen Sanktionen müssen wirksam, verhältnismäßig und abschreckend sein. Die \
  Mitgliedstaaten berücksichtigen bei der Verhängung von Sanktionen die Interessen von KMU, \
  einschließlich Start-up-Unternehmen, und von kleinen Midcap-Unternehmen sowie deren \
  wirtschaftliches Überleben."

def art99_3 : Zitat := zitat "02024R1689-20260727" "Art. 99 Abs. 3"
  "Bei Missachtung des Verbots der in Artikel 5 genannten KI-Praktiken werden Geldbußen von bis zu \
  35 000 000 EUR oder — im Falle von Unternehmen — von bis zu 7 % des gesamten weltweiten \
  Jahresumsatzes des vorangegangenen Geschäftsjahres verhängt, je nachdem, welcher Betrag höher \
  ist."

def art99_4 : Zitat := zitat "02024R1689-20260727" "Art. 99 Abs. 4"
  "Für Verstöße gegen folgende für Akteure oder notifizierte Stellen geltende Bestimmungen, mit \
  Ausnahme der in Artikel 5 genannten, werden Geldbußen von bis zu 15 000 000 EUR oder — im Falle \
  von Unternehmen — von bis zu 3 % des gesamten weltweiten Jahresumsatzes des vorangegangenen \
  Geschäftsjahres verhängt, je nachdem, welcher Betrag höher ist:"

def art99_4_a : Zitat := zitat "02024R1689-20260727" "Art. 99 Abs. 4 Buchst. a"
  "Pflichten der Anbieter gemäß Artikel 16;"

def art99_4_b : Zitat := zitat "02024R1689-20260727" "Art. 99 Abs. 4 Buchst. b"
  "Pflichten der Bevollmächtigten gemäß Artikel 22;"

def art99_4_c : Zitat := zitat "02024R1689-20260727" "Art. 99 Abs. 4 Buchst. c"
  "Pflichten der Einführer gemäß Artikel 23;"

def art99_4_d : Zitat := zitat "02024R1689-20260727" "Art. 99 Abs. 4 Buchst. d"
  "Pflichten der Händler gemäß Artikel 24;"

def art99_4_da : Zitat := zitat "02024R1689-20260727" "Art. 99 Abs. 4 Buchst. da"
  "Pflichten der Anbieter und Akteure gemäß Artikel 25 Absätze 2 und 4;"

def art99_4_e : Zitat := zitat "02024R1689-20260727" "Art. 99 Abs. 4 Buchst. e"
  "Pflichten der Betreiber gemäß Artikel 26;"

def art99_4_f : Zitat := zitat "02024R1689-20260727" "Art. 99 Abs. 4 Buchst. f"
  "für notifizierte Stellen geltende Anforderungen und Pflichten gemäß Artikel 31, Artikel 33 \
  Absätze 1, 3 und 4 bzw. Artikel 34;"

def art99_4_g : Zitat := zitat "02024R1689-20260727" "Art. 99 Abs. 4 Buchst. g"
  "Transparenzpflichten für Anbieter und Betreiber gemäß Artikel 50."

def art99_5 : Zitat := zitat "02024R1689-20260727" "Art. 99 Abs. 5"
  "Werden notifizierten Stellen oder zuständigen nationalen Behörden auf deren Auskunftsersuchen hin \
  falsche, unvollständige oder irreführende Informationen bereitgestellt, so werden Geldbußen von \
  bis zu 7 500 000 EUR oder — im Falle von Unternehmen — von bis zu 1 % des gesamten weltweiten \
  Jahresumsatzes des vorangegangenen Geschäftsjahres verhängt, je nachdem, welcher Betrag höher \
  ist."

def art99_6 : Zitat := zitat "02024R1689-20260727" "Art. 99 Abs. 6"
  "Im Falle von KMU, einschließlich Start-up-Unternehmen, gilt für jede in diesem Artikel genannte \
  Geldbuße der jeweils niedrigere Betrag aus den in den Absätzen 3, 4 und 5 genannten Prozentsätzen \
  oder Summen."

def art99_6a : Zitat := zitat "02024R1689-20260727" "Art. 99 Abs. 6a"
  "Im Falle von kleinen Midcap-Unternehmen gilt für jede in den Absätzen 4 und 5 genannte Geldbuße \
  der jeweils niedrigere Betrag aus den darin genannten Prozentsätzen oder Summen."

def art99_7 : Zitat := zitat "02024R1689-20260727" "Art. 99 Abs. 7"
  "Bei der Entscheidung, ob eine Geldbuße verhängt wird, und bei der Festsetzung der Höhe der \
  Geldbuße werden in jedem Einzelfall alle relevanten Umstände der konkreten Situation sowie \
  gegebenenfalls Folgendes berücksichtigt:"

def art99_8 : Zitat := zitat "02024R1689-20260727" "Art. 99 Abs. 8"
  "Jeder Mitgliedstaat erlässt Vorschriften darüber, in welchem Umfang gegen Behörden und \
  öffentliche Stellen, die in dem betreffenden Mitgliedstaat niedergelassen sind, Geldbußen \
  verhängt werden können."

def art101_1 : Zitat := zitat "02024R1689-20260727" "Art. 101 Abs. 1"
  "Die Kommission kann gegen Anbieter von KI-Modellen mit allgemeinem Verwendungszweck Geldbußen \
  von bis zu 3 % ihres gesamten weltweiten Jahresumsatzes im vorangegangenen Geschäftsjahr oder \
  15 000 000 EUR verhängen, je nachdem, welcher Betrag höher ist, wenn sie feststellt, dass der \
  Anbieter vorsätzlich oder fahrlässig"

def art101_1_a : Zitat := zitat "02024R1689-20260727" "Art. 101 Abs. 1 Buchst. a"
  "gegen die einschlägigen Bestimmungen dieser Verordnung verstoßen hat;"

def art101_1_b : Zitat := zitat "02024R1689-20260727" "Art. 101 Abs. 1 Buchst. b"
  "der Anforderung eines Dokuments oder von Informationen gemäß Artikel 91 nicht nachgekommen ist \
  oder falsche, unvollständige oder irreführende Informationen bereitgestellt hat;"

def art101_1_c : Zitat := zitat "02024R1689-20260727" "Art. 101 Abs. 1 Buchst. c"
  "einer gemäß Artikel 93 geforderten Maßnahme nicht nachgekommen ist;"

def art101_1_d : Zitat := zitat "02024R1689-20260727" "Art. 101 Abs. 1 Buchst. d"
  "der Kommission keinen Zugang zu dem KI-Modell mit allgemeinem Verwendungszweck oder dem \
  KI-Modell mit allgemeinem Verwendungszweck mit systemischem Risiko gewährt hat, um eine Bewertung \
  gemäß Artikel 92 durchzuführen."

def art101_1_uabs2 : Zitat := zitat "02024R1689-20260727" "Art. 101 Abs. 1 UAbs. 2"
  "Bei der Festsetzung der Höhe der Geldbuße oder des Zwangsgelds wird der Art, der Schwere und \
  der Dauer des Verstoßes sowie den Grundsätzen der Verhältnismäßigkeit und der Angemessenheit \
  gebührend Rechnung getragen. Die Kommission berücksichtigt außerdem Verpflichtungen, die gemäß \
  Artikel 93 Absatz 3 oder in den einschlägigen Praxisleitfäden nach Artikel 56 gemacht wurden."

def art101_3 : Zitat := zitat "02024R1689-20260727" "Art. 101 Abs. 3"
  "Die gemäß diesem Artikel verhängten Geldbußen müssen wirksam, verhältnismäßig und abschreckend \
  sein."

/-! ## Art. 50: Transparenzpflichten (i. V. m. Art. 111 Abs. 4) -/

/-- Umfang einer Deepfake-Offenlegungspflicht nach Art. 50 Abs. 4 UAbs. 1. -/
inductive DeepfakePflichtUmfang where
  /-- Keine Offenlegungspflicht nach Art. 50 Abs. 4 UAbs. 1. -/
  | keine
  /-- Volle Offenlegungspflicht. -/
  | voll
  /-- Eingeschränkte Offenlegung, die Darstellung oder Genuss des künstlerischen, kreativen,
      satirischen, fiktionalen oder analogen Werks nicht beeinträchtigt. -/
  | eingeschraenktWerk
  /-- Unbestimmt (insbesondere bei ungeklärter Werk-Einordnung). -/
  | offen
deriving DecidableEq, Repr

/-- Art. 50 Abs. 1 i. V. m. Art. 113 Abs. 2 (ab 2. 8. 2026): Besteht für den Anbieter die Pflicht,
    direkte Interaktionen mit natürlichen Personen offenzulegen? -/
def art50Abs1InteraktionPflicht (stichtag : DatumZahl)
    (direkteInteraktion : Bool)
    (offensichtlichFuerVerstaendigePerson : Ergebnis)
    (strafverfolgungZugelassenMitSchutzvorkehrungen : Bool)
    (oeffentlichZurStrafanzeige : Bool) : Ergebnis :=
  if !bereichAnwendbar stichtag .allgemeinUndArt50UndArt101 then .nein
  else if !direkteInteraktion then .nein
  else if strafverfolgungZugelassenMitSchutzvorkehrungen && !oeffentlichZurStrafanzeige then .nein
  else ergebnisNicht offensichtlichFuerVerstaendigePerson

/-- Art. 50 Abs. 2 i. V. m. Art. 113 Abs. 2 (ab 2. 8. 2026) und Art. 111 Abs. 4 idF VO (EU)
    2026/1744 (Übergangsfrist bis zum 2. 12. 2026 für vor dem 2. 8. 2026 in Verkehr gebrachte
    Systeme): Besteht für den Anbieter die Pflicht zur maschinenlesbaren Kennzeichnung
    synthetischer Audio-, Bild-, Video- oder Textinhalte? -/
def art50Abs2KennzeichnungPflicht (stichtag : DatumZahl)
    (inVerkehrVor20260802 : Bool)
    (erzeugtSynthetischeInhalte : Bool)
    (unterstuetzendeStandardbearbeitung : Bool)
    (veraendertEingabeOderSemantikWesentlich : Ergebnis)
    (strafverfolgungZugelassen : Bool) : Ergebnis :=
  let zeitlichAnwendbar : Bool :=
    if inVerkehrVor20260802 then decide (stichtag ≥ 20261202)
    else bereichAnwendbar stichtag .allgemeinUndArt50UndArt101
  if !zeitlichAnwendbar then .nein
  else if !erzeugtSynthetischeInhalte then .nein
  else if unterstuetzendeStandardbearbeitung || strafverfolgungZugelassen then .nein
  else veraendertEingabeOderSemantikWesentlich

/-- Art. 50 Abs. 3 i. V. m. Art. 113 Abs. 2 (ab 2. 8. 2026): Besteht für den Betreiber eines
    Emotionserkennungs- oder biometrischen Kategorisierungssystems die Informationspflicht?
    Hinweis zum Ausnahmeumfang: Abweichend von Abs. 1, 2 und 4 gilt die Ausnahme in Abs. 3
    ausschließlich für gesetzlich zur **Aufdeckung, Verhütung oder Ermittlung** von Straftaten
    im Einklang mit dem Unionsrecht zugelassene Systeme bei geeigneten Schutzvorkehrungen —
    die **Verfolgung** von Straftaten ist in Art. 50 Abs. 3 im Wortlaut nicht genannt. -/
def art50Abs3BiometrieEmotionPflicht (stichtag : DatumZahl)
    (betreibtEmotionOderBiomKategorisierung : Bool)
    (aufdeckungVerhuetungErmittlungZugelassenMitSchutzvorkehrungen : Bool) : Ergebnis :=
  if !bereichAnwendbar stichtag .allgemeinUndArt50UndArt101 then .nein
  else vonBool (betreibtEmotionOderBiomKategorisierung &&
                !aufdeckungVerhuetungErmittlungZugelassenMitSchutzvorkehrungen)

/-- Art. 50 Abs. 4 UAbs. 1 i. V. m. Art. 113 Abs. 2 (ab 2. 8. 2026): Welcher Umfang der
    Deepfake-Offenlegungspflicht gilt für den Betreiber? -/
def art50Abs4DeepfakePflicht (stichtag : DatumZahl)
    (istDeepfake : Bool)
    (strafverfolgungZugelassen : Bool)
    (offensichtlichKuenstlerischSatirischFiktional : Ergebnis) : DeepfakePflichtUmfang :=
  if !bereichAnwendbar stichtag .allgemeinUndArt50UndArt101 then .keine
  else if !istDeepfake || strafverfolgungZugelassen then .keine
  else
    match offensichtlichKuenstlerischSatirischFiktional with
    | .ja => .eingeschraenktWerk
    | .nein => .voll
    | .offen => .offen

/-- Art. 50 Abs. 4 UAbs. 2 i. V. m. Art. 113 Abs. 2 (ab 2. 8. 2026): Besteht für den Betreiber eine
    Offenlegungspflicht für KI-erzeugte oder manipulierte Texte zu Angelegenheiten von
    öffentlichem Interesse?
    Die redaktionelle Ausnahme greift nur **kumulativ**, wenn die Inhalte einem Verfahren der
    menschlichen Überprüfung oder redaktionellen Kontrolle unterzogen wurden **und** eine
    natürliche oder juristische Person die redaktionelle Verantwortung für die Veröffentlichung
    trägt (Kontrolle ohne redaktionelle Verantwortung genügt nicht). -/
def art50Abs4TextOeffentlichesInteressePflicht (stichtag : DatumZahl)
    (textOeffentlichesInteresse : Bool)
    (strafverfolgungZugelassen : Bool)
    (menschlicheUeberpruefungOderRedaktionelleKontrolle : Bool)
    (redaktionelleVerantwortung : Bool) : Ergebnis :=
  if !bereichAnwendbar stichtag .allgemeinUndArt50UndArt101 then .nein
  else vonBool (textOeffentlichesInteresse &&
                !strafverfolgungZugelassen &&
                !(menschlicheUeberpruefungOderRedaktionelleKontrolle &&
                  redaktionelleVerantwortung))

/-! ## Prozentrechnung ohne Division -/

/-- `betrag` beträgt höchstens `p` % von `umsatz`, exakt geprüft als `100 * betrag ≤ p * umsatz`. -/
def hoechstensProzent (p betrag umsatz : Nat) : Bool :=
  decide (100 * betrag ≤ p * umsatz)

theorem hoechstensProzent_umsatz_monoton (p b u u' : Nat) (hu : u ≤ u')
    (h : hoechstensProzent p b u = true) : hoechstensProzent p b u' = true := by
  simp only [hoechstensProzent, decide_eq_true_eq] at *
  exact Nat.le_trans h (Nat.mul_le_mul_left p hu)

theorem hoechstensProzent_betrag_antiton (p b b' u : Nat) (hb : b' ≤ b)
    (h : hoechstensProzent p b u = true) : hoechstensProzent p b' u = true := by
  simp only [hoechstensProzent, decide_eq_true_eq] at *
  exact Nat.le_trans (Nat.mul_le_mul_left 100 hb) h

/-! ## Art. 99: Sanktionen der Mitgliedstaaten -/

/-- Inkrafttreten der Verordnung (EU) 2026/1744 (ABl. L 1744 vom 24. 7. 2026; Art. 4: dritter Tag
    nach Veröffentlichung im Amtsblatt = 27. 7. 2026), die u. a. Art. 99 Abs. 6a (kleine
    Midcap-Unternehmen) eingefügt hat. -/
def inkrafttretenVO2026_1744 : DatumZahl := 20260727

/-- Bußgeldtatbestände nach Art. 99 Abs. 3, 4 und 5, gegliedert nach dem jeweiligen
    Geltungsbeginn der zugrunde liegenden Pflicht gemäß Art. 113. -/
inductive Art99Tatbestand where
  /-- Abs. 3: Missachtung der Verbote nach Art. 5 Abs. 1 Buchst. a, b, c bis h
      (35 Mio. EUR / 7 %; Kapitel XII gilt ab 2. 8. 2025). -/
  | verbotenePraktikArt5
  /-- Abs. 3: Missachtung der durch VO (EU) 2026/1744 eingefügten Verbote nach Art. 5 Abs. 1
      Buchst. ba, bb sowie Abs. 1a, 1b (35 Mio. EUR / 7 %; ab 2. 12. 2026). -/
  | verbotenePraktikArt5IntimeInhalteCsam
  /-- Abs. 4 Buchst. f: Anforderungen und Pflichten für notifizierte Stellen gemäß Art. 31,
      Art. 33 Abs. 1, 3 und 4 bzw. Art. 34 (15 Mio. EUR / 3 %; Kapitel III Abschnitt 4 gilt ab
      2. 8. 2025). -/
  | notifizierteStellenAbs4f
  /-- Abs. 4 Buchst. g: Transparenzpflichten für Anbieter und Betreiber gemäß Art. 50
      (15 Mio. EUR / 3 %; Art. 50 gilt ab 2. 8. 2026; für Altsysteme unter Art. 50 Abs. 2 gilt
      die Übergangsfrist des Art. 111 Abs. 4 bis 2. 12. 2026). -/
  | transparenzArt50Abs4g
  /-- Abs. 4 Buchst. a bis e (einschl. Buchst. da): Hochrisiko-Pflichten nach Art. 16, 22 bis 26
      für Anhang-III-Systeme (15 Mio. EUR / 3 %; Art. 113 Abs. 3 Buchst. c Ziff. i: ab 2. 12. 2027). -/
  | hochrisikoAnhangIIIAbs4aBisE
  /-- Abs. 4 Buchst. a bis e (einschl. Buchst. da): Hochrisiko-Pflichten nach Art. 16, 22 bis 26
      für Anhang-I-Systeme (15 Mio. EUR / 3 %; Art. 113 Abs. 3 Buchst. c Ziff. ii: ab 2. 8. 2028). -/
  | hochrisikoAnhangIAbs4aBisE
  /-- Abs. 5: Falsche, unvollständige oder irreführende Informationen auf Auskunftsersuchen
      notifizierter Stellen oder zuständiger nationaler Behörden (7,5 Mio. EUR / 1 %; ab 2. 8. 2025). -/
  | falscheInformationAbs5
deriving DecidableEq, Repr

/-- Geltungsbeginn des jeweiligen Bußgeldtatbestands aus Art. 113 (frühestens ab Geltungsbeginn
    des Kapitels XII am 2. 8. 2025). -/
def Art99Tatbestand.regelungsbereich : Art99Tatbestand → Regelungsbereich
  | .verbotenePraktikArt5 => .gpaiUndSanktionenOhneArt101
  | .verbotenePraktikArt5IntimeInhalteCsam => .art5IntimeInhalteUndCsam
  | .notifizierteStellenAbs4f => .gpaiUndSanktionenOhneArt101
  | .transparenzArt50Abs4g => .allgemeinUndArt50UndArt101
  | .hochrisikoAnhangIIIAbs4aBisE => .hochrisikoAnhangIII
  | .hochrisikoAnhangIAbs4aBisE => .hochrisikoAnhangI
  | .falscheInformationAbs5 => .gpaiUndSanktionenOhneArt101

/-- Fester Höchstbetrag in EUR nach Art. 99 Abs. 3 bis 5. -/
def Art99Tatbestand.festbetragEur : Art99Tatbestand → Nat
  | .verbotenePraktikArt5 | .verbotenePraktikArt5IntimeInhalteCsam => 35000000
  | .notifizierteStellenAbs4f
  | .transparenzArt50Abs4g
  | .hochrisikoAnhangIIIAbs4aBisE
  | .hochrisikoAnhangIAbs4aBisE => 15000000
  | .falscheInformationAbs5 => 7500000

/-- Prozentualer Höchstsatz vom weltweiten Vorjahresumsatz nach Art. 99 Abs. 3 bis 5. -/
def Art99Tatbestand.prozentsatz : Art99Tatbestand → Nat
  | .verbotenePraktikArt5 | .verbotenePraktikArt5IntimeInhalteCsam => 7
  | .notifizierteStellenAbs4f
  | .transparenzArt50Abs4g
  | .hochrisikoAnhangIIIAbs4aBisE
  | .hochrisikoAnhangIAbs4aBisE => 3
  | .falscheInformationAbs5 => 1

/-- Akteurskategorie für die Bußgeldobergrenze nach Art. 99 Abs. 3 bis 6a und 8. -/
inductive Akteurskategorie99 where
  /-- Großes Unternehmen: in Abs. 3, 4 und 5 gilt der jeweils höhere Betrag. -/
  | grossunternehmen
  /-- Kleines Midcap-Unternehmen (Art. 3 Nr. 14b, Art. 99 Abs. 6a idF VO (EU) 2026/1744, in Kraft
      ab 27. 7. 2026): ab 27. 7. 2026 gilt in Abs. 4 und 5 der jeweils niedrigere Betrag, in Abs. 3
      weiterhin der höhere Betrag; vor dem 27. 7. 2026 bestand das Privileg des Abs. 6a noch nicht
      (unbeschadet Art. 49 Abs. 1 Satz 3 GRCh bei späterer Entscheidung). -/
  | kleinesMidcap
  /-- KMU einschließlich Start-up-Unternehmen (Art. 3 Nr. 14a, Art. 99 Abs. 6): in Abs. 3, 4
      und 5 gilt jeweils der niedrigere Betrag. -/
  | kmuOderStartup
  /-- Nicht-Unternehmen (kein Unternehmensumsatz): maßgeblich ist nur der feste EUR-Höchstbetrag. -/
  | keinUnternehmen
  /-- Behörde oder öffentliche Stelle (Art. 99 Abs. 8): nationales Recht bestimmt den Umfang. -/
  | behoerdeOderOeffentlicheStelle
deriving DecidableEq, Repr

/-- **Modellannahme** (Lesart) zu Art. 99 Abs. 6 und 6a bei einem Vorjahresumsatz von 0 EUR:
    Der Verordnungswortlaut klärt diesen Grenzfall nicht ausdrücklich; mangels Rechtsprechung
    werden beide Modellannahmen nebeneinander abgebildet (siehe Dateikopf). -/
inductive LesartArt99Nullumsatz where
  /-- Strikt nach dem Wortlaut: `min(Festbetrag, p % von 0) = 0`. -/
  | wortlaut
  /-- Bei fehlendem Vorjahresumsatz bleibt die Obergrenze unterhalb des Festbetrags `.offen`. -/
  | ohneVorjahresumsatzOffen
deriving DecidableEq, Repr

/-- Gilt für diese Kombination aus Tatzeitpunkt `stichtag`, Akteurskategorie und Tatbestand die
    „jeweils niedrigerer Betrag“-Regel nach Art. 99 Abs. 6 bzw. Abs. 6a?
    Für `.kleinesMidcap` greift Art. 99 Abs. 6a erst ab dem Inkrafttreten der VO (EU) 2026/1744
    am 27. 7. 2026 (`inkrafttretenVO2026_1744`) und nur in den Absätzen 4 und 5. -/
def giltNiedrigererBetrag (stichtag : DatumZahl) (k : Akteurskategorie99)
    (t : Art99Tatbestand) : Bool :=
  match k, t with
  | .kmuOderStartup, _ => true
  | .kleinesMidcap, .verbotenePraktikArt5 => false
  | .kleinesMidcap, .verbotenePraktikArt5IntimeInhalteCsam => false
  | .kleinesMidcap, _ => decide (stichtag ≥ inkrafttretenVO2026_1744)
  | _, _ => false

/-- Liegt `busse` (in EUR) innerhalb der gesetzlichen Höchstgrenze nach Art. 99 Abs. 3 bis 6a
    am Tatzeitpunkt `stichtag` bei weltweitem Vorjahresumsatz `jahresumsatz` (in EUR)? -/
def art99InnerhalbObergrenze (l : LesartArt99Nullumsatz) (stichtag : DatumZahl)
    (k : Akteurskategorie99) (t : Art99Tatbestand) (busse jahresumsatz : Nat) : Bool :=
  let fixOk := decide (busse ≤ t.festbetragEur)
  let prozentOk := hoechstensProzent t.prozentsatz busse jahresumsatz
  match k with
  | .behoerdeOderOeffentlicheStelle => true
  | .keinUnternehmen => fixOk
  | .grossunternehmen => fixOk || prozentOk
  | .kleinesMidcap | .kmuOderStartup =>
    if giltNiedrigererBetrag stichtag k t then
      if jahresumsatz == 0 && l == .ohneVorjahresumsatzOffen then fixOk
      else fixOk && prozentOk
    else
      fixOk || prozentOk

/-- Art. 99 Abs. 1, 3 bis 6a, 7 und 8 i. V. m. Art. 113:
    Ist eine nationale Geldbuße in Höhe von `busse` EUR für einen Verstoß zum **Tatzeitpunkt**
    `stichtag` mit Art. 99 vereinbar?
    * `stichtag` bezeichnet den Tatzeitpunkt; bei einer nach dem Tatzeitpunkt in Kraft getretenen
      milderen Fassung (z. B. Art. 99 Abs. 6a ab 27. 7. 2026) bleibt Art. 49 Abs. 1 Satz 3 GRCh
      (*lex mitior*) vorbehalten.
    * Vor dem 2. August 2025 (Kapitel XII) oder vor dem jeweiligen Geltungsbeginn der zugrunde
      liegenden Pflicht nach Art. 113 (`t.regelungsbereich`): `.nein`.
    * Bei Überschreitung der Obergrenze: `.nein`.
    * Innerhalb der Obergrenze (und bei Behörden nach Abs. 8): `.offen`, da die konkrete Höhe
      nach Art. 99 Abs. 1 und 7 im Einzelfall festzusetzen ist. -/
def art99Geldbusse (l : LesartArt99Nullumsatz) (stichtag : DatumZahl)
    (k : Akteurskategorie99) (t : Art99Tatbestand) (busse jahresumsatz : Nat) : Ergebnis :=
  if !bereichAnwendbar stichtag .gpaiUndSanktionenOhneArt101 ||
     !bereichAnwendbar stichtag t.regelungsbereich then .nein
  else if art99InnerhalbObergrenze l stichtag k t busse jahresumsatz then .offen
  else .nein

/-! ## Art. 101: Geldbußen der Kommission gegen GPAI-Anbieter -/

/-- Tatbestände nach Art. 101 Abs. 1 Buchst. a bis d. -/
inductive Art101Tatbestand where
  /-- Buchst. a: Verstoß gegen die einschlägigen Bestimmungen dieser Verordnung. -/
  | pflichtverstoss
  /-- Buchst. b: Nichtbefolgung von Art. 91 oder falsche/unvollständige/irreführende Informationen. -/
  | informationsverstossArt91
  /-- Buchst. c: Nichtbefolgung einer nach Art. 93 geforderten Maßnahme. -/
  | massnahmenverstossArt93
  /-- Buchst. d: Verweigerung des Zugangs für eine Bewertung nach Art. 92. -/
  | zugangsverweigerungArt92
deriving DecidableEq, Repr

/-- Sachverhalt einer Geldbuße der Kommission gegen einen GPAI-Anbieter nach Art. 101 Abs. 1. -/
structure Fall101 where
  tatbestand : Art101Tatbestand
  /-- Vorsatz oder Fahrlässigkeit (Art. 101 Abs. 1). -/
  verschulden : Ergebnis
  busse : Nat
  jahresumsatz : Nat
deriving Repr

/-- Art. 101 Abs. 1 i. V. m. Art. 113 Abs. 3 Buchst. b (Geltungsbeginn 2. 8. 2026 — ausdrücklich
    ausgenommen vom vorgezogenen Start am 2. 8. 2025):
    `stichtag` bezeichnet den Tatzeitpunkt (unbeschadet Art. 49 Abs. 1 Satz 3 GRCh bei milderer
    späterer Fassung). Höchstgrenze 15 000 000 EUR oder 3 % des weltweiten Vorjahresumsatzes, je
    nachdem, welcher Betrag höher ist; setzt Vorsatz oder Fahrlässigkeit voraus. -/
def art101Geldbusse (stichtag : DatumZahl) (f : Fall101) : Ergebnis :=
  if !bereichAnwendbar stichtag .allgemeinUndArt50UndArt101 then .nein
  else if f.verschulden == .nein then .nein
  else if decide (f.busse ≤ 15000000) || hoechstensProzent 3 f.busse f.jahresumsatz then .offen
  else .nein

/-! ## Schwellen-, Grenz- und Struktursätze -/

/-- Art. 50 i. V. m. Art. 111 Abs. 4: Stichtag 2. 8. 2026 und Übergangsschwelle 2. 12. 2026
    beidseitig, Ausnahmen, Rückausnahmen, Gegenbeispiele und `.offen`-Wertungen. -/
theorem art50_transparenz_grenzfaelle :
    -- Abs. 1: Stichtag 2. 8. 2026 beidseitig
    art50Abs1InteraktionPflicht 20260801 true .nein false false = .nein ∧
    art50Abs1InteraktionPflicht 20260802 true .nein false false = .ja ∧
    -- Abs. 1: Offensichtlichkeit offen → `.offen`; eindeutig offensichtlich → `.nein`
    art50Abs1InteraktionPflicht 20260802 true .offen false false = .offen ∧
    art50Abs1InteraktionPflicht 20260802 true .ja false false = .nein ∧
    -- Abs. 1: Strafverfolgungsausnahme vs. Rückausnahme bei öffentlicher Strafanzeige
    art50Abs1InteraktionPflicht 20260802 true .nein true false = .nein ∧
    art50Abs1InteraktionPflicht 20260802 true .nein true true = .ja ∧
    -- Abs. 2: Stichtag 2. 8. 2026 (Neusysteme) und Übergangsschwelle 2. 12. 2026 (Art. 111 Abs. 4
    -- für vor dem 2. 8. 2026 in Verkehr gebrachte Systeme) jeweils beidseitig
    art50Abs2KennzeichnungPflicht 20260801 false true false .ja false = .nein ∧
    art50Abs2KennzeichnungPflicht 20260802 false true false .ja false = .ja ∧
    art50Abs2KennzeichnungPflicht 20261201 true true false .ja false = .nein ∧
    art50Abs2KennzeichnungPflicht 20261202 true true false .ja false = .ja ∧
    -- Abs. 2: Ausnahmen — Standardbearbeitung, unwesentliche Veränderung (`.nein`),
    -- „wesentlich“ offen (`.offen`), Strafverfolgung zugelassen
    art50Abs2KennzeichnungPflicht 20260802 false true true .ja false = .nein ∧
    art50Abs2KennzeichnungPflicht 20260802 false true false .nein false = .nein ∧
    art50Abs2KennzeichnungPflicht 20260802 false true false .offen false = .offen ∧
    art50Abs2KennzeichnungPflicht 20260802 false true false .ja true = .nein ∧
    -- Abs. 3: Emotionserkennung / biometrische Kategorisierung
    art50Abs3BiometrieEmotionPflicht 20260802 true false = .ja ∧
    art50Abs3BiometrieEmotionPflicht 20260802 true true = .nein ∧
    -- Abs. 4 UAbs. 1: Deepfake — voll, eingeschränkt bei Kunst/Satire, offen, Strafverfolgung
    art50Abs4DeepfakePflicht 20260802 true false .nein = .voll ∧
    art50Abs4DeepfakePflicht 20260802 true false .ja = .eingeschraenktWerk ∧
    art50Abs4DeepfakePflicht 20260802 true false .offen = .offen ∧
    art50Abs4DeepfakePflicht 20260802 true true .nein = .keine ∧
    -- Abs. 4 UAbs. 2: KI-Text von öffentlichem Interesse — Kontrolle und redaktionelle
    -- Verantwortung getrennt und kumulativ geprüft (Kontrolle ohne Verantwortung → Pflicht!)
    art50Abs4TextOeffentlichesInteressePflicht 20260802 true false false false = .ja ∧
    art50Abs4TextOeffentlichesInteressePflicht 20260802 true false true false = .ja ∧
    art50Abs4TextOeffentlichesInteressePflicht 20260802 true false false true = .ja ∧
    art50Abs4TextOeffentlichesInteressePflicht 20260802 true false true true = .nein ∧
    art50Abs4TextOeffentlichesInteressePflicht 20260802 true true false false = .nein := by
  decide

/-- Art. 99: Gestaffelter Geltungsbeginn aller Tatbestände nach Art. 113, Inkrafttreten des
    Midcap-Privilegs (Art. 99 Abs. 6a) am 27. 7. 2026 beidseitig, alle drei Bußgeldstufen
    beidseitig und KMU-Umkehr (Abs. 6). -/
theorem art99_stufen_und_kmu_midcap_umkehr :
    -- Stichtag 2. 8. 2025 beidseitig (Art. 5 Abs. 1 a–h, Abs. 4 Buchst. f, Abs. 5)
    art99Geldbusse .wortlaut 20250801 .grossunternehmen .verbotenePraktikArt5 1000 100000000 = .nein ∧
    art99Geldbusse .wortlaut 20250802 .grossunternehmen .verbotenePraktikArt5 1000 100000000 = .offen ∧
    art99Geldbusse .wortlaut 20250801 .grossunternehmen .notifizierteStellenAbs4f 1000 100000000 = .nein ∧
    art99Geldbusse .wortlaut 20250802 .grossunternehmen .notifizierteStellenAbs4f 1000 100000000 = .offen ∧
    -- Gestaffelter Geltungsbeginn weiterer Art.-99-Tatbestände nach Art. 113 (vor Geltung der
    -- zugrunde liegenden Pflicht stets `.nein`, nicht `.offen`)
    art99Geldbusse .wortlaut 20260801 .grossunternehmen .transparenzArt50Abs4g 1000 100000000 = .nein ∧
    art99Geldbusse .wortlaut 20260802 .grossunternehmen .transparenzArt50Abs4g 1000 100000000 = .offen ∧
    art99Geldbusse .wortlaut 20261201 .grossunternehmen .verbotenePraktikArt5IntimeInhalteCsam 1000 100000000 = .nein ∧
    art99Geldbusse .wortlaut 20261202 .grossunternehmen .verbotenePraktikArt5IntimeInhalteCsam 1000 100000000 = .offen ∧
    art99Geldbusse .wortlaut 20271201 .grossunternehmen .hochrisikoAnhangIIIAbs4aBisE 1000 100000000 = .nein ∧
    art99Geldbusse .wortlaut 20271202 .grossunternehmen .hochrisikoAnhangIIIAbs4aBisE 1000 100000000 = .offen ∧
    art99Geldbusse .wortlaut 20280801 .grossunternehmen .hochrisikoAnhangIAbs4aBisE 1000 100000000 = .nein ∧
    art99Geldbusse .wortlaut 20280802 .grossunternehmen .hochrisikoAnhangIAbs4aBisE 1000 100000000 = .offen ∧
    -- Inkrafttreten Art. 99 Abs. 6a (VO (EU) 2026/1744) am 27. 7. 2026 beidseitig:
    -- Umsatz 100 Mio. EUR, Abs. 5 (7,5 Mio. / 1 % = 1 Mio.): am 26. 7. 2026 gilt noch der höhere
    -- Betrag (7,5 Mio. EUR), ab 27. 7. 2026 der niedrigere Betrag (1 Mio. EUR)!
    art99Geldbusse .wortlaut 20260726 .kleinesMidcap .falscheInformationAbs5 7500000 100000000 = .offen ∧
    art99Geldbusse .wortlaut 20260726 .kleinesMidcap .falscheInformationAbs5 7500001 100000000 = .nein ∧
    art99Geldbusse .wortlaut 20260727 .kleinesMidcap .falscheInformationAbs5 1000000 100000000 = .offen ∧
    art99Geldbusse .wortlaut 20260727 .kleinesMidcap .falscheInformationAbs5 1000001 100000000 = .nein ∧
    -- Umsatz 100 Mio. EUR: 7 % = 7 Mio. EUR < 35 Mio. EUR
    -- Großunternehmen (höherer Betrag): 35 Mio. EUR zulässig, 35 000 001 EUR unzulässig
    art99Geldbusse .wortlaut 20260802 .grossunternehmen .verbotenePraktikArt5 35000000 100000000 = .offen ∧
    art99Geldbusse .wortlaut 20260802 .grossunternehmen .verbotenePraktikArt5 35000001 100000000 = .nein ∧
    -- KMU/Start-up (Abs. 6, niedrigerer Betrag): 7 Mio. EUR zulässig, 7 000 001 EUR unzulässig!
    art99Geldbusse .wortlaut 20260802 .kmuOderStartup .verbotenePraktikArt5 7000000 100000000 = .offen ∧
    art99Geldbusse .wortlaut 20260802 .kmuOderStartup .verbotenePraktikArt5 7000001 100000000 = .nein ∧
    -- Kleines Midcap (Abs. 6a): Bei Art. 5 (Abs. 3) gilt WEITERHIN der höhere Betrag (35 Mio. EUR)!
    art99Geldbusse .wortlaut 20260802 .kleinesMidcap .verbotenePraktikArt5 35000000 100000000 = .offen ∧
    art99Geldbusse .wortlaut 20260802 .kleinesMidcap .verbotenePraktikArt5 35000001 100000000 = .nein ∧
    -- Kleines Midcap bei Abs. 4 (ab 27. 7. 2026, 15 Mio. / 3 % = 3 Mio.): niedrigerer Betrag = 3 Mio. EUR!
    art99Geldbusse .wortlaut 20260802 .kleinesMidcap .transparenzArt50Abs4g 3000000 100000000 = .offen ∧
    art99Geldbusse .wortlaut 20260802 .kleinesMidcap .transparenzArt50Abs4g 3000001 100000000 = .nein ∧
    -- Großunternehmen bei Abs. 4 (100 Mio. EUR Umsatz): höherer Betrag = 15 Mio. EUR
    art99Geldbusse .wortlaut 20260802 .grossunternehmen .transparenzArt50Abs4g 15000000 100000000 = .offen ∧
    art99Geldbusse .wortlaut 20260802 .grossunternehmen .transparenzArt50Abs4g 15000001 100000000 = .nein ∧
    -- Umsatz 1 Mrd. EUR: 7 % = 70 Mio. EUR > 35 Mio. EUR
    -- Großunternehmen: 70 Mio. EUR (höherer Betrag), KMU: 35 Mio. EUR (niedrigerer Betrag!)
    art99Geldbusse .wortlaut 20260802 .grossunternehmen .verbotenePraktikArt5 70000000 1000000000 = .offen ∧
    art99Geldbusse .wortlaut 20260802 .grossunternehmen .verbotenePraktikArt5 70000001 1000000000 = .nein ∧
    art99Geldbusse .wortlaut 20260802 .kmuOderStartup .verbotenePraktikArt5 35000000 1000000000 = .offen ∧
    art99Geldbusse .wortlaut 20260802 .kmuOderStartup .verbotenePraktikArt5 35000001 1000000000 = .nein ∧
    -- Abs. 5 (7,5 Mio. / 1 %): Großunternehmen bei 100 Mio. EUR Umsatz → 7,5 Mio. EUR
    art99Geldbusse .wortlaut 20260802 .grossunternehmen .falscheInformationAbs5 7500000 100000000 = .offen ∧
    art99Geldbusse .wortlaut 20260802 .grossunternehmen .falscheInformationAbs5 7500001 100000000 = .nein ∧
    -- Modellannahmen-Divergenz bei 0 EUR Vorjahresumsatz eines Start-ups
    art99Geldbusse .wortlaut 20260802 .kmuOderStartup .transparenzArt50Abs4g 1 0 = .nein ∧
    art99Geldbusse .ohneVorjahresumsatzOffen 20260802 .kmuOderStartup .transparenzArt50Abs4g 1 0 = .offen ∧
    -- Behörde nach Abs. 8: stets `.offen` ab Geltungsbeginn
    art99Geldbusse .wortlaut 20250802 .behoerdeOderOeffentlicheStelle .verbotenePraktikArt5 99999999 0 = .offen := by
  decide

/-- Art. 101: Stichtag 2. 8. 2026 beidseitig, 15 Mio. EUR / 3 % (höherer Betrag) und Verschulden. -/
theorem art101_gpai_bussgeld_grenzen :
    let fallKlein : Fall101 :=
      { tatbestand := .pflichtverstoss, verschulden := .ja,
        busse := 15000000, jahresumsatz := 100000000 }
    let fallGross : Fall101 :=
      { tatbestand := .zugangsverweigerungArt92, verschulden := .ja,
        busse := 30000000, jahresumsatz := 1000000000 }
    -- Stichtag 2. 8. 2026 beidseitig (trotz GPAI-Start am 2. 8. 2025!)
    art101Geldbusse 20260801 fallKlein = .nein ∧
    art101Geldbusse 20260802 fallKlein = .offen ∧
    art101Geldbusse 20260802 { fallKlein with busse := 15000001 } = .nein ∧
    -- Bei 1 Mrd. EUR Umsatz: 3 % = 30 Mio. EUR > 15 Mio. EUR
    art101Geldbusse 20260802 fallGross = .offen ∧
    art101Geldbusse 20260802 { fallGross with busse := 30000001 } = .nein ∧
    -- Ohne Vorsatz oder Fahrlässigkeit keine Geldbuße
    art101Geldbusse 20260802 { fallGross with verschulden := .nein } = .nein ∧
    art101Geldbusse 20260802 { fallGross with verschulden := .offen } = .offen := by
  decide

-- Definitionssätze zu Art. 99 und Art. 101 --

/-- Art. 99 bestimmt die Angemessenheit einer konkreten Geldbuße nie abschließend mit `.ja`. -/
theorem art99_nie_ja_definition (l : LesartArt99Nullumsatz) (d : DatumZahl)
    (k : Akteurskategorie99) (t : Art99Tatbestand) (b u : Nat) :
    art99Geldbusse l d k t b u ≠ .ja := by
  unfold art99Geldbusse
  split
  · decide
  · split <;> decide

/-- Art. 101 bestimmt die Angemessenheit einer konkreten Geldbuße nie abschließend mit `.ja`. -/
theorem art101_nie_ja_definition (d : DatumZahl) (f : Fall101) :
    art101Geldbusse d f ≠ .ja := by
  unfold art101Geldbusse
  split
  · decide
  · split
    · decide
    · split <;> decide

/-- Hierarchie der Obergrenzen in Art. 99 Abs. 3 bis 6a: Die KMU-Obergrenze ist zu jedem
    Tatzeitpunkt `d` nie höher als die Obergrenze für kleine Midcap-Unternehmen. -/
theorem art99_kmu_nie_hoeher_als_midcap (l : LesartArt99Nullumsatz) (d : DatumZahl)
    (t : Art99Tatbestand) (b u : Nat)
    (h : art99InnerhalbObergrenze l d .kmuOderStartup t b u = true) :
    art99InnerhalbObergrenze l d .kleinesMidcap t b u = true := by
  unfold art99InnerhalbObergrenze at h ⊢
  have hKmu : giltNiedrigererBetrag d .kmuOderStartup t = true := rfl
  rw [hKmu] at h
  cases hMid : giltNiedrigererBetrag d .kleinesMidcap t
  · simp only [↓reduceIte, Bool.false_eq_true] at h ⊢
    split at h <;> simp_all
  · exact h

/-- Hierarchie der Obergrenzen in Art. 99 Abs. 3 bis 6a: Die Obergrenze für kleine Midcap-Unternehmen
    ist zu jedem Tatzeitpunkt `d` nie höher als die Obergrenze für Großunternehmen. -/
theorem art99_midcap_nie_hoeher_als_grossunternehmen (l : LesartArt99Nullumsatz) (d : DatumZahl)
    (t : Art99Tatbestand) (b u : Nat)
    (h : art99InnerhalbObergrenze l d .kleinesMidcap t b u = true) :
    art99InnerhalbObergrenze l d .grossunternehmen t b u = true := by
  unfold art99InnerhalbObergrenze at h ⊢
  cases hMid : giltNiedrigererBetrag d .kleinesMidcap t
  · simpa [hMid] using h
  · simp only [hMid, ↓reduceIte] at h
    split at h <;> simp_all

/-- Transitivität: Die KMU-Obergrenze ist nie höher als die Großunternehmens-Obergrenze. -/
theorem art99_kmu_nie_hoeher_als_grossunternehmen (l : LesartArt99Nullumsatz) (d : DatumZahl)
    (t : Art99Tatbestand) (b u : Nat)
    (h : art99InnerhalbObergrenze l d .kmuOderStartup t b u = true) :
    art99InnerhalbObergrenze l d .grossunternehmen t b u = true :=
  art99_midcap_nie_hoeher_als_grossunternehmen l d t b u
    (art99_kmu_nie_hoeher_als_midcap l d t b u h)

/-- Monotonie bei Art. 101: Höherer Umsatz lässt eine zuvor zulässige Buße zulässig. -/
theorem art101_monoton_umsatz (d : DatumZahl) (f : Fall101) (u : Nat)
    (hu : f.jahresumsatz ≤ u) (h : art101Geldbusse d f = .offen) :
    art101Geldbusse d { f with jahresumsatz := u } = .offen := by
  unfold art101Geldbusse at *
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · rename_i hD hV hCap
        simp only [Bool.or_eq_true] at hCap
        have hCap' : (decide (f.busse ≤ 15000000) || hoechstensProzent 3 f.busse u) = true := by
          simp only [Bool.or_eq_true]
          rcases hCap with hFix | hPct
          · exact Or.inl hFix
          · exact Or.inr (hoechstensProzent_umsatz_monoton 3 f.busse f.jahresumsatz u hu hPct)
        simp [hD, hV, hCap']
      · cases h

end EuLawLean.AIAct
