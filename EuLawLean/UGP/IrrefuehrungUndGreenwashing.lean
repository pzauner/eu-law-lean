import EuLawLean.UGP.GeltungUndGeneralklausel

/-!
# UGP-Richtlinie: Irreführung, Greenwashing, Aggressive Praktiken und Schwarze Liste (Art. 6–9, Anhang I RL 2005/29/EG)

Fassung: Konsolidierte Fassung vom 27. 9. 2026 (`02005L0029-20260927`, einschließlich der
Änderungen durch Omnibus-RL (EU) 2019/2161 und EmpCo- sowie Greenwashing-RL (EU) 2024/825) der
Richtlinie 2005/29/EG vom 11. Mai 2005 über unlautere Geschäftspraktiken von Unternehmen gegenüber
Verbrauchern im Binnenmarkt.

Quellen- und Redaktionshinweise (anhand `02005L0029-20260927`):
* Die EmpCo-Erweiterung zu ökologischen und sozialen Merkmalen sowie Zirkularitätsaspekten
  (Haltbarkeit, Reparierbarkeit, Recyclingfähigkeit) steht in **Art. 6 Abs. 1 Buchst. b** (während
  Buchst. d weiterhin Preis, Preisberechnung und Preisvorteil betrifft — im Amtsblatttext mit dem
  Grammatikfehler „eines besonderer Preisvorteils“); die neuen Tatbestände für künftige
  Umweltleistungen und irrelevante Vorteile stehen in **Art. 6 Abs. 2 Buchst. d und e**.
* **Art. 6 Abs. 1 Buchst. g** verweist im konsolidierten Stand 2026 weiterhin auf die durch
  RL (EU) 2019/771 aufgehobene Verbrauchsgüterkaufrichtlinie 1999/44/EG (während Art. 2 Buchst. ca,
  t, u und w bereits auf RL (EU) 2019/771 verweisen).
* **Art. 7 Abs. 4** umfasst Buchst. a bis f (einschließlich Online-Marktplatz-Drittanbieterstatus
  in Buchst. f); die EmpCo-Transparenzpflicht für Nachhaltigkeits- und Umweltvergleichsdienste
  steht als eigener Absatz **Art. 7 Abs. 7**.
* **Art. 7 Abs. 4a Satz 2** klammert Anbieter von Online-Suchmaschinen im Sinne des Art. 2 Nr. 6
  VO (EU) 2019/1150 (P2B-VO) vollständig von der Ranking-Parameter-Transparenz des Art. 7 Abs. 4a
  aus, während **Anhang I Nr. 11a** (nicht offengelegte bezahlte Werbung oder Zahlungen für ein
  höheres Ranking) keine Suchmaschinenausnahme kennt.
* **Anhang I Nr. 4c** verbietet kompensationsbasierte Klimaneutralitätsaussagen per se
  ausschließlich für **„ein Produkt“** (umfasst nach Art. 2 Buchst. c i. V. m. ErwG 12
  RL (EU) 2024/825 sowohl **Waren als auch Dienstleistungen**), nicht ausdrücklich für die gesamte
  Geschäftstätigkeit des Gewerbetreibenden (im Kontrast zu **Anhang I Nr. 4b** und **Art. 2
  Buchst. o**); Produktkategorie- und Markenaussagen bleiben unter Nr. 4c auslegungsbedürftig
  (`.offen`).
* **Anhang I Nr. 23f** (geplante Obsoleszenz) knüpft das Per-se-Verbot ausdrücklich an den
  **Verfügbarkeitsvorbehalt**, dass dem Gewerbetreibenden Informationen über das
  Haltbarkeitsmerkmal und seine Auswirkungen zur Verfügung stehen — nach **ErwG 19 RL (EU)
  2024/825** greift das Verbot bereits mit objektiver Verfügbarkeit der Information, unabhängig von
  subjektiver Kenntnisnahme durch den Gewerbetreibenden.

Lesarten:
* `LesartAnhangINr2a`: Zur syntaktischen Mehrdeutigkeit („nicht … oder nicht …“) in **Anhang I
  Nr. 2a** (in DE, EN und FR gleichermaßen wörtlich disjunktiv formuliert):
  - `.erwg7Konjunktiv` (durch **ErwG 7 RL (EU) 2024/825** eindeutig bestätigt): Ein
    Nachhaltigkeitssiegel ist verboten, wenn es **weder** auf einem Zertifizierungssystem beruht
    **noch** von staatlichen Stellen festgesetzt wurde (`¬Zertifizierung ∧ ¬Staatlich`).
  - `.wortlautDisjunktivOder` (bloßer syntaktischer Wortlaut `¬Zertifizierung ∨ ¬Staatlich`):
    Bereits das Fehlen einer der beiden Grundlagen würde das Verbot auslösen.

Modelliert:
* **Art. 6 Abs. 1 und 2**: Irreführende Handlungen (falsche Angaben oder täuschende Präsentation
  zu wesentlichen Merkmalen einschl. ökologischer/sozialer/Zirkularitätsmerkmale nach Abs. 1
  Buchst. b), Verwechslungsgefahr (Abs. 2 Buchst. a), Verhaltenskodex-Verstoß (Abs. 2 Buchst. b),
  **Dual Quality** (Abs. 2 Buchst. c), **EmpCo-Zukunfts-Umweltaussagen** ohne Umsetzungsplan und
  regelmäßige Prüfung durch unabhängigen externen Sachverständigen (Abs. 2 Buchst. d) sowie
  Werbung mit irrelevanten Vorteilen (Abs. 2 Buchst. e).
* **Art. 7 Abs. 1–7**: Irreführende Unterlassungen, verdeckter kommerzieller Zweck (Abs. 2),
  Medienbeschränkungen (Abs. 3), Aufforderung zum Kauf (Abs. 4 Buchst. a–f inkl. Online-Marktplatz),
  **Ranking-Transparenz** samt Suchmaschinen-Ausnahme (Abs. 4a), **Verbraucherbewertungen**
  (Abs. 6) sowie **Nachhaltigkeits- und Umweltvergleichsdienste** (Abs. 7).
* **Art. 8–9**: Aggressive Geschäftspraktiken (Belästigung, Nötigung einschl. körperlicher Gewalt,
  unzulässige Beeinflussung) und die fünf Beurteilungskriterien des Art. 9 Buchst. a–e.
* **Anhang I (Blacklist)**: Zentrale Per-se-Tatbestände — insbesondere sämtliche EmpCo-Tatbestände
  zu Greenwashing und Obsoleszenz (**Nr. 2a, 4a, 4b, 4c, 10a, 23d, 23e, 23f, 23g, 23h, 23i, 23j**)
  sowie die Schlüsselnummern **Nr. 5, 10, 11, 11a, 23b, 23c, 28 und 29** — samt Verknüpfung mit
  der dreistufigen Prüfung des Art. 5 und Beweis, dass bei Blacklist-Tatbeständen weder eine
  Spürbarkeitsprüfung noch eine Sorgfaltsprüfung erforderlich ist.

Nicht modelliert:
* Übrige Nummern des Anhangs I (Nr. 1–4, 6–9, 12–23, 23a, 24–27, 30–31) sowie die nicht
  erschöpfende Verweisliste des Anhangs II zu Art. 7 Abs. 5 (die überwiegend aufgehobene
  Altrichtlinien nennt).
* Konkrete Einzelfallwürdigung der geschäftlichen Entscheidungsrelevanz (Art. 6–8) und
  Rechtfertigungsgründe bei Dual Quality (Art. 6 Abs. 2 Buchst. c): diese werden über
  `Option Bool` ehrlich als `.offen` geführt.
-/

namespace EuLawLean.UGP

open EuLawLean

/-! ## Wörtliche Zitate (`02005L0029-20260927`) -/

def art6_1_einl : Zitat := zitat "02005L0029-20260927" "Art. 6 Abs. 1"
  "Eine Geschäftspraxis gilt als irreführend, wenn sie falsche Angaben enthält und somit unwahr \
  ist oder wenn sie in irgendeiner Weise, einschließlich sämtlicher Umstände ihrer Präsentation, \
  selbst mit sachlich richtigen Angaben den Durchschnittsverbraucher in Bezug auf einen oder \
  mehrere der nachstehend aufgeführten Punkte täuscht oder ihn zu täuschen geeignet ist und ihn in \
  jedem Fall tatsächlich oder voraussichtlich zu einer geschäftlichen Entscheidung veranlasst, die \
  er ansonsten nicht getroffen hätte:"

def art6_1_b : Zitat := zitat "02005L0029-20260927" "Art. 6 Abs. 1 Buchst. b"
  "die wesentlichen Merkmale des Produkts wie Verfügbarkeit, Vorteile, Risiken, Ausführung, \
  Zusammensetzung, ökologische und soziale Merkmale, Zubehör, Zirkularitätsaspekte wie Haltbarkeit, \
  Reparierbarkeit oder Recyclingfähigkeit, Kundendienst und Beschwerdeverfahren, Verfahren und \
  Zeitpunkt der Herstellung oder Erbringung, Lieferung, Zwecktauglichkeit, Verwendung, Menge, \
  Beschaffenheit, geografische oder kommerzielle Herkunft oder die von der Verwendung zu \
  erwartenden Ergebnisse oder die Ergebnisse und wesentlichen Merkmale von Tests oder \
  Untersuchungen, denen das Produkt unterzogen wurde;"

def art6_1_d : Zitat := zitat "02005L0029-20260927" "Art. 6 Abs. 1 Buchst. d"
  "der Preis, die Art der Preisberechnung oder das Vorhandensein eines besonderer Preisvorteils;"

def art6_1_g : Zitat := zitat "02005L0029-20260927" "Art. 6 Abs. 1 Buchst. g"
  "die Rechte des Verbrauchers einschließlich des Rechts auf Ersatzlieferung oder Erstattung gemäß \
  der Richtlinie 1999/44/EG des Europäischen Parlaments und des Rates vom 25. Mai 1999 zu \
  bestimmten Aspekten des Verbrauchsgüterkaufs und der Garantien für Verbrauchsgüter"

def art6_2_einl : Zitat := zitat "02005L0029-20260927" "Art. 6 Abs. 2"
  "Eine Geschäftspraxis gilt ferner als irreführend, wenn sie im konkreten Fall unter \
  Berücksichtigung aller tatsächlichen Umstände einen Durchschnittsverbraucher zu einer \
  geschäftlichen Entscheidung veranlasst oder zu veranlassen geeignet ist, die er ansonsten nicht \
  getroffen hätte, und Folgendes beinhaltet:"

def art6_2_a : Zitat := zitat "02005L0029-20260927" "Art. 6 Abs. 2 Buchst. a"
  "jegliche Art der Vermarktung eines Produkts, einschließlich vergleichender Werbung, die eine \
  Verwechslungsgefahr mit einem anderen Produkt, Warenzeichen, Warennamen oder anderen Kennzeichen \
  eines Mitbewerbers begründet;"

def art6_2_b : Zitat := zitat "02005L0029-20260927" "Art. 6 Abs. 2 Buchst. b"
  "die Nichteinhaltung von Verpflichtungen, die der Gewerbetreibende im Rahmen von \
  Verhaltenskodizes, auf die er sich verpflichtet hat, eingegangen ist, sofern i) es sich nicht um \
  eine Absichtserklärung, sondern um eine eindeutige Verpflichtung handelt, deren Einhaltung \
  nachprüfbar ist, und ii) der Gewerbetreibende im Rahmen einer Geschäftspraxis darauf hinweist, \
  dass er durch den Kodex gebunden ist;"

