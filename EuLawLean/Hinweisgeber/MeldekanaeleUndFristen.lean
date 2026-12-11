import EuLawLean.Hinweisgeber.GeltungUndAnwendungsbereich

/-!
# Hinweisgeber-Richtlinie: Meldekanäle, Schwellenwerte, Fristen und Offenlegung (Art. 7–18 RL (EU) 2019/1937)

Rechtsakt: Richtlinie (EU) 2019/1937 des Europäischen Parlaments und des Rates vom 23. Oktober 2019
zum Schutz von Personen, die Verstöße gegen das Unionsrecht melden (konsolidierte Fassung vom
**30. 12. 2024**, `02019L1937-20241230`; Erwägungsgründe aus Erstfassung `32019L1937`).

Modelliert:
* **Dreistufiges Meldesystem und freies Wahlrecht (Art. 7 und Art. 10):**
  - Kein zwingender Vorrang interner Meldungen: Hinweisgeber können nach Art. 10 entweder erst
    intern und dann extern oder **direkt extern** melden; Art. 7 Abs. 2 begründet lediglich eine
    Förderungs- und Informationspflicht der Mitgliedstaaten (ErwG 33, 47, 61–62).
* **Interne Meldekanäle und Schwellenwerte (Art. 8–9):**
  - `50`-Arbeitnehmer-Schwelle für juristische Personen des privaten Sektors (Art. 8 Abs. 3) mit
    **`0`-Arbeitnehmer-Schwelle** für Unternehmen unter Anhang Teil I.B und Teil II
    (Finanzdienstleistungen, Geldwäsche, Sektorakte nach Art. 8 Abs. 4);
  - Gemeinsame Ressourcen für Entgegennahme und Untersuchungen bei `50–249` Arbeitnehmern im
    privaten Sektor unter Fortbestand der eigenen Vertraulichkeits-, Rückmeldungs- und
    Abhilfepflichten (Art. 8 Abs. 6);
  - Risikobasierte mitgliedstaatliche Verpflichtungsoption für private Unternehmen unter `50`
    Arbeitnehmern samt Kommissionsnotifizierung (Art. 8 Abs. 7–8);
  - Grundsatzpflicht aller juristischen Personen des öffentlichen Sektors mit mitgliedstaatlicher
    Ausnahmeoption für Gemeinden mit **weniger als `10 000` Einwohnern ODER weniger als `50`
    Arbeitnehmern** sowie sonstige öffentliche Stellen unter `50` Arbeitnehmern (Art. 8 Abs. 9
    UAbs. 2 — disjunktives „oder“!) und gemeinsame kommunale Kanäle bei Trennung von externen
    Kanälen (Art. 8 Abs. 9 UAbs. 3);
  - Zugangs-Asymmetrie des Art. 8 Abs. 2: verpflichtend nur für Arbeitnehmer (Art. 4 Abs. 1
    Buchst. a), fakultativ für Art. 4 Abs. 1 Buchst. b–d und Art. 4 Abs. 2, ohne Nennung von
    Bewerbern nach Art. 4 Abs. 3;
  - `7`-Tage-Eingangsbestätigung (Art. 9 Abs. 1 Buchst. b — ohne Identitätsgefährdungsausnahme!),
    `3`-Monate-Rückmeldung ab Bestätigung bzw. ab Ablauf der 7-Tage-Frist bei unterbliebener
    Bestätigung (Art. 9 Abs. 1 Buchst. f — mit `LesartArt9Abs1fVerspaeteteBestaetigung` für die
    echte Wortlautanomalie bei **verspäteter** Bestätigung nach Tag `7`, während das bloße
    Unterlassen der Bestätigung denselben Starttag `7` wie eine rechtmäßige Bestätigung an Tag `7`
    ergibt) sowie schriftliche **oder** mündliche Meldung einschl. physischer Zusammenkunft
    (Art. 9 Abs. 2);
  - Spannungsverhältnis zwischen dem Wortlaut der Null-Schwelle in Art. 8 Abs. 4 (jede Erfassung
    durch Anhang-I.B/II-Rechtsakte, auch ohne sektorale Kanalpflicht wie EMIR) und **ErwG 50**
    (nur Privatunternehmen mit sektoraler Kanalpflicht) über `LesartArt8Abs4Nullschwelle`.
* **Externe Meldekanäle, Fristen und Weiterleitung (Art. 10–14):**
  - Unabhängige und autonome Kanäle in schriftlicher **und** mündlicher Form einschl. physischer
    Zusammenkunft (Art. 11 Abs. 2 Buchst. a, Art. 12 Abs. 1–2 — strenger als Art. 9 Abs. 2!);
  - `7`-Tage-Eingangsbestätigung („umgehend, und in jedem Fall innerhalb von sieben Tagen“) mit
    Ausnahme bei ausdrücklichem Widerspruch des Hinweisgebers oder drohender Gefährdung des
    Identitätsschutzes (Art. 11 Abs. 2 Buchst. b);
  - `3`-Monate-Rückmeldung, verlängerbar auf `6` Monate in hinreichend begründeten Fällen
    (Art. 11 Abs. 2 Buchst. d), Mitteilung des abschließenden Untersuchungsergebnisses (Buchst. e)
    und rechtzeitige Weiterleitung an zuständige EU-Organe, Einrichtungen und sonstige Stellen
    (Art. 11 Abs. 2 Buchst. f);
  - Weiterleitung durch unzuständige nationale Behörden an die zuständige Behörde innerhalb
    angemessener Frist mit unverzüglicher Benachrichtigung des Hinweisgebers (Art. 11 Abs. 6);
  - Fakultative Verfahrensbeendigung bei eindeutig geringfügigen Verstößen oder wiederholten
    Meldungen ohne neue Informationen bei unberührtem Hinweisgeberschutz (Art. 11 Abs. 3–4) sowie
    Priorisierung bei hohem Aufkommen unbeschadet der 3- bzw. 6-Monatsfrist (Art. 11 Abs. 5);
  - Regelmäßige Verfahrensüberprüfung mindestens alle `3` Jahre (Art. 14).
* **Offenlegung gegenüber der Öffentlichkeit (Art. 15):**
  - Stufe 1 (Art. 15 Abs. 1 Buchst. a): vorherige interne **und** externe oder direkte externe
    Meldung (allein interne Meldung genügt nicht!) ohne geeignete Maßnahmen innerhalb der
    Rückmeldefrist nach Art. 9 Abs. 1 Buchst. f oder Art. 11 Abs. 2 Buchst. d;
  - Stufe 2 (Art. 15 Abs. 1 Buchst. b): unmittelbare oder offenkundige Gefährdung des öffentlichen
    Interesses (Notsituation, Gefahr irreversiblen Schadens, Ziff. i) ODER drohende Repressalien
    bzw. geringe Aussichten auf wirksames Vorgehen extern (Beweisvernichtung, Behördenkollusion,
    Beteiligung der Behörde, Ziff. ii);
  - Presse-Vorbehalt des Art. 15 Abs. 2 bei spezifischem nationalen Schutzsystem für die
    Meinungs- und Informationsfreiheit.
* **Vertraulichkeit, Datenschutz und Dokumentation (Art. 16–18):**
  - Vertraulichkeitsgebot und enge Offenlegungsausnahme nach Art. 16 Abs. 1–3 samt vorheriger
    schriftlicher Unterrichtung (sofern keine Untersuchungsgefährdung) sowie Geschäftsgeheimnis-
    Zweckbindung nach Art. 16 Abs. 4;
  - Datenschutzkonformität nach DSGVO, JI-RL (EU) 2016/680 und EU-DSVO (EU) 2018/1725 sowie
    Erhebungsverbot und unverzügliche Löschpflicht für offensichtlich irrelevante Daten (Art. 17);
  - Dokumentations-, Speicherbegrenzungs-, Einwilligungs- und Protokollprüfungsrechte (Art. 18).

Lesarten:
* `LesartArt8Abs4Nullschwelle`: `.wortlautArt8Abs4JedeErfassung` (Art. 8 Abs. 4 wörtlich: jede
  Erfassung durch Anhang Teil I.B/II hebt die 50er-Schwelle auf) vs.
  `.teleologischNachErwG50NurBeiSektorKanalpflicht` (ErwG 50: nur Unternehmen mit eigener
  sektoraler Kanalpflicht; rechtlich nicht verbindlich nach EuGH C-162/97 *Nilsson*, Rn. 54).
* `LesartArt9Abs1fVerspaeteteBestaetigung`: `.wortlautStartBeiBestaetigung` (wörtlicher
  Fristbeginn bei verspäteter Bestätigung an Tag `t > 7`) vs. `.teleologischGekapptAufSieben`
  (Begrenzung auf `min t 7`, damit verspätete Bestätigung nicht besserstellt als Unterlassen).

Nicht modelliert:
* Einzelkatalog der behördlichen Website-Veröffentlichungspflichten nach Art. 13 Buchst. a–h
  (ausgenommen die systematische Anbindung an Art. 17 und Art. 21 Abs. 2) sowie Schulungsdetails
  nach Art. 12 Abs. 4–5.
* Kalendertagsgenaue Monatslängen (28–31 Tage): Monatsfristen werden exakt als Paar
  `(volleMonate, ueberschussTage)` abgebildet.
