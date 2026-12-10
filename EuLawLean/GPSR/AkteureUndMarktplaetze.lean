import EuLawLean.GPSR.GeltungUndSicherheit
import EuLawLean.CRA.HerstellerUndMeldepflichten
import EuLawLean.DSA.Pflichten
import EuLawLean.DSA.Haftung
import EuLawLean.DSA.Kleinunternehmen

/-!
# Produktsicherheitsverordnung (GPSR): Wirtschaftsakteure, wesentliche Änderung, Fernabsatz, Unfallmeldung und Online-Marktplätze (Art. 9–15, 19–22 VO (EU) 2023/988)

Rechtsakt: Verordnung (EU) 2023/988 über die allgemeine Produktsicherheit (GPSR), konsolidierte
(nicht amtliche EUR-Lex-)Fassung vom 29. 5. 2026 (`02023R0988-20260529`; Erwägungsgründe
ausschließlich aus der Amtsblatt-Erstfassung `32023R0988`). Die Schreibung „elekronische Adresse“
in den wörtlichen Zitaten zu Art. 9, 19 und 22 entstammt dem verbindlichen Amtsblatt-Berichtigungstext
ABl. L 2023/90192 vom 19. 12. 2023 (ELI `http://data.europa.eu/eli/reg/2023/988/corrigendum/2023-12-19/oj`;
ersetzt 10× „E-Mail-Adresse“ aus `32023R0988`, EN „electronic address“).

Modelliert:
* **Art. 3 Nr. 12–13 und Art. 9–12, 14–15 (Pflichten der Wirtschaftsakteure & Aufbewahrungsfristen):**
  - **Hersteller (Art. 9):** Konzeption nach Art. 5, interne Risikoanalyse und technische
    Unterlagen (Abs. 2), **10-Jahres-Bereithaltungsfrist** ab Inverkehrbringen (Abs. 3, beidseitige
    Grenze `9` vs. `10` Jahre), Produktidentifikation und Kontaktdaten inkl. elektronischer Adresse
    (Abs. 5–6), Anweisungen und Sicherheitsinformationen in leicht verständlicher Sprache (Abs. 7),
    Korrektur-, Verbraucher- und Behördenmeldungen bei gefährlichen Produkten (Abs. 8), zugängliche
    Beschwerdekanäle und internes Beschwerdeverzeichnis (Abs. 11–12) sowie **datenschutzrechtliche
    5-Jahres-Höchstspeicherfrist** (Abs. 13, beidseitige Grenze `5` vs. `6` Jahre).
  - **Bevollmächtigter (Art. 10):** Schriftlicher Auftrag und vier Mindestbefugnisse (Abs. 1–2).
  - **Einführer (Art. 11):** Vorab-Konformitätsprüfung und Inverkehrbringensverbot (Abs. 1–2),
    eigene Kontaktdaten ohne Verdeckung der Herstellerkennzeichnung (Abs. 3), **10-Jahres-Frist**
    für Kopie der technischen Unterlagen (Abs. 6) und **5-Jahres-Höchstspeicherfrist** im
    Beschwerdeverzeichnis (Abs. 11).
  - **Händler (Art. 12):** Faktenbezogene Vorab-Überprüfung (Abs. 1, ErwG 32) und
    Bereitstellungsverbot bei Nichtkonformitätsverdacht (Abs. 3–4).
  - **Fulfilment-Dienstleister (Art. 3 Nr. 12–13, Art. 14–15):** Schwellenwert von **mindestens
    zwei** der vier Dienste (Lagerhaltung, Verpackung, Adressierung, Versand) ohne Eigentumsrecht
    (beidseitige Grenze `1` vs. `2` Dienste), unter Ausschluss von Post-, Paketzustell- und
    Frachtverkehrsdiensten.
  - **Interne Verfahren & Rückverfolgbarkeit (Art. 14–15):** Interne Produktsicherheitsverfahren
    (Art. 14), **10-Jahres-Vorlagefrist** für Risiko-, Beschwerde-, Unfall- und
    Korrekturmaßnahmendaten (Art. 15 Abs. 2 und Abs. 4, `9` vs. `10` Jahre) sowie
    **6-Jahres-Vorlagefrist** für Lieferketten-Rückverfolgbarkeitsdaten (Art. 15 Abs. 3 und
    Abs. 5, `5` vs. `6` Jahre).
* **Art. 13 („Wesentliche Änderung“ & Herstellerfiktion) mit Dreifach-Cross-Act-Vergleich:**
  - Eigenmarken-Herstellerfiktion (Art. 13 Abs. 1) und physische oder digitale wesentliche Änderung
    nach den drei kumulativen Kriterien des Art. 13 Abs. 3 Buchst. a–c (einschließlich ausdrücklicher
    Ausnahme für Änderungen durch oder im Auftrag von Verbrauchern für deren Eigenbedarf) mit
    Beschränkbarkeit der Herstellerpflichten auf den betroffenen Produktteil (Art. 13 Abs. 2,
    ErwG 35) und systematischem Marktbezug gemäß Art. 2 Abs. 1.
  - **Sprachfassungsbefund `GP-N1` (`S | W2 | B2`, Art. 13 Abs. 2 DE vs. EN/FR & ErwG 35):**
    Während EN Art. 13 Abs. 2 (*„…for the part of the product affected by the modification or for
    the entire product if the substantial modification has an impact on its safety“*; FR identisch)
    die Abgrenzung zwischen Produktteil und gesamtem Produkt syntaktisch verknüpft, verschiebt die
    deutsche Fassung „sofern sich die wesentliche Änderung auf die Sicherheit des Produkts auswirkt“
    in den vorangestellten Nebensatz und nennt im Nachsatz kein Kriterium zwischen Teil und
    gesamtem Produkt; systematisch konsistent aufgelöst über ErwG 35 (maßgeblich ist die
    Auswirkung auf das Produkt als Ganzes — dieser Auflösung folgt das Lean-Modell).
  - **Dreifach-Cross-Act-Theorem (GPSR Art. 13 ↔ CRA Art. 21–22 ↔ ProdHaftRL Art. 8 Abs. 2):**
    Beweist direkt gegen `EuLawLean.CRA.herstellerfiktion` und
    `EuLawLean.Produkthaftung.akteurHaftbarArt8` (1) die Divergenz bei lokalisierter Änderung durch
    Einführer oder Händler (Herstellerpflichten nach Art. 9 nur für den betroffenen Teil in GPSR
    Art. 13 Abs. 2 i. V. m. ErwG 35 vs. Vollproduktpflicht in CRA Art. 21), (2) die Ausnahme bei
    Verbraucher-Eigenbedarfsänderung (Art. 13 Abs. 3 Buchst. c) und (3) den übereinstimmenden
    Ausschluss ohne anschließende Bereitstellung auf dem Markt (Art. 2 Abs. 1 i. V. m. Art. 13
    Abs. 2 GPSR und Art. 8 Abs. 2 ProdHaftRL).
* **Art. 19–21 (Fernabsatzangaben, Unfallmeldung und digitale Zusatzinformationen):**
  - Pflichtangaben im Online- und Fernabsatzangebot (Art. 19 Buchst. a–d, bedingte Angabe der
    verantwortlichen Person nach Buchst. b nur bei Hersteller außerhalb der Union);
  - Unfallmeldepflicht des Herstellers über das Safety-Business-Gateway bei Tod oder schwerwiegenden
    Gesundheitsauswirkungen (Art. 20 Abs. 1–2), Unterrichtungspflicht von Einführer und Händler
    (Abs. 3) sowie Auffangpflicht der verantwortlichen Person bei Drittlandshersteller (Abs. 4);
  - Freiwilligkeit und bloßer Zusatzcharakter digitaler Produktinformationen (Art. 21).
* **Art. 22 (Besondere Pflichten der Anbieter von Online-Marktplätzen) & Cross-Act-Brücke zu
  `EuLawLean.DSA`:**
  - Zentrale Kontaktstellen und Safety-Gate-Portal-Registrierung (Abs. 1–2), interne Verfahren
    (Abs. 3);
  - **2-Arbeitstage-Höchstfrist** für behördliche Entfernungs-, Sperr- oder Warnanordnungen
    (Art. 22 Abs. 4: „unverzüglich, in jedem Fall aber innerhalb von zwei Arbeitstagen“,
    beidseitige Grenze `2` vs. `3` Arbeitstage);
  - **3-Arbeitstage-Höchstfrist** für Meldungen zu Produktsicherheitsfragen nach Art. 16 DSA
    (Art. 22 Abs. 8: „unverzüglich, in jedem Fall aber innerhalb von drei Arbeitstagen“,
    beidseitige Grenze `3` vs. `4` Arbeitstage);
  - Freiwillige Eigeninitiativmaßnahmen anhand des Safety-Gate-Portals (Abs. 6–7),
    Schnittstellengestaltung für Art.-19-Angaben (Abs. 9, ohne allgemeine Prüfpflicht nach
    ErwG 58), Aussetzung bei wiederholten Verstößen (Abs. 11) und Kooperations- sowie
    Direktbenachrichtigungspflichten (Abs. 12);
  - **Cross-Act-Theoreme mit `EuLawLean.DSA`:**
    1. **KMU-Asymmetrie DSA Art. 19/29 vs. GPSR Art. 22:** Während `EuLawLean.DSA.erfasst`
       Kleinst- und Kleinunternehmen (keine VLOPs) von DSA Art. 23 und Art. 30–32 freistellt,
       enthält Art. 22 GPSR keine KMU-Ausnahme (mit expliziter `LesartArt22KMU` für die auf DSA
       Art. 23/30/31 verweisenden Absätze 7, 9, 10 Buchst. b und 11).
    2. **DSA Art. 6, 7, 8 & Art. 16 Abs. 3:** Freiwillige Safety-Gate-Prüfungen nach Art. 22 Abs. 6
       schaden dem Hosting-Privileg nicht (`EuLawLean.DSA.art7_hosting`), spezifische
       Identitätsanordnungen nach Art. 22 Abs. 5 bleiben außerhalb verbotener allgemeiner
       Überwachung (`EuLawLean.DSA.art8Zulaessig`), und es werden zwei eigenständige Tatbestände
       getrennt geprüft: Überschreitung der 3-Arbeitstage-Höchstfrist des Art. 22 Abs. 8 GPSR
       einerseits sowie fehlendes zügiges Tätigwerden nach Kenntnisnahme aus einer klaren
       Art.-16-Meldung für den Wegfall des DSA-Art.-6-Privilegs andererseits.

