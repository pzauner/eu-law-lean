import EuLawLean.DORA.GeltungUndVerhaeltnismaessigkeit

/-!
# DORA: IKT-Risikomanagement, Governance und Vorfallmeldung (Art. 5–6, 17–23, 45 VO (EU) 2022/2554)

Rechtsakt: Verordnung (EU) 2022/2554 (Digital Operational Resilience Act / DORA), konsolidierte
Fassung vom 27. 12. 2022 inkl. Berichtigung ABl. L 90822 vom 19. 12. 2024 (`02022R2554-20221227`;
Erwägungsgründe aus der Amtsblatt-Erstfassung `32022R2554`; ergänzend Art. 23 NIS-2-RL `32022L2555`
und Art. 33 DSGVO `02016R0679-20160504`).

Berichtigungsgeschichte (Erstfassung `32022R2554` vs. konsolidierte Fassung `02022R2554-20221227`):
* In **Art. 6 Abs. 8 Buchst. h** lautete die Erstfassung `32022R2554` „für IKT-bezogene Vorfälle
  eine Kommunikationsstrategie dargelegt wird, die gemäß Artikel 14 offengelegt werden muss.“; die
  Berichtigung ABl. L 90822 vom 19. 12. 2024 stellt in `02022R2554-20221227` klar: „für den Fall von
  IKT-bezogenen Vorfällen, die gemäß Artikel 14 offengelegt werden müssen, eine
  Kommunikationsstrategie dargelegt wird.“

Modelliert:
* **Art. 5 und Art. 6 sowie Art. 16 Abs. 2**: Governance-Pflichten und Letztverantwortung des
  Leitungsorgans (Art. 5 Abs. 2), aktive Fortbildungspflicht (Art. 5 Abs. 4), Überwachungsfunktion
  für IKT-Drittparteien (Art. 5 Abs. 3 — befreit für Kleinstunternehmen und Art.-16-Institute),
  unabhängige Kontrollfunktion nach dem Drei-Verteidigungslinien-Modell (Art. 6 Abs. 4 — befreit
  für Kleinstunternehmen und Art.-16-Institute), interne IKT-Revision (Art. 6 Abs. 6 — befreit für
  Kleinstunternehmen und Art.-16-Institute), **Überprüfungszyklus des IKT-Risikomanagementrahmens**
  in präziser Trennung zwischen **Art. 6 Abs. 5** (Vollrahmen: mindestens einmal jährlich bzw. bei
  Kleinstunternehmen „regelmäßig“, jeweils zuzüglich der eigenständigen Auslöser schwerwiegender
  IKT-Vorfall **und** aufsichtsrechtliche Anweisungen oder Test- und Audit-Feststellungen) und **Art. 16
  Abs. 2** (vereinfachter Rahmen: „regelmäßig“ und bei schwerwiegendem IKT-Vorfall — wobei
  „entsprechend den aufsichtsrechtlichen Anweisungen“ eine *Modalität* der Überprüfung ist, kein
  eigenständiger dritter Auslöser) sowie Auslagerung der Konformitätsüberprüfung bei voller
  Eigenverantwortung (Art. 6 Abs. 10).
* **Art. 17 und Art. 18**: Pflicht zur Erfassung aller IKT-bezogenen Vorfälle und erheblichen
  Cyberbedrohungen (Art. 17 Abs. 2), alle **6 gesetzlichen Klassifizierungskriterien** des Art. 18
  Abs. 1 Buchst. a–f einschließlich der geografischen Schwelle „mehr als zwei Mitgliedstaaten“
  (`> 2`) in Buchst. c sowie die Delegation der quantitativen Wesentlichkeitsschwellen an technische
  Regulierungsstandards (Art. 18 Abs. 3 Buchst. a: ohne geklärte RTS-Schwelle bleibt die Einstufung
  ehrlich `.offen`).
* **Art. 19 Abs. 1–5**: Zwingende Meldepflicht für schwerwiegende IKT-bezogene Vorfälle (Abs. 1)
  vs. **freiwillige** Meldung erheblicher Cyberbedrohungen (Abs. 2); Meldeweg bedeutender
  Kreditinstitute über nationale Aufsicht an die EZB (Abs. 1 UAbs. 3); nationale Option zur
  zusätzlichen Doppelmeldung an NIS-2-Behörden bzw. CSIRT (Abs. 1 UAbs. 6); Kundeninformation bei
  schwerwiegendem Vorfall mit Auswirkung auf finanzielle Kundeninteressen (Abs. 3 UAbs. 1) vs.
  fakultative bzw. lageabhängige Information („gegebenenfalls“) bei erheblicher Cyberbedrohung
  (Abs. 3 UAbs. 2); dreistufiges Meldeverfahren **Erstmeldung, Zwischenmeldung, Abschlussmeldung**
  nach Art. 19 Abs. 4 Buchst. a–c (Abschlussmeldung nach Ursachenanalyse und Bezifferbarkeit
  ausdrücklich unabhängig davon, ob Minderungsmaßnahmen bereits getroffen wurden); **Auslagerung
  der Meldepflichten an einen Drittdienstleister bei voller Beibehaltung der Eigenverantwortung**
  (Art. 19 Abs. 5).
* **Art. 20, 21, 22, 23 und 45 sowie Abgrenzung zu NIS-2 Art. 23 und DSGVO Art. 33**:
  Level-1-Fristen-Delegation an RTS (Art. 20 Buchst. a Ziff. ii — im Unterschied zu NIS-2 Art. 23
  Abs. 4 und DSGVO Art. 33 Abs. 1 stehen keine festen Stundenfristen im Primärtext der DORA!),
  Kohärenz- und Begründungspflicht gegenüber NIS-2 (Art. 20 Buchst. a), Machbarkeitsbericht zu einer
  einheitlichen EU-Meldeplattform bis zum **17. Januar 2025** (Art. 21 Abs. 3), volle
  Eigenverantwortung trotz aufsichtlicher Rückmeldung (Art. 22 Abs. 1), Erstreckung des Kapitels III
  auf (auch nicht-IKT-bezogene) zahlungsbezogene Betriebs- oder Sicherheitsvorfälle ausschließlich
  für Art.-2-Abs.-1-Buchst.-a–d-Institute (Art. 23), Fortbestand der parallelen 72-Stunden-Pflicht
  aus **Art. 33 DSGVO** bei Datenschutzverletzungen sowie die drei kumulativen Voraussetzungen und
  Behördenmitteilungspflicht für den freiwilligen Bedrohungs-Informationsaustausch nach **Art. 45**.

Nicht modelliert:
* Quantitative Schwellenwerte und genaue Stunden- und Tagesfristen aus den nachgelagerten RTS/ITS der
  Kommission (Delegierte VO (EU) 2024/1772 und **Delegierte VO (EU) 2025/301** nach Art. 18 Abs. 3
  und Art. 20): Sie werden als explizite `Option`-Parameter übergeben, damit das Modell ehrlich
  zwischen Level-1-Norm und Sekundärrecht trennt. Externer Sekundärrechts-Hinweis (ohne
  Primärrechts-Zitat): Die RTS **(EU) 2025/301** legen für die Erstmeldung ein doppeltes
  Fristmodell von **4 Stunden ab Klassifizierung** als schwerwiegender Vorfall, spätestens jedoch
  **24 Stunden ab Kenntnisnahme** fest (sowie 72 Stunden für die Zwischenmeldung und 1 Monat für
  die Abschlussmeldung) — im Kontrast zu den festen Primärrechtsfristen in NIS-2 Art. 23 Abs. 4
  (24h/72h ab Kenntnisnahme) und DSGVO Art. 33 Abs. 1 (72h ab Kenntnisnahme).
* Detailpflichten der Art. 7–14 (IKT-Systeme, Identifizierung, Schutz, Erkennung,
  Geschäftsfortführung, Backup, Lernen/Weiterentwicklung, Kommunikationspläne) sowie
  behördeninterne Weiterleitungs- und Bewertungsketten in Art. 19 Abs. 6–8.
* Ausfüllung unbestimmter Begriffe („regelmäßig“, „unverzüglich“, „erheblich geändert“,
  „gegebenenfalls“, „vertrauenswürdige Gemeinschaft“): sie liefern ohne sachverhaltliche Klärung
  ehrlich `Ergebnis.offen`.
