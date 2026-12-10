import EuLawLean.CPC.GeltungUndBefugnisse

/-!
# CPC-Verordnung: Amtshilfe, Koordinierte Aktionen, Warnmeldungen und Datenbank-Speicherfrist (Art. 11–28, 33, 35 VO (EU) 2017/2394)

Fassung: Konsolidierte Fassung vom 12. 9. 2026 (`02017R2394-20260912`) der Verordnung (EU)
2017/2394 (CPC-VO); ergänzend Erstfassung ABl. L 345 vom 27. 12. 2017, S. 1 (`32017R2394`)
ausschließlich für Erwägungsgründe (ErwG 22, 26, 27, 29, 30, 31, 36, 41).

Quellen- und Geltungshinweise (streng anhand `02017R2394-20260912`):
* **Ausschluss von Kapitel III für Verstöße innerhalb der Union (Art. 2 Abs. 10) vs. Amtshilfe in
  koordinierten Aktionen (Art. 19 Abs. 2) und EBA-Beobachterrolle (Art. 23 Abs. 3):** Für Verstöße
  innerhalb der Union gegen die Wohnimmobilienkredit-RL 2014/17/EU und die Zahlungskonten-RL
  2014/92/EU gilt der bilaterale Amtshilfemechanismus des Kapitels III (Art. 11–14) nicht; bei
  weitverbreiteten Verstößen nach Kapitel IV erlaubt Art. 19 Abs. 2 hingegen die Nutzung des
  Amtshilfemechanismus, und der Koordinator lädt die Europäische Bankenaufsichtsbehörde (EBA) als
  Beobachter ein.
* **Binnenverweis-Asymmetrie in Art. 18 Abs. 1 Buchst. b:** Als Ablehnungsgrund für die Teilnahme an
  einer koordinierten Aktion nennt Buchst. b den Beginn nationaler Durchsetzungsbefugnisse „vor der
  Abgabe einer Warnmeldung gemäß **Artikel 17 Absatz 3**“ — obwohl Art. 17 Abs. 3 ausschließlich die
  Kommissionsunterrichtung bei einem weitverbreiteten Verstoß **mit Unions-Dimension** betrifft,
  nicht jedoch gewöhnliche weitverbreitete Verstöße (deren Warnmeldung auf Art. 16 Abs. 1 / Art. 26
  beruht). Dies wird über `LesartArt18Abs1BuchstB` ehrlich abgebildet.
* **Grammatikversehen in der deutschen Fassung des Art. 27 Abs. 1 Satz 2:** Der amtliche Text
  lautet „Jeder Mitgliedstaat übermitteln der Kommission unverzüglich die Liste dieser
  Einrichtungen“; das wörtliche Zitat gibt die amtliche Fassung originalgetreu wieder.

Modelliert:
* **Kapitel III — Amtshilfe (Art. 11–14 i. V. m. Art. 2 Abs. 10 und Art. 19 Abs. 2):**
  - Auskunftsersuchen (Art. 11 Abs. 1): **30-Tage-Höchstfrist** bzw. abweichend vereinbarte Frist
    sowie ausdrückliche Prüfung von „unverzüglich“ (`Option Bool`);
  - Durchsetzungsersuchen (Art. 12 Abs. 1–2): **kalender- und tagesgenaue 6-Monats-Höchstfrist**
    (`JJJJMMTT` über `addiereMonateDatum`) sowie „unverzüglich“ (`Option Bool`) vorbehaltlich
    besonderer Verzögerungsgründe (`.offen` bei unbestimmter Begründung);
  - Ablehnungsgründe (Art. 14 Abs. 1–2): abschließende Kataloge mit sauber getrenntem
    Zusagen-Friststatus (`ZusagenStatusArt14Abs2BuchstE`) und zwei benannten Lesarten zur
    Reichweite der Rückausnahme des Art. 14 Abs. 2 UAbs. 2 (`LesartArt14Abs2UAbs2`).
* **Kapitel IV — Koordinierte Aktionen (Art. 15–25):**
  - Einvernehmlichkeitsgrundsatz (Art. 15), Einleitung und Koordinatorbenennung einschl.
    **Kommissions-Auffangkoordination** bei fehlender Einigung (Art. 17 Abs. 2 Satz 2) und
    **zwingender Kommissionskoordination** bei Unions-Dimension (Art. 17 Abs. 4) sowie
    **kalender- und tagesgenauer 1-Monats-Ermittlungsfrist** nach Kommissionsunterrichtung
    (Art. 17 Abs. 3);
  - Ablehnungsgründe gegen die Teilnahme (Art. 18 Abs. 1 Buchst. a–e; Ressourcenmangel genügt
    nach ErwG 26 niemals!), Amtshilfe in koordinierten Aktionen (Art. 19 Abs. 2), Gemeinsamer
    Standpunkt mit Anhörungs- und Sprachenrecht des Unternehmers (Art. 19 Abs. 3–4, Art. 25),
    Zusagenprüfung (Art. 20 Abs. 3), Regelbeispiele für koordinierte Durchsetzungsmaßnahmen
    (Art. 21 Abs. 1 Buchst. a–e: „insbesondere angezeigt“, daher `.offen` statt `.nein` außerhalb
    der Regelbeispiele), Abschluss (Art. 22) und EBA-Beobachterrolle (Art. 23 Abs. 3).
* **Kapitel V–VI — Warnmeldungen, externe Warnmeldungen und 5-Jahres-Höchstspeicherfrist
  (Art. 26–28, 33, 35 Abs. 1–3):**
  - Behörden- und Kommissionswarnmeldungen (Art. 26), Informationsaustausch über nationale
    Maßnahmen (Art. 28);
  - **Externe Warnmeldungen (Art. 27):** Mitgliedstaatliche Ermächtigung (Abs. 1 mit
    Unbestimmtheitsvorbehalt „nicht gerechtfertigt“ und Fachwissen → `.offen`),
    Kommissionsermächtigung auf Unionsebene (Abs. 2, sauber getrennt nach materieller
    Ermächtigungspflicht und Verfahrensvoraussetzung der Mitgliedstaaten-Konsultation),
    **ausdrückliche Unverbindlichkeit für Behörden** (Abs. 3 Satz 1 im Kontrast zur
    Ermittlungspflicht aus Art. 17 Abs. 3) sowie **Datenbankzugriff** der Behörden/Kommission vs.
    Ausschluss externer Warnstellen (Art. 35 Abs. 1 vs. Abs. 2 Satz 2);
  - **5-Jahres-Höchstspeicherfrist in der elektronischen Datenbank (Art. 35 Abs. 3 UAbs. 2):**
    Tagesgenaue harte Obergrenze von 5 Jahren ab dem Auslösedatum (Buchst. a–c), sofortige
    Löschung bei unbegründeter Warnmeldung (Abs. 3 UAbs. 1) und Erforderlichkeitsvorbehalt
    innerhalb der 5 Jahre (`.offen`).

Lesarten:
* `LesartArt14Abs2UAbs2`: Zur Reichweite der Rückausnahme des Art. 14 Abs. 2 UAbs. 2 bei
  nicht fristgerechter Erfüllung akzeptierter Unternehmerzusagen:
  - `.nurBuchstE`: entzieht allein den Ablehnungsgrund Buchst. e; sonstige unabhängige Gründe
    (Buchst. a–d) bleiben unberührt;
  - `.ganzesDurchsetzungsersuchen`: streng am Wortlaut („muss jedoch dem Durchsetzungsersuchen nach
    Artikel 12 Folge leisten“) wird jede Ablehnung des Durchsetzungsersuchens gesperrt.
* `LesartArt18Abs1BuchstB`: Zur Nennung allein des Art. 17 Abs. 3 in Art. 18 Abs. 1 Buchst. b bei
  einer gewöhnlichen koordinierten Aktion ohne Unions-Dimension:
  - `.wortlautNurArt17Abs3Warnmeldung`: strenge Wortlautbindung an Art. 17 Abs. 3 (vorheriger
    Durchsetzungsbeginn sperrt nur bei Kommissionswarnmeldung mit Unions-Dimension, nicht ohne
    Verwaltungsentscheidung bei gewöhnlicher koordinierter Aktion);
  - `.systematischAuchArt16Abs1Warnmeldung`: systematische Erstreckung auf Warnmeldungen nach
    Art. 16 Abs. 1 / Art. 26 (vgl. ErwG 27).

Nicht modelliert:
* Standardformulare, interne Datenbank-Durchführungsrechtsakte (Art. 13 Abs. 3, Art. 35 Abs. 4),
  Sweeps-Organisation (Art. 29), Beamtenaustausch (Art. 31), Drittlandabkommen (Art. 32),
  Auslagenverzicht (Art. 36) und zweijährige Durchsetzungsprioritäten (Art. 37).
-/

namespace EuLawLean.CPC

open EuLawLean

/-! ## Gesetzliche Fristenkonstanten (Kapitel III, IV und VI) -/

/-- Standardfrist für die Beantwortung von Auskunftsersuchen nach Art. 11 Abs. 1: **30 Tage**
    (sofern nichts anderes vereinbart wurde). -/
def fristAuskunftsersuchenStandardTage : Nat := 30

/-- Regelfrist für die Ergreifung von Durchsetzungsmaßnahmen nach Art. 12 Abs. 1: **6 Monate**
    nach Eingang des Ersuchens (sofern keine besonderen Verzögerungsgründe vorgebracht werden). -/
def fristDurchsetzungsersuchenStandardMonate : Nat := 6

/-- Frist für die Mitteilung der Ermittlungsergebnisse nach Kommissionsunterrichtung über einen
    mutmaßlichen weitverbreiteten Verstoß mit Unions-Dimension (Art. 17 Abs. 3): **1 Monat**. -/
def fristErmittlungUnionsDimensionMonate : Nat := 1

/-- Harte Höchstspeicherfrist für Verstoßdaten in der elektronischen Datenbank nach Art. 35 Abs. 3
    UAbs. 2: **5 Jahre** (`60` Kalendermonate) ab dem jeweiligen Auslöseereignis (Buchst. a–c). -/
def hoechstspeicherfristDatenbankJahre : Nat := 5

/-- Schaltjahresprüfung im gregorianischen Kalender. -/
def istSchaltjahr (jahr : Nat) : Bool :=
  (jahr % 4 == 0 && jahr % 100 != 0) || jahr % 400 == 0

/-- Anzahl der Kalendertage eines Monats (`1`–`12`) im angegebenen Jahr. -/
def tageImMonat (jahr monat : Nat) : Nat :=
  match monat with
  | 1 | 3 | 5 | 7 | 8 | 10 | 12 => 31
  | 4 | 6 | 9 | 11 => 30
  | 2 => if istSchaltjahr jahr then 29 else 28
  | _ => 30

/-- Kalender- und tagesgenaue Addition von `monate` Kalendermonaten auf ein Datum im Format
    `JJJJMMTT` (entsprechend Art. 3 Abs. 2 Buchst. c VO (EWG, Euratom) Nr. 1182/71: gleicher
    Kalendertag im Zielmonat; existiert dieser Tag nicht — z. B. 31. Januar + 1 Monat —, gilt der
    letzte Tag des Zielmonats). -/
def addiereMonateDatum (startDatum : DatumZahl) (monate : Nat) : DatumZahl :=
  let jahr := startDatum / 10000
  let monat := (startDatum % 10000) / 100
  let tag := startDatum % 100
  let gesamtMonate0 := (monat - 1) + monate
  let zielJahr := jahr + gesamtMonate0 / 12
  let zielMonat := (gesamtMonate0 % 12) + 1
  let zielTag := min tag (tageImMonat zielJahr zielMonat)
  zielJahr * 10000 + zielMonat * 100 + zielTag

/-- Exakte Addition von 5 Kalenderjahren (`60` Monaten) auf eine `JJJJMMTT`-Datumzahl
    (einschließlich korrekter Behandlung des Schalttags 29. Februar → 28. Februar fünf Jahre
    später). -/
def fristendeFuenfJahreDatum (ausloeseDatum : DatumZahl) : DatumZahl :=
  addiereMonateDatum ausloeseDatum (hoechstspeicherfristDatenbankJahre * 12)

/-! ## Wörtliche Zitate (`02017R2394-20260912`, Erwägungsgründe aus `32017R2394`) -/

def erwg22 : Zitat := zitat "32017R2394" "ErwG 22"
  "Die angeforderten Informationen sollten innerhalb der in dieser Verordnung gesetzten Fristen \
  bereitgestellt werden, und die erforderlichen Ermittlungs- und Durchsetzungsmaßnahmen sollten \
  zügig ergriffen werden. Die zuständigen Behörden sollten Informations- und Durchsetzungsersuchen \
  innerhalb bestimmter Fristen beantworten, sofern nichts anderes vereinbart wurde."

