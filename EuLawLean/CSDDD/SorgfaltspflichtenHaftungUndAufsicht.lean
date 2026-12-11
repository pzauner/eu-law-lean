import EuLawLean.CSDDD.GeltungSchwellenUndOmnibusUebergang

/-!
# CSDDD: Risikobasierte Sorgfaltspflichten, Klimaplan-Streichung, Aufsicht, Sanktionen und zivilrechtliche Haftung (Art. 5–16, 22, 24–29 RL (EU) 2024/1760 i. d. F. RL (EU) 2026/470)

Rechtsakte und Fassungen:
* **Konsolidierte geltende Fassung:** `02024L1760-20260318` (Stand 18. 3. 2026, inkl. Omnibus I
  `RL (EU) 2026/470` und Berichtigung `32024L1760R(02)` / ABl. L, 2025/90894).
* **Ursprungsfassung:** `32024L1760` (ABl. L, 2024/1760 vom 5. 7. 2024) — für den direkten
  Vorher- und Nachher-Vergleich zu Art. 8, 10 Abs. 6, 11 Abs. 7, 13 Abs. 3, 15, 22, 27 Abs. 4 und 29
  sowie Erwägungsgründe (u. a. ErwG 76).
* **Omnibus-I-Richtlinie:** `32026L0470` (ABl. L, 2026/470 vom 26. 2. 2026) — für Art. 4 Nr. 16
  (Streichung Art. 22) sowie ErwG 39–49.

Sprach- und Textbefunde (DE/EN/FR live auf CELLAR geprüft):
* **Art. 8 Abs. 2 Buchst. a DE (Wortauslassung in Omnibus I):** DE lautet „ausschließlich auf der
  Grundlage von nach vernünftigem Ermessen verfügbaren durchzuführen“ (das Substantiv
  „Informationen“ fehlt; EN: „based solely on reasonably available information“; FR: „exclusivement
  sur la base des informations raisonnablement disponibles“).
* **Art. 8 Abs. 2a Buchst. a vs. Art. 2 Abs. 1 Buchst. a (exakte `5 000`-Doppelkante):**
  Der Informationsschutzschild gegen Trickle-down-Anfragen gilt nach Art. 8 Abs. 2a Buchst. a für
  Geschäftspartner mit **„weniger als 5 000 Beschäftigten“** (`< 5000`, EN: „fewer than 5 000“,
  FR: „moins de 5 000“), während Art. 2 Abs. 1 Buchst. a **„mehr als 5 000 Beschäftigte“** (`> 5000`)
  verlangt. Ein Unternehmen mit **exakt `5 000` Beschäftigten** fällt weder in den eigenen
  CSDDD-Anwendungsbereich (Art. 2 Abs. 1 Buchst. a) noch unter den Informationsschutzschild als
  Geschäftspartner (Art. 8 Abs. 2a Buchst. a).
* **Art. 27 Abs. 1, 3, 4 DE vs. EN/FR („Zwangsgelder“ vs. „pecuniary penalties“ / „sanctions
  pécuniaires“):** Die deutsche Fassung übersetzt in Art. 27 durchgehend „Zwangsgelder“
  (Beugemittel zur Willensbeugung, während ErwG 77 DE von „Geldbußen“ spricht), obwohl EN und FR
  allgemeine geldliche Sanktionen („pecuniary penalties“ / „sanctions pécuniaires“) vorschreiben.
* **Art. 27 Abs. 5 vs. ErwG 76 (5 Jahre vs. 3 Jahre — in DE, EN und FR!):** ErwG 76 nennt eine
  Mindestveröffentlichungsdauer von **drei Jahren** (DE/EN/FR übereinstimmend), der verbindliche
  Art. 27 Abs. 5 verlangt hingegen **mindestens fünf Jahre**. Zudem verweist Art. 27 Abs. 5 Satz 2
  in DE („Artikel 4 Absatz 1“) und EN („Article 4(1)“) ungenau auf Art. 4 DSGVO, während FR korrekt
  „article 4, point 1)“ (Nummer 1) zitiert.
* **Art. 29 Abs. 3 Buchst. a UAbs. 1 (Berichtigung `32024L1760R(02)`):** Die Erstfassung `32024L1760`
  DE enthielt das sinnverkehrende Gegenteil „nicht weniger streng“ (EN: „not more restrictive“);
  die Berichtigung vom 10. 11. 2025 korrigierte dies in `02024L1760-20260318` zu „nicht strenger“.
* **Art. 29 nach Omnibus I (`RL (EU) 2026/470`):** Streichung des unionsweiten Haftungstatbestands
  (Art. 29 Abs. 1), der Verbandsermächtigung (Art. 29 Abs. 3 Buchst. d) und der zwingenden
  Eingriffsnormwirkung (Art. 29 Abs. 7); fortbestehend sind u. a. vollständige Entschädigung ohne
  Überkompensierung (Abs. 2), 5-Jahres-Verjährungsuntergrenze und Dreifachkenntnis-Anlauf
  (Abs. 3 Buchst. a), Unterlassung (Abs. 3 Buchst. c), gerichtliche Beweisoffenlegung
  (Abs. 3 Buchst. e), Nicht-Enthaftung durch Initiativen/Audits/Klauseln (Abs. 4) und
  Gesamtschuld (Abs. 5).

Modelliert:
* Zweistufige Ermittlung & Bewertung (Art. 8 Abs. 2 und 2a: Scoping über eigene, Tochter- und alle
  direkten/indirekten Geschäftspartner, eingehende Bewertung, `< 5 000`-Informationsschranke und
  Gleichrang-Vorrang für direkte Geschäftspartner) sowie Priorisierungs-Safe-Harbour (Art. 9 Abs. 4).
* Prävention & Behebung (Art. 10–11): vertragliche Kaskaden, KMU-Schutz (FRAND-Bedingungen und
  Kostentragung für Drittprüfungen nach Art. 10 Abs. 5 / Art. 11 Abs. 6), Abhilfe (Art. 12) sowie
  **Ultima-Ratio-Wandel durch Omnibus I** (Wegfall der Kündigungs- bzw. Beendigungspflicht; nur noch
  Aussetzung + verstärkter Aktionsplan mit Safe Harbour gegen Art. 27/29 und Unverhältnismäßigkeits-
  Ausnahme).
* Interessenträger-Beteiligung (Art. 13 Abs. 3 n. F.: Streichung Buchst. c und e), Beschwerde- und
  Meldemechanismus (Art. 14 Abs. 1–7), Überwachungsintervall (Art. 15: 12 Monate → 5 Jahre) und
  Klimaplan-Status (Art. 22: gestrichen durch Omnibus I).
* Aufsicht (Art. 24–26), Amtshilfefrist (Art. 28 Abs. 4: 1 + 2 Kalendermonate ohne Tagesrundung)
  und Sanktionen (Art. 27 Abs. 3–5: exakte Ganzzahl-Prozentrechnung `5 %`-Mindesthöchstgrenze
  a. F. vs. einheitliche `3 %`-Obergrenze n. F.).
* Zivilrechtliche Haftung (Art. 29 a. F. vs. n. F.): Haftung dem Grunde nach, Entschädigung,
  Verjährung, Beweisoffenlegung und Gesamtschuld.

Nicht modelliert:
* Einzelne völkerrechtliche Menschenrechts- und Umweltpflichten des Anhangs Teil I und II.
* Nationale Ausgestaltung von Verschulden, Kausalität, Beweislast und gesamtschuldnerischem
  Innenregress (Art. 29 Abs. 2, 5; ErwG 81) — ehrlich als `Option Bool` → `.offen` modelliert.
-/

namespace EuLawLean.CSDDD

open EuLawLean

/-! ## Wörtliche Zitate (`02024L1760-20260318`, `32024L1760`, `32026L0470`) -/

def zitat_art5_4_kons : Zitat := zitat "02024L1760-20260318" "Art. 5 Abs. 4"
  "Die Mitgliedstaaten schreiben den Unternehmen vor, die Unterlagen über die Maßnahmen, die sie \
  zur Erfüllung ihrer Sorgfaltspflichten ergriffen haben, einschließlich einschlägiger Belege, zum \
  Nachweis der Einhaltung der Sorgfaltspflichten mindestens fünf Jahre lang ab dem Zeitpunkt \
  aufzubewahren, zu dem diese Unterlagen vorgelegt oder eingeholt wurden."

