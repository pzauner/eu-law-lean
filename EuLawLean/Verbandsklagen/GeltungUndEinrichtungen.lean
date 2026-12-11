import EuLawLean.Grundlagen.Quelle
import EuLawLean.Grundlagen.Ergebnis
import EuLawLean.P2B.BeschwerdeMediationDurchsetzung

/-!
# Verbandsklagen-Richtlinie: Geltungsbereich, Anhang I, Begriffe und qualifizierte Einrichtungen (Art. 1–6 und Anhang I RL (EU) 2020/1828)

Fassung: Konsolidierte Fassung vom 2. 8. 2026 (`02020L1828-20260802`, einschließlich der
Änderungen durch DMA-VO (EU) 2022/1925, DSA-VO (EU) 2022/2065, Produktsicherheits-VO (EU)
2023/988, Data Act VO (EU) 2023/2854, Ökodesign-VO (EU) 2024/1781, Recht-auf-Reparatur-RL (EU)
2024/1799 und KI-VO / AI Act VO (EU) 2024/1689 sowie der Berichtigungen L 90493/2024, L 90790/2024
und L 90789/2024) der Richtlinie (EU) 2020/1828 des Europäischen Parlaments und des Rates vom
25. November 2020 über Verbandsklagen zum Schutz der Kollektivinteressen der Verbraucher und zur
Aufhebung der Richtlinie 2009/22/EG; ergänzend Erstfassung ABl. L 409 vom 4. 12. 2020, S. 1
(`32020L1828`) ausschließlich für Erwägungsgründe (ErwG 10, 14, 15, 21, 22, 23, 25, 26, 28, 29,
30, 32).

Quellen- und Geltungshinweise (streng anhand `02020L1828-20260802`):
* **Konsolidierungsstichtag 2. 8. 2026:** Die konsolidierte Fassung `02020L1828-20260802` umfasst
  die 2026 wirksam gewordenen Nachträge zu Anhang I, insbesondere die Aufnahme der
  KI-Verordnung / AI Act (EU) 2024/1689 (Anhang I zweite Nr. (68), anwendbar ab 27. 7. 2026 gemäß
  Art. 110 i. V. m. Art. 113 Buchst. d VO (EU) 2024/1689 i. d. F. VO (EU) 2026/1744,
  `02024R1689-20260727`) und der Recht-auf-Reparatur-RL (EU) 2024/1799 (Anhang I Nr. (70),
  anwendbar ab 31. 7. 2026).
* **Doppelnummerierung und Serienkollision ab Nr. `(68)` in Anhang I:** Die Nummernkollision
  geht nicht allein auf Art. 110 VO (EU) 2024/1689 (AI Act) zurück, sondern auf fünf
  aufeinanderfolgende Änderungsrechtsakte, die jeweils am Ende von Anhang I anfügten:
  - DSA Art. 90 (`32022R2065`): `(68)`
  - Data Act Art. 48 (`02023R2854-20231222` / `32023R2854`): `68.`
  - AI Act Art. 110 (`02024R1689-20260727`): `68.`
  - Recht-auf-Reparatur-RL Art. 17 (`32024L1799`): `69.`
  - Cyber Resilience Act Art. 67: Erstfassung `(69)` (`32024R2847`), berichtigt auf `(72)` in
    `02024R2847-20241120` (Geltungsbeginn 11. 12. 2027 gemäß Art. 71 Abs. 2 CRA).
  Die Konsolidierung des Amts für Veröffentlichungen (`02020L1828-20260802`) wies dem Data Act
  die Nr. `(69)` und der Recht-auf-Reparatur-RL die Nr. `(70)` zu, beließ jedoch sowohl den DSA
  als auch den AI Act unter der Nr. `(68)`.
* **Deutschsprachige Sprachabweichung (`S`) in Art. 2 Abs. 2:** Die deutsche Fassung des Art. 2
  Abs. 2 weicht doppelt von den übrigen Sprachfassungen ab: Sie spricht erstens von „Verstöße
  gemäß Artikel 1“ statt „Absatz 1“ (EN: „infringements referred to in paragraph 1“; FR:
  „infractions visées au paragraphe 1“; alle übrigen Artikel der deutschen Fassung verweisen
  zutreffend auf „Artikel 2 Absatz 1“) und verengt zweitens auf „die in Anhang I in Bezug
  genommenen Vorschriften des Unionsrechts oder des nationalen Rechts“, während EN („rules under
  Union or national law“) und FR („règles du droit de l’Union ou du droit national“) sämtliche
  unions- und mitgliedstaatlichen vertraglichen und außervertraglichen Abhilfen unberührt lassen.
* **Aufgehobene Vorgängerakte in Anhang I, gesetzliche Umleitungsnormen & Stichtagsstaffelung:**
  Anhang I listet in der konsolidierten Fassung `02020L1828-20260802` weiterhin mehrere bereits
  aufgehobene oder zeitversetzt auslaufende Rechtsakte, weshalb `anhangIStatusFormalisiert`
  zeitlich nach `(stichtag : DatumZahl)` parametrisiert ist:
  - Nr. `(18)` VO (EG) Nr. 1371/2007 aufgehoben zum 7. 6. 2023 mit Umleitung auf VO (EU) 2021/782
    nach **Art. 40 UAbs. 2 VO (EU) 2021/782** (Art. 39 betrifft die Berichterstattung);
  - Nr. `(11)` RL 2002/65/EG aufgehoben zum 19. 6. 2026 durch RL (EU) 2023/2673 mit Umleitung auf
    RL 2011/83/EU; Nr. `(5)` RL 1999/44/EG steht neben Nr. `(66)` RL (EU) 2019/771;
  - AI Act (VO (EU) 2024/1689) steht gemäß Art. 110 i. V. m. Art. 113 Buchst. d (i. d. F. VO (EU)
    2026/1744, `02024R1689-20260727`) bereits ab **27. 7. 2026** (`20260727`) in Anhang I (zweite
    Nr. `(68)`; die amtliche Konsolidierung `02020L1828-20260802` trägt das Konsolidierungsdatum
    `2. 8. 2026`), während die Hochrisiko-Pflichten des Kapitels III Abschnitte 1–3 gemäß Art. 113
    Buchst. c erst ab **2. 12. 2027** (Anhang III) bzw. **2. 8. 2028** (Art. 6 Abs. 1 / Anhang I)
    gelten;
  - Nr. `(19)` RL 2008/48/EG aufgehoben zum **20. 11. 2026** (`20261120`) mit Umleitung auf CCD2
    RL (EU) 2023/2225 nach **Art. 47 UAbs. 4 RL (EU) 2023/2225** (Altverträge bleiben gemäß
    Art. 47 UAbs. 2 unter RL 2008/48/EG);
  - Nr. `(1)` RL 85/374/EWG aufgehoben zum **9. 12. 2026** (`20261209`) mit Umleitung auf PLD
    RL (EU) 2024/2853 nach **Art. 21 RL (EU) 2024/2853** (vor dem 9. 12. 2026 in Verkehr gebrachte
    oder in Betrieb genommene Produkte bleiben unter Nr. `(1)` RL 85/374/EWG);
  - Cyber Resilience Act VO (EU) 2024/2847 tritt gemäß Art. 65, Art. 67 und Art. 71 Abs. 2 CRA ab
    **11. 12. 2027** (`20271211`) als Nr. `(72)` in Anhang I ein;
  - Nr. `(44)` VO (EU) Nr. 524/2013 (ODR-VO, materiell zum 20. 7. 2025 durch VO (EU) 2024/3228
    aufgehoben) wird erst mit Wirkung ab **20. 9. 2028** (`20280920`) durch Art. 4 i. V. m. Art. 5
    Abs. 1 UAbs. 2 RL (EU) 2025/2647 aus Anhang I gestrichen.
* **Brücke zu bereits formalisierten Rechtsakten in `eu-law-lean` (zeitlich parametrisiert):**
  - **In Anhang I direkt oder zeitgestaffelt über Umleitungsnorm / Nachtrag erfasst:**
    Produkthaftung (`(1)` RL 85/374/EWG -> RL (EU) 2024/2853 via Art. 21 ab `20261209`), Klausel-RL
    (`(2)` RL 93/13/EWG), E-Commerce-RL (`(6)` RL 2000/31/EG: nur Art. 5–7 und Art. 10–11),
    Produktsicherheits-VO / GPSR (`(8)` VO (EU) 2023/988 ab `20241213` nach Art. 49 und Art. 52;
    zuvor RL 2001/95/EG), ePrivacy-RL (`(10)` RL 2002/58/EG: nur Art. 4–8 und Art. 13),
    Fluggastrechte (`(13)` VO (EG) Nr. 261/2004), UGP-RL (`(14)` RL 2005/29/EG), Bahnfahrgastrechte
    (`(18)` VO (EG) Nr. 1371/2007 -> VO (EU) 2021/782 via **Art. 40 UAbs. 2** ab `20230607`),
    Verbraucherkredit (`(19)` RL 2008/48/EG -> CCD2 RL (EU) 2023/2225 via Art. 47 UAbs. 4 ab
    `20261120`), Schifffahrgastrechte (`(35)` VO (EU) Nr. 1177/2010), Verbraucherrechte (`(37)` RL
    2011/83/EU, inkl. Fernabsatz von Finanzdienstleistungen via Art. 3 RL (EU) 2023/2673 für
    Nr. `(11)`), Busfahrgastrechte (`(38)` VO (EU) Nr. 181/2011), SEPA-VO (`(41)` VO (EU) Nr.
    260/2012), ODR-VO als zeitlich auslaufender Referenzakt (`(44)` VO (EU) Nr. 524/2013 bis
    `20280919`, gestrichen ab `20280920`), Pauschalreise (`(53)` RL (EU) 2015/2302), PSD2 (`(54)`
    RL (EU) 2015/2366), DSGVO (`(56)` VO (EU) 2016/679), Geoblocking (`(63)` VO (EU) 2018/302: nur
    Art. 3–5 für Verbraucher, ohne Art. 6 und ohne B2B-Kunden), Digitale Inhalte (`(65)` RL (EU)
    2019/770), Warenkauf (`(66)` RL (EU) 2019/771), DMA (`(67)` VO (EU) 2022/1925 ab `20230502`),
    DSA (`(68)` VO (EU) 2022/2065 ab `20240217`), Data Act (`(69)` VO (EU) 2023/2854 ab `20250912`),
    AI Act / KI-VO (zweite `(68)` VO (EU) 2024/1689 ab `20260727`), Recht auf Reparatur (`(70)` RL
    (EU) 2024/1799 ab `20260731`) sowie CRA (`(72)` VO (EU) 2024/2847 ab `20271211`).
  - **Über Art. 2 Abs. 3 & ErwG 21 ausdrücklich unberührt (EU-IPR):** Brüssel-Ia-VO (EU) Nr.
    1215/2012 (mit Grenze nach ErwG 22 für Verwaltungsbehörden), Rom-I-VO (EG) Nr. 593/2008,
    Rom-II-VO (EG) Nr. 864/2007.
  - **Nicht in Anhang I:** eIDAS-VO (EU) Nr. 910/2014, Umweltinfo-RL 2003/4/EG, DORA VO (EU)
    2022/2554, PPWR VO (EU) 2025/40, Data Governance Act VO (EU) 2022/868 (DGA), P2B-VO (EU)
    2019/1150 (B2B-Verordnung mit eigenständiger Verbandsklage in Art. 14 P2B-VO; Cross-Act-Brücke
    über `EuLawLean.P2B.BeschwerdeMediationDurchsetzung` zu Art. 4 Abs. 3, Art. 5 Abs. 4 und
    Art. 6 Abs. 3 RL (EU) 2020/1828), NIS-2-RL (EU) 2022/2555, Barrierefreiheits-RL / EAA (EU)
    2019/882, DSM-Urheberrechts-RL (EU) 2019/790, MiCA VO (EU) 2023/1114, Maschinen-VO (EU)
    2023/1230 und Geschäftsgeheimnis-RL (EU) 2016/943 (sowie DMA bis `20230501`, DSA bis `20240216`,
    GPSR bis `20241212`, Data Act bis `20250911`, CRA bis `20271210` und ODR-VO ab `20280920`,
    jeweils vorbehaltlich nationaler Ausdehnung nach ErwG 18).

Modelliert:
* **Art. 1 Abs. 2–3:** Mindeststandard (mindestens ein Verbandsklageverfahren für sowohl
  Unterlassungs- als auch Abhilfeentscheidungen), Verschlechterungsverbot (Abs. 2 Satz 3) und
  freie Wahl der Verfahrensmittel durch qualifizierte Einrichtungen (Abs. 3). (Art. 1 Abs. 1 ist
  als Zweckbestimmung wörtlich zitiert.)
* **Art. 2 Abs. 1, Abs. 3 & Anhang I:** Sachlicher Anwendungsbereich (Verstoß durch Unternehmer
  gegen Anhang-I-Rechtsakte einschl. nationaler Umsetzung, Beeinträchtigung oder drohende
  Beeinträchtigung der Kollektivinteressen der Verbraucher, innerstaatlich und grenzüberschreitend,
  einschließlich bereits vor Klageerhebung oder vor Verfahrensabschluss eingestellter Verstöße),
  Brüssel-Ia-Anwendbarkeit nach Forum (Abs. 3, ErwG 21–22) sowie zeitlich nach `DatumZahl`
  parametrisierte Abbildung der in `eu-law-lean` formalisierten Rechtsakte (inkl. ODR-VO Nr. `(44)`
  und Änderungsbefehls-Kollisionen) gegen Anhang I. (Art. 2 Abs. 2 ist mit Hinweis auf die
  deutschsprachige Sprachabweichung `S` wörtlich zitiert.)
* **Art. 3 Nr. 1–2, 6–7, 10:** Begriffsbestimmungen für Verbraucher (Nr. 1), Unternehmer
  unabhängig von privater oder öffentlicher Natur (Nr. 2), Abgrenzung innerstaatliche vs.
  grenzüberschreitende Verbandsklage allein anhand des Verhältnisses von Benennungsmitgliedstaat
  und Klagemitgliedstaat (Nr. 6–7, ErwG 23) sowie nicht abschließender Katalog der Abhilfeformen
  (Nr. 10, mit `.sonstigeNachUnionsOderNationalemRecht` wegen EN „such as“ / FR „tels que“).
  (Art. 3 Nr. 3–5, 8–9 sind wörtlich zitiert.)
* **Art. 4 Abs. 3–7:** Qualifizierte Einrichtungen — zwingende sechs kumulative Kriterien des
  Art. 4 Abs. 3 Buchst. a–f für grenzüberschreitende Verbandsklagen (mit exakter
  12-Monats-Vorbestandsschwelle in Buchst. a, Gemeinnützigkeit in Buchst. c, Insolvenzfreiheit in
  Buchst. d, Unabhängigkeit und Konfliktvermeidungsverfahren in Buchst. e, Website-Transparenz in
  Buchst. f), mitgliedstaatliche Kriterien für innerstaatliche Einrichtungen (Abs. 4–5),
  Ad-hoc-Benennung ausschließlich für eine bestimmte innerstaatliche Verbandsklage (Abs. 6,
  ErwG 28) sowie öffentliche Stellen „ungeachtet der Absätze 3 und 4“ einschl. Fortgeltung nach
  RL 2009/22/EG (Abs. 7). (Art. 4 Abs. 1–2 sind wörtlich zitiert.)
* **Art. 5 Abs. 1, 3 und 4 Satz 3:** Mitteilung des Verzeichnisses bis 26. 12. 2023 (Abs. 1),
  tagesgenaue periodische Überprüfungsfrist von mindestens fünf Kalenderjahren (Abs. 3) mit
  zwingendem Statusverlust bei Wegfall auch nur eines Kriteriums aus Art. 4 Abs. 3 sowie
  Geltendmachung begründeter Bedenken durch den beklagten Unternehmer im Verfahren (Abs. 4 Satz 3).
  (Art. 5 Abs. 4 Satz 1–2 ist wörtlich zitiert; Art. 5 Abs. 2 und Abs. 5 sind nicht separat
  modelliert.)
* **Art. 6 Abs. 1–3:** Grenzüberschreitende Klagebefugnis vorab benannter Einrichtungen (Abs. 1),
  gemeinsame Klage mehrerer Einrichtungen aus verschiedenen Mitgliedstaaten (Abs. 2) sowie
  gegenseitige Anerkennung über das Verzeichnis nach Art. 5 Abs. 1 unbeschadet des gerichtlichen
  oder behördlichen Prüfungsrechts zum Satzungszweck im konkreten Fall (Abs. 3).

Lesarten:
* `LesartArt5Abs4VsArt6Abs3`: Genuin offene Auslegungsfrage zum Spannungsverhältnis zwischen
  Art. 6 Abs. 3 (Bindung an das Kommissionsverzeichnis, ausdrückliches Prüfungsrecht des
  angerufenen Gerichts/der Behörde nur zum Satzungszweck) und Art. 5 Abs. 4 Satz 3 (Möglichkeit des
  beklagten Unternehmers, beim angerufenen Gericht begründete Bedenken gegen die Einhaltung der
  übrigen Art.-4-Abs.-3-Kriterien geltend zu machen): `.nurWeiterleitungAnBenennungsstaat` vs.
  `.eigenesPruefungsUndAussetzungsrechtDesGerichts`.
* `LesartOeffentlicheStelleArt5Abs3`: Zur Anwendung der 5-Jahres-Überprüfung an Art. 4 Abs. 3
  (Art. 5 Abs. 3) auf öffentliche Stellen, die „ungeachtet der Absätze 3 und 4“ nach Art. 4
  Abs. 7 benannt wurden: `.freigestelltVonArt4Abs3Kriterien` vs. `.wortlautBindungAuchAnArt5Abs3`.

Nicht modelliert:
* Vollständige Einzelauslistung aller 71 Einträge des Anhangs I jenseits der 2026er Nachträge und
  der Bezüge zu den bereits im Projekt formalisierten EU-Rechtsakten.
* Spezifische nationale Gründungs-, Gesellschafts- oder Verwaltungsverfahrensvorschriften der
  einzelnen Mitgliedstaaten (Art. 4 Abs. 4, ErwG 12).
* Unterlassungs- und Abhilfemaßnahmen (Art. 7–9) sowie Finanzierung, Vergleich, Kosten,
  Verjährung und Übergangsrecht (Art. 10–12, 16, 20–24): diese folgen in
  `EuLawLean.Verbandsklagen.UnterlassungUndAbhilfe` und
  `EuLawLean.Verbandsklagen.FinanzierungVerjaehrungVergleich`.
