import EuLawLean.DSM.GeltungUndTdmAusnahmen
import EuLawLean.RomI.GeltungUndRechtswahl
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen

/-!
# DSM-Urheberrechtsrichtlinie: Vergriffene Werke, Gemeinfreiheit bildender Kunst und Urhebervertragsrecht (Art. 8–11, 14, 18–23, 26–27 RL (EU) 2019/790)

Rechtsakt: Richtlinie (EU) 2019/790 des Europäischen Parlaments und des Rates vom 17. April 2019
über das Urheberrecht und die verwandten Schutzrechte im digitalen Binnenmarkt (DSM-RL).

Fassungen und Zitierkonvention:
* **Alle operativen Artikel der RL (EU) 2019/790** (Art. 8–11, 14, 18–23, 26–27) werden streng
  nach der konsolidierten Fassung vom **17. 5. 2019** (`02019L0790-20190517`) zitiert.
* **Erwägungsgründe (`ErwG 35, 53, 72, 73, 74, 78, 79, 80, 81`)** werden ausschließlich nach der
  Amtsblatt-Erstfassung ABl. L 130 vom 17. 5. 2019, S. 92 (`32019L0790`) zitiert.
* **Cross-Act-Brücken:**
  - `EuLawLean.RomI.GeltungUndRechtswahl` (`RomI.unionsfallSchrankeArt3Abs4`) für die von
    **ErwG 81 DSM-RL** ausdrücklich in Bezug genommene Durchsetzung der zwingenden Vorschriften der
    Art. 19, 20 und 21 gegenüber der Wahl eines Drittstaatsrechts im reinen Unionsfall (Art. 3
    Abs. 4 VO (EG) Nr. 593/2008).
  - `EuLawLean.Verbandsklagen.GeltungUndEinrichtungen` für die Abgrenzung der kollektiven
    Einleitungsbefugnis von Vertretungsorganisationen nach **Art. 21 Satz 2 DSM-RL** von den
    Verbraucher-Verbandsklagen nach RL (EU) 2020/1828 (in deren Anhang I RL (EU) 2019/790 nicht
    enthalten ist).

Zentrale Text- und Systembefunde in diesem Modul:
* **Art. 23 Abs. 1 Unabdingbarkeits-Asymmetrie (Art. 18 und Art. 22 fehlen!):**
  Art. 23 Abs. 1 erklärt entgegenstehende Vertragsbestimmungen zwingend nur für **Art. 19, 20 und
  21** für nicht durchsetzbar — **Art. 18** (angemessene und verhältnismäßige Vergütung) und
  **Art. 22** (Widerrufsrecht bei Nichtauswertung) sind nicht erfasst! Bei Art. 22 besteht gemäß
  **Art. 22 Abs. 5** lediglich eine *fakultative* mitgliedstaatliche Option, Abweichungen auf
  Kollektivvereinbarungen zu beschränken; ohne nationale Option bleibt Art. 22 abdingbar. Diese
  Asymmetrie schlägt über **ErwG 81** unmittelbar auf **Art. 3 Abs. 4 Rom-I-VO** durch: Bei
  Wahl eines Drittstaatsrechts im reinen Unionsfall sind Art. 19–21 geschützt, Art. 18 (und Art. 22
  ohne nationale Opt-in-Regelung) dagegen nicht.
* **Art. 23 Abs. 2 Computerprogramm-Urheber-Vollausschluss:**
  Urheber eines Computerprogramms i. S. d. Art. 2 RL 2009/24/EG sind pauschal von **sämtlichen**
  Rechten des Kapitels 3 (Art. 18–22: Vergütung, Transparenz, Bestsellerklausel, ADR, Widerruf)
  ausgeschlossen — selbst bei wirtschaftlich extrem erfolgreichen Software-Lizenzen.
* **Art. 21 Satz 1 Streitgegenstands-Begrenzung:**
  Das freiwillige alternative Streitbeilegungsverfahren und das Einleitungsrecht von
  Vertretungsorganisationen nach Art. 21 erstrecken sich nur auf Streitigkeiten über **Art. 19**
  (Transparenz) und **Art. 20** (Vertragsanpassung) — **nicht** auf Art. 18 oder Art. 22!
* **Art. 26 Abs. 2 vs. Art. 27 (Altverträge & 1-Jahres-Lücke bei Art. 19):**
  Art. 26 Abs. 2 lässt vor dem `7. 6. 2021` abgeschlossene Handlungen und erworbene Rechte
  unberührt, während Art. 27 Lizenz- und Übertragungsvereinbarungen ab dem `7. 6. 2022` der
  Transparenzpflicht des Art. 19 unterstellt (`LesartAltvertraegeArt26VsArt27` + 1-Jahres-Übergang
  vom `7. 6. 2021` bis `6. 6. 2022`).
* **Art. 14 Reproduktionsschutzschranke nur für Werke der bildenden Kunst:**
  Art. 14 schließt nach Ablauf der Schutzdauer Urheber- und verwandte Schutzrechte (wie den
  nationalen Lichtbildschutz) für originalgetreue Reproduktionen zwingend aus, beschränkt sich
  jedoch auf **Werke der bildenden Kunst** (nicht z. B. gemeinfreie Text- oder Musikwerke).

Lesarten:
* `LesartPauschalverguetungArt18`:
  - `erwg73PauschaleNurAusnahme`: Nach ErwG 73 Satz 2 („sollte jedoch nicht die Regel sein“) ist
    eine Pauschalvergütung nur in begründeten branchenspezifischen Sonderfällen verhältnismäßig;
    als Regelfall genügt sie Art. 18 Abs. 1 nicht.
  - `wortlautArt18OhnePauschalverbot`: Streng am operativen Wortlaut des Art. 18 Abs. 1–2
    (Vertragsfreiheit, freie Methodenwahl) orientierte Lesart — Pauschalen sind nicht kategorisch
    ausgeschlossen, sondern wertungsbedürftig (`.offen`).
* `LesartAltvertraegeArt26VsArt27`:
  - `art27SpezialregelAb20220607FuerAltvertraege`: Herrschende systematische Lesart — Art. 27 ist
    Übergangs-Spezialregel zu Art. 26 Abs. 2 und unterwirft ab dem `7. 6. 2022` auch vor dem
    `7. 6. 2021` geschlossene Verträge der Transparenzpflicht des Art. 19 für laufende Verwertung.
  - `art26Abs2AltvertragsVorbehalt`: Isolierte Wortlautlesart des Art. 26 Abs. 2 — nimmt vor dem
    `7. 6. 2021` abgeschlossene Altverträge generell aus (deckt den Normkonflikt zu Art. 27 auf).

Modelliert:
* **Art. 14:** Gemeinfreie Werke der bildenden Kunst (Reproduktionsschutzschranke gegen neue
  Urheber- und verwandte Schutzrechte mangels eigener geistiger Schöpfung).
* **Art. 8–11:** Vergriffene Werke bei Einrichtungen des Kulturerbes (zweistufiges System aus
  erweiterter kollektiver Lizenz nach Abs. 1 und subsidiärer gesetzlicher Schranke nach Abs. 2–3,
  jederzeitiger Opt-out der Rechteinhaber nach Abs. 4, Drittlands-Ausschluss mit Gegenausnahme
  nach Abs. 7, grenzüberschreitende Lizenz und Ursprungslandfiktion nach Art. 9, 6-Monats-Vorlauf
  im EUIPO-Online-Portal nach Art. 10 Abs. 1).
* **Art. 18:** Grundsatz der angemessenen und verhältnismäßigen Vergütung samt ErwG-73-Lesart
  zur Pauschalvergütung und Endnutzer-Abgrenzung nach ErwG 72.
* **Art. 19 und Art. 27:** Jährliche Transparenzpflicht (beidseitige 12-Monats-Grenze),
  Unterlizenznehmer-Auskunftskette (Abs. 2), Verhältnismäßigkeitsbegrenzung (Abs. 3),
  Geringfügigkeitsausnahme mit zwingender Art.-20-Gegenausnahme (Abs. 4), Kollektivvereinbarungen
  (Abs. 5), VG-RL-Ausschluss (Abs. 6) und Übergangsstichtag `7. 6. 2022` (Art. 27).
* **Art. 20:** Vertragsanpassungsmechanismus („Bestsellerklausel“) mit Kollektivvereinbarungs-
  und VG-RL-Abgrenzung.
* **Art. 21:** Freiwilliges alternatives Streitbeilegungsverfahren (nur für Art. 19 und 20),
  Einleitungsbefugnis von Vertretungsorganisationen auf Antrag, unberührter Gerichtszugang und
  Cross-Act-Abgrenzung zu `EuLawLean.Verbandsklagen`.
* **Art. 22:** Widerrufsrecht bei Nichtauswertung ausschließlicher Rechte (angemessener Zeitraum,
  Nachfrist, Kündigung der Ausschließlichkeit als Alternative, Urheber-Zurechnungsausschluss Abs. 4,
  fakultative nationale Grenzen für Gemeinschaftswerke und Zeiträume sowie Abs. 5 Opt-in).
* **Art. 23 Abs. 1–2 und ErwG 81 ↔ Rom-I-VO Art. 3 Abs. 4:** Unabdingbarkeits-Asymmetrie
  (Art. 19–21 vs. Art. 18 und Art. 22), Computerprogramm-Urheber-Vollausschluss und direkte
  Cross-Act-Verknüpfung mit `EuLawLean.RomI.unionsfallSchrankeArt3Abs4`.