def zitat_art6_1_kons : Zitat := zitat "02024L1760-20260318" "Art. 6 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass Muttergesellschaften, die in den Anwendungsbereich der \
  vorliegenden Richtlinie fallen, die Möglichkeit haben, den in den Artikeln 7 bis 16 genannten \
  Verpflichtungen im Namen von Unternehmen nachzukommen, bei denen es sich um Tochterunternehmen \
  dieser Muttergesellschaften handelt und die in den Anwendungsbereich der vorliegenden Richtlinie \
  fallen, sofern auf diese Weise eine wirksame Einhaltung sichergestellt wird. Dies gilt \
  unbeschadet der Tatsache, dass die Tochterunternehmen der Ausübung der Befugnisse der \
  Aufsichtsbehörde nach Artikel 25 und der zivilrechtlichen Haftung nach Artikel 29 unterliegen."

def zitat_art8_2_kons : Zitat := zitat "02024L1760-20260318" "Art. 8 Abs. 2"
  "eine Scoping-Untersuchung ausschließlich auf der Grundlage von nach vernünftigem Ermessen \
  verfügbaren durchzuführen, um allgemeine Bereiche in ihrer eigenen Geschäftstätigkeit, der \
  Geschäftstätigkeit ihrer Tochterunternehmen und, sofern sie mit ihren Aktivitätsketten in \
  Verbindung stehen, der Geschäftstätigkeit ihrer Geschäftspartner zu ermitteln, in denen negative \
  Auswirkungen am wahrscheinlichsten auftreten und am schwerwiegendsten sind;"

def zitat_art8_2a_kons : Zitat := zitat "02024L1760-20260318" "Art. 8 Abs. 2a"
  "Die Mitgliedstaaten stellen sicher, dass die Unternehmen für die Zwecke der eingehenden \
  Bewertung gemäß Absatz 2 Buchstabe b: a) nur dann Informationen von Geschäftspartnern anfordern \
  können, wenn diese Informationen erforderlich sind, und im Falle von Geschäftspartnern mit \
  weniger als 5 000 Beschäftigten nur dann, wenn die Informationen nach vernünftigem Ermessen nicht \
  auf andere Weise erlangt werden können; b) in Fällen, in denen die erforderlichen Informationen \
  von verschiedenen Geschäftspartnern eingeholt werden können, die Informationen, sofern angemessen, \
  vorrangig direkt von dem Geschäftspartner oder den Geschäftspartnern anfordern, bei dem bzw. \
  denen die negativen Auswirkungen am wahrscheinlichsten auftreten; c) in Fällen, in denen negative \
  Auswirkungen in mehreren Bereichen als gleichermaßen wahrscheinlich oder gleichermaßen \
  schwerwiegend eingestuft werden, vorrangig solche Bereiche bewerten dürfen, an denen direkte \
  Geschäftspartner beteiligt sind."

def zitat_art9_4_kons : Zitat := zitat "02024L1760-20260318" "Art. 9 Abs. 4"
  "Werden Entscheidungen zur Festlegung von Prioritäten gemäß diesem Artikel getroffen, so führt \
  die bloße Tatsache, dass weniger gravierende negative Auswirkungen nicht angegangen wurden, nicht \
  dazu, dass gegen das betreffende Unternehmen Sanktionen gemäß Artikel 27 verhängt werden."

def zitat_art10_5_kons : Zitat := zitat "02024L1760-20260318" "Art. 10 Abs. 5"
  "Erteilt ein KMU vertragliche Zusicherungen oder wird ein Vertrag mit einem KMU geschlossen, so \
  müssen die angewandten Bedingungen fair, angemessen und diskriminierungsfrei sein. Das \
  Unternehmen muss ferner bewerten, ob die von einem KMU erteilten vertraglichen Zusicherungen von \
  in Absatz 2 Buchstabe e genannten geeigneten Maßnahmen für KMU begleitet werden sollten. Werden \
  Maßnahmen zur Überprüfung der Einhaltung in Bezug auf KMU durchgeführt, so trägt das Unternehmen \
  die Kosten für die Überprüfung durch unabhängige Dritte."

def zitat_art10_6_kons : Zitat := zitat "02024L1760-20260318" "Art. 10 Abs. 6"
  "Solange vernünftigerweise davon ausgegangen werden kann, dass der verstärkte Präventionsplan \
  erfolgreich sein wird, führt die bloße Fortführung der Zusammenarbeit mit dem Geschäftspartner \
  nicht dazu, dass gegen das betreffende Unternehmen Sanktionen gemäß Artikel 27 verhängt werden \
  oder es gemäß Artikel 29 haftbar gemacht wird."

def zitat_art11_7_kons : Zitat := zitat "02024L1760-20260318" "Art. 11 Abs. 7"
  "Vor der Aussetzung einer Geschäftsbeziehung bewertet das Unternehmen, ob vernünftigerweise davon \
  ausgegangen werden kann, dass die durch die Aussetzung verursachten negativen Auswirkungen \
  offensichtlich schwerwiegender ausfallen werden als die negativen Auswirkungen, die nicht \
  abgestellt werden konnten oder deren Ausmaß nicht angemessen minimiert werden konnte. Sollte dies \
  der Fall sein, ist das Unternehmen nicht verpflichtet, die Geschäftsbeziehung auszusetzen, und \
  muss in der Lage sein, der zuständigen Aufsichtsbehörde eine hinreichende Begründung für diese \
  Entscheidung vorzulegen."

def zitat_art12_kons : Zitat := zitat "02024L1760-20260318" "Art. 12 Abs. 1–2"
  "Die Mitgliedstaaten stellen sicher, dass ein Unternehmen Abhilfe leistet, wenn es eine \
  tatsächliche negative Auswirkung allein oder gemeinsam mit anderen verursacht hat. (2) Werden die \
  tatsächlichen negativen Auswirkungen lediglich vom Geschäftspartner des Unternehmens verursacht, \
  so kann das Unternehmen freiwillig Abhilfe leisten."

def zitat_art13_3_kons : Zitat := zitat "02024L1760-20260318" "Art. 13 Abs. 3"
  "Die Konsultation relevanter Interessenträger erfolgt in folgenden Schritten im Rahmen des \
  Verfahrens zur Erfüllung der Sorgfaltspflichten: a) Sammlung der erforderlichen Informationen \
  über tatsächliche oder potenzielle negative Auswirkungen, um negative Auswirkungen gemäß den \
  Artikeln 8 und 9 zu ermitteln, zu bewerten und zu priorisieren; b) Entwicklung von Präventions- \
  und Korrekturmaßnahmenplänen gemäß Artikel 10 Absatz 2 und Artikel 11 Absatz 3 und Entwicklung \
  verstärkter Präventions- und Korrekturmaßnahmenpläne gemäß Artikel 10 Absatz 6 und Artikel 11 \
  Absatz 7; ————— d) Annahme geeigneter Abhilfemaßnahmen für negative Auswirkungen gemäß Artikel 12."

def zitat_art14_2_kons : Zitat := zitat "02024L1760-20260318" "Art. 14 Abs. 2"
  "Die Mitgliedstaaten stellen sicher, dass die Beschwerden eingereicht werden können von a) \
  natürlichen oder juristischen Personen, die betroffen sind oder berechtigten Grund zu der Annahme \
  haben, dass sie von negativen Auswirkungen betroffen sein könnten, sowie den rechtmäßigen \
  Vertretern dieser Personen, die in ihrem Namen handeln, wie etwa Organisationen der \
  Zivilgesellschaft und Menschenrechtsverteidiger, b) Gewerkschaften und anderen \
  Arbeitnehmervertretern, die in der betreffenden Aktivitätskette tätige natürliche Personen \
  vertreten, und c) Organisationen der Zivilgesellschaft, die in verwandten Bereichen tätig sind \
  und über Erfahrung in diesen Bereichen verfügen, wenn negative Auswirkungen auf die Umwelt \
  Gegenstand der Beschwerde sind."

def zitat_art14_3_uabs2_kons : Zitat := zitat "02024L1760-20260318" "Art. 14 Abs. 3 UAbs. 2"
  "Die Mitgliedstaaten stellen sicher, dass bei einer begründeten Beschwerde die negativen \
  Auswirkungen, die Gegenstand der Beschwerde sind, als im Sinne von Artikel 8 ermittelt gelten, \
  und dass das Unternehmen geeignete Maßnahmen nach den Artikeln 10, 11 und 12 ergreift."

def zitat_art14_5_und_7_kons : Zitat := zitat "02024L1760-20260318" "Art. 14 Abs. 5 und 7"
  "Mit dem Mechanismus wird sichergestellt, dass Meldungen entweder anonym oder vertraulich im \
  Einklang mit nationalem Recht erfolgen können."

