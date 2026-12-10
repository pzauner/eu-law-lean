import EuLawLean.ePrivacy.GeltungUndVertraulichkeit
import EuLawLean.DSGVO.FristenUndAuskunft
import EuLawLean.DSGVO.HaftungUndBussgeld

/-!
# ePrivacy-Richtlinie: Datensicherheit, Meldepflicht, Verkehrs-, Standort- und Verzeichnisdaten (Art. 4, 6–12 RL 2002/58/EG)

Fassung: Konsolidierte Fassung vom 19. 12. 2009 (`02002L0058-20091219`, Stand `002.007`) der
Richtlinie 2002/58/EG; ergänzend Erstfassung ABl. L 201 vom 31. 7. 2002 (`32002L0058`)
ausschließlich für Erwägungsgründe (ErwG 20, 26, 27, 33, 34, 35, 36, 37, 38).
Querverweise zur DSGVO stützen sich auf `02016R0679-20160504` (`EuLawLean.DSGVO.FristenUndAuskunft`
und `EuLawLean.DSGVO.HaftungUndBussgeld`).

Quellen- und Sprachhinweise (streng anhand `02002L0058-20091219`):
* **Sprachfassungsabweichung (`S`) in Art. 4 Abs. 3 UAbs. 3 Satz 2:**
  Die deutsche Fassung verlangt für die Befreiung von der Teilnehmerbenachrichtigung: „Diese
  technischen Schutzmaßnahmen **verschlüsseln** die Daten für alle Personen, die nicht befugt sind,
  Zugang zu den Daten zu haben.“ Die englische Fassung formuliert hingegen technologieneutral
  „render the data **unintelligible** to any person who is not authorised to access it“ (analog zu
  Art. 34 Abs. 3 Buchst. a DSGVO: „unzugänglich gemacht werden, etwa durch Verschlüsselung“).
  Das Modell bildet beide Auslegungen explizit über `LesartArt4Abs3Schutzmassnahme` ab.
* **Strukturelle Verschärfung gegenüber DSGVO Art. 33–34 (Art. 95 DSGVO *lex specialis*):**
  1. **Keine Risikoschwelle bei Behördenmeldung (Art. 4 Abs. 3 UAbs. 1 vs. Art. 33 Abs. 1 DSGVO):**
     Telekommunikationsbetreiber müssen *jede* Verletzung des Schutzes personenbezogener Daten
     unverzüglich an die nationale Behörde melden — anders als nach Art. 33 Abs. 1 DSGVO gibt es
     keine Ausnahme für Verletzungen, die voraussichtlich nicht zu einem Risiko führen.
  2. **Fristen-Spannung (24 h nach VO (EU) Nr. 611/2013 vs. 72 h nach Art. 33 Abs. 1 DSGVO):**
     Art. 4 Abs. 3 nennt „unverzüglich“; die auf Art. 4 Abs. 5 gestützte Durchführungsverordnung
     (EU) Nr. 611/2013 (externe Norm, Art. 2 Abs. 2) konkretisiert dies auf **24 Stunden**,
     während Art. 33 Abs. 1 DSGVO **72 Stunden** vorsieht.
  3. **Niedrigere Schwelle und engere Ausnahmen bei Betroffenenbenachrichtigung (Art. 4 Abs. 3
     UAbs. 2–3 vs. Art. 34 Abs. 1 und 3 DSGVO):** Art. 4 Abs. 3 UAbs. 2 greift bereits bei
     wahrscheinlicher Beeinträchtigung personenbezogener Daten oder der Privatsphäre (nicht erst
     bei „hohem Risiko“), verlangt für die Ausnahme einen Nachweis „zur Zufriedenheit der
     zuständigen Behörde“ und kennt keine Entsprechung zu Art. 34 Abs. 3 Buchst. b (nachträgliche
     Risikobeseitigung) oder Buchst. c (unverhältnismäßiger Aufwand → öffentliche Bekanntmachung).
* **Bußgeldkopplung (Cross-Act zu `EuLawLean.DSGVO.HaftungUndBussgeld`):**
  Verstöße gegen Art. 33–34 DSGVO unterliegen dem einheitlichen Bußgeldrahmen der DSGVO-Stufe 1
  (Art. 83 Abs. 4 Buchst. a: 10 Mio. EUR oder 2 % weltweiter Jahresumsatz), während Verstöße gegen
  die spezielleren Pflichten des Art. 4 Abs. 3 ePrivacy-RL den mitgliedstaatlichen Sanktionen nach
  Art. 15a ohne unionsrechtliche Höchstgrenze unterliegen.

Modelliert:
* **Art. 4 Abs. 1–5:** Sicherheitsmaßnahmen (inkl. drei zwingender Mindestziele nach Abs. 1a),
  Unterrichtung bei besonderem Netzsicherheitsrisiko (Abs. 2), Behörden- und
  Teilnehmerbenachrichtigung bei Datenschutzverletzungen samt Mindestinhalten, behördlicher
  Anordnungsbefugnis, Verzeichnispflicht (Abs. 4 UAbs. 2) sowie Cross-Act-Vergleich mit Art. 33, 34
  und Art. 83 Abs. 4 Buchst. a DSGVO.
* **Art. 6 Abs. 1–6:** Verkehrsdaten — Löschungs- und Anonymisierungspflicht nach
  Übertragungsabschluss (Abs. 1), Ausnahme für Gebührenabrechnung und Zusammenschaltung bis zum
  Fristablauf (Abs. 2), Vermarktung und Dienste mit Zusatznutzen nur mit vorheriger Information
  (Abs. 4) und jederzeit widerruflicher Einwilligung (Abs. 3), Personenkreisbeschränkung (Abs. 5)
  und Unberührtheit von Streitbeilegungsgremien (Abs. 6).
* **Art. 7 Abs. 1:** Unbedingtes Recht der Teilnehmer auf Rechnungen ohne Einzelgebührennachweis.
* **Art. 8 Abs. 1–6 & Art. 10:** Rufnummernanzeige des Anrufers (CLI) und Angerufenen (COLI),
  Unterdrückungs- und Abweisungsrechte, Drittland-Richtungsasymmetrie (Abs. 5) sowie die beiden
  Durchbrechungen nach Art. 10 Buchst. a (Fangschaltung bei böswilligen/belästigenden Anrufen) und
  Buchst. b (Notrufdienste: Aufhebung von CLI-Unterdrückung und Standortdaten-Sperre).
* **Art. 9 Abs. 1–3:** Andere Standortdaten als Verkehrsdaten (nur anonymisiert oder mit
  informierter, jederzeit widerruflicher Einwilligung für Dienste mit Zusatznutzen; zwingende
  einfache und gebührenfreie zeitweise Untersagung pro Verbindung oder Nachricht nach Abs. 2;
  Auftrags- und Maßbeschränkung nach Abs. 3; Notrufdurchbrechung nach Art. 10 Buchst. b).
* **Art. 11:** Einfaches und gebührenfreies Abstellen fremdveranlasster automatischer
  Anrufweiterschaltung.
* **Art. 12 Abs. 1–4:** Öffentliche Teilnehmerverzeichnisse — kostenlose Vorabinformation inkl.
  Suchfunktionen (Umkehrsuche, ErwG 38), kostenloses Bestimmungs-, Prüf-, Berichtigungs- und
  Löschungsrecht für natürliche Personen, mitgliedstaatliche Option zusätzlicher Einwilligung
  (Abs. 3) sowie Schutzasymmetrie gegenüber juristischen Personen (Abs. 4).

Lesarten:
* `LesartArt4Abs3Schutzmassnahme`: `.deWortlautVerschluesselung` (DE „verschlüsseln“) vs.
  `.enUnverstaendlichMachen` (EN „render the data unintelligible“, wie Art. 34 Abs. 3 Buchst. a DSGVO).

Nicht modelliert:
* Einzelne technische Spezifikationen der Durchführungsverordnung (EU) Nr. 611/2013 jenseits der
  24-Stunden-Meldefrist sowie nationale Umsetzungsvorschriften zum Ausgleich zwischen
  Einzelgebührennachweis und Vertraulichkeit (Art. 7 Abs. 2).
* Technische Durchführbarkeit bei analogen Vermittlungsstellen nach der gestrichenen Erstfassung
  des Art. 3 Abs. 2–3 (`32002L0058`; in `02002L0058-20091219` durch RL 2009/136/EG aufgehoben).
-/

namespace EuLawLean.ePrivacy

open EuLawLean

/-! ## Wörtliche Zitate (`02002L0058-20091219`, `32002L0058`, `02016R0679-20160504`) -/

def art4_1 : Zitat := zitat "02002L0058-20091219" "Art. 4 Abs. 1"
  "Der Betreiber eines öffentlich zugänglichen elektronischen Kommunikationsdienstes muss \
  geeignete technische und organisatorische Maßnahmen ergreifen, um die Sicherheit seiner Dienste \
  zu gewährleisten; die Netzsicherheit ist hierbei erforderlichenfalls zusammen mit dem Betreiber \
  des öffentlichen Kommunikationsnetzes zu gewährleisten. Diese Maßnahmen müssen unter \
  Berücksichtigung des Standes der Technik und der Kosten ihrer Durchführung ein Sicherheitsniveau \
  gewährleisten, das angesichts des bestehenden Risikos angemessen ist."