* Unbestimmte Rechtsbegriffe („umgehend“, „angemessener Zeitrahmen“, „hinreichend begründeter
  Fall“, „geeignete Maßnahmen“, „eindeutig geringfügig“, „offensichtlich nicht relevant“): sie
  werden als `Option Bool` übergeben und liefern bei `none` ehrlich `Ergebnis.offen`.
-/

namespace EuLawLean.Hinweisgeber

open EuLawLean

/-! ## Wörtliche Zitate (`02019L1937-20241230` & `32019L1937`) -/

def art7_1_bis_2 : Zitat := zitat "02019L1937-20241230" "Art. 7 Abs. 1–2"
  "(1) Unbeschadet der Artikel 10 und 15 können Informationen über Verstöße grundsätzlich unter \
  Nutzung der internen Meldekanäle und Verfahren nach Maßgabe dieses Kapitels gemeldet werden. \
  (2) Die Mitgliedstaaten setzen sich dafür ein, dass die Meldung über interne Meldekanäle \
  gegenüber der Meldung über externe Meldekanäle in den Fällen bevorzugt wird, in denen intern \
  wirksam gegen den Verstoß vorgegangen werden kann und der Hinweisgeber keine Repressalien \
  befürchtet."

def art8_1_bis_4 : Zitat := zitat "02019L1937-20241230" "Art. 8 Abs. 1–4"
  "(1) Die Mitgliedstaaten stellen sicher, dass juristische Personen des privaten und öffentlichen \
  Sektors Kanäle und Verfahren für interne Meldungen und für Folgemaßnahmen einrichten; sofern \
  nach nationalem Recht vorgesehen, nach Rücksprache und im Einvernehmen mit den Sozialpartnern. \
  (2) Die Kanäle und Verfahren gemäß Absatz 1 dieses Artikels müssen den Arbeitnehmern der \
  juristischen Person die Meldung von Informationen über Verstöße ermöglichen. Sie können auch \
  den in Artikel 4 Absatz 1 Buchstaben b, c und d und Artikel 4 Absatz 2 genannten anderen \
  Personen, die im Rahmen ihrer beruflichen Tätigkeiten mit der juristischen Person im Kontakt \
  stehen, die Meldung von Informationen über Verstöße ermöglichen. \
  (3) Absatz 1 gilt für juristische Personen des privaten Sektors mit 50 oder mehr Arbeitnehmern. \
  (4) Der in Absatz 3 festgelegte Schwellenwert gilt nicht für juristische Personen, die unter die \
  im Anhang in den Teilen I.B und II genannten Unionsrechtsakte fallen."

def art8_6 : Zitat := zitat "02019L1937-20241230" "Art. 8 Abs. 6"
  "Juristische Personen des privaten Sektors mit 50 bis 249 Arbeitnehmern können für die \
  Entgegennahme von Meldungen und für möglicherweise durchzuführende Untersuchungen Ressourcen \
  teilen. Dies gilt unbeschadet der diesen juristischen Personen durch diese Richtlinie \
  auferlegten Verpflichtung, Vertraulichkeit zu wahren, Rückmeldung zu geben und gegen den \
  gemeldeten Verstoß vorzugehen."

def art8_7 : Zitat := zitat "02019L1937-20241230" "Art. 8 Abs. 7"
  "Nach einer geeigneten Risikobewertung, die der Art der Tätigkeiten der juristischen Personen \
  und dem von ihnen ausgehenden Risiko — insbesondere für die Umwelt und die öffentliche \
  Gesundheit — Rechnung trägt, können die Mitgliedstaaten juristische Personen des privaten \
  Sektors mit weniger als 50 Arbeitnehmern verpflichten, interne Meldekanäle und -verfahren gemäß \
  Kapitel II einzurichten."

def art8_9 : Zitat := zitat "02019L1937-20241230" "Art. 8 Abs. 9"
  "Absatz 1 gilt für alle juristischen Personen des öffentlichen Sektors, einschließlich Stellen, \
  die im Eigentum oder unter der Kontrolle einer solchen juristischen Person stehen. \
  Die Mitgliedstaaten können Gemeinden mit weniger als 10 000 Einwohnern oder weniger als 50 \
  Arbeitnehmern oder sonstige juristische Personen im Sinne von Unterabsatz 1 dieses Absatzes mit \
  weniger als 50 Arbeitnehmern von der Verpflichtung nach Absatz 1 ausnehmen. \
  Die Mitgliedstaaten können vorsehen, dass interne Meldekanäle entsprechend dem nationalen Recht \
  von Gemeinden gemeinsam oder von gemeinsamen Behördendiensten betrieben werden können, sofern \
  die geteilten internen Meldekanäle von den einschlägigen externen Meldekanälen getrennt und \
  gegenüber diesen autonom sind."

def art9_1_b : Zitat := zitat "02019L1937-20241230" "Art. 9 Abs. 1 Buchst. b"
  "b) eine innerhalb einer Frist von sieben Tagen nach Eingang der Meldung an den Hinweisgeber zu \
  richtende Bestätigung dieses Eingangs;"

def art9_1_f : Zitat := zitat "02019L1937-20241230" "Art. 9 Abs. 1 Buchst. f"
  "einen angemessenen zeitlichen Rahmen für die Rückmeldung an den Hinweisgeber, und zwar von \
  maximal drei Monaten ab der Bestätigung des Eingangs der Meldung bzw. — wenn der Eingang dem \
  Hinweisgeber nicht bestätigt wurde — drei Monate nach Ablauf der Frist von sieben Tagen nach \
  Eingang der Meldung;"

def art9_2 : Zitat := zitat "02019L1937-20241230" "Art. 9 Abs. 2"
  "Die Meldekanäle gemäß Absatz 1 Buchstabe a müssen die Meldung in schriftlicher oder mündlicher \
  bzw. in beiden Formen ermöglichen. Mündliche Meldungen müssen per Telefon oder mittels einer \
  anderen Art der Sprachübermittlung sowie — auf Ersuchen des Hinweisgebers — im Wege einer \
  physischen Zusammenkunft innerhalb eines angemessenen Zeitrahmens möglich sein."

def art10 : Zitat := zitat "02019L1937-20241230" "Art. 10"
  "Unbeschadet des Artikels 15 Absatz 1 Buchstabe b melden Hinweisgeber Informationen über Verstöße \
  unter Nutzung der Kanäle und Verfahren gemäß den Artikeln 11 und 12, nachdem sie zuerst über \
  interne Meldekanäle Meldung erstattet haben, oder indem sie direkt über externe Meldekanäle \
  Meldung erstatten."

def art11_2_b : Zitat := zitat "02019L1937-20241230" "Art. 11 Abs. 2 Buchst. b"
  "den Eingang der Meldungen umgehend, und in jedem Fall innerhalb von sieben Tagen nach dem \
  Eingang der Meldung, bestätigen, sofern der Hinweisgeber sich nicht ausdrücklich dagegen \
  ausgesprochen oder die zuständige Behörde hinreichenden Grund zu der Annahme hat, dass die \
  Bestätigung des Eingangs der Meldung den Schutz der Identität des Hinweisgebers beeinträchtigen \
  würde;"

def art11_2_d : Zitat := zitat "02019L1937-20241230" "Art. 11 Abs. 2 Buchst. d"
  "Hinweisgebern binnen eines angemessenen Zeitrahmens von maximal drei Monaten, bzw. sechs \
  Monaten in hinreichend begründeten Fällen, Rückmeldung erstatten."

def art11_2_f : Zitat := zitat "02019L1937-20241230" "Art. 11 Abs. 2 Buchst. f"
  "die in der Meldung enthaltenen Informationen rechtzeitig an die jeweils zuständigen Organe, \
  Einrichtungen und sonstigen Stellen der Union zur weiteren Untersuchung weiterleiten, sofern \
  diese Möglichkeit nach dem Unionsrecht oder dem nationalen Recht besteht."

def art11_3 : Zitat := zitat "02019L1937-20241230" "Art. 11 Abs. 3"
  "Die Mitgliedstaaten können vorsehen, dass die zuständigen Behörden nach ordnungsgemäßer Prüfung \
  des Sachverhalts entscheiden können, dass ein gemeldeter Verstoß eindeutig geringfügig ist und \
  mit Ausnahme des Abschlusses des Verfahrens keine weiteren Folgemaßnahmen gemäß dieser \
  Richtlinie erfordert. Dies berührt nicht andere Verpflichtungen oder andere geltende Verfahren \
  zum Vorgehen gegen den gemeldeten Verstoß, oder den durch diese Richtlinie gewährten Schutz in \
  Bezug auf interne oder externe Meldungen. In diesem Fall teilen die zuständigen Behörden dem \
  Hinweisgeber ihre Entscheidung und die Gründe hierfür mit."

def art11_4 : Zitat := zitat "02019L1937-20241230" "Art. 11 Abs. 4"
  "Die Mitgliedstaaten können vorsehen, dass die zuständigen Behörden entscheiden können, \
  Verfahren im Falle von wiederholten Meldungen abzuschließen, die im Vergleich zu einer \
  vorangegangenen Meldung, für die die einschlägigen Verfahren abgeschlossen wurden, keine \
  zweckdienlichen neuen Informationen über Verstöße beinhalten, es sei denn, neue rechtliche oder \
  sachliche Umstände rechtfertigen ein anderes Vorgehen. In diesem Fall teilen die zuständigen \
  Behörden dem Hinweisgeber ihre Entscheidung und die Gründe hierfür mit."

