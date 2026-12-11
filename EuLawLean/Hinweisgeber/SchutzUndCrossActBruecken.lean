import EuLawLean.Hinweisgeber.MeldekanaeleUndFristen
import EuLawLean.DSGVO.FristenUndAuskunft
import EuLawLean.DSGVO.Betroffenenrechte
import EuLawLean.DORA.GeltungUndVerhaeltnismaessigkeit
import EuLawLean.DORA.RisikoUndVorfallmeldung
import EuLawLean.NIS2.GeltungUndEinrichtungen
import EuLawLean.NIS2.RisikoUndMeldepflichten
import EuLawLean.GPSR.GeltungUndSicherheit
import EuLawLean.PSD2.GeltungUndZugang
import EuLawLean.Verbraucherrechte.GeltungUndInformation
import EuLawLean.DMA.Benennung
import EuLawLean.ePrivacy.GeltungUndVertraulichkeit
import EuLawLean.Geschaeftsgeheimnisse.BegriffUndSchranken
import EuLawLean.MiCA.GeltungUndTokenKategorien
import EuLawLean.MiCA.CaspMarktmissbrauchUndDora
import EuLawLean.Verbraucherkredit.GeltungUndAusnahmen
import EuLawLean.AIAct.GeltungUndVerbote

/-!
# Hinweisgeber-Richtlinie: Repressalienschutz, Haftung, Beweislast, Fristen und Cross-Act-Brücken (Art. 19–27 RL (EU) 2019/1937)

Rechtsakt: Richtlinie (EU) 2019/1937 des Europäischen Parlaments und des Rates vom 23. Oktober 2019
zum Schutz von Personen, die Verstöße gegen das Unionsrecht melden (konsolidierte Fassung vom
**30. 12. 2024**, `02019L1937-20241230`; Erwägungsgründe aus Amtsblatt-Erstfassung `32019L1937`).

Modelliert:
* **Art. 19 (Verbot von Repressalien):**
  - Vollständiger **15-Punkte-Katalog** der Regelbeispiele (`a`–`o`), einschließlich Androhung und
    Versuch von Repressalien gegenüber allen nach Art. 4 geschützten Personen.
* **Art. 20 (Unterstützende Maßnahmen) samt Fehlverweis-Dokumentation:**
  - Unentgeltliche Information und Beratung (Abs. 1 Buchst. a), behördliche Unterstützung einschl.
    fakultativer Schutzbescheinigung (Buchst. b), Prozesskostenhilfe (Buchst. c) sowie fakultative
    finanzielle und psychologische Hilfe (Abs. 2).
  - **Fehlverweis in Art. 20 Abs. 1 Buchst. c (in DE, EN und FR):** Der Normtext verweist für
    Prozesskostenhilfe in grenzüberschreitenden Zivilverfahren auf die **Mediations-Richtlinie
    2008/52/EG** statt auf die **Prozesskostenhilfe-Richtlinie 2003/8/EG** (kein Berichtigungsakt).
* **Art. 21 (Schutzmaßnahmen, Haftungsausschluss, Beweislastumkehr und Motivunabhängigkeit):**
  - Haftungsausschluss für die Meldung und Offenlegung (Abs. 2, vorbehaltlich Art. 3 Abs. 2–3) und
    für die Informationsbeschaffung, sofern diese keine eigenständige Straftat darstellt (Abs. 3;
    weitergehende nicht erforderliche Handlungen nach Abs. 4);
  - Immunität und Klageabweisungsrecht in Gerichtsverfahren wegen Verleumdung, Urheberrecht,
    Geheimhaltung, Datenschutz, Geschäftsgeheimnissen und Schadensersatz (Abs. 7 UAbs. 1) sowie
    Rechtmäßigkeitsfiktion nach **Art. 3 Abs. 2 RL (EU) 2016/943** für Geschäftsgeheimnisse
    (Abs. 7 UAbs. 2);
  - **Beweislastumkehr nach Art. 21 Abs. 5 mit expliziter Sprachfassungs-Lesart
    (`LesartArt21Abs5Beweislast`):** Gegenüberstellung des deutschen Wortlauts („geltend macht,
    diese Benachteiligung infolge seiner Meldung … erlitten zu haben“) mit der englischen und
    französischen Fassung (*„establishing that he or she reported … and suffered a detriment“* /
    *„établisse qu’il a effectué un signalement … et qu’il a subi un préjudice“*; vgl. ErwG 93
    mit Anscheinsbeweis / *prima facie*: EN *„demonstrates prima facie“*, FR *„démontre à
    première vue“*, DE „darlegt“, sowie die dänische Berichtigung **`32019L1937R(03)`** vom
    7. 2. 2025, ABl. L, 2025/90132, die in ErwG 93 DA das Kausalitätselement *„som følge deraf“*
    ausdrücklich streicht);
  - **Live Cross-Act-Brücke zu `EuLawLean.Geschaeftsgeheimnisse.BegriffUndSchranken`
    (Motivunabhängigkeit nach Art. 21 Abs. 7 UAbs. 2 i. V. m. ErwG 32 vs. Gemeinwohlabsicht nach
    Art. 5 Buchst. b RL (EU) 2016/943):** Im Anwendungsbereich des Art. 2 gilt die Offenlegung über
    Art. 21 Abs. 7 UAbs. 2 als nach Unionsrecht erlaubt i. S. d. Art. 3 Abs. 2 RL (EU) 2016/943
    (unabhängig vom subjektiven Motiv); außerhalb des Art. 2 gelten die Ausnahmen der
    RL (EU) 2016/943 eigenständig fort (ErwG 98), sodass Art. 5 Buchst. b RL (EU) 2016/943 verlangt,
    „sofern der Antragsgegner in der Absicht gehandelt hat, das allgemeine öffentliche Interesse zu
    schützen“.
* **Art. 22–27 (Betroffenenschutz, Sanktionen, Verzichtssperre, Verschlechterungsverbot und
  gestaffelte Umsetzungsfristen):**
  - Identitätsschutz und Verteidigungsrechte betroffener Personen (Art. 22);
  - Sanktionen gegen Behinderung, Repressalien, mutwillige Klagen und Vertraulichkeitsverstöße
    (Art. 23 Abs. 1 Buchst. a–d) sowie gegen wissentliche Falschmeldungen (Art. 23 Abs. 2);
  - Verzichtssperre einschl. Unwirksamkeit von Vorab-Schiedsvereinbarungen (Art. 24);
  - Günstigere Behandlung und Regressionsverbot (Art. 25);
  - Gestaffelte Umsetzungsfristen des Art. 26 (**`2021-12-17`** allgemein nach Abs. 1 vs.
    **`2023-12-17`** für `50–249` Arbeitnehmer im privaten Sektor nach Abs. 2 i. V. m. Art. 8
    Abs. 3 — **Übergangsfrist am `17. 12. 2023` abgelaufen**) mit expliziter
    `LesartArt26Abs2Art8Abs4` für das umstrittene Verhältnis zu Art. 8 Abs. 4 sowie isolierter
    Prüfung der deutschen Sprachauslassung in Art. 26 Abs. 2 (`LesartArt26Abs2Wortlaut`),
    ergänzt um die Kommissionsberichtstermine des Art. 27 (`2023-12-17` und `2025-12-17`).
* **Live Cross-Act-Brücken** gegen bestehende Module des Repositories:
  - `EuLawLean.Geschaeftsgeheimnisse`: Art. 21 Abs. 7 UAbs. 2 RL 2019/1937 → Art. 3 Abs. 2
    RL 2016/943 (motivunabhängige Rechtmäßigkeit) vs. Art. 5 Buchst. b RL 2016/943
    (Gemeinwohlabsicht außerhalb des Art. 2);
  - `EuLawLean.MiCA`: Art. 116 MiCA (Anwendungsbefehl) + Art. 147 MiCA (Anhang Teil I.B Ziff. xxii,
    Umsetzungsfrist `2024-12-30` nach Art. 148 Abs. 1 MiCA) im Zusammenspiel mit dem vorgezogenen
    ART/EMT-Geltungsbeginn (`2024-06-30`, Art. 149 Abs. 3 MiCA), kleinen CASP unter Art. 8 Abs. 4
    RL 2019/1937 und der Dreiteilung MiCA (Teil I.B) vs. DMA (Teil I.J) vs. KI-VO (Art. 87
    außerhalb des Anhangs);
  - `EuLawLean.Verbraucherkredit` & `EuLawLean.AIAct`: Dynamische CCD2-Nachfolge ab `2026-11-20`
    (Art. 47 UAbs. 2 und 4 CCD2) sowie Art. 87 KI-VO ab `2026-08-02` (Art. 113 KI-VO);
  - `EuLawLean.DSGVO`: Zusammenspiel von Art. 17 RL 2019/1937 (sofortige Löschpflicht offensichtlich
    irrelevanter Daten) und Art. 17 Abs. 1/3 DSGVO (Löschungssperre zugunsten laufender
    Untersuchungen und Vertraulichkeit);
  - `EuLawLean.DORA`: Finanz-Kleinstunternehmen genießen DORA-Proportionalitätserleichterungen
    (Art. 5 Abs. 3, Art. 6 Abs. 4/6 DORA), unterliegen nach Art. 8 Abs. 4 RL 2019/1937 aber der
    strikten `0`-Arbeitnehmer-Schwelle (Anhang Teil I.B / II), während DORA selbst in
    `02019L1937-20241230` nicht im Anhang aufgeführt ist;
  - `EuLawLean.NIS2`: Dynamische Nachfolge von NIS-1 zu NIS-2 am `2024-10-18` (ErwG 19, Art. 44
    NIS-2) und strukturelle Trennung zwischen unternehmensbezogener 24h/72h-Vorfallmeldung
    (Art. 23 NIS-2) und individueller Hinweisgeber-Meldung (7 Tage / 3–6 Monate);
  - `EuLawLean.GPSR`: Dynamische Nachfolge von RL 2001/95/EG zur GPSR am `2024-12-13` (Art. 50
    GPSR, ErwG 19) am Beispiel eines Verstoßes gegen Art. 16 GPSR;
  - `EuLawLean.PSD2`: Kleinst-Zahlungsdienstleister (Art. 4 Nr. 36 PSD2) bleiben nach Art. 8 Abs. 4
    (Anhang Teil I.B Ziff. ix) ohne 50-Arbeitnehmer-Befreiung;
  - `EuLawLean.Verbraucherrechte`, `EuLawLean.DMA` und `EuLawLean.ePrivacy`: Anhang-I-Brücken
    (Verbraucherschutz, explizit konsolidierter DMA in Teil I.J Ziff. iv, ePrivacy in Teil I.J
    Ziff. i).

Lesarten:
* `LesartArt21Abs5Beweislast`: `.deWortlautGeltendMachen` (DE: „geltend macht, diese
  Benachteiligung infolge seiner Meldung … erlitten zu haben“) vs. `.enFrWortlautDarlegenNachweisen`
  (EN „establishing“ / FR „établisse“ i. V. m. ErwG 93 — Anscheinsbeweis / *prima facie*: EN
  „demonstrates prima facie“, FR „démontre à première vue“, DE „darlegt“; bestätigt durch
  Berichtigung `32019L1937R(03)` vom 7. 2. 2025, die in ErwG 93 DA „som følge deraf“ streicht).
* `LesartArt26Abs2Art8Abs4`: `.art8Abs4OhneAufschub` (Teil-I.B/II-Rechtsträger profitieren auch
  bei 50–249 Arbeitnehmern nicht vom Aufschub bis `17. 12. 2023`) vs.
  `.art8Abs4MitAufschubBei50Bis249` (Art. 8 Abs. 4 hebt nur die 50er-Schwelle auf; ein privates
  Teil-I.B/II-Unternehmen mit 50–249 Arbeitnehmern fällt zugleich unter Art. 8 Abs. 3 und damit
  historisch bis `17. 12. 2023` unter Art. 26 Abs. 2). Praktisch seit `17. 12. 2023` erledigt.