-/

namespace EuLawLean.Verbandsklagen

open EuLawLean

/-- Richtlinie (EU) 2020/1828 über Verbandsklagen zum Schutz der Kollektivinteressen der
    Verbraucher in der konsolidierten Fassung vom 2. 8. 2026. -/
def verbandsklagenRL : Rechtsakt where
  celex := "02020L1828-20260802"
  kurz := "Verbandsklagen-RL"
  titel := "Richtlinie (EU) 2020/1828 über Verbandsklagen zum Schutz der Kollektivinteressen der Verbraucher"
  fassung := "Konsolidierte Fassung vom 2. 8. 2026 inkl. DMA, DSA, GPSR, Data Act, ESPR, Recht auf Reparatur und KI-VO; Erwägungsgründe aus Erstfassung 32020L1828"

/-! ## Wörtliche Zitate (`02020L1828-20260802`, Erwägungsgründe aus `32020L1828`) -/

def art1_1 : Zitat := zitat "02020L1828-20260802" "Art. 1 Abs. 1"
  "Diese Richtlinie enthält Vorschriften zur Sicherstellung des Bestehens eines Verfahrens für \
  Verbandsklagen zum Schutz der Kollektivinteressen der Verbraucher in allen Mitgliedstaaten bei \
  gleichzeitiger Festlegung angemessener Schutzmaßnahmen zur Verhinderung von Klagemissbrauch. \
  Zweck dieser Richtlinie ist es, durch Angleichung bestimmter Aspekte der Rechts- und \
  Verwaltungsvorschriften der Mitgliedstaaten mit Bezug auf Verbandsklagen ein hohes \
  Verbraucherschutzniveau zu erreichen und damit zum ordnungsgemäßen Funktionieren des \
  Binnenmarkts beizutragen. Hierzu soll diese Richtlinie auch den Zugang der Verbraucher zur \
  Justiz verbessern."

def art1_2 : Zitat := zitat "02020L1828-20260802" "Art. 1 Abs. 2"
  "Diese Richtlinie hindert die Mitgliedstaaten nicht daran, auf nationaler Ebene \
  verfahrensrechtliche Mittel zum Schutz der Kollektivinteressen der Verbraucher zu erlassen oder \
  beizubehalten. Die Mitgliedstaaten stellen jedoch sicher, dass mindestens ein Verfahren zur \
  Erhebung von Verbandsklagen, das es qualifizierten Einrichtungen ermöglicht, Verbandsklagen zur \
  Erwirkung sowohl von Unterlassungsentscheidungen als auch von Abhilfeentscheidungen zu erheben, \
  den Anforderungen dieser Richtlinie entspricht. Die Umsetzung dieser Richtlinie darf nicht als \
  Rechtfertigung dafür dienen, das Verbraucherschutzniveau in den Bereichen zu senken, die von \
  den in Anhang I aufgeführten Rechtsakten abgedeckt werden."

def art1_3 : Zitat := zitat "02020L1828-20260802" "Art. 1 Abs. 3"
  "Die qualifizierten Einrichtungen können die ihnen zum Schutz der Kollektivinteressen der \
  Verbraucher nach Unionsrecht oder nach nationalem Recht zur Verfügung stehenden \
  Verfahrensmittel frei wählen."

def art2_1 : Zitat := zitat "02020L1828-20260802" "Art. 2 Abs. 1"
  "Diese Richtlinie findet Anwendung auf Verbandsklagen gegen Verstöße durch Unternehmer gegen \
  die in Anhang I enthaltenen Vorschriften des Unionsrechts einschließlich ihrer Umsetzung in \
  nationales Recht, welche die Kollektivinteressen der Verbraucher beeinträchtigen oder zu \
  beinträchtigen drohen. Diese Richtlinie berührt nicht die in Anhang I aufgeführten Vorschriften \
  des Unionsrechts. Sie gilt für innerstaatliche und grenzüberschreitende Verstöße, und zwar \
  auch dann, wenn diese Verstöße vor Erhebung der Verbandsklage oder vor Abschluss der \
  Verbandsklage eingestellt wurden."

/-- Art. 2 Abs. 2 — **deutschsprachige Sprachabweichung (`S`):** Der deutsche Text nennt „die in
    Anhang I in Bezug genommenen Vorschriften … für Verstöße gemäß Artikel 1“, während EN
    („rules under Union or national law providing for contractual and non-contractual remedies
    available to consumers for the infringements referred to in paragraph 1“) und FR („règles du
    droit de l’Union ou du droit national … pour les infractions visées au paragraphe 1“) ohne
    Anhang-I-Verengung auf **Absatz 1** verweisen. -/
def art2_2 : Zitat := zitat "02020L1828-20260802" "Art. 2 Abs. 2"
  "Diese Richtlinie berührt nicht die in Anhang I in Bezug genommenen Vorschriften des \
  Unionsrechts oder des nationalen Rechts, mit denen den Verbrauchern für Verstöße gemäß \
  Artikel 1 vertragliche und außervertragliche Abhilfe zur Verfügung gestellt wird."

def art2_3 : Zitat := zitat "02020L1828-20260802" "Art. 2 Abs. 3"
  "Diese Richtlinie berührt nicht die Unionsvorschriften im Bereich des Internationalen \
  Privatrechts, insbesondere nicht die Vorschriften über die Zuständigkeit der Gerichte sowie \
  über die Anerkennung und Vollstreckung von Entscheidungen in Zivil- und Handelssachen und die \
  Vorschriften über das auf vertragliche und außervertragliche Schuldverhältnisse anzuwendende \
  Recht."

def art3_1 : Zitat := zitat "02020L1828-20260802" "Art. 3 Nr. 1"
  "„Verbraucher“ jede natürliche Person, die zu Zwecken handelt, die außerhalb ihrer \
  gewerblichen, geschäftlichen, handwerklichen oder beruflichen Tätigkeit liegen;"

def art3_2 : Zitat := zitat "02020L1828-20260802" "Art. 3 Nr. 2"
  "„Unternehmer“ jede natürliche oder juristische Person, unabhängig davon, ob letztere privater \
  oder öffentlicher Natur ist, die selbst oder durch eine andere Person, die in ihrem Namen oder \
  Auftrag handelt, zu Zwecken tätig wird, die ihrer gewerblichen, geschäftlichen, handwerklichen \
  oder beruflichen Tätigkeit zugerechnet werden können;"

def art3_3 : Zitat := zitat "02020L1828-20260802" "Art. 3 Nr. 3"
  "„Kollektivinteressen der Verbraucher“ das allgemeine Interesse der Verbraucher und, \
  insbesondere im Hinblick auf Abhilfeentscheidungen, die Interessen einer Gruppe von \
  Verbrauchern;"

def art3_4 : Zitat := zitat "02020L1828-20260802" "Art. 3 Nr. 4"
  "„qualifizierte Einrichtung“ jede Organisation oder öffentliche Stelle, welche die \
  Verbraucherinteressen vertritt und die von einem Mitgliedstaat als für die Erhebung von \
  Verbandsklagen gemäß dieser Richtlinie qualifiziert benannt wurde;"

def art3_5 : Zitat := zitat "02020L1828-20260802" "Art. 3 Nr. 5"
  "„Verbandsklage“ eine Klage zum Schutz der Kollektivinteressen der Verbraucher, die von einer \
  qualifizierten Einrichtung als antragstellender Verfahrenspartei im Interesse von Verbrauchern \
  erhoben wird, um eine Unterlassungsentscheidung oder eine Abhilfeentscheidung oder beides zu \
  erwirken;"

def art3_6 : Zitat := zitat "02020L1828-20260802" "Art. 3 Nr. 6"
  "„innerstaatliche Verbandsklage“ eine Verbandsklage, die von einer qualifizierten Einrichtung \
  in dem Mitgliedstaat erhoben wird, in dem die qualifizierte Einrichtung benannt wurde;"

def art3_7 : Zitat := zitat "02020L1828-20260802" "Art. 3 Nr. 7"
  "„grenzüberschreitende Verbandsklage“ eine Verbandsklage, die von einer qualifizierten \
  Einrichtung in einem anderen Mitgliedstaat als dem erhoben wird, in dem die qualifizierte \
  Einrichtung benannt wurde;"

def art3_8 : Zitat := zitat "02020L1828-20260802" "Art. 3 Nr. 8"
  "„Praktik“ jede Handlung oder Unterlassung eines Unternehmers;"

def art3_9 : Zitat := zitat "02020L1828-20260802" "Art. 3 Nr. 9"
  "„rechtskräftige Entscheidung“ eine Entscheidung eines Gerichts oder einer Verwaltungsbehörde \
  eines Mitgliedstaats, gegen die ein ordentlicher Rechtsbehelf nicht oder nicht mehr eingelegt \
  werden kann."

/-- Art. 3 Nr. 10 — **DE vs. EN/FR:** Die deutsche Formulierung „Abhilfe in Form von“ liest sich
    abschließender als EN („remedies such as“) und FR („mesures de réparation tels que“), die die
    sechs genannten Formen ausdrücklich als nicht abschließende Beispiele ausweisen. -/
def art3_10 : Zitat := zitat "02020L1828-20260802" "Art. 3 Nr. 10"
  "„Abhilfeentscheidung“ eine Entscheidung, durch die ein Unternehmer verpflichtet wird, den \
  betroffenen Verbrauchern je nach Fall und soweit dies im Unionsrecht oder im nationalen Recht \
  vorgesehen ist, Abhilfe in Form von Schadenersatz, Reparatur, Ersatzleistung, Preisminderung, \
  Vertragsauflösung oder Erstattung des gezahlten Preises zu leisten."

def art4_1_2 : Zitat := zitat "02020L1828-20260802" "Art. 4 Abs. 1–2"
  "Die Mitgliedstaaten stellen sicher, dass die in dieser Richtlinie vorgesehenen Verbandsklagen \
  von hierzu von den Mitgliedstaaten benannten qualifizierten Einrichtungen erhoben werden \
  können. (2) Die Mitgliedstaaten stellen sicher, dass Organisationen, insbesondere \
  Verbraucherorganisationen einschließlich solcher, die Mitglieder aus mehr als einem \
  Mitgliedstaat repräsentieren, als für die Erhebung innerstaatlicher Verbandsklagen, für die \
  Erhebung grenzüberschreitender Verbandsklagen oder für die Erhebung beider Arten von \
  Verbandsklagen qualifizierte Einrichtung benannt werden können."

def art4_3_einleitung_a_c : Zitat := zitat "02020L1828-20260802" "Art. 4 Abs. 3 Buchst. a–c"
  "Die Mitgliedstaaten benennen eine unter Absatz 2 fallende Organisation auf deren \
  Benennungsantrag hin als für die Erhebung grenzüberschreitender Verbandsklagen qualifizierte \
  Einrichtung, wenn diese Einrichtung sämtliche nachstehenden Kriterien einhält: a) sie ist eine \
  nach dem nationalen Recht des benennenden Mitgliedstaats gegründete juristische Person, die vor \
  ihrem Benennungsantrag nachweislich zwölf Monate zum Schutz von Verbraucherinteressen \
  öffentlich tätig gewesen ist; b) aus ihrem Satzungszweck ergibt sich, dass sie ein legitimes \
  Interesse am Schutz der Verbraucherinteressen gemäß den in Anhang I bestimmten \
  Rechtsvorschriften der Union hat; c) sie verfolgt keinen Erwerbszweck;"

def art4_3_d_f : Zitat := zitat "02020L1828-20260802" "Art. 4 Abs. 3 Buchst. d–f"
  "d) über sie ist kein ein Insolvenzverfahren eröffnet und sie ist nicht für insolvent erklärt \
  worden; e) sie ist unabhängig und steht — Verbraucher ausgenommen — nicht unter dem Einfluss \
  von Personen, insbesondere Unternehmern, die ein wirtschaftliches Interesse an der Erhebung \
  einer Verbandsklage haben, einschließlich im Falle einer Finanzierung durch Dritte, und sie \
  verfügt zu diesem Zweck über Verfahren, die eine solche Einflussnahme sowie Interessenkonflikte \
  zwischen ihr, ihren Finanzierern und Verbraucherinteressen verhindern; f) sie macht auf geeignete \
  Weise — insbesondere auf ihrer Website — in klarer und verständlicher Sprache Angaben \
  öffentlich zugänglich, die die Einhaltung der Kriterien der Buchstaben a bis e durch die \
  Einrichtung belegen, sowie Angaben zu den Quellen ihrer Finanzierung im Allgemeinen, ihrer \
  Organisations-, Management- und Mitgliederstruktur, ihres Satzungszwecks und ihren Tätigkeiten."

def art4_4_5 : Zitat := zitat "02020L1828-20260802" "Art. 4 Abs. 4–5"
  "Die Mitgliedstaaten stellen sicher, dass die Kriterien, die sie für die Benennung einer \
  Organisation als qualifizierte Einrichtung für die Zwecke der Erhebung innerstaatlicher \
  Verbandsklagen heranziehen, mit den Zielen dieser Richtlinie im Einklang stehen, um ein \
  wirksames und effizientes Funktionieren dieser Verbandsklagen zu gewährleisten. (5) Die \
  Mitgliedstaaten können beschließen, dass die Kriterien nach Absatz 3 auch für die Benennung \
  qualifizierter Einrichtungen für die Erhebung innerstaatlicher Verbandsklagen gelten."

def art4_6 : Zitat := zitat "02020L1828-20260802" "Art. 4 Abs. 6"
  "Die Mitgliedstaaten können eine Organisation als qualifizierte Einrichtung auf deren Antrag \
  hin ad hoc für die Erhebung einer bestimmten innerstaatlichen Verbandsklage benennen, wenn \
  diese Organisation die im nationalen Recht vorgesehenen Kriterien für die Benennung als \
  qualifizierte Einrichtung einhält."

def art4_7 : Zitat := zitat "02020L1828-20260802" "Art. 4 Abs. 7"
  "Ungeachtet der Absätze 3 und 4 können die Mitgliedstaaten öffentliche Stellen als für die \
  Erhebung von Verbandsklagen qualifizierte Einrichtungen benennen. Die Mitgliedstaaten können \
  bestimmen, dass öffentliche Stellen, die bereits als qualifizierte Einrichtungen im Sinne des \
  Artikels 3 der Richtlinie 2009/22/EG benannt wurden, weiterhin als qualifizierte Einrichtungen \
  im Sinne der vorliegenden Richtlinie benannt bleiben."

def art5_1 : Zitat := zitat "02020L1828-20260802" "Art. 5 Abs. 1"
  "Jeder Mitgliedstaat übermittelt der Kommission bis zum 26. Dezember 2023 ein Verzeichnis der \
  vorab für die Erhebung grenzüberschreitender Verbandsklagen benannten qualifizierten \
  Einrichtungen, einschließlich des jeweiligen Namens und Satzungszwecks. Jeder Mitgliedstaat \
  teilt der Kommission alle Änderungen an diesem Verzeichnis mit. Die Mitgliedstaaten machen \
  dieses Verzeichnis öffentlich zugänglich."

def art5_3 : Zitat := zitat "02020L1828-20260802" "Art. 5 Abs. 3"
  "Die Mitgliedstaaten überprüfen mindestens alle fünf Jahre, ob die qualifizierten Einrichtungen \
  die in Artikel 4 Absatz 3 aufgeführten Kriterien nach wie vor einhalten. Die Mitgliedstaaten \
  stellen sicher, dass eine qualifizierte Einrichtung ihren Status verliert, wenn sie eines oder \
  mehrere dieser Kriterien nicht mehr einhält."

def art5_4 : Zitat := zitat "02020L1828-20260802" "Art. 5 Abs. 4"
  "Erhebt ein Mitgliedstaat oder die Kommission Bedenken, ob eine qualifizierte Einrichtung die \
  in Artikel 4 Absatz 3 aufgeführten Kriterien einhält‚ so führt der Mitgliedstaat, der diese \
  qualifizierte Einrichtung benannt hat, auf diese Bedenken hin eine Überprüfung durch. \
  Gegebenenfalls hebt der Mitgliedstaat die Benennung dieser qualifizierten Einrichtung auf, wenn \
  diese eines oder mehrere dieser Kriterien nicht mehr einhält. Der beklagte Unternehmer hat die \
  Möglichkeit, im Rahmen einer Verbandsklage beim Gericht oder der Verwaltungsbehörde begründete \
  Bedenken hinsichtlich der Einhaltung der in Artikel 4 Absatz 3 aufgeführten Kriterien durch eine \
  qualifizierte Einrichtung geltend zu machen."

def art6_1_3 : Zitat := zitat "02020L1828-20260802" "Art. 6 Abs. 1–3"
  "Die Mitgliedstaaten stellen sicher, dass qualifizierte Einrichtungen, die in einem anderen \
  Mitgliedstaat für die Zwecke grenzüberschreitender Verbandsklagen vorab benannt wurden, vor \
  ihren Gerichten oder Verwaltungsbehörden diese Verbandsklagen erheben können. (2) Die \
  Mitgliedstaaten stellen sicher, dass in Fällen, in denen der mutmaßliche Verstoß gegen \
  Unionsrecht gemäß Artikel 2 Absatz 1 Verbraucher aus verschiedenen Mitgliedstaaten \
  beeinträchtigt oder zu beeinträchtigen droht, eine Verbandsklage vor dem Gericht oder der \
  Verwaltungsbehörde eines Mitgliedstaats durch mehrere qualifizierte Einrichtungen aus \
  verschiedenen Mitgliedstaaten zum Schutz der Kollektivinteressen von Verbrauchern aus \
  verschiedenen Mitgliedstaaten erhoben werden kann. (3) Die Gerichte und Verwaltungsbehörden \
  akzeptieren das Verzeichnis gemäß Artikel 5 Absatz 1 als Nachweis der Befugnis einer \
  qualifizierten Einrichtung, grenzüberschreitende Verbandsklagen zu erheben, unbeschadet des \
  Rechts des angerufenen Gerichts oder der angerufenen Verwaltungsbehörde, zu prüfen, ob der \
  Satzungszweck der qualifizierten Einrichtung deren Klage in einem konkreten Fall rechtfertigt."

def anhangI_nr1_produkthaftung : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (1)"
  "Richtlinie 85/374/EWG des Rates vom 25. Juli 1985 zur Angleichung der Rechts- und \
  Verwaltungsvorschriften der Mitgliedstaaten über die Haftung für fehlerhafte Produkte"

def anhangI_nr2_klauselRL : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (2)"
  "Richtlinie 93/13/EWG des Rates vom 5. April 1993 über missbräuchliche Klauseln in \
  Verbraucherverträgen"

