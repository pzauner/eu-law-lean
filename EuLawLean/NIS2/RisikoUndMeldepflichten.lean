import EuLawLean.NIS2.GeltungUndEinrichtungen
import EuLawLean.eIDAS.Sicherheit
import EuLawLean.CRA.HerstellerUndMeldepflichten
import EuLawLean.DORA.RisikoUndVorfallmeldung

/-!
# NIS-2-Richtlinie: Governance, Risikomanagementmaßnahmen und Meldepflichten (Art. 20–23, 30 RL (EU) 2022/2555)

Rechtsakt: Richtlinie (EU) 2022/2555 (NIS-2-Richtlinie), konsolidierte Fassung vom 27. 12. 2022
inkl. Berichtigung ABl. L vom 22. 12. 2023, S. 1 (`02022L2555-20221227`; Erwägungsgründe `ErwG`
aus der Amtsblatt-Erstfassung `32022L2555`; ergänzend Art. 33 Abs. 1 DSGVO aus
`02016R0679-20160504` für den fristenrechtlichen Quervergleich).

Modelliert:
* **Art. 2 Abs. 8–9 (Teilbefreiung für Sicherheits- und Verteidigungstätigkeiten)**:
  Gezielte Anbindung an `istBefreitVonArt21NachArt2Abs8` und `istBefreitVonArt23NachArt2Abs8`
  (`art20GovernanceAnwendbar`, `art21RisikomanagementAnwendbar`, `art23MeldepflichtAnwendbar`,
  `pruefeArt21MitArt2Abs8`, `pruefeArt23MitArt2Abs8`): Art. 2 Abs. 8 suspendiert ausschließlich
  Art. 21 und/oder Art. 23 in Bezug auf die betroffenen Tätigkeiten/Dienste, während
  Einrichtungsstatus, Art. 20 (Governance), Art. 27 und Kapitel VII fortgelten (für
  Vertrauensdiensteanbieter durch Art. 2 Abs. 9 gesperrt).
* **Art. 20 Abs. 1–2 (Governance und Leitungsorgan)**: Billigungs- und Überwachungspflicht der
  Leitungsorgane wesentlicher und wichtiger Einrichtungen für Risikomanagementmaßnahmen nach
  Art. 21, persönliche Verantwortlichkeit der Leitungsorgane (vorbehaltlich nationaler
  Haftungsregeln für öffentliche Einrichtungen und Bedienstete/Amtsträger in Abs. 1 UAbs. 2),
  Schulungspflicht der Leitungsorgane und Aufforderung zu regelmäßigen Mitarbeiterschulungen
  (Abs. 2) sowie systematische Abgrenzung gegenüber Art. 32 Abs. 5 Buchst. b (vorübergehendes
  Leitungsverbot nur bei wesentlichen nicht-öffentlichen Einrichtungen) und Art. 32 Abs. 6 i. V. m.
  Art. 33 Abs. 5 (persönliche Verantwortlichkeit für die Einhaltung der gesamten Richtlinie).
  Dokumentiert zudem die deutsche Sprachungenauigkeit in Art. 20 Abs. 1 („für Verstöße gegen
  diesen Artikel“ gegenüber EN „*that Article*“ und FR „*dudit article*“ = Art. 21).
* **Art. 21 Abs. 1–4 (Cybersicherheits-Risikomanagementmaßnahmen)**: Alle **10 verbindlichen
  Mindestmaßnahmen** des Art. 21 Abs. 2 Buchst. a–j auf gefahrenübergreifendem Ansatz,
  Verhältnismäßigkeits- und Stand-der-Technik-Prüfung nach Art. 21 Abs. 1 UAbs. 2 (ehrlich
  `.offen` ohne Einzelfallwertung; Fehlendes aus dem 10-Punkte-Katalog führt jedoch stets zu
  `.nein`), Lieferkettensicherheit nach Art. 21 Abs. 2 Buchst. d und Abs. 3 (einschließlich
  Berücksichtigung koordinierter Risikobewertungen nach Art. 22 Abs. 1) sowie unverzügliche
  Korrekturpflicht nach Art. 21 Abs. 4.
* **Art. 23 Abs. 1–5 und Art. 30 (Mehrstufige Meldepflicht und freiwillige Meldung)**:
  - Erheblichkeitsschwelle des Sicherheitsvorfalls nach Art. 23 Abs. 3 Buchst. a und b;
  - 24-Stunden-Frühwarnung nach Art. 23 Abs. 4 Buchst. a („unverzüglich, in jedem Fall aber
    innerhalb von 24 Stunden“ → bei `≤ 24 h` ehrlich `.offen`, bei `> 24 h` stets `.nein`, nie `.ja`);
  - 72-Stunden-Vorfallmeldung nach Art. 23 Abs. 4 Buchst. b gegenüber der verschärften
    **24-Stunden-Frist für alle Vertrauensdiensteanbieter** nach Art. 23 Abs. 4 UAbs. 2
    (Kollaps von Buchst. a und Buchst. b auf dasselbe 24-Stunden-Fenster!);
  - Zwischenbericht auf Ersuchen (Art. 23 Abs. 4 Buchst. c);
  - Abschlussbericht **spätestens 1 Monat** nach der Vorfallmeldung gemäß Buchst. b
    (Art. 23 Abs. 4 Buchst. d — ohne Unverzüglichkeitsvorbehalt, daher exakt `(1, 0)` → `.ja` und
    `(1, 1)` → `.nein`) sowie Fortschrittsbericht + Abschlussbericht innerhalb eines Monats nach
    Behandlung bei andauerndem Vorfall (Art. 23 Abs. 4 Buchst. e);
  - Haftungsprivileg der Meldung (Art. 23 Abs. 1 UAbs. 1 Satz 4) und Schutz vor Zusatzpflichten
    bei freiwilliger Meldung (Art. 30 Abs. 2 Satz 4).
* **Rechtsaktübergreifende Meldepflicht-Vergleichsbrücken**:
  - **NIS-2 Art. 23 vs. eIDAS Art. 19a / Art. 24 Abs. 2 Buchst. fb** (`EuLawLean.eIDAS.Sicherheit`);
  - **NIS-2 Art. 23 vs. DSGVO Art. 33 Abs. 1** (72 h „möglichst“ mit Verzögerungsbegründung vs.
    NIS-2 „in jedem Fall“ ohne Begründungsklausel; kumulative Parallelmeldung);
  - **NIS-2 Art. 23 vs. CRA Art. 14** (`EuLawLean.CRA.HerstellerUndMeldepflichten`: 24h/72h vs.
    14-Tage-Abschlussbericht ab Maßnahmeverfügbarkeit und ENISA+CSIRT-Meldeweg);
  - **NIS-2 Art. 23 vs. DORA Art. 19–20** (`EuLawLean.DORA.RisikoUndVorfallmeldung`:
    Level-1-RTS-Delegation vs. feste Primärrechtsfristen und *Lex-specialis*-Vorrang).

Lesarten:
* `LesartArt20Abs1Verweis` zur mehrdeutigen deutschen Formulierung in Art. 20 Abs. 1 („für
  Verstöße gegen diesen Artikel“ — EN „*that Article*“ und FR „*dudit article*“ verweisen eindeutig
  auf Art. 21, während der deutsche Wortlaut auch auf Art. 20 selbst bezogen werden kann).

Nicht modelliert:
* Sekundärrechtliche Konkretisierung der technischen und methodischen Anforderungen sowie der
  Erheblichkeitsschwellen für digitale Infrastrukturen und Dienste nach Art. 21 Abs. 5 und
  Art. 23 Abs. 11 (Durchführungsverordnung (EU) 2024/2690).
* Behördeninterne Weiterleitungs-, Rückmeldungs- und Veröffentlichungsverfahren nach Art. 23
  Abs. 5–10 sowie europäische Zertifizierungsschemata (Art. 24) und Normung (Art. 25).