def art4_1a : Zitat := zitat "02002L0058-20091219" "Art. 4 Abs. 1a"
  "Unbeschadet der Richtlinie 95/46/EG ist durch die in Absatz 1 genannten Maßnahmen zumindest \
  Folgendes zu erreichen: — Sicherstellung, dass nur ermächtigte Personen für rechtlich zulässige \
  Zwecke Zugang zu personenbezogenen Daten erhalten, — Schutz gespeicherter oder übermittelter \
  personenbezogener Daten vor unbeabsichtigter oder unrechtmäßiger Zerstörung, unbeabsichtigtem \
  Verlust oder unbeabsichtigter Veränderung und unbefugter oder unrechtmäßiger Speicherung oder \
  Verarbeitung, unbefugtem oder unberechtigtem Zugang oder unbefugter oder unrechtmäßiger \
  Weitergabe und — Sicherstellung der Umsetzung eines Sicherheitskonzepts für die Verarbeitung \
  personenbezogener Daten."

def art4_2 : Zitat := zitat "02002L0058-20091219" "Art. 4 Abs. 2"
  "Besteht ein besonderes Risiko der Verletzung der Netzsicherheit, muss der Betreiber eines \
  öffentlich zugänglichen elektronischen Kommunikationsdienstes die Teilnehmer über dieses Risiko \
  und — wenn das Risiko außerhalb des Anwendungsbereichs der vom Diensteanbieter zu treffenden \
  Maßnahmen liegt — über mögliche Abhilfen, einschließlich der voraussichtlich entstehenden \
  Kosten, unterrichten."

def art4_3_uabs1 : Zitat := zitat "02002L0058-20091219" "Art. 4 Abs. 3 UAbs. 1"
  "Im Fall einer Verletzung des Schutzes personenbezogener Daten benachrichtigt der Betreiber der \
  öffentlich zugänglichen elektronischen Kommunikationsdienste unverzüglich die zuständige \
  nationale Behörde von der Verletzung."

def art4_3_uabs2 : Zitat := zitat "02002L0058-20091219" "Art. 4 Abs. 3 UAbs. 2"
  "Ist anzunehmen, dass durch die Verletzung personenbezogener Daten die personenbezogenen Daten, \
  oder Teilnehmer oder Personen in ihrer Privatsphäre, beeinträchtigt werden, so benachrichtigt \
  der Betreiber auch den Teilnehmer bzw. die Person unverzüglich von der Verletzung."

def art4_3_uabs3 : Zitat := zitat "02002L0058-20091219" "Art. 4 Abs. 3 UAbs. 3"
  "Der Anbieter braucht die betroffenen Teilnehmer oder Personen nicht von einer Verletzung des \
  Schutzes personenbezogener Daten zu benachrichtigen, wenn er zur Zufriedenheit der zuständigen \
  Behörde nachgewiesen hat, dass er geeignete technische Schutzmaßnahmen getroffen hat und dass \
  diese Maßnahmen auf die von der Sicherheitsverletzung betroffenen Daten angewendet wurden. Diese \
  technischen Schutzmaßnahmen verschlüsseln die Daten für alle Personen, die nicht befugt sind, \
  Zugang zu den Daten zu haben."

def art4_3_uabs4 : Zitat := zitat "02002L0058-20091219" "Art. 4 Abs. 3 UAbs. 4"
  "Unbeschadet der Pflicht des Betreibers, den betroffenen Teilnehmer und die Person zu \
  benachrichtigen, kann die zuständige nationale Behörde, wenn der Betreiber den Teilnehmer bzw. \
  die Person noch nicht über die Verletzung des Schutzes personenbezogener Daten benachrichtigt \
  hat, diesen nach Berücksichtigung der wahrscheinlichen nachteiligen Auswirkungen der Verletzung \
  zur Benachrichtigung auffordern."

def art4_3_uabs5 : Zitat := zitat "02002L0058-20091219" "Art. 4 Abs. 3 UAbs. 5"
  "In der Benachrichtigung des Teilnehmers bzw. der Person werden mindestens die Art der \
  Verletzung des Schutzes personenbezogener Daten und die Kontaktstellen, bei denen weitere \
  Informationen erhältlich sind, genannt und Maßnahmen zur Begrenzung der möglichen nachteiligen \
  Auswirkungen der Verletzung des Schutzes personenbezogener Daten empfohlen. In der \
  Benachrichtigung der zuständigen nationalen Behörde werden zusätzlich die Folgen der Verletzung \
  des Schutzes personenbezogener Daten und die vom Betreiber nach der Verletzung vorgeschlagenen \
  oder ergriffenen Maßnahmen dargelegt."

def art4_4_verzeichnis : Zitat := zitat "02002L0058-20091219" "Art. 4 Abs. 4"
  "Die Betreiber führen ein Verzeichnis der Verletzungen des Schutzes personenbezogener Daten, das \
  Angaben zu den Umständen der Verletzungen, zu deren Auswirkungen und zu den ergriffenen \
  Abhilfemaßnahmen enthält, wobei diese Angaben ausreichend sein müssen, um den zuständigen \
  nationalen Behörden die Prüfung der Einhaltung der Bestimmungen des Absatzes 3 zu ermöglichen. \
  Das Verzeichnis enthält nur die zu diesem Zweck erforderlichen Informationen."

def art6_1 : Zitat := zitat "02002L0058-20091219" "Art. 6 Abs. 1"
  "Verkehrsdaten, die sich auf Teilnehmer und Nutzer beziehen und vom Betreiber eines öffentlichen \
  Kommunikationsnetzes oder eines öffentlich zugänglichen Kommunikationsdienstes verarbeitet und \
  gespeichert werden, sind unbeschadet der Absätze 2, 3 und 5 des vorliegenden Artikels und des \
  Artikels 15 Absatz 1 zu löschen oder zu anonymisieren, sobald sie für die Übertragung einer \
  Nachricht nicht mehr benötigt werden."

def art6_2 : Zitat := zitat "02002L0058-20091219" "Art. 6 Abs. 2"
  "Verkehrsdaten, die zum Zwecke der Gebührenabrechnung und der Bezahlung von Zusammenschaltungen \
  erforderlich sind, dürfen verarbeitet werden. Diese Verarbeitung ist nur bis zum Ablauf der Frist \
  zulässig, innerhalb deren die Rechnung rechtlich angefochten oder der Anspruch auf Zahlung \
  geltend gemacht werden kann."

def art6_3 : Zitat := zitat "02002L0058-20091219" "Art. 6 Abs. 3"
  "Der Betreiber eines öffentlich zugänglichen elektronischen Kommunikationsdienstes kann die in \
  Absatz 1 genannten Daten zum Zwecke der Vermarktung elektronischer Kommunikationsdienste oder zur \
  Bereitstellung von Diensten mit Zusatznutzen im dazu erforderlichen Maß und innerhalb des dazu \
  oder zur Vermarktung erforderlichen Zeitraums verarbeiten, sofern der Teilnehmer oder der Nutzer, \
  auf den sich die Daten beziehen, zuvor seine Einwilligung gegeben hat. Der Nutzer oder der \
  Teilnehmer hat die Möglichkeit, seine Einwilligung zur Verarbeitung der Verkehrsdaten jederzeit \
  zu widerrufen."

def art6_4 : Zitat := zitat "02002L0058-20091219" "Art. 6 Abs. 4"
  "Der Diensteanbieter muss dem Teilnehmer oder Nutzer mitteilen, welche Arten von Verkehrsdaten \
  für die in Absatz 2 genannten Zwecke verarbeitet werden und wie lange das geschieht; bei einer \
  Verarbeitung für die in Absatz 3 genannten Zwecke muss diese Mitteilung erfolgen, bevor um \
  Einwilligung ersucht wird."

def art6_5 : Zitat := zitat "02002L0058-20091219" "Art. 6 Abs. 5"
  "Die Verarbeitung von Verkehrsdaten gemäß den Absätzen 1, 2, 3 und 4 darf nur durch Personen \
  erfolgen, die auf Weisung der Betreiber öffentlicher Kommunikationsnetze und öffentlich \
  zugänglicher Kommunikationsdienste handeln und die für Gebührenabrechnungen oder \
  Verkehrsabwicklung, Kundenanfragen, Betrugsermittlung, die Vermarktung der elektronischen \
  Kommunikationsdienste oder für die Bereitstellung eines Dienstes mit Zusatznutzen zuständig \
  sind; ferner ist sie auf das für diese Tätigkeiten erforderliche Maß zu beschränken."

def art6_6 : Zitat := zitat "02002L0058-20091219" "Art. 6 Abs. 6"
  "Die Absätze 1, 2, 3 und 5 gelten unbeschadet der Möglichkeit der zuständigen Gremien, in \
  Einklang mit den geltenden Rechtsvorschriften für die Beilegung von Streitigkeiten, insbesondere \
  Zusammenschaltungs- oder Abrechnungsstreitigkeiten, von Verkehrsdaten Kenntnis zu erhalten."

def art7_1 : Zitat := zitat "02002L0058-20091219" "Art. 7 Abs. 1"
  "Die Teilnehmer haben das Recht, Rechnungen ohne Einzelgebührennachweis zu erhalten."

