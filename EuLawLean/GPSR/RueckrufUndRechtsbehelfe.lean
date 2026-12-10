import EuLawLean.GPSR.AkteureUndMarktplaetze
import EuLawLean.Warenkauf.AbhilfenUndGarantien
import EuLawLean.Verbandsklagen.GeltungUndEinrichtungen

/-!
# Produktsicherheitsverordnung (GPSR): Safety Gate, Rückruf, Abhilfemaßnahmen, Sanktionen und Verbandsklagen (Art. 25–27, 35–39, 43–44, 49 VO (EU) 2023/988)

Rechtsakt: Verordnung (EU) 2023/988 über die allgemeine Produktsicherheit (GPSR), konsolidierte
Fassung vom 29. 5. 2026 (`02023R0988-20260529`; Erwägungsgründe ausschließlich aus der
Amtsblatt-Erstfassung `32023R0988`). Ergänzend werden Anhang I Nr. `(8)` der konsolidierten
Verbandsklagen-Richtlinie (`02020L1828-20260802`) und Art. 21 der neuen Produkthaftungsrichtlinie
(`02024L2853-20241118`) für die Cross-Act-Brücken wörtlich zitiert.

Modelliert:
* **Art. 25–27 (Schnellwarnsystem Safety Gate & Safety-Business-Gateway):**
  - Meldepflicht der Mitgliedstaaten für Korrekturmaßnahmen bei ernstem Risiko (Art. 26 Abs. 1)
    vs. fakultative Meldung geplanter Maßnahmen (Abs. 2) oder nicht ernster Risiken (Abs. 3);
  - **4-Arbeitstage-Fristen** mit exakten beidseitigen Grenzen (`4` vs. `5` Arbeitstage):
    - Erstmeldung der nationalen Behörde nach Art. 26 Abs. 4 („unverzüglich, in jedem Fall aber
      innerhalb von vier Arbeitstagen“);
    - Vollständigkeitsprüfung und Weiterleitung durch die Kommission nach Art. 26 Abs. 5
      (feste 4-Arbeitstage-Frist ohne „unverzüglich“);
    - Folgemaßnahmen-Meldung der übrigen Mitgliedstaaten nach Art. 26 Abs. 7 („unverzüglich, in
      jedem Fall aber innerhalb von vier Arbeitstagen“).
* **Art. 35–36 (Direkte Verbraucherunterrichtung & Rückrufanzeige):**
  - Direkte unverzügliche Unterrichtung aller ermittelbaren Verbraucher unter Nutzung vorhandener
    Kundendaten (Art. 35 Abs. 1), gesonderte Sicherheits-Kontaktdaten in Registrierungs- oder
    Kundenbindungsprogrammen (Abs. 2) sowie subsidiäre breite öffentliche Bekanntmachung in
    barrierefreien Formaten (Abs. 4);
  - Pflichtinhalt der schriftlichen Rückrufanzeige nach Art. 36 Abs. 1–2 (Überschrift
    „Produktsicherheitsrückruf“ Buchst. a, Produktbeschreibung Buchst. b, Gefahrenbeschreibung
    Buchst. c, Handlungsanweisung Buchst. d, Abhilfebeschreibung Buchst. e, kostenfreier
    Kontaktkanal Buchst. f, Weiterleitungsaufforderung Buchst. g, Amtssprachen des
    Bereitstellungsmitgliedstaats) einschließlich des **Verharmlosungsverbots in Art. 36 Abs. 2
    Buchst. c** (keine Begriffe wie „freiwillig“, „vorsorglich“, „im Ermessen“, „in seltenen
    Situationen“, „in spezifischen Situationen“ oder Hinweise auf fehlende gemeldete Unfälle;
    Art. 36 Abs. 3 betrifft die Kommissions-Vorlage).
* **Art. 37 (Zwingende Abhilfemaßnahmen bei Produktsicherheitsrückruf) & Cross-Act-Brücke zu
  `EuLawLean.Warenkauf` (Art. 10, 13–14 RL (EU) 2019/771):**
  - Grundsatz: wirksame, kostenfreie und zeitnahe Abhilfe ohne erhebliche Unannehmlichkeiten,
    Versand- oder Rücksendekosten und mit Abholpflicht bei nicht transportablen Produkten
    (Art. 37 Abs. 1 und Abs. 5);
  - **Wahlrecht zwischen mindestens zwei** der drei Abhilfen (a) Reparatur (Selbstreparatur durch
    Verbraucher nur unter den engen Voraussetzungen des Art. 37 Abs. 3), (b) Ersatz durch ein
    sicheres Produkt desselben Typs mit mindestens demselben Wert und derselben Qualität oder
    (c) angemessene Erstattung **mindestens in Höhe des gezahlten Preises** (exakte beidseitige
    Wertgrenze `preis - 1` vs. `preis`);
  - **Ausnahme (Art. 37 Abs. 2 UAbs. 2):** Beschränkung auf eine einzige Abhilfemaßnahme nur,
    wenn die beiden anderen unmöglich oder mit unverhältnismäßigen Kosten verbunden sind (exakte
    beidseitige Grenze `0` vs. `1` vs. `2` Abhilfen);
  - **Zwingendes Erstattungs-Auffangrecht (Art. 37 Abs. 2 UAbs. 3):** Anspruch auf Erstattung,
    wenn Reparatur oder Ersatz nicht innerhalb angemessener Frist und ohne erhebliche
    Unannehmlichkeiten abgeschlossen wurden;
  - Entsorgung durch Verbraucher nur bei leichter und sicherer Durchführbarkeit und ohne
    Beeinträchtigung von Erstattung oder Ersatz (Art. 37 Abs. 4);
  - **Cross-Act-Divergenztheorem GPSR Art. 37 ↔ Warenkauf-RL Art. 10, 13–14:** Beweist direkt
    gegen `EuLawLean.Warenkauf.anspruchVertragsbeendigungArt13Abs4Und5` und
    `EuLawLean.Warenkauf.mindestHaftungsdauerMonate`, dass (1) Art. 37 GPSR keine zweistufige
    Abhilfehierarchie kennt, (2) keiner gesetzlichen 24-Monats-Haftungsfrist unterliegt (ErwG 88),
    (3) sich gegen den rückrufverantwortlichen Wirtschaftsakteur statt zwingend den Verkäufer
    richtet und (4) hinsichtlich Doppelabhilfe nach ErwG 90 vs. Wortlaut Art. 37 Abs. 1 eine
    explizite `LesartDoppelabhilfeErwg90` erfordert.
* **Art. 38, Art. 39, Art. 43, Art. 44 und Art. 49 (Freiwillige Vereinbarungen, Haftungsverweis,
  Sanktionen & Verbandsklagen-Brücke zu `EuLawLean.Verbandsklagen`):**
  - Unberührtheit gesetzlicher Pflichten durch freiwillige Vereinbarungen (Art. 38 Abs. 2);
  - Verweis des Art. 43 Abs. 2 auf die am 9. 12. 2026 aufgehobene RL 85/374/EWG — rechtlich
    aufgefangen durch die Umleitungsnorm des Art. 21 RL (EU) 2024/2853 (beidseitige Stichtagsgrenze
    `20261208` vs. `20261209`);
  - Nationale Sanktionspflicht nach Art. 44 (Mitteilungsstichtag `20241213`) sowie Zusammenspiel
    mit dem wörtlichen Kapitel-XI-Ausschluss in Art. 2 Abs. 1 UAbs. 3 Buchst. b;
  - **Cross-Act-Brücke zu `EuLawLean.Verbandsklagen` (Art. 39 & Art. 49 GPSR ↔ Anhang I Nr. `(8)`
    RL (EU) 2020/1828):** Verifiziert anhand `02020L1828-20260802` die Ersetzung der RL 2001/95/EG
    durch VO (EU) 2023/988 unter **Anhang I Nr. `(8)`** ab `20241213` (beidseitige Grenze
    `20241212` vs. `20241213`, ErwG 94) für Verstöße sowohl von Wirtschaftsakteuren als auch von
    Anbietern von Online-Marktplätzen.

