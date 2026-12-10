import EuLawLean.CRA.HerstellerUndMeldepflichten

/-!
# Cyber Resilience Act (CRA): Marktüberwachung, Schutzklauselverfahren und Sanktionen (Art. 52–58, 64–65 VO (EU) 2024/2847)

Rechtsakt: Verordnung (EU) 2024/2847 (Cyberresilienz-Verordnung / CRA), konsolidierte Fassung vom
20. 11. 2024 inkl. der Berichtigungen ABl. L 90555/2025, ABl. L 90828/2025 und ABl. L 90667/2026
(CELEX `02024R2847-20241120`; Erwägungsgründe sowie Erstfassungsvergleich zu Art. 64 Abs. 10 aus
der Amtsblatt-Erstfassung `32024R2847`).

Berichtigungsgeschichte (Erstfassung `32024R2847` vs. konsolidierte Fassung `02024R2847-20241120`):
* In **Art. 64 Abs. 10** hieß es in der Erstfassung `32024R2847` noch „Abweichend von den Absätzen 3
  bis 9“ (wodurch Buchst. a für die 24-Stunden-Frist des Art. 14 leerlief, da Verstöße gegen Art. 14
  in Abs. 2 sanktioniert sind); die konsolidierte Fassung `02024R2847-20241120` berichtigt dies zu
  „Absätzen 2 bis 9“ (enthält dabei zugleich den Satzzeichenfehler „nicht für.“).
* In **Art. 13 Abs. 8 UAbs. 1** wurde gegenüber der Erstfassung `32024R2847` die Wendung „während
  der erwarteten Produktlebensdauer und“ gestrichen.
* Hinweis zur Quellenlage: Aus dem konsolidierten Gesamtextrakt `02024R2847-20241120` lässt sich
  nicht ablesen, welche der drei Einzelberichtigungen (ABl. L 90555/2025, ABl. L 90828/2025,
  ABl. L 90667/2026) die einzelne Textstelle betraf.

Modelliert:
* **Art. 52 Abs. 1–4, 14–16 und Art. 53**: Zuständigkeit der nationalen Marktüberwachungsbehörden
  nach VO (EU) 2019/1020, einschließlich Marktüberwachung und Korrekturaufforderung gegenüber
  Verwaltern quelloffener Software (Art. 52 Abs. 3), vorrangiger Zuständigkeit der
  KI-VO-Marktüberwachungsbehörden bei Hochrisiko-KI-Systemen (Art. 52 Abs. 14) sowie Zugang zu
  Daten und internen Unterlagen (Art. 53).
* **Art. 54–58**: Behördliche Korrekturmaßnahmen und unionsweites Schutzklauselverfahren:
  - Nationales Verfahren bei erheblichem Cybersicherheitsrisiko einschließlich nichttechnischer
    Risikofaktoren nach Art. 22 NIS-2-RL (Art. 54 Abs. 1–2, 5), 3-Monats-Einwandsfrist und
    Rechtfertigungsfiktion mit unionsweiter Folgepflicht aller Mitgliedstaaten (Art. 54 Abs. 8–9);
  - Schutzklauselverfahren der Union mit 9-Monats-Entscheidungsfrist der Kommission und
    Rücknahmepflicht bei fehlender Rechtfertigung (Art. 55 Abs. 1–2);
  - Subsidiäres Eingreifen der Kommission auf Unionsebene per Durchführungsrechtsakt bei
    außergewöhnlichen Binnenmarktumständen und behördlicher Untätigkeit (Art. 56 Abs. 3–7);
  - Eingriffsbefugnis selbst bei *konformen* Produkten mit erheblichem Cybersicherheitsrisiko und
    Zusatzrisiko (Art. 57 Abs. 1) sowie formale Nichtkonformität (Art. 58 Abs. 1–2).
* **Art. 64 Abs. 1–5, 7–10 und Art. 65**: Dreistufiger Geldbußenrahmen, Normkonkurrenz bei Art. 32
  und Privilegierungen:
  - Stufe 1 (Art. 64 Abs. 2): Anhang I, Art. 13 und Art. 14 → bis zu **15 000 000 EUR** oder
    **2,5 %** des weltweiten Vorjahresumsatzes (je nachdem, welcher Betrag höher ist);
  - Stufe 2 (Art. 64 Abs. 3): Art. 18–23, 28, 30 Abs. 1–4, 31 Abs. 1–4, **32 Abs. 1–3**, 33 Abs. 5,
    39, 41, 47, 49 und 53 → bis zu **10 000 000 EUR** oder **2 %** des weltweiten
    Vorjahresumsatzes (je nachdem, welcher Betrag höher ist);
  - Stufe 3 (Art. 64 Abs. 4): falsche, unvollständige oder irreführende Angaben gegenüber
    notifizierten Stellen oder Marktüberwachungsbehörden → bis zu **5 000 000 EUR** oder **1 %**
    des weltweiten Vorjahresumsatzes (je nachdem, welcher Betrag höher ist);
  - **Normkonkurrenz Art. 64 Abs. 2 vs. Abs. 3 bei Art. 32**: Über Art. 13 Abs. 12 UAbs. 2
    („Konformitätsbewertungsverfahren gemäß Artikel 32“) fällt jeder Verstoß gegen Art. 32 schon dem
    Wortlaut nach unter Art. 64 Abs. 2 (Stufe 1: 15 Mio. EUR / 2,5 %); Art. 64 Abs. 3 nennt speziell
    Art. 32 Abs. 1–3 (Stufe 2: 10 Mio. EUR / 2 %), während Art. 32 Abs. 4 (kritische Produkte nach
    Anhang IV) und Art. 32 Abs. 5 dort fehlen und stets auf Stufe 1 verbleiben — abgebildet über
    `LesartNormkonkurrenzArt32`;
  - **KMU-Schwellen nach Empfehlung 2003/361/EG (Art. 3 Nr. 19)** auf Basis von
    **Jahresarbeitseinheiten (JAE, Art. 5 Anhang)** und **Zweijahresregel (Art. 4 Abs. 2 Anhang)**
    sowie **Privilegierung von Kleinst- und Kleinunternehmen nach Art. 64 Abs. 10 Buchst. a**:
    Bußgeldfreiheit ausschließlich für Hersteller mit Status Kleinst- oder Kleinunternehmen (`< 50`
    JAE und `≤ 10 Mio. EUR` Umsatz/Bilanzsumme; Statusverlust erst bei Überschreitung in zwei
    aufeinanderfolgenden Geschäftsjahren) und ausschließlich bei Nichteinhaltung der
    **24-Stunden-Frühwarnungsfrist** (Art. 14 Abs. 2 Buchst. a oder Abs. 4 Buchst. a), nicht bei
    72h-Meldung oder Abschlussbericht und nicht für mittlere Unternehmen;
  - **Vollständiger Bußgeldausschluss für Verwalter quelloffener Software nach Art. 64 Abs. 10
    Buchst. b** bei jedem Verstoß gegen die Verordnung (flankiert durch ErwG 120 Satz 7);
  - **15-Monats-Sanktionslücke (`20260911..20271210`)**: Für Geldbußen nach Art. 64 ist eine
    teleologische Vorziehung auf den 11. 9. 2026 wegen Art. 49 Abs. 1 GRCh (*nulla poena sine lege*)
    in jeder Lesart ausgeschlossen (unionsrechtlich verbleibt die CRA-Sanktionslücke bzw. allenfalls
    nationales Sanktionsrecht aus Art. 4 Abs. 3 EUV);
  - Behörden und öffentliche Stellen nach Art. 64 Abs. 7 (nationales Recht → `.offen`) sowie
    Verbandsklagen nach Art. 65 i. V. m. RL (EU) 2020/1828.

Prozentrechnung ohne Division: `b ≤ p ‰ von u` wird exakt als `1000 * b ≤ p * u` geprüft
(`25 ‰ = 2,5 %`, `20 ‰ = 2 %`, `10 ‰ = 1 %`). Innerhalb einer zulässigen Obergrenze liefert die
Bußgeldprüfung ehrlich `Ergebnis.offen`, da die konkrete Bemessung nach Art. 64 Abs. 1 und 5 von
den Umständen des Einzelfalls abhängt; Überschreitung der Obergrenze, Bußgeldausschluss nach
Art. 64 Abs. 10 oder fehlende zeitliche Anwendbarkeit nach Art. 71 Abs. 2 liefern `Ergebnis.nein`.