-/

namespace EuLawLean.DORA

open EuLawLean

/-! ## Wörtliche Zitate (`02022R2554-20221227`, NIS-2 `32022L2555`, DSGVO `02016R0679-20160504`) -/

def art5_2_uabs1 : Zitat := zitat "02022R2554-20221227" "Art. 5 Abs. 2 UAbs. 1"
  "Das Leitungsorgan des Finanzunternehmens definiert, genehmigt, überwacht und verantwortet die \
  Umsetzung aller Vorkehrungen im Zusammenhang mit dem IKT-Risikomanagementrahmen nach Artikel 6 \
  Absatz 1."

def art5_3 : Zitat := zitat "02022R2554-20221227" "Art. 5 Abs. 3"
  "Finanzunternehmen, bei denen es sich nicht um Kleinstunternehmen handelt, richten eine Funktion \
  ein, um die mit IKT-Drittdienstleistern über die Nutzung von IKT-Dienstleistungen geschlossenen \
  Vereinbarungen zu überwachen, oder benennen ein Mitglied der Geschäftsleitung, das für die \
  Überwachung der damit verbundenen Risikoexposition und die einschlägige Dokumentation \
  verantwortlich ist."

def art5_4 : Zitat := zitat "02022R2554-20221227" "Art. 5 Abs. 4"
  "Die Mitglieder des Leitungsorgans des Finanzunternehmens halten ausreichende Kenntnisse und \
  Fähigkeiten aktiv auf dem neuesten Stand — unter anderem indem sie regelmäßig spezielle \
  Schulungen absolvieren — entsprechend den zu managenden IKT-Risiken, um die IKT-Risiken und deren \
  Auswirkungen auf die Geschäftstätigkeit des Finanzunternehmens verstehen und bewerten können."

def art6_4 : Zitat := zitat "02022R2554-20221227" "Art. 6 Abs. 4"
  "Finanzunternehmen, bei denen es sich nicht um Kleinstunternehmen handelt, übertragen die \
  Zuständigkeit für das Management und die Überwachung des IKT-Risikos an eine Kontrollfunktion und \
  stellen ein angemessenes Maß an Unabhängigkeit dieser Kontrollfunktion sicher, um \
  Interessenkonflikte zu vermeiden."

def art6_5 : Zitat := zitat "02022R2554-20221227" "Art. 6 Abs. 5"
  "Der IKT-Risikomanagementrahmen wird mindestens einmal jährlich — bzw. im Falle von \
  Kleinstunternehmen regelmäßig — sowie bei Auftreten schwerwiegender IKT-bezogener Vorfälle und \
  nach aufsichtsrechtlichen Anweisungen oder Feststellungen, die sich aus einschlägigen Tests der \
  digitalen operationalen Resilienz oder Auditverfahren ergeben, dokumentiert und überprüft."

def art6_6 : Zitat := zitat "02022R2554-20221227" "Art. 6 Abs. 6"
  "Im Einklang mit dem Revisionsplan des betreffenden Finanzunternehmens ist der \
  IKT-Risikomanagementrahmen von Finanzunternehmen, bei denen es sich nicht um Kleinstunternehmen \
  handelt, regelmäßig einer internen Revision durch Revisoren zu unterziehen."

def art6_8_h_konsolidiert : Zitat := zitat "02022R2554-20221227" "Art. 6 Abs. 8 Buchst. h"
  "für den Fall von IKT-bezogenen Vorfällen, die gemäß Artikel 14 offengelegt werden müssen, eine \
  Kommunikationsstrategie dargelegt wird."

def art6_10 : Zitat := zitat "02022R2554-20221227" "Art. 6 Abs. 10"
  "Finanzunternehmen können die Überprüfung der Einhaltung der Anforderungen für das \
  IKT-Risikomanagement im Einklang mit den sektorspezifischen Rechtsvorschriften der Union und der \
  Mitgliedstaaten an gruppeninterne oder externe Unternehmen auslagern. Im Falle einer solchen \
  Auslagerung bleibt das Finanzunternehmen weiterhin uneingeschränkt für die Überprüfung der \
  Einhaltung der IKT-Risikomanagementanforderungen verantwortlich."

def art17_2 : Zitat := zitat "02022R2554-20221227" "Art. 17 Abs. 2"
  "Finanzunternehmen erfassen alle IKT-bezogenen Vorfälle und erheblichen Cyberbedrohungen."

def art18_1 : Zitat := zitat "02022R2554-20221227" "Art. 18 Abs. 1"
  "Finanzunternehmen klassifizieren IKT-bezogene Vorfälle und bestimmen deren Auswirkungen anhand \
  folgender Kriterien: a) Anzahl und/oder Relevanz der Kunden oder anderer Gegenparteien im \
  Finanzbereich, die von dem IKT-bezogenen Vorfall betroffen sind, und gegebenenfalls des Werts \
  oder der Anzahl der davon betroffenen Transaktionen und ob der IKT-bezogene Vorfall einen \
  Reputationsschaden verursacht hat; b) Dauer des IKT-bezogenen Vorfalls, einschließlich der \
  Ausfallzeiten des Dienstes; c) geografische Ausbreitung der von dem IKT-bezogenen Vorfall \
  betroffenen Gebiete, insbesondere wenn mehr als zwei Mitgliedstaaten betroffen sind; d) die mit \
  dem IKT-bezogenen Vorfall verbundenen Verfügbarkeits-, Authentizitäts-, Integritäts- oder \
  Vertraulichkeitsverluste von Daten; e) Kritikalität der betroffenen Dienste, einschließlich der \
  Transaktionen und Geschäfte des Finanzunternehmens; f) wirtschaftliche Auswirkungen — insbesondere \
  direkte und indirekte Kosten und Verluste — des IKT-bezogenen Vorfalls auf absoluter und \
  relativer Basis."

def art18_3_a : Zitat := zitat "02022R2554-20221227" "Art. 18 Abs. 3 Buchst. a"
  "die in Absatz 1 genannten Kriterien, einschließlich der Wesentlichkeitsschwellen für die \
  Bestimmung schwerwiegender IKT-bezogener Vorfälle oder gegebenenfalls schwerwiegender \
  zahlungsbezogener Betriebs- oder Sicherheitsvorfälle, die der Meldepflicht nach Artikel 19 \
  Absatz 1 unterliegen;"

def art19_1_uabs1 : Zitat := zitat "02022R2554-20221227" "Art. 19 Abs. 1 UAbs. 1"
  "Finanzunternehmen melden der nach Artikel 46 jeweils zuständigen Behörde gemäß Absatz 4 \
  schwerwiegende IKT-bezogene Vorfälle."

def art19_1_uabs3 : Zitat := zitat "02022R2554-20221227" "Art. 19 Abs. 1 UAbs. 3"
  "Kreditinstitute, die gemäß Artikel 6 Absatz 4 der Verordnung (EU) Nr. 1024/2013 als bedeutend \
  eingestuft wurden, melden schwerwiegende IKT-bezogene Vorfälle der gemäß Artikel 4 der Richtlinie \
  2013/36/EU benannten jeweils zuständigen nationalen Behörde, die diese Meldung unverzüglich an \
  die EZB weiterleitet."

def art19_1_uabs6 : Zitat := zitat "02022R2554-20221227" "Art. 19 Abs. 1 UAbs. 6"
  "Unbeschadet der Meldung gemäß Unterabsatz 1 durch das Finanzunternehmen an die jeweils \
  zuständige Behörde können die Mitgliedstaaten zusätzlich festlegen, dass einige oder alle \
  Finanzunternehmen die Erstmeldung und jede Meldung nach Absatz 4 auch den gemäß der Richtlinie \
  (EU) 2022/2555 benannten oder eingerichteten zuständigen Behörden oder Computer-Notfallteams \
  (computer security incident response teams — CSIRT) unter Verwendung der in Artikel 20 genannten \
  Vorlage zur Verfügung stellen müssen."

def art19_2_uabs1 : Zitat := zitat "02022R2554-20221227" "Art. 19 Abs. 2 UAbs. 1"
  "Finanzunternehmen können der jeweils zuständigen Behörde auf freiwilliger Basis erhebliche \
  Cyberbedrohungen melden, wenn sie der Auffassung sind, dass die Bedrohung für das Finanzsystem, \
  die Dienstnutzer oder die Kunden relevant ist."

