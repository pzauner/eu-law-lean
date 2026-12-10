import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# DORA: Anwendungsbereich, NIS-2-Vorrang, Verhältnismäßigkeit und vereinfachter Rahmen (Art. 1–4, 16, 64 VO (EU) 2022/2554)

Rechtsakt: Verordnung (EU) 2022/2554 des Europäischen Parlaments und des Rates vom 14. Dezember 2022
über die digitale operationale Resilienz im Finanzsektor und zur Änderung der Verordnungen (EG)
Nr. 1060/2009, (EU) Nr. 648/2012, (EU) Nr. 600/2014, (EU) Nr. 909/2014 und (EU) 2016/1011
(Digital Operational Resilience Act / DORA), konsolidierte Fassung vom 27. 12. 2022 inkl.
Berichtigung ABl. L 90822 vom 19. 12. 2024, S. 1 (CELEX `02022R2554-20221227`; Erwägungsgründe aus
der Amtsblatt-Erstfassung `32022R2554`; ergänzend Art. 2 Abs. 10 und Art. 4 NIS-2-Richtlinie
(EU) 2022/2555 aus `02022L2555-20221227` bzw. `32022L2555`).

Berichtigungsgeschichte (Erstfassung `32022R2554` vs. konsolidierte Fassung `02022R2554-20221227`):
* Die Berichtigung ABl. L 90822 vom 19. 12. 2024 betrifft im operativen Teil (Art. 1–58) inhaltlich
  **Art. 6 Abs. 8 Buchst. h**: In der Erstfassung `32022R2554` hieß es „für IKT-bezogene Vorfälle
  eine Kommunikationsstrategie dargelegt wird, die gemäß Artikel 14 offengelegt werden muss“
  (sprachlich missverständlich auf die Kommunikationsstrategie bezogen); die konsolidierte Fassung
  `02022R2554-20221227` berichtigt dies zu „für den Fall von IKT-bezogenen Vorfällen, die gemäß
  Artikel 14 offengelegt werden müssen, eine Kommunikationsstrategie dargelegt wird“.

Modelliert:
* **Art. 64**: Inkrafttreten (20. Tag nach Veröffentlichung im ABl. L 333 vom 27. 12. 2022, also
  `20230116`) und unmittelbarer Geltungsbeginn ab dem **17. Januar 2025** (`20250117`).
* **Art. 2 Abs. 1–4 und Art. 1 Abs. 3**: Persönlicher und sachlicher Geltungsbereich mit sämtlichen
  **20 Kategorien von Finanzunternehmen** (Art. 2 Abs. 1 Buchst. a–t, Legaldefinition Art. 2 Abs. 2)
  sowie **IKT-Drittdienstleistern** (Art. 2 Abs. 1 Buchst. u); gesetzliche Bereichsausnahmen in
  Art. 2 Abs. 3 Buchst. a–f (kleine AIFM nach Art. 3 Abs. 2 RL 2011/61/EU, kleine Versicherungs-
  und Rückversicherungsunternehmen nach Art. 4 RL 2009/138/EG, Einrichtungen der betrieblichen
  Altersversorgung — **DE** „weniger als 15“ vs. **EN** „not more than 15 members“, **FR** „ne
  comptent pas plus de quinze“ und **ErwG 39** „nicht mehr als 15“ Versorgungsanwärter —,
  MiFID-II-ausgenommene Personen nach Art. 2–3 RL 2014/65/EU ausschließlich im Bereich der
  Wertpapierfirmen, Versicherungsvermittler als KMU sowie Postgiroämter nach Art. 2 Abs. 5
  Nr. 3 RL 2013/36/EU); **fakultative nationale Ausnahme** nach Art. 2 Abs. 4 für Stellen i. S. d.
  Art. 2 Abs. 5 Nr. 4–23 RL 2013/36/EU sowie Vorbehalt grundlegender Staatsfunktionen nach Art. 1
  Abs. 3.
* **Art. 3 Nr. 53, 60, 63, 64**: Schwellenwerte für **kleine EbAV** (`< 100` Versorgungsanwärter
  übereinstimmend in DE, EN und FR in Art. 3 Nr. 53 entsprechend Art. 5 RL (EU) 2016/2341 vs.
  nachrangiger ErwG-42-Ungenauigkeit „nicht mehr als 100“) sowie die drei DORA-eigenen
  Größenklassen **Kleinstunternehmen** (`< 10` Beschäftigte und Umsatz bzw. Bilanzsumme `≤ 2 Mio. EUR`,
  unter zwingendem Ausschluss von Handelsplätzen, zentralen Gegenparteien, Transaktionsregistern
  und Zentralverwahrern), **Kleinunternehmen** (`10 ≤ Beschäftigte < 50` und `2 Mio. EUR < Umsatz bzw. Bilanzsumme ≤ 10 Mio. EUR`)
  und **mittleres Unternehmen** (kein Kleinunternehmen, `< 250` Beschäftigte und Umsatz `≤ 50 Mio. EUR`
  und/oder Bilanzsumme `≤ 43 Mio. EUR`). Hinweis zur operativen Reichweite: „Kleinunternehmen“
  (Nr. 63) und „mittleres Unternehmen“ (Nr. 64) wirken im operativen Text ausschließlich in
  **Art. 2 Abs. 3 Buchst. e** (KMU-Ausnahme für Versicherungsvermittler), wo Nr. 64 jede mögliche
  Regelungslücke schließt; für die vier von Nr. 60 ausgeschlossenen Marktinfrastrukturen entsteht
  aus dem Wortlaut von Nr. 64 daher keine materielle Rechtsfolge.
* **Art. 1 Abs. 2 DORA i. V. m. Art. 2 Abs. 10, Art. 4 Abs. 1–2 NIS-2-RL (EU) 2022/2555 und Art. 32 Abs. 8 DORA**:
  *Lex-specialis*-Vorrang von DORA gegenüber NIS-2 für unter DORA fallende Finanzunternehmen,
  Fortgeltung der NIS-2-RL nach Art. 4 Abs. 1 Satz 2 NIS-2 für gesetzlich nach **Art. 2 Abs. 3**
  DORA ausgenommene Stellen (z. B. Postgiroamt nach Art. 2 Abs. 3 Buchst. f), hingegen
  **Doppelbefreiung** nach **Art. 2 Abs. 10 NIS-2** für national nach **Art. 2 Abs. 4 DORA**
  ausgenommene Stellen i. S. d. Art. 2 Abs. 5 Nr. 4–23 RL 2013/36/EU (weder DORA noch NIS-2
  gelten!), sowie **kumulative Parallelaufsicht** (DORA und NIS-2 nebeneinander) nach Art. 32
  Abs. 8 DORA und ErwG 20 **ausschließlich** für als kritisch eingestufte IKT-Drittdienstleister
  (**CTPP**), nicht für sonstige IKT-Drittdienstleister.
* **Art. 4 und Art. 16 (entkoppelt von Art. 3 Nr. 60)**: Verhältnismäßigkeitsgrundsatz und
  **vereinfachter IKT-Risikomanagementrahmen** (Art. 16 Abs. 1 UAbs. 1: Befreiung von Art. 5–15
  für genau fünf Kategorien — kleine/nicht verflochtene Wertpapierfirmen, PSD2-ausgenommene
  Zahlungsinstitute, CRD-Art.-2-Abs.-5-Nr.-4–23-Institute ohne nationales Art.-2-Abs.-4-Opt-out,
  EMD2-ausgenommene E-Geld-Institute und kleine EbAV `< 100`), in präziser, **entkoppelter**
  Abgrenzung zu **Kleinstunternehmen** nach Art. 3 Nr. 60: Beide Statusmerkmale werden unabhängig
  voneinander in `RisikomanagementEinordnung` geführt, sodass (a) Kleinstunternehmen nicht unter
  Art. 16 Abs. 1 UAbs. 1 fallen, sofern sie nicht einer der fünf Kategorien angehören, und (b) ein
  Art.-16-Institut, das *zugleich* Kleinstunternehmen ist (z. B. kleine EbAV mit 50 Anwärtern,
  `< 10` Beschäftigten und `≤ 2 Mio. EUR`), sowohl den vereinfachten Rahmen des Art. 16 als auch
  sämtliche Kleinstunternehmens-Privilegien (Art. 24 Abs. 1, 3–6, Art. 25 Abs. 3, Art. 26 Abs. 1,
  Art. 28 Abs. 2, Art. 30 Abs. 3 UAbs. 2) behält.
  Redaktioneller Hinweis zu **Art. 16 Abs. 3 Buchst. a**: Rein deutscher Übersetzungsfehler
  („in Absatz 1 Unterabsatz 1 Buchstabe a“ — Unterabsatz 1 hat keine Buchstaben), während die
  englische Fassung korrekt auf „*second subparagraph*“ (Unterabsatz 2) verweist; praktisch durch
  die Delegierte Verordnung (EU) 2024/1774 (RTS zum vereinfachten IKT-Risikomanagementrahmen)
  aufgelöst.

Lesarten:
* `LesartEbavSchwelle15` zur echten mehrsprachigen Sprachfassungsdivergenz im verbindlichen Text
  des **Art. 2 Abs. 3 Buchst. c** bei exakt `15` Versorgungsanwärtern: `wortlautDeWenigerAls15`
  wendet die deutsche Fassung („weniger als 15“ → `< 15`, bei `15` gilt DORA) an;
  `enFrUndErwg39NichtMehrAls15` folgt der englischen („not more than 15 members“) und französischen
  („ne comptent pas plus de quinze“) Fassung des Art. 2 Abs. 3 Buchst. c sowie dem deutschen
  ErwG 39 („nicht mehr als 15“ → `≤ 15`, bei `15` noch ausgenommen).
* `LesartEbavSchwelle100` zum Grenzwert von exakt `100` Versorgungsanwärtern bei kleinen EbAV:
  `wortlautArt3Nr53Streng` gibt den verbindlichen Artikeltext des Art. 3 Nr. 53 wieder, in dem DE
  („weniger als 100“), EN („fewer than 100“) und FR („moins de 100“) übereinstimmend `< 100`
  verlangen (entsprechend Art. 5 RL (EU) 2016/2341); `erwg42NichtMehrAls100` dokumentiert demgegenüber
  die dem verbindlichen Artikeltext strikt nachrangige Ungenauigkeit in ErwG 42 („nicht mehr als 100“;
  keine gleichrangige Sprachfassungsdivergenz).