def zitat_art14_7_kons : Zitat := zitat "02024L1760-20260318" "Art. 14 Abs. 7"
  "Die Einreichung einer Mitteilung oder Beschwerde nach dem vorliegenden Artikel ist keine \
  Voraussetzung dafür und schließt nicht aus, dass die sie einreichenden Personen Zugang zu den \
  Verfahren nach den Artikeln 26 und 29 oder zu anderen außergerichtlichen Verfahren haben."

def zitat_art15_kons : Zitat := zitat "02024L1760-20260318" "Art. 15"
  "Diese Bewertungen stützen sich, sofern angemessen, auf qualitative und quantitative Indikatoren \
  und werden unverzüglich nach Eintreten einer wesentlichen Änderung, mindestens jedoch alle fünf \
  Jahre und immer dann durchgeführt, wenn die begründete Annahme besteht, dass die Maßnahmen nicht \
  mehr ausreichen oder wirken oder dass neue Risiken des Eintretens dieser negativen Auswirkungen \
  entstanden sind oder entstehen können."

def zitat_art22_erstfassung : Zitat := zitat "32024L1760" "Art. 22 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass die in Artikel 2 Absatz 1 Buchstaben a, b und c und in \
  Artikel 2 Absatz 2 Buchstaben a, b und c genannten Unternehmen einen Plan zur Minderung der \
  Folgen des Klimawandels annehmen und umsetzen"

def zitat_art22_streichung_omnibusI : Zitat := zitat "32026L0470" "Art. 4 Nr. 16"
  "16. Artikel 22 wird gestrichen."

def zitat_art25_4_und_9_kons : Zitat := zitat "02024L1760-20260318" "Art. 25 Abs. 4"
  "Im Einklang mit Artikel 27 bzw. 29 schließen Abhilfemaßnahmen die Verhängung von Sanktionen oder \
  das Eintreten der zivilrechtlichen Haftung nicht aus."

def zitat_art25_9_kons : Zitat := zitat "02024L1760-20260318" "Art. 25 Abs. 9"
  "Beschlüsse der Aufsichtsbehörden betreffend die Einhaltung der gemäß dieser Richtlinie erlassenen \
  nationalen Rechtsvorschriften durch ein Unternehmen lassen die zivilrechtliche Haftung des \
  Unternehmens nach Artikel 29 unberührt."

def zitat_art27_4_kons : Zitat := zitat "02024L1760-20260318" "Art. 27 Abs. 4"
  "Die Mitgliedstaaten stellen sicher, dass die Obergrenze für Zwangsgelder auf 3 % des weltweiten \
  Nettoumsatzes des Unternehmens im Geschäftsjahr vor der Entscheidung über die Verhängung des \
  Zwangsgelds oder — im Falle der in Artikel 2 Absatz 1 Buchstaben b und c und in Artikel 2 Absatz 2 \
  Buchstaben b und c genannten obersten Muttergesellschaften — auf 3 % des auf der Ebene der \
  obersten Muttergesellschaft im Geschäftsjahr vor der Entscheidung über die Verhängung des \
  Zwangsgelds berechneten konsolidierten weltweiten Nettoumsatzes festgesetzt wird."

def zitat_art27_4_erstfassung : Zitat := zitat "32024L1760" "Art. 27 Abs. 4"
  "Das Höchstmaß der Zwangsgelder beläuft sich auf mindestens 5 % des weltweiten Nettoumsatzes des \
  Unternehmens im Geschäftsjahr vor der Entscheidung über die Verhängung des Zwangsgelds."

def zitat_art27_5_kons : Zitat := zitat "02024L1760-20260318" "Art. 27 Abs. 5"
  "Die Mitgliedstaaten stellen sicher, dass jegliche Beschlüsse der Aufsichtsbehörden, die \
  Sanktionen im Zusammenhang mit Verstößen gegen die gemäß dieser Richtlinie erlassenen nationalen \
  Rechtsvorschriften betreffen, veröffentlicht werden, mindestens fünf Jahre lang öffentlich \
  zugänglich bleiben und dem gemäß Artikel 28 eingerichteten europäischen Netz der Aufsichtsbehörden \
  übermittelt werden. Der veröffentlichte Beschluss darf keine personenbezogenen Daten im Sinne von \
  Artikel 4 Absatz 1 der Verordnung (EU) 2016/679 enthalten."

def zitat_erwg76_drei_jahre : Zitat := zitat "32024L1760" "ErwG 76"
  "sowie mindestens drei Jahre lang öffentlich zugänglich bleiben."

def zitat_art28_4_kons : Zitat := zitat "02024L1760-20260318" "Art. 28 Abs. 4"
  "Die Aufsichtsbehörden ergreifen alle geeigneten Schritte, um einem Ersuchen einer anderen \
  Aufsichtsbehörde unverzüglich und spätestens innerhalb eines Monats nach Eingang des Ersuchens \
  nachzukommen. Wenn aufgrund der Umstände des Einzelfalls erforderlich, kann die Frist auf der \
  Grundlage einer angemessenen Begründung um höchstens zwei Monate verlängert werden."

def zitat_art29_1_erstfassung : Zitat := zitat "32024L1760" "Art. 29 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass ein Unternehmen für Schaden haftbar gemacht werden kann, \
  der einer natürlichen oder juristischen Person entstanden ist, sofern a) das Unternehmen es \
  vorsätzlich oder fahrlässig versäumt hat, den Pflichten gemäß den Artikeln 10 und 11 nachzukommen, \
  wenn die im Anhang aufgeführten Rechte, Verbote oder Pflichten dem Schutz der natürlichen oder \
  juristischen Person dienen, und b) durch das Versäumnis nach Buchstabe a die nach nationalem Recht \
  geschützten rechtlichen Interessen der natürlichen oder juristischen Person beschädigt wurden. \
  Ein Unternehmen kann nicht haftbar gemacht werden, wenn der Schaden nur von seinen \
  Geschäftspartnern in seiner Aktivitätskette verursacht wurde."

def zitat_art29_2_kons : Zitat := zitat "02024L1760-20260318" "Art. 29 Abs. 2"
  "Wird ein Unternehmen nach nationalem Recht für Schäden haftbar gemacht, die einer natürlichen \
  oder juristischen Person durch die Nichteinhaltung der Sorgfaltspflichten im Rahmen dieser \
  Richtlinie entstanden sind, so stellen die Mitgliedstaaten sicher, dass die betreffenden Personen \
  Anspruch auf vollständige Entschädigung haben. Die vollständige Entschädigung darf nicht zu \
  Überkompensierung führen, unabhängig davon, ob es sich dabei um Strafschadensersatz, \
  Mehrfachentschädigung oder andere Arten von Schadensersatz handelt."

def zitat_art29_3_a_kons : Zitat := zitat "02024L1760-20260318" "Art. 29 Abs. 3 Buchst. a"
  "nationale Vorschriften über den Beginn, die Dauer, die Aussetzung oder die Unterbrechung von \
  Verjährungsfristen behindern die Erhebung von Schadensersatzklagen nicht unangemessen und sind in \
  jedem Fall nicht strenger als die allgemeinen nationalen Regelungen zur zivilrechtlichen Haftung; \
  die Verjährungsfristen für die Erhebung von Schadensersatzklagen nach dieser Richtlinie beträgt \
  mindestens fünf Jahre und ist keinesfalls kürzer als die Verjährungsfrist, die in den allgemeinen \
  nationalen Regelungen zur zivilrechtlichen Haftung vorgesehen ist;"

def zitat_art29_3_a_erstfassung_fehler : Zitat := zitat "32024L1760" "Art. 29 Abs. 3 Buchst. a"
  "und sind in jedem Fall nicht weniger streng als die allgemeinen nationalen Regelungen zur \
  zivilrechtlichen Haftung;"

def zitat_art29_4_bis_5_kons : Zitat := zitat "02024L1760-20260318" "Art. 29 Abs. 4–5"
  "Unternehmen, die an Industrieinitiativen bzw. Multi-Stakeholder-Initiativen teilgenommen haben \
  oder eine Überprüfung durch unabhängige Dritte oder Vertragsklauseln in Anspruch genommen haben, \
  um die Erfüllung der Sorgfaltspflichten zu unterstützen, können dennoch nach nationalem Recht \
  haftbar gemacht werden."

def zitat_art29_5_uabs2_kons : Zitat := zitat "02024L1760-20260318" "Art. 29 Abs. 5 UAbs. 2"
  "Wurde der Schaden von dem Unternehmen und seinem Tochterunternehmen oder direkten oder \
  indirekten Geschäftspartner gemeinsam verursacht, so haften sie gesamtschuldnerisch, unbeschadet \
  der nationalen Rechtsvorschriften über die Voraussetzungen für eine gesamtschuldnerische Haftung \
  und über Regressansprüche."