Lesarten:
* `LesartNormkonkurrenzArt32` zur Normkonkurrenz zwischen Art. 64 Abs. 2 (über Art. 13 Abs. 12
  UAbs. 2: „Verfahren gemäß Artikel 32“, 15 Mio. EUR / 2,5 %) und Art. 64 Abs. 3 (speziell Art. 32
  Abs. 1–3: 10 Mio. EUR / 2 %): `lexSpecialisArt64Abs3` behandelt Art. 64 Abs. 3 als vorrangige
  Spezialregelung für Art. 32 Abs. 1–3 (Stufe 2), während die dort fehlenden Art. 32 Abs. 4 und 5
  auf Stufe 1 (Art. 64 Abs. 2) verbleiben; `vorrangArt64Abs2Stufe1` wendet über Art. 13 Abs. 12
  UAbs. 2 für sämtliche Verstöße gegen Art. 32 Abs. 1–5 einheitlich Stufe 1 an. Eine
  „bußgeldfreie“ Lesart zu Art. 32 Abs. 4 ist ausgeschlossen.
* `LesartKommissionDreiMonate` zum Verhältnis von Art. 54 Abs. 8 („Erhebt weder ein Mitgliedstaat
  noch die Kommission innerhalb von drei Monaten … einen Einwand“) zu Art. 55 Abs. 1 („oder ist
  die Kommission der Ansicht, dass die Maßnahme mit dem Unionsrecht unvereinbar ist“ ohne
  ausdrückliche 3-Monats-Frist): `kommissionAnDreiMonateGebunden` bindet auch die Kommission an die
  3-Monats-Frist des Art. 54 Abs. 8; `kommissionUnbefristetArt55Abs1` erlaubt der Kommission nach
  dem Wortlaut des Art. 55 Abs. 1 eine spätere Unvereinbarkeitsprüfung.

Nicht modelliert:
* Gemeinsame Tätigkeiten und koordinierte Kontrollen („Sweeps“) nach Art. 59 und Art. 60 sowie
  Verfahrensrechte nach Art. 18 VO (EU) 2019/1020.
* Konkrete Einzelfallbemessungskriterien für Geldbußen (Art. 64 Abs. 5 Buchst. a–c),
  Mitgliedstaatsmitteilung über ICSMS (Art. 64 Abs. 6) und innerstaatliche Gerichtszuständigkeiten
  (Art. 64 Abs. 8).
* Verbundenheits- und Partnerunternehmens-Aggregierung nach Art. 6 Anhang Empfehlung 2003/361/EG
  (die übergebenen JAE-, Umsatz- und Bilanzsummenwerte setzen diese Aggregierung voraus) sowie
  etwaiges nationales Ersatz-Sanktionsrecht aus Art. 4 Abs. 3 EUV im 15-Monats-Zeitfenster.
-/

namespace EuLawLean.CRA

open EuLawLean

/-! ## Wörtliche Zitate (`02024R2847-20241120`, ErwG 120 aus `32024R2847`) -/

def art52_3 : Zitat := zitat "02024R2847-20241120" "Art. 52 Abs. 3"
  "Die gemäß Absatz 2 dieses Artikels benannten Marktüberwachungsbehörden sind auch für die \
  Durchführung von Marktüberwachungstätigkeiten im Zusammenhang mit den in Artikel 24 genannten \
  Verpflichtungen für Verwalter quelloffener Software zuständig. Stellt eine \
  Marktüberwachungsbehörde fest, dass ein Verwalter quelloffener Software die in dem genannten \
  Artikel festgelegten Verpflichtungen nicht erfüllt, so fordert sie den Verwalter quelloffener \
  Software auf, sicherzustellen, dass alle geeigneten Korrekturmaßnahmen ergriffen werden. Die \
  Verwalter quelloffener Software stellen im Rahmen ihrer Verpflichtungen gemäß dieser Verordnung \
  sicher, dass alle geeigneten Korrekturmaßnahmen ergriffen werden."

def art52_14_satz1 : Zitat := zitat "02024R2847-20241120" "Art. 52 Abs. 14 Satz 1"
  "Bei Produkten mit digitalen Elementen, die in den Anwendungsbereich der vorliegenden Verordnung \
  fallen und gemäß Artikel 6 der Verordnung (EU) 2024/1689 als Hochrisiko-KI-Systeme eingestuft \
  sind, sind die für die Zwecke der genannten Verordnung benannten Marktüberwachungsbehörden auch \
  für die nach der vorliegenden Verordnung erforderlichen Marktüberwachungstätigkeiten zuständig."

def art53_zugang : Zitat := zitat "02024R2847-20241120" "Art. 53"
  "Soweit dies für die Bewertung der Konformität von Produkten mit digitalen Elementen und der von \
  deren Herstellern festgelegten Verfahren mit den grundlegenden Cybersicherheitsanforderungen in \
  Anhang I erforderlich ist, erhalten die Marktüberwachungsbehörden auf begründeten Antrag in einer \
  für sie leicht verständlichen Sprache Zugang zu den Daten, die für die Bewertung der Konzeption, \
  Entwicklung, Herstellung und die Behandlung von Schwachstellen solcher Produkte erforderlich \
  sind, einschließlich der betreffenden internen Unterlagen des betroffenen Wirtschaftsakteurs."

def art54_1_uabs2 : Zitat := zitat "02024R2847-20241120" "Art. 54 Abs. 1 UAbs. 2"
  "Gelangt die Marktüberwachungsbehörde im Verlauf dieser Bewertung zu dem Ergebnis, dass das \
  Produkt mit digitalen Elementen die Anforderungen dieser Verordnung nicht erfüllt, so fordert sie \
  den betroffenen Wirtschaftsakteur unverzüglich dazu auf, innerhalb einer von der \
  Marktüberwachungsbehörde vorgeschriebenen, der Art des Cybersicherheitsrisikos angemessenen \
  Frist alle geeigneten Korrekturmaßnahmen zu ergreifen, um die Konformität des Produkts mit \
  digitalen Elementen mit diesen Anforderungen herzustellen oder um das Produkt vom Markt zu \
  nehmen oder es zurückzurufen."

def art54_2_satz1 : Zitat := zitat "02024R2847-20241120" "Art. 54 Abs. 2 Satz 1"
  "Bei der Bestimmung der Erheblichkeit eines Cybersicherheitsrisikos gemäß Absatz 1 \
  berücksichtigen die Marktüberwachungsbehörden auch nichttechnische Risikofaktoren, insbesondere \
  solche, die infolge koordinierter Risikobewertungen in Bezug auf die Sicherheit der Lieferketten \
  auf Unionsebene gemäß Artikel 22 der Richtlinie (EU) 2022/2555 festgelegt wurden."

def art54_5 : Zitat := zitat "02024R2847-20241120" "Art. 54 Abs. 5"
  "Ergreift der Wirtschaftsakteur innerhalb der in Absatz 1 Unterabsatz 2 genannten Frist keine \
  angemessenen Korrekturmaßnahmen, so treffen die Marktüberwachungsbehörden alle geeigneten \
  vorläufigen Maßnahmen, um die Bereitstellung des Produkts mit digitalen Elementen auf ihrem \
  nationalen Markt zu untersagen oder einzuschränken, das Produkt vom Markt zu nehmen oder es \
  zurückzurufen. Diese Behörde notifiziert die Kommission und die anderen Mitgliedstaaten \
  unverzüglich über diese Maßnahmen."

def art54_8 : Zitat := zitat "02024R2847-20241120" "Art. 54 Abs. 8"
  "Erhebt weder ein Mitgliedstaat noch die Kommission innerhalb von drei Monaten nach Eingang der \
  in Absatz 5 dieses Artikels genannten Notifizierung einen Einwand gegen eine vorläufige Maßnahme \
  eines Mitgliedstaats, so gilt diese Maßnahme als gerechtfertigt. Die Verfahrensrechte des \
  betreffenden Wirtschaftsakteurs nach Artikel 18 der Verordnung (EU) 2019/1020 bleiben hiervon \
  unberührt."