def art8_1_4 : Zitat := zitat "02002L0058-20091219" "Art. 8 Abs. 1–4"
  "Wird die Anzeige der Rufnummer des Anrufers angeboten, so muss der Diensteanbieter dem \
  anrufenden Nutzer die Möglichkeit geben, die Rufnummernanzeige für jeden Anruf einzeln auf \
  einfache Weise und gebührenfrei zu verhindern. Dem anrufenden Teilnehmer muss diese Möglichkeit \
  anschlussbezogen zur Verfügung stehen. (2) Wird die Anzeige der Rufnummer des Anrufers angeboten, \
  so muss der Diensteanbieter dem angerufenen Teilnehmer die Möglichkeit geben, die Anzeige der \
  Rufnummer eingehender Anrufe auf einfache Weise und für jede vertretbare Nutzung dieser Funktion \
  gebührenfrei zu verhindern. (3) Wird die Anzeige der Rufnummer des Anrufers angeboten und wird \
  die Rufnummer vor der Herstellung der Verbindung angezeigt, so muss der Diensteanbieter dem \
  angerufenen Teilnehmer die Möglichkeit geben, eingehende Anrufe, bei denen die Rufnummernanzeige \
  durch den anrufenden Nutzer oder Teilnehmer verhindert wurde, auf einfache Weise und gebührenfrei \
  abzuweisen. (4) Wird die Anzeige der Rufnummer des Angerufenen angeboten, so muss der \
  Diensteanbieter dem angerufenen Teilnehmer die Möglichkeit geben, die Anzeige seiner Rufnummer \
  beim anrufenden Nutzer auf einfache Weise und gebührenfrei zu verhindern."

def art8_5 : Zitat := zitat "02002L0058-20091219" "Art. 8 Abs. 5"
  "Absatz 1 gilt auch für aus der Gemeinschaft kommende Anrufe in Drittländern. Die Absätze 2, 3 \
  und 4 gelten auch für aus Drittländern kommende Anrufe."

def art9_1 : Zitat := zitat "02002L0058-20091219" "Art. 9 Abs. 1"
  "Können andere Standortdaten als Verkehrsdaten in Bezug auf die Nutzer oder Teilnehmer von \
  öffentlichen Kommunikationsnetzen oder öffentlich zugänglichen Kommunikationsdiensten verarbeitet \
  werden, so dürfen diese Daten nur im zur Bereitstellung von Diensten mit Zusatznutzen \
  erforderlichen Maß und innerhalb des dafür erforderlichen Zeitraums verarbeitet werden, wenn sie \
  anonymisiert wurden oder wenn die Nutzer oder Teilnehmer ihre Einwilligung gegeben haben. Der \
  Diensteanbieter muss den Nutzern oder Teilnehmern vor Einholung ihrer Einwilligung mitteilen, \
  welche Arten anderer Standortdaten als Verkehrsdaten verarbeitet werden, für welche Zwecke und \
  wie lange das geschieht, und ob die Daten zum Zwecke der Bereitstellung des Dienstes mit \
  Zusatznutzen an einen Dritten weitergegeben werden. Die Nutzer oder Teilnehmer können ihre \
  Einwilligung zur Verarbeitung anderer Standortdaten als Verkehrsdaten jederzeit zurückziehen."

def art9_2 : Zitat := zitat "02002L0058-20091219" "Art. 9 Abs. 2"
  "Haben die Nutzer oder Teilnehmer ihre Einwilligung zur Verarbeitung von anderen Standortdaten \
  als Verkehrsdaten gegeben, dann müssen sie auch weiterhin die Möglichkeit haben, die \
  Verarbeitung solcher Daten für jede Verbindung zum Netz oder für jede Übertragung einer \
  Nachricht auf einfache Weise und gebührenfrei zeitweise zu untersagen."

def art9_3 : Zitat := zitat "02002L0058-20091219" "Art. 9 Abs. 3"
  "Die Verarbeitung anderer Standortdaten als Verkehrsdaten gemäß den Absätzen 1 und 2 muss auf \
  das für die Bereitstellung des Dienstes mit Zusatznutzen erforderliche Maß sowie auf Personen \
  beschränkt werden, die im Auftrag des Betreibers des öffentlichen Kommunikationsnetzes oder \
  öffentlich zugänglichen Kommunikationsdienstes oder des Dritten, der den Dienst mit Zusatznutzen \
  anbietet, handeln."

def art10_a_b : Zitat := zitat "02002L0058-20091219" "Art. 10"
  "a) die Unterdrückung der Anzeige der Rufnummer des Anrufers vorübergehend aufheben kann, wenn \
  ein Teilnehmer beantragt hat, dass böswillige oder belästigende Anrufe zurückverfolgt werden; in \
  diesem Fall werden nach innerstaatlichem Recht die Daten mit der Rufnummer des anrufenden \
  Teilnehmers vom Betreiber des öffentlichen Kommunikationsnetzes und/oder des öffentlich \
  zugänglichen elektronischen Kommunikationsdienstes gespeichert und zur Verfügung gestellt; b) \
  die Unterdrückung der Anzeige der Rufnummer des Anrufers aufheben und Standortdaten trotz der \
  vorübergehenden Untersagung oder fehlenden Einwilligung durch den Teilnehmer oder Nutzer \
  verarbeiten kann, und zwar anschlussbezogen für Einrichtungen, die Notrufe bearbeiten und dafür \
  von einem Mitgliedstaat anerkannt sind, einschließlich Strafverfolgungsbehörden, Ambulanzdiensten \
  und Feuerwehren, zum Zwecke der Beantwortung dieser Anrufe."

def art11 : Zitat := zitat "02002L0058-20091219" "Art. 11"
  "Die Mitgliedstaaten stellen sicher, dass jeder Teilnehmer die Möglichkeit hat, auf einfache \
  Weise und gebührenfrei die von einer dritten Partei veranlasste automatische \
  Anrufweiterschaltung zum Endgerät des Teilnehmers abzustellen."

def art12_1_4 : Zitat := zitat "02002L0058-20091219" "Art. 12 Abs. 1–4"
  "Die Mitgliedstaaten stellen sicher, dass die Teilnehmer gebührenfrei und vor Aufnahme in das \
  Teilnehmerverzeichnis über den Zweck bzw. die Zwecke von gedruckten oder elektronischen, der \
  Öffentlichkeit unmittelbar oder über Auskunftsdienste zugänglichen Teilnehmerverzeichnissen, in \
  die ihre personenbezogenen Daten aufgenommen werden können, sowie über weitere \
  Nutzungsmöglichkeiten aufgrund der in elektronischen Fassungen der Verzeichnisse eingebetteten \
  Suchfunktionen informiert werden. (2) Die Mitgliedstaaten stellen sicher, dass die Teilnehmer \
  Gelegenheit erhalten festzulegen, ob ihre personenbezogenen Daten — und ggf. welche — in ein \
  öffentliches Verzeichnis aufgenommen werden, sofern diese Daten für den vom Anbieter des \
  Verzeichnisses angegebenen Zweck relevant sind, und diese Daten prüfen, korrigieren oder löschen \
  dürfen. Für die Nicht-Aufnahme in ein der Öffentlichkeit zugängliches Teilnehmerverzeichnis oder \
  die Prüfung, Berichtigung oder Streichung personenbezogener Daten aus einem solchen Verzeichnis \
  werden keine Gebühren erhoben. (3) Die Mitgliedstaaten können verlangen, dass eine zusätzliche \
  Einwilligung der Teilnehmer eingeholt wird, wenn ein öffentliches Verzeichnis anderen Zwecken als \
  der Suche nach Einzelheiten betreffend die Kommunikation mit Personen anhand ihres Namens und \
  gegebenenfalls eines Mindestbestands an anderen Kennzeichen dient. (4) Die Absätze 1 und 2 \
  gelten für Teilnehmer, die natürliche Personen sind. Die Mitgliedstaaten tragen im Rahmen des \
  Gemeinschaftsrechts und der geltenden einzelstaatlichen Rechtsvorschriften außerdem dafür Sorge, \
  dass die berechtigten Interessen anderer Teilnehmer als natürlicher Personen in Bezug auf ihre \
  Aufnahme in öffentliche Verzeichnisse ausreichend geschützt werden."

def erwg35_standortdaten : Zitat := zitat "32002L0058" "ErwG 35"
  "Die Verarbeitung solcher Daten für die Bereitstellung von Diensten mit Zusatznutzen soll nur \
  dann gestattet werden, wenn die Teilnehmer darin eingewilligt haben. Selbst dann sollten sie die \
  Möglichkeit haben, die Verarbeitung von Standortdaten auf einfache Weise und gebührenfrei \
  zeitweise zu untersagen."

def erwg38_umkehrsuche : Zitat := zitat "32002L0058" "ErwG 38"
  "dabei ist insbesondere an in die Software eingebettete Suchfunktionen gedacht, etwa die \
  umgekehrte Suche, mit deren Hilfe Nutzer des Verzeichnisses den Namen und die Anschrift eines \
  Teilnehmers allein aufgrund dessen Telefonnummer herausfinden können."

def dsgvo_art33_1 : Zitat := zitat "02016R0679-20160504" "Art. 33 Abs. 1"
  "Im Falle einer Verletzung des Schutzes personenbezogener Daten meldet der Verantwortliche \
  unverzüglich und möglichst binnen 72 Stunden, nachdem ihm die Verletzung bekannt wurde, diese der \
  gemäß Artikel 55 zuständigen Aufsichtsbehörde, es sei denn, dass die Verletzung des Schutzes \
  personenbezogener Daten voraussichtlich nicht zu einem Risiko für die Rechte und Freiheiten \
  natürlicher Personen führt. Erfolgt die Meldung an die Aufsichtsbehörde nicht binnen 72 Stunden, \
  so ist ihr eine Begründung für die Verzögerung beizufügen."