def art11_5 : Zitat := zitat "02019L1937-20241230" "Art. 11 Abs. 5"
  "Für den Fall, dass sehr viele Meldungen eingehen, können die Mitgliedstaaten vorsehen, dass \
  die zuständigen Behörden Meldungen von schwerwiegenden Verstößen oder von Verstößen gegen \
  wesentliche in den Anwendungsbereich dieser Richtlinie fallende Bestimmungen vorrangig \
  behandeln können; dies gilt unbeschadet des Zeitrahmens gemäß Absatz 2 Buchstabe d."

def art11_6 : Zitat := zitat "02019L1937-20241230" "Art. 11 Abs. 6"
  "Die Mitgliedstaaten stellen sicher, dass Behörden, die eine Meldung erhalten haben, aber nicht \
  befugt sind, gegen den gemeldeten Verstoß vorzugehen, die Meldung innerhalb einer angemessenen \
  Frist auf sichere Weise an die zuständige Behörde weiterleiten und den Hinweisgeber unverzüglich \
  über die Weiterleitung in Kenntnis setzen."

def art12_2 : Zitat := zitat "02019L1937-20241230" "Art. 12 Abs. 2"
  "Die externen Meldekanäle müssen die Meldung in schriftlicher und mündlicher Form ermöglichen. \
  Mündliche Meldungen müssen per Telefon oder mittels einer anderen Art der Sprachübermittlung \
  sowie — auf Ersuchen des Hinweisgebers — im Wege einer physischen Zusammenkunft innerhalb eines \
  angemessenen Zeitrahmens möglich sein."

def art14 : Zitat := zitat "02019L1937-20241230" "Art. 14"
  "Die Mitgliedstaaten tragen dafür Sorge, dass die zuständigen Behörden ihre Verfahren für die \
  Entgegennahme von Meldungen und die Folgemaßnahmen dazu regelmäßig und mindestens alle drei \
  Jahre überprüfen."

def art15_1_bis_2 : Zitat := zitat "02019L1937-20241230" "Art. 15 Abs. 1–2"
  "(1) Ein Hinweisgeber, der Informationen offenlegt, hat Anspruch auf Schutz im Rahmen dieser \
  Richtlinie, wenn eine der folgenden Bedingungen erfüllt ist: \
  a) Er hat zunächst intern und extern oder auf direktem Weg extern gemäß den Kapiteln II und III \
  Meldung erstattet, aber zu seiner Meldung wurden innerhalb des Zeitrahmens gemäß Artikel 9 \
  Absatz 1 Buchstabe f oder Artikel 11 Absatz 2 Buchstabe d keine geeigneten Maßnahmen ergriffen; \
  oder \
  b) er hat hinreichenden Grund zu der Annahme, dass \
  i) der Verstoß eine unmittelbare oder offenkundige Gefährdung des öffentlichen Interesses \
  darstellen kann, so z. B. in einer Notsituation oder bei Gefahr eines irreversiblen Schadens; \
  oder \
  ii) im Fall einer externen Meldung Repressalien zu befürchten sind oder aufgrund der besonderen \
  Umstände des Falls geringe Aussichten bestehen, dass wirksam gegen den Verstoß vorgegangen wird, \
  beispielsweise weil Beweismittel unterdrückt oder vernichtet werden könnten oder wenn zwischen \
  einer Behörde und dem Urheber des Verstoßes Absprachen bestehen könnten oder die Behörde an dem \
  Verstoß beteiligt sein könnte. \
  (2) Dieser Artikel gilt nicht in Fällen, in denen eine Person auf der Grundlage spezifischer \
  nationaler Bestimmungen, die ein Schutzsystem für die Freiheit der Meinungsäußerung und die \
  Informationsfreiheit bilden, Informationen unmittelbar gegenüber der Presse offenlegt."

def art16_1_bis_4 : Zitat := zitat "02019L1937-20241230" "Art. 16 Abs. 1–4"
  "(1) Die Mitgliedstaaten stellen sicher, dass die Identität des Hinweisgebers ohne dessen \
  ausdrückliche Zustimmung keinen anderen Personen als gegenüber den befugten Mitarbeitern, die \
  für die Entgegennahme von Meldungen oder für das Ergreifen von Folgemaßnahmen zu Meldungen \
  zuständig sind, offengelegt wird. Dies gilt auch für alle anderen Informationen, aus denen die \
  Identität des Hinweisgebers direkt oder indirekt abgeleitet werden kann. \
  (2) Abweichend von Absatz 1 dürfen die Identität des Hinweisgebers sowie alle anderen in \
  Absatz 1 genannten Informationen nur dann offengelegt werden, wenn dies nach Unionsrecht oder \
  nationalem Recht eine notwendige und verhältnismäßige Pflicht im Rahmen der Untersuchungen durch \
  nationale Behörden oder von Gerichtsverfahren darstellt, so auch im Hinblick auf die Wahrung der \
  Verteidigungsrechte der betroffenen Person. \
  (3) Offenlegungen gemäß der Ausnahmeregelung des Absatzes 2 unterliegen angemessenen Garantien \
  nach den geltenden Unionsvorschriften sowie nationalen Vorschriften. Insbesondere wird der \
  Hinweisgeber unterrichtet, bevor seine Identität offengelegt wird, es sei denn, diese \
  Unterrichtung würde die entsprechenden Untersuchungen oder Gerichtsverfahren gefährden. Im \
  Rahmen der Unterrichtung von Hinweisgebern übermittelt die zuständige Behörde ihnen eine \
  schriftliche Darlegung der Gründe für die Offenlegung der betreffenden vertraulichen Daten. \
  (4) Die Mitgliedstaaten stellen sicher, dass die zuständigen Behörden, denen Informationen über \
  Verstöße zugehen, die Geschäftsgeheimnisse beinhalten, diese Geschäftsgeheimnisse nicht für \
  Zwecke benutzen oder offenlegen, die über das für ordnungsgemäße Folgemaßnahmen erforderliche \
  Maß hinausgehen."

def art17 : Zitat := zitat "02019L1937-20241230" "Art. 17"
  "Die nach dieser Richtlinie vorgenommene Verarbeitung personenbezogener Daten einschließlich des \
  Austauschs oder der Übermittlung personenbezogener Daten durch die zuständigen Behörden erfolgt \
  im Einklang mit der Verordnung (EU) 2016/679 und der Richtlinie (EU) 2016/680. Der Austausch oder \
  die Übermittlung von Informationen durch Organe, Einrichtungen oder sonstige Stellen der Union \
  erfolgt im Einklang mit der Verordnung (EU) 2018/1725. \
  Personenbezogene Daten, die für die Bearbeitung einer spezifischen Meldung offensichtlich nicht \
  relevant sind, werden nicht erhoben bzw. unverzüglich wieder gelöscht, falls sie unbeabsichtigt \
  erhoben wurden."

def art18_1 : Zitat := zitat "02019L1937-20241230" "Art. 18 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass juristische Personen des privaten und öffentlichen \
  Sektors und zuständige Behörden alle eingehenden Meldungen im Einklang mit den \
  Vertraulichkeitspflichten gemäß Artikel 16 dokumentieren. Die Meldungen werden nicht länger \
  aufbewahrt, als dies erforderlich und verhältnismäßig ist, um die von dieser Richtlinie \
  auferlegten Anforderungen oder andere Anforderungen nach Unionsrecht oder nationalem Recht zu \
  erfüllen."

def art18_2 : Zitat := zitat "02019L1937-20241230" "Art. 18 Abs. 2"
  "Bei telefonisch oder mittels einer anderen Art der Sprachübermittlung erfolgten Meldungen, die \
  aufgezeichnet werden, sind die juristischen Personen des privaten und öffentlichen Sektors und \
  die zuständigen Behörden vorbehaltlich der Zustimmung des Hinweisgebers berechtigt, die \
  mündliche Meldung auf eine der folgenden Weisen dokumentieren: a) durch Erstellung einer \
  Tonaufzeichnung des Gesprächs in dauerhafter und abrufbarer Form, oder b) durch vollständige \
  und genaue Niederschrift des Gesprächs durch die für die Bearbeitung der Meldungen \
  verantwortlichen Mitarbeiter. Juristische Personen des privaten und öffentlichen Sektors und die \
  zuständigen Behörden geben dem Hinweisgeber Gelegenheit, die Niederschrift zu überprüfen, \
  gegebenenfalls zu korrigieren und durch seine Unterschrift zu bestätigen."

def art18_3 : Zitat := zitat "02019L1937-20241230" "Art. 18 Abs. 3"
  "Bei telefonisch oder mittels einer anderen Art der Sprachübermittlung erfolgten Meldungen, die \
  nicht aufgezeichnet werden, sind juristische Personen des privaten und des öffentlichen Sektors \
  und die zuständigen Behörden berechtigt, die mündliche Meldung mittels eines genauen, von den \
  für die Bearbeitung der Meldungen verantwortlichen Mitarbeitern erstellten Gesprächsprotokolls \
  zu dokumentieren. Juristische Personen des privaten und des öffentlichen Sektors und die \
  zuständigen Behörden geben dem Hinweisgeber Gelegenheit, das Gesprächsprotokoll zu überprüfen, \
  gegebenenfalls zu korrigieren und durch seine Unterschrift zu bestätigen."