def zitat_omnibusI_erwg49 : Zitat := zitat "32026L0470" "ErwG 49"
  "Um das Subsidiaritätsprinzip besser zu verwirklichen, sollte die derzeit in der Richtlinie (EU) \
  2024/1760 vorgesehene spezifische unionsweite Haftungsregelung gestrichen werden."

/-! ## Ermittlung & Bewertung: Kettenumfang, direkte vs. indirekte Partner & `< 5 000`-Schranke (Art. 8–9) -/

/-- Ebene in der Aktivitätskette nach Art. 3 Abs. 1 Buchst. f und Art. 8 Abs. 1–2a. -/
inductive KettenEbene where
  | eigeneGeschaeftstaetigkeit
  | tochterunternehmen
  | direkterGeschaeftspartner
  | indirekterGeschaeftspartner
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung einer Informationsanforderung an einen Geschäftspartner im Rahmen der
    eingehenden Bewertung gemäß Art. 8 Abs. 2a Buchst. a (`02024L1760-20260318`). -/
structure InformationsanforderungArt8Abs2a where
  /-- Wurde im Scoping-Schritt (Art. 8 Abs. 2 Buchst. a) ein Bereich mit wahrscheinlichsten und
      schwerwiegendsten negativen Auswirkungen ermittelt? -/
  bereichImScopingAlsHochrisikoErmittelt : Option Bool
  /-- Ist die angeforderte Information für die eingehende Bewertung erforderlich? -/
  informationErforderlich : Option Bool
  /-- Beschäftigtenzahl des befragten Geschäftspartners (strikter Grenzwert `< 5 000` in Art. 8
      Abs. 2a Buchst. a!). -/
  partnerBeschaeftigte : Option Nat
  /-- Kann die Information nach vernünftigem Ermessen *nicht* auf andere Weise erlangt werden?
      (Nur erforderlich, wenn der Partner `< 5 000` Beschäftigte hat.) -/
  nichtAufAndereWeiseErlangbar : Option Bool
deriving DecidableEq, Repr

/-- Art. 8 Abs. 2a Buchst. a: Unterliegt der Geschäftspartner dem besonderen Informationsschutzschild
    („Geschäftspartner mit weniger als 5 000 Beschäftigten“)?
    * Strikt `< 5000`: `4999` → `.ja`, **`5000` → `.nein`**! -/
def unterliegtInformationsschutzSchildArt8Abs2a (partnerBeschaeftigte : Option Nat) : Ergebnis :=
  match partnerBeschaeftigte with
  | none => .offen
  | some n => vonBool (n < 5000)

/-- Art. 8 Abs. 2a Buchst. a: Darf das verpflichtete Unternehmen im Rahmen der eingehenden Bewertung
    Informationen von diesem Geschäftspartner anfordern?
    * Vor Omnibus I (`erstfassung2024` / `stopTheClock2025`): keine `< 5 000`-Schranke (nur
      Erforderlichkeit / Hochrisikobereich).
    * Nach Omnibus I (`omnibusI2026`): bei `< 5 000` Beschäftigten zusätzlich Nachweis erforderlich,
      dass die Informationen nach vernünftigem Ermessen nicht auf andere Weise erlangt werden können! -/
def informationsanforderungZulaessigArt8 (f : CsdddFassung)
    (a : InformationsanforderungArt8Abs2a) : Ergebnis :=
  let basis :=
    ergebnisUnd (optionBoolZuErgebnis a.bereichImScopingAlsHochrisikoErmittelt)
      (optionBoolZuErgebnis a.informationErforderlich)
  match f with
  | .erstfassung2024 | .stopTheClock2025 => basis
  | .omnibusI2026 =>
    match unterliegtInformationsschutzSchildArt8Abs2a a.partnerBeschaeftigte with
    | .nein => basis
    | .ja => ergebnisUnd basis (optionBoolZuErgebnis a.nichtAufAndereWeiseErlangbar)
    | .offen =>
      match a.nichtAufAndereWeiseErlangbar with
      | some true => basis
      | _ => ergebnisUnd basis .offen

/-- Art. 8 Abs. 2 und Abs. 2a Buchst. c: Erstreckt sich das Scoping nach Art. 8 Abs. 2 Buchst. a
    weiterhin auch auf indirekte Geschäftspartner, und wann darf ein Unternehmen direkte
    Geschäftspartner vorrangig bewerten?
    * Scoping (`Art. 8 Abs. 2 Buchst. a`): erfasst auch nach Omnibus I eigene Tätigkeiten,
      Tochterunternehmen sowie **direkte und indirekte Geschäftspartner** in der Aktivitätskette
      (nur auf Grundlage nach vernünftigem Ermessen verfügbarer Informationen).
    * Gleichrang-Vorrang (`Art. 8 Abs. 2a Buchst. c`): sind negative Auswirkungen in mehreren
      Bereichen gleichermaßen wahrscheinlich oder gleichermaßen schwerwiegend, darf das Unternehmen
      vorrangig Bereiche bewerten, an denen **direkte Geschäftspartner** beteiligt sind. -/
def vorrangDirekterPartnerBeiGleichrangZulaessigArt8Abs2a (f : CsdddFassung)
    (ebene : KettenEbene) (gleichermaßenWahrscheinlichOderSchwerwiegend : Option Bool) : Ergebnis :=
  match f with
  | .erstfassung2024 | .stopTheClock2025 => .nein
  | .omnibusI2026 =>
    match ebene with
    | .direkterGeschaeftspartner => optionBoolZuErgebnis gleichermaßenWahrscheinlichOderSchwerwiegend
    | _ => .nein

/-- Art. 9 Abs. 4 (eingefügt durch Omnibus I): Schließt eine ordnungsgemäße Priorisierung nach
    Art. 9 Abs. 1–3 Sanktionen nach Art. 27 allein wegen noch nicht angegangener weniger gravierender
    negativer Auswirkungen aus? -/
def sanktionsAusschlussBeiPriorisierungArt9Abs4 (f : CsdddFassung)
    (priorisierungKonformArt9 : Option Bool) (nurWenigerGravierendeAuswirkung : Option Bool) :
    Ergebnis :=
  match f with
  | .erstfassung2024 | .stopTheClock2025 => .offen
  | .omnibusI2026 =>
    ergebnisUnd (optionBoolZuErgebnis priorisierungKonformArt9)
      (optionBoolZuErgebnis nurWenigerGravierendeAuswirkung)

/-! ## Prävention, Behebung, KMU-Schutz, Ultima Ratio & Abhilfe (Art. 10–12) -/

/-- KMU-Schutz bei vertraglichen Zusicherungen und Compliance-Überprüfungen nach Art. 10 Abs. 5
    und Art. 11 Abs. 6. -/
structure KmuVertragsSchutzLage where
  partnerIstKmu : Bool
  bedingungenFairAngemessenDiskriminierungsfrei : Option Bool
  unterstuetzungNachAbs2eOder3fGeprueft : Option Bool
  drittueberpruefungDurchgefuehrt : Bool
  unternehmenTraegtPruefungskosten : Option Bool
deriving DecidableEq, Repr

/-- Art. 10 Abs. 5 / Art. 11 Abs. 6: Sind vertragliche Kaskade und Drittprüfung gegenüber einem
    KMU-Geschäftspartner richtlinienkonform? -/
def kmuVertragsSchutzKonform (k : KmuVertragsSchutzLage) : Ergebnis :=
  if !k.partnerIstKmu then .ja
  else
    let basis :=
      ergebnisUnd (optionBoolZuErgebnis k.bedingungenFairAngemessenDiskriminierungsfrei)
        (optionBoolZuErgebnis k.unterstuetzungNachAbs2eOder3fGeprueft)
    if !k.drittueberpruefungDurchgefuehrt then basis
    else ergebnisUnd basis (optionBoolZuErgebnis k.unternehmenTraegtPruefungskosten)