def anhangI_nr6_eCommerce : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (6)"
  "(6) Richtlinie 2000/31/EG des Europäischen Parlaments und des Rates vom 8. Juni 2000 über \
  bestimmte rechtliche Aspekte der Dienste der Informationsgesellschaft, insbesondere des \
  elektronischen Geschäftsverkehrs, im Binnenmarkt („Richtlinie über den elektronischen \
  Geschäftsverkehr“) (ABl. L 178 vom 17.7.2000, S. 1): Artikel 5 bis 7 sowie Artikel 10 und 11."

def anhangI_nr8_gpsr : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (8)"
  "Verordnung (EU) 2023/988 des Europäischen Parlaments und des Rates vom 10. Mai 2023 über die \
  allgemeine Produktsicherheit"

def anhangI_nr10_ePrivacy : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (10)"
  "(10) Richtlinie 2002/58/EG des Europäischen Parlaments und des Rates vom 12. Juli 2002 über \
  die Verarbeitung personenbezogener Daten und den Schutz der Privatsphäre in der elektronischen \
  Kommunikation (Datenschutzrichtlinie für elektronische Kommunikation) (ABl. L 201 vom \
  31.7.2002, S. 37): Artikel 4 bis 8 und Artikel 13."

def anhangI_nr13_flug : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (13)"
  "Verordnung (EG) Nr. 261/2004 des Europäischen Parlaments und des Rates vom 11. Februar 2004 \
  über eine gemeinsame Regelung für Ausgleichs- und Unterstützungsleistungen für Fluggäste"

def anhangI_nr14_ugp : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (14)"
  "Richtlinie 2005/29/EG des Europäischen Parlaments und des Rates vom 11. Mai 2005 über unlautere \
  Geschäftspraktiken im binnenmarktinternen Geschäftsverkehr zwischen Unternehmen und Verbrauchern"

def anhangI_nr18_bahnAlt : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (18)"
  "Verordnung (EG) Nr. 1371/2007 des Europäischen Parlaments und des Rates vom 23. Oktober 2007 \
  über die Rechte und Pflichten der Fahrgäste im Eisenbahnverkehr"

def anhangI_nr19_kreditAlt : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (19)"
  "Richtlinie 2008/48/EG des Europäischen Parlaments und des Rates vom 23. April 2008 über \
  Verbraucherkreditverträge"

def anhangI_nr27_espr : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (27)"
  "Verordnung (EU) 2024/1781 des Europäischen Parlaments und des Rates vom 13. Juni 2024 zur \
  Schaffung eines Rahmens für die Festlegung von Ökodesign-Anforderungen für nachhaltige Produkte"

def anhangI_nr35_schiff : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (35)"
  "Verordnung (EU) Nr. 1177/2010 des Europäischen Parlaments und des Rates vom 24. November 2010 \
  über die Fahrgastrechte im See- und Binnenschiffsverkehr"

def anhangI_nr37_verbraucherrechte : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (37)"
  "Richtlinie 2011/83/EU des Europäischen Parlaments und des Rates vom 25. Oktober 2011 über die \
  Rechte der Verbraucher"

def anhangI_nr38_bus : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (38)"
  "Verordnung (EU) Nr. 181/2011 des Europäischen Parlaments und des Rates vom 16. Februar 2011 \
  über die Fahrgastrechte im Kraftomnibusverkehr"

def anhangI_nr41_sepa : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (41)"
  "(41) Verordnung (EU) Nr. 260/2012 des Europäischen Parlaments und des Rates vom 14. März 2012 \
  zur Festlegung der technischen Vorschriften und der Geschäftsanforderungen für Überweisungen \
  und Lastschriften in Euro und zur Änderung der Verordnung (EG) Nr. 924/2009 (ABl. L 94 vom \
  30.3.2012, S. 22)."

def anhangI_nr44_odr : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (44)"
  "(44) Verordnung (EU) Nr. 524/2013 des Europäischen Parlaments und des Rates vom 21. Mai 2013 \
  über die Online-Beilegung verbraucherrechtlicher Streitigkeiten und zur Änderung der Verordnung \
  (EG) Nr. 2006/2004 und der Richtlinie 2009/22/EG (Verordnung über Online-Streitbeilegung in \
  Verbraucherangelegenheiten) (ABl. L 165 vom 18.6.2013, S. 1): Artikel 14."

def anhangI_nr53_pauschalreise : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (53)"
  "Richtlinie (EU) 2015/2302 des Europäischen Parlaments und des Rates vom 25. November 2015 über \
  Pauschalreisen und verbundene Reiseleistungen"

def anhangI_nr54_psd2 : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (54)"
  "(54) Richtlinie (EU) 2015/2366 des Europäischen Parlaments und des Rates vom 25. November 2015 \
  über Zahlungsdienste im Binnenmarkt, zur Änderung der Richtlinien 2002/65/EG, 2009/110/EG, \
  2013/36/EU und der Verordnung (EU) Nr. 1093/2010 sowie zur Aufhebung der Richtlinie 2007/64/EG \
  (ABl. L 337 vom 23.12.2015, S. 35)."

def anhangI_nr56_dsgvo : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (56)"
  "Verordnung (EU) 2016/679 des Europäischen Parlaments und des Rates vom 27. April 2016 zum \
  Schutz natürlicher Personen bei der Verarbeitung personenbezogener Daten"

def anhangI_nr63_geoblocking : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (63)"
  "(63) Verordnung (EU) 2018/302 des Europäischen Parlaments und des Rates vom 28. Februar 2018 \
  über Maßnahmen gegen ungerechtfertigtes Geoblocking und andere Formen der Diskriminierung \
  aufgrund der Staatsangehörigkeit, des Wohnsitzes oder des Ortes der Niederlassung des Kunden \
  innerhalb des Binnenmarkts und zur Änderung der Verordnungen (EG) Nr. 2006/2004 und (EU) \
  2017/2394 sowie der Richtlinie 2009/22/EG (ABl. L 60 I vom 2.3.2018, S. 1): Artikel 3 bis 5."

def anhangI_nr65_digitaleInhalte : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (65)"
  "Richtlinie (EU) 2019/770 des Europäischen Parlaments und des Rates vom 20. Mai 2019 über \
  bestimmte vertragsrechtliche Aspekte der Bereitstellung digitaler Inhalte und digitaler \
  Dienstleistungen"

def anhangI_nr66_warenkauf : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (66)"
  "Richtlinie (EU) 2019/771 des Europäischen Parlaments und des Rates vom 20. Mai 2019 über \
  bestimmte vertragsrechtliche Aspekte des Warenkaufs"

def anhangI_nr67_dma : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (67)"
  "Verordnung (EU) 2022/1925 des Europäischen Parlaments und des Rates vom 14. September 2022 über \
  bestreitbare und faire Märkte im digitalen Sektor und zur Änderung der Richtlinien (EU) \
  2019/1937 und (EU) 2020/1828 (Gesetz über digitale Märkte)"

def anhangI_nr68_dsa : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (68) [DSA]"
  "(68) Verordnung (EU) 2022/2065 des Europäischen Parlaments und des Rates vom 19. Oktober 2022 \
  über einen Binnenmarkt für digitale Dienste (Gesetz über digitale Dienste)"

def anhangI_nr69_dataAct : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (69)"
  "(69) Verordnung (EU) 2023/2854 des Rates und des Europäischen Parlaments vom 13. Dezember 2023 \
  über harmonisierte Vorschriften für einen fairen Datenzugang und eine faire Datennutzung sowie \
  zur Änderung der Verordnung (EU) 2017/2394 und der Richtlinie (EU) 2020/1828 (Datenverordnung)"

def anhangI_nr68_doppelt_aiAct : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (68) [AI Act, Doppelnummerierung]"
  "(68) Verordnung (EU) 2024/1689 des Europäischen Parlaments und des Rates vom 13. Juni 2024 zur \
  Festlegung harmonisierter Vorschriften für künstliche Intelligenz"

def anhangI_nr70_r2r : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (70)"
  "(70) Richtlinie (EU) 2024/1799 des Europäischen Parlaments und des Rates vom 13. Juni 2024 über \
  gemeinsame Vorschriften zur Förderung der Reparatur von Waren"

/-! ### Wörtliche Änderungsbefehle zu Anhang I und Umleitungsnormen aus Drittakten -/

def dma_art54_geltungsbeginn : Zitat := zitat "32022R1925" "Art. 54 UAbs. 2"
  "Sie gilt ab dem 2. Mai 2023."

def dsa_art90_aenderung_anhangI : Zitat := zitat "32022R2065" "Art. 90"
  "In Anhang I der Richtlinie (EU) 2020/1828 wird folgende Nummer angefügt: „(68) Verordnung \
  (EU) 2022/2065 des Europäischen Parlaments und des Rates vom 19. Oktober 2022 über einen \
  Binnenmarkt für digitale Dienste (Gesetz über digitale Dienste) und zur Änderung der Richtlinie \
  2000/31/EG (Gesetz über digitale Dienste) (ABl. L 277 vom 27.10.2022, S. 1.“"

def dsa_art93_geltungsbeginn : Zitat := zitat "32022R2065" "Art. 93 Abs. 2"
  "(2) Diese Verordnung gilt ab dem 17. Februar 2024."

def gpsr_art49_aenderung_anhangI : Zitat := zitat "02023R0988-20260529" "Art. 49"
  "In Anhang I der Richtlinie (EU) 2020/1828 erhält Nummer 8 folgende Fassung:"

def gpsr_art52_geltungsbeginn : Zitat := zitat "02023R0988-20260529" "Art. 52 UAbs. 2"
  "Sie gilt ab dem 13. Dezember 2024."

def dataAct_art48_aenderung_anhangI : Zitat := zitat "02023R2854-20231222" "Art. 48"
  "In Anhang I der Richtlinie (EU) 2020/1828 wird folgende Nummer angefügt: „68. Verordnung \
  (EU) 2023/2854 des Rates und des Europäischen Parlaments vom 13. Dezember 2023 über harmonisierte \
  Vorschriften für einen fairen Datenzugang und eine faire Datennutzung sowie zur Änderung der \
  Verordnung (EU) 2017/2394 und der Richtlinie (EU) 2020/1828 (Datenverordnung) (ABl. L, \
  2023/2854, 22.12.2023, ELI: http://data.europa.eu/eli/reg/2023/2854/oj).“"

def dataAct_art50_geltungsbeginn : Zitat := zitat "02023R2854-20231222" "Art. 50 UAbs. 2"
  "Sie gilt ab dem 12. September 2025."

def aiAct_art110_aenderung_anhangI : Zitat := zitat "02024R1689-20260727" "Art. 110"
  "In Anhang I der Richtlinie (EU) 2020/1828 des Europäischen Parlaments und des Rates ( 3 ) wird \
  die folgende Nummer angefügt: „68. Verordnung (EU) 2024/1689 des Europäischen Parlaments und \
  des Rates vom 13. Juni 2024 zur Festlegung harmonisierter Vorschriften für künstliche Intelligenz"

def aiAct_art113_hochrisiko_stichtage : Zitat := zitat "02024R1689-20260727" "Art. 113 Buchst. c"
  "c) Kapitel III Abschnitte 1, 2 und 3, mit Ausnahme von Artikel 6 Absatz 5, gelten ab dem: \
  i) 2. Dezember 2027 in Bezug auf KI-Systeme, die gemäß Artikel 6 Absatz 2 und Anhang III als \
  hochriskant eingestuft sind, und ii) 2. August 2028 in Bezug auf KI-Systeme, die gemäß \
  Artikel 6 Absatz 1 und Anhang I als hochriskant eingestuft sind;"

def aiAct_art113_art102bis110_stichtag : Zitat := zitat "02024R1689-20260727" "Art. 113 Buchst. d"
  "d) Die Artikel 102 bis 110 gelten ab dem 27. Juli 2026."

def r2r_art17_aenderung_anhangI : Zitat := zitat "32024L1799" "Art. 17"
  "In Anhang I der Richtlinie (EU) 2020/1828 wird folgende Nummer angefügt: „69. Richtlinie \
  (EU) 2024/1799 des Europäischen Parlaments und des Rates vom 13. Juni 2024 über gemeinsame \
  Vorschriften zur Förderung der Reparatur von Waren und zur Änderung der Verordnung (EU) \
  2017/2394 und der Richtlinien (EU) 2019/771 und (EU) 2020/1828 (ABl. L, 2024/1799, 10.7.2024, \
  ELI: http://data.europa.eu/eli/dir/2024/1799/oj).“"

def cra_art67_erstfassung_anhangI : Zitat := zitat "32024R2847" "Art. 67"
  "In Anhang I der Richtlinie (EU) 2020/1828 wird folgende Nummer angefügt: „(69) Verordnung \
  (EU) 2024/2847 des Europäischen Parlaments und des Rates (*2)."

def cra_art67_konsolidiert_anhangI : Zitat := zitat "02024R2847-20241120" "Art. 67"
  "In Anhang I der Richtlinie (EU) 2020/1828 wird folgende Nummer angefügt: „(72) Verordnung \
  (EU) 2024/2847 des Europäischen Parlaments und des Rates ( *2 )."

def cra_art71_geltungsbeginn : Zitat := zitat "02024R2847-20241120" "Art. 71 Abs. 2"
  "Diese Verordnung gilt ab dem 11. Dezember 2027."

def bahn_art40_umleitung : Zitat := zitat "32021R0782" "Art. 40"
  "Die Verordnung (EG) Nr. 1371/2007 wird mit Wirkung vom 7. Juni 2023 aufgehoben. Bezugnahmen \
  auf die aufgehobene Verordnung gelten als Bezugnahmen auf die vorliegende Verordnung und sind \
  nach Maßgabe der Entsprechungstabelle in Anhang IV zu lesen."

def ccd2_art47_umleitung : Zitat := zitat "02023L2225-20231030" "Art. 47"
  "Die Richtlinie 2008/48/EG wird mit Wirkung vom 20. November 2026 aufgehoben. Ungeachtet des \
  Unterabsatzes 1 gilt für Kreditverträge, die am 20. November 2026 bestehen, bis zu deren \
  Beendigung weiter die Richtlinie 2008/48/EG."

def ccd2_art47_bezugnahmen : Zitat := zitat "02023L2225-20231030" "Art. 47 UAbs. 4"
  "Bezugnahmen auf die aufgehobene Richtlinie gelten als Bezugnahmen auf die vorliegende \
  Richtlinie und sind nach Maßgabe der Entsprechungstabelle in Anhang IV zu lesen."

def pld_art21_umleitung : Zitat := zitat "02024L2853-20241118" "Art. 21"
  "Die Richtlinie 85/374/EWG wird mit Wirkung vom 9. Dezember 2026 aufgehoben. Sie gilt jedoch \
  weiterhin für Produkte, die vor diesem Zeitpunkt in Verkehr gebracht oder in Betrieb genommen \
  wurden. Bezugnahmen auf die aufgehobene Richtlinie gelten als Bezugnahmen auf die vorliegende \
  Richtlinie und sind nach Maßgabe der Entsprechungstabelle im Anhang zu lesen."

/-- Parallelnorm zu Art. 5 Abs. 4 Satz 1–2 RL (EU) 2020/1828 in der P2B-VO: Prüfungs- und
    Widerrufsverfahren auf Bedenken eines Mitgliedstaats oder der Kommission — ohne ein dem
    Art. 5 Abs. 4 Satz 3 RL (EU) 2020/1828 entsprechendes Einwendungsrecht des beklagten Anbieters
    im gerichtlichen Verfahren. -/
def p2b_art14_8_ueberpruefung : Zitat := zitat "32019R1150" "Art. 14 Abs. 8"
  "Äußert ein Mitgliedstaat oder die Kommission Bedenken hinsichtlich der Erfüllung der in \
  Absatz 3 genannten Kriterien durch eine Organisation oder einen Verband oder der in Absatz 4 \
  genannten Kriterien durch eine öffentliche Stelle, so prüft der Mitgliedstaat, der die \
  Organisation, den Verband oder die öffentliche Stelle nach Absatz 5 benannt hat, die Bedenken \
  und widerruft gegebenenfalls die Benennung, wenn eines oder mehrere der Kriterien nicht erfüllt \
  sind."

def erwg14_verbraucherbegriff : Zitat := zitat "32020L1828" "ErwG 14"
  "Diese Richtlinie sollte jedoch die Interessen natürlicher Personen, die durch solche Verstöße \
  Schaden erlitten haben oder denen dies droht, nur dann schützen, wenn diese Personen \
  Verbraucher gemäß dieser Richtlinie sind. Verstöße, die natürliche Personen, die gemäß dieser \
  Richtlinie als Unternehmer anzusehen sind, schädigen, sollten nicht unter diese Richtlinie \
  fallen."

def erwg15_unberuehrt : Zitat := zitat "32020L1828" "ErwG 15"
  "Diese Richtlinie sollte die in Anhang I genannten Rechtsakte unberührt lassen; daher sollten \
  durch sie weder die in diesen Rechtsakten festgelegten Begriffsbestimmungen geändert oder \
  erweitert noch ein etwa darin enthaltenes Durchsetzungsverfahren ersetzt werden."

def erwg21_ipr : Zitat := zitat "32020L1828" "ErwG 21"
  "Insbesondere sollten die Verordnung (EG) Nr. 864/2007 (6), die Verordnung (EG) Nr. 593/2008 (7) \
  und die Verordnung (EU) Nr. 1215/2012 (8) des Europäischen Parlaments und des Rates für die \
  durch die vorliegende Richtlinie vorgeschriebenen Verbandsklageverfahren gelten."

def erwg22_bruesselIaBehoerden : Zitat := zitat "32020L1828" "ErwG 22"
  "Es ist darauf hinzuweisen, dass die Verordnung (EU) Nr. 1215/2012 weder die Zuständigkeit von \
  Verwaltungsbehörden noch die Anerkennung oder Vollstreckung von Entscheidungen dieser Behörden \
  abdeckt. Diese Fragen sollten in den Regelungsbereich des nationalen Rechts fallen."

def erwg23_innerstaatlichVsGrenzueberschreitend : Zitat := zitat "32020L1828" "ErwG 23"
  "Erhebt eine qualifizierte Einrichtung eine Verbandsklage in dem Mitgliedstaat, in dem sie \
  benannt wurde, so sollte diese Verbandsklage als innerstaatliche Verbandsklage angesehen werden, \
  auch wenn diese Verbandsklage gegen einen Unternehmer mit Wohnsitz in einem anderen \
  Mitgliedstaat gerichtet ist und auch wenn im Rahmen der Verbandsklage Verbraucher aus mehreren \
  Mitgliedstaaten repräsentiert werden. Maßgeblicher Anknüpfungspunkt zur Bestimmung der Art der \
  Verbandsklage, die erhoben wird, sollte der Mitgliedstaat sein in dem die Verbandsklage erhoben \
  wird. Daher sollte es nicht möglich sein, dass eine innerstaatliche Verbandsklage im Laufe des \
  Verfahrens in eine grenzüberschreitende Verbandsklage umgewandelt wird und umgekehrt."