* Kalendertagsgenaue Monatslängen (28–31 Tage): die 1-Monats-Frist des Art. 23 Abs. 4 Buchst. d–e
  wird exakt als Paar `(volleMonate, ueberschussTage)` modelliert.
-/

namespace EuLawLean.NIS2

open EuLawLean

/-! ## Wörtliche Zitate (`02022L2555-20221227`, ErwG `32022L2555`, DSGVO `02016R0679-20160504`) -/

def art20_1 : Zitat := zitat "02022L2555-20221227" "Art. 20 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass die Leitungsorgane wesentlicher und wichtiger \
  Einrichtungen die von diesen Einrichtungen zur Einhaltung von Artikel 21 ergriffenen \
  Risikomanagementmaßnahmen im Bereich der Cybersicherheit billigen, ihre Umsetzung überwachen und \
  für Verstöße gegen diesen Artikel durch die betreffenden Einrichtungen verantwortlich gemacht \
  werden können. Die Anwendung dieses Absatzes lässt die nationalen Rechtsvorschriften in Bezug \
  auf die für die öffentlichen Einrichtungen geltenden Haftungsregelungen sowie die Haftung von \
  öffentlichen Bediensteten und gewählten oder ernannten Amtsträgern unberührt."

def art20_2 : Zitat := zitat "02022L2555-20221227" "Art. 20 Abs. 2"
  "Die Mitgliedstaaten stellen sicher, dass die Mitglieder der Leitungsorgane wesentlicher und \
  wichtiger Einrichtungen an Schulungen teilnehmen müssen, und fordern wesentliche und wichtige \
  Einrichtungen auf, allen Mitarbeitern regelmäßig entsprechende Schulungen anzubieten, um \
  ausreichende Kenntnisse und Fähigkeiten zur Erkennung und Bewertung von Risiken sowie \
  Managementpraktiken im Bereich der Cybersicherheit und deren Auswirkungen auf die von der \
  Einrichtung erbrachten Dienste zu erwerben."

def art21_1 : Zitat := zitat "02022L2555-20221227" "Art. 21 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass wesentliche und wichtige Einrichtungen geeignete und \
  verhältnismäßige technische, operative und organisatorische Maßnahmen ergreifen, um die Risiken \
  für die Sicherheit der Netz- und Informationssysteme, die diese Einrichtungen für ihren Betrieb \
  oder für die Erbringung ihrer Dienste nutzen, zu beherrschen und die Auswirkungen von \
  Sicherheitsvorfällen auf die Empfänger ihrer Dienste und auf andere Dienste zu verhindern oder \
  möglichst gering zu halten."

def art21_1_uabs2 : Zitat := zitat "02022L2555-20221227" "Art. 21 Abs. 1 UAbs. 2"
  "Die in Unterabsatz 1 genannten Maßnahmen müssen unter Berücksichtigung des Stands der Technik \
  und gegebenenfalls der einschlägigen europäischen und internationalen Normen sowie der Kosten \
  der Umsetzung ein Sicherheitsniveau der Netz- und Informationssysteme gewährleisten, das dem \
  bestehenden Risiko angemessen ist. Bei der Bewertung der Verhältnismäßigkeit dieser Maßnahmen \
  sind das Ausmaß der Risikoexposition der Einrichtung, die Größe der Einrichtung und die \
  Wahrscheinlichkeit des Eintretens von Sicherheitsvorfällen und deren Schwere, einschließlich ihrer \
  gesellschaftlichen und wirtschaftlichen Auswirkungen, gebührend zu berücksichtigen."

def art21_2_a_j : Zitat := zitat "02022L2555-20221227" "Art. 21 Abs. 2"
  "Die in Absatz 1 genannten Maßnahmen müssen auf einem gefahrenübergreifenden Ansatz beruhen, der \
  darauf abzielt, die Netz- und Informationssysteme und die physische Umwelt dieser Systeme vor \
  Sicherheitsvorfällen zu schützen, und zumindest Folgendes umfassen: a) Konzepte in Bezug auf die \
  Risikoanalyse und Sicherheit für Informationssysteme; b) Bewältigung von Sicherheitsvorfällen; \
  c) Aufrechterhaltung des Betriebs, wie Backup-Management und Wiederherstellung nach einem \
  Notfall, und Krisenmanagement; d) Sicherheit der Lieferkette einschließlich sicherheitsbezogener \
  Aspekte der Beziehungen zwischen den einzelnen Einrichtungen und ihren unmittelbaren Anbietern \
  oder Diensteanbietern; e) Sicherheitsmaßnahmen bei Erwerb, Entwicklung und Wartung von Netz- und \
  Informationssystemen, einschließlich Management und Offenlegung von Schwachstellen; f) Konzepte \
  und Verfahren zur Bewertung der Wirksamkeit von Risikomanagementmaßnahmen im Bereich der \
  Cybersicherheit; g) grundlegende Verfahren im Bereich der Cyberhygiene und Schulungen im Bereich \
  der Cybersicherheit; h) Konzepte und Verfahren für den Einsatz von Kryptografie und \
  gegebenenfalls Verschlüsselung; i) Sicherheit des Personals, Konzepte für die Zugriffskontrolle \
  und Management von Anlagen; j) Verwendung von Lösungen zur Multi-Faktor-Authentifizierung oder \
  kontinuierlichen Authentifizierung, gesicherte Sprach-, Video- und Textkommunikation sowie \
  gegebenenfalls gesicherte Notfallkommunikationssysteme innerhalb der Einrichtung."

def art21_3 : Zitat := zitat "02022L2555-20221227" "Art. 21 Abs. 3"
  "Die Mitgliedstaaten stellen sicher, dass die Einrichtungen bei der Erwägung geeigneter \
  Maßnahmen nach Absatz 2 Buchstabe d des vorliegenden Artikels die spezifischen Schwachstellen \
  der einzelnen unmittelbaren Anbieter und Diensteanbieter sowie die Gesamtqualität der Produkte \
  und der Cybersicherheitspraxis ihrer Anbieter und Diensteanbieter, einschließlich der Sicherheit \
  ihrer Entwicklungsprozesse, berücksichtigen. Die Mitgliedstaaten stellen ferner sicher, dass die \
  Einrichtungen bei der Erwägung geeigneter Maßnahmen nach jenem Buchstaben die Ergebnisse der \
  gemäß Artikel 22 Absatz 1 durchgeführten koordinierten Risikobewertungen in Bezug auf die \
  Sicherheit kritischer Lieferketten berücksichtigen müssen."

def art21_4 : Zitat := zitat "02022L2555-20221227" "Art. 21 Abs. 4"
  "Die Mitgliedstaaten stellen sicher, dass eine Einrichtung, die feststellt, dass sie den in \
  Absatz 2 genannten Maßnahmen nicht nachkommt, unverzüglich alle erforderlichen, angemessenen und \
  verhältnismäßigen Korrekturmaßnahmen ergreift."

def art23_1 : Zitat := zitat "02022L2555-20221227" "Art. 23 Abs. 1"
  "Jeder Mitgliedstaat stellt sicher, dass wesentliche und wichtige Einrichtungen ihrem CSIRT oder \
  gegebenenfalls ihrer zuständigen Behörde gemäß Absatz 4 unverzüglich über jeden \
  Sicherheitsvorfall unterrichten, der erhebliche Auswirkungen auf die Erbringung ihrer Dienste \
  gemäß Absatz 3 (erheblicher Sicherheitsvorfall) hat. Gegebenenfalls unterrichten die \
  betreffenden Einrichtungen die Empfänger ihrer Dienste unverzüglich über diese erheblichen \
  Sicherheitsvorfälle, die die Erbringung des jeweiligen Dienstes beeinträchtigen könnten. Jeder \
  Mitgliedstaat stellt sicher, dass diese Einrichtungen unter anderem alle Informationen \
  übermitteln, die es dem CSIRT oder gegebenenfalls der zuständigen Behörde ermöglichen zu \
  ermitteln, ob der Sicherheitsvorfall grenzübergreifende Auswirkungen hat. Mit der bloßen Meldung \
  wird keine höhere Haftung der meldenden Einrichtung begründet."

