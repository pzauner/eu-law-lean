import EuLawLean.Geschaeftsgeheimnisse.BegriffUndSchranken

/-!
# Geschäftsgeheimnis-Richtlinie: Verfahren, Verjährung, Vertraulichkeitsclub, vorläufige und endgültige Abhilfen sowie Schadensersatz (Art. 6–16, 19 RL (EU) 2016/943)

Rechtsakt: Richtlinie (EU) 2016/943 des Europäischen Parlaments und des Rates vom 8. Juni 2016
über den Schutz vertraulichen Know-hows und vertraulicher Geschäftsinformationen
(Geschäftsgeheimnisse) vor rechtswidrigem Erwerb sowie rechtswidriger Nutzung und Offenlegung
(ABl. L 157 vom 15. 6. 2016, S. 1), CELEX `32016L0943`.

CELLAR- und Fassungsprüfung:
* Einzige deutsche Fassung ist die Amtsblatt-Erstfassung `32016L0943`; `02016L0943-20160615` und
  die Berichtigung `32016L0943R(01)` betreffen ausschließlich Slowakisch (`['SLK']`).
* **Prüftermin:** Kommissionsvorschlag COM(2026) 1186 vom 9. 12. 2026 (CELEX `52026PC1186`,
  Verfahren `2026/0388(COD)`): ergänzt Art. 2 um Nr. 5–7, benennt Kapitel IV um und fügt ein
  neues Kapitel V (Art. 16a–16f) für behördliche Verfahren bei Auslandsinvestitionen (mit eigenem
  Zwangsgeld in Art. 16e) ein; Art. 1, 3–5, 9 und 13–16 bleiben unberührt.

Sprach- und Systematikprüfung (DE vs. EN/FR auf CELLAR):
* **Art. 8 Abs. 2 (Verjährungshöchstfrist):** Einheitlich in DE („höchstens sechs Jahre“), EN
  („shall not exceed 6 years“) und FR („n'excède pas six ans“); Beginn, konkrete Dauer (z. B.
  3 Jahre im nationalen Recht), Unterbrechung und Aussetzung bleiben mitgliedstaatlich (Abs. 1).
* **Art. 9 Abs. 2 UAbs. 3 (Vertraulichkeitsclub):** Einheitlich in DE („mindestens eine natürliche
  Person jeder Partei und ihre jeweiligen Rechtsanwälte oder sonstigen Vertreter“), EN („at least,
  one natural person from each party and the respective lawyers or other representatives“) und FR
  („au moins, une personne physique pour chaque partie et l'avocat de chaque partie ou d'autres
  représentants“). Ein reines „Attorneys-Eyes-Only“-Verfahren (0 natürliche Personen einer Partei)
  unterschreitet diese Untergrenze; zugleich fehlt Art. 9 Abs. 2 im Obergrenzenkatalog des
  Art. 1 Abs. 1 UAbs. 2.
* **Art. 9 Abs. 4 (Veralteter Richtlinienverweis):** Verweist in allen Sprachfassungen weiterhin
  auf die durch die DSGVO aufgehobene Richtlinie 95/46/EG (rechtlich aufgefangen durch
  Art. 94 Abs. 2 VO (EU) 2016/679).
* **Art. 11 Abs. 3 Buchst. a (Aufhebungsfrist vorläufiger Maßnahmen):** Einheitlich in DE, EN und
  FR: gerichtlich bestimmte angemessene Frist (soweit nach nationalem Recht zulässig) oder
  gesetzliche Auffangfrist von `max (20 Arbeitstage) (31 Kalendertage)`.