def erwg28_adhocVerbotGrenzueberschreitend : Zitat := zitat "32020L1828" "ErwG 28"
  "Für die Zwecke grenzüberschreitender Verbandsklagen sind jedoch gemeinsame Schutzmaßnahmen \
  erforderlich. Deshalb sollten ad hoc benannte qualifizierte Einrichtungen nicht befugt sein, \
  grenzüberschreitende Verbandsklagen zu erheben."

def erwg32_gegenseitigeAnerkennung : Zitat := zitat "32020L1828" "ErwG 32"
  "Die Aufnahme in diese Liste sollte als Nachweis der Klagebefugnis der die Verbandsklage \
  erhebenden qualifizierten Einrichtungen dienen. Das Recht des Gerichts oder der \
  Verwaltungsbehörde, zu prüfen, ob der Satzungszweck der qualifizierten Einrichtung in einem \
  konkreten Fall eine Klageerhebung zulässt, sollte davon unberührt bleiben."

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

/-- Dreiwertige Negation (`Ergebnis`). -/
def ergebnisNicht : Ergebnis → Ergebnis
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- Ehrliche Konvertierung `Option Bool → Ergebnis` (`none` → `.offen`). -/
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

theorem ergebnisOder_eq_ja (a b : Ergebnis) :
    ergebnisOder a b = .ja ↔ a = .ja ∨ b = .ja := by
  cases a <;> cases b <;> decide

theorem optionBoolZuErgebnis_eq_ja (o : Option Bool) :
    optionBoolZuErgebnis o = .ja ↔ o = some true := by
  cases o with
  | none => decide
  | some b => cases b <;> decide

/-! ## Art. 1 und Art. 2: Mindeststandard, Anwendungsbereich und Anhang I (zeitlich parametrisiert) -/

/-- Kalenderdatum im ISO-Format `YYYYMMDD` (z. B. `20260802` = 2. August 2026). -/
abbrev DatumZahl := Nat

/-- Art. 52 i. V. m. Art. 54 UAbs. 2 VO (EU) 2022/1925 (DMA): Allgemeiner Geltungsbeginn und
    Anfügung des DMA als Anhang I Nr. `(67)` ab 2. Mai 2023 (die allgemeine Anwendung der
    RL (EU) 2020/1828 nach Art. 24 Abs. 1 sowie Art. 42 DMA greifen ab 25. Juni 2023). -/
def stichtagDMAAnhangI : DatumZahl := 20230502

/-- Art. 40 VO (EU) 2021/782: Aufhebung der VO (EG) Nr. 1371/2007 und Umleitung der Bezugnahme in
    Anhang I Nr. `(18)` auf VO (EU) 2021/782 ab 7. Juni 2023. -/
def stichtagBahnUmleitung : DatumZahl := 20230607

/-- Art. 90 i. V. m. Art. 93 Abs. 2 UAbs. 1 VO (EU) 2022/2065 (DSA): Geltungsbeginn und Eintritt
    des DSA als Anhang I Nr. `(68)` ab 17. Februar 2024. -/
def stichtagDSAAnhangI : DatumZahl := 20240217

/-- Art. 39, Art. 49, Art. 50 Abs. 1 und Art. 52 UAbs. 2 VO (EU) 2023/988 (GPSR): Neufassung von
    Anhang I Nr. `(8)` auf die Produktsicherheits-VO ab 13. Dezember 2024 (bis zum 12. Dezember
    2024 stand unter Nr. `(8)` die aufgehobene RL 2001/95/EG). -/
def stichtagGPSRAnhangI : DatumZahl := 20241213

/-- Art. 48 i. V. m. Art. 50 UAbs. 2 VO (EU) 2023/2854 (Data Act): Geltungsbeginn und Eintritt des
    Data Act als Anhang I Nr. `(69)` (Änderungsbefehl `68.`) ab 12. September 2025. -/
def stichtagDataActAnhangI : DatumZahl := 20250912

/-- Art. 17 RL (EU) 2024/1799: Geltungsbeginn der Recht-auf-Reparatur-RL in Anhang I Nr. `(70)` ab
    31. Juli 2026. -/
def stichtagR2RAnhangI : DatumZahl := 20260731

/-- Art. 110 i. V. m. Art. 113 Buchst. d VO (EU) 2024/1689 (i. d. F. VO (EU) 2026/1744,
    `02024R1689-20260727`): Eintritt des AI Act in Anhang I der RL (EU) 2020/1828 (zweite Nr.
    `(68)`) bereits ab **27. Juli 2026** (`20260727`; die amtliche Konsolidierung
    `02020L1828-20260802` trägt das Konsolidierungsdatum `2. 8. 2026`).
    Hinweis: Die Hochrisiko-Pflichten (Kapitel III Abschnitte 1–3) gelten gemäß Art. 113 Buchst. c
    erst ab `20271202` (Anhang III) bzw. `20280802` (Anhang I). -/
def stichtagAIActAnhangI : DatumZahl := 20260727

/-- Art. 47 UAbs. 1 & 4 RL (EU) 2023/2225 (CCD2): Aufhebung der RL 2008/48/EG und Umleitung der
    Bezugnahme in Anhang I Nr. `(19)` auf CCD2 ab 20. November 2026 (für bestehende Altverträge
    gilt gemäß Art. 47 UAbs. 2 RL 2008/48/EG weiter). -/
def stichtagCCD2Umleitung : DatumZahl := 20261120

/-- Art. 21 RL (EU) 2024/2853 (PLD): Aufhebung der RL 85/374/EWG und Umleitung der Bezugnahme in
    Anhang I Nr. `(1)` auf RL (EU) 2024/2853 ab 9. Dezember 2026 (zuvor in Verkehr gebrachte oder
    in Betrieb genommene Produkte verbleiben unter Nr. `(1)` RL 85/374/EWG). -/
def stichtagPLDUmleitung : DatumZahl := 20261209

/-- Art. 113 Buchst. c Ziff. i VO (EU) 2024/1689 (i. d. F. VO (EU) 2026/1744): Geltungsbeginn der
    Hochrisiko-Pflichten für Anhang-III-KI-Systeme am 2. Dezember 2027. -/
def stichtagAIActHochrisikoAnhangIII : DatumZahl := 20271202

/-- Art. 65, Art. 67 und Art. 71 Abs. 2 VO (EU) 2024/2847 (CRA): Eintritt des Cyber Resilience Act
    als Nr. `(72)` in Anhang I ab 11. Dezember 2027. -/
def stichtagCRAAnhangI : DatumZahl := 20271211

/-- Art. 113 Buchst. c Ziff. ii VO (EU) 2024/1689 (i. d. F. VO (EU) 2026/1744): Geltungsbeginn der
    Hochrisiko-Pflichten für Produkt-KI-Systeme nach Art. 6 Abs. 1 / Anhang I am 2. August 2028. -/
def stichtagAIActHochrisikoAnhangI : DatumZahl := 20280802

/-- Art. 4 i. V. m. Art. 5 Abs. 1 UAbs. 2 RL (EU) 2025/2647: Formelle Streichung der ODR-VO
    (VO (EU) Nr. 524/2013, Nr. `(44)`) aus Anhang I ab 20. September 2028 (nachdem die ODR-VO
    materiell bereits zum 20. Juli 2025 durch VO (EU) 2024/3228 aufgehoben wurde). -/
def stichtagODRStreichungAnhangI : DatumZahl := 20280920

/-- Art. 1 Abs. 2: Prüfung, ob die nationale Umsetzung das unionsrechtliche Mindestniveau wahrt.
    Erforderlich sind mindestens ein richtlinienkonformes Verfahren für sowohl Unterlassungs- als
    auch Abhilfeentscheidungen sowie die Beachtung des Verschlechterungsverbots (Abs. 2 Satz 3). -/
structure NationalesMindestverfahrenArt1Abs2 where
  mindestensEinVerfahrenFuerUnterlassung : Bool
  mindestensEinVerfahrenFuerAbhilfe : Bool
  entsprichtAnforderungenRichtlinie : Option Bool
  senktVerbraucherschutzniveauInAnhangI : Option Bool
deriving DecidableEq, Repr

/-- Art. 1 Abs. 2: Genügt die nationale Verfahrensordnung den Mindestanforderungen? -/
def nationalesVerfahrenKonformArt1Abs2 (n : NationalesMindestverfahrenArt1Abs2) : Ergebnis :=
  if !n.mindestensEinVerfahrenFuerUnterlassung || !n.mindestensEinVerfahrenFuerAbhilfe then .nein
  else
    ergebnisUnd
      (optionBoolZuErgebnis n.entsprichtAnforderungenRichtlinie)
      (optionBoolNichtZuErgebnis n.senktVerbraucherschutzniveauInAnhangI)

/-- Art. 1 Abs. 3: Qualifizierte Einrichtungen können zwischen unionsrechtlichen und nationalen
    Verfahrensmitteln zum Schutz der Kollektivinteressen der Verbraucher frei wählen. -/
inductive VerfahrensmittelWahlArt1Abs3 where
  | richtlinienVerbandsklage
  | parallelesNationalesVerfahren
deriving DecidableEq, Repr

/-- Art. 1 Abs. 3: Darf ein Mitgliedstaat eine qualifizierte Einrichtung zwingen, statt der
    gewählten zulässigen Verfahrensart eine andere zu wählen? -/
def verfahrensmittelWahlZulaessigArt1Abs3
    (wahl : VerfahrensmittelWahlArt1Abs3)
    (parallelesNationalesVerfahrenBesteht : Bool) : Ergebnis :=
  match wahl with
  | .richtlinienVerbandsklage => .ja
  | .parallelesNationalesVerfahren =>
    if parallelesNationalesVerfahrenBesteht then .ja else .nein

/-- Einordnung der in `eu-law-lean` formalisierten EU-Rechtsakte (sowie der zeitlich auslaufenden
    ODR-VO Nr. `(44)` als Anhang-I-Referenzakt) im Verhältnis zu Anhang I der Verbandsklagen-RL
    (`02020L1828-20260802`) und Art. 2 Abs. 3. -/
inductive FormalisierterRechtsakt where
  | produkthaftung2024_2853
  | klauselRL_93_13
  | eCommerce_2000_31
  | gpsr_2023_988
  | ePrivacy_2002_58
  | fluggastrechte_261_2004
  | ugp_2005_29
  | bahn_2021_782
  | verbraucherkredit_2023_2225
  | schiff_1177_2010
  | verbraucherrechte_2011_83
  | bus_181_2011
  | sepa_260_2012
  | odrVO_524_2013
  | pauschalreise_2015_2302
  | psd2_2015_2366
  | dsgvo_2016_679
  | geoblocking_2018_302
  | digitaleInhalte_2019_770
  | warenkauf_2019_771
  | dma_2022_1925
  | dsa_2022_2065
  | dataAct_2023_2854
  | aiAct_2024_1689
  | rechtAufReparatur_2024_1799
  | bruesselIa_1215_2012
  | romI_593_2008
  | romII_864_2007
  | eidas_910_2014
  | umweltinfo_2003_4
  | dora_2022_2554
  | cra_2024_2847
  | ppwr_2025_40
  | dga_2022_868
  | p2b_2019_1150
  | nis2_2022_2555
  | eaa_2019_882
  | dsm_2019_790
  | mica_2023_1114
  | maschinen_2023_1230
  | geschaeftsgeheimnisse_2016_943
deriving DecidableEq, Repr

/-- Status eines Rechtsakts in Bezug auf Anhang I (`02020L1828-20260802` und zeitlich nachfolgende
    Änderungs- bzw. Umleitungsstichtage) sowie Art. 2 Abs. 3. -/
inductive AnhangIStatus where
  /-- Unmittelbar unter der angegebenen Nummer in Anhang I aufgeführt. -/
  | direktInAnhangI (nummer : Nat)
  /-- Vorgänger-Rechtsakt steht noch im Wortlaut von Anhang I; der Nachfolgeakt wird ab seinem
      Aufhebungs- und Umleitungsstichtag über die gesetzliche Umleitungsnorm erfasst (Art. 40
      UAbs. 2 VO (EU) 2021/782, Art. 47 UAbs. 4 RL (EU) 2023/2225, Art. 21 RL (EU) 2024/2853). -/
  | ueberUmleitungsnormInAnhangI (vorgaengerNummer : Nat)
  /-- Kein materieller Anhang-I-Rechtsakt, aber als EU-IPR-Instrument gemäß Art. 2 Abs. 3 und
      ErwG 21 ausdrücklich unberührt und auf Verbandsklagen anwendbar. -/
  | unberuehrtesEuIprArt2Abs3
  /-- Zum maßgeblichen `stichtag` nicht in Anhang I erfasst (entweder überhaupt nicht gelistet,
      noch nicht wirksam umgeleitet/aufgenommen oder bereits aus Anhang I gestrichen; nationale
      Ausdehnung nach ErwG 18 bleibt möglich). -/
  | nichtInAnhangI
deriving DecidableEq, Repr

/-- Gesetzliche Nummer, die die jeweiligen Änderungsrechtsakte in ihrer **Erstfassung** am Ende
    von Anhang I der RL (EU) 2020/1828 anzufügen anordneten:
    * DMA Art. 52: `(67)`
    * DSA Art. 90 (`32022R2065`): `(68)`
    * Data Act Art. 48 (`32023R2854` / `02023R2854-20231222`): `68.`
    * AI Act Art. 110 (`02024R1689-20260727`): `68.`
    * Recht auf Reparatur Art. 17 (`32024L1799`): `69.`
    * CRA Art. 67 Erstfassung (`32024R2847`): `(69)` (später berichtigt auf `(72)` in
      `02024R2847-20241120`). -/
def aenderungsBefehlNummerErstfassung : FormalisierterRechtsakt → Option Nat
  | .dma_2022_1925               => some 67
  | .dsa_2022_2065               => some 68
  | .dataAct_2023_2854           => some 68
  | .aiAct_2024_1689             => some 68
  | .rechtAufReparatur_2024_1799 => some 69
  | .cra_2024_2847               => some 69
  | _                            => none

/-- Berichtigte Änderungsbefehlsnummer für die ab `(67)` angefügten Rechtsakte (CRA Art. 67
    berichtigt von `(69)` in `32024R2847` auf `(72)` in `02024R2847-20241120`). -/
def aenderungsBefehlNummerBerichtigt : FormalisierterRechtsakt → Option Nat
  | .cra_2024_2847 => some 72
  | r              => aenderungsBefehlNummerErstfassung r

/-- Ordnet jedem Rechtsakt seinen zeitlich exakten Anhang-I-Status zum `stichtag : DatumZahl`
    (`YYYYMMDD`) zu:
    * **E-Commerce (RL 2000/31/EG):** Nr. `(6)` (nur Art. 5–7 sowie Art. 10 und 11).
    * **ePrivacy (RL 2002/58/EG):** Nr. `(10)` (nur Art. 4–8 und Art. 13).
    * **SEPA (VO (EU) Nr. 260/2012) und PSD2 (RL (EU) 2015/2366):** Nr. `(41)` bzw. Nr. `(54)`.
    * **DMA (VO (EU) 2022/1925):** Nr. `(67)` ab `20230502` (Art. 52, Art. 54 UAbs. 2 DMA).
    * **Bahn (VO (EU) 2021/782):** Umleitung über Nr. `(18)` nach **Art. 40 UAbs. 2** ab `20230607`.
    * **DSA (VO (EU) 2022/2065):** Nr. `(68)` ab `20240217` (Art. 90, Art. 93 Abs. 2 DSA).
    * **GPSR (VO (EU) 2023/988):** Nr. `(8)` ab `20241213` (Art. 49, Art. 52 GPSR; zuvor RL 2001/95/EG).
    * **Data Act (VO (EU) 2023/2854):** Nr. `(69)` (Änderungsbefehl `68.`) ab `20250912` (Art. 48, Art. 50 Data Act).
    * **AI Act (VO (EU) 2024/1689):** zweite Nr. `(68)` ab `20260727` gemäß Art. 110 i. V. m.
      Art. 113 Buchst. d VO (EU) 2024/1689 i. d. F. VO (EU) 2026/1744 (unbeschadet des späteren
      Geltungsbeginns der Hochrisiko-Pflichten nach Art. 113 Buchst. c ab `20271202` / `20280802`).
    * **Recht auf Reparatur (RL (EU) 2024/1799):** Nr. `(70)` (vom Amt für Veröffentlichungen aus
      `69.` hochgezählt) ab `20260731`.
    * **CCD2 (RL (EU) 2023/2225):** Umleitung über Nr. `(19)` nach Art. 47 UAbs. 4 ab `20261120`
      (Altverträge verbleiben gemäß Art. 47 UAbs. 2 unter RL 2008/48/EG).
    * **PLD (RL (EU) 2024/2853):** Umleitung über Nr. `(1)` nach Art. 21 ab `20261209` (vorher in
      Verkehr gebrachte/in Betrieb genommene Produkte verbleiben unter Nr. `(1)` RL 85/374/EWG).
    * **CRA (VO (EU) 2024/2847):** Nr. `(72)` (Art. 65, Art. 67, Art. 71 Abs. 2) ab `20271211`.
    * **Geoblocking (VO (EU) 2018/302):** Nr. `(63)` (ausdrücklich nur **Art. 3–5** zugunsten von
      Verbrauchern; Art. 6 über passive Verkaufsbeschränkungen und B2B-Kunden sind nicht erfasst).
    * **Nicht in Anhang I:** eIDAS, Umweltinfo, DORA, PPWR, DGA, P2B-VO (eigenständige Verbandsklage
      in Art. 14 P2B-VO), NIS-2, EAA, DSM, MiCA, Maschinen-VO und Geschäftsgeheimnis-RL.
    * **ODR-VO (VO (EU) Nr. 524/2013):** formell Nr. `(44)` bis `20280919`, gestrichen ab
      `20280920` (Art. 4, Art. 5 Abs. 1 UAbs. 2 RL (EU) 2025/2647). -/