* `LesartArt26Abs2Wortlaut`: `.deIsolierterWortlautOhnePrivat` (Auslassung von „des privaten
  Sektors“ im deutschen Satzteil des Art. 26 Abs. 2) vs. `.systematischMitArt8Abs3UndEnFr`
  (korrekte Bindung an den privaten Sektor über den Verweis auf Art. 8 Abs. 3 und EN/FR).
  Praktisch seit `17. 12. 2023` erledigt.

Nicht modelliert:
* Nationales Prozess-, Arbeits-, Schadensersatz- und einstweiliges Rechtsschutzrecht (Art. 21
  Abs. 6 und Abs. 8) sowie nationale Sanktionshöhen und Bußgeldkataloge (Art. 23).
* Einzelheiten der jährlichen Mitgliedstaaten-Statistiken nach Art. 27 Abs. 2.
-/

namespace EuLawLean.Hinweisgeber

open EuLawLean

/-! ## Wörtliche Zitate (`02019L1937-20241230` & `32019L1937`) -/

def art19_zitat : Zitat := zitat "02019L1937-20241230" "Art. 19"
  "Die Mitgliedstaaten ergreifen die erforderlichen Maßnahmen, um jede Form von Repressalien gegen \
  die in Artikel 4 genannten Personen, einschließlich der Androhung von Repressalien und des \
  Versuchs von Repressalien, zu untersagen; dies schließt insbesondere folgende Repressalien ein: \
  a) Suspendierung, Kündigung oder vergleichbare Maßnahmen; b) Herabstufung oder Versagung einer \
  Beförderung; c) Aufgabenverlagerung, Änderung des Arbeitsortes, Gehaltsminderung, Änderung der \
  Arbeitszeit; d) Versagung der Teilnahme an Weiterbildungsmaßnahmen; e) negative \
  Leistungsbeurteilung oder Ausstellung eines schlechten Arbeitszeugnisses; f) \
  Disziplinarmaßnahme, Rüge oder sonstige Sanktion einschließlich finanzieller Sanktionen; g) \
  Nötigung, Einschüchterung, Mobbing oder Ausgrenzung; h) Diskriminierung, benachteiligende oder \
  ungleiche Behandlung; i) Nichtumwandlung eines befristeten Arbeitsvertrags in einen \
  unbefristeten Arbeitsvertrag in Fällen, in denen der Arbeitnehmer zu Recht erwarten durfte, \
  einen unbefristeten Arbeitsvertrag angeboten zu bekommen; j) Nichtverlängerung oder vorzeitige \
  Beendigung eines befristeten Arbeitsvertrags; k) Schädigung (einschließlich Rufschädigung), \
  insbesondere in den sozialen Medien, oder Herbeiführung finanzieller Verluste (einschließlich \
  Auftrags- oder Einnahmeverluste); l) Erfassung des Hinweisgebers auf einer „schwarzen Liste“ \
  auf Basis einer informellen oder formellen sektor- oder branchenspezifischen Vereinbarung mit \
  der Folge, dass der Hinweisgeber sektor- oder branchenweit keine Beschäftigung mehr findet; m) \
  vorzeitige Kündigung oder Aufhebung eines Vertrags über Waren oder Dienstleistungen; n) Entzug \
  einer Lizenz oder einer Genehmigung; o) psychiatrische oder ärztliche Überweisungen."

/-- Art. 20 Abs. 1 Buchst. c im Primärtext (quellentextbelegter Fehlverweis auf die Mediations-RL
    2008/52/EG statt auf die Prozesskostenhilfe-RL 2003/8/EG in allen geprüften Sprachfassungen). -/
def art20_1_c : Zitat := zitat "02019L1937-20241230" "Art. 20 Abs. 1 Buchst. c"
  "Prozesskostenhilfe in Strafverfahren und in grenzüberschreitenden Zivilverfahren gemäß der \
  Richtlinie (EU) 2016/1919 und der Richtlinie 2008/52/EG des Europäischen Parlaments und des \
  Rates ( 1 ) und gemäß dem nationalen Recht Prozesskostenhilfe in weiteren Verfahren sowie zu \
  Rechtsberatung und anderer rechtlicher Hilfe."

def art21_2_bis_4 : Zitat := zitat "02019L1937-20241230" "Art. 21 Abs. 2–4"
  "(2) Unbeschadet des Artikels 3 Absätze 2 und 3 gelten Personen, die nach dieser Richtlinie \
  Informationen über Verstöße melden oder offenlegen, nicht als Personen, die eine \
  Offenlegungsbeschränkung verletzt haben, und sie können für eine solche Meldung oder Offenlegung \
  in keiner Weise haftbar gemacht werden, sofern sie hinreichenden Grund zu der Annahme hatten, \
  dass die Meldung oder Offenlegung der Information notwendig war, um einen Verstoß gemäß dieser \
  Richtlinie aufzudecken. \
  (3) Hinweisgeber können nicht für die Beschaffung der oder den Zugriff auf Informationen, die \
  gemeldet oder offengelegt wurden, haftbar gemacht werden, sofern die Beschaffung oder der \
  Zugriff nicht als solche bzw. solcher eine eigenständige Straftat dargestellt haben. Im Fall, \
  dass die Beschaffung oder der Zugriff eine eigenständige Straftat darstellen, unterliegt die \
  strafrechtliche Haftung weiterhin dem nationalen Recht. \
  (4) Jede weitere mögliche Haftung des Hinweisgebers aufgrund von Handlungen oder Unterlassungen, \
  die nicht mit der Meldung oder Offenlegung in Zusammenhang stehen oder für die Aufdeckung eines \
  Verstoßes nach dieser Richtlinie nicht erforderlich sind, unterliegt weiterhin dem geltenden \
  Unionsrecht oder nationalem Recht."

def art21_5 : Zitat := zitat "02019L1937-20241230" "Art. 21 Abs. 5"
  "In Verfahren vor einem Gericht oder einer anderen Behörde, die sich auf eine vom Hinweisgeber \
  erlittene Benachteiligung beziehen und in denen der Hinweisgeber geltend macht, diese \
  Benachteiligung infolge seiner Meldung oder der Offenlegung erlitten zu haben, wird vermutet, \
  dass die Benachteiligung eine Repressalie für die Meldung oder Offenlegung war. In diesen Fällen \
  obliegt es der Person, die die benachteiligende Maßnahme ergriffen hat, zu beweisen, dass diese \
  Maßnahme auf hinreichend gerechtfertigten Gründen basierte."

def art21_7 : Zitat := zitat "02019L1937-20241230" "Art. 21 Abs. 7"
  "In Gerichtsverfahren, einschließlich privatrechtlicher, öffentlich-rechtlicher oder \
  arbeitsrechtlicher Gerichtsverfahren wegen Verleumdung, Verletzung des Urheberrechts, Verletzung \
  der Geheimhaltungspflicht, Verstoßes gegen Datenschutzvorschriften, Offenlegung von \
  Geschäftsgeheimnissen sowie Schadensersatzverfahren, können die in Artikel 4 genannten Personen \
  aufgrund von Meldungen oder von Offenlegungen im Einklang mit dieser Richtlinie in keiner Weise \
  haftbar gemacht werden. Diese Personen haben das Recht, unter Verweis auf die betreffende \
  Meldung oder Offenlegung die Abweisung der Klage zu beantragen, sofern sie hinreichenden Grund \
  zu der Annahme hatten, dass die Meldung oder Offenlegung notwendig war, um einen Verstoß gemäß \
  dieser Richtlinie aufzudecken. \
  Wenn eine Person Informationen über in den Anwendungsbereich dieser Richtlinie fallende Verstöße \
  meldet oder offenlegt, die Geschäftsgeheimnisse beinhalten, und wenn diese Person die \
  Bedingungen dieser Richtlinie erfüllt, gilt diese Meldung oder Offenlegung als rechtmäßig im \
  Sinne von Artikel 3 Absatz 2 der Richtlinie (EU) 2016/943."

def art22_1_bis_3 : Zitat := zitat "02019L1937-20241230" "Art. 22 Abs. 1–3"
  "(1) Die Mitgliedstaaten stellen gemäß der Charta sicher, dass betroffene Personen ihr Recht auf \
  einen wirksamen Rechtsbehelf und auf ein faires Gerichtsverfahren und die Wahrung der \
  Unschuldsvermutung sowie ihre Verteidigungsrechte, einschließlich des Rechts auf Anhörung und \
  des Rechts auf Einsicht in ihre Akte, in vollem Umfang ausüben können. \
  (2) Die zuständigen Behörden stellen im Einklang mit dem nationalen Recht sicher, dass die \
  Identität betroffener Personen während der Dauer einer durch die Meldung oder Offenlegung \
  ausgelösten Untersuchung geschützt bleibt. \
  (3) Die in den Artikeln 12, 17 und 18 festgelegten Regeln über den Schutz der Identität von \
  Hinweisgebern gelten auch für den Schutz der Identität betroffener Personen."

def art23_1_bis_2 : Zitat := zitat "02019L1937-20241230" "Art. 23 Abs. 1–2"
  "(1) Die Mitgliedstaaten legen wirksame, angemessene und abschreckende Sanktionen für \
  natürliche oder juristische Personen fest, die a) Meldungen behindern oder zu behindern \
  versuchen; b) Repressalien gegen die in Artikel 4 genannten Personen ergreifen; c) mutwillige \
  Gerichtsverfahren gegen die in Artikel 4 genannten Personen anstrengen; d) gegen die Pflicht \
  gemäß Artikel 16 verstoßen, die Vertraulichkeit der Identität von Hinweisgebern zu wahren. \
  (2) Die Mitgliedstaaten legen wirksame, angemessene und abschreckende Sanktionen für \
  Hinweisgeber fest, denen nachgewiesen wird, dass sie wissentlich falsche Informationen gemeldet \
  oder offengelegt haben. Die Mitgliedstaaten sehen auch Maßnahmen entsprechend dem nationalem \
  Recht zur Wiedergutmachung von Schäden vor, die durch diese Meldungen oder Offenlegungen \
  entstanden sind."

def art24_zitat : Zitat := zitat "02019L1937-20241230" "Art. 24"
  "Die Mitgliedstaaten stellen sicher, dass die in dieser Richtlinie vorgesehenen Rechte und \
  Rechtsbehelfe nicht aufgrund einer Beschäftigungsvereinbarung, -bestimmung, -art oder \
  -bedingung, einschließlich einer Vorab-Schiedsvereinbarung, aufgehoben oder eingeschränkt werden \
  können."

def art25_1_bis_2 : Zitat := zitat "02019L1937-20241230" "Art. 25 Abs. 1–2"
  "(1) Die Mitgliedstaaten können unbeschadet der Artikel 22 und Artikel 23 Absatz 2 für die Rechte \
  von Hinweisgebern günstigere Bestimmungen als die in dieser Richtlinie festgelegten Bestimmungen \
  einführen oder beibehalten. \
  (2) Die Umsetzung dieser Richtlinie darf unter keinen Umständen als Rechtfertigung dafür dienen, \
  das von den Mitgliedstaaten bereits garantierte Schutzniveau in den von dieser Richtlinie \
  erfassten Bereichen abzusenken."

def art26_1_bis_2 : Zitat := zitat "02019L1937-20241230" "Art. 26 Abs. 1–2"
  "(1) Die Mitgliedstaaten setzen die Rechts- und Verwaltungsvorschriften in Kraft, die \
  erforderlich sind, um dieser Richtlinie bis zum 17. Dezember 2021 nachzukommen. \
  (2) Abweichend von Absatz 1 setzen die Mitgliedstaaten hinsichtlich juristischer Personen mit \
  50 bis 249 Arbeitnehmern bis zum 17. Dezember 2023 die Rechts- und Verwaltungsvorschriften in \
  Kraft, die erforderlich sind, um der Verpflichtung nach Artikel 8 Absatz 3, interne Meldekanäle \
  einzurichten, nachzukommen."