def erwg26 : Zitat := zitat "32017R2394" "ErwG 26"
  "Allerdings sollten fehlende verfügbare Ressourcen der von diesem Verstoß betroffenen zuständigen \
  Behörde nicht als berechtigter Grund für die Nichtteilnahme an einer koordinierten Aktion gelten."

def erwg27 : Zitat := zitat "32017R2394" "ErwG 27"
  "Gleichzeitig sollte die zuständige Behörde jedoch weiterhin verpflichtet sein, ihre Ermittlungs- \
  und Durchsetzungstätigkeiten im Rahmen der koordinierten Aktion mit anderen von diesem Verstoß \
  betroffenen zuständigen Behörden zu koordinieren, es sei denn, dass auf nationaler Ebene \
  außerhalb des Rahmens der koordinierten Aktion erlassene Durchsetzungsmaßnahmen und \
  Verwaltungsentscheidungen voraussichtlich für die rasche und wirksame Einstellung oder \
  Untersagung des weitverbreiteten Verstoßes oder des weitverbreiteten Verstoßes mit \
  Unions-Dimension sorgen werden. Dabei sollten unter Verwaltungsentscheidungen Entscheidungen \
  verstanden werden, mit denen die Maßnahmen zur Einstellung oder Untersagung des Verstoßes \
  umgesetzt werden. In diesen Ausnahmefällen sollten die zuständigen Behörden berechtigt sein, die \
  Teilnahme an der koordinierten Aktion abzulehnen."

def erwg29 : Zitat := zitat "32017R2394" "ErwG 29"
  "Eine koordinierte Aktion gegen einen weitverbreiteten Verstoß mit Unions-Dimension sollte stets \
  von der Kommission koordiniert werden."

def erwg30 : Zitat := zitat "32017R2394" "ErwG 30"
  "Der gemeinsame Standpunkt sollte keine bindende Entscheidung der zuständigen Behörden \
  darstellen. Er sollte hingegen dem Adressaten die Möglichkeit geben, zu den Sachverhalten, die \
  Gegenstand des gemeinsamen Standpunkts sind, Stellung zu nehmen."

def erwg31 : Zitat := zitat "32017R2394" "ErwG 31"
  "Im Zusammenhang mit weitverbreiteten Verstößen oder mit weitverbreiteten Verstößen mit \
  Unions-Dimension sollten die Verteidigungsrechte der Unternehmer gewahrt werden. Das erfordert \
  insbesondere, dem Unternehmer das Recht auf Gehör zu gewähren, und in dem Verfahren die \
  Amtssprache oder eine der für amtliche Zwecke verwendeten Amtssprachen des Mitgliedstaats, in dem \
  der Unternehmer seinen Geschäfts- oder Wohnsitz hat, zu verwenden."

def erwg36 : Zitat := zitat "32017R2394" "ErwG 36"
  "Mitgliedstaaten könnten hinreichende Gründe dafür haben, solche Einrichtungen nicht zu diesen \
  Aktionen zu ermächtigen. In diesem Zusammenhang sollte ein Mitgliedstaat, der beschließt, eine \
  dieser Einrichtungen nicht zur Abgabe externer Warnmeldungen zu ermächtigen, eine Erklärung mit \
  einer rechtfertigenden Begründung abgeben."

def erwg41 : Zitat := zitat "32017R2394" "ErwG 41"
  "Die zwischen den zuständigen Behörden ausgetauschten Informationen sollten strengen Vorschriften \
  über Vertraulichkeit und Berufs- und Geschäftsgeheimnisse unterliegen, damit Ermittlungen nicht \
  beeinträchtigt werden oder der Ruf der Unternehmer nicht ungerechterweise geschädigt wird."

def art11_1 : Zitat := zitat "02017R2394-20260912" "Art. 11 Abs. 1"
  "Eine ersuchte Behörde erteilt auf Ersuchen einer ersuchenden Behörde dieser unverzüglich, auf \
  jeden Fall aber innerhalb von 30 Tagen, sofern nichts anderes vereinbart wurde, alle relevanten \
  Auskünfte, die erforderlich sind, um festzustellen, ob ein Verstoß innerhalb der Union \
  stattgefunden hat oder gerade stattfindet, und um die Einstellung dieses Verstoßes zu bewirken."

def art12_1 : Zitat := zitat "02017R2394-20260912" "Art. 12 Abs. 1"
  "Die ersuchte Behörde entscheidet über die angemessenen Durchsetzungsmaßnahmen, die erforderlich \
  sind, um die Einstellung oder Untersagung des Verstoßes innerhalb der Union zu bewirken, und \
  ergreift diese unverzüglich, spätestens jedoch sechs Monate nach Eingang des Ersuchens, sofern \
  sie keine besonderen Gründe für eine Verzögerung vorbringt."

def art12_2 : Zitat := zitat "02017R2394-20260912" "Art. 12 Abs. 2"
  "Die ersuchte Behörde benachrichtigt unverzüglich mittels der elektronischen Datenbank nach \
  Artikel 35 die ersuchende Behörde, die zuständigen Behörden der anderen Mitgliedstaaten und die \
  Kommission über die getroffenen Maßnahmen und deren Wirkung auf den Verstoß innerhalb der Union"

def art13_1 : Zitat := zitat "02017R2394-20260912" "Art. 13 Abs. 1"
  "In Amtshilfeersuchen erteilt die ersuchende Behörde die Auskünfte, die benötigt werden, damit \
  die ersuchte Behörde das Ersuchen erfüllen kann, einschließlich des gesamten erforderlichen \
  Beweismaterials, das nur in dem Mitgliedstaat der ersuchenden Behörde verfügbar ist."

def art14_1 : Zitat := zitat "02017R2394-20260912" "Art. 14 Abs. 1"
  "Eine ersuchte Behörde kann ein Auskunftsersuchen nach Artikel 11 ablehnen, wenn eine oder \
  mehrere der folgenden Voraussetzungen erfüllt sind: a) Nach Konsultation der ersuchenden Behörde \
  liegt es nahe, dass die ersuchende Behörde die ersuchten Auskünfte nicht benötigt, um \
  festzustellen, ob ein Verstoß innerhalb der Union stattgefunden hat oder gerade stattfindet, oder \
  um festzustellen, ob ein begründeter Verdacht vorliegt, dass es zu einem Verstoß kommen kann; b) \
  die ersuchende Behörde ist nicht damit einverstanden, dass die Auskünfte unter die Vorschriften \
  über Vertraulichkeit und Berufs- und Geschäftsgeheimnisse nach Artikel 33 fallen; c) vor den \
  Justizbehörden in dem Mitgliedstaat der ersuchten oder dem der ersuchenden Behörde wurden bereits \
  strafrechtliche Ermittlungen oder Gerichtsverfahren gegen denselben Unternehmer in Verbindung mit \
  demselben Verstoß innerhalb der Union eingeleitet."

def art14_2 : Zitat := zitat "02017R2394-20260912" "Art. 14 Abs. 2"
  "Eine ersuchte Behörde kann ein Durchsetzungsersuchen nach Artikel 12 nach einer Konsultation mit \
  der ersuchenden Behörde ablehnen, wenn eine oder mehrere der folgenden Voraussetzungen erfüllt \
  sind:"

def art14_2_e : Zitat := zitat "02017R2394-20260912" "Art. 14 Abs. 2 Buchst. e"
  "die ersuchte Behörde hat Zusagen des Unternehmers akzeptiert, den Verstoß innerhalb der Union \
  innerhalb einer bestimmten Frist einzustellen, und diese Frist ist noch nicht abgelaufen."

def art14_2_uabs2 : Zitat := zitat "02017R2394-20260912" "Art. 14 Abs. 2"
  "Die ersuchte Behörde muss jedoch dem Durchsetzungsersuchen nach Artikel 12 Folge leisten, wenn \
  der Unternehmer seine Zusagen gemäß Unterabsatz 1 Buchstabe e innerhalb der Frist nicht erfüllt."

def art14_4 : Zitat := zitat "02017R2394-20260912" "Art. 14 Abs. 4"
  "Im Falle einer Meinungsverschiedenheit zwischen der ersuchenden Behörde und der ersuchten \
  Behörde kann die ersuchende Behörde oder die ersuchte Behörde die Angelegenheit an die Kommission \
  weiterleiten, die dazu unverzüglich eine Stellungnahme abgibt. Wenn die Angelegenheit nicht an \
  sie weitergeleitet wird, kann die Kommission dennoch von Amts wegen eine Stellungnahme abgeben."

def art15 : Zitat := zitat "02017R2394-20260912" "Art. 15"
  "In Angelegenheiten nach diesem Kapitel handeln die betroffenen zuständigen Behörden einvernehmlich."

def art16_1 : Zitat := zitat "02017R2394-20260912" "Art. 16 Abs. 1"
  "Besteht ein begründeter Verdacht, dass ein weitverbreiteter Verstoß oder ein weitverbreiteter \
  Verstoß mit Unions-Dimension stattfindet, so informieren die von diesem Verstoß betroffenen \
  zuständigen Behörden und die Kommission einander sowie die von diesem Verstoß betroffenen \
  zentralen Verbindungsstellen unverzüglich durch die Abgabe von Warnmeldungen gemäß Artikel 26."

def art16_4 : Zitat := zitat "02017R2394-20260912" "Art. 16 Abs. 4"
  "Unbeschadet des Absatzes 2 beeinträchtigt die Anwendung dieser Verordnung nicht die Durchführung \
  nationaler Ermittlungs- und Durchsetzungstätigkeiten durch die zuständigen Behörden im \
  Zusammenhang mit demselben Verstoß durch denselben Unternehmer."

def art17_1 : Zitat := zitat "02017R2394-20260912" "Art. 17 Abs. 1"
  "Besteht ein begründeter Verdacht auf einen weitverbreiteten Verstoß, so leiten die von dem \
  Verstoß betroffenen zuständigen Behörden eine koordinierte Aktion ein, die auf einer Vereinbarung \
  zwischen ihnen beruht. Die Einleitung der koordinierten Aktion wird den von dem Verstoß \
  betroffenen zentralen Verbindungsstellen und der Kommission unverzüglich mitgeteilt."

def art17_2 : Zitat := zitat "02017R2394-20260912" "Art. 17 Abs. 2"
  "Die von dem vermuteten weitverbreiteten Verstoß betroffenen zuständigen Behörden benennen eine \
  von dem vermuteten weitverbreiteten Verstoß betroffene zuständige Behörde als Koordinator. Können \
  diese zuständigen Behörden keine Einigung über die Benennung erzielen, so übernimmt die \
  Kommission die Rolle des Koordinators."

def art17_3 : Zitat := zitat "02017R2394-20260912" "Art. 17 Abs. 3"
  "Hat die Kommission den begründeten Verdacht auf einen weitverbreiteten Verstoß mit \
  Unions-Dimension, so unterrichtet sie unverzüglich gemäß Artikel 26 die zuständigen Behörden und \
  die zentralen Verbindungsstellen, die von dem mutmaßlichen Verstoß betroffen sind. Die Kommission \
  gibt in der Unterrichtung die Gründe an, die eine mögliche koordinierte Aktion rechtfertigen. Die \
  von dem mutmaßlichen weitverbreiteten Verstoß mit Unions-Dimension betroffenen zuständigen \
  Behörden führen auf der Grundlage von Informationen, die ihnen vorliegen oder leicht zugänglich \
  sind, geeignete Ermittlungen durch. Die von dem mutmaßlichen weitverbreiteten Verstoß mit \
  Unions-Dimension betroffenen zuständigen Behörden teilen die Ergebnisse ihrer Ermittlungen gemäß \
  Artikel 26 den anderen zuständigen Behörden, den von dem Verstoß betroffenen zentralen \
  Verbindungsstellen und der Kommission innerhalb eines Monats nach Datum der Unterrichtung durch \
  die Kommission mit."

def art17_4 : Zitat := zitat "02017R2394-20260912" "Art. 17 Abs. 4"
  "Die koordinierten Aktionen gemäß Absatz 3 werden von der Kommission koordiniert."

def art17_5 : Zitat := zitat "02017R2394-20260912" "Art. 17 Abs. 5"
  "Eine zuständige Behörde schließt sich der koordinierten Aktion an, wenn sich im Zuge der \
  koordinierten Aktion herausstellt, dass sie von dem weitverbreiteten Verstoß oder dem \
  weitverbreiteten Verstoß mit Unions-Dimension betroffen ist."

