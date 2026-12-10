import EuLawLean.ePrivacy.GeltungUndVertraulichkeit
import EuLawLean.DSGVO.FristenUndAuskunft
import EuLawLean.DSGVO.HaftungUndBussgeld

/-!
# ePrivacy-Richtlinie: Datensicherheit, Meldepflicht, Verkehrs-, Standort- und Verzeichnisdaten (Art. 4, 6–12 RL 2002/58/EG & VO (EU) Nr. 611/2013)

Fassung: Konsolidierte Fassung vom 19. 12. 2009 (`02002L0058-20091219`, Stand `002.007`) der
Richtlinie 2002/58/EG; unmittelbar geltende Durchführungsverordnung (EU) Nr. 611/2013 der
Kommission vom 24. Juni 2013 (`32013R0611`, in Kraft seit 25. 8. 2013, ABl. L 173/2) für Art. 2
Abs. 1–3 und Art. 4 Abs. 1–2; ergänzend Erstfassung ABl. L 201 vom 31. 7. 2002 (`32002L0058`)
ausschließlich für Erwägungsgründe (ErwG 35, 38).
Querverweise zur DSGVO stützen sich auf `02016R0679-20160504` (`EuLawLean.DSGVO.FristenUndAuskunft`
und `EuLawLean.DSGVO.HaftungUndBussgeld`).

Quellen- und Systemhinweise (streng anhand `02002L0058-20091219` und `32013R0611`):
* **Verbindliche Konkretisierung von Art. 4 Abs. 3 UAbs. 3 durch VO (EU) Nr. 611/2013 (Art. 4
  Abs. 1–2, in Kraft seit 25. 8. 2013):**
  Zwar übersetzt die deutsche Fassung des Art. 4 Abs. 3 UAbs. 3 Satz 2 RL 2002/58/EG „render the
  data unintelligible“ verengend mit „verschlüsseln die Daten“; seit dem 25. 8. 2013 gilt jedoch
  unmittelbar in allen Mitgliedstaaten **Art. 4 Abs. 1–2 VO (EU) Nr. 611/2013** („unverständlich
  gemacht werden“). Danach sind Daten unverständlich, wenn sie entweder (a) sicher mit einem
  Standardalgorithmus verschlüsselt sind **oder** (b) durch einen mit einer **kryptografischen
  verschlüsselten Standard-Hash-Funktion** (keyed cryptographic hash mit geheimem Schlüssel)
  berechneten Hash-Wert ersetzt wurden — jeweils unter der Voraussetzung, dass der Schlüssel
  unkompromittiert und mit derzeit verfügbaren technischen Mitteln nicht ermittelbar ist. Ein
  bloßer ungeschlüsselter oder nur gesalzener Hash ohne geheimen Schlüssel genügt Art. 4 Abs. 2
  Buchst. b **nicht**. Eine freie Lesartwahl für einen bloßen DE-Wortlaut besteht angesichts der
  unmittelbar verbindlichen Verordnung nicht.
* **Strukturelle Verschärfung gegenüber DSGVO Art. 33–34 (Art. 95 DSGVO *lex specialis*):**
  1. **Keine Risikoschwelle bei Behördenmeldung (Art. 4 Abs. 3 UAbs. 1 RL 2002/58/EG, Art. 2
     Abs. 1 VO (EU) Nr. 611/2013 vs. Art. 33 Abs. 1 DSGVO):** Telekommunikationsbetreiber müssen
     *alle* Verletzungen des Schutzes personenbezogener Daten unverzüglich an die nationale Behörde
     melden — anders als nach Art. 33 Abs. 1 DSGVO gibt es keine Ausnahme für Verletzungen, die
     voraussichtlich nicht zu einem Risiko führen.
  2. **Fristen- und Stufenmodell (Art. 2 Abs. 2–3 VO (EU) Nr. 611/2013 vs. Art. 33 Abs. 1 DSGVO):**
     Art. 2 Abs. 2 VO (EU) Nr. 611/2013 verlangt die Benachrichtigung binnen **24 Stunden** nach
     Feststellung *„soweit dies möglich ist“* (keine starre Ausschlussfrist bei objektiver
     Unmöglichkeit, jedoch unter Fortgeltung des Unverzüglichkeitsgebots aus Art. 4 Abs. 3 UAbs. 1
     RL 2002/58/EG bzw. der schnellstmöglichen Nachholung → `.offen`) und eröffnet in **Art. 2
     Abs. 3** ein zweistufiges Verfahren (Erstbenachrichtigung binnen 24 h + zweite Benachrichtigung
     spätestens binnen **3 Tagen** bzw. bei weiterer Unmöglichkeit Übermittlung der vorliegenden
     Angaben mit Begründung), während Art. 33 Abs. 1 DSGVO **72 Stunden** vorsieht.
  3. **Niedrigere Schwelle und engere Ausnahmen bei Betroffenenbenachrichtigung (Art. 4 Abs. 3
     UAbs. 2–3 RL 2002/58/EG, Art. 4 Abs. 1–2 VO (EU) Nr. 611/2013 vs. Art. 34 Abs. 1 und 3 DSGVO):**
     Art. 4 Abs. 3 UAbs. 2 greift bereits bei wahrscheinlicher Beeinträchtigung personenbezogener
     Daten oder der Privatsphäre (nicht erst bei „hohem Risiko“), verlangt für die Ausnahme einen
     Nachweis „zur Zufriedenheit der zuständigen nationalen Behörde“ sowie die engen Kriterien des
     Art. 4 Abs. 2 VO (EU) Nr. 611/2013 und kennt keine Entsprechung zu Art. 34 Abs. 3 Buchst. b
     DSGVO (nachträgliche Risikobeseitigung) sowie keine endgültige Befreiung nach Art. 34 Abs. 3
     Buchst. c DSGVO (unverhältnismäßiger Aufwand mit öffentlicher Bekanntmachung): **Art. 3
     Abs. 7 VO (EU) Nr. 611/2013** gestattet bei trotz aller zumutbaren Anstrengungen nicht
     ermittelbaren Personen lediglich eine **übergangsweise** Bekanntmachung in großen Medien bei
     fortbestehender Ermittlungs- und Einzelbenachrichtigungspflicht, und **Art. 3 Abs. 5 VO (EU)
     Nr. 611/2013** erlaubt unter außergewöhnlichen Umständen nur einen **Aufschub** mit Zustimmung
     der zuständigen Behörde. Im DSGVO-Referenzmodell erfordert Art. 34 Abs. 3 Buchst. a
     ausdrücklich geprüfte wirksame technisch-organisatorische Vorkehrungen (`Option Bool`, kein
     pauschaler Durchwink-Automatismus).

Modelliert:
* **Art. 4 Abs. 1–5 RL 2002/58/EG & Art. 2 Abs. 1–3, Art. 4 Abs. 1–2 VO (EU) Nr. 611/2013:**
  Sicherheitsmaßnahmen (inkl. drei zwingender Mindestziele nach Abs. 1a), Unterrichtung bei
  besonderem Netzsicherheitsrisiko (Abs. 2), Behörden- und Teilnehmerbenachrichtigung samt
  24-h- und 3-Tage-Stufenmodell („soweit dies möglich ist“), verbindlicher Schutzmaßnahmen-Prüfung
  nach Art. 4 Abs. 2 VO (EU) Nr. 611/2013, Mindestinhalten, behördlicher Anordnungsbefugnis,
  Verzeichnispflicht (Abs. 4 UAbs. 2) sowie Cross-Act-Vergleich mit Art. 33, 34 und Art. 83 Abs. 4
  Buchst. a DSGVO.