def art27_1 : Zitat := zitat "02019L1937-20241230" "Art. 27 Abs. 1"
  "Auf der Grundlage der übermittelten Informationen legt die Kommission dem Europäischen \
  Parlament und dem Rat bis zum 17. Dezember 2023 einen Bericht über die Umsetzung und Anwendung \
  dieser Richtlinie vor."

def art27_3 : Zitat := zitat "02019L1937-20241230" "Art. 27 Abs. 3"
  "Die Kommission legt dem Europäischen Parlament und dem Rat bis zum 17. Dezember 2025 einen \
  Bericht vor, in dem sie unter Berücksichtigung ihres gemäß Absatz 1 vorgelegten Berichts und der \
  von den Mitgliedstaaten gemäß Absatz 2 übermittelten Statistiken die Auswirkungen der von den \
  Mitgliedstaaten zur Umsetzung dieser Richtlinie erlassenen nationalen Rechtsvorschriften bewertet."

def erwg93 : Zitat := zitat "32019L1937" "ErwG 93"
  "Wenn ein Hinweisgeber daher darlegt, dass er Verstöße im Einklang mit dieser Richtlinie \
  gemeldet oder offengelegt und eine Benachteiligung erfahren hat, sollte die Beweislast auf die \
  Person übergehen, die die Benachteiligung vorgenommen hat, d. h. diese sollte dann nachweisen \
  müssen, dass ihr Vorgehen in keiner Weise mit der erfolgten Meldung oder Offenlegung in \
  Verbindung stand."

def erwg98 : Zitat := zitat "32019L1937" "ErwG 98"
  "Sind diese Bedingungen erfüllt, so ist die Offenlegung von Geschäftsgeheimnissen als nach dem \
  Unionsrecht erlaubt im Sinne von Artikel 3 Absatz 2 der Richtlinie (EU) 2016/943 zu betrachten. \
  Überdies sollten beide Richtlinien als einander ergänzend betrachtet werden, und die in der \
  Richtlinie (EU) 2016/943 vorgesehenen zivilrechtlichen Schutzmaßnahmen, Verfahren und \
  Rechtsbehelfe sowie Ausnahmen sollten weiterhin immer dann gelten, wenn eine Offenlegung von \
  Geschäftsgeheimnissen nicht in den Anwendungsbereich der vorliegenden Richtlinie fällt."

def rl2016_943_art3_2 : Zitat := zitat "32016L0943" "Art. 3 Abs. 2 RL (EU) 2016/943"
  "Der Erwerb, die Nutzung oder die Offenlegung eines Geschäftsgeheimnisses gilt insofern als \
  rechtmäßig, als der Erwerb, die Nutzung oder die Offenlegung durch Unionsrecht oder nationales \
  Recht vorgeschrieben oder erlaubt ist."

def rl2016_943_art5_b : Zitat := zitat "32016L0943" "Art. 5 Buchst. b RL (EU) 2016/943"
  "zur Aufdeckung eines beruflichen oder sonstigen Fehlverhaltens oder einer illegalen Tätigkeit, \
  sofern der Antragsgegner in der Absicht gehandelt hat, das allgemeine öffentliche Interesse zu \
  schützen;"

def mica_art116 : Zitat := zitat "02023R1114-20240109" "Art. 116 MiCA"
  "Für die Meldung von Verstößen gegen diese Verordnung und den Schutz von Personen, die solche \
  Verstöße melden, gilt die Richtlinie (EU) 2019/1937."

def mica_art147 : Zitat := zitat "02023R1114-20240109" "Art. 147 MiCA"
  "In Teil I.B des Anhangs der Richtlinie (EU) 2019/1937 wird folgende Nummer angefügt: „xxii) \
  Verordnung (EU) 2023/1114 des Europäischen Parlaments und des Rates vom 31. Mai 2023 über \
  Märkte für Kryptowerte und zur Änderung der Verordnungen (EU) Nr. 1093/2010 und (EU) \
  Nr. 1095/2010 sowie der Richtlinien 2013/36/EU und (EU) 2019/1937 (ABl. L 150 vom 9.6.2023, \
  S. 40).“"

def mica_art148_1 : Zitat := zitat "02023R1114-20240109" "Art. 148 Abs. 1 MiCA"
  "Die Mitgliedstaaten erlassen und veröffentlichen bis zum 30. Dezember 2024 die Rechts- und \
  Verwaltungsvorschriften an, die erforderlich sind, um den Artikeln 146 und 147 nachzukommen."

def ccd2_art47 : Zitat := zitat "02023L2225-20231030" "Art. 47 CCD2"
  "Die Richtlinie 2008/48/EG wird mit Wirkung vom 20. November 2026 aufgehoben. Ungeachtet des \
  Unterabsatzes 1 gilt für Kreditverträge, die am 20. November 2026 bestehen, bis zu deren \
  Beendigung weiter die Richtlinie 2008/48/EG. Die Artikel 23 und 24, Artikel 25 Absatz 1 Satz 2 \
  und Absatz 2 sowie die Artikel 28 und 39 der vorliegenden Richtlinie gelten jedoch für alle am \
  20. November 2026 bestehenden unbefristeten Kreditverträge. Bezugnahmen auf die aufgehobene \
  Richtlinie gelten als Bezugnahmen auf die vorliegende Richtlinie und sind nach Maßgabe der \
  Entsprechungstabelle in Anhang IV zu lesen."

/-! ## Verbot von Repressalien (Art. 19) und Unterstützungsmaßnahmen (Art. 20) -/

/-- Alle 15 Regelbeispiele verbotener Repressalien nach Art. 19 Buchst. a bis o. -/
inductive RepressalienFormArt19 where
  /-- a) Suspendierung, Kündigung oder vergleichbare Maßnahmen. -/
  | suspendierungOderKuendigung
  /-- b) Herabstufung oder Versagung einer Beförderung. -/
  | herabstufungOderBefoerderungVersagt
  /-- c) Aufgabenverlagerung, Arbeitsort, Gehaltsminderung, Arbeitszeit. -/
  | aufgabenGehaltArbeitszeitAenderung
  /-- d) Versagung der Teilnahme an Weiterbildungsmaßnahmen. -/
  | weiterbildungVersagt
  /-- e) Negative Leistungsbeurteilung oder schlechtes Arbeitszeugnis. -/
  | negativeBeurteilungOderZeugnis
  /-- f) Disziplinarmaßnahme, Rüge oder finanzielle Sanktion. -/
  | disziplinarmassnahmeOderSanktion
  /-- g) Nötigung, Einschüchterung, Mobbing oder Ausgrenzung. -/
  | noetigungMobbingAusgrenzung
  /-- h) Diskriminierung, benachteiligende oder ungleiche Behandlung. -/
  | diskriminierungOderBenachteiligung
  /-- i) Nichtumwandlung eines befristeten Arbeitsvertrags bei berechtigter Erwartung. -/
  | nichtumwandlungBefristung
  /-- j) Nichtverlängerung oder vorzeitige Beendigung eines befristeten Arbeitsvertrags. -/
  | nichtverlaengerungBefristung
  /-- k) Schädigung einschl. Rufschädigung oder finanzieller Verluste. -/
  | rufOderFinanzschaedigung
  /-- l) Erfassung auf einer „schwarzen Liste“ (sektor- oder branchenweit). -/
  | schwarzeListe
  /-- m) Vorzeitige Kündigung oder Aufhebung eines Waren- oder Dienstleistungsvertrags. -/
  | vertragskuendigungWarenDienste
  /-- n) Entzug einer Lizenz oder Genehmigung. -/
  | lizenzOderGenehmigungsentzug
  /-- o) Psychiatrische oder ärztliche Überweisungen. -/
  | psychiatrischeOderAerztlicheUeberweisung
deriving DecidableEq, Repr

namespace RepressalienFormArt19

def alle : List RepressalienFormArt19 :=
  [ suspendierungOderKuendigung, herabstufungOderBefoerderungVersagt,
    aufgabenGehaltArbeitszeitAenderung, weiterbildungVersagt,
    negativeBeurteilungOderZeugnis, disziplinarmassnahmeOderSanktion,
    noetigungMobbingAusgrenzung, diskriminierungOderBenachteiligung,
    nichtumwandlungBefristung, nichtverlaengerungBefristung,
    rufOderFinanzschaedigung, schwarzeListe, vertragskuendigungWarenDienste,
    lizenzOderGenehmigungsentzug, psychiatrischeOderAerztlicheUeberweisung ]

theorem alle_laenge : alle.length = 15 := rfl

theorem alle_nodup : alle.Nodup := by decide

theorem mem_alle (r : RepressalienFormArt19) : r ∈ alle := by
  cases r <;> decide

end RepressalienFormArt19

/-- Stadium einer Repressalie nach Art. 19: vollendete Maßnahme, Androhung oder Versuch sind
    gleichermaßen verboten. -/
inductive RepressalienStadiumArt19 where
  | vollendet
  | androhung
  | versuch
deriving DecidableEq, Repr

/-- Prüfung des Repressalienverbots nach Art. 19 i. V. m. Art. 4 und Art. 6. -/
def repressalieVerbotenArt19
    (betroffenePerson : PersonenKategorieArt4)
    (beruflicherKontext : Option Bool)
    (schutzNachArt6 : Ergebnis)
    (_form : RepressalienFormArt19)
    (_stadium : RepressalienStadiumArt19)
    (durchMeldungAusgeloest : Option Bool) : Ergebnis :=
  ergebnisUnd
    (ergebnisUnd (persoenlichErfasstArt4 betroffenePerson beruflicherKontext) schutzNachArt6)
    (vonOption durchMeldungAusgeloest)

/-- Status der drei Kern-Unterstützungsmaßnahmen nach Art. 20 Abs. 1 Buchst. a–c. -/
structure UnterstuetzungLageArt20 where
  /-- Abs. 1 Buchst. a: Kostenlose, leicht zugängliche Information und Beratung. -/
  informationUndBeratungKostenlos : Bool
  /-- Abs. 1 Buchst. b: Wirksame Unterstützung durch zuständige Behörden. -/
  behoerdlicheUnterstuetzung : Bool
  /-- Abs. 1 Buchst. c: Prozesskostenhilfe in Straf- und grenzüberschreitenden Zivilverfahren. -/
  prozesskostenhilfeGewaehrt : Bool
deriving DecidableEq, Repr

/-- Erfüllung der Mindest-Unterstützungsmaßnahmen nach Art. 20 Abs. 1. -/
def unterstuetzungKonformArt20 (u : UnterstuetzungLageArt20) : Bool :=
  u.informationUndBeratungKostenlos && u.behoerdlicheUnterstuetzung && u.prozesskostenhilfeGewaehrt

/-- Dokumentation des unionsrechtlichen Fehlverweises in Art. 20 Abs. 1 Buchst. c (in DE, EN und FR):
    Zitiert wird die Mediations-RL 2008/52/EG statt der Prozesskostenhilfe-RL 2003/8/EG.
    Hinweis: Reine Primärtext-Erfassung als gesetzte Konstante (quellentextbelegter Befund, kein
    eigenständiger formaler Ableitungsbeweis über den Normtext hinaus). -/
inductive VerweisQualitaetArt20Abs1c where
  /-- Wörtlicher Verweis auf RL 2008/52/EG (Mediation — enthält keine Prozesskostenhilferegeln!). -/
  | fehlverweisAufMediationsRL2008_52
  /-- Gemeinter Rechtsakt für grenzüberschreitende Zivil-Prozesskostenhilfe: RL 2003/8/EG. -/
  | sachlichEinschlaegigProzesskostenhilfeRL2003_8
deriving DecidableEq, Repr

/-- Direkte Erfassung des im Primärtext (`art20_1_c`) enthaltenen Wortlautverweises. -/
def art20Abs1cWortlautVerweis : VerweisQualitaetArt20Abs1c := .fehlverweisAufMediationsRL2008_52

/-! ## Schutzmaßnahmen, Haftungsausschluss, Beweislastumkehr und Motivunabhängigkeit (Art. 21) -/