def dsgvo_art34_1 : Zitat := zitat "02016R0679-20160504" "Art. 34 Abs. 1"
  "Hat die Verletzung des Schutzes personenbezogener Daten voraussichtlich ein hohes Risiko für die \
  persönlichen Rechte und Freiheiten natürlicher Personen zur Folge, so benachrichtigt der \
  Verantwortliche die betroffene Person unverzüglich von der Verletzung."

def dsgvo_art34_3_a_c : Zitat := zitat "02016R0679-20160504" "Art. 34 Abs. 3"
  "Die Benachrichtigung der betroffenen Person gemäß Absatz 1 ist nicht erforderlich, wenn eine der \
  folgenden Bedingungen erfüllt ist: a) der Verantwortliche hat geeignete technische und \
  organisatorische Sicherheitsvorkehrungen getroffen und diese Vorkehrungen wurden auf die von der \
  Verletzung betroffenen personenbezogenen Daten angewandt, insbesondere solche, durch die die \
  personenbezogenen Daten für alle Personen, die nicht zum Zugang zu den personenbezogenen Daten \
  befugt sind, unzugänglich gemacht werden, etwa durch Verschlüsselung; b) der Verantwortliche hat \
  durch nachfolgende Maßnahmen sichergestellt, dass das hohe Risiko für die Rechte und Freiheiten \
  der betroffenen Personen gemäß Absatz 1 aller Wahrscheinlichkeit nach nicht mehr besteht; c) die \
  Benachrichtigung wäre mit einem unverhältnismäßigen Aufwand verbunden. In diesem Fall hat \
  stattdessen eine öffentliche Bekanntmachung oder eine ähnliche Maßnahme zu erfolgen, durch die \
  die betroffenen Personen vergleichbar wirksam informiert werden."

/-! ## Art. 4: Sicherheit und Meldepflicht bei Datenschutzverletzungen (inkl. DSGVO-Vergleich) -/

/-- Art. 4 Abs. 1 und 1a: Sicherheitsmaßnahmen eines Betreibers öffentlich zugänglicher
    elektronischer Kommunikationsdienste. -/
structure SicherheitsLageArt4Abs1 where
  /-- Abs. 1a Spiegelstrich 1: Zugang nur für ermächtigte Personen zu rechtlich zulässigen Zwecken. -/
  nurErmaechtigtePersonenZugang : Bool
  /-- Abs. 1a Spiegelstrich 2: Schutz vor Zerstörung, Verlust, Veränderung, unbefugter Speicherung,
      Verarbeitung, Zugang oder Weitergabe. -/
  schutzVorVerlustUndUnbefugtemZugriff : Bool
  /-- Abs. 1a Spiegelstrich 3: Umsetzung eines Sicherheitskonzepts. -/
  sicherheitskonzeptUmgesetzt : Bool
  /-- Abs. 1 Satz 2: Angemessenes Sicherheitsniveau nach Stand der Technik, Kosten und Risiko. -/
  niveauAngemessenZuStandTechnikKostenRisiko : Option Bool
deriving DecidableEq, Repr

/-- Art. 4 Abs. 1 und 1a: Genügen die Sicherheitsmaßnahmen den Mindestanforderungen? -/
def sicherheitsmassnahmenKonformArt4 (s : SicherheitsLageArt4Abs1) : Ergebnis :=
  if !s.nurErmaechtigtePersonenZugang ||
     !s.schutzVorVerlustUndUnbefugtemZugriff ||
     !s.sicherheitskonzeptUmgesetzt then .nein
  else optionBoolZuErgebnis s.niveauAngemessenZuStandTechnikKostenRisiko

/-- Art. 4 Abs. 2: Unterrichtungspflicht bei besonderem Risiko der Verletzung der Netzsicherheit. -/
structure NetzsicherheitsrisikoArt4Abs2 where
  besonderesRisikoBesteht : Option Bool
  risikoAusserhalbAnbieterMassnahmen : Bool
  teilnehmerUeberRisikoUnterrichtet : Bool
  ueberAbhilfenUndKostenUnterrichtet : Bool
deriving DecidableEq, Repr

/-- Art. 4 Abs. 2: Hat der Betreiber seiner Unterrichtungspflicht genügt? -/
def risikounterrichtungErfuelltArt4Abs2 (r : NetzsicherheitsrisikoArt4Abs2) : Ergebnis :=
  match r.besonderesRisikoBesteht with
  | some false => .ja
  | none => .offen
  | some true =>
    if !r.teilnehmerUeberRisikoUnterrichtet then .nein
    else if r.risikoAusserhalbAnbieterMassnahmen && !r.ueberAbhilfenUndKostenUnterrichtet then .nein
    else .ja

/-- Fristgrenze der Durchführungsverordnung (EU) Nr. 611/2013 (Art. 2 Abs. 2, gestützt auf Art. 4
    Abs. 5 ePrivacy-RL; externe Norm): 24 Stunden ab Feststellung der Verletzung. -/
def meldefristStundenVO611_2013 : Nat := 24

/-- Fristgrenze des Art. 33 Abs. 1 DSGVO: 72 Stunden ab Bekanntwerden der Verletzung. -/
def meldefristStundenDSGVOArt33 : Nat := 72

/-- Prüft die 24-Stunden-Frist der Durchführungsverordnung (EU) Nr. 611/2013 (Art. 4 Abs. 5). -/
def innerhalb24hVO611_2013 (stundenSeitFeststellung : Nat) : Bool :=
  stundenSeitFeststellung ≤ meldefristStundenVO611_2013

/-- Prüft die 72-Stunden-Frist des Art. 33 Abs. 1 DSGVO. -/
def innerhalb72hDSGVOArt33 (stundenSeitBekanntwerden : Nat) : Bool :=
  stundenSeitBekanntwerden ≤ meldefristStundenDSGVOArt33

/-- Art. 4 Abs. 3 UAbs. 3 Satz 2 — **Sprachfassungsabweichung (`S`) DE vs. EN:**
    * `.deWortlautVerschluesselung`: Deutsche Fassung („Diese technischen Schutzmaßnahmen
      **verschlüsseln** die Daten …“) — eng auf Verschlüsselung im engeren Sinne beschränkt.
    * `.enUnverstaendlichMachen`: Englische Fassung („render the data **unintelligible** …“,
      parallel zu Art. 34 Abs. 3 Buchst. a DSGVO) — erfasst auch andere technologieneutrale
      Maßnahmen wie kryptografisches Hashing/Salting oder Tokenisierung. -/
inductive LesartArt4Abs3Schutzmassnahme where
  | deWortlautVerschluesselung
  | enUnverstaendlichMachen
deriving DecidableEq, Repr

/-- Art der angewandten technischen Schutzmaßnahme auf die von der Verletzung betroffenen Daten. -/
inductive TechnischeSchutzmassnahmeArt where
  | keine
  | verschluesselung
  | sonstigeUnverstaendlichMachungOhneVerschluesselung
deriving DecidableEq, Repr

/-- Sachverhalt einer Verletzung des Schutzes personenbezogener Daten zum Vergleich zwischen
    **ePrivacy Art. 4 Abs. 3** und **DSGVO Art. 33–34**. -/
structure DatenschutzverletzungLage where
  /-- Liegt eine Verletzung des Schutzes personenbezogener Daten i. S. d. Art. 2 Buchst. i
      (bzw. Art. 4 Nr. 12 DSGVO) vor? -/
  verletzungLiegtVor : Bool
  /-- Führt die Verletzung voraussichtlich zu einem Risiko für Rechte und Freiheiten (Art. 33
      Abs. 1 DSGVO)? Für ePrivacy Art. 4 Abs. 3 UAbs. 1 unerheblich! -/
  risikoFuerRechteFreiheitenDSGVO : Option Bool
  /-- Ist anzunehmen, dass die personenbezogenen Daten oder die Privatsphäre beeinträchtigt
      werden (Art. 4 Abs. 3 UAbs. 2 ePrivacy-RL)? -/
  beeintraechtigungDatenOderPrivatsphaereEPrivacy : Option Bool
  /-- Hat die Verletzung voraussichtlich ein **hohes** Risiko für persönliche Rechte und Freiheiten
      zur Folge (Art. 34 Abs. 1 DSGVO)? -/
  hohesRisikoDSGVOArt34 : Option Bool
  /-- Angewandte technische Schutzmaßnahme auf die betroffenen Daten. -/
  schutzmassnahme : TechnischeSchutzmassnahmeArt
  /-- Nachweis der Schutzmaßnahme **zur Zufriedenheit der zuständigen Behörde** (Art. 4 Abs. 3
      UAbs. 3 ePrivacy-RL — in Art. 34 Abs. 3 Buchst. a DSGVO nicht als Vorab-Hürde verlangt!). -/
  zurZufriedenheitBehoerdeNachgewiesen : Option Bool
  /-- Aufforderung durch die zuständige nationale Behörde nach Art. 4 Abs. 3 UAbs. 4. -/
  behoerdenAufforderungZurBenachrichtigung : Bool
  /-- Art. 34 Abs. 3 Buchst. b DSGVO: Nachfolgende Maßnahmen beseitigen hohes Risiko
      (keine Entsprechung in ePrivacy Art. 4 Abs. 3!). -/
  nachfolgendeRisikobeseitigungDSGVO : Bool
  /-- Art. 34 Abs. 3 Buchst. c DSGVO: Unverhältnismäßiger Aufwand mit öffentlicher Bekanntmachung
      (keine Entsprechung in ePrivacy Art. 4 Abs. 3!). -/
  unverhaeltnismaessigerAufwandMitBekanntmachungDSGVO : Bool