def anhangIStatusFormalisiert (stichtag : DatumZahl) : FormalisierterRechtsakt → AnhangIStatus
  | .produkthaftung2024_2853 =>
    if stichtag ≥ stichtagPLDUmleitung then .ueberUmleitungsnormInAnhangI 1 else .nichtInAnhangI
  | .klauselRL_93_13 => .direktInAnhangI 2
  | .eCommerce_2000_31 => .direktInAnhangI 6
  | .gpsr_2023_988 =>
    if stichtag ≥ stichtagGPSRAnhangI then .direktInAnhangI 8 else .nichtInAnhangI
  | .ePrivacy_2002_58 => .direktInAnhangI 10
  | .fluggastrechte_261_2004 => .direktInAnhangI 13
  | .ugp_2005_29 => .direktInAnhangI 14
  | .bahn_2021_782 =>
    if stichtag ≥ stichtagBahnUmleitung then .ueberUmleitungsnormInAnhangI 18 else .nichtInAnhangI
  | .verbraucherkredit_2023_2225 =>
    if stichtag ≥ stichtagCCD2Umleitung then .ueberUmleitungsnormInAnhangI 19 else .nichtInAnhangI
  | .schiff_1177_2010 => .direktInAnhangI 35
  | .verbraucherrechte_2011_83 => .direktInAnhangI 37
  | .bus_181_2011 => .direktInAnhangI 38
  | .sepa_260_2012 => .direktInAnhangI 41
  | .odrVO_524_2013 =>
    if stichtag < stichtagODRStreichungAnhangI then .direktInAnhangI 44 else .nichtInAnhangI
  | .pauschalreise_2015_2302 => .direktInAnhangI 53
  | .psd2_2015_2366 => .direktInAnhangI 54
  | .dsgvo_2016_679 => .direktInAnhangI 56
  | .geoblocking_2018_302 => .direktInAnhangI 63
  | .digitaleInhalte_2019_770 => .direktInAnhangI 65
  | .warenkauf_2019_771 => .direktInAnhangI 66
  | .dma_2022_1925 =>
    if stichtag ≥ stichtagDMAAnhangI then .direktInAnhangI 67 else .nichtInAnhangI
  | .dsa_2022_2065 =>
    if stichtag ≥ stichtagDSAAnhangI then .direktInAnhangI 68 else .nichtInAnhangI
  | .dataAct_2023_2854 =>
    if stichtag ≥ stichtagDataActAnhangI then .direktInAnhangI 69 else .nichtInAnhangI
  | .aiAct_2024_1689 =>
    if stichtag ≥ stichtagAIActAnhangI then .direktInAnhangI 68 else .nichtInAnhangI
  | .rechtAufReparatur_2024_1799 =>
    if stichtag ≥ stichtagR2RAnhangI then .direktInAnhangI 70 else .nichtInAnhangI
  | .bruesselIa_1215_2012 => .unberuehrtesEuIprArt2Abs3
  | .romI_593_2008 => .unberuehrtesEuIprArt2Abs3
  | .romII_864_2007 => .unberuehrtesEuIprArt2Abs3
  | .eidas_910_2014 => .nichtInAnhangI
  | .umweltinfo_2003_4 => .nichtInAnhangI
  | .dora_2022_2554 => .nichtInAnhangI
  | .cra_2024_2847 =>
    if stichtag ≥ stichtagCRAAnhangI then .direktInAnhangI 72 else .nichtInAnhangI
  | .ppwr_2025_40 => .nichtInAnhangI
  | .dga_2022_868 => .nichtInAnhangI
  | .p2b_2019_1150 => .nichtInAnhangI
  | .nis2_2022_2555 => .nichtInAnhangI
  | .eaa_2019_882 => .nichtInAnhangI
  | .dsm_2019_790 => .nichtInAnhangI
  | .mica_2023_1114 => .nichtInAnhangI
  | .maschinen_2023_1230 => .nichtInAnhangI
  | .geschaeftsgeheimnisse_2016_943 => .nichtInAnhangI

/-- Prüft, ob ein formalisierter Rechtsakt zum angegebenen `stichtag` (direkt oder über
    gesetzliche Umleitungsnorm) in den sachlichen Pflicht-Anwendungsbereich des Anhangs I
    (Art. 2 Abs. 1) fällt. -/
def vonAnhangIErfasst (stichtag : DatumZahl) (r : FormalisierterRechtsakt) : Bool :=
  match anhangIStatusFormalisiert stichtag r with
  | .direktInAnhangI _ => true
  | .ueberUmleitungsnormInAnhangI _ => true
  | .unberuehrtesEuIprArt2Abs3 => false
  | .nichtInAnhangI => false

/-- Status eines Verstoßes im Hinblick auf den Zeitpunkt seiner Beendigung (Art. 2 Abs. 1 Satz 3). -/
inductive VerstossZeitstatus where
  /-- Verstoß dauert bei Klageerhebung und während des Verfahrens an. -/
  | fortdauernd
  /-- Verstoß wurde bereits vor Erhebung der Verbandsklage eingestellt. -/
  | vorKlageerhebungEingestellt
  /-- Verstoß wurde nach Klageerhebung, aber vor Abschluss der Verbandsklage eingestellt. -/
  | vorVerfahrensabschlussEingestellt
  /-- Verstoß droht erst (noch nicht begangen, aber Beeinträchtigung droht). -/
  | bevorstehendDrohend
deriving DecidableEq, Repr

/-- Art. 2 Abs. 1: Sachverhalt zur Eröffnung des sachlichen Anwendungsbereichs der Richtlinie. -/
structure AnwendungsbereichLageArt2 where
  /-- Handelt es sich um einen Verstoß durch einen Unternehmer (Art. 3 Nr. 2)? -/
  verstossDurchUnternehmer : Option Bool
  /-- Fällt die verletzte Unionsvorschrift (einschl. nationaler Umsetzung) unter Anhang I? -/
  normInAnhangI : Bool
  /-- Beeinträchtigt der Verstoß die Kollektivinteressen der Verbraucher oder droht er sie zu
      beeinträchtigen (ErwG 14: natürliche Personen als Verbraucher, nicht als Unternehmer)? -/
  kollektivinteressenVerbraucherBetroffenOderBedroht : Option Bool
  /-- Zeitstatus des Verstoßes (nach Art. 2 Abs. 1 Satz 3 schadet Einstellung nie!). -/
  zeitstatus : VerstossZeitstatus
  /-- Hat ein Mitgliedstaat nach ErwG 18 das nationale Verbandsklagerecht freiwillig über
      Anhang I hinaus auf den Bereich ausgedehnt? (Begründet keine unionsrechtliche Pflicht.) -/
  nationaleAusdehnungErwG18 : Bool
deriving DecidableEq, Repr

/-- Art. 2 Abs. 1: Fällt die Verbandsklage in den unionsrechtlichen Pflicht-Anwendungsbereich der
    Verbandsklagen-RL?
    Wichtig: Eingestellte Verstöße (vor Klageerhebung oder vor Abschluss) bleiben gemäß Art. 2
    Abs. 1 Satz 3 uneingeschränkt erfasst; eine rein nationale Ausdehnung nach ErwG 18 begründet
    keinen unionsrechtlichen Anwendungsbereich nach Art. 2 Abs. 1. -/
def anwendungsbereichEroeffnetArt2 (a : AnwendungsbereichLageArt2) : Ergebnis :=
  if !a.normInAnhangI then .nein
  else
    ergebnisUnd
      (optionBoolZuErgebnis a.verstossDurchUnternehmer)
      (optionBoolZuErgebnis a.kollektivinteressenVerbraucherBetroffenOderBedroht)

/-- Art. 2 Abs. 3 i. V. m. ErwG 21–22: Anwendbarkeit der Brüssel-Ia-VO (EU) Nr. 1215/2012 auf
    Verbandsklageverfahren je nach angerufener Stelle (Gericht vs. Verwaltungsbehörde). -/
inductive VerfahrensForum where
  | gericht
  | verwaltungsbehoerde
deriving DecidableEq, Repr

/-- Art. 2 Abs. 3, ErwG 21–22: Gilt die Brüssel-Ia-VO für Zuständigkeit sowie Anerkennung und
    Vollstreckung im konkreten Verbandsklageverfahren?
    Nach ErwG 22 deckt die VO (EU) Nr. 1215/2012 weder die Zuständigkeit von Verwaltungsbehörden
    noch die Anerkennung oder Vollstreckung von Entscheidungen dieser Behörden ab. -/
def bruesselIaAnwendbarArt2Abs3 (forum : VerfahrensForum) (zivilUndHandelssache : Option Bool) :
    Ergebnis :=
  match forum with
  | .verwaltungsbehoerde => .nein
  | .gericht => optionBoolZuErgebnis zivilUndHandelssache

/-! ## Art. 3: Begriffsbestimmungen (Verbraucher, Unternehmer, Klageart, Abhilfeformen) -/

/-- Art. 3 Nr. 1: Sachverhalt zur Verbrauchereigenschaft. -/
structure VerbraucherLageArt3Nr1 where
  natuerlichePerson : Bool
  ausserhalbGewerblicherGeschaeftlicherBeruflicherTaetigkeit : Option Bool
deriving DecidableEq, Repr

/-- Art. 3 Nr. 1: Prüft die Verbrauchereigenschaft. -/
def istVerbraucherArt3Nr1 (v : VerbraucherLageArt3Nr1) : Ergebnis :=
  if !v.natuerlichePerson then .nein
  else optionBoolZuErgebnis v.ausserhalbGewerblicherGeschaeftlicherBeruflicherTaetigkeit

/-- Art. 3 Nr. 2: Rechtsnatur einer juristischen Person (privat oder öffentlich — für die
    Unternehmereigenschaft unerheblich). -/
inductive RechtsnaturArt3Nr2 where
  | natuerlichePerson
  | juristischePersonPrivat
  | juristischePersonOeffentlich
deriving DecidableEq, Repr

/-- Art. 3 Nr. 2: Sachverhalt zur Unternehmereigenschaft. -/
structure UnternehmerLageArt3Nr2 where
  rechtsnatur : RechtsnaturArt3Nr2
  taetigZuGewerblichenZweckenSelbstOderDurchVertreter : Option Bool
deriving DecidableEq, Repr

/-- Art. 3 Nr. 2: Prüft die Unternehmereigenschaft. Öffentliche juristische Personen sind bei
    gewerblicher/geschäftlicher Tätigkeit gleichermaßen Unternehmer. -/
def istUnternehmerArt3Nr2 (u : UnternehmerLageArt3Nr2) : Ergebnis :=
  optionBoolZuErgebnis u.taetigZuGewerblichenZweckenSelbstOderDurchVertreter

/-- Art. 3 Nr. 6–7: Einordnung einer Verbandsklage als innerstaatlich oder grenzüberschreitend. -/
inductive VerbandsklageArt where
  | innerstaatlich
  | grenzueberschreitend
deriving DecidableEq, Repr

/-- Art. 3 Nr. 6–7 i. V. m. ErwG 23: Konstellation einer erhobenen Verbandsklage.
    Maßgeblicher Anknüpfungspunkt ist **ausschließlich**, ob der Klagemitgliedstaat mit dem
    Benennungsmitgliedstaat der qualifizierten Einrichtung übereinstimmt — unabhängig vom
    Sitzmitgliedstaat des beklagten Unternehmers und den Aufenthaltsstaaten der betroffenen
    Verbraucher! -/
structure VerbandsklageKonstellationArt3 where
  benennungsStaat : Mitgliedstaat
  gerichtsStaat : Mitgliedstaat
  unternehmerSitzStaat : Mitgliedstaat
  verbraucherAusMehrerenMitgliedstaaten : Bool
deriving DecidableEq, Repr

/-- Art. 3 Nr. 6–7: Bestimmt die Art der Verbandsklage allein nach dem Verhältnis von
    Benennungsmitgliedstaat und Gerichts- oder Verfahrensmitgliedstaat. -/
def bestimmeVerbandsklageArt (k : VerbandsklageKonstellationArt3) : VerbandsklageArt :=
  if k.benennungsStaat == k.gerichtsStaat then .innerstaatlich else .grenzueberschreitend

/-- Art. 3 Nr. 10 & Art. 9 Abs. 1: Die sechs ausdrücklich genannten Abhilfeformen sowie sonstige
    im Unions- oder nationalen Recht vorgesehene Abhilfen.
    Sprachvergleich: Während DE („Abhilfe in Form von“) geschlossen klingt, stellen EN („remedies
    such as“) und FR („mesures de réparation tels que“) klar, dass der Katalog nicht abschließend
    ist. -/
inductive AbhilfeForm where
  | schadenersatz
  | reparatur
  | ersatzleistung
  | preisminderung
  | vertragsaufloesung
  | erstattungGezahlterPreis
  /-- Nicht abschließende Auffangkategorie entsprechend EN („such as“) / FR („tels que“). -/
  | sonstigeNachUnionsOderNationalemRecht
deriving DecidableEq, Repr

/-! ## Art. 4: Qualifizierte Einrichtungen (6 zwingende Kriterien, Innerstaatlich, Ad-hoc, Öffentliche Stellen) -/

/-- Art. 4 Abs. 3 Buchst. a–f: Sachverhalt einer privaten Organisation, die ihre Benennung als
    qualifizierte Einrichtung für grenzüberschreitende Verbandsklagen beantragt.
    Alle sechs Kriterien (a–f) müssen kumulativ erfüllt sein; Buchst. a enthält die harte
    12-Monats-Vorbestandsschwelle (`taetigkeitsMonateVorAntrag ≥ 12`). -/
structure OrganisationKriterienArt4Abs3 where
  /-- Buchst. a (Teil 1): Nach dem nationalen Recht des benennenden Mitgliedstaats gegründete
      juristische Person. -/
  juristischePersonNachNationalemRecht : Bool
  /-- Buchst. a (Teil 2): Nachweisliche Monate öffentlicher Tätigkeit zum Schutz von
      Verbraucherinteressen vor dem Benennungsantrag (Schwelle: `≥ 12`). -/
  taetigkeitsMonateVorAntrag : Nat
  /-- Buchst. b: Legitimes Interesse am Schutz der Verbraucherinteressen gemäß Anhang I ergibt
      sich aus dem Satzungszweck. -/
  satzungszweckAnhangI : Option Bool
  /-- Buchst. c: Verfolgt keinen Erwerbszweck (Gemeinnützigkeit / Non-Profit). -/
  keinErwerbszweck : Bool
  /-- Buchst. d: Kein Insolvenzverfahren eröffnet und nicht für insolvent erklärt. -/
  nichtInsolvent : Bool
  /-- Buchst. e (Teil 1): Unabhängig und (Verbraucher ausgenommen) nicht unter dem Einfluss von
      Personen, insb. Unternehmern, mit wirtschaftlichem Interesse (auch bei Drittfinanzierung). -/
  unabhaengigUndKeinWirtschaftlicherEinfluss : Option Bool
  /-- Buchst. e (Teil 2): Verfügt über Verfahren zur Verhinderung solcher Einflussnahme und von
      Interessenkonflikten zwischen Einrichtung, Finanzierern und Verbraucherinteressen. -/
  konfliktvermeidungsVerfahrenVorhanden : Option Bool
  /-- Buchst. f: Macht auf geeignete Weise (insb. Website) in klarer und verständlicher Sprache
      Belege zu Buchst. a–e sowie allgemeine Finanzierungsquellen, Organisations-, Management- und
      Mitgliederstruktur, Satzungszweck und Tätigkeiten öffentlich zugänglich. -/
  websiteTransparenzErfuellt : Option Bool
deriving DecidableEq, Repr

/-- Mindestdauer öffentlicher Verbraucherschutztätigkeit vor Benennungsantrag (Art. 4 Abs. 3
    Buchst. a): 12 Monate. -/
def mindestTaetigkeitsMonateArt4Abs3 : Nat := 12

/-- Art. 4 Abs. 3 Buchst. a: Prüft Gründung als juristische Person und die 12-Monats-Schwelle. -/
def erfuelltKriteriumA (o : OrganisationKriterienArt4Abs3) : Bool :=
  o.juristischePersonNachNationalemRecht &&
    o.taetigkeitsMonateVorAntrag ≥ mindestTaetigkeitsMonateArt4Abs3

/-- Art. 4 Abs. 3 Buchst. a–f: Prüft die kumulative Erfüllung aller sechs unionsweit einheitlichen
    Kriterien für die Benennung zur Erhebung grenzüberschreitender Verbandsklagen. -/
def erfuelltGrenzueberschreitendeKriterienArt4Abs3 (o : OrganisationKriterienArt4Abs3) :
    Ergebnis :=
  if !erfuelltKriteriumA o || !o.keinErwerbszweck || !o.nichtInsolvent then .nein
  else
    ergebnisUnd (optionBoolZuErgebnis o.satzungszweckAnhangI) <|
    ergebnisUnd (optionBoolZuErgebnis o.unabhaengigUndKeinWirtschaftlicherEinfluss) <|
    ergebnisUnd (optionBoolZuErgebnis o.konfliktvermeidungsVerfahrenVorhanden)
      (optionBoolZuErgebnis o.websiteTransparenzErfuellt)

/-- Art. 4 Abs. 2, 4, 6 und 7: Benennungsmodus einer qualifizierten Einrichtung. -/
inductive BenennungsTypArt4 where
  /-- Vorab für grenzüberschreitende (oder beide) Verbandsklagen benannte Organisation (Abs. 3). -/
  | vorabGrenzueberschreitend (kriterien : OrganisationKriterienArt4Abs3)
  /-- Vorab nur für innerstaatliche Verbandsklagen nach nationalen Kriterien (Abs. 4–5) benannte
      Organisation. -/
  | vorabNurInnerstaatlich (nationaleKriterienErfuellt : Option Bool)
      (mitRichtlinienzielenVereinbar : Option Bool)
  /-- Ad hoc für eine bestimmte innerstaatliche Verbandsklage benannte Organisation (Abs. 6). -/
  | adHocInnerstaatlich (nationaleKriterienErfuellt : Option Bool)
      (mitgliedstaatErlaubtAdHoc : Bool)
  /-- Öffentliche Stelle (Abs. 7 Satz 1 oder fortgeltend aus RL 2009/22/EG nach Abs. 7 Satz 2). -/
  | oeffentlicheStelle (fuerGrenzueberschreitendBenannt : Bool)
deriving DecidableEq, Repr