def art6_2_c : Zitat := zitat "02005L0029-20260927" "Art. 6 Abs. 2 Buchst. c"
  "jegliche Art der Vermarktung einer Ware in einem Mitgliedstaat als identisch mit einer in \
  anderen Mitgliedstaaten vermarkteten Ware, obgleich sich diese Waren in ihrer Zusammensetzung oder \
  ihren Merkmalen wesentlich voneinander unterscheiden, sofern dies nicht durch legitime und \
  objektive Faktoren gerechtfertigt ist;"

def art6_2_d : Zitat := zitat "02005L0029-20260927" "Art. 6 Abs. 2 Buchst. d"
  "Treffen einer Umweltaussage über die künftige Umweltleistung ohne klare, objektive, öffentlich \
  einsehbare und überprüfbare Verpflichtungen, die in einem detaillierten und realistischen \
  Umsetzungsplan festgelegt sind, der messbare und zeitgebundene Ziele sowie weitere relevante \
  Elemente umfasst, die zur Unterstützung seiner Umsetzung erforderlich sind, wie die Zuweisung \
  von Ressourcen, und der regelmäßig von einem unabhängigen externen Sachverständigen überprüft \
  wird, dessen Erkenntnisse Verbrauchern zur Verfügung gestellt werden;"

def art6_2_e : Zitat := zitat "02005L0029-20260927" "Art. 6 Abs. 2 Buchst. e"
  "Werbung mit Vorteilen für Verbraucher, die irrelevant sind und sich nicht aus einem Merkmal des \
  Produkts oder der Geschäftstätigkeit ergeben."

def art7_1 : Zitat := zitat "02005L0029-20260927" "Art. 7 Abs. 1"
  "Eine Geschäftspraxis gilt als irreführend, wenn sie im konkreten Fall unter Berücksichtigung \
  aller tatsächlichen Umstände und der Beschränkungen des Kommunikationsmediums wesentliche \
  Informationen vorenthält, die der durchschnittliche Verbraucher je nach den Umständen benötigt, \
  um eine informierte geschäftliche Entscheidung zu treffen, und die somit einen \
  Durchschnittsverbraucher zu einer geschäftlichen Entscheidung veranlasst oder zu veranlassen \
  geeignet ist, die er sonst nicht getroffen hätte."

def art7_2 : Zitat := zitat "02005L0029-20260927" "Art. 7 Abs. 2"
  "Als irreführende Unterlassung gilt es auch, wenn ein Gewerbetreibender wesentliche Informationen \
  gemäß Absatz 1 unter Berücksichtigung der darin beschriebenen Einzelheiten verheimlicht oder auf \
  unklare, unverständliche, zweideutige Weise oder nicht rechtzeitig bereitstellt oder wenn er den \
  kommerziellen Zweck der Geschäftspraxis nicht kenntlich macht, sofern er sich nicht unmittelbar \
  aus den Umständen ergibt, und dies jeweils einen Durchschnittsverbraucher zu einer \
  geschäftlichen Entscheidung veranlasst oder zu veranlassen geeignet ist, die er ansonsten nicht \
  getroffen hätte."

def art7_3 : Zitat := zitat "02005L0029-20260927" "Art. 7 Abs. 3"
  "Werden durch das für die Geschäftspraxis verwendete Kommunikationsmedium räumliche oder \
  zeitliche Beschränkungen auferlegt, so werden diese Beschränkungen und alle Maßnahmen, die der \
  Gewerbetreibende getroffen hat, um den Verbrauchern die Informationen anderweitig zur Verfügung \
  zu stellen, bei der Entscheidung darüber, ob Informationen vorenthalten wurden, berücksichtigt."

def art7_4_einl : Zitat := zitat "02005L0029-20260927" "Art. 7 Abs. 4"
  "Im Falle der Aufforderung zum Kauf gelten folgende Informationen als wesentlich, sofern sie \
  sich nicht unmittelbar aus den Umständen ergeben:"

def art7_4_c : Zitat := zitat "02005L0029-20260927" "Art. 7 Abs. 4 Buchst. c"
  "der Preis einschließlich aller Steuern und Abgaben oder in den Fällen, in denen der Preis \
  aufgrund der Beschaffenheit des Produkts vernünftigerweise nicht im Voraus berechnet werden \
  kann, die Art der Preisberechnung sowie gegebenenfalls alle zusätzlichen Fracht-, Liefer- oder \
  Zustellkosten oder in den Fällen, in denen diese Kosten vernünftigerweise nicht im Voraus \
  berechnet werden können, die Tatsache, dass solche zusätzliche Kosten anfallen können;"

def art7_4_f : Zitat := zitat "02005L0029-20260927" "Art. 7 Abs. 4 Buchst. f"
  "für Produkte, die auf Online-Marktplätzen angeboten werden, ob es sich bei dem Dritten, der die \
  Produkte anbietet, um einen Gewerbetreibenden handelt oder nicht, auf der Grundlage der \
  Erklärung dieses Dritten gegenüber dem Anbieter des Online-Marktplatzes."

def art7_4a : Zitat := zitat "02005L0029-20260927" "Art. 7 Abs. 4a"
  "Wenn Verbrauchern die Möglichkeit geboten wird, mithilfe eines Stichworts, einer Wortgruppe \
  oder einer anderen Eingabe nach Produkten zu suchen, die von verschiedenen Gewerbetreibenden \
  oder von Verbrauchern angeboten werden, gelten, unabhängig davon, wo Rechtsgeschäfte \
  letztendlich abgeschlossen werden, allgemeine Informationen, die die Hauptparameter für die \
  Festlegung des Rankings der dem Verbraucher im Ergebnis der Suche vorgeschlagenen Produkte, \
  sowie die relative Gewichtung dieser Parameter im Vergleich zu anderen Parametern, betreffen und \
  die in einem bestimmten Bereich der Online-Benutzeroberfläche zur Verfügung gestellt werden, der \
  von der Seite, auf der die Suchergebnisse angezeigt werden, unmittelbar und leicht zugänglich \
  ist, als wesentlich,. Dieser Absatz gilt nicht für Anbieter von Online-Suchmaschinen im Sinne \
  von Artikel 2 Nummer 6 der Verordnung (EU) 2019/1150 des Europäischen Parlaments und des Rates"

def art7_5 : Zitat := zitat "02005L0029-20260927" "Art. 7 Abs. 5"
  "Die im Gemeinschaftsrecht festgelegten Informationsanforderungen in Bezug auf kommerzielle \
  Kommunikation einschließlich Werbung oder Marketing, auf die in der nicht erschöpfenden Liste \
  des Anhangs II verwiesen wird, gelten als wesentlich."

def art7_6 : Zitat := zitat "02005L0029-20260927" "Art. 7 Abs. 6"
  "Wenn ein Gewerbetreibender Verbraucherbewertungen von Produkten zugänglich macht, gelten \
  Informationen darüber, ob und wie der Gewerbetreibende sicherstellt, dass die veröffentlichten \
  Bewertungen von Verbrauchern stammen, die die Produkte tatsächlich verwendet oder erworben \
  haben, als wesentlich."

def art7_7 : Zitat := zitat "02005L0029-20260927" "Art. 7 Abs. 7"
  "Bietet ein Gewerbetreibender einen Dienst an, die Produkte vergleicht und dem Verbraucher \
  Informationen über ökologische oder soziale Merkmale oder über Zirkularitätsaspekte wie \
  Haltbarkeit, Reparierbarkeit oder Recyclingfähigkeit der Produkte oder der Lieferanten dieser \
  Produkte bereitstellt, werden Informationen über die Vergleichsmethode, die betreffenden \
  Produkte und die Lieferanten dieser Produkte sowie die bestehenden Maßnahmen, um die \
  Informationen auf dem neuesten Stand zu halten, als wesentliche Informationen angesehen."

def art8 : Zitat := zitat "02005L0029-20260927" "Art. 8"
  "Eine Geschäftspraxis gilt als aggressiv, wenn sie im konkreten Fall unter Berücksichtigung \
  aller tatsächlichen Umstände die Entscheidungs- oder Verhaltensfreiheit des \
  Durchschnittsverbrauchers in Bezug auf das Produkt durch Belästigung, Nötigung, einschließlich \
  der Anwendung körperlicher Gewalt, oder durch unzulässige Beeinflussung tatsächlich oder \
  voraussichtlich erheblich beeinträchtigt und dieser dadurch tatsächlich oder voraussichtlich \
  dazu veranlasst wird, eine geschäftliche Entscheidung zu treffen, die er andernfalls nicht \
  getroffen hätte."

def art9 : Zitat := zitat "02005L0029-20260927" "Art. 9"
  "Bei der Feststellung, ob im Rahmen einer Geschäftspraxis die Mittel der Belästigung, der \
  Nötigung, einschließlich der Anwendung körperlicher Gewalt, oder der unzulässigen Beeinflussung \
  eingesetzt werden, ist abzustellen auf: a) Zeitpunkt, Ort, Art oder Dauer des Einsatzes; b) die \
  Verwendung drohender oder beleidigender Formulierungen oder Verhaltensweisen; c) die Ausnutzung \
  durch den Gewerbetreibenden von konkreten Unglückssituationen oder Umständen von solcher \
  Schwere, dass sie das Urteilsvermögen des Verbrauchers beeinträchtigen, worüber sich der \
  Gewerbetreibende bewusst ist, um die Entscheidung des Verbrauchers in Bezug auf das Produkt zu \
  beeinflussen; d) belastende oder unverhältnismäßige Hindernisse nichtvertraglicher Art, mit \
  denen der Gewerbetreibende den Verbraucher an der Ausübung seiner vertraglichen Rechte zu \
  hindern versucht, wozu auch das Recht gehört, den Vertrag zu kündigen oder zu einem anderen \
  Produkt oder einem anderen Gewerbetreibenden zu wechseln; e) Drohungen mit rechtlich \
  unzulässigen Handlungen."

def anhangI_2a : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 2a"
  "Anbringen eines Nachhaltigkeitssiegels, das nicht auf einem Zertifizierungssystem beruht oder \
  nicht von staatlichen Stellen festgesetzt wurde."

def anhangI_4a : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 4a"
  "Treffen einer allgemeinen Umweltaussage, wobei der Gewerbetreibende die anerkannte \
  hervorragende Umweltleistung, auf die sich die Aussage bezieht, nicht nachweisen kann."

def anhangI_4b : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 4b"
  "Treffen einer Umweltaussage zum gesamten Produkt oder der gesamten Geschäftstätigkeit des \
  Gewerbetreibenden, wenn sie sich nur auf einen bestimmten Aspekt des Produkts oder eine \
  bestimmte Aktivität der Geschäftstätigkeit des Gewerbetreibenden bezieht."

def anhangI_4c : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 4c"
  "Treffen einer Aussage, die sich auf der Kompensation von Treibhausgasemissionen begründet und \
  wonach ein Produkt hinsichtlich der Treibhausgasemissionen neutrale, verringerte oder positive \
  Auswirkungen auf die Umwelt hat."

def anhangI_5 : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 5"
  "Aufforderung zum Kauf von Produkten zu einem bestimmten Preis, ohne dass darüber aufgeklärt \
  wird, dass der Gewerbetreibende hinreichende Gründe für die Annahme hat, dass er nicht in der \
  Lage sein wird, dieses oder ein gleichwertiges Produkt zu dem genannten Preis für einen Zeitraum \
  und in einer Menge zur Lieferung bereitzustellen oder durch einen anderen Gewerbetreibenden \
  bereitstellen zu lassen, wie es in Bezug auf das Produkt, den Umfang der für das Produkt \
  eingesetzten Werbung und den Angebotspreis angemessen wäre (Lockangebote)."

