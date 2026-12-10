import EuLawLean.DSM.GeltungUndTdmAusnahmen
import EuLawLean.ECommerce.VertragsschlussUndDsaAbgrenzung
import EuLawLean.DSA.Haftung

/-!
# DSM-Urheberrechtsrichtlinie: Presseverleger-Leistungsschutzrecht und OCSSP-Haftungsregime (Art. 15–17, Art. 30 Abs. 1 UAbs. 2 RL (EU) 2019/790)

Rechtsakt: Richtlinie (EU) 2019/790 des Europäischen Parlaments und des Rates vom 17. April 2019
über das Urheberrecht und die verwandten Schutzrechte im digitalen Binnenmarkt (DSM-RL).

Fassungen und Zitierkonvention:
* **Alle operativen Artikel der RL (EU) 2019/790** (Art. 15–17, Art. 30 Abs. 1 UAbs. 2) werden
  streng nach der konsolidierten Fassung vom **17. 5. 2019** (`02019L0790-20190517`) zitiert.
* **Erwägungsgründe (`ErwG 55, 57, 58, 59, 65, 66, 67, 69, 70`)** werden ausschließlich nach der
  Amtsblatt-Erstfassung ABl. L 130 vom 17. 5. 2019, S. 92 (`32019L0790`) zitiert.
* **Cross-Act-Brücken:**
  - `EuLawLean.ECommerce.VertragsschlussUndDsaAbgrenzung` und `EuLawLean.DSA.Haftung` für die
    Verortung des Ausschlusses von Art. 14 Abs. 1 RL 2000/31/EG (Art. 17 Abs. 3 DSM-RL) vor und
    ab dem **17. 2. 2024** (Umleitung auf Art. 6 Abs. 1 DSA nach Art. 89 Abs. 2 VO (EU) 2022/2065
    und Unberührtheit des Urheberrechts nach Art. 2 Abs. 4 Buchst. b & ErwG 11 DSA, `32022R2065`).

Zentrale Text-, Sprach- und Systembefunde in diesem Modul:
* **Sprachfassungsabweichung (`S` & `G`) in Art. 17 Abs. 6 UAbs. 1 und Art. 30 Abs. 1 UAbs. 2
  (10-Mio.-EUR-Umsatzschwelle für neue OCSSP):**
  - Die **deutsche Fassung** (`02019L0790-20190517`) setzt in Art. 17 Abs. 6 UAbs. 1 und Art. 30
    Abs. 1 UAbs. 2 die Grenze inklusiv bei **„10 Mio. EUR nicht übersteigt“** (`≤ 10_000_000` EUR),
    spricht in ihrem eigenen **ErwG 66** (`32019L0790`) jedoch von **„weniger als 10 Mio. EUR“**!
  - Die übrigen verbindlichen Sprachfassungen (**EN** „below EUR 10 million“ / „less than EUR 10
    million“, **FR** „inférieur à 10 millions d'euros“, **IT** „inferiore a 10 milioni di EUR“,
    **NL** „minder dan 10 miljoen EUR“) normieren durchgängig eine strikte Grenze (`< 10_000_000`
    EUR). Bei exakt `10_000_000` EUR Jahresumsatz divergieren DE-Operativtext und EN/FR/ErwG 66
    (`LesartUmsatzschwelleArt17Abs6`)!
* **Kalenderjahres-Schutzfristensprung (`G`) in Art. 15 Abs. 4 UAbs. 1 (364-Tage-Cliff):**
  Weil die zweijährige Schutzdauer ab dem **1. Januar des auf die Veröffentlichung folgenden
  Jahres** läuft, genießt eine am `31. 12. 2021` veröffentlichte Presseveröffentlichung Schutz bis
  `31. 12. 2023` (2 Jahre + 1 Tag), eine einen Tag später am `1. 1. 2022` erschienene hingegen bis
  `31. 12. 2024` (3 volle Jahre — 364 Tage längerer Schutz!).
* **Sprach- und Textdetails in Art. 15 und Art. 17:**
  - In DE lautet Art. 15 Abs. 1 UAbs. 4 „sehr kurze **Auszüge**“, ErwG 58 dagegen „sehr kurze
    **Abschnitte**“ (EN einheitlich „very short extracts“, FR einheitlich „très courts extraits“).
  - In Art. 17 Abs. 3 UAbs. 1 verweist DE auf „den in **diesem Artikel** festgelegten Bedingungen“,
    während EN („laid down in **this Directive**“) und FR („fixées par **la présente directive**“)
    auf die gesamte Richtlinie verweisen (ohne materielle Abweichung).
  - Art. 17 Abs. 3 zitiert weiterhin den zum 17. 2. 2024 durch Art. 89 Abs. 1 DSA gestrichenen
    **Art. 14 Abs. 1 RL 2000/31/EG** — rechtlich aufgefangen durch Art. 89 Abs. 2 DSA (Umleitung
    auf Art. 6 Abs. 1 DSA) und Art. 2 Abs. 4 Buchst. b DSA (Unberührtheit der RL (EU) 2019/790).
* **Normspannung Art. 17 Abs. 4 Buchst. b–c vs. Art. 17 Abs. 7–8 & EuGH *Polen / Parlament und Rat*
  (Rs. C-401/19, Urt. v. 26. 4. 2022):**
  Der EuGH hat Art. 17 Abs. 4 Buchst. b und c a. E. nur unter streng grundrechtskonformer
  Auslegung (Art. 11 Charta) für gültig erklärt: Ein automatisches Vorab-Filtersystem, das
  rechtmäßige Nutzungen (insbesondere Zitat, Kritik, Rezension, Karikatur, Parodie, Pastiche nach
  Art. 17 Abs. 7) nicht zuverlässig von rechtswidrigen Inhalten unterscheiden kann, darf nicht zur
  Blockierung eingesetzt werden (`LesartFilterSpannungArt17`).

Lesarten:
* `LesartSehrKurzeAuszuegeArt15`:
  - `teleologischErwg58Wirksamkeit`: Ein kurzer Auszug fällt unter den Ausschluss des Art. 15
    Abs. 1 UAbs. 4, solange er die Wirksamkeit des Verlegerrechts / die Investitionsamortisation
    (ErwG 58) nicht beeinträchtigt (im Zweifel `.offen`).
  - `engNurEinzelneWoerterUndMinischnipsel`: Enge Auslegung — nur einzelne Wörter oder eindeutig
    unwesentliche Minischnipsel sind ausgeschlossen; jeder darüber hinausgehende Textauszug löst
    Art. 15 Abs. 1 aus.
* `LesartUmsatzschwelleArt17Abs6`:
  - `deWortlautNichtUebersteigt`: Deutscher Operativwortlaut (`≤ 10_000_000` EUR).
  - `enFrUnter10Mio`: EN/FR/IT/NL-Operativwortlaut und DE-ErwG 66 (`< 10_000_000` EUR).
* `LesartFilterSpannungArt17`:
  - `eughC401_19Grundrechtskonform`: Grundrechtskonforme Auslegung nach EuGH Rs. C-401/19 —
    Art. 17 Abs. 7 und Abs. 8 begrenzen Art. 17 Abs. 4 Buchst. b und c; ein ungenauer Filter darf
    rechtmäßige Inhalte (z. B. Parodie/Zitat) nicht ex ante sperren, und das Unterlassen einer
    überblockierenden Filterung begründet keine Haftung nach Abs. 4.
  - `striktWortlautVorabFilter`: Isolierte Wortlautlesart des Art. 17 Abs. 4 Buchst. b ohne
    Vorrang-Korrektur durch Art. 17 Abs. 7 — macht die echte Normkollision formal sichtbar.

Modelliert:
* **Art. 15 Abs. 1–5:** Presseverleger-Leistungsschutzrecht (Sitz in Mitgliedstaat, Online-Nutzung
  durch Dienst der Informationsgesellschaft, Ausschlüsse für private/nicht-kommerzielle
  Einzelnutzung, Hyperlinks, reine Fakten und einzelne Wörter / sehr kurze Auszüge mit `Lesart`,
  Nicht-Beeinträchtigungsregeln gegenüber Urhebern, Drittlizenznehmern und Gemeinfreiheit nach
  Abs. 2, 2-Jahres-Frist ab 1. Januar des Folgejahres + Stichtag 6. 6. 2019 nach Abs. 4,
  angemessene Urheberbeteiligung nach Abs. 5).
* **Art. 17 Abs. 1–2:** Öffentliche Wiedergabe durch OCSSP und Erlaubniserstreckung auf
  nicht-gewerbliche oder nicht-erhebliche Einnahmen erzielende Nutzerhandlungen (exaktes „oder“).
* **Art. 17 Abs. 3:** Ausschluss des Art. 14 Abs. 1 RL 2000/31/EG / Art. 6 Abs. 1 DSA im
  Anwendungsbereich des Art. 17 samt Cross-Act-Brücke zu `EuLawLean.ECommerce` und `EuLawLean.DSA`
  vor und ab dem `17. 2. 2024` (und Unberührtheit außerhalb der DSM-RL nach Abs. 3 UAbs. 2).
* **Art. 17 Abs. 4–5:** Kumulative Freistellungsvoraussetzungen (Buchst. a, b, c) unter
  Berücksichtigung von Verhältnismäßigkeit (Abs. 5), ErwG 62 (Piraterie-Ausschluss) und ErwG 66
  (Bereitstellung einschlägiger Informationen durch Rechteinhaber).
* **Art. 17 Abs. 6:** Startup-Sonderregime (`< 3` Jahre / `< 36` Monate, `10 Mio. EUR` mit
  DE-vs.-EN/FR-`Lesart`, Zusatzpflicht Notice-and-Staydown ab `> 5 Mio.` monatlichen Besuchern
  ohne proaktive Abs.-4-Buchst.-b-Pflicht, Umgehungssperre nach ErwG 67).
