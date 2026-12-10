import EuLawLean.DGA.Datenvermittlung
import EuLawLean.DataAct.CloudWechsel

/-!
# Data Governance Act: Datenaltruismus, internationaler Drittlandszugriff, Rechtsschutz und Sanktionen (Art. 2 Nr. 16, Art. 16–22, 24, 27–28, 31, 34, 38 VO (EU) 2022/868; Brücke zu Art. 32 Data Act)

Rechtsakt: Verordnung (EU) 2022/868 des Europäischen Parlaments und des Rates vom 30. Mai 2022
über europäische Daten-Governance (Daten-Governance-Rechtsakt / DGA), konsolidierte Fassung vom
3. 6. 2022 inkl. Berichtigung ABl. L 90204 vom 21. 12. 2023 (`02022R0868-20220603`;
Erwägungsgründe aus Erstfassung `32022R0868`).
Schnittstelle zum Data Act / Datenverordnung (VO (EU) 2023/2854, `02023R2854-20231222`) über
`EuLawLean.DataAct.CloudWechsel` (einschließlich `EuLawLean.DataAct.DatenzugangUndKMU`).

Sprachfassungs- und Berichtigungshinweis zu **Art. 31 Abs. 3 und Abs. 4 DGA**:
* **Art. 31 Abs. 4 (Negationsfehler im deutschen Text):** Im deutschen Text sowohl der Erstfassung
  `32022R0868` als auch der konsolidierten Fassung `02022R0868-20220603` (die Berichtigung
  ABl. L 90204 vom 21. 12. 2023 korrigierte allein Art. 36) lautet Art. 31 Abs. 4: *„Sind die in
  Absatz 2 oder 3 festgelegten Bedingungen **nicht** erfüllt, so überträgt … nur die auf das
  Ersuchen hin zulässige Mindestmenge an Daten.“* Die englische Fassung (*„If the conditions laid
  down in paragraph 2 or 3 **are met**“*), die französische Fassung (*„Si les conditions prévues
  par le paragraphe 2 ou 3 **sont réunies**“*) sowie **Art. 32 Abs. 4 Data Act** (*„Sind die
  Voraussetzungen nach Absatz 2 oder Absatz 3 **erfüllt**“*) besagen das exakte Gegenteil.
  `LesartArt31Abs4.wortlautDE` dokumentiert diesen offensichtlichen Text- oder Übersetzungsfehler als
  nicht tragfähigen Textbefund (nach ständiger EuGH-Rechtsprechung zur einheitlichen Auslegung,
  vgl. C-449/93 *Rockfon*, Rn. 28, unhaltbar und selbstwidersprüchlich zu Art. 31 Abs. 3 „nur dann“).
* **Art. 31 Abs. 3 (Kollisionsschwelle DE vs. EN/FR):** Während die deutsche Fassung erst bei einer
  sicheren Kollision greift (*„in Widerspruch … bringen würde“*), lösen die englische (*„would risk
  putting … in conflict“*) und französische (*„risque de mettre … en conflit“*) Fassung die
  Schutzsperre bereits bei einem **Kollisionsrisiko** aus (`LesartKollisionsschwelleArt31Abs3`).

Modelliert:
* **Art. 2 Nr. 16, Art. 16–22 und Art. 24 (Anerkannte datenaltruistische Organisationen)**:
  - Freiwillige Eintragung (ErwG 46) und EU-Gütesiegel „in der Union anerkannte datenaltruistische
    Organisation“ samt gemeinsamem Logo und QR-Code (Art. 17 Abs. 2).
  - Eintragungsanforderungen nach **Art. 18 Buchst. a–e**: datenaltruistische Tätigkeiten,
    Rechtspersönlichkeit nach nationalem Recht für Ziele von allgemeinem Interesse, Tätigkeit ohne
    Erwerbszweck und rechtliche Unabhängigkeit von Erwerbsorganisationen, **funktionale Trennung**
    (Buchst. d — im formal bewiesenen Kontrast zur zwingend **gesonderten juristischen Person**
    nach Art. 12 Buchst. a!) sowie Einhaltung des Regelwerks nach Art. 22 Abs. 1 (spätestens
    18 Monate nach Inkrafttreten der delegierten Rechtsakte).
  - Eintragungsverfahren nach **Art. 19**: **12-Wochen-Eintragungsfrist** ab Eingang des Antrags
    auf Registrierung (nach Übermittlung aller nach Abs. 4 erforderlichen Informationen und
    positiver Bewertung nach Art. 18) mit unionsweiter Geltung (Abs. 5) und
    **14-Tage-Änderungsmeldepflicht** (Abs. 7).
  - Transparenz- und Berichtspflichten (**Art. 20**: Aufzeichnungen nach Abs. 1 Buchst. a–d und
    jährlicher Tätigkeitsbericht nach Abs. 2 Buchst. a–e), besondere Schutzpflichten (**Art. 21**:
    Vorabinformation, Zweckbindung, Verbot irreführender Vermarktung, Einwilligungs- und
    Widerrufswerkzeuge, Sicherheit, Meldung unbefugter Zugriffe, Drittlandsangabe) sowie Aufsicht
    samt 30-Tage-Stellungnahmefrist, Verlust der Bezeichnung und Registerstreichung (**Art. 24
    Abs. 3 und 5**).
* **Art. 31 DGA & Brücke zu Art. 32 Data Act (`02023R2854-20231222`)**:
  - Schutz in der Union gespeicherter nicht-personenbezogener Daten vor unrechtmäßigem staatlichem
    Drittlandszugriff: völkerrechtliche Übereinkunft als Anerkennungs- und Vollstreckungsgrundlage
    (Abs. 2), hilfsweise strenge kumulative Drei-Stufen-Prüfung des Drittlandsrechtssystems bei
    Rechtskollision (Abs. 3 Buchst. a–c: Begründung/Verhältnismäßigkeit/Bestimmtheit, gerichtliche
    Überprüfung des Einwands, Befugnis zur Berücksichtigung der unions- oder mitgliedstaatlich
    geschützten Interessen); klare Trennung zwischen `bedingungenArt31Abs2Oder3Erfuellt` und der
    Zulässigkeit einer freiwilligen Übertragung ohne Rechtskollision
    (`freiwilligeUebertragungArt31Zulaessig`).
  - Formale Modellierung und Divergenzbeweise für:
    1. **DE-Negationsumkehr in Art. 31 Abs. 4** (`wortlautDE` als unhaltbarer Textbefund vs.
       `systematischENFR`, Selbstwiderspruch zu Art. 31 Abs. 3 „nur dann“ und Kernabgleich mit
       Art. 32 Abs. 4 Data Act);
    2. **DE-vs.-EN/FR-Kollisionsschwelle in Art. 31 Abs. 3** (`enFrKollisionsrisiko` vs.
       `deSichereKollision`);
    3. **Fehlender Behördenkonsultations- und 1-Monats-Ablehnungsmechanismus im DGA** gegenüber
       Art. 32 Abs. 3 UAbs. 2 Data Act (bei ausgelöstem Kollisionsrisiko, inkl. Pflichtkonsultation
       bei nationaler Sicherheit und Verteidigung im Data Act);
    4. **Enge Vorab-Unterrichtungspflicht in Art. 31 Abs. 5 DGA**: Wortlaut erfasst nur Ersuchen
       einer „Verwaltungsbehörde eines Drittlands“, nicht unmittelbare Gerichtsentscheidungen
       eines Drittlands (trotz Einbeziehung von Gerichten in Abs. 2 und 3), mit
       Strafverfolgungsausnahme;
    5. **Zeitlicher Vorlauf**: Art. 31 DGA gilt bereits ab `20230924` (Art. 38 DGA), Art. 32 Data
       Act erst ab `20250912` (`DataAct.geltungAllgemein`).
* **Art. 27, Art. 28, Art. 34 und Art. 38**:
  - Beschwerderecht natürlicher und juristischer Personen samt Unterrichtungs- und
    Rechtsbehelfshinweispflicht (Art. 27).
  - Wirksamer gerichtlicher Rechtsbehelf gegen verbindliche Behördenentscheidungen nach Art. 14,
    19 und 24 im Behörden-Mitgliedstaat sowie Rechtsschutz bei Untätigkeit (Art. 28).
  - Sanktionsrahmen (Art. 34): Nachweis der abschließenden fünf Sanktionstatbestände in Art. 34
    Abs. 1 im Kontrast zu den nicht sanktionsbewehrten Kapitel-II-Behördenpflichten (Art. 4,
    Art. 5 Abs. 1–10, Art. 6, Art. 9); die Änderungsmeldepflicht nach Art. 19 Abs. 7 wird hingegen
    aufsichtsrechtlich über Bezeichnungsentzug und Registerstreichung (Art. 24 Abs. 3–5)
    durchgesetzt; Fehlen unionsweiter Bußgeldobergrenzen (ErwG 55).

Nicht modelliert:
* Ausgestaltung nationaler Datenaltruismus-Strategien (Art. 16), Inhalt künftiger delegierter
  Rechtsakte zum Regelwerk (Art. 22) und des modularen europäischen Einwilligungsformulars
  (Art. 25), Aufbau und Aufgaben des Europäischen Dateninnovationsrats (Art. 29–30) sowie
  Ausschuss- und Delegierungsverfahren (Art. 32–33).
* Nationale Bußgeldtatbestände und konkrete Strafhöhen nach mitgliedstaatlichem Recht zu Art. 34.
* Unbestimmte Rechtsbegriffe („Ziele von allgemeinem Interesse“, „angemessenes Sicherheitsniveau“,
  „vertretbare Auslegung“, „gebührend zu berücksichtigen“) werden als explizite `Option Bool`-Felder
  ohne versteckte Standardwerte geführt und liefern bei `none` ehrlich `Ergebnis.offen`.
-/

namespace EuLawLean.DGA

open EuLawLean

/-! ## Wörtliche Zitate (`02022R0868-20220603`, `32022R0868` und `02023R2854-20231222`) -/

def art2_16 : Zitat := zitat "02022R0868-20220603" "Art. 2 Nr. 16"
  "„Datenaltruismus“ die freiwillige gemeinsame Nutzung von Daten auf der Grundlage der \
  Einwilligung betroffener Personen zur Verarbeitung der sie betreffenden personenbezogenen Daten \
  oder einer Erlaubnis anderer Dateninhaber zur Nutzung ihrer nicht personenbezogenen Daten, ohne \
  hierfür ein Entgelt zu fordern oder zu erhalten, das über eine Entschädigung für die ihnen \
  durch die Bereitstellung ihrer Daten entstandenen Kosten hinausgeht, für Ziele von allgemeinem \
  Interesse gemäß dem nationalen Recht, wie die Gesundheitsversorgung, die Bekämpfung des \
  Klimawandels, die Verbesserung der Mobilität, die einfachere Entwicklung, Erstellung und \
  Verbreitung amtlicher Statistiken, die Verbesserung der Erbringung öffentlicher \
  Dienstleistungen, die staatliche Entscheidungsfindung oder die wissenschaftliche Forschung im \
  allgemeinen Interesse;"

