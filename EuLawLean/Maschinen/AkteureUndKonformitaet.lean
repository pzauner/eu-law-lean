import EuLawLean.Maschinen.GeltungUndHochrisiko
import EuLawLean.AIAct.HochrisikoUndGPAI
import EuLawLean.CRA.GeltungUndFOSS
import EuLawLean.CRA.HerstellerUndMeldepflichten
import EuLawLean.GPSR.GeltungUndSicherheit
import EuLawLean.GPSR.AkteureUndMarktplaetze
import EuLawLean.Produkthaftung.GeltungUndFehler
import EuLawLean.Produkthaftung.HaftungUndBeweislast

/-!
# Maschinenverordnung (VO (EU) 2023/1230): Wirtschaftsakteure, wesentliche Veränderung, Konformitätsbewertung, IMERA-Notfallverfahren und Cross-Act-Brücken (Art. 10–25e, Anhang III 1.1.9 & 1.2.1, Anhang VII)

Rechtsakt: Verordnung (EU) 2023/1230 über Maschinen (Maschinenverordnung), konsolidierte Fassung
vom 27. 7. 2026 (`02023R1230-20260727`, inkl. VO (EU) 2024/2748 IMERA-Notfallverfahren Kapitel IVa,
VO (EU) 2026/1744 Digital-Omnibus zur KI — die DE-Berichtigung `32026R1744R(01)` ABl. L, 2026/90810
betrifft nur AI Act Art. 6 Abs. 1b und ist im AI-Act-Extrakt bereits enthalten — sowie Berichtigungen
`32023R1230R(01)` ABl. L 169/35 vom 4. 7. 2023 und `32023R1230R(03)` ABl. L, 2025/90297 vom
1. 4. 2025; die noch nicht konsolidierte Berichtigung `32023R1230R(05)` ABl. L, 2026/90989 vom
18. 11. 2026 zu Anhang V Teil A Nr. 1 / Teil B Nr. 1 hat keine Modellwirkung; Erwägungsgründe
ausschließlich aus der Amtsblatt-Erstfassung `32023R1230`). Ergänzend werden für die
Cross-Act-Brücken wörtlich zitiert:
* KI-VO / AI Act (`02024R1689-20260727`, Art. 2 Abs. 2 und Anhang I Abschnitt B Nr. 21),
* CRA (`02024R2847-20241120`) über `EuLawLean.CRA`,
* GPSR (`02023R0988-20260529`) über `EuLawLean.GPSR`,
* Produkthaftungs-RL (`02024L2853-20241118`) über `EuLawLean.Produkthaftung`.

Modelliert:
* **Art. 10–16, Art. 19 (Pflichten der Wirtschaftsakteure & Aufbewahrungsfristen):**
  - **Hersteller von Maschinen und dazugehörigen Produkten (Art. 10):** 10-Jahres-Aufbewahrung für
    technische Unterlagen und EU-Konformitätserklärung (Abs. 3, beidseitige Grenze `9` vs. `10`
    Jahre), Quellcode-Herausgabe an Behörden auf begründeten Antrag bei Erforderlichkeit (Abs. 3
    Satz 2), digitale Betriebsanleitung mit 10-Jahres-Online-Verfügbarkeit (Abs. 7 Buchst. c),
    kostenlose Papierfassung innerhalb **eines Monats** auf Verlangen *zum Zeitpunkt des Kaufs*
    (Abs. 7 UAbs. 3, beidseitige Grenze `1` vs. `2` Monate, mit sauberer Trennung zwischen laufender
    Frist [`.offen`] und Verweigerung/Kostenpflicht [`.nein`]), zwingende Sicherheitsinformationen in
    Papierform für nichtprofessionelle Nutzer (Abs. 7 UAbs. 4) sowie 10-Jahres-Online-Verfügbarkeit
    digitaler EU-Konformitätserklärungen (Abs. 8 UAbs. 2).
  - **Hersteller unvollständiger Maschinen (Art. 11):** Anhang IV Teil B, EU-Einbauerklärung
    (Art. 22), Montageanleitung nach Anhang XI (10 Jahre online, 1-Monats-Papieranspruch bei Kauf),
    **keine CE-Kennzeichnung**.
  - **Bevollmächtigter (Art. 12):** Schriftlicher Auftrag, Ausschluss von Konstruktions- und
    Dokumentationserstellungspflichten (Art. 10 Abs. 1, Art. 11 Abs. 1, Anhang IV), drei
    Mindestaufgaben einschl. 10-Jahres-Bereithaltung.
  - **Einführer (Art. 13–14) & Händler (Art. 15–16):** Vorab-Prüfpflichten,
    Inverkehrbringens- und Bereitstellungsverbote bei Nichtkonformitätsverdacht,
    10-Jahres-Aufbewahrung (Einführer) sowie **10-Jahres-Rückverfolgbarkeit** der Lieferkette
    für alle Wirtschaftsakteure (Art. 19 Abs. 2; Vergleich mit der 6-Jahres-Frist in GPSR
    Art. 15 Abs. 5).
* **Art. 17–18 (Herstellerfiktion & wesentliche Veränderung) mit Cross-Act-Brücke:**
  - **Art. 17** für Einführer und Händler (Eigenmarke oder *jede* konformitätsrelevante
    Veränderung — niedrigere Schwelle als Art. 3 Nr. 16 und erfasst auch unvollständige Maschinen);
  - **Art. 18** für jede sonstige natürliche oder juristische Person bei **wesentlicher
    Veränderung** (Art. 3 Nr. 16) einer Maschine oder eines dazugehörigen Produkts (mit Ausnahme
    für nichtprofessionelle Nutzer im Eigengebrauch nach Art. 18 Abs. 3, aber voller Erfassung
    gewerblicher bzw. professioneller Eigengebrauchs-Umbauten!);
  - Direkte Cross-Act-Theoreme gegen `EuLawLean.CRA.herstellerfiktion`,
    `EuLawLean.Produkthaftung.akteurHaftbarArt8` sowie im Kontrast zu
    `EuLawLean.GPSR.herstellerfiktionArt13` (bei Maschinen als harmonisierten Produkten gilt
    GPSR Art. 13 — Kapitel III Abschnitt 1 — wegen Art. 2 Abs. 1 UAbs. 3 Buchst. b GPSR gar nicht;
    der GPSR-Konjunkt belegt ergänzend die allgemeine GPSR-Regel für nicht harmonisierte Produkte).
* **Art. 20–25 und Anhang VII (Konformitätsvermutung, Erklärungen, CE-Kennzeichnung und
  Konformitätsbewertung):**
  - Konformitätsvermutung über harmonisierte Normen (Art. 20 Abs. 1), gemeinsame Spezifikationen
    unter kumulativen Fallback-Bedingungen (Art. 20 Abs. 3 und 6), CSA-Cybersicherheitszertifizierung
    für Anhang III 1.1.9 und 1.2.1 (Art. 20 Abs. 9) sowie **KI-VO-Übergangsvermutung** nach
    Art. 20 Abs. 10 (eingefügt durch VO (EU) 2026/1744);
  - Einheitliche EU-Konformitätserklärung über mehrere Unionsrechtsakte (Art. 21 Abs. 3),
    EU-Einbauerklärung (Art. 22), CE-Kennzeichnung und Kennnummer der notifizierten Stelle
    (Art. 24 Abs. 3);
  - Vollständige Konformitätsbewertungsmatrix des **Art. 25 Abs. 2–4** (Modul A, Modul B+C,
    Modul H, Modul G) sowie Höchstgültigkeit (**5 Jahre**) und Erneuerungsfenster (**6 bis 12
    Monate** vor Ablauf) der EU-Baumusterprüfbescheinigung nach Anhang VII Nr. 6 und 7.4.
* **Kapitel IVa (Art. 25a–25e, eingefügt durch VO (EU) 2024/2748 IMERA) & Vergleich mit GPSR
  Kapitel IIa:**
  - Dreistufige Aktivierungsvoraussetzung (Art. 25a Abs. 1–3), Priorisierung (Art. 25b),
    nationale und unionsweit ausdehnbare Notfall-Abweichung von notifizierten Stellen (Art. 25c)
    mit **gegenüber der GPSR fortwirkendem CE-Verbot und Ausschluss des Art. 4 (freier Verkehr)**
    auch nach Beendigung des Notfallmodus (Art. 25a Abs. 3 UAbs. 2 i. V. m. Art. 25c Abs. 7;
    inhaltsgleich auch in VO (EU) 2016/425 Art. 41a Abs. 3 UAbs. 2 i. V. m. Art. 41c Abs. 7,
    Berichtigung ABl. L, 2025/90332), Notfall-Normenvermutung und Altbestandsschutz (Art. 25d
    Abs. 5–6) sowie struktureller Vergleich mit `EuLawLean.GPSR.notfallverfahrenAnwendbarArt8a`.
* **Cross-Act-Brücken zu `EuLawLean.AIAct` (VO (EU) 2026/1744) und `EuLawLean.CRA` (Anhang III
  1.1.9 & 1.2.1):**
  - Verschiebung der Maschinen-VO durch **VO (EU) 2026/1744** von AI Act Anhang I Abschnitt A in
    **Anhang I Abschnitt B Nr. 21**: Art. 6 Abs. 1 AI Act stuft ML-Sicherheitsbauteile (Anhang I
    Teil A Nr. 5–6) ab `20280802` zwar weiter als hochriskant ein, doch schließt **Art. 2 Abs. 2
    AI Act** eine doppelte AI-Act-Konformitätsbewertung aus und überführt die materiellen
    KI-Anforderungen über Art. 8 Abs. 3–4 Maschinen-VO in **eine einzige sektorale
    Konformitätsbewertung** nach Art. 25 Maschinen-VO — unter Aufdeckung der 18-monatigen
    zeitlichen Asymmetrie (`20270120` bis `20280801`);
  - Kumulative Anwendbarkeit von Maschinen-VO (Anhang III 1.1.9 & 1.2.1 einschl. 5-Jahres-
    Protokollpflicht in 1.2.1 Buchst. f und 1-Jahres-Entscheidungsaufzeichnung in 1.2.1 UAbs. 3
    Buchst. b) und **CRA** (mangels Bereichsausnahme für Maschinen in Art. 2 Abs. 2–4 CRA).

