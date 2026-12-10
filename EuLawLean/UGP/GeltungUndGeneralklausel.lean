import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis

/-!
# UGP-Richtlinie: Geltungsbereich, Begriffe, Vollharmonisierung und Generalklausel (Art. 1–5 RL 2005/29/EG)

Fassung: Konsolidierte Fassung vom 27. 9. 2026 (`02005L0029-20260927`, einschließlich der
Änderungen durch Omnibus-RL (EU) 2019/2161 und EmpCo- sowie Greenwashing-RL (EU) 2024/825) der
Richtlinie 2005/29/EG vom 11. Mai 2005 über unlautere Geschäftspraktiken von Unternehmen gegenüber
Verbrauchern im Binnenmarkt; ergänzend Erstfassung ABl. L 149 vom 11. 6. 2005 (`32005L0029`)
ausschließlich für Erwägungsgründe (ErwG 7, 9, 17 und 18).

Geltungshinweis:
* Die konsolidierte Fassung `02005L0029-20260927` gibt den ab dem 27. 9. 2026 anwendbaren
  Normtext wieder (u. a. neue Definitionen zu Umweltaussagen, Nachhaltigkeitssiegeln,
  Zertifizierungssystemen, Haltbarkeit, Softwareaktualisierung, Betriebsstoff und Funktionalität
  in Art. 2 Buchst. ca und o–w aus RL (EU) 2024/825 sowie Ranking, Online-Marktplatz und die neue
  Öffnungsklausel Art. 3 Abs. 5–6 aus RL (EU) 2019/2161).
* Art. 3 Abs. 9 verweist im konsolidierten Text weiterhin auf „Finanzdienstleistungen“ im Sinne
  der Richtlinie 2002/65/EG, obwohl diese durch RL (EU) 2023/2673 mit Wirkung zum 19. 6. 2026
  aufgehoben und in die Verbraucherrechte-RL 2011/83/EU überführt wurde; gemäß **Art. 3 RL (EU)
  2023/2673** gelten Verweisungen auf die aufgehobene RL 2002/65/EG als Verweisungen auf die
  RL 2011/83/EU (Fernabsatz von Finanzdienstleistungen).

Modelliert:
* Art. 1 und Art. 2 Buchst. a–e, h–k, m–w: Verbraucher, Gewerbetreibender, Produkt (umfasst nach
  Art. 2 Buchst. c i. V. m. ErwG 12 RL (EU) 2024/825 sowohl **Waren als auch Dienstleistungen**,
  einschließlich Immobilien, digitaler Dienstleistungen und digitaler Inhalte), Geschäftspraxis (B2C),
  wesentliche Beeinflussung, berufliche Sorgfalt, Aufforderung zum Kauf, unzulässige Beeinflussung,
  geschäftliche Entscheidung, Ranking, Online-Marktplatz sowie die EmpCo-Definitionen
  Umweltaussage (Buchst. o), allgemeine Umweltaussage (Buchst. p), Nachhaltigkeitssiegel
  (Buchst. q), Zertifizierungssystem mit sämtlichen vier kumulativen Anforderungen (Buchst. r
  Ziff. i–iv), anerkannte hervorragende Umweltleistung (Buchst. s), Haltbarkeit (Buchst. t),
  Softwareaktualisierung (Buchst. u), Betriebsstoff (Buchst. v) und Funktionalität (Buchst. w).
* Art. 3 Abs. 1–10: B2C-Anwendungsbereich vor, während und nach Abschluss eines Handelsgeschäfts
  (Abs. 1), Unberührtheit des allgemeinen Vertragsrechts — unbeschadet der individuellen
  Verbraucherrechtsbehelfe nach Art. 11a — (Abs. 2), Gesundheit/Sicherheit (Abs. 3),
  Gerichtszuständigkeit (Abs. 7) und reglementierten Berufen (Abs. 8), **aspektspezifischer**
  Vorrang sektorspezifischen Unionsrechts im echten Kollisionsfall ohne mitgliedstaatlichen oder
  unternehmerischen Spielraum (Abs. 4, EuGH *Wind Tre*, C-54/17 Rn. 60–61), Bereichsausschluss
  Edelmetall-Feingehalt (Abs. 10) sowie die beiden Durchbrechungen der Vollharmonisierung (Art. 4):
  - Art. 3 Abs. 5 i. V. m. Abs. 6: strengere nationale Vorschriften bei unerbetenen Hausbesuchen
    und organisierten Ausflügen (nur verhältnismäßig, nicht diskriminierend, gerechtfertigt +
    unverzügliche Kommissionsmitteilung nach Abs. 6);
  - Art. 3 Abs. 9: restriktivere und strengere nationale Anforderungen für Finanzdienstleistungen
    und Immobilien (ohne Art.-3-Abs.-6-Mitteilungspflicht).
* Art. 4: Binnenmarkt- und Vollharmonisierungsgebot.
* Art. 5 Abs. 1–5: Verbot unlauterer Geschäftspraktiken, Verbraucherleitbild (Durchschnittsverbraucher,
  bestimmte Zielgruppe nach Abs. 2 Buchst. b, besonders schutzbedürftige Gruppe nach Abs. 3 samt
  Vorbehalt für übliche und rechtmäßige Werbeübertreibungen nach Abs. 3 Satz 2 — streng beschränkt
  auf den Maßstab besonders schutzbedürftiger Verbraucher in Abs. 3, keine allgemeine Ausnahme von
  Art. 5 Abs. 2) sowie die dreistufige Prüfungsabfolge:
  1. Per-se-Verbot nach Anhang I (Blacklist, Art. 5 Abs. 5) ohne Einzelfall-Relevanz- und ohne
     Sorgfaltsprüfung;
  2. Sondertatbestände der Art. 6–9 (Art. 5 Abs. 4: irreführend oder aggressiv) ohne gesonderte
     Prüfung der beruflichen Sorgfalt nach Art. 5 Abs. 2 Buchst. a;
  3. Generalklausel des Art. 5 Abs. 2 (kumulativ Verstoß gegen berufliche Sorgfalt und wesentliche
     Beeinflussung oder entsprechende Eignung).

Nicht modelliert:
* B2B-Werbung nach RL 2006/114/EG (früher RL 84/450/EWG, vgl. Art. 14 UGP-RL) sowie kulturell
  geprägte nationale Vorschriften über gute Sitten und Anstand im Einzelnen (ErwG 7).
* Konkrete Ausfüllung unbestimmter Rechtsbegriffe („berufliche Sorgfalt“, „wesentliche
  Beeinflussung“, „vernünftigerweise vorhersehbar“, „verhältnismäßig“): diese werden über
  `Option Bool` ehrlich als `.offen` geführt.
* Einzelne Tatbestände der Art. 6–9 und des Anhangs I (diese folgen in
  `EuLawLean.UGP.IrrefuehrungUndGreenwashing`).
-/

namespace EuLawLean.UGP

open EuLawLean

/-- Richtlinie 2005/29/EG über unlautere Geschäftspraktiken in der konsolidierten Fassung vom
    27. 9. 2026. -/
def ugpRL : Rechtsakt where
  celex := "02005L0029-20260927"
  kurz := "UGP-RL"
  titel := "Richtlinie 2005/29/EG über unlautere Geschäftspraktiken"
  fassung := "Konsolidierte Fassung vom 27. 9. 2026 inkl. Omnibus-RL (EU) 2019/2161 und EmpCo-RL (EU) 2024/825; Erwägungsgründe aus Erstfassung 32005L0029"

/-! ## Wörtliche Zitate (`02005L0029-20260927`, Erwägungsgründe aus `32005L0029`) -/

def art1 : Zitat := zitat "02005L0029-20260927" "Art. 1"
  "Zweck dieser Richtlinie ist es, durch Angleichung der Rechts- und Verwaltungsvorschriften der \
  Mitgliedstaaten über unlautere Geschäftspraktiken, die die wirtschaftlichen Interessen der \
  Verbraucher beeinträchtigen, zu einem reibungslosen Funktionieren des Binnenmarkts und zum \
  Erreichen eines hohen Verbraucherschutzniveaus beizutragen."

def art2_a : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. a"
  "„Verbraucher“ jede natürliche Person, die im Geschäftsverkehr im Sinne dieser Richtlinie zu \
  Zwecken handelt, die nicht ihrer gewerblichen, handwerklichen oder beruflichen Tätigkeit \
  zugerechnet werden können;"

def art2_b : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. b"
  "„Gewerbetreibender“ jede natürliche oder juristische Person, die im Geschäftsverkehr im Sinne \
  dieser Richtlinie im Rahmen ihrer gewerblichen, handwerklichen oder beruflichen Tätigkeit \
  handelt, und jede Person, die im Namen oder Auftrag des Gewerbetreibenden handelt;"

def art2_c : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. c"
  "„Produkte“ jede Ware oder Dienstleistung, einschließlich Immobilien, digitaler Dienstleistungen \
  und digitaler Inhalte, sowie Rechte und Verpflichtungen;"

def art2_d : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. d"
  "„Geschäftspraktiken von Unternehmen gegenüber Verbrauchern“ (nachstehend auch \
  „Geschäftspraktiken“ genannt) jede Handlung, Unterlassung, Verhaltensweise oder Erklärung, \
  kommerzielle Mitteilung einschließlich Werbung und Marketing eines Gewerbetreibenden, die \
  unmittelbar mit der Absatzförderung, dem Verkauf oder der Lieferung eines Produkts an \
  Verbraucher zusammenhängt;"

def art2_e : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. e"
  "„wesentliche Beeinflussung des wirtschaftlichen Verhaltens des Verbrauchers“ die Anwendung \
  einer Geschäftspraxis, um die Fähigkeit des Verbrauchers, eine informierte Entscheidung zu \
  treffen, spürbar zu beeinträchtigen und damit den Verbraucher zu einer geschäftlichen \
  Entscheidung zu veranlassen, die er andernfalls nicht getroffen hätte;"

def art2_h : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. h"
  "„berufliche Sorgfalt“ der Standard an Fachkenntnissen und Sorgfalt, bei denen billigerweise \
  davon ausgegangen werden kann, dass der Gewerbetreibende sie gegenüber dem Verbraucher gemäß \
  den anständigen Marktgepflogenheiten und/oder dem allgemeinen Grundsatz von Treu und Glauben \
  in seinem Tätigkeitsbereich anwendet;"