def anhangI_10 : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 10"
  "Den Verbrauchern gesetzlich zugestandene Rechte werden als Besonderheit des Angebots des \
  Gewerbetreibenden präsentiert."

def anhangI_10a : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 10a"
  "Präsentation von Anforderungen, die kraft Gesetzes für alle Produkte in der betreffenden \
  Produktkategorie auf dem Unionsmarkt gelten, als Besonderheit des Angebots des \
  Gewerbetreibenden."

def anhangI_11 : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 11"
  "Es werden redaktionelle Inhalte in Medien zu Zwecken der Verkaufsförderung eingesetzt und der \
  Gewerbetreibende hat diese Verkaufsförderung bezahlt, ohne dass dies aus dem Inhalt oder aus für \
  den Verbraucher klar erkennbaren Bildern und Tönen eindeutig hervorgehen würde (als Information \
  getarnte Werbung)."

def anhangI_11a : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 11a"
  "Anzeige von Suchergebnissen aufgrund der Online-Suchanfrage eines Verbrauchers ohne dass \
  etwaige bezahlte Werbung oder spezielle Zahlungen, die dazu dienen, ein höheres Ranking der \
  jeweiligen Produkte im Rahmen der Suchergebnisse zu erreichen, eindeutig offengelegt werden."

def anhangI_23b : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 23b"
  "Die Behauptung, dass Bewertungen eines Produkts von Verbrauchern stammen, die das Produkt \
  tatsächlich verwendet oder erworben haben, ohne dass angemessene und verhältnismäßige Schritte \
  unternommen wurden, um zu prüfen, ob die Bewertungen wirklich von solchen Verbrauchern stammen."

def anhangI_23c : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 23c"
  "Die Abgabe gefälschter Bewertungen oder Empfehlungen von Verbrauchern bzw. die Erteilung des \
  Auftrags an andere juristische oder natürliche Personen, gefälschte Bewertungen oder \
  Empfehlungen von Verbrauchern abzugeben, sowie die falsche Darstellung von Verbraucherbewertungen \
  oder Empfehlungen in sozialen Medien zu Zwecken der Verkaufsförderung."

def anhangI_23d : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 23d"
  "Zurückhaltung von Informationen gegenüber den Verbrauchern über den Umstand, dass sich eine \
  Softwareaktualisierung negativ auf das Funktionieren von Waren mit digitalen Elementen oder die \
  Nutzung digitaler Inhalte oder digitaler Dienstleistungen auswirken wird."

def anhangI_23e : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 23e"
  "Darstellung einer Softwareaktualisierung als notwendig, wenn sie lediglich der Verbesserung der \
  Funktionalitätsmerkmale dient."

def anhangI_23f : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 23f"
  "Jedwede kommerzielle Kommunikation über eine Ware, die ein zur Begrenzung ihrer Haltbarkeit \
  eingeführtes Merkmal enthält, obwohl dem Gewerbetreibenden Informationen über das Merkmal und \
  seine Auswirkungen auf die Haltbarkeit der Ware zur Verfügung stehen."

def anhangI_23g : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 23g"
  "Falsche Behauptung, dass eine Ware unter normalen Nutzungsbedingungen eine bestimmte Haltbarkeit \
  hinsichtlich der Nutzungszeit oder -intensität hat."

def anhangI_23h : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 23h"
  "Präsentation einer Ware als reparierbar, wenn sie es nicht ist."

def anhangI_23i : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 23i"
  "Veranlassen des Verbrauchers, Betriebsstoffe einer Ware früher zu ersetzen oder aufzufüllen, \
  als dies aus technischen Gründen notwendig ist."

def anhangI_23j : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 23j"
  "Zurückhaltung von Informationen darüber, dass die Funktionalität von Waren beeinträchtigt wird, \
  wenn Betriebsstoffe, Ersatzteile oder Zubehör verwendet werden, die nicht vom ursprünglichen \
  Hersteller bereitgestellt werden, oder die falsche Behauptung, dass eine solche Beeinträchtigung \
  eintreten wird."

def anhangI_28 : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 28"
  "Einbeziehung einer direkten Aufforderung an Kinder in eine Werbung, die beworbenen Produkte zu \
  kaufen oder ihre Eltern oder andere Erwachsene zu überreden, die beworbenen Produkte für sie zu \
  kaufen."

def anhangI_29 : Zitat := zitat "02005L0029-20260927" "Anhang I Nr. 29"
  "Aufforderung des Verbrauchers zur sofortigen oder späteren Bezahlung oder zur Rücksendung oder \
  Verwahrung von Produkten, die der Gewebetreibende geliefert, der Verbraucher aber nicht bestellt \
  hat (unbestellte Waren oder Dienstleistungen); ausgenommen hiervon sind Produkte, bei denen es \
  sich um Ersatzlieferungen gemäß Artikel 7 Absatz 3 der Richtlinie 97/7/EG handelt."

/-! ## Art. 6: Irreführende Handlungen (einschließlich Dual Quality und EmpCo) -/

/-- Art. 6 Abs. 1 Buchst. a–g: Gegenstand der irreführenden Handlung (Buchst. b seit EmpCo inkl.
    ökologischer/sozialer Merkmale sowie Zirkularitätsaspekten wie Haltbarkeit, Reparierbarkeit
    und Recyclingfähigkeit). -/
inductive IrrefuehrungsPunktArt6Abs1 where
  | vorhandenseinOderArt
  | wesentlicheMerkmaleInklOekologischSozialZirkularitaet
  | verpflichtungenBeweggruendeSponsoring
  | preisPreisberechnungPreisvorteil
  | notwendigkeitLeistungErsatzteilReparatur
  | personEigenschaftenRechteGewerbetreibender
  | rechteDesVerbrauchersOderRisiken
deriving DecidableEq, Repr

/-- Art. 6 Abs. 1: Sachverhalt einer irreführenden Handlung nach Abs. 1. -/
structure IrrefuehrungArt6Abs1Lage where
  punkt : IrrefuehrungsPunktArt6Abs1
  /-- Enthält die Praxis falsche Angaben und ist somit unwahr? -/
  falscheAngaben : Bool
  /-- Täuscht sie (selbst mit sachlich richtigen Angaben, inkl. Präsentation) den
      Durchschnittsverbraucher oder ist sie dazu geeignet? -/
  taeuschtOderGeeignetMitRichtigenAngaben : Option Bool
  /-- Veranlasst sie den Durchschnittsverbraucher tatsächlich oder voraussichtlich zu einer
      geschäftlichen Entscheidung, die er ansonsten nicht getroffen hätte? -/
  geschaeftlicheEntscheidungBeeinflusst : Option Bool
deriving DecidableEq, Repr

/-- Art. 6 Abs. 1: Prüft, ob eine irreführende Handlung nach Abs. 1 vorliegt. -/
def istIrrefuehrendArt6Abs1 (l : IrrefuehrungArt6Abs1Lage) : Ergebnis :=
  let taeuschung : Ergebnis :=
    if l.falscheAngaben then .ja
    else optionBoolZuErgebnis l.taeuschtOderGeeignetMitRichtigenAngaben
  ergebnisUnd taeuschung (optionBoolZuErgebnis l.geschaeftlicheEntscheidungBeeinflusst)

/-- Art. 6 Abs. 2 Buchst. c (Omnibus): Dual-Quality-Sachverhalt. -/
structure DualQualityLageArt6Abs2c where
  /-- Wird die Ware in einem Mitgliedstaat als identisch mit einer in anderen Mitgliedstaaten
      vermarkteten Ware vermarktet? -/
  vermarktungAlsIdentischMitAnderemMS : Bool
  /-- Unterscheiden sich die Waren in ihrer Zusammensetzung oder ihren Merkmalen wesentlich? -/
  wesentlicherUnterschiedZusammensetzungOderMerkmale : Option Bool
  /-- Ist der Unterschied durch legitime und objektive Faktoren gerechtfertigt? -/
  gerechtfertigtDurchLegitimeObjektiveFaktoren : Option Bool
  /-- Veranlasst die Praxis (oder ist sie geeignet) zu einer anderen geschäftlichen Entscheidung? -/
  geschaeftlicheEntscheidungBeeinflusst : Option Bool
deriving DecidableEq, Repr

/-- Art. 6 Abs. 2 Buchst. c: Prüft den Dual-Quality-Tatbestand. -/
def istDualQualityIrrefuehrendArt6Abs2c (d : DualQualityLageArt6Abs2c) : Ergebnis :=
  if !d.vermarktungAlsIdentischMitAnderemMS then .nein
  else
    ergebnisUnd (optionBoolZuErgebnis d.wesentlicherUnterschiedZusammensetzungOderMerkmale) <|
    ergebnisUnd (optionBoolNichtZuErgebnis d.gerechtfertigtDurchLegitimeObjektiveFaktoren)
      (optionBoolZuErgebnis d.geschaeftlicheEntscheidungBeeinflusst)

/-- Art. 6 Abs. 2 Buchst. d (EmpCo): Sachverhalt zu einer Umweltaussage über die künftige
    Umweltleistung. Alle vier Nachweiselemente müssen kumulativ vorliegen; fehlt auch nur eines,
    ist das objektive Irreführungsmerkmal des Buchst. d erfüllt. -/
structure ZukunftsUmweltaussageLageArt6Abs2d where
  /-- Trifft der Gewerbetreibende eine Umweltaussage über die künftige Umweltleistung? -/
  trifftZukunftsUmweltaussage : Bool
  /-- Liegen klare, objektive, öffentlich einsehbare und überprüfbare Verpflichtungen vor? -/
  klareObjektiveOeffentlicheVerpflichtungen : Option Bool
  /-- Sind diese in einem detaillierten und realistischen Umsetzungsplan (messbare,
      zeitgebundene Ziele, Ressourcenzuweisung etc.) festgelegt? -/
  detaillierterRealistischerUmsetzungsplan : Option Bool
  /-- Wird der Plan regelmäßig von einem unabhängigen externen Sachverständigen überprüft? -/
  regelmaessigePruefungUnabhaengigerExternerSachverstaendiger : Option Bool
  /-- Werden die Erkenntnisse des Sachverständigen Verbrauchern zur Verfügung gestellt? -/
  erkenntnisseVerbrauchernZurVerfuegung : Option Bool
  /-- Veranlasst die Aussage (oder ist sie geeignet) zu einer anderen geschäftlichen Entscheidung? -/
  geschaeftlicheEntscheidungBeeinflusst : Option Bool
deriving DecidableEq, Repr

/-- Art. 6 Abs. 2 Buchst. d: Prüft, ob alle vier Plan- und Prüfvoraussetzungen erfüllt sind. -/
def zukunftsPlanVollstaendigArt6Abs2d (z : ZukunftsUmweltaussageLageArt6Abs2d) : Ergebnis :=
  ergebnisUnd (optionBoolZuErgebnis z.klareObjektiveOeffentlicheVerpflichtungen) <|
  ergebnisUnd (optionBoolZuErgebnis z.detaillierterRealistischerUmsetzungsplan) <|
  ergebnisUnd (optionBoolZuErgebnis z.regelmaessigePruefungUnabhaengigerExternerSachverstaendiger)
    (optionBoolZuErgebnis z.erkenntnisseVerbrauchernZurVerfuegung)