def art18_4 : Zitat := zitat "02019L1937-20241230" "Art. 18 Abs. 4"
  "Bittet ein Hinweisgeber gemäß Artikel 9 Absatz 2 und Artikel 12 Absatz 2 um eine Zusammenkunft \
  mit den Mitarbeitern der juristischen Personen des privaten und öffentlichen Sektors oder der \
  zuständigen Behörden, um einen Verstoß zu melden, so sorgen die juristischen Personen des \
  privaten und öffentlichen Sektors und die zuständigen Behörden vorbehaltlich der Zustimmung des \
  Hinweisgebers dafür, dass vollständige und genaue Aufzeichnungen über die Zusammenkunft in \
  dauerhafter und abrufbarer Form aufbewahrt werden. Juristische Personen des privaten und \
  öffentlichen Sektors und die zuständigen Behörden sind berechtigt, die Zusammenkunft auf eine \
  der folgenden Weisen zu dokumentieren: a) durch Erstellung einer Tonaufzeichnung des Gesprächs \
  in dauerhafter und abrufbarer Form, oder b) durch ein von den für die Bearbeitung der Meldung \
  verantwortlichen Mitarbeitern erstelltes genaues Protokoll der Zusammenkunft. Juristische \
  Personen des privaten und öffentlichen Sektors und die zuständigen Behörden geben dem \
  Hinweisgeber Gelegenheit, das Protokoll der Zusammenkunft zu überprüfen, gegebenenfalls zu \
  korrigieren und durch seine Unterschrift zu bestätigen."

def erwg33 : Zitat := zitat "32019L1937" "ErwG 33"
  "Zugleich sollte der Hinweisgeber den Meldekanal wählen können, der sich angesichts der \
  fallspezifischen Umstände am besten eignet."

def erwg50 : Zitat := zitat "32019L1937" "ErwG 50"
  "Die Ausnahme für Klein- und Kleinstunternehmen von der Verpflichtung, interne Meldekanäle \
  einzurichten, sollte nicht für Privatunternehmen gelten, die gemäß den in Teilen I.B und II des \
  Anhangs genannten Rechtsakten der Union zur Einrichtung interner Meldekanäle verpflichtet sind."

/-! ## Numerische Schwellenwerte und Fristen -/

/-- Art. 8 Abs. 3: Reguläre Arbeitnehmer-Schwelle für private juristische Personen (`50`). -/
def schwellePrivatArbeitnehmer : Nat := 50

/-- Art. 8 Abs. 6: Untergrenze für das Teilen von Ressourcen im privaten Sektor (`50`). -/
def schwelleRessourcenTeilenMin : Nat := 50

/-- Art. 8 Abs. 6: Obergrenze für das Teilen von Ressourcen im privaten Sektor (`249`). -/
def schwelleRessourcenTeilenMax : Nat := 249

/-- Art. 8 Abs. 9 UAbs. 2: Einwohner-Schwelle für gemeindliche Ausnahmeoption (`10 000`). -/
def schwelleGemeindeEinwohner : Nat := 10000

/-- Art. 8 Abs. 9 UAbs. 2: Arbeitnehmer-Schwelle für Ausnahmeoption im öffentlichen Sektor (`50`). -/
def schwelleOeffentlichArbeitnehmer : Nat := 50

/-- Art. 9 Abs. 1 Buchst. b und Art. 11 Abs. 2 Buchst. b: Eingangsbestätigungsfrist (`7` Tage). -/
def fristEingangsbestaetigungTage : Nat := 7

/-- Art. 9 Abs. 1 Buchst. f und Art. 11 Abs. 2 Buchst. d: Reguläre Rückmeldefrist (`3` Monate). -/
def fristRueckmeldungRegelMonate : Nat := 3

/-- Art. 11 Abs. 2 Buchst. d: Verlängerte externe Rückmeldefrist in begründeten Fällen (`6` Monate). -/
def fristRueckmeldungVerlaengertMonate : Nat := 6

/-- Art. 14: Spätester Überprüfungszyklus externer Behördenverfahren (`3` Jahre). -/
def fristVerfahrensueberpruefungJahre : Nat := 3

/-- Exakte Monatsdauer als Paar `(volleMonate, ueberschussTage)` ohne Rundung auf 30 Tage. -/
structure MonatsFrist where
  volleMonate : Nat
  ueberschussTage : Nat
deriving DecidableEq, Repr

/-- Liegt `d` innerhalb von maximal `maxMonate` Monaten (`≤ (maxMonate, 0)`)? -/
def MonatsFrist.innerhalbMonate (d : MonatsFrist) (maxMonate : Nat) : Bool :=
  d.volleMonate < maxMonate || (d.volleMonate == maxMonate && d.ueberschussTage == 0)

/-! ## Wahlrecht intern vs. extern (Art. 7 und Art. 10) -/

/-- Art. 10: Ein Hinweisgeber darf direkt extern melden, ohne zuvor einen internen Meldekanal zu
    nutzen (kein zwingender Vorrang interner Meldungen). -/
def externeMeldungZulaessigArt10 (_vorherInternGemeldet : Bool) : Bool := true

/-- Art. 7 Abs. 2: Voraussetzungen, unter denen die Mitgliedstaaten die Bevorzugung interner
    Meldungen fördern sollen (reine Förderpflicht, keine Schutzvoraussetzung). -/
def foerderungInternerMeldungAngezeigtArt7Abs2
    (internWirksamVorgehenMoeglich : Option Bool)
    (keineRepressalienBefuerchtet : Option Bool) : Ergebnis :=
  ergebnisUnd (vonOption internWirksamVorgehenMoeglich) (vonOption keineRepressalienBefuerchtet)

/-! ## Pflicht zur Einrichtung interner Meldekanäle (Art. 8) -/

/-- Typ des verpflichteten Rechtsträgers nach Art. 8 Abs. 1, 3, 4 und 9. -/
inductive RechtstraegerArt8 where
  /-- Juristische Person des privaten Sektors (Art. 8 Abs. 3, 4, 6, 7). -/
  | privaterSektor
  /-- Gemeinde im öffentlichen Sektor (Art. 8 Abs. 9 UAbs. 2–3). -/
  | gemeinde (einwohner : Nat)
  /-- Sonstige juristische Person des öffentlichen Sektors einschl. kontrollierter Stellen (Art. 8 Abs. 9). -/
  | sonstigeOeffentlicheStelle
deriving DecidableEq, Repr

/-- Sachverhaltslage zur Prüfung der Einrichtungspflicht für interne Meldekanäle nach Art. 8. -/
structure InternerKanalLageArt8 where
  /-- Art des Rechtsträgers. -/
  traeger : RechtstraegerArt8
  /-- Anzahl der Arbeitnehmer. -/
  arbeitnehmer : Nat
  /-- Fällt der Rechtsträger unter Anhang Teil I.B oder Teil II (Art. 8 Abs. 4: 0-Schwelle!)? -/
  faelltUnterAnhangTeilIBOderTeilII : Bool
  /-- Hat der Mitgliedstaat nach Risikobewertung gemäß Art. 8 Abs. 7 auch für `< 50` Arbeitnehmer
      eine Pflicht angeordnet? -/
  msRisikopflichtArt8Abs7 : Option Bool := some false
  /-- Hat der Mitgliedstaat von der Ausnahmeoption des Art. 8 Abs. 9 UAbs. 2 Gebrauch gemacht? -/
  msAusnahmeOeffentlichArt8Abs9 : Option Bool := none
deriving DecidableEq, Repr

/-- Auslegungslesart zur Reichweite der Null-Schwelle in Art. 8 Abs. 4 i. V. m. ErwG 50:
    * `.wortlautArt8Abs4JedeErfassung`: Wortlaut des Art. 8 Abs. 4 („die unter die im Anhang in
      den Teilen I.B und II genannten Unionsrechtsakte fallen“) — auch Unternehmen, deren
      Teil-I.B/II-Rechtsakt selbst keine internen Meldekanäle vorschreibt (z. B. EMIR
      VO (EU) Nr. 648/2012, Transparenz-RL 2004/109/EG, Aktionärsrechte-RL 2007/36/EG), unterliegen
      der `0`-Arbeitnehmer-Schwelle.
    * `.teleologischNachErwG50NurBeiSektorKanalpflicht`: Engere Lesart im Anschluss an ErwG 50
      („zur Einrichtung interner Meldekanäle verpflichtet sind“; rechtlich nicht verbindlich nach
      EuGH C-162/97 *Nilsson*, Rn. 54) — ohne eigene sektorale Kanalpflicht bleibt die
      50-Arbeitnehmer-Schwelle des Art. 8 Abs. 3 maßgeblich. -/
inductive LesartArt8Abs4Nullschwelle where
  | wortlautArt8Abs4JedeErfassung
  | teleologischNachErwG50NurBeiSektorKanalpflicht
deriving DecidableEq, Repr