Lesarten:
* Keine eigene Lesartenverzweigung in dieser Datei (zu den zeitlichen und sprachlichen Lesarten
  siehe `GeltungUndHochrisiko` und `MarktueberwachungUndSanktionen`; Art. 18 Abs. 1–2 verlangt das
  volle Verfahren nach Art. 25 für „die betroffene Maschine“ und beschränkt den Pflichtenumfang nur
  bei einer einzelnen betroffenen Maschine innerhalb einer *Gesamtheit von Maschinen*, anders als
  GPSR Art. 13 Abs. 2 und CRA Art. 22 Abs. 2).

Nicht modelliert:
* Einzelne Modul-Ablaufdetails (Anhänge VI–X) außerhalb der Gültigkeits- und Erneuerungsfristen
  in Anhang VII, Notifizierungsverfahren (Kapitel V Art. 26–42) sowie Einzelheiten des
  Ausschussverfahrens nach Art. 48.
* Tatsächliche Bewertungen („begründeter Antrag“, „unverhältnismäßige Kosten“, „geeignete
  Verfahren“, „hinreichend begründet“): sie werden ehrlich als `Option Bool` übergeben.
-/

namespace EuLawLean.Maschinen

open EuLawLean

/-! ## Wörtliche Zitate (`02023R1230-20260727`, `32023R1230`, `02024R1689-20260727`) -/

def art10_3 : Zitat := zitat "02023R1230-20260727" "Art. 10 Abs. 3"
  "Die Hersteller bewahren die technischen Unterlagen und die EU-Konformitätserklärung nach dem \
  Inverkehrbringen oder der Inbetriebnahme der Maschine oder des dazugehörigen Produkts mindestens \
  zehn Jahre lang für die Marktüberwachungsbehörden auf. Gegebenenfalls wird der in den technischen \
  Unterlagen enthaltene Quellcode oder die darin enthaltene Programmierlogik auf begründeten Antrag \
  den zuständigen nationalen Behörden zur Verfügung gestellt, sofern der Quellcode oder die \
  Programmierlogik erforderlich ist, damit sie die Einhaltung der in Anhang III aufgeführten \
  grundlegenden Sicherheits- und Gesundheitsschutzanforderungen überprüfen können."

def art10_7_digitalUndPapier : Zitat := zitat "02023R1230-20260727" "Art. 10 Abs. 7"
  "sie während der voraussichtlichen Lebensdauer der Maschine oder des dazugehörigen Produkts und \
  mindestens zehn Jahre lang nach dem Inverkehrbringen der Maschine oder des dazugehörigen Produkts \
  online zugänglich machen. Auf Verlangen des Nutzers zum Zeitpunkt des Kaufs stellt der Hersteller \
  die Betriebsanleitung jedoch innerhalb eines Monats kostenlos in Papierform bereit. Bei Maschinen \
  bzw. dazugehörigen Produkten, die für nichtprofessionelle Nutzer bestimmt sind oder unter \
  vernünftigerweise vorhersehbaren Umständen von nichtprofessionellen Nutzern verwendet werden \
  können, auch wenn sie nicht für sie bestimmt sind, muss der Hersteller die \
  Sicherheitsinformationen, die für die sichere Inbetriebnahme der Maschine bzw. des dazugehörigen \
  Produkts und für deren bzw. dessen sichere Verwendung wesentlich sind, in Papierform bereitstellen."

def art10_8_uabs2 : Zitat := zitat "02023R1230-20260727" "Art. 10 Abs. 8 UAbs. 2"
  "Digitale EU-Konformitätserklärungen sind für die erwartete Lebensdauer der Maschine bzw. des \
  dazugehörigen Produkts und in jedem Fall für einen Zeitraum von mindestens zehn Jahren nach dem \
  Inverkehrbringen oder der Inbetriebnahme der Maschine bzw. des dazugehörigen Produkts online zur \
  Verfügung zu stellen."

def art11_2_und_7 : Zitat := zitat "02023R1230-20260727" "Art. 11 Abs. 2"
  "Wurde in den technischen Unterlagen gemäß Anhang IV Teil B nachgewiesen, dass eine unvollständige \
  Maschine die einschlägigen grundlegenden Sicherheits- und Gesundheitsschutzanforderungen nach \
  Anhang III erfüllt, so stellen die Hersteller die EU-Einbauerklärung gemäß Artikel 22 aus."

def art12_1_2 : Zitat := zitat "02023R1230-20260727" "Art. 12 Abs. 1–2"
  "Die in Artikel 10 Absatz 1 und Artikel 11 Absatz 1 festgelegten Pflichten und die in Anhang IV \
  festgelegte Pflicht zur Erstellung der technischen Unterlagen sind nicht Teil des Mandats des \
  Bevollmächtigten."

def art13_8 : Zitat := zitat "02023R1230-20260727" "Art. 13 Abs. 8"
  "Die Einführer halten nach dem Inverkehrbringen der Maschine bzw. des dazugehörigen Produkts \
  mindestens zehn Jahre lang ein Exemplar der EU-Konformitätserklärung für die \
  Marktüberwachungsbehörden bereit und sorgen dafür, dass sie diesen die technischen Unterlagen \
  gemäß Anhang IV Teil A auf Verlangen vorlegen können."

def art15_2 : Zitat := zitat "02023R1230-20260727" "Art. 15 Abs. 2"
  "Bevor sie eine Maschine oder ein dazugehöriges Produkt auf dem Markt bereitstellen, überprüfen \
  die Händler, ob a) die Maschine bzw. das dazugehörige Produkt mit der CE-Kennzeichnung versehen \
  ist; b) der Maschine bzw. dem dazugehörigen Produkt die EU-Konformitätserklärung entsprechend \
  Artikel 10 Absatz 8 beiliegt;"

def art17_einfuehrerHaendler : Zitat := zitat "02023R1230-20260727" "Art. 17"
  "Ein Einführer oder Händler gilt für die Zwecke dieser Verordnung als Hersteller und unterliegt \
  den in den Artikeln 10 und 11 genannten Pflichten des Herstellers, wenn dieser Einführer oder \
  Händler ein in den Anwendungsbereich dieser Verordnung fallendes Produkt unter seinem eigenen \
  Namen oder seiner eigenen Marke in Verkehr bringt oder ein bereits in Verkehr gebrachtes Produkt \
  so verändert, dass sich dies auf die Konformität mit den geltenden Anforderungen auswirken kann."

def art18_wesentlicheVeraenderung : Zitat := zitat "02023R1230-20260727" "Art. 18"
  "Eine natürliche oder juristische Person, die eine wesentliche Veränderung an einer Maschine oder \
  einem dazugehörigen Produkt vornimmt, gilt für die Zwecke dieser Verordnung als Hersteller und \
  unterliegt den in Artikel 10 genannten Pflichten des Herstellers für diese Maschine bzw. dieses \
  dazugehörige Produkt oder, wenn sich die wesentliche Veränderung wie in der Risikobeurteilung \
  gezeigt nur auf die Sicherheit einer Maschine oder eines dazugehörigen Produkts, das Teil einer \
  Gesamtheit von Maschinen ist, auswirkt, für die betroffene Maschine bzw. das betroffene \
  dazugehörige Produkt."

def art18_abs3_nichtprofessionell : Zitat := zitat "02023R1230-20260727" "Art. 18"
  "Ein nichtprofessioneller Nutzer, der eine wesentliche Veränderung an seiner Maschine oder seinem \
  dazugehörigen Produkt für den Eigengebrauch vornimmt, gilt für die Zwecke dieser Verordnung nicht \
  als Hersteller und unterliegt nicht den Pflichten des Herstellers nach Artikel 10."

def art19_2_zehnJahre : Zitat := zitat "02023R1230-20260727" "Art. 19 Abs. 2"
  "Um der Verpflichtung nach Absatz 1 nachkommen zu können, bewahren die Wirtschaftsakteure die in \
  Absatz 1 genannten Informationen nach der Lieferung bzw. dem Bezug der in den Anwendungsbereich \
  dieser Verordnung fallenden Produkte mindestens zehn Jahre lang auf."

def art20_1_und_6 : Zitat := zitat "02023R1230-20260727" "Art. 20 Abs. 1"
  "Bei in den Anwendungsbereich dieser Verordnung fallenden Produkten, die mit harmonisierten \
  Normen oder Teilen davon übereinstimmen, deren Fundstellen im Amtsblatt der Europäischen Union \
  veröffentlicht worden sind, wird eine Konformität mit den grundlegenden Sicherheits- und \
  Gesundheitsschutzanforderungen in Anhang III vermutet, die von den betreffenden Normen oder \
  Teilen davon abgedeckt sind."

def art20_9_csa : Zitat := zitat "02023R1230-20260727" "Art. 20 Abs. 9"
  "Bei Maschinen und dazugehörigen Produkten, die im Rahmen eines gemäß der Verordnung (EU) \
  2019/881 angenommenen Schemas für die Cybersicherheitszertifizierung, dessen Fundstellen im \
  Amtsblatt der Europäischen Union veröffentlicht worden sind, zertifiziert wurden oder für die \
  eine Konformitätserklärung erteilt wurde, wird davon ausgegangen, dass sie den in Anhang III \
  Abschnitte 1.1.9 und 1.2.1 aufgeführten grundlegenden Sicherheits- und Gesundheitsschutzanforderungen \
  in Bezug auf den Schutz vor Korrumpierung und die Sicherheit und Zuverlässigkeit von \
  Steuerungssystemen entsprechen"

def art20_10_kiBruecke : Zitat := zitat "02023R1230-20260727" "Art. 20 Abs. 10"
  "Bis in Bezug auf Hochrisiko-KI-Systeme harmonisierte Normen oder gemeinsame Spezifikationen \
  herangezogen oder gemäß diesem Artikel angenommen werden, wird bei in den Anwendungsbereich \
  dieser Verordnung fallenden Hochrisiko-KI-Systemen, die den einschlägigen herangezogenen \
  harmonisierten Normen oder den angenommenen gemeinsamen Spezifikationen gemäß Artikel 40 bzw. \
  Artikel 41 der Verordnung (EU) 2024/1689 entsprechen, eine Konformität mit den grundlegenden \
  Sicherheits- und Gesundheitsschutzanforderungen nach Anhang III dieser Verordnung in Bezug auf \
  Hochrisiko-KI-Systeme vermutet."