* **Art. 6 Abs. 1–6:** Verkehrsdaten — Löschungs- und Anonymisierungspflicht nach
  Übertragungsabschluss (Abs. 1), Ausnahme für Gebührenabrechnung und Zusammenschaltung bis zum
  Fristablauf (Abs. 2), Vermarktung und Dienste mit Zusatznutzen nur mit vorheriger Information
  (Abs. 4) und jederzeit widerruflicher Einwilligung (Abs. 3), Personenkreisbeschränkung (Abs. 5)
  und Streitbeilegungsgremien unter gesetzlicher Rechtmäßigkeitsvoraussetzung (Abs. 6).
* **Art. 7 Abs. 1–2:** Recht der Teilnehmer auf Rechnungen ohne Einzelgebührennachweis sowie
  Vertraulichkeitsausgleich bei Einzelgebührennachweisen (Abs. 2).
* **Art. 8 Abs. 1–6 & Art. 10:** Rufnummernanzeige des Anrufers (CLI) und Angerufenen (COLI),
  Unterdrückungs- und Abweisungsrechte (ohne versteckten Default für `cliVorVerbindungsaufbau`),
  Drittland-Richtungsasymmetrie (Abs. 5) sowie die beiden Durchbrechungen nach Art. 10 Buchst. a
  (Fangschaltung bei böswilligen/belästigenden Anrufen) und Buchst. b (Notrufdienste: Aufhebung
  von CLI-Unterdrückung und Standortdaten-Sperre unter ausdrücklichen Tatbestandsvoraussetzungen).
* **Art. 9 Abs. 1–3:** Andere Standortdaten als Verkehrsdaten (nur anonymisiert oder mit
  informierter, jederzeit widerruflicher Einwilligung für Dienste mit Zusatznutzen; zwingende
  einfache und gebührenfreie zeitweise Untersagung pro Verbindung oder Nachricht nach Abs. 2;
  Auftrags- und Maßbeschränkung nach Abs. 3; Notrufdurchbrechung nach Art. 10 Buchst. b).
* **Art. 11:** Anspruch des Teilnehmers auf einfaches und gebührenfreies Abstellen fremdveranlasster
  automatischer Anrufweiterschaltung.
* **Art. 12 Abs. 1–4:** Öffentliche Teilnehmerverzeichnisse — kostenlose Vorabinformation inkl.
  Suchfunktionen (Umkehrsuche, ErwG 38), kostenloses Bestimmungs-, Prüf-, Berichtigungs- und
  Löschungsrecht für natürliche Personen, mitgliedstaatliche Option zusätzlicher Einwilligung
  (Abs. 3) sowie Schutzasymmetrie gegenüber juristischen Personen (Abs. 4).

Nicht modelliert:
* Einzelne Inhaltsfelder der Anhänge I und II der VO (EU) Nr. 611/2013, die grenzübergreifende
  Behördenunterrichtung nach Art. 2 Abs. 5, der behördlich genehmigte Benachrichtigungsaufschub
  nach Art. 3 Abs. 5 sowie die übergangsweise Medien-Bekanntmachung nach Art. 3 Abs. 7 VO (EU)
  Nr. 611/2013.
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

def art7_2 : Zitat := zitat "02002L0058-20091219" "Art. 7 Abs. 2"
  "Die Mitgliedstaaten wenden innerstaatliche Vorschriften an, um das Recht der Teilnehmer, \
  Einzelgebührennachweise zu erhalten, und das Recht anrufender Nutzer und angerufener Teilnehmer \
  auf Vertraulichkeit miteinander in Einklang zu bringen, indem sie beispielsweise sicherstellen, \
  dass diesen Nutzern und Teilnehmern genügend andere, den Schutz der Privatsphäre fördernde \
  Methoden für die Kommunikation oder Zahlungen zur Verfügung stehen."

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

def vo611_art2_1_3 : Zitat := zitat "32013R0611" "Art. 2 Abs. 1–3"
  "(1) Der Betreiber benachrichtigt die zuständige nationale Behörde von allen Verletzungen des \
  Schutzes personenbezogener Daten. (2) Der Betreiber benachrichtigt die zuständige nationale \
  Behörde von der Verletzung des Schutzes personenbezogener Daten binnen 24 Stunden nach \
  Feststellung der Verletzung, soweit dies möglich ist. In seiner Benachrichtigung der zuständigen \
  nationalen Behörde macht der Betreiber die in Anhang I aufgeführten Angaben. Eine Verletzung des \
  Schutzes personenbezogener Daten gilt als festgestellt, sobald der Betreiber vom Auftreten einer \
  Sicherheitsverletzung, die zu einer Verletzung des Schutzes personenbezogener Daten geführt hat, \
  hinreichende Kenntnis insoweit erlangt hat, dass er eine sinnvolle Benachrichtigung nach den \
  Vorschriften dieser Verordnung vornehmen kann. (3) Falls nicht alle in Anhang I aufgeführten \
  Angaben vorliegen und eine weitere Untersuchung der Verletzung des Schutzes personenbezogener \
  Daten erforderlich ist, kann der Betreiber zunächst binnen 24 Stunden nach Feststellung der \
  Verletzung eine Erstbenachrichtigung der zuständigen nationalen Behörde vornehmen. Diese \
  Erstbenachrichtigung der zuständigen nationalen Behörde muss die in Anhang I Abschnitt 1 \
  aufgeführten Angaben enthalten. Anschließend nimmt der Betreiber so bald wie möglich, spätestens \
  aber binnen drei Tagen nach der Erstbenachrichtigung, eine zweite Benachrichtigung der \
  zuständigen nationalen Behörde vor. Diese zweite Benachrichtigung muss die in Anhang I \
  Abschnitt 2 aufgeführten Angaben enthalten und die bereits zuvor gemachten Angaben gegebenenfalls \
  aktualisieren. Ist der Betreiber trotz seiner Nachforschungen nicht in der Lage, alle diese \
  Angaben binnen drei Tagen nach der Erstbenachrichtigung zu machen, übermittelt er der zuständigen \
  nationalen Behörde alle Angaben, die ihm innerhalb des genannten Zeitraums vorliegen, und eine \
  Begründung für die verspätete Mitteilung der verbleibenden Angaben. Der Betreiber muss der \
  zuständigen nationalen Behörde so bald wie möglich die verbleibenden Angaben mitteilen und die \
  bereits zuvor gemachten Angaben aktualisieren."