/-- Sachverhaltslage für den Haftungsausschluss nach Art. 21 Abs. 2, 3, 4 und 7. -/
structure HaftungsLageArt21 where
  /-- Person fällt unter Art. 4 und genießt Schutz nach Art. 6 Abs. 1. -/
  schutzVoraussetzungenErfuellt : Ergebnis
  /-- Vorbehalt nach Art. 3 Abs. 2–3 („Unbeschadet des Artikels 3 Absätze 2 und 3“ in Art. 21
      Abs. 2; Ausschluss nach Abs. 2 Satz 2 bzw. Unberührtheitsklauseln nach Abs. 2 Satz 1 und
      Abs. 3). -/
  keineArt3Abs2Abs3Sperre : Ergebnis
  /-- Art. 21 Abs. 2 & Abs. 7: Hinreichender Grund zur Annahme, dass Meldung oder Offenlegung
      notwendig war, um einen Verstoß nach dieser Richtlinie aufzudecken. -/
  hinreichenderGrundNotwendigkeit : Option Bool
  /-- Art. 21 Abs. 3: Stellte die Informationsbeschaffung oder der Zugriff als solche eine
      eigenständige Straftat dar (z. B. Hacking oder Hausfriedensbruch, ErwG 92)? -/
  beschaffungEigenstaendigeStraftat : Option Bool := some false
deriving DecidableEq, Repr

/-- Art. 21 Abs. 2 und Abs. 7 UAbs. 1: Umfassender Haftungsausschluss für die Meldung oder
    Offenlegung selbst (einschl. Verleumdung, Urheberrecht, Geheimhaltung, Datenschutz und
    Geschäftsgeheimnisse) sowie Klageabweisungsrecht. -/
def haftungsausschlussMeldungArt21Abs2Und7 (h : HaftungsLageArt21) : Ergebnis :=
  ergebnisUnd
    (ergebnisUnd h.schutzVoraussetzungenErfuellt h.keineArt3Abs2Abs3Sperre)
    (vonOption h.hinreichenderGrundNotwendigkeit)

/-- Art. 21 Abs. 3: Haftungsausschluss für die Beschaffung der oder den Zugriff auf die gemeldeten
    Informationen; greift NICHT für die strafrechtliche Haftung bei eigenständiger Straftat. -/
def haftungsausschlussBeschaffungArt21Abs3 (h : HaftungsLageArt21) : Ergebnis :=
  ergebnisUnd h.schutzVoraussetzungenErfuellt
    (ergebnisNicht (vonOption h.beschaffungEigenstaendigeStraftat))

/-- Sprachfassungs-Lesarten zur Auslösung der Beweislastumkehr in **Art. 21 Abs. 5**:
    * `.deWortlautGeltendMachen`: Deutscher Wortlaut („und in denen der Hinweisgeber geltend macht,
      diese Benachteiligung infolge seiner Meldung oder der Offenlegung erlitten zu haben“).
    * `.enFrWortlautDarlegenNachweisen`: Englischer und französischer Wortlaut (*„subject to that
      person establishing that he or she reported or made a public disclosure and suffered a
      detriment“* / *„sous réserve que celui-ci établisse qu’il a effectué un signalement … et qu’il
      a subi un préjudice“*, i. V. m. ErwG 93, der einen Anscheinsbeweis / *prima facie* genügen
      lässt: EN *„demonstrates prima facie“*, FR *„démontre à première vue“*, DE „darlegt“;
      bestätigt durch die dänische Berichtigung **`32019L1937R(03)`** vom 7. 2. 2025, ABl. L,
      2025/90132, die in ErwG 93 DA das Kausalitätselement *„som følge deraf“* streicht). -/
inductive LesartArt21Abs5Beweislast where
  | deWortlautGeltendMachen
  | enFrWortlautDarlegenNachweisen
deriving DecidableEq, Repr

/-- Sachverhaltslage für die Beweislastumkehr nach Art. 21 Abs. 5. -/
structure BeweislastLageArt21Abs5 where
  /-- Hat der Hinweisgeber nachgewiesen bzw. *prima facie* dargelegt (Art. 21 Abs. 5 EN
      „establishing“ / FR „établisse“; ErwG 93 EN „demonstrates prima facie“ / FR „démontre à
      première vue“ / DE „darlegt“), eine Meldung/Offenlegung erstattet und eine Benachteiligung
      erlitten zu haben? -/
  meldungUndBenachteiligungNachgewiesen : Bool
  /-- Hat der Hinweisgeber (zumindest behauptend) geltend gemacht, die Benachteiligung sei
      infolge der Meldung/Offenlegung eingetreten (DE „geltend macht … infolge“)? -/
  kausalitaetGeltendGemacht : Bool
  /-- Hat die benachteiligende Person bewiesen, dass die Maßnahme auf hinreichend
      gerechtfertigten Gründen basierte (Art. 21 Abs. 5 Satz 2)? -/
  gegenbeweisGerechtfertigteGruende : Option Bool
deriving DecidableEq, Repr

/-- Greift die gesetzliche Repressalienvermutung des Art. 21 Abs. 5 Satz 1 unter der jeweiligen
    Sprachfassungs-Lesart? -/
def vermutungAusgeloestArt21Abs5 (l : LesartArt21Abs5Beweislast) (b : BeweislastLageArt21Abs5) :
    Bool :=
  match l with
  | .deWortlautGeltendMachen => b.kausalitaetGeltendGemacht
  | .enFrWortlautDarlegenNachweisen => b.meldungUndBenachteiligungNachgewiesen

/-- Abschließendes Ergebnis der Beweislastprüfung nach Art. 21 Abs. 5 Satz 1–2:
    * Ist die Vermutung ausgelöst, gilt die Benachteiligung als Repressalie (`.ja`), sofern die
      benachteiligende Person keinen Gegenbeweis hinreichend gerechtfertigter Gründe führt (`.nein`
      bei geglücktem Gegenbeweis; `.offen` bei ungeklärter Beweiswürdigung).
    * Greift die Vermutung nicht, trägt der Hinweisgeber die reguläre Darlegungs- und Beweislast
      (`.offen`). -/
def repressalieNachBeweislastArt21Abs5 (l : LesartArt21Abs5Beweislast)
    (b : BeweislastLageArt21Abs5) : Ergebnis :=
  if !vermutungAusgeloestArt21Abs5 l b then .offen
  else ergebnisNicht (vonOption b.gegenbeweisGerechtfertigteGruende)

/-- Motiv des Hinweisgebers bei der Meldung oder Offenlegung (ErwG 32 RL (EU) 2019/1937 vs.
    Art. 5 Buchst. b Geschäftsgeheimnis-RL (EU) 2016/943). -/
inductive MeldeMotiv where
  /-- Schutz des allgemeinen öffentlichen Interesses. -/
  | schutzDesGemeinwohls
  /-- Persönliche Vergeltung oder Konflikt mit dem Arbeitgeber. -/
  | persoenlicheVergeltung
  /-- Wirtschaftliches Eigeninteresse (ohne wissentliche Falschmeldung). -/
  | wirtschaftlichesEigeninteresse
  /-- Gemischtes Motiv. -/
  | gemischtesMotiv
deriving DecidableEq, Repr

/-- Übersetzung des subjektiven `MeldeMotiv` in das Tatbestandsmerkmal der Gemeinwohlabsicht
    nach Art. 5 Buchst. b RL (EU) 2016/943 („sofern der Antragsgegner in der Absicht gehandelt
    hat, das allgemeine öffentliche Interesse zu schützen“). -/
def gemeinwohlAbsichtFuerRL2016_943Art5b : MeldeMotiv → Option Bool
  | .schutzDesGemeinwohls => some true
  | .persoenlicheVergeltung | .wirtschaftlichesEigeninteresse => some false
  | .gemischtesMotiv => none

/-- Art. 21 Abs. 7 UAbs. 2 i. V. m. ErwG 32 RL (EU) 2019/1937 → Live-Brücke zu
    `EuLawLean.Geschaeftsgeheimnisse.handlungRechtmaessigArt3Abs2` (Art. 3 Abs. 2 RL (EU) 2016/943):
    Im sachlichen Anwendungsbereich des Art. 2 und bei erfüllten Schutz- und Notwendigkeits-
    voraussetzungen gilt die Meldung oder Offenlegung eines Geschäftsgeheimnisses kraft Unionsrechts
    als erlaubt i. S. d. Art. 3 Abs. 2 RL (EU) 2016/943 — unabhängig vom subjektiven Motiv
    (ErwG 32 Satz 5). -/
def geschaeftsgeheimnisRechtmaessigViaArt3Abs2RL2016_943
    (imSachlichenBereichArt2 : Bool)
    (h : HaftungsLageArt21) : Ergebnis :=
  let erlaubnisRL1937 : Option Bool :=
    if !imSachlichenBereichArt2 then some false
    else
      match haftungsausschlussMeldungArt21Abs2Und7 h with
      | .ja => some true
      | .nein => some false
      | .offen => none
  EuLawLean.Geschaeftsgeheimnisse.handlungRechtmaessigArt3Abs2 erlaubnisRL1937

/-- Live-Brücke zu `EuLawLean.Geschaeftsgeheimnisse.ausnahmeWhistleblowingArt5b` (Art. 5 Buchst. b
    RL (EU) 2016/943 i. V. m. ErwG 98 RL (EU) 2019/1937):
    Außerhalb des sachlichen Anwendungsbereichs der Hinweisgeber-RL (EU) 2019/1937 gelten die
    Schutzmaßnahmen und Ausnahmen der Geschäftsgeheimnis-RL eigenständig fort; dort verlangt
    Art. 5 Buchst. b RL (EU) 2016/943 wörtlich: „zur Aufdeckung eines beruflichen oder sonstigen
    Fehlverhaltens oder einer illegalen Tätigkeit, sofern der Antragsgegner in der Absicht
    gehandelt hat, das allgemeine öffentliche Interesse zu schützen“. -/
def geschaeftsgeheimnisAusnahmeArt5bRL2016_943
    (aufdeckungFehlverhalten : Option Bool)
    (motiv : MeldeMotiv) : Ergebnis :=
  EuLawLean.Geschaeftsgeheimnisse.ausnahmeWhistleblowingArt5b
    { meinungsUndMedienfreiheit := some false
      whistleblowingFehlverhaltenOderIllegal := aufdeckungFehlverhalten
      whistleblowingAbsichtOeffentlichesInteresse := gemeinwohlAbsichtFuerRL2016_943Art5b motiv
      arbeitnehmerAnVertreterRechtmaessig := some false
      arbeitnehmerOffenlegungErforderlich := some false
      anerkanntesLegitimesInteresse := some false }

/-- Direkte Gegenüberstellung der beiden Unionsrechtsakte für dieselbe Geschäftsgeheimnis-
    Offenlegung unter Geheimhaltungspflicht (`verstossGeheimhaltungspflicht := some true`):
    Liefert das Tripel:
    1. Rechtmäßigkeit über Art. 21 Abs. 7 UAbs. 2 RL (EU) 2019/1937 → Art. 3 Abs. 2 RL (EU) 2016/943
       (`handlungRechtmaessigArt3Abs2`);
    2. Rechtswidrigkeit der Offenlegung nach Art. 4 Abs. 3 i. V. m. Art. 3 Abs. 2 RL (EU) 2016/943
       (`nutzungOderOffenlegungRechtswidrigArt4Abs3`);
    3. Greifen der eigenständigen Whistleblowing-Ausnahme nach Art. 5 Buchst. b RL (EU) 2016/943
       (`ausnahmeWhistleblowingArt5b`, maßgeblich außerhalb des Art. 2 RL (EU) 2019/1937). -/