Lesarten:
* `LesartDoppelabhilfeErwg90`: Zum Verhältnis von Art. 37 Abs. 1 („Unbeschadet der Richtlinien
  (EU) 2019/770 und (EU) 2019/771“) zu ErwG 90 (kein Doppelanspruch für dasselbe
  Sicherheitsproblem nach bereits erhaltener Abhilfe): `.erwg90KeinDoppelanspruchFuerSelbesRisiko`
  schließt doppelte Abhilfe für dasselbe Sicherheitsproblem aus (lässt andere Vertragswidrigkeiten
  unberührt); `.wortlautUnbeschadetOhneSperre` folgt allein dem operativen Wortlaut des Art. 37
  Abs. 1.

Hinweis zu Abbildungsprüfungen:
* `rfl`-Parameterunabhängigkeitslemmata (wie `art38_vereinbarung_laesst_pflicht_unberuehrt`) und
  zeitunabhängige Hilfsabbildungen (`rueckrufAbhilfeOhneZeitgrenzeArt37`) sind strukturelle
  Repräsentationsprüfungen der formalisierten Regel, keine eigenständigen Rechtsbefunde i. S. v.
  `BEFUNDE.md`.

Nicht modelliert:
* Durchführungsrechtsakt zur Rückrufanzeige-Vorlage (Art. 36 Abs. 3), delegierte Rechtsakte zum
  Betrieb des Safety Gate (Art. 26 Abs. 10) sowie konkrete nationale Bußgeldrahmen nach Art. 44.
* Ausfüllung unbestimmter Begriffe („unverzüglich“, „angemessene Frist“, „erhebliche
  Unannehmlichkeiten“, „unverhältnismäßige Kosten“, „leicht und sicher durchführbar“): sie werden
  als `Option Bool` übergeben und liefern bei `none` ehrlich `Ergebnis.offen`.
-/

namespace EuLawLean.GPSR

open EuLawLean

/-! ## Wörtliche Zitate (`02023R0988-20260529`, ErwG aus `32023R0988`, Drittakte für Cross-Act-Brücken) -/

def art25_1_2 : Zitat := zitat "02023R0988-20260529" "Art. 25 Abs. 1–2"
  "(1) Die Kommission entwickelt, modernisiert und unterhält das Schnellwarnsystem für den \
  Austausch von Informationen über Korrekturmaßnahmen in Bezug auf gefährliche Produkte (im \
  Folgenden „Schnellwarnsystem Safety Gate“) weiter und verbessert seine Effizienz. (2) Die \
  Kommission und die Mitgliedstaaten haben Zugang zum Schnellwarnsystem Safety Gate."

def art26_1_3 : Zitat := zitat "02023R0988-20260529" "Art. 26 Abs. 1 und 3"
  "(1) Die Mitgliedstaaten melden über das Schnellwarnsystem Safety Gate Korrekturmaßnahmen, die \
  von ihren Behörden oder von Wirtschaftsakteuren ergriffen werden, und zwar auf der Grundlage von \
  a) Bestimmungen dieser Verordnung im Zusammenhang mit gefährlichen Produkten, die ein ernstes \
  Risiko für die Gesundheit und Sicherheit von Verbrauchern darstellen, und b) Artikel 20 der \
  Verordnung (EU) 2019/1020."

def art26_4_5_7 : Zitat := zitat "02023R0988-20260529" "Art. 26 Abs. 4–5 und 7"
  "(4) Die nationalen Behörden übermitteln die Meldungen gemäß Absatz 1 unverzüglich, in jedem \
  Fall aber innerhalb von vier Arbeitstagen, nachdem die jeweilige Korrekturmaßnahme ergriffen \
  wurde, über das Schnellwarnsystem Safety Gate. (5) Innerhalb von vier Arbeitstagen nach Erhalt \
  einer vollständigen Meldung überprüft die Kommission diese auf ihre Übereinstimmung mit diesem \
  Artikel und mit den von der Kommission auf der Grundlage des Absatzes 10 festgelegten \
  Anforderungen an den Betrieb des Schnellwarnsystems Safety Gate. Erfüllt die Meldung die \
  Anforderungen dieses Artikels und die genannten Anforderungen, so wird sie von der Kommission an \
  die übrigen Mitgliedstaaten übermittelt."

def art26_7_folge : Zitat := zitat "02023R0988-20260529" "Art. 26 Abs. 7"
  "Meldet ein Mitgliedstaat Korrekturmaßnahmen im Zusammenhang mit Produkten, die ein ernstes \
  Risiko darstellen, so melden die übrigen Mitgliedstaaten über das Schnellwarnsystem Safety Gate \
  die Korrekturmaßnahmen oder sonstigen Maßnahmen, die sie im Zusammenhang mit denselben Produkten \
  ergriffen haben, und alle sonstigen relevanten Informationen, darunter die Ergebnisse etwaiger \
  durchgeführter Tests oder Analysen, unverzüglich, in jedem Fall aber innerhalb von vier \
  Arbeitstagen nach Ergreifen der Maßnahmen."

def art27_1 : Zitat := zitat "02023R0988-20260529" "Art. 27 Abs. 1"
  "Die Kommission unterhält ein Webportal, das es Wirtschaftsakteuren und Anbietern von \
  Online-Marktplätzen ermöglicht, Marktüberwachungsbehörden und Verbrauchern auf einfache Art und \
  Weise Informationen nach Artikel 9 Absätze 8 und 9, Artikel 10 Absatz 2 Buchstabe c, Artikel 11 \
  Absätze 2 und 8, Artikel 12 Absatz 4, Artikel 20 und Artikel 22 zur Verfügung zu stellen (im \
  Folgenden „Safety-Business-Gateway“)."

def art35_1_4 : Zitat := zitat "02023R0988-20260529" "Art. 35 Abs. 1 und 4"
  "Im Falle eines Produktsicherheitsrückrufs oder wenn Verbrauchern Informationen zur Kenntnis \
  gebracht werden müssen, um die sichere Verwendung eines Produkts zu gewährleisten (im Folgenden \
  „Sicherheitswarnung“), stellen Wirtschaftsakteure im Einklang mit ihren jeweiligen Pflichten \
  nach den Artikeln 9, 10, 11 und 12 und Anbieter von Online-Marktplätzen im Einklang mit ihren \
  Pflichten nach Artikel 22 Absatz 12 sicher, dass alle betroffenen Verbraucher, die sie ermitteln \
  können, direkt und unverzüglich unterrichtet werden. Wirtschaftsakteure und gegebenenfalls \
  Anbieter von Online-Marktplätzen, die personenbezogene Daten ihrer Kunden erheben, nutzen diese \
  Informationen für Rückrufe und Sicherheitswarnungen."

def art35_4_fallback : Zitat := zitat "02023R0988-20260529" "Art. 35 Abs. 4"
  "Können nicht alle betroffenen Verbraucher gemäß Absatz 1 kontaktiert werden, so verbreiten \
  Wirtschaftsakteure und Anbieter von Online-Marktplätzen im Einklang mit ihren jeweiligen Pflichten \
  über andere geeignete Kanäle eine klare und sichtbare Rückrufanzeige oder Sicherheitswarnung, um \
  die größtmögliche Reichweite zu gewährleisten, einschließlich, falls verfügbar, über die Website \
  des Unternehmens, Kanäle auf sozialen Medien, Newsletter und Verkaufsstellen sowie gegebenenfalls \
  Ankündigungen in Massenmedien und anderen Kommunikationskanälen. Diese Informationen müssen für \
  Menschen mit Behinderungen zugänglich sein."