def art18_1 : Zitat := zitat "02017R2394-20260912" "Art. 18 Abs. 1"
  "Eine zuständige Behörde kann die Teilnahme an einer koordinierten Aktion aus einem der folgenden \
  Gründe ablehnen: a) gegen denselben Unternehmer wurden wegen desselben Verstoßes im Mitgliedstaat \
  der zuständigen Behörde bereits strafrechtliche Ermittlungen oder ein Gerichtsverfahren \
  eingeleitet, ist bereits ein Urteil ergangen oder liegt bereits ein gerichtlicher Vergleich vor; \
  b) die Ausübung der erforderlichen Durchsetzungsbefugnisse wurde bereits vor der Abgabe einer \
  Warnmeldung gemäß Artikel 17 Absatz 3 eingeleitet oder eine Verwaltungsentscheidung ist wegen \
  desselben Verstoßes gegen denselben Unternehmer im Mitgliedstaat der zuständigen Behörde ergangen, \
  um die rasche und wirksame Einstellung oder Untersagung des weitverbreiteten Verstoßes oder des \
  weitverbreiteten Verstoßes mit Unions-Dimension zu bewirken;"

def art18_1_c_e : Zitat := zitat "02017R2394-20260912" "Art. 18 Abs. 1 Buchst. c–e"
  "c) aus der angemessenen Ermittlung geht hervor, dass die tatsächlichen oder potenziellen \
  Auswirkungen des mutmaßlichen weitverbreiteten Verstoßes oder weitverbreiteten Verstoßes mit \
  Unions-Dimension im Mitgliedstaat der zuständigen Behörde vernachlässigbar sind und die \
  zuständige Behörde daher keine Durchsetzungsmaßnahmen ergreifen muss; d) der betreffende \
  weitverbreitete Verstoß oder der weitverbreitete Verstoß mit Unions-Dimension hat nicht im \
  Mitgliedstaat der zuständigen Behörde stattgefunden, und daher muss die zuständige Behörde keine \
  Durchsetzungsmaßnahmen ergreifen; e) die zuständige Behörde hat Zusagen des für den \
  weitverbreiteten Verstoß oder den weitverbreiteten Verstoß mit Unions-Dimension verantwortlichen \
  Unternehmers akzeptiert, den Verstoß im Mitgliedstaat der zuständigen Behörde einzustellen, und \
  diese Zusagen wurden erfüllt, weshalb die zuständige Behörde keine Durchsetzungsmaßnahmen \
  ergreifen muss."

def art19_2 : Zitat := zitat "02017R2394-20260912" "Art. 19 Abs. 2"
  "Der Amtshilfemechanismus nach Kapitel III darf genutzt werden, wenn er erforderlich ist, um \
  insbesondere das notwendige Beweismaterial und andere Informationen aus anderen als den durch die \
  koordinierte Aktion betroffenen Mitgliedstaaten zu beschaffen oder um sicherzustellen, dass der \
  betroffene Unternehmer die Durchsetzungsmaßnahmen nicht umgeht."

def art19_3_4 : Zitat := zitat "02017R2394-20260912" "Art. 19 Abs. 3 und 4"
  "Die von der koordinierten Aktion betroffenen zuständigen Behörden legen gegebenenfalls das \
  Ergebnis der Ermittlungen und die Bewertung des weitverbreiteten Verstoßes oder gegebenenfalls \
  des weitverbreiteten Verstoßes mit Unions-Dimension in einem gemeinsamen Standpunkt, auf den sie \
  sich geeinigt haben, dar. (4) Sofern nichts anderes zwischen den von der koordinierten Aktion \
  betroffenen zuständigen Behörden vereinbart ist, teilt der Koordinator den gemeinsamen Standpunkt \
  dem für den weitverbreiteten Verstoß oder den weitverbreiteten Verstoß mit Unions-Dimension \
  verantwortlichen Unternehmer mit. Der für den weitverbreiteten Verstoß oder den weitverbreiteten \
  Verstoß mit Unions-Dimension verantwortliche Unternehmer erhält die Gelegenheit, zu den \
  Sachverhalten, die Gegenstand des gemeinsamen Standpunkts sind, gehört zu werden."

def art20_3 : Zitat := zitat "02017R2394-20260912" "Art. 20 Abs. 3"
  "Wenn die Zusagen verhältnismäßig und ausreichend sind, um die Einstellung des weitverbreiteten \
  Verstoßes oder des weitverbreiteten Verstoßes mit Unions-Dimension zu bewirken, akzeptieren die \
  zuständigen Behörden die Zusagen und setzen eine Frist, innerhalb derer die Zusagen umgesetzt \
  werden müssen."

def art21_1 : Zitat := zitat "02017R2394-20260912" "Art. 21 Abs. 1"
  "Die von der koordinierten Aktion betroffenen zuständigen Behörden ergreifen im Rahmen ihrer \
  Zuständigkeit alle erforderlichen Durchsetzungsmaßnahmen gegen den für den weitverbreiteten \
  Verstoß oder den weitverbreiteten Verstoß mit Unions-Dimension verantwortlichen Unternehmer, um \
  die Einstellung oder Untersagung des weitverbreiteten Verstoßes zu bewirken. Gegebenenfalls \
  verhängen sie Sanktionen, wie beispielsweise Geldbußen oder Zwangsgelder, gegen den für den \
  weitverbreiteten Verstoß oder den weitverbreiteten Verstoß mit Unions-Dimension verantwortlichen \
  Unternehmer."

def art21_1_a_e : Zitat := zitat "02017R2394-20260912" "Art. 21 Abs. 1"
  "Durchsetzungsmaßnahmen sind insbesondere angezeigt, wenn a) eine sofortige Durchsetzungsmaßnahme \
  erforderlich ist, um die rasche und wirksame Einstellung oder Untersagung des Verstoßes zu \
  bewirken, b) nicht davon auszugehen ist, dass der Verstoß infolge der Zusagen, die der für den \
  Verstoß verantwortliche Unternehmer vorgeschlagen hat, eingestellt wird, c) der für den Verstoß \
  verantwortliche Unternehmer vor Ablauf der von den betroffenen zuständigen Behörden gesetzten \
  Frist keine Zusagen vorgeschlagen hat, d) die von dem für den Verstoß verantwortlichen \
  Unternehmer vorgeschlagenen Zusagen nicht ausreichen, um sicherzustellen, dass der Verstoß \
  eingestellt oder gegebenenfalls für die dadurch geschädigten Verbraucher Abhilfe geschaffen wird \
  oder e) der für den Verstoß verantwortliche Unternehmer die Zusagen, den Verstoß einzustellen \
  oder gegebenenfalls für die dadurch geschädigten Verbraucher Abhilfe zu schaffen, vor Ablauf der \
  Frist nach Artikel 20 Absatz 3 nicht umsetzt."

def art21_2 : Zitat := zitat "02017R2394-20260912" "Art. 21 Abs. 2"
  "Die von der koordinierten Aktion betroffenen zuständigen Behörden bemühen sich darum, \
  Durchsetzungsmaßnahmen in den von diesem Verstoß betroffenen Mitgliedstaaten gleichzeitig \
  durchzuführen."

def art22_1_2 : Zitat := zitat "02017R2394-20260912" "Art. 22 Abs. 1 und 2"
  "Die koordinierte Aktion wird abgeschlossen, wenn die von der koordinierten Aktion betroffenen \
  zuständigen Behörden zu dem Schluss gelangen, dass der weitverbreitete Verstoß oder der \
  weitverbreitete Verstoß mit Unions-Dimension in allen betroffenen Mitgliedstaaten eingestellt \
  oder untersagt wurde oder dass ein solcher Verstoß nicht begangen wurde. (2) Der Koordinator \
  informiert die Kommission, gegebenenfalls die zuständigen Behörden und die zentralen \
  Verbindungsstellen der von der koordinierten Aktion betroffenen Mitgliedstaaten unverzüglich über \
  den Abschluss der koordinierten Aktion."

def art23_2_3 : Zitat := zitat "02017R2394-20260912" "Art. 23 Abs. 2 und 3"
  "Der Koordinator haftet nicht für die Handlungen oder Unterlassungen der betroffenen zuständigen \
  Behörden bei der Ausübung der Befugnisse nach Artikel 9. (3) Wenn die koordinierten Aktionen \
  weitverbreitete Verstöße oder weitverbreitete Verstöße mit Unions-Dimension gegen die in Artikel \
  2 Absatz 10 genannten Unionsvorschriften betreffen, lädt der Koordinator die Europäische \
  Bankenaufsichtsbehörde dazu ein, eine Beobachterfunktion zu übernehmen."

def art25 : Zitat := zitat "02017R2394-20260912" "Art. 25"
  "Für die Zwecke der in diesem Kapitel beschriebenen Verfahren hat der Unternehmer das Recht, in \
  der Amtssprache oder einer der für amtliche Zwecke verwendeten Amtssprachen des Mitgliedstaats, \
  in dem der Unternehmer seinen Geschäfts- oder Wohnsitz hat, zu kommunizieren."

def art26_1_2 : Zitat := zitat "02017R2394-20260912" "Art. 26 Abs. 1 und 2"
  "Eine zuständige Behörde benachrichtigt unverzüglich die Kommission, andere zuständige Behörden \
  und zentrale Verbindungsstellen über jeden begründeten Verdacht, dass ein Verstoß nach dieser \
  Verordnung in ihrem Gebiet stattfindet, der die Verbraucherinteressen in anderen Mitgliedstaaten \
  beeinträchtigen kann. (2) Die Kommission benachrichtigt unverzüglich die betroffenen zuständigen \
  Behörden und zentralen Verbindungsstellen über jeden begründeten Verdacht, dass ein Verstoß nach \
  dieser Verordnung stattgefunden hat."

def art27_1 : Zitat := zitat "02017R2394-20260912" "Art. 27 Abs. 1"
  "Jeder Mitgliedstaat ermächtigt benannte Stellen, Europäische Verbraucherzentren, \
  Verbraucherorganisationen und -verbände sowie gegebenenfalls Unternehmerverbände, die über das \
  erforderliche Fachwissen verfügen, gegenüber den zuständigen Behörden der relevanten \
  Mitgliedstaaten und der Kommission eine Warnmeldung über vermutete Verstöße nach dieser \
  Verordnung abzugeben und die ihnen vorliegenden Informationen nach Artikel 26 Absatz 3 \
  bereitzustellen („externe Warnmeldung“), es sei denn, diese Vorgehensweise wäre nicht \
  gerechtfertigt. Jeder Mitgliedstaat übermitteln der Kommission unverzüglich die Liste dieser \
  Einrichtungen sowie etwaige Änderungen dieser Liste."

def art27_2 : Zitat := zitat "02017R2394-20260912" "Art. 27 Abs. 2"
  "Die Kommission ermächtigt nach einer Konsultation mit den Mitgliedstaaten Verbände, die \
  Verbraucherinteressen und gegebenenfalls Unternehmerinteressen auf Unionsebene vertreten, eine \
  externe Warnmeldung abzugeben."

def art27_3 : Zitat := zitat "02017R2394-20260912" "Art. 27 Abs. 3"
  "Die zuständigen Behörden sind nicht dazu verpflichtet, als Antwort auf eine externe Warnmeldung \
  ein Verfahren einzuleiten oder eine andere Maßnahme zu ergreifen. Einrichtungen, die externe \
  Warnmeldungen abgeben, gewährleisten, dass die bereitgestellten Informationen zutreffend, richtig \
  und aktuell sind; gegebenenfalls korrigieren sie die übermittelten Informationen unverzüglich oder \
  ziehen diese zurück."

def art28 : Zitat := zitat "02017R2394-20260912" "Art. 28"
  "Soweit es zur Verwirklichung der Ziele dieser Verordnung erforderlich ist, benachrichtigen die \
  zuständigen Behörden die Kommission und die zuständigen Behörden der betroffenen Mitgliedstaaten \
  über die elektronische Datenbank nach Artikel 35 unverzüglich über jede Maßnahme, mit der sie \
  gegen einen Verstoß nach dieser Verordnung im Rahmen ihrer Zuständigkeit vorgehen, wenn sie den \
  Verdacht haben, dass der betreffende Verstoß die Verbraucherinteressen in anderen Mitgliedstaaten \
  beeinträchtigen kann."

def art33_1_2 : Zitat := zitat "02017R2394-20260912" "Art. 33 Abs. 1 und 2"
  "Die Informationen, die im Rahmen der Anwendung dieser Verordnung von den zuständigen Behörden \
  und der Kommission gesammelt oder ihnen übermittelt wurden, dürfen ausschließlich zur \
  Sicherstellung der Einhaltung des Unionsrechts zum Schutz der Verbraucherinteressen verwendet \
  werden. (2) Die Informationen nach Absatz 1 sind vertraulich zu behandeln; ihre Nutzung und \
  Offenlegung darf nur unter gebührender Berücksichtigung der geschäftlichen Interessen einer \
  natürlichen oder juristischen Person, einschließlich der Geschäftsgeheimnisse und des geistigen \
  Eigentums, erfolgen."