def art17_2 : Zitat := zitat "02022R0868-20220603" "Art. 17 Abs. 2"
  "Sofern eine gemäß Artikel 18 im öffentlichen nationalen Register der anerkannten \
  datenaltruistischen Organisationen eingetragene Einrichtung registriert ist, darf sie in ihrer \
  schriftlichen und mündlichen Kommunikation die Bezeichnung „in der Union anerkannte \
  datenaltruistische Organisation“ und ein gemeinsames Logo verwenden."

def art18_kriterien : Zitat := zitat "02022R0868-20220603" "Art. 18"
  "Um für eine Eintragung in ein öffentliches nationales Register anerkannter datenaltruistischer \
  Organisationen infrage zu kommen, muss eine Einrichtung a) datenaltruistische Tätigkeiten \
  durchführen; b) gemäß nationalem Recht Rechtspersönlichkeit haben, um gegebenenfalls gemäß dem \
  nationalen Recht Ziele von allgemeinem Interesse zu erreichen; c) selbst ohne Erwerbszweck tätig \
  sein und rechtlich unabhängig von jeder Organisation, die Erwerbszwecke verfolgt, handeln; \
  d) die Datenaltruismus-Tätigkeiten über eine Struktur ausüben, die von ihren anderen Tätigkeiten \
  funktionell getrennt ist; e) dem in Artikel 22 Absatz 1 genannten Regelwerk entsprechen, und \
  zwar spätestens 18 Monate nach dem Tag des Inkrafttretens der delegierten Rechtsakte, auf die in \
  jenem Absatz Bezuggenommen wird."

def art19_5 : Zitat := zitat "02022R0868-20220603" "Art. 19 Abs. 5"
  "Nachdem die Einrichtung alle erforderlichen Informationen gemäß Absatz 4 übermittelt hat und \
  die für die Registrierung datenaltruistischer Organisationen zuständige Behörde den \
  Eintragungsantrag bewertet hat und zu dem Schluss gekommen ist, dass die Einrichtung die \
  Anforderungen des Artikels 18 erfüllt, nimmt die Behörde innerhalb von 12 Wochen nach Eingang \
  des Antrags auf Registrierung die Eintragung der Einrichtung in das öffentliche nationale \
  Register der anerkannten datenaltruistischen Organisationen vor. Die Eintragung gilt in allen \
  Mitgliedstaaten."

def art19_7 : Zitat := zitat "02022R0868-20220603" "Art. 19 Abs. 7"
  "Eine anerkannte datenaltruistische Organisation teilt der entsprechenden für die Registrierung \
  von datenaltruistischen Organisationen zuständigen Behörde jede Änderung der gemäß Absatz 4 \
  übermittelten Angaben innerhalb von 14 Tagen ab dem Tag der Änderung mit."

def art20_1_2 : Zitat := zitat "02022R0868-20220603" "Art. 20 Abs. 1–2"
  "Eine anerkannte datenaltruistische Organisation führt vollständige und genaue Aufzeichnungen \
  über Folgendes: a) alle natürlichen oder juristischen Personen, denen die Möglichkeit zur \
  Verarbeitung der im Besitz dieser anerkannten datenaltruistischen Organisation befindlichen \
  Daten gegeben wurde, sowie deren Kontaktdaten, b) den Zeitpunkt oder die Dauer der Verarbeitung \
  personenbezogener Daten oder der Nutzung nicht personenbezogener Daten, c) den Zweck der \
  Verarbeitung entsprechend der Erklärung der natürlichen oder juristischen Person, der die \
  Möglichkeit zur Verarbeitung gegeben wurde, d) etwaige Gebühren, die von den die Daten \
  verarbeitenden natürlichen oder juristischen Personen gezahlt wurden. (2) Eine anerkannte \
  datenaltruistische Organisation erstellt einen jährlichen Tätigkeitsbericht und übermittelt ihn \
  der entsprechenden für die Eintragung von datenaltruistischen Organisationen zuständigen Behörde;"

def art21_2_3 : Zitat := zitat "02022R0868-20220603" "Art. 21 Abs. 2–3"
  "Die anerkannte datenaltruistische Organisation verwendet die Daten nicht für andere als die \
  Ziele von allgemeinem Interesse, für die die betroffene Person oder der Dateninhaber die \
  Verarbeitung erlaubt hat. Die anerkannte datenaltruistische Organisation darf keine irreführenden \
  Vermarktungspraktiken verwenden, um Daten zu erhalten. (3) Die anerkannte datenaltruistische \
  Organisation stellt Werkzeuge zur Einholung der Einwilligung betroffener Personen oder der \
  Erlaubnis zur Verarbeitung der von Dateninhabern zur Verfügung gestellten Daten bereit. Die \
  anerkannte datenaltruistische Organisation stellt ferner Werkzeuge zum einfachen Widerruf einer \
  solchen Einwilligung oder Erlaubnis zur Verfügung."

def art24_3_5 : Zitat := zitat "02022R0868-20220603" "Art. 24 Abs. 3 und 5"
  "Erfüllt eine anerkannte datenaltruistische Organisation eine oder mehrere der Anforderungen \
  dieses Kapitels auch dann nicht, nachdem sie von der für die Registrierung von \
  datenaltruistischen Organisationen zuständigen Behörde gemäß Absatz 3 davon unterrichtet wurde, \
  so a) verliert sie ihr Recht, in ihrer schriftlichen und mündlichen Kommunikation die \
  Bezeichnung „in der Union anerkannte datenaltruistische Organisation“ zu führen, b) wird sie aus \
  dem einschlägigen öffentlichen nationalen Register der anerkannten datenaltruistischen \
  Organisationen und dem öffentlichen Unionsregister der anerkannten datenaltruistischen \
  Organisationen gestrichen."

def art27_1_2 : Zitat := zitat "02022R0868-20220603" "Art. 27 Abs. 1–2"
  "Natürliche und juristische Personen haben das Recht, wegen aller in den Anwendungsbereich dieser \
  Verordnung fallenden Angelegenheiten bei der jeweiligen, für die Datenvermittlungsdienste \
  zuständigen Behörde, allein oder gegebenenfalls gemeinsam, Beschwerde gegen einen Anbieter von \
  Datenvermittlungsdiensten oder bei der jeweiligen, für die Registrierung von datenaltruistischen \
  Organisationen gegen eine anerkannte datenaltruistische Organisation einzulegen. (2) Die für \
  Datenvermittlungsdienste zuständige Behörde und die für die Registrierung von datenaltruistischen \
  Organisationen zuständige Behörde, bei der die Beschwerde eingelegt wurde, unterrichtet den \
  Beschwerdeführer a) über den Stand des Verfahrens und die getroffene Entscheidung und b) über die \
  Möglichkeit eines gerichtlichen Rechtsbehelfs nach Artikel 28."

def art28_1_3 : Zitat := zitat "02022R0868-20220603" "Art. 28 Abs. 1 und 3"
  "Jede betroffene natürliche oder juristische Person hat unbeschadet eines anderweitigen \
  verwaltungsrechtlichen oder außergerichtlichen Rechtsbehelfs das Recht auf einen wirksamen \
  gerichtlichen Rechtsbehelf gegen rechtsverbindliche Entscheidungen gemäß Artikel 14 durch die für \
  Datenvermittlungsdienste zuständigen Behörden in Bezug auf die Verwaltung, Kontrolle und \
  Durchsetzung der Anmeldevorschriften für Anbieter von Datenvermittlungsdiensten und \
  rechtsverbindliche Entscheidungen gemäß Artikel 19 und 24 durch die für die Registrierung von \
  datenaltruistischen Organisationen zuständigen Behörden in Bezug auf die Überwachung von \
  anerkannten datenaltruistischen Organisationen."

def art28_3 : Zitat := zitat "02022R0868-20220603" "Art. 28 Abs. 3"
  "Bleibt eine für Datenvermittlungsdienste zuständige Behörde oder eine für die Registrierung von \
  datenaltruistischen Organisationen zuständige Behörde auf eine Beschwerde untätig, haben \
  betroffene natürliche und juristische Personen gemäß dem nationalen Recht entweder Anspruch auf \
  einen wirksamen gerichtlichen Rechtsbehelf oder Zugang zur Nachprüfung durch eine unparteiische \
  Stelle mit entsprechender Sachkenntnis."

def art31_1_2 : Zitat := zitat "02022R0868-20220603" "Art. 31 Abs. 1–2"
  "Entscheidungen und Urteile eines Gerichts eines Drittlands und jegliche Entscheidung einer \
  Verwaltungsbehörde eines Drittlands, mit denen von einer öffentlichen Stelle, einer natürlichen \
  oder juristischen Person, der das Recht auf Weiterverwendung von Daten nach Kapitel II gewährt \
  wurde, einem Anbieter von Datenvermittlungsdiensten oder einer anerkannten datenaltruistischen \
  Organisationen die Übertragung von in der Union gespeicherten nicht personenbezogenen Daten im \
  Anwendungsbereich dieser Verordnung oder der Zugang zu diesen Daten in der Union verlangt wird, \
  werden nur dann anerkannt oder vollstreckbar, wenn sie auf eine in Kraft befindliche \
  völkerrechtliche Übereinkunft wie etwa ein Rechtshilfeabkommen zwischen dem ersuchenden \
  Drittland und der Union oder auf eine solche Vereinbarung zwischen dem ersuchenden Drittland und \
  einem Mitgliedstaat gestützt sind."

def art31_3 : Zitat := zitat "02022R0868-20220603" "Art. 31 Abs. 3"
  "Wenn keine völkerrechtliche Übereinkunft gemäß Absatz 2 des vorliegenden Artikels besteht und \
  eine Entscheidung oder ein Urteil eines Gerichts eines Drittlandes oder eine Entscheidung einer \
  Verwaltungsbehörde eines Drittlands, mit der die Übertragung nicht personenbezogener Daten im \
  Anwendungsbereich dieser Verordnung aus der Union oder der Zugang zu diesen Daten in der Union \
  verlangt wird, an eine öffentliche Stelle, eine natürliche oder juristische Person, der das \
  Recht auf Weiterverwendung von Daten nach Kapitel II gewährt wurde, einen Anbieter von \
  Datenvermittlungsdiensten oder eine anerkannte datenaltruistische Organisation gerichtet ist und \
  die Befolgung einer solchen Entscheidung den Adressaten in Widerspruch zum Unionsrecht oder zum \
  nationalen Recht des betreffenden Mitgliedstaats bringen würde, erfolgt die Übertragung dieser \
  Daten an die Behörde des Drittlands oder die entsprechende Zugangsgewährung nur dann, wenn \
  a) das Rechtssystem des Drittlands vorschreibt, dass die Entscheidung oder das Urteil zu \
  begründen ist und verhältnismäßig sein muss, und weiter vorsieht, dass die die Entscheidung oder \
  das Urteil eine hinreichende Bestimmtheit aufweisen muss, indem z. B. darin eine hinreichende \
  Bezugnahme auf bestimmte verdächtige Personen oder Rechtsverletzungen erfolgt, b) der begründete \
  Einwand des Adressaten von einem zuständigen Gericht des Drittlands überprüft wird und c) das \
  zuständige Gericht des Drittlands, das die Entscheidung oder das Urteil erlässt oder die \
  Entscheidung einer Verwaltungsbehörde überprüft, nach dem Recht dieses Drittlands befugt ist, \
  die einschlägigen rechtlichen Interessen des Bereitstellers der durch das Unionsrecht oder das \
  nationale Recht des betreffenden Mitgliedstaats geschützten Daten gebührend zu berücksichtigen."