def art19_3 : Zitat := zitat "02022R2554-20221227" "Art. 19 Abs. 3"
  "Wenn ein schwerwiegender IKT-bezogener Vorfall auftritt und Auswirkungen auf die finanziellen \
  Interessen von Kunden hat, unterrichten die Finanzunternehmen, sobald sie hiervon Kenntnis \
  erlangt haben, ihre Kunden unverzüglich über den schwerwiegenden IKT-bezogenen Vorfall und die \
  Maßnahmen, die ergriffen wurden, um die nachteiligen Auswirkungen eines solchen Vorfalls zu \
  mindern. Im Falle einer erheblichen Cyberbedrohung unterrichten die Finanzunternehmen \
  gegebenenfalls ihre potenziell betroffenen Kunden über angemessene Schutzmaßnahmen, die diese \
  ergreifen könnten."

def art19_4 : Zitat := zitat "02022R2554-20221227" "Art. 19 Abs. 4"
  "Finanzunternehmen legen innerhalb der in Artikel 20 Absatz 1 Buchstabe a Ziffer ii \
  festzulegenden Fristen der jeweils zuständigen Behörde Folgendes vor: a) eine Erstmeldung; b) \
  nach der Erstmeldung gemäß Buchstabe a eine Zwischenmeldung, sobald sich der Status des \
  ursprünglichen Vorfalls erheblich geändert hat oder sich die Handhabung des schwerwiegenden \
  IKT-bezogenen Vorfalls auf der Grundlage neuer verfügbarer Informationen geändert hat, \
  gegebenenfalls gefolgt von aktualisierten Meldungen, wann immer eine entsprechende \
  Statusaktualisierung vorliegt, sowie auf ausdrücklichen Antrag der zuständigen Behörde; c) eine \
  Abschlussmeldung, wenn die Ursachenanalyse abgeschlossen ist — unabhängig davon, ob bereits \
  Minderungsmaßnahmen getroffen wurden oder nicht — und sich die tatsächlichen Auswirkungen \
  beziffern lassen und Schätzungen ersetzen."

def art19_5 : Zitat := zitat "02022R2554-20221227" "Art. 19 Abs. 5"
  "Finanzunternehmen dürfen im Einklang mit den sektorspezifischen Rechtsvorschriften der Union und \
  der Mitgliedstaaten die Meldepflichten nach diesem Artikel an einen Drittdienstleister auslagern. \
  Bei einer solchen Auslagerung bleibt das Finanzunternehmen in vollem Umfang für die Erfüllung der \
  Anforderungen für die Meldung von Vorfällen verantwortlich."

def art20_a_kohaerenz : Zitat := zitat "02022R2554-20221227" "Art. 20 Buchst. a"
  "unbeschadet der Beibehaltung eines kohärenten Ansatzes für die Meldung IKT-bezogener Vorfälle \
  gemäß dieser Verordnung und gemäß der Richtlinie (EU) 2022/2555. Die ESA legen — sofern \
  zutreffend — eine Begründung vor, wenn sie von den im Rahmen jener Richtlinie verfolgten \
  Ansätzen abweichen;"

def art21_1_satz1 : Zitat := zitat "02022R2554-20221227" "Art. 21 Abs. 1 Satz 1"
  "Die ESA erstellen über den Gemeinsamen Ausschuss und in Abstimmung mit der EZB und der ENISA \
  einen gemeinsamen Bericht, in dem sie die Durchführbarkeit einer weiteren Zentralisierung der \
  Meldung von Vorfällen durch die Einrichtung einer einheitlichen EU-Plattform für die Meldung \
  schwerwiegender IKT-bezogener Vorfälle durch Finanzunternehmen bewerten."

def art21_3 : Zitat := zitat "02022R2554-20221227" "Art. 21 Abs. 3"
  "Die ESA übermitteln dem Europäischen Parlament, dem Rat und der Kommission den in Absatz 1 \
  genannten Bericht bis zum 17. Januar 2025."

def art22_1_satz2 : Zitat := zitat "02022R2554-20221227" "Art. 22 Abs. 1 Satz 2"
  "Unbeschadet der aufsichtlichen Rückmeldung bleiben Finanzunternehmen in vollem Umfang für die \
  Handhabung und die Folgen der gemäß Artikel 19 Absatz 1 gemeldeten IKT-bezogenen Vorfälle \
  verantwortlich."

def art23_zitat : Zitat := zitat "02022R2554-20221227" "Art. 23"
  "Die Anforderungen in diesem Kapitel gelten auch für zahlungsbezogene Betriebs- oder \
  Sicherheitsvorfälle, auch schwerwiegender Art, wenn sie Kreditinstitute, Zahlungsinstitute, \
  Kontoinformationsdienstleister und E-Geld-Institute betreffen."

def art45_1 : Zitat := zitat "02022R2554-20221227" "Art. 45 Abs. 1"
  "Finanzunternehmen können Informationen und Erkenntnisse über Cyberbedrohungen untereinander \
  austauschen, einschließlich Indikatoren für Beeinträchtigungen, Taktiken, Techniken und \
  Verfahren, Cybersicherheitswarnungen und Konfigurationstools, soweit dieser Austausch von \
  Informationen und Erkenntnissen a) darauf abzielt, die digitale operationale Resilienz von \
  Finanzunternehmen zu stärken, insbesondere indem für Cyberbedrohungen sensibilisiert, die \
  Verbreitung von Cyberbedrohungen eingeschränkt oder verhindert wird und die \
  Verteidigungsfähigkeiten, Techniken zur Erkennung von Bedrohungen, Abmilderungsstrategien oder \
  Phasen der Reaktion und Wiederherstellung unterstützt werden; b) innerhalb vertrauenswürdiger \
  Gemeinschaften von Finanzunternehmen erfolgt; c) durch Vereinbarungen über den Austausch von \
  Informationen umgesetzt wird, die den potenziell sensiblen Charakter der ausgetauschten \
  Informationen schützen und Verhaltensregeln unterliegen, in deren Rahmen die Wahrung des \
  Geschäftsgeheimnisses, der Schutz personenbezogener Daten im Einklang mit der Verordnung (EU) \
  2016/679 und Leitlinien für die Wettbewerbspolitik vollumfänglich befolgt werden."

def art45_3 : Zitat := zitat "02022R2554-20221227" "Art. 45 Abs. 3"
  "Finanzunternehmen teilen zuständigen Behörden ihre Einbindung in die in Absatz 1 genannten \
  Vereinbarungen über den Austausch von Informationen mit, sobald ihre Mitwirkung bestätigt wurde \
  bzw. endet und diese Beendigung in Kraft ist."

def dsgvo_art33_1 : Zitat := zitat "02016R0679-20160504" "Art. 33 Abs. 1"
  "Im Falle einer Verletzung des Schutzes personenbezogener Daten meldet der Verantwortliche \
  unverzüglich und möglichst binnen 72 Stunden, nachdem ihm die Verletzung bekannt wurde, diese der \
  gemäß Artikel 55 zuständigen Aufsichtsbehörde, es sei denn, dass die Verletzung des Schutzes \
  personenbezogener Daten voraussichtlich nicht zu einem Risiko für die Rechte und Freiheiten \
  natürlicher Personen führt."

def nis2_art23_4_a : Zitat := zitat "32022L2555" "Art. 23 Abs. 4 Buchst. a"
  "unverzüglich, in jedem Fall aber innerhalb von 24 Stunden nach Kenntnisnahme des erheblichen \
  Sicherheitsvorfalls, eine Frühwarnung"

/-! ## Governance und Überprüfungszyklus des IKT-Risikomanagementrahmens (Art. 5–6, Art. 16 Abs. 2) -/

/-- Prüft, ob das Finanzunternehmen eine eigene Überwachungsfunktion für IKT-Drittparteien
    (Art. 5 Abs. 3), eine unabhängige Kontrollfunktion (Art. 6 Abs. 4) und eine interne
    IKT-Revision (Art. 6 Abs. 6) einrichten muss.
    * Erforderlich nur, wenn Kapitel II gilt UND weder der vereinfachte Rahmen (Art. 16 Abs. 1
      UAbs. 1) noch die Kleinstunternehmenseigenschaft (Art. 3 Nr. 60) vorliegt.
    * Trifft mindestens eine der beiden Befreiungen zu, gilt eindeutig `.nein`. -/