deriving DecidableEq, Repr

/-- **ePrivacy Art. 4 Abs. 3 UAbs. 1:** Besteht eine Pflicht zur unverzüglichen Behördenmeldung?
    Anders als nach Art. 33 Abs. 1 DSGVO besteht **keine Risikoschwelle**: jede Verletzung des
    Schutzes personenbezogener Daten ist meldepflichtig! -/
def behoerdenMeldepflichtEPrivacyArt4Abs3 (v : DatenschutzverletzungLage) : Ergebnis :=
  if v.verletzungLiegtVor then .ja else .nein

/-- **DSGVO Art. 33 Abs. 1 (Referenzmodell):** Besteht eine Pflicht zur Behördenmeldung nach der
    DSGVO? Entfällt, wenn voraussichtlich **kein Risiko** besteht (`some false` → `.nein`). -/
def behoerdenMeldepflichtDSGVOArt33 (v : DatenschutzverletzungLage) : Ergebnis :=
  if !v.verletzungLiegtVor then .nein
  else optionBoolZuErgebnis v.risikoFuerRechteFreiheitenDSGVO

/-- Prüft, ob die angewandte technische Schutzmaßnahme unter der gewählten Lesart des Art. 4 Abs. 3
    UAbs. 3 Satz 2 genügt. -/
def schutzmassnahmeAusreichendArt4Abs3 (l : LesartArt4Abs3Schutzmassnahme)
    (m : TechnischeSchutzmassnahmeArt) : Bool :=
  match l, m with
  | _, .verschluesselung => true
  | .enUnverstaendlichMachen, .sonstigeUnverstaendlichMachungOhneVerschluesselung => true
  | _, _ => false

/-- **ePrivacy Art. 4 Abs. 3 UAbs. 2–4:** Besteht eine Pflicht zur Benachrichtigung des betroffenen
    Teilnehmers bzw. der Person?
    * Bei behördlicher Aufforderung (UAbs. 4): stets `.ja` (sofern Verletzung vorliegt).
    * Ansonsten: bei wahrscheinlicher Beeinträchtigung von Daten oder Privatsphäre (UAbs. 2),
      sofern nicht die enge Ausnahme des UAbs. 3 greift (ausreichende technische Schutzmaßnahme
      nach gewählter Lesart **und** Nachweis zur Zufriedenheit der zuständigen Behörde). -/
def teilnehmerBenachrichtigungPflichtEPrivacyArt4Abs3
    (l : LesartArt4Abs3Schutzmassnahme) (v : DatenschutzverletzungLage) : Ergebnis :=
  if !v.verletzungLiegtVor then .nein
  else if v.behoerdenAufforderungZurBenachrichtigung then .ja
  else
    let befreit : Ergebnis :=
      if !schutzmassnahmeAusreichendArt4Abs3 l v.schutzmassnahme then .nein
      else optionBoolZuErgebnis v.zurZufriedenheitBehoerdeNachgewiesen
    ergebnisUnd
      (optionBoolZuErgebnis v.beeintraechtigungDatenOderPrivatsphaereEPrivacy)
      (ergebnisNicht befreit)

/-- **DSGVO Art. 34 Abs. 1 und 3 (Referenzmodell):** Besteht eine Pflicht zur individuellen
    Benachrichtigung der betroffenen Person nach der DSGVO?
    * Erfordert **hohes Risiko** (Abs. 1).
    * Entfällt bei technologieneutraler Unzugänglichmachung (Abs. 3 Buchst. a — ohne behördliche
      Vorab-Zufriedenheit), nachfolgender Risikobeseitigung (Buchst. b) oder unverhältnismäßigem
      Aufwand mit öffentlicher Bekanntmachung (Buchst. c). -/
def betroffenenBenachrichtigungPflichtDSGVOArt34 (v : DatenschutzverletzungLage) : Ergebnis :=
  if !v.verletzungLiegtVor then .nein
  else if v.schutzmassnahme != .keine ||
          v.nachfolgendeRisikobeseitigungDSGVO ||
          v.unverhaeltnismaessigerAufwandMitBekanntmachungDSGVO then .nein
  else optionBoolZuErgebnis v.hohesRisikoDSGVOArt34

/-- Art. 4 Abs. 3 UAbs. 5: Mindestinhalte einer Benachrichtigung (Teilnehmer vs. Behörde). -/
structure BenachrichtigungsInhaltArt4Abs3 where
  artDerVerletzung : Bool
  kontaktstellenFuerWeitereInfos : Bool
  empfohleneAbmilderungsmassnahmen : Bool
  /-- Zusätzlich für die Behördenmeldung zwingend. -/
  folgenDerVerletzung : Bool
  /-- Zusätzlich für die Behördenmeldung zwingend. -/
  vorgeschlageneOderErgriffeneMassnahmen : Bool
deriving DecidableEq, Repr

/-- Art. 4 Abs. 3 UAbs. 5 Satz 1: Vollständigkeit der Teilnehmerbenachrichtigung. -/
def teilnehmerMeldungVollstaendigArt4Abs3 (i : BenachrichtigungsInhaltArt4Abs3) : Bool :=
  i.artDerVerletzung && i.kontaktstellenFuerWeitereInfos && i.empfohleneAbmilderungsmassnahmen

/-- Art. 4 Abs. 3 UAbs. 5 Satz 2: Vollständigkeit der Behördenmeldung (streng weiter als
    Teilnehmerbenachrichtigung). -/
def behoerdenMeldungVollstaendigArt4Abs3 (i : BenachrichtigungsInhaltArt4Abs3) : Bool :=
  teilnehmerMeldungVollstaendigArt4Abs3 i &&
  i.folgenDerVerletzung &&
  i.vorgeschlageneOderErgriffeneMassnahmen

/-! ## Art. 6: Verkehrsdaten -/

/-- Zweck einer Verarbeitung von Verkehrsdaten nach Art. 6 Abs. 1 bis 3 und Abs. 6. -/
inductive VerkehrsdatenZweckArt6 where
  /-- Abs. 1: Noch für die Übertragung der Nachricht benötigt. -/
  | nachrichtenuebertragung
  /-- Abs. 2: Gebührenabrechnung oder Bezahlung von Zusammenschaltungen. -/
  | gebuehrenabrechnungOderZusammenschaltung
  /-- Abs. 3 Alt. 1: Vermarktung elektronischer Kommunikationsdienste. -/
  | vermarktungElektronischerKommunikationsdienste
  /-- Abs. 3 Alt. 2: Bereitstellung eines Dienstes mit Zusatznutzen. -/
  | dienstMitZusatznutzen
  /-- Abs. 6: Kenntnisnahme durch zuständiges Streitbeilegungsgremium. -/
  | streitbeilegungsgremium
  /-- Sonstiger nicht privilegierter Zweck. -/
  | sonstigerZweck
deriving DecidableEq, Repr

/-- Art. 6 Abs. 1–6: Sachverhalt zur Zulässigkeit der weiteren Verarbeitung/Speicherung von
    Verkehrsdaten. -/
structure VerkehrsdatenLageArt6 where
  zweck : VerkehrsdatenZweckArt6
  /-- Sind die Daten bereits anonymisiert (Abs. 1: Anonymisierung erfüllt Löschpflicht)? -/
  anonymisiert : Bool
  /-- Ist die Nachrichtenübertragung bereits abgeschlossen (Abs. 1)? -/
  uebertragungAbgeschlossen : Bool
  /-- Abs. 2 Satz 2: Ist die Frist zur rechtlichen Anfechtung der Rechnung bzw. Geltendmachung
      des Zahlungsanspruchs bereits abgelaufen? -/
  abrechnungsOderAnfechtungsfristAbgelaufen : Bool
  /-- Abs. 4: Vorherige Mitteilung über Arten und Dauer der Verkehrsdatenverarbeitung erteilt? -/
  vorherigeMitteilungArt6Abs4 : Bool
  /-- Abs. 3: Vorherige, jederzeit widerrufliche Einwilligung des Teilnehmers oder Nutzers. -/
  einwilligung : Option EinwilligungsLage
  /-- Abs. 3 / Abs. 5: Auf das erforderliche Maß und den erforderlichen Zeitraum beschränkt? -/
  aufErforderlichesMassUndZeitraumBeschraenkt : Option Bool
  /-- Abs. 5: Verarbeitung nur durch weisungsgebundene, für die genannten Aufgaben zuständige
      Personen? -/
  nurZustaendigeWeisungsgebundenePersonenArt6Abs5 : Bool
  /-- Besteht eine wirksame nationale Beschränkung nach Art. 15 Abs. 1? -/
  nationaleErmaechtigungArt15Abs1 : Option Bool
deriving DecidableEq, Repr

/-- Art. 6 Abs. 1–6: Ist die weitere Verarbeitung (statt Löschung/Anonymisierung) der Verkehrsdaten
    zulässig? -/