def art54_9 : Zitat := zitat "02024R2847-20241120" "Art. 54 Abs. 9"
  "Die Marktüberwachungsbehörden aller Mitgliedstaaten tragen dafür Sorge, dass unverzüglich \
  geeignete einschränkende Maßnahmen in Bezug auf das betreffende Produkt mit digitalen Elementen \
  ergriffen werden, indem sie beispielsweise dieses Produkt von ihrem Markt rücknehmen."

def art55_1 : Zitat := zitat "02024R2847-20241120" "Art. 55 Abs. 1"
  "Erhebt ein Mitgliedstaat innerhalb von drei Monaten nach Eingang der in Artikel 54 Absatz 5 \
  genannten Unterrichtung Einwände gegen eine von einem anderen Mitgliedstaat getroffene Maßnahme \
  oder ist die Kommission der Ansicht, dass die Maßnahme mit dem Unionsrecht unvereinbar ist, so \
  nimmt die Kommission unverzüglich Konsultationen mit dem betreffenden Mitgliedstaat oder \
  Wirtschaftsakteur auf und prüft die nationale Maßnahme. Anhand der Ergebnisse dieser Prüfung \
  entscheidet die Kommission innerhalb von neun Monaten nach Eingang der in Artikel 54 Absatz 5 \
  genannten Unterrichtung, ob die nationale Maßnahme gerechtfertigt ist oder nicht und teilt dem \
  betreffenden Mitgliedstaat diese Entscheidung mit."

def art55_2 : Zitat := zitat "02024R2847-20241120" "Art. 55 Abs. 2"
  "Hält sie die nationale Maßnahme für gerechtfertigt, so ergreifen alle Mitgliedstaaten die \
  erforderlichen Maßnahmen, um zu gewährleisten, dass das nichtkonforme Produkt mit digitalen \
  Elementen von ihrem Markt genommen wird, und unterrichten die Kommission darüber. Wird die \
  nationale Maßnahme als nicht gerechtfertigt erachtet, so muss der betreffende Mitgliedstaat sie \
  zurücknehmen."

def art56_3_satz1 : Zitat := zitat "02024R2847-20241120" "Art. 56 Abs. 3 Satz 1"
  "Unter Umständen, die ein sofortiges Eingreifen rechtfertigen, um das reibungslose Funktionieren \
  des Binnenmarkts zu bewahren, und wenn die Kommission hinreichenden Grund zu der Annahme hat, \
  dass das in Absatz 1 genannte Produkt mit digitalen Elementen weiterhin den Anforderungen dieser \
  Verordnung nicht genügt und die einschlägigen Marktüberwachungsbehörden keine wirksamen Maßnahmen \
  ergriffen haben, nimmt die Kommission eine Bewertung der Konformität vor und kann die ENISA um \
  eine Analyse zur Untermauerung der Bewertung ersuchen."

def art56_5 : Zitat := zitat "02024R2847-20241120" "Art. 56 Abs. 5"
  "Auf der Grundlage der in Absatz 4 dieses Artikels genannten Konsultation kann die Kommission \
  Durchführungsrechtsakte über Korrekturmaßnahmen oder einschränkende Maßnahmen auf Unionsebene \
  erlassen, einschließlich der Forderung der Rücknahme vom Markt oder des Rückrufs der \
  betreffenden Produkte mit digitalen Elementen innerhalb einer der Art des Risikos angemessenen \
  Frist. Diese Durchführungsrechtsakte werden gemäß dem in Artikel 62 Absatz 2 genannten \
  Prüfverfahren erlassen."

def art57_1_uabs1 : Zitat := zitat "02024R2847-20241120" "Art. 57 Abs. 1 UAbs. 1"
  "Die Marktüberwachungsbehörde eines Mitgliedstaats fordert einen Wirtschaftsakteur auf, alle \
  geeigneten Maßnahmen zu ergreifen, wenn sie nach einer Bewertung gemäß Artikel 54 feststellt, dass \
  ein Produkt mit digitalen Elementen und die vom Hersteller festgelegten Verfahren zwar dieser \
  Verordnung entsprechen, jedoch ein erhebliches Cybersicherheitsrisiko sowie folgende Risiken \
  bergen: a) Risiko für die Gesundheit oder Sicherheit von Personen, b) Risiko für die Erfüllung \
  der Pflichten aus dem Unionsrecht oder dem nationalen Recht zum Schutz der Grundrechte, c) \
  Risiko für die Verfügbarkeit, Authentizität, Integrität oder Vertraulichkeit von Diensten, die \
  über ein elektronisches Informationssystem von in Artikel 3 Absatz 1 der Richtlinie (EU) \
  2022/2555 genannten wesentlichen Einrichtungen angeboten werden oder d) Risiko für andere \
  Aspekte des Schutzes öffentlicher Interessen."

def art58_2 : Zitat := zitat "02024R2847-20241120" "Art. 58 Abs. 2"
  "Besteht die in Absatz 1 genannte Nichtkonformität weiter, so ergreift der betreffende \
  Mitgliedstaat alle geeigneten Maßnahmen, um die Bereitstellung des Produkts mit digitalen \
  Elementen auf dem Markt einzuschränken oder zu untersagen oder um dafür zu sorgen, dass es \
  zurückgerufen oder vom Markt genommen wird."

def art64_2 : Zitat := zitat "02024R2847-20241120" "Art. 64 Abs. 2"
  "Bei Nichteinhaltung der in Anhang I festgelegten grundlegenden Cybersicherheitsanforderungen \
  oder Verstößen gegen die in den Artikeln 13 und 14 festgelegten Pflichten werden Geldbußen von \
  bis zu 15 000 000 EUR oder — im Falle von Unternehmen — von bis zu 2,5 % des gesamten weltweiten \
  Jahresumsatzes des vorangegangenen Geschäftsjahres verhängt, je nachdem, welcher Betrag höher \
  ist."

def art64_3 : Zitat := zitat "02024R2847-20241120" "Art. 64 Abs. 3"
  "Bei Verstößen gegen die in den Artikeln 18 bis 23, Artikel 28, Artikel 30 Absätze 1 bis 4, \
  Artikel 31 Absätze 1 bis 4, Artikel 32 Absätze 1, 2 und 3, Artikel 33 Absatz 5 und Artikeln 39, \
  41, 47, 49 und 53 festgelegten Pflichten werden Geldbußen von bis zu 10 000 000 EUR oder — im \
  Falle von Unternehmen — von bis zu 2 % des gesamten weltweiten Jahresumsatzes des vorangegangenen \
  Geschäftsjahres verhängt, je nachdem, welcher Betrag höher ist."

def art64_4 : Zitat := zitat "02024R2847-20241120" "Art. 64 Abs. 4"
  "Werden gegenüber notifizierten Stellen und Marktüberwachungsbehörden auf deren \
  Auskunftsverlangen hin falsche, unvollständige oder irreführende Angaben gemacht, so werden \
  Geldbußen von bis zu 5 000 000 EUR oder — im Falle von Unternehmen — von bis zu 1 % des \
  gesamten weltweiten Jahresumsatzes des vorangegangenen Geschäftsjahres verhängt, je nachdem, \
  welcher Betrag höher ist."

def art64_7 : Zitat := zitat "02024R2847-20241120" "Art. 64 Abs. 7"
  "Jeder Mitgliedstaat erlässt Vorschriften darüber, ob und in welchem Umfang gegen Behörden und \
  öffentliche Stellen, die in dem betreffenden Mitgliedstaat niedergelassen sind, Geldbußen \
  verhängt werden können."

def art64_10 : Zitat := zitat "02024R2847-20241120" "Art. 64 Abs. 10"
  "Abweichend von den Absätzen 2 bis 9 gelten die in diesen Absätzen genannten Geldbußen nicht für. \
  a) Hersteller, die als Kleinst- oder Kleinunternehmen gelten, und zwar in Bezug auf die \
  Nichteinhaltung der in Artikel 14 Absatz 2 Buchstabe a oder Artikel 14 Absatz 4 Buchstabe a \
  genannten Frist, b) Verwalter quelloffener Software bei jedem Verstoß gegen diese Verordnung."