def benoetigtStrukturfunktionenArt5Abs3UndArt6Abs4_6
    (e : RisikomanagementEinordnung) : Ergebnis :=
  ergebnisUnd e.kapitelIIAnwendbar
    (ergebnisUnd (ergebnisNicht e.vereinfachterRahmenArt16)
      (ergebnisNicht e.istKleinstunternehmen))

/-- Sachverhalt zur Prüfung des Überprüfungszyklus des IKT-Risikomanagementrahmens
    (Art. 6 Abs. 5 für den Vollrahmen und Art. 16 Abs. 2 für den vereinfachten Rahmen). -/
structure UeberpruefungsSachverhalt where
  einordnung : RisikomanagementEinordnung
  /-- Verstrichene Zeit seit der letzten dokumentierten Überprüfung des Rahmens. -/
  fristSeitLetzterUeberpruefung : VerstricheneFrist
  /-- Art. 6 Abs. 5 und Art. 16 Abs. 2: Ist seit der letzten Überprüfung ein schwerwiegender
      IKT-bezogener Vorfall aufgetreten? -/
  schwerwiegenderVorfallAufgetreten : Option Bool
  /-- Art. 6 Abs. 5 (nur Vollrahmen): Liegt eine aufsichtsrechtliche Anweisung oder eine
      Feststellung aus einschlägigen Tests bzw. Auditverfahren als eigenständiger Anlass vor? -/
  aufsichtlicheAnweisungOderTestfeststellungArt6Abs5 : Option Bool
  /-- Ist eine anlassbezogene Überprüfung bereits dokumentiert und durchgeführt worden? -/
  anlassbezogeneUeberpruefungDurchgefuehrt : Option Bool
  /-- Art. 16 Abs. 2 (Modalität des vereinfachten Rahmens): Entspricht die Dokumentation und
      Überprüfung etwaigen aufsichtsrechtlichen Anweisungen („entsprechend den aufsichtsrechtlichen
      Anweisungen“)? -/
  entsprichtAufsichtlichenAnweisungenArt16Abs2 : Option Bool
deriving DecidableEq, Repr

/-- Prüft, ob die Überprüfungspflicht des IKT-Risikomanagementrahmens (Art. 6 Abs. 5 bzw. Art. 16
    Abs. 2) aktuell eingehalten ist.
    * **Vollrahmen (Art. 6 Abs. 5)**:
      - Reguläre Finanzunternehmen (`istKleinstunternehmen = .nein`): harte Obergrenze von **12 Monaten**
        („mindestens einmal jährlich“), zusätzlich eigenständige anlassbezogene Pflicht bei
        schwerwiegendem Vorfall **oder** nach aufsichtsrechtlichen Anweisungen bzw. Test- oder Audit-Feststellungen.
      - Kleinstunternehmen (`istKleinstunternehmen = .ja`): keine starre Jahresgrenze („regelmäßig“
        → `.offen` ohne verletzten Anlass), aber dieselben anlassbezogenen Pflichten nach Art. 6 Abs. 5.
    * **Vereinfachter Rahmen (Art. 16 Abs. 2)**:
      - Überprüfung „regelmäßig“ und bei Auftreten schwerwiegender IKT-bezogener Vorfälle
        **entsprechend den aufsichtsrechtlichen Anweisungen**: Letzteres ist eine *Modalität*
        (Maßgabe für die Art und Weise der Dokumentation/Überprüfung), **kein** eigenständiger
        dritter Auslöser neben der regelmäßigen und der vorfallbezogenen Überprüfung! -/
def ueberpruefungIktRahmenEingehalten (u : UeberpruefungsSachverhalt) : Ergebnis :=
  let anlassErfuelltFuer (anlass : Ergebnis) : Ergebnis :=
    match anlass with
    | .nein => .ja
    | .ja => vonOption u.anlassbezogeneUeberpruefungDurchgefuehrt
    | .offen =>
      match u.anlassbezogeneUeberpruefungDurchgefuehrt with
      | some true => .ja
      | _ => .offen
  match u.einordnung.kapitelIIAnwendbar with
  | .nein => .ja
  | .offen => .offen
  | .ja =>
    match u.einordnung.vereinfachterRahmenArt16 with
    | .ja =>
      -- Art. 16 Abs. 2: Auslöser sind nur regelmäßige Überprüfung (unbestimmt) und schwerwiegender
      -- Vorfall; „entsprechend den aufsichtsrechtlichen Anweisungen“ wirkt als Modalität.
      let vorfallOk := anlassErfuelltFuer (vonOption u.schwerwiegenderVorfallAufgetreten)
      let modalitaetOk := vonOption u.entsprichtAufsichtlichenAnweisungenArt16Abs2
      match ergebnisUnd vorfallOk modalitaetOk with
      | .nein => .nein
      | _ => .offen
    | .nein =>
      -- Art. 6 Abs. 5: Schwerwiegender Vorfall ODER aufsichtsrechtliche Anweisung/Test-/Audit-Feststellung
      -- als eigenständige Auslöser.
      let anlassArt6 :=
        ergebnisOder (vonOption u.schwerwiegenderVorfallAufgetreten)
          (vonOption u.aufsichtlicheAnweisungOderTestfeststellungArt6Abs5)
      let anlassArt6Ok := anlassErfuelltFuer anlassArt6
      match u.einordnung.istKleinstunternehmen with
      | .nein =>
        let jahresFristOk := vonBool (innerhalbMonate u.fristSeitLetzterUeberpruefung 12)
        ergebnisUnd jahresFristOk anlassArt6Ok
      | .ja | .offen =>
        match anlassArt6Ok with
        | .nein => .nein
        | _ => .offen
    | .offen =>
      -- Ungeklärt, ob Art. 6 Abs. 5 oder Art. 16 Abs. 2 gilt: Ein schwerwiegender Vorfall ohne
      -- nachgeholte Überprüfung verletzt beide Normen (`.nein`), sonst ehrlich `.offen`.
      match anlassErfuelltFuer (vonOption u.schwerwiegenderVorfallAufgetreten) with
      | .nein => .nein
      | _ => .offen

/-! ## Klassifizierung von IKT-Vorfällen und Cyberbedrohungen (Art. 17–18, Art. 23) -/

/-- Die 6 gesetzlichen Klassifizierungskriterien für IKT-bezogene Vorfälle nach Art. 18 Abs. 1 Buchst. a–f. -/
inductive KlassifizierungskriteriumArt18 where
  /-- Buchst. a: Anzahl und/oder Relevanz betroffener Kunden/Gegenparteien, Transaktionen, Reputationsschaden. -/
  | kundenGegenparteienTransaktionen
  /-- Buchst. b: Dauer des Vorfalls einschl. Ausfallzeiten des Dienstes. -/
  | dauerUndAusfallzeit
  /-- Buchst. c: Geografische Ausbreitung, insb. mehr als zwei Mitgliedstaaten. -/
  | geografischeAusbreitung
  /-- Buchst. d: Verfügbarkeits-, Authentizitäts-, Integritäts- oder Vertraulichkeitsverluste von Daten. -/
  | datenverlustCia
  /-- Buchst. e: Kritikalität der betroffenen Dienste einschl. Transaktionen und Geschäfte. -/
  | kritikalitaetBetroffenerDienste
  /-- Buchst. f: Wirtschaftliche Auswirkungen (direkte und indirekte Kosten/Verluste). -/
  | wirtschaftlicheAuswirkungen
deriving DecidableEq, Repr

namespace KlassifizierungskriteriumArt18

def alle : List KlassifizierungskriteriumArt18 :=
  [ .kundenGegenparteienTransaktionen, .dauerUndAusfallzeit, .geografischeAusbreitung,
    .datenverlustCia, .kritikalitaetBetroffenerDienste, .wirtschaftlicheAuswirkungen ]

theorem alle_laenge : alle.length = 6 := rfl

theorem alle_nodup : alle.Nodup := by decide

theorem mem_alle (k : KlassifizierungskriteriumArt18) : k ∈ alle := by
  cases k <;> decide