def art21_3_einzigeErklaerung : Zitat := zitat "02023R1230-20260727" "Art. 21 Abs. 3"
  "Unterliegt eine Maschine oder ein dazugehöriges Produkt mehreren Rechtsakten der Union, in denen \
  jeweils eine EU-Konformitätserklärung vorgeschrieben ist, ist nur eine einzige \
  EU-Konformitätserklärung für sämtliche dieser Rechtsakte auszustellen."

def art24_3_kennnummer : Zitat := zitat "02023R1230-20260727" "Art. 24 Abs. 3"
  "Wird die Konformität einer Maschine oder eines dazugehörigen Produkts im Einklang mit der \
  Konformitätsbewertungsverfahren gemäß Artikel 25 Absatz 2 Buchstaben a, b und c und Artikel 25 \
  Absatz 3 Buchstaben b, c und d bewertet, steht hinter der CE-Kennzeichnung die Kennnummer der \
  notifizierten Stelle, die an diesem Verfahren beteiligt war."

def art25_2_4 : Zitat := zitat "02023R1230-20260727" "Art. 25 Abs. 2–4"
  "Ist die Kategorie von Maschinen oder dazugehörigen Produkten in Anhang I Teil A aufgeführt, so \
  wendet der Hersteller oder die in Artikel 18 genannte natürliche oder juristische Person eines \
  der folgenden Verfahren an: a) EU-Baumusterprüfung (Modul B) gemäß Anhang VII, gefolgt von der \
  Konformität mit dem Baumuster auf der Grundlage einer internen Fertigungskontrolle (Modul C) \
  gemäß Anhang VIII; b) Konformität auf der Grundlage einer umfassenden Qualitätssicherung \
  (Modul H) gemäß Anhang IX; c) Konformität auf der Grundlage einer Einzelprüfung (Modul G) gemäß \
  Anhang X."

def art25_3_uabs2 : Zitat := zitat "02023R1230-20260727" "Art. 25 Abs. 3 UAbs. 2"
  "Wendet ein Hersteller das Verfahren der internen Fertigungskontrolle nach Buchstabe a an, so \
  muss er die Maschine oder das dazugehörige Produkt in Übereinstimmung mit den für diese Kategorie \
  von Maschinen oder dazugehörigen Produkten geltenden harmonisierten Normen oder gemeinsamen \
  Spezifikationen, die alle einschlägigen grundlegenden Sicherheits- und Gesundheitsschutzanforderungen \
  abdecken, konstruieren und bauen."

def art25a_1_3 : Zitat := zitat "02023R1230-20260727" "Art. 25a Abs. 1–3"
  "(1) Die Artikel 25b bis 25e der vorliegenden Verordnung gelten nur, wenn die Kommission einen \
  Durchführungsrechtsakt gemäß Artikel 28 der Verordnung (EU) 2024/2747 in Bezug auf unter die \
  vorliegende Verordnung fallende Maschinen und dazugehörige Produkte erlassen hat. (2) Die Artikel \
  25b bis 25e der vorliegenden Verordnung gelten ausschließlich für Maschinen und dazugehörige \
  Produkte, die gemäß Artikel 18 Absatz 4 der Verordnung (EU) 2024/2747 als krisenrelevante Waren \
  eingestuft wurden. (3) Die Artikel 25b bis 25e der vorliegenden Verordnung gelten ausschließlich \
  während des Notfallmodus für den Binnenmarkt, der gemäß Artikel 18 der Verordnung (EU) 2024/2747 \
  aktiviert wurde. Artikel 25c Absatz 7 der vorliegenden Verordnung gilt jedoch während des \
  Notfallmodus für den Binnenmarkt sowie nach seinem Auslaufen oder seiner Deaktivierung."

def art25c_7_keinCE : Zitat := zitat "02023R1230-20260727" "Art. 25c Abs. 7"
  "Abweichend von den Artikeln 4, 23 und 24 dürfen Maschinen oder dazugehörige Produkte, für die \
  eine Genehmigung gemäß Absatz 1 des vorliegenden Artikels erteilt wurde, nicht mit der \
  CE-Kennzeichnung versehen werden, und Artikel 4 findet keine Anwendung."

def art25d_5_6 : Zitat := zitat "02023R1230-20260727" "Art. 25d Abs. 5–6"
  "Ab dem Tag, der auf das Auslaufen oder die Deaktivierung des Notfallmodus für den Binnenmarkt \
  folgt, können sich Hersteller nicht mehr auf die Konformitätsvermutung berufen, die durch die \
  Normen oder gemeinsamen Spezifikationen gemäß den in Absatz 1 dieses Artikels genannten \
  Durchführungsrechtsakten begründet wird."

def anhangIII_1_1_9 : Zitat := zitat "02023R1230-20260727" "Anhang III 1.1.9"
  "Software und Daten, die für die Konformität der Maschine oder des dazugehörigen Produkts mit \
  den einschlägigen Sicherheits- und Gesundheitsschutzanforderungen von entscheidender Bedeutung \
  sind, sind als solche kenntlich zu machen und angemessen gegen unbeabsichtigte oder vorsätzliche \
  Korrumpierung zu schützen."

def anhangIII_1_2_1_f : Zitat := zitat "02023R1230-20260727" "Anhang III 1.2.1 Buchst. f"
  "das Rückverfolgungsprotokoll der Daten, das im Zusammenhang mit einem Eingreifen generiert \
  wurden, und der Versionen der Sicherheitssoftware, die nach dem Inverkehrbringen oder der \
  Inbetriebnahme der Maschine oder des dazugehörigen Produkts hochgeladen wurden, bis zu fünf Jahre \
  nach dem Hochladen ausschließlich für den Nachweis der Konformität der Maschine oder des \
  dazugehörigen Produkts mit diesem Anhang auf begründete Anforderung einer zuständigen nationalen \
  Behörde zugänglich ist."

def anhangIII_1_2_1_autonom : Zitat := zitat "02023R1230-20260727" "Anhang III 1.2.1"
  "die Aufzeichnung von Daten über den sicherheitsrelevanten Entscheidungsprozess für \
  softwaregestützte Sicherheitssysteme zur Gewährleistung der Sicherheitsfunktion, einschließlich \
  der Sicherheitsbauteile, nach dem Inverkehrbringen oder der Inbetriebnahme der Maschine oder des \
  dazugehörigen Produkts aktiviert ist und diese Daten für ein Jahr nach ihrer Aufzeichnung \
  ausschließlich für den Nachweis der Konformität der Maschine oder des dazugehörigen Produkts mit \
  diesem Anhang auf begründetes Verlangen einer zuständigen nationalen Behörde gespeichert werden;"

def anhangVII_gueltigkeit : Zitat := zitat "02023R1230-20260727" "Anhang VII"
  "Die Gültigkeitsdauer einer neu ausgestellten Bescheinigung und — gegebenenfalls — einer \
  erneuerten Bescheinigung darf fünf Jahre nicht überschreiten."

def anhangVII_erneuerungsfenster : Zitat := zitat "02023R1230-20260727" "Anhang VII"
  "In dem unter Buchstabe c genannten Fall kann die Überprüfung nur dann zu einer Erneuerung der \
  EU-Baumusterprüfbescheinigung führen, wenn der Antrag vom Hersteller frühestens zwölf Monate und \
  spätestens sechs Monate vor Ablauf der Gültigkeit der EU-Baumusterprüfbescheinigung eingereicht \
  wird."

def aiAct_art2_2_abschnittB : Zitat := zitat "02024R1689-20260727" "Art. 2 Abs. 2"
  "Für KI-Systeme, die als Hochrisiko-KI-Systeme gemäß Artikel 6 Absatz 1 eingestuft sind und im \
  Zusammenhang mit Produkten stehen, die unter die in Anhang I Abschnitt B aufgeführten \
  Harmonisierungsrechtsvorschriften der Union fallen, gelten nur Artikel 6 Absatz 1, Artikel 60a \
  und Artikel 102 bis 112."

def aiAct_anhangI_abschnittB_nr21 : Zitat := zitat "02024R1689-20260727" "Anhang I"
  "21. Verordnung (EU) 2023/1230 des Europäischen Parlaments und des Rates vom 14. Juni 2023 über \
  Maschinen und zur Aufhebung der Richtlinie 2006/42/EG des Europäischen Parlaments und des Rates \
  und der Richtlinie 73/361/EWG des Rates (ABl. L 165 vom 29.6.2023, S. 1, ELI: \
  http://data.europa.eu/eli/reg/2023/1230/oj)."

/-! ## 1. Pflichten der Wirtschaftsakteure & gesetzliche Fristen (Art. 10–16, Art. 19) -/

/-- Mindestaufbewahrungs- und Online-Verfügbarkeitsfrist in Jahren für technische Unterlagen,
    EU-Konformitätserklärung, EU-Einbauerklärung, digitale Betriebs- und Montageanleitung sowie
    Lieferketten-Rückverfolgbarkeit (Art. 10 Abs. 3, 7, 8; Art. 11 Abs. 3, 7, 8; Art. 12 Abs. 2
    Buchst. a; Art. 13 Abs. 8; Art. 14 Abs. 7; Art. 19 Abs. 2). -/
def mindestaufbewahrungJahre : Nat := 10

/-- Art. 10 Abs. 7 UAbs. 3 und Art. 11 Abs. 7 UAbs. 4: Höchstfrist in Monaten für die kostenlose
    Bereitstellung der Betriebs- oder Montageanleitung in Papierform auf Verlangen zum Zeitpunkt
    des Kaufs (`1` Monat). -/
def papierAnleitungFristMonate : Nat := 1

/-- Prüft die 10-Jahres-Mindestfrist (Art. 10, 11, 12, 13, 14, 19). -/
def aufbewahrungZehnJahreErfuellt (aufbewahrteJahre : Nat) : Bool :=
  aufbewahrteJahre ≥ mindestaufbewahrungJahre