Nicht modelliert:
* Sektorspezifische Zulassungs- und Ausnahmevoraussetzungen der in Art. 2 und Art. 3 verwiesenen
  Finanzmarktrechtsakte (CRR, CRD, PSD2, EMD2, MiFID II, MiCA, AIFMD, Solvabilität II, IFR, EbAV-II,
  EMIR, CSDR, MiFIR, BMR, ECSPR, Verbriefungs-VO): Ob ein Unternehmen die jeweilige sektorale
  Ausnahme erfüllt, wird ehrlich als `Option Bool` bzw. Zahlparameter übergeben.
* Konkrete mitgliedstaatliche Mitteilungen nach Art. 2 Abs. 4 Satz 2–3 über die Inanspruchnahme der
  fakultativen Ausnahme (als expliziter Parameter `mitgliedstaatNutztArt2Abs4Ausnahme : Option Bool`).
* Inhaltliche Ausgestaltung der Verhältnismäßigkeitsabwägung nach Art. 4 Abs. 1–3 (Größe,
  Gesamtrisikoprofil, Art, Umfang und Komplexität) und der RTS nach Art. 16 Abs. 3.
* Verhältnis zur CER-Richtlinie (EU) 2022/2557 (ErwG 19) und die Änderungsartikel 58–63.
-/

namespace EuLawLean.DORA

open EuLawLean

/-- Verordnung (EU) 2022/2554 (Digital Operational Resilience Act / DORA). -/
def doraVO : Rechtsakt where
  celex := "02022R2554-20221227"
  kurz := "DORA"
  titel := "Verordnung (EU) 2022/2554 über die digitale operationale Resilienz im Finanzsektor"
  fassung := "konsolidierte Fassung vom 27. 12. 2022 inkl. Berichtigung ABl. L 90822 vom 19. 12. 2024 (Erwägungsgründe aus Erstfassung 32022R2554)"

/-- NIS-2-Richtlinie (EU) 2022/2555 für die lex-specialis-Abgrenzung nach Art. 1 Abs. 2 DORA. -/
def nis2RL : Rechtsakt where
  celex := "32022L2555"
  kurz := "NIS-2-RL"
  titel := "Richtlinie (EU) 2022/2555 über Maßnahmen für ein hohes gemeinsames Cybersicherheitsniveau in der Union"
  fassung := "ABl. L 333 vom 27. 12. 2022, S. 80"

/-- Datenschutz-Grundverordnung (EU) 2016/679 für Parallelmeldepflichten (Art. 33 DSGVO). -/
def dsgvoVO : Rechtsakt where
  celex := "02016R0679-20160504"
  kurz := "DSGVO"
  titel := "Verordnung (EU) 2016/679 (Datenschutz-Grundverordnung)"
  fassung := "konsolidierte Fassung vom 4. 5. 2016"

/-- Kalenderstichtag als JJJJMMTT-Zahl für Stichtagsvergleiche innerhalb des DORA-Pakets. -/
abbrev DatumZahl := Nat

/-- Exakte verstrichene Frist in vollen Kalendermonaten und zusätzlichen Tagen (ohne pauschale 30-Tage-Näherung). -/
structure VerstricheneFrist where
  volleMonate : Nat
  ueberschussTage : Nat
deriving DecidableEq, Repr

/-- Prüft, ob eine verstrichene Frist höchstens `maxMonate` Kalendermonate beträgt. -/
def innerhalbMonate (f : VerstricheneFrist) (maxMonate : Nat) : Bool :=
  f.volleMonate < maxMonate || (f.volleMonate == maxMonate && f.ueberschussTage == 0)