/-- Pflicht zur Einrichtung eines internen Meldekanals nach Art. 8 Abs. 1, 3, 4, 7 und 9 unter
    expliziter Berücksichtigung von `LesartArt8Abs4Nullschwelle` (Wortlaut Art. 8 Abs. 4 vs.
    ErwG 50) und `sektoraktVerpflichtetZuInternemKanal`. -/
def pflichtInternerKanalArt8NachLesart
    (lesart : LesartArt8Abs4Nullschwelle)
    (l : InternerKanalLageArt8)
    (sektoraktVerpflichtetZuInternemKanal : Bool) : Ergebnis :=
  match l.traeger with
  | .privaterSektor =>
    let nullSchwelleGreift : Bool :=
      match lesart with
      | .wortlautArt8Abs4JedeErfassung => l.faelltUnterAnhangTeilIBOderTeilII
      | .teleologischNachErwG50NurBeiSektorKanalpflicht =>
        l.faelltUnterAnhangTeilIBOderTeilII && sektoraktVerpflichtetZuInternemKanal
    if nullSchwelleGreift then .ja
    else if l.arbeitnehmer ≥ schwellePrivatArbeitnehmer then .ja
    else vonOption l.msRisikopflichtArt8Abs7
  | .gemeinde einwohner =>
    if einwohner < schwelleGemeindeEinwohner || l.arbeitnehmer < schwelleOeffentlichArbeitnehmer then
      ergebnisNicht (vonOption l.msAusnahmeOeffentlichArt8Abs9)
    else
      .ja
  | .sonstigeOeffentlicheStelle =>
    if l.arbeitnehmer < schwelleOeffentlichArbeitnehmer then
      ergebnisNicht (vonOption l.msAusnahmeOeffentlichArt8Abs9)
    else
      .ja

/-- Pflicht zur Einrichtung eines internen Meldekanals nach Art. 8 Abs. 1, 3, 4, 7 und 9
    (Wortlautlesart des Art. 8 Abs. 4). -/
def pflichtInternerKanalArt8 (l : InternerKanalLageArt8) : Ergebnis :=
  pflichtInternerKanalArt8NachLesart .wortlautArt8Abs4JedeErfassung l true

/-- Art. 8 Abs. 6: Zulässigkeit des Teilens von Ressourcen (Entgegennahme und Untersuchungen) für
    juristische Personen des privaten Sektors mit `50` bis `249` Arbeitnehmern. -/
def ressourcenTeilenZulaessigArt8Abs6 (traeger : RechtstraegerArt8) (arbeitnehmer : Nat) : Bool :=
  match traeger with
  | .privaterSektor =>
    schwelleRessourcenTeilenMin ≤ arbeitnehmer && arbeitnehmer ≤ schwelleRessourcenTeilenMax
  | .gemeinde _ | .sonstigeOeffentlicheStelle => false

/-- Art. 8 Abs. 9 UAbs. 3: Zulässigkeit gemeinsamer kommunaler interner Meldekanäle, sofern
    national vorgesehen sowie getrennt und autonom gegenüber externen Meldekanälen. -/
def gemeinsamerKommunalerKanalZulaessigArt8Abs9
    (traeger : RechtstraegerArt8)
    (nationalVorgesehen : Option Bool)
    (getrenntUndAutonomVonExtern : Option Bool) : Ergebnis :=
  match traeger with
  | .gemeinde _ =>
    ergebnisUnd (vonOption nationalVorgesehen) (vonOption getrenntUndAutonomVonExtern)
  | .privaterSektor | .sonstigeOeffentlicheStelle => .nein

/-- Zugangsstatus einer Personenkategorie zu internen Meldekanälen nach Art. 8 Abs. 2. -/
inductive ZugangStatusInternArt8Abs2 where
  /-- Zwingend zu ermöglichen (Art. 8 Abs. 2 Satz 1: Arbeitnehmer). -/
  | verpflichtend
  /-- Fakultativ durch Rechtsträger oder Mitgliedstaat zu ermöglichen (Art. 8 Abs. 2 Satz 2). -/
  | fakultativ
  /-- In Art. 8 Abs. 2 nicht genannt (insb. Bewerber nach Art. 4 Abs. 3 trotz Schutzstatus!). -/
  | nichtGeregelt
deriving DecidableEq, Repr

/-- Zugangs-Asymmetrie des Art. 8 Abs. 2: Nur Arbeitnehmer müssen zwingend Zugang zum internen
    Meldekanal erhalten; Art. 4 Abs. 1 Buchst. b–d und Abs. 2 sind fakultativ; Bewerber
    (Art. 4 Abs. 3) werden in Art. 8 Abs. 2 nicht genannt. -/
def zugangInternerKanalArt8Abs2 : PersonenKategorieArt4 → ZugangStatusInternArt8Abs2
  | .arbeitnehmerArt45AEUV => .verpflichtend
  | .selbststaendigerArt49AEUV
  | .anteilseignerOderLeitungsorgan
  | .freiwilligerOderPraktikant
  | .auftragnehmerOderLieferantPersonal
  | .ehemaligesArbeitsverhaeltnis => .fakultativ
  | .bewerberVorvertraglich
  | .mittler
  | .verbundenerDritter
  | .verbundeneJuristischePerson
  | .unbeteiligterDritter => .nichtGeregelt

/-! ## Kanalformen und Fristen (Art. 9, Art. 11, Art. 12, Art. 14) -/

/-- Zulässige Meldeformen im Vergleich zwischen Art. 9 Abs. 2 (intern: schriftlich ODER mündlich)
    und Art. 12 Abs. 2 (extern: schriftlich UND mündlich). -/
def kanalFormKonform (istExtern : Bool) (schriftlichMoeglich muendlichMoeglich : Bool)
    (physischeZusammenkunftAufErsuchen : Bool) : Bool :=
  let basisOk :=
    if istExtern then schriftlichMoeglich && muendlichMoeglich
    else schriftlichMoeglich || muendlichMoeglich
  let zusammenkunftOk := !muendlichMoeglich || physischeZusammenkunftAufErsuchen
  basisOk && zusammenkunftOk

/-- Art. 9 Abs. 1 Buchst. b: Fristgerechte interne Eingangsbestätigung binnen `7` Tagen
    (beachte: anders als Art. 11 Abs. 2 Buchst. b sieht Art. 9 keine Ausnahme bei ausdrücklichem
    Widerspruch oder Identitätsgefährdung vor!). -/
def interneBestaetigungFristgerechtArt9 (tageNachEingang : Nat) : Bool :=
  tageNachEingang ≤ fristEingangsbestaetigungTage

/-- Art. 9 Abs. 1 Buchst. f: Interne Rückmeldefrist von maximal `3` Monaten ab dem maßgeblichen
    Fristbeginn (Eingangsbestätigung bzw. Ablauf der 7-Tage-Frist bei unterbliebener Bestätigung,
    vgl. `starttagInterneRueckmeldefristArt9`).
    Liefert bei Überschreitung der 3 Monate stets `.nein`, innerhalb der 3 Monate `.ja` nur bei
    geklärter Angemessenheit (`.offen` wenn `angemessenerZeitrahmen = none`). -/
def interneRueckmeldungFristgerechtArt9
    (dauerAbStarttag : MonatsFrist)
    (angemessenerZeitrahmen : Option Bool := some true) : Ergebnis :=
  if dauerAbStarttag.innerhalbMonate fristRueckmeldungRegelMonate then
    vonOption angemessenerZeitrahmen
  else
    .nein

/-- Auslegungslesart für den Beginn der internen 3-Monats-Rückmeldefrist nach Art. 9 Abs. 1
    Buchst. f im Fall einer **verspäteten** Eingangsbestätigung (`t > 7` Tage):
    * `.wortlautStartBeiBestaetigung`: Reiner Wortlaut („ab der Bestätigung des Eingangs der
      Meldung“) — eine pflichtwidrig verspätete Bestätigung an Tag `t > 7` verschiebt den
      Fristbeginn wortlautgemäß auf Tag `t` (echte Wortlautanomalie gegenüber unterbliebener
      Bestätigung, die an Tag `7` startet!).
    * `.teleologischGekapptAufSieben`: Teleologische Kappung auf höchstens Tag `7` (`min t 7`),
      damit eine verspätete Bestätigung nicht mehr Zeit verschafft als das völlige Unterlassen der
      Bestätigung (`none` → Tag `7`). -/
inductive LesartArt9Abs1fVerspaeteteBestaetigung where
  | wortlautStartBeiBestaetigung
  | teleologischGekapptAufSieben
deriving DecidableEq, Repr

/-- Berechnet den Starttag (in Tagen nach Eingang der Meldung) der internen 3-Monats-Rückmeldefrist
    nach Art. 9 Abs. 1 Buchst. f:
    * Erfolgt die Bestätigung fristgerecht an Tag `t ≤ 7`, beginnt die 3-Monats-Frist unter beiden
      Lesarten an Tag `t`.
    * Unterbleibt die Bestätigung (`none`), beginnt die 3-Monats-Frist an Tag `7` — identisch mit
      einer rechtmäßigen Bestätigung am 7. Tag (kein Bonus gegenüber Tag `7`!).
    * Erfolgt die Bestätigung pflichtwidrig verspätet an Tag `t > 7`, liefert der Wortlaut
      (`.wortlautStartBeiBestaetigung`) Tag `t`, die teleologische Lesart
      (`.teleologischGekapptAufSieben`) dagegen `min t 7 = 7`. -/