* **Art. 17 Abs. 7–8:** Zwingende Nutzer-Schranken (Zitat, Kritik, Rezension, Karikatur, Parodie,
  Pastiche), Verbot allgemeiner Überwachungspflichten und EuGH-C-401/19-Filterspannung.
* **Art. 17 Abs. 9:** Beschwerde- und Rechtsbehelfsverfahren mit menschlicher Überprüfung,
  außergerichtlicher Beilegung, Gerichtszugang, Datenschutzbindung und AGB-Informationspflicht.

Nicht modelliert:
* Nationaler Umsetzungsmechanismus für die Verlegerbeteiligung am gerechten Ausgleich (Art. 16,
  nur wörtlich zitiert), Interessenträgerdialog und Kommissionsleitlinien (Art. 17 Abs. 10) sowie
  nationale „Mutmaßlich-erlaubt“-Bagatellgrenzen (z. B. deutsches UrhDaG §§ 9–11).
* Einzelfallwertungen wie „alle Anstrengungen“, „hohe branchenübliche Standards“, „hinreichend
  begründeter Hinweis“, „unverzüglich“, „erhebliche Einnahmen“ oder „angemessener Anteil“: diese
  werden ausnahmslos über `Ergebnis` (`.ja` / `.nein` / `.offen`) übergeben.
-/

namespace EuLawLean.DSM

open EuLawLean

/-! ## Wörtliche Zitate — Operative Artikel (`02019L0790-20190517`) -/

def art15_1 : Zitat := zitat "02019L0790-20190517" "Art. 15 Abs. 1"
  "Die Mitgliedstaaten legen Bestimmungen fest, mit denen Presseverlage mit Sitz in einem \
  Mitgliedstaat die in Artikel 2 und Artikel 3 Absatz 2 der Richtlinie 2001/29/EG genannten Rechte \
  für die Online-Nutzung ihrer Presseveröffentlichungen durch Anbieter von Diensten der \
  Informationsgesellschaft erhalten. Die in Unterabsatz 1 vorgesehenen Rechte gelten nicht für die \
  private oder nicht-kommerzielle Nutzung von Presseveröffentlichungen durch einzelne Nutzer. Der \
  nach Unterabsatz 1 gewährte Schutz gilt nicht für das Setzen von Hyperlinks. Die in Unterabsatz \
  1 vorgesehenen Rechte gelten nicht für die Nutzung einzelner Wörter oder sehr kurzer Auszüge aus \
  einer Presseveröffentlichung."

def art15_2 : Zitat := zitat "02019L0790-20190517" "Art. 15 Abs. 2"
  "Die in Absatz 1 vorgesehenen Rechte lassen die im Unionsrecht festgelegten Rechte von Urhebern \
  und sonstigen Rechteinhabern an den in einer Presseveröffentlichung enthaltenen Werken und \
  sonstigen Schutzgegenständen unberührt und beeinträchtigen diese Rechte in keiner Weise. Die in \
  Absatz 1 vorgesehenen Rechte dürfen nicht zum Nachteil dieser Urheber und sonstigen \
  Rechteinhaber geltend gemacht werden und dürfen diesen insbesondere nicht das Recht nehmen, ihre \
  Werke und sonstigen Schutzgegenstände unabhängig von der Presseveröffentlichung zu verwerten, in \
  der sie enthalten sind. Ist ein Werk oder ein sonstiger Schutzgegenstand auf der Grundlage einer \
  nicht ausschließlichen Lizenz in einer Presseveröffentlichung enthalten, so dürfen die in Absatz \
  1 vorgesehenen Rechte nicht zu dem Zweck geltend gemacht werden, die Nutzung durch andere \
  berechtigte Nutzer zu untersagen. Die in Absatz 1 vorgesehenen Rechte dürfen nicht zu dem Zweck \
  geltend gemacht werden, die Nutzung von Werken oder sonstigen Schutzgegenständen, deren \
  Schutzdauer abgelaufen ist, zu untersagen."

def art15_4 : Zitat := zitat "02019L0790-20190517" "Art. 15 Abs. 4"
  "Die in Absatz 1 vorgesehenen Rechte erlöschen zwei Jahre nach der Veröffentlichung der \
  Presseveröffentlichung. Die Berechnung dieser Zeitspanne erfolgt ab dem 1. Januar des auf den \
  Tag der Veröffentlichung der Presseveröffentlichung folgenden Jahres. Absatz 1 findet keine \
  Anwendung auf Presseveröffentlichungen, deren erstmalige Veröffentlichung vor dem 6. Juni 2019 \
  erfolgt."

def art15_5 : Zitat := zitat "02019L0790-20190517" "Art. 15 Abs. 5"
  "Die Mitgliedstaaten sehen vor, dass Urheber der in einer Presseveröffentlichung enthaltenen \
  Werke einen angemessenen Anteil der Einnahmen erhalten, die die Presseverlage aus der Nutzung \
  ihrer Presseveröffentlichungen durch Anbieter von Diensten der Informationsgesellschaft erhalten."

def art16 : Zitat := zitat "02019L0790-20190517" "Art. 16"
  "Die Mitgliedstaaten können festlegen, dass für den Fall, dass ein Urheber einem Verleger ein \
  Recht übertragen oder ihm eine Lizenz erteilt hat, diese Übertragung oder Lizenzierung eine \
  hinreichende Rechtsgrundlage für den Anspruch des Verlegers auf einen Anteil am Ausgleich für \
  die jeweilige Nutzung des Werkes im Rahmen einer Ausnahme oder Beschränkung für das übertragene \
  oder lizenzierte Recht darstellt."

def art17_1 : Zitat := zitat "02019L0790-20190517" "Art. 17 Abs. 1"
  "Die Mitgliedstaaten sehen vor, dass ein Diensteanbieter für das Teilen von Online-Inhalten eine \
  Handlung der öffentlichen Wiedergabe oder eine Handlung der öffentlichen Zugänglichmachung für \
  die Zwecke dieser Richtlinie vornimmt, wenn er der Öffentlichkeit Zugang zu von seinen Nutzern \
  hochgeladenen urheberrechtlich geschützten Werken oder sonstigen Schutzgegenständen verschafft. \
  Ein Diensteanbieter für das Teilen von Online-Inhalten muss deshalb die Erlaubnis von den in \
  Artikel 3 Absatz 1 und 2 der Richtlinie 2001/29/EG genannten Rechteinhabern einholen, etwa durch \
  den Abschluss einer Lizenzvereinbarung, damit er Werke oder sonstige Schutzgegenstände \
  öffentlich wiedergeben oder öffentlich zugänglich machen darf."

def art17_2 : Zitat := zitat "02019L0790-20190517" "Art. 17 Abs. 2"
  "Die Mitgliedstaaten sehen vor, dass eine von einem Diensteanbieter für das Teilen von \
  Online-Inhalten — zum Beispiel durch Abschluss einer Lizenzvereinbarung — eingeholte Erlaubnis \
  auch für Handlungen gilt, die von Nutzern von Diensten ausgeführt werden und die in den \
  Geltungsbereich des Artikels 3 der Richtlinie 2001/29/EG fallen, sofern diese Nutzer nicht auf \
  der Grundlage einer gewerblichen Tätigkeit handeln oder mit ihrer Tätigkeit keine erheblichen \
  Einnahmen erzielen."

def art17_3 : Zitat := zitat "02019L0790-20190517" "Art. 17 Abs. 3"
  "Nimmt ein Diensteanbieter für das Teilen von Online-Inhalten eine Handlung der öffentlichen \
  Wiedergabe oder der öffentlichen Zugänglichmachung unter den in diesem Artikel festgelegten \
  Bedingungen vor, so findet die Beschränkung der Verantwortlichkeit nach Artikel 14 Absatz 1 der \
  Richtlinie 2000/31/EG auf die in diesem Artikel beschriebenen Situationen keine Anwendung. \
  Unterabsatz 1 des vorliegenden Absatzes lässt die mögliche Anwendung von Artikel 14 Absatz 1 der \
  Richtlinie 2000/31/EG auf die Anbieter derartiger Dienste für Zwecke außerhalb des \
  Geltungsbereichs dieser Richtlinie unberührt."

def art17_4 : Zitat := zitat "02019L0790-20190517" "Art. 17 Abs. 4"
  "Wird die Erlaubnis nicht erteilt, so ist der Diensteanbieter für das Teilen von Online-Inhalten \
  für nicht erlaubte Handlungen der öffentlichen Wiedergabe, einschließlich der öffentlichen \
  Zugänglichmachung, urheberrechtlich geschützter Werke oder sonstiger Schutzgegenstände \
  verantwortlich, es sei denn, der Anbieter dieser Dienste erbringt den Nachweis, dass er a) alle \
  Anstrengungen unternommen hat, um die Erlaubnis einzuholen; und b) nach Maßgabe hoher \
  branchenüblicher Standards für die berufliche Sorgfalt alle Anstrengungen unternommen hat, um \
  sicherzustellen, dass bestimmte Werke und sonstige Schutzgegenstände, zu denen die Rechteinhaber \
  den Anbietern dieser Dienste einschlägige und notwendige Informationen bereitgestellt haben, \
  nicht verfügbar sind; und in jedem Fall c) nach Erhalt eines hinreichend begründeten Hinweises \
  von den Rechteinhabern unverzüglich gehandelt hat, um den Zugang zu den entsprechenden Werken \
  oder sonstigen Schutzgegenständen zu sperren bzw. die entsprechenden Werke oder sonstigen \
  Schutzgegenstände von seinen Internetseiten zu entfernen, und alle Anstrengungen unternommen \
  hat, um gemäß Buchstabe b das künftige Hochladen dieser Werke oder sonstigen Schutzgegenstände \
  zu verhindern."