Nicht modelliert:
* Kollektive Lizenzvergabe mit erweiterter Wirkung außerhalb vergriffener Werke (Art. 12) sowie
  Verhandlungsmechanismus für audiovisuelle Werke auf Videoabrufdiensten (Art. 13).
* Einzelne nationale Umsetzungen (z. B. §§ 32, 32a, 32d, 41 UrhG) und konkrete Bemessung
  unbestimmter Wertungen („angemessen und verhältnismäßig“, „unverhältnismäßig niedrig“,
  „angemessener Zeitraum“, „nicht erheblich“): diese gehen ausnahmslos als `Ergebnis` ein.
-/

namespace EuLawLean.DSM

open EuLawLean

/-! ## Wörtliche Zitate — Operative Artikel (`02019L0790-20190517`) -/

def art8_1 : Zitat := zitat "02019L0790-20190517" "Art. 8 Abs. 1"
  "Die Mitgliedstaaten legen fest, dass eine Verwertungsgesellschaft entsprechend den ihr von den \
  Rechteinhabern erteilten Mandaten mit einer Einrichtung des Kulturerbes eine nicht ausschließliche \
  Lizenzvereinbarung für nicht-kommerzielle Zwecke abschließen darf, die sich auf die \
  Vervielfältigung, die Verbreitung, die öffentliche Wiedergabe oder die öffentliche \
  Zugänglichmachung vergriffener Werke oder sonstiger Schutzgegenstände erstreckt, die sich \
  dauerhaft in der Sammlung dieser Einrichtung befinden, unabhängig davon, ob alle Rechteinhaber, \
  die unter die Lizenzvereinbarung fallen, der Verwertungsgesellschaft ein Mandat erteilt haben,"

def art8_3 : Zitat := zitat "02019L0790-20190517" "Art. 8 Abs. 3"
  "Die Mitgliedstaaten sehen vor, dass die in Absatz 2 vorgesehene Ausnahme oder Beschränkung nur \
  für Arten von Werken oder sonstigen Schutzgegenständen gilt, für die keine Verwertungsgesellschaft \
  vorhanden ist, die die Bedingungen nach Absatz 1 Buchstabe a erfüllt."

def art8_4 : Zitat := zitat "02019L0790-20190517" "Art. 8 Abs. 4"
  "Die Mitgliedstaaten sehen vor, dass alle Rechteinhaber ihre Werke oder sonstigen \
  Schutzgegenstände auch nach dem Abschluss einer Lizenzvereinbarung oder nach dem Beginn der \
  jeweiligen Nutzung entweder generell oder in bestimmten Fällen jederzeit einfach und wirksam von \
  dem Lizenzvergabeverfahren nach Absatz 1 oder von der Anwendung der in Absatz 2 vorgesehenen \
  Ausnahme oder Beschränkung ausschließen können."

def art9_2 : Zitat := zitat "02019L0790-20190517" "Art. 9 Abs. 2"
  "Die Nutzung von Werken und sonstigen Schutzgegenständen im Rahmen einer in Artikel 8 Absatz 2 \
  vorgesehenen Ausnahme oder Beschränkung gilt allein als in dem Mitgliedstaat erfolgt, in dem die \
  Einrichtung des Kulturerbes ihren Sitz hat."

def art10_1 : Zitat := zitat "02019L0790-20190517" "Art. 10 Abs. 1"
  "dauerhaft, einfach und tatsächlich über ein öffentliches zentrales Online-Portal zugänglich \
  gemacht werden, und zwar mindestens sechs Monate, bevor die Werke oder sonstigen Schutzgegenstände \
  gemäß der Lizenz oder im Rahmen der Ausnahme oder Beschränkung verbreitet, öffentlich wiedergegeben \
  oder der Öffentlichkeit zugänglich gemacht werden."

def art14 : Zitat := zitat "02019L0790-20190517" "Art. 14"
  "Die Mitgliedstaaten sehen vor, dass nach Ablauf der Dauer des Schutzes eines Werkes der \
  bildenden Kunst Material, das im Zuge einer Handlung der Vervielfältigung dieses Werkes \
  entstanden ist, weder urheberrechtlich noch durch verwandte Schutzrechte geschützt ist, es sei \
  denn, dieses Material stellt eine eigene geistige Schöpfung dar."

def art18_1 : Zitat := zitat "02019L0790-20190517" "Art. 18 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass Urheber und ausübende Künstler, die eine Lizenz- oder \
  Übertragungsvereinbarung für ihre ausschließlichen Rechte an der Verwertung ihrer Werke oder \
  sonstigen Schutzgegenstände abschließen, das Recht auf eine angemessene und verhältnismäßige \
  Vergütung haben."

def art18_2 : Zitat := zitat "02019L0790-20190517" "Art. 18 Abs. 2"
  "Bei der Umsetzung des in Absatz 1 festgelegten Grundsatzes in nationales Recht steht es den \
  Mitgliedstaaten frei, auf verschiedene Mechanismen zurückzugreifen und sie tragen dem Grundsatz \
  der Vertragsfreiheit und dem fairen Ausgleich der Rechte und Interessen Rechnung."

def art19_1 : Zitat := zitat "02019L0790-20190517" "Art. 19 Abs. 1"
  "Die Mitgliedstaaten stellen sicher, dass die Urheber und ausübenden Künstler regelmäßig — \
  mindestens einmal jährlich — und unter Berücksichtigung der branchenspezifischen Besonderheiten \
  aktuelle, einschlägige und umfassende Informationen über die Verwertung ihrer Werke und \
  Darbietungen, vor allem über die Art der Verwertung, sämtliche erzielten Einnahmen von und die \
  fälligen Forderungen gegenüber denjenigen, denen sie Lizenzrechte erteilt oder an die sie Rechte \
  übertragen haben, sowie von deren Rechtsnachfolgern erhalten."

def art19_2 : Zitat := zitat "02019L0790-20190517" "Art. 19 Abs. 2"
  "Die Mitgliedstaaten stellen sicher, dass in den Fällen, in denen für die in Absatz 1 genannten \
  Rechte später Unterlizenzen erteilt wurden, die Urheber und ausübenden Künstler oder ihre \
  Vertreter auf Verlangen von den Unterlizenznehmern zusätzliche Informationen erhalten, falls die \
  erste Vertragspartei nicht über alle Informationen verfügt, die für die Zwecke von Absatz 1 \
  notwendig wären."

def art19_3 : Zitat := zitat "02019L0790-20190517" "Art. 19 Abs. 3"
  "Die Mitgliedstaaten können vorsehen, dass in hinreichend begründeten Fällen, in denen der \
  Verwaltungsaufwand aufgrund der in Absatz 1 genannten Pflicht im Verhältnis zu den durch die \
  Verwertung des Werks oder der Darbietung erzielten Einnahmen unverhältnismäßig hoch wäre, die \
  Pflicht auf die Arten und den Umfang der Informationen beschränkt ist, deren Bereitstellung in \
  derartigen Fällen nach billigem Ermessen erwartet werden kann."

def art19_4 : Zitat := zitat "02019L0790-20190517" "Art. 19 Abs. 4"
  "Die Mitgliedstaaten können festlegen, dass die in Absatz 1 des vorliegenden Artikels genannte \
  Pflicht keine Anwendung findet, wenn der Beitrag des Urhebers oder ausübenden Künstlers vor dem \
  Hintergrund des Gesamtwerks oder der Gesamtdarbietung nicht erheblich ist, es sei denn, der \
  Urheber oder ausübende Künstler legt dar, dass er die Informationen zur Ausübung seiner Rechte \
  nach Artikel 20 Absatz 1 benötigt und zu diesem Zweck anfordert."

def art19_5 : Zitat := zitat "02019L0790-20190517" "Art. 19 Abs. 5"
  "Die Mitgliedstaaten können vorsehen, dass bei Vereinbarungen, die Gegenstand von \
  Kollektivvereinbarungen sind oder auf Kollektivvereinbarungen beruhen, die \
  Transparenzvorschriften der einschlägigen Kollektivvereinbarung gelten, sofern diese Vorschriften \
  die in den Absätzen 1 bis 4 vorgesehenen Kriterien erfüllen."

def art19_6 : Zitat := zitat "02019L0790-20190517" "Art. 19 Abs. 6"
  "Ist Artikel 18 der Richtlinie 2014/26/EU anwendbar, so findet die in Absatz 1 des vorliegenden \
  Artikels genannte Pflicht keine Anwendung auf Vereinbarungen, die von Organisationen im Sinne von \
  Artikel 3 Buchstabe a und b jener Richtlinie oder sonstigen Einrichtungen, die den nationalen \
  Vorschriften zur Umsetzung jener Richtlinie unterliegen, geschlossen wurden."

def art20_1 : Zitat := zitat "02019L0790-20190517" "Art. 20 Abs. 1"
  "Bestehen keine anwendbaren Kollektivvereinbarungen, die einen Mechanismus vorsehen, der dem in \
  diesem Artikel festgelegten vergleichbar ist, so gewährleisten die Mitgliedstaaten, dass Urheber \
  und ausübende Künstler oder ihre Vertreter das Recht haben, eine zusätzliche, angemessene und \
  faire Vergütung von der Partei, mit der sie einen Vertrag über die Verwertung ihrer Rechte \
  geschlossen haben, oder von den Rechtsnachfolgern einer solchen Partei zu verlangen, wenn sich \
  die ursprünglich vereinbarte Vergütung im Vergleich zu sämtlichen späteren einschlägigen Einnahmen \
  aus der Verwertung der Werke oder Darbietungen als unverhältnismäßig niedrig erweist."