/-- Status einer Papier-Anforderung der Betriebsanleitung zum Zeitpunkt des Kaufs
    (Art. 10 Abs. 7 UAbs. 3: kostenlose Bereitstellung innerhalb eines Monats).
    Trennt ausdrücklich zwischen laufender Einmonatsfrist (`.fristLaeuftNoch` → `.offen`) und
    verweigerter bzw. kostenpflichtiger Bereitstellung (`.verweigertOderKostenpflichtig` → `.nein`). -/
inductive PapierAnforderungArt10Abs7 where
  /-- Nutzer hat zum Zeitpunkt des Kaufs keine Papierfassung verlangt. -/
  | nichtBeiKaufVerlangt
  /-- Verlangt und innerhalb von `monate` Monaten kostenlos in Papierform bereitgestellt
      (fristgerecht bei `monate ≤ 1`). -/
  | kostenlosBereitgestellt (monate : Nat)
  /-- Verlangt; die Einmonatsfrist läuft noch (→ ehrlich `.offen`). -/
  | fristLaeuftNoch
  /-- Verlangt, aber verweigert, kostenpflichtig oder Einmonatsfrist fruchtlos verstrichen
      (→ `.nein`). -/
  | verweigertOderKostenpflichtig
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Konformität einer digitalen Betriebsanleitung nach Art. 10 Abs. 7. -/
structure DigitaleBetriebsanleitungLage where
  /-- Art. 10 Abs. 7 Buchst. a: Zugriffshinweis auf Produkt, Verpackung oder Begleitdokument. -/
  zugriffshinweisVorhanden : Bool
  /-- Art. 10 Abs. 7 Buchst. b: Format ermöglicht Ausdrucken, Herunterladen und Speichern
      (auch bei Ausfall der Maschine). -/
  druckDownloadSpeicherbar : Bool
  /-- Art. 10 Abs. 7 Buchst. c: Zugänglichkeitsdauer online in Jahren (erfordert `≥ 10` Jahre und
      mindestens voraussichtliche Lebensdauer). -/
  onlineJahre : Nat
  /-- Art. 10 Abs. 7 Buchst. c: Deckt die Online-Zugänglichkeit die voraussichtliche Lebensdauer ab? -/
  decktVoraussichtlicheLebensdauerAb : Option Bool
  /-- Art. 10 Abs. 7 UAbs. 3: Status einer etwaigen Papier-Anforderung zum Zeitpunkt des Kaufs. -/
  papierAnforderungBeiKauf : PapierAnforderungArt10Abs7
  /-- Art. 10 Abs. 7 UAbs. 4: Ist die Maschine für nichtprofessionelle Nutzer bestimmt oder
      vernünftigerweise vorhersehbar von ihnen verwendbar? -/
  nichtprofessionelleNutzungMoeglich : Option Bool
  /-- Art. 10 Abs. 7 UAbs. 4: Werden die wesentlichen Sicherheitsinformationen in Papierform
      mitgeliefert? -/
  sicherheitsinfoInPapierform : Bool
deriving DecidableEq, Repr

/-- Prüft die Rechtmäßigkeit der digitalen Betriebsanleitung nach Art. 10 Abs. 7. -/
def digitaleBetriebsanleitungKonformArt10Abs7 (d : DigitaleBetriebsanleitungLage) : Ergebnis :=
  if !d.zugriffshinweisVorhanden || !d.druckDownloadSpeicherbar ||
      d.onlineJahre < mindestaufbewahrungJahre then
    .nein
  else
    let papierKaufOk : Ergebnis :=
      match d.papierAnforderungBeiKauf with
      | .nichtBeiKaufVerlangt => .ja
      | .kostenlosBereitgestellt m => vonBool (m ≤ papierAnleitungFristMonate)
      | .fristLaeuftNoch => .offen
      | .verweigertOderKostenpflichtig => .nein
    let verbraucherPapierOk : Ergebnis :=
      match d.nichtprofessionelleNutzungMoeglich with
      | some false => .ja
      | some true => vonBool d.sicherheitsinfoInPapierform
      | none => if d.sicherheitsinfoInPapierform then .ja else .offen
    ergebnisUnd (vonOption d.decktVoraussichtlicheLebensdauerAb)
      (ergebnisUnd papierKaufOk verbraucherPapierOk)

/-- Aufgabenbereich eines Bevollmächtigten nach Art. 12 Abs. 1–2. -/
inductive BevollmaechtigterAufgabeArt12 where
  /-- Art. 10 Abs. 1 / Art. 11 Abs. 1: Konstruktion und Bau gemäß Anhang III — **nicht delegierbar**. -/
  | konstruktionUndBauAnhangIII
  /-- Anhang IV: Erstellung der technischen Unterlagen — **nicht delegierbar**. -/
  | erstellungTechnischeUnterlagenAnhangIV
  /-- Art. 12 Abs. 2 Buchst. a: 10-Jahres-Bereithaltung von Unterlagen und Erklärung (Mindestaufgabe). -/
  | bereithaltungZehnJahre
  /-- Art. 12 Abs. 2 Buchst. b: Aushändigung von Konformitätsunterlagen an Behörden (Mindestaufgabe). -/
  | behoerdenAushaendigung
  /-- Art. 12 Abs. 2 Buchst. c: Kooperation bei Risikoabwehrmaßnahmen (Mindestaufgabe). -/
  | risikokooperation
deriving DecidableEq, Repr

/-- Art. 12 Abs. 1 UAbs. 2: Darf diese Aufgabe dem Bevollmächtigten übertragen werden? -/
def anBevollmaechtigtenDelegierbarArt12 : BevollmaechtigterAufgabeArt12 → Bool
  | .konstruktionUndBauAnhangIII | .erstellungTechnischeUnterlagenAnhangIV => false
  | .bereithaltungZehnJahre | .behoerdenAushaendigung | .risikokooperation => true

/-- Art. 13 Abs. 2 UAbs. 2 und Art. 15 Abs. 3: Darf ein Einführer (Art. 13) bzw. Händler (Art. 15)
    eine Maschine oder ein dazugehöriges Produkt in Verkehr bringen bzw. auf dem Markt bereitstellen? -/
def einfuehrerDarfInVerkehrBringenArt13
    (konformitaetsbewertungUndTechDokuGeprueft : Bool)
    (ceUndDokumenteUndArt10_5_6_8Geprueft : Bool)
    (grundZurAnnahmeNichtkonform : Bool) : Bool :=
  konformitaetsbewertungUndTechDokuGeprueft &&
    ceUndDokumenteUndArt10_5_6_8Geprueft &&
    !grundZurAnnahmeNichtkonform

def haendlerDarfBereitstellenArt15
    (ceUndDoCUndAnleitungUndKennzeichnungGeprueft : Bool)
    (grundZurAnnahmeNichtkonform : Bool) : Bool :=
  ceUndDoCUndAnleitungUndKennzeichnungGeprueft && !grundZurAnnahmeNichtkonform

/-! ## 2. Herstellerfiktion bei Änderung & wesentlicher Veränderung (Art. 17–18) und Vierfach-Cross-Act-Brücke -/

/-- Akteursrolle vor Vornahme der Handlung für die Abgrenzung von Art. 17 und Art. 18. -/
inductive AendernderAkteurMaschinen where
  | einfuehrer
  | haendler
  /-- Professioneller Nutzer, Betreiber, Arbeitgeber oder sonstiger gewerblicher Dritter. -/
  | professionellerOderSonstigerDritter
  /-- Nichtprofessioneller Nutzer (Verbraucher) nach Art. 18 Abs. 3. -/
  | nichtprofessionellerNutzer
deriving DecidableEq, Repr

/-- Rechtsfolge der Herstellerfiktion nach Art. 17 oder Art. 18 Maschinenverordnung.
    Hinweis zu Art. 18 Abs. 1–2: Anders als GPSR Art. 13 Abs. 2 und CRA Art. 22 Abs. 2 kennt
    Art. 18 Abs. 1–2 keine auf den modifizierten Teilaspekt beschränkte Teilfiktion bei einer
    isolierten Einzelmaschine, sondern verlangt das volle Verfahren nach Art. 25 und die
    Erklärung für „die betroffene Maschine“; eine Begrenzung greift nur innerhalb einer
    *Gesamtheit von Maschinen* gemäß Risikobeurteilung. -/
inductive HerstellerfiktionMaschinen where
  | keineFiktion
  /-- Art. 17: Pflichten nach Art. 11 (wenn eine unvollständige Maschine betroffen ist). -/
  | herstellerUnvollstaendigeMaschineArt11
  /-- Art. 18 Abs. 1 Alt. 2: Pflichten nach Art. 10 nur für die betroffene Einzelmaschine einer
      *Gesamtheit von Maschinen*, sofern sich die wesentliche Veränderung gemäß Risikobeurteilung
      nur auf deren Sicherheit auswirkt. -/
  | nurBetroffeneEinzelmaschineInGesamtheitArt10
  /-- Art. 17 oder Art. 18 Abs. 1 Alt. 1: Volle Herstellerpflichten nach Art. 10 für die gesamte
      Maschine bzw. das gesamte dazugehörige Produkt. -/
  | gesamteMaschineArt10
  | offen
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung der Herstellerfiktion nach Art. 17 und Art. 18. -/
structure VeraenderungsLageMaschinen where
  akteur : AendernderAkteurMaschinen
  /-- Handelt es sich um eine unvollständige Maschine (`true`) oder eine Maschine bzw. ein
      dazugehöriges Produkt (`false`)? -/
  istUnvollstaendigeMaschine : Bool
  /-- Art. 17 Alt. 1: Inverkehrbringen unter eigenem Namen oder eigener Marke. -/
  unterEigenerMarkeInVerkehr : Bool
  /-- Art. 17 Alt. 2: Veränderung eines bereits in Verkehr gebrachten Produkts, die sich auf die
      Konformität mit den geltenden Anforderungen auswirken kann (niedriger als Art. 3 Nr. 16!). -/
  konformitaetsrelevanteVeraenderungArt17 : Option Bool
  /-- Art. 18 i. V. m. Art. 3 Nr. 16: Detailprüfung der wesentlichen Veränderung. -/
  lageArt3Nr16 : WesentlicheVeraenderungLageArt3Nr16
  /-- Erfolgt die Veränderung ausschließlich für den Eigengebrauch (Art. 18 Abs. 3 relevant nur für
      nichtprofessionelle Nutzer)? -/
  fuerEigengebrauch : Bool
  /-- Ist die veränderte Maschine Teil einer Gesamtheit von Maschinen (Art. 3 Nr. 1 Buchst. d)? -/
  teilEinerGesamtheitVonMaschinen : Bool
  /-- Zeigt die Risikobeurteilung, dass sich die wesentliche Veränderung nur auf die Sicherheit der
      betroffenen Maschine innerhalb der Gesamtheit auswirkt? -/
  auswirkungNurAufBetroffeneMaschineInGesamtheit : Option Bool