def art36_1_2 : Zitat := zitat "02023R0988-20260529" "Art. 36 Abs. 1–2"
  "(1) Werden Verbraucher gemäß Artikel 35 Absätze 1 und 4 schriftlich über einen \
  Produktsicherheitsrückruf unterrichtet, so erfolgt dies in Form einer Rückrufanzeige. (2) Eine \
  Rückrufanzeige, die für die Verbraucher leicht verständlich ist, muss in der oder den Sprachen \
  des oder der Mitgliedstaaten verfügbar sein, in denen das Produkt auf dem Markt bereitgestellt \
  wurde, und folgende Elemente enthalten: a) eine Überschrift, die aus den Worten \
  „Produktsicherheitsrückruf“ besteht, b) eine klare Beschreibung des zurückgerufenen Produkts, \
  einschließlich i) Abbildung, Name und Marke des Produkts, ii) Produktionskennnummern, wie etwa \
  Chargen- oder Seriennummer, und gegebenenfalls einer grafischen Darstellung, wo diese auf dem \
  Produkt zu finden sind, sowie iii) Angaben dazu, wann, wo und von wem das Produkt verkauft wurde \
  (sofern verfügbar); c) eine klare Beschreibung der mit dem zurückgerufenen Produkt verbundenen \
  Gefahr, wobei Elemente zu vermeiden sind, die die Risikowahrnehmung der Verbraucher \
  beeinträchtigen können, wie etwa die Verwendung von Begriffen und Formulierungen wie \
  „freiwillig“, „vorsorglich“, „im Ermessen“, „in seltenen Situationen“ oder „in spezifischen \
  Situationen“ oder Hinweise, dass keine Unfälle gemeldet wurden, d) eine klare Beschreibung, wie \
  Verbraucher vorgehen sollten, einschließlich einer Anweisung, die Verwendung des zurückgerufenen \
  Produkts unverzüglich einzustellen, e) eine klare Beschreibung der den Verbrauchern gemäß \
  Artikel 37 zur Verfügung stehenden Abhilfemaßnahmen, f) eine gebührenfreie Telefonnummer oder \
  einen interaktiven Online-Dienst, bei dem Verbraucher mehr Informationen in der oder den \
  jeweiligen Amtssprachen der Union erhalten können, und g) eine Aufforderung, die Informationen \
  über den Rückruf gegebenenfalls an andere Personen weiterzuleiten."

def art37_1_2 : Zitat := zitat "02023R0988-20260529" "Art. 37 Abs. 1–2"
  "(1) Unbeschadet der Richtlinien (EU) 2019/770 und (EU) 2019/771 bietet im Falle eines \
  Produktsicherheitsrückrufs, der von einem Wirtschaftsakteur eingeleitet oder von einer \
  zuständigen nationalen Behörde angeordnet wurde, der für den Produktsicherheitsrückruf \
  verantwortliche Wirtschaftsakteur dem Verbraucher wirksame, kostenfreie und zeitnahe Abhilfe an. \
  (2) Unbeschadet anderer Abhilfemaßnahmen, die der für den Rückruf verantwortliche \
  Wirtschaftsakteur dem Verbraucher möglicherweise anbietet, bietet der Wirtschaftsakteur dem \
  Verbraucher die Wahl zwischen mindestens zwei der folgenden Abhilfemaßnahmen: a) Reparatur des \
  zurückgerufenen Produkts, b) Ersatz des zurückgerufenen Produkts durch ein sicheres Produkt \
  desselben Typs mit mindestens demselben Wert und derselben Qualität oder c) angemessene \
  Erstattung des Wertes des zurückgerufenen Produkts, sofern der Erstattungsbetrag mindestens dem \
  vom Verbraucher gezahlten Preis entspricht. Abweichend von Unterabsatz 1 kann der \
  Wirtschaftsakteur dem Verbraucher nur eine einzige Abhilfemaßnahme anbieten, wenn andere \
  Abhilfemaßnahmen unmöglich wären oder dem für den Produktsicherheitsrückruf verantwortlichen \
  Wirtschaftsakteur im Vergleich zur vorgeschlagenen Abhilfemaßnahme Kosten auferlegen würden, die \
  unter Berücksichtigung aller Umstände unverhältnismäßig wären, einschließlich der Frage, ob die \
  alternative Abhilfemaßnahme ohne erhebliche Unannehmlichkeiten für den Verbraucher bereitgestellt \
  werden könnte. Der Verbraucher hat stets Anspruch auf Erstattung des Produkts, wenn der für den \
  Produktsicherheitsrückruf verantwortliche Wirtschaftsakteur die Reparatur oder den Ersatz nicht \
  innerhalb einer angemessenen Frist und ohne erhebliche Unannehmlichkeiten für den Verbraucher \
  abgeschlossen hat."

def art37_3_5 : Zitat := zitat "02023R0988-20260529" "Art. 37 Abs. 3–5"
  "(3) Eine Reparatur durch einen Verbraucher wird nur dann als wirksame Abhilfemaßnahme erachtet, \
  wenn sie vom Verbraucher leicht und sicher durchgeführt werden kann und dies in der \
  Rückrufanzeige vorgesehen ist. In diesen Fällen stellt der für den Produktsicherheitsrückruf \
  verantwortliche Wirtschaftsakteur Verbrauchern die erforderlichen Anweisungen, kostenlose \
  Ersatzteile oder Software-Aktualisierungen zur Verfügung. Durch die Reparatur durch einen \
  Verbraucher dürfen dem Verbraucher nicht die in den Richtlinien (EU) 2019/770 und (EU) 2019/771 \
  vorgesehenen Rechte vorenthalten werden. (4) Die Entsorgung des Produkts durch Verbraucher wird \
  nur dann in die von Verbrauchern gemäß Artikel 36 Absatz 2 Buchstabe d zu ergreifenden Maßnahmen \
  einbezogen, wenn diese Entsorgung vom Verbraucher leicht und sicher durchgeführt werden kann, \
  und berührt nicht das Recht des Verbrauchers auf Erstattung oder Ersatz des zurückgerufenen \
  Produkts gemäß Absatz 1 des vorliegenden Artikels. (5) Die Abhilfemaßnahme darf keine \
  erheblichen Unannehmlichkeiten für den Verbraucher mit sich bringen. Der Verbraucher trägt nicht \
  die Kosten für den Versand oder die anderweitige Rückgabe des Produkts. Bei Produkten, die \
  aufgrund ihrer Beschaffenheit nicht transportabel sind, sorgt der Wirtschaftsakteur dafür, dass \
  das Produkt abgeholt wird."

def art38_2 : Zitat := zitat "02023R0988-20260529" "Art. 38 Abs. 2"
  "Freiwillige Verpflichtungen im Rahmen solcher Vereinbarungen lassen die Pflichten von \
  Wirtschaftsakteuren und Anbietern von Online-Marktplätzen im Rahmen dieser Verordnung und \
  anderen einschlägigen Unionsrechts unberührt."

def art39_verbandsklagen : Zitat := zitat "02023R0988-20260529" "Art. 39"
  "Die Richtlinie (EU) 2020/1828 ist auf Verbandsklagen gegen Verstöße von Wirtschaftsakteuren und \
  Anbietern von Online-Marktplätzen gegen Bestimmungen dieser Verordnung, die den \
  Kollektivinteressen von Verbrauchern schaden oder schaden können, anwendbar."

def art43_1_2 : Zitat := zitat "02023R0988-20260529" "Art. 43 Abs. 1–2"
  "(1) Eine Entscheidung aufgrund dieser Verordnung, mit der Beschränkungen für das \
  Inverkehrbringen eines Produkts oder seine Bereitstellung auf dem Markt auferlegt oder seine \
  Rücknahme vom Markt oder sein Rückruf angeordnet werden, berührt in keiner Weise eine eventuelle \
  Bewertung der Haftung der betreffenden Partei nach Maßgabe des im fraglichen Fall anwendbaren \
  nationalen Rechts. (2) Diese Verordnung lässt die Richtlinie 85/374/EWG des Rates ( 9 ) \
  unberührt."