def art20_2 : Zitat := zitat "02019L0790-20190517" "Art. 20 Abs. 2"
  "Absatz 1 des vorliegenden Artikels findet keine Anwendung auf Vereinbarungen, die von \
  Organisationen im Sinne von Artikel 3 Buchstabe a und b der Richtlinie 2014/26/EU oder sonstigen \
  Einrichtungen, die bereits den nationalen Vorschriften zur Umsetzung jener Richtlinie unterliegen, \
  geschlossen wurden."

def art21 : Zitat := zitat "02019L0790-20190517" "Art. 21"
  "Die Mitgliedstaaten tragen dafür Sorge, dass Streitigkeiten über die Transparenzpflicht nach \
  Artikel 19 und den Vertragsanpassungsmechanismus nach Artikel 20 zum Gegenstand eines \
  freiwilligen, alternativen Streitbeilegungsverfahrens gemacht werden können. Die Mitgliedstaaten \
  stellen sicher, dass Vertretungsorganisationen von Urhebern und ausübenden Künstlern derartige \
  Verfahren auf besonderen Antrag eines oder mehrerer Urheber oder ausübender Künstler einleiten \
  können."

def art22_1 : Zitat := zitat "02019L0790-20190517" "Art. 22 Abs. 1"
  "Hat ein Urheber oder ein ausübender Künstler eine ausschließliche Lizenz für seine Rechte an \
  einem Werk oder sonstigen Schutzgegenstand erteilt oder eine ausschließliche Übertragung seiner \
  Rechte daran vorgenommen, so gewährleisten die Mitgliedstaaten, dass der Urheber oder ausübende \
  Künstler diese Lizenz oder Übertragung ganz oder teilweise widerrufen kann, wenn dieses Werk oder \
  dieser sonstige Schutzgegenstand nicht verwertet wird."

def art22_3 : Zitat := zitat "02019L0790-20190517" "Art. 22 Abs. 3"
  "Die Mitgliedstaaten sehen vor, dass der in Absatz 1 vorgesehene Widerruf nur nach Ablauf eines \
  angemessenen Zeitraums nach Abschluss der Lizenz- oder Übertragung der Rechte erfolgen darf. Der \
  Urheber oder ausübende Künstler benachrichtigt die Person, der die Lizenz für die Rechte erteilt \
  wurde bzw. der die Rechte übertragen wurden, und setzt ihr eine angemessene Frist, bis zu deren \
  Ablauf die Verwertung der lizenzierten oder übertragenen Rechte erfolgen muss. Nach Ablauf dieser \
  Frist kann der Urheber oder ausübende Künstler die Ausschließlichkeit des Vertrags kündigen, \
  anstatt die Lizenz für die Rechte bzw. die Übertragung der Rechte zu widerrufen."

def art22_4 : Zitat := zitat "02019L0790-20190517" "Art. 22 Abs. 4"
  "Absatz 1 findet keine Anwendung, wenn die nicht erfolgte Nutzung vorwiegend auf Umstände \
  zurückzuführen ist, deren Behebung nach billigem Ermessen von dem Urheber oder ausübenden \
  Künstler erwartet werden kann."

def art22_5 : Zitat := zitat "02019L0790-20190517" "Art. 22 Abs. 5"
  "Die Mitgliedstaaten können vorsehen, dass Vertragsbestimmungen, die vom Widerrufsverfahren des \
  Absatzes 1 abweichen, nur durchsetzbar sind, wenn sie auf einer Kollektivvereinbarung beruhen."

def art23_1 : Zitat := zitat "02019L0790-20190517" "Art. 23 Abs. 1"
  "Die Mitgliedstaaten gewährleisten, dass Vertragsbestimmungen, durch die die Einhaltung der \
  Artikel 19, 20 und 21 verhindert wird, gegenüber den Urhebern und ausübenden Künstlern nicht \
  durchsetzbar sind."

def art23_2 : Zitat := zitat "02019L0790-20190517" "Art. 23 Abs. 2"
  "Die Mitgliedstaaten sehen vor, dass die Artikel 18 bis 22 der vorliegenden Richtlinie keine \
  Anwendung auf Urheber eines Computerprogramms im Sinne von Artikel 2 der Richtlinie 2009/24/EG \
  finden."

/-! ## Wörtliche Zitate — Erwägungsgründe (`32019L0790`) -/

def erwg53_bildende_kunst : Zitat := zitat "32019L0790" "ErwG 53"
  "Im Bereich der bildenden Kunst trägt die Verbreitung von originalgetreuen Vervielfältigungen \
  gemeinfreier Werke zum Zugang zur Kultur und ihrer Förderung und zum Zugang zum kulturellen Erbe \
  bei."

def erwg72_endnutzer : Zitat := zitat "32019L0790" "ErwG 72"
  "Dieses Schutzbedürfnis besteht nicht, wenn der Vertragspartner als Endnutzer handelt und das \
  Werk oder die Darbietung selbst nicht verwertet — das könnte etwa im Rahmen bestimmter \
  Arbeitsverträge der Fall sein."

def erwg73_pauschalzahlung : Zitat := zitat "32019L0790" "ErwG 73"
  "Auch eine Pauschalzahlung kann eine verhältnismäßige Vergütung sein, sollte jedoch nicht die \
  Regel sein. Die Mitgliedstaaten sollten die Möglichkeit haben, unter Berücksichtigung der \
  Besonderheiten jeder Branche Sonderfälle zu bestimmen, in denen eine Pauschalzahlung geleistet \
  werden kann."

def erwg79_gerichtszugang : Zitat := zitat "32019L0790" "ErwG 79"
  "Dieses alternative Streitbeilegungsverfahren sollte nicht das Recht der Streitparteien berühren, \
  ihre Rechte gerichtlich geltend zu machen und durchzusetzen."

def erwg81_romI_art3_4 : Zitat := zitat "32019L0790" "ErwG 81"
  "Artikel 3 Absatz 4 der Verordnung (EG) Nr. 593/2008 des Europäischen Parlaments und des Rates \
  (17) sollte folglich zum Tragen kommen, indem die Anwendung der in dieser Richtlinie festgelegten \
  Bestimmungen über Transparenz, Vertragsanpassungsmechanismen und alternative \
  Streitbeilegungsverfahren in der von dem Mitgliedstaat des angerufenen Gerichts umgesetzten Form \
  von der Wahl des Rechts eines Drittstaats unberührt bleibt, wenn sich alle anderen Elemente des \
  Sachverhalts zum Zeitpunkt der Rechtswahl in einem oder mehreren Mitgliedstaaten befinden."

/-! ## Art. 14: Gemeinfreie Werke der bildenden Kunst -/

/-- Sachverhalt zur Reproduktionsschutzschranke nach Art. 14. -/
structure ReproduktionBildendeKunstLage where
  /-- Handelt es sich um ein Werk der bildenden Kunst? -/
  istWerkDerBildendenKunst : Bool
  /-- Ist die urheberrechtliche Schutzdauer des Ausgangswerks abgelaufen? -/
  schutzdauerAbgelaufen : Bool
  /-- Stellt das im Zuge der Vervielfältigung entstandene Material eine eigene geistige Schöpfung dar? -/
  eigeneGeistigeSchoepfung : Ergebnis
deriving Repr

/-- Art. 14: Ist Material, das im Zuge einer Vervielfältigung eines gemeinfreien Werks der
    bildenden Kunst entstanden ist, urheberrechtlich oder durch verwandte Schutzrechte schutzfähig?
    * Werk der bildenden Kunst + Schutzdauer abgelaufen: schutzfähig **nur**, wenn eigene geistige
      Schöpfung (`.ja` → `.ja`, `.nein` → `.nein`, `.offen` → `.offen`).
    * Bei Nicht-Werken der bildenden Kunst oder noch laufender Schutzdauer trifft Art. 14 keine
      Harmonisierungsentscheidung (ehrlich `.offen`). -/
def reproduktionSchutzfaehigArt14 (l : ReproduktionBildendeKunstLage) : Ergebnis :=
  if l.istWerkDerBildendenKunst && l.schutzdauerAbgelaufen then
    l.eigeneGeistigeSchoepfung
  else
    .offen

/-! ## Art. 8–11: Vergriffene Werke bei Einrichtungen des Kulturerbes -/

/-- Ergebnis des zweistufigen Zugangsmechanismus für vergriffene Werke nach Art. 8–10. -/
inductive VergriffenesWerkZugangsweg where
  /-- Art. 8 Abs. 1 & Art. 9 Abs. 1: Nutzung über erweiterte kollektive Lizenz einer
      ausreichend repräsentativen Verwertungsgesellschaft (ggf. unionsweit). -/
  | erweiterteKollektiveLizenzArt8Abs1
  /-- Art. 8 Abs. 2–3 & Art. 9 Abs. 2: Subsidiäre gesetzliche Schranke (nur mangels
      ausreichend repräsentativer Verwertungsgesellschaft; Ursprungslandfiktion am Sitz). -/
  | subsidiaereAusnahmeArt8Abs2 (sitzMitgliedstaat : Mitgliedstaat)
  /-- Nutzung nach Art. 8–10 unzulässig (z. B. Opt-out nach Abs. 4, 6-Monats-EUIPO-Frist
      nach Art. 10 Abs. 1 nicht erfüllt, Drittlands-Reihe ohne repräsentative VG). -/
  | unzulaessig
  /-- Zulässigkeit hängt an offenen Wertungen oder Tatsachen. -/
  | offen