def art2_i : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. i"
  "„Aufforderung zum Kauf“ jede kommerzielle Kommunikation, die die Merkmale des Produkts und den \
  Preis in einer Weise angibt, die den Mitteln der verwendeten kommerziellen Kommunikation \
  angemessen ist und den Verbraucher dadurch in die Lage versetzt, einen Kauf zu tätigen;"

def art2_j : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. j"
  "„unzulässige Beeinflussung“ die Ausnutzung einer Machtposition gegenüber dem Verbraucher zur \
  Ausübung von Druck, auch ohne die Anwendung oder Androhung von körperlicher Gewalt, in einer \
  Weise, die die Fähigkeit des Verbrauchers zu einer informierten Entscheidung wesentlich \
  einschränkt;"

def art2_k : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. k"
  "„geschäftliche Entscheidung“ jede Entscheidung eines Verbraucher darüber, ob, wie und unter \
  welchen Bedingungen er einen Kauf tätigen, eine Zahlung insgesamt oder teilweise leisten, ein \
  Produkt behalten oder abgeben oder ein vertragliches Recht im Zusammenhang mit dem Produkt \
  ausüben will, unabhängig davon, ob der Verbraucher beschließt, tätig zu werden oder ein \
  Tätigwerden zu unterlassen;"

def art2_m : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. m"
  "„Ranking“ die relative Hervorhebung von Produkten, wie sie vom Gewerbetreibenden dargestellt, \
  organisiert oder kommuniziert wird, unabhängig von den technischen Mitteln, die für die \
  Darstellung, Organisation oder Kommunikation verwendet werden;"

def art2_n : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. n"
  "„Online-Marktplatz“ einen Dienst, der es Verbrauchern durch die Verwendung von Software, \
  einschließlich einer Website, eines Teils einer Website oder einer Anwendung, die vom oder im \
  Namen des Gewerbetreibenden betrieben wird, ermöglicht, Fernabsatzverträge mit anderen \
  Gewerbetreibenden oder Verbrauchern, abzuschließen;"

def art2_o : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. o"
  "‚Umweltaussage‘, unabhängig von ihrer Form, eine Aussage oder Darstellung, die nach \
  Unionsrecht oder nationalem Recht nicht verpflichtend ist, einschließlich Darstellungen durch \
  Text, Bilder, grafische Elemente oder Symbole wie beispielsweise Etiketten, Markennamen, \
  Firmennamen oder Produktbezeichnungen, im Kontext einer kommerziellen Kommunikation, und in der \
  ausdrücklich oder stillschweigend angegeben wird, dass ein Produkt, eine Produktkategorie, eine \
  Marke oder ein Gewerbetreibender eine positive oder keine Auswirkung auf die Umwelt hat oder \
  weniger schädlich für die Umwelt ist als andere Produkte, Produktkategorien, Marken bzw. \
  Gewerbetreibende oder seine bzw. ihre Auswirkung im Laufe der Zeit verbessert wurde;"

def art2_p : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. p"
  "‚allgemeine Umweltaussage‘ eine schriftlich oder mündlich getätigte Umweltaussage, \
  einschließlich über audiovisuelle Medien, die nicht auf einem Nachhaltigkeitssiegel enthalten \
  ist und bei der die Spezifizierung der Aussage nicht auf demselben Medium klar und in \
  hervorgehobener Weise angegeben ist;"

def art2_q : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. q"
  "‚Nachhaltigkeitssiegel‘ ein freiwilliges öffentliches oder privates Vertrauenssiegel, \
  Gütezeichen oder Ähnliches, mit dem Ziel, ein Produkt, ein Verfahren oder eine \
  Geschäftstätigkeit in Bezug auf ihre ökologischen oder sozialen Merkmale oder beides \
  hervorzuheben oder zu fördern, ausgenommen alle verpflichtenden Kennzeichnungen gemäß \
  Unionsrecht oder nationalem Recht;"

def art2_r : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. r"
  "‚Zertifizierungssystem‘ ein System der Überprüfung durch Dritte, mit dem zertifiziert wird, \
  dass ein Produkt, ein Verfahren oder eine Geschäftstätigkeit bestimmte Anforderungen erfüllt, \
  das die Verwendung eines entsprechenden Nachhaltigkeitssiegels ermöglicht, und dessen \
  Bedingungen, einschließlich seiner Anforderungen, öffentlich einsehbar sind und folgende \
  Kriterien erfüllen:"

def art2_r_i_iv : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. r Ziff. i–iv"
  "i) das System steht allen Gewerbetreibenden, die bereit und in der Lage sind, die Anforderungen \
  des Systems zu erfüllen, unter transparenten, lauteren und diskriminierungsfreien Bedingungen \
  offen; ii) die Anforderungen des Systems werden vom Systeminhaber in Absprache mit einschlägigen \
  Sachverständigen und Interessenträgern ausgearbeitet; iii) in dem System sind Verfahren für den \
  Umgang mit Verstößen gegen die Anforderungen des Systems festgelegt und es ist der Entzug oder \
  die Aussetzung der Verwendung des Nachhaltigkeitssiegels durch den Gewerbetreibenden im Falle \
  von Verstößen gegen die Anforderungen des Systems vorgesehen; und iv) die Überwachung der \
  Einhaltung der Anforderungen des Systems durch einen Gewerbetreibenden unterliegt einem \
  objektiven Verfahren und wird von einem Dritten durchgeführt, dessen Kompetenz und \
  Unabhängigkeit sowohl vom Systeminhaber als auch vom Gewerbetreibenden auf internationalen, \
  unionsweiten oder nationalen Normen und Verfahren beruht;"

def art2_s : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. s"
  "‚anerkannte hervorragende Umweltleistung‘ die Umweltleistung im Einklang mit der Verordnung \
  (EG) Nr. 66/2010 des Europäischen Parlaments und des Rates"

def art2_s_forts : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. s"
  "mit nationalen oder regionalen Umweltkennzeichenregelungen nach EN ISO 14024 Typ I, die in den \
  Mitgliedstaaten offiziell anerkannt sind, oder mit Umwelthöchstleistungen nach sonstigem \
  geltenden Unionsrecht;"

def art2_t : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. t"
  "‚Haltbarkeit‘ die Haltbarkeit im Sinne des Artikels 2 Nummer 13 der Richtlinie (EU) 2019/771;"

def art2_u : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. u"
  "‚Softwareaktualisierung‘ eine Aktualisierung, einschließlich einer Sicherheitsaktualisierung, \
  die für den Erhalt der Vertragsmäßigkeit von Waren mit digitalen Elementen, digitalen Inhalten \
  und digitalen Dienstleistungen nach der Richtlinie (EU) 2019/770 des Europäischen Parlaments \
  und des Rates"

def art2_u_forts : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. u"
  "und der Richtlinie (EU) 2019/771 erforderlich ist, oder eine Funktionsaktualisierung;"

def art2_v : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. v"
  "‚Betriebsstoff‘ jeden Bestandteil einer Ware, der wiederholt verbraucht wird und ersetzt oder \
  aufgefüllt werden muss, damit die Ware bestimmungsgemäß funktioniert;"

def art2_w : Zitat := zitat "02005L0029-20260927" "Art. 2 Buchst. w"
  "‚Funktionalität‘ die Funktionalität im Sinne des Artikels 2 Nummer 9 der Richtlinie (EU) 2019/771."

def art3_1 : Zitat := zitat "02005L0029-20260927" "Art. 3 Abs. 1"
  "Diese Richtlinie gilt für unlautere Geschäftspraktiken im Sinne des Artikels 5 von Unternehmen \
  gegenüber Verbrauchern vor, während und nach Abschluss eines auf ein Produkt bezogenen \
  Handelsgeschäfts."

def art3_2 : Zitat := zitat "02005L0029-20260927" "Art. 3 Abs. 2"
  "Diese Richtlinie lässt das Vertragsrecht und insbesondere die Bestimmungen über die Wirksamkeit, \
  das Zustandekommen oder die Wirkungen eines Vertrags unberührt."

def art3_3 : Zitat := zitat "02005L0029-20260927" "Art. 3 Abs. 3"
  "Diese Richtlinie lässt die Rechtsvorschriften der Gemeinschaft oder der Mitgliedstaaten in \
  Bezug auf die Gesundheits- und Sicherheitsaspekte von Produkten unberührt."

def art3_4 : Zitat := zitat "02005L0029-20260927" "Art. 3 Abs. 4"
  "Kollidieren die Bestimmungen dieser Richtlinie mit anderen Rechtsvorschriften der Gemeinschaft, \
  die besondere Aspekte unlauterer Geschäftspraktiken regeln, so gehen die Letzteren vor und sind \
  für diese besonderen Aspekte maßgebend."

def art3_5 : Zitat := zitat "02005L0029-20260927" "Art. 3 Abs. 5"
  "Diese Richtlinie hindert die Mitgliedstaaten nicht daran, Bestimmungen zum Schutz der \
  berechtigten Interessen der Verbraucher in Bezug auf aggressive oder irreführende Vermarktungs- \
  oder Verkaufspraktiken im Zusammenhang mit unerbetenen Besuchen eines Gewerbetreibenden in der \
  Wohnung eines Verbrauchers oder Ausflügen, die von einem Gewerbetreibenden in der Absicht oder \
  mit dem Ergebnis organisiert werden, dass für den Verkauf von Produkten bei Verbrauchern \
  geworben wird oder Produkte an Verbraucher verkauft werden, zu erlassen. Diese Bestimmungen \
  müssen verhältnismäßig, nicht diskriminierend und aus Gründen des Verbraucherschutzes \
  gerechtfertigt sein."

def art3_6 : Zitat := zitat "02005L0029-20260927" "Art. 3 Abs. 6"
  "Die Mitgliedstaaten teilen der Kommission unverzüglich die auf der Grundlage von Absatz 5 \
  erlassenen nationalen Vorschriften sowie alle nachfolgenden Änderungen mit."

def art3_7 : Zitat := zitat "02005L0029-20260927" "Art. 3 Abs. 7"
  "Diese Richtlinie lässt die Bestimmungen über die Zuständigkeit der Gerichte unberührt."

def art3_8 : Zitat := zitat "02005L0029-20260927" "Art. 3 Abs. 8"
  "Diese Richtlinie lässt alle Niederlassungs- oder Genehmigungsbedingungen, berufsständischen \
  Verhaltenskodizes oder andere spezifische Regeln für reglementierte Berufe unberührt, damit die \
  strengen Integritätsstandards, die die Mitgliedstaaten den in dem Beruf tätigen Personen nach \
  Maßgabe des Gemeinschaftsrechts auferlegen können, gewährleistet bleiben."