def art44_1_3 : Zitat := zitat "02023R0988-20260529" "Art. 44 Abs. 1–3"
  "(1) Die Mitgliedstaaten erlassen Vorschriften über Sanktionen, die bei Verstößen gegen diese \
  Verordnung, durch die Wirtschaftsakteuren und Anbietern von Online-Marktplätzen Pflichten \
  auferlegt werden, zu verhängen sind, und ergreifen alle erforderlichen Maßnahmen, um \
  sicherzustellen, dass sie im Einklang mit dem nationalen Recht umgesetzt werden. (2) Die \
  vorgesehenen Sanktionen müssen wirksam, verhältnismäßig und abschreckend sein. (3) Die \
  Mitgliedstaaten teilen der Kommission diese Vorschriften und Maßnahmen bis zum 13. Dezember 2024 \
  mit, sofern eine solche Mitteilung nicht zu einem früheren Zeitpunkt erfolgt ist, und teilen ihr \
  unverzüglich alle späteren Änderungen mit, die sich auf sie auswirken."

def art49_aenderung_verbandsklagen : Zitat := zitat "02023R0988-20260529" "Art. 49"
  "In Anhang I der Richtlinie (EU) 2020/1828 erhält Nummer 8 folgende Fassung: „8. Verordnung (EU) \
  2023/988 des Europäischen Parlaments und des Rates vom 10. Mai 2023 über die allgemeine \
  Produktsicherheit, zur Änderung der Verordnung (EU) Nr. 1025/2012 des Europäischen Parlaments \
  und des Rates und der Richtlinie (EU) 2020/1828 des Europäischen Parlaments und des Rates sowie \
  zur Aufhebung der Richtlinie 2001/95/EG des Europäischen Parlaments und des Rates und der \
  Richtlinie 87/357/EWG des Rates (ABl. L 135 vom 23.5.2023, S. 1).“"

def rl2020_1828_anhangI_nr8 : Zitat := zitat "02020L1828-20260802" "Anhang I Nr. (8)"
  "(8) Verordnung (EU) 2023/988 des Europäischen Parlaments und des Rates vom 10. Mai 2023 über \
  die allgemeine Produktsicherheit, zur Änderung der Verordnung (EU) Nr. 1025/2012 des \
  Europäischen Parlaments und des Rates und der Richtlinie (EU) 2020/1828 des Europäischen \
  Parlaments und des Rates sowie zur Aufhebung der Richtlinie 2001/95/EG des Europäischen \
  Parlaments und des Rates und der Richtlinie 87/357/EWG des Rates (ABl. L 135 vom 23.5.2023, \
  S. 1)."

def pld_art21_umleitung_gpsr : Zitat := zitat "02024L2853-20241118" "Art. 21"
  "Die Richtlinie 85/374/EWG wird mit Wirkung vom 9. Dezember 2026 aufgehoben. Sie gilt jedoch \
  weiterhin für Produkte, die vor diesem Zeitpunkt in Verkehr gebracht oder in Betrieb genommen \
  wurden. Bezugnahmen auf die aufgehobene Richtlinie gelten als Bezugnahmen auf die vorliegende \
  Richtlinie und sind nach Maßgabe der Entsprechungstabelle im Anhang zu lesen."

def erwg88_unterschied_warenkauf : Zitat := zitat "32023R0988" "ErwG 88"
  "Folglich gibt es große Unterschiede zwischen den beiden Arten möglicher Abhilfen: Erstens \
  sollte es im Falle eines Produktrückrufs gemäß dieser Verordnung keine zeitliche Beschränkung \
  für die Inanspruchnahme der Abhilfemaßnahmen geben; zweitens sollten Verbraucher das Recht \
  haben, von dem betreffenden Wirtschaftsakteur Abhilfemaßnahmen zu verlangen, jedoch nicht \
  unbedingt vom Unternehmer. Darüber hinaus sollten Verbraucher im Falle eines Rückrufs nicht \
  nachweisen müssen, dass das Produkt gefährlich ist."

def erwg90_keine_doppelabhilfe : Zitat := zitat "32023R0988" "ErwG 90"
  "Sobald Verbraucher im Anschluss an einen Rückruf Abhilfe erhalten haben, haben sie keinen \
  Anspruch auf Abhilfe wegen Vertragswidrigkeit der Ware aus Gründen im Zusammenhang mit der \
  Tatsache, dass die Ware gefährlich war, da die Vertragswidrigkeit nicht mehr besteht. Auch haben \
  Verbraucher, wenn sie ihr Recht auf Abhilfe gemäß der Richtlinie (EU) 2019/770 oder der \
  Richtlinie (EU) 2019/771 geltend machen, keinen Anspruch auf Abhilfe gemäß dieser Verordnung \
  wegen desselben Sicherheitsproblems."

def erwg94_verbandsklagen_stichtag : Zitat := zitat "32023R0988" "ErwG 94"
  "Die genannte Richtlinie sollte ab dem Geltungsbeginn dieser Verordnung auf Verbandsklagen gegen \
  Verstöße durch Wirtschaftsakteure oder Anbieter von Online-Marktplätzen gegen Bestimmungen \
  dieser Verordnung Anwendung finden, sofern die Verstöße den Kollektivinteressen von Verbrauchern \
  schaden oder schaden können. Bis zu diesem Zeitpunkt sollten sich die Verbraucher auf die \
  Anwendbarkeit der Richtlinie (EU) 2020/1828 gemäß Anhang I Nummer 8 jener Richtlinie berufen \
  können."

/-! ## 1. Safety Gate Schnellwarnsystem und 4-Arbeitstage-Fristen (Art. 25–27) -/

/-- Höchstfrist in Art. 26 Abs. 4, Abs. 5 und Abs. 7: 4 Arbeitstage. -/
def fristSafetyGateArbeitstage : Nat := 4

/-- Art. 26 Abs. 1–3: Besteht eine zwingende Meldepflicht des Mitgliedstaats im Schnellwarnsystem
    Safety Gate?
    * Zwingend (`.ja`) bei ergriffener Korrekturmaßnahme wegen eines **ernsten Risikos** (Abs. 1).
    * Fakultativ / keine zwingende Pflicht (`.nein`) bei bloß geplanten Maßnahmen (Abs. 2) oder
      nicht ernsten Risiken (Abs. 3 Satz 2 „können“). -/
def safetyGateZwingendMeldepflichtigArt26 (massnahmeErgriffen : Bool)
    (ernstesRisiko : Option Bool) : Ergebnis :=
  if !massnahmeErgriffen then .nein
  else vonOption ernstesRisiko

/-- Art. 26 Abs. 4 (Erstmeldung nationale Behörde) und Abs. 7 (Folgemaßnahmen übrige
    Mitgliedstaaten): „unverzüglich, in jedem Fall aber innerhalb von vier Arbeitstagen“. -/
def safetyGateBehoerdenFristKonform (arbeitstage : Nat)
    (unverzueglichErfuellt : Option Bool) : Ergebnis :=
  if arbeitstage > fristSafetyGateArbeitstage then .nein
  else vonOption unverzueglichErfuellt

/-- Art. 26 Abs. 5 (Kommissionsprüfung und Weiterleitung nach Erhalt einer vollständigen Meldung):
    Feste 4-Arbeitstage-Frist ohne zusätzliches Merkmal „unverzüglich“. -/
def safetyGateKommissionsFristKonform (arbeitstage : Nat) : Bool :=
  arbeitstage ≤ fristSafetyGateArbeitstage

/-! ## 2. Direkte Verbraucherunterrichtung und Rückrufanzeige (Art. 35–36) -/

/-- Art. 35 Abs. 1 und 4: Ordnungsgemäße Unterrichtung der Verbraucher bei Produktsicherheitsrückruf
    oder Sicherheitswarnung. -/