deriving DecidableEq, Repr

/-- Sachverhalt zur Nutzung vergriffener Werke durch eine Einrichtung des Kulturerbes (Art. 8–10). -/
structure VergriffenesWerkLage where
  einrichtung : KulturerbeEinrichtungTyp
  sitzMitgliedstaat : Mitgliedstaat
  /-- Werk befindet sich dauerhaft in der Sammlung der Einrichtung. -/
  dauerhaftInSammlung : Ergebnis
  /-- Nutzung erfolgt für nicht-kommerzielle Zwecke. -/
  nichtKommerziellerZweck : Ergebnis
  /-- Werk gilt nach Treu und Glauben und Prüfung mit vertretbarem Aufwand als vergriffen (Abs. 5). -/
  alsVergriffenFestgestellt : Ergebnis
  /-- Hat der Rechteinhaber nach Art. 8 Abs. 4 einen Ausschluss (Opt-out) erklärt? -/
  rechteinhaberOptOutArt8Abs4 : Bool
  /-- Besteht die Werkreihe überwiegend aus Drittlandswerken (Art. 8 Abs. 7 UAbs. 1)? -/
  ueberwiegendDrittlandswerkeArt8Abs7 : Bool
  /-- Existiert eine für diese Werkart und Rechte ausreichend repräsentative VG im Sitzmitgliedstaat
      (und bei Drittlandswerken auch für das Drittland nach Abs. 7 UAbs. 2)? -/
  ausreichendRepraesentativeVgVorhanden : Bool
  /-- Art. 8 Abs. 1 Buchst. b: Gleichbehandlung aller Rechteinhaber gewährleistet? -/
  gleichbehandlungGewaehrleistet : Ergebnis
  /-- Art. 8 Abs. 2 Buchst. a–b (für subsidiäre Schranke): Urheberangabe (soweit möglich) und
      nicht-kommerzielle Internetseite erfüllt? -/
  ausnahmeVoraussetzungenArt8Abs2Erfuellt : Ergebnis
  /-- Art. 10 Abs. 1: Anzahl voller Monate, die die Informationen vor Beginn der Nutzung im
      öffentlichen EUIPO-Online-Portal zugänglich waren (Mindestvorlauf: **6 Monate**). -/
  monateImEuipoPortalVorNutzung : Nat
deriving Repr

/-- Art. 10 Abs. 1: Ist die 6-Monats-Vorlauffrist im EUIPO-Online-Portal erfüllt (`≥ 6` Monate)? -/
def euipoPortalFristErfuelltArt10Abs1 (monate : Nat) : Bool :=
  monate ≥ 6

/-- Art. 8–10: Bestimmt den zulässigen Rechtsweg für die Nutzung vergriffener Werke durch eine
    Einrichtung des Kulturerbes.
    * **Opt-out nach Art. 8 Abs. 4** oder **Unterschreitung der 6-Monats-EUIPO-Frist nach Art. 10 Abs. 1**
      sperrt sowohl Abs. 1 als auch Abs. 2 (`.unzulaessig`).
    * **Art. 8 Abs. 7:** Überwiegend aus Drittlandswerken bestehende Reihen sind ausgeschlossen,
      es sei denn, eine ausreichend repräsentative VG existiert (Gegenausnahme Abs. 7 UAbs. 2).
    * **Art. 8 Abs. 3 (Subsidiarität):** Die gesetzliche Schranke des Abs. 2 greift NUR, wenn keine
      ausreichend repräsentative VG vorhanden ist! -/
def vergriffenesWerkZugangArt8Bis10 (l : VergriffenesWerkLage) : VergriffenesWerkZugangsweg :=
  if !istEinrichtungDesKulturerbesArt2Nr3 l.einrichtung then .unzulaessig
  else if l.rechteinhaberOptOutArt8Abs4 then .unzulaessig
  else if !euipoPortalFristErfuelltArt10Abs1 l.monateImEuipoPortalVorNutzung then .unzulaessig
  else if l.ueberwiegendDrittlandswerkeArt8Abs7 && !l.ausreichendRepraesentativeVgVorhanden then
    .unzulaessig
  else
    let basis := ergebnisAlle [l.dauerhaftInSammlung, l.nichtKommerziellerZweck, l.alsVergriffenFestgestellt]
    if l.ausreichendRepraesentativeVgVorhanden then
      match ergebnisUnd basis l.gleichbehandlungGewaehrleistet with
      | .ja => .erweiterteKollektiveLizenzArt8Abs1
      | .nein => .unzulaessig
      | .offen => .offen
    else
      match ergebnisUnd basis l.ausnahmeVoraussetzungenArt8Abs2Erfuellt with
      | .ja => .subsidiaereAusnahmeArt8Abs2 l.sitzMitgliedstaat
      | .nein => .unzulaessig
      | .offen => .offen

/-! ## Kapitel 3: Urhebervertragsrecht (Art. 18–23) & Übergangsrecht (Art. 26–27) -/

/-- Vergütungsform im Verwertungsvertrag für die Prüfung nach Art. 18 i. V. m. ErwG 73. -/
inductive VerguetungsFormArt18 where
  /-- Laufende, an den Verwertungserfolg anknüpfende Beteiligungsvergütung. -/
  | laufendBeteiligend
  /-- Pauschalvergütung (Buy-out) in einem branchenspezifischen Sonderfall (ErwG 73 Satz 3). -/
  | pauschaleInBranchenSonderfall
  /-- Pauschalvergütung als Regelfall ohne branchenspezifische Rechtfertigung (ErwG 73 Satz 2). -/
  | pauschaleAlsRegelfall
deriving DecidableEq, Repr

/-- Auslegungslesart zur Zulässigkeit einer Pauschalvergütung nach Art. 18 i. V. m. ErwG 73. -/
inductive LesartPauschalverguetungArt18 where
  /-- ErwG-73-Lesart: Pauschalzahlungen sind zwar möglich, dürfen aber „nicht die Regel sein“ —
      als Regelfall verstoßen sie gegen den Verhältnismäßigkeitsgrundsatz des Art. 18 Abs. 1. -/
  | erwg73PauschaleNurAusnahme
  /-- Streng am operativen Text des Art. 18 Abs. 1–2 orientierte Lesart (Vertragsfreiheit,
      freie Wahl nationaler Mechanismen): Pauschalvergütungen sind nicht pauschal unzulässig,
      sondern im Einzelfall zu werten (`.offen`). -/
  | wortlautArt18OhnePauschalverbot
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung nach Art. 18 (angemessene und verhältnismäßige Vergütung). -/
structure VerguetungsLageArt18 where
  /-- Art. 23 Abs. 2: Handelt es sich um den Urheber eines Computerprogramms (RL 2009/24/EG)? -/
  istComputerprogrammUrheber : Bool
  /-- Lizenz- oder Übertragungsvereinbarung über ausschließliche Verwertungsrechte? -/
  ausschliesslicheRechteVerwertung : Bool
  /-- ErwG 72: Handelt der Vertragspartner bloß als Endnutzer ohne eigene Verwertung? -/
  vertragspartnerNurEndnutzerErwg72 : Bool
  verguetungsForm : VerguetungsFormArt18
  /-- Wertung, ob die Vergütung im Verhältnis zum tatsächlichen/potenziellen wirtschaftlichen Wert
      angemessen und verhältnismäßig ist. -/
  wertmaessigAngemessen : Ergebnis
deriving Repr

/-- Art. 18 Abs. 1–2 i. V. m. Art. 23 Abs. 2: Besteht dem Grunde nach ein Anspruch aus Art. 18? -/
def anspruchAusArt18Besteht (l : VerguetungsLageArt18) : Bool :=
  !l.istComputerprogrammUrheber &&
  l.ausschliesslicheRechteVerwertung &&
  !l.vertragspartnerNurEndnutzerErwg72

/-- Art. 18 Abs. 1–2 i. V. m. ErwG 73: Genügt die vereinbarte Vergütung dem Grundsatz der
    angemessenen und verhältnismäßigen Vergütung? -/
def verguetungKonformArt18 (lesart : LesartPauschalverguetungArt18)
    (l : VerguetungsLageArt18) : Ergebnis :=
  if !anspruchAusArt18Besteht l then .offen
  else
    match l.verguetungsForm with
    | .laufendBeteiligend | .pauschaleInBranchenSonderfall => l.wertmaessigAngemessen
    | .pauschaleAlsRegelfall =>
      match lesart with
      | .erwg73PauschaleNurAusnahme => .nein
      | .wortlautArt18OhnePauschalverbot =>
        match l.wertmaessigAngemessen with
        | .nein => .nein
        | _ => .offen

/-! ### Art. 19 (Transparenzpflicht) und Art. 27 vs. Art. 26 Abs. 2 (Altverträge) -/

/-- Auslegungslesart zum Verhältnis zwischen Art. 26 Abs. 2 (Bestandsschutz vor `7. 6. 2021`) und
    Art. 27 (Anwendung der Transparenzpflicht des Art. 19 ab `7. 6. 2022`). -/