def vo611_art4_1_2 : Zitat := zitat "32013R0611" "Art. 4 Abs. 1–2"
  "(1) Abweichend von Artikel 3 Absatz 1 braucht der Betreiber die betroffenen Teilnehmer oder \
  Personen nicht von einer Verletzung des Schutzes personenbezogener Daten zu benachrichtigen, wenn \
  er zur Zufriedenheit der zuständigen nationalen Behörde nachgewiesen hat, dass er geeignete \
  technische Schutzmaßnahmen getroffen hat und dass diese Maßnahmen auf die von der \
  Sicherheitsverletzung betroffenen Daten angewendet wurden. Durch diese technischen \
  Schutzmaßnahmen müssen die Daten für alle Personen, die nicht zum Zugriff auf die Daten befugt \
  sind, unverständlich gemacht werden. (2) Daten gelten als unverständlich, wenn a) sie auf sichere \
  Weise mit einem Standardalgorithmus verschlüsselt worden sind, der zur Entschlüsselung verwendete \
  Schlüssel durch keine Sicherheitsverletzung beeinträchtigt ist und der zur Entschlüsselung \
  verwendete Schlüssel so generiert wurde, dass er von Personen, die zum Zugriff auf den Schlüssel \
  nicht befugt sind, mit derzeit verfügbaren technischen Mitteln nicht ermittelt werden kann, oder \
  b) sie durch ihren mit einer kryptografischen verschlüsselten Standard-Hash-Funktion berechneten \
  Hash-Wert ersetzt worden sind, der zum Daten-Hashing verwendete Schlüssel durch keine \
  Sicherheitsverletzung beeinträchtigt ist und der zum Daten-Hashing verwendete Schlüssel so \
  generiert wurde, dass er von Personen, die zum Zugriff auf den Schlüssel nicht befugt sind, mit \
  derzeit verfügbaren technischen Mitteln nicht ermittelt werden kann."

def vo611_art7 : Zitat := zitat "32013R0611" "Art. 7"
  "Diese Verordnung tritt am 25. August 2013 in Kraft. Diese Verordnung ist in allen ihren Teilen \
  verbindlich und gilt unmittelbar in jedem Mitgliedstaat."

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

/-- Fristgrenze der Erst- bzw. Vollbenachrichtigung nach **Art. 2 Abs. 2 VO (EU) Nr. 611/2013**
    (gestützt auf Art. 4 Abs. 5 ePrivacy-RL, in Kraft seit 25. 8. 2013): 24 Stunden ab Feststellung
    der Verletzung, *„soweit dies möglich ist“*. -/
def meldefristStundenVO611_2013 : Nat := 24

/-- Fristgrenze der zweiten Benachrichtigung nach **Art. 2 Abs. 3 VO (EU) Nr. 611/2013**:
    spätestens binnen **3 Tagen** nach der Erstbenachrichtigung (sofern weitere Untersuchung
    erforderlich ist). -/
def zweiteMeldefristTageVO611_2013 : Nat := 3

/-- Fristgrenze des Art. 33 Abs. 1 DSGVO: 72 Stunden ab Bekanntwerden der Verletzung
    („möglichst binnen 72 Stunden“, sonst mit Begründung). -/
def meldefristStundenDSGVOArt33 : Nat := 72

/-- Sachverhalt zur Fristprüfung der Behördenmeldung nach **Art. 2 Abs. 2–3 VO (EU) Nr. 611/2013**. -/
structure MeldefristLageVO611Art2 where
  /-- Stunden zwischen Feststellung der Verletzung (Art. 2 Abs. 2 UAbs. 3) und Erst- oder Vollmeldung. -/
  stundenBisErstmeldung : Nat
  /-- Art. 2 Abs. 2: War die Meldung binnen 24 Stunden möglich („soweit dies möglich ist“)? -/
  binnen24hMoeglich : Option Bool
  /-- Art. 2 Abs. 3: Erfolgt mangels Vorliegens aller Anhang-I-Angaben eine zweistufige Meldung
      (Erstbenachrichtigung mit Anhang I Abschn. 1 + zweite Benachrichtigung mit Abschn. 2)? -/
  zweistufigeMeldungArt2Abs3 : Bool
  /-- Tage zwischen Erstbenachrichtigung und zweiter Benachrichtigung (Art. 2 Abs. 3: ≤ 3 Tage). -/
  tageBisZweiteMeldung : Nat
  /-- Art. 2 Abs. 3 UAbs. 2: Waren alle verbleibenden Angaben trotz Nachforschungen binnen 3 Tagen
      möglich? -/
  zweiteMeldungBinnen3TagenMoeglich : Option Bool
  /-- Art. 2 Abs. 3 UAbs. 2: Wurden bei objektiver Unmöglichkeit binnen 3 Tagen sämtliche
      vorliegenden Angaben samt Begründung für die verspätete Mitteilung übermittelt? -/
  vorliegendeAngabenUndBegruendungUebermittelt : Bool
deriving DecidableEq, Repr

/-- **Art. 2 Abs. 2–3 VO (EU) Nr. 611/2013:** Prüft die Fristwahrung der Behördenmeldung unter
    Berücksichtigung des Möglichkeitsvorbehalts („soweit dies möglich ist“) sowie des zweistufigen
    Benachrichtigungsverfahrens (Erstbenachrichtigung binnen 24 h + zweite Benachrichtigung
    spätestens binnen 3 Tagen bzw. vorliegende Angaben mit Begründung).
    Ist eine Meldung binnen 24 Stunden objektiv nicht möglich (`binnen24hMoeglich = some false`),
    liegt zwar kein automatischer Fristverstoß (`.nein`) vor, die Rechtzeitigkeit bleibt aber wegen
    des fortgeltenden Unverzüglichkeitsgebots (Art. 4 Abs. 3 UAbs. 1 RL 2002/58/EG) bzw. der
    Pflicht zur schnellstmöglichen Nachholung offen (`.offen`), statt beliebige Verspätungen
    bedingungslos als `.ja` freizugeben. -/
def behoerdenMeldungFristgerechtVO611Art2 (m : MeldefristLageVO611Art2) : Ergebnis :=
  let stufe1 : Ergebnis :=
    if m.stundenBisErstmeldung ≤ meldefristStundenVO611_2013 then .ja
    else
      match m.binnen24hMoeglich with
      | some true => .nein
      | some false => .offen
      | none => .offen
  let stufe2 : Ergebnis :=
    if !m.zweistufigeMeldungArt2Abs3 then .ja
    else if m.tageBisZweiteMeldung ≤ zweiteMeldefristTageVO611_2013 then .ja
    else
      match m.zweiteMeldungBinnen3TagenMoeglich with
      | some true => .nein
      | some false =>
        if m.vorliegendeAngabenUndBegruendungUebermittelt then .ja else .nein
      | none => .offen
  ergebnisUnd stufe1 stufe2

/-- Prüft die 72-Stunden-Regelfrist des Art. 33 Abs. 1 DSGVO (unbeschadet verspäteter Meldung mit
    Begründung nach Art. 33 Abs. 1 Satz 2 DSGVO). -/
def innerhalb72hDSGVOArt33 (stundenSeitBekanntwerden : Nat) : Bool :=
  stundenSeitBekanntwerden ≤ meldefristStundenDSGVOArt33

/-- Art der auf die betroffenen Daten angewandten technischen Schutzmaßnahme im Maßstab des
    unmittelbar geltenden **Art. 4 Abs. 1–2 VO (EU) Nr. 611/2013** (in Kraft seit 25. 8. 2013):
    * **Buchst. a (`standardVerschluesselung`):** Sichere Verschlüsselung mit Standardalgorithmus
      + unkompromittierter, nicht ermittelbarer Entschlüsselungsschlüssel.
    * **Buchst. b (`keyedHashMitGeheimemSchluessel`):** Ersetzung durch den mit einer
      **kryptografischen verschlüsselten Standard-Hash-Funktion** (keyed cryptographic hash mit
      geheimem Schlüssel) berechneten Hash-Wert + unkompromittierter, nicht ermittelbarer Schlüssel.
    * Ein bloßer ungeschlüsselter oder lediglich gesalzener Hash **ohne geheimen Schlüssel**
      erfüllt Art. 4 Abs. 2 Buchst. b VO (EU) Nr. 611/2013 **nicht**! -/