Lesarten:
* `LesartArt22KMU`: Zur Anwendbarkeit der ausdrücklich an DSA Art. 23, 30 und 31 anknüpfenden
  Pflichten des Art. 22 Abs. 7, 9, 10 Buchst. b und 11 auf Kleinst- und Kleinunternehmen, die nach
  Art. 19 und Art. 29 DSA von diesen DSA-Pflichten ausgenommen sind:
  `.eigenstaendigeGpsrPflichtAuchFuerKMU` vs. `.akzessorischZurDsaPflicht`.

Hinweis zu Abbildungsprüfungen:
* `rfl`-Parameterunabhängigkeitslemmata (wie `art22_abs9_keine_richtigkeitspruefpflicht`) sind
  strukturelle Repräsentationsprüfungen der formalisierten Regel, keine eigenständigen
  Rechtsbefunde i. S. v. `BEFUNDE.md`.

Nicht modelliert:
* Einzelne Detailmodalitäten der Datenextraktion durch Marktüberwachungsbehörden (data scraping,
  Art. 22 Abs. 12 Buchst. i), des OLAF-Austauschs (Buchst. f) sowie konkreter delegierter
  Rückverfolgbarkeitssysteme nach Art. 18.
* Ausfüllung unbestimmter Zeit- und Wertungsbegriffe („unverzüglich“, „angemessener Zeitraum“,
  „häufig“, „zuverlässige automatisierte Instrumente“): sie werden ehrlich als `Option Bool`
  übergeben und liefern bei `none` `Ergebnis.offen`.
-/

namespace EuLawLean.GPSR

open EuLawLean

/-! ## Wörtliche Zitate (`02023R0988-20260529`, Erwägungsgründe aus `32023R0988`) -/

def art3_12_fulfilment : Zitat := zitat "02023R0988-20260529" "Art. 3 Nr. 12"
  "12. „Fulfilment-Dienstleister“ jede natürliche oder juristische Person, die im Rahmen einer \
  Geschäftstätigkeit mindestens zwei der folgenden Dienstleistungen anbietet: Lagerhaltung, \
  Verpackung, Adressierung und Versand von Produkten, an denen sie kein Eigentumsrecht hat, \
  ausgenommen Postdienste im Sinne des Artikels 2 Nummer 1 der Richtlinie 97/67/EG des \
  Europäischen Parlaments und des Rates ( 1 ), Paketzustelldienste im Sinne des Artikels 2 Nummer \
  2 der Verordnung (EU) 2018/644 des Europäischen Parlaments und des Rates ( 2 ) und alle \
  sonstigen Postdienste oder Frachtverkehrsdienstleistungen;"

def art9_1_3 : Zitat := zitat "02023R0988-20260529" "Art. 9 Abs. 1–3"
  "(1) Wenn Hersteller ihre Produkte in Verkehr bringen, gewährleisten sie, dass diese Produkte im \
  Einklang mit dem allgemeinen Sicherheitsgebot gemäß Artikel 5 entworfen und hergestellt wurden. \
  (2) Bevor sie ihre Produkte in Verkehr bringen, führen die Hersteller eine interne Risikoanalyse \
  durch und erstellen technische Unterlagen, die mindestens eine allgemeine Beschreibung des \
  Produkts und seiner für die Bewertung seiner Sicherheit relevanten wesentlichen Eigenschaften \
  enthalten."

def art9_3_zehnJahre : Zitat := zitat "02023R0988-20260529" "Art. 9 Abs. 3"
  "Die Hersteller stellen sicher, dass die in Absatz 2 genannten technischen Unterlagen auf dem \
  neuesten Stand sind. Sie halten diese Unterlagen für einen Zeitraum von zehn Jahren ab dem \
  Inverkehrbringen des Produkts für die Marktüberwachungsbehörden bereit und stellen die \
  Unterlagen diesen Behörden auf Verlangen zur Verfügung."

def art9_5_7 : Zitat := zitat "02023R0988-20260529" "Art. 9 Abs. 5–7"
  "(5) Die Hersteller gewährleisten, dass ihre Produkte eine Typen-, Chargen- oder Seriennummer \
  oder ein anderes für Verbraucher leicht erkennbares und lesbares Element zu ihrer Identifizierung \
  tragen oder, falls dies aufgrund der Größe oder Art des Produkts nicht möglich ist, dass die \
  erforderlichen Informationen auf der Verpackung oder in einer dem Produkt beigefügten Unterlage \
  angegeben werden. (6) Die Hersteller geben ihren Namen, ihren eingetragenen Handelsnamen oder \
  ihre eingetragene Handelsmarke, ihre Postanschrift und ihre elekronische Adresse sowie, falls \
  abweichend, die Postanschrift oder die elekronische Adresse der zentralen Anlaufstelle an, unter \
  der sie kontaktiert werden können. Diese Informationen werden auf dem Produkt selbst oder, wenn \
  dies nicht möglich ist, auf der Verpackung oder in einer dem Produkt beigefügten Unterlage \
  angebracht. (7) Die Hersteller gewährleisten, dass ihrem Produkt klare Anweisungen und \
  Sicherheitsinformationen in einer Sprache beigefügt sind, die für die Verbraucher leicht \
  verständlich ist und die der Mitgliedstaat festlegt, in dem das Produkt auf dem Markt \
  bereitgestellt wird. Diese Anforderung gilt nicht, wenn das Produkt auch ohne solche Anweisungen \
  und Sicherheitsinformationen sicher und wie vom Hersteller vorgesehen verwendet werden kann."

def art9_13_fuenfJahre : Zitat := zitat "02023R0988-20260529" "Art. 9 Abs. 13"
  "Im internen Beschwerdeverzeichnis werden lediglich diejenigen personenbezogenen Daten \
  gespeichert, die der Hersteller benötigt, um die Beschwerde über ein mutmaßlich gefährliches \
  Produkt prüfen zu können. Diese Daten werden nur so lange gespeichert, wie dies für die Zwecke \
  der Prüfung erforderlich ist, und auf keinen Fall länger als fünf Jahre nach der Eingabe der \
  Daten."

def art10_1_2 : Zitat := zitat "02023R0988-20260529" "Art. 10 Abs. 1–2"
  "(1) Ein Hersteller kann mittels eines schriftlichen Auftrags einen Bevollmächtigten benennen. \
  (2) Ein Bevollmächtigter nimmt die im Auftrag des Herstellers festgelegten Aufgaben wahr. Der \
  Bevollmächtigte legt den Marktüberwachungsbehörden auf Verlangen eine Kopie dieses Auftrags \
  vor. Der Auftrag berechtigt den Bevollmächtigten, mindestens die folgenden Aufgaben wahrzunehmen:"

def art11_1_2_6_11 : Zitat := zitat "02023R0988-20260529" "Art. 11 Abs. 1–2"
  "(1) Bevor Einführer ein Produkt in Verkehr bringen, gewährleisten sie, dass es dem allgemeinen \
  Sicherheitsgebot gemäß Artikel 5 entspricht und dass der Hersteller die Anforderungen gemäß \
  Artikel 9 Absätze 2, 5 und 6 befolgt hat. (2) Ist ein Einführer aufgrund der ihm vorliegenden \
  Informationen der Auffassung oder hat er Grund zu der Annahme, dass ein Produkt nicht mit den \
  Anforderungen nach Artikel 5 und Artikel 9 Absätze 2, 5 und 6 konform ist, so darf der Einführer \
  dieses Produkt nicht in Verkehr bringen, bevor die Konformität des Produkts hergestellt ist."

def art11_6_zehnJahre : Zitat := zitat "02023R0988-20260529" "Art. 11 Abs. 6"
  "Die Einführer halten die Kopie der in Artikel 9 Absatz 2 genannten technischen Unterlagen für \
  einen Zeitraum von zehn Jahren ab dem Inverkehrbringen des Produkts für die \
  Marktüberwachungsbehörden bereit und stellen sicher, dass sie diesen Behörden die in Artikel 9 \
  Absatz 2 genannten Unterlagen, soweit anwendbar, auf Verlangen vorlegen können."

def art11_11_fuenfJahre : Zitat := zitat "02023R0988-20260529" "Art. 11 Abs. 11"
  "Im Beschwerdeverzeichnis werden lediglich diejenigen personenbezogenen Daten gespeichert, die \
  der Einführer benötigt, um die Beschwerde über ein mutmaßlich gefährliches Produkt prüfen zu \
  können. Diese Daten werden nur so lange gespeichert, wie dies für die Zwecke der Prüfung \
  erforderlich ist, und auf keinen Fall länger als fünf Jahre nach der Eingabe der Daten."

def art12_1_3 : Zitat := zitat "02023R0988-20260529" "Art. 12 Abs. 1 und 3"
  "Bevor Händler ein Produkt auf dem Markt bereitstellen, vergewissern sie sich, dass der \
  Hersteller und gegebenenfalls der Einführer die Anforderungen gemäß Artikel 9 Absätze 5, 6 und 7 \
  sowie Artikel 11 Absätze 3 und 4, soweit anwendbar, erfüllt haben."

def art12_3_verbot : Zitat := zitat "02023R0988-20260529" "Art. 12 Abs. 3"
  "Wenn ein Händler aufgrund der ihm vorliegenden Informationen der Auffassung ist oder Grund zu \
  der Annahme hat, dass ein Produkt nicht mit Artikel 5, Artikel 9 Absätze 5, 6 und 7 sowie \
  Artikel 11 Absätze 3 und 4, soweit anwendbar, konform ist, darf der Händler das Produkt nicht \
  auf dem Markt bereitstellen, es sei denn, die Konformität des Produkts wurde hergestellt."