def art17_5 : Zitat := zitat "02019L0790-20190517" "Art. 17 Abs. 5"
  "Bei der Feststellung, ob der Diensteanbieter den in Absatz 4 festgelegten Verpflichtungen \
  nachgekommen ist, wird im Lichte des Grundsatzes der Verhältnismäßigkeit unter anderem Folgendes \
  berücksichtigt: a) die Art, das Publikum und der Umfang der Dienste sowie die Art der von den \
  Nutzern des Dienstes hochgeladenen Werke oder sonstigen Schutzgegenstände; und b) die \
  Verfügbarkeit geeigneter und wirksamer Mittel und die Kosten, die den Anbietern dieser Dienste \
  hierfür entstehen."

def art17_6_uabs1 : Zitat := zitat "02019L0790-20190517" "Art. 17 Abs. 6 UAbs. 1"
  "Die Mitgliedstaaten sehen vor, dass die Geltung der in Absatz 4 festgelegten Verantwortung für \
  neue Diensteanbieter für das Teilen von Online-Inhalten, deren Dienste der Öffentlichkeit in der \
  Union seit weniger als drei Jahren zur Verfügung stehen und deren Jahresumsatz, berechnet nach \
  der Empfehlung der Kommission 2003/361/EG ( 2 ), 10 Mio. EUR nicht übersteigt, darauf beschränkt \
  ist, Absatz 4 Buchstabe a einzuhalten und nach Erhalt eines hinreichend begründeten Hinweises \
  von den Rechteinhabern unverzüglich zu handeln, um den Zugang zu den entsprechenden Werken und \
  sonstigen Schutzgegenständen zu sperren bzw. die entsprechenden Werke und sonstigen \
  Schutzgegenstände von ihren Internetseiten zu entfernen."

def art17_6_uabs2 : Zitat := zitat "02019L0790-20190517" "Art. 17 Abs. 6 UAbs. 2"
  "Übersteigt — berechnet auf der Grundlage des vorausgegangenen Kalenderjahrs — die \
  durchschnittliche monatliche Anzahl unterschiedlicher Besucher der Internetseiten derartiger \
  Diensteanbieter 5 Mio., so müssen die Anbieter derartiger Dienste außerdem den Nachweis \
  erbringen, dass sie alle Anstrengungen unternommen haben, um das künftige Hochladen der \
  gemeldeten Werke und sonstigen Schutzgegenstände, zu denen die Rechteinhaber einschlägige und \
  notwendige Informationen bereitgestellt haben, zu verhindern."

def art17_7 : Zitat := zitat "02019L0790-20190517" "Art. 17 Abs. 7"
  "Die Zusammenarbeit zwischen den Diensteanbietern für das Teilen von Online-Inhalten und den \
  Rechteinhabern darf nicht bewirken, dass von Nutzern hochgeladene Werke oder sonstige \
  Schutzgegenstände, bei denen kein Verstoß gegen das Urheberrecht oder verwandte Schutzrechte \
  vorliegt, nicht verfügbar sind, und zwar auch dann, wenn die Nutzung eines Werkes oder sonstigen \
  Schutzgegenstandes im Rahmen einer Ausnahme oder Beschränkung erlaubt ist. Die Mitgliedstaaten \
  stellen sicher, dass sich alle Nutzer, die nutzergenerierte Inhalte auf Diensten für das Teilen \
  von Online-Inhalten hochladen oder auf Diensten für das Teilen von Online-Inhalten zugänglich \
  machen, in jedem Mitgliedstaat auf jede der folgenden Ausnahmen oder Beschränkungen stützen \
  können: a) Zitate, Kritik und Rezensionen; b) Nutzung zum Zwecke von Karikaturen, Parodien oder \
  Pastiches."

def art17_8 : Zitat := zitat "02019L0790-20190517" "Art. 17 Abs. 8"
  "Die Anwendung dieses Artikels darf nicht zu einer Pflicht zur allgemeinen Überwachung führen."

def art17_9_beschwerde : Zitat := zitat "02019L0790-20190517" "Art. 17 Abs. 9"
  "Im Rahmen des in Unterabsatz 1 vorgesehenen Verfahrens eingereichte Beschwerden sind \
  unverzüglich zu bearbeiten, und Entscheidungen über die Sperrung des Zugangs zu hochgeladenen \
  Inhalten bzw. über die Entfernung hochgeladener Inhalte sind einer von Menschen durchgeführten \
  Überprüfung zu unterziehen. Die Mitgliedstaaten gewährleisten zudem, dass zur Beilegung von \
  Streitigkeiten außergerichtliche Rechtsbehelfsverfahren zur Verfügung stehen."

def art30_1_uabs2 : Zitat := zitat "02019L0790-20190517" "Art. 30 Abs. 1 UAbs. 2"
  "Die Kommission bewertet bis zum 7. Juni 2024 die Auswirkungen der besonderen Verantwortlichkeit \
  nach Artikel 17, die nach Maßgabe von Artikel 17 Absatz 6 für Diensteanbieter für das Teilen von \
  Online-Inhalten gilt, deren Jahresumsatz 10 Mio. EUR nicht übersteigt und deren Dienste der \
  Öffentlichkeit in der Union seit weniger als drei Jahren zur Verfügung stehen, und ergreift \
  anhand der Ergebnisse ihrer Bewertung erforderlichenfalls entsprechende Maßnahmen."

/-! ## Wörtliche Zitate — Erwägungsgründe (`32019L0790`) & DSA-Brücke (`32022R2065`) -/

def erwg55_sitz_presseverlag : Zitat := zitat "32019L0790" "ErwG 55"
  "Der Rechtsschutz für Presseveröffentlichungen gemäß der vorliegenden Richtlinie sollte für in \
  einem Mitgliedstaat ansässige Verlage gelten, die ihren satzungsmäßigen Sitz, ihre \
  Hauptverwaltung oder ihre Hauptniederlassung in der Union haben."

def erwg57_reine_fakten : Zitat := zitat "32019L0790" "ErwG 57"
  "Die Rechte der Presseverlage gelten nicht für die Verwendung von Hyperlinks. Sie gelten \
  außerdem nicht für in Presseveröffentlichungen angeführte reine Fakten."

def erwg58_sehr_kurze_abschnitte : Zitat := zitat "32019L0790" "ErwG 58"
  "Angesichts der umfassenden Kumulierung und Nutzung von Presseveröffentlichungen durch Anbieter \
  von Diensten der Informationsgesellschaft ist es wichtig, dass der Ausschluss von sehr kurzen \
  Abschnitten so interpretiert wird, dass die Wirksamkeit der in der vorliegenden Richtlinie \
  festgelegten Rechte nicht beeinträchtigt wird."

def erwg66_umsatz_weniger_als_10_mio : Zitat := zitat "32019L0790" "ErwG 66"
  "Insbesondere sollte die besondere Regelung für neue Diensteanbietern für das Teilen von \
  Online-Inhalten mit einem Jahresumsatz von weniger als 10 Mio. EUR, deren durchschnittliche Zahl \
  der einmaligen monatlichen Besucher in der Union 5 Mio. nicht übersteigt, die Verfügbarkeit von \
  Rechtsbehelfen nach Unionsrecht und nationalem Recht nicht beeinträchtigen."

def erwg67_keine_umgehung_startup : Zitat := zitat "32019L0790" "ErwG 67"
  "Insbesondere sollte sie nicht für neu gegründete Dienste oder für Dienste gelten, die unter \
  einem neuen Namen angeboten werden, jedoch die Tätigkeit eines bereits bestehenden \
  Diensteanbieters für das Teilen von Online-Inhalten fortführen, dem diese Regelung nicht oder \
  nicht mehr zugutekommt."

def dsa_art2_4_b : Zitat := zitat "32022R2065" "Art. 2 Abs. 4 Buchst. b"
  "Diese Verordnung lässt die Vorschriften anderer Rechtsakte der Union unberührt, die andere \
  Aspekte der Erbringung von Vermittlungsdiensten im Binnenmarkt regeln oder diese Verordnung \
  präzisieren und ergänzen, insbesondere folgende: a) die Richtlinie 2010/13/EU, b) die \
  Unionsvorschriften auf dem Gebiet des Urheberrechts und der verwandten Schutzrechte,"

def dsa_erwg11_dsm_unberuehrt : Zitat := zitat "32022R2065" "ErwG 11"
  "Es sollte präzisiert werden, dass diese Verordnung das Unionsrecht über das Urheberrecht und \
  verwandte Schutzrechte – insbesondere die Richtlinien 2001/29/EG (21), 2004/48/EG (22) und (EU) \
  2019/790 (23) des Europäischen Parlaments und des Rates, in dem bestimmte Vorschriften und \
  Verfahren festgelegt sind, die unberührt bleiben sollten – nicht berührt."

/-! ## Art. 15: Schutz von Presseveröffentlichungen im Hinblick auf die Online-Nutzung -/

/-- Stichtag nach Art. 15 Abs. 4 UAbs. 2 (erstmalige Veröffentlichung vor dem **6. 6. 2019**
    unterfällt Art. 15 Abs. 1 nicht). -/
def stichtagArt15Abs4Rueckwirkung : DatumZahl := 20190606

/-- Art der genutzten Teile oder Handlungen an einer Presseveröffentlichung (Art. 15 Abs. 1, ErwG 57–58). -/
inductive NutzungsArtPresseArt15 where
  /-- Ganze Presseveröffentlichung oder vollständiger Artikel. -/
  | ganzeVeroeffentlichungOderArtikel
  /-- Substantieller / längerer Auszug aus einer Presseveröffentlichung. -/
  | laengererAuszug
  /-- Sehr kurzer Auszug (z. B. kurzes Snippet / Überschrift + Anriss; ErwG 58). -/
  | sehrKurzerAuszug
  /-- Bloße einzelne Wörter (Art. 15 Abs. 1 UAbs. 4). -/
  | einzelneWoerter
  /-- Bloßes Setzen eines Hyperlinks (Art. 15 Abs. 1 UAbs. 3). -/
  | hyperlink
  /-- Reine Fakten ohne journalistische Übernahme (ErwG 57). -/
  | reineFakten