def art3_9 : Zitat := zitat "02005L0029-20260927" "Art. 3 Abs. 9"
  "Im Zusammenhang mit „Finanzdienstleistungen“ im Sinne der Richtlinie 2002/65/EG und Immobilien \
  können die Mitgliedstaaten Anforderungen stellen, die im Vergleich zu dem durch diese Richtlinie \
  angeglichenen Bereich restriktiver und strenger sind."

def art3_10 : Zitat := zitat "02005L0029-20260927" "Art. 3 Abs. 10"
  "Diese Richtlinie gilt nicht für die Anwendung der Rechts- und Verwaltungsvorschriften der \
  Mitgliedstaaten in Bezug auf die Zertifizierung und Angabe des Feingehalts von Artikeln aus \
  Edelmetall."

def art4 : Zitat := zitat "02005L0029-20260927" "Art. 4"
  "Die Mitgliedstaaten dürfen den freien Dienstleistungsverkehr und den freien Warenverkehr nicht \
  aus Gründen, die mit dem durch diese Richtlinie angeglichenen Bereich zusammenhängen, \
  einschränken."

def art5_1 : Zitat := zitat "02005L0029-20260927" "Art. 5 Abs. 1"
  "Unlautere Geschäftspraktiken sind verboten."

def art5_2 : Zitat := zitat "02005L0029-20260927" "Art. 5 Abs. 2"
  "Eine Geschäftspraxis ist unlauter, wenn a) sie den Erfordernissen der beruflichen \
  Sorgfaltspflicht widerspricht und b) sie in Bezug auf das jeweilige Produkt das wirtschaftliche \
  Verhalten des Durchschnittsverbrauchers, den sie erreicht oder an den sie sich richtet oder des \
  durchschnittlichen Mitglieds einer Gruppe von Verbrauchern, wenn sich eine Geschäftspraxis an \
  eine bestimmte Gruppe von Verbrauchern wendet, wesentlich beeinflusst oder dazu geeignet ist, \
  es wesentlich zu beeinflussen."

def art5_3 : Zitat := zitat "02005L0029-20260927" "Art. 5 Abs. 3"
  "Geschäftspraktiken, die voraussichtlich in einer für den Gewerbetreibenden vernünftigerweise \
  vorhersehbaren Art und Weise das wirtschaftliche Verhalten nur einer eindeutig identifizierbaren \
  Gruppe von Verbrauchern wesentlich beeinflussen, die aufgrund von geistigen oder körperlichen \
  Gebrechen, Alter oder Leichtgläubigkeit im Hinblick auf diese Praktiken oder die ihnen zugrunde \
  liegenden Produkte besonders schutzbedürftig sind, werden aus der Perspektive eines \
  durchschnittlichen Mitglieds dieser Gruppe beurteilt. Die übliche und rechtmäßige Werbepraxis, \
  übertriebene Behauptungen oder nicht wörtlich zu nehmende Behauptungen aufzustellen, bleibt \
  davon unberührt."

def art5_4 : Zitat := zitat "02005L0029-20260927" "Art. 5 Abs. 4"
  "Unlautere Geschäftspraktiken sind insbesondere solche, die a) irreführend im Sinne der Artikel \
  6 und 7 oder b) aggressiv im Sinne der Artikel 8 und 9 sind."

def art5_5 : Zitat := zitat "02005L0029-20260927" "Art. 5 Abs. 5"
  "Anhang I enthält eine Liste jener Geschäftspraktiken, die unter allen Umständen als unlauter \
  anzusehen sind. Diese Liste gilt einheitlich in allen Mitgliedstaaten und kann nur durch eine \
  Änderung dieser Richtlinie abgeändert werden."

def erwg7_sitten : Zitat := zitat "32005L0029" "ErwG 7"
  "Sie bezieht sich nicht auf die gesetzlichen Anforderungen in Fragen der guten Sitten und des \
  Anstands, die in den Mitgliedstaaten sehr unterschiedlich sind."

def erwg9_finanzImmobilien : Zitat := zitat "32005L0029" "ErwG 9"
  "Deshalb lässt diese Richtlinie im Bereich der Finanzdienstleistungen und Immobilien das Recht \
  der Mitgliedstaaten unberührt, zum Schutz der wirtschaftlichen Interessen der Verbraucher über \
  ihre Bestimmungen hinauszugehen."

def erwg17_blacklist : Zitat := zitat "32005L0029" "ErwG 17"
  "Anhang I enthält daher eine umfassende Liste solcher Praktiken. Hierbei handelt es sich um die \
  einzigen Geschäftspraktiken, die ohne eine Beurteilung des Einzelfalls anhand der Bestimmungen \
  der Artikel 5 bis 9 als unlauter gelten können."

def erwg18_durchschnittsverbraucher : Zitat := zitat "32005L0029" "ErwG 18"
  "nimmt diese Richtlinie den Durchschnittsverbraucher, der angemessen gut unterrichtet und \
  angemessen aufmerksam und kritisch ist, unter Berücksichtigung sozialer, kultureller und \
  sprachlicher Faktoren in der Auslegung des Gerichtshofs als Maßstab"

/-! ## Hilfsoperationen für ehrliche dreiwertige Logik -/

/-- Dreiwertige Konjunktion (`Ergebnis`): `.nein` dominiert, nur zwei `.ja` ergeben `.ja`. -/
def ergebnisUnd : Ergebnis → Ergebnis → Ergebnis
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Dreiwertige Disjunktion (`Ergebnis`): `.ja` dominiert, nur zwei `.nein` ergeben `.nein`. -/
def ergebnisOder : Ergebnis → Ergebnis → Ergebnis
  | .ja, _ => .ja
  | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Dreiwertige Negation (`Ergebnis`: `.ja ↔ .nein`, `.offen → .offen`). -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Wandelt `Option Bool` ehrlich in `Ergebnis` um (`none` → `.offen`). -/
def optionBoolZuErgebnis : Option Bool → Ergebnis
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- Dreiwertige Negation von `Option Bool` nach `Ergebnis`. -/
def optionBoolNichtZuErgebnis : Option Bool → Ergebnis
  | some true => .nein
  | some false => .ja
  | none => .offen

theorem ergebnisUnd_eq_ja (a b : Ergebnis) :
    ergebnisUnd a b = .ja ↔ a = .ja ∧ b = .ja := by
  cases a <;> cases b <;> decide

theorem optionBoolZuErgebnis_eq_ja (o : Option Bool) :
    optionBoolZuErgebnis o = .ja ↔ o = some true := by
  cases o with
  | none => decide
  | some b => cases b <;> decide

/-! ## Art. 2: Begriffsbestimmungen (einschließlich EmpCo-Definitionen Buchst. o–w) -/

/-- Art. 2 Buchst. a und b: Einordnung des geschäftlichen Verhältnisses. -/
inductive BeziehungsArt where
  | b2c
  | b2b
  | c2c
  | c2b
deriving DecidableEq, Repr

/-- Art. 3 Abs. 1: Zeitpunkt der Geschäftspraxis im Verhältnis zum Handelsgeschäft. -/
inductive GeschaeftsPhase where
  | vorAbschluss
  | waehrendAbschluss
  | nachAbschluss
deriving DecidableEq, Repr

/-- Art. 2 Buchst. c, ca und Art. 3 Abs. 9–10: Produktkategorien. -/
inductive ProduktArt where
  | ware
  | wareMitDigitalenElementen
  | dienstleistung
  | digitaleDienstleistung
  | digitalerInhalt
  | immobilie
  | finanzdienstleistung
  | rechteUndVerpflichtungen
  | edelmetallFeingehalt
deriving DecidableEq, Repr

/-- Art. 2 Buchst. a: Sachverhalt zur Verbrauchereigenschaft. -/
structure VerbraucherLageArt2a where
  natuerlichePerson : Bool
  ausserhalbGewerblicherHandwerklicherBeruflicherTaetigkeit : Option Bool
deriving DecidableEq, Repr

/-- Art. 2 Buchst. a: Prüft die Verbrauchereigenschaft. -/
def istVerbraucherArt2a (v : VerbraucherLageArt2a) : Ergebnis :=
  if !v.natuerlichePerson then .nein
  else optionBoolZuErgebnis v.ausserhalbGewerblicherHandwerklicherBeruflicherTaetigkeit

/-- Art. 2 Buchst. b: Sachverhalt zur Eigenschaft als Gewerbetreibender. -/
structure GewerbetreibenderLageArt2b where
  handeltImRahmenEigenerGewerblicherTaetigkeit : Option Bool
  handeltImNamenOderAuftragEinesGewerbetreibenden : Option Bool
deriving DecidableEq, Repr

/-- Art. 2 Buchst. b: Prüft die Eigenschaft als Gewerbetreibender. -/
def istGewerbetreibenderArt2b (g : GewerbetreibenderLageArt2b) : Ergebnis :=
  ergebnisOder
    (optionBoolZuErgebnis g.handeltImRahmenEigenerGewerblicherTaetigkeit)
    (optionBoolZuErgebnis g.handeltImNamenOderAuftragEinesGewerbetreibenden)

/-- Art. 2 Buchst. o und p (EmpCo): Sachverhalt zu einer Umweltaussage bzw. allgemeinen
    Umweltaussage. -/
structure UmweltaussageLageArt2 where
  /-- Ist die Aussage nach Unionsrecht oder nationalem Recht gesetzlich verpflichtend? -/
  gesetzlichVerpflichtend : Bool
  /-- Erfolgt die Aussage im Kontext einer kommerziellen Kommunikation? -/
  imKontextKommerziellerKommunikation : Bool
  /-- Gibt sie ausdrücklich oder stillschweigend positive, keine oder geringere/verbesserte
      Umweltauswirkungen an? -/
  umweltBezugAusdruecklichOderStillschweigend : Option Bool
  /-- Ist die Aussage auf einem Nachhaltigkeitssiegel enthalten (Ausschluss der allgemeinen
      Umweltaussage nach Buchst. p)? -/
  aufNachhaltigkeitssiegelEnthalten : Bool
  /-- Ist die Spezifizierung der Aussage auf demselben Medium klar und in hervorgehobener Weise
      angegeben? -/
  spezifizierungKlarUndHervorgehobenImSelbenMedium : Option Bool