inductive TechnischeSchutzmassnahmeArt where
  | keine
  /-- Art. 4 Abs. 2 Buchst. a VO (EU) Nr. 611/2013: sichere Standard-Verschlüsselung. -/
  | standardVerschluesselung (schluesselUnkompromittiertUndSicher : Option Bool)
  /-- Art. 4 Abs. 2 Buchst. b VO (EU) Nr. 611/2013: keyed cryptographic hash mit geheimem Schlüssel. -/
  | keyedHashMitGeheimemSchluessel (schluesselUnkompromittiertUndSicher : Option Bool)
  /-- Ungeschlüsselter oder nur gesalzener Hash ohne geheimen Schlüssel: genügt Art. 4 Abs. 2
      Buchst. b VO (EU) Nr. 611/2013 **nicht**. -/
  | einfacherOderNurGesalzenerHashOhneGeheimschluessel
deriving DecidableEq, Repr

/-- **Art. 4 Abs. 2 VO (EU) Nr. 611/2013:** Gelten die betroffenen Daten als „unverständlich“ für
    alle zum Zugriff nicht befugten Personen? -/
def datenUnverstaendlichNachVO611Art4Abs2 : TechnischeSchutzmassnahmeArt → Ergebnis
  | .keine => .nein
  | .standardVerschluesselung s => optionBoolZuErgebnis s
  | .keyedHashMitGeheimemSchluessel s => optionBoolZuErgebnis s
  | .einfacherOderNurGesalzenerHashOhneGeheimschluessel => .nein

/-- Sachverhalt einer Verletzung des Schutzes personenbezogener Daten zum Vergleich zwischen
    **ePrivacy Art. 4 Abs. 3 & VO (EU) Nr. 611/2013** und **DSGVO Art. 33–34**. -/
structure DatenschutzverletzungLage where
  /-- Liegt eine Verletzung des Schutzes personenbezogener Daten i. S. d. Art. 2 Buchst. i
      (bzw. Art. 4 Nr. 12 DSGVO) vor? -/
  verletzungLiegtVor : Bool
  /-- Führt die Verletzung voraussichtlich zu einem Risiko für Rechte und Freiheiten (Art. 33
      Abs. 1 DSGVO)? Für ePrivacy Art. 4 Abs. 3 UAbs. 1 / Art. 2 Abs. 1 VO 611/2013 unerheblich! -/
  risikoFuerRechteFreiheitenDSGVO : Option Bool
  /-- Ist anzunehmen, dass die personenbezogenen Daten oder die Privatsphäre beeinträchtigt
      werden (Art. 4 Abs. 3 UAbs. 2 ePrivacy-RL / Art. 3 Abs. 1 VO 611/2013)? -/
  beeintraechtigungDatenOderPrivatsphaereEPrivacy : Option Bool
  /-- Hat die Verletzung voraussichtlich ein **hohes** Risiko für persönliche Rechte und Freiheiten
      zur Folge (Art. 34 Abs. 1 DSGVO)? -/
  hohesRisikoDSGVOArt34 : Option Bool
  /-- Angewandte technische Schutzmaßnahme auf die betroffenen Daten (Art. 4 Abs. 2 VO 611/2013). -/
  schutzmassnahme : TechnischeSchutzmassnahmeArt
  /-- Nachweis der Schutzmaßnahme **zur Zufriedenheit der zuständigen nationalen Behörde**
      (Art. 4 Abs. 3 UAbs. 3 ePrivacy-RL, Art. 4 Abs. 1 VO 611/2013 — in Art. 34 Abs. 3 Buchst. a
      DSGVO nicht als behördliche Vorab-Zufriedenheit verlangt!). -/
  zurZufriedenheitBehoerdeNachgewiesen : Option Bool
  /-- Art. 34 Abs. 3 Buchst. a DSGVO: Explizite Prüfung, ob geeignete technische und
      organisatorische Sicherheitsvorkehrungen tatsächlich wirksam getroffen und angewandt wurden
      (kein ungeprüftes Durchwinken beliebiger Maßnahmen!). -/
  technischOrgMassnahmenWirksamDSGVOArt34 : Option Bool
  /-- Aufforderung durch die zuständige nationale Behörde nach Art. 4 Abs. 3 UAbs. 4. -/
  behoerdenAufforderungZurBenachrichtigung : Bool
  /-- Art. 34 Abs. 3 Buchst. b DSGVO: Nachfolgende Maßnahmen beseitigen hohes Risiko
      (keine Entsprechung in ePrivacy Art. 4 Abs. 3!). -/
  nachfolgendeRisikobeseitigungDSGVO : Bool
  /-- Art. 34 Abs. 3 Buchst. c DSGVO: Unverhältnismäßiger Aufwand mit öffentlicher Bekanntmachung
      (im ePrivacy-Regime keine endgültige Befreiung von der Einzelbenachrichtigung: Art. 3 Abs. 7
      VO (EU) Nr. 611/2013 erlaubt bei trotz aller zumutbaren Anstrengungen nicht ermittelbaren
      Personen lediglich eine übergangsweise Medien-Bekanntmachung bei fortbestehender Ermittlungs-
      und Nachbenachrichtigungspflicht; Art. 3 Abs. 5 VO 611/2013 nur einen behördlich genehmigten
      Aufschub). -/
  unverhaeltnismaessigerAufwandMitBekanntmachungDSGVO : Bool
deriving DecidableEq, Repr

/-- **ePrivacy Art. 4 Abs. 3 UAbs. 1 & Art. 2 Abs. 1 VO (EU) Nr. 611/2013:** Besteht eine Pflicht
    zur unverzüglichen Behördenmeldung? Anders als nach Art. 33 Abs. 1 DSGVO besteht **keine
    Risikoschwelle**: jede Verletzung des Schutzes personenbezogener Daten ist meldepflichtig! -/
def behoerdenMeldepflichtEPrivacyArt4Abs3 (v : DatenschutzverletzungLage) : Ergebnis :=
  if v.verletzungLiegtVor then .ja else .nein

/-- **DSGVO Art. 33 Abs. 1 (Referenzmodell):** Besteht eine Pflicht zur Behördenmeldung nach der
    DSGVO? Entfällt, wenn voraussichtlich **kein Risiko** besteht (`some false` → `.nein`). -/
def behoerdenMeldepflichtDSGVOArt33 (v : DatenschutzverletzungLage) : Ergebnis :=
  if !v.verletzungLiegtVor then .nein
  else optionBoolZuErgebnis v.risikoFuerRechteFreiheitenDSGVO

/-- **ePrivacy Art. 4 Abs. 3 UAbs. 2–4 i. V. m. Art. 4 Abs. 1–2 VO (EU) Nr. 611/2013:** Besteht eine
    Pflicht zur Benachrichtigung des betroffenen Teilnehmers bzw. der Person?
    * Bei behördlicher Aufforderung (UAbs. 4): stets `.ja` (sofern Verletzung vorliegt).
    * Ansonsten: bei wahrscheinlicher Beeinträchtigung von Daten oder Privatsphäre (UAbs. 2),
      sofern nicht die verbindliche Ausnahme des Art. 4 Abs. 1–2 VO (EU) Nr. 611/2013 greift
      (Standard-Verschlüsselung nach Buchst. a **oder** keyed cryptographic hash mit geheimem
      Schlüssel nach Buchst. b bei unkompromittiertem, nicht ermittelbarem Schlüssel **und**
      Nachweis zur Zufriedenheit der zuständigen nationalen Behörde). -/