def art64_10_erstfassung : Zitat := zitat "32024R2847" "Art. 64 Abs. 10 (Erstfassung)"
  "Abweichend von den Absätzen 3 bis 9 gelten die in diesen Absätzen genannten Geldbußen nicht für \
  a) Hersteller, die als Kleinst- oder Kleinunternehmen gelten, und zwar in Bezug auf die \
  Nichteinhaltung der in Artikel 14 Absatz 2 Buchstabe a oder Artikel 14 Absatz 4 Buchstabe a \
  genannten Frist, b) Verwalter quelloffener Software bei jedem Verstoß gegen diese Verordnung."

def art65_verbandsklagen : Zitat := zitat "02024R2847-20241120" "Art. 65"
  "Richtlinie (EU) 2020/1828 findet Anwendung auf Verbandsklagen gegen Zuwiderhandlungen durch \
  Wirtschaftsakteure gegen Bestimmungen dieser Verordnung, die die Kollektivinteressen der \
  Verbraucher beeinträchtigen oder zu beeinträchtigen drohen."

def erwg120_keine_finanziellen_sanktionen : Zitat := zitat "32024R2847" "ErwG 120 Satz 7"
  "Da Geldbußen weder gegen Kleinstunternehmen oder kleine Unternehmen wegen einer Nichteinhaltung \
  der 24-Stunden-Frist für die Frühmeldung bei aktiv ausgenutzten Schwachstellen oder \
  schwerwiegenden Sicherheitsvorfällen, die sich auf die Sicherheit des Produkts mit digitalen \
  Elementen auswirken, noch gegen Verwalter quelloffener Software bei Verstößen gegen diese \
  Verordnung verhängt werden und vorbehaltlich des Grundsatzes, dass Sanktionen wirksam, \
  verhältnismäßig und abschreckend sein sollten, sollten die Mitgliedstaaten gegen diese \
  Einrichtungen keine anderweitigen finanziellen Sanktionen verhängen."

/-! ## 1. Marktüberwachung und unionsweites Schutzklauselverfahren (Art. 52–58) -/

/-- Zuständige Marktüberwachungsbehörde nach Art. 52 Abs. 2, 3 und 14. -/
inductive ZustaendigeMarktueberwachung where
  /-- Reguläre nach Art. 52 Abs. 2 benannte CRA-Marktüberwachungsbehörde. -/
  | craMarktueberwachungsbehoerde
  /-- Nach VO (EU) 2024/1689 (AI Act) benannte Marktüberwachungsbehörde (Art. 52 Abs. 14). -/
  | aiActMarktueberwachungsbehoerde
deriving DecidableEq, Repr

/-- Bestimmung der zuständigen Marktüberwachungsbehörde (Art. 52 Abs. 2 und 14). -/
def zustaendigeBehoerde (istHochrisikoKISystem : Bool) : ZustaendigeMarktueberwachung :=
  if istHochrisikoKISystem then .aiActMarktueberwachungsbehoerde
  else .craMarktueberwachungsbehoerde

/-- Darf die Marktüberwachungsbehörde gegenüber einem Verwalter quelloffener Software nach
    Art. 52 Abs. 3 geeignete Korrekturmaßnahmen anfordern, wenn Art. 24 verletzt wird? -/
def korrekturmassnahmeGegenVerwalterZulaessig (verstossGegenArt24 : Bool) : Ergebnis :=
  vonBool verstossGegenArt24

/-- Exakte Prüfung einer `n`-Monats-Frist auf Basis von `MonatsDauer` (keine pauschale
    30-Tage-Approximation): `≤ n` volle Monate mit `0` Überschusstagen. -/
def innerhalbVonMonaten (grenzeMonate : Nat) (d : MonatsDauer) : Bool :=
  d.volleMonate < grenzeMonate || (d.volleMonate == grenzeMonate && d.ueberschussTage == 0)

/-- Lesart zum Spannungsverhältnis zwischen Art. 54 Abs. 8 („weder ein Mitgliedstaat noch die
    Kommission innerhalb von drei Monaten“) und Art. 55 Abs. 1 („oder ist die Kommission der
    Ansicht“ ohne ausdrückliche Wiederholung der 3-Monats-Frist). -/
inductive LesartKommissionDreiMonate where
  /-- Systematisch nach Art. 54 Abs. 8: auch die Kommission muss innerhalb von 3 Monaten
      Einwand erheben; danach greift die Rechtfertigungsfiktion. -/
  | kommissionAnDreiMonateGebunden
  /-- Wortlaut des Art. 55 Abs. 1: die Unvereinbarkeitsprüfung der Kommission ist grammatikalisch
      nicht an die 3-Monats-Frist für Mitgliedstaaten gebunden. -/
  | kommissionUnbefristetArt55Abs1
deriving DecidableEq, Repr

/-- Verfahrensstand einer notifizierten nationalen vorläufigen Maßnahme (Art. 54 Abs. 5, 8–9 und
    Art. 55 Abs. 1–2). -/
inductive SchutzklauselStatus where
  /-- Einwandsfrist von 3 Monaten läuft noch (kein Einwand bisher). -/
  | einwandsfristLaeuftNoch
  /-- Maßnahme gilt mangels fristgerechten Einwands als gerechtfertigt (Art. 54 Abs. 8);
      alle Mitgliedstaaten müssen unverzüglich einschränkende Maßnahmen ergreifen (Art. 54 Abs. 9). -/
  | alsGerechtfertigtFingiertUnionsweit
  /-- Unions-Schutzklauselverfahren nach Art. 55 Abs. 1 eröffnet (Kommission entscheidet innerhalb
      von 9 Monaten ab Eingang der Notifizierung). -/
  | unionsSchutzklauselverfahrenEroeffnet
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des Übergangs vom nationalen Verfahren (Art. 54) in das
    Unions-Schutzklauselverfahren (Art. 55). -/
structure SchutzklauselSachverhalt where
  /-- Zeit seit Eingang der Notifizierung nach Art. 54 Abs. 5. -/
  zeitSeitNotifizierung : MonatsDauer
  /-- Hat ein anderer Mitgliedstaat innerhalb von 3 Monaten Einwand erhoben? -/
  mitgliedstaatEinwandInnerhalb3Monate : Bool
  /-- Hat die Kommission innerhalb von 3 Monaten Einwand erhoben? -/
  kommissionEinwandInnerhalb3Monate : Bool
  /-- Hält die Kommission die Maßnahme erst nach Ablauf von 3 Monaten für unionsrechtswidrig? -/
  kommissionUnvereinbarkeitNach3Monaten : Bool
deriving DecidableEq, Repr

/-- Verfahrensstand der nationalen Maßnahme nach Art. 54 Abs. 8 und Art. 55 Abs. 1. -/
def schutzklauselVerfahrensstand (lesart : LesartKommissionDreiMonate)
    (s : SchutzklauselSachverhalt) : SchutzklauselStatus :=
  if s.mitgliedstaatEinwandInnerhalb3Monate || s.kommissionEinwandInnerhalb3Monate then
    .unionsSchutzklauselverfahrenEroeffnet
  else if innerhalbVonMonaten 3 s.zeitSeitNotifizierung then
    .einwandsfristLaeuftNoch
  else if s.kommissionUnvereinbarkeitNach3Monaten then
    match lesart with
    | .kommissionAnDreiMonateGebunden => .alsGerechtfertigtFingiertUnionsweit
    | .kommissionUnbefristetArt55Abs1 => .unionsSchutzklauselverfahrenEroeffnet
  else
    .alsGerechtfertigtFingiertUnionsweit

/-- Prüfung der 9-Monats-Entscheidungsfrist der Kommission im Schutzklauselverfahren (Art. 55 Abs. 1). -/
def kommissionEntscheidungsfristEingehalten (zeitAbNotifizierung : MonatsDauer) : Ergebnis :=
  vonBool (innerhalbVonMonaten 9 zeitAbNotifizierung)

/-- Darf die Kommission nach Art. 56 Abs. 3–5 und 7 im Verfahren auf Unionsebene selbst einen
    Durchführungsrechtsakt über Korrektur- oder einschränkende Maßnahmen erlassen? -/