/-- Dreiwertige Konjunktion für kumulative Tatbestandsmerkmale. -/
def ergebnisUnd (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .nein, _ | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion für alternative Tatbestandsmerkmale. -/
def ergebnisOder (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .ja, _ | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation. -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Umwandlung eines eindeutigen Wahrheitswerts in `Ergebnis`. -/
def vonBool (b : Bool) : Ergebnis :=
  if b then .ja else .nein

/-- Umwandlung eines optional geklärten Sachverhaltsmerkmals in `Ergebnis`. -/
def vonOption : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## Wörtliche Zitate (`02022R2554-20221227`, ErwG aus `32022R2554`, NIS-2 aus `32022L2555`) -/

def art1_2 : Zitat := zitat "02022R2554-20221227" "Art. 1 Abs. 2"
  "In Bezug auf Finanzunternehmen, die gemäß den nationalen Vorschriften zur Umsetzung von Artikel 3 \
  der Richtlinie (EU) 2022/2555 als wesentliche oder wichtige Unternehmen ermittelt wurden, gilt \
  diese Verordnung für die Zwecke von Artikel 4 der genannten Richtlinie als sektorspezifischer \
  Rechtsakt der Union."

def art1_3 : Zitat := zitat "02022R2554-20221227" "Art. 1 Abs. 3"
  "Diese Verordnung lässt die Zuständigkeiten der Mitgliedstaaten für grundlegende Funktionen des \
  Staates in Bezug auf die öffentliche Sicherheit, die Landesverteidigung und die nationale \
  Sicherheit im Einklang mit dem Unionsrecht unberührt."

def art2_1_eingang : Zitat := zitat "02022R2554-20221227" "Art. 2 Abs. 1"
  "Unbeschadet der Absätze 3 und 4 gilt diese Verordnung für folgende Unternehmen:"

def art2_2 : Zitat := zitat "02022R2554-20221227" "Art. 2 Abs. 2"
  "Für die Zwecke dieser Verordnung werden die in Absatz 1 Buchstaben a bis t genannten Unternehmen \
  zusammen als „Finanzunternehmen“ bezeichnet."

def art2_3 : Zitat := zitat "02022R2554-20221227" "Art. 2 Abs. 3"
  "Diese Verordnung gilt nicht für: a) Verwalter alternativer Investmentfonds im Sinne von Artikel 3 \
  Absatz 2 der Richtlinie 2011/61/EU; b) Versicherungs- und Rückversicherungsunternehmen im Sinne \
  von Artikel 4 der Richtlinie 2009/138/EG; c) Einrichtungen der betrieblichen Altersversorgung, \
  die Altersversorgungssysteme mit insgesamt weniger als 15 Versorgungsanwärtern betreiben; d) gemäß \
  den Artikeln 2 und 3 der Richtlinie 2014/65/EU ausgenommene natürliche oder juristische Personen; \
  e) Versicherungsvermittler, Rückversicherungsvermittler und Versicherungsvermittler in \
  Nebentätigkeit, bei denen es sich um Kleinstunternehmen oder kleine oder mittlere Unternehmen \
  handelt; f) Postgiroämter im Sinne von Artikel 2 Absatz 5 Nummer 3 der Richtlinie 2013/36/EU."

def art2_4 : Zitat := zitat "02022R2554-20221227" "Art. 2 Abs. 4"
  "Die Mitgliedstaaten können die in Artikel 2 Absatz 5 Nummern 4 bis 23 der Richtlinie 2013/36/EU \
  aufgeführten Stellen, die sich in ihrem jeweiligen Hoheitsgebiet befinden, vom Geltungsbereich \
  dieser Verordnung ausnehmen. Macht ein Mitgliedstaat von dieser Möglichkeit Gebrauch, so setzt er \
  die Kommission hiervon sowie von allen nachfolgenden Änderungen in Kenntnis. Die Kommission macht \
  diese Informationen auf ihrer Website oder auf andere leicht zugängliche Weise öffentlich \
  zugänglich."

def art3_nr1 : Zitat := zitat "02022R2554-20221227" "Art. 3 Nr. 1"
  "„digitale operationale Resilienz“ die Fähigkeit eines Finanzunternehmens, seine operative \
  Integrität und Betriebszuverlässigkeit aufzubauen, zu gewährleisten und zu überprüfen, indem es \
  entweder direkt oder indirekt durch Nutzung der von IKT-Drittdienstleistern bereitgestellten \
  Dienste das gesamte Spektrum an IKT-bezogenen Fähigkeiten sicherstellt, die erforderlich sind, um \
  die Sicherheit der Netzwerk- und Informationssysteme zu gewährleisten, die von einem \
  Finanzunternehmen genutzt werden und die kontinuierliche Erbringung von Finanzdienstleistungen \
  und deren Qualität, einschließlich bei Störungen, unterstützen;"

def art3_nr19 : Zitat := zitat "02022R2554-20221227" "Art. 3 Nr. 19"
  "„IKT-Drittdienstleister“ ein Unternehmen, das IKT-Dienstleistungen bereitstellt;"

def art3_nr21 : Zitat := zitat "02022R2554-20221227" "Art. 3 Nr. 21"
  "„IKT-Dienstleistungen“ digitale Dienste und Datendienste, die über IKT-Systeme einem oder \
  mehreren internen oder externen Nutzern dauerhaft bereitgestellt werden, einschließlich Hardware \
  als Dienstleistung und Hardwaredienstleistungen, wozu auch technische Unterstützung durch den \
  Hardwareanbieter mittels Software- oder Firmware-Aktualisierungen gehört, mit Ausnahme \
  herkömmlicher analoger Telefondienste;"

def art3_nr22 : Zitat := zitat "02022R2554-20221227" "Art. 3 Nr. 22"
  "„kritische oder wichtige Funktion“ eine Funktion, deren Ausfall die finanzielle Leistungsfähigkeit \
  eines Finanzunternehmens oder die Solidität oder Fortführung seiner Geschäftstätigkeiten und \
  Dienstleistungen erheblich beeinträchtigen würde oder deren unterbrochene, fehlerhafte oder \
  unterbliebene Leistung die fortdauernde Einhaltung der Zulassungsbedingungen und -verpflichtungen \
  eines Finanzunternehmens oder seiner sonstigen Verpflichtungen nach dem anwendbaren \
  Finanzdienstleistungsrecht erheblich beeinträchtigen würde;"

def art3_nr53 : Zitat := zitat "02022R2554-20221227" "Art. 3 Nr. 53"
  "„kleine Einrichtung der betrieblichen Altersversorgung“ eine Einrichtung der betrieblichen \
  Altersversorgung, die Altersversorgungssysteme mit insgesamt weniger als 100 Versorgungsanwärtern \
  betreibt;"

def art3_nr60 : Zitat := zitat "02022R2554-20221227" "Art. 3 Nr. 60"
  "„Kleinstunternehmen“ ein Finanzunternehmen, bei dem es sich nicht um einen Handelsplatz, eine \
  zentrale Gegenpartei, ein Transaktionsregister oder einen Zentralverwahrer handelt, das weniger \
  als zehn Personen beschäftigt und dessen Jahresumsatz bzw. -bilanzsumme 2 Mio. EUR nicht \
  überschreitet;"

def art3_nr63 : Zitat := zitat "02022R2554-20221227" "Art. 3 Nr. 63"
  "„Kleinunternehmen“ ein Finanzunternehmen, das 10 oder mehr, aber weniger als 50 Personen \
  beschäftigt und dessen Jahresumsatz bzw. -bilanzsumme 2 Mio. EUR überschreitet, nicht jedoch \
  10 Mio. EUR;"

def art3_nr64 : Zitat := zitat "02022R2554-20221227" "Art. 3 Nr. 64"
  "„mittleres Unternehmen“ ein Finanzunternehmen, das kein Kleinunternehmen ist, das weniger als \
  250 Personen beschäftigt und dessen Jahresumsatz 50 Mio. EUR und/oder dessen Jahresbilanzsumme \
  43 Mio. EUR nicht überschreitet;"

def art4_1 : Zitat := zitat "02022R2554-20221227" "Art. 4 Abs. 1"
  "Die Finanzunternehmen wenden die in Kapitel II festgelegten Vorschriften im Einklang mit dem \
  Grundsatz der Verhältnismäßigkeit an, wobei ihrer Größe und ihrem Gesamtrisikoprofil sowie der \
  Art, dem Umfang und der Komplexität ihrer Dienstleistungen, Tätigkeiten und Geschäfte Rechnung zu \
  tragen ist."

def art16_1_uabs1 : Zitat := zitat "02022R2554-20221227" "Art. 16 Abs. 1 UAbs. 1"
  "Artikel 5 bis 15 gelten nicht für kleine und nicht verflochtene Wertpapierfirmen, entsprechend \
  der Richtlinie (EU) 2015/2366 ausgenommene Zahlungsinstitute, entsprechend der Richtlinie \
  2013/36/EU ausgenommene Institute, für die die Mitgliedstaaten beschlossen haben, nicht von der in \
  Artikel 2 Absatz 4 der vorliegenden Verordnung genannten Möglichkeit Gebrauch zu machen, nach der \
  Richtlinie 2009/110/EG ausgenommene E-Geld-Institute und kleine Einrichtungen der betrieblichen \
  Altersversorgung."

def art16_2 : Zitat := zitat "02022R2554-20221227" "Art. 16 Abs. 2"
  "Der in Absatz 1 Unterabsatz 2 Buchstabe a genannte IKT-Risikomanagementrahmen wird regelmäßig und \
  bei Auftreten schwerwiegender IKT-bezogener Vorfälle entsprechend den aufsichtsrechtlichen \
  Anweisungen dokumentiert und überprüft."

def art16_3_a : Zitat := zitat "02022R2554-20221227" "Art. 16 Abs. 3 Buchst. a"
  "Spezifizierung der Elemente, die in den in Absatz 1 Unterabsatz 1 Buchstabe a genannten \
  IKT-Risikomanagementrahmen aufzunehmen sind;"

def art64_zitat : Zitat := zitat "02022R2554-20221227" "Art. 64"
  "Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft. Sie gilt ab dem 17. Januar 2025. Diese Verordnung ist in allen Teilen \
  verbindlich und gilt unmittelbar in jedem Mitgliedstaat."

def erwg16_lex_specialis : Zitat := zitat "32022R2554" "ErwG 16"
  "Folglich verkörpert diese Verordnung eine Lex specialis zur Richtlinie (EU) 2022/2555."

def erwg20_cloud_kumulativ : Zitat := zitat "32022R2554" "ErwG 20"
  "Der mit dieser Verordnung geschaffene Überwachungsrahmen der Union (im Folgenden \
  „Überwachungsrahmen“) gilt für alle kritischen IKT-Drittdienstleister, einschließlich Anbietern \
  von Cloud-Computing-Diensten, die Finanzunternehmen IKT-Dienstleistungen bereitstellen, und sollte \
  als Ergänzung zu der Beaufsichtigung gemäß der Richtlinie (EU) 2022/2555 betrachtet werden."

def erwg39_ebav_15 : Zitat := zitat "32022R2554" "ErwG 39"
  "Einrichtungen der betrieblichen Altersversorgung, die Altersversorgungssysteme mit insgesamt \
  nicht mehr als 15 Versorgungsanwärtern betreiben."

def erwg42_ebav_100 : Zitat := zitat "32022R2554" "ErwG 42"
  "kleine Einrichtungen der betrieblichen Altersversorgung, die unter den in Artikel 5 der \
  Richtlinie (EU) 2016/2341 festgelegten Bedingungen durch die betroffenen Mitgliedstaaten vom \
  Anwendungsbereich jener Richtlinie ausgenommen werden können und Altersversorgungssysteme \
  betreiben, die zusammen nicht mehr als 100 Mitglieder haben"

def nis2_art4_1 : Zitat := zitat "32022L2555" "Art. 4 Abs. 1"
  "Wenn wesentliche oder wichtige Einrichtungen gemäß sektorspezifischen Rechtsakten der Union \
  entweder Maßnahmen zum Cybersicherheitsrisikomanagement ergreifen oder erhebliche \
  Sicherheitsvorfälle melden müssen und wenn die entsprechenden Anforderungen in ihrer Wirkung den \
  in dieser Richtlinie festgelegten Verpflichtungen zumindest gleichwertig sind, finden die \
  einschlägigen Bestimmungen dieser Richtlinie, einschließlich der Bestimmungen über Aufsicht und \
  Durchsetzung in Kapitel VII, keine Anwendung auf solche Einrichtungen. Wenn die \
  sektorspezifischen Rechtsakte der Union nicht für alle in den Anwendungsbereich dieser Richtlinie \
  fallenden Einrichtungen eines bestimmten Sektors gelten, kommen die einschlägigen Bestimmungen \
  dieser Richtlinie weiterhin für Einrichtungen zur Anwendung, die nicht unter diese \
  sektorspezifischen Rechtsakte der Union fallen."

def nis2_art2_10 : Zitat := zitat "02022L2555-20221227" "Art. 2 Abs. 10"
  "Diese Richtlinie gilt nicht für Einrichtungen, die die Mitgliedstaaten gemäß Artikel 2 Absatz 4 \
  der Verordnung (EU) 2022/2554 vom Anwendungsbereich der genannten Verordnung ausgenommen haben."

/-! ## Zeitlicher Geltungsbeginn (Art. 64) -/

/-- Inkrafttreten: 20. Tag nach Veröffentlichung im ABl. L 333 vom 27. 12. 2022 (16. 1. 2023). -/
def inkrafttretenDatum : DatumZahl := 20230116

/-- Geltungsbeginn der gesamten Verordnung nach Art. 64 Satz 2: 17. Januar 2025. -/
def geltungsbeginnDatum : DatumZahl := 20250117

/-- Prüft, ob DORA am gegebenen Kalenderdatum nach Art. 64 Satz 2 gilt. -/
def doraZeitlichAnwendbar (datum : DatumZahl) : Bool :=
  datum ≥ geltungsbeginnDatum

/-! ## Anwendungsbereich: 20 Finanzunternehmenskategorien und IKT-Drittdienstleister (Art. 2 Abs. 1–2) -/

/-- Die 20 Kategorien von Finanzunternehmen nach Art. 2 Abs. 1 Buchst. a–t i. V. m. Art. 2 Abs. 2. -/
inductive FinanzunternehmenKategorie where
  /-- Buchst. a: Kreditinstitute (einschl. CRD-ausgenommener Institute nach Art. 2 Abs. 4 / Art. 16). -/
  | kreditinstitut
  /-- Buchst. b: Zahlungsinstitute (einschl. nach PSD2 Art. 32 Abs. 1 ausgenommener). -/
  | zahlungsinstitut
  /-- Buchst. c: Kontoinformationsdienstleister. -/
  | kontoinformationsdienstleister
  /-- Buchst. d: E-Geld-Institute (einschl. nach EMD2 Art. 9 Abs. 1 ausgenommener). -/
  | eGeldInstitut
  /-- Buchst. e: Wertpapierfirmen. -/
  | wertpapierfirma
  /-- Buchst. f: Zugelassene Krypto-Dienstleister und Emittenten wertreferenzierter Token (MiCA). -/
  | kryptoDienstleisterOderArtEmittent
  /-- Buchst. g: Zentralverwahrer (CSDR). -/
  | zentralverwahrer
  /-- Buchst. h: Zentrale Gegenparteien (CCP, EMIR). -/
  | zentraleGegenpartei
  /-- Buchst. i: Handelsplätze (MiFID II). -/
  | handelsplatz
  /-- Buchst. j: Transaktionsregister (EMIR). -/
  | transaktionsregister
  /-- Buchst. k: Verwalter alternativer Investmentfonds (AIFM). -/
  | aifVerwalter
  /-- Buchst. l: Verwaltungsgesellschaften (OGAW). -/
  | verwaltungsgesellschaft
  /-- Buchst. m: Datenbereitstellungsdienste (MiFIR). -/
  | datenbereitstellungsdienst
  /-- Buchst. n: Versicherungs- und Rückversicherungsunternehmen. -/
  | versicherungsUnternehmen
  /-- Buchst. o: Versicherungs-, Rückversicherungs- und Nebentätigkeitsvermittler. -/
  | versicherungsvermittler
  /-- Buchst. p: Einrichtungen der betrieblichen Altersversorgung (EbAV). -/
  | ebav
  /-- Buchst. q: Ratingagenturen. -/
  | ratingagentur
  /-- Buchst. r: Administratoren kritischer Referenzwerte. -/
  | administratorKritischerReferenzwerte
  /-- Buchst. s: Schwarmfinanzierungsdienstleister. -/
  | schwarmfinanzierungsdienstleister
  /-- Buchst. t: Verbriefungsregister. -/
  | verbriefungsregister
deriving DecidableEq, Repr

namespace FinanzunternehmenKategorie

/-- Vollständige Aufzählung der 20 Kategorien des Art. 2 Abs. 1 Buchst. a–t. -/
def alle : List FinanzunternehmenKategorie :=
  [ .kreditinstitut, .zahlungsinstitut, .kontoinformationsdienstleister, .eGeldInstitut,
    .wertpapierfirma, .kryptoDienstleisterOderArtEmittent, .zentralverwahrer,
    .zentraleGegenpartei, .handelsplatz, .transaktionsregister, .aifVerwalter,
    .verwaltungsgesellschaft, .datenbereitstellungsdienst, .versicherungsUnternehmen,
    .versicherungsvermittler, .ebav, .ratingagentur, .administratorKritischerReferenzwerte,
    .schwarmfinanzierungsdienstleister, .verbriefungsregister ]

theorem alle_laenge : alle.length = 20 := rfl

theorem alle_nodup : alle.Nodup := by decide

theorem mem_alle (k : FinanzunternehmenKategorie) : k ∈ alle := by
  cases k <;> decide

end FinanzunternehmenKategorie

/-- Einordnung eines Unternehmens nach Art. 2 Abs. 1 Buchst. a–u. -/
inductive UnternehmensKategorie where
  /-- Finanzunternehmen nach Art. 2 Abs. 1 Buchst. a–t i. V. m. Art. 2 Abs. 2. -/
  | finanzunternehmen (kat : FinanzunternehmenKategorie)
  /-- IKT-Drittdienstleister nach Art. 2 Abs. 1 Buchst. u. -/
  | iktDrittdienstleister
  /-- Sonstiges Unternehmen außerhalb des Art. 2 Abs. 1. -/
  | sonstigesUnternehmen
deriving DecidableEq, Repr

/-- Legaldefinition „Finanzunternehmen“ nach Art. 2 Abs. 2 (ausschließlich Buchst. a–t, nicht u). -/
def istFinanzunternehmen : UnternehmensKategorie → Bool
  | .finanzunternehmen _ => true
  | .iktDrittdienstleister => false
  | .sonstigesUnternehmen => false

/-- Die vier Kategorien des Art. 2 Abs. 1 Buchst. a–d (relevant für zahlungsbezogene Vorfälle nach Art. 23). -/
def istZahlungsbezogenesFinanzunternehmen : FinanzunternehmenKategorie → Bool
  | .kreditinstitut
  | .zahlungsinstitut
  | .kontoinformationsdienstleister
  | .eGeldInstitut => true
  | _ => false

/-- Die vier Marktinfrastrukturen, die nach Art. 3 Nr. 60 niemals als Kleinstunternehmen gelten. -/
def istMarktinfrastrukturAusschlussKleinst : FinanzunternehmenKategorie → Bool
  | .handelsplatz
  | .zentraleGegenpartei
  | .transaktionsregister
  | .zentralverwahrer => true
  | _ => false

/-! ## Unternehmensgrößenklassen nach Art. 3 Nr. 60, 63 und 64 -/

/-- Quantitative Größenmerkmale eines Finanzunternehmens (Euro-Beträge). -/
structure UnternehmensgroesseDaten where
  beschaeftigte : Nat
  jahresumsatzEuro : Nat
  jahresbilanzsummeEuro : Nat
deriving DecidableEq, Repr

/-- Art. 3 Nr. 60: Kleinstunternehmen (`< 10` Personen, Umsatz bzw. Bilanzsumme `≤ 2 Mio. EUR`,
    keine der vier ausgeschlossenen Marktinfrastrukturen). -/
def istKleinstunternehmenArt3Nr60 (kat : FinanzunternehmenKategorie)
    (d : UnternehmensgroesseDaten) : Bool :=
  !istMarktinfrastrukturAusschlussKleinst kat &&
  d.beschaeftigte < 10 &&
  (d.jahresumsatzEuro ≤ 2000000 || d.jahresbilanzsummeEuro ≤ 2000000)

/-- Art. 3 Nr. 63: Kleinunternehmen (`10 ≤ Personen < 50`, Umsatz bzw. Bilanzsumme
    `> 2 Mio. EUR` und `≤ 10 Mio. EUR`).
    Hinweise:
    * Anders als Empfehlung 2003/361/EG enthält Nr. 63 ausdrückliche *Untergrenzen*
      (`10 oder mehr` und `2 Mio. EUR überschreitet`).
    * Zuordnungsentscheidung für „Jahresumsatz bzw. -bilanzsumme“: Das Modell prüft, ob mindestens
      eine der beiden Kenngrößen (Jahresumsatz ODER Jahresbilanzsumme) für sich genommen im Korridor
      `(2 Mio. EUR, 10 Mio. EUR]` liegt (ohne Untergrenze der einen mit Obergrenze der anderen
      Kenngröße zu mischen).
    * Operative Reichweite: „Kleinunternehmen“ (Nr. 63) und „mittleres Unternehmen“ (Nr. 64) wirken
      im operativen Teil der DORA ausschließlich in **Art. 2 Abs. 3 Buchst. e** (KMU-Ausnahme für
      Versicherungsvermittler). -/
def istKleinunternehmenArt3Nr63 (d : UnternehmensgroesseDaten) : Bool :=
  10 ≤ d.beschaeftigte && d.beschaeftigte < 50 &&
  ((2000000 < d.jahresumsatzEuro && d.jahresumsatzEuro ≤ 10000000) ||
   (2000000 < d.jahresbilanzsummeEuro && d.jahresbilanzsummeEuro ≤ 10000000))

/-- Art. 3 Nr. 64: Mittleres Unternehmen (kein Kleinunternehmen, `< 250` Personen,
    Jahresumsatz `≤ 50 Mio. EUR` und/oder Jahresbilanzsumme `≤ 43 Mio. EUR`).
    Hinweise:
    * Da Nr. 64 ausdrücklich nur „kein Kleinunternehmen“ (nicht aber „kein Kleinstunternehmen“)
      ausschließt, erfasst der bloße Wortlaut von Nr. 64 auch Kleinstunternehmen sowie Unternehmen im
      Zwischenbereich zwischen Nr. 60 und Nr. 63 und Kleinst-Marktinfrastrukturen.
    * Weil Nr. 63 und Nr. 64 im operativen Text ausschließlich in **Art. 2 Abs. 3 Buchst. e**
      (Versicherungsvermittler) eingesetzt werden, schließt Nr. 64 dort jede mögliche Regelungslücke;
      für die vier von Nr. 60 ausgeschlossenen Marktinfrastrukturen entsteht aus Nr. 64 **keine
      materielle Rechtsfolge**. -/
def istMittleresUnternehmenArt3Nr64Wortlaut (d : UnternehmensgroesseDaten) : Bool :=
  !istKleinunternehmenArt3Nr63 d &&
  d.beschaeftigte < 250 &&
  (d.jahresumsatzEuro ≤ 50000000 || d.jahresbilanzsummeEuro ≤ 43000000)

/-- Prüft, ob ein Finanzunternehmen nach Art. 3 Nr. 60, 63 oder 64 ein KMU ist
    (relevant ausschließlich für Art. 2 Abs. 3 Buchst. e bei Versicherungsvermittlern). -/
def istKmuArt3 (kat : FinanzunternehmenKategorie) (d : UnternehmensgroesseDaten) : Bool :=
  istKleinstunternehmenArt3Nr60 kat d ||
  istKleinunternehmenArt3Nr63 d ||
  istMittleresUnternehmenArt3Nr64Wortlaut d

/-! ## Gesetzliche und fakultative Ausnahmen (Art. 2 Abs. 3–4, Art. 1 Abs. 3) -/

/-- Lesarten zur echten Sprachfassungsdivergenz in **Art. 2 Abs. 3 Buchst. c** bei exakt `15`
    Versorgungsanwärtern einer EbAV:
    * Die deutsche Fassung lautet „mit insgesamt **weniger als 15** Versorgungsanwärtern“ (`< 15`).
    * Die englische („*not more than 15 members*“) und französische („*ne comptent pas plus de
      quinze*“) Fassung des Art. 2 Abs. 3 Buchst. c sowie der deutsche **ErwG 39** („insgesamt
      **nicht mehr als 15** Versorgungsanwärtern“) nehmen dagegen auch exakt `15` Versorgungsanwärter
      aus (`≤ 15`). -/
inductive LesartEbavSchwelle15 where
  /-- Deutscher Wortlaut des Art. 2 Abs. 3 Buchst. c: strikt `< 15` (exakt `15` fällt unter DORA). -/
  | wortlautDeWenigerAls15
  /-- Englische/französische Fassung des Art. 2 Abs. 3 Buchst. c sowie ErwG 39: `≤ 15`
      (exakt `15` noch von DORA ausgenommen). -/
  | enFrUndErwg39NichtMehrAls15
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des zeitlichen und persönlichen Geltungsbereichs der DORA.
    Alle sachverhaltsabhängigen Merkmale werden ausdrücklich als `Option` übergeben (keine
    versteckten Standardannahmen). -/
structure GeltungsSachverhalt where
  datum : DatumZahl
  kategorie : UnternehmensKategorie
  groesse : Option UnternehmensgroesseDaten
  /-- Art. 2 Abs. 3 Buchst. a: AIFM i. S. d. Art. 3 Abs. 2 RL 2011/61/EU. -/
  kleinerAifVerwalterArt3Abs2Aifmd : Option Bool
  /-- Art. 2 Abs. 3 Buchst. b: Versicherungs- und Rückversicherungsunternehmen i. S. d. Art. 4 RL 2009/138/EG. -/
  kleinesVersicherungsunternehmenArt4SolvII : Option Bool
  /-- Art. 2 Abs. 3 Buchst. c und Art. 3 Nr. 53: Gesamtzahl der Versorgungsanwärter einer EbAV. -/
  ebavVersorgungsanwaerter : Option Nat
  /-- Art. 2 Abs. 3 Buchst. d: Gemäß Art. 2 und 3 RL 2014/65/EU (MiFID II) ausgenommene Person
      (nur relevant im Rahmen von `.wertpapierfirma`). -/
  mifidAusnahmeArt2Oder3 : Option Bool
  /-- Art. 2 Abs. 3 Buchst. f: Postgiroamt i. S. d. Art. 2 Abs. 5 Nr. 3 RL 2013/36/EU. -/
  postgiroamtArt2Abs5Nr3Crd : Option Bool
  /-- Art. 2 Abs. 4 und Art. 3 Nr. 32: In Art. 2 Abs. 5 Nr. 4–23 RL 2013/36/EU aufgeführte Stelle. -/
  crdArt2Abs5Nr4Bis23Stelle : Option Bool
  /-- Art. 2 Abs. 4: Hat der Mitgliedstaat von der fakultativen Ausnahme Gebrauch gemacht? -/
  mitgliedstaatNutztArt2Abs4Ausnahme : Option Bool
  /-- Art. 1 Abs. 3: Berührt die Prüfung eine grundlegende Staatsfunktion (öffentliche Sicherheit,
      Landesverteidigung, nationale Sicherheit)? -/
  betrifftGrundlegendeStaatsfunktionArt1Abs3 : Option Bool
deriving DecidableEq, Repr

/-- Prüft die gesetzliche Bereichsausnahme nach Art. 2 Abs. 3 Buchst. a–f für ein Finanzunternehmen
    unter expliziter Wahl der Sprachfassungs-Lesart `lesart15` für Buchst. c.
    * Jede sektorale Bereichsausnahme greift ausschließlich für die ihr zugeordnete Kategorie.
    * Insbesondere ist **Art. 2 Abs. 3 Buchst. d** (MiFID-II-Ausnahme nach Art. 2–3 RL 2014/65/EU)
      strikt auf `.wertpapierfirma` beschränkt, damit z. B. Versicherungsunternehmen oder
      Kreditinstitute (die sektoral von MiFID II ausgenommen sind, aber eigenständig unter Art. 2
      Abs. 1 Buchst. a bzw. n DORA fallen) niemals fälschlich über Buchst. d ausgenommen oder
      `.offen` werden. -/
def ausnahmeArt2Abs3 (lesart15 : LesartEbavSchwelle15)
    (kat : FinanzunternehmenKategorie) (s : GeltungsSachverhalt) : Ergebnis :=
  match kat with
  | .aifVerwalter => vonOption s.kleinerAifVerwalterArt3Abs2Aifmd
  | .versicherungsUnternehmen => vonOption s.kleinesVersicherungsunternehmenArt4SolvII
  | .ebav =>
    match s.ebavVersorgungsanwaerter with
    | some n =>
      match lesart15 with
      | .wortlautDeWenigerAls15 => vonBool (n < 15)
      | .enFrUndErwg39NichtMehrAls15 => vonBool (n ≤ 15)
    | none => .offen
  | .wertpapierfirma => vonOption s.mifidAusnahmeArt2Oder3
  | .versicherungsvermittler =>
    match s.groesse with
    | some d => vonBool (istKmuArt3 kat d)
    | none => .offen
  | .kreditinstitut => vonOption s.postgiroamtArt2Abs5Nr3Crd
  | _ => .nein

/-- Prüft die fakultative nationale Ausnahme nach Art. 2 Abs. 4 für Stellen i. S. d. Art. 2 Abs. 5
    Nr. 4–23 RL 2013/36/EU. -/
def ausnahmeArt2Abs4 (s : GeltungsSachverhalt) : Ergebnis :=
  match s.crdArt2Abs5Nr4Bis23Stelle with
  | some false => .nein
  | some true => vonOption s.mitgliedstaatNutztArt2Abs4Ausnahme
  | none =>
    match s.mitgliedstaatNutztArt2Abs4Ausnahme with
    | some false => .nein
    | _ => .offen

/-- Gesamtprüfung, ob DORA nach Art. 1, 2 und 64 anwendbar ist (unter expliziter Lesart
    `lesart15` für Art. 2 Abs. 3 Buchst. c, ohne versteckten Standardwert).
    * Vor dem `17. 1. 2025` stets `.nein` (Art. 64).
    * Für `sonstigesUnternehmen` stets `.nein` (Art. 2 Abs. 1).
    * Berührt der Fall eine grundlegende Staatsfunktion nach Art. 1 Abs. 3, bleibt das Ergebnis
      ehrlich `.offen`. -/
def doraAnwendbar (lesart15 : LesartEbavSchwelle15) (s : GeltungsSachverhalt) : Ergebnis :=
  if !doraZeitlichAnwendbar s.datum then
    .nein
  else
    match s.kategorie with
    | .sonstigesUnternehmen => .nein
    | .iktDrittdienstleister =>
      match s.betrifftGrundlegendeStaatsfunktionArt1Abs3 with
      | some true => .offen
      | some false => .ja
      | none => .offen
    | .finanzunternehmen kat =>
      let aus3 := ausnahmeArt2Abs3 lesart15 kat s
      let aus4 := ausnahmeArt2Abs4 s
      let ausgenommen := ergebnisOder aus3 aus4
      match ausgenommen with
      | .ja => .nein
      | .nein =>
        match s.betrifftGrundlegendeStaatsfunktionArt1Abs3 with
        | some true => .offen
        | some false => .ja
        | none => .offen
      | .offen => .offen

/-! ## Verhältnis zur NIS-2-Richtlinie (EU) 2022/2555 (Art. 1 Abs. 2 DORA, Art. 2 Abs. 10 und Art. 4 NIS-2, Art. 32 Abs. 8 DORA) -/

/-- Ergebnis der Konkurrenzprüfung zwischen DORA und NIS-2-Richtlinie (EU) 2022/2555. -/
inductive Nis2VerhaeltnisErgebnis where
  /-- Art. 1 Abs. 2 DORA i. V. m. Art. 4 Abs. 1 Satz 1 NIS-2: DORA verdrängt als lex specialis
      die einschlägigen NIS-2-Pflichten (Risikomanagement, Meldung, Aufsicht Kapitel VII). -/
  | doraLexSpecialisVerdraengtNis2
  /-- Art. 4 Abs. 1 Satz 2 NIS-2: Das Unternehmen fällt nicht unter DORA (insbesondere wegen
      gesetzlicher Ausnahme nach Art. 2 Abs. 3 — ausdrücklich **nicht** bei nationalem Opt-out
      nach Art. 2 Abs. 4 DORA, für den Art. 2 Abs. 10 NIS-2 greift), sodass NIS-2 weiterhin
      anwendbar bleibt. -/
  | nis2GiltWeiterWegenDoraAusnahme
  /-- Art. 2 Abs. 10 NIS-2 i. V. m. Art. 2 Abs. 4 DORA: Durch nationales Opt-out nach Art. 2
      Abs. 4 DORA ausgenommene Stellen i. S. d. Art. 2 Abs. 5 Nr. 4–23 RL 2013/36/EU sind
      ausdrücklich auch vom Anwendungsbereich der NIS-2-RL ausgeschlossen — weder DORA noch NIS-2
      gelten! -/
  | doppelbefreiungDoraArt2Abs4UndNis2Art2Abs10
  /-- Art. 32 Abs. 8 DORA i. V. m. ErwG 20: Für als **kritisch eingestufte** IKT-Drittdienstleister
      (**CTPP**) gilt der DORA-Überwachungsrahmen (Kapitel V Abschnitt II) unbeschadet der NIS-2-RL
      (kumulative Parallelaufsicht). -/
  | kumulativDoraCtppUndNis2
  /-- Nicht als CTPP eingestufter IKT-Drittdienstleister unterliegt keiner direkten DORA-Überwachung
      nach Kapitel V Abschnitt II (sondern ggf. allein der NIS-2-Aufsicht; mittelbare vertragliche
      Pflichten über die Finanzunternehmen nach Art. 28–30 bleiben unberührt). -/
  | nurNis2KeineDirekteDoraCtppAufsicht
  /-- DORA gilt (als Finanzunternehmen oder eingestufter CTPP), aber das Unternehmen fällt nicht
      als wesentliche/wichtige Einrichtung unter NIS-2. -/
  | nurDoraKeinNis2
  /-- Weder DORA (Finanzunternehmen bzw. direkte CTPP-Aufsicht) noch NIS-2 sind anwendbar. -/
  | keinesVonBeiden
  /-- Sachverhalt oder Vorfrage offen. -/
  | offen
deriving DecidableEq, Repr

/-- Bestimmt das Verhältnis zwischen DORA und NIS-2-RL (EU) 2022/2555.
    * Finanzunternehmen unter DORA + NIS-2 → *lex specialis* (Art. 1 Abs. 2 DORA / Art. 4 Abs. 1 NIS-2).
    * National nach **Art. 2 Abs. 4 DORA** ausgenommene CRD-Art.-2-Abs.-5-Nr.-4–23-Stellen →
      **Doppelbefreiung** nach **Art. 2 Abs. 10 NIS-2** (weder DORA noch NIS-2 gelten!).
    * Gesetzlich nach **Art. 2 Abs. 3 DORA** ausgenommene Stellen (z. B. Postgiroamt) + NIS-2 →
      NIS-2 gilt weiter (Art. 4 Abs. 1 Satz 2 NIS-2).
    * Als **kritisch eingestufte** IKT-Drittdienstleister (**CTPP**) + NIS-2 → kumulative
      Parallelaufsicht beider Rechtsakte (Art. 32 Abs. 8 DORA, ErwG 20).
    * **Nicht** als CTPP eingestufte IKT-Drittdienstleister + NIS-2 → keine direkte DORA-CTPP-Aufsicht,
      sondern allein NIS-2-Aufsicht (vertragliche Anforderungen der Finanzunternehmen nach Art. 28–30
      bleiben unberührt). -/
def verhaeltnisZuNis2 (lesart15 : LesartEbavSchwelle15) (s : GeltungsSachverhalt)
    (istEingestufterCtpp : Option Bool)
    (wesentlichOderWichtigNis2 : Option Bool) : Nis2VerhaeltnisErgebnis :=
  match doraAnwendbar lesart15 s with
  | .ja =>
    match s.kategorie with
    | .finanzunternehmen _ =>
      match wesentlichOderWichtigNis2 with
      | some true => .doraLexSpecialisVerdraengtNis2
      | some false => .nurDoraKeinNis2
      | none => .offen
    | .iktDrittdienstleister =>
      match istEingestufterCtpp, wesentlichOderWichtigNis2 with
      | some true, some true => .kumulativDoraCtppUndNis2
      | some true, some false => .nurDoraKeinNis2
      | some false, some true => .nurNis2KeineDirekteDoraCtppAufsicht
      | some false, some false => .keinesVonBeiden
      | _, _ => .offen
    | .sonstigesUnternehmen => .offen
  | .nein =>
    match ausnahmeArt2Abs4 s with
    | .ja =>
      -- Art. 2 Abs. 10 NIS-2: National nach Art. 2 Abs. 4 DORA ausgenommene Stellen sind
      -- ausdrücklich auch vom Anwendungsbereich der NIS-2-RL ausgeschlossen.
      .doppelbefreiungDoraArt2Abs4UndNis2Art2Abs10
    | .offen =>
      match wesentlichOderWichtigNis2 with
      | some false => .keinesVonBeiden
      | some true | none => .offen
    | .nein =>
      match wesentlichOderWichtigNis2 with
      | some true => .nis2GiltWeiterWegenDoraAusnahme
      | some false => .keinesVonBeiden
      | none => .offen
  | .offen => .offen

/-! ## Verhältnismäßigkeit, Art. 16 und Kleinstunternehmen (entkoppelt: Art. 3 Nr. 53, 60; Art. 4, 16) -/

/-- Lesarten zum Grenzwert von exakt `100` Versorgungsanwärtern bei kleinen EbAV:
    * Im verbindlichen **Art. 3 Nr. 53** stimmen **DE** („weniger als 100“), **EN** („*fewer than
      100*“) und **FR** („*moins de 100*“) sämtlich auf strikt `< 100` überein (in Einklang mit
      Art. 5 RL (EU) 2016/2341 / EbAV-II).
    * **ErwG 42** spricht demgegenüber von „nicht mehr als 100“ (`≤ 100`). Es handelt sich hierbei
      um eine bloße, dem verbindlichen Artikeltext **strikt nachrangige** Erwägungsgrund-Ungenauigkeit
      (keine gleichrangige Sprachfassungsdivergenz im Artikeltext wie bei Art. 2 Abs. 3 Buchst. c!). -/
inductive LesartEbavSchwelle100 where
  /-- Verbindlicher, in DE/EN/FR übereinstimmender Wortlaut Art. 3 Nr. 53: strikt `< 100`. -/
  | wortlautArt3Nr53Streng
  /-- Strikter nachrangiger Erwägungsgrund-Wortlaut ErwG 42 (`≤ 100`; keine gleichrangige Lesart
      neben dem verbindlichen Artikeltext). -/
  | erwg42NichtMehrAls100
deriving DecidableEq, Repr

/-- Prüft die Eigenschaft „kleine Einrichtung der betrieblichen Altersversorgung“ nach Art. 3 Nr. 53
    unter expliziter Wahl der Lesart zum Grenzwert 100. -/
def istKleineEbav (lesart : LesartEbavSchwelle100) (versorgungsanwaerter : Nat) : Bool :=
  match lesart with
  | .wortlautArt3Nr53Streng => versorgungsanwaerter < 100
  | .erwg42NichtMehrAls100 => versorgungsanwaerter ≤ 100

/-- Sektorale Voraussetzungen für den vereinfachten IKT-Risikomanagementrahmen nach Art. 16 Abs. 1 UAbs. 1. -/
structure Art16Voraussetzungen where
  /-- Art. 3 Nr. 34: Kleine und nicht verflochtene Wertpapierfirma (Art. 12 Abs. 1 VO (EU) 2019/2033). -/
  kleineNichtVerflochteneWertpapierfirma : Option Bool
  /-- Art. 3 Nr. 36: Nach Art. 32 Abs. 1 RL (EU) 2015/2366 (PSD2) ausgenommenes Zahlungsinstitut. -/
  psd2AusgenommenesZahlungsinstitut : Option Bool
  /-- Art. 3 Nr. 39: Nach Art. 9 Abs. 1 RL 2009/110/EG (EMD2) ausgenommenes E-Geld-Institut. -/
  emd2AusgenommenesEGeldInstitut : Option Bool
deriving DecidableEq, Repr

/-- Prüft unabhängig von Art. 16, ob ein Finanzunternehmen ein Kleinstunternehmen nach Art. 3 Nr. 60
    ist. Für die vier ausgeschlossenen Marktinfrastrukturen (Handelsplatz, CCP, Transaktionsregister,
    Zentralverwahrer) steht `.nein` bereits unabhängig von den Größenangaben fest. -/
def istKleinstunternehmenStatus (kat : FinanzunternehmenKategorie)
    (groesse : Option UnternehmensgroesseDaten) : Ergebnis :=
  if istMarktinfrastrukturAusschlussKleinst kat then
    .nein
  else
    match groesse with
    | some d => vonBool (istKleinstunternehmenArt3Nr60 kat d)
    | none => .offen

/-- Entkoppelte Einordnung eines Unternehmens nach Kapitel II, Art. 16 Abs. 1 UAbs. 1 und
    Art. 3 Nr. 60.
    Beide Privilegierungsmerkmale (`vereinfachterRahmenArt16` und `istKleinstunternehmen`) sind
    rechtlich unabhängig voneinander und können **kumulativ** vorliegen (z. B. eine kleine EbAV mit
    50 Versorgungsanwärtern, `< 10` Beschäftigten und `≤ 2 Mio. EUR` Umsatz/Bilanzsumme): Ein solches
    Institut genießt den vereinfachten Rahmen nach Art. 16 **und** behält sämtliche
    Kleinstunternehmens-Privilegien (Art. 24 Abs. 1, 3–6, Art. 25 Abs. 3, Art. 26 Abs. 1, Art. 28
    Abs. 2, Art. 30 Abs. 3 UAbs. 2). -/
structure RisikomanagementEinordnung where
  /-- Gilt Kapitel II (DORA anwendbar und Finanzunternehmen i. S. d. Art. 2 Abs. 2)? -/
  kapitelIIAnwendbar : Ergebnis
  /-- Art. 16 Abs. 1 UAbs. 1: Gilt der vereinfachte Rahmen (Befreiung von Art. 5–15)? -/
  vereinfachterRahmenArt16 : Ergebnis
  /-- Art. 3 Nr. 60: Liegt ein Kleinstunternehmen vor (unter Ausschluss der vier Marktinfrastrukturen)? -/
  istKleinstunternehmen : Ergebnis
deriving DecidableEq, Repr

/-- Prüft, ob eine der fünf abschließenden Fallgruppen des Art. 16 Abs. 1 UAbs. 1 vorliegt. -/
def unterfaelltArt16Abs1Uabs1 (lesart100 : LesartEbavSchwelle100)
    (kat : FinanzunternehmenKategorie) (s : GeltungsSachverhalt)
    (v : Art16Voraussetzungen) : Ergebnis :=
  let crdOhneOptOut : Ergebnis :=
    match s.crdArt2Abs5Nr4Bis23Stelle, s.mitgliedstaatNutztArt2Abs4Ausnahme with
    | some true, some false => .ja
    | some false, _ => .nein
    | _, some true => .nein
    | _, _ => .offen
  match kat with
  | .wertpapierfirma => ergebnisOder (vonOption v.kleineNichtVerflochteneWertpapierfirma) crdOhneOptOut
  | .zahlungsinstitut => ergebnisOder (vonOption v.psd2AusgenommenesZahlungsinstitut) crdOhneOptOut
  | .eGeldInstitut => ergebnisOder (vonOption v.emd2AusgenommenesEGeldInstitut) crdOhneOptOut
  | .ebav =>
    let ebavKlein : Ergebnis :=
      match s.ebavVersorgungsanwaerter with
      | some n => vonBool (istKleineEbav lesart100 n)
      | none => .offen
    ergebnisOder ebavKlein crdOhneOptOut
  | _ => crdOhneOptOut

/-- Bestimmt die entkoppelte Einordnung nach Kapitel II, Art. 16 Abs. 1 UAbs. 1 und Art. 3 Nr. 60
    unter expliziter Angabe beider EbAV-Schwellen-Lesarten (`lesart15` und `lesart100`).
    Kleinstunternehmen sind NICHT automatisch in Art. 16 Abs. 1 UAbs. 1 enthalten, und umgekehrt
    verliert ein Art.-16-Institut durch Art. 16 niemals seinen Kleinstunternehmensstatus. -/
def bestimmeRisikomanagementEinordnung
    (lesart15 : LesartEbavSchwelle15) (lesart100 : LesartEbavSchwelle100)
    (s : GeltungsSachverhalt) (v : Art16Voraussetzungen) : RisikomanagementEinordnung :=
  match doraAnwendbar lesart15 s with
  | .nein =>
    { kapitelIIAnwendbar := .nein
      vereinfachterRahmenArt16 := .nein
      istKleinstunternehmen := .nein }
  | .offen =>
    { kapitelIIAnwendbar := .offen
      vereinfachterRahmenArt16 := .offen
      istKleinstunternehmen :=
        match s.kategorie with
        | .finanzunternehmen kat => istKleinstunternehmenStatus kat s.groesse
        | _ => .nein }
  | .ja =>
    match s.kategorie with
    | .iktDrittdienstleister | .sonstigesUnternehmen =>
      { kapitelIIAnwendbar := .nein
        vereinfachterRahmenArt16 := .nein
        istKleinstunternehmen := .nein }
    | .finanzunternehmen kat =>
      { kapitelIIAnwendbar := .ja
        vereinfachterRahmenArt16 := unterfaelltArt16Abs1Uabs1 lesart100 kat s v
        istKleinstunternehmen := istKleinstunternehmenStatus kat s.groesse }

/-! ## Grenzfälle, Beispiele und strukturelle Sätze -/

/-- Hilfs-Sachverhalt für ein reguläres Kreditinstitut ab Geltungsbeginn ohne Ausnahmen. -/
def beispielKreditinstitut (datum : DatumZahl) (groesse : Option UnternehmensgroesseDaten) :
    GeltungsSachverhalt where
  datum := datum
  kategorie := .finanzunternehmen .kreditinstitut
  groesse := groesse
  kleinerAifVerwalterArt3Abs2Aifmd := some false
  kleinesVersicherungsunternehmenArt4SolvII := some false
  ebavVersorgungsanwaerter := none
  mifidAusnahmeArt2Oder3 := some false
  postgiroamtArt2Abs5Nr3Crd := some false
  crdArt2Abs5Nr4Bis23Stelle := some false
  mitgliedstaatNutztArt2Abs4Ausnahme := some false
  betrifftGrundlegendeStaatsfunktionArt1Abs3 := some false

/-- Hilfs-Voraussetzungen ohne Art.-16-Sonderstatus. -/
def keineArt16Voraussetzungen : Art16Voraussetzungen where
  kleineNichtVerflochteneWertpapierfirma := some false
  psd2AusgenommenesZahlungsinstitut := some false
  emd2AusgenommenesEGeldInstitut := some false

/-- Hilfs-Sachverhalt für eine EbAV mit gegebener Zahl an Versorgungsanwärtern. -/
def beispielEbav (versorgungsanwaerter : Nat) (groesse : UnternehmensgroesseDaten) :
    GeltungsSachverhalt where
  datum := geltungsbeginnDatum
  kategorie := .finanzunternehmen .ebav
  groesse := some groesse
  kleinerAifVerwalterArt3Abs2Aifmd := some false
  kleinesVersicherungsunternehmenArt4SolvII := some false
  ebavVersorgungsanwaerter := some versorgungsanwaerter
  mifidAusnahmeArt2Oder3 := some false
  postgiroamtArt2Abs5Nr3Crd := some false
  crdArt2Abs5Nr4Bis23Stelle := some false
  mitgliedstaatNutztArt2Abs4Ausnahme := some false
  betrifftGrundlegendeStaatsfunktionArt1Abs3 := some false

theorem art64_vor_geltungsbeginn_nicht_anwendbar :
    doraZeitlichAnwendbar 20250116 = false := rfl

theorem art64_ab_geltungsbeginn_anwendbar :
    doraZeitlichAnwendbar 20250117 = true := rfl

theorem art64_monoton (d1 d2 : DatumZahl) (h : d1 ≤ d2)
    (h1 : doraZeitlichAnwendbar d1 = true) : doraZeitlichAnwendbar d2 = true := by
  simp [doraZeitlichAnwendbar, geltungsbeginnDatum] at h1 ⊢
  exact Nat.le_trans h1 h

theorem kreditinstitut_ab_stichtag_erfasst (l : LesartEbavSchwelle15) :
    doraAnwendbar l (beispielKreditinstitut 20250117 none) = .ja := by
  cases l <;> rfl

theorem kreditinstitut_einen_tag_vorher_nicht_erfasst (l : LesartEbavSchwelle15) :
    doraAnwendbar l (beispielKreditinstitut 20250116 none) = .nein := by
  cases l <;> rfl

theorem ikt_drittdienstleister_kein_finanzunternehmen :
    istFinanzunternehmen .iktDrittdienstleister = false := rfl

/-- Sprachfassungsdivergenz bei Art. 2 Abs. 3 Buchst. c (EbAV-Schwelle 15):
    * `14` Versorgungsanwärter sind unter BEIDEN Lesarten ausgenommen (`.nein`).
    * `16` Versorgungsanwärter sind unter BEIDEN Lesarten erfasst (`.ja`).
    * Bei exakt `15` Versorgungsanwärtern führt der deutsche Wortlaut („weniger als 15“, `< 15`)
      zur DORA-Anwendung (`.ja`), während EN („not more than 15 members“), FR („ne comptent pas
      plus de quinze“) und ErwG 39 („nicht mehr als 15“, `≤ 15`) die EbAV noch ausnehmen (`.nein`). -/
theorem ebav_15_sprachfassungsdivergenz_art2_3_c :
    (∀ l : LesartEbavSchwelle15,
      doraAnwendbar l (beispielEbav 14 ⟨20, 5000000, 5000000⟩) = .nein) ∧
    (∀ l : LesartEbavSchwelle15,
      doraAnwendbar l (beispielEbav 16 ⟨20, 5000000, 5000000⟩) = .ja) ∧
    doraAnwendbar .wortlautDeWenigerAls15 (beispielEbav 15 ⟨20, 5000000, 5000000⟩) = .ja ∧
    doraAnwendbar .enFrUndErwg39NichtMehrAls15 (beispielEbav 15 ⟨20, 5000000, 5000000⟩) = .nein := by
  refine ⟨?_, ?_, rfl, rfl⟩
  · intro l; cases l <;> rfl
  · intro l; cases l <;> rfl

/-- Dreifach-Stufung bei EbAV: `< 15` ausgenommen (Art. 2 Abs. 3 Buchst. c), `15/16..99` vereinfachter
    Rahmen (Art. 16 i. V. m. Art. 3 Nr. 53), `≥ 100` Vollrahmen (Art. 5–15). -/
theorem ebav_99_vereinfachter_rahmen_art16 :
    bestimmeRisikomanagementEinordnung .wortlautDeWenigerAls15 .wortlautArt3Nr53Streng
      (beispielEbav 99 ⟨20, 5000000, 5000000⟩) keineArt16Voraussetzungen =
      { kapitelIIAnwendbar := .ja
        vereinfachterRahmenArt16 := .ja
        istKleinstunternehmen := .nein } := rfl

theorem ebav_100_vollrahmen_nach_art3_nr53 :
    bestimmeRisikomanagementEinordnung .wortlautDeWenigerAls15 .wortlautArt3Nr53Streng
      (beispielEbav 100 ⟨20, 5000000, 5000000⟩) keineArt16Voraussetzungen =
      { kapitelIIAnwendbar := .ja
        vereinfachterRahmenArt16 := .nein
        istKleinstunternehmen := .nein } := rfl

/-- Gegenüberstellung von verbindlichem Art. 3 Nr. 53 (DE, EN und FR stimmen überein auf `< 100`,
    entsprechend Art. 5 RL (EU) 2016/2341) und nachrangiger ErwG-42-Ungenauigkeit („nicht mehr als
    100“) bei exakt `100` Versorgungsanwärtern: `erwg42NichtMehrAls100` ist dem verbindlichen
    Artikeltext strikt nachrangig (keine gleichrangige Sprachfassungsdivergenz). -/
theorem ebav_100_divergenz_art3_nr53_vs_erwg42 :
    (bestimmeRisikomanagementEinordnung .wortlautDeWenigerAls15 .wortlautArt3Nr53Streng
      (beispielEbav 100 ⟨20, 5000000, 5000000⟩) keineArt16Voraussetzungen).vereinfachterRahmenArt16 = .nein ∧
    (bestimmeRisikomanagementEinordnung .wortlautDeWenigerAls15 .erwg42NichtMehrAls100
      (beispielEbav 100 ⟨20, 5000000, 5000000⟩) keineArt16Voraussetzungen).vereinfachterRahmenArt16 = .ja :=
  ⟨rfl, rfl⟩

/-- Kleinstunternehmen (Art. 3 Nr. 60) unterliegen NICHT dem vereinfachten Rahmen des Art. 16 Abs. 1
    UAbs. 1, sondern dem Vollrahmen Art. 5–15 mit punktuellen gesetzlichen Erleichterungen. -/
theorem kleinst_kreditinstitut_nicht_in_art16_sondern_vollrahmen_mit_privilegien :
    bestimmeRisikomanagementEinordnung .wortlautDeWenigerAls15 .wortlautArt3Nr53Streng
      (beispielKreditinstitut 20250117 (some ⟨9, 2000000, 2000000⟩))
      keineArt16Voraussetzungen =
      { kapitelIIAnwendbar := .ja
        vereinfachterRahmenArt16 := .nein
        istKleinstunternehmen := .ja } := rfl

/-- Entkopplung Art. 16 & Kleinstunternehmen: Eine kleine EbAV (50 Versorgungsanwärter), die
    zugleich Kleinstunternehmen nach Art. 3 Nr. 60 ist (`< 10` Beschäftigte und `≤ 2 Mio. EUR`),
    erfüllt BEIDE Privilegierungsmerkmale kumulativ (`vereinfachterRahmenArt16 = .ja` UND
    `istKleinstunternehmen = .ja`). -/
theorem ebav_50_als_kleinstunternehmen_kumulative_einordnung :
    bestimmeRisikomanagementEinordnung .wortlautDeWenigerAls15 .wortlautArt3Nr53Streng
      (beispielEbav 50 ⟨5, 1000000, 1000000⟩) keineArt16Voraussetzungen =
      { kapitelIIAnwendbar := .ja
        vereinfachterRahmenArt16 := .ja
        istKleinstunternehmen := .ja } := rfl

/-- Art. 2 Abs. 3 Buchst. d (MiFID-II-Ausnahme) ist strikt auf Wertpapierfirmen beschränkt:
    Versicherungsunternehmen und Kreditinstitute bleiben auch dann unter DORA (`.ja`), wenn
    `mifidAusnahmeArt2Oder3` `some true` oder `none` ist, während eine nach Art. 2–3 MiFID II
    ausgenommene Wertpapierfirma ausgenommen ist (`.nein`). -/
theorem mifid_ausnahme_art2_3_d_nur_fuer_wertpapierfirmen :
    let basis := beispielKreditinstitut geltungsbeginnDatum none
    let versicherung : GeltungsSachverhalt := {
      basis with kategorie := .finanzunternehmen .versicherungsUnternehmen
    }
    let wertpapier : GeltungsSachverhalt := {
      basis with kategorie := .finanzunternehmen .wertpapierfirma
    }
    doraAnwendbar .wortlautDeWenigerAls15 { versicherung with mifidAusnahmeArt2Oder3 := some true } = .ja ∧
    doraAnwendbar .wortlautDeWenigerAls15 { versicherung with mifidAusnahmeArt2Oder3 := none } = .ja ∧
    doraAnwendbar .wortlautDeWenigerAls15 { basis with mifidAusnahmeArt2Oder3 := some true } = .ja ∧
    doraAnwendbar .wortlautDeWenigerAls15 { basis with mifidAusnahmeArt2Oder3 := none } = .ja ∧
    doraAnwendbar .wortlautDeWenigerAls15 { wertpapier with mifidAusnahmeArt2Oder3 := some true } = .nein :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- Grenze Kleinstunternehmen: 9 Beschäftigte und 2 Mio. EUR = Kleinstunternehmen;
    10 Beschäftigte oder 2 000 001 EUR (bei beiden Finanzgrößen) = kein Kleinstunternehmen. -/
theorem kleinstunternehmen_grenze_beschaeftigte_9_vs_10 :
    istKleinstunternehmenArt3Nr60 .kreditinstitut ⟨9, 2000000, 2000000⟩ = true ∧
    istKleinstunternehmenArt3Nr60 .kreditinstitut ⟨10, 2000000, 2000000⟩ = false := ⟨rfl, rfl⟩

theorem kleinstunternehmen_grenze_umsatz_bilanz_2mio :
    istKleinstunternehmenArt3Nr60 .kreditinstitut ⟨9, 2000000, 3000000⟩ = true ∧
    istKleinstunternehmenArt3Nr60 .kreditinstitut ⟨9, 2000001, 2000001⟩ = false := ⟨rfl, rfl⟩

/-- Wortlaut-Auffälligkeit bei Art. 3 Nr. 60, 63 und 64: Ein Handelsplatz (oder CCP,
    Transaktionsregister, Zentralverwahrer) mit 5 Beschäftigten und 1 Mio. EUR Umsatz/Bilanzsumme
    ist nach Nr. 60 KEIN Kleinstunternehmen, verfehlt wegen `< 10` und `≤ 2 Mio. EUR` die
    Untergrenzen des Kleinunternehmens (Nr. 63) und fällt nach dem Wortlaut der Nr. 64
    („kein Kleinunternehmen“, `< 250`, `≤ 50/43 Mio. EUR`) unter „mittleres Unternehmen“.
    Operative Folge: Da Nr. 63 und Nr. 64 im operativen Text ausschließlich in Art. 2 Abs. 3
    Buchst. e (Versicherungsvermittler) wirken, hat dies für Marktinfrastrukturen **keine
    materielle Rechtsfolge**. -/
theorem marktinfrastruktur_kleinst_paradoxon_art3_nr60_63_64 :
    let d : UnternehmensgroesseDaten := ⟨5, 1000000, 1000000⟩
    istKleinstunternehmenArt3Nr60 .handelsplatz d = false ∧
    istKleinunternehmenArt3Nr63 d = false ∧
    istMittleresUnternehmenArt3Nr64Wortlaut d = true := ⟨rfl, rfl, rfl⟩

/-- Schwellenlücke zwischen Art. 3 Nr. 60 und Nr. 63: Ein Unternehmen mit 15 Beschäftigten und
    1,5 Mio. EUR Umsatz/Bilanzsumme überspringt wegen der Untergrenze „2 Mio. EUR überschreitet“ in
    Nr. 63 die Stufe Kleinunternehmen und wird unmittelbar von Nr. 64 aufgefangen (relevant
    ausschließlich für die KMU-Ausnahme des Art. 2 Abs. 3 Buchst. e bei Versicherungsvermittlern,
    wo Nr. 64 jede Regelungslücke schließt). -/
theorem kmu_zwischenbereich_ueberspringt_kleinunternehmen_art3_nr63_64 :
    let d : UnternehmensgroesseDaten := ⟨15, 1500000, 1500000⟩
    istKleinstunternehmenArt3Nr60 .kreditinstitut d = false ∧
    istKleinunternehmenArt3Nr63 d = false ∧
    istMittleresUnternehmenArt3Nr64Wortlaut d = true := ⟨rfl, rfl, rfl⟩

/-- Versicherungsvermittler als KMU sind nach Art. 2 Abs. 3 Buchst. e von DORA ausgenommen;
    Großvermittler (`≥ 250` Beschäftigte) sind erfasst. -/
theorem versicherungsvermittler_kmu_ausgenommen_gross_erfasst :
    let basis : GeltungsSachverhalt := {
      datum := geltungsbeginnDatum
      kategorie := .finanzunternehmen .versicherungsvermittler
      groesse := some ⟨249, 50000000, 43000000⟩
      kleinerAifVerwalterArt3Abs2Aifmd := some false
      kleinesVersicherungsunternehmenArt4SolvII := some false
      ebavVersorgungsanwaerter := none
      mifidAusnahmeArt2Oder3 := some false
      postgiroamtArt2Abs5Nr3Crd := some false
      crdArt2Abs5Nr4Bis23Stelle := some false
      mitgliedstaatNutztArt2Abs4Ausnahme := some false
      betrifftGrundlegendeStaatsfunktionArt1Abs3 := some false
    }
    doraAnwendbar .wortlautDeWenigerAls15 basis = .nein ∧
    doraAnwendbar .wortlautDeWenigerAls15 { basis with groesse := some ⟨250, 50000000, 43000000⟩ } = .ja :=
  ⟨rfl, rfl⟩

/-- Fakultative nationale Ausnahme Art. 2 Abs. 4 vs. Art. 16 Abs. 1 UAbs. 1:
    Nutzt der Mitgliedstaat das Opt-out für ein CRD-Art.-2-Abs.-5-Nr.-4–23-Institut, gilt DORA nicht;
    verzichtet der Mitgliedstaat auf das Opt-out, greift automatisch der vereinfachte Rahmen Art. 16;
    ist die nationale Entscheidung unbekannt, bleibt die Anwendung ehrlich `.offen`. -/
theorem art2_abs4_opt_out_dreiteilung :
    let crdInstitut (optOut : Option Bool) : GeltungsSachverhalt := {
      datum := geltungsbeginnDatum
      kategorie := .finanzunternehmen .kreditinstitut
      groesse := some ⟨100, 20000000, 20000000⟩
      kleinerAifVerwalterArt3Abs2Aifmd := some false
      kleinesVersicherungsunternehmenArt4SolvII := some false
      ebavVersorgungsanwaerter := none
      mifidAusnahmeArt2Oder3 := some false
      postgiroamtArt2Abs5Nr3Crd := some false
      crdArt2Abs5Nr4Bis23Stelle := some true
      mitgliedstaatNutztArt2Abs4Ausnahme := optOut
      betrifftGrundlegendeStaatsfunktionArt1Abs3 := some false
    }
    doraAnwendbar .wortlautDeWenigerAls15 (crdInstitut (some true)) = .nein ∧
    (bestimmeRisikomanagementEinordnung .wortlautDeWenigerAls15 .wortlautArt3Nr53Streng
      (crdInstitut (some false)) keineArt16Voraussetzungen).vereinfachterRahmenArt16 = .ja ∧
    doraAnwendbar .wortlautDeWenigerAls15 (crdInstitut none) = .offen := ⟨rfl, rfl, rfl⟩

/-- Lex-specialis-Spaltung zu NIS-2 (Art. 1 Abs. 2 DORA i. V. m. Art. 4 Abs. 1 NIS-2 und Art. 32 Abs. 8 DORA):
    1. Erfasstes Finanzunternehmen (Kreditinstitut) → DORA verdrängt NIS-2 als lex specialis.
    2. Nach Art. 2 Abs. 3 Buchst. f ausgenommenes Postgiroamt, das unter NIS-2 fällt → NIS-2 gilt weiter!
    3. Als kritisch eingestufter IKT-Drittdienstleister (**CTPP**) unter NIS-2 → kumulative
       Parallelaufsicht unter DORA (Kapitel V Abschnitt II) und NIS-2 nach Art. 32 Abs. 8!
    4. **Nicht** als CTPP eingestufter IKT-Drittdienstleister unter NIS-2 → keine direkte
       DORA-CTPP-Aufsicht, sondern allein NIS-2-Aufsicht! -/
theorem nis2_lex_specialis_spaltung_und_ctpp_kumulation :
    let bank := beispielKreditinstitut geltungsbeginnDatum (some ⟨500, 100000000, 500000000⟩)
    let postgiroamt : GeltungsSachverhalt := {
      bank with postgiroamtArt2Abs5Nr3Crd := some true
    }
    let iktAnbieter : GeltungsSachverhalt := {
      bank with kategorie := .iktDrittdienstleister
    }
    verhaeltnisZuNis2 .wortlautDeWenigerAls15 bank none (some true) = .doraLexSpecialisVerdraengtNis2 ∧
    verhaeltnisZuNis2 .wortlautDeWenigerAls15 postgiroamt none (some true) = .nis2GiltWeiterWegenDoraAusnahme ∧
    verhaeltnisZuNis2 .wortlautDeWenigerAls15 iktAnbieter (some true) (some true) = .kumulativDoraCtppUndNis2 ∧
    verhaeltnisZuNis2 .wortlautDeWenigerAls15 iktAnbieter (some false) (some true) =
      .nurNis2KeineDirekteDoraCtppAufsicht := ⟨rfl, rfl, rfl, rfl⟩

/-- **Art. 2 Abs. 10 NIS-2 i. V. m. Art. 2 Abs. 4 DORA (Doppelbefreiung)**:
    Nimmt ein Mitgliedstaat eine Stelle i. S. d. Art. 2 Abs. 5 Nr. 4–23 RL 2013/36/EU gemäß
    Art. 2 Abs. 4 DORA national von DORA aus, ist diese Stelle kraft **Art. 2 Abs. 10 NIS-2**
    ausdrücklich auch vom Anwendungsbereich der NIS-2-RL ausgeschlossen — es gelten weder DORA
    noch NIS-2 (anders als beim Postgiroamt nach Art. 2 Abs. 3 Buchst. f oben, wo NIS-2 nach
    Art. 4 Abs. 1 Satz 2 weitergilt). Bleibt die nationale Art.-2-Abs.-4-Entscheidung offen
    (`none`), liefert `verhaeltnisZuNis2` ehrlich `.offen` statt stillschweigend `false`
    anzunehmen. -/
theorem art2_abs4_opt_out_doppelbefreiung_nach_nis2_art2_abs10 :
    let crdOptOut : GeltungsSachverhalt := {
      beispielKreditinstitut geltungsbeginnDatum (some ⟨100, 20000000, 20000000⟩) with
      crdArt2Abs5Nr4Bis23Stelle := some true
      mitgliedstaatNutztArt2Abs4Ausnahme := some true
    }
    let crdOptOutOffen : GeltungsSachverhalt := {
      crdOptOut with
      postgiroamtArt2Abs5Nr3Crd := some true
      mitgliedstaatNutztArt2Abs4Ausnahme := none
    }
    verhaeltnisZuNis2 .wortlautDeWenigerAls15 crdOptOut none (some true) =
      .doppelbefreiungDoraArt2Abs4UndNis2Art2Abs10 ∧
    verhaeltnisZuNis2 .wortlautDeWenigerAls15 crdOptOutOffen none (some true) =
      .offen := ⟨rfl, rfl⟩

/-- Grundlegende Staatsfunktionen nach Art. 1 Abs. 3 halten die DORA-Anwendung stets ehrlich `.offen`. -/
theorem art1_abs3_staatsfunktion_offen :
    let bank := beispielKreditinstitut geltungsbeginnDatum none
    doraAnwendbar .wortlautDeWenigerAls15
      { bank with betrifftGrundlegendeStaatsfunktionArt1Abs3 := some true } = .offen := rfl

/-- Sämtliche gesetzlichen Bereichsausnahmen des Art. 2 Abs. 3 Buchst. a, b, d und f führen zu `.nein`
    (Buchst. c EbAV und Buchst. e Versicherungsvermittler KMU sind bereits oben bewiesen). -/
theorem art2_abs3_weitere_ausnahmen_a_b_d_f :
    let basis := beispielKreditinstitut geltungsbeginnDatum none
    doraAnwendbar .wortlautDeWenigerAls15 { basis with
      kategorie := .finanzunternehmen .aifVerwalter
      kleinerAifVerwalterArt3Abs2Aifmd := some true } = .nein ∧
    doraAnwendbar .wortlautDeWenigerAls15 { basis with
      kategorie := .finanzunternehmen .versicherungsUnternehmen
      kleinesVersicherungsunternehmenArt4SolvII := some true } = .nein ∧
    doraAnwendbar .wortlautDeWenigerAls15 { basis with
      kategorie := .finanzunternehmen .wertpapierfirma
      mifidAusnahmeArt2Oder3 := some true } = .nein ∧
    doraAnwendbar .wortlautDeWenigerAls15 { basis with postgiroamtArt2Abs5Nr3Crd := some true } = .nein :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Alle übrigen Fallgruppen des vereinfachten Rahmens nach Art. 16 Abs. 1 UAbs. 1
    (kleine/nicht verflochtene Wertpapierfirma, PSD2-ausgenommenes Zahlungsinstitut,
    EMD2-ausgenommenes E-Geld-Institut). -/
theorem art16_abs1_uabs1_sektorale_fallgruppen :
    let basis := beispielKreditinstitut geltungsbeginnDatum (some ⟨30, 5000000, 5000000⟩)
    (bestimmeRisikomanagementEinordnung .wortlautDeWenigerAls15 .wortlautArt3Nr53Streng
      { basis with kategorie := .finanzunternehmen .wertpapierfirma }
      { keineArt16Voraussetzungen with kleineNichtVerflochteneWertpapierfirma := some true }).vereinfachterRahmenArt16 =
      .ja ∧
    (bestimmeRisikomanagementEinordnung .wortlautDeWenigerAls15 .wortlautArt3Nr53Streng
      { basis with kategorie := .finanzunternehmen .zahlungsinstitut }
      { keineArt16Voraussetzungen with psd2AusgenommenesZahlungsinstitut := some true }).vereinfachterRahmenArt16 =
      .ja ∧
    (bestimmeRisikomanagementEinordnung .wortlautDeWenigerAls15 .wortlautArt3Nr53Streng
      { basis with kategorie := .finanzunternehmen .eGeldInstitut }
      { keineArt16Voraussetzungen with emd2AusgenommenesEGeldInstitut := some true }).vereinfachterRahmenArt16 =
      .ja := ⟨rfl, rfl, rfl⟩

end EuLawLean.DORA