inductive LesartAltvertraegeArt26VsArt27 where
  /-- Systematische Spezialregel-Lesart: Art. 27 unterwirft ab dem `7. 6. 2022` auch vor dem
      `7. 6. 2021` geschlossene Altverträge für laufende Verwertungen der Transparenzpflicht. -/
  | art27SpezialregelAb20220607FuerAltvertraege
  /-- Isolierte Wortlautlesart des Art. 26 Abs. 2: Vor dem `7. 6. 2021` abgeschlossene Verträge
      bleiben generell unberührt (macht den Textkonflikt mit Art. 27 formal sichtbar). -/
  | art26Abs2AltvertragsVorbehalt
deriving DecidableEq, Repr

/-- Sachverhalt zur jährlichen Transparenzpflicht nach Art. 19 i. V. m. Art. 23 Abs. 2 & Art. 27. -/
structure TransparenzLageArt19 where
  /-- Art. 23 Abs. 2: Computerprogramm-Urheber? -/
  istComputerprogrammUrheber : Bool
  /-- Art. 19 Abs. 6: Vertrag mit VG / unabhängiger Verwertungseinrichtung unter Art. 18 RL 2014/26/EU? -/
  vgRlArt18AnwendbarAbs6 : Bool
  /-- Datum des Vertragsschlusses (JJJJMMTT). -/
  vertragsschlussDatum : DatumZahl
  /-- Prüfungsstichtag (JJJJMMTT; Art. 27 Stichtag = `20220607`). -/
  stichtag : DatumZahl
  /-- Anzahl vergangener Monate seit letzter Auskunft (mindestens jährlich = `≥ 12` Monate). -/
  monateSeitLetzterAuskunft : Nat
  /-- Art. 19 Abs. 4: Hat der Mitgliedstaat die Geringfügigkeitsausnahme vorgesehen? -/
  msGeringfuegigkeitsAusnahmeAktiv : Bool
  /-- Art. 19 Abs. 4: Ist der Beitrag im Gesamtwerk nicht erheblich? -/
  beitragNichtErheblich : Ergebnis
  /-- Art. 19 Abs. 4 Gegenausnahme: Legt der Urheber/Künstler dar, die Infos zur Ausübung von
      Art. 20 Abs. 1 zu benötigen und zu diesem Zweck anzufordern? -/
  benoetigtFuerArt20Anpassung : Ergebnis
  /-- Art. 19 Abs. 3: Greift eine mitgliedstaatliche Verhältnismäßigkeitsbegrenzung wegen
      unverhältnismäßigen Verwaltungsaufwands? -/
  aufwandUnverhaeltnismaessigAbs3 : Ergebnis
  /-- Art. 19 Abs. 5: Geltung einer Kollektivvereinbarung, die die Kriterien der Abs. 1–4 erfüllt? -/
  kollektivvereinbarungKonformAbs5 : Bool
deriving Repr

/-- Umfang der geschuldeten Transparenzauskunft nach Art. 19. -/
inductive TransparenzUmfangArt19 where
  /-- Volle jährliche Auskunft nach Art. 19 Abs. 1 (oder gleichwertige Kollektivvereinbarung Abs. 5). -/
  | volleAuskunft
  /-- Nach Art. 19 Abs. 3 auf das nach billigem Ermessen erwartbare Maß reduzierte Auskunft. -/
  | beschraenkteAuskunftAbs3
  /-- Keine Transparenzpflicht nach Art. 19 (z. B. vor 7. 6. 2022, Computerprogramm, VG-RL Abs. 6,
      noch kein Jahr abgelaufen oder wirksame Geringfügigkeitsausnahme ohne Art.-20-Bedarf). -/
  | keinePflicht
  /-- Umfang hängt an offenen Wertungen (z. B. Erheblichkeit oder Unverhältnismäßigkeit). -/
  | offen
deriving DecidableEq, Repr

/-- Art. 19 Abs. 1, 3–6 i. V. m. Art. 23 Abs. 2, Art. 26 Abs. 2 & Art. 27: Besteht eine fällige
    Transparenzpflicht und in welchem Umfang? -/
def transparenzPflichtArt19 (lesartAlt : LesartAltvertraegeArt26VsArt27)
    (l : TransparenzLageArt19) : TransparenzUmfangArt19 :=
  if l.istComputerprogrammUrheber then .keinePflicht
  else if l.vgRlArt18AnwendbarAbs6 then .keinePflicht
  else if !art19TransparenzZeitlichAnwendbarArt27 l.stichtag then .keinePflicht
  else if l.vertragsschlussDatum < stichtagUmsetzungArt29 &&
          lesartAlt = .art26Abs2AltvertragsVorbehalt then .keinePflicht
  else if l.monateSeitLetzterAuskunft < 12 then .keinePflicht
  else
    -- Art. 19 Abs. 4: Geringfügigkeitsausnahme mit zwingender Art.-20-Gegenausnahme!
    let ausgenommenWegenGeringfuegigkeit : Ergebnis :=
      if !l.msGeringfuegigkeitsAusnahmeAktiv then .nein
      else ergebnisUnd l.beitragNichtErheblich (ergebnisNicht l.benoetigtFuerArt20Anpassung)
    match ausgenommenWegenGeringfuegigkeit with
    | .ja => .keinePflicht
    | .offen => .offen
    | .nein =>
      match l.aufwandUnverhaeltnismaessigAbs3 with
      | .ja => .beschraenkteAuskunftAbs3
      | .nein => .volleAuskunft
      | .offen => .offen

/-- Art. 19 Abs. 2: Besteht ein Auskunftsanspruch gegenüber Unterlizenznehmern (und ein Anspruch
    gegenüber dem ersten Vertragspartner auf Nennung der Identität der Unterlizenznehmer)? -/
def unterlizenzAuskunftAnspruchArt19Abs2 (istComputerprogrammUrheber : Bool)
    (unterlizenzErteilt : Bool) (erstvertragspartnerHatAlleInfos : Ergebnis) : Ergebnis :=
  if istComputerprogrammUrheber || !unterlizenzErteilt then .nein
  else ergebnisNicht erstvertragspartnerHatAlleInfos

/-! ### Art. 20 (Vertragsanpassung / Bestsellerklausel) & Art. 21 (ADR & Verbandsklagen-Brücke) -/

/-- Sachverhalt zum Vertragsanpassungsmechanismus nach Art. 20 („Bestsellerklausel“). -/
structure VertragsanpassungLageArt20 where
  /-- Art. 23 Abs. 2: Computerprogramm-Urheber? -/
  istComputerprogrammUrheber : Bool
  /-- Art. 20 Abs. 2: Vereinbarung mit Organisation nach Art. 3 Buchst. a/b RL 2014/26/EU? -/
  vgRlOrganisationAbs2 : Bool
  /-- Art. 20 Abs. 1 Satz 1: Besteht eine anwendbare Kollektivvereinbarung mit vergleichbarem Mechanismus? -/
  vergleichbareKollektivvereinbarung : Ergebnis
  /-- Art. 20 Abs. 1: Erweist sich die ursprünglich vereinbarte Vergütung im Vergleich zu sämtlichen
      späteren einschlägigen Einnahmen als unverhältnismäßig niedrig? -/
  verguetungUnverhaeltnismaessigNiedrig : Ergebnis
deriving Repr

/-- Art. 20 Abs. 1–2 i. V. m. Art. 23 Abs. 2: Besteht ein gesetzlicher Anspruch auf zusätzliche,
    angemessene und faire Vergütung? -/
def vertragsanpassungAnspruchArt20 (l : VertragsanpassungLageArt20) : Ergebnis :=
  if l.istComputerprogrammUrheber || l.vgRlOrganisationAbs2 then .nein
  else ergebnisUnd (ergebnisNicht l.vergleichbareKollektivvereinbarung)
         l.verguetungUnverhaeltnismaessigNiedrig

/-- Die materiellen Rechte des Kapitels 3 (Art. 18–22) für Art. 21 und Art. 23 Abs. 1. -/
inductive Kapitel3Recht where
  | art18AngemesseneVerguetung
  | art19Transparenzpflicht
  | art20Vertragsanpassung
  | art21AlternativeStreitbeilegung
  | art22Widerrufsrecht
deriving DecidableEq, Repr

/-- Art. 21 Satz 1–2 i. V. m. Art. 23 Abs. 2: Ist das freiwillige alternative
    Streitbeilegungsverfahren (einschl. Einleitung durch Vertretungsorganisationen auf besonderen
    Antrag nach Satz 2) für die jeweilige Norm eröffnet?
    **Wesentliche Normgrenze:** Art. 21 erfasst ausschließlich **Art. 19** und **Art. 20** —
    NICHT Art. 18 (Vergütungsgrundsatz) und NICHT Art. 22 (Widerrufsrecht)! -/
def adrVerfahrenEroeffnetArt21 (istComputerprogrammUrheber : Bool)
    (streitgegenstand : Kapitel3Recht) (antragDurchUrheberOderAufAntragDurchVerband : Bool) : Bool :=
  !istComputerprogrammUrheber &&
  antragDurchUrheberOderAufAntragDurchVerband &&
  match streitgegenstand with
  | .art19Transparenzpflicht | .art20Vertragsanpassung => true
  | _ => false