def art35_1 : Zitat := zitat "02017R2394-20260912" "Art. 35 Abs. 1"
  "Die Datenbank ist für zuständige Behörden, zentrale Verbindungsstellen und die Kommission \
  unmittelbar zugänglich."

def art35_2 : Zitat := zitat "02017R2394-20260912" "Art. 35 Abs. 2"
  "Informationen, die von Einrichtungen bereitgestellt werden, die nach Artikel 27 Absatz 1 oder 2 \
  eine externe Warnmeldung abgeben, werden in der elektronischen Datenbank gespeichert und \
  verarbeitet. Diese Einrichtungen haben jedoch keinen Zugriff auf die Datenbank."

def art35_3 : Zitat := zitat "02017R2394-20260912" "Art. 35 Abs. 3"
  "Die Daten über einen Verstoß werden in der elektronischen Datenbank nicht länger gespeichert, \
  als es für die Zwecke, für die sie erhoben und verarbeitet wurden, erforderlich ist, jedoch nicht \
  länger als fünf Jahre ab dem Tag, an dem a) eine ersuchte Behörde der Kommission nach Artikel 12 \
  Absatz 2 die Einstellung eines Verstoßes innerhalb der Union meldet; b) der Koordinator den \
  Abschluss der koordinierten Aktion nach Artikel 22 Absatz 1 meldet; oder c) in allen anderen \
  Fällen die Informationen in die Datenbank eingegeben wurden."

/-! ## Kapitel III: Amtshilfemechanismus (Art. 11–14 i. V. m. Art. 2 Abs. 10 und Art. 19 Abs. 2) -/

/-- **Art. 2 Abs. 10 i. V. m. Art. 3 Nr. 2:** Ist der bilaterale Amtshilfemechanismus des
    Kapitels III für einen **Verstoß innerhalb der Union** eröffnet? Ausgeschlossen bei Verstößen
    innerhalb der Union gegen die Wohnimmobilienkredit-RL 2014/17/EU oder die Zahlungskonten-RL
    2014/92/EU (Art. 2 Abs. 10). -/
def amtshilfeKapitelIIIEroeffnet
    (v : VerstossTatbestandArt3)
    (betrifftRL2014_17OderRL2014_92 : Bool) : Ergebnis :=
  if betrifftRL2014_17OderRL2014_92 then .nein
  else istVerstossInnerhalbDerUnionArt3Nr2 v

/-- **Art. 19 Abs. 2 i. V. m. Art. 2 Abs. 10:** Im Rahmen einer **koordinierten Aktion** nach
    Kapitel IV (weitverbreiteter Verstoß oder weitverbreiteter Verstoß mit Unions-Dimension) darf
    der Amtshilfemechanismus nach Kapitel III genutzt werden, wenn er erforderlich ist — dies gilt
    auch für RL 2014/17/EU und RL 2014/92/EU, da Art. 2 Abs. 10 Kapitel III nur für „Verstöße
    innerhalb der Union“ ausschließt. -/
def amtshilfeInKoordinierterAktionArt19Abs2
    (v : VerstossTatbestandArt3)
    (amtshilfeErforderlich : Option Bool) : Ergebnis :=
  ergebnisUnd (istWeitverbreiteterVerstossArt3Nr3 v) (optionBoolZuErgebnis amtshilfeErforderlich)

/-- Sachverhalt zur Fristprüfung eines Auskunftsersuchens nach Art. 11 Abs. 1. -/
structure AuskunftsersuchenFristLageArt11 where
  amtshilfeEroeffnet : Ergebnis
  /-- Abweichend zwischen ersuchender und ersuchter Behörde vereinbarte Frist in Tagen
      (`none` = gesetzliche Standardfrist von 30 Tagen). -/
  vereinbarteFristTage : Option Nat
  /-- Seit Eingang des Auskunftsersuchens vergangene Tage bis zur Auskunftserteilung. -/
  vergangeneTage : Nat
  /-- Erfolgte die Auskunftserteilung zudem „unverzüglich“ (Art. 11 Abs. 1; unbestimmter
      Rechtsbegriff → `none` führt innerhalb der Höchstfrist ehrlich zu `.offen`)? -/
  unverzueglich : Option Bool
deriving DecidableEq, Repr

/-- **Art. 11 Abs. 1 (Höchstfrist):** Wurde die 30-Tage- bzw. vereinbarte Höchstfrist für die
    Beantwortung des Auskunftsersuchens eingehalten (unabhängig vom Gebot „unverzüglich“)? -/
def auskunftsersuchenHoechstfristEingehaltenArt11 (l : AuskunftsersuchenFristLageArt11) : Ergebnis :=
  let grenze := l.vereinbarteFristTage.getD fristAuskunftsersuchenStandardTage
  ergebnisUnd l.amtshilfeEroeffnet (if l.vergangeneTage ≤ grenze then .ja else .nein)

/-- **Art. 11 Abs. 1 (Gesamtfristprüfung einschl. „unverzüglich“):** Erfüllt die Auskunftserteilung
    sowohl die 30-Tage- bzw. vereinbarte Höchstfrist als auch das Gebot „unverzüglich“? -/
def auskunftsersuchenFristgerechtArt11 (l : AuskunftsersuchenFristLageArt11) : Ergebnis :=
  ergebnisUnd
    (auskunftsersuchenHoechstfristEingehaltenArt11 l)
    (optionBoolZuErgebnis l.unverzueglich)

/-- Sachverhalt zur tagesgenauen Fristprüfung eines Durchsetzungsersuchens nach Art. 12 Abs. 1. -/
structure DurchsetzungsersuchenFristLageArt12 where
  amtshilfeEroeffnet : Ergebnis
  /-- Eingangsdatum des Durchsetzungsersuchens (`JJJJMMTT`). -/
  eingangsDatum : DatumZahl
  /-- Datum der Ergreifung der Durchsetzungsmaßnahmen (`JJJJMMTT`). -/
  massnahmeDatum : DatumZahl
  /-- Wurden die Maßnahmen zudem „unverzüglich“ ergriffen (Art. 12 Abs. 1; unbestimmter
      Rechtsbegriff → `none` führt innerhalb der 6-Monats-Höchstfrist ehrlich zu `.offen`)? -/
  unverzueglich : Option Bool
  /-- Hat die ersuchte Behörde besondere Gründe für eine Verzögerung über 6 Monate hinaus
      vorgebracht? (Unbestimmter Rechtfertigungsbegriff: selbst bei `some true` bleibt die
      Angemessenheit der Verzögerung `.offen`, bei `some false` liegt eine klare Fristverletzung
      `.nein` vor.) -/
  besondereGruendeFuerVerzoegerung : Option Bool
deriving DecidableEq, Repr

/-- **Art. 12 Abs. 1 (Tagesgenaue 6-Monats-Höchstfrist):** Wurde die 6-Monats-Höchstfrist ab
    `eingangsDatum` (`addiereMonateDatum eingangsDatum 6`) eingehalten?
    * `massnahmeDatum ≤ fristende` → `.ja` (sofern Amtshilfe eröffnet);
    * `massnahmeDatum > fristende` und `besondereGruendeFuerVerzoegerung = some false` → `.nein`;
    * `massnahmeDatum > fristende` mit `some true` oder `none` → `.offen`. -/
def durchsetzungsersuchenHoechstfristEingehaltenArt12
    (l : DurchsetzungsersuchenFristLageArt12) : Ergebnis :=
  let fristende := addiereMonateDatum l.eingangsDatum fristDurchsetzungsersuchenStandardMonate
  let fristErgebnis : Ergebnis :=
    if l.massnahmeDatum ≤ fristende then .ja
    else match l.besondereGruendeFuerVerzoegerung with
      | some false => .nein
      | some true => .offen
      | none => .offen
  ergebnisUnd l.amtshilfeEroeffnet fristErgebnis

/-- **Art. 12 Abs. 1 (Gesamtfristprüfung einschl. „unverzüglich“):**
    * Innerhalb der tagesgenauen 6-Monats-Höchstfrist: abhängig von `unverzueglich`
      (`some true` → `.ja`, `some false` → `.nein`, `none` → `.offen`).
    * Nach Ablauf der 6 Monate: ohne besondere Verzögerungsgründe (`some false`) zwingend `.nein`,
      sonst `.offen` wegen Bewertung der besonderen Gründe. -/
def durchsetzungsersuchenFristgerechtArt12 (l : DurchsetzungsersuchenFristLageArt12) : Ergebnis :=
  let fristende := addiereMonateDatum l.eingangsDatum fristDurchsetzungsersuchenStandardMonate
  let fristErgebnis : Ergebnis :=
    if l.massnahmeDatum ≤ fristende then
      optionBoolZuErgebnis l.unverzueglich
    else match l.besondereGruendeFuerVerzoegerung with
      | some false => .nein
      | some true => .offen
      | none => .offen
  ergebnisUnd l.amtshilfeEroeffnet fristErgebnis

/-- Sachverhalt zu den Ablehnungsgründen für ein Auskunftsersuchen (Art. 14 Abs. 1 Buchst. a–c). -/
structure AblehnungAuskunftLageArt14Abs1 where
  /-- Wurde die ersuchende Behörde konsultiert (Voraussetzung für Buchst. a)? -/
  konsultationErfolgt : Bool
  /-- Buchst. a: Liegt es nahe, dass die ersuchende Behörde die Auskünfte nicht benötigt? -/
  auskuenfteNichtBenoetigt_a : Option Bool
  /-- Buchst. b: Ist die ersuchende Behörde nicht mit Vertraulichkeit nach Art. 33 einverstanden? -/
  vertraulichkeitArt33Abgelehnt_b : Bool
  /-- Buchst. c: Wurden bereits strafrechtliche Ermittlungen oder Gerichtsverfahren im MS der
      ersuchten oder ersuchenden Behörde gegen denselben Unternehmer wegen desselben Verstoßes
      eingeleitet? -/
  justizverfahrenBereitsEingeleitet_c : Bool
deriving DecidableEq, Repr

/-- **Art. 14 Abs. 1:** Ist die ersuchte Behörde berechtigt („kann ablehnen“), das
    Auskunftsersuchen abzulehnen? -/
def ablehnungAuskunftsersuchenZulaessigArt14Abs1
    (l : AblehnungAuskunftLageArt14Abs1) : Ergebnis :=
  let grundA : Ergebnis :=
    if !l.konsultationErfolgt then .nein else optionBoolZuErgebnis l.auskuenfteNichtBenoetigt_a
  let grundBC : Ergebnis :=
    if l.vertraulichkeitArt33Abgelehnt_b || l.justizverfahrenBereitsEingeleitet_c then .ja else .nein
  ergebnisOder grundBC grundA

/-- Disjunkter Status von Unternehmerzusagen nach Art. 14 Abs. 2 UAbs. 1 Buchst. e und UAbs. 2:
    trennt laufende Frist sauber vom Fristablauf, sodass kein widersprüchlicher Zustand („Frist
    läuft noch“ gleichzeitig mit „Zusage nicht fristgerecht erfüllt“) auftreten kann. -/
inductive ZusagenStatusArt14Abs2BuchstE where
  /-- Keine einschlägigen Unternehmerzusagen akzeptiert. -/
  | keineZusagenAkzeptiert
  /-- Akzeptierte Zusagen mit **noch laufender Frist** (Art. 14 Abs. 2 UAbs. 1 Buchst. e). -/
  | akzeptiertFristLaeuftNoch
  /-- Gesetzte Frist abgelaufen, Unternehmer hat die Zusagen fristgerecht erfüllt. -/
  | fristAbgelaufenErfuellt
  /-- Gesetzte Frist abgelaufen, Unternehmer hat die Zusagen **nicht** fristgerecht erfüllt
      (Auslöser der Rückausnahme des Art. 14 Abs. 2 UAbs. 2). -/
  | fristAbgelaufenNichtErfuellt
  /-- Gesetzte Frist abgelaufen, Erfüllung der Zusagen noch ungeklärt. -/
  | fristAbgelaufenErfuellungUngeklaert
deriving DecidableEq, Repr