def art31_4_de : Zitat := zitat "02022R0868-20220603" "Art. 31 Abs. 4"
  "Sind die in Absatz 2 oder 3 festgelegten Bedingungen nicht erfüllt, so überträgt die öffentliche \
  Stelle, die natürliche oder juristische Person, der das Recht auf Weiterverwendung von Daten \
  nach Kapitel II gewährt wurde, der Anbieter von Datenvermittlungsdiensten oder die anerkannte \
  datenaltruistische Organisation aufgrund einer vertretbaren Auslegung des Ersuchens nur die auf \
  das Ersuchen hin zulässige Mindestmenge an Daten."

def art31_5 : Zitat := zitat "02022R0868-20220603" "Art. 31 Abs. 5"
  "Bevor die öffentliche Stelle, die natürliche oder juristische Person, der das Recht auf \
  Weiterverwendung von Daten nach Kapitel II gewährt wurde, der Anbieter von \
  Datenvermittlungsdiensten oder die anerkannte datenaltruistische Organisation dem Ersuchen einer \
  Verwaltungsbehörde eines Drittlands auf Zugang zu den Daten eines Dateninhabers nachkommt, \
  unterrichtet sie bzw. er den Dateninhaber über das Vorliegen dieses Ersuchens, es sei denn, das \
  Ersuchen dient Strafverfolgungszwecken, und solange dies zur Wahrung der Wirksamkeit der \
  Strafverfolgungsmaßnahme erforderlich ist."

def art34_1 : Zitat := zitat "02022R0868-20220603" "Art. 34 Abs. 1"
  "Die Mitgliedstaaten erlassen Vorschriften über Sanktionen, die bei Verstößen gegen die für die \
  Übertragung nicht personenbezogener Daten in Drittländer gemäß Artikel 5 Absatz 14 und \
  Artikel 31 geltenden Verpflichtungen, die nach Artikel 11 für Anbieter von \
  Datenvermittlungsdiensten geltende Mitteilungspflicht, die gemäß Artikel 12 für die Erbringung \
  von Datenvermittlungsdiensten geltenden Bedingungen und die gemäß den Artikeln 18, 20, 21 und \
  22 für die Eintragung als anerkannte datenaltruistische Organisation geltenden Bedingungen zu \
  verhängen sind, und treffen alle für die Anwendung der Sanktionen erforderlichen Maßnahmen. Die \
  vorgesehenen Sanktionen müssen wirksam, verhältnismäßig und abschreckend sein."

def erwg46_freiwillig : Zitat := zitat "32022R0868" "ErwG 46"
  "Die Eintragung als anerkannte datenaltruistische Organisation sollte keine Voraussetzung für \
  die Ausübung datenaltruistischer Tätigkeiten sein."

def erwg55_sanktionen : Zitat := zitat "32022R0868" "ErwG 55"
  "Große Diskrepanzen zwischen den Vorschriften über Sanktionen könnten zur Verzerrung des \
  Wettbewerbs im digitalen Binnenmarkt führen. Die Harmonisierung dieser Vorschriften könnte in \
  dieser Hinsicht von Vorteil sein."

/-! ### Wörtliche Vergleichszitate aus Art. 32 Data Act (`02023R2854-20231222`) -/

def dataAct_art32_3_uabs2 : Zitat := zitat "02023R2854-20231222" "Art. 32 Abs. 3 UAbs. 2"
  "Ist der Adressat der Auffassung, dass die Entscheidung oder das Urteil die nationale Sicherheit \
  oder die Verteidigungsinteressen der Union oder ihrer Mitgliedstaaten beeinträchtigen könnte, so \
  holt er die Stellungnahme der einschlägigen nationalen Stellen oder Behörden ein, um \
  festzustellen, ob die verlangten Daten die nationale Sicherheit oder die Verteidigungsinteressen \
  der Union oder ihrer Mitgliedstaaten betreffen. Hat der Adressat binnen eines Monats keine \
  Antwort erhalten oder gelangt eine solche Stelle oder Behörde in ihrer Stellungnahme zu dem \
  Schluss, dass die in Unterabsatz 1 festgelegten Bedingungen nicht erfüllt sind, so kann der \
  Adressat die Aufforderung zur Übermittlung von oder zum Zugang zu nicht-personenbezogenen Daten \
  aus diesen Gründen ablehnen."

def dataAct_art32_4 : Zitat := zitat "02023R2854-20231222" "Art. 32 Abs. 4"
  "Sind die Voraussetzungen nach Absatz 2 oder Absatz 3 erfüllt, so stellt der Anbieter von \
  Datenverarbeitungsdiensten die Mindestmenge an Daten bereit, die auf der Grundlage einer \
  angemessenen Auslegung dieses Verlangens durch den Anbieter oder die in Absatz 3 Unterabsatz 2 \
  genannte einschlägige nationale Stelle oder Behörde als Reaktion auf das Verlangen zulässig ist."

def dataAct_art32_5 : Zitat := zitat "02023R2854-20231222" "Art. 32 Abs. 5"
  "Der Anbieter von Datenverarbeitungsdiensten teilt dem Kunden mit, dass für seine Daten ein \
  Datenzugangsverlangen einer Behörde eines Drittlands vorliegt, bevor er das Verlangen erfüllt, \
  außer in Fällen, in denen das Verlangen Strafverfolgungszwecken dient und solange zur Wahrung \
  der Wirksamkeit der Strafverfolgungsmaßnahmen erforderlich ist."

/-! ## Anerkannte datenaltruistische Organisationen (Art. 17–22, Art. 24) -/

/-- Höchstfrist für die behördliche Eintragung in Wochen: „innerhalb von 12 Wochen nach Eingang
    des Antrags auf Registrierung“ (Art. 19 Abs. 5). -/
def eintragungsFristArt19Abs5Wochen : Nat := 12

/-- Meldefrist für Änderungen der Eintragungsangaben in Tagen (Art. 19 Abs. 7). -/
def aenderungsMeldungArt19Abs7Tage : Nat := 14

/-- Übergangsfrist zur Einhaltung des delegierten Regelwerks ab dessen Inkrafttreten in Monaten
    (Art. 18 Buchst. e i. V. m. Art. 22 Abs. 1). -/
def regelwerkUebergangsFristArt18EMonate : Nat := 18

/-- Status des delegierten Regelwerks nach Art. 22 Abs. 1 für die Prüfung nach Art. 18 Buchst. e. -/
inductive RegelwerkStatusArt22 where
  /-- Noch kein delegierter Rechtsakt in Kraft oder die 18-Monats-Frist läuft noch (`< 18` Monate
      seit Inkrafttreten). -/
  | nochNichtVerbindlich
  /-- 18 Monate seit Inkrafttreten des delegierten Rechtsakts abgelaufen; Organisation entspricht
      dem Regelwerk. -/
  | verbindlichUndEingehalten
  /-- 18 Monate seit Inkrafttreten abgelaufen; Organisation entspricht dem Regelwerk nicht. -/
  | verbindlichUndVerletzt
deriving DecidableEq, Repr

/-- Sachverhalt zur Eintragungsfähigkeit einer Einrichtung als anerkannte datenaltruistische
    Organisation nach Art. 18 Buchst. a–e (ohne versteckte Standardwerte). -/
structure DatenaltruismusProfilArt18 where
  /-- Art. 18 Buchst. a i. V. m. Art. 2 Nr. 16: Führt datenaltruistische Tätigkeiten durch
      (freiwillig, ohne Entgelt über Kostenerstattung hinaus)? -/
  fuehrtDatenaltruismusDurch : Bool
  /-- Art. 18 Buchst. b: Besitzt nach nationalem Recht Rechtspersönlichkeit zur Erreichung von
      Zielen von allgemeinem Interesse? -/
  rechtspersoenlichkeitAllgemeinesInteresse : Option Bool
  /-- Art. 18 Buchst. c Alt. 1: Ist selbst ohne Erwerbszweck tätig? -/
  ohneErwerbszweck : Bool
  /-- Art. 18 Buchst. c Alt. 2: Handelt rechtlich unabhängig von jeder Organisation, die
      Erwerbszwecke verfolgt? -/
  rechtlichUnabhaengigVonErwerbsorganisation : Bool
  /-- Art. 18 Buchst. d: Übt die Datenaltruismus-Tätigkeiten über eine Struktur aus, die von
      ihren anderen Tätigkeiten **funktionell getrennt** ist (eigene juristische Person ist
      hierfür im Gegensatz zu Art. 12 Buchst. a NICHT erforderlich!). -/
  funktionellGetrennteStruktur : Bool
  /-- Art. 18 Buchst. e i. V. m. Art. 22 Abs. 1: Einhaltung des Regelwerks. -/
  regelwerkStatus : RegelwerkStatusArt22
  /-- Art. 19 Abs. 1–3: Niederlassung in der Union oder benannter gesetzlicher Vertreter. -/
  niederlassung : NiederlassungStatus
deriving DecidableEq, Repr

/-- Art. 18 i. V. m. Art. 19 Abs. 1–3: Erfüllt die Einrichtung die Anforderungen für die
    Eintragung in das öffentliche nationale Register anerkannter datenaltruistischer
    Organisationen? -/
def eintragungsfaehigArt18 (p : DatenaltruismusProfilArt18) : Ergebnis :=
  let niederlassungOk : Bool :=
    match p.niederlassung with
    | .drittlandOhneVertreter => false
    | .hauptniederlassungInUnion _ | .drittlandMitGesetzlichemVertreter _ => true
  let regelwerkOk : Bool :=
    match p.regelwerkStatus with
    | .nochNichtVerbindlich | .verbindlichUndEingehalten => true
    | .verbindlichUndVerletzt => false
  if !p.fuehrtDatenaltruismusDurch ||
     !p.ohneErwerbszweck ||
     !p.rechtlichUnabhaengigVonErwerbsorganisation ||
     !p.funktionellGetrennteStruktur ||
     !regelwerkOk ||
     !niederlassungOk then
    .nein
  else
    optionZuErgebnis p.rechtspersoenlichkeitAllgemeinesInteresse