def starttagInterneRueckmeldefristArt9
    (lesart : LesartArt9Abs1fVerspaeteteBestaetigung)
    (bestaetigungstag : Option Nat) : Nat :=
  match bestaetigungstag with
  | none => fristEingangsbestaetigungTage
  | some t =>
    match lesart with
    | .wortlautStartBeiBestaetigung => t
    | .teleologischGekapptAufSieben => min t fristEingangsbestaetigungTage

/-- Art. 11 Abs. 2 Buchst. b: Prüfung der externen Eingangsbestätigung („umgehend, und in jedem
    Fall innerhalb von sieben Tagen“), einschließlich der zwei gesetzlichen Befreiungstatbestände. -/
def externeBestaetigungPflichtErfuelltArt11
    (hinweisgeberAusdruecklichDagegen : Bool)
    (identitaetDurchBestaetigungGefaehrdet : Option Bool)
    (bestaetigungGesendet : Bool)
    (tageNachEingang : Nat)
    (umgehendBewertung : Option Bool) : Ergebnis :=
  if hinweisgeberAusdruecklichDagegen then .ja
  else
    match identitaetDurchBestaetigungGefaehrdet with
    | some true => .ja
    | some false =>
      if !bestaetigungGesendet then .nein
      else if tageNachEingang > fristEingangsbestaetigungTage then .nein
      else vonOption umgehendBewertung
    | none =>
      if bestaetigungGesendet && tageNachEingang ≤ fristEingangsbestaetigungTage then
        vonOption umgehendBewertung
      else
        .offen

/-- Reine 7-Tage-Höchstgrenze der externen Eingangsbestätigung (Art. 11 Abs. 2 Buchst. b). -/
def externeBestaetigungInnerhalb7TageArt11 (tageNachEingang : Nat) : Bool :=
  tageNachEingang ≤ fristEingangsbestaetigungTage

/-- Art. 11 Abs. 2 Buchst. d: Externe Rückmeldefrist von maximal `3` Monaten bzw. `6` Monaten in
    hinreichend begründeten Fällen. -/
def externeRueckmeldungFristgerechtArt11
    (dauer : MonatsFrist)
    (hinreichendBegruendeterFall : Option Bool)
    (angemessenerZeitrahmen : Option Bool := some true) : Ergebnis :=
  if dauer.innerhalbMonate fristRueckmeldungRegelMonate then
    vonOption angemessenerZeitrahmen
  else if dauer.innerhalbMonate fristRueckmeldungVerlaengertMonate then
    ergebnisUnd (vonOption hinreichendBegruendeterFall) (vonOption angemessenerZeitrahmen)
  else
    .nein

/-- Art. 11 Abs. 6: Pflichtgemäße Weiterleitung einer Meldung durch eine unzuständige Behörde
    an die zuständige Behörde innerhalb angemessener Frist auf sicherem Weg samt unverzüglicher
    Unterrichtung des Hinweisgebers. -/
def weiterleitungUnzustaendigeBehoerdeArt11Abs6
    (sicherWeitergeleitet : Bool)
    (innerhalbAngemessenerFrist : Option Bool)
    (hinweisgeberUnverzueglichInformiert : Option Bool) : Ergebnis :=
  if !sicherWeitergeleitet then .nein
  else ergebnisUnd (vonOption innerhalbAngemessenerFrist)
                   (vonOption hinweisgeberUnverzueglichInformiert)

/-- Art. 11 Abs. 2 Buchst. f: Weiterleitungspflicht an zuständige EU-Organe, Einrichtungen oder
    sonstige Stellen, sofern nach Unions- oder nationalem Recht vorgesehen. -/
def weiterleitungAnEuOrganArt11Abs2f
    (weiterleitungNachEuOderNationalRechtVorgesehen : Option Bool)
    (rechtzeitigWeitergeleitet : Option Bool) : Ergebnis :=
  match weiterleitungNachEuOderNationalRechtVorgesehen with
  | some false => .ja
  | some true => vonOption rechtzeitigWeitergeleitet
  | none => .offen

/-- Art. 11 Abs. 3–4: Zulässigkeit des Verfahrensabschlusses bei eindeutig geringfügigem Verstoß
    oder wiederholter Meldung ohne zweckdienliche neue Informationen. Der Hinweisgeberschutz bleibt
    hiervon unberührt! -/
def abschlussGeringfuegigOderWiederholtZulaessigArt11
    (msErmoeglichtAbschluss : Option Bool)
    (grundVorliegt : Option Bool)
    (entscheidungMitGruendenMitgeteilt : Bool) : Ergebnis :=
  if !entscheidungMitGruendenMitgeteilt then .nein
  else ergebnisUnd (vonOption msErmoeglichtAbschluss) (vonOption grundVorliegt)

/-- Art. 14: Einhaltung des Überprüfungszyklus der zuständigen Behörden (mindestens alle `3` Jahre). -/
def verfahrensueberpruefungFristgerechtArt14 (jahreSeitLetzterPruefung : Nat) : Bool :=
  jahreSeitLetzterPruefung ≤ fristVerfahrensueberpruefungJahre

/-! ## Offenlegung gegenüber der Öffentlichkeit (Art. 15) -/

/-- Vorheriger Meldeverlauf für die Stufenprüfung des Art. 15 Abs. 1 Buchst. a. -/
inductive VorherigeMeldungArt15 where
  /-- Keine vorherige Meldung. -/
  | keine
  /-- Nur intern gemeldet (genügt NICHT für Art. 15 Abs. 1 Buchst. a!). -/
  | nurIntern
  /-- Zuerst intern und danach extern gemeldet (Art. 15 Abs. 1 Buchst. a Var. 1). -/
  | internUndExtern
  /-- Direkt extern gemeldet (Art. 15 Abs. 1 Buchst. a Var. 2). -/
  | direktExtern
deriving DecidableEq, Repr

/-- Sachverhaltslage für die geschützte Offenlegung gegenüber der Öffentlichkeit nach Art. 15. -/
structure OffenlegungLageArt15 where
  /-- Art. 15 Abs. 2: Unmittelbare Offenlegung gegenüber der Presse aufgrund eines spezifischen
      nationalen Schutzsystems für Meinungs- und Informationsfreiheit (dann gilt Art. 15 nicht!). -/
  direktePresseNachNationalemSystem : Bool := false
  /-- Art. 15 Abs. 1 Buchst. a: Vorheriger Meldeverlauf. -/
  vorherigeMeldung : VorherigeMeldungArt15
  /-- Art. 15 Abs. 1 Buchst. a: Rückmeldefrist nach Art. 9 Abs. 1 Buchst. f oder Art. 11 Abs. 2
      Buchst. d abgelaufen, ohne dass geeignete Maßnahmen ergriffen wurden. -/
  keineGeeignetenMassnahmenInFrist : Option Bool
  /-- Art. 15 Abs. 1 Buchst. b Ziff. i: Hinreichender Grund zur Annahme einer unmittelbaren oder
      offenkundigen Gefährdung des öffentlichen Interesses (Notsituation / irreversibler Schaden). -/
  unmittelbareOffenkundigeGefahr : Option Bool
  /-- Art. 15 Abs. 1 Buchst. b Ziff. ii: Hinreichender Grund zur Annahme von Repressalien bei
      externer Meldung oder geringer Aussicht auf wirksames Vorgehen (Beweisvernichtung,
      Behördenkollusion, Behördenbeteiligung). -/
  repressalienOderGeringeAussichtExtern : Option Bool
deriving DecidableEq, Repr

/-- Prüfung der Offenlegungsvoraussetzungen nach Art. 15 Abs. 1–2.
    Bei direkter Presseoffenlegung nach Art. 15 Abs. 2 greift nicht Art. 15, sondern das nationale
    Presseschutzsystem (`.offen` in Bezug auf nationalen Schutz). -/
def offenlegungGeschuetztArt15 (l : OffenlegungLageArt15) : Ergebnis :=
  if l.direktePresseNachNationalemSystem then .offen
  else
    let buchstA :=
      match l.vorherigeMeldung with
      | .internUndExtern | .direktExtern => vonOption l.keineGeeignetenMassnahmenInFrist
      | .keine | .nurIntern => .nein
    let buchstB :=
      ergebnisOder (vonOption l.unmittelbareOffenkundigeGefahr)
                   (vonOption l.repressalienOderGeringeAussichtExtern)
    ergebnisOder buchstA buchstB

/-! ## Vertraulichkeit, Datenschutz und Dokumentation (Art. 16–18) -/