structure VerbraucherUnterrichtungArt35 where
  /-- Abs. 1: Wurden alle anhand vorhandener Kundendaten ermittelbaren Verbraucher direkt und
      unverzüglich unterrichtet? -/
  alleErmittelbarenDirektUndUnverzueglich : Option Bool
  /-- Abs. 4: Konnten *alle* betroffenen Verbraucher bereits nach Abs. 1 direkt erreicht werden? -/
  alleBetroffenenDirektErreicht : Bool
  /-- Abs. 4: Falls nicht alle direkt erreichbar: klare, sichtbare und barrierefreie
      Rückrufanzeige/Sicherheitswarnung über breite geeignete Kanäle verbreitet? -/
  breiteBarrierefreieVeroeffentlichung : Bool
deriving DecidableEq, Repr

/-- Prüft die Konformität der Verbraucherunterrichtung nach Art. 35 Abs. 1 und 4. -/
def unterrichtungKonformArt35 (u : VerbraucherUnterrichtungArt35) : Ergebnis :=
  if !u.alleBetroffenenDirektErreicht && !u.breiteBarrierefreieVeroeffentlichung then
    .nein
  else
    vonOption u.alleErmittelbarenDirektUndUnverzueglich

/-- Art. 36 Abs. 2 Buchst. a–g: Inhaltliche Anforderungen an eine schriftliche Rückrufanzeige
    einschließlich des **Verharmlosungsverbots in Buchst. c**. -/
structure RueckrufanzeigeArt36 where
  /-- Sprache(n) des/der Mitgliedstaaten, in denen das Produkt bereitgestellt wurde, leicht verständlich. -/
  spracheUndVerstaendlichkeitKonform : Bool
  /-- Buchst. a: Überschrift besteht aus den Worten „Produktsicherheitsrückruf“. -/
  ueberschriftProduktsicherheitsrueckruf : Bool
  /-- Buchst. b: Klare Produktbeschreibung inkl. Abbildung, Name, Marke, Chargen- oder Seriennummer
      und ggf. Verkaufsangaben. -/
  produktbeschreibungVollstaendig : Bool
  /-- Buchst. c: Klare Gefahrenbeschreibung vorhanden. -/
  gefahrenbeschreibungKlar : Bool
  /-- Buchst. c (**Verharmlosungsverbot**): Enthält die Anzeige risikoverharmlosende Formulierungen
      wie „freiwillig“, „vorsorglich“, „im Ermessen“, „in seltenen Situationen“, „in spezifischen
      Situationen“ oder Hinweise, dass keine Unfälle gemeldet wurden? (`true` = Verstoß!). -/
  enthaeltVerharmlosendeBegriffe : Bool
  /-- Buchst. d: Klare Handlungsanweisung inkl. Aufforderung zur unverzüglichen Nutzungseinstellung. -/
  anweisungNutzungEinstellen : Bool
  /-- Buchst. e: Klare Beschreibung der Abhilfemaßnahmen nach Art. 37. -/
  beschreibungAbhilfenArt37 : Bool
  /-- Buchst. f: Gebührenfreie Telefonnummer oder interaktiver Online-Dienst in der/den
      Amtssprachen der Union. -/
  kostenfreierKontaktkanal : Bool
  /-- Buchst. g: Aufforderung zur Weiterleitung an andere Personen. -/
  aufforderungWeiterleitung : Bool
deriving DecidableEq, Repr

/-- Prüft, ob eine schriftliche Rückrufanzeige allen Anforderungen des Art. 36 Abs. 2 Buchst. a–g
    genügt. Die Verwendung verharmlosender Begriffe (Buchst. c) macht die Anzeige zwingend
    rechtswidrig (`false`). -/
def rueckrufanzeigeKonformArt36 (r : RueckrufanzeigeArt36) : Bool :=
  r.spracheUndVerstaendlichkeitKonform &&
    r.ueberschriftProduktsicherheitsrueckruf &&
    r.produktbeschreibungVollstaendig &&
    r.gefahrenbeschreibungKlar &&
    !r.enthaeltVerharmlosendeBegriffe &&
    r.anweisungNutzungEinstellen &&
    r.beschreibungAbhilfenArt37 &&
    r.kostenfreierKontaktkanal &&
    r.aufforderungWeiterleitung

/-! ## 3. Zwingende Abhilfemaßnahmen bei Rückruf (Art. 37) & Cross-Act-Vergleich mit Warenkauf-RL -/

/-- Die drei in Art. 37 Abs. 2 Buchst. a–c genannten Abhilfemaßnahmen. -/
inductive RueckrufAbhilfeArt where
  | reparatur
  | ersatz
  | erstattung
deriving DecidableEq, Repr

/-- Sachverhalt zur Prüfung des Abhilfeangebots des rückrufverantwortlichen Wirtschaftsakteurs
    nach Art. 37 Abs. 1 bis Abs. 5. -/
structure RueckrufAbhilfeAngebotArt37 where
  /-- Buchst. a: Wird Reparatur angeboten? -/
  reparaturAngeboten : Bool
  /-- Abs. 3: Soll die Reparatur durch den Verbraucher selbst erfolgen? -/
  reparaturDurchVerbraucher : Bool
  /-- Abs. 3: Falls Selbstreparatur: leicht & sicher durchführbar, in Rückrufanzeige vorgesehen
      und kostenlose Anweisungen/Ersatzteile/Software-Updates bereitgestellt? -/
  selbstreparaturBedingungenErfuellt : Option Bool
  /-- Buchst. b: Wird Ersatz durch ein sicheres Produkt desselben Typs mit mindestens demselben
      Wert und derselben Qualität angeboten? -/
  ersatzGleichwertigAngeboten : Bool
  /-- Buchst. c: Wird Erstattung angeboten? -/
  erstattungAngeboten : Bool
  /-- Vom Verbraucher gezahlter Preis (z. B. in Cent). -/
  gezahlterPreis : Nat
  /-- Angebotener Erstattungsbetrag (z. B. in Cent; muss `≥ gezahlterPreis` sein, Buchst. c). -/
  angebotenerErstattungsbetrag : Nat
  /-- Abs. 2 UAbs. 2: Nur relevant bei genau einer angebotenen Abhilfe — wären die anderen beiden
      Abhilfen unmöglich oder mit unverhältnismäßigen Kosten für den Wirtschaftsakteur verbunden? -/
  andereZweiUnmoeglichOderUnverhaeltnismaessig : Option Bool
  /-- Abs. 1 & 5: Kostenfrei für den Verbraucher (insbesondere keine Versand- oder Rücksendekosten)
      und bei nicht transportablen Produkten Abholung durch den Wirtschaftsakteur? -/
  kostenfreiUndTransportKonform : Bool
  /-- Abs. 1 & 5: Zeitnah und ohne erhebliche Unannehmlichkeiten für den Verbraucher? -/
  zeitnahUndOhneErheblicheUnannehmlichkeiten : Option Bool
deriving DecidableEq, Repr

/-- Prüft, ob die angebotene Reparatur wirksam i. S. v. Art. 37 Abs. 2 Buchst. a und Abs. 3 ist. -/
def reparaturWirksamArt37 (a : RueckrufAbhilfeAngebotArt37) : Ergebnis :=
  if !a.reparaturAngeboten then .nein
  else if !a.reparaturDurchVerbraucher then .ja
  else vonOption a.selbstreparaturBedingungenErfuellt

/-- Prüft, ob die angebotene Erstattung die gesetzliche Wertuntergrenze des Art. 37 Abs. 2
    Buchst. c wahrt (`angebotenerErstattungsbetrag ≥ gezahlterPreis`). -/
def erstattungWertkonformArt37 (a : RueckrufAbhilfeAngebotArt37) : Bool :=
  a.erstattungAngeboten && a.angebotenerErstattungsbetrag ≥ a.gezahlterPreis