/-- Art. 19 Abs. 5: Hat die Registrierungsbehörde — nachdem die Einrichtung alle erforderlichen
    Informationen gemäß Abs. 4 übermittelt hat und die Behörde die Erfüllung des Art. 18
    festgestellt hat — die Eintragung fristgerecht innerhalb von 12 Wochen nach Eingang des
    Antrags auf Registrierung vorgenommen? -/
def eintragungArt19Abs5Fristgerecht (antragVollstaendig anforderungenArt18Erfuellt : Bool)
    (wochenSeitAntrag : Nat) : Ergebnis :=
  if !antragVollstaendig || !anforderungenArt18Erfuellt then
    .nein
  else if wochenSeitAntrag ≤ eintragungsFristArt19Abs5Wochen then
    .ja
  else
    .nein

/-- Art. 19 Abs. 7: Wurde eine Änderung der Eintragungsangaben fristgerecht binnen 14 Tagen
    mitgeteilt? -/
def aenderungArt19Abs7Fristgerecht (tageSeitAenderung : Nat) : Bool :=
  decide (tageSeitAenderung ≤ aenderungsMeldungArt19Abs7Tage)

/-- Art. 17 Abs. 2 & Art. 24 Abs. 5: Darf die Organisation das Label „in der Union anerkannte
    datenaltruistische Organisation“ samt Logo und QR-Code führen?
    Voraussetzung ist die wirksame Eintragung ohne Entzug nach Art. 24 Abs. 5.
    (Die rein datenaltruistische Tätigkeit ohne Label bleibt nach ErwG 46 auch uneingetragen
    zulässig!) -/
def altruismusLabelZulaessigArt17Abs2 (imNationalenRegisterEingetragen widerrufenNachArt24Abs5 : Bool) :
    Bool :=
  imNationalenRegisterEingetragen && !widerrufenNachArt24Abs5

/-- Laufende Transparenz-, Berichts- und Schutzpflichten anerkannter datenaltruistischer
    Organisationen (Art. 20 und Art. 21). -/
structure PflichtenAnerkannteAltruismusOrg where
  /-- Art. 20 Abs. 1 Buchst. a–d: Vollständige und genaue Aufzeichnungen über Verarbeiter,
      Zeitpunkt/Dauer, Zweck und etwaige Gebühren. -/
  aufzeichnungenArt20Abs1Vollstaendig : Bool
  /-- Art. 20 Abs. 2 Buchst. a–e: Jährlicher Tätigkeitsbericht mit allen fünf Pflichtinhalten an
      die zuständige Behörde übermittelt. -/
  jahresberichtArt20Abs2Uebermittelt : Bool
  /-- Art. 21 Abs. 1: Klare und leicht verständliche Vorabinformation über Ziele von allgemeinem
      Interesse, Zwecke und ggf. Drittlandsverarbeitung. -/
  vorabInformationArt21Abs1 : Option Bool
  /-- Art. 21 Abs. 2 Satz 1: Daten werden nur für die erlaubten Ziele von allgemeinem Interesse
      verwendet. -/
  zweckbindungAllgemeinesInteresse : Bool
  /-- Art. 21 Abs. 2 Satz 2: Keine irreführenden Vermarktungspraktiken zur Datengewinnung. -/
  keineIrrefuehrendeVermarktung : Bool
  /-- Art. 21 Abs. 3: Werkzeuge zur Einholung sowie zum einfachen Widerruf von Einwilligung oder
      Erlaubnis bereitgestellt. -/
  einwilligungsUndWiderrufswerkzeuge : Bool
  /-- Art. 21 Abs. 4–5: Angemessenes Sicherheitsniveau und unverzügliche Meldung unbefugter
      Übertragung oder Nutzung nicht-personenbezogener Daten. -/
  sicherheitUndMeldepflichtArt21Abs4_5 : Option Bool
deriving DecidableEq, Repr

/-- Art. 20–21: Prüft die Einhaltung der laufenden Transparenz-, Berichts- und Schutzpflichten. -/
def altruismusPflichtenArt20_21Konform (p : PflichtenAnerkannteAltruismusOrg) : Ergebnis :=
  if !p.aufzeichnungenArt20Abs1Vollstaendig ||
     !p.jahresberichtArt20Abs2Uebermittelt ||
     !p.zweckbindungAllgemeinesInteresse ||
     !p.keineIrrefuehrendeVermarktung ||
     !p.einwilligungsUndWiderrufswerkzeuge then
    .nein
  else
    undErgebnis (optionZuErgebnis p.vorabInformationArt21Abs1)
      (optionZuErgebnis p.sicherheitUndMeldepflichtArt21Abs4_5)

/-! ## Internationaler Zugang zu nicht-personenbezogenen Daten: Art. 31 DGA vs. Art. 32 Data Act -/

/-- Die vier Adressatenkategorien des Art. 31 DGA. -/
inductive AdressatArt31DGA where
  | oeffentlicheStelle
  | weiterverwenderKapitelII
  | anbieterDatenvermittlungsdienst
  | anerkannteDatenaltruismusOrganisation
deriving DecidableEq, Repr

/-- Urheber des hoheitlichen Drittlands-Herausgabeverlangens (relevant für die Asymmetrie
    zwischen Art. 31 Abs. 2–3 einerseits und Art. 31 Abs. 5 andererseits). -/
inductive DrittlandsUrheber where
  /-- Entscheidung oder Urteil eines Gerichts eines Drittlands. -/
  | gerichtDrittland
  /-- Entscheidung bzw. Ersuchen einer Verwaltungsbehörde eines Drittlands. -/
  | verwaltungsbehoerdeDrittland
deriving DecidableEq, Repr

/-- Grad einer drohenden Rechtskollision mit Unions- oder Mitgliedstaatsrecht bei Befolgung eines
    Drittlands-Herausgabeverlangens (relevant für die Sprachfassungsabweichung in Art. 31 Abs. 3
    DGA: DE „in Widerspruch … bringen würde“ vs. EN „would risk putting“ / FR „risque de mettre“). -/
inductive KollisionsgradArt31 where
  /-- Weder sichere Kollision noch Kollisionsrisiko gegenüber Unions- oder Mitgliedstaatsrecht. -/
  | keineKollision
  /-- Es besteht ein ernsthaftes Risiko eines Widerspruchs („would risk putting“ / „risque de
      mettre“), ohne dass eine sichere Kollision feststeht. -/
  | kollisionsrisiko
  /-- Die Befolgung bringt den Adressaten sicher in Widerspruch zum Unions- oder
      Mitgliedstaatsrecht („in Widerspruch … bringen würde“). -/
  | sichereKollision
deriving DecidableEq, Repr

/-- **Lesarten zur Kollisionsschwelle in Art. 31 Abs. 3 DGA (Sprachfassungsabweichung DE vs. EN/FR):**
    * `enFrKollisionsrisiko`: Folgt der englischen (*„would risk putting … in conflict“*) und
      französischen (*„risque de mettre … en conflit“*) Fassung — bereits ein **Kollisionsrisiko**
      löst die Schutzsperre und die kumulative Drei-Stufen-Prüfung des Art. 31 Abs. 3 Buchst. a–c
      aus.
    * `deSichereKollision`: Folgt dem engeren deutschen Wortlaut (*„in Widerspruch … bringen
      würde“*) — erst eine **sichere Kollision** löst Abs. 3 aus; bei bloßem Kollisionsrisiko
      greift Abs. 3 noch nicht. -/
inductive LesartKollisionsschwelleArt31Abs3 where
  | enFrKollisionsrisiko
  | deSichereKollision
deriving DecidableEq, Repr

/-- Löst der `KollisionsgradArt31` unter der gewählten `LesartKollisionsschwelleArt31Abs3` die
    Kollisionsschwelle des Art. 31 Abs. 3 aus? -/
def kollisionsschwelleArt31Abs3Ausgeloest (schwelle : LesartKollisionsschwelleArt31Abs3)
    (grad : KollisionsgradArt31) : Bool :=
  match schwelle, grad with
  | _, .keineKollision => false
  | _, .sichereKollision => true
  | .enFrKollisionsrisiko, .kollisionsrisiko => true
  | .deSichereKollision, .kollisionsrisiko => false

/-- Sachverhalt eines staatlichen Drittlands-Zugangs- oder Übertragungsverlangens für in der Union
    gespeicherte nicht-personenbezogene Daten (gemeinsamer Kern von Art. 31 DGA und Art. 32
    Data Act). -/
structure DrittlandsZugangsVerlangen where
  stichtag : DatumZahl
  urheber : DrittlandsUrheber
  /-- Art. 31 Abs. 2 DGA / Art. 32 Abs. 2 Data Act: Beruht das Verlangen auf einer in Kraft
      befindlichen völkerrechtlichen Übereinkunft (z. B. Rechtshilfeabkommen) zwischen ersuchendem
      Drittland und Union oder Mitgliedstaat? -/
  voelkerrechtlicheUebereinkunftInKraft : Bool
  /-- Art. 31 Abs. 3 DGA / Art. 32 Abs. 3 Data Act: Besteht keine Kollision, ein Kollisionsrisiko
      (EN „would risk putting“ / FR „risque de mettre“) oder eine sichere Kollision (DE „in
      Widerspruch … bringen würde“) mit Unions- oder Mitgliedstaatsrecht? -/
  kollisionsgrad : KollisionsgradArt31
  /-- Abs. 3 Buchst. a: Schreibt das Drittlandsrecht Begründung, Verhältnismäßigkeit und
      hinreichende Bestimmtheit vor? -/
  drittlandBegruendungVerhaeltnismaessigkeitBestimmtheit : Option Bool
  /-- Abs. 3 Buchst. b: Wird der begründete Einwand des Adressaten durch ein zuständiges Gericht
      des Drittlands überprüft? -/
  drittlandGerichtlicheUeberpruefungEinwand : Option Bool
  /-- Abs. 3 Buchst. c: Ist das zuständige Drittlandsgericht nach dortigem Recht befugt, die
      rechtlichen Interessen des Datenbereitstellers nach Unions- oder Mitgliedstaatsrecht
      gebührend zu berücksichtigen? -/
  drittlandGerichtBefugtInteressenZuBeruecksichtigen : Option Bool
  /-- Abs. 5 Ausnahme: Dient das Ersuchen Strafverfolgungszwecken und ist Geheimhaltung solange
      zur Wahrung der Wirksamkeit der Strafverfolgungsmaßnahme erforderlich? -/
  strafverfolgungGeheimhaltungErforderlich : Bool
deriving DecidableEq, Repr