* **Art. 13 Abs. 3 Buchst. a vs. Art. 4 Abs. 4 und ErwG 29 (Zeitpunkt-Paradoxon):** In DE („Zum
  Zeitpunkt der Nutzung oder Offenlegung“), EN („at the time of use or disclosure“) und FR („au
  moment de l'utilisation ou de la divulgation“) knüpft Art. 13 Abs. 3 Buchst. a an fehlende
  Kenntnis bzw. fehlendes Kennenmüssen *zum Zeitpunkt der Nutzung oder Offenlegung* an. Wer zu
  diesem Zeitpunkt aber weder wusste noch hätte wissen müssen, handelte nach Art. 4 Abs. 4 gar
  nicht rechtswidrig (sodass Art. 12 nicht eingreift); wer dagegen erst später (z. B. durch
  Mitteilung des Inhabers nach ErwG 29) Kenntnis erlangt, weiß bei *künftiger* Weiternutzung
  positiv Bescheid. Dieses Spannungsverhältnis wird als genuine `LesartArt13Abs3aZeitpunkt`
  modelliert. (Sprachfassungsbefund zu ErwG 6: Die Formulierung „bei der erstmaligen Nutzung“
  steht nur in der deutschen Fassung; EN sagt „at the time of use“ und FR „lors de son
  utilisation“, weshalb die teleologische Lesart primär auf ErwG 29 gestützt wird.)
* **Art. 16 UAbs. 2 (Zwangsgelder):** Wiederholt zu zahlende Zwangsgelder sind zwingend für die
  Nichtbefolgung von Maßnahmen nach Art. 10 und Art. 12 vorzusehen, nicht dagegen ausdrücklich
  für Art. 9 (der nur in UAbs. 1 für allgemeine Sanktionen genannt ist).

Modelliert:
* **Art. 6–7:** Allgemeine Verfahrensanforderungen (fair, gerecht, nicht unnötig kompliziert oder
  kostspielig, wirksam und abschreckend), Verhältnismäßigkeit und Missbrauchsmaßnahmen bei
  offensichtlich unbegründeten, missbräuchlichen oder unredlichen Klagen (Art. 7 Abs. 2).
* **Art. 8:** Verjährungsfrist mit harter 6-Jahres-Obergrenze (`≤ 6` vs. `7`) und ehrlichem
  `.offen` für mitgliedstaatliche Regeln zu Beginn, kürzerer Dauer, Unterbrechung und Aussetzung.
* **Art. 9:** Nachwirkende Geheimhaltungspflicht mit Beendigungsgründen (Abs. 1 UAbs. 2),
  Vertraulichkeitsclub mit exakter Untergrenze `≥ 1` natürliche Person je Partei plus
  Rechtsanwälte/Vertreter (Abs. 2 UAbs. 3) sowie Verhältnismäßigkeitsabwägung (Abs. 3).
* **Art. 10–11:** Vorläufige und vorbeugende Maßnahmen, Sicherheitsleistungs-Alternative für die
  Nutzung bei striktem Verbot der Offenlegung gegen Sicherheit (Art. 10 Abs. 2 Satz 2),
  Beweis- und Verhältnismäßigkeitsprüfung (Art. 11 Abs. 1–2), Aufhebung bei Fristversäumnis
  (`max (20 Arbeitstage) (31 Kalendertage)`) oder Wegfall der Geheimniseigenschaft (Art. 11 Abs. 3)
  sowie Schadensersatz des Antragsgegners oder geschädigter Dritter (Art. 11 Abs. 5).
* **Art. 12–16, 19:** Endgültige gerichtliche Anordnungen und Abhilfemaßnahmen (Art. 12),
  Aufhebung bei nachträglichem Wegfall des Geheimnisses (Art. 13 Abs. 2), alternative Abfindung
  mit Lizenzgebühren-Obergrenze und `LesartArt13Abs3aZeitpunkt` (Art. 13 Abs. 3), Schadensersatz
  nach tatsächlichem Schaden oder Lizenzanalogie-Pauschalbetrag samt fakultativer Begrenzung der
  Arbeitnehmerhaftung bei fehlendem Vorsatz (Art. 14), Urteilsveröffentlichung unter Wahrung von
  Art. 9 und Persönlichkeitsschutz natürlicher Personen (Art. 15), Sanktionen und Zwangsgelder
  (Art. 16) sowie Umsetzungsfrist 9. Juni 2018 (`20180609`, Art. 19 Abs. 1).

Lesarten:
* `LesartArt13Abs3aZeitpunkt` zu Art. 13 Abs. 3 Buchst. a i. V. m. Art. 4 Abs. 4 und ErwG 29:
  - `.wortlautNutzungOderOffenlegung`: Strenger Wortlaut (Gutgläubigkeit gerade im Zeitpunkt der
    zu untersagenden Nutzung oder Offenlegung).
  - `.teleologischErwG29UrspruenglicherErwerb`: Teleologische Lesart primär im Licht von ErwG 29
    (Gutgläubigkeit beim ursprünglichen Erwerb vor späterer Kenntniserlangung, sodass die Abfindung
    für die künftige Weiternutzung eröffnet bleibt; der in ErwG 6 enthaltene Zusatz „bei der
    erstmaligen Nutzung“ findet sich nur im Deutschen, während EN „at the time of use“ und FR
    „lors de son utilisation“ lauten).

Nicht modelliert:
* Nationales Zivilprozessrecht, konkrete Beweislastverteilung im Detail, Ausgestaltung getrennter
  Verfahren nach Art. 7 Abs. 2 UAbs. 2 und Art. 11 Abs. 5 UAbs. 2 sowie Korrespondenzstellen und
  Berichtspflichten (Art. 17–18).
* Konkrete Berechnung des tatsächlichen Schadens oder immateriellen Schadens sowie richterliche
  Abwägungsentscheidungen nach Art. 11 Abs. 2, Art. 13 Abs. 1 und Art. 15 Abs. 3: diese werden
  als `Option Bool` übergeben und liefern bei `none` ehrlich `Ergebnis.offen`.
* **ErwG 29 Satz 4:** Ausschluss der Gestattung einer rechtswidrigen Weiternutzung gegen
  Abfindung, wenn diese einen Verstoß gegen andere Rechtsvorschriften darstellt oder zu einer
  Gefahr für die Verbraucher wird.
* **Reichweite der Lizenzgebühren-Obergrenze in Art. 13 Abs. 3 UAbs. 2:** Nach dem Normtext gilt
  die Obergrenze ausdrücklich nur, wenn die Abfindung anstelle von Maßnahmen nach Art. 12 Abs. 1
  Buchst. a und b angeordnet wird (nicht bei Ersetzung von Abhilfemaßnahmen nach Art. 12 Abs. 1
  Buchst. c und d; das Modell bildet dies über `ersetztMassnahmeArt12Abs1ab` normtextgetreu ab,
  während das Verhältnis zum allgemeineren Wortlaut von ErwG 29 Satz 3 außerhalb des Modells bleibt).
-/

namespace EuLawLean.Geschaeftsgeheimnisse

open EuLawLean

/-! ## Wörtliche Zitate (`32016L0943`) -/

def erwg21_verhaeltnismaessigkeit : Zitat := zitat "32016L0943" "ErwG 21"
  "Auch sollte sichergestellt sein, dass die zuständigen Gerichte über das Ermessen verfügen, die \
  Interessen der an einem Rechtsstreit beteiligten Parteien und die Interessen Dritter, \
  gegebenenfalls auch der Verbraucher, gegeneinander abzuwägen."

def erwg22_missbrauch : Zitat := zitat "32016L0943" "ErwG 22"
  "Daher ist es wichtig, dass den Gerichten die Befugnis erteilt wird, angemessene Maßnahmen \
  gegenüber Antragstellern zu treffen, die missbräuchlich oder unredlich handeln und \
  offensichtlich unbegründete Anträge stellen"

def erwg23_verjaehrung : Zitat := zitat "32016L0943" "ErwG 23"
  "In den nationalen Rechtsvorschriften sollte zudem klar und unmissverständlich festgelegt \
  werden, wann dieser Zeitraum beginnen und unter welchen Umständen er unterbrochen oder \
  ausgesetzt werden soll."

def erwg25_vertraulichkeitsclub : Zitat := zitat "32016L0943" "ErwG 25"
  "Der beschränkte Personenkreis sollte daher aus mindestens einer natürlichen Person jeder Partei \
  sowie den jeweiligen Rechtsanwälten der Parteien und gegebenenfalls sonstigen Vertretern \
  bestehen, die nach dem nationalen Recht ausreichend qualifiziert sind, um eine Partei in einem \
  unter diese Richtlinie fallenden Gerichtsverfahren zu verteidigen, zu vertreten oder ihre \
  Interessen wahrzunehmen"

def erwg29_gutglaeubigerDritter : Zitat := zitat "32016L0943" "ErwG 29"
  "Eine Person könnte ein Geschäftsgeheimnis ursprünglich in gutem Glauben erworben haben, aber \
  erst zu einem späteren Zeitpunkt — zum Beispiel aufgrund einer entsprechenden Mitteilung des \
  ursprünglichen Inhabers des Geschäftsgeheimnisses — erfahren, dass ihre Kenntnis des \
  betreffenden Geschäftsgeheimnisses auf Quellen zurückgeht, die dieses Geschäftsgeheimnis auf \
  unrechtmäßige Weise genutzt oder offengelegt haben."

def erwg30_schadensersatz : Zitat := zitat "32016L0943" "ErwG 30"
  "Bezweckt wird mit dieser alternativen Methode nicht die Einführung einer Verpflichtung zu \
  einem als Strafe angelegten Schadensersatz, sondern die Gewährleistung einer Entschädigung für \
  den Inhaber des Geschäftsgeheimnisses auf objektiver Grundlage"

def erwg35_datenschutz95_46 : Zitat := zitat "32016L0943" "ErwG 35"
  "Für die im Rahmen dieser Richtlinie unter Aufsicht der zuständigen Behörden der Mitgliedstaaten \
  und insbesondere der von ihnen bezeichneten unabhängigen öffentlichen Stellen durchgeführte \
  Verarbeitung personenbezogener Daten gilt die Richtlinie 95/46/EG des Europäischen Parlaments \
  und des Rates (10)."

def art6_allgemein : Zitat := zitat "32016L0943" "Art. 6 Abs. 1–2"
  "Die Mitgliedstaaten sehen die Maßnahmen, Verfahren und Rechtsbehelfe vor, die erforderlich \
  sind, um einen zivilrechtlichen Schutz vor rechtswidrigem Erwerb sowie rechtswidriger Nutzung \
  und Offenlegung von Geschäftsgeheimnissen zu gewährleisten. (2) Die in Absatz 1 genannten \
  Maßnahmen, Verfahren und Rechtsbehelfe: a) müssen fair und gerecht sein; b) dürfen nicht unnötig \
  kompliziert oder kostspielig sein und keine unangemessenen Fristen oder ungerechtfertigten \
  Verzögerungen mit sich bringen und c) sie müssen wirksam und abschreckend sein."

def art7_1 : Zitat := zitat "32016L0943" "Art. 7 Abs. 1"
  "Die in dieser Richtlinie vorgesehenen Maßnahmen, Verfahren und Rechtsbehelfe sind in einer Art \
  und Weise anzuwenden, die a) verhältnismäßig ist, b) die Errichtung von Schranken für den \
  rechtmäßigen Handel im Binnenmarkt vermeidet und c) Gewähr gegen ihren Missbrauch bietet."

def art7_2 : Zitat := zitat "32016L0943" "Art. 7 Abs. 2"
  "Die Mitgliedstaaten stellen sicher, dass die zuständigen Gerichte — auf Antrag des \
  Antragsgegners — im nationalen Recht vorgesehene angemessene Maßnahmen anwenden können, falls \
  eine Klage wegen rechtswidrigen Erwerbs oder rechtswidriger Nutzung oder Offenlegung eines \
  Geschäftsgeheimnisses offensichtlich unbegründet ist und der Antragsteller das Gerichtsverfahren \
  missbräuchlich oder in unredlicher Absicht eingeleitet hat."

def art8_verjaehrung : Zitat := zitat "32016L0943" "Art. 8 Abs. 1–2"
  "Die Mitgliedstaaten legen gemäß diesem Artikel Vorschriften über die Verjährungsfristen für \
  materielle Ansprüche und Klagen auf Anwendung der in dieser Richtlinie vorgesehenen Maßnahmen, \
  Verfahren und Rechtsbehelfe fest. Die in Unterabsatz 1 genannten Vorschriften legen fest, wann \
  die Verjährungsfrist beginnt, wie lang sie dauert und unter welchen Umständen sie unterbrochen \
  oder ausgesetzt wird. (2) Die Verjährungsfrist beträgt höchstens sechs Jahre."

def art9_1_uabs2 : Zitat := zitat "32016L0943" "Art. 9 Abs. 1 UAbs. 2"
  "Die in Unterabsatz 1 genannte Verpflichtung besteht auch nach Abschluss des Gerichtsverfahrens \
  weiter fort. Die Verpflichtung endet jedoch, wenn eine der folgenden Situationen eintritt: a) Im \
  Rahmen einer rechtskräftigen Entscheidung wird festgestellt, dass das angebliche \
  Geschäftsgeheimnis nicht die in Artikel 2 Nummer 1 genannten Kriterien erfüllt, oder b) im Laufe \
  der Zeit werden die in Frage stehenden Informationen für Personen in den Kreisen, die \
  üblicherweise mit der betreffenden Art von Informationen umgehen, allgemein bekannt oder ohne \
  weiteres zugänglich."

def art9_2_uabs3 : Zitat := zitat "32016L0943" "Art. 9 Abs. 2 UAbs. 3"
  "Die Anzahl der Personen nach Unterabsatz 2 Buchstaben a und b darf nicht größer sein, als zur \
  Wahrung des Rechts der Verfahrensparteien auf einen wirksamen Rechtsbehelf und ein faires \
  Verfahren erforderlich ist, und muss mindestens eine natürliche Person jeder Partei und ihre \
  jeweiligen Rechtsanwälte oder sonstigen Vertreter dieser Gerichtsverfahrensparteien umfassen."

def art9_3 : Zitat := zitat "32016L0943" "Art. 9 Abs. 3"
  "Bei der Entscheidung über die Maßnahmen gemäß Absatz 2 und der Beurteilung ihrer \
  Verhältnismäßigkeit berücksichtigen die zuständigen Gerichte die Notwendigkeit, das Recht auf \
  einen wirksamen Rechtsbehelf und ein faires Verfahren zu gewährleisten, die legitimen Interessen \
  der Parteien und gegebenenfalls etwaiger Dritter sowie den möglichen Schaden, der einer der \
  Parteien und gegebenenfalls etwaigen Dritten durch die Gewährung oder Ablehnung dieser Maßnahmen \
  entstehen kann."

def art9_4 : Zitat := zitat "32016L0943" "Art. 9 Abs. 4"
  "Jede Verarbeitung personenbezogener Daten gemäß den Absätzen 1, 2 oder 3 erfolgt gemäß der \
  Richtlinie 95/46/EG."

def art10_1_2 : Zitat := zitat "32016L0943" "Art. 10 Abs. 1–2"
  "Die Mitgliedstaaten stellen sicher, dass die zuständigen Gerichte auf Antrag des Inhabers des \
  Geschäftsgeheimnisses eine der folgenden vorläufigen und vorbeugenden Maßnahmen gegen den \
  angeblichen Rechtsverletzer anordnen können: a) vorläufige Einstellung oder gegebenenfalls \
  vorläufiges Verbot der Nutzung oder Offenlegung des Geschäftsgeheimnisses; b) Verbot des \
  Herstellens, Anbietens, Vermarktens oder der Nutzung rechtsverletzender Produkte oder der \
  Einfuhr, Ausfuhr oder Lagerung rechtsverletzender Produkte für diese Zwecke; c) Beschlagnahme \
  oder Herausgabe der mutmaßlich rechtsverletzenden Produkte, einschließlich eingeführter \
  Produkte, um deren Inverkehrbringen oder ihren Umlauf im Markt zu verhindern. (2) Die \
  Mitgliedstaaten stellen sicher, dass die Gerichte als Alternative zu den in Absatz 1 genannten \
  Maßnahmen die Fortsetzung der angeblich rechtswidrigen Nutzung eines Geschäftsgeheimnisses an \
  die Stellung einer oder mehrerer Sicherheiten knüpfen können, die die Entschädigung des Inhabers \
  des Geschäftsgeheimnisses sicherstellen sollen. Die Offenlegung eines Geschäftsgeheimnisses gegen \
  die Stellung von Sicherheiten darf nicht erlaubt werden."

def art11_1 : Zitat := zitat "32016L0943" "Art. 11 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass die zuständigen Gerichte im Zusammenhang mit den in \
  Artikel 10 genannten Maßnahmen befugt sind, dem Antragsteller aufzuerlegen, alle vernünftigerweise \
  verfügbaren Beweise vorzulegen, um sich mit ausreichender Sicherheit davon überzeugen zu können, \
  dass a) tatsächlich ein Geschäftsgeheimnis vorliegt, b) der Antragsteller der Inhaber dieses \
  Geschäftsgeheimnisses ist und c) das Geschäftsgeheimnis auf rechtswidrige Weise erworben wurde, \
  auf rechtswidrige Weise genutzt oder offengelegt wird oder ein rechtswidriger Erwerb oder eine \
  rechtswidrige Nutzung oder Offenlegung des Geschäftsgeheimnisses droht."

def art11_3 : Zitat := zitat "32016L0943" "Art. 11 Abs. 3"
  "Die Mitgliedstaaten stellen sicher, dass die in Artikel 10 genannten Maßnahmen auf Antrag des \
  Antragsgegners aufgehoben oder auf andere Weise außer Kraft gesetzt werden, wenn a) der \
  Antragsteller nicht innerhalb einer angemessenen Frist, die entweder von dem die Maßnahmen \
  anordnenden Gericht festgelegt wird, sofern dies nach dem Recht des Mitgliedstaats zulässig ist, \
  oder, wenn es nicht zu einer solchen Festlegung kommt, 20 Arbeitstage oder 31 Kalendertage, \
  wobei der längere der beiden Zeiträume gilt, nicht überschreitet, bei dem zuständigen Gericht \
  das Verfahren einleitet, das zu einer Sachentscheidung führt oder b) die in Frage stehenden \
  Informationen aus Gründen, die dem Antragsgegner nicht zuzurechnen sind, nicht mehr die in \
  Artikel 2 Nummer 1 genannten Kriterien erfüllen."

def art11_5 : Zitat := zitat "32016L0943" "Art. 11 Abs. 5"
  "Werden die in Artikel 10 genannten Maßnahmen auf der Grundlage von Absatz 3 Buchstabe a des \
  vorliegenden Artikels aufgehoben oder werden sie aufgrund einer Handlung oder Unterlassung des \
  Antragstellers hinfällig, oder wird in der Folge festgestellt, dass kein rechtswidriger Erwerb \
  oder keine rechtswidrige Nutzung oder Offenlegung des Geschäftsgeheimnisses vorlag und auch \
  nicht drohte, so sind die zuständigen Gerichte befugt, auf Antrag des Antragsgegners oder eines \
  geschädigten Dritten anzuordnen, dass der Antragsteller dem Antragsgegner oder dem geschädigten \
  Dritten angemessenen Ersatz für den durch diese Maßnahmen entstandenen Schaden zu leisten hat."

def art12_1_2 : Zitat := zitat "32016L0943" "Art. 12 Abs. 1–2"
  "Die Mitgliedstaaten stellen sicher, dass die zuständigen Gerichte in dem Fall, dass in einer \
  gerichtlichen Sachentscheidung ein rechtswidriger Erwerb, eine rechtswidrige Nutzung oder eine \
  rechtswidrige Offenlegung festgestellt wird, auf Antrag des Antragstellers eine oder mehrere der \
  folgenden Maßnahmen gegen den Rechtsverletzer erlassen können: a) Einstellung oder gegebenenfalls \
  Verbot der Nutzung oder Offenlegung des Geschäftsgeheimnisses; b) Verbot des Herstellens, \
  Anbietens, Vermarktens oder der Nutzung rechtsverletzender Produkte oder der Einfuhr, Ausfuhr \
  oder Lagerung rechtsverletzender Produkte für diese Zwecke; c) geeignete Abhilfemaßnahmen \
  hinsichtlich der rechtsverletzenden Produkte; d) die Vernichtung der Gesamtheit oder eines Teils \
  der Dokumente, Gegenstände, Materialien, Stoffe oder elektronischen Dateien, die das \
  Geschäftsgeheimnis enthalten oder verkörpern oder gegebenenfalls die Herausgabe der Gesamtheit \
  oder eines Teils dieser Dokumente, Gegenstände, Materialien, Stoffe oder elektronischen Dateien \
  an den Antragsteller. (2) Zu den in Absatz 1 Buchstabe c genannten Abhilfemaßnahmen zählen a) der \
  Rückruf der rechtsverletzenden Produkte vom Markt; b) die Beseitigung der rechtsverletzenden \
  Qualität der rechtsverletzenden Produkte; c) die Vernichtung der rechtsverletzenden Produkte oder \
  gegebenenfalls ihre Marktrücknahme unter der Voraussetzung, dass der Schutz des in Frage \
  stehenden Geschäftsgeheimnisses durch diese Marktrücknahme nicht beeinträchtigt wird."

def art12_4 : Zitat := zitat "32016L0943" "Art. 12 Abs. 4"
  "Die zuständigen Gerichte ordnen an, dass die in Absatz 1 Buchstaben c und d genannten Maßnahmen \
  auf Kosten des Rechtsverletzers durchgeführt werden, es sei denn, es liegen besondere Gründe dafür \
  vor, hiervon abzusehen."

def art13_2 : Zitat := zitat "32016L0943" "Art. 13 Abs. 2"
  "Die Mitgliedstaaten stellen sicher, dass die in Artikel 12 Absatz 1 Buchstaben a und b genannten \
  Maßnahmen auf Antrag des Antragsgegners zurückgenommen oder ihre Wirkung auf andere Weise \
  entfällt, wenn die fraglichen Informationen aus Gründen, die der Antragsgegner weder unmittelbar \
  noch mittelbar zu vertreten hat, nicht mehr die in Artikel 2 Nummer 1 genannten Voraussetzungen \
  erfüllen."

def art13_3 : Zitat := zitat "32016L0943" "Art. 13 Abs. 3"
  "Die Mitgliedstaaten sorgen dafür, dass die zuständigen Gerichte auf Antrag der Person, der die \
  in Artikel 12 vorgesehenen Maßnahmen auferlegt werden können, anordnen können, dass anstelle der \
  Anwendung dieser Maßnahmen eine Abfindung an den Geschädigten zu zahlen ist, sofern alle \
  folgenden Bedingungen erfüllt sind: a) Zum Zeitpunkt der Nutzung oder Offenlegung wusste die \
  betreffende Person nicht und hätte unter den gegebenen Umständen nicht wissen müssen, dass sie \
  über eine andere Person in den Besitz des Geschäftsgeheimnisses gelangt ist, die dieses \
  Geschäftsgeheimnis rechtswidrig genutzt oder offengelegt hat; b) bei Durchführung der \
  betreffenden Maßnahmen würde der betreffenden Person ein unverhältnismäßig großer Schaden \
  entstehen und c) die Zahlung einer Abfindung an die geschädigte Partei erscheint als angemessene \
  Entschädigung. Wird anstelle einer Maßnahme gemäß Artikel 12 Absatz 1 Buchstaben a und b ein \
  finanzieller Ausgleich angeordnet, so darf dieser nicht die Höhe der Lizenzgebühren übersteigen, \
  die zu zahlen gewesen wären, wenn die betreffende Person um die Genehmigung ersucht hätte, das in \
  Frage stehende Geschäftsgeheimnis für den Zeitraum zu nutzen, für den die Nutzung des \
  Geschäftsgeheimnisses hätte untersagt werden können."

def art14_1_2 : Zitat := zitat "32016L0943" "Art. 14 Abs. 1–2"
  "Die Mitgliedstaaten stellen sicher, dass die zuständigen Gerichte auf Antrag des Geschädigten \
  anordnen, dass ein Rechtsverletzer, der wusste oder hätte wissen müssen, dass er einen \
  rechtswidrigen Erwerb oder eine rechtswidrige Nutzung oder Offenlegung eines Geschäftsgeheimnisses \
  vornahm, dem Inhaber des Geschäftsgeheimnisses einen Schadensersatz leistet, der dem infolge des \
  rechtswidrigen Erwerbs oder der rechtswidrigen Offenlegung oder Nutzung tatsächlich erlittenen \
  Schaden angemessen ist. Die Mitgliedstaaten können die Haftung von Arbeitnehmern für Schäden \
  begrenzen, die ihren Arbeitgebern durch den rechtswidrigen Erwerb oder die rechtswidrige Nutzung \
  oder Offenlegung eines Geschäftsgeheimnisses entstanden sind, sofern sie nicht vorsätzlich \
  handeln. (2) Bei der Festsetzung der Höhe des Schadensersatzes gemäß Absatz 1 berücksichtigen \
  die zuständigen Gerichte alle relevanten Faktoren, wie negative wirtschaftliche Folgen, \
  einschließlich entgangener Gewinne des Geschädigten, etwaige durch den Rechtsverletzer erzielte \
  unlautere Gewinne und gegebenenfalls andere als wirtschaftliche Faktoren wie den immateriellen \
  Schaden, der dem Inhaber des Geschäftsgeheimnisses durch den rechtswidrigen Erwerb oder die \
  rechtswidrige Nutzung oder Offenlegung des Geschäftsgeheimnisses entstanden ist. Alternativ \
  können die zuständigen Gerichte in geeigneten Fällen den Schadensersatz jedoch als Pauschalbetrag \
  festsetzen, und zwar auf der Grundlage von Faktoren wie mindestens dem Betrag der Lizenzgebühren, \
  die der Rechtsverletzer hätte entrichten müssen, wenn er die Genehmigung zur Nutzung des \
  betreffenden Geschäftsgeheimnisses eingeholt hätte."

def art15_1_bis_3 : Zitat := zitat "32016L0943" "Art. 15 Abs. 1–3"
  "Die Mitgliedstaaten stellen sicher, dass die zuständigen Gerichte bei Verfahren wegen des \
  rechtswidrigen Erwerbs oder der rechtswidrigen Nutzung oder Offenlegung von Geschäftsgeheimnissen \
  auf Antrag des Antragstellers und auf Kosten des Rechtsverletzers geeignete Maßnahmen zur \
  Verbreitung von Informationen über die betreffende Entscheidung, einschließlich der vollständigen \
  oder teilweisen Veröffentlichung, anordnen können. (2) Bei jeder Maßnahme gemäß Absatz 1 des \
  vorliegenden Artikels wird die Vertraulichkeit von Geschäftsgeheimnissen gemäß Artikel 9 \
  gewährleistet. (3) Bei der Entscheidung darüber, ob eine Maßnahme gemäß Absatz 1 angeordnet wird, \
  und bei der Bewertung ihrer Verhältnismäßigkeit berücksichtigen die zuständigen Gerichte \
  gegebenenfalls den Wert des Geschäftsgeheimnisses, das Verhalten des Rechtsverletzers bei Erwerb, \
  Nutzung oder Offenlegung des Geschäftsgeheimnisses, die Folgen der rechtswidrigen Nutzung oder \
  Offenlegung des Geschäftsgeheimnisses und die Wahrscheinlichkeit einer weiteren rechtwidrigen \
  Nutzung oder Offenlegung des Geschäftsgeheimnisses durch den Rechtsverletzer."

def art16_sanktionen : Zitat := zitat "32016L0943" "Art. 16"
  "Die Mitgliedstaaten stellen sicher, dass die zuständigen Gerichte allen Personen, die es \
  versäumen oder ablehnen, einer der gemäß den Artikeln 9, 10 und 12 erlassenen Maßnahme \
  nachzukommen, Sanktionen auferlegen können. Im Rahmen der Sanktionen wird unter anderem die \
  Möglichkeit vorgesehen, im Falle einer Nichtbefolgung einer der gemäß den Artikeln 10 und 12 \
  erlassenen Maßnahme wiederholt zu zahlende Zwangsgelder zu verhängen. Die Sanktionen müssen \
  wirksam, verhältnismäßig und abschreckend sein."

def art19_1_umsetzung : Zitat := zitat "32016L0943" "Art. 19 Abs. 1"
  "Die Mitgliedstaaten setzen die Rechts- und Verwaltungsvorschriften in Kraft, die erforderlich \
  sind, um dieser Richtlinie bis zum 9. Juni 2018 nachzukommen."

/-! ## Art. 6–7: Allgemeine Verfahrensgarantien und Missbrauchsmaßnahmen -/

/-- Prüfung der allgemeinen Anforderungen an nationale Verfahren und Rechtsbehelfe (Art. 6 Abs. 2
    und Art. 7 Abs. 1). -/
structure VerfahrensGarantienArt6Und7 where
  fairUndGerecht : Option Bool
  nichtUnnoetigKompliziertOderKostspielig : Option Bool
  keineUnangemessenenFristenOderVerzoegerungen : Option Bool
  wirksamUndAbschreckend : Option Bool
  verhaeltnismaessig : Option Bool
  vermeidetHandelsschranken : Option Bool
  gewaehrGegenMissbrauch : Option Bool
deriving DecidableEq, Repr

/-- Art. 6 Abs. 2 und Art. 7 Abs. 1: Entspricht die Verfahrensausgestaltung den unionsrechtlichen
    Grundanforderungen? -/
def verfahrenKonformArt6Und7 (v : VerfahrensGarantienArt6Und7) : Ergebnis :=
  undErgebnis (optionZuErgebnis v.fairUndGerecht)
    (undErgebnis (optionZuErgebnis v.nichtUnnoetigKompliziertOderKostspielig)
      (undErgebnis (optionZuErgebnis v.keineUnangemessenenFristenOderVerzoegerungen)
        (undErgebnis (optionZuErgebnis v.wirksamUndAbschreckend)
          (undErgebnis (optionZuErgebnis v.verhaeltnismaessig)
            (undErgebnis (optionZuErgebnis v.vermeidetHandelsschranken)
              (optionZuErgebnis v.gewaehrGegenMissbrauch))))))

/-- Sachverhalt für Missbrauchsmaßnahmen gegen den Antragsteller nach Art. 7 Abs. 2. -/
structure MissbrauchsKlageLageArt7Abs2 where
  antragAntragsgegner : Bool
  klageOffensichtlichUnbegruendet : Option Bool
  missbraeuchlichOderUnredlicheAbsicht : Option Bool
deriving DecidableEq, Repr

/-- Art. 7 Abs. 2: Sind die Voraussetzungen für gerichtliche Missbrauchsmaßnahmen (Schadensersatz,
    Sanktionen oder Urteilsveröffentlichung nach Art. 15) gegen den Antragsteller erfüllt? -/
def missbrauchsMassnahmenZulaessigArt7Abs2 (m : MissbrauchsKlageLageArt7Abs2) : Ergebnis :=
  if !m.antragAntragsgegner then .nein
  else
    undErgebnis (optionZuErgebnis m.klageOffensichtlichUnbegruendet)
      (optionZuErgebnis m.missbraeuchlichOderUnredlicheAbsicht)

/-! ## Art. 8: Verjährungsfristen (Höchstfrist 6 Jahre) -/

/-- Höchstzulässige Dauer der nationalen Verjährungsfrist in Jahren (Art. 8 Abs. 2). -/
def maxVerjaehrungJahre : Nat := 6

/-- Art. 8 Abs. 2: Hält eine mitgliedstaatliche Verjährungsfrist von `dauerJahre` Jahren die
    unionsrechtliche Höchstgrenze von sechs Jahren ein? -/
def nationaleVerjaehrungsfristZulaessigArt8Abs2 (dauerJahre : Nat) : Bool :=
  decide (dauerJahre ≤ maxVerjaehrungJahre)

/-- Sachverhalt zur Einzelfallprüfung der Verjährung nach Art. 8 Abs. 1 und 2.
    Da Beginn, konkrete kürzere Dauer (z. B. 3 Jahre im nationalen Recht), Unterbrechung und
    Aussetzung dem nationalen Recht überlassen bleiben (Art. 8 Abs. 1 UAbs. 2), führen ungeklärte
    nationale Fristmerkmale ehrlich zu `.offen`. -/
structure VerjaehrungsFallArt8 where
  /-- Mitgliedstaatlich festgelegte Verjährungsfrist in vollen Jahren (muss `≤ 6` sein). -/
  nationaleFristJahre : Nat
  /-- Seit national maßgeblichem Fristbeginn verstrichene volle Jahre (ohne Aussetzungszeiten). -/
  verstricheneJahre : Nat
  /-- Ist der Fristbeginn nach nationalem Recht eindeutig bestimmt und eingetreten? -/
  fristbeginnNachNationalemRechtEingetreten : Option Bool
  /-- Wurde die Frist nach nationalem Recht unterbrochen oder ausgesetzt? -/
  unterbrochenOderAusgesetzt : Option Bool
deriving DecidableEq, Repr

/-- Art. 8 Abs. 1 und 2: Ist der Anspruch verjährt?
    * Überschreitet die nationale Frist das Unionsmaximum von 6 Jahren (`> 6`), bleibt das Ergebnis
      `.offen` (Richtlinienverstoß des Mitgliedstaats; richtlinienkonforme Auslegung oder
      Staatshaftung liegen außerhalb des Modells).
    * Bei `nationaleFristJahre ≤ 6` und geklärtem Fristbeginn ohne Unterbrechung/Aussetzung ist
      der Anspruch verjährt (`.ja`), sobald `verstricheneJahre ≥ nationaleFristJahre`.
    * Wurde die Frist nach nationalem Recht unterbrochen oder ausgesetzt (`some true`), liefert das
      Modell ehrlich `.offen`, weil Ausgestaltung, Dauer und Neubeginn nach Art. 8 Abs. 1 UAbs. 2
      dem nationalen Recht unterliegen und Hemmung/Unterbrechung keine Unverjährbarkeit nach Ablauf
      der Nettofrist garantiert. -/
def anspruchVerjaehrtArt8 (f : VerjaehrungsFallArt8) : Ergebnis :=
  if !nationaleVerjaehrungsfristZulaessigArt8Abs2 f.nationaleFristJahre then .offen
  else
    match f.fristbeginnNachNationalemRechtEingetreten, f.unterbrochenOderAusgesetzt with
    | some false, _ => .nein
    | _, some true => .offen
    | some true, some false =>
      if f.verstricheneJahre ≥ f.nationaleFristJahre then .ja else .nein
    | _, _ => .offen

/-! ## Art. 9: Wahrung der Vertraulichkeit im Verlauf von Gerichtsverfahren -/

/-- Art. 9 Abs. 2 UAbs. 3: Mindestanzahl natürlicher Personen *jeder* Verfahrenspartei im
    beschränkten Vertraulichkeitskreis („Vertraulichkeitsclub“). -/
def minNatuerlichePersonenJeParteiArt9 : Nat := 1

/-- Art. 9 Abs. 1 UAbs. 2: Besteht die gerichtliche Geheimhaltungspflicht nach Abschluss des
    Gerichtsverfahrens fort? Sie endet, sobald entweder (a) rechtskräftig festgestellt wurde, dass
    kein Geschäftsgeheimnis nach Art. 2 Nr. 1 vorliegt, oder (b) die Information in den
    maßgeblichen Fachkreisen allgemein bekannt oder ohne weiteres zugänglich geworden ist. -/
def vertraulichkeitBestehtFortArt9Abs1 (rechtskraeftigKeinGeheimnis : Bool)
    (allgemeinBekanntOderLeichtZugaenglichGeworden : Option Bool) : Ergebnis :=
  if rechtskraeftigKeinGeheimnis then .nein
  else optionNichtZuErgebnis allgemeinBekanntOderLeichtZugaenglichGeworden

/-- Zugang der Rechtsanwälte oder sonstigen Vertreter im Vertraulichkeitsclub nach Art. 9 Abs. 2
    UAbs. 3 i. V. m. ErwG 25 (keine Pflicht zur anwaltlichen Vertretung, wenn nach nationalem
    Recht nicht erforderlich). -/
inductive VertreterZugangArt9 where
  /-- Soweit Parteien durch Rechtsanwälte oder sonstige Vertreter vertreten sind, haben diese
      Zugang zum Vertraulichkeitsclub. -/
  | vertreterBestelltMitZugang
  /-- Mindestens eine Partei hat einen Rechtsanwalt oder sonstigen Vertreter bestellt, der vom
      Zugang ausgeschlossen wird (verstößt gegen Art. 9 Abs. 2 UAbs. 3 → `.nein`). -/
  | vertreterBestelltAberAusgeschlossen
  /-- Mindestens eine Partei tritt ohne Rechtsanwalt oder sonstigen Vertreter auf und alle etwa
      bestellten Vertreter haben Zugang (nach ErwG 25 Satz 5 zulässig, sofern das nationale Recht
      keinen Anwaltszwang vorsieht → zulässig). -/
  | keinVertreterBestellt
deriving DecidableEq, Repr

/-- Ausgestaltung eines gerichtlichen Vertraulichkeitsclubs nach Art. 9 Abs. 2 und Abs. 3. -/
structure VertraulichkeitsClubLageArt9 where
  /-- Ordnungsgemäß begründeter Antrag einer Partei oder zulässiges Handeln von Amts wegen. -/
  begruendeterAntragOderAmtswegen : Bool
  /-- Anzahl natürlicher Personen auf Klägerseite mit Zugang (muss `≥ 1` sein). -/
  natuerlichePersonenKlaeger : Nat
  /-- Anzahl natürlicher Personen auf Beklagtenseite mit Zugang (muss `≥ 1` sein). -/
  natuerlichePersonenBeklagter : Nat
  /-- Zugangsstatus bestellter Rechtsanwälte/Vertreter vs. unvertretener Partei (Art. 9 Abs. 2
      UAbs. 3 i. V. m. ErwG 25). -/
  vertreterZugang : VertreterZugangArt9
  /-- Art. 9 Abs. 2 UAbs. 3 Halbs. 1: Ist der Personenkreis nicht größer als zur Wahrung des
      Rechts auf wirksamen Rechtsbehelf und faires Verfahren erforderlich? -/
  nichtGroesserAlsErforderlich : Option Bool
  /-- Art. 9 Abs. 3: Ist die Beschränkung unter Abwägung von fairem Verfahren, Partei- und
      Drittinteressen sowie möglichem Schaden verhältnismäßig? -/
  verhaeltnismaessigArt9Abs3 : Option Bool
deriving DecidableEq, Repr

/-- Art. 9 Abs. 2 UAbs. 3 und Abs. 3 i. V. m. ErwG 25: Genügt der eingerichtete
    Vertraulichkeitsclub den unionsrechtlichen Mindestanforderungen (mindestens eine natürliche
    Person jeder Partei sowie Zugang bestellter Rechtsanwälte/Vertreter; eine unvertretene Partei
    ohne Vertreter bleibt nach ErwG 25 zulässig)? -/
def vertraulichkeitsClubKonformArt9 (v : VertraulichkeitsClubLageArt9) : Ergebnis :=
  if !v.begruendeterAntragOderAmtswegen ||
     v.natuerlichePersonenKlaeger < minNatuerlichePersonenJeParteiArt9 ||
     v.natuerlichePersonenBeklagter < minNatuerlichePersonenJeParteiArt9 ||
     v.vertreterZugang == .vertreterBestelltAberAusgeschlossen then
    .nein
  else
    undErgebnis (optionZuErgebnis v.nichtGroesserAlsErforderlich)
      (optionZuErgebnis v.verhaeltnismaessigArt9Abs3)

/-! ## Art. 10–11: Vorläufige und vorbeugende Maßnahmen, Aufhebungsfrist und Schadensersatz -/

/-- Arten vorläufiger und vorbeugender Anordnungen nach Art. 10 Abs. 1 und Abs. 2. -/
inductive VorlaeufigeMassnahmeArt10 where
  /-- Art. 10 Abs. 1 Buchst. a: Vorläufige Einstellung oder Verbot von Nutzung/Offenlegung. -/
  | einstellungNutzungOderOffenlegung
  /-- Art. 10 Abs. 1 Buchst. b: Verbot des Herstellens, Anbietens, Vermarktens, Nutzens,
      Einführens, Ausführens oder Lagerns rechtsverletzender Produkte. -/
  | produktverbot
  /-- Art. 10 Abs. 1 Buchst. c: Beschlagnahme oder Herausgabe mutmaßlich rechtsverletzender
      Produkte. -/
  | beschlagnahmeOderHerausgabe
  /-- Art. 10 Abs. 2 Satz 1: Gestattung der Fortsetzung der angeblich rechtswidrigen *Nutzung*
      gegen Stellung einer oder mehrerer Sicherheiten. -/
  | fortsetzungNutzungGegenSicherheit
  /-- Art. 10 Abs. 2 Satz 2: Gestattung der *Offenlegung* eines Geschäftsgeheimnisses gegen
      Stellung von Sicherheiten (strikte Sperre: darf nicht erlaubt werden!). -/
  | offenlegungGegenSicherheit
deriving DecidableEq, Repr

/-- Art. 10 Abs. 1 und 2 i. V. m. Art. 11 Abs. 1 und 2: Ist die beantragte vorläufige Maßnahme
    grundsätzlich anordnungsfähig?
    * `offenlegungGegenSicherheit` ist nach Art. 10 Abs. 2 Satz 2 absolut unzulässig (`.nein`).
    * Die übrigen Maßnahmen verlangen Antrag des Inhabers, hinreichende Beweisüberzeugung nach
      Art. 11 Abs. 1 Buchst. a–c sowie Verhältnismäßigkeit nach Art. 11 Abs. 2 (`.offen` bei
      ungeklärter Wertung). -/
def vorlaeufigeMassnahmeZulaessigArt10Und11 (art : VorlaeufigeMassnahmeArt10)
    (antragInhaber : Bool) (beweiseArt11Abs1Ausreichend : Option Bool)
    (verhaeltnismaessigArt11Abs2 : Option Bool) : Ergebnis :=
  match art with
  | .offenlegungGegenSicherheit => .nein
  | _ =>
    if !antragInhaber then .nein
    else
      undErgebnis (optionZuErgebnis beweiseArt11Abs1Ausreichend)
        (optionZuErgebnis verhaeltnismaessigArt11Abs2)

/-- Gesetzliche Auffangfrist in Arbeitstagen (Art. 11 Abs. 3 Buchst. a). -/
def auffangfristArbeitstageArt11Abs3 : Nat := 20

/-- Gesetzliche Auffangfrist in Kalendertagen (Art. 11 Abs. 3 Buchst. a). -/
def auffangfristKalendertageArt11Abs3 : Nat := 31

/-- Fristregime für die Einleitung des Hauptsacheverfahrens nach Art. 11 Abs. 3 Buchst. a. -/
inductive HauptsacheFristArt11Abs3a where
  /-- Gericht hat gemäß nationalem Recht eine angemessene Frist (in Kalendertagen) festgelegt. -/
  | gerichtlichFestgelegt (fristKalendertage : Nat)
  /-- Keine gerichtliche Festlegung: gesetzliche Auffangfrist von 20 Arbeitstagen oder
      31 Kalendertagen, wobei der *längere* der beiden Zeiträume gilt.
      `kalendertageFuer20Arbeitstage` bildet ab, wie viele Kalendertage die 20 Arbeitstage im
      konkreten Kalenderzeitraum (inkl. Wochenenden und Feiertagen) umfassen. -/
  | gesetzlicheAuffangfrist (kalendertageFuer20Arbeitstage : Nat)
deriving DecidableEq, Repr

/-- Berechnet die maßgebliche Höchstfrist in Kalendertagen nach Art. 11 Abs. 3 Buchst. a:
    bei gesetzlicher Auffangfrist exakt `max kalendertageFuer20Arbeitstage 31`. -/
def effektiveHauptsacheFristKalendertage : HauptsacheFristArt11Abs3a → Nat
  | .gerichtlichFestgelegt tage => tage
  | .gesetzlicheAuffangfrist kalendertage20AT =>
    max kalendertage20AT auffangfristKalendertageArt11Abs3

/-- Sachverhalt zur Aufhebung vorläufiger Maßnahmen nach Art. 11 Abs. 3. -/
structure AufhebungVorlaeufigArt11Abs3Lage where
  /-- Art. 11 Abs. 3 verlangt einen Antrag des Antragsgegners. -/
  antragAntragsgegner : Bool
  /-- Maßgebliche Fristkonfiguration nach Buchst. a. -/
  frist : HauptsacheFristArt11Abs3a
  /-- Wurde das Hauptsacheverfahren bereits eingeleitet? -/
  hauptsacheEingeleitet : Bool
  /-- Verstrichene Kalendertage bis zur Einleitung (bzw. bis zur Prüfung ohne Einleitung). -/
  verstricheneKalendertage : Nat
  /-- Art. 11 Abs. 3 Buchst. b: Erfüllen die Informationen aus Gründen, die dem Antragsgegner
      nicht zuzurechnen sind, nicht mehr Art. 2 Nr. 1? -/
  keinGeheimnisMehrOhneZurechnung : Option Bool
deriving DecidableEq, Repr

/-- Art. 11 Abs. 3 Buchst. a: Wurde die Hauptsachefrist versäumt?
    Art. 11 Abs. 3 Buchst. a verlangt eine Einleitung *innerhalb* der maßgeblichen Frist.
    Überschreiten die bis zur Einleitung (bzw. bis zur Prüfung ohne Einleitung) verstrichenen
    Kalendertage die effektive Frist
    (`verstricheneKalendertage > effektiveHauptsacheFristKalendertage frist`), ist die Frist
    unabhängig von einer etwaigen verspäteten Einleitung (`hauptsacheEingeleitet`) versäumt. -/
def hauptsacheFristVersaeumtArt11Abs3a (l : AufhebungVorlaeufigArt11Abs3Lage) : Bool :=
  decide (l.verstricheneKalendertage > effektiveHauptsacheFristKalendertage l.frist)

/-- Art. 11 Abs. 3: Müssen die vorläufigen Maßnahmen nach Art. 10 auf Antrag des Antragsgegners
    aufgehoben oder außer Kraft gesetzt werden? -/
def vorlaeufigeMassnahmeAufzuhebenArt11Abs3 (l : AufhebungVorlaeufigArt11Abs3Lage) : Ergebnis :=
  if !l.antragAntragsgegner then .nein
  else if hauptsacheFristVersaeumtArt11Abs3a l then .ja
  else optionZuErgebnis l.keinGeheimnisMehrOhneZurechnung

/-- Sachverhalt für den Schadensersatzanspruch des Antragsgegners oder eines geschädigten Dritten
    bei unberechtigten oder aufgehobenen vorläufigen Maßnahmen (Art. 11 Abs. 5). -/
structure SchadensersatzVorlaeufigArt11Abs5Lage where
  antragAntragsgegnerOderGeschaedigterDritter : Bool
  aufgehobenNachAbs3a : Bool
  hinfaelligDurchHandlungOderUnterlassungAntragsteller : Bool
  festgestelltKeineRechtsverletzungUndNichtDrohend : Bool
  schadenDurchMassnahmeEntstanden : Option Bool
deriving DecidableEq, Repr

/-- Art. 11 Abs. 5: Ist das Gericht befugt, angemessenen Schadensersatz gegen den Antragsteller
    anzuordnen? -/
def schadensersatzNachArt11Abs5Zulaessig (l : SchadensersatzVorlaeufigArt11Abs5Lage) : Ergebnis :=
  if !l.antragAntragsgegnerOderGeschaedigterDritter then .nein
  else if !(l.aufgehobenNachAbs3a || l.hinfaelligDurchHandlungOderUnterlassungAntragsteller ||
            l.festgestelltKeineRechtsverletzungUndNichtDrohend) then .nein
  else optionZuErgebnis l.schadenDurchMassnahmeEntstanden

/-! ## Art. 12–16, 19: Endgültige Maßnahmen, Abfindung, Schadensersatz, Veröffentlichung, Sanktionen, Umsetzung -/

/-- Art. 13 Abs. 2: Müssen endgültige Unterlassungs- oder Produktverbotsanordnungen nach
    Art. 12 Abs. 1 Buchst. a oder b auf Antrag des Antragsgegners zurückgenommen werden? -/
def endgueltigeMassnahmeZurueckzunehmenArt13Abs2 (antragAntragsgegner : Bool)
    (keinGeheimnisMehr : Option Bool)
    (demAntragsgegnerWederUnmittelbarNochMittelbarZuzurechnen : Option Bool) : Ergebnis :=
  if !antragAntragsgegner then .nein
  else
    undErgebnis (optionZuErgebnis keinGeheimnisMehr)
      (optionZuErgebnis demAntragsgegnerWederUnmittelbarNochMittelbarZuzurechnen)

/-- Genuine Auslegungslesart zum Zeitpunkt-Paradoxon in Art. 13 Abs. 3 Buchst. a im Zusammenspiel
    mit Art. 4 Abs. 4 und ErwG 29 (textidentisch in DE, EN und FR). -/
inductive LesartArt13Abs3aZeitpunkt where
  /-- Strenge Wortlautlesart: Verlangt Gutgläubigkeit exakt *zum Zeitpunkt der (künftigen)
      Nutzung oder Offenlegung*. Nach Mitteilung des Inhabers (ErwG 29) ist der Dritte für
      künftige Nutzungen aber bösgläubig — sodass Buchst. a bei strenger Wortlautlesart für den
      Regelfall des ErwG 29 leerläuft. -/
  | wortlautNutzungOderOffenlegung
  /-- Teleologische Lesart primär nach ErwG 29: Maßgeblich ist die Gutgläubigkeit beim
      *ursprünglichen Erwerb* vor späterer Kenntniserlangung, sodass die Abfindungsalternative bei
      drohender unverhältnismäßiger Härte anwendbar bleibt. (Hinweis zur Sprachfassung von ErwG 6:
      Nur die deutsche Fassung spricht dort von „bei der erstmaligen Nutzung“, während EN „at the
      time of use“ und FR „lors de son utilisation“ lauten; tragende Stütze der teleologischen
      Lesart ist daher primär ErwG 29.) -/
  | teleologischErwG29UrspruenglicherErwerb
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der alternativen Abfindung nach Art. 13 Abs. 3 (inkl. Obergrenze der
    hypothetischen Lizenzgebühren nach Art. 13 Abs. 3 UAbs. 2). -/
structure AbfindungLageArt13Abs3 where
  /-- Antrag der Person, der Maßnahmen nach Art. 12 auferlegt werden können. -/
  antragVerpflichteter : Bool
  /-- Gutgläubigkeit (weder gewusst noch hätte wissen müssen) beim *ursprünglichen Erwerb*
      (ErwG 29). -/
  gutglaeubigBeiUrspruenglichemErwerb : Option Bool
  /-- Gutgläubigkeit (weder gewusst noch hätte wissen müssen) *zum Zeitpunkt der zu untersagenden
      Nutzung oder Offenlegung* (Wortlaut Art. 13 Abs. 3 Buchst. a). -/
  gutglaeubigBeiNutzungOderOffenlegung : Option Bool
  /-- Art. 13 Abs. 3 Buchst. b: Würde Durchführung der Art.-12-Maßnahmen einen unverhältnismäßig
      großen Schaden verursachen? -/
  unverhaeltnismaessigGrosserSchaden : Option Bool
  /-- Art. 13 Abs. 3 Buchst. c: Erscheint Zahlung einer Abfindung als angemessene Entschädigung? -/
  abfindungAngemesseneEntschaedigung : Option Bool
  /-- Tritt die Abfindung anstelle einer Maßnahme nach Art. 12 Abs. 1 Buchst. a oder b? -/
  ersetztMassnahmeArt12Abs1ab : Bool
  /-- Vorgesehene Abfindung (in einheitlicher ganzzahliger Währungseinheit, z. B. Cent). -/
  vorgeseheneAbfindung : Nat
  /-- Hypothetische Lizenzgebühren für den Zeitraum, für den die Nutzung hätte untersagt werden
      können (Art. 13 Abs. 3 UAbs. 2). -/
  hypothetischeLizenzgebuehr : Nat
deriving DecidableEq, Repr

/-- Art. 13 Abs. 3 UAbs. 2: Hält die vorgesehene Abfindung die Obergrenze der hypothetischen
    Lizenzgebühren ein? -/
def abfindungObergrenzeEingehaltenArt13Abs3 (abfindung hypothetischeLizenzgebuehr : Nat) : Bool :=
  decide (abfindung ≤ hypothetischeLizenzgebuehr)

/-- Art. 13 Abs. 3: Darf das Gericht auf Antrag eine Abfindung anstelle von Art.-12-Maßnahmen
    anordnen? -/
def abfindungZulaessigArt13Abs3 (l : LesartArt13Abs3aZeitpunkt) (a : AbfindungLageArt13Abs3) :
    Ergebnis :=
  if !a.antragVerpflichteter then .nein
  else if a.ersetztMassnahmeArt12Abs1ab &&
          !abfindungObergrenzeEingehaltenArt13Abs3 a.vorgeseheneAbfindung a.hypothetischeLizenzgebuehr then
    .nein
  else
    let gutglaeubigkeit : Option Bool :=
      match l with
      | .wortlautNutzungOderOffenlegung => a.gutglaeubigBeiNutzungOderOffenlegung
      | .teleologischErwG29UrspruenglicherErwerb => a.gutglaeubigBeiUrspruenglichemErwerb
    undErgebnis (optionZuErgebnis gutglaeubigkeit)
      (undErgebnis (optionZuErgebnis a.unverhaeltnismaessigGrosserSchaden)
        (optionZuErgebnis a.abfindungAngemesseneEntschaedigung))

/-- Berechnungsmethode für den Schadensersatz nach Art. 14 Abs. 2. -/
inductive SchadensersatzMethodeArt14 where
  /-- Art. 14 Abs. 2 UAbs. 1: Angemessen zum tatsächlich erlittenen Schaden unter Berücksichtigung
      aller relevanten Faktoren (entgangener Gewinn, unlauterer Gewinn, ggf. immaterieller Schaden). -/
  | tatsaechlicherSchaden (angemessenZumTatsaechlichenSchaden : Option Bool)
  /-- Art. 14 Abs. 2 UAbs. 2: Alternativer Pauschalbetrag in geeigneten Fällen auf der Grundlage
      von Faktoren wie *mindestens* dem Betrag der hypothetischen Lizenzgebühren. -/
  | pauschalbetragLizenzanalogie (geeigneterFall : Option Bool)
      (pauschalbetrag hypothetischeLizenzgebuehr : Nat)
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des Schadensersatzanspruchs nach Art. 14 Abs. 1 und 2. -/
structure SchadensersatzLageArt14 where
  antragGeschaedigter : Bool
  rechtswidrigeHandlungFestgestellt : Ergebnis
  /-- Verschuldensschwelle des Art. 14 Abs. 1 UAbs. 1: positive Kenntnis. -/
  wusste : Bool
  /-- Verschuldensschwelle des Art. 14 Abs. 1 UAbs. 1: hätte wissen müssen (`none` → `.offen`). -/
  haetteWissenMuessen : Option Bool
  /-- Art. 14 Abs. 1 UAbs. 2: Handelt ein Arbeitnehmer gegenüber seinem Arbeitgeber? -/
  istArbeitnehmerGegenueberArbeitgeber : Bool
  /-- Handelte der Arbeitnehmer vorsätzlich? (Ohne Vorsatz darf nationales Recht die Haftung
      begrenzen.) -/
  handelteVorsaetzlich : Option Bool
  /-- Besteht im Mitgliedstaat eine Haftungsbegrenzung für nicht vorsätzlich handelnde
      Arbeitnehmer? -/
  nationaleArbeitnehmerHaftungsbegrenzung : Bool
  methode : SchadensersatzMethodeArt14
deriving DecidableEq, Repr

/-- Art. 14 Abs. 1 UAbs. 2: Darf der Mitgliedstaat die Schadensersatzhaftung eines Arbeitnehmers
    gegenüber seinem Arbeitgeber begrenzen? Nur wenn der Arbeitnehmer *nicht vorsätzlich* handelt. -/
def arbeitnehmerHaftungsbegrenzungZulaessigArt14 (istArbeitnehmer : Bool)
    (vorsaetzlich : Option Bool) : Ergebnis :=
  if !istArbeitnehmer then .nein
  else optionNichtZuErgebnis vorsaetzlich

/-- Art. 14 Abs. 1 und 2: Ist der Schadensersatzanspruch dem Grunde und der Bemessungsgrenze nach
    zulässig?
    * Bei Pauschalbetrag nach Abs. 2 UAbs. 2 ist `pauschalbetrag ≥ hypothetischeLizenzgebuehr`
      Mindestuntergrenze (darunter `.nein`).
    * Besteht eine nationale Arbeitnehmer-Haftungsbegrenzung (`nationaleArbeitnehmerHaftungsbegrenzung`)
      und greift diese nach Art. 14 Abs. 1 UAbs. 2 (`arbeitnehmerHaftungsbegrenzungZulaessigArt14`
      ergibt `.ja` bei nicht vorsätzlichem Handeln oder `.offen` bei ungeklärtem Vorsatz), wird die
      Bemessung ehrlich `.offen` (da die konkrete Haftungshöchstgrenze dem nationalen Recht
      überlassen ist). -/
def schadensersatzZulaessigArt14 (s : SchadensersatzLageArt14) : Ergebnis :=
  if !s.antragGeschaedigter then .nein
  else
    let verschulden : Ergebnis :=
      if s.wusste then .ja else optionZuErgebnis s.haetteWissenMuessen
    let bemessung : Ergebnis :=
      let arbeitnehmerBegrenzungGreift : Ergebnis :=
        if s.nationaleArbeitnehmerHaftungsbegrenzung then
          arbeitnehmerHaftungsbegrenzungZulaessigArt14
            s.istArbeitnehmerGegenueberArbeitgeber s.handelteVorsaetzlich
        else .nein
      match arbeitnehmerBegrenzungGreift with
      | .ja | .offen => .offen
      | .nein =>
        match s.methode with
        | .tatsaechlicherSchaden ok => optionZuErgebnis ok
        | .pauschalbetragLizenzanalogie geeignet betrag lizenz =>
          if betrag < lizenz then .nein else optionZuErgebnis geeignet
    undErgebnis s.rechtswidrigeHandlungFestgestellt (undErgebnis verschulden bemessung)

/-- Art. 15 Abs. 1–3: Darf das Gericht die Veröffentlichung der Entscheidung anordnen?
    Erfordert Antrag, Wahrung der Vertraulichkeit nach Art. 9 (Abs. 2), Verhältnismäßigkeit nach
    Abs. 3 UAbs. 1 sowie bei Identifizierbarkeit einer natürlichen Person Rechtfertigung im Lichte
    von Privatsphäre und Ruf (Abs. 3 UAbs. 2). -/
def veroeffentlichungZulaessigArt15 (antragAntragsteller : Bool)
    (vertraulichkeitArt9Gewahrt : Bool)
    (verhaeltnismaessigArt15Abs3 : Option Bool)
    (identifiziertNatuerlichePerson : Bool)
    (identifizierungGerechtfertigt : Option Bool) : Ergebnis :=
  if !antragAntragsteller || !vertraulichkeitArt9Gewahrt then .nein
  else
    let natPersOk : Ergebnis :=
      if identifiziertNatuerlichePerson then optionZuErgebnis identifizierungGerechtfertigt
      else .ja
    undErgebnis (optionZuErgebnis verhaeltnismaessigArt15Abs3) natPersOk

/-- Zugrunde liegende gerichtliche Anordnung für Sanktionen nach Art. 16. -/
inductive AnordnungFuerSanktionArt16 where
  | vertraulichkeitArt9
  | vorlaeufigeMassnahmeArt10
  | endgueltigeMassnahmeArt12
deriving DecidableEq, Repr

/-- Art. 16 UAbs. 1 und UAbs. 2: Sind allgemeine Sanktionen (UAbs. 1) bzw. verpflichtend
    vorzusehende wiederholt zu zahlende Zwangsgelder (UAbs. 2) unionsrechtlich vorgeschrieben?
    Auffällig: UAbs. 2 nennt für zwingend vorzusehende wiederholte Zwangsgelder nur Art. 10 und
    Art. 12, nicht jedoch Art. 9! -/
def sanktionAllgemeinVorgeschriebenArt16 (_ : AnordnungFuerSanktionArt16) : Bool := true

def wiederholtesZwangsgeldZwingendVorgesehenArt16 : AnordnungFuerSanktionArt16 → Bool
  | .vertraulichkeitArt9 => false
  | .vorlaeufigeMassnahmeArt10 => true
  | .endgueltigeMassnahmeArt12 => true

/-- Umsetzungsfrist der RL (EU) 2016/943 gemäß Art. 19 Abs. 1: 9. Juni 2018 (`20180609`). -/
def umsetzungsfristArt19 : DatumZahl := 20180609

/-- Art. 19 Abs. 1: Ist die Umsetzungsfrist am angegebenen Stichtag (`YYYYMMDD`) bereits
    abgelaufen (Stichtag strikt nach dem 9. Juni 2018, also ab dem 10. Juni 2018)? -/
def umsetzungsfristAbgelaufenArt19 (stichtag : DatumZahl) : Bool :=
  decide (stichtag > umsetzungsfristArt19)

/-! ## Beweise, beidseitige Schwellengrenzen und Nicht-Leerheits-Zeugen -/

/-- Art. 8 Abs. 2: Exakte beidseitige Verjährungsgrenze (`6` Jahre zulässig vs. `7` Jahre
    unzulässig) sowie ehrliches `.offen` bei ungeklärtem nationalem Fristbeginn oder Hemmung. -/
theorem art8_verjaehrung_beidseitige_grenze :
    nationaleVerjaehrungsfristZulaessigArt8Abs2 6 = true ∧
    nationaleVerjaehrungsfristZulaessigArt8Abs2 7 = false ∧
    -- Nationale 3-Jahres-Frist: exakt bei 2 vs. 3 Jahren
    anspruchVerjaehrtArt8 ⟨3, 2, some true, some false⟩ = .nein ∧
    anspruchVerjaehrtArt8 ⟨3, 3, some true, some false⟩ = .ja ∧
    -- Nationale 6-Jahres-Frist: exakt bei 5 vs. 6 Jahren
    anspruchVerjaehrtArt8 ⟨6, 5, some true, some false⟩ = .nein ∧
    anspruchVerjaehrtArt8 ⟨6, 6, some true, some false⟩ = .ja ∧
    -- Aussetzung/Unterbrechung nach nationalem Recht (Art. 8 Abs. 1 UAbs. 2): garantiert keine
    -- Unverjährbarkeit nach Ablauf der Nettofrist → ehrlich `.offen`
    anspruchVerjaehrtArt8 ⟨6, 6, some true, some true⟩ = .offen ∧
    anspruchVerjaehrtArt8 ⟨3, 10, some true, some true⟩ = .offen ∧
    anspruchVerjaehrtArt8 ⟨6, 6, some true, none⟩ = .offen ∧
    -- Unionsrechtswidrige 7-Jahres-Frist → ehrlich `.offen`
    anspruchVerjaehrtArt8 ⟨7, 7, some true, some false⟩ = .offen := by
  decide

/-- Art. 8 Abs. 2: Jede nationale Verjährungsfrist oberhalb von 6 Jahren verstößt gegen die
    unionsrechtliche Höchstgrenze. -/
theorem art8_2_obergrenze_allgemein (j : Nat) (h : j > 6) :
    nationaleVerjaehrungsfristZulaessigArt8Abs2 j = false := by
  unfold nationaleVerjaehrungsfristZulaessigArt8Abs2 maxVerjaehrungJahre
  simp
  omega

/-- Art. 9 Abs. 2 UAbs. 3 i. V. m. ErwG 25: Beidseitige Mindestpersonengrenze (`0` vs. `1`
    natürliche Person je Partei) — ein reines „Attorneys-Eyes-Only“-Regime (0 natürliche Personen)
    und der Ausschluss bestellter Vertreter sind unzulässig (`.nein`), während eine unvertretene
    Partei ohne Vertreter nach ErwG 25 zulässig bleibt (`.ja`). -/
theorem art9_vertraulichkeitsclub_grenze :
    -- 0 natürliche Personen auf Beklagtenseite → unzulässig (`.nein`)
    vertraulichkeitsClubKonformArt9
      ⟨true, 1, 0, .vertreterBestelltMitZugang, some true, some true⟩ = .nein ∧
    -- 0 natürliche Personen auf Klägerseite → unzulässig (`.nein`)
    vertraulichkeitsClubKonformArt9
      ⟨true, 0, 1, .vertreterBestelltMitZugang, some true, some true⟩ = .nein ∧
    -- Bestellte Rechtsanwälte/Vertreter ausgeschlossen → unzulässig (`.nein`)
    vertraulichkeitsClubKonformArt9
      ⟨true, 1, 1, .vertreterBestelltAberAusgeschlossen, some true, some true⟩ = .nein ∧
    -- Partei ohne bestellten Vertreter (ErwG 25 Satz 5) + 1 natürliche Person je Partei → zulässig (`.ja`)
    vertraulichkeitsClubKonformArt9
      ⟨true, 1, 1, .keinVertreterBestellt, some true, some true⟩ = .ja ∧
    -- Genau 1 natürliche Person je Partei + Zugang bestellter Rechtsanwälte → zulässig (`.ja`)
    vertraulichkeitsClubKonformArt9
      ⟨true, 1, 1, .vertreterBestelltMitZugang, some true, some true⟩ = .ja ∧
    -- Verhältnismäßigkeit nach Art. 9 Abs. 3 ungeklärt → ehrlich `.offen`
    vertraulichkeitsClubKonformArt9
      ⟨true, 1, 1, .vertreterBestelltMitZugang, some true, none⟩ = .offen ∧
    -- Art. 9 Abs. 1 UAbs. 2: Nachwirkung endet bei rechtskräftiger Aberkennung oder Bekanntwerden
    vertraulichkeitBestehtFortArt9Abs1 false (some false) = .ja ∧
    vertraulichkeitBestehtFortArt9Abs1 true (some false) = .nein ∧
    vertraulichkeitBestehtFortArt9Abs1 false (some true) = .nein ∧
    vertraulichkeitBestehtFortArt9Abs1 false none = .offen := by
  decide

/-- Art. 10 Abs. 2 Satz 2: Die Offenlegung eines Geschäftsgeheimnisses gegen Sicherheitsleistung
    darf niemals erlaubt werden. -/
theorem art10_2_offenlegung_gegen_sicherheit_verboten (antrag : Bool)
    (b v : Option Bool) :
    vorlaeufigeMassnahmeZulaessigArt10Und11 .offenlegungGegenSicherheit antrag b v = .nein := by
  rfl

/-- Art. 11 Abs. 3 Buchst. a: Exakte beidseitige Grenzen der Auffangfrist
    `max (20 Arbeitstage) (31 Kalendertage)` in beiden Zweigen (Regelkalender: 20 Arbeitstage =
    28 Kalendertage → 31 maßgeblich; feiertagsreicher Kalender: 20 Arbeitstage = 34 Kalendertage →
    34 maßgeblich). -/
theorem art11_3_a_beidseitige_fristgrenzen :
    -- Zweig 1: 20 Arbeitstage entsprechen 28 Kalendertagen → 31 Kalendertage sind länger
    effektiveHauptsacheFristKalendertage (.gesetzlicheAuffangfrist 28) = 31 ∧
    vorlaeufigeMassnahmeAufzuhebenArt11Abs3
      ⟨true, .gesetzlicheAuffangfrist 28, false, 31, some false⟩ = .nein ∧
    vorlaeufigeMassnahmeAufzuhebenArt11Abs3
      ⟨true, .gesetzlicheAuffangfrist 28, false, 32, some false⟩ = .ja ∧
    -- Zweig 2: 20 Arbeitstage entsprechen 34 Kalendertagen (z. B. Feiertage) → 34 sind länger
    effektiveHauptsacheFristKalendertage (.gesetzlicheAuffangfrist 34) = 34 ∧
    vorlaeufigeMassnahmeAufzuhebenArt11Abs3
      ⟨true, .gesetzlicheAuffangfrist 34, false, 31, some false⟩ = .nein ∧
    vorlaeufigeMassnahmeAufzuhebenArt11Abs3
      ⟨true, .gesetzlicheAuffangfrist 34, false, 34, some false⟩ = .nein ∧
    vorlaeufigeMassnahmeAufzuhebenArt11Abs3
      ⟨true, .gesetzlicheAuffangfrist 34, false, 35, some false⟩ = .ja ∧
    -- Gerichtliche Festlegung auf 14 Kalendertage: Tag 14 nicht versäumt, Tag 15 versäumt
    vorlaeufigeMassnahmeAufzuhebenArt11Abs3
      ⟨true, .gerichtlichFestgelegt 14, false, 14, some false⟩ = .nein ∧
    vorlaeufigeMassnahmeAufzuhebenArt11Abs3
      ⟨true, .gerichtlichFestgelegt 14, false, 15, some false⟩ = .ja ∧
    -- Verspätete Klageerhebung (Tag 40 > Tag 31 trotz `hauptsacheEingeleitet = true`) → versäumt (`.ja`),
    -- fristgerechte Einleitung am Tag 31 → nicht versäumt (`.nein`)
    vorlaeufigeMassnahmeAufzuhebenArt11Abs3
      ⟨true, .gesetzlicheAuffangfrist 28, true, 40, some false⟩ = .ja ∧
    vorlaeufigeMassnahmeAufzuhebenArt11Abs3
      ⟨true, .gesetzlicheAuffangfrist 28, true, 31, some false⟩ = .nein ∧
    -- Ohne Antrag des Antragsgegners keine Aufhebung nach Art. 11 Abs. 3
    vorlaeufigeMassnahmeAufzuhebenArt11Abs3
      ⟨false, .gesetzlicheAuffangfrist 28, false, 40, some true⟩ = .nein := by
  decide

/-- Art. 11 Abs. 3 Buchst. a: Struktursatz — die gesetzliche Auffangfrist unterschreitet niemals
    31 Kalendertage und niemals die tatsächliche Kalenderdauer der 20 Arbeitstage. -/
theorem art11_3_a_auffangfrist_ge_beide (kt20AT : Nat) :
    effektiveHauptsacheFristKalendertage (.gesetzlicheAuffangfrist kt20AT) ≥ 31 ∧
    effektiveHauptsacheFristKalendertage (.gesetzlicheAuffangfrist kt20AT) ≥ kt20AT := by
  simp [effektiveHauptsacheFristKalendertage, auffangfristKalendertageArt11Abs3]
  omega

/-- Art. 13 Abs. 3: Nachweis der Lesarten-Divergenz im ErwG-29-Fall (ursprünglich gutgläubiger
    Erwerb, spätere Mitteilung durch Inhaber → Kenntnis bei künftiger Nutzung) sowie exakte
    beidseitige Lizenzgebühren-Obergrenze (`1000` vs. `1001`) nach Art. 13 Abs. 3 UAbs. 2. -/
theorem art13_3_abfindung_lesarten_und_lizenzgrenze :
    let fallErwG29 : AbfindungLageArt13Abs3 :=
      ⟨true, some true, some false, some true, some true, true, 1000, 1000⟩
    let fallUeberLizenz : AbfindungLageArt13Abs3 :=
      ⟨true, some true, some false, some true, some true, true, 1001, 1000⟩
    -- Divergenz im ErwG-29-Szenario: Wortlaut sperrt Abfindung, ErwG-29-Lesart eröffnet sie!
    abfindungZulaessigArt13Abs3 .wortlautNutzungOderOffenlegung fallErwG29 = .nein ∧
    abfindungZulaessigArt13Abs3 .teleologischErwG29UrspruenglicherErwerb fallErwG29 = .ja ∧
    -- Beidseitige Lizenzgebühren-Obergrenze (Art. 13 Abs. 3 UAbs. 2): 1000 zulässig, 1001 unzulässig
    abfindungObergrenzeEingehaltenArt13Abs3 1000 1000 = true ∧
    abfindungObergrenzeEingehaltenArt13Abs3 1001 1000 = false ∧
    abfindungZulaessigArt13Abs3 .teleologischErwG29UrspruenglicherErwerb fallUeberLizenz = .nein := by
  decide

/-- Art. 14 Abs. 1–2: Verschuldensschwelle (`.offen` bei ungeklärtem Kennenmüssen), beidseitige
    Mindestgrenze der Lizenzanalogie (`999` vs. `1000`) sowie wirksame Einbindung des
    Arbeitnehmer-Haftungsprivilegs nach Art. 14 Abs. 1 UAbs. 2 (`.offen`, sobald eine nationale
    Haftungsbegrenzung bei nicht vorsätzlichem Handeln greift). -/
theorem art14_schadensersatz_und_arbeitnehmerprivileg :
    -- Pauschalbetrag Lizenzanalogie: exakt 1000 zulässig, 999 unterschreitet Mindestbetrag
    schadensersatzZulaessigArt14
      ⟨true, .ja, true, none, false, none, false, .pauschalbetragLizenzanalogie (some true) 1000 1000⟩ = .ja ∧
    schadensersatzZulaessigArt14
      ⟨true, .ja, true, none, false, none, false, .pauschalbetragLizenzanalogie (some true) 999 1000⟩ = .nein ∧
    -- Kennenmüssen ungeklärt → ehrlich `.offen`
    schadensersatzZulaessigArt14
      ⟨true, .ja, false, none, false, none, false, .tatsaechlicherSchaden (some true)⟩ = .offen ∧
    -- Arbeitnehmer-Haftungsbegrenzung (Art. 14 Abs. 1 UAbs. 2): nur ohne Vorsatz zulässig
    arbeitnehmerHaftungsbegrenzungZulaessigArt14 true (some false) = .ja ∧
    arbeitnehmerHaftungsbegrenzungZulaessigArt14 true (some true) = .nein ∧
    arbeitnehmerHaftungsbegrenzungZulaessigArt14 true none = .offen ∧
    -- Einbindung in `schadensersatzZulaessigArt14`: nicht vorsätzlicher Arbeitnehmer mit nationaler
    -- Begrenzung → `.offen`; bei Vorsatz oder ohne nationale Begrenzung → `.ja`
    schadensersatzZulaessigArt14
      ⟨true, .ja, false, some true, true, some false, true, .tatsaechlicherSchaden (some true)⟩ = .offen ∧
    schadensersatzZulaessigArt14
      ⟨true, .ja, false, some true, true, none, true, .tatsaechlicherSchaden (some true)⟩ = .offen ∧
    schadensersatzZulaessigArt14
      ⟨true, .ja, true, some true, true, some true, true, .tatsaechlicherSchaden (some true)⟩ = .ja ∧
    schadensersatzZulaessigArt14
      ⟨true, .ja, false, some true, true, some false, false, .tatsaechlicherSchaden (some true)⟩ = .ja := by
  decide

/-- Art. 7 Abs. 2, Art. 11 Abs. 5, Art. 15, Art. 16 und Art. 19 Abs. 1: Nicht-Leerheits-Zeugen,
    Asymmetrie der Zwangsgeldpflicht in Art. 16 UAbs. 2 sowie exakte beidseitige Umsetzungsgrenze
    `20180608` / `20180609` / `20180610`. -/
theorem art7_11_15_16_19_beispiele_und_grenzen :
    -- Art. 7 Abs. 2 Missbrauchsklage
    missbrauchsMassnahmenZulaessigArt7Abs2 ⟨true, some true, some true⟩ = .ja ∧
    missbrauchsMassnahmenZulaessigArt7Abs2 ⟨true, some true, none⟩ = .offen ∧
    missbrauchsMassnahmenZulaessigArt7Abs2 ⟨false, some true, some true⟩ = .nein ∧
    -- Art. 11 Abs. 5 Schadensersatz nach Aufhebung
    schadensersatzNachArt11Abs5Zulaessig ⟨true, true, false, false, some true⟩ = .ja ∧
    schadensersatzNachArt11Abs5Zulaessig ⟨true, false, false, false, some true⟩ = .nein ∧
    -- Art. 15 Veröffentlichung: ohne Art.-9-Vertraulichkeit stets unzulässig
    veroeffentlichungZulaessigArt15 true false (some true) false none = .nein ∧
    veroeffentlichungZulaessigArt15 true true (some true) true none = .offen ∧
    veroeffentlichungZulaessigArt15 true true (some true) true (some true) = .ja ∧
    -- Art. 16 UAbs. 2: Zwangsgeldpflicht für Art. 10 und 12, nicht für Art. 9
    wiederholtesZwangsgeldZwingendVorgesehenArt16 .vertraulichkeitArt9 = false ∧
    wiederholtesZwangsgeldZwingendVorgesehenArt16 .vorlaeufigeMassnahmeArt10 = true ∧
    wiederholtesZwangsgeldZwingendVorgesehenArt16 .endgueltigeMassnahmeArt12 = true ∧
    -- Art. 19 Abs. 1: Umsetzungsfrist 9. Juni 2018 (am 9.6. noch laufend, ab 10.6. abgelaufen)
    umsetzungsfristAbgelaufenArt19 20180608 = false ∧
    umsetzungsfristAbgelaufenArt19 20180609 = false ∧
    umsetzungsfristAbgelaufenArt19 20180610 = true := by
  decide

end EuLawLean.Geschaeftsgeheimnisse