def art13_1_3 : Zitat := zitat "02023R0988-20260529" "Art. 13 Abs. 1–3"
  "(1) Eine natürliche oder juristische Person gilt als Hersteller für die Zwecke dieser Verordnung \
  und unterliegt den Pflichten des Herstellers gemäß Artikel 9, wenn sie ein Produkt unter ihrem \
  Namen oder ihrer Handelsmarke in Verkehr bringt. (2) Wenn eine natürliche oder juristische \
  Person, bei der es sich nicht um den Hersteller handelt, das Produkt wesentlich verändert, gilt \
  sie, sofern sich die wesentliche Änderung auf die Sicherheit des Produkts auswirkt, für die \
  Zwecke dieser Verordnung als Hersteller und unterliegt für den von der Änderung betroffenen Teil \
  des Produkts oder für das gesamte Produkt den Pflichten des Herstellers nach Artikel 9. (3) Eine \
  physische oder digitale Änderung eines Produkts gilt als wesentlich, wenn sie sich auf die \
  Sicherheit des Produkts auswirkt und die folgenden Kriterien erfüllt sind: a) Durch die Änderung \
  wird das Produkt in einer Weise verändert, die in der ursprünglichen Risikobewertung des \
  Produkts nicht vorgesehen war; b) aufgrund der Änderung hat sich die Art der Gefahr geändert, \
  ist eine neue Gefahr entstanden oder hat sich das Risikoniveau erhöht; und c) die Änderungen \
  wurden nicht von den Verbrauchern selbst oder in ihrem Auftrag für ihren eigenen Bedarf \
  vorgenommen."

def art14_interneVerfahren : Zitat := zitat "02023R0988-20260529" "Art. 14"
  "Die Wirtschaftsakteure stellen sicher, dass sie über interne Verfahren zur Gewährleistung der \
  Produktsicherheit verfügen, die es ihnen ermöglichen, die einschlägigen Anforderungen dieser \
  Verordnung zu erfüllen."

def art15_2_5 : Zitat := zitat "02023R0988-20260529" "Art. 15 Abs. 2–5"
  "(2) Der Wirtschaftsakteur übermittelt einer Marktüberwachungsbehörde auf deren Verlangen alle \
  erforderlichen Informationen, insbesondere a) eine vollständige Beschreibung des mit dem Produkt \
  verbundenen Risikos, der damit in Zusammenhang stehenden Beschwerden und der bekannten Unfälle \
  und b) eine Beschreibung etwaiger bezüglich des Risikos ergriffener Korrekturmaßnahmen. (3) Die \
  Wirtschaftsakteure ermitteln und nennen auf Verlangen auch die folgenden für die \
  Rückverfolgbarkeit des Produkts relevanten Informationen: a) alle Wirtschaftsakteure, von denen \
  sie das Produkt oder ein Teil, eine Komponente oder eine Software, das oder die in das Produkt \
  eingebettet ist, bezogen haben, und b) alle Wirtschaftsakteure, an die sie das Produkt geliefert \
  haben. (4) Die Wirtschaftsakteure müssen die in Absatz 2 genannten Informationen für einen \
  Zeitraum von zehn Jahren ab dem Bezug des Produkts bzw. ab der Lieferung des Produkts vorlegen \
  können. (5) Die Wirtschaftsakteure müssen die in Absatz 3 genannten Informationen für einen \
  Zeitraum von sechs Jahren ab dem Bezug des Produkts oder eines Teils, einer Komponente oder \
  einer Software, das oder die in das Produkt eingebettet ist, bzw. ab der Lieferung des Produkts \
  vorlegen können."

def art19_fernabsatz : Zitat := zitat "02023R0988-20260529" "Art. 19"
  "Stellt ein Wirtschaftsakteur Produkte online oder über eine andere Form des Fernabsatzes auf \
  dem Markt bereit, so muss das Angebot dieser Produkte mindestens die folgenden eindeutigen und \
  gut sichtbaren Angaben enthalten: a) den Namen, den eingetragenen Handelsnamen oder die \
  eingetragene Handelsmarke des Herstellers sowie die Postanschrift und die elekronische Adresse , \
  unter denen er kontaktiert werden kann, b) falls der Hersteller nicht in der Union \
  niedergelassen ist: den Namen, die Postanschrift und die elekronische Adresse der \
  verantwortlichen Person im Sinne des Artikels 16 Absatz 1 dieser Verordnung oder des Artikels 4 \
  Absatz 1 der Verordnung (EU) 2019/1020, c) Angaben, die die Identifizierung des Produkts \
  ermöglichen, einschließlich einer Abbildung des Produkts, seiner Art und sonstiger \
  Produktidentifikatoren, und d) etwaige Warnhinweise oder Sicherheitsinformationen, die gemäß \
  dieser Verordnung oder den anwendbaren Harmonisierungsrechtsvorschriften der Union in einer \
  Sprache, die für die Verbraucher leicht verständlich ist und die der Mitgliedstaat festlegt, in \
  dem das Produkt auf dem Markt bereitgestellt wird, auf dem Produkt oder auf der Verpackung \
  anzubringen oder in einer Begleitunterlage beizufügen sind."

def art20_1_4 : Zitat := zitat "02023R0988-20260529" "Art. 20 Abs. 1–4"
  "(1) Der Hersteller sorgt dafür, dass ein Unfall, der durch ein in Verkehr gebrachtes oder auf \
  dem Markt bereitgestelltes Produkt verursacht wurde, ab dem Zeitpunkt, zu dem er Kenntnis von \
  dem Unfall hat, unverzüglich den zuständigen Behörden des Mitgliedstaats, in dem sich der Unfall \
  ereignet hat, über das Safety-Business-Gateway gemeldet wird. Die Meldung umfasst die Art und \
  die Identifikationsnummer des Produkts sowie die Umstände des Unfalls, sofern bekannt. Der \
  Hersteller übermittelt den zuständigen Behörden auf Verlangen alle sonstigen sachdienlichen \
  Informationen. (2) Für die Zwecke des Absatzes 1 meldet der Hersteller den zuständigen Behörden \
  die im Zusammenhang mit der Verwendung eines Produkts eingetretenen Vorkommnisse, die zum Tod \
  eines Menschen oder zu schwerwiegenden dauerhaften oder zeitweiligen nachteiligen Auswirkungen \
  auf die Gesundheit und Sicherheit dieses Menschen, einschließlich Verletzungen, anderer \
  körperlicher Schädigungen, Krankheiten und chronischer Gesundheitsauswirkungen, geführt haben. \
  (3) Einführer und Händler, die von einem Unfall, der durch ein von ihnen in Verkehr gebrachtes \
  oder auf dem Markt bereitgestelltes Produkt verursacht wurde, Kenntnis haben, unterrichten \
  unverzüglich den Hersteller davon. Der Hersteller nimmt die Meldung nach Absatz 1 vor oder weist \
  den Einführer oder einen der Händler an, die Meldung vorzunehmen. (4) Falls der Hersteller des \
  Produkts nicht in der Union niedergelassen ist, sorgt die verantwortliche Person im Sinne des \
  Artikels 16 Absatz 1 dieser Verordnung oder des Artikels 4 Absatz 1 der Verordnung (EU) \
  2019/1020, die von einem Unfall Kenntnis hat, dafür, dass die Meldung vorgenommen wird."

def art21_elektronisch : Zitat := zitat "02023R0988-20260529" "Art. 21"
  "Unbeschadet des Artikels 9 Absätze 5, 6 und 7, des Artikels 11 Absatz 3 und des Artikels 16 \
  Absatz 3 sowie der einschlägigen Bestimmungen der Harmonisierungsrechtsvorschriften der Union \
  können die Wirtschaftsakteure die in jenen Bestimmungen genannten Informationen zusätzlich in \
  digitaler Form mittels elektronischer technischer Lösungen bereitstellen, die auf dem Produkt \
  oder, wenn dies nicht möglich ist, auf seiner Verpackung oder in einer dem Produkt beigefügten \
  Unterlage deutlich sichtbar sind."

def art22_1_4 : Zitat := zitat "02023R0988-20260529" "Art. 22 Abs. 1–4"
  "(1) Unbeschadet der allgemeinen Pflichten nach Artikel 11 der Verordnung (EU) 2022/2065 \
  benennen Anbieter von Online-Marktplätzen eine zentrale Kontaktstelle, über die sie mit den \
  Marktüberwachungsbehörden der Mitgliedstaaten in Bezug auf Fragen der Produktsicherheit und \
  insbesondere zum Zweck der Meldung von gemäß Absatz 4 des vorliegenden Artikels erteilten \
  Anordnungen auf elektronischem Wege direkt kommunizieren können. Anbieter von \
  Online-Marktplätzen registrieren sich beim Safety-Gate-Portal und hinterlegen auf dem \
  Safety-Gate-Portal die Angaben zu ihrer zentralen Anlaufstelle."

def art22_4_zweiArbeitstage : Zitat := zitat "02023R0988-20260529" "Art. 22 Abs. 4"
  "Anbieter von Online-Marktplätzen ergreifen die erforderlichen Maßnahmen, um die gemäß dem \
  vorliegenden Absatz erteilten Anordnungen entgegenzunehmen und diesen nachzukommen, und sie \
  werden unverzüglich, in jedem Fall aber innerhalb von zwei Arbeitstagen nach Eingang der \
  Anordnung, tätig. Sie unterrichten die Marktüberwachungsbehörde auf elektronischem Wege über die \
  Befolgung der Anordnung unter Nutzung der im Safety-Gate-Portal veröffentlichten Kontaktdaten \
  der Marktüberwachungsbehörde."

def art22_5_identisch : Zitat := zitat "02023R0988-20260529" "Art. 22 Abs. 5"
  "In Anordnungen gemäß Absatz 4 kann vom Anbieter eines Online-Marktplatzes verlangt werden, für \
  den vorgeschriebenen Zeitraum alle identischen Inhalte, die sich auf ein Angebot des fraglichen \
  gefährlichen Produkts beziehen, von seiner Online-Schnittstelle zu entfernen, den Zugang dazu zu \
  sperren oder einen ausdrücklichen Warnhinweis anzuzeigen, sofern die Suche nach den betreffenden \
  Inhalten auf die in der Anordnung angegebenen Informationen beschränkt ist und der Anbieter \
  eines Online-Marktplatzes nicht verpflichtet wird, eine unabhängige Bewertung dieser Inhalte \
  vorzunehmen, und sofern die Suche und die Entfernung auf verhältnismäßige Weise mit \
  zuverlässigen automatisierten Instrumenten durchgeführt werden kann."