end KlassifizierungskriteriumArt18

/-- Prüft das hervorgehobene geografische Kriterium des Art. 18 Abs. 1 Buchst. c
    („insbesondere wenn mehr als zwei Mitgliedstaaten betroffen sind“): strikt `> 2`. -/
def grenzueberschreitendMehrAlsZweiMs (betroffeneMitgliedstaaten : Nat) : Bool :=
  betroffeneMitgliedstaaten > 2

/-- Art des zu beurteilenden Ereignisses nach Art. 3 Nr. 8–13 und Art. 23. -/
inductive EreignisArt where
  /-- IKT-bezogener Vorfall (Art. 3 Nr. 8). -/
  | iktVorfall
  /-- Nicht-IKT-bezogener zahlungsbezogener Betriebs- oder Sicherheitsvorfall (Art. 3 Nr. 9, Art. 23). -/
  | nichtIktZahlungsvorfall
  /-- Cyberbedrohung ohne eingetretenen Vorfall (Art. 3 Nr. 12–13). -/
  | cyberbedrohung
deriving DecidableEq, Repr

/-- Sachverhalt eines Vorfalls oder einer Cyberbedrohung zur Klassifizierung und Meldeprüfung. -/
structure VorfallSachverhalt where
  kategorie : FinanzunternehmenKategorie
  ereignisArt : EreignisArt
  /-- Art. 3 Nr. 10: Sind kritische oder wichtige Funktionen betroffen (bei IKT-Vorfällen)? -/
  betrifftKritischeOderWichtigeFunktion : Option Bool
  /-- Art. 18 Abs. 3 Buchst. a: Sind die in den RTS festgelegten Wesentlichkeitsschwellen für
      einen schwerwiegenden Vorfall erreicht? (`none` = ohne RTS-Wertung ehrlich `.offen`.) -/
  rtsWesentlichkeitsschwelleErreicht : Option Bool
  /-- Art. 18 Abs. 2 und Abs. 3 Buchst. c: Ist die Cyberbedrohung nach RTS-Schwellen erheblich? -/
  erheblicheCyberbedrohungNachRts : Option Bool
  /-- Art. 19 Abs. 2: Hält das Finanzunternehmen die Bedrohung für relevant für Finanzsystem,
      Dienstnutzer oder Kunden? -/
  bedrohungRelevantFuerFinanzsystemOderKunden : Option Bool
  /-- Art. 19 Abs. 3 UAbs. 1: Hat der Vorfall Auswirkungen auf finanzielle Interessen von Kunden? -/
  auswirkungAufFinanzielleKundeninteressen : Option Bool
  /-- Art. 19 Abs. 3 UAbs. 1: Hat das Finanzunternehmen Kenntnis vom Vorfall erlangt? -/
  kenntnisErlangt : Option Bool
  /-- Art. 19 Abs. 3 UAbs. 2: Besteht im Einzelfall Anlass zur Kundeninformation über Schutzmaßnahmen
      („gegebenenfalls“)? -/
  kundenSchutzmassnahmenErforderlich : Option Bool
  /-- Art. 18 Abs. 1 Buchst. c: Zahl der betroffenen Mitgliedstaaten. -/
  betroffeneMitgliedstaaten : Nat
  /-- Art. 19 Abs. 1 UAbs. 3: Ist das Kreditinstitut als bedeutend nach Art. 6 Abs. 4 VO 1024/2013
      (SSM) eingestuft? -/
  bedeutendesKreditinstitutSsm : Option Bool
  /-- Art. 19 Abs. 1 UAbs. 6: Hat der Mitgliedstaat zusätzlich die Doppelmeldung an NIS-2-Behörden
      oder CSIRT vorgeschrieben? -/
  mitgliedstaatVerlangtDoppelmeldungNis2 : Option Bool
  /-- Art. 19 Abs. 5: Wird die Meldeverpflichtung an einen Drittdienstleister ausgelagert? -/
  meldepflichtAusgelagert : Bool
  /-- Art. 19 Abs. 5: Ist die Auslagerung mit sektorspezifischem Unions- und nationalem Recht vereinbar? -/
  auslagerungSektorrechtlichZulaessig : Option Bool
  /-- Art. 33 DSGVO: Liegt zugleich eine Verletzung des Schutzes personenbezogener Daten vor? -/
  verletzungPersonenbezogenerDaten : Option Bool
  /-- Art. 33 Abs. 1 DSGVO: Führt die Verletzung voraussichtlich zu einem Risiko für Rechte und
      Freiheiten natürlicher Personen? -/
  risikoFuerRechteNatuerlicherPersonen : Option Bool
deriving DecidableEq, Repr

/-- Klassifizierung des Vorfalls als schwerwiegender meldepflichtiger Vorfall nach Art. 18 Abs. 1,
    Abs. 3 Buchst. a und Art. 23.
    * Bei `nichtIktZahlungsvorfall` gilt Kapitel III nach **Art. 23** ausschließlich für die vier
      Kategorien in Art. 2 Abs. 1 Buchst. a–d (Kredit-, Zahlungs-, Kontoinformations-, E-Geld-Institute)!
    * Bei `cyberbedrohung` entsteht niemals ein schwerwiegender Vorfall i. S. d. Art. 19 Abs. 1. -/
def istSchwerwiegenderMeldepflichtigerVorfall (v : VorfallSachverhalt) : Ergebnis :=
  match v.ereignisArt with
  | .cyberbedrohung => .nein
  | .iktVorfall =>
    ergebnisUnd (vonOption v.betrifftKritischeOderWichtigeFunktion)
      (vonOption v.rtsWesentlichkeitsschwelleErreicht)
  | .nichtIktZahlungsvorfall =>
    if istZahlungsbezogenesFinanzunternehmen v.kategorie then
      vonOption v.rtsWesentlichkeitsschwelleErreicht
    else
      .nein

/-! ## Meldepflicht, freiwillige Bedrohungsmeldung, Meldestufen und Auslagerung (Art. 19–22) -/

/-- Zwingende Meldepflicht nach Art. 19 Abs. 1 (inkl. Erstreckung nach Art. 23). -/
def meldepflichtZwingendArt19Abs1 (v : VorfallSachverhalt) : Ergebnis :=
  istSchwerwiegenderMeldepflichtigerVorfall v

/-- Freiwillige Meldung erheblicher Cyberbedrohungen nach Art. 19 Abs. 2 (keine Rechtspflicht,
    sondern Befugnis bei Erheblichkeit und Relevanz für Finanzsystem, Dienstnutzer oder Kunden). -/
def freiwilligeMeldungZulaessigArt19Abs2 (v : VorfallSachverhalt) : Ergebnis :=
  match v.ereignisArt with
  | .cyberbedrohung =>
    ergebnisUnd (vonOption v.erheblicheCyberbedrohungNachRts)
      (vonOption v.bedrohungRelevantFuerFinanzsystemOderKunden)
  | .iktVorfall | .nichtIktZahlungsvorfall => .nein

/-- Pflicht zur Information der Kunden nach Art. 19 Abs. 3.
    * UAbs. 1: Bei schwerwiegendem Vorfall zwingend nur bei Auswirkung auf **finanzielle Interessen
      von Kunden** und Kenntnis (unverzüglich).
    * UAbs. 2: Bei erheblicher Cyberbedrohung nur „gegebenenfalls“ (`kundenSchutzmassnahmenErforderlich`). -/
def kundenInformationspflichtArt19Abs3 (v : VorfallSachverhalt) : Ergebnis :=
  match v.ereignisArt with
  | .cyberbedrohung =>
    ergebnisUnd (vonOption v.erheblicheCyberbedrohungNachRts)
      (vonOption v.kundenSchutzmassnahmenErforderlich)
  | .iktVorfall | .nichtIktZahlungsvorfall =>
    ergebnisUnd (istSchwerwiegenderMeldepflichtigerVorfall v)
      (ergebnisUnd (vonOption v.auswirkungAufFinanzielleKundeninteressen)
        (vonOption v.kenntnisErlangt))