def geschaeftsgeheimnisBrueckeRL2019_1937VsRL2016_943
    (imSachlichenBereichArt2 : Bool)
    (h : HaftungsLageArt21)
    (aufdeckungFehlverhalten : Option Bool)
    (motiv : MeldeMotiv) : Ergebnis × Ergebnis × Ergebnis :=
  let art3Abs2Erlaubnis := geschaeftsgeheimnisRechtmaessigViaArt3Abs2RL2016_943 imSachlichenBereichArt2 h
  let erlaubnisOpt : Option Bool :=
    match art3Abs2Erlaubnis with
    | .ja => some true
    | .nein => some false
    | .offen => none
  let rechtswidrigArt4Abs3 :=
    EuLawLean.Geschaeftsgeheimnisse.nutzungOderOffenlegungRechtswidrigArt4Abs3
      { zustimmungInhaber := false
        gesetzlichErlaubtArt3Abs2 := erlaubnisOpt
        rechtswidrigErworben := .nein
        verstossGeheimhaltungspflicht := some true
        verstossNutzungsbeschraenkung := some false }
  let ausnahmeArt5b := geschaeftsgeheimnisAusnahmeArt5bRL2016_943 aufdeckungFehlverhalten motiv
  (art3Abs2Erlaubnis, rechtswidrigArt4Abs3, ausnahmeArt5b)

/-! ## Sanktionen (Art. 23), Verzichtssperre (Art. 24), Verschlechterungsverbot (Art. 25),
    Umsetzungsfristen (Art. 26) und Berichte (Art. 27) -/

/-- Sanktionstatbestände nach Art. 23 Abs. 1 Buchst. a–d und Abs. 2. -/
inductive SanktionsTatbestandArt23 where
  /-- Abs. 1 Buchst. a: Behinderung oder versuchte Behinderung von Meldungen. -/
  | meldebehinderung
  /-- Abs. 1 Buchst. b: Ergreifen von Repressalien gegen Art.-4-Personen. -/
  | repressalie
  /-- Abs. 1 Buchst. c: Anstrengen mutwilliger Gerichtsverfahren (SLAPP). -/
  | mutwilligesGerichtsverfahren
  /-- Abs. 1 Buchst. d: Verstoß gegen die Vertraulichkeitspflicht nach Art. 16. -/
  | vertraulichkeitsverstoss
  /-- Abs. 2: Nachweislich wissentlich falsche Meldung oder Offenlegung durch Hinweisgeber. -/
  | wissentlicheFalschmeldung
deriving DecidableEq, Repr

/-- Sanktionspflicht der Mitgliedstaaten nach Art. 23 Abs. 1–2 (wirksam, angemessen, abschreckend). -/
def sanktionErforderlichArt23 (t : SanktionsTatbestandArt23)
    (tatbestandNachgewiesen : Option Bool) : Ergebnis :=
  let _ := t
  vonOption tatbestandNachgewiesen

/-- Art. 24: Vereinbarungen, die Rechte oder Rechtsbehelfe dieser Richtlinie aufheben oder
    einschränken (einschl. Vorab-Schiedsvereinbarungen), sind unwirksam (`false`). -/
def verzichtsOderSchiedsklauselWirksamArt24 (schraenktRLRechteEin : Bool) : Bool :=
  !schraenktRLRechteEin

/-- Art. 25 Abs. 1–2: Zulässigkeit nationaler Abweichungen (günstiger für Hinweisgeber zulässig
    unbeschadet Art. 22 und Art. 23 Abs. 2; Absenkung des bisherigen Schutzniveaus stets verboten). -/
def nationaleRegelungZulaessigArt25
    (senktBisherigesSchutzniveauAb : Bool)
    (beeintraechtigtArt22OderArt23Abs2 : Bool)
    (guenstigerAlsRLMindeststandard : Option Bool) : Ergebnis :=
  if senktBisherigesSchutzniveauAb || beeintraechtigtArt22OderArt23Abs2 then .nein
  else vonOption guenstigerAlsRLMindeststandard

/-- Art. 26 Abs. 1: Allgemeine Umsetzungsfrist (`17. Dezember 2021`). -/
def stichtagUmsetzungAllgemein : DatumZahl := 20211217

/-- Art. 26 Abs. 2: Aufgeschobene Umsetzungsfrist für interne Meldekanäle nach Art. 8 Abs. 3 bei
    `50–249` Arbeitnehmern im privaten Sektor (`17. Dezember 2023`). -/
def stichtagUmsetzung50Bis249 : DatumZahl := 20231217

/-- Art. 27 Abs. 1: Erster Kommissionsbericht über Umsetzung und Anwendung (`17. Dezember 2023`). -/
def stichtagKommissionsberichtArt27Abs1 : DatumZahl := 20231217

/-- Art. 27 Abs. 3: Bewertungsbericht der Kommission (`17. Dezember 2025`). -/
def stichtagKommissionsbewertungArt27Abs3 : DatumZahl := 20251217

/-- Auslegungslesart zur Reichweite des (am `17. 12. 2023` abgelaufenen) Umsetzungsaufschubs des
    Art. 26 Abs. 2 für private juristische Personen mit `50–249` Arbeitnehmern im Bereich Anhang
    Teil I.B oder Teil II (Art. 8 Abs. 4):
    * `.art8Abs4OhneAufschub`: Enge Lesart — Teil-I.B/II-Rechtsträger stützen sich auf Art. 8
      Abs. 4 statt Art. 8 Abs. 3 und genossen daher keinen Aufschub bis `17. 12. 2023`.
    * `.art8Abs4MitAufschubBei50Bis249`: Systematische Gegenlesart — Art. 8 Abs. 4 hebt nur die
      50-Arbeitnehmer-Schwelle des Abs. 3 auf; ein privates Teil-I.B/II-Unternehmen mit `50–249`
      Arbeitnehmern erfüllt zugleich Art. 8 Abs. 3 („50 oder mehr“) und fiel historisch bis
      `17. 12. 2023` unter den Aufschub des Art. 26 Abs. 2.
    Hinweis: Praktisch ist die Streitfrage durch Ablauf der Übergangsfrist am `17. 12. 2023`
    erledigt (für alle Daten `≥ 20231217` stimmen beide Lesarten überein). -/
inductive LesartArt26Abs2Art8Abs4 where
  | art8Abs4OhneAufschub
  | art8Abs4MitAufschubBei50Bis249
deriving DecidableEq, Repr

/-- Sprachfassungs-Lesarten zur deutschen Textauslassung in Art. 26 Abs. 2 (historische
    Übergangsfrist, abgelaufen am `17. 12. 2023`):
    * `.deIsolierterWortlautOhnePrivat`: Die deutsche Fassung lässt „des privaten Sektors“ aus
      („hinsichtlich juristischer Personen mit 50 bis 249 Arbeitnehmern“), verweist aber zugleich
      auf „Artikel 8 Absatz 3“.
    * `.systematischMitArt8Abs3UndEnFr`: Maßgebliche Lesart nach dem ausdrücklichen Verweis auf
      Art. 8 Abs. 3 sowie der EN- (*„legal entities in the private sector“*) und FR-Fassung
      (*„entités juridiques du secteur privé“*): Aufschub gilt nur für private Rechtsträger. -/
inductive LesartArt26Abs2Wortlaut where
  | deIsolierterWortlautOhnePrivat
  | systematischMitArt8Abs3UndEnFr
deriving DecidableEq, Repr

/-- Gilt für die Einrichtung interner Meldekanäle am Kalenderdatum `datum` bereits die
    Umsetzungspflicht nach Art. 26 Abs. 1–2 (unter der maßgeblichen Sektorzuordnung des Art. 8
    Abs. 3, explizit parametrisiert durch `LesartArt26Abs2Art8Abs4` für private Unternehmen mit
    `50–249` Arbeitnehmern unter Anhang Teil I.B / II)?
    Hinweis: Die Übergangsfrist des Art. 26 Abs. 2 ist am `17. 12. 2023` abgelaufen. -/
def umsetzungspflichtInternerKanalAbDatumArt26
    (lesartAbs4 : LesartArt26Abs2Art8Abs4)
    (traeger : RechtstraegerArt8)
    (arbeitnehmer : Nat)
    (faelltUnterAnhangTeilIBOderTeilII : Bool)
    (datum : DatumZahl) : Bool :=
  let groesse50Bis249 := 50 ≤ arbeitnehmer && arbeitnehmer ≤ 249
  let hatAufschubBis2023 : Bool :=
    match traeger with
    | .privaterSektor =>
      if !groesse50Bis249 then false
      else if !faelltUnterAnhangTeilIBOderTeilII then true
      else
        match lesartAbs4 with
        | .art8Abs4OhneAufschub => false
        | .art8Abs4MitAufschubBei50Bis249 => true
    | .gemeinde _ | .sonstigeOeffentlicheStelle => false
  if hatAufschubBis2023 then
    datum ≥ stichtagUmsetzung50Bis249
  else
    datum ≥ stichtagUmsetzungAllgemein

/-- Isolierte Prüfung der deutschen Sprachauslassung („des privaten Sektors“) in Art. 26 Abs. 2
    ohne Vermischung mit der Art.-8-Abs.-4-Streitfrage (historische Übergangsfrist, abgelaufen am
    `17. 12. 2023`). -/
def art26Abs2AufschubSprachlesart
    (lesart : LesartArt26Abs2Wortlaut)
    (traeger : RechtstraegerArt8)
    (arbeitnehmer : Nat)
    (datum : DatumZahl) : Bool :=
  let groesse50Bis249 := 50 ≤ arbeitnehmer && arbeitnehmer ≤ 249
  let hatAufschubBis2023 : Bool :=
    match lesart with
    | .systematischMitArt8Abs3UndEnFr => traeger == .privaterSektor && groesse50Bis249
    | .deIsolierterWortlautOhnePrivat => groesse50Bis249
  if hatAufschubBis2023 then
    datum ≥ stichtagUmsetzung50Bis249
  else
    datum ≥ stichtagUmsetzungAllgemein

/-! ## Live Cross-Act-Brücken zu bestehenden Modulen -/

/-- **Cross-Act-Brücke 1 (`EuLawLean.DSGVO`):**
    Kombiniert Art. 17 Satz 3 RL (EU) 2019/1937 (sofortige Löschung offensichtlich irrelevanter
    Daten) mit `EuLawLean.DSGVO.art17LoeschungAnspruch` (Art. 17 Abs. 1 Buchst. e vs. Art. 17
    Abs. 3 Buchst. b DSGVO bei laufender Untersuchung / Vertraulichkeitsschutz nach Art. 16 und
    Art. 18 RL 2019/1937, vgl. ErwG 83–84). -/
def dsgvoLoeschungsabgleichFuerMeldedaten
    (offensichtlichIrrelevant : Bool)
    (fuerLaufendeUntersuchungErforderlich : Ergebnis) : Ergebnis × Ergebnis :=
  let rl1937Speicherung := speicherungZulaessigArt17 (some offensichtlichIrrelevant)
  let dsgvoFall : EuLawLean.DSGVO.LoeschungsfallArt17 :=
    if offensichtlichIrrelevant then
      { grund := some .rechtlicheVerpflichtungZurLoeschung
        grundErfuellt := .ja
        ausnahme := none
        ausnahmeErforderlich := .nein }
    else
      { grund := some .nichtMehrNotwendig
        grundErfuellt := .ja
        ausnahme := some .rechtlicheVerpflichtungOderOeffentlicheAufgabe
        ausnahmeErforderlich := fuerLaufendeUntersuchungErforderlich }
  (rl1937Speicherung, EuLawLean.DSGVO.art17LoeschungAnspruch dsgvoFall)

/-- **Cross-Act-Brücke 2 (`EuLawLean.DORA`):**
    Vergleicht für ein Finanzunternehmen (z. B. Zahlungsinstitut nach PSD2 oder MiCAR-Anbieter)
    die DORA-Kleinstunternehmensbefreiung von Strukturfunktionen (`EuLawLean.DORA`) mit der
    strikten `0`-Arbeitnehmer-Schwelle des Art. 8 Abs. 4 RL (EU) 2019/1937 (Anhang Teil I.B / II). -/