def art22_6_8 : Zitat := zitat "02023R0988-20260529" "Art. 22 Abs. 6–8"
  "(6) Die Anbieter von Online-Marktplätzen berücksichtigen von den Marktüberwachungsbehörden \
  gemäß Artikel 26 gemeldete regelmäßige Informationen über gefährliche Produkte, die sie über das \
  Safety-Gate-Portal erhalten, um gegebenenfalls freiwillige Maßnahmen zur Erkennung von, \
  Identifizierung von, Entfernung von oder Sperrung des Zugangs zu Inhalten, die Angebote \
  gefährlicher Produkte auf ihrem Online-Marktplatz betreffen, zu ergreifen, auch unter Verwendung \
  der interoperablen Schnittstelle zum Safety-Gate-Portal gemäß Artikel 34. Sie unterrichten die \
  Behörde, die die Meldung an das Schnellwarnsystem Safety Gate vorgenommen hat, über alle \
  ergriffenen Maßnahmen unter Nutzung der im Safety-Gate-Portal veröffentlichten Kontaktdaten der \
  Marktüberwachungsbehörde. (7) Um hinsichtlich der Produktsicherheit Artikel 31 Absatz 3 der \
  Verordnung (EU) 2022/2065 nachzukommen, verwenden Anbieter von Online-Marktplätzen mindestens \
  das Safety-Gate-Portal. (8) Anbieter von Online-Marktplätzen bearbeiten die Meldungen zu Fragen \
  der Produktsicherheit gemäß Artikel 16 der Verordnung (EU) 2022/2065 in Bezug auf das über ihre \
  Dienste online zum Verkauf angebotene Produkt unverzüglich, in jedem Fall aber innerhalb von \
  drei Arbeitstagen nach Eingang der Meldung."

def art22_9_11 : Zitat := zitat "02023R0988-20260529" "Art. 22 Abs. 9–11"
  "(9) Um den Anforderungen des Artikels 31 Absätze 1 und 2 der Verordnung (EU) 2022/2065 \
  hinsichtlich Informationen über die Produktsicherheit nachzukommen, gestalten und strukturieren \
  die Anbieter von Online-Marktplätzen ihre Online-Schnittstelle so, dass Unternehmer, die das \
  Produkt anbieten, für jedes angebotene Produkt mindestens die folgenden Informationen \
  bereitstellen können und dass sichergestellt ist, dass die Informationen den Verbrauchern in der \
  Produktliste angezeigt werden oder auf andere Weise leicht zugänglich sind: a) den Namen, den \
  eingetragenen Handelsnamen oder die eingetragene Handelsmarke des Herstellers sowie die \
  Postanschrift und die elekronische Adresse , unter denen der Hersteller kontaktiert werden kann, \
  b) falls der Hersteller nicht in der Union niedergelassen ist: den Namen, die Postanschrift und \
  die elekronische Adresse der verantwortlichen Person im Sinne des Artikels 16 Absatz 1 dieser \
  Verordnung oder des Artikels 4 Absatz 1 der Verordnung (EU) 2019/1020, c) Angaben, die die \
  Identifizierung des Produkts ermöglichen, einschließlich einer Abbildung des Produkts, seiner \
  Art und sonstiger Produktidentifikatoren, und d) etwaige Warnhinweise oder \
  Sicherheitsinformationen, die gemäß dieser Verordnung oder den anwendbaren \
  Harmonisierungsrechtsvorschriften der Union in einer Sprache, die für die Verbraucher leicht \
  verständlich ist und die der Mitgliedstaat festlegt, in dem das Produkt auf dem Markt \
  bereitgestellt wird, auf dem Produkt anzubringen oder ihm beizufügen sind. (10) Zu den in Absatz \
  3 genannten internen Verfahren gehören Mechanismen, die es Unternehmern ermöglichen, Folgendes \
  bereitzustellen: a) Informationen gemäß Absatz 9 dieses Artikels, einschließlich Informationen \
  über den in der Union niedergelassenen Hersteller oder gegebenenfalls die verantwortliche Person \
  im Sinne des Artikels 16 Absatz 1 dieser Verordnung oder des Artikels 4 Absatz 1 der Verordnung \
  (EU) 2019/1020, und b) gegebenenfalls ihre Selbstbescheinigung, in der sie sich gemäß Artikel 30 \
  Absatz 1 der Verordnung (EU) 2022/2065 verpflichten, nur Produkte anzubieten, die der \
  vorliegenden Verordnung und zusätzlichen Identifizierungsinformationen entsprechen. (11) Um \
  hinsichtlich der Produktsicherheit Artikel 23 der Verordnung (EU) 2022/2065 nachzukommen, setzen \
  Anbieter von Online-Marktplätzen für Unternehmer, die häufig gegen die vorliegende Verordnung \
  verstoßende Produkte anbieten, für einen angemessenen Zeitraum und nach vorheriger Warnung die \
  Erbringung ihrer Dienste aus."

def erwg35_wesentlicheAenderung : Zitat := zitat "32023R0988" "ErwG 35"
  "Diese Anforderung sollte nur für den veränderten Teil des Produkts gelten, sofern sich die \
  Änderung nicht auf das Produkt als Ganzes auswirkt. Um eine unnötige und unverhältnismäßige \
  Belastung zu vermeiden, sollte die Person, die die wesentliche Änderung vornimmt, nicht \
  verpflichtet sein, Prüfungen zu wiederholen und neue Unterlagen in Bezug auf Aspekte des Produkts \
  zu erstellen, die von der Änderung nicht betroffen sind. Es sollte der Person, die die \
  wesentliche Änderung vornimmt, obliegen, nachzuweisen, dass die Änderung keine Auswirkungen auf \
  das Produkt als Ganzes hat."

def erwg43_unfallKeineHaftung : Zitat := zitat "32023R0988" "ErwG 43"
  "Vorschriften über die Produkthaftung von Wirtschaftsakteuren für fehlerhafte Produkte sind in \
  spezifischem Unionsrecht festgelegt, und eine solche Meldung und Erhebung von Daten sollte daher \
  nicht als Haftungseingeständnis für ein fehlerhaftes Produkt oder als Bestätigung der Haftung \
  gemäß dem einschlägigen Unions- oder nationalen Recht betrachtet werden."

def erwg56_keineUeberwachung : Zitat := zitat "32023R0988" "ErwG 56"
  "Die durch die vorliegende Verordnung vorgeschriebenen Pflichten für Anbieter von \
  Online-Marktplätzen sollten nicht auf eine allgemeine Pflicht hinauslaufen, die von ihnen \
  übermittelten oder gespeicherten Informationen zu überwachen, oder Anbietern von \
  Online-Marktplätzen auferlegen, aktiv nach Umständen zu forschen, die auf eine rechtswidrige \
  Tätigkeit, beispielsweise auf den Online-Verkauf gefährlicher Produkte, hinweisen."

def erwg58_keinePruefpflicht : Zitat := zitat "32023R0988" "ErwG 58"
  "Die Anbieter von Online-Marktplätzen sollten allerdings nicht dafür verantwortlich sein, die \
  Vollständigkeit, Richtigkeit und Genauigkeit der Informationen selbst zu überprüfen, da die \
  Pflicht zur Rückverfolgbarkeit der Produkte nach wie vor beim betreffenden Unternehmer liegt."

/-! ## 1. Wirtschaftsakteure, Fulfilment-Schwelle und Aufbewahrungsfristen (Art. 3 Nr. 12, Art. 9–12, 14–15) -/

/-- Prüfung nach Art. 3 Nr. 12: Ist ein Dienstleister ein Fulfilment-Dienstleister (und damit
    Wirtschaftsakteur nach Art. 3 Nr. 13 mit Pflichten nach Art. 14–16)?
    Erforderlich sind: Geschäftstätigkeit, kein Eigentumsrecht an den Produkten, kein Ausschluss als
    Post-, Paketzustell- oder Frachtverkehrsdienstleister sowie **mindestens zwei** der vier
    Dienste (Lagerhaltung, Verpackung, Adressierung, Versand). -/
def istFulfilmentDienstleisterArt3Nr12
    (imRahmenGeschaeftstaetigkeit : Bool)
    (keinEigentumsrecht : Bool)
    (istPostPaketOderFrachtdienst : Bool)
    (lagerhaltung verpackung adressierung versand : Bool) : Bool :=
  let anzahlDienste : Nat :=
    (if lagerhaltung then 1 else 0) +
    (if verpackung then 1 else 0) +
    (if adressierung then 1 else 0) +
    (if versand then 1 else 0)
  imRahmenGeschaeftstaetigkeit && keinEigentumsrecht &&
    !istPostPaketOderFrachtdienst && anzahlDienste ≥ 2

/-- Art. 9 Abs. 3 (Hersteller) und Art. 11 Abs. 6 (Einführer): Genügt die Bereithaltungsdauer in
    Jahren ab Inverkehrbringen der zwingenden 10-Jahres-Pflicht für technische Unterlagen? -/
def technischeUnterlagenFristKonform (bereitgehaltenJahre : Nat) : Bool :=
  bereitgehaltenJahre ≥ 10

/-- Art. 9 Abs. 13 (Hersteller) und Art. 11 Abs. 11 (Einführer): Ist die Speicherdauer
    personenbezogener Daten im internen Beschwerdeverzeichnis (in vollen Jahren ab Eingabe)
    unionsrechtskonform?
    * Oberhalb von 5 Jahren (`> 5`) zwingend unzulässig (`.nein`, absolute Obergrenze).
    * Bei `≤ 5` Jahren hängt die Zulässigkeit zusätzlich an der Erforderlichkeit für die Prüfung
      (`fuerPruefungErforderlich : Option Bool`). -/
def beschwerdeDatenSpeicherungKonform (gespeicherteJahre : Nat)
    (fuerPruefungErforderlich : Option Bool) : Ergebnis :=
  if gespeicherteJahre > 5 then .nein
  else vonOption fuerPruefungErforderlich

/-- Art. 15 Abs. 4: Genügt die Vorlagefähigkeit von Risiko-, Beschwerde-, Unfall- und
    Korrekturmaßnahmendaten (Art. 15 Abs. 2) der 10-Jahres-Frist? -/
def risikoInfoVorlageFristKonformArt15Abs4 (vorlagefaehigJahre : Nat) : Bool :=
  vorlagefaehigJahre ≥ 10

/-- Art. 15 Abs. 5: Genügt die Vorlagefähigkeit von Lieferketten-Rückverfolgbarkeitsdaten
    (Art. 15 Abs. 3) der 6-Jahres-Frist? -/