deriving DecidableEq, Repr

/-- Prüft die Herstellerfiktion nach Art. 17 (Einführer/Händler) und Art. 18 (sonstige Personen). -/
def herstellerfiktionMaschinen (v : VeraenderungsLageMaschinen) : HerstellerfiktionMaschinen :=
  match v.akteur with
  | .einfuehrer | .haendler =>
      if v.unterEigenerMarkeInVerkehr then
        if v.istUnvollstaendigeMaschine then .herstellerUnvollstaendigeMaschineArt11
        else .gesamteMaschineArt10
      else
        match v.konformitaetsrelevanteVeraenderungArt17 with
        | some true =>
            if v.istUnvollstaendigeMaschine then .herstellerUnvollstaendigeMaschineArt11
            else .gesamteMaschineArt10
        | some false => .keineFiktion
        | none => .offen
  | .nichtprofessionellerNutzer =>
      if v.fuerEigengebrauch then
        .keineFiktion
      else if v.istUnvollstaendigeMaschine then
        .keineFiktion
      else
        match istWesentlicheVeraenderungArt3Nr16 v.lageArt3Nr16 with
        | .nein => .keineFiktion
        | .offen => .offen
        | .ja =>
            if v.teilEinerGesamtheitVonMaschinen then
              match v.auswirkungNurAufBetroffeneMaschineInGesamtheit with
              | some true => .nurBetroffeneEinzelmaschineInGesamtheitArt10
              | some false => .gesamteMaschineArt10
              | none => .offen
            else
              .gesamteMaschineArt10
  | .professionellerOderSonstigerDritter =>
      -- Art. 18 gilt auch bei Eigengebrauch (Inbetriebnahme) durch gewerbliche oder professionelle Nutzer!
      -- Art. 18 erfasst jedoch nach seinem Wortlaut nur Maschinen und dazugehörige Produkte,
      -- nicht unvollständige Maschinen.
      if v.istUnvollstaendigeMaschine then
        .keineFiktion
      else
        match istWesentlicheVeraenderungArt3Nr16 v.lageArt3Nr16 with
        | .nein => .keineFiktion
        | .offen => .offen
        | .ja =>
            if v.teilEinerGesamtheitVonMaschinen then
              match v.auswirkungNurAufBetroffeneMaschineInGesamtheit with
              | some true => .nurBetroffeneEinzelmaschineInGesamtheitArt10
              | some false => .gesamteMaschineArt10
              | none => .offen
            else
              .gesamteMaschineArt10

/-! ## 3. Konformitätsvermutung, CE-Kennzeichnung & Konformitätsbewertungsverfahren (Art. 20–25, Anhang VII) -/

/-- Konformitätsbewertungsmodule der Maschinenverordnung (Art. 25, Anhänge VI–X). -/
inductive KonformitaetsModulMaschinen where
  /-- Anhang VI: Interne Fertigungskontrolle (Modul A, Selbstbewertung ohne notifizierte Stelle). -/
  | modulA
  /-- Anhänge VII + VIII: EU-Baumusterprüfung (Modul B) + Konformität auf Grundlage interner
      Fertigungskontrolle (Modul C). -/
  | modulBPlusC
  /-- Anhang IX: Umfassende Qualitätssicherung (Modul H). -/
  | modulH
  /-- Anhang X: Einzelprüfung (Modul G). -/
  | modulG
deriving DecidableEq, Repr

/-- Erfordert das Modul die Einschaltung einer notifizierten Stelle — und damit die Anbringung
    ihrer Kennnummer hinter der CE-Kennzeichnung gemäß Art. 24 Abs. 3? -/
def erfordertNotifizierteStelleUndKennnummer : KonformitaetsModulMaschinen → Bool
  | .modulA => false
  | .modulBPlusC | .modulH | .modulG => true

/-- Art. 25 Abs. 2–4: Ist das gewählte Konformitätsbewertungsmodul für die gegebene effektive
    Anhang-I-Stufe zulässig?
    * `teilA` (Art. 25 Abs. 2): Nur `modulBPlusC`, `modulH`, `modulG` — `modulA` ist **nie**
      zulässig, selbst bei vollständiger Anwendung harmonisierter Normen!
    * `teilB` (Art. 25 Abs. 3): `modulA` zulässig **genau dann**, wenn das Produkt vollständig in
      Übereinstimmung mit einschlägigen harmonisierten Normen oder gemeinsamen Spezifikationen
      konstruiert und gebaut wurde, die *alle* einschlägigen Anhang-III-Anforderungen abdecken;
      ansonsten sind `modulBPlusC`, `modulH` oder `modulG` verpflichtend.
    * `nichtInAnhangI` (Art. 25 Abs. 4): `modulA`. -/
def modulZulaessigArt25
    (stufe : AnhangIEffektiveStufe)
    (vollstaendigNachNormenOderGemeinsamenSpez : Bool)
    (modul : KonformitaetsModulMaschinen) : Bool :=
  match stufe with
  | .teilA =>
      match modul with
      | .modulA => false
      | .modulBPlusC | .modulH | .modulG => true
  | .teilB =>
      match modul with
      | .modulA => vollstaendigNachNormenOderGemeinsamenSpez
      | .modulBPlusC | .modulH | .modulG => true
  | .nichtInAnhangI =>
      match modul with
      | .modulA => true
      | _ => false

/-- Zwingend Drittprüfung durch notifizierte Stelle nach Art. 25 erforderlich (wichtig als
    Eingangsbedingung für Art. 6 Abs. 1 Buchst. b AI Act)? -/
def drittpruefungZwingendArt25
    (stufe : AnhangIEffektiveStufe)
    (vollstaendigNachNormenOderGemeinsamenSpez : Bool) : Bool :=
  match stufe with
  | .teilA => true
  | .teilB => !vollstaendigNachNormenOderGemeinsamenSpez
  | .nichtInAnhangI => false

/-- Voraussetzungen für den Erlass gemeinsamer Spezifikationen durch die Kommission (Art. 20 Abs. 3). -/
structure GemeinsameSpezifikationVoraussetzungenArt20Abs3 where
  /-- Buchst. a: Normungsauftrag nach Art. 10 Abs. 1 VO 1025/2012 wurde erteilt. -/
  normungsauftragErteilt : Bool
  /-- Buchst. a Ziff. i–iii: Antrag abgelehnt, nicht fristgerecht oder nicht auftragsgemäß. -/
  auftragAbgelehntVerzoegertOderMangelhaft : Option Bool
  /-- Buchst. b: Kein Amtsblatt-Verweis veröffentlicht UND auch nicht in angemessener Frist zu erwarten. -/
  keinAmtsblattVerweisUndNichtInAngemessenerFrist : Option Bool
deriving DecidableEq, Repr

/-- Art. 20 Abs. 3: Darf die Kommission Durchführungsrechtsakte zu gemeinsamen Spezifikationen erlassen? -/
def gemeinsameSpezifikationenZulaessigArt20Abs3
    (g : GemeinsameSpezifikationVoraussetzungenArt20Abs3) : Ergebnis :=
  if !g.normungsauftragErteilt then .nein
  else
    ergebnisUnd
      (vonOption g.auftragAbgelehntVerzoegertOderMangelhaft)
      (vonOption g.keinAmtsblattVerweisUndNichtInAngemessenerFrist)

/-- Grundlagen einer Konformitätsvermutung nach Art. 20 Abs. 1, 6, 9 und 10. -/
inductive KonformitaetsVermutungGrundlageArt20 where
  /-- Art. 20 Abs. 1: Im Amtsblatt veröffentlichte harmonisierte Normen (VO 1025/2012). -/
  | harmonisierteNormAmtsblatt
  /-- Art. 20 Abs. 6: Gemeinsame Spezifikationen nach Art. 20 Abs. 3. -/
  | gemeinsameSpezifikationArt20Abs3
  /-- Art. 20 Abs. 9: CSA-Cybersicherheitszertifizierung (VO 2019/881) — deckt nur Anhang III
      1.1.9 und 1.2.1 ab! -/
  | csaCybersicherheitszertifikat
  /-- Art. 20 Abs. 10 (eingefügt durch VO (EU) 2026/1744): Harmonisierte Normen oder gemeinsame
      Spezifikationen nach Art. 40 bzw. Art. 41 AI Act (VO 2024/1689) — Übergangsvermutung für
      Hochrisiko-KI-Systeme bis zum Vorliegen von Maschinen-VO-Normen/Spezifikationen. -/
  | aiActNormOderSpezifikationArt40_41 (maschinenVoKiNormVorhanden : Bool)
deriving DecidableEq, Repr

/-- Reichweite der Konformitätsvermutung nach Art. 20. -/
inductive VermutungsReichweiteArt20 where
  | abgedeckteAnhangIIIAnforderungen
  | nurAnhangIII_1_1_9_und_1_2_1
  | nurHochrisikoKIAnhangIII
  | keineVermutung
deriving DecidableEq, Repr

def konformitaetsvermutungArt20 : KonformitaetsVermutungGrundlageArt20 → VermutungsReichweiteArt20
  | .harmonisierteNormAmtsblatt => .abgedeckteAnhangIIIAnforderungen
  | .gemeinsameSpezifikationArt20Abs3 => .abgedeckteAnhangIIIAnforderungen
  | .csaCybersicherheitszertifikat => .nurAnhangIII_1_1_9_und_1_2_1
  | .aiActNormOderSpezifikationArt40_41 maschinenNormDa =>
      if maschinenNormDa then .keineVermutung else .nurHochrisikoKIAnhangIII

/-- Anhang VII Nr. 6: Höchstgültigkeit einer EU-Baumusterprüfbescheinigung (`5` Jahre). -/
def maxGueltigkeitBaumusterJahre : Nat := 5