/-- Sachverhaltslage für die Offenlegung der Identität eines Hinweisgebers nach Art. 16 Abs. 1–3. -/
structure IdentitaetOffenlegungLageArt16 where
  /-- Art. 16 Abs. 1: Ausdrückliche Zustimmung des Hinweisgebers. -/
  ausdruecklicheZustimmung : Bool
  /-- Art. 16 Abs. 2: Notwendige und verhältnismäßige Pflicht nach Unions- oder nationalem Recht
      im Rahmen behördlicher Untersuchungen oder Gerichtsverfahren (einschl. Verteidigungsrechte). -/
  notwendigeVerhaeltnismaessigePflicht : Option Bool
  /-- Art. 16 Abs. 3: Vorherige schriftliche Unterrichtung mit Gründen erfolgt. -/
  vorherigeSchriftlicheUnterrichtung : Bool
  /-- Art. 16 Abs. 3 Satz 2: Würde die vorherige Unterrichtung Untersuchungen oder
      Gerichtsverfahren gefährden? -/
  unterrichtungGefaehrdetVerfahren : Option Bool
deriving DecidableEq, Repr

/-- Zulässigkeit der Offenlegung der Identität des Hinweisgebers (oder abgeleiteter Informationen)
    gegenüber nicht befugten Dritten nach Art. 16 Abs. 1–3. -/
def identitaetOffenlegungZulaessigArt16 (l : IdentitaetOffenlegungLageArt16) : Ergebnis :=
  if l.ausdruecklicheZustimmung then .ja
  else
    let unterrichtungOk :=
      if l.vorherigeSchriftlicheUnterrichtung then .ja
      else vonOption l.unterrichtungGefaehrdetVerfahren
    ergebnisUnd (vonOption l.notwendigeVerhaeltnismaessigePflicht) unterrichtungOk

/-- Art. 17 Satz 3: Offensichtlich nicht relevante personenbezogene Daten dürfen nicht erhoben bzw.
    müssen bei unbeabsichtigter Erhebung unverzüglich gelöscht werden. -/
def speicherungZulaessigArt17 (offensichtlichIrrelevant : Option Bool) : Ergebnis :=
  ergebnisNicht (vonOption offensichtlichIrrelevant)

/-- Art. 18 Abs. 1–4: Ordnungsmäßigkeit der Dokumentation mündlicher Meldungen
    (Tonaufzeichnung nur mit Zustimmung; Niederschrift oder Protokoll mit Prüf-, Korrektur- und
    Bestätigungsgelegenheit). -/
def dokumentationMuendlichKonformArt18
    (tonaufzeichnung : Bool)
    (zustimmungHinweisgeber : Bool)
    (pruefUndKorrekturGelegenheit : Bool)
    (vertraulichkeitGewahrt : Bool) : Bool :=
  if !vertraulichkeitGewahrt then false
  else if tonaufzeichnung then zustimmungHinweisgeber
  else pruefUndKorrekturGelegenheit

/-! ## Beidseitige Grenzsätze und materielle Sätze -/

/-- Art. 10 & Art. 7: Freies Wahlrecht ohne zwingenden Vorrang interner Meldungen.
    Selbst ohne vorherige interne Meldung ist die direkte externe Meldung stets zulässig. -/
theorem art10_kein_zwingender_vorrang_interner_meldung :
    externeMeldungZulaessigArt10 false = true ∧
    externeMeldungZulaessigArt10 true = true ∧
    foerderungInternerMeldungAngezeigtArt7Abs2 (some true) (some true) = .ja ∧
    foerderungInternerMeldungAngezeigtArt7Abs2 (some true) (some false) = .nein ∧
    foerderungInternerMeldungAngezeigtArt7Abs2 none (some true) = .offen := by
  decide

/-- Art. 8 Abs. 3 vs. Abs. 4 — Beidseitige Grenze `49 / 50` Arbeitnehmer UND `0`-Schwelle für
    Finanzdienstleistungen / Geldwäsche (Anhang Teil I.B und Teil II). -/
theorem art8_schwelle_49_50_und_nullschwelle_finanzsektor :
    pflichtInternerKanalArt8 ⟨.privaterSektor, 49, false, some false, none⟩ = .nein ∧
    pflichtInternerKanalArt8 ⟨.privaterSektor, 50, false, some false, none⟩ = .ja ∧
    pflichtInternerKanalArt8 ⟨.privaterSektor, 49, false, none, none⟩ = .offen ∧
    pflichtInternerKanalArt8 ⟨.privaterSektor, 0, true, some false, none⟩ = .ja ∧
    pflichtInternerKanalArt8 ⟨.privaterSektor, 1, true, some false, none⟩ = .ja := by
  decide

/-- Universeller Satz zur 0-Schwelle nach Art. 8 Abs. 4: Jede private juristische Person im
    Anwendungsbereich von Anhang Teil I.B oder Teil II ist unabhängig von ihrer Arbeitnehmerzahl
    (selbst bei `n = 0` oder `n < 50`) zur Einrichtung interner Meldekanäle verpflichtet. -/
theorem art8_abs4_nullschwelle_universell (n : Nat) (r : Option Bool) (a : Option Bool) :
    pflichtInternerKanalArt8 ⟨.privaterSektor, n, true, r, a⟩ = .ja := rfl

/-- Struktureller Satz zu Art. 8 Abs. 4 vs. ErwG 50 (`LesartArt8Abs4Nullschwelle`):
    1. Für ein kleines Unternehmen (`n < 50`, z. B. `n = 12` Industrieunternehmen unter EMIR) im
       Anwendungsbereich eines Anhang-I.B/II-Rechtsakts *ohne* eigene sektorale Kanalpflicht
       (`sektoraktVerpflichtetZuInternemKanal = false`) und ohne nationale Risikopflicht nach
       Art. 8 Abs. 7 divergieren Wortlaut (`.ja`) und ErwG-50-Lesart (`.nein`).
    2. Sobald entweder `n ≥ 50` oder der Sektorakt selbst zur Kanaleinrichtung verpflichtet,
       stimmen beide Lesarten überein (`.ja`). -/
theorem art8_abs4_vs_erwg50_nullschwelle_divergenz :
    (∀ n : Nat, n < 50 →
      pflichtInternerKanalArt8NachLesart .wortlautArt8Abs4JedeErfassung
        ⟨.privaterSektor, n, true, some false, none⟩ false = .ja ∧
      pflichtInternerKanalArt8NachLesart .teleologischNachErwG50NurBeiSektorKanalpflicht
        ⟨.privaterSektor, n, true, some false, none⟩ false = .nein) ∧
    (∀ n : Nat,
      pflichtInternerKanalArt8NachLesart .wortlautArt8Abs4JedeErfassung
        ⟨.privaterSektor, n, true, some false, none⟩ true = .ja ∧
      pflichtInternerKanalArt8NachLesart .teleologischNachErwG50NurBeiSektorKanalpflicht
        ⟨.privaterSektor, n, true, some false, none⟩ true = .ja) := by
  refine ⟨?_, ?_⟩
  · intro n hn
    have hnot : ¬ (n ≥ schwellePrivatArbeitnehmer) := by
      simp only [schwellePrivatArbeitnehmer]
      omega
    simp [pflichtInternerKanalArt8NachLesart, hnot, vonOption]
  · intro n
    simp [pflichtInternerKanalArt8NachLesart]

/-- Art. 8 Abs. 6 — Beidseitige Grenzen `49 / 50` und `249 / 250` für das Teilen von Ressourcen
    im privaten Sektor. -/
theorem art8_abs6_ressourcenteilung_grenzen_49_50_249_250 :
    ressourcenTeilenZulaessigArt8Abs6 .privaterSektor 49 = false ∧
    ressourcenTeilenZulaessigArt8Abs6 .privaterSektor 50 = true ∧
    ressourcenTeilenZulaessigArt8Abs6 .privaterSektor 249 = true ∧
    ressourcenTeilenZulaessigArt8Abs6 .privaterSektor 250 = false ∧
    ressourcenTeilenZulaessigArt8Abs6 (.gemeinde 15000) 100 = false := by
  decide

/-- Art. 8 Abs. 9 UAbs. 2 — Beidseitige Grenzen `9999 / 10000` Einwohner und `49 / 50` Arbeitnehmer
    einschließlich des disjunktiven „oder“ (auch eine Gemeinde mit `12 000` Einwohnern und `49`
    Arbeitnehmern ODER `9 999` Einwohnern und `80` Arbeitnehmern kann ausgenommen werden). -/
theorem art8_abs9_gemeinde_grenzen_9999_10000_und_49_50 :
    pflichtInternerKanalArt8 ⟨.gemeinde 9999, 80, false, some false, some true⟩ = .nein ∧
    pflichtInternerKanalArt8 ⟨.gemeinde 10000, 49, false, some false, some true⟩ = .nein ∧
    pflichtInternerKanalArt8 ⟨.gemeinde 10000, 50, false, some false, some true⟩ = .ja ∧
    pflichtInternerKanalArt8 ⟨.gemeinde 9999, 80, false, some false, none⟩ = .offen ∧
    pflichtInternerKanalArt8 ⟨.sonstigeOeffentlicheStelle, 49, false, some false, some true⟩ = .nein ∧
    pflichtInternerKanalArt8 ⟨.sonstigeOeffentlicheStelle, 50, false, some false, some true⟩ = .ja := by
  decide

/-- Art. 8 Abs. 2: Zugangs-Asymmetrie — nur Arbeitnehmer haben zwingend Anspruch auf internen
    Kanalzugang; Bewerber (Art. 4 Abs. 3) sind in Art. 8 Abs. 2 nicht genannt. -/