/-- Die drei Meldestufen des Art. 19 Abs. 4 Buchst. a–c. -/
inductive MeldeStufeArt19Abs4 where
  /-- Buchst. a: Erstmeldung. -/
  | erstmeldung
  /-- Buchst. b: Zwischenmeldung (und ggf. aktualisierte Meldungen). -/
  | zwischenmeldung
  /-- Buchst. c: Abschlussmeldung. -/
  | abschlussmeldung
deriving DecidableEq, Repr

/-- Sachverhalt zur Auslösung und Fristprüfung einzelner Meldestufen nach Art. 19 Abs. 4. -/
structure MeldeStufenSachverhalt where
  stufe : MeldeStufeArt19Abs4
  /-- Level-1 Art. 19 Abs. 4 enthält keine eigenen Stundenfristen, sondern verweist auf RTS nach
      Art. 20 Buchst. a Ziff. ii. Ohne RTS-Parameter (`none`) bleibt die Fristprüfung ehrlich `.offen`. -/
  rtsFristStunden : Option Nat
  verstricheneStunden : Nat
  /-- Für Buchst. b (Zwischenmeldung): Status oder Handhabung erheblich geändert bzw. behördlicher Antrag? -/
  statusOderHandhabungErheblichGeaendert : Option Bool
  behordenAntragZwischenmeldung : Option Bool
  /-- Für Buchst. c (Abschlussmeldung): Ursachenanalyse abgeschlossen? -/
  ursachenanalyseAbgeschlossen : Option Bool
  /-- Für Buchst. c (Abschlussmeldung): Tatsächliche Auswirkungen bezifferbar? -/
  tatsaechlicheAuswirkungenBezifferbar : Option Bool
  /-- Für Buchst. c (Abschlussmeldung): Bereits Minderungsmaßnahmen getroffen?
      Nach dem ausdrücklichen Wortlaut des Art. 19 Abs. 4 Buchst. c irrelevant für die Fälligkeit! -/
  minderungsmassnahmenGetroffen : Bool
deriving DecidableEq, Repr

/-- Prüft, ob eine Meldestufe nach Art. 19 Abs. 4 ausgelöst ist (vorausgesetzt, es liegt ein
    schwerwiegender Vorfall vor). -/
def meldeStufeAusgeloestArt19Abs4 (m : MeldeStufenSachverhalt) : Ergebnis :=
  match m.stufe with
  | .erstmeldung => .ja
  | .zwischenmeldung =>
    ergebnisOder (vonOption m.statusOderHandhabungErheblichGeaendert)
      (vonOption m.behordenAntragZwischenmeldung)
  | .abschlussmeldung =>
    -- Ausdrücklich unabhängig von `m.minderungsmassnahmenGetroffen`!
    ergebnisUnd (vonOption m.ursachenanalyseAbgeschlossen)
      (vonOption m.tatsaechlicheAuswirkungenBezifferbar)

/-- Prüft die Fristeinhaltung einer Meldestufe nach Art. 19 Abs. 4 i. V. m. Art. 20 Buchst. a Ziff. ii.
    Da DORA im Primärrecht keine festen Stundenwerte festlegt, liefert `rtsFristStunden = none`
    ehrlich `.offen`.
    Externer Sekundärrechts-Hinweis: Die Delegierte VO (EU) 2025/301 (RTS zu Art. 20 Buchst. a
    Ziff. ii) sieht für die Erstmeldung 4 Stunden ab Klassifizierung, spätestens jedoch 24 Stunden
    ab Kenntnisnahme vor (sowie 72 Stunden für die Zwischenmeldung und 1 Monat für die
    Abschlussmeldung). -/
def meldeFristEingehaltenArt19Abs4 (m : MeldeStufenSachverhalt) : Ergebnis :=
  match m.rtsFristStunden with
  | none => .offen
  | some frist => vonBool (m.verstricheneStunden ≤ frist)

/-- Empfängerstruktur einer DORA-Vorfallmeldung nach Art. 19 Abs. 1 UAbs. 1, 3 und 6. -/
inductive MeldeEmpfaengerArt19 where
  /-- Reguläre nach Art. 46 zuständige nationale Behörde. -/
  | zustaendigeBehoerdeArt46
  /-- Bedeutendes Kreditinstitut (SSM): Meldung an nationale CRD-Behörde mit unverzüglicher
      Weiterleitung an die EZB (Art. 19 Abs. 1 UAbs. 3). -/
  | nationaleBehoerdeMitEzbWeiterleitung
  /-- Doppelmeldung: zuständige Behörde Art. 46 UND zusätzlich NIS-2-Behörde bzw. CSIRT kraft
      nationaler Anordnung nach Art. 19 Abs. 1 UAbs. 6. -/
  | doppelmeldungMitNis2Csirt
  /-- Bedeutendes Kreditinstitut (SSM) UND zusätzliche nationale NIS-2- oder CSIRT-Doppelmeldung. -/
  | ezbWeiterleitungUndDoppelmeldungNis2
  /-- Vorfrage (SSM-Status oder nationale Doppelmeldungsregelung) offen. -/
  | offen
deriving DecidableEq, Repr

/-- Bestimmt den gesetzlichen Meldeweg nach Art. 19 Abs. 1 UAbs. 1, 3 und 6. -/
def bestimmeMeldeEmpfaengerArt19 (v : VorfallSachverhalt) : MeldeEmpfaengerArt19 :=
  let istSsm : Option Bool :=
    match v.kategorie with
    | .kreditinstitut => v.bedeutendesKreditinstitutSsm
    | _ => some false
  match istSsm, v.mitgliedstaatVerlangtDoppelmeldungNis2 with
  | some false, some false => .zustaendigeBehoerdeArt46
  | some true, some false => .nationaleBehoerdeMitEzbWeiterleitung
  | some false, some true => .doppelmeldungMitNis2Csirt
  | some true, some true => .ezbWeiterleitungUndDoppelmeldungNis2
  | _, _ => .offen

/-- Zulässigkeit der Auslagerung von Meldepflichten an einen Drittdienstleister nach Art. 19 Abs. 5.
    Hinweis zu Art. 19 Abs. 5 Satz 2 und Art. 22 Abs. 1 Satz 2 (Zitate `art19_5`, `art22_1_satz2`):
    Unabhängig von einer Auslagerung oder aufsichtlichen Rückmeldung bleibt das Finanzunternehmen in
    vollem Umfang für die Erfüllung der Meldepflichten verantwortlich (s. Invarianzsatz
    `auslagerung_aendert_meldepflicht_nicht`). -/
def meldeAuslagerungZulaessigArt19Abs5 (v : VorfallSachverhalt) : Ergebnis :=
  if v.meldepflichtAusgelagert then
    vonOption v.auslagerungSektorrechtlichZulaessig
  else
    .ja

/-! ## Parallele Meldepflicht nach DSGVO Art. 33, EU-Plattform Art. 21 und Informationsaustausch Art. 45 -/

/-- Prüft, ob neben einer DORA-Meldung (Art. 19) parallel eine Meldepflicht nach Art. 33 Abs. 1
    DSGVO (binnen 72 Stunden an die Datenschutzaufsichtsbehörde) besteht.
    DORA Art. 1 Abs. 2 ist *lex specialis* ausschließlich zur NIS-2-RL, NICHT zur DSGVO. -/
def parallelMeldepflichtDsgvoArt33 (v : VorfallSachverhalt) : Ergebnis :=
  ergebnisUnd (vonOption v.verletzungPersonenbezogenerDaten)
    (vonOption v.risikoFuerRechteNatuerlicherPersonen)

/-- Frist für den ESA-Machbarkeitsbericht zu einer einheitlichen EU-Meldeplattform (Art. 21 Abs. 3):
    17. Januar 2025 — identisch mit dem Geltungsbeginn der DORA (Art. 64). -/
def euPlattformBerichtFristDatum : DatumZahl := 20250117

/-- Sachverhalt zur Prüfung des freiwilligen Informationsaustauschs über Cyberbedrohungen (Art. 45). -/
structure InformationsaustauschSachverhaltArt45 where
  /-- Art. 45 Abs. 1 Buchst. a: Ziel der Stärkung der digitalen operationalen Resilienz. -/
  zielStaerkungResilienz : Option Bool
  /-- Art. 45 Abs. 1 Buchst. b: Austausch innerhalb vertrauenswürdiger Gemeinschaften von Finanzunternehmen. -/
  vertrauenswuerdigeGemeinschaft : Option Bool
  /-- Art. 45 Abs. 1 Buchst. c: Vereinbarung mit Schutz von Geschäftsgeheimnis, DSGVO und Wettbewerbsrecht. -/
  vereinbarungMitDsgvoUndWettbewerbsschutz : Option Bool
  /-- Art. 45 Abs. 3: Mitwirkung (Beginn bzw. Beendigung) der zuständigen Behörde mitgeteilt. -/
  behoerdeMitteilungErfolgt : Option Bool