/-- Auslegungslesart zur Reichweite der Rückausnahme des **Art. 14 Abs. 2 UAbs. 2** („Die ersuchte
    Behörde muss jedoch dem Durchsetzungsersuchen nach Artikel 12 Folge leisten, wenn der
    Unternehmer seine Zusagen gemäß Unterabsatz 1 Buchstabe e innerhalb der Frist nicht erfüllt“):
    * `nurBuchstE`: Die Rückausnahme entzieht allein den Ablehnungsgrund Buchst. e; sonstige
      unabhängige Ablehnungsgründe (Buchst. a–d) bleiben unberührt.
    * `ganzesDurchsetzungsersuchen`: Streng nach dem Wortlaut sperrt die Nichterfüllung der
      Zusagen jede Ablehnung des Durchsetzungsersuchens nach Art. 12 insgesamt. -/
inductive LesartArt14Abs2UAbs2 where
  | nurBuchstE
  | ganzesDurchsetzungsersuchen
deriving DecidableEq, Repr

/-- Sachverhalt zu den Ablehnungsgründen für ein Durchsetzungsersuchen (Art. 14 Abs. 2). -/
structure AblehnungDurchsetzungLageArt14Abs2 where
  /-- Vorherige Konsultation mit der ersuchenden Behörde (zwingend für alle Buchst. a–e). -/
  konsultationErfolgt : Bool
  /-- Buchst. a: Strafrechtliche Ermittlungen, Gerichtsverfahren, Urteil, gerichtlicher Vergleich
      oder richterliche Anordnung im MS der ersuchten Behörde. -/
  justizverfahrenOderEntscheidung_a : Bool
  /-- Buchst. b: Durchsetzungsbefugnisse bereits eingeleitet oder Verwaltungsentscheidung ergangen
      im MS der ersuchten Behörde zur raschen und wirksamen Einstellung/Untersagung. -/
  nationaleDurchsetzungOderEntscheidung_b : Bool
  /-- Buchst. c: Nach sachdienlicher Ermittlung kein Verstoß innerhalb der Union stattgefunden. -/
  keinVerstossNachErmittlung_c : Option Bool
  /-- Buchst. d: Ersuchende Behörde hat erforderliche Informationen nach Art. 13 Abs. 1 nicht
      vorgelegt. -/
  art13InfoUnvollstaendig_d : Option Bool
  /-- Buchst. e und UAbs. 2: Sauber getrennter Frist- und Erfüllungsstatus akzeptierter
      Unternehmerzusagen. -/
  zusagenStatus_e : ZusagenStatusArt14Abs2BuchstE
deriving DecidableEq, Repr

/-- **Art. 14 Abs. 2 UAbs. 1 und 2:** Darf die ersuchte Behörde das Durchsetzungsersuchen unter
    der gewählten `LesartArt14Abs2UAbs2` ablehnen?
    * Ohne vorherige Konsultation stets `.nein`.
    * Bei `.akzeptiertFristLaeuftNoch` greift Buchst. e (`.ja`).
    * Bei `.fristAbgelaufenNichtErfuellt` entfällt Buchst. e; unter `.ganzesDurchsetzungsersuchen`
      wird zudem das gesamte Durchsetzungsersuchen trotz sonstiger Gründe (Buchst. a–d) gesperrt
      (`.nein`), während unter `.nurBuchstE` sonstige Gründe weiter greifen. -/
def ablehnungDurchsetzungsersuchenZulaessigArt14Abs2
    (lesart : LesartArt14Abs2UAbs2)
    (l : AblehnungDurchsetzungLageArt14Abs2) : Ergebnis :=
  if !l.konsultationErfolgt then .nein
  else
    let grundAB : Ergebnis :=
      if l.justizverfahrenOderEntscheidung_a || l.nationaleDurchsetzungOderEntscheidung_b then .ja
      else .nein
    let grundCD : Ergebnis :=
      ergebnisOder
        (optionBoolZuErgebnis l.keinVerstossNachErmittlung_c)
        (optionBoolZuErgebnis l.art13InfoUnvollstaendig_d)
    let andereGruende : Ergebnis := ergebnisOder grundAB grundCD
    let grundE : Ergebnis :=
      match l.zusagenStatus_e with
      | .akzeptiertFristLaeuftNoch => .ja
      | _ => .nein
    match lesart with
    | .nurBuchstE => ergebnisOder andereGruende grundE
    | .ganzesDurchsetzungsersuchen =>
      match l.zusagenStatus_e with
      | .fristAbgelaufenNichtErfuellt => .nein
      | .fristAbgelaufenErfuellungUngeklaert =>
        match andereGruende with
        | .nein => .nein
        | .ja | .offen => .offen
      | _ => ergebnisOder andereGruende grundE

/-! ## Kapitel IV: Koordinierte Aktionen und Unions-Dimension (Art. 15–25) -/

/-- Rolle des Koordinators einer koordinierten Aktion nach Art. 17 Abs. 2 und Abs. 4. -/
inductive KoordinatorArt17 where
  | zustaendigeBehoerde (ms : Mitgliedstaat)
  | kommission
deriving DecidableEq, Repr

/-- **Art. 17 Abs. 2 und Abs. 4:** Bestimmung des Koordinators:
    * Bei einem weitverbreiteten Verstoß mit Unions-Dimension (Art. 17 Abs. 3–4) koordiniert
      **stets die Kommission**.
    * Bei einem sonstigen weitverbreiteten Verstoß benennen die betroffenen Behörden eine Behörde
      (`some ms`); ohne Einigung (`none`) übernimmt **die Kommission** die Koordinatorrolle
      (Art. 17 Abs. 2 Satz 2). -/
def koordinatorBestimmungArt17
    (unionsDimension : Bool)
    (einigungAufBehoerde : Option Mitgliedstaat) : KoordinatorArt17 :=
  if unionsDimension then .kommission
  else match einigungAufBehoerde with
    | some ms => .zustaendigeBehoerde ms
    | none => .kommission

/-- **Art. 17 Abs. 3 Satz 4:** Kalender- und tagesgenaue Fristprüfung für die Mitteilung der
    Ermittlungsergebnisse nach Kommissionsunterrichtung über einen mutmaßlichen weitverbreiteten
    Verstoß mit Unions-Dimension (innerhalb **1 Kalendermonats** ab `unterrichtungsDatum` über
    `addiereMonateDatum`). -/
def ermittlungsergebnisFristgerechtArt17Abs3
    (verstossUnionsDimension : Ergebnis)
    (unterrichtungsDatum mitteilungsDatum : DatumZahl) : Ergebnis :=
  let fristende := addiereMonateDatum unterrichtungsDatum fristErmittlungUnionsDimensionMonate
  ergebnisUnd verstossUnionsDimension
    (if mitteilungsDatum ≤ fristende then .ja else .nein)

/-- Auslegungslesart zur Binnenverweis-Asymmetrie in **Art. 18 Abs. 1 Buchst. b** („vor der Abgabe
    einer Warnmeldung gemäß Artikel 17 Absatz 3“): Art. 17 Abs. 3 betrifft ausschließlich
    Kommissionswarnmeldungen bei Verstößen mit Unions-Dimension, nicht gewöhnliche weitverbreitete
    Verstöße nach Art. 16 Abs. 1 / Art. 17 Abs. 1. -/
inductive LesartArt18Abs1BuchstB where
  /-- Strenge Wortlautlesart: Der vorzeitige Durchsetzungsbeginn (ohne bereits ergangene
      Verwaltungsentscheidung) greift nur gegenüber Warnmeldungen nach Art. 17 Abs. 3
      (Unions-Dimension). -/
  | wortlautNurArt17Abs3Warnmeldung
  /-- Systematische Lesart (vgl. ErwG 27): Auch bei gewöhnlichen weitverbreiteten Verstößen sperrt
      ein bereits vor der Warnmeldung nach Art. 16 Abs. 1 eingeleitetes nationales
      Durchsetzungsverfahren. -/
  | systematischAuchArt16Abs1Warnmeldung
deriving DecidableEq, Repr

/-- Sachverhalt zur Ablehnung der Teilnahme an einer koordinierten Aktion (Art. 18 Abs. 1). -/
structure TeilnahmeAblehnungLageArt18 where
  /-- Handelt es sich um eine koordinierte Aktion wegen Unions-Dimension (Warnmeldung nach
      Art. 17 Abs. 3)? -/
  istUnionsDimensionArt17Abs3 : Bool
  /-- Buchst. a: Strafrechtliche Ermittlungen, Gerichtsverfahren, Urteil oder gerichtlicher
      Vergleich im eigenen MS wegen desselben Verstoßes gegen denselben Unternehmer. -/
  justizverfahrenOderUrteil_a : Bool
  /-- Buchst. b Alt. 1: Ausübung der erforderlichen Durchsetzungsbefugnisse wurde bereits vor der
      Warnmeldung eingeleitet. -/
  durchsetzungVorWarnmeldungEingeleitet_b1 : Bool
  /-- Buchst. b Alt. 2: Verwaltungsentscheidung zur raschen und wirksamen Einstellung/Untersagung
      ist im eigenen MS bereits ergangen. -/
  verwaltungsentscheidungBereitsErgangen_b2 : Bool
  /-- Buchst. c: Tatsächliche oder potenzielle Auswirkungen im eigenen MS sind nach angemessener
      Ermittlung vernachlässigbar (unbestimmter Rechtsbegriff → `Option Bool`). -/
  auswirkungenVernachlaessigbar_c : Option Bool
  /-- Buchst. d: Der Verstoß hat im eigenen MS nicht stattgefunden. -/
  verstossNichtImEigenenMS_d : Bool
  /-- Buchst. e: Akzeptierte Unternehmerzusagen im eigenen MS wurden bereits erfüllt. -/
  zusagenBereitsErfuellt_e : Bool
  /-- Beruft sich die Behörde (zusätzlich oder allein) auf fehlende Ressourcen (ErwG 26:
      ausdrücklich KEIN zulässiger Ablehnungsgrund!)? -/
  beruftSichAufRessourcenmangel : Bool
deriving DecidableEq, Repr

/-- **ErwG 26:** Fehlende verfügbare Ressourcen bilden niemals einen zulässigen Ablehnungsgrund
    im abschließenden Katalog des Art. 18 Abs. 1. -/
def ressourcenmangelBegruendetAblehnungErwG26 : Bool → Bool
  | true => false
  | false => false

/-- **Art. 18 Abs. 1 Buchst. a–e (i. V. m. ErwG 26):** Darf eine zuständige Behörde die Teilnahme an
    der koordinierten Aktion ablehnen? Fehlende Ressourcen allein begründen niemals ein
    Ablehnungsrecht (`ressourcenmangelBegruendetAblehnungErwG26`). -/
def teilnahmeAblehnungZulaessigArt18
    (lesart : LesartArt18Abs1BuchstB)
    (l : TeilnahmeAblehnungLageArt18) : Ergebnis :=
  let b1Aktiv : Bool :=
    l.durchsetzungVorWarnmeldungEingeleitet_b1 &&
      match lesart with
      | .wortlautNurArt17Abs3Warnmeldung => l.istUnionsDimensionArt17Abs3
      | .systematischAuchArt16Abs1Warnmeldung => true
  let festeGruende : Bool :=
    l.justizverfahrenOderUrteil_a || b1Aktiv || l.verwaltungsentscheidungBereitsErgangen_b2 ||
      l.verstossNichtImEigenenMS_d || l.zusagenBereitsErfuellt_e ||
      ressourcenmangelBegruendetAblehnungErwG26 l.beruftSichAufRessourcenmangel
  if festeGruende then .ja
  else optionBoolZuErgebnis l.auswirkungenVernachlaessigbar_c

/-- **Art. 19 Abs. 4 Satz 2 und Art. 25:** Wahrung der Verteidigungsrechte des Unternehmers im
    Rahmen des gemeinsamen Standpunkts (Recht auf Gehör und Kommunikation in der Amtssprache des
    Niederlassungs- bzw. Wohnsitzmitgliedstaats). -/
def verteidigungsrechteGewahrtArt19Und25
    (rechtAufGehoerGewaehrt : Bool)
    (spracheDesUnternehmerMSZugelassen : Bool) : Ergebnis :=
  if rechtAufGehoerGewaehrt && spracheDesUnternehmerMSZugelassen then .ja else .nein

/-- **Art. 20 Abs. 3 Satz 2:** Annahme vorgeschlagener Unternehmerzusagen — nur wenn sie
    verhältnismäßig und ausreichend zur Einstellung des Verstoßes sind (`.offen` bei unbestimmter
    Bewertung). -/
def zusagenAnzunehmenArt20Abs3
    (zusagenVerhaeltnismaessig : Option Bool)
    (zusagenAusreichendZurEinstellung : Option Bool) : Ergebnis :=
  ergebnisUnd
    (optionBoolZuErgebnis zusagenVerhaeltnismaessig)
    (optionBoolZuErgebnis zusagenAusreichendZurEinstellung)