def doraKleinstinstitutVsHinweisgeberNullschwelle
    (kat : EuLawLean.DORA.FinanzunternehmenKategorie)
    (daten : EuLawLean.DORA.UnternehmensgroesseDaten)
    (akt : ReferenzRechtsaktAnhang) : Bool × Ergebnis × Ergebnis :=
  let istKleinstDora := EuLawLean.DORA.istKleinstunternehmenArt3Nr60 kat daten
  let einordnungDora : EuLawLean.DORA.RisikomanagementEinordnung :=
    { kapitelIIAnwendbar := .ja
      vereinfachterRahmenArt16 := .nein
      istKleinstunternehmen := vonBool istKleinstDora }
  let doraStrukturfunktionen :=
    EuLawLean.DORA.benoetigtStrukturfunktionenArt5Abs3UndArt6Abs4_6 einordnungDora
  let hinweisgeberInternKanal :=
    pflichtInternerKanalArt8
      ⟨.privaterSektor, daten.beschaeftigte, unterliegtNullSchwelleArt8Abs4 akt, some false, none⟩
  (istKleinstDora, doraStrukturfunktionen, hinweisgeberInternKanal)

/-- **Cross-Act-Brücke 3 (`EuLawLean.NIS2`):**
    Zeigt das Zusammenspiel zwischen der dynamischen Anhangs-Nachfolge NIS-1 → NIS-2 ab
    `2024-10-18` (`EuLawLean.NIS2.nis2AnzuwendenAm`, ErwG 19, Art. 44 NIS-2) und dem strukturellen
    Fristenunterschied zwischen unternehmensbezogener NIS-2-Vorfallmeldung (`24 h` Frühwarnung)
    und individueller Hinweisgeber-Eingangsbestätigung (`7 Tage`). -/
def nis2DynamischeNachfolgeUndFristKontrast (datum : DatumZahl) (stundenAbKenntnis : Nat)
    (tageNachHinweisEingang : Nat) : Bool × Bool × Ergebnis × Bool :=
  ( EuLawLean.NIS2.nis2AnzuwendenAm datum,
    nurUeberDynamischeBezugnahmeErwG19 .nis2_2022_2555_via_2016_1148,
    EuLawLean.NIS2.meldestufeEingehaltenArt23 (.fruehwarnung24h stundenAbKenntnis),
    interneBestaetigungFristgerechtArt9 tageNachHinweisEingang )

/-- **Cross-Act-Brücke 4 (`EuLawLean.GPSR`):**
    Verbindet die dynamische Nachfolge von RL 2001/95/EG zur GPSR am `2024-12-13` (Art. 50 Abs. 2
    GPSR, ErwG 19) mit der Meldefähigkeit eines Verstoßes gegen Art. 16 GPSR (fehlendes
    EU-Wirtschaftsakteur-Mandat) nach Art. 2 Abs. 1 Buchst. a Ziff. iii RL (EU) 2019/1937. -/
def gpsrVerstossAlsHinweisgeberGegenstand
    (datum : DatumZahl)
    (lageArt16 : EuLawLean.GPSR.VerantwortlichePersonLageArt16) : Bool × Ergebnis × Ergebnis :=
  ( EuLawLean.GPSR.gpsrZeitlichAnwendbar datum,
    EuLawLean.GPSR.inverkehrbringenZulaessigArt16 lageArt16,
    sachlichErfasstArt2 (.anhangRechtsakt .produktsicherheitUndKonformitaet) )

/-- **Cross-Act-Brücke 5 (`EuLawLean.PSD2`):**
    Zeigt, dass ein Zahlungsdienstleister unterhalb der PSD2-Kleinstunternehmensschwelle
    (`EuLawLean.PSD2.istKleinstunternehmenArt4Nr36`, `< 10` Beschäftigte) wegen Anhang Teil I.B
    Ziff. ix gleichwohl der `0`-Arbeitnehmer-Schwelle des Art. 8 Abs. 4 RL (EU) 2019/1937
    unterliegt. -/
def psd2KleinstdienstleisterVsHinweisgeberKanal
    (daten : EuLawLean.PSD2.KleinstunternehmenDaten) : Bool × Ergebnis :=
  ( EuLawLean.PSD2.istKleinstunternehmenArt4Nr36 daten,
    pflichtInternerKanalArt8
      ⟨.privaterSektor, daten.beschaeftigte,
       unterliegtNullSchwelleArt8Abs4 .psd2_2015_2366, some false, none⟩ )

/-- **Cross-Act-Brücke 6 (`EuLawLean.Verbraucherrechte`, `EuLawLean.DMA`, `EuLawLean.ePrivacy`):**
    Gegenüberstellung von drei weiteren im Anhang Teil I der konsolidierten Fassung
    `02019L1937-20241230` gelisteten Rechtsakten (Verbraucherrechte-RL 2011/83/EU in Teil I.I
    Ziff. viii, DMA VO (EU) 2022/1925 in Teil I.J Ziff. iv, ePrivacy-RL 2002/58/EG in Teil I.J
    Ziff. i): Alle lösen den sachlichen Hinweisgeberschutz nach Art. 2 Abs. 1 Buchst. a aus,
    unterliegen aber (anders als Teil I.B und Teil II) der regulären `50`-Arbeitnehmer-Schwelle. -/
def anhangTeilIQuervergleich
    (datum : DatumZahl)
    (eprivLage : EuLawLean.ePrivacy.AnwendungsbereichLageArt1Art3)
    (dmaMitteilungVerstrichen : EuLawLean.DMA.Verstrichen)
    (vrButton : EuLawLean.Verbraucherrechte.ButtonLoesungPruefung) :
    Ergebnis × Ergebnis × Ergebnis × Bool :=
  ( EuLawLean.ePrivacy.allgemeinerAnwendungsbereichArt1Art3 datum eprivLage,
    EuLawLean.DMA.mitteilungWeitererDienstRechtzeitig dmaMitteilungVerstrichen,
    EuLawLean.Verbraucherrechte.art8Abs2VerbraucherNichtGebunden
      .voll (.fernabsatz .onlineBenutzeroberflaeche) (.geldpreis 1000) vrButton,
    unterliegtNullSchwelleArt8Abs4 .verbraucherrechte_2011_83 ||
      unterliegtNullSchwelleArt8Abs4 .dma_2022_1925 ||
      unterliegtNullSchwelleArt8Abs4 .eprivacy_2002_58 )

/-- **Cross-Act-Brücke 7 (`EuLawLean.MiCA`):**
    Verbindet `EuLawLean.MiCA` (Art. 149 gestaffelter Geltungsbeginn `2024-06-30` für ART/EMT vs.
    `2024-12-30` für Titel V/VII einschl. Art. 116 MiCA und Art. 147/148 MiCA; Unions-Substanz
    eines CASP nach Art. 59 Abs. 2 MiCA) mit der Aufnahme von MiCA in **Anhang Teil I.B Ziff. xxii**
    RL (EU) 2019/1937 (Art. 147 MiCA) und der Null-Schwelle des Art. 8 Abs. 4 RL (EU) 2019/1937
    unter beiden Lesarten (`LesartArt8Abs4Nullschwelle`, da MiCA selbst in Art. 116 nur auf die
    RL (EU) 2019/1937 verweist). -/
def micaAnhangTeilIBUndNullschwelle
    (datum : DatumZahl)
    (substanz : EuLawLean.MiCA.CaspUnionsSubstanzArt59Abs2)
    (arbeitnehmer : Nat) : Bool × Bool × Bool × Ergebnis × Ergebnis :=
  let artEmtGilt := EuLawLean.MiCA.micaTitelZeitlichAnwendbar .titelIII datum
  let caspUndArt116Gilt := EuLawLean.MiCA.micaTitelZeitlichAnwendbar .titelVII datum
  let caspSubstanzOk := EuLawLean.MiCA.erfuelltCaspSubstanzArt59Abs2 substanz
  let kanalWortlaut :=
    pflichtInternerKanalArt8NachLesart .wortlautArt8Abs4JedeErfassung
      ⟨.privaterSektor, arbeitnehmer, unterliegtNullSchwelleArt8Abs4 .micar_2023_1114,
       some false, none⟩ false
  let kanalErwG50 :=
    pflichtInternerKanalArt8NachLesart .teleologischNachErwG50NurBeiSektorKanalpflicht
      ⟨.privaterSektor, arbeitnehmer, unterliegtNullSchwelleArt8Abs4 .micar_2023_1114,
       some false, none⟩ false
  (artEmtGilt, caspUndArt116Gilt, caspSubstanzOk, kanalWortlaut, kanalErwG50)

/-- **Cross-Act-Brücke 8 (`EuLawLean.Verbraucherkredit` & `EuLawLean.AIAct`):**
    1. Dynamische Nachfolge RL 2008/48/EG → RL (EU) 2023/2225 (CCD2) ab `2026-11-20`
       (`EuLawLean.Verbraucherkredit.geltungsbeginnCCD2`, Art. 47 UAbs. 4 CCD2) bei
       Altvertragsfortgeltung der RL 2008/48/EG nach Art. 47 UAbs. 2 CCD2
       (`EuLawLean.Verbraucherkredit.istAltvertragStichtag`).
    2. Erstreckung der Hinweisgeber-RL auf Verstöße gegen die KI-VO durch **Art. 87 KI-VO**
       ab dem allgemeinen Geltungsbeginn `2026-08-02` (`EuLawLean.AIAct.bereichAnwendbar`,
       Art. 113 KI-VO) als `.erstreckungDurchAnwendungsbefehlAusserhalbAnhang` — im Kontrast zur
       Anhangsänderung bei MiCA (`.teilIB`) und DMA (`.teilIAusserhalbIB`). -/
def ccd2UndKiVoAnwendungsabgleich
    (datum : DatumZahl)
    (kreditAbschlussdatum : DatumZahl) :
    Bool × Bool × AnhangStellung × Bool × AnhangStellung × Ergebnis :=
  ( datum ≥ EuLawLean.Verbraucherkredit.geltungsbeginnCCD2,
    EuLawLean.Verbraucherkredit.istAltvertragStichtag .bestehendVorTagesbeginn kreditAbschlussdatum,
    anhangStellungAmDatum .ccd2_2023_2225_via_2008_48 datum,
    EuLawLean.AIAct.bereichAnwendbar datum .allgemeinUndArt50UndArt101,
    anhangStellung .kiVO_2024_1689,
    sachlichErfasstArt2 .erstreckungDurchAnwendungsbefehlAusserhalbAnhang )

/-! ## Beweise, Sprachdivergenzen, Grenzsätze und Cross-Act-Theoreme -/

/-- Art. 19: Verbot umfasst vollendete Repressalien, deren Androhung und deren Versuch; bei
    ungeklärtem Kausalzusammenhang ehrlich `.offen`. -/
theorem art19_repressalienverbot_einschliesslich_androhung_und_versuch :
    repressalieVerbotenArt19 .arbeitnehmerArt45AEUV (some true) .ja
      .suspendierungOderKuendigung .vollendet (some true) = .ja ∧
    repressalieVerbotenArt19 .arbeitnehmerArt45AEUV (some true) .ja
      .schwarzeListe .androhung (some true) = .ja ∧
    repressalieVerbotenArt19 .mittler (some true) .ja
      .rufOderFinanzschaedigung .versuch (some true) = .ja ∧
    repressalieVerbotenArt19 .arbeitnehmerArt45AEUV (some true) .ja
      .psychiatrischeOderAerztlicheUeberweisung .vollendet none = .offen ∧
    repressalieVerbotenArt19 .unbeteiligterDritter (some true) .ja
      .suspendierungOderKuendigung .vollendet (some true) = .nein := by
  decide

/-- Art. 20 Abs. 1 Buchst. c: Mindestunterstützung erfordert alle drei Säulen; zugleich hält das
    Modell die im Primärtext (`art20_1_c`) vorgefundene Verweisung auf die Mediations-RL
    2008/52/EG fest (reine Primärtext-Verifikation der gesetzten Konstante, kein über den Text
    hinausgehender Ableitungsbeweis). -/
theorem art20_unterstuetzung_und_fehlverweis :
    unterstuetzungKonformArt20 ⟨true, true, true⟩ = true ∧
    unterstuetzungKonformArt20 ⟨true, true, false⟩ = false ∧
    art20Abs1cWortlautVerweis = .fehlverweisAufMediationsRL2008_52 := by
  decide

