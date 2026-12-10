import EuLawLean.CRA.GeltungUndFOSS

/-!
# Cyber Resilience Act (CRA): Hersteller-, Melde-, Lieferketten- und Verwalterpflichten (Art. 13–24 und Anhang I Teil II VO (EU) 2024/2847)

Rechtsakt: Verordnung (EU) 2024/2847 (Cyberresilienz-Verordnung / CRA), konsolidierte Fassung vom
20. 11. 2024 inkl. der Berichtigungen ABl. L 90555/2025, ABl. L 90828/2025 und ABl. L 90667/2026
(CELEX `02024R2847-20241120`; Erwägungsgründe aus der Amtsblatt-Erstfassung `32024R2847`).

Modelliert:
* **Art. 13 Abs. 1, 5, 6, 8, 9, 10, 12, 13, 18, 19, 21, 23 sowie Anhang I Teil II Nr. 1, 2, 5, 8**:
  Herstellerpflichten im Lebenszyklus, insbesondere:
  - Unterstützungszeitraum nach Art. 13 Abs. 8: mindestens 5 Jahre (60 Monate), es sei denn, das
    Produkt ist voraussichtlich weniger als 5 Jahre im Betrieb (dann entspricht der
    Unterstützungszeitraum der voraussichtlichen Nutzungsdauer), vorbehaltlich eines delegierten
    Mindestunterstützungszeitraums nach Abs. 8 UAbs. 4;
  - kostenlose Sicherheitsaktualisierungen (Anhang I Teil II Nr. 8; Abweichung ausschließlich bei
    maßgeschneidertem Produkt für gewerblichen Nutzer mit ausdrücklicher Vereinbarung, ErwG 64)
    und Verfügbarkeit jeder Sicherheitsaktualisierung für `max(10 Jahre, Rest-Unterstützungszeitraum)`
    (Art. 13 Abs. 9);
  - Versionsbeschränkung nach wesentlicher Änderung (Art. 13 Abs. 10) nur bei kostenlosem Zugang
    und ohne zusätzliche Kosten für Hardware- oder Software-Umgebungsanpassung;
  - Aufbewahrung der technischen Dokumentation und EU-Konformitätserklärung für
    `max(10 Jahre, Unterstützungszeitraum)` (Art. 13 Abs. 13) sowie Bereitstellung der
    Nutzerinformationen nach Anhang II für denselben Zeitraum (Art. 13 Abs. 18);
  - Schwachstellenmanagement (Sorgfaltspflicht bei Dritt- und FOSS-Komponenten nach Abs. 5,
    Meldung an Komponenten-Maintainer nach Abs. 6, SBOM und koordinierte Offenlegung nach Anhang I
    Teil II Nr. 1 und 5).
* **Art. 14 Abs. 1–8, Art. 15 Abs. 1–2 und 5, Art. 16 Abs. 1–2, Art. 17 Abs. 4**:
  Zweigleisige Meldepflichten für aktiv ausgenutzte Schwachstellen (Abs. 1–2) und schwerwiegende
  Sicherheitsvorfälle mit Auswirkungen auf die Produktsicherheit (Abs. 3–5):
  - 24-Stunden-Frühwarnung (Abs. 2 Buchst. a / Abs. 4 Buchst. a);
  - 72-Stunden-Meldung (Abs. 2 Buchst. b / Abs. 4 Buchst. b);
  - Abschlussbericht nach 14 Tagen **ab Verfügbarkeit einer Korrektur- oder Risikominderungsmaßnahme**
    bei aktiv ausgenutzten Schwachstellen (Abs. 2 Buchst. c — kein Fristbeginn vor Verfügbarkeit
    einer Maßnahme!) gegenüber **1 Monat nach Übermittlung der 72-Stunden-Meldung** bei
    schwerwiegenden Sicherheitsvorfällen (Abs. 4 Buchst. c — fester Fristlauf unabhängig von
    einer Behebung!);
  - CSIRT-Zuständigkeitskaskade (Abs. 7), Nutzerinformation mit subsidiärem CSIRT-Eingriff (Abs. 8),
    Aufschub der Weiterverbreitung nach Art. 16 Abs. 2 (einschließlich des redaktionellen
    Fehlverweises in Art. 16 Abs. 2 UAbs. 2 auf „Artikel 14 Absatz 2 Buchstabe a“ statt
    Buchstabe b), Haftungsprivileg des Art. 17 Abs. 4 sowie Abgrenzung und mögliche
    Doppelmeldepflicht zur NIS-2-Richtlinie (RL (EU) 2022/2555).
* **Art. 18–22 und Art. 24**:
  Pflichten der Bevollmächtigten (Art. 18 inkl. Mandatssperre des Abs. 2), der Einführer (Art. 19)
  und der Händler (Art. 20), Herstellerfiktion bei Eigenmarke oder wesentlicher Änderung mit
  expliziter Modellierung der **Asymmetrie zwischen Art. 21 und Art. 22** (volle Produktpflicht vs.
  Teilbeschränkung auf den geänderten Produktteil nach Art. 22 Abs. 2; Bereitstellungserfordernis)
  sowie das abgespeckte Pflichtenregime für **Verwalter quelloffener Software** nach Art. 24 Abs. 1–3
  (Cybersicherheitsstrategie, Behördenkooperation, bedingte Art.-14-Meldepflicht, jedoch keine
  Art.-13-Pflichten).

Lesarten:
* `LesartArt16SensibilitaetsVerweis` zum redaktionellen Fehlverweis in Art. 16 Abs. 2 UAbs. 2
  („angesichts des vom Hersteller gemäß Artikel 14 Absatz 2 Buchstabe a … angegebenen Grades der
  Sensibilität“ — tatsächlich steht die Sensibilitätsangabe nur in Art. 14 Abs. 2 Buchst. b und
  Abs. 4 Buchst. b): `wortlautArt16Abs2` nimmt die Bezugnahme auf Buchst. a wörtlich,
  `korrigiertAufBuchstB` liest den Verweis als Redaktionsversehen für Buchst. b.
* `LesartArt21Bereitstellung` zur Frage, ob die Herstellerfiktion für Einführer und Händler bei
  wesentlicher Änderung (Art. 21) abweichend von Art. 22 Abs. 1 auch ohne erneute Bereitstellung
  auf dem Markt eingreift: `wortlautOhneBereitstellung` folgt dem Wortlaut des Art. 21,
  `systematischMitBereitstellung` verlangt wie in Art. 22 Abs. 1 eine Bereitstellung auf dem Markt.

Nicht modelliert:
* Einzelne technische Dokumentationsinhalte des Anhangs VII und Nutzerinformationspunkte des
  Anhangs II sowie Durchführungsrechtsakte zum SBOM-Format (Art. 13 Abs. 24) und zu Meldeformaten
  (Art. 14 Abs. 10).
* Kalendertagsgenaue Monatslängen (28 bis 31 Tage): die 1-Monats-Frist des Art. 14 Abs. 4 Buchst. c
  wird exakt als Paar `(volleMonate, ueberschussTage)` modelliert (`(1, 0)` fristgerecht,
  `(1, 1)` verspätet).
* Ausfüllung unbestimmter Begriffe („unverzüglich“, „angemessene Erwartungen der Nutzer“,
  „verlässliche Nachweise“, „erhebliches Cybersicherheitsrisiko“, „wesentliche Änderung“): sie
  werden als Parameter übergeben und liefern bei fehlender Klärung ehrlich `Ergebnis.offen`.
-/

namespace EuLawLean.CRA

open EuLawLean

/-! ## Wörtliche Zitate (`02024R2847-20241120`, Erwägungsgründe aus `32024R2847`) -/

def art13_5 : Zitat := zitat "02024R2847-20241120" "Art. 13 Abs. 5"
  "Für die Zwecke der Erfüllung der in Absatz 1 festgelegten Pflicht lassen die Hersteller die \
  gebotene Sorgfalt walten, wenn sie von Dritten bezogene Komponenten in ihre Produkte mit \
  digitalen Elementen integrieren, sodass solche Komponenten die Cybersicherheit des Produkts mit \
  digitalen Elementen nicht beeinträchtigen, auch nicht bei der Integration von freier und \
  quelloffener Software, die nicht im Rahmen einer Geschäftstätigkeit auf dem Markt bereitgestellt \
  wurde."