/-- Art. 4 Abs. 3–7 & ErwG 28: Ist die jeweilige Einrichtung unionsrechtlich befugt, eine
    Verbandsklage der Art `klageArt` zu erheben?
    * Ad-hoc-Einrichtungen (Art. 4 Abs. 6, ErwG 28) sind **niemals** zu grenzüberschreitenden
      Verbandsklagen befugt.
    * Nur für innerstaatliche Klagen benannte Organisationen (Art. 4 Abs. 4) sind nicht zu
      grenzüberschreitenden Verbandsklagen befugt.
    * Öffentliche Stellen können „ungeachtet der Absätze 3 und 4“ benannt werden (Art. 4 Abs. 7). -/
def benennungBefugtFuerKlageArt (b : BenennungsTypArt4) (klageArt : VerbandsklageArt) :
    Ergebnis :=
  match b, klageArt with
  | .vorabGrenzueberschreitend k, _ => erfuelltGrenzueberschreitendeKriterienArt4Abs3 k
  | .vorabNurInnerstaatlich nat ziel, .innerstaatlich =>
    ergebnisUnd (optionBoolZuErgebnis nat) (optionBoolZuErgebnis ziel)
  | .vorabNurInnerstaatlich _ _, .grenzueberschreitend => .nein
  | .adHocInnerstaatlich nat erlaubt, .innerstaatlich =>
    if !erlaubt then .nein else optionBoolZuErgebnis nat
  | .adHocInnerstaatlich _ _, .grenzueberschreitend => .nein
  | .oeffentlicheStelle _, .innerstaatlich => .ja
  | .oeffentlicheStelle grenz, .grenzueberschreitend => if grenz then .ja else .nein

/-! ## Art. 5 und Art. 6: 5-Jahres-Überprüfung, gegenseitige Anerkennung und Prüfungsrecht -/

/-- Art. 5 Abs. 1: Frist zur Erstübermittlung des Verzeichnisses vorab benannter
    grenzüberschreitender Einrichtungen an die Kommission (`20231226` = 26. Dezember 2023). -/
def fristVerzeichnisMitteilungArt5Abs1 : DatumZahl := 20231226

/-- Art. 5 Abs. 3: Maximaler Abstand von fünf Kalenderjahren in `DatumZahl`-Einheiten
    (`50000` im Format `YYYYMMDD`). -/
def ueberpruefungsIntervallDatumZahlArt5Abs3 : Nat := 50000

/-- Art. 5 Abs. 3: Tagesgenaues Fristende (`letztePruefung + 5 Kalenderjahre`) für die nächste
    periodische Überprüfung nach Art. 5 Abs. 3.
    Bei Schalttag `YYYY0229` liegt `YYYY+5_0229` exakt zwischen `28. 2.` und `1. 3.`. -/
def fristEndeUeberpruefungArt5Abs3 (letztePruefung : DatumZahl) : DatumZahl :=
  letztePruefung + ueberpruefungsIntervallDatumZahlArt5Abs3

/-- Art. 5 Abs. 3: Ist eine periodische Überprüfung der qualifizierten Einrichtung am
    `stichtag` (`YYYYMMDD`) überfällig (mehr als exakt 5 Kalenderjahre seit `letztePruefung`)?
    Vermeidet Abrundungsfehler ganzer Jahre (z. B. sind 5 Jahre und 11 Monate klar überfällig!). -/
def ueberpruefungUeberfaelligArt5Abs3 (letztePruefung stichtag : DatumZahl) : Bool :=
  stichtag > fristEndeUeberpruefungArt5Abs3 letztePruefung

/-- Lesart zur Anwendung von Art. 5 Abs. 3 auf öffentliche Stellen (Art. 4 Abs. 7). -/
inductive LesartOeffentlicheStelleArt5Abs3 where
  /-- Systematische Lesart: Da öffentliche Stellen „ungeachtet der Absätze 3 und 4“ benannt
      werden (Art. 4 Abs. 7), unterliegen sie nicht dem Statusverlust nach Art. 5 Abs. 3 Satz 2
      wegen fehlender Art.-4-Abs.-3-Privatorganisationskriterien. -/
  | freigestelltVonArt4Abs3Kriterien
  /-- Strenge Wortlautlesart: Art. 5 Abs. 3 nimmt öffentliche Stellen nicht ausdrücklich aus. -/
  | wortlautBindungAuchAnArt5Abs3
deriving DecidableEq, Repr

/-- Art. 5 Abs. 3 Satz 2: Muss der Mitgliedstaat den Status einer für grenzüberschreitende
    Verbandsklagen benannten Einrichtung zwingend entziehen? -/
def statusverlustZwingendArt5Abs3
    (lesart : LesartOeffentlicheStelleArt5Abs3)
    (istOeffentlicheStelleArt4Abs7 : Bool)
    (kriterienArt4Abs3 : OrganisationKriterienArt4Abs3) : Ergebnis :=
  if istOeffentlicheStelleArt4Abs7 then
    match lesart with
    | .freigestelltVonArt4Abs3Kriterien => .nein
    | .wortlautBindungAuchAnArt5Abs3 =>
      ergebnisNicht (erfuelltGrenzueberschreitendeKriterienArt4Abs3 kriterienArt4Abs3)
  else
    ergebnisNicht (erfuelltGrenzueberschreitendeKriterienArt4Abs3 kriterienArt4Abs3)

/-- Offene Auslegungsfrage im Verhältnis von Art. 6 Abs. 3 (Bindung an das Kommissionsverzeichnis
    nach Art. 5 Abs. 1, Prüfungsrecht nur bzgl. Satzungszweck) zu Art. 5 Abs. 4 Satz 3
    (Möglichkeit des beklagten Unternehmers, beim angerufenen Gericht begründete Bedenken gegen
    sonstige Art.-4-Abs.-3-Kriterien geltend zu machen). -/
inductive LesartArt5Abs4VsArt6Abs3 where
  /-- Strenge Herkunftsland-Lesart: Das angerufene Gericht ist an das Art.-5-Abs.-1-Verzeichnis
      gebunden (Art. 6 Abs. 3) und prüft selbst nur den Satzungszweck; sonstige begründete
      Bedenken des Beklagten nach Art. 5 Abs. 4 Satz 3 leitet es über die nationale Kontaktstelle
      (Art. 5 Abs. 5) an den benennenden Mitgliedstaat weiter, ohne die Klagebefugnis selbst
      aberkennen zu dürfen. -/
  | nurWeiterleitungAnBenennungsstaat
  /-- Effektive Kontroll-Lesart: Bei begründeten Bedenken des Beklagten nach Art. 5 Abs. 4 Satz 3
      kann das angerufene Gericht das Verfahren aussetzen bzw. die Klagebefugnis selbst prüfen,
      bis der benennende Mitgliedstaat über die Aufhebung entschieden hat. -/
  | eigenesPruefungsUndAussetzungsrechtDesGerichts
deriving DecidableEq, Repr

/-- Art. 5 Abs. 4 & Art. 6 Abs. 1–3: Sachverhalt zur grenzüberschreitenden Klagebefugnis vor dem
    angerufenen Gericht oder der Verwaltungsbehörde eines anderen Mitgliedstaats. -/
structure GrenzueberschreitendeKlagebefugnisLageArt6 where
  /-- Ist die Einrichtung im Verzeichnis nach Art. 5 Abs. 1 als vorab für grenzüberschreitende
      Verbandsklagen benannt aufgeführt? -/
  imVerzeichnisArt5Abs1Aufgefuehrt : Bool
  /-- Rechtfertigt der Satzungszweck der Einrichtung die konkrete Klage (Art. 6 Abs. 3)? -/
  satzungszweckRechtfertigtKonkreteKlage : Option Bool
  /-- Hat der beklagte Unternehmer begründete Bedenken hinsichtlich sonstiger Kriterien des
      Art. 4 Abs. 3 geltend gemacht (Art. 5 Abs. 4 Satz 3)? -/
  begruendeteBedenkenBeklagterArt5Abs4 : Bool
deriving DecidableEq, Repr

/-- Art. 6 Abs. 3 i. V. m. Art. 5 Abs. 4 Satz 3: Ist die Klagebefugnis der Einrichtung vom
    angerufenen Gericht unmittelbar anzuerkennen?
    * Fehlt der Eintrag im Verzeichnis Art. 5 Abs. 1 -> `.nein`.
    * Rechtfertigt der Satzungszweck die konkrete Klage nicht (`some false`) -> `.nein` (in beiden
      Lesarten, da Art. 6 Abs. 3 das Prüfungsrecht zum Satzungszweck ausdrücklich vorbehält!).
    * Bei Eintrag im Verzeichnis und passendem Satzungszweck, aber begründeten Bedenken des
      Beklagten zu sonstigen Art.-4-Abs.-3-Kriterien divergieren die Lesarten (`.ja` vs. `.offen`). -/
def grenzueberschreitendeKlagebefugnisAnerkanntArt6
    (lesart : LesartArt5Abs4VsArt6Abs3)
    (l : GrenzueberschreitendeKlagebefugnisLageArt6) : Ergebnis :=
  if !l.imVerzeichnisArt5Abs1Aufgefuehrt then .nein
  else
    match l.satzungszweckRechtfertigtKonkreteKlage with
    | some false => .nein
    | none => .offen
    | some true =>
      if !l.begruendeteBedenkenBeklagterArt5Abs4 then .ja
      else match lesart with
        | .nurWeiterleitungAnBenennungsstaat => .ja
        | .eigenesPruefungsUndAussetzungsrechtDesGerichts => .offen

/-- Art. 6 Abs. 2: Gemeinsame Verbandsklage mehrerer qualifizierter Einrichtungen aus
    verschiedenen Mitgliedstaaten vor einem einzigen Gericht/einer Behörde. -/
def gemeinsameGrenzueberschreitendeKlageZulaessigArt6Abs2
    (verstossBetrifftMehrereMitgliedstaaten : Bool)
    (alleEinrichtungenFuerGrenzueberschreitendBenannt : Bool)
    (gerichtlicheEignungFuerEinzigeKlageErwG31 : Option Bool) : Ergebnis :=
  if !verstossBetrifftMehrereMitgliedstaaten || !alleEinrichtungenFuerGrenzueberschreitendBenannt
  then .nein
  else optionBoolZuErgebnis gerichtlicheEignungFuerEinzigeKlageErwG31

/-! ## Beweise, beidseitige Grenzwerte, Erschöpfungs- und Divergenzsätze -/

/-- Anhang I (`02020L1828-20260802` und Änderungsakte): Serienkollision ab Nr. `(68)` und
    Nicht-Injektivität der konsolidierten Nummerierung.
    1. In den gesetzlichen Änderungsbefehlen der Erstfassungen ordneten drei Rechtsakte
       (DSA Art. 90, Data Act Art. 48, AI Act Art. 110) jeweils Nr. `68` und zwei Rechtsakte
       (Recht auf Reparatur Art. 17, CRA Art. 67 Erstfassung) jeweils Nr. `69` an; erst die
       CRA-Berichtigung (`02024R2847-20241120`) verschob den CRA auf `(72)`.
    2. In der Konsolidierung des Amts für Veröffentlichungen (`02020L1828-20260802`) erhielten der
       Data Act Nr. `(69)` und Recht auf Reparatur Nr. `(70)`, doch DSA und AI Act kollidieren
       bereits ab `20260727` (und damit für jeden Stichtag ab `20260731` zusammen mit Nr. `(70)`)
       weiterhin auf `.direktInAnhangI 68` — die amtliche Nummerierung ist damit nachweislich
       nicht injektiv. -/
theorem anhangI_doppelnummer68_dsa_und_aiAct (stichtag : DatumZahl)
    (hAb20260731 : stichtag ≥ stichtagR2RAnhangI) :
    (aenderungsBefehlNummerErstfassung .dsa_2022_2065 = some 68 ∧
      aenderungsBefehlNummerErstfassung .dataAct_2023_2854 = some 68 ∧
      aenderungsBefehlNummerErstfassung .aiAct_2024_1689 = some 68) ∧
    (aenderungsBefehlNummerErstfassung .rechtAufReparatur_2024_1799 = some 69 ∧
      aenderungsBefehlNummerErstfassung .cra_2024_2847 = some 69 ∧
      aenderungsBefehlNummerBerichtigt .cra_2024_2847 = some 72) ∧
    (∃ r1 r2 : FormalisierterRechtsakt, r1 ≠ r2 ∧
      anhangIStatusFormalisiert stichtag r1 = .direktInAnhangI 68 ∧
      anhangIStatusFormalisiert stichtag r2 = .direktInAnhangI 68) ∧
    anhangIStatusFormalisiert stichtag .dataAct_2023_2854 = .direktInAnhangI 69 ∧
    anhangIStatusFormalisiert stichtag .rechtAufReparatur_2024_1799 = .direktInAnhangI 70 := by
  have hDSA : stichtag ≥ stichtagDSAAnhangI := Nat.le_trans (by decide) hAb20260731
  have hDataAct : stichtag ≥ stichtagDataActAnhangI := Nat.le_trans (by decide) hAb20260731
  have hAIAct : stichtag ≥ stichtagAIActAnhangI := Nat.le_trans (by decide) hAb20260731
  refine ⟨⟨rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl⟩,
    ⟨.dsa_2022_2065, .aiAct_2024_1689, by decide, ?_, ?_⟩, ?_, ?_⟩
  · unfold anhangIStatusFormalisiert; simp [hDSA]
  · unfold anhangIStatusFormalisiert; simp [hAIAct]
  · unfold anhangIStatusFormalisiert; simp [hDataAct]
  · unfold anhangIStatusFormalisiert; simp [hAb20260731]

/-- Anhang I (`02020L1828-20260802`): Ab dem `31. 7. 2026` (`20260731`, Geltungsbeginn der
    Recht-auf-Reparatur-RL) sind DMA, DSA, Data Act, AI Act (bereits ab 27. 7. 2026 gemäß
    Art. 110 i. V. m. Art. 113 Buchst. d VO (EU) 2024/1689) und Recht auf Reparatur sämtlich vom
    Pflicht-Anwendungsbereich erfasst. -/
theorem anhangI_digitalUndReparatur2026_erfasst (stichtag : DatumZahl)
    (hAb20260731 : stichtag ≥ stichtagR2RAnhangI) :
    vonAnhangIErfasst stichtag .dma_2022_1925 = true ∧
    vonAnhangIErfasst stichtag .dsa_2022_2065 = true ∧
    vonAnhangIErfasst stichtag .dataAct_2023_2854 = true ∧
    vonAnhangIErfasst stichtag .aiAct_2024_1689 = true ∧
    vonAnhangIErfasst stichtag .rechtAufReparatur_2024_1799 = true := by
  have hDMA : stichtag ≥ stichtagDMAAnhangI := Nat.le_trans (by decide) hAb20260731
  have hDSA : stichtag ≥ stichtagDSAAnhangI := Nat.le_trans (by decide) hAb20260731
  have hDataAct : stichtag ≥ stichtagDataActAnhangI := Nat.le_trans (by decide) hAb20260731
  have hAIAct : stichtag ≥ stichtagAIActAnhangI := Nat.le_trans (by decide) hAb20260731
  unfold vonAnhangIErfasst anhangIStatusFormalisiert
  simp [hDMA, hDSA, hDataAct, hAIAct, hAb20260731]

/-- Exakte beidseitige Stichtagsübergänge für die zeitlich geschützten Anhang-I-Nachträge DMA
    (Art. 52, 54 UAbs. 2: `20230501` vs. `20230502`), DSA (Art. 90, 93 Abs. 2: `20240216` vs.
    `20240217`), GPSR (Art. 49, 52: `20241212` vs. `20241213`) und Data Act (Art. 48, 50 UAbs. 2:
    `20250911` vs. `20250912`). -/
theorem anhangI_dma_dsa_gpsr_dataAct_stichtagsgrenzen (stichtag : DatumZahl) :
    (stichtag < 20230502 → anhangIStatusFormalisiert stichtag .dma_2022_1925 = .nichtInAnhangI) ∧
    (stichtag ≥ 20230502 → anhangIStatusFormalisiert stichtag .dma_2022_1925 = .direktInAnhangI 67) ∧
    anhangIStatusFormalisiert 20230501 .dma_2022_1925 = .nichtInAnhangI ∧
    anhangIStatusFormalisiert 20230502 .dma_2022_1925 = .direktInAnhangI 67 ∧
    (stichtag < 20240217 → anhangIStatusFormalisiert stichtag .dsa_2022_2065 = .nichtInAnhangI) ∧
    (stichtag ≥ 20240217 → anhangIStatusFormalisiert stichtag .dsa_2022_2065 = .direktInAnhangI 68) ∧
    anhangIStatusFormalisiert 20240216 .dsa_2022_2065 = .nichtInAnhangI ∧
    anhangIStatusFormalisiert 20240217 .dsa_2022_2065 = .direktInAnhangI 68 ∧
    (stichtag < 20241213 → anhangIStatusFormalisiert stichtag .gpsr_2023_988 = .nichtInAnhangI) ∧
    (stichtag ≥ 20241213 → anhangIStatusFormalisiert stichtag .gpsr_2023_988 = .direktInAnhangI 8) ∧
    anhangIStatusFormalisiert 20241212 .gpsr_2023_988 = .nichtInAnhangI ∧
    anhangIStatusFormalisiert 20241213 .gpsr_2023_988 = .direktInAnhangI 8 ∧
    (stichtag < 20250912 → anhangIStatusFormalisiert stichtag .dataAct_2023_2854 = .nichtInAnhangI) ∧
    (stichtag ≥ 20250912 → anhangIStatusFormalisiert stichtag .dataAct_2023_2854 = .direktInAnhangI 69) ∧
    anhangIStatusFormalisiert 20250911 .dataAct_2023_2854 = .nichtInAnhangI ∧
    anhangIStatusFormalisiert 20250912 .dataAct_2023_2854 = .direktInAnhangI 69 := by
  refine ⟨?_, ?_, by decide, by decide, ?_, ?_, by decide, by decide,
    ?_, ?_, by decide, by decide, ?_, ?_, by decide, by decide⟩
  · intro hlt; unfold anhangIStatusFormalisiert stichtagDMAAnhangI; simp [Nat.not_le.mpr hlt]
  · intro hge; unfold anhangIStatusFormalisiert stichtagDMAAnhangI; simp [hge]
  · intro hlt; unfold anhangIStatusFormalisiert stichtagDSAAnhangI; simp [Nat.not_le.mpr hlt]
  · intro hge; unfold anhangIStatusFormalisiert stichtagDSAAnhangI; simp [hge]
  · intro hlt; unfold anhangIStatusFormalisiert stichtagGPSRAnhangI; simp [Nat.not_le.mpr hlt]
  · intro hge; unfold anhangIStatusFormalisiert stichtagGPSRAnhangI; simp [hge]
  · intro hlt; unfold anhangIStatusFormalisiert stichtagDataActAnhangI; simp [Nat.not_le.mpr hlt]
  · intro hge; unfold anhangIStatusFormalisiert stichtagDataActAnhangI; simp [hge]