/-- **Cross-Act-Brücke zu `EuLawLean.Verbandsklagen`:**
    Prüft, ob die Durchsetzung von Kapitel-3-Rechten über eine Verbraucher-Verbandsklage nach
    Anhang I der RL (EU) 2020/1828 eröffnet ist (`false` — RL (EU) 2019/790 ist nicht in Anhang I
    RL (EU) 2020/1828 gelistet; Urheber und ausübende Künstler handeln zudem regelmäßig nicht als
    Verbraucher i. S. d. Art. 3 Nr. 1 RL (EU) 2020/1828). Stattdessen schafft Art. 21 Satz 2 DSM-RL
    eine eigenständige, auf Art. 19–20 beschränkte ADR-Einleitungsbefugnis für Vertretungsorganisationen. -/
def dsmInAnhangIVerbandsklagenRL : Bool := false

/-! ### Art. 22: Widerrufsrecht bei Nichtauswertung -/

/-- Sachverhalt zum Widerrufsrecht nach Art. 22 i. V. m. Art. 23 Abs. 2. -/
structure WiderrufLageArt22 where
  /-- Art. 23 Abs. 2: Computerprogramm-Urheber? -/
  istComputerprogrammUrheber : Bool
  /-- Art. 22 Abs. 1: Wurde eine *ausschließliche* Lizenz oder Übertragung vereinbart? -/
  ausschliesslicheRechteeinraeumung : Bool
  /-- Art. 22 Abs. 1: Wird das Werk oder der Schutzgegenstand nicht verwertet? -/
  werkNichtVerwertet : Ergebnis
  /-- Art. 22 Abs. 3 Satz 1: Ist ein angemessener Zeitraum nach Vertragsschluss abgelaufen? -/
  angemessenerZeitraumAbgelaufen : Ergebnis
  /-- Art. 22 Abs. 3 Satz 2: Wurde der Verwerter benachrichtigt und ist eine angemessene Nachfrist
      zur Verwertung fruchtlos abgelaufen? -/
  nachfristGesetztUndAbgelaufen : Ergebnis
  /-- Art. 22 Abs. 4: Ist die Nichtauswertung vorwiegend auf vom Urheber/Künstler zumutbar
      behebbare Umstände zurückzuführen? -/
  nichtauswertungUrheberZuzurechnenAbs4 : Ergebnis
  /-- Art. 22 Abs. 2 UAbs. 2: Greift ein nationaler Ausschluss für Werke mit Beiträgen mehrerer
      Urheber/Künstler? -/
  msAusschlussMehrereUrheberGreift : Ergebnis
  /-- Art. 22 Abs. 2 UAbs. 3: Wird eine zulässige nationale Zeitrahmen-Beschränkung eingehalten? -/
  msZeitrahmenEingehalten : Ergebnis
  /-- Liegt eine vertragliche Abbedingung des Widerrufsrechts außerhalb einer Kollektivvereinbarung vor? -/
  vertraglichAbbedungenOhneKollektivvereinbarung : Bool
  /-- Art. 22 Abs. 5: Hat der Mitgliedstaat von der Option Gebrauch gemacht, vom Widerrufsrecht
      abweichende Klauseln nur bei Kollektivvereinbarungen zuzulassen? -/
  msOptInUnabdingbarkeitArt22Abs5 : Ergebnis
deriving Repr

/-- Art. 22 Abs. 1–5 i. V. m. Art. 23 Abs. 2: Kann der Urheber oder ausübende Künstler die
    ausschließliche Lizenz/Übertragung widerrufen (bzw. alternativ nach Abs. 2 UAbs. 4 / Abs. 3
    Satz 3 die Ausschließlichkeit kündigen)?
    **Normbefund Art. 22 Abs. 5:** Ist der Widerruf individuell vertraglich abbedungen worden,
    schützt Art. 23 Abs. 1 NICHT; der Widerruf bleibt nur erhalten, wenn der Mitgliedstaat die
    fakultative Option des Art. 22 Abs. 5 umgesetzt hat! -/
def widerrufZulaessigArt22 (l : WiderrufLageArt22) : Ergebnis :=
  if l.istComputerprogrammUrheber || !l.ausschliesslicheRechteeinraeumung then .nein
  else
    let abbedingungSperrt : Ergebnis :=
      if !l.vertraglichAbbedungenOhneKollektivvereinbarung then .nein
      else ergebnisNicht l.msOptInUnabdingbarkeitArt22Abs5
    ergebnisAlle [
      l.werkNichtVerwertet,
      l.angemessenerZeitraumAbgelaufen,
      l.nachfristGesetztUndAbgelaufen,
      ergebnisNicht l.nichtauswertungUrheberZuzurechnenAbs4,
      ergebnisNicht l.msAusschlussMehrereUrheberGreift,
      l.msZeitrahmenEingehalten,
      ergebnisNicht abbedingungSperrt
    ]

/-! ### Art. 23 Abs. 1 Unabdingbarkeits-Asymmetrie & Cross-Act-Brücke zu Rom-I-VO Art. 3 Abs. 4 -/

/-- Art. 23 Abs. 1 (und Art. 22 Abs. 5): Ist eine entgegenstehende individuelle
    Vertragsbestimmung (außerhalb einer Kollektivvereinbarung) unionsrechtlich zwingend
    **nicht durchsetzbar** (`.ja` = zwingend geschützt / Klausel unwirksam, `.nein` = unionsrechtlich
    nicht gegen vertragliche Abbedingung gesperrt, `.offen` = hängt an nationaler Art.-22-Abs.-5-Option)?
    * **Art. 19, 20, 21:** zwingend `.ja` (Art. 23 Abs. 1).
    * **Art. 18:** `.nein` — fehlt in Art. 23 Abs. 1!
    * **Art. 22:** hängt an der fakultativen Mitgliedstaatsoption des Art. 22 Abs. 5! -/
def klauselUnwirksamArt23Abs1 (recht : Kapitel3Recht)
    (msOptInArt22Abs5 : Ergebnis) : Ergebnis :=
  match recht with
  | .art19Transparenzpflicht
  | .art20Vertragsanpassung
  | .art21AlternativeStreitbeilegung => .ja
  | .art18AngemesseneVerguetung => .nein
  | .art22Widerrufsrecht => msOptInArt22Abs5

/-- **Cross-Act-Brücke Art. 23 Abs. 1 & ErwG 81 DSM-RL ↔ `EuLawLean.RomI.unionsfallSchrankeArt3Abs4`:**
    Bleibt das jeweilige Kapitel-3-Recht im reinen Unionssachverhalt trotz Wahl eines
    Drittstaatsrechts nach Art. 3 Abs. 4 Rom-I-VO unberührt?
    * Verknüpft die unionsrechtliche Unabdingbarkeit (`klauselUnwirksamArt23Abs1`) unmittelbar mit
      `RomI.unionsfallSchrankeArt3Abs4 gewaehlt sachverhaltsStaaten`!
    * Zeigt formal, dass die Lücke in Art. 23 Abs. 1 (Fehlen von Art. 18 und fakultativer
      Charakter von Art. 22 Abs. 5) unmittelbar auch den kollisionsrechtlichen Schutz gegen
      Drittstaatsrechtswahl nach Art. 3 Abs. 4 Rom-I-VO begrenzt! -/
def gegenDrittstaatsRechtswahlGeschuetztArt23UndRomI (recht : Kapitel3Recht)
    (msOptInArt22Abs5 : Ergebnis)
    (gewaehltesRecht : RomI.Staat) (sachverhaltsStaaten : List RomI.Staat) : Ergebnis :=
  ergebnisUnd
    (klauselUnwirksamArt23Abs1 recht msOptInArt22Abs5)
    (RomI.unionsfallSchrankeArt3Abs4 gewaehltesRecht sachverhaltsStaaten)

/-! ## Beweise, konstruktive Zeugen, Grenzfälle und Cross-Act-Theoreme -/

/-- **Art. 14 (Gemeinfreie Werke der bildenden Kunst):**
    * Originalgetreue Digitalfotografie eines gemeinfreien Gemäldes (keine eigene geistige
      Schöpfung) genießt weder Urheber- noch verwandtes Schutzrecht (`.nein`).
    * Künstlerische Bearbeitung mit eigener geistiger Schöpfung bleibt schutzfähig (`.ja`).
    * Bei Nicht-Werken der bildenden Kunst oder noch geschütztem Werk trifft Art. 14 keine
      Entscheidung (`.offen`). -/
theorem art14_gemeinfreie_bildende_kunst_zeugen :
    reproduktionSchutzfaehigArt14 ⟨true, true, .nein⟩ = .nein ∧
    reproduktionSchutzfaehigArt14 ⟨true, true, .ja⟩ = .ja ∧
    reproduktionSchutzfaehigArt14 ⟨true, true, .offen⟩ = .offen ∧
    reproduktionSchutzfaehigArt14 ⟨false, true, .nein⟩ = .offen ∧
    reproduktionSchutzfaehigArt14 ⟨true, false, .nein⟩ = .offen := by
  decide