def art23_3 : Zitat := zitat "02022L2555-20221227" "Art. 23 Abs. 3"
  "Ein Sicherheitsvorfall gilt als erheblich, wenn a) er schwerwiegende Betriebsstörungen der \
  Dienste oder finanzielle Verluste für die betreffende Einrichtung verursacht hat oder \
  verursachen kann; b) er andere natürliche oder juristische Personen durch erhebliche materielle \
  oder immaterielle Schäden beeinträchtigt hat oder beeinträchtigen kann."

def art23_4_a_e : Zitat := zitat "02022L2555-20221227" "Art. 23 Abs. 4 Buchst. a–e"
  "a) unverzüglich, in jedem Fall aber innerhalb von 24 Stunden nach Kenntnisnahme des erheblichen \
  Sicherheitsvorfalls, eine Frühwarnung, in der gegebenenfalls angegeben wird, ob der Verdacht \
  besteht, dass der erhebliche Sicherheitsvorfall auf rechtswidrige oder böswillige Handlungen \
  zurückzuführen ist oder grenzüberschreitende Auswirkungen haben könnte; b) unverzüglich, in \
  jedem Fall aber innerhalb von 72 Stunden nach Kenntnisnahme des erheblichen Sicherheitsvorfalls, \
  eine Meldung über den Sicherheitsvorfall, in der gegebenenfalls die unter Buchstabe a genannten \
  Informationen aktualisiert werden und eine erste Bewertung des erheblichen Sicherheitsvorfalls, \
  einschließlich seines Schweregrads und seiner Auswirkungen, sowie gegebenenfalls die \
  Kompromittierungsindikatoren angegeben werden; c) auf Ersuchen eines CSIRT oder gegebenenfalls \
  der zuständigen Behörde einen Zwischenbericht über relevante Statusaktualisierungen; d) \
  spätestens einen Monat nach Übermittlung der Meldung des Sicherheitsvorfalls gemäß Buchstabe b \
  einen Abschlussbericht, der Folgendes enthält: i) eine ausführliche Beschreibung des \
  Sicherheitsvorfalls, einschließlich seines Schweregrads und seiner Auswirkungen; ii) Angaben zur \
  Art der Bedrohung bzw. zugrunde liegenden Ursache, die wahrscheinlich den Sicherheitsvorfall \
  ausgelöst hat; iii) Angaben zu den getroffenen und laufenden Abhilfemaßnahmen; iv) \
  gegebenenfalls die grenzüberschreitenden Auswirkungen des Sicherheitsvorfalls; e) im Falle eines \
  andauernden Sicherheitsvorfalls zum Zeitpunkt der Vorlage des Abschlussberichts gemäß \
  Buchstabe d stellen die Mitgliedstaaten sicher, dass die betreffenden Einrichtungen zu diesem \
  Zeitpunkt einen Fortschrittsbericht und einen Abschlussbericht innerhalb eines Monats nach \
  Behandlung des Sicherheitsvorfalls vorlegen."

def art23_4_uabs2 : Zitat := zitat "02022L2555-20221227" "Art. 23 Abs. 4 UAbs. 2"
  "Abweichend von Unterabsatz 1 Buchstabe b unterrichtet ein Vertrauensdiensteanbieter das CSIRT \
  oder gegebenenfalls die zuständige Behörde in Bezug auf erhebliche Sicherheitsvorfälle, die sich \
  auf die Erbringung seiner Vertrauensdienste auswirken, unverzüglich, in jedem Fall aber \
  innerhalb von 24 Stunden nach Kenntnisnahme des erheblichen Sicherheitsvorfalls."

def art30_2_satz4 : Zitat := zitat "02022L2555-20221227" "Art. 30 Abs. 2"
  "Unbeschadet der Verhütung, Ermittlung, Aufdeckung und Verfolgung von Straftaten dürfen die \
  freiwilligen Meldungen nicht dazu führen, dass der meldenden Einrichtung zusätzliche \
  Verpflichtungen auferlegt werden, die nicht für sie gegolten hätten, wenn sie die Meldung nicht \
  übermittelt hätte."

def dsgvo_art33_1_vergleich : Zitat := zitat "02016R0679-20160504" "Art. 33 Abs. 1"
  "Im Falle einer Verletzung des Schutzes personenbezogener Daten meldet der Verantwortliche \
  unverzüglich und möglichst binnen 72 Stunden, nachdem ihm die Verletzung bekannt wurde, diese \
  der gemäß Artikel 55 zuständigen Aufsichtsbehörde, es sei denn, dass die Verletzung des Schutzes \
  personenbezogener Daten voraussichtlich nicht zu einem Risiko für die Rechte und Freiheiten \
  natürlicher Personen führt. Erfolgt die Meldung an die Aufsichtsbehörde nicht binnen 72 Stunden, \
  so ist ihr eine Begründung für die Verzögerung beizufügen."

def erwg101 : Zitat := zitat "32022L2555" "ErwG 101"
  "Mit dieser Richtlinie wird ein mehrstufiger Ansatz für die Meldung erheblicher \
  Sicherheitsvorfälle festgelegt, um die richtige Balance herzustellen zwischen einer zeitnahen \
  Meldung einerseits, die einer potenziellen Ausbreitung erheblicher Sicherheitsvorfälle \
  entgegenwirkt und den wesentlichen und wichtigen Einrichtungen die Möglichkeit gibt, \
  Unterstützung zu erhalten, und einer detaillierten Meldung andererseits, bei der aus \
  individuellen Sicherheitsvorfällen wichtige Lehren gezogen werden"

/-! ## Governance und Verantwortlichkeit des Leitungsorgans (Art. 20) -/

/-- Prüft, ob eine Einrichtung zu den Adressaten von Kapitel IV (Art. 20, 21 und 23) gehört:
    ausschließlich wesentliche und wichtige Einrichtungen — ausdrücklich **nicht** die
    Drittkategorie der Domänennamen-Registrierungsdienste (Art. 2 Abs. 4). -/
def unterliegtKapitelIV : EinrichtungsArt → Ergebnis
  | .wesentlich | .wichtig => .ja
  | .nichtErfasst | .domaenennamenRegistrierungsdienstSonderregime => .nein
  | .offen => .offen

/-- Prüft, ob die Governance-Pflichten nach **Art. 20** anwendbar sind:
    Art. 2 Abs. 8 befreit ausdrücklich nur von Art. 21 oder Art. 23 und lässt Art. 20 unberührt! -/
def art20GovernanceAnwendbar (s : GeltungsSachverhalt) : Ergebnis :=
  unterliegtKapitelIV (klassifiziereEinrichtung s)

/-- Prüft, ob die Risikomanagementpflichten nach **Art. 21** für die betrachteten
    Tätigkeiten/Dienste anwendbar sind (einschließlich Teilbefreiung nach **Art. 2 Abs. 8** und
    Rückausnahme für Vertrauensdiensteanbieter nach **Art. 2 Abs. 9**). -/
def art21RisikomanagementAnwendbar (s : GeltungsSachverhalt) : Ergebnis :=
  ergebnisUnd (unterliegtKapitelIV (klassifiziereEinrichtung s))
    (ergebnisNicht (istBefreitVonArt21NachArt2Abs8 s))

/-- Prüft, ob die Meldepflichten nach **Art. 23** für die betrachteten Tätigkeiten/Dienste
    anwendbar sind (einschließlich Teilbefreiung nach **Art. 2 Abs. 8** und Rückausnahme für
    Vertrauensdiensteanbieter nach **Art. 2 Abs. 9**). -/
def art23MeldepflichtAnwendbar (s : GeltungsSachverhalt) : Ergebnis :=
  ergebnisUnd (unterliegtKapitelIV (klassifiziereEinrichtung s))
    (ergebnisNicht (istBefreitVonArt23NachArt2Abs8 s))