/-- Art. 21 Abs. 2–3 und Abs. 7: Haftungsausschluss für Meldung/Offenlegung sowie
    Informationsbeschaffung ohne eigenständige Straftat; bei eigenständiger Straftat (Hacking /
    Hausfriedensbruch) greift der Beschaffungs-Haftungsausschluss des Abs. 3 nicht. -/
theorem art21_haftungsausschluss_meldung_und_beschaffung :
    haftungsausschlussMeldungArt21Abs2Und7 ⟨.ja, .ja, some true, some false⟩ = .ja ∧
    haftungsausschlussMeldungArt21Abs2Und7 ⟨.ja, .nein, some true, some false⟩ = .nein ∧
    haftungsausschlussMeldungArt21Abs2Und7 ⟨.ja, .ja, none, some false⟩ = .offen ∧
    haftungsausschlussBeschaffungArt21Abs3 ⟨.ja, .ja, some true, some false⟩ = .ja ∧
    haftungsausschlussBeschaffungArt21Abs3 ⟨.ja, .ja, some true, some true⟩ = .nein ∧
    haftungsausschlussBeschaffungArt21Abs3 ⟨.ja, .ja, some true, none⟩ = .offen := by
  decide

/-- **Art. 21 Abs. 5 — Beweislastumkehr-Sprachdivergenz (DE vs. EN/FR & ErwG 93):**
    1. Behauptet ein Hinweisgeber Kausalität bloß („geltend macht“), ohne Meldung und
       Benachteiligung bereits dargelegt bzw. nachgewiesen zu haben, löst der isolierte deutsche
       Wortlaut die Vermutung aus (`.ja` ohne Gegenbeweis), während EN (*„establishing“*) / FR
       (*„établisse“*; nach ErwG 93 *prima facie* / Anscheinsbeweis: EN *„demonstrates prima
       facie“*, FR *„démontre à première vue“*, DE „darlegt“) die Vermutung noch nicht auslösen
       (`.offen`).
    2. Umgekehrt löst der (prima-facie-)Nachweis von Meldung und Benachteiligung nach EN/FR die
       Vermutung auch ohne gesonderte Kausalitätsbehauptung aus — bestätigt durch die dänische
       Berichtigung `32019L1937R(03)` (7. 2. 2025), die in ErwG 93 DA gerade das Kausalitätselement
       *„som følge deraf“* streicht —, während der deutsche Wortlaut ausdrücklich verlangt, die
       Benachteiligung „infolge seiner Meldung“ geltend zu machen.
    3. Bei geglücktem Gegenbeweis hinreichend gerechtfertigter Gründe ist das Ergebnis unter beiden
       Lesarten `.nein`. -/
theorem art21_abs5_sprachfassungen_divergenz :
    repressalieNachBeweislastArt21Abs5 .deWortlautGeltendMachen ⟨false, true, some false⟩ = .ja ∧
    repressalieNachBeweislastArt21Abs5 .enFrWortlautDarlegenNachweisen ⟨false, true, some false⟩ = .offen ∧
    repressalieNachBeweislastArt21Abs5 .deWortlautGeltendMachen ⟨true, false, some false⟩ = .offen ∧
    repressalieNachBeweislastArt21Abs5 .enFrWortlautDarlegenNachweisen ⟨true, false, some false⟩ = .ja ∧
    repressalieNachBeweislastArt21Abs5 .deWortlautGeltendMachen ⟨true, true, some true⟩ = .nein ∧
    repressalieNachBeweislastArt21Abs5 .enFrWortlautDarlegenNachweisen ⟨true, true, some true⟩ = .nein := by
  decide

/-- **Live Cross-Act-Theorem (`EuLawLean.Geschaeftsgeheimnisse`): Art. 21 Abs. 7 UAbs. 2
    RL (EU) 2019/1937 → Art. 3 Abs. 2 RL (EU) 2016/943 vs. Art. 5 Buchst. b RL (EU) 2016/943:**
    * Innerhalb des sachlichen Anwendungsbereichs der Hinweisgeber-RL (Art. 2) führt Art. 21 Abs. 7
      UAbs. 2 über `EuLawLean.Geschaeftsgeheimnisse.handlungRechtmaessigArt3Abs2` zur
      Rechtmäßigkeit (`.ja`) und schließt die Rechtswidrigkeit nach
      `EuLawLean.Geschaeftsgeheimnisse.nutzungOderOffenlegungRechtswidrigArt4Abs3` aus (`.nein`),
      und zwar unabhängig vom subjektiven Motiv (ErwG 32).
    * Außerhalb des Art. 2 RL (EU) 2019/1937 (ErwG 98) greift Art. 3 Abs. 2 RL (EU) 2016/943 nicht
      über die Hinweisgeber-RL; die eigenständige Ausnahme des Art. 5 Buchst. b RL (EU) 2016/943
      (`EuLawLean.Geschaeftsgeheimnisse.ausnahmeWhistleblowingArt5b`) greift nur bei Absicht zum
      Schutz des allgemeinen öffentlichen Interesses (`.ja`), scheitert aber bei persönlicher
      Vergeltung oder wirtschaftlichem Eigeninteresse (`.nein`) und bleibt bei gemischtem Motiv
      ehrlich `.offen`. -/
theorem cross_act_geschaeftsgeheimnisse_art21_abs7_vs_art5b :
    geschaeftsgeheimnisBrueckeRL2019_1937VsRL2016_943
      true ⟨.ja, .ja, some true, some false⟩ (some true) .persoenlicheVergeltung =
      (.ja, .nein, .nein) ∧
    geschaeftsgeheimnisBrueckeRL2019_1937VsRL2016_943
      true ⟨.ja, .ja, some true, some false⟩ (some true) .wirtschaftlichesEigeninteresse =
      (.ja, .nein, .nein) ∧
    geschaeftsgeheimnisBrueckeRL2019_1937VsRL2016_943
      true ⟨.ja, .ja, some true, some false⟩ (some true) .schutzDesGemeinwohls =
      (.ja, .nein, .ja) ∧
    geschaeftsgeheimnisBrueckeRL2019_1937VsRL2016_943
      true ⟨.ja, .ja, some true, some false⟩ (some true) .gemischtesMotiv =
      (.ja, .nein, .offen) ∧
    geschaeftsgeheimnisBrueckeRL2019_1937VsRL2016_943
      false ⟨.ja, .ja, some true, some false⟩ (some true) .persoenlicheVergeltung =
      (.nein, .ja, .nein) ∧
    geschaeftsgeheimnisBrueckeRL2019_1937VsRL2016_943
      false ⟨.ja, .ja, some true, some false⟩ (some true) .schutzDesGemeinwohls =
      (.nein, .ja, .ja) := by
  decide

/-- Art. 23, Art. 24 und Art. 25: Sanktionspflichten, Verzichtssperre einschl.
    Vorab-Schiedsvereinbarungen und Verschlechterungsverbot. -/
theorem art23_bis_25_sanktionen_verzichtssperre_regression :
    sanktionErforderlichArt23 .meldebehinderung (some true) = .ja ∧
    sanktionErforderlichArt23 .wissentlicheFalschmeldung (some true) = .ja ∧
    sanktionErforderlichArt23 .mutwilligesGerichtsverfahren none = .offen ∧
    verzichtsOderSchiedsklauselWirksamArt24 true = false ∧
    verzichtsOderSchiedsklauselWirksamArt24 false = true ∧
    nationaleRegelungZulaessigArt25 true false (some true) = .nein ∧
    nationaleRegelungZulaessigArt25 false true (some true) = .nein ∧
    nationaleRegelungZulaessigArt25 false false (some true) = .ja ∧
    nationaleRegelungZulaessigArt25 false false none = .offen := by
  decide

/-- **Art. 26 Abs. 1–2 — Beidseitige Stichtagsgrenzen `20211216 / 20211217` und
    `20231216 / 20231217` sowie `249 / 250` und explizite Lesarten für Art. 8 Abs. 4:**
    * Allgemein (und für private Unternehmen mit `≥ 250` Arbeitnehmern sowie öffentliche Stellen):
      Umsetzungsstichtag `2021-12-17`.
    * Private Unternehmen mit `50–249` Arbeitnehmern außerhalb Anhang Teil I.B / II:
      Umsetzungsstichtag `2023-12-17` (Übergangsfrist am `17. 12. 2023` abgelaufen).
    * Private Unternehmen mit `50–249` Arbeitnehmern *innerhalb* Anhang Teil I.B / II:
      historische Divergenz zwischen `.art8Abs4OhneAufschub` (`2021-12-17`) und
      `.art8Abs4MitAufschubBei50Bis249` (`2023-12-17`), seit `17. 12. 2023` erledigt. -/
theorem art26_umsetzungsfristen_beidseitige_grenzen :
    umsetzungspflichtInternerKanalAbDatumArt26 .art8Abs4OhneAufschub
      .privaterSektor 250 false 20211216 = false ∧
    umsetzungspflichtInternerKanalAbDatumArt26 .art8Abs4OhneAufschub
      .privaterSektor 250 false 20211217 = true ∧
    umsetzungspflichtInternerKanalAbDatumArt26 .art8Abs4OhneAufschub
      .privaterSektor 249 false 20231216 = false ∧
    umsetzungspflichtInternerKanalAbDatumArt26 .art8Abs4OhneAufschub
      .privaterSektor 249 false 20231217 = true ∧
    umsetzungspflichtInternerKanalAbDatumArt26 .art8Abs4OhneAufschub
      .privaterSektor 50 false 20231216 = false ∧
    umsetzungspflichtInternerKanalAbDatumArt26 .art8Abs4OhneAufschub
      .privaterSektor 50 false 20231217 = true ∧
    -- Art. 8 Abs. 4 (Teil I.B / II) mit 100 Arbeitnehmern: expliziter Lesarten-Kontrast vor 17. 12. 2023:
    umsetzungspflichtInternerKanalAbDatumArt26 .art8Abs4OhneAufschub
      .privaterSektor 100 true 20220601 = true ∧
    umsetzungspflichtInternerKanalAbDatumArt26 .art8Abs4MitAufschubBei50Bis249
      .privaterSektor 100 true 20220601 = false ∧
    -- Seit Ablauf am 17. 12. 2023 stimmen beide Lesarten überein:
    umsetzungspflichtInternerKanalAbDatumArt26 .art8Abs4OhneAufschub
      .privaterSektor 100 true 20231217 = true ∧
    umsetzungspflichtInternerKanalAbDatumArt26 .art8Abs4MitAufschubBei50Bis249
      .privaterSektor 100 true 20231217 = true := by
  decide

/-- **Art. 26 Abs. 2 — Isolierte DE-Sprachauslassung („des privaten Sektors“) und Erledigung durch
    Fristablauf am `17. 12. 2023`:**
    1. Für öffentliche Stellen mit `50–249` Arbeitnehmern (z. B. `100`) divergierte der isolierte
       deutsche Wortlaut (ohne „des privaten Sektors“) historisch am `1. 6. 2022` von der
       systematischen/EN/FR-Lesart (Verweis auf Art. 8 Abs. 3).
    2. Für jedes Datum ab dem `17. 12. 2023` (`datum ≥ 20231217`) liefern alle Lesarten — sowohl
       `art26Abs2AufschubSprachlesart` als auch `umsetzungspflichtInternerKanalAbDatumArt26` —
       einheitlich `true` (Übergangsfrist abgelaufen). -/