def teilnehmerBenachrichtigungPflichtEPrivacyArt4Abs3 (v : DatenschutzverletzungLage) : Ergebnis :=
  if !v.verletzungLiegtVor then .nein
  else if v.behoerdenAufforderungZurBenachrichtigung then .ja
  else
    let befreit : Ergebnis :=
      ergebnisUnd
        (datenUnverstaendlichNachVO611Art4Abs2 v.schutzmassnahme)
        (optionBoolZuErgebnis v.zurZufriedenheitBehoerdeNachgewiesen)
    ergebnisUnd
      (optionBoolZuErgebnis v.beeintraechtigungDatenOderPrivatsphaereEPrivacy)
      (ergebnisNicht befreit)

/-- **DSGVO Art. 34 Abs. 3 Buchst. a (Referenzmodell):** Prüft ausdrücklich die tatsächliche
    Eignung und Wirksamkeit der technischen und organisatorischen Sicherheitsvorkehrungen (inkl.
    Schlüsselintegrität bei Verschlüsselung/Keyed-Hash); bei ungeprüfter Eignung (`none`) bleibt
    die Befreiung ehrlich `.offen`. -/
def ausnahmeBuchstADSGVOArt34 (v : DatenschutzverletzungLage) : Ergebnis :=
  match v.schutzmassnahme with
  | .keine => .nein
  | .standardVerschluesselung s =>
    ergebnisUnd (optionBoolZuErgebnis s)
      (optionBoolZuErgebnis v.technischOrgMassnahmenWirksamDSGVOArt34)
  | .keyedHashMitGeheimemSchluessel s =>
    ergebnisUnd (optionBoolZuErgebnis s)
      (optionBoolZuErgebnis v.technischOrgMassnahmenWirksamDSGVOArt34)
  | .einfacherOderNurGesalzenerHashOhneGeheimschluessel =>
    optionBoolZuErgebnis v.technischOrgMassnahmenWirksamDSGVOArt34

/-- **DSGVO Art. 34 Abs. 1 und 3 (Referenzmodell):** Besteht eine Pflicht zur individuellen
    Benachrichtigung der betroffenen Person nach der DSGVO?
    * Erfordert **hohes Risiko** (Abs. 1).
    * Entfällt nur bei tatsächlich geprüften und wirksamen technisch-organisatorischen Vorkehrungen
      (Abs. 3 Buchst. a — ohne behördliche Vorab-Zufriedenheit, bei `none` jedoch ehrlich `.offen`),
      nachfolgender Risikobeseitigung (Buchst. b) oder unverhältnismäßigem Aufwand mit öffentlicher
      Bekanntmachung (Buchst. c). -/
def betroffenenBenachrichtigungPflichtDSGVOArt34 (v : DatenschutzverletzungLage) : Ergebnis :=
  if !v.verletzungLiegtVor then .nein
  else
    let befreit : Ergebnis :=
      if v.nachfolgendeRisikobeseitigungDSGVO ||
         v.unverhaeltnismaessigerAufwandMitBekanntmachungDSGVO then .ja
      else ausnahmeBuchstADSGVOArt34 v
    ergebnisUnd
      (optionBoolZuErgebnis v.hohesRisikoDSGVOArt34)
      (ergebnisNicht befreit)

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
  /-- Abs. 6: Kenntnisnahme durch zuständiges Streitbeilegungsgremium im Einklang mit den
      geltenden Rechtsvorschriften. -/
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
  /-- Abs. 6: Erfolgt die Kenntnisnahme durch ein **zuständiges Gremium** im **Einklang mit den
      geltenden Rechtsvorschriften** zur Streitbeilegung (bei `none` ehrlich `.offen`)? -/
  zustaendigesGremiumUndRechtskonformArt6Abs6 : Option Bool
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
      | .streitbeilegungsgremium =>
        optionBoolZuErgebnis v.zustaendigesGremiumUndRechtskonformArt6Abs6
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

/-- Art. 7 Abs. 1–2: Sachverhalt zur Rechnungsstellung mit oder ohne Einzelgebührennachweis. -/
structure EinzelgebuehrennachweisLageArt7 where
  /-- Handelt es sich um einen **Teilnehmer** (Art. 7 Abs. 1 gilt für Teilnehmer)? -/
  istTeilnehmer : Bool
  /-- Hat der Teilnehmer eine Rechnung **ohne** Einzelgebührennachweis verlangt (Abs. 1)? -/
  verlangtRechnungOhneEinzelnachweis : Bool
  /-- Stellt der Betreiber die Rechnung tatsächlich ohne Einzelgebührennachweis aus? -/
  rechnungOhneEinzelnachweisAusgestellt : Bool
  /-- Abs. 2: Werden bei Ausstellung eines Einzelgebührennachweises die innerstaatlichen Regeln zum
      Vertraulichkeitsschutz anrufender Nutzer und angerufener Teilnehmer gewahrt? -/
  vertraulichkeitAndererNutzerGewahrtArt7Abs2 : Option Bool
deriving DecidableEq, Repr

/-- Art. 7 Abs. 1–2: Entspricht die Rechnungsstellung den Vorgaben des Art. 7?
    Verlangt ein Teilnehmer eine Rechnung ohne Einzelgebührennachweis, muss sie ohne solchen
    ausgestellt werden (Abs. 1); wird ein Einzelgebührennachweis erteilt, ist der Ausgleich mit den
    Vertraulichkeitsrechten anderer Nutzer und Teilnehmer nach Abs. 2 maßgeblich. -/
def rechnungsstellungKonformArt7 (l : EinzelgebuehrennachweisLageArt7) : Ergebnis :=
  if !l.istTeilnehmer then .offen
  else if l.verlangtRechnungOhneEinzelnachweis then
    if l.rechnungOhneEinzelnachweisAusgestellt then .ja else .nein
  else if l.rechnungOhneEinzelnachweisAusgestellt then .ja
  else optionBoolZuErgebnis l.vertraulichkeitAndererNutzerGewahrtArt7Abs2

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
    * Abs. 1 gilt auch für Anrufe **aus der Union in Drittländer**.
    * Abs. 2, 3 und 4 gelten auch für Anrufe **aus Drittländern in die Union**.
    * `cliVorVerbindungsaufbau` ist ein expliziter Pflichtparameter (kein versteckter Default) und
      entscheidet bei Abs. 3 über das Abweisungsrecht. -/
def rufnummernRechtGiltInRichtungArt8 (recht : RufnummernRechtArt8)
    (richtung : AnrufRichtungArt8Abs5) (anzeigeWirdAngeboten : Bool)
    (cliVorVerbindungsaufbau : Bool) : Bool :=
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

/-- Art. 10: Ausnahmen zur Aufhebung der CLI-Unterdrückung bzw. Standortdaten-Sperre — jeweils nur
    unter den ausdrücklichen gesetzlichen Tatbestandsvoraussetzungen (bei `none` ehrlich `.offen`). -/