def kommissionUnionsmassnahmeZulaessig
    (sofortigesEingreifenFuerBinnenmarkt : Option Bool)
    (weiterhinNichtkonform : Option Bool)
    (nationaleBehoerdenUntaetig : Bool)
    (konsultationDurchgefuehrt : Bool) : Ergebnis :=
  if !nationaleBehoerdenUntaetig || !konsultationDurchgefuehrt then
    .nein
  else
    ergebnisUnd (vonOption sofortigesEingreifenFuerBinnenmarkt) (vonOption weiterhinNichtkonform)

/-- Zusatzrisiken nach Art. 57 Abs. 1 Buchst. a–d, die behördliche Maßnahmen selbst gegenüber einem
    CRA-konformen Produkt mit erheblichem Cybersicherheitsrisiko eröffnen. -/
inductive ZusatzrisikoKonformesProdukt where
  | gesundheitOderSicherheitArt57Abs1a
  | grundrechteArt57Abs1b
  | diensteWesentlicherNIS2EinrichtungenArt57Abs1c
  | sonstigeOeffentlicheInteressenArt57Abs1d
deriving DecidableEq, Repr

/-- Sind behördliche Maßnahmen nach Art. 57 Abs. 1 selbst gegen ein CRA-konformes Produkt zulässig? -/
def massnahmeGegenKonformesProduktZulaessig (erheblichesCybersicherheitsrisiko : Option Bool)
    (zusatzrisiko : Option ZusatzrisikoKonformesProdukt) : Ergebnis :=
  match zusatzrisiko with
  | none => .nein
  | some _ => vonOption erheblichesCybersicherheitsrisiko

/-! ## 2. Sanktionen, Normkonkurrenz bei Art. 32 und KMU-Privilegierung (Art. 64) -/

/-- Adressat eines möglichen Bußgeldverfahrens nach Art. 64. -/
inductive SanktionsAdressat where
  /-- Unternehmen (mit effektivem KMU-Status nach `kmuStatusNachZweijahresregel`,
      Hersteller-Eigenschaft und weltweitem Vorjahresumsatz in EUR). -/
  | unternehmen (groesse : Unternehmensgroesse) (istHersteller : Bool) (vorjahresumsatzEUR : Nat)
  /-- Nicht-Unternehmen (z. B. natürliche Person ohne Unternehmenseigenschaft, ErwG 121). -/
  | nichtUnternehmen
  /-- Verwalter quelloffener Software (Art. 3 Nr. 14, Art. 64 Abs. 10 Buchst. b). -/
  | verwalterQuelloffenerSoftware
  /-- Behörde oder öffentliche Stelle (Art. 64 Abs. 7 — nationales Recht). -/
  | behoerdeOderOeffentlicheStelle
deriving DecidableEq, Repr

/-- Disjunkte Verstoßtatbestände des Art. 64 Abs. 2–4 einschließlich der Normkonkurrenz bei
    Art. 32 (Verstöße gegen Art. 32 Abs. 1–3 sind eindeutig einem einzigen Konstruktor zugeordnet,
    sodass sie unter verschiedenen Etiketten nicht widersprüchlich beurteilt werden können). -/
inductive VerstossCRA where
  /-- Nichteinhaltung der grundlegenden Cybersicherheitsanforderungen in Anhang I (Art. 64 Abs. 2). -/
  | anhangIGrundlegendeAnforderungen
  /-- Verstoß gegen sonstige Herstellerpflichten nach Art. 13 außerhalb der Konformitätsbewertung
      nach Art. 13 Abs. 12 UAbs. 2 i. V. m. Art. 32 (Art. 64 Abs. 2). -/
  | herstellerpflichtArt13Sonstige
  /-- Nichteinhaltung der 24-Stunden-Frühwarnungsfrist nach Art. 14 Abs. 2 Buchst. a oder
      Art. 14 Abs. 4 Buchst. a (Art. 64 Abs. 2, jedoch privilegiert nach Art. 64 Abs. 10 Buchst. a!). -/
  | fristversaeumnis24hArt14Abs2aOder4a
  /-- Sonstiger Verstoß gegen Art. 14 (z. B. 72h-Meldung, Abschlussbericht, Nutzerinformation oder
      vollständige Unterlassung der Meldung — Art. 64 Abs. 2, NICHT nach Art. 64 Abs. 10 Buchst. a
      privilegiert!). -/
  | sonstigerVerstossArt14
  /-- Verstoß gegen Lieferkettenpflichten nach Art. 18–23 (Art. 64 Abs. 3). -/
  | lieferketteArt18Bis23
  /-- Verstoß gegen Art. 28, Art. 30 Abs. 1–4, Art. 31 Abs. 1–4 oder Art. 33 Abs. 5 (Art. 64 Abs. 3). -/
  | dokuUndErklaerungArt28Bis31Und33
  /-- Verstoß gegen die Konformitätsbewertungspflicht nach Art. 32 Abs. 1–3 (zugleich Verstoß
      gegen Art. 13 Abs. 12 UAbs. 2: echte Normkonkurrenz zwischen Art. 64 Abs. 2 und Art. 64 Abs. 3!). -/
  | konformitaetsbewertungArt32Abs1Bis3
  /-- Verstoß gegen die Konformitätsbewertungspflicht nach Art. 32 Abs. 4 (kritische Produkte nach
      Anhang IV) oder Art. 32 Abs. 5 (FOSS-Selbstbewertung): fehlen in Art. 64 Abs. 3, fallen aber
      über Art. 13 Abs. 12 UAbs. 2 („Verfahren gemäß Artikel 32“) dem Wortlaut nach stets unter
      Art. 64 Abs. 2 (Stufe 1: 15 Mio. EUR / 2,5 %)! -/
  | konformitaetsbewertungArt32Abs4Oder5
  /-- Verstoß gegen Art. 39, 41, 47, 49 oder 53 (notifizierte Stellen / Datenzugang, Art. 64 Abs. 3). -/
  | notifizierteStelleOderZugangArt39Bis53
  /-- Falsche, unvollständige oder irreführende Angaben auf Auskunftsverlangen notifizierter
      Stellen oder Marktüberwachungsbehörden (Art. 64 Abs. 4). -/
  | falscheAngabenArt64Abs4
  /-- Verstoß gegen Art. 24 (Verwalter quelloffener Software — weder in Abs. 2–4 genannt noch
      bußgeldfähig wegen Art. 64 Abs. 10 Buchst. b). -/
  | verwalterPflichtArt24
deriving DecidableEq, Repr

/-- Lesart zur echten Normkonkurrenz zwischen Art. 64 Abs. 2 (15 Mio. EUR / 2,5 % über Art. 13
    Abs. 12 UAbs. 2 „Verfahren gemäß Artikel 32“) und Art. 64 Abs. 3 (10 Mio. EUR / 2 % speziell
    für Art. 32 Abs. 1–3, während Art. 32 Abs. 4 und 5 dort fehlen).
    In *beiden* Lesarten sind Art. 32 Abs. 4 und 5 niemals bußgeldfrei, sondern unterliegen stets
    Stufe 1 (Art. 64 Abs. 2). -/
inductive LesartNormkonkurrenzArt32 where
  /-- Spezialitätslesart (*lex specialis*): Art. 64 Abs. 3 verdrängt für die dort ausdrücklich
      genannten Art. 32 Abs. 1–3 den allgemeinen Verweis des Art. 13 Abs. 12 UAbs. 2 (Stufe 2:
      10 Mio. EUR / 2 %); die in Art. 64 Abs. 3 fehlenden Art. 32 Abs. 4 und 5 verbleiben mangels
      Spezialregelung auf Stufe 1 (15 Mio. EUR / 2,5 %). -/
  | lexSpecialisArt64Abs3
  /-- Vorrang des strengeren Rahmens aus Art. 64 Abs. 2 über Art. 13 Abs. 12 UAbs. 2: sämtliche
      Verstöße gegen Art. 32 Abs. 1–5 unterliegen einheitlich Stufe 1 (15 Mio. EUR / 2,5 %); die
      Nennung von Art. 32 Abs. 1–3 in Art. 64 Abs. 3 läuft insoweit leer. -/
  | vorrangArt64Abs2Stufe1
deriving DecidableEq, Repr

/-- Gesetzliche Geldbußen-Obergrenze als Paar aus Festbetrag (EUR) und Umsatzsatz in Promille
    (`25` = 2,5 %, `20` = 2 %, `10` = 1 %). -/
structure BussgeldRahmen where
  festbetragEUR : Nat
  umsatzPromille : Nat