def art13_6_satz1 : Zitat := zitat "02024R2847-20241120" "Art. 13 Abs. 6 Satz 1"
  "Sobald der Hersteller eine Schwachstelle in einer in das Produkt mit digitalen Elementen \
  integrierten Komponente, einschließlich einer quelloffenen Komponente, feststellt, meldet er die \
  Schwachstelle der Person oder Einrichtung, die diese Komponente herstellt oder wartet, und \
  behandelt und behebt die Schwachstelle gemäß den in Anhang I Teil II festgelegten Anforderungen \
  an die Behandlung von Schwachstellen."

def art13_8_uabs3 : Zitat := zitat "02024R2847-20241120" "Art. 13 Abs. 8 UAbs. 3"
  "Unbeschadet Unterabsatz 2 beträgt der Unterstützungszeitraum mindestens fünf Jahre. Wird davon \
  ausgegangen, dass das Produkt mit digitalen Elementen weniger als fünf Jahre im Betrieb ist, \
  muss der Unterstützungszeitraum der voraussichtlichen Nutzungsdauer entsprechen."

def art13_8_uabs4 : Zitat := zitat "02024R2847-20241120" "Art. 13 Abs. 8 UAbs. 4"
  "Unter Berücksichtigung der ADCO-Empfehlungen gemäß Artikel 52 Absatz 16 kann die Kommission \
  gemäß Artikel 61 delegierte Rechtsakte erlassen, um diese Verordnung durch die Festlegung des \
  Mindestunterstützungszeitraums für bestimmte Produktkategorien zu ergänzen, wenn die \
  Marktüberwachungsdaten auf unangemessene Unterstützungszeiträume hindeuten."

def art13_9 : Zitat := zitat "02024R2847-20241120" "Art. 13 Abs. 9"
  "Die Hersteller gewährleisten, dass jede Sicherheitsaktualisierung gemäß Anhang I Teil II Nummer \
  8, die den Nutzern während des Unterstützungszeitraums zur Verfügung gestellt wurde, nach ihrer \
  Bereitstellung für mindestens zehn Jahre oder für die verbleibende Dauer des \
  Unterstützungszeitraums, je nachdem, welcher Zeitraum länger ist, verfügbar bleibt."

def art13_10 : Zitat := zitat "02024R2847-20241120" "Art. 13 Abs. 10"
  "Hat ein Hersteller nachfolgende wesentlich geänderte Versionen eines Softwareprodukts in den \
  Verkehr gebracht, so kann er die Sicherstellung der Einhaltung der in Anhang I Teil II Nummer 2 \
  festgelegten grundlegenden Cybersicherheitsanforderung auf die Version beschränken, die der \
  Hersteller zuletzt in den Verkehr gebracht hat, sofern die Nutzer der zuvor in den Verkehr \
  gebrachten Version kostenlos Zugang zu der zuletzt in den Verkehr gebrachten Version haben und \
  ihnen keine zusätzlichen Kosten für die Anpassung der Hardware- und Softwareumgebung entstehen, \
  in der sie die Originalversion dieses Produkts verwenden."

def art13_12_uabs2 : Zitat := zitat "02024R2847-20241120" "Art. 13 Abs. 12 UAbs. 2"
  "Sie führen die gewählten Konformitätsbewertungsverfahren gemäß Artikel 32 durch oder lassen sie \
  durchführen."

def art13_13 : Zitat := zitat "02024R2847-20241120" "Art. 13 Abs. 13"
  "Die Hersteller bewahren die technische Dokumentation und die EU-Konformitätserklärung nach dem \
  Inverkehrbringen des Produkts mit digitalen Elementen mindestens zehn Jahre lang oder für die \
  Dauer des Unterstützungszeitraums, je nachdem, welcher Zeitraum länger ist, für die \
  Marktüberwachungsbehörden auf."

def anhangI_teilII_2 : Zitat := zitat "02024R2847-20241120" "Anhang I Teil II Nr. 2"
  "im Hinblick auf die Risiken im Zusammenhang mit den Produkten mit digitalen Elementen \
  unverzüglich Schwachstellen behandeln und beheben, unter anderem durch Bereitstellung von \
  Sicherheitsaktualisierungen; soweit technisch machbar, müssen neue Sicherheitsaktualisierungen \
  getrennt von den Funktionsaktualisierungen bereitgestellt werden;"

def anhangI_teilII_8 : Zitat := zitat "02024R2847-20241120" "Anhang I Teil II Nr. 8"
  "dafür sorgen, dass Sicherheitsaktualisierungen, die zur Bewältigung festgestellter \
  Sicherheitsprobleme zur Verfügung stehen, unverzüglich und — sofern zwischen dem Hersteller und \
  dem gewerblichen Nutzer in Bezug auf ein maßgeschneidertes Produkt mit digitalen Elementen \
  nichts anderes vereinbart wurde — kostenlos verbreitet werden, zusammen mit Hinweisen und \
  einschlägigen Informationen, auch über zu treffende mögliche Maßnahmen."

def art14_1 : Zitat := zitat "02024R2847-20241120" "Art. 14 Abs. 1"
  "Ein Hersteller meldet jede aktiv ausgenutzte Schwachstelle, die in dem Produkt mit digitalen \
  Elementen enthalten ist und von der er Kenntnis erlangt, gleichzeitig dem gemäß Absatz 7 als \
  Koordinator benannten CSIRT und der ENISA. Der Hersteller meldet diese aktiv ausgenutzte \
  Schwachstelle über die gemäß Artikel 16 eingerichtete einheitliche Meldeplattform."

def art14_2_a : Zitat := zitat "02024R2847-20241120" "Art. 14 Abs. 2 Buchst. a"
  "unverzüglich, in jedem Fall aber innerhalb von 24 Stunden, nachdem der Hersteller davon Kenntnis \
  erlangt hat, eine Frühwarnung über eine aktiv ausgenutzte Schwachstelle unter Angabe der \
  Mitgliedstaaten, in deren Hoheitsgebiet das Produkt mit digitalen Elementen des Herstellers \
  seiner Kenntnis nach bereitgestellt wurde;"

def art14_2_b : Zitat := zitat "02024R2847-20241120" "Art. 14 Abs. 2 Buchst. b"
  "sofern die einschlägigen Informationen nicht bereits vorgelegt wurden, unverzüglich, in jedem \
  Fall aber innerhalb von 72 Stunden, nachdem der Hersteller Kenntnis von der aktiv ausgenutzten \
  Schwachstelle erlangt hat, eine Meldung von Schwachstellen, die allgemeine Informationen, soweit \
  verfügbar, über das betreffende Produkt mit digitalen Elementen, über die allgemeine Art der \
  Ausnutzung und der betreffenden Schwachstelle sowie über alle ergriffenen Korrektur- oder \
  Risikominderungsmaßnahmen sowie Korrektur- oder Abhilfemaßnahmen, die Nutzer ergreifen können, \
  enthält und in der gegebenenfalls auch angegeben wird, als wie sensibel der Hersteller die \
  gemeldeten Informationen ansieht;"

def art14_2_c : Zitat := zitat "02024R2847-20241120" "Art. 14 Abs. 2 Buchst. c"
  "sofern die einschlägigen Informationen nicht bereits vorgelegt wurden, spätestens 14 Tage, \
  nachdem eine Korrektur- oder Risikominderungsmaßnahme zur Verfügung steht, einen \
  Abschlussbericht, der mindestens Folgendes enthält: i) eine Beschreibung der Schwachstelle, \
  einschließlich ihres Schweregrads und ihrer Auswirkungen, ii) falls verfügbar, Informationen über \
  jeden böswilligen Akteur, der die Schwachstelle ausgenutzt hat oder ausnutzt, iii) Informationen \
  über die Sicherheitsaktualisierung oder andere Korrekturmaßnahmen, die zur Behebung der \
  Schwachstelle zur Verfügung gestellt wurden."

def art14_3 : Zitat := zitat "02024R2847-20241120" "Art. 14 Abs. 3"
  "Ein Hersteller meldet jeden schwerwiegenden Sicherheitsvorfall, der sich auf die Sicherheit des \
  Produkts mit digitalen Elementen auswirkt und von der er Kenntnis erlangt, gleichzeitig dem \
  gemäß Absatz 7 als Koordinator benannten CSIRT und der ENISA. Der Hersteller meldet diesen \
  Sicherheitsvorfall über die gemäß Artikel 16 eingerichtete einheitliche Meldeplattform."