/-- Ultima-Ratio-Rechtsfolge nach Art. 10 Abs. 6 / Art. 11 Abs. 7 im Vorher- und Nachher-Vergleich. -/
inductive UltimaRatioMassnahme where
  /-- Keine Aussetzung/Beendigung erforderlich (z. B. primäre Maßnahmen reichen aus oder
      Aussetzung hätte offensichtlich schwerwiegendere negative Auswirkungen). -/
  | keineAussetzungOderBeendigung
  /-- Vorübergehende Aussetzung der Geschäftsbeziehung + kein Ausbau + verstärkter Aktionsplan
      (einziges Ultima-Ratio-Mittel nach Omnibus I!). -/
  | aussetzungUndVerstaerkterPlan
  /-- Beendigung (Kündigung) der Geschäftsbeziehung als letztes Mittel
      (nur noch in `erstfassung2024` / `stopTheClock2025`; durch `RL (EU) 2026/470` gestrichen!). -/
  | beendigungAlsLetztesMittel
  /-- Rechtsfolge hängt von noch offenen Tatsachenwertungen ab. -/
  | offen
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des Ultima-Ratio-Schritts nach Art. 10 Abs. 6 / Art. 11 Abs. 7. -/
structure UltimaRatioLage where
  /-- Konnten die negativen Auswirkungen durch die vorrangigen Maßnahmen nicht verhindert/gemindert
      bzw. abgestellt/minimiert werden? -/
  vorrangigeMassnahmenErfolglos : Option Bool
  /-- Handelt es sich um schwere negative Auswirkungen (relevant für historische Beendigungspflicht)? -/
  schwerwiegendeAuswirkung : Option Bool
  /-- Ist vernünftigerweise davon auszugehen, dass der verstärkte Aktionsplan erfolgreich sein wird? -/
  verstaerkterPlanErfolgsaussicht : Option Bool
  /-- Ist vernünftigerweise davon auszugehen, dass die durch Aussetzung/Beendigung verursachten
      negativen Auswirkungen *offensichtlich schwerwiegender* wären (Unverhältnismäßigkeitsausnahme)? -/
  aussetzungOffensichtlichSchwerwiegender : Option Bool
deriving DecidableEq, Repr

/-- Art. 10 Abs. 6 / Art. 11 Abs. 7: Bestimmt die unionsrechtlich gebotene Ultima-Ratio-Stufe.
    * **Omnibus-I-Wandel:** In `02024L1760-20260318` wurde die **Beendigungspflicht ersatzlos
      gestrichen** — es gibt ausschließlich die **Aussetzung** (plus Verzicht auf neue/erweiterte
      Beziehungen und verstärkter Aktionsplan), und zwar vorbehaltlich der Gegenausnahme bei
      offensichtlich schwerwiegenderen Folgen der Aussetzung! -/
def bestimmeUltimaRatio (f : CsdddFassung) (u : UltimaRatioLage) : UltimaRatioMassnahme :=
  match u.vorrangigeMassnahmenErfolglos with
  | some false => .keineAussetzungOderBeendigung
  | none => .offen
  | some true =>
    match u.aussetzungOffensichtlichSchwerwiegender with
    | some true => .keineAussetzungOderBeendigung
    | none => .offen
    | some false =>
      match f with
      | .omnibusI2026 => .aussetzungUndVerstaerkterPlan
      | .erstfassung2024 | .stopTheClock2025 =>
        match u.verstaerkterPlanErfolgsaussicht, u.schwerwiegendeAuswirkung with
        | some false, some true => .beendigungAlsLetztesMittel
        | some true, _ => .aussetzungUndVerstaerkterPlan
        | some false, some false => .aussetzungUndVerstaerkterPlan
        | _, _ => .offen

/-- Art. 10 Abs. 6 UAbs. 2 / Art. 11 Abs. 7 UAbs. 2 (Omnibus I Safe Harbour): Schließt die bloße
    Fortführung der Zusammenarbeit Sanktionen nach Art. 27 und Haftung nach Art. 29 aus, solange
    vernünftigerweise davon auszugehen ist, dass der verstärkte Aktionsplan erfolgreich sein wird? -/
def safeHarbourFortfuehrungBeiVerstaerktemPlan (f : CsdddFassung)
    (planErfolgsaussichtVernuenftig : Option Bool) : Ergebnis :=
  match f with
  | .erstfassung2024 | .stopTheClock2025 => .offen
  | .omnibusI2026 => optionBoolZuErgebnis planErfolgsaussichtVernuenftig

/-- Verursachungsbeitrag des Unternehmens für die Abhilfepflicht nach Art. 12. -/
inductive VerursachungsBeitrag where
  | alleinDurchUnternehmen
  | gemeinsamMitTochterOderPartner
  | lediglichDurchGeschaeftspartner
deriving DecidableEq, Repr

/-- Art. 12 Abs. 1–2: Ist das Unternehmen zur Leistung von Abhilfe *verpflichtet*?
    * Allein oder gemeinsam verursacht → `.ja` (Pflicht nach Abs. 1).
    * Lediglich vom Geschäftspartner verursacht → `.nein` (nur freiwillige Abhilfe bzw. Nutzung von
      Einfluss nach Abs. 2). -/
def abhilfepflichtArt12 : Option VerursachungsBeitrag → Ergebnis
  | none => .offen
  | some .alleinDurchUnternehmen => .ja
  | some .gemeinsamMitTochterOderPartner => .ja
  | some .lediglichDurchGeschaeftspartner => .nein

/-! ## Interessenträger (Art. 13), Beschwerde & Meldung (Art. 14), Überwachung (Art. 15) & Klimaplan (Art. 22) -/

/-- Verfahrensschritt für die Pflichtkonsultation von Interessenträgern nach Art. 13 Abs. 3. -/
inductive KonsultationsSchrittArt13 where
  | sammlungErmittlungPriorisierungArt8Und9
  | entwicklungAktionsplaeneArt10Und11
  | entscheidungUeberAussetzungOderBeendigung
  | annahmeAbhilfemassnahmenArt12
  | entwicklungUeberwachungsIndikatorenArt15
deriving DecidableEq, Repr

/-- Art. 13 Abs. 3: Ist die Konsultation relevanter Interessenträger in diesem Schritt zwingend?
    * Omnibus I strich Buchst. c (Aussetzung/Beendigung) und Buchst. e (Überwachungsindikatoren)! -/
def konsultationZwingendArt13Abs3 (f : CsdddFassung) (s : KonsultationsSchrittArt13) : Bool :=
  match s with
  | .sammlungErmittlungPriorisierungArt8Und9
  | .entwicklungAktionsplaeneArt10Und11
  | .annahmeAbhilfemassnahmenArt12 => true
  | .entscheidungUeberAussetzungOderBeendigung
  | .entwicklungUeberwachungsIndikatorenArt15 =>
    match f with
    | .erstfassung2024 | .stopTheClock2025 => true
    | .omnibusI2026 => false

/-- Beschwerdebefugte Kategorie nach Art. 14 Abs. 2 Buchst. a–c. -/
inductive BeschwerdefuehrerArt14 where
  /-- Buchst. a: Betroffene (oder vernünftigerweise möglicherweise betroffene) natürliche oder
      juristische Person sowie deren rechtmäßiger Vertreter (z. B. NGO / Menschenrechtsverteidiger). -/
  | betroffenePersonOderVertreter
  /-- Buchst. b: Gewerkschaft oder Arbeitnehmervertreter für in der Aktivitätskette tätige Personen. -/
  | gewerkschaftOderArbeitnehmervertreter
  /-- Buchst. c: Zivilgesellschaftliche Organisation mit einschlägiger Erfahrung — *ausschließlich*
      bei negativen Auswirkungen auf die Umwelt! -/
  | umweltZivilgesellschaft
  /-- Nicht unter Art. 14 Abs. 2 fallende Person/Stelle (kann aber Art. 14 Abs. 5 Meldung nutzen!). -/
  | sonstigeStelleOhneAbs2Status
deriving DecidableEq, Repr

/-- Art. 14 Abs. 1–2: Ist die Beschwerde beim Beschwerdeverfahren des Unternehmens zulässig?
    Beachte: Im Gegensatz zur Hinweisgeber-RL (EU) 2019/1937 ist *kein* beruflicher Kontext nötig;
    zivilgesellschaftliche Organisationen nach Buchst. c sind aber auf **Umweltauswirkungen**
    beschränkt! -/
def beschwerdebefugtArt14Abs2 (k : BeschwerdefuehrerArt14)
    (berechtigteBedenken : Option Bool) (betrifftUmweltauswirkung : Option Bool) : Ergebnis :=
  match k with
  | .sonstigeStelleOhneAbs2Status => .nein
  | .betroffenePersonOderVertreter | .gewerkschaftOderArbeitnehmervertreter =>
    optionBoolZuErgebnis berechtigteBedenken
  | .umweltZivilgesellschaft =>
    ergebnisUnd (optionBoolZuErgebnis berechtigteBedenken)
      (optionBoolZuErgebnis betrifftUmweltauswirkung)

/-- Art. 14 Abs. 3 UAbs. 2: Gilt eine negative Auswirkung als im Sinne von Art. 8 ermittelt
    (mit anschließender Maßnahmenpflicht nach Art. 10–12), wenn eine Beschwerde begründet ist? -/
def alsNachArt8ErmitteltDurchBeschwerde (beschwerdeBegruendet : Option Bool) : Ergebnis :=
  optionBoolZuErgebnis beschwerdeBegruendet