deriving DecidableEq, Repr

/-- Art. 2 Buchst. o: Liegt eine „Umweltaussage“ im Sinne der Richtlinie vor?
    Gesetzlich verpflichtende Aussagen und Aussagen außerhalb kommerzieller Kommunikation sind
    keine Umweltaussagen. -/
def istUmweltaussageArt2o (u : UmweltaussageLageArt2) : Ergebnis :=
  if u.gesetzlichVerpflichtend || !u.imKontextKommerziellerKommunikation then .nein
  else optionBoolZuErgebnis u.umweltBezugAusdruecklichOderStillschweigend

/-- Art. 2 Buchst. p: Liegt eine „allgemeine Umweltaussage“ vor?
    Erforderlich sind: (1) Umweltaussage nach Buchst. o, (2) nicht auf einem Nachhaltigkeitssiegel
    enthalten und (3) keine klare und hervorgehobene Spezifizierung auf demselben Medium. -/
def istAllgemeineUmweltaussageArt2p (u : UmweltaussageLageArt2) : Ergebnis :=
  if u.aufNachhaltigkeitssiegelEnthalten then .nein
  else
    ergebnisUnd
      (istUmweltaussageArt2o u)
      (optionBoolNichtZuErgebnis u.spezifizierungKlarUndHervorgehobenImSelbenMedium)

/-- Art. 2 Buchst. q (EmpCo): Sachverhalt zu einem Nachhaltigkeitssiegel. -/
structure NachhaltigkeitssiegelLageArt2q where
  /-- Handelt es sich um eine verpflichtende Kennzeichnung nach Unionsrecht oder nationalem
      Recht (z. B. EU-Energielabel)? -/
  verpflichtendeKennzeichnung : Bool
  /-- Handelt es sich um ein freiwilliges öffentliches oder privates Vertrauenssiegel,
      Gütezeichen oder Ähnliches? -/
  freiwilligesSiegelOderGuetezeichen : Bool
  /-- Ziel: ökologische oder soziale Merkmale (oder beides) hervorzuheben oder zu fördern. -/
  foerdertOekologischeOderSozialeMerkmale : Option Bool
deriving DecidableEq, Repr

/-- Art. 2 Buchst. q: Liegt ein „Nachhaltigkeitssiegel“ vor? -/
def istNachhaltigkeitssiegelArt2q (s : NachhaltigkeitssiegelLageArt2q) : Ergebnis :=
  if s.verpflichtendeKennzeichnung || !s.freiwilligesSiegelOderGuetezeichen then .nein
  else optionBoolZuErgebnis s.foerdertOekologischeOderSozialeMerkmale

/-- Art. 2 Buchst. r Ziff. i–iv (EmpCo): Sachverhalt zu einem Zertifizierungssystem.
    Alle vier Kriterien (i–iv) sowie Drittprüfung und öffentliche Einsehbarkeit müssen kumulativ
    erfüllt sein. -/
structure ZertifizierungssystemLageArt2r where
  /-- System der Überprüfung durch Dritte zur Zertifizierung bestimmter Anforderungen. -/
  ueberpruefungDurchDritte : Bool
  /-- Bedingungen einschließlich Anforderungen sind öffentlich einsehbar. -/
  bedingungenOeffentlichEinsehbar : Bool
  /-- Ziff. i: offen für alle geeigneten Gewerbetreibenden unter transparenten, lauteren und
      diskriminierungsfreien Bedingungen. -/
  kriterium1OffenTransparentDiskriminierungsfrei : Option Bool
  /-- Ziff. ii: Anforderungen in Absprache mit einschlägigen Sachverständigen und
      Interessenträgern ausgearbeitet. -/
  kriterium2AbspracheSachverstaendigeInteressentraeger : Option Bool
  /-- Ziff. iii: Verstossverfahren sowie Entzug oder Aussetzung der Siegelnutzung vorgesehen. -/
  kriterium3VerstossverfahrenUndEntzugOderAussetzung : Option Bool
  /-- Ziff. iv: objektive Einhaltungsüberwachung durch kompetenten, vom Systeminhaber und
      Gewerbetreibenden unabhängigen Dritten auf Basis anerkannter Normen/Verfahren. -/
  kriterium4ObjektiveUeberwachungUnabhaengigerDritter : Option Bool
deriving DecidableEq, Repr

/-- Art. 2 Buchst. r: Erfüllt ein System sämtliche Anforderungen an ein „Zertifizierungssystem“? -/
def erfuelltZertifizierungssystemArt2r (z : ZertifizierungssystemLageArt2r) : Ergebnis :=
  if !z.ueberpruefungDurchDritte || !z.bedingungenOeffentlichEinsehbar then .nein
  else
    ergebnisUnd (optionBoolZuErgebnis z.kriterium1OffenTransparentDiskriminierungsfrei) <|
    ergebnisUnd (optionBoolZuErgebnis z.kriterium2AbspracheSachverstaendigeInteressentraeger) <|
    ergebnisUnd (optionBoolZuErgebnis z.kriterium3VerstossverfahrenUndEntzugOderAussetzung)
      (optionBoolZuErgebnis z.kriterium4ObjektiveUeberwachungUnabhaengigerDritter)

/-- Art. 2 Buchst. s (EmpCo): Anerkannte hervorragende Umweltleistung. -/
inductive UmweltleistungsNachweisArt2s where
  | euUmweltzeichenVO66_2010
  | offiziellAnerkanntISO14024TypI
  | umwelthoechstleistungSonstigesUnionsrecht
  | eigenerOderSonstigerNachweis
deriving DecidableEq, Repr

/-- Art. 2 Buchst. s: Belegt der Nachweis eine „anerkannte hervorragende Umweltleistung“? -/
def istAnerkannteHervorragendeUmweltleistungArt2s : UmweltleistungsNachweisArt2s → Bool
  | .euUmweltzeichenVO66_2010 => true
  | .offiziellAnerkanntISO14024TypI => true
  | .umwelthoechstleistungSonstigesUnionsrecht => true
  | .eigenerOderSonstigerNachweis => false

/-- Art. 2 Buchst. u (EmpCo): Arten einer Softwareaktualisierung. -/
inductive SoftwareaktualisierungsArtArt2u where
  | vertragsmaessigkeitsAktualisierung
  | sicherheitsaktualisierung
  | funktionsaktualisierung
  | keineSoftwareaktualisierung
deriving DecidableEq, Repr

/-- Art. 2 Buchst. u: Liegt eine „Softwareaktualisierung“ im Sinne der UGP-RL vor? -/
def istSoftwareaktualisierungArt2u : SoftwareaktualisierungsArtArt2u → Bool
  | .keineSoftwareaktualisierung => false
  | _ => true

/-! ## Art. 3 und Art. 4: Anwendungsbereich, Sektorvorrang und Vollharmonisierung -/

/-- Art. 3 Abs. 4 (EuGH *Wind Tre*, C-54/17 und C-55/17, Rn. 60–61): Sachverhalt zur
    aspektspezifischen Kollision mit einer sektorspezifischen Unionsvorschrift.
    Eine Sektorvorschrift verdrängt **nicht** die gesamte UGP-RL, sondern ausschließlich
    „für diese besonderen Aspekte“ und nur dann, wenn sie unvereinbare zwingende Verpflichtungen
    ohne Spielraum für Mitgliedstaaten oder Gewerbetreibende auferlegt. -/
structure SektorKollisionArt3Abs4 where
  /-- Besteht eine andere Rechtsvorschrift der Union, die besondere Aspekte unlauterer
      Geschäftspraktiken regelt? -/
  sektorVorschriftBesteht : Bool
  /-- Betrifft die konkrete Prüfung gerade diesen geregelten besonderen Aspekt
      („für diese besonderen Aspekte“)? Andere Aspekte derselben Geschäftspraxis bleiben von der
      UGP-RL unberührt. -/
  pruefungBetrifftDiesenBesonderenAspekt : Bool
  /-- Auferlegt die sektorspezifische Vorschrift unvereinbare zwingende Verpflichtungen ohne
      Spielraum (*Wind Tre* C-54/17 Rn. 60–61)? `none` = Kollisionsprüfung offen. -/
  unvereinbareZwingendePflichtOhneSpielraum : Option Bool := none
deriving DecidableEq, Repr

/-- Art. 3 Abs. 4: Verdrängt die sektorspezifische Unionsvorschrift die UGP-RL für den konkret
    geprüften besonderen Aspekt?
    * `.nein`, wenn keine Sektorvorschrift besteht, ein anderer Aspekt geprüft wird oder die
      Sektorvorschrift keinen unvereinbaren Zwang ohne Spielraum auferlegt (`some false`).
    * `.ja` nur bei echter Kollision genau für diesen besonderen Aspekt (`some true`).
    * `.offen`, wenn derselbe besondere Aspekt betroffen ist, das Vorliegen einer unvereinbaren
      zwingenden Pflicht ohne Spielraum aber offen bleibt (`none`). -/
def sektorrechtVerdraengtUgpFuerAspektArt3Abs4 (k : SektorKollisionArt3Abs4) : Ergebnis :=
  if !k.sektorVorschriftBesteht || !k.pruefungBetrifftDiesenBesonderenAspekt then .nein
  else optionBoolZuErgebnis k.unvereinbareZwingendePflichtOhneSpielraum