deriving DecidableEq, Repr

/-- Auslegungslesart zur Unschärfe des Begriffs „sehr kurze Auszüge“ (Art. 15 Abs. 1 UAbs. 4
    i. V. m. ErwG 58). -/
inductive LesartSehrKurzeAuszuegeArt15 where
  /-- Teleologische Lesart nach ErwG 58: Sehr kurze Auszüge bleiben schutzfrei, solange die
      Wirksamkeit des Verlegerrechts (Investitionsschutz) nicht beeinträchtigt wird. -/
  | teleologischErwg58Wirksamkeit
  /-- Enge Wortlaut- und Investitionsschutzlesart: Bei einem über bloße einzelne Wörter
      hinausgehenden Textauszug greift der Schutz, sofern nicht eindeutig ein harmloser
      Minischnipsel vorliegt (`wirksamkeitNichtBeeintraechtigt = .ja` reicht nicht aus, wenn
      der Auszug eigenständigen Informationswert hat). -/
  | engWirksamkeitsSchutz
deriving DecidableEq, Repr

/-- Kalenderjahr aus einer JJJJMMTT-DatumZahl extrahieren. -/
def jahrAusDatum (d : DatumZahl) : Nat := d / 10000

/-- Art. 15 Abs. 4 UAbs. 1: Letzter Schutztag einer Presseveröffentlichung, die im Jahr
    `veroeffentlichungsJahr` veröffentlicht wurde: 2 Jahre gerechnet ab dem **1. Januar des
    Folgejahres** → Schutz endet mit Ablauf des **31. Dezember des übernächsten Jahres**
    (`(veroeffentlichungsJahr + 2) * 10000 + 1231`). -/
def schutzEndeDatumArt15Abs4 (veroeffentlichungsJahr : Nat) : DatumZahl :=
  (veroeffentlichungsJahr + 2) * 10000 + 1231

/-- Art. 15 Abs. 4: Ist die Presseveröffentlichung am `nutzungsDatum` zeitlich geschützt?
    * Erstmalige Veröffentlichung `< 20190606` → `false` (Rückwirkungsausnahme UAbs. 2).
    * Nutzung vor erstmaliger Veröffentlichung → `false`.
    * Sonst geschützt, solange `nutzungsDatum ≤ schutzEndeDatumArt15Abs4 (jahrAusDatum erstVeroeffentlichung)`. -/
def zeitlichGeschuetztArt15Abs4 (erstVeroeffentlichung : DatumZahl) (nutzungsDatum : DatumZahl) : Bool :=
  erstVeroeffentlichung ≥ stichtagArt15Abs4Rueckwirkung &&
  nutzungsDatum ≥ erstVeroeffentlichung &&
  nutzungsDatum ≤ schutzEndeDatumArt15Abs4 (jahrAusDatum erstVeroeffentlichung)

/-- Sachverhalt für die Prüfung des Presseverleger-Leistungsschutzrechts nach Art. 15 Abs. 1 & 4. -/
structure PresseNutzungArt15Lage where
  /-- Liegt eine Presseveröffentlichung nach Art. 2 Nr. 4 vor? -/
  presseveroeffentlichung : PresseveroeffentlichungLage
  /-- Hat der Presseverlag seinen Sitz (Hauptverwaltung / Hauptniederlassung, ErwG 55) in einem Mitgliedstaat? -/
  verlagMitSitzInMitgliedstaat : Bool
  /-- Handelt es sich um eine Online-Nutzung durch einen Anbieter eines Dienstes der Informationsgesellschaft? -/
  onlineNutzungDurchIssAnbieter : Ergebnis
  /-- Handelt es sich um private oder nicht-kommerzielle Nutzung durch einzelne Nutzer (UAbs. 2)? -/
  privateOderNichtKommerzielleEinzelnutzung : Ergebnis
  /-- Art der genutzten Teile / Handlung. -/
  nutzungsArt : NutzungsArtPresseArt15
  /-- Bei `sehrKurzerAuszug`: Beeinträchtigt die Nutzung die Wirksamkeit des Verlegerrechts nach
      ErwG 58 (`.ja` = beeinträchtigt Wirksamkeit → Schutz greift; `.nein` = beeinträchtigt nicht;
      `.offen` = ungeklärt)? -/
  beeintraechtigtWirksamkeitErwg58 : Ergebnis
  /-- Datum der erstmaligen Veröffentlichung (JJJJMMTT). -/
  erstVeroeffentlichungDatum : DatumZahl
  /-- Datum der Online-Nutzung (JJJJMMTT). -/
  nutzungsDatum : DatumZahl
  /-- Greift eine der nach Art. 15 Abs. 3 sinngemäß anwendbaren Schranken (z. B. Zitat nach Art. 5 Abs. 3 Buchst. d RL 2001/29/EG)? -/
  schrankeNachArt15Abs3Greift : Ergebnis
deriving Repr

/-- Art. 15 Abs. 1, 3 und 4: Greift das Presseverleger-Leistungsschutzrecht für die konkrete
    Online-Nutzung? -/
def presseverlegerRechtGreiftArt15 (lesart : LesartSehrKurzeAuszuegeArt15)
    (l : PresseNutzungArt15Lage) : Ergebnis :=
  if !l.verlagMitSitzInMitgliedstaat then .nein
  else if !zeitlichGeschuetztArt15Abs4 l.erstVeroeffentlichungDatum l.nutzungsDatum then .nein
  else
    let nutzungsArtErfasst : Ergebnis :=
      match l.nutzungsArt with
      | .ganzeVeroeffentlichungOderArtikel | .laengererAuszug => .ja
      | .hyperlink | .einzelneWoerter | .reineFakten => .nein
      | .sehrKurzerAuszug =>
        match lesart with
        | .teleologischErwg58Wirksamkeit => l.beeintraechtigtWirksamkeitErwg58
        | .engWirksamkeitsSchutz =>
          match l.beeintraechtigtWirksamkeitErwg58 with
          | .ja => .ja
          | .nein => .offen
          | .offen => .offen
    ergebnisAlle [
      istPresseveroeffentlichungArt2Nr4 l.presseveroeffentlichung,
      l.onlineNutzungDurchIssAnbieter,
      ergebnisNicht l.privateOderNichtKommerzielleEinzelnutzung,
      nutzungsArtErfasst,
      ergebnisNicht l.schrankeNachArt15Abs3Greift
    ]

/-- Konstellationen des Art. 15 Abs. 2 (unzulässige Geltendmachung des Verlegerrechts). -/
inductive ZielDerGeltendmachungArt15Abs2 where
  /-- Gegenüber einem nicht berechtigten Anbieter eines Dienstes der Informationsgesellschaft. -/
  | unberechtigterIssAnbieter
  /-- Gegenüber dem Urheber oder sonstigen Rechteinhaber eines enthaltenen Werks (Abs. 2 Satz 2). -/
  | urheberOderRechteinhaberDesWerks
  /-- Gegenüber einem anderen berechtigten Nutzer bei nicht-ausschließlicher Lizenz (Abs. 2 Satz 3). -/
  | andererBerechtigterNichtAusschliesslicherNutzer
  /-- Zur Untersagung der Nutzung gemeinfreier Werke nach Ablauf der Schutzdauer (Abs. 2 Satz 4). -/
  | nutzungGemeinfreiesWerk
deriving DecidableEq, Repr

/-- Art. 15 Abs. 2: Darf das Presseverlegerrecht in der jeweiligen Konstellation geltend gemacht werden? -/
def geltendmachungZulaessigArt15Abs2 : ZielDerGeltendmachungArt15Abs2 → Bool
  | .unberechtigterIssAnbieter => true
  | _ => false

/-- Art. 15 Abs. 5: Hat ein Urheber eines in einer geschützten Presseveröffentlichung enthaltenen
    Werks Anspruch auf einen angemessenen Anteil der vom Presseverlag erzielten Online-Einnahmen? -/
def urheberBeteiligungsAnspruchArt15Abs5 (werkInPresseveroeffentlichungEnthalten : Bool)
    (verlagErhaeltOnlineEinnahmenVonIss : Ergebnis) : Ergebnis :=
  ergebnisUnd (vonBool werkInPresseveroeffentlichungEnthalten) verlagErhaeltOnlineEinnahmenVonIss

/-! ## Art. 17: Nutzung geschützter Inhalte durch OCSSP -/

/-- Art. 17 Abs. 1: Nimmt ein OCSSP eine Handlung der öffentlichen Wiedergabe bzw.
    öffentlichen Zugänglichmachung vor, für die er eine Erlaubnis einholen muss? -/
def ocsspOeffentlicheWiedergabeArt17Abs1 (istOcssp : Ergebnis)
    (verschafftOeffentlichkeitZugangZuNutzerUploads : Ergebnis) : Ergebnis :=
  ergebnisUnd istOcssp verschafftOeffentlichkeitZugangZuNutzerUploads

/-- Art. 17 Abs. 2: Erstreckt sich eine vom OCSSP eingeholte Erlaubnis (Lizenz) auch auf
    Handlungen von Nutzern nach Art. 3 RL 2001/29/EG?
    Wortlautexakt disjunktiv („nicht auf der Grundlage einer gewerblichen Tätigkeit handeln
    **oder** mit ihrer Tätigkeit keine erheblichen Einnahmen erzielen“)! -/
def erlaubnisErstrecktSichAufNutzerArt17Abs2 (ocsspHatErlaubnis : Ergebnis)
    (nutzerHandeltGewerblich : Ergebnis) (nutzerErzieltErheblicheEinnahmen : Ergebnis) : Ergebnis :=
  let privilegierterNutzer :=
    ergebnisOder (ergebnisNicht nutzerHandeltGewerblich)
      (ergebnisNicht nutzerErzieltErheblicheEinnahmen)
  ergebnisUnd ocsspHatErlaubnis privilegierterNutzer