/-- Art. 14 Abs. 5: Kann eine Person oder Stelle eine anonyme oder vertrauliche Meldung über den
    Meldemechanismus einreichen (auch ohne Abs.-2-Beschwerdestatus und ohne beruflichen Kontext)? -/
def meldungZulaessigArt14Abs5 (informationenOderBedenkenUeberAuswirkungen : Option Bool) : Ergebnis :=
  optionBoolZuErgebnis informationenOderBedenkenUeberAuswirkungen

/-- Art. 15: Reguläres Mindest-Überwachungsintervall in Monaten (ohne wesentliche Änderung/Anlass):
    * `erstfassung2024` / `stopTheClock2025`: alle `12` Monate;
    * `omnibusI2026` (`02024L1760-20260318`): alle `60` Monate (5 Jahre)! -/
def ueberwachungsIntervallMonateArt15 : CsdddFassung → Nat
  | .erstfassung2024 | .stopTheClock2025 => 12
  | .omnibusI2026 => 60

/-- Art. 22 (Status nach `02024L1760-20260318`): Besteht eine CSDDD-Pflicht zur Annahme und
    Umsetzung eines Übergangsplans zur Eindämmung des Klimawandels?
    * `erstfassung2024` / `stopTheClock2025`: `.ja` für jedes in den Anwendungsbereich fallende
      Unternehmen (Erfüllungsvermutung für die Annahme bei CSRD-Plan nach Art. 22 Abs. 2).
    * `omnibusI2026`: **`.nein`** — Art. 22 wurde durch Art. 4 Nr. 16 `RL (EU) 2026/470` vollständig
      gestrichen! -/
def klimaplanPflichtArt22 (f : CsdddFassung) (unternehmenImAnwendungsbereich : Ergebnis) : Ergebnis :=
  match f with
  | .omnibusI2026 => .nein
  | .erstfassung2024 | .stopTheClock2025 => unternehmenImAnwendungsbereich

/-! ## Aufsicht, Amtshilfe und Sanktionen (Art. 24–28) -/

/-- Lesart zur deutschen Terminologie „Zwangsgelder“ in Art. 27 Abs. 1, 3, 4 vs. EN „pecuniary
    penalties“ / FR „sanctions pécuniaires“ (und ErwG 77 DE „Geldbußen“). -/
inductive LesartArt27Sanktionsart where
  /-- Unionsrechtskonforme Lesart nach EN („pecuniary penalties“), FR („sanctions pécuniaires“)
      und ErwG 77 DE („Geldbußen“): echte repressive Geldbuße auch für abgeschlossene Verstöße. -/
  | enFrRepressiveGeldbusse
  /-- Isoliert verwaltungsrechtliche DE-Wortlautlesart („Zwangsgelder“): bloßes Beugemittel zur
      Durchsetzung künftigen Verhaltens, nicht für abgeschlossene Vergangenheitsverstöße. -/
  | deWortlautNurBeugeZwangsgeld
deriving DecidableEq, Repr

/-- Art. 27 Abs. 4 (exakte Ganzzahl-Prozentrechnung ohne Rundungsfehler!):
    Prüft, ob eine gesetzliche nationale Sanktionsobergrenze (`nationaleObergrenzeEur`) bei gegebenem
    maßgeblichem weltweitem Nettoumsatz (`weltweiterNettoumsatzEur`, ggf. konsolidiert bei
    obersten Muttergesellschaften) der jeweiligen CSDDD-Fassung entspricht:
    * `erstfassung2024` / `stopTheClock2025`: **Untergrenze für das Höchstmaß** `≥ 5 %`
      (`100 * nationaleObergrenzeEur ≥ 5 * weltweiterNettoumsatzEur`).
    * `omnibusI2026`: **einheitlich festgelegte Obergrenze** `= 3 %`
      (`100 * nationaleObergrenzeEur = 3 * weltweiterNettoumsatzEur`). -/
def sanktionsObergrenzeKonformArt27Abs4 (f : CsdddFassung)
    (nationaleObergrenzeEur weltweiterNettoumsatzEur : Nat) : Bool :=
  match f with
  | .erstfassung2024 | .stopTheClock2025 =>
    100 * nationaleObergrenzeEur ≥ 5 * weltweiterNettoumsatzEur
  | .omnibusI2026 =>
    100 * nationaleObergrenzeEur = 3 * weltweiterNettoumsatzEur

/-- Art. 27 Abs. 4: Prüft in exakter Ganzzahlarithmetik, ob eine konkret verhängte geldliche
    Sanktion (`sanktionEur`) die einheitliche 3-%-Obergrenze von `02024L1760-20260318` einhält. -/
def einzelSanktionInnerhalbObergrenzeOmnibusI (sanktionEur weltweiterNettoumsatzEur : Nat) : Bool :=
  100 * sanktionEur ≤ 3 * weltweiterNettoumsatzEur

/-- Art. 27 Abs. 5 vs. ErwG 76: Mindestdauer der Veröffentlichung von Sanktionsbeschlüssen in
    Jahren — verbindlicher Normtext (`5` Jahre) vs. ErwG 76 (`3` Jahre in DE, EN und FR!). -/
def mindestVeroeffentlichungJahreArt27Abs5 : Nat := 5
def mindestVeroeffentlichungJahreErwG76 : Nat := 3

/-- Art. 28 Abs. 4 (exakte Kalendermonats-Ordnungszahl wie `DSGVO/FristenUndAuskunft.lean`,
    ohne fehlerhafte 30-Tage-Rundung): Prüft, ob die Amtshilfe einer Aufsichtsbehörde fristgerecht
    erfolgt (`kalendermonatNachEingang`: `1` = innerhalb 1 Monat, `2`–`3` = innerhalb 2–3 Monaten). -/
def amtshilfeFristgerechtArt28Abs4 (kalendermonatNachEingang : Nat)
    (verlaengerungErforderlichUndBegruendet : Option Bool)
    (unverzueglichGehandelt : Option Bool) : Ergebnis :=
  if kalendermonatNachEingang == 0 then .offen
  else if kalendermonatNachEingang > 3 then .nein
  else if kalendermonatNachEingang == 1 then
    optionBoolZuErgebnis unverzueglichGehandelt
  else
    -- Monate 2 oder 3: nur bei erforderlicher & begründeter Verlängerung zulässig
    ergebnisUnd (optionBoolZuErgebnis verlaengerungErforderlichUndBegruendet)
      (optionBoolZuErgebnis unverzueglichGehandelt)

/-! ## Zivilrechtliche Haftung (Art. 29 — Vorher- und Nachher-Omnibus-I) -/

/-- Sachverhalt zur Prüfung der zivilrechtlichen Haftung dem Grunde nach gemäß Art. 29
    (`32024L1760` Art. 29 Abs. 1 vs. `02024L1760-20260318` Art. 29 Abs. 2 nach Streichung von Abs. 1). -/
structure HaftungsFallArt29 where
  /-- Vorsätzliche oder fahrlässige Nichteinhaltung von Sorgfaltspflichten (Art. 10/11 a. F.;
      Sorgfaltspflichten im Rahmen der Richtlinie n. F.). -/
  pflichtverstossVorsaetzlichOderFahrlaessig : Option Bool
  /-- Diente die verletzte Anhang-Pflicht dem Schutz der betroffenen Person und wurde ein
      geschütztes Rechtsinteresse geschädigt? -/
  schutzgesetzUndRechtsgutSchaden : Option Bool
  /-- Kausalität zwischen Pflichtverstoß und Schaden (nach nationalem Recht, ErwG 79). -/
  kausalitaetGegeben : Option Bool
  /-- Wurde der Schaden *lediglich* von Geschäftspartnern in der Aktivitätskette verursacht?
      (Ausschlussgrund nach Art. 29 Abs. 1 UAbs. 2 a. F.!) -/
  nurDurchGeschaeftspartnerVerursacht : Option Bool
  /-- Sieht das anwendbare nationale Haftungsrecht einen Schadensersatzanspruch für diese
      Sorgfaltspflichtverletzung vor? (Entscheidend nach Omnibus I wegen Streichung Art. 29 Abs. 1!) -/
  nationalesHaftungsrechtBegruendetHaftung : Option Bool
  /-- Greift der Omnibus-I-Safe-Harbour nach Art. 10 Abs. 6 UAbs. 2 / Art. 11 Abs. 7 UAbs. 2
      (bloße Fortführung bei vernünftiger Erfolgsaussicht eines verstärkten Aktionsplans)? -/
  safeHarbourVerstaerkterPlanGreift : Option Bool := some false