/-- Prüft, ob die besonderen Anerkennungs-, Vollstreckungs- bzw. Übertragungsbedingungen nach
    **Art. 31 Abs. 2 oder Abs. 3 DGA** (und spiegelbildlich der Kern von Art. 32 Abs. 2 oder
    Abs. 3 UAbs. 1 Data Act) erfüllt sind:
    * Besteht eine in Kraft befindliche völkerrechtliche Übereinkunft (Abs. 2), sind die
      Bedingungen des Abs. 2 erfüllt (`.ja`).
    * Besteht keine solche Übereinkunft und löst der Sachverhalt die Kollisionsschwelle des
      Abs. 3 (unter `schwelle`) aus, sind die Bedingungen des Abs. 3 nur erfüllt, wenn alle drei
      Kriterien der Buchst. a, b und c kumulativ vorliegen.
    * Besteht **weder** eine völkerrechtliche Übereinkunft **noch** eine nach Abs. 3 ausgelöste
      Kollision, sind die besonderen Anerkennungs- und Vollstreckungsbedingungen der Abs. 2 und 3
      **nicht** erfüllt (`.nein`) — die Entscheidung wird nach Abs. 2 nicht anerkannt/vollstreckbar,
      und Abs. 3 ist nicht ausgelöst. Die davon zu trennende Zulässigkeit einer freiwilligen
      Übertragung ohne Rechtskollision prüft `freiwilligeUebertragungArt31Zulaessig`. -/
def bedingungenArt31Abs2Oder3Erfuellt (schwelle : LesartKollisionsschwelleArt31Abs3)
    (v : DrittlandsZugangsVerlangen) : Ergebnis :=
  if v.voelkerrechtlicheUebereinkunftInKraft then
    .ja
  else if !kollisionsschwelleArt31Abs3Ausgeloest schwelle v.kollisionsgrad then
    .nein
  else
    undErgebnis (optionZuErgebnis v.drittlandBegruendungVerhaeltnismaessigkeitBestimmtheit)
      (undErgebnis (optionZuErgebnis v.drittlandGerichtlicheUeberpruefungEinwand)
        (optionZuErgebnis v.drittlandGerichtBefugtInteressenZuBeruecksichtigen))

/-- Art. 31 Abs. 1 und 3 DGA: Prüft, ob eine (auch freiwillige) Übertragung oder Zugangsgewährung
    nach Art. 31 zulässig ist (d. h. nicht an der Kollisionssperre des Art. 31 Abs. 1/3 scheitert):
    * Mit völkerrechtlicher Übereinkunft (Abs. 2): zulässig (`.ja`).
    * Ohne Übereinkunft und **ohne** ausgelöste Kollisionsschwelle nach Abs. 3: Art. 31 Abs. 1/3
      sperrt eine freiwillige Übertragung (vorbehaltlich sonstiger vertraglicher/gesetzlicher
      Pflichten) **nicht** (`.ja`).
    * Ohne Übereinkunft und **mit** ausgelöster Kollisionsschwelle nach Abs. 3: „nur dann“
      zulässig, wenn alle drei Kriterien der Buchst. a–c kumulativ erfüllt sind. -/
def freiwilligeUebertragungArt31Zulaessig (schwelle : LesartKollisionsschwelleArt31Abs3)
    (v : DrittlandsZugangsVerlangen) : Ergebnis :=
  if v.voelkerrechtlicheUebereinkunftInKraft then
    .ja
  else if !kollisionsschwelleArt31Abs3Ausgeloest schwelle v.kollisionsgrad then
    .ja
  else
    undErgebnis (optionZuErgebnis v.drittlandBegruendungVerhaeltnismaessigkeitBestimmtheit)
      (undErgebnis (optionZuErgebnis v.drittlandGerichtlicheUeberpruefungEinwand)
        (optionZuErgebnis v.drittlandGerichtBefugtInteressenZuBeruecksichtigen))

/-- **Lesarten zur Sprachfassungsabweichung in Art. 31 Abs. 4 DGA**:
    * `wortlautDE`: Dokumentiert den fehlerhaften wörtlichen deutschen Text (`02022R0868-20220603`
      und `32022R0868`: *„Sind die in Absatz 2 oder 3 festgelegten Bedingungen **nicht** erfüllt,
      so überträgt … nur die … zulässige Mindestmenge an Daten.“*).
      **Keine tragfähige Auslegungslesart:** Nach ständiger EuGH-Rechtsprechung zur einheitlichen
      Auslegung unionsrechtlicher Sprachfassungen (vgl. EuGH, Rs. C-449/93, *Rockfon*, Rn. 28) darf
      eine einzelne abweichende Sprachfassung nicht isoliert maßgeblich sein; zudem steht der
      wörtliche deutsche Text in direktem Selbstwiderspruch zum strikten Übertragungsverbot „nur
      dann“ des Art. 31 Abs. 3 (s. `art31_4_wortlaut_de_widerspruch_zu_abs3`). Die Variante dient
      ausschließlich dem formalen Nachweis des Text- oder Übersetzungsfehlers.
    * `systematischENFR`: Verbindliche unionsrechtskonforme Auslegung gemäß der englischen
      (*„are met“*) und französischen (*„sont réunies“*) Fassung, der Systematik des Art. 31
      Abs. 2–3 DGA sowie Art. 32 Abs. 4 Data Act (*„Sind die Voraussetzungen nach Absatz 2 oder
      Absatz 3 erfüllt“*). -/
inductive LesartArt31Abs4 where
  | wortlautDE
  | systematischENFR
deriving DecidableEq, Repr

/-- Art. 31 Abs. 4 DGA: Greift die Mindestmengen-Übertragungspflicht (Bereitstellung nur der
    vertretbar zulässigen Mindestmenge an Daten) unter der gewählten Kollisionsschwellen- und
    Abs.-4-Lesart? -/
def mindestmengenUebertragungArt31Abs4 (schwelle : LesartKollisionsschwelleArt31Abs3)
    (lesart : LesartArt31Abs4) (v : DrittlandsZugangsVerlangen) : Ergebnis :=
  let bedingungen := bedingungenArt31Abs2Oder3Erfuellt schwelle v
  match lesart with
  | .systematischENFR => bedingungen
  | .wortlautDE => nichtErgebnis bedingungen

/-- Art. 32 Abs. 4 Data Act (`02023R2854-20231222`): Kernauslöser der Mindestmengen-Regel für
    Anbieter von Datenverarbeitungsdiensten (ab `DataAct.geltungAllgemein = 20250912`) auf Basis
    der Voraussetzungen nach Abs. 2 oder Abs. 3 UAbs. 1.
    Der deutsche Wortlaut des Data Act sagt korrekt „Sind die Voraussetzungen nach Absatz 2 oder
    Absatz 3 **erfüllt**“ (ohne Negationsfehler). Abgrenzung: Art. 32 Abs. 4 Data Act verweist
    darüber hinaus zusätzlich auf die angemessene Auslegung durch die nach Abs. 3 UAbs. 2
    konsultierte nationale Stelle oder Behörde sowie das dortige Ablehnungsrecht (gesondert
    modelliert über `ablehnungsrechtNachBehoerdenkonsultationDataAct`). -/
def mindestmengenUebertragungDataActArt32Abs4 (schwelle : LesartKollisionsschwelleArt31Abs3)
    (v : DrittlandsZugangsVerlangen) : Ergebnis :=
  if !DataAct.dataActAllgemeinGeltend v.stichtag then
    .nein
  else
    bedingungenArt31Abs2Oder3Erfuellt schwelle v

/-- Zusatzdaten für den behördlichen Konsultations- und 1-Monats-Ablehnungsmechanismus des
    Art. 32 Abs. 3 UAbs. 2 Data Act (den Art. 31 DGA NICHT kennt!). -/
structure BehoerdenKonsultationDataActArt32 where
  /-- Besteht die Gefahr einer Beeinträchtigung nationaler Sicherheits- oder Verteidigungsinteressen
      der Union oder ihrer Mitgliedstaaten (löst im Data Act zwingende Konsultationspflicht aus)? -/
  nationaleSicherheitOderVerteidigungBetroffen : Bool
  /-- Wurde die zuständige nationale Stelle oder Behörde konsultiert? -/
  nationaleStelleKonsultiert : Bool
  /-- Verstrichene volle Monate ohne Antwort der nationalen Stelle (Data Act: ab `≥ 1` Monat
      gesetzliches Ablehnungsrecht). -/
  volleMonateOhneAntwort : Nat
  /-- Kam die nationale Stelle in ihrer Stellungnahme zu dem Schluss, dass Abs. 3 UAbs. 1
      nicht erfüllt ist? -/
  stellungnahmeVerneintVoraussetzungen : Bool
deriving DecidableEq, Repr

/-- Art. 32 Abs. 3 UAbs. 2 Data Act: Gewährt das Unionsrecht dem Adressaten ein ausdrückliches
    behördliches Konsultations- und Ablehnungsrecht (inkl. 1-Monats-Frist bei Schweigen der
    Behörde)? Setzt zwingend das Eingreifen von Abs. 3 voraus: keine Übereinkunft nach Abs. 2
    **und** mindestens ein Kollisionsrisiko (`kollisionsgrad ≠ .keineKollision`). -/
def ablehnungsrechtNachBehoerdenkonsultationDataAct (v : DrittlandsZugangsVerlangen)
    (k : BehoerdenKonsultationDataActArt32) : Bool :=
  DataAct.dataActAllgemeinGeltend v.stichtag &&
  !v.voelkerrechtlicheUebereinkunftInKraft &&
  kollisionsschwelleArt31Abs3Ausgeloest .enFrKollisionsrisiko v.kollisionsgrad &&
  k.nationaleStelleKonsultiert &&
  (decide (k.volleMonateOhneAntwort ≥ 1) || k.stellungnahmeVerneintVoraussetzungen)

/-- Art. 32 Abs. 3 UAbs. 2 Satz 3 Data Act: Besteht eine *zwingende* Pflicht zur Konsultation der
    nationalen Behörde wegen nationaler Sicherheits- oder Verteidigungsinteressen (innerhalb des
    Anwendungsbereichs des Abs. 3, also ohne Übereinkunft und bei mindestens Kollisionsrisiko)? -/
def pflichtkonsultationNationaleSicherheitDataAct (v : DrittlandsZugangsVerlangen)
    (k : BehoerdenKonsultationDataActArt32) : Bool :=
  DataAct.dataActAllgemeinGeltend v.stichtag &&
  !v.voelkerrechtlicheUebereinkunftInKraft &&
  kollisionsschwelleArt31Abs3Ausgeloest .enFrKollisionsrisiko v.kollisionsgrad &&
  k.nationaleSicherheitOderVerteidigungBetroffen

/-- Art. 31 Abs. 3 DGA enthält im Gegensatz zu Art. 32 Abs. 3 UAbs. 2 Data Act KEIN gesetzliches
    Behördenkonsultations- oder 1-Monats-Ablehnungsverfahren (`false`). -/
def dgaKenntBehoerdenkonsultationArt31 : Bool := false

