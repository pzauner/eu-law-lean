import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.DSGVO.FristenUndAuskunft

/-!
# Data Governance Act: Anwendungsbereich, DSGVO-Vorrang und Weiterverwendung geschützter öffentlicher Daten (Art. 1–6, 9, 38 VO (EU) 2022/868)

Rechtsakt: Verordnung (EU) 2022/868 des Europäischen Parlaments und des Rates vom 30. Mai 2022
über europäische Daten-Governance und zur Änderung der Verordnung (EU) 2018/1724
(Daten-Governance-Rechtsakt / DGA), konsolidierte Fassung vom 3. 6. 2022 einschließlich
Berichtigung ABl. L 90204 vom 21. 12. 2023, S. 1 (`02022R0868-20220603`; Erwägungsgründe aus der
Amtsblatt-Erstfassung ABl. L 152 vom 3. 6. 2022, S. 1, CELEX `32022R0868`).
Schnittstelle zur Datenschutz-Grundverordnung (`02016R0679-20160504`) über
`EuLawLean.DSGVO.FristenUndAuskunft`.

Berichtigungs- und Fassungshinweis (`32022R0868` vs. `02022R0868-20220603`):
* Die Berichtigung ABl. L 90204 vom 21. 12. 2023 ergänzt im operativen Teil ausschließlich eine
  ausgelassene Tabellenzelle in Art. 36 (Anhang II VO (EU) 2018/1724). Die hier modellierten
  Art. 1–6, 9 und 38 sind zwischen Erstfassung und konsolidierter Fassung textidentisch.
* Systematische Normanker in Art. 4 der verabschiedeten Verordnung (anders als im
  Kommissionsentwurf): Die **12-Monats-Höchstdauer** für zulässige Ausschließlichkeitsrechte steht
  in **Art. 4 Abs. 4**, die Veröffentlichungspflicht im Internet in **Art. 4 Abs. 5**, und die
  **30-Monats-Übergangsfrist** für Altvereinbarungen vor dem 23. Juni 2022 in **Art. 4 Abs. 6**
  mit hartem Enddatum **24. Dezember 2024** (`20241224`).

Modelliert:
* **Art. 38**: Inkrafttreten am 20. Tag nach Veröffentlichung am 3. Juni 2022 (`20220623`, in
  Art. 4 Abs. 6, Art. 32 Abs. 2 und Art. 37 ausdrücklich benannt) und Geltungsbeginn ab dem
  **24. September 2023** (`20230924`).
* **Art. 1 Abs. 2–5 & Brücke zu `EuLawLean.DSGVO`**:
  - Keine Verpflichtung öffentlicher Stellen, die Weiterverwendung zu erlauben, und keine
    Befreiung von Geheimhaltungspflichten (Art. 1 Abs. 2).
  - Strikter **Vorrang des Datenschutzrechts** bei jedem Konflikt mit der DSGVO oder darauf
    gestütztem nationalem Recht sowie ausdrückliche Sperre: Der DGA schafft **keine
    Rechtsgrundlage** für die Verarbeitung personenbezogener Daten (Art. 1 Abs. 3, ErwG 4) —
    direkt verknüpft mit `EuLawLean.DSGVO.dsgvoAnwendbar`. Für wirksam anonymisierte Daten
    (nicht personenbezogen, ErwG 8) greift die DSGVO-Rechtsgrundlagensperre nicht.
* **Art. 2 Nr. 2, 17–20 & Art. 3 Abs. 1–3**:
  - Die vier geschützten Datenkategorien (Art. 3 Abs. 1 Buchst. a–d): geschäftliche Geheimhaltung,
    statistische Geheimhaltung, geistiges Eigentum Dritter sowie personenbezogene Daten außerhalb
    des Anwendungsbereichs der Open-Data-Richtlinie (EU) 2019/1024.
  - Die fünf Bereichsausnahmen (Art. 3 Abs. 2 Buchst. a–e): öffentliche Unternehmen,
    öffentlich-rechtlicher Rundfunk (im öffentlichen Sendeauftrag), Kultur- und Bildungseinrichtungen,
    Daten der öffentlichen Sicherheit / Landesverteidigung / nationalen Sicherheit sowie Daten
    außerhalb des öffentlichen Auftrags; ferner Ausschluss des Behördenaustauschs im Rahmen des
    öffentlichen Auftrags (Art. 2 Nr. 2).
* **Art. 4 Abs. 1–6**:
  - Grundsätzliches Verbot von Ausschließlichkeitsvereinbarungen (Abs. 1); enge Ausnahme im
    allgemeinen Interesse (Abs. 2–3), gedeckelt auf **höchstens 12 Monate** mit zwingend
    identischer Vertragsdauer (Abs. 4) und Internet-Veröffentlichung samt Begründung (Abs. 5).
  - Übergangsregelung für Altvereinbarungen **vor dem 23. Juni 2022**, welche die Bedingungen der
    Abs. 2 und 3 **nicht** erfüllen (Abs. 6): Beendigung zum Vertragsende, spätestens aber **zum
    24. Dezember 2024** (30 Monate ab Inkrafttreten, ErwG 14).
  - Formaler Nachweis der **15-Monats-Übergangslücke** (Vereinbarungen zwischen `20220623` und
    `20230924` genießen ab dem 24. September 2023 keinen Bestandsschutz nach Art. 4 Abs. 6) sowie
    der offenen Rechtsfrage für **Altvereinbarungen vor dem 23. Juni 2022, die Abs. 2–3 erfüllen,
    aber länger als 12 Monate laufen** (`LesartAltvertragArt4Abs2Bis3`).
* **Art. 5 Abs. 2–8 & Art. 6 Abs. 1–5**:
  - Weiterverwendungsbedingungen (Nichtdiskriminierung, Transparenz, Verhältnismäßigkeit,
    objektive Rechtfertigung, keine Wettbewerbsbehinderung), Schutzmaßnahmen nach Abs. 3
    (Anonymisierung, Offenlegungskontrolle, Fernzugriff oder physischer Zugang in einer sicheren
    Verarbeitungsumgebung), Integritäts- und Ergebnisprüfvorbehalt (Abs. 4), zwingendes
    **Re-Identifizierungsverbot** und Geheimhaltung (Abs. 5) sowie **Verbot der Berufung auf das
    Datenbankherstellerrecht** nach Art. 7 Abs. 1 RL 96/9/EG durch öffentliche Stellen (Abs. 7).
  - Gebührengrundsätze (Art. 6): fakultative Gebührenerhebung, strikte **Kostenobergrenze** nach
    den sechs abschließenden Kostenpositionen des Abs. 5, Diskriminierungsfreiheit bei
    Online-Zahlung (Abs. 3) sowie gesondert geprüfte strukturelle Anreizpflicht für Forschung, KMU
    und Start-ups (Abs. 4).
* **Art. 9 Abs. 1–2**:
  - Entscheidungsfrist von **2 Monaten** ab Antragseingang (vorbehaltlich kürzerer nationaler
    Fristen), Verlängerung um insgesamt **höchstens 30 Tage** bei außergewöhnlich umfangreichen
    und komplexen Anträgen mit Begründung und „möglichst bald“-Mitteilung — im ausdrücklichen
    Kontrast zur harten 1-Monats-Unterrichtungsfrist des `EuLawLean.DSGVO.art12FristEingehalten`.
  - Wirksamer Rechtsbehelfsanspruch direkt betroffener natürlicher und juristischer Personen im
    Sitzmitgliedstaat samt bindender Überprüfung durch eine unparteiische sachkundige Stelle
    (Art. 9 Abs. 2).

Nicht modelliert:
* Drittlandsübertragung geschützter nicht-personenbezogener Daten durch Weiterverwender nach
  Art. 5 Abs. 9–14 (Mustervertragsklauseln, Durchführungsrechtsakte zur Gleichwertigkeit,
  delegierte Rechtsakte für hochsensible Daten); der staatliche Drittlandszugriff nach Art. 31
  wird in `EuLawLean.DGA.DatenaltruismusUndDrittlaender` modelliert.
* Aufgaben der zuständigen Unterstützungsstellen (Art. 7) und der zentralen Informationsstellen
  samt europaweitem Zugangsportal (Art. 8).
* Tagesgenaue Kalenderfristberechnung nach VO (EWG, Euratom) Nr. 1182/71 (Feiertage/Wochenenden)
  sowie das Verhältnis zu sektoralem Unionsrecht (z. B. EHDS, RL (EU) 2019/1024 im Detail).
* Unbestimmte Rechtsbegriffe (z. B. „erforderlich für die Erbringung eines Dienstes im allgemeinen
  Interesse“, „außergewöhnlich umfangreich und komplex“, „möglichst bald“, „nichtdiskriminierend“)
  werden konsequent als explizite `Option Bool`-Parameter ohne versteckte Standardwerte geführt und
  liefern bei `none` ehrlich `Ergebnis.offen`.
-/

namespace EuLawLean.DGA

open EuLawLean

/-- Verordnung (EU) 2022/868 (Daten-Governance-Rechtsakt / Data Governance Act). -/
def dgaVO : Rechtsakt where
  celex := "02022R0868-20220603"
  kurz := "DGA"
  titel := "Verordnung (EU) 2022/868 über europäische Daten-Governance und zur Änderung der \
    Verordnung (EU) 2018/1724 (Daten-Governance-Rechtsakt)"
  fassung := "konsolidierte Fassung vom 3. 6. 2022 inkl. Berichtigung ABl. L 90204 vom \
    21. 12. 2023 (Erwägungsgründe aus Erstfassung 32022R0868)"

/-- Kalenderstichtag als Ganzzahl `YYYYMMDD` (z. B. `20230924` für den 24. September 2023). -/
abbrev DatumZahl := Nat

/-! ## Dreiwertige Verknüpfungen für `Ergebnis` -/