/-- Ergebnis einer Pflichtprüfung nach Art. 21 oder Art. 23 unter sauberer Trennung zwischen
    Nichtanwendbarkeit, tätigkeitsbezogener **Teilbefreiung nach Art. 2 Abs. 8** und materieller
    Prüfungsbewertung (`Ergebnis`). -/
inductive PflichtPruefungErgebnis where
  /-- Die Einrichtung fällt nicht unter Kapitel IV (nicht erfasst oder Registrar-Sonderregime). -/
  | nichtAnwendbar
  /-- Die Einrichtung ist wesentlich/wichtig, aber für diese Tätigkeiten/Dienste nach
      **Art. 2 Abs. 8** von der geprüften Pflicht (Art. 21 bzw. Art. 23) teilbefreit. -/
  | befreitNachArt2Abs8
  /-- Materielle Prüfung (`.ja`, `.nein` oder `.offen`). -/
  | bewertung (e : Ergebnis)
deriving DecidableEq, Repr

/-- Lesarten zur deutschen Sprachfassung von **Art. 20 Abs. 1 Satz 1** („und für Verstöße gegen
    diesen Artikel durch die betreffenden Einrichtungen verantwortlich gemacht werden können“):
    * `enFrVerweisAufArt21`: Folgt der englischen („*infringements by the entities of that
      Article*“) und französischen („*violation dudit article par ces entités*“) Fassung —
      gemeint sind Verstöße der Einrichtung gegen **Art. 21** (Risikomanagementmaßnahmen).
    * `wortlautDeArt20`: Folgt dem missverständlichen deutschen Wortlaut („diesen Artikel“), der
      grammatikalisch auf Art. 20 selbst statt auf Art. 21 verweist. -/
inductive LesartArt20Abs1Verweis where
  | enFrVerweisAufArt21
  | wortlautDeArt20
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Governance-Pflichten nach Art. 20 Abs. 1–2 (ohne versteckte
    Standardwerte). -/
structure GovernanceSachverhalt where
  einrichtungsArt : EinrichtungsArt
  /-- Art. 20 Abs. 1: Hat das Leitungsorgan die Risikomanagementmaßnahmen nach Art. 21 gebilligt? -/
  art21MassnahmenGebilligt : Option Bool
  /-- Art. 20 Abs. 1: Überwacht das Leitungsorgan die Umsetzung der Art.-21-Maßnahmen? -/
  umsetzungUeberwacht : Option Bool
  /-- Art. 20 Abs. 2: Nehmen die Mitglieder des Leitungsorgans an Cybersicherheits-Schulungen teil? -/
  schulungLeitungsorganAbsolviert : Option Bool
  /-- Handelt es sich um eine öffentliche Einrichtung (Art. 20 Abs. 1 UAbs. 2: Vorbehalt nationaler
      Haftungsregelungen für öffentliche Einrichtungen, Bedienstete und Amtsträger)? -/
  istOeffentlicheEinrichtung : Bool
  /-- Nationales Haftungsrecht für öffentliche Einrichtungen/Amtsträger erlaubt persönliche
      Inanspruchnahme (nur relevant bei `istOeffentlicheEinrichtung = true`). -/
  nationalesOeffentlichesHaftungsrechtErlaubt : Option Bool
deriving DecidableEq, Repr

/-- Prüft die Erfüllung der verbindlichen Leitungsorgan-Pflichten nach Art. 20 Abs. 1 und Abs. 2
    (Billigung, Überwachung, eigene Schulung). Beachte: Die Mitarbeiterschulung nach Art. 20 Abs. 2
    Halbsatz 2 ist im Richtlinientext lediglich als Aufforderung („fordern ... auf“) ausgestaltet. -/
def governancePflichtenErfuellt (g : GovernanceSachverhalt) : Ergebnis :=
  match unterliegtKapitelIV g.einrichtungsArt with
  | .nein => .nein
  | .offen => .offen
  | .ja =>
    ergebnisUnd (vonOption g.art21MassnahmenGebilligt)
      (ergebnisUnd (vonOption g.umsetzungUeberwacht)
        (vonOption g.schulungLeitungsorganAbsolviert))

/-- Prüft, ob eine persönliche Haftbarmachung des Leitungsorgans nach **Art. 20 Abs. 1** bei einem
    Verstoß dem Grunde nach in Betracht kommt:
    * Gilt für **wesentliche und wichtige** Einrichtungen (im Unterschied zum vorübergehenden
      Leitungsverbot des Art. 32 Abs. 5 Buchst. b, das ausschließlich für wesentliche
      nicht-öffentliche Einrichtungen gilt!).
    * Bei öffentlichen Einrichtungen bleibt nationales Amtshaftungs- und Bedienstetenrecht nach
      Art. 20 Abs. 1 UAbs. 2 unberührt.
    * Da die konkrete Haftungsausgestaltung im nationalen Umsetzungsrecht erfolgt, liefert eine
      bejahte Haftungsgrundlage bei privaten Einrichtungen ehrlich `.offen` (nicht `.ja`), während
      ein fehlender Verstoß oder eine nicht erfasste Einrichtung sicher `.nein` liefert. -/
def leitungsorganHaftbarArt20Abs1
    (lesart : LesartArt20Abs1Verweis)
    (g : GovernanceSachverhalt)
    (verstossGegenArt21 : Option Bool)
    (verstossGegenArt20 : Option Bool) : Ergebnis :=
  match unterliegtKapitelIV g.einrichtungsArt with
  | .nein => .nein
  | .offen => .offen
  | .ja =>
    let massgeblicherVerstoss :=
      match lesart with
      | .enFrVerweisAufArt21 => vonOption verstossGegenArt21
      | .wortlautDeArt20 => vonOption verstossGegenArt20
    match massgeblicherVerstoss with
    | .nein => .nein
    | .offen => .offen
    | .ja =>
      if g.istOeffentlicheEinrichtung then
        match g.nationalesOeffentlichesHaftungsrechtErlaubt with
        | some false => .nein
        | some true | none => .offen
      else
        .offen

/-! ## Cybersicherheits-Risikomanagementmaßnahmen (Art. 21 Abs. 1–4) -/

/-- Alle 10 verbindlichen Mindestmaßnahmen des Cybersicherheits-Risikomanagements nach
    Art. 21 Abs. 2 Buchst. a bis j. -/
inductive MindestmassnahmeArt21 where
  /-- Buchst. a: Konzepte in Bezug auf Risikoanalyse und Sicherheit für Informationssysteme. -/
  | risikoanalyseUndSicherheit
  /-- Buchst. b: Bewältigung von Sicherheitsvorfällen. -/
  | bewaeltigungSicherheitsvorfaelle
  /-- Buchst. c: Aufrechterhaltung des Betriebs (Backup, Notfallwiederherstellung, Krisenmanagement). -/
  | betriebsaufrechterhaltungUndKrisenmanagement
  /-- Buchst. d: Sicherheit der Lieferkette (unmittelbare Anbieter und Diensteanbieter). -/
  | sicherheitDerLieferkette
  /-- Buchst. e: Erwerb, Entwicklung und Wartung inkl. Schwachstellenmanagement und -offenlegung. -/
  | erwerbEntwicklungWartungSchwachstellen
  /-- Buchst. f: Konzepte und Verfahren zur Bewertung der Wirksamkeit der Maßnahmen. -/
  | wirksamkeitsbewertung
  /-- Buchst. g: Grundlegende Verfahren der Cyberhygiene und Schulungen. -/
  | cyberhygieneUndSchulungen
  /-- Buchst. h: Konzepte und Verfahren für Kryptografie und ggf. Verschlüsselung. -/
  | kryptografieUndVerschluesselung
  /-- Buchst. i: Sicherheit des Personals, Zugriffskontrolle und Management von Anlagen. -/
  | personalsicherheitZugriffskontrolleAnlagen
  /-- Buchst. j: Multi-Faktor- oder kontinuierliche Authentifizierung sowie gesicherte
      (Notfall-)Kommunikation. -/
  | multiFaktorUndGesicherteKommunikation