deriving DecidableEq, Repr

/-- Prüft die Zulässigkeit des freiwilligen Informationsaustauschs nach Art. 45 Abs. 1 Buchst. a–c. -/
def informationsaustauschZulaessigArt45Abs1 (s : InformationsaustauschSachverhaltArt45) : Ergebnis :=
  ergebnisUnd (vonOption s.zielStaerkungResilienz)
    (ergebnisUnd (vonOption s.vertrauenswuerdigeGemeinschaft)
      (vonOption s.vereinbarungMitDsgvoUndWettbewerbsschutz))

/-- Prüft die vollständige Konformität einschließlich der Mitteilungspflicht nach Art. 45 Abs. 3. -/
def informationsaustauschVollKonformArt45 (s : InformationsaustauschSachverhaltArt45) : Ergebnis :=
  ergebnisUnd (informationsaustauschZulaessigArt45Abs1 s) (vonOption s.behoerdeMitteilungErfolgt)

/-! ## Grenzfälle, Beispiele und strukturelle Sätze -/

theorem kleinstunternehmen_und_art16_ohne_strukturfunktionen_art5_6 :
    let voll : RisikomanagementEinordnung := ⟨.ja, .nein, .nein⟩
    let kleinst : RisikomanagementEinordnung := ⟨.ja, .nein, .ja⟩
    let art16Gross : RisikomanagementEinordnung := ⟨.ja, .ja, .nein⟩
    let art16UndKleinst : RisikomanagementEinordnung := ⟨.ja, .ja, .ja⟩
    benoetigtStrukturfunktionenArt5Abs3UndArt6Abs4_6 voll = .ja ∧
    benoetigtStrukturfunktionenArt5Abs3UndArt6Abs4_6 kleinst = .nein ∧
    benoetigtStrukturfunktionenArt5Abs3UndArt6Abs4_6 art16Gross = .nein ∧
    benoetigtStrukturfunktionenArt5Abs3UndArt6Abs4_6 art16UndKleinst = .nein :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Überprüfungszyklus Art. 6 Abs. 5: Reguläres Finanzunternehmen überschreitet mit `(12, 1)` die
    Jahresfrist (`nein`), mit `(12, 0)` eingehalten (`ja`); Kleinstunternehmen bleibt bei `(15, 0)`
    ohne Anlass wegen „regelmäßig“ ehrlich `.offen`, verletzt aber bei schwerwiegendem Vorfall ohne
    anlassbezogene Überprüfung eindeutig die Pflicht (`.nein`). -/
theorem ueberpruefungszyklus_art6_abs5_grenzen :
    let voll : RisikomanagementEinordnung := ⟨.ja, .nein, .nein⟩
    let kleinst : RisikomanagementEinordnung := ⟨.ja, .nein, .ja⟩
    let regOk : UeberpruefungsSachverhalt :=
      ⟨voll, ⟨12, 0⟩, some false, some false, some false, none⟩
    let regVerspaetet : UeberpruefungsSachverhalt :=
      ⟨voll, ⟨12, 1⟩, some false, some false, some false, none⟩
    let kleinstOhneAnlass : UeberpruefungsSachverhalt :=
      ⟨kleinst, ⟨15, 0⟩, some false, some false, some false, none⟩
    let kleinstNachVorfallOhnePruefung : UeberpruefungsSachverhalt :=
      ⟨kleinst, ⟨3, 0⟩, some true, some false, some false, none⟩
    ueberpruefungIktRahmenEingehalten regOk = .ja ∧
    ueberpruefungIktRahmenEingehalten regVerspaetet = .nein ∧
    ueberpruefungIktRahmenEingehalten kleinstOhneAnlass = .offen ∧
    ueberpruefungIktRahmenEingehalten kleinstNachVorfallOhnePruefung = .nein :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Abgrenzung Art. 6 Abs. 5 vs. Art. 16 Abs. 2 („entsprechend den aufsichtsrechtlichen Anweisungen“):
    * Im Vollrahmen (Art. 6 Abs. 5) bildet eine aufsichtsrechtliche Anweisung oder
      Test- oder Audit-Feststellung einen eigenständigen Überprüfungsanlass (ohne Durchführung → `.nein`).
    * Im vereinfachten Rahmen (Art. 16 Abs. 2) wirkt „entsprechend den aufsichtsrechtlichen
      Anweisungen“ als *Modalität* der regelmäßigen bzw. vorfallbezogenen Überprüfung: Ein Verstoß
      gegen diese Modalität (`entsprichtAufsichtlichenAnweisungenArt16Abs2 = some false`) führt zu
      `.nein`, während ein bloßes Art.-6-Abs.-5-Anlassmerkmal ohne Vorfall und bei gewahrter
      Modalität keinen eigenständigen Verstoß nach Art. 16 Abs. 2 begründet (`.offen`). -/
theorem art16_abs2_aufsichtsanweisung_modalitaet_kein_trigger :
    let voll : RisikomanagementEinordnung := ⟨.ja, .nein, .nein⟩
    let art16 : RisikomanagementEinordnung := ⟨.ja, .ja, .nein⟩
    let vollNurTestfeststellung : UeberpruefungsSachverhalt :=
      ⟨voll, ⟨6, 0⟩, some false, some true, some false, some true⟩
    let art16NurTestfeststellungModalitaetOk : UeberpruefungsSachverhalt :=
      ⟨art16, ⟨6, 0⟩, some false, some true, some false, some true⟩
    let art16ModalitaetVerletzt : UeberpruefungsSachverhalt :=
      ⟨art16, ⟨6, 0⟩, some false, some false, some false, some false⟩
    let art16NachVorfallOhnePruefung : UeberpruefungsSachverhalt :=
      ⟨art16, ⟨6, 0⟩, some true, some false, some false, some true⟩
    ueberpruefungIktRahmenEingehalten vollNurTestfeststellung = .nein ∧
    ueberpruefungIktRahmenEingehalten art16NurTestfeststellungModalitaetOk = .offen ∧
    ueberpruefungIktRahmenEingehalten art16ModalitaetVerletzt = .nein ∧
    ueberpruefungIktRahmenEingehalten art16NachVorfallOhnePruefung = .nein :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Geografische Schwelle Art. 18 Abs. 1 Buchst. c: genau 2 Mitgliedstaaten genügen nicht (`false`),
    ab 3 Mitgliedstaaten greift die Hervorhebung (`true`). -/
theorem art18_abs1_c_grenze_zwei_vs_drei_ms :
    grenzueberschreitendMehrAlsZweiMs 2 = false ∧
    grenzueberschreitendMehrAlsZweiMs 3 = true := ⟨rfl, rfl⟩

/-- Beispiel-Sachverhalt eines schwerwiegenden IKT-Vorfalls bei einem Kreditinstitut. -/
def beispielSchwerwiegenderVorfall : VorfallSachverhalt where
  kategorie := .kreditinstitut
  ereignisArt := .iktVorfall
  betrifftKritischeOderWichtigeFunktion := some true
  rtsWesentlichkeitsschwelleErreicht := some true
  erheblicheCyberbedrohungNachRts := some false
  bedrohungRelevantFuerFinanzsystemOderKunden := some false
  auswirkungAufFinanzielleKundeninteressen := some true
  kenntnisErlangt := some true
  kundenSchutzmassnahmenErforderlich := none
  betroffeneMitgliedstaaten := 3
  bedeutendesKreditinstitutSsm := some true
  mitgliedstaatVerlangtDoppelmeldungNis2 := some false
  meldepflichtAusgelagert := true
  auslagerungSektorrechtlichZulaessig := some true
  verletzungPersonenbezogenerDaten := some true
  risikoFuerRechteNatuerlicherPersonen := some true