/-- Art. 6 Abs. 2 Buchst. d (EmpCo): Ist die Umweltaussage über die künftige Umweltleistung
    irreführend? -/
def istZukunftsUmweltaussageIrrefuehrendArt6Abs2d (z : ZukunftsUmweltaussageLageArt6Abs2d) :
    Ergebnis :=
  if !z.trifftZukunftsUmweltaussage then .nein
  else
    ergebnisUnd
      (ergebnisNicht (zukunftsPlanVollstaendigArt6Abs2d z))
      (optionBoolZuErgebnis z.geschaeftlicheEntscheidungBeeinflusst)

/-- Art. 6 Abs. 2 Buchst. e (EmpCo): Werbung mit irrelevanten Vorteilen für Verbraucher. -/
structure IrrelevanterVorteilLageArt6Abs2e where
  wirbtMitVorteilFuerVerbraucher : Bool
  vorteilIrrelevantUndNichtAusProduktOderTaetigkeit : Option Bool
  geschaeftlicheEntscheidungBeeinflusst : Option Bool
deriving DecidableEq, Repr

/-- Art. 6 Abs. 2 Buchst. e (EmpCo): Prüft die Irreführung durch irrelevante Vorteile. -/
def istIrrelevanterVorteilIrrefuehrendArt6Abs2e (v : IrrelevanterVorteilLageArt6Abs2e) : Ergebnis :=
  if !v.wirbtMitVorteilFuerVerbraucher then .nein
  else
    ergebnisUnd
      (optionBoolZuErgebnis v.vorteilIrrelevantUndNichtAusProduktOderTaetigkeit)
      (optionBoolZuErgebnis v.geschaeftlicheEntscheidungBeeinflusst)

/-! ## Art. 7: Irreführende Unterlassungen (Aufforderung zum Kauf, Ranking, Bewertungen, Umweltvergleich) -/

/-- Art. 7 Abs. 4 Buchst. a–f: Sachverhalt zur Vollständigkeit der wesentlichen Informationen bei
    einer Aufforderung zum Kauf (Art. 2 Buchst. i). -/
structure AufforderungZumKaufLageArt7Abs4 where
  istAufforderungZumKauf : Bool
  /-- Ergeben sich fehlende Angaben unmittelbar aus den Umständen oder werden sie durch
      anderweitige Maßnahmen bei Medienbeschränkungen (Abs. 3) ausgeglichen? Wertungsbedürftig,
      daher ehrlich `Option Bool := none`. -/
  ausUmstaendenOderMedienausgleichGedeckt : Option Bool := none
  infoWesentlicheMerkmale_a : Bool
  infoIdentitaetAnschrift_b : Bool
  infoGesamtpreisUndLieferkosten_c : Bool
  abweichendeZahlungsLieferLeistungsbedingungenUnangegeben_d : Bool
  widerrufsOderRuecktrittsrechtBesteht : Bool
  infoWiderrufsrecht_e : Bool
  aufOnlineMarktplatzAngeboten : Bool
  infoDrittanbieterGewerbetreibenderOderNicht_f : Bool
  geschaeftlicheEntscheidungBeeinflusst : Option Bool
deriving DecidableEq, Repr

/-- Art. 7 Abs. 4: Fehlt mindestens eine wesentliche Information nach Buchst. a bis f? -/
def fehltWesentlicheInfoArt7Abs4 (a : AufforderungZumKaufLageArt7Abs4) : Bool :=
  !a.infoWesentlicheMerkmale_a ||
  !a.infoIdentitaetAnschrift_b ||
  !a.infoGesamtpreisUndLieferkosten_c ||
  a.abweichendeZahlungsLieferLeistungsbedingungenUnangegeben_d ||
  (a.widerrufsOderRuecktrittsrechtBesteht && !a.infoWiderrufsrecht_e) ||
  (a.aufOnlineMarktplatzAngeboten && !a.infoDrittanbieterGewerbetreibenderOderNicht_f)

/-- Art. 7 Abs. 1 i. V. m. Abs. 3 und Abs. 4: Prüft die irreführende Unterlassung bei einer
    Aufforderung zum Kauf. -/
def istUnterlassungAufforderungArt7Abs4 (a : AufforderungZumKaufLageArt7Abs4) : Ergebnis :=
  if !a.istAufforderungZumKauf || !fehltWesentlicheInfoArt7Abs4 a then .nein
  else
    ergebnisUnd
      (optionBoolNichtZuErgebnis a.ausUmstaendenOderMedienausgleichGedeckt)
      (optionBoolZuErgebnis a.geschaeftlicheEntscheidungBeeinflusst)

/-- Art. 7 Abs. 4a (Omnibus): Sachverhalt zur Ranking-Transparenz bei Online-Produktsuchen.
    Wichtige Bereichsausnahme in Satz 2: Art. 7 Abs. 4a gilt **nicht** für Anbieter von
    Online-Suchmaschinen i. S. d. Art. 2 Nr. 6 VO (EU) 2019/1150 (P2B-VO). -/
structure RankingTransparenzLageArt7Abs4a where
  /-- Wird Verbrauchern die Möglichkeit geboten, per Stichwort/Wortgruppe/Eingabe nach Produkten
      verschiedener Gewerbetreibender oder Verbraucher zu suchen? -/
  suchmoeglichkeitNachProduktenVerschiedenerAnbieter : Bool
  /-- Handelt es sich um einen Anbieter einer Online-Suchmaschine nach Art. 2 Nr. 6
      VO (EU) 2019/1150 (P2B-VO)? -/
  istOnlineSuchmaschineNachP2BArt2Nr6 : Bool
  /-- Werden allgemeine Informationen zu Hauptparametern des Rankings und deren relativer
      Gewichtung in einem von der Suchergebnisseite unmittelbar und leicht zugänglichen Bereich
      bereitgestellt? -/
  hauptparameterUndGewichtungUnmittelbarLeichtZugaenglich : Option Bool
  geschaeftlicheEntscheidungBeeinflusst : Option Bool
deriving DecidableEq, Repr

/-- Art. 7 Abs. 4a: Gilt die Ranking-Informationspflicht des Art. 7 Abs. 4a überhaupt? -/
def rankingPflichtArt7Abs4aAnwendbar (r : RankingTransparenzLageArt7Abs4a) : Bool :=
  r.suchmoeglichkeitNachProduktenVerschiedenerAnbieter && !r.istOnlineSuchmaschineNachP2BArt2Nr6

/-- Art. 7 Abs. 1 i. V. m. Abs. 4a: Prüft die irreführende Unterlassung mangels
    Ranking-Transparenz. Bei Online-Suchmaschinen nach P2B-VO Art. 2 Nr. 6 greift Satz 2 (`.nein`). -/
def istRankingUnterlassungArt7Abs4a (r : RankingTransparenzLageArt7Abs4a) : Ergebnis :=
  if !rankingPflichtArt7Abs4aAnwendbar r then .nein
  else
    ergebnisUnd
      (optionBoolNichtZuErgebnis r.hauptparameterUndGewichtungUnmittelbarLeichtZugaenglich)
      (optionBoolZuErgebnis r.geschaeftlicheEntscheidungBeeinflusst)

/-- Art. 7 Abs. 6 (Omnibus): Sachverhalt zur Transparenz bei Verbraucherbewertungen. -/
structure BewertungsTransparenzLageArt7Abs6 where
  machtVerbraucherbewertungenZugaenglich : Bool
  /-- Informiert der Gewerbetreibende darüber, ob und wie er sicherstellt, dass die Bewertungen
      von Verbrauchern stammen, die das Produkt tatsächlich verwendet oder erworben haben? -/
  infoObUndWieVerifizierungSicherstellt : Option Bool
  geschaeftlicheEntscheidungBeeinflusst : Option Bool
deriving DecidableEq, Repr

/-- Art. 7 Abs. 1 i. V. m. Abs. 6: Prüft die irreführende Unterlassung bei Verbraucherbewertungen. -/
def istBewertungsUnterlassungArt7Abs6 (b : BewertungsTransparenzLageArt7Abs6) : Ergebnis :=
  if !b.machtVerbraucherbewertungenZugaenglich then .nein
  else
    ergebnisUnd
      (optionBoolNichtZuErgebnis b.infoObUndWieVerifizierungSicherstellt)
      (optionBoolZuErgebnis b.geschaeftlicheEntscheidungBeeinflusst)

/-- Art. 7 Abs. 7 (EmpCo): Sachverhalt zu Nachhaltigkeits- und Umweltvergleichsdiensten. -/
structure UmweltVergleichsdienstLageArt7Abs7 where
  /-- Bietet der Gewerbetreibende einen Produktvergleichsdienst zu ökologischen/sozialen
      Merkmalen oder Zirkularitätsaspekten (Haltbarkeit, Reparierbarkeit, Recyclingfähigkeit) der
      Produkte oder Lieferanten an? -/
  bietetNachhaltigkeitsVergleichsdienstAn : Bool
  infoVergleichsmethode : Bool
  infoBetreffendeProdukteUndLieferanten : Bool
  infoMassnahmenAufNeuestemStand : Bool
  geschaeftlicheEntscheidungBeeinflusst : Option Bool
deriving DecidableEq, Repr

/-- Art. 7 Abs. 1 i. V. m. Abs. 7 (EmpCo): Prüft die irreführende Unterlassung bei einem
    Umwelt- oder Nachhaltigkeitsvergleichsdienst. -/
def istVergleichsdienstUnterlassungArt7Abs7 (v : UmweltVergleichsdienstLageArt7Abs7) : Ergebnis :=
  if !v.bietetNachhaltigkeitsVergleichsdienstAn then .nein
  else if v.infoVergleichsmethode &&
          v.infoBetreffendeProdukteUndLieferanten &&
          v.infoMassnahmenAufNeuestemStand then .nein
  else optionBoolZuErgebnis v.geschaeftlicheEntscheidungBeeinflusst

/-- Art. 7 Abs. 2: Nichtkenntlichmachung des kommerziellen Zwecks (im Kontrast zur Per-se-Norm
    des Anhangs I Nr. 11 für bezahlte redaktionelle Werbung). -/
structure VerdeckterKommerziellerZweckLageArt7Abs2 where
  kommerziellerZweckKenntlichGemacht : Bool
  ergibtSichUnmittelbarAusUmstaenden : Option Bool
  geschaeftlicheEntscheidungBeeinflusst : Option Bool
deriving DecidableEq, Repr

/-- Art. 7 Abs. 2: Prüft die irreführende Unterlassung wegen verdeckten kommerziellen Zwecks. -/
def istVerdeckterKommerziellerZweckArt7Abs2 (v : VerdeckterKommerziellerZweckLageArt7Abs2) :
    Ergebnis :=
  if v.kommerziellerZweckKenntlichGemacht then .nein
  else
    ergebnisUnd
      (optionBoolNichtZuErgebnis v.ergibtSichUnmittelbarAusUmstaenden)
      (optionBoolZuErgebnis v.geschaeftlicheEntscheidungBeeinflusst)

/-! ## Art. 8–9: Aggressive Geschäftspraktiken -/

/-- Art. 8: Mittel einer aggressiven Geschäftspraxis. -/
inductive AggressivesMittelArt8 where
  | belaestigung
  | noetigungEinschlKoerperlicherGewalt
  | unzulaessigeBeeinflussung
deriving DecidableEq, Repr

/-- Art. 9 Buchst. a–e: Die fünf gesetzlichen Beurteilungskriterien für Belästigung, Nötigung
    und unzulässige Beeinflussung. -/