deriving DecidableEq, Repr

/-- Art. 29 Abs. 1 (a. F.) vs. Art. 29 Abs. 2 (n. F. nach Omnibus I): Besteht eine zivilrechtliche
    Haftung dem Grunde nach?
    * `erstfassung2024` / `stopTheClock2025`: unionsrechtlich vorgegebener Haftungstatbestand
      nach Art. 29 Abs. 1 (mit zwingendem Ausschluss bei Alleinverursachung durch Geschäftspartner).
    * `omnibusI2026`: Art. 29 Abs. 1 ist gestrichen — Haftung dem Grunde nach richtet sich
      ausschließlich nach nationalem Recht (bei `none` ehrlich `.offen`), wobei der Safe Harbour
      der Art. 10 Abs. 6 UAbs. 2 / Art. 11 Abs. 7 UAbs. 2 eine Haftung nach Art. 29 ausschließt. -/
def zivilrechtlicheHaftungDemGrundeNachArt29 (f : CsdddFassung) (h : HaftungsFallArt29) :
    Ergebnis :=
  match f with
  | .erstfassung2024 | .stopTheClock2025 =>
    ergebnisUnd (optionBoolZuErgebnis h.pflichtverstossVorsaetzlichOderFahrlaessig)
      (ergebnisUnd (optionBoolZuErgebnis h.schutzgesetzUndRechtsgutSchaden)
        (ergebnisUnd (optionBoolZuErgebnis h.kausalitaetGegeben)
          (optionBoolNichtZuErgebnis h.nurDurchGeschaeftspartnerVerursacht)))
  | .omnibusI2026 =>
    match h.safeHarbourVerstaerkterPlanGreift with
    | some true => .nein
    | some false =>
      ergebnisUnd (optionBoolZuErgebnis h.nationalesHaftungsrechtBegruendetHaftung)
        (optionBoolZuErgebnis h.kausalitaetGegeben)
    | none =>
      match h.nationalesHaftungsrechtBegruendetHaftung, h.kausalitaetGegeben with
      | some false, _ | _, some false => .nein
      | _, _ => .offen

/-- Art. 29 Abs. 2: Besteht Anspruch auf vollständige Entschädigung ohne Überkompensierung?
    Strafschadensersatz und Mehrfachentschädigung sind unionsrechtlich verboten (`.nein`). -/
def entschaedigungZulaessigArt29Abs2 (haftungBesteht : Ergebnis)
    (fuehrtZuUeberkompensierung : Option Bool) : Ergebnis :=
  ergebnisUnd haftungBesteht (optionBoolNichtZuErgebnis fuehrtZuUeberkompensierung)

/-- Art. 29 Abs. 3 Buchst. a: Sachverhalt zur Prüfung von Mindestdauer und Fristbeginn der
    Verjährung (fortbestehende EU-Mindestgarantie auch nach Omnibus I!). -/
structure VerjaehrungsLageArt29Abs3a where
  /-- Gesetzliche Verjährungsdauer im nationalen Umsetzungsrecht (in Jahren). -/
  nationaleCsdddFristJahre : Nat
  /-- Allgemeine nationale deliktische Verjährungsfrist (in Jahren). -/
  allgemeineNationaleDeliktsFristJahre : Nat
  /-- Wurde der Verstoß bereits beendet? -/
  verstossBeendet : Option Bool
  /-- Hat der Kläger Kenntnis (oder vernünftigerweise erwartbare Kenntnis) vom Verhalten und
      dessen Verstoßcharakter (Ziff. i)? -/
  kenntnisVerhaltenUndVerstoss : Option Bool
  /-- Kenntnis / Kennenmüssen vom eigenen Schaden durch den Verstoß (Ziff. ii)? -/
  kenntnisSchaden : Option Bool
  /-- Kenntnis / Kennenmüssen von der Identität des Rechtsverletzers (Ziff. iii)? -/
  kenntnisIdentitaet : Option Bool
deriving DecidableEq, Repr

/-- Art. 29 Abs. 3 Buchst. a UAbs. 2: Genügt die nationale Verjährungsdauer der doppelten
    Unions-Untergrenze (`≥ 5` Jahre UND `≥` allgemeine nationale deliktische Verjährungsfrist)? -/
def verjaehrungsdauerKonformArt29Abs3a (v : VerjaehrungsLageArt29Abs3a) : Bool :=
  v.nationaleCsdddFristJahre ≥ 5 &&
  v.nationaleCsdddFristJahre ≥ v.allgemeineNationaleDeliktsFristJahre

/-- Art. 29 Abs. 3 Buchst. a UAbs. 3: Darf die Verjährungsfrist bereits zu laufen beginnen?
    Sie beginnt **nicht**, bevor der Verstoß beendet wurde UND alle drei Kenntniselemente
    (Ziff. i, ii, iii) erfüllt sind! -/
def verjaehrungDarfBeginnenArt29Abs3a (v : VerjaehrungsLageArt29Abs3a) : Ergebnis :=
  ergebnisUnd (optionBoolZuErgebnis v.verstossBeendet)
    (ergebnisUnd (optionBoolZuErgebnis v.kenntnisVerhaltenUndVerstoss)
      (ergebnisUnd (optionBoolZuErgebnis v.kenntnisSchaden)
        (optionBoolZuErgebnis v.kenntnisIdentitaet)))

/-- Art. 29 Abs. 3 Buchst. e: Gerichtliche Anordnung der Beweisoffenlegung (inkl. vertraulicher
    Informationen bei wirksamen Schutzmaßnahmen). -/
structure BeweisoffenlegungLageArt29Abs3e where
  klageErhoben : Bool
  plausibilitaetHinreichendBegruendet : Option Bool
  beweismittelInVerfuegungsgewaltUnternehmen : Option Bool
  erforderlichUndVerhaeltnismaessig : Option Bool
  enthaeltVertraulicheInfos : Bool
  sachdienlichFuerKlage : Option Bool
  wirksameSchutzmassnahmenVerfuegbar : Option Bool
deriving DecidableEq, Repr

/-- Art. 29 Abs. 3 Buchst. e: Darf das nationale Gericht die Offenlegung der Beweismittel anordnen? -/
def beweisoffenlegungZulaessigArt29Abs3e (b : BeweisoffenlegungLageArt29Abs3e) : Ergebnis :=
  if !b.klageErhoben then .nein
  else
    let basis :=
      ergebnisUnd (optionBoolZuErgebnis b.plausibilitaetHinreichendBegruendet)
        (ergebnisUnd (optionBoolZuErgebnis b.beweismittelInVerfuegungsgewaltUnternehmen)
          (optionBoolZuErgebnis b.erforderlichUndVerhaeltnismaessig))
    if !b.enthaeltVertraulicheInfos then basis
    else
      ergebnisUnd basis
        (ergebnisUnd (optionBoolZuErgebnis b.sachdienlichFuerKlage)
          (optionBoolZuErgebnis b.wirksameSchutzmassnahmenVerfuegbar))

/-- Art. 29 Abs. 4: Bieten die Teilnahme an Industrie- oder Multi-Stakeholder-Initiativen,
    Drittüberprüfungen oder Vertragsklauseln einen Haftungsausschluss (Safe Harbour)?
    Immer `.nein` (sie schließen eine Haftung nach nationalem Recht niemals aus). -/
def haftungsausschlussDurchInitiativenOderAuditsArt29Abs4
    (_teilnahmeInitiative _drittueberpruefung _vertragsklauseln : Bool) : Ergebnis :=
  .nein

/-- Art. 29 Abs. 5 UAbs. 2: Besteht gesamtschuldnerische Haftung zwischen Unternehmen und
    Tochterunternehmen bzw. direktem/indirektem Geschäftspartner bei gemeinsamer Verursachung? -/
def gesamtschuldnerischeHaftungArt29Abs5 (gemeinsamVerursacht : Option Bool) : Ergebnis :=
  optionBoolZuErgebnis gemeinsamVerursacht

/-! ## Beweise, Grenzwerte und Struktursätze -/

/-- **Exakte `5 000`-Beschäftigten-Doppelkante** (Art. 2 Abs. 1 Buchst. a vs. Art. 8 Abs. 2a Buchst. a):
    Ein EU-Unternehmen mit **exakt `5 000` Beschäftigten** (und z. B. `2 Mrd. EUR` Umsatz)
    * fällt *nicht* unter Art. 2 Abs. 1 Buchst. a (`5000 > 5000` ist falsch → `.nein`),
    * genießt als Geschäftspartner aber zugleich *nicht* den Informationsschutzschild des
      Art. 8 Abs. 2a Buchst. a (`5000 < 5000` ist falsch → `.nein`!),
    während `4 999` Beschäftigte den Schutzschild auslösen (`.ja`) und `5 001` Beschäftigte in
    Art. 2 Abs. 1 Buchst. a hineinfallen (`.ja`). -/