/-- Anhang VII Nr. 7.4: Frühester und spätester Antragszeitpunkt vor Ablauf (in Monaten) für eine
    Erneuerung der EU-Baumusterprüfbescheinigung (`6 ≤ monateVorAblauf ≤ 12`). -/
def erneuerungMinMonateVorAblauf : Nat := 6
def erneuerungMaxMonateVorAblauf : Nat := 12

def baumusterGueltigkeitZulaessigAnhangVII (gueltigkeitsJahre : Nat) : Bool :=
  gueltigkeitsJahre ≤ maxGueltigkeitBaumusterJahre

def baumusterErneuerungsantragFristgerechtAnhangVII (monateVorAblauf : Nat) : Bool :=
  erneuerungMinMonateVorAblauf ≤ monateVorAblauf && monateVorAblauf ≤ erneuerungMaxMonateVorAblauf

/-! ## 4. IMERA-Notfallverfahren: Kapitel IVa (Art. 25a–25e, VO (EU) 2024/2748) & Vergleich mit GPSR Kapitel IIa -/

/-- Kumulative Aktivierungsvoraussetzungen des Kapitels IVa (Art. 25a Abs. 1–3). -/
def notfallverfahrenAnwendbarArt25a
    (durchfuehrungsrechtsaktArt28Erlassen : Bool)
    (alsKrisenrelevanteWareEingestuft : Bool)
    (notfallmodusAktiv : Bool) : Bool :=
  durchfuehrungsrechtsaktArt28Erlassen &&
    alsKrisenrelevanteWareEingestuft &&
    notfallmodusAktiv

/-- Territoriale Gültigkeit einer nationalen Notfall-Genehmigung nach Art. 25c Abs. 1–4. -/
inductive NotfallGenehmigungReichweiteArt25c where
  | nurGenehmigenderUndAnerkennendeMS
  | gesamteUnionDurchKommissionsakt
deriving DecidableEq, Repr

def reichweiteNotfallGenehmigungArt25c
    (kommissionsAusdehnungsaktErlassen : Bool) : NotfallGenehmigungReichweiteArt25c :=
  if kommissionsAusdehnungsaktErlassen then .gesamteUnionDurchKommissionsakt
  else .nurGenehmigenderUndAnerkennendeMS

/-- Rechtsstatus eines Produkts unter den IMERA-Sonderregeln (Art. 25a Abs. 3 UAbs. 2,
    Art. 25c Abs. 7, Art. 25d Abs. 5–6):
    * Art. 25c Abs. 7 i. V. m. Art. 25a Abs. 3 UAbs. 2: Bei Notfallgenehmigung ohne notifizierte
      Stelle sind CE-Kennzeichnung verboten und freier Verkehr nach Art. 4 ausgeschlossen — auch
      nach Auslaufen oder Deaktivierung des Notfallmodus (gegenüber der GPSR eine fortwirkende
      Ausschlussklausel; inhaltsgleich auch in VO (EU) 2016/425 Art. 41a Abs. 3 UAbs. 2 i. V. m.
      Art. 41c Abs. 7, Berichtigung ABl. L, 2025/90332).
    * Art. 25d Abs. 5–6: Nach Deaktivierung des Notfallmodus können sich Hersteller für neue
      Produkte nicht mehr auf die Notfall-Normenvermutung berufen (Abs. 5 Satz 2); bereits während
      des Notfallmodus in Verkehr gebrachte oder in Betrieb genommene Produkte gelten hingegen
      weiterhin als konform, sofern kein hinreichender Grund zur Gefahrannahme besteht (Abs. 6). -/
inductive NotfallNormStatusArt25c_25d where
  | notfallGenehmigungOhneCEUndFreienVerkehr
  | vermutungAktivWaehrendNotfall
  | altproduktFortgeltung (konformitaet : Ergebnis)
  | keineNotfallVermutungFuerNeuprodukt
deriving DecidableEq, Repr

/-- Bewertet den Rechtsstatus eines Produkts unter den IMERA-Sonderregeln der Art. 25a Abs. 3
    UAbs. 2, Art. 25c Abs. 7 und Art. 25d Abs. 5–6. -/
def bewerteNotfallProduktStatusArt25c_25d
    (notfallGenehmigungNachArt25cErteilt : Bool)
    (notfallmodusNochAktiv : Bool)
    (waehrendNotfallInVerkehrOderInBetrieb : Bool)
    (hinreichenderGrundFuerGefahr : Option Bool) : NotfallNormStatusArt25c_25d :=
  if notfallGenehmigungNachArt25cErteilt then
    .notfallGenehmigungOhneCEUndFreienVerkehr
  else if notfallmodusNochAktiv then
    .vermutungAktivWaehrendNotfall
  else if waehrendNotfallInVerkehrOderInBetrieb then
    .altproduktFortgeltung (ergebnisNicht (vonOption hinreichenderGrundFuerGefahr))
  else
    .keineNotfallVermutungFuerNeuprodukt

/-! ## 5. Cross-Act-Brücken: AI Act (VO (EU) 2026/1744) & CRA (Anhang III 1.1.9 & 1.2.1) -/

/-- Konformitätsbewertungsarchitektur für KI-gestützte Maschinen nach der Verschiebung der
    VO (EU) 2023/1230 von AI Act Anhang I Abschnitt A in **Anhang I Abschnitt B Nr. 21** durch
    **VO (EU) 2026/1744** (i. V. m. Art. 2 Abs. 2 AI Act und Art. 8 Abs. 3–4 Maschinen-VO). -/
inductive KonformitaetsArchitekturMaschinenAIAct where
  /-- Kein Hochrisiko-KI-System nach Art. 6 Abs. 1 AI Act (z. B. vor `20280802` oder mangels
      zwingender Drittprüfung nach Art. 25 Maschinen-VO). -/
  | nurMaschinenVO
  /-- Hochrisiko-KI-System nach Art. 6 Abs. 1 AI Act i. V. m. Anhang I Abschnitt B Nr. 21:
      Art. 2 Abs. 2 AI Act schließt eine zweite AI-Act-Konformitätsbewertung aus; die materiellen
      KI-Anforderungen werden über Art. 8 Abs. 3–4 in Anhang III integriert — **einheitliche
      sektorale Konformitätsbewertung** nach Art. 25 Maschinen-VO. -/
  | einheitlicheSektoraleBewertungAbschnittB
  /-- Ungeklärt. -/
  | offen
deriving DecidableEq, Repr

/-- Bestimmt die Konformitätsbewertungsarchitektur für ein KI-System in oder als Maschine unter
    direkter Einbindung von `EuLawLean.AIAct.hochrisikoProduktSchiene`.
    Sämtliche fallabhängigen Tatbestandsmerkmale des Art. 6 Abs. 1, 1a, 1b und 1c AI Act werden
    explizit parametrisiert (`selbstProdukt`, `alsSicherheitsbauteilBestimmt`,
    `nurNichtSicherheitsrelevantAbs1a`, `ausfallGefaehrdetGesundheitSicherheitAbs1b`,
    `nurAndereRisikenAbs1c`); fest aus dem Maschinen-VO-Modell abgeleitet sind ausschließlich
    `anhangI := .abschnittB` (VO (EU) 2023/1230 steht nach VO (EU) 2026/1744 in Anhang I
    Abschnitt B Nr. 21 AI Act) und `konformitaetsbewertungDurchDritte := drittpruefungZwingendArt25`. -/
def maschinenAiActKoordination
    (stichtag : DatumZahl)
    (stufe : AnhangIEffektiveStufe)
    (vollstaendigNachNormenOderSpez : Bool)
    (selbstProdukt : Bool)
    (alsSicherheitsbauteilBestimmt : Bool)
    (nurNichtSicherheitsrelevantAbs1a : Bool)
    (ausfallGefaehrdetGesundheitSicherheitAbs1b : Bool)
    (nurAndereRisikenAbs1c : Bool) : KonformitaetsArchitekturMaschinenAIAct :=
  let dritt := drittpruefungZwingendArt25 stufe vollstaendigNachNormenOderSpez
  let aiFall : EuLawLean.AIAct.ProduktHochrisikoFall := {
    anhangI := .abschnittB
    selbstProdukt := selbstProdukt
    alsSicherheitsbauteilBestimmt := alsSicherheitsbauteilBestimmt
    nurNichtSicherheitsrelevantAbs1a := nurNichtSicherheitsrelevantAbs1a
    ausfallGefaehrdetGesundheitSicherheitAbs1b := ausfallGefaehrdetGesundheitSicherheitAbs1b
    konformitaetsbewertungDurchDritte := dritt
    nurAndereRisikenAbs1c := nurAndereRisikenAbs1c
  }
  match EuLawLean.AIAct.hochrisikoProduktSchiene stichtag aiFall with
  | .ja => .einheitlicheSektoraleBewertungAbschnittB
  | .nein => .nurMaschinenVO
  | .offen => .offen

/-- Anhang III 1.2.1 Buchst. f: Speicher- und Zugänglichkeitsfrist in Jahren für das
    Rückverfolgungsprotokoll von Eingriffen und hochgeladenen Sicherheitssoftware-Versionen
    (`5` Jahre nach dem Hochladen). -/
def protokollFristSicherheitssoftwareJahre : Nat := 5

/-- Anhang III 1.2.1 UAbs. 3 Buchst. b: Aufbewahrungsfrist in Jahren für Entscheidungsdaten
    softwaregestützter selbstentwickelnder Sicherheitssysteme (`1` Jahr nach Aufzeichnung). -/
def aufzeichnungFristAutonomeEntscheidungJahre : Nat := 1

def sicherheitssoftwareProtokollErfuellt (jahreZugaenglich : Nat) : Bool :=
  jahreZugaenglich ≥ protokollFristSicherheitssoftwareJahre

def autonomeEntscheidungAufzeichnungErfuellt (jahreGespeichert : Nat) : Bool :=
  jahreGespeichert ≥ aufzeichnungFristAutonomeEntscheidungJahre