/-- Sachverhalt zu den Auslösern koordinierter Durchsetzungsmaßnahmen (Art. 21 Abs. 1 Buchst. a–e). -/
structure DurchsetzungKoordiniertLageArt21 where
  /-- Buchst. a: Sofortige Durchsetzungsmaßnahme zur raschen und wirksamen Einstellung erforderlich. -/
  sofortigeMassnahmeErforderlich_a : Option Bool
  /-- Buchst. b: Nicht davon auszugehen, dass der Verstoß infolge vorgeschlagener Zusagen
      eingestellt wird. -/
  zusagenUngeeignetZurEinstellung_b : Option Bool
  /-- Buchst. c: Unternehmer hat vor Fristablauf keine Zusagen vorgeschlagen. -/
  keineZusagenVorFristablauf_c : Bool
  /-- Buchst. d: Vorgeschlagene Zusagen reichen für Einstellung oder Abhilfe nicht aus. -/
  zusagenUnzureichend_d : Option Bool
  /-- Buchst. e: Unternehmer setzt akzeptierte Zusagen vor Ablauf der Frist nach Art. 20 Abs. 3
      nicht um. -/
  zusagenNichtFristgerechtUmgesetzt_e : Bool
deriving DecidableEq, Repr

/-- **Art. 21 Abs. 1 UAbs. 1 und UAbs. 2 Buchst. a–e:** Sind koordinierte Durchsetzungsmaßnahmen
    (einschl. Sanktionen nach Art. 21 Abs. 1 UAbs. 1 Satz 2) angezeigt?
    * Greift eines der nicht abschließenden **Regelbeispiele** („insbesondere angezeigt“, Buchst.
      a–e), sind Durchsetzungsmaßnahmen angezeigt (`.ja`).
    * Greift keines der Regelbeispiele a–e, bleibt das Ergebnis wegen der allgemeinen Pflicht aus
      Art. 21 Abs. 1 UAbs. 1 („ergreifen … alle erforderlichen Durchsetzungsmaßnahmen“) ehrlich
      **`.offen`** (niemals `.nein`). -/
def durchsetzungKoordiniertAngezeigtArt21 (l : DurchsetzungKoordiniertLageArt21) : Ergebnis :=
  let regelbeispiel : Ergebnis :=
    if l.keineZusagenVorFristablauf_c || l.zusagenNichtFristgerechtUmgesetzt_e then .ja
    else
      ergebnisOder
        (optionBoolZuErgebnis l.sofortigeMassnahmeErforderlich_a)
        (ergebnisOder
          (optionBoolZuErgebnis l.zusagenUngeeignetZurEinstellung_b)
          (optionBoolZuErgebnis l.zusagenUnzureichend_d))
  match regelbeispiel with
  | .ja => .ja
  | .offen | .nein => .offen

/-- **Art. 22 Abs. 1:** Voraussetzungen für den Abschluss der koordinierten Aktion (Einstellung/
    Untersagung in **allen** betroffenen Mitgliedstaaten oder Feststellung, dass kein solcher
    Verstoß begangen wurde). -/
def koordinierteAktionAbzuschliessenArt22Abs1
    (inAllenBetroffenenMSEingestelltOderUntersagt : Option Bool)
    (keinVerstossBegangen : Option Bool) : Ergebnis :=
  ergebnisOder
    (optionBoolZuErgebnis inAllenBetroffenenMSEingestelltOderUntersagt)
    (optionBoolZuErgebnis keinVerstossBegangen)

/-- **Art. 23 Abs. 3 i. V. m. Art. 3 Nr. 3:** Pflicht des Koordinators, die Europäische
    Bankenaufsichtsbehörde (EBA) als Beobachter einzuladen — erfordert kumulativ einen
    weitverbreiteten Verstoß (oder Verstoß mit Unions-Dimension) für Kapitel IV **und** die
    Betroffenheit der in Art. 2 Abs. 10 genannten Richtlinien (RL 2014/17/EU oder RL 2014/92/EU). -/
def ebaBeobachterEinzuladenArt23Abs3
    (v : VerstossTatbestandArt3)
    (betrifftRL2014_17OderRL2014_92 : Bool) : Ergebnis :=
  if !betrifftRL2014_17OderRL2014_92 then .nein
  else istWeitverbreiteterVerstossArt3Nr3 v

/-! ## Kapitel V–VI: Warnmeldungen, externe Warnmeldungen und 5-Jahres-Speicherfrist (Art. 26–28, 35) -/

/-- Kategorien externer Warnstellen nach Art. 27 Abs. 1 (national) und Abs. 2 (Unionsebene). -/
inductive ExterneWarnstelleArt27 where
  | benannteStelle
  | europaeischesVerbraucherzentrum
  | verbraucherorganisationNational
  | unternehmerverbandNational
  | unionsverbandVerbraucher
  | unionsverbandUnternehmer
deriving DecidableEq, Repr

/-- Sachverhalt zur Ermächtigung für externe Warnmeldungen nach Art. 27 Abs. 1–2. -/
structure ExterneWarnmeldungErmaechtigungLageArt27 where
  stelle : ExterneWarnstelleArt27
  /-- Verfügt die Einrichtung über das erforderliche Fachwissen (Art. 27 Abs. 1)? -/
  erforderlichesFachwissen : Option Bool
  /-- Wäre die Ermächtigung aus hinreichenden Gründen „nicht gerechtfertigt“ (Art. 27 Abs. 1 Hs. 2,
      ErwG 36)? `some true` = nicht gerechtfertigt (Ausschluss); `none` = offen. -/
  ermaechtigungNichtGerechtfertigt : Option Bool
  /-- Wurden bei Unionsverbänden (Art. 27 Abs. 2) die Mitgliedstaaten konsultiert? -/
  mitgliedstaatenKonsultiertArt27Abs2 : Bool
deriving DecidableEq, Repr

/-- **Art. 27 Abs. 1 und 2 (Materielle Ermächtigungspflicht):** Besteht grundsätzlich eine
    Ermächtigungspflicht zur Abgabe externer Warnmeldungen?
    * Nationale Einrichtungen (Abs. 1): abhängig von Fachwissen und fehlender Gegenrechtfertigung
      („nicht gerechtfertigt“); Unternehmerverbände bleiben wegen „gegebenenfalls“ ehrlich `.offen`.
    * Unionsverbände (Abs. 2): materielle Ermächtigungspflicht der Kommission für
      Verbraucherverbände (`.ja`) bzw. Ermessen für Unternehmerverbände (`.offen`), unabhängig von
      der gesondert geprüften Verfahrensvoraussetzung der Mitgliedstaaten-Konsultation. -/
def externeWarnmeldungErmaechtigungPflichtArt27
    (l : ExterneWarnmeldungErmaechtigungLageArt27) : Ergebnis :=
  match l.stelle with
  | .benannteStelle | .europaeischesVerbraucherzentrum | .verbraucherorganisationNational =>
    ergebnisUnd
      (optionBoolZuErgebnis l.erforderlichesFachwissen)
      (ergebnisNicht (optionBoolZuErgebnis l.ermaechtigungNichtGerechtfertigt))
  | .unternehmerverbandNational =>
    -- „sowie gegebenenfalls Unternehmerverbände“: mitgliedstaatliches Ermessen → bei fehlendem
    -- Fachwissen oder fehlender Rechtfertigung `.nein`, sonst `.offen`
    match ergebnisUnd
        (optionBoolZuErgebnis l.erforderlichesFachwissen)
        (ergebnisNicht (optionBoolZuErgebnis l.ermaechtigungNichtGerechtfertigt)) with
    | .nein => .nein
    | _ => .offen
  | .unionsverbandVerbraucher => .ja
  | .unionsverbandUnternehmer => .offen

/-- **Art. 27 Abs. 2 (Verfahrensreife / Konsultationsvoraussetzung):** Darf die Ermächtigung
    verfahrensrechtlich bereits erteilt werden? Bei Unionsverbänden nach Art. 27 Abs. 2 setzt die
    Ermächtigung durch die Kommission zwingend die vorherige Konsultation mit den Mitgliedstaaten
    voraus; ohne Konsultation ist die Ermächtigung noch nicht verfahrensreif (`.nein`), ohne dass
    dadurch die materielle Ermächtigungspflicht nach `externeWarnmeldungErmaechtigungPflichtArt27`
    entfiele. -/
def externeWarnmeldungVerfahrensreifArt27
    (l : ExterneWarnmeldungErmaechtigungLageArt27) : Ergebnis :=
  match l.stelle with
  | .unionsverbandVerbraucher | .unionsverbandUnternehmer =>
    if !l.mitgliedstaatenKonsultiertArt27Abs2 then .nein
    else externeWarnmeldungErmaechtigungPflichtArt27 l
  | _ => externeWarnmeldungErmaechtigungPflichtArt27 l

/-- Quelle einer Warnmeldung bzw. Unterrichtung im Kontrast zwischen Art. 17 Abs. 3 (pflichtige
    Ermittlungsauslösung durch die Kommission) und Art. 27 Abs. 3 (unverbindliche externe
    Warnmeldung). -/
inductive WarnmeldungsQuelleArt17Und27 where
  | kommissionsUnterrichtungUnionsDimensionArt17Abs3
  | externeWarnmeldungArt27 (stelle : ExterneWarnstelleArt27)
deriving DecidableEq, Repr

/-- **Art. 17 Abs. 3 Satz 3 vs. Art. 27 Abs. 3 Satz 1:** Löst die Warnmeldung bzw. Unterrichtung
    eine Ermittlungs- oder Verfahrenseinleitungspflicht der zuständigen Behörden aus?
    * Kommissionsunterrichtung bei Unions-Dimension (Art. 17 Abs. 3 Satz 3): `.ja` (Pflicht zu
      geeigneten Ermittlungen).
    * Externe Warnmeldung (Art. 27 Abs. 3 Satz 1): stets `.nein` (keine Verpflichtung der Behörden,
      ein Verfahren einzuleiten oder eine Maßnahme zu ergreifen). -/
def einleitungspflichtNachWarnmeldungArt17Und27 : WarnmeldungsQuelleArt17Und27 → Ergebnis
  | .kommissionsUnterrichtungUnionsDimensionArt17Abs3 => .ja
  | .externeWarnmeldungArt27 _ => .nein

/-- Akteurskategorien im Hinblick auf den Zugriff auf die elektronische CPC-Datenbank nach
    Art. 35 Abs. 1 Satz 3 und Abs. 2 Satz 2. -/
inductive DatenbankAkteurArt35 where
  | zustaendigeBehoerde
  | zentraleVerbindungsstelle
  | kommission
  | externeWarnstelle (stelle : ExterneWarnstelleArt27)
deriving DecidableEq, Repr

/-- **Art. 35 Abs. 1 Satz 3 vs. Abs. 2 Satz 2:** Hat der jeweilige Akteur unmittelbaren Zugriff
    auf die elektronische CPC-Datenbank? Behörden, zentrale Verbindungsstellen und die Kommission
    haben unmittelbaren Zugriff (`.ja`), Einrichtungen nach Art. 27 Abs. 1–2 ausdrücklich keinen
    (`.nein`). -/
def datenbankZugriffZulaessigArt35 : DatenbankAkteurArt35 → Ergebnis
  | .zustaendigeBehoerde | .zentraleVerbindungsstelle | .kommission => .ja
  | .externeWarnstelle _ => .nein

/-- **Art. 26 Abs. 1–2 und Art. 28:** Pflicht zur Warnmeldung (Art. 26) bzw. zur Mitteilung
    nationaler Durchsetzungsmaßnahmen (Art. 28) bei begründetem Verdacht grenzüberschreitender
    Verbraucherbeeinträchtigung. -/
def warnmeldungPflichtArt26
    (begruendeterVerdachtCpcVerstoss : Option Bool)
    (beeintraechtigungAndererMSMoeglich : Option Bool) : Ergebnis :=
  ergebnisUnd
    (optionBoolZuErgebnis begruendeterVerdachtCpcVerstoss)
    (optionBoolZuErgebnis beeintraechtigungAndererMSMoeglich)

/-- Auslöseereignisse (samt Auslösedatum `JJJJMMTT`) für den Beginn der 5-jährigen
    Höchstspeicherfrist nach Art. 35 Abs. 3 UAbs. 2 Buchst. a–c.
    Hinweis zu Buchst. b: „den Abschluss der koordinierten Aktion nach Artikel 22 Absatz 1 meldet“
    bezieht sich korrekt auf den materiellen Abschluss nach Art. 22 Abs. 1 (in DE, EN und FR
    übereinstimmend). -/