/-- Anzahl der sicher wirksam angebotenen der drei Abhilfemaßnahmen nach Art. 37 Abs. 2 Buchst. a–c. -/
def anzahlWirksamerAbhilfenArt37 (a : RueckrufAbhilfeAngebotArt37) : Nat :=
  (if reparaturWirksamArt37 a == .ja then 1 else 0) +
  (if a.ersatzGleichwertigAngeboten then 1 else 0) +
  (if erstattungWertkonformArt37 a then 1 else 0)

/-- Art. 37 Abs. 1–3 und Abs. 5: Entspricht das Rückruf-Abhilfeangebot den unionsrechtlichen
    Anforderungen?
    * Fehlende Kostenfreiheit oder Transport- oder Abholverstoß (Abs. 1, Abs. 5): stets `.nein`.
    * `0` wirksame Abhilfen (und keine offene Selbstreparatur-Wertung): `.nein`.
    * `≥ 2` wirksame Abhilfen: Wahlpflicht des Art. 37 Abs. 2 UAbs. 1 erfüllt; Gesamtkonformität
      hängt noch an `zeitnahUndOhneErheblicheUnannehmlichkeiten`.
    * Genau `1` wirksame Abhilfe: nur zulässig bei Erfüllung der engen Ausnahme des Art. 37 Abs. 2
      UAbs. 2 (`andereZweiUnmoeglichOderUnverhaeltnismaessig = some true`, bei `none` → `.offen`).
    * Angebotene, aber unter dem gezahlten Preis liegende Erstattung zählt nicht als wirksame
      Abhilfe nach Art. 37 Abs. 2 Buchst. c. -/
def abhilfeAngebotKonformArt37 (a : RueckrufAbhilfeAngebotArt37) : Ergebnis :=
  if !a.kostenfreiUndTransportKonform then
    .nein
  else
    let n := anzahlWirksamerAbhilfenArt37 a
    let repOffen := reparaturWirksamArt37 a == .offen
    let wahlOk : Ergebnis :=
      if n ≥ 2 then
        .ja
      else if n == 1 then
        if repOffen then .offen
        else vonOption a.andereZweiUnmoeglichOderUnverhaeltnismaessig
      else
        if repOffen then .offen else .nein
    ergebnisUnd wahlOk (vonOption a.zeitnahUndOhneErheblicheUnannehmlichkeiten)

/-- Art. 37 Abs. 2 UAbs. 3: Zwingender Erstattungsanspruch des Verbrauchers, wenn der für den
    Rückruf verantwortliche Wirtschaftsakteur Reparatur oder Ersatz nicht innerhalb angemessener
    Frist und ohne erhebliche Unannehmlichkeiten abgeschlossen hat. -/
def erstattungsAuffangAnspruchArt37Abs2Uabs3
    (reparaturOderErsatzFristgerechtUndZumutbarAbgeschlossen : Option Bool) : Ergebnis :=
  ergebnisNicht (vonOption reparaturOderErsatzFristgerechtUndZumutbarAbgeschlossen)

/-- Art. 37 Abs. 1 i. V. m. ErwG 88 (strukturelle Repräsentation, kein eigenständiger Rechtsbefund
    i. S. v. `BEFUNDE.md`): Bildet die in ErwG 88 genannte Zeitunabhängigkeit der Rückrufabhilfe
    (im Kontrast zur 24-Monats-Frist des Art. 10 RL (EU) 2019/771) durch bewusste Unabhängigkeit vom
    Parameter `_monateSeitLieferung` ab. -/
def rueckrufAbhilfeOhneZeitgrenzeArt37 (rueckrufBesteht : Bool)
    (_monateSeitLieferung : Nat) : Bool :=
  rueckrufBesteht

/-- Auslegungslesart zum Verhältnis von Art. 37 Abs. 1 („Unbeschadet der Richtlinien (EU) 2019/770
    und (EU) 2019/771“) zu ErwG 90 (Ausschluss doppelter Abhilfe für dasselbe Sicherheitsproblem). -/
inductive LesartDoppelabhilfeErwg90 where
  /-- ErwG 90: Nach erhaltener Abhilfe wegen desselben Sicherheitsproblems besteht kein zweiter
      Abhilfeanspruch nach der jeweils anderen Rechtsgrundlage; andere Vertragswidrigkeiten bleiben
      unberührt. -/
  | erwg90KeinDoppelanspruchFuerSelbesRisiko
  /-- Strenger operativer Wortlaut des Art. 37 Abs. 1 („Unbeschadet“) ohne ausdrückliche
      Anrechnungsklausel im Artikeltext. -/
  | wortlautUnbeschadetOhneSperre
deriving DecidableEq, Repr

/-- Besteht nach bereits erhaltener Gewährleistungsabhilfe (RL 2019/771) bzw. Rückrufabhilfe
    (Art. 37 GPSR) noch ein paralleler Anspruch wegen **desselben Sicherheitsproblems**? -/
def parallelerAnspruchFuerSelbesSicherheitsproblem
    (lesart : LesartDoppelabhilfeErwg90) (abhilfeFuerSelbesProblemBereitsErhalten : Bool) : Bool :=
  if !abhilfeFuerSelbesProblemBereitsErhalten then true
  else
    match lesart with
    | .erwg90KeinDoppelanspruchFuerSelbesRisiko => false
    | .wortlautUnbeschadetOhneSperre => true

/-! ## 4. Freiwillige Vereinbarungen (Art. 38), Haftung (Art. 43), Sanktionen (Art. 44) & Verbandsklagen (Art. 39, 49) -/

/-- Art. 38 Abs. 2: Eine freiwillige Sicherheitsvereinbarung vermindert gesetzliche GPSR-Pflichten
    niemals. -/
def gesetzlichePflichtTrotzVereinbarungArt38 (pflichtBestehtOhneVereinbarung : Bool)
    (_freiwilligeVereinbarungAbgeschlossen : Bool) : Bool :=
  pflichtBestehtOhneVereinbarung

/-- Maßgebliche Produkthaftungsrichtlinie hinter dem wörtlichen Verweis in Art. 43 Abs. 2 GPSR
    („lässt die Richtlinie 85/374/EWG des Rates unberührt“) unter Berücksichtigung der
    Aufhebungs- und Umleitungsnorm des Art. 21 RL (EU) 2024/2853 zum 9. Dezember 2026 (`20261209`). -/
inductive MassgeblicheProdukthaftungsRL where
  | rl85_374_alt
  | rl2024_2853_neuUeberArt21Umleitung
deriving DecidableEq, Repr

/-- Bestimmt anhand des Inverkehrbringensdatums des Produkts, welche Produkthaftungsrichtlinie
    über Art. 43 Abs. 2 GPSR i. V. m. Art. 21 RL (EU) 2024/2853 unberührt bleibt (beidseitige
    Grenze `20261208` vs. `20261209`). -/
def unberuehrteProdukthaftungsRLArt43Abs2 (inverkehrbringen : DatumZahl) :
    MassgeblicheProdukthaftungsRL :=
  if inverkehrbringen < EuLawLean.Verbandsklagen.stichtagPLDUmleitung then
    .rl85_374_alt
  else
    .rl2024_2853_neuUeberArt21Umleitung

/-- Art. 44 Abs. 3: Ist die Mitteilung nationaler Sanktionsvorschriften an die Kommission bis zum
    13. Dezember 2024 (`20241213`) rechtzeitig erfolgt? -/
def sanktionsMitteilungFristgerechtArt44Abs3 (mitteilungsDatum : DatumZahl) : Bool :=
  mitteilungsDatum ≤ stichtagGPSR

/-- Art. 39 und Art. 49 GPSR i. V. m. Anhang I Nr. `(8)` RL (EU) 2020/1828 (`02020L1828-20260802`)
    und ErwG 94 GPSR: Status der GPSR im Anhang I der Verbandsklagen-Richtlinie am `stichtag`.
    * Vor dem 13. 12. 2024 (`stichtag < 20241213`): Nr. `(8)` erfasste noch die Vorgängerrichtlinie
      RL 2001/95/EG, noch nicht die GPSR (`.nichtInAnhangI` für VO (EU) 2023/988).
    * Ab dem 13. 12. 2024 (`20241213 ≤ stichtag`): VO (EU) 2023/988 steht unmittelbar unter
      **Anhang I Nr. `(8)`** (`EuLawLean.Verbandsklagen.AnhangIStatus.direktInAnhangI 8`). -/