def verkehrsdatenVerarbeitungZulaessigArt6 (v : VerkehrsdatenLageArt6) : Ergebnis :=
  if v.anonymisiert then .ja
  else
    let art15 : Ergebnis := optionBoolZuErgebnis v.nationaleErmaechtigungArt15Abs1
    let regulaer : Ergebnis :=
      match v.zweck with
      | .streitbeilegungsgremium => .ja
      | .nachrichtenuebertragung =>
        if v.uebertragungAbgeschlossen then .nein
        else if !v.nurZustaendigeWeisungsgebundenePersonenArt6Abs5 then .nein
        else optionBoolZuErgebnis v.aufErforderlichesMassUndZeitraumBeschraenkt
      | .gebuehrenabrechnungOderZusammenschaltung =>
        if v.abrechnungsOderAnfechtungsfristAbgelaufen ||
           !v.nurZustaendigeWeisungsgebundenePersonenArt6Abs5 then .nein
        else optionBoolZuErgebnis v.aufErforderlichesMassUndZeitraumBeschraenkt
      | .vermarktungElektronischerKommunikationsdienste | .dienstMitZusatznutzen =>
        if !v.vorherigeMitteilungArt6Abs4 ||
           !v.nurZustaendigeWeisungsgebundenePersonenArt6Abs5 then .nein
        else
          let einw : Ergebnis :=
            match v.einwilligung with
            | none => .nein
            | some e => einwilligungWirksam e
          ergebnisUnd einw (optionBoolZuErgebnis v.aufErforderlichesMassUndZeitraumBeschraenkt)
      | .sonstigerZweck => .nein
    ergebnisOder regulaer art15

/-! ## Art. 7, 8, 9, 10, 11 und 12: Einzelgebührennachweis, CLI/COLI, Standortdaten, Notruf, Weiterschaltung, Verzeichnisse -/

/-- Art. 7 Abs. 1: Jeder Teilnehmer hat Anspruch auf eine Rechnung ohne Einzelgebührennachweis. -/
def anspruchRechnungOhneEinzelgebuehrennachweisArt7 (verlangtOhneEinzelnachweis : Bool) : Bool :=
  verlangtOhneEinzelnachweis

/-- Art. 8 Abs. 5: Richtungsbezug eines Anrufs im Verhältnis zu Drittländern. -/
inductive AnrufRichtungArt8Abs5 where
  | innerhalbUnion
  | ausUnionInDrittland
  | ausDrittlandInUnion
deriving DecidableEq, Repr

/-- Art. 8 Abs. 1–5: Welches Schutzrecht der Rufnummernanzeige bzw. -unterdrückung wird geprüft? -/
inductive RufnummernRechtArt8 where
  /-- Abs. 1: Anrufender Nutzer (einzelanrufbezogen) oder Teilnehmer (anschlussbezogen)
      unterdrückt eigene Rufnummer (CLI). -/
  | unterdrueckungAnruferCLI_Abs1
  /-- Abs. 2: Angerufener Teilnehmer verhindert Anzeige eingehender Rufnummern. -/
  | unterdrueckungEingehendCLI_Abs2
  /-- Abs. 3: Angerufener Teilnehmer weist anonyme eingehende Anrufe ab (bei Anzeige vor
      Verbindungsaufbau). -/
  | abweisungAnonymerAnrufe_Abs3
  /-- Abs. 4: Angerufener Teilnehmer unterdrückt Anzeige seiner eigenen Rufnummer beim Anrufer (COLI). -/
  | unterdrueckungAngerufenerCOLI_Abs4
deriving DecidableEq, Repr

/-- Art. 8 Abs. 1–5 & Art. 10: Gilt das jeweilige gebührenfreie Rufnummern-Schutzrecht in der
    gegebenen Anrufrichtung (vorbehaltlich der Durchbrechungen des Art. 10)?
    Beachte die Richtungsasymmetrie des Art. 8 Abs. 5:
    * Abs. 1 gilt auch für Anrufe **aus der Union in Drittländer** (nicht für reine Drittland-Anrufe
      ohne EU-Anrufer).
    * Abs. 2, 3 und 4 gelten auch für Anrufe **aus Drittländern in die Union**. -/
def rufnummernRechtGiltInRichtungArt8 (recht : RufnummernRechtArt8)
    (richtung : AnrufRichtungArt8Abs5) (anzeigeWirdAngeboten : Bool)
    (cliVorVerbindungsaufbau : Bool := true) : Bool :=
  if !anzeigeWirdAngeboten then false
  else
    let richtungGedeckt : Bool :=
      match recht, richtung with
      | _, .innerhalbUnion => true
      | .unterdrueckungAnruferCLI_Abs1, .ausUnionInDrittland => true
      | .unterdrueckungAnruferCLI_Abs1, .ausDrittlandInUnion => false
      | _, .ausDrittlandInUnion => true
      | _, .ausUnionInDrittland => false
    match recht with
    | .abweisungAnonymerAnrufe_Abs3 => richtungGedeckt && cliVorVerbindungsaufbau
    | _ => richtungGedeckt

/-- Art. 10: Ausnahmen zur Aufhebung der CLI-Unterdrückung bzw. Standortdaten-Sperre. -/
inductive AusnahmeGrundArt10 where
  | keine
  /-- Buchst. a: Teilnehmerantrag zur Rückverfolgung böswilliger oder belästigender Anrufe
      (nur vorübergehende Aufhebung der CLI-Unterdrückung — KEINE Standortdaten-Durchbrechung!). -/
  | boeswilligeOderBelaestigendeAnrufe_a
  /-- Buchst. b: Von einem Mitgliedstaat anerkannte Notrufeinrichtungen (Polizei, Ambulanz,
      Feuerwehr) zur Beantwortung von Notrufen (Aufhebung von CLI-Unterdrückung **und**
      Standortdaten-Sperre!). -/
  | notrufeinrichtung_b
deriving DecidableEq, Repr

/-- Art. 10: Darf die Unterdrückung der Rufnummernanzeige (CLI) durchbrochen werden? -/
def cliUnterdrueckungAufhebbarArt10 : AusnahmeGrundArt10 → Bool
  | .keine => false
  | .boeswilligeOderBelaestigendeAnrufe_a => true
  | .notrufeinrichtung_b => true

/-- Art. 10 Buchst. b: Dürfen Standortdaten trotz fehlender Einwilligung oder zeitweiser Untersagung
    nach Art. 9 Abs. 2 verarbeitet werden? Nur für anerkannte Notrufeinrichtungen (Buchst. b),
    **nicht** für bloße Fangschaltungen nach Buchst. a! -/
def standortdatenSperreAufhebbarArt10 : AusnahmeGrundArt10 → Bool
  | .notrufeinrichtung_b => true
  | _ => false

/-- Art. 9 Abs. 1–3 i. V. m. Art. 10 Buchst. b: Sachverhalt zur Verarbeitung anderer Standortdaten
    als Verkehrsdaten. -/
structure StandortdatenLageArt9 where
  anonymisiert : Bool
  /-- Zweck ist die Bereitstellung eines Dienstes mit Zusatznutzen im erforderlichen Maß und Zeitraum. -/
  erforderlichFuerDienstMitZusatznutzen : Option Bool
  /-- Abs. 1 Satz 2: Vorabmitteilung über Arten, Zwecke, Dauer und etwaige Weitergabe an Dritte. -/
  vorherigeMitteilungInklDritteArt9Abs1 : Bool
  /-- Abs. 1: Vorherige, jederzeit widerrufliche Einwilligung. -/
  einwilligung : Option EinwilligungsLage
  /-- Abs. 2: Hat der Nutzer oder Teilnehmer die Verarbeitung für diese einzelne Verbindung oder
      Nachrichtenübertragung zeitweise untersagt? -/
  zeitweiseUntersagungArt9Abs2 : Bool
  /-- Abs. 3: Beschränkung auf Personen im Auftrag des Netz- oder Diensteanbieters oder VAS-Dritten. -/
  nurBeauftragtePersonenArt9Abs3 : Bool
  /-- Art. 10 Buchst. b: Notruf-Durchbrechung für anerkannte Notrufeinrichtungen. -/
  ausnahmeArt10 : AusnahmeGrundArt10
  /-- Besteht eine wirksame nationale Beschränkung nach Art. 15 Abs. 1? -/
  nationaleErmaechtigungArt15Abs1 : Option Bool
deriving DecidableEq, Repr

/-- Art. 9 Abs. 1–3 i. V. m. Art. 10 Buchst. b: Ist die Verarbeitung anderer Standortdaten als
    Verkehrsdaten zulässig? -/
def standortdatenVerarbeitungZulaessigArt9 (s : StandortdatenLageArt9) : Ergebnis :=
  if standortdatenSperreAufhebbarArt10 s.ausnahmeArt10 then .ja
  else
    let art15 : Ergebnis := optionBoolZuErgebnis s.nationaleErmaechtigungArt15Abs1
    let regulaer : Ergebnis :=
      if !s.nurBeauftragtePersonenArt9Abs3 then .nein
      else if s.anonymisiert then
        optionBoolZuErgebnis s.erforderlichFuerDienstMitZusatznutzen
      else if s.zeitweiseUntersagungArt9Abs2 || !s.vorherigeMitteilungInklDritteArt9Abs1 then .nein
      else
        let einw : Ergebnis :=
          match s.einwilligung with
          | none => .nein
          | some e => einwilligungWirksam e
        ergebnisUnd einw (optionBoolZuErgebnis s.erforderlichFuerDienstMitZusatznutzen)
    ergebnisOder regulaer art15