/-- **Art. 8–10 (Vergriffene Werke — zweistufiger Vorrang, Opt-out, Drittlandssperre und
    beidseitige 6-Monats-EUIPO-Grenze `5` vs. `6` Monate):**
    * Mit repräsentativer VG und `≥ 6` Monaten EUIPO-Vorlauf → erweiterte kollektive Lizenz (Abs. 1).
    * Ohne repräsentative VG → subsidiäre Schranke (Abs. 2) mit Sitzmitgliedstaat-Fiktion (Art. 9 Abs. 2).
    * **Beidseitige 6-Monats-Grenze (Art. 10 Abs. 1):** `5` Monate → `.unzulaessig` vs. `6` Monate → zulässig!
    * **Opt-out nach Art. 8 Abs. 4** sperrt zwingend beide Wege.
    * **Drittlands-Reihe (Art. 8 Abs. 7):** ohne repräsentative VG gesperrt (`.unzulaessig`), mit
      für das Drittland repräsentativer VG über Gegenausnahme Abs. 7 UAbs. 2 zulässig! -/
theorem art8_bis_10_vergriffene_werke_grenzen_und_subsidiaritaet :
    let basis : VergriffenesWerkLage := {
      einrichtung := .oeffentlichZugaenglicheBibliothek
      sitzMitgliedstaat := .DE
      dauerhaftInSammlung := .ja
      nichtKommerziellerZweck := .ja
      alsVergriffenFestgestellt := .ja
      rechteinhaberOptOutArt8Abs4 := false
      ueberwiegendDrittlandswerkeArt8Abs7 := false
      ausreichendRepraesentativeVgVorhanden := true
      gleichbehandlungGewaehrleistet := .ja
      ausnahmeVoraussetzungenArt8Abs2Erfuellt := .ja
      monateImEuipoPortalVorNutzung := 6
    }
    -- Tier 1 (erweiterte kollektive Lizenz) vs. Tier 2 (subsidiäre Schranke mangels VG):
    vergriffenesWerkZugangArt8Bis10 basis = .erweiterteKollektiveLizenzArt8Abs1 ∧
    vergriffenesWerkZugangArt8Bis10 { basis with ausreichendRepraesentativeVgVorhanden := false } =
      .subsidiaereAusnahmeArt8Abs2 .DE ∧
    -- Beidseitige 6-Monats-EUIPO-Frist (Art. 10 Abs. 1): 5 vs. 6 Monate:
    euipoPortalFristErfuelltArt10Abs1 5 = false ∧
    euipoPortalFristErfuelltArt10Abs1 6 = true ∧
    vergriffenesWerkZugangArt8Bis10 { basis with monateImEuipoPortalVorNutzung := 5 } = .unzulaessig ∧
    -- Jederzeitiger Opt-out nach Art. 8 Abs. 4:
    vergriffenesWerkZugangArt8Bis10 { basis with rechteinhaberOptOutArt8Abs4 := true } = .unzulaessig ∧
    -- Drittlandssperre (Art. 8 Abs. 7) + Gegenausnahme (Abs. 7 UAbs. 2):
    vergriffenesWerkZugangArt8Bis10
      { basis with ueberwiegendDrittlandswerkeArt8Abs7 := true,
                   ausreichendRepraesentativeVgVorhanden := false } = .unzulaessig ∧
    vergriffenesWerkZugangArt8Bis10
      { basis with ueberwiegendDrittlandswerkeArt8Abs7 := true,
                   ausreichendRepraesentativeVgVorhanden := true } =
      .erweiterteKollektiveLizenzArt8Abs1 := by
  decide

/-- **Art. 18 (Pauschalvergütungs-Lesart nach ErwG 73) & Art. 23 Abs. 2 (Software-Ausschluss):**
    Bei einer Pauschalvergütung als Regelfall verneint die ErwG-73-Lesart die Konformität (`.nein`),
    während die isolierte Wortlautlesart sie offen hält (`.offen`). Für Urheber von
    Computerprogrammen greift Art. 18 gar nicht (`anspruchAusArt18Besteht = false`). -/
theorem art18_pauschalverguetung_lesart_und_software_ausschluss :
    let pauschaleRegelfall : VerguetungsLageArt18 :=
      ⟨false, true, false, .pauschaleAlsRegelfall, .ja⟩
    let sonderfallPauschale : VerguetungsLageArt18 :=
      ⟨false, true, false, .pauschaleInBranchenSonderfall, .ja⟩
    let softwareUrheber : VerguetungsLageArt18 :=
      ⟨true, true, false, .laufendBeteiligend, .ja⟩
    verguetungKonformArt18 .erwg73PauschaleNurAusnahme pauschaleRegelfall = .nein ∧
    verguetungKonformArt18 .wortlautArt18OhnePauschalverbot pauschaleRegelfall = .offen ∧
    verguetungKonformArt18 .erwg73PauschaleNurAusnahme sonderfallPauschale = .ja ∧
    anspruchAusArt18Besteht softwareUrheber = false := by
  decide

/-- **Art. 19 & Art. 27 (Transparenzpflicht: 12-Monats-Grenze, Stichtag `7. 6. 2022`,
    Altvertrags-Lesart, Geringfügigkeits-Gegenausnahme für Art. 20 & Unterlizenzkette):**
    * **Beidseitige 12-Monats-Grenze (Abs. 1):** `11` Monate → `.keinePflicht` vs. `12` Monate → `.volleAuskunft`.
    * **Beidseitige Art.-27-Grenze:** `20220606` → `.keinePflicht` vs. `20220607` → `.volleAuskunft`.
    * **Altvertrags-Spannung Art. 26 Abs. 2 vs. Art. 27:** Ein Vertrag vom `1. 1. 2020` löst am
      `7. 6. 2022` unter `.art27SpezialregelAb20220607FuerAltvertraege` `.volleAuskunft` aus,
      unter `.art26Abs2AltvertragsVorbehalt` hingegen `.keinePflicht`!
    * **Art. 19 Abs. 4 Gegenausnahme:** Selbst bei nicht erheblichem Beitrag lebt die Auskunftspflicht
      wieder auf (`.volleAuskunft`), wenn der Urheber die Daten zur Geltendmachung von Art. 20 benötigt! -/
theorem art19_und_art27_transparenz_grenzen_und_gegenausnahmen :
    let basis : TransparenzLageArt19 := {
      istComputerprogrammUrheber := false
      vgRlArt18AnwendbarAbs6 := false
      vertragsschlussDatum := 20210701
      stichtag := 20220607
      monateSeitLetzterAuskunft := 12
      msGeringfuegigkeitsAusnahmeAktiv := true
      beitragNichtErheblich := .nein
      benoetigtFuerArt20Anpassung := .nein
      aufwandUnverhaeltnismaessigAbs3 := .nein
      kollektivvereinbarungKonformAbs5 := false
    }
    -- Beidseitige 12-Monats-Grenze (Abs. 1) und Art.-27-Stichtagsgrenze (20220606 vs. 20220607):
    transparenzPflichtArt19 .art27SpezialregelAb20220607FuerAltvertraege
      { basis with monateSeitLetzterAuskunft := 11 } = .keinePflicht ∧
    transparenzPflichtArt19 .art27SpezialregelAb20220607FuerAltvertraege basis = .volleAuskunft ∧
    transparenzPflichtArt19 .art27SpezialregelAb20220607FuerAltvertraege
      { basis with stichtag := 20220606 } = .keinePflicht ∧
    -- Altvertrags-Lesart-Divergenz (Vertragsschluss 1. 1. 2020, Stichtag 7. 6. 2022):
    transparenzPflichtArt19 .art27SpezialregelAb20220607FuerAltvertraege
      { basis with vertragsschlussDatum := 20200101 } = .volleAuskunft ∧
    transparenzPflichtArt19 .art26Abs2AltvertragsVorbehalt
      { basis with vertragsschlussDatum := 20200101 } = .keinePflicht ∧
    -- Art. 19 Abs. 4 Geringfügigkeitsausnahme + Art.-20-Gegenausnahme:
    transparenzPflichtArt19 .art27SpezialregelAb20220607FuerAltvertraege
      { basis with beitragNichtErheblich := .ja, benoetigtFuerArt20Anpassung := .nein } = .keinePflicht ∧
    transparenzPflichtArt19 .art27SpezialregelAb20220607FuerAltvertraege
      { basis with beitragNichtErheblich := .ja, benoetigtFuerArt20Anpassung := .ja } = .volleAuskunft ∧
    -- Art. 19 Abs. 3 Verhältnismäßigkeitsreduktion & Art. 19 Abs. 2 Unterlizenzkette:
    transparenzPflichtArt19 .art27SpezialregelAb20220607FuerAltvertraege
      { basis with aufwandUnverhaeltnismaessigAbs3 := .ja } = .beschraenkteAuskunftAbs3 ∧
    unterlizenzAuskunftAnspruchArt19Abs2 false true .nein = .ja ∧
    unterlizenzAuskunftAnspruchArt19Abs2 true true .nein = .nein := by
  decide

/-- **Art. 20 (Bestsellerklausel), Art. 21 (ADR & Verbands-Einleitungsbefugnis vs. Verbandsklagen-RL)
    und Art. 22 (Widerrufsrecht bei Nichtauswertung):**
    * Art. 20 greift bei unverhältnismäßig niedriger Vergütung ohne vergleichbare Kollektivvereinbarung,
      aber NICHT für Computerprogramm-Urheber (Art. 23 Abs. 2) oder VG-Verträge (Art. 20 Abs. 2).
    * Art. 21 ADR (einschl. Einleitung durch Vertretungsorganisationen) gilt nur für Art. 19 und
      Art. 20 — NICHT für Art. 18 oder Art. 22; zugleich unterfällt die DSM-RL nicht Anhang I
      der Verbandsklagen-RL (EU) 2020/1828 (`dsmInAnhangIVerbandsklagenRL = false`).
    * Art. 22 Widerruf greift bei Nichtauswertung ausschließlicher Rechte nach Nachfrist, scheitert
      aber bei vertraglicher Abbedingung, wenn der Mitgliedstaat Art. 22 Abs. 5 nicht aktiviert hat! -/