inductive SpeicherfristAusloeserArt35Abs3 where
  /-- Buchst. a: Ersuchte Behörde meldet nach Art. 12 Abs. 2 die Einstellung des Verstoßes. -/
  | einstellungMeldungArt12Abs2_a (datum : DatumZahl)
  /-- Buchst. b: Koordinator meldet den Abschluss der koordinierten Aktion nach Art. 22 Abs. 1. -/
  | abschlussMeldungKoordinatorArt22_b (datum : DatumZahl)
  /-- Buchst. c: In allen anderen Fällen Eingabe der Informationen in die Datenbank. -/
  | datenbankEingabeSonstige_c (datum : DatumZahl)
deriving DecidableEq, Repr

/-- Extrahiert das Auslösedatum (`JJJJMMTT`) aus dem jeweiligen Fristauslöser nach Art. 35 Abs. 3
    UAbs. 2 Buchst. a–c. -/
def ausloeseDatumArt35Abs3 : SpeicherfristAusloeserArt35Abs3 → DatumZahl
  | .einstellungMeldungArt12Abs2_a d => d
  | .abschlussMeldungKoordinatorArt22_b d => d
  | .datenbankEingabeSonstige_c d => d

/-- Sachverhalt zur Prüfung der zulässigen Speicherdauer in der elektronischen Datenbank nach
    Art. 35 Abs. 3 UAbs. 1 und 2. Die 5-Jahres-Grenze wird konsistent allein aus `ausloeser`
    und `pruefDatum` berechnet (ohne redundantes Jahresfeld). -/
structure DatenbankSpeicherungLageArt35Abs3 where
  /-- Auslöseereignis nach Buchst. a, b oder c samt seinem Kalenderdatum (`JJJJMMTT`). -/
  ausloeser : SpeicherfristAusloeserArt35Abs3
  /-- Wurde die Warnmeldung als unbegründet zurückgezogen (Art. 35 Abs. 3 UAbs. 1: unverzügliche
      Löschung durch die Kommission)? -/
  warnmeldungUnbegruendetZurueckgezogen : Bool
  /-- Prüfungsstichtag (`JJJJMMTT`). -/
  pruefDatum : DatumZahl
  /-- Ist die weitere Speicherung für die Erhebungs- und Verarbeitungszwecke noch erforderlich
      (Art. 35 Abs. 3 UAbs. 2 Hs. 1)? -/
  weiterhinErforderlich : Option Bool
deriving DecidableEq, Repr

/-- **Art. 35 Abs. 3 UAbs. 1–2:** Darf ein Verstoßdatensatz weiterhin in der elektronischen
    Datenbank gespeichert bleiben?
    * Bei Rücknahme einer unbegründeten Warnmeldung: stets `.nein`.
    * Bei Überschreitung der harten **5-Jahres-Höchstspeicherfrist**
      (`pruefDatum > fristendeFuenfJahreDatum (ausloeseDatumArt35Abs3 ausloeser)`): stets `.nein`.
    * Innerhalb der 5 Jahre: abhängig von der Zweckerforderlichkeit (`weiterhinErforderlich`). -/
def datenbankSpeicherungZulaessigArt35Abs3 (l : DatenbankSpeicherungLageArt35Abs3) : Ergebnis :=
  if l.warnmeldungUnbegruendetZurueckgezogen then .nein
  else if l.pruefDatum > fristendeFuenfJahreDatum (ausloeseDatumArt35Abs3 l.ausloeser) then .nein
  else optionBoolZuErgebnis l.weiterhinErforderlich

/-! ## Sätze, tagesgenaue Fristgrenzen, Lesartendivergenzen und Nicht-Leerheit -/

/-- **Art. 11 Abs. 1 (Höchstfrist 30 vs. 31 Tage, vereinbarte Frist und „unverzüglich“):**
    * Höchstfrist: Tag `30` erfüllt die Standard-Höchstfrist (`.ja`), Tag `31` verletzt sie
      (`.nein`); bei vereinbarter Frist von `14` Tagen entsprechend `14` → `.ja` und `15` → `.nein`.
    * Gesamtfrist einschl. „unverzüglich“: Am 30. Tag hängt die Fristgerechtheit von
      `unverzueglich` ab (`some true` → `.ja`, `some false` → `.nein`, `none` → `.offen`). -/
theorem art11_auskunftsfrist_30_vs_31_und_vereinbart :
    auskunftsersuchenHoechstfristEingehaltenArt11 ⟨.ja, none, 30, none⟩ = .ja ∧
    auskunftsersuchenHoechstfristEingehaltenArt11 ⟨.ja, none, 31, some true⟩ = .nein ∧
    auskunftsersuchenHoechstfristEingehaltenArt11 ⟨.ja, some 14, 14, none⟩ = .ja ∧
    auskunftsersuchenHoechstfristEingehaltenArt11 ⟨.ja, some 14, 15, some true⟩ = .nein ∧
    auskunftsersuchenFristgerechtArt11 ⟨.ja, none, 30, some true⟩ = .ja ∧
    auskunftsersuchenFristgerechtArt11 ⟨.ja, none, 30, some false⟩ = .nein ∧
    auskunftsersuchenFristgerechtArt11 ⟨.ja, none, 30, none⟩ = .offen ∧
    auskunftsersuchenFristgerechtArt11 ⟨.ja, none, 31, some true⟩ = .nein := by
  decide

/-- **Art. 12 Abs. 1 (Tagesgenaue 6-Monats-Höchstfrist, Monatsend-Kappung und „unverzüglich“):**
    * Bei Eingang am `15. 1. 2026` (`20260115`) endet die 6-Monats-Frist exakt am `15. 7. 2026`
      (`20260715`): Maßnahme am `20260715` wahrt die Höchstfrist (`.ja`), bereits einen Tag später
      am `20260716` verletzt sie die Frist ohne besondere Gründe (`.nein`) und bleibt mit
      vorgebrachten oder ungeklärten besonderen Gründen ehrlich `.offen`.
    * Monatsend-Kappung (VO (EWG, Euratom) Nr. 1182/71): Eingang `31. 8. 2026` + 6 Monate endet am
      `28. 2. 2027` (`20270228` → `.ja`, `20270301` → `.nein`).
    * Gesamtfrist einschl. „unverzüglich“: Am `20260715` ergibt `unverzueglich = some false` `.nein`
      und `none` ehrlich `.offen`. -/
theorem art12_durchsetzungsfrist_tagesgenau_sechs_monate :
    durchsetzungsersuchenHoechstfristEingehaltenArt12
      ⟨.ja, 20260115, 20260715, none, some false⟩ = .ja ∧
    durchsetzungsersuchenHoechstfristEingehaltenArt12
      ⟨.ja, 20260115, 20260716, some true, some false⟩ = .nein ∧
    durchsetzungsersuchenHoechstfristEingehaltenArt12
      ⟨.ja, 20260115, 20260716, some true, some true⟩ = .offen ∧
    durchsetzungsersuchenHoechstfristEingehaltenArt12
      ⟨.ja, 20260115, 20260716, some true, none⟩ = .offen ∧
    durchsetzungsersuchenHoechstfristEingehaltenArt12
      ⟨.ja, 20260831, 20270228, none, some false⟩ = .ja ∧
    durchsetzungsersuchenHoechstfristEingehaltenArt12
      ⟨.ja, 20260831, 20270301, some true, some false⟩ = .nein ∧
    durchsetzungsersuchenFristgerechtArt12
      ⟨.ja, 20260115, 20260715, some true, some false⟩ = .ja ∧
    durchsetzungsersuchenFristgerechtArt12
      ⟨.ja, 20260115, 20260715, some false, some false⟩ = .nein ∧
    durchsetzungsersuchenFristgerechtArt12
      ⟨.ja, 20260115, 20260715, none, some false⟩ = .offen := by
  decide

/-- **Art. 2 Abs. 10 vs. Art. 19 Abs. 2 und Art. 23 Abs. 3 (RL 2014/17/EU und RL 2014/92/EU):**
    * Für einen bloßen Verstoß innerhalb der Union (`1` anderer MS) gegen RL 2014/17/EU oder
      RL 2014/92/EU sind sowohl Kapitel III (Art. 2 Abs. 10: `.nein`) als auch die EBA-Einladung
      (mangels weitverbreitetem Verstoß: `.nein`) ausgeschlossen.
    * Bei einem weitverbreiteten Verstoß (`2` andere MS) bleibt die bilaterale Amtshilfe nach
      Art. 2 Abs. 10 zwar für reine Verstöße innerhalb der Union gesperrt (`.nein`), im Rahmen der
      koordinierten Aktion nach Kapitel IV darf der Amtshilfemechanismus jedoch gemäß Art. 19 Abs. 2
      genutzt werden (`.ja`), und die EBA ist nach Art. 23 Abs. 3 als Beobachter einzuladen (`.ja`). -/
theorem art2_abs10_ausschluss_kapitel_iii_und_art23_eba :
    let vUnion : VerstossTatbestandArt3 :=
      { stichtag := 20260912
        normImAnhangErfasst := true
        verbraucherB2C := true
        kollektivinteressenGeschaedigtOderDrohend := some true
        zeitstatus := .fortdauernd
        andereBetroffeneMSZuAnknuepfung := 1
        anknuepfungsMSVerbraucherBetroffen := true
        gleichzeitigeBetroffeneMS := 1
        gemeinsameMerkmaleArt3Nr3b := some true
        betroffeneUnionsbevoelkerung := 100000000
        gesamtUnionsbevoelkerung := 450000000 }
    let vWeit : VerstossTatbestandArt3 :=
      { vUnion with andereBetroffeneMSZuAnknuepfung := 2 }
    amtshilfeKapitelIIIEroeffnet vUnion true = .nein ∧
    ebaBeobachterEinzuladenArt23Abs3 vUnion true = .nein ∧
    amtshilfeKapitelIIIEroeffnet vWeit true = .nein ∧
    amtshilfeInKoordinierterAktionArt19Abs2 vWeit (some true) = .ja ∧
    ebaBeobachterEinzuladenArt23Abs3 vWeit true = .ja ∧
    ebaBeobachterEinzuladenArt23Abs3 vWeit false = .nein := by
  decide

/-- **Art. 14 Abs. 2 UAbs. 1 Buchst. e und UAbs. 2 (Saubere Trennung des Friststatus und
    Lesartendivergenz `nurBuchstE` vs. `ganzesDurchsetzungsersuchen`):**
    * Bei laufender Zusagenfrist (`.akzeptiertFristLaeuftNoch`) greift Buchst. e unter beiden
      Lesarten (`.ja`); nach Fristablauf ohne Erfüllung (`.fristAbgelaufenNichtErfuellt`) entfällt
      Buchst. e unter beiden Lesarten (`.nein`).
    * Besteht daneben ein unabhängiger Ablehnungsgrund (z. B. Gerichtsverfahren nach Buchst. a),
      divergieren die Lesarten bei `.fristAbgelaufenNichtErfuellt`: `.nurBuchstE` lässt die
      Ablehnung weiter zu (`.ja`), während `.ganzesDurchsetzungsersuchen` sie vollständig sperrt
      (`.nein`).
    * Ohne vorherige Konsultation ist jede Ablehnung ausgeschlossen (`.nein`). -/
theorem art14_abs2_zusagen_rueckausnahme_und_konsultation :
    let lLaufend : AblehnungDurchsetzungLageArt14Abs2 :=
      { konsultationErfolgt := true
        justizverfahrenOderEntscheidung_a := false
        nationaleDurchsetzungOderEntscheidung_b := false
        keinVerstossNachErmittlung_c := some false
        art13InfoUnvollstaendig_d := some false
        zusagenStatus_e := .akzeptiertFristLaeuftNoch }
    let lNichtErfuellt : AblehnungDurchsetzungLageArt14Abs2 :=
      { lLaufend with zusagenStatus_e := .fristAbgelaufenNichtErfuellt }
    let lMitGrundA : AblehnungDurchsetzungLageArt14Abs2 :=
      { lNichtErfuellt with justizverfahrenOderEntscheidung_a := true }
    ablehnungDurchsetzungsersuchenZulaessigArt14Abs2 .nurBuchstE lLaufend = .ja ∧
    ablehnungDurchsetzungsersuchenZulaessigArt14Abs2 .ganzesDurchsetzungsersuchen lLaufend = .ja ∧
    ablehnungDurchsetzungsersuchenZulaessigArt14Abs2 .nurBuchstE lNichtErfuellt = .nein ∧
    ablehnungDurchsetzungsersuchenZulaessigArt14Abs2 .ganzesDurchsetzungsersuchen lNichtErfuellt = .nein ∧
    ablehnungDurchsetzungsersuchenZulaessigArt14Abs2 .nurBuchstE lMitGrundA = .ja ∧
    ablehnungDurchsetzungsersuchenZulaessigArt14Abs2 .ganzesDurchsetzungsersuchen lMitGrundA = .nein ∧
    ablehnungDurchsetzungsersuchenZulaessigArt14Abs2 .nurBuchstE
      { lLaufend with konsultationErfolgt := false } = .nein := by
  decide