/-- Art. 31 Abs. 5 DGA: Muss der Adressat den Dateninhaber vor Erfüllung des Ersuchens über das
    Vorliegen des Drittlands-Ersuchens unterrichten?
    Achtung (Textasymmetrie): Während Art. 31 Abs. 2 und 3 sowohl *Gerichte* als auch
    *Verwaltungsbehörden* eines Drittlands erfassen, nennt Art. 31 Abs. 5 wörtlich nur das
    *„Ersuchen einer Verwaltungsbehörde eines Drittlands“*! -/
def vorabUnterrichtungDateninhaberArt31Abs5 (v : DrittlandsZugangsVerlangen) : Bool :=
  match v.urheber with
  | .verwaltungsbehoerdeDrittland => !v.strafverfolgungGeheimhaltungErforderlich
  | .gerichtDrittland => false

/-! ## Beschwerderecht, gerichtlicher Rechtsbehelf und Sanktionen (Art. 27, Art. 28, Art. 34) -/

/-- Beschwerdegegner nach Art. 27 Abs. 1. -/
inductive BeschwerdeGegnerArt27 where
  | anbieterDatenvermittlungsdienst
  | anerkannteDatenaltruismusOrganisation
  | oeffentlicheStelleKapitelII
deriving DecidableEq, Repr

/-- Art. 27 Abs. 1: Eröffnet Art. 27 das Beschwerderecht bei den Behörden des Kapitels III bzw. IV?
    (Gegen Entscheidungen öffentlicher Stellen nach Kapitel II greift stattdessen der besondere
    Rechtsbehelf des Art. 9 Abs. 2!) -/
def beschwerdeArt27Zulaessig : BeschwerdeGegnerArt27 → Bool
  | .anbieterDatenvermittlungsdienst => true
  | .anerkannteDatenaltruismusOrganisation => true
  | .oeffentlicheStelleKapitelII => false

/-- Gegenstand eines gerichtlichen Rechtsbehelfs nach Art. 28 Abs. 1 und 3. -/
inductive RechtsbehelfsGegenstandArt28 where
  /-- Rechtsverbindliche Entscheidung nach Art. 14 (Aufsicht Datenvermittlungsdienste). -/
  | entscheidungArt14
  /-- Rechtsverbindliche Entscheidung nach Art. 19 (Registrierung Datenaltruismus). -/
  | entscheidungArt19
  /-- Rechtsverbindliche Entscheidung nach Art. 24 (Überwachung Datenaltruismus). -/
  | entscheidungArt24
  /-- Untätigkeit der zuständigen Behörde auf eine Beschwerde nach Art. 27 (Art. 28 Abs. 3). -/
  | untaetigkeitAufBeschwerde
deriving DecidableEq, Repr

/-- Art. 28 Abs. 1–3: Erforderlicher Mindestschutz bei Klage im Sitzmitgliedstaat der Behörde.
    * Gegen verbindliche Entscheidungen nach Art. 14, 19 und 24 zwingend wirksamer *gerichtlicher*
      Rechtsbehelf (Abs. 1).
    * Bei Untätigkeit auf eine Beschwerde nach nationalem Recht *entweder* wirksamer gerichtlicher
      Rechtsbehelf *oder* Nachprüfung durch eine unparteiische sachkundige Stelle (Abs. 3). -/
def rechtsschutzArt28Genuegt (g : RechtsbehelfsGegenstandArt28)
    (gerichtlicherRechtsbehelfVorhanden unparteiischeStelleNachpruefungVorhanden : Bool) : Bool :=
  match g with
  | .entscheidungArt14 | .entscheidungArt19 | .entscheidungArt24 =>
    gerichtlicherRechtsbehelfVorhanden
  | .untaetigkeitAufBeschwerde =>
    gerichtlicherRechtsbehelfVorhanden || unparteiischeStelleNachpruefungVorhanden

/-- Katalog der DGA-Verstoßkategorien zur Abgrenzung der unionsrechtlichen Sanktionspflicht in
    Art. 34 Abs. 1. -/
inductive VerstossKategorieDGA where
  /-- Art. 5 Abs. 14: Unzulässige Übertragung nicht-personenbezogener Daten in Drittländer durch
      Weiterverwender. -/
  | drittlandsuebertragungArt5Abs14
  /-- Art. 31: Verstoß gegen Drittlandszugriffs- und Übertragungsschutz. -/
  | drittlandsuebertragungArt31
  /-- Art. 11: Verstoß gegen die Anmelde- und Mitteilungspflicht für Datenvermittlungsdienste. -/
  | anmeldepflichtArt11
  /-- Art. 12: Verstoß gegen die Neutralitäts- und Erbringungsbedingungen für
      Datenvermittlungsdienste. -/
  | vermittlungsbedingungenArt12
  /-- Art. 18, 20, 21 und 22: Verstoß gegen Eintragungs-, Transparenz-, Schutz- oder
      Regelwerkspflichten anerkannter datenaltruistischer Organisationen. -/
  | altruismusPflichtenArt18_20_21_22
  /-- Art. 4: Verstoß gegen das Verbot von Ausschließlichkeitsvereinbarungen (nicht in Art. 34
      Abs. 1 aufgeführt!). -/
  | ausschliesslichkeitArt4
  /-- Art. 5 Abs. 1–10: Verstoß öffentlicher Stellen gegen Weiterverwendungsbedingungen (nicht
      in Art. 34 Abs. 1 aufgeführt!). -/
  | weiterverwendungBedingungenArt5Abs1Bis10
  /-- Art. 6: Verstoß öffentlicher Stellen gegen Gebührengrenzen (nicht in Art. 34 Abs. 1
      aufgeführt!). -/
  | gebuehrenArt6
  /-- Art. 9 Abs. 1: Überschreitung der 2-Monats-Entscheidungsfrist durch öffentliche Stellen
      (nicht in Art. 34 Abs. 1 aufgeführt!). -/
  | entscheidungsfristArt9
deriving DecidableEq, Repr

/-- Art. 34 Abs. 1: Verpflichtet der DGA die Mitgliedstaaten, für diese Verstoßkategorie wirksame,
    verhältnismäßige und abschreckende Sanktionen vorzusehen?
    Hinweis: Verstöße gegen Art. 19 Abs. 7 (14-Tage-Änderungsmeldung) unterliegen dem
    aufsichtsrechtlichen Bezeichnungsentzug und der Registerstreichung nach Art. 24 Abs. 3–5. -/
def sanktionspflichtArt34Abs1 : VerstossKategorieDGA → Bool
  | .drittlandsuebertragungArt5Abs14
  | .drittlandsuebertragungArt31
  | .anmeldepflichtArt11
  | .vermittlungsbedingungenArt12
  | .altruismusPflichtenArt18_20_21_22 => true
  | .ausschliesslichkeitArt4
  | .weiterverwendungBedingungenArt5Abs1Bis10
  | .gebuehrenArt6
  | .entscheidungsfristArt9 => false

/-- Art. 34: Legt der DGA unionsweit harmonisierte Bußgeldobergrenzen fest (im Unterschied etwa
    zu DSGVO Art. 83, DMA Art. 30 oder DSA Art. 52)? Stets `false` (vgl. ErwG 55). -/
def dgaHatUnionsweiteBussgeldobergrenze : Bool := false

/-! ## Sätze, Kontrast- und Brückenbeweise -/

/-- **Systemkontrast Art. 12 Buchst. a vs. Art. 18 Buchst. d (strukturelle vs. funktionale Trennung):**
    Eine gemeinnützige, von Erwerbsorganisationen rechtlich unabhängige Einrichtung, die ihre
    Datentätigkeit nur über eine **funktionell getrennte Struktur innerhalb derselben juristischen
    Person** ausübt (`gesonderteJuristischePerson = false`, `funktionellGetrennteStruktur = true`),
    erfüllt die Eintragungsanforderungen als anerkannte datenaltruistische Organisation (Art. 18
    → `.ja`), scheitert aber als Anbieter eines Datenvermittlungsdienstes zwingend an der
    strukturellen Trennungspflicht des Art. 12 Buchst. a (`→ .nein`). -/
theorem kontrast_art12_a_vs_art18_d_strukturell_vs_funktional :
    let altruismusOrg : DatenaltruismusProfilArt18 := {
      fuehrtDatenaltruismusDurch := true
      rechtspersoenlichkeitAllgemeinesInteresse := some true
      ohneErwerbszweck := true
      rechtlichUnabhaengigVonErwerbsorganisation := true
      funktionellGetrennteStruktur := true
      regelwerkStatus := .verbindlichUndEingehalten
      niederlassung := .hauptniederlassungInUnion .DE
    }
    let vermittlerOhneEigeneJurPerson : NeutralitaetsPruefungArt12 := {
      dienstart := .dateninhaberZuDatennutzer
      nutzdatenVerwendung := .nurBereitstellungAnDatennutzer
      gesonderteJuristischePerson := false
      keineKoppelungKonditionen := true
      metadatenNurFuerDienstentwicklung := true
      metadatenAufAnfrageBereitgestellt := true
      formatneutralitaetUndOptOut := some true
      zusatzwerkzeugeNurMitZustimmung := some true
      zugangFairTransparentNichtdiskriminierend := some true
      verfahrenGegenBetrugUndMissbrauch := true
      insolvenzFortfuehrungUndZugangGesichert := some true
      interoperabilitaetGewaehrleistet := some true
      sicherheitUndSchutzNichtPersonenbezogen := some true
      bestesInteresseBetroffener := none
      einwilligungsWerkzeugeKonform := some true
      fuehrtProtokoll := true
    }
    eintragungsfaehigArt18 altruismusOrg = .ja ∧
    neutralitaetArt12Konform .wortlautOperativStrikt vermittlerOhneEigeneJurPerson = .nein ∧
    neutralitaetArt12Konform .erwg33DienstverbesserungZulaessig vermittlerOhneEigeneJurPerson = .nein := by
  decide

/-- Art. 18 Buchst. c: Eine rechtliche Abhängigkeit von einer Erwerbsorganisation schließt die
    Eintragung als anerkannte datenaltruistische Organisation stets aus (`.nein`), selbst bei
    vollständiger funktionaler Trennung. -/
theorem art18_c_unabhaengigkeit_von_erwerbsorganisation_zwingend (p : DatenaltruismusProfilArt18)
    (h : p.rechtlichUnabhaengigVonErwerbsorganisation = false) :
    eintragungsfaehigArt18 p = .nein := by
  simp [eintragungsfaehigArt18, h]

/-- Art. 19 Abs. 5: Beidseitiger Grenzwertbeweis zur 12-Wochen-Eintragungsfrist (`< 12`, `= 12`,
    `> 12`). -/