/-- Art. 3 Abs. 1–4, 7–8 und 10: Sachverhalt zum Anwendungsbereich der UGP-RL. -/
structure AnwendungsbereichLageArt3 where
  /-- Geschäftsbeziehung (nur B2C fällt unter Art. 3 Abs. 1). -/
  beziehung : BeziehungsArt
  /-- Betroffenes Produkt (Edelmetall-Feingehalt ausgeschlossen nach Art. 3 Abs. 10). -/
  produkt : ProduktArt
  /-- Phase vor, während oder nach Abschluss des Handelsgeschäfts (alle von Art. 3 Abs. 1 erfasst). -/
  phase : GeschaeftsPhase
  /-- Art. 2 Buchst. d: unmittelbarer Zusammenhang mit Absatzförderung, Verkauf oder Lieferung. -/
  unmittelbarerZusammenhangMitAbsatzVerkaufLieferung : Option Bool
  /-- Art. 3 Abs. 4 (*Wind Tre* C-54/17 Rn. 60–61): aspektspezifische Kollision mit zwingendem
      sektorspezifischem Unionsrecht ohne Spielraum. -/
  sektorKollisionArt3Abs4 : SektorKollisionArt3Abs4
  /-- Art. 3 Abs. 2: betrifft ausschließlich allgemeines Vertragsrecht (Wirksamkeit, Zustandekommen,
      Wirkungen eines Vertrags). Blockiert **nicht** die individuellen Verbraucherrechtsbehelfe
      nach Art. 11a (eingefügt durch Omnibus-RL (EU) 2019/2161). -/
  betrifftNurVertragsrechtArt3Abs2 : Bool
  /-- Geht es um einen individuellen Verbraucherrechtsbehelf nach Art. 11a (Schadenersatz,
      Preisminderung, Vertragsbeendigung)? Falls `true`, sperrt Art. 3 Abs. 2 die Anwendbarkeit
      der UGP-RL nicht. -/
  istIndividualrechtsbehelfArt11a : Bool
  /-- Art. 3 Abs. 3: betrifft ausschließlich Gesundheits- oder Sicherheitsaspekte von Produkten. -/
  betrifftNurGesundheitSicherheitArt3Abs3 : Bool
  /-- Art. 3 Abs. 7: betrifft ausschließlich Gerichtszuständigkeit. -/
  betrifftNurGerichtszustaendigkeitArt3Abs7 : Bool
  /-- Art. 3 Abs. 8: betrifft ausschließlich Niederlassungs- oder Genehmigungsbedingungen oder
      Integritätsregeln reglementierter Berufe. -/
  betrifftNurReglementierteBerufeArt3Abs8 : Bool
deriving DecidableEq, Repr

/-- Art. 3 Abs. 1–4, 7–8 und 10: Ist die UGP-RL auf die fragliche Praxis/Norm (für den konkret
    geprüften Aspekt) anwendbar?
    * `betrifftNurVertragsrechtArt3Abs2` sperrt die Anwendung nur außerhalb individueller
      Verbraucherrechtsbehelfe nach Art. 11a (`!a.istIndividualrechtsbehelfArt11a`).
    * Nach Art. 3 Abs. 4 verdrängt sektorspezifisches Unionsrecht die UGP-RL nur für den konkret
      geregelten besonderen Aspekt und nur bei unvereinbarer zwingender Pflicht ohne Spielraum
      (*Wind Tre* C-54/17 Rn. 60–61); bei `none` bleibt die Anwendbarkeit ehrlich `.offen`. -/
def ugpAnwendbarArt3 (a : AnwendungsbereichLageArt3) : Ergebnis :=
  if a.beziehung != .b2c then .nein
  else if a.produkt == .edelmetallFeingehalt then .nein
  else if (a.betrifftNurVertragsrechtArt3Abs2 && !a.istIndividualrechtsbehelfArt11a) ||
          a.betrifftNurGesundheitSicherheitArt3Abs3 ||
          a.betrifftNurGerichtszustaendigkeitArt3Abs7 ||
          a.betrifftNurReglementierteBerufeArt3Abs8 then .nein
  else
    ergebnisUnd
      (optionBoolZuErgebnis a.unmittelbarerZusammenhangMitAbsatzVerkaufLieferung)
      (ergebnisNicht (sektorrechtVerdraengtUgpFuerAspektArt3Abs4 a.sektorKollisionArt3Abs4))

/-- Kategorien nationaler Vorschriften im Verhältnis zum Vollharmonisierungsgebot des Art. 4. -/
inductive NationaleRegelungsKategorie where
  /-- Allgemeiner durch die UGP-RL vollharmonisierter Bereich (Art. 4). -/
  | allgemeinerHarmonisierterBereich
  /-- Finanzdienstleistungen i. S. d. RL 2002/65/EG (Art. 3 Abs. 9; seit Aufhebung der
      RL 2002/65/EG zum 19. 6. 2026 gemäß Art. 3 RL (EU) 2023/2673 als Verweisung auf die
      RL 2011/83/EU zu lesen). -/
  | finanzdienstleistungenArt3Abs9
  /-- Immobilien (Art. 3 Abs. 9). -/
  | immobilienArt3Abs9
  /-- Unerbetene Besuche in der Wohnung eines Verbrauchers (Art. 3 Abs. 5). -/
  | unerbeteneHausbesucheArt3Abs5
  /-- Organisierte Verkaufs- und Werbeausflüge (Art. 3 Abs. 5). -/
  | organisierteAusfluegeArt3Abs5
  /-- Gesundheits- und Sicherheitsaspekte von Produkten (Art. 3 Abs. 3). -/
  | gesundheitSicherheitArt3Abs3
  /-- Spezifische Integritätsregeln für reglementierte Berufe (Art. 3 Abs. 8). -/
  | reglementierteBerufeArt3Abs8
  /-- Nationale Vorschriften zu guten Sitten und Anstand ohne Wahlfreiheitsbezug (ErwG 7). -/
  | guteSittenAnstandErwg7
deriving DecidableEq, Repr

/-- Sachverhalt zur Zulässigkeit strengerer nationaler Vorschriften unter Art. 4 i. V. m. Art. 3
    Abs. 3, 5, 6, 8 und 9. -/
structure NationaleVerschaerfungLage where
  kategorie : NationaleRegelungsKategorie
  /-- Ist die nationale Vorschrift strenger oder restriktiver als die UGP-RL? -/
  strengerOderRestriktiverAlsUGP : Bool
  /-- Art. 3 Abs. 5 Satz 2: verhältnismäßig, nicht diskriminierend und aus Gründen des
      Verbraucherschutzes gerechtfertigt (nur für Art. 3 Abs. 5 erforderlich). -/
  verhaeltnismaessigNichtDiskriminierendGerechtfertigt : Option Bool
deriving DecidableEq, Repr

/-- Art. 4 i. V. m. Art. 3 Abs. 3, 5, 8 und 9: Darf ein Mitgliedstaat im jeweiligen Bereich eine
    strengere/restriktivere nationale Vorschrift erlassen oder anwenden?
    * Im allgemeinen harmonisierten Bereich sperrt Art. 4 (Vollharmonisierung) strengere
      nationale Anforderungen (`.nein`).
    * Bei Finanzdienstleistungen und Immobilien eröffnet Art. 3 Abs. 9 ausdrücklich strengere und
      restriktivere nationale Anforderungen (`.ja`, vorbehaltlich des nicht modellierten
      Unionsprimärrechts).
    * Bei unerbetenen Hausbesuchen und organisierten Ausflügen erlaubt Art. 3 Abs. 5 strengere
      nationale Vorschriften nur bei Verhältnismäßigkeit, Nichtdiskriminierung und
      Verbraucherschutz-Rechtfertigung. -/
def nationaleVerschaerfungZulaessigArt4Art3 (n : NationaleVerschaerfungLage) : Ergebnis :=
  if !n.strengerOderRestriktiverAlsUGP then .ja
  else
    match n.kategorie with
    | .allgemeinerHarmonisierterBereich => .nein
    | .finanzdienstleistungenArt3Abs9 => .ja
    | .immobilienArt3Abs9 => .ja
    | .unerbeteneHausbesucheArt3Abs5 =>
      optionBoolZuErgebnis n.verhaeltnismaessigNichtDiskriminierendGerechtfertigt
    | .organisierteAusfluegeArt3Abs5 =>
      optionBoolZuErgebnis n.verhaeltnismaessigNichtDiskriminierendGerechtfertigt
    | .gesundheitSicherheitArt3Abs3 => .ja
    | .reglementierteBerufeArt3Abs8 => .ja
    | .guteSittenAnstandErwg7 => .ja

/-- Art. 3 Abs. 6: Unterliegt die mitgliedstaatliche Verschärfung der unverzüglichen
    Mitteilungspflicht an die Kommission?
    Nur für auf Art. 3 Abs. 5 gestützte Vorschriften über Hausbesuche und Ausflüge (`true`),
    nicht hingegen für strengere nationale Regeln nach Art. 3 Abs. 9 bei Finanzdienstleistungen
    oder Immobilien (`false`). -/
def kommissionsMitteilungspflichtArt3Abs6 : NationaleRegelungsKategorie → Bool
  | .unerbeteneHausbesucheArt3Abs5 => true
  | .organisierteAusfluegeArt3Abs5 => true
  | _ => false

/-! ## Art. 5: Verbraucherleitbild und dreistufige Prüfungsabfolge -/

/-- Art. 5 Abs. 2 Buchst. b und Abs. 3: Maßgebliche Verbraucherperspektive. -/
inductive VerbraucherMassstabArt5 where
  /-- Allgemeiner Durchschnittsverbraucher (Art. 5 Abs. 2 Buchst. b, ErwG 18). -/
  | durchschnittsverbraucher
  /-- Durchschnittliches Mitglied einer bestimmten Zielgruppe (Art. 5 Abs. 2 Buchst. b). -/
  | zielgruppenDurchschnitt
  /-- Durchschnittliches Mitglied einer besonders schutzbedürftigen Gruppe aufgrund geistiger
      oder körperlicher Gebrechen, Alter oder Leichtgläubigkeit (Art. 5 Abs. 3). -/
  | besondersSchutzbeduerftigeGruppe
deriving DecidableEq, Repr

/-- Art. 5 Abs. 2 Buchst. b und Abs. 3: Sachverhalt zur Bestimmung des Verbraucherleitbilds.
    Art. 5 Abs. 3 Satz 2 („Die übliche und rechtmäßige Werbepraxis, übertriebene Behauptungen
    oder nicht wörtlich zu nehmende Behauptungen aufzustellen, bleibt davon unberührt“) wirkt
    systematisch streng innerhalb des Art. 5 Abs. 3: Sie verhindert die Absenkung des Maßstabs auf
    die besonders schutzbedürftige Gruppe, begründet aber keine generelle Freistellung von der
    Generalklausel des Art. 5 Abs. 2. -/