/-- Art. 11: Hat der Teilnehmer Anspruch auf einfaches und gebührenfreies Abstellen einer von
    einer dritten Partei veranlassten automatischen Anrufweiterschaltung? -/
def abstellrechtAnrufweiterschaltungArt11 (vonDritterParteiVeranlasst : Bool) : Bool :=
  vonDritterParteiVeranlasst

/-- Art. 12 Abs. 1–4: Sachverhalt zur Aufnahme personenbezogener Daten in ein öffentliches
    Teilnehmerverzeichnis. -/
structure TeilnehmerverzeichnisLageArt12 where
  teilnehmerArt : TeilnehmerArt
  /-- Abs. 1: Kostenlose Vorabinformation über Zwecke und eingebettete Suchfunktionen
      (z. B. Umkehrsuche, ErwG 38). -/
  kostenloseVorabinfoInklSuchfunktionen : Bool
  /-- Abs. 2: Teilnehmer hat Gelegenheit erhalten, Aufnahme und Umfang festzulegen und hat
      zugestimmt/aufgenommen werden wollen. -/
  teilnehmerFestlegungZurAufnahme : Option Bool
  /-- Abs. 2 Satz 2: Nicht-Aufnahme, Prüfung, Berichtigung und Streichung gebührenfrei. -/
  gebuehrenfreieKontrolleUndLoeschung : Bool
  /-- Abs. 3: Dient das Verzeichnis anderen Zwecken als der Namenssuche (z. B. Umkehrsuche)? -/
  zweckUeberNamenssucheHinaus : Bool
  /-- Abs. 3: Verlangt der Mitgliedstaat hierfür eine zusätzliche Einwilligung? -/
  mitgliedstaatVerlangtZusaetzlicheEinwilligung : Bool
  /-- Abs. 3: Wurde diese zusätzliche Einwilligung erteilt? -/
  zusaetzlicheEinwilligungErteilt : Option Bool
deriving DecidableEq, Repr

/-- Art. 12 Abs. 1–4: Ist die Aufnahme in das öffentliche Teilnehmerverzeichnis nach unionsrechtlichen
    Mindestvorgaben des Art. 12 zulässig?
    Beachte Art. 12 Abs. 4: Abs. 1 und 2 gelten unmittelbar nur für **natürliche Personen**; für
    **juristische Personen** bleibt der Schutzstandard dem nationalen Recht überlassen (`.offen`). -/
def verzeichnisAufnahmeZulaessigArt12 (v : TeilnehmerverzeichnisLageArt12) : Ergebnis :=
  match v.teilnehmerArt with
  | .juristischePerson => .offen
  | .natuerlichePerson =>
    if !v.kostenloseVorabinfoInklSuchfunktionen || !v.gebuehrenfreieKontrolleUndLoeschung then .nein
    else
      let basis := optionBoolZuErgebnis v.teilnehmerFestlegungZurAufnahme
      if v.zweckUeberNamenssucheHinaus && v.mitgliedstaatVerlangtZusaetzlicheEinwilligung then
        ergebnisUnd basis (optionBoolZuErgebnis v.zusaetzlicheEinwilligungErteilt)
      else basis

/-! ## Schwellen-, Grenz-, Sprach- und Cross-Act-Sätze -/

/-- Beidseitige Fristgrenzen: **24 h** nach Durchführungs-VO (EU) Nr. 611/2013 (Art. 4 Abs. 5)
    vs. **72 h** nach Art. 33 Abs. 1 DSGVO. -/
theorem meldefrist_grenzen_24h_vs_72h :
    innerhalb24hVO611_2013 24 = true ∧
    innerhalb24hVO611_2013 25 = false ∧
    innerhalb72hDSGVOArt33 72 = true ∧
    innerhalb72hDSGVOArt33 73 = false ∧
    -- Stunde 25 ist nach VO 611/2013 verspätet, nach DSGVO Art. 33 aber noch rechtzeitig
    (innerhalb24hVO611_2013 25 = false ∧ innerhalb72hDSGVOArt33 25 = true) := by
  decide

/-- **Cross-Act-Satz (ePrivacy Art. 4 Abs. 3 vs. DSGVO Art. 33 Abs. 1 — Risikoschwellen-Asymmetrie):**
    Bei einer Datenschutzverletzung **ohne voraussichtliches Risiko** (`some false`) besteht nach
    **ePrivacy Art. 4 Abs. 3 UAbs. 1** gleichwohl eine zwingende Behördenmeldepflicht (`.ja`),
    während **DSGVO Art. 33 Abs. 1** die Meldepflicht ausschließt (`.nein`). -/
theorem art4_3_strenger_als_dsgvo_art33_ohne_risikoschwelle :
    let keinRisikoFall : DatenschutzverletzungLage :=
      { verletzungLiegtVor := true,
        risikoFuerRechteFreiheitenDSGVO := some false,
        beeintraechtigungDatenOderPrivatsphaereEPrivacy := some false,
        hohesRisikoDSGVOArt34 := some false,
        schutzmassnahme := .keine,
        zurZufriedenheitBehoerdeNachgewiesen := some false,
        behoerdenAufforderungZurBenachrichtigung := false,
        nachfolgendeRisikobeseitigungDSGVO := false,
        unverhaeltnismaessigerAufwandMitBekanntmachungDSGVO := false }
    behoerdenMeldepflichtEPrivacyArt4Abs3 keinRisikoFall = .ja ∧
    behoerdenMeldepflichtDSGVOArt33 keinRisikoFall = .nein := by
  decide

/-- **Sprachabweichung (`S`) in Art. 4 Abs. 3 UAbs. 3 Satz 2 (DE „verschlüsseln“ vs. EN „render
    the data unintelligible“) & Cross-Act-Divergenz zu DSGVO Art. 34 Abs. 1 und 3:**
    1. Bei sonstiger Unverständlichmachung ohne Verschlüsselung (z. B. kryptografischem Salted-Hash)
       befreit der deutsche Wortlaut nicht (`.ja` = Benachrichtigungspflicht besteht fort), während
       der englische Wortlaut befreit (`.nein`).
    2. Bei moderater Beeinträchtigung ohne „hohes Risiko“ oder bei fehlender behördlicher
       Vorab-Zufriedenheit bzw. bei nachträglicher Risikobeseitigung (Art. 34 Abs. 3 Buchst. b)
       verpflichtet ePrivacy Art. 4 Abs. 3 zur Benachrichtigung (`.ja`), während DSGVO Art. 34
       keine Benachrichtigung verlangt (`.nein`). -/
theorem art4_3_sprachabweichung_und_dsgvo_art34_vergleich :
    let gehashteDatenFall : DatenschutzverletzungLage :=
      { verletzungLiegtVor := true,
        risikoFuerRechteFreiheitenDSGVO := some true,
        beeintraechtigungDatenOderPrivatsphaereEPrivacy := some true,
        hohesRisikoDSGVOArt34 := some true,
        schutzmassnahme := .sonstigeUnverstaendlichMachungOhneVerschluesselung,
        zurZufriedenheitBehoerdeNachgewiesen := some true,
        behoerdenAufforderungZurBenachrichtigung := false,
        nachfolgendeRisikobeseitigungDSGVO := false,
        unverhaeltnismaessigerAufwandMitBekanntmachungDSGVO := false }
    let moderatesRisikoFall : DatenschutzverletzungLage :=
      { gehashteDatenFall with
        hohesRisikoDSGVOArt34 := some false,
        schutzmassnahme := .keine }
    let nachtraeglichBeseitigtFall : DatenschutzverletzungLage :=
      { gehashteDatenFall with
        schutzmassnahme := .keine,
        nachfolgendeRisikobeseitigungDSGVO := true }
    -- Sprachabweichung DE vs. EN bei Unverständlichmachung ohne Verschlüsselung
    teilnehmerBenachrichtigungPflichtEPrivacyArt4Abs3 .deWortlautVerschluesselung gehashteDatenFall = .ja ∧
    teilnehmerBenachrichtigungPflichtEPrivacyArt4Abs3 .enUnverstaendlichMachen gehashteDatenFall = .nein ∧
    betroffenenBenachrichtigungPflichtDSGVOArt34 gehashteDatenFall = .nein ∧
    -- Echte Verschlüsselung + Behördenzufriedenheit befreit in beiden Lesarten
    teilnehmerBenachrichtigungPflichtEPrivacyArt4Abs3 .deWortlautVerschluesselung
      { gehashteDatenFall with schutzmassnahme := .verschluesselung } = .nein ∧
    -- Aber ohne Behördenzufriedenheit bleibt ePrivacy-Pflicht bestehen, während DSGVO Art. 34 befreit!
    teilnehmerBenachrichtigungPflichtEPrivacyArt4Abs3 .deWortlautVerschluesselung
      { gehashteDatenFall with schutzmassnahme := .verschluesselung,
                               zurZufriedenheitBehoerdeNachgewiesen := some false } = .ja ∧
    betroffenenBenachrichtigungPflichtDSGVOArt34
      { gehashteDatenFall with schutzmassnahme := .verschluesselung,
                               zurZufriedenheitBehoerdeNachgewiesen := some false } = .nein ∧
    -- Moderates Risiko (kein „hohes Risiko“) & nachträgliche Risikobeseitigung: ePrivacy .ja vs. DSGVO .nein
    teilnehmerBenachrichtigungPflichtEPrivacyArt4Abs3 .enUnverstaendlichMachen moderatesRisikoFall = .ja ∧
    betroffenenBenachrichtigungPflichtDSGVOArt34 moderatesRisikoFall = .nein ∧
    teilnehmerBenachrichtigungPflichtEPrivacyArt4Abs3 .enUnverstaendlichMachen nachtraeglichBeseitigtFall = .ja ∧
    betroffenenBenachrichtigungPflichtDSGVOArt34 nachtraeglichBeseitigtFall = .nein := by
  decide