theorem art19_5_zwoelf_wochen_frist_beidseitig (w : Nat) :
    (w ≤ 12 → eintragungArt19Abs5Fristgerecht true true w = .ja) ∧
    (w > 12 → eintragungArt19Abs5Fristgerecht true true w = .nein) := by
  constructor <;> intro h
  · have hLe : w ≤ eintragungsFristArt19Abs5Wochen := h
    simp [eintragungArt19Abs5Fristgerecht, hLe]
  · have hNotLe : ¬ (w ≤ eintragungsFristArt19Abs5Wochen) := by
      unfold eintragungsFristArt19Abs5Wochen; omega
    simp [eintragungArt19Abs5Fristgerecht, hNotLe]

/-- Art. 19 Abs. 5 & 7 konkret an den Grenzwerten `11/12/13` Wochen und `14/15` Tagen. -/
theorem art19_fristen_konkrete_grenzwerte :
    eintragungArt19Abs5Fristgerecht true true 11 = .ja ∧
    eintragungArt19Abs5Fristgerecht true true 12 = .ja ∧
    eintragungArt19Abs5Fristgerecht true true 13 = .nein ∧
    aenderungArt19Abs7Fristgerecht 14 = true ∧
    aenderungArt19Abs7Fristgerecht 15 = false := by
  decide

/-- Art. 20 Abs. 2 & Art. 21 Abs. 2: Fehlender jährlicher Tätigkeitsbericht oder irreführende
    Vermarktungspraktiken führen zwingend zur Pflichtverletzung (`.nein`). -/
theorem art20_21_harte_pflichten (p : PflichtenAnerkannteAltruismusOrg)
    (h : p.jahresberichtArt20Abs2Uebermittelt = false ∨
         p.keineIrrefuehrendeVermarktung = false ∨
         p.zweckbindungAllgemeinesInteresse = false) :
    altruismusPflichtenArt20_21Konform p = .nein := by
  rcases h with h | h | h <;> simp [altruismusPflichtenArt20_21Konform, h]

/-- **Art. 31 Abs. 1–3 DGA: Trennung zwischen Anerkennungs- und Vollstreckungsbedingungen und
    freiwilliger Übertragung ohne Rechtskollision:**
    Besteht weder eine völkerrechtliche Übereinkunft noch eine Rechtskollision (`.keineKollision`),
    sind die besonderen Anerkennungs- und Vollstreckungsbedingungen des Art. 31 Abs. 2–3 nicht
    erfüllt (`.nein`), während Art. 31 Abs. 1/3 einer freiwilligen Übertragung nicht entgegensteht
    (`.ja`). -/
theorem art31_2_3_freiwillige_uebertragung_ohne_kollision
    (schwelle : LesartKollisionsschwelleArt31Abs3)
    (v : DrittlandsZugangsVerlangen)
    (hKeineUebereinkunft : v.voelkerrechtlicheUebereinkunftInKraft = false)
    (hKeineKollision : v.kollisionsgrad = .keineKollision) :
    bedingungenArt31Abs2Oder3Erfuellt schwelle v = .nein ∧
    freiwilligeUebertragungArt31Zulaessig schwelle v = .ja := by
  simp [bedingungenArt31Abs2Oder3Erfuellt, freiwilligeUebertragungArt31Zulaessig,
        kollisionsschwelleArt31Abs3Ausgeloest, hKeineUebereinkunft, hKeineKollision]

/-- **Sprachfassungsabweichung zur Kollisionsschwelle in Art. 31 Abs. 3 DGA (DE vs. EN/FR):**
    Bei bloßem **Kollisionsrisiko** (`.kollisionsrisiko`, ohne völkerrechtliche Übereinkunft)
    divergieren die englische/französische Fassung (*„would risk putting“* / *„risque de mettre“*,
    `.enFrKollisionsrisiko`) und der engere deutsche Wortlaut (*„in Widerspruch … bringen würde“*,
    `.deSichereKollision`) in beiden Richtungen:
    * Scheitern die Drittlandskriterien (Buchst. a–c), sperrt EN/FR die Übertragung (`.nein`),
      während der deutsche Wortlaut Abs. 3 gar nicht erst auslöst (`.ja`).
    * Sind die Drittlandskriterien (Buchst. a–c) erfüllt, bejaht EN/FR das Eingreifen und die
      Erfüllung des Abs. 3 (`.ja`, samt Mindestmengen-Regel des Abs. 4), während der deutsche
      Wortlaut Abs. 3 nicht auslöst (`.nein`). -/
theorem art31_3_kollisionsrisiko_divergenz :
    let vRisikoFehltC : DrittlandsZugangsVerlangen := {
      stichtag := 20260115
      urheber := .verwaltungsbehoerdeDrittland
      voelkerrechtlicheUebereinkunftInKraft := false
      kollisionsgrad := .kollisionsrisiko
      drittlandBegruendungVerhaeltnismaessigkeitBestimmtheit := some true
      drittlandGerichtlicheUeberpruefungEinwand := some true
      drittlandGerichtBefugtInteressenZuBeruecksichtigen := some false
      strafverfolgungGeheimhaltungErforderlich := false
    }
    let vRisikoErfuelltABC : DrittlandsZugangsVerlangen := {
      vRisikoFehltC with drittlandGerichtBefugtInteressenZuBeruecksichtigen := some true
    }
    freiwilligeUebertragungArt31Zulaessig .enFrKollisionsrisiko vRisikoFehltC = .nein ∧
    freiwilligeUebertragungArt31Zulaessig .deSichereKollision vRisikoFehltC = .ja ∧
    bedingungenArt31Abs2Oder3Erfuellt .enFrKollisionsrisiko vRisikoErfuelltABC = .ja ∧
    bedingungenArt31Abs2Oder3Erfuellt .deSichereKollision vRisikoErfuelltABC = .nein := by
  decide

/-- **Sprachfassungsabweichung (Negationsumkehr) Art. 31 Abs. 4 DE vs. EN/FR:**
    * Wenn die Bedingungen nach Art. 31 Abs. 2 oder 3 **nicht** erfüllt sind (`.nein`), verbietet
      die verbindliche systematische EN/FR-Lesart jede Mindestmengen-Übertragung (`.nein`), während
      der fehlerhafte deutsche Wortlaut („nicht erfüllt“) paradoxerweise `.ja` auslöst.
    * Wenn die Bedingungen **erfüllt** sind (`.ja`), wendet EN/FR die Mindestmengen-Regel an
      (`.ja`), während der wörtliche deutsche Text sie ausschließt (`.nein`). -/
theorem art31_4_de_vs_enfr_negationsumkehr
    (schwelle : LesartKollisionsschwelleArt31Abs3) (v : DrittlandsZugangsVerlangen) :
    (bedingungenArt31Abs2Oder3Erfuellt schwelle v = .nein →
      mindestmengenUebertragungArt31Abs4 schwelle .systematischENFR v = .nein ∧
      mindestmengenUebertragungArt31Abs4 schwelle .wortlautDE v = .ja) ∧
    (bedingungenArt31Abs2Oder3Erfuellt schwelle v = .ja →
      mindestmengenUebertragungArt31Abs4 schwelle .systematischENFR v = .ja ∧
      mindestmengenUebertragungArt31Abs4 schwelle .wortlautDE v = .nein) := by
  constructor <;> intro h <;> simp [mindestmengenUebertragungArt31Abs4, h, nichtErgebnis]

/-- **Selbstwiderspruch des wörtlichen deutschen Textes in Art. 31 Abs. 4 zu Art. 31 Abs. 3
    („nur dann“) — Unhaltbarkeit von `wortlautDE` (vgl. EuGH, Rs. C-449/93, *Rockfon*, Rn. 28):**
    Besteht ohne völkerrechtliche Übereinkunft eine sichere Rechtskollision und scheitert
    mindestens eines der kumulativen Kriterien des Art. 31 Abs. 3 Buchst. a–c, verbietet Art. 31
    Abs. 3 („nur dann“) jede Übertragung (`.nein`), während der wörtliche deutsche Text des Art. 31
    Abs. 4 (`wortlautDE`) dennoch eine (Mindestmengen-)Übertragung anordnet (`.ja`). Die
    systematische EN/FR-Lesart vermeidet diesen Widerspruch (`.nein`). -/
theorem art31_4_wortlaut_de_widerspruch_zu_abs3
    (schwelle : LesartKollisionsschwelleArt31Abs3)
    (v : DrittlandsZugangsVerlangen)
    (hKeineUebereinkunft : v.voelkerrechtlicheUebereinkunftInKraft = false)
    (hKollision : v.kollisionsgrad = .sichereKollision)
    (hFehltKriterium :
      v.drittlandBegruendungVerhaeltnismaessigkeitBestimmtheit = some false ∨
      v.drittlandGerichtlicheUeberpruefungEinwand = some false ∨
      v.drittlandGerichtBefugtInteressenZuBeruecksichtigen = some false) :
    freiwilligeUebertragungArt31Zulaessig schwelle v = .nein ∧
    bedingungenArt31Abs2Oder3Erfuellt schwelle v = .nein ∧
    mindestmengenUebertragungArt31Abs4 schwelle .systematischENFR v = .nein ∧
    mindestmengenUebertragungArt31Abs4 schwelle .wortlautDE v = .ja := by
  have hUndNeinR : ∀ x : Ergebnis, undErgebnis x .nein = .nein := by
    intro x; cases x <;> rfl
  have hUndNeinL : ∀ y : Ergebnis, undErgebnis .nein y = .nein := by
    intro y; cases y <;> rfl
  have hBed : bedingungenArt31Abs2Oder3Erfuellt schwelle v = .nein := by
    unfold bedingungenArt31Abs2Oder3Erfuellt
    rcases hFehltKriterium with h | h | h <;>
      simp [hKeineUebereinkunft, hKollision, kollisionsschwelleArt31Abs3Ausgeloest, h,
            optionZuErgebnis, hUndNeinR, hUndNeinL]
  have hFrei : freiwilligeUebertragungArt31Zulaessig schwelle v = .nein := by
    unfold freiwilligeUebertragungArt31Zulaessig
    rcases hFehltKriterium with h | h | h <;>
      simp [hKeineUebereinkunft, hKollision, kollisionsschwelleArt31Abs3Ausgeloest, h,
            optionZuErgebnis, hUndNeinR, hUndNeinL]
  refine ⟨hFrei, hBed, ?_, ?_⟩ <;> simp [mindestmengenUebertragungArt31Abs4, hBed, nichtErgebnis]