theorem art20_art21_art22_bestseller_adr_und_widerruf :
    let widerrufBasis : WiderrufLageArt22 := {
      istComputerprogrammUrheber := false
      ausschliesslicheRechteeinraeumung := true
      werkNichtVerwertet := .ja
      angemessenerZeitraumAbgelaufen := .ja
      nachfristGesetztUndAbgelaufen := .ja
      nichtauswertungUrheberZuzurechnenAbs4 := .nein
      msAusschlussMehrereUrheberGreift := .nein
      msZeitrahmenEingehalten := .ja
      vertraglichAbbedungenOhneKollektivvereinbarung := false
      msOptInUnabdingbarkeitArt22Abs5 := .nein
    }
    -- Art. 20 Bestsellerklausel:
    vertragsanpassungAnspruchArt20 ⟨false, false, .nein, .ja⟩ = .ja ∧
    vertragsanpassungAnspruchArt20 ⟨true, false, .nein, .ja⟩ = .nein ∧
    vertragsanpassungAnspruchArt20 ⟨false, true, .nein, .ja⟩ = .nein ∧
    vertragsanpassungAnspruchArt20 ⟨false, false, .ja, .ja⟩ = .nein ∧
    vertragsanpassungAnspruchArt20 ⟨false, false, .nein, .offen⟩ = .offen ∧
    -- Art. 21 ADR-Gegenstandsasymmetrie & Verbandsklagen-Abgrenzung:
    adrVerfahrenEroeffnetArt21 false .art19Transparenzpflicht true = true ∧
    adrVerfahrenEroeffnetArt21 false .art20Vertragsanpassung true = true ∧
    adrVerfahrenEroeffnetArt21 false .art18AngemesseneVerguetung true = false ∧
    adrVerfahrenEroeffnetArt21 false .art22Widerrufsrecht true = false ∧
    adrVerfahrenEroeffnetArt21 true .art20Vertragsanpassung true = false ∧
    dsmInAnhangIVerbandsklagenRL = false ∧
    -- Art. 22 Widerrufsrecht + Art. 22 Abs. 5 Abdingbarkeits-Schalter:
    widerrufZulaessigArt22 widerrufBasis = .ja ∧
    widerrufZulaessigArt22 { widerrufBasis with ausschliesslicheRechteeinraeumung := false } = .nein ∧
    widerrufZulaessigArt22 { widerrufBasis with nichtauswertungUrheberZuzurechnenAbs4 := .ja } = .nein ∧
    widerrufZulaessigArt22
      { widerrufBasis with vertraglichAbbedungenOhneKollektivvereinbarung := true,
                           msOptInUnabdingbarkeitArt22Abs5 := .nein } = .nein ∧
    widerrufZulaessigArt22
      { widerrufBasis with vertraglichAbbedungenOhneKollektivvereinbarung := true,
                           msOptInUnabdingbarkeitArt22Abs5 := .ja } = .ja ∧
    widerrufZulaessigArt22
      { widerrufBasis with vertraglichAbbedungenOhneKollektivvereinbarung := true,
                           msOptInUnabdingbarkeitArt22Abs5 := .offen } = .offen := by
  decide

/-- **Art. 23 Abs. 1 Unabdingbarkeits-Asymmetrie & Cross-Act-Brücke zu `EuLawLean.RomI.unionsfallSchrankeArt3Abs4` (ErwG 81 DSM-RL):**
    Bei einem reinen Unionssachverhalt (`DE`/`FR`) mit Wahl US-amerikanischen Rechts (`.drittstaat "US"`):
    * **Art. 19, 20 und 21** sind über Art. 23 Abs. 1 DSM-RL i. V. m. Art. 3 Abs. 4 Rom-I-VO zwingend
      gegen Abbedingung und Drittstaatsrechtswahl geschützt (`.ja`).
    * **Art. 18 (angemessene Vergütung)** fehlt in Art. 23 Abs. 1 → kein unionsrechtlicher
      Unabdingbarkeitsschutz über Art. 23 Abs. 1 & Art. 3 Abs. 4 Rom-I-VO (`.nein`)!
    * **Art. 22 (Widerrufsrecht)** ist nur geschützt, wenn der Mitgliedstaat die fakultative Option
      des Art. 22 Abs. 5 ausgeübt hat (`.nein` ohne Option vs. `.ja` mit Option vs. `.offen`)! -/
theorem art23_1_unabdingbarkeits_asymmetrie_und_romI_art3_4_bruecke :
    let euStaaten : List RomI.Staat := [.mitgliedstaat .DE, .mitgliedstaat .FR]
    let usRecht : RomI.Staat := .drittstaat "US"
    -- Direkte Verknüpfung mit EuLawLean.RomI:
    RomI.unionsfallSchrankeArt3Abs4 usRecht euStaaten = .ja ∧
    -- Art. 19, 20, 21: zwingend geschützt gegen Drittstaatsrechtswahl:
    gegenDrittstaatsRechtswahlGeschuetztArt23UndRomI .art19Transparenzpflicht .nein usRecht euStaaten = .ja ∧
    gegenDrittstaatsRechtswahlGeschuetztArt23UndRomI .art20Vertragsanpassung .nein usRecht euStaaten = .ja ∧
    gegenDrittstaatsRechtswahlGeschuetztArt23UndRomI .art21AlternativeStreitbeilegung .nein usRecht euStaaten = .ja ∧
    -- Art. 18: fehlt in Art. 23 Abs. 1 -> kein Schutz über Art. 23 Abs. 1 + Art. 3 Abs. 4 Rom I!
    gegenDrittstaatsRechtswahlGeschuetztArt23UndRomI .art18AngemesseneVerguetung .ja usRecht euStaaten = .nein ∧
    -- Art. 22: hängt an der fakultativen Mitgliedstaatsoption Art. 22 Abs. 5!
    gegenDrittstaatsRechtswahlGeschuetztArt23UndRomI .art22Widerrufsrecht .nein usRecht euStaaten = .nein ∧
    gegenDrittstaatsRechtswahlGeschuetztArt23UndRomI .art22Widerrufsrecht .ja usRecht euStaaten = .ja ∧
    gegenDrittstaatsRechtswahlGeschuetztArt23UndRomI .art22Widerrufsrecht .offen usRecht euStaaten = .offen := by
  decide

/-- **Konstruktiver Existenzzeuge für die Art.-23-Abs.-1-Unabdingbarkeitslücke:**
    Es existieren zwei zentrale Rechte des Kapitels 3 (`.art20Vertragsanpassung` vs.
    `.art18AngemesseneVerguetung`), von denen im identischen reinen Unionssachverhalt mit
    US-Rechtswahl das eine zwingend geschützt (`.ja`) und das andere ungeschützt (`.nein`) ist. -/
theorem art23_1_asymmetrie_existenzzeuge :
    ∃ rGeschuetzt rUngeschuetzt : Kapitel3Recht,
      gegenDrittstaatsRechtswahlGeschuetztArt23UndRomI rGeschuetzt .nein
        (.drittstaat "US") [.mitgliedstaat .DE] = .ja ∧
      gegenDrittstaatsRechtswahlGeschuetztArt23UndRomI rUngeschuetzt .nein
        (.drittstaat "US") [.mitgliedstaat .DE] = .nein :=
  ⟨.art20Vertragsanpassung, .art18AngemesseneVerguetung, rfl, rfl⟩

/-- **Allgemeinsatz zu Art. 23 Abs. 2 (Computerprogramm-Urheber-Vollausschluss):**
    Für jeden Urheber eines Computerprogramms i. S. d. Art. 2 RL 2009/24/EG entfallen sämtliche
    Rechte aus den Art. 18, 19, 20, 21 und 22 gleichzeitig und ausnahmslos — unabhängig von
    Vertragshöhe, Einnahmen, Nichtauswertung oder Stichtag. -/
theorem art23_2_software_urheber_vollstaendig_ausgeschlossen
    (lesartAlt : LesartAltvertraegeArt26VsArt27)
    (l18 : VerguetungsLageArt18) (h18 : l18.istComputerprogrammUrheber = true)
    (l19 : TransparenzLageArt19) (h19 : l19.istComputerprogrammUrheber = true)
    (l20 : VertragsanpassungLageArt20) (h20 : l20.istComputerprogrammUrheber = true)
    (r21 : Kapitel3Recht) (antrag : Bool)
    (l22 : WiderrufLageArt22) (h22 : l22.istComputerprogrammUrheber = true) :
    anspruchAusArt18Besteht l18 = false ∧
    transparenzPflichtArt19 lesartAlt l19 = .keinePflicht ∧
    vertragsanpassungAnspruchArt20 l20 = .nein ∧
    adrVerfahrenEroeffnetArt21 true r21 antrag = false ∧
    widerrufZulaessigArt22 l22 = .nein := by
  simp [anspruchAusArt18Besteht, transparenzPflichtArt19, vertragsanpassungAnspruchArt20,
    adrVerfahrenEroeffnetArt21, widerrufZulaessigArt22, h18, h19, h20, h22]

end EuLawLean.DSM