def gpsrStatusInVerbandsklagenAnhangI (stichtag : EuLawLean.Verbandsklagen.DatumZahl) :
    EuLawLean.Verbandsklagen.AnhangIStatus :=
  if stichtagGPSR ≤ stichtag then
    .direktInAnhangI 8
  else
    .nichtInAnhangI

/-- Adressatenkreis einer Verbandsklage nach Art. 39 GPSR: erfasst sowohl Wirtschaftsakteure als
    auch Anbieter von Online-Marktplätzen, sofern der Verstoß Kollektivinteressen von Verbrauchern
    schadet oder schaden kann. -/
inductive VerbandsklageBeklagterArt39 where
  | wirtschaftsakteur
  | anbieterOnlineMarktplatz
  | verbraucherPrivatperson
deriving DecidableEq, Repr

/-- Art. 39 GPSR i. V. m. Art. 2 Abs. 1 RL (EU) 2020/1828: Ist eine Verbandsklage wegen eines
    GPSR-Verstoßes dem Grunde nach eröffnet? -/
def verbandsklageEroeffnetArt39 (stichtag : DatumZahl)
    (beklagter : VerbandsklageBeklagterArt39)
    (schadetOderKannKollektivinteressenSchaden : Option Bool) : Ergebnis :=
  if gpsrStatusInVerbandsklagenAnhangI stichtag != .direktInAnhangI 8 then
    .nein
  else
    match beklagter with
    | .verbraucherPrivatperson => .nein
    | .wirtschaftsakteur | .anbieterOnlineMarktplatz =>
        vonOption schadetOderKannKollektivinteressenSchaden

/-! ## Beidseitige Grenzen, Beispiele, Cross-Act-Theoreme und universelle Sätze -/

/-! ### Safety Gate 4-Arbeitstage-Grenzen (Art. 26 Abs. 4, 5, 7: `4` vs. `5`) -/

/-- Beidseitige Fristgrenzen für alle drei 4-Arbeitstage-Fristen in Art. 26:
    `4` Arbeitstage zulässig (bei Behörden ehrlich unter Vorbehalt „unverzüglich“),
    `5` Arbeitstage unbedingt unzulässig. -/
theorem safetyGate_4arbeitstage_beidseitig :
    safetyGateBehoerdenFristKonform 4 (some true) = .ja ∧
    safetyGateBehoerdenFristKonform 4 none = .offen ∧
    safetyGateBehoerdenFristKonform 5 (some true) = .nein ∧
    safetyGateKommissionsFristKonform 4 = true ∧
    safetyGateKommissionsFristKonform 5 = false := by
  decide

/-! ### Rückrufanzeige und Verharmlosungsverbot (Art. 36 Abs. 2 Buchst. c) -/

def beispielVollstaendigeRueckrufanzeige : RueckrufanzeigeArt36 where
  spracheUndVerstaendlichkeitKonform := true
  ueberschriftProduktsicherheitsrueckruf := true
  produktbeschreibungVollstaendig := true
  gefahrenbeschreibungKlar := true
  enthaeltVerharmlosendeBegriffe := false
  anweisungNutzungEinstellen := true
  beschreibungAbhilfenArt37 := true
  kostenfreierKontaktkanal := true
  aufforderungWeiterleitung := true

/-- Art. 36 Abs. 2 Buchst. c (universell): Jede Verwendung verharmlosender Begriffe („freiwillig“,
    „vorsorglich“, „in seltenen Situationen“ usw.) macht eine Rückrufanzeige zwingend unzulässig —
    selbst wenn alle übrigen Pflichtelemente erfüllt sind. -/
theorem verharmlosung_macht_rueckrufanzeige_immer_unzulaessig (r : RueckrufanzeigeArt36)
    (hv : r.enthaeltVerharmlosendeBegriffe = true) :
    rueckrufanzeigeKonformArt36 r = false := by
  simp [rueckrufanzeigeKonformArt36, hv]

theorem rueckrufanzeige_beispiel_konform_vs_verharmlost :
    rueckrufanzeigeKonformArt36 beispielVollstaendigeRueckrufanzeige = true ∧
    rueckrufanzeigeKonformArt36
      { beispielVollstaendigeRueckrufanzeige with enthaeltVerharmlosendeBegriffe := true } = false := by
  decide

/-! ### Rückrufabhilfen (Art. 37): Wahlrecht `≥ 2`, Ausnahme `= 1`, Preisuntergrenze und Auffangrecht -/

/-- Beispiel: Wahlrecht zwischen Reparatur (durch Hersteller) und voller Kaufpreiserstattung (100 EUR). -/
def beispielZweiAbhilfenArt37 : RueckrufAbhilfeAngebotArt37 where
  reparaturAngeboten := true
  reparaturDurchVerbraucher := false
  selbstreparaturBedingungenErfuellt := none
  ersatzGleichwertigAngeboten := false
  erstattungAngeboten := true
  gezahlterPreis := 10000
  angebotenerErstattungsbetrag := 10000
  andereZweiUnmoeglichOderUnverhaeltnismaessig := some false
  kostenfreiUndTransportKonform := true
  zeitnahUndOhneErheblicheUnannehmlichkeiten := some true

/-- Beidseitige Grenzen zu Art. 37 Abs. 2:
    * `2` wirksame Abhilfen: zulässig (`.ja`);
    * `1` wirksame Abhilfe ohne Unmöglichkeit/Unverhältnismäßigkeit der anderen beiden: unzulässig
      (`.nein`), mit Ausnahme nach Art. 37 Abs. 2 UAbs. 2: zulässig (`.ja`), bei ungeklärter
      Unverhältnismäßigkeit: ehrlich `.offen`;
    * Erstattungspreis-Untergrenze (Art. 37 Abs. 2 Buchst. c): `9999` Cent bei `10000` Cent
      Kaufpreis unzulässig (zählt nicht als wirksame Abhilfe → nur noch `1` Abhilfe → `.nein`),
      `10000` Cent zulässig (`.ja`);
    * Zwingendes Erstattungs-Auffangrecht nach Art. 37 Abs. 2 UAbs. 3 bei nicht rechtzeitigem
      Abschluss von Reparatur oder Ersatz. -/
theorem art37_abhilfen_grenzen_beidseitig :
    abhilfeAngebotKonformArt37 beispielZweiAbhilfenArt37 = .ja ∧
    abhilfeAngebotKonformArt37
      { beispielZweiAbhilfenArt37 with erstattungAngeboten := false } = .nein ∧
    abhilfeAngebotKonformArt37
      { beispielZweiAbhilfenArt37 with
        erstattungAngeboten := false,
        andereZweiUnmoeglichOderUnverhaeltnismaessig := some true } = .ja ∧
    abhilfeAngebotKonformArt37
      { beispielZweiAbhilfenArt37 with
        erstattungAngeboten := false,
        andereZweiUnmoeglichOderUnverhaeltnismaessig := none } = .offen ∧
    abhilfeAngebotKonformArt37
      { beispielZweiAbhilfenArt37 with angebotenerErstattungsbetrag := 9999 } = .nein ∧
    erstattungsAuffangAnspruchArt37Abs2Uabs3 (some false) = .ja ∧
    erstattungsAuffangAnspruchArt37Abs2Uabs3 (some true) = .nein := by
  decide

/-- Art. 37 Abs. 3: Eine Selbstreparatur durch den Verbraucher genügt nur, wenn sie leicht und
    sicher durchführbar sowie mit kostenlosen Anweisungen/Teilen/Updates versehen ist. -/