/-- Anhang I (`02020L1828-20260802`) — Abdeckung der in Wave 9–11 formalisierten Rechtsakte:
    * **Direkt in Anhang I:** E-Commerce-RL (Nr. `(6)`, Art. 5–7 & 10–11), GPSR (Nr. `(8)` ab
      `20241213`), ePrivacy-RL (Nr. `(10)`, Art. 4–8 & 13), SEPA-VO (Nr. `(41)`) und PSD2
      (Nr. `(54)`).
    * **Nicht in Anhang I:** NIS-2, EAA, DSM-RL, MiCA, Maschinen-VO und Geschäftsgeheimnis-RL
      (jeweils stichtagsunabhängig `.nichtInAnhangI`, vorbehaltlich nationaler Ausdehnung nach
      ErwG 18). -/
theorem anhangI_wave9_bis_11_abdeckung (stichtag : DatumZahl)
    (hAbGPSR : stichtag ≥ stichtagGPSRAnhangI) :
    anhangIStatusFormalisiert stichtag .eCommerce_2000_31 = .direktInAnhangI 6 ∧
    vonAnhangIErfasst stichtag .eCommerce_2000_31 = true ∧
    anhangIStatusFormalisiert stichtag .gpsr_2023_988 = .direktInAnhangI 8 ∧
    vonAnhangIErfasst stichtag .gpsr_2023_988 = true ∧
    anhangIStatusFormalisiert stichtag .ePrivacy_2002_58 = .direktInAnhangI 10 ∧
    vonAnhangIErfasst stichtag .ePrivacy_2002_58 = true ∧
    anhangIStatusFormalisiert stichtag .sepa_260_2012 = .direktInAnhangI 41 ∧
    vonAnhangIErfasst stichtag .sepa_260_2012 = true ∧
    anhangIStatusFormalisiert stichtag .psd2_2015_2366 = .direktInAnhangI 54 ∧
    vonAnhangIErfasst stichtag .psd2_2015_2366 = true ∧
    vonAnhangIErfasst stichtag .nis2_2022_2555 = false ∧
    vonAnhangIErfasst stichtag .eaa_2019_882 = false ∧
    vonAnhangIErfasst stichtag .dsm_2019_790 = false ∧
    vonAnhangIErfasst stichtag .mica_2023_1114 = false ∧
    vonAnhangIErfasst stichtag .maschinen_2023_1230 = false ∧
    vonAnhangIErfasst stichtag .geschaeftsgeheimnisse_2016_943 = false := by
  unfold vonAnhangIErfasst anhangIStatusFormalisiert
  simp [hAbGPSR]

/-- Anhang I — zeitliche Staffelung der drei gesetzlichen Vorgänger-Umleitungen:
    * Bahn (VO (EU) 2021/782, **Art. 40 UAbs. 2**, Nr. `(18)`): bereits ab `20230607` aktiv
      (also am Konsolidierungsstichtag `20260802`).
    * Verbraucherkredit CCD2 (RL (EU) 2023/2225, Art. 47 UAbs. 4, Nr. `(19)`): erst ab `20261120`.
    * Produkthaftung PLD (RL (EU) 2024/2853, Art. 21, Nr. `(1)`): erst ab `20261209`. -/
theorem anhangI_vorgaengerUmleitung_dreiRechtsakte :
    anhangIStatusFormalisiert 20260802 .bahn_2021_782 = .ueberUmleitungsnormInAnhangI 18 ∧
    anhangIStatusFormalisiert 20260802 .verbraucherkredit_2023_2225 = .nichtInAnhangI ∧
    anhangIStatusFormalisiert 20260802 .produkthaftung2024_2853 = .nichtInAnhangI ∧
    anhangIStatusFormalisiert 20261209 .bahn_2021_782 = .ueberUmleitungsnormInAnhangI 18 ∧
    anhangIStatusFormalisiert 20261209 .verbraucherkredit_2023_2225 = .ueberUmleitungsnormInAnhangI 19 ∧
    anhangIStatusFormalisiert 20261209 .produkthaftung2024_2853 = .ueberUmleitungsnormInAnhangI 1 := by
  decide

/-- Art. 47 UAbs. 1 & 4 RL (EU) 2023/2225 (CCD2): Exakter beidseitiger Stichtagsübergang am
    **20. November 2026** (`20261119` vs. `20261120`) für die Umleitung von Anhang I Nr. `(19)`
    (Altverträge verbleiben nach Art. 47 UAbs. 2 unter RL 2008/48/EG). -/
theorem anhangI_ccd2_grenze_20261120 (stichtag : DatumZahl) :
    (stichtag < 20261120 →
      anhangIStatusFormalisiert stichtag .verbraucherkredit_2023_2225 = .nichtInAnhangI) ∧
    (stichtag ≥ 20261120 →
      anhangIStatusFormalisiert stichtag .verbraucherkredit_2023_2225 = .ueberUmleitungsnormInAnhangI 19) ∧
    anhangIStatusFormalisiert 20261119 .verbraucherkredit_2023_2225 = .nichtInAnhangI ∧
    anhangIStatusFormalisiert 20261120 .verbraucherkredit_2023_2225 = .ueberUmleitungsnormInAnhangI 19 := by
  refine ⟨?_, ?_, by decide, by decide⟩
  · intro hlt
    unfold anhangIStatusFormalisiert stichtagCCD2Umleitung
    simp [Nat.not_le.mpr hlt]
  · intro hge
    unfold anhangIStatusFormalisiert stichtagCCD2Umleitung
    simp [hge]

/-- Art. 21 RL (EU) 2024/2853 (PLD): Exakter beidseitiger Stichtagsübergang am
    **9. Dezember 2026** (`20261208` vs. `20261209`) für die Umleitung von Anhang I Nr. `(1)`
    (vor dem 9. 12. 2026 in Verkehr gebrachte/in Betrieb genommene Produkte bleiben unter
    Nr. `(1)` RL 85/374/EWG). -/
theorem anhangI_pld_grenze_20261209 (stichtag : DatumZahl) :
    (stichtag < 20261209 →
      anhangIStatusFormalisiert stichtag .produkthaftung2024_2853 = .nichtInAnhangI) ∧
    (stichtag ≥ 20261209 →
      anhangIStatusFormalisiert stichtag .produkthaftung2024_2853 = .ueberUmleitungsnormInAnhangI 1) ∧
    anhangIStatusFormalisiert 20261208 .produkthaftung2024_2853 = .nichtInAnhangI ∧
    anhangIStatusFormalisiert 20261209 .produkthaftung2024_2853 = .ueberUmleitungsnormInAnhangI 1 := by
  refine ⟨?_, ?_, by decide, by decide⟩
  · intro hlt
    unfold anhangIStatusFormalisiert stichtagPLDUmleitung
    simp [Nat.not_le.mpr hlt]
  · intro hge
    unfold anhangIStatusFormalisiert stichtagPLDUmleitung
    simp [hge]

/-- Art. 65, Art. 67 und Art. 71 Abs. 2 VO (EU) 2024/2847 (CRA): Exakter beidseitiger
    Stichtagsübergang am **11. Dezember 2027** (`20271210` vs. `20271211`) für den Eintritt des
    Cyber Resilience Act als Nr. `(72)` in Anhang I. -/
theorem anhangI_cra_grenze_20271211 (stichtag : DatumZahl) :
    (stichtag < 20271211 →
      anhangIStatusFormalisiert stichtag .cra_2024_2847 = .nichtInAnhangI) ∧
    (stichtag ≥ 20271211 →
      anhangIStatusFormalisiert stichtag .cra_2024_2847 = .direktInAnhangI 72) ∧
    anhangIStatusFormalisiert 20271210 .cra_2024_2847 = .nichtInAnhangI ∧
    anhangIStatusFormalisiert 20271211 .cra_2024_2847 = .direktInAnhangI 72 := by
  refine ⟨?_, ?_, by decide, by decide⟩
  · intro hlt
    unfold anhangIStatusFormalisiert stichtagCRAAnhangI
    simp [Nat.not_le.mpr hlt]
  · intro hge
    unfold anhangIStatusFormalisiert stichtagCRAAnhangI
    simp [hge]

/-- Art. 4 i. V. m. Art. 5 Abs. 1 UAbs. 2 RL (EU) 2025/2647: Exakter beidseitiger
    Stichtagsübergang am **20. September 2028** (`20280919` vs. `20280920`) für die formelle
    Streichung der ODR-VO (Nr. `(44)`, materiell bereits zum 20. 7. 2025 durch VO (EU) 2024/3228
    aufgehoben) aus Anhang I. -/
theorem anhangI_odr_streichung_grenze_20280920 (stichtag : DatumZahl) :
    (stichtag < 20280920 →
      anhangIStatusFormalisiert stichtag .odrVO_524_2013 = .direktInAnhangI 44) ∧
    (stichtag ≥ 20280920 →
      anhangIStatusFormalisiert stichtag .odrVO_524_2013 = .nichtInAnhangI) ∧
    anhangIStatusFormalisiert 20280919 .odrVO_524_2013 = .direktInAnhangI 44 ∧
    anhangIStatusFormalisiert 20280920 .odrVO_524_2013 = .nichtInAnhangI := by
  refine ⟨?_, ?_, by decide, by decide⟩
  · intro hlt
    unfold anhangIStatusFormalisiert stichtagODRStreichungAnhangI
    simp [hlt]
  · intro hge
    unfold anhangIStatusFormalisiert stichtagODRStreichungAnhangI
    simp [Nat.not_lt.mpr hge]

/-- Art. 110 & Art. 113 Buchst. d VO (EU) 2024/1689 (i. d. F. VO (EU) 2026/1744): Der AI Act tritt
    bereits ab **27. Juli 2026** (`20260727`) in Anhang I ein — vier Tage vor der
    Recht-auf-Reparatur-RL (`20260731`) und sechs Tage vor dem Konsolidierungsstichtag
    `02020L1828-20260802` —, während seine Hochrisiko-Pflichten nach Art. 113 Buchst. c erst ab
    `20271202` (Anhang III) bzw. `20280802` (Art. 6 Abs. 1 / Anhang I) gelten. -/
theorem anhangI_aiAct_grenze_20260727_und_hochrisikoStaffelung :
    anhangIStatusFormalisiert 20260726 .aiAct_2024_1689 = .nichtInAnhangI ∧
    anhangIStatusFormalisiert 20260727 .aiAct_2024_1689 = .direktInAnhangI 68 ∧
    anhangIStatusFormalisiert 20260727 .rechtAufReparatur_2024_1799 = .nichtInAnhangI ∧
    stichtagAIActAnhangI < stichtagR2RAnhangI ∧
    stichtagAIActAnhangI < stichtagAIActHochrisikoAnhangIII ∧
    stichtagAIActHochrisikoAnhangIII < stichtagAIActHochrisikoAnhangI := by
  decide

/-- Anhang I: eIDAS, Umweltinfo, DORA und PPWR sind stichtagsunabhängig nicht in Anhang I
    aufgeführt; der CRA ist am Konsolidierungsstichtag `20260802` noch nicht erfasst; Brüssel Ia,
    Rom I und Rom II bleiben als EU-IPR über Art. 2 Abs. 3 stets unberührt. -/
theorem anhangI_ausgeschlosseneUndIprRechtsakte (stichtag : DatumZahl) :
    vonAnhangIErfasst stichtag .eidas_910_2014 = false ∧
    vonAnhangIErfasst stichtag .umweltinfo_2003_4 = false ∧
    vonAnhangIErfasst stichtag .dora_2022_2554 = false ∧
    vonAnhangIErfasst stichtag .ppwr_2025_40 = false ∧
    vonAnhangIErfasst 20260802 .cra_2024_2847 = false ∧
    anhangIStatusFormalisiert stichtag .bruesselIa_1215_2012 = .unberuehrtesEuIprArt2Abs3 ∧
    anhangIStatusFormalisiert stichtag .romI_593_2008 = .unberuehrtesEuIprArt2Abs3 ∧
    anhangIStatusFormalisiert stichtag .romII_864_2007 = .unberuehrtesEuIprArt2Abs3 := by
  exact ⟨rfl, rfl, rfl, rfl, by decide, rfl, rfl, rfl⟩

/-- Art. 2 Abs. 1 Satz 3: Die Eröffnung des Anwendungsbereichs hängt **nicht** vom Zeitstatus des
    Verstoßes ab — insbesondere fallen auch vor Klageerhebung oder vor Verfahrensabschluss
    eingestellte Verstöße unter die Richtlinie. -/
theorem anwendungsbereich_unabhaengig_von_einstellung
    (a : AnwendungsbereichLageArt2) (z1 z2 : VerstossZeitstatus) :
    anwendungsbereichEroeffnetArt2 { a with zeitstatus := z1 } =
    anwendungsbereichEroeffnetArt2 { a with zeitstatus := z2 } := by
  rfl

/-- Art. 2 Abs. 3 & ErwG 21–22: Divergenz zwischen Gericht und Verwaltungsbehörde — in einer
    Zivil- und Handelssache gilt die Brüssel-Ia-VO vor einem Gericht (`.ja`), vor einer
    Verwaltungsbehörde hingegen niemals (`.nein`). -/
theorem bruesselIa_gerichtVsVerwaltungsbehoerde (ziv : Option Bool) :
    bruesselIaAnwendbarArt2Abs3 .verwaltungsbehoerde ziv = .nein ∧
    bruesselIaAnwendbarArt2Abs3 .gericht (some true) = .ja ∧
    bruesselIaAnwendbarArt2Abs3 .gericht none = .offen := by
  exact ⟨rfl, rfl, rfl⟩

/-- Art. 3 Nr. 2: Auch eine öffentliche juristische Person ist bei gewerblicher Tätigkeit
    Unternehmer im Sinne der Richtlinie (Gleichstellung mit privaten juristischen Personen). -/
theorem oeffentlicheJuristischePerson_istUnternehmer (t : Option Bool) :
    istUnternehmerArt3Nr2 ⟨.juristischePersonOeffentlich, t⟩ =
    istUnternehmerArt3Nr2 ⟨.juristischePersonPrivat, t⟩ := by
  rfl

/-- Art. 3 Nr. 6–7 & ErwG 23: Die Einordnung als innerstaatliche oder grenzüberschreitende
    Verbandsklage hängt weder vom Sitzstaat des beklagten Unternehmers noch von der Herkunft der
    betroffenen Verbraucher ab. -/
theorem verbandsklageArt_unabhaengig_von_unternehmerUndVerbrauchern
    (b g u1 u2 : Mitgliedstaat) (v1 v2 : Bool) :
    bestimmeVerbandsklageArt ⟨b, g, u1, v1⟩ = bestimmeVerbandsklageArt ⟨b, g, u2, v2⟩ := by
  rfl

/-- Art. 3 Nr. 6–7: Vollständige Charakterisierung der innerstaatlichen vs. grenzüberschreitenden
    Verbandsklage. -/
theorem verbandsklageArt_iff_staaten (k : VerbandsklageKonstellationArt3) :
    (bestimmeVerbandsklageArt k = .innerstaatlich ↔ k.benennungsStaat = k.gerichtsStaat) ∧
    (bestimmeVerbandsklageArt k = .grenzueberschreitend ↔ k.benennungsStaat ≠ k.gerichtsStaat) := by
  unfold bestimmeVerbandsklageArt
  by_cases h : k.benennungsStaat = k.gerichtsStaat
  · simp [h]
  · simp [h]

/-- Art. 4 Abs. 3 Buchst. a: Beidseitiger allgemeiner Grenzwertsatz zur 12-Monats-Vorbestandsfrist.
    Bei `< 12` Monaten schlägt Kriterium (a) zwingend fehl (`.nein`), ab `≥ 12` Monaten ist es
    bei Gründung als juristische Person erfüllt. -/
theorem zwölfMonate_grenze_allgemein (o : OrganisationKriterienArt4Abs3) :
    (o.taetigkeitsMonateVorAntrag < 12 →
      erfuelltGrenzueberschreitendeKriterienArt4Abs3 o = .nein) ∧
    (o.juristischePersonNachNationalemRecht = true →
      o.taetigkeitsMonateVorAntrag ≥ 12 →
      erfuelltKriteriumA o = true) := by
  constructor
  · intro hlt
    unfold erfuelltGrenzueberschreitendeKriterienArt4Abs3 erfuelltKriteriumA
      mindestTaetigkeitsMonateArt4Abs3
    have hnot : ¬ (o.taetigkeitsMonateVorAntrag ≥ 12) := by omega
    simp [hnot]
  · intro hjp hge
    unfold erfuelltKriteriumA mindestTaetigkeitsMonateArt4Abs3
    simp [hjp, hge]

/-- Konkreter Muster-Sachverhalt einer vollständig konformen Organisation nach Art. 4 Abs. 3. -/
def musterOrganisationArt4Abs3 (monate : Nat) : OrganisationKriterienArt4Abs3 where
  juristischePersonNachNationalemRecht := true
  taetigkeitsMonateVorAntrag := monate
  satzungszweckAnhangI := some true
  keinErwerbszweck := true
  nichtInsolvent := true
  unabhaengigUndKeinWirtschaftlicherEinfluss := some true
  konfliktvermeidungsVerfahrenVorhanden := some true
  websiteTransparenzErfuellt := some true

/-- Art. 4 Abs. 3 Buchst. a: Beidseitige konkrete Grenzwerte `11` (< 12), `12` (= 12) und `13` (> 12)
    Monate öffentlicher Verbraucherschutztätigkeit. -/
theorem zwölfMonate_beidseitigeGrenzwerte :
    erfuelltGrenzueberschreitendeKriterienArt4Abs3 (musterOrganisationArt4Abs3 11) = .nein ∧
    erfuelltGrenzueberschreitendeKriterienArt4Abs3 (musterOrganisationArt4Abs3 12) = .ja ∧
    erfuelltGrenzueberschreitendeKriterienArt4Abs3 (musterOrganisationArt4Abs3 13) = .ja := by
  decide

/-- Art. 4 Abs. 3 Buchst. a–f: Kumulative Notwendigkeit jedes einzelnen Kriteriums — schon der
    Ausfall der Gemeinnützigkeit (Buchst. c) oder der Insolvenzfreiheit (Buchst. d) oder der
    Unabhängigkeit (Buchst. e) oder der Website-Transparenz (Buchst. f) führt zwingend zu `.nein`. -/