inductive AusnahmeGrundArt10 where
  | keine
  /-- Buchst. a: Teilnehmerantrag zur Rückverfolgung böswilliger oder belästigender Anrufe im
      Rahmen transparenter Verfahren nach innerstaatlichem Recht (nur vorübergehende Aufhebung der
      CLI-Unterdrückung — KEINE Standortdaten-Durchbrechung!). -/
  | boeswilligeOderBelaestigendeAnrufe_a
      (teilnehmerAntragUndTransparentesVerfahren : Option Bool)
  /-- Buchst. b: Anschlussbezogene Durchbrechung für von einem Mitgliedstaat **anerkannte
      Notrufeinrichtungen** (Polizei, Ambulanz, Feuerwehr) **zum Zwecke der Beantwortung dieser
      Notrufe** im Rahmen transparenter Verfahren (Aufhebung von CLI-Unterdrückung **und**
      Standortdaten-Sperre!). -/
  | notrufeinrichtung_b
      (anerkannteNotrufeinrichtungAnschlussbezogenZurBeantwortung : Option Bool)
deriving DecidableEq, Repr

/-- Art. 10: Darf die Unterdrückung der Rufnummernanzeige (CLI) durchbrochen werden? -/
def cliUnterdrueckungAufhebbarArt10 : AusnahmeGrundArt10 → Ergebnis
  | .keine => .nein
  | .boeswilligeOderBelaestigendeAnrufe_a voraussetzungen =>
    optionBoolZuErgebnis voraussetzungen
  | .notrufeinrichtung_b voraussetzungen =>
    optionBoolZuErgebnis voraussetzungen

/-- Art. 10 Buchst. b: Dürfen Standortdaten trotz fehlender Einwilligung oder zeitweiser Untersagung
    nach Art. 9 Abs. 2 verarbeitet werden? Nur für anerkannte Notrufeinrichtungen bei erfüllten
    gesetzlichen Voraussetzungen (Buchst. b; bei `none` ehrlich `.offen`), **nicht** für bloße
    Fangschaltungen nach Buchst. a! -/
def standortdatenSperreAufhebbarArt10 : AusnahmeGrundArt10 → Ergebnis
  | .notrufeinrichtung_b voraussetzungen =>
    optionBoolZuErgebnis voraussetzungen
  | _ => .nein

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
  let notruf : Ergebnis := standortdatenSperreAufhebbarArt10 s.ausnahmeArt10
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
  ergebnisOder notruf (ergebnisOder regulaer art15)

/-- Art. 11: Sachverhalt zur Abstellmöglichkeit bei fremdveranlasster automatischer
    Anrufweiterschaltung zum Endgerät des Teilnehmers. -/
structure AnrufweiterschaltungLageArt11 where
  /-- Betroffener ist ein Teilnehmer. -/
  istTeilnehmer : Bool
  /-- Wurde die automatische Anrufweiterschaltung zum Endgerät von einer dritten Partei veranlasst? -/
  vonDritterParteiVeranlasst : Bool
  /-- Steht dem Teilnehmer eine einfache Möglichkeit zum Abstellen zur Verfügung? -/
  abstellenAufEinfacheWeiseMoeglich : Option Bool
  /-- Ist das Abstellen für den Teilnehmer gebührenfrei? -/
  abstellenGebuehrenfrei : Bool
deriving DecidableEq, Repr

/-- Art. 11: Genügt die Bereitstellung der Abstellmöglichkeit den Vorgaben des Art. 11?
    Bei von einer dritten Partei veranlasster automatischer Anrufweiterschaltung an einen Teilnehmer
    muss das Abstellen **einfach** (`Option Bool`) und **gebührenfrei** (`Bool`) möglich sein. -/
def anrufweiterschaltungKonformArt11 (a : AnrufweiterschaltungLageArt11) : Ergebnis :=
  if !a.istTeilnehmer || !a.vonDritterParteiVeranlasst then .ja
  else if !a.abstellenGebuehrenfrei then .nein
  else optionBoolZuErgebnis a.abstellenAufEinfacheWeiseMoeglich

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

/-! ## Schwellen-, Grenz- und Cross-Act-Sätze -/

/-- Beidseitige Fristgrenzen: **Art. 2 Abs. 2–3 VO (EU) Nr. 611/2013** (24 h „soweit dies möglich
    ist“ + zweistufige Meldung mit 3-Tage-Frist bzw. Begründung) vs. **72 h** nach Art. 33 Abs. 1
    DSGVO. -/
theorem meldefrist_grenzen_24h_vs_72h :
    let basis : MeldefristLageVO611Art2 :=
      { stundenBisErstmeldung := 24,
        binnen24hMoeglich := some true,
        zweistufigeMeldungArt2Abs3 := false,
        tageBisZweiteMeldung := 0,
        zweiteMeldungBinnen3TagenMoeglich := some true,
        vorliegendeAngabenUndBegruendungUebermittelt := false }
    -- Art. 2 Abs. 2 VO 611/2013: 24 h rechtzeitig (.ja); 25 h bei Möglichkeit verspätet (.nein);
    -- bei Unmöglichkeit („soweit dies möglich ist“) kein automatischer Verstoß, wegen fortgeltendem
    -- Unverzüglichkeitsgebot (Art. 4 Abs. 3 UAbs. 1) jedoch offen (.offen), ebenso bei none
    behoerdenMeldungFristgerechtVO611Art2 basis = .ja ∧
    behoerdenMeldungFristgerechtVO611Art2 { basis with stundenBisErstmeldung := 25 } = .nein ∧
    behoerdenMeldungFristgerechtVO611Art2
      { basis with stundenBisErstmeldung := 25, binnen24hMoeglich := some false } = .offen ∧
    behoerdenMeldungFristgerechtVO611Art2
      { basis with stundenBisErstmeldung := 25, binnen24hMoeglich := none } = .offen ∧
    -- Art. 2 Abs. 3 VO 611/2013: zweistufige Meldung binnen 3 Tagen rechtzeitig (.ja); Tag 4 bei
    -- Möglichkeit verspätet (.nein), bei Unmöglichkeit mit vorliegenden Angaben & Begründung .ja
    behoerdenMeldungFristgerechtVO611Art2
      { basis with zweistufigeMeldungArt2Abs3 := true, tageBisZweiteMeldung := 3 } = .ja ∧
    behoerdenMeldungFristgerechtVO611Art2
      { basis with zweistufigeMeldungArt2Abs3 := true, tageBisZweiteMeldung := 4 } = .nein ∧
    behoerdenMeldungFristgerechtVO611Art2
      { basis with zweistufigeMeldungArt2Abs3 := true, tageBisZweiteMeldung := 4,
                   zweiteMeldungBinnen3TagenMoeglich := some false,
                   vorliegendeAngabenUndBegruendungUebermittelt := true } = .ja ∧
    -- Vergleich mit DSGVO Art. 33 Abs. 1 (72 h): Stunde 25 ist bei Möglichkeit nach VO 611/2013
    -- verspätet, nach DSGVO Art. 33 aber noch innerhalb der 72-Stunden-Regelfrist
    innerhalb72hDSGVOArt33 72 = true ∧
    innerhalb72hDSGVOArt33 73 = false ∧
    (behoerdenMeldungFristgerechtVO611Art2 { basis with stundenBisErstmeldung := 25 } = .nein ∧
      innerhalb72hDSGVOArt33 25 = true) := by
  decide

/-- **Cross-Act-Satz (ePrivacy Art. 4 Abs. 3 vs. DSGVO Art. 33 Abs. 1 — Risikoschwellen-Asymmetrie):**
    Bei einer Datenschutzverletzung **ohne voraussichtliches Risiko** (`some false`) besteht nach
    **ePrivacy Art. 4 Abs. 3 UAbs. 1** (und Art. 2 Abs. 1 VO (EU) Nr. 611/2013) gleichwohl eine
    zwingende Behördenmeldepflicht (`.ja`), während **DSGVO Art. 33 Abs. 1** die Meldepflicht
    ausschließt (`.nein`). -/