deriving DecidableEq, Repr

namespace MindestmassnahmeArt21

def alle : List MindestmassnahmeArt21 :=
  [.risikoanalyseUndSicherheit, .bewaeltigungSicherheitsvorfaelle,
   .betriebsaufrechterhaltungUndKrisenmanagement, .sicherheitDerLieferkette,
   .erwerbEntwicklungWartungSchwachstellen, .wirksamkeitsbewertung,
   .cyberhygieneUndSchulungen, .kryptografieUndVerschluesselung,
   .personalsicherheitZugriffskontrolleAnlagen, .multiFaktorUndGesicherteKommunikation]

theorem alle_laenge : alle.length = 10 := rfl
theorem alle_nodup : alle.Nodup := by decide
theorem mem_alle (m : MindestmassnahmeArt21) : m ∈ alle := by cases m <;> decide

end MindestmassnahmeArt21

/-- Sachverhalt zur Prüfung des Cybersicherheits-Risikomanagements nach Art. 21 Abs. 1–4
    (ohne versteckte Standardwerte). -/
structure RisikomanagementSachverhalt where
  einrichtungsArt : EinrichtungsArt
  /-- Bewertung für jede der 10 Mindestmaßnahmen nach Art. 21 Abs. 2 Buchst. a–j (`some true` =
      umgesetzt, `some false` = fehlt, `none` = nicht geprüft). -/
  umsetzungMassnahme : MindestmassnahmeArt21 → Option Bool
  /-- Art. 21 Abs. 2 Einleitung: Gefahrenübergreifender Ansatz inkl. physischer Umwelt der Systeme? -/
  gefahrenuebergreifenderAnsatz : Option Bool
  /-- Art. 21 Abs. 3 Satz 1: Spezifische Schwachstellen sowie Produkt- und Entwicklungsqualität der
      unmittelbaren Anbieter und Diensteanbieter berücksichtigt? -/
  lieferkettenSchwachstellenBeruecksichtigt : Option Bool
  /-- Art. 21 Abs. 3 Satz 2: Ergebnisse koordinierter Risikobewertungen kritischer Lieferketten
      nach Art. 22 Abs. 1 berücksichtigt? -/
  koordinierteBewertungArt22Beruecksichtigt : Option Bool
  /-- Art. 21 Abs. 1 UAbs. 2: Angemessenheit und Verhältnismäßigkeit nach Stand der Technik,
      Normen, Kosten, Risikoexposition, Größe sowie Vorfallwahrscheinlichkeit und -schwere (Wertung!). -/
  verhaeltnismaessigUndStandDerTechnik : Option Bool

/-- Prüft, ob alle 10 Mindestmaßnahmen nach Art. 21 Abs. 2 Buchst. a–j umgesetzt sind. -/
def alleZehnMindestmassnahmenErfuellt (f : MindestmassnahmeArt21 → Option Bool) : Ergebnis :=
  MindestmassnahmeArt21.alle.foldl (fun acc m => ergebnisUnd acc (vonOption (f m))) .ja

/-- Gesamtprüfung der Risikomanagementpflichten nach Art. 21 Abs. 1–3:
    * Fehlt auch nur eine der 10 Mindestmaßnahmen (Abs. 2), der gefahrenübergreifende Ansatz oder
      eine Lieferkettenpflicht nach Abs. 3, steht der Verstoß fest (`.nein`).
    * Sind alle Strukturpflichten erfüllt, bleibt die Einhaltung von Art. 21 ohne explizite
      Verhältnismäßigkeits- und Stand-der-Technik-Feststellung nach Abs. 1 UAbs. 2 ehrlich
      `.offen`. -/
def risikomanagementKonformArt21 (r : RisikomanagementSachverhalt) : Ergebnis :=
  match unterliegtKapitelIV r.einrichtungsArt with
  | .nein => .nein
  | .offen => .offen
  | .ja =>
    let struktur :=
      ergebnisUnd (alleZehnMindestmassnahmenErfuellt r.umsetzungMassnahme)
        (ergebnisUnd (vonOption r.gefahrenuebergreifenderAnsatz)
          (ergebnisUnd (vonOption r.lieferkettenSchwachstellenBeruecksichtigt)
            (vonOption r.koordinierteBewertungArt22Beruecksichtigt)))
    ergebnisUnd struktur (vonOption r.verhaeltnismaessigUndStandDerTechnik)

/-- Gesamtprüfung der Risikomanagementpflichten nach **Art. 21** unter Einbindung des
    `GeltungsSachverhalt` und einer etwaigen **Teilbefreiung nach Art. 2 Abs. 8** (sowie
    Art. 2 Abs. 9 für Vertrauensdiensteanbieter). -/
def pruefeArt21MitArt2Abs8
    (s : GeltungsSachverhalt) (r : RisikomanagementSachverhalt) : PflichtPruefungErgebnis :=
  let art := klassifiziereEinrichtung s
  match unterliegtKapitelIV art with
  | .nein => .nichtAnwendbar
  | .offen => .bewertung .offen
  | .ja =>
    match istBefreitVonArt21NachArt2Abs8 s with
    | .ja => .befreitNachArt2Abs8
    | .offen => .bewertung .offen
    | .nein => .bewertung (risikomanagementKonformArt21 { r with einrichtungsArt := art })

/-- Art. 21 Abs. 4: Stellt eine Einrichtung fest, dass sie den Maßnahmen nach Abs. 2 nicht
    nachkommt, muss sie unverzüglich Korrekturmaßnahmen ergreifen. -/
def korrekturpflichtArt21Abs4 (verstossGegenAbs2Festgestellt : Option Bool)
    (korrekturmassnahmenUnverzueglichErgriffen : Option Bool) : Ergebnis :=
  match verstossGegenAbs2Festgestellt with
  | some false => .ja
  | none => .offen
  | some true =>
    match korrekturmassnahmenUnverzueglichErgriffen with
    | some false => .nein
    | some true | none => .offen

/-! ## Mehrstufige Vorfallmeldung (Art. 23 Abs. 1–5) und freiwillige Meldung (Art. 30) -/

/-- Prüfung der Erheblichkeit eines Sicherheitsvorfalls nach **Art. 23 Abs. 3** (alternative
    Kriterien Buchst. a oder Buchst. b). -/
def istErheblicherSicherheitsvorfallArt23Abs3
    (schwerwiegendeBetriebsstoerungOderFinanzverlust : Option Bool)
    (erheblicherSchadenAndererPersonen : Option Bool) : Ergebnis :=
  ergebnisOder (vonOption schwerwiegendeBetriebsstoerungOderFinanzverlust)
    (vonOption erheblicherSchadenAndererPersonen)

/-- Exakte Monatsdauer als Paar `(volleMonate, ueberschussTage)` zur Vermeidung von
    30-Tage-Approximationen bei der 1-Monats-Frist des Art. 23 Abs. 4 Buchst. d und e. -/
structure MonatsDauer where
  volleMonate : Nat
  ueberschussTage : Nat
deriving DecidableEq, Repr

/-- Prüft, ob eine `MonatsDauer` innerhalb eines Monats liegt (`< 1` voller Monat oder exakt
    `1` voller Monat ohne Überschusstage). -/
def innerhalbEinesMonats (d : MonatsDauer) : Bool :=
  d.volleMonate < 1 || (d.volleMonate == 1 && d.ueberschussTage == 0)