def art14_4_a : Zitat := zitat "02024R2847-20241120" "Art. 14 Abs. 4 Buchst. a"
  "unverzüglich und in jedem Fall innerhalb von 24 Stunden, nachdem der Hersteller davon Kenntnis \
  erlangt hat, eine Frühwarnung über einen schwerwiegenden Sicherheitsvorfall, der sich auf die \
  Sicherheit des Produkts mit digitalen Elementen auswirkt, wobei zumindest anzugeben ist, ob der \
  Verdacht besteht, dass der Sicherheitsvorfall auf rechtswidrige oder böswillige Handlungen \
  zurückzuführen ist, wobei gegebenenfalls auch die Mitgliedstaaten anzugeben sind, in deren \
  Hoheitsgebiet das Produkt mit digitalen Elementen des Herstellers seiner Kenntnis nach \
  bereitgestellt wurde;"

def art14_4_b : Zitat := zitat "02024R2847-20241120" "Art. 14 Abs. 4 Buchst. b"
  "sofern die einschlägigen Informationen nicht bereits übermittelt wurden, unverzüglich, in jedem \
  Fall aber innerhalb von 72 Stunden, nachdem der Hersteller von dem Sicherheitsvorfall Kenntnis \
  erlangt hat, eine Meldung des Sicherheitsvorfalls, die allgemeine Informationen, soweit \
  verfügbar, über die Art des Sicherheitsvorfalls, eine erste Bewertung des Sicherheitsvorfalls \
  sowie ergriffene Korrektur- oder Risikominderungsmaßnahmen und Korrektur- oder Abhilfemaßnahmen, \
  die Nutzer ergreifen können, enthält und in der gegebenenfalls auch angegeben wird, als wie \
  sensibel der Hersteller die gemeldeten Informationen ansieht;"

def art14_4_c : Zitat := zitat "02024R2847-20241120" "Art. 14 Abs. 4 Buchst. c"
  "sofern die einschlägigen Informationen nicht bereits übermittelt wurden, innerhalb eines Monats \
  nach Übermittlung der Meldung des Sicherheitsvorfalls gemäß Buchstabe b einen Abschlussbericht, \
  der mindestens Folgendes enthält: i) eine ausführliche Beschreibung des Sicherheitsvorfalls, \
  einschließlich seines Schweregrads und seiner Auswirkungen; ii) Angaben zur Art der Bedrohung \
  bzw. zugrunde liegenden Ursache, die wahrscheinlich den Sicherheitsvorfall ausgelöst hat; iii) \
  Angaben zu den getroffenen und laufenden Abhilfemaßnahmen."

def art14_5 : Zitat := zitat "02024R2847-20241120" "Art. 14 Abs. 5"
  "Für die Zwecke von Absatz 3 gilt ein Sicherheitsvorfall, der Auswirkungen auf die Sicherheit \
  des Produkts mit digitalen Elementen hat, als schwerwiegend, wenn a) er sich negativ auf die \
  Fähigkeit eines Produkts mit digitalen Elementen auswirkt oder auswirken kann, die \
  Verfügbarkeit, Authentizität, Integrität oder Vertraulichkeit von sensiblen oder wichtigen Daten \
  oder Funktionen zu schützen, oder b) er zur Einführung oder Ausführung eines böswilligen Codes \
  in einem Produkt mit digitalen Elementen oder im Netzwerk und Informationssystem eines Nutzers \
  des Produkts mit digitalen Elementen geführt hat oder dazu führen kann."

def art14_7_uabs2 : Zitat := zitat "02024R2847-20241120" "Art. 14 Abs. 7 UAbs. 2"
  "Für die Zwecke dieser Verordnung wird davon ausgegangen, dass ein Hersteller seine \
  Hauptniederlassung in der Union in dem Mitgliedstaat hat, in dem die Entscheidungen im \
  Zusammenhang mit der Cybersicherheit seiner Produkte mit digitalen Elementen überwiegend \
  getroffen werden. Kann ein solcher Mitgliedstaat nicht bestimmt werden, so gilt als \
  Mitgliedstaat der Hauptniederlassung der Mitgliedstaat, in dem der betreffende Hersteller die \
  Niederlassung mit der höchsten Beschäftigtenzahl in der Union hat."

def art14_8 : Zitat := zitat "02024R2847-20241120" "Art. 14 Abs. 8"
  "Nachdem der Hersteller Kenntnis von einer aktiv ausgenutzten Schwachstelle oder einem \
  schwerwiegenden Sicherheitsvorfall, der sich auf die Sicherheit des Produkts mit digitalen \
  Elementen auswirkt, erlangt hat, informiert er die betroffenen Nutzer des Produkts mit digitalen \
  Elementen und gegebenenfalls alle Nutzer über diese Schwachstelle oder diesen schwerwiegenden \
  Sicherheitsvorfall und erforderlichenfalls über jegliche Risikominderungsmaßnahmen und \
  Korrekturmaßnahmen, die die Nutzer ergreifen können, um die Auswirkungen dieser Schwachstellen \
  oder Sicherheitsvorfälle zu mindern, gegebenenfalls in einem strukturierten, maschinenlesbaren \
  Format, das leicht automatisch zu verarbeiten ist. Versäumt es der Hersteller, die Nutzer des \
  Produkts mit digitalen Elementen rechtzeitig zu informieren, können die als Koordinatoren \
  benannten CSIRTs diese Informationen den Nutzern zur Verfügung stellen, wenn sie dies für \
  verhältnismäßig und erforderlich halten, um die Auswirkungen dieser Schwachstellen oder \
  Sicherheitsvorfälle zu verhindern oder abzumildern."

def art16_2_uabs2_satz1 : Zitat := zitat "02024R2847-20241120" "Art. 16 Abs. 2 UAbs. 2 Satz 1"
  "Unter außergewöhnlichen Umständen und insbesondere auf Antrag des Herstellers und angesichts \
  des vom Hersteller gemäß Artikel 14 Absatz 2 Buchstabe a der vorliegenden Verordnung angegebenen \
  Grades der Sensibilität der gemeldeten Informationen kann die Verbreitung der Meldung aus \
  berechtigten Gründen im Zusammenhang mit der Cybersicherheit so lange, wie unbedingt \
  erforderlich, hinausgeschoben werden, auch wenn eine Schwachstelle einem koordinierten Verfahren \
  zur Offenlegung von Schwachstellen gemäß Artikel 12 Absatz 1 der Richtlinie (EU) 2022/2555 \
  unterliegt."

def art17_4 : Zitat := zitat "02024R2847-20241120" "Art. 17 Abs. 4"
  "Die bloße Meldung gemäß Artikel 14 Absätze 1 und 3 und Artikel 15 Absätze 1 und 2 begründet \
  keine höhere Haftung der meldenden natürlichen oder juristischen Person."

def art18_2 : Zitat := zitat "02024R2847-20241120" "Art. 18 Abs. 2"
  "Die in Artikel 13 Absatz 1 bis Absatz 11, Artikel 13 Absatz 12 Unterabsatz 1 und Artikel 13 \
  Absatz 14 festgelegten Pflichten sind nicht Teil des Auftrags des Bevollmächtigten."

def art19_1 : Zitat := zitat "02024R2847-20241120" "Art. 19 Abs. 1"
  "Die Einführer bringen nur Produkte mit digitalen Elementen in den Verkehr, die den \
  grundlegenden Cybersicherheitsanforderungen in Anhang I Teil I genügen und bei denen die vom \
  Hersteller festgelegten Verfahren den grundlegenden Cybersicherheitsanforderungen in Anhang I \
  Teil II genügen."

def art19_6 : Zitat := zitat "02024R2847-20241120" "Art. 19 Abs. 6"
  "Die Einführer halten ab dem Inverkehrbringen des Produkts mit digitalen Elementen mindestens \
  zehn Jahre lang oder für den Unterstützungszeitraum, je nachdem, welcher Zeitraum länger ist, \
  ein Exemplar der EU-Konformitätserklärung für die Marktüberwachungsbehörden bereit und sorgen \
  dafür, dass sie diesen die technische Dokumentation auf Verlangen vorlegen können."

def art20_2 : Zitat := zitat "02024R2847-20241120" "Art. 20 Abs. 2"
  "Bevor sie ein Produkt mit digitalen Elementen auf dem Markt bereitstellen, überprüfen die \
  Händler, ob a) das Produkt mit digitalen Elementen mit der CE-Kennzeichnung versehen ist; b) der \
  Hersteller und der Einführer die Anforderungen nach Artikel 13 Absätze 15, 16, 18, 19 und 20 \
  sowie Artikel 19 Absatz 4 erfüllt haben und dem Händler alle erforderlichen Dokumente zur \
  Verfügung gestellt haben."