def rueckverfolgbarkeitFristKonformArt15Abs5 (vorlagefaehigJahre : Nat) : Bool :=
  vorlagefaehigJahre ≥ 6

/-- Vorab-Pflichtenprüfung des Herstellers vor dem Inverkehrbringen (Art. 9 Abs. 1–2, 5–7). -/
structure HerstellerVorabLageArt9 where
  entwurfKonformArt5 : Option Bool
  interneRisikoanalyseUndDokuErstellt : Bool
  identifikationsElementVorhanden : Bool
  kontaktdatenInklElektronischeAdresse : Bool
  anweisungenUndSicherheitshinweiseNoetig : Bool
  anweisungenInVerstaendlicherSpracheBeigefuegt : Bool
deriving DecidableEq, Repr

/-- Prüft, ob der Hersteller die vor dem Inverkehrbringen bestehenden Kernpflichten des Art. 9
    Abs. 1–2 und Abs. 5–7 erfüllt. -/
def herstellerVorabKonformArt9 (h : HerstellerVorabLageArt9) : Ergebnis :=
  let anweisungenOk : Bool :=
    !h.anweisungenUndSicherheitshinweiseNoetig || h.anweisungenInVerstaendlicherSpracheBeigefuegt
  if !h.interneRisikoanalyseUndDokuErstellt || !h.identifikationsElementVorhanden ||
     !h.kontaktdatenInklElektronischeAdresse || !anweisungenOk then
    .nein
  else
    vonOption h.entwurfKonformArt5

/-- Art. 10 Abs. 1–2: Wirksame Beauftragung eines Bevollmächtigten (schriftlicher Auftrag und
    alle vier Mindestaufgaben Buchst. a–d). -/
def bevollmaechtigterAuftragKonformArt10
    (schriftlicherAuftrag : Bool)
    (inUnionNiedergelassen : Bool)
    (mindestaufgabenADEnthalten : Bool) : Bool :=
  schriftlicherAuftrag && inUnionNiedergelassen && mindestaufgabenADEnthalten

/-- Art. 11 Abs. 1–4: Darf ein Einführer das Produkt in Verkehr bringen? -/
def einfuehrerDarfInVerkehrBringenArt11
    (produktSicherArt5 : Option Bool)
    (herstellerArt9Abs2_5_6Erfuellt : Bool)
    (eigeneKontaktdatenOhneVerdeckung : Bool)
    (anweisungenNoetig : Bool)
    (anweisungenInVerstaendlicherSprache : Bool)
    (grundZurAnnahmeNichtkonform : Bool) : Ergebnis :=
  let anweisungenOk : Bool := !anweisungenNoetig || anweisungenInVerstaendlicherSprache
  if grundZurAnnahmeNichtkonform || !herstellerArt9Abs2_5_6Erfuellt ||
     !eigeneKontaktdatenOhneVerdeckung || !anweisungenOk then
    .nein
  else
    vonOption produktSicherArt5

/-- Art. 12 Abs. 1 und Abs. 3: Darf ein Händler das Produkt auf dem Markt bereitstellen? -/
def haendlerDarfBereitstellenArt12
    (herstellerUndEinfuehrerKennzeichnungGeprueft : Bool)
    (grundZurAnnahmeNichtkonform : Bool) : Bool :=
  herstellerUndEinfuehrerKennzeichnungGeprueft && !grundZurAnnahmeNichtkonform

/-! ## 2. Wesentliche Änderung und Herstellerfiktion (Art. 13) mit Dreifach-Cross-Act-Vergleich -/

/-- Umfang der Herstellerfiktion (Herstellerpflichten nach Art. 9) gemäß Art. 13 Abs. 1–2 GPSR. -/
inductive HerstellerfiktionGPSR where
  | keineFiktion
  /-- Art. 13 Abs. 2 Alt. 1 (ErwG 35): Herstellerpflichten nach Art. 9 nur für den von der
      wesentlichen Änderung betroffenen Teil des Produkts. -/
  | nurBetroffenerTeil
  /-- Art. 13 Abs. 1 oder Art. 13 Abs. 2 Alt. 2: Volle Herstellerpflichten nach Art. 9 für das
      gesamte Produkt. -/
  | gesamtesProdukt
  /-- Ungeklärt (etwa weil ein Tatbestandsmerkmal des Art. 13 Abs. 3 oder der Umfang nach ErwG 35
      offen ist). -/
  | offen
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung einer wesentlichen Änderung nach Art. 13 Abs. 2–3 i. V. m. Art. 2
    Abs. 1 und ErwG 35. -/
structure AenderungsLageArt13 where
  /-- Handelt es sich um eine andere natürliche oder juristische Person als den ursprünglichen
      Hersteller? -/
  nichtUrspruenglicherHersteller : Bool
  /-- Wird das Produkt unter eigenem Namen oder eigener Handelsmarke in Verkehr gebracht
      (Art. 13 Abs. 1)? -/
  unterEigenerMarkeInVerkehr : Bool
  /-- Physische oder digitale Änderung vorgenommen? -/
  aenderungVorgenommen : Bool
  /-- Auswirkung auf die Sicherheit des Produkts (Art. 13 Abs. 2–3 Einleitung). -/
  auswirkungAufSicherheit : Option Bool
  /-- Buchst. a: Veränderung in einer Weise, die in der ursprünglichen Risikobewertung nicht
      vorgesehen war. -/
  nichtInUrspruenglicherRisikobewertung : Option Bool
  /-- Buchst. b: Art der Gefahr geändert, neue Gefahr entstanden oder Risikoniveau erhöht. -/
  gefahrGeaendertNeuOderRisikoErhoeht : Option Bool
  /-- Buchst. c: Wurde die Änderung von Verbrauchern selbst oder in ihrem Auftrag für ihren eigenen
      Bedarf vorgenommen? (`true` schließt Wesentlichkeit aus!) -/
  durchVerbraucherFuerEigenbedarf : Bool
  /-- Wird das veränderte Produkt auf dem Markt bereitgestellt (Art. 2 Abs. 1 GPSR)? -/
  danachAufMarktBereitgestellt : Bool
  /-- Wirkt sich die wesentliche Änderung auf das Produkt als Ganzes aus (sonst nur auf den
      betroffenen Teil, ErwG 35 zur Auflösung des Sprachfassungsbefunds `GP-N1` in Art. 13 Abs. 2)? -/
  auswirkungAufGesamtesProdukt : Option Bool
deriving DecidableEq, Repr

/-- Art. 13 Abs. 3: Liegt eine „wesentliche Änderung“ vor?
    Erfordert kumulativ Sicherheitsauswirkung, Buchst. a, Buchst. b sowie *kein* Verbraucher-Eigenbedarf
    nach Buchst. c. -/
def istWesentlicheAenderungArt13Abs3 (a : AenderungsLageArt13) : Ergebnis :=
  if !a.aenderungVorgenommen || a.durchVerbraucherFuerEigenbedarf then
    .nein
  else
    ergebnisUnd (vonOption a.auswirkungAufSicherheit)
      (ergebnisUnd (vonOption a.nichtInUrspruenglicherRisikobewertung)
        (vonOption a.gefahrGeaendertNeuOderRisikoErhoeht))

/-- Art. 13 Abs. 1 bis 3 i. V. m. Art. 2 Abs. 1 und ErwG 35: Prüft, ob und in welchem Umfang eine
    Person für die Zwecke der GPSR als Hersteller gilt und den **Herstellerpflichten nach Art. 9**
    unterliegt (öffentlich-rechtliche Konformitätspflichten, keine zivilrechtliche Deliktshaftung).
    * **Marktbezug (Art. 2 Abs. 1):** Ohne anschließendes Inverkehrbringen oder Bereitstellen auf
      dem Markt greift die GPSR nach Art. 2 Abs. 1 nicht ein; eine isolierte Wortlautlesart ohne
      Marktbezug hätte in Art. 2 Abs. 1 keine Grundlage und wird daher nicht als gleichberechtigte
      Lesart modelliert.
    * **Sprachfassungsbefund `GP-N1` (`S | W2 | B2`, Art. 13 Abs. 2 DE vs. EN/FR & ErwG 35):**
      In der englischen Fassung des Art. 13 Abs. 2 heißt es *„…for the part of the product affected
      by the modification or for the entire product if the substantial modification has an impact on
      its safety“* (FR identisch), während die deutsche Fassung „sofern sich die wesentliche
      Änderung auf die Sicherheit des Produkts auswirkt“ in den Vordersatz verschiebt und zwischen
      „Teil des Produkts“ und „gesamtes Produkt“ kein Abgrenzungskriterium nennt. Die Auflösung
      erfolgt konsistent über ErwG 35 (`auswirkungAufGesamtesProdukt`: `some false` →
      `.nurBetroffenerTeil`, `some true` → `.gesamtesProdukt`, `none` → `.offen`). -/
def herstellerfiktionArt13 (a : AenderungsLageArt13) : HerstellerfiktionGPSR :=
  if a.unterEigenerMarkeInVerkehr then
    .gesamtesProdukt
  else if !a.nichtUrspruenglicherHersteller || !a.danachAufMarktBereitgestellt then
    .keineFiktion
  else
    match istWesentlicheAenderungArt13Abs3 a with
    | .nein => .keineFiktion
    | .offen => .offen
    | .ja =>
        match a.auswirkungAufGesamtesProdukt with
        | some true => .gesamtesProdukt
        | some false => .nurBetroffenerTeil
        | none => .offen

/-! ## 3. Fernabsatzangaben (Art. 19) und Unfallmeldung (Art. 20) -/