theorem art4Abs3_ausfallEinzelnesKriterium_sperrt :
    erfuelltGrenzueberschreitendeKriterienArt4Abs3
      { musterOrganisationArt4Abs3 12 with keinErwerbszweck := false } = .nein ∧
    erfuelltGrenzueberschreitendeKriterienArt4Abs3
      { musterOrganisationArt4Abs3 12 with nichtInsolvent := false } = .nein ∧
    erfuelltGrenzueberschreitendeKriterienArt4Abs3
      { musterOrganisationArt4Abs3 12 with satzungszweckAnhangI := some false } = .nein ∧
    erfuelltGrenzueberschreitendeKriterienArt4Abs3
      { musterOrganisationArt4Abs3 12 with unabhaengigUndKeinWirtschaftlicherEinfluss := some false } = .nein ∧
    erfuelltGrenzueberschreitendeKriterienArt4Abs3
      { musterOrganisationArt4Abs3 12 with konfliktvermeidungsVerfahrenVorhanden := some false } = .nein ∧
    erfuelltGrenzueberschreitendeKriterienArt4Abs3
      { musterOrganisationArt4Abs3 12 with websiteTransparenzErfuellt := some false } = .nein := by
  decide

/-- Art. 4 Abs. 3: Ehrliche Offenheit bei ungeklärter Unabhängigkeit (`none`). -/
theorem art4Abs3_offeneUnabhaengigkeit_fuehrtZuOffen :
    erfuelltGrenzueberschreitendeKriterienArt4Abs3
      { musterOrganisationArt4Abs3 12 with unabhaengigUndKeinWirtschaftlicherEinfluss := none } = .offen := by
  decide

/-- Art. 4 Abs. 6 & ErwG 28: Ad-hoc benannte Einrichtungen sind **niemals** zur Erhebung
    grenzüberschreitender Verbandsklagen befugt, unabhängig von nationalen Kriterien. -/
theorem adHoc_nieGrenzueberschreitend (nat : Option Bool) (erlaubt : Bool) :
    benennungBefugtFuerKlageArt (.adHocInnerstaatlich nat erlaubt) .grenzueberschreitend = .nein := by
  rfl

/-- **Interaktions- und Abgrenzungstheorem (Art. 3 Nr. 6–7 i. V. m. Art. 4 Abs. 3, 4 und 6
    sowie ErwG 23 und 28):**
    Bewusste Anwendungsbereichsregel des Richtliniengebers (ErwG 23, ErwG 28): Eine nach
    nationalem Recht **ad hoc** für eine innerstaatliche Klage benannte Organisation (die nicht
    den einheitlichen Art.-4-Abs.-3-Kriterien für grenzüberschreitende Einrichtungen unterliegt)
    ist befugt, in ihrem Benennungsmitgliedstaat (`DE`) auch gegen einen Unternehmer mit Sitz in
    einem anderen Mitgliedstaat (`IE`) und unter Beteiligung von Verbrauchern aus mehreren
    Mitgliedstaaten zu klagen, weil die Klage aufgrund `benennungsStaat = gerichtsStaat` als
    **innerstaatliche Verbandsklage** gilt. Dieselbe Organisation ist dagegen bei einer Klage vor
    Gerichten in `IE` (`grenzueberschreitend`) ausgeschlossen.
    Hinweis: Die internationale Zuständigkeit nach der Brüssel-Ia-VO (Art. 2 Abs. 3, ErwG 21) und
    das zwingende ausdrückliche Opt-in für außerhalb des Gerichtsmitgliedstaats ansässige
    Verbraucher (Art. 9 Abs. 3) bleiben unberührt. -/
theorem adHoc_innerstaatlichGegenAuslaendischenUnternehmer_ohneArt4Abs3Kriterien :
    let klageInDE : VerbandsklageKonstellationArt3 :=
      { benennungsStaat := .DE
        gerichtsStaat := .DE
        unternehmerSitzStaat := .IE
        verbraucherAusMehrerenMitgliedstaaten := true }
    let klageInIE : VerbandsklageKonstellationArt3 :=
      { klageInDE with gerichtsStaat := .IE }
    let adHocEinrichtung : BenennungsTypArt4 :=
      .adHocInnerstaatlich (some true) true
    bestimmeVerbandsklageArt klageInDE = .innerstaatlich ∧
    bestimmeVerbandsklageArt klageInIE = .grenzueberschreitend ∧
    benennungBefugtFuerKlageArt adHocEinrichtung (bestimmeVerbandsklageArt klageInDE) = .ja ∧
    benennungBefugtFuerKlageArt adHocEinrichtung (bestimmeVerbandsklageArt klageInIE) = .nein := by
  decide

/-- Art. 5 Abs. 3: Tagesgenauer beidseitiger allgemeiner Grenzwertsatz zur 5-Jahres-Frist
    (`letztePruefung + 50000` im Format `YYYYMMDD`). -/
theorem fuenfJahre_ueberpruefung_grenze (letztePruefung stichtag : DatumZahl) :
    (stichtag ≤ letztePruefung + 50000 →
      ueberpruefungUeberfaelligArt5Abs3 letztePruefung stichtag = false) ∧
    (stichtag > letztePruefung + 50000 →
      ueberpruefungUeberfaelligArt5Abs3 letztePruefung stichtag = true) := by
  unfold ueberpruefungUeberfaelligArt5Abs3 fristEndeUeberpruefungArt5Abs3
    ueberpruefungsIntervallDatumZahlArt5Abs3
  constructor
  · intro hle
    simp [Nat.not_lt.mpr hle]
  · intro hgt
    simp [hgt]

/-- Art. 5 Abs. 3: Tagesgenaue beidseitige Grenzwerte ab Erstübermittlung `20231226` —
    `20281225` (noch fristgerecht), `20281226` (exakt 5 Jahre, noch fristgerecht),
    `20281227` (5 Jahre + 1 Tag, überfällig) sowie `20291126` (5 Jahre 11 Monate, klar überfällig). -/
theorem fuenfJahre_beidseitigeGrenzwerte :
    ueberpruefungUeberfaelligArt5Abs3 20231226 20281225 = false ∧
    ueberpruefungUeberfaelligArt5Abs3 20231226 20281226 = false ∧
    ueberpruefungUeberfaelligArt5Abs3 20231226 20281227 = true ∧
    ueberpruefungUeberfaelligArt5Abs3 20231226 20291126 = true := by
  decide

/-- Art. 5 Abs. 3 Satz 2 vs. Art. 4 Abs. 7: Lesarten-Divergenz für öffentliche Stellen, die nicht
    alle privatrechtlichen Kriterien des Art. 4 Abs. 3 erfüllen. -/
theorem oeffentlicheStelle_art5Abs3_lesartenDivergenz :
    let nichtPrivatrechtlicheKriterien : OrganisationKriterienArt4Abs3 :=
      { musterOrganisationArt4Abs3 0 with juristischePersonNachNationalemRecht := false }
    statusverlustZwingendArt5Abs3 .freigestelltVonArt4Abs3Kriterien true
      nichtPrivatrechtlicheKriterien = .nein ∧
    statusverlustZwingendArt5Abs3 .wortlautBindungAuchAnArt5Abs3 true
      nichtPrivatrechtlicheKriterien = .ja := by
  decide

/-- Art. 6 Abs. 3 vs. Art. 5 Abs. 4 Satz 3:
    1. Ohne Eintrag im Kommissionsverzeichnis (Art. 5 Abs. 1) oder bei fehlender Deckung durch den
       Satzungszweck fehlt die Klagebefugnis unter **beiden** Lesarten.
    2. Bei Eintrag im Verzeichnis, gedecktem Satzungszweck und **begründeten Bedenken** des
       Beklagten zu sonstigen Art.-4-Abs.-3-Kriterien divergieren die beiden Lesarten (`.ja` vs.
       `.offen`). -/
theorem art6Abs3_vs_art5Abs4_satzungszweckUndDivergenz (lesart : LesartArt5Abs4VsArt6Abs3) :
    grenzueberschreitendeKlagebefugnisAnerkanntArt6 lesart
      ⟨false, some true, false⟩ = .nein ∧
    grenzueberschreitendeKlagebefugnisAnerkanntArt6 lesart
      ⟨true, some false, false⟩ = .nein ∧
    grenzueberschreitendeKlagebefugnisAnerkanntArt6
      .nurWeiterleitungAnBenennungsstaat ⟨true, some true, true⟩ = .ja ∧
    grenzueberschreitendeKlagebefugnisAnerkanntArt6
      .eigenesPruefungsUndAussetzungsrechtDesGerichts ⟨true, some true, true⟩ = .offen := by
  cases lesart <;> decide

/-! ## Wave-8-Abdeckung in Anhang I und Cross-Act-Brücke zur P2B-VO Art. 14 (`X-2`) -/

/-- Anhang I (`02020L1828-20260802`) — Abdeckung der drei Wave-8-Rechtsakte:
    * **Geoblocking-VO (EU) 2018/302:** unmittelbar in Anhang I Nr. `(63)` aufgeführt (beschränkt
      auf Art. 3–5 zugunsten von Verbrauchern; Art. 6 über passive Verkaufsbeschränkungen und
      B2B-Kunden bleiben außerhalb des Anhang-I-Verbraucherschutzbereichs).
    * **Data Governance Act (EU) 2022/868:** stichtagsunabhängig **nicht** in Anhang I.
    * **P2B-VO (EU) 2019/1150:** stichtagsunabhängig **nicht** in Anhang I (reine B2B-Verordnung
      mit eigenständiger Verbandsklagebefugnis in Art. 14 P2B-VO). -/
theorem anhangI_wave8_geoblocking_dga_p2b (stichtag : DatumZahl) :
    anhangIStatusFormalisiert stichtag .geoblocking_2018_302 = .direktInAnhangI 63 ∧
    vonAnhangIErfasst stichtag .geoblocking_2018_302 = true ∧
    anhangIStatusFormalisiert stichtag .dga_2022_868 = .nichtInAnhangI ∧
    vonAnhangIErfasst stichtag .dga_2022_868 = false ∧
    anhangIStatusFormalisiert stichtag .p2b_2019_1150 = .nichtInAnhangI ∧
    vonAnhangIErfasst stichtag .p2b_2019_1150 = false :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Cross-Act-Brücke P2B-VO Art. 14 Abs. 3 vs. Verbandsklagen-RL Art. 4 Abs. 3 (`X-2`):**
    Die P2B-VO (EU) 2019/1150 ist nicht in Anhang I der Verbandsklagen-RL enthalten, sondern
    errichtet für gewerbliche Nutzer und Nutzer mit Unternehmenswebsite ein eigenständiges
    kollektives Unterlassungsklagerecht in Art. 14 P2B-VO (`EuLawLean.P2B.verbandKlagebefugtArt14`).
    Ein unmittelbarer Strukturvergleich der Benennungs- bzw. Klagebefugniskriterien zeigt zwei
    scharfe Schwellenunterschiede zugunsten der P2B-Verbände:
    1. **Keine 12-Monats-Vorbestandsschwelle in Art. 14 Abs. 3 P2B-VO:** Während Art. 4 Abs. 3
       Buchst. a RL (EU) 2020/1828 zwingend `≥ 12` Monate vorherige öffentliche Tätigkeit
       verlangt, kennt Art. 14 Abs. 3 P2B-VO (vier kumulative Kriterien: ordnungsgemäße
       Errichtung, dauerhaftes kollektives Vertretungsziel, keine Gewinnerzielungsabsicht,
       Unabhängigkeit von Drittgeldgebern samt Offenlegung nach UAbs. 2) keine Mindestbestandsdauer.
       Ein erst vor 6 Monaten (allgemein `< 12` Monaten) gegründeter Wirtschaftsverband ist daher
       unter Art. 14 Abs. 3 P2B-VO klagebefugt (`.ja`), scheitert aber an Art. 4 Abs. 3 RL (EU)
       2020/1828 (`.nein`).
    2. **Kein Insolvenzfreiheitskriterium in Art. 14 Abs. 3 P2B-VO:** Während Art. 4 Abs. 3
       Buchst. d RL (EU) 2020/1828 die Insolvenzfreiheit (`nichtInsolvent = true`) zwingend
       fordert, sieht Art. 14 Abs. 3 P2B-VO kein entsprechendes Kriterium vor; ein Verband mit
       eröffnetem Insolvenzverfahren scheitert an Art. 4 Abs. 3 RL (EU) 2020/1828 (`.nein`),
       erfüllt aber unverändert die vier Kriterien des Art. 14 Abs. 3 P2B-VO (`.ja`).
    3. **Klageziel-Kontrast:** Im Gegenzug deckt Art. 14 Abs. 1 P2B-VO ausschließlich
       Unterlassungs- und Beendigungsklagen (`.schadensersatz` -> `.nein`), während Art. 1 Abs. 2
       RL (EU) 2020/1828 sowohl Unterlassungs- als auch Abhilfeentscheidungen vorschreibt.

    *Institutionelle Parallelen (siehe auch `p2b_art14Abs7_8_vs_verbandsklagen_art6Abs3_art5Abs4_paralleleUndAsymmetrie`):*
    * **P2B Art. 14 Abs. 7 ↔ RL 2020/1828 Art. 6 Abs. 3:** Beide Normen ordnen die Bindungswirkung
      des Kommissionsverzeichnisses als abstrakten Berechtigungsnachweis an, jeweils unbeschadet des
      gerichtlichen Prüfungsrechts zum Kläger- bzw. Satzungszweck im konkreten Einzelfall.
    * **P2B Art. 14 Abs. 8 ↔ RL 2020/1828 Art. 5 Abs. 4:** Beide Normen sehen ein Überprüfungs-
      und Widerrufsverfahren durch den benennenden Mitgliedstaat auf Bedenken eines anderen
      Mitgliedstaats oder der Kommission vor; **nur** Art. 5 Abs. 4 Satz 3 RL (EU) 2020/1828 räumt
      jedoch dem beklagten Unternehmer ein ausdrückliches Einwendungsrecht im laufenden Verfahren ein. -/
theorem p2b_art14Abs3_vs_verbandsklagen_art4Abs3_kriterienDivergenz
    (l : P2B.LesartArt14Offenlegung) (stichtag : DatumZahl) (monate : Nat) (hJung : monate < 12) :
    let neuGegruendeterVerbandRL : OrganisationKriterienArt4Abs3 :=
      musterOrganisationArt4Abs3 monate
    let insolventerVerbandRL : OrganisationKriterienArt4Abs3 :=
      { musterOrganisationArt4Abs3 24 with nichtInsolvent := false }
    vonAnhangIErfasst stichtag .p2b_2019_1150 = false ∧
    P2B.verbandKlagebefugtArt14 l .beendigungOderUntersagung P2B.musterVerband = .ja ∧
    P2B.verbandKlagebefugtArt14 l .schadensersatz P2B.musterVerband = .nein ∧
    erfuelltGrenzueberschreitendeKriterienArt4Abs3 neuGegruendeterVerbandRL = .nein ∧
    erfuelltGrenzueberschreitendeKriterienArt4Abs3 (musterOrganisationArt4Abs3 6) = .nein ∧
    erfuelltGrenzueberschreitendeKriterienArt4Abs3 insolventerVerbandRL = .nein := by
  refine ⟨rfl, ?_, rfl, ?_, by decide, by decide⟩
  · cases l <;> rfl
  · exact (zwölfMonate_grenze_allgemein (musterOrganisationArt4Abs3 monate)).1 hJung

/-- **Institutionelle Parallele & Asymmetrie (`X-2`): P2B Art. 14 Abs. 7–8 ↔ Verbandsklagen-RL
    Art. 6 Abs. 3 & Art. 5 Abs. 4:**
    1. **Parallele (P2B Art. 14 Abs. 7 ↔ RL 2020/1828 Art. 6 Abs. 3):** Trotz Eintragung auf der
       Kommissionsliste (Amtsblattverzeichnis nach Art. 14 Abs. 6 P2B bzw. Verzeichnis nach Art. 5
       Abs. 1 RL 2020/1828) bleibt das angerufene Gericht in beiden Rechtsakten befugt, die
       Klagebefugnis mangels Einzelfall-Zweckdeckung zu verneinen (jeweils `.nein`), während bei
       gedecktem Zweck ohne Einwendungen die Bindungswirkung greift (jeweils `.ja`).
    2. **Asymmetrie (P2B Art. 14 Abs. 8 ↔ RL 2020/1828 Art. 5 Abs. 4 Satz 3):** Während P2B
       Art. 14 Abs. 8 ausschließlich Bedenken von Mitgliedstaaten oder der Kommission kennt (und
       das gerichtliche Prüfungsprogramm bei gelisteten Verbänden auf den Einzelfallzweck
       beschränkt bleibt), eröffnet Art. 5 Abs. 4 Satz 3 RL (EU) 2020/1828 dem beklagten
       Unternehmer ausdrücklich begründete Bedenken im Verfahren, was die Lesarten-Divergenz
       `LesartArt5Abs4VsArt6Abs3` (`.ja` vs. `.offen`) auslöst. -/
theorem p2b_art14Abs7_8_vs_verbandsklagen_art6Abs3_art5Abs4_paralleleUndAsymmetrie
    (lP2B : P2B.LesartArt14Offenlegung) (lRL : LesartArt5Abs4VsArt6Abs3) :
    let gelistetZweckOk : P2B.VerbandProfilArt14 :=
      { P2B.musterVerband with aufAmtsblattListe := true, zweckRechtfertigtEinzelfall := some true }
    let gelistetZweckFehlt : P2B.VerbandProfilArt14 :=
      { P2B.musterVerband with aufAmtsblattListe := true, zweckRechtfertigtEinzelfall := some false }
    (P2B.verbandKlagebefugtArt14 lP2B .beendigungOderUntersagung gelistetZweckOk = .ja ∧
      grenzueberschreitendeKlagebefugnisAnerkanntArt6 lRL ⟨true, some true, false⟩ = .ja) ∧
    (P2B.verbandKlagebefugtArt14 lP2B .beendigungOderUntersagung gelistetZweckFehlt = .nein ∧
      grenzueberschreitendeKlagebefugnisAnerkanntArt6 lRL ⟨true, some false, false⟩ = .nein) ∧
    (grenzueberschreitendeKlagebefugnisAnerkanntArt6
        .nurWeiterleitungAnBenennungsstaat ⟨true, some true, true⟩ = .ja ∧
      grenzueberschreitendeKlagebefugnisAnerkanntArt6
        .eigenesPruefungsUndAussetzungsrechtDesGerichts ⟨true, some true, true⟩ = .offen) := by
  cases lP2B <;> cases lRL <;> decide

end EuLawLean.Verbandsklagen