def art21_herstellerfiktion : Zitat := zitat "02024R2847-20241120" "Art. 21"
  "Ein Einführer oder Händler gilt für die Zwecke dieser Verordnung als Hersteller und unterliegt \
  den in den Artikeln 13 und 14 genannten Pflichten, wenn dieser Einführer oder Händler ein \
  Produkt mit digitalen Elementen unter seinem eigenen Namen oder seiner eigenen Marke in den \
  Verkehr bringt oder eine wesentliche Änderung an einem bereits in den Verkehr gebrachten \
  Produkt mit digitalen Elementen vornimmt."

def art22_1_2 : Zitat := zitat "02024R2847-20241120" "Art. 22 Abs. 1–2"
  "(1) Eine natürliche oder juristische Person, bei der es sich nicht um den Hersteller, Einführer \
  oder Händler handelt und die eine wesentliche Änderung an dem Produkt mit digitalen Elementen \
  vornimmt und dieses Produkt auf dem Markt bereitstellt, gilt für die Zwecke dieser Verordnung \
  als Hersteller. (2) Die in Absatz 1 des vorliegenden Artikels genannte Person unterliegt den in \
  den Artikeln 13 und 14 festgelegten Pflichten für den Teil des Produkts mit digitalen Elementen, \
  der von der wesentlichen Änderung betroffen ist, oder, wenn sich die wesentliche Änderung auf \
  die Cybersicherheit des Produkts mit digitalen Elementen insgesamt auswirkt, für das gesamte \
  Produkt."

def art24_1_satz1 : Zitat := zitat "02024R2847-20241120" "Art. 24 Abs. 1 Satz 1"
  "Verwalter quelloffener Software entwickeln und dokumentieren auf überprüfbare Weise eine \
  Cybersicherheitsstrategie, um die Entwicklung eines sicheren Produkts mit digitalen Elementen \
  sowie einen wirksamen Umgang mit Schwachstellen durch die Entwickler dieses Produkts zu \
  fördern."

def art24_2_uabs1 : Zitat := zitat "02024R2847-20241120" "Art. 24 Abs. 2 UAbs. 1"
  "Verwalter quelloffener Software arbeiten auf deren Verlangen mit den Marktüberwachungsbehörden \
  zusammen, um die Cybersicherheitsrisiken zu mindern, die von einem Produkt mit digitalen \
  Elementen ausgehen, das als freie und quelloffene Software gilt."

def art24_3 : Zitat := zitat "02024R2847-20241120" "Art. 24 Abs. 3"
  "Die in Artikel 14 Absatz 1 festgelegten Verpflichtungen gelten für Verwalter quelloffener \
  Software, soweit sie an der Entwicklung der Produkte mit digitalen Elementen beteiligt sind. Die \
  in Artikel 14 Absätze 3 und 8 festgelegten Verpflichtungen gelten für Verwalter quelloffener \
  Software, soweit schwerwiegende Sicherheitsvorfälle, die sich auf die Sicherheit von Produkten \
  mit digitalen Elementen auswirken, Netz- und Informationssysteme beeinträchtigen, die von den \
  Verwaltern quelloffener Software für die Entwicklung solcher Produkte bereitgestellt werden."

def erwg60_abo : Zitat := zitat "32024R2847" "ErwG 60 Satz 4–6"
  "Ein Hersteller sollte nur dann einen Unterstützungszeitraum von weniger als fünf Jahren \
  festlegen können, wenn dies durch das Wesen des betreffenden Produkts mit digitalen Elementen \
  gerechtfertigt ist und das Produkt voraussichtlich weniger als fünf Jahre in Verwendung sein \
  wird; in diesem Fall sollte der Unterstützungszeitraum der erwarteten Nutzungsdauer entsprechen. \
  Beispielsweise könnte die Lebensdauer einer Kontaktnachverfolgungs-App, die für die Nutzung \
  während einer Pandemie bestimmt ist, auf die Dauer der Pandemie begrenzt werden. Darüber hinaus \
  können einige Software-Anwendungen naturgemäß nur auf der Grundlage eines Abonnements zur \
  Verfügung gestellt werden, insbesondere wenn die Anwendung nach Ablauf des Abonnements für den \
  Nutzer nicht mehr zur Verfügung steht und folglich nicht mehr genutzt wird."

def erwg64_kostenlos : Zitat := zitat "32024R2847" "ErwG 64"
  "Die Hersteller sollten ihre Produkte mit digitalen Elementen mit einer sicheren \
  Standardkonfiguration auf dem Markt bereitstellen und den Nutzern kostenlos \
  Sicherheitsaktualisierungen zur Verfügung stellen. Die Hersteller sollten von den grundlegenden \
  Cybersicherheitsanforderungen nur abweichen können, wenn es sich um maßgeschneiderte Produkte \
  handelt, die für einen bestimmten gewerblichen Nutzer auf einen bestimmten Zweck zugeschnitten \
  sind und bei denen sowohl der Hersteller als auch der Nutzer ausdrücklich anderen \
  Vertragsbedingungen zugestimmt haben."

/-! ## 1. Herstellerpflichten: Unterstützungszeitraum, Sicherheitsupdates und Aufbewahrung (Art. 13) -/

/-- Regel-Mindestunterstützungszeitraum nach Art. 13 Abs. 8 UAbs. 3 Satz 1: 5 Jahre = 60 Monate. -/
def regelUnterstuetzungMonate : Nat := 60

/-- Regel-Aufbewahrungs- und Update-Verfügbarkeitsdauer nach Art. 13 Abs. 9, 13, 18: 10 Jahre = 120 Monate. -/
def regelAufbewahrungMonate : Nat := 120

/-- Gesetzliche Untergrenze für den Unterstützungszeitraum in Monaten nach Art. 13 Abs. 8 UAbs. 2–4:
    * Liegt ein delegierter Rechtsakt nach Art. 13 Abs. 8 UAbs. 4 für die Produktkategorie vor,
      ist mindestens dieser delegierte Mindestzeitraum einzuhalten.
    * Ohne delegierten Rechtsakt: Beträgt die voraussichtliche Nutzungsdauer weniger als 60 Monate
      (5 Jahre), entspricht der Mindestunterstützungszeitraum genau dieser voraussichtlichen
      Nutzungsdauer (UAbs. 3 Satz 2); beträgt sie mindestens 60 Monate, spiegelt er mindestens
      die voraussichtliche Nutzungsdauer wider (und damit stets ≥ 60 Monate, UAbs. 2 und UAbs. 3 Satz 1). -/
def mindestUnterstuetzungMonate (erwarteteNutzungsdauerMonate : Nat)
    (delegiertesMinimumMonate : Option Nat) : Nat :=
  let basis :=
    if erwarteteNutzungsdauerMonate < regelUnterstuetzungMonate then
      erwarteteNutzungsdauerMonate
    else
      max regelUnterstuetzungMonate erwarteteNutzungsdauerMonate
  match delegiertesMinimumMonate with
  | some m => max m basis
  | none => basis

/-- Prüfung, ob ein vom Hersteller festgelegter Unterstützungszeitraum die gesetzliche
    Untergrenze des Art. 13 Abs. 8 einhält. Bleibt die voraussichtliche Nutzungsdauer streitig
    (`none`), ist das Ergebnis ehrlich `.offen` (es sei denn, selbst ein delegiertes Minimum wird
    unterschritten). -/
def unterstuetzungszeitraumZulaessig (festgelegtMonate : Nat)
    (erwarteteNutzungsdauerMonate : Option Nat)
    (delegiertesMinimumMonate : Option Nat) : Ergebnis :=
  match delegiertesMinimumMonate with
  | some m =>
      if festgelegtMonate < m then .nein
      else
        match erwarteteNutzungsdauerMonate with
        | some d => vonBool (mindestUnterstuetzungMonate d (some m) ≤ festgelegtMonate)
        | none => .offen
  | none =>
      match erwarteteNutzungsdauerMonate with
      | some d => vonBool (mindestUnterstuetzungMonate d none ≤ festgelegtMonate)
      | none => .offen