structure VerbraucherLeitbildLageArt5 where
  /-- Wendet sich die Geschäftspraxis an eine bestimmte Zielgruppe von Verbrauchern? -/
  anBestimmteZielgruppeGerichtet : Bool
  /-- Beeinflusst die Praxis voraussichtlich das wirtschaftliche Verhalten nur einer eindeutig
      identifizierbaren, besonders schutzbedürftigen Gruppe (Gebrechen, Alter, Leichtgläubigkeit)? -/
  beeinflusstNurBesondersSchutzbeduerftigeGruppe : Bool
  /-- Ist diese Auswirkung für den Gewerbetreibenden vernünftigerweise vorhersehbar? -/
  fuerGewerbetreibendenVernuenftigerweiseVorhersehbar : Option Bool
  /-- Art. 5 Abs. 3 Satz 2: Handelt es sich um die übliche und rechtmäßige Werbepraxis,
      übertriebene oder nicht wörtlich zu nehmende Behauptungen aufzustellen? Da dieser Begriff
      wertungsbedürftig und zirkulär („rechtmäßige Werbepraxis“) ist, wird er ehrlich als
      `Option Bool := none` geführt. -/
  nurUeblicheRechtmaessigeWerbeuebertreibung : Option Bool := none
deriving DecidableEq, Repr

/-- Art. 5 Abs. 2 Buchst. b und Abs. 3: Bestimmt das maßgebliche Verbraucherleitbild.
    * Greift Art. 5 Abs. 3 Satz 2 (`nurUeblicheRechtmaessigeWerbeuebertreibung = some true`),
      bleibt es beim Regelmaßstab nach Art. 5 Abs. 2 Buchst. b (Durchschnittsverbraucher bzw.
      Zielgruppendurchschnitt), ohne Verschiebung auf `.besondersSchutzbeduerftigeGruppe`.
    * Bleibt die Vorhersehbarkeit oder die Einordnung als übliche/rechtmäßige Werbeübertreibung
      im Anwendungsbereich des Abs. 3 offen (`none`), bleibt auch der Maßstab offen (`none`). -/
def massgeblichesVerbraucherLeitbildArt5 (l : VerbraucherLeitbildLageArt5) :
    Option VerbraucherMassstabArt5 :=
  let regelMassstab : VerbraucherMassstabArt5 :=
    if l.anBestimmteZielgruppeGerichtet then .zielgruppenDurchschnitt
    else .durchschnittsverbraucher
  if !l.beeinflusstNurBesondersSchutzbeduerftigeGruppe then
    some regelMassstab
  else if l.nurUeblicheRechtmaessigeWerbeuebertreibung == some true then
    some regelMassstab
  else
    match l.fuerGewerbetreibendenVernuenftigerweiseVorhersehbar,
          l.nurUeblicheRechtmaessigeWerbeuebertreibung with
    | some true, some false => some .besondersSchutzbeduerftigeGruppe
    | some false, _ => some regelMassstab
    | _, _ => none

/-- Art. 5 Abs. 2: Sachverhalt der Generalklausel.
    Art. 5 Abs. 3 Satz 2 (Werbeübertreibung) betrifft allein den Maßstab besonders
    schutzbedürftiger Verbraucher in `VerbraucherLeitbildLageArt5` und stellt keine generelle
    Ausnahme dar, die Art. 5 Abs. 2 bei festgestellter Sorgfaltswidrigkeit und wesentlicher
    Beeinflussung ausschalten würde. -/
structure GeneralklauselLageArt5Abs2 where
  /-- Art. 5 Abs. 2 Buchst. a: Widerspricht die Praxis den Erfordernissen der beruflichen
      Sorgfaltspflicht (Art. 2 Buchst. h)? -/
  widersprichtBeruflicherSorgfalt : Option Bool
  /-- Art. 5 Abs. 2 Buchst. b / Abs. 3: Beeinflusst sie das wirtschaftliche Verhalten des
      maßgeblichen Verbrauchers wesentlich oder ist sie dazu geeignet (Art. 2 Buchst. e)? -/
  wesentlicheBeeinflussungOderEignung : Option Bool
deriving DecidableEq, Repr

/-- Art. 5 Abs. 2: Prüfung der Generalklausel (kumulativ Buchst. a und Buchst. b). -/
def pruefeGeneralklauselArt5Abs2 (g : GeneralklauselLageArt5Abs2) : Ergebnis :=
  ergebnisUnd
    (optionBoolZuErgebnis g.widersprichtBeruflicherSorgfalt)
    (optionBoolZuErgebnis g.wesentlicheBeeinflussungOderEignung)

/-- Tragende Stufe innerhalb der dreistufigen Unlauterkeitsprüfung des Art. 5 Abs. 1–5. -/
inductive UnlauterkeitsStufeArt5 where
  /-- Stufe 1: Per-se-Verbot nach Anhang I (Art. 5 Abs. 5) ohne Einzelfall-Relevanzprüfung. -/
  | stufe1AnhangIBlacklist
  /-- Stufe 2: Irreführende (Art. 6–7) oder aggressive (Art. 8–9) Geschäftspraxis (Art. 5 Abs. 4). -/
  | stufe2SondertatbestandArt6Bis9
  /-- Stufe 3: Generalklausel (Art. 5 Abs. 2). -/
  | stufe3GeneralklauselArt5Abs2
  /-- Keine der drei Stufen erfüllt: zulässige Geschäftspraxis. -/
  | nichtUnlauter
  /-- Mindestens eine nicht entschiedene Stufe verhindert ein abschließendes Ergebnis. -/
  | offen
deriving DecidableEq, Repr

/-- Eingabestruktur für die dreistufige Prüfung nach Art. 5 Abs. 1–5. -/
structure DreistufigePruefungLageArt5 where
  /-- Stufe 1 (Art. 5 Abs. 5): Ist ein Tatbestand des Anhangs I (Blacklist) erfüllt? -/
  anhangIBlacklist : Ergebnis
  /-- Stufe 2 (Art. 5 Abs. 4): Ist ein Sondertatbestand der Art. 6–9 erfüllt? -/
  sondertatbestandArt6Bis9 : Ergebnis
  /-- Stufe 3 (Art. 5 Abs. 2): Sachverhalt der Generalklausel. -/
  generalklausel : GeneralklauselLageArt5Abs2
deriving DecidableEq, Repr

/-- Art. 5 Abs. 1–5: Bestimmt die vorrangige tragende Stufe in der Prüfungsabfolge
    1. Anhang I (Blacklist) → 2. Art. 6–9 → 3. Generalklausel Art. 5 Abs. 2. -/
def bestimmeUnlauterkeitsStufeArt5 (p : DreistufigePruefungLageArt5) : UnlauterkeitsStufeArt5 :=
  if p.anhangIBlacklist == .ja then .stufe1AnhangIBlacklist
  else if p.sondertatbestandArt6Bis9 == .ja then .stufe2SondertatbestandArt6Bis9
  else
    let gk := pruefeGeneralklauselArt5Abs2 p.generalklausel
    if gk == .ja then .stufe3GeneralklauselArt5Abs2
    else if p.anhangIBlacklist == .nein && p.sondertatbestandArt6Bis9 == .nein && gk == .nein then
      .nichtUnlauter
    else
      .offen

/-- Art. 5 Abs. 1–5: Ist die Geschäftspraxis unlauter und damit nach Art. 5 Abs. 1 verboten? -/
def pruefeUnlauterkeitDreistufigArt5 (p : DreistufigePruefungLageArt5) : Ergebnis :=
  match bestimmeUnlauterkeitsStufeArt5 p with
  | .stufe1AnhangIBlacklist => .ja
  | .stufe2SondertatbestandArt6Bis9 => .ja
  | .stufe3GeneralklauselArt5Abs2 => .ja
  | .nichtUnlauter => .nein
  | .offen => .offen

/-! ## Grenzsätze und universelle Theoreme -/

/-- Beidseitige Grenzen zu den EmpCo-Definitionen in Art. 2 Buchst. o–u:
    Umweltaussage, allgemeine Umweltaussage, Nachhaltigkeitssiegel, Zertifizierungssystem (alle 4
    Kriterien), anerkannte hervorragende Umweltleistung und Softwareaktualisierung. -/
theorem art2_empco_definitionen_grenzen :
    let umwAllgemein : UmweltaussageLageArt2 :=
      ⟨false, true, some true, false, some false⟩
    let zertVoll : ZertifizierungssystemLageArt2r :=
      ⟨true, true, some true, some true, some true, some true⟩
    -- Art. 2 Buchst. o & p: Umweltaussage vs. allgemeine Umweltaussage
    istUmweltaussageArt2o umwAllgemein = .ja ∧
    istAllgemeineUmweltaussageArt2p umwAllgemein = .ja ∧
    istUmweltaussageArt2o { umwAllgemein with gesetzlichVerpflichtend := true } = .nein ∧
    istAllgemeineUmweltaussageArt2p { umwAllgemein with aufNachhaltigkeitssiegelEnthalten := true } = .nein ∧
    istAllgemeineUmweltaussageArt2p { umwAllgemein with spezifizierungKlarUndHervorgehobenImSelbenMedium := some true } = .nein ∧
    istAllgemeineUmweltaussageArt2p { umwAllgemein with spezifizierungKlarUndHervorgehobenImSelbenMedium := none } = .offen ∧
    -- Art. 2 Buchst. q: Nachhaltigkeitssiegel
    istNachhaltigkeitssiegelArt2q ⟨false, true, some true⟩ = .ja ∧
    istNachhaltigkeitssiegelArt2q ⟨true, true, some true⟩ = .nein ∧
    istNachhaltigkeitssiegelArt2q ⟨false, true, none⟩ = .offen ∧
    -- Art. 2 Buchst. r: Zertifizierungssystem erfordert alle 4 Kriterien
    erfuelltZertifizierungssystemArt2r zertVoll = .ja ∧
    erfuelltZertifizierungssystemArt2r { zertVoll with kriterium4ObjektiveUeberwachungUnabhaengigerDritter := some false } = .nein ∧
    erfuelltZertifizierungssystemArt2r { zertVoll with bedingungenOeffentlichEinsehbar := false } = .nein ∧
    erfuelltZertifizierungssystemArt2r { zertVoll with kriterium2AbspracheSachverstaendigeInteressentraeger := none } = .offen ∧
    -- Art. 2 Buchst. s & u: anerkannte hervorragende Umweltleistung & Softwareaktualisierung
    istAnerkannteHervorragendeUmweltleistungArt2s .euUmweltzeichenVO66_2010 = true ∧
    istAnerkannteHervorragendeUmweltleistungArt2s .eigenerOderSonstigerNachweis = false ∧
    istSoftwareaktualisierungArt2u .sicherheitsaktualisierung = true ∧
    istSoftwareaktualisierungArt2u .funktionsaktualisierung = true ∧
    istSoftwareaktualisierungArt2u .keineSoftwareaktualisierung = false := by
  decide