/-- Die vier Meldestufen des mehrstufigen Meldeverfahrens nach **Art. 23 Abs. 4**. -/
inductive MeldeStufeArt23 where
  /-- Art. 23 Abs. 4 Buchst. a: Frühwarnung unverzüglich, in jedem Fall innerhalb von 24 Stunden
      nach Kenntnisnahme. -/
  | fruehwarnung24h (stundenAbKenntnis : Nat)
  /-- Art. 23 Abs. 4 Buchst. b und UAbs. 2: Meldung über den Sicherheitsvorfall unverzüglich,
      in jedem Fall innerhalb von 72 Stunden nach Kenntnisnahme — für Vertrauensdiensteanbieter
      (qualifiziert oder nichtqualifiziert) bei Auswirkungen auf ihre Vertrauensdienste jedoch
      abweichend innerhalb von **24 Stunden** (UAbs. 2). -/
  | vorfallmeldung (stundenAbKenntnis : Nat) (istVertrauensdiensteanbieter : Bool)
  /-- Art. 23 Abs. 4 Buchst. c: Zwischenbericht auf Ersuchen des CSIRT oder der zuständigen
      Behörde. -/
  | zwischenberichtAufErsuchen (ersuchenErfolgt : Bool) (uebermittelt : Option Bool)
  /-- Art. 23 Abs. 4 Buchst. d und e: Abschlussbericht spätestens 1 Monat nach Übermittlung der
      Vorfallmeldung gemäß Buchst. b; bei andauerndem Vorfall zum Monatsende stattdessen
      Fortschrittsbericht zum Monatsende und Abschlussbericht innerhalb eines Monats nach
      Behandlung des Vorfalls. -/
  | abschlussbericht1Monat
      (vorfallAndauerndZumMonatsende : Bool)
      (dauerAbVorfallmeldung : MonatsDauer)
      (fortschrittsberichtGelegt : Option Bool)
      (dauerAbBehandlung : Option MonatsDauer)
deriving DecidableEq, Repr

/-- Frist- und Erfüllungsprüfung der Meldestufen nach **Art. 23 Abs. 4**:
    * Frühwarnung (`24 h`) und Vorfallmeldung (`72 h` bzw. `24 h` für Vertrauensdiensteanbieter):
      Beide verlangen „unverzüglich, in jedem Fall aber innerhalb von …“. Eine Überschreitung der
      Stundengrenze ist stets `.nein`; innerhalb der Stundengrenze bleibt die Unverzüglichkeit
      ehrlich `.offen` (niemals `.ja`).
    * Abschlussbericht (Buchst. d und e): enthält **kein** Unverzüglichkeitsmerkmal („spätestens
      einen Monat“ / „innerhalb eines Monats“), sodass fristgerechte Vorlage `.ja` und
      Überschreitung `.nein` liefert. -/
def meldestufeEingehaltenArt23 : MeldeStufeArt23 → Ergebnis
  | .fruehwarnung24h h =>
    if 24 < h then .nein else .offen
  | .vorfallmeldung h istVda =>
    let hoechstStunden := if istVda then 24 else 72
    if hoechstStunden < h then .nein else .offen
  | .zwischenberichtAufErsuchen ersuchen uebermittelt =>
    if !ersuchen then .ja else vonOption uebermittelt
  | .abschlussbericht1Monat false dauerAbMeldung _ _ =>
    vonBool (innerhalbEinesMonats dauerAbMeldung)
  | .abschlussbericht1Monat true dauerAbMeldung fortschritt dauerAbBehandlung =>
    if !innerhalbEinesMonats dauerAbMeldung then
      .nein
    else
      match fortschritt with
      | some false => .nein
      | none => .offen
      | some true =>
        match dauerAbBehandlung with
        | none => .offen
        | some dAbschluss => vonBool (innerhalbEinesMonats dAbschluss)

/-- Gesamtprüfung einer Meldestufe nach **Art. 23 Abs. 4** unter Einbindung des
    `GeltungsSachverhalt` und einer etwaigen **Teilbefreiung nach Art. 2 Abs. 8** (sowie
    Art. 2 Abs. 9 für Vertrauensdiensteanbieter). -/
def pruefeArt23MitArt2Abs8
    (s : GeltungsSachverhalt) (stufe : MeldeStufeArt23) : PflichtPruefungErgebnis :=
  let art := klassifiziereEinrichtung s
  match unterliegtKapitelIV art with
  | .nein => .nichtAnwendbar
  | .offen => .bewertung .offen
  | .ja =>
    match istBefreitVonArt23NachArt2Abs8 s with
    | .ja => .befreitNachArt2Abs8
    | .offen => .bewertung .offen
    | .nein => .bewertung (meldestufeEingehaltenArt23 stufe)

/-- **Art. 23 Abs. 1 UAbs. 1 Satz 4**: Mit der bloßen Meldung wird keine höhere Haftung der
    meldenden Einrichtung begründet. -/
def bloeseMeldungBegruendetHoehereHaftung : Bool := false

/-- **Art. 30 Abs. 2 Satz 4**: Freiwillige Meldungen dürfen nicht dazu führen, dass der meldenden
    Einrichtung zusätzliche Verpflichtungen auferlegt werden, die ohne Meldung nicht gegolten
    hätten. -/
def freiwilligeMeldungBegruendetZusatzpflichten : Bool := false

/-! ## Rechtsaktübergreifende Meldepflicht-Vergleichsbrücken (eIDAS, DSGVO, CRA, DORA) -/

/-- Vergleichsmodell für die 72-Stunden-Meldepflicht nach **Art. 33 Abs. 1 DSGVO** gegenüber
    **Art. 23 Abs. 4 Buchst. b NIS-2**:
    * Art. 33 Abs. 1 Satz 1 DSGVO: „unverzüglich und **möglichst** binnen 72 Stunden“; bei
      Überschreitung ist nach Satz 2 eine **Begründung für die Verzögerung** beizufügen (daher bei
      `> 72 h` mit Begründung `.offen`, ohne Begründung `.nein`).
    * Art. 23 Abs. 4 Buchst. b NIS-2: „unverzüglich, **in jedem Fall** aber innerhalb von 72
      Stunden“ — **keine** Verzögerungs-Begründungsklausel, sodass `> 72 h` stets `.nein` ist! -/
def dsgvoArt33FristBewertung (stundenAbKenntnis : Nat) (begruendungBeigefuegt : Option Bool) :
    Ergebnis :=
  if stundenAbKenntnis ≤ 72 then
    .offen
  else
    match begruendungBeigefuegt with
    | some false => .nein
    | some true | none => .offen

/-- Ergebnis des Vergleichs zwischen NIS-2 Art. 23 und den Parallelmeldepflichten aus DSGVO,
    CRA, eIDAS und DORA. -/
structure MeldepflichtVergleichsProfil where
  nis2Stufe : Ergebnis
  dsgvoArt33 : Ergebnis
  craArt14 : Ergebnis
  doraArt19Level1 : Ergebnis
  eidasArt19a : Ergebnis
  eidasArt24fb : Ergebnis
deriving DecidableEq, Repr

/-! ## Beweise, Grenzwerte und Strukturtheoreme -/

/-- **Art. 20 Abs. 1**: Abweichung zwischen der englischen/französischen Lesart (Art. 21) und dem
    missverständlichen deutschen Wortlaut („diesen Artikel“ = Art. 20), wenn ein Verstoß gegen
    Art. 21 vorliegt, aber kein eigenständiger Verstoß gegen Art. 20. -/
theorem art20_abs1_lesarten_divergenz :
    let g : GovernanceSachverhalt :=
      { einrichtungsArt := .wesentlich
        art21MassnahmenGebilligt := some true
        umsetzungUeberwacht := some true
        schulungLeitungsorganAbsolviert := some true
        istOeffentlicheEinrichtung := false
        nationalesOeffentlichesHaftungsrechtErlaubt := none }
    leitungsorganHaftbarArt20Abs1 .enFrVerweisAufArt21 g (some true) (some false) = .offen ∧
    leitungsorganHaftbarArt20Abs1 .wortlautDeArt20 g (some true) (some false) = .nein := by
  decide