/-- Mindestdauer der Aufbewahrung von technischer Dokumentation und EU-Konformitätserklärung
    (Art. 13 Abs. 13) sowie der Online-Bereitstellung von Anhang-II-Nutzerinformationen
    (Art. 13 Abs. 18) in Monaten: mindestens 120 Monate (10 Jahre) oder Dauer des
    Unterstützungszeitraums, je nachdem, welcher Zeitraum länger ist. -/
def mindestAufbewahrungMonate (unterstuetzungszeitraumMonate : Nat) : Nat :=
  max regelAufbewahrungMonate unterstuetzungszeitraumMonate

/-- Mindestdauer der Verfügbarkeit einer während des Unterstützungszeitraums bereitgestellten
    Sicherheitsaktualisierung nach ihrer Bereitstellung (Art. 13 Abs. 9) in Monaten:
    mindestens 120 Monate (10 Jahre) oder verbleibende Dauer des Unterstützungszeitraums,
    je nachdem, welcher Zeitraum länger ist. -/
def mindestUpdateVerfuegbarkeitMonate (restUnterstuetzungMonate : Nat) : Nat :=
  max regelAufbewahrungMonate restUnterstuetzungMonate

/-- Müssen Sicherheitsaktualisierungen kostenlos bereitgestellt werden (Anhang I Teil II Nr. 8,
    ErwG 64)? Nur bei einem maßgeschneiderten Produkt für einen gewerblichen Nutzer mit
    ausdrücklich abweichender Vereinbarung darf von der Kostenfreiheit abgewichen werden. -/
def sicherheitsupdatesKostenlosPflicht (gewerblicherNutzer : Bool)
    (massgeschneidertesProdukt : Option Bool) (abweichendeVereinbarung : Bool) : Ergebnis :=
  if !gewerblicherNutzer || !abweichendeVereinbarung then
    .ja
  else
    match massgeschneidertesProdukt with
    | some true => .nein
    | some false => .ja
    | none => .offen

/-- Darf der Hersteller nach Art. 13 Abs. 10 die Schwachstellenbehebung (Anhang I Teil II Nr. 2)
    auf die zuletzt in den Verkehr gebrachte wesentlich geänderte Softwareversion beschränken? -/
def beschraenkungAufLetzteVersionZulaessig (kostenloserZugangZurLetztenVersion : Bool)
    (keineZusatzkostenFuerUmgebungsanpassung : Option Bool) : Ergebnis :=
  if !kostenloserZugangZurLetztenVersion then
    .nein
  else
    vonOption keineZusatzkostenFuerUmgebungsanpassung

/-! ## 2. Meldepflichten (Art. 14, Art. 16 Abs. 2, Art. 17 Abs. 4 und NIS-2-Abgrenzung) -/

/-- Meldepflichtiger Gegenstand nach Art. 14 Abs. 1 bzw. Abs. 3. -/
inductive MeldeGegenstand where
  /-- Aktiv ausgenutzte Schwachstelle im Produkt mit digitalen Elementen (Art. 14 Abs. 1–2). -/
  | aktivAusgenutzteSchwachstelle
  /-- Schwerwiegender Sicherheitsvorfall mit Auswirkungen auf die Sicherheit des Produkts
      mit digitalen Elementen (Art. 14 Abs. 3–5). -/
  | schwerwiegenderSicherheitsvorfall
deriving DecidableEq, Repr

/-- Prüfung der Schweregrad-Kriterien des Art. 14 Abs. 5 für einen Sicherheitsvorfall mit
    Auswirkungen auf die Produktsicherheit. -/
def istSchwerwiegenderSicherheitsvorfall
    (beeintraechtigtSensibleOderWichtigeDatenOderFunktionen : Option Bool)
    (boeswilligerCodeInProduktOderNutzersystem : Option Bool) : Ergebnis :=
  ergebnisOder (vonOption beeintraechtigtSensibleOderWichtigeDatenOderFunktionen)
    (vonOption boeswilligerCodeInProduktOderNutzersystem)

/-- Exakte Monatsfrist als Paar aus vollen verstrichenen Monaten und überschießenden Tagen
    (vermeidet pauschale 30-Tage-Approximationen bei der 1-Monats-Frist des Art. 14 Abs. 4 Buchst. c). -/
structure MonatsDauer where
  volleMonate : Nat
  ueberschussTage : Nat
deriving DecidableEq, Repr

/-- Prüfung, ob eine `MonatsDauer` die 1-Monats-Frist (Art. 14 Abs. 4 Buchst. c) einhält:
    entweder `< 1` voller Monat oder exakt `1` voller Monat ohne Überschusstage. -/
def innerhalbEinesMonats (d : MonatsDauer) : Bool :=
  d.volleMonate < 1 || (d.volleMonate == 1 && d.ueberschussTage == 0)

/-- Meldestufe nach Art. 14 Abs. 2 (Schwachstelle) bzw. Art. 14 Abs. 4 (Sicherheitsvorfall). -/
inductive MeldeStufe where
  /-- 24-Stunden-Frühwarnung ab Kenntnisnahme (Art. 14 Abs. 2 Buchst. a / Abs. 4 Buchst. a). -/
  | fruehwarnung24h (stundenAbKenntnis : Nat)
  /-- 72-Stunden-Meldung ab Kenntnisnahme (Art. 14 Abs. 2 Buchst. b / Abs. 4 Buchst. b). -/
  | meldung72h (stundenAbKenntnis : Nat)
  /-- Abschlussbericht bei aktiv ausgenutzter Schwachstelle (Art. 14 Abs. 2 Buchst. c):
      14 Tage ab Verfügbarkeit einer Korrektur- oder Risikominderungsmaßnahme (`none` bedeutet,
      dass noch keine Maßnahme verfügbar ist — dann hat die 14-Tage-Frist noch nicht begonnen!). -/
  | abschlussberichtSchwachstelle (tageAbMassnahmeVerfuegbar : Option Nat)
  /-- Abschlussbericht bei schwerwiegendem Sicherheitsvorfall (Art. 14 Abs. 4 Buchst. c):
      innerhalb eines Monats nach Übermittlung der 72-Stunden-Meldung. -/
  | abschlussberichtVorfall (dauerAb72hMeldung : MonatsDauer)
deriving DecidableEq, Repr

/-- Prüfung, ob die jeweilige Meldefrist des Art. 14 Abs. 2 oder Abs. 4 eingehalten ist.
    Gibt `.ja` bei fristgerechter Abgabe (einschließlich noch nicht angelaufener 14-Tage-Frist
    mangels verfügbarer Maßnahme), `.nein` bei Fristüberschreitung zurück. -/
def meldefristEingehalten (stufe : MeldeStufe) : Ergebnis :=
  match stufe with
  | .fruehwarnung24h h => vonBool (h ≤ 24)
  | .meldung72h h => vonBool (h ≤ 72)
  | .abschlussberichtSchwachstelle none =>
      -- Solange keine Korrektur- oder Risikominderungsmaßnahme zur Verfügung steht,
      -- beginnt die 14-Tage-Frist des Art. 14 Abs. 2 Buchst. c noch nicht zu laufen.
      .ja
  | .abschlussberichtSchwachstelle (some tage) => vonBool (tage ≤ 14)
  | .abschlussberichtVorfall dauer => vonBool (innerhalbEinesMonats dauer)

/-- Bestimmung des für die elektronische Meldung zuständigen als Koordinator benannten CSIRT
    gemäß der Kaskade in Art. 14 Abs. 7 UAbs. 2–3. -/
structure CsirtZustaendigkeitSachverhalt where
  /-- Mitgliedstaat, in dem Entscheidungen zur Cybersicherheit überwiegend getroffen werden. -/
  msCybersicherheitsEntscheidungen : Option Mitgliedstaat
  /-- Falls nicht bestimmbar: Mitgliedstaat der EU-Niederlassung mit höchster Beschäftigtenzahl. -/
  msHoechsteBeschaeftigtenzahlEU : Option Mitgliedstaat
  /-- Ohne EU-Hauptniederlassung: Kaskade nach Art. 14 Abs. 7 UAbs. 3 Buchst. a–d. -/
  msBevollmaechtigterMeisteProdukte : Option Mitgliedstaat
  msEinfuehrerMeisteProdukte : Option Mitgliedstaat
  msHaendlerMeisteProdukte : Option Mitgliedstaat
  msMeisteNutzer : Option Mitgliedstaat
deriving DecidableEq, Repr