theorem art37_abs3_selbstreparatur_grenze :
    abhilfeAngebotKonformArt37
      { beispielZweiAbhilfenArt37 with
        reparaturDurchVerbraucher := true,
        selbstreparaturBedingungenErfuellt := some true } = .ja ∧
    abhilfeAngebotKonformArt37
      { beispielZweiAbhilfenArt37 with
        reparaturDurchVerbraucher := true,
        selbstreparaturBedingungenErfuellt := some false } = .nein := by
  decide

/-! ### Cross-Act-Divergenztheorem GPSR Art. 37 ↔ Warenkauf-RL Art. 10, 13–14 (`EuLawLean.Warenkauf`) -/

/-- Warenkauf-Sachverhalt nach Art. 13 Abs. 4 RL (EU) 2019/771: Primäre Nachbesserung oder
    Ersatzlieferung ist noch möglich, kein Übergangstatbestand des Art. 13 Abs. 4 Buchst. a–d
    liegt vor. -/
def beispielWarenkaufOhneUebergang : EuLawLean.Warenkauf.SekundaerAbhilfeLageArt13Abs4 where
  fallA_nichtOderFehlerhaftOderVerweigert := false
  fallB_mangelTrotzVersuch := false
  fallC_schwerwiegendSofort := some false
  fallD_offensichtlichNichtFristgerecht := some false
  geringfuegigDurchVerkaeuferBewiesen := some false

/-- Cross-Act-Divergenztheorem GPSR Art. 37 ↔ Warenkauf-RL (RL (EU) 2019/771) Art. 10 & Art. 13–14:
    1. **Keine zweistufige Hierarchie:** Unter der Warenkauf-RL ist die sofortige Vertragsbeendigung
       mit Kaufpreiserstattung gesperrt (`.nein`), solange kein Übergangsgrund des Art. 13 Abs. 4
       vorliegt (`EuLawLean.Warenkauf.anspruchVertragsbeendigungArt13Abs4Und5`); unter **Art. 37
       Abs. 2 GPSR** steht dem Verbraucher die Erstattung sofort zur freien Wahl, wenn sie Teil des
       ≥ 2-Abhilfen-Angebots ist (`erstattungWertkonformArt37 = true`, `abhilfeAngebotKonformArt37 = .ja`).
    2. **Keine zeitliche Befristung (strukturelle Gegenüberstellung):** Unter der Warenkauf-RL
       (Art. 10 Abs. 1) endet die reguläre Mindesthaftungsdauer nach `24` Monaten
       (`mindestHaftungsdauerMonate ... = 24 < 30`), während die strukturelle Abbildung
       `rueckrufAbhilfeOhneZeitgrenzeArt37` (Art. 37 GPSR i. V. m. ErwG 88) bewusst zeitunabhängig
       ist (Repräsentationsprüfung für Monat 30 und 120, kein eigenständiger `BEFUNDE.md`-Befund).
    3. **Doppelabhilfe-Lesarten (ErwG 90 vs. Wortlaut Art. 37 Abs. 1):** Divergenz bei bereits
       erhaltener Abhilfe für dasselbe Sicherheitsproblem. -/
theorem cross_act_gpsr_art37_vs_warenkauf_art10_13 :
    EuLawLean.Warenkauf.anspruchVertragsbeendigungArt13Abs4Und5 beispielWarenkaufOhneUebergang = .nein ∧
    erstattungWertkonformArt37 beispielZweiAbhilfenArt37 = true ∧
    abhilfeAngebotKonformArt37 beispielZweiAbhilfenArt37 = .ja ∧
    EuLawLean.Warenkauf.mindestHaftungsdauerMonate .art21Operativ
      .wortlautArt10Abs2aObjektiv 20250101 (.festeHaftungsfrist 24) 24 .keine false = 24 ∧
    rueckrufAbhilfeOhneZeitgrenzeArt37 true 30 = true ∧
    rueckrufAbhilfeOhneZeitgrenzeArt37 true 120 = true ∧
    parallelerAnspruchFuerSelbesSicherheitsproblem .erwg90KeinDoppelanspruchFuerSelbesRisiko true = false ∧
    parallelerAnspruchFuerSelbesSicherheitsproblem .wortlautUnbeschadetOhneSperre true = true := by
  decide

/-! ### Art. 38, Art. 43 Abs. 2 (Umleitung Art. 21 PLD), Art. 44 & Verbandsklagen-Brücke (Art. 39, 49) -/

/-- Strukturelle Abbildungsprüfung (kein eigenständiger Rechtsbefund i. S. v. `BEFUNDE.md`):
    Verifiziert per `rfl`, dass der Parameter `_freiwilligeVereinbarungAbgeschlossen` in
    `gesetzlichePflichtTrotzVereinbarungArt38` entsprechend Art. 38 Abs. 2 bewusst unberücksichtigt
    bleibt. -/
theorem art38_vereinbarung_laesst_pflicht_unberuehrt (p : Bool) :
    gesetzlichePflichtTrotzVereinbarungArt38 p true =
    gesetzlichePflichtTrotzVereinbarungArt38 p false := by
  rfl

/-- Beidseitige Stichtagsgrenze zu Art. 43 Abs. 2 GPSR i. V. m. Art. 21 RL (EU) 2024/2853
    (`20261208` vs. `20261209`): Der wörtliche Verweis auf die am 9. 12. 2026 aufgehobene
    RL 85/374/EWG wird durch Art. 21 RL (EU) 2024/2853 rechtlich auf die neue Produkthaftungsrichtlinie
    umgeleitet (`V | W1 | B1`). -/
theorem art43_abs2_pld_umleitung_beidseitig :
    unberuehrteProdukthaftungsRLArt43Abs2 20261208 = .rl85_374_alt ∧
    unberuehrteProdukthaftungsRLArt43Abs2 20261209 = .rl2024_2853_neuUeberArt21Umleitung := by
  decide

/-- Beidseitige Fristgrenze der nationalen Sanktionsmitteilung nach Art. 44 Abs. 3 (`20241213` vs.
    `20241214`). -/
theorem art44_abs3_mitteilungsfrist_beidseitig :
    sanktionsMitteilungFristgerechtArt44Abs3 20241213 = true ∧
    sanktionsMitteilungFristgerechtArt44Abs3 20241214 = false := by
  decide

/-- Cross-Act-Theorem GPSR Art. 39 & Art. 49 ↔ Verbandsklagen-RL (`EuLawLean.Verbandsklagen`):
    * Exakte beidseitige Stichtagsgrenze (`20241212` vs. `20241213`, ErwG 94): Ab dem 13. 12. 2024
      ersetzt VO (EU) 2023/988 in **Anhang I Nr. `(8)`** der RL (EU) 2020/1828 die RL 2001/95/EG
      (`.direktInAnhangI 8`).
    * Verbandsklagen sind ab dem 13. 12. 2024 sowohl gegen Wirtschaftsakteure als auch gegen
      Anbieter von Online-Marktplätzen eröffnet — nicht aber gegen Privatpersonen. -/
theorem cross_act_gpsr_verbandsklagen_anhangI_nr8 :
    gpsrStatusInVerbandsklagenAnhangI 20241212 = .nichtInAnhangI ∧
    gpsrStatusInVerbandsklagenAnhangI 20241213 = .direktInAnhangI 8 ∧
    verbandsklageEroeffnetArt39 20241212 .wirtschaftsakteur (some true) = .nein ∧
    verbandsklageEroeffnetArt39 20241213 .wirtschaftsakteur (some true) = .ja ∧
    verbandsklageEroeffnetArt39 20241213 .anbieterOnlineMarktplatz (some true) = .ja ∧
    verbandsklageEroeffnetArt39 20241213 .verbraucherPrivatperson (some true) = .nein ∧
    verbandsklageEroeffnetArt39 20241213 .anbieterOnlineMarktplatz none = .offen := by
  decide

end EuLawLean.GPSR