/-- Universeller Äquivalenzsatz zu Art. 2 Buchst. r: Ein System erfüllt die Definition des
    „Zertifizierungssystems“ genau dann (`.ja`), wenn eine Drittprüfung, öffentliche
    Einsehbarkeit und alle vier Einzelkriterien (Ziff. i bis iv) erfüllt sind. -/
theorem art2_r_zertifizierungssystem_iff (z : ZertifizierungssystemLageArt2r) :
    erfuelltZertifizierungssystemArt2r z = .ja ↔
      (z.ueberpruefungDurchDritte = true ∧
       z.bedingungenOeffentlichEinsehbar = true ∧
       z.kriterium1OffenTransparentDiskriminierungsfrei = some true ∧
       z.kriterium2AbspracheSachverstaendigeInteressentraeger = some true ∧
       z.kriterium3VerstossverfahrenUndEntzugOderAussetzung = some true ∧
       z.kriterium4ObjektiveUeberwachungUnabhaengigerDritter = some true) := by
  cases z with
  | mk d o k1 k2 k3 k4 =>
    cases d <;> cases o <;>
      simp [erfuelltZertifizierungssystemArt2r, ergebnisUnd_eq_ja, optionBoolZuErgebnis_eq_ja]

/-- Beidseitige Grenzen zu Art. 3 (Anwendungsbereich, aspektspezifischer Sektorvorrang nach
    *Wind Tre*, Vertragsrechtsklausel vs. Art. 11a, Ausnahmen) und Art. 4 (Vollharmonisierung vs.
    Art. 3 Abs. 5 und Art. 3 Abs. 9). -/
theorem art3_und_art4_anwendungsbereich_und_vollharmonisierung_grenzen :
    let keineKollision : SektorKollisionArt3Abs4 := ⟨false, false, none⟩
    let b2cBasis : AnwendungsbereichLageArt3 :=
      ⟨.b2c, .ware, .vorAbschluss, some true, keineKollision, false, false, false, false, false⟩
    -- Art. 3 Abs. 1–10: B2C vs. B2B, Phasen, aspektspezifischer Sektorvorrang (*Wind Tre*),
    -- Vertragsrecht vs. Art. 11a, Edelmetall-Ausschluss
    ugpAnwendbarArt3 b2cBasis = .ja ∧
    ugpAnwendbarArt3 { b2cBasis with phase := .nachAbschluss } = .ja ∧
    ugpAnwendbarArt3 { b2cBasis with beziehung := .b2b } = .nein ∧
    ugpAnwendbarArt3 { b2cBasis with produkt := .edelmetallFeingehalt } = .nein ∧
    ugpAnwendbarArt3 { b2cBasis with sektorKollisionArt3Abs4 := ⟨true, true, some true⟩ } = .nein ∧
    ugpAnwendbarArt3 { b2cBasis with sektorKollisionArt3Abs4 := ⟨true, false, some true⟩ } = .ja ∧
    ugpAnwendbarArt3 { b2cBasis with sektorKollisionArt3Abs4 := ⟨true, true, some false⟩ } = .ja ∧
    ugpAnwendbarArt3 { b2cBasis with sektorKollisionArt3Abs4 := ⟨true, true, none⟩ } = .offen ∧
    ugpAnwendbarArt3 { b2cBasis with betrifftNurVertragsrechtArt3Abs2 := true, istIndividualrechtsbehelfArt11a := false } = .nein ∧
    ugpAnwendbarArt3 { b2cBasis with betrifftNurVertragsrechtArt3Abs2 := true, istIndividualrechtsbehelfArt11a := true } = .ja ∧
    ugpAnwendbarArt3 { b2cBasis with unmittelbarerZusammenhangMitAbsatzVerkaufLieferung := none } = .offen ∧
    -- Art. 4 vs. Art. 3 Abs. 5 & Abs. 9
    nationaleVerschaerfungZulaessigArt4Art3 ⟨.allgemeinerHarmonisierterBereich, true, some true⟩ = .nein ∧
    nationaleVerschaerfungZulaessigArt4Art3 ⟨.allgemeinerHarmonisierterBereich, false, none⟩ = .ja ∧
    nationaleVerschaerfungZulaessigArt4Art3 ⟨.finanzdienstleistungenArt3Abs9, true, none⟩ = .ja ∧
    nationaleVerschaerfungZulaessigArt4Art3 ⟨.immobilienArt3Abs9, true, none⟩ = .ja ∧
    nationaleVerschaerfungZulaessigArt4Art3 ⟨.unerbeteneHausbesucheArt3Abs5, true, some true⟩ = .ja ∧
    nationaleVerschaerfungZulaessigArt4Art3 ⟨.unerbeteneHausbesucheArt3Abs5, true, some false⟩ = .nein ∧
    nationaleVerschaerfungZulaessigArt4Art3 ⟨.organisierteAusfluegeArt3Abs5, true, none⟩ = .offen ∧
    -- Mitteilungspflicht Art. 3 Abs. 6: nur Abs. 5, nicht Abs. 9
    kommissionsMitteilungspflichtArt3Abs6 .unerbeteneHausbesucheArt3Abs5 = true ∧
    kommissionsMitteilungspflichtArt3Abs6 .organisierteAusfluegeArt3Abs5 = true ∧
    kommissionsMitteilungspflichtArt3Abs6 .finanzdienstleistungenArt3Abs9 = false ∧
    kommissionsMitteilungspflichtArt3Abs6 .immobilienArt3Abs9 = false := by
  decide

/-- Universeller Satz zu Art. 3 Abs. 4 (EuGH *Wind Tre*, C-54/17 Rn. 60–61):
    1. Nur wenn eine sektorspezifische Unionsvorschrift denselben besonderen Aspekt regelt **und**
       unvereinbare zwingende Verpflichtungen ohne Spielraum auferlegt (`some true`), verdrängt
       sie die UGP-RL für diesen Aspekt (`.nein`).
    2. Für **andere Aspekte** derselben Geschäftspraxis (`pruefungBetrifftDiesenBesonderenAspekt = false`)
       bleibt die Anwendbarkeit der UGP-RL vollständig unberührt.
    3. Auch für denselben Aspekt verdrängt das Sektorrecht die UGP-RL **nicht**, solange es
       keinen unvereinbaren Zwang ohne Spielraum begründet (`some false`); ist die Unvereinbarkeit
       ungeklärt (`none`), bleibt die Anwendbarkeit im B2C-Grundfall ehrlich `.offen`. -/
theorem art3_4_vorrang_sektorrecht_aspektspezifisch
    (a : AnwendungsbereichLageArt3) (zwingend : Option Bool) :
    ugpAnwendbarArt3
      { a with sektorKollisionArt3Abs4 := ⟨true, true, some true⟩ } = .nein ∧
    ugpAnwendbarArt3
      { a with sektorKollisionArt3Abs4 := ⟨true, false, zwingend⟩ } =
    ugpAnwendbarArt3
      { a with sektorKollisionArt3Abs4 := ⟨false, false, none⟩ } ∧
    ugpAnwendbarArt3
      { a with sektorKollisionArt3Abs4 := ⟨true, true, some false⟩ } =
    ugpAnwendbarArt3
      { a with sektorKollisionArt3Abs4 := ⟨false, false, none⟩ } ∧
    ugpAnwendbarArt3
      ⟨.b2c, .ware, .vorAbschluss, some true, ⟨true, true, none⟩,
       false, false, false, false, false⟩ = .offen := by
  refine ⟨?_, ?_, ?_, by decide⟩
  · cases hB : a.beziehung <;> cases hP : a.produkt <;>
    cases a.betrifftNurVertragsrechtArt3Abs2 <;> cases a.istIndividualrechtsbehelfArt11a <;>
    cases a.betrifftNurGesundheitSicherheitArt3Abs3 <;>
    cases a.betrifftNurGerichtszustaendigkeitArt3Abs7 <;>
    cases a.betrifftNurReglementierteBerufeArt3Abs8 <;>
    cases a.unmittelbarerZusammenhangMitAbsatzVerkaufLieferung with
    | none => simp [ugpAnwendbarArt3, sektorrechtVerdraengtUgpFuerAspektArt3Abs4,
                    optionBoolZuErgebnis, ergebnisNicht, ergebnisUnd]
    | some b => cases b <;>
        simp [ugpAnwendbarArt3, sektorrechtVerdraengtUgpFuerAspektArt3Abs4,
              optionBoolZuErgebnis, ergebnisNicht, ergebnisUnd]
  · simp [ugpAnwendbarArt3, sektorrechtVerdraengtUgpFuerAspektArt3Abs4]
  · simp [ugpAnwendbarArt3, sektorrechtVerdraengtUgpFuerAspektArt3Abs4, optionBoolZuErgebnis]

/-- Universelle Charakterisierung der Regime-Divergenz zwischen Vollharmonisierung (Art. 4) und
    den mitgliedstaatlichen Öffnungsklauseln in Art. 3 Abs. 9 (Finanzdienstleistungen und
    Immobilien) sowie Art. 3 Abs. 5–6 (unerbetene Hausbesuche und organisierte Ausflüge):
    1. Nicht strengere nationale Regeln bleiben in **jeder** Kategorie zulässig (`.ja`).
    2. Im vollharmonisierten Bereich sperrt Art. 4 jede Verschärfung selbst bei erwiesener
       Verhältnismäßigkeit (`v = some true` → `.nein`), während Art. 3 Abs. 9 Verschärfungen für
       Finanzdienstleistungen und Immobilien unabhängig vom Art.-3-Abs.-5-Prüfungsprogramm und
       ohne Mitteilungspflicht nach Art. 3 Abs. 6 zulässt (`.ja`).
    3. Art. 3 Abs. 5 erlaubt Verschärfungen bei Hausbesuchen und Ausflügen **genau dann** (`.ja`),
       wenn Verhältnismäßigkeit, Nichtdiskriminierung und Verbraucherschutz-Rechtfertigung
       feststehen (`v = some true`), und löst **genau für diese beiden Kategorien** die
       unverzügliche Kommissionsmitteilungspflicht nach Art. 3 Abs. 6 aus. -/