/-- Cross-Act-Prüfung (Maschinen-VO Anhang III 1.1.9 & 1.2.1 ↔ CRA Art. 2):
    Da die Maschinenverordnung **nicht** in den Bereichsausnahmen des Art. 2 Abs. 2–4 CRA steht,
    unterliegt eine vernetzte Maschine mit digitalen Elementen **kumulativ** beiden Verordnungen,
    sofern kein delegierter Ausschlussakt der Kommission nach Art. 2 Abs. 5 CRA erlassen wurde. -/
def kumulativeGeltungMaschinenUndCRA
    (maschinenFall : GeltungsSachverhaltMaschinen)
    (craFall : EuLawLean.CRA.GeltungsSachverhalt)
    (lesartFoss : EuLawLean.CRA.LesartFossGeschaeftstaetigkeit) : Ergebnis :=
  ergebnisUnd
    (faelltInAnwendungsbereichArt2 maschinenFall)
    (EuLawLean.CRA.faelltInAnwendungsbereich lesartFoss craFall)

/-! ## 6. Beidseitige Grenztheoreme, Nicht-Leerheits-Zeugen und Cross-Act-Beweise -/

/-! ### 6.1 Fristgrenzen der Wirtschaftsakteure und Anhang VII -/

theorem grenze_zehnJahre_aufbewahrung :
    aufbewahrungZehnJahreErfuellt 9 = false ∧
    aufbewahrungZehnJahreErfuellt 10 = true := ⟨rfl, rfl⟩

/-- Beidseitige Grenze für den kostenlosen Papier-Anspruch bei Kauf nach Art. 10 Abs. 7 UAbs. 3
    (`1` Monat vs. `2` Monate), Trennung laufender Frist (`.offen`) von Verweigerung/Kostenpflicht
    (`.nein`) sowie zwingende Papier-Sicherheitsinfo für Verbraucher (UAbs. 4). -/
theorem grenze_art10_abs7_betriebsanleitung :
    digitaleBetriebsanleitungKonformArt10Abs7
      ⟨true, true, 10, some true, .kostenlosBereitgestellt 1, some true, true⟩ = .ja ∧
    digitaleBetriebsanleitungKonformArt10Abs7
      ⟨true, true, 10, some true, .kostenlosBereitgestellt 2, some true, true⟩ = .nein ∧
    digitaleBetriebsanleitungKonformArt10Abs7
      ⟨true, true, 10, some true, .fristLaeuftNoch, some true, true⟩ = .offen ∧
    digitaleBetriebsanleitungKonformArt10Abs7
      ⟨true, true, 10, some true, .verweigertOderKostenpflichtig, some true, true⟩ = .nein ∧
    digitaleBetriebsanleitungKonformArt10Abs7
      ⟨true, true, 9, some true, .nichtBeiKaufVerlangt, some false, false⟩ = .nein ∧
    digitaleBetriebsanleitungKonformArt10Abs7
      ⟨true, true, 10, some true, .nichtBeiKaufVerlangt, some true, false⟩ = .nein ∧
    digitaleBetriebsanleitungKonformArt10Abs7
      ⟨true, true, 10, some true, .nichtBeiKaufVerlangt, none, false⟩ = .offen :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem art12_bevollmaechtigter_grenzen :
    anBevollmaechtigtenDelegierbarArt12 .konstruktionUndBauAnhangIII = false ∧
    anBevollmaechtigtenDelegierbarArt12 .erstellungTechnischeUnterlagenAnhangIV = false ∧
    anBevollmaechtigtenDelegierbarArt12 .bereithaltungZehnJahre = true :=
  ⟨rfl, rfl, rfl⟩

theorem grenze_anhangVII_baumuster :
    baumusterGueltigkeitZulaessigAnhangVII 5 = true ∧
    baumusterGueltigkeitZulaessigAnhangVII 6 = false ∧
    baumusterErneuerungsantragFristgerechtAnhangVII 5 = false ∧
    baumusterErneuerungsantragFristgerechtAnhangVII 6 = true ∧
    baumusterErneuerungsantragFristgerechtAnhangVII 12 = true ∧
    baumusterErneuerungsantragFristgerechtAnhangVII 13 = false :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-! ### 6.2 Konformitätsbewertung Art. 25 & Vermutung Art. 20 -/

/-- Anhang I Teil A sperrt Modul A zwingend auch bei vollständiger Anwendung harmonisierter Normen;
    Anhang I Teil B öffnet Modul A genau bei vollständiger Normen- oder Spezifikationskonformität;
    Nicht-Anhang-I-Maschinen folgen Modul A (Art. 25 Abs. 2–4). -/
theorem art25_modulmatrix_zeugen :
    modulZulaessigArt25 .teilA true .modulA = false ∧
    modulZulaessigArt25 .teilA true .modulBPlusC = true ∧
    modulZulaessigArt25 .teilB true .modulA = true ∧
    modulZulaessigArt25 .teilB false .modulA = false ∧
    modulZulaessigArt25 .teilB false .modulH = true ∧
    modulZulaessigArt25 .nichtInAnhangI false .modulA = true ∧
    erfordertNotifizierteStelleUndKennnummer .modulA = false ∧
    erfordertNotifizierteStelleUndKennnummer .modulG = true :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem art20_vermutung_zeugen :
    konformitaetsvermutungArt20 .csaCybersicherheitszertifikat = .nurAnhangIII_1_1_9_und_1_2_1 ∧
    konformitaetsvermutungArt20 (.aiActNormOderSpezifikationArt40_41 false) = .nurHochrisikoKIAnhangIII ∧
    konformitaetsvermutungArt20 (.aiActNormOderSpezifikationArt40_41 true) = .keineVermutung :=
  ⟨rfl, rfl, rfl⟩

/-! ### 6.3 Cross-Act-Beweise zur wesentlichen Veränderung (Maschinen-VO ↔ ProdHaftRL ↔ CRA, Kontrast zu GPSR) -/

/-- Beispiel-Lage: Gewerblicher Betrieb nimmt eine wesentliche Veränderung an seiner Maschine
    für den **Eigengebrauch** (Inbetriebnahme ohne anschließende Bereitstellung auf dem Markt) vor. -/
def beispielGewerblicherEigengebrauchUmbau : VeraenderungsLageMaschinen where
  akteur := .professionellerOderSonstigerDritter
  istUnvollstaendigeMaschine := false
  unterEigenerMarkeInVerkehr := false
  konformitaetsrelevanteVeraenderungArt17 := some true
  lageArt3Nr16 := ⟨true, true, some false, some true, some true, some false⟩
  fuerEigengebrauch := true
  teilEinerGesamtheitVonMaschinen := false
  auswirkungNurAufBetroffeneMaschineInGesamtheit := none

/-- Beispiel-Lage: Nichtprofessioneller Nutzer (Verbraucher) nimmt eine wesentliche Veränderung an
    seiner eigenen Maschine für den **Eigengebrauch** vor. -/
def beispielVerbraucherEigengebrauchUmbau : VeraenderungsLageMaschinen :=
  { beispielGewerblicherEigengebrauchUmbau with akteur := .nichtprofessionellerNutzer }

/-- **Cross-Act-Theorem 1 (Gewerblicher Eigengebrauch ohne Marktbereitstellung):**
    Verändert ein Unternehmen eine Maschine wesentlich für den **Eigengebrauch** (Inbetriebnahme,
    kein Inverkehrbringen/Bereitstellen auf dem Markt):
    * **Maschinen-VO Art. 18**: volle Herstellerpflichten nach Art. 10 (`.gesamteMaschineArt10`),
    * **ProdHaftRL Art. 8 Abs. 2**: zivilrechtliche Herstellerhaftung (`.ja`, da Inbetriebnahme erfasst),
    * **CRA Art. 22 (sonstiger Dritter)**: **keine** Herstellerfiktion (`.keineFiktion`, mangels Marktbereitstellung),
    * **GPSR Art. 13 (Kontrast für nicht harmonisierte Produkte)**: Für Maschinen als harmonisierte
      Produkte gilt GPSR Art. 13 (Kapitel III Abschnitt 1) bereits wegen Art. 2 Abs. 1 UAbs. 3
      Buchst. b GPSR überhaupt nicht (vgl. `cross_act_maschinen_und_gpsr_sicherheitsnetz` in
      `MarktueberwachungUndSanktionen`); der GPSR-Konjunkt zeigt die allgemeine Regel für nicht
      harmonisierte Produkte, bei denen GPSR Art. 13 mangels Marktbereitstellung ebenfalls
      `.keineFiktion` ergibt. -/
theorem vierfach_cross_act_gewerblicher_eigengebrauch :
    herstellerfiktionMaschinen beispielGewerblicherEigengebrauchUmbau =
      .gesamteMaschineArt10 ∧
    EuLawLean.Produkthaftung.akteurHaftbarArt8 .wesentlichVeraendernder
      { herstellerSitzInEU := true
        komponenteUnterKontrolleUndUrsache := false
        komponenteSelbstProduktAusserhalbKontrolle := false
        aenderungWesentlich := some true
        aenderungAusserhalbHerstellerkontrolle := true
        nachAenderungBereitgestelltOderInBetrieb := true
        importeurVorhanden := false
        importeurSitzInEU := false
        bevollmaechtigterInEUVorhanden := false
        fulfilmentBeteiligt := false
        lieferantBeteiligt := false
        abs1AkteurInEUErmittelbar := true
        aufforderungDurchGeschaedigten := false
        benennung := .keineBenennung
        plattformB2CFernabsatz := false
        plattformIstSelbstWirtschaftsakteur := false
        art6Abs3DSAErfuellt := some false } = .ja ∧
    EuLawLean.GPSR.herstellerfiktionArt13
      { nichtUrspruenglicherHersteller := true
        unterEigenerMarkeInVerkehr := false
        aenderungVorgenommen := true
        auswirkungAufSicherheit := some true
        nichtInUrspruenglicherRisikobewertung := some true
        gefahrGeaendertNeuOderRisikoErhoeht := some true
        durchVerbraucherFuerEigenbedarf := false
        danachAufMarktBereitgestellt := false
        auswirkungAufGesamtesProdukt := some true } = .keineFiktion ∧
    EuLawLean.CRA.herstellerfiktion .systematischMitBereitstellung .sonstigerDritter
      false true false true = .keineFiktion :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- **Cross-Act-Theorem 2 (Strukturvergleich Verbraucher-Eigengebrauchsschutz):**
    **Maschinen-VO Art. 18 Abs. 3** stellt nichtprofessionelle Nutzer bei wesentlichen Änderungen
    für den Eigengebrauch von der Herstellerfiktion frei; spiegelbildlich sieht **GPSR Art. 13
    Abs. 3 Buchst. c** dieselbe Freistellung für nicht harmonisierte Verbraucherprodukte vor
    (während GPSR Kapitel III Abschnitt 1 bei Maschinen als harmonisierten Produkten bereits nach
    Art. 2 Abs. 1 UAbs. 3 Buchst. b GPSR unanwendbar ist). -/