deriving DecidableEq, Repr

/-- Rahmen der drei Stufen des Art. 64 Abs. 2–4. -/
def rahmenStufe1 : BussgeldRahmen := ⟨15000000, 25⟩
def rahmenStufe2 : BussgeldRahmen := ⟨10000000, 20⟩
def rahmenStufe3 : BussgeldRahmen := ⟨5000000, 10⟩

/-- Zuordnung eines Verstoßes zum jeweiligen Geldbußenrahmen nach Art. 64 Abs. 2–4. -/
def rahmenFuerVerstoss (lesart32 : LesartNormkonkurrenzArt32) (v : VerstossCRA) :
    Option BussgeldRahmen :=
  match v with
  | .anhangIGrundlegendeAnforderungen
  | .herstellerpflichtArt13Sonstige
  | .fristversaeumnis24hArt14Abs2aOder4a
  | .sonstigerVerstossArt14
  | .konformitaetsbewertungArt32Abs4Oder5 => some rahmenStufe1
  | .konformitaetsbewertungArt32Abs1Bis3 =>
      match lesart32 with
      | .lexSpecialisArt64Abs3 => some rahmenStufe2
      | .vorrangArt64Abs2Stufe1 => some rahmenStufe1
  | .lieferketteArt18Bis23
  | .dokuUndErklaerungArt28Bis31Und33
  | .notifizierteStelleOderZugangArt39Bis53 => some rahmenStufe2
  | .falscheAngabenArt64Abs4 => some rahmenStufe3
  | .verwalterPflichtArt24 => none

/-- Zeitliche Anwendbarkeit der zugrunde liegenden Pflicht und der Sanktionsnorm des Art. 64
    am Tatzeitpunkt (`tatdatum`) gemäß Art. 71 Abs. 2.
    Wegen Art. 49 Abs. 1 GRCh (*nulla poena sine lege*) gilt Art. 64 in jeder Lesart erst ab
    `stichtagVollanwendung` (`20271211`). -/
def sanktionZeitlichAnwendbar (lesart71 : LesartArt71Akzessorisch) (v : VerstossCRA)
    (tatdatum : DatumZahl) : Bool :=
  let pflichtGilt : Bool :=
    match v with
    | .fristversaeumnis24hArt14Abs2aOder4a
    | .sonstigerVerstossArt14 =>
        giltAmStichtag lesart71 .meldepflichtArt14 tatdatum
    | .notifizierteStelleOderZugangArt39Bis53 =>
        giltAmStichtag lesart71 .vollanwendungAllgemein tatdatum
    | _ =>
        giltAmStichtag lesart71 .herstellerpflichtenArt13 tatdatum
  let art64Gilt : Bool := giltAmStichtag lesart71 .sanktionenArt64 tatdatum
  pflichtGilt && art64Gilt

/-- Exakte Prüfung ohne Division, ob ein Bußgeldbetrag `betragEUR` die Obergrenze
    `max(festbetragEUR, umsatzPromille / 1000 * umsatzEUR)` einhält (bei Unternehmen gilt jeweils
    der höhere Betrag; bei Nicht-Unternehmen allein der Festbetrag). -/
def innerhalbObergrenze (r : BussgeldRahmen) (umsatzOpt : Option Nat) (betragEUR : Nat) : Bool :=
  match umsatzOpt with
  | none => betragEUR ≤ r.festbetragEUR
  | some umsatz => betragEUR ≤ r.festbetragEUR || 1000 * betragEUR ≤ r.umsatzPromille * umsatz

/-- Gesamtprüfung der Zulässigkeit einer Geldbuße nach Art. 64 Abs. 2–4, 7 und 10 sowie Art. 71 Abs. 2.
    * `.nein`: Verstoß gegen Art. 64 Abs. 10 (Verwalter quelloffener Software oder Kleinst- oder
      Kleinunternehmen bei 24h-Frühwarnungsfrist), fehlende zeitliche Anwendbarkeit, fehlender
      Tatbestand oder Überschreitung der gesetzlichen Obergrenze.
    * `.offen`: Behörden oder öffentliche Stellen (Art. 64 Abs. 7 — nationales Recht) oder Betrag
      innerhalb des gesetzlichen Rahmens (Einzelfallbemessung nach Art. 64 Abs. 1 und 5). -/
def geldbusseZulaessig (lesart71 : LesartArt71Akzessorisch)
    (lesart32 : LesartNormkonkurrenzArt32) (adressat : SanktionsAdressat)
    (verstoss : VerstossCRA) (tatdatum : DatumZahl) (betragEUR : Nat) : Ergebnis :=
  match adressat with
  | .verwalterQuelloffenerSoftware =>
      -- Art. 64 Abs. 10 Buchst. b: vollständiger Bußgeldausschluss bei jedem Verstoß!
      .nein
  | .behoerdeOderOeffentlicheStelle =>
      -- Art. 64 Abs. 7: nationales Recht bestimmt, ob und in welchem Umfang Geldbußen gelten.
      .offen
  | .unternehmen groesse istHersteller umsatz =>
      if istHersteller && istKleinstOderKlein groesse &&
         verstoss == .fristversaeumnis24hArt14Abs2aOder4a then
        -- Art. 64 Abs. 10 Buchst. a: Bußgeldausschluss nur für Kleinst-/Klein-Hersteller bei 24h-Frist!
        .nein
      else if !sanktionZeitlichAnwendbar lesart71 verstoss tatdatum then
        .nein
      else
        match rahmenFuerVerstoss lesart32 verstoss with
        | none => .nein
        | some r =>
            if innerhalbObergrenze r (some umsatz) betragEUR then .offen else .nein
  | .nichtUnternehmen =>
      if !sanktionZeitlichAnwendbar lesart71 verstoss tatdatum then
        .nein
      else
        match rahmenFuerVerstoss lesart32 verstoss with
        | none => .nein
        | some r =>
            if innerhalbObergrenze r none betragEUR then .offen else .nein

/-! ## Beidseitige Grenzen, Beispiele und universelle Sätze -/

/-! ### Marktüberwachung und Schutzklauselverfahren (Art. 52–57) -/

/-- Beidseitige Grenzen der 3-Monats-Einwandsfrist (Art. 54 Abs. 8) und der 9-Monats-Frist
    der Kommission (Art. 55 Abs. 1):
    * Exakt `(3, 0)` ohne Einwand → Einwandsfrist läuft noch;
    * `(3, 1)` ohne Einwand → nationale Maßnahme gilt unionsweit als gerechtfertigt;
    * `(9, 0)` Kommissionsentscheidung → fristgerecht; `(9, 1)` → verspätet. -/
theorem schutzklausel_3monate_und_9monate_grenzen :
    schutzklauselVerfahrensstand .kommissionAnDreiMonateGebunden
      ⟨⟨3, 0⟩, false, false, false⟩ = .einwandsfristLaeuftNoch ∧
    schutzklauselVerfahrensstand .kommissionAnDreiMonateGebunden
      ⟨⟨3, 1⟩, false, false, false⟩ = .alsGerechtfertigtFingiertUnionsweit ∧
    kommissionEntscheidungsfristEingehalten ⟨9, 0⟩ = .ja ∧
    kommissionEntscheidungsfristEingehalten ⟨9, 1⟩ = .nein := by
  decide

/-- Lesarten-Divergenz nach Ablauf der 3-Monats-Frist bei späterer Kommissionsinitiative
    (Art. 54 Abs. 8 vs. Art. 55 Abs. 1). -/
theorem art54_8_vs_art55_1_kommission_lesarten :
    let fall : SchutzklauselSachverhalt := ⟨⟨3, 1⟩, false, false, true⟩
    schutzklauselVerfahrensstand .kommissionAnDreiMonateGebunden fall =
      .alsGerechtfertigtFingiertUnionsweit ∧
    schutzklauselVerfahrensstand .kommissionUnbefristetArt55Abs1 fall =
      .unionsSchutzklauselverfahrenEroeffnet := by
  decide

/-- Art. 52 Abs. 14: Für Hochrisiko-KI-Systeme im CRA-Anwendungsbereich sind die
    KI-VO-Marktüberwachungsbehörden zuständig. -/