/-- Dreiwertige Konjunktion (Kleene-Logik): `.nein` dominiert, `.ja` nur wenn beide `.ja`. -/
def undErgebnis (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .nein, _ | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion (Kleene-Logik): `.ja` dominiert, `.nein` nur wenn beide `.nein`. -/
def oderErgebnis (a b : Ergebnis) : Ergebnis :=
  match a, b with
  | .ja, _ | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation: vertauscht `.ja` und `.nein`, bewahrt `.offen`. -/
def nichtErgebnis : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Konvertiert ein `Option Bool` ohne versteckte Standardannahme in `Ergebnis`. -/
def optionZuErgebnis : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-! ## Wörtliche Zitate (`02022R0868-20220603` und `32022R0868`) -/

def art1_2 : Zitat := zitat "02022R0868-20220603" "Art. 1 Abs. 2"
  "Diese Verordnung begründet weder eine Verpflichtung für öffentliche Stellen, die \
  Weiterverwendung von Daten zu erlauben, noch befreit sie öffentliche Stellen von ihren \
  Geheimhaltungspflichten nach dem Unionsrecht oder dem nationalen Recht."

def art1_3 : Zitat := zitat "02022R0868-20220603" "Art. 1 Abs. 3"
  "Das Unionsrecht und das nationale Recht über den Schutz personenbezogener Daten gelten für alle \
  personenbezogenen Daten, die im Zusammenhang mit der vorliegenden Verordnung verarbeitet werden. \
  Insbesondere gilt die vorliegende Verordnung unbeschadet der Verordnungen (EU) 2016/679 und \
  (EU) 2018/1725 und der Richtlinien 2002/58/EG und (EU) 2016/680, einschließlich im Hinblick auf \
  die Befugnisse der Aufsichtsbehörden. Im Fall eines Konflikts zwischen der vorliegenden \
  Verordnung und dem Unionsrecht über den Schutz personenbezogener Daten oder dem entsprechend \
  diesem Unionsrecht erlassenen nationalen Recht soll das einschlägige Unionsrecht bzw. das \
  nationale Recht über den Schutz personenbezogener Daten Vorrang haben. Die vorliegende \
  Verordnung schafft keine Rechtsgrundlage für die Verarbeitung personenbezogener Daten, noch \
  berührt es die in den Verordnungen (EU) 2016/679 oder (EU) 2018/1725 oder den Richtlinien \
  2002/58/EG oder (EU) 2016/680 festgelegten Rechte und Pflichten."

def art1_5 : Zitat := zitat "02022R0868-20220603" "Art. 1 Abs. 5"
  "Diese Verordnung lässt die Zuständigkeiten der Mitgliedstaaten für Tätigkeiten im Bereich der \
  öffentlichen Sicherheit, der Landesverteidigung und der nationalen Sicherheit unberührt."

def art2_2 : Zitat := zitat "02022R0868-20220603" "Art. 2 Nr. 2"
  "„Weiterverwendung“ die Nutzung von Daten, die im Besitz öffentlicher Stellen sind, durch \
  natürliche oder juristische Personen für kommerzielle oder nichtkommerzielle Zwecke, die sich \
  von dem ursprünglichen Zweck im Rahmen des öffentlichen Auftrags, für den die Daten erstellt \
  wurden, unterscheiden, abgesehen vom Austausch von Daten zwischen öffentlichen Stellen \
  ausschließlich im Rahmen der Erfüllung ihres öffentlichen Auftrags;"

def art3_1 : Zitat := zitat "02022R0868-20220603" "Art. 3 Abs. 1"
  "Dieses Kapitel gilt für Daten, die sich im Besitz öffentlicher Stellen befinden und aus \
  folgenden Gründen geschützt sind: a) geschäftliche Geheimhaltung, einschließlich \
  Betriebsgeheimnissen, Berufsgeheimnissen, Unternehmensgeheimnissen; b) statistische \
  Geheimhaltung, c) der Schutz geistigen Eigentums Dritter oder d) der Schutz personenbezogener \
  Daten, soweit diese Daten nicht in den Anwendungsbereich der Richtlinie (EU) 2019/1024 fallen."

def art3_2 : Zitat := zitat "02022R0868-20220603" "Art. 3 Abs. 2"
  "Dieses Kapitel gilt nicht für a) Daten, die im Besitz öffentlicher Unternehmen sind, b) Daten, \
  die im Besitz öffentlich-rechtlicher Rundfunkanstalten und ihrer Zweigstellen oder anderer \
  Stellen und deren Zweigstellen sind und der Wahrnehmung eines öffentlichen Sendeauftrags dienen, \
  c) Daten, die im Besitz von Kultureinrichtungen und Bildungseinrichtungen sind, d) Daten, die im \
  Besitz öffentlicher Stellen sind und aus Gründen der öffentlichen Sicherheit, der \
  Landesverteidigung oder der nationalen Sicherheit geschützt sind, oder e) Daten, deren \
  Bereitstellung nicht unter den im betreffenden Mitgliedstaat gesetzlich oder anderweitig \
  verbindlich festgelegten öffentlichen Auftrag der betreffenden öffentlichen Stellen fällt oder, \
  in Ermangelung solcher Rechtsvorschriften, nicht unter den durch allgemeine Verwaltungspraxis in \
  dem Mitgliedstaat festgelegten öffentlichen Auftrag fällt, vorausgesetzt, dass der Umfang der \
  öffentlichen Aufträge transparent ist und regelmäßig überprüft wird."

def art4_1 : Zitat := zitat "02022R0868-20220603" "Art. 4 Abs. 1"
  "Vereinbarungen oder sonstige Praktiken in Bezug auf die Weiterverwendung von Daten, die im \
  Besitz öffentlicher Stellen sind und Daten der in Artikel 3 Absatz 1 genannten Datenkategorien \
  enthalten, sind verboten, soweit sie ausschließliche Rechte gewähren oder aber zum Gegenstand \
  haben oder bewirken, dass solche ausschließlichen Rechte gewährt werden oder die Verfügbarkeit \
  von Daten zur Weiterverwendung durch andere Einrichtungen als die Parteien solcher \
  Vereinbarungen oder sonstigen Praktiken eingeschränkt wird."

def art4_2 : Zitat := zitat "02022R0868-20220603" "Art. 4 Abs. 2"
  "Abweichend von Absatz 1 kann ein ausschließliches Recht auf Weiterverwendung der in dem Absatz \
  genannten Daten gewährt werden, soweit dies für die Erbringung eines Dienstes oder die \
  Bereitstellung eines Produkts im allgemeinen Interesse erforderlich ist, die andernfalls nicht \
  möglich gewesen wären."

def art4_3 : Zitat := zitat "02022R0868-20220603" "Art. 4 Abs. 3"
  "Ein ausschließliches Recht nach Absatz 2 wird durch einen Verwaltungsakt oder eine vertragliche \
  Vereinbarung gemäß dem geltenden Unionsrecht oder dem nationalen Recht sowie im Einklang mit den \
  Grundsätzen der Transparenz, der Gleichbehandlung und der Nichtdiskriminierung gewährt."

def art4_4 : Zitat := zitat "02022R0868-20220603" "Art. 4 Abs. 4"
  "Die Dauer des ausschließlichen Rechts auf Weiterverwendung von Daten darf 12 Monate nicht \
  überschreiten. Wird ein Vertrag abgeschlossen, so ist dessen Dauer die gleiche wie die des \
  ausschließlichen Rechts."

def art4_5 : Zitat := zitat "02022R0868-20220603" "Art. 4 Abs. 5"
  "Die Gewährung eines ausschließlichen Rechts nach den Absätzen 2, 3 und 4, einschließlich der \
  Begründung, warum die Gewährung eines solchen Rechts erforderlich ist, ist transparent und wird \
  in einer Form, die dem einschlägigen Unionsrecht für die Vergabe öffentlicher Aufträge \
  entspricht, im Internet öffentlich zugänglich gemacht."

def art4_6 : Zitat := zitat "02022R0868-20220603" "Art. 4 Abs. 6"
  "Vereinbarungen oder andere Praktiken, die unter das in Absatz 1 genannte Verbot fallen und die \
  in den Absätzen 2 und 3 festgelegten Bedingungen nicht erfüllen, die aber vor dem 23. Juni 2022 \
  bereits bestanden haben, werden zum Ende des anwendbaren Vertrags, auf jeden Fall aber zum \
  24. Dezember 2024 beendet."

def art5_2 : Zitat := zitat "02022R0868-20220603" "Art. 5 Abs. 2"
  "Die Bedingungen für die Weiterverwendung müssen in Bezug auf die Datenkategorien, die Zwecke \
  der Weiterverwendung und die Art der Daten, deren Weiterverwendung erlaubt wird, \
  nichtdiskriminierend, transparent, verhältnismäßig und objektiv gerechtfertigt sein. Diese \
  Bedingungen dürfen nicht der Behinderung des Wettbewerbs dienen."

def art5_3 : Zitat := zitat "02022R0868-20220603" "Art. 5 Abs. 3"
  "Öffentliche Stellen sorgen gemäß dem Unionsrecht und dem nationalen Recht dafür, dass die Daten \
  geschützt bleiben. Sie können folgende Anforderungen vorschreiben: a) Den Zugang zur \
  Weiterverwendung von Daten nur zu gewähren, wenn die öffentliche Stelle oder die zuständige \
  Stelle nach Eingang des Antrags auf Weiterverwendung sichergestellt hat, dass die Daten i) im \
  Falle personenbezogener Daten anonymisiert wurden und ii) im Falle von vertraulichen \
  Geschäftsinformationen, einschließlich Geschäftsgeheimnisse oder durch Rechte des geistigen \
  Eigentums geschützte Inhalte, nach einer anderen Methode der Offenlegungskontrolle verändert, \
  aggregiert oder aufbereitet wurden, b) der Zugang zu den Daten und deren Weiterverwendung \
  erfolgt durch Fernzugriff in einer von der öffentlichen Stelle bereitgestellten oder \
  kontrollierten sicheren Verarbeitungsumgebung, c) der Zugang zu den Daten und deren \
  Weiterverwendung erfolgt unter Einhaltung hoher Sicherheitsstandards innerhalb der physischen \
  Räumlichkeiten, in denen sich die sichere Verarbeitungsumgebung befindet, sofern ein Fernzugriff \
  nicht erlaubt werden kann, ohne die Rechte und Interessen Dritter zu gefährden."

def art5_4 : Zitat := zitat "02022R0868-20220603" "Art. 5 Abs. 4"
  "Die öffentlichen Stellen erlegen im Falle einer erlaubten Weiterverwendung gemäß Absatz 3 \
  Buchstaben b und c Bedingungen auf, mit denen die Integrität des Betriebs der technischen \
  Systeme der verwendeten sicheren Verarbeitungsumgebung gewahrt wird. Die öffentliche Stelle \
  behält sich das Recht vor, das Verfahren, die Mittel und die Ergebnisse der vom Weiterverwender \
  durchgeführten Datenverarbeitung zu überprüfen, um die Integrität des Datenschutzes zu wahren, \
  und sie behält sich das Recht vor, die Verwendung der Ergebnisse zu verbieten, wenn darin \
  Informationen enthalten sind, die die Rechte und Interessen Dritter gefährden."

def art5_5 : Zitat := zitat "02022R0868-20220603" "Art. 5 Abs. 5"
  "Weiterverwendern ist es untersagt, betroffene Personen, auf die sich die Daten beziehen, erneut \
  zu identifizieren, und sie ergreifen technische und operative Maßnahmen, um eine erneute \
  Identifizierung zu verhindern und der öffentlichen Stelle etwaige Datenschutzverletzungen, die \
  zu einer erneuten Identifizierung der betroffenen Personen führen könnten, mitzuteilen."

def art5_7 : Zitat := zitat "02022R0868-20220603" "Art. 5 Abs. 7"
  "Die Weiterverwendung von Daten ist nur unter Wahrung der Rechte des geistigen Eigentums \
  zulässig. Öffentliche Stellen nehmen das in Artikel 7 Absatz 1 der Richtlinie 96/9/EG \
  vorgesehene Recht der Hersteller von Datenbanken nicht in Anspruch, um dadurch die \
  Weiterverwendung von Daten zu verhindern oder diese Weiterverwendung über die in dieser \
  Verordnung festgelegten Beschränkungen hinaus einzuschränken."

def art6_1_2 : Zitat := zitat "02022R0868-20220603" "Art. 6 Abs. 1–2"
  "Öffentliche Stellen, die eine Weiterverwendung von Daten der in Artikel 3 Absatz 1 genannten \
  Datenkategorien erlauben, können Gebühren für die Erlaubnis der Weiterverwendung dieser Daten \
  erheben. (2) Gemäß Absatz 1 erhobene Gebühren müssen transparent, nichtdiskriminierend, \
  verhältnismäßig und objektiv gerechtfertigt sein und dürfen den Wettbewerb nicht einschränken."

def art6_5 : Zitat := zitat "02022R0868-20220603" "Art. 6 Abs. 5"
  "Gebühren werden aus den Kosten abgeleitet, die mit der Durchführung des Antragsverfahrens auf \
  Weiterverwendung von Daten der in Artikel 3 Absatz 1 genannten Datenkategorien verbunden sind, \
  und auf die für das Folgende erforderlichen Kosten beschränkt: a) die Vervielfältigung, \
  Bereitstellung und Verbreitung der Daten, b) die Freigabe der Urheberrechte, c) die \
  Anonymisierung oder sonstigen Aufbereitung personenbezogener oder vertraulicher \
  Geschäftsinformationen gemäß Artikel 5 Absatz 3, d) die Instandhaltung einer sicheren \
  Verarbeitungsumgebung, e) der Erwerb des Rechts auf Erlaubnis der Weiterverwendung gemäß diesem \
  Kapitel von Dritten außerhalb des öffentlichen Sektors und f) der Unterstützung von \
  Weiterverwendern bei der Einholung der Einwilligung der betroffenen Personen und der Erlaubnis \
  der Dateninhaber, deren Rechte und Interessen durch eine solche Weiterverwendung beeinträchtigt \
  werden könnten."

def art9_1 : Zitat := zitat "02022R0868-20220603" "Art. 9 Abs. 1"
  "Sofern nicht gemäß dem nationalen Recht kürzeren Fristen festgelegt sind, treffen die \
  zuständigen öffentlichen Stellen oder die in Artikel 7 Absatz 1 genannten zuständigen Stellen \
  eine Entscheidung über den Antrag auf Weiterverwendung von Daten der in Artikel 3 Absatz 1 \
  genannten Datenkategorien innerhalb von zwei Monaten nach Eingang des Antrags. Bei \
  außergewöhnlich umfangreichen und komplexen Anträgen auf Weiterverwendung kann diese Frist von \
  zwei Monaten um bis zu 30 Tage verlängert werden. In solchen Fällen teilen die zuständigen \
  öffentlichen Stellen oder die in Artikel 7 Absatz 1 genannten zuständigen Stellen dem \
  Antragsteller möglichst bald mit, dass für die Durchführung des Verfahrens mehr Zeit benötigt \
  wird, zusammen mit den Gründen für die Verzögerung."

def art9_2 : Zitat := zitat "02022R0868-20220603" "Art. 9 Abs. 2"
  "Jede natürliche oder juristische Person, die von einer Entscheidung gemäß Absatz 1 direkt \
  betroffen ist, hat in dem Mitgliedstaat, in dem die betreffende Stelle ihren Sitz hat, einen \
  wirksamen Rechtsbehelfsanspruch. Dieser Rechtsbehelfsanspruch ist durch das nationale Recht \
  geregelt und umfasst die Möglichkeit der Überprüfung durch eine unparteiische Stelle mit \
  entsprechender Sachkenntnis, wie die nationale Wettbewerbsbehörde, die für den Zugang zu \
  Dokumenten zuständige Behörde, die gemäß der Verordnung (EU) 2016/679 errichtete \
  Aufsichtsbehörde oder ein nationales Gericht, deren Entscheidungen für die betreffende \
  öffentliche Stelle oder die zuständige Stelle bindend sind."

def art38_geltung : Zitat := zitat "02022R0868-20220603" "Art. 38"
  "Diese Verordnung tritt am zwanzigsten Tag nach ihrer Veröffentlichung im Amtsblatt der \
  Europäischen Union in Kraft. Sie gilt ab dem 24. September 2023."

def erwg4_dsgvo : Zitat := zitat "32022R0868" "ErwG 4"
  "Insbesondere sollte mit dieser Verordnung keine neue Rechtsgrundlage für die Verarbeitung \
  personenbezogener Daten für irgendeine der regulierten Tätigkeiten geschaffen werden bzw. keine \
  Änderung der Informationsanforderungen gemäß der Verordnung (EU) 2016/679 bewirkt werden."

def erwg8_anonym : Zitat := zitat "32022R0868" "ErwG 8"
  "Im Einklang mit der Verordnung (EU) 2016/679 sollten die Grundsätze des Datenschutzes nicht auf \
  anonyme Informationen angewendet werden, d. h. auf Informationen, die sich nicht auf eine \
  bestimmte oder bestimmbare natürliche Person beziehen, oder auf personenbezogene Daten, die in \
  einer Weise anonymisiert wurden, dass die betroffene Person nicht oder nicht mehr bestimmt werden \
  kann."

def erwg14_uebergang : Zitat := zitat "32022R0868" "ErwG 14"
  "Unbefristete oder langfristige Vereinbarungen sollten innerhalb von 30 Monaten nach \
  Inkrafttreten dieser Verordnung beendet werden."

/-! ## Stichtage und zeitlicher Geltungsbereich (Art. 38, Art. 4 Abs. 6, Art. 37) -/

/-- Tag des Inkrafttretens des DGA (20. Tag nach Veröffentlichung im ABl. L 152 vom 3. 6. 2022):
    23. Juni 2022 (ausdrücklich referenziert in Art. 4 Abs. 6, Art. 32 Abs. 2 und Art. 37). -/
def inkrafttretenDGA : DatumZahl := 20220623

/-- Allgemeiner Geltungsbeginn des DGA gemäß Art. 38 Satz 2: 24. September 2023. -/
def geltungsbeginnDGA : DatumZahl := 20230924

/-- Absolutes Enddatum der 30-Monats-Übergangsfrist für bestehende Ausschließlichkeitsvereinbarungen
    gemäß Art. 4 Abs. 6 (i. V. m. ErwG 14): 24. Dezember 2024. -/
def endeUebergangAusschliesslichkeit : DatumZahl := 20241224

/-- Stichtag der Übergangsregelung nach Art. 37 für am 23. Juni 2022 bereits tätige
    Datenvermittlungsdienste: 24. September 2025. -/
def endeUebergangVermittlung : DatumZahl := 20250924

/-- Art. 38 Satz 2: Gilt der DGA am angegebenen `stichtag`? -/
def dgaZeitlichAnwendbar (stichtag : DatumZahl) : Bool :=
  decide (stichtag ≥ geltungsbeginnDGA)

/-! ## Verhältnis zur DSGVO und Vorrang des Datenschutzrechts (Art. 1 Abs. 3) -/

/-- Ergebnis einer Normkollisionsprüfung zwischen DGA und Datenschutzrecht (Art. 1 Abs. 3). -/
inductive NormVorrangArt1Abs3 where
  /-- Das Unionsrecht bzw. darauf gestützte nationale Datenschutzrecht geht dem DGA vor. -/
  | datenschutzrechtGehtVor
  /-- Kein datenschutzrechtlicher Konflikt (insbesondere bei nicht-personenbezogenen oder wirksam
      anonymisierten Daten nach ErwG 8). -/
  | keinDatenschutzKonflikt
  /-- Ob ein datenschutzrechtlicher Anwendungsfall oder Konflikt vorliegt, bleibt im Modell offen. -/
  | offen
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des Verhältnisses zwischen DGA und DSGVO nach Art. 1 Abs. 3.
    Nutzt unmittelbar `EuLawLean.DSGVO.SachlicherBereich` und `EuLawLean.DSGVO.RaeumlicherBereich`. -/
structure DatenschutzVerhaeltnisFall where
  stichtag : DatumZahl
  dsgvoSachlich : DSGVO.SachlicherBereich
  dsgvoRaeumlich : DSGVO.RaeumlicherBereich
  /-- Besteht eine eigenständige Rechtsgrundlage nach Art. 6 / Art. 9 DSGVO (unabhängig vom DGA)? -/
  eigenstaendigeDsgvoRechtsgrundlage : Option Bool
  /-- Besteht im konkreten Fall ein Normkonflikt zwischen einer DGA-Vorschrift und dem
      Datenschutzrecht (Art. 1 Abs. 3 Satz 3)? -/
  konfliktZwischenDgaUndDatenschutz : Option Bool
deriving DecidableEq, Repr

/-- Art. 1 Abs. 3 Satz 4: Schafft der DGA eine Rechtsgrundlage für die Verarbeitung
    personenbezogener Daten? Stets `false`. -/
def dgaSchafftRechtsgrundlage : Bool := false

/-- Art. 1 Abs. 3 Satz 3: Löst einen Normkonflikt zwischen DGA und DSGVO zugunsten des
    Datenschutzrechts, sobald die DSGVO nach `EuLawLean.DSGVO.dsgvoAnwendbar` anwendbar ist. -/
def normVorrangBeiKonfliktArt1Abs3 (f : DatenschutzVerhaeltnisFall) : NormVorrangArt1Abs3 :=
  match DSGVO.dsgvoAnwendbar f.stichtag f.dsgvoSachlich f.dsgvoRaeumlich with
  | .nein => .keinDatenschutzKonflikt
  | .offen =>
    match f.konfliktZwischenDgaUndDatenschutz with
    | some false => .keinDatenschutzKonflikt
    | _ => .offen
  | .ja =>
    match f.konfliktZwischenDgaUndDatenschutz with
    | some true => .datenschutzrechtGehtVor
    | some false => .keinDatenschutzKonflikt
    | none => .offen

/-- Art. 1 Abs. 3 Satz 1, 2 und 4: Ist die Verarbeitung im Rahmen einer DGA-Tätigkeit im Hinblick
    auf das Erfordernis einer DSGVO-Rechtsgrundlage zulässig?
    * Ist die DSGVO anwendbar (`.ja`), bedarf es zwingend einer eigenständigen Rechtsgrundlage
      (z. B. Art. 6/9 DSGVO); der DGA selbst liefert keine (`dgaSchafftRechtsgrundlage = false`).
    * Ist die DSGVO unanwendbar (`.nein`, etwa bei wirksam anonymisierten Daten nach ErwG 8),
      steht das DSGVO-Rechtsgrundlagenerfordernis der Verarbeitung nicht entgegen (`.ja`). -/
def verarbeitungMitDsgvoRechtsgrundlageArt1Abs3 (f : DatenschutzVerhaeltnisFall) : Ergebnis :=
  match DSGVO.dsgvoAnwendbar f.stichtag f.dsgvoSachlich f.dsgvoRaeumlich with
  | .nein => .ja
  | .ja => optionZuErgebnis f.eigenstaendigeDsgvoRechtsgrundlage
  | .offen =>
    match f.eigenstaendigeDsgvoRechtsgrundlage with
    | some true => .ja
    | _ => .offen

/-- Art. 1 Abs. 2 Satz 1: Begründet der DGA eine Pflicht öffentlicher Stellen, die
    Weiterverwendung geschützter Daten zu erlauben? Stets `false`. -/
def dgaBegruendetWeiterverwendungspflicht : Bool := false

/-! ## Geschützte Datenkategorien und Bereichsausnahmen (Art. 2 Nr. 2, Art. 3 Abs. 1–2) -/

/-- Die vier geschützten Datenkategorien des Kapitels II nach Art. 3 Abs. 1 Buchst. a–d. -/
inductive SchutzgrundArt3Abs1 where
  /-- Art. 3 Abs. 1 Buchst. a: Geschäftliche Geheimhaltung (Betriebs-, Berufs-,
      Unternehmensgeheimnisse). -/
  | geschaeftlicheGeheimhaltung
  /-- Art. 3 Abs. 1 Buchst. b: Statistische Geheimhaltung. -/
  | statistischeGeheimhaltung
  /-- Art. 3 Abs. 1 Buchst. c: Schutz geistigen Eigentums Dritter. -/
  | geistigesEigentumDritter
  /-- Art. 3 Abs. 1 Buchst. d: Schutz personenbezogener Daten (soweit nicht von der
      Open-Data-RL (EU) 2019/1024 erfasst). -/
  | personenbezogeneDaten
  /-- Kein Schutzgrund im Sinne von Art. 3 Abs. 1 (etwa offene Daten ohne Schutzrechte). -/
  | keinSchutzgrundArt3Abs1
deriving DecidableEq, Repr

/-- Einordnung der datenhaltenden Stelle im Hinblick auf Art. 2 Nr. 17–19 und Art. 3 Abs. 2. -/
inductive StellenTypKapitelII where
  /-- Reguläre öffentliche Stelle (Art. 2 Nr. 17, 18), die keiner Ausnahme nach Art. 3 Abs. 2
      Buchst. a–c unterfällt. -/
  | oeffentlicheStelle
  /-- Art. 3 Abs. 2 Buchst. a i. V. m. Art. 2 Nr. 19: Öffentliches Unternehmen (ausgenommen). -/
  | oeffentlichesUnternehmen
  /-- Art. 3 Abs. 2 Buchst. b: Öffentlich-rechtliche Rundfunkanstalt oder deren Zweigstelle —
      von Kapitel II nur ausgenommen, soweit die Daten „der Wahrnehmung eines öffentlichen
      Sendeauftrags dienen“ (`dientOeffentlichemSendeauftrag = true`). -/
  | oeffentlichRechtlicherRundfunk
  /-- Art. 3 Abs. 2 Buchst. c: Kultur- oder Bildungseinrichtung (ausgenommen). -/
  | kulturOderBildungseinrichtung
  /-- Private Stelle (keine öffentliche Stelle im Sinne von Art. 2 Nr. 17). -/
  | privateStelle
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des Anwendungsbereichs von Kapitel II (Art. 2 Nr. 2, Art. 3 Abs. 1–2,
    Art. 38). Alle wertungs- oder tatsachenabhängigen Felder sind explizit ohne Standardwerte. -/
structure KapitelIIAnwendungsfall where
  stichtag : DatumZahl
  stelle : StellenTypKapitelII
  /-- Art. 3 Abs. 2 Buchst. b: Dienen die Daten (bei öffentlich-rechtlichen Rundfunkanstalten und
      ihren Zweigstellen oder anderen Stellen und deren Zweigstellen) der Wahrnehmung eines
      öffentlichen Sendeauftrags? Nur bei `true` greift die Bereichsausnahme des Buchst. b. -/
  dientOeffentlichemSendeauftrag : Bool
  schutzgrund : SchutzgrundArt3Abs1
  /-- Bei `personenbezogeneDaten` (Art. 3 Abs. 1 Buchst. d): Fallen die Daten in den
      Anwendungsbereich der Open-Data-Richtlinie (EU) 2019/1024? (`some true` schließt Kapitel II
      aus; `some false` eröffnet Kapitel II; `none` → `.offen`). -/
  inAnwendungsbereichOpenDataRL : Option Bool
  /-- Art. 3 Abs. 2 Buchst. d und Art. 1 Abs. 5: Schutz aus Gründen der öffentlichen Sicherheit,
      Landesverteidigung oder nationalen Sicherheit. -/
  schutzSicherheitOderVerteidigung : Bool
  /-- Art. 3 Abs. 2 Buchst. e: Fällt die Bereitstellung unter den gesetzlich/verbindlich bzw.
      transparent und regelmäßig überprüft festgelegten öffentlichen Auftrag der Stelle? -/
  imOeffentlichenAuftrag : Option Bool
  /-- Art. 2 Nr. 2: Handelt es sich lediglich um den Austausch zwischen öffentlichen Stellen
      ausschließlich im Rahmen der Erfüllung ihres öffentlichen Auftrags (keine Weiterverwendung)? -/
  austauschZwischenOeffentlichenStellenImAuftrag : Bool
deriving DecidableEq, Repr

/-- Prüft, ob Kapitel II (Weiterverwendung geschützter öffentlicher Daten) auf den Sachverhalt
    anwendbar ist (Art. 38, Art. 2 Nr. 2, Art. 3 Abs. 1 und 2).
    Insbesondere schließt Art. 3 Abs. 2 Buchst. b Daten öffentlich-rechtlicher Rundfunkanstalten
    (oder anderer Stellen) nur aus, soweit sie der Wahrnehmung eines öffentlichen Sendeauftrags
    dienen (`dientOeffentlichemSendeauftrag = true`). -/
def kapitelIIAnwendbar (f : KapitelIIAnwendungsfall) : Ergebnis :=
  if !dgaZeitlichAnwendbar f.stichtag then
    .nein
  else
    match f.stelle with
    | .oeffentlichesUnternehmen
    | .kulturOderBildungseinrichtung
    | .privateStelle => .nein
    | .oeffentlicheStelle | .oeffentlichRechtlicherRundfunk =>
      if f.dientOeffentlichemSendeauftrag ||
         f.schutzSicherheitOderVerteidigung ||
         f.austauschZwischenOeffentlichenStellenImAuftrag then
        .nein
      else
        let schutzPasst : Ergebnis :=
          match f.schutzgrund with
          | .keinSchutzgrundArt3Abs1 => .nein
          | .geschaeftlicheGeheimhaltung
          | .statistischeGeheimhaltung
          | .geistigesEigentumDritter => .ja
          | .personenbezogeneDaten =>
            match f.inAnwendungsbereichOpenDataRL with
            | some true => .nein
            | some false => .ja
            | none => .offen
        undErgebnis schutzPasst (optionZuErgebnis f.imOeffentlichenAuftrag)

/-! ## Verbot von Ausschließlichkeitsvereinbarungen, 12-Monats-Deckel und 30-Monats-Übergang (Art. 4) -/

/-- Höchstdauer eines ausnahmsweise zulässigen ausschließlichen Rechts in Monaten (Art. 4 Abs. 4). -/
def maxAusschliesslichkeitMonate : Nat := 12

/-- Sachverhalt zur Zulässigkeit einer Ausschließlichkeitsvereinbarung oder -praxis nach Art. 4. -/
structure AusschliesslichkeitsFall where
  /-- Prüfungsstichtag (z. B. nach Geltungsbeginn `20230924`). -/
  stichtag : DatumZahl
  /-- Datum des Abschlusses bzw. Bestehens der Vereinbarung oder Praxis. -/
  abschlussdatum : DatumZahl
  /-- Datum des regulären Vertragsendes (relevant für Altvereinbarungen nach Art. 4 Abs. 6). -/
  vertragsende : DatumZahl
  /-- Gewährt oder bewirkt die Vereinbarung/Praxis ausschließliche Rechte oder beschränkt sie die
      Verfügbarkeit der Daten für Dritte (Art. 4 Abs. 1)? -/
  bewirktAusschliesslichkeit : Bool
  /-- Art. 4 Abs. 2: Erforderlich für einen Dienst oder ein Produkt im allgemeinen Interesse, der
      bzw. das andernfalls nicht möglich gewesen wäre? -/
  erforderlichAllgemeinesInteresse : Option Bool
  /-- Art. 4 Abs. 3: Gewährung durch Verwaltungsakt/Vertrag im Einklang mit Unions- oder nationalem
      Recht sowie Transparenz, Gleichbehandlung und Nichtdiskriminierung? -/
  transparenzGleichbehandlungNichtdiskriminierung : Option Bool
  /-- Art. 4 Abs. 4 Satz 1: Vereinbarte Dauer des ausschließlichen Rechts in vollen Monaten. -/
  dauerRechtMonate : Nat
  /-- Art. 4 Abs. 4 Satz 2: Bei Vertragsschluss — stimmt die Vertragsdauer mit der Dauer des
      ausschließlichen Rechts überein (`true`, wenn identisch oder kein Vertrag)? -/
  vertragsdauerGleichRechtsdauer : Bool
  /-- Art. 4 Abs. 5: Transparente Veröffentlichung im Internet samt Begründung entsprechend
      EU-Vergaberecht? -/
  imInternetVeroeffentlichtMitBegruendung : Option Bool
deriving DecidableEq, Repr

/-- Prüft die materiellen Voraussetzungen des Art. 4 Abs. 2 und Abs. 3 als `Option Bool`
    (`some true` = beide erfüllt; `some false` = mindestens eine nicht erfüllt; `none` = offen). -/
def bedingungenArt4Abs2Und3 (f : AusschliesslichkeitsFall) : Option Bool :=
  match undErgebnis (optionZuErgebnis f.erforderlichAllgemeinesInteresse)
          (optionZuErgebnis f.transparenzGleichbehandlungNichtdiskriminierung) with
  | .ja => some true
  | .nein => some false
  | .offen => none

/-- Art. 4 Abs. 6: Greift am `stichtag` die Übergangsfrist (30 Monate ab Inkrafttreten am
    23. Juni 2022, spätestens bis zum 24. Dezember 2024) für eine vor dem 23. Juni 2022 bestehende
    Altvereinbarung?
    Wortlaut Art. 4 Abs. 6: „die in den Absätzen 2 und 3 festgelegten Bedingungen nicht erfüllen,
    die aber vor dem 23. Juni 2022 bereits bestanden haben, werden zum Ende des anwendbaren
    Vertrags, auf jeden Fall aber zum 24. Dezember 2024 beendet.“
    * Übergangsschutz (`.ja`) besteht **ausschließlich**, wenn `bedingungenAbs2Und3Erfuellt = some false`
      und `abschlussdatum < 20220623 ∧ stichtag < vertragsende ∧ stichtag < 20241224`.
    * Erfüllt eine Altvereinbarung die Bedingungen der Abs. 2 und 3 (`some true`), ist Art. 4 Abs. 6
      tatbestandlich nicht einschlägig (`.nein`).
    * Bei `none` (und im Übrigen passender Altvereinbarung vor `20241224`) bleibt das Eingreifen
      von Art. 4 Abs. 6 ehrlich `.offen`. -/
def uebergangsfristArt4Abs6Aktiv (stichtag abschlussdatum vertragsende : DatumZahl)
    (bedingungenAbs2Und3Erfuellt : Option Bool) : Ergebnis :=
  if abschlussdatum < inkrafttretenDGA ∧
     stichtag < vertragsende ∧
     stichtag < endeUebergangAusschliesslichkeit then
    match bedingungenAbs2Und3Erfuellt with
    | some false => .ja
    | some true => .nein
    | none => .offen
  else
    .nein

/-- Auslegungslesart für vor dem 23. Juni 2022 bestehende Altvereinbarungen, die zwar die
    materiellen Bedingungen des Art. 4 Abs. 2 und 3 erfüllen (`some true`), aber eine 12 Monate
    überschreitende Dauer (Art. 4 Abs. 4) aufweisen (von Art. 4 Abs. 6 ausdrücklich nicht erfasst):
    * `abs4KappungAbGeltungsbeginn`: Art. 4 Abs. 4 (12-Monats-Deckel) und Abs. 5 gelten ab dem
      24. September 2023 unmittelbar für die künftigen Wirkungen laufender Altvereinbarungen —
      ein Abs.-2/3-konformer Altvertrag mit `> 12` Monaten Dauer wird dann bereits am `20230924`
      unzulässig (paradoxerweise strenger als ein Abs.-2/3-widriger Altvertrag unter Abs. 6).
    * `abs6UmkehrschlussBestandsschutz`: Weil Art. 4 Abs. 6 die Beendigungspflicht ausdrücklich
      auf Altvereinbarungen beschränkt, die Abs. 2 und 3 **nicht** erfüllen, bleiben
      Abs.-2/3-konforme Altvereinbarungen vor dem `20220623` von Art. 4 Abs. 4 und Abs. 6 unberührt
      und laufen bis zum regulären Vertragsende (auch über den `20241224` hinaus) weiter. -/
inductive LesartAltvertragArt4Abs2Bis3 where
  | abs4KappungAbGeltungsbeginn
  | abs6UmkehrschlussBestandsschutz
deriving DecidableEq, Repr

/-- Art. 4 Abs. 2–5: Prüft, ob die enge Ausnahme vom Ausschließlichkeitsverbot erfüllt ist
    (einschließlich der harten 12-Monats-Obergrenze nach Art. 4 Abs. 4). -/
def ausnahmeArt4Abs2Bis5Erfuellt (f : AusschliesslichkeitsFall) : Ergebnis :=
  if f.dauerRechtMonate > maxAusschliesslichkeitMonate || !f.vertragsdauerGleichRechtsdauer then
    .nein
  else
    undErgebnis (optionZuErgebnis f.erforderlichAllgemeinesInteresse)
      (undErgebnis (optionZuErgebnis f.transparenzGleichbehandlungNichtdiskriminierung)
        (optionZuErgebnis f.imInternetVeroeffentlichtMitBegruendung))

/-- Art. 4 Abs. 1–6 i. V. m. Art. 38: Ist die Vereinbarung bzw. Praxis am `stichtag` nach Art. 4
    zulässig (`.ja`), verboten (`.nein`) oder wegen offener Wertungsmerkmale ungeklärt (`.offen`)?
    * Vor dem 24. September 2023 gilt Art. 4 noch nicht (`.ja` im Hinblick auf das DGA-Verbot).
    * Ohne Ausschließlichkeitswirkung greift Art. 4 Abs. 1 nicht (`.ja`).
    * Altvereinbarungen vor dem 23. Juni 2022, die Abs. 2–3 **nicht** erfüllen, genießen
      Übergangsschutz nach Art. 4 Abs. 6 bis zum früheren von Vertragsende und 24. Dezember 2024.
    * Für Altvereinbarungen vor dem 23. Juni 2022, die Abs. 2–3 **erfüllen**, entscheidet die
      gewählte `LesartAltvertragArt4Abs2Bis3` (unmittelbare Kappung nach Abs. 4–5 ab `20230924`
      vs. Fortbestand bis `vertragsende`).
    * Alle übrigen Vereinbarungen (einschließlich zwischen 23. Juni 2022 und 23. September 2023
      geschlossener Vereinbarungen!) müssen ab dem 24. September 2023 die Ausnahme nach Abs. 2–5
      vollständig erfüllen. -/
def ausschliesslichkeitArt4Zulaessig (lesart : LesartAltvertragArt4Abs2Bis3)
    (f : AusschliesslichkeitsFall) : Ergebnis :=
  if !dgaZeitlichAnwendbar f.stichtag || !f.bewirktAusschliesslichkeit then
    .ja
  else
    let abs23 := bedingungenArt4Abs2Und3 f
    match uebergangsfristArt4Abs6Aktiv f.stichtag f.abschlussdatum f.vertragsende abs23 with
    | .ja => .ja
    | .offen => .offen
    | .nein =>
      if f.abschlussdatum < inkrafttretenDGA ∧ f.stichtag < f.vertragsende then
        match lesart, abs23 with
        | .abs6UmkehrschlussBestandsschutz, some true => .ja
        | .abs6UmkehrschlussBestandsschutz, none => .offen
        | _, _ => ausnahmeArt4Abs2Bis5Erfuellt f
      else
        ausnahmeArt4Abs2Bis5Erfuellt f

/-! ## Weiterverwendungsbedingungen und Gebühren (Art. 5 und Art. 6) -/

/-- Schutzmaßnahmen nach Art. 5 Abs. 3 Buchst. a–c, die eine öffentliche Stelle vorschreiben kann. -/
inductive SchutzmassnahmeArt5Abs3 where
  /-- Abs. 3 Buchst. a Ziff. i: Anonymisierung personenbezogener Daten vor Zugang. -/
  | anonymisierungPersonenbezogen
  /-- Abs. 3 Buchst. a Ziff. ii: Veränderung, Aggregation oder Offenlegungskontrolle für
      vertrauliche Geschäftsinformationen oder IP. -/
  | offenlegungskontrolleGeschaeftOderIP
  /-- Abs. 3 Buchst. b: Fernzugriff in einer sicheren Verarbeitungsumgebung. -/
  | fernzugriffSichereUmgebung
  /-- Abs. 3 Buchst. c: Physischer Zugang in den Räumlichkeiten der sicheren Verarbeitungsumgebung
      (subsidiär, wenn Fernzugriff Rechte/Interessen Dritter gefährden würde). -/
  | physischSichereUmgebung
deriving DecidableEq, Repr

/-- Sachverhalt zur Konformität der Weiterverwendungsbedingungen nach Art. 5 Abs. 2–7. -/
structure WeiterverwendungsBedingungenArt5 where
  /-- Art. 5 Abs. 2: Nichtdiskriminierend, transparent, verhältnismäßig, objektiv gerechtfertigt
      und nicht wettbewerbsbehindernd? -/
  bedingungenFairUndNichtWettbewerbsbehindernd : Option Bool
  /-- Vorgeschriebene Schutzmaßnahme nach Art. 5 Abs. 3. -/
  schutzmassnahme : SchutzmassnahmeArt5Abs3
  /-- Bei `physischSichereUmgebung` (Abs. 3 Buchst. c): Konnte Fernzugriff nicht ohne Gefährdung
      von Rechten/Interessen Dritter erlaubt werden? -/
  fernzugriffGefaehrdetDritte : Option Bool
  /-- Bei sicherer Verarbeitungsumgebung (Abs. 3 Buchst. b/c): Auflagen zur Systemintegrität
      sowie Prüf- und Ergebnisverwendungsvorbehalt nach Art. 5 Abs. 4? -/
  integritaetUndErgebnisvorbehaltAbs4 : Option Bool
  /-- Art. 5 Abs. 5 Satz 2: Zwingendes Re-Identifizierungsverbot und technische/operative
      Schutzmaßnahmen gegen Re-Identifizierung eingehalten? -/
  reIdentifizierungsverbotEingehalten : Bool
  /-- Art. 5 Abs. 7 Satz 1: Rechte Dritter am geistigen Eigentum gewahrt? -/
  ipRechteDritterGewahrt : Option Bool
  /-- Art. 5 Abs. 7 Satz 2: Nimmt die öffentliche Stelle das Datenbankherstellerrecht nach
      Art. 7 Abs. 1 RL 96/9/EG in Anspruch, um die Weiterverwendung zu verhindern oder über den
      DGA hinaus einzuschränken? (`true` = Verstoß!). -/
  beruftSichAufDatenbankherstellerrecht : Bool
deriving DecidableEq, Repr

/-- Art. 5 Abs. 2–7: Prüft die Rechtmäßigkeit der Weiterverwendungsbedingungen. -/
def weiterverwendungsBedingungenArt5Konform (b : WeiterverwendungsBedingungenArt5) : Ergebnis :=
  if !b.reIdentifizierungsverbotEingehalten || b.beruftSichAufDatenbankherstellerrecht then
    .nein
  else
    let umgebungsPruefung : Ergebnis :=
      match b.schutzmassnahme with
      | .anonymisierungPersonenbezogen | .offenlegungskontrolleGeschaeftOderIP => .ja
      | .fernzugriffSichereUmgebung =>
        optionZuErgebnis b.integritaetUndErgebnisvorbehaltAbs4
      | .physischSichereUmgebung =>
        undErgebnis (optionZuErgebnis b.fernzugriffGefaehrdetDritte)
          (optionZuErgebnis b.integritaetUndErgebnisvorbehaltAbs4)
    undErgebnis (optionZuErgebnis b.bedingungenFairUndNichtWettbewerbsbehindernd)
      (undErgebnis umgebungsPruefung (optionZuErgebnis b.ipRechteDritterGewahrt))

/-- Aufschlüsselung der sechs abschließend zulässigen Kostenpositionen nach Art. 6 Abs. 5
    Buchst. a–f (in Cent). -/
structure ZulaessigeKostenArt6Abs5 where
  /-- Buchst. a: Vervielfältigung, Bereitstellung und Verbreitung der Daten. -/
  vervielfaeltigungBereitstellungCent : Nat
  /-- Buchst. b: Freigabe der Urheberrechte. -/
  urheberrechtsfreigabeCent : Nat
  /-- Buchst. c: Anonymisierung oder sonstige Aufbereitung nach Art. 5 Abs. 3. -/
  anonymisierungAufbereitungCent : Nat
  /-- Buchst. d: Instandhaltung einer sicheren Verarbeitungsumgebung. -/
  sichereUmgebungCent : Nat
  /-- Buchst. e: Erwerb des Weiterverwendungserlaubnisrechts von Dritten außerhalb des
      öffentlichen Sektors. -/
  rechtserwerbDritteCent : Nat
  /-- Buchst. f: Unterstützung bei Einholung von Einwilligungen/Erlaubnissen. -/
  einwilligungsUnterstuetzungCent : Nat
deriving DecidableEq, Repr

/-- Gesamtsumme der nach Art. 6 Abs. 5 Buchst. a–f anrechenbaren Kosten in Cent. -/
def ZulaessigeKostenArt6Abs5.gesamtCent (k : ZulaessigeKostenArt6Abs5) : Nat :=
  k.vervielfaeltigungBereitstellungCent +
  k.urheberrechtsfreigabeCent +
  k.anonymisierungAufbereitungCent +
  k.sichereUmgebungCent +
  k.rechtserwerbDritteCent +
  k.einwilligungsUnterstuetzungCent

/-- Sachverhalt einer Gebührenprüfung nach Art. 6 Abs. 1–5. -/
structure GebuehrenPruefungArt6 where
  /-- Verlangte Gebühr in Cent (`0` = unentgeltliche Bereitstellung). -/
  verlangteGebuehrCent : Nat
  /-- Nach Art. 6 Abs. 5 Buchst. a–f erforderliche Kosten. -/
  kosten : ZulaessigeKostenArt6Abs5
  /-- Art. 6 Abs. 2: Transparent, nichtdiskriminierend, verhältnismäßig, objektiv gerechtfertigt
      und nicht wettbewerbsbeschränkend? -/
  grundsaetzeAbs2Erfuellt : Option Bool
  /-- Art. 6 Abs. 3: Online-Zahlbarkeit über grenzüberschreitende Zahlungsdienste ohne
      Niederlassungs- oder Kontostandortdiskriminierung (relevant bei `verlangteGebuehrCent > 0`)? -/
  onlineZahlungDiskriminierungsfrei : Bool
  /-- Art. 6 Abs. 4: Anreizmaßnahmen für nichtkommerzielle Forschung, KMU und Start-ups ergriffen
      (relevant bei `verlangteGebuehrCent > 0`)? -/
  anreizeFuerForschungUndKmu : Option Bool
deriving DecidableEq, Repr

/-- Art. 6 Abs. 1–3 und 5: Prüft die Zulässigkeit einer erhobenen Einzelgebühr.
    Bei Unentgeltlichkeit (`verlangteGebuehrCent = 0`) ist die Kostenobergrenze stets gewahrt;
    bei Gebührenerhebung (`> 0`) müssen Kostenobergrenze (Abs. 5), Gebührengrundsätze (Abs. 2)
    und diskriminierungsfreie Online-Zahlbarkeit (Abs. 3) erfüllt sein.
    Die strukturelle Anreizpflicht nach Art. 6 Abs. 4 wird gesondert über
    `anreizpflichtArt6Abs4Erfuellt` geprüft, damit fehlende allgemeine Anreizmaßnahmen eine im
    Übrigen kostenorientierte Einzelgebühr nicht automatisch unwirksam machen. -/
def gebuehrArt6Zulaessig (g : GebuehrenPruefungArt6) : Ergebnis :=
  if g.verlangteGebuehrCent == 0 then
    .ja
  else if g.verlangteGebuehrCent > g.kosten.gesamtCent || !g.onlineZahlungDiskriminierungsfrei then
    .nein
  else
    optionZuErgebnis g.grundsaetzeAbs2Erfuellt

/-- Art. 6 Abs. 4: Gesonderte strukturelle Pflicht öffentlicher Stellen, die Gebühren erheben,
    (beihilferechtskonforme) Anreizmaßnahmen für die Weiterverwendung zu nichtkommerziellen
    Zwecken wie der wissenschaftlichen Forschung sowie durch KMU und Start-ups zu ergreifen.
    Bei unentgeltlicher Bereitstellung (`verlangteGebuehrCent = 0`) ist die Pflicht nicht
    ausgelöst (`.ja`). -/
def anreizpflichtArt6Abs4Erfuellt (g : GebuehrenPruefungArt6) : Ergebnis :=
  if g.verlangteGebuehrCent == 0 then
    .ja
  else
    optionZuErgebnis g.anreizeFuerForschungUndKmu

/-! ## Entscheidungsfrist und Rechtsbehelf (Art. 9 Abs. 1–2) -/

/-- Regel-Entscheidungsfrist nach Art. 9 Abs. 1 UAbs. 1 in Monaten. -/
def regelFristArt9Monate : Nat := 2

/-- Maximale Verlängerung der Entscheidungsfrist nach Art. 9 Abs. 1 UAbs. 2 in Tagen. -/
def maxVerlaengerungArt9Tage : Nat := 30

/-- Verstrichene Verfahrensdauer seit Antragseingang in vollen Monaten plus zusätzlichen Tagen.
    Beispiel: `(2, 0)` = exakt zwei Monate; `(2, 30)` = exakt zwei Monate plus 30 Tage;
    `(2, 31)` = zwei Monate plus 31 Tage. -/
structure VerfahrensdauerMonateTage where
  volleMonate : Nat
  zusaetzlicheTage : Nat
deriving DecidableEq, Repr

/-- Liegt die Verfahrensdauer innerhalb der 2-Monats-Regelfrist (`< 2` Monate oder genau `2` Monate
    und `0` zusätzliche Tage)? -/
def innerhalbZweiMonate (d : VerfahrensdauerMonateTage) : Bool :=
  decide (d.volleMonate < regelFristArt9Monate ∨
          (d.volleMonate = regelFristArt9Monate ∧ d.zusaetzlicheTage = 0))

/-- Liegt die Verfahrensdauer innerhalb von 2 Monaten plus einer gewährten Verlängerung von
    `verlaengerungTage` Tagen (mit `verlaengerungTage ≤ 30`)? -/
def innerhalbVerlaengerterFrist (d : VerfahrensdauerMonateTage) (verlaengerungTage : Nat) : Bool :=
  decide (d.volleMonate < regelFristArt9Monate ∨
          (d.volleMonate = regelFristArt9Monate ∧ d.zusaetzlicheTage ≤ verlaengerungTage))

/-- Sachverhalt einer Fristprüfung nach Art. 9 Abs. 1. -/
structure FristPruefungArt9 where
  dauer : VerfahrensdauerMonateTage
  /-- Art. 9 Abs. 1 UAbs. 1 Vorbehalt („Sofern nicht gemäß dem nationalen Recht kürzeren Fristen
      festgelegt sind“): Gibt es eine kürzere nationale Frist, die ggf. bereits überschritten ist?
      `some true` = kürzere nationale Frist eingehalten oder existiert nicht; `some false` =
      kürzere nationale Frist verletzt; `none` = nationale Fristlage im Modell ungeklärt. -/
  kuerzereNationaleFristGewahrt : Option Bool
  /-- Hat die Stelle die Fristverlängerung nach Art. 9 Abs. 1 UAbs. 2 in Anspruch genommen? -/
  verlaengerungBeansprucht : Bool
  /-- Beanspruchte Gesamtverlängerungsdauer in Tagen (höchstens 30 Tage nach Art. 9 Abs. 1 UAbs. 2:
      „um bis zu 30 Tage“). -/
  beanspruchteVerlaengerungTage : Nat
  /-- Liegt ein „außergewöhnlich umfangreicher und komplexer Antrag“ vor (Art. 9 Abs. 1 UAbs. 2)? -/
  aussergewoehnlichUmfangreichUndKomplex : Option Bool
  /-- Wurden Gründe für die Verzögerung mitgeteilt? -/
  gruendeMitgeteilt : Bool
  /-- Erfolgte die Mitteilung „möglichst bald“ (unbestimmter Rechtsbegriff ohne starre
      Vorabfrist im Unterschied zu Art. 12 Abs. 3 DSGVO)? -/
  mitteilungMoeglichstBald : Option Bool
deriving DecidableEq, Repr

/-- Art. 9 Abs. 1: Prüft die Einhaltung der Entscheidungsfrist (2 Monate + Verlängerung um
    insgesamt bis zu 30 Tage bei außergewöhnlich umfangreichen und komplexen Anträgen). -/
def entscheidungsfristArt9Eingehalten (f : FristPruefungArt9) : Ergebnis :=
  match f.kuerzereNationaleFristGewahrt with
  | some false => .nein
  | natFrist =>
    let dgaFrist : Ergebnis :=
      if innerhalbZweiMonate f.dauer then
        .ja
      else if !f.verlaengerungBeansprucht || !f.gruendeMitgeteilt ||
              f.beanspruchteVerlaengerungTage > maxVerlaengerungArt9Tage ||
              !innerhalbVerlaengerterFrist f.dauer f.beanspruchteVerlaengerungTage then
        .nein
      else
        undErgebnis (optionZuErgebnis f.aussergewoehnlichUmfangreichUndKomplex)
          (optionZuErgebnis f.mitteilungMoeglichstBald)
    undErgebnis (optionZuErgebnis natFrist) dgaFrist

/-- Sachverhalt zur Prüfung des Rechtsbehelfsanspruchs nach Art. 9 Abs. 2. -/
structure RechtsbehelfPruefungArt9Abs2 where
  /-- Ist die natürliche oder juristische Person von der Entscheidung nach Art. 9 Abs. 1
      direkt betroffen? -/
  direktBetroffen : Bool
  /-- Besteht im Sitzmitgliedstaat der entscheidenden Stelle eine Überprüfungsmöglichkeit durch
      eine unparteiische Stelle mit entsprechender Sachkenntnis? -/
  unparteiischeSachkundigeStelleVorhanden : Bool
  /-- Sind die Entscheidungen dieser Überprüfungsstelle für die öffentliche/zuständige Stelle
      rechtlich bindend? -/
  entscheidungBindend : Bool
deriving DecidableEq, Repr

/-- Art. 9 Abs. 2: Besteht ein wirksamer Rechtsbehelfsanspruch im Einklang mit den unionsrechtlichen
    Mindestanforderungen (bindende Überprüfung durch unparteiische sachkundige Stelle)? -/
def rechtsbehelfArt9Abs2Konform (r : RechtsbehelfPruefungArt9Abs2) : Ergebnis :=
  if !r.direktBetroffen then
    .nein
  else if r.unparteiischeSachkundigeStelleVorhanden && r.entscheidungBindend then
    .ja
  else
    .nein

/-! ## Sätze, Grenzwertbeweise und DSGVO-Brücke -/

/-- Art. 38: Beidseitiger Stichtagsbeweis zum Geltungsbeginn am 24. September 2023 (`<`, `=`, `>`). -/
theorem art38_geltungsbeginn_grenzen :
    dgaZeitlichAnwendbar 20230923 = false ∧
    dgaZeitlichAnwendbar 20230924 = true ∧
    dgaZeitlichAnwendbar 20230925 = true := by
  decide

/-- Art. 38 allgemein: Für jedes Datum vor dem 24. September 2023 gilt der DGA nicht, ab dem
    24. September 2023 gilt er. -/
theorem art38_zeitlich_charakterisierung (d : DatumZahl) :
    (d < geltungsbeginnDGA → dgaZeitlichAnwendbar d = false) ∧
    (d ≥ geltungsbeginnDGA → dgaZeitlichAnwendbar d = true) := by
  constructor <;> intro h
  · exact decide_eq_false (Nat.not_le.mpr h)
  · exact decide_eq_true h

/-- Brücke zu `EuLawLean.DSGVO` (Art. 1 Abs. 3 Satz 4): Ist die DSGVO anwendbar und besteht keine
    eigenständige DSGVO-Rechtsgrundlage, scheitert die Verarbeitung zwingend an Art. 1 Abs. 3,
    da der DGA selbst keine Rechtsgrundlage schafft. -/
theorem art1_3_keine_rechtsgrundlage_bei_dsgvo_anwendbarkeit
    (f : DatenschutzVerhaeltnisFall)
    (hDsgvo : DSGVO.dsgvoAnwendbar f.stichtag f.dsgvoSachlich f.dsgvoRaeumlich = .ja)
    (hKeineRg : f.eigenstaendigeDsgvoRechtsgrundlage = some false) :
    verarbeitungMitDsgvoRechtsgrundlageArt1Abs3 f = .nein := by
  simp [verarbeitungMitDsgvoRechtsgrundlageArt1Abs3, hDsgvo, hKeineRg, optionZuErgebnis]

/-- Brücke zu `EuLawLean.DSGVO` (Art. 1 Abs. 3 Satz 3): Bei jedem Normkonflikt zwischen DGA und
    anwendbarer DSGVO geht das Datenschutzrecht vor. -/
theorem art1_3_konflikt_dsgvo_vorrang
    (f : DatenschutzVerhaeltnisFall)
    (hDsgvo : DSGVO.dsgvoAnwendbar f.stichtag f.dsgvoSachlich f.dsgvoRaeumlich = .ja)
    (hKonflikt : f.konfliktZwischenDgaUndDatenschutz = some true) :
    normVorrangBeiKonfliktArt1Abs3 f = .datenschutzrechtGehtVor := by
  simp [normVorrangBeiKonfliktArt1Abs3, hDsgvo, hKonflikt]

/-- Brücke zu `EuLawLean.DSGVO` (Art. 1 Abs. 3 i. V. m. ErwG 8): Bei wirksam anonymisierten,
    nicht-personenbezogenen Daten (`personenbezogen = .nein`) ist die DSGVO unanwendbar, sodass
    weder ein DSGVO-Konflikt noch die DSGVO-Rechtsgrundlagensperre greift. -/
theorem art1_3_anonymisierte_daten_kein_dsgvo_hindernis
    (f : DatenschutzVerhaeltnisFall)
    (hAnonym : f.dsgvoSachlich.personenbezogen = .nein) :
    normVorrangBeiKonfliktArt1Abs3 f = .keinDatenschutzKonflikt ∧
    verarbeitungMitDsgvoRechtsgrundlageArt1Abs3 f = .ja := by
  have hSach : DSGVO.sachlichAnwendbar f.dsgvoSachlich = .nein := by
    unfold DSGVO.sachlichAnwendbar
    by_cases h1 : (f.dsgvoSachlich.verarbeitungsart == .sonstigNichtAutomatisiert ||
        f.dsgvoSachlich.sonstigeAusnahmeArt2) = true
    · simp [h1]
    · simp [h1, hAnonym, DSGVO.undErgebnis]
  have hDsgvo : DSGVO.dsgvoAnwendbar f.stichtag f.dsgvoSachlich f.dsgvoRaeumlich = .nein := by
    unfold DSGVO.dsgvoAnwendbar
    by_cases hT : DSGVO.zeitlichAnwendbar f.stichtag = true
    · simp [hT, hSach, DSGVO.undErgebnis]
    · simp [hT]
  simp [normVorrangBeiKonfliktArt1Abs3, verarbeitungMitDsgvoRechtsgrundlageArt1Abs3, hDsgvo]

/-- Art. 3 Abs. 2 Buchst. a–c: Öffentliche Unternehmen, Kultur- und Bildungseinrichtungen sowie
    öffentlich-rechtliche Rundfunkanstalten (oder andere Stellen) **soweit die Daten der
    Wahrnehmung eines öffentlichen Sendeauftrags dienen** sind von Kapitel II ausgenommen. -/
theorem art3_2_ausgenommene_stellen (f : KapitelIIAnwendungsfall)
    (h : f.stelle = .oeffentlichesUnternehmen ∨
         (f.stelle = .oeffentlichRechtlicherRundfunk ∧ f.dientOeffentlichemSendeauftrag = true) ∨
         f.stelle = .kulturOderBildungseinrichtung) :
    kapitelIIAnwendbar f = .nein := by
  unfold kapitelIIAnwendbar
  rcases h with h | ⟨hSt, hSend⟩ | h
  · simp [h]
  · simp [hSt, hSend]
  · simp [h]

/-- Art. 3 Abs. 2 Buchst. b: Die Rundfunk-Bereichsausnahme greift nur für Daten, die „der
    Wahrnehmung eines öffentlichen Sendeauftrags dienen“ (`dientOeffentlichemSendeauftrag = true`);
    Daten einer öffentlich-rechtlichen Rundfunkanstalt außerhalb des öffentlichen Sendeauftrags
    sind nicht allein wegen der Stelleneigenschaft ausgenommen. -/
theorem art3_2_b_rundfunk_nur_bei_sendeauftrag :
    let rundfunkMitSendeauftrag : KapitelIIAnwendungsfall := {
      stichtag := 20240101
      stelle := .oeffentlichRechtlicherRundfunk
      dientOeffentlichemSendeauftrag := true
      schutzgrund := .geschaeftlicheGeheimhaltung
      inAnwendungsbereichOpenDataRL := none
      schutzSicherheitOderVerteidigung := false
      imOeffentlichenAuftrag := some true
      austauschZwischenOeffentlichenStellenImAuftrag := false
    }
    let rundfunkOhneSendeauftrag : KapitelIIAnwendungsfall := {
      rundfunkMitSendeauftrag with dientOeffentlichemSendeauftrag := false
    }
    kapitelIIAnwendbar rundfunkMitSendeauftrag = .nein ∧
    kapitelIIAnwendbar rundfunkOhneSendeauftrag = .ja := by
  decide

/-- Art. 3 Abs. 2 Buchst. d & Art. 1 Abs. 5: Daten der öffentlichen Sicherheit, Landesverteidigung
    oder nationalen Sicherheit unterfallen nicht Kapitel II. -/
theorem art3_2_d_nationale_sicherheit_ausgenommen (f : KapitelIIAnwendungsfall)
    (h : f.schutzSicherheitOderVerteidigung = true) :
    kapitelIIAnwendbar f = .nein := by
  unfold kapitelIIAnwendbar
  by_cases h1 : dgaZeitlichAnwendbar f.stichtag = true
  · cases f.stelle <;> simp [h1, h]
  · simp [h1]

/-- Art. 3 Abs. 1 Buchst. d: Personenbezogene Daten, die bereits in den Anwendungsbereich der
    Open-Data-Richtlinie (EU) 2019/1024 fallen, unterfallen nicht Kapitel II DGA. -/
theorem art3_1_d_abgrenzung_open_data_rl (f : KapitelIIAnwendungsfall)
    (hSchutz : f.schutzgrund = .personenbezogeneDaten)
    (hOpen : f.inAnwendungsbereichOpenDataRL = some true) :
    kapitelIIAnwendbar f = .nein := by
  unfold kapitelIIAnwendbar
  by_cases h1 : dgaZeitlichAnwendbar f.stichtag = true
  · cases f.stelle <;>
    by_cases h3 : (f.dientOeffentlichemSendeauftrag || f.schutzSicherheitOderVerteidigung ||
        f.austauschZwischenOeffentlichenStellenImAuftrag) = true <;>
      simp [h1, h3, hSchutz, hOpen, undErgebnis]
  · simp [h1]

/-- Art. 2 Nr. 2: Der reine Datenaustausch zwischen öffentlichen Stellen ausschließlich zur
    Erfüllung ihres öffentlichen Auftrags ist keine Weiterverwendung nach Kapitel II. -/
theorem art2_2_behoerdenaustausch_ausgenommen (f : KapitelIIAnwendungsfall)
    (h : f.austauschZwischenOeffentlichenStellenImAuftrag = true) :
    kapitelIIAnwendbar f = .nein := by
  unfold kapitelIIAnwendbar
  by_cases h1 : dgaZeitlichAnwendbar f.stichtag = true
  · cases f.stelle <;> simp [h1, h]
  · simp [h1]

/-- Art. 4 Abs. 4: Beidseitiger Grenzwertbeweis zur 12-Monats-Höchstdauer (`< 12`, `= 12`, `> 12`). -/
theorem art4_4_zwoelf_monate_grenze (f : AusschliesslichkeitsFall)
    (hInt : f.erforderlichAllgemeinesInteresse = some true)
    (hTrans : f.transparenzGleichbehandlungNichtdiskriminierung = some true)
    (hPub : f.imInternetVeroeffentlichtMitBegruendung = some true)
    (hVertrag : f.vertragsdauerGleichRechtsdauer = true) :
    (f.dauerRechtMonate ≤ 12 → ausnahmeArt4Abs2Bis5Erfuellt f = .ja) ∧
    (f.dauerRechtMonate > 12 → ausnahmeArt4Abs2Bis5Erfuellt f = .nein) := by
  constructor <;> intro h
  · have hNotGt : ¬ (f.dauerRechtMonate > maxAusschliesslichkeitMonate) := by
      unfold maxAusschliesslichkeitMonate; omega
    simp [ausnahmeArt4Abs2Bis5Erfuellt, hNotGt, hVertrag, hInt, hTrans, hPub,
          optionZuErgebnis, undErgebnis]
  · have hGt : f.dauerRechtMonate > maxAusschliesslichkeitMonate := by
      unfold maxAusschliesslichkeitMonate; omega
    simp [ausnahmeArt4Abs2Bis5Erfuellt, hGt]

/-- Art. 4 Abs. 4 konkret an den Eckpunkten `11`, `12` und `13` Monate (unter beiden Altvertrags-Lesarten). -/
theorem art4_4_konkrete_grenzwerte (lesart : LesartAltvertragArt4Abs2Bis3) :
    let basis : AusschliesslichkeitsFall := {
      stichtag := 20240115
      abschlussdatum := 20240101
      vertragsende := 20250101
      bewirktAusschliesslichkeit := true
      erforderlichAllgemeinesInteresse := some true
      transparenzGleichbehandlungNichtdiskriminierung := some true
      dauerRechtMonate := 12
      vertragsdauerGleichRechtsdauer := true
      imInternetVeroeffentlichtMitBegruendung := some true
    }
    ausschliesslichkeitArt4Zulaessig lesart { basis with dauerRechtMonate := 11 } = .ja ∧
    ausschliesslichkeitArt4Zulaessig lesart { basis with dauerRechtMonate := 12 } = .ja ∧
    ausschliesslichkeitArt4Zulaessig lesart { basis with dauerRechtMonate := 13 } = .nein := by
  cases lesart <;> decide

/-- Art. 4 Abs. 6: Beidseitiger Grenzwertbeweis zur 30-Monats-Übergangsfrist
    (Abschluss vor dem `20220623`, Nichterfüllung von Abs. 2–3 `some false` und Beendigung
    spätestens zum `20241224`); erfüllt die Altvereinbarung Abs. 2–3 (`some true`), greift
    Art. 4 Abs. 6 nicht (`.nein`). -/
theorem art4_6_uebergangsfrist_grenzen :
    uebergangsfristArt4Abs6Aktiv 20241223 20220622 20260101 (some false) = .ja ∧
    uebergangsfristArt4Abs6Aktiv 20241224 20220622 20260101 (some false) = .nein ∧
    uebergangsfristArt4Abs6Aktiv 20241225 20220622 20260101 (some false) = .nein ∧
    uebergangsfristArt4Abs6Aktiv 20230924 20220623 20260101 (some false) = .nein ∧
    uebergangsfristArt4Abs6Aktiv 20241223 20220622 20260101 (some true) = .nein ∧
    uebergangsfristArt4Abs6Aktiv 20241223 20220622 20260101 none = .offen := by
  decide

/-- **Systembruch / Übergangslücke Art. 4 Abs. 6 i. V. m. Art. 38:**
    Eine die Ausnahmevoraussetzungen (Abs. 2–3) nicht erfüllende Ausschließlichkeitsvereinbarung,
    die einen Tag *vor* Inkrafttreten (`20220622`) geschlossen wurde, bleibt am Geltungsbeginn
    (`20230924`) und bis zum `20241223` zulässig. Eine inhaltsgleiche Vereinbarung, die am Tag
    des Inkrafttretens (`20220623`) oder danach vor dem Geltungsbeginn (`< 20230924`) geschlossen
    wurde, verliert hingegen ab dem `20230924` unter jeder Lesart übergangslos jede Grundlage
    (`.nein`). -/
theorem art4_6_luecke_zwischen_inkrafttreten_und_geltungsbeginn
    (lesart : LesartAltvertragArt4Abs2Bis3) (d : DatumZahl)
    (hFenster : inkrafttretenDGA ≤ d ∧ d < geltungsbeginnDGA) :
    let altVorInkrafttreten : AusschliesslichkeitsFall := {
      stichtag := geltungsbeginnDGA
      abschlussdatum := 20220622
      vertragsende := 20260101
      bewirktAusschliesslichkeit := true
      erforderlichAllgemeinesInteresse := some false
      transparenzGleichbehandlungNichtdiskriminierung := some false
      dauerRechtMonate := 36
      vertragsdauerGleichRechtsdauer := true
      imInternetVeroeffentlichtMitBegruendung := some false
    }
    let imZwischenfenster : AusschliesslichkeitsFall := {
      altVorInkrafttreten with abschlussdatum := d
    }
    ausschliesslichkeitArt4Zulaessig lesart altVorInkrafttreten = .ja ∧
    ausschliesslichkeitArt4Zulaessig lesart imZwischenfenster = .nein := by
  have hNotLt : ¬ (d < inkrafttretenDGA) := Nat.not_lt.mpr hFenster.1
  constructor
  · cases lesart <;> decide
  · simp [ausschliesslichkeitArt4Zulaessig, dgaZeitlichAnwendbar, geltungsbeginnDGA,
          uebergangsfristArt4Abs6Aktiv, hNotLt, ausnahmeArt4Abs2Bis5Erfuellt,
          maxAusschliesslichkeitMonate]

/-- **Regelungslücke Art. 4 Abs. 6 für Abs.-2/3-konforme Altverträge mit > 12 Monaten Laufzeit:**
    Art. 4 Abs. 6 erfasst tatbestandlich nur Altvereinbarungen vor dem `20220623`, die „die in den
    Absätzen 2 und 3 festgelegten Bedingungen **nicht** erfüllen“. Für einen vor dem `20220623`
    geschlossenen Altvertrag, der Abs. 2 und 3 **erfüllt**, aber eine 12 Monate überschreitende
    Dauer (hier 36 Monate, Laufzeit bis `20260101`) hat, greift Art. 4 Abs. 6 nicht (`.nein`),
    und die beiden Auslegungslesarten divergieren diametral:
    * Unter `abs4KappungAbGeltungsbeginn` wird der Abs.-2/3-konforme Altvertrag bereits am
      Geltungsbeginn (`20230924`) unzulässig (`.nein`), während ein inhaltsgleicher
      Abs.-2/3-**widriger** Altvertrag über Art. 4 Abs. 6 bis `20241223` geschützt bleibt (`.ja`).
    * Unter `abs6UmkehrschlussBestandsschutz` besteht der Abs.-2/3-konforme Altvertrag unberührt
      fort (`.ja`) — sogar über das Abs.-6-Enddatum `20241224` hinaus (hier am `20250101`),
      während der Abs.-2/3-widrige Altvertrag zum `20241224` zwingend endet (`.nein`). -/
theorem art4_6_altvertrag_abs2_3_ueber_12_monate_divergenz :
    let altAbs23AmGeltungsbeginn : AusschliesslichkeitsFall := {
      stichtag := geltungsbeginnDGA
      abschlussdatum := 20220622
      vertragsende := 20260101
      bewirktAusschliesslichkeit := true
      erforderlichAllgemeinesInteresse := some true
      transparenzGleichbehandlungNichtdiskriminierung := some true
      dauerRechtMonate := 36
      vertragsdauerGleichRechtsdauer := true
      imInternetVeroeffentlichtMitBegruendung := some true
    }
    let altAbs23Nach2024 : AusschliesslichkeitsFall := {
      altAbs23AmGeltungsbeginn with stichtag := 20250101
    }
    let altOhneAbs23AmGeltungsbeginn : AusschliesslichkeitsFall := {
      altAbs23AmGeltungsbeginn with
        erforderlichAllgemeinesInteresse := some false
        transparenzGleichbehandlungNichtdiskriminierung := some false
    }
    let altOhneAbs23Nach2024 : AusschliesslichkeitsFall := {
      altOhneAbs23AmGeltungsbeginn with stichtag := 20250101
    }
    uebergangsfristArt4Abs6Aktiv geltungsbeginnDGA 20220622 20260101
      (bedingungenArt4Abs2Und3 altAbs23AmGeltungsbeginn) = .nein ∧
    ausschliesslichkeitArt4Zulaessig .abs4KappungAbGeltungsbeginn altAbs23AmGeltungsbeginn = .nein ∧
    ausschliesslichkeitArt4Zulaessig .abs4KappungAbGeltungsbeginn altOhneAbs23AmGeltungsbeginn = .ja ∧
    ausschliesslichkeitArt4Zulaessig .abs6UmkehrschlussBestandsschutz altAbs23AmGeltungsbeginn = .ja ∧
    ausschliesslichkeitArt4Zulaessig .abs4KappungAbGeltungsbeginn altAbs23Nach2024 = .nein ∧
    ausschliesslichkeitArt4Zulaessig .abs6UmkehrschlussBestandsschutz altAbs23Nach2024 = .ja ∧
    ausschliesslichkeitArt4Zulaessig .abs6UmkehrschlussBestandsschutz altOhneAbs23Nach2024 = .nein := by
  decide

/-- Art. 5 Abs. 5 & Abs. 7: Verstöße gegen das Re-Identifizierungsverbot oder die Berufung einer
    öffentlichen Stelle auf das Datenbankherstellerrecht nach Art. 7 Abs. 1 RL 96/9/EG machen
    Weiterverwendungsbedingungen stets unzulässig (`.nein`). -/
theorem art5_zwingende_verbote (b : WeiterverwendungsBedingungenArt5)
    (h : b.reIdentifizierungsverbotEingehalten = false ∨
         b.beruftSichAufDatenbankherstellerrecht = true) :
    weiterverwendungsBedingungenArt5Konform b = .nein := by
  unfold weiterverwendungsBedingungenArt5Konform
  rcases h with h | h <;> simp [h]

/-- Art. 6 Abs. 5: Beidseitiger Grenzwertbeweis zur Gebühren-Kostenobergrenze (`<`, `=`, `>`),
    unabhängig von der gesonderten strukturellen Anreizpflicht nach Art. 6 Abs. 4. -/
theorem art6_5_kostenobergrenze_beidseitig (g : GebuehrenPruefungArt6)
    (hGrund : g.grundsaetzeAbs2Erfuellt = some true)
    (hZahl : g.onlineZahlungDiskriminierungsfrei = true) :
    (g.verlangteGebuehrCent ≤ g.kosten.gesamtCent → gebuehrArt6Zulaessig g = .ja) ∧
    (g.verlangteGebuehrCent > g.kosten.gesamtCent → gebuehrArt6Zulaessig g = .nein) := by
  constructor <;> intro h
  · unfold gebuehrArt6Zulaessig
    by_cases h0 : g.verlangteGebuehrCent = 0
    · simp [h0]
    · have hNotGt : ¬ (g.verlangteGebuehrCent > g.kosten.gesamtCent) := by omega
      simp [h0, hNotGt, hZahl, hGrund, optionZuErgebnis]
  · unfold gebuehrArt6Zulaessig
    have hNe0 : g.verlangteGebuehrCent ≠ 0 := by omega
    simp [hNe0, h]

/-- Art. 6 Abs. 4 vs. Abs. 1–3, 5: Fehlende allgemeine Anreizmaßnahmen für Forschung, KMU und
    Start-ups (`anreizeFuerForschungUndKmu = some false`) verletzen die gesonderte strukturelle
    Pflicht nach Art. 6 Abs. 4 (`.nein`), machen aber eine im Übrigen kostenorientierte
    Einzelgebühr nicht unwirksam (`gebuehrArt6Zulaessig = .ja`). -/
theorem art6_4_anreizpflicht_trennt_von_einzelgebuehr :
    let g : GebuehrenPruefungArt6 := {
      verlangteGebuehrCent := 5000
      kosten := ⟨1000, 0, 2500, 1500, 0, 0⟩
      grundsaetzeAbs2Erfuellt := some true
      onlineZahlungDiskriminierungsfrei := true
      anreizeFuerForschungUndKmu := some false
    }
    gebuehrArt6Zulaessig g = .ja ∧
    anreizpflichtArt6Abs4Erfuellt g = .nein ∧
    anreizpflichtArt6Abs4Erfuellt { g with verlangteGebuehrCent := 0 } = .ja := by
  decide

/-- Art. 6 Abs. 1 & 5 konkret: Unentgeltlichkeit (`0`), unterhalb, exakt an der Kostengrenze und
    1 Cent darüber. -/
theorem art6_5_konkrete_grenzwerte :
    let k : ZulaessigeKostenArt6Abs5 := ⟨1000, 0, 2500, 1500, 0, 0⟩
    let basis : GebuehrenPruefungArt6 := {
      verlangteGebuehrCent := 0
      kosten := k
      grundsaetzeAbs2Erfuellt := some true
      onlineZahlungDiskriminierungsfrei := true
      anreizeFuerForschungUndKmu := some true
    }
    gebuehrArt6Zulaessig { basis with verlangteGebuehrCent := 0 } = .ja ∧
    gebuehrArt6Zulaessig { basis with verlangteGebuehrCent := 4999 } = .ja ∧
    gebuehrArt6Zulaessig { basis with verlangteGebuehrCent := 5000 } = .ja ∧
    gebuehrArt6Zulaessig { basis with verlangteGebuehrCent := 5001 } = .nein := by
  decide

/-- Art. 9 Abs. 1: Beidseitige Grenzwerte der 2-Monats-Regelfrist und der Verlängerung um
    insgesamt bis zu 30 Tage (`<`, `=`, `>`). -/
theorem art9_1_frist_und_verlaengerung_grenzen :
    let basisOhneVerl : FristPruefungArt9 := {
      dauer := ⟨2, 0⟩
      kuerzereNationaleFristGewahrt := some true
      verlaengerungBeansprucht := false
      beanspruchteVerlaengerungTage := 0
      aussergewoehnlichUmfangreichUndKomplex := none
      gruendeMitgeteilt := false
      mitteilungMoeglichstBald := none
    }
    let basisMitVerl : FristPruefungArt9 := {
      dauer := ⟨2, 30⟩
      kuerzereNationaleFristGewahrt := some true
      verlaengerungBeansprucht := true
      beanspruchteVerlaengerungTage := 30
      aussergewoehnlichUmfangreichUndKomplex := some true
      gruendeMitgeteilt := true
      mitteilungMoeglichstBald := some true
    }
    entscheidungsfristArt9Eingehalten { basisOhneVerl with dauer := ⟨1, 29⟩ } = .ja ∧
    entscheidungsfristArt9Eingehalten { basisOhneVerl with dauer := ⟨2, 0⟩ } = .ja ∧
    entscheidungsfristArt9Eingehalten { basisOhneVerl with dauer := ⟨2, 1⟩ } = .nein ∧
    entscheidungsfristArt9Eingehalten { basisMitVerl with dauer := ⟨2, 29⟩ } = .ja ∧
    entscheidungsfristArt9Eingehalten { basisMitVerl with dauer := ⟨2, 30⟩ } = .ja ∧
    entscheidungsfristArt9Eingehalten { basisMitVerl with dauer := ⟨2, 31⟩ } = .nein ∧
    entscheidungsfristArt9Eingehalten { basisMitVerl with
      beanspruchteVerlaengerungTage := 31, dauer := ⟨2, 30⟩ } = .nein := by
  decide

/-- **Kontrast zu `EuLawLean.DSGVO` (Art. 9 Abs. 1 UAbs. 2 DGA vs. Art. 12 Abs. 3 Satz 3 DSGVO):**
    Während Art. 12 Abs. 3 DSGVO eine harte 1-Monats-Vorabfrist für die Verlängerungsmitteilung
    setzt (eine Mitteilung im 2. Monat führt zwingend zu `.nein`), verlangt Art. 9 Abs. 1 UAbs. 2
    DGA lediglich eine Mitteilung „möglichst bald“ ohne starren Kalendermonat (bei offener
    Bewertung von „möglichst bald“ ergibt sich `.offen`, nicht automatisch `.nein`). -/
theorem kontrast_art9_1_dga_vs_art12_3_dsgvo_verlaengerungsmitteilung :
    let dsgvoFall : DSGVO.FristfallArt12 := {
      antwortImMonat := 2
      verlaengerungBeansprucht := true
      komplexitaetUndAnzahlErforderlich := .ja
      verlaengerungMitGruendenUnterrichtet := true
      unterrichtungImMonat := 2
      unverzueglich := .ja
    }
    let dgaFall : FristPruefungArt9 := {
      dauer := ⟨2, 15⟩
      kuerzereNationaleFristGewahrt := some true
      verlaengerungBeansprucht := true
      beanspruchteVerlaengerungTage := 30
      aussergewoehnlichUmfangreichUndKomplex := some true
      gruendeMitgeteilt := true
      mitteilungMoeglichstBald := none
    }
    DSGVO.art12FristEingehalten dsgvoFall = .nein ∧
    entscheidungsfristArt9Eingehalten dgaFall = .offen := by
  decide

/-- Art. 9 Abs. 2: Eine unverbindliche Empfehlung genügt dem Rechtsbehelfsanspruch nicht (`.nein`),
    während die bindende Überprüfung durch eine unparteiische sachkundige Stelle ihn erfüllt (`.ja`). -/
theorem art9_2_rechtsbehelf_bindende_entscheidung :
    rechtsbehelfArt9Abs2Konform ⟨true, true, true⟩ = .ja ∧
    rechtsbehelfArt9Abs2Konform ⟨true, true, false⟩ = .nein ∧
    rechtsbehelfArt9Abs2Konform ⟨false, true, true⟩ = .nein := by
  decide

/-! ## Gegenproben (Nicht-Leerheit) -/

theorem gegenprobe_kapitelII_positiv_und_offen :
    let positiv : KapitelIIAnwendungsfall := {
      stichtag := 20240101
      stelle := .oeffentlicheStelle
      dientOeffentlichemSendeauftrag := false
      schutzgrund := .geschaeftlicheGeheimhaltung
      inAnwendungsbereichOpenDataRL := none
      schutzSicherheitOderVerteidigung := false
      imOeffentlichenAuftrag := some true
      austauschZwischenOeffentlichenStellenImAuftrag := false
    }
    let offenAuftrag : KapitelIIAnwendungsfall := { positiv with imOeffentlichenAuftrag := none }
    let offenOpenData : KapitelIIAnwendungsfall := {
      positiv with
        schutzgrund := .personenbezogeneDaten
        inAnwendungsbereichOpenDataRL := none
    }
    kapitelIIAnwendbar positiv = .ja ∧
    kapitelIIAnwendbar offenAuftrag = .offen ∧
    kapitelIIAnwendbar offenOpenData = .offen := by
  decide

end EuLawLean.DGA