structure KriterienArt9 where
  /-- Buchst. a: auffälliger Zeitpunkt, Ort, Art oder Dauer des Einsatzes. -/
  zeitpunktOrtArtDauer_a : Bool
  /-- Buchst. b: drohende oder beleidigende Formulierungen oder Verhaltensweisen. -/
  drohendOderBeleidigend_b : Bool
  /-- Buchst. c: bewusste Ausnutzung konkreter Unglückssituationen oder schwerer Umstände. -/
  ausnutzungUnglueckssituation_c : Bool
  /-- Buchst. d: belastende oder unverhältnismäßige nichtvertragliche Hindernisse gegen
      Vertragsausübung, Kündigung oder Wechsel. -/
  nichtvertraglicheWechselOderKuendigungshindernisse_d : Bool
  /-- Buchst. e: Drohungen mit rechtlich unzulässigen Handlungen. -/
  drohungRechtlichUnzulaessigeHandlung_e : Bool
deriving DecidableEq, Repr

/-- Art. 9: Liegt mindestens eines der Indizien nach Buchst. a bis e vor? -/
def hatIndizArt9 (k : KriterienArt9) : Bool :=
  k.zeitpunktOrtArtDauer_a ||
  k.drohendOderBeleidigend_b ||
  k.ausnutzungUnglueckssituation_c ||
  k.nichtvertraglicheWechselOderKuendigungshindernisse_d ||
  k.drohungRechtlichUnzulaessigeHandlung_e

/-- Art. 8 i. V. m. Art. 9: Sachverhalt einer aggressiven Geschäftspraxis. -/
structure AggressivePraxisLageArt8 where
  kriterienArt9 : KriterienArt9
  /-- Wurde (unter Berücksichtigung von Art. 9) Belästigung, Nötigung oder unzulässige
      Beeinflussung festgestellt (`some m`), ausgeschlossen (`none` mit `mittelAusgeschlossen`)
      oder ist dies offen? -/
  aggressivesMittelFestgestellt : Option Bool
  /-- Wird die Entscheidungs- oder Verhaltensfreiheit des Durchschnittsverbrauchers tatsächlich
      oder voraussichtlich erheblich beeinträchtigt? -/
  freiheitErheblichBeeintraechtigt : Option Bool
  /-- Wird der Verbraucher dadurch tatsächlich oder voraussichtlich zu einer geschäftlichen
      Entscheidung veranlasst, die er andernfalls nicht getroffen hätte? -/
  geschaeftlicheEntscheidungVeranlasst : Option Bool
deriving DecidableEq, Repr

/-- Art. 8: Prüft, ob eine aggressive Geschäftspraxis vorliegt. -/
def istAggressivePraxisArt8 (a : AggressivePraxisLageArt8) : Ergebnis :=
  ergebnisUnd (optionBoolZuErgebnis a.aggressivesMittelFestgestellt) <|
  ergebnisUnd (optionBoolZuErgebnis a.freiheitErheblichBeeintraechtigt)
    (optionBoolZuErgebnis a.geschaeftlicheEntscheidungVeranlasst)

/-! ## Anhang I: Schwarze Liste (EmpCo-Greenwashing, Obsoleszenz und Schlüsselnummern) -/

/-- Bezugsgegenstand einer Umweltaussage nach Art. 2 Buchst. o (entscheidend für den
    Schutzbereichsvergleich zwischen Art. 2 Buchst. o, Anhang I Nr. 4b und Nr. 4c).
    Beachte zu `.produkt`: Nach Art. 2 Buchst. c i. V. m. ErwG 12 RL (EU) 2024/825 umfasst
    „Produkt“ sowohl **Waren als auch Dienstleistungen** (einschließlich Immobilien, digitaler
    Dienstleistungen und digitaler Inhalte). -/
inductive UmweltaussageBezug where
  /-- Aussage bezieht sich auf ein Produkt (Ware oder Dienstleistung i. S. d. Art. 2 Buchst. c,
      ErwG 12 RL (EU) 2024/825). -/
  | produkt
  /-- Aussage bezieht sich auf eine Produktkategorie (Art. 2 Buchst. o). -/
  | produktkategorie
  /-- Aussage bezieht sich auf eine Marke (Art. 2 Buchst. o). -/
  | marke
  /-- Aussage bezieht sich auf die gesamte Geschäftstätigkeit des Gewerbetreibenden
      (Unternehmensebene, Art. 2 Buchst. o / Anhang I Nr. 4b). -/
  | gesamteGeschaeftstaetigkeitGewerbetreibender
deriving DecidableEq, Repr

/-- Lesarten zur syntaktischen Mehrdeutigkeit („nicht … oder nicht …“) in Anhang I Nr. 2a
    (DE: „nicht auf einem Zertifizierungssystem beruht oder nicht von staatlichen Stellen
    festgesetzt wurde“; EN: „not based on a certification scheme or not established by public
    authorities“; FR: „n'est pas fondé sur un système de certification ou qui n'a pas été mis en
    place par des autorités publiques“).
    * `.erwg7Konjunktiv`: Normzweckgemäße konjunktive Negation („weder zertifiziert noch
      staatlich festgesetzt“), durch **ErwG 7 RL (EU) 2024/825** eindeutig bestätigt.
    * `.wortlautDisjunktivOder`: Wörtliche disjunktive Negation (`¬Zertifizierung ∨ ¬Staatlich`),
      nach der bereits das Fehlen einer der beiden Grundlagen zum Verbot führen würde. -/
inductive LesartAnhangINr2a where
  | erwg7Konjunktiv
  | wortlautDisjunktivOder
deriving DecidableEq, Repr

/-- Anhang I Nr. 2a (EmpCo): Anbringen eines Nachhaltigkeitssiegels ohne Zertifizierungssystem
    (Art. 2 Buchst. r) und/oder ohne Festsetzung durch staatliche Stellen. -/
structure AnhangINr2aLage where
  siegel : NachhaltigkeitssiegelLageArt2q
  angebracht : Bool
  vonStaatlichenStellenFestgesetzt : Bool
  zertifizierungssystem : ZertifizierungssystemLageArt2r
deriving DecidableEq, Repr

/-- Anhang I Nr. 2a: Per-se-Verbot unzertifizierter Nachhaltigkeitssiegel unter expliziter
    Lesartwahl (`LesartAnhangINr2a`). -/
def pruefeAnhangINr2a (lesart : LesartAnhangINr2a) (l : AnhangINr2aLage) : Ergebnis :=
  if !l.angebracht then .nein
  else
    let istSiegel := istNachhaltigkeitssiegelArt2q l.siegel
    let nichtZert := ergebnisNicht (erfuelltZertifizierungssystemArt2r l.zertifizierungssystem)
    let nichtStaat := if l.vonStaatlichenStellenFestgesetzt then Ergebnis.nein else Ergebnis.ja
    let grundlageFehlt :=
      match lesart with
      | .erwg7Konjunktiv => ergebnisUnd nichtZert nichtStaat
      | .wortlautDisjunktivOder => ergebnisOder nichtZert nichtStaat
    ergebnisUnd istSiegel grundlageFehlt

/-- Anhang I Nr. 4a (EmpCo): Allgemeine Umweltaussage (Art. 2 Buchst. p) ohne Nachweis einer
    anerkannten hervorragenden Umweltleistung (Art. 2 Buchst. s). -/
structure AnhangINr4aLage where
  aussage : UmweltaussageLageArt2
  nachweis : UmweltleistungsNachweisArt2s
  nachweisBeziehtSichAufAussage : Option Bool
deriving DecidableEq, Repr

/-- Anhang I Nr. 4a: Per-se-Verbot unbelegter allgemeiner Umweltaussagen. -/
def pruefeAnhangINr4a (l : AnhangINr4aLage) : Ergebnis :=
  let allg := istAllgemeineUmweltaussageArt2p l.aussage
  if !istAnerkannteHervorragendeUmweltleistungArt2s l.nachweis then allg
  else ergebnisUnd allg (optionBoolNichtZuErgebnis l.nachweisBeziehtSichAufAussage)

/-- Anhang I Nr. 4b (EmpCo): Umweltaussage zum gesamten Produkt oder zur gesamten
    Geschäftstätigkeit, obwohl sie sich nur auf einen bestimmten Aspekt bzw. eine bestimmte
    Aktivität bezieht. -/
structure AnhangINr4bLage where
  trifftUmweltaussage : Bool
  bezug : UmweltaussageBezug
  beziehtSichTatsaechlichNurAufTeilaspektOderEinzelaktivitaet : Option Bool
deriving DecidableEq, Repr

/-- Anhang I Nr. 4b: Gilt unmittelbar für Produkt- (Ware oder Dienstleistung) und
    Unternehmens-Umweltaussagen; für Produktkategorie- und Markenaussagen bleibt die unmittelbare
    Erfassung bei Teilaspektbezug auslegungsbedürftig (`.offen`). -/
def pruefeAnhangINr4b (l : AnhangINr4bLage) : Ergebnis :=
  if !l.trifftUmweltaussage then .nein
  else
    match l.bezug with
    | .produkt | .gesamteGeschaeftstaetigkeitGewerbetreibender =>
      optionBoolZuErgebnis l.beziehtSichTatsaechlichNurAufTeilaspektOderEinzelaktivitaet
    | .produktkategorie | .marke =>
      match l.beziehtSichTatsaechlichNurAufTeilaspektOderEinzelaktivitaet with
      | some false => .nein
      | some true | none => .offen

/-- Anhang I Nr. 4c (EmpCo): Aussage auf Grundlage der Kompensation von Treibhausgasemissionen,
    wonach **ein Produkt** (Ware oder Dienstleistung i. S. d. Art. 2 Buchst. c, ErwG 12
    RL (EU) 2024/825) neutrale, verringerte oder positive Treibhausgas-Auswirkungen hat.
    Beachte den engeren Wortlaut gegenüber Nr. 4b und Art. 2 Buchst. o: Nr. 4c nennt nur „ein
    Produkt“ (`.ja`), nicht die gesamte Geschäftstätigkeit des Gewerbetreibenden (`.nein`);
    Aussagen über eine Produktkategorie oder Marke bleiben unter Nr. 4c auslegungsbedürftig
    (`.offen`). -/
structure AnhangINr4cLage where
  trifftKompensationsbasierteTHGAussage : Bool
  bezug : UmweltaussageBezug
  behauptetNeutraleVerringerteOderPositiveTHGWirkung : Bool
deriving DecidableEq, Repr

/-- Anhang I Nr. 4c: Per-se-Verbot kompensationsbasierter Klimaneutralitätsaussagen für Produkte
    (Waren und Dienstleistungen); Produktkategorie und Marke ergeben `.offen`, Unternehmensebene
    ergibt `.nein`. -/
def pruefeAnhangINr4c (l : AnhangINr4cLage) : Ergebnis :=
  if !l.trifftKompensationsbasierteTHGAussage ||
     !l.behauptetNeutraleVerringerteOderPositiveTHGWirkung then
    .nein
  else match l.bezug with
    | .produkt => .ja
    | .produktkategorie => .offen
    | .marke => .offen
    | .gesamteGeschaeftstaetigkeitGewerbetreibender => .nein

/-- Anhang I Nr. 11a (Omnibus): Anzeige von Online-Suchergebnissen ohne eindeutige Offenlegung
    bezahlter Werbung oder spezieller Zahlungen für ein höheres Ranking.
    Im Unterschied zu Art. 7 Abs. 4a Satz 2 enthält Nr. 11a **keine** Bereichsausnahme für
    Online-Suchmaschinen nach VO (EU) 2019/1150. -/