theorem art8_abs2_zugangsasymmetrie :
    zugangInternerKanalArt8Abs2 .arbeitnehmerArt45AEUV = .verpflichtend ∧
    zugangInternerKanalArt8Abs2 .selbststaendigerArt49AEUV = .fakultativ ∧
    zugangInternerKanalArt8Abs2 .ehemaligesArbeitsverhaeltnis = .fakultativ ∧
    zugangInternerKanalArt8Abs2 .bewerberVorvertraglich = .nichtGeregelt := by
  decide

/-- Art. 9 Abs. 2 vs. Art. 12 Abs. 2: Interne Kanäle genügen wahlweise schriftlich ODER mündlich;
    externe Kanäle müssen kumulativ schriftlich UND mündlich ermöglichen. -/
theorem art9_abs2_vs_art12_abs2_kanalformen :
    kanalFormKonform false true false false = true ∧
    kanalFormKonform true true false false = false ∧
    kanalFormKonform true true true true = true ∧
    kanalFormKonform true true true false = false := by
  decide

/-- Art. 9 Abs. 1 Buchst. b & Art. 11 Abs. 2 Buchst. b — Beidseitige `7 / 8`-Tage-Grenze für die
    Eingangsbestätigung sowie externe Ausnahme bei Widerspruch oder Identitätsgefährdung. -/
theorem frist_eingangsbestaetigung_7_8_tage :
    interneBestaetigungFristgerechtArt9 7 = true ∧
    interneBestaetigungFristgerechtArt9 8 = false ∧
    externeBestaetigungInnerhalb7TageArt11 7 = true ∧
    externeBestaetigungInnerhalb7TageArt11 8 = false ∧
    externeBestaetigungPflichtErfuelltArt11 false (some false) true 7 (some true) = .ja ∧
    externeBestaetigungPflichtErfuelltArt11 false (some false) true 7 none = .offen ∧
    externeBestaetigungPflichtErfuelltArt11 false (some false) true 8 (some true) = .nein ∧
    externeBestaetigungPflichtErfuelltArt11 true (some false) false 20 none = .ja ∧
    externeBestaetigungPflichtErfuelltArt11 false (some true) false 20 none = .ja := by
  decide

/-- Art. 9 Abs. 1 Buchst. f & Art. 11 Abs. 2 Buchst. d — Beidseitige `3 / 4`- und `6 / 7`-Monats-
    Grenzen (sowie tagesgenaue Kante `(3, 0)` vs. `(3, 1)` und `(6, 0)` vs. `(6, 1)`). -/
theorem frist_rueckmeldung_3_4_und_6_7_monate :
    interneRueckmeldungFristgerechtArt9 ⟨3, 0⟩ (some true) = .ja ∧
    interneRueckmeldungFristgerechtArt9 ⟨3, 1⟩ (some true) = .nein ∧
    interneRueckmeldungFristgerechtArt9 ⟨4, 0⟩ (some true) = .nein ∧
    externeRueckmeldungFristgerechtArt11 ⟨3, 0⟩ (some false) (some true) = .ja ∧
    externeRueckmeldungFristgerechtArt11 ⟨3, 1⟩ (some false) (some true) = .nein ∧
    externeRueckmeldungFristgerechtArt11 ⟨4, 0⟩ (some false) (some true) = .nein ∧
    externeRueckmeldungFristgerechtArt11 ⟨4, 0⟩ (some true) (some true) = .ja ∧
    externeRueckmeldungFristgerechtArt11 ⟨4, 0⟩ none (some true) = .offen ∧
    externeRueckmeldungFristgerechtArt11 ⟨6, 0⟩ (some true) (some true) = .ja ∧
    externeRueckmeldungFristgerechtArt11 ⟨6, 1⟩ (some true) (some true) = .nein ∧
    externeRueckmeldungFristgerechtArt11 ⟨7, 0⟩ (some true) (some true) = .nein := by
  decide

/-- Art. 9 Abs. 1 Buchst. f — Fristbeginn und echte Wortlautanomalie bei **verspäteter**
    Eingangsbestätigung (`t > 7`):
    1. Das Unterlassen der Bestätigung (`none`) ergibt Tag `7` — identisch mit einer rechtmäßigen
       Bestätigung am 7. Tag (`some 7`), also **kein** Aufschubbonus gegenüber Tag `7`.
    2. Für jede fristgerechte Bestätigung (`t ≤ 7`) stimmen Wortlaut- und teleologische Lesart
       überein (`starttag = t`).
    3. Erst bei **verspäteter** Bestätigung (`t > 7`, z. B. Tag `30`) entsteht die echte
       Wortlautanomalie: Der bloße Wortlaut („ab der Bestätigung“) verschiebt den Fristbeginn auf
       Tag `t > 7`, während die teleologische Kappung (`min t 7`) ihn auf Tag `7` begrenzt. -/
theorem art9_abs1_f_fristbeginn_und_verspaetete_bestaetigung :
    starttagInterneRueckmeldefristArt9 .wortlautStartBeiBestaetigung (some 7) =
      starttagInterneRueckmeldefristArt9 .wortlautStartBeiBestaetigung none ∧
    starttagInterneRueckmeldefristArt9 .teleologischGekapptAufSieben (some 7) =
      starttagInterneRueckmeldefristArt9 .teleologischGekapptAufSieben none ∧
    starttagInterneRueckmeldefristArt9 .wortlautStartBeiBestaetigung (some 30) = 30 ∧
    starttagInterneRueckmeldefristArt9 .teleologischGekapptAufSieben (some 30) = 7 ∧
    (∀ t : Nat, t ≤ 7 →
      starttagInterneRueckmeldefristArt9 .wortlautStartBeiBestaetigung (some t) =
        starttagInterneRueckmeldefristArt9 .teleologischGekapptAufSieben (some t)) ∧
    (∀ t : Nat, t > 7 →
      starttagInterneRueckmeldefristArt9 .teleologischGekapptAufSieben (some t) <
        starttagInterneRueckmeldefristArt9 .wortlautStartBeiBestaetigung (some t)) := by
  refine ⟨rfl, rfl, rfl, rfl, ?_, ?_⟩
  · intro t ht
    simp only [starttagInterneRueckmeldefristArt9, fristEingangsbestaetigungTage]
    omega
  · intro t ht
    simp only [starttagInterneRueckmeldefristArt9, fristEingangsbestaetigungTage]
    omega

/-- Art. 14 — Beidseitige `3 / 4`-Jahres-Grenze für die behördliche Verfahrensüberprüfung. -/
theorem art14_ueberpruefungsfrist_3_4_jahre :
    verfahrensueberpruefungFristgerechtArt14 3 = true ∧
    verfahrensueberpruefungFristgerechtArt14 4 = false := by
  decide

/-- Art. 15 Abs. 1–2: Allein interne Meldung genügt NICHT für Art. 15 Abs. 1 Buchst. a; direkte
    externe Meldung ohne geeignete Maßnahmen in Frist sowie unmittelbare Gefahr oder
    Behördenkollusion rechtfertigen die Offenlegung; direkte Presseoffenlegung nach speziellem
    nationalem System fällt aus Art. 15 heraus. -/
theorem art15_offenlegung_voraussetzungen_und_grenzen :
    offenlegungGeschuetztArt15 ⟨false, .nurIntern, some true, some false, some false⟩ = .nein ∧
    offenlegungGeschuetztArt15 ⟨false, .direktExtern, some true, some false, some false⟩ = .ja ∧
    offenlegungGeschuetztArt15 ⟨false, .internUndExtern, some true, some false, some false⟩ = .ja ∧
    offenlegungGeschuetztArt15 ⟨false, .keine, some false, some true, some false⟩ = .ja ∧
    offenlegungGeschuetztArt15 ⟨false, .keine, some false, some false, some true⟩ = .ja ∧
    offenlegungGeschuetztArt15 ⟨false, .keine, some false, none, some false⟩ = .offen ∧
    offenlegungGeschuetztArt15 ⟨true, .keine, some false, some false, some false⟩ = .offen := by
  decide

/-- Art. 16–18: Vertraulichkeit, Löschpflicht offensichtlich irrelevanter Daten und
    Dokumentationsschutz. -/
theorem art16_bis_18_vertraulichkeit_datenschutz_dokumentation :
    identitaetOffenlegungZulaessigArt16 ⟨true, some false, false, some false⟩ = .ja ∧
    identitaetOffenlegungZulaessigArt16 ⟨false, some true, true, some false⟩ = .ja ∧
    identitaetOffenlegungZulaessigArt16 ⟨false, some true, false, some true⟩ = .ja ∧
    identitaetOffenlegungZulaessigArt16 ⟨false, some true, false, some false⟩ = .nein ∧
    identitaetOffenlegungZulaessigArt16 ⟨false, some false, true, some false⟩ = .nein ∧
    speicherungZulaessigArt17 (some true) = .nein ∧
    speicherungZulaessigArt17 (some false) = .ja ∧
    speicherungZulaessigArt17 none = .offen ∧
    dokumentationMuendlichKonformArt18 true false true true = false ∧
    dokumentationMuendlichKonformArt18 true true false true = true ∧
    dokumentationMuendlichKonformArt18 false false true true = true ∧
    dokumentationMuendlichKonformArt18 false false false true = false := by
  decide

end EuLawLean.Hinweisgeber