theorem art52_14_hochrisikoKI_marktueberwachung :
    zustaendigeBehoerde true = .aiActMarktueberwachungsbehoerde ∧
    zustaendigeBehoerde false = .craMarktueberwachungsbehoerde := by
  decide

/-- Art. 57 Abs. 1: Auch ein CRA-konformes Produkt unterliegt behördlichen Maßnahmen, wenn ein
    erhebliches Cybersicherheitsrisiko und ein Zusatzrisiko (z. B. für wesentliche
    NIS-2-Einrichtungen) vorliegen. -/
theorem art57_1_konformes_produkt_eingriff :
    massnahmeGegenKonformesProduktZulaessig (some true)
      (some .diensteWesentlicherNIS2EinrichtungenArt57Abs1c) = .ja ∧
    massnahmeGegenKonformesProduktZulaessig (some true) none = .nein := by
  decide

/-! ### Dreistufiger Bußgeldrahmen: beidseitige Betrags- und Umsatzgrenzen (Art. 64 Abs. 2–4) -/

/-- Beidseitige Grenzen der Festbetrags- und Umsatzobergrenzen in allen drei Stufen (Art. 64 Abs. 2–4):
    * Stufe 1 (15 Mio. EUR / 2,5 %): bei 600 Mio. EUR Umsatz ist 15 Mio. exakt zulässig (`.offen`),
      15 000 001 EUR unzulässig (`.nein`); bei 1 Mrd. EUR Umsatz ist 25 Mio. zulässig,
      25 000 001 EUR unzulässig.
    * Stufe 2 (10 Mio. EUR / 2 %): bei 500 Mio. EUR Umsatz ist 10 Mio. zulässig, 10 000 001 EUR
      unzulässig; bei 1 Mrd. EUR Umsatz ist 20 Mio. zulässig, 20 000 001 EUR unzulässig.
    * Stufe 3 (5 Mio. EUR / 1 %): bei 500 Mio. EUR Umsatz ist 5 Mio. zulässig, 5 000 001 EUR
      unzulässig; bei 1 Mrd. EUR Umsatz ist 10 Mio. zulässig, 10 000 001 EUR unzulässig. -/
theorem art64_dreistufiger_rahmen_beidseitige_grenzen :
    let gross600 := SanktionsAdressat.unternehmen .gross true 600000000
    let gross500 := SanktionsAdressat.unternehmen .gross true 500000000
    let gross1000 := SanktionsAdressat.unternehmen .gross true 1000000000
    let d := stichtagVollanwendung
    -- Stufe 1 (Art. 64 Abs. 2)
    geldbusseZulaessig .strengerWortlautArt71 .lexSpecialisArt64Abs3
      gross600 .herstellerpflichtArt13Sonstige d 15000000 = .offen ∧
    geldbusseZulaessig .strengerWortlautArt71 .lexSpecialisArt64Abs3
      gross600 .herstellerpflichtArt13Sonstige d 15000001 = .nein ∧
    geldbusseZulaessig .strengerWortlautArt71 .lexSpecialisArt64Abs3
      gross1000 .herstellerpflichtArt13Sonstige d 25000000 = .offen ∧
    geldbusseZulaessig .strengerWortlautArt71 .lexSpecialisArt64Abs3
      gross1000 .herstellerpflichtArt13Sonstige d 25000001 = .nein ∧
    -- Stufe 2 (Art. 64 Abs. 3)
    geldbusseZulaessig .strengerWortlautArt71 .lexSpecialisArt64Abs3
      gross500 .lieferketteArt18Bis23 d 10000000 = .offen ∧
    geldbusseZulaessig .strengerWortlautArt71 .lexSpecialisArt64Abs3
      gross500 .lieferketteArt18Bis23 d 10000001 = .nein ∧
    geldbusseZulaessig .strengerWortlautArt71 .lexSpecialisArt64Abs3
      gross1000 .lieferketteArt18Bis23 d 20000000 = .offen ∧
    geldbusseZulaessig .strengerWortlautArt71 .lexSpecialisArt64Abs3
      gross1000 .lieferketteArt18Bis23 d 20000001 = .nein ∧
    -- Stufe 3 (Art. 64 Abs. 4)
    geldbusseZulaessig .strengerWortlautArt71 .lexSpecialisArt64Abs3
      gross500 .falscheAngabenArt64Abs4 d 5000000 = .offen ∧
    geldbusseZulaessig .strengerWortlautArt71 .lexSpecialisArt64Abs3
      gross500 .falscheAngabenArt64Abs4 d 5000001 = .nein ∧
    geldbusseZulaessig .strengerWortlautArt71 .lexSpecialisArt64Abs3
      gross1000 .falscheAngabenArt64Abs4 d 10000000 = .offen ∧
    geldbusseZulaessig .strengerWortlautArt71 .lexSpecialisArt64Abs3
      gross1000 .falscheAngabenArt64Abs4 d 10000001 = .nein := by
  decide

/-! ### KMU-Schwellen mit JAE und Zweijahresregel (Art. 64 Abs. 10 Buchst. a), Verwalter-Immunität (Buchst. b) und Normkonkurrenz bei Art. 32 -/

/-- Beidseitige Schwellen-Grenzen bei der KMU-Privilegierung unter Berücksichtigung von
    Jahresarbeitseinheiten (JAE, Art. 5 Anhang Empfehlung 2003/361/EG) und Zweijahresregel
    (Art. 4 Abs. 2 Anhang Empfehlung 2003/361/EG) in Verbindung mit Art. 64 Abs. 10 Buchst. a CRA:
    * Ein Kleinunternehmen mit 49 JAE bei 10 Mio. EUR Umsatz ist bei der 24h-Frühwarnungsfrist
      bußgeldfrei (`.nein`), unterliegt aber bei einem 72h-Fristverstoß (`.sonstigerVerstossArt14`)
      dem vollen 15-Mio.-EUR-Rahmen (`.offen`).
    * Ein *einmaliges* Überschreiten auf 50 JAE (oder 10 000 001 EUR) in nur einem Geschäftsjahr
      führt nach Art. 4 Abs. 2 Anhang **noch nicht** zum Verlust des Kleinunternehmensstatus — die
      24h-Bußgeldfreiheit bleibt zunächst bestehen (`.nein`).
    * Erst das Überschreiten in **zwei aufeinanderfolgenden Geschäftsjahren** bewirkt den Übergang
      zum mittleren Unternehmen und hebt den Schutz des Art. 64 Abs. 10 Buchst. a auf (voller
      Stufe-1-Rahmen bis 15 000 000 EUR, `.offen`). -/
theorem art64_10_a_kleinunternehmen_cliff :
    let jahr49 := schwellenklasseGeschaeftsjahr 49 10000000 10000000
    let jahr50 := schwellenklasseGeschaeftsjahr 50 10000000 10000000
    let jahr10mio1 := schwellenklasseGeschaeftsjahr 49 10000001 10000001
    let statusEinmalig50 := kmuStatusNachZweijahresregel .klein jahr49 jahr50
    let statusZweimal50 := kmuStatusNachZweijahresregel .klein jahr50 jahr50
    let statusZweimal10mio1 := kmuStatusNachZweijahresregel .klein jahr10mio1 jahr10mio1
    let d := stichtagVollanwendung
    jahr49 = .klein ∧ jahr50 = .mittel ∧ jahr10mio1 = .mittel ∧
    statusEinmalig50 = .klein ∧ statusZweimal50 = .mittel ∧ statusZweimal10mio1 = .mittel ∧
    geldbusseZulaessig .strengerWortlautArt71 .lexSpecialisArt64Abs3
      (.unternehmen statusEinmalig50 true 10000000) .fristversaeumnis24hArt14Abs2aOder4a d 1 = .nein ∧
    geldbusseZulaessig .strengerWortlautArt71 .lexSpecialisArt64Abs3
      (.unternehmen statusZweimal50 true 10000000) .fristversaeumnis24hArt14Abs2aOder4a d 15000000 = .offen ∧
    geldbusseZulaessig .strengerWortlautArt71 .lexSpecialisArt64Abs3
      (.unternehmen statusEinmalig50 true 10000000) .sonstigerVerstossArt14 d 15000000 = .offen := by
  decide