structure AnhangINr11aLage where
  onlineSuchanfrageVerbraucher : Bool
  istOnlineSuchmaschineNachP2BArt2Nr6 : Bool
  bezahlteWerbungOderZahlungFuerHoeheresRanking : Bool
  eindeutigOffengelegt : Option Bool
deriving DecidableEq, Repr

/-- Anhang I Nr. 11a: Per-se-Verbot verdeckt bezahlter Suchrankings (inkl. Suchmaschinen). -/
def pruefeAnhangINr11a (l : AnhangINr11aLage) : Ergebnis :=
  if !l.onlineSuchanfrageVerbraucher || !l.bezahlteWerbungOderZahlungFuerHoeheresRanking then .nein
  else optionBoolNichtZuErgebnis l.eindeutigOffengelegt

/-- Anhang I Nr. 23f (EmpCo): Kommerzielle Kommunikation über eine Ware mit gezielt
    haltbarkeitsbegrenzendem Merkmal (geplante Obsoleszenz) — mit ausdrücklichem
    **Verfügbarkeitsvorbehalt** („obwohl dem Gewerbetreibenden Informationen … zur Verfügung
    stehen“). Nach **ErwG 19 RL (EU) 2024/825** genügt die objektive Verfügbarkeit der
    Informationen beim Gewerbetreibenden, unabhängig von seiner tatsächlichen subjektiven
    Kenntnisnahme. -/
structure AnhangINr23fLage where
  kommerzielleKommunikationUeberWare : Bool
  merkmalZurBegrenzungDerHaltbarkeitEingefuehrt : Option Bool
  informationenDemGewerbetreibendenVerfuegbar : Option Bool
deriving DecidableEq, Repr

/-- Anhang I Nr. 23f: Per-se-Verbot geplanter Obsoleszenz bei Verfügbarkeit der Informationen
    beim Gewerbetreibenden (Verfügbarkeitsvorbehalt, ErwG 19 RL (EU) 2024/825). -/
def pruefeAnhangINr23f (l : AnhangINr23fLage) : Ergebnis :=
  if !l.kommerzielleKommunikationUeberWare then .nein
  else
    ergebnisUnd
      (optionBoolZuErgebnis l.merkmalZurBegrenzungDerHaltbarkeitEingefuehrt)
      (optionBoolZuErgebnis l.informationenDemGewerbetreibendenVerfuegbar)

/-- Anhang I Nr. 23d, 23e, 23g, 23h, 23i und 23j (EmpCo — Softwareaktualisierungen, Haltbarkeit,
    Reparierbarkeit, Betriebsstoffe und Drittanbieter-Komponenten). -/
structure AnhangIObsoleszenzUebrigeLage where
  /-- Nr. 23d: Zurückhaltung von Infos über negative Auswirkungen einer Softwareaktualisierung. -/
  nr23d_negativeUpdateAuswirkungVerschwiegen : Option Bool
  /-- Nr. 23e: Darstellung einer bloßen Funktionsaktualisierung als notwendige Aktualisierung. -/
  nr23e_funktionsUpdateAlsNotwendigDargestellt : Option Bool
  /-- Nr. 23g: Falsche Behauptung einer bestimmten Haltbarkeit unter normalen Nutzungsbedingungen. -/
  nr23g_falscheHaltbarkeitsbehauptung : Option Bool
  /-- Nr. 23h: Präsentation einer nicht reparierbaren Ware als reparierbar. -/
  nr23h_alsReparierbarPraesentiertObwohlNicht : Option Bool
  /-- Nr. 23i: Veranlassen zu technisch nicht notwendigem verfrühtem Betriebsstoffersatz. -/
  nr23i_verfruehterBetriebsstoffErsatzVeranlasst : Option Bool
  /-- Nr. 23j: Zurückhaltung von Infos über Funktionsbeeinträchtigung bei Drittanbieter-
      Betriebsstoffen, -Ersatzteilen oder -Zubehör oder falsche Behauptung einer solchen. -/
  nr23j_drittanbieterBeeintraechtigungVerschwiegenOderFalschBehauptet : Option Bool
deriving DecidableEq, Repr

/-- Prüft die Obsoleszenz- und Digital-Tatbestände Nr. 23d, 23e, 23g–23j des Anhangs I. -/
def pruefeAnhangIObsoleszenzUebrige (o : AnhangIObsoleszenzUebrigeLage) : Ergebnis :=
  ergebnisOder (optionBoolZuErgebnis o.nr23d_negativeUpdateAuswirkungVerschwiegen) <|
  ergebnisOder (optionBoolZuErgebnis o.nr23e_funktionsUpdateAlsNotwendigDargestellt) <|
  ergebnisOder (optionBoolZuErgebnis o.nr23g_falscheHaltbarkeitsbehauptung) <|
  ergebnisOder (optionBoolZuErgebnis o.nr23h_alsReparierbarPraesentiertObwohlNicht) <|
  ergebnisOder (optionBoolZuErgebnis o.nr23i_verfruehterBetriebsstoffErsatzVeranlasst)
    (optionBoolZuErgebnis o.nr23j_drittanbieterBeeintraechtigungVerschwiegenOderFalschBehauptet)

/-- Weitere modellierte Schlüsselnummern des Anhangs I (Nr. 5, 10, 10a, 11, 23b, 23c, 28, 29). -/
structure AnhangISchluesselnummernLage where
  /-- Nr. 5: Lockangebot ohne Aufklärung über mangelnde Lieferfähigkeit. -/
  nr5_lockangebot : Option Bool
  /-- Nr. 10: Gesetzliche Verbraucherrechte als Angebotsbesonderheit präsentiert. -/
  nr10_gesetzlicheVerbraucherrechteAlsBesonderheit : Option Bool
  /-- Nr. 10a (EmpCo): Gesetzliche Produktkategorie-Anforderungen als Angebotsbesonderheit. -/
  nr10a_gesetzlicheProduktkategorieAnforderungAlsBesonderheit : Option Bool
  /-- Nr. 11: Bezahlte redaktionelle Verkaufsförderung ohne eindeutige Erkennbarkeit. -/
  nr11_alsInformationGetarnteBezahlteWerbung : Option Bool
  /-- Nr. 23b (Omnibus): Behauptung verifizierter Bewertungen ohne angemessene Prüfung. -/
  nr23b_unpruefteVerifizierungsbehauptung : Option Bool
  /-- Nr. 23c (Omnibus): Gefälschte Bewertungen oder falsche Darstellung in sozialen Medien. -/
  nr23c_gefaelschteBewertungen : Option Bool
  /-- Nr. 28: Direkte Kaufaufforderung an Kinder in Werbung. -/
  nr28_direkteKaufaufforderungAnKinder : Option Bool
  /-- Nr. 29: Zahlungs-, Rücksendungs- oder Verwahrungsaufforderung für unbestellte Waren
      (außer Ersatzlieferungen nach Art. 7 Abs. 3 RL 97/7/EG). -/
  nr29_unbestellteWarenAufforderung : Option Bool
deriving DecidableEq, Repr

/-- Prüft die Schlüsselnummern Nr. 5, 10, 10a, 11, 23b, 23c, 28 und 29 des Anhangs I. -/
def pruefeAnhangISchluesselnummern (s : AnhangISchluesselnummernLage) : Ergebnis :=
  ergebnisOder (optionBoolZuErgebnis s.nr5_lockangebot) <|
  ergebnisOder (optionBoolZuErgebnis s.nr10_gesetzlicheVerbraucherrechteAlsBesonderheit) <|
  ergebnisOder (optionBoolZuErgebnis s.nr10a_gesetzlicheProduktkategorieAnforderungAlsBesonderheit) <|
  ergebnisOder (optionBoolZuErgebnis s.nr11_alsInformationGetarnteBezahlteWerbung) <|
  ergebnisOder (optionBoolZuErgebnis s.nr23b_unpruefteVerifizierungsbehauptung) <|
  ergebnisOder (optionBoolZuErgebnis s.nr23c_gefaelschteBewertungen) <|
  ergebnisOder (optionBoolZuErgebnis s.nr28_direkteKaufaufforderungAnKinder)
    (optionBoolZuErgebnis s.nr29_unbestellteWarenAufforderung)

/-- Gesamtlage für sämtliche modellierten Tatbestände des Anhangs I. -/
structure AnhangIBlacklistGesamtLage where
  nr2a : AnhangINr2aLage
  nr4a : AnhangINr4aLage
  nr4b : AnhangINr4bLage
  nr4c : AnhangINr4cLage
  nr11a : AnhangINr11aLage
  nr23f : AnhangINr23fLage
  obsoleszenzUebrige : AnhangIObsoleszenzUebrigeLage
  schluesselnummern : AnhangISchluesselnummernLage
deriving DecidableEq, Repr

/-- Gesamtprüfung Anhang I (Stufe 1): Greift mindestens einer der modellierten Blacklist-Tatbestände? -/
def pruefeAnhangIBlacklistGesamt
    (lesartNr2a : LesartAnhangINr2a)
    (b : AnhangIBlacklistGesamtLage) : Ergebnis :=
  ergebnisOder (pruefeAnhangINr2a lesartNr2a b.nr2a) <|
  ergebnisOder (pruefeAnhangINr4a b.nr4a) <|
  ergebnisOder (pruefeAnhangINr4b b.nr4b) <|
  ergebnisOder (pruefeAnhangINr4c b.nr4c) <|
  ergebnisOder (pruefeAnhangINr11a b.nr11a) <|
  ergebnisOder (pruefeAnhangINr23f b.nr23f) <|
  ergebnisOder (pruefeAnhangIObsoleszenzUebrige b.obsoleszenzUebrige)
    (pruefeAnhangISchluesselnummern b.schluesselnummern)

/-- Gesamte Unlauterkeitsprüfung über alle drei Stufen des Art. 5 (Anhang I → Art. 6–9 →
    Generalklausel Art. 5 Abs. 2). -/
def pruefeGesamteUnlauterkeitUGP
    (lesartNr2a : LesartAnhangINr2a)
    (blacklist : AnhangIBlacklistGesamtLage)
    (art6Bis9 : Ergebnis)
    (generalklausel : GeneralklauselLageArt5Abs2) : Ergebnis :=
  pruefeUnlauterkeitDreistufigArt5
    ⟨pruefeAnhangIBlacklistGesamt lesartNr2a blacklist, art6Bis9, generalklausel⟩

/-! ## Grenzsätze und universelle Theoreme -/

theorem ergebnisOder_ja_left (b : Ergebnis) : ergebnisOder .ja b = .ja := by
  cases b <;> rfl

theorem ergebnisOder_ja_right (a : Ergebnis) : ergebnisOder a .ja = .ja := by
  cases a <;> rfl

theorem ergebnisUnd_nein_left (b : Ergebnis) : ergebnisUnd .nein b = .nein := by
  cases b <;> rfl

theorem ergebnisUnd_nein_right (a : Ergebnis) : ergebnisUnd a .nein = .nein := by
  cases a <;> rfl

/-- Beidseitige Grenzen zu Art. 6: irreführende Handlungen (Abs. 1 inkl. EmpCo Buchst. b),
    Dual Quality (Abs. 2 Buchst. c), EmpCo-Zukunfts-Umweltaussagen (Abs. 2 Buchst. d) und
    irrelevante Vorteile (Abs. 2 Buchst. e). -/