/-- Vorvertragliche Angebotsangaben im Online- und sonstigen Fernabsatz nach Art. 19 Buchst. a–d. -/
structure FernabsatzAngebotArt19 where
  /-- Buchst. a: Name/Marke, Postanschrift und elektronische Adresse des Herstellers. -/
  herstellerAngabenVorhanden : Bool
  /-- Ist der Hersteller in der Union niedergelassen? -/
  herstellerInUnionNiedergelassen : Bool
  /-- Buchst. b: Name, Postanschrift und elektronische Adresse der verantwortlichen Person
      (erforderlich, wenn `herstellerInUnionNiedergelassen = false`). -/
  verantwortlichePersonAngabenVorhanden : Bool
  /-- Buchst. c: Produktidentifizierung inkl. Abbildung, Art und sonstiger Produktidentifikatoren. -/
  produktIdentifizierungInklAbbildung : Bool
  /-- Buchst. d: Sind Warnhinweise oder Sicherheitsinformationen vorgeschrieben? -/
  warnhinweiseVorgeschrieben : Bool
  /-- Buchst. d: Warnhinweise/Sicherheitsinformationen in leicht verständlicher Sprache des
      Zielmitgliedstaats eindeutig und gut sichtbar angegeben. -/
  warnhinweiseInZielspracheGutSichtbar : Bool
deriving DecidableEq, Repr

/-- Art. 19: Enthält das Fernabsatzangebot sämtliche Pflichtangaben der Buchstaben a bis d? -/
def fernabsatzAngebotKonformArt19 (f : FernabsatzAngebotArt19) : Bool :=
  let bOk := f.herstellerInUnionNiedergelassen || f.verantwortlichePersonAngabenVorhanden
  let dOk := !f.warnhinweiseVorgeschrieben || f.warnhinweiseInZielspracheGutSichtbar
  f.herstellerAngabenVorhanden && bOk && f.produktIdentifizierungInklAbbildung && dOk

/-- Meldepflichtiger Unfall nach Art. 20 Abs. 1–4. -/
structure UnfallLageArt20 where
  /-- Abs. 2: Tod eines Menschen oder schwerwiegende dauerhafte oder zeitweilige nachteilige
      Auswirkung auf Gesundheit und Sicherheit. -/
  todOderSchwerwiegendeGesundheitsauswirkung : Option Bool
  /-- Durch Verwendung des in Verkehr gebrachten/bereitgestellten Produkts verursacht. -/
  durchProduktVerursacht : Option Bool
  /-- Kenntnis des Herstellers (Abs. 1) bzw. der verantwortlichen Person (Abs. 4). -/
  kenntnisErlangt : Bool
  /-- Ist der Hersteller in der Union niedergelassen? -/
  herstellerInUnion : Bool
  /-- Meldung über das Safety-Business-Gateway an zuständige Behörde des Unfallmitgliedstaats
      erfolgt. -/
  ueberSafetyBusinessGatewayGemeldet : Bool
  /-- Abs. 1: Unverzüglichkeit ab Kenntnisnahme gewahrt (`none` = Wertung offen). -/
  unverzueglichAbKenntnis : Option Bool
deriving DecidableEq, Repr

/-- Art. 20 Abs. 1–2: Besteht eine Unfallmeldepflicht über das Safety-Business-Gateway? -/
def unfallMeldepflichtigArt20 (u : UnfallLageArt20) : Ergebnis :=
  if !u.kenntnisErlangt then .nein
  else
    ergebnisUnd (vonOption u.todOderSchwerwiegendeGesundheitsauswirkung)
      (vonOption u.durchProduktVerursacht)

/-- Art. 20 Abs. 1 und 4: Wer trägt die primäre Sicherstellungspflicht für die Meldung über das
    Safety-Business-Gateway? -/
inductive UnfallMeldeVerantwortlicherArt20 where
  | herstellerInUnion
  | herstellerUndVerantwortlichePersonInUnion
deriving DecidableEq, Repr

def unfallMeldeVerantwortlicher (herstellerInUnion : Bool) : UnfallMeldeVerantwortlicherArt20 :=
  if herstellerInUnion then .herstellerInUnion else .herstellerUndVerantwortlichePersonInUnion

/-- Art. 20 Abs. 1: Wurde eine bestehende Unfallmeldepflicht ordnungsgemäß erfüllt? -/
def unfallMeldungKonformArt20 (u : UnfallLageArt20) : Ergebnis :=
  match unfallMeldepflichtigArt20 u with
  | .nein => .ja
  | .offen => .offen
  | .ja =>
      if !u.ueberSafetyBusinessGatewayGemeldet then .nein
      else vonOption u.unverzueglichAbKenntnis

/-! ## 4. Besondere Pflichten der Anbieter von Online-Marktplätzen (Art. 22) & DSA-Koordination -/

/-- Höchstfrist des Art. 22 Abs. 4 für behördliche Anordnungen: 2 Arbeitstage. -/
def hoechstfristAnordnungArt22Abs4 : Nat := 2

/-- Höchstfrist des Art. 22 Abs. 8 für DSA-Art.-16-Meldungen zur Produktsicherheit: 3 Arbeitstage. -/
def hoechstfristMeldungArt22Abs8 : Nat := 3

/-- Art. 22 Abs. 4 UAbs. 2: Einhaltung der Frist für behördliche Entfernungs-, Sperr- oder
    Warnanordnungen („unverzüglich, in jedem Fall aber innerhalb von zwei Arbeitstagen nach Eingang
    der Anordnung“).
    * Oberhalb von 2 Arbeitstagen (`> 2`) stets `.nein`.
    * Innerhalb von `≤ 2` Arbeitstagen hängt die Konformität ehrlich an „unverzüglich“
      (`unverzueglichErfuellt : Option Bool`; bei `none` → `.offen`). -/
def anordnungFristKonformArt22Abs4 (arbeitstage : Nat)
    (unverzueglichErfuellt : Option Bool) : Ergebnis :=
  if arbeitstage > hoechstfristAnordnungArt22Abs4 then .nein
  else vonOption unverzueglichErfuellt

/-- Art. 22 Abs. 8: Einhaltung der Bearbeitungsfrist für Produktsicherheitsmeldungen nach
    Art. 16 VO (EU) 2022/2065 (DSA) („unverzüglich, in jedem Fall aber innerhalb von drei
    Arbeitstagen nach Eingang der Meldung“).
    * Oberhalb von 3 Arbeitstagen (`> 3`) stets `.nein`.
    * Innerhalb von `≤ 3` Arbeitstagen hängt die Konformität ehrlich an „unverzüglich“
      (`unverzueglichErfuellt : Option Bool`; bei `none` → `.offen`). -/
def meldungFristKonformArt22Abs8 (arbeitstage : Nat)
    (unverzueglichErfuellt : Option Bool) : Ergebnis :=
  if arbeitstage > hoechstfristMeldungArt22Abs8 then .nein
  else vonOption unverzueglichErfuellt

/-- Pflichten des Art. 22 GPSR für Anbieter von Online-Marktplätzen. -/
inductive MarktplatzPflichtArt22 where
  /-- Abs. 1–2: Zentrale Kontaktstellen (Behörden & Verbraucher) + Safety-Gate-Portal-Registrierung. -/
  | kontaktstellenUndSafetyGateRegistrierungAbs1_2
  /-- Abs. 3: Interne Verfahren zur Gewährleistung der Produktsicherheit. -/
  | interneVerfahrenAbs3
  /-- Abs. 4: Befolgung behördlicher Anordnungen binnen ≤ 2 Arbeitstagen. -/
  | behoerdenAnordnung2ArbeitstageAbs4
  /-- Abs. 6: Berücksichtigung regelmäßiger Safety-Gate-Meldungen für freiwillige Maßnahmen. -/
  | safetyGateBeruecksichtigungAbs6
  /-- Abs. 7: Nutzung mindestens des Safety-Gate-Portals „um … Art. 31 Abs. 3 DSA nachzukommen“. -/
  | safetyGateStichprobeArt31Abs3DSAAbs7
  /-- Abs. 8: Bearbeitung von DSA-Art.-16-Meldungen binnen ≤ 3 Arbeitstagen. -/
  | dsaArt16Meldung3ArbeitstageAbs8
  /-- Abs. 9: Schnittstellengestaltung für Art.-19-Angaben „um … Art. 31 Abs. 1–2 DSA nachzukommen“. -/
  | schnittstelleArt31Abs1_2DSAAbs9
  /-- Abs. 11: Aussetzung häufig verstoßender Unternehmer „um … Art. 23 DSA nachzukommen“. -/
  | aussetzungArt23DSAAbs11
  /-- Abs. 12: Kooperation, Rückrufinformation an betroffene Verbraucher und Unfallmeldung. -/
  | kooperationUndRueckrufInfoAbs12
deriving DecidableEq, Repr

/-- Auslegungslesart zur Cross-Act-Spannung zwischen **DSA Art. 19 & Art. 29** (KMU-Ausnahme für
    Kleinst- und Kleinunternehmen von DSA Abschnitt 3 inkl. Art. 23 sowie Abschnitt 4 Art. 30–32)
    und **GPSR Art. 22** (enthält *keine* KMU-Ausnahme, verweist aber in Abs. 7, 9 und 11 mit
    „Um … [Art. 31 / Art. 23 DSA] nachzukommen“ auf diese DSA-Pflichten):
    * `eigenstaendigeGpsrPflichtAuchFuerKMU`: Art. 22 GPSR gilt als lex specialis der
      Produktsicherheit ohne KMU-Ausnahme für sämtliche Anbieter von Online-Marktplätzen, sodass
      auch Kleinst- und Kleinunternehmen Abs. 7, 9 und 11 erfüllen müssen.
    * `akzessorischZurDsaPflicht`: Soweit Art. 22 Abs. 7, 9 und 11 ausdrücklich nur „um …
      [Art. 31 / Art. 23 DSA] nachzukommen“ konkretisieren, laufen sie für nach Art. 19/29 DSA
      freigestellte Kleinst- und Kleinunternehmen leer; die übrigen eigenständigen GPSR-Pflichten
      (Abs. 1–4, 6, 8, 12) gelten gleichwohl uneingeschränkt. -/
inductive LesartArt22KMU where
  | eigenstaendigeGpsrPflichtAuchFuerKMU
  | akzessorischZurDsaPflicht
deriving DecidableEq, Repr

/-- Gilt eine Marktplatzpflicht des Art. 22 GPSR für einen Anbieter im Sinne von
    `EuLawLean.DSA.Anbieter` (sofern es sich um einen B2C-Online-Marktplatz handelt, d. h.
    `a.stufe.istPlattform && a.fernabsatz`)? -/