/-- Erhebliche Cyberbedrohung ist nach Art. 19 Abs. 1 niemals meldepflichtig, sondern nach
    Art. 19 Abs. 2 freiwillig meldbar. -/
theorem cyberbedrohung_freiwillig_nicht_zwingend :
    let bedrohung : VorfallSachverhalt := {
      beispielSchwerwiegenderVorfall with
      ereignisArt := .cyberbedrohung
      erheblicheCyberbedrohungNachRts := some true
      bedrohungRelevantFuerFinanzsystemOderKunden := some true
    }
    meldepflichtZwingendArt19Abs1 bedrohung = .nein ∧
    freiwilligeMeldungZulaessigArt19Abs2 bedrohung = .ja := ⟨rfl, rfl⟩

/-- Kundeninformation nach Art. 19 Abs. 3 UAbs. 1 greift bei schwerwiegendem Vorfall nur, wenn
    finanzielle Interessen der Kunden berührt sind; fehlen diese, ist das Ergebnis `.nein`. -/
theorem kundeninfo_art19_abs3_haengt_an_finanziellen_interessen :
    kundenInformationspflichtArt19Abs3 beispielSchwerwiegenderVorfall = .ja ∧
    kundenInformationspflichtArt19Abs3
      { beispielSchwerwiegenderVorfall with auswirkungAufFinanzielleKundeninteressen := some false } =
      .nein := ⟨rfl, rfl⟩

/-- Abschlussmeldung nach Art. 19 Abs. 4 Buchst. c ist unabhängig davon fällig, ob bereits
    Minderungsmaßnahmen getroffen wurden oder nicht. -/
theorem abschlussmeldung_unabhaengig_von_minderungsmassnahmen
    (m : MeldeStufenSachverhalt) (hm : m.stufe = .abschlussmeldung)
    (hu : m.ursachenanalyseAbgeschlossen = some true)
    (hb : m.tatsaechlicheAuswirkungenBezifferbar = some true) :
    meldeStufeAusgeloestArt19Abs4 { m with minderungsmassnahmenGetroffen := false } = .ja ∧
    meldeStufeAusgeloestArt19Abs4 { m with minderungsmassnahmenGetroffen := true } = .ja := by
  simp [meldeStufeAusgeloestArt19Abs4, hm, hu, hb, ergebnisUnd, vonOption]

/-- Ohne RTS-Fristenparameter bleibt die Fristprüfung im Level-1-Text des Art. 19 Abs. 4 stets
    ehrlich `.offen`, da DORA anders als NIS-2 Art. 23 und DSGVO Art. 33 keine Primärrechts-Stunden
    festlegt. -/
theorem level1_art19_abs4_ohne_rts_frist_stets_offen
    (m : MeldeStufenSachverhalt) (h : m.rtsFristStunden = none) :
    meldeFristEingehaltenArt19Abs4 m = .offen := by
  simp [meldeFristEingehaltenArt19Abs4, h]

/-- Invarianz der Meldepflicht bei Auslagerung (Art. 19 Abs. 1 und Abs. 5): Ob ein Finanzunternehmen
    seine Meldeprozesse an einen Drittdienstleister auslagert oder selbst ausführt, verändert weder
    das Bestehen seiner zwingenden Meldepflicht (Art. 19 Abs. 1) noch seine Kundeninformationspflicht
    (Art. 19 Abs. 3); zugleich bleibt die Auslagerung selbst nur bei sektorrechtlicher Zulässigkeit
    statthaft (Art. 19 Abs. 5 Satz 1). -/
theorem auslagerung_aendert_meldepflicht_nicht (v : VorfallSachverhalt) :
    meldepflichtZwingendArt19Abs1 { v with meldepflichtAusgelagert := true } =
      meldepflichtZwingendArt19Abs1 { v with meldepflichtAusgelagert := false } ∧
    kundenInformationspflichtArt19Abs3 { v with meldepflichtAusgelagert := true } =
      kundenInformationspflichtArt19Abs3 { v with meldepflichtAusgelagert := false } ∧
    meldeAuslagerungZulaessigArt19Abs5
      { v with meldepflichtAusgelagert := true, auslagerungSektorrechtlichZulaessig := some false } =
      .nein := by
  refine ⟨?_, ?_, rfl⟩
  · cases v.ereignisArt <;> simp [meldepflichtZwingendArt19Abs1,
      istSchwerwiegenderMeldepflichtigerVorfall]
  · cases v.ereignisArt <;> simp [kundenInformationspflichtArt19Abs3,
      istSchwerwiegenderMeldepflichtigerVorfall]

/-- Art. 23 erstreckt Kapitel III auf nicht-IKT-bezogene zahlungsbezogene Vorfälle ausschließlich
    für Art.-2-Abs.-1-Buchst.-a–d-Institute (z. B. Zahlungsinstitut `.ja`, Wertpapierfirma `.nein`). -/
theorem art23_zahlungsvorfall_nur_fuer_a_bis_d :
    let zahlungsVorfall (kat : FinanzunternehmenKategorie) : VorfallSachverhalt := {
      beispielSchwerwiegenderVorfall with
      kategorie := kat
      ereignisArt := .nichtIktZahlungsvorfall
    }
    meldepflichtZwingendArt19Abs1 (zahlungsVorfall .zahlungsinstitut) = .ja ∧
    meldepflichtZwingendArt19Abs1 (zahlungsVorfall .wertpapierfirma) = .nein := ⟨rfl, rfl⟩

/-- DORA verdrängt DSGVO Art. 33 nicht: Ein schwerwiegender IKT-Vorfall mit riskanter Verletzung
    personenbezogener Daten löst sowohl DORA Art. 19 Abs. 1 als auch DSGVO Art. 33 Abs. 1 aus. -/
theorem dora_verdraengt_nicht_dsgvo_art33 :
    meldepflichtZwingendArt19Abs1 beispielSchwerwiegenderVorfall = .ja ∧
    parallelMeldepflichtDsgvoArt33 beispielSchwerwiegenderVorfall = .ja := ⟨rfl, rfl⟩

/-- Nationale Doppelmeldepflicht nach Art. 19 Abs. 1 UAbs. 6 durchbricht die einheitliche
    Finanzaufsichts-Meldung und verlangt parallele Übermittlung an NIS-2-Behörden bzw. CSIRT. -/
theorem art19_abs1_uabs6_doppelmeldung_durchbricht_single_reporting :
    bestimmeMeldeEmpfaengerArt19 beispielSchwerwiegenderVorfall =
      .nationaleBehoerdeMitEzbWeiterleitung ∧
    bestimmeMeldeEmpfaengerArt19
      { beispielSchwerwiegenderVorfall with mitgliedstaatVerlangtDoppelmeldungNis2 := some true } =
      .ezbWeiterleitungUndDoppelmeldungNis2 := ⟨rfl, rfl⟩

/-- Die Frist für den Machbarkeitsbericht zu einer einheitlichen EU-Plattform (Art. 21 Abs. 3) fällt
    exakt auf den Geltungsbeginn der DORA (Art. 64): Zum Geltungsbeginn besteht noch kein EU-Hub. -/
theorem art21_bericht_frist_gleich_geltungsbeginn :
    euPlattformBerichtFristDatum = geltungsbeginnDatum := rfl

/-- Freiwilliger Informationsaustausch nach Art. 45 erfordert alle drei Voraussetzungen des Abs. 1
    Buchst. a–c sowie für volle Konformität die Behördenmitteilung nach Abs. 3. -/
theorem art45_informationsaustausch_kumulativ :
    let ok : InformationsaustauschSachverhaltArt45 :=
      ⟨some true, some true, some true, some true⟩
    let ohneMitteilung : InformationsaustauschSachverhaltArt45 :=
      ⟨some true, some true, some true, some false⟩
    let ohneDsgvo : InformationsaustauschSachverhaltArt45 :=
      ⟨some true, some true, some false, some true⟩
    informationsaustauschVollKonformArt45 ok = .ja ∧
    informationsaustauschZulaessigArt45Abs1 ohneMitteilung = .ja ∧
    informationsaustauschVollKonformArt45 ohneMitteilung = .nein ∧
    informationsaustauschZulaessigArt45Abs1 ohneDsgvo = .nein := ⟨rfl, rfl, rfl, rfl⟩

end EuLawLean.DORA