theorem art6_irrefuehrung_dual_quality_und_empco_grenzen :
    let zukVoll : ZukunftsUmweltaussageLageArt6Abs2d :=
      ⟨true, some true, some true, some true, some true, some true⟩
    -- Art. 6 Abs. 1 (inkl. ökologische/Zirkularitätsmerkmale in Buchst. b)
    istIrrefuehrendArt6Abs1 ⟨.wesentlicheMerkmaleInklOekologischSozialZirkularitaet, true, none, some true⟩ = .ja ∧
    istIrrefuehrendArt6Abs1 ⟨.wesentlicheMerkmaleInklOekologischSozialZirkularitaet, true, none, some false⟩ = .nein ∧
    istIrrefuehrendArt6Abs1 ⟨.preisPreisberechnungPreisvorteil, false, some true, some true⟩ = .ja ∧
    istIrrefuehrendArt6Abs1 ⟨.preisPreisberechnungPreisvorteil, false, none, some true⟩ = .offen ∧
    -- Art. 6 Abs. 2 Buchst. c: Dual Quality
    istDualQualityIrrefuehrendArt6Abs2c ⟨true, some true, some false, some true⟩ = .ja ∧
    istDualQualityIrrefuehrendArt6Abs2c ⟨true, some true, some true, some true⟩ = .nein ∧
    istDualQualityIrrefuehrendArt6Abs2c ⟨true, some true, none, some true⟩ = .offen ∧
    istDualQualityIrrefuehrendArt6Abs2c ⟨false, some true, some false, some true⟩ = .nein ∧
    -- Art. 6 Abs. 2 Buchst. d: Zukunfts-Umweltaussage (EmpCo)
    istZukunftsUmweltaussageIrrefuehrendArt6Abs2d zukVoll = .nein ∧
    istZukunftsUmweltaussageIrrefuehrendArt6Abs2d { zukVoll with regelmaessigePruefungUnabhaengigerExternerSachverstaendiger := some false } = .ja ∧
    istZukunftsUmweltaussageIrrefuehrendArt6Abs2d { zukVoll with erkenntnisseVerbrauchernZurVerfuegung := some false } = .ja ∧
    istZukunftsUmweltaussageIrrefuehrendArt6Abs2d { zukVoll with detaillierterRealistischerUmsetzungsplan := none } = .offen ∧
    istZukunftsUmweltaussageIrrefuehrendArt6Abs2d { zukVoll with regelmaessigePruefungUnabhaengigerExternerSachverstaendiger := some false, geschaeftlicheEntscheidungBeeinflusst := some false } = .nein ∧
    -- Art. 6 Abs. 2 Buchst. e: irrelevante Vorteile (EmpCo)
    istIrrelevanterVorteilIrrefuehrendArt6Abs2e ⟨true, some true, some true⟩ = .ja ∧
    istIrrelevanterVorteilIrrefuehrendArt6Abs2e ⟨true, some false, some true⟩ = .nein ∧
    istIrrelevanterVorteilIrrefuehrendArt6Abs2e ⟨true, none, some true⟩ = .offen := by
  decide

/-- Universeller Satz zu Art. 6 Abs. 2 Buchst. d (EmpCo): Fehlt bei einer Umweltaussage über die
    künftige Umweltleistung die regelmäßige Überprüfung durch einen unabhängigen externen
    Sachverständigen (`some false`), so ist die Aussage bei Entscheidungsrelevanz (`some true`)
    stets irreführend — selbst wenn ein detaillierter Umsetzungsplan und öffentliche
    Verpflichtungen vorliegen. -/
theorem art6_2_d_zukunftsaussage_ohne_externen_pruefer_irrefuehrend
    (verpfl plan erkenntnisse : Option Bool) :
    istZukunftsUmweltaussageIrrefuehrendArt6Abs2d
      ⟨true, verpfl, plan, some false, erkenntnisse, some true⟩ = .ja := by
  simp [istZukunftsUmweltaussageIrrefuehrendArt6Abs2d, zukunftsPlanVollstaendigArt6Abs2d,
        optionBoolZuErgebnis, ergebnisUnd_nein_left, ergebnisUnd_nein_right, ergebnisNicht]
  rfl

/-- Beidseitige Grenzen zu Art. 7: Aufforderung zum Kauf (Abs. 4 inkl. Online-Marktplatz
    Buchst. f), Ranking-Transparenz (Abs. 4a), Verbraucherbewertungen (Abs. 6),
    Umweltvergleichsdienste (Abs. 7) und verdeckter kommerzieller Zweck (Abs. 2). -/
theorem art7_unterlassung_ranking_bewertungen_vergleich_grenzen :
    let kaufOk : AufforderungZumKaufLageArt7Abs4 :=
      ⟨true, some false, true, true, true, false, true, true, true, true, some true⟩
    -- Art. 7 Abs. 4 (inkl. Online-Marktplatz Buchst. f und `Option Bool` für Umstände/Medienausgleich)
    istUnterlassungAufforderungArt7Abs4 kaufOk = .nein ∧
    istUnterlassungAufforderungArt7Abs4 { kaufOk with infoDrittanbieterGewerbetreibenderOderNicht_f := false } = .ja ∧
    istUnterlassungAufforderungArt7Abs4 { kaufOk with infoDrittanbieterGewerbetreibenderOderNicht_f := false, ausUmstaendenOderMedienausgleichGedeckt := some true } = .nein ∧
    istUnterlassungAufforderungArt7Abs4 { kaufOk with infoDrittanbieterGewerbetreibenderOderNicht_f := false, ausUmstaendenOderMedienausgleichGedeckt := none } = .offen ∧
    istUnterlassungAufforderungArt7Abs4 { kaufOk with infoGesamtpreisUndLieferkosten_c := false, geschaeftlicheEntscheidungBeeinflusst := none } = .offen ∧
    -- Art. 7 Abs. 4a: Ranking-Transparenz vs. P2B-Suchmaschinenausnahme
    istRankingUnterlassungArt7Abs4a ⟨true, false, some false, some true⟩ = .ja ∧
    istRankingUnterlassungArt7Abs4a ⟨true, false, some true, some true⟩ = .nein ∧
    istRankingUnterlassungArt7Abs4a ⟨true, true, some false, some true⟩ = .nein ∧
    istRankingUnterlassungArt7Abs4a ⟨true, false, none, some true⟩ = .offen ∧
    -- Art. 7 Abs. 6: Verbraucherbewertungen
    istBewertungsUnterlassungArt7Abs6 ⟨true, some false, some true⟩ = .ja ∧
    istBewertungsUnterlassungArt7Abs6 ⟨true, some true, some true⟩ = .nein ∧
    istBewertungsUnterlassungArt7Abs6 ⟨false, some false, some true⟩ = .nein ∧
    -- Art. 7 Abs. 7 (EmpCo): Umwelt-/Nachhaltigkeitsvergleichsdienste
    istVergleichsdienstUnterlassungArt7Abs7 ⟨true, true, true, true, some true⟩ = .nein ∧
    istVergleichsdienstUnterlassungArt7Abs7 ⟨true, false, true, true, some true⟩ = .ja ∧
    istVergleichsdienstUnterlassungArt7Abs7 ⟨true, true, true, false, some true⟩ = .ja ∧
    istVergleichsdienstUnterlassungArt7Abs7 ⟨false, false, false, false, some true⟩ = .nein ∧
    -- Art. 7 Abs. 2: verdeckter kommerzieller Zweck
    istVerdeckterKommerziellerZweckArt7Abs2 ⟨false, some false, some true⟩ = .ja ∧
    istVerdeckterKommerziellerZweckArt7Abs2 ⟨false, some true, some true⟩ = .nein ∧
    istVerdeckterKommerziellerZweckArt7Abs2 ⟨true, some false, some true⟩ = .nein := by
  decide

/-- Universeller Satz zur Suchmaschinen-Asymmetrie zwischen Art. 7 Abs. 4a Satz 2 und Anhang I
    Nr. 11a: Anbieter von Online-Suchmaschinen im Sinne des Art. 2 Nr. 6 VO (EU) 2019/1150 sind
    von der allgemeinen Ranking-Transparenzpflicht des Art. 7 Abs. 4a vollständig ausgenommen
    (`.nein`), unterliegen aber bei nicht eindeutig offengelegten bezahlten Ranking-Zahlungen
    uneingeschränkt dem Per-se-Verbot des Anhangs I Nr. 11a (`.ja`). -/
theorem art7_4a_vs_anhangI_11a_suchmaschinen_asymmetrie
    (paramInfo entscheidung : Option Bool) :
    istRankingUnterlassungArt7Abs4a ⟨true, true, paramInfo, entscheidung⟩ = .nein ∧
    pruefeAnhangINr11a ⟨true, true, true, some false⟩ = .ja := by
  simp [istRankingUnterlassungArt7Abs4a, rankingPflichtArt7Abs4aAnwendbar,
        pruefeAnhangINr11a, optionBoolNichtZuErgebnis]

/-- Beidseitige Grenzen zu Art. 8–9 (aggressive Geschäftspraktiken und Kriterienkatalog). -/
theorem art8_9_aggressive_praktiken_grenzen :
    let keinIndiz : KriterienArt9 := ⟨false, false, false, false, false⟩
    let wechselHindernis : KriterienArt9 := ⟨false, false, false, true, false⟩
    hatIndizArt9 keinIndiz = false ∧
    hatIndizArt9 wechselHindernis = true ∧
    istAggressivePraxisArt8 ⟨wechselHindernis, some true, some true, some true⟩ = .ja ∧
    istAggressivePraxisArt8 ⟨wechselHindernis, some false, some true, some true⟩ = .nein ∧
    istAggressivePraxisArt8 ⟨wechselHindernis, some true, some false, some true⟩ = .nein ∧
    istAggressivePraxisArt8 ⟨wechselHindernis, some true, some true, some false⟩ = .nein ∧
    istAggressivePraxisArt8 ⟨wechselHindernis, some true, none, some true⟩ = .offen := by
  decide

/-- Beidseitige Grenzen zu Anhang I (EmpCo Nr. 2a, 4a, 4b, 4c, 10a, 23d–23j und Schlüsselnummern
    Nr. 5, 10, 11, 11a, 23b, 23c, 28, 29). -/