theorem art2_vs_art8Abs2a_exakte_5000_doppelkante :
    let kz5000 : GeschaeftsjahrKennzahlen := {
      einzelBeschaeftigte := some 5000
      einzelNettoumsatzEur := some 2_000_000_000
      istObersteMuttergesellschaft := false
    }
    let kz5001 : GeschaeftsjahrKennzahlen := {
      einzelBeschaeftigte := some 5001
      einzelNettoumsatzEur := some 2_000_000_000
      istObersteMuttergesellschaft := false
    }
    schwellenBedingungImJahr .omnibusI2026 (.mitgliedstaat .DE) kz5000 = .nein ∧
    unterliegtInformationsschutzSchildArt8Abs2a (some 5000) = .nein ∧
    unterliegtInformationsschutzSchildArt8Abs2a (some 4999) = .ja ∧
    schwellenBedingungImJahr .omnibusI2026 (.mitgliedstaat .DE) kz5001 = .ja := by
  decide

/-- Art. 22 & Art. 15 & Art. 10 Abs. 6 / Art. 11 Abs. 7 (Omnibus-I-Kernänderungen):
    * Klimaplanpflicht (Art. 22) entfällt unter Omnibus I stets (`.nein`), war in `32024L1760`
      bei erfassten Unternehmen `.ja`.
    * Überwachungsintervall (Art. 15) verfünffacht sich von `12` auf `60` Monate.
    * Ultima Ratio (Art. 10 Abs. 6 / Art. 11 Abs. 7): Beendigungspflicht entfällt unter Omnibus I
      zugunsten bloßer Aussetzung (und entfällt ganz bei offensichtlich schwerwiegenderen Folgen). -/
theorem omnibusI_kernwandel_klimaplan_ueberwachung_ultimaratio :
    let uKritisch : UltimaRatioLage := {
      vorrangigeMassnahmenErfolglos := some true
      schwerwiegendeAuswirkung := some true
      verstaerkterPlanErfolgsaussicht := some false
      aussetzungOffensichtlichSchwerwiegender := some false
    }
    let uGegenausnahme : UltimaRatioLage := {
      uKritisch with aussetzungOffensichtlichSchwerwiegender := some true
    }
    klimaplanPflichtArt22 .erstfassung2024 .ja = .ja ∧
    klimaplanPflichtArt22 .omnibusI2026 .ja = .nein ∧
    ueberwachungsIntervallMonateArt15 .erstfassung2024 = 12 ∧
    ueberwachungsIntervallMonateArt15 .omnibusI2026 = 60 ∧
    bestimmeUltimaRatio .erstfassung2024 uKritisch = .beendigungAlsLetztesMittel ∧
    bestimmeUltimaRatio .omnibusI2026 uKritisch = .aussetzungUndVerstaerkterPlan ∧
    bestimmeUltimaRatio .omnibusI2026 uGegenausnahme = .keineAussetzungOderBeendigung := by
  decide

/-- Art. 27 Abs. 4 (exakte Ganzzahl-Prozentrechnung ohne Rundung):
    Bei `1 500 000 001 EUR` Umsatz (nicht durch 100 teilbar!):
    * Eine nationale Obergrenze von `3 %` (`45 000 000 EUR` bei `1 500 000 000 EUR` Umsatz) ist
      unter Omnibus I konform (`true`), unter `32024L1760` (`≥ 5 %`) unzulässig (`false`).
    * Eine nationale Obergrenze von `5 %` (`75 000 000 EUR`) war unter `32024L1760` konform (`true`),
      verstößt aber unter der einheitlichen `3 %`-Obergrenze von Omnibus I gegen Art. 27 Abs. 4
      (`false`)!
    * Ein einzelnes Bußgeld von `45 000 001 EUR` bei `1 500 000 000 EUR` Umsatz überschreitet `3 %`
      um exakt 1 EUR (`false`), `45 000 000 EUR` liegt exakt auf der Grenze (`true`). -/
theorem art27_4_sanktionsobergrenze_exakt_und_omnibusI_umkehr :
    sanktionsObergrenzeKonformArt27Abs4 .omnibusI2026 45_000_000 1_500_000_000 = true ∧
    sanktionsObergrenzeKonformArt27Abs4 .erstfassung2024 45_000_000 1_500_000_000 = false ∧
    sanktionsObergrenzeKonformArt27Abs4 .erstfassung2024 75_000_000 1_500_000_000 = true ∧
    sanktionsObergrenzeKonformArt27Abs4 .omnibusI2026 75_000_000 1_500_000_000 = false ∧
    einzelSanktionInnerhalbObergrenzeOmnibusI 45_000_000 1_500_000_000 = true ∧
    einzelSanktionInnerhalbObergrenzeOmnibusI 45_000_001 1_500_000_000 = false ∧
    mindestVeroeffentlichungJahreArt27Abs5 = 5 ∧
    mindestVeroeffentlichungJahreErwG76 = 3 := by
  decide

/-- Art. 29 Abs. 1–3 (Omnibus-I-Haftungswandel & Verjährungsuntergrenzen):
    * Unter `32024L1760` schloss Alleinverursachung durch Geschäftspartner die Haftung aus (`.nein`),
      während Eigen- oder Mitverursachung zwingend `.ja` ergab.
    * Unter `02024L1760-20260318` hängt die Haftung dem Grunde nach ohne nationale Festlegung
      ehrlich an `.offen` (`nationalesHaftungsrechtBegruendetHaftung := none`).
    * Die Verjährungsfrist nach Art. 29 Abs. 3 Buchst. a erfordert zwingend mindestens `5` Jahre
      UND mindestens die allgemeine nationale Deliktsfrist sowie Beendigung + Dreifachkenntnis. -/
theorem art29_haftungswandel_und_verjaehrung :
    let fallMitverursacht : HaftungsFallArt29 := {
      pflichtverstossVorsaetzlichOderFahrlaessig := some true
      schutzgesetzUndRechtsgutSchaden := some true
      kausalitaetGegeben := some true
      nurDurchGeschaeftspartnerVerursacht := some false
      nationalesHaftungsrechtBegruendetHaftung := none
    }
    let fallNurPartner : HaftungsFallArt29 := {
      fallMitverursacht with nurDurchGeschaeftspartnerVerursacht := some true
    }
    let verj4 : VerjaehrungsLageArt29Abs3a := {
      nationaleCsdddFristJahre := 4
      allgemeineNationaleDeliktsFristJahre := 3
      verstossBeendet := some true
      kenntnisVerhaltenUndVerstoss := some true
      kenntnisSchaden := some true
      kenntnisIdentitaet := some true
    }
    let verj5AberAllgemein10 : VerjaehrungsLageArt29Abs3a := {
      verj4 with nationaleCsdddFristJahre := 5, allgemeineNationaleDeliktsFristJahre := 10
    }
    let verj10NochAktiv : VerjaehrungsLageArt29Abs3a := {
      verj5AberAllgemein10 with nationaleCsdddFristJahre := 10, verstossBeendet := some false
    }
    let verj10OffeneKenntnis : VerjaehrungsLageArt29Abs3a := {
      verj10NochAktiv with verstossBeendet := some true, kenntnisIdentitaet := none
    }
    zivilrechtlicheHaftungDemGrundeNachArt29 .erstfassung2024 fallMitverursacht = .ja ∧
    zivilrechtlicheHaftungDemGrundeNachArt29 .erstfassung2024 fallNurPartner = .nein ∧
    zivilrechtlicheHaftungDemGrundeNachArt29 .omnibusI2026 fallMitverursacht = .offen ∧
    verjaehrungsdauerKonformArt29Abs3a verj4 = false ∧
    verjaehrungsdauerKonformArt29Abs3a verj5AberAllgemein10 = false ∧
    verjaehrungsdauerKonformArt29Abs3a verj10NochAktiv = true ∧
    verjaehrungDarfBeginnenArt29Abs3a verj10NochAktiv = .nein ∧
    verjaehrungDarfBeginnenArt29Abs3a verj10OffeneKenntnis = .offen := by
  decide

/-- Art. 29 Abs. 4: Teilnahme an Initiativen, Drittprüfungen und Vertragsklauseln schließt eine
    zivilrechtliche Haftung niemals aus. -/
theorem art29_4_kein_safe_harbour_durch_audits (i d v : Bool) :
    haftungsausschlussDurchInitiativenOderAuditsArt29Abs4 i d v = .nein := rfl

end EuLawLean.CSDDD