/-- **Art. 17 Abs. 2–4 (Koordinator-Auffangregel, zwingende Kommissionskoordination bei
    Unions-Dimension und tagesgenaue 1-Monats-Ermittlungsfrist):**
    * Bei Unions-Dimension koordiniert stets die Kommission (auch wenn Behörden einen MS vorschlagen).
    * Ohne Unions-Dimension fällt die Koordination bei fehlender Einigung an die Kommission.
    * Tagesgenaue 1-Monats-Frist nach Art. 17 Abs. 3:
      - Unterrichtung `20260115`: `20260215` → `.ja`, `20260216` → `.nein`;
      - Monatsende Nicht-Schaltjahr (`20260131`): `20260228` → `.ja`, `20260301` → `.nein`;
      - Monatsende Schaltjahr (`20240131`): `20240229` → `.ja`, `20240301` → `.nein`. -/
theorem art17_koordinator_und_ein_monat_grenze (ms : Mitgliedstaat) :
    koordinatorBestimmungArt17 true (some ms) = .kommission ∧
    koordinatorBestimmungArt17 false none = .kommission ∧
    koordinatorBestimmungArt17 false (some ms) = .zustaendigeBehoerde ms ∧
    ermittlungsergebnisFristgerechtArt17Abs3 .ja 20260115 20260215 = .ja ∧
    ermittlungsergebnisFristgerechtArt17Abs3 .ja 20260115 20260216 = .nein ∧
    ermittlungsergebnisFristgerechtArt17Abs3 .ja 20260131 20260228 = .ja ∧
    ermittlungsergebnisFristgerechtArt17Abs3 .ja 20260131 20260301 = .nein ∧
    ermittlungsergebnisFristgerechtArt17Abs3 .ja 20240131 20240229 = .ja ∧
    ermittlungsergebnisFristgerechtArt17Abs3 .ja 20240131 20240301 = .nein := by
  simp [koordinatorBestimmungArt17, ermittlungsergebnisFristgerechtArt17Abs3,
    addiereMonateDatum, tageImMonat, istSchaltjahr, ergebnisUnd,
    fristErmittlungUnionsDimensionMonate]

/-- **Art. 18 Abs. 1 Buchst. b (Lesartendivergenz bei gewöhnlichem weitverbreitetem Verstoß) und
    ErwG 26 (Invarianz gegenüber Ressourcenmangel):**
    * Hat eine Behörde nationale Durchsetzungsbefugnisse vor einer Art.-16-Abs.-1-Warnmeldung
      (ohne Unions-Dimension und ohne ergangene Verwaltungsentscheidung) eingeleitet, scheitert die
      Teilnahmeverweigerung nach der strengen Wortlautlesart (`.nein`), während sie nach der
      systematischen Lesart (gestützt auf ErwG 27) greift (`.ja`).
    * Die Berufung auf Ressourcenmangel allein begründet (als Definitions- und Invarianzregel nach
      ErwG 26) unter keiner Lesart ein Ablehnungsrecht (`.nein`). -/
theorem art18_lesartendivergenz_und_ressourcenmangel :
    let fallB1 : TeilnahmeAblehnungLageArt18 :=
      { istUnionsDimensionArt17Abs3 := false
        justizverfahrenOderUrteil_a := false
        durchsetzungVorWarnmeldungEingeleitet_b1 := true
        verwaltungsentscheidungBereitsErgangen_b2 := false
        auswirkungenVernachlaessigbar_c := some false
        verstossNichtImEigenenMS_d := false
        zusagenBereitsErfuellt_e := false
        beruftSichAufRessourcenmangel := false }
    let nurRessourcen : TeilnahmeAblehnungLageArt18 :=
      { fallB1 with
          durchsetzungVorWarnmeldungEingeleitet_b1 := false
          beruftSichAufRessourcenmangel := true }
    teilnahmeAblehnungZulaessigArt18 .wortlautNurArt17Abs3Warnmeldung fallB1 = .nein ∧
    teilnahmeAblehnungZulaessigArt18 .systematischAuchArt16Abs1Warnmeldung fallB1 = .ja ∧
    teilnahmeAblehnungZulaessigArt18 .wortlautNurArt17Abs3Warnmeldung nurRessourcen = .nein ∧
    teilnahmeAblehnungZulaessigArt18 .systematischAuchArt16Abs1Warnmeldung nurRessourcen = .nein := by
  decide

/-- **ErwG 26 (Invarianzsatz / Definitionssatz):** Die Berufung auf fehlende Ressourcen ändert das
    Ergebnis der Ablehnungsprüfung nach Art. 18 Abs. 1 in keinem Fall. -/
theorem art18_ressourcenmangel_invarianz
    (lesart : LesartArt18Abs1BuchstB) (l : TeilnahmeAblehnungLageArt18) :
    teilnahmeAblehnungZulaessigArt18 lesart { l with beruftSichAufRessourcenmangel := true } =
    teilnahmeAblehnungZulaessigArt18 lesart { l with beruftSichAufRessourcenmangel := false } := by
  rfl

/-- **Art. 20 Abs. 3 und Art. 21 Abs. 1 (Zusagenprüfung und Regelbeispiele für koordinierte
    Durchsetzungsmaßnahmen):**
    Fristablauf ohne Zusagen (`c`) oder Nichtumsetzung akzeptierter Zusagen (`e`) erfüllt jeweils
    ein **Regelbeispiel** des Art. 21 Abs. 1 UAbs. 2 („insbesondere angezeigt“) und ergibt `.ja`;
    greift keines der Regelbeispiele a–e, bleibt die Erforderlichkeit wegen der allgemeinen
    Durchsetzungspflicht aus Art. 21 Abs. 1 UAbs. 1 ehrlich `.offen` (niemals `.nein`). -/
theorem art20_und_art21_zusagen_und_durchsetzung :
    zusagenAnzunehmenArt20Abs3 (some true) (some true) = .ja ∧
    zusagenAnzunehmenArt20Abs3 none (some true) = .offen ∧
    zusagenAnzunehmenArt20Abs3 (some true) (some false) = .nein ∧
    durchsetzungKoordiniertAngezeigtArt21
      ⟨some false, some false, false, some false, true⟩ = .ja ∧
    durchsetzungKoordiniertAngezeigtArt21
      ⟨some false, some false, true, some false, false⟩ = .ja ∧
    durchsetzungKoordiniertAngezeigtArt21
      ⟨some false, some false, false, some false, false⟩ = .offen := by
  decide

/-- **Art. 21 Abs. 1 UAbs. 1–2 (Offenheit außerhalb der Regelbeispiele):**
    Da Buchst. a–e nur Regelbeispiele („insbesondere angezeigt“) neben der allgemeinen Pflicht aus
    UAbs. 1 darstellen, liefert `durchsetzungKoordiniertAngezeigtArt21` niemals `.nein`. -/
theorem art21_abs1_nie_nein (l : DurchsetzungKoordiniertLageArt21) :
    durchsetzungKoordiniertAngezeigtArt21 l ≠ .nein := by
  unfold durchsetzungKoordiniertAngezeigtArt21
  dsimp only
  split <;> simp

/-- **Art. 27 Abs. 1–3 und Art. 35 Abs. 1–2 (Externe Warnmeldungen — materielle Pflicht vs.
    Konsultations-Verfahrensreife, Kontrast der Einleitungspflicht und des Datenbankzugriffs):**
    * Nationale Verbraucherorganisationen mit Fachwissen sind zu ermächtigen (`.ja`),
      Unternehmerverbände bleiben wegen „gegebenenfalls“ ehrlich `.offen`.
    * Bei Unionsverbänden (Art. 27 Abs. 2) besteht die materielle Ermächtigungspflicht für
      Verbraucherverbände auch vor Konsultation (`.ja`), während die Verfahrensreife erst nach
      Konsultation der Mitgliedstaaten eintritt (`.nein` → `.ja`).
    * Kontrast Art. 17 Abs. 3 vs. Art. 27 Abs. 3: Kommissionsunterrichtung löst Ermittlungspflicht
      aus (`.ja`), externe Warnmeldungen verpflichten Behörden niemals (`.nein`).
    * Kontrast Art. 35 Abs. 1 vs. Abs. 2: Zuständige Behörden, zentrale Verbindungsstellen und die
      Kommission haben unmittelbaren Datenbankzugriff (`.ja`), externe Warnstellen keinen (`.nein`). -/
theorem art27_und_art35_externe_warnmeldungen (s : ExterneWarnstelleArt27) :
    externeWarnmeldungErmaechtigungPflichtArt27
      ⟨.verbraucherorganisationNational, some true, some false, false⟩ = .ja ∧
    externeWarnmeldungErmaechtigungPflichtArt27
      ⟨.verbraucherorganisationNational, some true, none, false⟩ = .offen ∧
    externeWarnmeldungErmaechtigungPflichtArt27
      ⟨.unternehmerverbandNational, some true, some false, false⟩ = .offen ∧
    externeWarnmeldungErmaechtigungPflichtArt27
      ⟨.unionsverbandVerbraucher, none, none, false⟩ = .ja ∧
    externeWarnmeldungVerfahrensreifArt27
      ⟨.unionsverbandVerbraucher, none, none, false⟩ = .nein ∧
    externeWarnmeldungVerfahrensreifArt27
      ⟨.unionsverbandVerbraucher, none, none, true⟩ = .ja ∧
    externeWarnmeldungVerfahrensreifArt27
      ⟨.unionsverbandUnternehmer, none, none, true⟩ = .offen ∧
    einleitungspflichtNachWarnmeldungArt17Und27 .kommissionsUnterrichtungUnionsDimensionArt17Abs3 = .ja ∧
    einleitungspflichtNachWarnmeldungArt17Und27 (.externeWarnmeldungArt27 s) = .nein ∧
    datenbankZugriffZulaessigArt35 .zustaendigeBehoerde = .ja ∧
    datenbankZugriffZulaessigArt35 .kommission = .ja ∧
    datenbankZugriffZulaessigArt35 (.externeWarnstelle s) = .nein := by
  cases s <;> decide

/-- **Art. 35 Abs. 3 UAbs. 1–2 (Tagesgenaue 5-Jahres-Höchstspeicherfrist ohne redundantes
    Jahresfeld — einschl. Schalttags-Kappung `20240229` → `20290228`):**
    * Für eine Abschlussmeldung am `12. 9. 2026` (`20260912`) ist die Speicherung bei fortdauernder
      Erforderlichkeit am `12. 9. 2031` noch zulässig (`.ja`), bereits am `13. 9. 2031` zwingend
      unzulässig (`.nein`).
    * Für einen Schalttags-Auslöser am `29. 2. 2024` (`20240229`) endet die 5-Jahres-Frist am
      `28. 2. 2029` (`20290228` → `.ja`, `20290301` → `.nein`).
    * Unbegründet zurückgezogene Warnmeldungen sind sofort zu löschen (`.nein`); innerhalb der
      5 Jahre bleibt die Zulässigkeit bei ungeklärter Erforderlichkeit ehrlich `.offen`. -/
theorem art35_abs3_fuenf_jahre_zweiseitige_grenze :
    let basis : DatenbankSpeicherungLageArt35Abs3 :=
      { ausloeser := .abschlussMeldungKoordinatorArt22_b 20260912
        warnmeldungUnbegruendetZurueckgezogen := false
        pruefDatum := 20310912
        weiterhinErforderlich := some true }
    let schalttag : DatenbankSpeicherungLageArt35Abs3 :=
      { ausloeser := .einstellungMeldungArt12Abs2_a 20240229
        warnmeldungUnbegruendetZurueckgezogen := false
        pruefDatum := 20290228
        weiterhinErforderlich := some true }
    datenbankSpeicherungZulaessigArt35Abs3 basis = .ja ∧
    datenbankSpeicherungZulaessigArt35Abs3 { basis with pruefDatum := 20310913 } = .nein ∧
    datenbankSpeicherungZulaessigArt35Abs3 schalttag = .ja ∧
    datenbankSpeicherungZulaessigArt35Abs3 { schalttag with pruefDatum := 20290301 } = .nein ∧
    datenbankSpeicherungZulaessigArt35Abs3 { basis with warnmeldungUnbegruendetZurueckgezogen := true } = .nein ∧
    datenbankSpeicherungZulaessigArt35Abs3 { basis with weiterhinErforderlich := none } = .offen := by
  decide

end EuLawLean.CPC