/-- Zuständiges koordinierendes CSIRT nach Art. 14 Abs. 7 UAbs. 2–3 (gleichzeitig Zugang ENISA). -/
def zustaendigesCsirt (z : CsirtZustaendigkeitSachverhalt) : Option Mitgliedstaat :=
  z.msCybersicherheitsEntscheidungen
    <|> z.msHoechsteBeschaeftigtenzahlEU
    <|> z.msBevollmaechtigterMeisteProdukte
    <|> z.msEinfuehrerMeisteProdukte
    <|> z.msHaendlerMeisteProdukte
    <|> z.msMeisteNutzer

/-- Darf das als Koordinator benannte CSIRT nach Art. 14 Abs. 8 Satz 2 die Nutzer selbst
    informieren? Nur wenn der Hersteller die rechtzeitige Nutzerinformation versäumt hat UND die
    Information verhältnismäßig und erforderlich ist. -/
def csirtDarfNutzerInformieren (herstellerHatVersaeumt : Bool)
    (verhaeltnismaessigUndErforderlich : Option Bool) : Ergebnis :=
  if !herstellerHatVersaeumt then .nein
  else vonOption verhaeltnismaessigUndErforderlich

/-- Lesart zum redaktionellen Verweis in Art. 16 Abs. 2 UAbs. 2 Satz 1 auf „Artikel 14 Absatz 2
    Buchstabe a“ für den angegebenen Grad der Sensibilität:
    In Art. 14 Abs. 2 Buchst. a (24h-Frühwarnung) ist keine Sensibilitätsangabe vorgesehen; diese
    steht vielmehr erst in Art. 14 Abs. 2 Buchst. b (72h-Meldung) sowie Art. 14 Abs. 4 Buchst. b. -/
inductive LesartArt16SensibilitaetsVerweis where
  /-- Strenger Wortlaut des Art. 16 Abs. 2 UAbs. 2: stellt auf eine Angabe nach Art. 14 Abs. 2
      Buchst. a ab, die dort nicht vorgesehen ist → Sensibilitäts-Anknüpfungspunkt im 24h-Stadium
      unklar (`.offen`), sofern nicht allein auf den Antrag des Herstellers abgestellt wird. -/
  | wortlautArt16Abs2
  /-- Redaktionelle Berichtigung auf Art. 14 Abs. 2 Buchst. b (bzw. Abs. 4 Buchst. b): der
      Verweis meint die dort vorgesehene Sensibilitätsangabe. -/
  | korrigiertAufBuchstB
deriving DecidableEq, Repr

/-- Bezieht sich die Sensibilitätsangabe im Sinne von Art. 16 Abs. 2 UAbs. 2 Satz 1 wirksam auf
    eine abgegebene Meldung der jeweiligen Stufe? -/
def sensibilitaetsVerweisTrifftStufe (lesart : LesartArt16SensibilitaetsVerweis)
    (ist24hFruehwarnung : Bool) : Ergebnis :=
  match lesart with
  | .wortlautArt16Abs2 =>
      -- Art. 14 Abs. 2 Buchst. a enthält gar kein Sensibilitätsfeld!
      if ist24hFruehwarnung then .offen else .nein
  | .korrigiertAufBuchstB =>
      if ist24hFruehwarnung then .nein else .ja

/-- Abgrenzung und mögliches Nebeneinander von CRA-Meldepflicht (Art. 14) und
    NIS-2-Meldepflicht (Art. 23 RL (EU) 2022/2555):
    CRA regelt die produktbezogene Meldepflicht des Herstellers; NIS-2 regelt die
    einrichtungsbezogene Vorfallmeldung wesentlicher und wichtiger Einrichtungen. -/
inductive MeldeRegimeVerhaeltnis where
  /-- Nur CRA Art. 14 (Hersteller ist keine NIS-2-Einrichtung). -/
  | nurCRA
  /-- Nur NIS-2 Art. 23 (z. B. reiner Cloud- oder SaaS-Anbieter ab mittlerer Unternehmensgröße
      ohne Produkt mit digitalen Elementen, ErwG 12). -/
  | nurNIS2
  /-- Parallele Meldepflicht nach CRA Art. 14 UND NIS-2 Art. 23 (Hersteller ist zugleich
      wesentliche oder wichtige Einrichtung im Sinne von Art. 3 RL (EU) 2022/2555). -/
  | doppelmeldepflichtCRAUndNIS2
  /-- Weder CRA noch NIS-2 (z. B. Kleinst- oder Kleinunternehmen mit reinem SaaS ohne
      Produktbindung, ErwG 12). -/
  | wederCRANochNIS2
deriving DecidableEq, Repr

/-- Einordnung des Zusammenspiels von CRA Art. 14 und NIS-2 Art. 23. -/
def meldeVerhaeltnisCRAUndNIS2 (craAnwendbar : Bool) (nis2Einrichtung : Bool) :
    MeldeRegimeVerhaeltnis :=
  match craAnwendbar, nis2Einrichtung with
  | true, false => .nurCRA
  | false, true => .nurNIS2
  | true, true => .doppelmeldepflichtCRAUndNIS2
  | false, false => .wederCRANochNIS2

/-! ## 3. Lieferkette, wesentliche Änderung und Verwalter quelloffener Software (Art. 18–22, 24) -/

/-- Aufgaben des Herstellers zur Prüfung der Übertragbarkeit an einen Bevollmächtigten (Art. 18 Abs. 2–3). -/
inductive HerstellerAufgabe where
  /-- Materielle Konzeptions-, Risiko-, Update- und Serienpflichten (Art. 13 Abs. 1–11, 12 UAbs. 1, 14). -/
  | kernpflichtArt13Abs1Bis11Oder12Uabs1Oder14
  /-- Bereithaltung von EU-Konformitätserklärung und technischer Dokumentation (Art. 18 Abs. 3 Buchst. a). -/
  | dokumentationBereithaltenArt18Abs3a
  /-- Auskunft und Zusammenarbeit mit Marktüberwachungsbehörden (Art. 18 Abs. 3 Buchst. b–c). -/
  | behoerdenkooperationArt18Abs3bc
deriving DecidableEq, Repr

/-- Ist die Aufgabe zulässiger Gegenstand des schriftlichen Auftrags eines Bevollmächtigten
    nach Art. 18 Abs. 2–3? -/
def bevollmaechtigterAufgabeZulaessig : HerstellerAufgabe → Ergebnis
  | .kernpflichtArt13Abs1Bis11Oder12Uabs1Oder14 => .nein
  | .dokumentationBereithaltenArt18Abs3a => .ja
  | .behoerdenkooperationArt18Abs3bc => .ja

/-- Einführer- und Händler-Bereitstellungsverbot bei fehlender Konformität (Art. 19 Abs. 1–3, Art. 20 Abs. 2–3). -/
def einfuehrerDarfInVerkehrBringen (konformAnhangI : Option Bool)
    (konformitaetsbewertungDurchgefuehrt : Bool) (technischeDokuErstellt : Bool)
    (ceUndErklaerungUndAnleitungVorhanden : Bool) (herstellerKennzeichnungErfuellt : Bool) :
    Ergebnis :=
  if !konformitaetsbewertungDurchgefuehrt || !technischeDokuErstellt ||
     !ceUndErklaerungUndAnleitungVorhanden || !herstellerKennzeichnungErfuellt then
    .nein
  else
    vonOption konformAnhangI

/-- Darf ein Händler das Produkt auf dem Markt bereitstellen (Art. 20 Abs. 2–3)? -/
def haendlerDarfBereitstellen (ceVorhanden : Bool) (unterlagenUndKennzeichnungGeprueft : Bool)
    (grundZurAnnahmeNichtkonformitaet : Bool) : Ergebnis :=
  if !ceVorhanden || !unterlagenUndKennzeichnungGeprueft || grundZurAnnahmeNichtkonformitaet then
    .nein
  else
    .ja

/-- Umfang der Herstellerfiktion nach Art. 21 vs. Art. 22. -/
inductive HerstellerfiktionUmfang where
  /-- Keine Herstellerfiktion (es verbleibt bei den normalen Rollenpflichten bzw. keiner CRA-Pflicht). -/
  | keineFiktion
  /-- Herstellerpflichten nach Art. 13 und 14 nur für den von der wesentlichen Änderung
      betroffenen Teil des Produkts (Art. 22 Abs. 2 Alt. 1). -/
  | nurBetroffenerTeil
  /-- Volle Herstellerpflichten nach Art. 13 und 14 für das gesamte Produkt
      (Art. 21 oder Art. 22 Abs. 2 Alt. 2). -/
  | gesamtesProdukt