theorem anhangI_empco_und_schluesselnummern_grenzen :
    let siegelFreiwillig : NachhaltigkeitssiegelLageArt2q := ⟨false, true, some true⟩
    let zertVoll : ZertifizierungssystemLageArt2r :=
      ⟨true, true, some true, some true, some true, some true⟩
    let zertUnvoll : ZertifizierungssystemLageArt2r :=
      ⟨true, true, some true, some true, some true, some false⟩
    let allgUmwelt : UmweltaussageLageArt2 := ⟨false, true, some true, false, some false⟩
    -- Nr. 2a: Nachhaltigkeitssiegel unter der ErwG-7-Lesart (`.erwg7Konjunktiv`)
    pruefeAnhangINr2a .erwg7Konjunktiv ⟨siegelFreiwillig, true, false, zertUnvoll⟩ = .ja ∧
    pruefeAnhangINr2a .erwg7Konjunktiv ⟨siegelFreiwillig, true, false, zertVoll⟩ = .nein ∧
    pruefeAnhangINr2a .erwg7Konjunktiv ⟨siegelFreiwillig, true, true, zertUnvoll⟩ = .nein ∧
    -- Nr. 4a: allgemeine Umweltaussage ohne anerkannte hervorragende Umweltleistung
    pruefeAnhangINr4a ⟨allgUmwelt, .eigenerOderSonstigerNachweis, some true⟩ = .ja ∧
    pruefeAnhangINr4a ⟨allgUmwelt, .euUmweltzeichenVO66_2010, some true⟩ = .nein ∧
    pruefeAnhangINr4a ⟨allgUmwelt, .euUmweltzeichenVO66_2010, some false⟩ = .ja ∧
    -- Nr. 4b: Gesamtaussage statt Teilaspekt (Produkt, Unternehmen, Kategorie, Marke)
    pruefeAnhangINr4b ⟨true, .produkt, some true⟩ = .ja ∧
    pruefeAnhangINr4b ⟨true, .gesamteGeschaeftstaetigkeitGewerbetreibender, some true⟩ = .ja ∧
    pruefeAnhangINr4b ⟨true, .produktkategorie, some true⟩ = .offen ∧
    pruefeAnhangINr4b ⟨true, .marke, some true⟩ = .offen ∧
    pruefeAnhangINr4b ⟨true, .produkt, some false⟩ = .nein ∧
    -- Nr. 4c: CO₂-Kompensations-Aussage (Produkt vs. Kategorie/Marke vs. Unternehmen)
    pruefeAnhangINr4c ⟨true, .produkt, true⟩ = .ja ∧
    pruefeAnhangINr4c ⟨true, .produktkategorie, true⟩ = .offen ∧
    pruefeAnhangINr4c ⟨true, .marke, true⟩ = .offen ∧
    pruefeAnhangINr4c ⟨true, .gesamteGeschaeftstaetigkeitGewerbetreibender, true⟩ = .nein ∧
    -- Nr. 23f: geplante Obsoleszenz mit Verfügbarkeitsvorbehalt (ErwG 19 RL (EU) 2024/825)
    pruefeAnhangINr23f ⟨true, some true, some true⟩ = .ja ∧
    pruefeAnhangINr23f ⟨true, some true, some false⟩ = .nein ∧
    pruefeAnhangINr23f ⟨true, some true, none⟩ = .offen ∧
    -- Nr. 23d, 23e, 23g–23j & Schlüsselnummern Nr. 5, 10a, 11, 28
    pruefeAnhangIObsoleszenzUebrige ⟨some true, some false, some false, some false, some false, some false⟩ = .ja ∧
    pruefeAnhangIObsoleszenzUebrige ⟨some false, some false, some false, some false, some false, some true⟩ = .ja ∧
    pruefeAnhangIObsoleszenzUebrige ⟨some false, some false, some false, some false, some false, some false⟩ = .nein ∧
    pruefeAnhangISchluesselnummern ⟨some false, some false, some true, some false, some false, some false, some false, some false⟩ = .ja ∧
    pruefeAnhangISchluesselnummern ⟨some false, some false, some false, some false, some false, some false, some true, some false⟩ = .ja ∧
    pruefeAnhangISchluesselnummern ⟨some false, some false, some false, some false, some false, some false, some false, some false⟩ = .nein := by
  decide

/-- Divergenzsatz zur syntaktischen „nicht … oder nicht …“-Mehrdeutigkeit in Anhang I Nr. 2a:
    Sowohl der deutsche („nicht auf einem Zertifizierungssystem beruht oder nicht von staatlichen
    Stellen festgesetzt wurde“) als auch der englische und französische Wortlaut verknüpfen die
    beiden Negationen mit „oder“:
    * Bei einem ordnungsgemäß zertifizierten privaten Siegel (nicht staatlich) **und** bei einem
      staatlich festgesetzten Siegel ohne privates Dritt-Zertifizierungssystem divergieren beide
      Lesarten diametral: `.erwg7Konjunktiv` (bestätigt durch ErwG 7 RL (EU) 2024/825) erlaubt
      beide (`.nein`), während `.wortlautDisjunktivOder` beide verbieten würde (`.ja`).
    * Fehlen beide Grundlagen, verbieten beide Lesarten das Siegel (`.ja`); liegen beide vor,
      erlauben beide Lesarten es (`.nein`). -/
theorem anhangI_2a_oder_mehrdeutigkeit_lesarten :
    let siegel : NachhaltigkeitssiegelLageArt2q := ⟨false, true, some true⟩
    let zertVoll : ZertifizierungssystemLageArt2r :=
      ⟨true, true, some true, some true, some true, some true⟩
    let zertFehlt : ZertifizierungssystemLageArt2r :=
      ⟨false, false, some false, some false, some false, some false⟩
    let privatZertifiziert : AnhangINr2aLage := ⟨siegel, true, false, zertVoll⟩
    let staatlichOhneDrittZert : AnhangINr2aLage := ⟨siegel, true, true, zertFehlt⟩
    let keinesVonBeiden : AnhangINr2aLage := ⟨siegel, true, false, zertFehlt⟩
    let beidesVorhanden : AnhangINr2aLage := ⟨siegel, true, true, zertVoll⟩
    -- Divergenz bei zertifiziertem privatem Siegel
    pruefeAnhangINr2a .erwg7Konjunktiv privatZertifiziert = .nein ∧
    pruefeAnhangINr2a .wortlautDisjunktivOder privatZertifiziert = .ja ∧
    -- Divergenz bei staatlich festgesetztem Siegel ohne Dritt-Zertifizierungssystem
    pruefeAnhangINr2a .erwg7Konjunktiv staatlichOhneDrittZert = .nein ∧
    pruefeAnhangINr2a .wortlautDisjunktivOder staatlichOhneDrittZert = .ja ∧
    -- Übereinstimmung an den Rändern (weder/noch → .ja; beides → .nein)
    pruefeAnhangINr2a .erwg7Konjunktiv keinesVonBeiden = .ja ∧
    pruefeAnhangINr2a .wortlautDisjunktivOder keinesVonBeiden = .ja ∧
    pruefeAnhangINr2a .erwg7Konjunktiv beidesVorhanden = .nein ∧
    pruefeAnhangINr2a .wortlautDisjunktivOder beidesVorhanden = .nein := by
  decide

/-- Universeller Satz zu Anhang I Nr. 2a i. V. m. Art. 2 Buchst. q und r: Wird ein freiwilliges
    Nachhaltigkeitssiegel angebracht, das nicht von staatlichen Stellen festgesetzt wurde und bei
    dem auch nur das vierte Zertifizierungskriterium (unabhängige objektive Drittüberwachung nach
    Art. 2 Buchst. r Ziff. iv) fehlt, ist die Praxis unter **beiden** Lesarten stets per se
    unlauter (`.ja`). -/
theorem anhangI_2a_ohne_zertifizierung_und_ohne_staat_stets_unlauter
    (lesart : LesartAnhangINr2a) (d o : Bool) (k1 k2 k3 : Option Bool) :
    pruefeAnhangINr2a lesart
      ⟨⟨false, true, some true⟩, true, false, ⟨d, o, k1, k2, k3, some false⟩⟩ = .ja := by
  cases lesart <;> cases d <;> cases o <;>
    simp [pruefeAnhangINr2a, istNachhaltigkeitssiegelArt2q, erfuelltZertifizierungssystemArt2r,
          optionBoolZuErgebnis, ergebnisUnd_nein_right, ergebnisNicht] <;>
    rfl

/-- Satz zur Produkt-vs.-Unternehmens-Lücke in Anhang I Nr. 4c (EmpCo) im Vergleich zu Art. 2
    Buchst. o und Anhang I Nr. 4b:
    * „Produkt“ umfasst nach Art. 2 Buchst. c i. V. m. ErwG 12 RL (EU) 2024/825 sowohl Waren als
      auch Dienstleistungen und fällt eindeutig unter Nr. 4c (`.ja`).
    * Die gesamte Geschäftstätigkeit des Gewerbetreibenden ist von Nr. 4b erfasst (`.ja`), von
      Nr. 4c dem engeren Wortlaut nach jedoch nicht (`.nein`).
    * Produktkategorie- und Markenaussagen (Art. 2 Buchst. o) bleiben unter Nr. 4c auslegungs-
      bedürftig (`.offen`). -/
theorem anhangI_4c_produkt_vs_unternehmen_kompensationsluecke :
    pruefeAnhangINr4c ⟨true, .produkt, true⟩ = .ja ∧
    pruefeAnhangINr4c ⟨true, .produktkategorie, true⟩ = .offen ∧
    pruefeAnhangINr4c ⟨true, .marke, true⟩ = .offen ∧
    pruefeAnhangINr4c ⟨true, .gesamteGeschaeftstaetigkeitGewerbetreibender, true⟩ = .nein ∧
    pruefeAnhangINr4b ⟨true, .produkt, some true⟩ = .ja ∧
    pruefeAnhangINr4b ⟨true, .gesamteGeschaeftstaetigkeitGewerbetreibender, some true⟩ = .ja := by
  decide

/-- Satz zum **Verfügbarkeitsvorbehalt** bei geplanter Obsoleszenz (Anhang I Nr. 23f, ErwG 19
    RL (EU) 2024/825):
    Selbst wenn feststeht, dass eine Ware ein zur Begrenzung ihrer Haltbarkeit eingeführtes
    Merkmal enthält (`some true`), löst kommerzielle Kommunikation über diese Ware das
    Per-se-Verbot des Anhangs I Nr. 23f genau dann aus, wenn dem Gewerbetreibenden Informationen
    über das Merkmal und seine Auswirkungen objektiv zur Verfügung stehen (`some true` → `.ja`,
    unabhängig von subjektiver Kenntnisnahme; `some false` → `.nein`; `none` → `.offen`). -/
theorem anhangI_23f_obsoleszenz_verfuegbarkeitsvorbehalt :
    pruefeAnhangINr23f ⟨true, some true, some true⟩ = .ja ∧
    pruefeAnhangINr23f ⟨true, some true, some false⟩ = .nein ∧
    pruefeAnhangINr23f ⟨true, some true, none⟩ = .offen := by
  decide

/-- Universeller Kernsatz zur Per-se-Wirkung des Anhangs I (Art. 5 Abs. 5 i. V. m. ErwG 17):
    Greift beispielsweise Anhang I Nr. 4c (kompensationsbasierte Klimaneutralitätsaussage für ein
    Produkt), so ist die Geschäftspraxis im Gesamtprüfungsmodell `pruefeGesamteUnlauterkeitUGP`
    unter allen Umständen unlauter (`.ja`) — selbst wenn im Einzelfall weder eine Irreführung oder
    Aggressivität nach Art. 6–9 (`.nein`) noch ein Verstoß gegen die berufliche Sorgfalt noch eine
    Spürbarkeit bzw. wesentliche Beeinflussung nach Art. 5 Abs. 2 vorliegt (`some false`). -/
theorem anhangI_blacklist_ohne_spuerbarkeitspruefung_gesamt
    (lesartNr2a : LesartAnhangINr2a)
    (b : AnhangIBlacklistGesamtLage)
    (h4c : pruefeAnhangINr4c b.nr4c = .ja)
    (art6Bis9 : Ergebnis)
    (gk : GeneralklauselLageArt5Abs2) :
    pruefeAnhangIBlacklistGesamt lesartNr2a b = .ja ∧
    pruefeGesamteUnlauterkeitUGP lesartNr2a b art6Bis9 gk = .ja := by
  have hBl : pruefeAnhangIBlacklistGesamt lesartNr2a b = .ja := by
    simp [pruefeAnhangIBlacklistGesamt, h4c, ergebnisOder_ja_left, ergebnisOder_ja_right]
  exact ⟨hBl, by simp [pruefeGesamteUnlauterkeitUGP, hBl, pruefeUnlauterkeitDreistufigArt5,
                       bestimmeUnlauterkeitsStufeArt5]⟩

end EuLawLean.UGP