/-- **Cross-Act-Brücke Art. 17 Abs. 3 DSM-RL ↔ `EuLawLean.ECommerce` & `EuLawLean.DSA.Haftung`:**
    Prüft, ob dem OCSSP das Hosting-Haftungsprivileg (bis `20240216`: Art. 14 Abs. 1 RL 2000/31/EG;
    ab `20240217`: umgeleitet auf Art. 6 Abs. 1 DSA nach Art. 89 Abs. 2 i. V. m. Art. 2 Abs. 4
    Buchst. b & ErwG 11 DSA) zugutekommt:
    * `imAnwendungsbereichArt17 = true` (öffentliche Wiedergabe/Zugänglichmachung durch OCSSP):
      **Zwingend `.nein`** nach Art. 17 Abs. 3 UAbs. 1 — auch für einen ansonsten völlig
      ahnungslosen Hosting-Anbieter (`DSA.ahnungslos`)!
    * `imAnwendungsbereichArt17 = false` (Zwecke außerhalb des Geltungsbereichs der DSM-RL,
      z. B. Persönlichkeitsrechtsverletzungen oder Produkt- und Verbraucherrecht):
      Art. 17 Abs. 3 UAbs. 2 lässt das Hosting-Privileg unberührt → direkte Delegation an
      `ECommerce.hostingHaftungsausschlussNachDatum datum hosting anspruch` (ab `20240217`
      identisch mit `DSA.haftungsausschlussArt6`). -/
def hostingPrivilegFuerOcsspArt17Abs3 (datum : DatumZahl) (imAnwendungsbereichArt17 : Bool)
    (hosting : DSA.Hosting) (anspruch : DSA.Anspruch) : Ergebnis :=
  if imAnwendungsbereichArt17 then .nein
  else ECommerce.hostingHaftungsausschlussNachDatum datum hosting anspruch

/-! ### Art. 17 Abs. 4–6: Regelregime, Verhältnismäßigkeit und Startup-Sonderregime -/

/-- Auslegungslesart zur 10-Mio.-EUR-Jahresumsatzschwelle des Art. 17 Abs. 6 UAbs. 1 (und Art. 30
    Abs. 1 UAbs. 2) — echte Sprachfassungsabweichung DE vs. EN/FR/IT/NL und DE-ErwG 66! -/