/-- **Brücke zu `EuLawLean.DataAct` (Kernauslöser Art. 31 Abs. 4 DGA vs. Art. 32 Abs. 4 Data Act):**
    Ab dem allgemeinen Geltungsbeginn des Data Act (`20250912`) stimmt der materielle Kernauslöser
    des Art. 32 Abs. 4 Data Act (Voraussetzungen nach Abs. 2 oder Abs. 3 UAbs. 1) exakt mit der
    systematischen EN/FR-Lesart des Art. 31 Abs. 4 DGA überein — und widerspricht bei geklärter
    Bedingungslage dem fehlerhaften wörtlichen deutschen Text des Art. 31 Abs. 4 DGA.
    Abgrenzung: Über diesen gemeinsamen Kern hinaus verweist Art. 32 Abs. 4 Data Act zusätzlich auf
    die angemessene Auslegung durch die nach Art. 32 Abs. 3 UAbs. 2 konsultierte nationale Stelle
    oder Behörde und steht im Verbund mit dem dortigen Ablehnungsrecht (s. gesondert
    `bruecke_art31_dga_vs_art32_data_act_konsultation_und_1_monat`). -/
theorem bruecke_art31_4_dga_vs_art32_4_data_act
    (schwelle : LesartKollisionsschwelleArt31Abs3)
    (v : DrittlandsZugangsVerlangen)
    (hDataActGilt : v.stichtag ≥ DataAct.geltungAllgemein) :
    mindestmengenUebertragungDataActArt32Abs4 schwelle v =
      mindestmengenUebertragungArt31Abs4 schwelle .systematischENFR v := by
  have hG : DataAct.dataActAllgemeinGeltend v.stichtag = true := by
    unfold DataAct.dataActAllgemeinGeltend
    exact decide_eq_true hDataActGilt
  simp [mindestmengenUebertragungDataActArt32Abs4, mindestmengenUebertragungArt31Abs4, hG]

/-- Art. 32 Abs. 3 UAbs. 2 Data Act: Ohne Kollisionsrisiko (`kollisionsgrad = .keineKollision`)
    greift weder das behördliche Ablehnungsrecht noch die Pflichtkonsultation nach Abs. 3 UAbs. 2. -/
theorem data_act_art32_ablehnungsrecht_erfordert_kollisionsrisiko
    (v : DrittlandsZugangsVerlangen) (k : BehoerdenKonsultationDataActArt32)
    (hKeineKollision : v.kollisionsgrad = .keineKollision) :
    ablehnungsrechtNachBehoerdenkonsultationDataAct v k = false ∧
    pflichtkonsultationNationaleSicherheitDataAct v k = false := by
  simp [ablehnungsrechtNachBehoerdenkonsultationDataAct,
        pflichtkonsultationNationaleSicherheitDataAct,
        kollisionsschwelleArt31Abs3Ausgeloest, hKeineKollision]

/-- **Brücke zu `EuLawLean.DataAct` (Konsultations- und 1-Monats-Ablehnungsmechanismus):**
    Art. 32 Abs. 3 UAbs. 2 Data Act gewährt ab `20250912` bei fehlender Übereinkunft und
    ausgelöstem Kollisionsrisiko eine Behördenkonsultation (bei nationaler Sicherheit/Verteidigung
    zwingend) sowie nach `≥ 1` Monat ohne Antwort ein gesetzliches Ablehnungsrecht (`0` Monate →
    `false`, `1` Monat → `true`; ohne Kollisionsrisiko → `false`), während Art. 31 DGA kein
    entsprechendes Konsultations- und Ablehnungsverfahren kennt. -/
theorem bruecke_art31_dga_vs_art32_data_act_konsultation_und_1_monat :
    let v : DrittlandsZugangsVerlangen := {
      stichtag := 20260115
      urheber := .verwaltungsbehoerdeDrittland
      voelkerrechtlicheUebereinkunftInKraft := false
      kollisionsgrad := .sichereKollision
      drittlandBegruendungVerhaeltnismaessigkeitBestimmtheit := some true
      drittlandGerichtlicheUeberpruefungEinwand := some true
      drittlandGerichtBefugtInteressenZuBeruecksichtigen := some true
      strafverfolgungGeheimhaltungErforderlich := false
    }
    let k0 : BehoerdenKonsultationDataActArt32 := ⟨true, true, 0, false⟩
    let k1 : BehoerdenKonsultationDataActArt32 := ⟨true, true, 1, false⟩
    pflichtkonsultationNationaleSicherheitDataAct v k0 = true ∧
    ablehnungsrechtNachBehoerdenkonsultationDataAct v k0 = false ∧
    ablehnungsrechtNachBehoerdenkonsultationDataAct v k1 = true ∧
    ablehnungsrechtNachBehoerdenkonsultationDataAct { v with kollisionsgrad := .keineKollision } k1 = false := by
  decide

/-- **Zeitlicher Vorlauf DGA vs. Data Act (`20230924` vs. `20250912`):**
    Zwischen dem 24. September 2023 und dem 11. September 2025 galt der Drittlandszugriffsschutz
    bereits nach Art. 31 DGA, noch nicht aber nach Art. 32 Data Act. -/
theorem bruecke_zeitlicher_vorlauf_dga_vor_data_act :
    dgaZeitlichAnwendbar 20240601 = true ∧
    DataAct.dataActAllgemeinGeltend 20240601 = false ∧
    DataAct.dataActAllgemeinGeltend 20250911 = false ∧
    DataAct.dataActAllgemeinGeltend 20250912 = true := by
  decide

/-- **Textasymmetrie Art. 31 Abs. 5 DGA:**
    Ein Ersuchen einer Drittlands-Verwaltungsbehörde löst (außerhalb der Strafverfolgungsausnahme)
    die Vorab-Unterrichtungspflicht gegenüber dem Dateninhaber aus (`true`), während eine
    unmittelbare Entscheidung eines Drittlandsgerichts vom Wortlaut des Art. 31 Abs. 5 nicht
    erfasst wird (`false`). -/
theorem art31_5_asymmetrie_verwaltungsbehoerde_vs_gericht :
    let vBehoerde : DrittlandsZugangsVerlangen := {
      stichtag := 20250101
      urheber := .verwaltungsbehoerdeDrittland
      voelkerrechtlicheUebereinkunftInKraft := true
      kollisionsgrad := .keineKollision
      drittlandBegruendungVerhaeltnismaessigkeitBestimmtheit := none
      drittlandGerichtlicheUeberpruefungEinwand := none
      drittlandGerichtBefugtInteressenZuBeruecksichtigen := none
      strafverfolgungGeheimhaltungErforderlich := false
    }
    let vGericht : DrittlandsZugangsVerlangen := { vBehoerde with urheber := .gerichtDrittland }
    let vStrafverfolgung : DrittlandsZugangsVerlangen := {
      vBehoerde with strafverfolgungGeheimhaltungErforderlich := true
    }
    vorabUnterrichtungDateninhaberArt31Abs5 vBehoerde = true ∧
    vorabUnterrichtungDateninhaberArt31Abs5 vGericht = false ∧
    vorabUnterrichtungDateninhaberArt31Abs5 vStrafverfolgung = false := by
  decide

/-- Art. 27 & Art. 28: Gegen verbindliche Entscheidungen nach Art. 14, 19 und 24 genügt bloße
    behördliche/unparteiische Nachprüfung ohne gerichtlichen Rechtsbehelf nicht (`false`), bei
    Untätigkeit auf eine Beschwerde dagegen wohl (`true`, Art. 28 Abs. 3). -/
theorem art27_28_rechtsschutz_abstufung :
    beschwerdeArt27Zulaessig .anbieterDatenvermittlungsdienst = true ∧
    beschwerdeArt27Zulaessig .anerkannteDatenaltruismusOrganisation = true ∧
    beschwerdeArt27Zulaessig .oeffentlicheStelleKapitelII = false ∧
    rechtsschutzArt28Genuegt .entscheidungArt14 false true = false ∧
    rechtsschutzArt28Genuegt .entscheidungArt14 true false = true ∧
    rechtsschutzArt28Genuegt .untaetigkeitAufBeschwerde false true = true := by
  decide

/-- **Sanktionskatalog-Lücke Art. 34 Abs. 1:**
    Die unionsrechtliche Sanktionspflicht erfasst die fünf enumerierten Pflichten (Art. 5 Abs. 14,
    Art. 31, Art. 11, Art. 12 sowie Art. 18, 20, 21, 22), lässt aber Verstöße öffentlicher Stellen
    gegen Kapitel II (Art. 4, Art. 5 Abs. 1–10, Art. 6, Art. 9) aus.
    (Verstöße anerkannter datenaltruistischer Organisationen gegen Art. 19 Abs. 7 werden hingegen
    aufsichtsrechtlich über den Bezeichnungsentzug und die Registerstreichung nach Art. 24 Abs. 3–5
    durchgesetzt.) -/
theorem art34_1_sanktionskatalog_luecke :
    sanktionspflichtArt34Abs1 .drittlandsuebertragungArt5Abs14 = true ∧
    sanktionspflichtArt34Abs1 .drittlandsuebertragungArt31 = true ∧
    sanktionspflichtArt34Abs1 .anmeldepflichtArt11 = true ∧
    sanktionspflichtArt34Abs1 .vermittlungsbedingungenArt12 = true ∧
    sanktionspflichtArt34Abs1 .altruismusPflichtenArt18_20_21_22 = true ∧
    sanktionspflichtArt34Abs1 .ausschliesslichkeitArt4 = false ∧
    sanktionspflichtArt34Abs1 .weiterverwendungBedingungenArt5Abs1Bis10 = false ∧
    sanktionspflichtArt34Abs1 .gebuehrenArt6 = false ∧
    sanktionspflichtArt34Abs1 .entscheidungsfristArt9 = false := by
  decide

/-- Gegenprobe: Art. 17 Abs. 2 & Art. 24 Abs. 5 — nach Widerruf entfällt die Label-Berechtigung;
    Art. 31 Abs. 3 — fehlt eines der drei Drittlandskriterien, sind die Bedingungen des Art. 31
    Abs. 2–3 nicht erfüllt (`.nein`). -/
theorem gegenprobe_altruismus_und_art31_drittland :
    let vFehltC : DrittlandsZugangsVerlangen := {
      stichtag := 20260101
      urheber := .gerichtDrittland
      voelkerrechtlicheUebereinkunftInKraft := false
      kollisionsgrad := .sichereKollision
      drittlandBegruendungVerhaeltnismaessigkeitBestimmtheit := some true
      drittlandGerichtlicheUeberpruefungEinwand := some true
      drittlandGerichtBefugtInteressenZuBeruecksichtigen := some false
      strafverfolgungGeheimhaltungErforderlich := false
    }
    let vOffenB : DrittlandsZugangsVerlangen := {
      vFehltC with
        drittlandGerichtlicheUeberpruefungEinwand := none
        drittlandGerichtBefugtInteressenZuBeruecksichtigen := some true
    }
    altruismusLabelZulaessigArt17Abs2 true false = true ∧
    altruismusLabelZulaessigArt17Abs2 true true = false ∧
    bedingungenArt31Abs2Oder3Erfuellt .enFrKollisionsrisiko vFehltC = .nein ∧
    bedingungenArt31Abs2Oder3Erfuellt .enFrKollisionsrisiko vOffenB = .offen := by
  decide

end EuLawLean.DGA