/-- Cross-Act-Brücke zu `EuLawLean.DSGVO.HaftungUndBussgeld`: Ein Verstoß gegen DSGVO Art. 33–34
    fällt in Bußgeldstufe 1 (10 Mio. EUR / 2 % Umsatz), während ePrivacy Art. 4 Abs. 3 durch
    nationale Sanktionen nach Art. 15a ohne unionsrechtliche Höchstgrenze geahndet wird. -/
theorem art4_3_vs_dsgvo_art83_bussgeldstufe :
    EuLawLean.DSGVO.VerstossKategorieArt83.pflichtenVerantwortlicherOderAuftragsverarbeiter.stufe =
      .stufe1 ∧
    EuLawLean.DSGVO.art83GeldbusseZulaessig .stufe1 true 10_000_000 500_000_000 = .offen ∧
    EuLawLean.DSGVO.art83GeldbusseZulaessig .stufe1 true 10_000_001 500_000_000 = .nein := by
  decide

/-- Art. 6: Verkehrsdaten — Löschpflicht nach Übertragung, Abrechnungsfrist-Grenze,
    Einwilligung + Vorabinformation + Widerrufsrecht für Marketing/Zusatznutzen. -/
theorem art6_verkehrsdaten_beispiele :
    let gueltigeEinw : EinwilligungsLage :=
      { aktiveBestaetigendeHandlung := true, vorangekreuztesKaestchen := false,
        freiwilligFuerBestimmtenFall := some true, klarUndUmfassendInformiert := some true,
        widerrufen := false }
    let basis : VerkehrsdatenLageArt6 :=
      { zweck := .nachrichtenuebertragung,
        anonymisiert := false,
        uebertragungAbgeschlossen := true,
        abrechnungsOderAnfechtungsfristAbgelaufen := false,
        vorherigeMitteilungArt6Abs4 := true,
        einwilligung := some gueltigeEinw,
        aufErforderlichesMassUndZeitraumBeschraenkt := some true,
        nurZustaendigeWeisungsgebundenePersonenArt6Abs5 := true,
        nationaleErmaechtigungArt15Abs1 := some false }
    -- Nach Abschluss der Übertragung: nicht mehr zulässig (.nein), außer anonymisiert (.ja)
    verkehrsdatenVerarbeitungZulaessigArt6 basis = .nein ∧
    verkehrsdatenVerarbeitungZulaessigArt6 { basis with anonymisiert := true } = .ja ∧
    -- Abrechnung: vor Fristablauf .ja, nach Fristablauf .nein
    verkehrsdatenVerarbeitungZulaessigArt6
      { basis with zweck := .gebuehrenabrechnungOderZusammenschaltung } = .ja ∧
    verkehrsdatenVerarbeitungZulaessigArt6
      { basis with zweck := .gebuehrenabrechnungOderZusammenschaltung,
                   abrechnungsOderAnfechtungsfristAbgelaufen := true } = .nein ∧
    -- Vermarktung/Zusatznutzen: mit Info + Einwilligung .ja; nach Widerruf oder ohne Abs.-4-Info .nein
    verkehrsdatenVerarbeitungZulaessigArt6
      { basis with zweck := .vermarktungElektronischerKommunikationsdienste } = .ja ∧
    verkehrsdatenVerarbeitungZulaessigArt6
      { basis with zweck := .vermarktungElektronischerKommunikationsdienste,
                   einwilligung := some { gueltigeEinw with widerrufen := true } } = .nein ∧
    verkehrsdatenVerarbeitungZulaessigArt6
      { basis with zweck := .dienstMitZusatznutzen,
                   vorherigeMitteilungArt6Abs4 := false } = .nein ∧
    -- Abs. 5: Unzuständige Person sperrt selbst bei Einwilligung (.nein)
    verkehrsdatenVerarbeitungZulaessigArt6
      { basis with zweck := .dienstMitZusatznutzen,
                   nurZustaendigeWeisungsgebundenePersonenArt6Abs5 := false } = .nein := by
  decide

/-- Art. 9 & Art. 10: Standortdaten-Verarbeitung, zeitweise Untersagung pro Verbindung (Abs. 2),
    sowie Notrufdurchbrechung (Art. 10 Buchst. b) vs. bloße Fangschaltung (Art. 10 Buchst. a). -/
theorem art9_art10_standortdaten_und_notruf :
    let gueltigeEinw : EinwilligungsLage :=
      { aktiveBestaetigendeHandlung := true, vorangekreuztesKaestchen := false,
        freiwilligFuerBestimmtenFall := some true, klarUndUmfassendInformiert := some true,
        widerrufen := false }
    let basis : StandortdatenLageArt9 :=
      { anonymisiert := false,
        erforderlichFuerDienstMitZusatznutzen := some true,
        vorherigeMitteilungInklDritteArt9Abs1 := true,
        einwilligung := some gueltigeEinw,
        zeitweiseUntersagungArt9Abs2 := false,
        nurBeauftragtePersonenArt9Abs3 := true,
        ausnahmeArt10 := .keine,
        nationaleErmaechtigungArt15Abs1 := some false }
    -- Regulär mit Einwilligung und Info → .ja
    standortdatenVerarbeitungZulaessigArt9 basis = .ja ∧
    -- Zeitweise Untersagung pro Verbindung (Art. 9 Abs. 2) sperrt trotz erteilter Einwilligung → .nein
    standortdatenVerarbeitungZulaessigArt9 { basis with zeitweiseUntersagungArt9Abs2 := true } = .nein ∧
    -- Art. 10 Buchst. b (Notruf): überwindet zeitweise Untersagung UND fehlende Einwilligung → .ja
    standortdatenVerarbeitungZulaessigArt9
      { basis with einwilligung := none, zeitweiseUntersagungArt9Abs2 := true,
                   ausnahmeArt10 := .notrufeinrichtung_b } = .ja ∧
    -- Art. 10 Buchst. a (Fangschaltung): hebt CLI-Unterdrückung auf, NICHT aber Standortdatensperre!
    cliUnterdrueckungAufhebbarArt10 .boeswilligeOderBelaestigendeAnrufe_a = true ∧
    standortdatenVerarbeitungZulaessigArt9
      { basis with einwilligung := none,
                   ausnahmeArt10 := .boeswilligeOderBelaestigendeAnrufe_a } = .nein := by
  decide

/-- Art. 8 Abs. 5, Art. 11 und Art. 12: Richtungsasymmetrie bei Drittlandanrufen, Abstellrecht bei
    automatischer Anrufweiterschaltung sowie Schutzasymmetrie in Teilnehmerverzeichnissen
    (natürliche vs. juristische Personen nach Art. 12 Abs. 4). -/
theorem art8_art11_art12_beispiele :
    let verzeichnisBasis : TeilnehmerverzeichnisLageArt12 :=
      { teilnehmerArt := .natuerlichePerson,
        kostenloseVorabinfoInklSuchfunktionen := true,
        teilnehmerFestlegungZurAufnahme := some true,
        gebuehrenfreieKontrolleUndLoeschung := true,
        zweckUeberNamenssucheHinaus := true,
        mitgliedstaatVerlangtZusaetzlicheEinwilligung := true,
        zusaetzlicheEinwilligungErteilt := some false }
    -- Art. 8 Abs. 5: Abs. 1 gilt für EU→Drittland, Abs. 2–4 für Drittland→EU
    rufnummernRechtGiltInRichtungArt8 .unterdrueckungAnruferCLI_Abs1 .ausUnionInDrittland true = true ∧
    rufnummernRechtGiltInRichtungArt8 .unterdrueckungAnruferCLI_Abs1 .ausDrittlandInUnion true = false ∧
    rufnummernRechtGiltInRichtungArt8 .abweisungAnonymerAnrufe_Abs3 .ausDrittlandInUnion true true = true ∧
    rufnummernRechtGiltInRichtungArt8 .abweisungAnonymerAnrufe_Abs3 .ausDrittlandInUnion true false = false ∧
    -- Art. 11: Abstellrecht nur bei durch Dritte veranlasster Weiterleitung
    abstellrechtAnrufweiterschaltungArt11 true = true ∧
    abstellrechtAnrufweiterschaltungArt11 false = false ∧
    -- Art. 12 Abs. 3–4: Umkehrsuche ohne zusätzliche MS-Einwilligung → .nein; juristische Person → .offen
    verzeichnisAufnahmeZulaessigArt12 verzeichnisBasis = .nein ∧
    verzeichnisAufnahmeZulaessigArt12 { verzeichnisBasis with zusaetzlicheEinwilligungErteilt := some true } = .ja ∧
    verzeichnisAufnahmeZulaessigArt12 { verzeichnisBasis with teilnehmerArt := .juristischePerson } = .offen := by
  decide

end EuLawLean.ePrivacy