deriving DecidableEq, Repr

/-- Akteursrolle vor einer Eigenmarken-Übernahme oder wesentlichen Änderung. -/
inductive AusgangsAkteur where
  | einfuehrer
  | haendler
  | sonstigerDritter
deriving DecidableEq, Repr

/-- Auslegungslesart zur fehlenden Bereitstellungsklausel in Art. 21 bei wesentlicher Änderung
    durch Einführer oder Händler (im Vergleich zum ausdrücklichen „und dieses Produkt auf dem Markt
    bereitstellt“ in Art. 22 Abs. 1). -/
inductive LesartArt21Bereitstellung where
  /-- Strenger Wortlaut des Art. 21: wesentliche Änderung durch Einführer oder Händler genügt
      auch ohne gesondert geprüfte erneute Bereitstellung auf dem Markt. -/
  | wortlautOhneBereitstellung
  /-- Systematische Angleichung an Art. 22 Abs. 1 und Art. 2 Abs. 1: auch bei Art. 21 ist eine
      Bereitstellung des geänderten Produkts auf dem Markt erforderlich. -/
  | systematischMitBereitstellung
deriving DecidableEq, Repr

/-- Bestimmung der Herstellerfiktion und ihres Umfangs nach Art. 21 (Einführer/Händler) und
    Art. 22 Abs. 1–2 (sonstige Dritte).
    Zeigt die gesetzliche Asymmetrie: Einführer und Händler haften bei jeder wesentlichen Änderung
    nach Art. 21 für das *gesamte* Produkt, während sonstige Dritte nach Art. 22 Abs. 2 nur für
    den betroffenen Teil als Hersteller gelten, solange keine Gesamtauswirkung vorliegt. -/
def herstellerfiktion (lesart : LesartArt21Bereitstellung) (akteur : AusgangsAkteur)
    (unterEigenerMarkeInVerkehr : Bool) (wesentlicheAenderung : Bool)
    (danachAufMarktBereitgestellt : Bool) (auswirkungAufGesamteCybersicherheit : Bool) :
    HerstellerfiktionUmfang :=
  match akteur with
  | .einfuehrer | .haendler =>
      if unterEigenerMarkeInVerkehr then
        .gesamtesProdukt
      else if wesentlicheAenderung then
        match lesart with
        | .wortlautOhneBereitstellung => .gesamtesProdukt
        | .systematischMitBereitstellung =>
            if danachAufMarktBereitgestellt then .gesamtesProdukt else .keineFiktion
      else
        .keineFiktion
  | .sonstigerDritter =>
      if wesentlicheAenderung && danachAufMarktBereitgestellt then
        if auswirkungAufGesamteCybersicherheit then .gesamtesProdukt else .nurBetroffenerTeil
      else
        .keineFiktion

/-! ### Abgespeckte Pflichten der Verwalter quelloffener Software (Art. 24 Abs. 1–3) -/

/-- Pflichtentypen zur Abgrenzung von Herstellern (Art. 13–14) und Verwaltern quelloffener
    Software (Art. 24). -/
inductive PflichtArtCRA where
  /-- Materielle Produkt- und Updatepflichten (Art. 13, Anhang I, Konformitätsbewertung, CE). -/
  | materielleHerstellerpflichtArt13
  /-- Dokumentierte Cybersicherheitsstrategie (Art. 24 Abs. 1). -/
  | cybersicherheitsstrategieArt24Abs1
  /-- Zusammenarbeit und Unterlagenübermittlung an Marktüberwachungsbehörden (Art. 24 Abs. 2). -/
  | behoerdenkooperationArt24Abs2
  /-- Meldung aktiv ausgenutzter Schwachstellen nach Art. 14 Abs. 1. -/
  | meldepflichtSchwachstelleArt14Abs1
  /-- Meldung schwerwiegender Sicherheitsvorfälle und Nutzerinformation nach Art. 14 Abs. 3 und 8. -/
  | meldepflichtVorfallUndNutzerinfoArt14Abs3Und8
deriving DecidableEq, Repr

/-- Gilt eine bestimmte Pflicht für einen anerkannten Verwalter quelloffener Software nach Art. 24?
    * Art. 13 gilt **nie** (`.nein`).
    * Art. 24 Abs. 1 und Abs. 2 gelten stets (`.ja`).
    * Art. 14 Abs. 1 gilt nur, soweit der Verwalter an der Entwicklung des Produkts beteiligt ist.
    * Art. 14 Abs. 3 und 8 gelten nur, soweit ein schwerwiegender Sicherheitsvorfall von ihm für
      die Entwicklung bereitgestellte Netz- und Informationssysteme beeinträchtigt. -/
def pflichtFuerVerwalter (pflicht : PflichtArtCRA)
    (anEntwicklungBeteiligt : Bool)
    (entwicklungsInfrastrukturBetroffen : Bool) : Ergebnis :=
  match pflicht with
  | .materielleHerstellerpflichtArt13 => .nein
  | .cybersicherheitsstrategieArt24Abs1 => .ja
  | .behoerdenkooperationArt24Abs2 => .ja
  | .meldepflichtSchwachstelleArt14Abs1 => vonBool anEntwicklungBeteiligt
  | .meldepflichtVorfallUndNutzerinfoArt14Abs3Und8 => vonBool entwicklungsInfrastrukturBetroffen

/-! ## Beidseitige Grenzen, Beispiele und universelle Sätze -/

/-! ### Unterstützungszeitraum und 10-Jahres-Aufbewahrung (Art. 13) -/

/-- Beidseitige Grenze am 5-Jahres-Schwellenwert (60 Monate, Art. 13 Abs. 8 UAbs. 3):
    Bei voraussichtlich 59 Monaten Nutzungsdauer genügt ein Unterstützungszeitraum von 59 Monaten
    (und 58 Monate sind unzulässig); bei 60 Monaten Nutzungsdauer sind mindestens 60 Monate nötig
    (59 Monate unzulässig, 60 Monate zulässig). -/
theorem unterstuetzung_5jahre_grenzen :
    unterstuetzungszeitraumZulaessig 59 (some 59) none = .ja ∧
    unterstuetzungszeitraumZulaessig 58 (some 59) none = .nein ∧
    unterstuetzungszeitraumZulaessig 59 (some 60) none = .nein ∧
    unterstuetzungszeitraumZulaessig 60 (some 60) none = .ja := by
  decide

/-- Universeller Satz zum Einbruch unter 5 Jahre (Art. 13 Abs. 8 UAbs. 3 Satz 2):
    Ohne delegierten Rechtsakt nach Abs. 8 UAbs. 4 darf bei jeder erwarteten Nutzungsdauer `d < 60`
    (z. B. 12-Monats-Abo nach ErwG 60) der Unterstützungszeitraum bis auf `d` abgesenkt werden. -/
theorem art13_8_unter_fuenf_jahre_absenkbar (d : Nat) (h : d < 60) :
    mindestUnterstuetzungMonate d none = d := by
  unfold mindestUnterstuetzungMonate regelUnterstuetzungMonate
  simp [h]

/-- Universeller Satz zu Art. 13 Abs. 9 und Abs. 13:
    Selbst wenn der Unterstützungszeitraum unter 5 Jahre fällt (z. B. 12 Monate), beträgt die
    Aufbewahrungspflicht für technische Dokumentation und EU-Konformitätserklärung sowie die
    Update-Verfügbarkeit stets mindestens 120 Monate (10 Jahre) — und übersteigt sie den
    10-Jahres-Zeitraum, gilt der längere Unterstützungszeitraum. -/
theorem aufbewahrung_mindestens_zehn_jahre_und_laengerer_zeitraum (u : Nat) :
    120 ≤ mindestAufbewahrungMonate u ∧ u ≤ mindestAufbewahrungMonate u := by
  unfold mindestAufbewahrungMonate regelAufbewahrungMonate
  omega

/-- Beidseitige Grenze bei 10 Jahren (120 Monate): 119 Monate → 120 Monate Aufbewahrung;
    120 Monate → 120 Monate; 121 Monate → 121 Monate Aufbewahrung. -/
theorem aufbewahrung_10jahre_grenzen :
    mindestAufbewahrungMonate 119 = 120 ∧
    mindestAufbewahrungMonate 120 = 120 ∧
    mindestAufbewahrungMonate 121 = 121 := by
  decide