theorem art4_3_strenger_als_dsgvo_art33_ohne_risikoschwelle :
    let keinRisikoFall : DatenschutzverletzungLage :=
      { verletzungLiegtVor := true,
        risikoFuerRechteFreiheitenDSGVO := some false,
        beeintraechtigungDatenOderPrivatsphaereEPrivacy := some false,
        hohesRisikoDSGVOArt34 := some false,
        schutzmassnahme := .keine,
        zurZufriedenheitBehoerdeNachgewiesen := some false,
        technischOrgMassnahmenWirksamDSGVOArt34 := some false,
        behoerdenAufforderungZurBenachrichtigung := false,
        nachfolgendeRisikobeseitigungDSGVO := false,
        unverhaeltnismaessigerAufwandMitBekanntmachungDSGVO := false }
    behoerdenMeldepflichtEPrivacyArt4Abs3 keinRisikoFall = .ja ∧
    behoerdenMeldepflichtDSGVOArt33 keinRisikoFall = .nein := by
  decide

/-- **Art. 4 Abs. 3 RL 2002/58/EG & Art. 4 Abs. 1–2 VO (EU) Nr. 611/2013 vs. DSGVO Art. 34:**
    1. **Standard-Verschlüsselung (Art. 4 Abs. 2 Buchst. a VO 611/2013)** und **kryptografischer
       Keyed-Hash mit geheimem Schlüssel (Art. 4 Abs. 2 Buchst. b VO 611/2013)** befreien bei
       unkompromittiertem Schlüssel und Nachweis zur Zufriedenheit der Behörde von der
       Teilnehmerbenachrichtigung (`.nein`); ein kompromittierter Schlüssel oder ein bloßer
       ungeschlüsselter/nur gesalzener Hash ohne geheimen Schlüssel genügt **nicht** (`.ja`).
    2. **Strengere ePrivacy-Ausnahmen als DSGVO Art. 34:** Ohne behördliche Vorab-Zufriedenheit,
       bei moderater Beeinträchtigung ohne „hohes Risiko“ oder bei nachträglicher Risikobeseitigung
       (Art. 34 Abs. 3 Buchst. b DSGVO) bleibt die ePrivacy-Benachrichtigungspflicht bestehen
       (`.ja`), während DSGVO Art. 34 keine Benachrichtigung verlangt (`.nein`).
    3. **Kein ungeprüftes Durchwinken in Art. 34 Abs. 3 Buchst. a DSGVO:** Ist die tatsächliche
       Wirksamkeit der Schutzmaßnahmen nicht festgestellt (`none`), liefert auch DSGVO Art. 34
       ehrlich `.offen` statt `.nein`. -/
theorem art4_3_vo611_schutzmassnahmen_und_dsgvo_art34_vergleich :
    let basis : DatenschutzverletzungLage :=
      { verletzungLiegtVor := true,
        risikoFuerRechteFreiheitenDSGVO := some true,
        beeintraechtigungDatenOderPrivatsphaereEPrivacy := some true,
        hohesRisikoDSGVOArt34 := some true,
        schutzmassnahme := .keyedHashMitGeheimemSchluessel (some true),
        zurZufriedenheitBehoerdeNachgewiesen := some true,
        technischOrgMassnahmenWirksamDSGVOArt34 := some true,
        behoerdenAufforderungZurBenachrichtigung := false,
        nachfolgendeRisikobeseitigungDSGVO := false,
        unverhaeltnismaessigerAufwandMitBekanntmachungDSGVO := false }
    let moderatesRisikoFall : DatenschutzverletzungLage :=
      { basis with
        hohesRisikoDSGVOArt34 := some false,
        schutzmassnahme := .keine }
    let nachtraeglichBeseitigtFall : DatenschutzverletzungLage :=
      { basis with
        schutzmassnahme := .keine,
        nachfolgendeRisikobeseitigungDSGVO := true }
    -- Art. 4 Abs. 2 Buchst. a & b VO 611/2013: Verschlüsselung und Keyed-Hash mit intaktem
    -- geheimem Schlüssel + Behördenzufriedenheit befreien (.nein)
    teilnehmerBenachrichtigungPflichtEPrivacyArt4Abs3
      { basis with schutzmassnahme := .standardVerschluesselung (some true) } = .nein ∧
    teilnehmerBenachrichtigungPflichtEPrivacyArt4Abs3 basis = .nein ∧
    -- Kompromittierter Schlüssel oder bloßer ungeschlüsselter/gesalzener Hash ohne geheimen
    -- Schlüssel genügt Art. 4 Abs. 2 Buchst. b VO 611/2013 NICHT (.ja)
    teilnehmerBenachrichtigungPflichtEPrivacyArt4Abs3
      { basis with schutzmassnahme := .keyedHashMitGeheimemSchluessel (some false) } = .ja ∧
    teilnehmerBenachrichtigungPflichtEPrivacyArt4Abs3
      { basis with schutzmassnahme := .einfacherOderNurGesalzenerHashOhneGeheimschluessel } = .ja ∧
    -- Ohne Behördenzufriedenheit bleibt ePrivacy-Pflicht bestehen (.ja), während DSGVO Art. 34 bei
    -- nachweislich wirksamen Maßnahmen befreit (.nein)
    teilnehmerBenachrichtigungPflichtEPrivacyArt4Abs3
      { basis with schutzmassnahme := .standardVerschluesselung (some true),
                   zurZufriedenheitBehoerdeNachgewiesen := some false } = .ja ∧
    betroffenenBenachrichtigungPflichtDSGVOArt34
      { basis with schutzmassnahme := .standardVerschluesselung (some true),
                   zurZufriedenheitBehoerdeNachgewiesen := some false } = .nein ∧
    -- DSGVO Art. 34 Abs. 3 Buchst. a ohne geprüfte Wirksamkeit (none) → ehrlich .offen (nicht .nein!)
    betroffenenBenachrichtigungPflichtDSGVOArt34
      { basis with technischOrgMassnahmenWirksamDSGVOArt34 := none } = .offen ∧
    -- Moderates Risiko (kein „hohes Risiko“) & nachträgliche Risikobeseitigung: ePrivacy .ja vs. DSGVO .nein
    teilnehmerBenachrichtigungPflichtEPrivacyArt4Abs3 moderatesRisikoFall = .ja ∧
    betroffenenBenachrichtigungPflichtDSGVOArt34 moderatesRisikoFall = .nein ∧
    teilnehmerBenachrichtigungPflichtEPrivacyArt4Abs3 nachtraeglichBeseitigtFall = .ja ∧
    betroffenenBenachrichtigungPflichtDSGVOArt34 nachtraeglichBeseitigtFall = .nein := by
  decide

/-- Referenzprüfung zu `EuLawLean.DSGVO.HaftungUndBussgeld` (DSGVO-Bußgeldstufe 1 nach Art. 83
    Abs. 4 Buchst. a für Verstöße gegen Verantwortlichenpflichten wie Art. 33–34 DSGVO: Grenze bei
    10 Mio. EUR bzw. 2 % Umsatz). Die materiellen Meldepflicht- und Schwellenunterschiede zwischen
    ePrivacy Art. 4 Abs. 3 / VO (EU) Nr. 611/2013 und DSGVO Art. 33–34 sind in
    `art4_3_strenger_als_dsgvo_art33_ohne_risikoschwelle` und
    `art4_3_vo611_schutzmassnahmen_und_dsgvo_art34_vergleich` bewiesen. -/