/-- Universeller Satz zu Art. 64 Abs. 10 Buchst. a: Für jeden Kleinst- oder Kleinunternehmens-Hersteller
    ist jede Geldbuße wegen Nichteinhaltung der 24h-Frühwarnungsfrist ausgeschlossen — unabhängig
    von Betrag, Umsatz, Lesart und Stichtag. -/
theorem art64_10_a_kleinst_klein_24h_immer_bussgeldfrei
    (lesart71 : LesartArt71Akzessorisch) (lesart32 : LesartNormkonkurrenzArt32)
    (g : Unternehmensgroesse) (hg : istKleinstOderKlein g = true)
    (umsatz : Nat) (d : DatumZahl) (betrag : Nat) :
    geldbusseZulaessig lesart71 lesart32
      (.unternehmen g true umsatz) .fristversaeumnis24hArt14Abs2aOder4a d betrag = .nein := by
  unfold geldbusseZulaessig
  simp [hg]

/-- Universeller Satz zu Art. 64 Abs. 10 Buchst. b i. V. m. Art. 52 Abs. 3:
    Gegen einen Verwalter quelloffener Software ist bei *jedem* Verstoß, jeder Betragshöhe,
    jeder Lesart und jedem Stichtag jegliche Geldbuße ausgeschlossen — obwohl die
    Marktüberwachungsbehörde nach Art. 52 Abs. 3 Korrekturmaßnahmen anfordern darf. -/
theorem art64_10_b_verwalter_vollstaendige_bussgeldimmunitaet
    (lesart71 : LesartArt71Akzessorisch) (lesart32 : LesartNormkonkurrenzArt32)
    (v : VerstossCRA) (d : DatumZahl) (betrag : Nat) :
    geldbusseZulaessig lesart71 lesart32 .verwalterQuelloffenerSoftware v d betrag = .nein ∧
    korrekturmassnahmeGegenVerwalterZulaessig true = .ja :=
  ⟨rfl, rfl⟩

/-- Universeller Satz zu Art. 32 Abs. 4–5 i. V. m. Art. 13 Abs. 12 UAbs. 2 und Art. 64 Abs. 2:
    Da Art. 13 Abs. 12 UAbs. 2 pauschal auf „Konformitätsbewertungsverfahren gemäß Artikel 32“
    verweist und Art. 64 Abs. 3 weder Art. 32 Abs. 4 noch Art. 32 Abs. 5 nennt, ist ein Verstoß
    gegen Art. 32 Abs. 4 oder Abs. 5 in *keiner* Lesart bußgeldfrei, sondern unterliegt ab
    Vollanwendung stets dem Stufe-1-Rahmen des Art. 64 Abs. 2 (bis 15 Mio. EUR / 2,5 %). -/
theorem art32_4_und_5_nie_bussgeldfrei_stets_stufe1
    (lesart71 : LesartArt71Akzessorisch) (lesart32 : LesartNormkonkurrenzArt32)
    (g : Unternehmensgroesse) (istHerst : Bool) (umsatz betrag : Nat) (d : DatumZahl)
    (hDatum : stichtagVollanwendung ≤ d) (hBetrag : betrag ≤ 15000000) :
    rahmenFuerVerstoss lesart32 .konformitaetsbewertungArt32Abs4Oder5 = some rahmenStufe1 ∧
    geldbusseZulaessig lesart71 lesart32
      (.unternehmen g istHerst umsatz) .konformitaetsbewertungArt32Abs4Oder5 d betrag = .offen := by
  refine ⟨rfl, ?_⟩
  unfold geldbusseZulaessig sanktionZeitlichAnwendbar giltAmStichtag rahmenFuerVerstoss
    innerhalbObergrenze rahmenStufe1
  simp [hDatum, hBetrag]

/-- Befund-Satz zur echten Normkonkurrenz zwischen Art. 64 Abs. 2 (15 Mio. EUR / 2,5 % über
    Art. 13 Abs. 12 UAbs. 2) und Art. 64 Abs. 3 (10 Mio. EUR / 2 % speziell für Art. 32 Abs. 1–3):
    * Unter `lexSpecialisArt64Abs3` gilt für Art. 32 Abs. 1–3 Stufe 2 (10 Mio. EUR bei 500 Mio. EUR
      Umsatz zulässig, 15 Mio. EUR unzulässig), während Art. 32 Abs. 4–5 mangels Nennung in
      Art. 64 Abs. 3 auf Stufe 1 verbleiben (15 Mio. EUR zulässig).
    * Unter `vorrangArt64Abs2Stufe1` fallen auch Art. 32 Abs. 1–3 auf Stufe 1 (15 Mio. EUR zulässig),
      sodass die Nennung von Art. 32 Abs. 1–3 in Art. 64 Abs. 3 insoweit leerläuft. -/
theorem art64_2_vs_art64_3_normkonkurrenz_art32 :
    let u := SanktionsAdressat.unternehmen .gross true 500000000
    let d := stichtagVollanwendung
    -- Spezialitätslesart: Stufenspaltung zwischen Art. 32 Abs. 1–3 (Stufe 2) und Abs. 4–5 (Stufe 1)
    geldbusseZulaessig .strengerWortlautArt71 .lexSpecialisArt64Abs3
      u .konformitaetsbewertungArt32Abs1Bis3 d 10000000 = .offen ∧
    geldbusseZulaessig .strengerWortlautArt71 .lexSpecialisArt64Abs3
      u .konformitaetsbewertungArt32Abs1Bis3 d 15000000 = .nein ∧
    geldbusseZulaessig .strengerWortlautArt71 .lexSpecialisArt64Abs3
      u .konformitaetsbewertungArt32Abs4Oder5 d 15000000 = .offen ∧
    -- Vorrang Art. 64 Abs. 2: einheitlich Stufe 1 für Art. 32 Abs. 1–5
    geldbusseZulaessig .strengerWortlautArt71 .vorrangArt64Abs2Stufe1
      u .konformitaetsbewertungArt32Abs1Bis3 d 15000000 = .offen ∧
    geldbusseZulaessig .strengerWortlautArt71 .vorrangArt64Abs2Stufe1
      u .konformitaetsbewertungArt32Abs4Oder5 d 15000000 = .offen := by
  decide

/-- Universeller Befund-Satz zur Plattform- und Sanktionslücke im 15-Monats-Zeitfenster
    (Art. 71 Abs. 2 i. V. m. Art. 14, Art. 16, Art. 64 Abs. 2 CRA und Art. 49 Abs. 1 GRCh):
    An jedem Tag des 15-Monats-Fensters (`20260911 ≤ d < 20271211`) gilt Art. 14 bereits.
    Während eine teleologische Vorziehung der einheitlichen Meldeplattform (Art. 16) vertretbar ist
    (`strengerWortlautArt71`: `false`, `teleologischPlattformArt16`: `true`), sind Geldbußen nach
    Art. 64 CRA wegen Art. 49 Abs. 1 GRCh (*nulla poena sine lege*) in **jeder** Lesart
    ausgeschlossen (`.nein`; unionsrechtlich verbleibt allenfalls nationales Sanktionsrecht aus
    Art. 4 Abs. 3 EUV). -/
theorem art71_2_fuenfzehn_monats_plattform_und_sanktionsluecke
    (lesart71 : LesartArt71Akzessorisch) (lesart32 : LesartNormkonkurrenzArt32)
    (g : Unternehmensgroesse) (istHerst : Bool) (umsatz betrag : Nat) (d : DatumZahl)
    (h : imFuenfzehnMonatsFenster d = true) :
    giltAmStichtag lesart71 .meldepflichtArt14 d = true ∧
    giltAmStichtag .strengerWortlautArt71 .meldeplattformArt16 d = false ∧
    giltAmStichtag .teleologischPlattformArt16 .meldeplattformArt16 d = true ∧
    geldbusseZulaessig lesart71 lesart32
      (.unternehmen g istHerst umsatz) .sonstigerVerstossArt14 d betrag = .nein := by
  have hLuecke := fuenfzehnMonatsFenster_plattform_und_sanktionsluecke lesart71 d h
  refine ⟨hLuecke.1, hLuecke.2.1, hLuecke.2.2.1, ?_⟩
  unfold geldbusseZulaessig sanktionZeitlichAnwendbar
  simp [hLuecke.2.2.2.2]

end EuLawLean.CRA