/-- Universeller Satz zu Anhang I Teil II Nr. 8: Gegenüber Verbrauchern (nicht-gewerblichen
    Nutzern) sind Sicherheitsaktualisierungen stets kostenlos — unabhängig von jeder Vereinbarung. -/
theorem sicherheitsupdates_fuer_verbraucher_immer_kostenlos
    (massgeschneidert : Option Bool) (vereinbarung : Bool) :
    sicherheitsupdatesKostenlosPflicht false massgeschneidert vereinbarung = .ja := by
  rfl

/-! ### Meldefristen (Art. 14 Abs. 2 und 4) und Redaktionsverweis (Art. 16 Abs. 2) -/

/-- Beidseitige Grenzen sämtlicher Meldefristen des Art. 14 Abs. 2 und 4:
    * 24h vs. 25h (Frühwarnung)
    * 72h vs. 73h (Meldung)
    * 14 Tage vs. 15 Tage ab Verfügbarkeit der Maßnahme (Abschlussbericht Schwachstelle)
    * 1 Monat + 0 Tage vs. 1 Monat + 1 Tag ab 72h-Meldung (Abschlussbericht Vorfall) -/
theorem art14_meldefristen_beidseitige_grenzen :
    meldefristEingehalten (.fruehwarnung24h 24) = .ja ∧
    meldefristEingehalten (.fruehwarnung24h 25) = .nein ∧
    meldefristEingehalten (.meldung72h 72) = .ja ∧
    meldefristEingehalten (.meldung72h 73) = .nein ∧
    meldefristEingehalten (.abschlussberichtSchwachstelle (some 14)) = .ja ∧
    meldefristEingehalten (.abschlussberichtSchwachstelle (some 15)) = .nein ∧
    meldefristEingehalten (.abschlussberichtVorfall ⟨1, 0⟩) = .ja ∧
    meldefristEingehalten (.abschlussberichtVorfall ⟨1, 1⟩) = .nein := by
  decide

/-- Struktureller Kontrast zwischen Art. 14 Abs. 2 Buchst. c und Abs. 4 Buchst. c:
    Solange bei einer aktiv ausgenutzten Schwachstelle keine Korrektur- oder
    Risikominderungsmaßnahme verfügbar ist, tritt kein Fristverstoß für den 14-Tage-Abschlussbericht
    ein; bei einem schwerwiegenden Sicherheitsvorfall hingegen führt jede Überschreitung eines
    Monats ab der 72h-Meldung zum Fristverstoß. -/
theorem art14_abschlussbericht_schwachstelle_vs_vorfall (ueberschuss : Nat) (h : 0 < ueberschuss) :
    meldefristEingehalten (.abschlussberichtSchwachstelle none) = .ja ∧
    meldefristEingehalten (.abschlussberichtVorfall ⟨1, ueberschuss⟩) = .nein := by
  unfold meldefristEingehalten innerhalbEinesMonats vonBool
  have hne : (ueberschuss == 0) = false := by
    cases ueberschuss with
    | zero => omega
    | succ _ => rfl
  simp [hne]

/-- Lesarten-Divergenz beim redaktionellen Fehlverweis des Art. 16 Abs. 2 UAbs. 2 auf
    „Artikel 14 Absatz 2 Buchstabe a“ statt Buchstabe b. -/
theorem art16_2_fehlverweis_lesarten :
    sensibilitaetsVerweisTrifftStufe .wortlautArt16Abs2 true = .offen ∧
    sensibilitaetsVerweisTrifftStufe .wortlautArt16Abs2 false = .nein ∧
    sensibilitaetsVerweisTrifftStufe .korrigiertAufBuchstB true = .nein ∧
    sensibilitaetsVerweisTrifftStufe .korrigiertAufBuchstB false = .ja := by
  decide

/-- Zusammenspiel CRA und NIS-2: Ein Hersteller, der zugleich NIS-2-Einrichtung ist, unterliegt
    einer Doppelmeldepflicht; ein Kleinst- oder Kleinunternehmen mit reinem SaaS fällt durch beide
    Regime (ErwG 12). -/
theorem cra_nis2_meldeverhaeltnis_beispiele :
    meldeVerhaeltnisCRAUndNIS2 true true = .doppelmeldepflichtCRAUndNIS2 ∧
    meldeVerhaeltnisCRAUndNIS2 false false = .wederCRANochNIS2 := by
  decide

/-! ### Bevollmächtigter, Asymmetrie Art. 21 vs. Art. 22 und Verwalter quelloffener Software (Art. 24) -/

/-- Art. 18 Abs. 2: Kernpflichten des Herstellers nach Art. 13 Abs. 1–11, 12 UAbs. 1 und 14 sind
    stets vom Auftrag des Bevollmächtigten ausgeschlossen. -/
theorem bevollmaechtigter_kernpflichten_sperre :
    bevollmaechtigterAufgabeZulaessig .kernpflichtArt13Abs1Bis11Oder12Uabs1Oder14 = .nein ∧
    bevollmaechtigterAufgabeZulaessig .dokumentationBereithaltenArt18Abs3a = .ja := by
  decide

/-- Universeller Befund-Satz zur Asymmetrie zwischen Art. 21 und Art. 22 Abs. 2:
    Bei identischer lokal begrenzter wesentlicher Änderung (ohne Auswirkung auf die gesamte
    Cybersicherheit) und anschließender Bereitstellung auf dem Markt trifft Einführer und Händler
    nach Art. 21 die Herstellerpflicht für das *gesamte* Produkt, während einen sonstigen Dritten
    nach Art. 22 Abs. 2 nur die Teilpflicht für den betroffenen Produktteil trifft. -/
theorem art21_vs_art22_asymmetrie_teilbeschraenkung (lesart : LesartArt21Bereitstellung) :
    herstellerfiktion lesart .haendler false true true false = .gesamtesProdukt ∧
    herstellerfiktion lesart .einfuehrer false true true false = .gesamtesProdukt ∧
    herstellerfiktion lesart .sonstigerDritter false true true false = .nurBetroffenerTeil := by
  cases lesart <;> decide

/-- Universeller Satz zu Art. 22 Abs. 1: Nimmt ein sonstiger Dritter (z. B. ein Unternehmen als
    Anwender) eine wesentliche Änderung ausschließlich für den Eigengebrauch vor (ohne
    Bereitstellung auf dem Markt), wird er niemals zum Hersteller. -/
theorem art22_eigengebrauch_keine_herstellerfiktion
    (lesart : LesartArt21Bereitstellung) (marke gesamt : Bool) :
    herstellerfiktion lesart .sonstigerDritter marke true false gesamt = .keineFiktion := by
  rfl

/-- Universeller Satz zu Art. 24: Verwalter quelloffener Software unterliegen niemals den
    materiellen Herstellerpflichten des Art. 13 — unabhängig von Entwicklungsbeteiligung oder
    betroffener Infrastruktur — wohl aber stets Art. 24 Abs. 1 und 2. -/
theorem art24_verwalter_nie_art13 (beteiligt infra : Bool) :
    pflichtFuerVerwalter .materielleHerstellerpflichtArt13 beteiligt infra = .nein ∧
    pflichtFuerVerwalter .cybersicherheitsstrategieArt24Abs1 beteiligt infra = .ja ∧
    pflichtFuerVerwalter .behoerdenkooperationArt24Abs2 beteiligt infra = .ja :=
  ⟨rfl, rfl, rfl⟩

/-- Universeller Satz zu Art. 24 Abs. 3: Meldepflichten nach Art. 14 Abs. 1 bzw. Abs. 3 und 8
    treffen einen Verwalter quelloffener Software nur bei Entwicklungsbeteiligung bzw.
    Beeinträchtigung seiner eigenen Entwicklungsinfrastruktur. -/
theorem art24_3_bedingte_meldepflicht :
    pflichtFuerVerwalter .meldepflichtSchwachstelleArt14Abs1 true false = .ja ∧
    pflichtFuerVerwalter .meldepflichtSchwachstelleArt14Abs1 false true = .nein ∧
    pflichtFuerVerwalter .meldepflichtVorfallUndNutzerinfoArt14Abs3Und8 false true = .ja ∧
    pflichtFuerVerwalter .meldepflichtVorfallUndNutzerinfoArt14Abs3Und8 true false = .nein := by
  decide

end EuLawLean.CRA