theorem dsgvo_art33_34_art83_bussgeldstufe_referenz :
    EuLawLean.DSGVO.VerstossKategorieArt83.pflichtenVerantwortlicherOderAuftragsverarbeiter.stufe =
      .stufe1 ∧
    EuLawLean.DSGVO.art83GeldbusseZulaessig .stufe1 true 10_000_000 500_000_000 = .offen ∧
    EuLawLean.DSGVO.art83GeldbusseZulaessig .stufe1 true 10_000_001 500_000_000 = .nein := by
  decide

/-- Art. 6: Verkehrsdaten — Löschpflicht nach Übertragung, Abrechnungsfrist-Grenze,
    Einwilligung + Vorabinformation + Widerrufsrecht für Marketing/Zusatznutzen sowie ehrliche
    Voraussetzungsprüfung bei Streitbeilegungsgremien (Abs. 6: `.offen` bei `none`). -/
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
        zustaendigesGremiumUndRechtskonformArt6Abs6 := none,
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
                   nurZustaendigeWeisungsgebundenePersonenArt6Abs5 := false } = .nein ∧
    -- Abs. 6: Streitbeilegungsgremium nicht pauschal .ja, sondern .offen bei none und .ja bei some true
    verkehrsdatenVerarbeitungZulaessigArt6
      { basis with zweck := .streitbeilegungsgremium } = .offen ∧
    verkehrsdatenVerarbeitungZulaessigArt6
      { basis with zweck := .streitbeilegungsgremium,
                   zustaendigesGremiumUndRechtskonformArt6Abs6 := some true } = .ja := by
  decide

/-- Art. 9 & Art. 10: Standortdaten-Verarbeitung, zeitweise Untersagung pro Verbindung (Abs. 2),
    Notrufdurchbrechung unter gesetzlichen Voraussetzungen (Art. 10 Buchst. b: `.ja` bei erfüllten
    Voraussetzungen, `.offen` bei `none`) vs. bloße Fangschaltung (Art. 10 Buchst. a). -/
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
    -- Art. 10 Buchst. b (Notruf): bei anerkannten Notrufeinrichtungen zum Zweck der Beantwortung → .ja;
    -- bei ungeklärten Voraussetzungen (none) ehrlich .offen!
    standortdatenVerarbeitungZulaessigArt9
      { basis with einwilligung := none, zeitweiseUntersagungArt9Abs2 := true,
                   ausnahmeArt10 := .notrufeinrichtung_b (some true) } = .ja ∧
    standortdatenVerarbeitungZulaessigArt9
      { basis with einwilligung := none, zeitweiseUntersagungArt9Abs2 := true,
                   ausnahmeArt10 := .notrufeinrichtung_b none } = .offen ∧
    -- Art. 10 Buchst. a (Fangschaltung): hebt CLI-Unterdrückung auf, NICHT aber Standortdatensperre!
    cliUnterdrueckungAufhebbarArt10 (.boeswilligeOderBelaestigendeAnrufe_a (some true)) = .ja ∧
    standortdatenVerarbeitungZulaessigArt9
      { basis with einwilligung := none,
                   ausnahmeArt10 := .boeswilligeOderBelaestigendeAnrufe_a (some true) } = .nein := by
  decide

/-- Art. 7, Art. 8 Abs. 5, Art. 11 und Art. 12: Einzelgebührennachweis, Richtungsasymmetrie bei
    Drittlandanrufen (mit explizitem `cliVorVerbindungsaufbau`), Abstellrecht bei fremdveranlasster
    Anrufweiterschaltung sowie Schutzasymmetrie in Teilnehmerverzeichnissen (Art. 12 Abs. 4). -/
theorem art8_art11_art12_beispiele :
    let rechnungBasis : EinzelgebuehrennachweisLageArt7 :=
      { istTeilnehmer := true,
        verlangtRechnungOhneEinzelnachweis := true,
        rechnungOhneEinzelnachweisAusgestellt := true,
        vertraulichkeitAndererNutzerGewahrtArt7Abs2 := none }
    let weiterschaltungBasis : AnrufweiterschaltungLageArt11 :=
      { istTeilnehmer := true,
        vonDritterParteiVeranlasst := true,
        abstellenAufEinfacheWeiseMoeglich := some true,
        abstellenGebuehrenfrei := true }
    let verzeichnisBasis : TeilnehmerverzeichnisLageArt12 :=
      { teilnehmerArt := .natuerlichePerson,
        kostenloseVorabinfoInklSuchfunktionen := true,
        teilnehmerFestlegungZurAufnahme := some true,
        gebuehrenfreieKontrolleUndLoeschung := true,
        zweckUeberNamenssucheHinaus := true,
        mitgliedstaatVerlangtZusaetzlicheEinwilligung := true,
        zusaetzlicheEinwilligungErteilt := some false }
    -- Art. 7 Abs. 1–2: Verlangte Rechnung ohne Einzelnachweis (.ja/.nein) und Vertraulichkeit bei Einzelnachweis (.offen)
    rechnungsstellungKonformArt7 rechnungBasis = .ja ∧
    rechnungsstellungKonformArt7 { rechnungBasis with rechnungOhneEinzelnachweisAusgestellt := false } = .nein ∧
    rechnungsstellungKonformArt7
      { rechnungBasis with verlangtRechnungOhneEinzelnachweis := false,
                           rechnungOhneEinzelnachweisAusgestellt := false } = .offen ∧
    -- Art. 8 Abs. 5: Abs. 1 gilt für EU→Drittland, Abs. 2–4 für Drittland→EU (kein versteckter Default!)
    rufnummernRechtGiltInRichtungArt8 .unterdrueckungAnruferCLI_Abs1 .ausUnionInDrittland true true = true ∧
    rufnummernRechtGiltInRichtungArt8 .unterdrueckungAnruferCLI_Abs1 .ausDrittlandInUnion true true = false ∧
    rufnummernRechtGiltInRichtungArt8 .abweisungAnonymerAnrufe_Abs3 .ausDrittlandInUnion true true = true ∧
    rufnummernRechtGiltInRichtungArt8 .abweisungAnonymerAnrufe_Abs3 .ausDrittlandInUnion true false = false ∧
    -- Art. 11: Einfaches und gebührenfreies Abstellen fremdveranlasster automatischer Weiterschaltung
    anrufweiterschaltungKonformArt11 weiterschaltungBasis = .ja ∧
    anrufweiterschaltungKonformArt11 { weiterschaltungBasis with abstellenGebuehrenfrei := false } = .nein ∧
    anrufweiterschaltungKonformArt11 { weiterschaltungBasis with abstellenAufEinfacheWeiseMoeglich := none } = .offen ∧
    -- Art. 12 Abs. 3–4: Umkehrsuche ohne zusätzliche MS-Einwilligung → .nein; juristische Person → .offen
    verzeichnisAufnahmeZulaessigArt12 verzeichnisBasis = .nein ∧
    verzeichnisAufnahmeZulaessigArt12 { verzeichnisBasis with zusaetzlicheEinwilligungErteilt := some true } = .ja ∧
    verzeichnisAufnahmeZulaessigArt12 { verzeichnisBasis with teilnehmerArt := .juristischePerson } = .offen := by
  decide

end EuLawLean.ePrivacy