/-- **Teilbefreiung nach Art. 2 Abs. 8 in Kapitel IV (Art. 20 vs. Art. 21 und Art. 23)**:
    * Wird eine wesentliche Einrichtung (z. B. großer Cloud- oder Infrastrukturbetreiber) nach
      Art. 2 Abs. 8 für bestimmte Verteidigungs- oder Sicherheitstätigkeiten von Art. 21 und Art. 23
      ausgenommen, bleibt sie `.wesentlich`, unterliegt weiter **Art. 20** (Governance) und
      **Art. 27** (Register), während **Art. 21** und **Art. 23** für diese Tätigkeiten
      `.befreitNachArt2Abs8` sind.
    * Bei bloßer Teilbefreiung von Art. 21 (`nurArt21`) bleibt Art. 23 uneingeschränkt aktiv.
    * Bei einem Vertrauensdiensteanbieter sperrt **Art. 2 Abs. 9** die Teilbefreiung vollständig,
      sodass sowohl Art. 21 als auch Art. 23 weiterhin verbindlich geprüft werden. -/
theorem art2_abs8_teilbefreiung_suspendiert_nur_art21_und_art23 :
    let daten : UnternehmensDaten :=
      { beschaeftigte := 300
        jahresumsatzEuro := 80_000_000
        jahresbilanzsummeEuro := 60_000_000
        oeffentlicheBeteiligungMind25Prozent := false
        aggregierteKlasseMitPartnern := some none
        mitgliedstaatWendetUnabhaengigkeitErwG16An := some false }
    let sAbs8Beide : GeltungsSachverhalt :=
      { datum := datumAnwendungsbeginn
        rolle := .sonstigeAnhangI .digitaleInfrastruktur
        groessenDaten := some daten
        erbringtDiensteOderTaetigkeitInUnion := some true
        istJustizParlamentOderZentralbank := some false
        oeffentlicheVerwaltungSicherheitVerteidigungStrafverfolgung := some false
        nationaleAusnahmeSicherheitArt2Abs8 := some .art21UndArt23
        doraArt2Abs4NationalAusgenommen := some false
        istKritischeEinrichtungCER := some false
        einstufungArt2Abs2BbisE := some .nichtEingestuft
        altBetreiberWesentlicherDiensteArt3Abs1g := some false
        mitgliedstaatNutztOptInArt2Abs5 := some false }
    let sAbs8NurArt21 : GeltungsSachverhalt :=
      { sAbs8Beide with nationaleAusnahmeSicherheitArt2Abs8 := some .nurArt21 }
    let sQvda : GeltungsSachverhalt :=
      { sAbs8Beide with rolle := .qualifizierterVertrauensdiensteanbieter }
    let rOhneMfa : RisikomanagementSachverhalt :=
      { einrichtungsArt := .wesentlich
        umsetzungMassnahme := fun m =>
          if m == .multiFaktorUndGesicherteKommunikation then some false else some true
        gefahrenuebergreifenderAnsatz := some true
        lieferkettenSchwachstellenBeruecksichtigt := some true
        koordinierteBewertungArt22Beruecksichtigt := some true
        verhaeltnismaessigUndStandDerTechnik := some true }
    klassifiziereEinrichtung sAbs8Beide = .wesentlich ∧
    art20GovernanceAnwendbar sAbs8Beide = .ja ∧
    art27RegisterpflichtAnwendbar sAbs8Beide true = .ja ∧
    art21RisikomanagementAnwendbar sAbs8Beide = .nein ∧
    art23MeldepflichtAnwendbar sAbs8Beide = .nein ∧
    pruefeArt21MitArt2Abs8 sAbs8Beide rOhneMfa = .befreitNachArt2Abs8 ∧
    pruefeArt23MitArt2Abs8 sAbs8Beide (.fruehwarnung24h 25) = .befreitNachArt2Abs8 ∧
    art21RisikomanagementAnwendbar sAbs8NurArt21 = .nein ∧
    art23MeldepflichtAnwendbar sAbs8NurArt21 = .ja ∧
    pruefeArt21MitArt2Abs8 sAbs8NurArt21 rOhneMfa = .befreitNachArt2Abs8 ∧
    pruefeArt23MitArt2Abs8 sAbs8NurArt21 (.fruehwarnung24h 25) = .bewertung .nein ∧
    art21RisikomanagementAnwendbar sQvda = .ja ∧
    art23MeldepflichtAnwendbar sQvda = .ja ∧
    pruefeArt21MitArt2Abs8 sQvda rOhneMfa = .bewertung .nein ∧
    pruefeArt23MitArt2Abs8 sQvda (.fruehwarnung24h 25) = .bewertung .nein := by
  decide

/-- **Kapitel IV (Art. 20, 21, 23)** gilt für wesentliche und wichtige Einrichtungen, aber
    ausdrücklich **nicht** für die Drittkategorie der Domänennamen-Registrierungsdienste
    (Art. 2 Abs. 4). -/
theorem kapitelIV_nicht_fuer_domaenenregistrare :
    unterliegtKapitelIV .wesentlich = .ja ∧
    unterliegtKapitelIV .wichtig = .ja ∧
    unterliegtKapitelIV .domaenennamenRegistrierungsdienstSonderregime = .nein ∧
    unterliegtKapitelIV .nichtErfasst = .nein := by
  decide

/-- **Art. 21 Abs. 2**: Fehlt auch nur eine der 10 verbindlichen Mindestmaßnahmen (z. B.
    Lieferkettensicherheit nach Buchst. d oder MFA nach Buchst. j), ist das Risikomanagement
    zwingend nicht konform (`.nein`); sind alle 10 Maßnahmen und Abs. 3 erfüllt, bleibt die
    Konformität ohne geklärte Verhältnismäßigkeitswertung nach Abs. 1 UAbs. 2 ehrlich `.offen`. -/
theorem art21_fehlende_mindestmassnahme_immer_nein :
    let alleDa : RisikomanagementSachverhalt :=
      { einrichtungsArt := .wesentlich
        umsetzungMassnahme := fun _ => some true
        gefahrenuebergreifenderAnsatz := some true
        lieferkettenSchwachstellenBeruecksichtigt := some true
        koordinierteBewertungArt22Beruecksichtigt := some true
        verhaeltnismaessigUndStandDerTechnik := none }
    let ohneMfa : RisikomanagementSachverhalt :=
      { alleDa with
        umsetzungMassnahme := fun m =>
          if m == .multiFaktorUndGesicherteKommunikation then some false else some true
        verhaeltnismaessigUndStandDerTechnik := some true }
    let ohneArt22 : RisikomanagementSachverhalt :=
      { alleDa with
        koordinierteBewertungArt22Beruecksichtigt := some false
        verhaeltnismaessigUndStandDerTechnik := some true }
    risikomanagementKonformArt21 alleDa = .offen ∧
    risikomanagementKonformArt21 { alleDa with verhaeltnismaessigUndStandDerTechnik := some true } = .ja ∧
    risikomanagementKonformArt21 ohneMfa = .nein ∧
    risikomanagementKonformArt21 ohneArt22 = .nein := by
  decide

/-- **Beidseitige Fristgrenzen des Art. 23 Abs. 4**:
    * Frühwarnung (Buchst. a): `24 h` → `.offen`, `25 h` → `.nein`.
    * Regel-Vorfallmeldung (Buchst. b): `72 h` → `.offen`, `73 h` → `.nein`.
    * Vertrauensdiensteanbieter-Vorfallmeldung (UAbs. 2): `24 h` → `.offen`, `25 h` → `.nein`.
    * Abschlussbericht (Buchst. d): `(1, 0)` → `.ja`, `(1, 1)` → `.nein`.
    * Andauernder Vorfall (Buchst. e): Fortschrittsbericht bei `(1, 0)` + Abschlussbericht `(1, 0)`
      nach Behandlung → `.ja`, bei `(1, 1)` nach Behandlung → `.nein`. -/