def marktplatzPflichtArt22Gilt (lesartKMU : LesartArt22KMU)
    (a : EuLawLean.DSA.Anbieter) (p : MarktplatzPflichtArt22) : Bool :=
  if !(a.stufe.istPlattform && a.fernabsatz) then
    false
  else
    match p with
    | .kontaktstellenUndSafetyGateRegistrierungAbs1_2
    | .interneVerfahrenAbs3
    | .behoerdenAnordnung2ArbeitstageAbs4
    | .safetyGateBeruecksichtigungAbs6
    | .dsaArt16Meldung3ArbeitstageAbs8
    | .kooperationUndRueckrufInfoAbs12 => true
    | .safetyGateStichprobeArt31Abs3DSAAbs7
    | .schnittstelleArt31Abs1_2DSAAbs9 =>
        match lesartKMU with
        | .eigenstaendigeGpsrPflichtAuchFuerKMU => true
        | .akzessorischZurDsaPflicht =>
            EuLawLean.DSA.erfasst .wortlaut a .konformeGestaltung
    | .aussetzungArt23DSAAbs11 =>
        match lesartKMU with
        | .eigenstaendigeGpsrPflichtAuchFuerKMU => true
        | .akzessorischZurDsaPflicht =>
            EuLawLean.DSA.erfasst .wortlaut a .missbrauch

/-- Art. 22 Abs. 9 Buchst. a–d (i. V. m. ErwG 58): Entspricht die Schnittstellengestaltung des
    Online-Marktplatzes den Anforderungen?
    Beachte ErwG 58: Eine Pflicht zur eigenständigen Richtigkeitprüfung der Unternehmerangaben
    besteht nicht; entscheidend sind die Bereitstellung der Eingabefelder a–d und die Sichtbarkeit
    in der Produktliste. -/
def schnittstelleKonformArt22Abs9
    (feldHerstellerKontaktdaten : Bool)
    (feldVerantwortlichePersonDrittland : Bool)
    (feldProduktIdentifizierungInklAbbildung : Bool)
    (feldWarnhinweiseUndSicherheit : Bool)
    (angabenInProduktlisteSichtbar : Bool)
    (_inhaltlicheRichtigkeitGeprueft : Bool) : Bool :=
  feldHerstellerKontaktdaten &&
    feldVerantwortlichePersonDrittland &&
    feldProduktIdentifizierungInklAbbildung &&
    feldWarnhinweiseUndSicherheit &&
    angabenInProduktlisteSichtbar

/-- Art. 22 Abs. 5: Zulässigkeit einer erweiterten behördlichen Anordnung zur Entfernung aller
    *identischen* Inhalte für ein gefährliches Produkt (Abgrenzung zu verbotener allgemeiner
    Überwachung nach Art. 8 DSA / ErwG 56). -/
def identischeInhalteAnordnungZulaessigArt22Abs5
    (sucheAufAnordnungsAngabenBeschraenkt : Bool)
    (keineUnabhaengigeBewertungVerlangt : Bool)
    (verhaeltnismaessigMitZuverlaessigerAutomatisierung : Option Bool) : Ergebnis :=
  if !sucheAufAnordnungsAngabenBeschraenkt || !keineUnabhaengigeBewertungVerlangt then
    .nein
  else
    vonOption verhaeltnismaessigMitZuverlaessigerAutomatisierung

/-! ## Beidseitige Grenzen, Beispiele, Cross-Act-Theoreme und universelle Sätze -/

/-! ### Beidseitige Schwellenwerte für Fulfilment-Dienste & Aufbewahrungsfristen (Art. 3 Nr. 12, 9, 11, 15) -/

/-- Beidseitige Grenze bei Fulfilment-Dienstleistern (Art. 3 Nr. 12):
    * 1 Dienstleistung (nur Lagerhaltung) genügt nicht (`false`);
    * 2 Dienstleistungen (Lagerhaltung + Versand) genügen (`true`);
    * Paketzustelldienst ist trotz ≥ 2 Diensten stets ausgenommen (`false`). -/
theorem fulfilment_schwelle_beidseitig :
    istFulfilmentDienstleisterArt3Nr12 true true false true false false false = false ∧
    istFulfilmentDienstleisterArt3Nr12 true true false true false false true = true ∧
    istFulfilmentDienstleisterArt3Nr12 true true true true true true true = false := by
  decide

/-- Beidseitige Grenzen aller gesetzlichen Aufbewahrungs- und Speicherfristen:
    * Technische Unterlagen (Art. 9 Abs. 3, Art. 11 Abs. 6): `9` Jahre unzulässig, `10` Jahre zulässig;
    * Beschwerdeverzeichnis personenbezogene Daten (Art. 9 Abs. 13, Art. 11 Abs. 11): `5` Jahre
      (bei Erforderlichkeit) zulässig, `6` Jahre unbedingt unzulässig (`.nein`), ohne
      Erforderlichkeitsklärung bei `≤ 5` Jahren ehrlich `.offen`;
    * Risiko-, Unfall- und Korrekturdaten (Art. 15 Abs. 4): `9` vs. `10` Jahre;
    * Rückverfolgbarkeitsdaten Lieferkette (Art. 15 Abs. 5): `5` vs. `6` Jahre. -/
theorem aufbewahrungsfristen_beidseitig :
    technischeUnterlagenFristKonform 9 = false ∧
    technischeUnterlagenFristKonform 10 = true ∧
    beschwerdeDatenSpeicherungKonform 5 (some true) = .ja ∧
    beschwerdeDatenSpeicherungKonform 5 none = .offen ∧
    beschwerdeDatenSpeicherungKonform 6 (some true) = .nein ∧
    risikoInfoVorlageFristKonformArt15Abs4 9 = false ∧
    risikoInfoVorlageFristKonformArt15Abs4 10 = true ∧
    rueckverfolgbarkeitFristKonformArt15Abs5 5 = false ∧
    rueckverfolgbarkeitFristKonformArt15Abs5 6 = true := by
  decide

/-- Universeller Satz zur 5-Jahres-Höchstspeichergrenze (Art. 9 Abs. 13, Art. 11 Abs. 11):
    Nach Ablauf von 5 Jahren ist die Speicherung selbst bei angenommener Erforderlichkeit
    ausnahmslos unzulässig. -/
theorem beschwerdeDaten_ueber_5_jahre_immer_nein (j : Nat) (erf : Option Bool) (hj : j > 5) :
    beschwerdeDatenSpeicherungKonform j erf = .nein := by
  simp [beschwerdeDatenSpeicherungKonform, hj]

/-! ### Dreifach-Cross-Act-Vergleich „Wesentliche Änderung“ (GPSR Art. 13 ↔ CRA Art. 21–22 ↔ ProdHaftRL Art. 8 Abs. 2) -/

/-- Beispiel: Ein Einführer nimmt eine physische/digitale wesentliche Änderung an einem einzelnen
    Bauteil vor (ohne Auswirkung auf das gesamte Produkt) und stellt das Produkt auf dem Markt
    bereit. -/
def beispielLokalisierteAenderung : AenderungsLageArt13 where
  nichtUrspruenglicherHersteller := true
  unterEigenerMarkeInVerkehr := false
  aenderungVorgenommen := true
  auswirkungAufSicherheit := some true
  nichtInUrspruenglicherRisikobewertung := some true
  gefahrGeaendertNeuOderRisikoErhoeht := some true
  durchVerbraucherFuerEigenbedarf := false
  danachAufMarktBereitgestellt := true
  auswirkungAufGesamtesProdukt := some false

/-- Entsprechende Produkthaftungslage (Art. 8 Abs. 2 RL (EU) 2024/2853): wesentliche Änderung
    außerhalb der Herstellerkontrolle, aber *ohne* anschließende Bereitstellung auf dem Markt oder
    Inbetriebnahme. -/
def beispielAenderungOhneBereitstellungProdHaft : EuLawLean.Produkthaftung.HaftungskaskadeLage :=
  { beispielDirektversandProdHaft with
    aenderungWesentlich := some true
    aenderungAusserhalbHerstellerkontrolle := true
    nachAenderungBereitgestelltOderInBetrieb := false }

/-- Dreifach-Cross-Act-Theorem zur „wesentlichen Änderung“ (GPSR Art. 13 Abs. 2–3 i. V. m. Art. 2
    Abs. 1 und ErwG 35 vs. CRA Art. 21–22 vs. ProdHaftRL Art. 8 Abs. 2):
    1. **Einführer/Händler bei lokalisierter Änderung (und Sprachfassungsbefund `GP-N1`):** Nach
       **GPSR Art. 13 Abs. 2** (konsistent ausgelegt mit **ErwG 35**, da DE Art. 13 Abs. 2 im
       Unterschied zu EN/FR die Sicherheitsauswirkung in den Vordersatz verschiebt und kein
       Abgrenzungskriterium zwischen Teil und gesamtem Produkt nennt) **unterliegt** der Ändernde
       den **Herstellerpflichten** nach Art. 9 nur für den *betroffenen Teil* (`.nurBetroffenerTeil`),
       erst bei Auswirkung auf das Produkt als Ganzes für das *gesamte Produkt* (`.gesamtesProdukt`,
       bei Unklarheit `.offen`). Demgegenüber **unterliegt** derselbe Einführer nach **CRA Art. 21**
       (`EuLawLean.CRA.herstellerfiktion`) bei wesentlicher Änderung für das *gesamte Produkt*
       (`.gesamtesProdukt`) den Herstellerpflichten.
    2. **Verbraucher-Eigenbedarf (Art. 13 Abs. 3 Buchst. c GPSR):** Änderungen durch oder im Auftrag
       von Verbrauchern für deren Eigenbedarf begründen unter GPSR niemals eine wesentliche Änderung
       (`.keineFiktion`).
    3. **Fehlende Bereitstellung auf dem Markt:** Sowohl nach **ProdHaftRL Art. 8 Abs. 2**
       (`EuLawLean.Produkthaftung.akteurHaftbarArt8 .wesentlichVeraendernder` = `.nein`) als auch
       nach **GPSR Art. 13 Abs. 2 i. V. m. Art. 2 Abs. 1** (`.keineFiktion`) scheidet eine
       Herstellerstellung ohne anschließende Bereitstellung auf dem Markt aus. -/