theorem art4_vs_art3_9_vollharmonisierung_divergenz
    (k : NationaleRegelungsKategorie) (v : Option Bool) :
    nationaleVerschaerfungZulaessigArt4Art3 ⟨k, false, v⟩ = .ja ∧
    nationaleVerschaerfungZulaessigArt4Art3 ⟨.allgemeinerHarmonisierterBereich, true, v⟩ = .nein ∧
    nationaleVerschaerfungZulaessigArt4Art3 ⟨.finanzdienstleistungenArt3Abs9, true, v⟩ = .ja ∧
    nationaleVerschaerfungZulaessigArt4Art3 ⟨.immobilienArt3Abs9, true, v⟩ = .ja ∧
    (nationaleVerschaerfungZulaessigArt4Art3 ⟨.unerbeteneHausbesucheArt3Abs5, true, v⟩ = .ja ↔
      v = some true) ∧
    (nationaleVerschaerfungZulaessigArt4Art3 ⟨.organisierteAusfluegeArt3Abs5, true, v⟩ = .ja ↔
      v = some true) ∧
    (kommissionsMitteilungspflichtArt3Abs6 k = true ↔
      k = .unerbeteneHausbesucheArt3Abs5 ∨ k = .organisierteAusfluegeArt3Abs5) := by
  refine ⟨by simp [nationaleVerschaerfungZulaessigArt4Art3],
          by simp [nationaleVerschaerfungZulaessigArt4Art3],
          by simp [nationaleVerschaerfungZulaessigArt4Art3],
          by simp [nationaleVerschaerfungZulaessigArt4Art3],
          by simp [nationaleVerschaerfungZulaessigArt4Art3, optionBoolZuErgebnis_eq_ja],
          by simp [nationaleVerschaerfungZulaessigArt4Art3, optionBoolZuErgebnis_eq_ja],
          ?_⟩
  cases k <;> decide

/-- Beidseitige Grenzen zu Art. 5 (Verbraucherleitbild Abs. 2 Buchst. b vs. Abs. 3,
    Werbeübertreibung Abs. 3 Satz 2 und dreistufige Prüfungsabfolge Abs. 1–5). -/
theorem art5_dreistufige_pruefung_grenzen :
    -- Verbraucherleitbild Art. 5 Abs. 2 Buchst. b & Abs. 3 (inkl. Abs. 3 Satz 2 Werbeübertreibung)
    massgeblichesVerbraucherLeitbildArt5 ⟨false, false, none, none⟩ = some .durchschnittsverbraucher ∧
    massgeblichesVerbraucherLeitbildArt5 ⟨true, false, none, none⟩ = some .zielgruppenDurchschnitt ∧
    massgeblichesVerbraucherLeitbildArt5 ⟨false, true, some true, some false⟩ = some .besondersSchutzbeduerftigeGruppe ∧
    massgeblichesVerbraucherLeitbildArt5 ⟨false, true, some true, some true⟩ = some .durchschnittsverbraucher ∧
    massgeblichesVerbraucherLeitbildArt5 ⟨true, true, some true, some true⟩ = some .zielgruppenDurchschnitt ∧
    massgeblichesVerbraucherLeitbildArt5 ⟨false, true, some true, none⟩ = none ∧
    massgeblichesVerbraucherLeitbildArt5 ⟨false, true, some false, some false⟩ = some .durchschnittsverbraucher ∧
    massgeblichesVerbraucherLeitbildArt5 ⟨false, true, none, some false⟩ = none ∧
    -- Generalklausel Art. 5 Abs. 2 (kumulativ Buchst. a & b)
    pruefeGeneralklauselArt5Abs2 ⟨some true, some true⟩ = .ja ∧
    pruefeGeneralklauselArt5Abs2 ⟨some false, some true⟩ = .nein ∧
    pruefeGeneralklauselArt5Abs2 ⟨some true, some false⟩ = .nein ∧
    pruefeGeneralklauselArt5Abs2 ⟨some true, none⟩ = .offen ∧
    -- Dreistufige Hierarchie: Blacklist -> Art. 6-9 -> Generalklausel
    bestimmeUnlauterkeitsStufeArt5 ⟨.ja, .nein, ⟨some false, some false⟩⟩ = .stufe1AnhangIBlacklist ∧
    pruefeUnlauterkeitDreistufigArt5 ⟨.ja, .nein, ⟨some false, some false⟩⟩ = .ja ∧
    bestimmeUnlauterkeitsStufeArt5 ⟨.nein, .ja, ⟨some false, some false⟩⟩ = .stufe2SondertatbestandArt6Bis9 ∧
    pruefeUnlauterkeitDreistufigArt5 ⟨.nein, .ja, ⟨some false, some false⟩⟩ = .ja ∧
    bestimmeUnlauterkeitsStufeArt5 ⟨.nein, .nein, ⟨some true, some true⟩⟩ = .stufe3GeneralklauselArt5Abs2 ∧
    pruefeUnlauterkeitDreistufigArt5 ⟨.nein, .nein, ⟨some true, some true⟩⟩ = .ja ∧
    bestimmeUnlauterkeitsStufeArt5 ⟨.nein, .nein, ⟨some false, some false⟩⟩ = .nichtUnlauter ∧
    pruefeUnlauterkeitDreistufigArt5 ⟨.nein, .nein, ⟨some false, some false⟩⟩ = .nein ∧
    pruefeUnlauterkeitDreistufigArt5 ⟨.nein, .offen, ⟨some false, some false⟩⟩ = .offen := by
  decide

/-- Universeller Satz zur systematischen Reichweite des Art. 5 Abs. 3 Satz 2 (Werbeübertreibung):
    1. Liegt eine übliche und rechtmäßige Werbeübertreibung vor (`some true`), verhindert
       Art. 5 Abs. 3 Satz 2 unabhängig von der Vorhersehbarkeit die Verschiebung auf den Maßstab
       der besonders schutzbedürftigen Gruppe — es bleibt beim Durchschnitts- bzw.
       Zielgruppenverbraucher nach Art. 5 Abs. 2 Buchst. b.
    2. Bleibt die Wertungsfrage offen (`none`), bleibt auch der Maßstabwechsel nach Abs. 3 offen
       (`none`).
    3. Die Generalklausel des Art. 5 Abs. 2 selbst wird durch Art. 5 Abs. 3 Satz 2 nicht pauschal
       ausgeschaltet: stehen Sorgfaltswidrigkeit und wesentliche Beeinflussung (am maßgeblichen
       Leitbild) fest, greift Art. 5 Abs. 2 (`.ja`). -/
theorem art5_3_satz2_werbeuebertreibung_nur_massstab_schutzbeduerftige
    (zielgruppe : Bool) (vorhersehbar : Option Bool) :
    massgeblichesVerbraucherLeitbildArt5 ⟨zielgruppe, true, vorhersehbar, some true⟩ =
      some (if zielgruppe then .zielgruppenDurchschnitt else .durchschnittsverbraucher) ∧
    massgeblichesVerbraucherLeitbildArt5 ⟨zielgruppe, true, some true, none⟩ = none ∧
    massgeblichesVerbraucherLeitbildArt5 ⟨zielgruppe, true, some true, some false⟩ =
      some .besondersSchutzbeduerftigeGruppe ∧
    pruefeGeneralklauselArt5Abs2 ⟨some true, some true⟩ = .ja := by
  cases zielgruppe <;> simp [massgeblichesVerbraucherLeitbildArt5, pruefeGeneralklauselArt5Abs2,
                              optionBoolZuErgebnis, ergebnisUnd]

/-- Universeller Satz zur Stufe 1 der dreistufigen Prüfung (Art. 5 Abs. 5 i. V. m. ErwG 17):
    Ist ein Tatbestand des Anhangs I (Blacklist) erfüllt, so ist die Geschäftspraxis unter allen
    Umständen unlauter (`.ja`) — ganz ohne Einzelfall-Relevanzprüfung (wesentliche Beeinflussung)
    und ohne Prüfung der beruflichen Sorgfalt nach Art. 5 Abs. 2 oder der Sondertatbestände der
    Art. 6–9. -/
theorem art5_5_blacklist_ohne_spuerbarkeit_und_sorgfalt
    (stufe2 : Ergebnis) (gk : GeneralklauselLageArt5Abs2) :
    bestimmeUnlauterkeitsStufeArt5 ⟨.ja, stufe2, gk⟩ = .stufe1AnhangIBlacklist ∧
    pruefeUnlauterkeitDreistufigArt5 ⟨.ja, stufe2, gk⟩ = .ja := by
  simp [bestimmeUnlauterkeitsStufeArt5, pruefeUnlauterkeitDreistufigArt5]

/-- Universeller Satz zur Stufe 2 der dreistufigen Prüfung (Art. 5 Abs. 4):
    Ist kein Blacklist-Tatbestand erfüllt, wohl aber ein Sondertatbestand der Art. 6–9
    (irreführende oder aggressive Geschäftspraxis), so ist die Praxis unlauter (`.ja`), ohne dass
    zusätzlich ein Verstoß gegen die berufliche Sorgfalt nach Art. 5 Abs. 2 Buchst. a geprüft
    werden muss. -/
theorem art5_4_sondertatbestand_ohne_berufliche_sorgfalt
    (gk : GeneralklauselLageArt5Abs2) :
    bestimmeUnlauterkeitsStufeArt5 ⟨.nein, .ja, gk⟩ = .stufe2SondertatbestandArt6Bis9 ∧
    pruefeUnlauterkeitDreistufigArt5 ⟨.nein, .ja, gk⟩ = .ja := by
  simp [bestimmeUnlauterkeitsStufeArt5, pruefeUnlauterkeitDreistufigArt5]

/-- Universeller Äquivalenzsatz zur Generalklausel (Art. 5 Abs. 2):
    Die Generalklausel greift genau dann (`.ja`), wenn kumulativ ein Verstoß gegen die berufliche
    Sorgfalt (Buchst. a) sowie eine wesentliche Beeinflussung oder entsprechende Eignung (Buchst. b)
    festgestellt sind. -/
theorem art5_2_generalklausel_kumulativ_iff (g : GeneralklauselLageArt5Abs2) :
    pruefeGeneralklauselArt5Abs2 g = .ja ↔
      (g.widersprichtBeruflicherSorgfalt = some true ∧
       g.wesentlicheBeeinflussungOderEignung = some true) := by
  cases g with
  | mk sorgfalt einfluss =>
    simp [pruefeGeneralklauselArt5Abs2, ergebnisUnd_eq_ja, optionBoolZuErgebnis_eq_ja]

end EuLawLean.UGP