theorem art23_meldefristen_beidseitige_grenzen :
    meldestufeEingehaltenArt23 (.fruehwarnung24h 24) = .offen ∧
    meldestufeEingehaltenArt23 (.fruehwarnung24h 25) = .nein ∧
    meldestufeEingehaltenArt23 (.vorfallmeldung 72 false) = .offen ∧
    meldestufeEingehaltenArt23 (.vorfallmeldung 73 false) = .nein ∧
    meldestufeEingehaltenArt23 (.vorfallmeldung 24 true) = .offen ∧
    meldestufeEingehaltenArt23 (.vorfallmeldung 25 true) = .nein ∧
    meldestufeEingehaltenArt23 (.abschlussbericht1Monat false ⟨1, 0⟩ none none) = .ja ∧
    meldestufeEingehaltenArt23 (.abschlussbericht1Monat false ⟨1, 1⟩ none none) = .nein ∧
    meldestufeEingehaltenArt23 (.abschlussbericht1Monat true ⟨1, 0⟩ (some true) (some ⟨1, 0⟩)) = .ja ∧
    meldestufeEingehaltenArt23 (.abschlussbericht1Monat true ⟨1, 0⟩ (some true) (some ⟨1, 1⟩)) = .nein := by
  decide

/-- **Unverzüglichkeits-Sperre (Art. 23 Abs. 4 Buchst. a, b und UAbs. 2)**:
    Weder die 24h-Frühwarnung noch die Vorfallmeldung (72h bzw. 24h für VDA) liefern jemals `.ja`,
    weil stets zusätzlich das unbestimmte Merkmal „unverzüglich“ erfüllt sein muss. -/
theorem art23_fruehwarnung_und_vorfallmeldung_nie_ja (h : Nat) (vda : Bool) :
    meldestufeEingehaltenArt23 (.fruehwarnung24h h) ≠ .ja ∧
    meldestufeEingehaltenArt23 (.vorfallmeldung h vda) ≠ .ja := by
  constructor
  · simp [meldestufeEingehaltenArt23]; split <;> decide
  · cases vda <;> simp [meldestufeEingehaltenArt23] <;> split <;> decide

/-- **Kollaps der Meldestufen bei Vertrauensdiensteanbietern (Art. 23 Abs. 4 Buchst. a vs. UAbs. 2)**:
    Abweichend von Buchst. b (72 h) fällt die vollständige Vorfallmeldung für
    Vertrauensdiensteanbieter auf exakt dasselbe 24-Stunden-Zeitfenster wie die Frühwarnung nach
    Buchst. a; zugleich stimmen die Bewertungen mit `EuLawLean.eIDAS.nis2Meldepflicht` überein. -/
theorem vda_vorfallmeldung_kollabiert_auf_24h_und_eidas_konsistenz (h : Nat) :
    meldestufeEingehaltenArt23 (.vorfallmeldung h true) =
      meldestufeEingehaltenArt23 (.fruehwarnung24h h) ∧
    meldestufeEingehaltenArt23 (.vorfallmeldung h true) =
      EuLawLean.eIDAS.rechtzeitig (EuLawLean.eIDAS.nis2Meldepflicht true) ⟨0, h⟩ ∧
    meldestufeEingehaltenArt23 (.vorfallmeldung h false) =
      EuLawLean.eIDAS.rechtzeitig (EuLawLean.eIDAS.nis2Meldepflicht false) ⟨0, h⟩ := by
  simp [meldestufeEingehaltenArt23, EuLawLean.eIDAS.rechtzeitig,
    EuLawLean.eIDAS.nis2Meldepflicht, EuLawLean.eIDAS.Vorfallzeiten.ab]

/-- **Quervergleich NIS-2 Art. 23 vs. DSGVO Art. 33 Abs. 1 bei 73 Stunden nach Kenntnisnahme**:
    Während eine Meldung nach 73 Stunden unter Art. 23 Abs. 4 Buchst. b NIS-2 zwingend verfristet
    ist (`.nein`, „in jedem Fall aber innerhalb von 72 Stunden“), lässt Art. 33 Abs. 1 Satz 2 DSGVO
    eine begründete Verspätung zu (`.offen`), sofern eine Begründung beigefügt wird. -/
theorem vergleich_nis2_vs_dsgvo_73h :
    meldestufeEingehaltenArt23 (.vorfallmeldung 73 false) = .nein ∧
    dsgvoArt33FristBewertung 73 (some true) = .offen ∧
    dsgvoArt33FristBewertung 73 (some false) = .nein := by
  decide

/-- **Quervergleich NIS-2 Art. 23 vs. CRA Art. 14 (`EuLawLean.CRA`)**:
    * Frühwarnung (24 h) und Meldung (72 h) sind in beiden Rechtsakten identisch stufen- und
      unverzüglichkeitsgeprägt (`24`/`25` und `72`/`73`).
    * Beim Abschlussbericht divergieren die Fristanknüpfungen scharf: Für aktiv ausgenutzte
      Schwachstellen läuft die 14-Tage-Frist nach Art. 14 Abs. 2 Buchst. c CRA erst ab
      Verfügbarkeit einer Maßnahme (vorher `.ja` ohne Monatsgrenze), während NIS-2 Art. 23 Abs. 4
      Buchst. d nach 1 Monat ohne Behebung zumindest einen Fortschrittsbericht verlangt. -/
theorem vergleich_nis2_vs_cra_art14 :
    meldestufeEingehaltenArt23 (.fruehwarnung24h 24) =
      EuLawLean.CRA.meldefristEingehalten (.fruehwarnung24h 24) ∧
    meldestufeEingehaltenArt23 (.fruehwarnung24h 25) =
      EuLawLean.CRA.meldefristEingehalten (.fruehwarnung24h 25) ∧
    meldestufeEingehaltenArt23 (.vorfallmeldung 72 false) =
      EuLawLean.CRA.meldefristEingehalten (.meldung72h 72) ∧
    meldestufeEingehaltenArt23 (.vorfallmeldung 73 false) =
      EuLawLean.CRA.meldefristEingehalten (.meldung72h 73) ∧
    EuLawLean.CRA.meldefristEingehalten (.abschlussberichtSchwachstelle none) = .ja ∧
    meldestufeEingehaltenArt23 (.abschlussbericht1Monat true ⟨1, 0⟩ (some false) none) = .nein := by
  decide

/-- **Quervergleich NIS-2 Art. 23 vs. DORA Art. 19–20 (`EuLawLean.DORA`) und eIDAS Art. 24 Abs. 2
    Buchst. fb (`EuLawLean.eIDAS`)**:
    * DORA Art. 19 Abs. 4 legt im Level-1-Primärtext keine festen Stundenfristen fest (Delegation
      an RTS (EU) 2025/301: 4 h ab Einstufung / 24 h ab Kenntnis) → ohne RTS-Parameter `.offen`,
      während NIS-2 nach 25 h (Frühwarnung) bereits auf Level 1 `.nein` liefert.
    * Bei einem erst nach 30 h entdeckten und nach 32 h gemeldeten Vorfall eines qualifizierten
      Vertrauensdiensteanbieters ist die Meldung nach eIDAS Art. 24 Abs. 2 Buchst. fb (Frist ab
      Vorfall) bereits `.nein`, nach NIS-2 Art. 23 Abs. 4 UAbs. 2 (2 h nach Kenntnis) jedoch
      noch innerhalb der 24-Stunden-Höchstfrist (`.offen`). -/
theorem vergleich_nis2_vs_dora_und_eidas :
    let doraOhneRts : EuLawLean.DORA.MeldeStufenSachverhalt :=
      { stufe := .erstmeldung
        rtsFristStunden := none
        verstricheneStunden := 25
        statusOderHandhabungErheblichGeaendert := some false
        behordenAntragZwischenmeldung := some false
        ursachenanalyseAbgeschlossen := some false
        tatsaechlicheAuswirkungenBezifferbar := some false
        minderungsmassnahmenGetroffen := false }
    EuLawLean.DORA.meldeFristEingehaltenArt19Abs4 doraOhneRts = .offen ∧
    meldestufeEingehaltenArt23 (.fruehwarnung24h 25) = .nein ∧
    EuLawLean.eIDAS.rechtzeitig (EuLawLean.eIDAS.eidasMeldepflicht true) ⟨30, 32⟩ = .nein ∧
    meldestufeEingehaltenArt23 (.vorfallmeldung 2 true) = .offen := by
  decide

end EuLawLean.NIS2