inductive LesartUmsatzschwelleArt17Abs6 where
  /-- Deutscher Operativwortlaut (Art. 17 Abs. 6 UAbs. 1 & Art. 30 Abs. 1 UAbs. 2):
      „10 Mio. EUR nicht übersteigt“ (`≤ 10_000_000` EUR). -/
  | deWortlautNichtUebersteigt
  /-- EN („below EUR 10 million“), FR („inférieur à 10 millions d'euros“), IT/NL sowie DE-ErwG 66
      („weniger als 10 Mio. EUR“): strikt `< 10_000_000` EUR. -/
  | enFrUnter10Mio
deriving DecidableEq, Repr

/-- Schwellenwertdaten eines OCSSP für das Startup-Sonderregime nach Art. 17 Abs. 6 (und ErwG 67). -/
structure OcsspProfilArt17Abs6 where
  /-- Anzahl voller Monate seit erstmaliger öffentlicher Verfügbarkeit des Dienstes in der Union
      (< 3 Jahre = `< 36` Monate). -/
  monateInDerUnion : Nat
  /-- Jahresumsatz in ganzen Euro nach Empfehlung 2003/361/EG. -/
  jahresumsatzEur : Nat
  /-- Durchschnittliche monatliche Anzahl unterschiedlicher Besucher in der Union (Vorjahr). -/
  monatlicheUnterschiedlicheBesucher : Nat
  /-- ErwG 67 (Missbrauchssperre): Führt der Dienst unter neuem Namen lediglich einen bestehenden
      OCSSP fort, dem Abs. 6 nicht oder nicht mehr zugutekommt? -/
  fortfuehrungBestehenderOcsspErwg67 : Ergebnis
deriving Repr

/-- Art. 17 Abs. 6 UAbs. 1: Erfüllt der OCSSP die Umsatzschwelle nach der jeweiligen Sprachlesart? -/
def umsatzschwelleArt17Abs6Erfuellt (lesart : LesartUmsatzschwelleArt17Abs6)
    (jahresumsatzEur : Nat) : Bool :=
  match lesart with
  | .deWortlautNichtUebersteigt => jahresumsatzEur ≤ 10_000_000
  | .enFrUnter10Mio => jahresumsatzEur < 10_000_000

/-- Art. 17 Abs. 6 UAbs. 1 & ErwG 67: Fällt der OCSSP unter das privilegierte Startup-Sonderregime? -/
def istNeuerOcsspArt17Abs6 (lesart : LesartUmsatzschwelleArt17Abs6)
    (p : OcsspProfilArt17Abs6) : Ergebnis :=
  let zeitUndUmsatzOk : Bool :=
    p.monateInDerUnion < 36 && umsatzschwelleArt17Abs6Erfuellt lesart p.jahresumsatzEur
  ergebnisUnd (vonBool zeitUndUmsatzOk) (ergebnisNicht p.fortfuehrungBestehenderOcsspErwg67)

/-- Art. 17 Abs. 6 UAbs. 2: Überschreitet der neue OCSSP die Besucherschwelle von 5 Mio.
    durchschnittlichen monatlichen unterschiedlichen Besuchern (`> 5_000_000`)? -/
def uebersteigt5MioBesucherArt17Abs6 (p : OcsspProfilArt17Abs6) : Bool :=
  p.monatlicheUnterschiedlicheBesucher > 5_000_000

/-- Sachverhalt zur Haftungsfreistellung eines OCSSP nach Art. 17 Abs. 4, 5 und 6. -/
structure OcsspHaftungsLageArt17 where
  /-- Profil für das Sonderregime nach Art. 17 Abs. 6. -/
  profil : OcsspProfilArt17Abs6
  /-- ErwG 62: Ist es der Hauptzweck des Anbieters, sich an Urheberrechtsverletzungen zu
      beteiligen oder sie zu erleichtern (Piraterie-Plattform)? -/
  hauptzweckUrheberrechtsverletzungErwg62 : Ergebnis
  /-- Abs. 4 Buchst. a: Alle Anstrengungen unternommen, um die Erlaubnis einzuholen
      (im Lichte der Verhältnismäßigkeit nach Abs. 5)? -/
  alleAnstrengungenErlaubnisAbs4a : Ergebnis
  /-- Haben die Rechteinhaber vorab einschlägige und notwendige Informationen bereitgestellt (ErwG 66)? -/
  vorabInfosDurchRechteinhaberBereitgestellt : Ergebnis
  /-- Abs. 4 Buchst. b: Nach hohen branchenüblichen Standards alle Anstrengungen zur
      Nichtverfügbarkeit der spezifizierten Werke (im Lichte des Abs. 5)? -/
  alleAnstrengungenNichtverfuegbarkeitAbs4b : Ergebnis
  /-- Hat der Rechteinhaber einen hinreichend begründeten Hinweis auf die Rechtsverletzung übermittelt? -/
  hinreichendBegruendeterHinweisErhalten : Ergebnis
  /-- Abs. 4 Buchst. c Teil 1 (Notice-and-Takedown): Unverzüglich Zugang gesperrt bzw. entfernt? -/
  unverzueglichGesperrtOderEntferntAbs4c1 : Ergebnis
  /-- Abs. 4 Buchst. c Teil 2 (Notice-and-Staydown): Alle Anstrengungen unternommen, um künftiges
      Hochladen der gemeldeten Werke (mit einschlägigen/notwendigen Infos) zu verhindern? -/
  alleAnstrengungenKuenftigesHochladenAbs4c2 : Ergebnis
deriving Repr

/-- Pflichterfüllung nach Buchst. b (nur erforderlich, wenn Rechteinhaber vorab einschlägige und
    notwendige Informationen bereitgestellt haben, ErwG 66). -/
def pflichtAbs4bErfuellt (l : OcsspHaftungsLageArt17) : Ergebnis :=
  ergebnisOder (ergebnisNicht l.vorabInfosDurchRechteinhaberBereitgestellt)
    l.alleAnstrengungenNichtverfuegbarkeitAbs4b

/-- Pflichterfüllung Notice-and-Takedown nach Buchst. c Teil 1 (nur ausgelöst bei hinreichend
    begründetem Hinweis). -/
def pflichtAbs4c1TakedownErfuellt (l : OcsspHaftungsLageArt17) : Ergebnis :=
  ergebnisOder (ergebnisNicht l.hinreichendBegruendeterHinweisErhalten)
    l.unverzueglichGesperrtOderEntferntAbs4c1

/-- Pflichterfüllung Notice-and-Staydown nach Buchst. c Teil 2 (ausgelöst bei hinreichend
    begründetem Hinweis und vorliegenden einschlägigen/notwendigen Informationen). -/
def pflichtAbs4c2StaydownErfuellt (l : OcsspHaftungsLageArt17) : Ergebnis :=
  ergebnisOder (ergebnisNicht l.hinreichendBegruendeterHinweisErhalten)
    l.alleAnstrengungenKuenftigesHochladenAbs4c2

/-- Art. 17 Abs. 4, 5 und 6 (ohne Erlaubnis): Ist der OCSSP von der Haftung für nicht erlaubte
    öffentliche Wiedergabe freigestellt?
    * Piraterie-Dienste (ErwG 62): zwingend `.nein`.
    * **Regelregime (Abs. 4):** kumulativ Buchst. a UND Buchst. b (soweit Vorab-Infos vorliegen)
      UND Buchst. c (Takedown + Staydown, soweit Hinweis vorliegt).
    * **Startup-Sonderregime (Abs. 6 UAbs. 1, `≤ 5 Mio.` Besucher):** nur Buchst. a UND Takedown
      (kein proaktives Abs. 4 Buchst. b, kein Staydown!).
    * **Startup-Sonderregime mit `> 5 Mio.` Besuchern (Abs. 6 UAbs. 2):** Buchst. a UND Takedown
      UND Staydown für gemeldete Werke — weiterhin KEIN proaktives Abs. 4 Buchst. b für ungemeldete Werke! -/
def haftungsfreistellungArt17Abs4Bis6 (lesartUmsatz : LesartUmsatzschwelleArt17Abs6)
    (l : OcsspHaftungsLageArt17) : Ergebnis :=
  let keinPirat := ergebnisNicht l.hauptzweckUrheberrechtsverletzungErwg62
  let regelregime :=
    ergebnisAlle [
      l.alleAnstrengungenErlaubnisAbs4a,
      pflichtAbs4bErfuellt l,
      pflichtAbs4c1TakedownErfuellt l,
      pflichtAbs4c2StaydownErfuellt l
    ]
  let startupKlein :=
    ergebnisAlle [
      l.alleAnstrengungenErlaubnisAbs4a,
      pflichtAbs4c1TakedownErfuellt l
    ]
  let startupUeber5Mio :=
    ergebnisAlle [
      l.alleAnstrengungenErlaubnisAbs4a,
      pflichtAbs4c1TakedownErfuellt l,
      pflichtAbs4c2StaydownErfuellt l
    ]
  let freistellungNachStatus :=
    match istNeuerOcsspArt17Abs6 lesartUmsatz l.profil with
    | .ja =>
      if uebersteigt5MioBesucherArt17Abs6 l.profil then startupUeber5Mio
      else startupKlein
    | .nein => regelregime
    | .offen =>
      let startup :=
        if uebersteigt5MioBesucherArt17Abs6 l.profil then startupUeber5Mio
        else startupKlein
      if startup = regelregime then startup else .offen
  ergebnisUnd keinPirat freistellungNachStatus

/-! ### Art. 17 Abs. 7–8: Grundrechtsschranken & EuGH *Polen / Parlament und Rat* (Rs. C-401/19) -/

/-- Urheberrechtlicher Status eines von einem Nutzer hochgeladenen Inhalts (Art. 17 Abs. 7). -/
inductive NutzerUploadStatusArt17Abs7 where
  /-- Zitat, Kritik oder Rezension (zwingende Unionsschranke nach Art. 17 Abs. 7 Buchst. a). -/
  | zitatKritikRezension
  /-- Karikatur, Parodie oder Pastiche (zwingende Unionsschranke nach Art. 17 Abs. 7 Buchst. b). -/
  | karikaturParodiePastiche
  /-- Sonstige rechtmäßige Nutzung (z. B. eigene Lizenz, Gemeinfreiheit, andere Schranke). -/
  | sonstigeRechtmaessigeNutzung
  /-- Rechtsverletzender Upload ohne Erlaubnis und ohne Schranke. -/
  | rechtswidrigerUpload
  /-- Rechtmäßigkeit / Schrankenstatus im Einzelfall ungeklärt. -/
  | ungeklaert
deriving DecidableEq, Repr

/-- Ist der Nutzer-Upload nach Art. 17 Abs. 7 rechtmäßig und daher zwingend verfügbar zu halten? -/
def istRechtmaessigerUploadArt17Abs7 : NutzerUploadStatusArt17Abs7 → Ergebnis
  | .zitatKritikRezension | .karikaturParodiePastiche | .sonstigeRechtmaessigeNutzung => .ja
  | .rechtswidrigerUpload => .nein
  | .ungeklaert => .offen

/-- Lesart zur Grundrechts- und Filterspannung zwischen Art. 17 Abs. 4 Buchst. b/c und Art. 17
    Abs. 7–8 (EuGH Rs. C-401/19, *Polen / Parlament und Rat*, Urt. v. 26. 4. 2022). -/
inductive LesartFilterSpannungArt17 where
  /-- Grundrechtskonforme Auslegung nach EuGH Rs. C-401/19 (Rn. 85–90): Ein automatisches
      Vorab-Filtersystem, das rechtmäßige von rechtswidrigen Inhalten nicht zuverlässig trennen
      kann, darf nicht zur Ex-ante-Sperrung eingesetzt werden; Art. 17 Abs. 7 & Art. 11 Charta
      begrenzen die Vorab-Filterpflicht des Art. 17 Abs. 4 Buchst. b zwingend. -/
  | eughC401_19Grundrechtskonform
  /-- Isolierte Wortlautlesart des Art. 17 Abs. 4 Buchst. b ohne Vorrangbegrenzung durch Art. 17
      Abs. 7 (verlangt Ex-ante-Sperrung auch bei ungenauem Filter → Kollision mit Art. 17 Abs. 7). -/
  | striktWortlautVorabFilter
deriving DecidableEq, Repr

/-- Art. 17 Abs. 4 Buchst. b vs. Art. 17 Abs. 7–8: Ist eine automatisierte Ex-ante-Filterung /
    Vorab-Sperrung eines hochgeladenen Inhalts zulässig bzw. unionsrechtlich geschuldet?
    * Ein allgemeines Überwachungssystem (Art. 17 Abs. 8) ist unter beiden Lesarten unzulässig (`.nein`).
    * Unter `.eughC401_19Grundrechtskonform` darf ein Filter, der rechtmäßige Nutzungen (z. B.
      Parodie/Zitat) nicht zuverlässig von Rechtsverletzungen trennen kann (`filterTrenntZuverlaessig = .nein`),
      **nicht** ex ante sperren (`.nein`), und ein als rechtmäßig erkannter Upload darf nie gesperrt werden. -/
def automatischeExAnteSperrungZulaessigArt17 (lesart : LesartFilterSpannungArt17)
    (allgemeineUeberwachung : Ergebnis)
    (filterTrenntZuverlaessig : Ergebnis)
    (uploadStatus : NutzerUploadStatusArt17Abs7) : Ergebnis :=
  let keineAllgUeberwachung := ergebnisNicht allgemeineUeberwachung
  match lesart with
  | .eughC401_19Grundrechtskonform =>
    ergebnisAlle [
      keineAllgUeberwachung,
      filterTrenntZuverlaessig,
      ergebnisNicht (istRechtmaessigerUploadArt17Abs7 uploadStatus)
    ]
  | .striktWortlautVorabFilter =>
    -- Isolierte Betrachtung von Abs. 4 Buchst. b ohne Rücksicht auf Filter-Trennschärfe und Abs. 7:
    keineAllgUeberwachung

/-! ### Art. 17 Abs. 9: Beschwerde- und Rechtsbehelfsverfahren mit menschlicher Überprüfung -/

/-- Sachverhalt zur Prüfung der Verfahrensgarantien nach Art. 17 Abs. 9. -/
structure BeschwerdeverfahrenArt17Abs9Lage where
  /-- Wirksames und zügiges Beschwerde- und Rechtsbehelfsverfahren für Nutzer eingerichtet. -/
  wirksamesZuegigesVerfahren : Ergebnis
  /-- Ersuchen der Rechteinhaber auf Sperrung/Entfernung wurden angemessen begründet. -/
  rechteinhaberBegruendung : Ergebnis
  /-- Eingereichte Nutzerbeschwerden werden unverzüglich bearbeitet. -/
  unverzueglicheBearbeitung : Ergebnis
  /-- Entscheidungen über Sperrung/Entfernung unterliegen einer von Menschen durchgeführten Überprüfung. -/
  menschlicheUeberpruefung : Ergebnis
  /-- Unparteiisches außergerichtliches Rechtsbehelfsverfahren und voller Gerichtszugang (auch für Schranken). -/
  aussergerichtlicherUndGerichtlicherRechtsschutz : Ergebnis
  /-- Keine unzulässige Identifizierung einzelner Nutzer; Datenverarbeitung konform zu RL 2002/58/EG & DSGVO. -/
  datenschutzUndKeineNutzerIdentifizierung : Ergebnis
  /-- Information der Nutzer in den AGB über zulässige Nutzungen im Rahmen von Schranken. -/
  agbInformationUeberSchranken : Ergebnis
deriving Repr

/-- Art. 17 Abs. 9: Erfüllt der OCSSP bzw. die mitgliedstaatliche Ausgestaltung sämtliche
    Verfahrensgarantien des Art. 17 Abs. 9? -/
def beschwerdeverfahrenKonformArt17Abs9 (l : BeschwerdeverfahrenArt17Abs9Lage) : Ergebnis :=
  ergebnisAlle [
    l.wirksamesZuegigesVerfahren,
    l.rechteinhaberBegruendung,
    l.unverzueglicheBearbeitung,
    l.menschlicheUeberpruefung,
    l.aussergerichtlicherUndGerichtlicherRechtsschutz,
    l.datenschutzUndKeineNutzerIdentifizierung,
    l.agbInformationUeberSchranken
  ]

/-! ## Beweise, konstruktive Zeugen, Schwellensprünge und Cross-Act-Theoreme -/

/-- **Art. 15 Abs. 4 (364-Tage-Kalenderjahres-Cliff & Stichtag 6. 6. 2019):**
    * **Stichtagsgrenze 6. 6. 2019 beidseitig:** Veröffentlichung am `20190605` → `false`,
      Veröffentlichung am `20190606` → `true` (geschützt bis `20211231`).
    * **364-Tage-Schutzfristensprung zwischen Nachbartagen:**
      - Am `31. 12. 2021` veröffentlicht: Schutz endet am `31. 12. 2023` (`20240101` → `false`).
      - Einen Tag später am `1. 1. 2022` veröffentlicht: Schutz läuft bis `31. 12. 2024`
        (`20240101` → `true`, `20241231` → `true`, `20250101` → `false`) — exakt 364 Tage längerer Schutz! -/
theorem art15_4_stichtag_20190606_und_364_tage_jahreswechsel_cliff :
    -- Rückwirkungsstichtag 6. 6. 2019 beidseitig:
    zeitlichGeschuetztArt15Abs4 20190605 20200101 = false ∧
    zeitlichGeschuetztArt15Abs4 20190606 20200101 = true ∧
    zeitlichGeschuetztArt15Abs4 20190606 20211231 = true ∧
    zeitlichGeschuetztArt15Abs4 20190606 20220101 = false ∧
    -- 364-Tage-Cliff zwischen 31. 12. 2021 und 1. 1. 2022:
    schutzEndeDatumArt15Abs4 2021 = 20231231 ∧
    schutzEndeDatumArt15Abs4 2022 = 20241231 ∧
    zeitlichGeschuetztArt15Abs4 20211231 20231231 = true ∧
    zeitlichGeschuetztArt15Abs4 20211231 20240101 = false ∧
    zeitlichGeschuetztArt15Abs4 20220101 20240101 = true ∧
    zeitlichGeschuetztArt15Abs4 20220101 20241231 = true ∧
    zeitlichGeschuetztArt15Abs4 20220101 20250101 = false := by
  decide

/-- **Art. 15 Abs. 1, 2 und 5 (Schutzumfang, Ausschlüsse, Lesart „sehr kurze Auszüge“ und
    Urheberbeteiligung):**
    * EU-Presseverlag bei Übernahme eines ganzen Artikels durch Nachrichtenaggregator → `.ja`.
    * Drittlands-Presseverlag, private Einzelnutzung, Hyperlink, einzelne Wörter, reine Fakten → `.nein`.
    * **Lesart-Divergenz „sehr kurze Auszüge“:** Wenn ein kurzer Auszug die Wirksamkeit nach
      ErwG 58 nicht beeinträchtigt (`.nein`), verneint `.teleologischErwg58Wirksamkeit` den Schutz
      (`.nein`), während `.engWirksamkeitsSchutz` ihn offen hält (`.offen`).
    * Art. 15 Abs. 2 sperrt Geltendmachung gegenüber Urhebern, anderen nicht-ausschließlichen
      Lizenznehmern und bei gemeinfreien Werken. -/
theorem art15_schutzumfang_ausschluesse_und_lesart_sehr_kurze_auszuege :
    let zeitung : PresseveroeffentlichungLage := ⟨.ja, .ja, .ja, .ja, false⟩
    let basis : PresseNutzungArt15Lage := {
      presseveroeffentlichung := zeitung
      verlagMitSitzInMitgliedstaat := true
      onlineNutzungDurchIssAnbieter := .ja
      privateOderNichtKommerzielleEinzelnutzung := .nein
      nutzungsArt := .ganzeVeroeffentlichungOderArtikel
      beeintraechtigtWirksamkeitErwg58 := .nein
      erstVeroeffentlichungDatum := 20230315
      nutzungsDatum := 20240601
      schrankeNachArt15Abs3Greift := .nein
    }
    presseverlegerRechtGreiftArt15 .teleologischErwg58Wirksamkeit basis = .ja ∧
    presseverlegerRechtGreiftArt15 .teleologischErwg58Wirksamkeit
      { basis with verlagMitSitzInMitgliedstaat := false } = .nein ∧
    presseverlegerRechtGreiftArt15 .teleologischErwg58Wirksamkeit
      { basis with privateOderNichtKommerzielleEinzelnutzung := .ja } = .nein ∧
    presseverlegerRechtGreiftArt15 .teleologischErwg58Wirksamkeit
      { basis with nutzungsArt := .hyperlink } = .nein ∧
    presseverlegerRechtGreiftArt15 .teleologischErwg58Wirksamkeit
      { basis with nutzungsArt := .einzelneWoerter } = .nein ∧
    presseverlegerRechtGreiftArt15 .teleologischErwg58Wirksamkeit
      { basis with nutzungsArt := .reineFakten } = .nein ∧
    -- Lesart-Divergenz bei sehr kurzem Auszug ohne Wirksamkeitsbeeinträchtigung:
    presseverlegerRechtGreiftArt15 .teleologischErwg58Wirksamkeit
      { basis with nutzungsArt := .sehrKurzerAuszug, beeintraechtigtWirksamkeitErwg58 := .nein } = .nein ∧
    presseverlegerRechtGreiftArt15 .engWirksamkeitsSchutz
      { basis with nutzungsArt := .sehrKurzerAuszug, beeintraechtigtWirksamkeitErwg58 := .nein } = .offen ∧
    -- Bei ungeklärter Wirksamkeitsbeeinträchtigung liefern beide Lesarten ehrlich .offen:
    presseverlegerRechtGreiftArt15 .teleologischErwg58Wirksamkeit
      { basis with nutzungsArt := .sehrKurzerAuszug, beeintraechtigtWirksamkeitErwg58 := .offen } = .offen ∧
    -- Art. 15 Abs. 2 & Abs. 5:
    geltendmachungZulaessigArt15Abs2 .unberechtigterIssAnbieter = true ∧
    geltendmachungZulaessigArt15Abs2 .urheberOderRechteinhaberDesWerks = false ∧
    geltendmachungZulaessigArt15Abs2 .andererBerechtigterNichtAusschliesslicherNutzer = false ∧
    geltendmachungZulaessigArt15Abs2 .nutzungGemeinfreiesWerk = false ∧
    urheberBeteiligungsAnspruchArt15Abs5 true .ja = .ja ∧
    urheberBeteiligungsAnspruchArt15Abs5 true .offen = .offen := by
  decide

/-- **Art. 17 Abs. 2 (Erlaubniserstreckung auf Nutzer — exaktes disjunktives „oder“):**
    Auch ein gewerblich handelnder Nutzer ist von der OCSSP-Lizenz gedeckt, sofern seine Tätigkeit
    keine erheblichen Einnahmen erzielt (und umgekehrt ein nicht-gewerblicher Nutzer ohne Rücksicht
    auf Einnahmen); erst bei gewerblicher Tätigkeit UND erheblichen Einnahmen entfällt die Deckung. -/
theorem art17_2_erlaubniserstreckung_disjunktiv :
    erlaubnisErstrecktSichAufNutzerArt17Abs2 .ja .nein .ja = .ja ∧
    erlaubnisErstrecktSichAufNutzerArt17Abs2 .ja .ja .nein = .ja ∧
    erlaubnisErstrecktSichAufNutzerArt17Abs2 .ja .ja .ja = .nein ∧
    erlaubnisErstrecktSichAufNutzerArt17Abs2 .ja .ja .offen = .offen := by
  decide

/-- **Cross-Act-Brücke Art. 17 Abs. 3 DSM-RL ↔ `EuLawLean.ECommerce` & `EuLawLean.DSA.Haftung`:**
    Ein vollständig ahnungsloser Hosting-Anbieter (`DSA.ahnungslos`) verliert sein
    Hosting-Haftungsprivileg im Anwendungsbereich des Art. 17 DSM-RL (`.nein`) sowohl vor dem
    `17. 2. 2024` (Art. 14 Abs. 1 RL 2000/31/EG) als auch ab dem `17. 2. 2024` (Art. 6 Abs. 1 DSA
    über Art. 89 Abs. 2 & Art. 2 Abs. 4 Buchst. b DSA), behält es aber für Zwecke außerhalb der
    DSM-RL (Art. 17 Abs. 3 UAbs. 2 → `.ja`, identisch mit `DSA.haftungsausschlussArt6`)! -/
theorem cross_act_art17_3_ausschluss_vs_dsa_art6 :
    -- Im Anwendungsbereich des Art. 17: KEIN Hosting-Privileg (weder vor noch ab 17. 2. 2024):
    hostingPrivilegFuerOcsspArt17Abs3 20240216 true DSA.ahnungslos DSA.schadenersatz = .nein ∧
    hostingPrivilegFuerOcsspArt17Abs3 20240217 true DSA.ahnungslos DSA.schadenersatz = .nein ∧
    -- Außerhalb des Geltungsbereichs der DSM-RL (Art. 17 Abs. 3 UAbs. 2): Privileg bleibt unberührt!
    hostingPrivilegFuerOcsspArt17Abs3 20240216 false DSA.ahnungslos DSA.schadenersatz = .ja ∧
    hostingPrivilegFuerOcsspArt17Abs3 20240217 false DSA.ahnungslos DSA.schadenersatz = .ja ∧
    DSA.haftungsausschlussArt6 DSA.ahnungslos DSA.schadenersatz = .ja := by
  decide

/-- Allgemeinsatz zu Art. 17 Abs. 3 UAbs. 2 ab dem DSA-Stichtag `17. 2. 2024`: Für jedes Datum
    `d ≥ 20240217` stimmt die Prüfung außerhalb des Geltungsbereichs der DSM-RL identisch mit
    `EuLawLean.DSA.haftungsausschlussArt6` überein. -/
theorem art17_3_uabs2_ab_20240217_identisch_mit_dsa_art6 (d : DatumZahl) (hd : 20240217 ≤ d)
    (h : DSA.Hosting) (a : DSA.Anspruch) :
    hostingPrivilegFuerOcsspArt17Abs3 d false h a = DSA.haftungsausschlussArt6 h a := by
  simpa [hostingPrivilegFuerOcsspArt17Abs3] using
    (ECommerce.dsa_ab_20240217_identisch_mit_dsa_art6 d hd h a).1

/-- **Sprachfassungsabweichung (`S` & `G`) in Art. 17 Abs. 6 UAbs. 1 (und Art. 30 Abs. 1 UAbs. 2)
    an der exakten 10-Mio.-EUR-Grenze + beidseitige Grenzen für 3 Jahre (`35`/`36` Monate) und
    5 Mio. monatliche Besucher (`5_000_000`/`5_000_001`):**
    * **Exakte Divergenz bei `jahresumsatzEur = 10_000_000` EUR** (konstruktiver Zeuge!):
      - Deutscher Operativtext („10 Mio. EUR nicht übersteigt“, `.deWortlautNichtUebersteigt`):
        Startup-Sonderregime greift (`.ja`), sodass ein OCSSP ohne proaktives Abs.-4-Buchst.-b-Filter
        und ohne Staydown haftungsfrei bleibt (`.ja`)!
      - EN („below EUR 10 million“), FR („inférieur à 10 millions d'euros“), IT, NL und DE-ErwG 66
        („weniger als 10 Mio. EUR“, `.enFrUnter10Mio`): Sonderregime greift NICHT (`.nein`),
        sodass derselbe OCSSP nach dem vollen Regelregime des Art. 17 Abs. 4 haftet (`.nein`)!
    * **Beidseitige Altersgrenze (`35` vs. `36` Monate)** und **beidseitige Besuchergrenze
      (`5_000_000` vs. `5_000_001` Besucher)**: Über `5_000_000` Besucher greift Staydown
      (`abs4c2`), aber weiterhin KEINE proaktive Vorab-Filterpflicht (`abs4b`)! -/
theorem art17_6_sprachabweichung_10_mio_eur_und_beidseitige_grenzen :
    let startupExakt10Mio : OcsspHaftungsLageArt17 := {
      profil := ⟨24, 10_000_000, 2_000_000, .nein⟩
      hauptzweckUrheberrechtsverletzungErwg62 := .nein
      alleAnstrengungenErlaubnisAbs4a := .ja
      vorabInfosDurchRechteinhaberBereitgestellt := .ja
      alleAnstrengungenNichtverfuegbarkeitAbs4b := .nein
      hinreichendBegruendeterHinweisErhalten := .ja
      unverzueglichGesperrtOderEntferntAbs4c1 := .ja
      alleAnstrengungenKuenftigesHochladenAbs4c2 := .nein
    }
    -- 1. Exakte DE vs. EN/FR Sprachabweichung bei genau 10_000_000 EUR:
    istNeuerOcsspArt17Abs6 .deWortlautNichtUebersteigt startupExakt10Mio.profil = .ja ∧
    istNeuerOcsspArt17Abs6 .enFrUnter10Mio startupExakt10Mio.profil = .nein ∧
    haftungsfreistellungArt17Abs4Bis6 .deWortlautNichtUebersteigt startupExakt10Mio = .ja ∧
    haftungsfreistellungArt17Abs4Bis6 .enFrUnter10Mio startupExakt10Mio = .nein ∧
    -- Beidseitige Umsatzkante (9_999_999 vs 10_000_000 vs 10_000_001):
    istNeuerOcsspArt17Abs6 .enFrUnter10Mio { startupExakt10Mio.profil with jahresumsatzEur := 9_999_999 } = .ja ∧
    istNeuerOcsspArt17Abs6 .deWortlautNichtUebersteigt { startupExakt10Mio.profil with jahresumsatzEur := 10_000_001 } = .nein ∧
    -- 2. Beidseitige 3-Jahres-Grenze (35 vs 36 Monate):
    istNeuerOcsspArt17Abs6 .enFrUnter10Mio { startupExakt10Mio.profil with jahresumsatzEur := 5_000_000, monateInDerUnion := 35 } = .ja ∧
    istNeuerOcsspArt17Abs6 .enFrUnter10Mio { startupExakt10Mio.profil with jahresumsatzEur := 5_000_000, monateInDerUnion := 36 } = .nein ∧
    -- 3. Beidseitige 5-Mio.-Besuchergrenze (5_000_000 vs 5_000_001): Staydown ja, aber kein proaktives 4(b)!
    haftungsfreistellungArt17Abs4Bis6 .enFrUnter10Mio
      { startupExakt10Mio with profil := ⟨24, 5_000_000, 5_000_000, .nein⟩ } = .ja ∧
    haftungsfreistellungArt17Abs4Bis6 .enFrUnter10Mio
      { startupExakt10Mio with profil := ⟨24, 5_000_000, 5_000_001, .nein⟩ } = .nein ∧
    haftungsfreistellungArt17Abs4Bis6 .enFrUnter10Mio
      { startupExakt10Mio with
          profil := ⟨24, 5_000_000, 5_000_001, .nein⟩
          alleAnstrengungenKuenftigesHochladenAbs4c2 := .ja } = .ja ∧
    -- 4. Piraterie-Plattform (ErwG 62) bleibt immer ausgeschlossen:
    haftungsfreistellungArt17Abs4Bis6 .deWortlautNichtUebersteigt
      { startupExakt10Mio with hauptzweckUrheberrechtsverletzungErwg62 := .ja } = .nein := by
  decide

/-- **Konstruktiver Existenzzeuge für die Art.-17-Abs.-6-Sprachabweichung:** Es existiert ein
    OCSSP-Sachverhalt, bei dem dieselben Fakten unter dem deutschen Operativtext zur
    Haftungsfreistellung (`.ja`) und unter dem EN/FR-Operativtext zur Haftung (`.nein`) führen. -/
theorem art17_6_sprachabweichung_existenzzeuge :
    ∃ l : OcsspHaftungsLageArt17,
      haftungsfreistellungArt17Abs4Bis6 .deWortlautNichtUebersteigt l = .ja ∧
      haftungsfreistellungArt17Abs4Bis6 .enFrUnter10Mio l = .nein :=
  ⟨{ profil := ⟨24, 10_000_000, 2_000_000, .nein⟩
     hauptzweckUrheberrechtsverletzungErwg62 := .nein
     alleAnstrengungenErlaubnisAbs4a := .ja
     vorabInfosDurchRechteinhaberBereitgestellt := .ja
     alleAnstrengungenNichtverfuegbarkeitAbs4b := .nein
     hinreichendBegruendeterHinweisErhalten := .ja
     unverzueglichGesperrtOderEntferntAbs4c1 := .ja
     alleAnstrengungenKuenftigesHochladenAbs4c2 := .nein }, rfl, rfl⟩

/-- **Art. 17 Abs. 7–9 (EuGH Rs. C-401/19 *Polen / Parlament und Rat*, Verbot allgemeiner
    Überwachung und Beschwerdeverfahren mit menschlicher Überprüfung):**
    * **Filterspannung:** Bei einer Parodie (Art. 17 Abs. 7 Buchst. b) und einem automatisierten
      Filter, der Parodien nicht zuverlässig erkennen kann (`filterTrenntZuverlaessig = .nein`),
      untersagt die grundrechtskonforme EuGH-C-401/19-Lesart jede Ex-ante-Sperrung (`.nein`),
      während die isolierte Wortlautlesart des Art. 17 Abs. 4 Buchst. b eine Sperrung bejahte (`.ja`).
    * Bei allgemeiner Überwachungspflicht (Art. 17 Abs. 8) sperren BEIDE Lesarten (`.nein`).
    * **Art. 17 Abs. 9:** Fehlt die menschliche Überprüfung (`menschlicheUeberpruefung = .nein`),
      ist das Beschwerdeverfahren unionsrechtswidrig (`.nein`). -/
theorem art17_7_8_9_eugh_c401_19_filterspannung_und_menschliche_ueberpruefung :
    -- Parodie mit ungenauem Filter: Lesart-Divergenz (EuGH C-401/19 vs. isolierter Abs. 4 Buchst. b):
    automatischeExAnteSperrungZulaessigArt17 .eughC401_19Grundrechtskonform
      .nein .nein .karikaturParodiePastiche = .nein ∧
    automatischeExAnteSperrungZulaessigArt17 .striktWortlautVorabFilter
      .nein .nein .karikaturParodiePastiche = .ja ∧
    -- Eindeutig rechtswidriger Upload mit zuverlässig trennendem Filter (keine allg. Überwachung):
    automatischeExAnteSperrungZulaessigArt17 .eughC401_19Grundrechtskonform
      .nein .ja .rechtswidrigerUpload = .ja ∧
    -- Allgemeine Überwachungspflicht ist nach Art. 17 Abs. 8 unter BEIDEN Lesarten verboten:
    automatischeExAnteSperrungZulaessigArt17 .eughC401_19Grundrechtskonform
      .ja .ja .rechtswidrigerUpload = .nein ∧
    automatischeExAnteSperrungZulaessigArt17 .striktWortlautVorabFilter
      .ja .ja .rechtswidrigerUpload = .nein ∧
    -- Art. 17 Abs. 9 Beschwerdeverfahren mit menschlicher Überprüfung:
    beschwerdeverfahrenKonformArt17Abs9 ⟨.ja, .ja, .ja, .ja, .ja, .ja, .ja⟩ = .ja ∧
    beschwerdeverfahrenKonformArt17Abs9 ⟨.ja, .ja, .ja, .nein, .ja, .ja, .ja⟩ = .nein ∧
    beschwerdeverfahrenKonformArt17Abs9 ⟨.ja, .ja, .offen, .ja, .ja, .ja, .ja⟩ = .offen := by
  decide

/-- **Allgemeinsatz zu Art. 17 Abs. 8:** Führt eine automatisierte Ex-ante-Sperrung zu einer
    allgemeinen Überwachungspflicht (`allgemeineUeberwachung = .ja`), ist sie unter BEIDEN
    Filter-Lesarten und unabhängig von Trennschärfe und Upload-Status zwingend unzulässig (`.nein`). -/
theorem art17_8_allgemeine_ueberwachung_stets_verboten (lesart : LesartFilterSpannungArt17)
    (trenn : Ergebnis) (status : NutzerUploadStatusArt17Abs7) :
    automatischeExAnteSperrungZulaessigArt17 lesart .ja trenn status = .nein := by
  cases lesart <;> simp [automatischeExAnteSperrungZulaessigArt17, ergebnisNicht, ergebnisAlle, ergebnisUnd]

end EuLawLean.DSM