theorem cross_act_wesentliche_aenderung_gpsr_cra_pld :
    herstellerfiktionArt13 beispielLokalisierteAenderung =
      .nurBetroffenerTeil ∧
    herstellerfiktionArt13
      { beispielLokalisierteAenderung with auswirkungAufGesamtesProdukt := some true } =
      .gesamtesProdukt ∧
    herstellerfiktionArt13
      { beispielLokalisierteAenderung with auswirkungAufGesamtesProdukt := none } =
      .offen ∧
    EuLawLean.CRA.herstellerfiktion .systematischMitBereitstellung .einfuehrer
      false true true false = .gesamtesProdukt ∧
    herstellerfiktionArt13
      { beispielLokalisierteAenderung with durchVerbraucherFuerEigenbedarf := true } =
      .keineFiktion ∧
    EuLawLean.Produkthaftung.akteurHaftbarArt8 .wesentlichVeraendernder
      beispielAenderungOhneBereitstellungProdHaft = .nein ∧
    herstellerfiktionArt13
      { beispielLokalisierteAenderung with danachAufMarktBereitgestellt := false } =
      .keineFiktion := by
  decide

/-! ### Beidseitige Fristgrenzen Art. 22 Abs. 4 (2 Arbeitstage) und Art. 22 Abs. 8 (3 Arbeitstage) -/

/-- Beidseitige Grenze zu Art. 22 Abs. 4 (behördliche Anordnungen: `2` vs. `3` Arbeitstage) und
    Art. 22 Abs. 8 (DSA-Art.-16-Meldungen: `3` vs. `4` Arbeitstage), einschließlich ehrlicher
    Abbildung des unbestimmten Merkmals „unverzüglich“ (`none` → `.offen`). -/
theorem art22_fristen_beidseitig :
    anordnungFristKonformArt22Abs4 2 (some true) = .ja ∧
    anordnungFristKonformArt22Abs4 2 none = .offen ∧
    anordnungFristKonformArt22Abs4 3 (some true) = .nein ∧
    anordnungFristKonformArt22Abs4 3 none = .nein ∧
    meldungFristKonformArt22Abs8 3 (some true) = .ja ∧
    meldungFristKonformArt22Abs8 3 none = .offen ∧
    meldungFristKonformArt22Abs8 4 (some true) = .nein ∧
    meldungFristKonformArt22Abs8 4 none = .nein := by
  decide

/-- Universeller Satz: Überschreitung von 2 Arbeitstagen (Art. 22 Abs. 4) bzw. 3 Arbeitstagen
    (Art. 22 Abs. 8) führt unabhängig von jeder Unverzüglichkeitswertung stets zu `.nein`. -/
theorem art22_fristueberschreitung_immer_nein (t : Nat) (u : Option Bool) :
    (t > 2 → anordnungFristKonformArt22Abs4 t u = .nein) ∧
    (t > 3 → meldungFristKonformArt22Abs8 t u = .nein) := by
  constructor
  · intro ht; simp [anordnungFristKonformArt22Abs4, hoechstfristAnordnungArt22Abs4, ht]
  · intro ht; simp [meldungFristKonformArt22Abs8, hoechstfristMeldungArt22Abs8, ht]

/-- Strukturelle Abbildungsprüfung (kein eigenständiger Rechtsbefund i. S. v. `BEFUNDE.md`):
    Verifiziert per `rfl`, dass der Parameter `_inhaltlicheRichtigkeitGeprueft` in
    `schnittstelleKonformArt22Abs9` entsprechend Art. 22 Abs. 9 i. V. m. ErwG 58 bewusst
    unberücksichtigt bleibt. -/
theorem art22_abs9_keine_richtigkeitspruefpflicht (a b c d e : Bool) :
    schnittstelleKonformArt22Abs9 a b c d e true =
    schnittstelleKonformArt22Abs9 a b c d e false := by
  rfl

/-! ### Cross-Act-Theoreme GPSR Art. 22 ↔ DSA (KMU-Asymmetrie, Art. 6–8 & Art. 16 Abs. 3 DSA) -/

/-- Kleinst- oder Kleinunternehmen als B2C-Online-Marktplatz (keine sehr große Online-Plattform). -/
def beispielKmuOnlineMarktplatz : EuLawLean.DSA.Anbieter where
  stufe := .plattform
  fernabsatz := true
  kmu := .kleinOderKleinst
  niederlassungInUnion := true

/-- Cross-Act-Theorem GPSR Art. 22 ↔ DSA Art. 19 und Art. 29 (`EuLawLean.DSA.erfasst`):
    Ein als Kleinst- oder Kleinunternehmen betriebener B2C-Online-Marktplatz (keine VLOP) ist im
    **DSA** von Art. 23 (`missbrauch`), Art. 30 (`nachverfolgbarkeit`), Art. 31
    (`konformeGestaltung`) und Art. 32 (`verbraucherinformation`) vollständig freigestellt
    (`false`).
    In der **GPSR (Art. 22)** fehlt jede KMU-Ausnahme:
    * Eigenständige GPSR-Pflichten (Kontaktstellen/Safety-Gate-Registrierung Abs. 1–2,
      2-Arbeitstage-Anordnungen Abs. 4, 3-Arbeitstage-Meldungsbearbeitung Abs. 8, Kooperation
      Abs. 12) binden den KMU-Marktplatz in **beiden** Lesarten (`true`).
    * Für die ausdrücklich an DSA Art. 31 / Art. 23 anknüpfenden Pflichten (Abs. 7, 9, 11)
      divergieren die beiden Lesarten (`eigenstaendigeGpsrPflichtAuchFuerKMU` = `true` vs.
      `akzessorischZurDsaPflicht` = `false`). -/
theorem cross_act_gpsr_art22_vs_dsa_kmu_asymmetrie :
    EuLawLean.DSA.erfasst .wortlaut beispielKmuOnlineMarktplatz .konformeGestaltung = false ∧
    EuLawLean.DSA.erfasst .wortlaut beispielKmuOnlineMarktplatz .missbrauch = false ∧
    EuLawLean.DSA.erfasst .wortlaut beispielKmuOnlineMarktplatz .nachverfolgbarkeit = false ∧
    marktplatzPflichtArt22Gilt .akzessorischZurDsaPflicht beispielKmuOnlineMarktplatz
      .behoerdenAnordnung2ArbeitstageAbs4 = true ∧
    marktplatzPflichtArt22Gilt .akzessorischZurDsaPflicht beispielKmuOnlineMarktplatz
      .dsaArt16Meldung3ArbeitstageAbs8 = true ∧
    marktplatzPflichtArt22Gilt .eigenstaendigeGpsrPflichtAuchFuerKMU beispielKmuOnlineMarktplatz
      .schnittstelleArt31Abs1_2DSAAbs9 = true ∧
    marktplatzPflichtArt22Gilt .akzessorischZurDsaPflicht beispielKmuOnlineMarktplatz
      .schnittstelleArt31Abs1_2DSAAbs9 = false ∧
    marktplatzPflichtArt22Gilt .eigenstaendigeGpsrPflichtAuchFuerKMU beispielKmuOnlineMarktplatz
      .aussetzungArt23DSAAbs11 = true ∧
    marktplatzPflichtArt22Gilt .akzessorischZurDsaPflicht beispielKmuOnlineMarktplatz
      .aussetzungArt23DSAAbs11 = false := by
  decide

/-- Cross-Act-Theorem GPSR Art. 22 Abs. 5, 6, 8 ↔ DSA Art. 6, 7, 8 und Art. 16 Abs. 3:
    1. Freiwillige Safety-Gate-Prüfungen nach GPSR Art. 22 Abs. 6 lassen das DSA-Hostingprivileg
       unberührt (`EuLawLean.DSA.art7_hosting`).
    2. Allgemeine Überwachungspflichten bleiben nach Art. 8 DSA (ErwG 56 GPSR) ausgeschlossen,
       während eine auf Anordnungsangaben beschränkte Identitätsanordnung nach Art. 22 Abs. 5
       zulässig sein kann.
    3. Zwei eigenständige, getrennt zu prüfende Konjunkte nach einer Art.-16-DSA-Meldung über ein
       gefährliches Produkt: (a) Eine Bearbeitung erst nach Ablauf von 3 Arbeitstagen verletzt
       zwingend die starre GPSR-Höchstfrist des Art. 22 Abs. 8 (`.nein`), und (b) unabhängig davon
       entfällt das DSA-Hostingprivileg nach Art. 6 Abs. 1 Buchst. b i. V. m. Art. 16 Abs. 3 DSA
       (`EuLawLean.DSA.nachMeldung`), wenn der Anbieter nach der durch eine klare Meldung
       vermittelten Kenntnis nicht zügig tätig wird (das Überschreiten von Tag 3 nach GPSR löst
       den DSA-Privilegienverlust nicht automatisch aus). -/
theorem cross_act_gpsr_art22_vs_dsa_haftung_und_ueberwachung
    (h : EuLawLean.DSA.Hosting) (a : EuLawLean.DSA.Anspruch) :
    EuLawLean.DSA.haftungsausschlussArt6 { h with freiwilligeUntersuchungen := true } a =
      EuLawLean.DSA.haftungsausschlussArt6 { h with freiwilligeUntersuchungen := false } a ∧
    EuLawLean.DSA.art8Zulaessig .allgemein = .nein ∧
    identischeInhalteAnordnungZulaessigArt22Abs5 true true (some true) = .ja ∧
    identischeInhalteAnordnungZulaessigArt22Abs5 true false (some true) = .nein ∧
    meldungFristKonformArt22Abs8 4 (some true) = .nein ∧
    EuLawLean.DSA.haftungsausschlussArt6
      (EuLawLean.DSA.nachMeldung EuLawLean.DSA.ahnungslos EuLawLean.DSA.klareMeldung)
      EuLawLean.DSA.schadenersatz = .nein := by
  refine ⟨EuLawLean.DSA.art7_hosting h a, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

/-- Fernabsatz (Art. 19): Bei einem in der Union niedergelassenen Hersteller ist Buchst. b
    entbehrlich; bei einem Drittlandshersteller macht das Fehlen der verantwortlichen Person das
    Angebot zwingend unzulässig. -/
theorem fernabsatz_art19_drittland_verantwortlichePerson :
    fernabsatzAngebotKonformArt19 ⟨true, true, false, true, false, false⟩ = true ∧
    fernabsatzAngebotKonformArt19 ⟨true, false, false, true, false, false⟩ = false ∧
    fernabsatzAngebotKonformArt19 ⟨true, false, true, true, true, true⟩ = true := by
  decide

end EuLawLean.GPSR