theorem art26_abs2_de_sprachauslassung_erledigt :
    art26Abs2AufschubSprachlesart .systematischMitArt8Abs3UndEnFr
      .sonstigeOeffentlicheStelle 100 20220601 = true ∧
    art26Abs2AufschubSprachlesart .deIsolierterWortlautOhnePrivat
      .sonstigeOeffentlicheStelle 100 20220601 = false ∧
    (∀ (l : LesartArt26Abs2Wortlaut) (t : RechtstraegerArt8) (n : Nat) (d : DatumZahl),
      d ≥ stichtagUmsetzung50Bis249 →
        art26Abs2AufschubSprachlesart l t n d = true) ∧
    (∀ (l : LesartArt26Abs2Art8Abs4) (t : RechtstraegerArt8) (n : Nat) (b : Bool) (d : DatumZahl),
      d ≥ stichtagUmsetzung50Bis249 →
        umsetzungspflichtInternerKanalAbDatumArt26 l t n b d = true) := by
  refine ⟨rfl, rfl, ?_, ?_⟩
  · intro l t n d hd
    have hd1 : d ≥ stichtagUmsetzungAllgemein :=
      Nat.le_trans (by decide : stichtagUmsetzungAllgemein ≤ stichtagUmsetzung50Bis249) hd
    simp only [art26Abs2AufschubSprachlesart]
    split <;> simp [hd, hd1]
  · intro l t n b d hd
    have hd1 : d ≥ stichtagUmsetzungAllgemein :=
      Nat.le_trans (by decide : stichtagUmsetzungAllgemein ≤ stichtagUmsetzung50Bis249) hd
    simp only [umsetzungspflichtInternerKanalAbDatumArt26]
    split <;> simp [hd, hd1]

/-- **Cross-Act-Theorem 1 (`EuLawLean.DSGVO`):**
    Offensichtlich irrelevante Meldedaten sind nach Art. 17 RL 2019/1937 unzulässig und lösen
    zugleich den Löschungsanspruch nach Art. 17 Abs. 1 Buchst. e DSGVO aus (`.ja`); dagegen
    sperrt Art. 17 Abs. 3 Buchst. b DSGVO den Löschungsantrag einer betroffenen Person, solange
    die Daten für laufende Untersuchungen/Dokumentation erforderlich sind (`.nein`). -/
theorem cross_act_dsgvo_loeschung_und_sperre :
    dsgvoLoeschungsabgleichFuerMeldedaten true .nein = (.nein, .ja) ∧
    dsgvoLoeschungsabgleichFuerMeldedaten false .ja = (.ja, .nein) ∧
    dsgvoLoeschungsabgleichFuerMeldedaten false .offen = (.ja, .offen) := by
  decide

/-- **Cross-Act-Theorem 2 (`EuLawLean.DORA`):**
    Ein kleines Zahlungsinstitut (5 Beschäftigte, 1 Mio. EUR Umsatz) oder MiCAR-Anbieter ist ein
    DORA-Kleinstunternehmen (`true`) ohne DORA-Strukturfunktionen (`.nein`), unterliegt aber
    nach Art. 8 Abs. 4 RL (EU) 2019/1937 (Anhang Teil I.B) der strikten `0`-Arbeitnehmer-Schwelle
    für interne Meldekanäle (`.ja`). Zugleich fehlt DORA selbst am Geltungsbeginn `2025-01-17`
    im konsolidierten Anhang `02019L1937-20241230`. -/
theorem cross_act_dora_kleinstinstitut_vs_nullschwelle :
    doraKleinstinstitutVsHinweisgeberNullschwelle
      .zahlungsinstitut ⟨5, 1000000, 1000000⟩ .psd2_2015_2366 = (true, .nein, .ja) ∧
    doraKleinstinstitutVsHinweisgeberNullschwelle
      .kryptoDienstleisterOderArtEmittent ⟨3, 500000, 500000⟩ .micar_2023_1114 = (true, .nein, .ja) ∧
    EuLawLean.DORA.doraZeitlichAnwendbar 20250117 = true ∧
    anhangStellung .dora_2022_2554 = .nichtImAnhang := by
  decide

/-- **Cross-Act-Theorem 3 (`EuLawLean.NIS2`):**
    Am Anwendungsbeginn `2024-10-18` löst NIS-2 die im Anhang Teil I.J Ziff. iii noch wörtlich
    genannte NIS-1-RL dynamisch ab (ErwG 19); zugleich zeigt sich der scharfe Fristenkontrast
    zwischen unternehmensbezogener 24h-NIS-2-Frühwarnung (Stunde 25 → `.nein`) und individueller
    7-Tage-Eingangsbestätigung nach Art. 9 Abs. 1 Buchst. b RL 2019/1937 (Tag 7 → `true`). -/
theorem cross_act_nis2_dynamik_und_fristenkontrast :
    nis2DynamischeNachfolgeUndFristKontrast 20241017 25 7 = (false, true, .nein, true) ∧
    nis2DynamischeNachfolgeUndFristKontrast 20241018 25 7 = (true, true, .nein, true) ∧
    nis2DynamischeNachfolgeUndFristKontrast 20241018 24 8 = (true, true, .offen, false) := by
  decide

/-- **Cross-Act-Theorem 4 (`EuLawLean.GPSR`):**
    Ab dem `2024-12-13` löst die GPSR die im Anhang Teil I.C.1 Ziff. i wörtlich zitierte RL
    2001/95/EG dynamisch ab; das Inverkehrbringen ohne EU-verantwortliche Person verstößt gegen
    Art. 16 GPSR (`.nein`) und ist ein sachlich erfasster Verstoß nach Art. 2 Abs. 1 Buchst. a
    Ziff. iii RL (EU) 2019/1937 (`.ja`). -/
theorem cross_act_gpsr_art16_verstoss_meldefaehig :
    gpsrVerstossAlsHinweisgeberGegenstand 20241212 ⟨false, false, false, false, false⟩ =
      (false, .nein, .ja) ∧
    gpsrVerstossAlsHinweisgeberGegenstand 20241213 ⟨false, false, false, false, false⟩ =
      (true, .nein, .ja) ∧
    nurUeberDynamischeBezugnahmeErwG19 .gpsr_2023_988_via_2001_95 = true := by
  decide

/-- **Cross-Act-Theorem 5 (`EuLawLean.PSD2`):**
    Ein Zahlungsdienstleister mit 4 Beschäftigten und 1 Mio. EUR Jahresumsatz ist nach PSD2
    Art. 4 Nr. 36 ein Kleinstunternehmen (`true`), bleibt aber über Anhang Teil I.B Ziff. ix und
    Art. 8 Abs. 4 RL (EU) 2019/1937 zur Einrichtung eines internen Meldekanals verpflichtet (`.ja`). -/
theorem cross_act_psd2_kleinstdienstleister_nullschwelle :
    psd2KleinstdienstleisterVsHinweisgeberKanal ⟨4, 1000000, 1000000⟩ = (true, .ja) := by
  decide

/-- **Cross-Act-Theorem 6 (`EuLawLean.Verbraucherrechte`, `EuLawLean.DMA`, `EuLawLean.ePrivacy`):**
    Verstöße gegen ePrivacy (Teil I.J Ziff. i), den konsolidierten DMA (Teil I.J Ziff. iv) und die
    Verbraucherrechte-RL (Teil I.I Ziff. viii, z. B. fehlerhafte Button-Lösung nach Art. 8 Abs. 2)
    fallen in den sachlichen Schutzbereich der Hinweisgeber-RL, lösen aber — anders als Teil I.B
    und Teil II — keine `0`-Arbeitnehmer-Schwelle nach Art. 8 Abs. 4 aus (`false`). -/
theorem cross_act_verbraucherrechte_dma_eprivacy :
    anhangTeilIQuervergleich 20250101
      ⟨.nummernunabhaengigerOTT, true, some true, ⟨false, false, false, false, false, false⟩⟩
      ⟨2, 1⟩
      ⟨some true, false, true, some false⟩ = (.ja, .nein, .ja, false) := by
  decide

/-- **Cross-Act-Theorem 7 (`EuLawLean.MiCA`):**
    1. Zeitliche Staffelung: MiCA-Titel III/IV (ART/EMT) galten bereits ab `2024-06-30`, während
       Titel VII (einschl. Art. 116 MiCA) und die Umsetzungsfrist des Art. 147 MiCA (Aufnahme in
       Anhang Teil I.B Ziff. xxii RL 2019/1937 nach Art. 148 Abs. 1 MiCA) erst am `2024-12-30`
       einsetzten (`20241229` vs. `20241230`).
    2. Kleiner MiCA-CASP (`5` Arbeitnehmer, Unions-Substanz nach Art. 59 Abs. 2 MiCA erfüllt):
       Nach dem Wortlaut des Art. 8 Abs. 4 RL 2019/1937 i. V. m. Anhang Teil I.B Ziff. xxii besteht
       die Pflicht zum internen Meldekanal (`.ja`), während die engere ErwG-50-Lesart (`.nein`)
       divergiert, weil Art. 116 MiCA nur auf RL (EU) 2019/1937 verweist.
    3. Gesetzgebungstechnische Dreiteilung: MiCA (Art. 116 + Art. 147 → `.teilIB`, Null-Schwelle),
       DMA (Art. 43 + Art. 51 → `.teilIAusserhalbIB`, 50er-Schwelle) und KI-VO (Art. 87 ohne
       Anhangsänderung → `.erstreckungDurchAnwendungsbefehlAusserhalbAnhang`, 50er-Schwelle). -/
theorem cross_act_mica_art116_art147_und_nullschwelle :
    micaAnhangTeilIBUndNullschwelle 20241229 ⟨true, true, true⟩ 5 =
      (true, false, true, .ja, .nein) ∧
    micaAnhangTeilIBUndNullschwelle 20241230 ⟨true, true, true⟩ 5 =
      (true, true, true, .ja, .nein) ∧
    anhangStellung .micar_2023_1114 = .teilIB ∧
    anhangStellung .dma_2022_1925 = .teilIAusserhalbIB ∧
    anhangStellung .kiVO_2024_1689 = .erstreckungDurchAnwendungsbefehlAusserhalbAnhang ∧
    unterliegtNullSchwelleArt8Abs4 .micar_2023_1114 = true ∧
    unterliegtNullSchwelleArt8Abs4 .dma_2022_1925 = false ∧
    unterliegtNullSchwelleArt8Abs4 .kiVO_2024_1689 = false := by
  decide

/-- **Cross-Act-Theorem 8 (`EuLawLean.Verbraucherkredit` & `EuLawLean.AIAct`):**
    1. Am `2026-11-20` tritt CCD2 an die Stelle der im Anhang Teil I.I Ziff. vii wörtlich genannten
       RL 2008/48/EG (Art. 47 UAbs. 4 CCD2, ErwG 19), während vor dem `2026-11-20` geschlossene
       Altverträge nach Art. 47 UAbs. 2 CCD2 weiter der RL 2008/48/EG unterliegen.
    2. Am `2026-08-02` wird Art. 87 KI-VO nach dem allgemeinen Geltungsbeginn des Art. 113 KI-VO
       anwendbar und erstreckt die Hinweisgeber-RL als unionsrechtlicher Anwendungsbefehl außerhalb
       des Anhangs (`.ja`). -/
theorem cross_act_ccd2_und_kivo_anwendungsabgleich :
    ccd2UndKiVoAnwendungsabgleich 20260801 20261119 =
      (false, true, .nichtImAnhang, false, .erstreckungDurchAnwendungsbefehlAusserhalbAnhang, .ja) ∧
    ccd2UndKiVoAnwendungsabgleich 20260802 20261119 =
      (false, true, .nichtImAnhang, true, .erstreckungDurchAnwendungsbefehlAusserhalbAnhang, .ja) ∧
    ccd2UndKiVoAnwendungsabgleich 20261119 20261119 =
      (false, true, .nichtImAnhang, true, .erstreckungDurchAnwendungsbefehlAusserhalbAnhang, .ja) ∧
    ccd2UndKiVoAnwendungsabgleich 20261120 20261119 =
      (true, true, .teilIAusserhalbIB, true, .erstreckungDurchAnwendungsbefehlAusserhalbAnhang, .ja) ∧
    ccd2UndKiVoAnwendungsabgleich 20261120 20261120 =
      (true, false, .teilIAusserhalbIB, true, .erstreckungDurchAnwendungsbefehlAusserhalbAnhang, .ja) :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

end EuLawLean.Hinweisgeber