theorem cross_act_verbraucher_eigengebrauch_privileg :
    herstellerfiktionMaschinen beispielVerbraucherEigengebrauchUmbau =
      .keineFiktion ∧
    EuLawLean.GPSR.herstellerfiktionArt13
      { nichtUrspruenglicherHersteller := true
        unterEigenerMarkeInVerkehr := false
        aenderungVorgenommen := true
        auswirkungAufSicherheit := some true
        nichtInUrspruenglicherRisikobewertung := some true
        gefahrGeaendertNeuOderRisikoErhoeht := some true
        durchVerbraucherFuerEigenbedarf := true
        danachAufMarktBereitgestellt := true
        auswirkungAufGesamtesProdukt := some true } = .keineFiktion :=
  ⟨rfl, rfl⟩

/-- **Schwellenasymmetrie Art. 17 vs. Art. 18**: Eine Veränderung unterhalb von Art. 3 Nr. 16
    (keine Steuerungsanpassung oder Stabilitätsmaßnahme erforderlich), die sich aber auf die
    Konformität auswirken kann, macht einen **Einführer oder Händler** nach Art. 17 zum Hersteller,
    einen **sonstigen Dritten** nach Art. 18 hingegen nicht. -/
theorem art17_vs_art18_schwellenasymmetrie :
    let unterhalbArt3Nr16 : WesentlicheVeraenderungLageArt3Nr16 :=
      ⟨true, true, some false, some true, some false, some false⟩
    herstellerfiktionMaschinen
      ⟨.haendler, false, false, some true, unterhalbArt3Nr16, false, false, none⟩ =
      .gesamteMaschineArt10 ∧
    herstellerfiktionMaschinen
      ⟨.professionellerOderSonstigerDritter, false, false, some true, unterhalbArt3Nr16, false, false, none⟩ =
      .keineFiktion :=
  ⟨rfl, rfl⟩

/-- **Umfang der Herstellerfiktion nach Art. 18 Abs. 1–2**: Bei einer isolierten Einzelmaschine
    gelten die vollen Herstellerpflichten nach Art. 10 für die gesamte Maschine; innerhalb einer
    *Gesamtheit von Maschinen* ermöglicht Art. 18 Abs. 1 die Begrenzung auf die betroffene
    Einzelmaschine, sofern die Risikobeurteilung eine isolierte Auswirkung belegt (sonst volle
    Pflichten bzw. `.offen`). -/
theorem art18_einzelmaschine_und_gesamtheit :
    herstellerfiktionMaschinen beispielGewerblicherEigengebrauchUmbau =
      .gesamteMaschineArt10 ∧
    herstellerfiktionMaschinen
      { beispielGewerblicherEigengebrauchUmbau with
          teilEinerGesamtheitVonMaschinen := true
          auswirkungNurAufBetroffeneMaschineInGesamtheit := some true } =
      .nurBetroffeneEinzelmaschineInGesamtheitArt10 ∧
    herstellerfiktionMaschinen
      { beispielGewerblicherEigengebrauchUmbau with
          teilEinerGesamtheitVonMaschinen := true
          auswirkungNurAufBetroffeneMaschineInGesamtheit := some false } =
      .gesamteMaschineArt10 ∧
    herstellerfiktionMaschinen
      { beispielGewerblicherEigengebrauchUmbau with
          teilEinerGesamtheitVonMaschinen := true
          auswirkungNurAufBetroffeneMaschineInGesamtheit := none } =
      .offen :=
  ⟨rfl, rfl, rfl, rfl⟩

/-! ### 6.4 IMERA-Notfallverfahren (Art. 25a–25e) & Vergleich mit GPSR Kapitel IIa -/

/-- Strukturelle Gleichheit der dreistufigen IMERA-Aktivierung in Maschinen-VO Art. 25a Abs. 1–3
    und GPSR Art. 8a Abs. 1–3. Gegenüber der GPSR enthält die Maschinen-VO in Art. 25a Abs. 3
    UAbs. 2 i. V. m. Art. 25c Abs. 7 eine über das Notfallende fortwirkende Ausschlussklausel
    (CE-Verbot und Art.-4-Ausschluss); dies ist kein Alleinstellungsmerkmal im gesamten Unionsrecht
    (vgl. inhaltsgleich VO (EU) 2016/425 Art. 41a Abs. 3 UAbs. 2 i. V. m. Art. 41c Abs. 7,
    Berichtigung ABl. L, 2025/90332). -/
example (a b c : Bool) :
    notfallverfahrenAnwendbarArt25a a b c =
      EuLawLean.GPSR.notfallverfahrenAnwendbarArt8a a b c := rfl

theorem art25c_abs7_ueberlebt_notfallende_und_art25d_trennt_alt_neu :
    bewerteNotfallProduktStatusArt25c_25d true false true (some false) =
      .notfallGenehmigungOhneCEUndFreienVerkehr ∧
    bewerteNotfallProduktStatusArt25c_25d false true false none =
      .vermutungAktivWaehrendNotfall ∧
    bewerteNotfallProduktStatusArt25c_25d false false false none =
      .keineNotfallVermutungFuerNeuprodukt ∧
    bewerteNotfallProduktStatusArt25c_25d false false true (some false) =
      .altproduktFortgeltung .ja ∧
    bewerteNotfallProduktStatusArt25c_25d false false true (some true) =
      .altproduktFortgeltung .nein ∧
    bewerteNotfallProduktStatusArt25c_25d false false true none =
      .altproduktFortgeltung .offen :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-! ### 6.5 Cross-Act-Beweise zu AI Act (VO (EU) 2026/1744) & CRA (Anhang III 1.1.9 & 1.2.1) -/

/-- **Cross-Act-Theorem Maschinen-VO ↔ AI Act (Post-Omnibus VO (EU) 2026/1744):**
    Ein selbstentwickelndes ML-Sicherheitsbauteil (Anhang I Teil A Nr. 5: `selbstProdukt = false`,
    `alsSicherheitsbauteilBestimmt = true`, `nurNichtSicherheitsrelevantAbs1a = false`,
    `ausfallGefaehrdetGesundheitSicherheitAbs1b = true`, `nurAndereRisikenAbs1c = false`)
    unterliegt ab dem `20. Januar 2027` bereits der zwingenden Drittprüfung nach Art. 25 Abs. 2
    Maschinen-VO, während die Hochrisiko-Einstufung nach Art. 6 Abs. 1 AI Act i. V. m. Anhang I
    Abschnitt B Nr. 21 erst ab dem **`2. August 2028`** (`20280801` vs. `20280802`) greift — und
    dann dank der Verschiebung in Abschnitt B (Art. 2 Abs. 2 AI Act) in **eine einzige sektorale
    Konformitätsbewertung** nach Art. 25 Maschinen-VO mündet. Betrifft die Drittprüfung allein
    andere Risiken als Gesundheit/Sicherheit (`nurAndereRisikenAbs1c = true`) oder ist keine
    Drittprüfung erforderlich (Nicht-Anhang-I), greift Art. 6 Abs. 1 AI Act auch ab `20280802`
    nicht. -/
theorem cross_act_maschinen_aiAct_omnibus_grenze :
    drittpruefungZwingendArt25 .teilA true = true ∧
    maschinenAiActKoordination 20270120 .teilA true false true false true false = .nurMaschinenVO ∧
    maschinenAiActKoordination 20280801 .teilA true false true false true false = .nurMaschinenVO ∧
    maschinenAiActKoordination 20280802 .teilA true false true false true false =
      .einheitlicheSektoraleBewertungAbschnittB ∧
    -- Art. 6 Abs. 1c AI Act: Drittprüfung nur wegen anderer Risiken als Gesundheit/Sicherheit
    maschinenAiActKoordination 20280802 .teilA true false true false true true = .nurMaschinenVO ∧
    -- Nicht-Anhang-I-Maschine ohne zwingende Drittprüfung löst Art. 6 Abs. 1 AI Act auch ab 2028 nicht aus!
    maschinenAiActKoordination 20280802 .nichtInAnhangI false false true false true false = .nurMaschinenVO :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Beidseitige Protokoll- und Aufzeichnungsfristen in Anhang III 1.2.1** (`4` vs. `5` Jahre für
    Sicherheitssoftware-Rückverfolgungsprotokolle; `0` vs. `1` Jahr für autonome Entscheidungen). -/
theorem grenzen_anhangIII_1_2_1_protokollfristen :
    sicherheitssoftwareProtokollErfuellt 4 = false ∧
    sicherheitssoftwareProtokollErfuellt 5 = true ∧
    autonomeEntscheidungAufzeichnungErfuellt 0 = false ∧
    autonomeEntscheidungAufzeichnungErfuellt 1 = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- **Cross-Act-Theorem Maschinen-VO ↔ CRA (Kumulative Doppelgeltung für vernetzte Maschinen):**
    Eine vernetzte Industriemaschine mit eingebetteter Steuerungssoftware fällt kumulativ sowohl in
    die Maschinenverordnung (einschl. Anhang III 1.1.9 & 1.2.1) als auch in den Cyber Resilience Act
    (`EuLawLean.CRA.faelltInAnwendungsbereich = .ja`), da Maschinen in Art. 2 Abs. 2–4 CRA nicht
    ausgenommen sind. -/
theorem cross_act_maschinen_und_cra_kumulativ :
    kumulativeGeltungMaschinenUndCRA
      ⟨.maschine .angetriebeneGesamtheit, some true, .keiner, some false⟩
      ⟨.hardwareOderSoftwareProdukt, some true, true, .keineFossGeschaeftlich, .keine⟩
      .erwg18Monetarisierung = .ja := rfl

end EuLawLean.Maschinen
